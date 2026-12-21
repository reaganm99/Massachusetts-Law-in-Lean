import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 803 CMR 1.29 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16107p0 : Array Rule := #[
  -- (1) Pursuant to M.G.L. c. 6, § 178K(2)(c), the police department shall actively notify organizations and individual members of the public in the community that are likely to encounter a finally classified Level 3 sex offender or a sexually violent predator through a community notification plan.
  ⟨.duty, "Pursuant to M.G.L. c. 6, § 178K(2)(c), the police department", .yes, .no, "actively notify organizations and individual members of the public in the community that are likely to encounter a finally classified Level 3 sex offender or a sexually violent predator through a community notification plan", [], (.fact "actively notify organizations and individual members of the public in the community that are likely to encounter a finally classified Level 3 sex offender or a sexually violent predator through a community notification plan"), .review, 289526⟩,
  -- The community notification plan shall require notification by the police department to all schools in the community.
  ⟨.duty, "The community notification plan", .yes, .no, "require notification by the police department to all schools in the community", [], (.fact "require notification by the police department to all schools in the community"), .draft, 289527⟩,
  -- The chief of the police department may notify day care centers, youth programs, recreational programs, organizations providing elder services, and other organizations as deemed necessary to protect the public safety.
  ⟨.permission, "The chief of the police department", .yes, .no, "notify day care centers, youth programs, recreational programs, organizations providing elder services, and other organizations as deemed necessary to protect the public safety", [], (.fact "notify day care centers, youth programs, recreational programs, organizations providing elder services, and other organizations as deemed necessary to protect the public safety"), .review, 289528⟩,
  -- (2) The method of community notification may include, but is not limited to:
  ⟨.permission, "The method of community notification", .yes, .no, "include, but is not limited to", [], (.fact "include, but is not limited to"), .review, 289529⟩,
  -- (a) publication of the information in local newspapers;
  ⟨.statement, "", .yes, .no, "(a) publication of the information in local newspapers;", [], (.fact "(a) publication of the information in local newspapers;"), .nonoperative, 289530⟩,
  -- (b) public announcement via local cable television;
  ⟨.statement, "", .yes, .no, "(b) public announcement via local cable television;", [], (.fact "(b) public announcement via local cable television;"), .nonoperative, 289531⟩,
  -- and (c) posting the information in the local town or city hall, libraries, and similar publicly accessible areas, as determined by the chief of police.
  ⟨.statement, "", .yes, .no, "and (c) posting the information in the local town or city hall, libraries, and similar publicly accessible areas, as determined by the chief of police.", [], (.fact "and (c) posting the information in the local town or city hall, libraries, and similar publicly accessible areas, as determined by the chief of police."), .nonoperative, 289532⟩,
  -- (3) As part of a community notification plan, the chief of the police department may put the registration information for Level 3 sex offenders who live, work, or attend school in the community on the police department's website.
  ⟨.permission, "As part of a community notification plan, the chief of the police department", .yes, .no, "put the registration information for Level 3 sex offenders who live, work, or attend school in the community on the police department's website", [], (.fact "put the registration information for Level 3 sex offenders who live, work, or attend school in the community on the police department's website"), .review, 289533⟩,
  -- The police department's website must comply with M.G.L. c. 6, § 178D and 803 CMR 1.27 and must be regularly updated with information from the Sex Offender Registry.
  ⟨.duty, "The police department's website", .yes, .no, "comply with M.G.L. c. 6, § 178D and 803 CMR 1.27 and must be regularly updated with information from the Sex Offender Registry", [], (.both (.fact "comply with M.G.L. c. 6, § 178D and 803 CMR 1.27") (.fact "be regularly updated with information from the Sex Offender Registry")), .review, 289534⟩,
  -- The chief shall develop and implement policies, procedures, and protocols such as those described in 803 CMR 1.27 for the department's website.
  ⟨.duty, "The chief", .yes, .no, "develop and implement policies, procedures, and protocols such as those described in 803 CMR 1.27 for the department's website", [], (.fact "develop and implement policies, procedures, and protocols such as those described in 803 CMR 1.27 for the department's website"), .review, 289535⟩,
  -- The chief may include, on the department's website, a link to the Sex Offender Internet Database or Public Website as described in 803 CMR 1.27.
  ⟨.permission, "The chief", .yes, .no, "include, on the department's website, a link to the Sex Offender Internet Database or Public Website as described in 803 CMR 1.27", [], (.fact "include, on the department's website, a link to the Sex Offender Internet Database or Public Website as described in 803 CMR 1.27"), .review, 289536⟩,
  -- (4) Police departments shall, at least once annually, actively disseminate Level 3 sex offender information.
  ⟨.duty, "Police departments", .yes, .no, "at least once annually, actively disseminate Level 3 sex offender information", [], (.fact "at least once annually, actively disseminate Level 3 sex offender information"), .draft, 289537⟩,
  -- If a Level 3 offender has been designated a sexually violent predator, community notification shall occur every 90 calendar days.
  ⟨.duty, "community notification", (.fact "If a Level 3 offender has been designated a sexually violent predator"), .no, "occur every 90 calendar days", [], (.fact "occur every 90 calendar days"), .draft, 289538⟩,
  -- Community notification shall also occur each time a Level 3 sex offender changes their home address, secondary address, or work address, or enrolls as a student.
  ⟨.duty, "Community notification", .yes, .no, "also occur each time a Level 3 sex offender changes their home address, secondary address, or work address, or enrolls as a student", [], (.fact "also occur each time a Level 3 sex offender changes their home address, secondary address, or work address, or enrolls as a student"), .review, 289539⟩,
  -- Pursuant to M.G.L. c. 6, § 178K(c)(2), the Board and police may require or facilitate additional active dissemination if deemed necessary to protect the public.
  ⟨.permission, "Pursuant to M.G.L. c. 6, § 178K(c)(2), the Board and police", (.fact "if deemed necessary to protect the public"), .no, "require or facilitate additional active dissemination", [], (.fact "require or facilitate additional active dissemination"), .review, 289540⟩
]
def art16107 : Article := ⟨16107,"803 CMR 1.29",art16107p0⟩

-- 803 CMR 1.30 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16108p0 : Array Rule := #[
  -- (1) General Principles. Pursuant to M.G.L. c. 6, § 178K(2)(d), a sex offender may submit to the Board a written motion seeking relief from a registration obligation.
  ⟨.permission, "General Principles. Pursuant to M.G.L. c. 6, § 178K(2)(d), a sex offender", .yes, .no, "submit to the Board a written motion seeking relief from a registration obligation", [], (.fact "submit to the Board a written motion seeking relief from a registration obligation"), .review, 289541⟩,
  -- The Board shall bear the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness.
  ⟨.duty, "The Board", .yes, .no, "bear the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness", [], (.fact "bear the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness"), .review, 289542⟩,
  -- (2) Filing. A motion for relief from registration may be in the form of a letter or petition and must be filed with the Board:
  ⟨.permission, "Filing. A motion for relief from registration", .yes, .no, "be in the form of a letter or petition and must be filed with the Board", [], (.fact "be in the form of a letter or petition and must be filed with the Board"), .review, 289543⟩,
  -- (a) prior to or upon submitting the registration form pursuant to 803 CMR 1.05;
  ⟨.statement, "", .yes, .no, "(a) prior to or upon submitting the registration form pursuant to 803 CMR 1.05;", [], (.fact "(a) prior to or upon submitting the registration form pursuant to 803 CMR 1.05;"), .nonoperative, 289544⟩,
  -- (b) upon submitting documentary evidence pursuant to 803 CMR 1.06 and 1.07;
  ⟨.statement, "", .yes, .no, "(b) upon submitting documentary evidence pursuant to 803 CMR 1.06 and 1.07;", [], (.fact "(b) upon submitting documentary evidence pursuant to 803 CMR 1.06 and 1.07;"), .nonoperative, 289545⟩,
  -- or (c) at least ten calendar days before the date of a scheduled classification hearing, pursuant to 803 CMR 1.10.
  ⟨.statement, "", .yes, .no, "or (c) at least ten calendar days before the date of a scheduled classification hearing, pursuant to 803 CMR 1.10.", [], (.fact "or (c) at least ten calendar days before the date of a scheduled classification hearing, pursuant to 803 CMR 1.10."), .nonoperative, 289546⟩,
  -- (3) Any motion for relief from registration filed after the Board makes a final decision pursuant to 803 CMR 1.20 will be treated as a motion for reclassification and/or termination pursuant to 803 CMR 1.31.
  ⟨.procedure, "Any motion for relief from registration filed after the Board makes a final decision pursuant to 803 CMR 1.20", .yes, .no, "be treated as a motion for reclassification and/or termination pursuant to 803 CMR 1.31", [], (.fact "be treated as a motion for reclassification and/or termination pursuant to 803 CMR 1.31"), .review, 289547⟩,
  -- (4) Motions Filed During Recommendation Process.
  ⟨.statement, "", .yes, .no, "(4) Motions Filed During Recommendation Process.", [], (.fact "(4) Motions Filed During Recommendation Process."), .nonoperative, 289548⟩,
  -- (a) If the Board allows the motion for relief from registration during the recommendation process pursuant to 803 CMR 1.06 through 1.08, the Board shall make specific findings and provide written notification to the sex offender.
  ⟨.duty, "the Board", (.fact "If the Board allows the motion for relief from registration during the recommendation process pursuant to 803 CMR 1.06 through 1.08"), .no, "make specific findings and provide written notification to the sex offender", [], (.both (.fact "make specific findings") (.fact "provide written notification to the sex offender")), .draft, 289549⟩,
  -- The Board shall promptly stop dissemin­ ation of the sex offender's registration and classification information.
  ⟨.duty, "The Board", .yes, .no, "promptly stop dissemin­ ation of the sex offender's registration and classification information", [], (.fact "promptly stop dissemin­ ation of the sex offender's registration and classification information"), .review, 289550⟩,
  -- (b) If the Board notifies the sex offender that the offender has a duty to register pursuant to 803 CMR 1.08, the motion for relief shall be deemed denied.
  ⟨.construction, "the motion for relief", (.fact "If the Board notifies the sex offender that the offender has a duty to register pursuant to 803 CMR 1.08"), .no, "shall be deemed denied", [], (.fact "shall be deemed denied"), .review, 289551⟩,
  -- The sex offender may file a new motion for relief prior to the hearing, pursuant to 803 CMR 1.30(2)(c), to be decided as part of the classification process, pursuant to 803 CMR 1.30(5).
  ⟨.permission, "The sex offender", .yes, .no, "file a new motion for relief prior to the hearing, pursuant to 803 CMR 1.30(2)(c), to be decided as part of the classification process, pursuant to 803 CMR 1.30(5)", [], (.fact "file a new motion for relief prior to the hearing, pursuant to 803 CMR 1.30(2)(c), to be decided as part of the classification process, pursuant to 803 CMR 1.30(5)"), .review, 289552⟩,
  -- (5) Motions Filed during Classification Process.
  ⟨.statement, "", .yes, .no, "(5) Motions Filed during Classification Process.", [], (.fact "(5) Motions Filed during Classification Process."), .nonoperative, 289553⟩,
  -- (a) If the Board denies the sex offender's motion for relief during the recommendation process and the offender has requested a hearing, or if the sex offender has applied for relief pursuant to 803 CMR 1.30(2)(c) the classification hearing shall proceed.
  ⟨.duty, "or", (.both (.fact "If the Board denies the sex offender's motion for relief during the recommendation process and the offender has requested a hearing") (.fact "if the sex offender has applied for relief pursuant to 803 CMR 1.30(2)(c) the classification hearing")), .no, "proceed", [], (.fact "proceed"), .review, 289554⟩,
  -- (b) At the hearing, the Board shall have the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness.
  ⟨.duty, "At the hearing, the Board", .yes, .no, "have the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness", [], (.fact "have the burden of proof in proving the offender qualifies as a sex offender and poses a risk of re-offense and a degree of dangerousness"), .review, 289555⟩,
  -- (c) If the Hearing Examiner allows the motion for relief from registration after the classification hearing, the Hearing Examiner shall make specific findings and provide written notification to the sex offender, pursuant to M.G.L. c. 6, § 178K(2)(d) and 803 CMR 1.20.
  ⟨.duty, "the Hearing Examiner", (.fact "If the Hearing Examiner allows the motion for relief from registration after the classification hearing"), .no, "make specific findings and provide written notification to the sex offender, pursuant to M.G.L. c. 6, § 178K(2)(d) and 803 CMR 1.20", [], (.fact "make specific findings and provide written notification to the sex offender, pursuant to M.G.L. c. 6, § 178K(2)(d) and 803 CMR 1.20"), .review, 289556⟩,
  -- The Board shall promptly stop dissemination of the sex offender's registration and classification information.
  ⟨.duty, "The Board", .yes, .no, "promptly stop dissemination of the sex offender's registration and classification information", [], (.fact "promptly stop dissemination of the sex offender's registration and classification information"), .review, 289557⟩
]
def art16108 : Article := ⟨16108,"803 CMR 1.30",art16108p0⟩

-- 803 CMR 1.31 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16109p0 : Array Rule := #[
  -- (1) General Principles. The Board recognizes a sex offender's risk of re-offense, or degree of dangerousness, may decrease over time.
  ⟨.permission, "General Principles. The Board recognizes a sex offender's risk of re-offense, or degree of dangerousness", .yes, .no, "decrease over time", [], (.fact "decrease over time"), .review, 289558⟩,
  -- Pursuant to M.G.L. c. 6, § 178G, a sex offender whose registration and classification determination has become final pursuant to M.G.L. c. 6, § 178L(2) and 803 CMR 1.08 and 1.20, may file a written motion with the Board for reclassification and/or termination of their obligation to register.
  ⟨.permission, "Pursuant to M.G.L. c. 6, § 178G, a sex offender", (.fact "whose registration and classification determination has become final pursuant to M.G.L. c. 6, § 178L(2) and 803 CMR 1.08 and 1.20"), .no, "file a written motion with the Board for reclassification and/or termination of their obligation to register", [], (.fact "file a written motion with the Board for reclassification and/or termination of their obligation to register"), .review, 289559⟩,
  -- Once the sex offender satisfies their burden of production demonstrating some change in their circumstances bearing on their risk of re-offense and/or dangerousness, the Board then has the burden of persuasion to prove, by clear and convincing evidence, the continued appropriateness of the sex offender's duty to register and existing classification level.
  ⟨.statement, "", .yes, .no, "Once the sex offender satisfies their burden of production demonstrating some change in their circumstances bearing on their risk of re-offense and/or dangerousness, the Board then has the burden of persuasion to prove, by clear and convincing evidence, the continued appropriateness of the sex offender's duty to register and existing classification level.", [], (.fact "Once the sex offender satisfies their burden of production demonstrating some change in their circumstances bearing on their risk of re-offense and/or dangerousness, the Board then has the burden of persuasion to prove, by clear and convincing evidence, the continued appropriateness of the sex offender's duty to register and existing classification level."), .nonoperative, 289560⟩,
  -- The sex offender whose only sex offense was the result of an adjudication as a youthful offender or as a delinquent juvenile may file a motion to terminate at any time after they are finally classified.
  ⟨.permission, "The sex offender", (.fact "whose only sex offense was the result of an adjudication as a youthful offender or as a delinquent juvenile"), .no, "file a motion to terminate at any time after they are finally classified", [], (.fact "file a motion to terminate at any time after they are finally classified"), .review, 289561⟩,
  -- (2) Requirements for sex offender's Request for Reclassification and/or Termination.
  ⟨.statement, "", .yes, .no, "(2) Requirements for sex offender's Request for Reclassification and/or Termination.", [], (.fact "(2) Requirements for sex offender's Request for Reclassification and/or Termination."), .nonoperative, 289562⟩,
  -- The sex offender shall include in the motion their full name, date of birth, address, sex offender number
  ⟨.inclusion, "The sex offender", .yes, .no, "in the motion their full name, date of birth, address, sex offender number", [], (.fact "in the motion their full name, date of birth, address, sex offender number"), .draft, 289563⟩,
  -- (SON), name and address of legal representative (if applicable), and name and address of legal guardian (if applicable) and grounds for seeking reclassification and/or termination including, but not limited to, a signed letter or signed affidavit providing an overview of their behavior and lifestyle during the three years prior to the filing of their motion for reclassification and/or termination.
  ⟨.statement, "", .yes, .no, "(SON), name and address of legal representative (if applicable), and name and address of legal guardian (if applicable) and grounds for seeking reclassification and/or termination including, but not limited to, a signed letter or signed affidavit providing an overview of their behavior and lifestyle during the three years prior to the filing of their motion for reclassification and/or termination.", [], (.fact "(SON), name and address of legal representative (if applicable), and name and address of legal guardian (if applicable) and grounds for seeking reclassification and/or termination including, but not limited to, a signed letter or signed affidavit providing an overview of their behavior and lifestyle during the three years prior to the filing of their motion for reclassification and/or termination."), .nonoperative, 289564⟩,
  -- (a) In support of their motion, the sex offender may also attach supporting documentation, including, but not limited to, current and historical evidence pertaining to the applicable risk-mitigating factors, such as: 1. substance-free lifestyle in the community (Factor 9);
  ⟨.permission, "In support of their motion, the sex offender", .yes, .no, "also attach supporting documentation, including, but not limited to, current and historical evidence pertaining to the applicable risk-mitigating factors, such as: 1. substance-free lifestyle in the community (Factor 9)", [], (.fact "also attach supporting documentation, including, but not limited to, current and historical evidence pertaining to the applicable risk-mitigating factors, such as: 1. substance-free lifestyle in the community (Factor 9)"), .review, 289565⟩,
  -- 2. successful completion of community supervision (Factor 28);
  ⟨.statement, "", .yes, .no, "2. successful completion of community supervision (Factor 28);", [], (.fact "2. successful completion of community supervision (Factor 28);"), .nonoperative, 289566⟩,
  -- 3. offense-free lifestyle in the community (Factor 29);
  ⟨.statement, "", .yes, .no, "3. offense-free lifestyle in the community (Factor 29);", [], (.fact "3. offense-free lifestyle in the community (Factor 29);"), .nonoperative, 289567⟩,
  -- 4. physical condition (Factor 31);
  ⟨.statement, "", .yes, .no, "4. physical condition (Factor 31);", [], (.fact "4. physical condition (Factor 31);"), .nonoperative, 289568⟩,
  -- 5. participation or completion of sex offender treatment (Factor 32);
  ⟨.statement, "", .yes, .no, "5. participation or completion of sex offender treatment (Factor 32);", [], (.fact "5. participation or completion of sex offender treatment (Factor 32);"), .nonoperative, 289569⟩,
  -- 6. stability of current environment and support systems (Factors 33 and 34);
  ⟨.statement, "", .yes, .no, "6. stability of current environment and support systems (Factors 33 and 34);", [], (.fact "6. stability of current environment and support systems (Factors 33 and 34);"), .nonoperative, 289570⟩,
  -- 7. psychological or psychiatric profiles indicating risk of re-offense (Factor 35);
  ⟨.statement, "", .yes, .no, "7. psychological or psychiatric profiles indicating risk of re-offense (Factor 35);", [], (.fact "7. psychological or psychiatric profiles indicating risk of re-offense (Factor 35);"), .nonoperative, 289571⟩,
  -- and 8. any other additional information that may be relevant to their motion for reclassification (Factor 37).
  ⟨.permission, "and 8. any other additional information", (.fact "that"), .no, "be relevant to their motion for reclassification (Factor 37)", [], (.fact "be relevant to their motion for reclassification (Factor 37)"), .review, 289572⟩,
  -- (b) The Board may summarily deny, without a hearing, a sex offenders' motion for reclassification and/or termination if: 1. the sex offender is incarcerated or civilly committed at the time of the motion;
  ⟨.permission, "The Board", (.fact "if: 1. the sex offender is incarcerated or civilly committed at the time of the motion"), .no, "summarily deny, without a hearing, a sex offenders' motion for reclassification and/or termination", [], (.fact "summarily deny, without a hearing, a sex offenders' motion for reclassification and/or termination"), .review, 289573⟩,
  -- 2. the sex offender has pending criminal charges at the time of the motion;
  ⟨.statement, "", .yes, .no, "2. the sex offender has pending criminal charges at the time of the motion;", [], (.fact "2. the sex offender has pending criminal charges at the time of the motion;"), .nonoperative, 289574⟩,
  -- 3. the offender has not remained offense-free for more than three continuous years immediately prior to the filing of their motion for reclassification and/or termination;
  ⟨.statement, "", .yes, .no, "3. the offender has not remained offense-free for more than three continuous years immediately prior to the filing of their motion for reclassification and/or termination;", [], (.fact "3. the offender has not remained offense-free for more than three continuous years immediately prior to the filing of their motion for reclassification and/or termination;"), .nonoperative, 289575⟩,
  -- or 4. the sex offender's last classification decision is currently under Judicial Review pursuant to M.G.L. c. 30A, § 14 or on appeal, or on review by the Board as a result of an order by a court of the Commonwealth or a federal court.
  ⟨.statement, "", .yes, .no, "or 4. the sex offender's last classification decision is currently under Judicial Review pursuant to M.G.L. c. 30A, § 14 or on appeal, or on review by the Board as a result of an order by a court of the Commonwealth or a federal court.", [], (.fact "or 4. the sex offender's last classification decision is currently under Judicial Review pursuant to M.G.L. c. 30A, § 14 or on appeal, or on review by the Board as a result of an order by a court of the Commonwealth or a federal court."), .nonoperative, 289576⟩,
  -- The Board shall notify the sex offender, in writing, the substantive reasons for summarily denying the motion for reclassification and/or termination.
  ⟨.duty, "The Board", .yes, .no, "notify the sex offender, in writing, the substantive reasons for summarily denying the motion for reclassification and/or termination", [], (.fact "notify the sex offender, in writing, the substantive reasons for summarily denying the motion for reclassification and/or termination"), .review, 289577⟩,
  -- The denial of a motion for reclassification and/or termination under 803 CMR 1.31(2)(c) is not subject to Judicial Review.
  ⟨.exceptionRule, "The denial of a motion for reclassification and/or termination under 803 CMR 1.31(2)(c)", .yes, .no, "Judicial Review", [], (.fact "Judicial Review"), .review, 289578⟩,
  -- 803 CMR 1.31(2)(b) does not apply to sex offenders whose only sex offense was a result of an adjudication as a youthful offender or as a delinquent juvenile.
  ⟨.exceptionRule, "803 CMR 1.31(2)(b)", .yes, .no, "sex offenders whose only sex offense was a result of an adjudication as a youthful offender or as a delinquent juvenile", [], (.fact "sex offenders whose only sex offense was a result of an adjudication as a youthful offender or as a delinquent juvenile"), .review, 289579⟩,
  -- (c) By filing a motion for reclassification and/or termination, the offender authorizes the Board to obtain any information accessible under M.G.L. c. 6, §§ 178E and 178K(3) to assist in its review of the offender's motion.
  ⟨.statement, "", .yes, .no, "(c) By filing a motion for reclassification and/or termination, the offender authorizes the Board to obtain any information accessible under M.G.L. c. 6, §§ 178E and 178K(3) to assist in its review of the offender's motion.", [], (.fact "(c) By filing a motion for reclassification and/or termination, the offender authorizes the Board to obtain any information accessible under M.G.L. c. 6, §§ 178E and 178K(3) to assist in its review of the offender's motion."), .nonoperative, 289580⟩,
  -- (d) Motions for termination filed before a sex offender's registration and classification determination has become final will be treated as motion for relief from registration pursuant to 803 CMR 1.30.
  ⟨.procedure, "Motions for termination filed before a sex offender's registration and classification determination has become final", .yes, .no, "be treated as motion for relief from registration pursuant to 803 CMR 1.30", [], (.fact "be treated as motion for relief from registration pursuant to 803 CMR 1.30"), .review, 289581⟩
]
def art16109p1 : Array Rule := #[
  -- (3) Material Change in Medical Circumstances.
  ⟨.statement, "", .yes, .no, "(3) Material Change in Medical Circumstances.", [], (.fact "(3) Material Change in Medical Circumstances."), .nonoperative, 289582⟩,
  -- If the sex offender experiences a material change in medical circumstances, the sex offender may file a motion for reclassification and/or termination sooner than three years after the date of their last classification.
  ⟨.permission, "the sex offender", (.fact "If the sex offender experiences a material change in medical circumstances"), .no, "file a motion for reclassification and/or termination sooner than three years after the date of their last classification", [], (.fact "file a motion for reclassification and/or termination sooner than three years after the date of their last classification"), .review, 289583⟩,
  -- In addition to complying with 803 CMR 1.31(2)(a) through (d), the sex offender shall also include a treating medical provider's signed written statement regarding their stated medical condition.
  ⟨.duty, "In addition to complying with 803 CMR 1.31(2)(a) through (d), the sex offender", .yes, .no, "also include a treating medical provider's signed written statement regarding their stated medical condition", [], (.fact "also include a treating medical provider's signed written statement regarding their stated medical condition"), .review, 289584⟩,
  -- The medical provider's signed written statement, at a minimum, shall identify and include the following information:
  ⟨.duty, "The medical provider's signed written statement, at a minimum", .yes, .no, "identify and include the following information", [], (.fact "identify and include the following information"), .review, 289585⟩,
  -- (a) the type of medical condition;
  ⟨.statement, "", .yes, .no, "(a) the type of medical condition;", [], (.fact "(a) the type of medical condition;"), .nonoperative, 289586⟩,
  -- (b) the onset or date of diagnosis of the medical condition;
  ⟨.statement, "", .yes, .no, "(b) the onset or date of diagnosis of the medical condition;", [], (.fact "(b) the onset or date of diagnosis of the medical condition;"), .nonoperative, 289587⟩,
  -- (c) a detailed description of the limitations the medical condition has caused;
  ⟨.statement, "", .yes, .no, "(c) a detailed description of the limitations the medical condition has caused;", [], (.fact "(c) a detailed description of the limitations the medical condition has caused;"), .nonoperative, 289588⟩,
  -- and (d) a summary of the offender's treatment and prognosis.
  ⟨.statement, "", .yes, .no, "and (d) a summary of the offender's treatment and prognosis.", [], (.fact "and (d) a summary of the offender's treatment and prognosis."), .nonoperative, 289589⟩,
  -- (4) During the reclassification and/or termination process, the Board shall follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24.
  ⟨.duty, "the Board", (.fact "During the reclassification and/or termination process"), .no, "follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24", [], (.fact "follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24"), .review, 289590⟩,
  -- (5) Frequency of Motion for Reclassification and/or Termination.
  ⟨.statement, "", .yes, .no, "(5) Frequency of Motion for Reclassification and/or Termination.", [], (.fact "(5) Frequency of Motion for Reclassification and/or Termination."), .nonoperative, 289591⟩,
  -- The sex offender may apply for reclassification and/or termination no sooner than three years from the date of their last classification decision.
  ⟨.permission, "The sex offender", .yes, .no, "apply for reclassification and/or termination no sooner than three years from the date of their last classification decision", [], (.fact "apply for reclassification and/or termination no sooner than three years from the date of their last classification decision"), .review, 289592⟩,
  -- For purposes of calculating eligibility, the last classification decision where the parties had the opportunity to present evidence in a hearing shall control.
  ⟨.duty, "For purposes of calculating eligibility, the last classification decision", (.fact "where the parties had the opportunity to present evidence in a hearing"), .no, "control", [], (.fact "control"), .review, 289593⟩,
  -- If a sex offender was offered a hearing but declined the hearing, this still constitutes an opportunity for a hearing and controls eligibility.
  ⟨.statement, "", .yes, .no, "If a sex offender was offered a hearing but declined the hearing, this still constitutes an opportunity for a hearing and controls eligibility.", [], (.fact "If a sex offender was offered a hearing but declined the hearing, this still constitutes an opportunity for a hearing and controls eligibility."), .nonoperative, 289594⟩,
  -- Updating the record with document submissions without an opportunity for a hearing will not affect the calculation of the last classification decision date.
  ⟨.ban, "Updating the record with document submissions without an opportunity for a hearing", .yes, .no, "affect the calculation of the last classification decision date", [], (.fact "affect the calculation of the last classification decision date"), .review, 289595⟩,
  -- Subsequent motions for reclassification and/or termination shall be based on additional information not available during prior classifications, reclassification, or termination hearings.
  ⟨.duty, "Subsequent motions for reclassification and/or termination", .yes, .no, "be based on additional information not available during prior classifications, reclassification, or termination hearings", [], (.fact "be based on additional information not available during prior classifications, reclassification, or termination hearings"), .review, 289596⟩
]
def art16109 : Article := ⟨16109,"803 CMR 1.31",(art16109p0 ++ art16109p1)⟩

-- 803 CMR 1.32 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16110p0 : Array Rule := #[
  -- (1) General Principles. Pursuant to M.G.L. c. 6, § 178L(3), the Board may reclassify any finally classified sex offender upon receipt of information that indicates the offender may present an increased risk of re-offense or degree of dangerousness.
  ⟨.permission, "General Principles. Pursuant to M.G.L. c. 6, § 178L(3), the Board", (.fact "upon receipt of information that indicates the offender may present an increased risk of re-offense or degree of dangerousness"), .no, "reclassify any finally classified sex offender", [], (.fact "reclassify any finally classified sex offender"), .review, 289597⟩,
  -- (2) Reclassification may be based on, but is not limited to, information indicating the sex offender has:
  ⟨.permission, "Reclassification", .yes, .no, "be based on, but is not limited to, information indicating the sex offender has", [], (.fact "be based on, but is not limited to, information indicating the sex offender has"), .review, 289598⟩,
  -- (a) Been investigated for or charged with committing a new sex offense;
  ⟨.statement, "", .yes, .no, "(a) Been investigated for or charged with committing a new sex offense;", [], (.fact "(a) Been investigated for or charged with committing a new sex offense;"), .nonoperative, 289599⟩,
  -- (b) Been convicted of a new sex offense;
  ⟨.statement, "", .yes, .no, "(b) Been convicted of a new sex offense;", [], (.fact "(b) Been convicted of a new sex offense;"), .nonoperative, 289600⟩,
  -- (c) Been adjudicated a sexually dangerous person, pursuant to M.G.L. c. 123A;
  ⟨.statement, "", .yes, .no, "(c) Been adjudicated a sexually dangerous person, pursuant to M.G.L. c. 123A;", [], (.fact "(c) Been adjudicated a sexually dangerous person, pursuant to M.G.L. c. 123A;"), .nonoperative, 289601⟩,
  -- (d) Been terminated from a sex offender treatment program;
  ⟨.statement, "", .yes, .no, "(d) Been terminated from a sex offender treatment program;", [], (.fact "(d) Been terminated from a sex offender treatment program;"), .nonoperative, 289602⟩,
  -- (e) Violated the terms or conditions of community supervision;
  ⟨.statement, "", .yes, .no, "(e) Violated the terms or conditions of community supervision;", [], (.fact "(e) Violated the terms or conditions of community supervision;"), .nonoperative, 289603⟩,
  -- (f) Been incarcerated or civilly committed for more than 60 consecutive days at any time following final classification by the Board;
  ⟨.statement, "", .yes, .no, "(f) Been incarcerated or civilly committed for more than 60 consecutive days at any time following final classification by the Board;", [], (.fact "(f) Been incarcerated or civilly committed for more than 60 consecutive days at any time following final classification by the Board;"), .nonoperative, 289604⟩,
  -- (g) Failed to comply with the provisions of M.G.L. c. 6, §§ 178C through 178Q;
  ⟨.statement, "", .yes, .no, "(g) Failed to comply with the provisions of M.G.L. c. 6, §§ 178C through 178Q;", [], (.fact "(g) Failed to comply with the provisions of M.G.L. c. 6, §§ 178C through 178Q;"), .nonoperative, 289605⟩,
  -- or (h) Demonstrated a lack of stability in the community.
  ⟨.statement, "", .yes, .no, "or (h) Demonstrated a lack of stability in the community.", [], (.fact "or (h) Demonstrated a lack of stability in the community."), .nonoperative, 289606⟩,
  -- (3) If a majority of the Full Board determines that the offender may present an increased risk of re-offense or increased degree of dangerousness, it shall authorize a review of the offender's current classification level and shall notify the offender.
  ⟨.permission, "", (.fact "If a majority of the Full Board determines that the offender"), .no, "present an increased risk of re-offense or increased degree of dangerousness, it shall authorize a review of the offender's current classification level and shall notify the offender", [], (.fact "present an increased risk of re-offense or increased degree of dangerousness, it shall authorize a review of the offender's current classification level and shall notify the offender"), .review, 289607⟩,
  -- (4) During the reclassification process, the Board shall follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24.
  ⟨.duty, "the Board", (.fact "During the reclassification process"), .no, "follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24", [], (.fact "follow the same procedures as used in the classification process as set forth in M.G.L. c. 6, §§ 178C through 178Q and 803 CMR 1.06 through 1.24"), .review, 289608⟩
]
def art16110 : Article := ⟨16110,"803 CMR 1.32",art16110p0⟩

-- 803 CMR 1.33 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16111p0 : Array Rule := #[
  -- The strongest predictors of sexual recidivism for all sex offenders are variables related to antisocial orientation and sexual deviance.
  ⟨.statement, "", .yes, .no, "The strongest predictors of sexual recidivism for all sex offenders are variables related to antisocial orientation and sexual deviance.", [], (.fact "The strongest predictors of sexual recidivism for all sex offenders are variables related to antisocial orientation and sexual deviance."), .nonoperative, 289609⟩,
  -- (Cortoni, 2010; Prescott 2006; Hanson and Morton-Bourgon, 2004) Pursuant to M.G.L. c. 6, §§ 178K(1)(a) through (l) and 178L, the Board shall use the following factors to determine a sex offender's level of risk of re-offense and degree of dangerousness posed to the public.
  ⟨.duty, "(Cortoni, 2010; Prescott 2006; Hanson and Morton-Bourgon, 2004) Pursuant to M.G.L. c. 6, §§ 178K(1)(a) through (l) and 178L, the Board", .yes, .no, "use the following factors to determine a sex offender's level of risk of re-offense and degree of dangerousness posed to the public", [], (.fact "use the following factors to determine a sex offender's level of risk of re-offense and degree of dangerousness posed to the public"), .review, 289610⟩,
  -- These factors may be present to varying degrees in any individual case.
  ⟨.permission, "These factors", .yes, .no, "be present to varying degrees in any individual case", [], (.fact "be present to varying degrees in any individual case"), .review, 289611⟩,
  -- The final classification level is not based on a cumulative analysis of the applicable factors, but rather a qualitative analysis of the individual sex offender's history and personal circumstances as a whole based on these factors.
  ⟨.statement, "", .yes, .no, "The final classification level is not based on a cumulative analysis of the applicable factors, but rather a qualitative analysis of the individual sex offender's history and personal circumstances as a whole based on these factors.", [], (.fact "The final classification level is not based on a cumulative analysis of the applicable factors, but rather a qualitative analysis of the individual sex offender's history and personal circumstances as a whole based on these factors."), .nonoperative, 289612⟩,
  -- This approach is necessary where sexual recidivism research continues to evolve, cannot address all aspects of each unique sex offender, and where experts may often conflict.
  ⟨.ban, "This approach is necessary", (.both (.fact "where sexual recidivism research continues to evolve") (.fact "where experts may often conflict")), .no, "address all aspects of each unique sex offender, and", [], (.fact "address all aspects of each unique sex offender, and"), .review, 289613⟩,
  -- Some factors apply to adult male sex offenders, adult female sex offenders and juvenile sex offenders in different ways.
  ⟨.scope, "Some factors", .yes, .no, "adult male sex offenders, adult female sex offenders and juvenile sex offenders in different ways", [], (.fact "adult male sex offenders, adult female sex offenders and juvenile sex offenders in different ways"), .review, 289614⟩,
  -- These differences are reflected in each factor.
  ⟨.statement, "", .yes, .no, "These differences are reflected in each factor.", [], (.fact "These differences are reflected in each factor."), .nonoperative, 289615⟩,
  -- As considered in the juvenile factors, juvenile sex offenders generally have lower rates of sexual recidivism than adult male offenders.
  ⟨.statement, "", .yes, .no, "As considered in the juvenile factors, juvenile sex offenders generally have lower rates of sexual recidivism than adult male offenders.", [], (.fact "As considered in the juvenile factors, juvenile sex offenders generally have lower rates of sexual recidivism than adult male offenders."), .nonoperative, 289616⟩,
  -- (Lussier et al., 2024; Caldwell & Caldwell, 2022;
  ⟨.statement, "", .yes, .no, "(Lussier et al., 2024; Caldwell & Caldwell, 2022;", [], (.fact "(Lussier et al., 2024; Caldwell & Caldwell, 2022;"), .nonoperative, 289617⟩,
  -- Caldwell, 2016; Caldwell, 2009; Hanson & Morton-Bourgon, 2004).
  ⟨.statement, "", .yes, .no, "Caldwell, 2016; Caldwell, 2009; Hanson & Morton-Bourgon, 2004).", [], (.fact "Caldwell, 2016; Caldwell, 2009; Hanson & Morton-Bourgon, 2004)."), .nonoperative, 289618⟩,
  -- Juvenile female sex offenders are classified using juvenile factors.
  ⟨.statement, "", .yes, .no, "Juvenile female sex offenders are classified using juvenile factors.", [], (.fact "Juvenile female sex offenders are classified using juvenile factors."), .nonoperative, 289619⟩,
  -- (Van der Put, 2013; Frey, 2010; Hunter et al., 2006;
  ⟨.statement, "", .yes, .no, "(Van der Put, 2013; Frey, 2010; Hunter et al., 2006;", [], (.fact "(Van der Put, 2013; Frey, 2010; Hunter et al., 2006;"), .nonoperative, 289620⟩,
  -- Kubik et al. 2002; Matthews et al., 1997) The Board recognizes there is current scientific research regarding young adults at age 18, 19, 20 years old referred to as "emerging adults" and that this population demonstrates issues with impulse control similar to individuals in late adolescence.
  ⟨.statement, "", .yes, .no, "Kubik et al. 2002; Matthews et al., 1997) The Board recognizes there is current scientific research regarding young adults at age 18, 19, 20 years old referred to as \"emerging adults\" and that this population demonstrates issues with impulse control similar to individuals in late adolescence.", [], (.fact "Kubik et al. 2002; Matthews et al., 1997) The Board recognizes there is current scientific research regarding young adults at age 18, 19, 20 years old referred to as \"emerging adults\" and that this population demonstrates issues with impulse control similar to individuals in late adolescence."), .nonoperative, 289621⟩,
  -- For most individuals who engage in criminal behavior as emerging adults, they have a greater capacity to change than older adults (Steinberg & Scott, 2003).
  ⟨.statement, "", .yes, .no, "For most individuals who engage in criminal behavior as emerging adults, they have a greater capacity to change than older adults (Steinberg & Scott, 2003).", [], (.fact "For most individuals who engage in criminal behavior as emerging adults, they have a greater capacity to change than older adults (Steinberg & Scott, 2003)."), .nonoperative, 289622⟩,
  -- However, there is no current sex offender recidivism research specific to emerging adults.
  ⟨.statement, "", .yes, .no, "However, there is no current sex offender recidivism research specific to emerging adults.", [], (.fact "However, there is no current sex offender recidivism research specific to emerging adults."), .nonoperative, 289623⟩,
  -- The Board recognizes that adult female sex offenders generally have lower recidivism base rates than adult male and juvenile sex offenders.
  ⟨.statement, "", .yes, .no, "The Board recognizes that adult female sex offenders generally have lower recidivism base rates than adult male and juvenile sex offenders.", [], (.fact "The Board recognizes that adult female sex offenders generally have lower recidivism base rates than adult male and juvenile sex offenders."), .nonoperative, 289624⟩,
  -- (Cortoni, 2018; Cortoni et al., 2010) The Board shall consider this lower recidivism rate, along with the other relevant regulatory factors, in determining an adult female sex offender's level of risk of re-offense and degree of dangerousness posed to the public.
  ⟨.duty, "(Cortoni, 2018; Cortoni et al., 2010) The Board", .yes, .no, "consider this lower recidivism rate, along with the other relevant regulatory factors, in determining an adult female sex offender's level of risk of re-offense and degree of dangerousness posed to the public", [], (.fact "consider this lower recidivism rate, along with the other relevant regulatory factors, in determining an adult female sex offender's level of risk of re-offense and degree of dangerousness posed to the public"), .review, 289625⟩,
  -- HIGH-RISK FACTORS: Pursuant to M.G.
  ⟨.statement, "", .yes, .no, "HIGH-RISK FACTORS: Pursuant to M.G.", [], (.fact "HIGH-RISK FACTORS: Pursuant to M.G."), .nonoperative, 289626⟩,
  -- L. c. 6, §178K(1)(a)(i) through (vi), the presence of Factors 1 through 6, is indicative of a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "L. c. 6, §178K(1)(a)(i) through (vi), the presence of Factors 1 through 6, is indicative of a high risk of re-offense and degree of dangerousness.", [], (.fact "L. c. 6, §178K(1)(a)(i) through (vi), the presence of Factors 1 through 6, is indicative of a high risk of re-offense and degree of dangerousness."), .nonoperative, 289627⟩,
  -- The absence of Factors 1 through 6 does not reduce an offender's risk of re-offense or degree of dangerousness as determined by other factors.
  ⟨.statement, "", .yes, .no, "The absence of Factors 1 through 6 does not reduce an offender's risk of re-offense or degree of dangerousness as determined by other factors.", [], (.fact "The absence of Factors 1 through 6 does not reduce an offender's risk of re-offense or degree of dangerousness as determined by other factors."), .nonoperative, 289628⟩,
  -- (1) Factor 1: Mental Abnormality.
  ⟨.statement, "", .yes, .no, "(1) Factor 1: Mental Abnormality.", [], (.fact "(1) Factor 1: Mental Abnormality."), .nonoperative, 289629⟩,
  -- (a) Adult Male. The presence of a statutorily defined mental abnormality specifically related to sexual deviance is significantly associated with a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. The presence of a statutorily defined mental abnormality specifically related to sexual deviance is significantly associated with a high risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. The presence of a statutorily defined mental abnormality specifically related to sexual deviance is significantly associated with a high risk of re-offense and degree of dangerousness."), .nonoperative, 289630⟩,
  -- The Board shall consider documentation from a licensed mental health professional that indicates that the offender has been diagnosed with a paraphilia related to sexual fantasies, urges, and behaviors.
  ⟨.duty, "The Board", .yes, .no, "consider documentation from a licensed mental health professional that indicates that the offender has been diagnosed with a paraphilia related to sexual fantasies, urges, and behaviors", [], (.fact "consider documentation from a licensed mental health professional that indicates that the offender has been diagnosed with a paraphilia related to sexual fantasies, urges, and behaviors"), .review, 289631⟩,
  -- (Mann et al., 2010; Hanson and Morton-Bourgon, 2005;
  ⟨.statement, "", .yes, .no, "(Mann et al., 2010; Hanson and Morton-Bourgon, 2005;", [], (.fact "(Mann et al., 2010; Hanson and Morton-Bourgon, 2005;"), .nonoperative, 289632⟩
]
def art16111p1 : Array Rule := #[
  -- Hanson and Morton-Bourgon, 2004; Doren, 2002)
  ⟨.statement, "", .yes, .no, "Hanson and Morton-Bourgon, 2004; Doren, 2002)", [], (.fact "Hanson and Morton-Bourgon, 2004; Doren, 2002)"), .nonoperative, 289633⟩,
  -- (b) Adult Female. Factor 1 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 1", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289634⟩,
  -- (Rousseau and Cortoni, 2010; Ford and Cortoni, 2008;
  ⟨.statement, "", .yes, .no, "(Rousseau and Cortoni, 2010; Ford and Cortoni, 2008;", [], (.fact "(Rousseau and Cortoni, 2010; Ford and Cortoni, 2008;"), .nonoperative, 289635⟩,
  -- Hart et al., 2003) (c) Juvenile. Factor 1 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Hart et al., 2003) (c) Juvenile. Factor 1", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289636⟩,
  -- (Prescott, 2006; Worling and Langstrom, 2006;
  ⟨.statement, "", .yes, .no, "(Prescott, 2006; Worling and Langstrom, 2006;", [], (.fact "(Prescott, 2006; Worling and Langstrom, 2006;"), .nonoperative, 289637⟩,
  -- Worling and Curwen, 2001) (2) Factor 2: Repetitive and Compulsive Behavior.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) (2) Factor 2: Repetitive and Compulsive Behavior.", [], (.fact "Worling and Curwen, 2001) (2) Factor 2: Repetitive and Compulsive Behavior."), .nonoperative, 289638⟩,
  -- (a) Adult Male. Sex Offenders who have engaged in repetitive and compulsive behavior present a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex Offenders who have engaged in repetitive and compulsive behavior present a high risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Sex Offenders who have engaged in repetitive and compulsive behavior present a high risk of re-offense and degree of dangerousness."), .nonoperative, 289639⟩,
  -- The Board may consider Factor 2 when the sex offender committed a sex offense after first having been: 1. discovered and confronted (by someone other than the victim of the sexual misconduct) for a sexual misconduct prior to the sex offense;
  ⟨.permission, "The Board", (.fact "when the sex offender committed a sex offense after first having been: 1. discovered and confronted (by someone other than the victim of the sexual misconduct) for a sexual misconduct prior to the sex offense"), .no, "consider Factor 2", [], (.fact "consider Factor 2"), .review, 289640⟩,
  -- or 2. investigated by an authority for sexual misconduct.
  ⟨.statement, "", .yes, .no, "or 2. investigated by an authority for sexual misconduct.", [], (.fact "or 2. investigated by an authority for sexual misconduct."), .nonoperative, 289641⟩,
  -- Increased weight shall be given when the sex offender engages in a sex offense or sexual misconduct after having been charged with or convicted of a sex offense.
  ⟨.duty, "Increased weight", (.fact "when the sex offender engages in a sex offense or sexual misconduct after having been charged with or convicted of a sex offense"), .no, "be given", [], (.fact "be given"), .review, 289642⟩,
  -- (Harris and Hanson, 2004; Harris et al., 2003)
  ⟨.statement, "", .yes, .no, "(Harris and Hanson, 2004; Harris et al., 2003)", [], (.fact "(Harris and Hanson, 2004; Harris et al., 2003)"), .nonoperative, 289643⟩,
  -- (b) Adult Female. Factor 2 applies to female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 2", .yes, .no, "female sex offenders in the same manner", [], (.fact "female sex offenders in the same manner"), .review, 289644⟩,
  -- (Cortoni, et al., 2010; Vandiver and Kercher, 2004)
  ⟨.statement, "", .yes, .no, "(Cortoni, et al., 2010; Vandiver and Kercher, 2004)", [], (.fact "(Cortoni, et al., 2010; Vandiver and Kercher, 2004)"), .nonoperative, 289645⟩,
  -- (c) Juvenile. Factor 2 applies to juvenile sex offenders who continue to commit sex offenses or sexual misconduct after having been detected for prior sexual misconduct.
  ⟨.scope, "Juvenile. Factor 2", .yes, .no, "juvenile sex offenders who continue to commit sex offenses or sexual misconduct after having been detected for prior sexual misconduct", [], (.fact "juvenile sex offenders who continue to commit sex offenses or sexual misconduct after having been detected for prior sexual misconduct"), .review, 289646⟩,
  -- Detection includes being cautioned, warned, disciplined, criminally charged, or otherwise sanctioned by an adult authority (e.g. police, parent, or teacher).
  ⟨.inclusion, "Detection", .yes, .no, "being cautioned, warned, disciplined, criminally charged, or otherwise sanctioned by an adult authority (e.g. police, parent, or teacher)", [], (.fact "being cautioned, warned, disciplined, criminally charged, or otherwise sanctioned by an adult authority (e.g. police, parent, or teacher)"), .review, 289647⟩,
  -- A juvenile sex offender engaging in sexual misconduct after being charged with or convicted of a prior sex offense presents an even higher risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "A juvenile sex offender engaging in sexual misconduct after being charged with or convicted of a prior sex offense presents an even higher risk of re-offense and degree of dangerousness.", [], (.fact "A juvenile sex offender engaging in sexual misconduct after being charged with or convicted of a prior sex offense presents an even higher risk of re-offense and degree of dangerousness."), .nonoperative, 289648⟩,
  -- 803 CMR 1.33(2)(c) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(2)(c)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289649⟩,
  -- (Rich, 2017; ATSA, 2012; Epperson et al., 2009;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; ATSA, 2012; Epperson et al., 2009;", [], (.fact "(Rich, 2017; ATSA, 2012; Epperson et al., 2009;"), .nonoperative, 289650⟩,
  -- Powers-Sawyer and Miner, 2009; Curwen and Costin, 2007;
  ⟨.statement, "", .yes, .no, "Powers-Sawyer and Miner, 2009; Curwen and Costin, 2007;", [], (.fact "Powers-Sawyer and Miner, 2009; Curwen and Costin, 2007;"), .nonoperative, 289651⟩,
  -- Worling and Langstrom, 2006; Nisbet, et al., 2004;
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006; Nisbet, et al., 2004;", [], (.fact "Worling and Langstrom, 2006; Nisbet, et al., 2004;"), .nonoperative, 289652⟩,
  -- Prentky and Righthand, 2003; Worling and Langstrom, 2003;
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003; Worling and Langstrom, 2003;", [], (.fact "Prentky and Righthand, 2003; Worling and Langstrom, 2003;"), .nonoperative, 289653⟩,
  -- Worling and Curwen, 2001) (3) Factor 3: Adult Sex Offender with a Child Victim.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) (3) Factor 3: Adult Sex Offender with a Child Victim.", [], (.fact "Worling and Curwen, 2001) (3) Factor 3: Adult Sex Offender with a Child Victim."), .nonoperative, 289654⟩,
  -- (a) Adult Male. Adult sex offenders who have targeted children pose a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Adult sex offenders who have targeted children pose a high risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Adult sex offenders who have targeted children pose a high risk of re-offense and degree of dangerousness."), .nonoperative, 289655⟩,
  -- The Board shall consider any victim younger than 16 years old as a child victim.
  ⟨.duty, "The Board", .yes, .no, "consider any victim younger than 16 years old as a child victim", [], (.fact "consider any victim younger than 16 years old as a child victim"), .draft, 289656⟩
]
def art16111p2 : Array Rule := #[
  -- Sex offenders who have targeted prepubescent children, generally younger than 13 years old, are more likely to have a deviant sexual interest.
  ⟨.statement, "", .yes, .no, "Sex offenders who have targeted prepubescent children, generally younger than 13 years old, are more likely to have a deviant sexual interest.", [], (.fact "Sex offenders who have targeted prepubescent children, generally younger than 13 years old, are more likely to have a deviant sexual interest."), .nonoperative, 289657⟩,
  -- These sex offenders pose an even higher risk of re-offense and degree of dangerousness and are given greater weight.
  ⟨.statement, "", .yes, .no, "These sex offenders pose an even higher risk of re-offense and degree of dangerousness and are given greater weight.", [], (.fact "These sex offenders pose an even higher risk of re-offense and degree of dangerousness and are given greater weight."), .nonoperative, 289658⟩,
  -- If the age difference between the sex offender and the victim was five years or less and there was credible evidence of a consensual, though statutorily criminal, sexual act, the Board shall give this factor limited weight.
  ⟨.duty, "though statutorily criminal, sexual act, the Board", (.fact "If the age difference between the sex offender and the victim was five years or less and there was credible evidence of a consensual"), .no, "give this factor limited weight", [⟨"five years or less",.le,5,1,"year"⟩], (.fact "give this factor limited weight"), .review, 289659⟩,
  -- (Mann et al., 2010; Levenson et al., 2008;
  ⟨.statement, "", .yes, .no, "(Mann et al., 2010; Levenson et al., 2008;", [], (.fact "(Mann et al., 2010; Levenson et al., 2008;"), .nonoperative, 289660⟩,
  -- Hanson et al. 2007; Hanson & Morton-Bourgon, 2005)
  ⟨.statement, "", .yes, .no, "Hanson et al. 2007; Hanson & Morton-Bourgon, 2005)", [], (.fact "Hanson et al. 2007; Hanson & Morton-Bourgon, 2005)"), .nonoperative, 289661⟩,
  -- (b) Adult Female. Factor 3 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 3", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289662⟩,
  -- (Freeman and Sandler, 2008) (c) Juvenile .
  ⟨.statement, "", .yes, .no, "(Freeman and Sandler, 2008) (c) Juvenile .", [], (.fact "(Freeman and Sandler, 2008) (c) Juvenile ."), .nonoperative, 289663⟩,
  -- Factor 3 does not apply to juvenile sex offenders.
  ⟨.exceptionRule, "Factor 3", .yes, .no, "juvenile sex offenders", [], (.fact "juvenile sex offenders"), .draft, 289664⟩,
  -- Factor 27 addresses juvenile sex offenders who target child victims, including adults whose only sex offense(s) or sexual misconduct were committed as a juvenile.
  ⟨.statement, "", .yes, .no, "Factor 27 addresses juvenile sex offenders who target child victims, including adults whose only sex offense(s) or sexual misconduct were committed as a juvenile.", [], (.fact "Factor 27 addresses juvenile sex offenders who target child victims, including adults whose only sex offense(s) or sexual misconduct were committed as a juvenile."), .nonoperative, 289665⟩,
  -- (4) Factor 4: Age at First Offense.
  ⟨.statement, "", .yes, .no, "(4) Factor 4: Age at First Offense.", [], (.fact "(4) Factor 4: Age at First Offense."), .nonoperative, 289666⟩,
  -- (a) Adult Male. Age at first offense is an important variable related to risk of re-offense and degree of sexual deviance.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Age at first offense is an important variable related to risk of re-offense and degree of sexual deviance.", [], (.fact "(a) Adult Male. Age at first offense is an important variable related to risk of re-offense and degree of sexual deviance."), .nonoperative, 289667⟩,
  -- Sex offenders who manifested an early onset and persistence of deviant sexual interests or behaviors are at a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Sex offenders who manifested an early onset and persistence of deviant sexual interests or behaviors are at a high risk of re-offense and degree of dangerousness.", [], (.fact "Sex offenders who manifested an early onset and persistence of deviant sexual interests or behaviors are at a high risk of re-offense and degree of dangerousness."), .nonoperative, 289668⟩,
  -- Factor 4 applies to sex offenders who committed their first detected sex offense(s) or sexual misconduct as a juvenile and continued to commit sex offense(s) or sexual misconduct at 21 years old.
  ⟨.scope, "Factor 4", .yes, .no, "sex offenders who committed their first detected sex offense(s) or sexual misconduct as a juvenile and continued to commit sex offense(s) or sexual misconduct at 21 years old", [], (.fact "sex offenders who committed their first detected sex offense(s) or sexual misconduct as a juvenile and continued to commit sex offense(s) or sexual misconduct at 21 years old"), .review, 289669⟩,
  -- 803 CMR 1.33(4)(a) includes adults whose only sex offense(s) were committed as juveniles.
  ⟨.inclusion, "803 CMR 1.33(4)(a)", .yes, .no, "adults whose only sex offense(s) were committed as juveniles", [], (.fact "adults whose only sex offense(s) were committed as juveniles"), .review, 289670⟩,
  -- (Skelton and Vess, 2008; Hanson and Harris, 2000)
  ⟨.statement, "", .yes, .no, "(Skelton and Vess, 2008; Hanson and Harris, 2000)", [], (.fact "(Skelton and Vess, 2008; Hanson and Harris, 2000)"), .nonoperative, 289671⟩,
  -- (b) Adult Female. Factor 4 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 4", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289672⟩,
  -- (Freeman and Sandler, 2008) (c) Juvenile.
  ⟨.statement, "", .yes, .no, "(Freeman and Sandler, 2008) (c) Juvenile.", [], (.fact "(Freeman and Sandler, 2008) (c) Juvenile."), .nonoperative, 289673⟩,
  -- Factor 4 applies to juvenile sex offenders who committed their first sex offense(s) or sexual misconduct when they were younger than 13 years old, were detected, and then continued to engage in sex offense(s) or sexual misconduct at 14 years of age or older.
  ⟨.scope, "Factor 4", (.fact "when they were younger than 13 years old, were detected, and then continued to engage in sex offense(s) or sexual misconduct at 14 years of age or older"), .no, "juvenile sex offenders who committed their first sex offense(s) or sexual misconduct", [], (.fact "juvenile sex offenders who committed their first sex offense(s) or sexual misconduct"), .review, 289674⟩,
  -- (Prentky, et al., 2010; Prescott, 2006)
  ⟨.statement, "", .yes, .no, "(Prentky, et al., 2010; Prescott, 2006)", [], (.fact "(Prentky, et al., 2010; Prescott, 2006)"), .nonoperative, 289675⟩,
  -- (5) Factor 5: Adjudicated Sexually Dangerous Person or Released from Civil Commitment.
  ⟨.statement, "", .yes, .no, "(5) Factor 5: Adjudicated Sexually Dangerous Person or Released from Civil Commitment.", [], (.fact "(5) Factor 5: Adjudicated Sexually Dangerous Person or Released from Civil Commitment."), .nonoperative, 289676⟩,
  -- (a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(v), the Board views any sex offender who has been adjudicated as a sexually dangerous person, pursuant to M.G.L. c. 123A or the equivalent in another state, whether he has been released or not, to present a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(v), the Board views any sex offender who has been adjudicated as a sexually dangerous person, pursuant to M.G.L. c. 123A or the equivalent in another state, whether he has been released or not, to present a high risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(v), the Board views any sex offender who has been adjudicated as a sexually dangerous person, pursuant to M.G.L. c. 123A or the equivalent in another state, whether he has been released or not, to present a high risk of re-offense and degree of dangerousness."), .nonoperative, 289677⟩,
  -- Because of the statutory differences between the criteria and legal process for civilly committing sexually dangerous persons and classifying sex offenders living in the community, the Board uses criteria to determine a sex offender's risk of reoffending and degree of dangerousness that are different from those used by the courts in a sexually dangerous person proceeding.
  ⟨.statement, "", .yes, .no, "Because of the statutory differences between the criteria and legal process for civilly committing sexually dangerous persons and classifying sex offenders living in the community, the Board uses criteria to determine a sex offender's risk of reoffending and degree of dangerousness that are different from those used by the courts in a sexually dangerous person proceeding.", [], (.fact "Because of the statutory differences between the criteria and legal process for civilly committing sexually dangerous persons and classifying sex offenders living in the community, the Board uses criteria to determine a sex offender's risk of reoffending and degree of dangerousness that are different from those used by the courts in a sexually dangerous person proceeding."), .nonoperative, 289678⟩,
  -- (Knight & Thornton, 2007; Prentky & Lee, 2007;
  ⟨.statement, "", .yes, .no, "(Knight & Thornton, 2007; Prentky & Lee, 2007;", [], (.fact "(Knight & Thornton, 2007; Prentky & Lee, 2007;"), .nonoperative, 289679⟩,
  -- Prentky, Knight & Lee, 1997) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Prentky, Knight & Lee, 1997) (b) Adult Female.", [], (.fact "Prentky, Knight & Lee, 1997) (b) Adult Female."), .nonoperative, 289680⟩
]
def art16111p3 : Array Rule := #[
  -- Factor 5 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 5", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289681⟩,
  -- (c) Juvenile. Factor 5 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 5", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289682⟩,
  -- (6) Factor 6: Maximum Term of Incarceration.
  ⟨.statement, "", .yes, .no, "(6) Factor 6: Maximum Term of Incarceration.", [], (.fact "(6) Factor 6: Maximum Term of Incarceration."), .nonoperative, 289683⟩,
  -- (a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(vi), the Board considers sex offenders who declined early release, specifically to avoid community supervision or due to his own concerns of re-offending, as presenting a high risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(vi), the Board considers sex offenders who declined early release, specifically to avoid community supervision or due to his own concerns of re-offending, as presenting a high risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(a)(vi), the Board considers sex offenders who declined early release, specifically to avoid community supervision or due to his own concerns of re-offending, as presenting a high risk of re-offense and degree of dangerousness."), .nonoperative, 289684⟩,
  -- 803 CMR 1.33(6)(a) includes adults whose only sex offense(s) were committed as a juvenile, but who were incarcerated for other offenses as an adult.
  ⟨.inclusion, "803 CMR 1.33(6)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile, but who were incarcerated for other offenses as an adult", [], (.fact "adults whose only sex offense(s) were committed as a juvenile, but who were incarcerated for other offenses as an adult"), .review, 289685⟩,
  -- (b) Adult Female. Factor 6 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 6", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289686⟩,
  -- (c) Juvenile. Factor 6 does not apply to juvenile sex offenders except as noted above.
  ⟨.exceptionRule, "Juvenile. Factor 6", .yes, (.fact "except as noted above"), "juvenile sex offenders", [], (.fact "juvenile sex offenders"), .review, 289687⟩,
  -- RISK-ELEVATING FACTORS: (7) Factor 7: Relationship between Sex Offender and Victim.
  ⟨.statement, "", .yes, .no, "RISK-ELEVATING FACTORS: (7) Factor 7: Relationship between Sex Offender and Victim.", [], (.fact "RISK-ELEVATING FACTORS: (7) Factor 7: Relationship between Sex Offender and Victim."), .nonoperative, 289688⟩,
  -- The relationship between an offender and the victim at the time of the sex offense or sexual misconduct is an important variable in determining risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "The relationship between an offender and the victim at the time of the sex offense or sexual misconduct is an important variable in determining risk of re-offense and degree of dangerousness.", [], (.fact "The relationship between an offender and the victim at the time of the sex offense or sexual misconduct is an important variable in determining risk of re-offense and degree of dangerousness."), .nonoperative, 289689⟩,
  -- Hearing examiners should be guided by the Static-99R's coding rules regarding victim-offender relationship where it is not explicitly defined below.
  ⟨.procedure, "Hearing examiners", (.fact "where it is not explicitly defined below"), .no, "be guided by the Static-99R's coding rules regarding victim-offender relationship", [], (.fact "be guided by the Static-99R's coding rules regarding victim-offender relationship"), .review, 289690⟩,
  -- Where the offender was mistaken or unaware of a familial relationship, the offender's actual knowledge should control the determination of the relationship type.
  ⟨.procedure, "the offender's actual knowledge", (.fact "Where the offender was mistaken or unaware of a familial relationship"), .no, "control the determination of the relationship type", [], (.fact "control the determination of the relationship type"), .review, 289691⟩,
  -- (Phenix, 2016). Although there are three distinct relationships, research shows there is a high percentage of crossover offending among the three relationship types.
  ⟨.statement, "", .yes, .no, "(Phenix, 2016). Although there are three distinct relationships, research shows there is a high percentage of crossover offending among the three relationship types.", [], (.fact "(Phenix, 2016). Although there are three distinct relationships, research shows there is a high percentage of crossover offending among the three relationship types."), .nonoperative, 289692⟩,
  -- This should be considered when looking at an offender's risk of re-offense, degree of dangerousness and whether public safety requires dissemination of the offender's information.
  ⟨.procedure, "This", (.fact "when looking at an offender's risk of re-offense, degree of dangerousness and whether public safety requires dissemination of the offender's information"), .no, "be considered", [], (.fact "be considered"), .review, 289693⟩,
  -- (Simons, 2017; Kleban, et. al., 2013;
  ⟨.statement, "", .yes, .no, "(Simons, 2017; Kleban, et. al., 2013;", [], (.fact "(Simons, 2017; Kleban, et. al., 2013;"), .nonoperative, 289694⟩,
  -- Heil, et. al., 2003) (a) Definitions 1.
  ⟨.statement, "", .yes, .no, "Heil, et. al., 2003) (a) Definitions 1.", [], (.fact "Heil, et. al., 2003) (a) Definitions 1."), .nonoperative, 289695⟩,
  -- Intrafamilial Relationships 2. Any persons whose marriage to the offender would be prohibited pursuant to M.G.L. c. 207, §§ 1 through 3;
  ⟨.statement, "", .yes, .no, "Intrafamilial Relationships 2. Any persons whose marriage to the offender would be prohibited pursuant to M.G.L. c. 207, §§ 1 through 3;", [], (.fact "Intrafamilial Relationships 2. Any persons whose marriage to the offender would be prohibited pursuant to M.G.L. c. 207, §§ 1 through 3;"), .nonoperative, 289696⟩,
  -- 3. Any person whose relationship to the offender would prohibit marriage pursuant to M.G.L., c. 207, §§ 1 through 3 if they were the opposite sex, but who are of the same sex, i.e. father and son or mother and daughter;
  ⟨.statement, "", .yes, .no, "3. Any person whose relationship to the offender would prohibit marriage pursuant to M.G.L., c. 207, §§ 1 through 3 if they were the opposite sex, but who are of the same sex, i.e. father and son or mother and daughter;", [], (.fact "3. Any person whose relationship to the offender would prohibit marriage pursuant to M.G.L., c. 207, §§ 1 through 3 if they were the opposite sex, but who are of the same sex, i.e. father and son or mother and daughter;"), .nonoperative, 289697⟩,
  -- 3. Legally married spouses; 4. Adoptive children, first cousins, brothers- and sisters-in-law;
  ⟨.statement, "", .yes, .no, "3. Legally married spouses; 4. Adoptive children, first cousins, brothers- and sisters-in-law;", [], (.fact "3. Legally married spouses; 4. Adoptive children, first cousins, brothers- and sisters-in-law;"), .nonoperative, 289698⟩,
  -- and 5. Any persons who are family member substitutes (e.g., foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for two or more years prior to the offending behavior.
  ⟨.statement, "", .yes, .no, "and 5. Any persons who are family member substitutes (e.g., foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for two or more years prior to the offending behavior.", [], (.fact "and 5. Any persons who are family member substitutes (e.g., foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for two or more years prior to the offending behavior."), .nonoperative, 289699⟩,
  -- A divorce or separation between spouses or separation between live-in partners may impact the nature of the offender and victim's relationship.
  ⟨.permission, "A divorce or separation between spouses or separation between live-in partners", .yes, .no, "impact the nature of the offender and victim's relationship", [], (.fact "impact the nature of the offender and victim's relationship"), .review, 289700⟩,
  -- An ex-spouse or ex-live-in partner remains intrafamilial to the offender forever.
  ⟨.statement, "", .yes, .no, "An ex-spouse or ex-live-in partner remains intrafamilial to the offender forever.", [], (.fact "An ex-spouse or ex-live-in partner remains intrafamilial to the offender forever."), .nonoperative, 289701⟩,
  -- However, when considering the relationship between the offender and the family members of an ex-spouse or ex-live-in partner, the hearing examiner should be guided by the length of time the offender was in the family role, the length of the separation and the nature of the current relationship prior to the start of offending.
  ⟨.procedure, "However, the hearing examiner", (.fact "when considering the relationship between the offender and the family members of an ex-spouse or ex-live-in partner"), .no, "be guided by the length of time the offender was in the family role, the length of the separation and the nature of the current relationship prior to the start of offending", [], (.fact "be guided by the length of time the offender was in the family role, the length of the separation and the nature of the current relationship prior to the start of offending"), .review, 289702⟩,
  -- Offenders who only targeted intrafamilial victims may be at a lower risk to reoffend as compared to offenders who targeted unrelated victims.
  ⟨.permission, "Offenders", (.fact "who only targeted intrafamilial victims"), .no, "be at a lower risk to reoffend as compared to offenders who targeted unrelated victims", [], (.fact "be at a lower risk to reoffend as compared to offenders who targeted unrelated victims"), .review, 289703⟩,
  -- Having an intrafamilial victim is not a risk mitigating, nor risk elevating, factor.
  ⟨.statement, "", .yes, .no, "Having an intrafamilial victim is not a risk mitigating, nor risk elevating, factor.", [], (.fact "Having an intrafamilial victim is not a risk mitigating, nor risk elevating, factor."), .nonoperative, 289704⟩
]
def art16111p4 : Array Rule := #[
  -- It is included for definitional purposes only.
  ⟨.statement, "", .yes, .no, "It is included for definitional purposes only.", [], (.fact "It is included for definitional purposes only."), .nonoperative, 289705⟩,
  -- (2) Extrafamilial Relationships (a) Any person who has a recognizable non-intrafamilial relationship with the offender, such as a friend, co-worker, or acquaintance whom they have known for over 24 hours prior to the onset of the offending behavior;
  ⟨.statement, "", .yes, .no, "(2) Extrafamilial Relationships (a) Any person who has a recognizable non-intrafamilial relationship with the offender, such as a friend, co-worker, or acquaintance whom they have known for over 24 hours prior to the onset of the offending behavior;", [], (.fact "(2) Extrafamilial Relationships (a) Any person who has a recognizable non-intrafamilial relationship with the offender, such as a friend, co-worker, or acquaintance whom they have known for over 24 hours prior to the onset of the offending behavior;"), .nonoperative, 289706⟩,
  -- and (b) Any persons who are family member substitutes (e.g. foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for less than two years prior to the offending behavior.
  ⟨.statement, "", .yes, .no, "and (b) Any persons who are family member substitutes (e.g. foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for less than two years prior to the offending behavior.", [⟨"less than two years",.lt,2,1,"year"⟩], (.fact "and (b) Any persons who are family member substitutes (e.g. foster, step-relatives, or any other type of familial household live-in relationship) who lived in the same household with the offender for less than two years prior to the offending behavior."), .nonoperative, 289707⟩,
  -- (3) Stranger Relationships. (a) A victim is considered a stranger if the victim did not know the offender (or vice versa) 24 hours before the offense.
  ⟨.statement, "", .yes, .no, "(3) Stranger Relationships. (a) A victim is considered a stranger if the victim did not know the offender (or vice versa) 24 hours before the offense.", [], (.fact "(3) Stranger Relationships. (a) A victim is considered a stranger if the victim did not know the offender (or vice versa) 24 hours before the offense."), .nonoperative, 289708⟩,
  -- For victims contacted over the internet, the offense must occur less than 24 hours after the initial communication.
  ⟨.duty, "For victims contacted over the internet, the offense", .yes, .no, "occur less than 24 hours after the initial communication", [⟨"less than 24 hours",.lt,24,1,"hour"⟩], (.fact "occur less than 24 hours after the initial communication"), .draft, 289709⟩,
  -- In internet crimes or some in person crimes, if the offender was known to the victim but disguised themselves such that the victim did not know who the sex offender was, their relationship would be considered that of strangers if they engaged in crimes under such pretense.
  ⟨.statement, "", .yes, .no, "In internet crimes or some in person crimes, if the offender was known to the victim but disguised themselves such that the victim did not know who the sex offender was, their relationship would be considered that of strangers if they engaged in crimes under such pretense.", [], (.fact "In internet crimes or some in person crimes, if the offender was known to the victim but disguised themselves such that the victim did not know who the sex offender was, their relationship would be considered that of strangers if they engaged in crimes under such pretense."), .nonoperative, 289710⟩,
  -- If either knew the other for more than 24 hours, their relationship would be extrafamilial.
  ⟨.statement, "", .yes, .no, "If either knew the other for more than 24 hours, their relationship would be extrafamilial.", [⟨"more than 24 hours",.gt,24,1,"hour"⟩], (.fact "If either knew the other for more than 24 hours, their relationship would be extrafamilial."), .nonoperative, 289711⟩,
  -- Knowing someone includes any memorable interaction such as a passing hello or interacting as a store clerk.
  ⟨.inclusion, "Knowing someone", .yes, .no, "any memorable interaction such as a passing hello or interacting as a store clerk", [], (.fact "any memorable interaction such as a passing hello or interacting as a store clerk"), .review, 289712⟩,
  -- Knowing someone without ever interacting would render the victim a stranger.
  ⟨.statement, "", .yes, .no, "Knowing someone without ever interacting would render the victim a stranger.", [], (.fact "Knowing someone without ever interacting would render the victim a stranger."), .nonoperative, 289713⟩,
  -- (b) Position of Trust. The Board gives special consideration to offenders who committed a sex offense while in a position of trust as established by their profession or role with the victim.
  ⟨.statement, "", .yes, .no, "(b) Position of Trust. The Board gives special consideration to offenders who committed a sex offense while in a position of trust as established by their profession or role with the victim.", [], (.fact "(b) Position of Trust. The Board gives special consideration to offenders who committed a sex offense while in a position of trust as established by their profession or role with the victim."), .nonoperative, 289714⟩,
  -- These offenders present an increased degree of dangerousness because they violate the victim's and the public's sense of trust, safety and security.
  ⟨.statement, "", .yes, .no, "These offenders present an increased degree of dangerousness because they violate the victim's and the public's sense of trust, safety and security.", [], (.fact "These offenders present an increased degree of dangerousness because they violate the victim's and the public's sense of trust, safety and security."), .nonoperative, 289715⟩,
  -- Position of trust only applies to extrafamilial and stranger relationships.
  ⟨.scope, "Position of trust only", .yes, .no, "extrafamilial and stranger relationships", [], (.fact "extrafamilial and stranger relationships"), .review, 289716⟩,
  -- (c) Adult Male. Having victims outside the family relationship is empirically related to an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(c) Adult Male. Having victims outside the family relationship is empirically related to an increased risk of re-offense.", [], (.fact "(c) Adult Male. Having victims outside the family relationship is empirically related to an increased risk of re-offense."), .nonoperative, 289717⟩,
  -- The number of potential victims substantially increases when offenders choose to sexually offend against extrafamilial victims.
  ⟨.statement, "", .yes, .no, "The number of potential victims substantially increases when offenders choose to sexually offend against extrafamilial victims.", [], (.fact "The number of potential victims substantially increases when offenders choose to sexually offend against extrafamilial victims."), .nonoperative, 289718⟩,
  -- Offenders who offended while in a position of trust have an increased degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Offenders who offended while in a position of trust have an increased degree of dangerousness.", [], (.fact "Offenders who offended while in a position of trust have an increased degree of dangerousness."), .nonoperative, 289719⟩,
  -- Offenders who have sexually offended against a stranger victim have a higher risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who targeted victims known to them.
  ⟨.statement, "", .yes, .no, "Offenders who have sexually offended against a stranger victim have a higher risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who targeted victims known to them.", [], (.fact "Offenders who have sexually offended against a stranger victim have a higher risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who targeted victims known to them."), .nonoperative, 289720⟩,
  -- (Stroebel, et. al., 2012; Knight and Thornton, 2007;
  ⟨.statement, "", .yes, .no, "(Stroebel, et. al., 2012; Knight and Thornton, 2007;", [], (.fact "(Stroebel, et. al., 2012; Knight and Thornton, 2007;"), .nonoperative, 289721⟩,
  -- Harris et al., 2003; Hanson and Harris, 2000;
  ⟨.statement, "", .yes, .no, "Harris et al., 2003; Hanson and Harris, 2000;", [], (.fact "Harris et al., 2003; Hanson and Harris, 2000;"), .nonoperative, 289722⟩,
  -- Hanson and Bussiere, 1998) (d) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Bussiere, 1998) (d) Adult Female.", [], (.fact "Hanson and Bussiere, 1998) (d) Adult Female."), .nonoperative, 289723⟩,
  -- Factor 7 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 7", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289724⟩,
  -- (Vandiver, et. al., 2018; Poels, 2007;
  ⟨.statement, "", .yes, .no, "(Vandiver, et. al., 2018; Poels, 2007;", [], (.fact "(Vandiver, et. al., 2018; Poels, 2007;"), .nonoperative, 289725⟩,
  -- Williams and Nicholaichuk, 2001) (e) Juvenile.
  ⟨.statement, "", .yes, .no, "Williams and Nicholaichuk, 2001) (e) Juvenile.", [], (.fact "Williams and Nicholaichuk, 2001) (e) Juvenile."), .nonoperative, 289726⟩,
  -- Juvenile sex offenders who offend while in a position of trust have an increased degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Juvenile sex offenders who offend while in a position of trust have an increased degree of dangerousness.", [], (.fact "Juvenile sex offenders who offend while in a position of trust have an increased degree of dangerousness."), .nonoperative, 289727⟩,
  -- Juvenile sex offenders who have sexually offended against a stranger victim have an increased risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who target victims known to them.
  ⟨.statement, "", .yes, .no, "Juvenile sex offenders who have sexually offended against a stranger victim have an increased risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who target victims known to them.", [], (.fact "Juvenile sex offenders who have sexually offended against a stranger victim have an increased risk of re-offense and present a greater degree of dangerousness to the safety and welfare of the public than offenders who target victims known to them."), .nonoperative, 289728⟩
]
def art16111p5 : Array Rule := #[
  -- 803 CMR 1.33(7)(e) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(7)(e)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289729⟩,
  -- (Rich, 2017; Miccio-Fonseca and Rasmusen, 2009;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; Miccio-Fonseca and Rasmusen, 2009;", [], (.fact "(Rich, 2017; Miccio-Fonseca and Rasmusen, 2009;"), .nonoperative, 289730⟩,
  -- Powers-Sawyer and Miner, 2009; Hendriks and Bijlevild, 2008;
  ⟨.statement, "", .yes, .no, "Powers-Sawyer and Miner, 2009; Hendriks and Bijlevild, 2008;", [], (.fact "Powers-Sawyer and Miner, 2009; Hendriks and Bijlevild, 2008;"), .nonoperative, 289731⟩,
  -- McCann and Lussier, 2008; Gerhold, et al., 2007;
  ⟨.statement, "", .yes, .no, "McCann and Lussier, 2008; Gerhold, et al., 2007;", [], (.fact "McCann and Lussier, 2008; Gerhold, et al., 2007;"), .nonoperative, 289732⟩,
  -- Worling and Langstrom, 2006; Heilbrun, et al., 2005;
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006; Heilbrun, et al., 2005;", [], (.fact "Worling and Langstrom, 2006; Heilbrun, et al., 2005;"), .nonoperative, 289733⟩,
  -- Worling and Curwen, 2001;) (8) Factor 8: Weapon, Violence, or Infliction of Bodily Injury.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001;) (8) Factor 8: Weapon, Violence, or Infliction of Bodily Injury.", [], (.fact "Worling and Curwen, 2001;) (8) Factor 8: Weapon, Violence, or Infliction of Bodily Injury."), .nonoperative, 289734⟩,
  -- (a) Adult Male. Sex offenses or sexual misconduct are inherently violent, but not necessarily in a physical sense.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenses or sexual misconduct are inherently violent, but not necessarily in a physical sense.", [], (.fact "(a) Adult Male. Sex offenses or sexual misconduct are inherently violent, but not necessarily in a physical sense."), .nonoperative, 289735⟩,
  -- Sex offenders who used or threatened to use violence or weapons, or caused bodily injury during the commission of their sex offense(s) or sexual misconduct present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Sex offenders who used or threatened to use violence or weapons, or caused bodily injury during the commission of their sex offense(s) or sexual misconduct present an increased risk of re-offense and degree of dangerousness.", [], (.fact "Sex offenders who used or threatened to use violence or weapons, or caused bodily injury during the commission of their sex offense(s) or sexual misconduct present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289736⟩,
  -- These behaviors may be indicative of sexual arousal to violence or an antisocial orientation.
  ⟨.permission, "These behaviors", .yes, .no, "be indicative of sexual arousal to violence or an antisocial orientation", [], (.fact "be indicative of sexual arousal to violence or an antisocial orientation"), .review, 289737⟩,
  -- Any force or threat of force beyond that necessary to commit the sexual offense(s) or sexual misconduct shall constitute violence.
  ⟨.construction, "Any force or threat of force beyond", (.fact "that necessary to commit the sexual offense(s) or sexual misconduct"), .no, "constitute violence", [], (.fact "constitute violence"), .review, 289738⟩,
  -- Any object used to injure, incapacitate, penetrate, force, or threaten the victim during the sex offense(s) or sexual misconduct shall be considered a weapon.
  ⟨.construction, "Any object used to injure, incapacitate, penetrate, force, or threaten the victim during the sex offense(s) or sexual misconduct", .yes, .no, "be considered a weapon", [], (.fact "be considered a weapon"), .review, 289739⟩,
  -- Any injury, including but not limited to strangulation, bruises, abrasions, and cuts, or any injury requiring medical attention other than for investigative purposes that is sustained by the victim during the sexual offense(s) or sexual misconduct shall be deemed bodily injury.
  ⟨.construction, "Any injury, including but not limited to strangulation, bruises, abrasions, and cuts, or any injury requiring medical attention", .yes, (.fact "other than for investigative purposes that is sustained by the victim during the sexual offense(s) or sexual misconduct"), "shall be deemed bodily injury", [], (.fact "shall be deemed bodily injury"), .review, 289740⟩,
  -- (Mokres et al., 2012; Mann et al., 2010;
  ⟨.statement, "", .yes, .no, "(Mokres et al., 2012; Mann et al., 2010;", [], (.fact "(Mokres et al., 2012; Mann et al., 2010;"), .nonoperative, 289741⟩,
  -- Knight and Thornton, 2007; Harris et al., 2003;
  ⟨.statement, "", .yes, .no, "Knight and Thornton, 2007; Harris et al., 2003;", [], (.fact "Knight and Thornton, 2007; Harris et al., 2003;"), .nonoperative, 289742⟩,
  -- Epperson et al., 1999; Boer et al., 1997)
  ⟨.statement, "", .yes, .no, "Epperson et al., 1999; Boer et al., 1997)", [], (.fact "Epperson et al., 1999; Boer et al., 1997)"), .nonoperative, 289743⟩,
  -- (b) Adult Female. Factor 8 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 8", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289744⟩,
  -- (Poels, 2007) (c) Juvenile. Factor 8 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "(Poels, 2007) (c) Juvenile. Factor 8", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289745⟩,
  -- (Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;", [], (.fact "(Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;"), .nonoperative, 289746⟩,
  -- Curwen and Costin, 2007; Worling and Langstrom, 2006;
  ⟨.statement, "", .yes, .no, "Curwen and Costin, 2007; Worling and Langstrom, 2006;", [], (.fact "Curwen and Costin, 2007; Worling and Langstrom, 2006;"), .nonoperative, 289747⟩,
  -- Prentky and Righthand, 2003; Worling and Curwen, 2001)
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003; Worling and Curwen, 2001)", [], (.fact "Prentky and Righthand, 2003; Worling and Curwen, 2001)"), .nonoperative, 289748⟩,
  -- (9) Factor 9: Substance Use. (a) Adult Male.
  ⟨.statement, "", .yes, .no, "(9) Factor 9: Substance Use. (a) Adult Male.", [], (.fact "(9) Factor 9: Substance Use. (a) Adult Male."), .nonoperative, 289749⟩,
  -- Drugs and alcohol are behavioral disinhibitors.
  ⟨.statement, "", .yes, .no, "Drugs and alcohol are behavioral disinhibitors.", [], (.fact "Drugs and alcohol are behavioral disinhibitors."), .nonoperative, 289750⟩,
  -- Substance use may increase an offender's risk of re-offense.
  ⟨.permission, "Substance use", .yes, .no, "increase an offender's risk of re-offense", [], (.fact "increase an offender's risk of re-offense"), .draft, 289751⟩,
  -- Factor 9 applies when the sex offender has a history of substance use, demonstrates active substance use, or when the offender's substance use was a contributing factor in the sexual misconduct.
  ⟨.statement, "", .yes, .no, "Factor 9 applies when the sex offender has a history of substance use, demonstrates active substance use, or when the offender's substance use was a contributing factor in the sexual misconduct.", [], (.fact "Factor 9 applies when the sex offender has a history of substance use, demonstrates active substance use, or when the offender's substance use was a contributing factor in the sexual misconduct."), .nonoperative, 289752⟩
]
def art16111p6 : Array Rule := #[
  -- The Board shall consider the sex offender's substance use history, diagnosis, treatment history, and/or engagement in recovery support services inclusive of peer support services when determining the weight given to Factor 9.
  ⟨.duty, "The Board", (.fact "when determining the weight given to Factor 9"), .no, "consider the sex offender's substance use history, diagnosis, treatment history, and/or engagement in recovery support services inclusive of peer support services", [], (.fact "consider the sex offender's substance use history, diagnosis, treatment history, and/or engagement in recovery support services inclusive of peer support services"), .review, 289753⟩,
  -- 803 CMR 1.33(9)(a) includes adults whose only sex offense(s) were committed as a juvenile, unless the substance use was time-limited experimentation during adolescence.
  ⟨.inclusion, "803 CMR 1.33(9)(a)", .yes, (.fact "unless the substance use was time-limited experimentation during adolescence"), "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289754⟩,
  -- (Abracen et al., 2017; Hamdi and Knight, 2012;
  ⟨.statement, "", .yes, .no, "(Abracen et al., 2017; Hamdi and Knight, 2012;", [], (.fact "(Abracen et al., 2017; Hamdi and Knight, 2012;"), .nonoperative, 289755⟩,
  -- Looman and Abracen, 2011; Bonta and Andrews, 2007;
  ⟨.statement, "", .yes, .no, "Looman and Abracen, 2011; Bonta and Andrews, 2007;", [], (.fact "Looman and Abracen, 2011; Bonta and Andrews, 2007;"), .nonoperative, 289756⟩,
  -- Hanson et al., 2007; Douglas and Skeem, 2005;
  ⟨.statement, "", .yes, .no, "Hanson et al., 2007; Douglas and Skeem, 2005;", [], (.fact "Hanson et al., 2007; Douglas and Skeem, 2005;"), .nonoperative, 289757⟩,
  -- Hanson and Harris, 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Harris, 2000) (b) Adult Female.", [], (.fact "Hanson and Harris, 2000) (b) Adult Female."), .nonoperative, 289758⟩,
  -- Factor 9 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 9", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289759⟩,
  -- (Vandiver, et. al., 2018; Cortoni, 2010;
  ⟨.statement, "", .yes, .no, "(Vandiver, et. al., 2018; Cortoni, 2010;", [], (.fact "(Vandiver, et. al., 2018; Cortoni, 2010;"), .nonoperative, 289760⟩,
  -- Ford, 2010; Rousseau and Cortoni, 2010;
  ⟨.statement, "", .yes, .no, "Ford, 2010; Rousseau and Cortoni, 2010;", [], (.fact "Ford, 2010; Rousseau and Cortoni, 2010;"), .nonoperative, 289761⟩,
  -- Sandler and Freeman, 2009; Giguere and Bumby, 2007;
  ⟨.statement, "", .yes, .no, "Sandler and Freeman, 2009; Giguere and Bumby, 2007;", [], (.fact "Sandler and Freeman, 2009; Giguere and Bumby, 2007;"), .nonoperative, 289762⟩,
  -- Hanson et al., 2007; Vandiver and Kercher, 2004;
  ⟨.statement, "", .yes, .no, "Hanson et al., 2007; Vandiver and Kercher, 2004;", [], (.fact "Hanson et al., 2007; Vandiver and Kercher, 2004;"), .nonoperative, 289763⟩,
  -- Hart et al., 2003) (c) Juvenile. Factor 9 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Hart et al., 2003) (c) Juvenile. Factor 9", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289764⟩,
  -- (Rich, 2017; Heilbrun, et al., 2005)
  ⟨.statement, "", .yes, .no, "(Rich, 2017; Heilbrun, et al., 2005)", [], (.fact "(Rich, 2017; Heilbrun, et al., 2005)"), .nonoperative, 289765⟩,
  -- (10) Factor 10: Contact with Criminal Justice System.
  ⟨.statement, "", .yes, .no, "(10) Factor 10: Contact with Criminal Justice System.", [], (.fact "(10) Factor 10: Contact with Criminal Justice System."), .nonoperative, 289766⟩,
  -- (a) Adult Male. Individuals are expected to comply with the law.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Individuals are expected to comply with the law.", [], (.fact "(a) Adult Male. Individuals are expected to comply with the law."), .nonoperative, 289767⟩,
  -- The Board shall consider the sex offender's disregard for rules, laws, and the violation of the rights of others.
  ⟨.duty, "The Board", .yes, .no, "consider the sex offender's disregard for rules, laws, and the violation of the rights of others", [], (.fact "consider the sex offender's disregard for rules, laws, and the violation of the rights of others"), .review, 289768⟩,
  -- Lawlessness and antisocial behavior are indicative of an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Lawlessness and antisocial behavior are indicative of an increased risk of re-offense and degree of dangerousness.", [], (.fact "Lawlessness and antisocial behavior are indicative of an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289769⟩,
  -- The sex offender's pattern of criminal behavior weighs heavily in Factor 10's application.
  ⟨.statement, "", .yes, .no, "The sex offender's pattern of criminal behavior weighs heavily in Factor 10's application.", [], (.fact "The sex offender's pattern of criminal behavior weighs heavily in Factor 10's application."), .nonoperative, 289770⟩,
  -- The Board shall consider, but is not limited to: 1. the number and type of criminal charges;
  ⟨.duty, "The Board", .yes, .no, "consider, but is not limited to: 1. the number and type of criminal charges", [], (.fact "consider, but is not limited to: 1. the number and type of criminal charges"), .review, 289771⟩,
  -- 2. the number and type of criminal dispositions;
  ⟨.statement, "", .yes, .no, "2. the number and type of criminal dispositions;", [], (.fact "2. the number and type of criminal dispositions;"), .nonoperative, 289772⟩,
  -- 3. the number of abuse prevention or harassment prevention orders;
  ⟨.statement, "", .yes, .no, "3. the number of abuse prevention or harassment prevention orders;", [], (.fact "3. the number of abuse prevention or harassment prevention orders;"), .nonoperative, 289773⟩,
  -- and 4. the dates of criminal conduct.
  ⟨.statement, "", .yes, .no, "and 4. the dates of criminal conduct.", [], (.fact "and 4. the dates of criminal conduct."), .nonoperative, 289774⟩,
  -- When classifying adults whose only sex offense(s) were committed as a juvenile, the Board shall consider their entire criminal history.
  ⟨.duty, "the Board", (.fact "When classifying adults whose only sex offense(s) were committed as a juvenile"), .no, "consider their entire criminal history", [], (.fact "consider their entire criminal history"), .draft, 289775⟩,
  -- (Boutwell, et al., 2013; Thorton, 2013, Duwe and Freske, 2012;
  ⟨.statement, "", .yes, .no, "(Boutwell, et al., 2013; Thorton, 2013, Duwe and Freske, 2012;", [], (.fact "(Boutwell, et al., 2013; Thorton, 2013, Duwe and Freske, 2012;"), .nonoperative, 289776⟩
]
def art16111p7 : Array Rule := #[
  -- Hanson and Bourgon, 2005; Harris et al., 2003;
  ⟨.statement, "", .yes, .no, "Hanson and Bourgon, 2005; Harris et al., 2003;", [], (.fact "Hanson and Bourgon, 2005; Harris et al., 2003;"), .nonoperative, 289777⟩,
  -- Hanson and Bussière, 1998) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Bussière, 1998) (b) Adult Female.", [], (.fact "Hanson and Bussière, 1998) (b) Adult Female."), .nonoperative, 289778⟩,
  -- Factor 10 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 10", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289779⟩,
  -- (Vandiver, et. al, 2018; Cortoni, 2010;
  ⟨.statement, "", .yes, .no, "(Vandiver, et. al, 2018; Cortoni, 2010;", [], (.fact "(Vandiver, et. al, 2018; Cortoni, 2010;"), .nonoperative, 289780⟩,
  -- Sandler and Freeman, 2009, 2007; Hanson et al., 2007;
  ⟨.statement, "", .yes, .no, "Sandler and Freeman, 2009, 2007; Hanson et al., 2007;", [], (.fact "Sandler and Freeman, 2009, 2007; Hanson et al., 2007;"), .nonoperative, 289781⟩,
  -- Vandiver, 2006; Vandiver and Kercher, 2004;
  ⟨.statement, "", .yes, .no, "Vandiver, 2006; Vandiver and Kercher, 2004;", [], (.fact "Vandiver, 2006; Vandiver and Kercher, 2004;"), .nonoperative, 289782⟩,
  -- Hart et al., 2003) (c) Juvenile. Juvenile sex offenders with a history of multiple charges or adjudications, including non-sexual crimes, present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Hart et al., 2003) (c) Juvenile. Juvenile sex offenders with a history of multiple charges or adjudications, including non-sexual crimes, present an increased risk of re-offense and degree of dangerousness.", [], (.fact "Hart et al., 2003) (c) Juvenile. Juvenile sex offenders with a history of multiple charges or adjudications, including non-sexual crimes, present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289783⟩,
  -- The Board shall consider, but is not limited to, the number and severity of criminal charges, abuse prevention orders, harassment prevention orders, dispositions, and the dates of the criminal conduct.
  ⟨.duty, "The Board", .yes, .no, "consider, but is not limited to, the number and severity of criminal charges, abuse prevention orders, harassment prevention orders, dispositions, and the dates of the criminal conduct", [], (.fact "consider, but is not limited to, the number and severity of criminal charges, abuse prevention orders, harassment prevention orders, dispositions, and the dates of the criminal conduct"), .review, 289784⟩,
  -- (Epperson et al., 2015; Boutwell et al., 2013;
  ⟨.statement, "", .yes, .no, "(Epperson et al., 2015; Boutwell et al., 2013;", [], (.fact "(Epperson et al., 2015; Boutwell et al., 2013;"), .nonoperative, 289785⟩,
  -- Carpentier et al., 2011; Epperson et al., 2009;
  ⟨.statement, "", .yes, .no, "Carpentier et al., 2011; Epperson et al., 2009;", [], (.fact "Carpentier et al., 2011; Epperson et al., 2009;"), .nonoperative, 289786⟩,
  -- Zimring et al., 2009; McCann & Lussier, 2008;
  ⟨.statement, "", .yes, .no, "Zimring et al., 2009; McCann & Lussier, 2008;", [], (.fact "Zimring et al., 2009; McCann & Lussier, 2008;"), .nonoperative, 289787⟩,
  -- Gerhold et al. 2007; Zimring et al., 2007;
  ⟨.statement, "", .yes, .no, "Gerhold et al. 2007; Zimring et al., 2007;", [], (.fact "Gerhold et al. 2007; Zimring et al., 2007;"), .nonoperative, 289788⟩,
  -- Nisbet et al., 2004; Prentky and Righthand, 2003)
  ⟨.statement, "", .yes, .no, "Nisbet et al., 2004; Prentky and Righthand, 2003)", [], (.fact "Nisbet et al., 2004; Prentky and Righthand, 2003)"), .nonoperative, 289789⟩,
  -- (11) Factor 11: Violence Unrelated to Sexual Assaults.
  ⟨.statement, "", .yes, .no, "(11) Factor 11: Violence Unrelated to Sexual Assaults.", [], (.fact "(11) Factor 11: Violence Unrelated to Sexual Assaults."), .nonoperative, 289790⟩,
  -- (a) Adult Male. Sex offenders who have acted violently with no regard for the safety of others present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who have acted violently with no regard for the safety of others present an increased risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Sex offenders who have acted violently with no regard for the safety of others present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289791⟩,
  -- The Board shall consider the severity and frequency of violence towards other persons or animals.
  ⟨.duty, "The Board", .yes, .no, "consider the severity and frequency of violence towards other persons or animals", [], (.fact "consider the severity and frequency of violence towards other persons or animals"), .review, 289792⟩,
  -- (Hanson & Bourgon, 2005; Harris et al., 2003)
  ⟨.statement, "", .yes, .no, "(Hanson & Bourgon, 2005; Harris et al., 2003)", [], (.fact "(Hanson & Bourgon, 2005; Harris et al., 2003)"), .nonoperative, 289793⟩,
  -- (b) Adult Female. Factor 11 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 11", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289794⟩,
  -- (Poels, 2007; Cortoni and Hanson, 2005)
  ⟨.statement, "", .yes, .no, "(Poels, 2007; Cortoni and Hanson, 2005)", [], (.fact "(Poels, 2007; Cortoni and Hanson, 2005)"), .nonoperative, 289795⟩,
  -- (c) Juvenile. Factor 11 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 11", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289796⟩,
  -- (Rich, 2017; Worling et al., 2012;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; Worling et al., 2012;", [], (.fact "(Rich, 2017; Worling et al., 2012;"), .nonoperative, 289797⟩,
  -- Knight et al., 2009; Curwen and Costin, 2007;
  ⟨.statement, "", .yes, .no, "Knight et al., 2009; Curwen and Costin, 2007;", [], (.fact "Knight et al., 2009; Curwen and Costin, 2007;"), .nonoperative, 289798⟩,
  -- Prentky and Righthand, 2003; Worling and Curwen, 2001)
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003; Worling and Curwen, 2001)", [], (.fact "Prentky and Righthand, 2003; Worling and Curwen, 2001)"), .nonoperative, 289799⟩,
  -- (12) Factor 12: Behavior While Incarcerated or Civilly Committed.
  ⟨.statement, "", .yes, .no, "(12) Factor 12: Behavior While Incarcerated or Civilly Committed.", [], (.fact "(12) Factor 12: Behavior While Incarcerated or Civilly Committed."), .nonoperative, 289800⟩
]
def art16111p8 : Array Rule := #[
  -- (a) Adult Male. Sex offenders are expected to comply with institutional rules.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders are expected to comply with institutional rules.", [], (.fact "(a) Adult Male. Sex offenders are expected to comply with institutional rules."), .nonoperative, 289801⟩,
  -- Poor behavior while incarcerated or civilly committed is indicative of antisocial behavior.
  ⟨.statement, "", .yes, .no, "Poor behavior while incarcerated or civilly committed is indicative of antisocial behavior.", [], (.fact "Poor behavior while incarcerated or civilly committed is indicative of antisocial behavior."), .nonoperative, 289802⟩,
  -- Sex offenders who unsatisfactorily adjusted to the rigors of confinement by violating rules in a highly structured environment present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "Sex offenders who unsatisfactorily adjusted to the rigors of confinement by violating rules in a highly structured environment present an increased risk of re-offense.", [], (.fact "Sex offenders who unsatisfactorily adjusted to the rigors of confinement by violating rules in a highly structured environment present an increased risk of re-offense."), .nonoperative, 289803⟩,
  -- The type and nature of violations may also increase the offender's degree of dangerousness.
  ⟨.permission, "The type and nature of violations", .yes, .no, "also increase the offender's degree of dangerousness", [], (.fact "also increase the offender's degree of dangerousness"), .draft, 289804⟩,
  -- Unsatisfactory adjustment is evidenced by violations of the rules.
  ⟨.statement, "", .yes, .no, "Unsatisfactory adjustment is evidenced by violations of the rules.", [], (.fact "Unsatisfactory adjustment is evidenced by violations of the rules."), .nonoperative, 289805⟩,
  -- The Board may consider, but is not limited to: 1. the number of behavioral reports or disciplinary reports received;
  ⟨.permission, "The Board", .yes, .no, "consider, but is not limited to: 1. the number of behavioral reports or disciplinary reports received", [], (.fact "consider, but is not limited to: 1. the number of behavioral reports or disciplinary reports received"), .review, 289806⟩,
  -- 2. the seriousness of the violation;
  ⟨.statement, "", .yes, .no, "2. the seriousness of the violation;", [], (.fact "2. the seriousness of the violation;"), .nonoperative, 289807⟩,
  -- and 3. the length of time between a sex offender's last report and release.
  ⟨.statement, "", .yes, .no, "and 3. the length of time between a sex offender's last report and release.", [], (.fact "and 3. the length of time between a sex offender's last report and release."), .nonoperative, 289808⟩,
  -- 803 CMR 1.33(12)(a) includes adults whose only sex offense(s) were committed as a juvenile and who also have a history of adult incarcerations or commitment.(Epperson et al., 2003;
  ⟨.inclusion, "803 CMR 1.33(12)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile and who also have a history of adult incarcerations or commitment.(Epperson et al., 2003", [], (.fact "adults whose only sex offense(s) were committed as a juvenile and who also have a history of adult incarcerations or commitment.(Epperson et al., 2003"), .review, 289809⟩,
  -- Doren, 2002) (b) Adult Female. Factor 12 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Doren, 2002) (b) Adult Female. Factor 12", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289810⟩,
  -- (c) Juvenile. Factor 12 only applies to juvenile offenders who are committed to DYS in a hardware secure placement.
  ⟨.scope, "Juvenile. Factor 12 only", .yes, .no, "juvenile offenders who are committed to DYS in a hardware secure placement", [], (.fact "juvenile offenders who are committed to DYS in a hardware secure placement"), .review, 289811⟩,
  -- (13) Factor 13: Noncompliance with Community Supervision.
  ⟨.statement, "", .yes, .no, "(13) Factor 13: Noncompliance with Community Supervision.", [], (.fact "(13) Factor 13: Noncompliance with Community Supervision."), .nonoperative, 289812⟩,
  -- (a) Adult Male. Sex offenders are expected to comply with terms of any community supervision, including pre-trial conditions of release.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders are expected to comply with terms of any community supervision, including pre-trial conditions of release.", [], (.fact "(a) Adult Male. Sex offenders are expected to comply with terms of any community supervision, including pre-trial conditions of release."), .nonoperative, 289813⟩,
  -- Noncompliance with community supervision rules is indicative of antisocial behavior.
  ⟨.statement, "", .yes, .no, "Noncompliance with community supervision rules is indicative of antisocial behavior.", [], (.fact "Noncompliance with community supervision rules is indicative of antisocial behavior."), .nonoperative, 289814⟩,
  -- Sex offenders who have unsatisfactorily adjusted to community supervision's external controls present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "Sex offenders who have unsatisfactorily adjusted to community supervision's external controls present an increased risk of re-offense.", [], (.fact "Sex offenders who have unsatisfactorily adjusted to community supervision's external controls present an increased risk of re-offense."), .nonoperative, 289815⟩,
  -- The type and nature of violations may also increase the offender's degree of dangerousness when those controls are removed.
  ⟨.permission, "The type and nature of violations", (.fact "when those controls are removed"), .no, "also increase the offender's degree of dangerousness", [], (.fact "also increase the offender's degree of dangerousness"), .draft, 289816⟩,
  -- Unsatisfactory adjustment is evidenced by violations of the rules of the supervising agency or the conditions of release.
  ⟨.statement, "", .yes, .no, "Unsatisfactory adjustment is evidenced by violations of the rules of the supervising agency or the conditions of release.", [], (.fact "Unsatisfactory adjustment is evidenced by violations of the rules of the supervising agency or the conditions of release."), .nonoperative, 289817⟩,
  -- The Board may consider, but is not limited to: 1. the number of violations during the period of supervision;
  ⟨.permission, "The Board", .yes, .no, "consider, but is not limited to: 1. the number of violations during the period of supervision", [], (.fact "consider, but is not limited to: 1. the number of violations during the period of supervision"), .review, 289818⟩,
  -- 2. the seriousness of the violation reported in the violation notice, report, or sanction;
  ⟨.statement, "", .yes, .no, "2. the seriousness of the violation reported in the violation notice, report, or sanction;", [], (.fact "2. the seriousness of the violation reported in the violation notice, report, or sanction;"), .nonoperative, 289819⟩,
  -- and 3. the length of time that has elapsed between the sex offender's last violation notice or report and their release from supervision.
  ⟨.statement, "", .yes, .no, "and 3. the length of time that has elapsed between the sex offender's last violation notice or report and their release from supervision.", [], (.fact "and 3. the length of time that has elapsed between the sex offender's last violation notice or report and their release from supervision."), .nonoperative, 289820⟩,
  -- The Board shall consider the sex offender who engaged in sexual misconduct while on community supervision to pose a greater risk of re-offense and a greater degree of dangerousness to the public.
  ⟨.duty, "The Board", .yes, .no, "consider the sex offender who engaged in sexual misconduct while on community supervision to pose a greater risk of re-offense and a greater degree of dangerousness to the public", [], (.fact "consider the sex offender who engaged in sexual misconduct while on community supervision to pose a greater risk of re-offense and a greater degree of dangerousness to the public"), .review, 289821⟩,
  -- When classifying adults whose only sex offense(s) were committed as a juvenile, the Board shall consider the sex offender's entire history of community supervision.
  ⟨.duty, "the Board", (.fact "When classifying adults whose only sex offense(s) were committed as a juvenile"), .no, "consider the sex offender's entire history of community supervision", [], (.fact "consider the sex offender's entire history of community supervision"), .draft, 289822⟩,
  -- (Mann et al., 2010; Knight and Thornton, 2007;
  ⟨.statement, "", .yes, .no, "(Mann et al., 2010; Knight and Thornton, 2007;", [], (.fact "(Mann et al., 2010; Knight and Thornton, 2007;"), .nonoperative, 289823⟩,
  -- Hanson and Harris, 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Harris, 2000) (b) Adult Female.", [], (.fact "Hanson and Harris, 2000) (b) Adult Female."), .nonoperative, 289824⟩
]
def art16111p9 : Array Rule := #[
  -- Factor 13 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 13", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289825⟩,
  -- (Freeman and Sandler, 2008; Hanson et al., 2007;
  ⟨.statement, "", .yes, .no, "(Freeman and Sandler, 2008; Hanson et al., 2007;", [], (.fact "(Freeman and Sandler, 2008; Hanson et al., 2007;"), .nonoperative, 289826⟩,
  -- Stuart and Brice-Baker, 2004; Hart et al., 2003)
  ⟨.statement, "", .yes, .no, "Stuart and Brice-Baker, 2004; Hart et al., 2003)", [], (.fact "Stuart and Brice-Baker, 2004; Hart et al., 2003)"), .nonoperative, 289827⟩,
  -- (c) Juvenile. Juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS program that is not hardware secure.
  ⟨.statement, "", .yes, .no, "(c) Juvenile. Juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS program that is not hardware secure.", [], (.fact "(c) Juvenile. Juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS program that is not hardware secure."), .nonoperative, 289828⟩,
  -- A juvenile sex offender who unsatisfactorily adjusted to community supervision's external controls may pose a significant risk of re-offense.
  ⟨.permission, "A juvenile sex offender", (.fact "who unsatisfactorily adjusted to community supervision's external controls"), .no, "pose a significant risk of re-offense", [], (.fact "pose a significant risk of re-offense"), .review, 289829⟩,
  -- The type and nature of violations may also increase the offender's degree of dangerousness when those controls are removed.
  ⟨.permission, "The type and nature of violations", (.fact "when those controls are removed"), .no, "also increase the offender's degree of dangerousness", [], (.fact "also increase the offender's degree of dangerousness"), .draft, 289830⟩,
  -- Unsatisfactory adjustment is evidenced by a pattern of violations of rules and regulations of the supervising agency or program.
  ⟨.statement, "", .yes, .no, "Unsatisfactory adjustment is evidenced by a pattern of violations of rules and regulations of the supervising agency or program.", [], (.fact "Unsatisfactory adjustment is evidenced by a pattern of violations of rules and regulations of the supervising agency or program."), .nonoperative, 289831⟩,
  -- In determining a juvenile sex offender's potential risk of re-offense and degree of dangerousness, the Board may consider, but is not limited to: 1. the number of disciplinary issues or rule violations;
  ⟨.permission, "In determining a juvenile sex offender's potential risk of re-offense and degree of dangerousness, the Board", .yes, .no, "consider, but is not limited to: 1. the number of disciplinary issues or rule violations", [], (.fact "consider, but is not limited to: 1. the number of disciplinary issues or rule violations"), .review, 289832⟩,
  -- 2. their seriousness; and 3. the length of time that has elapsed since the juvenile sex offender's last disciplinary issue or violation.
  ⟨.statement, "", .yes, .no, "2. their seriousness; and 3. the length of time that has elapsed since the juvenile sex offender's last disciplinary issue or violation.", [], (.fact "2. their seriousness; and 3. the length of time that has elapsed since the juvenile sex offender's last disciplinary issue or violation."), .nonoperative, 289833⟩,
  -- While not sufficient by itself to invoke Factor 13, a juvenile sex offender's history of suspension and expulsion from school may be considered in assessing a pattern of behavior while in a supervised setting.
  ⟨.permission, "While not sufficient by itself to invoke Factor 13, a juvenile sex offender's history of suspension and expulsion from school", .yes, .no, "be considered in assessing a pattern of behavior while in a supervised setting", [], (.fact "be considered in assessing a pattern of behavior while in a supervised setting"), .review, 289834⟩,
  -- The Board shall consider juvenile sex offenders who engaged in sexual misconduct while under community supervision as posing an increased risk of re-offense and degree of dangerousness.
  ⟨.duty, "The Board", .yes, .no, "consider juvenile sex offenders who engaged in sexual misconduct while under community supervision as posing an increased risk of re-offense and degree of dangerousness", [], (.fact "consider juvenile sex offenders who engaged in sexual misconduct while under community supervision as posing an increased risk of re-offense and degree of dangerousness"), .review, 289835⟩,
  -- (Epperson et al., 2015; Epperson et al., 2009;
  ⟨.statement, "", .yes, .no, "(Epperson et al., 2015; Epperson et al., 2009;", [], (.fact "(Epperson et al., 2015; Epperson et al., 2009;"), .nonoperative, 289836⟩,
  -- Prentky and Righthand, 2003) (14) Factor 14: Recent Threats.
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003) (14) Factor 14: Recent Threats.", [], (.fact "Prentky and Righthand, 2003) (14) Factor 14: Recent Threats."), .nonoperative, 289837⟩,
  -- (a) Adult Male. Sex offenders who have expressed threats or an intent to sexually assault another person present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who have expressed threats or an intent to sexually assault another person present an increased risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Sex offenders who have expressed threats or an intent to sexually assault another person present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289838⟩,
  -- 803 CMR 1.33(14)(a) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(14)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289839⟩,
  -- (Hanson et al., 2007; Harris et al., 2003;
  ⟨.statement, "", .yes, .no, "(Hanson et al., 2007; Harris et al., 2003;", [], (.fact "(Hanson et al., 2007; Harris et al., 2003;"), .nonoperative, 289840⟩,
  -- Hanson and Harris, 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Harris, 2000) (b) Adult Female.", [], (.fact "Hanson and Harris, 2000) (b) Adult Female."), .nonoperative, 289841⟩,
  -- Factor 14 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 14", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289842⟩,
  -- (c) Juvenile. Factor 14 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 14", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289843⟩,
  -- (15) Factor 15: Hostility Towards Women.
  ⟨.statement, "", .yes, .no, "(15) Factor 15: Hostility Towards Women.", [], (.fact "(15) Factor 15: Hostility Towards Women."), .nonoperative, 289844⟩,
  -- (a) Adult Male. Sex offenders who have exhibited hostile attitudes and behavior towards women present an increased risk of re-offense and degree of dangerousness and is indicative of antisocial behavior.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who have exhibited hostile attitudes and behavior towards women present an increased risk of re-offense and degree of dangerousness and is indicative of antisocial behavior.", [], (.fact "(a) Adult Male. Sex offenders who have exhibited hostile attitudes and behavior towards women present an increased risk of re-offense and degree of dangerousness and is indicative of antisocial behavior."), .nonoperative, 289845⟩,
  -- The Board shall consider, but is not limited to, whether the sex offender has: 1. displayed a pervasive pattern of conflicts with women;
  ⟨.duty, "The Board", .yes, .no, "consider, but is not limited to, whether the sex offender has: 1. displayed a pervasive pattern of conflicts with women", [], (.fact "consider, but is not limited to, whether the sex offender has: 1. displayed a pervasive pattern of conflicts with women"), .review, 289846⟩,
  -- 2. displayed physical aggression and/or violence toward women;
  ⟨.statement, "", .yes, .no, "2. displayed physical aggression and/or violence toward women;", [], (.fact "2. displayed physical aggression and/or violence toward women;"), .nonoperative, 289847⟩,
  -- 3. used derogatory and demeaning language towards women;
  ⟨.statement, "", .yes, .no, "3. used derogatory and demeaning language towards women;", [], (.fact "3. used derogatory and demeaning language towards women;"), .nonoperative, 289848⟩
]
def art16111p10 : Array Rule := #[
  -- or 4. had multiple abuse prevention orders or harassment prevention orders by different women at different times.
  ⟨.statement, "", .yes, .no, "or 4. had multiple abuse prevention orders or harassment prevention orders by different women at different times.", [], (.fact "or 4. had multiple abuse prevention orders or harassment prevention orders by different women at different times."), .nonoperative, 289849⟩,
  -- 803 CMR 1.33(15)(a) includes adults whose only sex offense(s) were committed as a juvenile and who have displayed a pattern of hostility toward women as an adult.
  ⟨.inclusion, "803 CMR 1.33(15)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile and who have displayed a pattern of hostility toward women as an adult", [], (.fact "adults whose only sex offense(s) were committed as a juvenile and who have displayed a pattern of hostility toward women as an adult"), .review, 289850⟩,
  -- (Mann et al., 2010; Hanson et al., 2007;
  ⟨.statement, "", .yes, .no, "(Mann et al., 2010; Hanson et al., 2007;", [], (.fact "(Mann et al., 2010; Hanson et al., 2007;"), .nonoperative, 289851⟩,
  -- Allan et al. 2007) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Allan et al. 2007) (b) Adult Female.", [], (.fact "Allan et al. 2007) (b) Adult Female."), .nonoperative, 289852⟩,
  -- Factor 15 does not apply to adult female sex offenders.
  ⟨.exceptionRule, "Factor 15", .yes, .no, "adult female sex offenders", [], (.fact "adult female sex offenders"), .draft, 289853⟩,
  -- (c) Juvenile. Factor 15 does not apply to juvenile sex offenders except as noted above.
  ⟨.exceptionRule, "Juvenile. Factor 15", .yes, (.fact "except as noted above"), "juvenile sex offenders", [], (.fact "juvenile sex offenders"), .review, 289854⟩,
  -- (16) Factor 16: Public Place. (a) Adult Male.
  ⟨.statement, "", .yes, .no, "(16) Factor 16: Public Place. (a) Adult Male.", [], (.fact "(16) Factor 16: Public Place. (a) Adult Male."), .nonoperative, 289855⟩,
  -- Sex offense(s) or sexual misconduct committed in areas where detection is likely reflects the sex offender's lack of impulse control and is indicative of an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "Sex offense(s) or sexual misconduct committed in areas where detection is likely reflects the sex offender's lack of impulse control and is indicative of an increased risk of re-offense.", [], (.fact "Sex offense(s) or sexual misconduct committed in areas where detection is likely reflects the sex offender's lack of impulse control and is indicative of an increased risk of re-offense."), .nonoperative, 289856⟩,
  -- Less weight may be applied where the sex offender made a clear and concerted effort to conceal the sex offense(s) or sexual misconduct from others.
  ⟨.permission, "Less weight", (.fact "where the sex offender made a clear and concerted effort to conceal the sex offense(s) or sexual misconduct from others"), .no, "be applied", [], (.fact "be applied"), .review, 289857⟩,
  -- Public place includes any area maintained for, or used by, the public, any place open to the scrutiny of others, or where the sex offender had no expectation of privacy.
  ⟨.inclusion, "Public place", (.fact "where the sex offender had no expectation of privacy"), .no, "any area maintained for, or used by, the public, any place open to the scrutiny of others, or", [], (.fact "any area maintained for, or used by, the public, any place open to the scrutiny of others, or"), .review, 289858⟩,
  -- (Epperson et al., 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "(Epperson et al., 2000) (b) Adult Female.", [], (.fact "(Epperson et al., 2000) (b) Adult Female."), .nonoperative, 289859⟩,
  -- Factor 16 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 16", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289860⟩,
  -- (c) Juvenile. Factor 16 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 16", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289861⟩,
  -- (Epperson et al., 2015; Langstrom, 2002)
  ⟨.statement, "", .yes, .no, "(Epperson et al., 2015; Langstrom, 2002)", [], (.fact "(Epperson et al., 2015; Langstrom, 2002)"), .nonoperative, 289862⟩,
  -- (17) Factor 17: Male Sex Offender against Male Victim.
  ⟨.statement, "", .yes, .no, "(17) Factor 17: Male Sex Offender against Male Victim.", [], (.fact "(17) Factor 17: Male Sex Offender against Male Victim."), .nonoperative, 289863⟩,
  -- (a) Adult Male. A sex offense or sexual misconduct committed against a male victim is indicative of an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. A sex offense or sexual misconduct committed against a male victim is indicative of an increased risk of re-offense.", [], (.fact "(a) Adult Male. A sex offense or sexual misconduct committed against a male victim is indicative of an increased risk of re-offense."), .nonoperative, 289864⟩,
  -- Factor 17 applies when the sex offender committed the sex offense or sexual misconduct against a non-consenting male or a male child younger than 16 years old.
  ⟨.statement, "", .yes, .no, "Factor 17 applies when the sex offender committed the sex offense or sexual misconduct against a non-consenting male or a male child younger than 16 years old.", [], (.fact "Factor 17 applies when the sex offender committed the sex offense or sexual misconduct against a non-consenting male or a male child younger than 16 years old."), .nonoperative, 289865⟩,
  -- (Knight and Thornton, 2007; Harris and Hanson, 2004;
  ⟨.statement, "", .yes, .no, "(Knight and Thornton, 2007; Harris and Hanson, 2004;", [], (.fact "(Knight and Thornton, 2007; Harris and Hanson, 2004;"), .nonoperative, 289866⟩,
  -- Hanson et al., 2003; Harris et al., 2003)
  ⟨.statement, "", .yes, .no, "Hanson et al., 2003; Harris et al., 2003)", [], (.fact "Hanson et al., 2003; Harris et al., 2003)"), .nonoperative, 289867⟩,
  -- (b) Adult Female. Factor 17 does not apply to adult female sex offenders.
  ⟨.exceptionRule, "Adult Female. Factor 17", .yes, .no, "adult female sex offenders", [], (.fact "adult female sex offenders"), .review, 289868⟩,
  -- (c) Juvenile. Factor 17 may apply only to juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct.
  ⟨.permission, "Juvenile. Factor 17", .yes, .no, "apply only to juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct", [], (.fact "apply only to juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct"), .review, 289869⟩,
  -- There are two circumstances when juvenile sex offenders who have male victims present a higher risk of re-offense.
  ⟨.statement, "", .yes, .no, "There are two circumstances when juvenile sex offenders who have male victims present a higher risk of re-offense.", [], (.fact "There are two circumstances when juvenile sex offenders who have male victims present a higher risk of re-offense."), .nonoperative, 289870⟩,
  -- Factor 17 only applies: 1. when the male victim was younger than 13 years old and was at least five years younger than the sex offender at the time of the sex offense or sexual misconduct;
  ⟨.statement, "", .yes, .no, "Factor 17 only applies: 1. when the male victim was younger than 13 years old and was at least five years younger than the sex offender at the time of the sex offense or sexual misconduct;", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "Factor 17 only applies: 1. when the male victim was younger than 13 years old and was at least five years younger than the sex offender at the time of the sex offense or sexual misconduct;"), .nonoperative, 289871⟩,
  -- or 2. if there was penetration and physical force in the sexual assault, regardless of the age of the victim.
  ⟨.statement, "", .yes, .no, "or 2. if there was penetration and physical force in the sexual assault, regardless of the age of the victim.", [], (.fact "or 2. if there was penetration and physical force in the sexual assault, regardless of the age of the victim."), .nonoperative, 289872⟩
]
def art16111p11 : Array Rule := #[
  -- 803 CMR 1.33(17)(c) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(17)(c)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289873⟩,
  -- (McCann and Lussier, 2008; Prescott, 2006;
  ⟨.statement, "", .yes, .no, "(McCann and Lussier, 2008; Prescott, 2006;", [], (.fact "(McCann and Lussier, 2008; Prescott, 2006;"), .nonoperative, 289874⟩,
  -- Prentky and Righthand, 2003; Worling and Curwen, 2001).
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003; Worling and Curwen, 2001).", [], (.fact "Prentky and Righthand, 2003; Worling and Curwen, 2001)."), .nonoperative, 289875⟩,
  -- (18) Factor 18: Extravulnerable Victim.
  ⟨.statement, "", .yes, .no, "(18) Factor 18: Extravulnerable Victim.", [], (.fact "(18) Factor 18: Extravulnerable Victim."), .nonoperative, 289876⟩,
  -- (a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against an extravulnerable victim present an increased degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against an extravulnerable victim present an increased degree of dangerousness.", [], (.fact "(a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against an extravulnerable victim present an increased degree of dangerousness."), .nonoperative, 289877⟩,
  -- Extra-vulnerable includes, but is not limited to, any condition or circumstance that: 1. rendered a victim more susceptible to sexual assault;
  ⟨.inclusion, "Extra-vulnerable", .yes, .no, "but is not limited to, any condition or circumstance that: 1. rendered a victim more susceptible to sexual assault", [], (.fact "but is not limited to, any condition or circumstance that: 1. rendered a victim more susceptible to sexual assault"), .review, 289878⟩,
  -- 2. rendered a victim unable to effectively defend themselves;
  ⟨.statement, "", .yes, .no, "2. rendered a victim unable to effectively defend themselves;", [], (.fact "2. rendered a victim unable to effectively defend themselves;"), .nonoperative, 289879⟩,
  -- or 3. compromised a victim's ability to effectively report sexual abuse or provide testimony in court.
  ⟨.statement, "", .yes, .no, "or 3. compromised a victim's ability to effectively report sexual abuse or provide testimony in court.", [], (.fact "or 3. compromised a victim's ability to effectively report sexual abuse or provide testimony in court."), .nonoperative, 289880⟩,
  -- The Board shall consider victims who were younger than eight years old or more than 60 years old at the time of the sex offense or sexual misconduct to be extra-vulnerable by virtue of their age.
  ⟨.duty, "The Board", .yes, .no, "consider victims who were younger than eight years old or more than 60 years old at the time of the sex offense or sexual misconduct to be extra-vulnerable by virtue of their age", [⟨"more than 60 years",.gt,60,1,"year"⟩], (.fact "consider victims who were younger than eight years old or more than 60 years old at the time of the sex offense or sexual misconduct to be extra-vulnerable by virtue of their age"), .review, 289881⟩,
  -- (Levenson, et al., 2008; McGrath, 1991)
  ⟨.statement, "", .yes, .no, "(Levenson, et al., 2008; McGrath, 1991)", [], (.fact "(Levenson, et al., 2008; McGrath, 1991)"), .nonoperative, 289882⟩,
  -- (b) Adult Female. Factor 18 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 18", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289883⟩,
  -- (c) Juvenile. Factor 18 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 18", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289884⟩,
  -- (19) Factor 19: Level of Physical Contact.
  ⟨.statement, "", .yes, .no, "(19) Factor 19: Level of Physical Contact.", [], (.fact "(19) Factor 19: Level of Physical Contact."), .nonoperative, 289885⟩,
  -- (a) Adult Male. Sexual offenses or sexual misconduct that involved penetration, especially penile penetration, causes victims increased psychological harm and increases the sex offender's degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sexual offenses or sexual misconduct that involved penetration, especially penile penetration, causes victims increased psychological harm and increases the sex offender's degree of dangerousness.", [], (.fact "(a) Adult Male. Sexual offenses or sexual misconduct that involved penetration, especially penile penetration, causes victims increased psychological harm and increases the sex offender's degree of dangerousness."), .nonoperative, 289886⟩,
  -- Limited weight shall be given when an adult sex offender offended against a child victim if, 1. the age difference between the sex offender and the victim was five years or less;
  ⟨.duty, "Limited weight", (.fact "when an adult sex offender offended against a child victim if, 1. the age difference between the sex offender and the victim was five years or less"), .no, "be given", [⟨"five years or less",.le,5,1,"year"⟩], (.fact "be given"), .review, 289887⟩,
  -- and 2. there was evidence of a consensual, but statutorily criminal sexual act.
  ⟨.statement, "", .yes, .no, "and 2. there was evidence of a consensual, but statutorily criminal sexual act.", [], (.fact "and 2. there was evidence of a consensual, but statutorily criminal sexual act."), .nonoperative, 289888⟩,
  -- (Lesserman et al., 1997) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "(Lesserman et al., 1997) (b) Adult Female.", [], (.fact "(Lesserman et al., 1997) (b) Adult Female."), .nonoperative, 289889⟩,
  -- Factor 19 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 19", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289890⟩,
  -- (c) Juvenile. Factor 19 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 19", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289891⟩,
  -- However, in determining the weight applied, the Board should also consider: 1. the age difference between the sex offender and the victim;
  ⟨.procedure, "However, in determining the weight applied, the Board", .yes, .no, "also consider: 1. the age difference between the sex offender and the victim", [], (.fact "also consider: 1. the age difference between the sex offender and the victim"), .review, 289892⟩,
  -- 2. whether there was credible evidence of an ongoing dating type relationship;
  ⟨.statement, "", .yes, .no, "2. whether there was credible evidence of an ongoing dating type relationship;", [], (.fact "2. whether there was credible evidence of an ongoing dating type relationship;"), .nonoperative, 289893⟩,
  -- 3. whether there was credible evidence of a consensual, but statutorily criminal sexual act;
  ⟨.statement, "", .yes, .no, "3. whether there was credible evidence of a consensual, but statutorily criminal sexual act;", [], (.fact "3. whether there was credible evidence of a consensual, but statutorily criminal sexual act;"), .nonoperative, 289894⟩,
  -- and 4. whether there was force or coercion.
  ⟨.statement, "", .yes, .no, "and 4. whether there was force or coercion.", [], (.fact "and 4. whether there was force or coercion."), .nonoperative, 289895⟩,
  -- 803 CMR 1.33(19)(c) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(19)(c)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289896⟩
]
def art16111p12 : Array Rule := #[
  -- (Rich, 2017) (20) Factor 20: Diverse Sexual Behavior.
  ⟨.statement, "", .yes, .no, "(Rich, 2017) (20) Factor 20: Diverse Sexual Behavior.", [], (.fact "(Rich, 2017) (20) Factor 20: Diverse Sexual Behavior."), .nonoperative, 289897⟩,
  -- (a) Adult Male. Diverse sexual behavior may reflect sexual preoccupation, elevated sex drive, or sexual deviance.
  ⟨.permission, "Adult Male. Diverse sexual behavior", .yes, .no, "reflect sexual preoccupation, elevated sex drive, or sexual deviance", [], (.fact "reflect sexual preoccupation, elevated sex drive, or sexual deviance"), .review, 289898⟩,
  -- Sex offenders who engaged in different types of sexual behaviors, in separate episodes, present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "Sex offenders who engaged in different types of sexual behaviors, in separate episodes, present an increased risk of re-offense.", [], (.fact "Sex offenders who engaged in different types of sexual behaviors, in separate episodes, present an increased risk of re-offense."), .nonoperative, 289899⟩,
  -- The Board shall consider the number, types, and frequency of a sex offender's diverse sexual behaviors in the weight applied to this factor.
  ⟨.duty, "The Board", .yes, .no, "consider the number, types, and frequency of a sex offender's diverse sexual behaviors in the weight applied to this factor", [], (.fact "consider the number, types, and frequency of a sex offender's diverse sexual behaviors in the weight applied to this factor"), .review, 289900⟩,
  -- Diverse sexual behaviors include, but are not limited to: voyeurism, exhibitionism, possession of pornography, contact sexual assaults, stealing of a person's belongings for sexual arousal, frottage, stalking, photographing or videotaping a partially nude or nude person or the intimate parts of a person without their consent, engaging in explicit electronic communications, hiring persons for sex, frequenting strip clubs, and engaging in sexual harassment.
  ⟨.inclusion, "Diverse sexual behaviors", .yes, .no, "but are not limited to: voyeurism, exhibitionism, possession of pornography, contact sexual assaults, stealing of a person's belongings for sexual arousal, frottage, stalking, photographing or videotaping a partially nude or nude person or the intimate parts of a person without their consent, engaging in explicit electronic communications, hiring persons for sex, frequenting strip clubs, and engaging in sexual harassment", [], (.fact "but are not limited to: voyeurism, exhibitionism, possession of pornography, contact sexual assaults, stealing of a person's belongings for sexual arousal, frottage, stalking, photographing or videotaping a partially nude or nude person or the intimate parts of a person without their consent, engaging in explicit electronic communications, hiring persons for sex, frequenting strip clubs, and engaging in sexual harassment"), .review, 289901⟩,
  -- (Babchishin, et. al., 2015; Thorton, 2013;
  ⟨.statement, "", .yes, .no, "(Babchishin, et. al., 2015; Thorton, 2013;", [], (.fact "(Babchishin, et. al., 2015; Thorton, 2013;"), .nonoperative, 289902⟩,
  -- Mann et al., 2010; Hanson et al., 2007;
  ⟨.statement, "", .yes, .no, "Mann et al., 2010; Hanson et al., 2007;", [], (.fact "Mann et al., 2010; Hanson et al., 2007;"), .nonoperative, 289903⟩,
  -- Harris et al., 2003; Hanson and Harris, 2000)
  ⟨.statement, "", .yes, .no, "Harris et al., 2003; Hanson and Harris, 2000)", [], (.fact "Harris et al., 2003; Hanson and Harris, 2000)"), .nonoperative, 289904⟩,
  -- (b) Adult Female. Factor 20 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 20", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289905⟩,
  -- (Hart et al., 2003) (c) Juvenile. Factor 20 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "(Hart et al., 2003) (c) Juvenile. Factor 20", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289906⟩,
  -- (Curwen and Costin, 2007; Prentky and Righthand, 2003;
  ⟨.statement, "", .yes, .no, "(Curwen and Costin, 2007; Prentky and Righthand, 2003;", [], (.fact "(Curwen and Costin, 2007; Prentky and Righthand, 2003;"), .nonoperative, 289907⟩,
  -- Worling and Curwen, 2001) (21) Factor 21: Diverse Victim Type.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) (21) Factor 21: Diverse Victim Type.", [], (.fact "Worling and Curwen, 2001) (21) Factor 21: Diverse Victim Type."), .nonoperative, 289908⟩,
  -- (a) Adult Male. Sex offenders whose sex offense or sexual misconduct traversed victim types, such as multiple ages, gender, or relationship categories present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders whose sex offense or sexual misconduct traversed victim types, such as multiple ages, gender, or relationship categories present an increased risk of re-offense.", [], (.fact "(a) Adult Male. Sex offenders whose sex offense or sexual misconduct traversed victim types, such as multiple ages, gender, or relationship categories present an increased risk of re-offense."), .nonoperative, 289909⟩,
  -- (Stephens, et al., 2018; Stephens, et al., 2017;
  ⟨.statement, "", .yes, .no, "(Stephens, et al., 2018; Stephens, et al., 2017;", [], (.fact "(Stephens, et al., 2018; Stephens, et al., 2017;"), .nonoperative, 289910⟩,
  -- Kleban et al., 2013; Heil et al., 2003;
  ⟨.statement, "", .yes, .no, "Kleban et al., 2013; Heil et al., 2003;", [], (.fact "Kleban et al., 2013; Heil et al., 2003;"), .nonoperative, 289911⟩,
  -- Hanson and Harris 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Harris 2000) (b) Adult Female.", [], (.fact "Hanson and Harris 2000) (b) Adult Female."), .nonoperative, 289912⟩,
  -- Factor 21 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 21", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289913⟩,
  -- (c) Juvenile. Factor 21 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 21", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289914⟩,
  -- (Rich, 2017; Epperson et al., 2015;Epperson et al., 2009;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; Epperson et al., 2015;Epperson et al., 2009;", [], (.fact "(Rich, 2017; Epperson et al., 2015;Epperson et al., 2009;"), .nonoperative, 289915⟩,
  -- Curwen and Costin, 2007; Parks and Bard, 2006;
  ⟨.statement, "", .yes, .no, "Curwen and Costin, 2007; Parks and Bard, 2006;", [], (.fact "Curwen and Costin, 2007; Parks and Bard, 2006;"), .nonoperative, 289916⟩,
  -- Worling and Curwen, 2001) (22) Factor 22: Number of Victims.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) (22) Factor 22: Number of Victims.", [], (.fact "Worling and Curwen, 2001) (22) Factor 22: Number of Victims."), .nonoperative, 289917⟩,
  -- (a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against two or more victims present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against two or more victims present an increased risk of re-offense.", [], (.fact "(a) Adult Male. Sex offenders who committed a sex offense or sexual misconduct against two or more victims present an increased risk of re-offense."), .nonoperative, 289918⟩,
  -- (Stephens et al. 2018; Stephens et al.
  ⟨.statement, "", .yes, .no, "(Stephens et al. 2018; Stephens et al.", [], (.fact "(Stephens et al. 2018; Stephens et al."), .nonoperative, 289919⟩,
  -- 2017; Hanson Bussiere 1998) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "2017; Hanson Bussiere 1998) (b) Adult Female.", [], (.fact "2017; Hanson Bussiere 1998) (b) Adult Female."), .nonoperative, 289920⟩
]
def art16111p13 : Array Rule := #[
  -- Factor 22 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 22", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289921⟩,
  -- (c) Juvenile. Factor 22 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 22", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289922⟩,
  -- (Rich, 2017; Epperson et al., 2015;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; Epperson et al., 2015;", [], (.fact "(Rich, 2017; Epperson et al., 2015;"), .nonoperative, 289923⟩,
  -- Epperson et al., 2009; Miccio-Fonseca, 2009;
  ⟨.statement, "", .yes, .no, "Epperson et al., 2009; Miccio-Fonseca, 2009;", [], (.fact "Epperson et al., 2009; Miccio-Fonseca, 2009;"), .nonoperative, 289924⟩,
  -- Powers-Sawyer and Miner, 2009; Gerhold et al., 2007;
  ⟨.statement, "", .yes, .no, "Powers-Sawyer and Miner, 2009; Gerhold et al., 2007;", [], (.fact "Powers-Sawyer and Miner, 2009; Gerhold et al., 2007;"), .nonoperative, 289925⟩,
  -- Worling and Langstrom, 2006; Prentky and Righthand, 2003;Worling and Curwen, 2001)
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006; Prentky and Righthand, 2003;Worling and Curwen, 2001)", [], (.fact "Worling and Langstrom, 2006; Prentky and Righthand, 2003;Worling and Curwen, 2001)"), .nonoperative, 289926⟩,
  -- (23) Factor 23: Victim Access. (a) Adult Male.
  ⟨.statement, "", .yes, .no, "(23) Factor 23: Victim Access. (a) Adult Male.", [], (.fact "(23) Factor 23: Victim Access. (a) Adult Male."), .nonoperative, 289927⟩,
  -- A sex offender's risk of re-offense increases when he has frequent and easy access to potential victims similar to his past victims.
  ⟨.statement, "", .yes, .no, "A sex offender's risk of re-offense increases when he has frequent and easy access to potential victims similar to his past victims.", [], (.fact "A sex offender's risk of re-offense increases when he has frequent and easy access to potential victims similar to his past victims."), .nonoperative, 289928⟩,
  -- The Board may consider, but is not limited to: 1. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through such things as coaching, teaching, or volunteering;
  ⟨.permission, "The Board", .yes, .no, "consider, but is not limited to: 1. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through such things as coaching, teaching, or volunteering", [], (.fact "consider, but is not limited to: 1. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through such things as coaching, teaching, or volunteering"), .review, 289929⟩,
  -- 2. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through his living, employment, or relationship settings;
  ⟨.statement, "", .yes, .no, "2. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through his living, employment, or relationship settings;", [], (.fact "2. whether the sex offender has regular and ongoing opportunities for interaction with potential victims through his living, employment, or relationship settings;"), .nonoperative, 289930⟩,
  -- or 3. whether the sex offender appears to be intentionally seeking circumstances similar to those in which he accessed past victims..
  ⟨.statement, "", .yes, .no, "or 3. whether the sex offender appears to be intentionally seeking circumstances similar to those in which he accessed past victims..", [], (.fact "or 3. whether the sex offender appears to be intentionally seeking circumstances similar to those in which he accessed past victims.."), .nonoperative, 289931⟩,
  -- For sex offenders targeting stranger victims, Factor 23 applies when the sex offender's conduct suggests an intentional seeking out of circumstances like his prior sex offense(s) or sexual misconduct.
  ⟨.statement, "", .yes, .no, "For sex offenders targeting stranger victims, Factor 23 applies when the sex offender's conduct suggests an intentional seeking out of circumstances like his prior sex offense(s) or sexual misconduct.", [], (.fact "For sex offenders targeting stranger victims, Factor 23 applies when the sex offender's conduct suggests an intentional seeking out of circumstances like his prior sex offense(s) or sexual misconduct."), .nonoperative, 289932⟩,
  -- 803 CMR 1.33(23)(a) includes adults whose only sex offense(s) were committed as juveniles.
  ⟨.inclusion, "803 CMR 1.33(23)(a)", .yes, .no, "adults whose only sex offense(s) were committed as juveniles", [], (.fact "adults whose only sex offense(s) were committed as juveniles"), .review, 289933⟩,
  -- (Hanson et al., 2007; Hanson and Harris, 2000)
  ⟨.statement, "", .yes, .no, "(Hanson et al., 2007; Hanson and Harris, 2000)", [], (.fact "(Hanson et al., 2007; Hanson and Harris, 2000)"), .nonoperative, 289934⟩,
  -- (b) Adult Female. Factor 23 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 23", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 289935⟩,
  -- (c) Juvenile. Risk of re-offense and degree of dangerousness increases when juvenile sex offenders have frequent, unsupervised access to similar potential victims or appear to be intentionally seeking circumstances that allow such access.
  ⟨.statement, "", .yes, .no, "(c) Juvenile. Risk of re-offense and degree of dangerousness increases when juvenile sex offenders have frequent, unsupervised access to similar potential victims or appear to be intentionally seeking circumstances that allow such access.", [], (.fact "(c) Juvenile. Risk of re-offense and degree of dangerousness increases when juvenile sex offenders have frequent, unsupervised access to similar potential victims or appear to be intentionally seeking circumstances that allow such access."), .nonoperative, 289936⟩,
  -- (Spice, et al., 2013; Carpentier and Proulx, 2011;
  ⟨.statement, "", .yes, .no, "(Spice, et al., 2013; Carpentier and Proulx, 2011;", [], (.fact "(Spice, et al., 2013; Carpentier and Proulx, 2011;"), .nonoperative, 289937⟩,
  -- Worling and Langstrom, 2006) (24) Factor 24: Less than Satisfactory Participation in Sex Offender Treatment.
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006) (24) Factor 24: Less than Satisfactory Participation in Sex Offender Treatment.", [], (.fact "Worling and Langstrom, 2006) (24) Factor 24: Less than Satisfactory Participation in Sex Offender Treatment."), .nonoperative, 289938⟩,
  -- (a) Adult Male. Sex offenders who refused to participate in, dropped out of, or were terminated by their treatment provider from sex offender treatment present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Sex offenders who refused to participate in, dropped out of, or were terminated by their treatment provider from sex offender treatment present an increased risk of re-offense and degree of dangerousness.", [], (.fact "(a) Adult Male. Sex offenders who refused to participate in, dropped out of, or were terminated by their treatment provider from sex offender treatment present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289939⟩,
  -- Where the treatment offered is nonconfidential, this factor only applies where evidence exists that the sex offender's refusal was for a reason unrelated to the nonconfidentiality.
  ⟨.statement, "", .yes, .no, "Where the treatment offered is nonconfidential, this factor only applies where evidence exists that the sex offender's refusal was for a reason unrelated to the nonconfidentiality.", [], (.fact "Where the treatment offered is nonconfidential, this factor only applies where evidence exists that the sex offender's refusal was for a reason unrelated to the nonconfidentiality."), .nonoperative, 289940⟩,
  -- The Board shall consider the sex offender who, during his most recent opportunity to participate in a sex offender treatment program while in custody, or when required by community supervision, refused to participate in a sex offender treatment program or dropped out or was involuntarily terminated to present an increased risk of re-offense and degree of dangerousness.
  ⟨.duty, "The Board", (.fact "when required by community supervision, refused to participate in a sex offender treatment program or dropped out or was involuntarily terminated to present an increased risk of re-offense and degree of dangerousness"), .no, "consider the sex offender who, during his most recent opportunity to participate in a sex offender treatment program while in custody, or", [], (.fact "consider the sex offender who, during his most recent opportunity to participate in a sex offender treatment program while in custody, or"), .review, 289941⟩,
  -- (Lösel and Schmucker, 2005; Hanson et al., 2002;
  ⟨.statement, "", .yes, .no, "(Lösel and Schmucker, 2005; Hanson et al., 2002;", [], (.fact "(Lösel and Schmucker, 2005; Hanson et al., 2002;"), .nonoperative, 289942⟩,
  -- Hanson and Harris, 2000) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Harris, 2000) (b) Adult Female.", [], (.fact "Hanson and Harris, 2000) (b) Adult Female."), .nonoperative, 289943⟩,
  -- Factor 24 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 24", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 289944⟩
]
def art16111p14 : Array Rule := #[
  -- (c) Juvenile. Factor 24 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 24", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 289945⟩,
  -- (Epperson et al., 2009; Powers-Sawyer and Miner, 2009;
  ⟨.statement, "", .yes, .no, "(Epperson et al., 2009; Powers-Sawyer and Miner, 2009;", [], (.fact "(Epperson et al., 2009; Powers-Sawyer and Miner, 2009;"), .nonoperative, 289946⟩,
  -- Vitacco et al., 2009; Curwen and Costin, 2007;
  ⟨.statement, "", .yes, .no, "Vitacco et al., 2009; Curwen and Costin, 2007;", [], (.fact "Vitacco et al., 2009; Curwen and Costin, 2007;"), .nonoperative, 289947⟩,
  -- Gerhold, et al., 2007; Worling and Langstrom, 2006;
  ⟨.statement, "", .yes, .no, "Gerhold, et al., 2007; Worling and Langstrom, 2006;", [], (.fact "Gerhold, et al., 2007; Worling and Langstrom, 2006;"), .nonoperative, 289948⟩,
  -- Worling and Curwen, 2001) (25) Factor 25: Prostitution of Children by Female Sex Offenders.
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) (25) Factor 25: Prostitution of Children by Female Sex Offenders.", [], (.fact "Worling and Curwen, 2001) (25) Factor 25: Prostitution of Children by Female Sex Offenders."), .nonoperative, 289949⟩,
  -- (a) Adult Male. Factor 25 does not apply to male sex offenders.
  ⟨.exceptionRule, "Adult Male. Factor 25", .yes, .no, "male sex offenders", [], (.fact "male sex offenders"), .review, 289950⟩,
  -- (b) Adult Female. Female sex offenders convicted of sex offenses or who committed sexual misconduct related to promoting the prostitution of a child present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(b) Adult Female. Female sex offenders convicted of sex offenses or who committed sexual misconduct related to promoting the prostitution of a child present an increased risk of re-offense.", [], (.fact "(b) Adult Female. Female sex offenders convicted of sex offenses or who committed sexual misconduct related to promoting the prostitution of a child present an increased risk of re-offense."), .nonoperative, 289951⟩,
  -- For purposes of Factor 25, a child victim is a person under the age of eighteen.
  ⟨.statement, "", .yes, .no, "For purposes of Factor 25, a child victim is a person under the age of eighteen.", [], (.fact "For purposes of Factor 25, a child victim is a person under the age of eighteen."), .nonoperative, 289952⟩,
  -- (Cortoni et al., 2015; Sandler and Freeman, 2009)
  ⟨.statement, "", .yes, .no, "(Cortoni et al., 2015; Sandler and Freeman, 2009)", [], (.fact "(Cortoni et al., 2015; Sandler and Freeman, 2009)"), .nonoperative, 289953⟩,
  -- (c) Juvenile. Factor 25 does not apply to juvenile sex offenders.
  ⟨.exceptionRule, "Juvenile. Factor 25", .yes, .no, "juvenile sex offenders", [], (.fact "juvenile sex offenders"), .review, 289954⟩,
  -- (26) Factor 26: Female Sex Offenders Having a History of Abusing Children.
  ⟨.statement, "", .yes, .no, "(26) Factor 26: Female Sex Offenders Having a History of Abusing Children.", [], (.fact "(26) Factor 26: Female Sex Offenders Having a History of Abusing Children."), .nonoperative, 289955⟩,
  -- (a) Adult Male. Factor 26 does not apply to male sex offenders.
  ⟨.exceptionRule, "Adult Male. Factor 26", .yes, .no, "male sex offenders", [], (.fact "male sex offenders"), .review, 289956⟩,
  -- (b) Adult Female. Female sex offenders who have a history of engaging in any type of non-sexual child abuse present an increased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(b) Adult Female. Female sex offenders who have a history of engaging in any type of non-sexual child abuse present an increased risk of re-offense.", [], (.fact "(b) Adult Female. Female sex offenders who have a history of engaging in any type of non-sexual child abuse present an increased risk of re-offense."), .nonoperative, 289957⟩,
  -- Female sex offenders who have a history of engaging in physical child abuse present an increased degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Female sex offenders who have a history of engaging in physical child abuse present an increased degree of dangerousness.", [], (.fact "Female sex offenders who have a history of engaging in physical child abuse present an increased degree of dangerousness."), .nonoperative, 289958⟩,
  -- The Board shall consider evidence of prior child abuse, including but not limited to: 1. the number and nature of investigations;
  ⟨.duty, "The Board", .yes, .no, "consider evidence of prior child abuse, including but not limited to: 1. the number and nature of investigations", [], (.fact "consider evidence of prior child abuse, including but not limited to: 1. the number and nature of investigations"), .review, 289959⟩,
  -- 2. the number of charges; and 3. the number of convictions.
  ⟨.statement, "", .yes, .no, "2. the number of charges; and 3. the number of convictions.", [], (.fact "2. the number of charges; and 3. the number of convictions."), .nonoperative, 289960⟩,
  -- For purposes of Factor 26, a child victim is a person under the age of eighteen years old.
  ⟨.statement, "", .yes, .no, "For purposes of Factor 26, a child victim is a person under the age of eighteen years old.", [], (.fact "For purposes of Factor 26, a child victim is a person under the age of eighteen years old."), .nonoperative, 289961⟩,
  -- (Wijkman and Bijleveld, 2013; Cortoni and Gannon, 2011;
  ⟨.statement, "", .yes, .no, "(Wijkman and Bijleveld, 2013; Cortoni and Gannon, 2011;", [], (.fact "(Wijkman and Bijleveld, 2013; Cortoni and Gannon, 2011;"), .nonoperative, 289962⟩,
  -- Sandler and Freeman, 2009) (c) Juvenile.
  ⟨.statement, "", .yes, .no, "Sandler and Freeman, 2009) (c) Juvenile.", [], (.fact "Sandler and Freeman, 2009) (c) Juvenile."), .nonoperative, 289963⟩,
  -- Factor 26 does not apply to juvenile sex offenders.
  ⟨.exceptionRule, "Factor 26", .yes, .no, "juvenile sex offenders", [], (.fact "juvenile sex offenders"), .draft, 289964⟩,
  -- (27) Factor 27: Juvenile Sex Offenders' Age of Victim.
  ⟨.statement, "", .yes, .no, "(27) Factor 27: Juvenile Sex Offenders' Age of Victim.", [], (.fact "(27) Factor 27: Juvenile Sex Offenders' Age of Victim."), .nonoperative, 289965⟩,
  -- (a) Adult Male. Factor 27 does not apply to male sex offenders.
  ⟨.exceptionRule, "Adult Male. Factor 27", .yes, .no, "male sex offenders", [], (.fact "male sex offenders"), .review, 289966⟩,
  -- (b) Adult Female. Factor 27 does not apply to female sex offenders.
  ⟨.exceptionRule, "Adult Female. Factor 27", .yes, .no, "female sex offenders", [], (.fact "female sex offenders"), .review, 289967⟩,
  -- (c) Juvenile. Factor 27 only applies to juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct.
  ⟨.scope, "Juvenile. Factor 27 only", .yes, .no, "juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct", [], (.fact "juvenile sex offenders who were 13 years of age or older at the time of the sex offense or sexual misconduct"), .review, 289968⟩
]
def art16111p15 : Array Rule := #[
  -- 1. Child Victims. Juvenile sex offenders who targeted younger child victims outside of their peer age group present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "1. Child Victims. Juvenile sex offenders who targeted younger child victims outside of their peer age group present an increased risk of re-offense and degree of dangerousness.", [], (.fact "1. Child Victims. Juvenile sex offenders who targeted younger child victims outside of their peer age group present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289969⟩,
  -- For purposes of Factor 27, the Board shall consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense.
  ⟨.duty, "For purposes of Factor 27, the Board", .yes, .no, "consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense"), .review, 289970⟩,
  -- 2. Adult Victims. Juvenile sex offenders who targeted adult victims present an increased risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "2. Adult Victims. Juvenile sex offenders who targeted adult victims present an increased risk of re-offense and degree of dangerousness.", [], (.fact "2. Adult Victims. Juvenile sex offenders who targeted adult victims present an increased risk of re-offense and degree of dangerousness."), .nonoperative, 289971⟩,
  -- For purposes of Factor 27, the Board shall consider adult victim as 18 years of age or older and at least five years older than the offender at the time of offense.
  ⟨.duty, "For purposes of Factor 27, the Board", .yes, .no, "consider adult victim as 18 years of age or older and at least five years older than the offender at the time of offense", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "consider adult victim as 18 years of age or older and at least five years older than the offender at the time of offense"), .review, 289972⟩,
  -- 803 CMR 1.33(27)(c) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(27)(c)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289973⟩,
  -- (Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;
  ⟨.statement, "", .yes, .no, "(Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;", [], (.fact "(Rich, 2017; ATSA, 2012; McCann and Lussier, 2008;"), .nonoperative, 289974⟩,
  -- Worling and Langstrom, 2006; Nisbet, et al, 2004;
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006; Nisbet, et al, 2004;", [], (.fact "Worling and Langstrom, 2006; Nisbet, et al, 2004;"), .nonoperative, 289975⟩,
  -- Worling and Curwen, 2001) RISK-MITIGATING FACTORS:
  ⟨.statement, "", .yes, .no, "Worling and Curwen, 2001) RISK-MITIGATING FACTORS:", [], (.fact "Worling and Curwen, 2001) RISK-MITIGATING FACTORS:"), .nonoperative, 289976⟩,
  -- (28) Factor 28: Community Supervision.
  ⟨.statement, "", .yes, .no, "(28) Factor 28: Community Supervision.", [], (.fact "(28) Factor 28: Community Supervision."), .nonoperative, 289977⟩,
  -- (a) Adult Male. Community supervision of sex offenders released into the community increases public safety.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Community supervision of sex offenders released into the community increases public safety.", [], (.fact "(a) Adult Male. Community supervision of sex offenders released into the community increases public safety."), .nonoperative, 289978⟩,
  -- A sex offender's risk of re-offense and degree of dangerousness are reduced while serving any form of community supervision.
  ⟨.statement, "", .yes, .no, "A sex offender's risk of re-offense and degree of dangerousness are reduced while serving any form of community supervision.", [], (.fact "A sex offender's risk of re-offense and degree of dangerousness are reduced while serving any form of community supervision."), .nonoperative, 289979⟩,
  -- Factor 28 also applies to sex offenders who are incarcerated or civilly committed at the time of the classification hearing and will be under community supervision upon release.
  ⟨.scope, "Factor 28 also", (.fact "upon release"), .no, "sex offenders who are incarcerated or civilly committed at the time of the classification hearing and will be under community supervision", [], (.fact "sex offenders who are incarcerated or civilly committed at the time of the classification hearing and will be under community supervision"), .review, 289980⟩,
  -- Factor 28 may be given less weight if there is a history of probation violations.
  ⟨.permission, "Factor 28", (.fact "if there is a history of probation violations"), .no, "be given less weight", [], (.fact "be given less weight"), .review, 289981⟩,
  -- For purposes of Factor 28, community supervision does not include pretrial release conditions.
  ⟨.exclusion, "For purposes of Factor 28, community supervision", .yes, .no, "pretrial release conditions", [], (.fact "pretrial release conditions"), .review, 289982⟩,
  -- 803 CMR 1.33(28)(a) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(28)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 289983⟩,
  -- (de Vries Robbé and Vogel, 2013; English et al., 1995)
  ⟨.statement, "", .yes, .no, "(de Vries Robbé and Vogel, 2013; English et al., 1995)", [], (.fact "(de Vries Robbé and Vogel, 2013; English et al., 1995)"), .nonoperative, 289984⟩,
  -- (b) Adult Female. Factor 28 applies to female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 28", .yes, .no, "female sex offenders in the same manner", [], (.fact "female sex offenders in the same manner"), .review, 289985⟩,
  -- (c) Juvenile. Community supervision reduces a juvenile sex offender's risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "(c) Juvenile. Community supervision reduces a juvenile sex offender's risk of re-offense and degree of dangerousness.", [], (.fact "(c) Juvenile. Community supervision reduces a juvenile sex offender's risk of re-offense and degree of dangerousness."), .nonoperative, 289986⟩,
  -- For purposes of Factor 28, juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS residential program that is not hardware secure.
  ⟨.statement, "", .yes, .no, "For purposes of Factor 28, juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS residential program that is not hardware secure.", [], (.fact "For purposes of Factor 28, juvenile sex offenders are considered under community supervision when they are supervised in the community by probation, DYS, or when they are in a residential treatment program or a DYS residential program that is not hardware secure."), .nonoperative, 289987⟩,
  -- (Rich, 2017) (29) Factor 29: Offense-Free Time in the Community.
  ⟨.statement, "", .yes, .no, "(Rich, 2017) (29) Factor 29: Offense-Free Time in the Community.", [], (.fact "(Rich, 2017) (29) Factor 29: Offense-Free Time in the Community."), .nonoperative, 289988⟩,
  -- Risk of re-offense decreases the longer the sex offender has access to the community without committing a new sex offense or sexual misconduct.
  ⟨.statement, "", .yes, .no, "Risk of re-offense decreases the longer the sex offender has access to the community without committing a new sex offense or sexual misconduct.", [], (.fact "Risk of re-offense decreases the longer the sex offender has access to the community without committing a new sex offense or sexual misconduct."), .nonoperative, 289989⟩,
  -- Offense-free time in the community begins on the date of the sex offender's most recent release from custody for a sex offense.
  ⟨.statement, "", .yes, .no, "Offense-free time in the community begins on the date of the sex offender's most recent release from custody for a sex offense.", [], (.fact "Offense-free time in the community begins on the date of the sex offender's most recent release from custody for a sex offense."), .nonoperative, 289990⟩,
  -- For sex offenders who are not committed, the offense-free time in the community begins on the most recent date of conviction or adjudication of a sex offense.
  ⟨.statement, "", .yes, .no, "For sex offenders who are not committed, the offense-free time in the community begins on the most recent date of conviction or adjudication of a sex offense.", [], (.fact "For sex offenders who are not committed, the offense-free time in the community begins on the most recent date of conviction or adjudication of a sex offense."), .nonoperative, 289991⟩,
  -- Factor 29 may be given less mitigating weight where: 1. the sex offender committed sexual misconduct for which they were not charged or convicted during their time in the community;
  ⟨.permission, "Factor 29", (.fact "where: 1. the sex offender committed sexual misconduct for which they were not charged or convicted during their time in the community"), .no, "be given less mitigating weight", [], (.fact "be given less mitigating weight"), .review, 289992⟩
]
def art16111p16 : Array Rule := #[
  -- 2. the sex offender is removed from the community for some portion of time since last committing a sex offense or sexual misconduct for any reason, including but not limited to probation revocation, violation of terms of supervision or release, or any incarceration.
  ⟨.statement, "", .yes, .no, "2. the sex offender is removed from the community for some portion of time since last committing a sex offense or sexual misconduct for any reason, including but not limited to probation revocation, violation of terms of supervision or release, or any incarceration.", [], (.fact "2. the sex offender is removed from the community for some portion of time since last committing a sex offense or sexual misconduct for any reason, including but not limited to probation revocation, violation of terms of supervision or release, or any incarceration."), .nonoperative, 289993⟩,
  -- Under these circumstances, the decrease in mitigation, if any, should be commensurate with the amount of time removed from the community;
  ⟨.procedure, "Under these circumstances, the decrease in mitigation", (.fact "if any"), .no, "be commensurate with the amount of time removed from the community", [], (.fact "be commensurate with the amount of time removed from the community"), .review, 289994⟩,
  -- or 3. the sex offender demonstrated ongoing criminal activity, especially where such activity involves non-sexual violence. a.
  ⟨.statement, "", .yes, .no, "or 3. the sex offender demonstrated ongoing criminal activity, especially where such activity involves non-sexual violence. a.", [], (.fact "or 3. the sex offender demonstrated ongoing criminal activity, especially where such activity involves non-sexual violence. a."), .nonoperative, 289995⟩,
  -- Adult Male. Risk of re-offense decreases for most sex offenders after living offense-free in the community for five to ten years.
  ⟨.statement, "", .yes, .no, "Adult Male. Risk of re-offense decreases for most sex offenders after living offense-free in the community for five to ten years.", [], (.fact "Adult Male. Risk of re-offense decreases for most sex offenders after living offense-free in the community for five to ten years."), .nonoperative, 289996⟩,
  -- Risk of re-offense decreases substantially for most sex offenders after living offense-free in the community for ten or more years.
  ⟨.statement, "", .yes, .no, "Risk of re-offense decreases substantially for most sex offenders after living offense-free in the community for ten or more years.", [], (.fact "Risk of re-offense decreases substantially for most sex offenders after living offense-free in the community for ten or more years."), .nonoperative, 289997⟩,
  -- (SAARNA: User's Manual for the Lifetime and Residual Risk Calculator, 2021;Thorton, et al., 2021;
  ⟨.statement, "", .yes, .no, "(SAARNA: User's Manual for the Lifetime and Residual Risk Calculator, 2021;Thorton, et al., 2021;", [], (.fact "(SAARNA: User's Manual for the Lifetime and Residual Risk Calculator, 2021;Thorton, et al., 2021;"), .nonoperative, 289998⟩,
  -- Hanson, et al., 2018; Hanson et al., 2014;
  ⟨.statement, "", .yes, .no, "Hanson, et al., 2018; Hanson et al., 2014;", [], (.fact "Hanson, et al., 2018; Hanson et al., 2014;"), .nonoperative, 289999⟩,
  -- Harris & Hanson, 2004) b. Adult Female.
  ⟨.statement, "", .yes, .no, "Harris & Hanson, 2004) b. Adult Female.", [], (.fact "Harris & Hanson, 2004) b. Adult Female."), .nonoperative, 290000⟩,
  -- Factor 29 applies to female sex offenders in the same manner. c. Juvenile.
  ⟨.scope, "Factor 29", .yes, .no, "female sex offenders in the same manner. c. Juvenile", [], (.fact "female sex offenders in the same manner. c. Juvenile"), .draft, 290001⟩,
  -- Adolescence is a time of rapid social, sexual, physical, cognitive, and emotional developmental changes.
  ⟨.statement, "", .yes, .no, "Adolescence is a time of rapid social, sexual, physical, cognitive, and emotional developmental changes.", [], (.fact "Adolescence is a time of rapid social, sexual, physical, cognitive, and emotional developmental changes."), .nonoperative, 290002⟩,
  -- Thus, increased mitigating weight should be given to juvenile sex offenders demonstrating offense-free time in the community.
  ⟨.procedure, "Thus, increased mitigating weight", .yes, .no, "be given to juvenile sex offenders demonstrating offense-free time in the community", [], (.fact "be given to juvenile sex offenders demonstrating offense-free time in the community"), .review, 290003⟩,
  -- Risk of re-offense decreases for most juvenile sexual offenders after living in the community offense-free for three years.
  ⟨.statement, "", .yes, .no, "Risk of re-offense decreases for most juvenile sexual offenders after living in the community offense-free for three years.", [], (.fact "Risk of re-offense decreases for most juvenile sexual offenders after living in the community offense-free for three years."), .nonoperative, 290004⟩,
  -- Risk of re-offense decreases substantially for most juvenile sex offenders after living offense-free in the community ten or more years.
  ⟨.statement, "", .yes, .no, "Risk of re-offense decreases substantially for most juvenile sex offenders after living offense-free in the community ten or more years.", [], (.fact "Risk of re-offense decreases substantially for most juvenile sex offenders after living offense-free in the community ten or more years."), .nonoperative, 290005⟩,
  -- Offense-free time in the community begins on the most recent date the juvenile sex offender is released from DYS hardware secure facility for a sex offense.
  ⟨.statement, "", .yes, .no, "Offense-free time in the community begins on the most recent date the juvenile sex offender is released from DYS hardware secure facility for a sex offense.", [], (.fact "Offense-free time in the community begins on the most recent date the juvenile sex offender is released from DYS hardware secure facility for a sex offense."), .nonoperative, 290006⟩,
  -- For juvenile sex offenders who are not placed in a hardware secure DYS facility, offense-free time in the community begins on the most recent date of adjudication for a sex offense.
  ⟨.statement, "", .yes, .no, "For juvenile sex offenders who are not placed in a hardware secure DYS facility, offense-free time in the community begins on the most recent date of adjudication for a sex offense.", [], (.fact "For juvenile sex offenders who are not placed in a hardware secure DYS facility, offense-free time in the community begins on the most recent date of adjudication for a sex offense."), .nonoperative, 290007⟩,
  -- 803 CMR 1.33(29)(c) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(29)(c)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 290008⟩,
  -- (Prentky et al., 2010; Worling, et al., 2010;
  ⟨.statement, "", .yes, .no, "(Prentky et al., 2010; Worling, et al., 2010;", [], (.fact "(Prentky et al., 2010; Worling, et al., 2010;"), .nonoperative, 290009⟩,
  -- Worling and Langstrom, 2006) (30) Factor 30: Advanced Age.
  ⟨.statement, "", .yes, .no, "Worling and Langstrom, 2006) (30) Factor 30: Advanced Age.", [], (.fact "Worling and Langstrom, 2006) (30) Factor 30: Advanced Age."), .nonoperative, 290010⟩,
  -- (a) Adult Male. Risk of re-offense incrementally decreases as the sex offender gets older, especially as the sex offender moves into his later years.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. Risk of re-offense incrementally decreases as the sex offender gets older, especially as the sex offender moves into his later years.", [], (.fact "(a) Adult Male. Risk of re-offense incrementally decreases as the sex offender gets older, especially as the sex offender moves into his later years."), .nonoperative, 290011⟩,
  -- While advanced age alone does not outweigh other risk-elevating factors present, advancing age has a mitigating effect on risk of re-offense.
  ⟨.statement, "", .yes, .no, "While advanced age alone does not outweigh other risk-elevating factors present, advancing age has a mitigating effect on risk of re-offense.", [], (.fact "While advanced age alone does not outweigh other risk-elevating factors present, advancing age has a mitigating effect on risk of re-offense."), .nonoperative, 290012⟩,
  -- Factor 30 does not apply uniformly to all sex offenders.
  ⟨.statement, "", .yes, .no, "Factor 30 does not apply uniformly to all sex offenders.", [], (.fact "Factor 30 does not apply uniformly to all sex offenders."), .nonoperative, 290013⟩,
  -- Although risk of re-offense gradually decreases when the sex offender is in his 40s, the Board considers advanced age to have a significant mitigating effect when the offender is 50 years of age or older or, for those with a child victim, when the offender is 60 years of age or older.
  ⟨.statement, "", .yes, .no, "Although risk of re-offense gradually decreases when the sex offender is in his 40s, the Board considers advanced age to have a significant mitigating effect when the offender is 50 years of age or older or, for those with a child victim, when the offender is 60 years of age or older.", [], (.fact "Although risk of re-offense gradually decreases when the sex offender is in his 40s, the Board considers advanced age to have a significant mitigating effect when the offender is 50 years of age or older or, for those with a child victim, when the offender is 60 years of age or older."), .nonoperative, 290014⟩,
  -- For Factor 30, the Board will consider the offender's age at the time of the classification.
  ⟨.procedure, "For Factor 30, the Board", .yes, .no, "consider the offender's age at the time of the classification", [], (.fact "consider the offender's age at the time of the classification"), .review, 290015⟩,
  -- Factor 30 should be given reduced weight when the sex offender continues to demonstrate general criminality or inappropriate sexual behavior.
  ⟨.procedure, "Factor 30", (.fact "when the sex offender continues to demonstrate general criminality or inappropriate sexual behavior"), .no, "be given reduced weight", [], (.fact "be given reduced weight"), .review, 290016⟩
]
def art16111p17 : Array Rule := #[
  -- 803 CMR 1.33(30)(a) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(30)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 290017⟩,
  -- (Nicholaichuk et al., 2014; Lussier and Healy, 2009;
  ⟨.statement, "", .yes, .no, "(Nicholaichuk et al., 2014; Lussier and Healy, 2009;", [], (.fact "(Nicholaichuk et al., 2014; Lussier and Healy, 2009;"), .nonoperative, 290018⟩,
  -- Barbaree and Blanchard, 2008; Skelton and Vess, 2008;
  ⟨.statement, "", .yes, .no, "Barbaree and Blanchard, 2008; Skelton and Vess, 2008;", [], (.fact "Barbaree and Blanchard, 2008; Skelton and Vess, 2008;"), .nonoperative, 290019⟩,
  -- Prentky and Lee, 2007; Hanson, 2006;
  ⟨.statement, "", .yes, .no, "Prentky and Lee, 2007; Hanson, 2006;", [], (.fact "Prentky and Lee, 2007; Hanson, 2006;"), .nonoperative, 290020⟩,
  -- Fazel et al., 2006; Thornton, 2006;
  ⟨.statement, "", .yes, .no, "Fazel et al., 2006; Thornton, 2006;", [], (.fact "Fazel et al., 2006; Thornton, 2006;"), .nonoperative, 290021⟩,
  -- Hanson, 2002) (b) Adult Female. Factor 30 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Hanson, 2002) (b) Adult Female. Factor 30", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 290022⟩,
  -- (c) Juvenile. Factor 30 applies in the same manner to juvenile sex offenders except that the Board shall consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense.
  ⟨.duty, "Juvenile. Factor 30 applies in the same manner to juvenile sex offenders", .yes, (.fact "except that the Board"), "consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "consider child victim as younger than 13 years old and at least five years younger than the offender at the time of the offense"), .review, 290023⟩,
  -- (31) Factor 31: Physical Condition.
  ⟨.statement, "", .yes, .no, "(31) Factor 31: Physical Condition.", [], (.fact "(31) Factor 31: Physical Condition."), .nonoperative, 290024⟩,
  -- (a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(d), the Board shall consider the sex offender who, due to a physical condition, including a debilitating illness that has been documented by a treating medical provider, presents a decreased risk of re-offense or degree of dangerousness.
  ⟨.duty, "Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(d), the Board", .yes, .no, "consider the sex offender who, due to a physical condition, including a debilitating illness that has been documented by a treating medical provider, presents a decreased risk of re-offense or degree of dangerousness", [], (.fact "consider the sex offender who, due to a physical condition, including a debilitating illness that has been documented by a treating medical provider, presents a decreased risk of re-offense or degree of dangerousness"), .review, 290025⟩,
  -- At minimum, the medical documentation should: 1. identify the sex offender's physical condition;
  ⟨.procedure, "At minimum, the medical documentation", .yes, .no, "1. identify the sex offender's physical condition", [], (.fact "1. identify the sex offender's physical condition"), .review, 290026⟩,
  -- 2. identify the onset or date of diagnosis of the sex offender's physical condition;
  ⟨.statement, "", .yes, .no, "2. identify the onset or date of diagnosis of the sex offender's physical condition;", [], (.fact "2. identify the onset or date of diagnosis of the sex offender's physical condition;"), .nonoperative, 290027⟩,
  -- 3. provide a detailed description of the sex offender's limitations connected to the physical condition;
  ⟨.statement, "", .yes, .no, "3. provide a detailed description of the sex offender's limitations connected to the physical condition;", [], (.fact "3. provide a detailed description of the sex offender's limitations connected to the physical condition;"), .nonoperative, 290028⟩,
  -- and 4. provide a summary of the sex offender's treatment and prognosis relative to the physical condition.
  ⟨.statement, "", .yes, .no, "and 4. provide a summary of the sex offender's treatment and prognosis relative to the physical condition.", [], (.fact "and 4. provide a summary of the sex offender's treatment and prognosis relative to the physical condition."), .nonoperative, 290029⟩,
  -- (b) Adult Female. Factor 31 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 31", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 290030⟩,
  -- (c) Juvenile. Factor 31 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 31", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 290031⟩,
  -- (32) Factor 32: Sex Offender Treatment.
  ⟨.statement, "", .yes, .no, "(32) Factor 32: Sex Offender Treatment.", [], (.fact "(32) Factor 32: Sex Offender Treatment."), .nonoperative, 290032⟩,
  -- The Board may consider credible documentation verifying the sex offender's sex offender treatment participation or completion.
  ⟨.permission, "The Board", .yes, .no, "consider credible documentation verifying the sex offender's sex offender treatment participation or completion", [], (.fact "consider credible documentation verifying the sex offender's sex offender treatment participation or completion"), .review, 290033⟩,
  -- This documentation should, at minimum, include: the sex offender treatment provider's name and license number;
  ⟨.procedure, "This documentation", .yes, .no, "at minimum, include: the sex offender treatment provider's name and license number", [], (.fact "at minimum, include: the sex offender treatment provider's name and license number"), .review, 290034⟩,
  -- the sex offender treatment provider's description of the treatment program's milieu, methodology, goals, and objectives;
  ⟨.statement, "", .yes, .no, "the sex offender treatment provider's description of the treatment program's milieu, methodology, goals, and objectives;", [], (.fact "the sex offender treatment provider's description of the treatment program's milieu, methodology, goals, and objectives;"), .nonoperative, 290035⟩,
  -- and a record of the sex offender's attendance, level of participation, and degree of progress.
  ⟨.statement, "", .yes, .no, "and a record of the sex offender's attendance, level of participation, and degree of progress.", [], (.fact "and a record of the sex offender's attendance, level of participation, and degree of progress."), .nonoperative, 290036⟩,
  -- The risk-mitigating weight applied to Factor 32 varies in degrees based on the following:
  ⟨.statement, "", .yes, .no, "The risk-mitigating weight applied to Factor 32 varies in degrees based on the following:", [], (.fact "The risk-mitigating weight applied to Factor 32 varies in degrees based on the following:"), .nonoperative, 290037⟩,
  -- (a) Treatment Completion. In general, the sex offender who successfully completed a sex offender treatment program presents at a lower risk of re-offense than those who have not.
  ⟨.statement, "", .yes, .no, "(a) Treatment Completion. In general, the sex offender who successfully completed a sex offender treatment program presents at a lower risk of re-offense than those who have not.", [], (.fact "(a) Treatment Completion. In general, the sex offender who successfully completed a sex offender treatment program presents at a lower risk of re-offense than those who have not."), .nonoperative, 290038⟩,
  -- Participation in sex offender treatment through the end of a term of incarceration or community supervision is not considered treatment completion unless there is documentation that the sex offender met all the goals of the sex offender treatment program.
  ⟨.statement, "", .yes, .no, "Participation in sex offender treatment through the end of a term of incarceration or community supervision is not considered treatment completion unless there is documentation that the sex offender met all the goals of the sex offender treatment program.", [], (.fact "Participation in sex offender treatment through the end of a term of incarceration or community supervision is not considered treatment completion unless there is documentation that the sex offender met all the goals of the sex offender treatment program."), .nonoperative, 290039⟩,
  -- (b) Current Treatment Participation.
  ⟨.statement, "", .yes, .no, "(b) Current Treatment Participation.", [], (.fact "(b) Current Treatment Participation."), .nonoperative, 290040⟩
]
def art16111p18 : Array Rule := #[
  -- The Legislature has identified current participation in sex offender treatment as a risk mitigating factor.
  ⟨.statement, "", .yes, .no, "The Legislature has identified current participation in sex offender treatment as a risk mitigating factor.", [], (.fact "The Legislature has identified current participation in sex offender treatment as a risk mitigating factor."), .nonoperative, 290041⟩,
  -- The sex offender who voluntarily participates in sex offender treatment in the community, not solely as a condition of supervised release, and the sex offender who continues to participate in sex offender treatment after their sex offender treatment providers have determined that they have completed the sex offender treatment program, may receive increased mitigating weight.
  ⟨.permission, "The sex offender", (.fact "who voluntarily participates in sex offender treatment in the community, not solely as a condition of supervised release, and the sex offender who continues to participate in sex offender treatment after their sex offender treatment providers have determined that they have completed the sex offender treatment program"), .no, "receive increased mitigating weight", [], (.fact "receive increased mitigating weight"), .review, 290042⟩,
  -- (c) Past Treatment Participation. The Board shall consider the sex offender's past participation in sex offender treatment.
  ⟨.duty, "Past Treatment Participation. The Board", .yes, .no, "consider the sex offender's past participation in sex offender treatment", [], (.fact "consider the sex offender's past participation in sex offender treatment"), .review, 290043⟩,
  -- The sex offender who participated in sex offender treatment while incarcerated or civilly committed or under community supervision, but did not complete the sex offender treatment program, may receive less mitigating weight.
  ⟨.permission, "The sex offender", (.fact "who participated in sex offender treatment while incarcerated or civilly committed or under community supervision, but did not complete the sex offender treatment program"), .no, "receive less mitigating weight", [], (.fact "receive less mitigating weight"), .review, 290044⟩,
  -- (d) Denial. One of the primary goals of successful sex offender treatment is accepting responsibility for engaging in harmful sexual offending behavior.
  ⟨.statement, "", .yes, .no, "(d) Denial. One of the primary goals of successful sex offender treatment is accepting responsibility for engaging in harmful sexual offending behavior.", [], (.fact "(d) Denial. One of the primary goals of successful sex offender treatment is accepting responsibility for engaging in harmful sexual offending behavior."), .nonoperative, 290045⟩,
  -- While some sex offenders who deny committing their sex offense can benefit from sex offender treatment, any ongoing lack of responsibility or minimization for their behaviors may diminish the mitigating weight assigned.
  ⟨.permission, "While some sex offenders", (.fact "who deny committing their sex offense can benefit from sex offender treatment, any ongoing lack of responsibility or minimization for their behaviors"), .no, "diminish the mitigating weight assigned", [], (.fact "diminish the mitigating weight assigned"), .review, 290046⟩,
  -- (Gannon, et al., 2019; Schumucker & Losel, 2015;
  ⟨.statement, "", .yes, .no, "(Gannon, et al., 2019; Schumucker & Losel, 2015;", [], (.fact "(Gannon, et al., 2019; Schumucker & Losel, 2015;"), .nonoperative, 290047⟩,
  -- Olver et al., 2013; Ware & Mann, 2012;
  ⟨.statement, "", .yes, .no, "Olver et al., 2013; Ware & Mann, 2012;", [], (.fact "Olver et al., 2013; Ware & Mann, 2012;"), .nonoperative, 290048⟩,
  -- Levenson, 2011; Hanson et al., 2009;
  ⟨.statement, "", .yes, .no, "Levenson, 2011; Hanson et al., 2009;", [], (.fact "Levenson, 2011; Hanson et al., 2009;"), .nonoperative, 290049⟩,
  -- Lösel and Schmucker, 2005; Marques et al., 2005;
  ⟨.statement, "", .yes, .no, "Lösel and Schmucker, 2005; Marques et al., 2005;", [], (.fact "Lösel and Schmucker, 2005; Marques et al., 2005;"), .nonoperative, 290050⟩,
  -- Saleh and Guidry, 2003) 1. Adult Male.
  ⟨.statement, "", .yes, .no, "Saleh and Guidry, 2003) 1. Adult Male.", [], (.fact "Saleh and Guidry, 2003) 1. Adult Male."), .nonoperative, 290051⟩,
  -- The Board has determined that participation in or successful completion of sex offense-specific treatment, specifically in programs utilizing a cognitive-behavioral modality, such as Relapse Prevention, Risk-Needs-Responsivity, or Good Lives, reduces the sex offender's risk of re-offense.
  ⟨.statement, "", .yes, .no, "The Board has determined that participation in or successful completion of sex offense-specific treatment, specifically in programs utilizing a cognitive-behavioral modality, such as Relapse Prevention, Risk-Needs-Responsivity, or Good Lives, reduces the sex offender's risk of re-offense.", [], (.fact "The Board has determined that participation in or successful completion of sex offense-specific treatment, specifically in programs utilizing a cognitive-behavioral modality, such as Relapse Prevention, Risk-Needs-Responsivity, or Good Lives, reduces the sex offender's risk of re-offense."), .nonoperative, 290052⟩,
  -- The Board may also consider pharmacological treatment for paraphilic disorders as reducing the sex offender's risk of re-offense.
  ⟨.permission, "The Board", .yes, .no, "also consider pharmacological treatment for paraphilic disorders as reducing the sex offender's risk of re-offense", [], (.fact "also consider pharmacological treatment for paraphilic disorders as reducing the sex offender's risk of re-offense"), .draft, 290053⟩,
  -- The Board should also consider the duration of treatment, and a sex offender's attendance and engagement when assessing the amount of mitigating weight applicable.
  ⟨.procedure, "The Board", (.fact "when assessing the amount of mitigating weight applicable"), .no, "also consider the duration of treatment, and a sex offender's attendance and engagement", [], (.fact "also consider the duration of treatment, and a sex offender's attendance and engagement"), .review, 290054⟩,
  -- 2. Adult Female. Many female sex offenders have treatment needs that may not be addressed in traditional sex offender treatment programs created for male sex offenders.
  ⟨.ban, "2. Adult Female. Many female sex offenders have treatment needs", (.fact "that"), .no, "be addressed in traditional sex offender treatment programs created for male sex offenders", [], (.fact "be addressed in traditional sex offender treatment programs created for male sex offenders"), .review, 290055⟩,
  -- The Board shall give mitigating weight to participation in, or successful completion of, a treatment program utilizing a cognitive-behavioral modality such as Relapse Prevention, Risk-Needs-Responsivity, and Good Lives or for general psychological therapy.
  ⟨.duty, "The Board", .yes, .no, "give mitigating weight to participation in, or successful completion of, a treatment program utilizing a cognitive-behavioral modality such as Relapse Prevention, Risk-Needs-Responsivity, and Good Lives or for general psychological therapy", [], (.fact "give mitigating weight to participation in, or successful completion of, a treatment program utilizing a cognitive-behavioral modality such as Relapse Prevention, Risk-Needs-Responsivity, and Good Lives or for general psychological therapy"), .review, 290056⟩,
  -- The Board shall consider the degree of participation in treatment and denial in the same manner as adult males.
  ⟨.duty, "The Board", .yes, .no, "consider the degree of participation in treatment and denial in the same manner as adult males", [], (.fact "consider the degree of participation in treatment and denial in the same manner as adult males"), .review, 290057⟩,
  -- (Blanchette and Taylor, 2010; Ford, 2010;
  ⟨.statement, "", .yes, .no, "(Blanchette and Taylor, 2010; Ford, 2010;", [], (.fact "(Blanchette and Taylor, 2010; Ford, 2010;"), .nonoperative, 290058⟩,
  -- Blanchette and Brown, 2006) 3. Juvenile.
  ⟨.statement, "", .yes, .no, "Blanchette and Brown, 2006) 3. Juvenile.", [], (.fact "Blanchette and Brown, 2006) 3. Juvenile."), .nonoperative, 290059⟩,
  -- Juvenile sex offenders may have broader treatment needs than their adult counterparts.
  ⟨.permission, "Juvenile sex offenders", .yes, .no, "have broader treatment needs than their adult counterparts", [], (.fact "have broader treatment needs than their adult counterparts"), .draft, 290060⟩,
  -- Because juvenile sex offenders are still maturing and developing, they may be more amenable to treatment.
  ⟨.permission, "Because juvenile sex offenders are still maturing and developing, they", .yes, .no, "be more amenable to treatment", [], (.fact "be more amenable to treatment"), .review, 290061⟩,
  -- The Board has determined that participation in any psychological therapy addressing various areas of a sex offender's life, such as family, school, emotional, and social domains, or sex offense specific treatment is risk-mitigating.
  ⟨.statement, "", .yes, .no, "The Board has determined that participation in any psychological therapy addressing various areas of a sex offender's life, such as family, school, emotional, and social domains, or sex offense specific treatment is risk-mitigating.", [], (.fact "The Board has determined that participation in any psychological therapy addressing various areas of a sex offender's life, such as family, school, emotional, and social domains, or sex offense specific treatment is risk-mitigating."), .nonoperative, 290062⟩,
  -- The mitigating weight assigned increases with the sex offender's level of participation, progress in treatment, family involvement, level of accountability, focus on sex offending behavior, or whether the sex offender completed a treatment program.
  ⟨.statement, "", .yes, .no, "The mitigating weight assigned increases with the sex offender's level of participation, progress in treatment, family involvement, level of accountability, focus on sex offending behavior, or whether the sex offender completed a treatment program.", [], (.fact "The mitigating weight assigned increases with the sex offender's level of participation, progress in treatment, family involvement, level of accountability, focus on sex offending behavior, or whether the sex offender completed a treatment program."), .nonoperative, 290063⟩,
  -- When classifying adults whose only sex offense(s) were committed as a juvenile, the Board shall consider their past participation in treatment as a juvenile and participation in sex offender treatment as an adult.
  ⟨.duty, "the Board", (.fact "When classifying adults whose only sex offense(s) were committed as a juvenile"), .no, "consider their past participation in treatment as a juvenile and participation in sex offender treatment as an adult", [], (.fact "consider their past participation in treatment as a juvenile and participation in sex offender treatment as an adult"), .review, 290064⟩
]
def art16111p19 : Array Rule := #[
  -- (Kim, Benekos & Merlo, 2016; ATSA, 2012;
  ⟨.statement, "", .yes, .no, "(Kim, Benekos & Merlo, 2016; ATSA, 2012;", [], (.fact "(Kim, Benekos & Merlo, 2016; ATSA, 2012;"), .nonoperative, 290065⟩,
  -- Worling et al., 2010; Borduin et al., 2009;
  ⟨.statement, "", .yes, .no, "Worling et al., 2010; Borduin et al., 2009;", [], (.fact "Worling et al., 2010; Borduin et al., 2009;"), .nonoperative, 290066⟩,
  -- Caldwell et al., 2008; Reitzel and Carbonell, 2006)
  ⟨.statement, "", .yes, .no, "Caldwell et al., 2008; Reitzel and Carbonell, 2006)", [], (.fact "Caldwell et al., 2008; Reitzel and Carbonell, 2006)"), .nonoperative, 290067⟩,
  -- (33) Factor 33: Home Situation and Social Support Systems.
  ⟨.statement, "", .yes, .no, "(33) Factor 33: Home Situation and Social Support Systems.", [], (.fact "(33) Factor 33: Home Situation and Social Support Systems."), .nonoperative, 290068⟩,
  -- (a) Adult Male. The sex offender who currently has a positive social support network presents a decreased risk of re-offense.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. The sex offender who currently has a positive social support network presents a decreased risk of re-offense.", [], (.fact "(a) Adult Male. The sex offender who currently has a positive social support network presents a decreased risk of re-offense."), .nonoperative, 290069⟩,
  -- Greater mitigating weight shall be given where credible evidence indicates the sex offender's support network is aware of the sex offender's sex offense history and provides active support.
  ⟨.duty, "Greater mitigating weight", (.fact "where credible evidence indicates the sex offender's support network is aware of the sex offender's sex offense history and provides active support"), .no, "be given", [], (.fact "be given"), .review, 290070⟩,
  -- 803 CMR 1.33(33)(a) includes adults whose only sex offense(s) were committed as a juvenile.
  ⟨.inclusion, "803 CMR 1.33(33)(a)", .yes, .no, "adults whose only sex offense(s) were committed as a juvenile", [], (.fact "adults whose only sex offense(s) were committed as a juvenile"), .review, 290071⟩,
  -- (de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;
  ⟨.statement, "", .yes, .no, "(de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;", [], (.fact "(de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;"), .nonoperative, 290072⟩,
  -- Tabachnick and Klein, 2011) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Tabachnick and Klein, 2011) (b) Adult Female.", [], (.fact "Tabachnick and Klein, 2011) (b) Adult Female."), .nonoperative, 290073⟩,
  -- Factor 33 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 33", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 290074⟩,
  -- (Gannon and Rose, 2008) (c) Juvenile.
  ⟨.statement, "", .yes, .no, "(Gannon and Rose, 2008) (c) Juvenile.", [], (.fact "(Gannon and Rose, 2008) (c) Juvenile."), .nonoperative, 290075⟩,
  -- The juvenile sex offender who currently has a positive social support network presents a decreased risk of re-offense.
  ⟨.statement, "", .yes, .no, "The juvenile sex offender who currently has a positive social support network presents a decreased risk of re-offense.", [], (.fact "The juvenile sex offender who currently has a positive social support network presents a decreased risk of re-offense."), .nonoperative, 290076⟩,
  -- Factor 33 is applied when there is credible evidence of stable relationships with family, stable and therapeutically supportive family, pro-social friends and acquaintances, or positive engagement with social services, teachers or other adults.
  ⟨.statement, "", .yes, .no, "Factor 33 is applied when there is credible evidence of stable relationships with family, stable and therapeutically supportive family, pro-social friends and acquaintances, or positive engagement with social services, teachers or other adults.", [], (.fact "Factor 33 is applied when there is credible evidence of stable relationships with family, stable and therapeutically supportive family, pro-social friends and acquaintances, or positive engagement with social services, teachers or other adults."), .nonoperative, 290077⟩,
  -- Greater mitigating weight shall be given where credible evidence indicates the sex offender's support network is aware of the sex offender's sex offense history and provides active support.
  ⟨.duty, "Greater mitigating weight", (.fact "where credible evidence indicates the sex offender's support network is aware of the sex offender's sex offense history and provides active support"), .no, "be given", [], (.fact "be given"), .review, 290078⟩,
  -- (Prentky et al., 2010; Bremer, 2006;
  ⟨.statement, "", .yes, .no, "(Prentky et al., 2010; Bremer, 2006;", [], (.fact "(Prentky et al., 2010; Bremer, 2006;"), .nonoperative, 290079⟩,
  -- Prentky and Righthand, 2003; Worling and Curwen, 2001)
  ⟨.statement, "", .yes, .no, "Prentky and Righthand, 2003; Worling and Curwen, 2001)", [], (.fact "Prentky and Righthand, 2003; Worling and Curwen, 2001)"), .nonoperative, 290080⟩,
  -- (34) Factor 34: Stability in Home Environment and in the Community.
  ⟨.statement, "", .yes, .no, "(34) Factor 34: Stability in Home Environment and in the Community.", [], (.fact "(34) Factor 34: Stability in Home Environment and in the Community."), .nonoperative, 290081⟩,
  -- (a) Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(l), the Board shall consider, and give mitigating weight to the sex offender demonstrating stability in their home environment and in the community.
  ⟨.duty, "Adult Male. Pursuant to M.G.L. c. 6, § 178K(1)(l), the Board", .yes, .no, "consider, and give mitigating weight to the sex offender demonstrating stability in their home environment and in the community", [], (.fact "consider, and give mitigating weight to the sex offender demonstrating stability in their home environment and in the community"), .review, 290082⟩,
  -- The Board may consider, but is not limited to, evidence of the sex offender's: 1. active participation in mental health and/or substance abuse treatment;
  ⟨.permission, "The Board", .yes, .no, "consider, but is not limited to, evidence of the sex offender's: 1. active participation in mental health and/or substance abuse treatment", [], (.fact "consider, but is not limited to, evidence of the sex offender's: 1. active participation in mental health and/or substance abuse treatment"), .review, 290083⟩,
  -- 2. recent behavior and lifestyle; 3. residential stability;
  ⟨.statement, "", .yes, .no, "2. recent behavior and lifestyle; 3. residential stability;", [], (.fact "2. recent behavior and lifestyle; 3. residential stability;"), .nonoperative, 290084⟩,
  -- 4. sustained sobriety; 5. continuing education;
  ⟨.statement, "", .yes, .no, "4. sustained sobriety; 5. continuing education;", [], (.fact "4. sustained sobriety; 5. continuing education;"), .nonoperative, 290085⟩,
  -- 6. employment stability, type of employment;
  ⟨.statement, "", .yes, .no, "6. employment stability, type of employment;", [], (.fact "6. employment stability, type of employment;"), .nonoperative, 290086⟩,
  -- and 7. non-work related activities.
  ⟨.statement, "", .yes, .no, "and 7. non-work related activities.", [], (.fact "and 7. non-work related activities."), .nonoperative, 290087⟩,
  -- (de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;
  ⟨.statement, "", .yes, .no, "(de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;", [], (.fact "(de Vries Robbé et al., 2015; de Vries Robbé and Vogel, 2013;"), .nonoperative, 290088⟩
]
def art16111p20 : Array Rule := #[
  -- Tabachnick and Klein, 2011) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Tabachnick and Klein, 2011) (b) Adult Female.", [], (.fact "Tabachnick and Klein, 2011) (b) Adult Female."), .nonoperative, 290089⟩,
  -- Factor 34 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 34", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 290090⟩,
  -- (Gannon and Rose, 2008) (c) Juvenile.
  ⟨.statement, "", .yes, .no, "(Gannon and Rose, 2008) (c) Juvenile.", [], (.fact "(Gannon and Rose, 2008) (c) Juvenile."), .nonoperative, 290091⟩,
  -- Factor 34 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Factor 34", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .draft, 290092⟩,
  -- (Bremer, 2006; Prentky et al., 2010) ADDITIONAL FACTORS:
  ⟨.statement, "", .yes, .no, "(Bremer, 2006; Prentky et al., 2010) ADDITIONAL FACTORS:", [], (.fact "(Bremer, 2006; Prentky et al., 2010) ADDITIONAL FACTORS:"), .nonoperative, 290093⟩,
  -- (35) Factor 35: Psychological or Psychiatric Profiles Indicating Risk to Reoffend.
  ⟨.statement, "", .yes, .no, "(35) Factor 35: Psychological or Psychiatric Profiles Indicating Risk to Reoffend.", [], (.fact "(35) Factor 35: Psychological or Psychiatric Profiles Indicating Risk to Reoffend."), .nonoperative, 290094⟩,
  -- (a) Adult Male. The Board shall consider evaluative reports, including but not limited to, documentary reports generated during sexually dangerous person proceedings, risk assessment reports completed for sentencing, probation or treatment planning, empirically based risk assessment instruments, or a licensed mental health professional's testimony discussing psychological and psychiatric issues, including major mental illness, as they relate to the sex offender's risk of re-offense.
  ⟨.duty, "Adult Male. The Board", .yes, .no, "consider evaluative reports, including but not limited to, documentary reports generated during sexually dangerous person proceedings, risk assessment reports completed for sentencing, probation or treatment planning, empirically based risk assessment instruments, or a licensed mental health professional's testimony discussing psychological and psychiatric issues, including major mental illness, as they relate to the sex offender's risk of re-offense", [], (.fact "consider evaluative reports, including but not limited to, documentary reports generated during sexually dangerous person proceedings, risk assessment reports completed for sentencing, probation or treatment planning, empirically based risk assessment instruments, or a licensed mental health professional's testimony discussing psychological and psychiatric issues, including major mental illness, as they relate to the sex offender's risk of re-offense"), .review, 290095⟩,
  -- The ultimate risk opinion of the evaluator, if any, will be excluded from consideration unless the evaluator testifies as an expert witness at the classification hearing.
  ⟨.procedure, "The ultimate risk opinion of the evaluator", (.fact "if any"), (.fact "unless the evaluator testifies as an expert witness at the classification hearing"), "be excluded from consideration", [], (.fact "be excluded from consideration"), .review, 290096⟩,
  -- (Looman & Abracen, 2013; Kafka, 2012;
  ⟨.statement, "", .yes, .no, "(Looman & Abracen, 2013; Kafka, 2012;", [], (.fact "(Looman & Abracen, 2013; Kafka, 2012;"), .nonoperative, 290097⟩,
  -- Fazel et. al. 2007; Hanson and Harris, 2000;
  ⟨.statement, "", .yes, .no, "Fazel et. al. 2007; Hanson and Harris, 2000;", [], (.fact "Fazel et. al. 2007; Hanson and Harris, 2000;"), .nonoperative, 290098⟩,
  -- Hanson and Bussière, 1998) (b) Adult Female.
  ⟨.statement, "", .yes, .no, "Hanson and Bussière, 1998) (b) Adult Female.", [], (.fact "Hanson and Bussière, 1998) (b) Adult Female."), .nonoperative, 290099⟩,
  -- Factor 35 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Factor 35", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .draft, 290100⟩,
  -- (Gannon, et al., 2014; Cortoni, 2010;
  ⟨.statement, "", .yes, .no, "(Gannon, et al., 2014; Cortoni, 2010;", [], (.fact "(Gannon, et al., 2014; Cortoni, 2010;"), .nonoperative, 290101⟩,
  -- Rousseau and Cortoni, 2010; Vandiver and Kercher, 2004;
  ⟨.statement, "", .yes, .no, "Rousseau and Cortoni, 2010; Vandiver and Kercher, 2004;", [], (.fact "Rousseau and Cortoni, 2010; Vandiver and Kercher, 2004;"), .nonoperative, 290102⟩,
  -- Hart et al., 2003) (c) Juvenile. Factor 35 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Hart et al., 2003) (c) Juvenile. Factor 35", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 290103⟩,
  -- (Kafka, 2012). (36) Factor 36: Online Only Offending Behavior.
  ⟨.statement, "", .yes, .no, "(Kafka, 2012). (36) Factor 36: Online Only Offending Behavior.", [], (.fact "(Kafka, 2012). (36) Factor 36: Online Only Offending Behavior."), .nonoperative, 290104⟩,
  -- Factor 36 applies to sex offenders whose sex offense(s) and sexual misconduct solely involved online or remote electronic communication and interaction.
  ⟨.scope, "Factor 36", .yes, .no, "sex offenders whose sex offense(s) and sexual misconduct solely involved online or remote electronic communication and interaction", [], (.fact "sex offenders whose sex offense(s) and sexual misconduct solely involved online or remote electronic communication and interaction"), .review, 290105⟩,
  -- Sex offenders who actually traveled to meet the victim, are not online only offenders.
  ⟨.statement, "", .yes, .no, "Sex offenders who actually traveled to meet the victim, are not online only offenders.", [], (.fact "Sex offenders who actually traveled to meet the victim, are not online only offenders."), .nonoperative, 290106⟩,
  -- Sex offenders who limited their sexual offense(s) and sexual misconduct to online offending may present a lower risk of re-offense and degree of dangerousness than sex offenders committing contact offenses.
  ⟨.permission, "Sex offenders", (.fact "who limited their sexual offense(s) and sexual misconduct to online offending"), .no, "present a lower risk of re-offense and degree of dangerousness than sex offenders committing contact offenses", [], (.fact "present a lower risk of re-offense and degree of dangerousness than sex offenders committing contact offenses"), .review, 290107⟩,
  -- However, the presence of antisocial factors may increase the risk of re-offense and degree of dangerousness.
  ⟨.permission, "However, the presence of antisocial factors", .yes, .no, "increase the risk of re-offense and degree of dangerousness", [], (.fact "increase the risk of re-offense and degree of dangerousness"), .review, 290108⟩,
  -- Other regulatory factors must be considered when assessing the online sex offender's risk of re-offense and degree of dangerousness in conjunction with this factor.
  ⟨.construction, "Other regulatory factors", (.fact "when assessing the online sex offender's risk of re-offense and degree of dangerousness in conjunction with this factor"), .no, "be considered", [], (.fact "be considered"), .review, 290109⟩,
  -- (a) Adult Male. The Board categorizes online offending behavior in the following ways: 1.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. The Board categorizes online offending behavior in the following ways: 1.", [], (.fact "(a) Adult Male. The Board categorizes online offending behavior in the following ways: 1."), .nonoperative, 290110⟩,
  -- Child Sexual Abuse Material (CSAM) Otherwise Known as Child Pornography.
  ⟨.statement, "", .yes, .no, "Child Sexual Abuse Material (CSAM) Otherwise Known as Child Pornography.", [], (.fact "Child Sexual Abuse Material (CSAM) Otherwise Known as Child Pornography."), .nonoperative, 290111⟩,
  -- Sex offenders who possessed or passively shared CSAM through peer-to-peer networks generally present a lower risk of re-offense and degree of dangerousness than sex offenders who commit contact offenses.
  ⟨.statement, "", .yes, .no, "Sex offenders who possessed or passively shared CSAM through peer-to-peer networks generally present a lower risk of re-offense and degree of dangerousness than sex offenders who commit contact offenses.", [], (.fact "Sex offenders who possessed or passively shared CSAM through peer-to-peer networks generally present a lower risk of re-offense and degree of dangerousness than sex offenders who commit contact offenses."), .nonoperative, 290112⟩
]
def art16111p21 : Array Rule := #[
  -- Sex offenders in this category demonstrating evidence of sexual deviance may present an increased risk to commit contact sex offenses and therefore increased degree of dangerousness to the public.
  ⟨.permission, "Sex offenders in this category demonstrating evidence of sexual deviance", .yes, .no, "present an increased risk to commit contact sex offenses and therefore increased degree of dangerousness to the public", [], (.fact "present an increased risk to commit contact sex offenses and therefore increased degree of dangerousness to the public"), .review, 290113⟩,
  -- Sexual deviance indicators include, but are not limited to evidence of: actively trading CSAM or participating in online discussions about sex with children;
  ⟨.inclusion, "Sexual deviance indicators", .yes, .no, "but are not limited to evidence of: actively trading CSAM or participating in online discussions about sex with children", [], (.fact "but are not limited to evidence of: actively trading CSAM or participating in online discussions about sex with children"), .review, 290114⟩,
  -- actively searching for images of prepubescent children;
  ⟨.statement, "", .yes, .no, "actively searching for images of prepubescent children;", [], (.fact "actively searching for images of prepubescent children;"), .nonoperative, 290115⟩,
  -- collecting larger amounts of prepubescent CSAM relative to postpubescent CSAM or adult pornography;
  ⟨.statement, "", .yes, .no, "collecting larger amounts of prepubescent CSAM relative to postpubescent CSAM or adult pornography;", [], (.fact "collecting larger amounts of prepubescent CSAM relative to postpubescent CSAM or adult pornography;"), .nonoperative, 290116⟩,
  -- collecting larger amounts of CSAM relative to adult pornography;
  ⟨.statement, "", .yes, .no, "collecting larger amounts of CSAM relative to adult pornography;", [], (.fact "collecting larger amounts of CSAM relative to adult pornography;"), .nonoperative, 290117⟩,
  -- and primarily focusing on CSAM depicting boys or a higher boy to girl ratio in a collection.
  ⟨.statement, "", .yes, .no, "and primarily focusing on CSAM depicting boys or a higher boy to girl ratio in a collection.", [], (.fact "and primarily focusing on CSAM depicting boys or a higher boy to girl ratio in a collection."), .nonoperative, 290118⟩,
  -- (Steel, et al., 2021; Stephens, et al., 2017;
  ⟨.statement, "", .yes, .no, "(Steel, et al., 2021; Stephens, et al., 2017;", [], (.fact "(Steel, et al., 2021; Stephens, et al., 2017;"), .nonoperative, 290119⟩,
  -- Seto, 2015; Seto & Eke, 2015; Babchishin et al., 2015;
  ⟨.statement, "", .yes, .no, "Seto, 2015; Seto & Eke, 2015; Babchishin et al., 2015;", [], (.fact "Seto, 2015; Seto & Eke, 2015; Babchishin et al., 2015;"), .nonoperative, 290120⟩,
  -- Babchishin et. al., 2011; Eke et al., 2011;
  ⟨.statement, "", .yes, .no, "Babchishin et. al., 2011; Eke et al., 2011;", [], (.fact "Babchishin et. al., 2011; Eke et al., 2011;"), .nonoperative, 290121⟩,
  -- Seto et al., 2011; Kim, 2004) 2. Online Communicating.
  ⟨.statement, "", .yes, .no, "Seto et al., 2011; Kim, 2004) 2. Online Communicating.", [], (.fact "Seto et al., 2011; Kim, 2004) 2. Online Communicating."), .nonoperative, 290122⟩,
  -- Sex offenders who engaged in sexually explicit communications with, or sent pornographic photographs or videos, to minors or persons they believed to be minors by any electronic means present an increased degree of dangerousness among online only sex offenders.
  ⟨.definition, "Sex offenders", (.fact "who engaged in sexually explicit communications with, or sent pornographic photographs or videos, to minors or persons they believed to be minors by any electronic"), .no, "present an increased degree of dangerousness among online only sex offenders", [], (.fact "present an increased degree of dangerousness among online only sex offenders"), .review, 290123⟩,
  -- This subsection is applicable where: a. the sex offender made no attempt to lure the minor into meeting them;
  ⟨.scope, "This subsection", .yes, .no, "where: a. the sex offender made no attempt to lure the minor into meeting them", [], (.fact "where: a. the sex offender made no attempt to lure the minor into meeting them"), .review, 290124⟩,
  -- and b. the sex offender made no attempt to manipulate the minor into anything beyond perceiving (seeing or listening to) the sexually offensive material.
  ⟨.statement, "", .yes, .no, "and b. the sex offender made no attempt to manipulate the minor into anything beyond perceiving (seeing or listening to) the sexually offensive material.", [], (.fact "and b. the sex offender made no attempt to manipulate the minor into anything beyond perceiving (seeing or listening to) the sexually offensive material."), .nonoperative, 290125⟩,
  -- This subsection does not apply where an offender actively engaged in sexual behavior with a minor through electronic means, or encouraged a minor to take and/or share pornographic materials of themselves.
  ⟨.definition, "This subsection does not apply", (.fact "where an offender actively engaged in sexual behavior with a minor through electronic"), .no, "or encouraged a minor to take and/or share pornographic materials of themselves", [], (.fact "or encouraged a minor to take and/or share pornographic materials of themselves"), .review, 290126⟩,
  -- (Meridian et al., 2018; Seto, 2015;
  ⟨.statement, "", .yes, .no, "(Meridian et al., 2018; Seto, 2015;", [], (.fact "(Meridian et al., 2018; Seto, 2015;"), .nonoperative, 290127⟩,
  -- Babchishin et al., 2015) 3. Solicitation Offending.
  ⟨.statement, "", .yes, .no, "Babchishin et al., 2015) 3. Solicitation Offending.", [], (.fact "Babchishin et al., 2015) 3. Solicitation Offending."), .nonoperative, 290128⟩,
  -- Sex offenders who communicated online with minors or persons they believed to be minors by any electronic means to receive pornographic material of the victim or to discuss meeting in-person to engage in sexual misconduct present the greatest degree of dangerousness among online sex offenders.
  ⟨.definition, "Sex offenders", (.fact "who communicated online with minors or persons they believed to be minors by any electronic"), .no, "to receive pornographic material of the victim or to discuss meeting in-person to engage in sexual misconduct present the greatest degree of dangerousness among online sex offenders", [], (.fact "to receive pornographic material of the victim or to discuss meeting in-person to engage in sexual misconduct present the greatest degree of dangerousness among online sex offenders"), .review, 290129⟩,
  -- Such offenders present an increased risk of re-offense and degree of dangerousness compared to other online only sex offenders.
  ⟨.statement, "", .yes, .no, "Such offenders present an increased risk of re-offense and degree of dangerousness compared to other online only sex offenders.", [], (.fact "Such offenders present an increased risk of re-offense and degree of dangerousness compared to other online only sex offenders."), .nonoperative, 290130⟩,
  -- 803 CMR 1.33(36)(a)3. does not apply where an offender actually traveled or made arrangements for the victim to travel for the purpose of meeting in-person.
  ⟨.purpose, "803 CMR 1.33(36)(a)3. does not apply", (.fact "where an offender actually traveled or made arrangements for the victim to travel for the"), .no, "meeting in-person", [], (.fact "meeting in-person"), .review, 290131⟩,
  -- Such offenders are more akin to contact offenders and are best considered outside of this factor in assessing risk of re-offense and degree of dangerousness.
  ⟨.statement, "", .yes, .no, "Such offenders are more akin to contact offenders and are best considered outside of this factor in assessing risk of re-offense and degree of dangerousness.", [], (.fact "Such offenders are more akin to contact offenders and are best considered outside of this factor in assessing risk of re-offense and degree of dangerousness."), .nonoperative, 290132⟩,
  -- (Meridian et al., 2018; Seto, 2015;Babchishin et al., 2015;
  ⟨.statement, "", .yes, .no, "(Meridian et al., 2018; Seto, 2015;Babchishin et al., 2015;", [], (.fact "(Meridian et al., 2018; Seto, 2015;Babchishin et al., 2015;"), .nonoperative, 290133⟩,
  -- Seto et al., 2012; Babchishin et al., 2011;
  ⟨.statement, "", .yes, .no, "Seto et al., 2012; Babchishin et al., 2011;", [], (.fact "Seto et al., 2012; Babchishin et al., 2011;"), .nonoperative, 290134⟩,
  -- Briggs et al, 2011; Eke et al., 2011;
  ⟨.statement, "", .yes, .no, "Briggs et al, 2011; Eke et al., 2011;", [], (.fact "Briggs et al, 2011; Eke et al., 2011;"), .nonoperative, 290135⟩,
  -- Seto et al., 2011; Seto & Eke, 2005)
  ⟨.statement, "", .yes, .no, "Seto et al., 2011; Seto & Eke, 2005)", [], (.fact "Seto et al., 2011; Seto & Eke, 2005)"), .nonoperative, 290136⟩
]
def art16111p22 : Array Rule := #[
  -- (b) Adult Female. Factor 36 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 36", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 290137⟩,
  -- (c) Juvenile. Factor 36 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 36", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 290138⟩,
  -- Juvenile sex offenders whose online sex offenses and sexual misconduct only targeted similarly aged peers may present a lower risk of re-offense and degree of dangerousness than adult sex offenders who target juveniles as they are less likely to be sexually deviant.
  ⟨.permission, "Juvenile sex offenders", (.fact "whose online sex offenses and sexual misconduct only targeted similarly aged peers"), .no, "present a lower risk of re-offense and degree of dangerousness than adult sex offenders who target juveniles as they are less likely to be sexually deviant", [], (.fact "present a lower risk of re-offense and degree of dangerousness than adult sex offenders who target juveniles as they are less likely to be sexually deviant"), .review, 290139⟩,
  -- (Saleh et al., 2014) (37) Factor 37: Other Useful Information.
  ⟨.statement, "", .yes, .no, "(Saleh et al., 2014) (37) Factor 37: Other Useful Information.", [], (.fact "(Saleh et al., 2014) (37) Factor 37: Other Useful Information."), .nonoperative, 290140⟩,
  -- (a) Adult Male. Pursuant to M.G.L. c. 6, § 178L(1), the Board shall consider any information that it deems useful in determining risk of re-offense and degree of dangerousness posed by any sex offender.
  ⟨.duty, "Adult Male. Pursuant to M.G.L. c. 6, § 178L(1), the Board", .yes, .no, "consider any information that it deems useful in determining risk of re-offense and degree of dangerousness posed by any sex offender", [], (.fact "consider any information that it deems useful in determining risk of re-offense and degree of dangerousness posed by any sex offender"), .review, 290141⟩,
  -- (b) Adult Female. Factor 37 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 37", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 290142⟩,
  -- (c) Juvenile. Factor 37 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juvenile. Factor 37", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 290143⟩,
  -- (38) Factor 38: Victim Impact Statement.
  ⟨.statement, "", .yes, .no, "(38) Factor 38: Victim Impact Statement.", [], (.fact "(38) Factor 38: Victim Impact Statement."), .nonoperative, 290144⟩,
  -- (a) Adult Male. The Board recognizes the substantial impact sex offenses have on victims.
  ⟨.statement, "", .yes, .no, "(a) Adult Male. The Board recognizes the substantial impact sex offenses have on victims.", [], (.fact "(a) Adult Male. The Board recognizes the substantial impact sex offenses have on victims."), .nonoperative, 290145⟩,
  -- Pursuant to M.G.L. c. 6, § 178K(1)(k), the Board shall consider any written statement authored by the victim, the parent or guardian of a minor victim or a deceased victim, or the guardian of an adult victim of a sex offense that resulted in a conviction or adjudication as it relates to the sex offender's degree of dangerousness.
  ⟨.duty, "Pursuant to M.G.L. c. 6, § 178K(1)(k), the Board", .yes, .no, "consider any written statement authored by the victim, the parent or guardian of a minor victim or a deceased victim, or the guardian of an adult victim of a sex offense that resulted in a conviction or adjudication as it relates to the sex offender's degree of dangerousness", [], (.fact "consider any written statement authored by the victim, the parent or guardian of a minor victim or a deceased victim, or the guardian of an adult victim of a sex offense that resulted in a conviction or adjudication as it relates to the sex offender's degree of dangerousness"), .review, 290146⟩,
  -- (b) Adult Female. Factor 38 applies to adult female sex offenders in the same manner.
  ⟨.scope, "Adult Female. Factor 38", .yes, .no, "adult female sex offenders in the same manner", [], (.fact "adult female sex offenders in the same manner"), .review, 290147⟩,
  -- (c) Juveniles. Factor 38 applies to juvenile sex offenders in the same manner.
  ⟨.scope, "Juveniles. Factor 38", .yes, .no, "juvenile sex offenders in the same manner", [], (.fact "juvenile sex offenders in the same manner"), .review, 290148⟩
]
def art16111 : Article := ⟨16111,"803 CMR 1.33",((((art16111p0 ++ art16111p1) ++ (art16111p2 ++ (art16111p3 ++ art16111p4))) ++ ((art16111p5 ++ (art16111p6 ++ art16111p7)) ++ (art16111p8 ++ (art16111p9 ++ art16111p10)))) ++ (((art16111p11 ++ (art16111p12 ++ art16111p13)) ++ (art16111p14 ++ (art16111p15 ++ art16111p16))) ++ ((art16111p17 ++ (art16111p18 ++ art16111p19)) ++ (art16111p20 ++ (art16111p21 ++ art16111p22)))))⟩

-- 803 CMR 1.34 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16112p0 : Array Rule := #[
  -- (1) Pursuant to M.G.L. c. 6, § 178K(4) any agency as defined by M.G.L. c. 6, § 178C, shall provide to the Board, within 15 business days of request, any information that is relevant to the Board's classification and/or reclassification of a sex offender's level.
  ⟨.duty, "Pursuant to M.G.L. c. 6, § 178K(4) any agency as defined by M.G.L. c. 6, § 178C", .yes, .no, "provide to the Board, within 15 business days of request, any information that is relevant to the Board's classification and/or reclassification of a sex offender's level", [⟨"within 15 business days",.le,15,1,"business day"⟩], (.fact "provide to the Board, within 15 business days of request, any information that is relevant to the Board's classification and/or reclassification of a sex offender's level"), .review, 290149⟩,
  -- Such information includes but is not limited to:
  ⟨.inclusion, "Such information", .yes, .no, "but is not limited to", [], (.fact "but is not limited to"), .review, 290150⟩,
  -- (a) Any information associated with a conviction for a sex offense, including but not limited to, any narratives describing the offending behavior, victim statements and all investigative reports;
  ⟨.statement, "", .yes, .no, "(a) Any information associated with a conviction for a sex offense, including but not limited to, any narratives describing the offending behavior, victim statements and all investigative reports;", [], (.fact "(a) Any information associated with a conviction for a sex offense, including but not limited to, any narratives describing the offending behavior, victim statements and all investigative reports;"), .nonoperative, 290151⟩,
  -- (b) Any documentation demonstrating the offender has been investigated for or charged with committing a new sex offense;
  ⟨.statement, "", .yes, .no, "(b) Any documentation demonstrating the offender has been investigated for or charged with committing a new sex offense;", [], (.fact "(b) Any documentation demonstrating the offender has been investigated for or charged with committing a new sex offense;"), .nonoperative, 290152⟩,
  -- (c) Any documentation demonstrating the offender has been non-compliant with community supervision along with any reports generated as a result of non-compliance;
  ⟨.statement, "", .yes, .no, "(c) Any documentation demonstrating the offender has been non-compliant with community supervision along with any reports generated as a result of non-compliance;", [], (.fact "(c) Any documentation demonstrating the offender has been non-compliant with community supervision along with any reports generated as a result of non-compliance;"), .nonoperative, 290153⟩,
  -- (d) Any documentation demonstrating the offender has been non-compliant with required programing;
  ⟨.statement, "", .yes, .no, "(d) Any documentation demonstrating the offender has been non-compliant with required programing;", [], (.fact "(d) Any documentation demonstrating the offender has been non-compliant with required programing;"), .nonoperative, 290154⟩,
  -- (e) Any evaluation, risk assessment or discharge summary;
  ⟨.statement, "", .yes, .no, "(e) Any evaluation, risk assessment or discharge summary;", [], (.fact "(e) Any evaluation, risk assessment or discharge summary;"), .nonoperative, 290155⟩,
  -- (f) Any documentation demonstrating the offender has received any disciplinary reports for non-compliance with institutional rules and regulations;
  ⟨.statement, "", .yes, .no, "(f) Any documentation demonstrating the offender has received any disciplinary reports for non-compliance with institutional rules and regulations;", [], (.fact "(f) Any documentation demonstrating the offender has received any disciplinary reports for non-compliance with institutional rules and regulations;"), .nonoperative, 290156⟩,
  -- (g) Any restraining or harassment orders that have been issued;
  ⟨.statement, "", .yes, .no, "(g) Any restraining or harassment orders that have been issued;", [], (.fact "(g) Any restraining or harassment orders that have been issued;"), .nonoperative, 290157⟩,
  -- (h) Any new arrest or report generated as a result of violent or assaultive behavior;
  ⟨.statement, "", .yes, .no, "(h) Any new arrest or report generated as a result of violent or assaultive behavior;", [], (.fact "(h) Any new arrest or report generated as a result of violent or assaultive behavior;"), .nonoperative, 290158⟩,
  -- and (i) Any new arrest or report involving drugs or alcohol.
  ⟨.statement, "", .yes, .no, "and (i) Any new arrest or report involving drugs or alcohol.", [], (.fact "and (i) Any new arrest or report involving drugs or alcohol."), .nonoperative, 290159⟩,
  -- (2) Upon receipt and review of the information that has been provided to the Board, if the Board determines that additional information is necessary such agencies shall comply with the Board's request for additional information within ten business days.
  ⟨.duty, "", (.both (.fact "Upon receipt and review of the information that has been provided to the Board") (.fact "if the Board determines that additional information is necessary such agencies")), .no, "comply with the Board's request for additional information within ten business days", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "comply with the Board's request for additional information within ten business days"), .review, 290160⟩
]
def art16112 : Article := ⟨16112,"803 CMR 1.34",art16112p0⟩

-- 803 CMR 1.35 https://www.mass.gov/regulations/803-CMR-100-sex-offender-registry-board-registration-classification-and-dissemination
def art16113p0 : Array Rule := #[
  -- If any regulation or section, sub-section, sentence, phrase or portion thereof is found to be invalid by a court of competent jurisdiction for any reason, said portion shall be deemed a separate, distinct, and independent provision, and the validity of the other regulations shall not be affected.
  ⟨.construction, "sub-section, sentence, phrase or portion thereof is found to be invalid by a court of competent jurisdiction for any reason, said portion", (.fact "If any regulation or section"), .no, "shall be deemed a separate, distinct, and independent provision, and the validity of the other regulations shall not be affected", [], (.fact "shall be deemed a separate, distinct, and independent provision, and the validity of the other regulations shall not be affected"), .review, 290161⟩,
  -- REGULATORY AUTHORITY 803 CMR 1.00: M.G.L. c. 6, §§ 178C through 178Q.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 803 CMR 1.00: M.G.L. c. 6, §§ 178C through 178Q.", [], (.fact "REGULATORY AUTHORITY 803 CMR 1.00: M.G.L. c. 6, §§ 178C through 178Q."), .nonoperative, 290162⟩
]
def art16113 : Article := ⟨16113,"803 CMR 1.35",art16113p0⟩

-- 803 CMR 10.01 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16114p0 : Array Rule := #[
  -- (1) 803 CMR 10.00 is issued in accordance with M.G.L. c. 6, § 168B, M.G.L. c. 30A, and M.G.L. c. 140, §§ 122, 122A, and 123.
  ⟨.statement, "", .yes, .no, "(1) 803 CMR 10.00 is issued in accordance with M.G.L. c. 6, § 168B, M.G.L. c. 30A, and M.G.L. c. 140, §§ 122, 122A, and 123.", [], (.fact "(1) 803 CMR 10.00 is issued in accordance with M.G.L. c. 6, § 168B, M.G.L. c. 30A, and M.G.L. c. 140, §§ 122, 122A, and 123."), .nonoperative, 290163⟩,
  -- (2) Nothing contained in 803 CMR 10.00 shall be interpreted to limit the authority granted to the Department of Criminal Justice Information Services (DCJIS) or to its commissioner by the Massachusetts General Laws.
  ⟨.duty, "Nothing contained in 803 CMR 10.00", .yes, .no, "be interpreted to limit the authority granted to the Department of Criminal Justice Information Services (DCJIS) or to its commissioner by the Massachusetts General Laws", [], (.fact "be interpreted to limit the authority granted to the Department of Criminal Justice Information Services (DCJIS) or to its commissioner by the Massachusetts General Laws"), .review, 290164⟩
]
def art16114 : Article := ⟨16114,"803 CMR 10.01",art16114p0⟩

-- 803 CMR 10.02 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16115p0 : Array Rule := #[
  -- All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 10.00 by reference.
  ⟨.statement, "", .yes, .no, "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 10.00 by reference.", [], (.fact "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 10.00 by reference."), .nonoperative, 290165⟩,
  -- The following additional words and phrases as used in 803 CMR 10.02 shall have the following meanings: Electronic Communication Link.
  ⟨.duty, "The following additional words and phrases as used in 803 CMR 10.02", .yes, .no, "have the following meanings: Electronic Communication Link", [], (.fact "have the following meanings: Electronic Communication Link"), .review, 290166⟩,
  -- Refers to the Massachusetts Instant Record Check System
  ⟨.statement, "", .yes, .no, "Refers to the Massachusetts Instant Record Check System", [], (.fact "Refers to the Massachusetts Instant Record Check System"), .nonoperative, 290167⟩,
  -- (MIRCS). Gun. Firearms, rifles, shotguns, or machine guns as defined in M.G.L. c. 140, § 121.
  ⟨.definition, "Gun. Firearms, rifles, shotguns, or machine guns", .yes, .no, "M.G.L. c. 140, § 121", [], (.fact "M.G.L. c. 140, § 121"), .review, 290168⟩,
  -- Gun Dealer. A person licensed pursuant to M.G.L. c. 140, §122 to conduct gun transactions.
  ⟨.definition, "Gun Dealer", .yes, .no, "A person licensed pursuant to M.G.L. c. 140, §122 to conduct gun transactions", [], (.fact "A person licensed pursuant to M.G.L. c. 140, §122 to conduct gun transactions"), .review, 290169⟩,
  -- Massachusetts Instant Record Check System (MIRCS).
  ⟨.statement, "", .yes, .no, "Massachusetts Instant Record Check System (MIRCS).", [], (.fact "Massachusetts Instant Record Check System (MIRCS)."), .nonoperative, 290170⟩,
  -- The automated system (and any successor system) owned and maintained by the DCJIS that provides on-line firearms licensing by licensing authorities and on-line reporting of gun transactions by gun dealers.
  ⟨.statement, "", .yes, .no, "The automated system (and any successor system) owned and maintained by the DCJIS that provides on-line firearms licensing by licensing authorities and on-line reporting of gun transactions by gun dealers.", [], (.fact "The automated system (and any successor system) owned and maintained by the DCJIS that provides on-line firearms licensing by licensing authorities and on-line reporting of gun transactions by gun dealers."), .nonoperative, 290171⟩,
  -- The MIRCS is the sole electronic communication link by which a gun dealer may submit gun transaction data to the DCJIS.
  ⟨.permission, "The MIRCS is the sole electronic communication link by", (.fact "which a gun dealer"), .no, "submit gun transaction data to the DCJIS", [], (.fact "submit gun transaction data to the DCJIS"), .review, 290172⟩,
  -- Personal Identification Number (PIN).
  ⟨.statement, "", .yes, .no, "Personal Identification Number (PIN).", [], (.fact "Personal Identification Number (PIN)."), .nonoperative, 290173⟩,
  -- A unique, arbitrary string of characters generated by the MIRCS for each firearms licensee at the time of first issue and at each license renewal.
  ⟨.statement, "", .yes, .no, "A unique, arbitrary string of characters generated by the MIRCS for each firearms licensee at the time of first issue and at each license renewal.", [], (.fact "A unique, arbitrary string of characters generated by the MIRCS for each firearms licensee at the time of first issue and at each license renewal."), .nonoperative, 290174⟩,
  -- Verification. The process of verifying the identity of the firearms license holder and the validity of the firearms license.
  ⟨.definition, "Verification", .yes, .no, "The process of verifying the identity of the firearms license holder and the validity of the firearms license", [], (.fact "The process of verifying the identity of the firearms license holder and the validity of the firearms license"), .review, 290175⟩,
  -- There are two steps in the verification process.
  ⟨.statement, "", .yes, .no, "There are two steps in the verification process.", [], (.fact "There are two steps in the verification process."), .nonoperative, 290176⟩,
  -- The first involves the submission of the licensee's PIN to the DCJIS and the DCJIS response regarding the identity of the purchaser and the validity of the license.
  ⟨.statement, "", .yes, .no, "The first involves the submission of the licensee's PIN to the DCJIS and the DCJIS response regarding the identity of the purchaser and the validity of the license.", [], (.fact "The first involves the submission of the licensee's PIN to the DCJIS and the DCJIS response regarding the identity of the purchaser and the validity of the license."), .nonoperative, 290177⟩,
  -- The second step involves the visual inspection of the firearms license presented and the visual comparison of the photo on the license to the individual presenting the license.
  ⟨.statement, "", .yes, .no, "The second step involves the visual inspection of the firearms license presented and the visual comparison of the photo on the license to the individual presenting the license.", [], (.fact "The second step involves the visual inspection of the firearms license presented and the visual comparison of the photo on the license to the individual presenting the license."), .nonoperative, 290178⟩,
  -- Legacy License. A firearm license issued in the Commonwealth by a licensing authority that has not been issued via the MIRCS.
  ⟨.definition, "Legacy License", .yes, .no, "A firearm license issued in the Commonwealth by a licensing authority that has not been issued via the MIRCS", [], (.fact "A firearm license issued in the Commonwealth by a licensing authority that has not been issued via the MIRCS"), .review, 290179⟩,
  -- (MA REG. # 1333, Dated 2-24-17)
  ⟨.statement, "", .yes, .no, "(MA REG. # 1333, Dated 2-24-17)", [], (.fact "(MA REG. # 1333, Dated 2-24-17)"), .nonoperative, 290180⟩
]
def art16115 : Article := ⟨16115,"803 CMR 10.02",art16115p0⟩

-- 803 CMR 10.03 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16116p0 : Array Rule := #[
  -- 803 CMR 10.00 applies to Gun dealers licensed pursuant to M.G.L. c. 140, § 122.
  ⟨.scope, "803 CMR 10.00", .yes, .no, "Gun dealers licensed pursuant to M.G.L. c. 140, § 122", [], (.fact "Gun dealers licensed pursuant to M.G.L. c. 140, § 122"), .review, 290181⟩
]
def art16116 : Article := ⟨16116,"803 CMR 10.03",art16116p0⟩

-- 803 CMR 10.04 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16117p0 : Array Rule := #[
  -- (1) Only Gun dealers that have successfully completed the MIRCS training provided by the DCJIS will be granted access to MIRCS.
  ⟨.procedure, "Only Gun dealers", (.fact "that have successfully completed the MIRCS training provided by the DCJIS"), .no, "access to MIRCS", [], (.fact "access to MIRCS"), .review, 290182⟩,
  -- (2) Said training shall be completed within 60 days of notice from the commissioner of the DCJIS.
  ⟨.duty, "Said training", .yes, .no, "be completed within 60 days of notice from the commissioner of the DCJIS", [⟨"within 60 days",.le,60,1,"day"⟩], (.both (.fact "be completed") (.quantity "elapsed | within 60 days of notice from the commissioner of the DCJIS" ⟨"within 60 days",.le,60,1,"day"⟩)), .review, 290183⟩
]
def art16117 : Article := ⟨16117,"803 CMR 10.04",art16117p0⟩

-- 803 CMR 10.05 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16118p0 : Array Rule := #[
  -- (1) As mandated by M.G.L. c. 6, § 172M, gun dealers shall obtain from the DCJIS all available criminal offender record information (CORI) prior to accepting a person as an employee to determine the suitability of such individual if the person will have direct and unmonitored contact with firearms, shotguns, or rifles.
  ⟨.duty, "As mandated by M.G.L. c. 6, § 172M, gun dealers", (.fact "if the person will have direct and unmonitored contact with firearms, shotguns, or rifles"), .no, "obtain from the DCJIS all available criminal offender record information (CORI) prior to accepting a person as an employee to determine the suitability of such individual", [], (.fact "obtain from the DCJIS all available criminal offender record information (CORI) prior to accepting a person as an employee to determine the suitability of such individual"), .review, 290184⟩,
  -- (2) In order to obtain CORI for this purpose, gun dealers shall register for an iCORI account and submit CORI requests as provided in 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.duty, "In order to obtain CORI for this purpose, gun dealers", .yes, .no, "register for an iCORI account and submit CORI requests as provided in 803 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.both (.fact "register for an iCORI account") (.fact "submit CORI requests as provided in 803 CMR 2.00: Criminal Offender Record Information (CORI)")), .review, 290185⟩,
  -- (3) Gun dealers mandated by M.G.L. c. 6, § 172M to conduct CORI checks on employees are subject to the provisions of M.G.L. c. 6, §§ 168 through 178B and 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.statement, "", .yes, .no, "(3) Gun dealers mandated by M.G.L. c. 6, § 172M to conduct CORI checks on employees are subject to the provisions of M.G.L. c. 6, §§ 168 through 178B and 803 CMR 2.00: Criminal Offender Record Information (CORI).", [], (.fact "(3) Gun dealers mandated by M.G.L. c. 6, § 172M to conduct CORI checks on employees are subject to the provisions of M.G.L. c. 6, §§ 168 through 178B and 803 CMR 2.00: Criminal Offender Record Information (CORI)."), .nonoperative, 290186⟩,
  -- (4) A gun dealer who has no employees shall submit a form, specified by the DCJIS Commissioner, to the DCJIS attesting to the fact that he or she is exempt from the provisions of M.G.L. c. 6, § 172M.
  ⟨.duty, "A gun dealer", (.fact "who has no employees"), .no, "submit a form, specified by the DCJIS Commissioner, to the DCJIS attesting to the fact that he or she is exempt from the provisions of M.G.L. c. 6, § 172M", [], (.fact "submit a form, specified by the DCJIS Commissioner, to the DCJIS attesting to the fact that he or she is exempt from the provisions of M.G.L. c. 6, § 172M"), .review, 290187⟩,
  -- (5) Failure to comply with the background check requirements set forth in 803 CMR 10.05 shall be reported by the DCJIS to the local licensing authority that issued the gun dealer's license.
  ⟨.duty, "Failure to comply with the background check requirements set forth in 803 CMR 10.05", .yes, .no, "be reported by the DCJIS to the local licensing authority that issued the gun dealer's license", [], (.fact "be reported by the DCJIS to the local licensing authority that issued the gun dealer's license"), .review, 290188⟩
]
def art16118 : Article := ⟨16118,"803 CMR 10.05",art16118p0⟩

-- 803 CMR 10.06 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16119p0 : Array Rule := #[
  -- In order to electronically transmit gun transactions to the DCJIS via the MIRCS, gun dealers are required to obtain the following:
  ⟨.duty, "In order to electronically transmit gun transactions to the DCJIS via the MIRCS, gun dealers", .yes, .no, "obtain the following", [], (.fact "obtain the following"), .review, 290189⟩,
  -- (1) an internet connection; (2) any type of computer that can connect to the internet;
  ⟨.statement, "", .yes, .no, "(1) an internet connection; (2) any type of computer that can connect to the internet;", [], (.fact "(1) an internet connection; (2) any type of computer that can connect to the internet;"), .nonoperative, 290190⟩,
  -- and (3) a printer.
  ⟨.statement, "", .yes, .no, "and (3) a printer.", [], (.fact "and (3) a printer."), .nonoperative, 290191⟩
]
def art16119 : Article := ⟨16119,"803 CMR 10.06",art16119p0⟩

-- 803 CMR 10.07 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16120p0 : Array Rule := #[
  -- Gun transactions must be reported electronically to the DCJIS via the MIRCS.
  ⟨.duty, "Gun transactions", .yes, .no, "be reported electronically to the DCJIS via the MIRCS", [], (.fact "be reported electronically to the DCJIS via the MIRCS"), .review, 290192⟩,
  -- (1) The gun dealer will conduct a physical verification of the firearms license and will also compare the photograph on the license to the individual who presented it.
  ⟨.procedure, "The gun dealer", .yes, .no, "conduct a physical verification of the firearms license and will also compare the photograph on the license to the individual who presented it", [], (.fact "conduct a physical verification of the firearms license and will also compare the photograph on the license to the individual who presented it"), .review, 290193⟩,
  -- (2) The gun dealer will enter the following information for each gun transaction:
  ⟨.procedure, "The gun dealer", .yes, .no, "enter the following information for each gun transaction", [], (.fact "enter the following information for each gun transaction"), .review, 290194⟩,
  -- (a) the license number appearing on the firearms license;
  ⟨.statement, "", .yes, .no, "(a) the license number appearing on the firearms license;", [], (.fact "(a) the license number appearing on the firearms license;"), .nonoperative, 290195⟩,
  -- (b) the type of gun being purchased;
  ⟨.statement, "", .yes, .no, "(b) the type of gun being purchased;", [], (.fact "(b) the type of gun being purchased;"), .nonoperative, 290196⟩,
  -- (c) an indication as to whether or not the gun is a large capacity weapon;
  ⟨.statement, "", .yes, .no, "(c) an indication as to whether or not the gun is a large capacity weapon;", [], (.fact "(c) an indication as to whether or not the gun is a large capacity weapon;"), .nonoperative, 290197⟩,
  -- (d) the PIN that corresponds to the firearms license;
  ⟨.statement, "", .yes, .no, "(d) the PIN that corresponds to the firearms license;", [], (.fact "(d) the PIN that corresponds to the firearms license;"), .nonoperative, 290198⟩,
  -- and (e) the detailed decriptive information of the firearm.
  ⟨.statement, "", .yes, .no, "and (e) the detailed decriptive information of the firearm.", [], (.fact "and (e) the detailed decriptive information of the firearm."), .nonoperative, 290199⟩,
  -- (3) After the gun information has been entered into the MIRCS, the gun dealer shall contact the National Instant Check System (NICS).
  ⟨.duty, "the gun dealer", (.fact "After the gun information has been entered into the MIRCS"), .no, "contact the National Instant Check System (NICS)", [], (.fact "contact the National Instant Check System (NICS)"), .review, 290200⟩,
  -- (4) The gun dealer will print out two copies of the completed FA-10 Form, giving one copy to the purchaser and keeping one copy for the gun dealer's records.
  ⟨.procedure, "The gun dealer", .yes, .no, "print out two copies of the completed FA-10 Form, giving one copy to the purchaser and keeping one copy for the gun dealer's records", [], (.fact "print out two copies of the completed FA-10 Form, giving one copy to the purchaser and keeping one copy for the gun dealer's records"), .review, 290201⟩,
  -- The purchaser's signature is required on the gun dealer's copy of the FA-10 Form.
  ⟨.statement, "", .yes, .no, "The purchaser's signature is required on the gun dealer's copy of the FA-10 Form.", [], (.fact "The purchaser's signature is required on the gun dealer's copy of the FA-10 Form."), .nonoperative, 290202⟩,
  -- (5) If MIRCS displays a message that a license is "on hold", the gun dealer shall not proceed with the gun transaction and shall instruct the purchaser to contact the purchaser's licensing authority.
  ⟨.ban, "the gun dealer", (.fact "If MIRCS displays a message that a license is \"on hold\""), .no, "proceed with the gun transaction and shall instruct the purchaser to contact the purchaser's licensing authority", [], (.fact "proceed with the gun transaction and shall instruct the purchaser to contact the purchaser's licensing authority"), .review, 290203⟩,
  -- (6) In the event that the purchaser's identity and the validity of his or her license cannot be ascertained through the use of a personal identification number, the gun dealer shall immediately contact the DCJIS.
  ⟨.ban, "", (.fact "In the event that the purchaser's identity and the validity of his or her license"), .no, "be ascertained through the use of a personal identification number, the gun dealer shall immediately contact the DCJIS", [], (.fact "be ascertained through the use of a personal identification number, the gun dealer shall immediately contact the DCJIS"), .review, 290204⟩
]
def art16120 : Article := ⟨16120,"803 CMR 10.07",art16120p0⟩

-- 803 CMR 10.08 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16121p0 : Array Rule := #[
  -- Notwithstanding the MIRCS submission requirements set forth in 803 CMR 10.07, a gun dealer may transmit a gun transaction to the DCJIS in an alternative manner, to be determined by the commissioner of the DCJIS or his or her designee, if:
  ⟨.permission, "a gun dealer", (.both (.fact "Notwithstanding the MIRCS submission requirements set forth in 803 CMR 10.07") (.fact "if")), .no, "transmit a gun transaction to the DCJIS in an alternative manner, to be determined by the commissioner of the DCJIS or his or her designee", [], (.fact "transmit a gun transaction to the DCJIS in an alternative manner, to be determined by the commissioner of the DCJIS or his or her designee"), .review, 290205⟩,
  -- (1) granted authorization per gun transaction by the commissioner or his or her designee;
  ⟨.statement, "", .yes, .no, "(1) granted authorization per gun transaction by the commissioner or his or her designee;", [], (.fact "(1) granted authorization per gun transaction by the commissioner or his or her designee;"), .nonoperative, 290206⟩,
  -- and (2) the commissioner or his or her designee determines that the MIRCS infrastructure is not operational.
  ⟨.statement, "", .yes, .no, "and (2) the commissioner or his or her designee determines that the MIRCS infrastructure is not operational.", [], (.fact "and (2) the commissioner or his or her designee determines that the MIRCS infrastructure is not operational."), .nonoperative, 290207⟩
]
def art16121 : Article := ⟨16121,"803 CMR 10.08",art16121p0⟩

-- 803 CMR 10.09 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16122p0 : Array Rule := #[
  -- Gun dealers and their agents shall utilize MIRCS for the purpose of conducting gun transactions, including sales, rentals, leases, and transfers and to access all previous sales submitted by the respective gun dealer.
  ⟨.duty, "Gun dealers and their agents", .yes, .no, "utilize MIRCS for the purpose of conducting gun transactions, including sales, rentals, leases, and transfers and to access all previous sales submitted by the respective gun dealer", [], (.fact "utilize MIRCS for the purpose of conducting gun transactions, including sales, rentals, leases, and transfers and to access all previous sales submitted by the respective gun dealer"), .review, 290208⟩,
  -- No interface or other automated mechanism for accessing MIRCS shall be permitted without the express written permission of the commissioner of the DCJIS.
  ⟨.ban, "interface or other automated mechanism for accessing MIRCS", .yes, .no, "be permitted without the express written permission of the commissioner of the DCJIS", [], (.fact "be permitted without the express written permission of the commissioner of the DCJIS"), .review, 290209⟩
]
def art16122 : Article := ⟨16122,"803 CMR 10.09",art16122p0⟩

-- 803 CMR 10.10 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16123p0 : Array Rule := #[
  -- Any licensed gun dealer who violates any provision of, or is otherwise not in compliance with, 803 CMR 10.00 may be found in violation of M.G.L. c. 140, §§ 122 and 123.
  ⟨.permission, "Any licensed gun dealer", (.fact "who violates any provision of, or is otherwise not in compliance with, 803 CMR 10.00"), .no, "be found in violation of M.G.L. c. 140, §§ 122 and 123", [], (.fact "be found in violation of M.G.L. c. 140, §§ 122 and 123"), .review, 290210⟩,
  -- The DCJIS shall promptly notify the licensing authority of any such violations.
  ⟨.duty, "The DCJIS", .yes, .no, "promptly notify the licensing authority of any such violations", [], (.fact "promptly notify the licensing authority of any such violations"), .draft, 290211⟩
]
def art16123 : Article := ⟨16123,"803 CMR 10.10",art16123p0⟩

-- 803 CMR 10.11 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16124p0 : Array Rule := #[
  -- A licensing authority, as defined by M.G.L. c. 140, shall only disseminate information contained in the MIRCS as authorized by M.G.L. c. 66, § 10.
  ⟨.duty, "A licensing authority, as defined by M.G.L. c. 140", .yes, .no, "only disseminate information contained in the MIRCS as authorized by M.G.L. c. 66, § 10", [], (.fact "only disseminate information contained in the MIRCS as authorized by M.G.L. c. 66, § 10"), .review, 290212⟩
]
def art16124 : Article := ⟨16124,"803 CMR 10.11",art16124p0⟩

-- 803 CMR 10.12 https://www.mass.gov/regulations/803-CMR-1000-gun-transaction-recording
def art16125p0 : Array Rule := #[
  -- If any provision of 803 CMR 10.00, or the application thereof, is held to be invalid, such invalidity shall not affect the other provisions or the application of any other part of 803 CMR 10.00 not specifically held invalid and, to this end, the provisions of 803 CMR 10.00 and various applications thereof are declared to be severable.
  ⟨.ban, "or the application thereof, is held to be invalid, such invalidity", (.fact "If any provision of 803 CMR 10.00"), .no, "affect the other provisions or the application of any other part of 803 CMR 10.00 not specifically held invalid and, to this end, the provisions of 803 CMR 10.00 and various applications thereof are declared to be severable", [], (.fact "affect the other provisions or the application of any other part of 803 CMR 10.00 not specifically held invalid and, to this end, the provisions of 803 CMR 10.00 and various applications thereof are declared to be severable"), .review, 290213⟩,
  -- REGULATORY AUTHORITY 803 CMR 10.00: M.G.L. c. 4, § 7;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 803 CMR 10.00: M.G.L. c. 4, § 7;", [], (.fact "REGULATORY AUTHORITY 803 CMR 10.00: M.G.L. c. 4, § 7;"), .nonoperative, 290214⟩,
  -- c. 6, §§ 168B and 172M; c. 30A; c. 66, §10;
  ⟨.statement, "", .yes, .no, "c. 6, §§ 168B and 172M; c. 30A; c. 66, §10;", [], (.fact "c. 6, §§ 168B and 172M; c. 30A; c. 66, §10;"), .nonoperative, 290215⟩,
  -- c. 140, §§122, 122A and 123.
  ⟨.statement, "", .yes, .no, "c. 140, §§122, 122A and 123.", [], (.fact "c. 140, §§122, 122A and 123."), .nonoperative, 290216⟩
]
def art16125 : Article := ⟨16125,"803 CMR 10.12",art16125p0⟩

-- 803 CMR 11.01 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16126p0 : Array Rule := #[
  -- (1) 803 CMR 11.00 sets forth requirements and procedures for Consumer Reporting Agencies that request CORI from DCJIS to screen their own prospective or current employees, that request CORI from DCJIS on behalf of iCORI-registered clients, or that request Open CORI.
  ⟨.purpose, "803 CMR 11.00", .yes, .no, "requirements and procedures for Consumer Reporting Agencies that request CORI from DCJIS to screen their own prospective or current employees, that request CORI from DCJIS on behalf of iCORI-registered clients, or that request Open CORI", [], (.fact "requirements and procedures for Consumer Reporting Agencies that request CORI from DCJIS to screen their own prospective or current employees, that request CORI from DCJIS on behalf of iCORI-registered clients, or that request Open CORI"), .review, 290217⟩,
  -- (2) Nothing contained in 803 CMR 11.00 shall be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws.
  ⟨.duty, "Nothing contained in 803 CMR 11.00", .yes, .no, "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws", [], (.fact "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws"), .review, 290218⟩
]
def art16126 : Article := ⟨16126,"803 CMR 11.01",art16126p0⟩

-- 803 CMR 11.02 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16127p0 : Array Rule := #[
  -- All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR) and 10.00: Gun Transaction Recording are incorporated in 803 CMR 11.00 by reference.
  ⟨.statement, "", .yes, .no, "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR) and 10.00: Gun Transaction Recording are incorporated in 803 CMR 11.00 by reference.", [], (.fact "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR) and 10.00: Gun Transaction Recording are incorporated in 803 CMR 11.00 by reference."), .nonoperative, 290219⟩,
  -- The following additional words and phrases as used in 803 CMR 11.00 shall have the following meanings: Consumer Reporting Agency (CRA).
  ⟨.duty, "The following additional words and phrases as used in 803 CMR 11.00", .yes, .no, "have the following meanings: Consumer Reporting Agency (CRA)", [], (.fact "have the following meanings: Consumer Reporting Agency (CRA)"), .review, 290220⟩,
  -- Any person which, for monetary fees, dues, or on a cooperative, not-for-profit basis, regularly engages, in whole or in part, in the practice of assembling or evaluating consumer criminal history, credit information, or other information on consumers for the purpose of furnishing consumer reports to third parties, and which uses any means or facility of interstate commerce for the purpose of preparing or furnishing consumer reports.
  ⟨.definition, "Any person", (.fact "which, for monetary fees, dues, or on a cooperative, not-for-profit basis, regularly engages, in whole or in part, in the practice of assembling or evaluating consumer criminal history, credit information, or other information on consumers for the purpose of furnishing consumer reports to third parties, and which uses any"), .no, "or facility of interstate commerce for the purpose of preparing or furnishing consumer reports", [], (.fact "or facility of interstate commerce for the purpose of preparing or furnishing consumer reports"), .review, 290221⟩,
  -- Decision Maker. An entity that requests, receives, or reviews CORI results and is authorized by its client to decide whether to hire or accept an individual based on the CORI received from DCJIS. iCORI-registered Client.
  ⟨.definition, "Decision Maker", .yes, .no, "An entity that requests, receives, or reviews CORI results and is authorized by its client to decide whether to hire or accept an individual based on the CORI received from DCJIS. iCORI-registered Client", [], (.fact "An entity that requests, receives, or reviews CORI results and is authorized by its client to decide whether to hire or accept an individual based on the CORI received from DCJIS. iCORI-registered Client"), .review, 290222⟩,
  -- An entity registered in the iCORI system to access CORI from DCJIS that delegates this responsibility to a CRA.
  ⟨.statement, "", .yes, .no, "An entity registered in the iCORI system to access CORI from DCJIS that delegates this responsibility to a CRA.", [], (.fact "An entity registered in the iCORI system to access CORI from DCJIS that delegates this responsibility to a CRA."), .nonoperative, 290223⟩,
  -- Person. A natural person, corporation, association, partnership, or other legal entity.
  ⟨.definition, "Person", .yes, .no, "A natural person, corporation, association, partnership, or other legal entity", [], (.fact "A natural person, corporation, association, partnership, or other legal entity"), .review, 290224⟩
]
def art16127 : Article := ⟨16127,"803 CMR 11.02",art16127p0⟩

-- 803 CMR 11.03 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16128p0 : Array Rule := #[
  -- (1) CRA access to CORI must be accomplished through the iCORI system.
  ⟨.duty, "CRA access to CORI", .yes, .no, "be accomplished through the iCORI system", [], (.fact "be accomplished through the iCORI system"), .review, 290225⟩,
  -- (2) To register for iCORI access, a CRA must follow the procedures outlined in 803 CMR 2.04: iCORI Registration.
  ⟨.duty, "To register for iCORI access, a CRA", .yes, .no, "follow the procedures outlined in 803 CMR 2.04: iCORI Registration", [], (.fact "follow the procedures outlined in 803 CMR 2.04: iCORI Registration"), .review, 290226⟩,
  -- (3) Each CRA client shall also register for an iCORI account, as described in 803 CMR 2.22: Use of a Consumer Reporting Agency (CRA), before the CRA may access the iCORI system on behalf of the client.
  ⟨.duty, "Each CRA client", .yes, .no, "also register for an iCORI account, as described in 803 CMR 2.22: Use of a Consumer Reporting Agency (CRA), before the CRA may access the iCORI system on behalf of the client", [], (.fact "also register for an iCORI account, as described in 803 CMR 2.22: Use of a Consumer Reporting Agency (CRA), before the CRA may access the iCORI system on behalf of the client"), .review, 290227⟩
]
def art16128 : Article := ⟨16128,"803 CMR 11.03",art16128p0⟩

-- 803 CMR 11.04 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16129p0 : Array Rule := #[
  -- (1) A CRA may receive the following levels of CORI access:
  ⟨.permission, "A CRA", .yes, .no, "receive the following levels of CORI access", [], (.fact "receive the following levels of CORI access"), .review, 290228⟩,
  -- (a) Standard access for screening its current employees and employment applicants;
  ⟨.statement, "", .yes, .no, "(a) Standard access for screening its current employees and employment applicants;", [], (.fact "(a) Standard access for screening its current employees and employment applicants;"), .nonoperative, 290229⟩,
  -- (b) The same level of CORI access as is provided to the iCORI registered client on whose behalf the CRA will be performing CORI checks.
  ⟨.procedure, "The same level of CORI access as is provided to the iCORI registered client on", (.fact "whose behalf the CRA"), .no, "be performing CORI checks", [], (.fact "be performing CORI checks"), .review, 290230⟩,
  -- Any CRA that requests CORI beyond the level of access to which its iCORI registered client is entitled shall be in violation of 803 CMR 11.00;
  ⟨.duty, "Any CRA", (.fact "that requests CORI beyond the level of access to which its iCORI registered client is entitled"), .no, "be in violation of 803 CMR 11.00", [], (.fact "be in violation of 803 CMR 11.00"), .review, 290231⟩,
  -- and (c) Open Access to CORI for any lawful purpose.
  ⟨.statement, "", .yes, .no, "and (c) Open Access to CORI for any lawful purpose.", [], (.fact "and (c) Open Access to CORI for any lawful purpose."), .nonoperative, 290232⟩,
  -- (2) For each CORI request, the iCORI-registered client shall provide accurate identifying information for the subject to the CRA and the purpose for which the subject's CORI is being requested.
  ⟨.duty, "For each CORI request, the iCORI-registered client", (.fact "subject to the CRA and the purpose for which the subject's CORI is being requested"), .no, "provide accurate identifying information for the", [], (.fact "provide accurate identifying information for the"), .review, 290233⟩,
  -- (3) For each CORI request, the CRA shall submit to DCJIS the accurate identifying information for the subject and the purpose for the CORI request as provided by its iCORI-registered client.
  ⟨.duty, "For each CORI request, the CRA", .yes, .no, "submit to DCJIS the accurate identifying information for the subject and the purpose for the CORI request as provided by its iCORI-registered client", [], (.fact "submit to DCJIS the accurate identifying information for the subject and the purpose for the CORI request as provided by its iCORI-registered client"), .review, 290234⟩
]
def art16129 : Article := ⟨16129,"803 CMR 11.04",art16129p0⟩

-- 803 CMR 11.05 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16130p0 : Array Rule := #[
  -- (1) For purposes of submitting a CORI request to screen its own employees, a CRA shall be considered an employer as that term is referenced in 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.construction, "For purposes of submitting a CORI request to screen its own employees, a CRA", .yes, .no, "be considered an employer as that term is referenced in 803 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.fact "be considered an employer as that term is referenced in 803 CMR 2.00: Criminal Offender Record Information (CORI)"), .review, 290235⟩,
  -- (2) Prior to submitting a CORI request to screen its own current or prospective employees, a CRA shall obtain a signed CORI Acknowledgement Form and follow all procedures related to the CORI Acknowledgment Form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI.
  ⟨.duty, "Prior to submitting a CORI request to screen its own current or prospective employees, a CRA", .yes, .no, "obtain a signed CORI Acknowledgement Form and follow all procedures related to the CORI Acknowledgment Form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI", [], (.fact "obtain a signed CORI Acknowledgement Form and follow all procedures related to the CORI Acknowledgment Form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI"), .review, 290236⟩,
  -- (3) A CRA shall not be required to obtain a separate CORI Acknowledgment Form provided, however, that it has incorporated the Massachusetts CRA CORI Acknowledgement language, published by DCJIS, on its existing form and the fields on the DCJIS CORI Acknowledgment Form are included either on the CRA form or in the subject's application.
  ⟨.ban, "A CRA", (.fact "provided, however, that it has incorporated the Massachusetts CRA CORI Acknowledgement language, published by DCJIS, on its existing form and the fields on the DCJIS CORI Acknowledgment Form are included either on the CRA form or in the subject's application"), .no, "be required to obtain a separate CORI Acknowledgment Form", [], (.fact "be required to obtain a separate CORI Acknowledgment Form"), .review, 290237⟩,
  -- (4) A CORI Acknowledgement Form may be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms.
  ⟨.permission, "A CORI Acknowledgement Form", .yes, .no, "be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms", [], (.fact "be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms"), .review, 290238⟩,
  -- (5) After a period of one year, a new CORI Acknowledgement Form shall be obtained from the subject.
  ⟨.duty, "a new CORI Acknowledgement Form", (.fact "After a period of one year"), .no, "be obtained from the subject", [], (.fact "be obtained from the subject"), .review, 290239⟩,
  -- Subsequent CORI requests are subject to the procedures related to subsequent verification of identity as set forth in 803 CMR 2.13: Identity Verification Exemption for Subsequent CORI Checks.
  ⟨.scope, "Subsequent CORI requests", .yes, .no, "the procedures related to subsequent verification of identity as set forth in 803 CMR 2.13: Identity Verification Exemption for Subsequent CORI Checks", [], (.fact "the procedures related to subsequent verification of identity as set forth in 803 CMR 2.13: Identity Verification Exemption for Subsequent CORI Checks"), .review, 290240⟩,
  -- (6) Nothing in 803 CMR 11.00 shall be construed to prohibit a CRA or an iCORI-registered client from making an adverse licensing, employment, or housing decision on the basis of a subject's refusal to consent to a lawful request for CORI.
  ⟨.construction, "Nothing in 803 CMR 11.00", .yes, .no, "shall be construed to prohibit a CRA or an iCORI-registered client from making an adverse licensing, employment, or housing decision on the basis of a subject's refusal to consent to a lawful request for CORI", [], (.fact "shall be construed to prohibit a CRA or an iCORI-registered client from making an adverse licensing, employment, or housing decision on the basis of a subject's refusal to consent to a lawful request for CORI"), .review, 290241⟩
]
def art16130 : Article := ⟨16130,"803 CMR 11.05",art16130p0⟩

-- 803 CMR 11.06 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16131p0 : Array Rule := #[
  -- (1) To obtain CORI on behalf of an iCORI-registered client, the client must have an active and valid iCORI account number which the CRA shall provide at the time of the CORI request.
  ⟨.duty, "To obtain CORI on behalf of an iCORI-registered client, the client", .yes, .no, "have an active and valid iCORI account number which the CRA shall provide at the time of the CORI request", [], (.fact "have an active and valid iCORI account number which the CRA shall provide at the time of the CORI request"), .review, 290242⟩,
  -- A CRA may request Open Access to CORI on behalf of iCORI-registered clients that do not have valid iCORI accounts.
  ⟨.permission, "A CRA", .yes, .no, "request Open Access to CORI on behalf of iCORI-registered clients that do not have valid iCORI accounts", [], (.fact "request Open Access to CORI on behalf of iCORI-registered clients that do not have valid iCORI accounts"), .draft, 290243⟩,
  -- (2) Before a CRA may submit a CORI request on behalf of an iCORI-registered client, the client must authorized the CRA through the iCORI system to request CORI on its behalf.
  ⟨.permission, "Before a CRA", .yes, .no, "submit a CORI request on behalf of an iCORI-registered client, the client must authorized the CRA through the iCORI system to request CORI on its behalf", [], (.fact "submit a CORI request on behalf of an iCORI-registered client, the client must authorized the CRA through the iCORI system to request CORI on its behalf"), .review, 290244⟩,
  -- A CRA is prohibited from submitting CORI requests on behalf of iCORI-registered clients that have not authorized it to do so through iCORI.
  ⟨.ban, "A CRA", .yes, .no, "submitting CORI requests on behalf of iCORI-registered clients that have not authorized it to do so through iCORI", [], (.fact "submitting CORI requests on behalf of iCORI-registered clients that have not authorized it to do so through iCORI"), .draft, 290245⟩,
  -- This includes, but is not limited to, iCORI-registered clients that have chosen to rescind their CRA designation.
  ⟨.inclusion, "This", .yes, .no, "but is not limited to, iCORI-registered clients that have chosen to rescind their CRA designation", [], (.fact "but is not limited to, iCORI-registered clients that have chosen to rescind their CRA designation"), .review, 290246⟩,
  -- (3) Before the CRA may submit a CORI request on behalf of an iCORI-registered client, the client must provide the CRA with the following:
  ⟨.permission, "Before the CRA", .yes, .no, "submit a CORI request on behalf of an iCORI-registered client, the client must provide the CRA with the following", [], (.fact "submit a CORI request on behalf of an iCORI-registered client, the client must provide the CRA with the following"), .review, 290247⟩,
  -- (a) an affirmation that the client notified the subject, in writing, of its intent to obtain CORI through a CRA and received permission to do so from the subject;
  ⟨.statement, "", .yes, .no, "(a) an affirmation that the client notified the subject, in writing, of its intent to obtain CORI through a CRA and received permission to do so from the subject;", [], (.fact "(a) an affirmation that the client notified the subject, in writing, of its intent to obtain CORI through a CRA and received permission to do so from the subject;"), .nonoperative, 290248⟩,
  -- (b) an affirmation that the client has a copy of the signed CRA CORI acknowledgment on file;
  ⟨.statement, "", .yes, .no, "(b) an affirmation that the client has a copy of the signed CRA CORI acknowledgment on file;", [], (.fact "(b) an affirmation that the client has a copy of the signed CRA CORI acknowledgment on file;"), .nonoperative, 290249⟩,
  -- (c) an affirmation that the client is in compliance with federal and state credit reporting statutes;
  ⟨.statement, "", .yes, .no, "(c) an affirmation that the client is in compliance with federal and state credit reporting statutes;", [], (.fact "(c) an affirmation that the client is in compliance with federal and state credit reporting statutes;"), .nonoperative, 290250⟩,
  -- (d) an affirmation that the client will not misuse any information in the CRA report in violation of federal or state equal employment opportunity laws or regulations;
  ⟨.ban, "an affirmation", (.fact "that the client"), .no, "misuse any information in the CRA report in violation of federal or state equal employment opportunity laws or regulations", [], (.fact "misuse any information in the CRA report in violation of federal or state equal employment opportunity laws or regulations"), .review, 290251⟩,
  -- and (e) when a request is submitted for employment purposes, a statement indicating whether the annual salary of the position for which the subject is being screened is either above or below $75,000.
  ⟨.statement, "", .yes, .no, "and (e) when a request is submitted for employment purposes, a statement indicating whether the annual salary of the position for which the subject is being screened is either above or below $75,000.", [], (.fact "and (e) when a request is submitted for employment purposes, a statement indicating whether the annual salary of the position for which the subject is being screened is either above or below $75,000."), .nonoperative, 290252⟩
]
def art16131 : Article := ⟨16131,"803 CMR 11.06",art16131p0⟩

-- 803 CMR 11.07 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16132p0 : Array Rule := #[
  -- (1) As provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements, a CRA shall maintain a CORI policy.
  ⟨.duty, "As provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements, a CRA", .yes, .no, "maintain a CORI policy", [], (.fact "maintain a CORI policy"), .review, 290253⟩,
  -- (2) A CRA shall also maintain a need to know list for CORI authorized staff as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements.
  ⟨.duty, "A CRA", .yes, .no, "also maintain a need to know list for CORI authorized staff as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements", [], (.fact "also maintain a need to know list for CORI authorized staff as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements"), .review, 290254⟩
]
def art16132 : Article := ⟨16132,"803 CMR 11.07",art16132p0⟩

-- 803 CMR 11.08 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16133p0 : Array Rule := #[
  -- (1) A CRA shall not electronically or physically store CORI results unless the CRA has been authorized by its iCORI-registered client to act as the decision maker.
  ⟨.ban, "A CRA", .yes, (.fact "unless the CRA has been authorized by its iCORI-registered client to act as the decision maker"), "electronically or physically store CORI results", [], (.fact "electronically or physically store CORI results"), .review, 290255⟩,
  -- (2) CRA decision makers and iCORI-registered clients shall only store and retain hard copies and electronic copies of CORI as provided in 803 CMR 2.12: Storage and Retention of CORI.
  ⟨.duty, "CRA decision makers and iCORI-registered clients", .yes, .no, "only store and retain hard copies and electronic copies of CORI as provided in 803 CMR 2.12: Storage and Retention of CORI", [], (.fact "only store and retain hard copies and electronic copies of CORI as provided in 803 CMR 2.12: Storage and Retention of CORI"), .review, 290256⟩,
  -- (3) A CRA may transmit CORI results to its iCORI registered client(s) via electronic means, provided any CORI data transmitted electronically shall been encrypted.
  ⟨.permission, "A CRA", .yes, .no, "transmit CORI results to its iCORI registered client(s) via electronic means, provided any CORI data transmitted electronically shall been encrypted", [], (.fact "transmit CORI results to its iCORI registered client(s) via electronic means, provided any CORI data transmitted electronically shall been encrypted"), .review, 290257⟩,
  -- (4) Each CRA who is acting as an authorized decision maker may retain CORI for a period of not longer than seven years from the date it was obtained.
  ⟨.permission, "Each CRA", (.fact "who is acting as an authorized decision maker"), .no, "retain CORI for a period of not longer than seven years from the date it was obtained", [], (.fact "retain CORI for a period of not longer than seven years from the date it was obtained"), .review, 290258⟩
]
def art16133 : Article := ⟨16133,"803 CMR 11.08",art16133p0⟩

-- 803 CMR 11.09 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16134p0 : Array Rule := #[
  -- (1) Hard and electronic copies of CORI shall only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgement Forms.
  ⟨.duty, "Hard and electronic copies of CORI", .yes, .no, "only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgement Forms", [], (.fact "only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgement Forms"), .review, 290259⟩
]
def art16134 : Article := ⟨16134,"803 CMR 11.09",art16134p0⟩

-- 803 CMR 11.10 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16135p0 : Array Rule := #[
  -- (1) The CORI a CRA may disseminate to its iCORI-registered client depends upon the level of access to which the client is entitled for each particular CORI request, and, in the case of employment applicants, whether the position for which the subject is being screened has an annual salary of $75,000 or more.
  ⟨.permission, "The CORI a CRA", (.fact "upon the level of access to which the client is entitled for each particular CORI request, and, in the case of employment applicants, whether the position for which the subject is being screened has an annual salary of $75,000 or more"), .no, "disseminate to its iCORI-registered client depends", [], (.fact "disseminate to its iCORI-registered client depends"), .review, 290260⟩,
  -- (a) If the client is entitled to Standard Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases, except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.right, "", (.fact "If the client"), (.fact "except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant"), "Standard Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases", [⟨"less than $75,000",.lt,75000,1,"dollar"⟩], (.fact "Standard Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases"), .review, 290261⟩,
  -- 2. all misdemeanor and felony convictions;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor and felony convictions;", [], (.fact "2. all misdemeanor and felony convictions;"), .nonoperative, 290262⟩,
  -- 3. all dispositions of not guilty by reason of insanity, except for those dispositions that are seven or more years old from the date of the CORI report;
  ⟨.statement, "", .yes, .no, "3. all dispositions of not guilty by reason of insanity, except for those dispositions that are seven or more years old from the date of the CORI report;", [], (.fact "3. all dispositions of not guilty by reason of insanity, except for those dispositions that are seven or more years old from the date of the CORI report;"), .nonoperative, 290263⟩,
  -- and 4. juvenile information, but only where the subject was adjudicated as an adult.
  ⟨.statement, "", .yes, .no, "and 4. juvenile information, but only where the subject was adjudicated as an adult.", [], (.fact "and 4. juvenile information, but only where the subject was adjudicated as an adult."), .nonoperative, 290264⟩,
  -- (b) If the iCORI registered client is entitled to Standard Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.right, "", (.fact "If the iCORI registered client"), .no, "Standard Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed", [], (.fact "Standard Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed"), .review, 290265⟩,
  -- 2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;", [], (.fact "2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290266⟩,
  -- 3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;", [], (.fact "3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290267⟩,
  -- and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed, including information relating to such offenses where the subject was adjudicated as an adult.
  ⟨.definition, "and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, (.fact "unless sealed, including information relating to such offenses where the subject was adjudicated as an adult"), "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290268⟩,
  -- (c) If the client is entitled to Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases, except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.right, "", (.fact "If the client"), (.fact "except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant"), "Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases", [], (.fact "Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases"), .review, 290269⟩,
  -- 2. all misdemeanor and felony convictions;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor and felony convictions;", [], (.fact "2. all misdemeanor and felony convictions;"), .nonoperative, 290270⟩,
  -- and 3. juvenile information, but only where the subject was adjudicated as an adult while younger than 18 years old.
  ⟨.statement, "", .yes, .no, "and 3. juvenile information, but only where the subject was adjudicated as an adult while younger than 18 years old.", [], (.fact "and 3. juvenile information, but only where the subject was adjudicated as an adult while younger than 18 years old."), .nonoperative, 290271⟩,
  -- (d) If the client is entitled to Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.right, "", (.fact "If the client"), .no, "Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed", [], (.fact "Required 1 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed"), .review, 290272⟩,
  -- 2. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "2. all adult misdemeanor convictions and felony convictions;", [], (.fact "2. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290273⟩,
  -- 3. offenses for which the subject was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "3. offenses for which the subject was adjudicated as an adult;", [], (.fact "3. offenses for which the subject was adjudicated as an adult;"), .nonoperative, 290274⟩,
  -- and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.statement, "", .yes, .no, "and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.", [], (.fact "and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed."), .nonoperative, 290275⟩,
  -- (e) If the client is entitled to Required 2 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases, except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.right, "", (.fact "If the client"), (.fact "except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant"), "Required 2 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases", [], (.fact "Required 2 Access to Criminal Offender Record Information, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases"), .review, 290276⟩,
  -- 2. all misdemeanor and felony convictions;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor and felony convictions;", [], (.fact "2. all misdemeanor and felony convictions;"), .nonoperative, 290277⟩,
  -- 3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.statement, "", .yes, .no, "3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;", [], (.fact "3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;"), .nonoperative, 290278⟩,
  -- and 4. juvenile information, but only where the subject was adjudicated as an adult.
  ⟨.statement, "", .yes, .no, "and 4. juvenile information, but only where the subject was adjudicated as an adult.", [], (.fact "and 4. juvenile information, but only where the subject was adjudicated as an adult."), .nonoperative, 290279⟩,
  -- (f) If the iCORI registered client is entitled to Required 2 Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction;
  ⟨.right, "", (.fact "If the iCORI registered client"), .no, "Required 2 Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction", [], (.fact "Required 2 Access to CORI and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction"), .review, 290280⟩,
  -- 2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.statement, "", .yes, .no, "2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;", [], (.fact "2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;"), .nonoperative, 290281⟩,
  -- 3. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "3. all adult misdemeanor convictions and felony convictions;", [], (.fact "3. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290282⟩,
  -- 4. offenses for which the subject was adjudicated as an adult ;
  ⟨.statement, "", .yes, .no, "4. offenses for which the subject was adjudicated as an adult ;", [], (.fact "4. offenses for which the subject was adjudicated as an adult ;"), .nonoperative, 290283⟩
]
def art16135p1 : Array Rule := #[
  -- and 5. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.statement, "", .yes, .no, "and 5. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.", [], (.fact "and 5. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed."), .nonoperative, 290284⟩,
  -- (g) If the iCORI registered client is entitled to Required 3 or Required 4 Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases, except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.right, "", (.fact "If the iCORI registered client"), (.fact "except those pending cases that are seven or more years old from the date of the CORI report and that did not result in a warrant"), "Required 3 or Required 4 Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases", [], (.fact "Required 3 or Required 4 Access to CORI, as defined in 803 CMR 2.05: Levels of Access to CORI, and the position for which the subject is being screened or in which the subject currently works has an annual salary of less than $75,000, a CRA may disseminate: 1. all pending cases"), .review, 290285⟩,
  -- 2. all misdemeanor and felony convictions;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor and felony convictions;", [], (.fact "2. all misdemeanor and felony convictions;"), .nonoperative, 290286⟩,
  -- 3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;
  ⟨.statement, "", .yes, .no, "3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;", [], (.fact "3. all non-conviction information, except non-conviction information that is seven or more years old from the date of the CORI report and that did not result in a warrant;"), .nonoperative, 290287⟩,
  -- and 4. juvenile information, but only where the subject was adjudicated as an adult.
  ⟨.statement, "", .yes, .no, "and 4. juvenile information, but only where the subject was adjudicated as an adult.", [], (.fact "and 4. juvenile information, but only where the subject was adjudicated as an adult."), .nonoperative, 290288⟩,
  -- (h) If the client is entitled to Required 3 or Required 4 CORI access and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction;
  ⟨.right, "", (.fact "If the client"), .no, "Required 3 or Required 4 CORI access and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction", [], (.fact "Required 3 or Required 4 CORI access and the position for which the subject is being screened or in which the subject currently works has an annual salary of $75,000 or more, a CRA may disseminate: 1. criminal offenses that did not result in a conviction"), .review, 290289⟩,
  -- 2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.statement, "", .yes, .no, "2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;", [], (.fact "2. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;"), .nonoperative, 290290⟩,
  -- 3. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "3. all adult misdemeanor convictions and felony convictions;", [], (.fact "3. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290291⟩,
  -- 4. offenses for which the subject was adjudicated as an adult ;
  ⟨.statement, "", .yes, .no, "4. offenses for which the subject was adjudicated as an adult ;", [], (.fact "4. offenses for which the subject was adjudicated as an adult ;"), .nonoperative, 290292⟩,
  -- and 5. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.definition, "and 5. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, (.fact "unless sealed"), "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290293⟩,
  -- (2) Any CRA that receives CORI from DCJIS and which has reason to believe that the information contained therein has, in whole or in part, been disclosed in error, shall contact DCJIS to request that the CORI be reviewed before disseminating the CORI results to the iCORI-registered client.
  ⟨.duty, "Any CRA", (.fact "that receives CORI from DCJIS and which has reason to believe that the information contained therein has, in whole or in part, been disclosed in error"), .no, "contact DCJIS to request that the CORI be reviewed before disseminating the CORI results to the iCORI-registered client", [], (.fact "contact DCJIS to request that the CORI be reviewed before disseminating the CORI results to the iCORI-registered client"), .review, 290294⟩,
  -- (3) Any CRA that knowingly disseminates CORI beyond the scope permitted by the Fair Credit Reporting Act, 15 U.S.C. § 1681, and 803 CMR 2.00: Criminal Offender Record Information
  ⟨.statement, "", .yes, .no, "(3) Any CRA that knowingly disseminates CORI beyond the scope permitted by the Fair Credit Reporting Act, 15 U.S.C. § 1681, and 803 CMR 2.00: Criminal Offender Record Information", [], (.fact "(3) Any CRA that knowingly disseminates CORI beyond the scope permitted by the Fair Credit Reporting Act, 15 U.S.C. § 1681, and 803 CMR 2.00: Criminal Offender Record Information"), .nonoperative, 290295⟩,
  -- (CORI) shall be in violation of applicable laws and regulations.
  ⟨.duty, "", .yes, .no, "be in violation of applicable laws and regulations", [], (.fact "be in violation of applicable laws and regulations"), .review, 290296⟩,
  -- (4) Any CRA that knowingly disseminates CORI beyond the level of access to which its iCORI-registered client is entitled shall be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.duty, "Any CRA", (.fact "that knowingly disseminates CORI beyond the level of access to which its iCORI-registered client is entitled"), .no, "be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.fact "be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI)"), .review, 290297⟩,
  -- (5) Any CRA that knowingly fails to provide a copy of the CORI results to its iCORI-registered client shall be in violation of 8.03 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.duty, "Any CRA", (.fact "that knowingly fails to provide a copy of the CORI results to its iCORI-registered client"), .no, "be in violation of 8.03 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.fact "be in violation of 8.03 CMR 2.00: Criminal Offender Record Information (CORI)"), .review, 290298⟩,
  -- (a) A CRA may provide a summary of the CORI results in a report to the client.
  ⟨.permission, "A CRA", .yes, .no, "provide a summary of the CORI results in a report to the client", [], (.fact "provide a summary of the CORI results in a report to the client"), .draft, 290299⟩,
  -- The CRA shall also provide an exact copy of the CORI results received from DCJIS to the client.
  ⟨.duty, "The CRA", .yes, .no, "also provide an exact copy of the CORI results received from DCJIS to the client", [], (.fact "also provide an exact copy of the CORI results received from DCJIS to the client"), .draft, 290300⟩,
  -- A CRA may redact information from the CORI results in order to comply with the disclosure requirements in 15 U.S.C. § 1681;
  ⟨.permission, "A CRA", .yes, .no, "redact information from the CORI results in order to comply with the disclosure requirements in 15 U.S.C. § 1681", [], (.fact "redact information from the CORI results in order to comply with the disclosure requirements in 15 U.S.C. § 1681"), .review, 290301⟩,
  -- provided, however, that it shall provide the remaining information in the format received from the iCORI system.
  ⟨.duty, "", (.fact "provided, however, that it"), .no, "provide the remaining information in the format received from the iCORI system", [], (.fact "provide the remaining information in the format received from the iCORI system"), .review, 290302⟩,
  -- (b) A CRA may only disseminate CORI results to its iCORI-registered client(s).
  ⟨.permission, "A CRA", .yes, .no, "only disseminate CORI results to its iCORI-registered client(s)", [], (.fact "only disseminate CORI results to its iCORI-registered client(s)"), .review, 290303⟩,
  -- (c) Any CRA that knowingly disseminates CORI results to a party that is not one of its iCORI-registered client(s) shall be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI).
  ⟨.duty, "Any CRA", (.fact "that knowingly disseminates CORI results to a party that is not one of its iCORI-registered client(s)"), .no, "be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI)", [], (.fact "be in violation of 803 CMR 2.00: Criminal Offender Record Information (CORI)"), .review, 290304⟩
]
def art16135 : Article := ⟨16135,"803 CMR 11.10",(art16135p0 ++ art16135p1)⟩

-- 803 CMR 11.11 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16136p0 : Array Rule := #[
  -- (1) A CRA is a decision maker for CORI request purposes if it has been authorized by its iCORI-registered client to receive CORI results and, based on those results, to decide whether to hire or accept an individual for employment, housing, volunteer, or licensing purposes.
  ⟨.statement, "", .yes, .no, "(1) A CRA is a decision maker for CORI request purposes if it has been authorized by its iCORI-registered client to receive CORI results and, based on those results, to decide whether to hire or accept an individual for employment, housing, volunteer, or licensing purposes.", [], (.fact "(1) A CRA is a decision maker for CORI request purposes if it has been authorized by its iCORI-registered client to receive CORI results and, based on those results, to decide whether to hire or accept an individual for employment, housing, volunteer, or licensing purposes."), .nonoperative, 290305⟩,
  -- (2) If a CRA intends to question the subject about the subject's CORI received from DCJIS, the CRA shall provide the subject with a copy of the CORI report prior to questioning.
  ⟨.duty, "the CRA", (.fact "If a CRA intends to question the subject about the subject's CORI received from DCJIS"), .no, "provide the subject with a copy of the CORI report prior to questioning", [], (.fact "provide the subject with a copy of the CORI report prior to questioning"), .draft, 290306⟩
]
def art16136 : Article := ⟨16136,"803 CMR 11.11",art16136p0⟩

-- 803 CMR 11.12 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16137p0 : Array Rule := #[
  -- (1) If a CRA is authorized to be the decision maker by an iCORI-registered client, before notifying the client of a potential adverse decision based on a subject's CORI received from DCJIS, the CRA shall:
  ⟨.permission, "", (.fact "If a CRA"), .no, "be the decision maker by an iCORI-registered client, before notifying the client of a potential adverse decision based on a subject's CORI received from DCJIS, the CRA shall", [], (.fact "be the decision maker by an iCORI-registered client, before notifying the client of a potential adverse decision based on a subject's CORI received from DCJIS, the CRA shall"), .review, 290307⟩,
  -- (a) provide the subject with a pre-adverse action disclosure that includes a copy of his or her consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission, by meeting the subject in person, by telephone, by electronic communication, by fax, or by hard copy correspondence;
  ⟨.inclusion, "provide the subject with a pre-adverse action disclosure", (.fact "that"), .no, "a copy of his or her consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission, by meeting the subject in person, by telephone, by electronic communication, by fax, or by hard copy correspondence", [], (.fact "a copy of his or her consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission, by meeting the subject in person, by telephone, by electronic communication, by fax, or by hard copy correspondence"), .review, 290308⟩,
  -- (b) notify the subject of the potential adverse decision;
  ⟨.statement, "", .yes, .no, "(b) notify the subject of the potential adverse decision;", [], (.fact "(b) notify the subject of the potential adverse decision;"), .nonoperative, 290309⟩,
  -- (c) provide a copy of the CORI to the subject;
  ⟨.statement, "", .yes, .no, "(c) provide a copy of the CORI to the subject;", [], (.fact "(c) provide a copy of the CORI to the subject;"), .nonoperative, 290310⟩,
  -- (d) provide a copy of the CRA's CORI Policy to the subject, if applicable;
  ⟨.statement, "", .yes, .no, "(d) provide a copy of the CRA's CORI Policy to the subject, if applicable;", [], (.fact "(d) provide a copy of the CRA's CORI Policy to the subject, if applicable;"), .nonoperative, 290311⟩,
  -- (e) identify the information in the CORI that is the basis for the inclination to make an adverse decision;
  ⟨.statement, "", .yes, .no, "(e) identify the information in the CORI that is the basis for the inclination to make an adverse decision;", [], (.fact "(e) identify the information in the CORI that is the basis for the inclination to make an adverse decision;"), .nonoperative, 290312⟩,
  -- (f) provide the subject with a copy of the DCJIS information concerning the process for correcting a criminal record;
  ⟨.statement, "", .yes, .no, "(f) provide the subject with a copy of the DCJIS information concerning the process for correcting a criminal record;", [], (.fact "(f) provide the subject with a copy of the DCJIS information concerning the process for correcting a criminal record;"), .nonoperative, 290313⟩,
  -- (g) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI;
  ⟨.statement, "", .yes, .no, "(g) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI;", [], (.fact "(g) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI;"), .nonoperative, 290314⟩,
  -- and (h) document all steps taken to comply with 803 CMR 11.00.
  ⟨.statement, "", .yes, .no, "and (h) document all steps taken to comply with 803 CMR 11.00.", [], (.fact "and (h) document all steps taken to comply with 803 CMR 11.00."), .nonoperative, 290315⟩,
  -- (2) If a subject claims that the CORI provided by the CRA is incomplete or inaccurate, the CRA shall investigate the subject's claim, unless the CRA has a reasonable basis to deem the subject's claim frivolous.
  ⟨.duty, "the CRA", (.fact "If a subject claims that the CORI provided by the CRA is incomplete or inaccurate"), (.fact "unless the CRA has a reasonable basis to deem the subject's claim frivolous"), "investigate the subject's claim", [], (.fact "investigate the subject's claim"), .review, 290316⟩,
  -- If a CRA receives a claim from a subject that the criminal history information provided by the CRA is inaccurate or incomplete, and if the CRA obtained the criminal history information from DCJIS, the CRA shall also notify DCJIS, in writing, of the subject's claim and shall also include a copy of the subject's claim of incomplete or inaccurate criminal history information.
  ⟨.duty, "and the CRA", (.both (.fact "If a CRA receives a claim from a subject that the criminal history information provided by the CRA is inaccurate or incomplete") (.fact "if the CRA obtained the criminal history information from DCJIS")), .no, "also notify DCJIS, in writing, of the subject's claim and shall also include a copy of the subject's claim of incomplete or inaccurate criminal history information", [], (.both (.fact "also notify DCJIS, in writing, of the subject's claim") (.fact "also include a copy of the subject's claim of incomplete or inaccurate criminal history information")), .review, 290317⟩,
  -- (3) The copy of any CORI provided by a CRA pursuant to 803 CMR 11.12(1)(c) shall not be transmitted to the subject by unsecured email.
  ⟨.ban, "The copy of any CORI provided by a CRA pursuant to 803 CMR 11.12(1)(c)", .yes, .no, "be transmitted to the subject by unsecured email", [], (.fact "be transmitted to the subject by unsecured email"), .review, 290318⟩,
  -- (4) A CRA obtaining CORI from the DCJIS is subject to the authority of the CRRB.
  ⟨.scope, "A CRA obtaining CORI from the DCJIS", .yes, .no, "the authority of the CRRB", [], (.fact "the authority of the CRRB"), .review, 290319⟩
]
def art16137 : Article := ⟨16137,"803 CMR 11.12",art16137p0⟩

-- 803 CMR 11.13 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16138p0 : Array Rule := #[
  -- Any CRA that obtains CORI from DCJIS shall be subject to audit as described in 803 CMR 2.23: Audits by DCJIS.
  ⟨.status, "Any CRA", (.both (.fact "subject to audit as described in 803 CMR 2.23: Audits by DCJIS") (.fact "that obtains CORI from DCJIS")), .no, "shall be", [], (.fact "shall be"), .review, 290320⟩
]
def art16138 : Article := ⟨16138,"803 CMR 11.13",art16138p0⟩

-- 803 CMR 11.14 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16139p0 : Array Rule := #[
  -- Nothing in 803 CMR 11.00 shall limit the ability of a CRA or an iCORI-registered client to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public.
  ⟨.duty, "Nothing in 803 CMR 11.00", .yes, .no, "limit the ability of a CRA or an iCORI-registered client to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public", [], (.fact "limit the ability of a CRA or an iCORI-registered client to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public"), .review, 290321⟩
]
def art16139 : Article := ⟨16139,"803 CMR 11.14",art16139p0⟩

-- 803 CMR 11.15 https://www.mass.gov/regulations/803-CMR-1100-consumer-reporting-agency-cra
def art16140p0 : Array Rule := #[
  -- If any provision of 803 CMR 11.00, or the application thereof, is held to be invalid, such invalidity shall not affect the other provisions or the application of any other part of 803 CMR 11.00 not specifically held invalid and, to this end, the provisions of 803 CMR 11.00 and various applications thereof are declared to be severable.
  ⟨.ban, "or the application thereof, is held to be invalid, such invalidity", (.fact "If any provision of 803 CMR 11.00"), .no, "affect the other provisions or the application of any other part of 803 CMR 11.00 not specifically held invalid and, to this end, the provisions of 803 CMR 11.00 and various applications thereof are declared to be severable", [], (.fact "affect the other provisions or the application of any other part of 803 CMR 11.00 not specifically held invalid and, to this end, the provisions of 803 CMR 11.00 and various applications thereof are declared to be severable"), .review, 290322⟩,
  -- REGULATORY AUTHORITY 803 CMR 11.00: M.G.L. c. 6, §§ 167A and 172, and M.G.L. c. 30A.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 803 CMR 11.00: M.G.L. c. 6, §§ 167A and 172, and M.G.L. c. 30A.", [], (.fact "REGULATORY AUTHORITY 803 CMR 11.00: M.G.L. c. 6, §§ 167A and 172, and M.G.L. c. 30A."), .nonoperative, 290323⟩
]
def art16140 : Article := ⟨16140,"803 CMR 11.15",art16140p0⟩

-- 803 CMR 2.01 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16141p0 : Array Rule := #[
  -- (1) 803 CMR 2.00 sets forth the establishment and use of the iCORI system to access CORI.
  ⟨.purpose, "803 CMR 2.00", .yes, .no, "the establishment and use of the iCORI system to access CORI", [], (.fact "the establishment and use of the iCORI system to access CORI"), .review, 290324⟩,
  -- 803 CMR 2.00 further sets forth procedures for accessing CORI for the purpose of evaluating applicants for employment, volunteer opportunities, or professional licensing, as well as CORI complaint procedures.
  ⟨.purpose, "803 CMR 2.00 further", .yes, .no, "procedures for accessing CORI for the purpose of evaluating applicants for employment, volunteer opportunities, or professional licensing, as well as CORI complaint procedures", [], (.fact "procedures for accessing CORI for the purpose of evaluating applicants for employment, volunteer opportunities, or professional licensing, as well as CORI complaint procedures"), .review, 290325⟩,
  -- (2) 803 CMR 2.00 applies to all users of the iCORI system, including employers, governmental licensing authorities, and individuals seeking to obtain criminal history information.
  ⟨.scope, "803 CMR 2.00", .yes, .no, "all users of the iCORI system, including employers, governmental licensing authorities, and individuals seeking to obtain criminal history information", [], (.fact "all users of the iCORI system, including employers, governmental licensing authorities, and individuals seeking to obtain criminal history information"), .review, 290326⟩,
  -- (3) Nothing contained in 803 CMR 2.00 shall be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to the Department of Criminal Justice Information Services (DCJIS) by the Massachusetts General Laws.
  ⟨.duty, "Nothing contained in 803 CMR 2.00", .yes, .no, "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to the Department of Criminal Justice Information Services (DCJIS) by the Massachusetts General Laws", [], (.fact "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to the Department of Criminal Justice Information Services (DCJIS) by the Massachusetts General Laws"), .review, 290327⟩
]
def art16141 : Article := ⟨16141,"803 CMR 2.01",art16141p0⟩

-- 803 CMR 2.02 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16142p0 : Array Rule := #[
  -- All definitions set forth in 803 CMR 5.00: Criminal Offender Record Information
  ⟨.statement, "", .yes, .no, "All definitions set forth in 803 CMR 5.00: Criminal Offender Record Information", [], (.fact "All definitions set forth in 803 CMR 5.00: Criminal Offender Record Information"), .nonoperative, 290328⟩,
  -- (CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry
  ⟨.statement, "", .yes, .no, "(CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry", [], (.fact "(CORI) - Housing, 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry"), .nonoperative, 290329⟩,
  -- (VNR), 10.00: Gun Transaction Recording, and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 2.02 by reference.
  ⟨.statement, "", .yes, .no, "(VNR), 10.00: Gun Transaction Recording, and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 2.02 by reference.", [], (.fact "(VNR), 10.00: Gun Transaction Recording, and 11.00: Consumer Reporting Agency (CRA) are incorporated in 803 CMR 2.02 by reference."), .nonoperative, 290330⟩,
  -- The following additional words and phrases as used in 803 CMR 2.00 shall have the following meanings: Adjudicated as an Adult.
  ⟨.duty, "The following additional words and phrases as used in 803 CMR 2.00", .yes, .no, "have the following meanings: Adjudicated as an Adult", [], (.fact "have the following meanings: Adjudicated as an Adult"), .review, 290331⟩,
  -- For purposes of CORI dissemination under 803 CMR 2.00, an offense is adjudicated as adult if the subject has been adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department.
  ⟨.statement, "", .yes, .no, "For purposes of CORI dissemination under 803 CMR 2.00, an offense is adjudicated as adult if the subject has been adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department.", [], (.fact "For purposes of CORI dissemination under 803 CMR 2.00, an offense is adjudicated as adult if the subject has been adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department."), .nonoperative, 290332⟩,
  -- Apostille. A form of authentication applied by the Secretary of the Commonwealth to documents for use in countries that participate in the Hague Convention of 1961.
  ⟨.definition, "Apostille", .yes, .no, "A form of authentication applied by the Secretary of the Commonwealth to documents for use in countries that participate in the Hague Convention of 1961", [], (.fact "A form of authentication applied by the Secretary of the Commonwealth to documents for use in countries that participate in the Hague Convention of 1961"), .review, 290333⟩,
  -- Consumer Reporting Agency (CRA). Any person or entity which, for monetary fees, dues, or on a cooperative, not-for-profit basis, regularly engages in whole or in part in the practice of assembling or evaluating criminal history, credit, or other information on consumers for the purpose of furnishing consumer reports to third parties, and which uses any means or facility of interstate commerce for the purpose of preparing or furnishing consumer reports.
  ⟨.definition, "Consumer Reporting Agency (CRA). Any person or entity", (.fact "which, for monetary fees, dues, or on a cooperative, not-for-profit basis, regularly engages in whole or in part in the practice of assembling or evaluating criminal history, credit, or other information on consumers for the purpose of furnishing consumer reports to third parties, and which uses any"), .no, "or facility of interstate commerce for the purpose of preparing or furnishing consumer reports", [], (.fact "or facility of interstate commerce for the purpose of preparing or furnishing consumer reports"), .review, 290334⟩,
  -- Criminal History Information. As used in 803 CMR 2.00, criminal history information is any Massachusetts information identifying an individual in connection with any alleged criminal offense, regardless of whether that information is public or non-public and regardless of whether it is obtained from DCJIS or any other source.
  ⟨.statement, "", .yes, .no, "Criminal History Information. As used in 803 CMR 2.00, criminal history information is any Massachusetts information identifying an individual in connection with any alleged criminal offense, regardless of whether that information is public or non-public and regardless of whether it is obtained from DCJIS or any other source.", [], (.fact "Criminal History Information. As used in 803 CMR 2.00, criminal history information is any Massachusetts information identifying an individual in connection with any alleged criminal offense, regardless of whether that information is public or non-public and regardless of whether it is obtained from DCJIS or any other source."), .nonoperative, 290335⟩,
  -- For example, an entry in a Massachusetts police department’s daily log is publicly available, but it is nevertheless criminal history information for purposes of 803 CMR 2.00 if it identifies an individual in connection with any alleged criminal offense.
  ⟨.statement, "", .yes, .no, "For example, an entry in a Massachusetts police department’s daily log is publicly available, but it is nevertheless criminal history information for purposes of 803 CMR 2.00 if it identifies an individual in connection with any alleged criminal offense.", [], (.fact "For example, an entry in a Massachusetts police department’s daily log is publicly available, but it is nevertheless criminal history information for purposes of 803 CMR 2.00 if it identifies an individual in connection with any alleged criminal offense."), .nonoperative, 290336⟩,
  -- Criminal Justice Agency (CJA). An agency in Massachusetts at any level of government which performs as its principal function activities relating to:
  ⟨.definition, "Criminal Justice Agency (CJA)", .yes, .no, "An agency in Massachusetts at any level of government which performs as its principal function activities relating to", [], (.fact "An agency in Massachusetts at any level of government which performs as its principal function activities relating to"), .review, 290337⟩,
  -- (a) crime prevention, including research or the sponsorship of research;
  ⟨.statement, "", .yes, .no, "(a) crime prevention, including research or the sponsorship of research;", [], (.fact "(a) crime prevention, including research or the sponsorship of research;"), .nonoperative, 290338⟩,
  -- (b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of juvenile or criminal offenders;
  ⟨.statement, "", .yes, .no, "(b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of juvenile or criminal offenders;", [], (.fact "(b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of juvenile or criminal offenders;"), .nonoperative, 290339⟩,
  -- and/or (c) the collection, storage, dissemination, or usage of juvenile or criminal offender record information.
  ⟨.statement, "", .yes, .no, "and/or (c) the collection, storage, dissemination, or usage of juvenile or criminal offender record information.", [], (.fact "and/or (c) the collection, storage, dissemination, or usage of juvenile or criminal offender record information."), .nonoperative, 290340⟩,
  -- Criminal Offender Record Information (CORI).
  ⟨.statement, "", .yes, .no, "Criminal Offender Record Information (CORI).", [], (.fact "Criminal Offender Record Information (CORI)."), .nonoperative, 290341⟩,
  -- Is defined in 803 CMR 2.03. Criminal Record Review Board (CRRB).
  ⟨.definition, "", .yes, .no, "in 803 CMR 2.03. Criminal Record Review Board (CRRB)", [], (.fact "in 803 CMR 2.03. Criminal Record Review Board (CRRB)"), .review, 290342⟩,
  -- A statutorily-created board within DCJIS that reviews complaints and investigates allegations of violations of the laws and regulations governing CORI.
  ⟨.statement, "", .yes, .no, "A statutorily-created board within DCJIS that reviews complaints and investigates allegations of violations of the laws and regulations governing CORI.", [], (.fact "A statutorily-created board within DCJIS that reviews complaints and investigates allegations of violations of the laws and regulations governing CORI."), .nonoperative, 290343⟩,
  -- Department of Criminal Justice Information Services (DCJIS).
  ⟨.statement, "", .yes, .no, "Department of Criminal Justice Information Services (DCJIS).", [], (.fact "Department of Criminal Justice Information Services (DCJIS)."), .nonoperative, 290344⟩,
  -- The Commonwealth agency statutorily designated:
  ⟨.statement, "", .yes, .no, "The Commonwealth agency statutorily designated:", [], (.fact "The Commonwealth agency statutorily designated:"), .nonoperative, 290345⟩,
  -- (a) to provide for, manage, and exercise control over the installation, operation, and maintenance of a public safety information system and network including, but not limited to, a criminal justice information system;
  ⟨.statement, "", .yes, .no, "(a) to provide for, manage, and exercise control over the installation, operation, and maintenance of a public safety information system and network including, but not limited to, a criminal justice information system;", [], (.fact "(a) to provide for, manage, and exercise control over the installation, operation, and maintenance of a public safety information system and network including, but not limited to, a criminal justice information system;"), .nonoperative, 290346⟩,
  -- (b) to ensure the prompt collection, exchange, dissemination, and distribution of such public safety information as may be necessary for the efficient administration and operation of criminal justice agencies;
  ⟨.permission, "to ensure the prompt collection, exchange, dissemination, and distribution of such public safety information as", .yes, .no, "be necessary for the efficient administration and operation of criminal justice agencies", [], (.fact "be necessary for the efficient administration and operation of criminal justice agencies"), .review, 290347⟩,
  -- (c) to connect such systems directly or indirectly with similar systems in this or other states;
  ⟨.statement, "", .yes, .no, "(c) to connect such systems directly or indirectly with similar systems in this or other states;", [], (.fact "(c) to connect such systems directly or indirectly with similar systems in this or other states;"), .nonoperative, 290348⟩,
  -- (d) to manage data processing to support data collection, information sharing, and interoperability for the Commonwealth’s criminal justice agencies;
  ⟨.statement, "", .yes, .no, "(d) to manage data processing to support data collection, information sharing, and interoperability for the Commonwealth’s criminal justice agencies;", [], (.fact "(d) to manage data processing to support data collection, information sharing, and interoperability for the Commonwealth’s criminal justice agencies;"), .nonoperative, 290349⟩,
  -- (e) to oversee the authorized provision of CORI to criminal justice agencies and other individuals or entities authorized by law to receive it;
  ⟨.statement, "", .yes, .no, "(e) to oversee the authorized provision of CORI to criminal justice agencies and other individuals or entities authorized by law to receive it;", [], (.fact "(e) to oversee the authorized provision of CORI to criminal justice agencies and other individuals or entities authorized by law to receive it;"), .nonoperative, 290350⟩,
  -- (f) to supervise all personnel associated with the public safety information system;
  ⟨.statement, "", .yes, .no, "(f) to supervise all personnel associated with the public safety information system;", [], (.fact "(f) to supervise all personnel associated with the public safety information system;"), .nonoperative, 290351⟩
]
def art16142p1 : Array Rule := #[
  -- (g) to provide support to the Criminal Record Review Board (CRRB);
  ⟨.statement, "", .yes, .no, "(g) to provide support to the Criminal Record Review Board (CRRB);", [], (.fact "(g) to provide support to the Criminal Record Review Board (CRRB);"), .nonoperative, 290352⟩,
  -- (h) to operate the Firearms Records Bureau (FRB);
  ⟨.statement, "", .yes, .no, "(h) to operate the Firearms Records Bureau (FRB);", [], (.fact "(h) to operate the Firearms Records Bureau (FRB);"), .nonoperative, 290353⟩,
  -- and (i) to operate and support the Victim Notification Registry (VNR).
  ⟨.statement, "", .yes, .no, "and (i) to operate and support the Victim Notification Registry (VNR).", [], (.fact "and (i) to operate and support the Victim Notification Registry (VNR)."), .nonoperative, 290354⟩,
  -- Disabled Person. As defined in M.G.L. c. 6, § 172C, a disabled person is an individual with an intellectual or developmental disability, as defined by M.G.L. c. 123B, § 1, or who is otherwise mentally or physically disabled and, as a result of such mental or physical disability, is wholly or partially dependent on others to meet daily living needs.
  ⟨.definition, "Disabled Person", .yes, .no, "M.G.L. c. 6, § 172C, a disabled person is an individual with an intellectual or developmental disability, as defined by M.G.L. c. 123B, § 1, or who is otherwise mentally or physically disabled and, as a result of such mental or physical disability, is wholly or partially dependent on others to meet daily living needs", [], (.fact "M.G.L. c. 6, § 172C, a disabled person is an individual with an intellectual or developmental disability, as defined by M.G.L. c. 123B, § 1, or who is otherwise mentally or physically disabled and, as a result of such mental or physical disability, is wholly or partially dependent on others to meet daily living needs"), .review, 290355⟩,
  -- Elderly Person. As defined in M.G.L. c. 6, § 172C, an elderly person is an individual who is 60 years of age or older.
  ⟨.definition, "Elderly Person", .yes, .no, "M.G.L. c. 6, § 172C, an elderly person is an individual who is 60 years of age or older", [], (.fact "M.G.L. c. 6, § 172C, an elderly person is an individual who is 60 years of age or older"), .review, 290356⟩,
  -- Employment Applicant. An individual who has applied for a job or position and who otherwise meets the requirements for the job or position for which he or she is being screened for criminal history by an employer or volunteer organization.
  ⟨.definition, "Employment Applicant", .yes, .no, "An individual who has applied for a job or position and who otherwise meets the requirements for the job or position for which he or she is being screened for criminal history by an employer or volunteer organization", [], (.fact "An individual who has applied for a job or position and who otherwise meets the requirements for the job or position for which he or she is being screened for criminal history by an employer or volunteer organization"), .review, 290357⟩,
  -- An employment applicant, as referenced in 803 CMR 2.02, shall also include applicants for positions as volunteers, subcontractors, contractors, or vendors, as well as individuals applying for a special state, municipal, or county employee position as those terms are defined in M.G.L. c. 268A, § 1.
  ⟨.duty, "An employment applicant, as referenced in 803 CMR 2.02", .yes, .no, "also include applicants for positions as volunteers, subcontractors, contractors, or vendors, as well as individuals applying for a special state, municipal, or county employee position as those terms are defined in M.G.L. c. 268A, § 1", [], (.fact "also include applicants for positions as volunteers, subcontractors, contractors, or vendors, as well as individuals applying for a special state, municipal, or county employee position as those terms are defined in M.G.L. c. 268A, § 1"), .review, 290358⟩,
  -- Employee. Individuals currently employed by the requestor.
  ⟨.statement, "", .yes, .no, "Employee. Individuals currently employed by the requestor.", [], (.fact "Employee. Individuals currently employed by the requestor."), .nonoperative, 290359⟩,
  -- As referenced in 803 CMR 2.02, employee also includes volunteers, subcontractors, contractors, vendors, and special state, municipal, or county employees as those terms are defined in M.G.L. c. 268A, § 1.
  ⟨.inclusion, "As referenced in 803 CMR 2.02, employee also", .yes, .no, "volunteers, subcontractors, contractors, vendors, and special state, municipal, or county employees as those terms are defined in M.G.L. c. 268A, § 1", [], (.fact "volunteers, subcontractors, contractors, vendors, and special state, municipal, or county employees as those terms are defined in M.G.L. c. 268A, § 1"), .review, 290360⟩,
  -- Evaluative Information. Records, data, or reports regarding individuals charged with a crime and compiled by criminal justice agencies which appraise mental condition, physical condition, extent of social adjustment, rehabilitative progress, and the like, and which are primarily used in connection with bail, pre-trial or post-trial release proceedings, sentencing, correctional and rehabilitative planning, probation, or parole.
  ⟨.statement, "", .yes, .no, "Evaluative Information. Records, data, or reports regarding individuals charged with a crime and compiled by criminal justice agencies which appraise mental condition, physical condition, extent of social adjustment, rehabilitative progress, and the like, and which are primarily used in connection with bail, pre-trial or post-trial release proceedings, sentencing, correctional and rehabilitative planning, probation, or parole.", [], (.fact "Evaluative Information. Records, data, or reports regarding individuals charged with a crime and compiled by criminal justice agencies which appraise mental condition, physical condition, extent of social adjustment, rehabilitative progress, and the like, and which are primarily used in connection with bail, pre-trial or post-trial release proceedings, sentencing, correctional and rehabilitative planning, probation, or parole."), .nonoperative, 290361⟩,
  -- Housing Applicant. An individual who applies to rent or lease housing for a period of 30 days or longer, including market rate and subsidized housing.
  ⟨.scope, "Housing Applicant. An individual", (.fact "who"), .no, "rent or lease housing for a period of 30 days or longer, including market rate and subsidized housing", [], (.fact "rent or lease housing for a period of 30 days or longer, including market rate and subsidized housing"), .review, 290362⟩,
  -- Housing applicant shall not include individuals seeking admission to any type of program, and further, the term specifically excludes applicants to: substance abuse programs;
  ⟨.ban, "Housing applicant", .yes, .no, "include individuals seeking admission to any type of program, and further, the term specifically excludes applicants to: substance abuse programs", [], (.fact "include individuals seeking admission to any type of program, and further, the term specifically excludes applicants to: substance abuse programs"), .review, 290363⟩,
  -- shelters; nursing homes; or assisted living facilities. iCORI.
  ⟨.statement, "", .yes, .no, "shelters; nursing homes; or assisted living facilities. iCORI.", [], (.fact "shelters; nursing homes; or assisted living facilities. iCORI."), .nonoperative, 290364⟩,
  -- The internet-based system used in the Commonwealth to access CORI and to obtain self-audits. iCORI Agency Agreement.
  ⟨.statement, "", .yes, .no, "The internet-based system used in the Commonwealth to access CORI and to obtain self-audits. iCORI Agency Agreement.", [], (.fact "The internet-based system used in the Commonwealth to access CORI and to obtain self-audits. iCORI Agency Agreement."), .nonoperative, 290365⟩,
  -- An agreement signed by an individual with signatory authority for an iCORI requestor whereby the requestor agrees to comply with the CORI laws, regulations, policies, and procedures associated with CORI access and dissemination.
  ⟨.procedure, "An agreement signed by an individual with signatory authority for an iCORI requestor whereby the requestor", .yes, .no, "comply with the CORI laws, regulations, policies, and procedures associated with CORI access and dissemination", [], (.fact "comply with the CORI laws, regulations, policies, and procedures associated with CORI access and dissemination"), .review, 290366⟩,
  -- Individual. A natural person. Intelligence Information.
  ⟨.definition, "Individual", .yes, .no, "A natural person. Intelligence Information", [], (.fact "A natural person. Intelligence Information"), .review, 290367⟩,
  -- Records and data compiled by a criminal justice agency for the purpose of criminal investigation, including reports of informants, investigators, or other persons, and information obtained from any type of surveillance associated with an identifiable individual.
  ⟨.statement, "", .yes, .no, "Records and data compiled by a criminal justice agency for the purpose of criminal investigation, including reports of informants, investigators, or other persons, and information obtained from any type of surveillance associated with an identifiable individual.", [], (.fact "Records and data compiled by a criminal justice agency for the purpose of criminal investigation, including reports of informants, investigators, or other persons, and information obtained from any type of surveillance associated with an identifiable individual."), .nonoperative, 290368⟩,
  -- Intelligence information shall also include records and data compiled by a criminal justice agency for the purpose of investigating a substantial threat of harm to an individual, or to the order or security of a correctional facility.
  ⟨.duty, "Intelligence information", .yes, .no, "also include records and data compiled by a criminal justice agency for the purpose of investigating a substantial threat of harm to an individual, or to the order or security of a correctional facility", [], (.fact "also include records and data compiled by a criminal justice agency for the purpose of investigating a substantial threat of harm to an individual, or to the order or security of a correctional facility"), .review, 290369⟩,
  -- Legally Designated Representative.
  ⟨.statement, "", .yes, .no, "Legally Designated Representative.", [], (.fact "Legally Designated Representative."), .nonoperative, 290370⟩,
  -- Any person authorized to submit and receive CORI on behalf of a requestor.
  ⟨.statement, "", .yes, .no, "Any person authorized to submit and receive CORI on behalf of a requestor.", [], (.fact "Any person authorized to submit and receive CORI on behalf of a requestor."), .nonoperative, 290371⟩,
  -- Legally Designated Representative shall be synonymous with legally authorized designee.
  ⟨.duty, "Legally Designated Representative", .yes, .no, "be synonymous with legally authorized designee", [], (.fact "be synonymous with legally authorized designee"), .review, 290372⟩,
  -- Licensing Applicant. An otherwise qualified individual who has applied for a license and is being screened for criminal history by a governmental licensing agency.
  ⟨.definition, "Licensing Applicant", .yes, .no, "An otherwise qualified individual who has applied for a license and is being screened for criminal history by a governmental licensing agency", [], (.fact "An otherwise qualified individual who has applied for a license and is being screened for criminal history by a governmental licensing agency"), .review, 290373⟩,
  -- License and licensing, as used in 803 CMR 2.00, refer to licenses, permits, certificates, or authorizations issued by government agencies.
  ⟨.statement, "", .yes, .no, "License and licensing, as used in 803 CMR 2.00, refer to licenses, permits, certificates, or authorizations issued by government agencies.", [], (.fact "License and licensing, as used in 803 CMR 2.00, refer to licenses, permits, certificates, or authorizations issued by government agencies."), .nonoperative, 290374⟩,
  -- Licensing applicant, as used in 803 CMR 2.00, includes initial and renewal applicants, as well as current license holders.
  ⟨.inclusion, "Licensing applicant, as used in 803 CMR 2.00", .yes, .no, "initial and renewal applicants, as well as current license holders", [], (.fact "initial and renewal applicants, as well as current license holders"), .review, 290375⟩
]
def art16142p2 : Array Rule := #[
  -- Open Access to CORI. The level of CORI access available to any member of the general public upon production of a subject’s correct name and date of birth.
  ⟨.definition, "Open Access to CORI", (.fact "upon production of a subject’s correct name and date of birth"), .no, "The level of CORI access available to any member of the general public", [], (.fact "The level of CORI access available to any member of the general public"), .review, 290376⟩,
  -- Person. A natural person, corporation, association, partnership, or other legal entity.
  ⟨.definition, "Person", .yes, .no, "A natural person, corporation, association, partnership, or other legal entity", [], (.fact "A natural person, corporation, association, partnership, or other legal entity"), .review, 290377⟩,
  -- Requestor. A person submitting a request for CORI or criminal history information.
  ⟨.definition, "Requestor", .yes, .no, "A person submitting a request for CORI or criminal history information", [], (.fact "A person submitting a request for CORI or criminal history information"), .review, 290378⟩,
  -- As used in 803 CMR 2.00, requestor excludes a person making such requests through a law enforcement or criminal justice agency.
  ⟨.statement, "", .yes, .no, "As used in 803 CMR 2.00, requestor excludes a person making such requests through a law enforcement or criminal justice agency.", [], (.fact "As used in 803 CMR 2.00, requestor excludes a person making such requests through a law enforcement or criminal justice agency."), .nonoperative, 290379⟩,
  -- Required Access to CORI. The level of CORI access available to requestors who are authorized or required by statute, regulation, or accreditation requirement to obtain CORI.
  ⟨.definition, "Required Access to CORI", .yes, .no, "The level of CORI access available to requestors who are authorized or required by statute, regulation, or accreditation requirement to obtain CORI", [], (.fact "The level of CORI access available to requestors who are authorized or required by statute, regulation, or accreditation requirement to obtain CORI"), .review, 290380⟩,
  -- Self-audit. A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies.
  ⟨.definition, "Self-audit", .yes, .no, "A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies", [], (.fact "A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies"), .review, 290381⟩,
  -- A self-audit may only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf.
  ⟨.permission, "A self-audit", .yes, .no, "only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf", [], (.fact "only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf"), .review, 290382⟩,
  -- Standard Access to CORI. The level of CORI access available to any requestor, or any requestor’s legally designated representative, to evaluate: current and prospective employees, including full-time, part-time, contract, or internship employees or volunteers;
  ⟨.definition, "Standard Access to CORI", .yes, .no, "The level of CORI access available to any requestor, or any requestor’s legally designated representative, to evaluate: current and prospective employees, including full-time, part-time, contract, or internship employees or volunteers", [], (.fact "The level of CORI access available to any requestor, or any requestor’s legally designated representative, to evaluate: current and prospective employees, including full-time, part-time, contract, or internship employees or volunteers"), .review, 290383⟩,
  -- applicants for rental or lease of housing;
  ⟨.statement, "", .yes, .no, "applicants for rental or lease of housing;", [], (.fact "applicants for rental or lease of housing;"), .nonoperative, 290384⟩,
  -- volunteers for services; and licensing applicants for a professional or occupational license issued by a state or municipal entity.
  ⟨.statement, "", .yes, .no, "volunteers for services; and licensing applicants for a professional or occupational license issued by a state or municipal entity.", [], (.fact "volunteers for services; and licensing applicants for a professional or occupational license issued by a state or municipal entity."), .nonoperative, 290385⟩,
  -- Subject. An individual for whom a request for CORI is submitted to DCJIS.
  ⟨.definition, "Subject", .yes, .no, "An individual for whom a request for CORI is submitted to DCJIS", [], (.fact "An individual for whom a request for CORI is submitted to DCJIS"), .review, 290386⟩
]
def art16142 : Article := ⟨16142,"803 CMR 2.02",(art16142p0 ++ (art16142p1 ++ art16142p2))⟩

-- 803 CMR 2.03 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16143p0 : Array Rule := #[
  -- (1) CORI is defined in M.G.L. c. 6, § 167 and shall include any records or data in any communicable form which meet all the following criteria such that they:
  ⟨.inclusion, "CORI is defined in M.G.L. c. 6, § 167 and", .yes, .no, "any records or data in any communicable form which meet all the following criteria such that they", [], (.fact "any records or data in any communicable form which meet all the following criteria such that they"), .review, 290387⟩,
  -- (a) are compiled by a Massachusetts criminal justice agency;
  ⟨.statement, "", .yes, .no, "(a) are compiled by a Massachusetts criminal justice agency;", [], (.fact "(a) are compiled by a Massachusetts criminal justice agency;"), .nonoperative, 290388⟩,
  -- (b) concern an identifiable individual;
  ⟨.statement, "", .yes, .no, "(b) concern an identifiable individual;", [], (.fact "(b) concern an identifiable individual;"), .nonoperative, 290389⟩,
  -- (c) relate to the nature or disposition of any one of the following: 1. a criminal charge;
  ⟨.statement, "", .yes, .no, "(c) relate to the nature or disposition of any one of the following: 1. a criminal charge;", [], (.fact "(c) relate to the nature or disposition of any one of the following: 1. a criminal charge;"), .nonoperative, 290390⟩,
  -- 2. an arrest; 3. a pre-trial proceeding;
  ⟨.statement, "", .yes, .no, "2. an arrest; 3. a pre-trial proceeding;", [], (.fact "2. an arrest; 3. a pre-trial proceeding;"), .nonoperative, 290391⟩,
  -- 4. any other judicial proceeding; 5. a previous hearing conducted pursuant to M.G.L. c. 276, § 58A where the defendant was detained prior to trial or released with conditions under M.G.L. c. 276, § 58A(2);
  ⟨.statement, "", .yes, .no, "4. any other judicial proceeding; 5. a previous hearing conducted pursuant to M.G.L. c. 276, § 58A where the defendant was detained prior to trial or released with conditions under M.G.L. c. 276, § 58A(2);", [], (.fact "4. any other judicial proceeding; 5. a previous hearing conducted pursuant to M.G.L. c. 276, § 58A where the defendant was detained prior to trial or released with conditions under M.G.L. c. 276, § 58A(2);"), .nonoperative, 290392⟩,
  -- 6. sentencing; 7. incarceration; 8. rehabilitation;
  ⟨.statement, "", .yes, .no, "6. sentencing; 7. incarceration; 8. rehabilitation;", [], (.fact "6. sentencing; 7. incarceration; 8. rehabilitation;"), .nonoperative, 290393⟩,
  -- or 9. release. (d) are recorded in a criminal proceeding that was not: 1. dismissed before arraignment;
  ⟨.statement, "", .yes, .no, "or 9. release. (d) are recorded in a criminal proceeding that was not: 1. dismissed before arraignment;", [], (.fact "or 9. release. (d) are recorded in a criminal proceeding that was not: 1. dismissed before arraignment;"), .nonoperative, 290394⟩,
  -- or 2. subject to the filing of a nolle prosequi before arraignment;
  ⟨.statement, "", .yes, .no, "or 2. subject to the filing of a nolle prosequi before arraignment;", [], (.fact "or 2. subject to the filing of a nolle prosequi before arraignment;"), .nonoperative, 290395⟩,
  -- (e) concern an individual, who: 1. has reached 18 years of age or older;
  ⟨.statement, "", .yes, .no, "(e) concern an individual, who: 1. has reached 18 years of age or older;", [], (.fact "(e) concern an individual, who: 1. has reached 18 years of age or older;"), .nonoperative, 290396⟩,
  -- 2. prior to September 18, 2013, had reached 17 years of age or older;
  ⟨.statement, "", .yes, .no, "2. prior to September 18, 2013, had reached 17 years of age or older;", [], (.fact "2. prior to September 18, 2013, had reached 17 years of age or older;"), .nonoperative, 290397⟩,
  -- or 3. was younger than 18 years old, but was adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department.
  ⟨.statement, "", .yes, .no, "or 3. was younger than 18 years old, but was adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department.", [], (.fact "or 3. was younger than 18 years old, but was adjudicated as an adult in superior court or adjudicated as an adult after transfer of a case from a juvenile session to another trial court department."), .nonoperative, 290398⟩,
  -- (f) concern offenses that are punishable by incarceration.
  ⟨.statement, "", .yes, .no, "(f) concern offenses that are punishable by incarceration.", [], (.fact "(f) concern offenses that are punishable by incarceration."), .nonoperative, 290399⟩,
  -- (2) CORI shall not include: (a) information recorded in a criminal proceeding that was dismissed before arraignment;
  ⟨.ban, "CORI", .yes, .no, "include: (a) information recorded in a criminal proceeding that was dismissed before arraignment", [], (.fact "include: (a) information recorded in a criminal proceeding that was dismissed before arraignment"), .review, 290400⟩,
  -- (b) information recorded in a criminal proceeding in which a nolle prosequi was filed before arraignment;
  ⟨.statement, "", .yes, .no, "(b) information recorded in a criminal proceeding in which a nolle prosequi was filed before arraignment;", [], (.fact "(b) information recorded in a criminal proceeding in which a nolle prosequi was filed before arraignment;"), .nonoperative, 290401⟩,
  -- (c) information concerning criminal offenses or acts of delinquency committed by any individual younger than 18 years old on or after September 18, 2013 or 17 years of age prior to September 18, 2013, unless the individual was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "(c) information concerning criminal offenses or acts of delinquency committed by any individual younger than 18 years old on or after September 18, 2013 or 17 years of age prior to September 18, 2013, unless the individual was adjudicated as an adult;", [], (.fact "(c) information concerning criminal offenses or acts of delinquency committed by any individual younger than 18 years old on or after September 18, 2013 or 17 years of age prior to September 18, 2013, unless the individual was adjudicated as an adult;"), .nonoperative, 290402⟩,
  -- (d) photographs, fingerprints, or other identifying data of an individual used for investigative purposes, except where it meets the definition of CORI in 803 CMR 2.03;
  ⟨.statement, "", .yes, .no, "(d) photographs, fingerprints, or other identifying data of an individual used for investigative purposes, except where it meets the definition of CORI in 803 CMR 2.03;", [], (.fact "(d) photographs, fingerprints, or other identifying data of an individual used for investigative purposes, except where it meets the definition of CORI in 803 CMR 2.03;"), .nonoperative, 290403⟩,
  -- (e) evaluative information; (f) statistical and analytical reports and files in which individuals are not directly or indirectly identifiable;
  ⟨.statement, "", .yes, .no, "(e) evaluative information; (f) statistical and analytical reports and files in which individuals are not directly or indirectly identifiable;", [], (.fact "(e) evaluative information; (f) statistical and analytical reports and files in which individuals are not directly or indirectly identifiable;"), .nonoperative, 290404⟩,
  -- (g) intelligence information; (h) information regarding any offenses which are not punishable by incarceration;
  ⟨.statement, "", .yes, .no, "(g) intelligence information; (h) information regarding any offenses which are not punishable by incarceration;", [], (.fact "(g) intelligence information; (h) information regarding any offenses which are not punishable by incarceration;"), .nonoperative, 290405⟩,
  -- (i) booking photographs; (j) daily police logs, arrest registers, or other similar records compiled chronologically;
  ⟨.statement, "", .yes, .no, "(i) booking photographs; (j) daily police logs, arrest registers, or other similar records compiled chronologically;", [], (.fact "(i) booking photographs; (j) daily police logs, arrest registers, or other similar records compiled chronologically;"), .nonoperative, 290406⟩,
  -- (k) chronologically maintained court records of published judicial proceedings;
  ⟨.statement, "", .yes, .no, "(k) chronologically maintained court records of published judicial proceedings;", [], (.fact "(k) chronologically maintained court records of published judicial proceedings;"), .nonoperative, 290407⟩,
  -- (l) decisions of the Parole Board;
  ⟨.statement, "", .yes, .no, "(l) decisions of the Parole Board;", [], (.fact "(l) decisions of the Parole Board;"), .nonoperative, 290408⟩,
  -- (m) published records of public court or administrative proceedings;
  ⟨.statement, "", .yes, .no, "(m) published records of public court or administrative proceedings;", [], (.fact "(m) published records of public court or administrative proceedings;"), .nonoperative, 290409⟩,
  -- (n) published records of public judicial, administrative, or legislative proceedings;
  ⟨.statement, "", .yes, .no, "(n) published records of public judicial, administrative, or legislative proceedings;", [], (.fact "(n) published records of public judicial, administrative, or legislative proceedings;"), .nonoperative, 290410⟩
]
def art16143p1 : Array Rule := #[
  -- (o) federal criminal record information;
  ⟨.statement, "", .yes, .no, "(o) federal criminal record information;", [], (.fact "(o) federal criminal record information;"), .nonoperative, 290411⟩,
  -- or (p) anything otherwise excluded by law.
  ⟨.statement, "", .yes, .no, "or (p) anything otherwise excluded by law.", [], (.fact "or (p) anything otherwise excluded by law."), .nonoperative, 290412⟩,
  -- (3) Any information in a police incident report that meets the definition of CORI in 803 CMR 2.03(1) is CORI.
  ⟨.statement, "", .yes, .no, "(3) Any information in a police incident report that meets the definition of CORI in 803 CMR 2.03(1) is CORI.", [], (.fact "(3) Any information in a police incident report that meets the definition of CORI in 803 CMR 2.03(1) is CORI."), .nonoperative, 290413⟩,
  -- (4) Booking photographs by themselves are not CORI, but any information on a booking sheet will be CORI where it meets the definition of CORI in 803 CMR 2.03(1).
  ⟨.procedure, "Booking photographs by themselves are not CORI, but any information on a booking sheet", (.fact "where it meets the definition of CORI in 803 CMR 2.03(1)"), .no, "be CORI", [], (.fact "be CORI"), .review, 290414⟩,
  -- (5) Regardless of whether an individual is identified by name, an individual may be identifiable for purposes of 803 CMR 2.03(1)(b) if the person is identifiable in some other manner.
  ⟨.permission, "Regardless of whether an individual is identified by name, an individual", (.fact "if the person is identifiable in some other manner"), .no, "be identifiable for purposes of 803 CMR 2.03(1)(b)", [], (.fact "be identifiable for purposes of 803 CMR 2.03(1)(b)"), .review, 290415⟩,
  -- (6) Fingerprints concern an identifiable individual for purposes of 803 CMR 2.03(1)(b), regardless of whether the individual is identified by name or in any other manner;
  ⟨.statement, "", .yes, .no, "(6) Fingerprints concern an identifiable individual for purposes of 803 CMR 2.03(1)(b), regardless of whether the individual is identified by name or in any other manner;", [], (.fact "(6) Fingerprints concern an identifiable individual for purposes of 803 CMR 2.03(1)(b), regardless of whether the individual is identified by name or in any other manner;"), .nonoperative, 290416⟩,
  -- therefore, fingerprints are CORI where they otherwise meet all the criteria in 803 CMR 2.03(1).
  ⟨.statement, "", .yes, .no, "therefore, fingerprints are CORI where they otherwise meet all the criteria in 803 CMR 2.03(1).", [], (.fact "therefore, fingerprints are CORI where they otherwise meet all the criteria in 803 CMR 2.03(1)."), .nonoperative, 290417⟩
]
def art16143 : Article := ⟨16143,"803 CMR 2.03",(art16143p0 ++ art16143p1)⟩

-- 803 CMR 2.04 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16144p0 : Array Rule := #[
  -- (1) To access the iCORI system, a requestor shall first register for an iCORI account as outlined in 803 CMR 2.04(2) through (10).
  ⟨.duty, "To access the iCORI system, a requestor", .yes, .no, "first register for an iCORI account as outlined in 803 CMR 2.04(2) through (10)", [], (.fact "first register for an iCORI account as outlined in 803 CMR 2.04(2) through (10)"), .review, 290418⟩,
  -- (2) A member of the general public may register for an iCORI account to request his or her own CORI, to request Open Access to CORI, or to request a self-audit.
  ⟨.permission, "A member of the general public", .yes, .no, "register for an iCORI account to request his or her own CORI, to request Open Access to CORI, or to request a self-audit", [], (.fact "register for an iCORI account to request his or her own CORI, to request Open Access to CORI, or to request a self-audit"), .review, 290419⟩,
  -- (3) An employer or volunteer organization may register for an iCORI account to screen current employees or employment applicants.
  ⟨.permission, "An employer or volunteer organization", .yes, .no, "register for an iCORI account to screen current employees or employment applicants", [], (.fact "register for an iCORI account to screen current employees or employment applicants"), .review, 290420⟩,
  -- (4) A governmental licensing agency may register for an iCORI account to screen current license holders or licensing applicants.
  ⟨.permission, "A governmental licensing agency", .yes, .no, "register for an iCORI account to screen current license holders or licensing applicants", [], (.fact "register for an iCORI account to screen current license holders or licensing applicants"), .review, 290421⟩,
  -- (5) A CRA may register for an iCORI account to access CORI for a client who would meet the requirements of registration for an iCORI account.
  ⟨.permission, "A CRA", .yes, .no, "register for an iCORI account to access CORI for a client who would meet the requirements of registration for an iCORI account", [], (.fact "register for an iCORI account to access CORI for a client who would meet the requirements of registration for an iCORI account"), .draft, 290422⟩,
  -- Regulations applicable to CRA registration can be found in 803 CMR 11.00: Consumer Reporting Agency (CRA).
  ⟨.scope, "Regulations", .yes, .no, "CRA registration can be found in 803 CMR 11.00: Consumer Reporting Agency (CRA)", [], (.fact "CRA registration can be found in 803 CMR 11.00: Consumer Reporting Agency (CRA)"), .review, 290423⟩,
  -- (6) A landlord, property management company, real estate agent, or public housing authority may register for an iCORI account to access CORI to evaluate housing applicants.
  ⟨.permission, "A landlord, property management company, real estate agent, or public housing authority", .yes, .no, "register for an iCORI account to access CORI to evaluate housing applicants", [], (.fact "register for an iCORI account to access CORI to evaluate housing applicants"), .draft, 290424⟩,
  -- Regulations applicable to landlord, property management company, real estate agency, and public housing authority registration can be found in 803 CMR 5.00: Criminal Offender Record Information
  ⟨.scope, "Regulations", .yes, .no, "landlord, property management company, real estate agency, and public housing authority registration can be found in 803 CMR 5.00: Criminal Offender Record Information", [], (.fact "landlord, property management company, real estate agency, and public housing authority registration can be found in 803 CMR 5.00: Criminal Offender Record Information"), .review, 290425⟩,
  -- (CORI) - Housing. (7) To complete the registration process, users shall agree to all iCORI terms and conditions.
  ⟨.duty, "- Housing. (7) To complete the registration process, users", .yes, .no, "agree to all iCORI terms and conditions", [], (.fact "agree to all iCORI terms and conditions"), .review, 290426⟩,
  -- In addition, users shall also complete CORI training.
  ⟨.duty, "In addition, users", .yes, .no, "also complete CORI training", [], (.fact "also complete CORI training"), .draft, 290427⟩,
  -- DCJIS’s website contains the following training documents: training for individuals, training for organizations, and training for consumer reporting agencies.
  ⟨.statement, "", .yes, .no, "DCJIS’s website contains the following training documents: training for individuals, training for organizations, and training for consumer reporting agencies.", [], (.fact "DCJIS’s website contains the following training documents: training for individuals, training for organizations, and training for consumer reporting agencies."), .nonoperative, 290428⟩,
  -- To complete CORI training, each user must review the appropriate training document.
  ⟨.duty, "To complete CORI training, each user", .yes, .no, "review the appropriate training document", [], (.fact "review the appropriate training document"), .draft, 290429⟩,
  -- (8) Upon registration, requestors are required to complete the iCORI Agency Agreement, which shall be signed by an individual with signatory authority for the requestor.
  ⟨.duty, "requestors", (.fact "Upon registration"), .no, "complete the iCORI Agency Agreement, which shall be signed by an individual with signatory authority for the requestor", [], (.fact "complete the iCORI Agency Agreement, which shall be signed by an individual with signatory authority for the requestor"), .review, 290430⟩,
  -- The terms of the iCORI Agency Agreement shall include, but not be limited to, the following:
  ⟨.inclusion, "The terms of the iCORI Agency Agreement", .yes, .no, "but not be limited to, the following", [], (.fact "but not be limited to, the following"), .review, 290431⟩,
  -- (a) Requestor agrees to comply with the CORI laws and regulations;
  ⟨.procedure, "Requestor", .yes, .no, "comply with the CORI laws and regulations", [], (.fact "comply with the CORI laws and regulations"), .review, 290432⟩,
  -- (b) Requestor shall maintain an up-to-date “need to know” list and provide all staff that request, review, or receive CORI with the iCORI training materials available on the DCJIS website at https://www.mass.gov/orgs/department-of-criminal-justice-information-services;
  ⟨.duty, "Requestor", .yes, .no, "maintain an up-to-date “need to know” list and provide all staff that request, review, or receive CORI with the iCORI training materials available on the DCJIS website at https://www.mass.gov/orgs/department-of-criminal-justice-information-services", [], (.fact "maintain an up-to-date “need to know” list and provide all staff that request, review, or receive CORI with the iCORI training materials available on the DCJIS website at https://www.mass.gov/orgs/department-of-criminal-justice-information-services"), .review, 290433⟩,
  -- (c) Requestor agrees to report any violation of the CORI laws or regulations associated with the iCORI account to DCJIS within 72 hours of learning of said breach or violation;
  ⟨.procedure, "Requestor", .yes, .no, "report any violation of the CORI laws or regulations associated with the iCORI account to DCJIS within 72 hours of learning of said breach or violation", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.fact "report any violation of the CORI laws or regulations associated with the iCORI account to DCJIS within 72 hours of learning of said breach or violation"), .review, 290434⟩,
  -- (d) Requestor shall only request the level of CORI access authorized by statute or approved by DCJIS;
  ⟨.duty, "Requestor", .yes, .no, "only request the level of CORI access authorized by statute or approved by DCJIS", [], (.fact "only request the level of CORI access authorized by statute or approved by DCJIS"), .review, 290435⟩,
  -- and (e) Requestor shall be liable for any violations of the CORI law or regulations, and individual users of the requestor’s account may also be liable for any such violations.
  ⟨.construction, "and (e) Requestor", .yes, .no, "be liable for any violations of the CORI law or regulations, and individual users of the requestor’s account may also be liable for any such violations", [], (.fact "be liable for any violations of the CORI law or regulations, and individual users of the requestor’s account may also be liable for any such violations"), .review, 290436⟩,
  -- (9) All iCORI registrations shall expire after two calendar years.
  ⟨.duty, "All iCORI registrations", .yes, .no, "expire after two calendar years", [], (.fact "expire after two calendar years"), .draft, 290437⟩,
  -- Registrations shall be renewed prior to the registration expiration date in order for the registrant to continue to have iCORI access.
  ⟨.duty, "Registrations", .yes, .no, "be renewed prior to the registration expiration date in order for the registrant to continue to have iCORI access", [], (.fact "be renewed prior to the registration expiration date in order for the registrant to continue to have iCORI access"), .review, 290438⟩,
  -- In order to renew, re-register, and/or ensure continued access (collectively, to “renew access”), the following conditions shall be met:
  ⟨.duty, "In order to renew, re-register, and/or ensure continued access (collectively, to “renew access”), the following conditions", .yes, .no, "be met", [], (.fact "be met"), .review, 290439⟩,
  -- (a) All requestors shall again execute the iCORI Agency Agreement upon renewal of the iCORI registration.
  ⟨.duty, "All requestors", (.fact "upon renewal of the iCORI registration"), .no, "again execute the iCORI Agency Agreement", [], (.fact "again execute the iCORI Agency Agreement"), .draft, 290440⟩,
  -- The iCORI Agency Agreement shall be signed by an individual with signatory authority for the requestor;
  ⟨.duty, "The iCORI Agency Agreement", .yes, .no, "be signed by an individual with signatory authority for the requestor", [], (.fact "be signed by an individual with signatory authority for the requestor"), .review, 290441⟩
]
def art16144p1 : Array Rule := #[
  -- and (b) Requestors seeking to renew access as an entity other than an individual member of the general public shall again complete the iCORI training and agree to all iCORI terms and conditions.
  ⟨.duty, "and (b) Requestors seeking to renew access as an entity", .yes, (.fact "other than an individual member of the general public"), "again complete the iCORI training and agree to all iCORI terms and conditions", [], (.fact "again complete the iCORI training and agree to all iCORI terms and conditions"), .review, 290442⟩,
  -- (10) DCJIS shall assess a fee for each request for CORI or self-audit according to a fee structure established by the Secretary of Public Safety and Security and shall establish rules for the waiver of a fee or portion thereof for such other persons as it deems appropriate, pursuant to M.G.L. c. 6, § 172A.
  ⟨.duty, "DCJIS", .yes, .no, "assess a fee for each request for CORI or self-audit according to a fee structure established by the Secretary of Public Safety and Security and shall establish rules for the waiver of a fee or portion thereof for such other persons as it deems appropriate, pursuant to M.G.L. c. 6, § 172A", [], (.both (.fact "assess a fee for each request for CORI or self-audit according to a fee structure established by the Secretary of Public Safety and Security") (.fact "establish rules for the waiver of a fee or portion thereof for such other persons as it deems appropriate, pursuant to M.G.L. c. 6, § 172A")), .review, 290443⟩,
  -- No fee shall be assessed for a request made by a victim of a crime or a witness or family member of a homicide victim, all as defined in M.G.L. c. 258B, § 1, or by any local, state, or federal government entity.
  ⟨.ban, "fee", .yes, .no, "be assessed for a request made by a victim of a crime or a witness or family member of a homicide victim, all as defined in M.G.L. c. 258B, § 1, or by any local, state, or federal government entity", [], (.fact "be assessed for a request made by a victim of a crime or a witness or family member of a homicide victim, all as defined in M.G.L. c. 258B, § 1, or by any local, state, or federal government entity"), .review, 290444⟩,
  -- No fee shall be assessed for any veterans organization requesting information relative to employees, volunteers, or veterans for which such organization provides housing.
  ⟨.ban, "fee", .yes, .no, "be assessed for any veterans organization requesting information relative to employees, volunteers, or veterans for which such organization provides housing", [], (.fact "be assessed for any veterans organization requesting information relative to employees, volunteers, or veterans for which such organization provides housing"), .review, 290445⟩
]
def art16144 : Article := ⟨16144,"803 CMR 2.04",(art16144p0 ++ art16144p1)⟩

-- 803 CMR 2.05 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16145p0 : Array Rule := #[
  -- (1) There shall be three different levels of access to CORI.
  ⟨.duty, "There", .yes, .no, "be three different levels of access to CORI", [], (.fact "be three different levels of access to CORI"), .review, 290446⟩,
  -- The level of access to which a requestor is entitled shall depend upon the requestor and whether a statute, regulation, or accreditation requirement authorizes or requires the requestor to obtain a certain level of CORI.
  ⟨.duty, "The level of access to", (.both (.fact "upon the requestor and whether a statute, regulation, or accreditation requirement authorizes or requires the requestor to obtain a certain level of CORI") (.fact "which a requestor is entitled")), .no, "depend", [], (.fact "depend"), .review, 290447⟩,
  -- (2) The three levels of CORI access are:
  ⟨.statement, "", .yes, .no, "(2) The three levels of CORI access are:", [], (.fact "(2) The three levels of CORI access are:"), .nonoperative, 290448⟩,
  -- (a) Required Access; (b) Standard Access;
  ⟨.statement, "", .yes, .no, "(a) Required Access; (b) Standard Access;", [], (.fact "(a) Required Access; (b) Standard Access;"), .nonoperative, 290449⟩,
  -- and (c) Open Access. (3) Required Access to CORI is available only to requestors that are authorized or required by statute, regulation, or accreditation requirement to obtain CORI.
  ⟨.statement, "", .yes, .no, "and (c) Open Access. (3) Required Access to CORI is available only to requestors that are authorized or required by statute, regulation, or accreditation requirement to obtain CORI.", [], (.fact "and (c) Open Access. (3) Required Access to CORI is available only to requestors that are authorized or required by statute, regulation, or accreditation requirement to obtain CORI."), .nonoperative, 290450⟩,
  -- (a) The level of Required Access granted to a requestor is determined with reference to the language of the statutory, regulatory, or accreditation requirement that mandates obtaining CORI.
  ⟨.statement, "", .yes, .no, "(a) The level of Required Access granted to a requestor is determined with reference to the language of the statutory, regulatory, or accreditation requirement that mandates obtaining CORI.", [], (.fact "(a) The level of Required Access granted to a requestor is determined with reference to the language of the statutory, regulatory, or accreditation requirement that mandates obtaining CORI."), .nonoperative, 290451⟩,
  -- The four levels of Required Access are as follows: 1.
  ⟨.statement, "", .yes, .no, "The four levels of Required Access are as follows: 1.", [], (.fact "The four levels of Required Access are as follows: 1."), .nonoperative, 290452⟩,
  -- Required 1 Access to CORI includes access to: a. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.inclusion, "Required 1 Access to CORI", .yes, .no, "access to: a. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed", [], (.fact "access to: a. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed"), .review, 290453⟩,
  -- b. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "b. all adult misdemeanor convictions and felony convictions;", [], (.fact "b. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290454⟩,
  -- c. offenses for which the subject was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "c. offenses for which the subject was adjudicated as an adult;", [], (.fact "c. offenses for which the subject was adjudicated as an adult;"), .nonoperative, 290455⟩,
  -- and d. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.statement, "", .yes, .no, "and d. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.", [], (.fact "and d. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed."), .nonoperative, 290456⟩,
  -- 2. Required 2 Access to CORI includes access to: a. criminal offenses that did not result in a conviction;
  ⟨.inclusion, "2. Required 2 Access to CORI", .yes, .no, "access to: a. criminal offenses that did not result in a conviction", [], (.fact "access to: a. criminal offenses that did not result in a conviction"), .review, 290457⟩,
  -- b. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.statement, "", .yes, .no, "b. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;", [], (.fact "b. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;"), .nonoperative, 290458⟩,
  -- c. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "c. all adult misdemeanor convictions and felony convictions;", [], (.fact "c. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290459⟩,
  -- d. offenses for which the subject was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "d. offenses for which the subject was adjudicated as an adult;", [], (.fact "d. offenses for which the subject was adjudicated as an adult;"), .nonoperative, 290460⟩,
  -- and e. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.statement, "", .yes, .no, "and e. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.", [], (.fact "and e. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined by M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed."), .nonoperative, 290461⟩,
  -- 3. Required 3 Access to CORI includes access to: a. all juvenile offenses, including pending charges;
  ⟨.inclusion, "3. Required 3 Access to CORI", .yes, .no, "access to: a. all juvenile offenses, including pending charges", [], (.fact "access to: a. all juvenile offenses, including pending charges"), .review, 290462⟩,
  -- b. criminal offenses that did not result in a conviction;
  ⟨.statement, "", .yes, .no, "b. criminal offenses that did not result in a conviction;", [], (.fact "b. criminal offenses that did not result in a conviction;"), .nonoperative, 290463⟩,
  -- c. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.statement, "", .yes, .no, "c. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;", [], (.fact "c. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;"), .nonoperative, 290464⟩,
  -- d. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "d. all adult misdemeanor convictions and felony convictions;", [], (.fact "d. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290465⟩,
  -- e. offenses for which the subject was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "e. offenses for which the subject was adjudicated as an adult;", [], (.fact "e. offenses for which the subject was adjudicated as an adult;"), .nonoperative, 290466⟩,
  -- and f. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed.
  ⟨.definition, "and f. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, (.fact "unless sealed"), "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290467⟩,
  -- 4. Required 4 Access to CORI includes access to: a. criminal offenses that have been sealed;
  ⟨.inclusion, "4. Required 4 Access to CORI", .yes, .no, "access to: a. criminal offenses that have been sealed", [], (.fact "access to: a. criminal offenses that have been sealed"), .review, 290468⟩,
  -- b. all juvenile offenses, including pending charges;
  ⟨.statement, "", .yes, .no, "b. all juvenile offenses, including pending charges;", [], (.fact "b. all juvenile offenses, including pending charges;"), .nonoperative, 290469⟩
]
def art16145p1 : Array Rule := #[
  -- c. criminal offenses that did not result in a conviction;
  ⟨.statement, "", .yes, .no, "c. criminal offenses that did not result in a conviction;", [], (.fact "c. criminal offenses that did not result in a conviction;"), .nonoperative, 290470⟩,
  -- d. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.statement, "", .yes, .no, "d. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;", [], (.fact "d. all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;"), .nonoperative, 290471⟩,
  -- e. all adult misdemeanor convictions and felony convictions;
  ⟨.statement, "", .yes, .no, "e. all adult misdemeanor convictions and felony convictions;", [], (.fact "e. all adult misdemeanor convictions and felony convictions;"), .nonoperative, 290472⟩,
  -- f. offenses for which the subject was adjudicated as an adult;
  ⟨.statement, "", .yes, .no, "f. offenses for which the subject was adjudicated as an adult;", [], (.fact "f. offenses for which the subject was adjudicated as an adult;"), .nonoperative, 290473⟩,
  -- and g. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison.
  ⟨.definition, "and g. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, .no, "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290474⟩,
  -- (4) Standard Access to CORI is available to employers, volunteer organizations, landlords, property management companies, real estate agents, public housing authorities, and governmental licensing agencies to screen employment applicants, employees, licensing applicants, and housing applicants.
  ⟨.statement, "", .yes, .no, "(4) Standard Access to CORI is available to employers, volunteer organizations, landlords, property management companies, real estate agents, public housing authorities, and governmental licensing agencies to screen employment applicants, employees, licensing applicants, and housing applicants.", [], (.fact "(4) Standard Access to CORI is available to employers, volunteer organizations, landlords, property management companies, real estate agents, public housing authorities, and governmental licensing agencies to screen employment applicants, employees, licensing applicants, and housing applicants."), .nonoperative, 290475⟩,
  -- (a) Standard Access to CORI includes access to: 1 all pending criminal charges, including cases continued without a finding of guilt until they are dismissed;
  ⟨.inclusion, "Standard Access to CORI", .yes, .no, "access to: 1 all pending criminal charges, including cases continued without a finding of guilt until they are dismissed", [], (.fact "access to: 1 all pending criminal charges, including cases continued without a finding of guilt until they are dismissed"), .review, 290476⟩,
  -- 2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;", [], (.fact "2. all misdemeanor convictions for five years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290477⟩,
  -- 3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;", [], (.fact "3. all felony convictions or findings of not guilty by reason of insanity for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290478⟩,
  -- and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed, including information relating to such offenses where the subject was adjudicated as an adult .
  ⟨.definition, "and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, (.fact "unless sealed, including information relating to such offenses where the subject was adjudicated as an adult"), "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290479⟩,
  -- (b) Where a Standard Access request will return a conviction pursuant to 803 CMR 2.05(4)(a)2. or (4)(a)3., then the CORI provided to the Standard Access requestor will also include all of the subject’s adult convictions as well as information relating to any offenses for which the subject was adjudicated as an adult.
  ⟨.procedure, "", (.fact "Where a Standard Access request"), .no, "return a conviction pursuant to 803 CMR 2.05(4)(a)2. or (4)(a)3., then the CORI provided to the Standard Access requestor will also include all of the subject’s adult convictions as well as information relating to any offenses for which the subject was adjudicated as an adult", [], (.fact "return a conviction pursuant to 803 CMR 2.05(4)(a)2. or (4)(a)3., then the CORI provided to the Standard Access requestor will also include all of the subject’s adult convictions as well as information relating to any offenses for which the subject was adjudicated as an adult"), .review, 290480⟩,
  -- (5) Open Access to CORI is Available to All Members of the General Public.
  ⟨.statement, "", .yes, .no, "(5) Open Access to CORI is Available to All Members of the General Public.", [], (.fact "(5) Open Access to CORI is Available to All Members of the General Public."), .nonoperative, 290481⟩,
  -- (a) Open Access to CORI includes access to: 1. misdemeanor convictions for one year following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.inclusion, "Open Access to CORI", .yes, .no, "access to: 1. misdemeanor convictions for one year following the date of disposition or date of release from incarceration or custody, whichever is later", [], (.fact "access to: 1. misdemeanor convictions for one year following the date of disposition or date of release from incarceration or custody, whichever is later"), .review, 290482⟩,
  -- 2. felony convictions or findings of not guilty by reason of insanity for offenses punishable by less than five years, for two years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "2. felony convictions or findings of not guilty by reason of insanity for offenses punishable by less than five years, for two years following the date of disposition or date of release from incarceration or custody, whichever is later;", [⟨"less than five years",.lt,5,1,"year"⟩], (.fact "2. felony convictions or findings of not guilty by reason of insanity for offenses punishable by less than five years, for two years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290483⟩,
  -- 3. felony convictions or findings of not guilty by reason of insanity for offenses punishable by five or more years in state prison, for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;
  ⟨.statement, "", .yes, .no, "3. felony convictions or findings of not guilty by reason of insanity for offenses punishable by five or more years in state prison, for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;", [], (.fact "3. felony convictions or findings of not guilty by reason of insanity for offenses punishable by five or more years in state prison, for ten years following the date of disposition or date of release from incarceration or custody, whichever is later;"), .nonoperative, 290484⟩,
  -- and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (as defined in M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison, unless sealed, including information relating to such offenses where the subject was adjudicated as an adult.
  ⟨.definition, "and 4. all convictions for murder, voluntary manslaughter, involuntary manslaughter, and sex offenses (", .yes, (.fact "unless sealed, including information relating to such offenses where the subject was adjudicated as an adult"), "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison", [], (.fact "M.G.L. c. 6, § 178C) punishable by a term of incarceration in state prison"), .review, 290485⟩,
  -- (6) None of the three levels of CORI access shall grant access to information expunged pursuant to court order.
  ⟨.duty, "None of the three levels of CORI access", .yes, .no, "grant access to information expunged pursuant to court order", [], (.fact "grant access to information expunged pursuant to court order"), .review, 290486⟩
]
def art16145 : Article := ⟨16145,"803 CMR 2.05",(art16145p0 ++ art16145p1)⟩

-- 803 CMR 2.06 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16146p0 : Array Rule := #[
  -- (1) An individual may request a copy of his or her own CORI by registering for an iCORI account.
  ⟨.permission, "An individual", .yes, .no, "request a copy of his or her own CORI by registering for an iCORI account", [], (.fact "request a copy of his or her own CORI by registering for an iCORI account"), .review, 290487⟩,
  -- An individual requesting a copy of his or her own CORI will have Required 2 Access, which includes all CORI, but excludes juvenile, sealed, or expunged charges.
  ⟨.procedure, "An individual requesting a copy of his or her own CORI", .yes, .no, "have Required 2 Access, which includes all CORI, but excludes juvenile, sealed, or expunged charges", [], (.fact "have Required 2 Access, which includes all CORI, but excludes juvenile, sealed, or expunged charges"), .review, 290488⟩,
  -- (2) If an individual does not have access to the internet, the individual may request a copy of his or her CORI from DCJIS by submitting a completed CORI Personal Request Form.
  ⟨.permission, "the individual", (.fact "If an individual does not have access to the internet"), .no, "request a copy of his or her CORI from DCJIS by submitting a completed CORI Personal Request Form", [], (.fact "request a copy of his or her CORI from DCJIS by submitting a completed CORI Personal Request Form"), .review, 290489⟩,
  -- (3) An individual’s attorney may request a copy of the individual’s CORI in accordance with the additional procedures and requirements of 803 CMR 2.07(1).
  ⟨.permission, "An individual’s attorney", .yes, .no, "request a copy of the individual’s CORI in accordance with the additional procedures and requirements of 803 CMR 2.07(1)", [], (.fact "request a copy of the individual’s CORI in accordance with the additional procedures and requirements of 803 CMR 2.07(1)"), .review, 290490⟩,
  -- (4) An individual’s legally designated representative may request a copy of the individual’s CORI by registering for an iCORI account or by requesting a copy from DCJIS and supplying an original completed CORI Advocate or Designated Representative Request Form.
  ⟨.permission, "An individual’s legally designated representative", .yes, .no, "request a copy of the individual’s CORI by registering for an iCORI account or by requesting a copy from DCJIS and supplying an original completed CORI Advocate or Designated Representative Request Form", [], (.fact "request a copy of the individual’s CORI by registering for an iCORI account or by requesting a copy from DCJIS and supplying an original completed CORI Advocate or Designated Representative Request Form"), .review, 290491⟩,
  -- An individual’s legally designated representative shall comply with the additional procedures of 803 CMR 2.08.
  ⟨.duty, "An individual’s legally designated representative", .yes, .no, "comply with the additional procedures of 803 CMR 2.08", [], (.fact "comply with the additional procedures of 803 CMR 2.08"), .review, 290492⟩,
  -- (5) If an individual or his or her attorney or legally designated representative requires CORI to obtain apostille authentication from the Office of the Secretary of the Commonwealth, an additional fee may be required.
  ⟨.permission, "an additional fee", (.fact "If an individual or his or her attorney or legally designated representative requires CORI to obtain apostille authentication from the Office of the Secretary of the Commonwealth"), .no, "be required", [], (.fact "be required"), .review, 290493⟩
]
def art16146 : Article := ⟨16146,"803 CMR 2.06",art16146p0⟩

-- 803 CMR 2.07 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16147p0 : Array Rule := #[
  -- (1) An attorney may access the CORI information of the attorney’s client in the following manner:
  ⟨.permission, "An attorney", .yes, .no, "access the CORI information of the attorney’s client in the following manner", [], (.fact "access the CORI information of the attorney’s client in the following manner"), .review, 290494⟩,
  -- (a) The attorney shall obtain the client’s consent to access the client’s CORI;
  ⟨.duty, "The attorney", .yes, .no, "obtain the client’s consent to access the client’s CORI", [], (.fact "obtain the client’s consent to access the client’s CORI"), .review, 290495⟩,
  -- (b) The attorney shall verify the identity of the client;
  ⟨.duty, "The attorney", .yes, .no, "verify the identity of the client", [], (.fact "verify the identity of the client"), .review, 290496⟩,
  -- (c) The attorney shall complete the CORI Attorney Affidavit Form, which must: 1. affirm that the subject of the request is a current client of the requesting attorney;
  ⟨.duty, "The attorney", .yes, .no, "complete the CORI Attorney Affidavit Form, which must: 1. affirm that the subject of the request is a current client of the requesting attorney", [], (.fact "complete the CORI Attorney Affidavit Form, which must: 1. affirm that the subject of the request is a current client of the requesting attorney"), .review, 290497⟩,
  -- 2. affirm that the attorney has obtained the client’s consent to access the client’s CORI;
  ⟨.statement, "", .yes, .no, "2. affirm that the attorney has obtained the client’s consent to access the client’s CORI;", [], (.fact "2. affirm that the attorney has obtained the client’s consent to access the client’s CORI;"), .nonoperative, 290498⟩,
  -- 3. describe and affirm the means used by the attorney to verify the client’s identity;
  ⟨.definition, "3. describe and affirm the", .yes, .no, "used by the attorney to verify the client’s identity", [], (.fact "used by the attorney to verify the client’s identity"), .review, 290499⟩,
  -- and 4. be signed by the attorney subject to the penalties of perjury.
  ⟨.statement, "", .yes, .no, "and 4. be signed by the attorney subject to the penalties of perjury.", [], (.fact "and 4. be signed by the attorney subject to the penalties of perjury."), .nonoperative, 290500⟩,
  -- (d) The attorney shall submit the completed CORI Attorney Affidavit Form either electronically via the attorney’s account on the iCORI system or by a physical copy mailed to DCJIS.
  ⟨.duty, "The attorney", .yes, .no, "submit the completed CORI Attorney Affidavit Form either electronically via the attorney’s account on the iCORI system or by a physical copy mailed to DCJIS", [], (.fact "submit the completed CORI Attorney Affidavit Form either electronically via the attorney’s account on the iCORI system or by a physical copy mailed to DCJIS"), .review, 290501⟩,
  -- (e) The completed CORI Attorney Affidavit Form will be valid for a period of one year from the signing of the form.
  ⟨.procedure, "The completed CORI Attorney Affidavit Form", .yes, .no, "be valid for a period of one year from the signing of the form", [], (.fact "be valid for a period of one year from the signing of the form"), .review, 290502⟩,
  -- The attorney may run a subsequent CORI check on the same client within this time period so long as the client is still a current client of the attorney.
  ⟨.permission, "The attorney", .yes, .no, "run a subsequent CORI check on the same client within this time period so long as the client is still a current client of the attorney", [], (.fact "run a subsequent CORI check on the same client within this time period so long as the client is still a current client of the attorney"), .review, 290503⟩,
  -- (f) Where representation changes such that the client is represented by a succeeding attorney who works for the same firm or entity as the attorney who signed the CORI Affidavit Form, and where the client maintains an unbroken attorney-client relationship with attorneys working for that firm or entity, then succeeding attorneys who directly represent the client and who work for that same firm or entity may run a subsequent CORI check on the client within one year of the signing of the CORI Attorney Affidavit Form by the initial attorney.
  ⟨.permission, "and then succeeding attorneys", (.both (.fact "Where representation changes such that the client is represented by a succeeding attorney who works for the same firm or entity as the attorney who signed the CORI Affidavit Form") (.both (.fact "where the client maintains an unbroken attorney-client relationship with attorneys working for that firm or entity") (.fact "who directly represent the client and who work for that same firm or entity"))), .no, "run a subsequent CORI check on the client within one year of the signing of the CORI Attorney Affidavit Form by the initial attorney", [⟨"within one year",.le,1,1,"year"⟩], (.fact "run a subsequent CORI check on the client within one year of the signing of the CORI Attorney Affidavit Form by the initial attorney"), .review, 290504⟩,
  -- (g) The attorney or the firm or entity for which the attorney works shall maintain a copy of the completed CORI Attorney Request Form for a period of one year from the submission of the CORI request.
  ⟨.duty, "The attorney or the firm or entity for", (.fact "which the attorney works"), .no, "maintain a copy of the completed CORI Attorney Request Form for a period of one year from the submission of the CORI request", [], (.fact "maintain a copy of the completed CORI Attorney Request Form for a period of one year from the submission of the CORI request"), .review, 290505⟩,
  -- The attorney who signs the form is responsible for ensuring that it will be preserved.
  ⟨.procedure, "The attorney", (.fact "who signs the form is responsible for ensuring that it"), .no, "be preserved", [], (.fact "be preserved"), .review, 290506⟩,
  -- (h) A client’s CORI accessed by an attorney on the client’s behalf may only be disseminated: 1. to the client;
  ⟨.permission, "A client’s CORI accessed by an attorney on the client’s behalf", .yes, .no, "only be disseminated: 1. to the client", [], (.fact "only be disseminated: 1. to the client"), .review, 290507⟩,
  -- 2. to such other individuals as authorized by the client;
  ⟨.statement, "", .yes, .no, "2. to such other individuals as authorized by the client;", [], (.fact "2. to such other individuals as authorized by the client;"), .nonoperative, 290508⟩,
  -- or 3. as otherwise authorized by law.
  ⟨.statement, "", .yes, .no, "or 3. as otherwise authorized by law.", [], (.fact "or 3. as otherwise authorized by law."), .nonoperative, 290509⟩,
  -- (i) An attorney shall not use the procedures outlined in 803 CMR 2.07(1) to access CORI of a former client or a non-client.
  ⟨.ban, "An attorney", .yes, .no, "use the procedures outlined in 803 CMR 2.07(1) to access CORI of a former client or a non-client", [], (.fact "use the procedures outlined in 803 CMR 2.07(1) to access CORI of a former client or a non-client"), .review, 290510⟩,
  -- To access the CORI of a former client or a non-client, an attorney must use the procedures described in 803 CMR 2.07(2).
  ⟨.duty, "To access the CORI of a former client or a non-client, an attorney", .yes, .no, "use the procedures described in 803 CMR 2.07(2)", [], (.fact "use the procedures described in 803 CMR 2.07(2)"), .review, 290511⟩,
  -- (2) An attorney seeking to obtain a former client or non-client’s CORI, beyond what is available via Open Access to CORI, for litigation purposes shall submit a valid, signed court order directly to DCJIS.
  ⟨.duty, "An attorney seeking to obtain a former client or non-client’s CORI, beyond what is available via Open Access to CORI, for litigation purposes", .yes, .no, "submit a valid, signed court order directly to DCJIS", [], (.fact "submit a valid, signed court order directly to DCJIS"), .draft, 290512⟩,
  -- A non-client’s CORI, beyond what is available via Open Access to CORI, may only be disseminated:
  ⟨.permission, "A non-client’s CORI, beyond what is available via Open Access to CORI", .yes, .no, "only be disseminated", [], (.fact "only be disseminated"), .review, 290513⟩,
  -- (a) as allowed by the court that issued the order;
  ⟨.statement, "", .yes, .no, "(a) as allowed by the court that issued the order;", [], (.fact "(a) as allowed by the court that issued the order;"), .nonoperative, 290514⟩,
  -- or (b) as otherwise authorized by law.
  ⟨.statement, "", .yes, .no, "or (b) as otherwise authorized by law.", [], (.fact "or (b) as otherwise authorized by law."), .nonoperative, 290515⟩
]
def art16147 : Article := ⟨16147,"803 CMR 2.07",art16147p0⟩

-- 803 CMR 2.08 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16148p0 : Array Rule := #[
  -- A legally designated representative may obtain the client’s CORI on the client's behalf as follows:
  ⟨.permission, "A legally designated representative", .yes, .no, "obtain the client’s CORI on the client's behalf as follows", [], (.fact "obtain the client’s CORI on the client's behalf as follows"), .review, 290516⟩,
  -- (a) A legally designated representative may obtain a client’s CORI by registering for an iCORI account and submitting a CORI request.
  ⟨.permission, "A legally designated representative", .yes, .no, "obtain a client’s CORI by registering for an iCORI account and submitting a CORI request", [], (.fact "obtain a client’s CORI by registering for an iCORI account and submitting a CORI request"), .review, 290517⟩,
  -- To submit a CORI request the legally designated representative shall: 1. provide the legally designated representative’s own identifying information required by DCJIS, as well as identifying information regarding the client;
  ⟨.duty, "To submit a CORI request the legally designated representative", .yes, .no, "1. provide the legally designated representative’s own identifying information required by DCJIS, as well as identifying information regarding the client", [], (.fact "1. provide the legally designated representative’s own identifying information required by DCJIS, as well as identifying information regarding the client"), .review, 290518⟩,
  -- 2. obtain a signed CORI Advocate or Designated Representative Request Form authorizing the legally designated representative to obtain the client's CORI;
  ⟨.statement, "", .yes, .no, "2. obtain a signed CORI Advocate or Designated Representative Request Form authorizing the legally designated representative to obtain the client's CORI;", [], (.fact "2. obtain a signed CORI Advocate or Designated Representative Request Form authorizing the legally designated representative to obtain the client's CORI;"), .nonoperative, 290519⟩,
  -- 3. maintain the completed CORI Advocate or Designated Representative Request Form for a period of one year from the submission of the CORI request;
  ⟨.statement, "", .yes, .no, "3. maintain the completed CORI Advocate or Designated Representative Request Form for a period of one year from the submission of the CORI request;", [], (.fact "3. maintain the completed CORI Advocate or Designated Representative Request Form for a period of one year from the submission of the CORI request;"), .nonoperative, 290520⟩,
  -- and 4. verify the client’s identity as provided in 803 CMR 2.11.
  ⟨.statement, "", .yes, .no, "and 4. verify the client’s identity as provided in 803 CMR 2.11.", [], (.fact "and 4. verify the client’s identity as provided in 803 CMR 2.11."), .nonoperative, 290521⟩,
  -- (b) A legally designated representative seeking to obtain a client's CORI may instead submit a completed CORI Advocate or Designated Representative Request Form on paper to DCJIS.
  ⟨.permission, "A legally designated representative seeking to obtain a client's CORI", .yes, .no, "instead submit a completed CORI Advocate or Designated Representative Request Form on paper to DCJIS", [], (.fact "instead submit a completed CORI Advocate or Designated Representative Request Form on paper to DCJIS"), .review, 290522⟩,
  -- (c) CORI accessed by a legally designated representative on behalf of a client may only be disseminated: 1. to the client;
  ⟨.permission, "CORI accessed by a legally designated representative on behalf of a client", .yes, .no, "only be disseminated: 1. to the client", [], (.fact "only be disseminated: 1. to the client"), .review, 290523⟩,
  -- 2. to such other individuals as authorized by the client;
  ⟨.statement, "", .yes, .no, "2. to such other individuals as authorized by the client;", [], (.fact "2. to such other individuals as authorized by the client;"), .nonoperative, 290524⟩,
  -- or 3. as otherwise authorized by law.
  ⟨.statement, "", .yes, .no, "or 3. as otherwise authorized by law.", [], (.fact "or 3. as otherwise authorized by law."), .nonoperative, 290525⟩
]
def art16148 : Article := ⟨16148,"803 CMR 2.08",art16148p0⟩

-- 803 CMR 2.09 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16149p0 : Array Rule := #[
  -- (1) An elderly person or disabled person shall be permitted to obtain CORI to screen employment applicants or employees for positions which may provide assistance within the home of the elderly person or disabled person;
  ⟨.duty, "An elderly person or disabled person", .yes, .no, "be permitted to obtain CORI to screen employment applicants or employees for positions which may provide assistance within the home of the elderly person or disabled person", [], (.fact "be permitted to obtain CORI to screen employment applicants or employees for positions which may provide assistance within the home of the elderly person or disabled person"), .review, 290526⟩,
  -- in order to do so, it is necessary to complete the On Behalf of/Home Health Aide CORI Request Form.
  ⟨.statement, "", .yes, .no, "in order to do so, it is necessary to complete the On Behalf of/Home Health Aide CORI Request Form.", [], (.fact "in order to do so, it is necessary to complete the On Behalf of/Home Health Aide CORI Request Form."), .nonoperative, 290527⟩,
  -- (a) A legally designated representative may also obtain CORI for this purpose on behalf of an elderly person or disabled person.
  ⟨.permission, "A legally designated representative", .yes, .no, "also obtain CORI for this purpose on behalf of an elderly person or disabled person", [], (.fact "also obtain CORI for this purpose on behalf of an elderly person or disabled person"), .review, 290528⟩,
  -- (b) A requestor using the On Behalf of/Home Health Aide CORI Request Form shall receive Required 2 Access as defined in 803 CMR 2.05.
  ⟨.duty, "A requestor using the On Behalf of/Home Health Aide CORI Request Form", .yes, .no, "receive Required 2 Access as defined in 803 CMR 2.05", [], (.fact "receive Required 2 Access as defined in 803 CMR 2.05"), .review, 290529⟩,
  -- (c) A requestor using On Behalf of/Home Health Aide CORI Request Form shall not be subject to the provisions of 803 CMR 2.20.
  ⟨.ban, "A requestor using On Behalf of/Home Health Aide CORI Request Form", (.fact "subject to the provisions of 803 CMR 2.20"), .no, "be", [], (.fact "be"), .review, 290530⟩,
  -- (2) A requestor who wishes to obtain CORI beyond what is available via Open Access may contact DCJIS to request such access.
  ⟨.permission, "A requestor", (.fact "who wishes to obtain CORI beyond what is available via Open Access"), .no, "contact DCJIS to request such access", [], (.fact "contact DCJIS to request such access"), .review, 290531⟩,
  -- Pursuant to M.G.L. c. 6, § 172(a)(6), the Commissioner of DCJIS may provide expanded access to CORI if he or she finds that expanding access serves the public interest.
  ⟨.permission, "Pursuant to M.G.L. c. 6, § 172(a)(6), the Commissioner of DCJIS", (.fact "if he or she finds that expanding access serves the public interest"), .no, "provide expanded access to CORI", [], (.fact "provide expanded access to CORI"), .review, 290532⟩,
  -- Upon such a finding, the Commissioner shall also determine the extent of expanded CORI access.
  ⟨.duty, "the Commissioner", (.fact "Upon such a finding"), .no, "also determine the extent of expanded CORI access", [], (.fact "also determine the extent of expanded CORI access"), .draft, 290533⟩
]
def art16149 : Article := ⟨16149,"803 CMR 2.09",art16149p0⟩

-- 803 CMR 2.10 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16150p0 : Array Rule := #[
  -- A person or entity is prohibited from requesting or requiring an individual to provide a copy of his or her own CORI, except as authorized by M.G.L. c. 6, § 172.
  ⟨.ban, "A person or entity", .yes, (.fact "except as authorized by M.G.L. c. 6, § 172"), "requesting or requiring an individual to provide a copy of his or her own CORI", [], (.fact "requesting or requiring an individual to provide a copy of his or her own CORI"), .review, 290534⟩,
  -- As provided in M.G.L. c. 6, §§ 172(d), 177, and 178, a violation of this provision may subject the violator to civil liability and may constitute a crime punishable by fine or imprisonment.
  ⟨.permission, "As provided in M.G.L. c. 6, §§ 172(d), 177, and 178, a violation of this provision", .yes, .no, "subject the violator to civil liability and may constitute a crime punishable by fine or imprisonment", [], (.fact "subject the violator to civil liability and may constitute a crime punishable by fine or imprisonment"), .review, 290535⟩,
  -- Therefore, in addition to its own investigation and imposition of civil penalties through the CRRB pursuant to 803 CMR 2.27 and 2.28, DCJIS may also refer a violation of 803 CMR 2.10 to a law enforcement agency or district attorney’s office for investigation or potential criminal prosecution.
  ⟨.permission, "Therefore, in addition to its own investigation and imposition of civil penalties through the CRRB pursuant to 803 CMR 2.27 and 2.28, DCJIS", .yes, .no, "also refer a violation of 803 CMR 2.10 to a law enforcement agency or district attorney’s office for investigation or potential criminal prosecution", [], (.fact "also refer a violation of 803 CMR 2.10 to a law enforcement agency or district attorney’s office for investigation or potential criminal prosecution"), .review, 290536⟩
]
def art16150 : Article := ⟨16150,"803 CMR 2.10",art16150p0⟩

-- 803 CMR 2.11 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16151p0 : Array Rule := #[
  -- (1) Prior to submitting a CORI request, a requestor, including any individual, employer, volunteer organization, landlord, property management company, real estate agent, public housing authority or governmental licensing agency, shall:
  ⟨.duty, "Prior to submitting a CORI request, a requestor, including any individual, employer, volunteer organization, landlord, property management company, real estate agent, public housing authority or governmental licensing agency", .yes, .no, "(1) Prior to submitting a CORI request, a requestor, including any individual, employer, volunteer organization, landlord, property management company, real estate agent, public housing authority or governmental licensing agency, shall:", [], (.fact "(1) Prior to submitting a CORI request, a requestor, including any individual, employer, volunteer organization, landlord, property management company, real estate agent, public housing authority or governmental licensing agency, shall:"), .review, 290537⟩,
  -- (a) obtain a signed CORI Acknowledgment Form for each subject to be checked;
  ⟨.statement, "", .yes, .no, "(a) obtain a signed CORI Acknowledgment Form for each subject to be checked;", [], (.fact "(a) obtain a signed CORI Acknowledgment Form for each subject to be checked;"), .nonoperative, 290538⟩,
  -- (b) verify the identity of each subject pursuant to 803 CMR 2.11(5);
  ⟨.statement, "", .yes, .no, "(b) verify the identity of each subject pursuant to 803 CMR 2.11(5);", [], (.fact "(b) verify the identity of each subject pursuant to 803 CMR 2.11(5);"), .nonoperative, 290539⟩,
  -- and (c) sign and date a CORI Acknowledgment Form for each subject certifying that the subject was properly identified.
  ⟨.statement, "", .yes, .no, "and (c) sign and date a CORI Acknowledgment Form for each subject certifying that the subject was properly identified.", [], (.fact "and (c) sign and date a CORI Acknowledgment Form for each subject certifying that the subject was properly identified."), .nonoperative, 290540⟩,
  -- (2) Model CORI Acknowledgment Forms with the required fields of information are available on the DCJIS website.
  ⟨.statement, "", .yes, .no, "(2) Model CORI Acknowledgment Forms with the required fields of information are available on the DCJIS website.", [], (.fact "(2) Model CORI Acknowledgment Forms with the required fields of information are available on the DCJIS website."), .nonoperative, 290541⟩,
  -- Requestors shall either use the applicable published CORI Acknowledgment Forms or incorporate the language and information provided on such forms into their applications.
  ⟨.duty, "Requestors", .yes, .no, "either use the applicable published CORI Acknowledgment Forms or incorporate the language and information provided on such forms into their applications", [], (.fact "either use the applicable published CORI Acknowledgment Forms or incorporate the language and information provided on such forms into their applications"), .review, 290542⟩,
  -- (3) To complete the CORI Acknowledgment Form, the subject shall provide:
  ⟨.duty, "To complete the CORI Acknowledgment Form, the subject", .yes, .no, "provide", [], (.fact "provide"), .review, 290543⟩,
  -- (a) all names that have been used by the subject or by which the subject has been known;
  ⟨.statement, "", .yes, .no, "(a) all names that have been used by the subject or by which the subject has been known;", [], (.fact "(a) all names that have been used by the subject or by which the subject has been known;"), .nonoperative, 290544⟩,
  -- and (b) all different names or dates of birth for the subject that the subject is aware appear in the CORI database.
  ⟨.statement, "", .yes, .no, "and (b) all different names or dates of birth for the subject that the subject is aware appear in the CORI database.", [], (.fact "and (b) all different names or dates of birth for the subject that the subject is aware appear in the CORI database."), .nonoperative, 290545⟩,
  -- (4) In the course of reviewing a CORI Acknowledgment Form, if the requestor finds other names or dates of birth used by the subject or by which the subject has been known, the requestor may submit this information to the iCORI system.
  ⟨.permission, "In the course of reviewing a CORI Acknowledgment Form, the requestor", (.fact "if the requestor finds other names or dates of birth used by the subject or by which the subject has been known"), .no, "submit this information to the iCORI system", [], (.fact "submit this information to the iCORI system"), .review, 290546⟩,
  -- Requestors shall notify the subject of the source of the identifying information when the CORI results are returned.
  ⟨.duty, "Requestors", (.fact "when the CORI results are returned"), .no, "notify the subject of the source of the identifying information", [], (.fact "notify the subject of the source of the identifying information"), .draft, 290547⟩,
  -- When the requestor is a CRA, the CRA’s client shall notify the subject of the source of the identifying information.
  ⟨.duty, "the CRA’s client", (.fact "When the requestor is a CRA"), .no, "notify the subject of the source of the identifying information", [], (.fact "notify the subject of the source of the identifying information"), .draft, 290548⟩,
  -- (5) In order to verify the identity of a subject and to comply with 803 CMR 2.11(1)(b), one of the following methods shall be used:
  ⟨.duty, "In order to verify the identity of a subject and to comply with 803 CMR 2.11(1)(b), one of the following methods", .yes, .no, "be used", [], (.fact "be used"), .review, 290549⟩,
  -- (a) A requestor shall verify a subject’s identity by examining in person a suitable form of government-issued identification containing a photograph of the subject.
  ⟨.duty, "A requestor", .yes, .no, "verify a subject’s identity by examining in person a suitable form of government-issued identification containing a photograph of the subject", [], (.fact "verify a subject’s identity by examining in person a suitable form of government-issued identification containing a photograph of the subject"), .draft, 290550⟩,
  -- Acceptable types of government-issued identification are: 1. a passport;
  ⟨.statement, "", .yes, .no, "Acceptable types of government-issued identification are: 1. a passport;", [], (.fact "Acceptable types of government-issued identification are: 1. a passport;"), .nonoperative, 290551⟩,
  -- 2. a driver’s license issued by any federal, state, or territorial government of the United States;
  ⟨.statement, "", .yes, .no, "2. a driver’s license issued by any federal, state, or territorial government of the United States;", [], (.fact "2. a driver’s license issued by any federal, state, or territorial government of the United States;"), .nonoperative, 290552⟩,
  -- 3. an identification card with a photograph issued by any federal, state, or territorial government of the United States;
  ⟨.statement, "", .yes, .no, "3. an identification card with a photograph issued by any federal, state, or territorial government of the United States;", [], (.fact "3. an identification card with a photograph issued by any federal, state, or territorial government of the United States;"), .nonoperative, 290553⟩,
  -- 4. a permanent residency card issued by the U.S.
  ⟨.statement, "", .yes, .no, "4. a permanent residency card issued by the U.S.", [], (.fact "4. a permanent residency card issued by the U.S."), .nonoperative, 290554⟩,
  -- Government; 5. a military identification card issued by the U.S.
  ⟨.statement, "", .yes, .no, "Government; 5. a military identification card issued by the U.S.", [], (.fact "Government; 5. a military identification card issued by the U.S."), .nonoperative, 290555⟩,
  -- Government; 6. Native American Tribal documents;
  ⟨.statement, "", .yes, .no, "Government; 6. Native American Tribal documents;", [], (.fact "Government; 6. Native American Tribal documents;"), .nonoperative, 290556⟩,
  -- and 7. other forms of documentation as determined by DCJIS.
  ⟨.statement, "", .yes, .no, "and 7. other forms of documentation as determined by DCJIS.", [], (.fact "and 7. other forms of documentation as determined by DCJIS."), .nonoperative, 290557⟩,
  -- (b) If a subject does not have an acceptable form of government-issued identification, a requestor shall verify identity by examining in person either the subject’s birth certificate or social security card.
  ⟨.duty, "a requestor", (.fact "If a subject does not have an acceptable form of government-issued identification"), .no, "verify identity by examining in person either the subject’s birth certificate or social security card", [], (.fact "verify identity by examining in person either the subject’s birth certificate or social security card"), .review, 290558⟩,
  -- (c) If a subject is younger than 18 years old at the time of verification and cannot be verified by any of the documents identified in 803 CMR 2.11(5)(a) and/or (b), then the subject’s identity may be verified by a school-issued identification card with a photograph.
  ⟨.ban, "", (.fact "If a subject is younger than 18 years old at the time of verification and"), .no, "be verified by any of the documents identified in 803 CMR 2.11(5)(a) and/or (b), then the subject’s identity may be verified by a school-issued identification card with a photograph", [], (.fact "be verified by any of the documents identified in 803 CMR 2.11(5)(a) and/or (b), then the subject’s identity may be verified by a school-issued identification card with a photograph"), .review, 290559⟩,
  -- (d) If a requestor is unable to verify a subject’s identity and signature in person, the subject may submit a completed CORI Acknowledgment Form acknowledged by the subject before a notary public.
  ⟨.permission, "the subject", (.fact "If a requestor is unable to verify a subject’s identity and signature in person"), .no, "submit a completed CORI Acknowledgment Form acknowledged by the subject before a notary public", [], (.fact "submit a completed CORI Acknowledgment Form acknowledged by the subject before a notary public"), .review, 290560⟩
]
def art16151p1 : Array Rule := #[
  -- (e) Requestors that are unable to verify a subject’s identity either in person or by acceptance of a notarized CORI Acknowledgment Form, shall verify the identity of the subject by inspection of a photographic form of government-issued identification via videoconference.
  ⟨.duty, "Requestors", (.fact "that are unable to verify a subject’s identity either in person or by acceptance of a notarized CORI Acknowledgment Form"), .no, "verify the identity of the subject by inspection of a photographic form of government-issued identification via videoconference", [], (.fact "verify the identity of the subject by inspection of a photographic form of government-issued identification via videoconference"), .review, 290561⟩,
  -- A legally designated representative may also use 803 CMR 2.11(5)(e) to submit a personal CORI request for and on behalf of his or her client.
  ⟨.permission, "A legally designated representative", .yes, .no, "also use 803 CMR 2.11(5)(e) to submit a personal CORI request for and on behalf of his or her client", [], (.fact "also use 803 CMR 2.11(5)(e) to submit a personal CORI request for and on behalf of his or her client"), .review, 290562⟩,
  -- An employer, volunteer organization, landlord, property management company, real estate agent, or public housing authority that verifies a subject’s identity via videoconference shall verify the subject’s identity in person or by acceptance of a notarized CORI Acknowledgment Form within seven days of the subject reporting to work or a volunteer opportunity or acceptance of a lease or rental.
  ⟨.duty, "An employer, volunteer organization, landlord, property management company, real estate agent, or public housing authority", (.fact "that verifies a subject’s identity via videoconference"), .no, "verify the subject’s identity in person or by acceptance of a notarized CORI Acknowledgment Form within seven days of the subject reporting to work or a volunteer opportunity or acceptance of a lease or rental", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "verify the subject’s identity in person or by acceptance of a notarized CORI Acknowledgment Form within seven days of the subject reporting to work or a volunteer opportunity or acceptance of a lease or rental"), .review, 290563⟩,
  -- In instances where the identity does not match the information provided, the requestor shall submit a new CORI request with the information verified either in person or by acceptance of a notarized CORI Acknowledgment Form.
  ⟨.duty, "In instances the requestor", (.fact "where the identity does not match the information provided"), .no, "submit a new CORI request with the information verified either in person or by acceptance of a notarized CORI Acknowledgment Form", [], (.fact "submit a new CORI request with the information verified either in person or by acceptance of a notarized CORI Acknowledgment Form"), .review, 290564⟩,
  -- It is not necessary for an employer, volunteer organization, landlord, property management company, real estate agent, or public housing authority to re-verify a prior verification by videoconference if the subject does not subsequently report in person to work or a volunteer opportunity or for acceptance of a lease or rental.
  ⟨.statement, "", .yes, .no, "It is not necessary for an employer, volunteer organization, landlord, property management company, real estate agent, or public housing authority to re-verify a prior verification by videoconference if the subject does not subsequently report in person to work or a volunteer opportunity or for acceptance of a lease or rental.", [], (.fact "It is not necessary for an employer, volunteer organization, landlord, property management company, real estate agent, or public housing authority to re-verify a prior verification by videoconference if the subject does not subsequently report in person to work or a volunteer opportunity or for acceptance of a lease or rental."), .nonoperative, 290565⟩,
  -- For any subject verified by videoconference between April 9, 2020 and June 15, 2021, which subject is required by 803 CMR 2.11(5)(e) to be re-verified, the re-verification may be completed by July 9, 2021 but must be completed no later than July 9, 2021 DCJIS may supplement 803 CMR 2.00 in the future with written guidance requiring that verification by videoconference be accompanied by the electronic or paper submission of copies of any documents described in 803 CMR 2.11(5)(a), (b), (c), or (d).
  ⟨.permission, "For any subject verified by videoconference between April 9, 2020 and June 15, 2021", (.fact "which subject is required by 803 CMR 2.11(5)(e) to be re-verified, the re-verification"), .no, "be completed by July 9, 2021 but must be completed no later than July 9, 2021 DCJIS may supplement 803 CMR 2.00 in the future with written guidance requiring that verification by videoconference be accompanied by the electronic or paper submission of copies of any documents described in 803 CMR 2.11(5)(a), (b), (c), or (d)", [], (.fact "be completed by July 9, 2021 but must be completed no later than July 9, 2021 DCJIS may supplement 803 CMR 2.00 in the future with written guidance requiring that verification by videoconference be accompanied by the electronic or paper submission of copies of any documents described in 803 CMR 2.11(5)(a), (b), (c), or (d)"), .review, 290566⟩,
  -- (f) Requestors that are unable to verify a subject’s identity in person or as outlined in 803 CMR 2.11(5)(a), (b), (c), (d), or (e) may petition DCJIS for an alternative means of identity verification.
  ⟨.permission, "Requestors", (.fact "that are unable to verify a subject’s identity in person or as outlined in 803 CMR 2.11(5)(a), (b), (c), (d), or (e)"), .no, "petition DCJIS for an alternative means of identity verification", [], (.fact "petition DCJIS for an alternative means of identity verification"), .review, 290567⟩,
  -- DCJIS may grant, deny, or suggest an alternative means of identity verification sufficient to reasonably verify the subject’s identity.
  ⟨.permission, "DCJIS", .yes, .no, "grant, deny, or suggest an alternative means of identity verification sufficient to reasonably verify the subject’s identity", [], (.fact "grant, deny, or suggest an alternative means of identity verification sufficient to reasonably verify the subject’s identity"), .review, 290568⟩,
  -- DCJIS may require CORI requests verified under such alternative means to be verified either in person or through the submission of a notarized CORI Acknowledgment Form at a later time.
  ⟨.permission, "DCJIS", .yes, .no, "require CORI requests verified under such alternative means to be verified either in person or through the submission of a notarized CORI Acknowledgment Form at a later time", [], (.fact "require CORI requests verified under such alternative means to be verified either in person or through the submission of a notarized CORI Acknowledgment Form at a later time"), .review, 290569⟩,
  -- (g) DCJIS may supplement 803 CMR 2.00 with written guidance that would permit verification by other electronic means in accordance with the terms of such guidance.
  ⟨.permission, "DCJIS", .yes, .no, "supplement 803 CMR 2.00 with written guidance that would permit verification by other electronic means in accordance with the terms of such guidance", [], (.fact "supplement 803 CMR 2.00 with written guidance that would permit verification by other electronic means in accordance with the terms of such guidance"), .review, 290570⟩,
  -- (6) A requestor shall submit all the following information for each request:
  ⟨.duty, "A requestor", .yes, .no, "submit all the following information for each request", [], (.fact "submit all the following information for each request"), .review, 290571⟩,
  -- (a) subject’s name; (b) subject’s date of birth;
  ⟨.statement, "", .yes, .no, "(a) subject’s name; (b) subject’s date of birth;", [], (.fact "(a) subject’s name; (b) subject’s date of birth;"), .nonoperative, 290572⟩,
  -- (c) if available, the last six digits of the subject's social security number;
  ⟨.statement, "", .yes, .no, "(c) if available, the last six digits of the subject's social security number;", [], (.fact "(c) if available, the last six digits of the subject's social security number;"), .nonoperative, 290573⟩,
  -- and (d) if available, a Massachusetts Driver’s License number or Massachusetts Identification Card (Mass ID) number.
  ⟨.statement, "", .yes, .no, "and (d) if available, a Massachusetts Driver’s License number or Massachusetts Identification Card (Mass ID) number.", [], (.fact "and (d) if available, a Massachusetts Driver’s License number or Massachusetts Identification Card (Mass ID) number."), .nonoperative, 290574⟩,
  -- (7) For employers, volunteer organizations, and governmental licensing agencies, CORI Acknowledgment Forms shall be valid for one year from the subject’s having signed the form or until the conclusion of a subject’s employment or licensing period, whichever comes first.
  ⟨.construction, "For employers, volunteer organizations, and governmental licensing agencies, CORI Acknowledgment Forms", .yes, .no, "be valid for one year from the subject’s having signed the form or until the conclusion of a subject’s employment or licensing period, whichever comes first", [], (.fact "be valid for one year from the subject’s having signed the form or until the conclusion of a subject’s employment or licensing period, whichever comes first"), .review, 290575⟩,
  -- (8) For employer, volunteer organization, or government licensing agency may submit a new request for CORI within one year of the subject’s having signed the original CORI Acknowledgment Form as long as the requestor notifies the subject on its CORI Acknowledgment Form that a CORI may be requested at any time within that one year.
  ⟨.permission, "For employer, volunteer organization, or government licensing agency", .yes, .no, "submit a new request for CORI within one year of the subject’s having signed the original CORI Acknowledgment Form as long as the requestor notifies the subject on its CORI Acknowledgment Form that a CORI may be requested at any time within that one year", [⟨"within one year",.le,1,1,"year"⟩], (.fact "submit a new request for CORI within one year of the subject’s having signed the original CORI Acknowledgment Form as long as the requestor notifies the subject on its CORI Acknowledgment Form that a CORI may be requested at any time within that one year"), .review, 290576⟩,
  -- (9) Nothing in 803 CMR 2.00 shall be construed to prohibit an employer or governmental licensing agency from making an adverse employment, volunteer, or licensing decision on the basis of a subject’s refusal to consent to a lawful request for CORI.
  ⟨.construction, "Nothing in 803 CMR 2.00", .yes, .no, "shall be construed to prohibit an employer or governmental licensing agency from making an adverse employment, volunteer, or licensing decision on the basis of a subject’s refusal to consent to a lawful request for CORI", [], (.fact "shall be construed to prohibit an employer or governmental licensing agency from making an adverse employment, volunteer, or licensing decision on the basis of a subject’s refusal to consent to a lawful request for CORI"), .review, 290577⟩,
  -- (10) If a subject’s license expires or is revoked, a subject’s CORI Acknowledgment Form shall become invalid.
  ⟨.duty, "a subject’s CORI Acknowledgment Form", (.fact "If a subject’s license expires or is revoked"), .no, "become invalid", [], (.fact "become invalid"), .review, 290578⟩,
  -- (11) CORI Acknowledgment Forms shall be retained by the requestor for a minimum of one year from the date of the subject’s signature.
  ⟨.duty, "CORI Acknowledgment Forms", .yes, .no, "be retained by the requestor for a minimum of one year from the date of the subject’s signature", [], (.fact "be retained by the requestor for a minimum of one year from the date of the subject’s signature"), .review, 290579⟩
]
def art16151 : Article := ⟨16151,"803 CMR 2.11",(art16151p0 ++ art16151p1)⟩

-- 803 CMR 2.12 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16152p0 : Array Rule := #[
  -- (1) A requestor may collect CORI Acknowledgment Forms through electronic means including, but not limited to, the requestor’s electronic application.
  ⟨.permission, "A requestor", .yes, .no, "collect CORI Acknowledgment Forms through electronic means including, but not limited to, the requestor’s electronic application", [], (.fact "collect CORI Acknowledgment Forms through electronic means including, but not limited to, the requestor’s electronic application"), .review, 290580⟩,
  -- When CORI Acknowledgment Forms are collected electronically, the requestor shall comply with all provisions set forth in 803 CMR 2.11.
  ⟨.duty, "the requestor", (.fact "When CORI Acknowledgment Forms are collected electronically"), .no, "comply with all provisions set forth in 803 CMR 2.11", [], (.fact "comply with all provisions set forth in 803 CMR 2.11"), .review, 290581⟩,
  -- (2) To satisfy the requirement pertaining to verification of the subject’s identity as set forth in 803 CMR 2.11(1)(b), the subject may submit a notarized copy of the CORI Acknowledgment Form as provided in 803 CMR 2.11(5)(c).
  ⟨.permission, "To satisfy the requirement pertaining to verification of the subject’s identity as set forth in 803 CMR 2.11(1)(b), the subject", .yes, .no, "submit a notarized copy of the CORI Acknowledgment Form as provided in 803 CMR 2.11(5)(c)", [], (.fact "submit a notarized copy of the CORI Acknowledgment Form as provided in 803 CMR 2.11(5)(c)"), .review, 290582⟩,
  -- Such notarized form shall be either uploaded into the requestor’s electronic system or transmitted electronically to the requestor prior to the submission of the subject's CORI request.
  ⟨.duty, "Such notarized form", .yes, .no, "be either uploaded into the requestor’s electronic system or transmitted electronically to the requestor prior to the submission of the subject's CORI request", [], (.fact "be either uploaded into the requestor’s electronic system or transmitted electronically to the requestor prior to the submission of the subject's CORI request"), .review, 290583⟩,
  -- If the requestor is unable to verify the subject’s identity in person and unable to obtain such notarized form, then it shall comply with the provisions of 803 CMR 2.11(5)(e) or (f).
  ⟨.duty, "then it", (.fact "If the requestor is unable to verify the subject’s identity in person and unable to obtain such notarized form"), .no, "comply with the provisions of 803 CMR 2.11(5)(e) or (f)", [], (.fact "comply with the provisions of 803 CMR 2.11(5)(e) or (f)"), .review, 290584⟩
]
def art16152 : Article := ⟨16152,"803 CMR 2.12",art16152p0⟩

-- 803 CMR 2.13 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16153p0 : Array Rule := #[
  -- (1) A new CORI request may be submitted within one year as provided in 803 CMR 2.11(8), or where an attorney is submitting a request on behalf of the attorney’s client, as provided in 803 CMR 2.07(1)(e) and (f).
  ⟨.permission, "A new CORI request", (.fact "where an attorney is submitting a request on behalf of the attorney’s client, as provided in 803 CMR 2.07(1)(e) and (f)"), .no, "be submitted within one year as provided in 803 CMR 2.11(8), or", [⟨"within one year",.le,1,1,"year"⟩], (.fact "be submitted within one year as provided in 803 CMR 2.11(8), or"), .review, 290585⟩,
  -- (2) For CORI requests submitted for the same subject after one year, requestors shall obtain a new completed CORI Acknowledgment Form.
  ⟨.duty, "For CORI requests submitted for the same subject after one year, requestors", .yes, .no, "obtain a new completed CORI Acknowledgment Form", [], (.fact "obtain a new completed CORI Acknowledgment Form"), .draft, 290586⟩,
  -- (a) If the information provided on the CORI Acknowledgment Form exactly matches the information on the expired CORI Acknowledgment Form, then the requestor is not required to verify the subject’s identity a second time.
  ⟨.statement, "", .yes, .no, "(a) If the information provided on the CORI Acknowledgment Form exactly matches the information on the expired CORI Acknowledgment Form, then the requestor is not required to verify the subject’s identity a second time.", [], (.fact "(a) If the information provided on the CORI Acknowledgment Form exactly matches the information on the expired CORI Acknowledgment Form, then the requestor is not required to verify the subject’s identity a second time."), .nonoperative, 290587⟩,
  -- (b) If the name and/or date of birth provided on the CORI Acknowledgment Form differs from the information on the expired CORI Acknowledgment Form, then all steps, including verification of identity as provided in 803 CMR 2.11, shall be followed prior to the submission of a new CORI request.
  ⟨.duty, "then all steps, including verification of identity as provided in 803 CMR 2.11", (.fact "If the name and/or date of birth provided on the CORI Acknowledgment Form differs from the information on the expired CORI Acknowledgment Form"), .no, "be followed prior to the submission of a new CORI request", [], (.fact "be followed prior to the submission of a new CORI request"), .review, 290588⟩
]
def art16153 : Article := ⟨16153,"803 CMR 2.13",art16153p0⟩

-- 803 CMR 2.14 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16154p0 : Array Rule := #[
  -- (1) Hard copies of CORI shall be stored in a separate locked and secure location, such as a file cabinet.
  ⟨.duty, "Hard copies of CORI", .yes, .no, "be stored in a separate locked and secure location, such as a file cabinet", [], (.fact "be stored in a separate locked and secure location, such as a file cabinet"), .review, 290589⟩,
  -- Access to the locked and secure location shall be limited to employees who have been approved to access CORI.
  ⟨.duty, "Access to the locked and secure location", .yes, .no, "be limited to employees who have been approved to access CORI", [], (.fact "be limited to employees who have been approved to access CORI"), .review, 290590⟩,
  -- (2) Electronically-stored CORI shall be password protected and encrypted.
  ⟨.duty, "Electronically-stored CORI", .yes, .no, "be password protected and encrypted", [], (.fact "be password protected and encrypted"), .review, 290591⟩,
  -- Password access shall be limited to only those employees who have been approved to access CORI.
  ⟨.duty, "Password access", .yes, .no, "be limited to only those employees who have been approved to access CORI", [], (.fact "be limited to only those employees who have been approved to access CORI"), .review, 290592⟩,
  -- (3) CORI may be stored using cloud storage methods.
  ⟨.permission, "CORI", .yes, .no, "be stored using cloud storage methods", [], (.fact "be stored using cloud storage methods"), .review, 290593⟩,
  -- When CORI is stored using cloud storage methods the following shall be followed:
  ⟨.duty, "", (.fact "When CORI is stored using cloud storage methods the following"), .no, "be followed", [], (.fact "be followed"), .review, 290594⟩,
  -- (a) The requestor shall have a written agreement with the cloud storage provider.
  ⟨.duty, "The requestor", .yes, .no, "have a written agreement with the cloud storage provider", [], (.fact "have a written agreement with the cloud storage provider"), .draft, 290595⟩,
  -- The written agreement shall include the minimum security requirements published by DCJIS concerning cloud storage.
  ⟨.inclusion, "The written agreement", .yes, .no, "the minimum security requirements published by DCJIS concerning cloud storage", [], (.fact "the minimum security requirements published by DCJIS concerning cloud storage"), .draft, 290596⟩,
  -- Said agreement is subject to inspection by DCJIS and shall be provided to DCJIS upon request.
  ⟨.duty, "Said agreement is", (.both (.fact "subject to inspection by DCJIS and") (.fact "upon request")), .no, "be provided to DCJIS", [], (.fact "be provided to DCJIS"), .review, 290597⟩,
  -- (b) The cloud storage method shall provide for encryption and password protection of all CORI.
  ⟨.duty, "The cloud storage method", .yes, .no, "provide for encryption and password protection of all CORI", [], (.fact "provide for encryption and password protection of all CORI"), .review, 290598⟩,
  -- (4) CORI and/or CORI Acknowledgment Forms shall not be retained for longer than seven years from whichever of the following occurs later:
  ⟨.ban, "CORI and/or CORI Acknowledgment Forms", .yes, .no, "be retained for longer than seven years from whichever of the following occurs later", [], (.fact "be retained for longer than seven years from whichever of the following occurs later"), .review, 290599⟩,
  -- (a) The subject’s last date of employment or volunteer service for which the CORI request was made;
  ⟨.statement, "", .yes, .no, "(a) The subject’s last date of employment or volunteer service for which the CORI request was made;", [], (.fact "(a) The subject’s last date of employment or volunteer service for which the CORI request was made;"), .nonoperative, 290600⟩,
  -- or (b) The date of the final decision regarding the employment or volunteer opportunity or licensing decision of the requestor regarding the subject.
  ⟨.statement, "", .yes, .no, "or (b) The date of the final decision regarding the employment or volunteer opportunity or licensing decision of the requestor regarding the subject.", [], (.fact "or (b) The date of the final decision regarding the employment or volunteer opportunity or licensing decision of the requestor regarding the subject."), .nonoperative, 290601⟩
]
def art16154 : Article := ⟨16154,"803 CMR 2.14",art16154p0⟩

-- 803 CMR 2.15 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16155p0 : Array Rule := #[
  -- (1) Hard copies of CORI and CORI Acknowledgment Forms shall be destroyed by shredding or burning.
  ⟨.duty, "Hard copies of CORI and CORI Acknowledgment Forms", .yes, .no, "be destroyed by shredding or burning", [], (.fact "be destroyed by shredding or burning"), .review, 290602⟩,
  -- (2) Electronic copies of CORI and CORI Acknowledgment Forms shall be destroyed by deleting them from the device on which they are stored and from any system used to back up the information and by degaussing the device or overwriting the files with 1s and 0s multiple times.
  ⟨.duty, "Electronic copies of CORI and CORI Acknowledgment Forms", .yes, .no, "be destroyed by deleting them from the device on which they are stored and from any system used to back up the information and by degaussing the device or overwriting the files with 1s and 0s multiple times", [], (.fact "be destroyed by deleting them from the device on which they are stored and from any system used to back up the information and by degaussing the device or overwriting the files with 1s and 0s multiple times"), .review, 290603⟩,
  -- (3) CORI and CORI Acknowledgment Forms shall be appropriately destroyed by the electronic or mechanical means described above before disposing of, or repurposing, a computer or other device used to store CORI.
  ⟨.duty, "CORI and CORI Acknowledgment Forms", .yes, .no, "be appropriately destroyed by the electronic or mechanical means described above before disposing of, or repurposing, a computer or other device used to store CORI", [], (.fact "be appropriately destroyed by the electronic or mechanical means described above before disposing of, or repurposing, a computer or other device used to store CORI"), .review, 290604⟩
]
def art16155 : Article := ⟨16155,"803 CMR 2.15",art16155p0⟩

-- 803 CMR 2.16 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16156p0 : Array Rule := #[
  -- (1) Each employer, volunteer organization, or governmental licensing agency shall provide a copy of a subject’s CORI or other criminal history information, and shall disclose the source of the information, to him or her:
  ⟨.duty, "Each employer, volunteer organization, or governmental licensing agency", .yes, .no, "provide a copy of a subject’s CORI or other criminal history information, and shall disclose the source of the information, to him or her", [], (.both (.fact "provide a copy of a subject’s CORI or other criminal history information,") (.fact "disclose the source of the information, to him or her")), .review, 290605⟩,
  -- (a) before asking any questions about the subject’s criminal history;
  ⟨.statement, "", .yes, .no, "(a) before asking any questions about the subject’s criminal history;", [], (.fact "(a) before asking any questions about the subject’s criminal history;"), .nonoperative, 290606⟩,
  -- and (b) before making an adverse employment, volunteer, or licensing decision based on the subject's CORI.
  ⟨.statement, "", .yes, .no, "and (b) before making an adverse employment, volunteer, or licensing decision based on the subject's CORI.", [], (.fact "and (b) before making an adverse employment, volunteer, or licensing decision based on the subject's CORI."), .nonoperative, 290607⟩,
  -- (2) Each employer, volunteer organization, or governmental licensing agency that is overseen, regulated, or supervised by a governmental entity shall, upon request, disseminate CORI relating solely to the requestor’s employees or licensees to that governmental entity’s staff in order for the governmental entity to ensure that the requestor is in compliance with the governmental entity’s regulations, policies, or procedures.
  ⟨.duty, "Each employer, volunteer organization, or governmental licensing agency", (.both (.fact "upon request") (.fact "that is overseen, regulated, or supervised by a governmental entity")), .no, "disseminate CORI relating solely to the requestor’s employees or licensees to that governmental entity’s staff in order for the governmental entity to ensure that the requestor is in compliance with the governmental entity’s regulations, policies, or procedures", [], (.fact "disseminate CORI relating solely to the requestor’s employees or licensees to that governmental entity’s staff in order for the governmental entity to ensure that the requestor is in compliance with the governmental entity’s regulations, policies, or procedures"), .review, 290608⟩
]
def art16156 : Article := ⟨16156,"803 CMR 2.16",art16156p0⟩

-- 803 CMR 2.17 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16157p0 : Array Rule := #[
  -- (1) An employer, volunteer organization, or governmental licensing agency may disseminate a subject’s CORI to the subject.
  ⟨.permission, "An employer, volunteer organization, or governmental licensing agency", .yes, .no, "disseminate a subject’s CORI to the subject", [], (.fact "disseminate a subject’s CORI to the subject"), .draft, 290609⟩,
  -- (2) If an employer, volunteer organization, or governmental licensing agency is a party to a complaint or legal action as a result of any decision based on CORI, then the employer, volunteer organization, or governmental licensing agency may disseminate CORI to an administrative agency or court for the purpose of defending its decision.
  ⟨.permission, "volunteer organization, or governmental licensing agency is a party to a complaint or legal action as a result of any decision based on CORI, then the employer, volunteer organization, or governmental licensing agency", (.fact "If an employer"), .no, "disseminate CORI to an administrative agency or court for the purpose of defending its decision", [], (.fact "disseminate CORI to an administrative agency or court for the purpose of defending its decision"), .review, 290610⟩,
  -- (3) CORI may be disseminated during litigation as part of the discovery process, but may not be further disseminated, except as otherwise permitted by law and regulation.
  ⟨.permission, "CORI", .yes, (.fact "except as otherwise permitted by law and regulation"), "be disseminated during litigation as part of the discovery process, but may not be further disseminated", [], (.fact "be disseminated during litigation as part of the discovery process, but may not be further disseminated"), .review, 290611⟩,
  -- CORI may not be publicly filed, except as authorized by court order.
  ⟨.ban, "CORI", .yes, (.fact "except as authorized by court order"), "be publicly filed", [], (.fact "be publicly filed"), .review, 290612⟩,
  -- (4) An employer, volunteer organization, or governmental licensing agency may disseminate a subject’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of evaluating the subject’s application for employment or licensing.
  ⟨.permission, "An employer, volunteer organization, or governmental licensing agency", .yes, .no, "disseminate a subject’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of evaluating the subject’s application for employment or licensing", [], (.fact "disseminate a subject’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of evaluating the subject’s application for employment or licensing"), .review, 290613⟩
]
def art16157 : Article := ⟨16157,"803 CMR 2.17",art16157p0⟩

-- 803 CMR 2.18 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16158p0 : Array Rule := #[
  -- (1) A person or entity which conducts five or more criminal background investigations annually, whether the information is obtained from DCJIS or another source, shall maintain a written CORI policy which shall at least contain and apply all provisions from the DCJIS Model CORI Policy.
  ⟨.duty, "A person or entity", (.fact "which conducts five or more criminal background investigations annually, whether the information is obtained from DCJIS or another source"), .no, "maintain a written CORI policy which shall at least contain and apply all provisions from the DCJIS Model CORI Policy", [], (.fact "maintain a written CORI policy which shall at least contain and apply all provisions from the DCJIS Model CORI Policy"), .review, 290614⟩,
  -- (2) A CORI policy may be developed and maintained, regardless of the number of CORI requests conducted.
  ⟨.permission, "A CORI policy", .yes, .no, "be developed and maintained, regardless of the number of CORI requests conducted", [], (.fact "be developed and maintained, regardless of the number of CORI requests conducted"), .review, 290615⟩,
  -- (3) Each requestor shall maintain a “need to know” list of staff that have been authorized to request, receive, or review CORI.
  ⟨.duty, "Each requestor", .yes, .no, "maintain a “need to know” list of staff that have been authorized to request, receive, or review CORI", [], (.either (.fact "maintain a “need to know” list of staff that have been authorized to request, receive,") (.fact "review CORI")), .draft, 290616⟩,
  -- This list shall be updated periodically, but not less than every six months, and shall be made available to DCJIS upon request.
  ⟨.duty, "This list", (.fact "upon request"), .no, "be updated periodically, but not less than every six months, and shall be made available to DCJIS", [], (.both (.fact "be updated periodically, but not less than every six months,") (.fact "be made available to DCJIS")), .review, 290617⟩,
  -- A requestor may also provide the “need to know” list to a subject or subject’s attorney or legally designated representative upon request.
  ⟨.permission, "A requestor", (.fact "upon request"), .no, "also provide the “need to know” list to a subject or subject’s attorney or legally designated representative", [], (.fact "also provide the “need to know” list to a subject or subject’s attorney or legally designated representative"), .review, 290618⟩
]
def art16158 : Article := ⟨16158,"803 CMR 2.18",art16158p0⟩

-- 803 CMR 2.19 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16159p0 : Array Rule := #[
  -- (1) CORI shall not be disseminated except as otherwise provided in 803 CMR 2.16 and 2.17, or as otherwise authorized by the law, regulation, or accreditation requirement that allows for CORI access.
  ⟨.ban, "CORI", .yes, (.fact "except as otherwise provided in 803 CMR 2.16 and 2.17, or as otherwise authorized by the law, regulation, or accreditation requirement that allows for CORI access"), "be disseminated", [], (.fact "be disseminated"), .review, 290619⟩,
  -- (2) In the limited circumstances under which CORI may be lawfully disseminated outside of the requestor’s organization, the requestor shall either enter into an approved memorandum of understanding with the recipient or else record each such dissemination in a secondary dissemination log.
  ⟨.permission, "In the limited circumstances under", (.fact "which CORI"), .no, "be lawfully disseminated outside of the requestor’s organization, the requestor shall either enter into an approved memorandum of understanding with the recipient or else record each such dissemination in a secondary dissemination log", [], (.fact "be lawfully disseminated outside of the requestor’s organization, the requestor shall either enter into an approved memorandum of understanding with the recipient or else record each such dissemination in a secondary dissemination log"), .review, 290620⟩,
  -- (a) An approved memorandum of understanding shall: 1. be approved by DCJIS prior to execution;
  ⟨.duty, "An approved memorandum of understanding", .yes, .no, "1. be approved by DCJIS prior to execution", [], (.fact "1. be approved by DCJIS prior to execution"), .review, 290621⟩,
  -- 2. be entered into between any and all parties that will disseminate, receive, or have any access to CORI pursuant to the agreement;
  ⟨.procedure, "2. be entered into between any and all parties", (.fact "that"), .no, "disseminate, receive, or have any access to CORI pursuant to the agreement", [], (.fact "disseminate, receive, or have any access to CORI pursuant to the agreement"), .review, 290622⟩,
  -- 3. be signed by individuals with signatory authority on behalf of any and all such parties;
  ⟨.statement, "", .yes, .no, "3. be signed by individuals with signatory authority on behalf of any and all such parties;", [], (.fact "3. be signed by individuals with signatory authority on behalf of any and all such parties;"), .nonoperative, 290623⟩,
  -- 4. conform with all statutes, regulations, and policies applicable to CORI access;
  ⟨.scope, "4. conform with all statutes, regulations, and policies", .yes, .no, "CORI access", [], (.fact "CORI access"), .review, 290624⟩,
  -- and 5. describe in detail all circumstances in which CORI will be shared, including the means and media to be used, any and all security controls, all persons with access to any CORI under the agreement, the purpose of such information sharing, and the legal authority for said agreement.
  ⟨.definition, "and 5. describe in detail all circumstances in", (.fact "which CORI will be shared, including the"), .no, "and media to be used, any and all security controls, all persons with access to any CORI under the agreement, the purpose of such information sharing, and the legal authority for said agreement", [], (.fact "and media to be used, any and all security controls, all persons with access to any CORI under the agreement, the purpose of such information sharing, and the legal authority for said agreement"), .review, 290625⟩,
  -- (b) The secondary dissemination log shall record the following information for each dissemination: 1. the subject’s name;
  ⟨.duty, "The secondary dissemination log", .yes, .no, "record the following information for each dissemination: 1. the subject’s name", [], (.fact "record the following information for each dissemination: 1. the subject’s name"), .review, 290626⟩,
  -- 2. the subject’s date of birth; 3. the date and time of dissemination;
  ⟨.statement, "", .yes, .no, "2. the subject’s date of birth; 3. the date and time of dissemination;", [], (.fact "2. the subject’s date of birth; 3. the date and time of dissemination;"), .nonoperative, 290627⟩,
  -- 4. the name of the individual to whom the CORI was disseminated along with the name of the organization for which the individual works, if applicable;
  ⟨.statement, "", .yes, .no, "4. the name of the individual to whom the CORI was disseminated along with the name of the organization for which the individual works, if applicable;", [], (.fact "4. the name of the individual to whom the CORI was disseminated along with the name of the organization for which the individual works, if applicable;"), .nonoperative, 290628⟩,
  -- and 5. the specific reason for dissemination.
  ⟨.statement, "", .yes, .no, "and 5. the specific reason for dissemination.", [], (.fact "and 5. the specific reason for dissemination."), .nonoperative, 290629⟩,
  -- (3) The secondary dissemination log may be maintained electronically or on paper.
  ⟨.permission, "The secondary dissemination log", .yes, .no, "be maintained electronically or on paper", [], (.fact "be maintained electronically or on paper"), .review, 290630⟩,
  -- (4) An electronic dissemination log shall be protected in the same manner as described in 803 CMR 2.14 and 2.15.
  ⟨.duty, "An electronic dissemination log", .yes, .no, "be protected in the same manner as described in 803 CMR 2.14 and 2.15", [], (.fact "be protected in the same manner as described in 803 CMR 2.14 and 2.15"), .review, 290631⟩,
  -- (5) Each secondary dissemination log entry shall be maintained for at least seven years.
  ⟨.duty, "Each secondary dissemination log entry", .yes, .no, "be maintained for at least seven years", [⟨"at least seven years",.ge,7,1,"year"⟩], (.fact "be maintained for at least seven years"), .review, 290632⟩,
  -- (6) A secondary dissemination log shall be subject to audit by DCJIS.
  ⟨.status, "A secondary dissemination log", (.fact "subject to audit by DCJIS"), .no, "shall be", [], (.fact "shall be"), .review, 290633⟩,
  -- (7) Upon request, a requestor may provide a subject a copy of the secondary dissemination log pertaining only to dissemination of the subject’s CORI.
  ⟨.permission, "a requestor", (.fact "Upon request"), .no, "provide a subject a copy of the secondary dissemination log pertaining only to dissemination of the subject’s CORI", [], (.fact "provide a subject a copy of the secondary dissemination log pertaining only to dissemination of the subject’s CORI"), .review, 290634⟩
]
def art16159 : Article := ⟨16159,"803 CMR 2.19",art16159p0⟩

-- 803 CMR 2.20 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16160p0 : Array Rule := #[
  -- (1) Before taking adverse action against an employment applicant, volunteer applicant, employee, or volunteer, if the action is based on the subject’s CORI or any other criminal history information, then the employer or volunteer organization shall:
  ⟨.duty, "volunteer applicant, employee, or volunteer, then the employer or volunteer organization", (.both (.fact "Before taking adverse action against an employment applicant") (.fact "if the action is based on the subject’s CORI or any other criminal history information")), .no, "(1) Before taking adverse action against an employment applicant, volunteer applicant, employee, or volunteer, if the action is based on the subject’s CORI or any other criminal history information, then the employer or volunteer organization shall:", [], (.fact "(1) Before taking adverse action against an employment applicant, volunteer applicant, employee, or volunteer, if the action is based on the subject’s CORI or any other criminal history information, then the employer or volunteer organization shall:"), .review, 290635⟩,
  -- (a) comply with applicable federal and state laws and regulations;
  ⟨.statement, "", .yes, .no, "(a) comply with applicable federal and state laws and regulations;", [], (.fact "(a) comply with applicable federal and state laws and regulations;"), .nonoperative, 290636⟩,
  -- (b) notify the subject in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse employment action;
  ⟨.statement, "", .yes, .no, "(b) notify the subject in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse employment action;", [], (.fact "(b) notify the subject in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse employment action;"), .nonoperative, 290637⟩,
  -- (c) provide a copy of the subject’s CORI or criminal history information to the subject;
  ⟨.statement, "", .yes, .no, "(c) provide a copy of the subject’s CORI or criminal history information to the subject;", [], (.fact "(c) provide a copy of the subject’s CORI or criminal history information to the subject;"), .nonoperative, 290638⟩,
  -- (d) identify the source of the CORI or criminal history information;
  ⟨.statement, "", .yes, .no, "(d) identify the source of the CORI or criminal history information;", [], (.fact "(d) identify the source of the CORI or criminal history information;"), .nonoperative, 290639⟩,
  -- (e) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;
  ⟨.statement, "", .yes, .no, "(e) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;", [], (.fact "(e) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;"), .nonoperative, 290640⟩,
  -- (f) identify the information in the subject’s CORI or criminal history information that forms any basis for the potential adverse action;
  ⟨.statement, "", .yes, .no, "(f) identify the information in the subject’s CORI or criminal history information that forms any basis for the potential adverse action;", [], (.fact "(f) identify the information in the subject’s CORI or criminal history information that forms any basis for the potential adverse action;"), .nonoperative, 290641⟩,
  -- (g) provide the subject with the opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;
  ⟨.statement, "", .yes, .no, "(g) provide the subject with the opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;", [], (.fact "(g) provide the subject with the opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;"), .nonoperative, 290642⟩,
  -- (h) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of DCJIS information regarding the process for correcting CORI;
  ⟨.statement, "", .yes, .no, "(h) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of DCJIS information regarding the process for correcting CORI;", [], (.fact "(h) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of DCJIS information regarding the process for correcting CORI;"), .nonoperative, 290643⟩,
  -- and (i) document all steps taken to comply with 803 CMR 2.20.
  ⟨.statement, "", .yes, .no, "and (i) document all steps taken to comply with 803 CMR 2.20.", [], (.fact "and (i) document all steps taken to comply with 803 CMR 2.20."), .nonoperative, 290644⟩
]
def art16160 : Article := ⟨16160,"803 CMR 2.20",art16160p0⟩

-- 803 CMR 2.21 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16161p0 : Array Rule := #[
  -- (1) A governmental licensing agency shall provide a licensing applicant with information regarding an appeal process, which information and process shall include the opportunity to dispute the accuracy of the information contained in CORI or criminal history information.
  ⟨.duty, "A governmental licensing agency", .yes, .no, "provide a licensing applicant with information regarding an appeal process, which information and process shall include the opportunity to dispute the accuracy of the information contained in CORI or criminal history information", [], (.fact "provide a licensing applicant with information regarding an appeal process, which information and process shall include the opportunity to dispute the accuracy of the information contained in CORI or criminal history information"), .review, 290645⟩,
  -- (2) At the time of making a final adverse decision, including any appeals, on an application for a license, if the decision is based on the subject’s CORI or any other criminal history information, the governmental licensing agency shall:
  ⟨.duty, "At the time of making a final adverse decision, including any appeals, on an application for a license, the governmental licensing agency", (.fact "if the decision is based on the subject’s CORI or any other criminal history information"), .no, "(2) At the time of making a final adverse decision, including any appeals, on an application for a license, if the decision is based on the subject’s CORI or any other criminal history information, the governmental licensing agency shall:", [], (.fact "(2) At the time of making a final adverse decision, including any appeals, on an application for a license, if the decision is based on the subject’s CORI or any other criminal history information, the governmental licensing agency shall:"), .review, 290646⟩,
  -- (a) comply with applicable federal and state laws and regulations;
  ⟨.statement, "", .yes, .no, "(a) comply with applicable federal and state laws and regulations;", [], (.fact "(a) comply with applicable federal and state laws and regulations;"), .nonoperative, 290647⟩,
  -- (b) notify the licensing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse licensing decision;
  ⟨.statement, "", .yes, .no, "(b) notify the licensing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse licensing decision;", [], (.fact "(b) notify the licensing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse licensing decision;"), .nonoperative, 290648⟩,
  -- (c) provide a copy of the licensing applicant’s CORI or criminal history information to the licensing applicant;
  ⟨.statement, "", .yes, .no, "(c) provide a copy of the licensing applicant’s CORI or criminal history information to the licensing applicant;", [], (.fact "(c) provide a copy of the licensing applicant’s CORI or criminal history information to the licensing applicant;"), .nonoperative, 290649⟩,
  -- (d) identify the source of the CORI or criminal history information;
  ⟨.statement, "", .yes, .no, "(d) identify the source of the CORI or criminal history information;", [], (.fact "(d) identify the source of the CORI or criminal history information;"), .nonoperative, 290650⟩,
  -- (e) provide a copy of the agency’s CORI Policy, if applicable, to the subject;
  ⟨.statement, "", .yes, .no, "(e) provide a copy of the agency’s CORI Policy, if applicable, to the subject;", [], (.fact "(e) provide a copy of the agency’s CORI Policy, if applicable, to the subject;"), .nonoperative, 290651⟩,
  -- (f) identify the information in the licensing applicant’s CORI that forms any basis for the potential adverse decision;
  ⟨.statement, "", .yes, .no, "(f) identify the information in the licensing applicant’s CORI that forms any basis for the potential adverse decision;", [], (.fact "(f) identify the information in the licensing applicant’s CORI that forms any basis for the potential adverse decision;"), .nonoperative, 290652⟩,
  -- (g) when CORI is considered as a part of a potential adverse decision, provide the licensing applicant with a copy of DCJIS information regarding the process for correcting CORI;
  ⟨.statement, "", .yes, .no, "(g) when CORI is considered as a part of a potential adverse decision, provide the licensing applicant with a copy of DCJIS information regarding the process for correcting CORI;", [], (.fact "(g) when CORI is considered as a part of a potential adverse decision, provide the licensing applicant with a copy of DCJIS information regarding the process for correcting CORI;"), .nonoperative, 290653⟩,
  -- and (h) document all steps taken to comply with 803 CMR 2.21(1).
  ⟨.statement, "", .yes, .no, "and (h) document all steps taken to comply with 803 CMR 2.21(1).", [], (.fact "and (h) document all steps taken to comply with 803 CMR 2.21(1)."), .nonoperative, 290654⟩
]
def art16161 : Article := ⟨16161,"803 CMR 2.21",art16161p0⟩

-- 803 CMR 2.22 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16162p0 : Array Rule := #[
  -- (1) A requestor may utilize the services of a Consumer Reporting Agency (CRA) to request CORI for an employment or volunteer applicant, an employee or volunteer, or a licensing applicant.
  ⟨.permission, "A requestor", .yes, .no, "utilize the services of a Consumer Reporting Agency (CRA) to request CORI for an employment or volunteer applicant, an employee or volunteer, or a licensing applicant", [], (.fact "utilize the services of a Consumer Reporting Agency (CRA) to request CORI for an employment or volunteer applicant, an employee or volunteer, or a licensing applicant"), .review, 290655⟩,
  -- See 803 CMR 11.00: Consumer Reporting Agency (CRA).
  ⟨.statement, "", .yes, .no, "See 803 CMR 11.00: Consumer Reporting Agency (CRA).", [], (.fact "See 803 CMR 11.00: Consumer Reporting Agency (CRA)."), .nonoperative, 290656⟩,
  -- (a) Before a CRA can request CORI from DCJIS on a requestor’s behalf, the requestor shall: 1. register for an iCORI account and designate the CRA as an entity authorized to submit iCORI checks on the requestor’s behalf;
  ⟨.duty, "the requestor", (.fact "Before a CRA can request CORI from DCJIS on a requestor’s behalf"), .no, "1. register for an iCORI account and designate the CRA as an entity authorized to submit iCORI checks on the requestor’s behalf", [], (.fact "1. register for an iCORI account and designate the CRA as an entity authorized to submit iCORI checks on the requestor’s behalf"), .review, 290657⟩,
  -- 2. notify the subject, in writing and in a separate document consisting solely of such notice, that a consumer report may be used in the decision making process;
  ⟨.permission, "2. notify the subject, in writing and in a separate document consisting solely of such notice", (.fact "that a consumer report"), .no, "be used in the decision making process", [], (.fact "be used in the decision making process"), .review, 290658⟩,
  -- 3. obtain the subject's separate written authorization to conduct background screening before asking a CRA for the report regarding the subject.
  ⟨.statement, "", .yes, .no, "3. obtain the subject's separate written authorization to conduct background screening before asking a CRA for the report regarding the subject.", [], (.fact "3. obtain the subject's separate written authorization to conduct background screening before asking a CRA for the report regarding the subject."), .nonoperative, 290659⟩,
  -- A requestor shall not substitute the CORI Acknowledgment Form for this written authorization;
  ⟨.ban, "A requestor", .yes, .no, "substitute the CORI Acknowledgment Form for this written authorization", [], (.fact "substitute the CORI Acknowledgment Form for this written authorization"), .review, 290660⟩,
  -- and 4. obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11.
  ⟨.statement, "", .yes, .no, "and 4. obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11.", [], (.fact "and 4. obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11."), .nonoperative, 290661⟩,
  -- (b) A requestor shall also provide required information to the CRA before requesting CORI through a CRA.
  ⟨.duty, "A requestor", .yes, .no, "also provide required information to the CRA before requesting CORI through a CRA", [], (.fact "also provide required information to the CRA before requesting CORI through a CRA"), .draft, 290662⟩,
  -- 1. The requestor shall certify to the CRA that the requestor is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681.
  ⟨.duty, "1. The requestor", .yes, .no, "certify to the CRA that the requestor is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681", [], (.fact "certify to the CRA that the requestor is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681"), .review, 290663⟩,
  -- 2. The requestor shall not misuse any information in the report in violation of federal or state laws or regulations.
  ⟨.ban, "2. The requestor", .yes, .no, "misuse any information in the report in violation of federal or state laws or regulations", [], (.fact "misuse any information in the report in violation of federal or state laws or regulations"), .review, 290664⟩,
  -- 3. The requestor shall provide accurate identifying information for the subject to the CRA and the purpose for which the subject's CORI is being requested.
  ⟨.duty, "3. The requestor", (.fact "subject to the CRA and the purpose for which the subject's CORI is being requested"), .no, "provide accurate identifying information for the", [], (.fact "provide accurate identifying information for the"), .review, 290665⟩,
  -- (2) Before taking adverse action on a subject’s application based on the subject’s CORI or criminal history information, whether received from DCJIS or any other source by the CRA, the requestor shall:
  ⟨.duty, "whether received from DCJIS or any other source by the CRA, the requestor", (.fact "Before taking adverse action on a subject’s application based on the subject’s CORI or criminal history information"), .no, "(2) Before taking adverse action on a subject’s application based on the subject’s CORI or criminal history information, whether received from DCJIS or any other source by the CRA, the requestor shall:", [], (.fact "(2) Before taking adverse action on a subject’s application based on the subject’s CORI or criminal history information, whether received from DCJIS or any other source by the CRA, the requestor shall:"), .review, 290666⟩,
  -- (a) provide the subject with a pre-adverse action disclosure that includes a copy of the subject’s consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the subject in person or by telephone, by electronic communication, by fax, or by hard copy correspondence;
  ⟨.inclusion, "provide the subject with a pre-adverse action disclosure", (.fact "that"), .no, "a copy of the subject’s consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the subject in person or by telephone, by electronic communication, by fax, or by hard copy correspondence", [], (.fact "a copy of the subject’s consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the subject in person or by telephone, by electronic communication, by fax, or by hard copy correspondence"), .review, 290667⟩,
  -- (b) provide a copy of the subject’s CORI or criminal history information to the subject;
  ⟨.statement, "", .yes, .no, "(b) provide a copy of the subject’s CORI or criminal history information to the subject;", [], (.fact "(b) provide a copy of the subject’s CORI or criminal history information to the subject;"), .nonoperative, 290668⟩,
  -- (c) identify the source of the CORI or criminal history information;
  ⟨.statement, "", .yes, .no, "(c) identify the source of the CORI or criminal history information;", [], (.fact "(c) identify the source of the CORI or criminal history information;"), .nonoperative, 290669⟩,
  -- (d) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;
  ⟨.statement, "", .yes, .no, "(d) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;", [], (.fact "(d) provide a copy of the requestor’s CORI Policy, if applicable, to the subject;"), .nonoperative, 290670⟩,
  -- (e) identify the information in the subject’s CORI that forms any basis for the potential adverse decision;
  ⟨.statement, "", .yes, .no, "(e) identify the information in the subject’s CORI that forms any basis for the potential adverse decision;", [], (.fact "(e) identify the information in the subject’s CORI that forms any basis for the potential adverse decision;"), .nonoperative, 290671⟩,
  -- (f) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;
  ⟨.statement, "", .yes, .no, "(f) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;", [], (.fact "(f) provide the subject with an opportunity to dispute the accuracy of the information contained in the CORI or criminal history information;"), .nonoperative, 290672⟩,
  -- (g) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of the DCJIS information regarding the process for correcting a criminal record;
  ⟨.statement, "", .yes, .no, "(g) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of the DCJIS information regarding the process for correcting a criminal record;", [], (.fact "(g) when CORI is considered as a part of a potential adverse action, provide the subject with a copy of the DCJIS information regarding the process for correcting a criminal record;"), .nonoperative, 290673⟩,
  -- and (h) document all steps taken to comply with 803 CMR 2.22(2).
  ⟨.statement, "", .yes, .no, "and (h) document all steps taken to comply with 803 CMR 2.22(2).", [], (.fact "and (h) document all steps taken to comply with 803 CMR 2.22(2)."), .nonoperative, 290674⟩
]
def art16162 : Article := ⟨16162,"803 CMR 2.22",art16162p0⟩

-- 803 CMR 2.23 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16163p0 : Array Rule := #[
  -- (1) Any and all requests for CORI are subject to audit at any time by DCJIS.
  ⟨.scope, "Any and all requests for CORI", .yes, .no, "audit at any time by DCJIS", [], (.fact "audit at any time by DCJIS"), .review, 290675⟩,
  -- (2) Each requestor who requests CORI shall respond to, cooperate with, and participate in audits conducted by DCJIS.
  ⟨.duty, "Each requestor", (.fact "who requests CORI"), .no, "respond to, cooperate with, and participate in audits conducted by DCJIS", [], (.fact "respond to, cooperate with, and participate in audits conducted by DCJIS"), .review, 290676⟩,
  -- (a) Failure to respond to, cooperate with, or participate in an audit may result in immediate revocation of CORI access.
  ⟨.permission, "Failure to respond to, cooperate with, or participate in an audit", .yes, .no, "result in immediate revocation of CORI access", [], (.fact "result in immediate revocation of CORI access"), .draft, 290677⟩,
  -- (b) If CORI access is revoked for failure respond to, cooperate with, or participate in a DCJIS audit, the requestor shall not obtain CORI through a CRA.
  ⟨.ban, "cooperate with, or participate in a DCJIS audit, the requestor", (.fact "If CORI access is revoked for failure respond to"), .no, "obtain CORI through a CRA", [], (.fact "obtain CORI through a CRA"), .review, 290678⟩,
  -- (c) DCJIS may restore CORI access upon completion of its audit.
  ⟨.permission, "DCJIS", (.fact "upon completion of its audit"), .no, "restore CORI access", [], (.fact "restore CORI access"), .draft, 290679⟩,
  -- (d) DCJIS may also initiate a complaint with the CRRB against any requestor for failure respond to, cooperate with, or participate in an audit.
  ⟨.permission, "DCJIS", .yes, .no, "also initiate a complaint with the CRRB against any requestor for failure respond to, cooperate with, or participate in an audit", [], (.fact "also initiate a complaint with the CRRB against any requestor for failure respond to, cooperate with, or participate in an audit"), .review, 290680⟩,
  -- (3) During a DCJIS audit, the requestor shall provide, or allow DCJIS staff to inspect, certain CORI-related documents including, but not limited to:
  ⟨.duty, "the requestor", (.fact "During a DCJIS audit"), .no, "provide, or allow DCJIS staff to inspect, certain CORI-related documents including, but not limited to", [], (.fact "provide, or allow DCJIS staff to inspect, certain CORI-related documents including, but not limited to"), .review, 290681⟩,
  -- (a) CORI Acknowledgment Forms; (b) secondary dissemination logs;
  ⟨.statement, "", .yes, .no, "(a) CORI Acknowledgment Forms; (b) secondary dissemination logs;", [], (.fact "(a) CORI Acknowledgment Forms; (b) secondary dissemination logs;"), .nonoperative, 290682⟩,
  -- (c) the organization’s CORI Policy, if applicable;
  ⟨.statement, "", .yes, .no, "(c) the organization’s CORI Policy, if applicable;", [], (.fact "(c) the organization’s CORI Policy, if applicable;"), .nonoperative, 290683⟩,
  -- and (d) documentation of any adverse decisions based on CORI.
  ⟨.statement, "", .yes, .no, "and (d) documentation of any adverse decisions based on CORI.", [], (.fact "and (d) documentation of any adverse decisions based on CORI."), .nonoperative, 290684⟩,
  -- (4) During an audit, DCJIS staff shall assess the requestor’s compliance with statutory and regulatory requirements including, but not limited to:
  ⟨.duty, "DCJIS staff", (.fact "During an audit"), .no, "assess the requestor’s compliance with statutory and regulatory requirements including, but not limited to", [], (.fact "assess the requestor’s compliance with statutory and regulatory requirements including, but not limited to"), .review, 290685⟩,
  -- (a) whether the requestor properly registered for the appropriate level of CORI access and provided correct registration information;
  ⟨.statement, "", .yes, .no, "(a) whether the requestor properly registered for the appropriate level of CORI access and provided correct registration information;", [], (.fact "(a) whether the requestor properly registered for the appropriate level of CORI access and provided correct registration information;"), .nonoperative, 290686⟩,
  -- (b) whether the requestor is properly completing and retaining CORI Acknowledgment Forms;
  ⟨.statement, "", .yes, .no, "(b) whether the requestor is properly completing and retaining CORI Acknowledgment Forms;", [], (.fact "(b) whether the requestor is properly completing and retaining CORI Acknowledgment Forms;"), .nonoperative, 290687⟩,
  -- (c) whether the requestor is requesting CORI in compliance with 803 CMR 2.00;
  ⟨.statement, "", .yes, .no, "(c) whether the requestor is requesting CORI in compliance with 803 CMR 2.00;", [], (.fact "(c) whether the requestor is requesting CORI in compliance with 803 CMR 2.00;"), .nonoperative, 290688⟩,
  -- (d) whether the requestor is properly storing and safeguarding CORI;
  ⟨.statement, "", .yes, .no, "(d) whether the requestor is properly storing and safeguarding CORI;", [], (.fact "(d) whether the requestor is properly storing and safeguarding CORI;"), .nonoperative, 290689⟩,
  -- (e) whether the requestor is properly maintaining a secondary dissemination log;
  ⟨.statement, "", .yes, .no, "(e) whether the requestor is properly maintaining a secondary dissemination log;", [], (.fact "(e) whether the requestor is properly maintaining a secondary dissemination log;"), .nonoperative, 290690⟩,
  -- (f) whether the requestor is screening only those individuals permitted by law;
  ⟨.statement, "", .yes, .no, "(f) whether the requestor is screening only those individuals permitted by law;", [], (.fact "(f) whether the requestor is screening only those individuals permitted by law;"), .nonoperative, 290691⟩,
  -- and (g) whether the requestor has a CORI policy that complies with DCJIS requirements.
  ⟨.statement, "", .yes, .no, "and (g) whether the requestor has a CORI policy that complies with DCJIS requirements.", [], (.fact "and (g) whether the requestor has a CORI policy that complies with DCJIS requirements."), .nonoperative, 290692⟩,
  -- (5) Audit Results May Be Published.
  ⟨.permission, "Audit Results", .yes, .no, "Be Published", [], (.fact "Be Published"), .review, 290693⟩,
  -- (6) If DCJIS staff determine that the requestor is not in compliance with statutory or regulatory CORI requirements, DCJIS may:
  ⟨.permission, "DCJIS", (.fact "If DCJIS staff determine that the requestor is not in compliance with statutory or regulatory CORI requirements"), .no, "(6) If DCJIS staff determine that the requestor is not in compliance with statutory or regulatory CORI requirements, DCJIS may:", [], (.fact "(6) If DCJIS staff determine that the requestor is not in compliance with statutory or regulatory CORI requirements, DCJIS may:"), .review, 290694⟩,
  -- (a) initiate a complaint against the organization with the CRRB;
  ⟨.statement, "", .yes, .no, "(a) initiate a complaint against the organization with the CRRB;", [], (.fact "(a) initiate a complaint against the organization with the CRRB;"), .nonoperative, 290695⟩,
  -- (b) refer the audit results to state or federal law enforcement agencies for criminal investigation;
  ⟨.statement, "", .yes, .no, "(b) refer the audit results to state or federal law enforcement agencies for criminal investigation;", [], (.fact "(b) refer the audit results to state or federal law enforcement agencies for criminal investigation;"), .nonoperative, 290696⟩,
  -- and/or (c) enter into a consent agreement with the requestor whereby the requestor agrees to certain audit findings and, in lieu of further proceedings, agrees to resolve audit findings by paying a fine and/or accepting conditions on access to CORI.
  ⟨.procedure, "and/or (c) enter into a consent agreement with the requestor whereby the requestor", .yes, .no, "certain audit findings and, in lieu of further proceedings, agrees to resolve audit findings by paying a fine and/or accepting conditions on access to CORI", [], (.fact "certain audit findings and, in lieu of further proceedings, agrees to resolve audit findings by paying a fine and/or accepting conditions on access to CORI"), .review, 290697⟩,
  -- (7) Pursuant to its authority and responsibilities in M.G.L. c. 6, §§ 167A and 172, if DCJIS detects a possible violation or breach of security associated with an iCORI account, it may immediately deactivate that account pending further investigation and take appropriate action to ensure the security and confidentiality of CORI data.
  ⟨.permission, "Pursuant to its authority and responsibilities in M.G.L. c. 6, §§ 167A and 172, it", (.fact "if DCJIS detects a possible violation or breach of security associated with an iCORI account"), .no, "immediately deactivate that account pending further investigation and take appropriate action to ensure the security and confidentiality of CORI data", [], (.fact "immediately deactivate that account pending further investigation and take appropriate action to ensure the security and confidentiality of CORI data"), .review, 290698⟩
]
def art16163 : Article := ⟨16163,"803 CMR 2.23",art16163p0⟩

-- 803 CMR 2.24 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16164p0 : Array Rule := #[
  -- (1) A requestor shall not request an individual’s CORI before obtaining that individual’s authorization, except when requesting Open Access CORI.
  ⟨.ban, "A requestor", .yes, (.fact "except when requesting Open Access CORI"), "request an individual’s CORI before obtaining that individual’s authorization", [], (.fact "request an individual’s CORI before obtaining that individual’s authorization"), .review, 290699⟩,
  -- This prohibition does not apply to a request by a criminal justice agency made for an authorized criminal justice purpose.
  ⟨.exceptionRule, "This prohibition", .yes, .no, "a request by a criminal justice agency made for an authorized criminal justice purpose", [], (.fact "a request by a criminal justice agency made for an authorized criminal justice purpose"), .draft, 290700⟩,
  -- (2) Restrictions on access to and dissemination of an individual’s CORI shall terminate upon the individual’s death.
  ⟨.duty, "Restrictions on access to and dissemination of an individual’s CORI", (.fact "upon the individual’s death"), .no, "terminate", [], (.fact "terminate"), .review, 290701⟩,
  -- Upon request, and with a valid death certificate or reasonable proof of death as determined by DCJIS, any person or entity may access a deceased individual’s entire CORI.
  ⟨.permission, "and with a valid death certificate or reasonable proof of death as determined by DCJIS, any person or entity", (.fact "Upon request"), .no, "access a deceased individual’s entire CORI", [], (.fact "access a deceased individual’s entire CORI"), .review, 290702⟩
]
def art16164 : Article := ⟨16164,"803 CMR 2.24",art16164p0⟩

-- 803 CMR 2.25 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16165p0 : Array Rule := #[
  -- (1) A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies.
  ⟨.statement, "", .yes, .no, "(1) A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies.", [], (.fact "(1) A self-audit is a report of all CORI requests made on the requesting individual through the iCORI system apart from those made by criminal justice agencies."), .nonoperative, 290703⟩,
  -- A self-audit may be requested at any time.
  ⟨.permission, "A self-audit", .yes, .no, "be requested at any time", [], (.fact "be requested at any time"), .review, 290704⟩,
  -- (2) A self-audit may only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf.
  ⟨.permission, "A self-audit", .yes, .no, "only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf", [], (.fact "only be requested by the subject individual or the subject individual’s legally designated representative or attorney on his or her behalf"), .review, 290705⟩,
  -- Requesting a self-audit under other circumstances, such as an attempt to obtain another person’s personal information, is a violation of M.G.L. c. 6, § 178.
  ⟨.statement, "", .yes, .no, "Requesting a self-audit under other circumstances, such as an attempt to obtain another person’s personal information, is a violation of M.G.L. c. 6, § 178.", [], (.fact "Requesting a self-audit under other circumstances, such as an attempt to obtain another person’s personal information, is a violation of M.G.L. c. 6, § 178."), .nonoperative, 290706⟩,
  -- (3) To obtain a self-audit, an individual may register for an iCORI account.
  ⟨.permission, "To obtain a self-audit, an individual", .yes, .no, "register for an iCORI account", [], (.fact "register for an iCORI account"), .draft, 290707⟩,
  -- A self-audit may also be requested from DCJIS via mail using a request form developed by DCJIS.
  ⟨.permission, "A self-audit", .yes, .no, "also be requested from DCJIS via mail using a request form developed by DCJIS", [], (.fact "also be requested from DCJIS via mail using a request form developed by DCJIS"), .draft, 290708⟩,
  -- (4) All self-audit requests submitted by mail shall be notarized.
  ⟨.duty, "All self-audit requests submitted by mail", .yes, .no, "be notarized", [], (.fact "be notarized"), .review, 290709⟩,
  -- (5) An individual may request one free self-audit every 90 days.
  ⟨.permission, "An individual", .yes, .no, "request one free self-audit every 90 days", [], (.fact "request one free self-audit every 90 days"), .review, 290710⟩,
  -- A fee will be charged for any subsequent self-audit requests made during any 90-day period.
  ⟨.procedure, "A fee", .yes, .no, "be charged for any subsequent self-audit requests made during any 90-day period", [], (.fact "be charged for any subsequent self-audit requests made during any 90-day period"), .review, 290711⟩,
  -- (6) A self-audit is not a public record.
  ⟨.statement, "", .yes, .no, "(6) A self-audit is not a public record.", [], (.fact "(6) A self-audit is not a public record."), .nonoperative, 290712⟩
]
def art16165 : Article := ⟨16165,"803 CMR 2.25",art16165p0⟩

-- 803 CMR 2.26 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16166p0 : Array Rule := #[
  -- (1) An individual may file a complaint with DCJIS regarding inaccurate information on his or her CORI using the process established by DCJIS.
  ⟨.permission, "An individual", .yes, .no, "file a complaint with DCJIS regarding inaccurate information on his or her CORI using the process established by DCJIS", [], (.fact "file a complaint with DCJIS regarding inaccurate information on his or her CORI using the process established by DCJIS"), .review, 290713⟩,
  -- (2) DCJIS does not have authority to amend any records of the Trial Court.
  ⟨.permission, "DCJIS does not", .yes, .no, "amend any records of the Trial Court", [], (.fact "amend any records of the Trial Court"), .review, 290714⟩,
  -- In responding to a complaint of inaccurate CORI, DCJIS may refer the complaining subject to the appropriate agency with authority to remedy the complaint.
  ⟨.permission, "In responding to a complaint of inaccurate CORI, DCJIS", (.fact "subject to the appropriate agency with authority to remedy the complaint"), .no, "refer the complaining", [], (.fact "refer the complaining"), .review, 290715⟩
]
def art16166 : Article := ⟨16166,"803 CMR 2.26",art16166p0⟩

-- 803 CMR 2.27 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16167p0 : Array Rule := #[
  -- (1) A complaint may be filed with DCJIS for any violation(s) of the CORI laws and regulations including, but not limited to:
  ⟨.permission, "A complaint", .yes, .no, "be filed with DCJIS for any violation(s) of the CORI laws and regulations including, but not limited to", [], (.fact "be filed with DCJIS for any violation(s) of the CORI laws and regulations including, but not limited to"), .review, 290716⟩,
  -- (a) improper access to or dissemination of CORI;
  ⟨.statement, "", .yes, .no, "(a) improper access to or dissemination of CORI;", [], (.fact "(a) improper access to or dissemination of CORI;"), .nonoperative, 290717⟩,
  -- and (b) failure of a person to follow regulations, including 803 CMR 2.00, 803 CMR 5.00: Criminal Offender Record Information (CORI) - Housing, and 803 CMR 11.00: Consumer Reporting Agency (CRA).
  ⟨.statement, "", .yes, .no, "and (b) failure of a person to follow regulations, including 803 CMR 2.00, 803 CMR 5.00: Criminal Offender Record Information (CORI) - Housing, and 803 CMR 11.00: Consumer Reporting Agency (CRA).", [], (.fact "and (b) failure of a person to follow regulations, including 803 CMR 2.00, 803 CMR 5.00: Criminal Offender Record Information (CORI) - Housing, and 803 CMR 11.00: Consumer Reporting Agency (CRA)."), .nonoperative, 290718⟩,
  -- (2) DCJIS shall screen all complaints to determine whether there is sufficient information to investigate the alleged violation.
  ⟨.duty, "DCJIS", .yes, .no, "screen all complaints to determine whether there is sufficient information to investigate the alleged violation", [], (.fact "screen all complaints to determine whether there is sufficient information to investigate the alleged violation"), .draft, 290719⟩,
  -- (a) The complaint shall be signed by the complaining witness.
  ⟨.duty, "The complaint", .yes, .no, "be signed by the complaining witness", [], (.fact "be signed by the complaining witness"), .review, 290720⟩,
  -- If the complaining witness is an entity rather than an individual, then the complaint shall be signed on behalf of the complaining witness by the individual with most knowledge of the relevant facts.
  ⟨.duty, "then the complaint", (.fact "If the complaining witness is an entity rather than an individual"), .no, "be signed on behalf of the complaining witness by the individual with most knowledge of the relevant facts", [], (.fact "be signed on behalf of the complaining witness by the individual with most knowledge of the relevant facts"), .review, 290721⟩,
  -- (b) Complaints regarding improper access to CORI or improper dissemination of CORI shall state the complaining witness’s beliefs as to the following: 1. what CORI specifically was improperly accessed and/or disseminated;
  ⟨.duty, "Complaints regarding improper access to CORI or improper dissemination of CORI", .yes, .no, "state the complaining witness’s beliefs as to the following: 1. what CORI specifically was improperly accessed and/or disseminated", [], (.fact "state the complaining witness’s beliefs as to the following: 1. what CORI specifically was improperly accessed and/or disseminated"), .review, 290722⟩,
  -- 2. by whom the relevant CORI was accessed and/or disseminated and when;
  ⟨.statement, "", .yes, .no, "2. by whom the relevant CORI was accessed and/or disseminated and when;", [], (.fact "2. by whom the relevant CORI was accessed and/or disseminated and when;"), .nonoperative, 290723⟩,
  -- 3. a reasonable time period within which the complaining witness believes the CORI was improperly accessed and/or disseminated;
  ⟨.statement, "", .yes, .no, "3. a reasonable time period within which the complaining witness believes the CORI was improperly accessed and/or disseminated;", [], (.fact "3. a reasonable time period within which the complaining witness believes the CORI was improperly accessed and/or disseminated;"), .nonoperative, 290724⟩,
  -- and 4. a description of any relevant circumstances surrounding the alleged improper access and/or dissemination.
  ⟨.statement, "", .yes, .no, "and 4. a description of any relevant circumstances surrounding the alleged improper access and/or dissemination.", [], (.fact "and 4. a description of any relevant circumstances surrounding the alleged improper access and/or dissemination."), .nonoperative, 290725⟩,
  -- (c) DCJIS may request additional information from the complaining witness, including the production of books, records, or documents, and failure to cooperate with such a request is grounds for concluding that the complaint is not supported by sufficient information.
  ⟨.permission, "DCJIS", .yes, .no, "request additional information from the complaining witness, including the production of books, records, or documents, and failure to cooperate with such a request is grounds for concluding that the complaint is not supported by sufficient information", [], (.fact "request additional information from the complaining witness, including the production of books, records, or documents, and failure to cooperate with such a request is grounds for concluding that the complaint is not supported by sufficient information"), .review, 290726⟩,
  -- (3) After investigation, if DCJIS determines that there is sufficient information to support the complaint, then it shall present an investigation report to the CRRB to determine next steps, including whether a show cause order should be issued against any party.
  ⟨.duty, "then it", (.both (.fact "After investigation") (.fact "if DCJIS determines that there is sufficient information to support the complaint")), .no, "present an investigation report to the CRRB to determine next steps, including whether a show cause order should be issued against any party", [], (.fact "present an investigation report to the CRRB to determine next steps, including whether a show cause order should be issued against any party"), .review, 290727⟩,
  -- (a) If the CRRB issues a show cause order, DCJIS shall send the order by first class mail to any party affected by the order, and DCJIS shall provide any such parties with an opportunity and reasonable timeframe to respond to the order.
  ⟨.duty, "DCJIS", (.fact "If the CRRB issues a show cause order"), .no, "send the order by first class mail to any party affected by the order, and DCJIS shall provide any such parties with an opportunity and reasonable timeframe to respond to the order", [], (.fact "send the order by first class mail to any party affected by the order, and DCJIS shall provide any such parties with an opportunity and reasonable timeframe to respond to the order"), .review, 290728⟩,
  -- DCJIS may extend a party’s deadline to respond upon the reasonable request of a party.
  ⟨.permission, "DCJIS", (.fact "upon the reasonable request of a party"), .no, "extend a party’s deadline to respond", [], (.fact "extend a party’s deadline to respond"), .draft, 290729⟩,
  -- (b) Upon receipt of responses from the parties affected by the order, or upon the passage of the timeframes set by DCJIS, DCJIS may schedule either a CORI complaint hearing before a subcommittee of the CRRB or a CORI complaint conference before a complaint hearing officer.
  ⟨.permission, "or DCJIS", (.both (.fact "Upon receipt of responses from the parties affected by the order") (.fact "upon the passage of the timeframes set by DCJIS")), .no, "schedule either a CORI complaint hearing before a subcommittee of the CRRB or a CORI complaint conference before a complaint hearing officer", [], (.fact "schedule either a CORI complaint hearing before a subcommittee of the CRRB or a CORI complaint conference before a complaint hearing officer"), .review, 290730⟩,
  -- Whether a complaint goes to hearing or conference shall be determined with regard to the complexity of the complaint.
  ⟨.duty, "Whether a complaint goes to hearing or conference", .yes, .no, "be determined with regard to the complexity of the complaint", [], (.fact "be determined with regard to the complexity of the complaint"), .review, 290731⟩,
  -- (c) With regard to a particular complaint, all complaining witnesses and respondents (individually, a “party” and collectively, “parties”) shall receive at least 30 days notice of the scheduled date, time, and place of the hearing or conference from DCJIS by electronic communication or by first class mail.
  ⟨.duty, "With regard to a particular complaint, all complaining witnesses and respondents (individually, a “party” and collectively, “parties”)", .yes, .no, "receive at least 30 days notice of the scheduled date, time, and place of the hearing or conference from DCJIS by electronic communication or by first class mail", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "receive at least 30 days notice of the scheduled date, time, and place of the hearing or conference from DCJIS by electronic communication or by first class mail"), .review, 290732⟩,
  -- (d) Each party shall also receive a complaint packet that contains a copy of the complaint, any response, and any other additional relevant information obtained by DCJIS.
  ⟨.duty, "Each party", .yes, .no, "also receive a complaint packet that contains a copy of the complaint, any response, and any other additional relevant information obtained by DCJIS", [], (.fact "also receive a complaint packet that contains a copy of the complaint, any response, and any other additional relevant information obtained by DCJIS"), .review, 290733⟩,
  -- (e) Before the conference or hearing, DCJIS shall issue notices and summonses to compel attendance of all parties.
  ⟨.duty, "DCJIS", (.fact "Before the conference or hearing"), .no, "issue notices and summonses to compel attendance of all parties", [], (.fact "issue notices and summonses to compel attendance of all parties"), .review, 290734⟩,
  -- DCJIS may issue additional notices and summonses to compel the attendance of witnesses and to require the production of books, records, or documents.
  ⟨.permission, "DCJIS", .yes, .no, "issue additional notices and summonses to compel the attendance of witnesses and to require the production of books, records, or documents", [], (.fact "issue additional notices and summonses to compel the attendance of witnesses and to require the production of books, records, or documents"), .review, 290735⟩,
  -- (f) Prior to the conference or hearing, any party may request that a summons be issued to secure the attendance of an in-state witness.
  ⟨.permission, "Prior to the conference or hearing, any party", .yes, .no, "request that a summons be issued to secure the attendance of an in-state witness", [], (.fact "request that a summons be issued to secure the attendance of an in-state witness"), .draft, 290736⟩,
  -- 1. At least 21 days prior to the conference or hearing, the party requesting a summons shall provide, in writing, the name and address of the witness along with an explanation as to why a requested witness’s testimony is relevant to the proceeding.
  ⟨.duty, "1. At least 21 days prior to the conference or hearing, the party requesting a summons", .yes, .no, "provide, in writing, the name and address of the witness along with an explanation as to why a requested witness’s testimony is relevant to the proceeding", [⟨"At least 21 days",.ge,21,1,"day"⟩], (.fact "provide, in writing, the name and address of the witness along with an explanation as to why a requested witness’s testimony is relevant to the proceeding"), .review, 290737⟩,
  -- 2. Upon receipt of this information, should the complaint hearing officer or subcommittee chairperson determine testimony of the requested witness is not relevant, the party's request for a witness summons may be denied.
  ⟨.permission, "2. should the complaint hearing officer or subcommittee chairperson determine testimony of the requested witness is not relevant, the party's request for a witness summons", (.fact "Upon receipt of this information"), .no, "be denied", [], (.fact "be denied"), .review, 290738⟩,
  -- (g) Prior to a conference or hearing, the respondent may enter into a consent agreement regarding the alleged violation and agree to pay a civil penalty and/or agree to any other sanctions as issued by the CRRB.
  ⟨.permission, "Prior to a conference or hearing, the respondent", .yes, .no, "enter into a consent agreement regarding the alleged violation and agree to pay a civil penalty and/or agree to any other sanctions as issued by the CRRB", [], (.fact "enter into a consent agreement regarding the alleged violation and agree to pay a civil penalty and/or agree to any other sanctions as issued by the CRRB"), .review, 290739⟩
]
def art16167p1 : Array Rule := #[
  -- (4) The complaint conference or hearing shall be an adjudicatory hearing that takes place before a complaint hearing officer or CRRB Subcommittee.
  ⟨.construction, "The complaint conference or hearing", .yes, .no, "be an adjudicatory hearing that takes place before a complaint hearing officer or CRRB Subcommittee", [], (.fact "be an adjudicatory hearing that takes place before a complaint hearing officer or CRRB Subcommittee"), .review, 290740⟩,
  -- The hearing officer or CRRB Subcommittee will conduct the conference or hearing and determine its course, including the order and manner in which the parties may offer information.
  ⟨.permission, "The hearing officer or CRRB Subcommittee will conduct the conference or hearing and determine its course, including the order and manner in", (.fact "which the parties"), .no, "offer information", [], (.fact "offer information"), .review, 290741⟩,
  -- Depending on the subject matter, complaint conferences/hearings maybe open to the public.
  ⟨.statement, "", .yes, .no, "Depending on the subject matter, complaint conferences/hearings maybe open to the public.", [], (.fact "Depending on the subject matter, complaint conferences/hearings maybe open to the public."), .nonoperative, 290742⟩,
  -- (a) Oaths shall be administered to the parties, all relevant issues shall be considered, and all evidence determined necessary to decide the issues raised in the complaint and the response will be requested, received, and made part of the conference or hearing record.
  ⟨.duty, "Oaths", .yes, .no, "be administered to the parties, all relevant issues shall be considered, and all evidence determined necessary to decide the issues raised in the complaint and the response will be requested, received, and made part of the conference or hearing record", [], (.fact "be administered to the parties, all relevant issues shall be considered, and all evidence determined necessary to decide the issues raised in the complaint and the response will be requested, received, and made part of the conference or hearing record"), .review, 290743⟩,
  -- (b) All CORI complaint conferences and hearings shall be subject to the provisions of M.G.L. c. 30A, which governs adjudicatory hearing procedures.
  ⟨.status, "All CORI complaint conferences and hearings", (.fact "subject to the provisions of M.G.L. c. 30A, which governs adjudicatory hearing procedures"), .no, "shall be", [], (.fact "shall be"), .review, 290744⟩,
  -- (c) All CORI complaint conferences and hearings shall be subject to the informal rules of adjudicatory procedure under 801 CMR 1.02: Informal/Fair Hearing Rules.
  ⟨.status, "All CORI complaint conferences and hearings", (.fact "subject to the informal rules of adjudicatory procedure under 801 CMR 1.02: Informal/Fair Hearing Rules"), .no, "shall be", [], (.fact "shall be"), .review, 290745⟩,
  -- (d) All complaint conferences and hearings shall be electronically recorded.
  ⟨.duty, "All complaint conferences and hearings", .yes, .no, "be electronically recorded", [], (.fact "be electronically recorded"), .review, 290746⟩,
  -- (e) At complaint conferences and hearings, the complaining witness and the respondent may present testimony and evidence on their own behalf.
  ⟨.permission, "At complaint conferences and hearings, the complaining witness and the respondent", .yes, .no, "present testimony and evidence on their own behalf", [], (.fact "present testimony and evidence on their own behalf"), .review, 290747⟩,
  -- (f) Following a complaint conference, the complaint hearing officer shall issue a recommendation on which the CRRB shall vote at its next formal meeting.
  ⟨.duty, "Following a complaint conference, the complaint hearing officer", .yes, .no, "issue a recommendation on which the CRRB shall vote at its next formal meeting", [], (.fact "issue a recommendation on which the CRRB shall vote at its next formal meeting"), .review, 290748⟩,
  -- Board findings and orders may be publicly posted.
  ⟨.permission, "Board findings and orders", .yes, .no, "be publicly posted", [], (.fact "be publicly posted"), .review, 290749⟩,
  -- All identifying information of the complaining witness shall be redacted prior to such posting.
  ⟨.duty, "All identifying information of the complaining witness", .yes, .no, "be redacted prior to such posting", [], (.fact "be redacted prior to such posting"), .review, 290750⟩,
  -- (g) Following a complaint hearing, the subcommittee shall issue a written “Decision and Order” stating whether there was a violation of the CORI law or 803 CMR 2.00, what civil penalty, if any, and what sanctions, if any, will be imposed.
  ⟨.duty, "Following a complaint hearing, the subcommittee", (.fact "if any, and what sanctions, if any, will be imposed"), .no, "issue a written “Decision and Order” stating whether there was a violation of the CORI law or 803 CMR 2.00, what civil penalty", [], (.fact "issue a written “Decision and Order” stating whether there was a violation of the CORI law or 803 CMR 2.00, what civil penalty"), .review, 290751⟩,
  -- All identifying information of the complaining witness shall be redacted prior to such posting.
  ⟨.duty, "All identifying information of the complaining witness", .yes, .no, "be redacted prior to such posting", [], (.fact "be redacted prior to such posting"), .review, 290752⟩,
  -- (5) If any individual involved in a conference or hearing is speech impaired, hearing impaired, or cannot speak or understand the English language, that individual shall be entitled to have translation services present at the conference or hearing.
  ⟨.ban, "hearing impaired, or", (.fact "If any individual involved in a conference or hearing is speech impaired"), .no, "speak or understand the English language, that individual shall be entitled to have translation services present at the conference or hearing", [], (.fact "speak or understand the English language, that individual shall be entitled to have translation services present at the conference or hearing"), .review, 290753⟩,
  -- (a) In order to obtain the services of a translator, the individual shall notify DCJIS upon the filing of a complaint, upon providing a complaint response, or at least 15 days prior to the hearing or conference.
  ⟨.duty, "In order to obtain the services of a translator, the individual", (.fact "upon the filing of a complaint, upon providing a complaint response, or at least 15 days prior to the hearing or conference"), .no, "notify DCJIS", [⟨"at least 15 days",.ge,15,1,"day"⟩], (.fact "notify DCJIS"), .review, 290754⟩,
  -- (b) Any person may also provide a translator.
  ⟨.permission, "Any person", .yes, .no, "also provide a translator", [], (.fact "also provide a translator"), .draft, 290755⟩,
  -- If a person chooses to provide a translator, the person shall notify DCJIS as soon as reasonably possible prior to the conference or hearing.
  ⟨.duty, "the person", (.fact "If a person chooses to provide a translator"), .no, "notify DCJIS as soon as reasonably possible prior to the conference or hearing", [], (.fact "notify DCJIS as soon as reasonably possible prior to the conference or hearing"), .review, 290756⟩,
  -- At that time, the person shall provide the qualifications of the translator to DCJIS, which shall approve the translator prior to the conference or hearing.
  ⟨.duty, "At", (.fact "that time, the person"), .no, "provide the qualifications of the translator to DCJIS, which shall approve the translator prior to the conference or hearing", [], (.fact "provide the qualifications of the translator to DCJIS, which shall approve the translator prior to the conference or hearing"), .review, 290757⟩,
  -- (c) If an individual requests a translator pursuant to 803 CMR 2.00, DCJIS shall arrange for the services of such a translator and shall notify the complaining witness and respondent of the identity of the translator within a reasonable amount of time prior to the conference or hearing.
  ⟨.duty, "DCJIS", (.fact "If an individual requests a translator pursuant to 803 CMR 2.00"), .no, "arrange for the services of such a translator and shall notify the complaining witness and respondent of the identity of the translator within a reasonable amount of time prior to the conference or hearing", [], (.both (.fact "arrange for the services of such a translator") (.fact "notify the complaining witness and respondent of the identity of the translator within a reasonable amount of time prior to the conference or hearing")), .review, 290758⟩,
  -- (d) The CRRB may order any person failing to appear after a request for translation services to pay the costs of the translator.
  ⟨.permission, "The CRRB", .yes, .no, "order any person failing to appear after a request for translation services to pay the costs of the translator", [], (.fact "order any person failing to appear after a request for translation services to pay the costs of the translator"), .draft, 290759⟩
]
def art16167 : Article := ⟨16167,"803 CMR 2.27",(art16167p0 ++ art16167p1)⟩

-- 803 CMR 2.28 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16168p0 : Array Rule := #[
  -- (1) The CRRB is an 18-member Board, created pursuant to M.G.L. c. 6, § 168(a), that shall meet regularly to review complaints and investigate incidents involving allegations of statutory and regulatory CORI violations.
  ⟨.duty, "The CRRB is an 18-member Board, created pursuant to M.G.L. c. 6, § 168(a)", (.fact "that"), .no, "meet regularly to review complaints and investigate incidents involving allegations of statutory and regulatory CORI violations", [], (.fact "meet regularly to review complaints and investigate incidents involving allegations of statutory and regulatory CORI violations"), .review, 290760⟩,
  -- (2) The CRRB shall be consulted concerning the adoption of rules and regulations for the implementation, administration, and enforcement of M.G.L. c. 6, §§ 168 through 178A, and the collection, storage, access, dissemination, content, organization, and use of criminal offender record information by requestors.
  ⟨.duty, "The CRRB", .yes, .no, "be consulted concerning the adoption of rules and regulations for the implementation, administration, and enforcement of M.G.L. c. 6, §§ 168 through 178A, and the collection, storage, access, dissemination, content, organization, and use of criminal offender record information by requestors", [], (.fact "be consulted concerning the adoption of rules and regulations for the implementation, administration, and enforcement of M.G.L. c. 6, §§ 168 through 178A, and the collection, storage, access, dissemination, content, organization, and use of criminal offender record information by requestors"), .review, 290761⟩,
  -- (3) CRRB shall have the authority to:
  ⟨.duty, "CRRB", .yes, .no, "have the authority to", [], (.fact "have the authority to"), .review, 290762⟩,
  -- (a) dismiss a CORI complaint; (b) appoint a CRRB member, three-member subcommittee, or hearing officer to conduct hearings or conferences of CORI violation complaints;
  ⟨.statement, "", .yes, .no, "(a) dismiss a CORI complaint; (b) appoint a CRRB member, three-member subcommittee, or hearing officer to conduct hearings or conferences of CORI violation complaints;", [], (.fact "(a) dismiss a CORI complaint; (b) appoint a CRRB member, three-member subcommittee, or hearing officer to conduct hearings or conferences of CORI violation complaints;"), .nonoperative, 290763⟩,
  -- (c) issue summonses to compel the attendance of witnesses and require their testimony at hearings or conferences;
  ⟨.statement, "", .yes, .no, "(c) issue summonses to compel the attendance of witnesses and require their testimony at hearings or conferences;", [], (.fact "(c) issue summonses to compel the attendance of witnesses and require their testimony at hearings or conferences;"), .nonoperative, 290764⟩,
  -- (d) require the production of books, records, and documents for hearings or conferences;
  ⟨.statement, "", .yes, .no, "(d) require the production of books, records, and documents for hearings or conferences;", [], (.fact "(d) require the production of books, records, and documents for hearings or conferences;"), .nonoperative, 290765⟩,
  -- (e) administer oaths at hearings or conferences;
  ⟨.statement, "", .yes, .no, "(e) administer oaths at hearings or conferences;", [], (.fact "(e) administer oaths at hearings or conferences;"), .nonoperative, 290766⟩,
  -- (f) order any party who fails to appear at a conference or hearing, after a request for translation services, to pay the costs of the translator;
  ⟨.statement, "", .yes, .no, "(f) order any party who fails to appear at a conference or hearing, after a request for translation services, to pay the costs of the translator;", [], (.fact "(f) order any party who fails to appear at a conference or hearing, after a request for translation services, to pay the costs of the translator;"), .nonoperative, 290767⟩,
  -- (g) remand a complaint presented to it for additional fact finding;
  ⟨.statement, "", .yes, .no, "(g) remand a complaint presented to it for additional fact finding;", [], (.fact "(g) remand a complaint presented to it for additional fact finding;"), .nonoperative, 290768⟩,
  -- (h) hear complaints and investigate any incidents alleging violations of M.G.L. c. 6, §§ 168 through 178A;
  ⟨.statement, "", .yes, .no, "(h) hear complaints and investigate any incidents alleging violations of M.G.L. c. 6, §§ 168 through 178A;", [], (.fact "(h) hear complaints and investigate any incidents alleging violations of M.G.L. c. 6, §§ 168 through 178A;"), .nonoperative, 290769⟩,
  -- (i) hear complaints and investigate any incidents alleging violations of DCJIS or CRRB rules or regulations;
  ⟨.statement, "", .yes, .no, "(i) hear complaints and investigate any incidents alleging violations of DCJIS or CRRB rules or regulations;", [], (.fact "(i) hear complaints and investigate any incidents alleging violations of DCJIS or CRRB rules or regulations;"), .nonoperative, 290770⟩,
  -- (j) enter into consent agreements regarding alleged violations of the CORI laws and regulations;
  ⟨.statement, "", .yes, .no, "(j) enter into consent agreements regarding alleged violations of the CORI laws and regulations;", [], (.fact "(j) enter into consent agreements regarding alleged violations of the CORI laws and regulations;"), .nonoperative, 290771⟩,
  -- (k) revoke access to CORI; (l) impose civil fines of up to $50,000 for each knowing CORI violation;
  ⟨.statement, "", .yes, .no, "(k) revoke access to CORI; (l) impose civil fines of up to $50,000 for each knowing CORI violation;", [], (.fact "(k) revoke access to CORI; (l) impose civil fines of up to $50,000 for each knowing CORI violation;"), .nonoperative, 290772⟩,
  -- and (m) refer any complaint to state or federal criminal justice agencies for criminal investigation.
  ⟨.statement, "", .yes, .no, "and (m) refer any complaint to state or federal criminal justice agencies for criminal investigation.", [], (.fact "and (m) refer any complaint to state or federal criminal justice agencies for criminal investigation."), .nonoperative, 290773⟩
]
def art16168 : Article := ⟨16168,"803 CMR 2.28",art16168p0⟩

-- 803 CMR 2.29 https://www.mass.gov/regulations/803-CMR-200-criminal-offender-record-information-cori
def art16169p0 : Array Rule := #[
  -- If any provision of 803 CMR 2.00, or the application thereof, is held to be invalid, such invalidity shall not affect the other provisions or the application of any other part of 803 CMR 2.00 not specifically held invalid, and to this end, the provisions of 803 CMR 2.00 and the various applications thereof are declared to be severable.
  ⟨.ban, "or the application thereof, is held to be invalid, such invalidity", (.fact "If any provision of 803 CMR 2.00"), .no, "affect the other provisions or the application of any other part of 803 CMR 2.00 not specifically held invalid, and to this end, the provisions of 803 CMR 2.00 and the various applications thereof are declared to be severable", [], (.fact "affect the other provisions or the application of any other part of 803 CMR 2.00 not specifically held invalid, and to this end, the provisions of 803 CMR 2.00 and the various applications thereof are declared to be severable"), .review, 290774⟩,
  -- REGULATORY AUTHORITY 803 CMR 2.00: M.G.L. c. 6, §§ 167A and 172;
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 803 CMR 2.00: M.G.L. c. 6, §§ 167A and 172;", [], (.fact "REGULATORY AUTHORITY 803 CMR 2.00: M.G.L. c. 6, §§ 167A and 172;"), .nonoperative, 290775⟩,
  -- M.G.L. c. 30A.
  ⟨.statement, "", .yes, .no, "M.G.L. c. 30A.", [], (.fact "M.G.L. c. 30A."), .nonoperative, 290776⟩
]
def art16169 : Article := ⟨16169,"803 CMR 2.29",art16169p0⟩

-- 803 CMR 5.01 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16170p0 : Array Rule := #[
  -- (1) 803 CMR 5.00 sets forth requirements for the use of CORI for evaluating applicants for the rental or lease of housing, as well as for the storage and dissemination of CORI.
  ⟨.purpose, "803 CMR 5.00", .yes, .no, "requirements for the use of CORI for evaluating applicants for the rental or lease of housing, as well as for the storage and dissemination of CORI", [], (.fact "requirements for the use of CORI for evaluating applicants for the rental or lease of housing, as well as for the storage and dissemination of CORI"), .review, 290777⟩,
  -- (2) 803 CMR 5.00 applies to landlords, real estate agents, public housing authorities, and property management companies that request CORI for the purpose of screening applicants for the rental or lease of housing.
  ⟨.scope, "803 CMR 5.00", .yes, .no, "landlords, real estate agents, public housing authorities, and property management companies that request CORI for the purpose of screening applicants for the rental or lease of housing", [], (.fact "landlords, real estate agents, public housing authorities, and property management companies that request CORI for the purpose of screening applicants for the rental or lease of housing"), .review, 290778⟩,
  -- (3) Nothing contained in 803 CMR 5.00 shall be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws.
  ⟨.duty, "Nothing contained in 803 CMR 5.00", .yes, .no, "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws", [], (.fact "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws"), .review, 290779⟩
]
def art16170 : Article := ⟨16170,"803 CMR 5.01",art16170p0⟩

-- 803 CMR 5.02 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16171p0 : Array Rule := #[
  -- All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 5.02.
  ⟨.statement, "", .yes, .no, "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 5.02.", [], (.fact "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 7.00: Criminal Justice Information System (CJIS), 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry (VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 5.02."), .nonoperative, 290780⟩,
  -- The following additional words and phrases as used in 803 CMR 5.00 shall have the following meanings: Copy or Hard Copy.
  ⟨.duty, "The following additional words and phrases as used in 803 CMR 5.00", .yes, .no, "have the following meanings: Copy or Hard Copy", [], (.fact "have the following meanings: Copy or Hard Copy"), .review, 290781⟩,
  -- A physical or electronic version of the CORI that is available to a subject or subject’s attorney or legally designated representative.
  ⟨.statement, "", .yes, .no, "A physical or electronic version of the CORI that is available to a subject or subject’s attorney or legally designated representative.", [], (.fact "A physical or electronic version of the CORI that is available to a subject or subject’s attorney or legally designated representative."), .nonoperative, 290782⟩,
  -- This shall not include a summary of the CORI.
  ⟨.ban, "This", .yes, .no, "include a summary of the CORI", [], (.fact "include a summary of the CORI"), .draft, 290783⟩,
  -- Allowing a subject or his or her attorney or legally designated representative to view and/or copy down the subject’s CORI does not qualify as providing a copy of the CORI.
  ⟨.exclusion, "Allowing a subject or his or her attorney or legally designated representative to view and/or copy down the subject’s CORI", .yes, .no, "as providing a copy of the CORI", [], (.fact "as providing a copy of the CORI"), .review, 290784⟩,
  -- Housing Applicant. An individual who applies to rent or lease housing, including market rate and subsidized housing.
  ⟨.scope, "Housing Applicant. An individual", (.fact "who"), .no, "rent or lease housing, including market rate and subsidized housing", [], (.fact "rent or lease housing, including market rate and subsidized housing"), .review, 290785⟩,
  -- Landlord. An individual that owns and rents or leases housing to another individual or business entity.
  ⟨.definition, "Landlord", .yes, .no, "An individual that owns and rents or leases housing to another individual or business entity", [], (.fact "An individual that owns and rents or leases housing to another individual or business entity"), .review, 290786⟩,
  -- Market Rate Housing. Housing that is privately owned and not subsidized by any federal or state housing program.
  ⟨.statement, "", .yes, .no, "Market Rate Housing. Housing that is privately owned and not subsidized by any federal or state housing program.", [], (.fact "Market Rate Housing. Housing that is privately owned and not subsidized by any federal or state housing program."), .nonoperative, 290787⟩,
  -- Market rate housing shall include housing for which the landlord or property management company receives a subsidized housing voucher.
  ⟨.inclusion, "Market rate housing", .yes, .no, "housing for which the landlord or property management company receives a subsidized housing voucher", [], (.fact "housing for which the landlord or property management company receives a subsidized housing voucher"), .review, 290788⟩,
  -- Public Housing Authority. A federal, state, or local governmental entity charged with administering any federal or state-funded subsidized housing program.
  ⟨.definition, "Public Housing Authority", .yes, .no, "A federal, state, or local governmental entity charged with administering any federal or state-funded subsidized housing program", [], (.fact "A federal, state, or local governmental entity charged with administering any federal or state-funded subsidized housing program"), .review, 290789⟩,
  -- Property Management Company. A business entity that owns housing property to rent or lease or acts on behalf of an owner of housing to rent or lease housing property.
  ⟨.definition, "Property Management Company", .yes, .no, "A business entity that owns housing property to rent or lease or acts on behalf of an owner of housing to rent or lease housing property", [], (.fact "A business entity that owns housing property to rent or lease or acts on behalf of an owner of housing to rent or lease housing property"), .review, 290790⟩,
  -- Property Management Company, as referenced in 803 CMR 5.00 shall include, but not be limited to, a condo association where such condo association self-manages the rental or lease of housing.
  ⟨.inclusion, "Property Management Company, as referenced in 803 CMR 5.00", (.fact "where such condo association self-manages the rental or lease of housing"), .no, "but not be limited to, a condo association", [], (.fact "but not be limited to, a condo association"), .review, 290791⟩,
  -- Real Estate Agent. An individual or business entity that acts as an agent on behalf of a landlord or property management company to rent or lease housing.
  ⟨.definition, "Real Estate Agent", .yes, .no, "An individual or business entity that acts as an agent on behalf of a landlord or property management company to rent or lease housing", [], (.fact "An individual or business entity that acts as an agent on behalf of a landlord or property management company to rent or lease housing"), .review, 290792⟩,
  -- Subsidized Housing. Any program of rental assistance funded by the state or federal government.
  ⟨.definition, "Subsidized Housing", .yes, .no, "Any program of rental assistance funded by the state or federal government", [], (.fact "Any program of rental assistance funded by the state or federal government"), .review, 290793⟩,
  -- However, subsidized housing shall not include market rate housing for which the landlord or property management company receives a subsidized housing voucher.
  ⟨.ban, "However, subsidized housing", .yes, .no, "include market rate housing for which the landlord or property management company receives a subsidized housing voucher", [], (.fact "include market rate housing for which the landlord or property management company receives a subsidized housing voucher"), .review, 290794⟩
]
def art16171 : Article := ⟨16171,"803 CMR 5.02",art16171p0⟩

-- 803 CMR 5.03 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16172p0 : Array Rule := #[
  -- To access the iCORI system, a requestor must first register for an iCORI account as outlined in 803 CMR 2.04: iCORI Registration.
  ⟨.duty, "To access the iCORI system, a requestor", .yes, .no, "first register for an iCORI account as outlined in 803 CMR 2.04: iCORI Registration", [], (.fact "first register for an iCORI account as outlined in 803 CMR 2.04: iCORI Registration"), .review, 290795⟩
]
def art16172 : Article := ⟨16172,"803 CMR 5.03",art16172p0⟩

-- 803 CMR 5.04 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16173p0 : Array Rule := #[
  -- Housing Applicants for Market Rate Housing
  ⟨.statement, "", .yes, .no, "Housing Applicants for Market Rate Housing", [], (.fact "Housing Applicants for Market Rate Housing"), .nonoperative, 290796⟩,
  -- (1) A landlord, property management company, or real estate agent may request standard access CORI, as defined in 803 CMR 2.05(4),on a housing applicant who is applying for market rate housing owned or controlled by the landlord, property management company, or real estate agent for the purpose of evaluating the housing applicant for housing.
  ⟨.permission, "A landlord, property management company, or real estate agent", .yes, .no, "request standard access CORI, as defined in 803 CMR 2.05(4),on a housing applicant who is applying for market rate housing owned or controlled by the landlord, property management company, or real estate agent for the purpose of evaluating the housing applicant for housing", [], (.fact "request standard access CORI, as defined in 803 CMR 2.05(4),on a housing applicant who is applying for market rate housing owned or controlled by the landlord, property management company, or real estate agent for the purpose of evaluating the housing applicant for housing"), .review, 290797⟩,
  -- (2) CORI shall only be requested for a housing applicant as the final step in the application process.
  ⟨.duty, "CORI", .yes, .no, "only be requested for a housing applicant as the final step in the application process", [], (.fact "only be requested for a housing applicant as the final step in the application process"), .review, 290798⟩,
  -- (3) No landlord, property management company, or real estate agent shall use standard access CORI, accessed pursuant to 803 CMR 2.05(4), to evaluate an individual seeking to buy or sell real property or for the purpose of screening other household members.
  ⟨.ban, "landlord, property management company, or real estate agent", .yes, .no, "use standard access CORI, accessed pursuant to 803 CMR 2.05(4), to evaluate an individual seeking to buy or sell real property or for the purpose of screening other household members", [], (.fact "use standard access CORI, accessed pursuant to 803 CMR 2.05(4), to evaluate an individual seeking to buy or sell real property or for the purpose of screening other household members"), .review, 290799⟩,
  -- (4) A landlord, property management company, or real estate agent may request open access CORI, as defined in 803 CMR 2.05(5), for the purpose of screening an individual other than the housing applicant.
  ⟨.permission, "A landlord, property management company, or real estate agent", .yes, (.fact "other than the housing applicant"), "request open access CORI, as defined in 803 CMR 2.05(5), for the purpose of screening an individual", [], (.fact "request open access CORI, as defined in 803 CMR 2.05(5), for the purpose of screening an individual"), .review, 290800⟩
]
def art16173 : Article := ⟨16173,"803 CMR 5.04",art16173p0⟩

-- 803 CMR 5.05 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16174p0 : Array Rule := #[
  -- Evaluate Housing Applicants for Subsidized Housing
  ⟨.statement, "", .yes, .no, "Evaluate Housing Applicants for Subsidized Housing", [], (.fact "Evaluate Housing Applicants for Subsidized Housing"), .nonoperative, 290801⟩,
  -- (1) Prior to accessing CORI to evaluate a housing applicant for subsidized housing, each public housing authority and property management company that administers a subsidized housing program for qualifying subsidized housing units shall register for an iCORI account pursuant to 803 CMR 5.03.
  ⟨.duty, "Prior to accessing CORI to evaluate a housing applicant for subsidized housing, each public housing authority and property management company", (.fact "that administers a subsidized housing program for qualifying subsidized housing units"), .no, "register for an iCORI account pursuant to 803 CMR 5.03", [], (.fact "register for an iCORI account pursuant to 803 CMR 5.03"), .review, 290802⟩,
  -- (2) A public housing authority or property management company that administers a subsidized housing program for qualifying subsidized housing units may request required CORI access, as defined in 803 CMR 2.05(3), regarding a housing applicant who is applying for subsidized housing owned or controlled by the public housing authority or property management company that administers a subsidized housing program for qualifying subsidized housing units for the purpose of evaluating a housing applicant.
  ⟨.permission, "A public housing authority or property management company", (.fact "that administers a subsidized housing program for qualifying subsidized housing units"), .no, "request required CORI access, as defined in 803 CMR 2.05(3), regarding a housing applicant who is applying for subsidized housing owned or controlled by the public housing authority or property management company that administers a subsidized housing program for qualifying subsidized housing units for the purpose of evaluating a housing applicant", [], (.fact "request required CORI access, as defined in 803 CMR 2.05(3), regarding a housing applicant who is applying for subsidized housing owned or controlled by the public housing authority or property management company that administers a subsidized housing program for qualifying subsidized housing units for the purpose of evaluating a housing applicant"), .review, 290803⟩,
  -- (3) Public housing authorities and property management companies that administer a subsidized housing program for qualifying subsidized housing units shall screen housing applicants for subsidized housing only as provided by state and federal law.
  ⟨.duty, "Public housing authorities and property management companies", (.fact "that administer a subsidized housing program for qualifying subsidized housing units"), .no, "screen housing applicants for subsidized housing only as provided by state and federal law", [], (.fact "screen housing applicants for subsidized housing only as provided by state and federal law"), .review, 290804⟩,
  -- CORI shall only be requested for a housing applicant as the final step in the application process.
  ⟨.duty, "CORI", .yes, .no, "only be requested for a housing applicant as the final step in the application process", [], (.fact "only be requested for a housing applicant as the final step in the application process"), .review, 290805⟩,
  -- (4) A property management company that administers a subsidized housing program for qualifying subsidized housing units that also manages or owns market rate housing shall not use required access CORI to evaluate housing applicants for market rate housing.
  ⟨.ban, "A property management company", (.fact "that administers a subsidized housing program for qualifying subsidized housing units that also manages or owns market rate housing"), .no, "use required access CORI to evaluate housing applicants for market rate housing", [], (.fact "use required access CORI to evaluate housing applicants for market rate housing"), .review, 290806⟩,
  -- Said entities may access standard or open CORI access, as provided in 803 CMR 5.04, for this purpose.
  ⟨.permission, "Said entities", .yes, .no, "access standard or open CORI access, as provided in 803 CMR 5.04, for this purpose", [], (.fact "access standard or open CORI access, as provided in 803 CMR 5.04, for this purpose"), .review, 290807⟩,
  -- (5) A public housing authority may qualify to receive national criminal history information from the Federal Bureau of Investigation by executing a memorandum of understanding with the local police department.
  ⟨.permission, "A public housing authority", .yes, .no, "qualify to receive national criminal history information from the Federal Bureau of Investigation by executing a memorandum of understanding with the local police department", [], (.fact "qualify to receive national criminal history information from the Federal Bureau of Investigation by executing a memorandum of understanding with the local police department"), .draft, 290808⟩,
  -- (a) National criminal history information received under 803 CMR 5.05(5) shall be used only as permitted by federal and state laws for the purpose of determining suitability for subsidized housing programs.
  ⟨.duty, "National criminal history information received under 803 CMR 5.05(5)", .yes, .no, "be used only as permitted by federal and state laws for the purpose of determining suitability for subsidized housing programs", [], (.fact "be used only as permitted by federal and state laws for the purpose of determining suitability for subsidized housing programs"), .review, 290809⟩,
  -- (b) Improper access to, or dissemination of, national criminal history information may result in both criminal and civil sanctions.
  ⟨.permission, "Improper access to, or dissemination of, national criminal history information", .yes, .no, "result in both criminal and civil sanctions", [], (.fact "result in both criminal and civil sanctions"), .review, 290810⟩
]
def art16174 : Article := ⟨16174,"803 CMR 5.05",art16174p0⟩

-- 803 CMR 5.06 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16175p0 : Array Rule := #[
  -- (1) Prior to submitting a CORI request to evaluate a housing applicant, a landlord, property management company, real estate agent, or public housing authority shall obtain a signed CORI Acknowledgment Form and follow all procedures related to the CORI acknowledgment form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI.
  ⟨.duty, "Prior to submitting a CORI request to evaluate a housing applicant, a landlord, property management company, real estate agent, or public housing authority", .yes, .no, "obtain a signed CORI Acknowledgment Form and follow all procedures related to the CORI acknowledgment form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI", [], (.fact "obtain a signed CORI Acknowledgment Form and follow all procedures related to the CORI acknowledgment form and verification of identity procedures as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI"), .review, 290811⟩,
  -- (2) A CORI Acknowledgment Form may be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms.
  ⟨.permission, "A CORI Acknowledgment Form", .yes, .no, "be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms", [], (.fact "be collected electronically in accordance with the provisions of 803 CMR 2.12: Electronic Submission of CORI Acknowledgment Forms"), .review, 290812⟩,
  -- (3) Nothing in 803 CMR 5.00 shall be construed to prohibit a landlord, property management company, real estate agent, or public housing authority from making an adverse housing decision on the basis of a subject’s refusal to consent to a lawful request for CORI.
  ⟨.construction, "Nothing in 803 CMR 5.00", .yes, .no, "shall be construed to prohibit a landlord, property management company, real estate agent, or public housing authority from making an adverse housing decision on the basis of a subject’s refusal to consent to a lawful request for CORI", [], (.fact "shall be construed to prohibit a landlord, property management company, real estate agent, or public housing authority from making an adverse housing decision on the basis of a subject’s refusal to consent to a lawful request for CORI"), .review, 290813⟩,
  -- (4) CORI Acknowledgment Forms must be retained for a minimum of one year from the date of the housing applicant's signature.
  ⟨.duty, "CORI Acknowledgment Forms", .yes, .no, "be retained for a minimum of one year from the date of the housing applicant's signature", [], (.fact "be retained for a minimum of one year from the date of the housing applicant's signature"), .review, 290814⟩,
  -- (5) Subsequent CORI requests for a housing applicant's CORI may only be submitted as authorized by applicable state or federal law.
  ⟨.permission, "Subsequent CORI requests for a housing applicant's CORI", .yes, .no, "only be submitted as authorized by applicable state or federal law", [], (.fact "only be submitted as authorized by applicable state or federal law"), .review, 290815⟩,
  -- When subsequent CORI requests are authorized under applicable state or federal law, procedures related to subsequent verification of identity are set forth in 803 CMR 2.13: Identity Verification Exemption for Subsequent CORI Checks shall apply to the request.
  ⟨.construction, "procedures related to subsequent verification of identity are set forth in 803 CMR 2.13: Identity Verification Exemption for Subsequent CORI Checks", (.fact "When subsequent CORI requests are authorized under applicable state or federal law"), .no, "apply to the request", [], (.fact "apply to the request"), .review, 290816⟩
]
def art16175 : Article := ⟨16175,"803 CMR 5.06",art16175p0⟩

-- 803 CMR 5.07 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16176p0 : Array Rule := #[
  -- (1) Any landlord, property management company, real estate agent, or public housing authority shall maintain a CORI policy and need to know list as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements.
  ⟨.duty, "Any landlord, property management company, real estate agent, or public housing authority", .yes, .no, "maintain a CORI policy and need to know list as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements", [], (.fact "maintain a CORI policy and need to know list as provided in 803 CMR 2.18: CORI Policy Requirement for Certain Requestors and the Need to Know Requirements"), .review, 290817⟩
]
def art16176 : Article := ⟨16176,"803 CMR 5.07",art16176p0⟩

-- 803 CMR 5.08 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16177p0 : Array Rule := #[
  -- (1) Hard copies and electronic copies of CORI shall only be retained and stored as provided in 803 CMR 2.14: Storage and Retention of CORI.
  ⟨.duty, "Hard copies and electronic copies of CORI", .yes, .no, "only be retained and stored as provided in 803 CMR 2.14: Storage and Retention of CORI", [], (.fact "only be retained and stored as provided in 803 CMR 2.14: Storage and Retention of CORI"), .review, 290818⟩,
  -- (2) CORI shall not be retained for longer than seven years from the last date of residency of the housing applicant in the housing unit or the date of a housing decision regarding the housing applicant, whichever is later.
  ⟨.ban, "CORI", .yes, .no, "be retained for longer than seven years from the last date of residency of the housing applicant in the housing unit or the date of a housing decision regarding the housing applicant, whichever is later", [], (.fact "be retained for longer than seven years from the last date of residency of the housing applicant in the housing unit or the date of a housing decision regarding the housing applicant, whichever is later"), .review, 290819⟩
]
def art16177 : Article := ⟨16177,"803 CMR 5.08",art16177p0⟩

-- 803 CMR 5.09 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16178p0 : Array Rule := #[
  -- Hard and electronic copies of CORI shall only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms.
  ⟨.duty, "Hard and electronic copies of CORI", .yes, .no, "only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms", [], (.fact "only be destroyed in accordance with the provisions of 803 CMR 2.15: Destruction of CORI and CORI Acknowledgment Forms"), .review, 290820⟩
]
def art16178 : Article := ⟨16178,"803 CMR 5.09",art16178p0⟩

-- 803 CMR 5.10 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16179p0 : Array Rule := #[
  -- Management Company, Real Estate Agent, or Public Housing Authority
  ⟨.statement, "", .yes, .no, "Management Company, Real Estate Agent, or Public Housing Authority", [], (.fact "Management Company, Real Estate Agent, or Public Housing Authority"), .nonoperative, 290821⟩,
  -- (1) Each landlord, property management company, real estate agent, or public housing authority shall provide a copy of a housing applicant's CORI or other criminal history information, and shall disclose the source of the information, to him or her:
  ⟨.duty, "Each landlord, property management company, real estate agent, or public housing authority", .yes, .no, "provide a copy of a housing applicant's CORI or other criminal history information, and shall disclose the source of the information, to him or her", [], (.both (.fact "provide a copy of a housing applicant's CORI or other criminal history information,") (.fact "disclose the source of the information, to him or her")), .review, 290822⟩,
  -- (a) before asking the applicant any questions about the criminal history;
  ⟨.statement, "", .yes, .no, "(a) before asking the applicant any questions about the criminal history;", [], (.fact "(a) before asking the applicant any questions about the criminal history;"), .nonoperative, 290823⟩,
  -- and (b) before making an adverse housing decision based on the housing applicant's CORI or other criminal history information.
  ⟨.statement, "", .yes, .no, "and (b) before making an adverse housing decision based on the housing applicant's CORI or other criminal history information.", [], (.fact "and (b) before making an adverse housing decision based on the housing applicant's CORI or other criminal history information."), .nonoperative, 290824⟩,
  -- (2) Each property management company or public housing authority that is overseen, regulated, or supervised by a governmental entity shall, upon request, disseminate CORI to that governmental entity's staff.
  ⟨.duty, "Each property management company or public housing authority", (.both (.fact "upon request") (.fact "that is overseen, regulated, or supervised by a governmental entity")), .no, "disseminate CORI to that governmental entity's staff", [], (.fact "disseminate CORI to that governmental entity's staff"), .review, 290825⟩
]
def art16179 : Article := ⟨16179,"803 CMR 5.10",art16179p0⟩

-- 803 CMR 5.11 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16180p0 : Array Rule := #[
  -- or Public Housing Authority (1) A landlord, property management company, or real estate agent may disseminate a housing applicant’s CORI to the housing applicant.
  ⟨.permission, "or Public Housing Authority (1) A landlord, property management company, or real estate agent", .yes, .no, "disseminate a housing applicant’s CORI to the housing applicant", [], (.fact "disseminate a housing applicant’s CORI to the housing applicant"), .review, 290826⟩,
  -- (2) If a landlord, property management company, real estate agent, or public housing authority is a party to a complaint or legal action as a result of any decision based on CORI, the landlord, property management company, real estate agent, or public housing authority may disseminate CORI in the tenant appeals process or to an administrative agency or court for the purpose of defending its decision.
  ⟨.permission, "property management company, real estate agent, or public housing authority is a party to a complaint or legal action as a result of any decision based on CORI, the landlord, property management company, real estate agent, or public housing authority", (.fact "If a landlord"), .no, "disseminate CORI in the tenant appeals process or to an administrative agency or court for the purpose of defending its decision", [], (.fact "disseminate CORI in the tenant appeals process or to an administrative agency or court for the purpose of defending its decision"), .review, 290827⟩,
  -- (3) A property management company or real estate agent may disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying.
  ⟨.permission, "A property management company or real estate agent", .yes, .no, "disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying", [], (.fact "disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying"), .draft, 290828⟩,
  -- A public housing authority may disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying unless the public housing authority, in lieu of the owner of the housing unit, is responsible for determining compliance with CORI requirements for renting or leasing such housing.
  ⟨.permission, "A public housing authority", .yes, (.fact "unless the public housing authority, in lieu of the owner of the housing unit, is responsible for determining compliance with CORI requirements for renting or leasing such housing"), "disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying", [], (.fact "disseminate a housing applicant’s CORI to the owner of the housing unit for which the housing applicant is applying"), .review, 290829⟩,
  -- (4) A property management company or public housing authority may disseminate a housing applicant’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of determining whether to rent or lease housing.
  ⟨.permission, "A property management company or public housing authority", .yes, .no, "disseminate a housing applicant’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of determining whether to rent or lease housing", [], (.fact "disseminate a housing applicant’s CORI to its staff who have been authorized to request, receive, or review CORI for the purposes of determining whether to rent or lease housing"), .review, 290830⟩,
  -- (5) Each public housing authority may disseminate a housing applicant’s CORI to the applicant’s attorney or legally designated representative.
  ⟨.permission, "Each public housing authority", .yes, .no, "disseminate a housing applicant’s CORI to the applicant’s attorney or legally designated representative", [], (.fact "disseminate a housing applicant’s CORI to the applicant’s attorney or legally designated representative"), .review, 290831⟩,
  -- However, before receiving the housing applicant's CORI, an applicant’s attorney or legally designated representative shall provide a release, signed by the housing applicant, authorizing the attorney or legally designated representative to receive or review the CORI.
  ⟨.duty, "However, before receiving the housing applicant's CORI, an applicant’s attorney or legally designated representative", .yes, .no, "provide a release, signed by the housing applicant, authorizing the attorney or legally designated representative to receive or review the CORI", [], (.fact "provide a release, signed by the housing applicant, authorizing the attorney or legally designated representative to receive or review the CORI"), .review, 290832⟩
]
def art16180 : Article := ⟨16180,"803 CMR 5.11",art16180p0⟩

-- 803 CMR 5.12 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16181p0 : Array Rule := #[
  -- (1) CORI shall not be disseminated except as otherwise provided in 803 CMR 5.11 and 5.12, or as otherwise authorized by the law, regulation, or accreditation requirement that allows for CORI access.
  ⟨.ban, "CORI", .yes, (.fact "except as otherwise provided in 803 CMR 5.11 and 5.12, or as otherwise authorized by the law, regulation, or accreditation requirement that allows for CORI access"), "be disseminated", [], (.fact "be disseminated"), .review, 290833⟩,
  -- (2) In the limited circumstances under which CORI may be lawfully disseminated outside of the landlord, property management company, real estate agent, or public housing authority's organization, the entity shall record such dissemination in a secondary dissemination log.
  ⟨.permission, "In the limited circumstances under", (.fact "which CORI"), .no, "be lawfully disseminated outside of the landlord, property management company, real estate agent, or public housing authority's organization, the entity shall record such dissemination in a secondary dissemination log", [], (.fact "be lawfully disseminated outside of the landlord, property management company, real estate agent, or public housing authority's organization, the entity shall record such dissemination in a secondary dissemination log"), .review, 290834⟩,
  -- (3) The dissemination of information must be logged in accordance with the requirements set forth in 803 CMR 2.19: Requirement to Maintain a Secondary Dissemination Log.
  ⟨.duty, "The dissemination of information", .yes, .no, "be logged in accordance with the requirements set forth in 803 CMR 2.19: Requirement to Maintain a Secondary Dissemination Log", [], (.fact "be logged in accordance with the requirements set forth in 803 CMR 2.19: Requirement to Maintain a Secondary Dissemination Log"), .review, 290835⟩
]
def art16181 : Article := ⟨16181,"803 CMR 5.12",art16181p0⟩

-- 803 CMR 5.13 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16182p0 : Array Rule := #[
  -- (1) CORI accessed pursuant to 803 CMR 5.04 by a landlord, property management company, or real estate agent shall be used solely for determining whether torent or lease real property to the housing applicant.
  ⟨.duty, "CORI accessed pursuant to 803 CMR 5.04 by a landlord, property management company, or real estate agent", .yes, .no, "be used solely for determining whether torent or lease real property to the housing applicant", [], (.fact "be used solely for determining whether torent or lease real property to the housing applicant"), .review, 290836⟩,
  -- (2) CORI accessed pursuant to 803 CMR 5.05 by a property management company or public housing authority shall be used solely to determine whether the housing applicant qualifies for a subsidized housing program.
  ⟨.duty, "CORI accessed pursuant to 803 CMR 5.05 by a property management company or public housing authority", .yes, .no, "be used solely to determine whether the housing applicant qualifies for a subsidized housing program", [], (.fact "be used solely to determine whether the housing applicant qualifies for a subsidized housing program"), .review, 290837⟩,
  -- (3) Except as provided in 803 CMR 5.11 and 5.12, a landlord, property management company, real estate agent, or public housing authority shall not disseminate CORI received pursuant to 803 CMR 5.04 or 5.05.
  ⟨.ban, "a landlord, property management company, real estate agent, or public housing authority", .yes, (.fact "Except as provided in 803 CMR 5.11 and 5.12"), "disseminate CORI received pursuant to 803 CMR 5.04 or 5.05", [], (.fact "disseminate CORI received pursuant to 803 CMR 5.04 or 5.05"), .review, 290838⟩
]
def art16182 : Article := ⟨16182,"803 CMR 5.13",art16182p0⟩

-- 803 CMR 5.14 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16183p0 : Array Rule := #[
  -- (1) Before taking adverse action on an individual's application for housing based on CORI or criminal history information, a landlord, property management company, or real estate agent shall:
  ⟨.duty, "a landlord, property management company, or real estate agent", (.fact "Before taking adverse action on an individual's application for housing based on CORI or criminal history information"), .no, "(1) Before taking adverse action on an individual's application for housing based on CORI or criminal history information, a landlord, property management company, or real estate agent shall:", [], (.fact "(1) Before taking adverse action on an individual's application for housing based on CORI or criminal history information, a landlord, property management company, or real estate agent shall:"), .review, 290839⟩,
  -- (a) comply with applicable federal and state laws and regulations;
  ⟨.statement, "", .yes, .no, "(a) comply with applicable federal and state laws and regulations;", [], (.fact "(a) comply with applicable federal and state laws and regulations;"), .nonoperative, 290840⟩,
  -- (b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse housing action.
  ⟨.statement, "", .yes, .no, "(b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse housing action.", [], (.fact "(b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the potential adverse housing action."), .nonoperative, 290841⟩,
  -- (c) if the CORI or other criminal history information was received from a CRA, provide the housing applicant with a pre-adverse action disclosure that includes a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence.
  ⟨.inclusion, "provide the housing applicant with a pre-adverse action disclosure", (.both (.fact "if the CORI or other criminal history information was received from a CRA") (.fact "that")), .no, "a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence", [], (.fact "a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence"), .review, 290842⟩,
  -- (d) provide the applicant with a copy of his or her CORI or other criminal history, and disclose the source of the criminal history information;
  ⟨.statement, "", .yes, .no, "(d) provide the applicant with a copy of his or her CORI or other criminal history, and disclose the source of the criminal history information;", [], (.fact "(d) provide the applicant with a copy of his or her CORI or other criminal history, and disclose the source of the criminal history information;"), .nonoperative, 290843⟩,
  -- (e) provide a copy of the entity's CORI Policy, if applicable;
  ⟨.statement, "", .yes, .no, "(e) provide a copy of the entity's CORI Policy, if applicable;", [], (.fact "(e) provide a copy of the entity's CORI Policy, if applicable;"), .nonoperative, 290844⟩,
  -- (f) identify the information that is the basis for the potential adverse action;
  ⟨.statement, "", .yes, .no, "(f) identify the information that is the basis for the potential adverse action;", [], (.fact "(f) identify the information that is the basis for the potential adverse action;"), .nonoperative, 290845⟩,
  -- (g) provide the applicant with the opportunity to dispute the accuracy of the information;
  ⟨.statement, "", .yes, .no, "(g) provide the applicant with the opportunity to dispute the accuracy of the information;", [], (.fact "(g) provide the applicant with the opportunity to dispute the accuracy of the information;"), .nonoperative, 290846⟩,
  -- (h) when CORI is considered as a part of a potential adverse action, provide the applicant with a copy of DCJIS information regarding the process for correcting CORI;
  ⟨.statement, "", .yes, .no, "(h) when CORI is considered as a part of a potential adverse action, provide the applicant with a copy of DCJIS information regarding the process for correcting CORI;", [], (.fact "(h) when CORI is considered as a part of a potential adverse action, provide the applicant with a copy of DCJIS information regarding the process for correcting CORI;"), .nonoperative, 290847⟩,
  -- and (i) document all steps taken to comply with 803 CMR 5.14(1).
  ⟨.statement, "", .yes, .no, "and (i) document all steps taken to comply with 803 CMR 5.14(1).", [], (.fact "and (i) document all steps taken to comply with 803 CMR 5.14(1)."), .nonoperative, 290848⟩,
  -- (2) A public housing authority or property management company that administers asubsidized housing program for qualifying subsidized housing units that takes an adverse housing action based on CORI or criminal history information shall:
  ⟨.duty, "A public housing authority or property management company", (.fact "that administers asubsidized housing program for qualifying subsidized housing units that takes an adverse housing action based on CORI or criminal history information"), .no, "(2) A public housing authority or property management company that administers asubsidized housing program for qualifying subsidized housing units that takes an adverse housing action based on CORI or criminal history information shall:", [], (.fact "(2) A public housing authority or property management company that administers asubsidized housing program for qualifying subsidized housing units that takes an adverse housing action based on CORI or criminal history information shall:"), .review, 290849⟩,
  -- (a) comply with applicable federal and state laws and regulations pertaining to suitability for subsidized housing;
  ⟨.statement, "", .yes, .no, "(a) comply with applicable federal and state laws and regulations pertaining to suitability for subsidized housing;", [], (.fact "(a) comply with applicable federal and state laws and regulations pertaining to suitability for subsidized housing;"), .nonoperative, 290850⟩,
  -- (b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the adverse housing action.
  ⟨.statement, "", .yes, .no, "(b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the adverse housing action.", [], (.fact "(b) notify the housing applicant in person, by telephone, fax, or electronic or hard copy correspondence of the adverse housing action."), .nonoperative, 290851⟩,
  -- (c) if the CORI or other criminal history information was received from a CRA, provide the housing applicant with a pre-adverse action disclosure that includes a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence.
  ⟨.inclusion, "provide the housing applicant with a pre-adverse action disclosure", (.both (.fact "if the CORI or other criminal history information was received from a CRA") (.fact "that")), .no, "a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence", [], (.fact "a copy of the housing applicant's consumer report and a copy of A Summary of Your Rights Under the Fair Credit Reporting Act, published by the Federal Trade Commission and obtained from the CRA, by meeting the housing applicant in person, by telephone, by electronic communication, by fax, or by hard copy correspondence"), .review, 290852⟩,
  -- (d) provide a copy of the housing applicant's CORI or criminal history information and disclose the source of the criminal history information;
  ⟨.statement, "", .yes, .no, "(d) provide a copy of the housing applicant's CORI or criminal history information and disclose the source of the criminal history information;", [], (.fact "(d) provide a copy of the housing applicant's CORI or criminal history information and disclose the source of the criminal history information;"), .nonoperative, 290853⟩,
  -- (e) provide a copy of the entity's CORI Policy, if applicable;
  ⟨.statement, "", .yes, .no, "(e) provide a copy of the entity's CORI Policy, if applicable;", [], (.fact "(e) provide a copy of the entity's CORI Policy, if applicable;"), .nonoperative, 290854⟩,
  -- (f) identify the information that is the basis for the potential adverse action;
  ⟨.statement, "", .yes, .no, "(f) identify the information that is the basis for the potential adverse action;", [], (.fact "(f) identify the information that is the basis for the potential adverse action;"), .nonoperative, 290855⟩,
  -- (g) provide information regarding the process to appeal the adverse decision;
  ⟨.statement, "", .yes, .no, "(g) provide information regarding the process to appeal the adverse decision;", [], (.fact "(g) provide information regarding the process to appeal the adverse decision;"), .nonoperative, 290856⟩,
  -- (h) when CORI is considered as a part of a potential adverse action, provide DCJIS information concerning the process for correcting a criminal record;
  ⟨.statement, "", .yes, .no, "(h) when CORI is considered as a part of a potential adverse action, provide DCJIS information concerning the process for correcting a criminal record;", [], (.fact "(h) when CORI is considered as a part of a potential adverse action, provide DCJIS information concerning the process for correcting a criminal record;"), .nonoperative, 290857⟩,
  -- and (i) document all steps taken to comply with 803 CMR 5.14(2).
  ⟨.statement, "", .yes, .no, "and (i) document all steps taken to comply with 803 CMR 5.14(2).", [], (.fact "and (i) document all steps taken to comply with 803 CMR 5.14(2)."), .nonoperative, 290858⟩
]
def art16183 : Article := ⟨16183,"803 CMR 5.14",art16183p0⟩

-- 803 CMR 5.15 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16184p0 : Array Rule := #[
  -- (1) A landlord, property management company, real estate agent, or public housing authority may utilize the services of a CRA to request CORI regarding a housing applicant.
  ⟨.permission, "A landlord, property management company, real estate agent, or public housing authority", .yes, .no, "utilize the services of a CRA to request CORI regarding a housing applicant", [], (.fact "utilize the services of a CRA to request CORI regarding a housing applicant"), .draft, 290859⟩,
  -- (a) Before a CRA can request CORI from DCJIS on behalf of a landlord, property management company, real estate agent, or public housing authority, the housing entity shall: 1.
  ⟨.duty, "property management company, real estate agent, or public housing authority, the housing entity", (.fact "Before a CRA can request CORI from DCJIS on behalf of a landlord"), .no, "1", [], (.fact "1"), .review, 290860⟩,
  -- Register for an iCORI account and designate the CRA as an entity authorized to perform CORI checks on its behalf;
  ⟨.statement, "", .yes, .no, "Register for an iCORI account and designate the CRA as an entity authorized to perform CORI checks on its behalf;", [], (.fact "Register for an iCORI account and designate the CRA as an entity authorized to perform CORI checks on its behalf;"), .nonoperative, 290861⟩,
  -- 2. Notify the housing applicant, in writing and in a separate document consisting solely of this notice, that a consumer report may be used in the housing decision making process;
  ⟨.permission, "2. Notify the housing applicant, in writing and in a separate document consisting solely of this notice", (.fact "that a consumer report"), .no, "be used in the housing decision making process", [], (.fact "be used in the housing decision making process"), .review, 290862⟩,
  -- 3. Obtain the housing applicant's separate written authorization to conduct background screening before asking a CRA for the report about the subject.
  ⟨.statement, "", .yes, .no, "3. Obtain the housing applicant's separate written authorization to conduct background screening before asking a CRA for the report about the subject.", [], (.fact "3. Obtain the housing applicant's separate written authorization to conduct background screening before asking a CRA for the report about the subject."), .nonoperative, 290863⟩,
  -- A landlord, property management company, real estate agent, or public housing authority shall not substitute the CORI Acknowledgment Form for this written authorization;
  ⟨.ban, "A landlord, property management company, real estate agent, or public housing authority", .yes, .no, "substitute the CORI Acknowledgment Form for this written authorization", [], (.fact "substitute the CORI Acknowledgment Form for this written authorization"), .review, 290864⟩,
  -- and 4. Obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI.
  ⟨.statement, "", .yes, .no, "and 4. Obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI.", [], (.fact "and 4. Obtain a signed CORI Acknowledgment Form and follow all requirements pertaining to verification of identity as set forth in 803 CMR 2.11: Requirements for Requestors to Request CORI."), .nonoperative, 290865⟩,
  -- (b) A landlord, property management company, real estate agent, or public housing authority shall also provide required information to the CRA before requesting CORI through the CRA.
  ⟨.duty, "A landlord, property management company, real estate agent, or public housing authority", .yes, .no, "also provide required information to the CRA before requesting CORI through the CRA", [], (.fact "also provide required information to the CRA before requesting CORI through the CRA"), .draft, 290866⟩,
  -- 1. The housing entity shall certify to the CRA that it is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681;
  ⟨.duty, "1. The housing entity", .yes, .no, "certify to the CRA that it is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681", [], (.fact "certify to the CRA that it is in compliance with the Federal Fair Credit Reporting Act (FCRA), 15 U.S.C. § 1681"), .review, 290867⟩,
  -- 2. The housing entity shall certify to the CRA that it will not misuse any information in the report in violation of federal or state laws or regulations;
  ⟨.duty, "2. The housing entity", .yes, .no, "certify to the CRA that it will not misuse any information in the report in violation of federal or state laws or regulations", [], (.fact "certify to the CRA that it will not misuse any information in the report in violation of federal or state laws or regulations"), .review, 290868⟩,
  -- and 3. The housing entity shall provide accurate identifying information for the housing applicant to the CRA and the purpose for which the subject's CORI is being requested.
  ⟨.duty, "and 3. The housing entity", .yes, .no, "provide accurate identifying information for the housing applicant to the CRA and the purpose for which the subject's CORI is being requested", [], (.fact "provide accurate identifying information for the housing applicant to the CRA and the purpose for which the subject's CORI is being requested"), .review, 290869⟩
]
def art16184 : Article := ⟨16184,"803 CMR 5.15",art16184p0⟩

-- 803 CMR 5.16 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16185p0 : Array Rule := #[
  -- Any landlord, property management company, real estate agent, or public housing authority that obtains CORI from DCJIS shall be subject to audit as described in 803 CMR 2.23: Audits by DCJIS.
  ⟨.status, "Any landlord, property management company, real estate agent, or public housing authority", (.both (.fact "subject to audit as described in 803 CMR 2.23: Audits by DCJIS") (.fact "that obtains CORI from DCJIS")), .no, "shall be", [], (.fact "shall be"), .review, 290870⟩
]
def art16185 : Article := ⟨16185,"803 CMR 5.16",art16185p0⟩

-- 803 CMR 5.17 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16186p0 : Array Rule := #[
  -- to CORI for Purposes Other than the Evaluation of a Housing Applicant Nothing in 803 CMR 5.00 shall limit the ability of a landlord, property management company, real estate agent, or public housing authority to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public.
  ⟨.duty, "to CORI for Purposes", .yes, (.fact "Other than the Evaluation of a Housing Applicant Nothing in 803 CMR 5.00"), "limit the ability of a landlord, property management company, real estate agent, or public housing authority to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public", [], (.fact "limit the ability of a landlord, property management company, real estate agent, or public housing authority to access CORI pursuant to any other section of 803 CMR 2.00: Criminal Offender Record Information (CORI) including, but not limited to, access as an employer or member of the general public"), .review, 290871⟩
]
def art16186 : Article := ⟨16186,"803 CMR 5.17",art16186p0⟩

-- 803 CMR 5.18 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16187p0 : Array Rule := #[
  -- Pursuant to M.G.L. c. 6, § 172A, and 803 CMR 2.04(10), no fee shall be assessed for a CORI or self-audit where any veterans organization is requesting information relative to employees, volunteers, or veterans for which such organization provides housing.
  ⟨.duty, "Pursuant to M.G.L. c. 6, § 172A, and 803 CMR 2.04(10), no fee", (.fact "where any veterans organization is requesting information relative to employees, volunteers, or veterans for which such organization provides housing"), .no, "be assessed for a CORI or self-audit", [], (.fact "be assessed for a CORI or self-audit"), .review, 290872⟩
]
def art16187 : Article := ⟨16187,"803 CMR 5.18",art16187p0⟩

-- 803 CMR 5.19 https://www.mass.gov/regulations/803-CMR-500-criminal-offender-record-information-cori-housing
def art16188p0 : Array Rule := #[
  -- If any provision of 803 CMR 5.00, or the application thereof, is held to be invalid, such invalidity shall not affect the other provisions or the application of any other part of 803 CMR 5.00 not specifically held invalid and, to this end, the provisions of 803 CMR 5.00 and various applications thereof are declared to be severable.
  ⟨.ban, "or the application thereof, is held to be invalid, such invalidity", (.fact "If any provision of 803 CMR 5.00"), .no, "affect the other provisions or the application of any other part of 803 CMR 5.00 not specifically held invalid and, to this end, the provisions of 803 CMR 5.00 and various applications thereof are declared to be severable", [], (.fact "affect the other provisions or the application of any other part of 803 CMR 5.00 not specifically held invalid and, to this end, the provisions of 803 CMR 5.00 and various applications thereof are declared to be severable"), .review, 290873⟩,
  -- REGULATORY AUTHORITY 803 CMR 5.00: M.G.L. c. 6, §§ 167A and 172.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 803 CMR 5.00: M.G.L. c. 6, §§ 167A and 172.", [], (.fact "REGULATORY AUTHORITY 803 CMR 5.00: M.G.L. c. 6, §§ 167A and 172."), .nonoperative, 290874⟩
]
def art16188 : Article := ⟨16188,"803 CMR 5.19",art16188p0⟩

-- 803 CMR 7.01 https://www.mass.gov/regulations/803-CMR-700-criminal-justice-information-system-cjis
def art16189p0 : Array Rule := #[
  -- (1) 803 CMR 7.00 is issued in accordance with M.G.L. c. 6, §§ 167A and 172, and in accordance with 28 CFR, Part 20 as it relates to criminal justice information systems maintained by the Federal Bureau of Investigation (FBI).
  ⟨.statement, "", .yes, .no, "(1) 803 CMR 7.00 is issued in accordance with M.G.L. c. 6, §§ 167A and 172, and in accordance with 28 CFR, Part 20 as it relates to criminal justice information systems maintained by the Federal Bureau of Investigation (FBI).", [], (.fact "(1) 803 CMR 7.00 is issued in accordance with M.G.L. c. 6, §§ 167A and 172, and in accordance with 28 CFR, Part 20 as it relates to criminal justice information systems maintained by the Federal Bureau of Investigation (FBI)."), .nonoperative, 290875⟩,
  -- (2) 803 CMR 7.00 sets forth the roles, responsibilities, and policies that apply to all agencies and individuals either directly accessing the Criminal Justice Information System (CJIS) or using the data obtained from or through it.
  ⟨.purpose, "803 CMR 7.00", .yes, .no, "the roles, responsibilities, and policies that apply to all agencies and individuals either directly accessing the Criminal Justice Information System (CJIS) or using the data obtained from or through it", [], (.fact "the roles, responsibilities, and policies that apply to all agencies and individuals either directly accessing the Criminal Justice Information System (CJIS) or using the data obtained from or through it"), .review, 290876⟩,
  -- (3) 803 CMR 7.00 applies to all criminal justice agencies, as defined by both M.G.L. c. 6, § 167, and 28 CFR, Part 20, and to all individuals accessing, using, collecting, storing, or disseminating criminal justice information, including criminal history record information, obtained from or through CJIS or any other system or source to which the Department of Criminal Justice Information Systems (DCJIS) provides access.
  ⟨.scope, "803 CMR 7.00", .yes, .no, "all criminal justice agencies, as defined by both M.G.L. c. 6, § 167, and 28 CFR, Part 20, and to all individuals accessing, using, collecting, storing, or disseminating criminal justice information, including criminal history record information, obtained from or through CJIS or any other system or source to which the Department of Criminal Justice Information Systems (DCJIS) provides access", [], (.fact "all criminal justice agencies, as defined by both M.G.L. c. 6, § 167, and 28 CFR, Part 20, and to all individuals accessing, using, collecting, storing, or disseminating criminal justice information, including criminal history record information, obtained from or through CJIS or any other system or source to which the Department of Criminal Justice Information Systems (DCJIS) provides access"), .review, 290877⟩,
  -- (4) Nothing contained in 803 CMR 7.00 shall be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws.
  ⟨.duty, "Nothing contained in 803 CMR 7.00", .yes, .no, "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws", [], (.fact "be interpreted to limit the authority granted to the Criminal Record Review Board (CRRB) or to DCJIS by the Massachusetts General Laws"), .review, 290878⟩
]
def art16189 : Article := ⟨16189,"803 CMR 7.01",art16189p0⟩

-- 803 CMR 7.02 https://www.mass.gov/regulations/803-CMR-700-criminal-justice-information-system-cjis
def art16190p0 : Array Rule := #[
  -- All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry
  ⟨.statement, "", .yes, .no, "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry", [], (.fact "All definitions set forth in 803 CMR 2.00: Criminal Offender Record Information (CORI), 5.00: Criminal Offender Record Information (CORI) - Housing, 8.00: Obtaining Criminal Offender Record Information (CORI) for Research Purposes, 9.00: Victim Notification Registry"), .nonoperative, 290879⟩,
  -- (VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 7.02.
  ⟨.statement, "", .yes, .no, "(VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 7.02.", [], (.fact "(VNR), 10.00: Gun Transaction Recording and 11.00: Consumer Reporting Agency (CRA) are incorporated by reference in 803 CMR 7.02."), .nonoperative, 290880⟩,
  -- The following additional words and phrases as used in 803 CMR 7.00 shall have the following meanings: Agency Head.
  ⟨.duty, "The following additional words and phrases as used in 803 CMR 7.00", .yes, .no, "have the following meanings: Agency Head", [], (.fact "have the following meanings: Agency Head"), .review, 290881⟩,
  -- The chief law enforcement or criminal justice official (e.g., Chief of Police, Colonel, Commissioner, Executive Director, etc.) at an agency with access to CJIS or the information contained therein.
  ⟨.statement, "", .yes, .no, "The chief law enforcement or criminal justice official (e.g., Chief of Police, Colonel, Commissioner, Executive Director, etc.) at an agency with access to CJIS or the information contained therein.", [], (.fact "The chief law enforcement or criminal justice official (e.g., Chief of Police, Colonel, Commissioner, Executive Director, etc.) at an agency with access to CJIS or the information contained therein."), .nonoperative, 290882⟩,
  -- Authorized Criminal Justice Purpose.
  ⟨.statement, "", .yes, .no, "Authorized Criminal Justice Purpose.", [], (.fact "Authorized Criminal Justice Purpose."), .nonoperative, 290883⟩,
  -- Any purpose described in the definition of criminal justice agency at M.G.L. c. 6, § 167(a), (b), or (c) which the agency in question is authorized by law to perform and which the user in question is authorized by the agency to perform in the user's official capacity.
  ⟨.statement, "", .yes, .no, "Any purpose described in the definition of criminal justice agency at M.G.L. c. 6, § 167(a), (b), or (c) which the agency in question is authorized by law to perform and which the user in question is authorized by the agency to perform in the user's official capacity.", [], (.fact "Any purpose described in the definition of criminal justice agency at M.G.L. c. 6, § 167(a), (b), or (c) which the agency in question is authorized by law to perform and which the user in question is authorized by the agency to perform in the user's official capacity."), .nonoperative, 290884⟩,
  -- Authorized criminal justice purposes shall also include use of the Criminal Justice Information System for criminal justice employment and background checks as well as licensing where the criminal justice agency is the licensing authority.
  ⟨.duty, "Authorized criminal justice purposes", (.fact "where the criminal justice agency is the licensing authority"), .no, "also include use of the Criminal Justice Information System for criminal justice employment and background checks as well as licensing", [], (.fact "also include use of the Criminal Justice Information System for criminal justice employment and background checks as well as licensing"), .review, 290885⟩,
  -- Backup CJIS Representative. An employee of a criminal justice agency designated by the agency head to be the agency's secondary point of contact with DCJIS.
  ⟨.definition, "Backup CJIS Representative", .yes, .no, "An employee of a criminal justice agency designated by the agency head to be the agency's secondary point of contact with DCJIS", [], (.fact "An employee of a criminal justice agency designated by the agency head to be the agency's secondary point of contact with DCJIS"), .review, 290886⟩,
  -- Criminal History Record Information (CHRI).
  ⟨.statement, "", .yes, .no, "Criminal History Record Information (CHRI).", [], (.fact "Criminal History Record Information (CHRI)."), .nonoperative, 290887⟩,
  -- Criminal history record information means information collected on individuals by criminal justice agencies anywhere in the United States or its territories, which information consists of identifiable descriptions and notations of arrests, detentions, indictments, informations, or other formal criminal charges, and any disposition arising therefrom, including acquittal, sentencing, correctional supervision, and release.
  ⟨.definition, "Criminal history record information", .yes, .no, "information collected on individuals by criminal justice agencies anywhere in the United States or its territories, which information consists of identifiable descriptions and notations of arrests, detentions, indictments, informations, or other formal criminal charges, and any disposition arising therefrom, including acquittal, sentencing, correctional supervision, and release", [], (.fact "information collected on individuals by criminal justice agencies anywhere in the United States or its territories, which information consists of identifiable descriptions and notations of arrests, detentions, indictments, informations, or other formal criminal charges, and any disposition arising therefrom, including acquittal, sentencing, correctional supervision, and release"), .review, 290888⟩,
  -- CHRI does not include identification information such as fingerprint records if such information does not indicate the individual's involvement with the criminal justice system.
  ⟨.exclusion, "CHRI", (.fact "if such information does not indicate the individual's involvement with the criminal justice system"), .no, "identification information such as fingerprint records", [], (.fact "identification information such as fingerprint records"), .review, 290889⟩,
  -- CJIS Authorized User. An employee within a criminal justice agency that is authorized to use CJIS in performance of the employee's official duties.
  ⟨.permission, "CJIS Authorized User. An employee within a criminal justice agency", (.fact "that"), .no, "use CJIS in performance of the employee's official duties", [], (.fact "use CJIS in performance of the employee's official duties"), .review, 290890⟩,
  -- Criminal Justice Agency (CJA). Pursuant to M.G.L. c. 6, § 167, criminal justice agencies are those agencies at all levels of government which perform as their principal function activities relating to:
  ⟨.statement, "", .yes, .no, "Criminal Justice Agency (CJA). Pursuant to M.G.L. c. 6, § 167, criminal justice agencies are those agencies at all levels of government which perform as their principal function activities relating to:", [], (.fact "Criminal Justice Agency (CJA). Pursuant to M.G.L. c. 6, § 167, criminal justice agencies are those agencies at all levels of government which perform as their principal function activities relating to:"), .nonoperative, 290891⟩,
  -- (a) crime prevention, including research or the sponsorship of research;
  ⟨.statement, "", .yes, .no, "(a) crime prevention, including research or the sponsorship of research;", [], (.fact "(a) crime prevention, including research or the sponsorship of research;"), .nonoperative, 290892⟩,
  -- (b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of criminal offenders;
  ⟨.statement, "", .yes, .no, "(b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of criminal offenders;", [], (.fact "(b) the apprehension, prosecution, adjudication, incarceration, or rehabilitation of criminal offenders;"), .nonoperative, 290893⟩,
  -- or (c) the collection, storage, dissemination, or usage of criminal offender record information.
  ⟨.statement, "", .yes, .no, "or (c) the collection, storage, dissemination, or usage of criminal offender record information.", [], (.fact "or (c) the collection, storage, dissemination, or usage of criminal offender record information."), .nonoperative, 290894⟩,
  -- Pursuant to 28 CFR § 20.3(g), criminal justice agencies also includes courts and any governmental agency or any subunit thereof that performs the administration of criminal justice pursuant to a statute or executive order, and that allocates a substantial part of its annual budget to the administration of criminal justice, including state and federal Inspector General Offices.
  ⟨.inclusion, "Pursuant to 28 CFR § 20.3(g), criminal justice agencies also", .yes, .no, "courts and any governmental agency or any subunit thereof that performs the administration of criminal justice pursuant to a statute or executive order, and that allocates a substantial part of its annual budget to the administration of criminal justice, including state and federal Inspector General Offices", [], (.fact "courts and any governmental agency or any subunit thereof that performs the administration of criminal justice pursuant to a statute or executive order, and that allocates a substantial part of its annual budget to the administration of criminal justice, including state and federal Inspector General Offices"), .review, 290895⟩,
  -- Criminal Justice Information System (CJIS).
  ⟨.statement, "", .yes, .no, "Criminal Justice Information System (CJIS).", [], (.fact "Criminal Justice Information System (CJIS)."), .nonoperative, 290896⟩,
  -- Local, state, regional, interstate, and/or federal information systems, including databases, computer applications, and data networks, used by any criminal justice agency for collecting, storing, sharing, or providing any law enforcement intelligence or any identification or locating information of any individual for criminal justice purposes.
  ⟨.statement, "", .yes, .no, "Local, state, regional, interstate, and/or federal information systems, including databases, computer applications, and data networks, used by any criminal justice agency for collecting, storing, sharing, or providing any law enforcement intelligence or any identification or locating information of any individual for criminal justice purposes.", [], (.fact "Local, state, regional, interstate, and/or federal information systems, including databases, computer applications, and data networks, used by any criminal justice agency for collecting, storing, sharing, or providing any law enforcement intelligence or any identification or locating information of any individual for criminal justice purposes."), .nonoperative, 290897⟩,
  -- Criminal Justice Information System (CJIS) specifically includes, but is not limited to, public safety information systems such as CJISWeb, NCIC, and any law enforcement intelligence database.
  ⟨.inclusion, "Criminal Justice Information System (CJIS) specifically", .yes, .no, "but is not limited to, public safety information systems such as CJISWeb, NCIC, and any law enforcement intelligence database", [], (.fact "but is not limited to, public safety information systems such as CJISWeb, NCIC, and any law enforcement intelligence database"), .review, 290898⟩,
  -- CJIS Representative. An employee of a criminal justice agency designated by the agency head to be the agency's primary point of contact with DCJIS.
  ⟨.definition, "CJIS Representative", .yes, .no, "An employee of a criminal justice agency designated by the agency head to be the agency's primary point of contact with DCJIS", [], (.fact "An employee of a criminal justice agency designated by the agency head to be the agency's primary point of contact with DCJIS"), .review, 290899⟩,
  -- CJIS Systems Agency (CSA). The agency designated by the FBI to provide management control of FBI CJIS systems within a state.
  ⟨.definition, "CJIS Systems Agency (CSA)", .yes, .no, "The agency designated by the FBI to provide management control of FBI CJIS systems within a state", [], (.fact "The agency designated by the FBI to provide management control of FBI CJIS systems within a state"), .review, 290900⟩,
  -- The CSA for Massachusetts is DCJIS.
  ⟨.statement, "", .yes, .no, "The CSA for Massachusetts is DCJIS.", [], (.fact "The CSA for Massachusetts is DCJIS."), .nonoperative, 290901⟩,
  -- CJIS Systems Officer (CSO). The individual designated by the CSA within a state who maintains management oversight of FBI CJIS systems on behalf of the FBI.
  ⟨.definition, "CJIS Systems Officer (CSO)", .yes, .no, "The individual designated by the CSA within a state who maintains management oversight of FBI CJIS systems on behalf of the FBI", [], (.fact "The individual designated by the CSA within a state who maintains management oversight of FBI CJIS systems on behalf of the FBI"), .review, 290902⟩
]
def art16190p1 : Array Rule := #[
  -- The CSO for Massachusetts is an employee of DCJIS.
  ⟨.statement, "", .yes, .no, "The CSO for Massachusetts is an employee of DCJIS.", [], (.fact "The CSO for Massachusetts is an employee of DCJIS."), .nonoperative, 290903⟩,
  -- CJIS Technical Representative. An employee of a criminal justice agency designated by the agency head to serve as the technical liaison with DCJIS.
  ⟨.definition, "CJIS Technical Representative", .yes, .no, "An employee of a criminal justice agency designated by the agency head to serve as the technical liaison with DCJIS", [], (.fact "An employee of a criminal justice agency designated by the agency head to serve as the technical liaison with DCJIS"), .review, 290904⟩,
  -- CJIS User Agreement. An agreement executed between DCJIS and an authorized criminal justice agency that sets forth the rules and responsibilities for accessing and using information maintained within CJIS or shared via a CJIS network.
  ⟨.definition, "CJIS User Agreement", .yes, .no, "An agreement executed between DCJIS and an authorized criminal justice agency that sets forth the rules and responsibilities for accessing and using information maintained within CJIS or shared via a CJIS network", [], (.fact "An agreement executed between DCJIS and an authorized criminal justice agency that sets forth the rules and responsibilities for accessing and using information maintained within CJIS or shared via a CJIS network"), .review, 290905⟩,
  -- As referenced in 803 CMR 7.00, CJIS User Agreement is synonymous with a DCJIS Policy.
  ⟨.statement, "", .yes, .no, "As referenced in 803 CMR 7.00, CJIS User Agreement is synonymous with a DCJIS Policy.", [], (.fact "As referenced in 803 CMR 7.00, CJIS User Agreement is synonymous with a DCJIS Policy."), .nonoperative, 290906⟩,
  -- FBI CJIS Security Policy (CSP). The FBI CJIS Division document that describes the security requirements to which all CJIS user agencies shall adhere.
  ⟨.duty, "FBI CJIS Security Policy (CSP). The FBI CJIS Division document", (.fact "that describes the security requirements to which all CJIS user agencies"), .no, "adhere", [], (.fact "adhere"), .review, 290907⟩,
  -- A copy of this document is publicly available on the FBI CJIS Division's website.
  ⟨.statement, "", .yes, .no, "A copy of this document is publicly available on the FBI CJIS Division's website.", [], (.fact "A copy of this document is publicly available on the FBI CJIS Division's website."), .nonoperative, 290908⟩,
  -- Global Justice and Public Safety User Agreement.
  ⟨.statement, "", .yes, .no, "Global Justice and Public Safety User Agreement.", [], (.fact "Global Justice and Public Safety User Agreement."), .nonoperative, 290909⟩,
  -- An agreement executed between DCJIS and an authorized criminal justice agency that sets forth the rules and responsibilities for accessing and using criminal justice information maintained in systems other than those maintained or shared by DCJIS.
  ⟨.purpose, "An agreement executed between DCJIS and an authorized criminal justice agency", (.fact "that"), (.fact "other than those maintained or shared by DCJIS"), "the rules and responsibilities for accessing and using criminal justice information maintained in systems", [], (.fact "the rules and responsibilities for accessing and using criminal justice information maintained in systems"), .review, 290910⟩,
  -- Offense-based Tracking Number (OBTN).
  ⟨.statement, "", .yes, .no, "Offense-based Tracking Number (OBTN).", [], (.fact "Offense-based Tracking Number (OBTN)."), .nonoperative, 290911⟩,
  -- A unique identifying number assigned by a police department or other criminal justice agency to each arrest event associated with a Massachusetts criminal offense or offenses.
  ⟨.statement, "", .yes, .no, "A unique identifying number assigned by a police department or other criminal justice agency to each arrest event associated with a Massachusetts criminal offense or offenses.", [], (.fact "A unique identifying number assigned by a police department or other criminal justice agency to each arrest event associated with a Massachusetts criminal offense or offenses."), .nonoperative, 290912⟩,
  -- The construct of each OBTN shall conform to the format established by the Executive Office of Public Safety and Security.
  ⟨.duty, "The construct of each OBTN", .yes, .no, "conform to the format established by the Executive Office of Public Safety and Security", [], (.fact "conform to the format established by the Executive Office of Public Safety and Security"), .review, 290913⟩,
  -- An offender may have multiple OBTN numbers.
  ⟨.permission, "An offender", .yes, .no, "have multiple OBTN numbers", [], (.fact "have multiple OBTN numbers"), .draft, 290914⟩,
  -- Originating Agency Identifier (ORI).
  ⟨.statement, "", .yes, .no, "Originating Agency Identifier (ORI).", [], (.fact "Originating Agency Identifier (ORI)."), .nonoperative, 290915⟩,
  -- A unique identifier assigned by the FBI CJIS Division to each agency authorized to access or submit data to FBI CJIS information systems.
  ⟨.statement, "", .yes, .no, "A unique identifier assigned by the FBI CJIS Division to each agency authorized to access or submit data to FBI CJIS information systems.", [], (.fact "A unique identifier assigned by the FBI CJIS Division to each agency authorized to access or submit data to FBI CJIS information systems."), .nonoperative, 290916⟩,
  -- Public Safety Information System. Any database, application, system, or network service facilitated, managed, or provided by or through DCJIS and used by criminal justice agencies for any authorized criminal justice purpose.
  ⟨.definition, "Public Safety Information System", .yes, .no, "Any database, application, system, or network service facilitated, managed, or provided by or through DCJIS and used by criminal justice agencies for any authorized criminal justice purpose", [], (.fact "Any database, application, system, or network service facilitated, managed, or provided by or through DCJIS and used by criminal justice agencies for any authorized criminal justice purpose"), .review, 290917⟩
]
def art16190 : Article := ⟨16190,"803 CMR 7.02",(art16190p0 ++ art16190p1)⟩

-- 803 CMR 7.03 https://www.mass.gov/regulations/803-CMR-700-criminal-justice-information-system-cjis
def art16191p0 : Array Rule := #[
  -- (1) To access CJIS, a CJA shall request access through DCJIS.
  ⟨.duty, "To access CJIS, a CJA", .yes, .no, "request access through DCJIS", [], (.fact "request access through DCJIS"), .draft, 290918⟩,
  -- (2) A CJA accessing or seeking to gain access to local or Commonwealth criminal justice information systems shall meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02.
  ⟨.duty, "A CJA accessing or seeking to gain access to local or Commonwealth criminal justice information systems", .yes, .no, "meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02", [], (.fact "meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02"), .review, 290919⟩,
  -- (3) A CJA accessing or seeking to gain access to national criminal justice information systems shall meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02 and shall additionally meet the federal definition of a criminal justice agency found at 28 CFR § 20.3(g), and 803 CMR 7.02.
  ⟨.duty, "A CJA accessing or seeking to gain access to national criminal justice information systems", .yes, .no, "meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02 and shall additionally meet the federal definition of a criminal justice agency found at 28 CFR § 20.3(g), and 803 CMR 7.02", [], (.both (.fact "meet the definition of a criminal justice agency found at M.G.L. c. 6, § 167, and 803 CMR 7.02") (.fact "additionally meet the federal definition of a criminal justice agency found at 28 CFR § 20.3(g), and 803 CMR 7.02")), .review, 290920⟩,
  -- (4) Only those agencies which meet the definition of a criminal justice agency found at 28 CFR § 20.3(g) and meet any additional requirements imposed by the FBI shall be provided with an ORI.
  ⟨.duty, "Only those agencies", (.fact "which meet the definition of a criminal justice agency found at 28 CFR § 20.3(g) and meet any additional requirements imposed by the FBI"), .no, "be provided with an ORI", [], (.fact "be provided with an ORI"), .review, 290921⟩
]
def art16191 : Article := ⟨16191,"803 CMR 7.03",art16191p0⟩

-- 803 CMR 7.04 https://www.mass.gov/regulations/803-CMR-700-criminal-justice-information-system-cjis
def art16192p0 : Array Rule := #[
  -- (1) State, national, and state-of-residency fingerprint-based background checks shall be conducted on all individuals, including vendors and contractors, with unescorted access to secure areas of a CJA as required by the CSP.
  ⟨.duty, "State, national, and state-of-residency fingerprint-based background checks", .yes, .no, "be conducted on all individuals, including vendors and contractors, with unescorted access to secure areas of a CJA as required by the CSP", [], (.fact "be conducted on all individuals, including vendors and contractors, with unescorted access to secure areas of a CJA as required by the CSP"), .review, 290922⟩,
  -- These checks are also required for individuals who have direct access to the CJIS system or to local systems and networks which connect to a CJIS network.
  ⟨.statement, "", .yes, .no, "These checks are also required for individuals who have direct access to the CJIS system or to local systems and networks which connect to a CJIS network.", [], (.fact "These checks are also required for individuals who have direct access to the CJIS system or to local systems and networks which connect to a CJIS network."), .nonoperative, 290923⟩,
  -- These checks are also required for dispatchers and all information technology staff or vendors which work with or service the CJA, regardless of whether such persons are directly employed by the CJA and regardless of whether they have unescorted access to secure areas.
  ⟨.statement, "", .yes, .no, "These checks are also required for dispatchers and all information technology staff or vendors which work with or service the CJA, regardless of whether such persons are directly employed by the CJA and regardless of whether they have unescorted access to secure areas.", [], (.fact "These checks are also required for dispatchers and all information technology staff or vendors which work with or service the CJA, regardless of whether such persons are directly employed by the CJA and regardless of whether they have unescorted access to secure areas."), .nonoperative, 290924⟩
]
def art16192 : Article := ⟨16192,"803 CMR 7.04",art16192p0⟩

-- 803 CMR 7.05 https://www.mass.gov/regulations/803-CMR-700-criminal-justice-information-system-cjis
def art16193p0 : Array Rule := #[
  -- (1) Municipal and regional information systems and networks used to access CJIS or connected to a CJIS network shall comply with the standards identified within the latest version of the CSP.
  ⟨.duty, "Municipal and regional information systems and networks used to access CJIS or connected to a CJIS network", .yes, .no, "comply with the standards identified within the latest version of the CSP", [], (.fact "comply with the standards identified within the latest version of the CSP"), .draft, 290925⟩
]
def art16193 : Article := ⟨16193,"803 CMR 7.05",art16193p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art16107, art16108, art16109, art16110, art16111, art16112, art16113, art16114, art16115, art16116, art16117, art16118, art16119, art16120, art16121, art16122, art16123, art16124, art16125, art16126, art16127, art16128, art16129, art16130, art16131, art16132, art16133, art16134, art16135, art16136, art16137, art16138, art16139, art16140, art16141, art16142, art16143, art16144, art16145, art16146, art16147, art16148, art16149, art16150, art16151, art16152, art16153, art16154, art16155, art16156, art16157, art16158, art16159, art16160, art16161, art16162, art16163, art16164, art16165, art16166, art16167, art16168, art16169, art16170, art16171, art16172, art16173, art16174, art16175, art16176, art16177, art16178, art16179, art16180, art16181, art16182, art16183, art16184, art16185, art16186, art16187, art16188, art16189, art16190, art16191, art16192, art16193]

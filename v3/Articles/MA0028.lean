import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 105 CMR 130.628 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2362p0 : Array Rule := #[
  -- (A) Each maternal and newborn service shall comply with reporting requirements in accordance with Department guidelines.
  ⟨.duty, "Each maternal and newborn service", .yes, .no, "comply with reporting requirements in accordance with Department guidelines", [], (.fact "comply with reporting requirements in accordance with Department guidelines"), .draft, 36470⟩,
  -- (B) The hospital shall report the death of a pregnant woman during any stage of gestation, labor or delivery or the death of a woman within 90 days of delivery or termination of pregnancy to the Department in accordance with Department guidelines.
  ⟨.duty, "The hospital", .yes, .no, "report the death of a pregnant woman during any stage of gestation, labor or delivery or the death of a woman within 90 days of delivery or termination of pregnancy to the Department in accordance with Department guidelines", [⟨"within 90 days",.le,90,1,"day"⟩], (.fact "report the death of a pregnant woman during any stage of gestation, labor or delivery or the death of a woman within 90 days of delivery or termination of pregnancy to the Department in accordance with Department guidelines"), .review, 36471⟩
]
def art2362 : Article := ⟨2362,"105 CMR 130.628",art2362p0⟩

-- 105 CMR 130.630 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2363p0 : Array Rule := #[
  -- The Level I capabilities include the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IB, IIA, IIB or Level III services.
  ⟨.inclusion, "The Level I capabilities", .yes, .no, "the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IB, IIA, IIB or Level III services", [], (.fact "the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IB, IIA, IIB or Level III services"), .review, 36472⟩,
  -- The Level 1 service provides for the care and management of well newborns, stable infants born at 35 weeks gestation, including stable retro-transferred infants not needing Level IB, IIA, IIB or III services.
  ⟨.purpose, "The Level 1 service", .yes, .no, "the care and management of well newborns, stable infants born at 35 weeks gestation, including stable retro-transferred infants not needing Level IB, IIA, IIB or III services", [], (.fact "the care and management of well newborns, stable infants born at 35 weeks gestation, including stable retro-transferred infants not needing Level IB, IIA, IIB or III services"), .review, 36473⟩,
  -- The Level I Service shall meet all of the General Requirements for Maternal and Newborn Services contained in 105 CMR 130.601 through 130.628 and, in addition, the following:
  ⟨.duty, "The Level I Service", .yes, .no, "meet all of the General Requirements for Maternal and Newborn Services contained in 105 CMR 130.601 through 130.628 and, in addition, the following", [], (.fact "meet all of the General Requirements for Maternal and Newborn Services contained in 105 CMR 130.601 through 130.628 and, in addition, the following"), .review, 36474⟩,
  -- (A) Administration and Staffing. (1) An obstetrician certified by the American Board of Obstetrics and Gynecology shall be designated as medical director of the maternal service.
  ⟨.duty, "Administration and Staffing. (1) An obstetrician certified by the American Board of Obstetrics and Gynecology", .yes, .no, "be designated as medical director of the maternal service", [], (.fact "be designated as medical director of the maternal service"), .review, 36475⟩,
  -- The medical director or his or her designee shall be available on-call 24 hours a day.
  ⟨.duty, "The medical director or his or her designee", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36476⟩,
  -- (2) A physician certified by the American Board of Pediatrics and experienced in the care of newborns shall be designated as medical director of the newborn service.
  ⟨.duty, "A physician certified by the American Board of Pediatrics and experienced in the care of newborns", .yes, .no, "be designated as medical director of the newborn service", [], (.fact "be designated as medical director of the newborn service"), .review, 36477⟩,
  -- The medical director or his or her designee shall be available on-call 24 hours a day.
  ⟨.duty, "The medical director or his or her designee", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36478⟩,
  -- (3) The medical directors of the maternal service and the newborn service shall collaborate in the overall medical management of the maternal and newborn service.
  ⟨.duty, "The medical directors of the maternal service and the newborn service", .yes, .no, "collaborate in the overall medical management of the maternal and newborn service", [], (.fact "collaborate in the overall medical management of the maternal and newborn service"), .review, 36479⟩,
  -- (4) An obstetrician with full privileges shall be available on-call 24 hours a day.
  ⟨.duty, "An obstetrician with full privileges", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36480⟩,
  -- (5) A pediatrician, family practitioner or a neonatal nurse practitioner with full privileges shall be available on-call 24 hours a day.
  ⟨.duty, "A pediatrician, family practitioner or a neonatal nurse practitioner with full privileges", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36481⟩,
  -- (6) A registered nurse designated by the hospital shall be accountable for the 24 hour nursing management of the Level I service.
  ⟨.duty, "A registered nurse designated by the hospital", .yes, .no, "be accountable for the 24 hour nursing management of the Level I service", [], (.fact "be accountable for the 24 hour nursing management of the Level I service"), .review, 36482⟩,
  -- At a minimum, this nurse shall be baccalaureate prepared (master’s preferred) and have at least two years experience in the care of stable newborns.
  ⟨.duty, "At a minimum, this nurse", .yes, .no, "be baccalaureate prepared (master’s preferred) and have at least two years experience in the care of stable newborns", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "be baccalaureate prepared (master’s preferred) and have at least two years experience in the care of stable newborns"), .review, 36483⟩,
  -- (7) A registered nurse educator, prepared at the baccalaureate level, shall have dedicated responsibility for coordinating and providing educational and training activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service.
  ⟨.duty, "A registered nurse educator, prepared at the baccalaureate level", .yes, .no, "have dedicated responsibility for coordinating and providing educational and training activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service", [], (.fact "have dedicated responsibility for coordinating and providing educational and training activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service"), .review, 36484⟩,
  -- (8) Anesthesiologists shall be available in-house or on-call such that emergency cesarean deliveries can be started within 30 minutes of the recognition of the need for the procedure.
  ⟨.duty, "Anesthesiologists", .yes, .no, "be available in-house or on-call such that emergency cesarean deliveries can be started within 30 minutes of the recognition of the need for the procedure", [⟨"within 30 minutes",.le,30,1,"minute"⟩], (.fact "be available in-house or on-call such that emergency cesarean deliveries can be started within 30 minutes of the recognition of the need for the procedure"), .review, 36485⟩,
  -- (B) Services. The Level I Maternal and Newborn Service shall provide the following services:
  ⟨.duty, "Services. The Level I Maternal and Newborn Service", .yes, .no, "provide the following services", [], (.fact "provide the following services"), .review, 36486⟩,
  -- (1) Social risk assessment and social work services provided by a licensed social worker(s) with experience in social assessment of and planning for perinatal patients (mother/infant dyad), as determined appropriate by the patient(s) health care team.
  ⟨.statement, "", .yes, .no, "(1) Social risk assessment and social work services provided by a licensed social worker(s) with experience in social assessment of and planning for perinatal patients (mother/infant dyad), as determined appropriate by the patient(s) health care team.", [], (.fact "(1) Social risk assessment and social work services provided by a licensed social worker(s) with experience in social assessment of and planning for perinatal patients (mother/infant dyad), as determined appropriate by the patient(s) health care team."), .nonoperative, 36487⟩,
  -- These services may be provided by the hospital social service department or through contracted services with public or private social service agencies.
  ⟨.permission, "These services", .yes, .no, "be provided by the hospital social service department or through contracted services with public or private social service agencies", [], (.fact "be provided by the hospital social service department or through contracted services with public or private social service agencies"), .review, 36488⟩,
  -- (2) Nutritional consultation by a dietician registered by the Commission on Dietetic Registration and experienced in maternal and newborn nutritional needs available seven days a week, as determined appropriate by the patient(s) health care team.
  ⟨.statement, "", .yes, .no, "(2) Nutritional consultation by a dietician registered by the Commission on Dietetic Registration and experienced in maternal and newborn nutritional needs available seven days a week, as determined appropriate by the patient(s) health care team.", [], (.fact "(2) Nutritional consultation by a dietician registered by the Commission on Dietetic Registration and experienced in maternal and newborn nutritional needs available seven days a week, as determined appropriate by the patient(s) health care team."), .nonoperative, 36489⟩,
  -- (3) Medical risk assessment and early identification of high-risk maternal, fetal and newborn patients, including access to or consultation with subspecialty services 24 hours a day.
  ⟨.statement, "", .yes, .no, "(3) Medical risk assessment and early identification of high-risk maternal, fetal and newborn patients, including access to or consultation with subspecialty services 24 hours a day.", [], (.fact "(3) Medical risk assessment and early identification of high-risk maternal, fetal and newborn patients, including access to or consultation with subspecialty services 24 hours a day."), .nonoperative, 36490⟩,
  -- (4) Continuous internal and external electronic fetal monitoring and auscultation.
  ⟨.statement, "", .yes, .no, "(4) Continuous internal and external electronic fetal monitoring and auscultation.", [], (.fact "(4) Continuous internal and external electronic fetal monitoring and auscultation."), .nonoperative, 36491⟩,
  -- (5) Blood for transfusions including O negative and fresh frozen plasma 24 hours a day.
  ⟨.statement, "", .yes, .no, "(5) Blood for transfusions including O negative and fresh frozen plasma 24 hours a day.", [], (.fact "(5) Blood for transfusions including O negative and fresh frozen plasma 24 hours a day."), .nonoperative, 36492⟩,
  -- (6) Respiratory therapists shall be available on call 24 hours a day.
  ⟨.duty, "Respiratory therapists", .yes, .no, "be available on call 24 hours a day", [], (.fact "be available on call 24 hours a day"), .review, 36493⟩,
  -- (7) Radiology services, including portable x-ray and ultrasound on-call 24 hours a day.
  ⟨.statement, "", .yes, .no, "(7) Radiology services, including portable x-ray and ultrasound on-call 24 hours a day.", [], (.fact "(7) Radiology services, including portable x-ray and ultrasound on-call 24 hours a day."), .nonoperative, 36494⟩,
  -- (8) Clinical laboratory services, including microchemistry, on-call 24 hours a day.
  ⟨.statement, "", .yes, .no, "(8) Clinical laboratory services, including microchemistry, on-call 24 hours a day.", [], (.fact "(8) Clinical laboratory services, including microchemistry, on-call 24 hours a day."), .nonoperative, 36495⟩
]
def art2363p1 : Array Rule := #[
  -- (9) Ongoing care, monitoring, stabilization, and resuscitation, available 24 hours a day for infants born in-house and for retrotransfers.
  ⟨.statement, "", .yes, .no, "(9) Ongoing care, monitoring, stabilization, and resuscitation, available 24 hours a day for infants born in-house and for retrotransfers.", [], (.fact "(9) Ongoing care, monitoring, stabilization, and resuscitation, available 24 hours a day for infants born in-house and for retrotransfers."), .nonoperative, 36496⟩,
  -- (10) Registered pharmacist services, available at a minimum by telephone consultation, with access to, at minimum, neonatal, pediatric and maternal pharmacological resources, and 24-hour access to emergency drugs.
  ⟨.statement, "", .yes, .no, "(10) Registered pharmacist services, available at a minimum by telephone consultation, with access to, at minimum, neonatal, pediatric and maternal pharmacological resources, and 24-hour access to emergency drugs.", [], (.fact "(10) Registered pharmacist services, available at a minimum by telephone consultation, with access to, at minimum, neonatal, pediatric and maternal pharmacological resources, and 24-hour access to emergency drugs."), .nonoperative, 36497⟩,
  -- (11) Emergency cesarean surgical birth within 30 minutes of the decision to perform the procedure.
  ⟨.statement, "", .yes, .no, "(11) Emergency cesarean surgical birth within 30 minutes of the decision to perform the procedure.", [], (.fact "(11) Emergency cesarean surgical birth within 30 minutes of the decision to perform the procedure."), .nonoperative, 36498⟩,
  -- (B) Policies and Procedures. The Level I Maternal and Newborn Service shall develop those policies and procedures listed in 105 CMR 130.601 through 130.628 and other policies and procedures as deemed appropriate by the hospital perinatal committee.
  ⟨.duty, "Policies and Procedures. The Level I Maternal and Newborn Service", .yes, .no, "develop those policies and procedures listed in 105 CMR 130.601 through 130.628 and other policies and procedures as deemed appropriate by the hospital perinatal committee", [], (.fact "develop those policies and procedures listed in 105 CMR 130.601 through 130.628 and other policies and procedures as deemed appropriate by the hospital perinatal committee"), .review, 36499⟩,
  -- Such policies shall be submitted to the Department upon request.
  ⟨.duty, "Such policies", (.fact "upon request"), .no, "be submitted to the Department", [], (.fact "be submitted to the Department"), .review, 36500⟩,
  -- (C) Level IB Service Designation. The services capabilities include the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IIA, IIB or Level III services.
  ⟨.inclusion, "Level IB Service Designation. The services capabilities", .yes, .no, "the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IIA, IIB or Level III services", [], (.fact "the management of uncomplicated pregnancies and the management of pregnancy complications not requiring the facilities and resources of Level IIA, IIB or Level III services"), .review, 36501⟩,
  -- Provides for the care and management of well newborns, stable infants born at ;
  ⟨.purpose, "", .yes, .no, "the care and management of well newborns, stable infants born at", [], (.fact "the care and management of well newborns, stable infants born at"), .review, 36502⟩,
  -- 35 weeks gestation, including stable retro- transferred infants not needing Level IIA, IIB or III services.
  ⟨.statement, "", .yes, .no, "35 weeks gestation, including stable retro- transferred infants not needing Level IIA, IIB or III services.", [], (.fact "35 weeks gestation, including stable retro- transferred infants not needing Level IIA, IIB or III services."), .nonoperative, 36503⟩,
  -- A Level I service may be designated as a Level IB service with a continuing care nursery service if the requirements of 105 CMR 130.630(E)(1) through (4) are met 24 hours a day, seven days a week:
  ⟨.permission, "A Level I service", (.fact "if the requirements of 105 CMR 130.630(E)(1) through (4) are met 24 hours a day, seven days a week"), .no, "be designated as a Level IB service with a continuing care nursery service", [], (.fact "be designated as a Level IB service with a continuing care nursery service"), .review, 36504⟩,
  -- (1) Administration and Staffing. (a) A physician certified by the American Board of Pediatrics with experience in the care of special care newborns shall be designated as the medical director of the Level IB Continuing Care Nursery Service.
  ⟨.duty, "Administration and Staffing. (a) A physician certified by the American Board of Pediatrics with experience in the care of special care newborns", .yes, .no, "be designated as the medical director of the Level IB Continuing Care Nursery Service", [], (.fact "be designated as the medical director of the Level IB Continuing Care Nursery Service"), .review, 36505⟩,
  -- The medical director or his or her designee shall be available on-call 24 hours a day.
  ⟨.duty, "The medical director or his or her designee", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36506⟩,
  -- (b) A pediatrician with Continuing Care Nursery privileges shall be available on-call 24 hours a day.
  ⟨.duty, "A pediatrician with Continuing Care Nursery privileges", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36507⟩,
  -- (c) Nursing. 1. The hospital shall designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Continuing Care Nursery service.
  ⟨.duty, "Nursing. 1. The hospital", .yes, .no, "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Continuing Care Nursery service", [], (.fact "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Continuing Care Nursery service"), .review, 36508⟩,
  -- At a minimum, such nurse shall be baccalaureate prepared (master’s preferred) and have additional education in the specialty area.
  ⟨.duty, "At a minimum, such nurse", .yes, .no, "be baccalaureate prepared (master’s preferred) and have additional education in the specialty area", [], (.fact "be baccalaureate prepared (master’s preferred) and have additional education in the specialty area"), .review, 36509⟩,
  -- She or he shall have at least two years’ experience in the specialty area and meet the qualifications for the management position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "have at least two years’ experience in the specialty area and meet the qualifications for the management position as defined by hospital policy", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "have at least two years’ experience in the specialty area and meet the qualifications for the management position as defined by hospital policy"), .review, 36510⟩,
  -- 2. The hospital shall provide a baccalaureate prepared nurse educator with dedicated responsibility for coordinating and providing education activities to enhance staff knowledge or relevant procedures and technological advances for staff of the maternal and newborn service.
  ⟨.duty, "2. The hospital", .yes, .no, "provide a baccalaureate prepared nurse educator with dedicated responsibility for coordinating and providing education activities to enhance staff knowledge or relevant procedures and technological advances for staff of the maternal and newborn service", [], (.fact "provide a baccalaureate prepared nurse educator with dedicated responsibility for coordinating and providing education activities to enhance staff knowledge or relevant procedures and technological advances for staff of the maternal and newborn service"), .review, 36511⟩,
  -- (d) A respiratory therapist with pediatric experience trained in neonatal transition and disease pathology (e.g.
  ⟨.statement, "", .yes, .no, "(d) A respiratory therapist with pediatric experience trained in neonatal transition and disease pathology (e.g.", [], (.fact "(d) A respiratory therapist with pediatric experience trained in neonatal transition and disease pathology (e.g."), .nonoperative, 36512⟩,
  -- NRP) shall be present in-house to provide consultation on oxygen therapy and equipment maintenance.
  ⟨.duty, "NRP)", .yes, .no, "be present in-house to provide consultation on oxygen therapy and equipment maintenance", [], (.fact "be present in-house to provide consultation on oxygen therapy and equipment maintenance"), .review, 36513⟩,
  -- (e) A medical engineer shall be responsible for the maintenance and safe functioning of specialized equipment per written hospital policy.
  ⟨.duty, "A medical engineer", .yes, .no, "be responsible for the maintenance and safe functioning of specialized equipment per written hospital policy", [], (.fact "be responsible for the maintenance and safe functioning of specialized equipment per written hospital policy"), .review, 36514⟩,
  -- (2) Services. For designation as a Level IB Continuing Care Nursery Service, the hospital shall provide Level I care and services as well as the following Level IB care and services 24 hours a day, seven days a week:
  ⟨.duty, "Services. For designation as a Level IB Continuing Care Nursery Service, the hospital", .yes, .no, "provide Level I care and services as well as the following Level IB care and services 24 hours a day, seven days a week", [], (.fact "provide Level I care and services as well as the following Level IB care and services 24 hours a day, seven days a week"), .review, 36515⟩,
  -- (a) Continuous oxygen administration and short term oxygen therapy via nasal cannula and/or oxyhood.
  ⟨.statement, "", .yes, .no, "(a) Continuous oxygen administration and short term oxygen therapy via nasal cannula and/or oxyhood.", [], (.fact "(a) Continuous oxygen administration and short term oxygen therapy via nasal cannula and/or oxyhood."), .nonoperative, 36516⟩,
  -- (b) Umbilical artery and vein line insertion and maintenance, and maintenance of peripheral inserted central catheter (PICC).
  ⟨.statement, "", .yes, .no, "(b) Umbilical artery and vein line insertion and maintenance, and maintenance of peripheral inserted central catheter (PICC).", [], (.fact "(b) Umbilical artery and vein line insertion and maintenance, and maintenance of peripheral inserted central catheter (PICC)."), .nonoperative, 36517⟩,
  -- (c) Long term antibiotic therapy via PICC.
  ⟨.statement, "", .yes, .no, "(c) Long term antibiotic therapy via PICC.", [], (.fact "(c) Long term antibiotic therapy via PICC."), .nonoperative, 36518⟩,
  -- (d) Gavage feedings. (e) Management of mild apnea of prematurity.
  ⟨.statement, "", .yes, .no, "(d) Gavage feedings. (e) Management of mild apnea of prematurity.", [], (.fact "(d) Gavage feedings. (e) Management of mild apnea of prematurity."), .nonoperative, 36519⟩
]
def art2363p2 : Array Rule := #[
  -- (f) Positive infant stimulation, as appropriate, including but not limited to tactile, kinesthetic, auditory and visual measures such as rocking, touching, and vocalization to support positive and reciprocal interaction between infant and parents.
  ⟨.statement, "", .yes, .no, "(f) Positive infant stimulation, as appropriate, including but not limited to tactile, kinesthetic, auditory and visual measures such as rocking, touching, and vocalization to support positive and reciprocal interaction between infant and parents.", [], (.fact "(f) Positive infant stimulation, as appropriate, including but not limited to tactile, kinesthetic, auditory and visual measures such as rocking, touching, and vocalization to support positive and reciprocal interaction between infant and parents."), .nonoperative, 36520⟩,
  -- (g) Radiology, including portable x-ray 24 hours a day.
  ⟨.statement, "", .yes, .no, "(g) Radiology, including portable x-ray 24 hours a day.", [], (.fact "(g) Radiology, including portable x-ray 24 hours a day."), .nonoperative, 36521⟩,
  -- Access to radiologist on staff, available daily to interpret neonatal studies, such as chest and abdominal radiographs and cranial ultrasounds.
  ⟨.statement, "", .yes, .no, "Access to radiologist on staff, available daily to interpret neonatal studies, such as chest and abdominal radiographs and cranial ultrasounds.", [], (.fact "Access to radiologist on staff, available daily to interpret neonatal studies, such as chest and abdominal radiographs and cranial ultrasounds."), .nonoperative, 36522⟩,
  -- (h) Clinical laboratory services including microchemistry, in-house 24 hours a day.
  ⟨.statement, "", .yes, .no, "(h) Clinical laboratory services including microchemistry, in-house 24 hours a day.", [], (.fact "(h) Clinical laboratory services including microchemistry, in-house 24 hours a day."), .nonoperative, 36523⟩,
  -- (i) Respiratory therapy services, in-house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(i) Respiratory therapy services, in-house, 24 hours a day.", [], (.fact "(i) Respiratory therapy services, in-house, 24 hours a day."), .nonoperative, 36524⟩,
  -- (j) Access to an ophthalmologist with experience diagnosing conditions such as retinopathy of prematurity.
  ⟨.statement, "", .yes, .no, "(j) Access to an ophthalmologist with experience diagnosing conditions such as retinopathy of prematurity.", [], (.fact "(j) Access to an ophthalmologist with experience diagnosing conditions such as retinopathy of prematurity."), .nonoperative, 36525⟩,
  -- (k) Access to the services of a developmental specialist.
  ⟨.statement, "", .yes, .no, "(k) Access to the services of a developmental specialist.", [], (.fact "(k) Access to the services of a developmental specialist."), .nonoperative, 36526⟩,
  -- (3) Policies and Procedures. The Level IB Continuing Care Nursery shall have written policies and procedures for the following:
  ⟨.duty, "Policies and Procedures. The Level IB Continuing Care Nursery", .yes, .no, "have written policies and procedures for the following", [], (.fact "have written policies and procedures for the following"), .review, 36527⟩,
  -- (a) Consultation with and/or transfer to a Level II or III service.
  ⟨.statement, "", .yes, .no, "(a) Consultation with and/or transfer to a Level II or III service.", [], (.fact "(a) Consultation with and/or transfer to a Level II or III service."), .nonoperative, 36528⟩,
  -- All infants requiring mechanical ventilation shall be transferred to a Level III unit.
  ⟨.duty, "All infants requiring mechanical ventilation", .yes, .no, "be transferred to a Level III unit", [], (.fact "be transferred to a Level III unit"), .review, 36529⟩,
  -- (b) The circumstances when the presence of a pediatrician designated to be responsible for newborn resuscitation and stabilization is required.
  ⟨.statement, "", .yes, .no, "(b) The circumstances when the presence of a pediatrician designated to be responsible for newborn resuscitation and stabilization is required.", [], (.fact "(b) The circumstances when the presence of a pediatrician designated to be responsible for newborn resuscitation and stabilization is required."), .nonoperative, 36530⟩,
  -- A pediatrician with sole responsibility for resuscitation shall be present during the delivery of an infant anticipated to require stabilization and during the period awaiting actual transfer of the infant to a Level II or III service.
  ⟨.duty, "A pediatrician with sole responsibility for resuscitation", .yes, .no, "be present during the delivery of an infant anticipated to require stabilization and during the period awaiting actual transfer of the infant to a Level II or III service", [], (.fact "be present during the delivery of an infant anticipated to require stabilization and during the period awaiting actual transfer of the infant to a Level II or III service"), .review, 36531⟩,
  -- (c) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Level IB Continuing Care Nursery.
  ⟨.statement, "", .yes, .no, "(c) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Level IB Continuing Care Nursery.", [], (.fact "(c) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Level IB Continuing Care Nursery."), .nonoperative, 36532⟩,
  -- (d) If therapeutic formulas are made on-site, preparation and sealing of containers to prevent tampering.
  ⟨.procedure, "", (.fact "If therapeutic formulas"), .no, "-site, preparation and sealing of containers to prevent tampering", [], (.fact "-site, preparation and sealing of containers to prevent tampering"), .review, 36533⟩,
  -- (e) Management of infants with mild apnea of prematurity, neonatal abstinence syndrome or substance exposure, a PICC line, oxygen therapy and feeding related issues.
  ⟨.statement, "", .yes, .no, "(e) Management of infants with mild apnea of prematurity, neonatal abstinence syndrome or substance exposure, a PICC line, oxygen therapy and feeding related issues.", [], (.fact "(e) Management of infants with mild apnea of prematurity, neonatal abstinence syndrome or substance exposure, a PICC line, oxygen therapy and feeding related issues."), .nonoperative, 36534⟩,
  -- (f) Other policies and procedures as deemed appropriate by the hospital perinatal committee.
  ⟨.statement, "", .yes, .no, "(f) Other policies and procedures as deemed appropriate by the hospital perinatal committee.", [], (.fact "(f) Other policies and procedures as deemed appropriate by the hospital perinatal committee."), .nonoperative, 36535⟩
]
def art2363 : Article := ⟨2363,"105 CMR 130.630",(art2363p0 ++ (art2363p1 ++ art2363p2))⟩

-- 105 CMR 130.640 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2364p0 : Array Rule := #[
  -- (A) Level IIA Service. Level IIA capabilities include the management of pregnancies of 34 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources of Level IIB or Level III services.
  ⟨.inclusion, "Level IIA Service. Level IIA capabilities", .yes, .no, "the management of pregnancies of 34 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources of Level IIB or Level III services", [], (.fact "the management of pregnancies of 34 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources of Level IIB or Level III services"), .review, 36536⟩,
  -- Level IIA capabilities include the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants).
  ⟨.inclusion, "Level IIA capabilities", .yes, .no, "the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants)", [], (.fact "the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants)"), .review, 36537⟩,
  -- A service shall be eligible to apply for designation as a Level IIA service with a special care nursery if one of the following conditions is met:
  ⟨.duty, "A service", (.fact "if one of the following conditions is met"), .no, "be eligible to apply for designation as a Level IIA service with a special care nursery", [], (.fact "be eligible to apply for designation as a Level IIA service with a special care nursery"), .review, 36538⟩,
  -- (1) the service has a minimum of 1,500 births per year in any one of the past three years prior to the initiation of the service designation request;
  ⟨.statement, "", .yes, .no, "(1) the service has a minimum of 1,500 births per year in any one of the past three years prior to the initiation of the service designation request;", [], (.fact "(1) the service has a minimum of 1,500 births per year in any one of the past three years prior to the initiation of the service designation request;"), .nonoperative, 36539⟩,
  -- or (2) the service has satisfactorily demonstrated to the Department that a minimum volume of 1,500 births per year will be reached in the next three years;
  ⟨.procedure, "or (2) the service has satisfactorily demonstrated to the Department", (.fact "that a minimum volume of 1,500 births per year"), .no, "be reached in the next three years", [], (.fact "be reached in the next three years"), .review, 36540⟩,
  -- or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIA quality and competency requirements and therefore the designation is warranted.
  ⟨.statement, "", .yes, .no, "or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIA quality and competency requirements and therefore the designation is warranted.", [], (.fact "or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIA quality and competency requirements and therefore the designation is warranted."), .nonoperative, 36541⟩,
  -- Following the designation, a Level IIA service shall maintain a minimum volume of 1,500 births.
  ⟨.duty, "Following the designation, a Level IIA service", .yes, .no, "maintain a minimum volume of 1,500 births", [], (.fact "maintain a minimum volume of 1,500 births"), .draft, 36542⟩,
  -- (B) Level IIB Service. Level IIB capabilities include the care and management of pregnancies of 32 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources a Level III service.
  ⟨.inclusion, "Level IIB Service. Level IIB capabilities", .yes, .no, "the care and management of pregnancies of 32 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources a Level III service", [], (.fact "the care and management of pregnancies of 32 weeks gestation or greater, and the management of pregnancy complications not requiring the facilities and resources a Level III service"), .review, 36543⟩,
  -- Level IIB capabilities include the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants).
  ⟨.inclusion, "Level IIB capabilities", .yes, .no, "the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants)", [], (.fact "the care and management of the stable to moderately ill newborn, well newborns, premature infants and infants who require special care services (including retro-transferred infants)"), .review, 36544⟩,
  -- Level IIB service includes the care of infants requiring Continuous Positive Airway Pressure (CPAP), in compliance with guidelines established by the Department.
  ⟨.inclusion, "Level IIB service", .yes, .no, "the care of infants requiring Continuous Positive Airway Pressure (CPAP), in compliance with guidelines established by the Department", [], (.fact "the care of infants requiring Continuous Positive Airway Pressure (CPAP), in compliance with guidelines established by the Department"), .review, 36545⟩,
  -- A service shall be eligible to apply for designation as a Level IIB service with special care nursery if one of the following conditions is met:
  ⟨.duty, "A service", (.fact "if one of the following conditions is met"), .no, "be eligible to apply for designation as a Level IIB service with special care nursery", [], (.fact "be eligible to apply for designation as a Level IIB service with special care nursery"), .review, 36546⟩,
  -- (1) the service has a minimum of 2,000 births per year in any one of the past three years prior to the initiation of the service designation request;
  ⟨.statement, "", .yes, .no, "(1) the service has a minimum of 2,000 births per year in any one of the past three years prior to the initiation of the service designation request;", [], (.fact "(1) the service has a minimum of 2,000 births per year in any one of the past three years prior to the initiation of the service designation request;"), .nonoperative, 36547⟩,
  -- or (2) the service has a minimum volume of 2,500 births for each of the two years after the designation as a Level IIA services;
  ⟨.statement, "", .yes, .no, "or (2) the service has a minimum volume of 2,500 births for each of the two years after the designation as a Level IIA services;", [], (.fact "or (2) the service has a minimum volume of 2,500 births for each of the two years after the designation as a Level IIA services;"), .nonoperative, 36548⟩,
  -- or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIB quality and competency requirements and therefore the designation is warranted.
  ⟨.statement, "", .yes, .no, "or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIB quality and competency requirements and therefore the designation is warranted.", [], (.fact "or (3) the service has satisfactorily demonstrated to the Department that the hospital meets Level IIB quality and competency requirements and therefore the designation is warranted."), .nonoperative, 36549⟩,
  -- Following the designation, a Level IIB service shall maintain a minimum volume of 2,000 births.
  ⟨.duty, "Following the designation, a Level IIB service", .yes, .no, "maintain a minimum volume of 2,000 births", [], (.fact "maintain a minimum volume of 2,000 births"), .draft, 36550⟩,
  -- (C) The Level IIA or IIB Community-based Maternal-Newborn Service shall meet the requirements of a Level I service and those requirements contained in 105 CMR 130.601 through 130.630 and 130.640(D) through (E), unless otherwise specified.
  ⟨.duty, "The Level IIA or IIB Community-based Maternal-Newborn Service", .yes, (.fact "unless otherwise specified"), "meet the requirements of a Level I service and those requirements contained in 105 CMR 130.601 through 130.630 and 130.640(D) through (E)", [], (.fact "meet the requirements of a Level I service and those requirements contained in 105 CMR 130.601 through 130.630 and 130.640(D) through (E)"), .review, 36551⟩,
  -- (D) Maternal Service. (1) Administration and Staffing.
  ⟨.statement, "", .yes, .no, "(D) Maternal Service. (1) Administration and Staffing.", [], (.fact "(D) Maternal Service. (1) Administration and Staffing."), .nonoperative, 36552⟩,
  -- (a) Nursing. 1. The hospital shall designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Level II service.
  ⟨.duty, "Nursing. 1. The hospital", .yes, .no, "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Level II service", [], (.fact "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Level II service"), .review, 36553⟩,
  -- At a minimum, such nurse shall be prepared at the baccalaureate level and have additional education in the specialty area.
  ⟨.duty, "At a minimum, such nurse", .yes, .no, "be prepared at the baccalaureate level and have additional education in the specialty area", [], (.fact "be prepared at the baccalaureate level and have additional education in the specialty area"), .review, 36554⟩,
  -- She or he shall also have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "also have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "also have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy"), .review, 36555⟩,
  -- 2. In a Level IIA service, a registered nurse educator, prepared at the baccalaureate level (master’s preferred) shall have dedicated responsibility for coordinating and providing education activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service.
  ⟨.duty, "2. In a Level IIA service, a registered nurse educator, prepared at the baccalaureate level (master’s preferred)", .yes, .no, "have dedicated responsibility for coordinating and providing education activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service", [], (.fact "have dedicated responsibility for coordinating and providing education activities to enhance staff knowledge of relevant procedures and technological advances for staff of the maternal and newborn service"), .review, 36556⟩,
  -- 3. In a Level IIB service, at a minimum a full time master’s prepared clinical nurse educator, preferably a specialist with clinical experience in perinatology or neonatology or a neonatal nurse practitioner shall be available with dedicated responsibility for coordinating education for maternal and newborn staff.
  ⟨.duty, "3. In a Level IIB service, at a minimum a full time master’s prepared clinical nurse educator, preferably a specialist with clinical experience in perinatology or neonatology or a neonatal nurse practitioner", .yes, .no, "be available with dedicated responsibility for coordinating education for maternal and newborn staff", [], (.fact "be available with dedicated responsibility for coordinating education for maternal and newborn staff"), .review, 36557⟩,
  -- (b) A licensed social worker with experience in maternal and child health shall be available to provide services to mothers and families.
  ⟨.duty, "A licensed social worker with experience in maternal and child health", .yes, .no, "be available to provide services to mothers and families", [], (.fact "be available to provide services to mothers and families"), .review, 36558⟩,
  -- (2) Services. Each Level II Maternal Service shall provide the following:
  ⟨.duty, "Services. Each Level II Maternal Service", .yes, .no, "provide the following", [], (.fact "provide the following"), .review, 36559⟩
]
def art2364p1 : Array Rule := #[
  -- (a) Radiology, in-house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(a) Radiology, in-house, 24 hours a day.", [], (.fact "(a) Radiology, in-house, 24 hours a day."), .nonoperative, 36560⟩,
  -- (b) Clinical laboratoryservices including microchemical fetal blood sample monitoring, in house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(b) Clinical laboratoryservices including microchemical fetal blood sample monitoring, in house, 24 hours a day.", [], (.fact "(b) Clinical laboratoryservices including microchemical fetal blood sample monitoring, in house, 24 hours a day."), .nonoperative, 36561⟩,
  -- (c) Ultrasound and amniocentesis services in-house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(c) Ultrasound and amniocentesis services in-house, 24 hours a day.", [], (.fact "(c) Ultrasound and amniocentesis services in-house, 24 hours a day."), .nonoperative, 36562⟩,
  -- (d) Specialty services for the mothers including, but not limited to, general surgery, cardiology, urology, internal medicine, hematology and neurology.
  ⟨.statement, "", .yes, .no, "(d) Specialty services for the mothers including, but not limited to, general surgery, cardiology, urology, internal medicine, hematology and neurology.", [], (.fact "(d) Specialty services for the mothers including, but not limited to, general surgery, cardiology, urology, internal medicine, hematology and neurology."), .nonoperative, 36563⟩,
  -- (e) Access to genetics counseling.
  ⟨.statement, "", .yes, .no, "(e) Access to genetics counseling.", [], (.fact "(e) Access to genetics counseling."), .nonoperative, 36564⟩,
  -- (3) Policies and Procedures. Each Level II Maternal Service shall have written policies and procedures as required by 105 CMR 130.601 through 130.628 and, in addition, the following:
  ⟨.duty, "Policies and Procedures. Each Level II Maternal Service", .yes, .no, "have written policies and procedures as required by 105 CMR 130.601 through 130.628 and, in addition, the following", [], (.fact "have written policies and procedures as required by 105 CMR 130.601 through 130.628 and, in addition, the following"), .review, 36565⟩,
  -- (a) n organized plan for a team approach to deliveries that requires the presence of a pediatrician and an anesthesiologist in the delivery room and properly defines their responsibilities.
  ⟨.statement, "", .yes, .no, "(a) n organized plan for a team approach to deliveries that requires the presence of a pediatrician and an anesthesiologist in the delivery room and properly defines their responsibilities.", [], (.fact "(a) n organized plan for a team approach to deliveries that requires the presence of a pediatrician and an anesthesiologist in the delivery room and properly defines their responsibilities."), .nonoperative, 36566⟩,
  -- The hospital’s perinatal committee shall establish policies, definitions, and conditions of delivery requiring a team approach.
  ⟨.duty, "The hospital’s perinatal committee", .yes, .no, "establish policies, definitions, and conditions of delivery requiring a team approach", [], (.fact "establish policies, definitions, and conditions of delivery requiring a team approach"), .review, 36567⟩,
  -- (b) Other policies and procedures as deemed appropriate by the hospital perinatal committee.
  ⟨.statement, "", .yes, .no, "(b) Other policies and procedures as deemed appropriate by the hospital perinatal committee.", [], (.fact "(b) Other policies and procedures as deemed appropriate by the hospital perinatal committee."), .nonoperative, 36568⟩,
  -- Such policies shall be submitted to the Department upon request.
  ⟨.duty, "Such policies", (.fact "upon request"), .no, "be submitted to the Department", [], (.fact "be submitted to the Department"), .review, 36569⟩,
  -- (E) Special Care Nursery. (1) Administration and Staffing.
  ⟨.statement, "", .yes, .no, "(E) Special Care Nursery. (1) Administration and Staffing.", [], (.fact "(E) Special Care Nursery. (1) Administration and Staffing."), .nonoperative, 36570⟩,
  -- (a) A neonatologist certified by the American Board of Pediatrics in neonatology shall be designated the medical director of the Special Care Nursery.
  ⟨.duty, "A neonatologist certified by the American Board of Pediatrics in neonatology", .yes, .no, "be designated the medical director of the Special Care Nursery", [], (.fact "be designated the medical director of the Special Care Nursery"), .review, 36571⟩,
  -- A pediatrician meeting the requirements of 105 CMR 130.640(E)(1)(b) shall be designated to act in the absence of the director.
  ⟨.duty, "A pediatrician meeting the requirements of 105 CMR 130.640(E)(1)(b)", .yes, .no, "be designated to act in the absence of the director", [], (.fact "be designated to act in the absence of the director"), .review, 36572⟩,
  -- (b) A neonatologist certification in neonatology by the American Board of Pediatrics shall be available on-call 24 hours a day.
  ⟨.duty, "A neonatologist certification in neonatology by the American Board of Pediatrics", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36573⟩,
  -- (c) The hospital shall designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Special Care Nursery service.
  ⟨.duty, "The hospital", .yes, .no, "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Special Care Nursery service", [], (.fact "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the Special Care Nursery service"), .review, 36574⟩,
  -- At a minimum, such nurse shall be baccalaureate-prepared and have additional education in the neonatology specialty area.
  ⟨.duty, "At a minimum, such nurse", .yes, .no, "be baccalaureate-prepared and have additional education in the neonatology specialty area", [], (.fact "be baccalaureate-prepared and have additional education in the neonatology specialty area"), .review, 36575⟩,
  -- She or he shall have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "have at least two years experience in the specialty area and meet the qualifications for the management position as defined by hospital policy"), .review, 36576⟩,
  -- (2) Special On-site Staffing Requirements.
  ⟨.statement, "", .yes, .no, "(2) Special On-site Staffing Requirements.", [], (.fact "(2) Special On-site Staffing Requirements."), .nonoperative, 36577⟩,
  -- Each hospital providing special care nursery services shall provide on-site coverage 24 hours a day by either a neonatologist, pediatrician or a physician who meets the requirements of 105 CMR 130.640(E)(2)(a) or neonatal nurse practitioner who meets the requirements of 105 CMR 130.640(E)(2)(b), who shall be immediately available to the special care nursery and the delivery room.
  ⟨.duty, "Each hospital providing special care nursery services", .yes, .no, "provide on-site coverage 24 hours a day by either a neonatologist, pediatrician or a physician who meets the requirements of 105 CMR 130.640(E)(2)(a) or neonatal nurse practitioner who meets the requirements of 105 CMR 130.640(E)(2)(b), who shall be immediately available to the special care nursery and the delivery room", [], (.fact "provide on-site coverage 24 hours a day by either a neonatologist, pediatrician or a physician who meets the requirements of 105 CMR 130.640(E)(2)(a) or neonatal nurse practitioner who meets the requirements of 105 CMR 130.640(E)(2)(b), who shall be immediately available to the special care nursery and the delivery room"), .review, 36578⟩,
  -- (a) Pediatricians. A pediatrician qualified to provide on-site coverage in the special care nursery shall be either a pediatric resident who, at a minimum, has completed the second year of post-graduate residency training with at least two months neonatal intensive care unit rotations or a pediatrician.
  ⟨.duty, "Pediatricians. A pediatrician qualified to provide on-site coverage in the special care nursery", .yes, .no, "be either a pediatric resident who, at a minimum, has completed the second year of post-graduate residency training with at least two months neonatal intensive care unit rotations or a pediatrician", [⟨"at least two months",.ge,2,1,"month"⟩], (.fact "be either a pediatric resident who, at a minimum, has completed the second year of post-graduate residency training with at least two months neonatal intensive care unit rotations or a pediatrician"), .review, 36579⟩,
  -- Pediatricians shall meet the hospital’s requirements for special care nursery privileges.
  ⟨.duty, "Pediatricians", .yes, .no, "meet the hospital’s requirements for special care nursery privileges", [], (.fact "meet the hospital’s requirements for special care nursery privileges"), .draft, 36580⟩,
  -- Pediatric residents shall meet criteria for special care nursery coverage established by the Director of the special care nursery.
  ⟨.duty, "Pediatric residents", .yes, .no, "meet criteria for special care nursery coverage established by the Director of the special care nursery", [], (.fact "meet criteria for special care nursery coverage established by the Director of the special care nursery"), .draft, 36581⟩,
  -- At a minimum, criteria for privileges and coverage shall include the specific clinical skills to provide emergency newborn resuscitation in the delivery room and essential special care nursery skills such as intubation, emergency pneumothorax management, umbilical artery catheterization, and drawing arterial blood gases.
  ⟨.inclusion, "At a minimum, criteria for privileges and coverage", .yes, .no, "the specific clinical skills to provide emergency newborn resuscitation in the delivery room and essential special care nursery skills such as intubation, emergency pneumothorax management, umbilical artery catheterization, and drawing arterial blood gases", [], (.fact "the specific clinical skills to provide emergency newborn resuscitation in the delivery room and essential special care nursery skills such as intubation, emergency pneumothorax management, umbilical artery catheterization, and drawing arterial blood gases"), .review, 36582⟩,
  -- Before assignment to provide on-site coverage, pediatricians and residents shall successfully complete the American Heart Association/American Academy of Pediatrics neonatal resuscitation course (or an equivalent).
  ⟨.duty, "pediatricians and residents", (.fact "Before assignment to provide on-site coverage"), .no, "successfully complete the American Heart Association/American Academy of Pediatrics neonatal resuscitation course (or an equivalent)", [], (.fact "successfully complete the American Heart Association/American Academy of Pediatrics neonatal resuscitation course (or an equivalent)"), .review, 36583⟩
]
def art2364p2 : Array Rule := #[
  -- (b) Neonatal Nurse Practitioner. 1.
  ⟨.statement, "", .yes, .no, "(b) Neonatal Nurse Practitioner. 1.", [], (.fact "(b) Neonatal Nurse Practitioner. 1."), .nonoperative, 36584⟩,
  -- A neonatal nurse practitioner qualified to provide on-site coverage in the special care nursery shall: a. be certified as a neonatal nurse practitioner by a nationally recognized organization;
  ⟨.duty, "A neonatal nurse practitioner qualified to provide on-site coverage in the special care nursery", .yes, .no, "a. be certified as a neonatal nurse practitioner by a nationally recognized organization", [], (.fact "a. be certified as a neonatal nurse practitioner by a nationally recognized organization"), .review, 36585⟩,
  -- and b. be authorized to practice as an advanced practice registered nurse by the Massachusetts Board of Registration in Nursing.
  ⟨.statement, "", .yes, .no, "and b. be authorized to practice as an advanced practice registered nurse by the Massachusetts Board of Registration in Nursing.", [], (.fact "and b. be authorized to practice as an advanced practice registered nurse by the Massachusetts Board of Registration in Nursing."), .nonoperative, 36586⟩,
  -- 2. Before assignment to provide on-site coverage, each neonatal nurse practitioner shall successfully complete the American Heart Association/ American Academy of Pediatrics neonatal resuscitation course (or an equivalent).
  ⟨.duty, "2. Before assignment to provide on-site coverage, each neonatal nurse practitioner", .yes, .no, "successfully complete the American Heart Association/ American Academy of Pediatrics neonatal resuscitation course (or an equivalent)", [], (.fact "successfully complete the American Heart Association/ American Academy of Pediatrics neonatal resuscitation course (or an equivalent)"), .review, 36587⟩,
  -- 3. Neonatal nurse practitioners shall be credentialed through the hospital’s nursing department and medical staff.
  ⟨.duty, "3. Neonatal nurse practitioners", .yes, .no, "be credentialed through the hospital’s nursing department and medical staff", [], (.fact "be credentialed through the hospital’s nursing department and medical staff"), .review, 36588⟩,
  -- The neonatal nurse practitioner shall engage in prescriptive practice in accordance with written guidelines mutually developed and agreed upon between the nurse practitioner and the physician supervising the nurse practitioner’s prescriptive practice.
  ⟨.duty, "The neonatal nurse practitioner", (.fact "upon between the nurse practitioner and the physician supervising the nurse practitioner’s prescriptive practice"), .no, "engage in prescriptive practice in accordance with written guidelines mutually developed and agreed", [], (.fact "engage in prescriptive practice in accordance with written guidelines mutually developed and agreed"), .review, 36589⟩,
  -- The written guidelines will conform to 244 CMR 4.07(2)(b).
  ⟨.procedure, "The written guidelines", .yes, .no, "conform to 244 CMR 4.07(2)(b)", [], (.fact "conform to 244 CMR 4.07(2)(b)"), .review, 36590⟩,
  -- Neonatal nurse practitioners shall also meet the criteria for delivery room and special care nursery coverage established by the director of the special care nursery.
  ⟨.duty, "Neonatal nurse practitioners", .yes, .no, "also meet the criteria for delivery room and special care nursery coverage established by the director of the special care nursery", [], (.fact "also meet the criteria for delivery room and special care nursery coverage established by the director of the special care nursery"), .review, 36591⟩,
  -- Criteria shall include the skills necessary to provide emergency care to newborns as outlined in 105 CMR 130.640(E)(3)(a).
  ⟨.inclusion, "Criteria", .yes, .no, "the skills necessary to provide emergency care to newborns as outlined in 105 CMR 130.640(E)(3)(a)", [], (.fact "the skills necessary to provide emergency care to newborns as outlined in 105 CMR 130.640(E)(3)(a)"), .review, 36592⟩,
  -- 4. The nurse practitioner providing Level II coverage shall have at least one year’s recent experience functioning as a neonatal nurse practitioner on a service that provides high risk obstetrical and neonatal intensive care unit services.
  ⟨.duty, "4. The nurse practitioner providing Level II coverage", .yes, .no, "have at least one year’s recent experience functioning as a neonatal nurse practitioner on a service that provides high risk obstetrical and neonatal intensive care unit services", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "have at least one year’s recent experience functioning as a neonatal nurse practitioner on a service that provides high risk obstetrical and neonatal intensive care unit services"), .review, 36593⟩,
  -- 5. Neonatal nurse practitioners shall be part of a team providing patient care and not retained only to provide off hour or holiday coverage at the level II service.
  ⟨.duty, "5. Neonatal nurse practitioners", .yes, .no, "be part of a team providing patient care and not retained only to provide off hour or holiday coverage at the level II service", [], (.fact "be part of a team providing patient care and not retained only to provide off hour or holiday coverage at the level II service"), .review, 36594⟩,
  -- The schedule for coverage of the delivery room and special care nursery shall reflect that pediatricians and neonatal nurse practitioners who are members of the team share responsibility for covering all shifts and collaborate in the ongoing care of infants and their families and in professional education activities.
  ⟨.duty, "The schedule for coverage of the delivery room and special care nursery", .yes, .no, "reflect that pediatricians and neonatal nurse practitioners who are members of the team share responsibility for covering all shifts and collaborate in the ongoing care of infants and their families and in professional education activities", [], (.fact "reflect that pediatricians and neonatal nurse practitioners who are members of the team share responsibility for covering all shifts and collaborate in the ongoing care of infants and their families and in professional education activities"), .review, 36595⟩,
  -- 6. There shall be written policies and procedures outlining the specific criteria for summoning pediatrician or neonatologist back-up coverage for consultation and for on-site assistance in the delivery room and special care nursery.
  ⟨.duty, "6. There", .yes, .no, "be written policies and procedures outlining the specific criteria for summoning pediatrician or neonatologist back-up coverage for consultation and for on-site assistance in the delivery room and special care nursery", [], (.fact "be written policies and procedures outlining the specific criteria for summoning pediatrician or neonatologist back-up coverage for consultation and for on-site assistance in the delivery room and special care nursery"), .review, 36596⟩,
  -- (3) Services. Each Level IIA or IIB Special Care Nursery shall provide the following, unless otherwise specified:
  ⟨.duty, "Services. Each Level IIA or IIB Special Care Nursery", .yes, (.fact "unless otherwise specified"), "provide the following", [], (.fact "provide the following"), .review, 36597⟩,
  -- (a) Provision of a neutral-thermal environment.
  ⟨.statement, "", .yes, .no, "(a) Provision of a neutral-thermal environment.", [], (.fact "(a) Provision of a neutral-thermal environment."), .nonoperative, 36598⟩,
  -- (b) Continuous and long-term oxygen administration via nasal cannula and hood, including oxygen saturation monitoring.
  ⟨.statement, "", .yes, .no, "(b) Continuous and long-term oxygen administration via nasal cannula and hood, including oxygen saturation monitoring.", [], (.fact "(b) Continuous and long-term oxygen administration via nasal cannula and hood, including oxygen saturation monitoring."), .nonoperative, 36599⟩,
  -- (c) Pharmacological treatment of apnea of prematurity.
  ⟨.statement, "", .yes, .no, "(c) Pharmacological treatment of apnea of prematurity.", [], (.fact "(c) Pharmacological treatment of apnea of prematurity."), .nonoperative, 36600⟩,
  -- (d) Capabilities to insert and maintain intravenous therapy for hydration and medication administration, in house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(d) Capabilities to insert and maintain intravenous therapy for hydration and medication administration, in house, 24 hours a day.", [], (.fact "(d) Capabilities to insert and maintain intravenous therapy for hydration and medication administration, in house, 24 hours a day."), .nonoperative, 36601⟩,
  -- (e) Umbilical artery and venous catheter insertion and maintenance.
  ⟨.statement, "", .yes, .no, "(e) Umbilical artery and venous catheter insertion and maintenance.", [], (.fact "(e) Umbilical artery and venous catheter insertion and maintenance."), .nonoperative, 36602⟩,
  -- (f) Continuous electronic cardio-respiratory monitoring.
  ⟨.statement, "", .yes, .no, "(f) Continuous electronic cardio-respiratory monitoring.", [], (.fact "(f) Continuous electronic cardio-respiratory monitoring."), .nonoperative, 36603⟩,
  -- (g) Blood transfusion capability (exchange transfusion optional).
  ⟨.statement, "", .yes, .no, "(g) Blood transfusion capability (exchange transfusion optional).", [], (.fact "(g) Blood transfusion capability (exchange transfusion optional)."), .nonoperative, 36604⟩,
  -- (h) Naso-gastric, oro-gastric and oro-jejunal feedings.
  ⟨.statement, "", .yes, .no, "(h) Naso-gastric, oro-gastric and oro-jejunal feedings.", [], (.fact "(h) Naso-gastric, oro-gastric and oro-jejunal feedings."), .nonoperative, 36605⟩,
  -- (i) Parenteral nutrition. (j) Access within the facility or through arrangement with Level III facilities to subspecialty services or consultation with pediatric surgery, neurology, cardiology and genetics.
  ⟨.statement, "", .yes, .no, "(i) Parenteral nutrition. (j) Access within the facility or through arrangement with Level III facilities to subspecialty services or consultation with pediatric surgery, neurology, cardiology and genetics.", [], (.fact "(i) Parenteral nutrition. (j) Access within the facility or through arrangement with Level III facilities to subspecialty services or consultation with pediatric surgery, neurology, cardiology and genetics."), .nonoperative, 36606⟩,
  -- (k) CPAP services in compliance with guidelines established by the Department.
  ⟨.statement, "", .yes, .no, "(k) CPAP services in compliance with guidelines established by the Department.", [], (.fact "(k) CPAP services in compliance with guidelines established by the Department."), .nonoperative, 36607⟩
]
def art2364p3 : Array Rule := #[
  -- (4) Policies and Procedures for Transfer.
  ⟨.statement, "", .yes, .no, "(4) Policies and Procedures for Transfer.", [], (.fact "(4) Policies and Procedures for Transfer."), .nonoperative, 36608⟩,
  -- (a) In a Level IIA service a mechanical ventilator or CPAP may be initiated and used in a Special Care Nursery prior to a transfer to a Level III service when the Medical Director of the Special Care Nursery approves such use and when all of the following conditions are met: 1.
  ⟨.permission, "In a Level IIA service a mechanical ventilator or CPAP", (.both (.fact "when the Medical Director of the Special Care Nursery approves such use") (.fact "when all of the following conditions are met: 1")), .no, "be initiated and used in a Special Care Nursery prior to a transfer to a Level III service", [], (.fact "be initiated and used in a Special Care Nursery prior to a transfer to a Level III service"), .review, 36609⟩,
  -- A neonatologist remains immediately available in the hospital at all times.
  ⟨.statement, "", .yes, .no, "A neonatologist remains immediately available in the hospital at all times.", [], (.fact "A neonatologist remains immediately available in the hospital at all times."), .nonoperative, 36610⟩,
  -- 2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times.
  ⟨.statement, "", .yes, .no, "2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times.", [], (.fact "2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times."), .nonoperative, 36611⟩,
  -- 3. The Special Care Nursery is arranging for transport of the infant to the Level III service.
  ⟨.statement, "", .yes, .no, "3. The Special Care Nursery is arranging for transport of the infant to the Level III service.", [], (.fact "3. The Special Care Nursery is arranging for transport of the infant to the Level III service."), .nonoperative, 36612⟩,
  -- 4. The mechanical ventilator is used only while the infant is awaiting the transport.
  ⟨.statement, "", .yes, .no, "4. The mechanical ventilator is used only while the infant is awaiting the transport.", [], (.fact "4. The mechanical ventilator is used only while the infant is awaiting the transport."), .nonoperative, 36613⟩,
  -- (b) In a Level IIB service a mechanical ventilator may be initiated and used in a Special Care Nursery prior to a transfer to a Level III service when the Medical Director of the Special Care Nursery approves such use and when all of the following conditions are met: 1.
  ⟨.permission, "In a Level IIB service a mechanical ventilator", (.both (.fact "when the Medical Director of the Special Care Nursery approves such use") (.fact "when all of the following conditions are met: 1")), .no, "be initiated and used in a Special Care Nursery prior to a transfer to a Level III service", [], (.fact "be initiated and used in a Special Care Nursery prior to a transfer to a Level III service"), .review, 36614⟩,
  -- A neonatologist remains immediately available in the hospital at all times.
  ⟨.statement, "", .yes, .no, "A neonatologist remains immediately available in the hospital at all times.", [], (.fact "A neonatologist remains immediately available in the hospital at all times."), .nonoperative, 36615⟩,
  -- 2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times.
  ⟨.statement, "", .yes, .no, "2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times.", [], (.fact "2. A respiratory therapist with experience in neonatal ventilation remains at the infant’s bedside at all times."), .nonoperative, 36616⟩,
  -- 3. The Special Care Nursery is arranging for transport of the infant to the Level III service.
  ⟨.statement, "", .yes, .no, "3. The Special Care Nursery is arranging for transport of the infant to the Level III service.", [], (.fact "3. The Special Care Nursery is arranging for transport of the infant to the Level III service."), .nonoperative, 36617⟩,
  -- 4. The mechanical ventilator is used only while the infant is awaiting the transport.
  ⟨.statement, "", .yes, .no, "4. The mechanical ventilator is used only while the infant is awaiting the transport.", [], (.fact "4. The mechanical ventilator is used only while the infant is awaiting the transport."), .nonoperative, 36618⟩,
  -- (5) Other Policies and Procedures.
  ⟨.statement, "", .yes, .no, "(5) Other Policies and Procedures.", [], (.fact "(5) Other Policies and Procedures."), .nonoperative, 36619⟩,
  -- The Special Care Nurseryshall have written policies and procedures for the following:
  ⟨.statement, "", .yes, .no, "The Special Care Nurseryshall have written policies and procedures for the following:", [], (.fact "The Special Care Nurseryshall have written policies and procedures for the following:"), .nonoperative, 36620⟩,
  -- (a) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Special Care Nursery.
  ⟨.statement, "", .yes, .no, "(a) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Special Care Nursery.", [], (.fact "(a) Orientation and ongoing education for registered nurses including the theoretical framework and skills required to practice in the Special Care Nursery."), .nonoperative, 36621⟩,
  -- (b) Other policies and procedures as deemed appropriate by the hospital perinatal committee.
  ⟨.statement, "", .yes, .no, "(b) Other policies and procedures as deemed appropriate by the hospital perinatal committee.", [], (.fact "(b) Other policies and procedures as deemed appropriate by the hospital perinatal committee."), .nonoperative, 36622⟩,
  -- (6) Records. In addition to meeting the requirements for records contained in 105 CMR 130.627(B), the record of a newborn treated in a Special Care Nursery shall also contain documentation of the following:
  ⟨.duty, "Records. In addition to meeting the requirements for records contained in 105 CMR 130.627(B), the record of a newborn treated in a Special Care Nursery", .yes, .no, "also contain documentation of the following", [], (.fact "also contain documentation of the following"), .review, 36623⟩,
  -- (a) Diagnostic and treatment modalities.
  ⟨.statement, "", .yes, .no, "(a) Diagnostic and treatment modalities.", [], (.fact "(a) Diagnostic and treatment modalities."), .nonoperative, 36624⟩,
  -- (b) Family-infant interactions. (c) Parents’ understanding of infant’s condition, progress and treatment.
  ⟨.statement, "", .yes, .no, "(b) Family-infant interactions. (c) Parents’ understanding of infant’s condition, progress and treatment.", [], (.fact "(b) Family-infant interactions. (c) Parents’ understanding of infant’s condition, progress and treatment."), .nonoperative, 36625⟩,
  -- (d) Parent education and involvement in both normal and specialized care-giving.
  ⟨.statement, "", .yes, .no, "(d) Parent education and involvement in both normal and specialized care-giving.", [], (.fact "(d) Parent education and involvement in both normal and specialized care-giving."), .nonoperative, 36626⟩,
  -- (e) Where indicated, the plan for and patient response to infant stimulation program.
  ⟨.statement, "", .yes, .no, "(e) Where indicated, the plan for and patient response to infant stimulation program.", [], (.fact "(e) Where indicated, the plan for and patient response to infant stimulation program."), .nonoperative, 36627⟩,
  -- (f) Referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs.
  ⟨.statement, "", .yes, .no, "(f) Referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs.", [], (.fact "(f) Referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs."), .nonoperative, 36628⟩,
  -- (7) Environment and Equipment. The Special Care Nursery shall contain, at a minimum, the following equipment and be responsible for appropriate maintenance, per hospital policy:
  ⟨.duty, "Environment and Equipment. The Special Care Nursery", .yes, .no, "contain, at a minimum, the following equipment and be responsible for appropriate maintenance, per hospital policy", [], (.fact "contain, at a minimum, the following equipment and be responsible for appropriate maintenance, per hospital policy"), .review, 36629⟩,
  -- (a) Incubators. (b) Cardio-respiratory monitors with high/low alarm.
  ⟨.statement, "", .yes, .no, "(a) Incubators. (b) Cardio-respiratory monitors with high/low alarm.", [], (.fact "(a) Incubators. (b) Cardio-respiratory monitors with high/low alarm."), .nonoperative, 36630⟩,
  -- (c) Warming table(s). (d) Infusion pumps.
  ⟨.statement, "", .yes, .no, "(c) Warming table(s). (d) Infusion pumps.", [], (.fact "(c) Warming table(s). (d) Infusion pumps."), .nonoperative, 36631⟩
]
def art2364p4 : Array Rule := #[
  -- (e) Oxygen humidification and warming system.
  ⟨.statement, "", .yes, .no, "(e) Oxygen humidification and warming system.", [], (.fact "(e) Oxygen humidification and warming system."), .nonoperative, 36632⟩,
  -- (f) Oxygen analyzer. (g) Umbilical artery/vein catheterization equipment.
  ⟨.statement, "", .yes, .no, "(f) Oxygen analyzer. (g) Umbilical artery/vein catheterization equipment.", [], (.fact "(f) Oxygen analyzer. (g) Umbilical artery/vein catheterization equipment."), .nonoperative, 36633⟩,
  -- (h) Neonatal resuscitation medications and equipment as described by the American Academy of Pediatrics Neonatal Resuscitation Program guidelines.
  ⟨.statement, "", .yes, .no, "(h) Neonatal resuscitation medications and equipment as described by the American Academy of Pediatrics Neonatal Resuscitation Program guidelines.", [], (.fact "(h) Neonatal resuscitation medications and equipment as described by the American Academy of Pediatrics Neonatal Resuscitation Program guidelines."), .nonoperative, 36634⟩,
  -- (8) Construction and Arrangement of Special Care Nursery.
  ⟨.statement, "", .yes, .no, "(8) Construction and Arrangement of Special Care Nursery.", [], (.fact "(8) Construction and Arrangement of Special Care Nursery."), .nonoperative, 36635⟩,
  -- The construction and arrangement of the Special Care Nursery shall permit immediate observation and accessibility of infants to personnel.
  ⟨.duty, "The construction and arrangement of the Special Care Nursery", .yes, .no, "permit immediate observation and accessibility of infants to personnel", [], (.fact "permit immediate observation and accessibility of infants to personnel"), .review, 36636⟩,
  -- Total nursery space, exclusive of anteroom, shall provide an average floor space of 50 square feet for each incubator or bassinet.
  ⟨.duty, "Total nursery space, exclusive of anteroom", .yes, .no, "provide an average floor space of 50 square feet for each incubator or bassinet", [], (.fact "provide an average floor space of 50 square feet for each incubator or bassinet"), .review, 36637⟩
]
def art2364 : Article := ⟨2364,"105 CMR 130.640",((art2364p0 ++ art2364p1) ++ (art2364p2 ++ (art2364p3 ++ art2364p4)))⟩

-- 105 CMR 130.650 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2365p0 : Array Rule := #[
  -- Subspecialty Services (A) Level III Service.
  ⟨.statement, "", .yes, .no, "Subspecialty Services (A) Level III Service.", [], (.fact "Subspecialty Services (A) Level III Service."), .nonoperative, 36638⟩,
  -- The Level III maternal and newborn service has the capabilities to provide care for stable to severely ill newborns, well newborns, premature infants, and infants who require neonatal intensive care services.
  ⟨.statement, "", .yes, .no, "The Level III maternal and newborn service has the capabilities to provide care for stable to severely ill newborns, well newborns, premature infants, and infants who require neonatal intensive care services.", [], (.fact "The Level III maternal and newborn service has the capabilities to provide care for stable to severely ill newborns, well newborns, premature infants, and infants who require neonatal intensive care services."), .nonoperative, 36639⟩,
  -- The maternal service has the capability to manage complex maternal conditions with the expertise of a Critical Care Obstetrics Team.
  ⟨.statement, "", .yes, .no, "The maternal service has the capability to manage complex maternal conditions with the expertise of a Critical Care Obstetrics Team.", [], (.fact "The maternal service has the capability to manage complex maternal conditions with the expertise of a Critical Care Obstetrics Team."), .nonoperative, 36640⟩,
  -- (B) A service shall be eligible for designation as a Level III service with a neonatal intensive care nursery if one of the following conditions is met:
  ⟨.duty, "A service", (.fact "if one of the following conditions is met"), .no, "be eligible for designation as a Level III service with a neonatal intensive care nursery", [], (.fact "be eligible for designation as a Level III service with a neonatal intensive care nursery"), .review, 36641⟩,
  -- (1) the service has a minimum of 2,000 births per year in any one of the past three years;
  ⟨.statement, "", .yes, .no, "(1) the service has a minimum of 2,000 births per year in any one of the past three years;", [], (.fact "(1) the service has a minimum of 2,000 births per year in any one of the past three years;"), .nonoperative, 36642⟩,
  -- or (2) the service has satisfactorily demonstrated to the Department that a minimum volume of 2,000 births per year will be reached in the next three years;
  ⟨.procedure, "or (2) the service has satisfactorily demonstrated to the Department", (.fact "that a minimum volume of 2,000 births per year"), .no, "be reached in the next three years", [], (.fact "be reached in the next three years"), .review, 36643⟩,
  -- or (3) the service has satisfactorily demonstrated that the percent of low birth weight infants (< 2,500 grams) delivered is no less than 10% of the annual births.
  ⟨.statement, "", .yes, .no, "or (3) the service has satisfactorily demonstrated that the percent of low birth weight infants (< 2,500 grams) delivered is no less than 10% of the annual births.", [], (.fact "or (3) the service has satisfactorily demonstrated that the percent of low birth weight infants (< 2,500 grams) delivered is no less than 10% of the annual births."), .nonoperative, 36644⟩,
  -- (C) The Level III service shall meet the requirements of a Level I, IIA, and IIB service, and those requirements contained in 105 CMR 130.601 through 130.628 and, in addition, the requirements set forth in 105 CMR 130.650(D) and (E).
  ⟨.duty, "The Level III service", .yes, .no, "meet the requirements of a Level I, IIA, and IIB service, and those requirements contained in 105 CMR 130.601 through 130.628 and, in addition, the requirements set forth in 105 CMR 130.650(D) and (E)", [], (.fact "meet the requirements of a Level I, IIA, and IIB service, and those requirements contained in 105 CMR 130.601 through 130.628 and, in addition, the requirements set forth in 105 CMR 130.650(D) and (E)"), .review, 36645⟩,
  -- (D) Maternal Service. (1) Administration and Staffing.
  ⟨.statement, "", .yes, .no, "(D) Maternal Service. (1) Administration and Staffing.", [], (.fact "(D) Maternal Service. (1) Administration and Staffing."), .nonoperative, 36646⟩,
  -- (a) A physician certified by the American Board of Obstetrics and Gynecology with a subspecialty(special competency) in maternal-fetal medicine shall be designated medical director of the maternal service.
  ⟨.duty, "A physician certified by the American Board of Obstetrics and Gynecology with a subspecialty(special competency) in maternal-fetal medicine", .yes, .no, "be designated medical director of the maternal service", [], (.fact "be designated medical director of the maternal service"), .review, 36647⟩,
  -- This obstetrician shall collaborate with the neonatologist responsible for the neonatal intensive care unit in the medical management of the maternal and newborn service.
  ⟨.duty, "This obstetrician", .yes, .no, "collaborate with the neonatologist responsible for the neonatal intensive care unit in the medical management of the maternal and newborn service", [], (.fact "collaborate with the neonatologist responsible for the neonatal intensive care unit in the medical management of the maternal and newborn service"), .review, 36648⟩,
  -- (b) An obstetrician with full privileges shall be available in-house 24 hours a day.
  ⟨.duty, "An obstetrician with full privileges", .yes, .no, "be available in-house 24 hours a day", [], (.fact "be available in-house 24 hours a day"), .review, 36649⟩,
  -- (c) At a minimum, a second obstetrician or obstetrician in training who has completed the second year of post-graduate residency shall be immediately available to the unit, in- house, 24 hours a day.
  ⟨.duty, "At a minimum, a second obstetrician or obstetrician in training", (.fact "who has completed the second year of post-graduate residency"), .no, "be immediately available to the unit, in- house, 24 hours a day", [], (.fact "be immediately available to the unit, in- house, 24 hours a day"), .review, 36650⟩,
  -- (d) The hospital shall designate a registered nurse who has responsibility and accountability for the 24 hour a day nursing management of the Level III Maternal Service.
  ⟨.duty, "The hospital", .yes, .no, "designate a registered nurse who has responsibility and accountability for the 24 hour a day nursing management of the Level III Maternal Service", [], (.fact "designate a registered nurse who has responsibility and accountability for the 24 hour a day nursing management of the Level III Maternal Service"), .review, 36651⟩,
  -- At a minimum, such nurse shall be master’s-prepared and have additional education in the maternal specialty area.
  ⟨.duty, "At a minimum, such nurse", .yes, .no, "be master’s-prepared and have additional education in the maternal specialty area", [], (.fact "be master’s-prepared and have additional education in the maternal specialty area"), .review, 36652⟩,
  -- She or he shall also have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "also have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "also have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy"), .review, 36653⟩,
  -- (e) Qualified registered nurses shall be on duty to care for maternal patients 24 hours a day.
  ⟨.duty, "Qualified registered nurses", .yes, .no, "be on duty to care for maternal patients 24 hours a day", [], (.fact "be on duty to care for maternal patients 24 hours a day"), .review, 36654⟩,
  -- The team of nurses shall demonstrate competencies in critical care as required by hospital policies and be Advanced Cardiac Life Support certified or have equivalent training and experience.
  ⟨.duty, "The team of nurses", .yes, .no, "demonstrate competencies in critical care as required by hospital policies and be Advanced Cardiac Life Support certified or have equivalent training and experience", [], (.fact "demonstrate competencies in critical care as required by hospital policies and be Advanced Cardiac Life Support certified or have equivalent training and experience"), .review, 36655⟩,
  -- (f) A dietician registered by the Commission on Dietetic Registration with expertise in both normal and high risk maternal and newborn nutritional needs and with access to neonatal nutritional resources shall be available seven days a week.
  ⟨.duty, "A dietician registered by the Commission on Dietetic Registration with expertise in both normal and high risk maternal and newborn nutritional needs and with access to neonatal nutritional resources", .yes, .no, "be available seven days a week", [], (.fact "be available seven days a week"), .review, 36656⟩,
  -- (2) Services. The Level III Maternal Service shall provide the following:
  ⟨.duty, "Services. The Level III Maternal Service", .yes, .no, "provide the following", [], (.fact "provide the following"), .review, 36657⟩,
  -- (a) Anesthesia, in-house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(a) Anesthesia, in-house, 24 hours a day.", [], (.fact "(a) Anesthesia, in-house, 24 hours a day."), .nonoperative, 36658⟩,
  -- (b) Radiology and imaging, in-house, 24 hours a day.
  ⟨.statement, "", .yes, .no, "(b) Radiology and imaging, in-house, 24 hours a day.", [], (.fact "(b) Radiology and imaging, in-house, 24 hours a day."), .nonoperative, 36659⟩,
  -- (c) Clinical laboratory services including on-unit capabilities for microchemical fetal blood sample monitoring 24 hours a day.
  ⟨.statement, "", .yes, .no, "(c) Clinical laboratory services including on-unit capabilities for microchemical fetal blood sample monitoring 24 hours a day.", [], (.fact "(c) Clinical laboratory services including on-unit capabilities for microchemical fetal blood sample monitoring 24 hours a day."), .nonoperative, 36660⟩,
  -- (d) Access within the facility or through referral to another Level III facility to intrauterine transfusions and surgery.
  ⟨.statement, "", .yes, .no, "(d) Access within the facility or through referral to another Level III facility to intrauterine transfusions and surgery.", [], (.fact "(d) Access within the facility or through referral to another Level III facility to intrauterine transfusions and surgery."), .nonoperative, 36661⟩
]
def art2365p1 : Array Rule := #[
  -- (e) Adult subspecialty services including general surgery, thoracic surgery, neuro­ surgery, cardiology, urology, internal medicine, hematology, neurology, genetics and psychiatry.
  ⟨.statement, "", .yes, .no, "(e) Adult subspecialty services including general surgery, thoracic surgery, neuro­ surgery, cardiology, urology, internal medicine, hematology, neurology, genetics and psychiatry.", [], (.fact "(e) Adult subspecialty services including general surgery, thoracic surgery, neuro­ surgery, cardiology, urology, internal medicine, hematology, neurology, genetics and psychiatry."), .nonoperative, 36662⟩,
  -- (f) Intensive care unit services and invasive cardio-vascular monitoring.
  ⟨.statement, "", .yes, .no, "(f) Intensive care unit services and invasive cardio-vascular monitoring.", [], (.fact "(f) Intensive care unit services and invasive cardio-vascular monitoring."), .nonoperative, 36663⟩,
  -- (3) Policies and Procedures. In addition to the policies and procedures required pursuant to 105 CMR 130.601 through 130.628, a Level III service shall develop policies and procedures for the following:
  ⟨.duty, "Policies and Procedures. In addition to the policies and procedures required pursuant to 105 CMR 130.601 through 130.628, a Level III service", .yes, .no, "develop policies and procedures for the following", [], (.fact "develop policies and procedures for the following"), .review, 36664⟩,
  -- (a) Admission and transfer criteria.
  ⟨.statement, "", .yes, .no, "(a) Admission and transfer criteria.", [], (.fact "(a) Admission and transfer criteria."), .nonoperative, 36665⟩,
  -- (b) Maternal/fetal research. (c) Other policies and procedures as deemed appropriate by the hospital perinatal committee.
  ⟨.statement, "", .yes, .no, "(b) Maternal/fetal research. (c) Other policies and procedures as deemed appropriate by the hospital perinatal committee.", [], (.fact "(b) Maternal/fetal research. (c) Other policies and procedures as deemed appropriate by the hospital perinatal committee."), .nonoperative, 36666⟩,
  -- Such policies and procedures shall be submitted to the Department upon request.
  ⟨.duty, "Such policies and procedures", (.fact "upon request"), .no, "be submitted to the Department", [], (.fact "be submitted to the Department"), .review, 36667⟩,
  -- (E) Neonatal Intensive Care Unit. The Neonatal Intensive Care Unit shall meet the requirements of a Level I, IIA, IIB, and III service, as well as those requirements contained in 105 CMR 130.601 through 130.628 and 130.650(D) and (E).
  ⟨.duty, "Neonatal Intensive Care Unit. The Neonatal Intensive Care Unit", .yes, .no, "meet the requirements of a Level I, IIA, IIB, and III service, as well as those requirements contained in 105 CMR 130.601 through 130.628 and 130.650(D) and (E)", [], (.fact "meet the requirements of a Level I, IIA, IIB, and III service, as well as those requirements contained in 105 CMR 130.601 through 130.628 and 130.650(D) and (E)"), .review, 36668⟩,
  -- (1) Administration and Staffing. (a) A board-certified neonatologist shall be designated the medical director of the Neonatal Intensive Care Unit.
  ⟨.duty, "Administration and Staffing. (a) A board-certified neonatologist", .yes, .no, "be designated the medical director of the Neonatal Intensive Care Unit", [], (.fact "be designated the medical director of the Neonatal Intensive Care Unit"), .review, 36669⟩,
  -- The medical director or his or her designee shall be available on-call 24 hours a day.
  ⟨.duty, "The medical director or his or her designee", .yes, .no, "be available on-call 24 hours a day", [], (.fact "be available on-call 24 hours a day"), .review, 36670⟩,
  -- (b) A neonatologist shall be available in-house 24 hours a day.
  ⟨.duty, "A neonatologist", .yes, .no, "be available in-house 24 hours a day", [], (.fact "be available in-house 24 hours a day"), .review, 36671⟩,
  -- (c) At a minimum, a pediatrician or a pediatrician-in-training who has completed the second year of post-graduate residency shall be present in-house and immediately available to the unit, 24 hours a day.
  ⟨.duty, "At a minimum, a pediatrician or a pediatrician-in-training", (.fact "who has completed the second year of post-graduate residency"), .no, "be present in-house and immediately available to the unit, 24 hours a day", [], (.fact "be present in-house and immediately available to the unit, 24 hours a day"), .review, 36672⟩,
  -- (d) A nurse designated by the hospital shall be responsible for the 24 hours a day nursing management of the neonatal intensive care service.
  ⟨.duty, "A nurse designated by the hospital", .yes, .no, "be responsible for the 24 hours a day nursing management of the neonatal intensive care service", [], (.fact "be responsible for the 24 hours a day nursing management of the neonatal intensive care service"), .review, 36673⟩,
  -- At a minimum, this nurse shall be masters-prepared and have experience and advanced education in caring for sick newborns.
  ⟨.duty, "At a minimum, this nurse", .yes, .no, "be masters-prepared and have experience and advanced education in caring for sick newborns", [], (.fact "be masters-prepared and have experience and advanced education in caring for sick newborns"), .review, 36674⟩,
  -- She or he shall have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "have at least five years of clinical experience, two of which are in the specialty area, and, in addition, meet the qualifications for the position as defined by hospital policy"), .review, 36675⟩,
  -- (e) Qualified registered nurses shall be on duty to care for newborns 24 hours a day.
  ⟨.duty, "Qualified registered nurses", .yes, .no, "be on duty to care for newborns 24 hours a day", [], (.fact "be on duty to care for newborns 24 hours a day"), .review, 36676⟩,
  -- The team of nurses shall demonstrate competencies in critical care as defined by hospital policy and be Neonatal Resuscitation Program (NRP) certified.
  ⟨.duty, "The team of nurses", .yes, .no, "demonstrate competencies in critical care as defined by hospital policy and be Neonatal Resuscitation Program (NRP) certified", [], (.fact "demonstrate competencies in critical care as defined by hospital policy and be Neonatal Resuscitation Program (NRP) certified"), .review, 36677⟩,
  -- (f) A freestanding pediatric hospital with a neonatology subspecialty shall meet the requirements for a nurse educator stipulated in 105 CMR 130.640(D)(1)(a).
  ⟨.duty, "A freestanding pediatric hospital with a neonatology subspecialty", .yes, .no, "meet the requirements for a nurse educator stipulated in 105 CMR 130.640(D)(1)(a)", [], (.fact "meet the requirements for a nurse educator stipulated in 105 CMR 130.640(D)(1)(a)"), .review, 36678⟩,
  -- (g) A masters-prepared licensed social worker with experience in assessment of perinatal patients (mother/infant dyad), education, discharge planning, community follow-up programs, referrals and home care arrangements shall be available as needed to meet patient needs.
  ⟨.duty, "A masters-prepared licensed social worker with experience in assessment of perinatal patients (mother/infant dyad), education, discharge planning, community follow-up programs, referrals and home care arrangements", .yes, .no, "be available as needed to meet patient needs", [], (.fact "be available as needed to meet patient needs"), .review, 36679⟩,
  -- (h) A respiratory therapist trained in the neonatology specialty area shall be available to the unit 24 hours a day.
  ⟨.duty, "A respiratory therapist trained in the neonatology specialty area", .yes, .no, "be available to the unit 24 hours a day", [], (.fact "be available to the unit 24 hours a day"), .review, 36680⟩,
  -- (i) A lactation consultant shall be available seven days a week.
  ⟨.duty, "A lactation consultant", .yes, .no, "be available seven days a week", [], (.fact "be available seven days a week"), .review, 36681⟩,
  -- Lactation consultants shall have training and experience in providing care and services to infants with special needs and their families.
  ⟨.duty, "Lactation consultants", .yes, .no, "have training and experience in providing care and services to infants with special needs and their families", [], (.fact "have training and experience in providing care and services to infants with special needs and their families"), .review, 36682⟩,
  -- (2) Services. The Neonatal Intensive Care Unit shall be located within either a hospital with Level III Maternal and Newborn Service or a Freestanding Pediatric Hospital with Neonatal Subspecialty Services.
  ⟨.duty, "Services. The Neonatal Intensive Care Unit", .yes, .no, "be located within either a hospital with Level III Maternal and Newborn Service or a Freestanding Pediatric Hospital with Neonatal Subspecialty Services", [], (.fact "be located within either a hospital with Level III Maternal and Newborn Service or a Freestanding Pediatric Hospital with Neonatal Subspecialty Services"), .review, 36683⟩,
  -- The Level III Neonatal Intensive Care Unit shall provide the following:
  ⟨.duty, "The Level III Neonatal Intensive Care Unit", .yes, .no, "provide the following", [], (.fact "provide the following"), .review, 36684⟩,
  -- (a) Access to emergency transport team for transferring sick newborns from the birth hospital to the neonatal intensive care unit.
  ⟨.statement, "", .yes, .no, "(a) Access to emergency transport team for transferring sick newborns from the birth hospital to the neonatal intensive care unit.", [], (.fact "(a) Access to emergency transport team for transferring sick newborns from the birth hospital to the neonatal intensive care unit."), .nonoperative, 36685⟩
]
def art2365p2 : Array Rule := #[
  -- (b) Ventilatory assistance and/or complex respiratory management including high- frequency ventilation.
  ⟨.statement, "", .yes, .no, "(b) Ventilatory assistance and/or complex respiratory management including high- frequency ventilation.", [], (.fact "(b) Ventilatory assistance and/or complex respiratory management including high- frequency ventilation."), .nonoperative, 36686⟩,
  -- (c) Capability of continuous intravenous administration of vasopressor agents.
  ⟨.statement, "", .yes, .no, "(c) Capability of continuous intravenous administration of vasopressor agents.", [], (.fact "(c) Capability of continuous intravenous administration of vasopressor agents."), .nonoperative, 36687⟩,
  -- (d) Insertion and maintenance of all types of venous and arterial lines.
  ⟨.statement, "", .yes, .no, "(d) Insertion and maintenance of all types of venous and arterial lines.", [], (.fact "(d) Insertion and maintenance of all types of venous and arterial lines."), .nonoperative, 36688⟩,
  -- (e) Nitric oxide therapy. (f) Exchange transfusions.
  ⟨.statement, "", .yes, .no, "(e) Nitric oxide therapy. (f) Exchange transfusions.", [], (.fact "(e) Nitric oxide therapy. (f) Exchange transfusions."), .nonoperative, 36689⟩,
  -- (g) Cardio-respiratory monitoring including oxygen saturation monitoring.
  ⟨.statement, "", .yes, .no, "(g) Cardio-respiratory monitoring including oxygen saturation monitoring.", [], (.fact "(g) Cardio-respiratory monitoring including oxygen saturation monitoring."), .nonoperative, 36690⟩,
  -- (h) Complex nutritional and metabolic management including total parenteral nutrition.
  ⟨.statement, "", .yes, .no, "(h) Complex nutritional and metabolic management including total parenteral nutrition.", [], (.fact "(h) Complex nutritional and metabolic management including total parenteral nutrition."), .nonoperative, 36691⟩,
  -- (i) Full range of emergency pediatric radiology and subspecialty services available 24 hours a day.
  ⟨.statement, "", .yes, .no, "(i) Full range of emergency pediatric radiology and subspecialty services available 24 hours a day.", [], (.fact "(i) Full range of emergency pediatric radiology and subspecialty services available 24 hours a day."), .nonoperative, 36692⟩,
  -- (j) Full range of laboratory services including microchemistry and full service blood bank available 24 hours a day.
  ⟨.statement, "", .yes, .no, "(j) Full range of laboratory services including microchemistry and full service blood bank available 24 hours a day.", [], (.fact "(j) Full range of laboratory services including microchemistry and full service blood bank available 24 hours a day."), .nonoperative, 36693⟩,
  -- (k) Access to emergency surgical interventions in the newborn (or written agreements with other institutions providing subspecialty surgical procedures) available 24 hours a day.
  ⟨.statement, "", .yes, .no, "(k) Access to emergency surgical interventions in the newborn (or written agreements with other institutions providing subspecialty surgical procedures) available 24 hours a day.", [], (.fact "(k) Access to emergency surgical interventions in the newborn (or written agreements with other institutions providing subspecialty surgical procedures) available 24 hours a day."), .nonoperative, 36694⟩,
  -- (l) Post-surgical care. (m) Access to pediatric subspecialty consultation and services including surgery, neurology, cardiology, gastroenterology, infectious disease, hematology and genetics available 24 hours a day.
  ⟨.statement, "", .yes, .no, "(l) Post-surgical care. (m) Access to pediatric subspecialty consultation and services including surgery, neurology, cardiology, gastroenterology, infectious disease, hematology and genetics available 24 hours a day.", [], (.fact "(l) Post-surgical care. (m) Access to pediatric subspecialty consultation and services including surgery, neurology, cardiology, gastroenterology, infectious disease, hematology and genetics available 24 hours a day."), .nonoperative, 36695⟩,
  -- (n) Availability of developmental consultation, including occupational and physical therapies.
  ⟨.statement, "", .yes, .no, "(n) Availability of developmental consultation, including occupational and physical therapies.", [], (.fact "(n) Availability of developmental consultation, including occupational and physical therapies."), .nonoperative, 36696⟩,
  -- (o) Continuous involvement of parents in infant’s care and opportunity for mothers to room-in for pre-discharge education in caring for the infant.
  ⟨.statement, "", .yes, .no, "(o) Continuous involvement of parents in infant’s care and opportunity for mothers to room-in for pre-discharge education in caring for the infant.", [], (.fact "(o) Continuous involvement of parents in infant’s care and opportunity for mothers to room-in for pre-discharge education in caring for the infant."), .nonoperative, 36697⟩,
  -- (p) Crisis-oriented support and ongoing psychosocial services including social work service and the availability of psychiatric consultation for the parents.
  ⟨.statement, "", .yes, .no, "(p) Crisis-oriented support and ongoing psychosocial services including social work service and the availability of psychiatric consultation for the parents.", [], (.fact "(p) Crisis-oriented support and ongoing psychosocial services including social work service and the availability of psychiatric consultation for the parents."), .nonoperative, 36698⟩,
  -- (Provision for parent support group is recommended.)
  ⟨.statement, "", .yes, .no, "(Provision for parent support group is recommended.)", [], (.fact "(Provision for parent support group is recommended.)"), .nonoperative, 36699⟩,
  -- (q) Transport capabilities to return patients to a hospital with a Level I or II service.
  ⟨.statement, "", .yes, .no, "(q) Transport capabilities to return patients to a hospital with a Level I or II service.", [], (.fact "(q) Transport capabilities to return patients to a hospital with a Level I or II service."), .nonoperative, 36700⟩,
  -- (r) Ethics committee for ongoing review of complex patient care issues with focus on parental involvement in decision making.
  ⟨.statement, "", .yes, .no, "(r) Ethics committee for ongoing review of complex patient care issues with focus on parental involvement in decision making.", [], (.fact "(r) Ethics committee for ongoing review of complex patient care issues with focus on parental involvement in decision making."), .nonoperative, 36701⟩,
  -- (s) Professional education program, including educational offerings to collaborating community hospitals.
  ⟨.statement, "", .yes, .no, "(s) Professional education program, including educational offerings to collaborating community hospitals.", [], (.fact "(s) Professional education program, including educational offerings to collaborating community hospitals."), .nonoperative, 36702⟩,
  -- (t) Parent education appropriate to meet the needs of the infant and family.
  ⟨.statement, "", .yes, .no, "(t) Parent education appropriate to meet the needs of the infant and family.", [], (.fact "(t) Parent education appropriate to meet the needs of the infant and family."), .nonoperative, 36703⟩,
  -- (3) Policies and Procedures. The neonatal intensive care unit shall have written policies and procedures for the following:
  ⟨.duty, "Policies and Procedures. The neonatal intensive care unit", .yes, .no, "have written policies and procedures for the following", [], (.fact "have written policies and procedures for the following"), .review, 36704⟩,
  -- (a) Orientation and ongoing education for registered nurses in the theoretical framework and skills required to practice in the NICU.
  ⟨.statement, "", .yes, .no, "(a) Orientation and ongoing education for registered nurses in the theoretical framework and skills required to practice in the NICU.", [], (.fact "(a) Orientation and ongoing education for registered nurses in the theoretical framework and skills required to practice in the NICU."), .nonoperative, 36705⟩,
  -- (b) Emergency transport of infants from collaborating hospitals.
  ⟨.statement, "", .yes, .no, "(b) Emergency transport of infants from collaborating hospitals.", [], (.fact "(b) Emergency transport of infants from collaborating hospitals."), .nonoperative, 36706⟩,
  -- These policies shall require the presence of a physician, physician assistant with neonatology training or neonatology specialty-trained nurse on the transport team and access to telephone consultation with a neonatologist.
  ⟨.duty, "These policies", .yes, .no, "require the presence of a physician, physician assistant with neonatology training or neonatology specialty-trained nurse on the transport team and access to telephone consultation with a neonatologist", [], (.fact "require the presence of a physician, physician assistant with neonatology training or neonatology specialty-trained nurse on the transport team and access to telephone consultation with a neonatologist"), .review, 36707⟩,
  -- (c) Newborn pain and substance exposure management.
  ⟨.statement, "", .yes, .no, "(c) Newborn pain and substance exposure management.", [], (.fact "(c) Newborn pain and substance exposure management."), .nonoperative, 36708⟩,
  -- (d) Each hospital with a Level III maternal and newborn service shall develop and maintain quality improvement initiatives including participation in the Vermont Oxford Network’s Very Low Birth Weight Database, and shall make Vermont Oxford Network data reports available to the Department upon request.
  ⟨.duty, "Each hospital with a Level III maternal and newborn service", (.fact "upon request"), .no, "develop and maintain quality improvement initiatives including participation in the Vermont Oxford Network’s Very Low Birth Weight Database, and shall make Vermont Oxford Network data reports available to the Department", [], (.both (.fact "develop and maintain quality improvement initiatives including participation in the Vermont Oxford Network’s Very Low Birth Weight Database,") (.fact "make Vermont Oxford Network data reports available to the Department")), .review, 36709⟩
]
def art2365p3 : Array Rule := #[
  -- (e) Other policies and procedures as determined by the hospital perinatal committee or the multidisciplinary neonatal intensive care committee.
  ⟨.statement, "", .yes, .no, "(e) Other policies and procedures as determined by the hospital perinatal committee or the multidisciplinary neonatal intensive care committee.", [], (.fact "(e) Other policies and procedures as determined by the hospital perinatal committee or the multidisciplinary neonatal intensive care committee."), .nonoperative, 36710⟩,
  -- (4) Records. In addition to meeting the requirements for records contained in 105 CMR 130.627(B), the newborn’s record shall also contain documentation of the following:
  ⟨.duty, "Records. In addition to meeting the requirements for records contained in 105 CMR 130.627(B), the newborn’s record", .yes, .no, "also contain documentation of the following", [], (.fact "also contain documentation of the following"), .review, 36711⟩,
  -- (a) Diagnostic and treatment modalities.
  ⟨.statement, "", .yes, .no, "(a) Diagnostic and treatment modalities.", [], (.fact "(a) Diagnostic and treatment modalities."), .nonoperative, 36712⟩,
  -- (b) Family-infant interactions. (c) Psychosocial evaluation.
  ⟨.statement, "", .yes, .no, "(b) Family-infant interactions. (c) Psychosocial evaluation.", [], (.fact "(b) Family-infant interactions. (c) Psychosocial evaluation."), .nonoperative, 36713⟩,
  -- (d) Staff-parent communication and parental response to the infant’s condition.
  ⟨.statement, "", .yes, .no, "(d) Staff-parent communication and parental response to the infant’s condition.", [], (.fact "(d) Staff-parent communication and parental response to the infant’s condition."), .nonoperative, 36714⟩,
  -- (e) Parent education and involvement in both normal and specialized care-giving.
  ⟨.statement, "", .yes, .no, "(e) Parent education and involvement in both normal and specialized care-giving.", [], (.fact "(e) Parent education and involvement in both normal and specialized care-giving."), .nonoperative, 36715⟩,
  -- (f) The process used to make decisions where ethical questions are raised, including parental involvement in the process.
  ⟨.statement, "", .yes, .no, "(f) The process used to make decisions where ethical questions are raised, including parental involvement in the process.", [], (.fact "(f) The process used to make decisions where ethical questions are raised, including parental involvement in the process."), .nonoperative, 36716⟩,
  -- (g) Application of research protocols in the care of the infant.
  ⟨.statement, "", .yes, .no, "(g) Application of research protocols in the care of the infant.", [], (.fact "(g) Application of research protocols in the care of the infant."), .nonoperative, 36717⟩,
  -- (h) Where need identified, a plan for and patient response to positive infant stimulation program.
  ⟨.statement, "", .yes, .no, "(h) Where need identified, a plan for and patient response to positive infant stimulation program.", [], (.fact "(h) Where need identified, a plan for and patient response to positive infant stimulation program."), .nonoperative, 36718⟩,
  -- (i) Written discharge plans with referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs.
  ⟨.statement, "", .yes, .no, "(i) Written discharge plans with referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs.", [], (.fact "(i) Written discharge plans with referrals to community agencies such as parent support groups, visiting nurse associations and early intervention programs."), .nonoperative, 36719⟩,
  -- (5) Environment and Equipment. The Neonatal Intensive Care Unit shall contain at a minimum the following equipment and be responsible for appropriate maintenance per hospital policy:
  ⟨.duty, "Environment and Equipment. The Neonatal Intensive Care Unit", .yes, .no, "contain at a minimum the following equipment and be responsible for appropriate maintenance per hospital policy", [], (.fact "contain at a minimum the following equipment and be responsible for appropriate maintenance per hospital policy"), .review, 36720⟩,
  -- (a) Sleeping space shall be provided for parents who spend extended periods of time with the infant.
  ⟨.duty, "Sleeping space", .yes, .no, "be provided for parents who spend extended periods of time with the infant", [], (.fact "be provided for parents who spend extended periods of time with the infant"), .review, 36721⟩,
  -- (b) A consultation/demonstration room for private discussions shall be located convenient to the neonatal intensive care unit.
  ⟨.duty, "A consultation/demonstration room for private discussions", .yes, .no, "be located convenient to the neonatal intensive care unit", [], (.fact "be located convenient to the neonatal intensive care unit"), .review, 36722⟩,
  -- (c) Availability of breastfeeding pump room.
  ⟨.statement, "", .yes, .no, "(c) Availability of breastfeeding pump room.", [], (.fact "(c) Availability of breastfeeding pump room."), .nonoperative, 36723⟩,
  -- (d) Percutaneous oxygen monitor. (e) Arterial and venous catheterization equipment.
  ⟨.statement, "", .yes, .no, "(d) Percutaneous oxygen monitor. (e) Arterial and venous catheterization equipment.", [], (.fact "(d) Percutaneous oxygen monitor. (e) Arterial and venous catheterization equipment."), .nonoperative, 36724⟩,
  -- (f) Ventilators with heated humidity and alarm systems
  ⟨.statement, "", .yes, .no, "(f) Ventilators with heated humidity and alarm systems", [], (.fact "(f) Ventilators with heated humidity and alarm systems"), .nonoperative, 36725⟩,
  -- (g) Transducers for invasive cardiac monitoring.
  ⟨.statement, "", .yes, .no, "(g) Transducers for invasive cardiac monitoring.", [], (.fact "(g) Transducers for invasive cardiac monitoring."), .nonoperative, 36726⟩,
  -- (h) Transport isolette(s). (i) Separate nutrition support area.
  ⟨.statement, "", .yes, .no, "(h) Transport isolette(s). (i) Separate nutrition support area.", [], (.fact "(h) Transport isolette(s). (i) Separate nutrition support area."), .nonoperative, 36727⟩
]
def art2365 : Article := ⟨2365,"105 CMR 130.650",((art2365p0 ++ art2365p1) ++ (art2365p2 ++ art2365p3))⟩

-- 105 CMR 130.660 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2366p0 : Array Rule := #[
  -- The minimum length of inpatient stay for mothers and infants shall be 48 hours following a vaginal delivery and 96 hours following a cesarean section.
  ⟨.duty, "The minimum length of inpatient stay for mothers and infants", .yes, .no, "be 48 hours following a vaginal delivery and 96 hours following a cesarean section", [], (.fact "be 48 hours following a vaginal delivery and 96 hours following a cesarean section"), .review, 36728⟩,
  -- These time periods begin at the time of the infant’s birth.
  ⟨.statement, "", .yes, .no, "These time periods begin at the time of the infant’s birth.", [], (.fact "These time periods begin at the time of the infant’s birth."), .nonoperative, 36729⟩,
  -- Inpatient stays of less than these time frames shall constitute early discharge.
  ⟨.construction, "Inpatient stays of less than these time frames", .yes, .no, "constitute early discharge", [], (.fact "constitute early discharge"), .review, 36730⟩,
  -- No discharge shall occur between the hours of 8:00 P.M. and 8:00 A.M. without the mother’s agreement.
  ⟨.ban, "discharge", .yes, .no, "occur between the hours of 8:00 P.M. and 8:00 A.M. without the mother’s agreement", [], (.fact "occur between the hours of 8:00 P.M. and 8:00 A.M. without the mother’s agreement"), .review, 36731⟩,
  -- Any decision to shorten these minimum stays shall be made by the attending practitioners for both mother and infant in consultation with and upon agreement by the mother.
  ⟨.duty, "Any decision to shorten these minimum stays", (.fact "upon agreement by the mother"), .no, "be made by the attending practitioners for both mother and infant in consultation with and", [], (.fact "be made by the attending practitioners for both mother and infant in consultation with and"), .review, 36732⟩,
  -- For the purposes of 105 CMR 130.660, attending practitioner shall include obstetrician, pediatrician, family physician, or otherwise qualified attending physician, certified nurse midwife, or nurse practitioner.
  ⟨.inclusion, "For the purposes of 105 CMR 130.660, attending practitioner", .yes, .no, "obstetrician, pediatrician, family physician, or otherwise qualified attending physician, certified nurse midwife, or nurse practitioner", [], (.fact "obstetrician, pediatrician, family physician, or otherwise qualified attending physician, certified nurse midwife, or nurse practitioner"), .review, 36733⟩
]
def art2366 : Article := ⟨2366,"105 CMR 130.660",art2366p0⟩

-- 105 CMR 130.661 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2367p0 : Array Rule := #[
  -- Each hospital operating a maternal and newborn service shall develop protocols governing early discharge for mothers and infants.
  ⟨.duty, "Each hospital operating a maternal and newborn service", .yes, .no, "develop protocols governing early discharge for mothers and infants", [], (.fact "develop protocols governing early discharge for mothers and infants"), .review, 36734⟩,
  -- Protocols shall be developed in collaboration with obstetric, pediatric and nursing practitioners, and shall be consistent with guidelines and early discharge criteria set forth by the American College of Obstetricians and Gynecologists (ACOG) and the American Academy of Pediatrics (AAP) and at a minimum shall provide that early discharge may be considered only when the simultaneous discharge of the mother and infant is feasible and only after environmental and other risk factors affecting the well-being of the mother and infant have been assessed.
  ⟨.duty, "Protocols", (.fact "when the simultaneous discharge of the mother and infant is feasible and only after environmental and other risk factors affecting the well-being of the mother and infant have been assessed"), .no, "be developed in collaboration with obstetric, pediatric and nursing practitioners, and shall be consistent with guidelines and early discharge criteria set forth by the American College of Obstetricians and Gynecologists (ACOG) and the American Academy of Pediatrics (AAP) and at a minimum shall provide that early discharge may be considered only", [], (.fact "be developed in collaboration with obstetric, pediatric and nursing practitioners, and shall be consistent with guidelines and early discharge criteria set forth by the American College of Obstetricians and Gynecologists (ACOG) and the American Academy of Pediatrics (AAP) and at a minimum shall provide that early discharge may be considered only"), .review, 36735⟩,
  -- Nothing in 105 CMR 130.661 shall affect the right of a mother to voluntarily choose an early discharge.
  ⟨.duty, "Nothing in 105 CMR 130.661", .yes, .no, "affect the right of a mother to voluntarily choose an early discharge", [], (.fact "affect the right of a mother to voluntarily choose an early discharge"), .review, 36736⟩
]
def art2367 : Article := ⟨2367,"105 CMR 130.661",art2367p0⟩

-- 105 CMR 130.662 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2368p0 : Array Rule := #[
  -- Mothers shall be informed in writing, at the time of admission and with any pre registration materials, in language understandable to the mother and in their own language, by the hospital, payers or insurers subject to the provisions of St. 1995, c. 218, of their rights under 105 CMR 130.660 through 130.669.
  ⟨.duty, "Mothers", (.fact "subject to the provisions of St. 1995, c. 218, of their rights under 105 CMR 130.660 through 130.669"), .no, "be informed in writing, at the time of admission and with any pre registration materials, in language understandable to the mother and in their own language, by the hospital, payers or insurers", [], (.fact "be informed in writing, at the time of admission and with any pre registration materials, in language understandable to the mother and in their own language, by the hospital, payers or insurers"), .review, 36737⟩,
  -- The notice shall include, but not be limited to, information about the minimum lengths of inpatient stay of 48 hours following a vaginal delivery and 96 hours following a cesarean section;
  ⟨.inclusion, "The notice", .yes, .no, "but not be limited to, information about the minimum lengths of inpatient stay of 48 hours following a vaginal delivery and 96 hours following a cesarean section", [], (.fact "but not be limited to, information about the minimum lengths of inpatient stay of 48 hours following a vaginal delivery and 96 hours following a cesarean section"), .review, 36738⟩,
  -- the right to home visits as provided for in 105 CMR 130.665 following early discharge;
  ⟨.statement, "", .yes, .no, "the right to home visits as provided for in 105 CMR 130.665 following early discharge;", [], (.fact "the right to home visits as provided for in 105 CMR 130.665 following early discharge;"), .nonoperative, 36739⟩,
  -- and the process and telephone number for filing appeals, if they feel their rights have been violated.
  ⟨.statement, "", .yes, .no, "and the process and telephone number for filing appeals, if they feel their rights have been violated.", [], (.fact "and the process and telephone number for filing appeals, if they feel their rights have been violated."), .nonoperative, 36740⟩
]
def art2368 : Article := ⟨2368,"105 CMR 130.662",art2368p0⟩

-- 105 CMR 130.663 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2369p0 : Array Rule := #[
  -- The hospital shall develop a comprehensive written discharge plan for each mother and newborn for whom an early discharge is contemplated.
  ⟨.duty, "The hospital", .yes, .no, "develop a comprehensive written discharge plan for each mother and newborn for whom an early discharge is contemplated", [], (.fact "develop a comprehensive written discharge plan for each mother and newborn for whom an early discharge is contemplated"), .review, 36741⟩,
  -- Said discharge plan, at a minimum, shall identify the mother’s and newborn’s primary health care providers and specify and arrange for existing, appropriate home care services consistent with ACOG and AAP early discharge guidelines.
  ⟨.duty, "Said discharge plan, at a minimum", .yes, .no, "identify the mother’s and newborn’s primary health care providers and specify and arrange for existing, appropriate home care services consistent with ACOG and AAP early discharge guidelines", [], (.fact "identify the mother’s and newborn’s primary health care providers and specify and arrange for existing, appropriate home care services consistent with ACOG and AAP early discharge guidelines"), .review, 36742⟩
]
def art2369 : Article := ⟨2369,"105 CMR 130.663",art2369p0⟩

-- 105 CMR 130.664 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2370p0 : Array Rule := #[
  -- Each hospital operating a maternal and newborn service shall develop protocols for the transfer of pertinent clinical information concerning the mother and infant to the professional or agency providing the home care services.
  ⟨.duty, "Each hospital operating a maternal and newborn service", .yes, .no, "develop protocols for the transfer of pertinent clinical information concerning the mother and infant to the professional or agency providing the home care services", [], (.fact "develop protocols for the transfer of pertinent clinical information concerning the mother and infant to the professional or agency providing the home care services"), .review, 36743⟩,
  -- A minimum standard for content should include specific information on the timing and necessity of performing newborn screening as well as information regarding relevant prenatal, birth and hospital postpartum course of care.
  ⟨.procedure, "A minimum standard for content", .yes, .no, "include specific information on the timing and necessity of performing newborn screening as well as information regarding relevant prenatal, birth and hospital postpartum course of care", [], (.fact "include specific information on the timing and necessity of performing newborn screening as well as information regarding relevant prenatal, birth and hospital postpartum course of care"), .review, 36744⟩
]
def art2370 : Article := ⟨2370,"105 CMR 130.664",art2370p0⟩

-- 105 CMR 130.665 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2371p0 : Array Rule := #[
  -- Eligible mothers and infants who participate in early discharge shall be provided, upon agreement by the mother, a minimum of one home visit.
  ⟨.duty, "Eligible mothers and infants", (.both (.fact "upon agreement by the mother, a minimum of one home visit") (.fact "who participate in early discharge")), .no, "be provided", [], (.fact "be provided"), .review, 36745⟩,
  -- The first home visit shall occur within 48 hours following discharge of the mother and infant and shall be conducted by a registered nurse, physician, or certified nurse midwife trained in maternal and infant care.
  ⟨.duty, "The first home visit", .yes, .no, "occur within 48 hours following discharge of the mother and infant and shall be conducted by a registered nurse, physician, or certified nurse midwife trained in maternal and infant care", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "occur within 48 hours following discharge of the mother and infant") (.fact "be conducted by a registered nurse, physician, or certified nurse midwife trained in maternal and infant care")), .review, 36746⟩,
  -- Any subsequent visits determined to be clinically necessary shall be provided by a licensed health care professional or appropriately trained individual under the supervision of a licensed health care professional.
  ⟨.duty, "Any subsequent visits determined to be clinically necessary", .yes, .no, "be provided by a licensed health care professional or appropriately trained individual under the supervision of a licensed health care professional", [], (.fact "be provided by a licensed health care professional or appropriately trained individual under the supervision of a licensed health care professional"), .review, 36747⟩,
  -- Subsequent home visits for the mother and infant shall be based on need as determined by the attending practitioners in consultation with the mother.
  ⟨.duty, "Subsequent home visits for the mother and infant", .yes, .no, "be based on need as determined by the attending practitioners in consultation with the mother", [], (.fact "be based on need as determined by the attending practitioners in consultation with the mother"), .review, 36748⟩,
  -- Minimum content of the first home visit includes review of relevant health history, physical examination of the mother and infant, performance of newborn screening tests, assessment/teaching of maternal self-care, infant care, breast/bottle feeding, and the need for social support communication with primary obstetric and pediatric health providers and referral to appropriate follow-up resources.
  ⟨.inclusion, "Minimum content of the first home visit", .yes, .no, "review of relevant health history, physical examination of the mother and infant, performance of newborn screening tests, assessment/teaching of maternal self-care, infant care, breast/bottle feeding, and the need for social support communication with primary obstetric and pediatric health providers and referral to appropriate follow-up resources", [], (.fact "review of relevant health history, physical examination of the mother and infant, performance of newborn screening tests, assessment/teaching of maternal self-care, infant care, breast/bottle feeding, and the need for social support communication with primary obstetric and pediatric health providers and referral to appropriate follow-up resources"), .review, 36749⟩,
  -- Refusal of any services as specified in 105 CMR 130.665 shall be documented.
  ⟨.duty, "Refusal of any services as specified in 105 CMR 130.665", .yes, .no, "be documented", [], (.fact "be documented"), .review, 36750⟩
]
def art2371 : Article := ⟨2371,"105 CMR 130.665",art2371p0⟩

-- 105 CMR 130.666 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2372p0 : Array Rule := #[
  -- Denial of benefits under St. 1995, c. 218 may be appealed to the Department of Public Health.
  ⟨.permission, "Denial of benefits under St. 1995, c. 218", .yes, .no, "be appealed to the Department of Public Health", [], (.fact "be appealed to the Department of Public Health"), .review, 36751⟩,
  -- Appeals may be filed by contacting the Department by telephone.
  ⟨.permission, "Appeals", .yes, .no, "be filed by contacting the Department by telephone", [], (.fact "be filed by contacting the Department by telephone"), .review, 36752⟩,
  -- The Department shall establish a toll-free telephone number to receive such appeals.
  ⟨.duty, "The Department", .yes, .no, "establish a toll-free telephone number to receive such appeals", [], (.fact "establish a toll-free telephone number to receive such appeals"), .draft, 36753⟩
]
def art2372 : Article := ⟨2372,"105 CMR 130.666",art2372p0⟩

-- 105 CMR 130.667 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2373p0 : Array Rule := #[
  -- Upon receipt of the appeal, the Department shall immediately contact the hospital, post hospital provider, payers or insurers subject to the provisions of St. 1995, c. 218 as appropriate, and may require that portions of the patient’s record be immediately furnished to the Department.
  ⟨.duty, "the Department", (.both (.fact "Upon receipt of the appeal") (.fact "subject to the provisions of St. 1995, c. 218 as appropriate, and may require that portions of the patient’s record be immediately furnished to the Department")), .no, "immediately contact the hospital, post hospital provider, payers or insurers", [], (.fact "immediately contact the hospital, post hospital provider, payers or insurers"), .review, 36754⟩
]
def art2373 : Article := ⟨2373,"105 CMR 130.667",art2373p0⟩

-- 105 CMR 130.668 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2374p0 : Array Rule := #[
  -- Upon review of all relevant information, the Department shall make a determination regarding whether the mother or infant has been denied benefits pursuant to 105 CMR 130.660 through 130.669.
  ⟨.duty, "the Department", (.fact "Upon review of all relevant information"), .no, "make a determination regarding whether the mother or infant has been denied benefits pursuant to 105 CMR 130.660 through 130.669", [], (.fact "make a determination regarding whether the mother or infant has been denied benefits pursuant to 105 CMR 130.660 through 130.669"), .review, 36755⟩,
  -- Such decision shall be communicated to the patient and to the hospital, post hospital provider, payers or insurers subject to the provisions of St. 1995, c. 218, by telephone immediately following the receipt of all requested information.
  ⟨.duty, "Such decision", (.fact "subject to the provisions of St. 1995, c. 218, by telephone immediately following the receipt of all requested information"), .no, "be communicated to the patient and to the hospital, post hospital provider, payers or insurers", [], (.fact "be communicated to the patient and to the hospital, post hospital provider, payers or insurers"), .review, 36756⟩,
  -- The Department shall send written confirmation of its decision within a reasonable period of time.
  ⟨.duty, "The Department", .yes, .no, "send written confirmation of its decision within a reasonable period of time", [], (.fact "send written confirmation of its decision within a reasonable period of time"), .draft, 36757⟩
]
def art2374 : Article := ⟨2374,"105 CMR 130.668",art2374p0⟩

-- 105 CMR 130.669 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2375p0 : Array Rule := #[
  -- The filing of an appeal shall stay any proposed early discharge of the mother and the infant during the pendency of the appeal.
  ⟨.duty, "The filing of an appeal", .yes, .no, "stay any proposed early discharge of the mother and the infant during the pendency of the appeal", [], (.fact "stay any proposed early discharge of the mother and the infant during the pendency of the appeal"), .review, 36758⟩
]
def art2375 : Article := ⟨2375,"105 CMR 130.669",art2375p0⟩

-- 105 CMR 130.700 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2376p0 : Array Rule := #[
  -- Terms used in 105 CMR 130.720 through 130.761 shall be interpreted as set forth in 105 CMR 130.700.
  ⟨.duty, "Terms used in 105 CMR 130.720 through 130.761", .yes, .no, "be interpreted as set forth in 105 CMR 130.700", [], (.fact "be interpreted as set forth in 105 CMR 130.700"), .review, 36759⟩,
  -- General Pediatric Service (Level II).
  ⟨.statement, "", .yes, .no, "General Pediatric Service (Level II).", [], (.fact "General Pediatric Service (Level II)."), .nonoperative, 36760⟩,
  -- A service that provides care for pediatric patients with medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III).
  ⟨.statement, "", .yes, .no, "A service that provides care for pediatric patients with medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III).", [], (.fact "A service that provides care for pediatric patients with medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III)."), .nonoperative, 36761⟩,
  -- A Level II service must have a pediatric unit with suitable personnel and access to subspecialty consultation, supportive laboratory facilities, and ancillary services necessary to provide for the level of care offered.
  ⟨.duty, "A Level II service", .yes, .no, "have a pediatric unit with suitable personnel and access to subspecialty consultation, supportive laboratory facilities, and ancillary services necessary to provide for the level of care offered", [], (.fact "have a pediatric unit with suitable personnel and access to subspecialty consultation, supportive laboratory facilities, and ancillary services necessary to provide for the level of care offered"), .review, 36762⟩,
  -- Pediatric Patient. Any inpatient from birth through 21 years of age, other than an infant in a newborn nursery, an intermediate or special care nursery, or a neonatal intensive care unit.
  ⟨.definition, "Pediatric Patient", .yes, (.fact "other than an infant in a newborn nursery, an intermediate or special care nursery, or a neonatal intensive care unit"), "Any inpatient from birth through 21 years of age", [], (.fact "Any inpatient from birth through 21 years of age"), .review, 36763⟩,
  -- Pediatric patients younger than 15 years old must be admitted to a pediatric service.
  ⟨.duty, "Pediatric patients younger than 15 years old", .yes, .no, "be admitted to a pediatric service", [], (.fact "be admitted to a pediatric service"), .review, 36764⟩,
  -- Pediatric patients 15 years of age or older may, at the option of the admitting physician, be cared for on a service other than the pediatric service.
  ⟨.permission, "Pediatric patients 15 years of age or older", .yes, (.fact "other than the pediatric service"), "at the option of the admitting physician, be cared for on a service", [], (.fact "at the option of the admitting physician, be cared for on a service"), .draft, 36765⟩,
  -- Pediatric Specialty Service. A hospital or a unit of a hospital that limits the pediatric care it provides to a class of diseases or a subdivision of a department of medicine or surgery.
  ⟨.definition, "Pediatric Specialty Service", .yes, .no, "A hospital or a unit of a hospital that limits the pediatric care it provides to a class of diseases or a subdivision of a department of medicine or surgery", [], (.fact "A hospital or a unit of a hospital that limits the pediatric care it provides to a class of diseases or a subdivision of a department of medicine or surgery"), .review, 36766⟩,
  -- Pediatric Service. The combination of personnel, programs, and space needed to provide care for the diagnosis, treatment, and support of pediatric patients.
  ⟨.definition, "Pediatric Service", .yes, .no, "The combination of personnel, programs, and space needed to provide care for the diagnosis, treatment, and support of pediatric patients", [], (.fact "The combination of personnel, programs, and space needed to provide care for the diagnosis, treatment, and support of pediatric patients"), .review, 36767⟩,
  -- Pediatric Unit. The discrete area and equipment designated for the use of pediatric patients.
  ⟨.definition, "Pediatric Unit", .yes, .no, "The discrete area and equipment designated for the use of pediatric patients", [], (.fact "The discrete area and equipment designated for the use of pediatric patients"), .review, 36768⟩,
  -- Tertiary Pediatric Services (Level III).
  ⟨.statement, "", .yes, .no, "Tertiary Pediatric Services (Level III).", [], (.fact "Tertiary Pediatric Services (Level III)."), .nonoperative, 36769⟩,
  -- A service that includes Level II pediatric care, pediatric intensive care, and comprehensive specialized services.
  ⟨.inclusion, "A service", (.fact "that"), .no, "Level II pediatric care, pediatric intensive care, and comprehensive specialized services", [], (.fact "Level II pediatric care, pediatric intensive care, and comprehensive specialized services"), .review, 36770⟩,
  -- A Level III service must have a wide range of pediatric specialists and subspecialists, 24-hour in-hospital medical coverage by physicians at a minimum in a pediatric residency program, appropriate pediatric laboratory facilities, and a medical school affiliation.
  ⟨.duty, "A Level III service", .yes, .no, "have a wide range of pediatric specialists and subspecialists, 24-hour in-hospital medical coverage by physicians at a minimum in a pediatric residency program, appropriate pediatric laboratory facilities, and a medical school affiliation", [], (.fact "have a wide range of pediatric specialists and subspecialists, 24-hour in-hospital medical coverage by physicians at a minimum in a pediatric residency program, appropriate pediatric laboratory facilities, and a medical school affiliation"), .review, 36771⟩,
  -- Uncomplicated Pediatric Service (Level I).
  ⟨.statement, "", .yes, .no, "Uncomplicated Pediatric Service (Level I).", [], (.fact "Uncomplicated Pediatric Service (Level I)."), .nonoperative, 36772⟩,
  -- A service that provides care and/or stabilization for pediatric patients with uncomplicated medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III).
  ⟨.statement, "", .yes, .no, "A service that provides care and/or stabilization for pediatric patients with uncomplicated medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III).", [], (.fact "A service that provides care and/or stabilization for pediatric patients with uncomplicated medical and surgical problems who do not require the specialized pediatric intensive care and/or comprehensive specialized services found on a tertiary pediatric service (Level III)."), .nonoperative, 36773⟩,
  -- A Level I service may perform emergency and selected elective pediatric surgical procedures requiring general or spinal anesthesia in accordance with guidelines developed by the Department.
  ⟨.permission, "A Level I service", .yes, .no, "perform emergency and selected elective pediatric surgical procedures requiring general or spinal anesthesia in accordance with guidelines developed by the Department", [], (.fact "perform emergency and selected elective pediatric surgical procedures requiring general or spinal anesthesia in accordance with guidelines developed by the Department"), .review, 36774⟩,
  -- A Level I service need not have a pediatric unit but it must admit all pediatric patients younger than 15 years old to a room or rooms designated primarily for the use of pediatric patients.
  ⟨.duty, "A Level I service need not have a pediatric unit but it", .yes, .no, "admit all pediatric patients younger than 15 years old to a room or rooms designated primarily for the use of pediatric patients", [], (.fact "admit all pediatric patients younger than 15 years old to a room or rooms designated primarily for the use of pediatric patients"), .review, 36775⟩
]
def art2376 : Article := ⟨2376,"105 CMR 130.700",art2376p0⟩

-- 105 CMR 130.720 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2377p0 : Array Rule := #[
  -- Pediatric services (Levels I-III) shall comply with the following requirements:
  ⟨.duty, "Pediatric services (Levels I-III)", .yes, .no, "comply with the following requirements", [], (.fact "comply with the following requirements"), .review, 36776⟩,
  -- (A) Hospitals providing inpatient care to children younger than 15 years old must admit these patients to a level I pediatric area as described in 105 CMR 130.730(C) or a level II pediatric unit or sub-unit, or a level III pediatric unit, with the exception of those patients who require specialized care that cannot be provided in such a pediatric area, unit or sub-unit, such as obstetrics or other care designated by the Department.
  ⟨.duty, "Hospitals providing inpatient care to children younger than 15 years old", .yes, .no, "admit these patients to a level I pediatric area as described in 105 CMR 130.730(C) or a level II pediatric unit or sub-unit, or a level III pediatric unit, with the exception of those patients who require specialized care that cannot be provided in such a pediatric area, unit or sub-unit, such as obstetrics or other care designated by the Department", [], (.fact "admit these patients to a level I pediatric area as described in 105 CMR 130.730(C) or a level II pediatric unit or sub-unit, or a level III pediatric unit, with the exception of those patients who require specialized care that cannot be provided in such a pediatric area, unit or sub-unit, such as obstetrics or other care designated by the Department"), .review, 36777⟩,
  -- (B) (1) Any patient 21 years of age or older may be admitted to a pediatric service when in the opinion of the Chiefs of Pediatrics, and the Director of Nursing or their designees, he or she has a condition most appropriately treated on a pediatric service.
  ⟨.permission, "Any patient 21 years of age or older", (.fact "when in the opinion of the Chiefs of Pediatrics, and the Director of Nursing or their designees, he or she has a condition most appropriately treated on a pediatric service"), .no, "be admitted to a pediatric service", [], (.fact "be admitted to a pediatric service"), .review, 36778⟩,
  -- (2) When a temporary medical emergency fills the medical/surgical service, and the admission to a pediatric unit or sub-unit of certain medical/surgical patients 21 years of age or older poses no danger to pediatric patients, such a medical/surgical patient may be admitted to a pediatric unit or sub-unit with the approval of the Chief of Pediatrics and the Director of Nursing or their designees, provided:
  ⟨.permission, "and the admission to a pediatric unit or sub-unit of certain medical/surgical patients 21 years of age or older poses no danger to pediatric patients, such a medical/surgical patient", (.fact "When a temporary medical emergency fills the medical/surgical service"), .no, "be admitted to a pediatric unit or sub-unit with the approval of the Chief of Pediatrics and the Director of Nursing or their designees, provided", [], (.fact "be admitted to a pediatric unit or sub-unit with the approval of the Chief of Pediatrics and the Director of Nursing or their designees, provided"), .review, 36779⟩,
  -- (a) No such patient occupies a bed in the same room as a pediatric patient, and
  ⟨.statement, "", .yes, .no, "(a) No such patient occupies a bed in the same room as a pediatric patient, and", [], (.fact "(a) No such patient occupies a bed in the same room as a pediatric patient, and"), .nonoperative, 36780⟩,
  -- (b) The hospital keeps a log of each such admission, which is available for the Department’s inspection.
  ⟨.statement, "", .yes, .no, "(b) The hospital keeps a log of each such admission, which is available for the Department’s inspection.", [], (.fact "(b) The hospital keeps a log of each such admission, which is available for the Department’s inspection."), .nonoperative, 36781⟩,
  -- (C) A pediatric service shall establish an advisory multidisciplinary Pediatric Committee, chaired by the Chief of Pediatrics, that meets regularly to advise it on issues related to the service.
  ⟨.duty, "A pediatric service", .yes, .no, "establish an advisory multidisciplinary Pediatric Committee, chaired by the Chief of Pediatrics, that meets regularly to advise it on issues related to the service", [], (.fact "establish an advisory multidisciplinary Pediatric Committee, chaired by the Chief of Pediatrics, that meets regularly to advise it on issues related to the service"), .draft, 36782⟩,
  -- (D) A pediatric service shall develop and implement written policies and procedures for patients, including but not limited to, requiring transfer and/or consultation, parental involvement to the extent practicable, known or suspected child abuse or neglect, and behavioral health issues.
  ⟨.duty, "A pediatric service", .yes, .no, "develop and implement written policies and procedures for patients, including but not limited to, requiring transfer and/or consultation, parental involvement to the extent practicable, known or suspected child abuse or neglect, and behavioral health issues", [], (.fact "develop and implement written policies and procedures for patients, including but not limited to, requiring transfer and/or consultation, parental involvement to the extent practicable, known or suspected child abuse or neglect, and behavioral health issues"), .review, 36783⟩,
  -- (E) At least one pediatric patient room shall be available for isolation use.
  ⟨.duty, "At least one pediatric patient room", .yes, .no, "be available for isolation use", [], (.fact "be available for isolation use"), .review, 36784⟩,
  -- (F) A pediatric service shall have appropriately sized equipment and supplies and be responsible for appropriate maintenance per hospital policy, including, but not limited to, resuscitation equipment readily available in all areas and services providing care to pediatric patients
  ⟨.duty, "A pediatric service", .yes, .no, "have appropriately sized equipment and supplies and be responsible for appropriate maintenance per hospital policy, including, but not limited to, resuscitation equipment readily available in all areas and services providing care to pediatric patients", [], (.fact "have appropriately sized equipment and supplies and be responsible for appropriate maintenance per hospital policy, including, but not limited to, resuscitation equipment readily available in all areas and services providing care to pediatric patients"), .review, 36785⟩,
  -- (G) The clinical laboratory services available for pediatric patients shall be defined by the Director of Laboratory Services in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration.
  ⟨.duty, "The clinical laboratory services available for pediatric patients", .yes, .no, "be defined by the Director of Laboratory Services in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration", [], (.fact "be defined by the Director of Laboratory Services in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration"), .review, 36786⟩,
  -- (H) The diagnostic radiological procedures available for pediatric patients shall be defined by the Chief of Radiology in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration.
  ⟨.duty, "The diagnostic radiological procedures available for pediatric patients", .yes, .no, "be defined by the Chief of Radiology in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration", [], (.fact "be defined by the Chief of Radiology in consultation with the Chief of Pediatrics, the chiefs of other services caring for pediatric patients, and hospital administration"), .review, 36787⟩,
  -- (I) All personnel providing direct care to pediatric patients shall participate in a pediatric orientation program that meets the needs of the hospital and its patients.
  ⟨.duty, "All personnel providing direct care to pediatric patients", .yes, .no, "participate in a pediatric orientation program that meets the needs of the hospital and its patients", [], (.fact "participate in a pediatric orientation program that meets the needs of the hospital and its patients"), .review, 36788⟩,
  -- (J) Only Level III pediatric services may have pediatric intensive care units.
  ⟨.permission, "Only Level III pediatric services", .yes, .no, "have pediatric intensive care units", [], (.fact "have pediatric intensive care units"), .review, 36789⟩,
  -- Ordinarily, patients younger than 15 years old requiring intensive care shall be admitted to pediatric intensive care units in hospitals with Level III pediatric services.
  ⟨.duty, "Ordinarily, patients younger than 15 years old requiring intensive care", .yes, .no, "be admitted to pediatric intensive care units in hospitals with Level III pediatric services", [], (.fact "be admitted to pediatric intensive care units in hospitals with Level III pediatric services"), .review, 36790⟩,
  -- When this is inadvisable, such a patient may be admitted to an adult intensive care unit (ICU) if the ICU meets the following criteria for the duration of the pediatric patient’s stay:
  ⟨.permission, "such a patient", (.both (.fact "When this is inadvisable") (.fact "if the ICU meets the following criteria for the duration of the pediatric patient’s stay")), .no, "be admitted to an adult intensive care unit (ICU)", [], (.fact "be admitted to an adult intensive care unit (ICU)"), .review, 36791⟩,
  -- (1) A physician who is capable of pediatric resuscitation is available in-hospital 24 hours a day.
  ⟨.statement, "", .yes, .no, "(1) A physician who is capable of pediatric resuscitation is available in-hospital 24 hours a day.", [], (.fact "(1) A physician who is capable of pediatric resuscitation is available in-hospital 24 hours a day."), .nonoperative, 36792⟩,
  -- (2) There is a consultation with a pediatrician for every pediatric patient younger than 15 years old admitted to the ICU.
  ⟨.statement, "", .yes, .no, "(2) There is a consultation with a pediatrician for every pediatric patient younger than 15 years old admitted to the ICU.", [], (.fact "(2) There is a consultation with a pediatrician for every pediatric patient younger than 15 years old admitted to the ICU."), .nonoperative, 36793⟩,
  -- (3) A registered nurse with clinical pediatric experience is available to the ICU for nursing consultation and/or care whenever a pediatric patient requires it.
  ⟨.statement, "", .yes, .no, "(3) A registered nurse with clinical pediatric experience is available to the ICU for nursing consultation and/or care whenever a pediatric patient requires it.", [], (.fact "(3) A registered nurse with clinical pediatric experience is available to the ICU for nursing consultation and/or care whenever a pediatric patient requires it."), .nonoperative, 36794⟩,
  -- (4) Emergency pediatric drug dosages are available in the ICU.
  ⟨.statement, "", .yes, .no, "(4) Emergency pediatric drug dosages are available in the ICU.", [], (.fact "(4) Emergency pediatric drug dosages are available in the ICU."), .nonoperative, 36795⟩,
  -- (5) Pediatric-sized emergency resuscitation equipment is available in the ICU.
  ⟨.statement, "", .yes, .no, "(5) Pediatric-sized emergency resuscitation equipment is available in the ICU.", [], (.fact "(5) Pediatric-sized emergency resuscitation equipment is available in the ICU."), .nonoperative, 36796⟩,
  -- (6) Emergency laboratory services utilizing microtechniques shall be available in-hospital 24 hours a day.
  ⟨.duty, "Emergency laboratory services utilizing microtechniques", .yes, .no, "be available in-hospital 24 hours a day", [], (.fact "be available in-hospital 24 hours a day"), .review, 36797⟩,
  -- (7) A radiology technician shall be available in-hospital 24 hours a day.
  ⟨.duty, "A radiology technician", .yes, .no, "be available in-hospital 24 hours a day", [], (.fact "be available in-hospital 24 hours a day"), .review, 36798⟩,
  -- (K) A pediatric service shall provide education on chronic and other related conditions to families of pediatric patients with such conditions, and services to such families.
  ⟨.duty, "A pediatric service", .yes, .no, "provide education on chronic and other related conditions to families of pediatric patients with such conditions, and services to such families", [], (.fact "provide education on chronic and other related conditions to families of pediatric patients with such conditions, and services to such families"), .review, 36799⟩
]
def art2377p1 : Array Rule := #[
  -- (L) A pediatric service admitting a newborn infant, as defined under 105 CMR 130.601, from either another hospital, birth center, or home, shall verify that the newborn hearing screening has been conducted by the hospital or birth center from which the newborn infant has been transferred or where the newborn infant was born and, in the event it has not been conducted, shall ensure that the screening is performed prior to discharge of the newborn infant, in a manner consistent with standards established by the Department under 105 CMR 130.
  ⟨.duty, "A pediatric service admitting a newborn infant, as defined under 105 CMR 130.601, from either another hospital, birth center, or home", (.fact "where the newborn infant was born and, in the event it has not been conducted, shall ensure that the screening is performed prior to discharge of the newborn infant, in a manner consistent with standards established by the Department under 105 CMR 130"), .no, "verify that the newborn hearing screening has been conducted by the hospital or birth center from which the newborn infant has been transferred or", [], (.fact "verify that the newborn hearing screening has been conducted by the hospital or birth center from which the newborn infant has been transferred or"), .review, 36800⟩,
  -- 616(D)(2)(l).
  ⟨.statement, "", .yes, .no, "616(D)(2)(l).", [], (.fact "616(D)(2)(l)."), .nonoperative, 36801⟩
]
def art2377 : Article := ⟨2377,"105 CMR 130.720",(art2377p0 ++ art2377p1)⟩

-- 105 CMR 130.730 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2378p0 : Array Rule := #[
  -- Uncomplicated pediatric services (Level I) must meet the following requirements in addition to those listed in 105 CMR 130.720:
  ⟨.duty, "Uncomplicated pediatric services (Level I)", .yes, .no, "meet the following requirements in addition to those listed in 105 CMR 130.720", [], (.fact "meet the following requirements in addition to those listed in 105 CMR 130.720"), .review, 36802⟩,
  -- (A) A physician with pediatric experience shall be designated as the Chief of Pediatrics.
  ⟨.duty, "A physician with pediatric experience", .yes, .no, "be designated as the Chief of Pediatrics", [], (.fact "be designated as the Chief of Pediatrics"), .review, 36803⟩,
  -- The Chief of Pediatrics or the Chief’s designee shall be on call at all times for the care of pediatric patients.
  ⟨.duty, "The Chief of Pediatrics or the Chief’s designee", .yes, .no, "be on call at all times for the care of pediatric patients", [], (.fact "be on call at all times for the care of pediatric patients"), .review, 36804⟩,
  -- (B) A registered nurse with clinical pediatric experience must be on duty 24 hours a day for the direct supervision of pediatric nursing care.
  ⟨.duty, "A registered nurse with clinical pediatric experience", .yes, .no, "be on duty 24 hours a day for the direct supervision of pediatric nursing care", [], (.fact "be on duty 24 hours a day for the direct supervision of pediatric nursing care"), .review, 36805⟩,
  -- (C) There must be specific beds within an adult care unit designated for pediatric patients.
  ⟨.duty, "There", .yes, .no, "be specific beds within an adult care unit designated for pediatric patients", [], (.fact "be specific beds within an adult care unit designated for pediatric patients"), .review, 36806⟩,
  -- These beds and other equipment must be adaptable for pediatric patients younger than 15 years old.
  ⟨.duty, "These beds and other equipment", .yes, .no, "be adaptable for pediatric patients younger than 15 years old", [], (.fact "be adaptable for pediatric patients younger than 15 years old"), .review, 36807⟩,
  -- The area must be equipped with bathroom facilities for the exclusive use of pediatric patients.
  ⟨.duty, "The area", .yes, .no, "be equipped with bathroom facilities for the exclusive use of pediatric patients", [], (.fact "be equipped with bathroom facilities for the exclusive use of pediatric patients"), .review, 36808⟩,
  -- (D) Social services for pediatric patients shall be available in-hospital or through consultant arrangements and families of pediatric patients must be made aware of social services offered.
  ⟨.duty, "Social services for pediatric patients", .yes, .no, "be available in-hospital or through consultant arrangements and families of pediatric patients must be made aware of social services offered", [], (.fact "be available in-hospital or through consultant arrangements and families of pediatric patients must be made aware of social services offered"), .review, 36809⟩,
  -- (E) At a minimum, consultant arrangements shall be made for the provision of physical and occupational therapy for pediatric patients.
  ⟨.duty, "At a minimum, consultant arrangements", .yes, .no, "be made for the provision of physical and occupational therapy for pediatric patients", [], (.fact "be made for the provision of physical and occupational therapy for pediatric patients"), .review, 36810⟩
]
def art2378 : Article := ⟨2378,"105 CMR 130.730",art2378p0⟩

-- 105 CMR 130.740 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2379p0 : Array Rule := #[
  -- General pediatric services (Level II) must meet the following requirements in addition to those listed in 105 CMR 130.720:
  ⟨.duty, "General pediatric services (Level II)", .yes, .no, "meet the following requirements in addition to those listed in 105 CMR 130.720", [], (.fact "meet the following requirements in addition to those listed in 105 CMR 130.720"), .review, 36811⟩,
  -- (A) Environment. The hospital must have either:
  ⟨.duty, "Environment. The hospital", .yes, .no, "have either", [], (.fact "have either"), .review, 36812⟩,
  -- (1) a discrete unit designated for pediatric patients;
  ⟨.statement, "", .yes, .no, "(1) a discrete unit designated for pediatric patients;", [], (.fact "(1) a discrete unit designated for pediatric patients;"), .nonoperative, 36813⟩,
  -- or (2) a discrete sub-unit within an adult care unit containing beds permanently designated as pediatric beds, provided this sub-unit meets the following requirements:
  ⟨.statement, "", .yes, .no, "or (2) a discrete sub-unit within an adult care unit containing beds permanently designated as pediatric beds, provided this sub-unit meets the following requirements:", [], (.fact "or (2) a discrete sub-unit within an adult care unit containing beds permanently designated as pediatric beds, provided this sub-unit meets the following requirements:"), .nonoperative, 36814⟩,
  -- (a) Such pediatric beds are located in a specific room, or contiguous specific rooms, and such beds and other support equipment are appropriate for pediatric patients younger than 15 years old.
  ⟨.statement, "", .yes, .no, "(a) Such pediatric beds are located in a specific room, or contiguous specific rooms, and such beds and other support equipment are appropriate for pediatric patients younger than 15 years old.", [], (.fact "(a) Such pediatric beds are located in a specific room, or contiguous specific rooms, and such beds and other support equipment are appropriate for pediatric patients younger than 15 years old."), .nonoperative, 36815⟩,
  -- (b) The nursing station or sub-station serving pediatric patients is adjacent to the room(s) containing beds designated for pediatric patients.
  ⟨.statement, "", .yes, .no, "(b) The nursing station or sub-station serving pediatric patients is adjacent to the room(s) containing beds designated for pediatric patients.", [], (.fact "(b) The nursing station or sub-station serving pediatric patients is adjacent to the room(s) containing beds designated for pediatric patients."), .nonoperative, 36816⟩,
  -- Observation of these rooms is possible from the nursing station or sub-station.
  ⟨.statement, "", .yes, .no, "Observation of these rooms is possible from the nursing station or sub-station.", [], (.fact "Observation of these rooms is possible from the nursing station or sub-station."), .nonoperative, 36817⟩,
  -- (c) The pediatric service has written policies specifying the ages and types of diagnoses of patients who may be admitted to the sub-unit for elective and emergency purposes, and the types of procedures that may be performed on them.
  ⟨.permission, "The pediatric service has written policies specifying the ages and types of diagnoses of patients", (.fact "who"), .no, "be admitted to the sub-unit for elective and emergency purposes, and the types of procedures that may be performed on them", [], (.fact "be admitted to the sub-unit for elective and emergency purposes, and the types of procedures that may be performed on them"), .review, 36818⟩,
  -- (d) The pediatric sub-unit is situated in such a way that the flow of adult patients through it is discouraged.
  ⟨.statement, "", .yes, .no, "(d) The pediatric sub-unit is situated in such a way that the flow of adult patients through it is discouraged.", [], (.fact "(d) The pediatric sub-unit is situated in such a way that the flow of adult patients through it is discouraged."), .nonoperative, 36819⟩,
  -- (3) The service must have an area or areas that are used primarily for recreation or play, and equipped with items appropriate for the pediatric patients of the age using the areas.
  ⟨.duty, "The service", .yes, .no, "have an area or areas that are used primarily for recreation or play, and equipped with items appropriate for the pediatric patients of the age using the areas", [], (.fact "have an area or areas that are used primarily for recreation or play, and equipped with items appropriate for the pediatric patients of the age using the areas"), .review, 36820⟩,
  -- (B) Administration and Staffing. (1) The hospital must have a designated Chief of Pediatrics who is a board certified pediatrician.
  ⟨.duty, "Administration and Staffing. (1) The hospital", .yes, .no, "have a designated Chief of Pediatrics who is a board certified pediatrician", [], (.fact "have a designated Chief of Pediatrics who is a board certified pediatrician"), .draft, 36821⟩,
  -- The Chief of Pediatrics or one or more physicians designated by the Chief shall be on call at all times for the care of pediatric patients.
  ⟨.duty, "The Chief of Pediatrics or one or more physicians designated by the Chief", .yes, .no, "be on call at all times for the care of pediatric patients", [], (.fact "be on call at all times for the care of pediatric patients"), .review, 36822⟩,
  -- (2) There must be a physician trained in pediatric resuscitation available in-hospital 24 hours a day.
  ⟨.construction, "There", .yes, .no, "be a physician trained in pediatric resuscitation available in-hospital 24 hours a day", [], (.fact "be a physician trained in pediatric resuscitation available in-hospital 24 hours a day"), .review, 36823⟩,
  -- (3) Any pediatric residents and interns assigned to a Level II service shall be supervised by a pediatrician with full privileges at the hospital.
  ⟨.duty, "Any pediatric residents and interns assigned to a Level II service", .yes, .no, "be supervised by a pediatrician with full privileges at the hospital", [], (.fact "be supervised by a pediatrician with full privileges at the hospital"), .review, 36824⟩,
  -- (4) A registered nurse designated by the hospital shall be accountable for the 24 hour nursing management of the Level II service.
  ⟨.duty, "A registered nurse designated by the hospital", .yes, .no, "be accountable for the 24 hour nursing management of the Level II service", [], (.fact "be accountable for the 24 hour nursing management of the Level II service"), .review, 36825⟩,
  -- At a minimum, this nurse shall have at least five years of documented nursing experience of which at least two years is pediatric nursing experience and be bachelor’s prepared.
  ⟨.duty, "At a minimum, this nurse", .yes, .no, "have at least five years of documented nursing experience of which at least two years is pediatric nursing experience and be bachelor’s prepared", [⟨"at least five years",.ge,5,1,"year"⟩, ⟨"at least two years",.ge,2,1,"year"⟩], (.fact "have at least five years of documented nursing experience of which at least two years is pediatric nursing experience and be bachelor’s prepared"), .review, 36826⟩,
  -- (5) At least one registered nurse with pediatric nursing experience shall be assigned to work in each pediatric unit or sub-unit at all times.
  ⟨.duty, "At least one registered nurse with pediatric nursing experience", .yes, .no, "be assigned to work in each pediatric unit or sub-unit at all times", [], (.fact "be assigned to work in each pediatric unit or sub-unit at all times"), .review, 36827⟩,
  -- (C) Services. (1) Social services for pediatric patients must be available in-hospital or through consultant arrangements, and their existence must be made known to the families of pediatric patients.
  ⟨.duty, "Services. (1) Social services for pediatric patients", .yes, .no, "be available in-hospital or through consultant arrangements, and their existence must be made known to the families of pediatric patients", [], (.fact "be available in-hospital or through consultant arrangements, and their existence must be made known to the families of pediatric patients"), .review, 36828⟩,
  -- (2) Physical and occupational therapy services shall be available in-hospital or through consultant arrangements.
  ⟨.duty, "Physical and occupational therapy services", .yes, .no, "be available in-hospital or through consultant arrangements", [], (.fact "be available in-hospital or through consultant arrangements"), .review, 36829⟩,
  -- (3) A technician to perform laboratory tests shall be available on a 24-hour basis, in-hospital or on call within l5 minutes.
  ⟨.duty, "A technician to perform laboratory tests", .yes, .no, "be available on a 24-hour basis, in-hospital or on call within l5 minutes", [], (.fact "be available on a 24-hour basis, in-hospital or on call within l5 minutes"), .review, 36830⟩,
  -- (4) A radiology technician shall be available on a 24-hour basis, in-hospital or ready to obtain images within 30 minutes.
  ⟨.duty, "A radiology technician", .yes, .no, "be available on a 24-hour basis, in-hospital or ready to obtain images within 30 minutes", [⟨"within 30 minutes",.le,30,1,"minute"⟩], (.fact "be available on a 24-hour basis, in-hospital or ready to obtain images within 30 minutes"), .review, 36831⟩,
  -- (5) When necessary, a registered dietitian shall be available to Level II service staff and the families of pediatric patients for consultation concerning pediatric nutrition.
  ⟨.duty, "a registered dietitian", (.fact "When necessary"), .no, "be available to Level II service staff and the families of pediatric patients for consultation concerning pediatric nutrition", [], (.fact "be available to Level II service staff and the families of pediatric patients for consultation concerning pediatric nutrition"), .review, 36832⟩,
  -- (6) Pharmacy services including 24-hour availability of medications and intravenous solutions must be available in-hospital.
  ⟨.duty, "Pharmacy services including 24-hour availability of medications and intravenous solutions", .yes, .no, "be available in-hospital", [], (.fact "be available in-hospital"), .review, 36833⟩,
  -- Pharmacy consultations with pharmacists experienced in pediatrics must be available on call 24 hours a day.
  ⟨.duty, "Pharmacy consultations with pharmacists experienced in pediatrics", .yes, .no, "be available on call 24 hours a day", [], (.fact "be available on call 24 hours a day"), .review, 36834⟩
]
def art2379 : Article := ⟨2379,"105 CMR 130.740",art2379p0⟩

-- 105 CMR 130.750 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2380p0 : Array Rule := #[
  -- Tertiary pediatric services (Level III) must meet the requirements listed in 105 CMR 130.720 and 130.740.
  ⟨.duty, "Tertiary pediatric services (Level III)", .yes, .no, "meet the requirements listed in 105 CMR 130.720 and 130.740", [], (.fact "meet the requirements listed in 105 CMR 130.720 and 130.740"), .review, 36835⟩,
  -- In addition, Level III services must meet the following requirements (in case of conflict between these requirements and those listed in 105 CMR 130.740, Level III services must meet the requirements listed in 105 CMR 130.750):
  ⟨.duty, "In addition, Level III services", .yes, .no, "meet the following requirements (in case of conflict between these requirements and those listed in 105 CMR 130.740, Level III services must meet the requirements listed in 105 CMR 130.750)", [], (.fact "meet the following requirements (in case of conflict between these requirements and those listed in 105 CMR 130.740, Level III services must meet the requirements listed in 105 CMR 130.750)"), .review, 36836⟩,
  -- (A) At least one social worker with an M.S.W. and experience working with pediatric patients and their families must be assigned to the pediatric service.
  ⟨.duty, "At least one social worker with an M.S.W. and experience working with pediatric patients and their families", .yes, .no, "be assigned to the pediatric service", [], (.fact "be assigned to the pediatric service"), .review, 36837⟩,
  -- (B) Occupational therapy services must be available in-hospital and provided or supervised by an occupational therapist with documented experience as a pediatric occupational therapist.
  ⟨.duty, "Occupational therapy services", .yes, .no, "be available in-hospital and provided or supervised by an occupational therapist with documented experience as a pediatric occupational therapist", [], (.fact "be available in-hospital and provided or supervised by an occupational therapist with documented experience as a pediatric occupational therapist"), .review, 36838⟩,
  -- (C) Physical therapy services must be available in-hospital and provided or supervised by a physical therapist with documented experience as a pediatric physical therapist.
  ⟨.duty, "Physical therapy services", .yes, .no, "be available in-hospital and provided or supervised by a physical therapist with documented experience as a pediatric physical therapist", [], (.fact "be available in-hospital and provided or supervised by a physical therapist with documented experience as a pediatric physical therapist"), .review, 36839⟩,
  -- (D) There must be a board certified or board eligible radiologist or a radiology resident in- hospital at all times.
  ⟨.construction, "There", .yes, .no, "be a board certified or board eligible radiologist or a radiology resident in- hospital at all times", [], (.fact "be a board certified or board eligible radiologist or a radiology resident in- hospital at all times"), .review, 36840⟩,
  -- (E) At least one radiologist and one radiology technician in the hospital at all times must have training and experience in pediatric radiology and radiologic technology respectivelybeyond that required for board certification in radiology and certification in radiologic technology.
  ⟨.duty, "At least one radiologist and one radiology technician in the hospital at all times", .yes, .no, "have training and experience in pediatric radiology and radiologic technology respectivelybeyond that required for board certification in radiology and certification in radiologic technology", [], (.fact "have training and experience in pediatric radiology and radiologic technology respectivelybeyond that required for board certification in radiology and certification in radiologic technology"), .review, 36841⟩,
  -- (F) There must be a pediatric patient recreation program supervised by at least one trained activity therapist, whose education and experience is in one or more of the following fields: child development, early childhood education, or early childhood counseling.
  ⟨.construction, "There", .yes, .no, "be a pediatric patient recreation program supervised by at least one trained activity therapist, whose education and experience is in one or more of the following fields: child development, early childhood education, or early childhood counseling", [], (.fact "be a pediatric patient recreation program supervised by at least one trained activity therapist, whose education and experience is in one or more of the following fields: child development, early childhood education, or early childhood counseling"), .review, 36842⟩,
  -- (G) Each Level III service must have a pediatric intensive care unit (PICU), discrete from the adult ICU, that is designed and staffed to provide for critically ill or potentially critically ill pediatric patients who need highly specialized intervention and advanced life-support technology.
  ⟨.duty, "Each Level III service", .yes, .no, "have a pediatric intensive care unit (PICU), discrete from the adult ICU, that is designed and staffed to provide for critically ill or potentially critically ill pediatric patients who need highly specialized intervention and advanced life-support technology", [], (.fact "have a pediatric intensive care unit (PICU), discrete from the adult ICU, that is designed and staffed to provide for critically ill or potentially critically ill pediatric patients who need highly specialized intervention and advanced life-support technology"), .review, 36843⟩,
  -- The PICU shall meet the following requirements:
  ⟨.duty, "The PICU", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 36844⟩,
  -- (1) The PICU shall be directed by a board-certified pediatrician, or a pediatric anesthesiologist board-certified in anesthesiology, who has documented special training and experience in the care and management of critically-ill pediatric patients.
  ⟨.duty, "The PICU", .yes, .no, "be directed by a board-certified pediatrician, or a pediatric anesthesiologist board-certified in anesthesiology, who has documented special training and experience in the care and management of critically-ill pediatric patients", [], (.fact "be directed by a board-certified pediatrician, or a pediatric anesthesiologist board-certified in anesthesiology, who has documented special training and experience in the care and management of critically-ill pediatric patients"), .review, 36845⟩,
  -- (2) The PICU Director shall be assisted by at least one Associate Director who is a board- certified pediatrician or anesthesiologist with special training and experience in the care and management of critically ill pediatric patients.
  ⟨.duty, "The PICU Director", .yes, .no, "be assisted by at least one Associate Director who is a board- certified pediatrician or anesthesiologist with special training and experience in the care and management of critically ill pediatric patients", [], (.fact "be assisted by at least one Associate Director who is a board- certified pediatrician or anesthesiologist with special training and experience in the care and management of critically ill pediatric patients"), .review, 36846⟩,
  -- (3) A physician who is responsible for the PICU patients shall be in-hospital 24 hours a day.
  ⟨.duty, "A physician", (.fact "who is responsible for the PICU patients"), .no, "be in-hospital 24 hours a day", [], (.fact "be in-hospital 24 hours a day"), .review, 36847⟩,
  -- (4) A person capable of intubating and resuscitating pediatric patients shall be available within or immediately adjacent to the PICU 24 hours a day.
  ⟨.duty, "A person capable of intubating and resuscitating pediatric patients", .yes, .no, "be available within or immediately adjacent to the PICU 24 hours a day", [], (.fact "be available within or immediately adjacent to the PICU 24 hours a day"), .review, 36848⟩,
  -- (5) Consultant board-certified physicians with training and experience in the following: pediatric surgery, cardio-thoracic surgery, neurosurgery, and neurology shall be available to the PICU 24 hours a day.
  ⟨.duty, "Consultant board-certified physicians with training and experience in the following: pediatric surgery, cardio-thoracic surgery, neurosurgery, and neurology", .yes, .no, "be available to the PICU 24 hours a day", [], (.fact "be available to the PICU 24 hours a day"), .review, 36849⟩,
  -- Consultants from other subspecialties shall be available as necessary.
  ⟨.duty, "Consultants from other subspecialties", .yes, .no, "be available as necessary", [], (.fact "be available as necessary"), .review, 36850⟩,
  -- (6) The hospital shall designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the PICU service.
  ⟨.duty, "The hospital", .yes, .no, "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the PICU service", [], (.fact "designate a registered nurse who has responsibility and accountability for the 24 hour nursing management of the PICU service"), .review, 36851⟩,
  -- She or he shall have at least five years of nursing experience, of which at least two years is pediatric nursing experience, be bachelor’s prepared and meet the qualifications for the management position as defined by hospital policy.
  ⟨.duty, "She or he", .yes, .no, "have at least five years of nursing experience, of which at least two years is pediatric nursing experience, be bachelor’s prepared and meet the qualifications for the management position as defined by hospital policy", [⟨"at least five years",.ge,5,1,"year"⟩, ⟨"at least two years",.ge,2,1,"year"⟩], (.fact "have at least five years of nursing experience, of which at least two years is pediatric nursing experience, be bachelor’s prepared and meet the qualifications for the management position as defined by hospital policy"), .review, 36852⟩,
  -- (7) Registered nurses in the PICU shall have had documented experience in either clinical pediatric nursing or adult medical/surgical nursing and shall have received specialized orientation in the care and management of critically-ill pediatric patients prior to assuming PICU staff nurse positions.
  ⟨.duty, "Registered nurses in the PICU", .yes, .no, "have had documented experience in either clinical pediatric nursing or adult medical/surgical nursing and shall have received specialized orientation in the care and management of critically-ill pediatric patients prior to assuming PICU staff nurse positions", [], (.both (.fact "have had documented experience in either clinical pediatric nursing or adult medical/surgical nursing") (.fact "have received specialized orientation in the care and management of critically-ill pediatric patients prior to assuming PICU staff nurse positions")), .review, 36853⟩,
  -- (8) The registered nurse/patient ratio in the PICU shall be between 1:1 and 1:2, depending upon the number of nursing care hours required by each patient in accordance with M.G.L. c. 111, § 231 and 958 CMR 8.00: Patient Assignment Limits for Registered Nurses in Intensive Care Units in Acute Hospitals.
  ⟨.duty, "The registered nurse/patient ratio in the PICU", (.fact "upon the number of nursing care hours required by each patient in accordance with M.G.L. c. 111, § 231 and 958 CMR 8.00: Patient Assignment Limits for Registered Nurses in Intensive Care Units in Acute Hospitals"), .no, "be between 1:1 and 1:2, depending", [], (.fact "be between 1:1 and 1:2, depending"), .review, 36854⟩,
  -- (9) Support personnel Respiratory therapyservices necessaryto operate, maintain, regulate, or repair monitoring and ventilatory equipment shall be available to the PICU 24 hours a day.
  ⟨.duty, "Support personnel Respiratory therapyservices necessaryto operate, maintain, regulate, or repair monitoring and ventilatory equipment", .yes, .no, "be available to the PICU 24 hours a day", [], (.fact "be available to the PICU 24 hours a day"), .review, 36855⟩
]
def art2380 : Article := ⟨2380,"105 CMR 130.750",art2380p0⟩

-- 105 CMR 130.760 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2381p0 : Array Rule := #[
  -- Pediatric specialty services must apply to the Department, as set forth in guidance by the Department, for designation of the level of their pediatric service as so defined in 105 CMR 130.700.
  ⟨.construction, "Pediatric specialty services", .yes, .no, "apply to the Department, as set forth in guidance by the Department, for designation of the level of their pediatric service as so defined in 105 CMR 130.700", [], (.fact "apply to the Department, as set forth in guidance by the Department, for designation of the level of their pediatric service as so defined in 105 CMR 130.700"), .review, 36856⟩,
  -- Absent a waiver from the Department, each such service shall comply with all the requirements for the level of care at which it is designated.
  ⟨.duty, "Absent a waiver from the Department, each such service", .yes, .no, "comply with all the requirements for the level of care at which it is designated", [], (.fact "comply with all the requirements for the level of care at which it is designated"), .draft, 36857⟩
]
def art2381 : Article := ⟨2381,"105 CMR 130.760",art2381p0⟩

-- 105 CMR 130.761 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2382p0 : Array Rule := #[
  -- (A) All hospitals providing emergency care for pediatric patients, as defined by 105 CMR 130.700, shall meet the following requirements:
  ⟨.duty, "All hospitals providing emergency care for pediatric patients, as defined by 105 CMR 130.700", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 36858⟩,
  -- (1) At least one physician with training in pediatric resuscitation shall be on duty in the emergency room at all times.
  ⟨.duty, "At least one physician with training in pediatric resuscitation", .yes, .no, "be on duty in the emergency room at all times", [], (.fact "be on duty in the emergency room at all times"), .review, 36859⟩,
  -- (2) A pediatrician or a general or family practitioner who regularly sees pediatric patients of all ages shall be on call 24 hours a day and available for consultation in the emergency room within 30 minutes.
  ⟨.duty, "A pediatrician or a general or family practitioner", (.fact "who regularly sees pediatric patients of all ages"), .no, "be on call 24 hours a day and available for consultation in the emergency room within 30 minutes", [⟨"within 30 minutes",.le,30,1,"minute"⟩], (.fact "be on call 24 hours a day and available for consultation in the emergency room within 30 minutes"), .review, 36860⟩,
  -- (3) The hospital shall develop and implement a policy providing for consultation and/or referral from the emergency room to an appropriate pediatric inpatient service.
  ⟨.duty, "The hospital", .yes, .no, "develop and implement a policy providing for consultation and/or referral from the emergency room to an appropriate pediatric inpatient service", [], (.fact "develop and implement a policy providing for consultation and/or referral from the emergency room to an appropriate pediatric inpatient service"), .review, 36861⟩,
  -- (4) Equipment and medication necessary for pediatric emergency resuscitation shall be readily available in the emergency room.
  ⟨.duty, "Equipment and medication necessary for pediatric emergency resuscitation", .yes, .no, "be readily available in the emergency room", [], (.fact "be readily available in the emergency room"), .review, 36862⟩,
  -- (5) Radiology and laboratory services, including appropriately board-certified physicians and technicians, shall be available on call 24 hours a day.
  ⟨.duty, "Radiology and laboratory services, including appropriately board-certified physicians and technicians", .yes, .no, "be available on call 24 hours a day", [], (.fact "be available on call 24 hours a day"), .review, 36863⟩,
  -- (6) The emergency service shall develop and implement written policies and procedures for the management of pediatric problems.
  ⟨.duty, "The emergency service", .yes, .no, "develop and implement written policies and procedures for the management of pediatric problems", [], (.fact "develop and implement written policies and procedures for the management of pediatric problems"), .review, 36864⟩,
  -- (B) Emergency services in hospitals having a tertiary pediatric service (Level III) as defined by 105 CMR 130.705, shall meet the requirements of 105 CMR 130.761(A) and in addition the following requirements:
  ⟨.duty, "Emergency services in hospitals having a tertiary pediatric service (Level III) as defined by 105 CMR 130.705", .yes, .no, "meet the requirements of 105 CMR 130.761(A) and in addition the following requirements", [], (.fact "meet the requirements of 105 CMR 130.761(A) and in addition the following requirements"), .review, 36865⟩,
  -- (1) At least one physician experienced in pediatric emergency care shall be on duty in the emergency care area at all times.
  ⟨.duty, "At least one physician experienced in pediatric emergency care", .yes, .no, "be on duty in the emergency care area at all times", [], (.fact "be on duty in the emergency care area at all times"), .review, 36866⟩,
  -- (2) There shall be board certified or board eligible physician coverage on call to provide care for any critically injured or ill pediatric patient at all times.
  ⟨.duty, "There", .yes, .no, "be board certified or board eligible physician coverage on call to provide care for any critically injured or ill pediatric patient at all times", [], (.fact "be board certified or board eligible physician coverage on call to provide care for any critically injured or ill pediatric patient at all times"), .review, 36867⟩,
  -- This coverage shall include but not necessarily be limited to pediatrics, surgery, and anesthesiology.
  ⟨.inclusion, "This coverage", .yes, .no, "but not necessarily be limited to pediatrics, surgery, and anesthesiology", [], (.fact "but not necessarily be limited to pediatrics, surgery, and anesthesiology"), .review, 36868⟩,
  -- (3) Social services and psychiatric services shall be available on call 24 hours a day.
  ⟨.duty, "Social services and psychiatric services", .yes, .no, "be available on call 24 hours a day", [], (.fact "be available on call 24 hours a day"), .review, 36869⟩
]
def art2382 : Article := ⟨2382,"105 CMR 130.761",art2382p0⟩

-- 105 CMR 130.800 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2383p0 : Array Rule := #[
  -- A hospital that provides a hospice service must be licensed pursuant to 105 CMR 141.000: The Licensure of Hospice Programs.
  ⟨.duty, "A hospital", (.fact "that provides a hospice service"), .no, "be licensed pursuant to 105 CMR 141.000: The Licensure of Hospice Programs", [], (.fact "be licensed pursuant to 105 CMR 141.000: The Licensure of Hospice Programs"), .review, 36870⟩
]
def art2383 : Article := ⟨2383,"105 CMR 130.800",art2383p0⟩

-- 105 CMR 130.810 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2384p0 : Array Rule := #[
  -- An applicant to add birth center services to its license shall develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval.
  ⟨.duty, "An applicant to add birth center services to its license", .yes, .no, "develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval", [], (.fact "develop, through an interdisciplinary team, written policies and procedures to ensure the safe operation of the birth center prior to submitting an application for approval"), .review, 36871⟩,
  -- A birth center shall implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures.
  ⟨.duty, "A birth center", .yes, .no, "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures", [], (.fact "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures"), .review, 36872⟩,
  -- A birth center shall ensure that all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility.
  ⟨.duty, "A birth center", .yes, .no, "ensure that all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility", [], (.fact "ensure that all staff, including any temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed by the facility"), .review, 36873⟩,
  -- A birth center’s policies shall include at a minimum, but not be limited to:
  ⟨.inclusion, "A birth center’s policies", .yes, .no, "at a minimum, but not be limited to", [], (.fact "at a minimum, but not be limited to"), .review, 36874⟩,
  -- (A) Patient admission criteria including specific information by which a pregnant person’s risk status will be established.
  ⟨.procedure, "Patient admission criteria including specific information by", (.fact "which a pregnant person’s risk status"), .no, "be established", [], (.fact "be established"), .review, 36875⟩,
  -- (B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care.
  ⟨.statement, "", .yes, .no, "(B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care.", [], (.fact "(B) Off-hour coverage. (C) Consultation and referral for obstetric and pediatric care."), .nonoperative, 36876⟩,
  -- (D) Specific patient transfer criteria.
  ⟨.statement, "", .yes, .no, "(D) Specific patient transfer criteria.", [], (.fact "(D) Specific patient transfer criteria."), .nonoperative, 36877⟩,
  -- (E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation.
  ⟨.statement, "", .yes, .no, "(E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation.", [], (.fact "(E) Emergency procedures, including adult and neonatal cardiopulmonary resuscitation."), .nonoperative, 36878⟩,
  -- (F) Standards for medication procurement, storage and administration.
  ⟨.statement, "", .yes, .no, "(F) Standards for medication procurement, storage and administration.", [], (.fact "(F) Standards for medication procurement, storage and administration."), .nonoperative, 36879⟩,
  -- (G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines.
  ⟨.statement, "", .yes, .no, "(G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines.", [], (.fact "(G) Protocols for screening newborns for critical congenital heart disease with pulse oximetry or another test approved by the Department in accordance with Department guidelines."), .nonoperative, 36880⟩
]
def art2384 : Article := ⟨2384,"105 CMR 130.810",art2384p0⟩

-- 105 CMR 130.811 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2385p0 : Array Rule := #[
  -- A birth center shall have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients, including but not limited to:
  ⟨.duty, "A birth center", .yes, .no, "have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients, including but not limited to", [], (.fact "have adequate, trained staff who are licensed as required and are available at all times to meet the needs of its patients, including but not limited to"), .review, 36881⟩,
  -- (A) Administrative Director of the Birth Center.
  ⟨.statement, "", .yes, .no, "(A) Administrative Director of the Birth Center.", [], (.fact "(A) Administrative Director of the Birth Center."), .nonoperative, 36882⟩,
  -- (1) A birth center shall have an administrative director who shall be responsible to the hospital administrator for implementing and overseeing the operational policies of the birth center.
  ⟨.duty, "A birth center", .yes, .no, "have an administrative director who shall be responsible to the hospital administrator for implementing and overseeing the operational policies of the birth center", [], (.fact "have an administrative director who shall be responsible to the hospital administrator for implementing and overseeing the operational policies of the birth center"), .review, 36883⟩,
  -- (2) The director must have health care and business experience.
  ⟨.duty, "The director", .yes, .no, "have health care and business experience", [], (.fact "have health care and business experience"), .review, 36884⟩,
  -- (3) One person may serve as both administrative director and director of Medical Affairs if the individual meets the requirements for both positions and can perform the duties of both positions.
  ⟨.permission, "One person", (.fact "if the individual meets the requirements for both positions and can perform the duties of both positions"), .no, "serve as both administrative director and director of Medical Affairs", [], (.fact "serve as both administrative director and director of Medical Affairs"), .review, 36885⟩,
  -- (B) Director of Medical Affairs. (1) A birth center shall have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, family practitioner or gynecologist.
  ⟨.duty, "Director of Medical Affairs. (1) A birth center", .yes, .no, "have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, family practitioner or gynecologist", [], (.fact "have a Director of Medical Affairs who shall be an obstetrician, a certified nurse midwife, family practitioner or gynecologist"), .review, 36886⟩,
  -- (2) The Director of Medical Affairs shall be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care including policies, procedures and protocols that are outside the scope of midwifery practice.
  ⟨.duty, "The Director of Medical Affairs", .yes, .no, "be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care including policies, procedures and protocols that are outside the scope of midwifery practice", [], (.fact "be responsible for advising and consulting with the medical staff of the birth center on all matters related to medical management of pregnancy, birth, post-partum, newborn and gynecologic health care including policies, procedures and protocols that are outside the scope of midwifery practice"), .review, 36887⟩,
  -- (C) Required Staffing at Births. (1) Birth Attendant.
  ⟨.statement, "", .yes, .no, "(C) Required Staffing at Births. (1) Birth Attendant.", [], (.fact "(C) Required Staffing at Births. (1) Birth Attendant."), .nonoperative, 36888⟩,
  -- A certified nurse-midwife or an obstetrician or family practitioner shall attend each pregnant person in labor from the time of admission;
  ⟨.duty, "A certified nurse-midwife or an obstetrician or family practitioner", .yes, .no, "attend each pregnant person in labor from the time of admission", [], (.fact "attend each pregnant person in labor from the time of admission"), .review, 36889⟩,
  -- during labor; during the birth; and through the immediate postpartum period.
  ⟨.statement, "", .yes, .no, "during labor; during the birth; and through the immediate postpartum period.", [], (.fact "during labor; during the birth; and through the immediate postpartum period."), .nonoperative, 36890⟩,
  -- Such attendance may be delegated only to another birth attendant.
  ⟨.permission, "Such attendance", .yes, .no, "be delegated only to another birth attendant", [], (.fact "be delegated only to another birth attendant"), .review, 36891⟩,
  -- (2) Birth Assistant. A second staff person shall also be present at each birth.
  ⟨.duty, "Birth Assistant. A second staff person", .yes, .no, "also be present at each birth", [], (.fact "also be present at each birth"), .review, 36892⟩,
  -- The second staff person must be either a certified nurse-midwife or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines.
  ⟨.duty, "The second staff person", .yes, .no, "be either a certified nurse-midwife or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines", [], (.fact "be either a certified nurse-midwife or a licensed nurse, or a provider licensed or certified by the Department as specified in Department guidelines"), .review, 36893⟩,
  -- For purposes of 105 CMR 140.902(C), licensed nurses shall include registered nurses and licensed practical nurses.
  ⟨.inclusion, "For purposes of 105 CMR 140.902(C), licensed nurses", .yes, .no, "registered nurses and licensed practical nurses", [], (.fact "registered nurses and licensed practical nurses"), .review, 36894⟩,
  -- (3) Licensed nurses functioning as a birth assistant must have experience providing direct clinical care to laboring and birthing patients, in any setting, that includes training or experience in:
  ⟨.duty, "Licensed nurses functioning as a birth assistant", .yes, .no, "have experience providing direct clinical care to laboring and birthing patients, in any setting, that includes training or experience in", [], (.fact "have experience providing direct clinical care to laboring and birthing patients, in any setting, that includes training or experience in"), .review, 36895⟩,
  -- (a) adult and infant resuscitation;
  ⟨.statement, "", .yes, .no, "(a) adult and infant resuscitation;", [], (.fact "(a) adult and infant resuscitation;"), .nonoperative, 36896⟩,
  -- (b) assessing the phases and stages of labor;
  ⟨.statement, "", .yes, .no, "(b) assessing the phases and stages of labor;", [], (.fact "(b) assessing the phases and stages of labor;"), .nonoperative, 36897⟩,
  -- (c) psychology and physiology of labor and delivery;
  ⟨.statement, "", .yes, .no, "(c) psychology and physiology of labor and delivery;", [], (.fact "(c) psychology and physiology of labor and delivery;"), .nonoperative, 36898⟩,
  -- and (d) equipment and supplies used for labor and delivery.
  ⟨.statement, "", .yes, .no, "and (d) equipment and supplies used for labor and delivery.", [], (.fact "and (d) equipment and supplies used for labor and delivery."), .nonoperative, 36899⟩
]
def art2385 : Article := ⟨2385,"105 CMR 130.811",art2385p0⟩

-- 105 CMR 130.812 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2386p0 : Array Rule := #[
  -- Each birth center shall have safe and adequate equipment available to meet the needs of its patients, including those with disabilities, and shall include at a minimum:
  ⟨.duty, "Each birth center", .yes, .no, "have safe and adequate equipment available to meet the needs of its patients, including those with disabilities, and shall include at a minimum", [], (.both (.fact "have safe and adequate equipment available to meet the needs of its patients, including those with disabilities,") (.fact "include at a minimum")), .review, 36900⟩,
  -- (A) A neonatal warming device in accordance with Department guidelines.
  ⟨.statement, "", .yes, .no, "(A) A neonatal warming device in accordance with Department guidelines.", [], (.fact "(A) A neonatal warming device in accordance with Department guidelines."), .nonoperative, 36901⟩,
  -- (B) A microscope for routine office examination of vaginal smears.
  ⟨.statement, "", .yes, .no, "(B) A microscope for routine office examination of vaginal smears.", [], (.fact "(B) A microscope for routine office examination of vaginal smears."), .nonoperative, 36902⟩,
  -- (C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler.
  ⟨.statement, "", .yes, .no, "(C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler.", [], (.fact "(C) A sufficient number of sphygmomanometers and auscultation equipment, including a fetoscope or fetal doppler."), .nonoperative, 36903⟩,
  -- (D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols.
  ⟨.statement, "", .yes, .no, "(D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols.", [], (.fact "(D) Equipment and supplies for administration of intravenous fluids, and adult and infant resuscitation as required by procedures outlined in the birth center's protocols."), .nonoperative, 36904⟩,
  -- (E) A supply of oxygen including portable oxygen available for emergency use.
  ⟨.statement, "", .yes, .no, "(E) A supply of oxygen including portable oxygen available for emergency use.", [], (.fact "(E) A supply of oxygen including portable oxygen available for emergency use."), .nonoperative, 36905⟩,
  -- (F) Portable suction available for both the birthing person and the infant.
  ⟨.statement, "", .yes, .no, "(F) Portable suction available for both the birthing person and the infant.", [], (.fact "(F) Portable suction available for both the birthing person and the infant."), .nonoperative, 36906⟩
]
def art2386 : Article := ⟨2386,"105 CMR 130.812",art2386p0⟩

-- 105 CMR 130.813 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2387p0 : Array Rule := #[
  -- A birth center shall maintain accurate and complete records on all of its patients.
  ⟨.duty, "A birth center", .yes, .no, "maintain accurate and complete records on all of its patients", [], (.fact "maintain accurate and complete records on all of its patients"), .review, 36907⟩,
  -- (A) At a minimum, with respect to each newborn, the following information shall be included:
  ⟨.duty, "At a minimum, with respect to each newborn, the following information", .yes, .no, "be included", [], (.fact "be included"), .review, 36908⟩,
  -- (1) The condition of the infant at birth to include APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states.
  ⟨.inclusion, "The condition of the infant at birth to", .yes, .no, "APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states", [], (.fact "APGAR Score (or its equivalent) at one minute and five minutes, time of sustained respiration, details of physical abnormalities and pathological states"), .review, 36909⟩,
  -- (2) Date and hour of birth, birth weight and period of gestation.
  ⟨.statement, "", .yes, .no, "(2) Date and hour of birth, birth weight and period of gestation.", [], (.fact "(2) Date and hour of birth, birth weight and period of gestation."), .nonoperative, 36910⟩,
  -- (3) Number of cord vessels and any abnormalities of the placenta.
  ⟨.statement, "", .yes, .no, "(3) Number of cord vessels and any abnormalities of the placenta.", [], (.fact "(3) Number of cord vessels and any abnormalities of the placenta."), .nonoperative, 36911⟩,
  -- (4) Verification of eye prophylaxis.
  ⟨.statement, "", .yes, .no, "(4) Verification of eye prophylaxis.", [], (.fact "(4) Verification of eye prophylaxis."), .nonoperative, 36912⟩,
  -- (5) Metabolic screening. (6) Treatments, medications and special procedures.
  ⟨.statement, "", .yes, .no, "(5) Metabolic screening. (6) Treatments, medications and special procedures.", [], (.fact "(5) Metabolic screening. (6) Treatments, medications and special procedures."), .nonoperative, 36913⟩,
  -- (7) Condition at discharge or transfer.
  ⟨.statement, "", .yes, .no, "(7) Condition at discharge or transfer.", [], (.fact "(7) Condition at discharge or transfer."), .nonoperative, 36914⟩,
  -- (B) At a minimum, with respect to each pregnant and birthing person, the following information shall be included:
  ⟨.duty, "At a minimum, with respect to each pregnant and birthing person, the following information", .yes, .no, "be included", [], (.fact "be included"), .review, 36915⟩,
  -- (1) Birth person's medical and obstetric history including prenatal course.
  ⟨.statement, "", .yes, .no, "(1) Birth person's medical and obstetric history including prenatal course.", [], (.fact "(1) Birth person's medical and obstetric history including prenatal course."), .nonoperative, 36916⟩,
  -- (2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibody and Group B streptococcal culture results.
  ⟨.statement, "", .yes, .no, "(2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibody and Group B streptococcal culture results.", [], (.fact "(2) Antenatal blood serology, Rh factor, blood type, HBsAg test, rubella antibody and Group B streptococcal culture results."), .nonoperative, 36917⟩,
  -- In addition, results of maternal HIV testing, if applicable.
  ⟨.statement, "", .yes, .no, "In addition, results of maternal HIV testing, if applicable.", [], (.fact "In addition, results of maternal HIV testing, if applicable."), .nonoperative, 36918⟩,
  -- (3) Admission examination including the condition of both the birthing person and fetus.
  ⟨.statement, "", .yes, .no, "(3) Admission examination including the condition of both the birthing person and fetus.", [], (.fact "(3) Admission examination including the condition of both the birthing person and fetus."), .nonoperative, 36919⟩,
  -- (4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife.
  ⟨.statement, "", .yes, .no, "(4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife.", [], (.fact "(4) Complete description of progress of labor and delivery, signed by the attending physician or certified nurse midwife."), .nonoperative, 36920⟩,
  -- (5) Names and credentials of all those present during delivery.
  ⟨.statement, "", .yes, .no, "(5) Names and credentials of all those present during delivery.", [], (.fact "(5) Names and credentials of all those present during delivery."), .nonoperative, 36921⟩,
  -- (6) Description of postpartum course, including complications and treatments, signed by the attending physician or certified nurse midwife.
  ⟨.statement, "", .yes, .no, "(6) Description of postpartum course, including complications and treatments, signed by the attending physician or certified nurse midwife.", [], (.fact "(6) Description of postpartum course, including complications and treatments, signed by the attending physician or certified nurse midwife."), .nonoperative, 36922⟩,
  -- (7) Medications, including contraceptives, prescribed at discharge.
  ⟨.statement, "", .yes, .no, "(7) Medications, including contraceptives, prescribed at discharge.", [], (.fact "(7) Medications, including contraceptives, prescribed at discharge."), .nonoperative, 36923⟩,
  -- (8) Assessment, diagnosis, interventions and teaching.
  ⟨.statement, "", .yes, .no, "(8) Assessment, diagnosis, interventions and teaching.", [], (.fact "(8) Assessment, diagnosis, interventions and teaching."), .nonoperative, 36924⟩,
  -- (9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided.
  ⟨.statement, "", .yes, .no, "(9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided.", [], (.fact "(9) Method of infant feeding and infant feeding plan of care and progress and documentation of lactation care and services provided."), .nonoperative, 36925⟩,
  -- (10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family.
  ⟨.statement, "", .yes, .no, "(10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family.", [], (.fact "(10) If neonatal death occurs, cause of death, assessment of the family's coping mechanisms and plans for follow-up and/or referral of the family."), .nonoperative, 36926⟩
]
def art2387 : Article := ⟨2387,"105 CMR 130.813",art2387p0⟩

-- 105 CMR 130.814 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2388p0 : Array Rule := #[
  -- (A) The birth center shall provide a program of care to include at least the following:
  ⟨.duty, "The birth center", .yes, .no, "provide a program of care to include at least the following", [], (.fact "provide a program of care to include at least the following"), .review, 36927⟩,
  -- (1) A personal and family history;
  ⟨.statement, "", .yes, .no, "(1) A personal and family history;", [], (.fact "(1) A personal and family history;"), .nonoperative, 36928⟩,
  -- (2) A physical examination and appropriate laboratory tests;
  ⟨.statement, "", .yes, .no, "(2) A physical examination and appropriate laboratory tests;", [], (.fact "(2) A physical examination and appropriate laboratory tests;"), .nonoperative, 36929⟩,
  -- (3) A program of prenatal care that shall include components of self-help, self-care, and fetal assessment;
  ⟨.inclusion, "A program of prenatal care", (.fact "that"), .no, "components of self-help, self-care, and fetal assessment", [], (.fact "components of self-help, self-care, and fetal assessment"), .review, 36930⟩,
  -- (4) A program of prenatal education that shall include the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs;
  ⟨.inclusion, "A program of prenatal education", (.fact "that"), .no, "the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs", [], (.fact "the importance of nutrition, preparation for birth and breast or chest feeding, and information on adverse effects of smoking, alcohol and other drugs"), .review, 36931⟩,
  -- (5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;
  ⟨.statement, "", .yes, .no, "(5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;", [], (.fact "(5) Intrapartum and postpartum services that foster parental control and responsibility for the birth experience and infant parental bonding;"), .nonoperative, 36932⟩,
  -- (6) Labor support for the pregnant person and their family;
  ⟨.statement, "", .yes, .no, "(6) Labor support for the pregnant person and their family;", [], (.fact "(6) Labor support for the pregnant person and their family;"), .nonoperative, 36933⟩,
  -- (7) Immediate postpartum care and newborn assessment;
  ⟨.statement, "", .yes, .no, "(7) Immediate postpartum care and newborn assessment;", [], (.fact "(7) Immediate postpartum care and newborn assessment;"), .nonoperative, 36934⟩,
  -- (8) Required eye prophylaxis; (9) Postpartum laboratory examination;
  ⟨.statement, "", .yes, .no, "(8) Required eye prophylaxis; (9) Postpartum laboratory examination;", [], (.fact "(8) Required eye prophylaxis; (9) Postpartum laboratory examination;"), .nonoperative, 36935⟩,
  -- (10) Newborn metabolic screening and other such tests as may be required;
  ⟨.permission, "Newborn metabolic screening and other such tests as", .yes, .no, "be required", [], (.fact "be required"), .review, 36936⟩,
  -- (11) A postpartum examination, including perinatal mood disorder screening, and family planning;
  ⟨.statement, "", .yes, .no, "(11) A postpartum examination, including perinatal mood disorder screening, and family planning;", [], (.fact "(11) A postpartum examination, including perinatal mood disorder screening, and family planning;"), .nonoperative, 36937⟩,
  -- (12) A plan for routine gynecologic health care;
  ⟨.statement, "", .yes, .no, "(12) A plan for routine gynecologic health care;", [], (.fact "(12) A plan for routine gynecologic health care;"), .nonoperative, 36938⟩,
  -- and (13) A program for prevention of Rh immunization.
  ⟨.statement, "", .yes, .no, "and (13) A program for prevention of Rh immunization.", [], (.fact "and (13) A program for prevention of Rh immunization."), .nonoperative, 36939⟩,
  -- (B) The birth center shall have access to diagnostic services including clinical laboratory, sonography, radiology, and electronic monitoring.
  ⟨.duty, "The birth center", .yes, .no, "have access to diagnostic services including clinical laboratory, sonography, radiology, and electronic monitoring", [], (.fact "have access to diagnostic services including clinical laboratory, sonography, radiology, and electronic monitoring"), .review, 36940⟩,
  -- (C) Birthing persons and infants may be discharged or transferred within 24 hours after birth.
  ⟨.permission, "Birthing persons and infants", .yes, .no, "be discharged or transferred within 24 hours after birth", [⟨"within 24 hours",.le,24,1,"hour"⟩], (.fact "be discharged or transferred within 24 hours after birth"), .review, 36941⟩,
  -- (D) Examinations of birthing persons and newborns shall be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth.
  ⟨.duty, "Examinations of birthing persons and newborns", .yes, .no, "be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth", [⟨"within 72 hours",.le,72,1,"hour"⟩], (.fact "be performed by the birth center professional staff or a physician or certified nurse-midwife of the family's choice within 72 hours of birth"), .review, 36942⟩,
  -- Such examinations shall include required laboratory tests for health screening.
  ⟨.inclusion, "Such examinations", .yes, .no, "required laboratory tests for health screening", [], (.fact "required laboratory tests for health screening"), .draft, 36943⟩,
  -- (E) Each birth center shall develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center.
  ⟨.duty, "Each birth center", .yes, .no, "develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center", [], (.fact "develop and implement written policies and procedures for the prompt and safe transfer of the obstetrical patient and of the newborn for emergency treatment beyond that provided in the birth center"), .review, 36944⟩,
  -- (F) Each birth center shall have a written policy for the transfer and the provision of care with an obstetrician and pediatrician with clinical privileges at the parent hospital for treatment beyond that provided by the birth center.
  ⟨.duty, "Each birth center", .yes, .no, "have a written policy for the transfer and the provision of care with an obstetrician and pediatrician with clinical privileges at the parent hospital for treatment beyond that provided by the birth center", [], (.fact "have a written policy for the transfer and the provision of care with an obstetrician and pediatrician with clinical privileges at the parent hospital for treatment beyond that provided by the birth center"), .review, 36945⟩,
  -- (G) A birth center must conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(l).
  ⟨.duty, "A birth center", .yes, .no, "conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(l)", [], (.fact "conduct newborn infant hearing screening in accordance with the requirements regarding screening at 105 CMR 130.616(D)(2)(l)"), .review, 36946⟩,
  -- If a birth center does not have the equipment or ability to conduct such a screening, the birth center shall refer the newborn infant to a hospital or clinic able to conduct such screening.
  ⟨.duty, "the birth center", (.fact "If a birth center does not have the equipment or ability to conduct such a screening"), .no, "refer the newborn infant to a hospital or clinic able to conduct such screening", [], (.fact "refer the newborn infant to a hospital or clinic able to conduct such screening"), .review, 36947⟩,
  -- Prior to discharge, a birth center that is not able to conduct a hearing screening shall:
  ⟨.duty, "Prior to discharge, a birth center", (.fact "that is not able to conduct a hearing screening"), .no, "Prior to discharge, a birth center that is not able to conduct a hearing screening shall:", [], (.fact "Prior to discharge, a birth center that is not able to conduct a hearing screening shall:"), .review, 36948⟩,
  -- (1) make an appointment for a screening for each newborn infant at a screening site.
  ⟨.statement, "", .yes, .no, "(1) make an appointment for a screening for each newborn infant at a screening site.", [], (.fact "(1) make an appointment for a screening for each newborn infant at a screening site."), .nonoperative, 36949⟩,
  -- (2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site.
  ⟨.statement, "", .yes, .no, "(2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site.", [], (.fact "(2) provide written information in the language understood by the parent or guardian to the parent or guardian about the importance of the screening, coverage of the costs of the screening by third party payers, the time of any screening appointment scheduled, and the location and phone number of the hearing screening site."), .nonoperative, 36950⟩
]
def art2388p1 : Array Rule := #[
  -- (3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardiant of the newborn infant.
  ⟨.statement, "", .yes, .no, "(3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardiant of the newborn infant.", [], (.fact "(3) within two weeks of the birth of a child, confirm the hearing screening has been completed and, if not, contact the parent or guardiant of the newborn infant."), .nonoperative, 36951⟩,
  -- (4) As part of the annual report submitted to the Department pursuant to 105 CMR 130.616(D)(2)(l), the birth center shall submit information regarding the follow-up for hearing screening of newborn infants.
  ⟨.duty, "As part of the annual report submitted to the Department pursuant to 105 CMR 130.616(D)(2)(l), the birth center", .yes, .no, "submit information regarding the follow-up for hearing screening of newborn infants", [], (.fact "submit information regarding the follow-up for hearing screening of newborn infants"), .review, 36952⟩,
  -- (H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center.
  ⟨.statement, "", .yes, .no, "(H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center.", [], (.fact "(H) The administration of medications for pregnancy termination or early pregnancy loss, including but not limited to mifepristone and/or misoprostol, to birth center patients is permissible in the birth center."), .nonoperative, 36953⟩
]
def art2388 : Article := ⟨2388,"105 CMR 130.814",(art2388p0 ++ art2388p1)⟩

-- 105 CMR 130.815 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2389p0 : Array Rule := #[
  -- (A) Surgical procedures shall be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair.
  ⟨.duty, "Surgical procedures", .yes, .no, "be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair", [], (.fact "be limited to those normally accomplished during uncomplicated childbirth, such as episiotomy and repair"), .review, 36954⟩,
  -- (B) The following practices are prohibited in a birth center:
  ⟨.ban, "The following practices", .yes, .no, "in a birth center", [], (.fact "in a birth center"), .review, 36955⟩,
  -- (1) Surgical procedures including, but not limited to, aassisted vaginal delivery, tubal litigation, dilation and curettage or Cesarean section.
  ⟨.statement, "", .yes, .no, "(1) Surgical procedures including, but not limited to, aassisted vaginal delivery, tubal litigation, dilation and curettage or Cesarean section.", [], (.fact "(1) Surgical procedures including, but not limited to, aassisted vaginal delivery, tubal litigation, dilation and curettage or Cesarean section."), .nonoperative, 36956⟩,
  -- (2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances,
  ⟨.statement, "", .yes, .no, "(2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances,", [], (.fact "(2) Inhibition, stimulation or augmentation of the first or second stage of labor with controlled substances,"), .nonoperative, 36957⟩,
  -- (3) The use of general or regional anesthesia.
  ⟨.statement, "", .yes, .no, "(3) The use of general or regional anesthesia.", [], (.fact "(3) The use of general or regional anesthesia."), .nonoperative, 36958⟩,
  -- Local anesthesia as clinically appropriate is allowed.
  ⟨.statement, "", .yes, .no, "Local anesthesia as clinically appropriate is allowed.", [], (.fact "Local anesthesia as clinically appropriate is allowed."), .nonoperative, 36959⟩,
  -- (4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the hospital is licensed for pharmacy services and is staffed in accordance with 105 CMR 130.000.
  ⟨.statement, "", .yes, .no, "(4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the hospital is licensed for pharmacy services and is staffed in accordance with 105 CMR 130.000.", [], (.fact "(4) The dispensing, other than by immediate administration or in accordance with 105 CMR 700.010: Dispensing and Labeling of Sample Medications by Practitioners, or the provision of controlled substances for self-administration outside of the birth center, unless the hospital is licensed for pharmacy services and is staffed in accordance with 105 CMR 130.000."), .nonoperative, 36960⟩
]
def art2389 : Article := ⟨2389,"105 CMR 130.815",art2389p0⟩

-- 105 CMR 130.816 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2390p0 : Array Rule := #[
  -- Each birth center shall make arrangements for the provision of services 24 hours a day.
  ⟨.duty, "Each birth center", .yes, .no, "make arrangements for the provision of services 24 hours a day", [], (.fact "make arrangements for the provision of services 24 hours a day"), .draft, 36961⟩,
  -- These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center.
  ⟨.statement, "", .yes, .no, "These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center.", [], (.fact "These requirements can be met through on call coverage by a certified nurse-midwife or physician on the staff of the birth center."), .nonoperative, 36962⟩,
  -- These arrangements shall be reflected in a written policy that is made available to all the birth center's clients.
  ⟨.duty, "These arrangements", .yes, .no, "be reflected in a written policy that is made available to all the birth center's clients", [], (.fact "be reflected in a written policy that is made available to all the birth center's clients"), .review, 36963⟩
]
def art2390 : Article := ⟨2390,"105 CMR 130.816",art2390p0⟩

-- 105 CMR 130.817 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2391p0 : Array Rule := #[
  -- (A) The birth center shall develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care.
  ⟨.duty, "The birth center", .yes, .no, "develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care", [], (.fact "develop a written policy for the provision of 24-hour consultation, referral and transfer to appropriate hospital facilities for obstetric/newborn care"), .review, 36964⟩,
  -- (B) Each hospital-affiliated birth center shall develop a written policy for the provision of 24- hour consultation with an obstetrician/gynecologist and a pediatrician or neonatologist with clinical privileges at the parent hospital.
  ⟨.duty, "Each hospital-affiliated birth center", .yes, .no, "develop a written policy for the provision of 24- hour consultation with an obstetrician/gynecologist and a pediatrician or neonatologist with clinical privileges at the parent hospital", [], (.fact "develop a written policy for the provision of 24- hour consultation with an obstetrician/gynecologist and a pediatrician or neonatologist with clinical privileges at the parent hospital"), .review, 36965⟩,
  -- If the parent hospital does not provide obstetrics and newborn services, the birth center must meet the requirements set forth in105 CMR 130.817(A).
  ⟨.duty, "the birth center", (.fact "If the parent hospital does not provide obstetrics and newborn services"), .no, "meet the requirements set forth in105 CMR 130.817(A)", [], (.fact "meet the requirements set forth in105 CMR 130.817(A)"), .review, 36966⟩
]
def art2391 : Article := ⟨2391,"105 CMR 130.817",art2391p0⟩

-- 105 CMR 130.818 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2392p0 : Array Rule := #[
  -- (A) Birth centers shall report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L. c. 46.
  ⟨.duty, "Birth centers", .yes, .no, "report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L. c. 46", [], (.fact "report all births to the Department, and to registrars and city or town clerks, in accordance with M.G.L. c. 46"), .review, 36967⟩,
  -- (B) Birth centers shall report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department.
  ⟨.duty, "Birth centers", .yes, .no, "report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department", [], (.fact "report any child with low birth weight, congenital abnormalities, and other high risk infants in accordance with guidelines as may be established by the Department"), .review, 36968⟩
]
def art2392 : Article := ⟨2392,"105 CMR 130.818",art2392p0⟩

-- 105 CMR 130.821 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2393p0 : Array Rule := #[
  -- No hospital shall operate a SEF without filing an application and proposal with and having received written approval from the Department.
  ⟨.ban, "hospital", .yes, .no, "operate a SEF without filing an application and proposal with and having received written approval from the Department", [], (.fact "operate a SEF without filing an application and proposal with and having received written approval from the Department"), .review, 36969⟩
]
def art2393 : Article := ⟨2393,"105 CMR 130.821",art2393p0⟩

-- 105 CMR 130.822 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2394p0 : Array Rule := #[
  -- A hospital proposing to establish an SEF shall file a written application and proposal with the Department at least 90 days prior to the date proposed for the opening the SEF.
  ⟨.duty, "A hospital proposing to establish an SEF", .yes, .no, "file a written application and proposal with the Department at least 90 days prior to the date proposed for the opening the SEF", [⟨"at least 90 days",.ge,90,1,"day"⟩], (.fact "file a written application and proposal with the Department at least 90 days prior to the date proposed for the opening the SEF"), .review, 36970⟩
]
def art2394 : Article := ⟨2394,"105 CMR 130.822",art2394p0⟩

-- 105 CMR 130.823 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2395p0 : Array Rule := #[
  -- No later than the date of the filing of a hospital’s application and proposal pursuant to 105 CMR 130.822, the hospital shall send written notice, via certified mail, to affected parties within the hospital’s service area.
  ⟨.ban, "later than the date of the filing of a hospital’s application and proposal pursuant to 105 CMR 130.822, the hospital", .yes, .no, "send written notice, via certified mail, to affected parties within the hospital’s service area", [], (.fact "send written notice, via certified mail, to affected parties within the hospital’s service area"), .review, 36971⟩,
  -- Affected parties shall include but not be limited to local fire departments, ambulance services, police, regional EMS Councils designated pursuant to 105 CMR 170.000: Emergency Medical Services System, local boards of selectmen or mayors, and local boards of health.
  ⟨.inclusion, "Affected parties", .yes, .no, "but not be limited to local fire departments, ambulance services, police, regional EMS Councils designated pursuant to 105 CMR 170.000: Emergency Medical Services System, local boards of selectmen or mayors, and local boards of health", [], (.fact "but not be limited to local fire departments, ambulance services, police, regional EMS Councils designated pursuant to 105 CMR 170.000: Emergency Medical Services System, local boards of selectmen or mayors, and local boards of health"), .review, 36972⟩,
  -- A copy of the notice shall be included with the application filed pursuant to 105 CMR 130.822.
  ⟨.duty, "A copy of the notice", .yes, .no, "be included with the application filed pursuant to 105 CMR 130.822", [], (.fact "be included with the application filed pursuant to 105 CMR 130.822"), .review, 36973⟩
]
def art2395 : Article := ⟨2395,"105 CMR 130.823",art2395p0⟩

-- 105 CMR 130.824 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2396p0 : Array Rule := #[
  -- The notice required pursuant to 105 CMR 130.823. at a minimum, shall include:
  ⟨.inclusion, "The notice required pursuant to 105 CMR 130.823. at a minimum", .yes, .no, "The notice required pursuant to 105 CMR 130.823. at a minimum, shall include:", [], (.fact "The notice required pursuant to 105 CMR 130.823. at a minimum, shall include:"), .review, 36974⟩,
  -- (A) a statement of the type of care that will be provided at the SEF;
  ⟨.procedure, "a statement of the type of care", (.fact "that"), .no, "be provided at the SEF", [], (.fact "be provided at the SEF"), .review, 36975⟩,
  -- (B) to the extent that there is a proposed modification in services currently provided at the site of the SEF, a description of the services that will no longer be available at the site;
  ⟨.procedure, "to the extent", (.fact "that there is a proposed modification in services currently provided at the site of the SEF, a description of the services that"), .no, "no longer be available at the site", [], (.fact "no longer be available at the site"), .review, 36976⟩,
  -- (C) a description of the level of ambulance transport that will be appropriate at the proposed SEF;
  ⟨.procedure, "a description of the level of ambulance transport", (.fact "that"), .no, "be appropriate at the proposed SEF", [], (.fact "be appropriate at the proposed SEF"), .review, 36977⟩,
  -- and (D) a description of appropriate alternative facilities that offer emergency services and that are available to residents of the hospital’s service area.
  ⟨.statement, "", .yes, .no, "and (D) a description of appropriate alternative facilities that offer emergency services and that are available to residents of the hospital’s service area.", [], (.fact "and (D) a description of appropriate alternative facilities that offer emergency services and that are available to residents of the hospital’s service area."), .nonoperative, 36978⟩
]
def art2396 : Article := ⟨2396,"105 CMR 130.824",art2396p0⟩

-- 105 CMR 130.825 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2397p0 : Array Rule := #[
  -- No earlier than 60 days prior to submitting its application pursuant to 105 CMR 130.822 and not later than 60 days after it submits said application, a hospital proposing to establish an SEF shall hold a public meeting in its service area.
  ⟨.ban, "earlier than 60 days prior to submitting its application pursuant to 105 CMR 130.822 and not later than 60 days after it submits said application, a hospital proposing to establish an SEF", .yes, .no, "hold a public meeting in its service area", [⟨"not later than 60 days",.le,60,1,"day"⟩], (.fact "hold a public meeting in its service area"), .review, 36979⟩,
  -- At the public meeting, the hospital shall describe the services to be provided at the SEF and any proposed modifications in services provided at the site prior to the establishment of the SEF, and shall afford the opportunity for interested parties to present their comments on the hospital’s proposal.
  ⟨.duty, "At the public meeting, the hospital", .yes, .no, "describe the services to be provided at the SEF and any proposed modifications in services provided at the site prior to the establishment of the SEF, and shall afford the opportunity for interested parties to present their comments on the hospital’s proposal", [], (.both (.fact "describe the services to be provided at the SEF and any proposed modifications in services provided at the site prior to the establishment of the SEF,") (.fact "afford the opportunity for interested parties to present their comments on the hospital’s proposal")), .review, 36980⟩
]
def art2397 : Article := ⟨2397,"105 CMR 130.825",art2397p0⟩

-- 105 CMR 130.826 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2398p0 : Array Rule := #[
  -- At least 30 days prior to the date of the meeting required pursuant to 105 CMR 130.825, the hospital proposing to establish a SEF shall publish a notice of the public meeting in the legal notice section of local newspapers serving residents of the hospital’s service area.
  ⟨.duty, "the hospital proposing to establish a SEF", (.fact "At least 30 days prior to the date of the meeting required pursuant to 105 CMR 130.825"), .no, "publish a notice of the public meeting in the legal notice section of local newspapers serving residents of the hospital’s service area", [⟨"At least 30 days",.ge,30,1,"day"⟩], (.fact "publish a notice of the public meeting in the legal notice section of local newspapers serving residents of the hospital’s service area"), .review, 36981⟩,
  -- The notice shall contain as its caption, in 14 point type: “Public Announcement Concerning the Establishment of a Satellite Emergency Facility by (name of hospital)”.
  ⟨.duty, "The notice", .yes, .no, "contain as its caption, in 14 point type: “Public Announcement Concerning the Establishment of a Satellite Emergency Facility by (name of hospital)”", [], (.fact "contain as its caption, in 14 point type: “Public Announcement Concerning the Establishment of a Satellite Emergency Facility by (name of hospital)”"), .draft, 36982⟩,
  -- The notice shall set forth the name and address of the proposed location of the SEF, briefly describe any modifications in existing services, if any, and indicate the date, time and location of the meeting.
  ⟨.duty, "The notice", (.fact "if any, and indicate the date, time and location of the meeting"), .no, "set forth the name and address of the proposed location of the SEF, briefly describe any modifications in existing services", [], (.fact "set forth the name and address of the proposed location of the SEF, briefly describe any modifications in existing services"), .review, 36983⟩,
  -- The hospital shall forward a copy of the notice to the Department.
  ⟨.duty, "The hospital", .yes, .no, "forward a copy of the notice to the Department", [], (.fact "forward a copy of the notice to the Department"), .draft, 36984⟩
]
def art2398 : Article := ⟨2398,"105 CMR 130.826",art2398p0⟩

-- 105 CMR 130.827 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2399p0 : Array Rule := #[
  -- A hospital proposing to establish an SEF shall develop and implement a public education plan that, at a minimum, shall include:
  ⟨.duty, "A hospital proposing to establish an SEF", .yes, .no, "develop and implement a public education plan that, at a minimum, shall include", [], (.fact "develop and implement a public education plan that, at a minimum, shall include"), .review, 36985⟩,
  -- (A) written notification to ambulance services and regional councils, of the services to be provided at the SEF and a description of the type of ambulance transport that is appropriate for the SEF;
  ⟨.statement, "", .yes, .no, "(A) written notification to ambulance services and regional councils, of the services to be provided at the SEF and a description of the type of ambulance transport that is appropriate for the SEF;", [], (.fact "(A) written notification to ambulance services and regional councils, of the services to be provided at the SEF and a description of the type of ambulance transport that is appropriate for the SEF;"), .nonoperative, 36986⟩,
  -- (B) a public information campaign about the services available at the SEF, modifications in preexisting services, and the circumstances under which it is appropriate to call “911”;
  ⟨.statement, "", .yes, .no, "(B) a public information campaign about the services available at the SEF, modifications in preexisting services, and the circumstances under which it is appropriate to call “911”;", [], (.fact "(B) a public information campaign about the services available at the SEF, modifications in preexisting services, and the circumstances under which it is appropriate to call “911”;"), .nonoperative, 36987⟩,
  -- (C) the creation of a community network for the early and ongoing exchange of information regarding emergency services (for example, a hospital may establish a community advisory committee composed of representatives of ambulance services, local police and fire departments, public officials and other community members to assist in the development of an effective education campaign for all cities and towns in the hospital’s service area);
  ⟨.permission, "the creation of a community network for the early and ongoing exchange of information regarding emergency services (for example, a hospital", .yes, .no, "establish a community advisory committee composed of representatives of ambulance services, local police and fire departments, public officials and other community members to assist in the development of an effective education campaign for all cities and towns in the hospital’s service area)", [], (.fact "establish a community advisory committee composed of representatives of ambulance services, local police and fire departments, public officials and other community members to assist in the development of an effective education campaign for all cities and towns in the hospital’s service area)"), .review, 36988⟩,
  -- (D) a list of meetings to be held with public officials and the affected parties listed in 105 CMR 130.823;
  ⟨.statement, "", .yes, .no, "(D) a list of meetings to be held with public officials and the affected parties listed in 105 CMR 130.823;", [], (.fact "(D) a list of meetings to be held with public officials and the affected parties listed in 105 CMR 130.823;"), .nonoperative, 36989⟩,
  -- (E) a clear and understandable description of the services available at the SEF and any changes in services previously provided at the SEF site;
  ⟨.statement, "", .yes, .no, "(E) a clear and understandable description of the services available at the SEF and any changes in services previously provided at the SEF site;", [], (.fact "(E) a clear and understandable description of the services available at the SEF and any changes in services previously provided at the SEF site;"), .nonoperative, 36990⟩,
  -- a plan for the dissemination of the description of services at the hospital, providing copies to the affected parties listed in 105 CMR 130.823 and including it in a public information campaign using local print and electronic media;
  ⟨.statement, "", .yes, .no, "a plan for the dissemination of the description of services at the hospital, providing copies to the affected parties listed in 105 CMR 130.823 and including it in a public information campaign using local print and electronic media;", [], (.fact "a plan for the dissemination of the description of services at the hospital, providing copies to the affected parties listed in 105 CMR 130.823 and including it in a public information campaign using local print and electronic media;"), .nonoperative, 36991⟩,
  -- (F) a list of alternative facilities that provide emergency services to residents of the hospital’s service area;
  ⟨.statement, "", .yes, .no, "(F) a list of alternative facilities that provide emergency services to residents of the hospital’s service area;", [], (.fact "(F) a list of alternative facilities that provide emergency services to residents of the hospital’s service area;"), .nonoperative, 36992⟩,
  -- (G) a plan to provide accurate and appropriate road signage in the hospital’s service area;
  ⟨.statement, "", .yes, .no, "(G) a plan to provide accurate and appropriate road signage in the hospital’s service area;", [], (.fact "(G) a plan to provide accurate and appropriate road signage in the hospital’s service area;"), .nonoperative, 36993⟩,
  -- (H) notice of the date when the SEF will commence operations;
  ⟨.procedure, "notice of the date", (.fact "when the SEF"), .no, "commence operations", [], (.fact "commence operations"), .review, 36994⟩,
  -- and (I) public information and education initiatives that address public safety issues and prevention including, but not limited to, operation of motor vehicles while under the influence of alcohol or drugs, seat belt awareness, helmet use, recognition of the symptoms of heart attack, stroke and pediatric illnesses.
  ⟨.statement, "", .yes, .no, "and (I) public information and education initiatives that address public safety issues and prevention including, but not limited to, operation of motor vehicles while under the influence of alcohol or drugs, seat belt awareness, helmet use, recognition of the symptoms of heart attack, stroke and pediatric illnesses.", [], (.fact "and (I) public information and education initiatives that address public safety issues and prevention including, but not limited to, operation of motor vehicles while under the influence of alcohol or drugs, seat belt awareness, helmet use, recognition of the symptoms of heart attack, stroke and pediatric illnesses."), .nonoperative, 36995⟩
]
def art2399 : Article := ⟨2399,"105 CMR 130.827",art2399p0⟩

-- 105 CMR 130.828 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2400p0 : Array Rule := #[
  -- A SEF shall be staffed at all times with at least one physician.
  ⟨.duty, "A SEF", .yes, .no, "be staffed at all times with at least one physician", [], (.fact "be staffed at all times with at least one physician"), .review, 36996⟩,
  -- All physicians working at the SEF shall be board certified or board eligible in emergency medicine as recognized by the American Board of Emergency Medicine (ABEM) or the American Board of Osteopathic Emergency Medicine (ABOEM).
  ⟨.duty, "All physicians working at the SEF", .yes, .no, "be board certified or board eligible in emergency medicine as recognized by the American Board of Emergency Medicine (ABEM) or the American Board of Osteopathic Emergency Medicine (ABOEM)", [], (.fact "be board certified or board eligible in emergency medicine as recognized by the American Board of Emergency Medicine (ABEM) or the American Board of Osteopathic Emergency Medicine (ABOEM)"), .review, 36997⟩,
  -- All physician staff of a SEF shall also provide traditional clinical emergency services at a full service hospital-based emergency department for at least 25% of their total working hours per year.
  ⟨.duty, "All physician staff of a SEF", .yes, .no, "also provide traditional clinical emergency services at a full service hospital-based emergency department for at least 25% of their total working hours per year", [], (.fact "also provide traditional clinical emergency services at a full service hospital-based emergency department for at least 25% of their total working hours per year"), .draft, 36998⟩
]
def art2400 : Article := ⟨2400,"105 CMR 130.828",art2400p0⟩

-- 105 CMR 130.829 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2401p0 : Array Rule := #[
  -- Nurse Practitioners and Physician Assistants employed at the SEF shall be ACLS, APLS or PALS certified, have a minimum of three years full time experience working in a full service hospital emergency department setting and provide traditional clinical emergency services at a full service hospital based emergency department for at least 25% of their total working hours per year.
  ⟨.duty, "Nurse Practitioners and Physician Assistants employed at the SEF", .yes, .no, "be ACLS, APLS or PALS certified, have a minimum of three years full time experience working in a full service hospital emergency department setting and provide traditional clinical emergency services at a full service hospital based emergency department for at least 25% of their total working hours per year", [], (.fact "be ACLS, APLS or PALS certified, have a minimum of three years full time experience working in a full service hospital emergency department setting and provide traditional clinical emergency services at a full service hospital based emergency department for at least 25% of their total working hours per year"), .review, 36999⟩
]
def art2401 : Article := ⟨2401,"105 CMR 130.829",art2401p0⟩

-- 105 CMR 130.830 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2402p0 : Array Rule := #[
  -- Nurses employed at the SEF must be ACLS (Advanced Cardiac Life Support), APLS (Advanced Pediatric Life Support) or PALS (Pediatric Advanced Life Support) and CEN (Certified Emergency Nurse) certified, have a minimum of three years’ experience working in a full service hospital emergency department and provide traditional clinical emergency services at a full service hospital emergency department for at least 25% of their total working hours per year.
  ⟨.duty, "Nurses employed at the SEF", .yes, .no, "be ACLS (Advanced Cardiac Life Support), APLS (Advanced Pediatric Life Support) or PALS (Pediatric Advanced Life Support) and CEN (Certified Emergency Nurse) certified, have a minimum of three years’ experience working in a full service hospital emergency department and provide traditional clinical emergency services at a full service hospital emergency department for at least 25% of their total working hours per year", [], (.fact "be ACLS (Advanced Cardiac Life Support), APLS (Advanced Pediatric Life Support) or PALS (Pediatric Advanced Life Support) and CEN (Certified Emergency Nurse) certified, have a minimum of three years’ experience working in a full service hospital emergency department and provide traditional clinical emergency services at a full service hospital emergency department for at least 25% of their total working hours per year"), .review, 37000⟩
]
def art2402 : Article := ⟨2402,"105 CMR 130.830",art2402p0⟩

-- 105 CMR 130.831 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2403p0 : Array Rule := #[
  -- All radio communications between the SEF and pre-hospital providers shall be in compliance with applicable statewide emergency communications plans.
  ⟨.duty, "All radio communications between the SEF and pre-hospital providers", .yes, .no, "be in compliance with applicable statewide emergency communications plans", [], (.fact "be in compliance with applicable statewide emergency communications plans"), .review, 37001⟩
]
def art2403 : Article := ⟨2403,"105 CMR 130.831",art2403p0⟩

-- 105 CMR 130.832 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2404p0 : Array Rule := #[
  -- The SEF’s medical director shall oversee and validate the quality assurance processes of the pre-hospital system, which shall include mortality and morbidity case conferences.
  ⟨.duty, "The SEF’s medical director", .yes, .no, "oversee and validate the quality assurance processes of the pre-hospital system, which shall include mortality and morbidity case conferences", [], (.fact "oversee and validate the quality assurance processes of the pre-hospital system, which shall include mortality and morbidity case conferences"), .review, 37002⟩
]
def art2404 : Article := ⟨2404,"105 CMR 130.832",art2404p0⟩

-- 105 CMR 130.833 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2405p0 : Array Rule := #[
  -- SEF specific quality assurance screens shall be developed.
  ⟨.duty, "SEF specific quality assurance screens", .yes, .no, "be developed", [], (.fact "be developed"), .review, 37003⟩,
  -- These screens, at a minimum, shall include reviews of:
  ⟨.inclusion, "These screens, at a minimum", .yes, .no, "reviews of", [], (.fact "reviews of"), .review, 37004⟩,
  -- (1) patients who die in the SEF; (2) if known to the SEF, patients admitted to a hospital within 72 hours of having been seen at the SEF;
  ⟨.statement, "", .yes, .no, "(1) patients who die in the SEF; (2) if known to the SEF, patients admitted to a hospital within 72 hours of having been seen at the SEF;", [], (.fact "(1) patients who die in the SEF; (2) if known to the SEF, patients admitted to a hospital within 72 hours of having been seen at the SEF;"), .nonoperative, 37005⟩,
  -- (3) all patients transferred from the SEF to an inpatient hospital, in which case said reviews shall include the review of the management of the patient, whether transport was by ambulance, and whether transport was done at the appropriate level of care;
  ⟨.inclusion, "all patients transferred from the SEF to an inpatient hospital, in", (.fact "which case said reviews"), .no, "the review of the management of the patient, whether transport was by ambulance, and whether transport was done at the appropriate level of care", [], (.fact "the review of the management of the patient, whether transport was by ambulance, and whether transport was done at the appropriate level of care"), .review, 37006⟩,
  -- (4) walk-in patients who are transferred;
  ⟨.statement, "", .yes, .no, "(4) walk-in patients who are transferred;", [], (.fact "(4) walk-in patients who are transferred;"), .nonoperative, 37007⟩,
  -- and (5) all patients arriving by ambulance.
  ⟨.statement, "", .yes, .no, "and (5) all patients arriving by ambulance.", [], (.fact "and (5) all patients arriving by ambulance."), .nonoperative, 37008⟩,
  -- (B) Any appropriate Continuous Quality Improvement (CQI) processes evaluated at the main campus of the hospital shall also be evaluated at the SEF.
  ⟨.duty, "Any appropriate Continuous Quality Improvement (CQI) processes evaluated at the main campus of the hospital", .yes, .no, "also be evaluated at the SEF", [], (.fact "also be evaluated at the SEF"), .draft, 37009⟩
]
def art2405 : Article := ⟨2405,"105 CMR 130.833",art2405p0⟩

-- 105 CMR 130.834 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2406p0 : Array Rule := #[
  -- Each SEF shall have: (A) on site basic diagnostic radiology available 24 hours per day;
  ⟨.duty, "Each SEF", .yes, .no, "have: (A) on site basic diagnostic radiology available 24 hours per day", [], (.fact "have: (A) on site basic diagnostic radiology available 24 hours per day"), .review, 37010⟩,
  -- (B) the capability of performing on site basic laboratory testing with results available in less than one hour;
  ⟨.statement, "", .yes, .no, "(B) the capability of performing on site basic laboratory testing with results available in less than one hour;", [], (.fact "(B) the capability of performing on site basic laboratory testing with results available in less than one hour;"), .nonoperative, 37011⟩,
  -- (C) laboratory services capable of performing blood gas analysis and routine hematology and chemistry available 24 hours per day;
  ⟨.statement, "", .yes, .no, "(C) laboratory services capable of performing blood gas analysis and routine hematology and chemistry available 24 hours per day;", [], (.fact "(C) laboratory services capable of performing blood gas analysis and routine hematology and chemistry available 24 hours per day;"), .nonoperative, 37012⟩,
  -- (D) radiology services including CT scans and ultrasound with a clinically appropriate turnaround time from the ordering to the reporting of results;
  ⟨.statement, "", .yes, .no, "(D) radiology services including CT scans and ultrasound with a clinically appropriate turnaround time from the ordering to the reporting of results;", [], (.fact "(D) radiology services including CT scans and ultrasound with a clinically appropriate turnaround time from the ordering to the reporting of results;"), .nonoperative, 37013⟩,
  -- if done off-site the SEF must have in place appropriate transport protocols;
  ⟨.duty, "", (.fact "if done off-site the SEF"), .no, "have in place appropriate transport protocols", [], (.fact "have in place appropriate transport protocols"), .review, 37014⟩,
  -- and (E) plain film radiography available on site with technicians available 24 hours per day.
  ⟨.statement, "", .yes, .no, "and (E) plain film radiography available on site with technicians available 24 hours per day.", [], (.fact "and (E) plain film radiography available on site with technicians available 24 hours per day."), .nonoperative, 37015⟩
]
def art2406 : Article := ⟨2406,"105 CMR 130.834",art2406p0⟩

-- 105 CMR 130.835 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2407p0 : Array Rule := #[
  -- Each SEF shall have: (A) monitored and unmonitored beds in sufficient quality to meet projected patient volume;
  ⟨.duty, "Each SEF", .yes, .no, "have: (A) monitored and unmonitored beds in sufficient quality to meet projected patient volume", [], (.fact "have: (A) monitored and unmonitored beds in sufficient quality to meet projected patient volume"), .review, 37016⟩,
  -- (B) the availability, at all times, of pediatric and adult code carts and other standard and specialty equipment described in the hospital’s policies and procedures;
  ⟨.statement, "", .yes, .no, "(B) the availability, at all times, of pediatric and adult code carts and other standard and specialty equipment described in the hospital’s policies and procedures;", [], (.fact "(B) the availability, at all times, of pediatric and adult code carts and other standard and specialty equipment described in the hospital’s policies and procedures;"), .nonoperative, 37017⟩,
  -- (C) surgical or other emergency consultative services available, on site or at an appropriate full service hospital, within 30 minutes of a decision that said services are warranted;
  ⟨.statement, "", .yes, .no, "(C) surgical or other emergency consultative services available, on site or at an appropriate full service hospital, within 30 minutes of a decision that said services are warranted;", [], (.fact "(C) surgical or other emergency consultative services available, on site or at an appropriate full service hospital, within 30 minutes of a decision that said services are warranted;"), .nonoperative, 37018⟩,
  -- (D) written policies that assure that all transfers from the SEF are carried out in accord with all applicable state and federal laws and the Massachusetts Statewide Interfacility Transfer Guidelines;
  ⟨.statement, "", .yes, .no, "(D) written policies that assure that all transfers from the SEF are carried out in accord with all applicable state and federal laws and the Massachusetts Statewide Interfacility Transfer Guidelines;", [], (.fact "(D) written policies that assure that all transfers from the SEF are carried out in accord with all applicable state and federal laws and the Massachusetts Statewide Interfacility Transfer Guidelines;"), .nonoperative, 37019⟩,
  -- and (E) a written list of the medical conditions and problems that are appropriate and inappropriate for ambulance transport to the SEF based on the capability of the SEF and regional point of entry plans.
  ⟨.statement, "", .yes, .no, "and (E) a written list of the medical conditions and problems that are appropriate and inappropriate for ambulance transport to the SEF based on the capability of the SEF and regional point of entry plans.", [], (.fact "and (E) a written list of the medical conditions and problems that are appropriate and inappropriate for ambulance transport to the SEF based on the capability of the SEF and regional point of entry plans."), .nonoperative, 37020⟩
]
def art2407 : Article := ⟨2407,"105 CMR 130.835",art2407p0⟩

-- 105 CMR 130.836 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2408p0 : Array Rule := #[
  -- Each hospital operating an SEF shall submit a report to the Department on a quarterly basis for the first two years of operation.
  ⟨.duty, "Each hospital operating an SEF", .yes, .no, "submit a report to the Department on a quarterly basis for the first two years of operation", [], (.fact "submit a report to the Department on a quarterly basis for the first two years of operation"), .draft, 37021⟩,
  -- The report shall include: (A) total patient volume, including the number of walk in patients and patients transported by either BLS or ALS ambulance;
  ⟨.inclusion, "The report", .yes, .no, "(A) total patient volume, including the number of walk in patients and patients transported by either BLS or ALS ambulance", [], (.fact "(A) total patient volume, including the number of walk in patients and patients transported by either BLS or ALS ambulance"), .review, 37022⟩,
  -- (B) the number of patients transferred to other facilities categorized by method of transport to the SEF;
  ⟨.statement, "", .yes, .no, "(B) the number of patients transferred to other facilities categorized by method of transport to the SEF;", [], (.fact "(B) the number of patients transferred to other facilities categorized by method of transport to the SEF;"), .nonoperative, 37023⟩,
  -- (C) if known, the number of patients admitted to a hospital within 72 hours of having been seen at the SEF;
  ⟨.statement, "", .yes, .no, "(C) if known, the number of patients admitted to a hospital within 72 hours of having been seen at the SEF;", [], (.fact "(C) if known, the number of patients admitted to a hospital within 72 hours of having been seen at the SEF;"), .nonoperative, 37024⟩,
  -- (D) deaths occurring at the SEF; and
  ⟨.statement, "", .yes, .no, "(D) deaths occurring at the SEF; and", [], (.fact "(D) deaths occurring at the SEF; and"), .nonoperative, 37025⟩,
  -- (E) detailed description of community education and training activities.
  ⟨.statement, "", .yes, .no, "(E) detailed description of community education and training activities.", [], (.fact "(E) detailed description of community education and training activities."), .nonoperative, 37026⟩
]
def art2408 : Article := ⟨2408,"105 CMR 130.836",art2408p0⟩

-- 105 CMR 130.840 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2409p0 : Array Rule := #[
  -- The following definition applies to 105 CMR 130.840 through 130.841.
  ⟨.scope, "The following definition", .yes, .no, "105 CMR 130.840 through 130.841", [], (.fact "105 CMR 130.840 through 130.841"), .review, 37027⟩,
  -- Diversion Status System. A web-based application established by the Department to allow hospitals, CMED centers and ambulance services access to real-time information regarding the diversion status of all hospitals in Massachusetts licensed to provide emergency services or operate a satellite emergency facility.
  ⟨.definition, "Diversion Status System", .yes, .no, "A web-based application established by the Department to allow hospitals, CMED centers and ambulance services access to real-time information regarding the diversion status of all hospitals in Massachusetts licensed to provide emergency services or operate a satellite emergency facility", [], (.fact "A web-based application established by the Department to allow hospitals, CMED centers and ambulance services access to real-time information regarding the diversion status of all hospitals in Massachusetts licensed to provide emergency services or operate a satellite emergency facility"), .review, 37028⟩
]
def art2409 : Article := ⟨2409,"105 CMR 130.840",art2409p0⟩

-- 105 CMR 130.841 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2410p0 : Array Rule := #[
  -- (A) A hospital that is licensed to provide emergency services, including satellite emergency facilities, shall participate in the Department’s web-based diversion status system.
  ⟨.duty, "A hospital", (.fact "that is licensed to provide emergency services, including satellite emergency facilities"), .no, "participate in the Department’s web-based diversion status system", [], (.fact "participate in the Department’s web-based diversion status system"), .review, 37029⟩,
  -- (B) The hospital or its designee shall keep current the web-based diversion status system with regard to:
  ⟨.duty, "The hospital or its designee", .yes, .no, "keep current the web-based diversion status system with regard to", [], (.fact "keep current the web-based diversion status system with regard to"), .review, 37030⟩,
  -- (1) the status of the emergency department and any satellite emergency facility, including but not limited to, whether the emergency department or satellite emergency facility is open to all ambulances, on diversion status, or closed;
  ⟨.statement, "", .yes, .no, "(1) the status of the emergency department and any satellite emergency facility, including but not limited to, whether the emergency department or satellite emergency facility is open to all ambulances, on diversion status, or closed;", [], (.fact "(1) the status of the emergency department and any satellite emergency facility, including but not limited to, whether the emergency department or satellite emergency facility is open to all ambulances, on diversion status, or closed;"), .nonoperative, 37031⟩,
  -- and (2) any other directly related data recommended by the diversion status advisory committee.
  ⟨.statement, "", .yes, .no, "and (2) any other directly related data recommended by the diversion status advisory committee.", [], (.fact "and (2) any other directly related data recommended by the diversion status advisory committee."), .nonoperative, 37032⟩,
  -- (C) If the hospital designates a third party to maintain current diversion status, the hospital shall establish a written agreement outlining the responsibilities of each organization.
  ⟨.duty, "the hospital", (.fact "If the hospital designates a third party to maintain current diversion status"), .no, "establish a written agreement outlining the responsibilities of each organization", [], (.fact "establish a written agreement outlining the responsibilities of each organization"), .draft, 37033⟩
]
def art2410 : Article := ⟨2410,"105 CMR 130.841",art2410p0⟩

-- 105 CMR 130.850 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2411p0 : Array Rule := #[
  -- Hospitals must provide one of two levels of trauma services as described in 105 CMR 130.851 and 130.852 in order to be licensed to provide emergency services.
  ⟨.duty, "Hospitals", .yes, .no, "provide one of two levels of trauma services as described in 105 CMR 130.851 and 130.852 in order to be licensed to provide emergency services", [], (.fact "provide one of two levels of trauma services as described in 105 CMR 130.851 and 130.852 in order to be licensed to provide emergency services"), .review, 37034⟩
]
def art2411 : Article := ⟨2411,"105 CMR 130.850",art2411p0⟩

-- 105 CMR 130.851 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2412p0 : Array Rule := #[
  -- A hospital may provide a trauma service as a designated trauma center if:
  ⟨.permission, "A hospital", (.fact "if"), .no, "provide a trauma service as a designated trauma center", [], (.fact "provide a trauma service as a designated trauma center"), .review, 37035⟩,
  -- (A) The hospital has been verified by the American College of Surgeons (ACS) as a level 1, 2 or 3 adult trauma center or a level 1 or 2 pediatric trauma center.
  ⟨.statement, "", .yes, .no, "(A) The hospital has been verified by the American College of Surgeons (ACS) as a level 1, 2 or 3 adult trauma center or a level 1 or 2 pediatric trauma center.", [], (.fact "(A) The hospital has been verified by the American College of Surgeons (ACS) as a level 1, 2 or 3 adult trauma center or a level 1 or 2 pediatric trauma center."), .nonoperative, 37036⟩,
  -- (B) The hospital enters into transfer agreements and provides consultation to lower level trauma centers and/or hospitals that are not Designated Trauma Centers;
  ⟨.statement, "", .yes, .no, "(B) The hospital enters into transfer agreements and provides consultation to lower level trauma centers and/or hospitals that are not Designated Trauma Centers;", [], (.fact "(B) The hospital enters into transfer agreements and provides consultation to lower level trauma centers and/or hospitals that are not Designated Trauma Centers;"), .nonoperative, 37037⟩,
  -- (C) The hospital provides to the Center for Health Information Analysis (CHIA) the designated trauma center data set specified in Department guidelines;
  ⟨.statement, "", .yes, .no, "(C) The hospital provides to the Center for Health Information Analysis (CHIA) the designated trauma center data set specified in Department guidelines;", [], (.fact "(C) The hospital provides to the Center for Health Information Analysis (CHIA) the designated trauma center data set specified in Department guidelines;"), .nonoperative, 37038⟩,
  -- and (D) The hospital meets such other standards as the Department may require.
  ⟨.permission, "and (D) The hospital meets such other standards as the Department", .yes, .no, "require", [], (.fact "require"), .review, 37039⟩
]
def art2412 : Article := ⟨2412,"105 CMR 130.851",art2412p0⟩

-- 105 CMR 130.852 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2413p0 : Array Rule := #[
  -- A hospital that is not a Designated Trauma Center may be licensed to provide Emergency Services only if:
  ⟨.permission, "A hospital", (.both (.fact "only if") (.fact "that is not a Designated Trauma Center")), .no, "be licensed to provide Emergency Services", [], (.fact "be licensed to provide Emergency Services"), .review, 37040⟩,
  -- (A) The hospital provides to CHIA the trauma service hospital data set to be specified in 105 CMR 130.851(D);
  ⟨.statement, "", .yes, .no, "(A) The hospital provides to CHIA the trauma service hospital data set to be specified in 105 CMR 130.851(D);", [], (.fact "(A) The hospital provides to CHIA the trauma service hospital data set to be specified in 105 CMR 130.851(D);"), .nonoperative, 37041⟩,
  -- and (B) The hospital enters into formal written agreements with one or more Designated Trauma Centers that address the transfer of patients to those centers.
  ⟨.statement, "", .yes, .no, "and (B) The hospital enters into formal written agreements with one or more Designated Trauma Centers that address the transfer of patients to those centers.", [], (.fact "and (B) The hospital enters into formal written agreements with one or more Designated Trauma Centers that address the transfer of patients to those centers."), .nonoperative, 37042⟩
]
def art2413 : Article := ⟨2413,"105 CMR 130.852",art2413p0⟩

-- 105 CMR 130.853 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2414p0 : Array Rule := #[
  -- No hospital may use the terms "trauma facility", "trauma center", or similar terminology in its signs or advertisements or in materials and information it provides to the public unless it provides a trauma service as a Designated Trauma Center.
  ⟨.ban, "hospital", .yes, (.fact "unless it provides a trauma service as a Designated Trauma Center"), "use the terms \"trauma facility\", \"trauma center\", or similar terminology in its signs or advertisements or in materials and information it provides to the public", [], (.fact "use the terms \"trauma facility\", \"trauma center\", or similar terminology in its signs or advertisements or in materials and information it provides to the public"), .review, 37043⟩
]
def art2414 : Article := ⟨2414,"105 CMR 130.853",art2414p0⟩

-- 105 CMR 130.854 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2415p0 : Array Rule := #[
  -- Any Designated Trauma Center that plans to change its ACS verification status or take action that will result in a loss of designation as a Trauma Center shall notify its Regional EMS Council as defined in 105 CMR 170.020: Definitions, and the Department 90 calendar days prior to the proposed effective date of such change.
  ⟨.duty, "Any Designated Trauma Center", (.fact "that plans to change its ACS verification status or take action that will result in a loss of designation as a Trauma Center"), .no, "notify its Regional EMS Council as defined in 105 CMR 170.020: Definitions, and the Department 90 calendar days prior to the proposed effective date of such change", [], (.fact "notify its Regional EMS Council as defined in 105 CMR 170.020: Definitions, and the Department 90 calendar days prior to the proposed effective date of such change"), .review, 37044⟩
]
def art2415 : Article := ⟨2415,"105 CMR 130.854",art2415p0⟩

-- 105 CMR 130.860 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2416p0 : Array Rule := #[
  -- For the purposes of 105 CMR 130.861 the following terms have the following meanings: Operating Room Circulator.
  ⟨.statement, "", .yes, .no, "For the purposes of 105 CMR 130.861 the following terms have the following meanings: Operating Room Circulator.", [], (.fact "For the purposes of 105 CMR 130.861 the following terms have the following meanings: Operating Room Circulator."), .nonoperative, 37045⟩,
  -- A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient.
  ⟨.statement, "", .yes, .no, "A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient.", [], (.fact "A licensed registered nurse who is educated, trained and experienced in perioperative nursing, who is immediately available to physically intervene in providing care to a surgical patient."), .nonoperative, 37046⟩,
  -- Surgical Technologist. Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery.
  ⟨.definition, "Surgical Technologist", .yes, .no, "Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery", [], (.fact "Any person who provides surgical technology services who is not licensed or registered under M.G.L. c. 112, §§ 2, 16, 74 or 74A, or who is not an intern, resident, fellow or medical officer who conducts or assists with the performance of surgery"), .review, 37047⟩,
  -- Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:
  ⟨.statement, "", .yes, .no, "Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:", [], (.fact "Surgical Technology. Surgical patient care including, but not limited to, one or more of the following:"), .nonoperative, 37048⟩,
  -- (1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care by preparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring that surgical equipment is functioning properly and safely;
  ⟨.statement, "", .yes, .no, "(1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care by preparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring that surgical equipment is functioning properly and safely;", [], (.fact "(1) collaboration with an operating room circulator prior to a surgical procedure to carry out the plan of care by preparing the operating room, gathering and preparing sterile supplies, instruments and equipment, preparing and maintaining the sterile field using sterile and aseptic technique and ensuring that surgical equipment is functioning properly and safely;"), .nonoperative, 37049⟩,
  -- (2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;
  ⟨.statement, "", .yes, .no, "(2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;", [], (.fact "(2) intraoperative anticipation and response to the needs of a surgeon and other team members by monitoring the sterile field and providing the required instruments or supplies;"), .nonoperative, 37050⟩,
  -- (3) performance of tasks at the sterile field, as directed in an operating room setting, including:
  ⟨.statement, "", .yes, .no, "(3) performance of tasks at the sterile field, as directed in an operating room setting, including:", [], (.fact "(3) performance of tasks at the sterile field, as directed in an operating room setting, including:"), .nonoperative, 37051⟩,
  -- (a) passing supplies, equipment or instruments;
  ⟨.statement, "", .yes, .no, "(a) passing supplies, equipment or instruments;", [], (.fact "(a) passing supplies, equipment or instruments;"), .nonoperative, 37052⟩,
  -- (b) sponging or suctioning an operative site;
  ⟨.statement, "", .yes, .no, "(b) sponging or suctioning an operative site;", [], (.fact "(b) sponging or suctioning an operative site;"), .nonoperative, 37053⟩,
  -- (c) preparing and cutting suture material;
  ⟨.statement, "", .yes, .no, "(c) preparing and cutting suture material;", [], (.fact "(c) preparing and cutting suture material;"), .nonoperative, 37054⟩,
  -- (d) transferring and irrigating with fluids;
  ⟨.statement, "", .yes, .no, "(d) transferring and irrigating with fluids;", [], (.fact "(d) transferring and irrigating with fluids;"), .nonoperative, 37055⟩,
  -- (e) transferring, but not administering, drugs within the sterile field;
  ⟨.statement, "", .yes, .no, "(e) transferring, but not administering, drugs within the sterile field;", [], (.fact "(e) transferring, but not administering, drugs within the sterile field;"), .nonoperative, 37056⟩,
  -- (f) handling specimens; (g) holding retractors;
  ⟨.statement, "", .yes, .no, "(f) handling specimens; (g) holding retractors;", [], (.fact "(f) handling specimens; (g) holding retractors;"), .nonoperative, 37057⟩,
  -- and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator.
  ⟨.statement, "", .yes, .no, "and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator.", [], (.fact "and (h) assisting in counting sponges, needles, supplies and instruments with an operating room circulator."), .nonoperative, 37058⟩
]
def art2416 : Article := ⟨2416,"105 CMR 130.860",art2416p0⟩

-- 105 CMR 130.861 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2417p0 : Array Rule := #[
  -- (A) Each hospital that provides surgical services in operating rooms shall adopt policies and procedures that address the following requirements set forth in M.G.L. c. 111, § 229.
  ⟨.duty, "Each hospital", (.fact "that provides surgical services in operating rooms"), .no, "adopt policies and procedures that address the following requirements set forth in M.G.L. c. 111, § 229", [], (.fact "adopt policies and procedures that address the following requirements set forth in M.G.L. c. 111, § 229"), .review, 37059⟩,
  -- (1) The hospital may not employ or otherwise retain the services of any person to perform surgical technology tasks or functions unless such person:
  ⟨.ban, "The hospital", .yes, (.fact "unless such person"), "employ or otherwise retain the services of any person to perform surgical technology tasks or functions", [], (.fact "employ or otherwise retain the services of any person to perform surgical technology tasks or functions"), .review, 37060⟩,
  -- (a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;
  ⟨.statement, "", .yes, .no, "(a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;", [], (.fact "(a) has successfully completed an accredited educational program for surgical technologists and holds and maintains a certified surgical technologist credential administered by a nationally recognized surgical technologist certifying body accredited by the National Commission for Certifying Agencies and recognized by the American College of Surgeons and the Association of Surgical Technologists;"), .nonoperative, 37061⟩,
  -- (b) has successfully completed an accredited school of surgical technology but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 130.861(A)(1)(a);
  ⟨.statement, "", .yes, .no, "(b) has successfully completed an accredited school of surgical technology but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 130.861(A)(1)(a);", [], (.fact "(b) has successfully completed an accredited school of surgical technology but has not, as of the date of hire, obtained the certified surgical technologist certification required in 105 CMR 130.861(A)(1)(a);"), .nonoperative, 37062⟩,
  -- provided, however, that such certification shall be obtained within 12 months of the graduation date;
  ⟨.duty, "", (.fact "provided, however, that such certification"), .no, "be obtained within 12 months of the graduation date", [⟨"within 12 months",.le,12,1,"month"⟩], (.fact "be obtained within 12 months of the graduation date"), .review, 37063⟩,
  -- (c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;
  ⟨.statement, "", .yes, .no, "(c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;", [], (.fact "(c) was employed as a surgical technologist in a surgical facility on or before July 1, 2013;"), .nonoperative, 37064⟩,
  -- (d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service which has been deemed appropriate by the commissioner;
  ⟨.statement, "", .yes, .no, "(d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service which has been deemed appropriate by the commissioner;", [], (.fact "(d) has successfully completed a training program for surgical technology in the Army, Navy, Air Force, Marine Corps or Coast Guard of the United States or in the United States Public Health Service which has been deemed appropriate by the commissioner;"), .nonoperative, 37065⟩,
  -- or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service.
  ⟨.statement, "", .yes, .no, "or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service.", [], (.fact "or (e) is performing surgical technology tasks or functions in the service of the federal government, but only to the extent the person is performing duties related to that service."), .nonoperative, 37066⟩,
  -- (2) A person employed or otherwise retained to practice surgical technology in a hospital may assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator if:
  ⟨.permission, "A person employed or otherwise retained to practice surgical technology in a hospital", (.fact "if"), .no, "assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator", [], (.fact "assist in the performance of operating room circulator duties under the direct clinical supervision, limited to clinical guidance, of the operating room circulator"), .review, 37067⟩,
  -- (a) the operating room circulator is present in the operating room for the duration of the procedure;
  ⟨.statement, "", .yes, .no, "(a) the operating room circulator is present in the operating room for the duration of the procedure;", [], (.fact "(a) the operating room circulator is present in the operating room for the duration of the procedure;"), .nonoperative, 37068⟩,
  -- (b) any such assistance has been assigned to such person by the operating room circulator;
  ⟨.statement, "", .yes, .no, "(b) any such assistance has been assigned to such person by the operating room circulator;", [], (.fact "(b) any such assistance has been assigned to such person by the operating room circulator;"), .nonoperative, 37069⟩,
  -- and (c) such assistance is consistent with the education, training and experience of the person providing such assistance.
  ⟨.statement, "", .yes, .no, "and (c) such assistance is consistent with the education, training and experience of the person providing such assistance.", [], (.fact "and (c) such assistance is consistent with the education, training and experience of the person providing such assistance."), .nonoperative, 37070⟩,
  -- (B) A hospital may employ a surgical technologist who does not meet the requirements of 105 CMR 130.861(A)(1) if the hospital receives a waiver from the department signifying that the hospital has:
  ⟨.permission, "A hospital", (.fact "if the hospital receives a waiver from the department signifying that the hospital has"), .no, "employ a surgical technologist who does not meet the requirements of 105 CMR 130.861(A)(1)", [], (.fact "employ a surgical technologist who does not meet the requirements of 105 CMR 130.861(A)(1)"), .review, 37071⟩,
  -- (1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 130.861(A)(1);
  ⟨.statement, "", .yes, .no, "(1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 130.861(A)(1);", [], (.fact "(1) made a diligent and thorough effort to employ qualified surgical technologists who meet the requirements of 105 CMR 130.861(A)(1);"), .nonoperative, 37072⟩,
  -- and (2) is unable to employ enough qualified surgical technologists for its needs.
  ⟨.statement, "", .yes, .no, "and (2) is unable to employ enough qualified surgical technologists for its needs.", [], (.fact "and (2) is unable to employ enough qualified surgical technologists for its needs."), .nonoperative, 37073⟩,
  -- (C) Nothing in 105 CMR 130.861 shall prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions if such person is acting within the scope of such person’s license.
  ⟨.duty, "Nothing in 105 CMR 130.861", (.fact "if such person is acting within the scope of such person’s license"), .no, "prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions", [], (.fact "prohibit a licensed registered nurse, licensed or registered health care provider or other health care practitioner from performing surgical technology tasks or functions"), .review, 37074⟩
]
def art2417 : Article := ⟨2417,"105 CMR 130.861",art2417p0⟩

-- 105 CMR 130.900 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2418p0 : Array Rule := #[
  -- 105 CMR 130.900 through 130.980 sets forth standards for the operation of hospital-based adult cardiac catheterization and electrophysiology laboratories.
  ⟨.purpose, "105 CMR 130.900 through 130.980", .yes, .no, "standards for the operation of hospital-based adult cardiac catheterization and electrophysiology laboratories", [], (.fact "standards for the operation of hospital-based adult cardiac catheterization and electrophysiology laboratories"), .review, 37075⟩,
  -- Cardiac catheterization procedures shall not be performed in a satellite facility or a freestanding clinic.
  ⟨.ban, "Cardiac catheterization procedures", .yes, .no, "be performed in a satellite facility or a freestanding clinic", [], (.fact "be performed in a satellite facility or a freestanding clinic"), .review, 37076⟩,
  -- Any hospital wishing to provide cardiac catheterization services shall be licensed by the Department.
  ⟨.duty, "Any hospital wishing to provide cardiac catheterization services", .yes, .no, "be licensed by the Department", [], (.fact "be licensed by the Department"), .review, 37077⟩
]
def art2418 : Article := ⟨2418,"105 CMR 130.900",art2418p0⟩

-- 105 CMR 130.915 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2419p0 : Array Rule := #[
  -- (A) Each hospital seeking approval to provide adult cardiac catheterization services, pediatric cardiac catheterization services, or electrophysiology services shall submit an application for review by the Department which demonstrates hospital adherence to the standards and requirements in 105 CMR 130.900 through 130.980, as applicable, and all corresponding Department guidelines.
  ⟨.duty, "Each hospital seeking approval to provide adult cardiac catheterization services, pediatric cardiac catheterization services, or electrophysiology services", .yes, .no, "submit an application for review by the Department which demonstrates hospital adherence to the standards and requirements in 105 CMR 130.900 through 130.980, as applicable, and all corresponding Department guidelines", [], (.fact "submit an application for review by the Department which demonstrates hospital adherence to the standards and requirements in 105 CMR 130.900 through 130.980, as applicable, and all corresponding Department guidelines"), .review, 37078⟩,
  -- (B) All applicants for approval of pediatric catheterization services shall at a minimum have a licensed Level III pediatric service.
  ⟨.duty, "All applicants for approval of pediatric catheterization services", .yes, .no, "at a minimum have a licensed Level III pediatric service", [], (.fact "at a minimum have a licensed Level III pediatric service"), .draft, 37079⟩
]
def art2419 : Article := ⟨2419,"105 CMR 130.915",art2419p0⟩

-- 105 CMR 130.930 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2420p0 : Array Rule := #[
  -- The Department may establish an Invasive Cardiac Services Advisory Committee to advise the Department on issues related to invasive diagnostic and interventional cardiac services licensed by the Department.
  ⟨.permission, "The Department", .yes, .no, "establish an Invasive Cardiac Services Advisory Committee to advise the Department on issues related to invasive diagnostic and interventional cardiac services licensed by the Department", [], (.fact "establish an Invasive Cardiac Services Advisory Committee to advise the Department on issues related to invasive diagnostic and interventional cardiac services licensed by the Department"), .review, 37080⟩,
  -- The Committee’s membership shall be multidisciplinary and shall include but not be limited to physicians and nurses who are clinical experts in the field of cardiac catheterization, cardiac surgery and electrophysiology studies, hospital administrators and consumers.
  ⟨.duty, "The Committee’s membership", .yes, .no, "be multidisciplinary and shall include but not be limited to physicians and nurses who are clinical experts in the field of cardiac catheterization, cardiac surgery and electrophysiology studies, hospital administrators and consumers", [], (.both (.fact "be multidisciplinary") (.fact "include but not be limited to physicians and nurses who are clinical experts in the field of cardiac catheterization, cardiac surgery and electrophysiology studies, hospital administrators and consumers")), .review, 37081⟩,
  -- The committee shall be representative of the geographical areas of the Commonwealth and of community and tertiary hospitals.
  ⟨.duty, "The committee", .yes, .no, "be representative of the geographical areas of the Commonwealth and of community and tertiary hospitals", [], (.fact "be representative of the geographical areas of the Commonwealth and of community and tertiary hospitals"), .review, 37082⟩
]
def art2420 : Article := ⟨2420,"105 CMR 130.930",art2420p0⟩

-- 105 CMR 130.935 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2421p0 : Array Rule := #[
  -- (A) Each approved cardiac catheterization service shall maintain a minimum annual caseload volume in accordance with Department guidelines, based on guidelines and standards issued by American College of Cardiology, American Heart Association and Society for Cardiac Angiography and Interventions.
  ⟨.duty, "Each approved cardiac catheterization service", .yes, .no, "maintain a minimum annual caseload volume in accordance with Department guidelines, based on guidelines and standards issued by American College of Cardiology, American Heart Association and Society for Cardiac Angiography and Interventions", [], (.fact "maintain a minimum annual caseload volume in accordance with Department guidelines, based on guidelines and standards issued by American College of Cardiology, American Heart Association and Society for Cardiac Angiography and Interventions"), .review, 37083⟩,
  -- (1) Any cardiac catheterization service providing fewer than the specified number of procedures per year shall, within 30 days of the end of the Department’s fiscal year reporting period, submit to the Department a copy of the previous year’s Quality Assessment and Performance Improvement (QAPI) quarterly reports required under 105 CMR 130.965(E).
  ⟨.duty, "Any cardiac catheterization service providing fewer than the specified number of procedures per year", .yes, .no, "within 30 days of the end of the Department’s fiscal year reporting period, submit to the Department a copy of the previous year’s Quality Assessment and Performance Improvement (QAPI) quarterly reports required under 105 CMR 130.965(E)", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "within 30 days of the end of the Department’s fiscal year reporting period, submit to the Department a copy of the previous year’s Quality Assessment and Performance Improvement (QAPI) quarterly reports required under 105 CMR 130.965(E)"), .review, 37084⟩,
  -- (2) In addition to the requirements of 105 CMR 130.935(A)(1), any cardiac catheterization service providing fewer than the specified number of procedures per year shall, within 30 days of the end of the Department’s fiscal year reporting period, request a review of the catheterization service by an appropriately qualified professional peer review organization or individual(s) approved by the Department.
  ⟨.duty, "In addition to the requirements of 105 CMR 130.935(A)(1), any cardiac catheterization service providing fewer than the specified number of procedures per year", .yes, .no, "within 30 days of the end of the Department’s fiscal year reporting period, request a review of the catheterization service by an appropriately qualified professional peer review organization or individual(s) approved by the Department", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "within 30 days of the end of the Department’s fiscal year reporting period, request a review of the catheterization service by an appropriately qualified professional peer review organization or individual(s) approved by the Department"), .review, 37085⟩,
  -- Any physician conducting the peer review shall certify that he or she does not have any conflict of interest regarding the hospital and physicians to be reviewed.
  ⟨.duty, "Any physician conducting the peer review", .yes, .no, "certify that he or she does not have any conflict of interest regarding the hospital and physicians to be reviewed", [], (.fact "certify that he or she does not have any conflict of interest regarding the hospital and physicians to be reviewed"), .review, 37086⟩,
  -- The results of the review shall be submitted to the Department within ten days of receipt.
  ⟨.duty, "The results of the review", .yes, .no, "be submitted to the Department within ten days of receipt", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "be submitted to the Department") (.quantity "elapsed | within ten days of receipt" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 37087⟩,
  -- (3) Based on a review of the QAPI reports and, if applicable, the results of the assessment of the quality of the cardiac catheterization service by an appropriately qualified peer review organization or individual(s) approved by the Department, the Department shall determine whether a facility will continue to be approved to provide the service and, if applicable, subject to any conditions determined to be appropriate.
  ⟨.duty, "Based on a review of the QAPI reports and, the results of the assessment of the quality of the cardiac catheterization service by an appropriately qualified peer review organization or individual(s) approved by the Department, the Department", (.both (.fact "if applicable") (.fact "if applicable, subject to any conditions determined to be appropriate")), .no, "determine whether a facility will continue to be approved to provide the service and", [], (.fact "determine whether a facility will continue to be approved to provide the service and"), .review, 37088⟩,
  -- (4) New services shall reach the minimum specified number of procedures within 24 months of approval of the service.
  ⟨.duty, "New services", .yes, .no, "reach the minimum specified number of procedures within 24 months of approval of the service", [⟨"within 24 months",.le,24,1,"month"⟩], (.both (.fact "reach the minimum specified number of procedures") (.quantity "elapsed | within 24 months of approval of the service" ⟨"within 24 months",.le,24,1,"month"⟩)), .review, 37089⟩,
  -- (B) If a hospital is required to submit its quarterly reports of the QAPI under 105 CMR 130.935, the hospital shall subsequently continue to submit the quarterly reports of the QAPI to the Department for review each quarter until the hospital receives a notice from the Department to discontinue submission of the reports.
  ⟨.duty, "", (.fact "If a hospital"), .no, "submit its quarterly reports of the QAPI under 105 CMR 130.935, the hospital shall subsequently continue to submit the quarterly reports of the QAPI to the Department for review each quarter until the hospital receives a notice from the Department to discontinue submission of the reports", [], (.fact "submit its quarterly reports of the QAPI under 105 CMR 130.935, the hospital shall subsequently continue to submit the quarterly reports of the QAPI to the Department for review each quarter until the hospital receives a notice from the Department to discontinue submission of the reports"), .review, 37090⟩
]
def art2421 : Article := ⟨2421,"105 CMR 130.935",art2421p0⟩

-- 105 CMR 130.940 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2422p0 : Array Rule := #[
  -- (A) The hospital shall designate a licensed physician director who shall have responsibility for the cardiac catheterization service.
  ⟨.duty, "The hospital", .yes, .no, "designate a licensed physician director who shall have responsibility for the cardiac catheterization service", [], (.fact "designate a licensed physician director who shall have responsibility for the cardiac catheterization service"), .review, 37091⟩,
  -- (1) The physician director of a cardiac catheterization service that performs diagnostic procedures shall be board-certified in cardiovascular disease.
  ⟨.duty, "The physician director of a cardiac catheterization service", (.fact "that performs diagnostic procedures"), .no, "be board-certified in cardiovascular disease", [], (.fact "be board-certified in cardiovascular disease"), .review, 37092⟩,
  -- The physician director shall have training and experience in cardiac catheterization.
  ⟨.duty, "The physician director", .yes, .no, "have training and experience in cardiac catheterization", [], (.fact "have training and experience in cardiac catheterization"), .review, 37093⟩,
  -- (2) The physician director of a cardiac catheterization service that performs interventional procedures shall be board certified in interventional cardiology.
  ⟨.duty, "The physician director of a cardiac catheterization service", (.fact "that performs interventional procedures"), .no, "be board certified in interventional cardiology", [], (.fact "be board certified in interventional cardiology"), .review, 37094⟩,
  -- (3) A hospital that performs diagnostic and interventional electrophysiology procedures (excluding those cardiac catheterization services that only implant pacemakers and perform no other electrophysiology procedures), shall designate a licensed physician director of electrophysiology services who is board-certified in clinical cardiac electrophysiology
  ⟨.duty, "A hospital", (.fact "that performs diagnostic and interventional electrophysiology procedures (excluding those cardiac catheterization services that only implant pacemakers and perform no other electrophysiology procedures)"), .no, "designate a licensed physician director of electrophysiology services who is board-certified in clinical cardiac electrophysiology", [], (.fact "designate a licensed physician director of electrophysiology services who is board-certified in clinical cardiac electrophysiology"), .review, 37095⟩,
  -- (CCEP). (B) The cardiac catheterization service and electrophysiology service, if applicable, physician director(s) shall be responsible for the operational management of the environment and equipment, and the development and implementation of policies and procedures that include, at a minimum:
  ⟨.duty, "(B) The cardiac catheterization service and electrophysiology service, physician director(s)", (.fact "if applicable"), .no, "be responsible for the operational management of the environment and equipment, and the development and implementation of policies and procedures that include, at a minimum", [], (.fact "be responsible for the operational management of the environment and equipment, and the development and implementation of policies and procedures that include, at a minimum"), .review, 37096⟩,
  -- (1) Patient selection and exclusion criteria based on nationally accepted published guidelines of the American College of Cardiology/American Heart Association and the Heart Rhythm Society.
  ⟨.statement, "", .yes, .no, "(1) Patient selection and exclusion criteria based on nationally accepted published guidelines of the American College of Cardiology/American Heart Association and the Heart Rhythm Society.", [], (.fact "(1) Patient selection and exclusion criteria based on nationally accepted published guidelines of the American College of Cardiology/American Heart Association and the Heart Rhythm Society."), .nonoperative, 37097⟩,
  -- (2) Establishment and implementation of a quality assessment and performance improvement program.
  ⟨.statement, "", .yes, .no, "(2) Establishment and implementation of a quality assessment and performance improvement program.", [], (.fact "(2) Establishment and implementation of a quality assessment and performance improvement program."), .nonoperative, 37098⟩,
  -- (C) The physician director for the cardiac catheterization service and electrophysiology service, if applicable, with the hospital administration, shall establish criteria for granting privileges to licensed physicians to perform cardiac catheterization procedures and shall review and make recommendations regarding the applications for those privileges.
  ⟨.duty, "The physician director for the cardiac catheterization service and electrophysiology service, with the hospital administration", (.fact "if applicable"), .no, "establish criteria for granting privileges to licensed physicians to perform cardiac catheterization procedures and shall review and make recommendations regarding the applications for those privileges", [], (.both (.fact "establish criteria for granting privileges to licensed physicians to perform cardiac catheterization procedures") (.fact "review and make recommendations regarding the applications for those privileges")), .review, 37099⟩,
  -- (D) Each cardiac catheterization service, shall have on staff at least two physicians who are board-certified in cardiovascular disease.
  ⟨.duty, "Each cardiac catheterization service", .yes, .no, "have on staff at least two physicians who are board-certified in cardiovascular disease", [], (.fact "have on staff at least two physicians who are board-certified in cardiovascular disease"), .draft, 37100⟩,
  -- Each physician who performs cardiac catheterization or EPS procedures shall be a fully credentialed member of the hospital staff.
  ⟨.construction, "Each physician", (.fact "who performs cardiac catheterization or EPS procedures"), .no, "be a fully credentialed member of the hospital staff", [], (.fact "be a fully credentialed member of the hospital staff"), .review, 37101⟩,
  -- (1) Physicians who perform percutaneous coronary interventions (PCI) shall be board- certified in interventional cardiology.
  ⟨.duty, "Physicians", (.fact "who perform percutaneous coronary interventions (PCI)"), .no, "be board- certified in interventional cardiology", [], (.fact "be board- certified in interventional cardiology"), .review, 37102⟩,
  -- Physicians who are within 12 months after completion of a fellowship in interventional cardiology, while awaiting board certification may perform PCI procedures under the supervision of a physician who is board certified in interventional cardiology and performs more than 125 procedures per year, until he or she becomes board certified.
  ⟨.permission, "Physicians", (.fact "who are within 12 months after completion of a fellowship in interventional cardiology, while awaiting board certification"), .no, "perform PCI procedures under the supervision of a physician who is board certified in interventional cardiology and performs more than 125 procedures per year, until he or she becomes board certified", [⟨"within 12 months",.le,12,1,"month"⟩], (.fact "perform PCI procedures under the supervision of a physician who is board certified in interventional cardiology and performs more than 125 procedures per year, until he or she becomes board certified"), .review, 37103⟩,
  -- (2) Each hospital shall specifically define the qualifications necessary for privileges to perform diagnostic and interventional electrophysiology services.
  ⟨.duty, "Each hospital", .yes, .no, "specifically define the qualifications necessary for privileges to perform diagnostic and interventional electrophysiology services", [], (.fact "specifically define the qualifications necessary for privileges to perform diagnostic and interventional electrophysiology services"), .review, 37104⟩,
  -- At a minimum, electrophysiology services shall be performed by a physician board-certified in cardiovascular disease with training in electrophysiology services and cardiac arrhythmias.
  ⟨.duty, "At a minimum, electrophysiology services", .yes, .no, "be performed by a physician board-certified in cardiovascular disease with training in electrophysiology services and cardiac arrhythmias", [], (.fact "be performed by a physician board-certified in cardiovascular disease with training in electrophysiology services and cardiac arrhythmias"), .review, 37105⟩,
  -- (a) Physicians performing electrophysiology procedures (except for those physicians who only implant pacemakers and cardioverter-defibrillators and perform no other electrophysiology procedures) must be board-certified in clinical cardiac electrophysiology.
  ⟨.duty, "Physicians performing electrophysiology procedures (", .yes, (.fact "except for those physicians who only implant pacemakers and cardioverter-defibrillators and perform no other electrophysiology procedures)"), "be board-certified in clinical cardiac electrophysiology", [], (.fact "be board-certified in clinical cardiac electrophysiology"), .review, 37106⟩,
  -- (b) Non-electrophysiologists wishing to implant cardioverter-defibrillators and cardiac resynchronization therapy devices must be trained in an American Council for Graduate Medical Education approved fellowship program and pass a competency exam offered by the International Board of Heart Rhythm Examiners.
  ⟨.duty, "Non-electrophysiologists wishing to implant cardioverter-defibrillators and cardiac resynchronization therapy devices", .yes, .no, "be trained in an American Council for Graduate Medical Education approved fellowship program and pass a competency exam offered by the International Board of Heart Rhythm Examiners", [], (.fact "be trained in an American Council for Graduate Medical Education approved fellowship program and pass a competency exam offered by the International Board of Heart Rhythm Examiners"), .review, 37107⟩,
  -- (E) At least two persons shall assist the physician during the performance of all cardiac catheterization and electrophysiology procedures.
  ⟨.duty, "At least two persons", .yes, .no, "assist the physician during the performance of all cardiac catheterization and electrophysiology procedures", [⟨"At least two persons",.ge,2,1,"person"⟩], (.fact "assist the physician during the performance of all cardiac catheterization and electrophysiology procedures"), .review, 37108⟩,
  -- At least one assistant shall be either a registered nurse, nurse practitioner or physician assistant.
  ⟨.duty, "At least one assistant", .yes, .no, "be either a registered nurse, nurse practitioner or physician assistant", [], (.fact "be either a registered nurse, nurse practitioner or physician assistant"), .review, 37109⟩,
  -- (F) Appropriate staff shall be available to ensure all electronic and mechanical equipment is regularly checked and maintained in safe working order.
  ⟨.duty, "Appropriate staff", .yes, .no, "be available to ensure all electronic and mechanical equipment is regularly checked and maintained in safe working order", [], (.fact "be available to ensure all electronic and mechanical equipment is regularly checked and maintained in safe working order"), .review, 37110⟩,
  -- (G) A physician who has medical staff privileges in vascular surgery shall be available for consultation to the cardiac catheterization service staff consistent with written guidelines developed by the hospital.
  ⟨.duty, "A physician", (.fact "who has medical staff privileges in vascular surgery"), .no, "be available for consultation to the cardiac catheterization service staff consistent with written guidelines developed by the hospital", [], (.fact "be available for consultation to the cardiac catheterization service staff consistent with written guidelines developed by the hospital"), .review, 37111⟩,
  -- (H) An individual qualified under the provisions of 105 CMR 120.020: Registration of Radiation Machine Facilities and Services shall be available for consultation for monitoring radiation safety for patients and personnel consistent with written guidelines developed by the hospital.
  ⟨.duty, "An individual qualified under the provisions of 105 CMR 120.020: Registration of Radiation Machine Facilities and Services", .yes, .no, "be available for consultation for monitoring radiation safety for patients and personnel consistent with written guidelines developed by the hospital", [], (.fact "be available for consultation for monitoring radiation safety for patients and personnel consistent with written guidelines developed by the hospital"), .review, 37112⟩,
  -- (I) All members of the cardiac catheterization/EPS team shall maintain current certification in advanced cardiac life support.
  ⟨.duty, "All members of the cardiac catheterization/EPS team", .yes, .no, "maintain current certification in advanced cardiac life support", [], (.fact "maintain current certification in advanced cardiac life support"), .draft, 37113⟩
]
def art2422 : Article := ⟨2422,"105 CMR 130.940",art2422p0⟩

-- 105 CMR 130.950 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2423p0 : Array Rule := #[
  -- Each cardiac catheterization service and EPS shall appropriately equip itself and be responsible for appropriate maintenance, pursuant to hospital policy.
  ⟨.duty, "Each cardiac catheterization service and EPS", .yes, .no, "appropriately equip itself and be responsible for appropriate maintenance, pursuant to hospital policy", [], (.fact "appropriately equip itself and be responsible for appropriate maintenance, pursuant to hospital policy"), .review, 37114⟩,
  -- The service must make an intra-aortic balloon pump available to the laboratory.
  ⟨.duty, "The service", .yes, .no, "make an intra-aortic balloon pump available to the laboratory", [], (.fact "make an intra-aortic balloon pump available to the laboratory"), .draft, 37115⟩
]
def art2423 : Article := ⟨2423,"105 CMR 130.950",art2423p0⟩

-- 105 CMR 130.960 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2424p0 : Array Rule := #[
  -- (A) A cardiac catheterization/EPS laboratory shall meet the cardiac catheterization laboratory standards set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107.
  ⟨.duty, "A cardiac catheterization/EPS laboratory", .yes, .no, "meet the cardiac catheterization laboratory standards set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107", [], (.fact "meet the cardiac catheterization laboratory standards set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107"), .review, 37116⟩,
  -- (B) The patient recoveryarea must be directly accessible from the procedure room and designed according to the standards applicable to recovery areas for ambulatory surgery set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107.
  ⟨.duty, "The patient recoveryarea", .yes, .no, "be directly accessible from the procedure room and designed according to the standards applicable to recovery areas for ambulatory surgery set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107", [], (.fact "be directly accessible from the procedure room and designed according to the standards applicable to recovery areas for ambulatory surgery set forth in administrative guidelines of the Department based on the Facility Guidelines Institute’s Guidelines, as referenced in 105 CMR 130.107"), .review, 37117⟩
]
def art2424 : Article := ⟨2424,"105 CMR 130.960",art2424p0⟩

-- 105 CMR 130.962 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2425p0 : Array Rule := #[
  -- Each hospital must develop and implement policies and procedures that assure the continuity of patient care, from the pre-catheterization teaching and obtaining of written consent through post-procedure care and discharge.
  ⟨.duty, "Each hospital", .yes, .no, "develop and implement policies and procedures that assure the continuity of patient care, from the pre-catheterization teaching and obtaining of written consent through post-procedure care and discharge", [], (.fact "develop and implement policies and procedures that assure the continuity of patient care, from the pre-catheterization teaching and obtaining of written consent through post-procedure care and discharge"), .review, 37118⟩
]
def art2425 : Article := ⟨2425,"105 CMR 130.962",art2425p0⟩

-- 105 CMR 130.965 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2426p0 : Array Rule := #[
  -- (A) Each cardiac catheterization or electrophysiology service shall establish and maintain an effective, ongoing, data-driven, evidence-based quality assessment and performance improvement (QAPI) program for all catheterization procedures, including electrophysiology procedures, if applicable, that focuses on patient outcomes while assessing individual operator clinical proficiency as well as overall laboratory safety and efficiency.
  ⟨.duty, "Each cardiac catheterization or electrophysiology service", (.fact "if applicable, that focuses on patient outcomes while assessing individual operator clinical proficiency as well as overall laboratory safety and efficiency"), .no, "establish and maintain an effective, ongoing, data-driven, evidence-based quality assessment and performance improvement (QAPI) program for all catheterization procedures, including electrophysiology procedures", [], (.fact "establish and maintain an effective, ongoing, data-driven, evidence-based quality assessment and performance improvement (QAPI) program for all catheterization procedures, including electrophysiology procedures"), .review, 37119⟩,
  -- (B) The hospital, through its QAPI program, shall:
  ⟨.duty, "The hospital, through its QAPI program", .yes, .no, "(B) The hospital, through its QAPI program, shall:", [], (.fact "(B) The hospital, through its QAPI program, shall:"), .review, 37120⟩,
  -- (1) Identify quality measures, based on nationally accepted standards, that capture the quality of care provided and patient safety;
  ⟨.statement, "", .yes, .no, "(1) Identify quality measures, based on nationally accepted standards, that capture the quality of care provided and patient safety;", [], (.fact "(1) Identify quality measures, based on nationally accepted standards, that capture the quality of care provided and patient safety;"), .nonoperative, 37121⟩,
  -- (2) Collect and maintain data pertaining to these measures in a systematic manner;
  ⟨.statement, "", .yes, .no, "(2) Collect and maintain data pertaining to these measures in a systematic manner;", [], (.fact "(2) Collect and maintain data pertaining to these measures in a systematic manner;"), .nonoperative, 37122⟩,
  -- (3) Perform statistical analyses of the data for comparison with nationally accepted quality indicator benchmarks and longitudinally within the hospital on a routinely scheduled basis;
  ⟨.statement, "", .yes, .no, "(3) Perform statistical analyses of the data for comparison with nationally accepted quality indicator benchmarks and longitudinally within the hospital on a routinely scheduled basis;", [], (.fact "(3) Perform statistical analyses of the data for comparison with nationally accepted quality indicator benchmarks and longitudinally within the hospital on a routinely scheduled basis;"), .nonoperative, 37123⟩,
  -- (4) Analyze comparison results and identify areas for improvement;
  ⟨.statement, "", .yes, .no, "(4) Analyze comparison results and identify areas for improvement;", [], (.fact "(4) Analyze comparison results and identify areas for improvement;"), .nonoperative, 37124⟩,
  -- and (5) Develop, implement and evaluate evidence-based improvement interventions to address the identified areas, and incorporate feedback for catheterization service staff on the effectiveness of the solutions and/or triggers for further opportunities for improvement.
  ⟨.statement, "", .yes, .no, "and (5) Develop, implement and evaluate evidence-based improvement interventions to address the identified areas, and incorporate feedback for catheterization service staff on the effectiveness of the solutions and/or triggers for further opportunities for improvement.", [], (.fact "and (5) Develop, implement and evaluate evidence-based improvement interventions to address the identified areas, and incorporate feedback for catheterization service staff on the effectiveness of the solutions and/or triggers for further opportunities for improvement."), .nonoperative, 37125⟩,
  -- (C) The program shall include, but not be limited to, assessments of the following:
  ⟨.inclusion, "The program", .yes, .no, "but not be limited to, assessments of the following", [], (.fact "but not be limited to, assessments of the following"), .review, 37126⟩,
  -- (1) Appropriate patient selection (according to preestablished selection criteria, consistent with nationally accepted standards);
  ⟨.statement, "", .yes, .no, "(1) Appropriate patient selection (according to preestablished selection criteria, consistent with nationally accepted standards);", [], (.fact "(1) Appropriate patient selection (according to preestablished selection criteria, consistent with nationally accepted standards);"), .nonoperative, 37127⟩,
  -- (2) The appropriateness of each cardiac catheterization or electrophysiology service procedure;
  ⟨.statement, "", .yes, .no, "(2) The appropriateness of each cardiac catheterization or electrophysiology service procedure;", [], (.fact "(2) The appropriateness of each cardiac catheterization or electrophysiology service procedure;"), .nonoperative, 37128⟩,
  -- (3) Technical quality of the catheterization or electrophysiology service studies;
  ⟨.statement, "", .yes, .no, "(3) Technical quality of the catheterization or electrophysiology service studies;", [], (.fact "(3) Technical quality of the catheterization or electrophysiology service studies;"), .nonoperative, 37129⟩,
  -- (4) Diagnostic accuracy and completeness of studies;
  ⟨.statement, "", .yes, .no, "(4) Diagnostic accuracy and completeness of studies;", [], (.fact "(4) Diagnostic accuracy and completeness of studies;"), .nonoperative, 37130⟩,
  -- (5) All catheterization or electrophysiology procedure-related complications and adverse outcomes (including infections) identified or reported;
  ⟨.statement, "", .yes, .no, "(5) All catheterization or electrophysiology procedure-related complications and adverse outcomes (including infections) identified or reported;", [], (.fact "(5) All catheterization or electrophysiology procedure-related complications and adverse outcomes (including infections) identified or reported;"), .nonoperative, 37131⟩,
  -- (6) Number of cases requiring interhospital transfer and the reason for transfer;
  ⟨.statement, "", .yes, .no, "(6) Number of cases requiring interhospital transfer and the reason for transfer;", [], (.fact "(6) Number of cases requiring interhospital transfer and the reason for transfer;"), .nonoperative, 37132⟩,
  -- (7) The number and percent of diagnostic cardiac catheterization procedures determined to be normal (i.e., no disease or physiologically insignificant coronary stenoses);
  ⟨.statement, "", .yes, .no, "(7) The number and percent of diagnostic cardiac catheterization procedures determined to be normal (i.e., no disease or physiologically insignificant coronary stenoses);", [], (.fact "(7) The number and percent of diagnostic cardiac catheterization procedures determined to be normal (i.e., no disease or physiologically insignificant coronary stenoses);"), .nonoperative, 37133⟩,
  -- and (8) Patient experience measure data.
  ⟨.statement, "", .yes, .no, "and (8) Patient experience measure data.", [], (.fact "and (8) Patient experience measure data."), .nonoperative, 37134⟩,
  -- (D) Each cardiac catheterization service shall participate in a national data registry to help compare results and track complications.
  ⟨.duty, "Each cardiac catheterization service", .yes, .no, "participate in a national data registry to help compare results and track complications", [], (.fact "participate in a national data registry to help compare results and track complications"), .review, 37135⟩,
  -- (E) Cardiac catheterization or electrophysiology service medical records must include at a minimum the following information: type of procedure performed, indication for procedure, time course of procedural events, time and dose of all medications administered, fluoroscopy time, all catheter sheaths and special guide wires used, pertinent hemodynamic and/or electrophysiologic data, a detailed summary of the procedure, and a description of the angiographic or electrophysiologic findings and clinical recommendations.
  ⟨.duty, "Cardiac catheterization or electrophysiology service medical records", .yes, .no, "include at a minimum the following information: type of procedure performed, indication for procedure, time course of procedural events, time and dose of all medications administered, fluoroscopy time, all catheter sheaths and special guide wires used, pertinent hemodynamic and/or electrophysiologic data, a detailed summary of the procedure, and a description of the angiographic or electrophysiologic findings and clinical recommendations", [], (.fact "include at a minimum the following information: type of procedure performed, indication for procedure, time course of procedural events, time and dose of all medications administered, fluoroscopy time, all catheter sheaths and special guide wires used, pertinent hemodynamic and/or electrophysiologic data, a detailed summary of the procedure, and a description of the angiographic or electrophysiologic findings and clinical recommendations"), .review, 37136⟩,
  -- (F) The hospital shall maintain quarterly written reports of QAPI findings, recommended actions, progress on implementation and supporting data, which shall be available for Department review upon request.
  ⟨.duty, "The hospital", (.fact "upon request"), .no, "maintain quarterly written reports of QAPI findings, recommended actions, progress on implementation and supporting data, which shall be available for Department review", [], (.fact "maintain quarterly written reports of QAPI findings, recommended actions, progress on implementation and supporting data, which shall be available for Department review"), .review, 37137⟩
]
def art2426 : Article := ⟨2426,"105 CMR 130.965",art2426p0⟩

-- 105 CMR 130.970 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2427p0 : Array Rule := #[
  -- When requested by the Department, each hospital shall submit information regarding volume of procedures, patient outcomes and utilization.
  ⟨.duty, "each hospital", (.fact "When requested by the Department"), .no, "submit information regarding volume of procedures, patient outcomes and utilization", [], (.fact "submit information regarding volume of procedures, patient outcomes and utilization"), .review, 37138⟩
]
def art2427 : Article := ⟨2427,"105 CMR 130.970",art2427p0⟩

-- 105 CMR 130.975 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2428p0 : Array Rule := #[
  -- A hospital that operates a cardiac catheterization service and does not provide cardiac surgery services shall not perform procedures specified in Department guidelines and shall maintain a current written collaboration agreement with at least one tertiary hospital with a cardiac surgery program.
  ⟨.ban, "A hospital", (.fact "that operates a cardiac catheterization service and does not provide cardiac surgery services"), .no, "perform procedures specified in Department guidelines and shall maintain a current written collaboration agreement with at least one tertiary hospital with a cardiac surgery program", [], (.fact "perform procedures specified in Department guidelines and shall maintain a current written collaboration agreement with at least one tertiary hospital with a cardiac surgery program"), .review, 37139⟩,
  -- The agreement shall include all of the following:
  ⟨.inclusion, "The agreement", .yes, .no, "all of the following", [], (.fact "all of the following"), .review, 37140⟩,
  -- (1) Guidelines for the selection of patients appropriate for cardiac catheterization at the hospital without cardiac surgery.
  ⟨.statement, "", .yes, .no, "(1) Guidelines for the selection of patients appropriate for cardiac catheterization at the hospital without cardiac surgery.", [], (.fact "(1) Guidelines for the selection of patients appropriate for cardiac catheterization at the hospital without cardiac surgery."), .nonoperative, 37141⟩,
  -- (2) Provisions for emergency and routine transfer of patients including timely transfer of appropriate patient information.
  ⟨.statement, "", .yes, .no, "(2) Provisions for emergency and routine transfer of patients including timely transfer of appropriate patient information.", [], (.fact "(2) Provisions for emergency and routine transfer of patients including timely transfer of appropriate patient information."), .nonoperative, 37142⟩,
  -- Language shall be included that describes the agreed upon cardiac catheterization image standard, to avoid redundant catheterization.
  ⟨.duty, "Language", (.fact "upon cardiac catheterization image standard, to avoid redundant catheterization"), .no, "be included that describes the agreed", [], (.fact "be included that describes the agreed"), .review, 37143⟩,
  -- (3) Provisions that specify that cardiac surgery staff and facilities shall be immediately available to the patient upon notification of an emergency.
  ⟨.duty, "Provisions", (.both (.fact "upon notification of an emergency") (.fact "that specify that cardiac surgery staff and facilities")), .no, "be immediately available to the patient", [], (.fact "be immediately available to the patient"), .review, 37144⟩,
  -- (4) Provisions that specify the responsibility for arranging transportation to the receiving hospital.
  ⟨.statement, "", .yes, .no, "(4) Provisions that specify the responsibility for arranging transportation to the receiving hospital.", [], (.fact "(4) Provisions that specify the responsibility for arranging transportation to the receiving hospital."), .nonoperative, 37145⟩,
  -- (5) Provisions for joint quality assurance reviews.
  ⟨.statement, "", .yes, .no, "(5) Provisions for joint quality assurance reviews.", [], (.fact "(5) Provisions for joint quality assurance reviews."), .nonoperative, 37146⟩,
  -- (6) Provisions for joint training and ongoing education of staff.
  ⟨.statement, "", .yes, .no, "(6) Provisions for joint training and ongoing education of staff.", [], (.fact "(6) Provisions for joint training and ongoing education of staff."), .nonoperative, 37147⟩,
  -- (7) Explicit description of responsibilities of each party to the agreement.
  ⟨.statement, "", .yes, .no, "(7) Explicit description of responsibilities of each party to the agreement.", [], (.fact "(7) Explicit description of responsibilities of each party to the agreement."), .nonoperative, 37148⟩
]
def art2428 : Article := ⟨2428,"105 CMR 130.975",art2428p0⟩

-- 105 CMR 130.980 https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
def art2429p0 : Array Rule := #[
  -- Hospitals shall not perform electrophysiology procedures with the exception of implanting pacemakers, defibrillators and monitoring devices unless the hospital is approved to provide cardiac catheterization services.
  ⟨.ban, "Hospitals", .yes, (.fact "unless the hospital is approved to provide cardiac catheterization services"), "perform electrophysiology procedures with the exception of implanting pacemakers, defibrillators and monitoring devices", [], (.fact "perform electrophysiology procedures with the exception of implanting pacemakers, defibrillators and monitoring devices"), .review, 37149⟩
]
def art2429 : Article := ⟨2429,"105 CMR 130.980",art2429p0⟩

-- 105 CMR 135.001 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2430p0 : Array Rule := #[
  -- 105 CMR 135.000 seeks to ensure the quality and safety of human blood transfusion.
  ⟨.statement, "", .yes, .no, "105 CMR 135.000 seeks to ensure the quality and safety of human blood transfusion.", [], (.fact "105 CMR 135.000 seeks to ensure the quality and safety of human blood transfusion."), .nonoperative, 37150⟩
]
def art2430 : Article := ⟨2430,"105 CMR 135.001",art2430p0⟩

-- 105 CMR 135.002 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2431p0 : Array Rule := #[
  -- 105 CMR 135.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 51 through 56, and 184B.
  ⟨.statement, "", .yes, .no, "105 CMR 135.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 51 through 56, and 184B.", [], (.fact "105 CMR 135.000 is adopted under the authority of M.G.L. c. 111, §§ 3, 51 through 56, and 184B."), .nonoperative, 37151⟩
]
def art2431 : Article := ⟨2431,"105 CMR 135.002",art2431p0⟩

-- 105 CMR 135.003 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2432p0 : Array Rule := #[
  -- 105 CMR 135.000 shall be known and may be cited as 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion.
  ⟨.construction, "105 CMR 135.000", .yes, .no, "be known and may be cited as 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion", [], (.fact "be known and may be cited as 105 CMR 135.000: Use of Blood, Blood Components, and Derivatives for the Purpose of Transfusion"), .review, 37152⟩,
  -- The short form of citation is Massachusetts Blood Banking Regulations, 105 CMR 135.000.
  ⟨.statement, "", .yes, .no, "The short form of citation is Massachusetts Blood Banking Regulations, 105 CMR 135.000.", [], (.fact "The short form of citation is Massachusetts Blood Banking Regulations, 105 CMR 135.000."), .nonoperative, 37153⟩
]
def art2432 : Article := ⟨2432,"105 CMR 135.003",art2432p0⟩

-- 105 CMR 135.010 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2433p0 : Array Rule := #[
  -- 105 CMR 135.000 applies to every blood bank and transfusion service operated in the Commonwealth in both hospital and non-hospital settings.
  ⟨.scope, "105 CMR 135.000", .yes, .no, "every blood bank and transfusion service operated in the Commonwealth in both hospital and non-hospital settings", [], (.fact "every blood bank and transfusion service operated in the Commonwealth in both hospital and non-hospital settings"), .review, 37154⟩
]
def art2433 : Article := ⟨2433,"105 CMR 135.010",art2433p0⟩

-- 105 CMR 135.020 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2434p0 : Array Rule := #[
  -- Blood Bank means a facility equipped and staffed to procure, draw, process, store and/or dispense human whole blood and/or its components and/or derivatives.
  ⟨.definition, "Blood Bank", .yes, .no, "a facility equipped and staffed to procure, draw, process, store and/or dispense human whole blood and/or its components and/or derivatives", [], (.fact "a facility equipped and staffed to procure, draw, process, store and/or dispense human whole blood and/or its components and/or derivatives"), .review, 37155⟩,
  -- Blood Bank Director is a physician with training and experience in blood bank techniques who has the responsibility and authority for all medical and technicalpoliciesand proceduresofa blood bank and/or transfusion service, and for supportive services that relate to the safety of patients and donors.
  ⟨.statement, "", .yes, .no, "Blood Bank Director is a physician with training and experience in blood bank techniques who has the responsibility and authority for all medical and technicalpoliciesand proceduresofa blood bank and/or transfusion service, and for supportive services that relate to the safety of patients and donors.", [], (.fact "Blood Bank Director is a physician with training and experience in blood bank techniques who has the responsibility and authority for all medical and technicalpoliciesand proceduresofa blood bank and/or transfusion service, and for supportive services that relate to the safety of patients and donors."), .nonoperative, 37156⟩,
  -- Component means a product removed from whole blood by physical procedures.
  ⟨.definition, "Component", .yes, .no, "a product removed from whole blood by physical procedures", [], (.fact "a product removed from whole blood by physical procedures"), .draft, 37157⟩,
  -- Department means the Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "the Massachusetts Department of Public Health", [], (.fact "the Massachusetts Department of Public Health"), .draft, 37158⟩,
  -- Derivative means a product removed from whole blood by chemical procedures.
  ⟨.definition, "Derivative", .yes, .no, "a product removed from whole blood by chemical procedures", [], (.fact "a product removed from whole blood by chemical procedures"), .draft, 37159⟩,
  -- Physician means a doctor of medicine or doctor of osteopathy registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2.
  ⟨.definition, "Physician", .yes, .no, "a doctor of medicine or doctor of osteopathy registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2", [], (.fact "a doctor of medicine or doctor of osteopathy registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2"), .review, 37160⟩,
  -- Transfusion means the administration of whole blood or any of its components and/or derivatives to humans.
  ⟨.definition, "Transfusion", .yes, .no, "the administration of whole blood or any of its components and/or derivatives to humans", [], (.fact "the administration of whole blood or any of its components and/or derivatives to humans"), .review, 37161⟩,
  -- Transfusion Service means a service within a hospital designed, equipped, and staffed to dispense and/or administer whole blood and/or its components and/or derivatives by transfusion to humans.
  ⟨.definition, "Transfusion Service", .yes, .no, "a service within a hospital designed, equipped, and staffed to dispense and/or administer whole blood and/or its components and/or derivatives by transfusion to humans", [], (.fact "a service within a hospital designed, equipped, and staffed to dispense and/or administer whole blood and/or its components and/or derivatives by transfusion to humans"), .review, 37162⟩
]
def art2434 : Article := ⟨2434,"105 CMR 135.020",art2434p0⟩

-- 105 CMR 135.100 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2435p0 : Array Rule := #[
  -- Every blood bank in the Commonwealth shall operate in accordance with 105 CMR 135.000 and either be part of a hospital under the provisions of M.G.L. c. 111, § 51 or if outside of a hospital, approved by the Department.
  ⟨.duty, "Every blood bank in the Commonwealth", (.fact "if outside of a hospital, approved by the Department"), .no, "operate in accordance with 105 CMR 135.000 and either be part of a hospital under the provisions of M.G.L. c. 111, § 51 or", [], (.fact "operate in accordance with 105 CMR 135.000 and either be part of a hospital under the provisions of M.G.L. c. 111, § 51 or"), .review, 37163⟩
]
def art2435 : Article := ⟨2435,"105 CMR 135.100",art2435p0⟩

-- 105 CMR 135.110 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2436p0 : Array Rule := #[
  -- (A) All blood banks and transfusion services subject to 105 CMR135.000 willbe inspected by the Department to assess their compliance with 105 CMR 135.000.
  ⟨.statement, "", .yes, .no, "(A) All blood banks and transfusion services subject to 105 CMR135.000 willbe inspected by the Department to assess their compliance with 105 CMR 135.000.", [], (.fact "(A) All blood banks and transfusion services subject to 105 CMR135.000 willbe inspected by the Department to assess their compliance with 105 CMR 135.000."), .nonoperative, 37164⟩,
  -- As evidence of such compliance, the Departmentwill accept the American Association of Blood Banks (AABB) orthe College ofAmerican Pathologists (CAP) accreditation;
  ⟨.statement, "", .yes, .no, "As evidence of such compliance, the Departmentwill accept the American Association of Blood Banks (AABB) orthe College ofAmerican Pathologists (CAP) accreditation;", [], (.fact "As evidence of such compliance, the Departmentwill accept the American Association of Blood Banks (AABB) orthe College ofAmerican Pathologists (CAP) accreditation;"), .nonoperative, 37165⟩,
  -- provided, however, that AABB or CAP, or both, if inspected by both, provide to the Department all statements of deficiencies and certification of compliance with requirement for accreditation.
  ⟨.statement, "", .yes, .no, "provided, however, that AABB or CAP, or both, if inspected by both, provide to the Department all statements of deficiencies and certification of compliance with requirement for accreditation.", [], (.fact "provided, however, that AABB or CAP, or both, if inspected by both, provide to the Department all statements of deficiencies and certification of compliance with requirement for accreditation."), .nonoperative, 37166⟩,
  -- The Department retains the right to request a plan of correction and perform inspections as it deems necessary.
  ⟨.statement, "", .yes, .no, "The Department retains the right to request a plan of correction and perform inspections as it deems necessary.", [], (.fact "The Department retains the right to request a plan of correction and perform inspections as it deems necessary."), .nonoperative, 37167⟩,
  -- (B) Upon inspection, the Department will send a deficiency statement to notify the blood bank or transfusion service of any violation of 105 CMR 135.000.
  ⟨.procedure, "the Department", (.fact "Upon inspection"), .no, "send a deficiency statement to notify the blood bank or transfusion service of any violation of 105 CMR 135.000", [], (.fact "send a deficiency statement to notify the blood bank or transfusion service of any violation of 105 CMR 135.000"), .review, 37168⟩,
  -- The blood bank or transfusion service shall submit to the Department a written plan of correction for each violation within ten working days of receipt of the deficiency statement.
  ⟨.duty, "The blood bank or transfusion service", .yes, .no, "submit to the Department a written plan of correction for each violation within ten working days of receipt of the deficiency statement", [⟨"within ten working days",.le,10,1,"working day"⟩], (.both (.fact "submit to the Department a written plan of correction for each violation") (.quantity "elapsed | within ten working days of receipt of the deficiency statement" ⟨"within ten working days",.le,10,1,"working day"⟩)), .review, 37169⟩,
  -- The Department will notify the blood bank or transfusion service about whether the plan is acceptable or not.
  ⟨.procedure, "The Department", .yes, .no, "the blood bank or transfusion service about whether the plan is acceptable or not", [], (.fact "the blood bank or transfusion service about whether the plan is acceptable or not"), .review, 37170⟩,
  -- (C) The Department will issue a letter ofapprovalto anyblood bank or transfusion service found to be in compliance with 105 CMR 135.000 which is not part of a hospital subject to licensure by the Department.
  ⟨.procedure, "The Department", (.fact "subject to licensure by the Department"), .no, "a letter ofapprovalto anyblood bank or transfusion service found to be in compliance with 105 CMR 135.000 which is not part of a hospital", [], (.fact "a letter ofapprovalto anyblood bank or transfusion service found to be in compliance with 105 CMR 135.000 which is not part of a hospital"), .review, 37171⟩
]
def art2436 : Article := ⟨2436,"105 CMR 135.110",art2436p0⟩

-- 105 CMR 135.120 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2437p0 : Array Rule := #[
  -- Blood banks and transfusion services subject to 105 CMR 135.000 shall report to the Department not later than the tenthofeachmonth, on Departmental forms, on their activities in the preceding month.
  ⟨.duty, "Blood banks and transfusion services", (.fact "subject to 105 CMR 135.000"), .no, "report to the Department not later than the tenthofeachmonth, on Departmental forms, on their activities in the preceding month", [], (.fact "report to the Department not later than the tenthofeachmonth, on Departmental forms, on their activities in the preceding month"), .review, 37172⟩,
  -- The reportable activities will be specified on the forms provided by the Department.
  ⟨.procedure, "The reportable activities", .yes, .no, "be specified on the forms provided by the Department", [], (.fact "be specified on the forms provided by the Department"), .review, 37173⟩
]
def art2437 : Article := ⟨2437,"105 CMR 135.120",art2437p0⟩

-- 105 CMR 135.130 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2438p0 : Array Rule := #[
  -- (A) Every blood bank subject to 105 CMR 135.000 shall participate successfully in the Comprehensive Blood Bank Series J of the College of American Pathologists (CAP) or an equivalent program approved by the Department.
  ⟨.duty, "Every blood bank", (.fact "subject to 105 CMR 135.000"), .no, "participate successfully in the Comprehensive Blood Bank Series J of the College of American Pathologists (CAP) or an equivalent program approved by the Department", [], (.fact "participate successfully in the Comprehensive Blood Bank Series J of the College of American Pathologists (CAP) or an equivalent program approved by the Department"), .review, 37174⟩,
  -- The extent to which a blood bank participates will be determined by the procedures performed by that blood bank.
  ⟨.procedure, "The extent to", (.fact "which a blood bank participates"), .no, "be determined by the procedures performed by that blood bank", [], (.fact "be determined by the procedures performed by that blood bank"), .review, 37175⟩,
  -- A blood bank must be enrolled in such a program to the extent necessary to cover all testing which it uses for diagnosis or treatment.
  ⟨.duty, "A blood bank", .yes, .no, "be enrolled in such a program to the extent necessary to cover all testing which it uses for diagnosis or treatment", [], (.fact "be enrolled in such a program to the extent necessary to cover all testing which it uses for diagnosis or treatment"), .review, 37176⟩,
  -- Every blood bank that performs infectiousdisease testing on donor blood for the purpose of approving blood for transfusion purposes shall successfully participate in the AABB-CAP Viral Markers Series W or an equivalent program approved by the Department.
  ⟨.duty, "Every blood bank", (.fact "that performs infectiousdisease testing on donor blood for the purpose of approving blood for transfusion purposes"), .no, "successfully participate in the AABB-CAP Viral Markers Series W or an equivalent program approved by the Department", [], (.fact "successfully participate in the AABB-CAP Viral Markers Series W or an equivalent program approved by the Department"), .review, 37177⟩,
  -- (B) The Department shall set standards for successful participation that all blood banks and transfusion services shall meet.
  ⟨.duty, "The Department", .yes, .no, "set standards for successful participation that all blood banks and transfusion services shall meet", [], (.fact "set standards for successful participation that all blood banks and transfusion services shall meet"), .review, 37178⟩,
  -- (C) Any blood bank or transfusion service subject to 105 CMR 135.000 which fails to meet any standard for successful participation specified by the Department will be required to submit such information as required by the Department.
  ⟨.procedure, "Any blood bank or transfusion service", (.fact "subject to 105 CMR 135.000 which fails to meet any standard for successful participation specified by the Department"), .no, "be required to submit such information as required by the Department", [], (.fact "be required to submit such information as required by the Department"), .review, 37179⟩,
  -- (D)(1) The Department may provide additional proficiency testing samples to a blood bank or transfusion service.
  ⟨.permission, "The Department", .yes, .no, "provide additional proficiency testing samples to a blood bank or transfusion service", [], (.fact "provide additional proficiency testing samples to a blood bank or transfusion service"), .review, 37180⟩,
  -- (2) Any proficiency testing samples provided by the Department shall meet the same criteria as samples used by the proficiency testing programs approved by the Department.
  ⟨.duty, "Any proficiency testing samples provided by the Department", .yes, .no, "meet the same criteria as samples used by the proficiency testing programs approved by the Department", [], (.fact "meet the same criteria as samples used by the proficiency testing programs approved by the Department"), .draft, 37181⟩
]
def art2438 : Article := ⟨2438,"105 CMR 135.130",art2438p0⟩

-- 105 CMR 135.140 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2439p0 : Array Rule := #[
  -- (A) Non-compliance with any of 105 CMR 135.000 may result in denial, suspensionor revocation of the license of the hospital of which the blood bank or transfusion service is a part or in the imposition of any other sanction which may be imposed on such a hospital under 105 CMR 130.000.
  ⟨.permission, "Non-compliance with any of 105 CMR 135.000", .yes, .no, "result in denial, suspensionor revocation of the license of the hospital of which the blood bank or transfusion service is a part or in the imposition of any other sanction which may be imposed on such a hospital under 105 CMR 130.000", [], (.fact "result in denial, suspensionor revocation of the license of the hospital of which the blood bank or transfusion service is a part or in the imposition of any other sanction which may be imposed on such a hospital under 105 CMR 130.000"), .review, 37182⟩,
  -- (B) Non-compliance with any applicable provisions of 105 CMR 135.000 by a blood bank or transfusion service subject to M.G.L. c. 111, § 184B which is not part of a hospital subject to Department licensure may result in denial, suspension or revocation of any approval.
  ⟨.permission, "Non-compliance with any applicable provisions of 105 CMR 135.000 by a blood bank or transfusion service § 184B", (.both (.fact "subject to M.G.L. c. 111") (.both (.fact "subject to Department licensure") (.fact "which is not part of a hospital"))), .no, "result in denial, suspension or revocation of any approval", [], (.fact "result in denial, suspension or revocation of any approval"), .review, 37183⟩,
  -- (C) Non-compliance with any applicable provisions of 105 CMR 135.000 by a transfusion service which is a part of an out-of-hospital service subject to Department licensure under M.G.L. c.111, § 51A may result in denial or revocation of the license of the out-of-hospital service or temporary or permanent withdrawal of the right of the out-of-hospital service to operate a transfusion service.
  ⟨.permission, "Non-compliance with any applicable provisions of 105 CMR 135.000 by a transfusion service", (.both (.fact "subject to Department licensure under M.G.L. c.111") (.fact "which is a part of an out-of-hospital service § 51A")), .no, "result in denial or revocation of the license of the out-of-hospital service or temporary or permanent withdrawal of the right of the out-of-hospital service to operate a transfusion service", [], (.fact "result in denial or revocation of the license of the out-of-hospital service or temporary or permanent withdrawal of the right of the out-of-hospital service to operate a transfusion service"), .review, 37184⟩,
  -- 135.200 Requirements All blood banks and transfusion services shall comply with the most recent AABB edition of "Standards for Blood Banks and Transfusion Services".
  ⟨.duty, "135.200 Requirements All blood banks and transfusion services", .yes, .no, "comply with the most recent AABB edition of \"Standards for Blood Banks and Transfusion Services\"", [], (.fact "comply with the most recent AABB edition of \"Standards for Blood Banks and Transfusion Services\""), .review, 37185⟩,
  -- Inaddition, for the purpose of applying 105 CMR 135.000, all AABB Standards which incorporate the word "should" will be taken to mean "shall"except upon written authorization by the blood bank director for good cause.
  ⟨.duty, "Inaddition, for the purpose of applying 105 CMR 135.000, all AABB Standards", (.fact "which incorporate the word \"should\" will be taken to mean \""), (.fact "except upon written authorization by the blood bank director for good cause"), "\"", [], (.fact "\""), .review, 37186⟩,
  -- The blood bank or transfusion service shall document the rationale for all such authorizations.
  ⟨.duty, "The blood bank or transfusion service", .yes, .no, "document the rationale for all such authorizations", [], (.fact "document the rationale for all such authorizations"), .draft, 37187⟩,
  -- The blood bank's or tranfusion service's procedure manual may serve as an acceptable form of authorization.
  ⟨.permission, "The blood bank's or tranfusion service's procedure manual", .yes, .no, "serve as an acceptable form of authorization", [], (.fact "serve as an acceptable form of authorization"), .draft, 37188⟩
]
def art2439 : Article := ⟨2439,"105 CMR 135.140",art2439p0⟩

-- 105 CMR 135.200 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2440p0 : Array Rule := #[
  -- 135.210: Personnel, Qualifications, and Training 135.220: Special Donor Screening Protection Requirements 135.230: Contaminated Materials 135.240: Significant Reactions 135.250: Donor Immunization and Hyperimmunization 135.260: Waiver of Requirements Imposed on Blood Banks and Transfusion Services Transfusion Practices 135.400: Personnel, Qualifications, and Training 135.410: Transfusion Outside of a Licensed Hospital
  ⟨.statement, "", .yes, .no, "135.210: Personnel, Qualifications, and Training 135.220: Special Donor Screening Protection Requirements 135.230: Contaminated Materials 135.240: Significant Reactions 135.250: Donor Immunization and Hyperimmunization 135.260: Waiver of Requirements Imposed on Blood Banks and Transfusion Services Transfusion Practices 135.400: Personnel, Qualifications, and Training 135.410: Transfusion Outside of a Licensed Hospital", [], (.fact "135.210: Personnel, Qualifications, and Training 135.220: Special Donor Screening Protection Requirements 135.230: Contaminated Materials 135.240: Significant Reactions 135.250: Donor Immunization and Hyperimmunization 135.260: Waiver of Requirements Imposed on Blood Banks and Transfusion Services Transfusion Practices 135.400: Personnel, Qualifications, and Training 135.410: Transfusion Outside of a Licensed Hospital"), .nonoperative, 37189⟩
]
def art2440 : Article := ⟨2440,"105 CMR 135.200",art2440p0⟩

-- 105 CMR 135.210 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2441p0 : Array Rule := #[
  -- (A) Any change in the positionofblood bank director shallbe reported to the Department within 30 days.
  ⟨.statement, "", .yes, .no, "(A) Any change in the positionofblood bank director shallbe reported to the Department within 30 days.", [], (.fact "(A) Any change in the positionofblood bank director shallbe reported to the Department within 30 days."), .nonoperative, 37190⟩,
  -- (B) Blood donor screening and venipuncture procedures shall be performed only by suitably qualified individuals who have received appropriate training.
  ⟨.duty, "Blood donor screening and venipuncture procedures", .yes, .no, "be performed only by suitably qualified individuals who have received appropriate training", [], (.fact "be performed only by suitably qualified individuals who have received appropriate training"), .review, 37191⟩,
  -- The blood bank shall maintain records documentingthe training of such qualified individuals.
  ⟨.duty, "The blood bank", .yes, .no, "maintain records documentingthe training of such qualified individuals", [], (.fact "maintain records documentingthe training of such qualified individuals"), .draft, 37192⟩,
  -- Ongoing continuing education andretrainingshall be provided if applicable or as needed.
  ⟨.statement, "", .yes, .no, "Ongoing continuing education andretrainingshall be provided if applicable or as needed.", [], (.fact "Ongoing continuing education andretrainingshall be provided if applicable or as needed."), .nonoperative, 37193⟩,
  -- Trainingmustbe provided by experienced health professionals with experience in clinical detection, measurement and analysis appropriate to the donor screener's responsibilities.
  ⟨.statement, "", .yes, .no, "Trainingmustbe provided by experienced health professionals with experience in clinical detection, measurement and analysis appropriate to the donor screener's responsibilities.", [], (.fact "Trainingmustbe provided by experienced health professionals with experience in clinical detection, measurement and analysis appropriate to the donor screener's responsibilities."), .nonoperative, 37194⟩,
  -- The training programs must include at a minimum:
  ⟨.duty, "The training programs", .yes, .no, "include at a minimum", [], (.fact "include at a minimum"), .review, 37195⟩,
  -- (1) a thorough training on content and application of pertinent screening protocols;
  ⟨.statement, "", .yes, .no, "(1) a thorough training on content and application of pertinent screening protocols;", [], (.fact "(1) a thorough training on content and application of pertinent screening protocols;"), .nonoperative, 37196⟩,
  -- (2) a thorough training on venipuncture blood collection and processing procedures;
  ⟨.statement, "", .yes, .no, "(2) a thorough training on venipuncture blood collection and processing procedures;", [], (.fact "(2) a thorough training on venipuncture blood collection and processing procedures;"), .nonoperative, 37197⟩,
  -- (3) a thorough training on worker and patient safety including emergency procedures required to aid a distressed donor;
  ⟨.statement, "", .yes, .no, "(3) a thorough training on worker and patient safety including emergency procedures required to aid a distressed donor;", [], (.fact "(3) a thorough training on worker and patient safety including emergency procedures required to aid a distressed donor;"), .nonoperative, 37198⟩,
  -- (4) a means for testing employee technique and proficiency in performing assigned duties and responsibilities.
  ⟨.definition, "a", .yes, .no, "for testing employee technique and proficiency in performing assigned duties and responsibilities", [], (.fact "for testing employee technique and proficiency in performing assigned duties and responsibilities"), .review, 37199⟩,
  -- Suchassessments shallbe made by the blood bank director (or his/her designee) on an annual basis and shall make personal inspections of the donor centers to insure suitable handling of donors and to instruct employees.
  ⟨.duty, "Suchassessments shallbe made by the blood bank director (or his/her designee) on an annual basis and", .yes, .no, "make personal inspections of the donor centers to insure suitable handling of donors and to instruct employees", [], (.fact "make personal inspections of the donor centers to insure suitable handling of donors and to instruct employees"), .review, 37200⟩
]
def art2441 : Article := ⟨2441,"105 CMR 135.210",art2441p0⟩

-- 105 CMR 135.220 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2442p0 : Array Rule := #[
  -- The blood bank, in addition to using established donor screening criteria to protect donors from ill effects of blood donation, shall:
  ⟨.duty, "The blood bank, in addition to using established donor screening criteria to protect donors from ill effects of blood donation", .yes, .no, "The blood bank, in addition to using established donor screening criteria to protect donors from ill effects of blood donation, shall:", [], (.fact "The blood bank, in addition to using established donor screening criteria to protect donors from ill effects of blood donation, shall:"), .review, 37201⟩,
  -- (A) define pertinent screening parameters and/or test levels which may indicate or contribute to a disease state;
  ⟨.permission, "define pertinent screening parameters and/or test levels", (.fact "which"), .no, "indicate or contribute to a disease state", [], (.fact "indicate or contribute to a disease state"), .review, 37202⟩,
  -- (B) inform the donor of all significant findings including disease risk(s) and, as necessary, provide medical counselling and/or referral.
  ⟨.statement, "", .yes, .no, "(B) inform the donor of all significant findings including disease risk(s) and, as necessary, provide medical counselling and/or referral.", [], (.fact "(B) inform the donor of all significant findings including disease risk(s) and, as necessary, provide medical counselling and/or referral."), .nonoperative, 37203⟩,
  -- The blood bank may establish a tier system in responding to degrees of disease risk(s).
  ⟨.permission, "The blood bank", .yes, .no, "establish a tier system in responding to degrees of disease risk(s)", [], (.fact "establish a tier system in responding to degrees of disease risk(s)"), .review, 37204⟩,
  -- It is not necessary for the defined action parameters/levels to correspond to the ranges resulting in donor deferral.
  ⟨.statement, "", .yes, .no, "It is not necessary for the defined action parameters/levels to correspond to the ranges resulting in donor deferral.", [], (.fact "It is not necessary for the defined action parameters/levels to correspond to the ranges resulting in donor deferral."), .nonoperative, 37205⟩
]
def art2442 : Article := ⟨2442,"105 CMR 135.220",art2442p0⟩

-- 105 CMR 135.230 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2443p0 : Array Rule := #[
  -- All infectious or physically dangerous medical waste, including blood saturated materials and sharps, must be stored and disposed of in accordance with the requirements set forth in 105 CMR 480.000 of the State Sanitary Code, Chapter VIII.
  ⟨.duty, "All infectious or physically dangerous medical waste, including blood saturated materials and sharps", .yes, .no, "be stored and disposed of in accordance with the requirements set forth in 105 CMR 480.000 of the State Sanitary Code, Chapter VIII", [], (.fact "be stored and disposed of in accordance with the requirements set forth in 105 CMR 480.000 of the State Sanitary Code, Chapter VIII"), .review, 37206⟩
]
def art2443 : Article := ⟨2443,"105 CMR 135.230",art2443p0⟩

-- 105 CMR 135.240 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2444p0 : Array Rule := #[
  -- (A) All fatal transfusion reactions shall be reported to the BureauofBiologics ofthe FDAand to the Department.
  ⟨.duty, "All fatal transfusion reactions", .yes, .no, "be reported to the BureauofBiologics ofthe FDAand to the Department", [], (.fact "be reported to the BureauofBiologics ofthe FDAand to the Department"), .review, 37207⟩,
  -- (B) All fatal donor reactions shall be reported to the Department.
  ⟨.duty, "All fatal donor reactions", .yes, .no, "be reported to the Department", [], (.fact "be reported to the Department"), .review, 37208⟩
]
def art2444 : Article := ⟨2444,"105 CMR 135.240",art2444p0⟩

-- 105 CMR 135.250 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2445p0 : Array Rule := #[
  -- (A) Every immunization or hyperimmunization program undertaken to enhance the usefulness of the recipient'splasma forsubsequentdonation as whole blood or plasma shall be supervised and approved by an institutional review board established and conducted in the manner specified in 21 C.F.R.
  ⟨.duty, "Every immunization or hyperimmunization program undertaken to enhance the usefulness of the recipient'splasma forsubsequentdonation as whole blood or plasma", .yes, .no, "be supervised and approved by an institutional review board established and conducted in the manner specified in 21 C.F.R", [], (.fact "be supervised and approved by an institutional review board established and conducted in the manner specified in 21 C.F.R"), .review, 37209⟩,
  -- Part 312 concerning supervision of new drugs for investigational use.
  ⟨.statement, "", .yes, .no, "Part 312 concerning supervision of new drugs for investigational use.", [], (.fact "Part 312 concerning supervision of new drugs for investigational use."), .nonoperative, 37210⟩,
  -- (B) The selection and scheduling of the injection of the antigen, and the evaluation of each donor's clinical response, shall be by a qualified physician.
  ⟨.duty, "The selection and scheduling of the injection of the antigen, and the evaluation of each donor's clinical response", .yes, .no, "be by a qualified physician", [], (.fact "be by a qualified physician"), .review, 37211⟩,
  -- (C) Antigens used in such programs shall be either a product licensed under Section 351 of the Public Health Service Act, 42 U.S.C. § 262, for such purpose or one specifically approved by the Director, Bureau of Biologics, FDA.
  ⟨.duty, "Antigens used in such programs", .yes, .no, "be either a product licensed under Section 351 of the Public Health Service Act, 42 U.S.C. § 262, for such purpose or one specifically approved by the Director, Bureau of Biologics, FDA", [], (.fact "be either a product licensed under Section 351 of the Public Health Service Act, 42 U.S.C. § 262, for such purpose or one specifically approved by the Director, Bureau of Biologics, FDA"), .review, 37212⟩,
  -- (D) If there is no suitable licensed antigen, a full description of the antigen to be used should be provided to the institutional review board established pursuant to 105 CMR135.250(A), which should be convinced of the safety of the antigen preparation and be assured that the donor will not be harmed as a result of the procedure.
  ⟨.procedure, "a full description of the antigen to be used", (.fact "If there is no suitable licensed antigen"), .no, "be provided to the institutional review board established pursuant to 105 CMR135.250(A), which should be convinced of the safety of the antigen preparation and be assured that the donor will not be harmed as a result of the procedure", [], (.fact "be provided to the institutional review board established pursuant to 105 CMR135.250(A), which should be convinced of the safety of the antigen preparation and be assured that the donor will not be harmed as a result of the procedure"), .review, 37213⟩,
  -- All antigens should be sterile, or when viable antigens are used should be free of all other infectious agents, as determined by appropriate test before use.
  ⟨.procedure, "All antigens", (.fact "when viable antigens are used should be free of all other infectious agents, as determined by appropriate test before use"), .no, "be sterile, or", [], (.fact "be sterile, or"), .review, 37214⟩,
  -- (E) Schedules for administration of antigen, criteria for acceptability of plasma, and anticipated results with suitable standards by the assay to be used shall be made available to the institutional review board established pursuant to 105 CMR 135.250(A) before the procedure is begun.
  ⟨.duty, "Schedules for administration of antigen, criteria for acceptability of plasma, and anticipated results with suitable standards by the assay to be used", .yes, .no, "be made available to the institutional review board established pursuant to 105 CMR 135.250(A) before the procedure is begun", [], (.fact "be made available to the institutional review board established pursuant to 105 CMR 135.250(A) before the procedure is begun"), .review, 37215⟩,
  -- (F) All records concerning the antigen, the laboratory characteristics of the plasma donor, and the immunization schedule shall be retained by the blood bank for a least five years after the donor retires from the program.
  ⟨.duty, "All records concerning the antigen, the laboratory characteristics of the plasma donor, and the immunization schedule", .yes, .no, "be retained by the blood bank for a least five years after the donor retires from the program", [], (.fact "be retained by the blood bank for a least five years after the donor retires from the program"), .review, 37216⟩,
  -- (G) The selection and administration of human erythrocytes as antigens should be subject to the following additional safeguards:
  ⟨.procedure, "The selection and administration of human erythrocytes as antigens", (.fact "subject to the following additional safeguards"), .no, "be", [], (.fact "be"), .review, 37217⟩,
  -- (1) The erythrocyte donor must meet all the requirements intended for the safety of the recipient that apply to whole blood donors for transfusion.
  ⟨.duty, "The erythrocyte donor", .yes, .no, "meet all the requirements intended for the safety of the recipient that apply to whole blood donors for transfusion", [], (.fact "meet all the requirements intended for the safety of the recipient that apply to whole blood donors for transfusion"), .draft, 37218⟩,
  -- (2) Aliquots of large quantities of freeze-preserved erythrocytes from donors whose blood is considered to carry a minimal risk of transfusion-transmitted diseases should be used when possible.
  ⟨.procedure, "Aliquots of large quantities of freeze-preserved erythrocytes from donors", (.both (.fact "when possible") (.fact "whose blood is considered to carry a minimal risk of transfusion-transmitted diseases")), .no, "be used", [], (.fact "be used"), .review, 37219⟩,
  -- (H) The institutional review board established pursuant to 105 CMR 135.250(A) shall satisfy itself that all appropriate steps have been taken to minimize the likelihood that the cells to be used as antigen will transmit transfusion-transmitted diseases to the potential plasma donor or will result in the production of additional blood group antibodies.
  ⟨.duty, "The institutional review board established pursuant to 105 CMR 135.250(A)", .yes, .no, "satisfy itself that all appropriate steps have been taken to minimize the likelihood that the cells to be used as antigen will transmit transfusion-transmitted diseases to the potential plasma donor or will result in the production of additional blood group antibodies", [], (.fact "satisfy itself that all appropriate steps have been taken to minimize the likelihood that the cells to be used as antigen will transmit transfusion-transmitted diseases to the potential plasma donor or will result in the production of additional blood group antibodies"), .review, 37220⟩,
  -- (I) Immunized women who are to be subject to further immunization should be at least two years past menopause or have been permanently sterilized.
  ⟨.procedure, "Immunized women", (.both (.fact "subject to further immunization") (.fact "who are to be")), .no, "be at least two years past menopause or have been permanently sterilized", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "be at least two years past menopause or have been permanently sterilized"), .review, 37221⟩
]
def art2445 : Article := ⟨2445,"105 CMR 135.250",art2445p0⟩

-- 105 CMR 135.260 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2446p0 : Array Rule := #[
  -- (A) The Commissioner maywaive the applicability to a particular blood bank or transfusion service of one or more of the requirements imposed on that blood bank or transfusion service by 105 CMR 135.000 if the Commissioner finds that:
  ⟨.statement, "", .yes, .no, "(A) The Commissioner maywaive the applicability to a particular blood bank or transfusion service of one or more of the requirements imposed on that blood bank or transfusion service by 105 CMR 135.000 if the Commissioner finds that:", [], (.fact "(A) The Commissioner maywaive the applicability to a particular blood bank or transfusion service of one or more of the requirements imposed on that blood bank or transfusion service by 105 CMR 135.000 if the Commissioner finds that:"), .nonoperative, 37222⟩,
  -- (1) compliance would cause undue hardship;
  ⟨.statement, "", .yes, .no, "(1) compliance would cause undue hardship;", [], (.fact "(1) compliance would cause undue hardship;"), .nonoperative, 37223⟩,
  -- and (2) the blood bank or transfusion service is in substantial compliance with the spirit of the requirement;
  ⟨.statement, "", .yes, .no, "and (2) the blood bank or transfusion service is in substantial compliance with the spirit of the requirement;", [], (.fact "and (2) the blood bank or transfusion service is in substantial compliance with the spirit of the requirement;"), .nonoperative, 37224⟩,
  -- and (3) the blood bank's or transfusion service's non-compliance does not adversely affect the quality of the blood bank.
  ⟨.statement, "", .yes, .no, "and (3) the blood bank's or transfusion service's non-compliance does not adversely affect the quality of the blood bank.", [], (.fact "and (3) the blood bank's or transfusion service's non-compliance does not adversely affect the quality of the blood bank."), .nonoperative, 37225⟩,
  -- (B) The blood bank or transfusion service shall provide to the Commissioner or his/her designee written documentation supporting its request for a waiver.
  ⟨.duty, "The blood bank or transfusion service", .yes, .no, "provide to the Commissioner or his/her designee written documentation supporting its request for a waiver", [], (.fact "provide to the Commissioner or his/her designee written documentation supporting its request for a waiver"), .review, 37226⟩
]
def art2446 : Article := ⟨2446,"105 CMR 135.260",art2446p0⟩

-- 105 CMR 135.400 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2447p0 : Array Rule := #[
  -- A transfusion shall be performed only by:
  ⟨.duty, "A transfusion", .yes, .no, "be performed only by", [], (.fact "be performed only by"), .review, 37227⟩,
  -- (A) A physician; or (B) A registered nurse, registered by the Board of Registration in Nursing under M.G.L. c. 112, § 74, who is specially trained for this duty, provided that a physician shall be available within 15 minutes to respond to any adverse reaction to the transfusion by the recipient.
  ⟨.duty, "A physician; or (B) A registered nurse, registered by the Board of Registration in Nursing under M.G.L. c. 112, § 74", (.both (.fact "provided that a physician") (.fact "who is specially trained for this duty")), .no, "be available within 15 minutes to respond to any adverse reaction to the transfusion by the recipient", [⟨"within 15 minutes",.le,15,1,"minute"⟩], (.both (.fact "be available") (.quantity "elapsed | within 15 minutes to respond to any adverse reaction to the transfusion by the recipient" ⟨"within 15 minutes",.le,15,1,"minute"⟩)), .review, 37228⟩,
  -- (C) Other personnel, approved by the health care facility, who are specially trained for this duty, provided that a physician shall be available within 15 minutes to respond to any adverse reaction to the transfusion by the recipient.
  ⟨.duty, "Other personnel, approved by the health care facility", (.both (.fact "provided that a physician") (.fact "who are specially trained for this duty")), .no, "be available within 15 minutes to respond to any adverse reaction to the transfusion by the recipient", [⟨"within 15 minutes",.le,15,1,"minute"⟩], (.both (.fact "be available") (.quantity "elapsed | within 15 minutes to respond to any adverse reaction to the transfusion by the recipient" ⟨"within 15 minutes",.le,15,1,"minute"⟩)), .review, 37229⟩
]
def art2447 : Article := ⟨2447,"105 CMR 135.400",art2447p0⟩

-- 105 CMR 135.410 https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
def art2448p0 : Array Rule := #[
  -- (A) No transfusion shall be performed outside of a transfusion service within a licensed hospital unless the blood products are obtained through an agreement with a blood bank governed by 105 CMR 135.000 and are administered in one of the following circumstances:
  ⟨.ban, "transfusion", .yes, (.fact "unless the blood products are obtained through an agreement with a blood bank governed by 105 CMR 135.000 and are administered in one of the following circumstances"), "be performed outside of a transfusion service within a licensed hospital", [], (.fact "be performed outside of a transfusion service within a licensed hospital"), .review, 37230⟩,
  -- (1) In an out-patient kidney dialysis facility licensed under 105 CMR 145.000 for dialysis-related purposes.
  ⟨.statement, "", .yes, .no, "(1) In an out-patient kidney dialysis facility licensed under 105 CMR 145.000 for dialysis-related purposes.", [], (.fact "(1) In an out-patient kidney dialysis facility licensed under 105 CMR 145.000 for dialysis-related purposes."), .nonoperative, 37231⟩,
  -- (2) In dialysis-related treatment of a home dialysis patient, providing there is documentation that the dialysis helper has been adequately trained in transfusion practices and precautions.
  ⟨.statement, "", .yes, .no, "(2) In dialysis-related treatment of a home dialysis patient, providing there is documentation that the dialysis helper has been adequately trained in transfusion practices and precautions.", [], (.fact "(2) In dialysis-related treatment of a home dialysis patient, providing there is documentation that the dialysis helper has been adequately trained in transfusion practices and precautions."), .nonoperative, 37232⟩,
  -- (3) In the home treatment of hemophilia.
  ⟨.statement, "", .yes, .no, "(3) In the home treatment of hemophilia.", [], (.fact "(3) In the home treatment of hemophilia."), .nonoperative, 37233⟩,
  -- (4) In other unusual circumstances, to protect patient health or safety, as deemed necessary by a blood bank director, providing that:
  ⟨.statement, "", .yes, .no, "(4) In other unusual circumstances, to protect patient health or safety, as deemed necessary by a blood bank director, providing that:", [], (.fact "(4) In other unusual circumstances, to protect patient health or safety, as deemed necessary by a blood bank director, providing that:"), .nonoperative, 37234⟩,
  -- (a) the blood bank director reviews and approves the procedures being used to accomplish the transfusion;
  ⟨.statement, "", .yes, .no, "(a) the blood bank director reviews and approves the procedures being used to accomplish the transfusion;", [], (.fact "(a) the blood bank director reviews and approves the procedures being used to accomplish the transfusion;"), .nonoperative, 37235⟩,
  -- and (b) the physicianorderingthe transfusion is responsible for the administration of the blood or blood product to the patient.
  ⟨.statement, "", .yes, .no, "and (b) the physicianorderingthe transfusion is responsible for the administration of the blood or blood product to the patient.", [], (.fact "and (b) the physicianorderingthe transfusion is responsible for the administration of the blood or blood product to the patient."), .nonoperative, 37236⟩,
  -- (5) In a health care facility or service setting (other than a hospital) licensed by the Department, under agreement witha blood bank and if authorized by the relevant health care facility or service setting licensure regulations.
  ⟨.statement, "", .yes, .no, "(5) In a health care facility or service setting (other than a hospital) licensed by the Department, under agreement witha blood bank and if authorized by the relevant health care facility or service setting licensure regulations.", [], (.fact "(5) In a health care facility or service setting (other than a hospital) licensed by the Department, under agreement witha blood bank and if authorized by the relevant health care facility or service setting licensure regulations."), .nonoperative, 37237⟩,
  -- (B) The transport and transfusion of blood or blood products in accordance with 106 CMR 135.410(A) shall be performed in accordance with 105 CMR 135.000 and if, in addition, informed consent is obtained from the patient.
  ⟨.duty, "The transport and transfusion of blood or blood products in accordance with 106 CMR 135.410(A)", (.fact "if, in addition, informed consent is obtained from the patient"), .no, "be performed in accordance with 105 CMR 135.000 and", [], (.fact "be performed in accordance with 105 CMR 135.000 and"), .review, 37238⟩,
  -- REGULATORY AUTHORITY 105 CMR 135.000: M.G.L. c. 111, §§ 3, 51 through 56 and 184B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 135.000: M.G.L. c. 111, §§ 3, 51 through 56 and 184B.", [], (.fact "REGULATORY AUTHORITY 105 CMR 135.000: M.G.L. c. 111, §§ 3, 51 through 56 and 184B."), .nonoperative, 37239⟩
]
def art2448 : Article := ⟨2448,"105 CMR 135.410",art2448p0⟩

-- 105 CMR 140.001 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2449p0 : Array Rule := #[
  -- 105 CMR 140.000 sets forth standards for the maintenance and operation of clinics.
  ⟨.purpose, "105 CMR 140.000", .yes, .no, "standards for the maintenance and operation of clinics", [], (.fact "standards for the maintenance and operation of clinics"), .review, 37240⟩
]
def art2449 : Article := ⟨2449,"105 CMR 140.001",art2449p0⟩

-- 105 CMR 140.010 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2450p0 : Array Rule := #[
  -- 105 CMR 140.000 applies to every clinic subject to licensure under M.G.L. c. 111, §§ 51 through 56, including any satellites of a licensed clinic that are not independently licensed.
  ⟨.scope, "105 CMR 140.000", (.fact "subject to licensure under M.G.L. c. 111, §§ 51 through 56, including any satellites of a licensed clinic that are not independently licensed"), .no, "every clinic", [], (.fact "every clinic"), .review, 37241⟩
]
def art2450 : Article := ⟨2450,"105 CMR 140.010",art2450p0⟩

-- 105 CMR 140.020 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2451p0 : Array Rule := #[
  -- The following terms as used in 105 CMR 140.000 shall be interpreted as follows, unless the context or subject matter clearly requires a different interpretation: Ambulatory Surgery Center (ASC).
  ⟨.duty, "The following terms as used in 105 CMR 140.000", .yes, (.fact "unless the context or subject matter clearly requires a different interpretation: Ambulatory Surgery Center (ASC)"), "be interpreted as follows", [], (.fact "be interpreted as follows"), .review, 37242⟩,
  -- An entity subject to licensure or licensed under M.G.L. c. 111, § 51 and 105 CMR 140.000 to provide surgical services.
  ⟨.statement, "", .yes, .no, "An entity subject to licensure or licensed under M.G.L. c. 111, § 51 and 105 CMR 140.000 to provide surgical services.", [], (.fact "An entity subject to licensure or licensed under M.G.L. c. 111, § 51 and 105 CMR 140.000 to provide surgical services."), .nonoperative, 37243⟩,
  -- Birth Center. A home-like facility where births expected to be low risk are planned to occur following uncomplicated pregnancy.
  ⟨.definition, "Birth Center", (.fact "where births expected to be low risk are planned to occur following uncomplicated pregnancy"), .no, "A home-like facility", [], (.fact "A home-like facility"), .review, 37244⟩,
  -- Birth Center Services. Professional midwifery services provided to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or familypractitioners.
  ⟨.statement, "", .yes, .no, "Birth Center Services. Professional midwifery services provided to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or familypractitioners.", [], (.fact "Birth Center Services. Professional midwifery services provided to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or familypractitioners."), .nonoperative, 37245⟩,
  -- Birth center services are provided in a free standing facility.
  ⟨.statement, "", .yes, .no, "Birth center services are provided in a free standing facility.", [], (.fact "Birth center services are provided in a free standing facility."), .nonoperative, 37246⟩,
  -- Certified Nurse Midwife. An individual authorized by the Board of Registration in Nursing under M.G.L. c. 112, § 80C and authorized to practice as a nurse-midwife pursuant to 244 CMR 4.00: Advanced Practice Registered Nursing.
  ⟨.definition, "Certified Nurse Midwife", .yes, .no, "An individual authorized by the Board of Registration in Nursing under M.G.L. c. 112, § 80C and authorized to practice as a nurse-midwife pursuant to 244 CMR 4.00: Advanced Practice Registered Nursing", [], (.fact "An individual authorized by the Board of Registration in Nursing under M.G.L. c. 112, § 80C and authorized to practice as a nurse-midwife pursuant to 244 CMR 4.00: Advanced Practice Registered Nursing"), .review, 37247⟩,
  -- CLIA. Clinical Laboratories Improvements Amendments and its implementing regulations set forth in 42 CFR 493.
  ⟨.statement, "", .yes, .no, "CLIA. Clinical Laboratories Improvements Amendments and its implementing regulations set forth in 42 CFR 493.", [], (.fact "CLIA. Clinical Laboratories Improvements Amendments and its implementing regulations set forth in 42 CFR 493."), .nonoperative, 37248⟩,
  -- Clinic. Any entity, however organized, whether conducted for profit or not for profit, is advertised, announced, established, or maintained for the purpose of providing ambulatory medical, surgical, dental, physical rehabilitation, or mental health services.
  ⟨.definition, "Clinic", .yes, .no, "Any entity, however organized, whether conducted for profit or not for profit, is advertised, announced, established, or maintained for the purpose of providing ambulatory medical, surgical, dental, physical rehabilitation, or mental health services", [], (.fact "Any entity, however organized, whether conducted for profit or not for profit, is advertised, announced, established, or maintained for the purpose of providing ambulatory medical, surgical, dental, physical rehabilitation, or mental health services"), .review, 37249⟩,
  -- In addition, clinic shall include any entity, however organized, whether conducted for profit or not for profit, advertised, announced, established, or maintained under a name includes the word clinic, "dispensary", or "institute", and suggests that ambulatory medical, surgical, dental, physical rehabilitation, or mental health services are rendered.
  ⟨.inclusion, "In addition, clinic", .yes, .no, "any entity, however organized, whether conducted for profit or not for profit, advertised, announced, established, or maintained under a name includes the word clinic, \"dispensary\", or \"institute\", and suggests that ambulatory medical, surgical, dental, physical rehabilitation, or mental health services are rendered", [], (.fact "any entity, however organized, whether conducted for profit or not for profit, advertised, announced, established, or maintained under a name includes the word clinic, \"dispensary\", or \"institute\", and suggests that ambulatory medical, surgical, dental, physical rehabilitation, or mental health services are rendered"), .review, 37250⟩,
  -- With respect to any entity is not advertised, announced, established, or maintained under one of the names in the preceding sentence, Clinic shall not include a medical office building, or one or more practitioners engaged in a solo or group practice, whether conducted for profit or not for profit, and however organized, so long as such practice is wholly owned and controlled by one or more of the practitioners so associated, or, in the case of a not for profit organization, its only members are one or more of the practitioners so associated or a clinic established solely to provide service to employees or students of such corporation or institution.
  ⟨.ban, "With respect to any entity is not advertised, announced, established, or maintained under one of the names in the preceding sentence, Clinic", .yes, .no, "include a medical office building, or one or more practitioners engaged in a solo or group practice, whether conducted for profit or not for profit, and however organized, so long as such practice is wholly owned and controlled by one or more of the practitioners so associated, or, in the case of a not for profit organization, its only members are one or more of the practitioners so associated or a clinic established solely to provide service to employees or students of such corporation or institution", [], (.fact "include a medical office building, or one or more practitioners engaged in a solo or group practice, whether conducted for profit or not for profit, and however organized, so long as such practice is wholly owned and controlled by one or more of the practitioners so associated, or, in the case of a not for profit organization, its only members are one or more of the practitioners so associated or a clinic established solely to provide service to employees or students of such corporation or institution"), .review, 37251⟩,
  -- Notwithstanding the foregoing, Clinic shall include anyentity certified or has applied for certification as an ambulatorysurgerycenter by the Centers for Medicare and Medicaid Services for participation in the Medicare program.
  ⟨.inclusion, "Clinic", (.fact "Notwithstanding the foregoing"), .no, "anyentity certified or has applied for certification as an ambulatorysurgerycenter by the Centers for Medicare and Medicaid Services for participation in the Medicare program", [], (.fact "anyentity certified or has applied for certification as an ambulatorysurgerycenter by the Centers for Medicare and Medicaid Services for participation in the Medicare program"), .review, 37252⟩,
  -- No matter how the clinic is named, clinic shall not include a clinic conducted by a hospital licensed under M.G.L. c. 111, § 51 or by the federal government, or the commonwealth.
  ⟨.ban, "No matter how the clinic is named, clinic", .yes, .no, "include a clinic conducted by a hospital licensed under M.G.L. c. 111, § 51 or by the federal government, or the commonwealth", [], (.fact "include a clinic conducted by a hospital licensed under M.G.L. c. 111, § 51 or by the federal government, or the commonwealth"), .review, 37253⟩,
  -- Clinic shall not include dental clinics operated by local schools and health departments for the sole purpose of providing education and dental hygiene services, including routine examinations, cleaning and topical fluoride applications.
  ⟨.ban, "Clinic", .yes, .no, "include dental clinics operated by local schools and health departments for the sole purpose of providing education and dental hygiene services, including routine examinations, cleaning and topical fluoride applications", [], (.fact "include dental clinics operated by local schools and health departments for the sole purpose of providing education and dental hygiene services, including routine examinations, cleaning and topical fluoride applications"), .review, 37254⟩,
  -- Clinic shall not include ad hoc health promotion and screening programs.
  ⟨.ban, "Clinic", .yes, .no, "include ad hoc health promotion and screening programs", [], (.fact "include ad hoc health promotion and screening programs"), .review, 37255⟩,
  -- Clinic Pharmacy. A pharmacy not registered as a retail drug business pursuant to M.G.L. c. 112, § 39 and which is maintained and operated by a clinic.
  ⟨.definition, "Clinic Pharmacy", .yes, .no, "A pharmacy not registered as a retail drug business pursuant to M.G.L. c. 112, § 39 and which is maintained and operated by a clinic", [], (.fact "A pharmacy not registered as a retail drug business pursuant to M.G.L. c. 112, § 39 and which is maintained and operated by a clinic"), .review, 37256⟩,
  -- Clinical Laboratory Services. The biological, serological, chemical, immunohematological, cytological, pathological, or other examinations of materials derived from a human body.
  ⟨.definition, "Clinical Laboratory Services", .yes, .no, "The biological, serological, chemical, immunohematological, cytological, pathological, or other examinations of materials derived from a human body", [], (.fact "The biological, serological, chemical, immunohematological, cytological, pathological, or other examinations of materials derived from a human body"), .review, 37257⟩,
  -- Commissioner. The Commissioner of the Massachusetts Department of Public Health or his or her designee.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of the Massachusetts Department of Public Health or his or her designee", [], (.fact "The Commissioner of the Massachusetts Department of Public Health or his or her designee"), .review, 37258⟩,
  -- Dentist. An individual registered by the Board of Registration in Dentistry under M.G.L. c. 112, § 45.
  ⟨.definition, "Dentist", .yes, .no, "An individual registered by the Board of Registration in Dentistry under M.G.L. c. 112, § 45", [], (.fact "An individual registered by the Board of Registration in Dentistry under M.G.L. c. 112, § 45"), .review, 37259⟩,
  -- Department. The Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "The Massachusetts Department of Public Health", [], (.fact "The Massachusetts Department of Public Health"), .review, 37260⟩,
  -- Diagnostic Radiology. The use of ionizing radiation or ultrasonic procedures for diagnostic purposes only.
  ⟨.definition, "Diagnostic Radiology", .yes, .no, "The use of ionizing radiation or ultrasonic procedures for diagnostic purposes only", [], (.fact "The use of ionizing radiation or ultrasonic procedures for diagnostic purposes only"), .review, 37261⟩,
  -- Host Site. The location off the premises of the clinic where a clinic provides mobile services.
  ⟨.definition, "Host Site", (.fact "where a clinic provides mobile services"), .no, "The location off the premises of the clinic", [], (.fact "The location off the premises of the clinic"), .review, 37262⟩,
  -- Licensee. Any person holding a license to operate a clinic.
  ⟨.definition, "Licensee", .yes, .no, "Any person holding a license to operate a clinic", [], (.fact "Any person holding a license to operate a clinic"), .review, 37263⟩,
  -- In the case of a licensee that is not a natural person, Licensee shall also mean any shareholder owning 5% or more of any class of the outstanding stock of a privately-held corporation;
  ⟨.duty, "Licensee", (.fact "In the case of a licensee that is not a natural person"), .no, "also mean any shareholder owning 5% or more of any class of the outstanding stock of a privately-held corporation", [], (.fact "also mean any shareholder owning 5% or more of any class of the outstanding stock of a privately-held corporation"), .review, 37264⟩,
  -- any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;
  ⟨.statement, "", .yes, .no, "any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;", [], (.fact "any limited partner owning 5% or more of the partnership interests and any general partner of a partnership licensee;"), .nonoperative, 37265⟩
]
def art2451p1 : Array Rule := #[
  -- anytrustee of anytrust licensee; any sole proprietor of any licensee that is a sole proprietorship;
  ⟨.statement, "", .yes, .no, "anytrustee of anytrust licensee; any sole proprietor of any licensee that is a sole proprietorship;", [], (.fact "anytrustee of anytrust licensee; any sole proprietor of any licensee that is a sole proprietorship;"), .nonoperative, 37266⟩,
  -- any mortgagee in possession; and any executor or administrator of an estate of a licensee.
  ⟨.statement, "", .yes, .no, "any mortgagee in possession; and any executor or administrator of an estate of a licensee.", [], (.fact "any mortgagee in possession; and any executor or administrator of an estate of a licensee."), .nonoperative, 37267⟩,
  -- Mental Health. Any condition pertaining to mental health as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders.
  ⟨.definition, "Mental Health", .yes, .no, "Any condition pertaining to mental health as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "Any condition pertaining to mental health as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 37268⟩,
  -- Mental Health Outreach Program. A mental health program, which mayinclude treatment of co- occurring substance use disorder treatment, delivered off the premises of a clinic or any of its satellite clinics that provides services in patients’ homes or other community environments, including practitioners’ offices or community health centers defined as free-standing or hospital licensed community health centers licensed by the Department pursuant to M.G.L. c. 111, § 51.
  ⟨.definition, "Mental Health Outreach Program", .yes, .no, "A mental health program, which mayinclude treatment of co- occurring substance use disorder treatment, delivered off the premises of a clinic or any of its satellite clinics that provides services in patients’ homes or other community environments, including practitioners’ offices or community health centers defined as free-standing or hospital licensed community health centers licensed by the Department pursuant to M.G.L. c. 111, § 51", [], (.fact "A mental health program, which mayinclude treatment of co- occurring substance use disorder treatment, delivered off the premises of a clinic or any of its satellite clinics that provides services in patients’ homes or other community environments, including practitioners’ offices or community health centers defined as free-standing or hospital licensed community health centers licensed by the Department pursuant to M.G.L. c. 111, § 51"), .review, 37269⟩,
  -- For the purposes of 105 CMR 140.000, outreach services do not include patient visits to a practitioner’s home or office.
  ⟨.exclusion, "For the purposes of 105 CMR 140.000, outreach services", .yes, .no, "patient visits to a practitioner’s home or office", [], (.fact "patient visits to a practitioner’s home or office"), .review, 37270⟩,
  -- Mobile Unit. A specially equipped, self-contained vehicle that may be driven, moved, towed or transported from one location to another, such as a van or trailer.
  ⟨.permission, "Mobile Unit. A specially equipped, self-contained vehicle", (.fact "that"), .no, "be driven, moved, towed or transported from one location to another, such as a van or trailer", [], (.fact "be driven, moved, towed or transported from one location to another, such as a van or trailer"), .review, 37271⟩,
  -- Mobile/Portable Unit. A mobile unit from which, from time to time, equipment and supplies may be removed to offer services at a location outside the mobile unit at which the clinic will provide licensed services.
  ⟨.permission, "Mobile/Portable Unit. A mobile unit from", (.fact "which, from time to time, equipment and supplies"), .no, "be removed to offer services at a location outside the mobile unit at which the clinic will provide licensed services", [], (.fact "be removed to offer services at a location outside the mobile unit at which the clinic will provide licensed services"), .review, 37272⟩,
  -- A Mobile/Portable Unit shall not mean a satellite of the clinic.
  ⟨.construction, "A Mobile/Portable Unit", .yes, .no, "mean a satellite of the clinic", [], (.fact "mean a satellite of the clinic"), .review, 37273⟩,
  -- Notice of Intent Form. A form prescribed bythe Department through which an applicant notifies the Department of its intent to acquire a clinic and/or to apply for a license to operate a clinic.
  ⟨.definition, "Notice of Intent Form", .yes, .no, "A form prescribed bythe Department through which an applicant notifies the Department of its intent to acquire a clinic and/or to apply for a license to operate a clinic", [], (.fact "A form prescribed bythe Department through which an applicant notifies the Department of its intent to acquire a clinic and/or to apply for a license to operate a clinic"), .review, 37274⟩,
  -- Nurse Practitioner. A registered nurse who holds authorization in advanced nursing practice as a nurse practitioner under M.G.L. c. 112, § 80B.
  ⟨.definition, "Nurse Practitioner", .yes, .no, "A registered nurse who holds authorization in advanced nursing practice as a nurse practitioner under M.G.L. c. 112, § 80B", [], (.fact "A registered nurse who holds authorization in advanced nursing practice as a nurse practitioner under M.G.L. c. 112, § 80B"), .review, 37275⟩,
  -- Nutritionist. A person who has an M.S. in public health nutrition, community nutrition, or human nutrition, from an accredited institution or who has a B.S. and is registered by the American Dietetic Association.
  ⟨.definition, "Nutritionist", .yes, .no, "A person who has an M.S. in public health nutrition, community nutrition, or human nutrition, from an accredited institution or who has a B.S. and is registered by the American Dietetic Association", [], (.fact "A person who has an M.S. in public health nutrition, community nutrition, or human nutrition, from an accredited institution or who has a B.S. and is registered by the American Dietetic Association"), .review, 37276⟩,
  -- Physician. An individual registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2 as a qualified physician.
  ⟨.definition, "Physician", .yes, .no, "An individual registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2 as a qualified physician", [], (.fact "An individual registered by the Board of Registration in Medicine under M.G.L. c. 112, § 2 as a qualified physician"), .review, 37277⟩,
  -- Physician Assistant. A person who meets the requirements for registration set forth in M.G.L. c. 112, § 9I and who may provide medical services appropriate to his or her training, experience and skills under the supervision of a registered physician.
  ⟨.permission, "Physician Assistant. A person", (.fact "who meets the requirements for registration set forth in M.G.L. c. 112, § 9I and who"), .no, "provide medical services appropriate to his or her training, experience and skills under the supervision of a registered physician", [], (.fact "provide medical services appropriate to his or her training, experience and skills under the supervision of a registered physician"), .review, 37278⟩,
  -- Podiatrist. An individual registered by the Board of Registration in Podiatry under M.G.L. c. 112, § 16.
  ⟨.definition, "Podiatrist", .yes, .no, "An individual registered by the Board of Registration in Podiatry under M.G.L. c. 112, § 16", [], (.fact "An individual registered by the Board of Registration in Podiatry under M.G.L. c. 112, § 16"), .review, 37279⟩,
  -- Point-of-care Testing. The analysis of clinical specimens at the site of patient care, in order to provide immediate results to the health care provider.
  ⟨.definition, "Point-of-care Testing", .yes, .no, "The analysis of clinical specimens at the site of patient care, in order to provide immediate results to the health care provider", [], (.fact "The analysis of clinical specimens at the site of patient care, in order to provide immediate results to the health care provider"), .review, 37280⟩,
  -- Examples of point-of-care tests include blood glucose tests, urine strip tests and other tests that do not require submission of the specimens to an outside laboratory.
  ⟨.inclusion, "Examples of point-of-care tests", .yes, .no, "blood glucose tests, urine strip tests and other tests that do not require submission of the specimens to an outside laboratory", [], (.fact "blood glucose tests, urine strip tests and other tests that do not require submission of the specimens to an outside laboratory"), .review, 37281⟩,
  -- Portable Unit. A vehicle that only transports equipment, supplies and/or personnel to a host site location at which the clinic will provide licensed services.
  ⟨.definition, "Portable Unit", .yes, .no, "A vehicle that only transports equipment, supplies and/or personnel to a host site location at which the clinic will provide licensed services", [], (.fact "A vehicle that only transports equipment, supplies and/or personnel to a host site location at which the clinic will provide licensed services"), .review, 37282⟩,
  -- A Portable Unit may be an extension/addition of services provided by a clinic with an existing licensed physical site, an addition/extension of services provided by a mobile unit, or a clinic that is exclusively portable, with no licensed physical site or mobile unit in which services are provided.
  ⟨.permission, "A Portable Unit", .yes, .no, "be an extension/addition of services provided by a clinic with an existing licensed physical site, an addition/extension of services provided by a mobile unit, or a clinic that is exclusively portable, with no licensed physical site or mobile unit in which services are provided", [], (.fact "be an extension/addition of services provided by a clinic with an existing licensed physical site, an addition/extension of services provided by a mobile unit, or a clinic that is exclusively portable, with no licensed physical site or mobile unit in which services are provided"), .review, 37283⟩,
  -- Practice. An enterprise involvingthe diagnosis or treatment of medical, surgical, dental, physical rehabilitation, or mental health problems.
  ⟨.definition, "Practice", .yes, .no, "An enterprise involvingthe diagnosis or treatment of medical, surgical, dental, physical rehabilitation, or mental health problems", [], (.fact "An enterprise involvingthe diagnosis or treatment of medical, surgical, dental, physical rehabilitation, or mental health problems"), .review, 37284⟩,
  -- The supervision and direction of clinical staff, the assignment of patients to practitioners or other clinical staff, and the maintenance of patient records shall be deemed to be part of a practice.
  ⟨.construction, "The supervision and direction of clinical staff, the assignment of patients to practitioners or other clinical staff, and the maintenance of patient records", .yes, .no, "shall be deemed to be part of a practice", [], (.fact "shall be deemed to be part of a practice"), .review, 37285⟩,
  -- Billing and collection services, rental of space and rental of equipment shall also be considered part of a practice;
  ⟨.duty, "Billing and collection services, rental of space and rental of equipment", .yes, .no, "also be considered part of a practice", [], (.fact "also be considered part of a practice"), .review, 37286⟩,
  -- however, the provision by a nonpractitioner of any one of these services to practitioner(s) shall not by itself mean such nonpractitioner shares in the control of the practice.
  ⟨.ban, "however, the provision by a nonpractitioner of any one of these services to practitioner(s)", .yes, .no, "by itself mean such nonpractitioner shares in the control of the practice", [], (.fact "by itself mean such nonpractitioner shares in the control of the practice"), .review, 37287⟩,
  -- Practitioner. Any individual who holds a license, registration or authorization pursuant to M.G.L. c. 112 that authorizes the individual to diagnose and treat medical, surgical, dental, physical rehabilitation, or mental health problems within the scope of practice for his or her profession.
  ⟨.definition, "Practitioner", .yes, .no, "Any individual who holds a license, registration or authorization pursuant to M.G.L. c. 112 that authorizes the individual to diagnose and treat medical, surgical, dental, physical rehabilitation, or mental health problems within the scope of practice for his or her profession", [], (.fact "Any individual who holds a license, registration or authorization pursuant to M.G.L. c. 112 that authorizes the individual to diagnose and treat medical, surgical, dental, physical rehabilitation, or mental health problems within the scope of practice for his or her profession"), .review, 37288⟩,
  -- Primary Care Provider. A health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice.
  ⟨.definition, "Primary Care Provider", .yes, .no, "A health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice", [], (.fact "A health care professional qualified to provide general medical care for common health care problems, who supervises, coordinates, prescribes or otherwise provides or proposes health care services, initiates referrals for specialist care and maintains continuity of care within the scope of practice"), .review, 37289⟩
]
def art2451p2 : Array Rule := #[
  -- Psychiatric Day Treatment Program.
  ⟨.statement, "", .yes, .no, "Psychiatric Day Treatment Program.", [], (.fact "Psychiatric Day Treatment Program."), .nonoperative, 37290⟩,
  -- A specialized mental health program providing a planned combination of diagnostic, treatment, and rehabilitative services to individuals seekingtreatment for mental health conditions, which may include co-occurring substance use disorder, who need more active or inclusive treatment than is typically available through a weekly visit to a mental health center or hospital outpatient department, but who do not need full-time hospitalization or institutionalization.
  ⟨.permission, "A specialized mental health program providing a planned combination of diagnostic, treatment, and rehabilitative services to individuals seekingtreatment for mental health conditions", (.fact "which"), .no, "include co-occurring substance use disorder, who need more active or inclusive treatment than is typically available through a weekly visit to a mental health center or hospital outpatient department, but who do not need full-time hospitalization or institutionalization", [], (.fact "include co-occurring substance use disorder, who need more active or inclusive treatment than is typically available through a weekly visit to a mental health center or hospital outpatient department, but who do not need full-time hospitalization or institutionalization"), .review, 37291⟩,
  -- Such a program utilizes multiple, intensive, and focused activities in a supportive environment to enable such persons to acquire more realistic, skillful, and effective behavior patterns, attitudes, and skills to support sustained independent functioning in the community.
  ⟨.statement, "", .yes, .no, "Such a program utilizes multiple, intensive, and focused activities in a supportive environment to enable such persons to acquire more realistic, skillful, and effective behavior patterns, attitudes, and skills to support sustained independent functioning in the community.", [], (.fact "Such a program utilizes multiple, intensive, and focused activities in a supportive environment to enable such persons to acquire more realistic, skillful, and effective behavior patterns, attitudes, and skills to support sustained independent functioning in the community."), .nonoperative, 37292⟩,
  -- A clinic may provide psychiatric day treatment services only if it is licensed to provide mental health services.
  ⟨.permission, "A clinic", (.fact "only if it is licensed to provide mental health services"), .no, "provide psychiatric day treatment services", [], (.fact "provide psychiatric day treatment services"), .review, 37293⟩,
  -- Registered Nurse. An individual registered under M.G.L. c. 112, § 74.
  ⟨.definition, "Registered Nurse", .yes, .no, "An individual registered under M.G.L. c. 112, § 74", [], (.fact "An individual registered under M.G.L. c. 112, § 74"), .review, 37294⟩,
  -- Registered Pharmacist. An individual registered by the Board of Registration in Pharmacy pursuant to M.G.L. c. 112, § 24.
  ⟨.definition, "Registered Pharmacist", .yes, .no, "An individual registered by the Board of Registration in Pharmacy pursuant to M.G.L. c. 112, § 24", [], (.fact "An individual registered by the Board of Registration in Pharmacy pursuant to M.G.L. c. 112, § 24"), .review, 37295⟩,
  -- Satellite Clinic. A clinic operation off the premises of a clinic at which health services are provided, other than a mobile service.
  ⟨.definition, "Satellite Clinic", .yes, (.fact "other than a mobile service"), "A clinic operation off the premises of a clinic at which health services are provided", [], (.fact "A clinic operation off the premises of a clinic at which health services are provided"), .review, 37296⟩,
  -- A Mental Health Outreach Program as defined in 105 CMR 140.020 shall not be considered a satellite clinic.
  ⟨.construction, "A Mental Health Outreach Program as defined in 105 CMR 140.020", .yes, .no, "be considered a satellite clinic", [], (.fact "be considered a satellite clinic"), .review, 37297⟩,
  -- Social Worker. An individual who is currentlylicensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker.
  ⟨.definition, "Social Worker", .yes, .no, "An individual who is currentlylicensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker", [], (.fact "An individual who is currentlylicensed to practice social work in Massachusetts pursuant to M.G.L. c. 112, § 131 under the licensure categories of Licensed Independent Practitioner of Clinical Social Work, or Licensed Certified Social Worker"), .review, 37298⟩,
  -- Solo or Group Practice. The primary enterprise of the practitioner(s) as identified with the practitioner’s licensing authority.
  ⟨.definition, "Solo or Group Practice", .yes, .no, "The primary enterprise of the practitioner(s) as identified with the practitioner’s licensing authority", [], (.fact "The primary enterprise of the practitioner(s) as identified with the practitioner’s licensing authority"), .review, 37299⟩,
  -- Specific Service. Any one of the following:
  ⟨.definition, "Specific Service", .yes, .no, "Any one of the following", [], (.fact "Any one of the following"), .review, 37300⟩,
  -- (1) Surgical Service. A service providing diagnosis or care through endoscopic procedures, or operative procedures requiring regional or general anesthesia.
  ⟨.statement, "", .yes, .no, "(1) Surgical Service. A service providing diagnosis or care through endoscopic procedures, or operative procedures requiring regional or general anesthesia.", [], (.fact "(1) Surgical Service. A service providing diagnosis or care through endoscopic procedures, or operative procedures requiring regional or general anesthesia."), .nonoperative, 37301⟩,
  -- (2) Dental Service. A service providing oral diagnostic, maintenance, preventive and restorative care and treatment to relieve dental pain and infection.
  ⟨.statement, "", .yes, .no, "(2) Dental Service. A service providing oral diagnostic, maintenance, preventive and restorative care and treatment to relieve dental pain and infection.", [], (.fact "(2) Dental Service. A service providing oral diagnostic, maintenance, preventive and restorative care and treatment to relieve dental pain and infection."), .nonoperative, 37302⟩,
  -- (3) Physical Rehabilitation Service.
  ⟨.statement, "", .yes, .no, "(3) Physical Rehabilitation Service.", [], (.fact "(3) Physical Rehabilitation Service."), .nonoperative, 37303⟩,
  -- A service that provides physical restoration to physically handicapped and disabled persons through such therapies as physical therapy, occupational therapy and speech therapy.
  ⟨.statement, "", .yes, .no, "A service that provides physical restoration to physically handicapped and disabled persons through such therapies as physical therapy, occupational therapy and speech therapy.", [], (.fact "A service that provides physical restoration to physically handicapped and disabled persons through such therapies as physical therapy, occupational therapy and speech therapy."), .nonoperative, 37304⟩,
  -- (4) Mental Health Service. A separate, identifiable service providing diagnosis and treatment to individuals seeking treatment for mental health conditions, which may integrate treatment for co-occurring substance use disorder, and their families.
  ⟨.permission, "Mental Health Service. A separate, identifiable service providing diagnosis and treatment to individuals seeking treatment for mental health conditions", (.fact "which"), .no, "integrate treatment for co-occurring substance use disorder, and their families", [], (.fact "integrate treatment for co-occurring substance use disorder, and their families"), .review, 37305⟩,
  -- (5) Medical Service. A service providing diagnosis or treatment of illness or other medical services that are distinct from the services provided under 105 CMR 140.020: Specific Service(1) through (9).
  ⟨.statement, "", .yes, .no, "(5) Medical Service. A service providing diagnosis or treatment of illness or other medical services that are distinct from the services provided under 105 CMR 140.020: Specific Service(1) through (9).", [], (.fact "(5) Medical Service. A service providing diagnosis or treatment of illness or other medical services that are distinct from the services provided under 105 CMR 140.020: Specific Service(1) through (9)."), .nonoperative, 37306⟩,
  -- (6) Mobile Service. A service providing diagnostic or treatment services through a mobile unit, a portable unit or a mobile/portable unit.
  ⟨.statement, "", .yes, .no, "(6) Mobile Service. A service providing diagnostic or treatment services through a mobile unit, a portable unit or a mobile/portable unit.", [], (.fact "(6) Mobile Service. A service providing diagnostic or treatment services through a mobile unit, a portable unit or a mobile/portable unit."), .nonoperative, 37307⟩,
  -- (7) Substance Use Disorder Treatment Service.
  ⟨.statement, "", .yes, .no, "(7) Substance Use Disorder Treatment Service.", [], (.fact "(7) Substance Use Disorder Treatment Service."), .nonoperative, 37308⟩,
  -- A separate, identifiable service for individuals seeking treatment for substance use disorders which may integrate treatment for co-occurring mental health conditions.
  ⟨.permission, "A separate, identifiable service for individuals seeking treatment for substance use disorders", (.fact "which"), .no, "integrate treatment for co-occurring mental health conditions", [], (.fact "integrate treatment for co-occurring mental health conditions"), .review, 37309⟩,
  -- (8) Birth Center Service. A service providing professional midwifery services to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or family practitioners.
  ⟨.statement, "", .yes, .no, "(8) Birth Center Service. A service providing professional midwifery services to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or family practitioners.", [], (.fact "(8) Birth Center Service. A service providing professional midwifery services to low risk pregnant persons during pregnancy, birth, and post-partum, and to the infant during the immediate newborn period by nurse-midwives or by obstetricians or family practitioners."), .nonoperative, 37310⟩,
  -- (9) Limited Services. Diagnosis, treatment, management and monitoring of acute and chronic disease, wellness and preventive services of a nature that may be provided within the scope of practice of a nurse practitioner using available facilities and equipment, including shared toilet facilities for point-of-care testing.
  ⟨.permission, "Limited Services. Diagnosis, treatment, management and monitoring of acute and chronic disease, wellness and preventive services of a nature", (.fact "that"), .no, "be provided within the scope of practice of a nurse practitioner using available facilities and equipment, including shared toilet facilities for point-of-care testing", [], (.fact "be provided within the scope of practice of a nurse practitioner using available facilities and equipment, including shared toilet facilities for point-of-care testing"), .review, 37311⟩,
  -- Limited Services shall not mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, or birth center services as defined in 105 CMR 140.020: Specific Service(1) through (8), which require a separate licensure designation.
  ⟨.construction, "Limited Services", .yes, .no, "mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, or birth center services as defined in 105 CMR 140.020: Specific Service(1) through (8), which require a separate licensure designation", [], (.fact "mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, or birth center services as defined in 105 CMR 140.020: Specific Service(1) through (8), which require a separate licensure designation"), .review, 37312⟩,
  -- Substance Use Disorder. Any condition pertaining to substance use disorder as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders.
  ⟨.definition, "Substance Use Disorder", .yes, .no, "Any condition pertaining to substance use disorder as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders", [], (.fact "Any condition pertaining to substance use disorder as defined by the 5th edition of the Diagnostic and Statistical Manual of Mental Disorders"), .review, 37313⟩
]
def art2451p3 : Array Rule := #[
  -- Transfer of Ownership. Includes, but not be limited to, the following transfers:
  ⟨.inclusion, "Transfer of Ownership", .yes, .no, "but not be limited to, the following transfers", [], (.fact "but not be limited to, the following transfers"), .review, 37314⟩,
  -- (1) a transfer of a majority interest in the ownership of a clinic;
  ⟨.statement, "", .yes, .no, "(1) a transfer of a majority interest in the ownership of a clinic;", [], (.fact "(1) a transfer of a majority interest in the ownership of a clinic;"), .nonoperative, 37315⟩,
  -- (2) in the case of a privately-held for-profit corporation, transfer of a majority of any class of the stock thereof;
  ⟨.statement, "", .yes, .no, "(2) in the case of a privately-held for-profit corporation, transfer of a majority of any class of the stock thereof;", [], (.fact "(2) in the case of a privately-held for-profit corporation, transfer of a majority of any class of the stock thereof;"), .nonoperative, 37316⟩,
  -- (3) in the case of a partnership, transfer of a majority of the partnership interest;
  ⟨.statement, "", .yes, .no, "(3) in the case of a partnership, transfer of a majority of the partnership interest;", [], (.fact "(3) in the case of a partnership, transfer of a majority of the partnership interest;"), .nonoperative, 37317⟩,
  -- (4) in the case of a trust, change of the trustee or a majority of trustees;
  ⟨.statement, "", .yes, .no, "(4) in the case of a trust, change of the trustee or a majority of trustees;", [], (.fact "(4) in the case of a trust, change of the trustee or a majority of trustees;"), .nonoperative, 37318⟩,
  -- or (5) in the case of a nonprofit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the clinic.
  ⟨.statement, "", .yes, .no, "or (5) in the case of a nonprofit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the clinic.", [], (.fact "or (5) in the case of a nonprofit corporation, such changes in the corporate membership and/or trustees as the Department determines to constitute a shift in control of the clinic."), .nonoperative, 37319⟩,
  -- Transfer of Ownership also means any change in the ownership interest or structure of the clinic or the clinic’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the clinic.
  ⟨.definition, "Transfer of Ownership also", .yes, .no, "any change in the ownership interest or structure of the clinic or the clinic’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the clinic", [], (.fact "any change in the ownership interest or structure of the clinic or the clinic’s organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the clinic"), .review, 37320⟩,
  -- A transfer of ownership shall also be deemed to have occurred where foreclosure proceedings have been instituted by a mortgagee in possession.
  ⟨.duty, "A transfer of ownership", (.fact "where foreclosure proceedings have been instituted by a mortgagee in possession"), .no, "also be deemed to have occurred", [], (.fact "also be deemed to have occurred"), .draft, 37321⟩,
  -- The Commissioner may, in his or her discretion, determine a proposed transaction does not rise to the level of a transfer of ownership.
  ⟨.permission, "The Commissioner", .yes, .no, "in his or her discretion, determine a proposed transaction does not rise to the level of a transfer of ownership", [], (.fact "in his or her discretion, determine a proposed transaction does not rise to the level of a transfer of ownership"), .review, 37322⟩,
  -- Urgent Care. Delivery of episodic care for the diagnosis, treatment, management or monitoring of acute and chronic disease or injury that is:
  ⟨.statement, "", .yes, .no, "Urgent Care. Delivery of episodic care for the diagnosis, treatment, management or monitoring of acute and chronic disease or injury that is:", [], (.fact "Urgent Care. Delivery of episodic care for the diagnosis, treatment, management or monitoring of acute and chronic disease or injury that is:"), .nonoperative, 37323⟩,
  -- (1) for the treatment of illness or injury that is immediate in nature, but does not require emergency services;
  ⟨.statement, "", .yes, .no, "(1) for the treatment of illness or injury that is immediate in nature, but does not require emergency services;", [], (.fact "(1) for the treatment of illness or injury that is immediate in nature, but does not require emergency services;"), .nonoperative, 37324⟩,
  -- (2) generally provided on a walk-in basis without prior appointment;
  ⟨.statement, "", .yes, .no, "(2) generally provided on a walk-in basis without prior appointment;", [], (.fact "(2) generally provided on a walk-in basis without prior appointment;"), .nonoperative, 37325⟩,
  -- and (3) available to the general public;
  ⟨.statement, "", .yes, .no, "and (3) available to the general public;", [], (.fact "and (3) available to the general public;"), .nonoperative, 37326⟩,
  -- and not intended as the patient’s primary care provider.
  ⟨.statement, "", .yes, .no, "and not intended as the patient’s primary care provider.", [], (.fact "and not intended as the patient’s primary care provider."), .nonoperative, 37327⟩,
  -- Urgent Care shall not mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, birth center services or limited services as defined in 105 CMR 140.020: Specific Service(1) through (9), which require a separate licensure designation;
  ⟨.construction, "Urgent Care", .yes, .no, "mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, birth center services or limited services as defined in 105 CMR 140.020: Specific Service(1) through (9), which require a separate licensure designation", [], (.fact "mean surgical services, dental services, physical rehabilitation services, mental health services, substance use disorder services, birth center services or limited services as defined in 105 CMR 140.020: Specific Service(1) through (9), which require a separate licensure designation"), .review, 37328⟩,
  -- or Emergency Service or Satellite Emergency Facility as defined in 105 CMR 130.020: Hospital Licensure.
  ⟨.definition, "or Emergency Service or Satellite Emergency Facility", .yes, .no, "105 CMR 130.020: Hospital Licensure", [], (.fact "105 CMR 130.020: Hospital Licensure"), .review, 37329⟩
]
def art2451 : Article := ⟨2451,"105 CMR 140.020",((art2451p0 ++ art2451p1) ++ (art2451p2 ++ art2451p3))⟩

-- 105 CMR 140.025 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2452p0 : Array Rule := #[
  -- The Department will consider proposals for special projects for the innovative delivery of clinic services.
  ⟨.procedure, "The Department", .yes, .no, "consider proposals for special projects for the innovative delivery of clinic services", [], (.fact "consider proposals for special projects for the innovative delivery of clinic services"), .review, 37330⟩,
  -- No such proposal shall be implemented without prior written approval of the Department.
  ⟨.ban, "such proposal", .yes, .no, "be implemented without prior written approval of the Department", [], (.fact "be implemented without prior written approval of the Department"), .review, 37331⟩,
  -- The Department may impose conditions on special projects as necessary.
  ⟨.permission, "The Department", .yes, .no, "impose conditions on special projects as necessary", [], (.fact "impose conditions on special projects as necessary"), .draft, 37332⟩
]
def art2452 : Article := ⟨2452,"105 CMR 140.025",art2452p0⟩

-- 105 CMR 140.099 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2453p0 : Array Rule := #[
  -- The Department may waive the applicability to a particular clinic of one or more of the requirements imposed on clinics by 105 CMR 140.000 if:
  ⟨.permission, "The Department", (.fact "if"), .no, "waive the applicability to a particular clinic of one or more of the requirements imposed on clinics by 105 CMR 140.000", [], (.fact "waive the applicability to a particular clinic of one or more of the requirements imposed on clinics by 105 CMR 140.000"), .review, 37333⟩,
  -- (A) the Department finds: (1) compliance would cause undue hardship to the clinic;
  ⟨.statement, "", .yes, .no, "(A) the Department finds: (1) compliance would cause undue hardship to the clinic;", [], (.fact "(A) the Department finds: (1) compliance would cause undue hardship to the clinic;"), .nonoperative, 37334⟩,
  -- (2) the clinic is in substantial compliance with the spirit of the requirement;
  ⟨.statement, "", .yes, .no, "(2) the clinic is in substantial compliance with the spirit of the requirement;", [], (.fact "(2) the clinic is in substantial compliance with the spirit of the requirement;"), .nonoperative, 37335⟩,
  -- and (3) the clinic’s noncompliance does not jeopardize the health or safety of its patients and does not limit the clinic’s capacity to give adequate care.
  ⟨.statement, "", .yes, .no, "and (3) the clinic’s noncompliance does not jeopardize the health or safety of its patients and does not limit the clinic’s capacity to give adequate care.", [], (.fact "and (3) the clinic’s noncompliance does not jeopardize the health or safety of its patients and does not limit the clinic’s capacity to give adequate care."), .nonoperative, 37336⟩,
  -- (B) the clinic provides to the Department written documentation supporting its request for a waiver.
  ⟨.statement, "", .yes, .no, "(B) the clinic provides to the Department written documentation supporting its request for a waiver.", [], (.fact "(B) the clinic provides to the Department written documentation supporting its request for a waiver."), .nonoperative, 37337⟩
]
def art2453 : Article := ⟨2453,"105 CMR 140.099",art2453p0⟩

-- 105 CMR 140.1000 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2454p0 : Array Rule := #[
  -- The requirements of 105 CMR 140.1001 and 140.1002 are applicable to clinics licensed to provide limited services.
  ⟨.scope, "The requirements of 105 CMR 140.1001 and 140.1002", .yes, .no, "to clinics licensed to provide limited services", [], (.fact "to clinics licensed to provide limited services"), .review, 37338⟩
]
def art2454 : Article := ⟨2454,"105 CMR 140.1000",art2454p0⟩

-- 105 CMR 140.1001 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2455p0 : Array Rule := #[
  -- (A) Each limited services clinic shall develop policies and procedures identifying the limited services the clinic will provide.
  ⟨.duty, "Each limited services clinic", .yes, .no, "develop policies and procedures identifying the limited services the clinic will provide", [], (.fact "develop policies and procedures identifying the limited services the clinic will provide"), .review, 37339⟩,
  -- No limited services clinic may serve as a patient’s primary care provider.
  ⟨.ban, "limited services clinic", .yes, .no, "serve as a patient’s primary care provider", [], (.fact "serve as a patient’s primary care provider"), .draft, 37340⟩,
  -- No limited services clinic may provide treatment to a patient younger than 18 months old.
  ⟨.ban, "limited services clinic", .yes, .no, "provide treatment to a patient younger than 18 months old", [], (.fact "provide treatment to a patient younger than 18 months old"), .draft, 37341⟩,
  -- (B) Each limited services clinic shall develop and utilize clinical practice guidelines for diagnosing and treating patients.
  ⟨.duty, "Each limited services clinic", .yes, .no, "develop and utilize clinical practice guidelines for diagnosing and treating patients", [], (.fact "develop and utilize clinical practice guidelines for diagnosing and treating patients"), .review, 37342⟩,
  -- Each limited services clinic shall utilize clinical practice guidelines for determining when patient needs are beyond the scope of the services it provides or beyond the scope of practice of its practitioners.
  ⟨.duty, "Each limited services clinic", (.fact "when patient needs are beyond the scope of the services it provides or beyond the scope of practice of its practitioners"), .no, "utilize clinical practice guidelines for determining", [], (.fact "utilize clinical practice guidelines for determining"), .review, 37343⟩,
  -- (C) Each limited services clinic shall develop policies and procedures specifying its staffing pattern as required by 105 CMR 140.310 through 140.315.
  ⟨.duty, "Each limited services clinic", .yes, .no, "develop policies and procedures specifying its staffing pattern as required by 105 CMR 140.310 through 140.315", [], (.fact "develop policies and procedures specifying its staffing pattern as required by 105 CMR 140.310 through 140.315"), .review, 37344⟩,
  -- (D) Each limited services clinic shall develop policies and procedures for referring patients whose needs exceed the clinic’s services, including those circumstances in which a telephone referral may be appropriate;
  ⟨.duty, "Each limited services clinic", .yes, .no, "develop policies and procedures for referring patients whose needs exceed the clinic’s services, including those circumstances in which a telephone referral may be appropriate", [], (.fact "develop policies and procedures for referring patients whose needs exceed the clinic’s services, including those circumstances in which a telephone referral may be appropriate"), .review, 37345⟩,
  -- each limited services clinic shall develop policies and procedures for practitioner consultation on unclear cases.
  ⟨.duty, "each limited services clinic", .yes, .no, "develop policies and procedures for practitioner consultation on unclear cases", [], (.fact "develop policies and procedures for practitioner consultation on unclear cases"), .review, 37346⟩,
  -- (E) Each limited services clinic shall maintain a roster of primary care practitioners, including community health centers, in the clinic’s geographic area who are currently accepting new patients, and who are willing to accept a referral from the limited services clinic to serve as a primary care provider.
  ⟨.duty, "Each limited services clinic", .yes, .no, "maintain a roster of primary care practitioners, including community health centers, in the clinic’s geographic area who are currently accepting new patients, and who are willing to accept a referral from the limited services clinic to serve as a primary care provider", [], (.fact "maintain a roster of primary care practitioners, including community health centers, in the clinic’s geographic area who are currently accepting new patients, and who are willing to accept a referral from the limited services clinic to serve as a primary care provider"), .review, 37347⟩,
  -- (1) The limited services clinic shall provide each patient who does not have a primary care provider with a referral from the list maintained pursuant to 105 CMR 140.1001(E).
  ⟨.duty, "The limited services clinic", .yes, .no, "provide each patient who does not have a primary care provider with a referral from the list maintained pursuant to 105 CMR 140.1001(E)", [], (.fact "provide each patient who does not have a primary care provider with a referral from the list maintained pursuant to 105 CMR 140.1001(E)"), .review, 37348⟩,
  -- (2) If the purpose of the visit is for a childhood immunization other than the influenza vaccine, the limited services clinic shall counsel the parent or guardian on the importance of establishing and maintaining a relationship with a pediatric or family practice for ongoing medical and well-child care.
  ⟨.duty, "the limited services clinic", (.fact "If the purpose of the visit is for a childhood immunization other than the influenza vaccine"), .no, "counsel the parent or guardian on the importance of establishing and maintaining a relationship with a pediatric or family practice for ongoing medical and well-child care", [], (.fact "counsel the parent or guardian on the importance of establishing and maintaining a relationship with a pediatric or family practice for ongoing medical and well-child care"), .review, 37349⟩,
  -- (3) 105 CMR 140.1001(E)(2) shall not apply to a limited services clinic that is a satellite of, or is otherwise affiliated with, a health care facility licensed pursuant to M.G.L. c. 111, § 51, an accountable care organization or provider organization subject to M.G.L. c. 6D, or other licensed practitioners.
  ⟨.exceptionRule, "105 CMR 140.1001(E)(2)", (.fact "subject to M.G.L. c. 6D, or other licensed practitioners"), .no, "to a limited services clinic that is a satellite of, or is otherwise affiliated with, a health care facility licensed pursuant to M.G.L. c. 111, § 51, an accountable care organization or provider organization", [], (.fact "to a limited services clinic that is a satellite of, or is otherwise affiliated with, a health care facility licensed pursuant to M.G.L. c. 111, § 51, an accountable care organization or provider organization"), .review, 37350⟩,
  -- (F) Each limited services clinic shall develop policies and procedures designed to identify and limit, if necessary, the number of repeat encounters with individual patients.
  ⟨.duty, "Each limited services clinic", (.fact "if necessary, the number of repeat encounters with individual patients"), .no, "develop policies and procedures designed to identify and limit", [], (.fact "develop policies and procedures designed to identify and limit"), .review, 37351⟩,
  -- (1) Each limited services clinic shall develop policies and procedures regarding the referral of such patients to primary care practitioners or other appropriate settings, including community health centers.
  ⟨.duty, "Each limited services clinic", .yes, .no, "develop policies and procedures regarding the referral of such patients to primary care practitioners or other appropriate settings, including community health centers", [], (.fact "develop policies and procedures regarding the referral of such patients to primary care practitioners or other appropriate settings, including community health centers"), .review, 37352⟩,
  -- (2) Each limited services clinic shall develop policies and procedures designed to limit repeat visits for routine childhood immunizations other than the influenza vaccine.
  ⟨.duty, "Each limited services clinic", .yes, (.fact "other than the influenza vaccine"), "develop policies and procedures designed to limit repeat visits for routine childhood immunizations", [], (.fact "develop policies and procedures designed to limit repeat visits for routine childhood immunizations"), .review, 37353⟩,
  -- (3) In the event the limited services clinic is a satellite of, or is otherwise affiliated with, a health care facility licensed pursuant to M.G.L. c. 111, § 51, an accountable care organization or provider organization subject to M.G.L. c. 6D, or other licensed practitioners, the limited services clinic may develop alternate mechanisms for assuring continuity of care within the system.
  ⟨.permission, "In the event the limited services clinic is a satellite of, or is otherwise affiliated with, a health care facility licensed pursuant to M.G.L. c. 111, § 51, an accountable care organization or provider organization or other licensed practitioners, the limited services clinic", (.fact "subject to M.G.L. c. 6D"), .no, "develop alternate mechanisms for assuring continuity of care within the system", [], (.fact "develop alternate mechanisms for assuring continuity of care within the system"), .review, 37354⟩,
  -- (4) No limited services clinic may refer a patient to a named non-primary care provider unless the limited services clinic is a satellite of, or is otherwise affiliated with, a health care facility licensed under M.G.L. c. 111, § 51, an accountable care organization or provider organization subject to M.G.L. c. 6D, or other licensed practitioners, and the non-primary care provider practices in the facility or is affiliated with the accountable care organization or provider organization or is otherwise affiliated with the limited services clinic.
  ⟨.ban, "limited services clinic", .yes, (.fact "unless the limited services clinic is a satellite of, or is otherwise affiliated with, a health care facility licensed under M.G.L. c. 111, § 51, an accountable care organization or provider organization subject to M.G.L. c. 6D, or other licensed practitioners, and the non-primary care provider practices in the facility or is affiliated with the accountable care organization or provider organization or is otherwise affiliated with the limited services clinic"), "refer a patient to a named non-primary care provider", [], (.fact "refer a patient to a named non-primary care provider"), .review, 37355⟩,
  -- (G) Each limited services clinic shall provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider, if any.
  ⟨.duty, "Each limited services clinic", (.fact "if any"), .no, "provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider", [], (.fact "provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider"), .review, 37356⟩,
  -- Such copies or transmissions shall be provided at no charge to the patient.
  ⟨.duty, "Such copies or transmissions", .yes, .no, "be provided at no charge to the patient", [], (.fact "be provided at no charge to the patient"), .review, 37357⟩,
  -- For pediatric immunizations the limited services clinic shall maintain documentation of the transmission.
  ⟨.duty, "For pediatric immunizations the limited services clinic", .yes, .no, "maintain documentation of the transmission", [], (.fact "maintain documentation of the transmission"), .draft, 37358⟩,
  -- (H) If the limited services clinic is located within a retail location, the clinic shall have policies and procedures ensuring that clinic personnel do not promote the use of services provided by the host retail location.
  ⟨.duty, "the clinic", (.fact "If the limited services clinic is located within a retail location"), .no, "have policies and procedures ensuring that clinic personnel do not promote the use of services provided by the host retail location", [], (.fact "have policies and procedures ensuring that clinic personnel do not promote the use of services provided by the host retail location"), .review, 37359⟩,
  -- (I) Required Disclosures. (1) The limited services clinic shall prominently post or otherwise disclose a description of the services provided and shall provide a clear written statement informing the patient to seek care from his or her primary care provider or an emergency provider for other complaints or conditions.
  ⟨.duty, "Required Disclosures. (1) The limited services clinic", .yes, .no, "prominently post or otherwise disclose a description of the services provided and shall provide a clear written statement informing the patient to seek care from his or her primary care provider or an emergency provider for other complaints or conditions", [], (.both (.fact "prominently post or otherwise disclose a description of the services provided") (.fact "provide a clear written statement informing the patient to seek care from his or her primary care provider or an emergency provider for other complaints or conditions")), .review, 37360⟩,
  -- (2) The limited services clinic may not use false or misleading information in its advertising including, but not limited to, information related to its services, practitioners, or that it may act as a patient’s primary care provider.
  ⟨.ban, "The limited services clinic", .yes, .no, "use false or misleading information in its advertising including, but not limited to, information related to its services, practitioners, or that it may act as a patient’s primary care provider", [], (.fact "use false or misleading information in its advertising including, but not limited to, information related to its services, practitioners, or that it may act as a patient’s primary care provider"), .review, 37361⟩,
  -- (3) If a limited services clinic is located within a retail location, the clinic shall prominently post a statement informing the patient he or she may obtain any prescription medications or other recommended supplies at any location and is not required to purchase such supplies from the host retail location.
  ⟨.duty, "the clinic", (.fact "If a limited services clinic is located within a retail location"), .no, "prominently post a statement informing the patient he or she may obtain any prescription medications or other recommended supplies at any location and is not required to purchase such supplies from the host retail location", [], (.fact "prominently post a statement informing the patient he or she may obtain any prescription medications or other recommended supplies at any location and is not required to purchase such supplies from the host retail location"), .review, 37362⟩
]
def art2455p1 : Array Rule := #[
  -- (4) Each limited services clinic providing immunizations shall follow Department guidelines to disclose whether it receives vaccines free of charge through the Massachusetts Immunization Program and notifying patients there may be a difference in cost between immunization services provided at a limited services clinic and a primary care provider’s office.
  ⟨.duty, "Each limited services clinic providing immunizations", .yes, .no, "follow Department guidelines to disclose whether it receives vaccines free of charge through the Massachusetts Immunization Program and notifying patients there may be a difference in cost between immunization services provided at a limited services clinic and a primary care provider’s office", [], (.fact "follow Department guidelines to disclose whether it receives vaccines free of charge through the Massachusetts Immunization Program and notifying patients there may be a difference in cost between immunization services provided at a limited services clinic and a primary care provider’s office"), .review, 37363⟩,
  -- (J) No limited services clinic may use any name implying that it may act as the patient’s primary care provider.
  ⟨.ban, "limited services clinic", .yes, .no, "use any name implying that it may act as the patient’s primary care provider", [], (.fact "use any name implying that it may act as the patient’s primary care provider"), .review, 37364⟩,
  -- If a limited services clinic is an affiliate or satellite of a licensed health care facility, the name of the limited services clinic shall be sufficiently different from the parent facility such that members of the public can readily understand that the services offered are more limited in scope from those offered by the parent.
  ⟨.duty, "the name of the limited services clinic", (.fact "If a limited services clinic is an affiliate or satellite of a licensed health care facility"), .no, "be sufficiently different from the parent facility such that members of the public can readily understand that the services offered are more limited in scope from those offered by the parent", [], (.fact "be sufficiently different from the parent facility such that members of the public can readily understand that the services offered are more limited in scope from those offered by the parent"), .review, 37365⟩,
  -- (K) Each limited services clinic shall make interpreter services available as appropriate to the population served.
  ⟨.duty, "Each limited services clinic", .yes, .no, "make interpreter services available as appropriate to the population served", [], (.fact "make interpreter services available as appropriate to the population served"), .draft, 37366⟩,
  -- Such services may be provided by a telephone interpreting service.
  ⟨.permission, "Such services", .yes, .no, "be provided by a telephone interpreting service", [], (.fact "be provided by a telephone interpreting service"), .review, 37367⟩,
  -- (L) If a limited services clinic is located within a retail location that sells tobacco products, the clinic shall prominently post information regarding tobacco usage, the content of which is determined by the Department’s Tobacco Control Program.
  ⟨.duty, "the clinic", (.fact "If a limited services clinic is located within a retail location that sells tobacco products"), .no, "prominently post information regarding tobacco usage, the content of which is determined by the Department’s Tobacco Control Program", [], (.fact "prominently post information regarding tobacco usage, the content of which is determined by the Department’s Tobacco Control Program"), .draft, 37368⟩
]
def art2455 : Article := ⟨2455,"105 CMR 140.1001",(art2455p0 ++ art2455p1)⟩

-- 105 CMR 140.1002 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2456p0 : Array Rule := #[
  -- (A) Notwithstanding general access requirements from the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities, a limited services clinic located on the premises of another entity is not required to provide separate exterior entrances or designated parking or to provide a patient waiting area or reception area separate from the public area of the host entity.
  ⟨.statement, "", .yes, .no, "(A) Notwithstanding general access requirements from the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities, a limited services clinic located on the premises of another entity is not required to provide separate exterior entrances or designated parking or to provide a patient waiting area or reception area separate from the public area of the host entity.", [], (.fact "(A) Notwithstanding general access requirements from the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities, a limited services clinic located on the premises of another entity is not required to provide separate exterior entrances or designated parking or to provide a patient waiting area or reception area separate from the public area of the host entity."), .nonoperative, 37369⟩,
  -- (B) Notwithstanding general space requirements from the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities, each limited services clinic shall have a minimum floor area of 56 square feet for each examination room, exclusive of fixed casework.
  ⟨.duty, "each limited services clinic", (.fact "Notwithstanding general space requirements from the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities"), .no, "have a minimum floor area of 56 square feet for each examination room, exclusive of fixed casework", [], (.fact "have a minimum floor area of 56 square feet for each examination room, exclusive of fixed casework"), .review, 37370⟩,
  -- (C) Those provisions of the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities that pertain to services a particular limited services clinic does not provide (e.g., venipuncture) shall not apply to the limited services clinic.
  ⟨.exceptionRule, "Those provisions of the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities", (.fact "that pertain to services a particular limited services clinic does not provide (e.g., venipuncture)"), .no, "to the limited services clinic", [], (.fact "to the limited services clinic"), .review, 37371⟩,
  -- (D) Each limited services clinic shall provide a hand sanitizer dispenser outside each treatment room.
  ⟨.duty, "Each limited services clinic", .yes, .no, "provide a hand sanitizer dispenser outside each treatment room", [], (.fact "provide a hand sanitizer dispenser outside each treatment room"), .draft, 37372⟩,
  -- (E) In accordance with 105 CMR 140.203, each limited services clinic must provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic.
  ⟨.duty, "In accordance with 105 CMR 140.203, each limited services clinic", .yes, .no, "provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic", [], (.fact "provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic"), .review, 37373⟩,
  -- Any limited services clinic intending to substantially alter or expand the scope of services provided at a clinic location must notify the Department and conform with appropriate physical plant requirements prior to implementation of any such change.
  ⟨.duty, "Any limited services clinic intending to substantially alter or expand the scope of services provided at a clinic location", .yes, .no, "notify the Department and conform with appropriate physical plant requirements prior to implementation of any such change", [], (.fact "notify the Department and conform with appropriate physical plant requirements prior to implementation of any such change"), .review, 37374⟩,
  -- 105 CMR 140.1100: Electronic Health Records in Community Health Centers
  ⟨.statement, "", .yes, .no, "105 CMR 140.1100: Electronic Health Records in Community Health Centers", [], (.fact "105 CMR 140.1100: Electronic Health Records in Community Health Centers"), .nonoperative, 37375⟩,
  -- (A) Definitions applicable to 105 CMR 140.1100: Centers for Medicare & Medicaid Services (CMS).
  ⟨.scope, "Definitions", .yes, .no, "105 CMR 140.1100: Centers for Medicare & Medicaid Services (CMS)", [], (.fact "105 CMR 140.1100: Centers for Medicare & Medicaid Services (CMS)"), .review, 37376⟩,
  -- The agency within the federal Department of Health and Human Services responsible for administering Medicare, Medicaid, and the Children’s Health Insurance Program.
  ⟨.statement, "", .yes, .no, "The agency within the federal Department of Health and Human Services responsible for administering Medicare, Medicaid, and the Children’s Health Insurance Program.", [], (.fact "The agency within the federal Department of Health and Human Services responsible for administering Medicare, Medicaid, and the Children’s Health Insurance Program."), .nonoperative, 37377⟩,
  -- Certification Commission for Healthcare Information Technology (CCHIT).
  ⟨.statement, "", .yes, .no, "Certification Commission for Healthcare Information Technology (CCHIT).", [], (.fact "Certification Commission for Healthcare Information Technology (CCHIT)."), .nonoperative, 37378⟩,
  -- The nonprofit organization authorized by the Office of the National Coordinator for Health Information Technology to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170.
  ⟨.statement, "", .yes, .no, "The nonprofit organization authorized by the Office of the National Coordinator for Health Information Technology to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170.", [], (.fact "The nonprofit organization authorized by the Office of the National Coordinator for Health Information Technology to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170."), .nonoperative, 37379⟩,
  -- Certified Electronic Health Record (Certified EHR) Technology.
  ⟨.statement, "", .yes, .no, "Certified Electronic Health Record (Certified EHR) Technology.", [], (.fact "Certified Electronic Health Record (Certified EHR) Technology."), .nonoperative, 37380⟩,
  -- EHR technology tested and certified by CCHIT or another agency or organization approved by ONC-HIT to test and certify EHR technology.
  ⟨.statement, "", .yes, .no, "EHR technology tested and certified by CCHIT or another agency or organization approved by ONC-HIT to test and certify EHR technology.", [], (.fact "EHR technology tested and certified by CCHIT or another agency or organization approved by ONC-HIT to test and certify EHR technology."), .nonoperative, 37381⟩,
  -- CMS Stage 1 Meaningful Use Criteria.
  ⟨.statement, "", .yes, .no, "CMS Stage 1 Meaningful Use Criteria.", [], (.fact "CMS Stage 1 Meaningful Use Criteria."), .nonoperative, 37382⟩,
  -- The Stage 1 meaningful use objectives and measures specified in 42 CFR Part 495.
  ⟨.statement, "", .yes, .no, "The Stage 1 meaningful use objectives and measures specified in 42 CFR Part 495.", [], (.fact "The Stage 1 meaningful use objectives and measures specified in 42 CFR Part 495."), .nonoperative, 37383⟩,
  -- CMS Stage 2 Meaningful Use Criteria.
  ⟨.statement, "", .yes, .no, "CMS Stage 2 Meaningful Use Criteria.", [], (.fact "CMS Stage 2 Meaningful Use Criteria."), .nonoperative, 37384⟩,
  -- The Stage 2 meaningful use objectives and measures specified in 42 Part 495.
  ⟨.statement, "", .yes, .no, "The Stage 2 meaningful use objectives and measures specified in 42 Part 495.", [], (.fact "The Stage 2 meaningful use objectives and measures specified in 42 Part 495."), .nonoperative, 37385⟩,
  -- Community Health Center (CHC). A federally-qualified health center operating in conformance with federal rules for community health centers under 42 U.S.C. 254b and currentlyparticipating in the Massachusetts Medicaid program, or a community health center with an active provider agreement with MassHealth under 130 CMR 405.000: Community Health Center Services.
  ⟨.definition, "Community Health Center (CHC)", .yes, .no, "A federally-qualified health center operating in conformance with federal rules for community health centers under 42 U.S.C. 254b and currentlyparticipating in the Massachusetts Medicaid program, or a community health center with an active provider agreement with MassHealth under 130 CMR 405.000: Community Health Center Services", [], (.fact "A federally-qualified health center operating in conformance with federal rules for community health centers under 42 U.S.C. 254b and currentlyparticipating in the Massachusetts Medicaid program, or a community health center with an active provider agreement with MassHealth under 130 CMR 405.000: Community Health Center Services"), .review, 37386⟩,
  -- Computerized Provider Order Entry (CPOE).
  ⟨.statement, "", .yes, .no, "Computerized Provider Order Entry (CPOE).", [], (.fact "Computerized Provider Order Entry (CPOE)."), .nonoperative, 37387⟩,
  -- A system that enables the provider to directly enter medication orders, laboratory orders, and radiology orders from a computer or other electronic device.
  ⟨.statement, "", .yes, .no, "A system that enables the provider to directly enter medication orders, laboratory orders, and radiology orders from a computer or other electronic device.", [], (.fact "A system that enables the provider to directly enter medication orders, laboratory orders, and radiology orders from a computer or other electronic device."), .nonoperative, 37388⟩,
  -- The order is then documented or captured in a digital, structured, and computable format for use in improving the safety and efficiency of the ordering process.
  ⟨.statement, "", .yes, .no, "The order is then documented or captured in a digital, structured, and computable format for use in improving the safety and efficiency of the ordering process.", [], (.fact "The order is then documented or captured in a digital, structured, and computable format for use in improving the safety and efficiency of the ordering process."), .nonoperative, 37389⟩,
  -- Electronic Health Record (EHR) Technology.
  ⟨.statement, "", .yes, .no, "Electronic Health Record (EHR) Technology.", [], (.fact "Electronic Health Record (EHR) Technology."), .nonoperative, 37390⟩,
  -- Computer technology that records patient health- related information and:
  ⟨.statement, "", .yes, .no, "Computer technology that records patient health- related information and:", [], (.fact "Computer technology that records patient health- related information and:"), .nonoperative, 37391⟩,
  -- (1) includes patient demographic and clinical health information, such as medical history and problem lists;
  ⟨.inclusion, "", .yes, .no, "patient demographic and clinical health information, such as medical history and problem lists", [], (.fact "patient demographic and clinical health information, such as medical history and problem lists"), .review, 37392⟩
]
def art2456p1 : Array Rule := #[
  -- (2) has the capacity to: (a) provide clinical decision support;
  ⟨.statement, "", .yes, .no, "(2) has the capacity to: (a) provide clinical decision support;", [], (.fact "(2) has the capacity to: (a) provide clinical decision support;"), .nonoperative, 37393⟩,
  -- (b) support provider order entry;
  ⟨.statement, "", .yes, .no, "(b) support provider order entry;", [], (.fact "(b) support provider order entry;"), .nonoperative, 37394⟩,
  -- (c) capture and query information relevant to health care quality;
  ⟨.statement, "", .yes, .no, "(c) capture and query information relevant to health care quality;", [], (.fact "(c) capture and query information relevant to health care quality;"), .nonoperative, 37395⟩,
  -- (d) exchange electronic health information with, and integrate such information from other sources;
  ⟨.statement, "", .yes, .no, "(d) exchange electronic health information with, and integrate such information from other sources;", [], (.fact "(d) exchange electronic health information with, and integrate such information from other sources;"), .nonoperative, 37396⟩,
  -- and (e) protect the confidentiality, integrity and availability of health information stored and exchanged.
  ⟨.statement, "", .yes, .no, "and (e) protect the confidentiality, integrity and availability of health information stored and exchanged.", [], (.fact "and (e) protect the confidentiality, integrity and availability of health information stored and exchanged."), .nonoperative, 37397⟩,
  -- Eligible Professional. An eligible professional as defined in 42 CFR 495.100 or a Medicaid eligible professional as defined in 42 CFR 495.304.
  ⟨.definition, "Eligible Professional", .yes, .no, "An eligible professional as defined in 42 CFR 495.100 or a Medicaid eligible professional as defined in 42 CFR 495.304", [], (.fact "An eligible professional as defined in 42 CFR 495.100 or a Medicaid eligible professional as defined in 42 CFR 495.304"), .review, 37398⟩,
  -- Office of the National Coordinator for Health Information Technology.
  ⟨.statement, "", .yes, .no, "Office of the National Coordinator for Health Information Technology.", [], (.fact "Office of the National Coordinator for Health Information Technology."), .nonoperative, 37399⟩,
  -- The agency within the federal Department of Health and Human Services responsible for authorizing organizations to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170.
  ⟨.statement, "", .yes, .no, "The agency within the federal Department of Health and Human Services responsible for authorizing organizations to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170.", [], (.fact "The agency within the federal Department of Health and Human Services responsible for authorizing organizations to test and certify EHR technology to the certification criteria specified in 45 CFR Part 170."), .nonoperative, 37400⟩,
  -- 2011 Edition EHR Certification Criteria.
  ⟨.statement, "", .yes, .no, "2011 Edition EHR Certification Criteria.", [], (.fact "2011 Edition EHR Certification Criteria."), .nonoperative, 37401⟩,
  -- The 2011 EHR certification criteria in 45 CFR Part 170.
  ⟨.statement, "", .yes, .no, "The 2011 EHR certification criteria in 45 CFR Part 170.", [], (.fact "The 2011 EHR certification criteria in 45 CFR Part 170."), .nonoperative, 37402⟩,
  -- 2014 Edition EHR Certification Criteria.
  ⟨.statement, "", .yes, .no, "2014 Edition EHR Certification Criteria.", [], (.fact "2014 Edition EHR Certification Criteria."), .nonoperative, 37403⟩,
  -- The 2014 EHR certification criteria specified in 45 CFR Part 170.
  ⟨.statement, "", .yes, .no, "The 2014 EHR certification criteria specified in 45 CFR Part 170.", [], (.fact "The 2014 EHR certification criteria specified in 45 CFR Part 170."), .nonoperative, 37404⟩,
  -- (B) Implementation of Electronic Health Records.
  ⟨.statement, "", .yes, .no, "(B) Implementation of Electronic Health Records.", [], (.fact "(B) Implementation of Electronic Health Records."), .nonoperative, 37405⟩,
  -- (1) A Community Health Center shall provide documentation to the Department demonstrating the CHC has implemented Certified EHR Technology, its eligible professionals have registered with CMS and attested to compliance with CMS EHR Meaningful Use Criteria, and at it utilizes CPOE, as specified in 105 CMR 140.1100 and in guidelines of the Department.
  ⟨.duty, "A Community Health Center", .yes, .no, "provide documentation to the Department demonstrating the CHC has implemented Certified EHR Technology, its eligible professionals have registered with CMS and attested to compliance with CMS EHR Meaningful Use Criteria, and at it utilizes CPOE, as specified in 105 CMR 140.1100 and in guidelines of the Department", [], (.fact "provide documentation to the Department demonstrating the CHC has implemented Certified EHR Technology, its eligible professionals have registered with CMS and attested to compliance with CMS EHR Meaningful Use Criteria, and at it utilizes CPOE, as specified in 105 CMR 140.1100 and in guidelines of the Department"), .review, 37406⟩,
  -- (2) No later than October 1, 2016, a CHC shall:
  ⟨.ban, "later than October 1, 2016, a CHC", .yes, .no, "(2) No later than October 1, 2016, a CHC shall:", [], (.fact "(2) No later than October 1, 2016, a CHC shall:"), .review, 37407⟩,
  -- (a) implement Certified EHR Technology, as specified in 45 CFR Part 170 and in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(a) implement Certified EHR Technology, as specified in 45 CFR Part 170 and in guidelines of the Department;", [], (.fact "(a) implement Certified EHR Technology, as specified in 45 CFR Part 170 and in guidelines of the Department;"), .nonoperative, 37408⟩,
  -- (b) attest at least 70% of eligible professionals employed by the CHC have registered with CMS and attested to compliance with CMS Stage 1 meaningful use criteria, as specified in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(b) attest at least 70% of eligible professionals employed by the CHC have registered with CMS and attested to compliance with CMS Stage 1 meaningful use criteria, as specified in guidelines of the Department;", [], (.fact "(b) attest at least 70% of eligible professionals employed by the CHC have registered with CMS and attested to compliance with CMS Stage 1 meaningful use criteria, as specified in guidelines of the Department;"), .nonoperative, 37409⟩,
  -- and (c) utilize CPOE, as specified in guidelines of the Department.
  ⟨.statement, "", .yes, .no, "and (c) utilize CPOE, as specified in guidelines of the Department.", [], (.fact "and (c) utilize CPOE, as specified in guidelines of the Department."), .nonoperative, 37410⟩,
  -- (3) After October 1, 2016 the Department may require that a higher percentage of eligible professionals employed bythe CHC register with CMS, attest to compliance with CMS EHR Meaningful Use Criteria, and utilize CPOE as specified in guidelines of the Department.
  ⟨.permission, "2016 the Department", (.fact "After October 1"), .no, "require that a higher percentage of eligible professionals employed bythe CHC register with CMS, attest to compliance with CMS EHR Meaningful Use Criteria, and utilize CPOE as specified in guidelines of the Department", [], (.fact "require that a higher percentage of eligible professionals employed bythe CHC register with CMS, attest to compliance with CMS EHR Meaningful Use Criteria, and utilize CPOE as specified in guidelines of the Department"), .review, 37411⟩,
  -- (4) Review of Meaningful Use. (a) A CHC shall, upon request of the Department, submit documentation to the Department pertaining to its use of Electronic Health Record Technology and meaningful use by eligible professionals, as specified in guidelines of the Department.
  ⟨.duty, "Review of Meaningful Use. (a) A CHC", (.fact "upon request of the Department"), .no, "submit documentation to the Department pertaining to its use of Electronic Health Record Technology and meaningful use by eligible professionals, as specified in guidelines of the Department", [], (.fact "submit documentation to the Department pertaining to its use of Electronic Health Record Technology and meaningful use by eligible professionals, as specified in guidelines of the Department"), .review, 37412⟩,
  -- (b) A CHC shall keep documentation supporting its eligible professionals’ demonstration of meaningful use for six years following the EHR reporting period for each eligible professional, as defined in 42 CFR 495.4.
  ⟨.duty, "A CHC", .yes, .no, "keep documentation supporting its eligible professionals’ demonstration of meaningful use for six years following the EHR reporting period for each eligible professional, as defined in 42 CFR 495.4", [], (.fact "keep documentation supporting its eligible professionals’ demonstration of meaningful use for six years following the EHR reporting period for each eligible professional, as defined in 42 CFR 495.4"), .review, 37413⟩
]
def art2456 : Article := ⟨2456,"105 CMR 140.1002",(art2456p0 ++ art2456p1)⟩

-- 105 CMR 140.101 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2457p0 : Array Rule := #[
  -- Every entity within the definition of “clinic” in M.G.L. c. 111, § 52 is required by M.G.L. c. 111, §§ 51 and 56 to obtain a clinic license from the Department covering all locations at which the clinic provides services.
  ⟨.statement, "", .yes, .no, "Every entity within the definition of “clinic” in M.G.L. c. 111, § 52 is required by M.G.L. c. 111, §§ 51 and 56 to obtain a clinic license from the Department covering all locations at which the clinic provides services.", [], (.fact "Every entity within the definition of “clinic” in M.G.L. c. 111, § 52 is required by M.G.L. c. 111, §§ 51 and 56 to obtain a clinic license from the Department covering all locations at which the clinic provides services."), .nonoperative, 37414⟩
]
def art2457 : Article := ⟨2457,"105 CMR 140.101",art2457p0⟩

-- 105 CMR 140.102 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2458p0 : Array Rule := #[
  -- (A) Applications for licensure shall be made on forms prescribed by the Department.
  ⟨.duty, "Applications for licensure", .yes, .no, "be made on forms prescribed by the Department", [], (.fact "be made on forms prescribed by the Department"), .review, 37415⟩,
  -- The term “application” as used in 105 CMR 140.102 shall include initial and renewal applications.
  ⟨.inclusion, "The term “application” as used in 105 CMR 140.102", .yes, .no, "initial and renewal applications", [], (.fact "initial and renewal applications"), .review, 37416⟩,
  -- (B) In support of an application for an original or renewal license, each applicant shall submit the following information, updated as required by 105 CMR 140.107:
  ⟨.duty, "In support of an application for an original or renewal license, each applicant", .yes, .no, "submit the following information, updated as required by 105 CMR 140.107", [], (.fact "submit the following information, updated as required by 105 CMR 140.107"), .review, 37417⟩,
  -- (1) Information concerning ownership or control that identifies:
  ⟨.statement, "", .yes, .no, "(1) Information concerning ownership or control that identifies:", [], (.fact "(1) Information concerning ownership or control that identifies:"), .nonoperative, 37418⟩,
  -- (a) If owned by an individual, partnership or trust, the names and ownership percentages of such individual, partners or trustees, except, in the case of a limited partnership, such information shall be provided only for those limited partners owning 5% or more of the partnership interest and the general partner.
  ⟨.duty, "partnership or trust, the names and ownership percentages of such individual, partners or trustees, in the case of a limited partnership, such information", (.fact "If owned by an individual"), (.fact "except"), "be provided only for those limited partners owning 5% or more of the partnership interest and the general partner", [], (.fact "be provided only for those limited partners owning 5% or more of the partnership interest and the general partner"), .review, 37419⟩,
  -- (b) If owned by a privately held for-profit corporation, the names of all stockholders who hold 5% or more of any class of the outstanding stock, specifying the percentage owned.
  ⟨.statement, "", .yes, .no, "(b) If owned by a privately held for-profit corporation, the names of all stockholders who hold 5% or more of any class of the outstanding stock, specifying the percentage owned.", [], (.fact "(b) If owned by a privately held for-profit corporation, the names of all stockholders who hold 5% or more of any class of the outstanding stock, specifying the percentage owned."), .nonoperative, 37420⟩,
  -- (c) If owned by a not-for-profit corporation, the names of the members and directors of the corporation.
  ⟨.statement, "", .yes, .no, "(c) If owned by a not-for-profit corporation, the names of the members and directors of the corporation.", [], (.fact "(c) If owned by a not-for-profit corporation, the names of the members and directors of the corporation."), .nonoperative, 37421⟩,
  -- (d) The name and ownership percentage of each individual who directly or indirectly has any ownership interest of 5% or more, unless otherwise provided pursuant to 105 CMR 104.102(B)(1)(a), (b) or (c).
  ⟨.statement, "", .yes, .no, "(d) The name and ownership percentage of each individual who directly or indirectly has any ownership interest of 5% or more, unless otherwise provided pursuant to 105 CMR 104.102(B)(1)(a), (b) or (c).", [], (.fact "(d) The name and ownership percentage of each individual who directly or indirectly has any ownership interest of 5% or more, unless otherwise provided pursuant to 105 CMR 104.102(B)(1)(a), (b) or (c)."), .nonoperative, 37422⟩,
  -- (2) If ownership of the clinic has been transferred, satisfactory documentary evidence (such as a contract or a deed) showing ownership of the clinic has been transferred to the applicant.
  ⟨.statement, "", .yes, .no, "(2) If ownership of the clinic has been transferred, satisfactory documentary evidence (such as a contract or a deed) showing ownership of the clinic has been transferred to the applicant.", [], (.fact "(2) If ownership of the clinic has been transferred, satisfactory documentary evidence (such as a contract or a deed) showing ownership of the clinic has been transferred to the applicant."), .nonoperative, 37423⟩,
  -- (3) Anyinformation required by the Commissioner as part of the application, including such additional information concerning ownership or control as the Commissioner may require.
  ⟨.permission, "Anyinformation required by the Commissioner as part of the application, including such additional information concerning ownership or control as the Commissioner", .yes, .no, "require", [], (.fact "require"), .review, 37424⟩,
  -- (C) Deemed-by-accreditation Licensure for AmbulatorySurgeryCenters.
  ⟨.statement, "", .yes, .no, "(C) Deemed-by-accreditation Licensure for AmbulatorySurgeryCenters.", [], (.fact "(C) Deemed-by-accreditation Licensure for AmbulatorySurgeryCenters."), .nonoperative, 37425⟩,
  -- The Department may deem the conditions of original or renewal licensure in 105 CMR 140.000 satisfied for an ambulatory surgery center (ASC) meeting the requirements of 105 CMR 140.102(C).
  ⟨.permission, "The Department", .yes, .no, "deem the conditions of original or renewal licensure in 105 CMR 140.000 satisfied for an ambulatory surgery center (ASC) meeting the requirements of 105 CMR 140.102(C)", [], (.fact "deem the conditions of original or renewal licensure in 105 CMR 140.000 satisfied for an ambulatory surgery center (ASC) meeting the requirements of 105 CMR 140.102(C)"), .review, 37426⟩,
  -- (1) Deemed-by-accreditation Original License.
  ⟨.statement, "", .yes, .no, "(1) Deemed-by-accreditation Original License.", [], (.fact "(1) Deemed-by-accreditation Original License."), .nonoperative, 37427⟩,
  -- An ASC meeting the following criteria shall be eligible to apply for a deemed-by-accreditation original license from the Department.
  ⟨.duty, "An ASC meeting the following criteria", .yes, .no, "be eligible to apply for a deemed-by-accreditation original license from the Department", [], (.fact "be eligible to apply for a deemed-by-accreditation original license from the Department"), .review, 37428⟩,
  -- (a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc.
  ⟨.statement, "", .yes, .no, "(a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc.", [], (.fact "(a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc."), .nonoperative, 37429⟩,
  -- (AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;
  ⟨.statement, "", .yes, .no, "(AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;", [], (.fact "(AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;"), .nonoperative, 37430⟩,
  -- and (b) on the date of application, the entity is certified or has applied for certification as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;
  ⟨.statement, "", .yes, .no, "and (b) on the date of application, the entity is certified or has applied for certification as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;", [], (.fact "and (b) on the date of application, the entity is certified or has applied for certification as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;"), .nonoperative, 37431⟩,
  -- (2) Deemed-by-accreditation Renewal License.
  ⟨.statement, "", .yes, .no, "(2) Deemed-by-accreditation Renewal License.", [], (.fact "(2) Deemed-by-accreditation Renewal License."), .nonoperative, 37432⟩,
  -- An ASC meeting the following criteria shall be eligible to applyfor a deemed-by-accreditation renewal license from the Department:
  ⟨.duty, "An ASC meeting the following criteria", .yes, .no, "be eligible to applyfor a deemed-by-accreditation renewal license from the Department", [], (.fact "be eligible to applyfor a deemed-by-accreditation renewal license from the Department"), .review, 37433⟩,
  -- (a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc.
  ⟨.statement, "", .yes, .no, "(a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc.", [], (.fact "(a) on the date of application, the entity is accredited to provide ambulatory surgery services by the Accreditation Association for Ambulatory Health Care, Inc."), .nonoperative, 37434⟩,
  -- (AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;
  ⟨.statement, "", .yes, .no, "(AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;", [], (.fact "(AAAHC), the Joint Commission, the American Association for Accreditation of Ambulatory Surgery Facilities (AAAASF) or any other national accrediting body as determined by the Department;"), .nonoperative, 37435⟩,
  -- and (b) on the date of application, the entity is certified as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;
  ⟨.statement, "", .yes, .no, "and (b) on the date of application, the entity is certified as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;", [], (.fact "and (b) on the date of application, the entity is certified as an ASC by the Centers for Medicare and Medicaid Services for participation in the Medicare program;"), .nonoperative, 37436⟩,
  -- (3) Application for Deemed-by-accreditation License.
  ⟨.statement, "", .yes, .no, "(3) Application for Deemed-by-accreditation License.", [], (.fact "(3) Application for Deemed-by-accreditation License."), .nonoperative, 37437⟩,
  -- An application for a deemed-by- accreditation original or renewal license shall be made on forms prescribed by the Department.
  ⟨.duty, "An application for a deemed-by- accreditation original or renewal license", .yes, .no, "be made on forms prescribed by the Department", [], (.fact "be made on forms prescribed by the Department"), .review, 37438⟩
]
def art2458p1 : Array Rule := #[
  -- The applicant or licensee shall: (a) submit the information required by 105 CMR 104.102(B);
  ⟨.duty, "The applicant or licensee", .yes, .no, "(a) submit the information required by 105 CMR 104.102(B)", [], (.fact "(a) submit the information required by 105 CMR 104.102(B)"), .review, 37439⟩,
  -- (b) release to the Commissioner a copy of the applicant or licensee’s current accreditation letter and the accrediting agency’s explanation of its survey findings;
  ⟨.statement, "", .yes, .no, "(b) release to the Commissioner a copy of the applicant or licensee’s current accreditation letter and the accrediting agency’s explanation of its survey findings;", [], (.fact "(b) release to the Commissioner a copy of the applicant or licensee’s current accreditation letter and the accrediting agency’s explanation of its survey findings;"), .nonoperative, 37440⟩,
  -- and (c) for a deemed-by-accreditation original license, comply with the requirements of 105 CMR 140.103(A), (B), (C)(2), and (D).
  ⟨.statement, "", .yes, .no, "and (c) for a deemed-by-accreditation original license, comply with the requirements of 105 CMR 140.103(A), (B), (C)(2), and (D).", [], (.fact "and (c) for a deemed-by-accreditation original license, comply with the requirements of 105 CMR 140.103(A), (B), (C)(2), and (D)."), .nonoperative, 37441⟩,
  -- (4) Evaluation of Deemed-by-accreditation License Application.
  ⟨.statement, "", .yes, .no, "(4) Evaluation of Deemed-by-accreditation License Application.", [], (.fact "(4) Evaluation of Deemed-by-accreditation License Application."), .nonoperative, 37442⟩,
  -- The Department shall not approve an application for deemed-by-accreditation original or renewal license, unless it determines:
  ⟨.ban, "The Department", .yes, (.fact "unless it determines"), "approve an application for deemed-by-accreditation original or renewal license", [], (.fact "approve an application for deemed-by-accreditation original or renewal license"), .review, 37443⟩,
  -- (a) the requirements of 105 CMR 140.108(B) and 105 CMR 140.109 relating to responsibility and suitability are met;
  ⟨.statement, "", .yes, .no, "(a) the requirements of 105 CMR 140.108(B) and 105 CMR 140.109 relating to responsibility and suitability are met;", [], (.fact "(a) the requirements of 105 CMR 140.108(B) and 105 CMR 140.109 relating to responsibility and suitability are met;"), .nonoperative, 37444⟩,
  -- and (b) for a deemed-by-accreditation original license, the requirements of 105 CMR 140.108(C) relating to determination of need or exemption there from are met.
  ⟨.statement, "", .yes, .no, "and (b) for a deemed-by-accreditation original license, the requirements of 105 CMR 140.108(C) relating to determination of need or exemption there from are met.", [], (.fact "and (b) for a deemed-by-accreditation original license, the requirements of 105 CMR 140.108(C) relating to determination of need or exemption there from are met."), .nonoperative, 37445⟩,
  -- (5) Obligations of Deemed-by-accreditation Licensee.
  ⟨.statement, "", .yes, .no, "(5) Obligations of Deemed-by-accreditation Licensee.", [], (.fact "(5) Obligations of Deemed-by-accreditation Licensee."), .nonoperative, 37446⟩,
  -- Upon issuance of a deemed-by- accreditation original or renewal license, a licensee is subject to all of the requirements of 105 CMR 140.000, unless otherwise specified.
  ⟨.scope, "a licensee", (.fact "Upon issuance of a deemed-by- accreditation original or renewal license"), (.fact "unless otherwise specified"), "all of the requirements of 105 CMR 140.000", [], (.fact "all of the requirements of 105 CMR 140.000"), .review, 37447⟩,
  -- In addition, a deemed-by-accreditation licensee shall:
  ⟨.duty, "In addition, a deemed-by-accreditation licensee", .yes, .no, "In addition, a deemed-by-accreditation licensee shall:", [], (.fact "In addition, a deemed-by-accreditation licensee shall:"), .review, 37448⟩,
  -- (a) permit Department staff to participate in any summation conference(s) scheduled at the completion or renewal of accreditation;
  ⟨.statement, "", .yes, .no, "(a) permit Department staff to participate in any summation conference(s) scheduled at the completion or renewal of accreditation;", [], (.fact "(a) permit Department staff to participate in any summation conference(s) scheduled at the completion or renewal of accreditation;"), .nonoperative, 37449⟩,
  -- and (b) release to the Commissioner any other accreditation information requested or specified in guidelines of the Department.
  ⟨.statement, "", .yes, .no, "and (b) release to the Commissioner any other accreditation information requested or specified in guidelines of the Department.", [], (.fact "and (b) release to the Commissioner any other accreditation information requested or specified in guidelines of the Department."), .nonoperative, 37450⟩,
  -- (6) Suspension, Denial, Refusal to Renew, or Revocation of Deemed-by-accreditation License.
  ⟨.statement, "", .yes, .no, "(6) Suspension, Denial, Refusal to Renew, or Revocation of Deemed-by-accreditation License.", [], (.fact "(6) Suspension, Denial, Refusal to Renew, or Revocation of Deemed-by-accreditation License."), .nonoperative, 37451⟩,
  -- (a) Following the procedures in 105 CMR 140.132 through 140.134, the Commissioner may suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license on any of the grounds specified in 105 CMR 140.130 or 105 CMR 140.131.
  ⟨.permission, "Following the procedures in 105 CMR 140.132 through 140.134, the Commissioner", .yes, .no, "suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license on any of the grounds specified in 105 CMR 140.130 or 105 CMR 140.131", [], (.fact "suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license on any of the grounds specified in 105 CMR 140.130 or 105 CMR 140.131"), .review, 37452⟩,
  -- (b) In addition the Commissioner may suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license under the following circumstances: 1. the licensee loses its accreditation status;
  ⟨.permission, "In addition the Commissioner", .yes, .no, "suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license under the following circumstances: 1. the licensee loses its accreditation status", [], (.fact "suspend, deny, refuse to renew, or revoke a deemed-by-accreditation license under the following circumstances: 1. the licensee loses its accreditation status"), .review, 37453⟩,
  -- 2. the Commissioner finds the licensee is out of compliance with one or more conditions of accreditation or determines a significant deficiency exists;
  ⟨.statement, "", .yes, .no, "2. the Commissioner finds the licensee is out of compliance with one or more conditions of accreditation or determines a significant deficiency exists;", [], (.fact "2. the Commissioner finds the licensee is out of compliance with one or more conditions of accreditation or determines a significant deficiency exists;"), .nonoperative, 37454⟩,
  -- 3. the licensee’s application for Medicare certification is denied;
  ⟨.statement, "", .yes, .no, "3. the licensee’s application for Medicare certification is denied;", [], (.fact "3. the licensee’s application for Medicare certification is denied;"), .nonoperative, 37455⟩,
  -- or 4. the Commissioner finds the licensee is out of compliance with one or more Medicare Conditions of Participation or determines a significant deficiency exists.
  ⟨.statement, "", .yes, .no, "or 4. the Commissioner finds the licensee is out of compliance with one or more Medicare Conditions of Participation or determines a significant deficiency exists.", [], (.fact "or 4. the Commissioner finds the licensee is out of compliance with one or more Medicare Conditions of Participation or determines a significant deficiency exists."), .nonoperative, 37456⟩
]
def art2458 : Article := ⟨2458,"105 CMR 140.102",(art2458p0 ++ art2458p1)⟩

-- 105 CMR 140.103 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2459p0 : Array Rule := #[
  -- (A) Ownership Interest. An applicant or licensee must be the owner of the premises on which the facility is operated or lessee of the premises for at least one year.
  ⟨.construction, "Ownership Interest. An applicant or licensee", .yes, .no, "be the owner of the premises on which the facility is operated or lessee of the premises for at least one year", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "be the owner of the premises on which the facility is operated or lessee of the premises for at least one year"), .review, 37457⟩,
  -- (B) Name. Each clinic applying for a license shall be designated by a permanent and distinctive name, which shall appear on the application for a license.
  ⟨.duty, "Name. Each clinic applying for a license", .yes, .no, "be designated by a permanent and distinctive name, which shall appear on the application for a license", [], (.fact "be designated by a permanent and distinctive name, which shall appear on the application for a license"), .review, 37458⟩,
  -- The Department may disapprove any name that misrepresents or may otherwise mislead the public regarding the ownership of the clinic or the services provided.
  ⟨.permission, "The Department", .yes, .no, "disapprove any name that misrepresents or may otherwise mislead the public regarding the ownership of the clinic or the services provided", [], (.fact "disapprove any name that misrepresents or may otherwise mislead the public regarding the ownership of the clinic or the services provided"), .review, 37459⟩,
  -- A clinic may not change its name without prior approval by the Department.
  ⟨.ban, "A clinic", .yes, .no, "change its name without prior approval by the Department", [], (.fact "change its name without prior approval by the Department"), .review, 37460⟩,
  -- (C) Prior Approvals. As a prerequisite for a license, all applicants must obtain and submit the following documents in support of the application for licensure:
  ⟨.duty, "Prior Approvals. As a prerequisite for a license, all applicants", .yes, .no, "obtain and submit the following documents in support of the application for licensure", [], (.fact "obtain and submit the following documents in support of the application for licensure"), .review, 37461⟩,
  -- (1) a copy of the certificate of inspection issued by a building inspector of the Department of Public Safety or appropriate local jurisdiction stating the clinic and any satellite clinic premises comply with the Department’s requirements governing egresses, fire prevention, and fire extinguishing apparatus;
  ⟨.statement, "", .yes, .no, "(1) a copy of the certificate of inspection issued by a building inspector of the Department of Public Safety or appropriate local jurisdiction stating the clinic and any satellite clinic premises comply with the Department’s requirements governing egresses, fire prevention, and fire extinguishing apparatus;", [], (.fact "(1) a copy of the certificate of inspection issued by a building inspector of the Department of Public Safety or appropriate local jurisdiction stating the clinic and any satellite clinic premises comply with the Department’s requirements governing egresses, fire prevention, and fire extinguishing apparatus;"), .nonoperative, 37462⟩,
  -- and (2) a copy of the certificate of inspection issued by the head of the local fire department stating the clinic and any satellite clinic premises comply with local ordinances.
  ⟨.statement, "", .yes, .no, "and (2) a copy of the certificate of inspection issued by the head of the local fire department stating the clinic and any satellite clinic premises comply with local ordinances.", [], (.fact "and (2) a copy of the certificate of inspection issued by the head of the local fire department stating the clinic and any satellite clinic premises comply with local ordinances."), .nonoperative, 37463⟩,
  -- (D) Fees. The clinic license fee shall accompany every application submitted.
  ⟨.duty, "Fees. The clinic license fee", .yes, .no, "accompany every application submitted", [], (.fact "accompany every application submitted"), .review, 37464⟩,
  -- Payment of the fee shall be by check or money order payable to the Commonwealth of Massachusetts.
  ⟨.duty, "Payment of the fee", .yes, .no, "be by check or money order payable to the Commonwealth of Massachusetts", [], (.fact "be by check or money order payable to the Commonwealth of Massachusetts"), .review, 37465⟩,
  -- The fee shall be subject to refund only in the event the application is withdrawn.
  ⟨.status, "The fee", (.fact "subject to refund only in the event the application is withdrawn"), .no, "shall be", [], (.fact "shall be"), .review, 37466⟩,
  -- (E) Submission and Approval of Plans.
  ⟨.statement, "", .yes, .no, "(E) Submission and Approval of Plans.", [], (.fact "(E) Submission and Approval of Plans."), .nonoperative, 37467⟩,
  -- In the case of new construction of a clinic or any satellite clinic, or in the case of alterations or additions to an existing clinic or any satellite clinic, preliminaryarchitectural plans and final architectural plans and specifications shall be submitted to the Commissioner.
  ⟨.duty, "or in the case of alterations or additions to an existing clinic or any satellite clinic, preliminaryarchitectural plans and final architectural plans and specifications", (.fact "In the case of new construction of a clinic or any satellite clinic"), .no, "be submitted to the Commissioner", [], (.fact "be submitted to the Commissioner"), .review, 37468⟩,
  -- (1) No clinic may begin construction without prior written approval of the Commissioner.
  ⟨.ban, "clinic", .yes, .no, "begin construction without prior written approval of the Commissioner", [], (.fact "begin construction without prior written approval of the Commissioner"), .review, 37469⟩,
  -- (2) The Commissioner shall establish standards for review and approval of plans , based on the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities.
  ⟨.duty, "The Commissioner", .yes, .no, "establish standards for review and approval of plans , based on the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities", [], (.fact "establish standards for review and approval of plans , based on the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities"), .review, 37470⟩,
  -- Those provisions of the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities which pertain to services a particular clinic does not provide shall not apply to the clinic.
  ⟨.exceptionRule, "Those provisions of the Facility Guidelines Institute’s Guidelines for Design and Construction of Health Care Facilities", (.fact "which pertain to services a particular clinic does not provide"), .no, "to the clinic", [], (.fact "to the clinic"), .review, 37471⟩,
  -- (3) In the case of a clinic providing mobile services, the clinic may be required to submit plans for siting at each host location, including contracts and/or lease arrangements for the use of space at the host location.
  ⟨.permission, "the clinic", (.fact "In the case of a clinic providing mobile services"), .no, "be required to submit plans for siting at each host location, including contracts and/or lease arrangements for the use of space at the host location", [], (.fact "be required to submit plans for siting at each host location, including contracts and/or lease arrangements for the use of space at the host location"), .review, 37472⟩,
  -- (4) The Commissioner shall establish standards for review and approval of plans for clinics providing only birth center services, based on the facility requirements in the Commission for the Accreditation of Birth Centers Indicators of Compliance.
  ⟨.duty, "The Commissioner", .yes, .no, "establish standards for review and approval of plans for clinics providing only birth center services, based on the facility requirements in the Commission for the Accreditation of Birth Centers Indicators of Compliance", [], (.fact "establish standards for review and approval of plans for clinics providing only birth center services, based on the facility requirements in the Commission for the Accreditation of Birth Centers Indicators of Compliance"), .review, 37473⟩,
  -- Clinics providing onlybirth center services shall be exempt from 105 CMR 140.103(E)(2).
  ⟨.duty, "Clinics providing onlybirth center services", .yes, .no, "be exempt from 105 CMR 140.103(E)(2)", [], (.fact "be exempt from 105 CMR 140.103(E)(2)"), .review, 37474⟩,
  -- (F) Each applicant shall include a description of the specific service as defined in 105 CMR 140.020 for which it is seeking licensure.
  ⟨.duty, "Each applicant", .yes, .no, "include a description of the specific service as defined in 105 CMR 140.020 for which it is seeking licensure", [], (.fact "include a description of the specific service as defined in 105 CMR 140.020 for which it is seeking licensure"), .review, 37475⟩,
  -- An applicant for a limited services clinic license shall include on the licensure application a description of the limited services it proposes to provide.
  ⟨.inclusion, "An applicant for a limited services clinic license", .yes, .no, "on the licensure application a description of the limited services it proposes to provide", [], (.fact "on the licensure application a description of the limited services it proposes to provide"), .draft, 37476⟩,
  -- (G) An applicant seeking licensure for a mobile service license shall include on the licensure application the following information:
  ⟨.inclusion, "An applicant seeking licensure for a mobile service license", .yes, .no, "on the licensure application the following information", [], (.fact "on the licensure application the following information"), .review, 37477⟩,
  -- (1) a description of the services to be provided by each mobile, portable, or mobile/portable unit;
  ⟨.statement, "", .yes, .no, "(1) a description of the services to be provided by each mobile, portable, or mobile/portable unit;", [], (.fact "(1) a description of the services to be provided by each mobile, portable, or mobile/portable unit;"), .nonoperative, 37478⟩,
  -- and (2) the proposed schedule for the provision of services by each unit or at each host site.
  ⟨.statement, "", .yes, .no, "and (2) the proposed schedule for the provision of services by each unit or at each host site.", [], (.fact "and (2) the proposed schedule for the provision of services by each unit or at each host site."), .nonoperative, 37479⟩,
  -- (H) Each clinic shall comply with all applicable state and federal statutes and regulations pertaining to health care facilities, including any applicable statutes and regulations of the Division of Medical Assistance.
  ⟨.duty, "Each clinic", .yes, .no, "comply with all applicable state and federal statutes and regulations pertaining to health care facilities, including any applicable statutes and regulations of the Division of Medical Assistance", [], (.fact "comply with all applicable state and federal statutes and regulations pertaining to health care facilities, including any applicable statutes and regulations of the Division of Medical Assistance"), .review, 37480⟩
]
def art2459 : Article := ⟨2459,"105 CMR 140.103",art2459p0⟩

-- 105 CMR 140.104 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2460p0 : Array Rule := #[
  -- (A) In the case of a transfer of ownership, the application shall be submitted no later than two business days following the transfer;
  ⟨.duty, "the application", (.fact "In the case of a transfer of ownership"), .no, "be submitted no later than two business days following the transfer", [⟨"no later than two business days",.le,2,1,"business day"⟩], (.both (.fact "be submitted") (.quantity "elapsed | no later than two business days following the transfer" ⟨"no later than two business days",.le,2,1,"business day"⟩)), .review, 37481⟩,
  -- provided, however, the Department will not accept an application from any owner who was not found suitable pursuant to 105 CMR 140.109.
  ⟨.ban, "provided, however, the Department", .yes, .no, "accept an application from any owner who was not found suitable pursuant to 105 CMR 140.109", [], (.fact "accept an application from any owner who was not found suitable pursuant to 105 CMR 140.109"), .review, 37482⟩,
  -- (B) Clinics shall submit applications for renewals at least 60 days prior to expiration of the license.
  ⟨.duty, "Clinics", .yes, .no, "submit applications for renewals at least 60 days prior to expiration of the license", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "submit applications for renewals at least 60 days prior to expiration of the license"), .review, 37483⟩
]
def art2460 : Article := ⟨2460,"105 CMR 140.104",art2460p0⟩

-- 105 CMR 140.105 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2461p0 : Array Rule := #[
  -- (A) A licensed clinic must notify the Department in writing of any proposed change in name or location of a facility at least 30 days prior to the change.
  ⟨.duty, "A licensed clinic", .yes, .no, "notify the Department in writing of any proposed change in name or location of a facility at least 30 days prior to the change", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "notify the Department in writing of any proposed change in name or location of a facility at least 30 days prior to the change"), .review, 37484⟩,
  -- A license shall not be transferred from one person or entity to another or from one location to another.
  ⟨.ban, "A license", .yes, .no, "be transferred from one person or entity to another or from one location to another", [], (.fact "be transferred from one person or entity to another or from one location to another"), .review, 37485⟩,
  -- (B) The proposed licensee shall submit a Notice of Intent form to acquire a clinic to the Department at least 30 calendar days in advance of any transfer of ownership.
  ⟨.duty, "The proposed licensee", .yes, .no, "submit a Notice of Intent form to acquire a clinic to the Department at least 30 calendar days in advance of any transfer of ownership", [], (.fact "submit a Notice of Intent form to acquire a clinic to the Department at least 30 calendar days in advance of any transfer of ownership"), .draft, 37486⟩,
  -- (C) Any person applying for a license as a result of any transfer of ownership shall file an application for licensure within two business days of the transfer.
  ⟨.duty, "Any person applying for a license as a result of any transfer of ownership", .yes, .no, "file an application for licensure within two business days of the transfer", [⟨"within two business days",.le,2,1,"business day"⟩], (.both (.fact "file an application for licensure") (.quantity "elapsed | within two business days of the transfer" ⟨"within two business days",.le,2,1,"business day"⟩)), .review, 37487⟩,
  -- If the Notice of Intent form was not timely filed, at the discretion of the Commissioner, an application received as a result of a transfer of ownership will not be considered as filed for 30 calendar days, or such longer period as the Commissioner shall designate in order to conduct a suitability review, after such application is received.
  ⟨.duty, "at the discretion of the Commissioner, an application received as a result of a transfer of ownership will not be considered as filed for 30 calendar days, or such longer period as the Commissioner", (.fact "If the Notice of Intent form was not timely filed"), .no, "designate in order to conduct a suitability review, after such application is received", [], (.fact "designate in order to conduct a suitability review, after such application is received"), .review, 37488⟩,
  -- (D) An application filed as a result of a transfer of ownership, if timely filed, shall have the effect of a license for a period of three months from the date of filing or until such time as the Department takes action on the application.
  ⟨.duty, "An application filed as a result of a transfer of ownership", (.fact "if timely filed"), .no, "have the effect of a license for a period of three months from the date of filing or until such time as the Department takes action on the application", [], (.fact "have the effect of a license for a period of three months from the date of filing or until such time as the Department takes action on the application"), .review, 37489⟩,
  -- If not timely filed, such an application shall not have such effect.
  ⟨.ban, "such an application", (.fact "If not timely filed"), .no, "have such effect", [], (.fact "have such effect"), .draft, 37490⟩,
  -- (E) Any notice of hearing, order or decision the Department or the Commissioner issues for a clinic prior to a transfer of ownership shall be effective against the former owner prior to such transfer and, where appropriate, the new owner, following such transfer, unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner.
  ⟨.construction, "Any notice of hearing, order or decision the Department or the Commissioner issues for a clinic prior to a transfer of ownership", (.fact "where appropriate, the new owner, following such transfer, unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner"), .no, "be effective against the former owner prior to such transfer and", [], (.fact "be effective against the former owner prior to such transfer and"), .review, 37491⟩,
  -- (F) A transfer of ownership shall not be recognized and the new owner shall not be considered suitable for licensure when the transfer is proposed or made to circumvent the effect and purposes of 105 CMR 140.000.
  ⟨.ban, "A transfer of ownership", (.fact "when the transfer is proposed or made to circumvent the effect and purposes of 105 CMR 140.000"), .no, "be recognized and the new owner shall not be considered suitable for licensure", [], (.fact "be recognized and the new owner shall not be considered suitable for licensure"), .review, 37492⟩,
  -- The Department shall consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 140.000:
  ⟨.duty, "The Department", .yes, .no, "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 140.000", [], (.fact "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 140.000"), .review, 37493⟩,
  -- (1) the transferor’s record of compliance with Department licensure laws and 105 CMR 140.000;
  ⟨.statement, "", .yes, .no, "(1) the transferor’s record of compliance with Department licensure laws and 105 CMR 140.000;", [], (.fact "(1) the transferor’s record of compliance with Department licensure laws and 105 CMR 140.000;"), .nonoperative, 37494⟩,
  -- (2) the transferor’s current licensure status;
  ⟨.statement, "", .yes, .no, "(2) the transferor’s current licensure status;", [], (.fact "(2) the transferor’s current licensure status;"), .nonoperative, 37495⟩,
  -- (3) the transferor’s familial, business and/or financial relation to the transferee;
  ⟨.statement, "", .yes, .no, "(3) the transferor’s familial, business and/or financial relation to the transferee;", [], (.fact "(3) the transferor’s familial, business and/or financial relation to the transferee;"), .nonoperative, 37496⟩,
  -- (4) the terms of the transfer; and
  ⟨.statement, "", .yes, .no, "(4) the terms of the transfer; and", [], (.fact "(4) the terms of the transfer; and"), .nonoperative, 37497⟩,
  -- (5) the consequences of the transfer.
  ⟨.statement, "", .yes, .no, "(5) the consequences of the transfer.", [], (.fact "(5) the consequences of the transfer."), .nonoperative, 37498⟩,
  -- (G) To transfer ownership, an ambulatory surgery center must comply with any additional procedures set forth in 105 CMR 100.000 Determination of Need.
  ⟨.duty, "To transfer ownership, an ambulatory surgery center", .yes, .no, "comply with any additional procedures set forth in 105 CMR 100.000 Determination of Need", [], (.fact "comply with any additional procedures set forth in 105 CMR 100.000 Determination of Need"), .review, 37499⟩
]
def art2461 : Article := ⟨2461,"105 CMR 140.105",art2461p0⟩

-- 105 CMR 140.106 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2462p0 : Array Rule := #[
  -- (A) The Department shall not accept an application for an original or renewal license unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "accept an application for an original or renewal license", [], (.fact "accept an application for an original or renewal license"), .review, 37500⟩,
  -- (1) the application includes all information required by the Department;
  ⟨.inclusion, "the application", .yes, .no, "all information required by the Department", [], (.fact "all information required by the Department"), .review, 37501⟩,
  -- (2) the application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 140.000;
  ⟨.statement, "", .yes, .no, "(2) the application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 140.000;", [], (.fact "(2) the application and all required attachments and statements submitted by the applicant meet the requirements of 105 CMR 140.000;"), .nonoperative, 37502⟩,
  -- and (3) the applicant has paid all required fees.
  ⟨.statement, "", .yes, .no, "and (3) the applicant has paid all required fees.", [], (.fact "and (3) the applicant has paid all required fees."), .nonoperative, 37503⟩,
  -- (B) In the case of the transfer of ownership of a clinic, the application of the new owner for a license shall not have the effect of a license for a period of three months (or until such time as the Department takes action on the application) when the application is not filed in accordance with 105 CMR 140.106(A).
  ⟨.ban, "the application of the new owner for a license", (.both (.fact "In the case of the transfer of ownership of a clinic") (.fact "when the application is not filed in accordance with 105 CMR 140.106(A)")), .no, "have the effect of a license for a period of three months (or until such time as the Department takes action on the application)", [], (.fact "have the effect of a license for a period of three months (or until such time as the Department takes action on the application)"), .review, 37504⟩
]
def art2462 : Article := ⟨2462,"105 CMR 140.106",art2462p0⟩

-- 105 CMR 140.107 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2463p0 : Array Rule := #[
  -- Each licensee shall keep current all ownership or control information submitted under the requirements of 105 CMR 140.000 or otherwise required by the Commissioner.
  ⟨.duty, "Each licensee", .yes, .no, "keep current all ownership or control information submitted under the requirements of 105 CMR 140.000 or otherwise required by the Commissioner", [], (.fact "keep current all ownership or control information submitted under the requirements of 105 CMR 140.000 or otherwise required by the Commissioner"), .review, 37505⟩,
  -- Each licensee shall file any document that amends, supplements, updates or otherwise alters any ownership or control document with the Department within 30 calendar days of the execution thereof.
  ⟨.duty, "Each licensee", .yes, .no, "file any document that amends, supplements, updates or otherwise alters any ownership or control document with the Department within 30 calendar days of the execution thereof", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "file any document that amends, supplements, updates or otherwise alters any ownership or control document with the Department within 30 calendar days of the execution thereof"), .review, 37506⟩,
  -- Each licensee shall file any changes in, or additions to, the content of the information contained in any ownership or control document required to be filed to the Department within 30 calendar days of such change or addition.
  ⟨.duty, "Each licensee", .yes, .no, "file any changes in, or additions to, the content of the information contained in any ownership or control document required to be filed to the Department within 30 calendar days of such change or addition", [⟨"within 30 calendar days",.le,30,1,"calendar day"⟩], (.fact "file any changes in, or additions to, the content of the information contained in any ownership or control document required to be filed to the Department within 30 calendar days of such change or addition"), .review, 37507⟩
]
def art2463 : Article := ⟨2463,"105 CMR 140.107",art2463p0⟩

-- 105 CMR 140.108 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2464p0 : Array Rule := #[
  -- The Department shall not approve an application for original or renewal license, unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "approve an application for original or renewal license", [], (.fact "approve an application for original or renewal license"), .review, 37508⟩,
  -- (A) the Department has conducted an inspection or other investigation of the facility and has determined the applicant complies with all applicable provisions in 105 CMR 140.000;
  ⟨.statement, "", .yes, .no, "(A) the Department has conducted an inspection or other investigation of the facility and has determined the applicant complies with all applicable provisions in 105 CMR 140.000;", [], (.fact "(A) the Department has conducted an inspection or other investigation of the facility and has determined the applicant complies with all applicable provisions in 105 CMR 140.000;"), .nonoperative, 37509⟩,
  -- (B) the Commissioner has conducted an investigation of the proposed licensee(s) and determined each proposed licensee is suitable and responsible to establish or maintain a clinic;
  ⟨.statement, "", .yes, .no, "(B) the Commissioner has conducted an investigation of the proposed licensee(s) and determined each proposed licensee is suitable and responsible to establish or maintain a clinic;", [], (.fact "(B) the Commissioner has conducted an investigation of the proposed licensee(s) and determined each proposed licensee is suitable and responsible to establish or maintain a clinic;"), .nonoperative, 37510⟩,
  -- and (C) in the case of original licensure or addition of a satellite unit, the Department has determined there is need for the facility at the designated location if the facility is subject to determination of need pursuant to M.G.L. c. 111, § 51.
  ⟨.scope, "and (C) in the case of original licensure or addition of a satellite unit, the Department has determined there is need for the facility at the designated location", (.fact "if the facility"), .no, "determination of need pursuant to M.G.L. c. 111, § 51", [], (.fact "determination of need pursuant to M.G.L. c. 111, § 51"), .review, 37511⟩
]
def art2464 : Article := ⟨2464,"105 CMR 140.108",art2464p0⟩

-- 105 CMR 140.109 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2465p0 : Array Rule := #[
  -- (A) In determining whether an applicant is responsible and suitable to be granted a clinic license, the Department shall consider all relevant information including, but not limited to, the following:
  ⟨.duty, "In determining whether an applicant is responsible and suitable to be granted a clinic license, the Department", .yes, .no, "consider all relevant information including, but not limited to, the following", [], (.fact "consider all relevant information including, but not limited to, the following"), .review, 37512⟩,
  -- (1) the proposed licensee’s history of prior compliance with Massachusetts state laws and regulations governing health facility operation.
  ⟨.statement, "", .yes, .no, "(1) the proposed licensee’s history of prior compliance with Massachusetts state laws and regulations governing health facility operation.", [], (.fact "(1) the proposed licensee’s history of prior compliance with Massachusetts state laws and regulations governing health facility operation."), .nonoperative, 37513⟩,
  -- Assessment of this factor shall include the ability and willingness of the proposed licensee to take corrective action when notified by the Department of any regulatory violations;
  ⟨.inclusion, "Assessment of this factor", (.fact "when notified by the Department of any regulatory violations"), .no, "the ability and willingness of the proposed licensee to take corrective action", [], (.fact "the ability and willingness of the proposed licensee to take corrective action"), .review, 37514⟩,
  -- (2) the proposed licensee’s financial capacity to provide services in compliance with state law and 105 CMR 140.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;
  ⟨.statement, "", .yes, .no, "(2) the proposed licensee’s financial capacity to provide services in compliance with state law and 105 CMR 140.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;", [], (.fact "(2) the proposed licensee’s financial capacity to provide services in compliance with state law and 105 CMR 140.000 as evidenced by sufficiency of present resources and assessment of past history, including financial involvement with health care facilities that have filed petitions for bankruptcy;"), .nonoperative, 37515⟩,
  -- (3) the history of criminal conduct of the proposed licensee and clinic administrator, officers and directors as evidenced by criminal proceedings against those individuals resulting in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;
  ⟨.statement, "", .yes, .no, "(3) the history of criminal conduct of the proposed licensee and clinic administrator, officers and directors as evidenced by criminal proceedings against those individuals resulting in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;", [], (.fact "(3) the history of criminal conduct of the proposed licensee and clinic administrator, officers and directors as evidenced by criminal proceedings against those individuals resulting in convictions, or guilty pleas, or pleas of nolo contendere, or admission of sufficient facts;"), .nonoperative, 37516⟩,
  -- and (4) the proposed licensee’s history of suspension, revocation, or refusal to grant or renew a health care facility license in other jurisdictions, or suspension, revocation or refusal of certification for Medicaid or Medicare to the proposed licensee.
  ⟨.statement, "", .yes, .no, "and (4) the proposed licensee’s history of suspension, revocation, or refusal to grant or renew a health care facility license in other jurisdictions, or suspension, revocation or refusal of certification for Medicaid or Medicare to the proposed licensee.", [], (.fact "and (4) the proposed licensee’s history of suspension, revocation, or refusal to grant or renew a health care facility license in other jurisdictions, or suspension, revocation or refusal of certification for Medicaid or Medicare to the proposed licensee."), .nonoperative, 37517⟩,
  -- (B) The Commissioner will consider the evidence produced and make licensure recommendations accordingly.
  ⟨.procedure, "The Commissioner", .yes, .no, "consider the evidence produced and make licensure recommendations accordingly", [], (.fact "consider the evidence produced and make licensure recommendations accordingly"), .review, 37518⟩
]
def art2465 : Article := ⟨2465,"105 CMR 140.109",art2465p0⟩

-- 105 CMR 140.110 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2466p0 : Array Rule := #[
  -- The Department or its agents may visit and inspect a clinic, satellite, or mobile or portable unit subject to licensure under M.G.L. c. 111, § 51 at any time without prior notice in order to determine the clinic’s compliance with state law and 105 CMR 140.000.
  ⟨.permission, "The Department or its agents", (.fact "subject to licensure under M.G.L. c. 111, § 51 at any time without prior notice in order to determine the clinic’s compliance with state law and 105 CMR 140.000"), .no, "visit and inspect a clinic, satellite, or mobile or portable unit", [], (.fact "visit and inspect a clinic, satellite, or mobile or portable unit"), .review, 37519⟩,
  -- All parts of the clinic, satellite, or mobile or portable unit (including the site of any mental health outreach program), all staff and activities, and all records are subject to such visit and inspection.
  ⟨.scope, "All parts of the clinic, satellite, or mobile or portable unit (including the site of any mental health outreach program), all staff and activities, and all records", .yes, .no, "such visit and inspection", [], (.fact "such visit and inspection"), .review, 37520⟩
]
def art2466 : Article := ⟨2466,"105 CMR 140.110",art2466p0⟩

-- 105 CMR 140.1100 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2467p0 : Array Rule := #[
  -- 140.1200: Definitions Applicable to 105 CMR 140.1201 140.1201: Provision of Information on Palliative Care and End-of-life Options 140.1300: Severability LICENSURE OF CLINICS
  ⟨.scope, "140.1200: Definitions", .yes, .no, "105 CMR 140.1201 140.1201: Provision of Information on Palliative Care and End-of-life Options 140.1300: Severability LICENSURE OF CLINICS", [], (.fact "105 CMR 140.1201 140.1201: Provision of Information on Palliative Care and End-of-life Options 140.1300: Severability LICENSURE OF CLINICS"), .review, 37521⟩
]
def art2467 : Article := ⟨2467,"105 CMR 140.1100",art2467p0⟩

-- 105 CMR 140.111 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2468p0 : Array Rule := #[
  -- The Department shall make an inspection or other investigation prior to the issuance of every license.
  ⟨.duty, "The Department", .yes, .no, "make an inspection or other investigation prior to the issuance of every license", [], (.fact "make an inspection or other investigation prior to the issuance of every license"), .review, 37522⟩,
  -- Additional inspections may be made, consistent with the availability of staff, whenever the Commissioner deems it necessary for the enforcement of 105 CMR 140.000.
  ⟨.permission, "Additional inspections", (.fact "whenever the Commissioner deems it necessary for the enforcement of 105 CMR 140.000"), .no, "be made, consistent with the availability of staff", [], (.fact "be made, consistent with the availability of staff"), .review, 37523⟩
]
def art2468 : Article := ⟨2468,"105 CMR 140.111",art2468p0⟩

-- 105 CMR 140.112 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2469p0 : Array Rule := #[
  -- After every inspection in which any violation of 105 CMR 140.000 is observed, the Commissioner shall prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the clinic.
  ⟨.duty, "the Commissioner", (.fact "After every inspection in which any violation of 105 CMR 140.000 is observed"), .no, "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the clinic", [], (.fact "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the clinic"), .review, 37524⟩
]
def art2469 : Article := ⟨2469,"105 CMR 140.112",art2469p0⟩

-- 105 CMR 140.113 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2470p0 : Array Rule := #[
  -- (A) A clinic shall submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 140.112 within ten calendar days after receipt of the deficiency statement.
  ⟨.duty, "A clinic", .yes, .no, "submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 140.112 within ten calendar days after receipt of the deficiency statement", [⟨"within ten calendar days",.le,10,1,"calendar day"⟩], (.both (.fact "submit to the Commissioner a written plan of correction of violations cited in a deficiency statement prepared pursuant to 105 CMR 140.112") (.quantity "elapsed | within ten calendar days after receipt of the deficiency statement" ⟨"within ten calendar days",.le,10,1,"calendar day"⟩)), .review, 37525⟩,
  -- (B) Every plan of correction shall set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 140.000 will be achieved.
  ⟨.duty, "Every plan of correction", .yes, .no, "set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 140.000 will be achieved", [], (.fact "set forth, with respect to each deficiency, the specific corrective step(s) to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 140.000 will be achieved"), .review, 37526⟩,
  -- The timetable and the compliance dates shall be consistent with achievement of compliance in the most expeditious manner possible.
  ⟨.duty, "The timetable and the compliance dates", .yes, .no, "be consistent with achievement of compliance in the most expeditious manner possible", [], (.fact "be consistent with achievement of compliance in the most expeditious manner possible"), .review, 37527⟩,
  -- (C) The Department shall review the plan of correction for compliance with the requirements of 105 CMR 140.113(B) and will notify the licensee of either the acceptance or rejection of the plan.
  ⟨.duty, "The Department", .yes, .no, "review the plan of correction for compliance with the requirements of 105 CMR 140.113(B) and will notify the licensee of either the acceptance or rejection of the plan", [], (.fact "review the plan of correction for compliance with the requirements of 105 CMR 140.113(B) and will notify the licensee of either the acceptance or rejection of the plan"), .review, 37528⟩,
  -- An unacceptable plan must be amended and resubmitted within five calendar days of the date of notice.
  ⟨.duty, "An unacceptable plan", .yes, .no, "be amended and resubmitted within five calendar days of the date of notice", [⟨"within five calendar days",.le,5,1,"calendar day"⟩], (.fact "be amended and resubmitted within five calendar days of the date of notice"), .review, 37529⟩
]
def art2470 : Article := ⟨2470,"105 CMR 140.113",art2470p0⟩

-- 105 CMR 140.120 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2471p0 : Array Rule := #[
  -- Upon the approval of the application for a license, the Department shall issue a clinic license to the applicant.
  ⟨.duty, "the Department", (.fact "Upon the approval of the application for a license"), .no, "issue a clinic license to the applicant", [], (.fact "issue a clinic license to the applicant"), .draft, 37530⟩,
  -- Every license shall state the name and address of the clinic if either differs from that of the licensee;
  ⟨.duty, "Every license", (.fact "if either differs from that of the licensee"), .no, "state the name and address of the clinic", [], (.fact "state the name and address of the clinic"), .review, 37531⟩,
  -- the period of licensure; the specific service(s) the clinic is licensed to deliver;
  ⟨.statement, "", .yes, .no, "the period of licensure; the specific service(s) the clinic is licensed to deliver;", [], (.fact "the period of licensure; the specific service(s) the clinic is licensed to deliver;"), .nonoperative, 37532⟩,
  -- and the name and address of any satellite clinic.
  ⟨.statement, "", .yes, .no, "and the name and address of any satellite clinic.", [], (.fact "and the name and address of any satellite clinic."), .nonoperative, 37533⟩,
  -- In the case of a clinic providing mobile medical services, the license shall state the name and address of the clinic, including address of the administrative offices, if separate from the site(s) of service, and the name and address of the host locations.
  ⟨.duty, "the license", (.both (.fact "In the case of a clinic providing mobile medical services") (.fact "if separate from the site(s) of service, and the name and address of the host locations")), .no, "state the name and address of the clinic, including address of the administrative offices", [], (.fact "state the name and address of the clinic, including address of the administrative offices"), .review, 37534⟩
]
def art2471 : Article := ⟨2471,"105 CMR 140.120",art2471p0⟩

-- 105 CMR 140.1200 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2472p0 : Array Rule := #[
  -- The following definitions apply to 105 CMR 140.1201: Appropriate Patient.
  ⟨.definition, "", .yes, .no, "to 105 CMR 140.1201: Appropriate Patient", [], (.fact "to 105 CMR 140.1201: Appropriate Patient"), .review, 37535⟩,
  -- A patient whose attending health care practitioner has:
  ⟨.statement, "", .yes, .no, "A patient whose attending health care practitioner has:", [], (.fact "A patient whose attending health care practitioner has:"), .nonoperative, 37536⟩,
  -- (1) diagnosed a terminal illness or condition reasonably expected to cause the patient’s death within six months, whether or not treatment is provided, provided the attending health care practitioner determines discussion of the palliative care services is not contraindicated;
  ⟨.statement, "", .yes, .no, "(1) diagnosed a terminal illness or condition reasonably expected to cause the patient’s death within six months, whether or not treatment is provided, provided the attending health care practitioner determines discussion of the palliative care services is not contraindicated;", [], (.fact "(1) diagnosed a terminal illness or condition reasonably expected to cause the patient’s death within six months, whether or not treatment is provided, provided the attending health care practitioner determines discussion of the palliative care services is not contraindicated;"), .nonoperative, 37537⟩,
  -- or (2) determined that discussion of palliative care services is consistent with the patient’s clinical and other circumstances and the patient’s reasonably known wishes and beliefs.
  ⟨.statement, "", .yes, .no, "or (2) determined that discussion of palliative care services is consistent with the patient’s clinical and other circumstances and the patient’s reasonably known wishes and beliefs.", [], (.fact "or (2) determined that discussion of palliative care services is consistent with the patient’s clinical and other circumstances and the patient’s reasonably known wishes and beliefs."), .nonoperative, 37538⟩,
  -- Attending Health Care Practitioner.
  ⟨.statement, "", .yes, .no, "Attending Health Care Practitioner.", [], (.fact "Attending Health Care Practitioner."), .nonoperative, 37539⟩,
  -- A physician, nurse practitioner, or physician assistant who has primary responsibility for the care and treatment of the patient within or on behalf of the clinic;
  ⟨.statement, "", .yes, .no, "A physician, nurse practitioner, or physician assistant who has primary responsibility for the care and treatment of the patient within or on behalf of the clinic;", [], (.fact "A physician, nurse practitioner, or physician assistant who has primary responsibility for the care and treatment of the patient within or on behalf of the clinic;"), .nonoperative, 37540⟩,
  -- provided if more than one physician, nurse practitioner, or physician assistant share that responsibility, each of them shall have a responsibility under 105 CMR 140.1201, unless there is an agreement to assign that responsibility to one such person.
  ⟨.duty, "provided nurse practitioner, or physician assistant share", (.both (.fact "if more than one physician") (.fact "that responsibility, each of them")), (.fact "unless there is an agreement to assign that responsibility to one such person"), "have a responsibility under 105 CMR 140.1201", [], (.fact "have a responsibility under 105 CMR 140.1201"), .review, 37541⟩,
  -- Hospice Care Services. Care provided by an entity licensed pursuant to 105 CMR 141.000.
  ⟨.statement, "", .yes, .no, "Hospice Care Services. Care provided by an entity licensed pursuant to 105 CMR 141.000.", [], (.fact "Hospice Care Services. Care provided by an entity licensed pursuant to 105 CMR 141.000."), .nonoperative, 37542⟩,
  -- Palliative Care. The attempt to prevent or relieve pain and suffering and to enhance the patient’s quality of life and may include, but is not limited to, interdisciplinary end-of-life care and consultation with patients and family members.
  ⟨.permission, "Palliative Care. The attempt to prevent or relieve pain and suffering and to enhance the patient’s quality of life and", .yes, .no, "include, but is not limited to, interdisciplinary end-of-life care and consultation with patients and family members", [], (.fact "include, but is not limited to, interdisciplinary end-of-life care and consultation with patients and family members"), .review, 37543⟩
]
def art2472 : Article := ⟨2472,"105 CMR 140.1200",art2472p0⟩

-- 105 CMR 140.1201 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2473p0 : Array Rule := #[
  -- (A) Each clinic shall distribute to appropriate patients in its care, directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options.
  ⟨.duty, "Each clinic", .yes, .no, "distribute to appropriate patients in its care, directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options", [], (.fact "distribute to appropriate patients in its care, directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options"), .review, 37544⟩,
  -- This obligation shall be fulfilled by providing the patient with:
  ⟨.duty, "This obligation", .yes, .no, "be fulfilled by providing the patient with", [], (.fact "be fulfilled by providing the patient with"), .review, 37545⟩,
  -- (1) A Department-issued informational pamphlet;
  ⟨.statement, "", .yes, .no, "(1) A Department-issued informational pamphlet;", [], (.fact "(1) A Department-issued informational pamphlet;"), .nonoperative, 37546⟩,
  -- or (2) A similar informational pamphlet that meets the specifications in 105 CMR 140.1201(B).
  ⟨.statement, "", .yes, .no, "or (2) A similar informational pamphlet that meets the specifications in 105 CMR 140.1201(B).", [], (.fact "or (2) A similar informational pamphlet that meets the specifications in 105 CMR 140.1201(B)."), .nonoperative, 37547⟩,
  -- (B) At a minimum, the informational pamphlet shall include:
  ⟨.inclusion, "At a minimum, the informational pamphlet", .yes, .no, "(B) At a minimum, the informational pamphlet shall include:", [], (.fact "(B) At a minimum, the informational pamphlet shall include:"), .review, 37548⟩,
  -- (1) A definition and explanation of advanced care planning, palliative care services and hospice services;
  ⟨.statement, "", .yes, .no, "(1) A definition and explanation of advanced care planning, palliative care services and hospice services;", [], (.fact "(1) A definition and explanation of advanced care planning, palliative care services and hospice services;"), .nonoperative, 37549⟩,
  -- and (2) All other requirements as defined in guidelines of the Department.
  ⟨.definition, "and (2) All other requirements", .yes, .no, "guidelines of the Department", [], (.fact "guidelines of the Department"), .review, 37550⟩,
  -- (C) Each clinic shall provide its attending health care practitioners the information in 105 CMR 140.1201(A) for distribution to appropriate patients in a timely manner.
  ⟨.duty, "Each clinic", .yes, .no, "provide its attending health care practitioners the information in 105 CMR 140.1201(A) for distribution to appropriate patients in a timely manner", [], (.fact "provide its attending health care practitioners the information in 105 CMR 140.1201(A) for distribution to appropriate patients in a timely manner"), .review, 37551⟩,
  -- (D) Each clinic shall have a policy to guide its attending health care practitioners for identifying appropriate patients and ensuring they receive an informational pamphlet.
  ⟨.duty, "Each clinic", .yes, .no, "have a policy to guide its attending health care practitioners for identifying appropriate patients and ensuring they receive an informational pamphlet", [], (.fact "have a policy to guide its attending health care practitioners for identifying appropriate patients and ensuring they receive an informational pamphlet"), .review, 37552⟩,
  -- Such policies shall be made available to the Department upon request.
  ⟨.duty, "Such policies", (.fact "upon request"), .no, "be made available to the Department", [], (.fact "be made available to the Department"), .review, 37553⟩,
  -- (E) Each clinic shall inform all physicians, nurse practitioners, and physician assistants providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to patients with a terminal illness or condition.
  ⟨.duty, "Each clinic", .yes, .no, "inform all physicians, nurse practitioners, and physician assistants providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to patients with a terminal illness or condition", [], (.fact "inform all physicians, nurse practitioners, and physician assistants providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to patients with a terminal illness or condition"), .review, 37554⟩,
  -- (F) Where the patient lacks capacity to reasonably understand and make informed decisions, the information in 105 CMR 140.1201(A) shall be provided to the person with legal authority to make health care decisions for that patient.
  ⟨.duty, "the information in 105 CMR 140.1201(A)", (.fact "Where the patient lacks capacity to reasonably understand and make informed decisions"), .no, "be provided to the person with legal authority to make health care decisions for that patient", [], (.fact "be provided to the person with legal authority to make health care decisions for that patient"), .review, 37555⟩,
  -- (G) The clinic shall make available to the Department proof it is in compliance with 105 CMR 140.1201(A) and (C) through (E) upon request or at the time of inspection.
  ⟨.duty, "The clinic", (.fact "upon request or at the time of inspection"), .no, "make available to the Department proof it is in compliance with 105 CMR 140.1201(A) and (C) through (E)", [], (.fact "make available to the Department proof it is in compliance with 105 CMR 140.1201(A) and (C) through (E)"), .review, 37556⟩
]
def art2473 : Article := ⟨2473,"105 CMR 140.1201",art2473p0⟩

-- 105 CMR 140.121 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2474p0 : Array Rule := #[
  -- (A) The Department shall issue a clinic license for a period of two years.
  ⟨.duty, "The Department", .yes, .no, "issue a clinic license for a period of two years", [], (.fact "issue a clinic license for a period of two years"), .draft, 37557⟩,
  -- (B) Provided a licensed clinic submits a timely application for a renewal license, its previous license shall be valid until the Department acts on its renewal application.
  ⟨.construction, "Provided a licensed clinic submits a timely application for a renewal license, its previous license", .yes, .no, "be valid until the Department acts on its renewal application", [], (.fact "be valid until the Department acts on its renewal application"), .review, 37558⟩
]
def art2474 : Article := ⟨2474,"105 CMR 140.121",art2474p0⟩

-- 105 CMR 140.122 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2475p0 : Array Rule := #[
  -- A license is valid only for the premises and the specific services authorized by the Department.
  ⟨.statement, "", .yes, .no, "A license is valid only for the premises and the specific services authorized by the Department.", [], (.fact "A license is valid only for the premises and the specific services authorized by the Department."), .nonoperative, 37559⟩
]
def art2475 : Article := ⟨2475,"105 CMR 140.122",art2475p0⟩

-- 105 CMR 140.123 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2476p0 : Array Rule := #[
  -- The current license from the Department, or a copy thereof, shall be posted in a conspicuous place in the clinic, and in any of its satellites or mobile services sites.
  ⟨.duty, "The current license from the Department, or a copy thereof", .yes, .no, "be posted in a conspicuous place in the clinic, and in any of its satellites or mobile services sites", [], (.fact "be posted in a conspicuous place in the clinic, and in any of its satellites or mobile services sites"), .review, 37560⟩
]
def art2476 : Article := ⟨2476,"105 CMR 140.123",art2476p0⟩

-- 105 CMR 140.130 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2477p0 : Array Rule := #[
  -- The Commissioner may summarily suspend a clinic’s license or a part of its license covering a specific service or specific services, if he or she decides the continuation in operation of the clinic or the specific service(s) poses an imminent risk to the safety or proper health care of the clinic’s patients.
  ⟨.permission, "The Commissioner", (.fact "if he or she decides the continuation in operation of the clinic or the specific service(s) poses an imminent risk to the safety or proper health care of the clinic’s patients"), .no, "summarily suspend a clinic’s license or a part of its license covering a specific service or specific services", [], (.fact "summarily suspend a clinic’s license or a part of its license covering a specific service or specific services"), .review, 37561⟩
]
def art2477 : Article := ⟨2477,"105 CMR 140.130",art2477p0⟩

-- 105 CMR 140.1300 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2478p0 : Array Rule := #[
  -- The provisions of 105 CMR 140.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 140.000", .yes, .no, "The provisions of 105 CMR 140.000 are severable.", [], (.fact "The provisions of 105 CMR 140.000 are severable."), .review, 37562⟩,
  -- If any provision of 105 CMR 140.000 is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision of 105 CMR 140.000 is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 37563⟩,
  -- REGULATORY AUTHORITY 105 CMR 140.000: M.G.L. c. 111, §§ 3 and 51 through 56.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 140.000: M.G.L. c. 111, §§ 3 and 51 through 56.", [], (.fact "REGULATORY AUTHORITY 105 CMR 140.000: M.G.L. c. 111, §§ 3 and 51 through 56."), .nonoperative, 37564⟩
]
def art2478 : Article := ⟨2478,"105 CMR 140.1300",art2478p0⟩

-- 105 CMR 140.131 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2479p0 : Array Rule := #[
  -- Each of the following, in and of itself, shall constitute full and adequate grounds on which to deny, revoke, or refuse to renew a license to operate a clinic in whole or in part with respect to a specific service or specific services or a part or parts thereof:
  ⟨.construction, "Each of the following, in and of itself", .yes, .no, "constitute full and adequate grounds on which to deny, revoke, or refuse to renew a license to operate a clinic in whole or in part with respect to a specific service or specific services or a part or parts thereof", [], (.fact "constitute full and adequate grounds on which to deny, revoke, or refuse to renew a license to operate a clinic in whole or in part with respect to a specific service or specific services or a part or parts thereof"), .review, 37565⟩,
  -- (A) Lack of legal capacity to provide the service(s) to be covered by a license.
  ⟨.statement, "", .yes, .no, "(A) Lack of legal capacity to provide the service(s) to be covered by a license.", [], (.fact "(A) Lack of legal capacity to provide the service(s) to be covered by a license."), .nonoperative, 37566⟩,
  -- (B) Lack of responsibility and suitability to operate a clinic.
  ⟨.statement, "", .yes, .no, "(B) Lack of responsibility and suitability to operate a clinic.", [], (.fact "(B) Lack of responsibility and suitability to operate a clinic."), .nonoperative, 37567⟩,
  -- (C) Failure to submit the required license fee.
  ⟨.statement, "", .yes, .no, "(C) Failure to submit the required license fee.", [], (.fact "(C) Failure to submit the required license fee."), .nonoperative, 37568⟩,
  -- (D) Violation of any state or federal statute or regulation pertaining to operation of the clinic.
  ⟨.statement, "", .yes, .no, "(D) Violation of any state or federal statute or regulation pertaining to operation of the clinic.", [], (.fact "(D) Violation of any state or federal statute or regulation pertaining to operation of the clinic."), .nonoperative, 37569⟩,
  -- (E) Violation of any applicable provision of 105 CMR 140.000 and:
  ⟨.statement, "", .yes, .no, "(E) Violation of any applicable provision of 105 CMR 140.000 and:", [], (.fact "(E) Violation of any applicable provision of 105 CMR 140.000 and:"), .nonoperative, 37570⟩,
  -- (1) Failure to submit an acceptable plan of correction pursuant to 105 CMR 140.113;
  ⟨.statement, "", .yes, .no, "(1) Failure to submit an acceptable plan of correction pursuant to 105 CMR 140.113;", [], (.fact "(1) Failure to submit an acceptable plan of correction pursuant to 105 CMR 140.113;"), .nonoperative, 37571⟩,
  -- or (2) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department.
  ⟨.statement, "", .yes, .no, "or (2) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department.", [], (.fact "or (2) Failure to remedy or correct a cited violation by the date specified in the plan of correction as accepted or modified by the Department."), .nonoperative, 37572⟩,
  -- (F) Willful misrepresentation of information or data submitted to the Department or any other agency of the Commonwealth.
  ⟨.statement, "", .yes, .no, "(F) Willful misrepresentation of information or data submitted to the Department or any other agency of the Commonwealth.", [], (.fact "(F) Willful misrepresentation of information or data submitted to the Department or any other agency of the Commonwealth."), .nonoperative, 37573⟩,
  -- (G) Denial of the right of agents of the Department to visit and inspect.
  ⟨.statement, "", .yes, .no, "(G) Denial of the right of agents of the Department to visit and inspect.", [], (.fact "(G) Denial of the right of agents of the Department to visit and inspect."), .nonoperative, 37574⟩,
  -- (H) Provision of services as defined in 105 CMR 140.020 for which the clinic is not licensed.
  ⟨.definition, "Provision of services", .yes, .no, "105 CMR 140.020 for which the clinic is not licensed", [], (.fact "105 CMR 140.020 for which the clinic is not licensed"), .review, 37575⟩
]
def art2479 : Article := ⟨2479,"105 CMR 140.131",art2479p0⟩

-- 105 CMR 140.132 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2480p0 : Array Rule := #[
  -- (A) Suspension of a License. (1) Upon suspension of a license or any part thereof, the Commissioner shall give the licensee written notice thereof, stating the reason(s) for the suspension.
  ⟨.duty, "Suspension of a License. (1) the Commissioner", (.fact "Upon suspension of a license or any part thereof"), .no, "give the licensee written notice thereof, stating the reason(s) for the suspension", [], (.fact "give the licensee written notice thereof, stating the reason(s) for the suspension"), .review, 37576⟩,
  -- The suspension shall take effect immediately upon issuance of the notice.
  ⟨.construction, "The suspension", (.fact "upon issuance of the notice"), .no, "take effect immediately", [], (.fact "take effect immediately"), .review, 37577⟩,
  -- (2) The Department shall initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension.
  ⟨.duty, "The Department", .yes, .no, "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension", [⟨"no later than 21 calendar days",.le,21,1,"calendar day"⟩], (.fact "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension"), .review, 37578⟩,
  -- (3) In cases of suspension of a license, the hearing officer shall determine whether the Department has proved by a preponderance of the evidence there existed, immediately prior to or at the time of the suspension, an imminent risk to the safety or proper health care of the clinic’s patients.
  ⟨.duty, "In cases of suspension of a license, the hearing officer", .yes, .no, "determine whether the Department has proved by a preponderance of the evidence there existed, immediately prior to or at the time of the suspension, an imminent risk to the safety or proper health care of the clinic’s patients", [], (.fact "determine whether the Department has proved by a preponderance of the evidence there existed, immediately prior to or at the time of the suspension, an imminent risk to the safety or proper health care of the clinic’s patients"), .review, 37579⟩,
  -- (B) Revocation of or Refusal to Renew License.
  ⟨.statement, "", .yes, .no, "(B) Revocation of or Refusal to Renew License.", [], (.fact "(B) Revocation of or Refusal to Renew License."), .nonoperative, 37580⟩,
  -- (1) A license may be revoked or refused renewal in whole or in part only after a hearing as required by M.G.L. c. 111, § 51.
  ⟨.permission, "A license", .yes, .no, "be revoked or refused renewal in whole or in part only after a hearing as required by M.G.L. c. 111, § 51", [], (.fact "be revoked or refused renewal in whole or in part only after a hearing as required by M.G.L. c. 111, § 51"), .review, 37581⟩,
  -- (2) If the Commissioner determines a licensee is not suitable or responsible or a license should be revoked or refused renewal pursuant to 105 CMR 140.000, the Commissioner shall initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.duty, "the Commissioner", (.fact "If the Commissioner determines a licensee is not suitable or responsible or a license should be revoked or refused renewal pursuant to 105 CMR 140.000"), .no, "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [], (.fact "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 37582⟩,
  -- (3) In cases of revocation of or refusal to renew a license, the hearing officer shall determine whether the Department has proved by a preponderance of the evidence the licensee is not suitable or responsible and/or the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure.
  ⟨.duty, "In cases of revocation of or refusal to renew a license, the hearing officer", .yes, .no, "determine whether the Department has proved by a preponderance of the evidence the licensee is not suitable or responsible and/or the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure", [], (.fact "determine whether the Department has proved by a preponderance of the evidence the licensee is not suitable or responsible and/or the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure"), .review, 37583⟩,
  -- (C) License Denial. (1) Upon receipt of notice that an application for original licensure has been denied, a proposed licensee may appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.permission, "License Denial. (1) a proposed licensee", (.fact "Upon receipt of notice that an application for original licensure has been denied"), .no, "appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [], (.fact "appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 37584⟩,
  -- (2) In cases of denial of an original license, the hearing officer shall determine whether the the applicant has proved by a preponderance of the evidence the proposed licensee is suitable and responsible for licensure under M.G.L. c. 111, § 51, and 105 CMR 140.000.
  ⟨.duty, "In cases of denial of an original license, the hearing officer", .yes, .no, "determine whether the the applicant has proved by a preponderance of the evidence the proposed licensee is suitable and responsible for licensure under M.G.L. c. 111, § 51, and 105 CMR 140.000", [], (.fact "determine whether the the applicant has proved by a preponderance of the evidence the proposed licensee is suitable and responsible for licensure under M.G.L. c. 111, § 51, and 105 CMR 140.000"), .review, 37585⟩,
  -- (D) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection.
  ⟨.statement, "", .yes, .no, "(D) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection.", [], (.fact "(D) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection."), .nonoperative, 37586⟩,
  -- If the Department is notified the local jurisdiction or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the local jurisdiction or the head of the local fire department, the Commissioner may:
  ⟨.permission, "and", (.both (.fact "If the Department is notified the local jurisdiction or the head of the local fire department has denied any applicant or licensee a certificate of inspection") (.both (.fact "if requested") (.fact "that an appeal, has been duly denied by the local jurisdiction or the head of the local fire department, the Commissioner"))), .no, "If the Department is notified the local jurisdiction or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the local jurisdiction or the head of the local fire department, the Commissioner may:", [], (.fact "If the Department is notified the local jurisdiction or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the local jurisdiction or the head of the local fire department, the Commissioner may:"), .review, 37587⟩,
  -- (1) inform the applicant or licensee the Department has been notified a certificate of inspection has been denied;
  ⟨.statement, "", .yes, .no, "(1) inform the applicant or licensee the Department has been notified a certificate of inspection has been denied;", [], (.fact "(1) inform the applicant or licensee the Department has been notified a certificate of inspection has been denied;"), .nonoperative, 37588⟩,
  -- (2) offer the applicant or licensee an opportunity to submit a current certificate of inspection within two weeks, or within such other time period as the Commissioner shall designate;
  ⟨.duty, "offer the applicant or licensee an opportunity to submit a current certificate of inspection within two weeks, or within such other time period as the Commissioner", .yes, .no, "designate", [⟨"within two weeks",.le,2,1,"week"⟩], (.fact "designate"), .review, 37589⟩,
  -- or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing, unless the applicant or licensee submits a current certificate of inspection within the time allowed.
  ⟨.statement, "", .yes, .no, "or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing, unless the applicant or licensee submits a current certificate of inspection within the time allowed.", [], (.fact "or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing, unless the applicant or licensee submits a current certificate of inspection within the time allowed."), .nonoperative, 37590⟩
]
def art2480 : Article := ⟨2480,"105 CMR 140.132",art2480p0⟩

-- 105 CMR 140.133 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2481p0 : Array Rule := #[
  -- (A) Any hearing officer conducting a hearing shall determine the suitability or responsibility of any licensee or proposed licensee on request of the Department, whether or not the applicant or licensee is licensed at the time the determination is made.
  ⟨.duty, "Any hearing officer conducting a hearing", .yes, .no, "determine the suitability or responsibility of any licensee or proposed licensee on request of the Department, whether or not the applicant or licensee is licensed at the time the determination is made", [], (.fact "determine the suitability or responsibility of any licensee or proposed licensee on request of the Department, whether or not the applicant or licensee is licensed at the time the determination is made"), .review, 37591⟩,
  -- (B) If a hearing officer finds the licensee or proposed licensee is unsuitable or not responsible under any single provision of 105 CMR 140.109, the hearing officer shall uphold the decision of the Commissioner and finds the proposed licensee or licensee is not suitable or responsible.
  ⟨.duty, "the hearing officer", (.fact "If a hearing officer finds the licensee or proposed licensee is unsuitable or not responsible under any single provision of 105 CMR 140.109"), .no, "uphold the decision of the Commissioner and finds the proposed licensee or licensee is not suitable or responsible", [], (.fact "uphold the decision of the Commissioner and finds the proposed licensee or licensee is not suitable or responsible"), .review, 37592⟩,
  -- (C) If the hearing officer finds any single ground for denial of, revocation of or refusal to renew a license pursuant to 105 CMR 140.131 the hearing officer shall uphold the decision of the Commissioner to deny, revoke or refuse to renew the license.
  ⟨.duty, "revocation of or refusal to renew a license pursuant to 105 CMR 140.131 the hearing officer", (.fact "If the hearing officer finds any single ground for denial of"), .no, "uphold the decision of the Commissioner to deny, revoke or refuse to renew the license", [], (.fact "uphold the decision of the Commissioner to deny, revoke or refuse to renew the license"), .review, 37593⟩
]
def art2481 : Article := ⟨2481,"105 CMR 140.133",art2481p0⟩

-- 105 CMR 140.134 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2482p0 : Array Rule := #[
  -- (A) The decision of a hearing officer in any adjudicatory proceeding conducted pursuant to 105 CMR 140.132 shall be reviewed by the Commissioner.
  ⟨.duty, "The decision of a hearing officer in any adjudicatory proceeding conducted pursuant to 105 CMR 140.132", .yes, .no, "be reviewed by the Commissioner", [], (.fact "be reviewed by the Commissioner"), .review, 37594⟩,
  -- His or her decision upon this review shall constitute a final agency decision in an adjudicatory proceeding subject to judicial review pursuant to M.G.L. c. 30A, § 14.
  ⟨.construction, "His or her decision", (.both (.fact "upon this review") (.fact "subject to judicial review pursuant to M.G.L. c. 30A, § 14")), .no, "constitute a final agency decision in an adjudicatory proceeding", [], (.fact "constitute a final agency decision in an adjudicatory proceeding"), .review, 37595⟩,
  -- (B) Any licensee or proposed licensee that fails to exercise its right to an adjudicatory proceeding pursuant to 105 CMR 140.132 waives both its right to administrative review by the Commissioner and its right to judicial review pursuant to M.G.L. c. 30A, § 14.
  ⟨.statement, "", .yes, .no, "(B) Any licensee or proposed licensee that fails to exercise its right to an adjudicatory proceeding pursuant to 105 CMR 140.132 waives both its right to administrative review by the Commissioner and its right to judicial review pursuant to M.G.L. c. 30A, § 14.", [], (.fact "(B) Any licensee or proposed licensee that fails to exercise its right to an adjudicatory proceeding pursuant to 105 CMR 140.132 waives both its right to administrative review by the Commissioner and its right to judicial review pursuant to M.G.L. c. 30A, § 14."), .nonoperative, 37596⟩
]
def art2482 : Article := ⟨2482,"105 CMR 140.134",art2482p0⟩

-- 105 CMR 140.140 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2483p0 : Array Rule := #[
  -- If a clinic intends to cease operation for a period greater than seven consecutive days, it shall obtain written approval for a specified period from the Commissioner at least 30 calendar days in advance of the proposed closing.
  ⟨.duty, "it", (.fact "If a clinic intends to cease operation for a period greater than seven consecutive days"), .no, "obtain written approval for a specified period from the Commissioner at least 30 calendar days in advance of the proposed closing", [], (.fact "obtain written approval for a specified period from the Commissioner at least 30 calendar days in advance of the proposed closing"), .review, 37597⟩,
  -- If circumstances are such that it is not possible to obtain approval from the Commissioner prior to closing, such approval shall be obtained within three business days of closing.
  ⟨.duty, "such approval", (.fact "If circumstances are such that it is not possible to obtain approval from the Commissioner prior to closing"), .no, "be obtained within three business days of closing", [⟨"within three business days",.le,3,1,"business day"⟩], (.both (.fact "be obtained") (.quantity "elapsed | within three business days of closing" ⟨"within three business days",.le,3,1,"business day"⟩)), .review, 37598⟩,
  -- Failure to obtain approval and closure of the clinic for more than seven days shall constitute abandonment of license.
  ⟨.construction, "Failure to obtain approval and closure of the clinic for more than seven days", .yes, .no, "constitute abandonment of license", [⟨"more than seven days",.gt,7,1,"day"⟩], (.fact "constitute abandonment of license"), .review, 37599⟩
]
def art2483 : Article := ⟨2483,"105 CMR 140.140",art2483p0⟩

-- 105 CMR 140.141 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2484p0 : Array Rule := #[
  -- If a clinic finds any of the services required under 105 CMR 140.000 cannot be provided to patients for a temporary period of time, the clinic shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the clinic.
  ⟨.ban, "", (.fact "If a clinic finds any of the services required under 105 CMR 140.000"), .no, "be provided to patients for a temporary period of time, the clinic shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the clinic", [], (.fact "be provided to patients for a temporary period of time, the clinic shall report such a temporary interruption of service to the Department as soon as the interruption of service is known to the clinic"), .review, 37600⟩
]
def art2484 : Article := ⟨2484,"105 CMR 140.141",art2484p0⟩

-- 105 CMR 140.150 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2485p0 : Array Rule := #[
  -- Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2
  ⟨.statement, "", .yes, .no, "Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2", [], (.fact "Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2"), .nonoperative, 37601⟩,
  -- (A) Requirement for Personnel to Be Vaccinated against Influenza Virus.
  ⟨.statement, "", .yes, .no, "(A) Requirement for Personnel to Be Vaccinated against Influenza Virus.", [], (.fact "(A) Requirement for Personnel to Be Vaccinated against Influenza Virus."), .nonoperative, 37602⟩,
  -- (1) Definitions. (a) For purposes of 105 CMR 140.150(A), personnel means an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the clinical staff, contract employees or staff, students, and volunteers whether or not such individual(s) provides direct patient care.
  ⟨.definition, "Definitions. (a) For purposes of 105 CMR 140.150(A), personnel", .yes, .no, "an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the clinical staff, contract employees or staff, students, and volunteers whether or not such individual(s) provides direct patient care", [], (.fact "an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the clinical staff, contract employees or staff, students, and volunteers whether or not such individual(s) provides direct patient care"), .review, 37603⟩,
  -- (b) For purposes of 105 CMR 140.150(A), the requirement for influenza vaccine or vaccination means immunization by either influenza vaccine, inactivated or live;
  ⟨.definition, "For purposes of 105 CMR 140.150(A), the requirement for influenza vaccine or vaccination", .yes, .no, "immunization by either influenza vaccine, inactivated or live", [], (.fact "immunization by either influenza vaccine, inactivated or live"), .review, 37604⟩,
  -- attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 140.150(A)(2);
  ⟨.statement, "", .yes, .no, "attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 140.150(A)(2);", [], (.fact "attenuated influenza vaccine including seasonal influenza vaccine pursuant to 105 CMR 140.150(A)(2);"), .nonoperative, 37605⟩,
  -- and/or other influenza vaccine pursuant to 105 CMR 140.150(A)(3).
  ⟨.statement, "", .yes, .no, "and/or other influenza vaccine pursuant to 105 CMR 140.150(A)(3).", [], (.fact "and/or other influenza vaccine pursuant to 105 CMR 140.150(A)(3)."), .nonoperative, 37606⟩,
  -- (c) For purposes of 105 CMR 140.150(A), mitigation measures mean measures that personnel who are exempt from vaccination take to prevent viral infection and transmission.
  ⟨.exceptionRule, "For purposes of 105 CMR 140.150(A), mitigation measures mean measures", (.fact "that personnel who"), .no, "vaccination take to prevent viral infection and transmission", [], (.fact "vaccination take to prevent viral infection and transmission"), .review, 37607⟩,
  -- (2) Each clinic shall ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner, unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6).
  ⟨.duty, "Each clinic", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6)"), "ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner", [], (.fact "ensure all personnel are vaccinated annually with seasonal influenza vaccine, consistent with any guidelines of the Commissioner"), .review, 37608⟩,
  -- (3) Each clinic shall also ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner, unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6).
  ⟨.duty, "Each clinic", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6)"), "also ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner", [], (.fact "also ensure all personnel are vaccinated against other pandemic or novel influenza virus(es) as specified in guidelines of the Commissioner"), .review, 37609⟩,
  -- Such guidelines may specify: (a) the categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct patient care;
  ⟨.permission, "Such guidelines", .yes, .no, "specify: (a) the categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct patient care", [], (.fact "specify: (a) the categories of personnel to be vaccinated and the order of priority of vaccination of personnel, with priority for personnel with responsibility for direct patient care"), .review, 37610⟩,
  -- (b) the influenza vaccine(s) to be administered;
  ⟨.statement, "", .yes, .no, "(b) the influenza vaccine(s) to be administered;", [], (.fact "(b) the influenza vaccine(s) to be administered;"), .nonoperative, 37611⟩,
  -- (c) the dates by which personnel must be vaccinated;
  ⟨.duty, "the dates by", (.fact "which personnel"), .no, "be vaccinated", [], (.fact "be vaccinated"), .review, 37612⟩,
  -- and (d) any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 140.150(A)(3).
  ⟨.statement, "", .yes, .no, "and (d) any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 140.150(A)(3).", [], (.fact "and (d) any required reporting and data collection relating to the personnel vaccination requirement of 105 CMR 140.150(A)(3)."), .nonoperative, 37613⟩,
  -- (4) Each clinic shall provide all personnel with information about the risks and benefits of influenza vaccine.
  ⟨.duty, "Each clinic", .yes, .no, "provide all personnel with information about the risks and benefits of influenza vaccine", [], (.fact "provide all personnel with information about the risks and benefits of influenza vaccine"), .review, 37614⟩,
  -- (5) Each clinic shall notify all personnel of the influenza vaccination requirements of 105 CMR 140.150(A) and shall, at no cost to any personnel, provide or arrange for vaccination of all employees who cannot provide proof of current immunization against influenza, as required pursuant to 105 CMR 140.150(A)(2) and (3), unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6).
  ⟨.duty, "Each clinic", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(A)(6)"), "notify all personnel of the influenza vaccination requirements of 105 CMR 140.150(A) and shall, at no cost to any personnel, provide or arrange for vaccination of all employees who cannot provide proof of current immunization against influenza, as required pursuant to 105 CMR 140.150(A)(2) and (3)", [], (.fact "notify all personnel of the influenza vaccination requirements of 105 CMR 140.150(A) and shall, at no cost to any personnel, provide or arrange for vaccination of all employees who cannot provide proof of current immunization against influenza, as required pursuant to 105 CMR 140.150(A)(2) and (3)"), .review, 37615⟩,
  -- (6) Exemptions. (a) Subject to the provisions set forth in 105 CMR 140.150 (A)(6)(b), a clinic shall not require an individual to receive an influenza vaccine pursuant to 105 CMR 140.150(A)(2) or (3) if the individual declines the vaccine.
  ⟨.ban, "Exemptions. (a) a clinic", (.both (.fact "Subject to the provisions set forth in 105 CMR 140.150 (A)(6)(b)") (.fact "if the individual declines the vaccine")), .no, "require an individual to receive an influenza vaccine pursuant to 105 CMR 140.150(A)(2) or (3)", [], (.fact "require an individual to receive an influenza vaccine pursuant to 105 CMR 140.150(A)(2) or (3)"), .review, 37616⟩,
  -- (b) For any individual subject to the exemption, a clinic may require such individual take mitigation measures, consistent with guidance from the Department.
  ⟨.permission, "For any individual a clinic", (.fact "subject to the exemption"), .no, "require such individual take mitigation measures, consistent with guidance from the Department", [], (.fact "require such individual take mitigation measures, consistent with guidance from the Department"), .review, 37617⟩,
  -- (c) An individual who is exempt from vaccination shall sign a statement certifying they are exempt from vaccination and they received information about the risks and benefits of the influenza vaccine.
  ⟨.exceptionRule, "An individual", (.fact "who"), .no, "vaccination shall sign a statement certifying they are exempt from vaccination and they received information about the risks and benefits of the influenza vaccine", [], (.fact "vaccination shall sign a statement certifying they are exempt from vaccination and they received information about the risks and benefits of the influenza vaccine"), .review, 37618⟩,
  -- (7) Unavailability of Vaccine. A clinic shall not be required to provide or arrange for influenza vaccination during such times that the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party, or when complying with an order of the Commissioner restricts the use of the vaccine.
  ⟨.ban, "Unavailability of Vaccine. A clinic", (.fact "when complying with an order of the Commissioner restricts the use of the vaccine"), .no, "be required to provide or arrange for influenza vaccination during such times that the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party, or", [], (.fact "be required to provide or arrange for influenza vaccination during such times that the vaccine is unavailable for purchase, shipment, distribution or administration by a third-party, or"), .review, 37619⟩,
  -- A clinic shall obtain and administer influenza vaccine in accordance with 105 CMR 140.150(A) as soon as vaccine becomes available.
  ⟨.duty, "A clinic", .yes, .no, "obtain and administer influenza vaccine in accordance with 105 CMR 140.150(A) as soon as vaccine becomes available", [], (.fact "obtain and administer influenza vaccine in accordance with 105 CMR 140.150(A) as soon as vaccine becomes available"), .review, 37620⟩,
  -- (8) Documentation. (a) A clinic shall require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 140.150(A) or the individual's exemption statement pursuant to 105 CMR 140.150(A)(6).
  ⟨.duty, "Documentation. (a) A clinic", .yes, .no, "require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 140.150(A) or the individual's exemption statement pursuant to 105 CMR 140.150(A)(6)", [], (.fact "require and maintain for each individual proof of current vaccination against influenza virus pursuant to 105 CMR 140.150(A) or the individual's exemption statement pursuant to 105 CMR 140.150(A)(6)"), .review, 37621⟩,
  -- (b) Each clinic shall maintain a central system to track the vaccination status of all personnel.
  ⟨.duty, "Each clinic", .yes, .no, "maintain a central system to track the vaccination status of all personnel", [], (.fact "maintain a central system to track the vaccination status of all personnel"), .draft, 37622⟩,
  -- (c) If a clinic is unable to provide or arrange for influenza vaccination for any individual, it shall document the reasons such vaccination could not be provided or arranged for.
  ⟨.duty, "it", (.fact "If a clinic is unable to provide or arrange for influenza vaccination for any individual"), .no, "document the reasons such vaccination could not be provided or arranged for", [], (.fact "document the reasons such vaccination could not be provided or arranged for"), .review, 37623⟩,
  -- (9) Reporting and Data Collection.
  ⟨.statement, "", .yes, .no, "(9) Reporting and Data Collection.", [], (.fact "(9) Reporting and Data Collection."), .nonoperative, 37624⟩
]
def art2485p1 : Array Rule := #[
  -- Each clinic shall report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(A), in accordance with reporting and data collection guidelines of the Commissioner.
  ⟨.duty, "Each clinic", .yes, .no, "report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(A), in accordance with reporting and data collection guidelines of the Commissioner", [], (.fact "report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(A), in accordance with reporting and data collection guidelines of the Commissioner"), .review, 37625⟩,
  -- (10) 105 CMR 140.150 establishes requirements for influenza vaccination of clinic personnel.
  ⟨.purpose, "105 CMR 140.150", .yes, .no, "requirements for influenza vaccination of clinic personnel", [], (.fact "requirements for influenza vaccination of clinic personnel"), .review, 37626⟩,
  -- Nothing in 105 CMR 140.000 shall be read to prohibit clinics from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150.
  ⟨.duty, "Nothing in 105 CMR 140.000", .yes, .no, "be read to prohibit clinics from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150", [], (.fact "be read to prohibit clinics from establishing policies and procedures for influenza vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150"), .review, 37627⟩,
  -- (B) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2.
  ⟨.statement, "", .yes, .no, "(B) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2.", [], (.fact "(B) Requirement for Personnel to Be Vaccinated against Coronavirus Disease 2019 (COVID-19) Caused by the Virus SARS-CoV-2."), .nonoperative, 37628⟩,
  -- (1) Definitions. (a) For purposes of 105 CMR 140.150(B), personnel means an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct care.
  ⟨.definition, "Definitions. (a) For purposes of 105 CMR 140.150(B), personnel", .yes, .no, "an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct care", [], (.fact "an individual or individuals who either work at or come to the licensed clinic site and who are employed by or affiliated with the clinic, whether directly, by contract with another entity, or as an independent contractor, paid or unpaid including, but not limited to, employees, members of the medical staff, contract employees or staff, students, and volunteers, whether or not such individual(s) provide direct care"), .review, 37629⟩,
  -- (b) For purposes of 105 CMR 140.150(B), COVID-19 vaccination means being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC).
  ⟨.definition, "For purposes of 105 CMR 140.150(B), COVID-19 vaccination", .yes, .no, "being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC)", [], (.fact "being up to date with COVID-19 vaccines as recommended by the Centers for Disease Control and Prevention (CDC)"), .review, 37630⟩,
  -- (c) For purposes of 105 CMR 140.150(B), mitigation measures mean measures that personnel who are exempt from vaccination take to prevent viral infection and transmission.
  ⟨.exceptionRule, "For purposes of 105 CMR 140.150(B), mitigation measures mean measures", (.fact "that personnel who"), .no, "vaccination take to prevent viral infection and transmission", [], (.fact "vaccination take to prevent viral infection and transmission"), .review, 37631⟩,
  -- (2) Each clinic shall ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines, unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(B)(5).
  ⟨.duty, "Each clinic", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(B)(5)"), "ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines", [], (.fact "ensure all personnel have received COVID-19 vaccination in the timeframe specified in Department guidelines"), .review, 37632⟩,
  -- (3) Each clinic shall provide all personnel with information about the risks and benefits of COVID-19 vaccination.
  ⟨.duty, "Each clinic", .yes, .no, "provide all personnel with information about the risks and benefits of COVID-19 vaccination", [], (.fact "provide all personnel with information about the risks and benefits of COVID-19 vaccination"), .review, 37633⟩,
  -- (4) Each clinic shall notify all personnel of the COVID-19 vaccination requirements of 105 CMR 140.150(B) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19 unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(B)(5).
  ⟨.duty, "Each clinic", .yes, (.fact "unless an individual is exempt from vaccination in accordance with 105 CMR 140.150(B)(5)"), "notify all personnel of the COVID-19 vaccination requirements of 105 CMR 140.150(B) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19", [], (.fact "notify all personnel of the COVID-19 vaccination requirements of 105 CMR 140.150(B) and shall, at no cost to any personnel, provide or arrange for vaccination of all personnel who cannot provide proof of current vaccination against COVID-19"), .review, 37634⟩,
  -- (5) Exemptions. (a) Subject to the provisions set forth in 105 CMR 140.150(B)(5)(b), a clinic shall not require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 140.150(B)(2) if the individual declines the vaccine.
  ⟨.ban, "Exemptions. (a) a clinic", (.both (.fact "Subject to the provisions set forth in 105 CMR 140.150(B)(5)(b)") (.fact "if the individual declines the vaccine")), .no, "require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 140.150(B)(2)", [], (.fact "require an individual to receive a COVID-19 vaccine pursuant to 105 CMR 140.150(B)(2)"), .review, 37635⟩,
  -- (b) For any individual subject to the exemption, a clinic may require such individual take mitigation measures, consistent with guidance from the Department.
  ⟨.permission, "For any individual a clinic", (.fact "subject to the exemption"), .no, "require such individual take mitigation measures, consistent with guidance from the Department", [], (.fact "require such individual take mitigation measures, consistent with guidance from the Department"), .review, 37636⟩,
  -- (c) An individual who is exempt from vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine.
  ⟨.exceptionRule, "An individual", (.fact "who"), .no, "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine", [], (.fact "vaccination shall sign a statement certifying that they are exempt from vaccination and they received information about the risks and benefits of COVID-19 vaccine"), .review, 37637⟩,
  -- (6) Unavailability of Vaccine. A clinic shall not be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third-party or when complying with an order of the Commissioner restricting the use of the vaccine.
  ⟨.ban, "Unavailability of Vaccine. A clinic", (.fact "when complying with an order of the Commissioner restricting the use of the vaccine"), .no, "be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third-party or", [], (.fact "be required to provide or arrange for COVID-19 vaccination during such times the vaccine is unavailable for purchase, shipment, distribution, or administration by a third-party or"), .review, 37638⟩,
  -- A clinic shall obtain and administer COVID-19 vaccine in accordance with 105 CMR 140.150(B) as soon as vaccine becomes available.
  ⟨.duty, "A clinic", .yes, .no, "obtain and administer COVID-19 vaccine in accordance with 105 CMR 140.150(B) as soon as vaccine becomes available", [], (.fact "obtain and administer COVID-19 vaccine in accordance with 105 CMR 140.150(B) as soon as vaccine becomes available"), .review, 37639⟩,
  -- (7) Documentation. (a) A clinic shall require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 140.150(B), or the individual's exemption statement pursuant to 105 CMR 140.150(B)(5).
  ⟨.duty, "Documentation. (a) A clinic", .yes, .no, "require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 140.150(B), or the individual's exemption statement pursuant to 105 CMR 140.150(B)(5)", [], (.fact "require and maintain for each individual proof of current vaccination against COVID-19 virus pursuant to 105 CMR 140.150(B), or the individual's exemption statement pursuant to 105 CMR 140.150(B)(5)"), .review, 37640⟩,
  -- (b) Each clinic shall maintain a central system to track the vaccination status of all personnel.
  ⟨.duty, "Each clinic", .yes, .no, "maintain a central system to track the vaccination status of all personnel", [], (.fact "maintain a central system to track the vaccination status of all personnel"), .draft, 37641⟩,
  -- (c) If a clinic is unable to provide or arrange for COVID-19 vaccination for any individual, it shall document the reasons such vaccination could not be provided or arranged for.
  ⟨.duty, "it", (.fact "If a clinic is unable to provide or arrange for COVID-19 vaccination for any individual"), .no, "document the reasons such vaccination could not be provided or arranged for", [], (.fact "document the reasons such vaccination could not be provided or arranged for"), .review, 37642⟩,
  -- (8) Reporting and Data Collection.
  ⟨.statement, "", .yes, .no, "(8) Reporting and Data Collection.", [], (.fact "(8) Reporting and Data Collection."), .nonoperative, 37643⟩,
  -- Each clinic shall report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(B), in accordance with reporting and data collection guidelines of the Commissioner.
  ⟨.duty, "Each clinic", .yes, .no, "report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(B), in accordance with reporting and data collection guidelines of the Commissioner", [], (.fact "report information to the Department documenting the clinic's compliance with the personnel vaccination requirements of 105 CMR 140.150(B), in accordance with reporting and data collection guidelines of the Commissioner"), .review, 37644⟩,
  -- (9) 105 CMR 140.150 establishes requirements for COVID-19 vaccination of clinic personnel.
  ⟨.purpose, "105 CMR 140.150", .yes, .no, "requirements for COVID-19 vaccination of clinic personnel", [], (.fact "requirements for COVID-19 vaccination of clinic personnel"), .review, 37645⟩,
  -- Nothing in 105 CMR 140.000 shall be read to prohibit clinics from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150.
  ⟨.duty, "Nothing in 105 CMR 140.000", .yes, .no, "be read to prohibit clinics from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150", [], (.fact "be read to prohibit clinics from establishing policies and procedures for COVID-19 vaccination of personnel that exceed the requirements set forth in 105 CMR 140.150"), .review, 37646⟩
]
def art2485 : Article := ⟨2485,"105 CMR 140.150",(art2485p0 ++ art2485p1)⟩

-- 105 CMR 140.201 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2486p0 : Array Rule := #[
  -- Each clinic shall maintain its physical facilities in good repair in a safe, comfortable and sanitary state, free from dirt, rubbish, vermin, solid wastes, and objectionable odors.
  ⟨.duty, "Each clinic", .yes, .no, "maintain its physical facilities in good repair in a safe, comfortable and sanitary state, free from dirt, rubbish, vermin, solid wastes, and objectionable odors", [], (.fact "maintain its physical facilities in good repair in a safe, comfortable and sanitary state, free from dirt, rubbish, vermin, solid wastes, and objectionable odors"), .review, 37647⟩
]
def art2486 : Article := ⟨2486,"105 CMR 140.201",art2486p0⟩

-- 105 CMR 140.202 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2487p0 : Array Rule := #[
  -- Each clinic shall provide adequate space and equipment for reception and waiting areas, for administrative and staff offices, and appropriate storage for patient records whether paper or electronic.
  ⟨.duty, "Each clinic", .yes, .no, "provide adequate space and equipment for reception and waiting areas, for administrative and staff offices, and appropriate storage for patient records whether paper or electronic", [], (.fact "provide adequate space and equipment for reception and waiting areas, for administrative and staff offices, and appropriate storage for patient records whether paper or electronic"), .review, 37648⟩
]
def art2487 : Article := ⟨2487,"105 CMR 140.202",art2487p0⟩

-- 105 CMR 140.203 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2488p0 : Array Rule := #[
  -- Each clinic shall provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic.
  ⟨.duty, "Each clinic", .yes, .no, "provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic", [], (.fact "provide consultation, examination, treatment and dressing areas appropriate to the services provided by the clinic"), .review, 37649⟩,
  -- Each clinic shall furnish and arrange such areas in a manner consistent with their use and that safeguards the personal dignity and privacy (in terms of both sight and sound) of the patient during interview, examination and treatment.
  ⟨.duty, "Each clinic", .yes, .no, "furnish and arrange such areas in a manner consistent with their use and that safeguards the personal dignity and privacy (in terms of both sight and sound) of the patient during interview, examination and treatment", [], (.fact "furnish and arrange such areas in a manner consistent with their use and that safeguards the personal dignity and privacy (in terms of both sight and sound) of the patient during interview, examination and treatment"), .review, 37650⟩,
  -- If separate consultation or interview rooms are not provided, the treatment area shall have floor to ceiling partitions to ensure minimum sound transmission.
  ⟨.duty, "the treatment area", (.fact "If separate consultation or interview rooms are not provided"), .no, "have floor to ceiling partitions to ensure minimum sound transmission", [], (.fact "have floor to ceiling partitions to ensure minimum sound transmission"), .review, 37651⟩
]
def art2488 : Article := ⟨2488,"105 CMR 140.203",art2488p0⟩

-- 105 CMR 140.204 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2489p0 : Array Rule := #[
  -- Each clinic, except clinics providing only mental health services or small clinics that do not have more than two examination rooms, shall provide a clean supply storage room and a soiled workroom or soiled holding room, that are apart from any examination, treatment or dressing area as necessary for the services provided by the clinic to meet accepted standards of practice.
  ⟨.duty, "Each clinic", .yes, (.fact "except clinics providing only mental health services or small clinics that do not have more than two examination rooms"), "provide a clean supply storage room and a soiled workroom or soiled holding room, that are apart from any examination, treatment or dressing area as necessary for the services provided by the clinic to meet accepted standards of practice", [], (.fact "provide a clean supply storage room and a soiled workroom or soiled holding room, that are apart from any examination, treatment or dressing area as necessary for the services provided by the clinic to meet accepted standards of practice"), .review, 37652⟩,
  -- The clean storage room shall accommodate storage for clean supplies.
  ⟨.duty, "The clean storage room", .yes, .no, "accommodate storage for clean supplies", [], (.fact "accommodate storage for clean supplies"), .draft, 37653⟩,
  -- The soiled workroom area shall contain a work counter, a clinical service sink, and if physically separate from the clean work area, a handwashing sink with hot and cold water.
  ⟨.duty, "The soiled workroom area", (.fact "if physically separate from the clean work area, a handwashing sink with hot and cold water"), .no, "contain a work counter, a clinical service sink, and", [], (.fact "contain a work counter, a clinical service sink, and"), .review, 37654⟩,
  -- If patient care does not involve disposal of fluid waste, a soiled holding room equipped with a handwashing sink with hot and cold water may be provided in lieu of a soiled workroom.
  ⟨.permission, "a soiled holding room equipped with a handwashing sink with hot and cold water", (.fact "If patient care does not involve disposal of fluid waste"), .no, "be provided in lieu of a soiled workroom", [], (.fact "be provided in lieu of a soiled workroom"), .review, 37655⟩
]
def art2489 : Article := ⟨2489,"105 CMR 140.204",art2489p0⟩

-- 105 CMR 140.205 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2490p0 : Array Rule := #[
  -- (A) Each clinic shall provide conveniently located handwashing and toilet facilities adequate for patients and personnel, as appropriate to the services provided by the clinic.
  ⟨.duty, "Each clinic", .yes, .no, "provide conveniently located handwashing and toilet facilities adequate for patients and personnel, as appropriate to the services provided by the clinic", [], (.fact "provide conveniently located handwashing and toilet facilities adequate for patients and personnel, as appropriate to the services provided by the clinic"), .review, 37656⟩,
  -- (B) A soap dispenser, disposable towels or electronic hand dryers, and a waste receptacle shall be provided at each handwashing sink.
  ⟨.duty, "A soap dispenser, disposable towels or electronic hand dryers, and a waste receptacle", .yes, .no, "be provided at each handwashing sink", [], (.fact "be provided at each handwashing sink"), .review, 37657⟩,
  -- Surgical scrub sink faucets shall be provided with blade type operating handles, knee or foot controls.
  ⟨.duty, "Surgical scrub sink faucets", .yes, .no, "be provided with blade type operating handles, knee or foot controls", [], (.fact "be provided with blade type operating handles, knee or foot controls"), .review, 37658⟩,
  -- (C) The clinic shall provide a handwashing facility with hot and cold water and blade type operating handles or knee or foot controls in each examination and treatment area.
  ⟨.duty, "The clinic", .yes, .no, "provide a handwashing facility with hot and cold water and blade type operating handles or knee or foot controls in each examination and treatment area", [], (.fact "provide a handwashing facility with hot and cold water and blade type operating handles or knee or foot controls in each examination and treatment area"), .review, 37659⟩,
  -- (D) A limited service clinic or mobile/portable unit located on or at the premises of another entity may share toilet facilities with that entity.
  ⟨.permission, "A limited service clinic or mobile/portable unit located on or at the premises of another entity", .yes, .no, "share toilet facilities with that entity", [], (.fact "share toilet facilities with that entity"), .draft, 37660⟩
]
def art2490 : Article := ⟨2490,"105 CMR 140.205",art2490p0⟩

-- 105 CMR 140.206 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2491p0 : Array Rule := #[
  -- Each clinic shall provide one or more suitably located utility closets equipped with a service sink or floor receptacle with hot and cold water for emptying and cleaning housekeeping equipment.
  ⟨.duty, "Each clinic", .yes, .no, "provide one or more suitably located utility closets equipped with a service sink or floor receptacle with hot and cold water for emptying and cleaning housekeeping equipment", [], (.fact "provide one or more suitably located utility closets equipped with a service sink or floor receptacle with hot and cold water for emptying and cleaning housekeeping equipment"), .review, 37661⟩,
  -- A limited services clinic located on the premises of another entity may store supplies in a utility closet or other designated space provided by entity provided that the utility closet or other designated space is suitably located.
  ⟨.permission, "A limited services clinic located on the premises of another entity", (.fact "provided that the utility closet or other designated space is suitably located"), .no, "store supplies in a utility closet or other designated space provided by entity", [], (.fact "store supplies in a utility closet or other designated space provided by entity"), .review, 37662⟩,
  -- Each utility closet must have a door that locks.
  ⟨.duty, "Each utility closet", .yes, .no, "have a door that locks", [], (.fact "have a door that locks"), .draft, 37663⟩,
  -- Each clinic shall label cleaning compounds properlyand clearlyand store them in a utility closet or other locked closet.
  ⟨.duty, "Each clinic", .yes, .no, "label cleaning compounds properlyand clearlyand store them in a utility closet or other locked closet", [], (.fact "label cleaning compounds properlyand clearlyand store them in a utility closet or other locked closet"), .review, 37664⟩
]
def art2491 : Article := ⟨2491,"105 CMR 140.206",art2491p0⟩

-- 105 CMR 140.208 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2492p0 : Array Rule := #[
  -- Each clinic shall provide all rooms that do not have direct access to the outside, including toilets and soiled holding rooms, with satisfactory mechanical ventilation.
  ⟨.duty, "Each clinic", .yes, .no, "provide all rooms that do not have direct access to the outside, including toilets and soiled holding rooms, with satisfactory mechanical ventilation", [], (.fact "provide all rooms that do not have direct access to the outside, including toilets and soiled holding rooms, with satisfactory mechanical ventilation"), .review, 37665⟩
]
def art2492 : Article := ⟨2492,"105 CMR 140.208",art2492p0⟩

-- 105 CMR 140.209 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2493p0 : Array Rule := #[
  -- Clinic space, including satellites, mobile/portable units and mental health outreach sites used for patients shall be accessible to individuals with disabilities and shall comply with all federal, state and local requirements for accessibility.
  ⟨.duty, "Clinic space, including satellites, mobile/portable units and mental health outreach sites used for patients", .yes, .no, "be accessible to individuals with disabilities and shall comply with all federal, state and local requirements for accessibility", [], (.both (.fact "be accessible to individuals with disabilities") (.fact "comply with all federal, state and local requirements for accessibility")), .review, 37666⟩,
  -- (A) Mobile Medical Services. A mobile medical service shall meet the requirements set forth in 105 CMR 140.209, either directly or through written arrangements for shared service areas with the host locations.
  ⟨.duty, "Mobile Medical Services. A mobile medical service", .yes, .no, "meet the requirements set forth in 105 CMR 140.209, either directly or through written arrangements for shared service areas with the host locations", [], (.fact "meet the requirements set forth in 105 CMR 140.209, either directly or through written arrangements for shared service areas with the host locations"), .review, 37667⟩,
  -- (B) Any clinic located on the premises of another entity shall be accessible through well marked corridors or aisles that constitute an accessible route for individuals with disabilities.
  ⟨.duty, "Any clinic located on the premises of another entity", .yes, .no, "be accessible through well marked corridors or aisles that constitute an accessible route for individuals with disabilities", [], (.fact "be accessible through well marked corridors or aisles that constitute an accessible route for individuals with disabilities"), .review, 37668⟩,
  -- The clinic shall be responsible for establishing a formal agreement with that entity for the purpose of maintaining the accessible route free of obstructions at all times.
  ⟨.duty, "The clinic", .yes, .no, "be responsible for establishing a formal agreement with that entity for the purpose of maintaining the accessible route free of obstructions at all times", [], (.fact "be responsible for establishing a formal agreement with that entity for the purpose of maintaining the accessible route free of obstructions at all times"), .review, 37669⟩
]
def art2493 : Article := ⟨2493,"105 CMR 140.209",art2493p0⟩

-- 105 CMR 140.210 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2494p0 : Array Rule := #[
  -- Each clinic shall have supplies and equipment appropriate in quantity and type to the specific service(s) the clinic renders its patients and adequate storage space for such supplies and equipment.
  ⟨.duty, "Each clinic", .yes, .no, "have supplies and equipment appropriate in quantity and type to the specific service(s) the clinic renders its patients and adequate storage space for such supplies and equipment", [], (.fact "have supplies and equipment appropriate in quantity and type to the specific service(s) the clinic renders its patients and adequate storage space for such supplies and equipment"), .review, 37670⟩
]
def art2494 : Article := ⟨2494,"105 CMR 140.210",art2494p0⟩

-- 105 CMR 140.211 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2495p0 : Array Rule := #[
  -- Each clinic shall keep supplies and equipment safe, sanitary and in good working condition as necessary for the services offered by the clinic.
  ⟨.duty, "Each clinic", .yes, .no, "keep supplies and equipment safe, sanitary and in good working condition as necessary for the services offered by the clinic", [], (.fact "keep supplies and equipment safe, sanitary and in good working condition as necessary for the services offered by the clinic"), .review, 37671⟩,
  -- (A) Shelf Life. The clinic shall discard supplies used for examination or treatment of patients when beyond their shelf life.
  ⟨.duty, "Shelf Life. The clinic", (.fact "when beyond their shelf life"), .no, "discard supplies used for examination or treatment of patients", [], (.fact "discard supplies used for examination or treatment of patients"), .review, 37672⟩,
  -- (B) Disinfection. The clinic shall disinfect diagnostic and therapeutic equipment after each use in accordance with recognized standards of practice.
  ⟨.duty, "Disinfection. The clinic", .yes, .no, "disinfect diagnostic and therapeutic equipment after each use in accordance with recognized standards of practice", [], (.fact "disinfect diagnostic and therapeutic equipment after each use in accordance with recognized standards of practice"), .review, 37673⟩,
  -- (C) Sterilization. Each clinic shall sterilize after each use nondisposable equipment and supplies requiring sterilization.
  ⟨.duty, "Sterilization. Each clinic", .yes, .no, "sterilize after each use nondisposable equipment and supplies requiring sterilization", [], (.fact "sterilize after each use nondisposable equipment and supplies requiring sterilization"), .review, 37674⟩,
  -- Single use items shall not be reused.
  ⟨.ban, "Single use items", .yes, .no, "be reused", [], (.fact "be reused"), .review, 37675⟩,
  -- Sterilized materials shall be packaged and labeled in a manner assuring sterility and shall indicate the sterility dates.
  ⟨.duty, "Sterilized materials", .yes, .no, "be packaged and labeled in a manner assuring sterility and shall indicate the sterility dates", [], (.both (.fact "be packaged and labeled in a manner assuring sterility") (.fact "indicate the sterility dates")), .review, 37676⟩,
  -- (D) Sterilization Equipment. Each clinic shall maintain sterilization equipment adequate to the needs of the clinic, for the purpose of sterilizing equipment and supplies as required or shall have an arrangement to obtain such services from a source approved by the Commissioner.
  ⟨.duty, "Sterilization Equipment. Each clinic", .yes, .no, "maintain sterilization equipment adequate to the needs of the clinic, for the purpose of sterilizing equipment and supplies as required or shall have an arrangement to obtain such services from a source approved by the Commissioner", [], (.fact "maintain sterilization equipment adequate to the needs of the clinic, for the purpose of sterilizing equipment and supplies as required or shall have an arrangement to obtain such services from a source approved by the Commissioner"), .review, 37677⟩,
  -- The clinic shall have a recognized method of checking clinic sterilizer performance.
  ⟨.duty, "The clinic", .yes, .no, "have a recognized method of checking clinic sterilizer performance", [], (.fact "have a recognized method of checking clinic sterilizer performance"), .draft, 37678⟩,
  -- (E) Safety of Equipment. The clinic shall establish and enforce a preventive maintenance program to ensure all equipment is in safe working order.
  ⟨.duty, "Safety of Equipment. The clinic", .yes, .no, "establish and enforce a preventive maintenance program to ensure all equipment is in safe working order", [], (.fact "establish and enforce a preventive maintenance program to ensure all equipment is in safe working order"), .review, 37679⟩,
  -- A maintenance check shall be regularlyperformed on all mechanical and electronic medical equipment.
  ⟨.duty, "A maintenance check", .yes, .no, "be regularlyperformed on all mechanical and electronic medical equipment", [], (.fact "be regularlyperformed on all mechanical and electronic medical equipment"), .review, 37680⟩,
  -- Electrified equipment shall be properly grounded and calibrated consistent with manufacturer’s recommendations.
  ⟨.duty, "Electrified equipment", .yes, .no, "be properly grounded and calibrated consistent with manufacturer’s recommendations", [], (.fact "be properly grounded and calibrated consistent with manufacturer’s recommendations"), .review, 37681⟩,
  -- (F) Disposal of Waste. Each clinic shall ensure the safe disposal of hazardous and infectious waste.
  ⟨.duty, "Disposal of Waste. Each clinic", .yes, .no, "ensure the safe disposal of hazardous and infectious waste", [], (.fact "ensure the safe disposal of hazardous and infectious waste"), .review, 37682⟩
]
def art2495 : Article := ⟨2495,"105 CMR 140.211",art2495p0⟩

-- 105 CMR 140.212 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2496p0 : Array Rule := #[
  -- If a clinic requires linen in its operation, it shall at all times maintain a quantity of clean washable or disposable linen sufficient for the needs of the clinic.
  ⟨.duty, "it", (.fact "If a clinic requires linen in its operation"), .no, "at all times maintain a quantity of clean washable or disposable linen sufficient for the needs of the clinic", [], (.fact "at all times maintain a quantity of clean washable or disposable linen sufficient for the needs of the clinic"), .review, 37683⟩,
  -- (A) The clinic shall provide and maintain separate, suitable space and equipment for the handling and storage of clean linen and soiled linen.
  ⟨.duty, "The clinic", .yes, .no, "provide and maintain separate, suitable space and equipment for the handling and storage of clean linen and soiled linen", [], (.fact "provide and maintain separate, suitable space and equipment for the handling and storage of clean linen and soiled linen"), .review, 37684⟩,
  -- (B) The clinic shall store clean linen in a closed closet, cabinet, or cart away from soiled areas.
  ⟨.duty, "The clinic", .yes, .no, "store clean linen in a closed closet, cabinet, or cart away from soiled areas", [], (.fact "store clean linen in a closed closet, cabinet, or cart away from soiled areas"), .review, 37685⟩
]
def art2496 : Article := ⟨2496,"105 CMR 140.212",art2496p0⟩

-- 105 CMR 140.220 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2497p0 : Array Rule := #[
  -- Each clinic shall develop and maintain a written plan for dealing with fire or other emergency.
  ⟨.duty, "Each clinic", .yes, .no, "develop and maintain a written plan for dealing with fire or other emergency", [], (.fact "develop and maintain a written plan for dealing with fire or other emergency"), .review, 37686⟩,
  -- The clinic shall make a copy of the plan available to all staff members.
  ⟨.duty, "The clinic", .yes, .no, "make a copy of the plan available to all staff members", [], (.fact "make a copy of the plan available to all staff members"), .draft, 37687⟩,
  -- Each emergency plan shall specify persons to be notified, locations of alarm signals and fire extinguisher, evacuation routes, procedures for evacuating individuals with disabilities and nonambulatory patients, and assignments of specific tasks and responsibilities.
  ⟨.duty, "Each emergency plan", .yes, .no, "specify persons to be notified, locations of alarm signals and fire extinguisher, evacuation routes, procedures for evacuating individuals with disabilities and nonambulatory patients, and assignments of specific tasks and responsibilities", [], (.fact "specify persons to be notified, locations of alarm signals and fire extinguisher, evacuation routes, procedures for evacuating individuals with disabilities and nonambulatory patients, and assignments of specific tasks and responsibilities"), .review, 37688⟩,
  -- A copy of the plan shall be posted in a conspicuous area of each separate clinic premises.
  ⟨.duty, "A copy of the plan", .yes, .no, "be posted in a conspicuous area of each separate clinic premises", [], (.fact "be posted in a conspicuous area of each separate clinic premises"), .review, 37689⟩
]
def art2497 : Article := ⟨2497,"105 CMR 140.220",art2497p0⟩

-- 105 CMR 140.221 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2498p0 : Array Rule := #[
  -- Each separate clinic premises shall conduct a fire drill at least twice a year in each work shift, and such drills shall include the entire staff.
  ⟨.duty, "Each separate clinic premises", .yes, .no, "conduct a fire drill at least twice a year in each work shift, and such drills shall include the entire staff", [], (.fact "conduct a fire drill at least twice a year in each work shift, and such drills shall include the entire staff"), .review, 37690⟩,
  -- Documentation of such drills shall be available to the Commissioner for review.
  ⟨.duty, "Documentation of such drills", .yes, .no, "be available to the Commissioner for review", [], (.fact "be available to the Commissioner for review"), .review, 37691⟩
]
def art2498 : Article := ⟨2498,"105 CMR 140.221",art2498p0⟩

-- 105 CMR 140.301 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2499p0 : Array Rule := #[
  -- (A) Each clinic shall maintain current, complete, and accurate administrative records in a safe location.
  ⟨.duty, "Each clinic", .yes, .no, "maintain current, complete, and accurate administrative records in a safe location", [], (.fact "maintain current, complete, and accurate administrative records in a safe location"), .review, 37692⟩,
  -- The clinic shall make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 140.000.
  ⟨.duty, "The clinic", .yes, .no, "make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 140.000", [], (.fact "make all administrative records available promptly to any agent of the Department seeking to determine compliance with 105 CMR 140.000"), .review, 37693⟩,
  -- (B) Administrative records shall include:
  ⟨.inclusion, "Administrative records", .yes, .no, "(B) Administrative records shall include:", [], (.fact "(B) Administrative records shall include:"), .review, 37694⟩,
  -- (1) Updated articles of organization and bylaws, partnership agreement or trust instrument, as appropriate.
  ⟨.statement, "", .yes, .no, "(1) Updated articles of organization and bylaws, partnership agreement or trust instrument, as appropriate.", [], (.fact "(1) Updated articles of organization and bylaws, partnership agreement or trust instrument, as appropriate."), .nonoperative, 37695⟩,
  -- The documents shall specify the organizational structure of the governing body and the methods of the selection of its members.
  ⟨.duty, "The documents", .yes, .no, "specify the organizational structure of the governing body and the methods of the selection of its members", [], (.fact "specify the organizational structure of the governing body and the methods of the selection of its members"), .review, 37696⟩,
  -- (2) Updated lists of the names and addresses of the persons set forth in 105 CMR 104.102(B)(1)(a) through (d).
  ⟨.statement, "", .yes, .no, "(2) Updated lists of the names and addresses of the persons set forth in 105 CMR 104.102(B)(1)(a) through (d).", [], (.fact "(2) Updated lists of the names and addresses of the persons set forth in 105 CMR 104.102(B)(1)(a) through (d)."), .nonoperative, 37697⟩,
  -- (3) Minutes of meetings of the governing body and of the members.
  ⟨.statement, "", .yes, .no, "(3) Minutes of meetings of the governing body and of the members.", [], (.fact "(3) Minutes of meetings of the governing body and of the members."), .nonoperative, 37698⟩,
  -- (4) An organizational chart for the entire organization.
  ⟨.statement, "", .yes, .no, "(4) An organizational chart for the entire organization.", [], (.fact "(4) An organizational chart for the entire organization."), .nonoperative, 37699⟩,
  -- (5) Written policies and procedures designed to safeguard the health and safety of patients and staff.
  ⟨.purpose, "Written policies and procedures", .yes, .no, "safeguard the health and safety of patients and staff", [], (.fact "safeguard the health and safety of patients and staff"), .review, 37700⟩,
  -- These policies and procedures shall be reviewed and updated annually.
  ⟨.duty, "These policies and procedures", .yes, .no, "be reviewed and updated annually", [], (.fact "be reviewed and updated annually"), .review, 37701⟩,
  -- At a minimum the policies shall address:
  ⟨.duty, "At a minimum the policies", .yes, .no, "address", [], (.fact "address"), .review, 37702⟩,
  -- (a) Selection of personnel and the qualifications for each position.
  ⟨.statement, "", .yes, .no, "(a) Selection of personnel and the qualifications for each position.", [], (.fact "(a) Selection of personnel and the qualifications for each position."), .nonoperative, 37703⟩,
  -- A job description for each position must be included in the administrative records.
  ⟨.duty, "A job description for each position", .yes, .no, "be included in the administrative records", [], (.fact "be included in the administrative records"), .review, 37704⟩,
  -- (b) Employee health policies ensuring employees are free of communicable disease.
  ⟨.statement, "", .yes, .no, "(b) Employee health policies ensuring employees are free of communicable disease.", [], (.fact "(b) Employee health policies ensuring employees are free of communicable disease."), .nonoperative, 37705⟩,
  -- (c) Patient treatment criteria. (d) The provision of emergency care and the retention of emergency equipment appropriate to the clinic’s patient population.
  ⟨.statement, "", .yes, .no, "(c) Patient treatment criteria. (d) The provision of emergency care and the retention of emergency equipment appropriate to the clinic’s patient population.", [], (.fact "(c) Patient treatment criteria. (d) The provision of emergency care and the retention of emergency equipment appropriate to the clinic’s patient population."), .nonoperative, 37706⟩,
  -- (e) Obtaining informed consent for surgical procedures and other treatment where required by law.
  ⟨.statement, "", .yes, .no, "(e) Obtaining informed consent for surgical procedures and other treatment where required by law.", [], (.fact "(e) Obtaining informed consent for surgical procedures and other treatment where required by law."), .nonoperative, 37707⟩,
  -- (f) A policy for off-hour coverage posted conspicuously in the clinic and any of its satellite clinics.
  ⟨.statement, "", .yes, .no, "(f) A policy for off-hour coverage posted conspicuously in the clinic and any of its satellite clinics.", [], (.fact "(f) A policy for off-hour coverage posted conspicuously in the clinic and any of its satellite clinics."), .nonoperative, 37708⟩,
  -- The policy must ensure compliance with 105 CMR 140.315(B).
  ⟨.duty, "The policy", .yes, .no, "ensure compliance with 105 CMR 140.315(B)", [], (.fact "ensure compliance with 105 CMR 140.315(B)"), .review, 37709⟩,
  -- (g) The disposal of hazardous and infectious waste.
  ⟨.statement, "", .yes, .no, "(g) The disposal of hazardous and infectious waste.", [], (.fact "(g) The disposal of hazardous and infectious waste."), .nonoperative, 37710⟩,
  -- (h) Infection control. (i) Services that the clinic provides.
  ⟨.statement, "", .yes, .no, "(h) Infection control. (i) Services that the clinic provides.", [], (.fact "(h) Infection control. (i) Services that the clinic provides."), .nonoperative, 37711⟩,
  -- (j) Smoking on the premises. (k) Procedures for complying with laws and regulations relating to reportable diseases and conditions.
  ⟨.statement, "", .yes, .no, "(j) Smoking on the premises. (k) Procedures for complying with laws and regulations relating to reportable diseases and conditions.", [], (.fact "(j) Smoking on the premises. (k) Procedures for complying with laws and regulations relating to reportable diseases and conditions."), .nonoperative, 37712⟩,
  -- (l) Procedures for ensuring all patients of a clinic providing mobile services at host locations are provided with written information clearlyidentifying the clinic, and not the host location, as the licensed health care facility responsible for the service provided.
  ⟨.statement, "", .yes, .no, "(l) Procedures for ensuring all patients of a clinic providing mobile services at host locations are provided with written information clearlyidentifying the clinic, and not the host location, as the licensed health care facility responsible for the service provided.", [], (.fact "(l) Procedures for ensuring all patients of a clinic providing mobile services at host locations are provided with written information clearlyidentifying the clinic, and not the host location, as the licensed health care facility responsible for the service provided."), .nonoperative, 37713⟩,
  -- (m) Policies and procedures for documenting clinical supervision of health care staff by licensed staff members.
  ⟨.statement, "", .yes, .no, "(m) Policies and procedures for documenting clinical supervision of health care staff by licensed staff members.", [], (.fact "(m) Policies and procedures for documenting clinical supervision of health care staff by licensed staff members."), .nonoperative, 37714⟩,
  -- (6) Personnel records for each employee, including evidence of any required license or registration number;
  ⟨.statement, "", .yes, .no, "(6) Personnel records for each employee, including evidence of any required license or registration number;", [], (.fact "(6) Personnel records for each employee, including evidence of any required license or registration number;"), .nonoperative, 37715⟩
]
def art2499p1 : Array Rule := #[
  -- documentation of any specialty certification, education and job experience.
  ⟨.statement, "", .yes, .no, "documentation of any specialty certification, education and job experience.", [], (.fact "documentation of any specialty certification, education and job experience."), .nonoperative, 37716⟩
]
def art2499 : Article := ⟨2499,"105 CMR 140.301",(art2499p0 ++ art2499p1)⟩

-- 105 CMR 140.302 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2500p0 : Array Rule := #[
  -- (A) Each clinic shall maintain centralized records documenting all the services rendered to clinic patients.
  ⟨.duty, "Each clinic", .yes, .no, "maintain centralized records documenting all the services rendered to clinic patients", [], (.fact "maintain centralized records documenting all the services rendered to clinic patients"), .draft, 37717⟩,
  -- Records shall contain sufficient information to justify the diagnosis(es) and treatment, and to document the results accurately.
  ⟨.duty, "Records", .yes, .no, "contain sufficient information to justify the diagnosis(es) and treatment, and to document the results accurately", [], (.fact "contain sufficient information to justify the diagnosis(es) and treatment, and to document the results accurately"), .review, 37718⟩,
  -- A mobile medical service or mental health outreach program shall maintain patient records as records of the clinic and not of the host locations or outreach location(s).
  ⟨.duty, "A mobile medical service or mental health outreach program", .yes, .no, "maintain patient records as records of the clinic and not of the host locations or outreach location(s)", [], (.fact "maintain patient records as records of the clinic and not of the host locations or outreach location(s)"), .review, 37719⟩,
  -- (B) Each patient shall have a single integrated record, except mental health, dental, substance use disorder, and, upon approval of the Commissioner, other records, may be filed separately, provided there is an effective cross-referencing system.
  ⟨.duty, "Each patient", .yes, (.fact "except mental health, dental, substance use disorder, and, upon approval of the Commissioner, other records, may be filed separately, provided there is an effective cross-referencing system"), "have a single integrated record", [], (.fact "have a single integrated record"), .review, 37720⟩,
  -- Each entry into each patient record shall be dated and authenticated by the staff member making the entry, including the staff’s name and title.
  ⟨.duty, "Each entry into each patient record", .yes, .no, "be dated and authenticated by the staff member making the entry, including the staff’s name and title", [], (.fact "be dated and authenticated by the staff member making the entry, including the staff’s name and title"), .review, 37721⟩,
  -- Each page or each entry of each patient’s record shall have two unique forms of identification.
  ⟨.duty, "Each page or each entry of each patient’s record", .yes, .no, "have two unique forms of identification", [], (.fact "have two unique forms of identification"), .draft, 37722⟩,
  -- The record with respect to each patient shall include the following:
  ⟨.inclusion, "The record with respect to each patient", .yes, .no, "the following", [], (.fact "the following"), .review, 37723⟩,
  -- (1) Patient’s name, date of birth, sex, home address and telephone number, and sponsor or responsible party if any.
  ⟨.statement, "", .yes, .no, "(1) Patient’s name, date of birth, sex, home address and telephone number, and sponsor or responsible party if any.", [], (.fact "(1) Patient’s name, date of birth, sex, home address and telephone number, and sponsor or responsible party if any."), .nonoperative, 37724⟩,
  -- (2) Date of each patient visit with clinic staff at the clinic, satellite clinic or at mental health outreach sites.
  ⟨.statement, "", .yes, .no, "(2) Date of each patient visit with clinic staff at the clinic, satellite clinic or at mental health outreach sites.", [], (.fact "(2) Date of each patient visit with clinic staff at the clinic, satellite clinic or at mental health outreach sites."), .nonoperative, 37725⟩,
  -- (3) Medical or dental history, as appropriate.
  ⟨.statement, "", .yes, .no, "(3) Medical or dental history, as appropriate.", [], (.fact "(3) Medical or dental history, as appropriate."), .nonoperative, 37726⟩,
  -- (4) Diagnostic observations, evaluations, and therapeutic plans.
  ⟨.statement, "", .yes, .no, "(4) Diagnostic observations, evaluations, and therapeutic plans.", [], (.fact "(4) Diagnostic observations, evaluations, and therapeutic plans."), .nonoperative, 37727⟩,
  -- (5) Orders for any medication, test, or treatment.
  ⟨.statement, "", .yes, .no, "(5) Orders for any medication, test, or treatment.", [], (.fact "(5) Orders for any medication, test, or treatment."), .nonoperative, 37728⟩,
  -- (6) Records of any administration of medications, treatment, or therapy.
  ⟨.statement, "", .yes, .no, "(6) Records of any administration of medications, treatment, or therapy.", [], (.fact "(6) Records of any administration of medications, treatment, or therapy."), .nonoperative, 37729⟩,
  -- (7) Laboratory, radiology, and other diagnostic reports.
  ⟨.statement, "", .yes, .no, "(7) Laboratory, radiology, and other diagnostic reports.", [], (.fact "(7) Laboratory, radiology, and other diagnostic reports."), .nonoperative, 37730⟩,
  -- (8) Progress notes. (9) Reports of any consultations, special examinations, or procedures.
  ⟨.statement, "", .yes, .no, "(8) Progress notes. (9) Reports of any consultations, special examinations, or procedures.", [], (.fact "(8) Progress notes. (9) Reports of any consultations, special examinations, or procedures."), .nonoperative, 37731⟩,
  -- (10) Operative and anesthesia records for surgical patients.
  ⟨.statement, "", .yes, .no, "(10) Operative and anesthesia records for surgical patients.", [], (.fact "(10) Operative and anesthesia records for surgical patients."), .nonoperative, 37732⟩,
  -- (11) Social service reports. (12) Referrals to other agencies.
  ⟨.statement, "", .yes, .no, "(11) Social service reports. (12) Referrals to other agencies.", [], (.fact "(11) Social service reports. (12) Referrals to other agencies."), .nonoperative, 37733⟩,
  -- (13) Documentation that informed consent has been obtained for surgical procedures and other treatment where required by law and in accordance with 105 CMR 140.301(B)(5)(e).
  ⟨.statement, "", .yes, .no, "(13) Documentation that informed consent has been obtained for surgical procedures and other treatment where required by law and in accordance with 105 CMR 140.301(B)(5)(e).", [], (.fact "(13) Documentation that informed consent has been obtained for surgical procedures and other treatment where required by law and in accordance with 105 CMR 140.301(B)(5)(e)."), .nonoperative, 37734⟩,
  -- (14) Discharge summary, when appropriate.
  ⟨.statement, "", .yes, .no, "(14) Discharge summary, when appropriate.", [], (.fact "(14) Discharge summary, when appropriate."), .nonoperative, 37735⟩,
  -- (15) Documentation of patient consent to release information to the receiving provider prior to or upon patient transfer.
  ⟨.statement, "", .yes, .no, "(15) Documentation of patient consent to release information to the receiving provider prior to or upon patient transfer.", [], (.fact "(15) Documentation of patient consent to release information to the receiving provider prior to or upon patient transfer."), .nonoperative, 37736⟩,
  -- (C) Retention of Medical Records. The purpose of 105 CMR 140.302(C) is to establish a minimum retention period and does not preclude clinics from maintaining records for a longer period of time.
  ⟨.purpose, "Retention of Medical Records. The", .yes, .no, "105 CMR 140.302(C) is to establish a minimum retention period and does not preclude clinics from maintaining records for a longer period of time", [], (.fact "105 CMR 140.302(C) is to establish a minimum retention period and does not preclude clinics from maintaining records for a longer period of time"), .review, 37737⟩,
  -- (1) In accordance with M.G.L. c. 111, § 70, each clinic shall maintain records of the diagnosis and treatment of patients under its care for a minimum of 20 years after the discharge or the final treatment of the patient to whom the record relates.
  ⟨.duty, "In accordance with M.G.L. c. 111, § 70, each clinic", .yes, .no, "maintain records of the diagnosis and treatment of patients under its care for a minimum of 20 years after the discharge or the final treatment of the patient to whom the record relates", [], (.fact "maintain records of the diagnosis and treatment of patients under its care for a minimum of 20 years after the discharge or the final treatment of the patient to whom the record relates"), .review, 37738⟩,
  -- Medical records may be handwritten, printed, typed or in electronic digital format, or converted to electronic digital format or an alternative archival method.
  ⟨.permission, "Medical records", .yes, .no, "be handwritten, printed, typed or in electronic digital format, or converted to electronic digital format or an alternative archival method", [], (.fact "be handwritten, printed, typed or in electronic digital format, or converted to electronic digital format or an alternative archival method"), .review, 37739⟩,
  -- Handwritten, printed or typed medical records converted to electronic digital format or an alternative archival format may be destroyed before the expiration of the 20-year retention period.
  ⟨.permission, "Handwritten, printed or typed medical records converted to electronic digital format or an alternative archival format", .yes, .no, "be destroyed before the expiration of the 20-year retention period", [], (.fact "be destroyed before the expiration of the 20-year retention period"), .review, 37740⟩
]
def art2500p1 : Array Rule := #[
  -- The manner of destruction must ensure the confidentiality of patient information.
  ⟨.duty, "The manner of destruction", .yes, .no, "ensure the confidentiality of patient information", [], (.fact "ensure the confidentiality of patient information"), .draft, 37741⟩,
  -- For purposes of 105 CMR 140.302, medical records in electronic digital format shall have the same force and effect as the original records from which they were made.
  ⟨.duty, "For purposes of 105 CMR 140.302, medical records in electronic digital format", .yes, .no, "have the same force and effect as the original records from which they were made", [], (.fact "have the same force and effect as the original records from which they were made"), .review, 37742⟩,
  -- (2) For the purpose of 105 CMR 140.302, a clinic shall not be required to consider the following as part of the medical record subject to the retention requirements in M.G.L. c. 111, § 70: radiological films, scans, other image records, raw psychological testing data, electronic fetal monitoring tracings, electroencephalograph, electrocardiography tracings and the like, provided that any signed narrative reports, interpretations or sample tracings reporting the results of such tests and procedures shall be maintained as part of the record.
  ⟨.ban, "For the purpose of 105 CMR 140.302, a clinic", (.fact "subject to the retention requirements in M.G.L. c. 111, § 70: radiological films, scans, other image records, raw psychological testing data, electronic fetal monitoring tracings, electroencephalograph, electrocardiography tracings and the like, provided that any signed narrative reports, interpretations or sample tracings reporting the results of such tests and procedures shall be maintained as part of the record"), .no, "be required to consider the following as part of the medical record", [], (.fact "be required to consider the following as part of the medical record"), .review, 37743⟩,
  -- Such records as described in 105 CMR 140.302(C)(2) shall be retained for a period of at least five years following the date of service.
  ⟨.duty, "Such records as described in 105 CMR 140.302(C)(2)", .yes, .no, "be retained for a period of at least five years following the date of service", [⟨"at least five years",.ge,5,1,"year"⟩], (.fact "be retained for a period of at least five years following the date of service"), .review, 37744⟩,
  -- (3) Medical records retained by the facility in accordance with 105 CMR 140.302(C) shall be made available, for inspection and copying, upon written request of the patient or his or her authorized representative.
  ⟨.duty, "Medical records retained by the facility in accordance with 105 CMR 140.302(C)", (.fact "upon written request of the patient or his or her authorized representative"), .no, "be made available, for inspection and copying", [], (.fact "be made available, for inspection and copying"), .review, 37745⟩,
  -- The clinic may charge a reasonable fee for copying, not to exceed the rate of copying expenses, as specified in M.G.L. c. 111, § 70.
  ⟨.permission, "The clinic", .yes, .no, "charge a reasonable fee for copying, not to exceed the rate of copying expenses, as specified in M.G.L. c. 111, § 70", [], (.fact "charge a reasonable fee for copying, not to exceed the rate of copying expenses, as specified in M.G.L. c. 111, § 70"), .draft, 37746⟩,
  -- (D) Each clinic shall maintain and use patient records in a manner that protects the confidentiality of the information contained therein.
  ⟨.duty, "Each clinic", .yes, .no, "maintain and use patient records in a manner that protects the confidentiality of the information contained therein", [], (.fact "maintain and use patient records in a manner that protects the confidentiality of the information contained therein"), .review, 37747⟩,
  -- Printed copies of electronically stored records shall be disposed of in a manner that ensures the confidentiality of patient information.
  ⟨.duty, "Printed copies of electronically stored records", .yes, .no, "be disposed of in a manner that ensures the confidentiality of patient information", [], (.fact "be disposed of in a manner that ensures the confidentiality of patient information"), .review, 37748⟩,
  -- (E) Each clinic shall make all patient records available promptly to any agent of the Department.
  ⟨.duty, "Each clinic", .yes, .no, "make all patient records available promptly to any agent of the Department", [], (.fact "make all patient records available promptly to any agent of the Department"), .draft, 37749⟩,
  -- (F) At the expiration of 20 years after the discharge or the final treatment of the patient to whom a retained medical record relates, a clinic may destroy the medical record.
  ⟨.permission, "At the expiration of 20 years after the discharge or the final treatment of the patient to whom a retained medical record relates, a clinic", .yes, .no, "destroy the medical record", [], (.fact "destroy the medical record"), .draft, 37750⟩,
  -- The manner of destruction must ensure the confidentiality of patient information.
  ⟨.duty, "The manner of destruction", .yes, .no, "ensure the confidentiality of patient information", [], (.fact "ensure the confidentiality of patient information"), .draft, 37751⟩,
  -- At least 30 calendar days prior to the proposed date of destruction of a medical record(s), a clinic shall provide written notification to the Department generally indicating the type of records to be destroyed and the dates of service exceeding the applicable retention period, as specified in guidelines of the Department, of the clinic’s intent to destroy medical record(s) exceeding the 20-year retention period.
  ⟨.duty, "a clinic", (.fact "At least 30 calendar days prior to the proposed date of destruction of a medical record(s)"), .no, "provide written notification to the Department generally indicating the type of records to be destroyed and the dates of service exceeding the applicable retention period, as specified in guidelines of the Department, of the clinic’s intent to destroy medical record(s) exceeding the 20-year retention period", [], (.fact "provide written notification to the Department generally indicating the type of records to be destroyed and the dates of service exceeding the applicable retention period, as specified in guidelines of the Department, of the clinic’s intent to destroy medical record(s) exceeding the 20-year retention period"), .review, 37752⟩,
  -- A clinic may, but is not required to, notify a patient before destroying the patient’s medical record pursuant to 105 CMR 140.302.
  ⟨.permission, "A clinic", .yes, .no, "but is not required to, notify a patient before destroying the patient’s medical record pursuant to 105 CMR 140.302", [], (.fact "but is not required to, notify a patient before destroying the patient’s medical record pursuant to 105 CMR 140.302"), .review, 37753⟩,
  -- (G) A clinic shall provide written notice to a patient of the patient’s right to inspect and to receive a copy of the patient’s medical records and the clinic’s medical record retention policy, as specified in M.G.L., c. 111, § 70.
  ⟨.duty, "A clinic", .yes, .no, "provide written notice to a patient of the patient’s right to inspect and to receive a copy of the patient’s medical records and the clinic’s medical record retention policy, as specified in M.G.L., c. 111, § 70", [], (.fact "provide written notice to a patient of the patient’s right to inspect and to receive a copy of the patient’s medical records and the clinic’s medical record retention policy, as specified in M.G.L., c. 111, § 70"), .review, 37754⟩,
  -- (H) Each urgent care clinic shall provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider, if any.
  ⟨.duty, "Each urgent care clinic", (.fact "if any"), .no, "provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider", [], (.fact "provide a copy of the medical record of each visit to the patient at the end of the visit or as soon as available and, with the patient’s consent, provide a facsimile or electronically transmitted copy of the medical record of the visit to the patient’s primary care provider"), .review, 37755⟩,
  -- Such copies or transmission shall be provided at no charge to the patient.
  ⟨.duty, "Such copies or transmission", .yes, .no, "be provided at no charge to the patient", [], (.fact "be provided at no charge to the patient"), .review, 37756⟩
]
def art2500 : Article := ⟨2500,"105 CMR 140.302",(art2500p0 ++ art2500p1)⟩

-- 105 CMR 140.303 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2501p0 : Array Rule := #[
  -- Each clinic shall have visibly posted a notice, the mandatory heading “NOTICE OF PATIENTS’ RIGHTS” in block letters at least one inch high and containing all the rights provided by M.G.L. c. 111, § 70E.
  ⟨.duty, "Each clinic", .yes, .no, "have visibly posted a notice, the mandatory heading “NOTICE OF PATIENTS’ RIGHTS” in block letters at least one inch high and containing all the rights provided by M.G.L. c. 111, § 70E", [], (.fact "have visibly posted a notice, the mandatory heading “NOTICE OF PATIENTS’ RIGHTS” in block letters at least one inch high and containing all the rights provided by M.G.L. c. 111, § 70E"), .review, 37757⟩,
  -- The notice shall be posted in at least one central area where all patients are likely to see it.
  ⟨.duty, "The notice", (.fact "where all patients are likely to see it"), .no, "be posted in at least one central area", [], (.fact "be posted in at least one central area"), .review, 37758⟩,
  -- In addition, the clinic shall provide a written document containing all the rights provided by M.G.L. c. 111, § 70E, in understandable language and translated into the major languages spoken by the clinic’s patients, to each patient at his or her first visit to the clinic.
  ⟨.duty, "In addition, the clinic", .yes, .no, "provide a written document containing all the rights provided by M.G.L. c. 111, § 70E, in understandable language and translated into the major languages spoken by the clinic’s patients, to each patient at his or her first visit to the clinic", [], (.fact "provide a written document containing all the rights provided by M.G.L. c. 111, § 70E, in understandable language and translated into the major languages spoken by the clinic’s patients, to each patient at his or her first visit to the clinic"), .review, 37759⟩
]
def art2501 : Article := ⟨2501,"105 CMR 140.303",art2501p0⟩

-- 105 CMR 140.304 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2502p0 : Array Rule := #[
  -- Each clinic shall make arrangements for the delivery of the services it provides during the hours when it is not open, at least through an answering service or, with the exception of clinics providing mental health services, a recorded message referring patients to another provider of the same services as geographically close as possible and open at those hours.
  ⟨.duty, "Each clinic", (.fact "when it is not open, at least through an answering service or, with the exception of clinics providing mental health services, a recorded message referring patients to another provider of the same services as geographically close as possible and open at those hours"), .no, "make arrangements for the delivery of the services it provides during the hours", [], (.fact "make arrangements for the delivery of the services it provides during the hours"), .review, 37760⟩,
  -- (1) Mental Health clinics must provide an answering service after hours, in accordance with 105 CMR 140.520(E).
  ⟨.duty, "Mental Health clinics", .yes, .no, "provide an answering service after hours, in accordance with 105 CMR 140.520(E)", [], (.fact "provide an answering service after hours, in accordance with 105 CMR 140.520(E)"), .review, 37761⟩,
  -- (2) A limited services clinic may provide a taped message directing patients to a toll-free number that will enable the patient to speak directly with a practitioner.
  ⟨.permission, "A limited services clinic", .yes, .no, "provide a taped message directing patients to a toll-free number that will enable the patient to speak directly with a practitioner", [], (.fact "provide a taped message directing patients to a toll-free number that will enable the patient to speak directly with a practitioner"), .draft, 37762⟩,
  -- These arrangements shall be reflected in a written policy provided to all the clinic’s patients.
  ⟨.duty, "These arrangements", .yes, .no, "be reflected in a written policy provided to all the clinic’s patients", [], (.fact "be reflected in a written policy provided to all the clinic’s patients"), .review, 37763⟩
]
def art2502 : Article := ⟨2502,"105 CMR 140.304",art2502p0⟩

-- 105 CMR 140.305 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2503p0 : Array Rule := #[
  -- (A) Each clinic shall have a written policy addressing the procedures for calling 911 for patients who need emergencytreatment.
  ⟨.duty, "Each clinic", .yes, .no, "have a written policy addressing the procedures for calling 911 for patients who need emergencytreatment", [], (.fact "have a written policy addressing the procedures for calling 911 for patients who need emergencytreatment"), .draft, 37764⟩,
  -- A clinic is not precluded from entering into agreements for inter-facility transport in nonemergency situations.
  ⟨.statement, "", .yes, .no, "A clinic is not precluded from entering into agreements for inter-facility transport in nonemergency situations.", [], (.fact "A clinic is not precluded from entering into agreements for inter-facility transport in nonemergency situations."), .nonoperative, 37765⟩,
  -- (B) Each clinic providing obstetrical services shall, prior to each patient’s expected delivery date, arrange for the patient to be admitted for delivery to a facility licensed to perform deliveries.
  ⟨.duty, "Each clinic providing obstetrical services", .yes, .no, "prior to each patient’s expected delivery date, arrange for the patient to be admitted for delivery to a facility licensed to perform deliveries", [], (.fact "prior to each patient’s expected delivery date, arrange for the patient to be admitted for delivery to a facility licensed to perform deliveries"), .draft, 37766⟩,
  -- Unless the patient objects, the clinic shall send a copy of the record of its obstetrical care of the patient to this facility at the beginning of the patient’s third trimester of pregnancy, and update it as necessary.
  ⟨.duty, "the clinic", .yes, (.fact "Unless the patient objects"), "send a copy of the record of its obstetrical care of the patient to this facility at the beginning of the patient’s third trimester of pregnancy, and update it as necessary", [], (.both (.fact "send a copy of the record of its obstetrical care of the patient to this facility at the beginning of the patient’s third trimester of pregnancy,") (.fact "update it as necessary")), .draft, 37767⟩,
  -- (C) Whenever a clinic refers a patient to another facility, agency, or health care provider, unless the patient objects (except in the case of involuntary commitment to a psychiatric hospital) it shall send a copy of relevant portions of the clinic patient’s record to such facility, agency, or provider.
  ⟨.duty, "agency, or health care provider", (.fact "Whenever a clinic refers a patient to another facility"), (.fact "unless the patient objects (except in the case of involuntary commitment to a psychiatric hospital) it"), "send a copy of relevant portions of the clinic patient’s record to such facility, agency, or provider", [], (.fact "send a copy of relevant portions of the clinic patient’s record to such facility, agency, or provider"), .review, 37768⟩
]
def art2503 : Article := ⟨2503,"105 CMR 140.305",art2503p0⟩

-- 105 CMR 140.306 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2504p0 : Array Rule := #[
  -- Each clinic shall develop a written procedure that ensuring prompt and complete investigations of all serious complaints filed against the clinic, employees of the clinic or members of its professional staff.
  ⟨.duty, "Each clinic", .yes, .no, "develop a written procedure that ensuring prompt and complete investigations of all serious complaints filed against the clinic, employees of the clinic or members of its professional staff", [], (.fact "develop a written procedure that ensuring prompt and complete investigations of all serious complaints filed against the clinic, employees of the clinic or members of its professional staff"), .review, 37769⟩,
  -- The procedure shall include, at a minimum, the following provisions:
  ⟨.inclusion, "The procedure", .yes, .no, "at a minimum, the following provisions", [], (.fact "at a minimum, the following provisions"), .review, 37770⟩,
  -- (A) Designation of a senior member of the clinic administration as the person responsible for overseeing the investigation of serious complaints lodged against the clinic, an employee or member of the professional staff;
  ⟨.statement, "", .yes, .no, "(A) Designation of a senior member of the clinic administration as the person responsible for overseeing the investigation of serious complaints lodged against the clinic, an employee or member of the professional staff;", [], (.fact "(A) Designation of a senior member of the clinic administration as the person responsible for overseeing the investigation of serious complaints lodged against the clinic, an employee or member of the professional staff;"), .nonoperative, 37771⟩,
  -- (B) Establishment of a reporting procedure ensuring the designated administrator will receive from clinical staff written reports of serious complaints within one day of the clinic’s receipt of the serious complaint;
  ⟨.procedure, "Establishment of a reporting procedure ensuring the designated administrator", .yes, .no, "receive from clinical staff written reports of serious complaints within one day of the clinic’s receipt of the serious complaint", [⟨"within one day",.le,1,1,"day"⟩], (.fact "receive from clinical staff written reports of serious complaints within one day of the clinic’s receipt of the serious complaint"), .review, 37772⟩,
  -- (C) Development by the designated administrator of a written process of investigation, which shall include the following:
  ⟨.inclusion, "Development by the designated administrator of a written process of investigation", (.fact "which"), .no, "the following", [], (.fact "the following"), .review, 37773⟩,
  -- (1) A process of fact-gathering, including provision for interviewing of the complainant, patient, and relevant witnesses;
  ⟨.statement, "", .yes, .no, "(1) A process of fact-gathering, including provision for interviewing of the complainant, patient, and relevant witnesses;", [], (.fact "(1) A process of fact-gathering, including provision for interviewing of the complainant, patient, and relevant witnesses;"), .nonoperative, 37774⟩,
  -- (2) Creation of a complaint file that includes the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken, if any;
  ⟨.inclusion, "Creation of a complaint file", (.both (.fact "if any") (.fact "that")), .no, "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken", [], (.fact "the original report of complaint, progress reports as investigation is carried out and outcome of investigation including action taken"), .review, 37775⟩,
  -- (3) Notification of the complainant of the outcome of the investigation.
  ⟨.statement, "", .yes, .no, "(3) Notification of the complainant of the outcome of the investigation.", [], (.fact "(3) Notification of the complainant of the outcome of the investigation."), .nonoperative, 37776⟩,
  -- (D) The complaint files shall be available for inspection by agents of the Department.
  ⟨.duty, "The complaint files", .yes, .no, "be available for inspection by agents of the Department", [], (.fact "be available for inspection by agents of the Department"), .review, 37777⟩
]
def art2504 : Article := ⟨2504,"105 CMR 140.306",art2504p0⟩

-- 105 CMR 140.307 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2505p0 : Array Rule := #[
  -- (A) A clinic shall immediately report to the Department, pursuant to Department guidelines, any of the following incidents occuring on premises covered by its license:
  ⟨.duty, "A clinic", .yes, .no, "immediately report to the Department, pursuant to Department guidelines, any of the following incidents occuring on premises covered by its license", [], (.fact "immediately report to the Department, pursuant to Department guidelines, any of the following incidents occuring on premises covered by its license"), .review, 37778⟩,
  -- (1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;", [], (.fact "(1) death that is unanticipated, not related to the natural course of the patient’s illness or underlying condition, or that is the result of an error or other incident as specified in guidelines of the Department;"), .nonoperative, 37779⟩,
  -- (2) full or partial evacuation of the facility for any reason;
  ⟨.statement, "", .yes, .no, "(2) full or partial evacuation of the facility for any reason;", [], (.fact "(2) full or partial evacuation of the facility for any reason;"), .nonoperative, 37780⟩,
  -- (3) fire; (4) suicide; (5) serious criminal acts;
  ⟨.statement, "", .yes, .no, "(3) fire; (4) suicide; (5) serious criminal acts;", [], (.fact "(3) fire; (4) suicide; (5) serious criminal acts;"), .nonoperative, 37781⟩,
  -- (6) pending or actual strike action by its employees, and contingency plans for operation of the clinic;
  ⟨.statement, "", .yes, .no, "(6) pending or actual strike action by its employees, and contingency plans for operation of the clinic;", [], (.fact "(6) pending or actual strike action by its employees, and contingency plans for operation of the clinic;"), .nonoperative, 37782⟩,
  -- (7) reports on surgery-related and anesthesia-related complications that result in serious morbidity or death of a patient;
  ⟨.statement, "", .yes, .no, "(7) reports on surgery-related and anesthesia-related complications that result in serious morbidity or death of a patient;", [], (.fact "(7) reports on surgery-related and anesthesia-related complications that result in serious morbidity or death of a patient;"), .nonoperative, 37783⟩,
  -- or (8) any other serious incident or accident as specified in guidelines of the Department.
  ⟨.statement, "", .yes, .no, "or (8) any other serious incident or accident as specified in guidelines of the Department.", [], (.fact "or (8) any other serious incident or accident as specified in guidelines of the Department."), .nonoperative, 37784⟩,
  -- (B) A clinic shall immediately report to the Department, for any patient treated at the clinic, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice.
  ⟨.duty, "A clinic", .yes, .no, "immediately report to the Department, for any patient treated at the clinic, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice", [], (.fact "immediately report to the Department, for any patient treated at the clinic, any suspected instance(s) of abuse, neglect, mistreatment of that patient, or misappropriation of that patient’s property, at or by a nursing home, rest home, home health, home maker or hospice"), .review, 37785⟩,
  -- (C) A clinic shall report to the Department any other serious incident occurring on premises covered by the clinic’s license that seriously affects the health and safety of a patient(s) or that causes serious physical injury to a patient(s) within seven calendar days of the date of occurrence of the event.
  ⟨.duty, "A clinic", .yes, .no, "report to the Department any other serious incident occurring on premises covered by the clinic’s license that seriously affects the health and safety of a patient(s) or that causes serious physical injury to a patient(s) within seven calendar days of the date of occurrence of the event", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "report to the Department any other serious incident occurring on premises covered by the clinic’s license that seriously affects the health and safety of a patient(s) or that causes serious physical injury to a patient(s) within seven calendar days of the date of occurrence of the event"), .review, 37786⟩,
  -- (D) If an ambulatory surgery center makes a report of any incident pursuant to 105 CMR 140.307(A), (B) or (C), and the incident meets the definition of Serious Reportable Event in 105 CMR 140.308(A) or a medication error within the definition of a Serious Adverse Drug Event (SADE) pursuant to 105 CMR 140.308(A), the ambulatory surgery center also shall comply with the requirements of 105 CMR 140.308.
  ⟨.duty, "(B) or (C), and the incident meets the definition of Serious Reportable Event in 105 CMR 140.308(A) or a medication error within the definition of a Serious Adverse Drug Event (SADE) pursuant to 105 CMR 140.308(A), the ambulatory surgery center also", (.fact "If an ambulatory surgery center makes a report of any incident pursuant to 105 CMR 140.307(A)"), .no, "comply with the requirements of 105 CMR 140.308", [], (.fact "comply with the requirements of 105 CMR 140.308"), .review, 37787⟩
]
def art2505 : Article := ⟨2505,"105 CMR 140.307",art2505p0⟩

-- 105 CMR 140.308 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2506p0 : Array Rule := #[
  -- Events (A) Definitions. For the purposes of 105 CMR 140.308.
  ⟨.statement, "", .yes, .no, "Events (A) Definitions. For the purposes of 105 CMR 140.308.", [], (.fact "Events (A) Definitions. For the purposes of 105 CMR 140.308."), .nonoperative, 37788⟩,
  -- National Quality Forum (NQF). The not-for-profit membership organization created to lead national collaboration to improve health and healthcare through measurement.
  ⟨.definition, "National Quality Forum (NQF)", .yes, .no, "The not-for-profit membership organization created to lead national collaboration to improve health and healthcare through measurement", [], (.fact "The not-for-profit membership organization created to lead national collaboration to improve health and healthcare through measurement"), .review, 37789⟩,
  -- Preventable. An event that could have been anticipated and prepared for, but that occurs because of an error or other system failure including, but not limited to, lack of adherence to best practices, patient safety guidelines or established policies and procedures.
  ⟨.definition, "Preventable", .yes, .no, "An event that could have been anticipated and prepared for, but that occurs because of an error or other system failure including, but not limited to, lack of adherence to best practices, patient safety guidelines or established policies and procedures", [], (.fact "An event that could have been anticipated and prepared for, but that occurs because of an error or other system failure including, but not limited to, lack of adherence to best practices, patient safety guidelines or established policies and procedures"), .review, 37790⟩,
  -- Serious Adverse Drug Event (SADE).
  ⟨.statement, "", .yes, .no, "Serious Adverse Drug Event (SADE).", [], (.fact "Serious Adverse Drug Event (SADE)."), .nonoperative, 37791⟩,
  -- Any untoward, preventable medical occurrence associated with the use of a controlled substance, as defined in M.G.L. c. 94C, § 1, in humans that results in any of the following outcomes:
  ⟨.definition, "Any untoward, preventable medical occurrence associated with the use of a controlled substance", .yes, .no, "M.G.L. c. 94C, § 1, in humans that results in any of the following outcomes", [], (.fact "M.G.L. c. 94C, § 1, in humans that results in any of the following outcomes"), .review, 37792⟩,
  -- (1) death; (2) a life-threatening outcome;
  ⟨.statement, "", .yes, .no, "(1) death; (2) a life-threatening outcome;", [], (.fact "(1) death; (2) a life-threatening outcome;"), .nonoperative, 37793⟩,
  -- (3) inpatient hospitalization or prolongation of existing hospitalization;
  ⟨.statement, "", .yes, .no, "(3) inpatient hospitalization or prolongation of existing hospitalization;", [], (.fact "(3) inpatient hospitalization or prolongation of existing hospitalization;"), .nonoperative, 37794⟩,
  -- (4) a persistent or significant incapacity or substantial disruption of the ability to conduct normal life functions;
  ⟨.statement, "", .yes, .no, "(4) a persistent or significant incapacity or substantial disruption of the ability to conduct normal life functions;", [], (.fact "(4) a persistent or significant incapacity or substantial disruption of the ability to conduct normal life functions;"), .nonoperative, 37795⟩,
  -- or (5) a congenital anomaly or birth defect;
  ⟨.statement, "", .yes, .no, "or (5) a congenital anomaly or birth defect;", [], (.fact "or (5) a congenital anomaly or birth defect;"), .nonoperative, 37796⟩,
  -- provided, however, that adverse medical occurrences directly associated with the use of a controlled substance in humans that may not immediately result in one of the outcomes listed in 105 CMR 140.308: Serious Adverse Drug Event (SADE)(1) through (5), may be considered a serious adverse drug event when they develop into or result in any of the outcomes listed in 105 CMR 140.308: Serious Adverse Drug Event (SADE)(1) through (5).
  ⟨.ban, "", (.both (.fact "provided, however, that adverse medical occurrences directly associated with the use of a controlled substance in humans that") (.fact "when they develop into or result in any of the outcomes listed in 105 CMR 140.308: Serious Adverse Drug Event (SADE)(1) through (5)")), .no, "immediately result in one of the outcomes listed in 105 CMR 140.308: Serious Adverse Drug Event (SADE)(1) through (5), may be considered a serious adverse drug event", [], (.fact "immediately result in one of the outcomes listed in 105 CMR 140.308: Serious Adverse Drug Event (SADE)(1) through (5), may be considered a serious adverse drug event"), .review, 37797⟩,
  -- Serious Reportable Event (SRE). An event that occurs on premises covered by an ASC’s license that results in an adverse patient outcome, is clearly identifiable and measurable, has been identified to be in a class of events that are largely preventable and harmful.
  ⟨.definition, "Serious Reportable Event (SRE)", .yes, .no, "An event that occurs on premises covered by an ASC’s license that results in an adverse patient outcome, is clearly identifiable and measurable, has been identified to be in a class of events that are largely preventable and harmful", [], (.fact "An event that occurs on premises covered by an ASC’s license that results in an adverse patient outcome, is clearly identifiable and measurable, has been identified to be in a class of events that are largely preventable and harmful"), .review, 37798⟩,
  -- The Department will issue and maintain a list of SREs based on those events included on the NQF’s table of reportable events to which 105 CMR 140.308 applies.
  ⟨.procedure, "The Department", .yes, .no, "and maintain a list of SREs based on those events included on the NQF’s table of reportable events to which 105 CMR 140.308 applies", [], (.fact "and maintain a list of SREs based on those events included on the NQF’s table of reportable events to which 105 CMR 140.308 applies"), .review, 37799⟩,
  -- Unambiguously the Result of a System Failure.
  ⟨.statement, "", .yes, .no, "Unambiguously the Result of a System Failure.", [], (.fact "Unambiguously the Result of a System Failure."), .nonoperative, 37800⟩,
  -- Events determined by the ASC to result from:
  ⟨.statement, "", .yes, .no, "Events determined by the ASC to result from:", [], (.fact "Events determined by the ASC to result from:"), .nonoperative, 37801⟩,
  -- (1) a failure to follow the ASC’s policies and procedures;
  ⟨.statement, "", .yes, .no, "(1) a failure to follow the ASC’s policies and procedures;", [], (.fact "(1) a failure to follow the ASC’s policies and procedures;"), .nonoperative, 37802⟩,
  -- (2) inadequate or nonexistent ASC policies and procedures;
  ⟨.statement, "", .yes, .no, "(2) inadequate or nonexistent ASC policies and procedures;", [], (.fact "(2) inadequate or nonexistent ASC policies and procedures;"), .nonoperative, 37803⟩,
  -- or (3) inadequate system design. (B) Reporting of SREs.
  ⟨.statement, "", .yes, .no, "or (3) inadequate system design. (B) Reporting of SREs.", [], (.fact "or (3) inadequate system design. (B) Reporting of SREs."), .nonoperative, 37804⟩,
  -- (1) Within seven calendar days of the date of discovery of an SRE, an ASC shall:
  ⟨.duty, "an ASC", (.fact "Within seven calendar days of the date of discovery of an SRE"), .no, "(1) Within seven calendar days of the date of discovery of an SRE, an ASC shall:", [⟨"Within seven calendar days",.le,7,1,"calendar day"⟩], (.fact "(1) Within seven calendar days of the date of discovery of an SRE, an ASC shall:"), .review, 37805⟩,
  -- (a) file a written report with the Department of an SRE (“SRE report”) as specified in guidelines of the Department;
  ⟨.statement, "", .yes, .no, "(a) file a written report with the Department of an SRE (“SRE report”) as specified in guidelines of the Department;", [], (.fact "(a) file a written report with the Department of an SRE (“SRE report”) as specified in guidelines of the Department;"), .nonoperative, 37806⟩,
  -- (b) inform the patient or the patient’s representative orally or in writing or both about: 1. the occurrence of the SRE including unanticipated outcomes of care, treatment and services provided as the result of an SRE;
  ⟨.statement, "", .yes, .no, "(b) inform the patient or the patient’s representative orally or in writing or both about: 1. the occurrence of the SRE including unanticipated outcomes of care, treatment and services provided as the result of an SRE;", [], (.fact "(b) inform the patient or the patient’s representative orally or in writing or both about: 1. the occurrence of the SRE including unanticipated outcomes of care, treatment and services provided as the result of an SRE;"), .nonoperative, 37807⟩,
  -- 2. the ASC’s policies and procedures and documented review process for making a preventability determination as required by 105 CMR 140.308(C);
  ⟨.statement, "", .yes, .no, "2. the ASC’s policies and procedures and documented review process for making a preventability determination as required by 105 CMR 140.308(C);", [], (.fact "2. the ASC’s policies and procedures and documented review process for making a preventability determination as required by 105 CMR 140.308(C);"), .nonoperative, 37808⟩,
  -- and 3. the option to receive a copy of the SRE report filed with the Department;
  ⟨.statement, "", .yes, .no, "and 3. the option to receive a copy of the SRE report filed with the Department;", [], (.fact "and 3. the option to receive a copy of the SRE report filed with the Department;"), .nonoperative, 37809⟩,
  -- and (c) affirm on the SRE report that the ASC has complied with the patient notification requirements of 105 CMR 140.308(B)(1)(b).
  ⟨.statement, "", .yes, .no, "and (c) affirm on the SRE report that the ASC has complied with the patient notification requirements of 105 CMR 140.308(B)(1)(b).", [], (.fact "and (c) affirm on the SRE report that the ASC has complied with the patient notification requirements of 105 CMR 140.308(B)(1)(b)."), .nonoperative, 37810⟩,
  -- (2) An ASC that provides services resulting from an SRE which did not occur on its premises shall file a written report with the Department within seven calendar days of the date of discovery of the SRE.
  ⟨.duty, "An ASC", (.fact "that provides services resulting from an SRE which did not occur on its premises"), .no, "file a written report with the Department within seven calendar days of the date of discovery of the SRE", [⟨"within seven calendar days",.le,7,1,"calendar day"⟩], (.both (.fact "file a written report with the Department") (.quantity "elapsed | within seven calendar days of the date of discovery of the SRE" ⟨"within seven calendar days",.le,7,1,"calendar day"⟩)), .review, 37811⟩
]
def art2506p1 : Array Rule := #[
  -- The reporting ASC shall comply with the requirements of 105 CMR 140.308(B)(1), but need not make a preventability determination for the SRE.
  ⟨.duty, "The reporting ASC", .yes, .no, "comply with the requirements of 105 CMR 140.308(B)(1), but need not make a preventability determination for the SRE", [], (.fact "comply with the requirements of 105 CMR 140.308(B)(1), but need not make a preventability determination for the SRE"), .review, 37812⟩,
  -- (C) Preventability Determination.
  ⟨.statement, "", .yes, .no, "(C) Preventability Determination.", [], (.fact "(C) Preventability Determination."), .nonoperative, 37813⟩,
  -- (1) An ASC shall establish policies and procedures for a documented review process to determine whether an SRE was:
  ⟨.duty, "An ASC", .yes, .no, "establish policies and procedures for a documented review process to determine whether an SRE was", [], (.fact "establish policies and procedures for a documented review process to determine whether an SRE was"), .review, 37814⟩,
  -- (a) preventable; (b) within the ASC’s control;
  ⟨.statement, "", .yes, .no, "(a) preventable; (b) within the ASC’s control;", [], (.fact "(a) preventable; (b) within the ASC’s control;"), .nonoperative, 37815⟩,
  -- and (c) unambiguously the result of a system failure.
  ⟨.statement, "", .yes, .no, "and (c) unambiguously the result of a system failure.", [], (.fact "and (c) unambiguously the result of a system failure."), .nonoperative, 37816⟩,
  -- An ASC shall make a preventability determination for all SREs occurring on premises covered by its license.
  ⟨.duty, "An ASC", .yes, .no, "make a preventability determination for all SREs occurring on premises covered by its license", [], (.fact "make a preventability determination for all SREs occurring on premises covered by its license"), .draft, 37817⟩,
  -- (2) No later than 30 days after the date of reporting of the SRE to the Department the ASC shall:
  ⟨.ban, "later than 30 days after the date of reporting of the SRE to the Department the ASC", .yes, .no, "(2) No later than 30 days after the date of reporting of the SRE to the Department the ASC shall:", [⟨"No later than 30 days",.le,30,1,"day"⟩], (.fact "(2) No later than 30 days after the date of reporting of the SRE to the Department the ASC shall:"), .review, 37818⟩,
  -- (a) make the preventability determination required by 105 CMR 140.308(C)(1);
  ⟨.statement, "", .yes, .no, "(a) make the preventability determination required by 105 CMR 140.308(C)(1);", [], (.fact "(a) make the preventability determination required by 105 CMR 140.308(C)(1);"), .nonoperative, 37819⟩,
  -- (b) file an updated SRE report with the Department describing the ASC’s preventability determination including, at a minimum, the following: 1. narrative description of the SRE;
  ⟨.statement, "", .yes, .no, "(b) file an updated SRE report with the Department describing the ASC’s preventability determination including, at a minimum, the following: 1. narrative description of the SRE;", [], (.fact "(b) file an updated SRE report with the Department describing the ASC’s preventability determination including, at a minimum, the following: 1. narrative description of the SRE;"), .nonoperative, 37820⟩,
  -- 2. analysis and identification of the root cause of the SRE;
  ⟨.statement, "", .yes, .no, "2. analysis and identification of the root cause of the SRE;", [], (.fact "2. analysis and identification of the root cause of the SRE;"), .nonoperative, 37821⟩,
  -- 3. analysis of the preventability criteria required by 105 CMR 140.308(C)(1);
  ⟨.statement, "", .yes, .no, "3. analysis of the preventability criteria required by 105 CMR 140.308(C)(1);", [], (.fact "3. analysis of the preventability criteria required by 105 CMR 140.308(C)(1);"), .nonoperative, 37822⟩,
  -- 4. description of the corrective actions developed, implemented and to be monitored by the ASC following discovery of the SRE;
  ⟨.statement, "", .yes, .no, "4. description of the corrective actions developed, implemented and to be monitored by the ASC following discovery of the SRE;", [], (.fact "4. description of the corrective actions developed, implemented and to be monitored by the ASC following discovery of the SRE;"), .nonoperative, 37823⟩,
  -- and 5. whether the ASC intends to charge or seek reimbursement for services provided by the ASC as a result of the SRE;
  ⟨.statement, "", .yes, .no, "and 5. whether the ASC intends to charge or seek reimbursement for services provided by the ASC as a result of the SRE;", [], (.fact "and 5. whether the ASC intends to charge or seek reimbursement for services provided by the ASC as a result of the SRE;"), .nonoperative, 37824⟩,
  -- and (c) provide a copy of the updated SRE report to the Department, the patient and any responsible third-party payer.
  ⟨.statement, "", .yes, .no, "and (c) provide a copy of the updated SRE report to the Department, the patient and any responsible third-party payer.", [], (.fact "and (c) provide a copy of the updated SRE report to the Department, the patient and any responsible third-party payer."), .nonoperative, 37825⟩,
  -- (3) For services to MassHealth members, the ASC shall perform the documented review process solely for purposes of reporting, not for purposes of determining reimbursement.
  ⟨.duty, "For services to MassHealth members, the ASC", .yes, .no, "perform the documented review process solely for purposes of reporting, not for purposes of determining reimbursement", [], (.fact "perform the documented review process solely for purposes of reporting, not for purposes of determining reimbursement"), .draft, 37826⟩,
  -- (D) Reimbursement for SREs. (1) An ASC may not charge or seek reimbursement from a patient or responsible third-party payer for services provided as a result of an SRE occurring on premises covered by the ASC’s license if the ASC determines that the SRE was:
  ⟨.ban, "Reimbursement for SREs. (1) An ASC", (.fact "if the ASC determines that the SRE was"), .no, "charge or seek reimbursement from a patient or responsible third-party payer for services provided as a result of an SRE occurring on premises covered by the ASC’s license", [], (.fact "charge or seek reimbursement from a patient or responsible third-party payer for services provided as a result of an SRE occurring on premises covered by the ASC’s license"), .review, 37827⟩,
  -- (a) preventable; and (b) unambiguously the result of a system failure, as required by 105 CMR 140.308(B) and (C).
  ⟨.statement, "", .yes, .no, "(a) preventable; and (b) unambiguously the result of a system failure, as required by 105 CMR 140.308(B) and (C).", [], (.fact "(a) preventable; and (b) unambiguously the result of a system failure, as required by 105 CMR 140.308(B) and (C)."), .nonoperative, 37828⟩,
  -- (2) An ASC shall immediately suspend or rescind any claims to any patient or responsible third-party payer pending the preventability determination and notification requirements of 105 CMR 140.308(C).
  ⟨.duty, "An ASC", .yes, .no, "immediately suspend or rescind any claims to any patient or responsible third-party payer pending the preventability determination and notification requirements of 105 CMR 140.308(C)", [], (.fact "immediately suspend or rescind any claims to any patient or responsible third-party payer pending the preventability determination and notification requirements of 105 CMR 140.308(C)"), .review, 37829⟩,
  -- (3) An ASC may charge or seek reimbursement for services it provides that result from an SRE that did not occur on its premises;
  ⟨.permission, "An ASC", .yes, .no, "charge or seek reimbursement for services it provides that result from an SRE that did not occur on its premises", [], (.fact "charge or seek reimbursement for services it provides that result from an SRE that did not occur on its premises"), .review, 37830⟩,
  -- however an ASC that provides services (treating facility) resulting from an SRE occurring on premises of a hospital licensed pursuant to 105 CMR 130.000: Hospital Licensure or a separately licensed ASC (responsible facility), may not charge or seek reimbursement for those services, if the treating facility and the responsible facility have common ownership or a common corporate parent.
  ⟨.ban, "however an ASC", (.both (.fact "if the treating facility and the responsible facility have common ownership or a common corporate parent") (.fact "that provides services (treating facility) resulting from an SRE occurring on premises of a hospital licensed pursuant to 105 CMR 130.000: Hospital Licensure or a separately licensed ASC (responsible facility)")), .no, "charge or seek reimbursement for those services", [], (.fact "charge or seek reimbursement for those services"), .review, 37831⟩,
  -- (4) Any dispute(s) arising between the ASC and any responsible third-party payer resulting from a charge or claim for reimbursement for services provided by the ASC as a result of an SRE shall be addressed through the third-party payer’s provider claims appeals process.
  ⟨.duty, "Any dispute(s) arising between the ASC and any responsible third-party payer resulting from a charge or claim for reimbursement for services provided by the ASC as a result of an SRE", .yes, .no, "be addressed through the third-party payer’s provider claims appeals process", [], (.fact "be addressed through the third-party payer’s provider claims appeals process"), .review, 37832⟩,
  -- (5) The provisions of 105 CMR 140.308(D) shall not be construed to prohibit a Medicare provider from submitting a claim for reimbursement to the Medicare program.
  ⟨.construction, "The provisions of 105 CMR 140.308(D)", .yes, .no, "shall not be construed to prohibit a Medicare provider from submitting a claim for reimbursement to the Medicare program", [], (.fact "shall not be construed to prohibit a Medicare provider from submitting a claim for reimbursement to the Medicare program"), .review, 37833⟩,
  -- (6) For services to MassHealth members, the ASC shall perform the documented review process solely for the purposes of reporting, not for purposes of determining reimbursement.
  ⟨.duty, "For services to MassHealth members, the ASC", .yes, .no, "perform the documented review process solely for the purposes of reporting, not for purposes of determining reimbursement", [], (.fact "perform the documented review process solely for the purposes of reporting, not for purposes of determining reimbursement"), .draft, 37834⟩,
  -- (E) Serious Adverse Drug Events. (1) Within seven days of the date of discovery of a medication error that occurs or occurred on the premises of the ASC and that meets the definition of a SADE, an ASC shall report the SADE to the Department as specified in guidelines of the Department.
  ⟨.duty, "Serious Adverse Drug Events. (1) Within seven days of the date of discovery of a medication error", (.fact "that occurs or occurred on the premises of the ASC and that meets the definition of a SADE, an ASC"), .no, "report the SADE to the Department as specified in guidelines of the Department", [⟨"Within seven days",.le,7,1,"day"⟩], (.fact "report the SADE to the Department as specified in guidelines of the Department"), .review, 37835⟩
]
def art2506p2 : Array Rule := #[
  -- (2) If a SADE also is an SRE, the ASC shall also comply with the requirements of 105 CMR 140.308(B), (C) and (D).
  ⟨.duty, "the ASC", (.fact "If a SADE also is an SRE"), .no, "also comply with the requirements of 105 CMR 140.308(B), (C) and (D)", [], (.fact "also comply with the requirements of 105 CMR 140.308(B), (C) and (D)"), .review, 37836⟩,
  -- (3) Upon first discovering, through diagnostic evaluation and assessment of an individual patient, that a SADE has resulted from a patient’s use, consumption or interaction with any pharmaceutical or drug preparation, an ASC must report the event to the federal MedWatch Program, as well as the pharmacy from which the drug was produced or compounded in addition to all other reporting requirements.
  ⟨.duty, "through diagnostic evaluation and assessment of an individual patient", (.both (.fact "Upon first discovering") (.fact "that a SADE has resulted from a patient’s use, consumption or interaction with any pharmaceutical or drug preparation, an ASC")), .no, "report the event to the federal MedWatch Program, as well as the pharmacy from which the drug was produced or compounded in addition to all other reporting requirements", [], (.fact "report the event to the federal MedWatch Program, as well as the pharmacy from which the drug was produced or compounded in addition to all other reporting requirements"), .review, 37837⟩,
  -- (4) Any facility failing to comply with 105 CMR 140.308(E) may:
  ⟨.permission, "Any facility failing to comply with 105 CMR 140.308(E)", .yes, .no, "(4) Any facility failing to comply with 105 CMR 140.308(E) may:", [], (.fact "(4) Any facility failing to comply with 105 CMR 140.308(E) may:"), .review, 37838⟩,
  -- (a) be fined up to $1,000 per day per violation;
  ⟨.statement, "", .yes, .no, "(a) be fined up to $1,000 per day per violation;", [], (.fact "(a) be fined up to $1,000 per day per violation;"), .nonoperative, 37839⟩,
  -- (b) have its license revoked or suspended by the Department;
  ⟨.statement, "", .yes, .no, "(b) have its license revoked or suspended by the Department;", [], (.fact "(b) have its license revoked or suspended by the Department;"), .nonoperative, 37840⟩,
  -- or (c) be fined up to $1,000 per day per violation and have its license revoked or suspended by the Department.
  ⟨.statement, "", .yes, .no, "or (c) be fined up to $1,000 per day per violation and have its license revoked or suspended by the Department.", [], (.fact "or (c) be fined up to $1,000 per day per violation and have its license revoked or suspended by the Department."), .nonoperative, 37841⟩
]
def art2506 : Article := ⟨2506,"105 CMR 140.308",(art2506p0 ++ (art2506p1 ++ art2506p2))⟩

-- 105 CMR 140.309 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2507p0 : Array Rule := #[
  -- Reporting (A) Definitions. Healthcare-associated Infection (HAI).
  ⟨.statement, "", .yes, .no, "Reporting (A) Definitions. Healthcare-associated Infection (HAI).", [], (.fact "Reporting (A) Definitions. Healthcare-associated Infection (HAI)."), .nonoperative, 37842⟩,
  -- A localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that:
  ⟨.statement, "", .yes, .no, "A localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that:", [], (.fact "A localized or systemic condition that results from an adverse reaction to the presence of an infectious agent or its toxins that:"), .nonoperative, 37843⟩,
  -- (1) occurs in a patient in an ambulatory surgery center (ASC);
  ⟨.statement, "", .yes, .no, "(1) occurs in a patient in an ambulatory surgery center (ASC);", [], (.fact "(1) occurs in a patient in an ambulatory surgery center (ASC);"), .nonoperative, 37844⟩,
  -- and (2) was not present or incubating at the time of the admission during which the reaction occurs;
  ⟨.statement, "", .yes, .no, "and (2) was not present or incubating at the time of the admission during which the reaction occurs;", [], (.fact "and (2) was not present or incubating at the time of the admission during which the reaction occurs;"), .nonoperative, 37845⟩,
  -- (3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;
  ⟨.statement, "", .yes, .no, "(3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;", [], (.fact "(3) meets the criteria for a specific infection as defined by the federal Centers for Disease Control and Prevention and its National Healthcare Safety Network;"), .nonoperative, 37846⟩,
  -- and (4) any additional elements as set forth in administrative guidelines of the Deaprtment based on the National Healthcare Safety Network.
  ⟨.statement, "", .yes, .no, "and (4) any additional elements as set forth in administrative guidelines of the Deaprtment based on the National Healthcare Safety Network.", [], (.fact "and (4) any additional elements as set forth in administrative guidelines of the Deaprtment based on the National Healthcare Safety Network."), .nonoperative, 37847⟩,
  -- National Healthcare Safety Network (NHSN).
  ⟨.statement, "", .yes, .no, "National Healthcare Safety Network (NHSN).", [], (.fact "National Healthcare Safety Network (NHSN)."), .nonoperative, 37848⟩,
  -- The HAI tracking system operated by the federal Centers for Disease Control and Prevention.
  ⟨.statement, "", .yes, .no, "The HAI tracking system operated by the federal Centers for Disease Control and Prevention.", [], (.fact "The HAI tracking system operated by the federal Centers for Disease Control and Prevention."), .nonoperative, 37849⟩,
  -- (B) HAI Reporting by Ambulatory Surgery Centers.
  ⟨.statement, "", .yes, .no, "(B) HAI Reporting by Ambulatory Surgery Centers.", [], (.fact "(B) HAI Reporting by Ambulatory Surgery Centers."), .nonoperative, 37850⟩,
  -- (1) Each ASC shall: (a) register with the NHSN;
  ⟨.duty, "Each ASC", .yes, .no, "(a) register with the NHSN", [], (.fact "(a) register with the NHSN"), .review, 37851⟩,
  -- and (b) grant access to the Department, in accordance with guidelines of the Department, to healthcare-associated infection data elements reportable to the NHSN.
  ⟨.statement, "", .yes, .no, "and (b) grant access to the Department, in accordance with guidelines of the Department, to healthcare-associated infection data elements reportable to the NHSN.", [], (.fact "and (b) grant access to the Department, in accordance with guidelines of the Department, to healthcare-associated infection data elements reportable to the NHSN."), .nonoperative, 37852⟩,
  -- (2) Each ASC shall collect and submit to the NHSN, and then grant access as provided under 105 CMR 140.309(B) to the Department to healthcare-associated infection data elements.
  ⟨.duty, "Each ASC", .yes, .no, "collect and submit to the NHSN, and then grant access as provided under 105 CMR 140.309(B) to the Department to healthcare-associated infection data elements", [], (.fact "collect and submit to the NHSN, and then grant access as provided under 105 CMR 140.309(B) to the Department to healthcare-associated infection data elements"), .review, 37853⟩,
  -- (3) Each ASC shall collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department.
  ⟨.duty, "Each ASC", .yes, .no, "collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department", [], (.fact "collect and submit to the Department other data related to infection control, including process measures, in accordance with guidelines of the Department"), .review, 37854⟩
]
def art2507 : Article := ⟨2507,"105 CMR 140.309",art2507p0⟩

-- 105 CMR 140.310 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2508p0 : Array Rule := #[
  -- Each clinic shall designate a person to administer the clinic and ensure that it complies with applicable statutes and regulations.
  ⟨.duty, "Each clinic", .yes, .no, "designate a person to administer the clinic and ensure that it complies with applicable statutes and regulations", [], (.fact "designate a person to administer the clinic and ensure that it complies with applicable statutes and regulations"), .review, 37855⟩,
  -- The clinic administrator must be physically present in the clinic as necessary to perform the duties of his or her position.
  ⟨.duty, "The clinic administrator", .yes, .no, "be physically present in the clinic as necessary to perform the duties of his or her position", [], (.fact "be physically present in the clinic as necessary to perform the duties of his or her position"), .review, 37856⟩,
  -- In his or her absence, a professional staff person with the appropriate skills and training shall be designated to act in his or her place.
  ⟨.duty, "In his or her absence, a professional staff person with the appropriate skills and training", .yes, .no, "be designated to act in his or her place", [], (.fact "be designated to act in his or her place"), .review, 37857⟩
]
def art2508 : Article := ⟨2508,"105 CMR 140.310",art2508p0⟩

-- 105 CMR 140.311 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2509p0 : Array Rule := #[
  -- Each clinic shall designate a professional services director, who shall be responsible for the clinical services provided at the clinic.
  ⟨.duty, "Each clinic", .yes, .no, "designate a professional services director, who shall be responsible for the clinical services provided at the clinic", [], (.fact "designate a professional services director, who shall be responsible for the clinical services provided at the clinic"), .review, 37858⟩,
  -- The professional services director must be a health care professional possessing academic training and experience in direct patient care and shall be qualified to direct the services provided by the clinic.
  ⟨.construction, "The professional services director", .yes, .no, "be a health care professional possessing academic training and experience in direct patient care and shall be qualified to direct the services provided by the clinic", [], (.fact "be a health care professional possessing academic training and experience in direct patient care and shall be qualified to direct the services provided by the clinic"), .review, 37859⟩,
  -- The professional services director must be physically present in the clinic as necessary to oversee the professional services provided by the clinic.
  ⟨.duty, "The professional services director", .yes, .no, "be physically present in the clinic as necessary to oversee the professional services provided by the clinic", [], (.fact "be physically present in the clinic as necessary to oversee the professional services provided by the clinic"), .review, 37860⟩,
  -- In his or her absence, a professional staff person with the appropriate skills and training shall be designated to act in his or her place.
  ⟨.duty, "In his or her absence, a professional staff person with the appropriate skills and training", .yes, .no, "be designated to act in his or her place", [], (.fact "be designated to act in his or her place"), .review, 37861⟩,
  -- If the clinic provides only surgical services, the professional services director must be a surgeon.
  ⟨.construction, "the professional services director", (.fact "If the clinic provides only surgical services"), .no, "be a surgeon", [], (.fact "be a surgeon"), .review, 37862⟩
]
def art2509 : Article := ⟨2509,"105 CMR 140.311",art2509p0⟩

-- 105 CMR 140.312 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2510p0 : Array Rule := #[
  -- One person may serve as both clinic administrator and professional services director if he or she meets the requirements for both positions and can properly perform the duties of both positions.
  ⟨.permission, "One person", (.fact "if he or she meets the requirements for both positions and can properly perform the duties of both positions"), .no, "serve as both clinic administrator and professional services director", [], (.fact "serve as both clinic administrator and professional services director"), .review, 37863⟩
]
def art2510 : Article := ⟨2510,"105 CMR 140.312",art2510p0⟩

-- 105 CMR 140.313 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2511p0 : Array Rule := #[
  -- (A) One or more physicians, as necessary, shall provide, or supervise the provision of, all services involving the practice of medicine.
  ⟨.duty, "One or more physicians, as necessary", .yes, .no, "provide, or supervise the provision of, all services involving the practice of medicine", [], (.fact "provide, or supervise the provision of, all services involving the practice of medicine"), .review, 37864⟩,
  -- (B) At least one physician shall be present at the clinic whenever medical services are provided, unless these services are provided pursuant to written protocols or guidelines by a physician assistant or a nurse practicing in an expanded role in accordance with the regulations of the appropriate registration board.
  ⟨.duty, "At least one physician", (.fact "whenever medical services are provided, unless these services are provided pursuant to written protocols or guidelines by a physician assistant or a nurse practicing in an expanded role in accordance with the regulations of the appropriate registration board"), .no, "be present at the clinic", [], (.fact "be present at the clinic"), .review, 37865⟩
]
def art2511 : Article := ⟨2511,"105 CMR 140.313",art2511p0⟩

-- 105 CMR 140.314 https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
def art2512p0 : Array Rule := #[
  -- Each clinic shall retain a sufficient number of nurses qualified to provide the nursing services necessary to the type of care the clinic provides.
  ⟨.duty, "Each clinic", .yes, .no, "retain a sufficient number of nurses qualified to provide the nursing services necessary to the type of care the clinic provides", [], (.fact "retain a sufficient number of nurses qualified to provide the nursing services necessary to the type of care the clinic provides"), .draft, 37866⟩,
  -- These services shall be under the direction of a registered nurse.
  ⟨.duty, "These services", .yes, .no, "be under the direction of a registered nurse", [], (.fact "be under the direction of a registered nurse"), .review, 37867⟩
]
def art2512 : Article := ⟨2512,"105 CMR 140.314",art2512p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art2362, art2363, art2364, art2365, art2366, art2367, art2368, art2369, art2370, art2371, art2372, art2373, art2374, art2375, art2376, art2377, art2378, art2379, art2380, art2381, art2382, art2383, art2384, art2385, art2386, art2387, art2388, art2389, art2390, art2391, art2392, art2393, art2394, art2395, art2396, art2397, art2398, art2399, art2400, art2401, art2402, art2403, art2404, art2405, art2406, art2407, art2408, art2409, art2410, art2411, art2412, art2413, art2414, art2415, art2416, art2417, art2418, art2419, art2420, art2421, art2422, art2423, art2424, art2425, art2426, art2427, art2428, art2429, art2430, art2431, art2432, art2433, art2434, art2435, art2436, art2437, art2438, art2439, art2440, art2441, art2442, art2443, art2444, art2445, art2446, art2447, art2448, art2449, art2450, art2451, art2452, art2453, art2454, art2455, art2456, art2457, art2458, art2459, art2460, art2461, art2462, art2463, art2464, art2465, art2466, art2467, art2468, art2469, art2470, art2471, art2472, art2473, art2474, art2475, art2476, art2477, art2478, art2479, art2480, art2481, art2482, art2483, art2484, art2485, art2486, art2487, art2488, art2489, art2490, art2491, art2492, art2493, art2494, art2495, art2496, art2497, art2498, art2499, art2500, art2501, art2502, art2503, art2504, art2505, art2506, art2507, art2508, art2509, art2510, art2511, art2512]

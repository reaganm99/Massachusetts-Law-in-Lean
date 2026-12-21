import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 801 CMR 4.02 https://www.mass.gov/regulations/801-CMR-400-rates
def art16013p0 : Array Rule := #[
  -- EXECUTIVE OFFICE OF HEALTH AND HUMAN SERVICES 105 Department of Public Health Division of Health Facility Regulations
  ⟨.statement, "", .yes, .no, "EXECUTIVE OFFICE OF HEALTH AND HUMAN SERVICES 105 Department of Public Health Division of Health Facility Regulations", [], (.fact "EXECUTIVE OFFICE OF HEALTH AND HUMAN SERVICES 105 Department of Public Health Division of Health Facility Regulations"), .nonoperative, 286475⟩,
  -- (1) Convalescent, Nursing, Infirmary Homes Bed Size 1- 30 - $285 biennial 31- 60 - 480 biennial 61- 90 - 675 biennial 91-120 - 885 biennial 121-150 - 1,080 biennial 151-200 - 1,275 biennial 200+ - 1,485 biennial
  ⟨.statement, "", .yes, .no, "(1) Convalescent, Nursing, Infirmary Homes Bed Size 1- 30 - $285 biennial 31- 60 - 480 biennial 61- 90 - 675 biennial 91-120 - 885 biennial 121-150 - 1,080 biennial 151-200 - 1,275 biennial 200+ - 1,485 biennial", [], (.fact "(1) Convalescent, Nursing, Infirmary Homes Bed Size 1- 30 - $285 biennial 31- 60 - 480 biennial 61- 90 - 675 biennial 91-120 - 885 biennial 121-150 - 1,080 biennial 151-200 - 1,275 biennial 200+ - 1,485 biennial"), .nonoperative, 286476⟩,
  -- (2) Hospital Bed Size 10- 19 - $255 biennial 20- 50 - 360 biennial 51- 75 - 510 biennial 76-100 - 705 biennial 101-200 - 1,005 biennial 201-300 - 1,500 biennial 301-400 - 1,800 biennial 400+ - 2,010 biennial
  ⟨.statement, "", .yes, .no, "(2) Hospital Bed Size 10- 19 - $255 biennial 20- 50 - 360 biennial 51- 75 - 510 biennial 76-100 - 705 biennial 101-200 - 1,005 biennial 201-300 - 1,500 biennial 301-400 - 1,800 biennial 400+ - 2,010 biennial", [], (.fact "(2) Hospital Bed Size 10- 19 - $255 biennial 20- 50 - 360 biennial 51- 75 - 510 biennial 76-100 - 705 biennial 101-200 - 1,005 biennial 201-300 - 1,500 biennial 301-400 - 1,800 biennial 400+ - 2,010 biennial"), .nonoperative, 286477⟩,
  -- (3) Clinic - Outpatient Visits Outpatient Visit Less than 5,000 255 biennial 5,000 - 25,000 450 biennial 25,000 - 100,000 705 biennial 100,000 + 900 biennial (Mass.
  ⟨.statement, "", .yes, .no, "(3) Clinic - Outpatient Visits Outpatient Visit Less than 5,000 255 biennial 5,000 - 25,000 450 biennial 25,000 - 100,000 705 biennial 100,000 + 900 biennial (Mass.", [], (.fact "(3) Clinic - Outpatient Visits Outpatient Visit Less than 5,000 255 biennial 5,000 - 25,000 450 biennial 25,000 - 100,000 705 biennial 100,000 + 900 biennial (Mass."), .nonoperative, 286478⟩,
  -- Register #1579, 07/31/2026) (4) Clinical Laboratory License - Full $300 (per specialty) biennial
  ⟨.statement, "", .yes, .no, "Register #1579, 07/31/2026) (4) Clinical Laboratory License - Full $300 (per specialty) biennial", [], (.fact "Register #1579, 07/31/2026) (4) Clinical Laboratory License - Full $300 (per specialty) biennial"), .nonoperative, 286479⟩,
  -- (5) Clinical Laboratory License - Limited 300 biennial
  ⟨.statement, "", .yes, .no, "(5) Clinical Laboratory License - Limited 300 biennial", [], (.fact "(5) Clinical Laboratory License - Limited 300 biennial"), .nonoperative, 286480⟩,
  -- (6) Clinical Laboratory Provisional License - Full 300 (per specialty) 6 months
  ⟨.statement, "", .yes, .no, "(6) Clinical Laboratory Provisional License - Full 300 (per specialty) 6 months", [], (.fact "(6) Clinical Laboratory Provisional License - Full 300 (per specialty) 6 months"), .nonoperative, 286481⟩,
  -- (7) Clinical Laboratory Provisional License - Limited 300 6 months
  ⟨.statement, "", .yes, .no, "(7) Clinical Laboratory Provisional License - Limited 300 6 months", [], (.fact "(7) Clinical Laboratory Provisional License - Limited 300 6 months"), .nonoperative, 286482⟩,
  -- (8) Public Health Hospital Practical Nursing Schools 1,500 (This fee shall be waived for students accepting a position in the state hospital system for a minimum of one year.)
  ⟨.duty, "Public Health Hospital Practical Nursing Schools 1,500 (This fee", .yes, .no, "be waived for students accepting a position in the state hospital system for a minimum of one year.)", [], (.fact "be waived for students accepting a position in the state hospital system for a minimum of one year.)"), .review, 286483⟩,
  -- (9) Registration - X-ray Machines - Dental 45 per tube
  ⟨.statement, "", .yes, .no, "(9) Registration - X-ray Machines - Dental 45 per tube", [], (.fact "(9) Registration - X-ray Machines - Dental 45 per tube"), .nonoperative, 286484⟩,
  -- (10) Registration - X-ray Machines - Medical 75 annual
  ⟨.statement, "", .yes, .no, "(10) Registration - X-ray Machines - Medical 75 annual", [], (.fact "(10) Registration - X-ray Machines - Medical 75 annual"), .nonoperative, 286485⟩,
  -- (11) Registration - X-ray Machines - Hospitals 90 annual
  ⟨.statement, "", .yes, .no, "(11) Registration - X-ray Machines - Hospitals 90 annual", [], (.fact "(11) Registration - X-ray Machines - Hospitals 90 annual"), .nonoperative, 286486⟩,
  -- (12) Registration - Therapy Units 90 annual
  ⟨.statement, "", .yes, .no, "(12) Registration - Therapy Units 90 annual", [], (.fact "(12) Registration - Therapy Units 90 annual"), .nonoperative, 286487⟩,
  -- (13) Radiological Technologist License Initial Application 150 biennial Renewal 150 biennial
  ⟨.statement, "", .yes, .no, "(13) Radiological Technologist License Initial Application 150 biennial Renewal 150 biennial", [], (.fact "(13) Radiological Technologist License Initial Application 150 biennial Renewal 150 biennial"), .nonoperative, 286488⟩,
  -- (14) Mammography Facility License 600 annual Mammography Facility - X-ray Machines 300 per machine Division of Health Care Quality
  ⟨.statement, "", .yes, .no, "(14) Mammography Facility License 600 annual Mammography Facility - X-ray Machines 300 per machine Division of Health Care Quality", [], (.fact "(14) Mammography Facility License 600 annual Mammography Facility - X-ray Machines 300 per machine Division of Health Care Quality"), .nonoperative, 286489⟩,
  -- (1) Hospice Licensure Fee Annual Patient Caseload 1 - 49 patients 300 biennial 50 - 99 patients 375 biennial 100 - 199 patients 525 biennial 200 - 299 patients 675 biennial 300 - 399 patients 825 biennial 499 + patients 975 biennial
  ⟨.statement, "", .yes, .no, "(1) Hospice Licensure Fee Annual Patient Caseload 1 - 49 patients 300 biennial 50 - 99 patients 375 biennial 100 - 199 patients 525 biennial 200 - 299 patients 675 biennial 300 - 399 patients 825 biennial 499 + patients 975 biennial", [], (.fact "(1) Hospice Licensure Fee Annual Patient Caseload 1 - 49 patients 300 biennial 50 - 99 patients 375 biennial 100 - 199 patients 525 biennial 200 - 299 patients 675 biennial 300 - 399 patients 825 biennial 499 + patients 975 biennial"), .nonoperative, 286490⟩,
  -- (2) Architectural Plan Review Fees $10.50 per $1,000 of construction costs, with a (renovations of less than $50,000 to minimum of $1,500 and a maximum of $45,000 previously licensed facilities excepted) per plan review project Division of Food and Drug
  ⟨.statement, "", .yes, .no, "(2) Architectural Plan Review Fees $10.50 per $1,000 of construction costs, with a (renovations of less than $50,000 to minimum of $1,500 and a maximum of $45,000 previously licensed facilities excepted) per plan review project Division of Food and Drug", [⟨"less than $50,000",.lt,50000,1,"dollar"⟩], (.fact "(2) Architectural Plan Review Fees $10.50 per $1,000 of construction costs, with a (renovations of less than $50,000 to minimum of $1,500 and a maximum of $45,000 previously licensed facilities excepted) per plan review project Division of Food and Drug"), .nonoperative, 286491⟩,
  -- (1) Hypodermic Syringe-License to Sell 60 annual
  ⟨.statement, "", .yes, .no, "(1) Hypodermic Syringe-License to Sell 60 annual", [], (.fact "(1) Hypodermic Syringe-License to Sell 60 annual"), .nonoperative, 286492⟩,
  -- (2) Hypodermic Syringe-License to Obtain, Receive or Purchase 60 annual
  ⟨.statement, "", .yes, .no, "(2) Hypodermic Syringe-License to Obtain, Receive or Purchase 60 annual", [], (.fact "(2) Hypodermic Syringe-License to Obtain, Receive or Purchase 60 annual"), .nonoperative, 286493⟩,
  -- (3) Bottled Water and Carbonated Non-Alcoholic Beverages - In-State 75 annual
  ⟨.statement, "", .yes, .no, "(3) Bottled Water and Carbonated Non-Alcoholic Beverages - In-State 75 annual", [], (.fact "(3) Bottled Water and Carbonated Non-Alcoholic Beverages - In-State 75 annual"), .nonoperative, 286494⟩,
  -- (4) Controlled Substance Practitioner Registration 150 annual
  ⟨.statement, "", .yes, .no, "(4) Controlled Substance Practitioner Registration 150 annual", [], (.fact "(4) Controlled Substance Practitioner Registration 150 annual"), .nonoperative, 286495⟩,
  -- (5) Methyl Alcohol 150 annual (6) Food Processor or Cold Storage Warehouse License 300 annual
  ⟨.statement, "", .yes, .no, "(5) Methyl Alcohol 150 annual (6) Food Processor or Cold Storage Warehouse License 300 annual", [], (.fact "(5) Methyl Alcohol 150 annual (6) Food Processor or Cold Storage Warehouse License 300 annual"), .nonoperative, 286496⟩,
  -- (7) Out of State Bakeries 300 annual
  ⟨.statement, "", .yes, .no, "(7) Out of State Bakeries 300 annual", [], (.fact "(7) Out of State Bakeries 300 annual"), .nonoperative, 286497⟩,
  -- (8) Controlled Substance - Manufacturers, Analytical Labs, Distributors 300 annual
  ⟨.statement, "", .yes, .no, "(8) Controlled Substance - Manufacturers, Analytical Labs, Distributors 300 annual", [], (.fact "(8) Controlled Substance - Manufacturers, Analytical Labs, Distributors 300 annual"), .nonoperative, 286498⟩
]
def art16013p1 : Array Rule := #[
  -- (9) Vending Machines (Food) 10 per machine
  ⟨.statement, "", .yes, .no, "(9) Vending Machines (Food) 10 per machine", [], (.fact "(9) Vending Machines (Food) 10 per machine"), .nonoperative, 286499⟩,
  -- (10) Bedding and Upholstered Furniture And Stuffed Toys 300 annual
  ⟨.statement, "", .yes, .no, "(10) Bedding and Upholstered Furniture And Stuffed Toys 300 annual", [], (.fact "(10) Bedding and Upholstered Furniture And Stuffed Toys 300 annual"), .nonoperative, 286500⟩,
  -- (11) Frozen Desserts 300 annual (12) Milk Plan (IMS Rating) 750 biennial
  ⟨.statement, "", .yes, .no, "(11) Frozen Desserts 300 annual (12) Milk Plan (IMS Rating) 750 biennial", [], (.fact "(11) Frozen Desserts 300 annual (12) Milk Plan (IMS Rating) 750 biennial"), .nonoperative, 286501⟩,
  -- (13) Milk Plants (single service manufacturer ratings) 300 biennial
  ⟨.statement, "", .yes, .no, "(13) Milk Plants (single service manufacturer ratings) 300 biennial", [], (.fact "(13) Milk Plants (single service manufacturer ratings) 300 biennial"), .nonoperative, 286502⟩,
  -- (14) Research Animals 150 annual (15) Export Statements 75 as issued
  ⟨.statement, "", .yes, .no, "(14) Research Animals 150 annual (15) Export Statements 75 as issued", [], (.fact "(14) Research Animals 150 annual (15) Export Statements 75 as issued"), .nonoperative, 286503⟩,
  -- (16) Bottled Water and Carbonated Non-Alcoholic Beverages ­ Out-of-State 300 annual
  ⟨.statement, "", .yes, .no, "(16) Bottled Water and Carbonated Non-Alcoholic Beverages ­ Out-of-State 300 annual", [], (.fact "(16) Bottled Water and Carbonated Non-Alcoholic Beverages ­ Out-of-State 300 annual"), .nonoperative, 286504⟩,
  -- (17) License and inspection fee for meat and poultry processors with annual sales
  ⟨.statement, "", .yes, .no, "(17) License and inspection fee for meat and poultry processors with annual sales", [], (.fact "(17) License and inspection fee for meat and poultry processors with annual sales"), .nonoperative, 286505⟩,
  -- (a) (most recent full year) in excess of $10 million $375 annual
  ⟨.statement, "", .yes, .no, "(a) (most recent full year) in excess of $10 million $375 annual", [], (.fact "(a) (most recent full year) in excess of $10 million $375 annual"), .nonoperative, 286506⟩,
  -- (b) License and inspection fee for all other meat and poultry processors 225 annual Drug Control Program
  ⟨.statement, "", .yes, .no, "(b) License and inspection fee for all other meat and poultry processors 225 annual Drug Control Program", [], (.fact "(b) License and inspection fee for all other meat and poultry processors 225 annual Drug Control Program"), .nonoperative, 286507⟩,
  -- (1) Certified Medication Aide - Training and Initial Application $640 per application
  ⟨.statement, "", .yes, .no, "(1) Certified Medication Aide - Training and Initial Application $640 per application", [], (.fact "(1) Certified Medication Aide - Training and Initial Application $640 per application"), .nonoperative, 286508⟩,
  -- (2) Certified Medication Aide - Reciprocity Application 290 per application
  ⟨.statement, "", .yes, .no, "(2) Certified Medication Aide - Reciprocity Application 290 per application", [], (.fact "(2) Certified Medication Aide - Reciprocity Application 290 per application"), .nonoperative, 286509⟩,
  -- (3) Certified Medication Aide - Renewal 180 biennial Office of Local and Regional Health
  ⟨.statement, "", .yes, .no, "(3) Certified Medication Aide - Renewal 180 biennial Office of Local and Regional Health", [], (.fact "(3) Certified Medication Aide - Renewal 180 biennial Office of Local and Regional Health"), .nonoperative, 286510⟩,
  -- (1) Health Officer License - Initial Application $40 per application
  ⟨.statement, "", .yes, .no, "(1) Health Officer License - Initial Application $40 per application", [], (.fact "(1) Health Officer License - Initial Application $40 per application"), .nonoperative, 286511⟩,
  -- (2) Health Officer License - Original / Renewal 78 annual
  ⟨.statement, "", .yes, .no, "(2) Health Officer License - Original / Renewal 78 annual", [], (.fact "(2) Health Officer License - Original / Renewal 78 annual"), .nonoperative, 286512⟩,
  -- (3) Health Officer License - Late Renewal Fee 57 per license renewal
  ⟨.statement, "", .yes, .no, "(3) Health Officer License - Late Renewal Fee 57 per license renewal", [], (.fact "(3) Health Officer License - Late Renewal Fee 57 per license renewal"), .nonoperative, 286513⟩,
  -- (4) Health Officer License - Handling Charge for Returned Checks 23 per check
  ⟨.statement, "", .yes, .no, "(4) Health Officer License - Handling Charge for Returned Checks 23 per check", [], (.fact "(4) Health Officer License - Handling Charge for Returned Checks 23 per check"), .nonoperative, 286514⟩,
  -- (5) Sanitarian License - Application / Original 66 per application
  ⟨.statement, "", .yes, .no, "(5) Sanitarian License - Application / Original 66 per application", [], (.fact "(5) Sanitarian License - Application / Original 66 per application"), .nonoperative, 286515⟩,
  -- (6) Sanitarian License - Reciprocity 130 per application
  ⟨.statement, "", .yes, .no, "(6) Sanitarian License - Reciprocity 130 per application", [], (.fact "(6) Sanitarian License - Reciprocity 130 per application"), .nonoperative, 286516⟩,
  -- (7) Sanitarian License - Renewal 66 annual
  ⟨.statement, "", .yes, .no, "(7) Sanitarian License - Renewal 66 annual", [], (.fact "(7) Sanitarian License - Renewal 66 annual"), .nonoperative, 286517⟩,
  -- (8) Sanitarian License - Late Renewal Fee 57 per license renewal
  ⟨.statement, "", .yes, .no, "(8) Sanitarian License - Late Renewal Fee 57 per license renewal", [], (.fact "(8) Sanitarian License - Late Renewal Fee 57 per license renewal"), .nonoperative, 286518⟩,
  -- (9) Sanitarian License - Handling Charge for Returned Checks 23 per check State Laboratory: Environmental Testing
  ⟨.statement, "", .yes, .no, "(9) Sanitarian License - Handling Charge for Returned Checks 23 per check State Laboratory: Environmental Testing", [], (.fact "(9) Sanitarian License - Handling Charge for Returned Checks 23 per check State Laboratory: Environmental Testing"), .nonoperative, 286519⟩,
  -- (1) Paint Chip Testing $ 30 per item
  ⟨.statement, "", .yes, .no, "(1) Paint Chip Testing $ 30 per item", [], (.fact "(1) Paint Chip Testing $ 30 per item"), .nonoperative, 286520⟩,
  -- (2) Water Analysis (a) one sample 30
  ⟨.statement, "", .yes, .no, "(2) Water Analysis (a) one sample 30", [], (.fact "(2) Water Analysis (a) one sample 30"), .nonoperative, 286521⟩,
  -- (b) 3 samples taken at different times 80
  ⟨.statement, "", .yes, .no, "(b) 3 samples taken at different times 80", [], (.fact "(b) 3 samples taken at different times 80"), .nonoperative, 286522⟩
]
def art16013p2 : Array Rule := #[
  -- (3) Urine Analysis 45 per sample (4) Ceramics Testing 120 per sample
  ⟨.statement, "", .yes, .no, "(3) Urine Analysis 45 per sample (4) Ceramics Testing 120 per sample", [], (.fact "(3) Urine Analysis 45 per sample (4) Ceramics Testing 120 per sample"), .nonoperative, 286523⟩,
  -- (5) Glass Analysis 120 per item State Laboratory Institute
  ⟨.statement, "", .yes, .no, "(5) Glass Analysis 120 per item State Laboratory Institute", [], (.fact "(5) Glass Analysis 120 per item State Laboratory Institute"), .nonoperative, 286524⟩,
  -- (1) Milk Laboratory State Certification $225 annual
  ⟨.statement, "", .yes, .no, "(1) Milk Laboratory State Certification $225 annual", [], (.fact "(1) Milk Laboratory State Certification $225 annual"), .nonoperative, 286525⟩,
  -- (2) Milk Laboratory Inspection per Procedural Specialty 300 per procedural specialty
  ⟨.statement, "", .yes, .no, "(2) Milk Laboratory Inspection per Procedural Specialty 300 per procedural specialty", [], (.fact "(2) Milk Laboratory Inspection per Procedural Specialty 300 per procedural specialty"), .nonoperative, 286526⟩,
  -- (3) Milk Laboratory Interstate License 300 annual Radiation Control Program
  ⟨.statement, "", .yes, .no, "(3) Milk Laboratory Interstate License 300 annual Radiation Control Program", [], (.fact "(3) Milk Laboratory Interstate License 300 annual Radiation Control Program"), .nonoperative, 286527⟩,
  -- (1) Manufacturing and Distribution, all categories $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(1) Manufacturing and Distribution, all categories $6,000 per license/annual", [], (.fact "(1) Manufacturing and Distribution, all categories $6,000 per license/annual"), .nonoperative, 286528⟩,
  -- (2) Processing or Manufacturing & Distribution of radiopharmaceutical, generators, sources/devices, kits $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(2) Processing or Manufacturing & Distribution of radiopharmaceutical, generators, sources/devices, kits $6,000 per license/annual", [], (.fact "(2) Processing or Manufacturing & Distribution of radiopharmaceutical, generators, sources/devices, kits $6,000 per license/annual"), .nonoperative, 286529⟩,
  -- (3) Dry storage, panoramic irradiator $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(3) Dry storage, panoramic irradiator $6,000 per license/annual", [], (.fact "(3) Dry storage, panoramic irradiator $6,000 per license/annual"), .nonoperative, 286530⟩,
  -- (4) Broad Scope Research & Development $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(4) Broad Scope Research & Development $6,000 per license/annual", [], (.fact "(4) Broad Scope Research & Development $6,000 per license/annual"), .nonoperative, 286531⟩,
  -- (5) Industrial Radiography $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(5) Industrial Radiography $6,000 per license/annual", [], (.fact "(5) Industrial Radiography $6,000 per license/annual"), .nonoperative, 286532⟩,
  -- (6) Sealed Source Therapy $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(6) Sealed Source Therapy $6,000 per license/annual", [], (.fact "(6) Sealed Source Therapy $6,000 per license/annual"), .nonoperative, 286533⟩,
  -- (7) Broad Scope Medical, includes shielding $6,000 per license/annual
  ⟨.inclusion, "Broad Scope Medical", .yes, .no, "shielding $6,000 per license/annual", [], (.fact "shielding $6,000 per license/annual"), .review, 286534⟩,
  -- (8) Custom sources or devices, one-time safety evaluation & registration $6,000 per source or device/annual
  ⟨.statement, "", .yes, .no, "(8) Custom sources or devices, one-time safety evaluation & registration $6,000 per source or device/annual", [], (.fact "(8) Custom sources or devices, one-time safety evaluation & registration $6,000 per source or device/annual"), .nonoperative, 286535⟩,
  -- (9) Safety Evaluation of a Device $6,000 per device/annual
  ⟨.statement, "", .yes, .no, "(9) Safety Evaluation of a Device $6,000 per device/annual", [], (.fact "(9) Safety Evaluation of a Device $6,000 per device/annual"), .nonoperative, 286536⟩,
  -- (10) Decontamination Services $6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(10) Decontamination Services $6,000 per license/annual", [], (.fact "(10) Decontamination Services $6,000 per license/annual"), .nonoperative, 286537⟩,
  -- (11) Special Nuclear Material, less than critical quantity $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(11) Special Nuclear Material, less than critical quantity $4,000 per license/annual", [], (.fact "(11) Special Nuclear Material, less than critical quantity $4,000 per license/annual"), .nonoperative, 286538⟩,
  -- (12) Source Material, except when used in shielding $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(12) Source Material, except when used in shielding $4,000 per license/annual", [], (.fact "(12) Source Material, except when used in shielding $4,000 per license/annual"), .nonoperative, 286539⟩,
  -- (13) Distribution only of radiopharmaceutical, sources/devices, generators and kits $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(13) Distribution only of radiopharmaceutical, sources/devices, generators and kits $4,000 per license/annual", [], (.fact "(13) Distribution only of radiopharmaceutical, sources/devices, generators and kits $4,000 per license/annual"), .nonoperative, 286540⟩,
  -- (14) Self-shielded irradiators $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(14) Self-shielded irradiators $4,000 per license/annual", [], (.fact "(14) Self-shielded irradiators $4,000 per license/annual"), .nonoperative, 286541⟩,
  -- (15) Distribution to persons exempt $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(15) Distribution to persons exempt $4,000 per license/annual", [], (.fact "(15) Distribution to persons exempt $4,000 per license/annual"), .nonoperative, 286542⟩,
  -- (16) Distribution of generally-licensed devices $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(16) Distribution of generally-licensed devices $4,000 per license/annual", [], (.fact "(16) Distribution of generally-licensed devices $4,000 per license/annual"), .nonoperative, 286543⟩,
  -- (17) R&D, no commercial distribution $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(17) R&D, no commercial distribution $4,000 per license/annual", [], (.fact "(17) R&D, no commercial distribution $4,000 per license/annual"), .nonoperative, 286544⟩,
  -- (18) Receipt of prepackaged radioactive waste $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(18) Receipt of prepackaged radioactive waste $4,000 per license/annual", [], (.fact "(18) Receipt of prepackaged radioactive waste $4,000 per license/annual"), .nonoperative, 286545⟩,
  -- (19) Well logging (wireline) $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(19) Well logging (wireline) $4,000 per license/annual", [], (.fact "(19) Well logging (wireline) $4,000 per license/annual"), .nonoperative, 286546⟩
]
def art16013p3 : Array Rule := #[
  -- (20) Field flood tracer studies $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(20) Field flood tracer studies $4,000 per license/annual", [], (.fact "(20) Field flood tracer studies $4,000 per license/annual"), .nonoperative, 286547⟩,
  -- (21) Nuclear laundry $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(21) Nuclear laundry $4,000 per license/annual", [], (.fact "(21) Nuclear laundry $4,000 per license/annual"), .nonoperative, 286548⟩,
  -- (22) Nuclear medicine, no teletherapy $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(22) Nuclear medicine, no teletherapy $4,000 per license/annual", [], (.fact "(22) Nuclear medicine, no teletherapy $4,000 per license/annual"), .nonoperative, 286549⟩,
  -- (23) Service provided to other licensees $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(23) Service provided to other licensees $4,000 per license/annual", [], (.fact "(23) Service provided to other licensees $4,000 per license/annual"), .nonoperative, 286550⟩,
  -- (24) Safety Evaluation of a Sealed Source $4,000 per license/annual
  ⟨.statement, "", .yes, .no, "(24) Safety Evaluation of a Sealed Source $4,000 per license/annual", [], (.fact "(24) Safety Evaluation of a Sealed Source $4,000 per license/annual"), .nonoperative, 286551⟩,
  -- (25) Maintenance of Device in Registry $3,000 per device/annual
  ⟨.statement, "", .yes, .no, "(25) Maintenance of Device in Registry $3,000 per device/annual", [], (.fact "(25) Maintenance of Device in Registry $3,000 per device/annual"), .nonoperative, 286552⟩,
  -- (26) Maintenance of Sealed Source in Registry $2,000 per source/annual
  ⟨.statement, "", .yes, .no, "(26) Maintenance of Sealed Source in Registry $2,000 per source/annual", [], (.fact "(26) Maintenance of Sealed Source in Registry $2,000 per source/annual"), .nonoperative, 286553⟩,
  -- (27) Amendment to License $50-$500* per amendment, amountdependson complexity
  ⟨.statement, "", .yes, .no, "(27) Amendment to License $50-$500* per amendment, amountdependson complexity", [], (.fact "(27) Amendment to License $50-$500* per amendment, amountdependson complexity"), .nonoperative, 286554⟩,
  -- (28) Accelerator, comercial radioisotope production $4,000 per accelerator/ annual
  ⟨.statement, "", .yes, .no, "(28) Accelerator, comercial radioisotope production $4,000 per accelerator/ annual", [], (.fact "(28) Accelerator, comercial radioisotope production $4,000 per accelerator/ annual"), .nonoperative, 286555⟩,
  -- (29) Accelerators, all others $3,000 per accelerator/ annual
  ⟨.statement, "", .yes, .no, "(29) Accelerators, all others $3,000 per accelerator/ annual", [], (.fact "(29) Accelerators, all others $3,000 per accelerator/ annual"), .nonoperative, 286556⟩,
  -- (30) Ion implantation device, electro-curtain irradiator $600 per device/annual
  ⟨.statement, "", .yes, .no, "(30) Ion implantation device, electro-curtain irradiator $600 per device/annual", [], (.fact "(30) Ion implantation device, electro-curtain irradiator $600 per device/annual"), .nonoperative, 286557⟩,
  -- (31) Registration to provide Services as an assembler or consultant to licensee or registrant $150 annual
  ⟨.statement, "", .yes, .no, "(31) Registration to provide Services as an assembler or consultant to licensee or registrant $150 annual", [], (.fact "(31) Registration to provide Services as an assembler or consultant to licensee or registrant $150 annual"), .nonoperative, 286558⟩,
  -- (32) Registration of Generally-licensed devices 100 per device/annual
  ⟨.statement, "", .yes, .no, "(32) Registration of Generally-licensed devices 100 per device/annual", [], (.fact "(32) Registration of Generally-licensed devices 100 per device/annual"), .nonoperative, 286559⟩,
  -- (33) Special Nuclear Material in gauges 600 per license/annual
  ⟨.statement, "", .yes, .no, "(33) Special Nuclear Material in gauges 600 per license/annual", [], (.fact "(33) Special Nuclear Material in gauges 600 per license/annual"), .nonoperative, 286560⟩,
  -- (34) Source material in shielding 600 per license/annual
  ⟨.statement, "", .yes, .no, "(34) Source material in shielding 600 per license/annual", [], (.fact "(34) Source material in shielding 600 per license/annual"), .nonoperative, 286561⟩,
  -- (35) Fixed and portable gauges, except XRF lead paint analyzers (one-ten devices) 600 per device/annual
  ⟨.statement, "", .yes, .no, "(35) Fixed and portable gauges, except XRF lead paint analyzers (one-ten devices) 600 per device/annual", [], (.fact "(35) Fixed and portable gauges, except XRF lead paint analyzers (one-ten devices) 600 per device/annual"), .nonoperative, 286562⟩,
  -- (36) Fixed and portable gauges, except XRF lead paint analyzers (>10 devices) 6,000 per license/annual
  ⟨.statement, "", .yes, .no, "(36) Fixed and portable gauges, except XRF lead paint analyzers (>10 devices) 6,000 per license/annual", [], (.fact "(36) Fixed and portable gauges, except XRF lead paint analyzers (>10 devices) 6,000 per license/annual"), .nonoperative, 286563⟩,
  -- (37) XRF lead paint analyzers 60 per device/annual
  ⟨.statement, "", .yes, .no, "(37) XRF lead paint analyzers 60 per device/annual", [], (.fact "(37) XRF lead paint analyzers 60 per device/annual"), .nonoperative, 286564⟩,
  -- (38) Other specific radioactive materials license 600 per license/annual
  ⟨.statement, "", .yes, .no, "(38) Other specific radioactive materials license 600 per license/annual", [], (.fact "(38) Other specific radioactive materials license 600 per license/annual"), .nonoperative, 286565⟩,
  -- (39) Reciprocity 50% of appropriate annual license fee per 180-day period * Varies according to the complexity of the action required.
  ⟨.statement, "", .yes, .no, "(39) Reciprocity 50% of appropriate annual license fee per 180-day period * Varies according to the complexity of the action required.", [], (.fact "(39) Reciprocity 50% of appropriate annual license fee per 180-day period * Varies according to the complexity of the action required."), .nonoperative, 286566⟩,
  -- Registry of Vital Records and Statistics
  ⟨.statement, "", .yes, .no, "Registry of Vital Records and Statistics", [], (.fact "Registry of Vital Records and Statistics"), .nonoperative, 286567⟩,
  -- (1) Vital Record Search and Copy $20 per search and copy
  ⟨.statement, "", .yes, .no, "(1) Vital Record Search and Copy $20 per search and copy", [], (.fact "(1) Vital Record Search and Copy $20 per search and copy"), .nonoperative, 286568⟩,
  -- (2) First Class Mail Request 12 per request plus cost of search and copy
  ⟨.statement, "", .yes, .no, "(2) First Class Mail Request 12 per request plus cost of search and copy", [], (.fact "(2) First Class Mail Request 12 per request plus cost of search and copy"), .nonoperative, 286569⟩,
  -- (3) Expedited Service (7 to 14 days) 22 per request plus cost of search and copy
  ⟨.statement, "", .yes, .no, "(3) Expedited Service (7 to 14 days) 22 per request plus cost of search and copy", [], (.fact "(3) Expedited Service (7 to 14 days) 22 per request plus cost of search and copy"), .nonoperative, 286570⟩
]
def art16013p4 : Array Rule := #[
  -- (4) Next Day Service 30.50 plus cost of search and copy
  ⟨.statement, "", .yes, .no, "(4) Next Day Service 30.50 plus cost of search and copy", [], (.fact "(4) Next Day Service 30.50 plus cost of search and copy"), .nonoperative, 286571⟩,
  -- (5) Vanity Copy 75 per copy (6) Public Access to Records Unit and Equipment 9 per hour after first 20 minutes
  ⟨.statement, "", .yes, .no, "(5) Vanity Copy 75 per copy (6) Public Access to Records Unit and Equipment 9 per hour after first 20 minutes", [], (.fact "(5) Vanity Copy 75 per copy (6) Public Access to Records Unit and Equipment 9 per hour after first 20 minutes"), .nonoperative, 286572⟩,
  -- (7) Amending Existing Vital Record 50 per amendment Mobile Integrated Health
  ⟨.statement, "", .yes, .no, "(7) Amending Existing Vital Record 50 per amendment Mobile Integrated Health", [], (.fact "(7) Amending Existing Vital Record 50 per amendment Mobile Integrated Health"), .nonoperative, 286573⟩,
  -- (1) MIH Program Application Fee $1,000 One-time ED Avoidance Component Application Fee (additional) $2,000 One-time
  ⟨.statement, "", .yes, .no, "(1) MIH Program Application Fee $1,000 One-time ED Avoidance Component Application Fee (additional) $2,000 One-time", [], (.fact "(1) MIH Program Application Fee $1,000 One-time ED Avoidance Component Application Fee (additional) $2,000 One-time"), .nonoperative, 286574⟩,
  -- (2) MIH Program Initial Approval and Renewal Fee $5,000 Biennial ED Avoidance Component Initial Approval and Renewal Fee (additional) $5,000 Biennial OFFICE OF CONSUMER AFFAIRS AND BUSINESS REGULATION 202 Division of Standards
  ⟨.statement, "", .yes, .no, "(2) MIH Program Initial Approval and Renewal Fee $5,000 Biennial ED Avoidance Component Initial Approval and Renewal Fee (additional) $5,000 Biennial OFFICE OF CONSUMER AFFAIRS AND BUSINESS REGULATION 202 Division of Standards", [], (.fact "(2) MIH Program Initial Approval and Renewal Fee $5,000 Biennial ED Avoidance Component Initial Approval and Renewal Fee (additional) $5,000 Biennial OFFICE OF CONSUMER AFFAIRS AND BUSINESS REGULATION 202 Division of Standards"), .nonoperative, 286575⟩,
  -- (1) License Fees (a) Motor Fuel - Lubricating Oil - Retail Dealer $150 annual
  ⟨.statement, "", .yes, .no, "(1) License Fees (a) Motor Fuel - Lubricating Oil - Retail Dealer $150 annual", [], (.fact "(1) License Fees (a) Motor Fuel - Lubricating Oil - Retail Dealer $150 annual"), .nonoperative, 286576⟩,
  -- (b) Auctioneer 100 annual (c) Hawker and Peddler 1.
  ⟨.statement, "", .yes, .no, "(b) Auctioneer 100 annual (c) Hawker and Peddler 1.", [], (.fact "(b) Auctioneer 100 annual (c) Hawker and Peddler 1."), .nonoperative, 286577⟩,
  -- State License 60 annual 2. City and Town License Processing Fee 3 annual 3.
  ⟨.statement, "", .yes, .no, "State License 60 annual 2. City and Town License Processing Fee 3 annual 3.", [], (.fact "State License 60 annual 2. City and Town License Processing Fee 3 annual 3."), .nonoperative, 286578⟩,
  -- License Display 2 annual (d) Hawker and Peddler License Display 2 annual
  ⟨.statement, "", .yes, .no, "License Display 2 annual (d) Hawker and Peddler License Display 2 annual", [], (.fact "License Display 2 annual (d) Hawker and Peddler License Display 2 annual"), .nonoperative, 286579⟩,
  -- (e) Transient Vendors 100 annual (f) Power of Attorney 3 annual
  ⟨.statement, "", .yes, .no, "(e) Transient Vendors 100 annual (f) Power of Attorney 3 annual", [], (.fact "(e) Transient Vendors 100 annual (f) Power of Attorney 3 annual"), .nonoperative, 286580⟩,
  -- (g) Antifreeze Permits 25 annual (2) Clinical Thermometer Testing
  ⟨.statement, "", .yes, .no, "(g) Antifreeze Permits 25 annual (2) Clinical Thermometer Testing", [], (.fact "(g) Antifreeze Permits 25 annual (2) Clinical Thermometer Testing"), .nonoperative, 286581⟩,
  -- (a) 1 - 11 items .50 each (b) 12 or more 2.25 per dozen
  ⟨.statement, "", .yes, .no, "(a) 1 - 11 items .50 each (b) 12 or more 2.25 per dozen", [], (.fact "(a) 1 - 11 items .50 each (b) 12 or more 2.25 per dozen"), .nonoperative, 286582⟩,
  -- (3) Laboratory Fees - All Laboratory Tests 45 per hour
  ⟨.statement, "", .yes, .no, "(3) Laboratory Fees - All Laboratory Tests 45 per hour", [], (.fact "(3) Laboratory Fees - All Laboratory Tests 45 per hour"), .nonoperative, 286583⟩,
  -- (4) Calibration Services 45 per hour
  ⟨.statement, "", .yes, .no, "(4) Calibration Services 45 per hour", [], (.fact "(4) Calibration Services 45 per hour"), .nonoperative, 286584⟩,
  -- (5) License Fee - Motor Vehicle Damage Repair Shops 450 3 years 204 Alcoholic Beverages Control Commission:
  ⟨.statement, "", .yes, .no, "(5) License Fee - Motor Vehicle Damage Repair Shops 450 3 years 204 Alcoholic Beverages Control Commission:", [], (.fact "(5) License Fee - Motor Vehicle Damage Repair Shops 450 3 years 204 Alcoholic Beverages Control Commission:"), .nonoperative, 286585⟩,
  -- (1) Certificate of Compliance (a) 5,000 Cases per Year or Less of Any Alcoholic Beverage $200 annual
  ⟨.statement, "", .yes, .no, "(1) Certificate of Compliance (a) 5,000 Cases per Year or Less of Any Alcoholic Beverage $200 annual", [], (.fact "(1) Certificate of Compliance (a) 5,000 Cases per Year or Less of Any Alcoholic Beverage $200 annual"), .nonoperative, 286586⟩,
  -- (b) More than 5,000 Cases per Year of Any Alcoholic Beverage 500 annual
  ⟨.statement, "", .yes, .no, "(b) More than 5,000 Cases per Year of Any Alcoholic Beverage 500 annual", [], (.fact "(b) More than 5,000 Cases per Year of Any Alcoholic Beverage 500 annual"), .nonoperative, 286587⟩,
  -- (c) Additional Fee for Exceeding Maximum Quantity in (1)(a) 400
  ⟨.statement, "", .yes, .no, "(c) Additional Fee for Exceeding Maximum Quantity in (1)(a) 400", [], (.fact "(c) Additional Fee for Exceeding Maximum Quantity in (1)(a) 400"), .nonoperative, 286588⟩,
  -- (2) Transportation of Alcoholic Beverages
  ⟨.statement, "", .yes, .no, "(2) Transportation of Alcoholic Beverages", [], (.fact "(2) Transportation of Alcoholic Beverages"), .nonoperative, 286589⟩,
  -- (a) Railroad, Vessel and Airline Permit 1,500 annual
  ⟨.statement, "", .yes, .no, "(a) Railroad, Vessel and Airline Permit 1,500 annual", [], (.fact "(a) Railroad, Vessel and Airline Permit 1,500 annual"), .nonoperative, 286590⟩,
  -- (b) General Trucking or Leasing Business Permit 150 annual
  ⟨.statement, "", .yes, .no, "(b) General Trucking or Leasing Business Permit 150 annual", [], (.fact "(b) General Trucking or Leasing Business Permit 150 annual"), .nonoperative, 286591⟩,
  -- (c) Certified Copy of Permit 50 each
  ⟨.statement, "", .yes, .no, "(c) Certified Copy of Permit 50 each", [], (.fact "(c) Certified Copy of Permit 50 each"), .nonoperative, 286592⟩,
  -- (3) Retail Licensees - All Applicants 200 Except Renewals - Filing Fee
  ⟨.statement, "", .yes, .no, "(3) Retail Licensees - All Applicants 200 Except Renewals - Filing Fee", [], (.fact "(3) Retail Licensees - All Applicants 200 Except Renewals - Filing Fee"), .nonoperative, 286593⟩,
  -- (4) Railroads - Certified Permit - Copies 50
  ⟨.statement, "", .yes, .no, "(4) Railroads - Certified Permit - Copies 50", [], (.fact "(4) Railroads - Certified Permit - Copies 50"), .nonoperative, 286594⟩
]
def art16013p5 : Array Rule := #[
  -- (5) Steamships (Vessels) - License to Sell Alcoholic Beverages 500 annual
  ⟨.statement, "", .yes, .no, "(5) Steamships (Vessels) - License to Sell Alcoholic Beverages 500 annual", [], (.fact "(5) Steamships (Vessels) - License to Sell Alcoholic Beverages 500 annual"), .nonoperative, 286595⟩,
  -- (6) Salesman Permit 200 annual (7) Airlines - License to Sell Alcoholic Beverages 500 annual
  ⟨.statement, "", .yes, .no, "(6) Salesman Permit 200 annual (7) Airlines - License to Sell Alcoholic Beverages 500 annual", [], (.fact "(6) Salesman Permit 200 annual (7) Airlines - License to Sell Alcoholic Beverages 500 annual"), .nonoperative, 286596⟩,
  -- (8) Airlines - Certified Permit - Copies 50
  ⟨.statement, "", .yes, .no, "(8) Airlines - Certified Permit - Copies 50", [], (.fact "(8) Airlines - Certified Permit - Copies 50"), .nonoperative, 286597⟩,
  -- (9) Public Warehouse - Store Alcoholic Beverages 500 annual
  ⟨.statement, "", .yes, .no, "(9) Public Warehouse - Store Alcoholic Beverages 500 annual", [], (.fact "(9) Public Warehouse - Store Alcoholic Beverages 500 annual"), .nonoperative, 286598⟩,
  -- (10) Storage - Malt Beverages (Seasonal Permit) 200 annual
  ⟨.statement, "", .yes, .no, "(10) Storage - Malt Beverages (Seasonal Permit) 200 annual", [], (.fact "(10) Storage - Malt Beverages (Seasonal Permit) 200 annual"), .nonoperative, 286599⟩,
  -- (11) Ship Chandlers License 1,000 annual
  ⟨.statement, "", .yes, .no, "(11) Ship Chandlers License 1,000 annual", [], (.fact "(11) Ship Chandlers License 1,000 annual"), .nonoperative, 286600⟩,
  -- (12) Railroad - License to Sell Alcoholic Beverages 500 annual
  ⟨.statement, "", .yes, .no, "(12) Railroad - License to Sell Alcoholic Beverages 500 annual", [], (.fact "(12) Railroad - License to Sell Alcoholic Beverages 500 annual"), .nonoperative, 286601⟩,
  -- (13) Wholesaler and Importer License
  ⟨.statement, "", .yes, .no, "(13) Wholesaler and Importer License", [], (.fact "(13) Wholesaler and Importer License"), .nonoperative, 286602⟩,
  -- (a) All Alcoholic Beverages 10,000 annual
  ⟨.statement, "", .yes, .no, "(a) All Alcoholic Beverages 10,000 annual", [], (.fact "(a) All Alcoholic Beverages 10,000 annual"), .nonoperative, 286603⟩,
  -- (b) Wines and Malt Beverages Only 5,000 annual
  ⟨.statement, "", .yes, .no, "(b) Wines and Malt Beverages Only 5,000 annual", [], (.fact "(b) Wines and Malt Beverages Only 5,000 annual"), .nonoperative, 286604⟩,
  -- (c) Wines for Sacramental Use 3,000 annual
  ⟨.statement, "", .yes, .no, "(c) Wines for Sacramental Use 3,000 annual", [], (.fact "(c) Wines for Sacramental Use 3,000 annual"), .nonoperative, 286605⟩,
  -- (d) Wines for Sacramental Use (Special) 3,000 annual
  ⟨.statement, "", .yes, .no, "(d) Wines for Sacramental Use (Special) 3,000 annual", [], (.fact "(d) Wines for Sacramental Use (Special) 3,000 annual"), .nonoperative, 286606⟩,
  -- (14) Agent, Broker, Solicitor License 5,000 annual
  ⟨.statement, "", .yes, .no, "(14) Agent, Broker, Solicitor License 5,000 annual", [], (.fact "(14) Agent, Broker, Solicitor License 5,000 annual"), .nonoperative, 286607⟩,
  -- (15) Manufacturer of Alcoholic Beverages 9,000 annual
  ⟨.statement, "", .yes, .no, "(15) Manufacturer of Alcoholic Beverages 9,000 annual", [], (.fact "(15) Manufacturer of Alcoholic Beverages 9,000 annual"), .nonoperative, 286608⟩,
  -- (16) Storage Permits for Manufacturers, Wholesalers and Importers
  ⟨.statement, "", .yes, .no, "(16) Storage Permits for Manufacturers, Wholesalers and Importers", [], (.fact "(16) Storage Permits for Manufacturers, Wholesalers and Importers"), .nonoperative, 286609⟩,
  -- (a) Storage Permit 2,000 annual (b) Special Permit for Bonded 1,000 annual
  ⟨.statement, "", .yes, .no, "(a) Storage Permit 2,000 annual (b) Special Permit for Bonded 1,000 annual", [], (.fact "(a) Storage Permit 2,000 annual (b) Special Permit for Bonded 1,000 annual"), .nonoperative, 286610⟩,
  -- (c) Seasonal Permit for Malt Beverage Storage 200 annual 205 State Racing Commission Horse Racing
  ⟨.statement, "", .yes, .no, "(c) Seasonal Permit for Malt Beverage Storage 200 annual 205 State Racing Commission Horse Racing", [], (.fact "(c) Seasonal Permit for Malt Beverage Storage 200 annual 205 State Racing Commission Horse Racing"), .nonoperative, 286611⟩,
  -- (1) Authorized Agent $30 annual (2) Jockey 60 annual
  ⟨.statement, "", .yes, .no, "(1) Authorized Agent $30 annual (2) Jockey 60 annual", [], (.fact "(1) Authorized Agent $30 annual (2) Jockey 60 annual"), .nonoperative, 286612⟩,
  -- (3) Jockey Apprentice 60 annual (4) Jockey Agent 60 annual
  ⟨.statement, "", .yes, .no, "(3) Jockey Apprentice 60 annual (4) Jockey Agent 60 annual", [], (.fact "(3) Jockey Apprentice 60 annual (4) Jockey Agent 60 annual"), .nonoperative, 286613⟩,
  -- (5) Owner 30 annual (6) Trainer 30 annual
  ⟨.statement, "", .yes, .no, "(5) Owner 30 annual (6) Trainer 30 annual", [], (.fact "(5) Owner 30 annual (6) Trainer 30 annual"), .nonoperative, 286614⟩,
  -- (7) Stable Employee 5 annual (8) Veterinarian 60 annual
  ⟨.statement, "", .yes, .no, "(7) Stable Employee 5 annual (8) Veterinarian 60 annual", [], (.fact "(7) Stable Employee 5 annual (8) Veterinarian 60 annual"), .nonoperative, 286615⟩,
  -- (9) Blacksmith 25 annual (10) Racing Officials 25 annual
  ⟨.statement, "", .yes, .no, "(9) Blacksmith 25 annual (10) Racing Officials 25 annual", [], (.fact "(9) Blacksmith 25 annual (10) Racing Officials 25 annual"), .nonoperative, 286616⟩,
  -- (11) Valet 10 annual (12) Vendor 10 annual
  ⟨.statement, "", .yes, .no, "(11) Valet 10 annual (12) Vendor 10 annual", [], (.fact "(11) Valet 10 annual (12) Vendor 10 annual"), .nonoperative, 286617⟩,
  -- (13) Stable Name 60 annual (14) Partnership 50 annual Greyhound Racing
  ⟨.statement, "", .yes, .no, "(13) Stable Name 60 annual (14) Partnership 50 annual Greyhound Racing", [], (.fact "(13) Stable Name 60 annual (14) Partnership 50 annual Greyhound Racing"), .nonoperative, 286618⟩
]
def art16013p6 : Array Rule := #[
  -- (1) Owner $30 annual (2) Trainer 30 annual
  ⟨.statement, "", .yes, .no, "(1) Owner $30 annual (2) Trainer 30 annual", [], (.fact "(1) Owner $30 annual (2) Trainer 30 annual"), .nonoperative, 286619⟩,
  -- (3) Assistant Trainer 25 annual (4) Leadouts 5 annual
  ⟨.statement, "", .yes, .no, "(3) Assistant Trainer 25 annual (4) Leadouts 5 annual", [], (.fact "(3) Assistant Trainer 25 annual (4) Leadouts 5 annual"), .nonoperative, 286620⟩,
  -- (5) Racing Officials 25 annual (6) Kennel Name 60 annual 209 Division of Banks and Loans Agencies
  ⟨.statement, "", .yes, .no, "(5) Racing Officials 25 annual (6) Kennel Name 60 annual 209 Division of Banks and Loans Agencies", [], (.fact "(5) Racing Officials 25 annual (6) Kennel Name 60 annual 209 Division of Banks and Loans Agencies"), .nonoperative, 286621⟩,
  -- (1) Mutual Holding Company Reorganization Application $1,000 per filing
  ⟨.statement, "", .yes, .no, "(1) Mutual Holding Company Reorganization Application $1,000 per filing", [], (.fact "(1) Mutual Holding Company Reorganization Application $1,000 per filing"), .nonoperative, 286622⟩,
  -- (2) Federal Credit Union Excess Insurance Examination 220 per day
  ⟨.statement, "", .yes, .no, "(2) Federal Credit Union Excess Insurance Examination 220 per day", [], (.fact "(2) Federal Credit Union Excess Insurance Examination 220 per day"), .nonoperative, 286623⟩,
  -- (3) Non-depository Examination/Inspection 60 per hour
  ⟨.statement, "", .yes, .no, "(3) Non-depository Examination/Inspection 60 per hour", [], (.fact "(3) Non-depository Examination/Inspection 60 per hour"), .nonoperative, 286624⟩,
  -- (4) Assessment for Overhead Costs (a) On January 31st of each year, the Division of Banks shall assign all trust companies, savings banks, co-operative banks and credit unions to one of three asset assessment categories which shall be based upon the institution's supervisoryrating assigned by its most recent report of examination completed by either the Division of Banks or the appropriate federal bank regulatory agency as of the preceding December 31st .
  ⟨.duty, "Assessment for Overhead Costs (a) On January 31st of each year, the Division of Banks", (.fact "upon the institution's supervisoryrating assigned by its most recent report of examination completed by either the Division of Banks or the appropriate federal bank regulatory agency as of the preceding December 31st"), .no, "assign all trust companies, savings banks, co-operative banks and credit unions to one of three asset assessment categories which shall be based", [], (.fact "assign all trust companies, savings banks, co-operative banks and credit unions to one of three asset assessment categories which shall be based"), .review, 286625⟩,
  -- An institution's assessment is determined by multiplying its assets by a cumulative declining rate scale.
  ⟨.procedure, "An institution's assessment", .yes, .no, "multiplying its assets by a cumulative declining rate scale", [], (.fact "multiplying its assets by a cumulative declining rate scale"), .review, 286626⟩,
  -- Declining rates are assigned according to increasing asset stratifications, whereby an institution's assets are initially multiplied by a base rate, followed by decreasing rates for assets in excess of the established asset stratifications.
  ⟨.statement, "", .yes, .no, "Declining rates are assigned according to increasing asset stratifications, whereby an institution's assets are initially multiplied by a base rate, followed by decreasing rates for assets in excess of the established asset stratifications.", [], (.fact "Declining rates are assigned according to increasing asset stratifications, whereby an institution's assets are initially multiplied by a base rate, followed by decreasing rates for assets in excess of the established asset stratifications."), .nonoperative, 286627⟩,
  -- Category A institutions pay 100% of the calculated asset assessment.
  ⟨.statement, "", .yes, .no, "Category A institutions pay 100% of the calculated asset assessment.", [], (.fact "Category A institutions pay 100% of the calculated asset assessment."), .nonoperative, 286628⟩,
  -- Category B institutions pay 200% of the calculated asset assessment.
  ⟨.statement, "", .yes, .no, "Category B institutions pay 200% of the calculated asset assessment.", [], (.fact "Category B institutions pay 200% of the calculated asset assessment."), .nonoperative, 286629⟩,
  -- Category C institutions pay 300% of the calculated asset assessment.
  ⟨.statement, "", .yes, .no, "Category C institutions pay 300% of the calculated asset assessment.", [], (.fact "Category C institutions pay 300% of the calculated asset assessment."), .nonoperative, 286630⟩,
  -- If the amount of total balance sheet assets (consolidated domestic and foreign subsidiaries) is: The Annual Assessment will be: Over But Not Over This Amount Plus Of Excess Over 0 250,000 $ 100.00 0.000000000 $0 250,000 10,000,000 $ 100.00 0.000300000 250,000 10,000,000 50,000,000 $ 3,025.00 0.000100000 10,000,000 50,000,000 250,000,000 $ 7,025.00 0.000085000 50,000,000 250,000,000 5,000,000,000 $ 24,025.00 0.000062500 250,000,000 5,000,000,000 30,000,000,000 $ 320,900.00 0.000050000 5,000,000,000 30,000,000,000 $ 1,570,900.00 0.000000000 30,000,000,000
  ⟨.procedure, "", (.fact "If the amount of total balance sheet assets (consolidated domestic and foreign subsidiaries) is: The Annual Assessment"), .no, "be: Over But Not Over This Amount Plus Of Excess Over 0 250,000 $ 100.00 0.000000000 $0 250,000 10,000,000 $ 100.00 0.000300000 250,000 10,000,000 50,000,000 $ 3,025.00 0.000100000 10,000,000 50,000,000 250,000,000 $ 7,025.00 0.000085000 50,000,000 250,000,000 5,000,000,000 $ 24,025.00 0.000062500 250,000,000 5,000,000,000 30,000,000,000 $ 320,900.00 0.000050000 5,000,000,000 30,000,000,000 $ 1,570,900.00 0.000000000 30,000,000,000", [], (.fact "be: Over But Not Over This Amount Plus Of Excess Over 0 250,000 $ 100.00 0.000000000 $0 250,000 10,000,000 $ 100.00 0.000300000 250,000 10,000,000 50,000,000 $ 3,025.00 0.000100000 10,000,000 50,000,000 250,000,000 $ 7,025.00 0.000085000 50,000,000 250,000,000 5,000,000,000 $ 24,025.00 0.000062500 250,000,000 5,000,000,000 30,000,000,000 $ 320,900.00 0.000050000 5,000,000,000 30,000,000,000 $ 1,570,900.00 0.000000000 30,000,000,000"), .review, 286631⟩,
  -- (b) Trust Assets .0075 per 1000 (c) If the assessments from 801 CMR 4.02: 209 Division of Banks and Loans Agencies(4)(a) and (b) are insufficient to pay for the operations of the Division of Banks in the amount set out in its annual appropriation, the Division of Banks shall assess the remaining amount as a flat fee upon all depositoryand nondepositoryfinancial institutions under its supervision;
  ⟨.duty, "Trust Assets .0075 per 1000 (c) the Division of Banks", (.both (.fact "If the assessments from 801 CMR 4.02: 209 Division of Banks and Loans Agencies(4)(a) and (b) are insufficient to pay for the operations of the Division of Banks in the amount set out in its annual appropriation") (.fact "upon all depositoryand nondepositoryfinancial institutions under its supervision")), .no, "assess the remaining amount as a flat fee", [], (.fact "assess the remaining amount as a flat fee"), .review, 286632⟩,
  -- provided, however, that this assessment may contain such classifications and differentiations based upon the regulatory condition of each institution or such other factors as the Division of Banks consider necessary.
  ⟨.permission, "", (.both (.fact "provided, however, that this assessment") (.fact "upon the regulatory condition of each institution or such other factors as the Division of Banks consider necessary")), .no, "contain such classifications and differentiations based", [], (.fact "contain such classifications and differentiations based"), .review, 286633⟩,
  -- (5) Debt Collector – Annual License $1,000 per year
  ⟨.statement, "", .yes, .no, "(5) Debt Collector – Annual License $1,000 per year", [], (.fact "(5) Debt Collector – Annual License $1,000 per year"), .nonoperative, 286634⟩,
  -- (6) Motor Vehicle Financing – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(6) Motor Vehicle Financing – Annual License 1,000 per year", [], (.fact "(6) Motor Vehicle Financing – Annual License 1,000 per year"), .nonoperative, 286635⟩,
  -- (7) Retail Installment – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(7) Retail Installment – Annual License 1,000 per year", [], (.fact "(7) Retail Installment – Annual License 1,000 per year"), .nonoperative, 286636⟩,
  -- (8) Small Loan Agencies – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(8) Small Loan Agencies – Annual License 1,000 per year", [], (.fact "(8) Small Loan Agencies – Annual License 1,000 per year"), .nonoperative, 286637⟩,
  -- (9) Insurance Premium Financing – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(9) Insurance Premium Financing – Annual License 1,000 per year", [], (.fact "(9) Insurance Premium Financing – Annual License 1,000 per year"), .nonoperative, 286638⟩,
  -- (10) Check Cashers – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(10) Check Cashers – Annual License 1,000 per year", [], (.fact "(10) Check Cashers – Annual License 1,000 per year"), .nonoperative, 286639⟩,
  -- (11) Third Party Loan Servicer Registration 500 per year
  ⟨.statement, "", .yes, .no, "(11) Third Party Loan Servicer Registration 500 per year", [], (.fact "(11) Third Party Loan Servicer Registration 500 per year"), .nonoperative, 286640⟩,
  -- (12) Non-bank License Application – Investigation Fee 300
  ⟨.statement, "", .yes, .no, "(12) Non-bank License Application – Investigation Fee 300", [], (.fact "(12) Non-bank License Application – Investigation Fee 300"), .nonoperative, 286641⟩,
  -- (13) Non-bank Licensee – Office Relocation Investigation Fee 200 Commercial, Savings, and Cooperative Banks:
  ⟨.statement, "", .yes, .no, "(13) Non-bank Licensee – Office Relocation Investigation Fee 200 Commercial, Savings, and Cooperative Banks:", [], (.fact "(13) Non-bank Licensee – Office Relocation Investigation Fee 200 Commercial, Savings, and Cooperative Banks:"), .nonoperative, 286642⟩
]
def art16013p7 : Array Rule := #[
  -- (14) New Bank Charter Applications $2500 per filing
  ⟨.statement, "", .yes, .no, "(14) New Bank Charter Applications $2500 per filing", [], (.fact "(14) New Bank Charter Applications $2500 per filing"), .nonoperative, 286643⟩,
  -- (15) Merger Applications 2500 per filing
  ⟨.statement, "", .yes, .no, "(15) Merger Applications 2500 per filing", [], (.fact "(15) Merger Applications 2500 per filing"), .nonoperative, 286644⟩,
  -- (16) Bank Holding Company Reorganization Application 1500 per filing
  ⟨.statement, "", .yes, .no, "(16) Bank Holding Company Reorganization Application 1500 per filing", [], (.fact "(16) Bank Holding Company Reorganization Application 1500 per filing"), .nonoperative, 286645⟩,
  -- (17) Conversion to Federal Charter 5000 per filing
  ⟨.statement, "", .yes, .no, "(17) Conversion to Federal Charter 5000 per filing", [], (.fact "(17) Conversion to Federal Charter 5000 per filing"), .nonoperative, 286646⟩,
  -- (18) Stock Conversion Application, Savings, and Cooperative 5000 per filing
  ⟨.statement, "", .yes, .no, "(18) Stock Conversion Application, Savings, and Cooperative 5000 per filing", [], (.fact "(18) Stock Conversion Application, Savings, and Cooperative 5000 per filing"), .nonoperative, 286647⟩,
  -- (19) Branch Relocation Application 500 per filing
  ⟨.statement, "", .yes, .no, "(19) Branch Relocation Application 500 per filing", [], (.fact "(19) Branch Relocation Application 500 per filing"), .nonoperative, 286648⟩,
  -- (20) New Domestic Branch Application 500 per filing
  ⟨.statement, "", .yes, .no, "(20) New Domestic Branch Application 500 per filing", [], (.fact "(20) New Domestic Branch Application 500 per filing"), .nonoperative, 286649⟩,
  -- (21) Main Office Redesignation Application 250 per filing
  ⟨.statement, "", .yes, .no, "(21) Main Office Redesignation Application 250 per filing", [], (.fact "(21) Main Office Redesignation Application 250 per filing"), .nonoperative, 286650⟩,
  -- (22) Trust Powers Application 1000 per filing
  ⟨.statement, "", .yes, .no, "(22) Trust Powers Application 1000 per filing", [], (.fact "(22) Trust Powers Application 1000 per filing"), .nonoperative, 286651⟩,
  -- (23) Conversion to State Charter 1000 per filing
  ⟨.statement, "", .yes, .no, "(23) Conversion to State Charter 1000 per filing", [], (.fact "(23) Conversion to State Charter 1000 per filing"), .nonoperative, 286652⟩,
  -- (24) Application for Time Extension on Previously Approved 250 per filing Actions
  ⟨.statement, "", .yes, .no, "(24) Application for Time Extension on Previously Approved 250 per filing Actions", [], (.fact "(24) Application for Time Extension on Previously Approved 250 per filing Actions"), .nonoperative, 286653⟩,
  -- (25) Foreign Branch Application 1000 per filing
  ⟨.statement, "", .yes, .no, "(25) Foreign Branch Application 1000 per filing", [], (.fact "(25) Foreign Branch Application 1000 per filing"), .nonoperative, 286654⟩,
  -- (26) Stock Thrift Merger Application, Savings and 1500 per filing Cooperation Banks
  ⟨.statement, "", .yes, .no, "(26) Stock Thrift Merger Application, Savings and 1500 per filing Cooperation Banks", [], (.fact "(26) Stock Thrift Merger Application, Savings and 1500 per filing Cooperation Banks"), .nonoperative, 286655⟩,
  -- (27) Main Office Relocation Application 500 per filing
  ⟨.statement, "", .yes, .no, "(27) Main Office Relocation Application 500 per filing", [], (.fact "(27) Main Office Relocation Application 500 per filing"), .nonoperative, 286656⟩,
  -- (28) Depot Relocation or Closing Application 250 per filing Credit Unions:
  ⟨.statement, "", .yes, .no, "(28) Depot Relocation or Closing Application 250 per filing Credit Unions:", [], (.fact "(28) Depot Relocation or Closing Application 250 per filing Credit Unions:"), .nonoperative, 286657⟩,
  -- (29) New Charter Application $500 per filing
  ⟨.statement, "", .yes, .no, "(29) New Charter Application $500 per filing", [], (.fact "(29) New Charter Application $500 per filing"), .nonoperative, 286658⟩,
  -- (30) Merger Application 250 per filing
  ⟨.statement, "", .yes, .no, "(30) Merger Application 250 per filing", [], (.fact "(30) Merger Application 250 per filing"), .nonoperative, 286659⟩,
  -- (31) Conversion to State Charter 250 per filing
  ⟨.statement, "", .yes, .no, "(31) Conversion to State Charter 250 per filing", [], (.fact "(31) Conversion to State Charter 250 per filing"), .nonoperative, 286660⟩,
  -- (32) Branch Relocation or Closing Application 250 per filing
  ⟨.statement, "", .yes, .no, "(32) Branch Relocation or Closing Application 250 per filing", [], (.fact "(32) Branch Relocation or Closing Application 250 per filing"), .nonoperative, 286661⟩,
  -- (33) New Branch or Depot Application 500 per filing
  ⟨.statement, "", .yes, .no, "(33) New Branch or Depot Application 500 per filing", [], (.fact "(33) New Branch or Depot Application 500 per filing"), .nonoperative, 286662⟩,
  -- (34) Branch Closing Application $250 per filing
  ⟨.statement, "", .yes, .no, "(34) Branch Closing Application $250 per filing", [], (.fact "(34) Branch Closing Application $250 per filing"), .nonoperative, 286663⟩,
  -- (35) Membership By-Law Change Application 500 per filing
  ⟨.statement, "", .yes, .no, "(35) Membership By-Law Change Application 500 per filing", [], (.fact "(35) Membership By-Law Change Application 500 per filing"), .nonoperative, 286664⟩,
  -- (36) Application for Time Extension on Previously Approved 100 per filing Actions
  ⟨.statement, "", .yes, .no, "(36) Application for Time Extension on Previously Approved 100 per filing Actions", [], (.fact "(36) Application for Time Extension on Previously Approved 100 per filing Actions"), .nonoperative, 286665⟩,
  -- (37) Main Office Relocation Application 250 per filing
  ⟨.statement, "", .yes, .no, "(37) Main Office Relocation Application 250 per filing", [], (.fact "(37) Main Office Relocation Application 250 per filing"), .nonoperative, 286666⟩
]
def art16013p8 : Array Rule := #[
  -- (38) Main Office Redesignation Application 100 per filing
  ⟨.statement, "", .yes, .no, "(38) Main Office Redesignation Application 100 per filing", [], (.fact "(38) Main Office Redesignation Application 100 per filing"), .nonoperative, 286667⟩,
  -- (39) Money Transmitters – Annual License 1,000 per year
  ⟨.statement, "", .yes, .no, "(39) Money Transmitters – Annual License 1,000 per year", [], (.fact "(39) Money Transmitters – Annual License 1,000 per year"), .nonoperative, 286668⟩,
  -- (40) Mortgage Broker License 500 per year
  ⟨.statement, "", .yes, .no, "(40) Mortgage Broker License 500 per year", [], (.fact "(40) Mortgage Broker License 500 per year"), .nonoperative, 286669⟩,
  -- (41) Mortgage Lender License 1,000 per year
  ⟨.statement, "", .yes, .no, "(41) Mortgage Lender License 1,000 per year", [], (.fact "(41) Mortgage Lender License 1,000 per year"), .nonoperative, 286670⟩,
  -- (42) Mortgage Loan Originator License 500 per year
  ⟨.statement, "", .yes, .no, "(42) Mortgage Loan Originator License 500 per year", [], (.fact "(42) Mortgage Loan Originator License 500 per year"), .nonoperative, 286671⟩,
  -- (43) Mortgage Loan Originator Investigation Fee 115 per investigation
  ⟨.statement, "", .yes, .no, "(43) Mortgage Loan Originator Investigation Fee 115 per investigation", [], (.fact "(43) Mortgage Loan Originator Investigation Fee 115 per investigation"), .nonoperative, 286672⟩,
  -- (44) Course Provider Application 250
  ⟨.statement, "", .yes, .no, "(44) Course Provider Application 250", [], (.fact "(44) Course Provider Application 250"), .nonoperative, 286673⟩,
  -- (45) Mortgage Loan Originator Education Course Application 250
  ⟨.statement, "", .yes, .no, "(45) Mortgage Loan Originator Education Course Application 250", [], (.fact "(45) Mortgage Loan Originator Education Course Application 250"), .nonoperative, 286674⟩,
  -- (46) Continuing Education Course Application (Per Course) 125
  ⟨.statement, "", .yes, .no, "(46) Continuing Education Course Application (Per Course) 125", [], (.fact "(46) Continuing Education Course Application (Per Course) 125"), .nonoperative, 286675⟩,
  -- (47) Student Loan Servicer - Annual License Fee 1,000 per year
  ⟨.statement, "", .yes, .no, "(47) Student Loan Servicer - Annual License Fee 1,000 per year", [], (.fact "(47) Student Loan Servicer - Annual License Fee 1,000 per year"), .nonoperative, 286676⟩,
  -- (48) Student Loan Servicer Application - Investigation Fee 300 per investigation
  ⟨.statement, "", .yes, .no, "(48) Student Loan Servicer Application - Investigation Fee 300 per investigation", [], (.fact "(48) Student Loan Servicer Application - Investigation Fee 300 per investigation"), .nonoperative, 286677⟩,
  -- (49) Automatic Federal Student Loan Servicer - License Fee 1,000
  ⟨.statement, "", .yes, .no, "(49) Automatic Federal Student Loan Servicer - License Fee 1,000", [], (.fact "(49) Automatic Federal Student Loan Servicer - License Fee 1,000"), .nonoperative, 286678⟩,
  -- (50) Automatic Federal Student Loan Servicer Application ­ Investigation Fee 300 211 Division of Insurance
  ⟨.statement, "", .yes, .no, "(50) Automatic Federal Student Loan Servicer Application ­ Investigation Fee 300 211 Division of Insurance", [], (.fact "(50) Automatic Federal Student Loan Servicer Application ­ Investigation Fee 300 211 Division of Insurance"), .nonoperative, 286679⟩,
  -- (1) Agent License, Individual - life, accident and health $50 annual
  ⟨.statement, "", .yes, .no, "(1) Agent License, Individual - life, accident and health $50 annual", [], (.fact "(1) Agent License, Individual - life, accident and health $50 annual"), .nonoperative, 286680⟩,
  -- (2) Agent License - Fraternal Organization 6 annual
  ⟨.statement, "", .yes, .no, "(2) Agent License - Fraternal Organization 6 annual", [], (.fact "(2) Agent License - Fraternal Organization 6 annual"), .nonoperative, 286681⟩,
  -- (3) Agency License, Organization - life, accident and health 50 annual
  ⟨.statement, "", .yes, .no, "(3) Agency License, Organization - life, accident and health 50 annual", [], (.fact "(3) Agency License, Organization - life, accident and health 50 annual"), .nonoperative, 286682⟩,
  -- (4) Fire Loss Adjustor - Individual License Fee 200 3 years
  ⟨.statement, "", .yes, .no, "(4) Fire Loss Adjustor - Individual License Fee 200 3 years", [], (.fact "(4) Fire Loss Adjustor - Individual License Fee 200 3 years"), .nonoperative, 286683⟩,
  -- (5) Adviser - Individual License 200 3 years
  ⟨.statement, "", .yes, .no, "(5) Adviser - Individual License 200 3 years", [], (.fact "(5) Adviser - Individual License 200 3 years"), .nonoperative, 286684⟩,
  -- (6) Producer License/Renewal - Individual 225 3 years
  ⟨.statement, "", .yes, .no, "(6) Producer License/Renewal - Individual 225 3 years", [], (.fact "(6) Producer License/Renewal - Individual 225 3 years"), .nonoperative, 286685⟩,
  -- (6)(a) Business Entity Producer License/Renewal 75 per member per yr.
  ⟨.statement, "", .yes, .no, "(6)(a) Business Entity Producer License/Renewal 75 per member per yr.", [], (.fact "(6)(a) Business Entity Producer License/Renewal 75 per member per yr."), .nonoperative, 286686⟩,
  -- (7) Special Brokers - License and Renewals 150 annual
  ⟨.statement, "", .yes, .no, "(7) Special Brokers - License and Renewals 150 annual", [], (.fact "(7) Special Brokers - License and Renewals 150 annual"), .nonoperative, 286687⟩,
  -- (8) Special Brokers - Annual Fee (Percent of Gross Premiums, 4 annual Less Return Premiums)
  ⟨.statement, "", .yes, .no, "(8) Special Brokers - Annual Fee (Percent of Gross Premiums, 4 annual Less Return Premiums)", [], (.fact "(8) Special Brokers - Annual Fee (Percent of Gross Premiums, 4 annual Less Return Premiums)"), .nonoperative, 286688⟩,
  -- (9) Certified Copy of Record of File 20 per certification
  ⟨.statement, "", .yes, .no, "(9) Certified Copy of Record of File 20 per certification", [], (.fact "(9) Certified Copy of Record of File 20 per certification"), .nonoperative, 286689⟩,
  -- (10) Motor Vehicle Damage Appraisers
  ⟨.statement, "", .yes, .no, "(10) Motor Vehicle Damage Appraisers", [], (.fact "(10) Motor Vehicle Damage Appraisers"), .nonoperative, 286690⟩
]
def art16013p9 : Array Rule := #[
  -- (a) Certified Copy of Record on File 20 per certification
  ⟨.statement, "", .yes, .no, "(a) Certified Copy of Record on File 20 per certification", [], (.fact "(a) Certified Copy of Record on File 20 per certification"), .nonoperative, 286691⟩,
  -- (b) Examination Fee 50 per exam (c) Re-Examination Fee 50 per exam
  ⟨.statement, "", .yes, .no, "(b) Examination Fee 50 per exam (c) Re-Examination Fee 50 per exam", [], (.fact "(b) Examination Fee 50 per exam (c) Re-Examination Fee 50 per exam"), .nonoperative, 286692⟩,
  -- (11) Motor Clubs License 200 per year
  ⟨.statement, "", .yes, .no, "(11) Motor Clubs License 200 per year", [], (.fact "(11) Motor Clubs License 200 per year"), .nonoperative, 286693⟩,
  -- (12) Motor Clubs Agent 25 annual (13) Rating Organizations 30 3 years
  ⟨.statement, "", .yes, .no, "(12) Motor Clubs Agent 25 annual (13) Rating Organizations 30 3 years", [], (.fact "(12) Motor Clubs Agent 25 annual (13) Rating Organizations 30 3 years"), .nonoperative, 286694⟩,
  -- (14) Fraternal Benefit Society 25 annual
  ⟨.statement, "", .yes, .no, "(14) Fraternal Benefit Society 25 annual", [], (.fact "(14) Fraternal Benefit Society 25 annual"), .nonoperative, 286695⟩,
  -- (15) Agents Registration Fee 40 per year
  ⟨.statement, "", .yes, .no, "(15) Agents Registration Fee 40 per year", [], (.fact "(15) Agents Registration Fee 40 per year"), .nonoperative, 286696⟩,
  -- (16) Charter (a) Admission 125 per admission
  ⟨.statement, "", .yes, .no, "(16) Charter (a) Admission 125 per admission", [], (.fact "(16) Charter (a) Admission 125 per admission"), .nonoperative, 286697⟩,
  -- (b) Amendment 65 per amendment (17) Examination of Company Prior To Licensing 1000 per exam
  ⟨.statement, "", .yes, .no, "(b) Amendment 65 per amendment (17) Examination of Company Prior To Licensing 1000 per exam", [], (.fact "(b) Amendment 65 per amendment (17) Examination of Company Prior To Licensing 1000 per exam"), .nonoperative, 286698⟩,
  -- (18) Company License (a) Foreign 250 annual
  ⟨.statement, "", .yes, .no, "(18) Company License (a) Foreign 250 annual", [], (.fact "(18) Company License (a) Foreign 250 annual"), .nonoperative, 286699⟩,
  -- (b) Special License Stock and Mutual Companies 29 annual
  ⟨.statement, "", .yes, .no, "(b) Special License Stock and Mutual Companies 29 annual", [], (.fact "(b) Special License Stock and Mutual Companies 29 annual"), .nonoperative, 286700⟩,
  -- (19) Examination Fees (a) Advisor - Accident and Health 75 per exam
  ⟨.statement, "", .yes, .no, "(19) Examination Fees (a) Advisor - Accident and Health 75 per exam", [], (.fact "(19) Examination Fees (a) Advisor - Accident and Health 75 per exam"), .nonoperative, 286701⟩,
  -- (b) Fire Loss Adjuster 75 per exam
  ⟨.statement, "", .yes, .no, "(b) Fire Loss Adjuster 75 per exam", [], (.fact "(b) Fire Loss Adjuster 75 per exam"), .nonoperative, 286702⟩,
  -- (c) Advisor - Life 75 per exam (d) Advisor - Property and Casualty 75 per exam
  ⟨.statement, "", .yes, .no, "(c) Advisor - Life 75 per exam (d) Advisor - Property and Casualty 75 per exam", [], (.fact "(c) Advisor - Life 75 per exam (d) Advisor - Property and Casualty 75 per exam"), .nonoperative, 286703⟩,
  -- (20) Annual Valuation Fee for Domestic Life Insurance Companies
  ⟨.statement, "", .yes, .no, "(20) Annual Valuation Fee for Domestic Life Insurance Companies", [], (.fact "(20) Annual Valuation Fee for Domestic Life Insurance Companies"), .nonoperative, 286704⟩,
  -- (a) For the Valuation of Life policies per $100,000 of Insurance 2.5 cents
  ⟨.statement, "", .yes, .no, "(a) For the Valuation of Life policies per $100,000 of Insurance 2.5 cents", [], (.fact "(a) For the Valuation of Life policies per $100,000 of Insurance 2.5 cents"), .nonoperative, 286705⟩,
  -- (b) For the valuation of annuity contracts, per group annuity 2.5 cents (including all annuity benefits evidenced by certificates issued thereunder) and per annuity contract other than a group annuity contract
  ⟨.statement, "", .yes, .no, "(b) For the valuation of annuity contracts, per group annuity 2.5 cents (including all annuity benefits evidenced by certificates issued thereunder) and per annuity contract other than a group annuity contract", [], (.fact "(b) For the valuation of annuity contracts, per group annuity 2.5 cents (including all annuity benefits evidenced by certificates issued thereunder) and per annuity contract other than a group annuity contract"), .nonoperative, 286706⟩,
  -- (21) Service of Process 6 per process
  ⟨.statement, "", .yes, .no, "(21) Service of Process 6 per process", [], (.fact "(21) Service of Process 6 per process"), .nonoperative, 286707⟩,
  -- (22) Annual Statement (a) Fraternal 6 annual
  ⟨.statement, "", .yes, .no, "(22) Annual Statement (a) Fraternal 6 annual", [], (.fact "(22) Annual Statement (a) Fraternal 6 annual"), .nonoperative, 286708⟩,
  -- (b) Foreign Company 150 annual (c) Approved B Reinsurer 150 annual
  ⟨.statement, "", .yes, .no, "(b) Foreign Company 150 annual (c) Approved B Reinsurer 150 annual", [], (.fact "(b) Foreign Company 150 annual (c) Approved B Reinsurer 150 annual"), .nonoperative, 286709⟩,
  -- (d) Approved Surplus Line 150 annual
  ⟨.statement, "", .yes, .no, "(d) Approved Surplus Line 150 annual", [], (.fact "(d) Approved Surplus Line 150 annual"), .nonoperative, 286710⟩,
  -- (23) Form Filing (a) Life, Accident and Health 75 per form
  ⟨.statement, "", .yes, .no, "(23) Form Filing (a) Life, Accident and Health 75 per form", [], (.fact "(23) Form Filing (a) Life, Accident and Health 75 per form"), .nonoperative, 286711⟩,
  -- (b) Fire and Casualty 75 per form (c) Certificate of Endorsement, Application, or Rider 75 per form
  ⟨.statement, "", .yes, .no, "(b) Fire and Casualty 75 per form (c) Certificate of Endorsement, Application, or Rider 75 per form", [], (.fact "(b) Fire and Casualty 75 per form (c) Certificate of Endorsement, Application, or Rider 75 per form"), .nonoperative, 286712⟩,
  -- (24) Examination of Domestic Insurance Companies
  ⟨.statement, "", .yes, .no, "(24) Examination of Domestic Insurance Companies", [], (.fact "(24) Examination of Domestic Insurance Companies"), .nonoperative, 286713⟩,
  -- (a) Direct Costs for Examiners 300 per day
  ⟨.statement, "", .yes, .no, "(a) Direct Costs for Examiners 300 per day", [], (.fact "(a) Direct Costs for Examiners 300 per day"), .nonoperative, 286714⟩
]
def art16013p10 : Array Rule := #[
  -- (b) Travel Expenses Per Mile Traveled Between the .22 per mile Examined Company's Office and the Closer of the Examiner's Principal Residence or Home Office
  ⟨.statement, "", .yes, .no, "(b) Travel Expenses Per Mile Traveled Between the .22 per mile Examined Company's Office and the Closer of the Examiner's Principal Residence or Home Office", [], (.fact "(b) Travel Expenses Per Mile Traveled Between the .22 per mile Examined Company's Office and the Closer of the Examiner's Principal Residence or Home Office"), .nonoperative, 286715⟩,
  -- (c) Related Travel Lodging Expenses at Actual Costs Incurred
  ⟨.statement, "", .yes, .no, "(c) Related Travel Lodging Expenses at Actual Costs Incurred", [], (.fact "(c) Related Travel Lodging Expenses at Actual Costs Incurred"), .nonoperative, 286716⟩,
  -- (25) Board of Appeals (a) Appeal of Registrar Decision Filing Fee 50 per appeal
  ⟨.statement, "", .yes, .no, "(25) Board of Appeals (a) Appeal of Registrar Decision Filing Fee 50 per appeal", [], (.fact "(25) Board of Appeals (a) Appeal of Registrar Decision Filing Fee 50 per appeal"), .nonoperative, 286717⟩,
  -- (b) SDIP Appeal Filing Fee 50 per filing
  ⟨.statement, "", .yes, .no, "(b) SDIP Appeal Filing Fee 50 per filing", [], (.fact "(b) SDIP Appeal Filing Fee 50 per filing"), .nonoperative, 286718⟩,
  -- (26) HMO Application Fee 100 per application
  ⟨.statement, "", .yes, .no, "(26) HMO Application Fee 100 per application", [], (.fact "(26) HMO Application Fee 100 per application"), .nonoperative, 286719⟩,
  -- (27) Preferred Provider Arrangement - Filing Fee 100 per filing
  ⟨.statement, "", .yes, .no, "(27) Preferred Provider Arrangement - Filing Fee 100 per filing", [], (.fact "(27) Preferred Provider Arrangement - Filing Fee 100 per filing"), .nonoperative, 286720⟩,
  -- (28) Rate Filing per Company or Bureau Rating 150 per filing
  ⟨.statement, "", .yes, .no, "(28) Rate Filing per Company or Bureau Rating 150 per filing", [], (.fact "(28) Rate Filing per Company or Bureau Rating 150 per filing"), .nonoperative, 286721⟩,
  -- (29) Duplicate/Replacement License 25 per license 220 Department of Telecommunications and Energy
  ⟨.statement, "", .yes, .no, "(29) Duplicate/Replacement License 25 per license 220 Department of Telecommunications and Energy", [], (.fact "(29) Duplicate/Replacement License 25 per license 220 Department of Telecommunications and Energy"), .nonoperative, 286722⟩,
  -- (1) Transportation Division-Intrastate Vehicle Identification Device 40annual
  ⟨.statement, "", .yes, .no, "(1) Transportation Division-Intrastate Vehicle Identification Device 40annual", [], (.fact "(1) Transportation Division-Intrastate Vehicle Identification Device 40annual"), .nonoperative, 286723⟩,
  -- (2) Application (a) Common Carrier Certificate.
  ⟨.statement, "", .yes, .no, "(2) Application (a) Common Carrier Certificate.", [], (.fact "(2) Application (a) Common Carrier Certificate."), .nonoperative, 286724⟩,
  -- The Certificate can be issued only after a hearing establishes public need.
  ⟨.purpose, "The Certificate can be issued only after a hearing", .yes, .no, "public need", [], (.fact "public need"), .review, 286725⟩,
  -- 100 one time only (b) Assignment and Transfer.
  ⟨.statement, "", .yes, .no, "100 one time only (b) Assignment and Transfer.", [], (.fact "100 one time only (b) Assignment and Transfer."), .nonoperative, 286726⟩,
  -- Certificates or Permits - transfers can be approved only after public hearing.
  ⟨.statement, "", .yes, .no, "Certificates or Permits - transfers can be approved only after public hearing.", [], (.fact "Certificates or Permits - transfers can be approved only after public hearing."), .nonoperative, 286727⟩,
  -- 100 per transfer request (d) Acquire Stock of Motor Carrier.
  ⟨.statement, "", .yes, .no, "100 per transfer request (d) Acquire Stock of Motor Carrier.", [], (.fact "100 per transfer request (d) Acquire Stock of Motor Carrier."), .nonoperative, 286728⟩,
  -- Approval granted only after public hearing.
  ⟨.statement, "", .yes, .no, "Approval granted only after public hearing.", [], (.fact "Approval granted only after public hearing."), .nonoperative, 286729⟩,
  -- 100 per transfer request (3) Postage and handling fees for issuance of each interstate vehicle device (stamps) to trucks operating on Massachusetts ways which are based in states which grant reciprocity to Massachusetts.
  ⟨.procedure, "100 per transfer request (3) Postage and handling fees for issuance of each interstate vehicle device (stamps) to trucks operating on Massachusetts ways", (.fact "which"), .no, "states which grant reciprocity to Massachusetts", [], (.fact "states which grant reciprocity to Massachusetts"), .review, 286730⟩,
  -- (Federal Public Law 89-170) (4) Transportation Division - Application for Hazardous Waste Carrier 100 (one time)
  ⟨.statement, "", .yes, .no, "(Federal Public Law 89-170) (4) Transportation Division - Application for Hazardous Waste Carrier 100 (one time)", [], (.fact "(Federal Public Law 89-170) (4) Transportation Division - Application for Hazardous Waste Carrier 100 (one time)"), .nonoperative, 286731⟩,
  -- (5) Bus permits: (a) Bus permits (original) 1.
  ⟨.statement, "", .yes, .no, "(5) Bus permits: (a) Bus permits (original) 1.", [], (.fact "(5) Bus permits: (a) Bus permits (original) 1."), .nonoperative, 286732⟩,
  -- Inspection 20 annual 2. Permit 40 annual
  ⟨.statement, "", .yes, .no, "Inspection 20 annual 2. Permit 40 annual", [], (.fact "Inspection 20 annual 2. Permit 40 annual"), .nonoperative, 286733⟩,
  -- (b) Renewal bus permit 40 annual (6) Driver's License:
  ⟨.statement, "", .yes, .no, "(b) Renewal bus permit 40 annual (6) Driver's License:", [], (.fact "(b) Renewal bus permit 40 annual (6) Driver's License:"), .nonoperative, 286734⟩,
  -- (a) New applicant 1. Examination 20 per filing 2.
  ⟨.statement, "", .yes, .no, "(a) New applicant 1. Examination 20 per filing 2.", [], (.fact "(a) New applicant 1. Examination 20 per filing 2."), .nonoperative, 286735⟩,
  -- License 40 annual (b) Renewal license 40 annual
  ⟨.statement, "", .yes, .no, "License 40 annual (b) Renewal license 40 annual", [], (.fact "License 40 annual (b) Renewal license 40 annual"), .nonoperative, 286736⟩,
  -- (c) Replacement of lost license 20 per replacement
  ⟨.statement, "", .yes, .no, "(c) Replacement of lost license 20 per replacement", [], (.fact "(c) Replacement of lost license 20 per replacement"), .nonoperative, 286737⟩,
  -- (d) Over 70 - six months license 20 ½ year
  ⟨.statement, "", .yes, .no, "(d) Over 70 - six months license 20 ½ year", [], (.fact "(d) Over 70 - six months license 20 ½ year"), .nonoperative, 286738⟩
]
def art16013p11 : Array Rule := #[
  -- (7) School service and special service permits:
  ⟨.statement, "", .yes, .no, "(7) School service and special service permits:", [], (.fact "(7) School service and special service permits:"), .nonoperative, 286739⟩,
  -- (a) School service (filing) 40 per filing
  ⟨.statement, "", .yes, .no, "(a) School service (filing) 40 per filing", [], (.fact "(a) School service (filing) 40 per filing"), .nonoperative, 286740⟩,
  -- (b) Special service (filing) 40 per filing
  ⟨.statement, "", .yes, .no, "(b) Special service (filing) 40 per filing", [], (.fact "(b) Special service (filing) 40 per filing"), .nonoperative, 286741⟩,
  -- (8) Filing fees for public hearings, etc.
  ⟨.statement, "", .yes, .no, "(8) Filing fees for public hearings, etc.", [], (.fact "(8) Filing fees for public hearings, etc."), .nonoperative, 286742⟩,
  -- All public hearing required and filings under M.G.L. c. 159, 159A and 160 100 per filing
  ⟨.statement, "", .yes, .no, "All public hearing required and filings under M.G.L. c. 159, 159A and 160 100 per filing", [], (.fact "All public hearing required and filings under M.G.L. c. 159, 159A and 160 100 per filing"), .nonoperative, 286743⟩,
  -- (9) Petitions - For Any Other Approval and Authority (Except 100 per petition Financing) Including Filing Fees
  ⟨.statement, "", .yes, .no, "(9) Petitions - For Any Other Approval and Authority (Except 100 per petition Financing) Including Filing Fees", [], (.fact "(9) Petitions - For Any Other Approval and Authority (Except 100 per petition Financing) Including Filing Fees"), .nonoperative, 286744⟩,
  -- (10) Transportation Division - Appeal to Commission 100 per filing
  ⟨.statement, "", .yes, .no, "(10) Transportation Division - Appeal to Commission 100 per filing", [], (.fact "(10) Transportation Division - Appeal to Commission 100 per filing"), .nonoperative, 286745⟩,
  -- (11) For filing each application by any public utility for the approval of the issuance of stocks, bonds, notes or other evidence of indebtedness according o the amount hereof:
  ⟨.statement, "", .yes, .no, "(11) For filing each application by any public utility for the approval of the issuance of stocks, bonds, notes or other evidence of indebtedness according o the amount hereof:", [], (.fact "(11) For filing each application by any public utility for the approval of the issuance of stocks, bonds, notes or other evidence of indebtedness according o the amount hereof:"), .nonoperative, 286746⟩,
  -- (a) 0 - 150,000 200 (b) 150,001 - 300,000 300
  ⟨.statement, "", .yes, .no, "(a) 0 - 150,000 200 (b) 150,001 - 300,000 300", [], (.fact "(a) 0 - 150,000 200 (b) 150,001 - 300,000 300"), .nonoperative, 286747⟩,
  -- (c) 300,001 - 400,000 400 (d) 400,001 - 500,000 500
  ⟨.statement, "", .yes, .no, "(c) 300,001 - 400,000 400 (d) 400,001 - 500,000 500", [], (.fact "(c) 300,001 - 400,000 400 (d) 400,001 - 500,000 500"), .nonoperative, 286748⟩,
  -- (e) 500,001 - 1,000,000 750 (f) For each additional $100,000 or fraction thereof 15
  ⟨.statement, "", .yes, .no, "(e) 500,001 - 1,000,000 750 (f) For each additional $100,000 or fraction thereof 15", [], (.fact "(e) 500,001 - 1,000,000 750 (f) For each additional $100,000 or fraction thereof 15"), .nonoperative, 286749⟩,
  -- (12) Tariff Filings: (a) Gas, water, and electric - each rate schedule 100 per rate schedule
  ⟨.statement, "", .yes, .no, "(12) Tariff Filings: (a) Gas, water, and electric - each rate schedule 100 per rate schedule", [], (.fact "(12) Tariff Filings: (a) Gas, water, and electric - each rate schedule 100 per rate schedule"), .nonoperative, 286750⟩,
  -- (b) Motor trucks filing - each rate filing 100 per filing
  ⟨.statement, "", .yes, .no, "(b) Motor trucks filing - each rate filing 100 per filing", [], (.fact "(b) Motor trucks filing - each rate filing 100 per filing"), .nonoperative, 286751⟩,
  -- (c) Buses and Rails - each rate filing 100 per filing
  ⟨.statement, "", .yes, .no, "(c) Buses and Rails - each rate filing 100 per filing", [], (.fact "(c) Buses and Rails - each rate filing 100 per filing"), .nonoperative, 286752⟩,
  -- (d) Telephone rate schedule 100 per filing
  ⟨.statement, "", .yes, .no, "(d) Telephone rate schedule 100 per filing", [], (.fact "(d) Telephone rate schedule 100 per filing"), .nonoperative, 286753⟩,
  -- (e) Special Permission 100 per request
  ⟨.statement, "", .yes, .no, "(e) Special Permission 100 per request", [], (.fact "(e) Special Permission 100 per request"), .nonoperative, 286754⟩,
  -- (13) DPU Acting As A Municipal Licensing Authority 100 per petition
  ⟨.statement, "", .yes, .no, "(13) DPU Acting As A Municipal Licensing Authority 100 per petition", [], (.fact "(13) DPU Acting As A Municipal Licensing Authority 100 per petition"), .nonoperative, 286755⟩,
  -- (14) Eminent Domain Takings - Fee 100 per petition
  ⟨.statement, "", .yes, .no, "(14) Eminent Domain Takings - Fee 100 per petition", [], (.fact "(14) Eminent Domain Takings - Fee 100 per petition"), .nonoperative, 286756⟩,
  -- (15) Right To Survey Prior To Eminent Domain 100 per petition
  ⟨.statement, "", .yes, .no, "(15) Right To Survey Prior To Eminent Domain 100 per petition", [], (.fact "(15) Right To Survey Prior To Eminent Domain 100 per petition"), .nonoperative, 286757⟩,
  -- (16) Extension Of Gas Or Electricity Franchise 100 per extension
  ⟨.statement, "", .yes, .no, "(16) Extension Of Gas Or Electricity Franchise 100 per extension", [], (.fact "(16) Extension Of Gas Or Electricity Franchise 100 per extension"), .nonoperative, 286758⟩,
  -- (17) MDC Gas Or Electricity Location 100 per filing
  ⟨.statement, "", .yes, .no, "(17) MDC Gas Or Electricity Location 100 per filing", [], (.fact "(17) MDC Gas Or Electricity Location 100 per filing"), .nonoperative, 286759⟩,
  -- (18) Street Variance By DPU Order 100 per variance
  ⟨.statement, "", .yes, .no, "(18) Street Variance By DPU Order 100 per variance", [], (.fact "(18) Street Variance By DPU Order 100 per variance"), .nonoperative, 286760⟩,
  -- (19) Testing Of Meters (a) Electric Meters in use 1.
  ⟨.statement, "", .yes, .no, "(19) Testing Of Meters (a) Electric Meters in use 1.", [], (.fact "(19) Testing Of Meters (a) Electric Meters in use 1."), .nonoperative, 286761⟩,
  -- Residential 40 per test 2. Commercial 80 per test
  ⟨.statement, "", .yes, .no, "Residential 40 per test 2. Commercial 80 per test", [], (.fact "Residential 40 per test 2. Commercial 80 per test"), .nonoperative, 286762⟩
]
def art16013p12 : Array Rule := #[
  -- (b) Water Meters In Use 40 per test
  ⟨.statement, "", .yes, .no, "(b) Water Meters In Use 40 per test", [], (.fact "(b) Water Meters In Use 40 per test"), .nonoperative, 286763⟩,
  -- (c) Gas Meter Testing Rates 10 per test
  ⟨.statement, "", .yes, .no, "(c) Gas Meter Testing Rates 10 per test", [], (.fact "(c) Gas Meter Testing Rates 10 per test"), .nonoperative, 286764⟩,
  -- (d) Transfer Proved 40 per test (20) Motor Carrier Annual Report 10 per year
  ⟨.statement, "", .yes, .no, "(d) Transfer Proved 40 per test (20) Motor Carrier Annual Report 10 per year", [], (.fact "(d) Transfer Proved 40 per test (20) Motor Carrier Annual Report 10 per year"), .nonoperative, 286765⟩,
  -- (21) Other Approvals 20 per request
  ⟨.statement, "", .yes, .no, "(21) Other Approvals 20 per request", [], (.fact "(21) Other Approvals 20 per request"), .nonoperative, 286766⟩,
  -- (22) Contract Filing Fee 15 per contract
  ⟨.statement, "", .yes, .no, "(22) Contract Filing Fee 15 per contract", [], (.fact "(22) Contract Filing Fee 15 per contract"), .nonoperative, 286767⟩,
  -- (23) Certified Copy of Certificate, Permit or License 5 per filing
  ⟨.statement, "", .yes, .no, "(23) Certified Copy of Certificate, Permit or License 5 per filing", [], (.fact "(23) Certified Copy of Certificate, Permit or License 5 per filing"), .nonoperative, 286768⟩,
  -- (24) Duplicate Copy .50 per copy (25) Cab Card (per card) .50 each
  ⟨.statement, "", .yes, .no, "(24) Duplicate Copy .50 per copy (25) Cab Card (per card) .50 each", [], (.fact "(24) Duplicate Copy .50 per copy (25) Cab Card (per card) .50 each"), .nonoperative, 286769⟩,
  -- (26) Vehicle Identification Device Transfer 10 annual
  ⟨.statement, "", .yes, .no, "(26) Vehicle Identification Device Transfer 10 annual", [], (.fact "(26) Vehicle Identification Device Transfer 10 annual"), .nonoperative, 286770⟩,
  -- (27) Single State Registration Receipt 10 annual
  ⟨.statement, "", .yes, .no, "(27) Single State Registration Receipt 10 annual", [], (.fact "(27) Single State Registration Receipt 10 annual"), .nonoperative, 286771⟩,
  -- (28) Vehicle Identification Device Replacement 10 annual
  ⟨.statement, "", .yes, .no, "(28) Vehicle Identification Device Replacement 10 annual", [], (.fact "(28) Vehicle Identification Device Replacement 10 annual"), .nonoperative, 286772⟩,
  -- (29) Computer Generated Copies 20 hour
  ⟨.statement, "", .yes, .no, "(29) Computer Generated Copies 20 hour", [], (.fact "(29) Computer Generated Copies 20 hour"), .nonoperative, 286773⟩,
  -- (30) Document Charge .20 per page 230 Division of Registration The following fees shall apply to all Boards of Registration and to the Board of Registration in Medicine, unless otherwise provided in rates set forth below for the individual boards.
  ⟨.construction, "Document Charge .20 per page 230 Division of Registration The following fees", .yes, (.fact "unless otherwise provided in rates set forth below for the individual boards"), "apply to all Boards of Registration and to the Board of Registration in Medicine", [], (.fact "apply to all Boards of Registration and to the Board of Registration in Medicine"), .review, 286774⟩,
  -- (1) Certified Statement of Registration $15 per licensee
  ⟨.statement, "", .yes, .no, "(1) Certified Statement of Registration $15 per licensee", [], (.fact "(1) Certified Statement of Registration $15 per licensee"), .nonoperative, 286775⟩,
  -- (2) Duplicate License 17 per license
  ⟨.statement, "", .yes, .no, "(2) Duplicate License 17 per license", [], (.fact "(2) Duplicate License 17 per license"), .nonoperative, 286776⟩,
  -- (3) Duplicate Certificate of Registration 27 per certificate
  ⟨.statement, "", .yes, .no, "(3) Duplicate Certificate of Registration 27 per certificate", [], (.fact "(3) Duplicate Certificate of Registration 27 per certificate"), .nonoperative, 286777⟩,
  -- (4) Rules and Regulations 2.50 per copy
  ⟨.statement, "", .yes, .no, "(4) Rules and Regulations 2.50 per copy", [], (.fact "(4) Rules and Regulations 2.50 per copy"), .nonoperative, 286778⟩,
  -- (5) Name Change 27 per license (6) Late Renewal Fee 57 per license renewal
  ⟨.statement, "", .yes, .no, "(5) Name Change 27 per license (6) Late Renewal Fee 57 per license renewal", [], (.fact "(5) Name Change 27 per license (6) Late Renewal Fee 57 per license renewal"), .nonoperative, 286779⟩,
  -- (7) Wall Certificate 27 per certificate
  ⟨.statement, "", .yes, .no, "(7) Wall Certificate 27 per certificate", [], (.fact "(7) Wall Certificate 27 per certificate"), .nonoperative, 286780⟩,
  -- (8) Handling Charge for Returned Checks 23 per check 231 Board of Registration of Architects
  ⟨.statement, "", .yes, .no, "(8) Handling Charge for Returned Checks 23 per check 231 Board of Registration of Architects", [], (.fact "(8) Handling Charge for Returned Checks 23 per check 231 Board of Registration of Architects"), .nonoperative, 286781⟩,
  -- (1) Architects Application Fee $135 per application
  ⟨.statement, "", .yes, .no, "(1) Architects Application Fee $135 per application", [], (.fact "(1) Architects Application Fee $135 per application"), .nonoperative, 286782⟩,
  -- (2) Architect License - Initial 125 per license
  ⟨.statement, "", .yes, .no, "(2) Architect License - Initial 125 per license", [], (.fact "(2) Architect License - Initial 125 per license"), .nonoperative, 286783⟩,
  -- (3) Architect License - Renewal 125 per year
  ⟨.statement, "", .yes, .no, "(3) Architect License - Renewal 125 per year", [], (.fact "(3) Architect License - Renewal 125 per year"), .nonoperative, 286784⟩,
  -- (4) Reinstatement Application 113 per application
  ⟨.statement, "", .yes, .no, "(4) Reinstatement Application 113 per application", [], (.fact "(4) Reinstatement Application 113 per application"), .nonoperative, 286785⟩,
  -- (5) Reciprocity 338 per application 232 Board of Registration of Barbers
  ⟨.statement, "", .yes, .no, "(5) Reciprocity 338 per application 232 Board of Registration of Barbers", [], (.fact "(5) Reciprocity 338 per application 232 Board of Registration of Barbers"), .nonoperative, 286786⟩
]
def art16013p13 : Array Rule := #[
  -- (1) Master Barber License - Application $66 per application
  ⟨.statement, "", .yes, .no, "(1) Master Barber License - Application $66 per application", [], (.fact "(1) Master Barber License - Application $66 per application"), .nonoperative, 286787⟩,
  -- (2) Master Barber License - Original 78 per license
  ⟨.statement, "", .yes, .no, "(2) Master Barber License - Original 78 per license", [], (.fact "(2) Master Barber License - Original 78 per license"), .nonoperative, 286788⟩,
  -- (3) Master Barber License - Renewal 78 biennial
  ⟨.statement, "", .yes, .no, "(3) Master Barber License - Renewal 78 biennial", [], (.fact "(3) Master Barber License - Renewal 78 biennial"), .nonoperative, 286789⟩,
  -- (4) Master Barber - Re-examination 130 per exam
  ⟨.statement, "", .yes, .no, "(4) Master Barber - Re-examination 130 per exam", [], (.fact "(4) Master Barber - Re-examination 130 per exam"), .nonoperative, 286790⟩,
  -- (5) Barber School Registration - Original 450 per registration
  ⟨.statement, "", .yes, .no, "(5) Barber School Registration - Original 450 per registration", [], (.fact "(5) Barber School Registration - Original 450 per registration"), .nonoperative, 286791⟩,
  -- (6) Barber School Renewal 225 annual
  ⟨.statement, "", .yes, .no, "(6) Barber School Renewal 225 annual", [], (.fact "(6) Barber School Renewal 225 annual"), .nonoperative, 286792⟩,
  -- (7) Barber Instructor Registration - Application/Original 170 per application
  ⟨.statement, "", .yes, .no, "(7) Barber Instructor Registration - Application/Original 170 per application", [], (.fact "(7) Barber Instructor Registration - Application/Original 170 per application"), .nonoperative, 286793⟩,
  -- (8) Barber Instructor Registration - Renewal 84 annual
  ⟨.statement, "", .yes, .no, "(8) Barber Instructor Registration - Renewal 84 annual", [], (.fact "(8) Barber Instructor Registration - Renewal 84 annual"), .nonoperative, 286794⟩,
  -- (9) Apprentice - Application/Original 20 per application
  ⟨.statement, "", .yes, .no, "(9) Apprentice - Application/Original 20 per application", [], (.fact "(9) Apprentice - Application/Original 20 per application"), .nonoperative, 286795⟩,
  -- (10) Apprentice - Renewal 40 biennial
  ⟨.statement, "", .yes, .no, "(10) Apprentice - Renewal 40 biennial", [], (.fact "(10) Apprentice - Renewal 40 biennial"), .nonoperative, 286796⟩,
  -- (11) Alien Apprentice Exam and Apprentice Re-examination 130 per exam
  ⟨.statement, "", .yes, .no, "(11) Alien Apprentice Exam and Apprentice Re-examination 130 per exam", [], (.fact "(11) Alien Apprentice Exam and Apprentice Re-examination 130 per exam"), .nonoperative, 286797⟩,
  -- (12) Barber Shop - Original Registration 130 per registration
  ⟨.statement, "", .yes, .no, "(12) Barber Shop - Original Registration 130 per registration", [], (.fact "(12) Barber Shop - Original Registration 130 per registration"), .nonoperative, 286798⟩,
  -- (13) Barber Shop Renewal 78 biennial
  ⟨.statement, "", .yes, .no, "(13) Barber Shop Renewal 78 biennial", [], (.fact "(13) Barber Shop Renewal 78 biennial"), .nonoperative, 286799⟩,
  -- (14) Endorsement - Apprentice & Master Barber Licenses 225 per application
  ⟨.statement, "", .yes, .no, "(14) Endorsement - Apprentice & Master Barber Licenses 225 per application", [], (.fact "(14) Endorsement - Apprentice & Master Barber Licenses 225 per application"), .nonoperative, 286800⟩,
  -- (15) Out-of-State Re-examination Registration 130 per exam 233 Board of Registration of Chiropractors
  ⟨.statement, "", .yes, .no, "(15) Out-of-State Re-examination Registration 130 per exam 233 Board of Registration of Chiropractors", [], (.fact "(15) Out-of-State Re-examination Registration 130 per exam 233 Board of Registration of Chiropractors"), .nonoperative, 286801⟩,
  -- (1) Application/Original License $203 per application
  ⟨.statement, "", .yes, .no, "(1) Application/Original License $203 per application", [], (.fact "(1) Application/Original License $203 per application"), .nonoperative, 286802⟩,
  -- (2) License Renewal 135 annual (3) Reciprocity 203 per application
  ⟨.statement, "", .yes, .no, "(2) License Renewal 135 annual (3) Reciprocity 203 per application", [], (.fact "(2) License Renewal 135 annual (3) Reciprocity 203 per application"), .nonoperative, 286803⟩,
  -- (4) Chiropractic Facility 300 per application
  ⟨.statement, "", .yes, .no, "(4) Chiropractic Facility 300 per application", [], (.fact "(4) Chiropractic Facility 300 per application"), .nonoperative, 286804⟩,
  -- (5) Chiropractor of Record 50 per change
  ⟨.statement, "", .yes, .no, "(5) Chiropractor of Record 50 per change", [], (.fact "(5) Chiropractor of Record 50 per change"), .nonoperative, 286805⟩,
  -- (6) Chiropractic Facility Renewal 150 annual 234 Board of Registration in Dentistry
  ⟨.statement, "", .yes, .no, "(6) Chiropractic Facility Renewal 150 annual 234 Board of Registration in Dentistry", [], (.fact "(6) Chiropractic Facility Renewal 150 annual 234 Board of Registration in Dentistry"), .nonoperative, 286806⟩,
  -- (1) Dentist License -Application $300 per application
  ⟨.statement, "", .yes, .no, "(1) Dentist License -Application $300 per application", [], (.fact "(1) Dentist License -Application $300 per application"), .nonoperative, 286807⟩,
  -- (2) Dentist License - Original 360 per license
  ⟨.statement, "", .yes, .no, "(2) Dentist License - Original 360 per license", [], (.fact "(2) Dentist License - Original 360 per license"), .nonoperative, 286808⟩,
  -- (3) Dentist License - Renewal 360 biennial
  ⟨.statement, "", .yes, .no, "(3) Dentist License - Renewal 360 biennial", [], (.fact "(3) Dentist License - Renewal 360 biennial"), .nonoperative, 286809⟩,
  -- (4) Dentist License - Reciprocity 360 per license
  ⟨.statement, "", .yes, .no, "(4) Dentist License - Reciprocity 360 per license", [], (.fact "(4) Dentist License - Reciprocity 360 per license"), .nonoperative, 286810⟩
]
def art16013p14 : Array Rule := #[
  -- (5) Professional Corporation 30 per license
  ⟨.statement, "", .yes, .no, "(5) Professional Corporation 30 per license", [], (.fact "(5) Professional Corporation 30 per license"), .nonoperative, 286811⟩,
  -- (6) Dental Intern - Limited Registration 90 per year
  ⟨.statement, "", .yes, .no, "(6) Dental Intern - Limited Registration 90 per year", [], (.fact "(6) Dental Intern - Limited Registration 90 per year"), .nonoperative, 286812⟩,
  -- (7) Dental Hygienist License - Application 66 per application
  ⟨.statement, "", .yes, .no, "(7) Dental Hygienist License - Application 66 per application", [], (.fact "(7) Dental Hygienist License - Application 66 per application"), .nonoperative, 286813⟩,
  -- (8) Dental Hygienist License - Original 60 per license
  ⟨.statement, "", .yes, .no, "(8) Dental Hygienist License - Original 60 per license", [], (.fact "(8) Dental Hygienist License - Original 60 per license"), .nonoperative, 286814⟩,
  -- (9) Dental Hygienist License - Renewal 60 biennial
  ⟨.statement, "", .yes, .no, "(9) Dental Hygienist License - Renewal 60 biennial", [], (.fact "(9) Dental Hygienist License - Renewal 60 biennial"), .nonoperative, 286815⟩,
  -- (10) Dental Hygienist - Reciprocity $60 per license
  ⟨.statement, "", .yes, .no, "(10) Dental Hygienist - Reciprocity $60 per license", [], (.fact "(10) Dental Hygienist - Reciprocity $60 per license"), .nonoperative, 286816⟩,
  -- (11) Dental Hygienist Student License 60 per license
  ⟨.statement, "", .yes, .no, "(11) Dental Hygienist Student License 60 per license", [], (.fact "(11) Dental Hygienist Student License 60 per license"), .nonoperative, 286817⟩,
  -- (12) Dental Permit - Application, Original and Renewal (all type classes) 180 biennial
  ⟨.statement, "", .yes, .no, "(12) Dental Permit - Application, Original and Renewal (all type classes) 180 biennial", [], (.fact "(12) Dental Permit - Application, Original and Renewal (all type classes) 180 biennial"), .nonoperative, 286818⟩,
  -- (13) Dental Hygienist - Anesthesia Permit Fee 30 biennial
  ⟨.statement, "", .yes, .no, "(13) Dental Hygienist - Anesthesia Permit Fee 30 biennial", [], (.fact "(13) Dental Hygienist - Anesthesia Permit Fee 30 biennial"), .nonoperative, 286819⟩,
  -- (14) Dental Assistant - Application/Original License 60 per application
  ⟨.statement, "", .yes, .no, "(14) Dental Assistant - Application/Original License 60 per application", [], (.fact "(14) Dental Assistant - Application/Original License 60 per application"), .nonoperative, 286820⟩,
  -- (15) Dental Assistant - License Renewal 45 biennial 235 Board of Registration of Dispensing Opticians
  ⟨.statement, "", .yes, .no, "(15) Dental Assistant - License Renewal 45 biennial 235 Board of Registration of Dispensing Opticians", [], (.fact "(15) Dental Assistant - License Renewal 45 biennial 235 Board of Registration of Dispensing Opticians"), .nonoperative, 286821⟩,
  -- (1) Apprentice Application Fee $18 per application
  ⟨.statement, "", .yes, .no, "(1) Apprentice Application Fee $18 per application", [], (.fact "(1) Apprentice Application Fee $18 per application"), .nonoperative, 286822⟩,
  -- (2) Reciprocity 68 per application
  ⟨.statement, "", .yes, .no, "(2) Reciprocity 68 per application", [], (.fact "(2) Reciprocity 68 per application"), .nonoperative, 286823⟩,
  -- (3) Dispensing Optician License - Application/Original 32 per application
  ⟨.statement, "", .yes, .no, "(3) Dispensing Optician License - Application/Original 32 per application", [], (.fact "(3) Dispensing Optician License - Application/Original 32 per application"), .nonoperative, 286824⟩,
  -- (4) Dispensing Optician License - Renewal 82 biennial 236 Board of Certification of Operators of Drinking Water Supply Facilities
  ⟨.statement, "", .yes, .no, "(4) Dispensing Optician License - Renewal 82 biennial 236 Board of Certification of Operators of Drinking Water Supply Facilities", [], (.fact "(4) Dispensing Optician License - Renewal 82 biennial 236 Board of Certification of Operators of Drinking Water Supply Facilities"), .nonoperative, 286825⟩,
  -- (1) Provisional and Temporary Certification $28 per certificate
  ⟨.statement, "", .yes, .no, "(1) Provisional and Temporary Certification $28 per certificate", [], (.fact "(1) Provisional and Temporary Certification $28 per certificate"), .nonoperative, 286826⟩,
  -- (2) Drinking Water Operator - Application (all type classes) 28 per application
  ⟨.statement, "", .yes, .no, "(2) Drinking Water Operator - Application (all type classes) 28 per application", [], (.fact "(2) Drinking Water Operator - Application (all type classes) 28 per application"), .nonoperative, 286827⟩,
  -- (3) Drinking Water Operator - Original (all type classes) 42 per license
  ⟨.statement, "", .yes, .no, "(3) Drinking Water Operator - Original (all type classes) 42 per license", [], (.fact "(3) Drinking Water Operator - Original (all type classes) 42 per license"), .nonoperative, 286828⟩,
  -- (4) Drinking Water Operator - Renewal (all type classes) 42 biennial 237 Board of State Examiners of Electricians and Board of Electricians Appeals
  ⟨.statement, "", .yes, .no, "(4) Drinking Water Operator - Renewal (all type classes) 42 biennial 237 Board of State Examiners of Electricians and Board of Electricians Appeals", [], (.fact "(4) Drinking Water Operator - Renewal (all type classes) 42 biennial 237 Board of State Examiners of Electricians and Board of Electricians Appeals"), .nonoperative, 286829⟩,
  -- (1) Master Electrician License - Application $66 per application
  ⟨.statement, "", .yes, .no, "(1) Master Electrician License - Application $66 per application", [], (.fact "(1) Master Electrician License - Application $66 per application"), .nonoperative, 286830⟩,
  -- (2) Master Electrician License - Renewal 117 per 3 years
  ⟨.statement, "", .yes, .no, "(2) Master Electrician License - Renewal 117 per 3 years", [], (.fact "(2) Master Electrician License - Renewal 117 per 3 years"), .nonoperative, 286831⟩,
  -- (3) Master Electrician License - Original (Certificate "A") 155 per license
  ⟨.statement, "", .yes, .no, "(3) Master Electrician License - Original (Certificate \"A\") 155 per license", [], (.fact "(3) Master Electrician License - Original (Certificate \"A\") 155 per license"), .nonoperative, 286832⟩,
  -- (4) Master Electrician License - Reciprocity 155 per application
  ⟨.statement, "", .yes, .no, "(4) Master Electrician License - Reciprocity 155 per application", [], (.fact "(4) Master Electrician License - Reciprocity 155 per application"), .nonoperative, 286833⟩,
  -- (5) Journeyman Electrician License - Application 31 per application
  ⟨.statement, "", .yes, .no, "(5) Journeyman Electrician License - Application 31 per application", [], (.fact "(5) Journeyman Electrician License - Application 31 per application"), .nonoperative, 286834⟩
]
def art16013p15 : Array Rule := #[
  -- (6) Journeyman Electrician License - Renewal 78 per 3 years
  ⟨.statement, "", .yes, .no, "(6) Journeyman Electrician License - Renewal 78 per 3 years", [], (.fact "(6) Journeyman Electrician License - Renewal 78 per 3 years"), .nonoperative, 286835⟩,
  -- (7) Journeyman Electrician License - Original (Certificate "B") 104 per license
  ⟨.statement, "", .yes, .no, "(7) Journeyman Electrician License - Original (Certificate \"B\") 104 per license", [], (.fact "(7) Journeyman Electrician License - Original (Certificate \"B\") 104 per license"), .nonoperative, 286836⟩,
  -- (8) Journeyman Electrician License - Reciprocity 104 per application
  ⟨.statement, "", .yes, .no, "(8) Journeyman Electrician License - Reciprocity 104 per application", [], (.fact "(8) Journeyman Electrician License - Reciprocity 104 per application"), .nonoperative, 286837⟩,
  -- (9) Board of Electricians Appeal Fee 86 per case
  ⟨.statement, "", .yes, .no, "(9) Board of Electricians Appeal Fee 86 per case", [], (.fact "(9) Board of Electricians Appeal Fee 86 per case"), .nonoperative, 286838⟩,
  -- (10) Systems Contractor License - Application 66 per application
  ⟨.statement, "", .yes, .no, "(10) Systems Contractor License - Application 66 per application", [], (.fact "(10) Systems Contractor License - Application 66 per application"), .nonoperative, 286839⟩,
  -- (11) Systems Contractor License - Renewal 117 per 3 years
  ⟨.statement, "", .yes, .no, "(11) Systems Contractor License - Renewal 117 per 3 years", [], (.fact "(11) Systems Contractor License - Renewal 117 per 3 years"), .nonoperative, 286840⟩,
  -- (12) Systems Technician License - Application 31 per application
  ⟨.statement, "", .yes, .no, "(12) Systems Technician License - Application 31 per application", [], (.fact "(12) Systems Technician License - Application 31 per application"), .nonoperative, 286841⟩,
  -- (13) Systems Technician License - Renewal 78 per 3 years
  ⟨.statement, "", .yes, .no, "(13) Systems Technician License - Renewal 78 per 3 years", [], (.fact "(13) Systems Technician License - Renewal 78 per 3 years"), .nonoperative, 286842⟩,
  -- (14) Corporation, Partnership and Individual Issuing Fee 233 per application
  ⟨.statement, "", .yes, .no, "(14) Corporation, Partnership and Individual Issuing Fee 233 per application", [], (.fact "(14) Corporation, Partnership and Individual Issuing Fee 233 per application"), .nonoperative, 286843⟩,
  -- (15) Systems Contractor License - Original 155 per license
  ⟨.statement, "", .yes, .no, "(15) Systems Contractor License - Original 155 per license", [], (.fact "(15) Systems Contractor License - Original 155 per license"), .nonoperative, 286844⟩,
  -- (16) Systems Technician License - Original 104 per license 238 Board of Registration of Electrologists
  ⟨.statement, "", .yes, .no, "(16) Systems Technician License - Original 104 per license 238 Board of Registration of Electrologists", [], (.fact "(16) Systems Technician License - Original 104 per license 238 Board of Registration of Electrologists"), .nonoperative, 286845⟩,
  -- (1) Electrologist License - Application/Original $97 per application
  ⟨.statement, "", .yes, .no, "(1) Electrologist License - Application/Original $97 per application", [], (.fact "(1) Electrologist License - Application/Original $97 per application"), .nonoperative, 286846⟩,
  -- (2) Electrologist License - Renewal 78 biennial
  ⟨.statement, "", .yes, .no, "(2) Electrologist License - Renewal 78 biennial", [], (.fact "(2) Electrologist License - Renewal 78 biennial"), .nonoperative, 286847⟩,
  -- (3) Electrologist License - Reciprocity 97 per application
  ⟨.statement, "", .yes, .no, "(3) Electrologist License - Reciprocity 97 per application", [], (.fact "(3) Electrologist License - Reciprocity 97 per application"), .nonoperative, 286848⟩,
  -- (4) Electrology School License - Application/Original 130 per application
  ⟨.statement, "", .yes, .no, "(4) Electrology School License - Application/Original 130 per application", [], (.fact "(4) Electrology School License - Application/Original 130 per application"), .nonoperative, 286849⟩,
  -- (5) Electrology School License - Renewal 130 biennial
  ⟨.statement, "", .yes, .no, "(5) Electrology School License - Renewal 130 biennial", [], (.fact "(5) Electrology School License - Renewal 130 biennial"), .nonoperative, 286850⟩,
  -- (6) Electrology Instructor - Application/Original 66 per application
  ⟨.statement, "", .yes, .no, "(6) Electrology Instructor - Application/Original 66 per application", [], (.fact "(6) Electrology Instructor - Application/Original 66 per application"), .nonoperative, 286851⟩,
  -- (7) Electrology Instructor - Renewal 52 biennial
  ⟨.statement, "", .yes, .no, "(7) Electrology Instructor - Renewal 52 biennial", [], (.fact "(7) Electrology Instructor - Renewal 52 biennial"), .nonoperative, 286852⟩,
  -- (8) Electrology Lecturer - Application/Original 52 per application
  ⟨.statement, "", .yes, .no, "(8) Electrology Lecturer - Application/Original 52 per application", [], (.fact "(8) Electrology Lecturer - Application/Original 52 per application"), .nonoperative, 286853⟩,
  -- (9) Electrology Lecturer - Renewal 52 biennial 239 Board of Registration in Embalming and Funeral Directing
  ⟨.statement, "", .yes, .no, "(9) Electrology Lecturer - Renewal 52 biennial 239 Board of Registration in Embalming and Funeral Directing", [], (.fact "(9) Electrology Lecturer - Renewal 52 biennial 239 Board of Registration in Embalming and Funeral Directing"), .nonoperative, 286854⟩,
  -- (1) Licensed Funeral Director (type 2) - Original $66 per license
  ⟨.statement, "", .yes, .no, "(1) Licensed Funeral Director (type 2) - Original $66 per license", [], (.fact "(1) Licensed Funeral Director (type 2) - Original $66 per license"), .nonoperative, 286855⟩,
  -- (2) Licensed Funeral Director (type 2) - Renewal 97 annual
  ⟨.statement, "", .yes, .no, "(2) Licensed Funeral Director (type 2) - Renewal 97 annual", [], (.fact "(2) Licensed Funeral Director (type 2) - Renewal 97 annual"), .nonoperative, 286856⟩,
  -- (3) Type 3 Funeral Director and Embalmer - Original 66 per license
  ⟨.statement, "", .yes, .no, "(3) Type 3 Funeral Director and Embalmer - Original 66 per license", [], (.fact "(3) Type 3 Funeral Director and Embalmer - Original 66 per license"), .nonoperative, 286857⟩,
  -- (4) Type 3 Funeral Director and Embalmer - Renewal 155 annual
  ⟨.statement, "", .yes, .no, "(4) Type 3 Funeral Director and Embalmer - Renewal 155 annual", [], (.fact "(4) Type 3 Funeral Director and Embalmer - Renewal 155 annual"), .nonoperative, 286858⟩
]
def art16013p16 : Array Rule := #[
  -- (5) Registered Unlicensed Funeral Director (type 4) - Original 66 per license
  ⟨.statement, "", .yes, .no, "(5) Registered Unlicensed Funeral Director (type 4) - Original 66 per license", [], (.fact "(5) Registered Unlicensed Funeral Director (type 4) - Original 66 per license"), .nonoperative, 286859⟩,
  -- (6) Registered Unlicensed Funeral Director (type 4) - Renewal 97 annual
  ⟨.statement, "", .yes, .no, "(6) Registered Unlicensed Funeral Director (type 4) - Renewal 97 annual", [], (.fact "(6) Registered Unlicensed Funeral Director (type 4) - Renewal 97 annual"), .nonoperative, 286860⟩,
  -- (7) Certified Funeral Director (type 5) - Original 66 per license
  ⟨.statement, "", .yes, .no, "(7) Certified Funeral Director (type 5) - Original 66 per license", [], (.fact "(7) Certified Funeral Director (type 5) - Original 66 per license"), .nonoperative, 286861⟩,
  -- (8) Certified Funeral Director (type 5) - Renewal 97 annual
  ⟨.statement, "", .yes, .no, "(8) Certified Funeral Director (type 5) - Renewal 97 annual", [], (.fact "(8) Certified Funeral Director (type 5) - Renewal 97 annual"), .nonoperative, 286862⟩,
  -- (9) Registered Embalmer (type 1) - Original 66 per license
  ⟨.statement, "", .yes, .no, "(9) Registered Embalmer (type 1) - Original 66 per license", [], (.fact "(9) Registered Embalmer (type 1) - Original 66 per license"), .nonoperative, 286863⟩,
  -- (10) Registered Embalmer - (type 1) Renewal 66 annual
  ⟨.statement, "", .yes, .no, "(10) Registered Embalmer - (type 1) Renewal 66 annual", [], (.fact "(10) Registered Embalmer - (type 1) Renewal 66 annual"), .nonoperative, 286864⟩,
  -- (11) Apprentice Embalmer Registration - Original 31 per license
  ⟨.statement, "", .yes, .no, "(11) Apprentice Embalmer Registration - Original 31 per license", [], (.fact "(11) Apprentice Embalmer Registration - Original 31 per license"), .nonoperative, 286865⟩,
  -- (12) Apprentice Embalmer Registration - Renewal $31 annual
  ⟨.statement, "", .yes, .no, "(12) Apprentice Embalmer Registration - Renewal $31 annual", [], (.fact "(12) Apprentice Embalmer Registration - Renewal $31 annual"), .nonoperative, 286866⟩,
  -- (13) Re-instatement Application 196 per application
  ⟨.statement, "", .yes, .no, "(13) Re-instatement Application 196 per application", [], (.fact "(13) Re-instatement Application 196 per application"), .nonoperative, 286867⟩,
  -- (14) Establishment Certificate 40 per certificate
  ⟨.statement, "", .yes, .no, "(14) Establishment Certificate 40 per certificate", [], (.fact "(14) Establishment Certificate 40 per certificate"), .nonoperative, 286868⟩,
  -- (15) Establishment Certificate Transfer 40 per certificate
  ⟨.statement, "", .yes, .no, "(15) Establishment Certificate Transfer 40 per certificate", [], (.fact "(15) Establishment Certificate Transfer 40 per certificate"), .nonoperative, 286869⟩,
  -- (16) Type 6 Funeral Director and Embalmer - Original 66 per license
  ⟨.statement, "", .yes, .no, "(16) Type 6 Funeral Director and Embalmer - Original 66 per license", [], (.fact "(16) Type 6 Funeral Director and Embalmer - Original 66 per license"), .nonoperative, 286870⟩,
  -- (17) Type 6 Funeral Director and Embalmer - Renewal 155 an annual
  ⟨.statement, "", .yes, .no, "(17) Type 6 Funeral Director and Embalmer - Renewal 155 an annual", [], (.fact "(17) Type 6 Funeral Director and Embalmer - Renewal 155 an annual"), .nonoperative, 286871⟩,
  -- (18) Registered Funeral Home Assistant - Original 31 per license
  ⟨.statement, "", .yes, .no, "(18) Registered Funeral Home Assistant - Original 31 per license", [], (.fact "(18) Registered Funeral Home Assistant - Original 31 per license"), .nonoperative, 286872⟩,
  -- (19) Registered Funeral Home Assistant - Renewal 31 annual 240 Board of Registration of Hairdressers
  ⟨.statement, "", .yes, .no, "(19) Registered Funeral Home Assistant - Renewal 31 annual 240 Board of Registration of Hairdressers", [], (.fact "(19) Registered Funeral Home Assistant - Renewal 31 annual 240 Board of Registration of Hairdressers"), .nonoperative, 286873⟩,
  -- (1) Shop License - Application/Original (all type classes) $136 per application
  ⟨.statement, "", .yes, .no, "(1) Shop License - Application/Original (all type classes) $136 per application", [], (.fact "(1) Shop License - Application/Original (all type classes) $136 per application"), .nonoperative, 286874⟩,
  -- (2) Shop License - Renewal (all type classes) 82 biennial
  ⟨.statement, "", .yes, .no, "(2) Shop License - Renewal (all type classes) 82 biennial", [], (.fact "(2) Shop License - Renewal (all type classes) 82 biennial"), .nonoperative, 286875⟩,
  -- (3) School License - Application/Original (all type classes) 338 per application
  ⟨.statement, "", .yes, .no, "(3) School License - Application/Original (all type classes) 338 per application", [], (.fact "(3) School License - Application/Original (all type classes) 338 per application"), .nonoperative, 286876⟩,
  -- (4) School License - Renewal (all type classes) 338 biennial
  ⟨.statement, "", .yes, .no, "(4) School License - Renewal (all type classes) 338 biennial", [], (.fact "(4) School License - Renewal (all type classes) 338 biennial"), .nonoperative, 286877⟩,
  -- (5) Hairdresser License (Type 1) - Application/Original 82 per application
  ⟨.statement, "", .yes, .no, "(5) Hairdresser License (Type 1) - Application/Original 82 per application", [], (.fact "(5) Hairdresser License (Type 1) - Application/Original 82 per application"), .nonoperative, 286878⟩,
  -- (6) Hairdresser License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(6) Hairdresser License - Renewal 68 biennial", [], (.fact "(6) Hairdresser License - Renewal 68 biennial"), .nonoperative, 286879⟩,
  -- (7) Forfeiture Exam (all type classes) 136 per application
  ⟨.statement, "", .yes, .no, "(7) Forfeiture Exam (all type classes) 136 per application", [], (.fact "(7) Forfeiture Exam (all type classes) 136 per application"), .nonoperative, 286880⟩,
  -- (8) Non-resident Hairdresser License - Application/Original 136 per application
  ⟨.statement, "", .yes, .no, "(8) Non-resident Hairdresser License - Application/Original 136 per application", [], (.fact "(8) Non-resident Hairdresser License - Application/Original 136 per application"), .nonoperative, 286881⟩,
  -- (9) Operator License - Application/Original 68 per application
  ⟨.statement, "", .yes, .no, "(9) Operator License - Application/Original 68 per application", [], (.fact "(9) Operator License - Application/Original 68 per application"), .nonoperative, 286882⟩
]
def art16013p17 : Array Rule := #[
  -- (10) Operator License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(10) Operator License - Renewal 68 biennial", [], (.fact "(10) Operator License - Renewal 68 biennial"), .nonoperative, 286883⟩,
  -- (11) Non-resident Operator License - Application 136 per application
  ⟨.statement, "", .yes, .no, "(11) Non-resident Operator License - Application 136 per application", [], (.fact "(11) Non-resident Operator License - Application 136 per application"), .nonoperative, 286884⟩,
  -- (12) Non-resident Operator License - Original 68 per license
  ⟨.statement, "", .yes, .no, "(12) Non-resident Operator License - Original 68 per license", [], (.fact "(12) Non-resident Operator License - Original 68 per license"), .nonoperative, 286885⟩,
  -- (13) In-state Schooled Manicurist - Application/Original 68 per application
  ⟨.statement, "", .yes, .no, "(13) In-state Schooled Manicurist - Application/Original 68 per application", [], (.fact "(13) In-state Schooled Manicurist - Application/Original 68 per application"), .nonoperative, 286886⟩,
  -- (14) Non-resident Manicurist - Application 136 per application
  ⟨.statement, "", .yes, .no, "(14) Non-resident Manicurist - Application 136 per application", [], (.fact "(14) Non-resident Manicurist - Application 136 per application"), .nonoperative, 286887⟩,
  -- (15) Non-resident Manicurist - Original 68 per license
  ⟨.statement, "", .yes, .no, "(15) Non-resident Manicurist - Original 68 per license", [], (.fact "(15) Non-resident Manicurist - Original 68 per license"), .nonoperative, 286888⟩,
  -- (16) Manicurist License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(16) Manicurist License - Renewal 68 biennial", [], (.fact "(16) Manicurist License - Renewal 68 biennial"), .nonoperative, 286889⟩,
  -- (17) Hairdresser/Cosmetology Instructor - Application 136 per application
  ⟨.statement, "", .yes, .no, "(17) Hairdresser/Cosmetology Instructor - Application 136 per application", [], (.fact "(17) Hairdresser/Cosmetology Instructor - Application 136 per application"), .nonoperative, 286890⟩,
  -- (18) Hairdresser/Cosmetology Instructor - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(18) Hairdresser/Cosmetology Instructor - Renewal 68 biennial", [], (.fact "(18) Hairdresser/Cosmetology Instructor - Renewal 68 biennial"), .nonoperative, 286891⟩,
  -- (19) Aesthetician (Class 6) License - Application/Original 68 per application
  ⟨.statement, "", .yes, .no, "(19) Aesthetician (Class 6) License - Application/Original 68 per application", [], (.fact "(19) Aesthetician (Class 6) License - Application/Original 68 per application"), .nonoperative, 286892⟩,
  -- (20) Aesthetician (Class 6) License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(20) Aesthetician (Class 6) License - Renewal 68 biennial", [], (.fact "(20) Aesthetician (Class 6) License - Renewal 68 biennial"), .nonoperative, 286893⟩,
  -- (21) Aesthetician (Class 7) License - Application/Original 68 per application
  ⟨.statement, "", .yes, .no, "(21) Aesthetician (Class 7) License - Application/Original 68 per application", [], (.fact "(21) Aesthetician (Class 7) License - Application/Original 68 per application"), .nonoperative, 286894⟩,
  -- (22) Aesthetician (Class 7) License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(22) Aesthetician (Class 7) License - Renewal 68 biennial", [], (.fact "(22) Aesthetician (Class 7) License - Renewal 68 biennial"), .nonoperative, 286895⟩,
  -- (23) Non-resident Aesthetician (Class 6) - Application/Original 136 per application
  ⟨.statement, "", .yes, .no, "(23) Non-resident Aesthetician (Class 6) - Application/Original 136 per application", [], (.fact "(23) Non-resident Aesthetician (Class 6) - Application/Original 136 per application"), .nonoperative, 286896⟩,
  -- (24) Non-resident Aesthetician (Class 7) - Application 136 per application
  ⟨.statement, "", .yes, .no, "(24) Non-resident Aesthetician (Class 7) - Application 136 per application", [], (.fact "(24) Non-resident Aesthetician (Class 7) - Application 136 per application"), .nonoperative, 286897⟩,
  -- (25) Non-resident Aesthetician (Class 7) - Original 68 per license
  ⟨.statement, "", .yes, .no, "(25) Non-resident Aesthetician (Class 7) - Original 68 per license", [], (.fact "(25) Non-resident Aesthetician (Class 7) - Original 68 per license"), .nonoperative, 286898⟩,
  -- (26) Aesthetician Instructor License - Application 136 per application
  ⟨.statement, "", .yes, .no, "(26) Aesthetician Instructor License - Application 136 per application", [], (.fact "(26) Aesthetician Instructor License - Application 136 per application"), .nonoperative, 286899⟩,
  -- (27) Aesthetician Instructor License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(27) Aesthetician Instructor License - Renewal 68 biennial", [], (.fact "(27) Aesthetician Instructor License - Renewal 68 biennial"), .nonoperative, 286900⟩,
  -- (28) Cosm. & Aesthetic Jr. Assistant Instr.
  ⟨.statement, "", .yes, .no, "(28) Cosm. & Aesthetic Jr. Assistant Instr.", [], (.fact "(28) Cosm. & Aesthetic Jr. Assistant Instr."), .nonoperative, 286901⟩,
  -- License - Applic./Orig. 68 per application
  ⟨.statement, "", .yes, .no, "License - Applic./Orig. 68 per application", [], (.fact "License - Applic./Orig. 68 per application"), .nonoperative, 286902⟩,
  -- (29) Demonstrator License - Application/Original 136 per application
  ⟨.statement, "", .yes, .no, "(29) Demonstrator License - Application/Original 136 per application", [], (.fact "(29) Demonstrator License - Application/Original 136 per application"), .nonoperative, 286903⟩,
  -- (30) Demonstrator License - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(30) Demonstrator License - Renewal 68 biennial", [], (.fact "(30) Demonstrator License - Renewal 68 biennial"), .nonoperative, 286904⟩,
  -- (31) Aesthetician Instructor License - Original 68 per license
  ⟨.statement, "", .yes, .no, "(31) Aesthetician Instructor License - Original 68 per license", [], (.fact "(31) Aesthetician Instructor License - Original 68 per license"), .nonoperative, 286905⟩,
  -- (32) Hairdresser/Cosmetology Instructor - Original 68 per license 242 Board of Registration Landscape Architects
  ⟨.statement, "", .yes, .no, "(32) Hairdresser/Cosmetology Instructor - Original 68 per license 242 Board of Registration Landscape Architects", [], (.fact "(32) Hairdresser/Cosmetology Instructor - Original 68 per license 242 Board of Registration Landscape Architects"), .nonoperative, 286906⟩
]
def art16013p18 : Array Rule := #[
  -- (1) Landscape Architect License - Application $45 per application
  ⟨.statement, "", .yes, .no, "(1) Landscape Architect License - Application $45 per application", [], (.fact "(1) Landscape Architect License - Application $45 per application"), .nonoperative, 286907⟩,
  -- (2) Landscape Architect License - Original 66 per license
  ⟨.statement, "", .yes, .no, "(2) Landscape Architect License - Original 66 per license", [], (.fact "(2) Landscape Architect License - Original 66 per license"), .nonoperative, 286908⟩,
  -- (3) Landscape Architect License - Renewal 66 annual
  ⟨.statement, "", .yes, .no, "(3) Landscape Architect License - Renewal 66 annual", [], (.fact "(3) Landscape Architect License - Renewal 66 annual"), .nonoperative, 286909⟩,
  -- (4) Reciprocity 66 per application 243 Board of Registration of Medicine
  ⟨.statement, "", .yes, .no, "(4) Reciprocity 66 per application 243 Board of Registration of Medicine", [], (.fact "(4) Reciprocity 66 per application 243 Board of Registration of Medicine"), .nonoperative, 286910⟩,
  -- (1) Physician - Renewal of License $600 biennial
  ⟨.statement, "", .yes, .no, "(1) Physician - Renewal of License $600 biennial", [], (.fact "(1) Physician - Renewal of License $600 biennial"), .nonoperative, 286911⟩,
  -- (2) Physician - Limited License 100 per year
  ⟨.statement, "", .yes, .no, "(2) Physician - Limited License 100 per year", [], (.fact "(2) Physician - Limited License 100 per year"), .nonoperative, 286912⟩,
  -- (3) Physician - Full License Registration 600 per lifetime
  ⟨.statement, "", .yes, .no, "(3) Physician - Full License Registration 600 per lifetime", [], (.fact "(3) Physician - Full License Registration 600 per lifetime"), .nonoperative, 286913⟩,
  -- (4) Physician - Temporary Registration 250 per nine months
  ⟨.statement, "", .yes, .no, "(4) Physician - Temporary Registration 250 per nine months", [], (.fact "(4) Physician - Temporary Registration 250 per nine months"), .nonoperative, 286914⟩,
  -- (5) Acupuncture - Filing for Full Licensure 300 biennial
  ⟨.statement, "", .yes, .no, "(5) Acupuncture - Filing for Full Licensure 300 biennial", [], (.fact "(5) Acupuncture - Filing for Full Licensure 300 biennial"), .nonoperative, 286915⟩,
  -- (6) Acupuncture - Filing Application for Temporary Licensure 150 per event
  ⟨.statement, "", .yes, .no, "(6) Acupuncture - Filing Application for Temporary Licensure 150 per event", [], (.fact "(6) Acupuncture - Filing Application for Temporary Licensure 150 per event"), .nonoperative, 286916⟩,
  -- (7) Acupuncture - Renewal of Full License 200 biennial
  ⟨.statement, "", .yes, .no, "(7) Acupuncture - Renewal of Full License 200 biennial", [], (.fact "(7) Acupuncture - Renewal of Full License 200 biennial"), .nonoperative, 286917⟩,
  -- (8) Physician - Lapsed License 700 per event
  ⟨.statement, "", .yes, .no, "(8) Physician - Lapsed License 700 per event", [], (.fact "(8) Physician - Lapsed License 700 per event"), .nonoperative, 286918⟩,
  -- (9) Acupuncture - Filing Application for Full Licensure in the 300 per event Case of a Lapsed License 244 Board of Registration in Nursing
  ⟨.statement, "", .yes, .no, "(9) Acupuncture - Filing Application for Full Licensure in the 300 per event Case of a Lapsed License 244 Board of Registration in Nursing", [], (.fact "(9) Acupuncture - Filing Application for Full Licensure in the 300 per event Case of a Lapsed License 244 Board of Registration in Nursing"), .nonoperative, 286919⟩,
  -- (1) Registered Nurse - Application/Original $150 per application
  ⟨.statement, "", .yes, .no, "(1) Registered Nurse - Application/Original $150 per application", [], (.fact "(1) Registered Nurse - Application/Original $150 per application"), .nonoperative, 286920⟩,
  -- (2) Registered Nurse - Renewal 120 biennial
  ⟨.statement, "", .yes, .no, "(2) Registered Nurse - Renewal 120 biennial", [], (.fact "(2) Registered Nurse - Renewal 120 biennial"), .nonoperative, 286921⟩,
  -- (3) Licensed Practical Nurse - Application/Original 150 per application
  ⟨.statement, "", .yes, .no, "(3) Licensed Practical Nurse - Application/Original 150 per application", [], (.fact "(3) Licensed Practical Nurse - Application/Original 150 per application"), .nonoperative, 286922⟩,
  -- (4) Licensed Practical Nurse - Renewal 120 biennial
  ⟨.statement, "", .yes, .no, "(4) Licensed Practical Nurse - Renewal 120 biennial", [], (.fact "(4) Licensed Practical Nurse - Renewal 120 biennial"), .nonoperative, 286923⟩,
  -- (5) Reciprocity-licensure by Endorsement (LPN, RN) 225 per application
  ⟨.statement, "", .yes, .no, "(5) Reciprocity-licensure by Endorsement (LPN, RN) 225 per application", [], (.fact "(5) Reciprocity-licensure by Endorsement (LPN, RN) 225 per application"), .nonoperative, 286924⟩,
  -- (6) Advanced Practice Authorization - Application/ 100 per application Original (RN)
  ⟨.statement, "", .yes, .no, "(6) Advanced Practice Authorization - Application/ 100 per application Original (RN)", [], (.fact "(6) Advanced Practice Authorization - Application/ 100 per application Original (RN)"), .nonoperative, 286925⟩,
  -- (7) Advanced Practice Authorization - Renewal (RN) 180 biennial 245 Board of Registration of Nursing Home Administrators
  ⟨.statement, "", .yes, .no, "(7) Advanced Practice Authorization - Renewal (RN) 180 biennial 245 Board of Registration of Nursing Home Administrators", [], (.fact "(7) Advanced Practice Authorization - Renewal (RN) 180 biennial 245 Board of Registration of Nursing Home Administrators"), .nonoperative, 286926⟩,
  -- (1) Nursing Home Administrator in Training ­ $75 per application Application
  ⟨.statement, "", .yes, .no, "(1) Nursing Home Administrator in Training ­ $75 per application Application", [], (.fact "(1) Nursing Home Administrator in Training ­ $75 per application Application"), .nonoperative, 286927⟩,
  -- (2) Nursing Home Administrator License - Application 75 per application
  ⟨.statement, "", .yes, .no, "(2) Nursing Home Administrator License - Application 75 per application", [], (.fact "(2) Nursing Home Administrator License - Application 75 per application"), .nonoperative, 286928⟩,
  -- (3) Nursing Home Administrator License - Original 75 per license
  ⟨.statement, "", .yes, .no, "(3) Nursing Home Administrator License - Original 75 per license", [], (.fact "(3) Nursing Home Administrator License - Original 75 per license"), .nonoperative, 286929⟩,
  -- (4) Nursing Home Administrator License - Renewal 75 annual
  ⟨.statement, "", .yes, .no, "(4) Nursing Home Administrator License - Renewal 75 annual", [], (.fact "(4) Nursing Home Administrator License - Renewal 75 annual"), .nonoperative, 286930⟩
]
def art16013p19 : Array Rule := #[
  -- (5) Nursing Home Administrator License - Reciprocal 150 per application 246 Board of Registration in Optometry
  ⟨.statement, "", .yes, .no, "(5) Nursing Home Administrator License - Reciprocal 150 per application 246 Board of Registration in Optometry", [], (.fact "(5) Nursing Home Administrator License - Reciprocal 150 per application 246 Board of Registration in Optometry"), .nonoperative, 286931⟩,
  -- (1) Optometrist License Renewal $100 annual
  ⟨.statement, "", .yes, .no, "(1) Optometrist License Renewal $100 annual", [], (.fact "(1) Optometrist License Renewal $100 annual"), .nonoperative, 286932⟩,
  -- (2) Certificate Branch Office 42 per certificate
  ⟨.statement, "", .yes, .no, "(2) Certificate Branch Office 42 per certificate", [], (.fact "(2) Certificate Branch Office 42 per certificate"), .nonoperative, 286933⟩,
  -- (3) Optometrist License - Application/Original 170 per application
  ⟨.statement, "", .yes, .no, "(3) Optometrist License - Application/Original 170 per application", [], (.fact "(3) Optometrist License - Application/Original 170 per application"), .nonoperative, 286934⟩,
  -- (4) DPA Certificate 49 per certificate 247 Board of Registration in Pharmacy
  ⟨.statement, "", .yes, .no, "(4) DPA Certificate 49 per certificate 247 Board of Registration in Pharmacy", [], (.fact "(4) DPA Certificate 49 per certificate 247 Board of Registration in Pharmacy"), .nonoperative, 286935⟩,
  -- (1) Pharmacist License - Application $150 per application
  ⟨.statement, "", .yes, .no, "(1) Pharmacist License - Application $150 per application", [], (.fact "(1) Pharmacist License - Application $150 per application"), .nonoperative, 286936⟩,
  -- (2) Pharmacist License - Original (all type classes) 150 per license
  ⟨.statement, "", .yes, .no, "(2) Pharmacist License - Original (all type classes) 150 per license", [], (.fact "(2) Pharmacist License - Original (all type classes) 150 per license"), .nonoperative, 286937⟩,
  -- (3) Pharmacist License - Renewal 150 biennial
  ⟨.statement, "", .yes, .no, "(3) Pharmacist License - Renewal 150 biennial", [], (.fact "(3) Pharmacist License - Renewal 150 biennial"), .nonoperative, 286938⟩,
  -- (4) Controlled Substance Registration (all types) and Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(4) Controlled Substance Registration (all types) and Renewal 225 biennial", [], (.fact "(4) Controlled Substance Registration (all types) and Renewal 225 biennial"), .nonoperative, 286939⟩,
  -- (5) Wholesale Drug Distributors (all types) and Renewal 900 annual
  ⟨.statement, "", .yes, .no, "(5) Wholesale Drug Distributors (all types) and Renewal 900 annual", [], (.fact "(5) Wholesale Drug Distributors (all types) and Renewal 900 annual"), .nonoperative, 286940⟩,
  -- (6) Drug Store Permit/Nuclear Pharmacy (all types) and Renewal 525 biennial
  ⟨.statement, "", .yes, .no, "(6) Drug Store Permit/Nuclear Pharmacy (all types) and Renewal 525 biennial", [], (.fact "(6) Drug Store Permit/Nuclear Pharmacy (all types) and Renewal 525 biennial"), .nonoperative, 286941⟩,
  -- (7) Pharmacist Reciprocity - Application 300 per application
  ⟨.statement, "", .yes, .no, "(7) Pharmacist Reciprocity - Application 300 per application", [], (.fact "(7) Pharmacist Reciprocity - Application 300 per application"), .nonoperative, 286942⟩,
  -- (8) Pharmacy Technician - Application/Original Certificate 60 per application
  ⟨.statement, "", .yes, .no, "(8) Pharmacy Technician - Application/Original Certificate 60 per application", [], (.fact "(8) Pharmacy Technician - Application/Original Certificate 60 per application"), .nonoperative, 286943⟩,
  -- (9) Pharmacy Technician - Renewal 60 biennial
  ⟨.statement, "", .yes, .no, "(9) Pharmacy Technician - Renewal 60 biennial", [], (.fact "(9) Pharmacy Technician - Renewal 60 biennial"), .nonoperative, 286944⟩,
  -- (10) Outsourcing Facility Registration 750
  ⟨.statement, "", .yes, .no, "(10) Outsourcing Facility Registration 750", [], (.fact "(10) Outsourcing Facility Registration 750"), .nonoperative, 286945⟩,
  -- (11) Outsourcing Facility Registration - Renewal 750 biennially
  ⟨.statement, "", .yes, .no, "(11) Outsourcing Facility Registration - Renewal 750 biennially", [], (.fact "(11) Outsourcing Facility Registration - Renewal 750 biennially"), .nonoperative, 286946⟩,
  -- (12) Non-resident Drug Store Pharmacy License 825 per application
  ⟨.statement, "", .yes, .no, "(12) Non-resident Drug Store Pharmacy License 825 per application", [], (.fact "(12) Non-resident Drug Store Pharmacy License 825 per application"), .nonoperative, 286947⟩,
  -- (13) Non-resident Drug Store Pharmacy Renewal 750 biennial
  ⟨.statement, "", .yes, .no, "(13) Non-resident Drug Store Pharmacy Renewal 750 biennial", [], (.fact "(13) Non-resident Drug Store Pharmacy Renewal 750 biennial"), .nonoperative, 286948⟩,
  -- (14) Non-resident Drug Store Pharmacy Relocation 75 per application
  ⟨.statement, "", .yes, .no, "(14) Non-resident Drug Store Pharmacy Relocation 75 per application", [], (.fact "(14) Non-resident Drug Store Pharmacy Relocation 75 per application"), .nonoperative, 286949⟩,
  -- (15) Complex Non-sterile Compounding Pharmacy License 2,900 per application
  ⟨.statement, "", .yes, .no, "(15) Complex Non-sterile Compounding Pharmacy License 2,900 per application", [], (.fact "(15) Complex Non-sterile Compounding Pharmacy License 2,900 per application"), .nonoperative, 286950⟩,
  -- (16) Complex Non-sterile Compounding Pharmacy Renewal $2,600 annual
  ⟨.statement, "", .yes, .no, "(16) Complex Non-sterile Compounding Pharmacy Renewal $2,600 annual", [], (.fact "(16) Complex Non-sterile Compounding Pharmacy Renewal $2,600 annual"), .nonoperative, 286951⟩,
  -- (17) Complex Non-sterile Compounding Pharmacy Relocation 1,550 per application
  ⟨.statement, "", .yes, .no, "(17) Complex Non-sterile Compounding Pharmacy Relocation 1,550 per application", [], (.fact "(17) Complex Non-sterile Compounding Pharmacy Relocation 1,550 per application"), .nonoperative, 286952⟩,
  -- (18) Complex Non-sterile Compounding Pharmacy Renovation/ Expansion 1,600 per application
  ⟨.statement, "", .yes, .no, "(18) Complex Non-sterile Compounding Pharmacy Renovation/ Expansion 1,600 per application", [], (.fact "(18) Complex Non-sterile Compounding Pharmacy Renovation/ Expansion 1,600 per application"), .nonoperative, 286953⟩,
  -- (19) Non-resident Complex Non-sterile Compounding Pharmacy License 1,625 per application
  ⟨.statement, "", .yes, .no, "(19) Non-resident Complex Non-sterile Compounding Pharmacy License 1,625 per application", [], (.fact "(19) Non-resident Complex Non-sterile Compounding Pharmacy License 1,625 per application"), .nonoperative, 286954⟩
]
def art16013p20 : Array Rule := #[
  -- (20) Non-resident Complex Non-sterile Compounding Pharmacy Renewal 1,325 annual
  ⟨.statement, "", .yes, .no, "(20) Non-resident Complex Non-sterile Compounding Pharmacy Renewal 1,325 annual", [], (.fact "(20) Non-resident Complex Non-sterile Compounding Pharmacy Renewal 1,325 annual"), .nonoperative, 286955⟩,
  -- (21) Non-resident Complex Non-sterile Compounding Pharmacy Relocation 300 per application
  ⟨.statement, "", .yes, .no, "(21) Non-resident Complex Non-sterile Compounding Pharmacy Relocation 300 per application", [], (.fact "(21) Non-resident Complex Non-sterile Compounding Pharmacy Relocation 300 per application"), .nonoperative, 286956⟩,
  -- (22) Non-resident Complex Non-sterile Compounding Pharmacy Renovation/Expansion 250 per application
  ⟨.statement, "", .yes, .no, "(22) Non-resident Complex Non-sterile Compounding Pharmacy Renovation/Expansion 250 per application", [], (.fact "(22) Non-resident Complex Non-sterile Compounding Pharmacy Renovation/Expansion 250 per application"), .nonoperative, 286957⟩,
  -- (23) Sterile Compounding Pharmacy License 4,525 per application
  ⟨.statement, "", .yes, .no, "(23) Sterile Compounding Pharmacy License 4,525 per application", [], (.fact "(23) Sterile Compounding Pharmacy License 4,525 per application"), .nonoperative, 286958⟩,
  -- (24) Sterile Compounding Pharmacy Renewal 4,225 annual
  ⟨.statement, "", .yes, .no, "(24) Sterile Compounding Pharmacy Renewal 4,225 annual", [], (.fact "(24) Sterile Compounding Pharmacy Renewal 4,225 annual"), .nonoperative, 286959⟩,
  -- (25) Sterile Compounding Pharmacy Relocation 3,075 per application
  ⟨.statement, "", .yes, .no, "(25) Sterile Compounding Pharmacy Relocation 3,075 per application", [], (.fact "(25) Sterile Compounding Pharmacy Relocation 3,075 per application"), .nonoperative, 286960⟩,
  -- (26) Sterile Compounding Pharmacy Renovation/Expansion 3,025 per application
  ⟨.statement, "", .yes, .no, "(26) Sterile Compounding Pharmacy Renovation/Expansion 3,025 per application", [], (.fact "(26) Sterile Compounding Pharmacy Renovation/Expansion 3,025 per application"), .nonoperative, 286961⟩,
  -- (27) Sterile Compounding Pharmacy, Additional Compound­ ing Area License 4,475 per application
  ⟨.statement, "", .yes, .no, "(27) Sterile Compounding Pharmacy, Additional Compound­ ing Area License 4,475 per application", [], (.fact "(27) Sterile Compounding Pharmacy, Additional Compound­ ing Area License 4,475 per application"), .nonoperative, 286962⟩,
  -- (28) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renewal 4,225 annual
  ⟨.statement, "", .yes, .no, "(28) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renewal 4,225 annual", [], (.fact "(28) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renewal 4,225 annual"), .nonoperative, 286963⟩,
  -- (29) Sterile Compounding Pharmacy, Additional Compound­ ing Area Relocation 3,075 per application
  ⟨.statement, "", .yes, .no, "(29) Sterile Compounding Pharmacy, Additional Compound­ ing Area Relocation 3,075 per application", [], (.fact "(29) Sterile Compounding Pharmacy, Additional Compound­ ing Area Relocation 3,075 per application"), .nonoperative, 286964⟩,
  -- (30) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renovation/Expansion 3,025 per application
  ⟨.statement, "", .yes, .no, "(30) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renovation/Expansion 3,025 per application", [], (.fact "(30) Sterile Compounding Pharmacy, Additional Compound­ ing Area Renovation/Expansion 3,025 per application"), .nonoperative, 286965⟩,
  -- (31) Non-resident Sterile Compounding Pharmacy License 1,825 per application
  ⟨.statement, "", .yes, .no, "(31) Non-resident Sterile Compounding Pharmacy License 1,825 per application", [], (.fact "(31) Non-resident Sterile Compounding Pharmacy License 1,825 per application"), .nonoperative, 286966⟩,
  -- (32) Non-resident Sterile Compounding Pharmacy Renewal 1,525 annual
  ⟨.statement, "", .yes, .no, "(32) Non-resident Sterile Compounding Pharmacy Renewal 1,525 annual", [], (.fact "(32) Non-resident Sterile Compounding Pharmacy Renewal 1,525 annual"), .nonoperative, 286967⟩,
  -- (33) Non-resident Sterile Compounding Pharmacy Relocation 375 per application
  ⟨.statement, "", .yes, .no, "(33) Non-resident Sterile Compounding Pharmacy Relocation 375 per application", [], (.fact "(33) Non-resident Sterile Compounding Pharmacy Relocation 375 per application"), .nonoperative, 286968⟩,
  -- (34) Non-resident Sterile Compounding Pharmacy Renovation/ Expansion 325 per application
  ⟨.statement, "", .yes, .no, "(34) Non-resident Sterile Compounding Pharmacy Renovation/ Expansion 325 per application", [], (.fact "(34) Non-resident Sterile Compounding Pharmacy Renovation/ Expansion 325 per application"), .nonoperative, 286969⟩,
  -- (35) Institutional Sterile Compounding Pharmacy License 4,525 per application
  ⟨.statement, "", .yes, .no, "(35) Institutional Sterile Compounding Pharmacy License 4,525 per application", [], (.fact "(35) Institutional Sterile Compounding Pharmacy License 4,525 per application"), .nonoperative, 286970⟩,
  -- (36) Institutional Sterile Compounding Pharmacy Renewal 4,225 annual
  ⟨.statement, "", .yes, .no, "(36) Institutional Sterile Compounding Pharmacy Renewal 4,225 annual", [], (.fact "(36) Institutional Sterile Compounding Pharmacy Renewal 4,225 annual"), .nonoperative, 286971⟩,
  -- (37) Institutional Sterile Compounding Pharmacy Relocation 3,075 per application
  ⟨.statement, "", .yes, .no, "(37) Institutional Sterile Compounding Pharmacy Relocation 3,075 per application", [], (.fact "(37) Institutional Sterile Compounding Pharmacy Relocation 3,075 per application"), .nonoperative, 286972⟩,
  -- (38) Institutional Sterile Compounding Pharmacy Renovation/ Expansion 3,025 per application
  ⟨.statement, "", .yes, .no, "(38) Institutional Sterile Compounding Pharmacy Renovation/ Expansion 3,025 per application", [], (.fact "(38) Institutional Sterile Compounding Pharmacy Renovation/ Expansion 3,025 per application"), .nonoperative, 286973⟩,
  -- (39) Institutional Sterile Compounding Pharmacy, Additional Compounding Area License 4,475 per application
  ⟨.statement, "", .yes, .no, "(39) Institutional Sterile Compounding Pharmacy, Additional Compounding Area License 4,475 per application", [], (.fact "(39) Institutional Sterile Compounding Pharmacy, Additional Compounding Area License 4,475 per application"), .nonoperative, 286974⟩,
  -- (40) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renewal 4,225 annual
  ⟨.statement, "", .yes, .no, "(40) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renewal 4,225 annual", [], (.fact "(40) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renewal 4,225 annual"), .nonoperative, 286975⟩,
  -- (41) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Relocation 3,075 per application
  ⟨.statement, "", .yes, .no, "(41) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Relocation 3,075 per application", [], (.fact "(41) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Relocation 3,075 per application"), .nonoperative, 286976⟩,
  -- (42) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renovation/Expansion 3,025 per application
  ⟨.statement, "", .yes, .no, "(42) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renovation/Expansion 3,025 per application", [], (.fact "(42) Institutional Sterile Compounding Pharmacy, Additional Compounding Area Renovation/Expansion 3,025 per application"), .nonoperative, 286977⟩,
  -- (43) Change of Manager of Record or Pharmacist in Charge 525 per application 248 Board of State Examiners of Plumbers and Gas Fitters Master Plumber
  ⟨.statement, "", .yes, .no, "(43) Change of Manager of Record or Pharmacist in Charge 525 per application 248 Board of State Examiners of Plumbers and Gas Fitters Master Plumber", [], (.fact "(43) Change of Manager of Record or Pharmacist in Charge 525 per application 248 Board of State Examiners of Plumbers and Gas Fitters Master Plumber"), .nonoperative, 286978⟩
]
def art16013p21 : Array Rule := #[
  -- (1) Master Plumber License - Application $31 per application
  ⟨.statement, "", .yes, .no, "(1) Master Plumber License - Application $31 per application", [], (.fact "(1) Master Plumber License - Application $31 per application"), .nonoperative, 286979⟩,
  -- (2) Master Plumber License - Original 78 per license
  ⟨.statement, "", .yes, .no, "(2) Master Plumber License - Original 78 per license", [], (.fact "(2) Master Plumber License - Original 78 per license"), .nonoperative, 286980⟩,
  -- (3) Master Plumber License - Renewal 78 biennial
  ⟨.statement, "", .yes, .no, "(3) Master Plumber License - Renewal 78 biennial", [], (.fact "(3) Master Plumber License - Renewal 78 biennial"), .nonoperative, 286981⟩,
  -- (4) Journeyman Plumber License - Application 31 per application
  ⟨.statement, "", .yes, .no, "(4) Journeyman Plumber License - Application 31 per application", [], (.fact "(4) Journeyman Plumber License - Application 31 per application"), .nonoperative, 286982⟩,
  -- (5) Journeyman Plumber License - Original 52 per license
  ⟨.statement, "", .yes, .no, "(5) Journeyman Plumber License - Original 52 per license", [], (.fact "(5) Journeyman Plumber License - Original 52 per license"), .nonoperative, 286983⟩,
  -- (6) Journeyman Plumber License - Renewal 52 biennial
  ⟨.statement, "", .yes, .no, "(6) Journeyman Plumber License - Renewal 52 biennial", [], (.fact "(6) Journeyman Plumber License - Renewal 52 biennial"), .nonoperative, 286984⟩,
  -- (7) Apprentice Plumber - Certificate 14 per certificate
  ⟨.statement, "", .yes, .no, "(7) Apprentice Plumber - Certificate 14 per certificate", [], (.fact "(7) Apprentice Plumber - Certificate 14 per certificate"), .nonoperative, 286985⟩,
  -- (8) Apprentice Plumber - Renewal 40 biennial
  ⟨.statement, "", .yes, .no, "(8) Apprentice Plumber - Renewal 40 biennial", [], (.fact "(8) Apprentice Plumber - Renewal 40 biennial"), .nonoperative, 286986⟩,
  -- (9) Plumbing Corporation - Certificate 225 per certificate
  ⟨.statement, "", .yes, .no, "(9) Plumbing Corporation - Certificate 225 per certificate", [], (.fact "(9) Plumbing Corporation - Certificate 225 per certificate"), .nonoperative, 286987⟩,
  -- (10) Plumbing Corporation - Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(10) Plumbing Corporation - Renewal 225 biennial", [], (.fact "(10) Plumbing Corporation - Renewal 225 biennial"), .nonoperative, 286988⟩,
  -- (11) Plumbing Partnership - Certificate 225 per certificate
  ⟨.statement, "", .yes, .no, "(11) Plumbing Partnership - Certificate 225 per certificate", [], (.fact "(11) Plumbing Partnership - Certificate 225 per certificate"), .nonoperative, 286989⟩,
  -- (12) Plumbing Partnership - Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(12) Plumbing Partnership - Renewal 225 biennial", [], (.fact "(12) Plumbing Partnership - Renewal 225 biennial"), .nonoperative, 286990⟩,
  -- (13) Master Gas Fitter - Application 31 per application
  ⟨.statement, "", .yes, .no, "(13) Master Gas Fitter - Application 31 per application", [], (.fact "(13) Master Gas Fitter - Application 31 per application"), .nonoperative, 286991⟩,
  -- (14) Master Gas Fitter - Original $97 per license
  ⟨.statement, "", .yes, .no, "(14) Master Gas Fitter - Original $97 per license", [], (.fact "(14) Master Gas Fitter - Original $97 per license"), .nonoperative, 286992⟩,
  -- (15) Master Gas Fitter - Renewal 97 biennial
  ⟨.statement, "", .yes, .no, "(15) Master Gas Fitter - Renewal 97 biennial", [], (.fact "(15) Master Gas Fitter - Renewal 97 biennial"), .nonoperative, 286993⟩,
  -- (16) Journeyman Gas Fitter - Application 31 per application
  ⟨.statement, "", .yes, .no, "(16) Journeyman Gas Fitter - Application 31 per application", [], (.fact "(16) Journeyman Gas Fitter - Application 31 per application"), .nonoperative, 286994⟩,
  -- (17) Journeyman Gas Fitter - Original 52 per license
  ⟨.statement, "", .yes, .no, "(17) Journeyman Gas Fitter - Original 52 per license", [], (.fact "(17) Journeyman Gas Fitter - Original 52 per license"), .nonoperative, 286995⟩,
  -- (18) Journeyman Gas Fitter - Renewal 52 biennial
  ⟨.statement, "", .yes, .no, "(18) Journeyman Gas Fitter - Renewal 52 biennial", [], (.fact "(18) Journeyman Gas Fitter - Renewal 52 biennial"), .nonoperative, 286996⟩,
  -- (19) Apprentice Gas Fitter - Certificate 9 per certificate
  ⟨.statement, "", .yes, .no, "(19) Apprentice Gas Fitter - Certificate 9 per certificate", [], (.fact "(19) Apprentice Gas Fitter - Certificate 9 per certificate"), .nonoperative, 286997⟩,
  -- (20) Apprentice Gas Fitter - Renewal 40 biennial
  ⟨.statement, "", .yes, .no, "(20) Apprentice Gas Fitter - Renewal 40 biennial", [], (.fact "(20) Apprentice Gas Fitter - Renewal 40 biennial"), .nonoperative, 286998⟩,
  -- (21) Undiluted Liquified Petroleum Installer - Application 31 per application
  ⟨.statement, "", .yes, .no, "(21) Undiluted Liquified Petroleum Installer - Application 31 per application", [], (.fact "(21) Undiluted Liquified Petroleum Installer - Application 31 per application"), .nonoperative, 286999⟩,
  -- (22) Undiluted Liquified Petroleum Installer - Original 52 per license
  ⟨.statement, "", .yes, .no, "(22) Undiluted Liquified Petroleum Installer - Original 52 per license", [], (.fact "(22) Undiluted Liquified Petroleum Installer - Original 52 per license"), .nonoperative, 287000⟩,
  -- (23) Undiluted Liquified Petroleum Installer - Renewal 66 biennial
  ⟨.statement, "", .yes, .no, "(23) Undiluted Liquified Petroleum Installer - Renewal 66 biennial", [], (.fact "(23) Undiluted Liquified Petroleum Installer - Renewal 66 biennial"), .nonoperative, 287001⟩,
  -- (24) Limited Undiluted Liquified Petroleum Installer ­ Application 66 per application
  ⟨.statement, "", .yes, .no, "(24) Limited Undiluted Liquified Petroleum Installer ­ Application 66 per application", [], (.fact "(24) Limited Undiluted Liquified Petroleum Installer ­ Application 66 per application"), .nonoperative, 287002⟩
]
def art16013p22 : Array Rule := #[
  -- (25) Limited Undiluted Liquified Petroleum Installer - Original 52 per license
  ⟨.statement, "", .yes, .no, "(25) Limited Undiluted Liquified Petroleum Installer - Original 52 per license", [], (.fact "(25) Limited Undiluted Liquified Petroleum Installer - Original 52 per license"), .nonoperative, 287003⟩,
  -- (26) Limited Undiluted Liquified Petroleum Installer - Renewal 52 biennial
  ⟨.statement, "", .yes, .no, "(26) Limited Undiluted Liquified Petroleum Installer - Renewal 52 biennial", [], (.fact "(26) Limited Undiluted Liquified Petroleum Installer - Renewal 52 biennial"), .nonoperative, 287004⟩,
  -- (27) Gasfitting Corporation - Application/Original 225 per application
  ⟨.statement, "", .yes, .no, "(27) Gasfitting Corporation - Application/Original 225 per application", [], (.fact "(27) Gasfitting Corporation - Application/Original 225 per application"), .nonoperative, 287005⟩,
  -- (28) Gasfitting Corporation - Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(28) Gasfitting Corporation - Renewal 225 biennial", [], (.fact "(28) Gasfitting Corporation - Renewal 225 biennial"), .nonoperative, 287006⟩,
  -- (29) Gasfitting Partnership - Application/Original 225 per application
  ⟨.statement, "", .yes, .no, "(29) Gasfitting Partnership - Application/Original 225 per application", [], (.fact "(29) Gasfitting Partnership - Application/Original 225 per application"), .nonoperative, 287007⟩,
  -- (30) Gasfitting Partnership - Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(30) Gasfitting Partnership - Renewal 225 biennial", [], (.fact "(30) Gasfitting Partnership - Renewal 225 biennial"), .nonoperative, 287008⟩,
  -- (31) Appeal of Inspector’s Decision 86 per application
  ⟨.statement, "", .yes, .no, "(31) Appeal of Inspector’s Decision 86 per application", [], (.fact "(31) Appeal of Inspector’s Decision 86 per application"), .nonoperative, 287009⟩,
  -- (32) Roofer Renewal 40 biennial (33) Initial Manufacturer’s Approval 75 per application
  ⟨.statement, "", .yes, .no, "(32) Roofer Renewal 40 biennial (33) Initial Manufacturer’s Approval 75 per application", [], (.fact "(32) Roofer Renewal 40 biennial (33) Initial Manufacturer’s Approval 75 per application"), .nonoperative, 287010⟩,
  -- (34) Manufacturers Extended Approval 150 per application
  ⟨.statement, "", .yes, .no, "(34) Manufacturers Extended Approval 150 per application", [], (.fact "(34) Manufacturers Extended Approval 150 per application"), .nonoperative, 287011⟩,
  -- (35) Variance Request 86 per application
  ⟨.statement, "", .yes, .no, "(35) Variance Request 86 per application", [], (.fact "(35) Variance Request 86 per application"), .nonoperative, 287012⟩,
  -- (36) Review of Elevated Plans 86 per application
  ⟨.statement, "", .yes, .no, "(36) Review of Elevated Plans 86 per application", [], (.fact "(36) Review of Elevated Plans 86 per application"), .nonoperative, 287013⟩,
  -- (37) Dual Fuel Review 86 per application
  ⟨.statement, "", .yes, .no, "(37) Dual Fuel Review 86 per application", [], (.fact "(37) Dual Fuel Review 86 per application"), .nonoperative, 287014⟩,
  -- (38) Re-examination (all type classes) 31 per examination 249 Board of Registration in Podiatry
  ⟨.statement, "", .yes, .no, "(38) Re-examination (all type classes) 31 per examination 249 Board of Registration in Podiatry", [], (.fact "(38) Re-examination (all type classes) 31 per examination 249 Board of Registration in Podiatry"), .nonoperative, 287015⟩,
  -- (1) Podiatrist License - Application, Original and Renewal $86 annual
  ⟨.statement, "", .yes, .no, "(1) Podiatrist License - Application, Original and Renewal $86 annual", [], (.fact "(1) Podiatrist License - Application, Original and Renewal $86 annual"), .nonoperative, 287016⟩,
  -- (2) Podiatrist License - Limited 44 per license 250 Board of Registration of Professional Engineers and Land Surveyors
  ⟨.statement, "", .yes, .no, "(2) Podiatrist License - Limited 44 per license 250 Board of Registration of Professional Engineers and Land Surveyors", [], (.fact "(2) Podiatrist License - Limited 44 per license 250 Board of Registration of Professional Engineers and Land Surveyors"), .nonoperative, 287017⟩,
  -- (1) Professional Engineers - Application $82 per application
  ⟨.statement, "", .yes, .no, "(1) Professional Engineers - Application $82 per application", [], (.fact "(1) Professional Engineers - Application $82 per application"), .nonoperative, 287018⟩,
  -- (2) Professional Engineers - Original 150 per license
  ⟨.statement, "", .yes, .no, "(2) Professional Engineers - Original 150 per license", [], (.fact "(2) Professional Engineers - Original 150 per license"), .nonoperative, 287019⟩,
  -- (3) Professional Engineers - Renewal 150 biennial
  ⟨.statement, "", .yes, .no, "(3) Professional Engineers - Renewal 150 biennial", [], (.fact "(3) Professional Engineers - Renewal 150 biennial"), .nonoperative, 287020⟩,
  -- (4) Professional Engineers - Reinstatement 216 per application
  ⟨.statement, "", .yes, .no, "(4) Professional Engineers - Reinstatement 216 per application", [], (.fact "(4) Professional Engineers - Reinstatement 216 per application"), .nonoperative, 287021⟩,
  -- (5) Engineer in Training - Application 54 per application
  ⟨.statement, "", .yes, .no, "(5) Engineer in Training - Application 54 per application", [], (.fact "(5) Engineer in Training - Application 54 per application"), .nonoperative, 287022⟩,
  -- (6) Engineer in Training - Original 42 per certificate
  ⟨.statement, "", .yes, .no, "(6) Engineer in Training - Original 42 per certificate", [], (.fact "(6) Engineer in Training - Original 42 per certificate"), .nonoperative, 287023⟩,
  -- (7) Land Surveyor - Application 68 per application
  ⟨.statement, "", .yes, .no, "(7) Land Surveyor - Application 68 per application", [], (.fact "(7) Land Surveyor - Application 68 per application"), .nonoperative, 287024⟩,
  -- (8) Land Surveyor - Original 150 per license
  ⟨.statement, "", .yes, .no, "(8) Land Surveyor - Original 150 per license", [], (.fact "(8) Land Surveyor - Original 150 per license"), .nonoperative, 287025⟩,
  -- (9) Land Surveyor - Renewal 150 biennial
  ⟨.statement, "", .yes, .no, "(9) Land Surveyor - Renewal 150 biennial", [], (.fact "(9) Land Surveyor - Renewal 150 biennial"), .nonoperative, 287026⟩
]
def art16013p23 : Array Rule := #[
  -- (10) Land Surveyor - Reinstatement 216 per application
  ⟨.statement, "", .yes, .no, "(10) Land Surveyor - Reinstatement 216 per application", [], (.fact "(10) Land Surveyor - Reinstatement 216 per application"), .nonoperative, 287027⟩,
  -- (11) Land Surveyor in Training - Application 54 per application
  ⟨.statement, "", .yes, .no, "(11) Land Surveyor in Training - Application 54 per application", [], (.fact "(11) Land Surveyor in Training - Application 54 per application"), .nonoperative, 287028⟩,
  -- (12) Land Surveyor in Training - Original 42 per certificate 251 Board of Registration of Psychologists
  ⟨.statement, "", .yes, .no, "(12) Land Surveyor in Training - Original 42 per certificate 251 Board of Registration of Psychologists", [], (.fact "(12) Land Surveyor in Training - Original 42 per certificate 251 Board of Registration of Psychologists"), .nonoperative, 287029⟩,
  -- (1) Initial Application $150 per application
  ⟨.statement, "", .yes, .no, "(1) Initial Application $150 per application", [], (.fact "(1) Initial Application $150 per application"), .nonoperative, 287030⟩,
  -- (2) Initial License 270 per license
  ⟨.statement, "", .yes, .no, "(2) Initial License 270 per license", [], (.fact "(2) Initial License 270 per license"), .nonoperative, 287031⟩,
  -- (3) Renewal 270 biennial (4) Health Service Provider Fee 225 per application 252 Board of Public Accountancy
  ⟨.statement, "", .yes, .no, "(3) Renewal 270 biennial (4) Health Service Provider Fee 225 per application 252 Board of Public Accountancy", [], (.fact "(3) Renewal 270 biennial (4) Health Service Provider Fee 225 per application 252 Board of Public Accountancy"), .nonoperative, 287032⟩,
  -- (1) CPA Exam Withdrawal Fee (Board Approved) $66 per exam
  ⟨.statement, "", .yes, .no, "(1) CPA Exam Withdrawal Fee (Board Approved) $66 per exam", [], (.fact "(1) CPA Exam Withdrawal Fee (Board Approved) $66 per exam"), .nonoperative, 287033⟩,
  -- (2) CPA Exam - Out of State Proctor Fees 66 per exam
  ⟨.statement, "", .yes, .no, "(2) CPA Exam - Out of State Proctor Fees 66 per exam", [], (.fact "(2) CPA Exam - Out of State Proctor Fees 66 per exam"), .nonoperative, 287034⟩,
  -- (3) Certified Public Accountant - Application/Original 175 per application
  ⟨.statement, "", .yes, .no, "(3) Certified Public Accountant - Application/Original 175 per application", [], (.fact "(3) Certified Public Accountant - Application/Original 175 per application"), .nonoperative, 287035⟩,
  -- (4) Certified Public Accountant - Renewal 161 biennial
  ⟨.statement, "", .yes, .no, "(4) Certified Public Accountant - Renewal 161 biennial", [], (.fact "(4) Certified Public Accountant - Renewal 161 biennial"), .nonoperative, 287036⟩,
  -- (5) CPA - Additional Reciprocity Charge $324 per application
  ⟨.statement, "", .yes, .no, "(5) CPA - Additional Reciprocity Charge $324 per application", [], (.fact "(5) CPA - Additional Reciprocity Charge $324 per application"), .nonoperative, 287037⟩,
  -- (6) CPA Partnership and Corporation Registration-Original 351 per license
  ⟨.statement, "", .yes, .no, "(6) CPA Partnership and Corporation Registration-Original 351 per license", [], (.fact "(6) CPA Partnership and Corporation Registration-Original 351 per license"), .nonoperative, 287038⟩,
  -- (7) CPA Partnership and Corporation Registration-Renewal 324 biennial
  ⟨.statement, "", .yes, .no, "(7) CPA Partnership and Corporation Registration-Renewal 324 biennial", [], (.fact "(7) CPA Partnership and Corporation Registration-Renewal 324 biennial"), .nonoperative, 287039⟩,
  -- (8) Public Accountant - Application/Original 175 per application
  ⟨.statement, "", .yes, .no, "(8) Public Accountant - Application/Original 175 per application", [], (.fact "(8) Public Accountant - Application/Original 175 per application"), .nonoperative, 287040⟩,
  -- (9) Public Accountant - Renewal 161 biennial
  ⟨.statement, "", .yes, .no, "(9) Public Accountant - Renewal 161 biennial", [], (.fact "(9) Public Accountant - Renewal 161 biennial"), .nonoperative, 287041⟩,
  -- (10) Public Acct. Partnership & Corp.
  ⟨.statement, "", .yes, .no, "(10) Public Acct. Partnership & Corp.", [], (.fact "(10) Public Acct. Partnership & Corp."), .nonoperative, 287042⟩,
  -- Registration - Original 351 per license
  ⟨.statement, "", .yes, .no, "Registration - Original 351 per license", [], (.fact "Registration - Original 351 per license"), .nonoperative, 287043⟩,
  -- (11) Public Acct. Partnership & Corp.
  ⟨.statement, "", .yes, .no, "(11) Public Acct. Partnership & Corp.", [], (.fact "(11) Public Acct. Partnership & Corp."), .nonoperative, 287044⟩,
  -- Registration - Renewal 324 biennial
  ⟨.statement, "", .yes, .no, "Registration - Renewal 324 biennial", [], (.fact "Registration - Renewal 324 biennial"), .nonoperative, 287045⟩,
  -- (12) CPA Examination Fee 40 per examination
  ⟨.statement, "", .yes, .no, "(12) CPA Examination Fee 40 per examination", [], (.fact "(12) CPA Examination Fee 40 per examination"), .nonoperative, 287046⟩,
  -- (13) CPA Re-examination Fee 52 per examination 253 Board of Registration of Radio and Television Technicians
  ⟨.statement, "", .yes, .no, "(13) CPA Re-examination Fee 52 per examination 253 Board of Registration of Radio and Television Technicians", [], (.fact "(13) CPA Re-examination Fee 52 per examination 253 Board of Registration of Radio and Television Technicians"), .nonoperative, 287047⟩,
  -- (1) Master Technician License - Appl., Original and Renewal $31 annual
  ⟨.statement, "", .yes, .no, "(1) Master Technician License - Appl., Original and Renewal $31 annual", [], (.fact "(1) Master Technician License - Appl., Original and Renewal $31 annual"), .nonoperative, 287048⟩,
  -- (2) Technician License - Appl., Original and Renewal 20 annual
  ⟨.statement, "", .yes, .no, "(2) Technician License - Appl., Original and Renewal 20 annual", [], (.fact "(2) Technician License - Appl., Original and Renewal 20 annual"), .nonoperative, 287049⟩,
  -- (3) Learner's Permit 16 per 3 years 254 Board of Registration of Real Estate Brokers and Salesmen
  ⟨.statement, "", .yes, .no, "(3) Learner's Permit 16 per 3 years 254 Board of Registration of Real Estate Brokers and Salesmen", [], (.fact "(3) Learner's Permit 16 per 3 years 254 Board of Registration of Real Estate Brokers and Salesmen"), .nonoperative, 287050⟩
]
def art16013p24 : Array Rule := #[
  -- (1) Real Estate Salesman License - Application $31 per application
  ⟨.statement, "", .yes, .no, "(1) Real Estate Salesman License - Application $31 per application", [], (.fact "(1) Real Estate Salesman License - Application $31 per application"), .nonoperative, 287051⟩,
  -- (2) Real Estate Salesman License - Original 78 *per license
  ⟨.statement, "", .yes, .no, "(2) Real Estate Salesman License - Original 78 *per license", [], (.fact "(2) Real Estate Salesman License - Original 78 *per license"), .nonoperative, 287052⟩,
  -- (3) Real Estate Salesman License - Renewal (Active&Inactive) 78 *biennial
  ⟨.statement, "", .yes, .no, "(3) Real Estate Salesman License - Renewal (Active&Inactive) 78 *biennial", [], (.fact "(3) Real Estate Salesman License - Renewal (Active&Inactive) 78 *biennial"), .nonoperative, 287053⟩,
  -- (4) Real Estate Broker, Corporate/Partnership License - Appl.
  ⟨.statement, "", .yes, .no, "(4) Real Estate Broker, Corporate/Partnership License - Appl.", [], (.fact "(4) Real Estate Broker, Corporate/Partnership License - Appl."), .nonoperative, 287054⟩,
  -- 52 per application (5) Real Estate Brokers License - Original 117 *per license
  ⟨.statement, "", .yes, .no, "52 per application (5) Real Estate Brokers License - Original 117 *per license", [], (.fact "52 per application (5) Real Estate Brokers License - Original 117 *per license"), .nonoperative, 287055⟩,
  -- (6) Real Estate Brokers License - Renewal (Active & Inactive) 117 *biennial
  ⟨.statement, "", .yes, .no, "(6) Real Estate Brokers License - Renewal (Active & Inactive) 117 *biennial", [], (.fact "(6) Real Estate Brokers License - Renewal (Active & Inactive) 117 *biennial"), .nonoperative, 287056⟩,
  -- (7) Corporate/Partnership License - Orig., Temporary and Renewal 196 *biennial
  ⟨.statement, "", .yes, .no, "(7) Corporate/Partnership License - Orig., Temporary and Renewal 196 *biennial", [], (.fact "(7) Corporate/Partnership License - Orig., Temporary and Renewal 196 *biennial"), .nonoperative, 287057⟩,
  -- (8) Real Estate Promotions Out of State - Original 675 per license
  ⟨.statement, "", .yes, .no, "(8) Real Estate Promotions Out of State - Original 675 per license", [], (.fact "(8) Real Estate Promotions Out of State - Original 675 per license"), .nonoperative, 287058⟩,
  -- (9) Real Estate Promotions Out of State- Renewal 675 annual
  ⟨.statement, "", .yes, .no, "(9) Real Estate Promotions Out of State- Renewal 675 annual", [], (.fact "(9) Real Estate Promotions Out of State- Renewal 675 annual"), .nonoperative, 287059⟩,
  -- (10) Real Estate Schools - Application 62 per application
  ⟨.statement, "", .yes, .no, "(10) Real Estate Schools - Application 62 per application", [], (.fact "(10) Real Estate Schools - Application 62 per application"), .nonoperative, 287060⟩,
  -- (11) Real Estate Schools - Original 264 per license
  ⟨.statement, "", .yes, .no, "(11) Real Estate Schools - Original 264 per license", [], (.fact "(11) Real Estate Schools - Original 264 per license"), .nonoperative, 287061⟩,
  -- (12) Real Estate Schools - Renewal 264 biennial
  ⟨.statement, "", .yes, .no, "(12) Real Estate Schools - Renewal 264 biennial", [], (.fact "(12) Real Estate Schools - Renewal 264 biennial"), .nonoperative, 287062⟩,
  -- (13) Real Estate Schools - Branch - Original and Renewal 147 biennial * In addition to the fees above, the Commonwealth is required to collect $25 per salesman, broker and partnership/corporation license on behalf of the Department of Public Health for its lead paint education program.
  ⟨.duty, "Real Estate Schools - Branch - Original and Renewal 147 biennial * In addition to the fees above, the Commonwealth", .yes, .no, "collect $25 per salesman, broker and partnership/corporation license on behalf of the Department of Public Health for its lead paint education program", [], (.fact "collect $25 per salesman, broker and partnership/corporation license on behalf of the Department of Public Health for its lead paint education program"), .review, 287063⟩,
  -- 256 Board of Registration in Veterinary Medicine
  ⟨.statement, "", .yes, .no, "256 Board of Registration in Veterinary Medicine", [], (.fact "256 Board of Registration in Veterinary Medicine"), .nonoperative, 287064⟩,
  -- (1) Application $117 per application
  ⟨.statement, "", .yes, .no, "(1) Application $117 per application", [], (.fact "(1) Application $117 per application"), .nonoperative, 287065⟩,
  -- (2) Veterinary License - Original 71 per license
  ⟨.statement, "", .yes, .no, "(2) Veterinary License - Original 71 per license", [], (.fact "(2) Veterinary License - Original 71 per license"), .nonoperative, 287066⟩,
  -- (3) Veterinary License - Renewal 125 annual
  ⟨.statement, "", .yes, .no, "(3) Veterinary License - Renewal 125 annual", [], (.fact "(3) Veterinary License - Renewal 125 annual"), .nonoperative, 287067⟩,
  -- (4) Jurisprudence Examination Fee 155 per examination 258 Board of Registration of Social Workers
  ⟨.statement, "", .yes, .no, "(4) Jurisprudence Examination Fee 155 per examination 258 Board of Registration of Social Workers", [], (.fact "(4) Jurisprudence Examination Fee 155 per examination 258 Board of Registration of Social Workers"), .nonoperative, 287068⟩,
  -- (1) Licensed Independent Clinical Social Worker-Application $68 per application
  ⟨.statement, "", .yes, .no, "(1) Licensed Independent Clinical Social Worker-Application $68 per application", [], (.fact "(1) Licensed Independent Clinical Social Worker-Application $68 per application"), .nonoperative, 287069⟩,
  -- (2) Licensed Independent Clinical Social Worker - Original 82 per license
  ⟨.statement, "", .yes, .no, "(2) Licensed Independent Clinical Social Worker - Original 82 per license", [], (.fact "(2) Licensed Independent Clinical Social Worker - Original 82 per license"), .nonoperative, 287070⟩,
  -- (3) Licensed Independent Clinical Social Worker - Renewal 82 biennial
  ⟨.statement, "", .yes, .no, "(3) Licensed Independent Clinical Social Worker - Renewal 82 biennial", [], (.fact "(3) Licensed Independent Clinical Social Worker - Renewal 82 biennial"), .nonoperative, 287071⟩,
  -- (4) Licensed Social Worker - Application 68 per application
  ⟨.statement, "", .yes, .no, "(4) Licensed Social Worker - Application 68 per application", [], (.fact "(4) Licensed Social Worker - Application 68 per application"), .nonoperative, 287072⟩,
  -- (5) Licensed Social Worker - Original 54 per license
  ⟨.statement, "", .yes, .no, "(5) Licensed Social Worker - Original 54 per license", [], (.fact "(5) Licensed Social Worker - Original 54 per license"), .nonoperative, 287073⟩,
  -- (6) Licensed Social Worker - Renewal 54 biennial
  ⟨.statement, "", .yes, .no, "(6) Licensed Social Worker - Renewal 54 biennial", [], (.fact "(6) Licensed Social Worker - Renewal 54 biennial"), .nonoperative, 287074⟩
]
def art16013p25 : Array Rule := #[
  -- (7) Licensed Certified Social Worker - Application 68 per application
  ⟨.statement, "", .yes, .no, "(7) Licensed Certified Social Worker - Application 68 per application", [], (.fact "(7) Licensed Certified Social Worker - Application 68 per application"), .nonoperative, 287075⟩,
  -- (8) Licensed Certified Social Worker - Original 68 per license
  ⟨.statement, "", .yes, .no, "(8) Licensed Certified Social Worker - Original 68 per license", [], (.fact "(8) Licensed Certified Social Worker - Original 68 per license"), .nonoperative, 287076⟩,
  -- (9) Licensed Certified Social Worker - Renewal $68 biennial
  ⟨.statement, "", .yes, .no, "(9) Licensed Certified Social Worker - Renewal $68 biennial", [], (.fact "(9) Licensed Certified Social Worker - Renewal $68 biennial"), .nonoperative, 287077⟩,
  -- (10) Licensed Social Work Associate - Application 68 per application
  ⟨.statement, "", .yes, .no, "(10) Licensed Social Work Associate - Application 68 per application", [], (.fact "(10) Licensed Social Work Associate - Application 68 per application"), .nonoperative, 287078⟩,
  -- (11) Licensed Social Work Associate - Original 42 per license
  ⟨.statement, "", .yes, .no, "(11) Licensed Social Work Associate - Original 42 per license", [], (.fact "(11) Licensed Social Work Associate - Original 42 per license"), .nonoperative, 287079⟩,
  -- (12) Licensed Social Work Associate - Renewal 42 biennial
  ⟨.statement, "", .yes, .no, "(12) Licensed Social Work Associate - Renewal 42 biennial", [], (.fact "(12) Licensed Social Work Associate - Renewal 42 biennial"), .nonoperative, 287080⟩,
  -- (13) Licensed Independent Clinical Social Worker Reciprocity 162 per application
  ⟨.statement, "", .yes, .no, "(13) Licensed Independent Clinical Social Worker Reciprocity 162 per application", [], (.fact "(13) Licensed Independent Clinical Social Worker Reciprocity 162 per application"), .nonoperative, 287081⟩,
  -- (14) Licensed Certified Social Worker - Reciprocity 136 per application
  ⟨.statement, "", .yes, .no, "(14) Licensed Certified Social Worker - Reciprocity 136 per application", [], (.fact "(14) Licensed Certified Social Worker - Reciprocity 136 per application"), .nonoperative, 287082⟩,
  -- (15) Licensed Social Worker - Reciprocity 108 per application
  ⟨.statement, "", .yes, .no, "(15) Licensed Social Worker - Reciprocity 108 per application", [], (.fact "(15) Licensed Social Worker - Reciprocity 108 per application"), .nonoperative, 287083⟩,
  -- (16) Licensed Social Work Associate - Reciprocity 82 per application 259 Board of Registration of Allied Health Professions
  ⟨.statement, "", .yes, .no, "(16) Licensed Social Work Associate - Reciprocity 82 per application 259 Board of Registration of Allied Health Professions", [], (.fact "(16) Licensed Social Work Associate - Reciprocity 82 per application 259 Board of Registration of Allied Health Professions"), .nonoperative, 287084⟩,
  -- (1) Physical Therapist License - Application/Original $100 per application
  ⟨.statement, "", .yes, .no, "(1) Physical Therapist License - Application/Original $100 per application", [], (.fact "(1) Physical Therapist License - Application/Original $100 per application"), .nonoperative, 287085⟩,
  -- (2) Physical Therapist License - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(2) Physical Therapist License - Renewal 100 biennial", [], (.fact "(2) Physical Therapist License - Renewal 100 biennial"), .nonoperative, 287086⟩,
  -- (3) Physical Therapist Assistant License - Application/Original 100 per application
  ⟨.statement, "", .yes, .no, "(3) Physical Therapist Assistant License - Application/Original 100 per application", [], (.fact "(3) Physical Therapist Assistant License - Application/Original 100 per application"), .nonoperative, 287087⟩,
  -- (4) Physical Therapist Assistant License - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(4) Physical Therapist Assistant License - Renewal 100 biennial", [], (.fact "(4) Physical Therapist Assistant License - Renewal 100 biennial"), .nonoperative, 287088⟩,
  -- (5) Occupational Therapist License - Application/Original 100 per application
  ⟨.statement, "", .yes, .no, "(5) Occupational Therapist License - Application/Original 100 per application", [], (.fact "(5) Occupational Therapist License - Application/Original 100 per application"), .nonoperative, 287089⟩,
  -- (6) Occupational Therapist License - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(6) Occupational Therapist License - Renewal 100 biennial", [], (.fact "(6) Occupational Therapist License - Renewal 100 biennial"), .nonoperative, 287090⟩,
  -- (7) Occupational Therapist Assistant License - Appl./Original 100 per application
  ⟨.statement, "", .yes, .no, "(7) Occupational Therapist Assistant License - Appl./Original 100 per application", [], (.fact "(7) Occupational Therapist Assistant License - Appl./Original 100 per application"), .nonoperative, 287091⟩,
  -- (8) Occupational Therapist Assistant License - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(8) Occupational Therapist Assistant License - Renewal 100 biennial", [], (.fact "(8) Occupational Therapist Assistant License - Renewal 100 biennial"), .nonoperative, 287092⟩,
  -- (9) Athletic Trainers License - Application/Original 100 per application
  ⟨.statement, "", .yes, .no, "(9) Athletic Trainers License - Application/Original 100 per application", [], (.fact "(9) Athletic Trainers License - Application/Original 100 per application"), .nonoperative, 287093⟩,
  -- (10) Athletic Trainers License - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(10) Athletic Trainers License - Renewal 100 biennial", [], (.fact "(10) Athletic Trainers License - Renewal 100 biennial"), .nonoperative, 287094⟩,
  -- (11) Temporary License (all type classes except PT, PTA) 28 per license
  ⟨.statement, "", .yes, .no, "(11) Temporary License (all type classes except PT, PTA) 28 per license", [], (.fact "(11) Temporary License (all type classes except PT, PTA) 28 per license"), .nonoperative, 287095⟩,
  -- (12) Endorsement - All type classes 68 per application
  ⟨.statement, "", .yes, .no, "(12) Endorsement - All type classes 68 per application", [], (.fact "(12) Endorsement - All type classes 68 per application"), .nonoperative, 287096⟩,
  -- (13) Allied Health Facility - Application/Original 300 per application
  ⟨.statement, "", .yes, .no, "(13) Allied Health Facility - Application/Original 300 per application", [], (.fact "(13) Allied Health Facility - Application/Original 300 per application"), .nonoperative, 287097⟩,
  -- (14) Compliance Officer of Record 50 per change
  ⟨.statement, "", .yes, .no, "(14) Compliance Officer of Record 50 per change", [], (.fact "(14) Compliance Officer of Record 50 per change"), .nonoperative, 287098⟩
]
def art16013p26 : Array Rule := #[
  -- (15) Allied Health Facility Renewal 150 per renewal/ one year 260 Board of Registrations of Speech-language Pathologists and Audiologists
  ⟨.statement, "", .yes, .no, "(15) Allied Health Facility Renewal 150 per renewal/ one year 260 Board of Registrations of Speech-language Pathologists and Audiologists", [], (.fact "(15) Allied Health Facility Renewal 150 per renewal/ one year 260 Board of Registrations of Speech-language Pathologists and Audiologists"), .nonoperative, 287099⟩,
  -- (1) Speech-language Pathologist - Application/Original $68 per application
  ⟨.statement, "", .yes, .no, "(1) Speech-language Pathologist - Application/Original $68 per application", [], (.fact "(1) Speech-language Pathologist - Application/Original $68 per application"), .nonoperative, 287100⟩,
  -- (2) Speech-language Pathologist - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(2) Speech-language Pathologist - Renewal 68 biennial", [], (.fact "(2) Speech-language Pathologist - Renewal 68 biennial"), .nonoperative, 287101⟩,
  -- (3) Audiologist - Application/Original 68 per application
  ⟨.statement, "", .yes, .no, "(3) Audiologist - Application/Original 68 per application", [], (.fact "(3) Audiologist - Application/Original 68 per application"), .nonoperative, 287102⟩,
  -- (4) Audiologist - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(4) Audiologist - Renewal 68 biennial", [], (.fact "(4) Audiologist - Renewal 68 biennial"), .nonoperative, 287103⟩,
  -- (5) Speech-language pathologist assistant - Application/original 68 per application
  ⟨.statement, "", .yes, .no, "(5) Speech-language pathologist assistant - Application/original 68 per application", [], (.fact "(5) Speech-language pathologist assistant - Application/original 68 per application"), .nonoperative, 287104⟩,
  -- (6) Speech-language pathologist assistant - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(6) Speech-language pathologist assistant - Renewal 68 biennial", [], (.fact "(6) Speech-language pathologist assistant - Renewal 68 biennial"), .nonoperative, 287105⟩,
  -- (7) Audiologist assistant - Application/original 68 per application
  ⟨.statement, "", .yes, .no, "(7) Audiologist assistant - Application/original 68 per application", [], (.fact "(7) Audiologist assistant - Application/original 68 per application"), .nonoperative, 287106⟩,
  -- (8) Audiologist assistant - Renewal 68 biennial
  ⟨.statement, "", .yes, .no, "(8) Audiologist assistant - Renewal 68 biennial", [], (.fact "(8) Audiologist assistant - Renewal 68 biennial"), .nonoperative, 287107⟩,
  -- (9) Provisional Speech-Language Pathologist Licensee ­ Application/Original 68 per application 261 Board of Respiratory Care
  ⟨.statement, "", .yes, .no, "(9) Provisional Speech-Language Pathologist Licensee ­ Application/Original 68 per application 261 Board of Respiratory Care", [], (.fact "(9) Provisional Speech-Language Pathologist Licensee ­ Application/Original 68 per application 261 Board of Respiratory Care"), .nonoperative, 287108⟩,
  -- (1) Respiratory Therapist - Application and Limited Permit $150 per application
  ⟨.statement, "", .yes, .no, "(1) Respiratory Therapist - Application and Limited Permit $150 per application", [], (.fact "(1) Respiratory Therapist - Application and Limited Permit $150 per application"), .nonoperative, 287109⟩,
  -- (2) Respiratory Therapist - Original License 110 per license
  ⟨.statement, "", .yes, .no, "(2) Respiratory Therapist - Original License 110 per license", [], (.fact "(2) Respiratory Therapist - Original License 110 per license"), .nonoperative, 287110⟩,
  -- (3) Respiratory Therapist - Renewal 110 biennial 262 Board of Registration of Allied Mental Health Professionals
  ⟨.statement, "", .yes, .no, "(3) Respiratory Therapist - Renewal 110 biennial 262 Board of Registration of Allied Mental Health Professionals", [], (.fact "(3) Respiratory Therapist - Renewal 110 biennial 262 Board of Registration of Allied Mental Health Professionals"), .nonoperative, 287111⟩,
  -- (1) Marriage and Family Therapist – Application $117 per application
  ⟨.statement, "", .yes, .no, "(1) Marriage and Family Therapist – Application $117 per application", [], (.fact "(1) Marriage and Family Therapist – Application $117 per application"), .nonoperative, 287112⟩,
  -- (2) Marriage and Family Therapist – Original 155 per license
  ⟨.statement, "", .yes, .no, "(2) Marriage and Family Therapist – Original 155 per license", [], (.fact "(2) Marriage and Family Therapist – Original 155 per license"), .nonoperative, 287113⟩,
  -- (3) Marriage and Family Therapist – Renewal 155 biennial
  ⟨.statement, "", .yes, .no, "(3) Marriage and Family Therapist – Renewal 155 biennial", [], (.fact "(3) Marriage and Family Therapist – Renewal 155 biennial"), .nonoperative, 287114⟩,
  -- (4) Mental Health Counselor – Application 117 per application
  ⟨.statement, "", .yes, .no, "(4) Mental Health Counselor – Application 117 per application", [], (.fact "(4) Mental Health Counselor – Application 117 per application"), .nonoperative, 287115⟩,
  -- (5) Mental Health Counselor – Original 155 per license
  ⟨.statement, "", .yes, .no, "(5) Mental Health Counselor – Original 155 per license", [], (.fact "(5) Mental Health Counselor – Original 155 per license"), .nonoperative, 287116⟩,
  -- (6) Mental Health Counselor – Renewal 155 biennial
  ⟨.statement, "", .yes, .no, "(6) Mental Health Counselor – Renewal 155 biennial", [], (.fact "(6) Mental Health Counselor – Renewal 155 biennial"), .nonoperative, 287117⟩,
  -- (7) Rehabilitation Counselor – Application 117 per application
  ⟨.statement, "", .yes, .no, "(7) Rehabilitation Counselor – Application 117 per application", [], (.fact "(7) Rehabilitation Counselor – Application 117 per application"), .nonoperative, 287118⟩,
  -- (8) Rehabilitation Counselor – Original 15 per license
  ⟨.statement, "", .yes, .no, "(8) Rehabilitation Counselor – Original 15 per license", [], (.fact "(8) Rehabilitation Counselor – Original 15 per license"), .nonoperative, 287119⟩,
  -- (9) Rehabilitation Counselor – Renewal 155 biennial
  ⟨.statement, "", .yes, .no, "(9) Rehabilitation Counselor – Renewal 155 biennial", [], (.fact "(9) Rehabilitation Counselor – Renewal 155 biennial"), .nonoperative, 287120⟩,
  -- (10) Educational Psychologist – Application 117 per application
  ⟨.statement, "", .yes, .no, "(10) Educational Psychologist – Application 117 per application", [], (.fact "(10) Educational Psychologist – Application 117 per application"), .nonoperative, 287121⟩,
  -- (11) Educational Psychologist – Original 155 per license
  ⟨.statement, "", .yes, .no, "(11) Educational Psychologist – Original 155 per license", [], (.fact "(11) Educational Psychologist – Original 155 per license"), .nonoperative, 287122⟩
]
def art16013p27 : Array Rule := #[
  -- (12) Educational Psychologist – Renewal 155 biennial 262 Board of Registration of Allied Mental Health Professionals (continued)
  ⟨.statement, "", .yes, .no, "(12) Educational Psychologist – Renewal 155 biennial 262 Board of Registration of Allied Mental Health Professionals (continued)", [], (.fact "(12) Educational Psychologist – Renewal 155 biennial 262 Board of Registration of Allied Mental Health Professionals (continued)"), .nonoperative, 287123⟩,
  -- (13) Applied Behavior Analyst – Application $117 per application
  ⟨.statement, "", .yes, .no, "(13) Applied Behavior Analyst – Application $117 per application", [], (.fact "(13) Applied Behavior Analyst – Application $117 per application"), .nonoperative, 287124⟩,
  -- (14) Applied Behavior Analyst – Original 155 per license
  ⟨.statement, "", .yes, .no, "(14) Applied Behavior Analyst – Original 155 per license", [], (.fact "(14) Applied Behavior Analyst – Original 155 per license"), .nonoperative, 287125⟩,
  -- (15) Applied Behavior Analyst – Renewal 155 biennial
  ⟨.statement, "", .yes, .no, "(15) Applied Behavior Analyst – Renewal 155 biennial", [], (.fact "(15) Applied Behavior Analyst – Renewal 155 biennial"), .nonoperative, 287126⟩,
  -- (16) Assistant Applied Behavior Analyst – Application 117 per application
  ⟨.statement, "", .yes, .no, "(16) Assistant Applied Behavior Analyst – Application 117 per application", [], (.fact "(16) Assistant Applied Behavior Analyst – Application 117 per application"), .nonoperative, 287127⟩,
  -- (17) Assistant Applied Behavior Analyst – Original 155 per license
  ⟨.statement, "", .yes, .no, "(17) Assistant Applied Behavior Analyst – Original 155 per license", [], (.fact "(17) Assistant Applied Behavior Analyst – Original 155 per license"), .nonoperative, 287128⟩,
  -- (18) Assistant Applied Behavior Analyst – Renewal 155 biennial
  ⟨.statement, "", .yes, .no, "(18) Assistant Applied Behavior Analyst – Renewal 155 biennial", [], (.fact "(18) Assistant Applied Behavior Analyst – Renewal 155 biennial"), .nonoperative, 287129⟩,
  -- (19) Supervised Mental Health Counselor license – Application 117 per application
  ⟨.statement, "", .yes, .no, "(19) Supervised Mental Health Counselor license – Application 117 per application", [], (.fact "(19) Supervised Mental Health Counselor license – Application 117 per application"), .nonoperative, 287130⟩,
  -- (20) Supervised Mental Health Counselor license – Original 155 per license
  ⟨.statement, "", .yes, .no, "(20) Supervised Mental Health Counselor license – Original 155 per license", [], (.fact "(20) Supervised Mental Health Counselor license – Original 155 per license"), .nonoperative, 287131⟩,
  -- (21) Supervised Mental Health Counselor license – Renewal 155 biennial 263 Board of Registration of Physicians Assistants
  ⟨.statement, "", .yes, .no, "(21) Supervised Mental Health Counselor license – Renewal 155 biennial 263 Board of Registration of Physicians Assistants", [], (.fact "(21) Supervised Mental Health Counselor license – Renewal 155 biennial 263 Board of Registration of Physicians Assistants"), .nonoperative, 287132⟩,
  -- (1) Physician Assistant License – Application and Temporary $ 75 per application
  ⟨.statement, "", .yes, .no, "(1) Physician Assistant License – Application and Temporary $ 75 per application", [], (.fact "(1) Physician Assistant License – Application and Temporary $ 75 per application"), .nonoperative, 287133⟩,
  -- (2) Physician Assistant License – Original 150 per license
  ⟨.statement, "", .yes, .no, "(2) Physician Assistant License – Original 150 per license", [], (.fact "(2) Physician Assistant License – Original 150 per license"), .nonoperative, 287134⟩,
  -- (3) Physician Assistant License – Renewal 150 biennial 264 Board of Registration of Real Estate Appraisers
  ⟨.statement, "", .yes, .no, "(3) Physician Assistant License – Renewal 150 biennial 264 Board of Registration of Real Estate Appraisers", [], (.fact "(3) Physician Assistant License – Renewal 150 biennial 264 Board of Registration of Real Estate Appraisers"), .nonoperative, 287135⟩,
  -- (1) Trainee – Application $113 per application
  ⟨.statement, "", .yes, .no, "(1) Trainee – Application $113 per application", [], (.fact "(1) Trainee – Application $113 per application"), .nonoperative, 287136⟩,
  -- (2) Trainee – Original 113 per license
  ⟨.statement, "", .yes, .no, "(2) Trainee – Original 113 per license", [], (.fact "(2) Trainee – Original 113 per license"), .nonoperative, 287137⟩,
  -- (3) Trainee – Renewal 113 per 2 years
  ⟨.statement, "", .yes, .no, "(3) Trainee – Renewal 113 per 2 years", [], (.fact "(3) Trainee – Renewal 113 per 2 years"), .nonoperative, 287138⟩,
  -- (4) Certified General – Application 338 per application
  ⟨.statement, "", .yes, .no, "(4) Certified General – Application 338 per application", [], (.fact "(4) Certified General – Application 338 per application"), .nonoperative, 287139⟩,
  -- (5) Certified General – Original 270 *per license
  ⟨.statement, "", .yes, .no, "(5) Certified General – Original 270 *per license", [], (.fact "(5) Certified General – Original 270 *per license"), .nonoperative, 287140⟩,
  -- (6) Certified General 270 *per 2 years
  ⟨.statement, "", .yes, .no, "(6) Certified General 270 *per 2 years", [], (.fact "(6) Certified General 270 *per 2 years"), .nonoperative, 287141⟩,
  -- (7) Certified Residential – Application 338 per application
  ⟨.statement, "", .yes, .no, "(7) Certified Residential – Application 338 per application", [], (.fact "(7) Certified Residential – Application 338 per application"), .nonoperative, 287142⟩,
  -- (8) Certified Residential – Original 270 *per license
  ⟨.statement, "", .yes, .no, "(8) Certified Residential – Original 270 *per license", [], (.fact "(8) Certified Residential – Original 270 *per license"), .nonoperative, 287143⟩,
  -- (9) Certified Residential – Renewal 270 *per 2 years
  ⟨.statement, "", .yes, .no, "(9) Certified Residential – Renewal 270 *per 2 years", [], (.fact "(9) Certified Residential – Renewal 270 *per 2 years"), .nonoperative, 287144⟩,
  -- (10) State Licensed – Application 338 per application
  ⟨.statement, "", .yes, .no, "(10) State Licensed – Application 338 per application", [], (.fact "(10) State Licensed – Application 338 per application"), .nonoperative, 287145⟩,
  -- (11) State Licensed – Original 270 *per license
  ⟨.statement, "", .yes, .no, "(11) State Licensed – Original 270 *per license", [], (.fact "(11) State Licensed – Original 270 *per license"), .nonoperative, 287146⟩
]
def art16013p28 : Array Rule := #[
  -- (12) State Licensed – Renewal 270 *per 2 years
  ⟨.statement, "", .yes, .no, "(12) State Licensed – Renewal 270 *per 2 years", [], (.fact "(12) State Licensed – Renewal 270 *per 2 years"), .nonoperative, 287147⟩,
  -- (13) Temporary License (all categories except Trainee) 150 per license
  ⟨.statement, "", .yes, .no, "(13) Temporary License (all categories except Trainee) 150 per license", [], (.fact "(13) Temporary License (all categories except Trainee) 150 per license"), .nonoperative, 287148⟩,
  -- (14) Continuing Education Course Approval – Original 113 per provider
  ⟨.statement, "", .yes, .no, "(14) Continuing Education Course Approval – Original 113 per provider", [], (.fact "(14) Continuing Education Course Approval – Original 113 per provider"), .nonoperative, 287149⟩,
  -- (15) Continuing Education Course Approval – Renewal 113 per 2 years
  ⟨.statement, "", .yes, .no, "(15) Continuing Education Course Approval – Renewal 113 per 2 years", [], (.fact "(15) Continuing Education Course Approval – Renewal 113 per 2 years"), .nonoperative, 287150⟩,
  -- (16) Primary Education Course Approval 225 per provider
  ⟨.statement, "", .yes, .no, "(16) Primary Education Course Approval 225 per provider", [], (.fact "(16) Primary Education Course Approval 225 per provider"), .nonoperative, 287151⟩,
  -- (17) Primary Education Course Approval – Renewal 225 per 2 years
  ⟨.statement, "", .yes, .no, "(17) Primary Education Course Approval – Renewal 225 per 2 years", [], (.fact "(17) Primary Education Course Approval – Renewal 225 per 2 years"), .nonoperative, 287152⟩,
  -- (18) Appraisal Management Company 500 per application
  ⟨.statement, "", .yes, .no, "(18) Appraisal Management Company 500 per application", [], (.fact "(18) Appraisal Management Company 500 per application"), .nonoperative, 287153⟩,
  -- (19) Appraisal Management Company – Original Registration 250 #per registration
  ⟨.statement, "", .yes, .no, "(19) Appraisal Management Company – Original Registration 250 #per registration", [], (.fact "(19) Appraisal Management Company – Original Registration 250 #per registration"), .nonoperative, 287154⟩,
  -- (20) Appraisal Management Company – Renewal 500 #per year
  ⟨.statement, "", .yes, .no, "(20) Appraisal Management Company – Renewal 500 #per year", [], (.fact "(20) Appraisal Management Company – Renewal 500 #per year"), .nonoperative, 287155⟩,
  -- (21) Change in Controlling Person or Employee in Charge 100 per change * In addition to the above fees, the Commonwealth is required to collect a fee on behalf of the federal government.
  ⟨.duty, "Change in Controlling Person or Employee in Charge 100 per change * In addition to the above fees, the Commonwealth", .yes, .no, "collect a fee on behalf of the federal government", [], (.fact "collect a fee on behalf of the federal government"), .draft, 287156⟩,
  -- As of 2021, the fee is $120.00 for an initial license and $40.00 per year per Certificate Holder or Licensee.
  ⟨.statement, "", .yes, .no, "As of 2021, the fee is $120.00 for an initial license and $40.00 per year per Certificate Holder or Licensee.", [], (.fact "As of 2021, the fee is $120.00 for an initial license and $40.00 per year per Certificate Holder or Licensee."), .nonoperative, 287157⟩,
  -- The federal government is authorized to change the amount of these fees. * In addition to the above fees charged to appraisal management companies, the Commonwealth is required to collect on behalf of the federal government a fee of $25.00 per year per member of the appraiser panel of the appraisal management company who performed a qualifying transaction.
  ⟨.permission, "The federal government", .yes, .no, "change the amount of these fees. * In addition to the above fees charged to appraisal management companies, the Commonwealth is required to collect on behalf of the federal government a fee of $25.00 per year per member of the appraiser panel of the appraisal management company who performed a qualifying transaction", [], (.fact "change the amount of these fees. * In addition to the above fees charged to appraisal management companies, the Commonwealth is required to collect on behalf of the federal government a fee of $25.00 per year per member of the appraiser panel of the appraisal management company who performed a qualifying transaction"), .review, 287158⟩,
  -- The federal government is authorized to change the amount of this fee.
  ⟨.permission, "The federal government", .yes, .no, "change the amount of this fee", [], (.fact "change the amount of this fee"), .draft, 287159⟩,
  -- 265 Board of Registration of Hearing Instrument Specialists
  ⟨.statement, "", .yes, .no, "265 Board of Registration of Hearing Instrument Specialists", [], (.fact "265 Board of Registration of Hearing Instrument Specialists"), .nonoperative, 287160⟩,
  -- (1) Hearing Instrument Specialist – Application $130 per application
  ⟨.statement, "", .yes, .no, "(1) Hearing Instrument Specialist – Application $130 per application", [], (.fact "(1) Hearing Instrument Specialist – Application $130 per application"), .nonoperative, 287161⟩,
  -- (2) Hearing Instrument Specialist – Original 130 per license
  ⟨.statement, "", .yes, .no, "(2) Hearing Instrument Specialist – Original 130 per license", [], (.fact "(2) Hearing Instrument Specialist – Original 130 per license"), .nonoperative, 287162⟩,
  -- (3) Hearing Instrument Specialist – Renewal 130 biennial
  ⟨.statement, "", .yes, .no, "(3) Hearing Instrument Specialist – Renewal 130 biennial", [], (.fact "(3) Hearing Instrument Specialist – Renewal 130 biennial"), .nonoperative, 287163⟩,
  -- (4) Hearing Instrument Specialist – Apprentice Registration 250 per registration 266 Board of Registration of Home Inspectors
  ⟨.statement, "", .yes, .no, "(4) Hearing Instrument Specialist – Apprentice Registration 250 per registration 266 Board of Registration of Home Inspectors", [], (.fact "(4) Hearing Instrument Specialist – Apprentice Registration 250 per registration 266 Board of Registration of Home Inspectors"), .nonoperative, 287164⟩,
  -- (1) Home Inspector – Application/Original License $ 338 per application
  ⟨.statement, "", .yes, .no, "(1) Home Inspector – Application/Original License $ 338 per application", [], (.fact "(1) Home Inspector – Application/Original License $ 338 per application"), .nonoperative, 287165⟩,
  -- (2) Home Inspector – Reciprocity Application/Original License 338 per application
  ⟨.statement, "", .yes, .no, "(2) Home Inspector – Reciprocity Application/Original License 338 per application", [], (.fact "(2) Home Inspector – Reciprocity Application/Original License 338 per application"), .nonoperative, 287166⟩,
  -- (3) Home Inspector – Renewal 225 per renewal/biennial
  ⟨.statement, "", .yes, .no, "(3) Home Inspector – Renewal 225 per renewal/biennial", [], (.fact "(3) Home Inspector – Renewal 225 per renewal/biennial"), .nonoperative, 287167⟩,
  -- (4) Associate Home Inspector – Application/Original License 225 per application
  ⟨.statement, "", .yes, .no, "(4) Associate Home Inspector – Application/Original License 225 per application", [], (.fact "(4) Associate Home Inspector – Application/Original License 225 per application"), .nonoperative, 287168⟩,
  -- (5) Temporary Home Inspector – Application/Original License 225 per application 267 Board of Registration of Dieticians and Nutritionists
  ⟨.statement, "", .yes, .no, "(5) Temporary Home Inspector – Application/Original License 225 per application 267 Board of Registration of Dieticians and Nutritionists", [], (.fact "(5) Temporary Home Inspector – Application/Original License 225 per application 267 Board of Registration of Dieticians and Nutritionists"), .nonoperative, 287169⟩,
  -- (1) Dietician/Nutritionist - Application/Original License $ 196 per application
  ⟨.statement, "", .yes, .no, "(1) Dietician/Nutritionist - Application/Original License $ 196 per application", [], (.fact "(1) Dietician/Nutritionist - Application/Original License $ 196 per application"), .nonoperative, 287170⟩
]
def art16013p29 : Array Rule := #[
  -- (2) Dietician/Nutritionist - Reciprocity Application/ Original License 196 per application
  ⟨.statement, "", .yes, .no, "(2) Dietician/Nutritionist - Reciprocity Application/ Original License 196 per application", [], (.fact "(2) Dietician/Nutritionist - Reciprocity Application/ Original License 196 per application"), .nonoperative, 287171⟩,
  -- (3) Dietician/Nutritionist - Renewal 130 per renewal/biennial 268 Board of Registration of Perfusionists
  ⟨.statement, "", .yes, .no, "(3) Dietician/Nutritionist - Renewal 130 per renewal/biennial 268 Board of Registration of Perfusionists", [], (.fact "(3) Dietician/Nutritionist - Renewal 130 per renewal/biennial 268 Board of Registration of Perfusionists"), .nonoperative, 287172⟩,
  -- (1) Perfusionist - Application/Original License $ 225 per application
  ⟨.statement, "", .yes, .no, "(1) Perfusionist - Application/Original License $ 225 per application", [], (.fact "(1) Perfusionist - Application/Original License $ 225 per application"), .nonoperative, 287173⟩,
  -- (2) Perfusionist - Reciprocity Application/Original License 225 per application
  ⟨.statement, "", .yes, .no, "(2) Perfusionist - Reciprocity Application/Original License 225 per application", [], (.fact "(2) Perfusionist - Reciprocity Application/Original License 225 per application"), .nonoperative, 287174⟩,
  -- (3) Perfusionist - Renewal 150 per renewal/biennial
  ⟨.statement, "", .yes, .no, "(3) Perfusionist - Renewal 150 per renewal/biennial", [], (.fact "(3) Perfusionist - Renewal 150 per renewal/biennial"), .nonoperative, 287175⟩,
  -- (4) Perfusionist - Provisional Application/Original License 225 per application 269 Board of Registration of Massage Therapy
  ⟨.statement, "", .yes, .no, "(4) Perfusionist - Provisional Application/Original License 225 per application 269 Board of Registration of Massage Therapy", [], (.fact "(4) Perfusionist - Provisional Application/Original License 225 per application 269 Board of Registration of Massage Therapy"), .nonoperative, 287176⟩,
  -- (1) Massage Therapist (all type classes) – Application/Original License $ 225 per application
  ⟨.statement, "", .yes, .no, "(1) Massage Therapist (all type classes) – Application/Original License $ 225 per application", [], (.fact "(1) Massage Therapist (all type classes) – Application/Original License $ 225 per application"), .nonoperative, 287177⟩,
  -- (2) Massage Therapist (all type classes) - Reciprocity Application/ Original License 225 per application
  ⟨.statement, "", .yes, .no, "(2) Massage Therapist (all type classes) - Reciprocity Application/ Original License 225 per application", [], (.fact "(2) Massage Therapist (all type classes) - Reciprocity Application/ Original License 225 per application"), .nonoperative, 287178⟩,
  -- (3) Massage Therapist (all type classes) – License Renewal 150 per renewal/annual
  ⟨.statement, "", .yes, .no, "(3) Massage Therapist (all type classes) – License Renewal 150 per renewal/annual", [], (.fact "(3) Massage Therapist (all type classes) – License Renewal 150 per renewal/annual"), .nonoperative, 287179⟩,
  -- (4) Massage Therapist Instructor – Application/Original License 225 per application
  ⟨.statement, "", .yes, .no, "(4) Massage Therapist Instructor – Application/Original License 225 per application", [], (.fact "(4) Massage Therapist Instructor – Application/Original License 225 per application"), .nonoperative, 287180⟩,
  -- (5) Massage Therapist Instructor – License Renewal 150 per renewal/annual
  ⟨.statement, "", .yes, .no, "(5) Massage Therapist Instructor – License Renewal 150 per renewal/annual", [], (.fact "(5) Massage Therapist Instructor – License Renewal 150 per renewal/annual"), .nonoperative, 287181⟩,
  -- (6) Solo Therapist Establishment (all type classes) – Application/Original 50 per application
  ⟨.statement, "", .yes, .no, "(6) Solo Therapist Establishment (all type classes) – Application/Original 50 per application", [], (.fact "(6) Solo Therapist Establishment (all type classes) – Application/Original 50 per application"), .nonoperative, 287182⟩,
  -- (7) Solo Therapist Establishment (all type classes) – License Renewal 50 per renewal/annual
  ⟨.statement, "", .yes, .no, "(7) Solo Therapist Establishment (all type classes) – License Renewal 50 per renewal/annual", [], (.fact "(7) Solo Therapist Establishment (all type classes) – License Renewal 50 per renewal/annual"), .nonoperative, 287183⟩,
  -- (8) Multiple Therapists Establishment (all type classes) – Application/Original License 150 per application
  ⟨.statement, "", .yes, .no, "(8) Multiple Therapists Establishment (all type classes) – Application/Original License 150 per application", [], (.fact "(8) Multiple Therapists Establishment (all type classes) – Application/Original License 150 per application"), .nonoperative, 287184⟩,
  -- (9) Multiple Therapists Establishment (all type classes) – License Renewal 150 per renewal/annual 270 Board of Registration of Genetic Counselors
  ⟨.statement, "", .yes, .no, "(9) Multiple Therapists Establishment (all type classes) – License Renewal 150 per renewal/annual 270 Board of Registration of Genetic Counselors", [], (.fact "(9) Multiple Therapists Establishment (all type classes) – License Renewal 150 per renewal/annual 270 Board of Registration of Genetic Counselors"), .nonoperative, 287185⟩,
  -- (1) Application for Provisional License/Provisional License $ 300 per application
  ⟨.statement, "", .yes, .no, "(1) Application for Provisional License/Provisional License $ 300 per application", [], (.fact "(1) Application for Provisional License/Provisional License $ 300 per application"), .nonoperative, 287186⟩,
  -- (2) Renewal of Provisional License (one two-year renewal) 300 per one renewal
  ⟨.statement, "", .yes, .no, "(2) Renewal of Provisional License (one two-year renewal) 300 per one renewal", [], (.fact "(2) Renewal of Provisional License (one two-year renewal) 300 per one renewal"), .nonoperative, 287187⟩,
  -- (3) Application for Full License/Full License 300 per application
  ⟨.statement, "", .yes, .no, "(3) Application for Full License/Full License 300 per application", [], (.fact "(3) Application for Full License/Full License 300 per application"), .nonoperative, 287188⟩,
  -- (4) Renewal of Full License (biennial) 300 per renewal/biennial 271 Board of Examiners of Sheet Metal Workers
  ⟨.statement, "", .yes, .no, "(4) Renewal of Full License (biennial) 300 per renewal/biennial 271 Board of Examiners of Sheet Metal Workers", [], (.fact "(4) Renewal of Full License (biennial) 300 per renewal/biennial 271 Board of Examiners of Sheet Metal Workers"), .nonoperative, 287189⟩,
  -- (1) Master Sheet Metal Worker (all type classes) $ 175 p e r a p p l i c a t i on / original license
  ⟨.statement, "", .yes, .no, "(1) Master Sheet Metal Worker (all type classes) $ 175 p e r a p p l i c a t i on / original license", [], (.fact "(1) Master Sheet Metal Worker (all type classes) $ 175 p e r a p p l i c a t i on / original license"), .nonoperative, 287190⟩,
  -- (2) Master Sheet Metal Worker (all type classes) - Renewal 100 biennial
  ⟨.statement, "", .yes, .no, "(2) Master Sheet Metal Worker (all type classes) - Renewal 100 biennial", [], (.fact "(2) Master Sheet Metal Worker (all type classes) - Renewal 100 biennial"), .nonoperative, 287191⟩,
  -- (3) Journeyperson Sheet Metal Worker (all type classes) 155 p e r a p p l i c a t i o n / original license
  ⟨.statement, "", .yes, .no, "(3) Journeyperson Sheet Metal Worker (all type classes) 155 p e r a p p l i c a t i o n / original license", [], (.fact "(3) Journeyperson Sheet Metal Worker (all type classes) 155 p e r a p p l i c a t i o n / original license"), .nonoperative, 287192⟩,
  -- (4) Journeyperson Sheet Metal Worker (all type classes) - Renewal 80 biennial
  ⟨.statement, "", .yes, .no, "(4) Journeyperson Sheet Metal Worker (all type classes) - Renewal 80 biennial", [], (.fact "(4) Journeyperson Sheet Metal Worker (all type classes) - Renewal 80 biennial"), .nonoperative, 287193⟩,
  -- (5) Apprentice Sheet Metal Worker (all type classes) 65 p e r a p p l i ca t i o n / original license
  ⟨.statement, "", .yes, .no, "(5) Apprentice Sheet Metal Worker (all type classes) 65 p e r a p p l i ca t i o n / original license", [], (.fact "(5) Apprentice Sheet Metal Worker (all type classes) 65 p e r a p p l i ca t i o n / original license"), .nonoperative, 287194⟩
]
def art16013p30 : Array Rule := #[
  -- (6) Apprentice Sheet Metal Worker (all type classes) - Renewal 40 biennial 271 Board of Examiners of Sheet Metal Workers (continued)
  ⟨.statement, "", .yes, .no, "(6) Apprentice Sheet Metal Worker (all type classes) - Renewal 40 biennial 271 Board of Examiners of Sheet Metal Workers (continued)", [], (.fact "(6) Apprentice Sheet Metal Worker (all type classes) - Renewal 40 biennial 271 Board of Examiners of Sheet Metal Workers (continued)"), .nonoperative, 287195⟩,
  -- (7) Sheet Metal Instructor (all type classes) $ 75 p e r a p p l i c a t i o n/ original license
  ⟨.statement, "", .yes, .no, "(7) Sheet Metal Instructor (all type classes) $ 75 p e r a p p l i c a t i o n/ original license", [], (.fact "(7) Sheet Metal Instructor (all type classes) $ 75 p e r a p p l i c a t i o n/ original license"), .nonoperative, 287196⟩,
  -- (8) Sheet Metal Instructor (all type classes) - Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(8) Sheet Metal Instructor (all type classes) - Renewal 50 biennial", [], (.fact "(8) Sheet Metal Instructor (all type classes) - Renewal 50 biennial"), .nonoperative, 287197⟩,
  -- (9) Sheet Metal Business (all type classes) 225 p e r a pp l i c a t i o n / original license
  ⟨.statement, "", .yes, .no, "(9) Sheet Metal Business (all type classes) 225 p e r a pp l i c a t i o n / original license", [], (.fact "(9) Sheet Metal Business (all type classes) 225 p e r a pp l i c a t i o n / original license"), .nonoperative, 287198⟩,
  -- (10) Sheet Metal Business (all type classes) - Renewal 225 biennial
  ⟨.statement, "", .yes, .no, "(10) Sheet Metal Business (all type classes) - Renewal 225 biennial", [], (.fact "(10) Sheet Metal Business (all type classes) - Renewal 225 biennial"), .nonoperative, 287199⟩,
  -- (11) Sheet Metal School (all type classes) 300 p e r a p p l i c a t i o n / original license
  ⟨.statement, "", .yes, .no, "(11) Sheet Metal School (all type classes) 300 p e r a p p l i c a t i o n / original license", [], (.fact "(11) Sheet Metal School (all type classes) 300 p e r a p p l i c a t i o n / original license"), .nonoperative, 287200⟩,
  -- (12) Sheet Metal School (all type classes) – Renewal 300 biennial
  ⟨.statement, "", .yes, .no, "(12) Sheet Metal School (all type classes) – Renewal 300 biennial", [], (.fact "(12) Sheet Metal School (all type classes) – Renewal 300 biennial"), .nonoperative, 287201⟩,
  -- (13) Appeal/Variance Request (all types) 100 per application
  ⟨.statement, "", .yes, .no, "(13) Appeal/Variance Request (all types) 100 per application", [], (.fact "(13) Appeal/Variance Request (all types) 100 per application"), .nonoperative, 287202⟩,
  -- (14) Permit (all types) 100 per application 272 Board of Certification of Community Health Workers
  ⟨.statement, "", .yes, .no, "(14) Permit (all types) 100 per application 272 Board of Certification of Community Health Workers", [], (.fact "(14) Permit (all types) 100 per application 272 Board of Certification of Community Health Workers"), .nonoperative, 287203⟩,
  -- (1) Community Health Worker Certification $ 35 p e r a p p l i c a t i o n / original certification
  ⟨.statement, "", .yes, .no, "(1) Community Health Worker Certification $ 35 p e r a p p l i c a t i o n / original certification", [], (.fact "(1) Community Health Worker Certification $ 35 p e r a p p l i c a t i o n / original certification"), .nonoperative, 287204⟩,
  -- (2) Community Health Worker Certification – Renewal 35 biennial
  ⟨.statement, "", .yes, .no, "(2) Community Health Worker Certification – Renewal 35 biennial", [], (.fact "(2) Community Health Worker Certification – Renewal 35 biennial"), .nonoperative, 287205⟩,
  -- (3) CHW Education and Training Programs – Initial 500 per application/ Approval original approval
  ⟨.statement, "", .yes, .no, "(3) CHW Education and Training Programs – Initial 500 per application/ Approval original approval", [], (.fact "(3) CHW Education and Training Programs – Initial 500 per application/ Approval original approval"), .nonoperative, 287206⟩,
  -- (4) CHW Education and Training Programs – Renewal 200 quadrennial of Approval 273 Board of Registration in Naturopathy
  ⟨.statement, "", .yes, .no, "(4) CHW Education and Training Programs – Renewal 200 quadrennial of Approval 273 Board of Registration in Naturopathy", [], (.fact "(4) CHW Education and Training Programs – Renewal 200 quadrennial of Approval 273 Board of Registration in Naturopathy"), .nonoperative, 287207⟩,
  -- (1) Naturopathic Doctor License $ 600 p e r a p p l i c a t i o n/ original license
  ⟨.statement, "", .yes, .no, "(1) Naturopathic Doctor License $ 600 p e r a p p l i c a t i o n/ original license", [], (.fact "(1) Naturopathic Doctor License $ 600 p e r a p p l i c a t i o n/ original license"), .nonoperative, 287208⟩,
  -- (2) Naturopathic Doctor License – Renewal 600 biennial 302 Department of Conservation and Recreation
  ⟨.statement, "", .yes, .no, "(2) Naturopathic Doctor License – Renewal 600 biennial 302 Department of Conservation and Recreation", [], (.fact "(2) Naturopathic Doctor License – Renewal 600 biennial 302 Department of Conservation and Recreation"), .nonoperative, 287209⟩,
  -- (1) Harvesting of Timber (a) Massachusetts residents $15 annual
  ⟨.statement, "", .yes, .no, "(1) Harvesting of Timber (a) Massachusetts residents $15 annual", [], (.fact "(1) Harvesting of Timber (a) Massachusetts residents $15 annual"), .nonoperative, 287210⟩,
  -- (b) Nonresidents of Massachusetts 30 annual
  ⟨.statement, "", .yes, .no, "(b) Nonresidents of Massachusetts 30 annual", [], (.fact "(b) Nonresidents of Massachusetts 30 annual"), .nonoperative, 287211⟩,
  -- (2) Forester Licensing Fee (a) Initial application fee 100
  ⟨.statement, "", .yes, .no, "(2) Forester Licensing Fee (a) Initial application fee 100", [], (.fact "(2) Forester Licensing Fee (a) Initial application fee 100"), .nonoperative, 287212⟩,
  -- (b) Annual renewal fee 50 (3) Dam Safety
  ⟨.statement, "", .yes, .no, "(b) Annual renewal fee 50 (3) Dam Safety", [], (.fact "(b) Annual renewal fee 50 (3) Dam Safety"), .nonoperative, 287213⟩,
  -- (a) First time dam registration 75
  ⟨.statement, "", .yes, .no, "(a) First time dam registration 75", [], (.fact "(a) First time dam registration 75"), .nonoperative, 287214⟩,
  -- (b) Dam registration after transfer to new dam owner after real estate transaction 50
  ⟨.statement, "", .yes, .no, "(b) Dam registration after transfer to new dam owner after real estate transaction 50", [], (.fact "(b) Dam registration after transfer to new dam owner after real estate transaction 50"), .nonoperative, 287215⟩,
  -- (c) Chapter 253 Dam Safety Permits 1.
  ⟨.statement, "", .yes, .no, "(c) Chapter 253 Dam Safety Permits 1.", [], (.fact "(c) Chapter 253 Dam Safety Permits 1."), .nonoperative, 287216⟩,
  -- Application to construct, materially alter, perform major repairs, breach, or remove dam 50 2.
  ⟨.statement, "", .yes, .no, "Application to construct, materially alter, perform major repairs, breach, or remove dam 50 2.", [], (.fact "Application to construct, materially alter, perform major repairs, breach, or remove dam 50 2."), .nonoperative, 287217⟩,
  -- Review and issuance of permit for dam construction project with total engineer and construction costs up to $100,000 250 3.
  ⟨.statement, "", .yes, .no, "Review and issuance of permit for dam construction project with total engineer and construction costs up to $100,000 250 3.", [], (.fact "Review and issuance of permit for dam construction project with total engineer and construction costs up to $100,000 250 3."), .nonoperative, 287218⟩
]
def art16013p31 : Array Rule := #[
  -- Review and issuance of permit for dam construction project with total engineer and construction costs of $100,001 through $500,000 500 4.
  ⟨.statement, "", .yes, .no, "Review and issuance of permit for dam construction project with total engineer and construction costs of $100,001 through $500,000 500 4.", [], (.fact "Review and issuance of permit for dam construction project with total engineer and construction costs of $100,001 through $500,000 500 4."), .nonoperative, 287219⟩,
  -- Review and issuance of permit for dam construction project with total engineer and construction costs of $500,001 through $1,000,000 750 5.
  ⟨.statement, "", .yes, .no, "Review and issuance of permit for dam construction project with total engineer and construction costs of $500,001 through $1,000,000 750 5.", [], (.fact "Review and issuance of permit for dam construction project with total engineer and construction costs of $500,001 through $1,000,000 750 5."), .nonoperative, 287220⟩,
  -- Review and issuance of permit for dam construction project with total engineer and construction costs of over $1,000,000 1000
  ⟨.statement, "", .yes, .no, "Review and issuance of permit for dam construction project with total engineer and construction costs of over $1,000,000 1000", [], (.fact "Review and issuance of permit for dam construction project with total engineer and construction costs of over $1,000,000 1000"), .nonoperative, 287221⟩,
  -- (d) Dam safety emergency inspection and inspections of unsafe noncompliant dams up to $1000 [Exclusions: The Commonwealth, its agencies, authorities and political subdivisions, including municipalities, are exempt from the payment of fees in this subsection (d).]
  ⟨.exceptionRule, "Dam safety emergency inspection and inspections of unsafe noncompliant dams up to $1000 [Exclusions: The Commonwealth, its agencies, authorities and political subdivisions, including municipalities", .yes, .no, "the payment of fees in this subsection (d).]", [], (.fact "the payment of fees in this subsection (d).]"), .review, 287222⟩,
  -- (4) Camping Fees (all rates are per site or service, unless otherwise noted)
  ⟨.statement, "", .yes, .no, "(4) Camping Fees (all rates are per site or service, unless otherwise noted)", [], (.fact "(4) Camping Fees (all rates are per site or service, unless otherwise noted)"), .nonoperative, 287223⟩,
  -- (a) Coastal campsite, nonresident 70 per day
  ⟨.statement, "", .yes, .no, "(a) Coastal campsite, nonresident 70 per day", [], (.fact "(a) Coastal campsite, nonresident 70 per day"), .nonoperative, 287224⟩,
  -- (b) Coastal campsite, MA resident 22 per day
  ⟨.statement, "", .yes, .no, "(b) Coastal campsite, MA resident 22 per day", [], (.fact "(b) Coastal campsite, MA resident 22 per day"), .nonoperative, 287225⟩,
  -- (c) Inland campsite, nonresident 55 per day
  ⟨.statement, "", .yes, .no, "(c) Inland campsite, nonresident 55 per day", [], (.fact "(c) Inland campsite, nonresident 55 per day"), .nonoperative, 287226⟩,
  -- (d) Inland campsite, MA resident 17 per day
  ⟨.statement, "", .yes, .no, "(d) Inland campsite, MA resident 17 per day", [], (.fact "(d) Inland campsite, MA resident 17 per day"), .nonoperative, 287227⟩,
  -- (e) Limited service campsite, nonresident 40 per day
  ⟨.statement, "", .yes, .no, "(e) Limited service campsite, nonresident 40 per day", [], (.fact "(e) Limited service campsite, nonresident 40 per day"), .nonoperative, 287228⟩,
  -- (f) Limited service campsite, MA resident 14 per day
  ⟨.statement, "", .yes, .no, "(f) Limited service campsite, MA resident 14 per day", [], (.fact "(f) Limited service campsite, MA resident 14 per day"), .nonoperative, 287229⟩,
  -- (g) Primitive campsite, nonresident 20 per day
  ⟨.statement, "", .yes, .no, "(g) Primitive campsite, nonresident 20 per day", [], (.fact "(g) Primitive campsite, nonresident 20 per day"), .nonoperative, 287230⟩,
  -- (h) Primitive campsite, MA resident 8 per day
  ⟨.statement, "", .yes, .no, "(h) Primitive campsite, MA resident 8 per day", [], (.fact "(h) Primitive campsite, MA resident 8 per day"), .nonoperative, 287231⟩,
  -- (i) Bike in/hike in campsite 8 per day
  ⟨.statement, "", .yes, .no, "(i) Bike in/hike in campsite 8 per day", [], (.fact "(i) Bike in/hike in campsite 8 per day"), .nonoperative, 287232⟩,
  -- (j) Electric utility hook-up 6 per day
  ⟨.statement, "", .yes, .no, "(j) Electric utility hook-up 6 per day", [], (.fact "(j) Electric utility hook-up 6 per day"), .nonoperative, 287233⟩,
  -- (k) Water utility hook-up 4 per day
  ⟨.statement, "", .yes, .no, "(k) Water utility hook-up 4 per day", [], (.fact "(k) Water utility hook-up 4 per day"), .nonoperative, 287234⟩,
  -- (l) Sewer utility hook-up 5 per day
  ⟨.statement, "", .yes, .no, "(l) Sewer utility hook-up 5 per day", [], (.fact "(l) Sewer utility hook-up 5 per day"), .nonoperative, 287235⟩,
  -- (m) Group campsites, MA resident 35 per day for 1-25 persons;
  ⟨.statement, "", .yes, .no, "(m) Group campsites, MA resident 35 per day for 1-25 persons;", [], (.fact "(m) Group campsites, MA resident 35 per day for 1-25 persons;"), .nonoperative, 287236⟩,
  -- more than 25 persons, $1 per person per day
  ⟨.statement, "", .yes, .no, "more than 25 persons, $1 per person per day", [], (.fact "more than 25 persons, $1 per person per day"), .nonoperative, 287237⟩,
  -- (n) Group campsites, nonresident 100 per day for 1-25 persons;
  ⟨.statement, "", .yes, .no, "(n) Group campsites, nonresident 100 per day for 1-25 persons;", [], (.fact "(n) Group campsites, nonresident 100 per day for 1-25 persons;"), .nonoperative, 287238⟩,
  -- more than 25 persons, $2 per person per day
  ⟨.statement, "", .yes, .no, "more than 25 persons, $2 per person per day", [], (.fact "more than 25 persons, $2 per person per day"), .nonoperative, 287239⟩,
  -- (o) Safari field camping 20 per unit per day
  ⟨.statement, "", .yes, .no, "(o) Safari field camping 20 per unit per day", [], (.fact "(o) Safari field camping 20 per unit per day"), .nonoperative, 287240⟩,
  -- (p) Cabin - one-room, nonresident 130 per day
  ⟨.statement, "", .yes, .no, "(p) Cabin - one-room, nonresident 130 per day", [], (.fact "(p) Cabin - one-room, nonresident 130 per day"), .nonoperative, 287241⟩,
  -- (q) Cabin - one-room, MA resident 50 per day
  ⟨.statement, "", .yes, .no, "(q) Cabin - one-room, MA resident 50 per day", [], (.fact "(q) Cabin - one-room, MA resident 50 per day"), .nonoperative, 287242⟩
]
def art16013p32 : Array Rule := #[
  -- (r) Cabin - two-room, nonresident 150 per day
  ⟨.statement, "", .yes, .no, "(r) Cabin - two-room, nonresident 150 per day", [], (.fact "(r) Cabin - two-room, nonresident 150 per day"), .nonoperative, 287243⟩,
  -- (s) Cabin - two-room, MA resident 60 per day
  ⟨.statement, "", .yes, .no, "(s) Cabin - two-room, MA resident 60 per day", [], (.fact "(s) Cabin - two-room, MA resident 60 per day"), .nonoperative, 287244⟩,
  -- (t) Cabin - three-room, nonresident 170 per day
  ⟨.statement, "", .yes, .no, "(t) Cabin - three-room, nonresident 170 per day", [], (.fact "(t) Cabin - three-room, nonresident 170 per day"), .nonoperative, 287245⟩,
  -- (u) Cabin - three-room, MA resident 75 per day
  ⟨.statement, "", .yes, .no, "(u) Cabin - three-room, MA resident 75 per day", [], (.fact "(u) Cabin - three-room, MA resident 75 per day"), .nonoperative, 287246⟩,
  -- (v) Yurt - small, nonresident 120 per day
  ⟨.statement, "", .yes, .no, "(v) Yurt - small, nonresident 120 per day", [], (.fact "(v) Yurt - small, nonresident 120 per day"), .nonoperative, 287247⟩,
  -- (w) Yurt - small, MA resident 45 per day
  ⟨.statement, "", .yes, .no, "(w) Yurt - small, MA resident 45 per day", [], (.fact "(w) Yurt - small, MA resident 45 per day"), .nonoperative, 287248⟩,
  -- (x) Yurt - large, nonresident 140 per day
  ⟨.statement, "", .yes, .no, "(x) Yurt - large, nonresident 140 per day", [], (.fact "(x) Yurt - large, nonresident 140 per day"), .nonoperative, 287249⟩,
  -- (y) Yurt - large, MA resident $55 per day
  ⟨.statement, "", .yes, .no, "(y) Yurt - large, MA resident $55 per day", [], (.fact "(y) Yurt - large, MA resident $55 per day"), .nonoperative, 287250⟩,
  -- (z) Yurt/Cabin - group, nonresident 230 per day
  ⟨.statement, "", .yes, .no, "(z) Yurt/Cabin - group, nonresident 230 per day", [], (.fact "(z) Yurt/Cabin - group, nonresident 230 per day"), .nonoperative, 287251⟩,
  -- (aa) Yurt/Cabin - group, MA resident 90 per day
  ⟨.statement, "", .yes, .no, "(aa) Yurt/Cabin - group, MA resident 90 per day", [], (.fact "(aa) Yurt/Cabin - group, MA resident 90 per day"), .nonoperative, 287252⟩,
  -- (bb) Day visitor parking 8 per vehicle per day
  ⟨.statement, "", .yes, .no, "(bb) Day visitor parking 8 per vehicle per day", [], (.fact "(bb) Day visitor parking 8 per vehicle per day"), .nonoperative, 287253⟩,
  -- (cc) Dump station use (non-campers) 20 per day
  ⟨.statement, "", .yes, .no, "(cc) Dump station use (non-campers) 20 per day", [], (.fact "(cc) Dump station use (non-campers) 20 per day"), .nonoperative, 287254⟩,
  -- (dd) Firewood up to $7 per bundle (ee) Reservation cancellation/transfer 10
  ⟨.statement, "", .yes, .no, "(dd) Firewood up to $7 per bundle (ee) Reservation cancellation/transfer 10", [], (.fact "(dd) Firewood up to $7 per bundle (ee) Reservation cancellation/transfer 10"), .nonoperative, 287255⟩,
  -- (ff) Coin-operated shower .25 per three minutes
  ⟨.statement, "", .yes, .no, "(ff) Coin-operated shower .25 per three minutes", [], (.fact "(ff) Coin-operated shower .25 per three minutes"), .nonoperative, 287256⟩,
  -- (5) Parking - Day Use (a) Car - ocean beaches, nonresident 40 per day
  ⟨.statement, "", .yes, .no, "(5) Parking - Day Use (a) Car - ocean beaches, nonresident 40 per day", [], (.fact "(5) Parking - Day Use (a) Car - ocean beaches, nonresident 40 per day"), .nonoperative, 287257⟩,
  -- (b) Car - ocean beaches, MA resident up to $12 per day
  ⟨.statement, "", .yes, .no, "(b) Car - ocean beaches, MA resident up to $12 per day", [], (.fact "(b) Car - ocean beaches, MA resident up to $12 per day"), .nonoperative, 287258⟩,
  -- (c) Car - inland beaches, nonresident 30 per day
  ⟨.statement, "", .yes, .no, "(c) Car - inland beaches, nonresident 30 per day", [], (.fact "(c) Car - inland beaches, nonresident 30 per day"), .nonoperative, 287259⟩,
  -- (d) Car - inland beaches, MA resident 8 per day
  ⟨.statement, "", .yes, .no, "(d) Car - inland beaches, MA resident 8 per day", [], (.fact "(d) Car - inland beaches, MA resident 8 per day"), .nonoperative, 287260⟩,
  -- (e) Car - scenic and historic areas, nonresident 20 per day
  ⟨.statement, "", .yes, .no, "(e) Car - scenic and historic areas, nonresident 20 per day", [], (.fact "(e) Car - scenic and historic areas, nonresident 20 per day"), .nonoperative, 287261⟩,
  -- (f) Car - scenic and historic areas, MA resident up to $5 per day
  ⟨.statement, "", .yes, .no, "(f) Car - scenic and historic areas, MA resident up to $5 per day", [], (.fact "(f) Car - scenic and historic areas, MA resident up to $5 per day"), .nonoperative, 287262⟩,
  -- (g) Bus - ocean beaches 50 per day
  ⟨.statement, "", .yes, .no, "(g) Bus - ocean beaches 50 per day", [], (.fact "(g) Bus - ocean beaches 50 per day"), .nonoperative, 287263⟩,
  -- (h) Bus - inland beaches, scenic and historic areas 35 per day
  ⟨.statement, "", .yes, .no, "(h) Bus - inland beaches, scenic and historic areas 35 per day", [], (.fact "(h) Bus - inland beaches, scenic and historic areas 35 per day"), .nonoperative, 287264⟩,
  -- (i) Youth group bus pass - single visit 20
  ⟨.statement, "", .yes, .no, "(i) Youth group bus pass - single visit 20", [], (.fact "(i) Youth group bus pass - single visit 20"), .nonoperative, 287265⟩,
  -- (j) Youth group bus pass - ten visits 120
  ⟨.statement, "", .yes, .no, "(j) Youth group bus pass - ten visits 120", [], (.fact "(j) Youth group bus pass - ten visits 120"), .nonoperative, 287266⟩
]
def art16013p33 : Array Rule := #[
  -- (k) Season pass, MA resident 60 per season
  ⟨.statement, "", .yes, .no, "(k) Season pass, MA resident 60 per season", [], (.fact "(k) Season pass, MA resident 60 per season"), .nonoperative, 287267⟩,
  -- (l) Season pass - second vehicle 25 per season
  ⟨.statement, "", .yes, .no, "(l) Season pass - second vehicle 25 per season", [], (.fact "(l) Season pass - second vehicle 25 per season"), .nonoperative, 287268⟩,
  -- (m) Commuter parking (designated locations) up to $10 per day
  ⟨.statement, "", .yes, .no, "(m) Commuter parking (designated locations) up to $10 per day", [], (.fact "(m) Commuter parking (designated locations) up to $10 per day"), .nonoperative, 287269⟩,
  -- (n) Hourly parking rate $1.25 per day
  ⟨.statement, "", .yes, .no, "(n) Hourly parking rate $1.25 per day", [], (.fact "(n) Hourly parking rate $1.25 per day"), .nonoperative, 287270⟩,
  -- (o) Special Rates: 1. Senior Citizens.
  ⟨.statement, "", .yes, .no, "(o) Special Rates: 1. Senior Citizens.", [], (.fact "(o) Special Rates: 1. Senior Citizens."), .nonoperative, 287271⟩,
  -- Day Use Parking fees shall be waived for all Massachusetts senior citizens displaying a current and valid Massachusetts State Parks and Recreation Senior Citizen Pass.
  ⟨.duty, "Day Use Parking fees", .yes, .no, "be waived for all Massachusetts senior citizens displaying a current and valid Massachusetts State Parks and Recreation Senior Citizen Pass", [], (.fact "be waived for all Massachusetts senior citizens displaying a current and valid Massachusetts State Parks and Recreation Senior Citizen Pass"), .review, 287272⟩,
  -- Passes shall be provided for a one-time fee of $10 per pass.
  ⟨.duty, "Passes", .yes, .no, "be provided for a one-time fee of $10 per pass", [], (.fact "be provided for a one-time fee of $10 per pass"), .review, 287273⟩,
  -- Senior Citizen passes shall be issued at DCR forests, parks, and reservations where parking fees are collected and at DCR regional offices.
  ⟨.duty, "Senior Citizen passes", (.fact "where parking fees are collected and at DCR regional offices"), .no, "be issued at DCR forests, parks, and reservations", [], (.fact "be issued at DCR forests, parks, and reservations"), .review, 287274⟩,
  -- All Massachusetts residents 62 years of age or older are eligible to receive the Massachusetts State Parks and Recreation Senior Citizen Pass upon presentation of a duly issued Massachusetts driver's license or other suitable documentation of age and residence.
  ⟨.right, "All Massachusetts residents 62 years of age or older", (.fact "upon presentation of a duly issued Massachusetts driver's license or other suitable documentation of age and residence"), .no, "to receive the Massachusetts State Parks and Recreation Senior Citizen Pass", [], (.fact "to receive the Massachusetts State Parks and Recreation Senior Citizen Pass"), .review, 287275⟩,
  -- 2. Handicapped Person or Disabled Veteran.
  ⟨.statement, "", .yes, .no, "2. Handicapped Person or Disabled Veteran.", [], (.fact "2. Handicapped Person or Disabled Veteran."), .nonoperative, 287276⟩,
  -- A disabled veteran or a handicapped person whose vehicle bears the distinctive type number plate or designated handicapped hang tag authorized by M.G.L. c. 90 shall not be required to pay the day use parking fees imposed under 801 CMR 4.02[302](5)(a), (b), (c), (d), (e) and/or (f).
  ⟨.ban, "A disabled veteran or a handicapped person", (.fact "whose vehicle bears the distinctive type number plate or designated handicapped hang tag authorized by M.G.L. c. 90"), .no, "be required to pay the day use parking fees imposed under 801 CMR 4.02[302](5)(a), (b), (c), (d), (e) and/or (f)", [], (.fact "be required to pay the day use parking fees imposed under 801 CMR 4.02[302](5)(a), (b), (c), (d), (e) and/or (f)"), .review, 287277⟩,
  -- (6) Special Services and Facilities
  ⟨.statement, "", .yes, .no, "(6) Special Services and Facilities", [], (.fact "(6) Special Services and Facilities"), .nonoperative, 287278⟩,
  -- (a) Small picnic pavilion 65 per day
  ⟨.statement, "", .yes, .no, "(a) Small picnic pavilion 65 per day", [], (.fact "(a) Small picnic pavilion 65 per day"), .nonoperative, 287279⟩,
  -- (b) Large picnic pavilion 175 per day
  ⟨.statement, "", .yes, .no, "(b) Large picnic pavilion 175 per day", [], (.fact "(b) Large picnic pavilion 175 per day"), .nonoperative, 287280⟩,
  -- (c) Group picnic area 50 per day (d) Meeting or function room;
  ⟨.statement, "", .yes, .no, "(c) Group picnic area 50 per day (d) Meeting or function room;", [], (.fact "(c) Group picnic area 50 per day (d) Meeting or function room;"), .nonoperative, 287281⟩,
  -- recreational building 50 per 4-hour period
  ⟨.statement, "", .yes, .no, "recreational building 50 per 4-hour period", [], (.fact "recreational building 50 per 4-hour period"), .nonoperative, 287282⟩,
  -- (e) Swimming pool rental 50 per hour
  ⟨.statement, "", .yes, .no, "(e) Swimming pool rental 50 per hour", [], (.fact "(e) Swimming pool rental 50 per hour"), .nonoperative, 287283⟩,
  -- (f) Cass Recreation Center: 1. Half arena 25 per hour ($100 per day max) 2.
  ⟨.statement, "", .yes, .no, "(f) Cass Recreation Center: 1. Half arena 25 per hour ($100 per day max) 2.", [], (.fact "(f) Cass Recreation Center: 1. Half arena 25 per hour ($100 per day max) 2."), .nonoperative, 287284⟩,
  -- Full arena 50 per hour ($200 per day max) 3.
  ⟨.statement, "", .yes, .no, "Full arena 50 per hour ($200 per day max) 3.", [], (.fact "Full arena 50 per hour ($200 per day max) 3."), .nonoperative, 287285⟩,
  -- Entire facility 100 per hour ($500 per day max)
  ⟨.statement, "", .yes, .no, "Entire facility 100 per hour ($500 per day max)", [], (.fact "Entire facility 100 per hour ($500 per day max)"), .nonoperative, 287286⟩,
  -- (g) Athletic fields [Rental periods: 9:00 A.M.-12:00 P.M.;
  ⟨.statement, "", .yes, .no, "(g) Athletic fields [Rental periods: 9:00 A.M.-12:00 P.M.;", [], (.fact "(g) Athletic fields [Rental periods: 9:00 A.M.-12:00 P.M.;"), .nonoperative, 287287⟩,
  -- 12:00 P.M.-3:00 P.M.; 3:00 P.M.-5:00 P.M.;
  ⟨.statement, "", .yes, .no, "12:00 P.M.-3:00 P.M.; 3:00 P.M.-5:00 P.M.;", [], (.fact "12:00 P.M.-3:00 P.M.; 3:00 P.M.-5:00 P.M.;"), .nonoperative, 287288⟩,
  -- 5:00 P.M.-7:00 P.M.; 7:00 P.M.-9:00 P.M.;
  ⟨.statement, "", .yes, .no, "5:00 P.M.-7:00 P.M.; 7:00 P.M.-9:00 P.M.;", [], (.fact "5:00 P.M.-7:00 P.M.; 7:00 P.M.-9:00 P.M.;"), .nonoperative, 287289⟩,
  -- 9:00 P.M.-11:00 P.M. (late evening field use may only be scheduled on lighted fields and when neighborhood disturbance is not a concern)] 1.
  ⟨.permission, "9:00 P.M.-11:00 P.M. (late evening field use", (.fact "when neighborhood disturbance is not a concern)] 1"), .no, "only be scheduled on lighted fields and", [], (.fact "only be scheduled on lighted fields and"), .review, 287290⟩
]
def art16013p34 : Array Rule := #[
  -- Daily rental 40 per rental period 2.
  ⟨.statement, "", .yes, .no, "Daily rental 40 per rental period 2.", [], (.fact "Daily rental 40 per rental period 2."), .nonoperative, 287291⟩,
  -- Electrical surcharge 50 per hour electrical charge is added for use of field lights (for daily and seasonal rentals) 3.
  ⟨.statement, "", .yes, .no, "Electrical surcharge 50 per hour electrical charge is added for use of field lights (for daily and seasonal rentals) 3.", [], (.fact "Electrical surcharge 50 per hour electrical charge is added for use of field lights (for daily and seasonal rentals) 3."), .nonoperative, 287292⟩,
  -- Seasonal rental $200 per field per rental period for the season [Note: a season is approximately ten weeks in length and varies due to weather and other factors.
  ⟨.statement, "", .yes, .no, "Seasonal rental $200 per field per rental period for the season [Note: a season is approximately ten weeks in length and varies due to weather and other factors.", [], (.fact "Seasonal rental $200 per field per rental period for the season [Note: a season is approximately ten weeks in length and varies due to weather and other factors."), .nonoperative, 287293⟩,
  -- Sports seasons generally are spring (early April to mid-June), summer (mid-June to late August), and fall (late August to early November).
  ⟨.statement, "", .yes, .no, "Sports seasons generally are spring (early April to mid-June), summer (mid-June to late August), and fall (late August to early November).", [], (.fact "Sports seasons generally are spring (early April to mid-June), summer (mid-June to late August), and fall (late August to early November)."), .nonoperative, 287294⟩,
  -- Rules and regulations pertaining to the use of DCR athletic field are at 302 CMR 12.00: Parks and Recreation.]
  ⟨.statement, "", .yes, .no, "Rules and regulations pertaining to the use of DCR athletic field are at 302 CMR 12.00: Parks and Recreation.]", [], (.fact "Rules and regulations pertaining to the use of DCR athletic field are at 302 CMR 12.00: Parks and Recreation.]"), .nonoperative, 287295⟩,
  -- (h) Outdoor event venue rentals (commercial applicants) 1.
  ⟨.statement, "", .yes, .no, "(h) Outdoor event venue rentals (commercial applicants) 1.", [], (.fact "(h) Outdoor event venue rentals (commercial applicants) 1."), .nonoperative, 287296⟩,
  -- Small event (100-500 people) 250 per day 2.
  ⟨.statement, "", .yes, .no, "Small event (100-500 people) 250 per day 2.", [], (.fact "Small event (100-500 people) 250 per day 2."), .nonoperative, 287297⟩,
  -- Mid-size event (501-1,500 people) 1000 per day 3.
  ⟨.statement, "", .yes, .no, "Mid-size event (501-1,500 people) 1000 per day 3.", [], (.fact "Mid-size event (501-1,500 people) 1000 per day 3."), .nonoperative, 287298⟩,
  -- Large event (1,501-10,000 people) 2000 per day
  ⟨.statement, "", .yes, .no, "Large event (1,501-10,000 people) 2000 per day", [], (.fact "Large event (1,501-10,000 people) 2000 per day"), .nonoperative, 287299⟩,
  -- (7) Marine Activities (a) Non-commercial floats and piers located on lakefronts 100 annual
  ⟨.statement, "", .yes, .no, "(7) Marine Activities (a) Non-commercial floats and piers located on lakefronts 100 annual", [], (.fact "(7) Marine Activities (a) Non-commercial floats and piers located on lakefronts 100 annual"), .nonoperative, 287300⟩,
  -- (b) Non-commercial moorings for boats on lakes 80 annual
  ⟨.statement, "", .yes, .no, "(b) Non-commercial moorings for boats on lakes 80 annual", [], (.fact "(b) Non-commercial moorings for boats on lakes 80 annual"), .nonoperative, 287301⟩,
  -- (c) Non-commercial moorings in Charles River Basin 6 per foot per season
  ⟨.statement, "", .yes, .no, "(c) Non-commercial moorings in Charles River Basin 6 per foot per season", [], (.fact "(c) Non-commercial moorings in Charles River Basin 6 per foot per season"), .nonoperative, 287302⟩,
  -- (d) Non-commercial swimming floats on lakefronts 60 annual
  ⟨.statement, "", .yes, .no, "(d) Non-commercial swimming floats on lakefronts 60 annual", [], (.fact "(d) Non-commercial swimming floats on lakefronts 60 annual"), .nonoperative, 287303⟩,
  -- (e) Commercial docking permit 250 annual
  ⟨.statement, "", .yes, .no, "(e) Commercial docking permit 250 annual", [], (.fact "(e) Commercial docking permit 250 annual"), .nonoperative, 287304⟩,
  -- (8) Cottages and Structures (a) Myles Standish State Forest - Fearings Pond 1620 annual
  ⟨.statement, "", .yes, .no, "(8) Cottages and Structures (a) Myles Standish State Forest - Fearings Pond 1620 annual", [], (.fact "(8) Cottages and Structures (a) Myles Standish State Forest - Fearings Pond 1620 annual"), .nonoperative, 287305⟩,
  -- (b) Myles Standish State Forest - College Pond, Curlew Pond, Rocky Pond, Widgeon Pond 3800 annual
  ⟨.statement, "", .yes, .no, "(b) Myles Standish State Forest - College Pond, Curlew Pond, Rocky Pond, Widgeon Pond 3800 annual", [], (.fact "(b) Myles Standish State Forest - College Pond, Curlew Pond, Rocky Pond, Widgeon Pond 3800 annual"), .nonoperative, 287306⟩,
  -- (c) Ashmere Lake - cottage 900 annual
  ⟨.statement, "", .yes, .no, "(c) Ashmere Lake - cottage 900 annual", [], (.fact "(c) Ashmere Lake - cottage 900 annual"), .nonoperative, 287307⟩,
  -- (d) Peddocks Island, Boston Harbor Islands - Cottage 400 annual
  ⟨.statement, "", .yes, .no, "(d) Peddocks Island, Boston Harbor Islands - Cottage 400 annual", [], (.fact "(d) Peddocks Island, Boston Harbor Islands - Cottage 400 annual"), .nonoperative, 287308⟩,
  -- (9) Ice Skating Rinks (a) DCR-operated Rinks 1.
  ⟨.statement, "", .yes, .no, "(9) Ice Skating Rinks (a) DCR-operated Rinks 1.", [], (.fact "(9) Ice Skating Rinks (a) DCR-operated Rinks 1."), .nonoperative, 287309⟩,
  -- Peak Hour Ice Rentals: i. Youth hockey organizations - large rink only 200 per 50-minute period ii.
  ⟨.statement, "", .yes, .no, "Peak Hour Ice Rentals: i. Youth hockey organizations - large rink only 200 per 50-minute period ii.", [], (.fact "Peak Hour Ice Rentals: i. Youth hockey organizations - large rink only 200 per 50-minute period ii."), .nonoperative, 287310⟩,
  -- Youth hockey organizations - large and small rink 225 per 50-minute period iii.
  ⟨.statement, "", .yes, .no, "Youth hockey organizations - large and small rink 225 per 50-minute period iii.", [], (.fact "Youth hockey organizations - large and small rink 225 per 50-minute period iii."), .nonoperative, 287311⟩,
  -- Municipally-funded organizations and secondary schools - large rink only 200 per 50- minute period iv.
  ⟨.statement, "", .yes, .no, "Municipally-funded organizations and secondary schools - large rink only 200 per 50- minute period iv.", [], (.fact "Municipally-funded organizations and secondary schools - large rink only 200 per 50- minute period iv."), .nonoperative, 287312⟩,
  -- Municipally-funded organizations and Secondary schools - large and small rink 225 per 50-minute period v.
  ⟨.statement, "", .yes, .no, "Municipally-funded organizations and Secondary schools - large and small rink 225 per 50-minute period v.", [], (.fact "Municipally-funded organizations and Secondary schools - large and small rink 225 per 50-minute period v."), .nonoperative, 287313⟩,
  -- Individuals - large rink only 225 per 50-minute period vi.
  ⟨.statement, "", .yes, .no, "Individuals - large rink only 225 per 50-minute period vi.", [], (.fact "Individuals - large rink only 225 per 50-minute period vi."), .nonoperative, 287314⟩
]
def art16013p35 : Array Rule := #[
  -- Individuals - large and small rink 250 per 50-minute period vii.
  ⟨.statement, "", .yes, .no, "Individuals - large and small rink 250 per 50-minute period vii.", [], (.fact "Individuals - large and small rink 250 per 50-minute period vii."), .nonoperative, 287315⟩,
  -- Other organizations and commercial entities - large rink only 225 per 50-minute period viii.
  ⟨.statement, "", .yes, .no, "Other organizations and commercial entities - large rink only 225 per 50-minute period viii.", [], (.fact "Other organizations and commercial entities - large rink only 225 per 50-minute period viii."), .nonoperative, 287316⟩,
  -- Other organizations and commercial entities - large and small rink 250 per 50-minute period ix.
  ⟨.statement, "", .yes, .no, "Other organizations and commercial entities - large and small rink 250 per 50-minute period ix.", [], (.fact "Other organizations and commercial entities - large and small rink 250 per 50-minute period ix."), .nonoperative, 287317⟩,
  -- Rental of small ice rink only 80 per 50-minute period x.
  ⟨.statement, "", .yes, .no, "Rental of small ice rink only 80 per 50-minute period x.", [], (.fact "Rental of small ice rink only 80 per 50-minute period x."), .nonoperative, 287318⟩,
  -- Colleges and college-funded organizations - large rink only 225 per 50-minute period xi.
  ⟨.statement, "", .yes, .no, "Colleges and college-funded organizations - large rink only 225 per 50-minute period xi.", [], (.fact "Colleges and college-funded organizations - large rink only 225 per 50-minute period xi."), .nonoperative, 287319⟩,
  -- Colleges and college-funded organizations - large and small rink 250 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), "peak" hours occur Monday through Friday from 3:00 P.M. to close;
  ⟨.statement, "", .yes, .no, "Colleges and college-funded organizations - large and small rink 250 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), \"peak\" hours occur Monday through Friday from 3:00 P.M. to close;", [], (.fact "Colleges and college-funded organizations - large and small rink 250 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), \"peak\" hours occur Monday through Friday from 3:00 P.M. to close;"), .nonoperative, 287320⟩,
  -- weekends and holidays from 7:00 A.M. to close.
  ⟨.statement, "", .yes, .no, "weekends and holidays from 7:00 A.M. to close.", [], (.fact "weekends and holidays from 7:00 A.M. to close."), .nonoperative, 287321⟩,
  -- For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), rates are based on minimum 50-minute periods and will be pro-rated for longer periods.
  ⟨.procedure, "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), rates", .yes, .no, "minimum 50-minute periods and will be pro-rated for longer periods", [], (.fact "minimum 50-minute periods and will be pro-rated for longer periods"), .review, 287322⟩,
  -- 2. Off-peak Hour Ice Rink Rentals: i.
  ⟨.statement, "", .yes, .no, "2. Off-peak Hour Ice Rink Rentals: i.", [], (.fact "2. Off-peak Hour Ice Rink Rentals: i."), .nonoperative, 287323⟩,
  -- Youth hockey organizations - large rink only $175 per 50 minute period ii.
  ⟨.statement, "", .yes, .no, "Youth hockey organizations - large rink only $175 per 50 minute period ii.", [], (.fact "Youth hockey organizations - large rink only $175 per 50 minute period ii."), .nonoperative, 287324⟩,
  -- Youth hockey organizations - large and small rink 200 per 50-minute period iii.
  ⟨.statement, "", .yes, .no, "Youth hockey organizations - large and small rink 200 per 50-minute period iii.", [], (.fact "Youth hockey organizations - large and small rink 200 per 50-minute period iii."), .nonoperative, 287325⟩,
  -- Municipally-funded organizations and secondary schools - large rink only 175 per 50-minute period iv.
  ⟨.statement, "", .yes, .no, "Municipally-funded organizations and secondary schools - large rink only 175 per 50-minute period iv.", [], (.fact "Municipally-funded organizations and secondary schools - large rink only 175 per 50-minute period iv."), .nonoperative, 287326⟩,
  -- Municipally-funded organizations and secondary schools - large and small rink 200 per 50-minute period v.
  ⟨.statement, "", .yes, .no, "Municipally-funded organizations and secondary schools - large and small rink 200 per 50-minute period v.", [], (.fact "Municipally-funded organizations and secondary schools - large and small rink 200 per 50-minute period v."), .nonoperative, 287327⟩,
  -- Individuals - large rink only 200 per 50-minute period vi.
  ⟨.statement, "", .yes, .no, "Individuals - large rink only 200 per 50-minute period vi.", [], (.fact "Individuals - large rink only 200 per 50-minute period vi."), .nonoperative, 287328⟩,
  -- Individuals - large and small rink $235 per 50-minute period vii.
  ⟨.statement, "", .yes, .no, "Individuals - large and small rink $235 per 50-minute period vii.", [], (.fact "Individuals - large and small rink $235 per 50-minute period vii."), .nonoperative, 287329⟩,
  -- Other organizations and commercial entities - large rink only 200 per 50-minute period viii.
  ⟨.statement, "", .yes, .no, "Other organizations and commercial entities - large rink only 200 per 50-minute period viii.", [], (.fact "Other organizations and commercial entities - large rink only 200 per 50-minute period viii."), .nonoperative, 287330⟩,
  -- Other organizations and commercial entities - large and small rink 235 per 50-minute period ix.
  ⟨.statement, "", .yes, .no, "Other organizations and commercial entities - large and small rink 235 per 50-minute period ix.", [], (.fact "Other organizations and commercial entities - large and small rink 235 per 50-minute period ix."), .nonoperative, 287331⟩,
  -- Rental of small ice rink only 80 per 50-minute period x.
  ⟨.statement, "", .yes, .no, "Rental of small ice rink only 80 per 50-minute period x.", [], (.fact "Rental of small ice rink only 80 per 50-minute period x."), .nonoperative, 287332⟩,
  -- Colleges and college-funded organizations - large rink only 200 per 50-minute period xi.
  ⟨.statement, "", .yes, .no, "Colleges and college-funded organizations - large rink only 200 per 50-minute period xi.", [], (.fact "Colleges and college-funded organizations - large rink only 200 per 50-minute period xi."), .nonoperative, 287333⟩,
  -- Colleges and college-funded organizations - large and small rink 235 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), "off-peak"hours occur Mondaythrough Fridaybefore 3:00 P.M.;
  ⟨.statement, "", .yes, .no, "Colleges and college-funded organizations - large and small rink 235 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), \"off-peak\"hours occur Mondaythrough Fridaybefore 3:00 P.M.;", [], (.fact "Colleges and college-funded organizations - large and small rink 235 per 50-minute period For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), \"off-peak\"hours occur Mondaythrough Fridaybefore 3:00 P.M.;"), .nonoperative, 287334⟩,
  -- weekends and holidays before 7:00 A.M.
  ⟨.statement, "", .yes, .no, "weekends and holidays before 7:00 A.M.", [], (.fact "weekends and holidays before 7:00 A.M."), .nonoperative, 287335⟩,
  -- For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), rates are based on minimum 50-minute periods and will be pro-rated for longer periods 3.
  ⟨.procedure, "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(9), rates", .yes, .no, "minimum 50-minute periods and will be pro-rated for longer periods 3", [], (.fact "minimum 50-minute periods and will be pro-rated for longer periods 3"), .review, 287336⟩,
  -- Energy surcharge (April 15th - October 31st) 25 per 50-minute period (applies to all usage) 4.
  ⟨.scope, "Energy surcharge (April 15th - October 31st) 25 per 50-minute period (", .yes, .no, "all usage) 4", [], (.fact "all usage) 4"), .draft, 287337⟩,
  -- Off-season facility rental (no ice) 150 per event
  ⟨.statement, "", .yes, .no, "Off-season facility rental (no ice) 150 per event", [], (.fact "Off-season facility rental (no ice) 150 per event"), .nonoperative, 287338⟩
]
def art16013p36 : Array Rule := #[
  -- (b) Public skating at rinks operating under permits up to $5 per person per session
  ⟨.statement, "", .yes, .no, "(b) Public skating at rinks operating under permits up to $5 per person per session", [], (.fact "(b) Public skating at rinks operating under permits up to $5 per person per session"), .nonoperative, 287339⟩,
  -- (10) Golf Courses (Leo J. Martin and Ponkapoag)
  ⟨.statement, "", .yes, .no, "(10) Golf Courses (Leo J. Martin and Ponkapoag)", [], (.fact "(10) Golf Courses (Leo J. Martin and Ponkapoag)"), .nonoperative, 287340⟩,
  -- (a) Season Tickets (season tickets honored at either/both golf courses) 1.
  ⟨.statement, "", .yes, .no, "(a) Season Tickets (season tickets honored at either/both golf courses) 1.", [], (.fact "(a) Season Tickets (season tickets honored at either/both golf courses) 1."), .nonoperative, 287341⟩,
  -- Seven-day Season Ticket 875 annual 2.
  ⟨.statement, "", .yes, .no, "Seven-day Season Ticket 875 annual 2.", [], (.fact "Seven-day Season Ticket 875 annual 2."), .nonoperative, 287342⟩,
  -- Five-day Season Ticket (Mon. - Fri.) 650 annual 3.
  ⟨.statement, "", .yes, .no, "Five-day Season Ticket (Mon. - Fri.) 650 annual 3.", [], (.fact "Five-day Season Ticket (Mon. - Fri.) 650 annual 3."), .nonoperative, 287343⟩,
  -- Five-day Season Ticket for Seniors (Mon. - Fri.) 475 annual 4.
  ⟨.statement, "", .yes, .no, "Five-day Season Ticket for Seniors (Mon. - Fri.) 475 annual 4.", [], (.fact "Five-day Season Ticket for Seniors (Mon. - Fri.) 475 annual 4."), .nonoperative, 287344⟩,
  -- Seven-day Season Ticket for Juniors 175 annual
  ⟨.statement, "", .yes, .no, "Seven-day Season Ticket for Juniors 175 annual", [], (.fact "Seven-day Season Ticket for Juniors 175 annual"), .nonoperative, 287345⟩,
  -- (b) Greens Fees - Weekdays (non-holidays) 1.
  ⟨.statement, "", .yes, .no, "(b) Greens Fees - Weekdays (non-holidays) 1.", [], (.fact "(b) Greens Fees - Weekdays (non-holidays) 1."), .nonoperative, 287346⟩,
  -- 18 holes - Adults (Mon. - Thurs.) 27 2.
  ⟨.statement, "", .yes, .no, "18 holes - Adults (Mon. - Thurs.) 27 2.", [], (.fact "18 holes - Adults (Mon. - Thurs.) 27 2."), .nonoperative, 287347⟩,
  -- Nine holes -Adults (Mon. - Thurs.) 19 3.
  ⟨.statement, "", .yes, .no, "Nine holes -Adults (Mon. - Thurs.) 19 3.", [], (.fact "Nine holes -Adults (Mon. - Thurs.) 19 3."), .nonoperative, 287348⟩,
  -- 18 holes- Seniors (Mon. - Thurs.) 17 4.
  ⟨.statement, "", .yes, .no, "18 holes- Seniors (Mon. - Thurs.) 17 4.", [], (.fact "18 holes- Seniors (Mon. - Thurs.) 17 4."), .nonoperative, 287349⟩,
  -- Nine holes - Seniors (Mon.- Thurs.) 15 5.
  ⟨.statement, "", .yes, .no, "Nine holes - Seniors (Mon.- Thurs.) 15 5.", [], (.fact "Nine holes - Seniors (Mon.- Thurs.) 15 5."), .nonoperative, 287350⟩,
  -- 18 holes - Juniors (Mon. - Thurs.) 10 6.
  ⟨.statement, "", .yes, .no, "18 holes - Juniors (Mon. - Thurs.) 10 6.", [], (.fact "18 holes - Juniors (Mon. - Thurs.) 10 6."), .nonoperative, 287351⟩,
  -- Nine holes - Juniors (Mon. - Thurs.) 8 7.
  ⟨.statement, "", .yes, .no, "Nine holes - Juniors (Mon. - Thurs.) 8 7.", [], (.fact "Nine holes - Juniors (Mon. - Thurs.) 8 7."), .nonoperative, 287352⟩,
  -- Twilight (2½ hours before dusk ) (Mon. - Thurs.) 12
  ⟨.statement, "", .yes, .no, "Twilight (2½ hours before dusk ) (Mon. - Thurs.) 12", [], (.fact "Twilight (2½ hours before dusk ) (Mon. - Thurs.) 12"), .nonoperative, 287353⟩,
  -- (c) Greens Fees - Weekends and Holidays 1.
  ⟨.statement, "", .yes, .no, "(c) Greens Fees - Weekends and Holidays 1.", [], (.fact "(c) Greens Fees - Weekends and Holidays 1."), .nonoperative, 287354⟩,
  -- 18 holes - Fri., Sat., Sun., holidays 30 2.
  ⟨.statement, "", .yes, .no, "18 holes - Fri., Sat., Sun., holidays 30 2.", [], (.fact "18 holes - Fri., Sat., Sun., holidays 30 2."), .nonoperative, 287355⟩,
  -- Nine holes - Fri., Sat., Sun., holidays 19 3.
  ⟨.statement, "", .yes, .no, "Nine holes - Fri., Sat., Sun., holidays 19 3.", [], (.fact "Nine holes - Fri., Sat., Sun., holidays 19 3."), .nonoperative, 287356⟩,
  -- Twilight (2½ hours before dusk) - Fri., Sat., Sun., holidays 12
  ⟨.statement, "", .yes, .no, "Twilight (2½ hours before dusk) - Fri., Sat., Sun., holidays 12", [], (.fact "Twilight (2½ hours before dusk) - Fri., Sat., Sun., holidays 12"), .nonoperative, 287357⟩,
  -- (d) Cart Rentals (all rates are per person) 1.
  ⟨.statement, "", .yes, .no, "(d) Cart Rentals (all rates are per person) 1.", [], (.fact "(d) Cart Rentals (all rates are per person) 1."), .nonoperative, 287358⟩,
  -- Special seasonal rates: April 1st - May 15th;
  ⟨.statement, "", .yes, .no, "Special seasonal rates: April 1st - May 15th;", [], (.fact "Special seasonal rates: April 1st - May 15th;"), .nonoperative, 287359⟩,
  -- Sept. 15th - end of season a. Cart Rental + Greens Fee for 18 holes - Mon.-Thurs.
  ⟨.statement, "", .yes, .no, "Sept. 15th - end of season a. Cart Rental + Greens Fee for 18 holes - Mon.-Thurs.", [], (.fact "Sept. 15th - end of season a. Cart Rental + Greens Fee for 18 holes - Mon.-Thurs."), .nonoperative, 287360⟩,
  -- 35 b. Cart Rental + Greens Fee for nine holes - Mon.-Thurs.
  ⟨.statement, "", .yes, .no, "35 b. Cart Rental + Greens Fee for nine holes - Mon.-Thurs.", [], (.fact "35 b. Cart Rental + Greens Fee for nine holes - Mon.-Thurs."), .nonoperative, 287361⟩,
  -- 22 2. 18 holes - Adult - Cart Rental Only 15 3.
  ⟨.statement, "", .yes, .no, "22 2. 18 holes - Adult - Cart Rental Only 15 3.", [], (.fact "22 2. 18 holes - Adult - Cart Rental Only 15 3."), .nonoperative, 287362⟩
]
def art16013p37 : Array Rule := #[
  -- Nine holes - Adult - Cart Rental Only 8 4.
  ⟨.statement, "", .yes, .no, "Nine holes - Adult - Cart Rental Only 8 4.", [], (.fact "Nine holes - Adult - Cart Rental Only 8 4."), .nonoperative, 287363⟩,
  -- 18 holes - Senior - Cart Rental Only 14 5.
  ⟨.statement, "", .yes, .no, "18 holes - Senior - Cart Rental Only 14 5.", [], (.fact "18 holes - Senior - Cart Rental Only 14 5."), .nonoperative, 287364⟩,
  -- Nine holes - Senior - Cart Rental Only 7 6.
  ⟨.statement, "", .yes, .no, "Nine holes - Senior - Cart Rental Only 7 6.", [], (.fact "Nine holes - Senior - Cart Rental Only 7 6."), .nonoperative, 287365⟩,
  -- Twilight (2½ hours before dusk) - Cart Rental Only 7
  ⟨.statement, "", .yes, .no, "Twilight (2½ hours before dusk) - Cart Rental Only 7", [], (.fact "Twilight (2½ hours before dusk) - Cart Rental Only 7"), .nonoperative, 287366⟩,
  -- (e) Tournaments and Leagues 1. Tournament Deposit (per event) 500 2.
  ⟨.statement, "", .yes, .no, "(e) Tournaments and Leagues 1. Tournament Deposit (per event) 500 2.", [], (.fact "(e) Tournaments and Leagues 1. Tournament Deposit (per event) 500 2."), .nonoperative, 287367⟩,
  -- Weekday Tournament: Golf + Cart (per person) 39 3.
  ⟨.statement, "", .yes, .no, "Weekday Tournament: Golf + Cart (per person) 39 3.", [], (.fact "Weekday Tournament: Golf + Cart (per person) 39 3."), .nonoperative, 287368⟩,
  -- Weekend/Holiday Tournament: Golf + Cart (per person) 49
  ⟨.statement, "", .yes, .no, "Weekend/Holiday Tournament: Golf + Cart (per person) 49", [], (.fact "Weekend/Holiday Tournament: Golf + Cart (per person) 49"), .nonoperative, 287369⟩,
  -- (f) Driving Range 1. Warm-up Bucket (25 balls) 3 2.
  ⟨.statement, "", .yes, .no, "(f) Driving Range 1. Warm-up Bucket (25 balls) 3 2.", [], (.fact "(f) Driving Range 1. Warm-up Bucket (25 balls) 3 2."), .nonoperative, 287370⟩,
  -- Small Bucket (60 balls) 7 3. Large Bucket (90 balls) 10
  ⟨.statement, "", .yes, .no, "Small Bucket (60 balls) 7 3. Large Bucket (90 balls) 10", [], (.fact "Small Bucket (60 balls) 7 3. Large Bucket (90 balls) 10"), .nonoperative, 287371⟩,
  -- (g) Pull Carts 1. Pull Carts $5 For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), all rates are per person unless otherwise indicated.
  ⟨.statement, "", .yes, .no, "(g) Pull Carts 1. Pull Carts $5 For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), all rates are per person unless otherwise indicated.", [], (.fact "(g) Pull Carts 1. Pull Carts $5 For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), all rates are per person unless otherwise indicated."), .nonoperative, 287372⟩,
  -- For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), season tickets are available to Massachusetts residents only.
  ⟨.statement, "", .yes, .no, "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), season tickets are available to Massachusetts residents only.", [], (.fact "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), season tickets are available to Massachusetts residents only."), .nonoperative, 287373⟩,
  -- For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), junior rates apply to those 16 years of age or younger;
  ⟨.scope, "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), junior rates", .yes, .no, "those 16 years of age or younger", [], (.fact "those 16 years of age or younger"), .review, 287374⟩,
  -- senior citizen rates apply to those 62 years of age or older.
  ⟨.scope, "senior citizen rates", .yes, .no, "those 62 years of age or older", [], (.fact "those 62 years of age or older"), .review, 287375⟩,
  -- For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), groups over 40 are "tournaments."
  ⟨.statement, "", .yes, .no, "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), groups over 40 are \"tournaments.\"", [], (.fact "For purposes of 801 CMR 4.02[302]: Department of Conservation and Recreation(10), groups over 40 are \"tournaments.\""), .nonoperative, 287376⟩,
  -- (11) Cross-country Skiing (a) Daily Trail Pass 1.
  ⟨.statement, "", .yes, .no, "(11) Cross-country Skiing (a) Daily Trail Pass 1.", [], (.fact "(11) Cross-country Skiing (a) Daily Trail Pass 1."), .nonoperative, 287377⟩,
  -- Adult (17 years of age or older) 13 2.
  ⟨.statement, "", .yes, .no, "Adult (17 years of age or older) 13 2.", [], (.fact "Adult (17 years of age or older) 13 2."), .nonoperative, 287378⟩,
  -- Senior (62 years of age or older) 11 3.
  ⟨.statement, "", .yes, .no, "Senior (62 years of age or older) 11 3.", [], (.fact "Senior (62 years of age or older) 11 3."), .nonoperative, 287379⟩,
  -- Youth (six through 16 years of age) 8
  ⟨.statement, "", .yes, .no, "Youth (six through 16 years of age) 8", [], (.fact "Youth (six through 16 years of age) 8"), .nonoperative, 287380⟩,
  -- (b) Evening Trail Pass (after 7:00 P.M. weekdays;
  ⟨.statement, "", .yes, .no, "(b) Evening Trail Pass (after 7:00 P.M. weekdays;", [], (.fact "(b) Evening Trail Pass (after 7:00 P.M. weekdays;"), .nonoperative, 287381⟩,
  -- after 3:00 P.M. weekends and holidays) 1.
  ⟨.statement, "", .yes, .no, "after 3:00 P.M. weekends and holidays) 1.", [], (.fact "after 3:00 P.M. weekends and holidays) 1."), .nonoperative, 287382⟩,
  -- Adult (17 years of age or older) 12 2.
  ⟨.statement, "", .yes, .no, "Adult (17 years of age or older) 12 2.", [], (.fact "Adult (17 years of age or older) 12 2."), .nonoperative, 287383⟩,
  -- Senior (62 years of age or older) 10 3.
  ⟨.statement, "", .yes, .no, "Senior (62 years of age or older) 10 3.", [], (.fact "Senior (62 years of age or older) 10 3."), .nonoperative, 287384⟩,
  -- Youth (six through 16 years of age) 6
  ⟨.statement, "", .yes, .no, "Youth (six through 16 years of age) 6", [], (.fact "Youth (six through 16 years of age) 6"), .nonoperative, 287385⟩,
  -- (c) Five-Day Pass (weekdays only) 1.
  ⟨.statement, "", .yes, .no, "(c) Five-Day Pass (weekdays only) 1.", [], (.fact "(c) Five-Day Pass (weekdays only) 1."), .nonoperative, 287386⟩
]
def art16013p38 : Array Rule := #[
  -- Adult (17 years of age or older) 39 2.
  ⟨.statement, "", .yes, .no, "Adult (17 years of age or older) 39 2.", [], (.fact "Adult (17 years of age or older) 39 2."), .nonoperative, 287387⟩,
  -- Senior (62 years of age or older) 35 3.
  ⟨.statement, "", .yes, .no, "Senior (62 years of age or older) 35 3.", [], (.fact "Senior (62 years of age or older) 35 3."), .nonoperative, 287388⟩,
  -- Youth (six through 16 years of age) 29
  ⟨.statement, "", .yes, .no, "Youth (six through 16 years of age) 29", [], (.fact "Youth (six through 16 years of age) 29"), .nonoperative, 287389⟩,
  -- (d) Individual Season Pass 1. Adult (17 years of age or older) 189 2.
  ⟨.statement, "", .yes, .no, "(d) Individual Season Pass 1. Adult (17 years of age or older) 189 2.", [], (.fact "(d) Individual Season Pass 1. Adult (17 years of age or older) 189 2."), .nonoperative, 287390⟩,
  -- Senior (62 years of age or older) 159 3.
  ⟨.statement, "", .yes, .no, "Senior (62 years of age or older) 159 3.", [], (.fact "Senior (62 years of age or older) 159 3."), .nonoperative, 287391⟩,
  -- Youth (six through 16 years of age) 79
  ⟨.statement, "", .yes, .no, "Youth (six through 16 years of age) 79", [], (.fact "Youth (six through 16 years of age) 79"), .nonoperative, 287392⟩,
  -- (e) Family Pass (up to two adults and dependents younger than 21 years old living in same household) 299
  ⟨.statement, "", .yes, .no, "(e) Family Pass (up to two adults and dependents younger than 21 years old living in same household) 299", [], (.fact "(e) Family Pass (up to two adults and dependents younger than 21 years old living in same household) 299"), .nonoperative, 287393⟩,
  -- (f) High School Team 1. Daily trail pass 8 per person 2.
  ⟨.statement, "", .yes, .no, "(f) High School Team 1. Daily trail pass 8 per person 2.", [], (.fact "(f) High School Team 1. Daily trail pass 8 per person 2."), .nonoperative, 287394⟩,
  -- Season trail pass 79 per person (g) Youth Group 1.
  ⟨.statement, "", .yes, .no, "Season trail pass 79 per person (g) Youth Group 1.", [], (.fact "Season trail pass 79 per person (g) Youth Group 1."), .nonoperative, 287395⟩,
  -- Daily trail pass 8 per person 2. Season trail pass 79 per person
  ⟨.statement, "", .yes, .no, "Daily trail pass 8 per person 2. Season trail pass 79 per person", [], (.fact "Daily trail pass 8 per person 2. Season trail pass 79 per person"), .nonoperative, 287396⟩,
  -- (h) (Other) Group Rates 1. Groups of 15-30 persons 10 per person 2.
  ⟨.statement, "", .yes, .no, "(h) (Other) Group Rates 1. Groups of 15-30 persons 10 per person 2.", [], (.fact "(h) (Other) Group Rates 1. Groups of 15-30 persons 10 per person 2."), .nonoperative, 287397⟩,
  -- Groups of 31-50 persons 9 per person 3.
  ⟨.statement, "", .yes, .no, "Groups of 31-50 persons 9 per person 3.", [], (.fact "Groups of 31-50 persons 9 per person 3."), .nonoperative, 287398⟩,
  -- Groups of 51 or more 8 per person
  ⟨.statement, "", .yes, .no, "Groups of 51 or more 8 per person", [], (.fact "Groups of 51 or more 8 per person"), .nonoperative, 287399⟩,
  -- (i) Festival or Tournament - exclusive use for event 150 per event
  ⟨.statement, "", .yes, .no, "(i) Festival or Tournament - exclusive use for event 150 per event", [], (.fact "(i) Festival or Tournament - exclusive use for event 150 per event"), .nonoperative, 287400⟩,
  -- (12) Quabbin Reservoir Fishing Program
  ⟨.statement, "", .yes, .no, "(12) Quabbin Reservoir Fishing Program", [], (.fact "(12) Quabbin Reservoir Fishing Program"), .nonoperative, 287401⟩,
  -- (a) Parking and fishing access - vehicle only 6 per vehicle
  ⟨.statement, "", .yes, .no, "(a) Parking and fishing access - vehicle only 6 per vehicle", [], (.fact "(a) Parking and fishing access - vehicle only 6 per vehicle"), .nonoperative, 287402⟩,
  -- (b) Parking and fishing access - vehicle and trailer 8 per vehicle
  ⟨.statement, "", .yes, .no, "(b) Parking and fishing access - vehicle and trailer 8 per vehicle", [], (.fact "(b) Parking and fishing access - vehicle and trailer 8 per vehicle"), .nonoperative, 287403⟩,
  -- (c) Boat and motor rental - full day 40
  ⟨.statement, "", .yes, .no, "(c) Boat and motor rental - full day 40", [], (.fact "(c) Boat and motor rental - full day 40"), .nonoperative, 287404⟩,
  -- (d) Boat and motor rental - half day 30
  ⟨.statement, "", .yes, .no, "(d) Boat and motor rental - half day 30", [], (.fact "(d) Boat and motor rental - half day 30"), .nonoperative, 287405⟩,
  -- (e) Boat only rental - full day 14
  ⟨.statement, "", .yes, .no, "(e) Boat only rental - full day 14", [], (.fact "(e) Boat only rental - full day 14"), .nonoperative, 287406⟩,
  -- (f) Boat only rental - half day 10
  ⟨.statement, "", .yes, .no, "(f) Boat only rental - half day 10", [], (.fact "(f) Boat only rental - half day 10"), .nonoperative, 287407⟩,
  -- (g) Seasonal parking pass 50 (h) Senior citizens (62+) - parking/access, season pass Half Price
  ⟨.statement, "", .yes, .no, "(g) Seasonal parking pass 50 (h) Senior citizens (62+) - parking/access, season pass Half Price", [], (.fact "(g) Seasonal parking pass 50 (h) Senior citizens (62+) - parking/access, season pass Half Price"), .nonoperative, 287408⟩,
  -- (i) Senior citizens (62+) - boat rental Half Price Weekdays
  ⟨.statement, "", .yes, .no, "(i) Senior citizens (62+) - boat rental Half Price Weekdays", [], (.fact "(i) Senior citizens (62+) - boat rental Half Price Weekdays"), .nonoperative, 287409⟩,
  -- (j) Handicapped - parking, boat rental, season pass Half Price
  ⟨.statement, "", .yes, .no, "(j) Handicapped - parking, boat rental, season pass Half Price", [], (.fact "(j) Handicapped - parking, boat rental, season pass Half Price"), .nonoperative, 287410⟩
]
def art16013p39 : Array Rule := #[
  -- (13) Quabbin Park Cemetery (a) Interments 1.
  ⟨.statement, "", .yes, .no, "(13) Quabbin Park Cemetery (a) Interments 1.", [], (.fact "(13) Quabbin Park Cemetery (a) Interments 1."), .nonoperative, 287411⟩,
  -- Over four feet long 400 weekdays 700 Saturdays 2.
  ⟨.statement, "", .yes, .no, "Over four feet long 400 weekdays 700 Saturdays 2.", [], (.fact "Over four feet long 400 weekdays 700 Saturdays 2."), .nonoperative, 287412⟩,
  -- Less than four feet long 100 weekdays $200 Saturdays 3.
  ⟨.statement, "", .yes, .no, "Less than four feet long 100 weekdays $200 Saturdays 3.", [⟨"Less than four feet",.lt,4,1,"feet"⟩], (.fact "Less than four feet long 100 weekdays $200 Saturdays 3."), .nonoperative, 287413⟩,
  -- Cremains 75 weekdays 175 Saturdays 4.
  ⟨.statement, "", .yes, .no, "Cremains 75 weekdays 175 Saturdays 4.", [], (.fact "Cremains 75 weekdays 175 Saturdays 4."), .nonoperative, 287414⟩,
  -- Concrete foundation $ 1.75 per cubic foot ($30 minimum)
  ⟨.statement, "", .yes, .no, "Concrete foundation $ 1.75 per cubic foot ($30 minimum)", [], (.fact "Concrete foundation $ 1.75 per cubic foot ($30 minimum)"), .nonoperative, 287415⟩,
  -- (b) Grave Lots 1. Eight grave lot 924 2.
  ⟨.statement, "", .yes, .no, "(b) Grave Lots 1. Eight grave lot 924 2.", [], (.fact "(b) Grave Lots 1. Eight grave lot 924 2."), .nonoperative, 287416⟩,
  -- Six grave lot 693 3. Four grave lot 462 4.
  ⟨.statement, "", .yes, .no, "Six grave lot 693 3. Four grave lot 462 4.", [], (.fact "Six grave lot 693 3. Four grave lot 462 4."), .nonoperative, 287417⟩,
  -- Two grave lot 231 5. One grave lot 116
  ⟨.statement, "", .yes, .no, "Two grave lot 231 5. One grave lot 116", [], (.fact "Two grave lot 231 5. One grave lot 116"), .nonoperative, 287418⟩,
  -- (14) Permits (a) Construction and Access Fees and Permits 1.
  ⟨.statement, "", .yes, .no, "(14) Permits (a) Construction and Access Fees and Permits 1.", [], (.fact "(14) Permits (a) Construction and Access Fees and Permits 1."), .nonoperative, 287419⟩,
  -- Administration application fee for construction permits 50 (non-refundable) 2.
  ⟨.statement, "", .yes, .no, "Administration application fee for construction permits 50 (non-refundable) 2.", [], (.fact "Administration application fee for construction permits 50 (non-refundable) 2."), .nonoperative, 287420⟩,
  -- Driveway access i. Residential purposes: two units or fewer 50 ii.
  ⟨.statement, "", .yes, .no, "Driveway access i. Residential purposes: two units or fewer 50 ii.", [], (.fact "Driveway access i. Residential purposes: two units or fewer 50 ii."), .nonoperative, 287421⟩,
  -- Each additional unit (up to five units) 30 iii.
  ⟨.statement, "", .yes, .no, "Each additional unit (up to five units) 30 iii.", [], (.fact "Each additional unit (up to five units) 30 iii."), .nonoperative, 287422⟩,
  -- Non-residential: less than 25,000 square feet 1,000 iv.
  ⟨.statement, "", .yes, .no, "Non-residential: less than 25,000 square feet 1,000 iv.", [], (.fact "Non-residential: less than 25,000 square feet 1,000 iv."), .nonoperative, 287423⟩,
  -- Non-residential: 25,000 sq. ft. through 100,000 sq. ft.
  ⟨.statement, "", .yes, .no, "Non-residential: 25,000 sq. ft. through 100,000 sq. ft.", [], (.fact "Non-residential: 25,000 sq. ft. through 100,000 sq. ft."), .nonoperative, 287424⟩,
  -- 2,000 v. Non-residential: greater than 100,001 sq. ft.
  ⟨.statement, "", .yes, .no, "2,000 v. Non-residential: greater than 100,001 sq. ft.", [], (.fact "2,000 v. Non-residential: greater than 100,001 sq. ft."), .nonoperative, 287425⟩,
  -- 2,000 per each additional 100,000 sq. ft.
  ⟨.statement, "", .yes, .no, "2,000 per each additional 100,000 sq. ft.", [], (.fact "2,000 per each additional 100,000 sq. ft."), .nonoperative, 287426⟩,
  -- 3. Sidewalk obstructions i. General obstruction 100 each per day ii.
  ⟨.statement, "", .yes, .no, "3. Sidewalk obstructions i. General obstruction 100 each per day ii.", [], (.fact "3. Sidewalk obstructions i. General obstruction 100 each per day ii."), .nonoperative, 287427⟩,
  -- Crane, boom, pump truck, scissor lift, man lift 150 each per day 4.
  ⟨.statement, "", .yes, .no, "Crane, boom, pump truck, scissor lift, man lift 150 each per day 4.", [], (.fact "Crane, boom, pump truck, scissor lift, man lift 150 each per day 4."), .nonoperative, 287428⟩,
  -- Stormwater discharge 100 per connection 5.
  ⟨.statement, "", .yes, .no, "Stormwater discharge 100 per connection 5.", [], (.fact "Stormwater discharge 100 per connection 5."), .nonoperative, 287429⟩,
  -- Dewatering 25 per day 6. Manhole opening/entry 200 per day 7.
  ⟨.statement, "", .yes, .no, "Dewatering 25 per day 6. Manhole opening/entry 200 per day 7.", [], (.fact "Dewatering 25 per day 6. Manhole opening/entry 200 per day 7."), .nonoperative, 287430⟩,
  -- Public safety trench permit filing fee (non-refundable) 20 8.
  ⟨.statement, "", .yes, .no, "Public safety trench permit filing fee (non-refundable) 20 8.", [], (.fact "Public safety trench permit filing fee (non-refundable) 20 8."), .nonoperative, 287431⟩,
  -- DCR Parkway/Roadway Excavation Fees i.
  ⟨.statement, "", .yes, .no, "DCR Parkway/Roadway Excavation Fees i.", [], (.fact "DCR Parkway/Roadway Excavation Fees i."), .nonoperative, 287432⟩,
  -- Road surface five years or older 8 per sq. ft.* ii.
  ⟨.statement, "", .yes, .no, "Road surface five years or older 8 per sq. ft.* ii.", [⟨"five years or older",.ge,5,1,"year"⟩], (.fact "Road surface five years or older 8 per sq. ft.* ii."), .nonoperative, 287433⟩,
  -- Road surface less than five years old 10 per sq. ft.* iii.
  ⟨.statement, "", .yes, .no, "Road surface less than five years old 10 per sq. ft.* iii.", [⟨"less than five years",.lt,5,1,"year"⟩], (.fact "Road surface less than five years old 10 per sq. ft.* iii."), .nonoperative, 287434⟩
]
def art16013p40 : Array Rule := #[
  -- Sidewalk and DCR Property excavation 6 per sq. ft.* * For purposes of calculating square footage, all trenches will be calculated at a minimum width of four feet in minimum increments of six inches.
  ⟨.procedure, "Sidewalk and DCR Property excavation 6 per sq. ft.* * For purposes of calculating square footage, all trenches", .yes, .no, "be calculated at a minimum width of four feet in minimum increments of six inches", [], (.fact "be calculated at a minimum width of four feet in minimum increments of six inches"), .review, 287435⟩,
  -- 9. Tree replacement/restitution fee 180 per caliper inch 10.
  ⟨.statement, "", .yes, .no, "9. Tree replacement/restitution fee 180 per caliper inch 10.", [], (.fact "9. Tree replacement/restitution fee 180 per caliper inch 10."), .nonoperative, 287436⟩,
  -- Vehicle access fees i. Commercial vehicles on parkways 150 annually ii.
  ⟨.statement, "", .yes, .no, "Vehicle access fees i. Commercial vehicles on parkways 150 annually ii.", [], (.fact "Vehicle access fees i. Commercial vehicles on parkways 150 annually ii."), .nonoperative, 287437⟩,
  -- Loading/unloading on roadway 100 per day 11.
  ⟨.statement, "", .yes, .no, "Loading/unloading on roadway 100 per day 11.", [], (.fact "Loading/unloading on roadway 100 per day 11."), .nonoperative, 287438⟩,
  -- Trucks greater than 5000 lbs and measuring over seven feet on restricted DCR Parkways and roadways 100 per day 12.
  ⟨.statement, "", .yes, .no, "Trucks greater than 5000 lbs and measuring over seven feet on restricted DCR Parkways and roadways 100 per day 12.", [], (.fact "Trucks greater than 5000 lbs and measuring over seven feet on restricted DCR Parkways and roadways 100 per day 12."), .nonoperative, 287439⟩,
  -- Mitigation in the form of improvements to the area of the project may not amount to less than the above fees 13.
  ⟨.ban, "Mitigation in the form of improvements to the area of the project", .yes, .no, "amount to less than the above fees 13", [], (.fact "amount to less than the above fees 13"), .draft, 287440⟩,
  -- Land use/lay-down fees based on average rate of return, land value and area
  ⟨.statement, "", .yes, .no, "Land use/lay-down fees based on average rate of return, land value and area", [], (.fact "Land use/lay-down fees based on average rate of return, land value and area"), .nonoperative, 287441⟩,
  -- (b) Special use permit (for special events) 45 per application
  ⟨.statement, "", .yes, .no, "(b) Special use permit (for special events) 45 per application", [], (.fact "(b) Special use permit (for special events) 45 per application"), .nonoperative, 287442⟩,
  -- (c) Short term commercial use permit 1.
  ⟨.statement, "", .yes, .no, "(c) Short term commercial use permit 1.", [], (.fact "(c) Short term commercial use permit 1."), .nonoperative, 287443⟩,
  -- Daily 35 2. Weekly 200 3. Monthly 850 4. six-month season 5000
  ⟨.statement, "", .yes, .no, "Daily 35 2. Weekly 200 3. Monthly 850 4. six-month season 5000", [], (.fact "Daily 35 2. Weekly 200 3. Monthly 850 4. six-month season 5000"), .nonoperative, 287444⟩,
  -- (d) Commercial dog walking permit 100 annually
  ⟨.statement, "", .yes, .no, "(d) Commercial dog walking permit 100 annually", [], (.fact "(d) Commercial dog walking permit 100 annually"), .nonoperative, 287445⟩,
  -- (e) Promotional pole banner 50 per pole per event
  ⟨.statement, "", .yes, .no, "(e) Promotional pole banner 50 per pole per event", [], (.fact "(e) Promotional pole banner 50 per pole per event"), .nonoperative, 287446⟩,
  -- (f) Film production 1. Educational institution/student 100 per project 2.
  ⟨.statement, "", .yes, .no, "(f) Film production 1. Educational institution/student 100 per project 2.", [], (.fact "(f) Film production 1. Educational institution/student 100 per project 2."), .nonoperative, 287447⟩,
  -- Commercial entity 250 per project per day
  ⟨.statement, "", .yes, .no, "Commercial entity 250 per project per day", [], (.fact "Commercial entity 250 per project per day"), .nonoperative, 287448⟩,
  -- (g) Small Wireless Facilities and Structures.
  ⟨.statement, "", .yes, .no, "(g) Small Wireless Facilities and Structures.", [], (.fact "(g) Small Wireless Facilities and Structures."), .nonoperative, 287449⟩,
  -- 1. Nonrefundable Application Fees. i.
  ⟨.statement, "", .yes, .no, "1. Nonrefundable Application Fees. i.", [], (.fact "1. Nonrefundable Application Fees. i."), .nonoperative, 287450⟩,
  -- License Application seeking to install five or fewer Small Cells $500 ii.
  ⟨.statement, "", .yes, .no, "License Application seeking to install five or fewer Small Cells $500 ii.", [], (.fact "License Application seeking to install five or fewer Small Cells $500 ii."), .nonoperative, 287451⟩,
  -- License Application seeking to install more than five Small Cells 500 plus $100 for each additional Small Cell iii.
  ⟨.statement, "", .yes, .no, "License Application seeking to install more than five Small Cells 500 plus $100 for each additional Small Cell iii.", [], (.fact "License Application seeking to install more than five Small Cells 500 plus $100 for each additional Small Cell iii."), .nonoperative, 287452⟩,
  -- License Application seeking to install a new Structure 1000 per structure 2.
  ⟨.statement, "", .yes, .no, "License Application seeking to install a new Structure 1000 per structure 2.", [], (.fact "License Application seeking to install a new Structure 1000 per structure 2."), .nonoperative, 287453⟩,
  -- Annual Fees. i. Small Cell on DCR-owned Structures 270 annually ii.
  ⟨.statement, "", .yes, .no, "Annual Fees. i. Small Cell on DCR-owned Structures 270 annually ii.", [], (.fact "Annual Fees. i. Small Cell on DCR-owned Structures 270 annually ii."), .nonoperative, 287454⟩,
  -- Small Cell on Structures owned by a third-party or the Licensee 100 annually
  ⟨.statement, "", .yes, .no, "Small Cell on Structures owned by a third-party or the Licensee 100 annually", [], (.fact "Small Cell on Structures owned by a third-party or the Licensee 100 annually"), .nonoperative, 287455⟩,
  -- (15) Use of DCR's 800 MHz Smart Net Telecommunications System
  ⟨.statement, "", .yes, .no, "(15) Use of DCR's 800 MHz Smart Net Telecommunications System", [], (.fact "(15) Use of DCR's 800 MHz Smart Net Telecommunications System"), .nonoperative, 287456⟩,
  -- (a) Control station and/or portable radio, no airtime charge 10 per month per unit
  ⟨.statement, "", .yes, .no, "(a) Control station and/or portable radio, no airtime charge 10 per month per unit", [], (.fact "(a) Control station and/or portable radio, no airtime charge 10 per month per unit"), .nonoperative, 287457⟩,
  -- (b) Data link to Central Electronics Bank (CEB) connection 100 per month per connection
  ⟨.statement, "", .yes, .no, "(b) Data link to Central Electronics Bank (CEB) connection 100 per month per connection", [], (.fact "(b) Data link to Central Electronics Bank (CEB) connection 100 per month per connection"), .nonoperative, 287458⟩
]
def art16013p41 : Array Rule := #[
  -- (16) Park store merchandise (a) Clothing (t-shirts, sweatshirts, hats, etc.) up to $50 per item
  ⟨.statement, "", .yes, .no, "(16) Park store merchandise (a) Clothing (t-shirts, sweatshirts, hats, etc.) up to $50 per item", [], (.fact "(16) Park store merchandise (a) Clothing (t-shirts, sweatshirts, hats, etc.) up to $50 per item"), .nonoperative, 287459⟩,
  -- (b) Sundries (picnic supplies, beverages, ice, sunblock, etc.) up to $10 per item 309 Board of Registration of Hazardous Waste Site Cleanup Professionals
  ⟨.statement, "", .yes, .no, "(b) Sundries (picnic supplies, beverages, ice, sunblock, etc.) up to $10 per item 309 Board of Registration of Hazardous Waste Site Cleanup Professionals", [], (.fact "(b) Sundries (picnic supplies, beverages, ice, sunblock, etc.) up to $10 per item 309 Board of Registration of Hazardous Waste Site Cleanup Professionals"), .nonoperative, 287460⟩,
  -- (1) Application $245 per application
  ⟨.statement, "", .yes, .no, "(1) Application $245 per application", [], (.fact "(1) Application $245 per application"), .nonoperative, 287461⟩,
  -- (2) Annual Fee 225 per year Annual Fee for DEP Employees 6 per year
  ⟨.statement, "", .yes, .no, "(2) Annual Fee 225 per year Annual Fee for DEP Employees 6 per year", [], (.fact "(2) Annual Fee 225 per year Annual Fee for DEP Employees 6 per year"), .nonoperative, 287462⟩,
  -- (3) Renewal 100 three years (4) Licensing Exam Fee 325 per exam
  ⟨.statement, "", .yes, .no, "(3) Renewal 100 three years (4) Licensing Exam Fee 325 per exam", [], (.fact "(3) Renewal 100 three years (4) Licensing Exam Fee 325 per exam"), .nonoperative, 287463⟩,
  -- (5) Inactive Status 22 per year Inactive Status for DEP Employees 6 per year 310 Department of Environmental Protection Wetlands and Waterways Program Fees assessed pursuant to the Wetlands Protection Act, and M.G.L. c. 131, § 40, are set forth in the Department of Environmental Protections’s fee regulations at 310 CMR 4.00: Timely Action Schedule and Fee Provisions.
  ⟨.statement, "", .yes, .no, "(5) Inactive Status 22 per year Inactive Status for DEP Employees 6 per year 310 Department of Environmental Protection Wetlands and Waterways Program Fees assessed pursuant to the Wetlands Protection Act, and M.G.L. c. 131, § 40, are set forth in the Department of Environmental Protections’s fee regulations at 310 CMR 4.00: Timely Action Schedule and Fee Provisions.", [], (.fact "(5) Inactive Status 22 per year Inactive Status for DEP Employees 6 per year 310 Department of Environmental Protection Wetlands and Waterways Program Fees assessed pursuant to the Wetlands Protection Act, and M.G.L. c. 131, § 40, are set forth in the Department of Environmental Protections’s fee regulations at 310 CMR 4.00: Timely Action Schedule and Fee Provisions."), .nonoperative, 287464⟩,
  -- 321 Division of Fisheries and Wildlife The following schedule of fees shall apply to licenses effective on January 1st of the respective years listed at the top of the columns.
  ⟨.construction, "321 Division of Fisheries and Wildlife The following schedule of fees", .yes, .no, "apply to licenses effective on January 1st of the respective years listed at the top of the columns", [], (.fact "apply to licenses effective on January 1st of the respective years listed at the top of the columns"), .review, 287465⟩,
  -- 2022 2023 2024 2025 2026 and thereafter
  ⟨.statement, "", .yes, .no, "2022 2023 2024 2025 2026 and thereafter", [], (.fact "2022 2023 2024 2025 2026 and thereafter"), .nonoperative, 287466⟩,
  -- (1) Resident Citizen/Alien Fishing License $26 $29.50 $33 $36.50 $40 annual
  ⟨.statement, "", .yes, .no, "(1) Resident Citizen/Alien Fishing License $26 $29.50 $33 $36.50 $40 annual", [], (.fact "(1) Resident Citizen/Alien Fishing License $26 $29.50 $33 $36.50 $40 annual"), .nonoperative, 287467⟩,
  -- (2) Resident Citizen Fishing License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual
  ⟨.statement, "", .yes, .no, "(2) Resident Citizen Fishing License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual", [], (.fact "(2) Resident Citizen Fishing License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual"), .nonoperative, 287468⟩,
  -- (3) Non-resident Citizen/Alien Fishing License 36 39.50 43 46.50 50 annual
  ⟨.statement, "", .yes, .no, "(3) Non-resident Citizen/Alien Fishing License 36 39.50 43 46.50 50 annual", [], (.fact "(3) Non-resident Citizen/Alien Fishing License 36 39.50 43 46.50 50 annual"), .nonoperative, 287469⟩,
  -- (4) Resident Citizen/Alien Three-day Fishing License 10 12.50 15 17.50 20 3-day
  ⟨.statement, "", .yes, .no, "(4) Resident Citizen/Alien Three-day Fishing License 10 12.50 15 17.50 20 3-day", [], (.fact "(4) Resident Citizen/Alien Three-day Fishing License 10 12.50 15 17.50 20 3-day"), .nonoperative, 287470⟩,
  -- (5) Non-resident Citizen/Alien Three-day Fishing License 20.90 23.30 25.70 28.10 30.50 3-day
  ⟨.statement, "", .yes, .no, "(5) Non-resident Citizen/Alien Three-day Fishing License 20.90 23.30 25.70 28.10 30.50 3-day", [], (.fact "(5) Non-resident Citizen/Alien Three-day Fishing License 20.90 23.30 25.70 28.10 30.50 3-day"), .nonoperative, 287471⟩,
  -- (6) Non-resident Citizen/Alien Minor Fishing License 6.80 7.10 7.40 7.70 8 annual
  ⟨.statement, "", .yes, .no, "(6) Non-resident Citizen/Alien Minor Fishing License 6.80 7.10 7.40 7.70 8 annual", [], (.fact "(6) Non-resident Citizen/Alien Minor Fishing License 6.80 7.10 7.40 7.70 8 annual"), .nonoperative, 287472⟩,
  -- (7) Resident Citizen Trapping License 32 34 36 38 40 annual 2022 2023 2024 2025 2026 and thereafter
  ⟨.statement, "", .yes, .no, "(7) Resident Citizen Trapping License 32 34 36 38 40 annual 2022 2023 2024 2025 2026 and thereafter", [], (.fact "(7) Resident Citizen Trapping License 32 34 36 38 40 annual 2022 2023 2024 2025 2026 and thereafter"), .nonoperative, 287473⟩,
  -- (8) Resident Citizen Trapping License - 65 - 69 years of age $16 $17 $18 $19 $20 annual
  ⟨.statement, "", .yes, .no, "(8) Resident Citizen Trapping License - 65 - 69 years of age $16 $17 $18 $19 $20 annual", [], (.fact "(8) Resident Citizen Trapping License - 65 - 69 years of age $16 $17 $18 $19 $20 annual"), .nonoperative, 287474⟩,
  -- (9) Resident Citizen Hunting License 26 29.50 33 36.50 40 annual
  ⟨.statement, "", .yes, .no, "(9) Resident Citizen Hunting License 26 29.50 33 36.50 40 annual", [], (.fact "(9) Resident Citizen Hunting License 26 29.50 33 36.50 40 annual"), .nonoperative, 287475⟩,
  -- (10) Resident Citizen Hunting License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual
  ⟨.statement, "", .yes, .no, "(10) Resident Citizen Hunting License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual", [], (.fact "(10) Resident Citizen Hunting License - 65 - 69 years of age 13 14.75 16.50 18.25 20 annual"), .nonoperative, 287476⟩,
  -- (11) Resident Alien Hunting License 26 29.50 33 36.50 40 annual
  ⟨.statement, "", .yes, .no, "(11) Resident Alien Hunting License 26 29.50 33 36.50 40 annual", [], (.fact "(11) Resident Alien Hunting License 26 29.50 33 36.50 40 annual"), .nonoperative, 287477⟩,
  -- (12) Non-resident Citizen/Alien Big Game Hunting License 98 101.50 105 108.50 112 annual
  ⟨.statement, "", .yes, .no, "(12) Non-resident Citizen/Alien Big Game Hunting License 98 101.50 105 108.50 112 annual", [], (.fact "(12) Non-resident Citizen/Alien Big Game Hunting License 98 101.50 105 108.50 112 annual"), .nonoperative, 287478⟩,
  -- (13) Non-resident Citizen/Alien Small Game Hunting License 64 67.50 71 74.50 78 annual
  ⟨.statement, "", .yes, .no, "(13) Non-resident Citizen/Alien Small Game Hunting License 64 67.50 71 74.50 78 annual", [], (.fact "(13) Non-resident Citizen/Alien Small Game Hunting License 64 67.50 71 74.50 78 annual"), .nonoperative, 287479⟩,
  -- (14) Resident Citizen Commercial Shooting Preserve License 6 7 8 9 10 1-day
  ⟨.statement, "", .yes, .no, "(14) Resident Citizen Commercial Shooting Preserve License 6 7 8 9 10 1-day", [], (.fact "(14) Resident Citizen Commercial Shooting Preserve License 6 7 8 9 10 1-day"), .nonoperative, 287480⟩,
  -- (15) Non-resident Citizen/Alien Commercial Shooting 8 11 14 17 20 1-day Preserve License
  ⟨.statement, "", .yes, .no, "(15) Non-resident Citizen/Alien Commercial Shooting 8 11 14 17 20 1-day Preserve License", [], (.fact "(15) Non-resident Citizen/Alien Commercial Shooting 8 11 14 17 20 1-day Preserve License"), .nonoperative, 287481⟩,
  -- (16) Resident Citizen Sporting License 47 54 61 68 75 annual
  ⟨.statement, "", .yes, .no, "(16) Resident Citizen Sporting License 47 54 61 68 75 annual", [], (.fact "(16) Resident Citizen Sporting License 47 54 61 68 75 annual"), .nonoperative, 287482⟩
]
def art16013p42 : Array Rule := #[
  -- (17) Resident Citizen Sporting License - 65 - 69 years of age 23.50 27 30.50 34 37.50 annual
  ⟨.statement, "", .yes, .no, "(17) Resident Citizen Sporting License - 65 - 69 years of age 23.50 27 30.50 34 37.50 annual", [], (.fact "(17) Resident Citizen Sporting License - 65 - 69 years of age 23.50 27 30.50 34 37.50 annual"), .nonoperative, 287483⟩,
  -- (18) Archery Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(18) Archery Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(18) Archery Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287484⟩,
  -- (19) Waterfowl Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(19) Waterfowl Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(19) Waterfowl Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287485⟩,
  -- (20) Primitive Firearm Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(20) Primitive Firearm Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(20) Primitive Firearm Stamp - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287486⟩,
  -- (21) Pheasant & Quail Permit - Two Categories: Resident 4 8 12 16 20 annual Non-resident 6 12 18 24 30 annual
  ⟨.statement, "", .yes, .no, "(21) Pheasant & Quail Permit - Two Categories: Resident 4 8 12 16 20 annual Non-resident 6 12 18 24 30 annual", [], (.fact "(21) Pheasant & Quail Permit - Two Categories: Resident 4 8 12 16 20 annual Non-resident 6 12 18 24 30 annual"), .nonoperative, 287487⟩,
  -- (22) Antlerless Deer Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(22) Antlerless Deer Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(22) Antlerless Deer Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287488⟩,
  -- (23) Bear Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(23) Bear Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(23) Bear Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287489⟩,
  -- (24) Turkey Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual
  ⟨.statement, "", .yes, .no, "(24) Turkey Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual", [], (.fact "(24) Turkey Permit - Two Categories: Resident 10 10 10 10 10 annual Non-resident 10 15 20 25 30 annual"), .nonoperative, 287490⟩,
  -- (25) Non-resident Trapping Permit 203 206 209 212 215 annual
  ⟨.statement, "", .yes, .no, "(25) Non-resident Trapping Permit 203 206 209 212 215 annual", [], (.fact "(25) Non-resident Trapping Permit 203 206 209 212 215 annual"), .nonoperative, 287491⟩,
  -- (26) Resident Fur Buyer 33 36 39 42 45 annual
  ⟨.statement, "", .yes, .no, "(26) Resident Fur Buyer 33 36 39 42 45 annual", [], (.fact "(26) Resident Fur Buyer 33 36 39 42 45 annual"), .nonoperative, 287492⟩,
  -- (27) Non-resident Citizen/Alien Fur Buyer 93 96 99 102 105 annual
  ⟨.statement, "", .yes, .no, "(27) Non-resident Citizen/Alien Fur Buyer 93 96 99 102 105 annual", [], (.fact "(27) Non-resident Citizen/Alien Fur Buyer 93 96 99 102 105 annual"), .nonoperative, 287493⟩,
  -- (28) Trap Registration 8 11 14 17 20 biennial The following schedule of fees shall apply to licenses effective on and after January 1, 2010.
  ⟨.construction, "Trap Registration 8 11 14 17 20 biennial The following schedule of fees", .yes, .no, "apply to licenses effective on and after January 1, 2010", [], (.fact "apply to licenses effective on and after January 1, 2010"), .review, 287494⟩,
  -- (29) Resident Citizen Minor Hunting License $6.50 annual
  ⟨.statement, "", .yes, .no, "(29) Resident Citizen Minor Hunting License $6.50 annual", [], (.fact "(29) Resident Citizen Minor Hunting License $6.50 annual"), .nonoperative, 287495⟩,
  -- (30) Resident Citizen Minor Trapping License 6.50 annual
  ⟨.statement, "", .yes, .no, "(30) Resident Citizen Minor Trapping License 6.50 annual", [], (.fact "(30) Resident Citizen Minor Trapping License 6.50 annual"), .nonoperative, 287496⟩,
  -- (31) Class III Aquaculture License 100 annual
  ⟨.statement, "", .yes, .no, "(31) Class III Aquaculture License 100 annual", [], (.fact "(31) Class III Aquaculture License 100 annual"), .nonoperative, 287497⟩,
  -- (32) Class IV Propagators License - Three Categories: Animal Aid to Handicap 0 annual Commercial 50 annual All Other 25 annual
  ⟨.statement, "", .yes, .no, "(32) Class IV Propagators License - Three Categories: Animal Aid to Handicap 0 annual Commercial 50 annual All Other 25 annual", [], (.fact "(32) Class IV Propagators License - Three Categories: Animal Aid to Handicap 0 annual Commercial 50 annual All Other 25 annual"), .nonoperative, 287498⟩,
  -- (33) Class VI Dealers License 25 annual
  ⟨.statement, "", .yes, .no, "(33) Class VI Dealers License 25 annual", [], (.fact "(33) Class VI Dealers License 25 annual"), .nonoperative, 287499⟩,
  -- (34) Game Tags 0.10 per tag (35) Fish Tags 0.05 per tag
  ⟨.statement, "", .yes, .no, "(34) Game Tags 0.10 per tag (35) Fish Tags 0.05 per tag", [], (.fact "(34) Game Tags 0.10 per tag (35) Fish Tags 0.05 per tag"), .nonoperative, 287500⟩,
  -- (36) Posters and Signs 0.50 per item
  ⟨.statement, "", .yes, .no, "(36) Posters and Signs 0.50 per item", [], (.fact "(36) Posters and Signs 0.50 per item"), .nonoperative, 287501⟩,
  -- (37) Importation Permit - Two Categories: One time 25 each Annual/Single Source 50 per source
  ⟨.statement, "", .yes, .no, "(37) Importation Permit - Two Categories: One time 25 each Annual/Single Source 50 per source", [], (.fact "(37) Importation Permit - Two Categories: One time 25 each Annual/Single Source 50 per source"), .nonoperative, 287502⟩,
  -- (38) Taxidermist License 25 annual
  ⟨.statement, "", .yes, .no, "(38) Taxidermist License 25 annual", [], (.fact "(38) Taxidermist License 25 annual"), .nonoperative, 287503⟩,
  -- (39) Class I Private Waters License 15 annual
  ⟨.statement, "", .yes, .no, "(39) Class I Private Waters License 15 annual", [], (.fact "(39) Class I Private Waters License 15 annual"), .nonoperative, 287504⟩,
  -- (40) Ferret Breeding Permit 1,000 annual
  ⟨.statement, "", .yes, .no, "(40) Ferret Breeding Permit 1,000 annual", [], (.fact "(40) Ferret Breeding Permit 1,000 annual"), .nonoperative, 287505⟩,
  -- (41) Endangered Species Propagation Permit 25 annual
  ⟨.statement, "", .yes, .no, "(41) Endangered Species Propagation Permit 25 annual", [], (.fact "(41) Endangered Species Propagation Permit 25 annual"), .nonoperative, 287506⟩
]
def art16013p43 : Array Rule := #[
  -- (42) Class VIII Quail License 10 annual
  ⟨.statement, "", .yes, .no, "(42) Class VIII Quail License 10 annual", [], (.fact "(42) Class VIII Quail License 10 annual"), .nonoperative, 287507⟩,
  -- (43) Class IX Falconry License 25 annual
  ⟨.statement, "", .yes, .no, "(43) Class IX Falconry License 25 annual", [], (.fact "(43) Class IX Falconry License 25 annual"), .nonoperative, 287508⟩,
  -- (44) Class X Raptor Breeding License 25 annual
  ⟨.statement, "", .yes, .no, "(44) Class X Raptor Breeding License 25 annual", [], (.fact "(44) Class X Raptor Breeding License 25 annual"), .nonoperative, 287509⟩,
  -- (45) Problem Animal Control Permit - Two Categories: Municipal 0 annual Commercial 100 annual
  ⟨.statement, "", .yes, .no, "(45) Problem Animal Control Permit - Two Categories: Municipal 0 annual Commercial 100 annual", [], (.fact "(45) Problem Animal Control Permit - Two Categories: Municipal 0 annual Commercial 100 annual"), .nonoperative, 287510⟩,
  -- (46) Bird Banding Permit 10 annual
  ⟨.statement, "", .yes, .no, "(46) Bird Banding Permit 10 annual", [], (.fact "(46) Bird Banding Permit 10 annual"), .nonoperative, 287511⟩,
  -- (47) Field Trial Permit 25 each (48) Mounting Permit 10 each
  ⟨.statement, "", .yes, .no, "(47) Field Trial Permit 25 each (48) Mounting Permit 10 each", [], (.fact "(47) Field Trial Permit 25 each (48) Mounting Permit 10 each"), .nonoperative, 287512⟩,
  -- (49) Salvage Permit 10 annual (50) Scientific Collecting Permit - Two Categories: Government/Nonprofit 0 annual Commercial 100 annual
  ⟨.statement, "", .yes, .no, "(49) Salvage Permit 10 annual (50) Scientific Collecting Permit - Two Categories: Government/Nonprofit 0 annual Commercial 100 annual", [], (.fact "(49) Salvage Permit 10 annual (50) Scientific Collecting Permit - Two Categories: Government/Nonprofit 0 annual Commercial 100 annual"), .nonoperative, 287513⟩,
  -- (51) Wildlife Rehabilitation Permit 10 annual
  ⟨.statement, "", .yes, .no, "(51) Wildlife Rehabilitation Permit 10 annual", [], (.fact "(51) Wildlife Rehabilitation Permit 10 annual"), .nonoperative, 287514⟩,
  -- (52) Permit to Use Poisons on Unprotected Species - Two Categories: Individual 0 each Commercial 25 each
  ⟨.statement, "", .yes, .no, "(52) Permit to Use Poisons on Unprotected Species - Two Categories: Individual 0 each Commercial 25 each", [], (.fact "(52) Permit to Use Poisons on Unprotected Species - Two Categories: Individual 0 each Commercial 25 each"), .nonoperative, 287515⟩,
  -- (53) Commercial Shooting Preserve Permit - Two Categories: Class A: Commercial 100 annual Class B: Club 50 annual
  ⟨.statement, "", .yes, .no, "(53) Commercial Shooting Preserve Permit - Two Categories: Class A: Commercial 100 annual Class B: Club 50 annual", [], (.fact "(53) Commercial Shooting Preserve Permit - Two Categories: Class A: Commercial 100 annual Class B: Club 50 annual"), .nonoperative, 287516⟩,
  -- (54) Permit to Trap and Kill Unprotected Birds 5 annual
  ⟨.statement, "", .yes, .no, "(54) Permit to Trap and Kill Unprotected Birds 5 annual", [], (.fact "(54) Permit to Trap and Kill Unprotected Birds 5 annual"), .nonoperative, 287517⟩,
  -- (55) Letter Permit 0 annual (56) Fish Liberation Permit 0 each
  ⟨.statement, "", .yes, .no, "(55) Letter Permit 0 annual (56) Fish Liberation Permit 0 each", [], (.fact "(55) Letter Permit 0 annual (56) Fish Liberation Permit 0 each"), .nonoperative, 287518⟩,
  -- (57) Game Liberation Permit 0 each
  ⟨.statement, "", .yes, .no, "(57) Game Liberation Permit 0 each", [], (.fact "(57) Game Liberation Permit 0 each"), .nonoperative, 287519⟩,
  -- (58) Road-killed Deer Salvage Permit 0 each
  ⟨.statement, "", .yes, .no, "(58) Road-killed Deer Salvage Permit 0 each", [], (.fact "(58) Road-killed Deer Salvage Permit 0 each"), .nonoperative, 287520⟩,
  -- (59) Farmer/Landowner Antlerless Deer Permit 0 annual
  ⟨.statement, "", .yes, .no, "(59) Farmer/Landowner Antlerless Deer Permit 0 annual", [], (.fact "(59) Farmer/Landowner Antlerless Deer Permit 0 annual"), .nonoperative, 287521⟩,
  -- (60) Farmer/Landowner Turkey Permit 0 annual
  ⟨.statement, "", .yes, .no, "(60) Farmer/Landowner Turkey Permit 0 annual", [], (.fact "(60) Farmer/Landowner Turkey Permit 0 annual"), .nonoperative, 287522⟩,
  -- (61) Class XI Raptor Salvage License 1 annual
  ⟨.statement, "", .yes, .no, "(61) Class XI Raptor Salvage License 1 annual", [], (.fact "(61) Class XI Raptor Salvage License 1 annual"), .nonoperative, 287523⟩,
  -- (62) Information requests 50 NON-TEXT PAGE\
  ⟨.statement, "", .yes, .no, "(62) Information requests 50 NON-TEXT PAGE\\", [], (.fact "(62) Information requests 50 NON-TEXT PAGE\\"), .nonoperative, 287524⟩,
  -- (63) Environmental Review of projects
  ⟨.statement, "", .yes, .no, "(63) Environmental Review of projects", [], (.fact "(63) Environmental Review of projects"), .nonoperative, 287525⟩,
  -- (a) less than five acres of disturbance $300
  ⟨.statement, "", .yes, .no, "(a) less than five acres of disturbance $300", [⟨"less than five acres",.lt,5,1,"acre"⟩], (.fact "(a) less than five acres of disturbance $300"), .nonoperative, 287526⟩,
  -- (b) five to 20 acres 1,800 (c) greater than 20 acres 4,000
  ⟨.statement, "", .yes, .no, "(b) five to 20 acres 1,800 (c) greater than 20 acres 4,000", [⟨"greater than 20 acres",.gt,20,1,"acre"⟩], (.fact "(b) five to 20 acres 1,800 (c) greater than 20 acres 4,000"), .nonoperative, 287527⟩,
  -- (d) linear projects 4,000 (64) Conservation and Management Permits
  ⟨.statement, "", .yes, .no, "(d) linear projects 4,000 (64) Conservation and Management Permits", [], (.fact "(d) linear projects 4,000 (64) Conservation and Management Permits"), .nonoperative, 287528⟩,
  -- (a) less than five acres of disturbance 600
  ⟨.statement, "", .yes, .no, "(a) less than five acres of disturbance 600", [⟨"less than five acres",.lt,5,1,"acre"⟩], (.fact "(a) less than five acres of disturbance 600"), .nonoperative, 287529⟩,
  -- (b) five to 20 acres 4,000 (c) greater than 20 acres 6,000
  ⟨.statement, "", .yes, .no, "(b) five to 20 acres 4,000 (c) greater than 20 acres 6,000", [⟨"greater than 20 acres",.gt,20,1,"acre"⟩], (.fact "(b) five to 20 acres 4,000 (c) greater than 20 acres 6,000"), .nonoperative, 287530⟩
]
def art16013p44 : Array Rule := #[
  -- (d) linear projects 7,500 (65) Reconsideration 150
  ⟨.statement, "", .yes, .no, "(d) linear projects 7,500 (65) Reconsideration 150", [], (.fact "(d) linear projects 7,500 (65) Reconsideration 150"), .nonoperative, 287531⟩,
  -- (66) Adjudicatory Hearings 500 (67) Utility Plan Review 3,000
  ⟨.statement, "", .yes, .no, "(66) Adjudicatory Hearings 500 (67) Utility Plan Review 3,000", [], (.fact "(66) Adjudicatory Hearings 500 (67) Utility Plan Review 3,000"), .nonoperative, 287532⟩,
  -- (68) Vegetation Management 3,000 (69) Voluntary Assessment
  ⟨.statement, "", .yes, .no, "(68) Vegetation Management 3,000 (69) Voluntary Assessment", [], (.fact "(68) Vegetation Management 3,000 (69) Voluntary Assessment"), .nonoperative, 287533⟩,
  -- (a) less than 15 acres 500 (b) 15 to 30 acres 750
  ⟨.statement, "", .yes, .no, "(a) less than 15 acres 500 (b) 15 to 30 acres 750", [⟨"less than 15 acres",.lt,15,1,"acre"⟩], (.fact "(a) less than 15 acres 500 (b) 15 to 30 acres 750"), .nonoperative, 287534⟩,
  -- (c) more than 30 acres 1,000 Renewal Period 3 years Note: In addition to the foregoing fees, M.G.L. c. 131, § 13A requires the payment of a $5 wildlands conservation stamp in certain instances.
  ⟨.statement, "", .yes, .no, "(c) more than 30 acres 1,000 Renewal Period 3 years Note: In addition to the foregoing fees, M.G.L. c. 131, § 13A requires the payment of a $5 wildlands conservation stamp in certain instances.", [⟨"more than 30 acres",.gt,30,1,"acre"⟩], (.fact "(c) more than 30 acres 1,000 Renewal Period 3 years Note: In addition to the foregoing fees, M.G.L. c. 131, § 13A requires the payment of a $5 wildlands conservation stamp in certain instances."), .nonoperative, 287535⟩,
  -- 322 Division of Marine Fisheries (1) Coastal Lobster Resident $310 annual Non-resident 570 annual
  ⟨.statement, "", .yes, .no, "322 Division of Marine Fisheries (1) Coastal Lobster Resident $310 annual Non-resident 570 annual", [], (.fact "322 Division of Marine Fisheries (1) Coastal Lobster Resident $310 annual Non-resident 570 annual"), .nonoperative, 287536⟩,
  -- (2) Offshore Lobster/Boat 100'+ Resident 310 annual Non-resident 570 annual
  ⟨.statement, "", .yes, .no, "(2) Offshore Lobster/Boat 100'+ Resident 310 annual Non-resident 570 annual", [], (.fact "(2) Offshore Lobster/Boat 100'+ Resident 310 annual Non-resident 570 annual"), .nonoperative, 287537⟩,
  -- (3) Boat 60-99 feet Resident 195 annual Non-resident 390 annual
  ⟨.statement, "", .yes, .no, "(3) Boat 60-99 feet Resident 195 annual Non-resident 390 annual", [], (.fact "(3) Boat 60-99 feet Resident 195 annual Non-resident 390 annual"), .nonoperative, 287538⟩,
  -- (4) Boat under 60 feet Resident 130 annual Non-resident 260 annual
  ⟨.statement, "", .yes, .no, "(4) Boat under 60 feet Resident 130 annual Non-resident 260 annual", [], (.fact "(4) Boat under 60 feet Resident 130 annual Non-resident 260 annual"), .nonoperative, 287539⟩,
  -- (5) Rod and Reel Resident 35 annual Non-resident 100 annual
  ⟨.statement, "", .yes, .no, "(5) Rod and Reel Resident 35 annual Non-resident 100 annual", [], (.fact "(5) Rod and Reel Resident 35 annual Non-resident 100 annual"), .nonoperative, 287540⟩,
  -- (6) Non-commercial Lobster Resident 55 annual Non-resident 75 annual
  ⟨.statement, "", .yes, .no, "(6) Non-commercial Lobster Resident 55 annual Non-resident 75 annual", [], (.fact "(6) Non-commercial Lobster Resident 55 annual Non-resident 75 annual"), .nonoperative, 287541⟩,
  -- (7) Shellfish and Rod and Reel Resident 55 annual Non-resident 130 annual
  ⟨.statement, "", .yes, .no, "(7) Shellfish and Rod and Reel Resident 55 annual Non-resident 130 annual", [], (.fact "(7) Shellfish and Rod and Reel Resident 55 annual Non-resident 130 annual"), .nonoperative, 287542⟩,
  -- (8) Shellfish Resident 40 annual Non-resident 80 annual
  ⟨.statement, "", .yes, .no, "(8) Shellfish Resident 40 annual Non-resident 80 annual", [], (.fact "(8) Shellfish Resident 40 annual Non-resident 80 annual"), .nonoperative, 287543⟩,
  -- (9) Wholesale Resident 130 annual Non-resident 260 annual
  ⟨.statement, "", .yes, .no, "(9) Wholesale Resident 130 annual Non-resident 260 annual", [], (.fact "(9) Wholesale Resident 130 annual Non-resident 260 annual"), .nonoperative, 287544⟩,
  -- (10) Retail Resident 40 annual Non-resident 80 annual
  ⟨.statement, "", .yes, .no, "(10) Retail Resident 40 annual Non-resident 80 annual", [], (.fact "(10) Retail Resident 40 annual Non-resident 80 annual"), .nonoperative, 287545⟩,
  -- (11) Master Digger Resident 250 annual Non-resident 500 annual
  ⟨.statement, "", .yes, .no, "(11) Master Digger Resident 250 annual Non-resident 500 annual", [], (.fact "(11) Master Digger Resident 250 annual Non-resident 500 annual"), .nonoperative, 287546⟩,
  -- (12) Subordinate Digger Resident $100 annual Non-resident 200 annual
  ⟨.statement, "", .yes, .no, "(12) Subordinate Digger Resident $100 annual Non-resident 200 annual", [], (.fact "(12) Subordinate Digger Resident $100 annual Non-resident 200 annual"), .nonoperative, 287547⟩,
  -- (13) Regulated Fishery Resident 30 annual Non-resident 60 annual
  ⟨.statement, "", .yes, .no, "(13) Regulated Fishery Resident 30 annual Non-resident 60 annual", [], (.fact "(13) Regulated Fishery Resident 30 annual Non-resident 60 annual"), .nonoperative, 287548⟩,
  -- (14) Bait Dealer Resident 65 annual Non-resident 130 annual
  ⟨.statement, "", .yes, .no, "(14) Bait Dealer Resident 65 annual Non-resident 130 annual", [], (.fact "(14) Bait Dealer Resident 65 annual Non-resident 130 annual"), .nonoperative, 287549⟩,
  -- (15) Individual Resident 65 annual Non-resident 130 annual
  ⟨.statement, "", .yes, .no, "(15) Individual Resident 65 annual Non-resident 130 annual", [], (.fact "(15) Individual Resident 65 annual Non-resident 130 annual"), .nonoperative, 287550⟩,
  -- (16) Seasonal Lobster Resident 80 annual Non-resident 145 annual
  ⟨.statement, "", .yes, .no, "(16) Seasonal Lobster Resident 80 annual Non-resident 145 annual", [], (.fact "(16) Seasonal Lobster Resident 80 annual Non-resident 145 annual"), .nonoperative, 287551⟩,
  -- (17) Coastal Commercial Lobster Transfer 50 annual
  ⟨.statement, "", .yes, .no, "(17) Coastal Commercial Lobster Transfer 50 annual", [], (.fact "(17) Coastal Commercial Lobster Transfer 50 annual"), .nonoperative, 287552⟩,
  -- (18) Shellfish Depuration 6 half-bushel
  ⟨.statement, "", .yes, .no, "(18) Shellfish Depuration 6 half-bushel", [], (.fact "(18) Shellfish Depuration 6 half-bushel"), .nonoperative, 287553⟩,
  -- (19) Recreational Saltwater Fishing Permit 10 annual
  ⟨.statement, "", .yes, .no, "(19) Recreational Saltwater Fishing Permit 10 annual", [], (.fact "(19) Recreational Saltwater Fishing Permit 10 annual"), .nonoperative, 287554⟩
]
def art16013p45 : Array Rule := #[
  -- (20) Recreational Charter Permit Resident 65 annual Non-resident 130 annual
  ⟨.statement, "", .yes, .no, "(20) Recreational Charter Permit Resident 65 annual Non-resident 130 annual", [], (.fact "(20) Recreational Charter Permit Resident 65 annual Non-resident 130 annual"), .nonoperative, 287555⟩,
  -- (21) Recreational Head Boat Permit Resident 130 annual Non-resident 260 annual 323 Division of Law Enforcement
  ⟨.statement, "", .yes, .no, "(21) Recreational Head Boat Permit Resident 130 annual Non-resident 260 annual 323 Division of Law Enforcement", [], (.fact "(21) Recreational Head Boat Permit Resident 130 annual Non-resident 260 annual 323 Division of Law Enforcement"), .nonoperative, 287556⟩,
  -- (1) All Terrain Vehicles (a) Original or Renewal Registration $40 biennial
  ⟨.statement, "", .yes, .no, "(1) All Terrain Vehicles (a) Original or Renewal Registration $40 biennial", [], (.fact "(1) All Terrain Vehicles (a) Original or Renewal Registration $40 biennial"), .nonoperative, 287557⟩,
  -- (b) Dealer Certificate 50 annual (c) Dealer Certificate - Renewal 50
  ⟨.statement, "", .yes, .no, "(b) Dealer Certificate 50 annual (c) Dealer Certificate - Renewal 50", [], (.fact "(b) Dealer Certificate 50 annual (c) Dealer Certificate - Renewal 50"), .nonoperative, 287558⟩,
  -- (d) Dealer Registration - Original 40 biennial
  ⟨.statement, "", .yes, .no, "(d) Dealer Registration - Original 40 biennial", [], (.fact "(d) Dealer Registration - Original 40 biennial"), .nonoperative, 287559⟩,
  -- (e) Dealer Registration - Renewal 40 annual
  ⟨.statement, "", .yes, .no, "(e) Dealer Registration - Renewal 40 annual", [], (.fact "(e) Dealer Registration - Renewal 40 annual"), .nonoperative, 287560⟩,
  -- (f) Out-of-state Registration - ATV, Snowmobile 30 annual
  ⟨.statement, "", .yes, .no, "(f) Out-of-state Registration - ATV, Snowmobile 30 annual", [], (.fact "(f) Out-of-state Registration - ATV, Snowmobile 30 annual"), .nonoperative, 287561⟩,
  -- (g) Replace Registration 10 (h) Transfer of Registration 15
  ⟨.statement, "", .yes, .no, "(g) Replace Registration 10 (h) Transfer of Registration 15", [], (.fact "(g) Replace Registration 10 (h) Transfer of Registration 15"), .nonoperative, 287562⟩,
  -- (i) ATV Snowmobile, Personal Watercraft (Jetski) 25
  ⟨.statement, "", .yes, .no, "(i) ATV Snowmobile, Personal Watercraft (Jetski) 25", [], (.fact "(i) ATV Snowmobile, Personal Watercraft (Jetski) 25"), .nonoperative, 287563⟩,
  -- (2) Motorboats (a) Replace Registration 15
  ⟨.statement, "", .yes, .no, "(2) Motorboats (a) Replace Registration 15", [], (.fact "(2) Motorboats (a) Replace Registration 15"), .nonoperative, 287564⟩,
  -- (b) Transfer of Registration 15 (c) Motorboat Registration - new/renewal 1.
  ⟨.statement, "", .yes, .no, "(b) Transfer of Registration 15 (c) Motorboat Registration - new/renewal 1.", [], (.fact "(b) Transfer of Registration 15 (c) Motorboat Registration - new/renewal 1."), .nonoperative, 287565⟩,
  -- Less than 16 feet 40 biennial 2. 16 feet - 26 feet 60 biennial 3.
  ⟨.statement, "", .yes, .no, "Less than 16 feet 40 biennial 2. 16 feet - 26 feet 60 biennial 3.", [⟨"Less than 16 feet",.lt,16,1,"feet"⟩], (.fact "Less than 16 feet 40 biennial 2. 16 feet - 26 feet 60 biennial 3."), .nonoperative, 287566⟩,
  -- 26 feet - 40 feet 80 biennial 4. 40 feet and above 100 biennial
  ⟨.statement, "", .yes, .no, "26 feet - 40 feet 80 biennial 4. 40 feet and above 100 biennial", [], (.fact "26 feet - 40 feet 80 biennial 4. 40 feet and above 100 biennial"), .nonoperative, 287567⟩,
  -- (d) Optional title for boats less than 14 feet and personal watercraft 25 330 Department of Agricultural Resources
  ⟨.statement, "", .yes, .no, "(d) Optional title for boats less than 14 feet and personal watercraft 25 330 Department of Agricultural Resources", [⟨"less than 14 feet",.lt,14,1,"feet"⟩], (.fact "(d) Optional title for boats less than 14 feet and personal watercraft 25 330 Department of Agricultural Resources"), .nonoperative, 287568⟩,
  -- (1) Inspection of Nurseries (a) Less than one acre $30 p e r inspection
  ⟨.statement, "", .yes, .no, "(1) Inspection of Nurseries (a) Less than one acre $30 p e r inspection", [⟨"Less than one acre",.lt,1,1,"acre"⟩], (.fact "(1) Inspection of Nurseries (a) Less than one acre $30 p e r inspection"), .nonoperative, 287569⟩,
  -- (b) one to five acres 90 p e r inspection
  ⟨.statement, "", .yes, .no, "(b) one to five acres 90 p e r inspection", [], (.fact "(b) one to five acres 90 p e r inspection"), .nonoperative, 287570⟩,
  -- (c) six to 25 acres 120 p e r inspection
  ⟨.statement, "", .yes, .no, "(c) six to 25 acres 120 p e r inspection", [], (.fact "(c) six to 25 acres 120 p e r inspection"), .nonoperative, 287571⟩,
  -- (d) 26 to 100 acres 150 p e r inspection
  ⟨.statement, "", .yes, .no, "(d) 26 to 100 acres 150 p e r inspection", [], (.fact "(d) 26 to 100 acres 150 p e r inspection"), .nonoperative, 287572⟩,
  -- (e) Over 100 acres 210 p e r inspection
  ⟨.statement, "", .yes, .no, "(e) Over 100 acres 210 p e r inspection", [], (.fact "(e) Over 100 acres 210 p e r inspection"), .nonoperative, 287573⟩,
  -- (f) Nursery Under Glass 90 p e r inspection
  ⟨.statement, "", .yes, .no, "(f) Nursery Under Glass 90 p e r inspection", [], (.fact "(f) Nursery Under Glass 90 p e r inspection"), .nonoperative, 287574⟩,
  -- (g) Nursery Agent License 70 p e r inspection
  ⟨.statement, "", .yes, .no, "(g) Nursery Agent License 70 p e r inspection", [], (.fact "(g) Nursery Agent License 70 p e r inspection"), .nonoperative, 287575⟩,
  -- (2) Commercial Feed Registration (including Pet Food) 100
  ⟨.statement, "", .yes, .no, "(2) Commercial Feed Registration (including Pet Food) 100", [], (.fact "(2) Commercial Feed Registration (including Pet Food) 100"), .nonoperative, 287576⟩,
  -- (3) Commercial Feed Registration Late Fee $25
  ⟨.statement, "", .yes, .no, "(3) Commercial Feed Registration Late Fee $25", [], (.fact "(3) Commercial Feed Registration Late Fee $25"), .nonoperative, 287577⟩,
  -- (4) Commercial Fertilizer License (Farm-use) 250
  ⟨.statement, "", .yes, .no, "(4) Commercial Fertilizer License (Farm-use) 250", [], (.fact "(4) Commercial Fertilizer License (Farm-use) 250"), .nonoperative, 287578⟩
]
def art16013p46 : Array Rule := #[
  -- (5) Specialty Fertilizer 100 (6) Fertilizer Analysis Late Fee 25
  ⟨.statement, "", .yes, .no, "(5) Specialty Fertilizer 100 (6) Fertilizer Analysis Late Fee 25", [], (.fact "(5) Specialty Fertilizer 100 (6) Fertilizer Analysis Late Fee 25"), .nonoperative, 287579⟩,
  -- (7) Massachusetts Shipping Points Fruit & Vegetable Inspection Fees
  ⟨.statement, "", .yes, .no, "(7) Massachusetts Shipping Points Fruit & Vegetable Inspection Fees", [], (.fact "(7) Massachusetts Shipping Points Fruit & Vegetable Inspection Fees"), .nonoperative, 287580⟩,
  -- (a) Apples 0.07 per pkg. Form 294 (Sanitary Certificate) 3.00 Min.
  ⟨.statement, "", .yes, .no, "(a) Apples 0.07 per pkg. Form 294 (Sanitary Certificate) 3.00 Min.", [], (.fact "(a) Apples 0.07 per pkg. Form 294 (Sanitary Certificate) 3.00 Min."), .nonoperative, 287581⟩,
  -- Fee $10.00 Certified Controlled Atmosphere or Cold Storage Check Loads 15.00
  ⟨.statement, "", .yes, .no, "Fee $10.00 Certified Controlled Atmosphere or Cold Storage Check Loads 15.00", [], (.fact "Fee $10.00 Certified Controlled Atmosphere or Cold Storage Check Loads 15.00"), .nonoperative, 287582⟩,
  -- (b) Potatoes 0.09 per cwt. Min Fee $10.00
  ⟨.statement, "", .yes, .no, "(b) Potatoes 0.09 per cwt. Min Fee $10.00", [], (.fact "(b) Potatoes 0.09 per cwt. Min Fee $10.00"), .nonoperative, 287583⟩,
  -- (c) All Other Commodities 0.07 per container or master carton Min.
  ⟨.statement, "", .yes, .no, "(c) All Other Commodities 0.07 per container or master carton Min.", [], (.fact "(c) All Other Commodities 0.07 per container or master carton Min."), .nonoperative, 287584⟩,
  -- Fee $10.00 (d) Bulk Loads 50 All Commodities
  ⟨.statement, "", .yes, .no, "Fee $10.00 (d) Bulk Loads 50 All Commodities", [], (.fact "Fee $10.00 (d) Bulk Loads 50 All Commodities"), .nonoperative, 287585⟩,
  -- (e) Checkloading 0.02 per cwt. ­ potatoes 0.02 other commo­ dities
  ⟨.statement, "", .yes, .no, "(e) Checkloading 0.02 per cwt. ­ potatoes 0.02 other commo­ dities", [], (.fact "(e) Checkloading 0.02 per cwt. ­ potatoes 0.02 other commo­ dities"), .nonoperative, 287586⟩,
  -- (f) Fruit & Vegetable Inspections - Weekly Basis Stationed at one location 400.00 ­ 40 hour week
  ⟨.statement, "", .yes, .no, "(f) Fruit & Vegetable Inspections - Weekly Basis Stationed at one location 400.00 ­ 40 hour week", [], (.fact "(f) Fruit & Vegetable Inspections - Weekly Basis Stationed at one location 400.00 ­ 40 hour week"), .nonoperative, 287587⟩,
  -- (g) Hourly Rate 15.00 per hour The hourly rate will also be applied on all normal inspections consuming more than four hours actual inspection or waiting time per customary car lot, plus the commodity inspection fee.
  ⟨.procedure, "Hourly Rate 15.00 per hour The hourly rate", .yes, .no, "also be applied on all normal inspections consuming more than four hours actual inspection or waiting time per customary car lot, plus the commodity inspection fee", [⟨"more than four hours",.gt,4,1,"hour"⟩], (.fact "also be applied on all normal inspections consuming more than four hours actual inspection or waiting time per customary car lot, plus the commodity inspection fee"), .review, 287588⟩,
  -- The following applies only to overtime fees: Charges for inspections started or completed from 6:00 P.M. to 8:00 A.M., Monday through Friday;
  ⟨.statement, "", .yes, .no, "The following applies only to overtime fees: Charges for inspections started or completed from 6:00 P.M. to 8:00 A.M., Monday through Friday;", [], (.fact "The following applies only to overtime fees: Charges for inspections started or completed from 6:00 P.M. to 8:00 A.M., Monday through Friday;"), .nonoperative, 287589⟩,
  -- also inspections made on Saturdays, Sundays or Holidays will be assessed on the following basis: Regular Inspection Fee, plus 10.00 per hour
  ⟨.procedure, "also inspections made on Saturdays, Sundays or Holidays", .yes, .no, "be assessed on the following basis: Regular Inspection Fee, plus 10.00 per hour", [], (.fact "be assessed on the following basis: Regular Inspection Fee, plus 10.00 per hour"), .review, 287590⟩,
  -- (8) Livestock Dealer/Transport License 100 annual
  ⟨.statement, "", .yes, .no, "(8) Livestock Dealer/Transport License 100 annual", [], (.fact "(8) Livestock Dealer/Transport License 100 annual"), .nonoperative, 287591⟩,
  -- (9) Permit to Feed Garbage to Swine 20 annual
  ⟨.statement, "", .yes, .no, "(9) Permit to Feed Garbage to Swine 20 annual", [], (.fact "(9) Permit to Feed Garbage to Swine 20 annual"), .nonoperative, 287592⟩,
  -- (10) Milk Dealer License (a) 0 - 800 lbs.
  ⟨.statement, "", .yes, .no, "(10) Milk Dealer License (a) 0 - 800 lbs.", [], (.fact "(10) Milk Dealer License (a) 0 - 800 lbs."), .nonoperative, 287593⟩,
  -- 25 (b) for every 100 lbs or fraction thereof over 800 lbs.
  ⟨.statement, "", .yes, .no, "25 (b) for every 100 lbs or fraction thereof over 800 lbs.", [], (.fact "25 (b) for every 100 lbs or fraction thereof over 800 lbs."), .nonoperative, 287594⟩,
  -- 5 (11) Retail Milk Dealer License 100 per store
  ⟨.statement, "", .yes, .no, "5 (11) Retail Milk Dealer License 100 per store", [], (.fact "5 (11) Retail Milk Dealer License 100 per store"), .nonoperative, 287595⟩,
  -- (12) Milk Hauler/Sampler License 20 per license Butterfat License 6 per license
  ⟨.statement, "", .yes, .no, "(12) Milk Hauler/Sampler License 20 per license Butterfat License 6 per license", [], (.fact "(12) Milk Hauler/Sampler License 20 per license Butterfat License 6 per license"), .nonoperative, 287596⟩,
  -- (13) Pasteurization Plant Permit 100 annual Dairy Listing 7 per listing
  ⟨.statement, "", .yes, .no, "(13) Pasteurization Plant Permit 100 annual Dairy Listing 7 per listing", [], (.fact "(13) Pasteurization Plant Permit 100 annual Dairy Listing 7 per listing"), .nonoperative, 287597⟩,
  -- (14) License to operate a device for the determination of butterfat content of milk 20
  ⟨.statement, "", .yes, .no, "(14) License to operate a device for the determination of butterfat content of milk 20", [], (.fact "(14) License to operate a device for the determination of butterfat content of milk 20"), .nonoperative, 287598⟩,
  -- (15) Pet Shop License 100 annual (16) Rescue Organization License 100 annual
  ⟨.statement, "", .yes, .no, "(15) Pet Shop License 100 annual (16) Rescue Organization License 100 annual", [], (.fact "(15) Pet Shop License 100 annual (16) Rescue Organization License 100 annual"), .nonoperative, 287599⟩,
  -- (17) Guard Dog Business License 100 annual
  ⟨.statement, "", .yes, .no, "(17) Guard Dog Business License 100 annual", [], (.fact "(17) Guard Dog Business License 100 annual"), .nonoperative, 287600⟩,
  -- (18) Hearing Dog Business License 100 annual
  ⟨.statement, "", .yes, .no, "(18) Hearing Dog Business License 100 annual", [], (.fact "(18) Hearing Dog Business License 100 annual"), .nonoperative, 287601⟩,
  -- (19) Bovine Dealers Licenses 20 annual
  ⟨.statement, "", .yes, .no, "(19) Bovine Dealers Licenses 20 annual", [], (.fact "(19) Bovine Dealers Licenses 20 annual"), .nonoperative, 287602⟩
]
def art16013p47 : Array Rule := #[
  -- (20) Agricultural Composting Registration 250 annual
  ⟨.statement, "", .yes, .no, "(20) Agricultural Composting Registration 250 annual", [], (.fact "(20) Agricultural Composting Registration 250 annual"), .nonoperative, 287603⟩,
  -- (21) Agricultural Composting Registration Renewal 200 annual 333 Pesticide Board
  ⟨.statement, "", .yes, .no, "(21) Agricultural Composting Registration Renewal 200 annual 333 Pesticide Board", [], (.fact "(21) Agricultural Composting Registration Renewal 200 annual 333 Pesticide Board"), .nonoperative, 287604⟩,
  -- (1) Pesticide Applicator Examination $75 per exam
  ⟨.statement, "", .yes, .no, "(1) Pesticide Applicator Examination $75 per exam", [], (.fact "(1) Pesticide Applicator Examination $75 per exam"), .nonoperative, 287605⟩,
  -- (2) Pesticide Dealer License 300 (3) Pesticide Dealer Renewal 300 annual
  ⟨.statement, "", .yes, .no, "(2) Pesticide Dealer License 300 (3) Pesticide Dealer Renewal 300 annual", [], (.fact "(2) Pesticide Dealer License 300 (3) Pesticide Dealer Renewal 300 annual"), .nonoperative, 287606⟩,
  -- (4) Pesticide Applicator License 100 annual
  ⟨.statement, "", .yes, .no, "(4) Pesticide Applicator License 100 annual", [], (.fact "(4) Pesticide Applicator License 100 annual"), .nonoperative, 287607⟩,
  -- (5) Pesticide Private Applicator Certification Exam 100 annual
  ⟨.statement, "", .yes, .no, "(5) Pesticide Private Applicator Certification Exam 100 annual", [], (.fact "(5) Pesticide Private Applicator Certification Exam 100 annual"), .nonoperative, 287608⟩,
  -- (6) Pesticide Commercial Applicator Certification Exam 150 annual
  ⟨.statement, "", .yes, .no, "(6) Pesticide Commercial Applicator Certification Exam 150 annual", [], (.fact "(6) Pesticide Commercial Applicator Certification Exam 150 annual"), .nonoperative, 287609⟩,
  -- (7) Pesticide Product Registration $300 annual per product
  ⟨.statement, "", .yes, .no, "(7) Pesticide Product Registration $300 annual per product", [], (.fact "(7) Pesticide Product Registration $300 annual per product"), .nonoperative, 287610⟩,
  -- (a) New Active Ingredient Registration 750 per ingredient
  ⟨.statement, "", .yes, .no, "(a) New Active Ingredient Registration 750 per ingredient", [], (.fact "(a) New Active Ingredient Registration 750 per ingredient"), .nonoperative, 287611⟩,
  -- (b) Re-registration 300 per product
  ⟨.statement, "", .yes, .no, "(b) Re-registration 300 per product", [], (.fact "(b) Re-registration 300 per product"), .nonoperative, 287612⟩,
  -- (c) Registration Late Fee 100 per product
  ⟨.statement, "", .yes, .no, "(c) Registration Late Fee 100 per product", [], (.fact "(c) Registration Late Fee 100 per product"), .nonoperative, 287613⟩,
  -- (8) Experimental Use Permit 200 (9) Pesticide Private Applicator Certification Examination 125 per exam
  ⟨.statement, "", .yes, .no, "(8) Experimental Use Permit 200 (9) Pesticide Private Applicator Certification Examination 125 per exam", [], (.fact "(8) Experimental Use Permit 200 (9) Pesticide Private Applicator Certification Examination 125 per exam"), .nonoperative, 287614⟩,
  -- (10) Pesticide Commercial Applicator Certification Examination 125 per exam DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 452 Department of Industrial Accidents
  ⟨.statement, "", .yes, .no, "(10) Pesticide Commercial Applicator Certification Examination 125 per exam DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 452 Department of Industrial Accidents", [], (.fact "(10) Pesticide Commercial Applicator Certification Examination 125 per exam DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 452 Department of Industrial Accidents"), .nonoperative, 287615⟩,
  -- (1) Impartial Medical Examination $450
  ⟨.statement, "", .yes, .no, "(1) Impartial Medical Examination $450", [], (.fact "(1) Impartial Medical Examination $450"), .nonoperative, 287616⟩,
  -- (2) Missed Medical Examination 100
  ⟨.statement, "", .yes, .no, "(2) Missed Medical Examination 100", [], (.fact "(2) Missed Medical Examination 100"), .nonoperative, 287617⟩,
  -- (3) Supplemental Medical Reports 125 454 Division of Occupational Safety
  ⟨.statement, "", .yes, .no, "(3) Supplemental Medical Reports 125 454 Division of Occupational Safety", [], (.fact "(3) Supplemental Medical Reports 125 454 Division of Occupational Safety"), .nonoperative, 287618⟩,
  -- (1) Employment Agencies Licensing (a) One to four counsellors $250 per year plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(1) Employment Agencies Licensing (a) One to four counsellors $250 per year plus $50 surcharge**", [], (.fact "(1) Employment Agencies Licensing (a) One to four counsellors $250 per year plus $50 surcharge**"), .nonoperative, 287619⟩,
  -- (b) Five or more counsellors 500 per year plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(b) Five or more counsellors 500 per year plus $50 surcharge**", [], (.fact "(b) Five or more counsellors 500 per year plus $50 surcharge**"), .nonoperative, 287620⟩,
  -- (2) Registered Employment Agencies
  ⟨.statement, "", .yes, .no, "(2) Registered Employment Agencies", [], (.fact "(2) Registered Employment Agencies"), .nonoperative, 287621⟩,
  -- (a) Main Office 250 per year plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(a) Main Office 250 per year plus $50 surcharge**", [], (.fact "(a) Main Office 250 per year plus $50 surcharge**"), .nonoperative, 287622⟩,
  -- (b) Each branch office 130 per year plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(b) Each branch office 130 per year plus $50 surcharge**", [], (.fact "(b) Each branch office 130 per year plus $50 surcharge**"), .nonoperative, 287623⟩,
  -- (3) Blood Lead Test 20 per test (4) Apprentice Training Issuance of Certification Letter 30 per letter Right to Know Program
  ⟨.statement, "", .yes, .no, "(3) Blood Lead Test 20 per test (4) Apprentice Training Issuance of Certification Letter 30 per letter Right to Know Program", [], (.fact "(3) Blood Lead Test 20 per test (4) Apprentice Training Issuance of Certification Letter 30 per letter Right to Know Program"), .nonoperative, 287624⟩,
  -- (5) Third Party Instructor/Consultant Registration $20 annual
  ⟨.statement, "", .yes, .no, "(5) Third Party Instructor/Consultant Registration $20 annual", [], (.fact "(5) Third Party Instructor/Consultant Registration $20 annual"), .nonoperative, 287625⟩,
  -- (6) Right to Know Training Seminar Attendance fee 50 per person Asbestos Abatement
  ⟨.statement, "", .yes, .no, "(6) Right to Know Training Seminar Attendance fee 50 per person Asbestos Abatement", [], (.fact "(6) Right to Know Training Seminar Attendance fee 50 per person Asbestos Abatement"), .nonoperative, 287626⟩
]
def art16013p48 : Array Rule := #[
  -- (7) Asbestos Abatement Contractor $2,000 annual plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(7) Asbestos Abatement Contractor $2,000 annual plus $50 surcharge**", [], (.fact "(7) Asbestos Abatement Contractor $2,000 annual plus $50 surcharge**"), .nonoperative, 287627⟩,
  -- (8) Asbestos Abatement Certifications
  ⟨.statement, "", .yes, .no, "(8) Asbestos Abatement Certifications", [], (.fact "(8) Asbestos Abatement Certifications"), .nonoperative, 287628⟩,
  -- (a) Supervisor 200 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(a) Supervisor 200 annual plus $25 surcharge**", [], (.fact "(a) Supervisor 200 annual plus $25 surcharge**"), .nonoperative, 287629⟩,
  -- (b) Management Planner 600 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(b) Management Planner 600 annual plus $25 surcharge**", [], (.fact "(b) Management Planner 600 annual plus $25 surcharge**"), .nonoperative, 287630⟩,
  -- (c) Inspector 600 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(c) Inspector 600 annual plus $25 surcharge**", [], (.fact "(c) Inspector 600 annual plus $25 surcharge**"), .nonoperative, 287631⟩,
  -- (d) Project Designer 600 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(d) Project Designer 600 annual plus $25 surcharge**", [], (.fact "(d) Project Designer 600 annual plus $25 surcharge**"), .nonoperative, 287632⟩,
  -- (e) Project Monitor 600 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(e) Project Monitor 600 annual plus $25 surcharge**", [], (.fact "(e) Project Monitor 600 annual plus $25 surcharge**"), .nonoperative, 287633⟩,
  -- (f) Analytical Services 700 annual plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(f) Analytical Services 700 annual plus $50 surcharge**", [], (.fact "(f) Analytical Services 700 annual plus $50 surcharge**"), .nonoperative, 287634⟩,
  -- (g) Training Provider 1,700 annual plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(g) Training Provider 1,700 annual plus $50 surcharge**", [], (.fact "(g) Training Provider 1,700 annual plus $50 surcharge**"), .nonoperative, 287635⟩,
  -- (9) Asbestos Abatement Worker License 50 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(9) Asbestos Abatement Worker License 50 annual plus $25 surcharge**", [], (.fact "(9) Asbestos Abatement Worker License 50 annual plus $25 surcharge**"), .nonoperative, 287636⟩,
  -- (10) Asbestos Abatement Duplicate License 20 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(10) Asbestos Abatement Duplicate License 20 annual plus $25 surcharge**", [], (.fact "(10) Asbestos Abatement Duplicate License 20 annual plus $25 surcharge**"), .nonoperative, 287637⟩,
  -- (11) Asbestos Abatement Duplicate Certification 20 annual plus $25 surcharge** Note: A person applying for certification as an Asbestos Abatement Inspector and as an Asbestos Management Planner at the same time need play only one fee (including surcharge).
  ⟨.statement, "", .yes, .no, "(11) Asbestos Abatement Duplicate Certification 20 annual plus $25 surcharge** Note: A person applying for certification as an Asbestos Abatement Inspector and as an Asbestos Management Planner at the same time need play only one fee (including surcharge).", [], (.fact "(11) Asbestos Abatement Duplicate Certification 20 annual plus $25 surcharge** Note: A person applying for certification as an Asbestos Abatement Inspector and as an Asbestos Management Planner at the same time need play only one fee (including surcharge)."), .nonoperative, 287638⟩,
  -- Lead Abatement (12) De-leader Contractor License $500 annual plus $25 DPH surcharge* plus $50 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212.
  ⟨.statement, "", .yes, .no, "Lead Abatement (12) De-leader Contractor License $500 annual plus $25 DPH surcharge* plus $50 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212.", [], (.fact "Lead Abatement (12) De-leader Contractor License $500 annual plus $25 DPH surcharge* plus $50 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212."), .nonoperative, 287639⟩,
  -- (13) De-leader Supervisor License $100 annual plus $25 DPH surcharge* plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(13) De-leader Supervisor License $100 annual plus $25 DPH surcharge* plus $25 surcharge**", [], (.fact "(13) De-leader Supervisor License $100 annual plus $25 DPH surcharge* plus $25 surcharge**"), .nonoperative, 287640⟩,
  -- (14) De-leader Certification - Trainer Provider 1,700 annual plus $25 DPH surcharge* plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(14) De-leader Certification - Trainer Provider 1,700 annual plus $25 DPH surcharge* plus $50 surcharge**", [], (.fact "(14) De-leader Certification - Trainer Provider 1,700 annual plus $25 DPH surcharge* plus $50 surcharge**"), .nonoperative, 287641⟩,
  -- (15) De-leader Duplicate License 20 annual plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(15) De-leader Duplicate License 20 annual plus $25 surcharge**", [], (.fact "(15) De-leader Duplicate License 20 annual plus $25 surcharge**"), .nonoperative, 287642⟩,
  -- (16) Lead-safe Renovator Contractor License 300 every five years (including the $50 surcharge per year for the second through fifth years of the license) plus $25 DPH surcharge* plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(16) Lead-safe Renovator Contractor License 300 every five years (including the $50 surcharge per year for the second through fifth years of the license) plus $25 DPH surcharge* plus $50 surcharge**", [], (.fact "(16) Lead-safe Renovator Contractor License 300 every five years (including the $50 surcharge per year for the second through fifth years of the license) plus $25 DPH surcharge* plus $50 surcharge**"), .nonoperative, 287643⟩,
  -- (17) Lead-safe Renovator Supervisor License 100 annual plus $25 DPH surcharge* plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(17) Lead-safe Renovator Supervisor License 100 annual plus $25 DPH surcharge* plus $25 surcharge**", [], (.fact "(17) Lead-safe Renovator Supervisor License 100 annual plus $25 DPH surcharge* plus $25 surcharge**"), .nonoperative, 287644⟩,
  -- (18) Lead-safe Renovator Training Provider 1,700 annual (waived for State, federally recognized Indian Tribe, local government or non-profit organization) plus $25 DPH surcharge* plus $50 surcharge**
  ⟨.statement, "", .yes, .no, "(18) Lead-safe Renovator Training Provider 1,700 annual (waived for State, federally recognized Indian Tribe, local government or non-profit organization) plus $25 DPH surcharge* plus $50 surcharge**", [], (.fact "(18) Lead-safe Renovator Training Provider 1,700 annual (waived for State, federally recognized Indian Tribe, local government or non-profit organization) plus $25 DPH surcharge* plus $50 surcharge**"), .nonoperative, 287645⟩,
  -- (19) Lead-safe Renovator Duplicate License 20 annual plus $25 surcharge** (20 Deleader Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge**
  ⟨.statement, "", .yes, .no, "(19) Lead-safe Renovator Duplicate License 20 annual plus $25 surcharge** (20 Deleader Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge**", [], (.fact "(19) Lead-safe Renovator Duplicate License 20 annual plus $25 surcharge** (20 Deleader Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge**"), .nonoperative, 287646⟩,
  -- (21) Lead-safe Renovator Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212.
  ⟨.statement, "", .yes, .no, "(21) Lead-safe Renovator Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212.", [], (.fact "(21) Lead-safe Renovator Worker License 0 annual plus $25 DPH surcharge plus $25 surcharge** * A surcharge is added to the licensure, registration or certification fees of persons licensed to perform deleading services, pursuant to the provisions of St. 1993, c. 482, § 22. ** A surcharge is added to the licensure, registration or certification fees and to the renewal or duplication of licensure, registration or certification fees pursuant to the provisions of St. 2002, c. 184, § 212."), .nonoperative, 287647⟩,
  -- Minimum Wage Program (20) Seasonal Wage Certificates for Residential and Day Camps $100 per person
  ⟨.statement, "", .yes, .no, "Minimum Wage Program (20) Seasonal Wage Certificates for Residential and Day Camps $100 per person", [], (.fact "Minimum Wage Program (20) Seasonal Wage Certificates for Residential and Day Camps $100 per person"), .nonoperative, 287648⟩,
  -- (21) Special Wage Permits for Sheltered Workshops, Employees with Disabilities in Community Employment, and Student Waivers 100 per year
  ⟨.statement, "", .yes, .no, "(21) Special Wage Permits for Sheltered Workshops, Employees with Disabilities in Community Employment, and Student Waivers 100 per year", [], (.fact "(21) Special Wage Permits for Sheltered Workshops, Employees with Disabilities in Community Employment, and Student Waivers 100 per year"), .nonoperative, 287649⟩,
  -- (22) 120 Day Seasonal Permits for Overtime Exemptions 200 per season
  ⟨.statement, "", .yes, .no, "(22) 120 Day Seasonal Permits for Overtime Exemptions 200 per season", [], (.fact "(22) 120 Day Seasonal Permits for Overtime Exemptions 200 per season"), .nonoperative, 287650⟩
]
def art16013p49 : Array Rule := #[
  -- (23) Approval for Employee Uniform Deposits and Waivers 100 per year DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 456 Department of Labor Relations 1.
  ⟨.statement, "", .yes, .no, "(23) Approval for Employee Uniform Deposits and Waivers 100 per year DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 456 Department of Labor Relations 1.", [], (.fact "(23) Approval for Employee Uniform Deposits and Waivers 100 per year DEPARTMENT OF LABOR AND WORKFORCE DEVELOPMENT 456 Department of Labor Relations 1."), .nonoperative, 287651⟩,
  -- The filing fee for an application for public sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,000;
  ⟨.statement, "", .yes, .no, "The filing fee for an application for public sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,000;", [], (.fact "The filing fee for an application for public sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,000;"), .nonoperative, 287652⟩,
  -- provided, however, that the fee shall be paid in equal shares by the party seeking application and the answering party;
  ⟨.duty, "", (.fact "provided, however, that the fee"), .no, "be paid in equal shares by the party seeking application and the answering party", [], (.fact "be paid in equal shares by the party seeking application and the answering party"), .review, 287653⟩,
  -- provided, further, that the Director of the Department of Labor Relations may, where appropriate, provide for the waiver of the filing fee for any particular controversy or classes of controversies.
  ⟨.permission, "provided, further", (.both (.fact "where appropriate") (.fact "that the Director of the Department of Labor Relations")), .no, "provide for the waiver of the filing fee for any particular controversy or classes of controversies", [], (.fact "provide for the waiver of the filing fee for any particular controversy or classes of controversies"), .review, 287654⟩,
  -- 2. The filing fee for an application for private sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,500;
  ⟨.statement, "", .yes, .no, "2. The filing fee for an application for private sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,500;", [], (.fact "2. The filing fee for an application for private sector grievance arbitration filed pursuant to M.G.L. c. 150, § 6 is $1,500;"), .nonoperative, 287655⟩,
  -- provided, however, that the fee shall be paid in equal shares by the party seeking application and the answering party;
  ⟨.duty, "", (.fact "provided, however, that the fee"), .no, "be paid in equal shares by the party seeking application and the answering party", [], (.fact "be paid in equal shares by the party seeking application and the answering party"), .review, 287656⟩,
  -- provided, further, that the Director of the Department of Labor Relations may, where appropriate, provide for the waiver of the filing fee for any particular controversy or classes of controversies.
  ⟨.permission, "provided, further", (.both (.fact "where appropriate") (.fact "that the Director of the Department of Labor Relations")), .no, "provide for the waiver of the filing fee for any particular controversy or classes of controversies", [], (.fact "provide for the waiver of the filing fee for any particular controversy or classes of controversies"), .review, 287657⟩,
  -- 3. The filing fee for an application for grievance mediation filed pursuant to M.G.L. c. 150, § 6 is $300;
  ⟨.statement, "", .yes, .no, "3. The filing fee for an application for grievance mediation filed pursuant to M.G.L. c. 150, § 6 is $300;", [], (.fact "3. The filing fee for an application for grievance mediation filed pursuant to M.G.L. c. 150, § 6 is $300;"), .nonoperative, 287658⟩,
  -- provided, however, that the fee shall be paid in equal shares by the party seeking application and the answering party;
  ⟨.duty, "", (.fact "provided, however, that the fee"), .no, "be paid in equal shares by the party seeking application and the answering party", [], (.fact "be paid in equal shares by the party seeking application and the answering party"), .review, 287659⟩,
  -- provided, further, that the Director of the Department of Labor Relations may, where appropriate, provide for the waiver of the filing fee for any particular controversy or classes of controversies.
  ⟨.permission, "provided, further", (.both (.fact "where appropriate") (.fact "that the Director of the Department of Labor Relations")), .no, "provide for the waiver of the filing fee for any particular controversy or classes of controversies", [], (.fact "provide for the waiver of the filing fee for any particular controversy or classes of controversies"), .review, 287660⟩,
  -- 4. The filing fee for a petition for mediation and fact-finding pursuant to M.G.L. c. 150E, § 9 and 456 CMR 21.03: Initiation of Interest Mediation and Fact-finding or for a request for voluntary interest mediation pursuant to 456 CMR 21.04: Voluntary Interest Mediation is $1,000;
  ⟨.statement, "", .yes, .no, "4. The filing fee for a petition for mediation and fact-finding pursuant to M.G.L. c. 150E, § 9 and 456 CMR 21.03: Initiation of Interest Mediation and Fact-finding or for a request for voluntary interest mediation pursuant to 456 CMR 21.04: Voluntary Interest Mediation is $1,000;", [], (.fact "4. The filing fee for a petition for mediation and fact-finding pursuant to M.G.L. c. 150E, § 9 and 456 CMR 21.03: Initiation of Interest Mediation and Fact-finding or for a request for voluntary interest mediation pursuant to 456 CMR 21.04: Voluntary Interest Mediation is $1,000;"), .nonoperative, 287661⟩,
  -- provided, however, that the fee shall be paid in equal shares by the party seeking application and the answering party;
  ⟨.duty, "", (.fact "provided, however, that the fee"), .no, "be paid in equal shares by the party seeking application and the answering party", [], (.fact "be paid in equal shares by the party seeking application and the answering party"), .review, 287662⟩,
  -- provided, further, that the Director of the Department of Labor Relations may, where appropriate, provide for the waiver of the filing fee for any particular controversy or classes of controversies.
  ⟨.permission, "provided, further", (.both (.fact "where appropriate") (.fact "that the Director of the Department of Labor Relations")), .no, "provide for the waiver of the filing fee for any particular controversy or classes of controversies", [], (.fact "provide for the waiver of the filing fee for any particular controversy or classes of controversies"), .review, 287663⟩,
  -- The Director shall waive the fee based on a showing of financial hardship as determined by the Director.
  ⟨.duty, "The Director", .yes, .no, "waive the fee based on a showing of financial hardship as determined by the Director", [], (.fact "waive the fee based on a showing of financial hardship as determined by the Director"), .draft, 287664⟩,
  -- EXECUTIVE OFFICE OF PUBLIC SAFETY 520 Department of Public Safety
  ⟨.statement, "", .yes, .no, "EXECUTIVE OFFICE OF PUBLIC SAFETY 520 Department of Public Safety", [], (.fact "EXECUTIVE OFFICE OF PUBLIC SAFETY 520 Department of Public Safety"), .nonoperative, 287665⟩,
  -- (1) Certificates of Registration Relating to Fire Extinguishing Systems: Type A, B, C, D $60 biennial
  ⟨.statement, "", .yes, .no, "(1) Certificates of Registration Relating to Fire Extinguishing Systems: Type A, B, C, D $60 biennial", [], (.fact "(1) Certificates of Registration Relating to Fire Extinguishing Systems: Type A, B, C, D $60 biennial"), .nonoperative, 287666⟩,
  -- (2) Extinguishers and Fire Extinguishing Systems: Type E, F, G, H $50 biennial
  ⟨.statement, "", .yes, .no, "(2) Extinguishers and Fire Extinguishing Systems: Type E, F, G, H $50 biennial", [], (.fact "(2) Extinguishers and Fire Extinguishing Systems: Type E, F, G, H $50 biennial"), .nonoperative, 287667⟩,
  -- (3) Carnival Attendant License 5 annual A new license is required, if the attendant works for another operator lessee, or owner, if such employment is within the same annual period.
  ⟨.statement, "", .yes, .no, "(3) Carnival Attendant License 5 annual A new license is required, if the attendant works for another operator lessee, or owner, if such employment is within the same annual period.", [], (.fact "(3) Carnival Attendant License 5 annual A new license is required, if the attendant works for another operator lessee, or owner, if such employment is within the same annual period."), .nonoperative, 287668⟩,
  -- (4) Civil Fine Appeals 100 per appeal Department of State Police
  ⟨.statement, "", .yes, .no, "(4) Civil Fine Appeals 100 per appeal Department of State Police", [], (.fact "(4) Civil Fine Appeals 100 per appeal Department of State Police"), .nonoperative, 287669⟩,
  -- (1) Police Detail Administrative Fee.
  ⟨.statement, "", .yes, .no, "(1) Police Detail Administrative Fee.", [], (.fact "(1) Police Detail Administrative Fee."), .nonoperative, 287670⟩,
  -- 10% of the cost Provided that no such administrative fee shall be charged to, of the detail as or paid by, directly or indirectly, any state agency as defined determined by the in M.G.L. c. 29, § 1;
  ⟨.duty, "10% of the cost", (.fact "Provided that no such administrative fee"), .no, "be charged to, of the detail as or paid by, directly or indirectly, any state agency as defined determined by the in M.G.L. c. 29, § 1", [], (.fact "be charged to, of the detail as or paid by, directly or indirectly, any state agency as defined determined by the in M.G.L. c. 29, § 1"), .review, 287671⟩,
  -- provided that state authorities as defined Department of in said section shall be subject to such administrative fees.
  ⟨.status, "", (.both (.fact "provided that state authorities as defined Department of in said section") (.fact "subject to such administrative fees")), .no, "shall be", [], (.fact "shall be"), .review, 287672⟩,
  -- Police (2) Private Detective, Watch-Guard Patrol Agency
  ⟨.statement, "", .yes, .no, "Police (2) Private Detective, Watch-Guard Patrol Agency", [], (.fact "Police (2) Private Detective, Watch-Guard Patrol Agency"), .nonoperative, 287673⟩,
  -- (a) Initial License 550 (b) Renewal 150 annual
  ⟨.statement, "", .yes, .no, "(a) Initial License 550 (b) Renewal 150 annual", [], (.fact "(a) Initial License 550 (b) Renewal 150 annual"), .nonoperative, 287674⟩
]
def art16013p50 : Array Rule := #[
  -- (3) Special Police License (a) Initial License 100 three years
  ⟨.statement, "", .yes, .no, "(3) Special Police License (a) Initial License 100 three years", [], (.fact "(3) Special Police License (a) Initial License 100 three years"), .nonoperative, 287675⟩,
  -- (b) Renewal 75 three years (4) DNA Sample 110 per sample Provided that an indigent person as provided in M.G.L. c. 261, § 27A shall not be charged.
  ⟨.ban, "Renewal 75 three years (4) DNA Sample 110 per sample § 27A", (.fact "Provided that an indigent person as provided in M.G.L. c. 261"), .no, "be charged", [], (.fact "be charged"), .review, 287676⟩,
  -- Criminal History Systems Board (1) Non-resident License
  ⟨.statement, "", .yes, .no, "Criminal History Systems Board (1) Non-resident License", [], (.fact "Criminal History Systems Board (1) Non-resident License"), .nonoperative, 287677⟩,
  -- (a) Original or Renewal Temporary 10 annual
  ⟨.statement, "", .yes, .no, "(a) Original or Renewal Temporary 10 annual", [], (.fact "(a) Original or Renewal Temporary 10 annual"), .nonoperative, 287678⟩,
  -- (b) Banks 20 two years (c) Machine Gun 40 two years
  ⟨.statement, "", .yes, .no, "(b) Banks 20 two years (c) Machine Gun 40 two years", [], (.fact "(b) Banks 20 two years (c) Machine Gun 40 two years"), .nonoperative, 287679⟩,
  -- (2) Sale of Forms (a) FA4 - Machine Gun 1 per form
  ⟨.statement, "", .yes, .no, "(2) Sale of Forms (a) FA4 - Machine Gun 1 per form", [], (.fact "(2) Sale of Forms (a) FA4 - Machine Gun 1 per form"), .nonoperative, 287680⟩,
  -- (b) FA10 - Record of Sale of Gun 20 per book
  ⟨.statement, "", .yes, .no, "(b) FA10 - Record of Sale of Gun 20 per book", [], (.fact "(b) FA10 - Record of Sale of Gun 20 per book"), .nonoperative, 287681⟩,
  -- (c) FA11 - Purchase Permit 1 per form
  ⟨.statement, "", .yes, .no, "(c) FA11 - Purchase Permit 1 per form", [], (.fact "(c) FA11 - Purchase Permit 1 per form"), .nonoperative, 287682⟩,
  -- (d) FA19 - License to Carry Firearm 2 per form
  ⟨.statement, "", .yes, .no, "(d) FA19 - License to Carry Firearm 2 per form", [], (.fact "(d) FA19 - License to Carry Firearm 2 per form"), .nonoperative, 287683⟩,
  -- (e) FA20 - Air Rifle .50 per book (3) Alien Permit to Possess a Rifle or Shotgun 10 annual Inspection Section
  ⟨.statement, "", .yes, .no, "(e) FA20 - Air Rifle .50 per book (3) Alien Permit to Possess a Rifle or Shotgun 10 annual Inspection Section", [], (.fact "(e) FA20 - Air Rifle .50 per book (3) Alien Permit to Possess a Rifle or Shotgun 10 annual Inspection Section"), .nonoperative, 287684⟩,
  -- (1) Limited Shop Inspections (a) Certificate of Competency 40 biennial
  ⟨.statement, "", .yes, .no, "(1) Limited Shop Inspections (a) Certificate of Competency 40 biennial", [], (.fact "(1) Limited Shop Inspections (a) Certificate of Competency 40 biennial"), .nonoperative, 287685⟩,
  -- (b) Renewal of Certificate 20 biennial
  ⟨.statement, "", .yes, .no, "(b) Renewal of Certificate 20 biennial", [], (.fact "(b) Renewal of Certificate 20 biennial"), .nonoperative, 287686⟩,
  -- (2) Above Ground Tank Inspection (a) Original Inspection Aboveground tanks under 100,000 100 Aboveground tanks over 100,000 1 for each 1,000 gal
  ⟨.statement, "", .yes, .no, "(2) Above Ground Tank Inspection (a) Original Inspection Aboveground tanks under 100,000 100 Aboveground tanks over 100,000 1 for each 1,000 gal", [], (.fact "(2) Above Ground Tank Inspection (a) Original Inspection Aboveground tanks under 100,000 100 Aboveground tanks over 100,000 1 for each 1,000 gal"), .nonoperative, 287687⟩,
  -- (b) Re-inspection 1. One Tank at Location 30 per tank 2.
  ⟨.statement, "", .yes, .no, "(b) Re-inspection 1. One Tank at Location 30 per tank 2.", [], (.fact "(b) Re-inspection 1. One Tank at Location 30 per tank 2."), .nonoperative, 287688⟩,
  -- Two Tanks at Location 20 per tank 3.
  ⟨.statement, "", .yes, .no, "Two Tanks at Location 20 per tank 3.", [], (.fact "Two Tanks at Location 20 per tank 3."), .nonoperative, 287689⟩,
  -- 3 - 10 Tanks at Location, Less than 1,000,000 gal.
  ⟨.statement, "", .yes, .no, "3 - 10 Tanks at Location, Less than 1,000,000 gal.", [], (.fact "3 - 10 Tanks at Location, Less than 1,000,000 gal."), .nonoperative, 287690⟩,
  -- Total Capacity 15 per tank 4. 3-10 Tanks at Location, more than 1,000,000 gal.
  ⟨.statement, "", .yes, .no, "Total Capacity 15 per tank 4. 3-10 Tanks at Location, more than 1,000,000 gal.", [], (.fact "Total Capacity 15 per tank 4. 3-10 Tanks at Location, more than 1,000,000 gal."), .nonoperative, 287691⟩,
  -- Total Capacity 25 per tank (3) Air Tank Inspection, Per Tank 50 biennial
  ⟨.statement, "", .yes, .no, "Total Capacity 25 per tank (3) Air Tank Inspection, Per Tank 50 biennial", [], (.fact "Total Capacity 25 per tank (3) Air Tank Inspection, Per Tank 50 biennial"), .nonoperative, 287692⟩,
  -- (4) Boiler Inspection (a) External - Steam 50 annual
  ⟨.statement, "", .yes, .no, "(4) Boiler Inspection (a) External - Steam 50 annual", [], (.fact "(4) Boiler Inspection (a) External - Steam 50 annual"), .nonoperative, 287693⟩,
  -- (b) Cast Iron - Steam 50 annual (c) Other than Cast Iron - Steam 100 annual
  ⟨.statement, "", .yes, .no, "(b) Cast Iron - Steam 50 annual (c) Other than Cast Iron - Steam 100 annual", [], (.fact "(b) Cast Iron - Steam 50 annual (c) Other than Cast Iron - Steam 100 annual"), .nonoperative, 287694⟩,
  -- (5) Certificate of Inspection - Boiler 50 per certificate
  ⟨.statement, "", .yes, .no, "(5) Certificate of Inspection - Boiler 50 per certificate", [], (.fact "(5) Certificate of Inspection - Boiler 50 per certificate"), .nonoperative, 287695⟩,
  -- (6) Certificate of Inspection - Pressure Vessel 50 per certificate
  ⟨.statement, "", .yes, .no, "(6) Certificate of Inspection - Pressure Vessel 50 per certificate", [], (.fact "(6) Certificate of Inspection - Pressure Vessel 50 per certificate"), .nonoperative, 287696⟩,
  -- (7) Appeal in Examination 20 (8) Lost and Duplicate Licenses 20
  ⟨.statement, "", .yes, .no, "(7) Appeal in Examination 20 (8) Lost and Duplicate Licenses 20", [], (.fact "(7) Appeal in Examination 20 (8) Lost and Duplicate Licenses 20"), .nonoperative, 287697⟩,
  -- (9) Duplicate Elevator Inspection Certificate 25 per certificate
  ⟨.statement, "", .yes, .no, "(9) Duplicate Elevator Inspection Certificate 25 per certificate", [], (.fact "(9) Duplicate Elevator Inspection Certificate 25 per certificate"), .nonoperative, 287698⟩
]
def art16013p51 : Array Rule := #[
  -- (10) License Renewals Except Hoisting Machinery and Oil Burner Apprentice 35 biennial
  ⟨.statement, "", .yes, .no, "(10) License Renewals Except Hoisting Machinery and Oil Burner Apprentice 35 biennial", [], (.fact "(10) License Renewals Except Hoisting Machinery and Oil Burner Apprentice 35 biennial"), .nonoperative, 287699⟩,
  -- (11) Certificate of Competency - Pressure Vessel Inspector 100 biennial Renewal 75 biennial
  ⟨.statement, "", .yes, .no, "(11) Certificate of Competency - Pressure Vessel Inspector 100 biennial Renewal 75 biennial", [], (.fact "(11) Certificate of Competency - Pressure Vessel Inspector 100 biennial Renewal 75 biennial"), .nonoperative, 287700⟩,
  -- (12) Certificate of Competency - Amusement Device Inspector 100 biennial Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(12) Certificate of Competency - Amusement Device Inspector 100 biennial Renewal 50 biennial", [], (.fact "(12) Certificate of Competency - Amusement Device Inspector 100 biennial Renewal 50 biennial"), .nonoperative, 287701⟩,
  -- (13) Nuclear Power Plant Operator and Engineer Nuclear Power Plant Operator
  ⟨.statement, "", .yes, .no, "(13) Nuclear Power Plant Operator and Engineer Nuclear Power Plant Operator", [], (.fact "(13) Nuclear Power Plant Operator and Engineer Nuclear Power Plant Operator"), .nonoperative, 287702⟩,
  -- (a) Examination 35 (b) Special Examination 225
  ⟨.statement, "", .yes, .no, "(a) Examination 35 (b) Special Examination 225", [], (.fact "(a) Examination 35 (b) Special Examination 225"), .nonoperative, 287703⟩,
  -- (c) Senior Supervising Engineer License 130 biennial
  ⟨.statement, "", .yes, .no, "(c) Senior Supervising Engineer License 130 biennial", [], (.fact "(c) Senior Supervising Engineer License 130 biennial"), .nonoperative, 287704⟩,
  -- (d) Operating Engineer License 60 biennial
  ⟨.statement, "", .yes, .no, "(d) Operating Engineer License 60 biennial", [], (.fact "(d) Operating Engineer License 60 biennial"), .nonoperative, 287705⟩,
  -- (e) Assistant Operator License Engineer 60 biennial Engineer
  ⟨.statement, "", .yes, .no, "(e) Assistant Operator License Engineer 60 biennial Engineer", [], (.fact "(e) Assistant Operator License Engineer 60 biennial Engineer"), .nonoperative, 287706⟩,
  -- (a) lst Class Engineering Examination and Initial License 150 Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(a) lst Class Engineering Examination and Initial License 150 Renewal 90 five years", [], (.fact "(a) lst Class Engineering Examination and Initial License 150 Renewal 90 five years"), .nonoperative, 287707⟩,
  -- (b) 2nd Class Engineering Examination and Initial License 150 Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(b) 2nd Class Engineering Examination and Initial License 150 Renewal 90 five years", [], (.fact "(b) 2nd Class Engineering Examination and Initial License 150 Renewal 90 five years"), .nonoperative, 287708⟩,
  -- (c) 3rd Class Engineering Examination and Initial License 100 Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(c) 3rd Class Engineering Examination and Initial License 100 Renewal 90 five years", [], (.fact "(c) 3rd Class Engineering Examination and Initial License 100 Renewal 90 five years"), .nonoperative, 287709⟩,
  -- (d) 4th Class Engineering Examination and Initial License 50 biennial Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(d) 4th Class Engineering Examination and Initial License 50 biennial Renewal 90 five years", [], (.fact "(d) 4th Class Engineering Examination and Initial License 50 biennial Renewal 90 five years"), .nonoperative, 287710⟩,
  -- (14) Hoisting Machinery (a) Operator License 75 biennial
  ⟨.statement, "", .yes, .no, "(14) Hoisting Machinery (a) Operator License 75 biennial", [], (.fact "(14) Hoisting Machinery (a) Operator License 75 biennial"), .nonoperative, 287711⟩,
  -- (b) Renewal 60 biennial (15) Portable Engineer 30 biennial
  ⟨.statement, "", .yes, .no, "(b) Renewal 60 biennial (15) Portable Engineer 30 biennial", [], (.fact "(b) Renewal 60 biennial (15) Portable Engineer 30 biennial"), .nonoperative, 287712⟩,
  -- (16) Surveys for ASME and "R" Stamps, Per Man 350 per day
  ⟨.statement, "", .yes, .no, "(16) Surveys for ASME and \"R\" Stamps, Per Man 350 per day", [], (.fact "(16) Surveys for ASME and \"R\" Stamps, Per Man 350 per day"), .nonoperative, 287713⟩,
  -- (17) Fireman License (a) First Class - Original 100
  ⟨.statement, "", .yes, .no, "(17) Fireman License (a) First Class - Original 100", [], (.fact "(17) Fireman License (a) First Class - Original 100"), .nonoperative, 287714⟩,
  -- (b) Second Class - Original 100 (c) Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(b) Second Class - Original 100 (c) Renewal 90 five years", [], (.fact "(b) Second Class - Original 100 (c) Renewal 90 five years"), .nonoperative, 287715⟩,
  -- (18) Oil Burner License (a) Technician - Original 75
  ⟨.statement, "", .yes, .no, "(18) Oil Burner License (a) Technician - Original 75", [], (.fact "(18) Oil Burner License (a) Technician - Original 75"), .nonoperative, 287716⟩,
  -- (b) Technician - Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(b) Technician - Renewal 50 biennial", [], (.fact "(b) Technician - Renewal 50 biennial"), .nonoperative, 287717⟩,
  -- (c) Apprentice 40 (d) Apprentice Renewal 20 biennial
  ⟨.statement, "", .yes, .no, "(c) Apprentice 40 (d) Apprentice Renewal 20 biennial", [], (.fact "(c) Apprentice 40 (d) Apprentice Renewal 20 biennial"), .nonoperative, 287718⟩,
  -- (19) Special License (a) To Have Initial 100
  ⟨.statement, "", .yes, .no, "(19) Special License (a) To Have Initial 100", [], (.fact "(19) Special License (a) To Have Initial 100"), .nonoperative, 287719⟩,
  -- (b) To Have Renewal 90 five years (c) to Operate Initial 100
  ⟨.statement, "", .yes, .no, "(b) To Have Renewal 90 five years (c) to Operate Initial 100", [], (.fact "(b) To Have Renewal 90 five years (c) to Operate Initial 100"), .nonoperative, 287720⟩,
  -- (d) To Operate Renewal 90 five years
  ⟨.statement, "", .yes, .no, "(d) To Operate Renewal 90 five years", [], (.fact "(d) To Operate Renewal 90 five years"), .nonoperative, 287721⟩,
  -- (20) Refrigeration/Air Conditioning Inspections
  ⟨.statement, "", .yes, .no, "(20) Refrigeration/Air Conditioning Inspections", [], (.fact "(20) Refrigeration/Air Conditioning Inspections"), .nonoperative, 287722⟩
]
def art16013p52 : Array Rule := #[
  -- (a) Minimum Fee for 20 Ton Capacity 60 annual
  ⟨.statement, "", .yes, .no, "(a) Minimum Fee for 20 Ton Capacity 60 annual", [], (.fact "(a) Minimum Fee for 20 Ton Capacity 60 annual"), .nonoperative, 287723⟩,
  -- (b) Additional Fee for each 20 Tons 2 annual
  ⟨.statement, "", .yes, .no, "(b) Additional Fee for each 20 Tons 2 annual", [], (.fact "(b) Additional Fee for each 20 Tons 2 annual"), .nonoperative, 287724⟩,
  -- (c) Maximum Fee 300 annual Building Inspection
  ⟨.statement, "", .yes, .no, "(c) Maximum Fee 300 annual Building Inspection", [], (.fact "(c) Maximum Fee 300 annual Building Inspection"), .nonoperative, 287725⟩,
  -- (21) Certificate of Inspection (a) Care Facility for Intellectually or 100 annual Developmentally Disabled
  ⟨.statement, "", .yes, .no, "(21) Certificate of Inspection (a) Care Facility for Intellectually or 100 annual Developmentally Disabled", [], (.fact "(21) Certificate of Inspection (a) Care Facility for Intellectually or 100 annual Developmentally Disabled"), .nonoperative, 287726⟩,
  -- (b) Group Residences 200 biennial (c) Clinics, Rest Homes, Infirmaries, Assembly 200 biennial (Institutional Buildings)
  ⟨.statement, "", .yes, .no, "(b) Group Residences 200 biennial (c) Clinics, Rest Homes, Infirmaries, Assembly 200 biennial (Institutional Buildings)", [], (.fact "(b) Group Residences 200 biennial (c) Clinics, Rest Homes, Infirmaries, Assembly 200 biennial (Institutional Buildings)"), .nonoperative, 287727⟩,
  -- (d) Hospitals and Nursing Homes 1. First 100 Beds 100 biennial 2.
  ⟨.statement, "", .yes, .no, "(d) Hospitals and Nursing Homes 1. First 100 Beds 100 biennial 2.", [], (.fact "(d) Hospitals and Nursing Homes 1. First 100 Beds 100 biennial 2."), .nonoperative, 287728⟩,
  -- Each Additional 25 Beds 10 biennial
  ⟨.statement, "", .yes, .no, "Each Additional 25 Beds 10 biennial", [], (.fact "Each Additional 25 Beds 10 biennial"), .nonoperative, 287729⟩,
  -- (22) Motion Picture Operator (Cinematograph)
  ⟨.statement, "", .yes, .no, "(22) Motion Picture Operator (Cinematograph)", [], (.fact "(22) Motion Picture Operator (Cinematograph)"), .nonoperative, 287730⟩,
  -- (a) Application for Examination and License 50 biennial
  ⟨.statement, "", .yes, .no, "(a) Application for Examination and License 50 biennial", [], (.fact "(a) Application for Examination and License 50 biennial"), .nonoperative, 287731⟩,
  -- (b) Renewal License 50 biennial (c) Limited License and Renewal 10 biennial
  ⟨.statement, "", .yes, .no, "(b) Renewal License 50 biennial (c) Limited License and Renewal 10 biennial", [], (.fact "(b) Renewal License 50 biennial (c) Limited License and Renewal 10 biennial"), .nonoperative, 287732⟩,
  -- (d) Certificate of Inspection: Cinematograph Booth or Enclosure 25
  ⟨.statement, "", .yes, .no, "(d) Certificate of Inspection: Cinematograph Booth or Enclosure 25", [], (.fact "(d) Certificate of Inspection: Cinematograph Booth or Enclosure 25"), .nonoperative, 287733⟩,
  -- (23) Ticket Agencies (a) Initial License 250
  ⟨.statement, "", .yes, .no, "(23) Ticket Agencies (a) Initial License 250", [], (.fact "(23) Ticket Agencies (a) Initial License 250"), .nonoperative, 287734⟩,
  -- (b) Renewal 250 annual (24) Booking Agencies
  ⟨.statement, "", .yes, .no, "(b) Renewal 250 annual (24) Booking Agencies", [], (.fact "(b) Renewal 250 annual (24) Booking Agencies"), .nonoperative, 287735⟩,
  -- (a) Initial License 375 (b) Renewal 375 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial License 375 (b) Renewal 375 biennial", [], (.fact "(a) Initial License 375 (b) Renewal 375 biennial"), .nonoperative, 287736⟩,
  -- (25) Weekly Entertainment Permits (a) Regular Hours 10
  ⟨.statement, "", .yes, .no, "(25) Weekly Entertainment Permits (a) Regular Hours 10", [], (.fact "(25) Weekly Entertainment Permits (a) Regular Hours 10"), .nonoperative, 287737⟩,
  -- (b) Special Hours 20 (26) Apprentice sprinkler fitter license:
  ⟨.statement, "", .yes, .no, "(b) Special Hours 20 (26) Apprentice sprinkler fitter license:", [], (.fact "(b) Special Hours 20 (26) Apprentice sprinkler fitter license:"), .nonoperative, 287738⟩,
  -- (a) Initial 40 (b) Renewal 20 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 40 (b) Renewal 20 biennial", [], (.fact "(a) Initial 40 (b) Renewal 20 biennial"), .nonoperative, 287739⟩,
  -- (27) Journeyman sprinkler fitter license:
  ⟨.statement, "", .yes, .no, "(27) Journeyman sprinkler fitter license:", [], (.fact "(27) Journeyman sprinkler fitter license:"), .nonoperative, 287740⟩,
  -- (a) Initial 75 (b) Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 75 (b) Renewal 50 biennial", [], (.fact "(a) Initial 75 (b) Renewal 50 biennial"), .nonoperative, 287741⟩,
  -- (28) Fire Protection Sprinkler Contractor
  ⟨.statement, "", .yes, .no, "(28) Fire Protection Sprinkler Contractor", [], (.fact "(28) Fire Protection Sprinkler Contractor"), .nonoperative, 287742⟩,
  -- (a) Initial 100 (b) Renewal 75 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 100 (b) Renewal 75 biennial", [], (.fact "(a) Initial 100 (b) Renewal 75 biennial"), .nonoperative, 287743⟩,
  -- (29) Certified Maintenance Mechanic Certificate of Competency Fee and License
  ⟨.statement, "", .yes, .no, "(29) Certified Maintenance Mechanic Certificate of Competency Fee and License", [], (.fact "(29) Certified Maintenance Mechanic Certificate of Competency Fee and License"), .nonoperative, 287744⟩,
  -- (a) Initial 100 (b) Renewal 75 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 100 (b) Renewal 75 biennial", [], (.fact "(a) Initial 100 (b) Renewal 75 biennial"), .nonoperative, 287745⟩,
  -- (30) Concrete Testing Laboratory License 150 annual
  ⟨.statement, "", .yes, .no, "(30) Concrete Testing Laboratory License 150 annual", [], (.fact "(30) Concrete Testing Laboratory License 150 annual"), .nonoperative, 287746⟩
]
def art16013p53 : Array Rule := #[
  -- (31) Manufactured Buildings (a) Manufacturer- Initial Certification (per system) 1200 annual
  ⟨.statement, "", .yes, .no, "(31) Manufactured Buildings (a) Manufacturer- Initial Certification (per system) 1200 annual", [], (.fact "(31) Manufactured Buildings (a) Manufacturer- Initial Certification (per system) 1200 annual"), .nonoperative, 287747⟩,
  -- (b) Manufacturer- Renewal of Certification 650 annual
  ⟨.statement, "", .yes, .no, "(b) Manufacturer- Renewal of Certification 650 annual", [], (.fact "(b) Manufacturer- Renewal of Certification 650 annual"), .nonoperative, 287748⟩,
  -- (c) Labels Per Unit 50 per label (d) Replacement Label 2 per label
  ⟨.statement, "", .yes, .no, "(c) Labels Per Unit 50 per label (d) Replacement Label 2 per label", [], (.fact "(c) Labels Per Unit 50 per label (d) Replacement Label 2 per label"), .nonoperative, 287749⟩,
  -- (e) Labels Per Component 2 per label
  ⟨.statement, "", .yes, .no, "(e) Labels Per Component 2 per label", [], (.fact "(e) Labels Per Component 2 per label"), .nonoperative, 287750⟩,
  -- (f) Inspection Agency- Initial Certification 500 annual
  ⟨.statement, "", .yes, .no, "(f) Inspection Agency- Initial Certification 500 annual", [], (.fact "(f) Inspection Agency- Initial Certification 500 annual"), .nonoperative, 287751⟩,
  -- (g) Inspection Agency- Certification Renewal 500 annual
  ⟨.statement, "", .yes, .no, "(g) Inspection Agency- Certification Renewal 500 annual", [], (.fact "(g) Inspection Agency- Certification Renewal 500 annual"), .nonoperative, 287752⟩,
  -- (32) Registration of Producers of Native Lumber
  ⟨.statement, "", .yes, .no, "(32) Registration of Producers of Native Lumber", [], (.fact "(32) Registration of Producers of Native Lumber"), .nonoperative, 287753⟩,
  -- (a) Initial Registration Fee 100 (b) Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial Registration Fee 100 (b) Renewal 50 biennial", [], (.fact "(a) Initial Registration Fee 100 (b) Renewal 50 biennial"), .nonoperative, 287754⟩,
  -- (33) State Building Code Appeals Board Administrative Hearing 150 per hearing
  ⟨.statement, "", .yes, .no, "(33) State Building Code Appeals Board Administrative Hearing 150 per hearing", [], (.fact "(33) State Building Code Appeals Board Administrative Hearing 150 per hearing"), .nonoperative, 287755⟩,
  -- (34) Annual Amusement Device License 40 per device
  ⟨.statement, "", .yes, .no, "(34) Annual Amusement Device License 40 per device", [], (.fact "(34) Annual Amusement Device License 40 per device"), .nonoperative, 287756⟩,
  -- (35) Amusement Device Inspection Fee
  ⟨.statement, "", .yes, .no, "(35) Amusement Device Inspection Fee", [], (.fact "(35) Amusement Device Inspection Fee"), .nonoperative, 287757⟩,
  -- (a) one to six devices per location 25 per device/ 100 maximum fee
  ⟨.statement, "", .yes, .no, "(a) one to six devices per location 25 per device/ 100 maximum fee", [], (.fact "(a) one to six devices per location 25 per device/ 100 maximum fee"), .nonoperative, 287758⟩,
  -- (b) seven to 11 200 per location (c) 12 to 15 300 per location
  ⟨.statement, "", .yes, .no, "(b) seven to 11 200 per location (c) 12 to 15 300 per location", [], (.fact "(b) seven to 11 200 per location (c) 12 to 15 300 per location"), .nonoperative, 287759⟩,
  -- (d) 16 to 25 400 per location (e) 26 and above 500 per location
  ⟨.statement, "", .yes, .no, "(d) 16 to 25 400 per location (e) 26 and above 500 per location", [], (.fact "(d) 16 to 25 400 per location (e) 26 and above 500 per location"), .nonoperative, 287760⟩,
  -- (36) Amusement Device Re-inspection Fee 25 per device
  ⟨.statement, "", .yes, .no, "(36) Amusement Device Re-inspection Fee 25 per device", [], (.fact "(36) Amusement Device Re-inspection Fee 25 per device"), .nonoperative, 287761⟩,
  -- (37) Building Construction (state projects only) Application fee per building or structure (fee includes plans examination, construction inspection, issuance of building permit, and issuance of certificate of occupancy):
  ⟨.inclusion, "Building Construction (state projects only) Application fee per building or structure (fee", .yes, .no, "plans examination, construction inspection, issuance of building permit, and issuance of certificate of occupancy)", [], (.fact "plans examination, construction inspection, issuance of building permit, and issuance of certificate of occupancy)"), .review, 287762⟩,
  -- (a) Up to first $10 million of contract amount 0.005 times the contract amount
  ⟨.statement, "", .yes, .no, "(a) Up to first $10 million of contract amount 0.005 times the contract amount", [], (.fact "(a) Up to first $10 million of contract amount 0.005 times the contract amount"), .nonoperative, 287763⟩,
  -- (b) Over first $10 million of contract amount 0.0025times the contract amount in addition to fees outlined in (35)(a)
  ⟨.statement, "", .yes, .no, "(b) Over first $10 million of contract amount 0.0025times the contract amount in addition to fees outlined in (35)(a)", [], (.fact "(b) Over first $10 million of contract amount 0.0025times the contract amount in addition to fees outlined in (35)(a)"), .nonoperative, 287764⟩,
  -- (c) Maximum fee per project 150,000
  ⟨.statement, "", .yes, .no, "(c) Maximum fee per project 150,000", [], (.fact "(c) Maximum fee per project 150,000"), .nonoperative, 287765⟩,
  -- (d) Minimum fee per project 25 The contract amount shall include the entire scope of work of the project and shall include all incidental constructions, but shall exclude the cost of plumbing and electrical work.
  ⟨.inclusion, "Minimum fee per project 25 The contract amount", .yes, .no, "the entire scope of work of the project and shall include all incidental constructions, but shall exclude the cost of plumbing and electrical work", [], (.fact "the entire scope of work of the project and shall include all incidental constructions, but shall exclude the cost of plumbing and electrical work"), .review, 287766⟩,
  -- Except, the contract amount for projects at the Boston Convention & Exhibition Center and Massachusetts Water Resources Authority shall include the cost of electrical work.
  ⟨.inclusion, "the contract amount for projects at the Boston Convention & Exhibition Center and Massachusetts Water Resources Authority", .yes, (.fact "Except"), "the cost of electrical work", [], (.fact "the cost of electrical work"), .draft, 287767⟩,
  -- Design fees or any other professional fees associated with construction observation or supervision or construction management need not be included in the calculation.
  ⟨.statement, "", .yes, .no, "Design fees or any other professional fees associated with construction observation or supervision or construction management need not be included in the calculation.", [], (.fact "Design fees or any other professional fees associated with construction observation or supervision or construction management need not be included in the calculation."), .nonoperative, 287768⟩,
  -- Pursuant to M.G.L. c. 161A, § 24, the Massachusetts Bay Transportation Authority shall not be required to pay any fee.
  ⟨.ban, "Pursuant to M.G.L. c. 161A, § 24, the Massachusetts Bay Transportation Authority", .yes, .no, "be required to pay any fee", [], (.fact "be required to pay any fee"), .review, 287769⟩,
  -- (38) Continuing Education for CSL Holders
  ⟨.statement, "", .yes, .no, "(38) Continuing Education for CSL Holders", [], (.fact "(38) Continuing Education for CSL Holders"), .nonoperative, 287770⟩
]
def art16013p54 : Array Rule := #[
  -- (a) Initial Course Application Fee $100 per course plus 25 for each hour or fraction of an hour - valid for two years
  ⟨.statement, "", .yes, .no, "(a) Initial Course Application Fee $100 per course plus 25 for each hour or fraction of an hour - valid for two years", [], (.fact "(a) Initial Course Application Fee $100 per course plus 25 for each hour or fraction of an hour - valid for two years"), .nonoperative, 287771⟩,
  -- (b) Maximum Initial Application Fee Per Course 250
  ⟨.statement, "", .yes, .no, "(b) Maximum Initial Application Fee Per Course 250", [], (.fact "(b) Maximum Initial Application Fee Per Course 250"), .nonoperative, 287772⟩,
  -- (c) Renewal of Course Approval 25 for each hour or fraction of an hour - valid for two years
  ⟨.statement, "", .yes, .no, "(c) Renewal of Course Approval 25 for each hour or fraction of an hour - valid for two years", [], (.fact "(c) Renewal of Course Approval 25 for each hour or fraction of an hour - valid for two years"), .nonoperative, 287773⟩,
  -- (d) Maximum Renewal Fee Per Course 150
  ⟨.statement, "", .yes, .no, "(d) Maximum Renewal Fee Per Course 150", [], (.fact "(d) Maximum Renewal Fee Per Course 150"), .nonoperative, 287774⟩,
  -- (e) Course Coordinator Approval Initial Approval 400 two years Renewal 300 two years
  ⟨.statement, "", .yes, .no, "(e) Course Coordinator Approval Initial Approval 400 two years Renewal 300 two years", [], (.fact "(e) Course Coordinator Approval Initial Approval 400 two years Renewal 300 two years"), .nonoperative, 287775⟩,
  -- (39) Construction Supervisor License (CSL)
  ⟨.statement, "", .yes, .no, "(39) Construction Supervisor License (CSL)", [], (.fact "(39) Construction Supervisor License (CSL)"), .nonoperative, 287776⟩,
  -- (a) Unrestricted license Initial license 150 three years Renewal 100 two years
  ⟨.statement, "", .yes, .no, "(a) Unrestricted license Initial license 150 three years Renewal 100 two years", [], (.fact "(a) Unrestricted license Initial license 150 three years Renewal 100 two years"), .nonoperative, 287777⟩,
  -- (b) Restricted License Initial license 150 three years Renewal 100 two years
  ⟨.statement, "", .yes, .no, "(b) Restricted License Initial license 150 three years Renewal 100 two years", [], (.fact "(b) Restricted License Initial license 150 three years Renewal 100 two years"), .nonoperative, 287778⟩,
  -- (c) Specialty License (masonry, roofing, window & siding, demolition, solid fuel burning appliances, and insulation) Initial license 150 three years Renewal 100 two years
  ⟨.statement, "", .yes, .no, "(c) Specialty License (masonry, roofing, window & siding, demolition, solid fuel burning appliances, and insulation) Initial license 150 three years Renewal 100 two years", [], (.fact "(c) Specialty License (masonry, roofing, window & siding, demolition, solid fuel burning appliances, and insulation) Initial license 150 three years Renewal 100 two years"), .nonoperative, 287779⟩,
  -- (d) Late fee­ (if renewal is within one year of the date of expiration) no penalty
  ⟨.statement, "", .yes, .no, "(d) Late fee­ (if renewal is within one year of the date of expiration) no penalty", [], (.fact "(d) Late fee­ (if renewal is within one year of the date of expiration) no penalty"), .nonoperative, 287780⟩,
  -- (e) Late fee­ (if renewal is more than one year past the date of expiration but less than two years) 100 If a license is more than two years past it expiration date, the applicant must re-take the examination to become licensed.
  ⟨.duty, "Late fee­ ( the applicant", (.fact "if renewal is more than one year past the date of expiration but less than two years) 100 If a license is more than two years past it expiration date"), .no, "re-take the examination to become licensed", [⟨"more than one year",.gt,1,1,"year"⟩, ⟨"less than two years",.lt,2,1,"year"⟩, ⟨"more than two years",.gt,2,1,"year"⟩], (.fact "re-take the examination to become licensed"), .review, 287781⟩,
  -- (40) Certification Preparation Course for Building Officials per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors.
  ⟨.statement, "", .yes, .no, "(40) Certification Preparation Course for Building Officials per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors.", [], (.fact "(40) Certification Preparation Course for Building Officials per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors."), .nonoperative, 287782⟩,
  -- (41) Building Code Training per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors.
  ⟨.statement, "", .yes, .no, "(41) Building Code Training per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors.", [], (.fact "(41) Building Code Training per course Fee to be calculated by the Department of Public Safety based on the costs associated with each individual training session including cost of materials, space rental, and contracted instructors."), .nonoperative, 287783⟩,
  -- (42) Certification of Building Officials no fee 521 Architectural Access Board
  ⟨.statement, "", .yes, .no, "(42) Certification of Building Officials no fee 521 Architectural Access Board", [], (.fact "(42) Certification of Building Officials no fee 521 Architectural Access Board"), .nonoperative, 287784⟩,
  -- (1) Architectural Barriers Waiver Application Filing 50 522 Board of Boiler Rules
  ⟨.statement, "", .yes, .no, "(1) Architectural Barriers Waiver Application Filing 50 522 Board of Boiler Rules", [], (.fact "(1) Architectural Barriers Waiver Application Filing 50 522 Board of Boiler Rules"), .nonoperative, 287785⟩,
  -- (1) Surveys for "A, H, HLW, L, M, N, NA, NPT, NV, PP, 350 per day or R, RP, S, U, UM, UV, U2, or V" stamps, per man portion thereof
  ⟨.statement, "", .yes, .no, "(1) Surveys for \"A, H, HLW, L, M, N, NA, NPT, NV, PP, 350 per day or R, RP, S, U, UM, UV, U2, or V\" stamps, per man portion thereof", [], (.fact "(1) Surveys for \"A, H, HLW, L, M, N, NA, NPT, NV, PP, 350 per day or R, RP, S, U, UM, UV, U2, or V\" stamps, per man portion thereof"), .nonoperative, 287786⟩,
  -- (2) Inspection of Nuclear Power Plants, Their Components 200 and Auxiliaries 523 State Athletic Commission
  ⟨.statement, "", .yes, .no, "(2) Inspection of Nuclear Power Plants, Their Components 200 and Auxiliaries 523 State Athletic Commission", [], (.fact "(2) Inspection of Nuclear Power Plants, Their Components 200 and Auxiliaries 523 State Athletic Commission"), .nonoperative, 287787⟩,
  -- (1) Promoter (Boston) 150 annual (2) Promoter (All Other Places) 100 annual
  ⟨.statement, "", .yes, .no, "(1) Promoter (Boston) 150 annual (2) Promoter (All Other Places) 100 annual", [], (.fact "(1) Promoter (Boston) 150 annual (2) Promoter (All Other Places) 100 annual"), .nonoperative, 287788⟩,
  -- (3) Referee 50 annual (4) Judge 50 annual
  ⟨.statement, "", .yes, .no, "(3) Referee 50 annual (4) Judge 50 annual", [], (.fact "(3) Referee 50 annual (4) Judge 50 annual"), .nonoperative, 287789⟩,
  -- (5) Timekeeper 50 annual (6) Manager 50 annual
  ⟨.statement, "", .yes, .no, "(5) Timekeeper 50 annual (6) Manager 50 annual", [], (.fact "(5) Timekeeper 50 annual (6) Manager 50 annual"), .nonoperative, 287790⟩,
  -- (7) Trainer 50 annual (8) Second 50 annual
  ⟨.statement, "", .yes, .no, "(7) Trainer 50 annual (8) Second 50 annual", [], (.fact "(7) Trainer 50 annual (8) Second 50 annual"), .nonoperative, 287791⟩,
  -- (9) Professional Unarmed Combatant
  ⟨.statement, "", .yes, .no, "(9) Professional Unarmed Combatant", [], (.fact "(9) Professional Unarmed Combatant"), .nonoperative, 287792⟩,
  -- (a) Per event license 25 (b) Annual maximum 75
  ⟨.statement, "", .yes, .no, "(a) Per event license 25 (b) Annual maximum 75", [], (.fact "(a) Per event license 25 (b) Annual maximum 75"), .nonoperative, 287793⟩,
  -- (10) Physician 50 annual (11) Matchmaker 50 annual
  ⟨.statement, "", .yes, .no, "(10) Physician 50 annual (11) Matchmaker 50 annual", [], (.fact "(10) Physician 50 annual (11) Matchmaker 50 annual"), .nonoperative, 287794⟩
]
def art16013p55 : Array Rule := #[
  -- (12) Professional/Pro-am Event License 75 per event
  ⟨.statement, "", .yes, .no, "(12) Professional/Pro-am Event License 75 per event", [], (.fact "(12) Professional/Pro-am Event License 75 per event"), .nonoperative, 287795⟩,
  -- (13) Amateur Boxing/MMA Event License 10 per event
  ⟨.statement, "", .yes, .no, "(13) Amateur Boxing/MMA Event License 10 per event", [], (.fact "(13) Amateur Boxing/MMA Event License 10 per event"), .nonoperative, 287796⟩,
  -- (14) Scorekeeper 50 annual (15) Federal Boxer/MMA ID 10 annual 524 Board of Elevator Regulations
  ⟨.statement, "", .yes, .no, "(14) Scorekeeper 50 annual (15) Federal Boxer/MMA ID 10 annual 524 Board of Elevator Regulations", [], (.fact "(14) Scorekeeper 50 annual (15) Federal Boxer/MMA ID 10 annual 524 Board of Elevator Regulations"), .nonoperative, 287797⟩,
  -- (1) Installation, Repair, or Replacement of Elevators 40 per installation, repair or replacement plus 10 per every 1000 of the contract value (minimum 40)
  ⟨.statement, "", .yes, .no, "(1) Installation, Repair, or Replacement of Elevators 40 per installation, repair or replacement plus 10 per every 1000 of the contract value (minimum 40)", [], (.fact "(1) Installation, Repair, or Replacement of Elevators 40 per installation, repair or replacement plus 10 per every 1000 of the contract value (minimum 40)"), .nonoperative, 287798⟩,
  -- (2) Annual Test of Elevators, escalators, and other devices subject to M.G.L. c. 143, § 64
  ⟨.statement, "", .yes, .no, "(2) Annual Test of Elevators, escalators, and other devices subject to M.G.L. c. 143, § 64", [], (.fact "(2) Annual Test of Elevators, escalators, and other devices subject to M.G.L. c. 143, § 64"), .nonoperative, 287799⟩,
  -- (a) Applications filed between 90 and 120 days prior to 200 per inspection expiration
  ⟨.statement, "", .yes, .no, "(a) Applications filed between 90 and 120 days prior to 200 per inspection expiration", [], (.fact "(a) Applications filed between 90 and 120 days prior to 200 per inspection expiration"), .nonoperative, 287800⟩,
  -- (b) Applications filed between 60 and 89 days prior to 600 per inspection expiration
  ⟨.statement, "", .yes, .no, "(b) Applications filed between 60 and 89 days prior to 600 per inspection expiration", [], (.fact "(b) Applications filed between 60 and 89 days prior to 600 per inspection expiration"), .nonoperative, 287801⟩,
  -- (c) Applications filed less than 59 days prior to expiration 800 per inspection
  ⟨.statement, "", .yes, .no, "(c) Applications filed less than 59 days prior to expiration 800 per inspection", [⟨"less than 59 days",.lt,59,1,"day"⟩], (.fact "(c) Applications filed less than 59 days prior to expiration 800 per inspection"), .nonoperative, 287802⟩,
  -- (d) Late penalty fee 200 in addition to Application Fee
  ⟨.statement, "", .yes, .no, "(d) Late penalty fee 200 in addition to Application Fee", [], (.fact "(d) Late penalty fee 200 in addition to Application Fee"), .nonoperative, 287803⟩,
  -- (e) Elevator Inspections occurring after hours 400 per inspection in addition to Application Fee
  ⟨.statement, "", .yes, .no, "(e) Elevator Inspections occurring after hours 400 per inspection in addition to Application Fee", [], (.fact "(e) Elevator Inspections occurring after hours 400 per inspection in addition to Application Fee"), .nonoperative, 287804⟩,
  -- (f) 90-day elevator re-inspection 200 per inspection
  ⟨.statement, "", .yes, .no, "(f) 90-day elevator re-inspection 200 per inspection", [], (.fact "(f) 90-day elevator re-inspection 200 per inspection"), .nonoperative, 287805⟩,
  -- (3) Elevator Operator's License (a) Initial 25
  ⟨.statement, "", .yes, .no, "(3) Elevator Operator's License (a) Initial 25", [], (.fact "(3) Elevator Operator's License (a) Initial 25"), .nonoperative, 287806⟩,
  -- (b) Renewal 20 biennial (4) Elevator Mechanic's License
  ⟨.statement, "", .yes, .no, "(b) Renewal 20 biennial (4) Elevator Mechanic's License", [], (.fact "(b) Renewal 20 biennial (4) Elevator Mechanic's License"), .nonoperative, 287807⟩,
  -- (a) Initial 75 (b) Renewal 75 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 75 (b) Renewal 75 biennial", [], (.fact "(a) Initial 75 (b) Renewal 75 biennial"), .nonoperative, 287808⟩,
  -- (c) Late Charge 50 526 Recreational Tramway Board
  ⟨.statement, "", .yes, .no, "(c) Late Charge 50 526 Recreational Tramway Board", [], (.fact "(c) Late Charge 50 526 Recreational Tramway Board"), .nonoperative, 287809⟩,
  -- (1) Chairlift Lift License 100 annual
  ⟨.statement, "", .yes, .no, "(1) Chairlift Lift License 100 annual", [], (.fact "(1) Chairlift Lift License 100 annual"), .nonoperative, 287810⟩,
  -- (2) Skimobile Lift License 100 annual
  ⟨.statement, "", .yes, .no, "(2) Skimobile Lift License 100 annual", [], (.fact "(2) Skimobile Lift License 100 annual"), .nonoperative, 287811⟩,
  -- (3) Multi-car Aerial Passenger Tramway License 150 annual
  ⟨.statement, "", .yes, .no, "(3) Multi-car Aerial Passenger Tramway License 150 annual", [], (.fact "(3) Multi-car Aerial Passenger Tramway License 150 annual"), .nonoperative, 287812⟩,
  -- (4) Two-car Aerial Passenger Tramway License 200 annual
  ⟨.statement, "", .yes, .no, "(4) Two-car Aerial Passenger Tramway License 200 annual", [], (.fact "(4) Two-car Aerial Passenger Tramway License 200 annual"), .nonoperative, 287813⟩,
  -- (5) Rope Tow License 50 annual (6) Surface Lift License 100 annual
  ⟨.statement, "", .yes, .no, "(5) Rope Tow License 50 annual (6) Surface Lift License 100 annual", [], (.fact "(5) Rope Tow License 50 annual (6) Surface Lift License 100 annual"), .nonoperative, 287814⟩,
  -- (7) Certified Inspector Report – All Lifts 100 annual 527 Board of Fire Prevention Regulations Fire Prevention Section
  ⟨.statement, "", .yes, .no, "(7) Certified Inspector Report – All Lifts 100 annual 527 Board of Fire Prevention Regulations Fire Prevention Section", [], (.fact "(7) Certified Inspector Report – All Lifts 100 annual 527 Board of Fire Prevention Regulations Fire Prevention Section"), .nonoperative, 287815⟩,
  -- (1) Self Service Gas Stations: Review of Plans 200 per unit set of plans
  ⟨.statement, "", .yes, .no, "(1) Self Service Gas Stations: Review of Plans 200 per unit set of plans", [], (.fact "(1) Self Service Gas Stations: Review of Plans 200 per unit set of plans"), .nonoperative, 287816⟩,
  -- (2) Fireworks Display (a) Certificate of Competency 40 annual
  ⟨.statement, "", .yes, .no, "(2) Fireworks Display (a) Certificate of Competency 40 annual", [], (.fact "(2) Fireworks Display (a) Certificate of Competency 40 annual"), .nonoperative, 287817⟩,
  -- (b) Renewal 20 annual (3) Blasting Operator
  ⟨.statement, "", .yes, .no, "(b) Renewal 20 annual (3) Blasting Operator", [], (.fact "(b) Renewal 20 annual (3) Blasting Operator"), .nonoperative, 287818⟩
]
def art16013p56 : Array Rule := #[
  -- (a) Certificate of Competency 40 annual
  ⟨.statement, "", .yes, .no, "(a) Certificate of Competency 40 annual", [], (.fact "(a) Certificate of Competency 40 annual"), .nonoperative, 287819⟩,
  -- (b) Renewal 20 annual (4) Transportation of Explosives or Fireworks
  ⟨.statement, "", .yes, .no, "(b) Renewal 20 annual (4) Transportation of Explosives or Fireworks", [], (.fact "(b) Renewal 20 annual (4) Transportation of Explosives or Fireworks"), .nonoperative, 287820⟩,
  -- (a) Permit to Transport 100 annual
  ⟨.statement, "", .yes, .no, "(a) Permit to Transport 100 annual", [], (.fact "(a) Permit to Transport 100 annual"), .nonoperative, 287821⟩,
  -- (b) Renewal 100 annual (5) Sale of Explosives
  ⟨.statement, "", .yes, .no, "(b) Renewal 100 annual (5) Sale of Explosives", [], (.fact "(b) Renewal 100 annual (5) Sale of Explosives"), .nonoperative, 287822⟩,
  -- (a) License to Sell 1000 annual (b) Renewal 250 annual
  ⟨.statement, "", .yes, .no, "(a) License to Sell 1000 annual (b) Renewal 250 annual", [], (.fact "(a) License to Sell 1000 annual (b) Renewal 250 annual"), .nonoperative, 287823⟩,
  -- (6) Black or Smokeless Powder (a) License to Sell 100 annual
  ⟨.statement, "", .yes, .no, "(6) Black or Smokeless Powder (a) License to Sell 100 annual", [], (.fact "(6) Black or Smokeless Powder (a) License to Sell 100 annual"), .nonoperative, 287824⟩,
  -- (b) Renewal 50 annual (7) Keeping, Handling and Transportation of Flammable Liquids, and Disposition of rude Petroleum and Its Products 100 annual
  ⟨.statement, "", .yes, .no, "(b) Renewal 50 annual (7) Keeping, Handling and Transportation of Flammable Liquids, and Disposition of rude Petroleum and Its Products 100 annual", [], (.fact "(b) Renewal 50 annual (7) Keeping, Handling and Transportation of Flammable Liquids, and Disposition of rude Petroleum and Its Products 100 annual"), .nonoperative, 287825⟩,
  -- (8) Accident and Investigation Reports of Ordinary Size
  ⟨.statement, "", .yes, .no, "(8) Accident and Investigation Reports of Ordinary Size", [], (.fact "(8) Accident and Investigation Reports of Ordinary Size"), .nonoperative, 287826⟩,
  -- (a) One page report or sheet 6 (b) Report of two or three pages or sheets 12
  ⟨.statement, "", .yes, .no, "(a) One page report or sheet 6 (b) Report of two or three pages or sheets 12", [], (.fact "(a) One page report or sheet 6 (b) Report of two or three pages or sheets 12"), .nonoperative, 287827⟩,
  -- (c) Per page of sheet in excess of three-page report 1.50
  ⟨.statement, "", .yes, .no, "(c) Per page of sheet in excess of three-page report 1.50", [], (.fact "(c) Per page of sheet in excess of three-page report 1.50"), .nonoperative, 287828⟩,
  -- (9) Application to File an Appeal to the Fire Prevention Regulations Appeals Board 150
  ⟨.statement, "", .yes, .no, "(9) Application to File an Appeal to the Fire Prevention Regulations Appeals Board 150", [], (.fact "(9) Application to File an Appeal to the Fire Prevention Regulations Appeals Board 150"), .nonoperative, 287829⟩,
  -- (10) Certificate of Competency for Cleaning/Inspecting 25 Commercial Cooking Exhaust Systems
  ⟨.statement, "", .yes, .no, "(10) Certificate of Competency for Cleaning/Inspecting 25 Commercial Cooking Exhaust Systems", [], (.fact "(10) Certificate of Competency for Cleaning/Inspecting 25 Commercial Cooking Exhaust Systems"), .nonoperative, 287830⟩,
  -- (a) Renewal 25 (11) Certificate of Registration for Cleaning/Inspecting 60 Commercial Cooking Exhaust Systems
  ⟨.statement, "", .yes, .no, "(a) Renewal 25 (11) Certificate of Registration for Cleaning/Inspecting 60 Commercial Cooking Exhaust Systems", [], (.fact "(a) Renewal 25 (11) Certificate of Registration for Cleaning/Inspecting 60 Commercial Cooking Exhaust Systems"), .nonoperative, 287831⟩,
  -- (a) Renewal 60 (12) Explosives User Certificate 300
  ⟨.statement, "", .yes, .no, "(a) Renewal 60 (12) Explosives User Certificate 300", [], (.fact "(a) Renewal 60 (12) Explosives User Certificate 300"), .nonoperative, 287832⟩,
  -- (a) Renewal 300 (13) Certificate of Registration for Mobile Refueling 250
  ⟨.statement, "", .yes, .no, "(a) Renewal 300 (13) Certificate of Registration for Mobile Refueling 250", [], (.fact "(a) Renewal 300 (13) Certificate of Registration for Mobile Refueling 250"), .nonoperative, 287833⟩,
  -- (a) Fee per mobile fueling vehicle 100
  ⟨.statement, "", .yes, .no, "(a) Fee per mobile fueling vehicle 100", [], (.fact "(a) Fee per mobile fueling vehicle 100"), .nonoperative, 287834⟩,
  -- (b) Renewal 250 528 Pipefitters and Refrigeration Technicians
  ⟨.statement, "", .yes, .no, "(b) Renewal 250 528 Pipefitters and Refrigeration Technicians", [], (.fact "(b) Renewal 250 528 Pipefitters and Refrigeration Technicians"), .nonoperative, 287835⟩,
  -- (1) Master Pipefitter (a) License $100
  ⟨.statement, "", .yes, .no, "(1) Master Pipefitter (a) License $100", [], (.fact "(1) Master Pipefitter (a) License $100"), .nonoperative, 287836⟩,
  -- (b) Renewal 75 biennial (2) Journeyman Pipefitter
  ⟨.statement, "", .yes, .no, "(b) Renewal 75 biennial (2) Journeyman Pipefitter", [], (.fact "(b) Renewal 75 biennial (2) Journeyman Pipefitter"), .nonoperative, 287837⟩,
  -- (a) License 75 (b) Renewal 50 biennial
  ⟨.statement, "", .yes, .no, "(a) License 75 (b) Renewal 50 biennial", [], (.fact "(a) License 75 (b) Renewal 50 biennial"), .nonoperative, 287838⟩,
  -- (3) Apprentice Pipefitter (a) License 40
  ⟨.statement, "", .yes, .no, "(3) Apprentice Pipefitter (a) License 40", [], (.fact "(3) Apprentice Pipefitter (a) License 40"), .nonoperative, 287839⟩,
  -- (b) Renewal 20 biennial (4) Refrigeration Contractor License
  ⟨.statement, "", .yes, .no, "(b) Renewal 20 biennial (4) Refrigeration Contractor License", [], (.fact "(b) Renewal 20 biennial (4) Refrigeration Contractor License"), .nonoperative, 287840⟩,
  -- (a) Initial 150 (b) Renewal 75 biennial
  ⟨.statement, "", .yes, .no, "(a) Initial 150 (b) Renewal 75 biennial", [], (.fact "(a) Initial 150 (b) Renewal 75 biennial"), .nonoperative, 287841⟩,
  -- (5) Refrigeration Technician License 75 biennial
  ⟨.statement, "", .yes, .no, "(5) Refrigeration Technician License 75 biennial", [], (.fact "(5) Refrigeration Technician License 75 biennial"), .nonoperative, 287842⟩
]
def art16013p57 : Array Rule := #[
  -- (6) Refrigeration Trainee (a) Initial 40 biennial
  ⟨.statement, "", .yes, .no, "(6) Refrigeration Trainee (a) Initial 40 biennial", [], (.fact "(6) Refrigeration Trainee (a) Initial 40 biennial"), .nonoperative, 287843⟩,
  -- (b) Renewal 20 (7) All Other Renewals 50 biennial 540 Registry of Motor Vehicles Registrations:
  ⟨.statement, "", .yes, .no, "(b) Renewal 20 (7) All Other Renewals 50 biennial 540 Registry of Motor Vehicles Registrations:", [], (.fact "(b) Renewal 20 (7) All Other Renewals 50 biennial 540 Registry of Motor Vehicles Registrations:"), .nonoperative, 287844⟩,
  -- (1) Passenger vehicle $60 biennial
  ⟨.statement, "", .yes, .no, "(1) Passenger vehicle $60 biennial", [], (.fact "(1) Passenger vehicle $60 biennial"), .nonoperative, 287845⟩,
  -- (2) Ambulance vehicle, other than emergency vehicles as defined in M.G.L. c. 90, § 71 25 annual
  ⟨.definition, "Ambulance vehicle", .yes, (.fact "other than emergency vehicles"), "M.G.L. c. 90, § 71 25 annual", [], (.fact "M.G.L. c. 90, § 71 25 annual"), .review, 287846⟩,
  -- (3) Antique Motor Vehicle, including Year of Manufacture Plates passenger registration fee 30 annual plus
  ⟨.statement, "", .yes, .no, "(3) Antique Motor Vehicle, including Year of Manufacture Plates passenger registration fee 30 annual plus", [], (.fact "(3) Antique Motor Vehicle, including Year of Manufacture Plates passenger registration fee 30 annual plus"), .nonoperative, 287847⟩,
  -- (4) Auto Home 50 annual (5) Commercial Vehicles
  ⟨.statement, "", .yes, .no, "(4) Auto Home 50 annual (5) Commercial Vehicles", [], (.fact "(4) Auto Home 50 annual (5) Commercial Vehicles"), .nonoperative, 287848⟩,
  -- (a) 1 - 5000 lbs. 40 p e r 1 0 0 0 l b s . biennial
  ⟨.statement, "", .yes, .no, "(a) 1 - 5000 lbs. 40 p e r 1 0 0 0 l b s . biennial", [], (.fact "(a) 1 - 5000 lbs. 40 p e r 1 0 0 0 l b s . biennial"), .nonoperative, 287849⟩,
  -- (b) 5001 lbs. and more 20 p e r 1 0 0 0 l b s . annual
  ⟨.statement, "", .yes, .no, "(b) 5001 lbs. and more 20 p e r 1 0 0 0 l b s . annual", [], (.fact "(b) 5001 lbs. and more 20 p e r 1 0 0 0 l b s . annual"), .nonoperative, 287850⟩,
  -- (6) Livery vehicles, seven seats or fewer 90 biennial
  ⟨.statement, "", .yes, .no, "(6) Livery vehicles, seven seats or fewer 90 biennial", [], (.fact "(6) Livery vehicles, seven seats or fewer 90 biennial"), .nonoperative, 287851⟩,
  -- (7) Livery vehicles, over seven seats 12 per seat biennial
  ⟨.statement, "", .yes, .no, "(7) Livery vehicles, over seven seats 12 per seat biennial", [], (.fact "(7) Livery vehicles, over seven seats 12 per seat biennial"), .nonoperative, 287852⟩,
  -- (8) Motor Bus except those under D.P.U., seven seats or fewer, per seat 6 per seat biennial
  ⟨.statement, "", .yes, .no, "(8) Motor Bus except those under D.P.U., seven seats or fewer, per seat 6 per seat biennial", [], (.fact "(8) Motor Bus except those under D.P.U., seven seats or fewer, per seat 6 per seat biennial"), .nonoperative, 287853⟩,
  -- (9) Motor Bus except those under D.P.U., seven seats, over seven seats, per seat 8 per seat biennial
  ⟨.statement, "", .yes, .no, "(9) Motor Bus except those under D.P.U., seven seats, over seven seats, per seat 8 per seat biennial", [], (.fact "(9) Motor Bus except those under D.P.U., seven seats, over seven seats, per seat 8 per seat biennial"), .nonoperative, 287854⟩,
  -- (10) Motor Bus Used for Hire D.P.U.
  ⟨.statement, "", .yes, .no, "(10) Motor Bus Used for Hire D.P.U.", [], (.fact "(10) Motor Bus Used for Hire D.P.U."), .nonoperative, 287855⟩,
  -- M.G.L. c. 159A 1 per seat (11) Moped 20 annual
  ⟨.statement, "", .yes, .no, "M.G.L. c. 159A 1 per seat (11) Moped 20 annual", [], (.fact "M.G.L. c. 159A 1 per seat (11) Moped 20 annual"), .nonoperative, 287856⟩,
  -- (12) Motorcycle 20 annual (13) School Bus 20 biennial
  ⟨.statement, "", .yes, .no, "(12) Motorcycle 20 annual (13) School Bus 20 biennial", [], (.fact "(12) Motorcycle 20 annual (13) School Bus 20 biennial"), .nonoperative, 287857⟩,
  -- (14) School Pupil Transport (7D) Vehicles 40 biennial
  ⟨.statement, "", .yes, .no, "(14) School Pupil Transport (7D) Vehicles 40 biennial", [], (.fact "(14) School Pupil Transport (7D) Vehicles 40 biennial"), .nonoperative, 287858⟩,
  -- (15) School Pupil Transport (7D) Vehicle, used as Livery vehicle, seven seats or less 6 per seat ($80 min­ imum) biennial
  ⟨.statement, "", .yes, .no, "(15) School Pupil Transport (7D) Vehicle, used as Livery vehicle, seven seats or less 6 per seat ($80 min­ imum) biennial", [], (.fact "(15) School Pupil Transport (7D) Vehicle, used as Livery vehicle, seven seats or less 6 per seat ($80 min­ imum) biennial"), .nonoperative, 287859⟩,
  -- (16) School Pupil Transport (7D) Vehicle, used as Livery vehicle, more than seven seats 8 per seat biennial
  ⟨.statement, "", .yes, .no, "(16) School Pupil Transport (7D) Vehicle, used as Livery vehicle, more than seven seats 8 per seat biennial", [], (.fact "(16) School Pupil Transport (7D) Vehicle, used as Livery vehicle, more than seven seats 8 per seat biennial"), .nonoperative, 287860⟩,
  -- (17) Semitrailer 300 five year (18) Taxi 60 annual
  ⟨.statement, "", .yes, .no, "(17) Semitrailer 300 five year (18) Taxi 60 annual", [], (.fact "(17) Semitrailer 300 five year (18) Taxi 60 annual"), .nonoperative, 287861⟩,
  -- (19) Trailer 20 per 1000 lbs. (20 minimum fee)
  ⟨.statement, "", .yes, .no, "(19) Trailer 20 per 1000 lbs. (20 minimum fee)", [], (.fact "(19) Trailer 20 per 1000 lbs. (20 minimum fee)"), .nonoperative, 287862⟩,
  -- (20) Reserved (Particular) Plate and Special Plate Fee 20 annual 40 biennial 50 Olympic Spirit and Cape & Islands Special Plate Fee biennial
  ⟨.statement, "", .yes, .no, "(20) Reserved (Particular) Plate and Special Plate Fee 20 annual 40 biennial 50 Olympic Spirit and Cape & Islands Special Plate Fee biennial", [], (.fact "(20) Reserved (Particular) Plate and Special Plate Fee 20 annual 40 biennial 50 Olympic Spirit and Cape & Islands Special Plate Fee biennial"), .nonoperative, 287863⟩,
  -- (21) Vanity Plate Fee $50 annual (22) General Registrations, M.G.L. c. 90, § 5 Vehicles (Dealer, Repair;
  ⟨.statement, "", .yes, .no, "(21) Vanity Plate Fee $50 annual (22) General Registrations, M.G.L. c. 90, § 5 Vehicles (Dealer, Repair;", [], (.fact "(21) Vanity Plate Fee $50 annual (22) General Registrations, M.G.L. c. 90, § 5 Vehicles (Dealer, Repair;"), .nonoperative, 287864⟩,
  -- Owner-contractor, Farmer, Transporter, Motorcycle Dealer)
  ⟨.statement, "", .yes, .no, "Owner-contractor, Farmer, Transporter, Motorcycle Dealer)", [], (.fact "Owner-contractor, Farmer, Transporter, Motorcycle Dealer)"), .nonoperative, 287865⟩,
  -- (a) Master Registration 100 annual
  ⟨.statement, "", .yes, .no, "(a) Master Registration 100 annual", [], (.fact "(a) Master Registration 100 annual"), .nonoperative, 287866⟩
]
def art16013p58 : Array Rule := #[
  -- (b) Normal Plate 20 per plate (c) Vanity Plate 50 per plate
  ⟨.statement, "", .yes, .no, "(b) Normal Plate 20 per plate (c) Vanity Plate 50 per plate", [], (.fact "(b) Normal Plate 20 per plate (c) Vanity Plate 50 per plate"), .nonoperative, 287867⟩,
  -- (23) Swap Plate(s) Fee 20 (24) Replacement Plate Fee 10 per plate
  ⟨.statement, "", .yes, .no, "(23) Swap Plate(s) Fee 20 (24) Replacement Plate Fee 10 per plate", [], (.fact "(23) Swap Plate(s) Fee 20 (24) Replacement Plate Fee 10 per plate"), .nonoperative, 287868⟩,
  -- (25) Transfer Fee 25 (26) Duplicate Registration 25
  ⟨.statement, "", .yes, .no, "(25) Transfer Fee 25 (26) Duplicate Registration 25", [], (.fact "(25) Transfer Fee 25 (26) Duplicate Registration 25"), .nonoperative, 287869⟩,
  -- (27) Amend Registration 25 (28) Registration Reinstatement - Effective 2/1/2010 100
  ⟨.statement, "", .yes, .no, "(27) Amend Registration 25 (28) Registration Reinstatement - Effective 2/1/2010 100", [], (.fact "(27) Amend Registration 25 (28) Registration Reinstatement - Effective 2/1/2010 100"), .nonoperative, 287870⟩,
  -- (29) Insurance Cancellation Reinstatement Fee 50
  ⟨.statement, "", .yes, .no, "(29) Insurance Cancellation Reinstatement Fee 50", [], (.fact "(29) Insurance Cancellation Reinstatement Fee 50"), .nonoperative, 287871⟩,
  -- (30) Registration Plate Props Fee – Non-government 50 per plate
  ⟨.statement, "", .yes, .no, "(30) Registration Plate Props Fee – Non-government 50 per plate", [], (.fact "(30) Registration Plate Props Fee – Non-government 50 per plate"), .nonoperative, 287872⟩,
  -- (31) Non-resident Short Term Registration 20 one-time Titles:
  ⟨.statement, "", .yes, .no, "(31) Non-resident Short Term Registration 20 one-time Titles:", [], (.fact "(31) Non-resident Short Term Registration 20 one-time Titles:"), .nonoperative, 287873⟩,
  -- (1) Certificate of Title (including Owner/Prior Owner Retained Title, Reconstructed Title, Recovered Theft Title) $75 Government Vehicles no fee
  ⟨.statement, "", .yes, .no, "(1) Certificate of Title (including Owner/Prior Owner Retained Title, Reconstructed Title, Recovered Theft Title) $75 Government Vehicles no fee", [], (.fact "(1) Certificate of Title (including Owner/Prior Owner Retained Title, Reconstructed Title, Recovered Theft Title) $75 Government Vehicles no fee"), .nonoperative, 287874⟩,
  -- (2) Certificate of Salvage Title 50
  ⟨.statement, "", .yes, .no, "(2) Certificate of Salvage Title 50", [], (.fact "(2) Certificate of Salvage Title 50"), .nonoperative, 287875⟩,
  -- (3) Duplicate Title 25 (4) Amendment of Title 25
  ⟨.statement, "", .yes, .no, "(3) Duplicate Title 25 (4) Amendment of Title 25", [], (.fact "(3) Duplicate Title 25 (4) Amendment of Title 25"), .nonoperative, 287876⟩,
  -- (5) Affixing New VIN 50 (6) Add/Delete Lienholder (manual) 25
  ⟨.statement, "", .yes, .no, "(5) Affixing New VIN 50 (6) Add/Delete Lienholder (manual) 25", [], (.fact "(5) Affixing New VIN 50 (6) Add/Delete Lienholder (manual) 25"), .nonoperative, 287877⟩,
  -- (7) Certificate of Search 10 (8) Photocopy of Title 10
  ⟨.statement, "", .yes, .no, "(7) Certificate of Search 10 (8) Photocopy of Title 10", [], (.fact "(7) Certificate of Search 10 (8) Photocopy of Title 10"), .nonoperative, 287878⟩,
  -- (9) Vehicle Title History (paper record) 4 per word Licenses:
  ⟨.statement, "", .yes, .no, "(9) Vehicle Title History (paper record) 4 per word Licenses:", [], (.fact "(9) Vehicle Title History (paper record) 4 per word Licenses:"), .nonoperative, 287879⟩,
  -- (1) Drivers License: (a) Class A $75 per five years
  ⟨.statement, "", .yes, .no, "(1) Drivers License: (a) Class A $75 per five years", [], (.fact "(1) Drivers License: (a) Class A $75 per five years"), .nonoperative, 287880⟩,
  -- (b) Class B 75 per five years (c) Class C 75 per five years
  ⟨.statement, "", .yes, .no, "(b) Class B 75 per five years (c) Class C 75 per five years", [], (.fact "(b) Class B 75 per five years (c) Class C 75 per five years"), .nonoperative, 287881⟩,
  -- (d) Class D 50 per five years (e) Motorcycle (Class M) 50 per five years
  ⟨.statement, "", .yes, .no, "(d) Class D 50 per five years (e) Motorcycle (Class M) 50 per five years", [], (.fact "(d) Class D 50 per five years (e) Motorcycle (Class M) 50 per five years"), .nonoperative, 287882⟩,
  -- (2) Motorcycle Endorsement 3 per year
  ⟨.statement, "", .yes, .no, "(2) Motorcycle Endorsement 3 per year", [], (.fact "(2) Motorcycle Endorsement 3 per year"), .nonoperative, 287883⟩,
  -- (3) Duplicate License 25 per five years
  ⟨.statement, "", .yes, .no, "(3) Duplicate License 25 per five years", [], (.fact "(3) Duplicate License 25 per five years"), .nonoperative, 287884⟩,
  -- (4) Amend or Removal of Restriction to License 25
  ⟨.statement, "", .yes, .no, "(4) Amend or Removal of Restriction to License 25", [], (.fact "(4) Amend or Removal of Restriction to License 25"), .nonoperative, 287885⟩,
  -- (5) Learner's Permit Application 30
  ⟨.statement, "", .yes, .no, "(5) Learner's Permit Application 30", [], (.fact "(5) Learner's Permit Application 30"), .nonoperative, 287886⟩,
  -- (6) Duplicate Learner’s Permit 15 (7) License Application (includes road test) 35
  ⟨.inclusion, "Duplicate Learner’s Permit 15 (7) License Application (", .yes, .no, "road test) 35", [], (.fact "road test) 35"), .review, 287887⟩,
  -- (8) Saturday Road Test Supplemental Fee 20
  ⟨.statement, "", .yes, .no, "(8) Saturday Road Test Supplemental Fee 20", [], (.fact "(8) Saturday Road Test Supplemental Fee 20"), .nonoperative, 287888⟩,
  -- (9) Instant Issue License 50 (10) Driver Education Final Examination 30 Massachusetts ID:
  ⟨.statement, "", .yes, .no, "(9) Instant Issue License 50 (10) Driver Education Final Examination 30 Massachusetts ID:", [], (.fact "(9) Instant Issue License 50 (10) Driver Education Final Examination 30 Massachusetts ID:"), .nonoperative, 287889⟩,
  -- (1) Massachusetts ID and Massachusetts Liquor ID $25 per five years
  ⟨.statement, "", .yes, .no, "(1) Massachusetts ID and Massachusetts Liquor ID $25 per five years", [], (.fact "(1) Massachusetts ID and Massachusetts Liquor ID $25 per five years"), .nonoperative, 287890⟩
]
def art16013p59 : Array Rule := #[
  -- (2) Massachusetts ID Amendments and Massachusetts Liquor ID Amendments 25
  ⟨.statement, "", .yes, .no, "(2) Massachusetts ID Amendments and Massachusetts Liquor ID Amendments 25", [], (.fact "(2) Massachusetts ID Amendments and Massachusetts Liquor ID Amendments 25"), .nonoperative, 287891⟩,
  -- (3) Duplicate Massachusetts ID and Massachusetts Liquor ID 25
  ⟨.statement, "", .yes, .no, "(3) Duplicate Massachusetts ID and Massachusetts Liquor ID 25", [], (.fact "(3) Duplicate Massachusetts ID and Massachusetts Liquor ID 25"), .nonoperative, 287892⟩,
  -- (4) Instant Issue Massachusetts ID or Liquor ID 50 The Registry of Motor Vehicles mayprorate fees for Licenses, Massachusetts ID and Learner’s Permit Applications issued.
  ⟨.statement, "", .yes, .no, "(4) Instant Issue Massachusetts ID or Liquor ID 50 The Registry of Motor Vehicles mayprorate fees for Licenses, Massachusetts ID and Learner’s Permit Applications issued.", [], (.fact "(4) Instant Issue Massachusetts ID or Liquor ID 50 The Registry of Motor Vehicles mayprorate fees for Licenses, Massachusetts ID and Learner’s Permit Applications issued."), .nonoperative, 287893⟩,
  -- Prorated fees for such issuances shall be not less than the amount that is the quotient of the fee set forth above and the duration of the issuance.
  ⟨.duty, "Prorated fees for such issuances", .yes, .no, "be not less than the amount that is the quotient of the fee set forth above and the duration of the issuance", [], (.fact "be not less than the amount that is the quotient of the fee set forth above and the duration of the issuance"), .review, 287894⟩,
  -- Licenses, Massachusetts IDs and Learner’s Permits shall include Real ID compliant credentials.
  ⟨.inclusion, "Licenses, Massachusetts IDs and Learner’s Permits", .yes, .no, "Real ID compliant credentials", [], (.fact "Real ID compliant credentials"), .draft, 287895⟩,
  -- School Bus License: (1) Application $15
  ⟨.statement, "", .yes, .no, "School Bus License: (1) Application $15", [], (.fact "School Bus License: (1) Application $15"), .nonoperative, 287896⟩,
  -- (2) License Fee (a) Original 15 (b) Renewal 15 annual
  ⟨.statement, "", .yes, .no, "(2) License Fee (a) Original 15 (b) Renewal 15 annual", [], (.fact "(2) License Fee (a) Original 15 (b) Renewal 15 annual"), .nonoperative, 287897⟩,
  -- (c) Duplicate 15 School Pupil Transport Licenses:
  ⟨.statement, "", .yes, .no, "(c) Duplicate 15 School Pupil Transport Licenses:", [], (.fact "(c) Duplicate 15 School Pupil Transport Licenses:"), .nonoperative, 287898⟩,
  -- (1) Application 15 (2) License (original) 15
  ⟨.statement, "", .yes, .no, "(1) Application 15 (2) License (original) 15", [], (.fact "(1) Application 15 (2) License (original) 15"), .nonoperative, 287899⟩,
  -- (3) License (renewal) 15 annual (4) Duplicate License 15
  ⟨.statement, "", .yes, .no, "(3) License (renewal) 15 annual (4) Duplicate License 15", [], (.fact "(3) License (renewal) 15 annual (4) Duplicate License 15"), .nonoperative, 287900⟩,
  -- (5) Renewal of Pupil Transport From School Bus License 15 Driver Education:
  ⟨.statement, "", .yes, .no, "(5) Renewal of Pupil Transport From School Bus License 15 Driver Education:", [], (.fact "(5) Renewal of Pupil Transport From School Bus License 15 Driver Education:"), .nonoperative, 287901⟩,
  -- (1) Driver's Ed Certificate 15 (2) Duplicate Driver's Ed Certificate 10
  ⟨.statement, "", .yes, .no, "(1) Driver's Ed Certificate 15 (2) Duplicate Driver's Ed Certificate 10", [], (.fact "(1) Driver's Ed Certificate 15 (2) Duplicate Driver's Ed Certificate 10"), .nonoperative, 287902⟩,
  -- (3) Professional Driving School Certification
  ⟨.statement, "", .yes, .no, "(3) Professional Driving School Certification", [], (.fact "(3) Professional Driving School Certification"), .nonoperative, 287903⟩,
  -- (a) Main Office Application 50 (b) Main Office License 100
  ⟨.statement, "", .yes, .no, "(a) Main Office Application 50 (b) Main Office License 100", [], (.fact "(a) Main Office Application 50 (b) Main Office License 100"), .nonoperative, 287904⟩,
  -- (c) Main Office Renewal 100 annual
  ⟨.statement, "", .yes, .no, "(c) Main Office Renewal 100 annual", [], (.fact "(c) Main Office Renewal 100 annual"), .nonoperative, 287905⟩,
  -- (d) Branch Office Application 50 (e) Branch Office License 50
  ⟨.statement, "", .yes, .no, "(d) Branch Office Application 50 (e) Branch Office License 50", [], (.fact "(d) Branch Office Application 50 (e) Branch Office License 50"), .nonoperative, 287906⟩,
  -- (f) Branch Office Renewal 50 (g) School Location Transfer 100
  ⟨.statement, "", .yes, .no, "(f) Branch Office Renewal 50 (g) School Location Transfer 100", [], (.fact "(f) Branch Office Renewal 50 (g) School Location Transfer 100"), .nonoperative, 287907⟩,
  -- (4) Driving Instructor's Certificate 25 annual
  ⟨.statement, "", .yes, .no, "(4) Driving Instructor's Certificate 25 annual", [], (.fact "(4) Driving Instructor's Certificate 25 annual"), .nonoperative, 287908⟩,
  -- (5) School Bus Instructor’s Certificate 25 annual Motor Vehicle Inspections:
  ⟨.statement, "", .yes, .no, "(5) School Bus Instructor’s Certificate 25 annual Motor Vehicle Inspections:", [], (.fact "(5) School Bus Instructor’s Certificate 25 annual Motor Vehicle Inspections:"), .nonoperative, 287909⟩,
  -- (1) (a) Initial passenger motor vehicle inspection (safety or $35 per inspection combined safety and emissions).
  ⟨.statement, "", .yes, .no, "(1) (a) Initial passenger motor vehicle inspection (safety or $35 per inspection combined safety and emissions).", [], (.fact "(1) (a) Initial passenger motor vehicle inspection (safety or $35 per inspection combined safety and emissions)."), .nonoperative, 287910⟩,
  -- Effective July 1, 2014, any inspection station authorized and licensed by the Registry to perform safety or combined safety and emissions inspections on passenger motor vehicles shall collect $35.00 from the motorist for their vehicle inspection.
  ⟨.duty, "Effective July 1, 2014, any inspection station authorized and licensed by the Registry to perform safety or combined safety and emissions inspections on passenger motor vehicles", .yes, .no, "collect $35.00 from the motorist for their vehicle inspection", [], (.fact "collect $35.00 from the motorist for their vehicle inspection"), .review, 287911⟩,
  -- The inspection station shall retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement;
  ⟨.duty, "The inspection station", .yes, .no, "retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement", [], (.fact "retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement"), .review, 287912⟩,
  -- Prior to July 1, 2014, the motorist fee for either a commercial motor vehicle inspection or a passenger motor vehicle inspection shall remain $29.00.
  ⟨.duty, "Prior to July 1, 2014, the motorist fee for either a commercial motor vehicle inspection or a passenger motor vehicle inspection", .yes, .no, "remain $29.00", [], (.fact "remain $29.00"), .draft, 287913⟩,
  -- (b) Initial commercial motor vehicle inspection (safety or 35 plus market combined safety and emissions).
  ⟨.statement, "", .yes, .no, "(b) Initial commercial motor vehicle inspection (safety or 35 plus market combined safety and emissions).", [], (.fact "(b) Initial commercial motor vehicle inspection (safety or 35 plus market combined safety and emissions)."), .nonoperative, 287914⟩
]
def art16013p60 : Array Rule := #[
  -- Effective July 1, 2014, any hourly shop inspection station authorized and licensed by the Registry to rate for time perform safety or combined safety and emissions inspections on spent commercial motor vehicles shall collect from the motorist for their commercial motor vehicle inspection $35.00 plus the market shop rate charged by the station.
  ⟨.duty, "Effective July 1, 2014, any hourly shop inspection station authorized and licensed by the Registry to rate for time perform safety or combined safety and emissions inspections on spent commercial motor vehicles", .yes, .no, "collect from the motorist for their commercial motor vehicle inspection $35.00 plus the market shop rate charged by the station", [], (.fact "collect from the motorist for their commercial motor vehicle inspection $35.00 plus the market shop rate charged by the station"), .review, 287915⟩,
  -- The inspection station shall retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement.
  ⟨.duty, "The inspection station", .yes, .no, "retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement", [], (.fact "retain a portion of that fee as provided in the Program Participation Agreement for inspections performed using the Workstation pursuant to the Agreement"), .review, 287916⟩,
  -- (2) Reinspection 35 per inspection A reinspection for a passenger motor vehicle shall cost $35.00 unless the motorist returns within 60 days of the initial inspection to the same inspection station where the initial inspection was performed in which case the station shall not collect any fee from the motorist for the first such reinspection.
  ⟨.duty, "Reinspection 35 per inspection A reinspection for a passenger motor vehicle", .yes, (.fact "unless the motorist returns within 60 days of the initial inspection to the same inspection station where the initial inspection was performed in which case the station shall not collect any fee from the motorist for the first such reinspection"), "cost $35.00", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "cost $35.00"), .review, 287917⟩,
  -- A reinspection for a commercial motor vehicle shall cost $35.00 plus the market hourly shop rate charged by the station for the time spent performing the reinspection unless the motorist returns within 60 days of the initial inspection to the same inspection station where the initial inspection was performed in which case the station shall not collect any fee from the motorist for the first such reinspection.
  ⟨.duty, "A reinspection for a commercial motor vehicle", .yes, (.fact "unless the motorist returns within 60 days of the initial inspection to the same inspection station where the initial inspection was performed in which case the station shall not collect any fee from the motorist for the first such reinspection"), "cost $35.00 plus the market hourly shop rate charged by the station for the time spent performing the reinspection", [⟨"within 60 days",.le,60,1,"day"⟩], (.fact "cost $35.00 plus the market hourly shop rate charged by the station for the time spent performing the reinspection"), .review, 287918⟩,
  -- (3) Challenge inspection $35 per inspection If the vehicle passes a challenge inspection, the motorist pays no fee.
  ⟨.statement, "", .yes, .no, "(3) Challenge inspection $35 per inspection If the vehicle passes a challenge inspection, the motorist pays no fee.", [], (.fact "(3) Challenge inspection $35 per inspection If the vehicle passes a challenge inspection, the motorist pays no fee."), .nonoperative, 287919⟩,
  -- The motorist pays the full fee if the vehicle fails a challenge inspection.
  ⟨.statement, "", .yes, .no, "The motorist pays the full fee if the vehicle fails a challenge inspection.", [], (.fact "The motorist pays the full fee if the vehicle fails a challenge inspection."), .nonoperative, 287920⟩,
  -- (4) Windshield replacement certificate 0.10 each
  ⟨.statement, "", .yes, .no, "(4) Windshield replacement certificate 0.10 each", [], (.fact "(4) Windshield replacement certificate 0.10 each"), .nonoperative, 287921⟩,
  -- (5) Inspector License 25 annually (6) Inspection Station:
  ⟨.statement, "", .yes, .no, "(5) Inspector License 25 annually (6) Inspection Station:", [], (.fact "(5) Inspector License 25 annually (6) Inspection Station:"), .nonoperative, 287922⟩,
  -- (a) Initial Application per location 50
  ⟨.statement, "", .yes, .no, "(a) Initial Application per location 50", [], (.fact "(a) Initial Application per location 50"), .nonoperative, 287923⟩,
  -- (b) Initial License per location 100
  ⟨.statement, "", .yes, .no, "(b) Initial License per location 100", [], (.fact "(b) Initial License per location 100"), .nonoperative, 287924⟩,
  -- (c) License Renewal 100 annually (d) Duplicate License 25
  ⟨.statement, "", .yes, .no, "(c) License Renewal 100 annually (d) Duplicate License 25", [], (.fact "(c) License Renewal 100 annually (d) Duplicate License 25"), .nonoperative, 287925⟩,
  -- (7) Motorcycle Inspections 15 (8) M.G.L. c. 90, § 7D Vehicles 35 per inspection
  ⟨.statement, "", .yes, .no, "(7) Motorcycle Inspections 15 (8) M.G.L. c. 90, § 7D Vehicles 35 per inspection", [], (.fact "(7) Motorcycle Inspections 15 (8) M.G.L. c. 90, § 7D Vehicles 35 per inspection"), .nonoperative, 287926⟩,
  -- (9) School Bus Reinspection Fee 50
  ⟨.statement, "", .yes, .no, "(9) School Bus Reinspection Fee 50", [], (.fact "(9) School Bus Reinspection Fee 50"), .nonoperative, 287927⟩,
  -- (10) TNC Vehicle Inspection 15 Records and Information:
  ⟨.statement, "", .yes, .no, "(10) TNC Vehicle Inspection 15 Records and Information:", [], (.fact "(10) TNC Vehicle Inspection 15 Records and Information:"), .nonoperative, 287928⟩,
  -- (1) License, Registration or Title Information
  ⟨.statement, "", .yes, .no, "(1) License, Registration or Title Information", [], (.fact "(1) License, Registration or Title Information"), .nonoperative, 287929⟩,
  -- (a) Computer Search $5 (b) Secondary Search 10
  ⟨.statement, "", .yes, .no, "(a) Computer Search $5 (b) Secondary Search 10", [], (.fact "(a) Computer Search $5 (b) Secondary Search 10"), .nonoperative, 287930⟩,
  -- (c) Certified Copy 20 (d) Electronic license or registration status search 4
  ⟨.statement, "", .yes, .no, "(c) Certified Copy 20 (d) Electronic license or registration status search 4", [], (.fact "(c) Certified Copy 20 (d) Electronic license or registration status search 4"), .nonoperative, 287931⟩,
  -- (e) Electronic driver, vehicle or registration history 8
  ⟨.statement, "", .yes, .no, "(e) Electronic driver, vehicle or registration history 8", [], (.fact "(e) Electronic driver, vehicle or registration history 8"), .nonoperative, 287932⟩,
  -- (f) Registration and license listing, complete or partial files (computer tape) 7,500
  ⟨.statement, "", .yes, .no, "(f) Registration and license listing, complete or partial files (computer tape) 7,500", [], (.fact "(f) Registration and license listing, complete or partial files (computer tape) 7,500"), .nonoperative, 287933⟩,
  -- (g) Registration and license listing, complete or partial files - government entity request - (computer tape) 200
  ⟨.statement, "", .yes, .no, "(g) Registration and license listing, complete or partial files - government entity request - (computer tape) 200", [], (.fact "(g) Registration and license listing, complete or partial files - government entity request - (computer tape) 200"), .nonoperative, 287934⟩,
  -- (h) Registration and license listing, per each additional 1000 records (computer tape) 40 per each additional 1000 records
  ⟨.statement, "", .yes, .no, "(h) Registration and license listing, per each additional 1000 records (computer tape) 40 per each additional 1000 records", [], (.fact "(h) Registration and license listing, per each additional 1000 records (computer tape) 40 per each additional 1000 records"), .nonoperative, 287935⟩,
  -- (i) Prepaid information inquiry forms (paper records) 125 per package of 25
  ⟨.statement, "", .yes, .no, "(i) Prepaid information inquiry forms (paper records) 125 per package of 25", [], (.fact "(i) Prepaid information inquiry forms (paper records) 125 per package of 25"), .nonoperative, 287936⟩,
  -- (2) Certified or Attested copy of any record 20
  ⟨.statement, "", .yes, .no, "(2) Certified or Attested copy of any record 20", [], (.fact "(2) Certified or Attested copy of any record 20"), .nonoperative, 287937⟩,
  -- (3) Driver Record History (paper record) 20 per record
  ⟨.statement, "", .yes, .no, "(3) Driver Record History (paper record) 20 per record", [], (.fact "(3) Driver Record History (paper record) 20 per record"), .nonoperative, 287938⟩
]
def art16013p61 : Array Rule := #[
  -- (4) Accident Report Record 20 Miscellaneous Fees
  ⟨.statement, "", .yes, .no, "(4) Accident Report Record 20 Miscellaneous Fees", [], (.fact "(4) Accident Report Record 20 Miscellaneous Fees"), .nonoperative, 287939⟩,
  -- (1) Driver Retraining Program $10 (2) Ignition Interlock Program Administration Fee - Effective 2/1/10 30 per month for All Licensees Required to Have an Ignition Interlock Device Installed on Vehicles Owned and Operated by Such Licensees
  ⟨.statement, "", .yes, .no, "(1) Driver Retraining Program $10 (2) Ignition Interlock Program Administration Fee - Effective 2/1/10 30 per month for All Licensees Required to Have an Ignition Interlock Device Installed on Vehicles Owned and Operated by Such Licensees", [], (.fact "(1) Driver Retraining Program $10 (2) Ignition Interlock Program Administration Fee - Effective 2/1/10 30 per month for All Licensees Required to Have an Ignition Interlock Device Installed on Vehicles Owned and Operated by Such Licensees"), .nonoperative, 287940⟩,
  -- (3) Duplicate Plate Return Receipt 15
  ⟨.statement, "", .yes, .no, "(3) Duplicate Plate Return Receipt 15", [], (.fact "(3) Duplicate Plate Return Receipt 15"), .nonoperative, 287941⟩,
  -- (4) Release of Court Default 10 (5) Excise Tax Release Form (after suspension) 10
  ⟨.statement, "", .yes, .no, "(4) Release of Court Default 10 (5) Excise Tax Release Form (after suspension) 10", [], (.fact "(4) Release of Court Default 10 (5) Excise Tax Release Form (after suspension) 10"), .nonoperative, 287942⟩,
  -- (6) Excess Weight (reducible load) Permit 50 per 1000 lbs.
  ⟨.statement, "", .yes, .no, "(6) Excess Weight (reducible load) Permit 50 per 1000 lbs.", [], (.fact "(6) Excess Weight (reducible load) Permit 50 per 1000 lbs."), .nonoperative, 287943⟩,
  -- (7) Amend Excess Weight Permit 20
  ⟨.statement, "", .yes, .no, "(7) Amend Excess Weight Permit 20", [], (.fact "(7) Amend Excess Weight Permit 20"), .nonoperative, 287944⟩,
  -- (8) Service of Process under M.G.L. c. 90, § 3C 10 per defendant
  ⟨.statement, "", .yes, .no, "(8) Service of Process under M.G.L. c. 90, § 3C 10 per defendant", [], (.fact "(8) Service of Process under M.G.L. c. 90, § 3C 10 per defendant"), .nonoperative, 287945⟩,
  -- (9) Driver’s Manual, Driving Schools 3 per copy
  ⟨.statement, "", .yes, .no, "(9) Driver’s Manual, Driving Schools 3 per copy", [], (.fact "(9) Driver’s Manual, Driving Schools 3 per copy"), .nonoperative, 287946⟩,
  -- (10) Driver’s Manual - Purchased at Branch 5 per copy Merit Rating
  ⟨.statement, "", .yes, .no, "(10) Driver’s Manual - Purchased at Branch 5 per copy Merit Rating", [], (.fact "(10) Driver’s Manual - Purchased at Branch 5 per copy Merit Rating"), .nonoperative, 287947⟩,
  -- (1) Requests for detailed Surcharge Information $10 per request (MRB Form 83 Required) EXECUTIVE OFFICE OF EDUCATION 603 Department of Elementary and Secondary Education
  ⟨.statement, "", .yes, .no, "(1) Requests for detailed Surcharge Information $10 per request (MRB Form 83 Required) EXECUTIVE OFFICE OF EDUCATION 603 Department of Elementary and Secondary Education", [], (.fact "(1) Requests for detailed Surcharge Information $10 per request (MRB Form 83 Required) EXECUTIVE OFFICE OF EDUCATION 603 Department of Elementary and Secondary Education"), .nonoperative, 287948⟩,
  -- (1) Sales Representative - Application $1,000 one-time
  ⟨.statement, "", .yes, .no, "(1) Sales Representative - Application $1,000 one-time", [], (.fact "(1) Sales Representative - Application $1,000 one-time"), .nonoperative, 287949⟩,
  -- (2) Sales Representative - Renewal 1,000 biennial
  ⟨.statement, "", .yes, .no, "(2) Sales Representative - Renewal 1,000 biennial", [], (.fact "(2) Sales Representative - Renewal 1,000 biennial"), .nonoperative, 287950⟩,
  -- (3) Private Trade and Business School - Application (for-profit) $2,500 one-time
  ⟨.statement, "", .yes, .no, "(3) Private Trade and Business School - Application (for-profit) $2,500 one-time", [], (.fact "(3) Private Trade and Business School - Application (for-profit) $2,500 one-time"), .nonoperative, 287951⟩,
  -- (4) Private Trade and Business School - Application (non-profit) 1,250 one-time
  ⟨.statement, "", .yes, .no, "(4) Private Trade and Business School - Application (non-profit) 1,250 one-time", [], (.fact "(4) Private Trade and Business School - Application (non-profit) 1,250 one-time"), .nonoperative, 287952⟩,
  -- (5) Private Trade and Business School - the Renewal fee is biennial and will be based on annual adjusted gross revenue (AAGR) as follows: The renewal fee is based on a multiplier (to be adjusted biennially every even fiscal year) equal to the percentage of the total annual adjusted gross revenue for all licensed schools in the last two fully reported fiscal years needed to equal the cost of regulation (staff salaries, all operating costs including fringe and indirect costs) less average revenues received from all other fees the previous two fiscal years.
  ⟨.procedure, "Private Trade and Business School - the Renewal fee is biennial and", .yes, .no, "be based on annual adjusted gross revenue (AAGR) as follows: The renewal fee is based on a multiplier (to be adjusted biennially every even fiscal year) equal to the percentage of the total annual adjusted gross revenue for all licensed schools in the last two fully reported fiscal years needed to equal the cost of regulation (staff salaries, all operating costs including fringe and indirect costs) less average revenues received from all other fees the previous two fiscal years", [], (.fact "be based on annual adjusted gross revenue (AAGR) as follows: The renewal fee is based on a multiplier (to be adjusted biennially every even fiscal year) equal to the percentage of the total annual adjusted gross revenue for all licensed schools in the last two fully reported fiscal years needed to equal the cost of regulation (staff salaries, all operating costs including fringe and indirect costs) less average revenues received from all other fees the previous two fiscal years"), .review, 287953⟩,
  -- The multiplier is applied to each school’s adjusted gross annual revenue as reported in its renewal application to determine the school’s renewal fee.
  ⟨.statement, "", .yes, .no, "The multiplier is applied to each school’s adjusted gross annual revenue as reported in its renewal application to determine the school’s renewal fee.", [], (.fact "The multiplier is applied to each school’s adjusted gross annual revenue as reported in its renewal application to determine the school’s renewal fee."), .nonoperative, 287954⟩,
  -- There will be a minimum fee of $250.
  ⟨.procedure, "There", .yes, .no, "be a minimum fee of $250", [], (.fact "be a minimum fee of $250"), .review, 287955⟩,
  -- (6) Renewal applications and fees are due 30 days prior to the expiration of the school’s license pursuant to 603 CMR 3.16(2).
  ⟨.statement, "", .yes, .no, "(6) Renewal applications and fees are due 30 days prior to the expiration of the school’s license pursuant to 603 CMR 3.16(2).", [], (.fact "(6) Renewal applications and fees are due 30 days prior to the expiration of the school’s license pursuant to 603 CMR 3.16(2)."), .nonoperative, 287956⟩,
  -- (7) Late fee 200 (8) Educator Certification - Provisional Certification* 100 five years
  ⟨.statement, "", .yes, .no, "(7) Late fee 200 (8) Educator Certification - Provisional Certification* 100 five years", [], (.fact "(7) Late fee 200 (8) Educator Certification - Provisional Certification* 100 five years"), .nonoperative, 287957⟩,
  -- (9) Educator Certification - Provisional Certification with Advanced Standing* 100 five years
  ⟨.statement, "", .yes, .no, "(9) Educator Certification - Provisional Certification with Advanced Standing* 100 five years", [], (.fact "(9) Educator Certification - Provisional Certification with Advanced Standing* 100 five years"), .nonoperative, 287958⟩,
  -- (10) Educator Certification - Standard Certification* 100 five years
  ⟨.statement, "", .yes, .no, "(10) Educator Certification - Standard Certification* 100 five years", [], (.fact "(10) Educator Certification - Standard Certification* 100 five years"), .nonoperative, 287959⟩,
  -- (11) Educator Certification - Additional Field/Level of Certification* 25 five years
  ⟨.statement, "", .yes, .no, "(11) Educator Certification - Additional Field/Level of Certification* 25 five years", [], (.fact "(11) Educator Certification - Additional Field/Level of Certification* 25 five years"), .nonoperative, 287960⟩,
  -- (12) Educator Certification - Renewal Field/Level of Certification* 100 five years
  ⟨.statement, "", .yes, .no, "(12) Educator Certification - Renewal Field/Level of Certification* 100 five years", [], (.fact "(12) Educator Certification - Renewal Field/Level of Certification* 100 five years"), .nonoperative, 287961⟩,
  -- (13) Educator Certification - Renewal of Each Additional Field/Level* 25 five years
  ⟨.statement, "", .yes, .no, "(13) Educator Certification - Renewal of Each Additional Field/Level* 25 five years", [], (.fact "(13) Educator Certification - Renewal of Each Additional Field/Level* 25 five years"), .nonoperative, 287962⟩
]
def art16013p62 : Array Rule := #[
  -- (14) Vocational Technical Educator Certification - Standard 100 five years
  ⟨.statement, "", .yes, .no, "(14) Vocational Technical Educator Certification - Standard 100 five years", [], (.fact "(14) Vocational Technical Educator Certification - Standard 100 five years"), .nonoperative, 287963⟩,
  -- (15) Vocational Technical Educator Certification -Additional Field/Level of Certification 25 five years
  ⟨.statement, "", .yes, .no, "(15) Vocational Technical Educator Certification -Additional Field/Level of Certification 25 five years", [], (.fact "(15) Vocational Technical Educator Certification -Additional Field/Level of Certification 25 five years"), .nonoperative, 287964⟩,
  -- (16) Vocational Technical Educator Certification - Renewal Field/ Level of Certification 100 five years
  ⟨.statement, "", .yes, .no, "(16) Vocational Technical Educator Certification - Renewal Field/ Level of Certification 100 five years", [], (.fact "(16) Vocational Technical Educator Certification - Renewal Field/ Level of Certification 100 five years"), .nonoperative, 287965⟩,
  -- (16A) Vocational Technical Educator Certification - Renewal 25 five years
  ⟨.statement, "", .yes, .no, "(16A) Vocational Technical Educator Certification - Renewal 25 five years", [], (.fact "(16A) Vocational Technical Educator Certification - Renewal 25 five years"), .nonoperative, 287966⟩,
  -- (17) Educator Certification - Duplicate Certificates 25
  ⟨.statement, "", .yes, .no, "(17) Educator Certification - Duplicate Certificates 25", [], (.fact "(17) Educator Certification - Duplicate Certificates 25"), .nonoperative, 287967⟩,
  -- (18) General Education Diploma - Registration 5
  ⟨.statement, "", .yes, .no, "(18) General Education Diploma - Registration 5", [], (.fact "(18) General Education Diploma - Registration 5"), .nonoperative, 287968⟩,
  -- (19) General Education Diploma - Duplicate Certificates 5
  ⟨.statement, "", .yes, .no, "(19) General Education Diploma - Duplicate Certificates 5", [], (.fact "(19) General Education Diploma - Duplicate Certificates 5"), .nonoperative, 287969⟩,
  -- (20) General Education Diploma - Transcript of each Additional Field/Level 2 * = includes Bilingual Certification EXECUTIVE OFFICE OF ELDER AFFAIRS 651 Executive Office of Elder Affairs
  ⟨.inclusion, "General Education Diploma - Transcript of each Additional Field/Level 2 * =", .yes, .no, "Bilingual Certification EXECUTIVE OFFICE OF ELDER AFFAIRS 651 Executive Office of Elder Affairs", [], (.fact "Bilingual Certification EXECUTIVE OFFICE OF ELDER AFFAIRS 651 Executive Office of Elder Affairs"), .review, 287970⟩,
  -- (1) Assisted Living Residences – Application Fee $200 per 2 years
  ⟨.statement, "", .yes, .no, "(1) Assisted Living Residences – Application Fee $200 per 2 years", [], (.fact "(1) Assisted Living Residences – Application Fee $200 per 2 years"), .nonoperative, 287971⟩,
  -- (2) Assisted Living Certification 125 per unit per 2 years EXECUTIVE OFFICE OF TRANSPORTATION AND CONSTRUCTION 702 Massachusetts Aeronautics Commission
  ⟨.statement, "", .yes, .no, "(2) Assisted Living Certification 125 per unit per 2 years EXECUTIVE OFFICE OF TRANSPORTATION AND CONSTRUCTION 702 Massachusetts Aeronautics Commission", [], (.fact "(2) Assisted Living Certification 125 per unit per 2 years EXECUTIVE OFFICE OF TRANSPORTATION AND CONSTRUCTION 702 Massachusetts Aeronautics Commission"), .nonoperative, 287972⟩,
  -- (1) Aircraft Registrations and Renewals Thereof: Aircraft Weight (A) Fee (B) 0-2000 lb. $100 annual 2001-3500 lb.
  ⟨.statement, "", .yes, .no, "(1) Aircraft Registrations and Renewals Thereof: Aircraft Weight (A) Fee (B) 0-2000 lb. $100 annual 2001-3500 lb.", [], (.fact "(1) Aircraft Registrations and Renewals Thereof: Aircraft Weight (A) Fee (B) 0-2000 lb. $100 annual 2001-3500 lb."), .nonoperative, 287973⟩,
  -- 165 annual 3501-12,500 lb. 230 annual over 12,500 lb.
  ⟨.statement, "", .yes, .no, "165 annual 3501-12,500 lb. 230 annual over 12,500 lb.", [], (.fact "165 annual 3501-12,500 lb. 230 annual over 12,500 lb."), .nonoperative, 287974⟩,
  -- 300 annual Dealer, per firm 80 annual Dealer, per aircraft (C) 37 annual
  ⟨.statement, "", .yes, .no, "300 annual Dealer, per firm 80 annual Dealer, per aircraft (C) 37 annual", [], (.fact "300 annual Dealer, per firm 80 annual Dealer, per aircraft (C) 37 annual"), .nonoperative, 287975⟩,
  -- (A) Maximum gross weight, per manufacturer
  ⟨.statement, "", .yes, .no, "(A) Maximum gross weight, per manufacturer", [], (.fact "(A) Maximum gross weight, per manufacturer"), .nonoperative, 287976⟩,
  -- (B) Fee for a one year registration period, reduced by 50% six months into period.
  ⟨.statement, "", .yes, .no, "(B) Fee for a one year registration period, reduced by 50% six months into period.", [], (.fact "(B) Fee for a one year registration period, reduced by 50% six months into period."), .nonoperative, 287977⟩,
  -- (C) Transferable to any aircraft for demonstration flights only.
  ⟨.statement, "", .yes, .no, "(C) Transferable to any aircraft for demonstration flights only.", [], (.fact "(C) Transferable to any aircraft for demonstration flights only."), .nonoperative, 287978⟩,
  -- Any other use requires standard registration.
  ⟨.statement, "", .yes, .no, "Any other use requires standard registration.", [], (.fact "Any other use requires standard registration."), .nonoperative, 287979⟩,
  -- 720 Massachusetts Highway Department
  ⟨.statement, "", .yes, .no, "720 Massachusetts Highway Department", [], (.fact "720 Massachusetts Highway Department"), .nonoperative, 287980⟩,
  -- (1) Large Sign – Original Charge $1000 year Renewal 150 year
  ⟨.statement, "", .yes, .no, "(1) Large Sign – Original Charge $1000 year Renewal 150 year", [], (.fact "(1) Large Sign – Original Charge $1000 year Renewal 150 year"), .nonoperative, 287981⟩,
  -- (2) Small Sign – Original Charge 400 year Renewal 75 year
  ⟨.statement, "", .yes, .no, "(2) Small Sign – Original Charge 400 year Renewal 75 year", [], (.fact "(2) Small Sign – Original Charge 400 year Renewal 75 year"), .nonoperative, 287982⟩,
  -- (3) Irreducible Load Permit 15 per trip
  ⟨.statement, "", .yes, .no, "(3) Irreducible Load Permit 15 per trip", [], (.fact "(3) Irreducible Load Permit 15 per trip"), .nonoperative, 287983⟩,
  -- (4) Blanket Permit 300 per year (5) Residential Access Permits
  ⟨.statement, "", .yes, .no, "(4) Blanket Permit 300 per year (5) Residential Access Permits", [], (.fact "(4) Blanket Permit 300 per year (5) Residential Access Permits"), .nonoperative, 287984⟩,
  -- (a) Less than 5 units 25 per incidence
  ⟨.statement, "", .yes, .no, "(a) Less than 5 units 25 per incidence", [], (.fact "(a) Less than 5 units 25 per incidence"), .nonoperative, 287985⟩,
  -- (b) From 6 to 49 units 100 per incidence
  ⟨.statement, "", .yes, .no, "(b) From 6 to 49 units 100 per incidence", [], (.fact "(b) From 6 to 49 units 100 per incidence"), .nonoperative, 287986⟩
]
def art16013p63 : Array Rule := #[
  -- (c) Greater than 49 units 2,000 per incidence
  ⟨.statement, "", .yes, .no, "(c) Greater than 49 units 2,000 per incidence", [], (.fact "(c) Greater than 49 units 2,000 per incidence"), .nonoperative, 287987⟩,
  -- (6) Non-Residential Access Permits
  ⟨.statement, "", .yes, .no, "(6) Non-Residential Access Permits", [], (.fact "(6) Non-Residential Access Permits"), .nonoperative, 287988⟩,
  -- (a) Less than 25,000 ft2 500 per incidence
  ⟨.statement, "", .yes, .no, "(a) Less than 25,000 ft2 500 per incidence", [], (.fact "(a) Less than 25,000 ft2 500 per incidence"), .nonoperative, 287989⟩,
  -- (b) From 25,000 to 300,000 ft2 1,000 per incidence
  ⟨.statement, "", .yes, .no, "(b) From 25,000 to 300,000 ft2 1,000 per incidence", [], (.fact "(b) From 25,000 to 300,000 ft2 1,000 per incidence"), .nonoperative, 287990⟩,
  -- (c) From 300,001 to 750,000 ft2 2,000 per incidence
  ⟨.statement, "", .yes, .no, "(c) From 300,001 to 750,000 ft2 2,000 per incidence", [], (.fact "(c) From 300,001 to 750,000 ft2 2,000 per incidence"), .nonoperative, 287991⟩,
  -- (d) From 750,001 3,000 per incidence
  ⟨.statement, "", .yes, .no, "(d) From 750,001 3,000 per incidence", [], (.fact "(d) From 750,001 3,000 per incidence"), .nonoperative, 287992⟩,
  -- (7) Utility Permits Not in Conjunction with Access Permits
  ⟨.statement, "", .yes, .no, "(7) Utility Permits Not in Conjunction with Access Permits", [], (.fact "(7) Utility Permits Not in Conjunction with Access Permits"), .nonoperative, 287993⟩,
  -- (a) All Permits 500 per incidence 801 CMR EXECUTIVE OFFICE OF ADMINISTRATION AND FINANCE 802 Operational Services Division
  ⟨.statement, "", .yes, .no, "(a) All Permits 500 per incidence 801 CMR EXECUTIVE OFFICE OF ADMINISTRATION AND FINANCE 802 Operational Services Division", [], (.fact "(a) All Permits 500 per incidence 801 CMR EXECUTIVE OFFICE OF ADMINISTRATION AND FINANCE 802 Operational Services Division"), .nonoperative, 287994⟩,
  -- (1) Uniform Financial Statements and Independent Audi­ $150 annually per tor’s Report (UFR) eFiling Advanced Search Subscription subscriber
  ⟨.statement, "", .yes, .no, "(1) Uniform Financial Statements and Independent Audi­ $150 annually per tor’s Report (UFR) eFiling Advanced Search Subscription subscriber", [], (.fact "(1) Uniform Financial Statements and Independent Audi­ $150 annually per tor’s Report (UFR) eFiling Advanced Search Subscription subscriber"), .nonoperative, 287995⟩,
  -- (2) OSD Statewide Contract Administrative Fee O S D S t a t e w i d e Contract Administra­ tive Fee, which shall not exceed 1% of the total value of a contract awarded to a statewide contractor.
  ⟨.ban, "OSD Statewide Contract Administrative Fee O S D S t a t e w i d e Contract Administra­ tive Fee", (.fact "which"), .no, "exceed 1% of the total value of a contract awarded to a statewide contractor", [], (.fact "exceed 1% of the total value of a contract awarded to a statewide contractor"), .review, 287996⟩,
  -- 810 Division of Capital Asset Management and Maintenance Contractor Certification Less than $1,000,000 $250 annual 1,000,000 - 5,000,000 300 annual 5,000,000 - 10,000,000 350 annual 10,000,000 - 20,000,000 400 annual 20,000,000 - 50,000,000 500 annual 50,000,000 + 600 annual Sub-bidder Certification 200 annual 820 Division of Administrative Law Appeals Fee for Appeals of Hospitals and Nursing Homes and/or processing of appeals $2 per bed 830 Department of Revenue
  ⟨.statement, "", .yes, .no, "810 Division of Capital Asset Management and Maintenance Contractor Certification Less than $1,000,000 $250 annual 1,000,000 - 5,000,000 300 annual 5,000,000 - 10,000,000 350 annual 10,000,000 - 20,000,000 400 annual 20,000,000 - 50,000,000 500 annual 50,000,000 + 600 annual Sub-bidder Certification 200 annual 820 Division of Administrative Law Appeals Fee for Appeals of Hospitals and Nursing Homes and/or processing of appeals $2 per bed 830 Department of Revenue", [⟨"Less than $1,000,000",.lt,1000000,1,"dollar"⟩], (.fact "810 Division of Capital Asset Management and Maintenance Contractor Certification Less than $1,000,000 $250 annual 1,000,000 - 5,000,000 300 annual 5,000,000 - 10,000,000 350 annual 10,000,000 - 20,000,000 400 annual 20,000,000 - 50,000,000 500 annual 50,000,000 + 600 annual Sub-bidder Certification 200 annual 820 Division of Administrative Law Appeals Fee for Appeals of Hospitals and Nursing Homes and/or processing of appeals $2 per bed 830 Department of Revenue"), .nonoperative, 287997⟩,
  -- (1) Cigarette Retailer License (over the counter) $50 biennial
  ⟨.statement, "", .yes, .no, "(1) Cigarette Retailer License (over the counter) $50 biennial", [], (.fact "(1) Cigarette Retailer License (over the counter) $50 biennial"), .nonoperative, 287998⟩,
  -- (2) Cigarette Vending Machine Operator 150 annual
  ⟨.statement, "", .yes, .no, "(2) Cigarette Vending Machine Operator 150 annual", [], (.fact "(2) Cigarette Vending Machine Operator 150 annual"), .nonoperative, 287999⟩,
  -- (3) Cigarette Vending Machine Operator Branch 75 annual
  ⟨.statement, "", .yes, .no, "(3) Cigarette Vending Machine Operator Branch 75 annual", [], (.fact "(3) Cigarette Vending Machine Operator Branch 75 annual"), .nonoperative, 288000⟩,
  -- (4) Cigarette Vending Machine License (Decal) 50 biennial
  ⟨.statement, "", .yes, .no, "(4) Cigarette Vending Machine License (Decal) 50 biennial", [], (.fact "(4) Cigarette Vending Machine License (Decal) 50 biennial"), .nonoperative, 288001⟩,
  -- (5) Unclassified Acquirers’ Cigarette License 250 annual
  ⟨.statement, "", .yes, .no, "(5) Unclassified Acquirers’ Cigarette License 250 annual", [], (.fact "(5) Unclassified Acquirers’ Cigarette License 250 annual"), .nonoperative, 288002⟩,
  -- (6) Cigarette Wholesaler 250 annual
  ⟨.statement, "", .yes, .no, "(6) Cigarette Wholesaler 250 annual", [], (.fact "(6) Cigarette Wholesaler 250 annual"), .nonoperative, 288003⟩,
  -- (a) wholesaler branch 125 annual (7) Cigarette Manufacturer 250 annual
  ⟨.statement, "", .yes, .no, "(a) wholesaler branch 125 annual (7) Cigarette Manufacturer 250 annual", [], (.fact "(a) wholesaler branch 125 annual (7) Cigarette Manufacturer 250 annual"), .nonoperative, 288004⟩,
  -- (a) manufacturer branch 125 annual
  ⟨.statement, "", .yes, .no, "(a) manufacturer branch 125 annual", [], (.fact "(a) manufacturer branch 125 annual"), .nonoperative, 288005⟩,
  -- (8) Cigarette License for Transportation Company 50 annual
  ⟨.statement, "", .yes, .no, "(8) Cigarette License for Transportation Company 50 annual", [], (.fact "(8) Cigarette License for Transportation Company 50 annual"), .nonoperative, 288006⟩,
  -- (9) Special Fuels Supplier License 25 annual
  ⟨.statement, "", .yes, .no, "(9) Special Fuels Supplier License 25 annual", [], (.fact "(9) Special Fuels Supplier License 25 annual"), .nonoperative, 288007⟩,
  -- (10) Special Fuels User-Seller License 25 annual
  ⟨.statement, "", .yes, .no, "(10) Special Fuels User-Seller License 25 annual", [], (.fact "(10) Special Fuels User-Seller License 25 annual"), .nonoperative, 288008⟩,
  -- (11) Certificate of Good Standing 10 per certificate
  ⟨.statement, "", .yes, .no, "(11) Certificate of Good Standing 10 per certificate", [], (.fact "(11) Certificate of Good Standing 10 per certificate"), .nonoperative, 288009⟩,
  -- (12) Duplicate Copy - Certificate of Good Standing 5 per copy
  ⟨.statement, "", .yes, .no, "(12) Duplicate Copy - Certificate of Good Standing 5 per copy", [], (.fact "(12) Duplicate Copy - Certificate of Good Standing 5 per copy"), .nonoperative, 288010⟩
]
def art16013p64 : Array Rule := #[
  -- (13) Interstate Motor Carrier Single Trip Permit: 20 for 72 hours
  ⟨.statement, "", .yes, .no, "(13) Interstate Motor Carrier Single Trip Permit: 20 for 72 hours", [], (.fact "(13) Interstate Motor Carrier Single Trip Permit: 20 for 72 hours"), .nonoperative, 288011⟩,
  -- (14) IFTA Motor Carrier Registration (set of 2 decals) 8 per year
  ⟨.statement, "", .yes, .no, "(14) IFTA Motor Carrier Registration (set of 2 decals) 8 per year", [], (.fact "(14) IFTA Motor Carrier Registration (set of 2 decals) 8 per year"), .nonoperative, 288012⟩,
  -- (15) Tax Refund Intercept Fee 10 per intercept 831 Appellate Tax Board Fees - The appellant shall at the time of filing the petition or statement pay to the clerk an entry fee in accordance with the following schedule
  ⟨.duty, "Tax Refund Intercept Fee 10 per intercept 831 Appellate Tax Board Fees - The appellant", .yes, .no, "at the time of filing the petition or statement pay to the clerk an entry fee in accordance with the following schedule", [], (.fact "at the time of filing the petition or statement pay to the clerk an entry fee in accordance with the following schedule"), .review, 288013⟩,
  -- (1) Appeals from Board of Assessors;
  ⟨.statement, "", .yes, .no, "(1) Appeals from Board of Assessors;", [], (.fact "(1) Appeals from Board of Assessors;"), .nonoperative, 288014⟩,
  -- All property with assessed value $20,000 or less $10
  ⟨.statement, "", .yes, .no, "All property with assessed value $20,000 or less $10", [], (.fact "All property with assessed value $20,000 or less $10"), .nonoperative, 288015⟩,
  -- (2) Appeals from Board of Assessors;
  ⟨.statement, "", .yes, .no, "(2) Appeals from Board of Assessors;", [], (.fact "(2) Appeals from Board of Assessors;"), .nonoperative, 288016⟩,
  -- All property with assessed value, over $20,000 and not in excess of $100,000 50
  ⟨.statement, "", .yes, .no, "All property with assessed value, over $20,000 and not in excess of $100,000 50", [], (.fact "All property with assessed value, over $20,000 and not in excess of $100,000 50"), .nonoperative, 288017⟩,
  -- (3) Appeals from Board of Assessors;
  ⟨.statement, "", .yes, .no, "(3) Appeals from Board of Assessors;", [], (.fact "(3) Appeals from Board of Assessors;"), .nonoperative, 288018⟩,
  -- All property with assessed value over $100,000 and not in excess of $999,999 100
  ⟨.statement, "", .yes, .no, "All property with assessed value over $100,000 and not in excess of $999,999 100", [], (.fact "All property with assessed value over $100,000 and not in excess of $999,999 100"), .nonoperative, 288019⟩,
  -- (4) Appeals from Board of Assessors;
  ⟨.statement, "", .yes, .no, "(4) Appeals from Board of Assessors;", [], (.fact "(4) Appeals from Board of Assessors;"), .nonoperative, 288020⟩,
  -- All property with assessed value over $1,000,000 0.10 per $1,000 of assessed value.
  ⟨.statement, "", .yes, .no, "All property with assessed value over $1,000,000 0.10 per $1,000 of assessed value.", [], (.fact "All property with assessed value over $1,000,000 0.10 per $1,000 of assessed value."), .nonoperative, 288021⟩,
  -- Maximum Fee: $5,000 (5) Appeals from Commissioner of Revenue;
  ⟨.statement, "", .yes, .no, "Maximum Fee: $5,000 (5) Appeals from Commissioner of Revenue;", [], (.fact "Maximum Fee: $5,000 (5) Appeals from Commissioner of Revenue;"), .nonoperative, 288022⟩,
  -- 0.10 per $100 of tax abate- except Small Claims Appeals ment requested.
  ⟨.statement, "", .yes, .no, "0.10 per $100 of tax abate- except Small Claims Appeals ment requested.", [], (.fact "0.10 per $100 of tax abate- except Small Claims Appeals ment requested."), .nonoperative, 288023⟩,
  -- Minimum Fee: $65 Maximum Fee: $5,000
  ⟨.statement, "", .yes, .no, "Minimum Fee: $65 Maximum Fee: $5,000", [], (.fact "Minimum Fee: $65 Maximum Fee: $5,000"), .nonoperative, 288024⟩,
  -- (6) Appeals from Commissioner of Revenue;
  ⟨.statement, "", .yes, .no, "(6) Appeals from Commissioner of Revenue;", [], (.fact "(6) Appeals from Commissioner of Revenue;"), .nonoperative, 288025⟩,
  -- 50 Small Claims Appeals (7) Transfer by Municipality from Informal to Formal Procedure 65 AGENCIES INDEPENDENT OF CABINET STRUCTURE 940 Attorney General
  ⟨.statement, "", .yes, .no, "50 Small Claims Appeals (7) Transfer by Municipality from Informal to Formal Procedure 65 AGENCIES INDEPENDENT OF CABINET STRUCTURE 940 Attorney General", [], (.fact "50 Small Claims Appeals (7) Transfer by Municipality from Informal to Formal Procedure 65 AGENCIES INDEPENDENT OF CABINET STRUCTURE 940 Attorney General"), .nonoperative, 288026⟩,
  -- (1) Charitable organization application for certificate of registration $10 annual
  ⟨.statement, "", .yes, .no, "(1) Charitable organization application for certificate of registration $10 annual", [], (.fact "(1) Charitable organization application for certificate of registration $10 annual"), .nonoperative, 288027⟩,
  -- (2) Professional fund-raising counsel, commercial co-venturer 10 annual or professional solicitor application for registration
  ⟨.statement, "", .yes, .no, "(2) Professional fund-raising counsel, commercial co-venturer 10 annual or professional solicitor application for registration", [], (.fact "(2) Professional fund-raising counsel, commercial co-venturer 10 annual or professional solicitor application for registration"), .nonoperative, 288028⟩,
  -- (3) Competitive Biddings Public Contract Protest Hearing Filing Fee 100
  ⟨.statement, "", .yes, .no, "(3) Competitive Biddings Public Contract Protest Hearing Filing Fee 100", [], (.fact "(3) Competitive Biddings Public Contract Protest Hearing Filing Fee 100"), .nonoperative, 288029⟩,
  -- (4) Homeworker Employer Registration
  ⟨.statement, "", .yes, .no, "(4) Homeworker Employer Registration", [], (.fact "(4) Homeworker Employer Registration"), .nonoperative, 288030⟩,
  -- (a) Manufacturer 200 (b) Initial, per homeworker paid by manufacturer 25 per year
  ⟨.statement, "", .yes, .no, "(a) Manufacturer 200 (b) Initial, per homeworker paid by manufacturer 25 per year", [], (.fact "(a) Manufacturer 200 (b) Initial, per homeworker paid by manufacturer 25 per year"), .nonoperative, 288031⟩,
  -- (c) Renewal, per homeworker paid by manufacturer 25 per year
  ⟨.statement, "", .yes, .no, "(c) Renewal, per homeworker paid by manufacturer 25 per year", [], (.fact "(c) Renewal, per homeworker paid by manufacturer 25 per year"), .nonoperative, 288032⟩,
  -- (5) Waiver of Hours for Minors, New and Renewal 250 6 months
  ⟨.statement, "", .yes, .no, "(5) Waiver of Hours for Minors, New and Renewal 250 6 months", [], (.fact "(5) Waiver of Hours for Minors, New and Renewal 250 6 months"), .nonoperative, 288033⟩,
  -- (6) Seven Day Work Week - 60 Day Permit (upon authorization of the commissioner of labor and industries, payment of permit fee may be waived) 100
  ⟨.permission, "Seven Day Work Week - 60 Day Permit ( payment of permit fee", (.fact "upon authorization of the commissioner of labor and industries"), .no, "be waived) 100", [], (.fact "be waived) 100"), .review, 288034⟩
]
def art16013p65 : Array Rule := #[
  -- (7) Waive Meal Period - 6 Month Permit 100
  ⟨.statement, "", .yes, .no, "(7) Waive Meal Period - 6 Month Permit 100", [], (.fact "(7) Waive Meal Period - 6 Month Permit 100"), .nonoperative, 288035⟩,
  -- (8) Minors in Theatrical Work Permit 100 950 Secretary of State Securities Division
  ⟨.statement, "", .yes, .no, "(8) Minors in Theatrical Work Permit 100 950 Secretary of State Securities Division", [], (.fact "(8) Minors in Theatrical Work Permit 100 950 Secretary of State Securities Division"), .nonoperative, 288036⟩,
  -- (1) Securities Registration (a) Advalorem fee 1/20 of 1% of the aggregate amount of the offering.
  ⟨.statement, "", .yes, .no, "(1) Securities Registration (a) Advalorem fee 1/20 of 1% of the aggregate amount of the offering.", [], (.fact "(1) Securities Registration (a) Advalorem fee 1/20 of 1% of the aggregate amount of the offering."), .nonoperative, 288037⟩,
  -- (b) Minimum fee $300 annual (c) Maximum fee 1,500 annual
  ⟨.statement, "", .yes, .no, "(b) Minimum fee $300 annual (c) Maximum fee 1,500 annual", [], (.fact "(b) Minimum fee $300 annual (c) Maximum fee 1,500 annual"), .nonoperative, 288038⟩,
  -- (2) Open-end Investment Companies (a) Initial Notice 2,500
  ⟨.statement, "", .yes, .no, "(2) Open-end Investment Companies (a) Initial Notice 2,500", [], (.fact "(2) Open-end Investment Companies (a) Initial Notice 2,500"), .nonoperative, 288039⟩,
  -- (b) Renewal Reporting fee 1,250 annual
  ⟨.statement, "", .yes, .no, "(b) Renewal Reporting fee 1,250 annual", [], (.fact "(b) Renewal Reporting fee 1,250 annual"), .nonoperative, 288040⟩,
  -- (3) Private Placement Offering 100
  ⟨.statement, "", .yes, .no, "(3) Private Placement Offering 100", [], (.fact "(3) Private Placement Offering 100"), .nonoperative, 288041⟩,
  -- (4) Broker-dealer Firm (initial and renewal) 450 annual
  ⟨.statement, "", .yes, .no, "(4) Broker-dealer Firm (initial and renewal) 450 annual", [], (.fact "(4) Broker-dealer Firm (initial and renewal) 450 annual"), .nonoperative, 288042⟩,
  -- (5) Agent (initial, renewal, and transfer) 75 annual Corporations Division Domestic Profit and Professional Corporations
  ⟨.statement, "", .yes, .no, "(5) Agent (initial, renewal, and transfer) 75 annual Corporations Division Domestic Profit and Professional Corporations", [], (.fact "(5) Agent (initial, renewal, and transfer) 75 annual Corporations Division Domestic Profit and Professional Corporations"), .nonoperative, 288043⟩,
  -- (6) Articles of Organization 275 minimum, for up to 275,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares
  ⟨.statement, "", .yes, .no, "(6) Articles of Organization 275 minimum, for up to 275,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares", [], (.fact "(6) Articles of Organization 275 minimum, for up to 275,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares"), .nonoperative, 288044⟩,
  -- (a) Electronically filed 250 minimum
  ⟨.statement, "", .yes, .no, "(a) Electronically filed 250 minimum", [], (.fact "(a) Electronically filed 250 minimum"), .nonoperative, 288045⟩,
  -- (7) Articles of Amendment 100 minimum for up to 100,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares
  ⟨.statement, "", .yes, .no, "(7) Articles of Amendment 100 minimum for up to 100,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares", [], (.fact "(7) Articles of Amendment 100 minimum for up to 100,000 shares 100 f o r e a c h a d d i t i o n a l 100,000 shares"), .nonoperative, 288046⟩,
  -- (a) Increase of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares
  ⟨.statement, "", .yes, .no, "(a) Increase of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares", [], (.fact "(a) Increase of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares"), .nonoperative, 288047⟩,
  -- (b) Change of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares
  ⟨.statement, "", .yes, .no, "(b) Change of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares", [], (.fact "(b) Change of Shares 100 f o r e a c h a d d i t i o n a l 100,000 shares"), .nonoperative, 288048⟩,
  -- (c) Change of Name 100 (d) Change of Purpose 100
  ⟨.statement, "", .yes, .no, "(c) Change of Name 100 (d) Change of Purpose 100", [], (.fact "(c) Change of Name 100 (d) Change of Purpose 100"), .nonoperative, 288049⟩,
  -- (8) Articles of Dissolution 100 (9) Annual Report 125
  ⟨.statement, "", .yes, .no, "(8) Articles of Dissolution 100 (9) Annual Report 125", [], (.fact "(8) Articles of Dissolution 100 (9) Annual Report 125"), .nonoperative, 288050⟩,
  -- (a) Electronically filed 100 (b) Late Fee $25
  ⟨.statement, "", .yes, .no, "(a) Electronically filed 100 (b) Late Fee $25", [], (.fact "(a) Electronically filed 100 (b) Late Fee $25"), .nonoperative, 288051⟩,
  -- (10) Articles of Merger/Domestication
  ⟨.statement, "", .yes, .no, "(10) Articles of Merger/Domestication", [], (.fact "(10) Articles of Merger/Domestication"), .nonoperative, 288052⟩,
  -- (a) Conversion/Charter Surrender $250 minimum
  ⟨.statement, "", .yes, .no, "(a) Conversion/Charter Surrender $250 minimum", [], (.fact "(a) Conversion/Charter Surrender $250 minimum"), .nonoperative, 288053⟩,
  -- (b) Articles of Share Exchange $250 minimum
  ⟨.statement, "", .yes, .no, "(b) Articles of Share Exchange $250 minimum", [], (.fact "(b) Articles of Share Exchange $250 minimum"), .nonoperative, 288054⟩,
  -- (11) Restated Articles of Organization 200 minimum
  ⟨.statement, "", .yes, .no, "(11) Restated Articles of Organization 200 minimum", [], (.fact "(11) Restated Articles of Organization 200 minimum"), .nonoperative, 288055⟩,
  -- (12) Revival 100 (13) Reservation of Name 30
  ⟨.statement, "", .yes, .no, "(12) Revival 100 (13) Reservation of Name 30", [], (.fact "(12) Revival 100 (13) Reservation of Name 30"), .nonoperative, 288056⟩,
  -- (14) Statement of Supplemental Change $25*
  ⟨.statement, "", .yes, .no, "(14) Statement of Supplemental Change $25*", [], (.fact "(14) Statement of Supplemental Change $25*"), .nonoperative, 288057⟩,
  -- (15) Appointment of Registered Agent $25*
  ⟨.statement, "", .yes, .no, "(15) Appointment of Registered Agent $25*", [], (.fact "(15) Appointment of Registered Agent $25*"), .nonoperative, 288058⟩
]
def art16013p66 : Array Rule := #[
  -- (16) Change of Registered Agent $25*
  ⟨.statement, "", .yes, .no, "(16) Change of Registered Agent $25*", [], (.fact "(16) Change of Registered Agent $25*"), .nonoperative, 288059⟩,
  -- (17) Change of Registered Office $25*
  ⟨.statement, "", .yes, .no, "(17) Change of Registered Office $25*", [], (.fact "(17) Change of Registered Office $25*"), .nonoperative, 288060⟩,
  -- (18) Resignation of Registered Agent $25* *for paper or fax filings Foreign Corporations
  ⟨.statement, "", .yes, .no, "(18) Resignation of Registered Agent $25* *for paper or fax filings Foreign Corporations", [], (.fact "(18) Resignation of Registered Agent $25* *for paper or fax filings Foreign Corporations"), .nonoperative, 288061⟩,
  -- (19) Registration $ 400 (a) Electronically filed 375
  ⟨.statement, "", .yes, .no, "(19) Registration $ 400 (a) Electronically filed 375", [], (.fact "(19) Registration $ 400 (a) Electronically filed 375"), .nonoperative, 288062⟩,
  -- (20) Amendments 100 (21) Annual Report 125
  ⟨.statement, "", .yes, .no, "(20) Amendments 100 (21) Annual Report 125", [], (.fact "(20) Amendments 100 (21) Annual Report 125"), .nonoperative, 288063⟩,
  -- (a) Electronically filed 100 (b) Late fee 25
  ⟨.statement, "", .yes, .no, "(a) Electronically filed 100 (b) Late fee 25", [], (.fact "(a) Electronically filed 100 (b) Late fee 25"), .nonoperative, 288064⟩,
  -- (22) Withdrawl 100 Voluntary Associations
  ⟨.statement, "", .yes, .no, "(22) Withdrawl 100 Voluntary Associations", [], (.fact "(22) Withdrawl 100 Voluntary Associations"), .nonoperative, 288065⟩,
  -- (23) Declaration of Trust $ 200 (24) Amendments 100
  ⟨.statement, "", .yes, .no, "(23) Declaration of Trust $ 200 (24) Amendments 100", [], (.fact "(23) Declaration of Trust $ 200 (24) Amendments 100"), .nonoperative, 288066⟩,
  -- (25) Annual Reports 75 Trademarks (26) Registration of Trademark-Servicemark $50
  ⟨.statement, "", .yes, .no, "(25) Annual Reports 75 Trademarks (26) Registration of Trademark-Servicemark $50", [], (.fact "(25) Annual Reports 75 Trademarks (26) Registration of Trademark-Servicemark $50"), .nonoperative, 288067⟩,
  -- (27) Assignment 50 (28) Renewal 50 Uniform Commerical Code
  ⟨.statement, "", .yes, .no, "(27) Assignment 50 (28) Renewal 50 Uniform Commerical Code", [], (.fact "(27) Assignment 50 (28) Renewal 50 Uniform Commerical Code"), .nonoperative, 288068⟩,
  -- (29) Financing Statement (a) Up to two debtors $ 20
  ⟨.statement, "", .yes, .no, "(29) Financing Statement (a) Up to two debtors $ 20", [], (.fact "(29) Financing Statement (a) Up to two debtors $ 20"), .nonoperative, 288069⟩,
  -- (b) Each additional debtor 20 (30) Amendment to or Continuation of Statement 20
  ⟨.statement, "", .yes, .no, "(b) Each additional debtor 20 (30) Amendment to or Continuation of Statement 20", [], (.fact "(b) Each additional debtor 20 (30) Amendment to or Continuation of Statement 20"), .nonoperative, 288070⟩,
  -- (31) Partial Release of Collateral 20
  ⟨.statement, "", .yes, .no, "(31) Partial Release of Collateral 20", [], (.fact "(31) Partial Release of Collateral 20"), .nonoperative, 288071⟩,
  -- (32) Terminations 20 (33) Mail Search Request for Information on Uniform Commerical Code Article 9 Filings:
  ⟨.statement, "", .yes, .no, "(32) Terminations 20 (33) Mail Search Request for Information on Uniform Commerical Code Article 9 Filings:", [], (.fact "(32) Terminations 20 (33) Mail Search Request for Information on Uniform Commerical Code Article 9 Filings:"), .nonoperative, 288072⟩,
  -- (a) Listing of financing statements on file 10
  ⟨.statement, "", .yes, .no, "(a) Listing of financing statements on file 10", [], (.fact "(a) Listing of financing statements on file 10"), .nonoperative, 288073⟩,
  -- (b) Copies of financing statements 30 ( i n c l u d e s copies of face pages for all UCC filings for a given debtor - up to 15 pages)
  ⟨.statement, "", .yes, .no, "(b) Copies of financing statements 30 ( i n c l u d e s copies of face pages for all UCC filings for a given debtor - up to 15 pages)", [], (.fact "(b) Copies of financing statements 30 ( i n c l u d e s copies of face pages for all UCC filings for a given debtor - up to 15 pages)"), .nonoperative, 288074⟩,
  -- (33) Expedited Search Request for Information on Uniform Commercial Code Article 9 Filings:
  ⟨.statement, "", .yes, .no, "(33) Expedited Search Request for Information on Uniform Commercial Code Article 9 Filings:", [], (.fact "(33) Expedited Search Request for Information on Uniform Commercial Code Article 9 Filings:"), .nonoperative, 288075⟩,
  -- (a) Printout of search results 25 (b) Copies of search results 50
  ⟨.statement, "", .yes, .no, "(a) Printout of search results 25 (b) Copies of search results 50", [], (.fact "(a) Printout of search results 25 (b) Copies of search results 50"), .nonoperative, 288076⟩,
  -- (34) Oversize Documents (a) 1-3 Pages 2
  ⟨.statement, "", .yes, .no, "(34) Oversize Documents (a) 1-3 Pages 2", [], (.fact "(34) Oversize Documents (a) 1-3 Pages 2"), .nonoperative, 288077⟩,
  -- (b) Additional Pages 1 per page Service of Process
  ⟨.statement, "", .yes, .no, "(b) Additional Pages 1 per page Service of Process", [], (.fact "(b) Additional Pages 1 per page Service of Process"), .nonoperative, 288078⟩,
  -- (34) Domestic $ 10 (35) Foreign 10
  ⟨.statement, "", .yes, .no, "(34) Domestic $ 10 (35) Foreign 10", [], (.fact "(34) Domestic $ 10 (35) Foreign 10"), .nonoperative, 288079⟩,
  -- (36) Compliance Letter 10 (37) Foreign Individual/Partnership 10 Certified
  ⟨.statement, "", .yes, .no, "(36) Compliance Letter 10 (37) Foreign Individual/Partnership 10 Certified", [], (.fact "(36) Compliance Letter 10 (37) Foreign Individual/Partnership 10 Certified"), .nonoperative, 288080⟩,
  -- (38) Articles of Organization $ 12
  ⟨.statement, "", .yes, .no, "(38) Articles of Organization $ 12", [], (.fact "(38) Articles of Organization $ 12"), .nonoperative, 288081⟩,
  -- (39) Certification of Papers (a) First Page 7
  ⟨.statement, "", .yes, .no, "(39) Certification of Papers (a) First Page 7", [], (.fact "(39) Certification of Papers (a) First Page 7"), .nonoperative, 288082⟩
]
def art16013p67 : Array Rule := #[
  -- (b) Each Additional Page 2 (40) Uncertified Copies .30 per page Certificates - Domestic Corporations
  ⟨.statement, "", .yes, .no, "(b) Each Additional Page 2 (40) Uncertified Copies .30 per page Certificates - Domestic Corporations", [], (.fact "(b) Each Additional Page 2 (40) Uncertified Copies .30 per page Certificates - Domestic Corporations"), .nonoperative, 288083⟩,
  -- (41) Certificates of Legal Existence up to one Name Change $ 7
  ⟨.statement, "", .yes, .no, "(41) Certificates of Legal Existence up to one Name Change $ 7", [], (.fact "(41) Certificates of Legal Existence up to one Name Change $ 7"), .nonoperative, 288084⟩,
  -- (42) Certificates of Legal Existence two or more Name Changes 12
  ⟨.statement, "", .yes, .no, "(42) Certificates of Legal Existence two or more Name Changes 12", [], (.fact "(42) Certificates of Legal Existence two or more Name Changes 12"), .nonoperative, 288085⟩,
  -- (43) Short Form with Officers 12 (44) Certificate of Good Standing 12
  ⟨.statement, "", .yes, .no, "(43) Short Form with Officers 12 (44) Certificate of Good Standing 12", [], (.fact "(43) Short Form with Officers 12 (44) Certificate of Good Standing 12"), .nonoperative, 288086⟩,
  -- (45) Certificate - Long Form 20 (46) Certificate of Merger 20
  ⟨.statement, "", .yes, .no, "(45) Certificate - Long Form 20 (46) Certificate of Merger 20", [], (.fact "(45) Certificate - Long Form 20 (46) Certificate of Merger 20"), .nonoperative, 288087⟩,
  -- (47) Certificate of Non-Existence 7
  ⟨.statement, "", .yes, .no, "(47) Certificate of Non-Existence 7", [], (.fact "(47) Certificate of Non-Existence 7"), .nonoperative, 288088⟩,
  -- (48) Certificate of Dissolution 7 (49) Long Form with Officers 25 Certificates - Foreign Corporations
  ⟨.statement, "", .yes, .no, "(48) Certificate of Dissolution 7 (49) Long Form with Officers 25 Certificates - Foreign Corporations", [], (.fact "(48) Certificate of Dissolution 7 (49) Long Form with Officers 25 Certificates - Foreign Corporations"), .nonoperative, 288089⟩,
  -- (50) Certificate of Revocation $ 7
  ⟨.statement, "", .yes, .no, "(50) Certificate of Revocation $ 7", [], (.fact "(50) Certificate of Revocation $ 7"), .nonoperative, 288090⟩,
  -- (51) Certificate of Revocation and Requalification 12
  ⟨.statement, "", .yes, .no, "(51) Certificate of Revocation and Requalification 12", [], (.fact "(51) Certificate of Revocation and Requalification 12"), .nonoperative, 288091⟩,
  -- (52) Certificate of Revocation, Requalfication and Good Standing 20
  ⟨.statement, "", .yes, .no, "(52) Certificate of Revocation, Requalfication and Good Standing 20", [], (.fact "(52) Certificate of Revocation, Requalfication and Good Standing 20"), .nonoperative, 288092⟩,
  -- (53) Certificate of 1 Name Change, Revocation, and Requalification 20
  ⟨.statement, "", .yes, .no, "(53) Certificate of 1 Name Change, Revocation, and Requalification 20", [], (.fact "(53) Certificate of 1 Name Change, Revocation, and Requalification 20"), .nonoperative, 288093⟩,
  -- (54) Certificate of 2 Name Changes, Revocation, and Requalification 25
  ⟨.statement, "", .yes, .no, "(54) Certificate of 2 Name Changes, Revocation, and Requalification 25", [], (.fact "(54) Certificate of 2 Name Changes, Revocation, and Requalification 25"), .nonoperative, 288094⟩,
  -- (55) Certificate for Revocation, Requalification and 1 Name Change 20
  ⟨.statement, "", .yes, .no, "(55) Certificate for Revocation, Requalification and 1 Name Change 20", [], (.fact "(55) Certificate for Revocation, Requalification and 1 Name Change 20"), .nonoperative, 288095⟩,
  -- (56) Certificate for Revocation, Requalification and 2 Name Changes 25
  ⟨.statement, "", .yes, .no, "(56) Certificate for Revocation, Requalification and 2 Name Changes 25", [], (.fact "(56) Certificate for Revocation, Requalification and 2 Name Changes 25"), .nonoperative, 288096⟩,
  -- (57) Certificate for 1 Name Change, Revocation, and Requalification and 2 Name Changes 25 Limited Partnerships
  ⟨.statement, "", .yes, .no, "(57) Certificate for 1 Name Change, Revocation, and Requalification and 2 Name Changes 25 Limited Partnerships", [], (.fact "(57) Certificate for 1 Name Change, Revocation, and Requalification and 2 Name Changes 25 Limited Partnerships"), .nonoperative, 288097⟩,
  -- (58) Registration $ 200 (59) Amendment 100
  ⟨.statement, "", .yes, .no, "(58) Registration $ 200 (59) Amendment 100", [], (.fact "(58) Registration $ 200 (59) Amendment 100"), .nonoperative, 288098⟩,
  -- (60) Cancellation 100 (61) Registration - Foreign 200
  ⟨.statement, "", .yes, .no, "(60) Cancellation 100 (61) Registration - Foreign 200", [], (.fact "(60) Cancellation 100 (61) Registration - Foreign 200"), .nonoperative, 288099⟩,
  -- (62) Amendment, Withdrawal or Cancellation (Foreign) 100
  ⟨.statement, "", .yes, .no, "(62) Amendment, Withdrawal or Cancellation (Foreign) 100", [], (.fact "(62) Amendment, Withdrawal or Cancellation (Foreign) 100"), .nonoperative, 288100⟩,
  -- (63) Reservation of Name 15 Certificate of Limited Partnerships
  ⟨.statement, "", .yes, .no, "(63) Reservation of Name 15 Certificate of Limited Partnerships", [], (.fact "(63) Reservation of Name 15 Certificate of Limited Partnerships"), .nonoperative, 288101⟩,
  -- (64) Certificate of Foreign Registration $ 12
  ⟨.statement, "", .yes, .no, "(64) Certificate of Foreign Registration $ 12", [], (.fact "(64) Certificate of Foreign Registration $ 12"), .nonoperative, 288102⟩,
  -- (65) Long Form 20 (66) Legal Existence 7
  ⟨.statement, "", .yes, .no, "(65) Long Form 20 (66) Legal Existence 7", [], (.fact "(65) Long Form 20 (66) Legal Existence 7"), .nonoperative, 288103⟩,
  -- (67) Legal Existence with Partners 25
  ⟨.statement, "", .yes, .no, "(67) Legal Existence with Partners 25", [], (.fact "(67) Legal Existence with Partners 25"), .nonoperative, 288104⟩,
  -- (68) Legal Existence with Amendments 20
  ⟨.statement, "", .yes, .no, "(68) Legal Existence with Amendments 20", [], (.fact "(68) Legal Existence with Amendments 20"), .nonoperative, 288105⟩,
  -- (69) Special Certificates 25 Non-Profit Corporations
  ⟨.statement, "", .yes, .no, "(69) Special Certificates 25 Non-Profit Corporations", [], (.fact "(69) Special Certificates 25 Non-Profit Corporations"), .nonoperative, 288106⟩
]
def art16013p68 : Array Rule := #[
  -- (70) Articles of Organization $ 35
  ⟨.statement, "", .yes, .no, "(70) Articles of Organization $ 35", [], (.fact "(70) Articles of Organization $ 35"), .nonoperative, 288107⟩,
  -- (71) Restated Articles 35 (72) Merger/Consolidation 35
  ⟨.statement, "", .yes, .no, "(71) Restated Articles 35 (72) Merger/Consolidation 35", [], (.fact "(71) Restated Articles 35 (72) Merger/Consolidation 35"), .nonoperative, 288108⟩,
  -- (73) Revival 40 (74) Amendments 15
  ⟨.statement, "", .yes, .no, "(73) Revival 40 (74) Amendments 15", [], (.fact "(73) Revival 40 (74) Amendments 15"), .nonoperative, 288109⟩,
  -- (75) Annual Report 15 (76) Reservation of Names 15 Certificates of Voluntary Associations
  ⟨.statement, "", .yes, .no, "(75) Annual Report 15 (76) Reservation of Names 15 Certificates of Voluntary Associations", [], (.fact "(75) Annual Report 15 (76) Reservation of Names 15 Certificates of Voluntary Associations"), .nonoperative, 288110⟩,
  -- (77) Short Legal $ 12 (78) Good Standing 12
  ⟨.statement, "", .yes, .no, "(77) Short Legal $ 12 (78) Good Standing 12", [], (.fact "(77) Short Legal $ 12 (78) Good Standing 12"), .nonoperative, 288111⟩,
  -- (79) Long Legal (Up to 7 Entries) 20
  ⟨.statement, "", .yes, .no, "(79) Long Legal (Up to 7 Entries) 20", [], (.fact "(79) Long Legal (Up to 7 Entries) 20"), .nonoperative, 288112⟩,
  -- (80) Long Legal (Over 7 Entries) 30
  ⟨.statement, "", .yes, .no, "(80) Long Legal (Over 7 Entries) 30", [], (.fact "(80) Long Legal (Over 7 Entries) 30"), .nonoperative, 288113⟩,
  -- (81) Special Certificates 25 Commission Divisions
  ⟨.statement, "", .yes, .no, "(81) Special Certificates 25 Commission Divisions", [], (.fact "(81) Special Certificates 25 Commission Divisions"), .nonoperative, 288114⟩,
  -- (82) Notary Public Commission $60.00 every seven years
  ⟨.statement, "", .yes, .no, "(82) Notary Public Commission $60.00 every seven years", [], (.fact "(82) Notary Public Commission $60.00 every seven years"), .nonoperative, 288115⟩,
  -- (83) Certifications 6.00 per document
  ⟨.statement, "", .yes, .no, "(83) Certifications 6.00 per document", [], (.fact "(83) Certifications 6.00 per document"), .nonoperative, 288116⟩,
  -- (84) Issuance of Certificate of Standing for Domestic Corp.
  ⟨.statement, "", .yes, .no, "(84) Issuance of Certificate of Standing for Domestic Corp.", [], (.fact "(84) Issuance of Certificate of Standing for Domestic Corp."), .nonoperative, 288117⟩,
  -- 10.00 Lobbyist Division (85) Processing fee for electronically filed Lobbyist Registration fee $9.00
  ⟨.statement, "", .yes, .no, "10.00 Lobbyist Division (85) Processing fee for electronically filed Lobbyist Registration fee $9.00", [], (.fact "10.00 Lobbyist Division (85) Processing fee for electronically filed Lobbyist Registration fee $9.00"), .nonoperative, 288118⟩,
  -- (86) Processing fee for electronically filed Client Registration 9.00
  ⟨.statement, "", .yes, .no, "(86) Processing fee for electronically filed Client Registration 9.00", [], (.fact "(86) Processing fee for electronically filed Client Registration 9.00"), .nonoperative, 288119⟩,
  -- (87) Processing fee for paying late Reporting fees within ten days 15.00
  ⟨.statement, "", .yes, .no, "(87) Processing fee for paying late Reporting fees within ten days 15.00", [], (.fact "(87) Processing fee for paying late Reporting fees within ten days 15.00"), .nonoperative, 288120⟩,
  -- (88) Processing fee for paying late Reporting fees after ten days 20.00
  ⟨.statement, "", .yes, .no, "(88) Processing fee for paying late Reporting fees after ten days 20.00", [], (.fact "(88) Processing fee for paying late Reporting fees after ten days 20.00"), .nonoperative, 288121⟩,
  -- (89) Processing fee for electronically filed Lobbyist Entity Registration 45.00 980 Energy Facilities Siting Council
  ⟨.statement, "", .yes, .no, "(89) Processing fee for electronically filed Lobbyist Entity Registration 45.00 980 Energy Facilities Siting Council", [], (.fact "(89) Processing fee for electronically filed Lobbyist Entity Registration 45.00 980 Energy Facilities Siting Council"), .nonoperative, 288122⟩,
  -- (1) Facility Application Filing Fee Non-Utility Entities $10,000.
  ⟨.statement, "", .yes, .no, "(1) Facility Application Filing Fee Non-Utility Entities $10,000.", [], (.fact "(1) Facility Application Filing Fee Non-Utility Entities $10,000."), .nonoperative, 288123⟩,
  -- 990 Hazardous Waste Facility Site Safety Council
  ⟨.statement, "", .yes, .no, "990 Hazardous Waste Facility Site Safety Council", [], (.fact "990 Hazardous Waste Facility Site Safety Council"), .nonoperative, 288124⟩,
  -- (1) Developer Siting Fee: Payment Required Subsequent to Council Determina- Payment Tion of Adequacy Total Project Required with of Final Socio- Construction Notice of Economic Total CostIntent Filing*1 Appendix*2 Fee
  ⟨.statement, "", .yes, .no, "(1) Developer Siting Fee: Payment Required Subsequent to Council Determina- Payment Tion of Adequacy Total Project Required with of Final Socio- Construction Notice of Economic Total CostIntent Filing*1 Appendix*2 Fee", [], (.fact "(1) Developer Siting Fee: Payment Required Subsequent to Council Determina- Payment Tion of Adequacy Total Project Required with of Final Socio- Construction Notice of Economic Total CostIntent Filing*1 Appendix*2 Fee"), .nonoperative, 288125⟩,
  -- (a) Less than or equal to $1,000,000 $ 600 $ 5,400 $ 6,000
  ⟨.statement, "", .yes, .no, "(a) Less than or equal to $1,000,000 $ 600 $ 5,400 $ 6,000", [], (.fact "(a) Less than or equal to $1,000,000 $ 600 $ 5,400 $ 6,000"), .nonoperative, 288126⟩,
  -- (b) Greater than $1,000,000 but less than $25,000,000 5,000 45,000 50,000
  ⟨.statement, "", .yes, .no, "(b) Greater than $1,000,000 but less than $25,000,000 5,000 45,000 50,000", [⟨"Greater than $1,000,000",.gt,1000000,1,"dollar"⟩], (.fact "(b) Greater than $1,000,000 but less than $25,000,000 5,000 45,000 50,000"), .nonoperative, 288127⟩,
  -- (c) Greater than or equal to $25,000,000 10,000 90,000 100,000
  ⟨.statement, "", .yes, .no, "(c) Greater than or equal to $25,000,000 10,000 90,000 100,000", [], (.fact "(c) Greater than or equal to $25,000,000 10,000 90,000 100,000"), .nonoperative, 288128⟩,
  -- (d) Hazardous Waste 10,000 in 90,000 in 100,000 in Landfill representing addition to addition to addition to more than 20% payment re- above above of total project quired in amount. amount. construction cost.
  ⟨.statement, "", .yes, .no, "(d) Hazardous Waste 10,000 in 90,000 in 100,000 in Landfill representing addition to addition to addition to more than 20% payment re- above above of total project quired in amount. amount. construction cost.", [], (.fact "(d) Hazardous Waste 10,000 in 90,000 in 100,000 in Landfill representing addition to addition to addition to more than 20% payment re- above above of total project quired in amount. amount. construction cost."), .nonoperative, 288129⟩,
  -- (1)(a)(b) or (c). *1 The payment required with the filing of the Notice of Intent will be determined by the facility's initial estimated construction cost. *2 The payment required subsequent to the Council's determination of an Adequate Final Socio-Economic Appendix will be based on the facility's estimated construction cost incorporating the requirements imposed on its design by the negotiated siting agreement and by the draft facility permit issued by the Department of Environmental Protection pursuant to M.G.L. c. 21C, if such a draft permit has been issued.
  ⟨.procedure, "or (c). *1 The payment required with the filing of the Notice of Intent", (.fact "if such a draft permit has been issued"), .no, "be determined by the facility's initial estimated construction cost. *2 The payment required subsequent to the Council's determination of an Adequate Final Socio-Economic Appendix will be based on the facility's estimated construction cost incorporating the requirements imposed on its design by the negotiated siting agreement and by the draft facility permit issued by the Department of Environmental Protection pursuant to M.G.L. c. 21C", [], (.fact "be determined by the facility's initial estimated construction cost. *2 The payment required subsequent to the Council's determination of an Adequate Final Socio-Economic Appendix will be based on the facility's estimated construction cost incorporating the requirements imposed on its design by the negotiated siting agreement and by the draft facility permit issued by the Department of Environmental Protection pursuant to M.G.L. c. 21C"), .review, 288130⟩
]
def art16013 : Article := ⟨16013,"801 CMR 4.02",((((((art16013p0 ++ art16013p1) ++ (art16013p2 ++ art16013p3)) ++ ((art16013p4 ++ art16013p5) ++ (art16013p6 ++ art16013p7))) ++ (((art16013p8 ++ art16013p9) ++ (art16013p10 ++ art16013p11)) ++ ((art16013p12 ++ art16013p13) ++ (art16013p14 ++ (art16013p15 ++ art16013p16))))) ++ ((((art16013p17 ++ art16013p18) ++ (art16013p19 ++ art16013p20)) ++ ((art16013p21 ++ art16013p22) ++ (art16013p23 ++ art16013p24))) ++ (((art16013p25 ++ art16013p26) ++ (art16013p27 ++ art16013p28)) ++ ((art16013p29 ++ art16013p30) ++ (art16013p31 ++ (art16013p32 ++ art16013p33)))))) ++ (((((art16013p34 ++ art16013p35) ++ (art16013p36 ++ art16013p37)) ++ ((art16013p38 ++ art16013p39) ++ (art16013p40 ++ art16013p41))) ++ (((art16013p42 ++ art16013p43) ++ (art16013p44 ++ art16013p45)) ++ ((art16013p46 ++ art16013p47) ++ (art16013p48 ++ (art16013p49 ++ art16013p50))))) ++ ((((art16013p51 ++ art16013p52) ++ (art16013p53 ++ art16013p54)) ++ ((art16013p55 ++ art16013p56) ++ (art16013p57 ++ (art16013p58 ++ art16013p59)))) ++ (((art16013p60 ++ art16013p61) ++ (art16013p62 ++ art16013p63)) ++ ((art16013p64 ++ art16013p65) ++ (art16013p66 ++ (art16013p67 ++ art16013p68)))))))⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art16013]

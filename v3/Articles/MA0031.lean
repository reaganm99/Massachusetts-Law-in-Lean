import Bench
open MADepth
namespace MADepth.Library
set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

-- 105 CMR 150.020 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2741p0 : Array Rule := #[
  -- (Level III) and 150.310: Required Supporting Elements - Nursing Care Units.
  ⟨.inactive, "", .yes, .no, "(Level III) and 150.310: Required Supporting Elements - Nursing Care Units.", [], (.fact "(Level III) and 150.310: Required Supporting Elements - Nursing Care Units."), .withheld, 40633⟩,
  -- (3) A DSCU shall meet the requirements listed in 105 CMR 150.029(B) through (K) in addition to the requirements set forth in 105 CMR 150.017.
  ⟨.inactive, "", .yes, .no, "(3) A DSCU shall meet the requirements listed in 105 CMR 150.029(B) through (K) in addition to the requirements set forth in 105 CMR 150.017.", [], (.fact "(3) A DSCU shall meet the requirements listed in 105 CMR 150.029(B) through (K) in addition to the requirements set forth in 105 CMR 150.017."), .withheld, 40634⟩,
  -- (B) Access. The design of the DSCU shall not require visitors or staff to pass through the unit to reach other areas of the facility.
  ⟨.inactive, "", .yes, .no, "(B) Access. The design of the DSCU shall not require visitors or staff to pass through the unit to reach other areas of the facility.", [], (.fact "(B) Access. The design of the DSCU shall not require visitors or staff to pass through the unit to reach other areas of the facility."), .withheld, 40635⟩,
  -- (C) Outdoor Recreation Space. (1) A DSCU shall have secured outdoor space and walkways allowing residents to ambulate, with or without assistive devices such as wheelchairs or walkers, but that prevent undetected egress.
  ⟨.inactive, "", .yes, .no, "(C) Outdoor Recreation Space. (1) A DSCU shall have secured outdoor space and walkways allowing residents to ambulate, with or without assistive devices such as wheelchairs or walkers, but that prevent undetected egress.", [], (.fact "(C) Outdoor Recreation Space. (1) A DSCU shall have secured outdoor space and walkways allowing residents to ambulate, with or without assistive devices such as wheelchairs or walkers, but that prevent undetected egress."), .withheld, 40636⟩,
  -- (2) Such outdoor space and walkways shall be wheelchair accessible.
  ⟨.inactive, "", .yes, .no, "(2) Such outdoor space and walkways shall be wheelchair accessible.", [], (.fact "(2) Such outdoor space and walkways shall be wheelchair accessible."), .withheld, 40637⟩,
  -- (3) Residents shall have access to the secured outdoor space and walkways during reasonable times with supervision appropriate to each resident.
  ⟨.inactive, "", .yes, .no, "(3) Residents shall have access to the secured outdoor space and walkways during reasonable times with supervision appropriate to each resident.", [], (.fact "(3) Residents shall have access to the secured outdoor space and walkways during reasonable times with supervision appropriate to each resident."), .withheld, 40638⟩,
  -- (4) Outdoor recreation space shall have fencing or barriers that prevent injury and elopement.
  ⟨.inactive, "", .yes, .no, "(4) Outdoor recreation space shall have fencing or barriers that prevent injury and elopement.", [], (.fact "(4) Outdoor recreation space shall have fencing or barriers that prevent injury and elopement."), .withheld, 40639⟩,
  -- (D) Lighting. (1) The DSCU shall provide adequate and evenly distributed lighting that minimizes glare and shadows and is designed to meet the specific needs of the residents.
  ⟨.inactive, "", .yes, .no, "(D) Lighting. (1) The DSCU shall provide adequate and evenly distributed lighting that minimizes glare and shadows and is designed to meet the specific needs of the residents.", [], (.fact "(D) Lighting. (1) The DSCU shall provide adequate and evenly distributed lighting that minimizes glare and shadows and is designed to meet the specific needs of the residents."), .withheld, 40640⟩,
  -- (2) Artificial lighting shall meet the lighting requirements of the Guidelines for Design and Construction of Residential Health, Care and Support Facilities from the Facility Guidelines Institute.
  ⟨.inactive, "", .yes, .no, "(2) Artificial lighting shall meet the lighting requirements of the Guidelines for Design and Construction of Residential Health, Care and Support Facilities from the Facility Guidelines Institute.", [], (.fact "(2) Artificial lighting shall meet the lighting requirements of the Guidelines for Design and Construction of Residential Health, Care and Support Facilities from the Facility Guidelines Institute."), .withheld, 40641⟩,
  -- (E) Finishes. (1) Finishes shall include high visual contrasts between floors and walls and between doorways and walls in resident use areas.
  ⟨.inactive, "", .yes, .no, "(E) Finishes. (1) Finishes shall include high visual contrasts between floors and walls and between doorways and walls in resident use areas.", [], (.fact "(E) Finishes. (1) Finishes shall include high visual contrasts between floors and walls and between doorways and walls in resident use areas."), .withheld, 40642⟩,
  -- Except for fire exits, door and access ways not in resident use areas may be designed to minimize contrast to obscure or conceal areas the residents should not enter.
  ⟨.inactive, "", .yes, .no, "Except for fire exits, door and access ways not in resident use areas may be designed to minimize contrast to obscure or conceal areas the residents should not enter.", [], (.fact "Except for fire exits, door and access ways not in resident use areas may be designed to minimize contrast to obscure or conceal areas the residents should not enter."), .withheld, 40643⟩,
  -- (2) Floors, walls and ceilings shall be non-reflective to minimize glare.
  ⟨.inactive, "", .yes, .no, "(2) Floors, walls and ceilings shall be non-reflective to minimize glare.", [], (.fact "(2) Floors, walls and ceilings shall be non-reflective to minimize glare."), .withheld, 40644⟩,
  -- (3) Flooring shall not include contrasted visual patterns.
  ⟨.inactive, "", .yes, .no, "(3) Flooring shall not include contrasted visual patterns.", [], (.fact "(3) Flooring shall not include contrasted visual patterns."), .withheld, 40645⟩,
  -- (F) Resident Centered Environment.
  ⟨.inactive, "", .yes, .no, "(F) Resident Centered Environment.", [], (.fact "(F) Resident Centered Environment."), .withheld, 40646⟩,
  -- The DSCU shall promote a resident centered environment that includes the following:
  ⟨.inactive, "", .yes, .no, "The DSCU shall promote a resident centered environment that includes the following:", [], (.fact "The DSCU shall promote a resident centered environment that includes the following:"), .withheld, 40647⟩,
  -- (1) Freedom of movement within the DSCU for the residents including to common areas and to their personal spaces, including bedrooms, at all times;
  ⟨.inactive, "", .yes, .no, "(1) Freedom of movement within the DSCU for the residents including to common areas and to their personal spaces, including bedrooms, at all times;", [], (.fact "(1) Freedom of movement within the DSCU for the residents including to common areas and to their personal spaces, including bedrooms, at all times;"), .withheld, 40648⟩,
  -- (2) Assistive equipment that maximizes the independence of individual residents;
  ⟨.inactive, "", .yes, .no, "(2) Assistive equipment that maximizes the independence of individual residents;", [], (.fact "(2) Assistive equipment that maximizes the independence of individual residents;"), .withheld, 40649⟩,
  -- (3) Comfortable seating in the common use areas;
  ⟨.inactive, "", .yes, .no, "(3) Comfortable seating in the common use areas;", [], (.fact "(3) Comfortable seating in the common use areas;"), .withheld, 40650⟩,
  -- (4) Bedroom decoration and furnishings that include residents’ personal items based on the resident’s needs, preferences and appropriateness;
  ⟨.inactive, "", .yes, .no, "(4) Bedroom decoration and furnishings that include residents’ personal items based on the resident’s needs, preferences and appropriateness;", [], (.fact "(4) Bedroom decoration and furnishings that include residents’ personal items based on the resident’s needs, preferences and appropriateness;"), .withheld, 40651⟩,
  -- (5) In addition to the requirement of 105 CMR 150.015(F)(3), individual identification of each resident’s bedroom based on the resident’s cognitive level to assist residents in locating their bedrooms, and to permit them to differentiate their bedroom from the bedrooms of other residents;
  ⟨.inactive, "", .yes, .no, "(5) In addition to the requirement of 105 CMR 150.015(F)(3), individual identification of each resident’s bedroom based on the resident’s cognitive level to assist residents in locating their bedrooms, and to permit them to differentiate their bedroom from the bedrooms of other residents;", [], (.fact "(5) In addition to the requirement of 105 CMR 150.015(F)(3), individual identification of each resident’s bedroom based on the resident’s cognitive level to assist residents in locating their bedrooms, and to permit them to differentiate their bedroom from the bedrooms of other residents;"), .withheld, 40652⟩,
  -- and (6) Corridors and passageways through common-use areas kept free of objects that may cause falls, or obstruct passage by physically impaired individuals.
  ⟨.inactive, "", .yes, .no, "and (6) Corridors and passageways through common-use areas kept free of objects that may cause falls, or obstruct passage by physically impaired individuals.", [], (.fact "and (6) Corridors and passageways through common-use areas kept free of objects that may cause falls, or obstruct passage by physically impaired individuals."), .withheld, 40653⟩,
  -- (G) Noise Control. (1) The DSCU shall have acoustical ceilings in corridors, dining areas and activity areas to reduce noise levels.
  ⟨.inactive, "", .yes, .no, "(G) Noise Control. (1) The DSCU shall have acoustical ceilings in corridors, dining areas and activity areas to reduce noise levels.", [], (.fact "(G) Noise Control. (1) The DSCU shall have acoustical ceilings in corridors, dining areas and activity areas to reduce noise levels."), .withheld, 40654⟩,
  -- (2) No overhead paging system shall be used in the DSCU except in the case of an emergency.
  ⟨.inactive, "", .yes, .no, "(2) No overhead paging system shall be used in the DSCU except in the case of an emergency.", [], (.fact "(2) No overhead paging system shall be used in the DSCU except in the case of an emergency."), .withheld, 40655⟩,
  -- (3) The sound signal for the nurses call system shall be adjustable so as to minimize disruption of residents and resident activities.
  ⟨.inactive, "", .yes, .no, "(3) The sound signal for the nurses call system shall be adjustable so as to minimize disruption of residents and resident activities.", [], (.fact "(3) The sound signal for the nurses call system shall be adjustable so as to minimize disruption of residents and resident activities."), .withheld, 40656⟩
]
def art2741p1 : Array Rule := #[
  -- (H) Egress Control. (1) The facility shall develop policies and procedures to ensure the safety of residents who may wander.
  ⟨.inactive, "", .yes, .no, "(H) Egress Control. (1) The facility shall develop policies and procedures to ensure the safety of residents who may wander.", [], (.fact "(H) Egress Control. (1) The facility shall develop policies and procedures to ensure the safety of residents who may wander."), .withheld, 40657⟩,
  -- The procedures shall include actions to be taken to prevent elopement and actions in case a resident elopes.
  ⟨.inactive, "", .yes, .no, "The procedures shall include actions to be taken to prevent elopement and actions in case a resident elopes.", [], (.fact "The procedures shall include actions to be taken to prevent elopement and actions in case a resident elopes."), .withheld, 40658⟩,
  -- (2) Locking devices shall be used on exit doors, as approved by the local building inspector and fire department having jurisdiction over the facility.
  ⟨.inactive, "", .yes, .no, "(2) Locking devices shall be used on exit doors, as approved by the local building inspector and fire department having jurisdiction over the facility.", [], (.fact "(2) Locking devices shall be used on exit doors, as approved by the local building inspector and fire department having jurisdiction over the facility."), .withheld, 40659⟩,
  -- The locking devices shall be electronic and release when the following occurs:
  ⟨.inactive, "", .yes, .no, "The locking devices shall be electronic and release when the following occurs:", [], (.fact "The locking devices shall be electronic and release when the following occurs:"), .withheld, 40660⟩,
  -- (a) activation of the fire alarm or sprinkler system;
  ⟨.inactive, "", .yes, .no, "(a) activation of the fire alarm or sprinkler system;", [], (.fact "(a) activation of the fire alarm or sprinkler system;"), .withheld, 40661⟩,
  -- (b) loss of electrical power; or (c) use of a keypad located at each locked door for routine staff access.
  ⟨.inactive, "", .yes, .no, "(b) loss of electrical power; or (c) use of a keypad located at each locked door for routine staff access.", [], (.fact "(b) loss of electrical power; or (c) use of a keypad located at each locked door for routine staff access."), .withheld, 40662⟩,
  -- The electronic locking devices shall be connected to the emergency power circuits.
  ⟨.inactive, "", .yes, .no, "The electronic locking devices shall be connected to the emergency power circuits.", [], (.fact "The electronic locking devices shall be connected to the emergency power circuits."), .withheld, 40663⟩,
  -- (3) If the DSCU uses keypads to lock and unlock exits, then directions for their operation shall be posted on the outside of the door to allow individuals access to the unit.
  ⟨.inactive, "", .yes, .no, "(3) If the DSCU uses keypads to lock and unlock exits, then directions for their operation shall be posted on the outside of the door to allow individuals access to the unit.", [], (.fact "(3) If the DSCU uses keypads to lock and unlock exits, then directions for their operation shall be posted on the outside of the door to allow individuals access to the unit."), .withheld, 40664⟩,
  -- However, if the DSCU is the entire nursing home, then directions for the operation of the locks need not be posted on the outside of the door.
  ⟨.inactive, "", .yes, .no, "However, if the DSCU is the entire nursing home, then directions for the operation of the locks need not be posted on the outside of the door.", [], (.fact "However, if the DSCU is the entire nursing home, then directions for the operation of the locks need not be posted on the outside of the door."), .withheld, 40665⟩,
  -- The DSCUs shall not have entrance and exit doors that are closed with non-electronic keyed locks, nor shall a door with a keyed lock be placed between a resident and the exit.
  ⟨.inactive, "", .yes, .no, "The DSCUs shall not have entrance and exit doors that are closed with non-electronic keyed locks, nor shall a door with a keyed lock be placed between a resident and the exit.", [], (.fact "The DSCUs shall not have entrance and exit doors that are closed with non-electronic keyed locks, nor shall a door with a keyed lock be placed between a resident and the exit."), .withheld, 40666⟩,
  -- (I) Safety. (1) Windows shall be operable and equipped with secure locks under the control of the DSCU staff.
  ⟨.inactive, "", .yes, .no, "(I) Safety. (1) Windows shall be operable and equipped with secure locks under the control of the DSCU staff.", [], (.fact "(I) Safety. (1) Windows shall be operable and equipped with secure locks under the control of the DSCU staff."), .withheld, 40667⟩,
  -- (2) In conjunction with locked windows, the DSCU shall be equipped with a cooling system capable of maintaining a maximum temperature of 75EF throughout resident areas at all times at summer design temperatures.
  ⟨.inactive, "", .yes, .no, "(2) In conjunction with locked windows, the DSCU shall be equipped with a cooling system capable of maintaining a maximum temperature of 75EF throughout resident areas at all times at summer design temperatures.", [], (.fact "(2) In conjunction with locked windows, the DSCU shall be equipped with a cooling system capable of maintaining a maximum temperature of 75EF throughout resident areas at all times at summer design temperatures."), .withheld, 40668⟩,
  -- Temperatures must be maintained at a level that ensures the comfort and health of residents.
  ⟨.inactive, "", .yes, .no, "Temperatures must be maintained at a level that ensures the comfort and health of residents.", [], (.fact "Temperatures must be maintained at a level that ensures the comfort and health of residents."), .withheld, 40669⟩,
  -- (J) Common Space. A multipurpose room or rooms for dining, group and individual activities, and family visits comply with the following licensure requirements for common space shall be included in the DSCU.
  ⟨.inactive, "", .yes, .no, "(J) Common Space. A multipurpose room or rooms for dining, group and individual activities, and family visits comply with the following licensure requirements for common space shall be included in the DSCU.", [], (.fact "(J) Common Space. A multipurpose room or rooms for dining, group and individual activities, and family visits comply with the following licensure requirements for common space shall be included in the DSCU."), .withheld, 40670⟩,
  -- The floor areas of this multipurpose room or rooms shall accommodate the licensure requirements of at least ten square feet per bed for dining per 105 CMR 150.570: Central Dining, at least eight square feet per bed for group activities per 105 CMR 150.510: General and Special Activity Areas and at least nine square feet per bed for day room per 105 CMR 150.360: Activity Area — Nursing Care Units, for a total of at least 27-square feet per bed.
  ⟨.inactive, "", .yes, .no, "The floor areas of this multipurpose room or rooms shall accommodate the licensure requirements of at least ten square feet per bed for dining per 105 CMR 150.570: Central Dining, at least eight square feet per bed for group activities per 105 CMR 150.510: General and Special Activity Areas and at least nine square feet per bed for day room per 105 CMR 150.360: Activity Area — Nursing Care Units, for a total of at least 27-square feet per bed.", [], (.fact "The floor areas of this multipurpose room or rooms shall accommodate the licensure requirements of at least ten square feet per bed for dining per 105 CMR 150.570: Central Dining, at least eight square feet per bed for group activities per 105 CMR 150.510: General and Special Activity Areas and at least nine square feet per bed for day room per 105 CMR 150.360: Activity Area — Nursing Care Units, for a total of at least 27-square feet per bed."), .withheld, 40671⟩,
  -- (K) Implementation. A facility may request additional time to implement physical plant modifications necessary to meet the requirements of 105 CMR 150.029 pursuant to Department guidelines.
  ⟨.inactive, "", .yes, .no, "(K) Implementation. A facility may request additional time to implement physical plant modifications necessary to meet the requirements of 105 CMR 150.029 pursuant to Department guidelines.", [], (.fact "(K) Implementation. A facility may request additional time to implement physical plant modifications necessary to meet the requirements of 105 CMR 150.029 pursuant to Department guidelines."), .withheld, 40672⟩
]
def art2741 : Article := ⟨2741,"105 CMR 150.020",(art2741p0 ++ art2741p1)⟩

-- 105 CMR 150.021 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2742p0 : Array Rule := #[
  -- (A) In Level IV facilities with Community Support Residents, the Support Services Coordinator must develop a Support Services Plan.
  ⟨.duty, "In Level IV facilities with Community Support Residents, the Support Services Coordinator", .yes, .no, "develop a Support Services Plan", [], (.fact "develop a Support Services Plan"), .draft, 40673⟩,
  -- The plan shall be written as soon as possible but no later than two weeks after admission for new resident admissions and as soon as possible for Community Support Residents alreadyresidingin a facility.
  ⟨.duty, "The plan", .yes, .no, "be written as soon as possible but no later than two weeks after admission for new resident admissions and as soon as possible for Community Support Residents alreadyresidingin a facility", [⟨"no later than two weeks",.le,2,1,"week"⟩], (.fact "be written as soon as possible but no later than two weeks after admission for new resident admissions and as soon as possible for Community Support Residents alreadyresidingin a facility"), .review, 40674⟩,
  -- The Support Plan must describe the service needs of the resident, including those service needs specified in his or her Mental Health Treatment Plan.
  ⟨.duty, "The Support Plan", .yes, .no, "describe the service needs of the resident, including those service needs specified in his or her Mental Health Treatment Plan", [], (.fact "describe the service needs of the resident, including those service needs specified in his or her Mental Health Treatment Plan"), .review, 40675⟩,
  -- The Support Plan must be developed by the Community Support Resident and the Support Services Coordinator, in consultation with the resident’s social worker, physician, psychiatrist, and other staff.
  ⟨.duty, "The Support Plan", .yes, .no, "be developed by the Community Support Resident and the Support Services Coordinator, in consultation with the resident’s social worker, physician, psychiatrist, and other staff", [], (.fact "be developed by the Community Support Resident and the Support Services Coordinator, in consultation with the resident’s social worker, physician, psychiatrist, and other staff"), .review, 40676⟩,
  -- (1) Each plan must include, but is not limited to, the following:
  ⟨.duty, "Each plan", .yes, .no, "include, but is not limited to, the following", [], (.fact "include, but is not limited to, the following"), .review, 40677⟩,
  -- (a) A narrative statement describing the resident’s service needs.
  ⟨.statement, "", .yes, .no, "(a) A narrative statement describing the resident’s service needs.", [], (.fact "(a) A narrative statement describing the resident’s service needs."), .nonoperative, 40678⟩,
  -- These needs must include those specified in the mental health treatment plan.
  ⟨.duty, "These needs", .yes, .no, "include those specified in the mental health treatment plan", [], (.fact "include those specified in the mental health treatment plan"), .draft, 40679⟩,
  -- It should also include service needs consistent with the mental health treatment plan but are not mental health needs, such as other health needs, educational or vocational needs, and recreational or socialization needs.
  ⟨.procedure, "It", .yes, .no, "also include service needs consistent with the mental health treatment plan but are not mental health needs, such as other health needs, educational or vocational needs, and recreational or socialization needs", [], (.fact "also include service needs consistent with the mental health treatment plan but are not mental health needs, such as other health needs, educational or vocational needs, and recreational or socialization needs"), .review, 40680⟩,
  -- (b) Within each area of specified need, goals and objectives, as well as time frames for the beginning of services and the achievement of objectives should be developed.
  ⟨.procedure, "goals and objectives, as well as time frames for the beginning of services and the achievement of objectives", (.fact "Within each area of specified need"), .no, "be developed", [], (.fact "be developed"), .review, 40681⟩,
  -- (2) Each plan should be reviewed 30 days after it is first developed, and every 90 days thereafter.
  ⟨.procedure, "Each plan", .yes, .no, "be reviewed 30 days after it is first developed, and every 90 days thereafter", [], (.fact "be reviewed 30 days after it is first developed, and every 90 days thereafter"), .review, 40682⟩,
  -- At the time of the plan review, goals and objectives should be evaluated, and revised as needed.
  ⟨.procedure, "At the time of the plan review, goals and objectives", .yes, .no, "be evaluated, and revised as needed", [], (.fact "be evaluated, and revised as needed"), .review, 40683⟩,
  -- If objectives have not been met, new strategies mayneed to be developed.
  ⟨.statement, "", .yes, .no, "If objectives have not been met, new strategies mayneed to be developed.", [], (.fact "If objectives have not been met, new strategies mayneed to be developed."), .nonoperative, 40684⟩,
  -- The plan should be adjusted at any time a significant change is made in the resident’s mental health plan that affects the service needs specified in the Support Plan, or requires new service needs to be met.
  ⟨.procedure, "The plan", .yes, .no, "be adjusted at any time a significant change is made in the resident’s mental health plan that affects the service needs specified in the Support Plan, or requires new service needs to be met", [], (.fact "be adjusted at any time a significant change is made in the resident’s mental health plan that affects the service needs specified in the Support Plan, or requires new service needs to be met"), .review, 40685⟩,
  -- The Coordinator, in consultation with the social worker may revise the Support Plan as often as the Coordinator feels it is inadequate.
  ⟨.permission, "The Coordinator, in consultation with the social worker", .yes, .no, "revise the Support Plan as often as the Coordinator feels it is inadequate", [], (.fact "revise the Support Plan as often as the Coordinator feels it is inadequate"), .draft, 40686⟩,
  -- (3) No support services plan may be implemented without the written consent of the resident or the resident’s guardian.
  ⟨.ban, "support services plan", .yes, .no, "be implemented without the written consent of the resident or the resident’s guardian", [], (.fact "be implemented without the written consent of the resident or the resident’s guardian"), .review, 40687⟩,
  -- (4) If a support services plan is declined by a resident the attending Support Services Coordinator, in consultation with the resident’s psychiatrist and physician, shall make all efforts to meet with the resident to determine how a plan might be developed and/or modified in order to accommodate the resident’s objections, concerns, and suggestions.
  ⟨.duty, "in consultation with the resident’s psychiatrist and physician", (.fact "If a support services plan is declined by a resident the attending Support Services Coordinator"), .no, "make all efforts to meet with the resident to determine how a plan might be developed and/or modified in order to accommodate the resident’s objections, concerns, and suggestions", [], (.fact "make all efforts to meet with the resident to determine how a plan might be developed and/or modified in order to accommodate the resident’s objections, concerns, and suggestions"), .review, 40688⟩,
  -- Reasons for partial or total rejection of the plan must be noted in the resident’s record.
  ⟨.duty, "Reasons for partial or total rejection of the plan", .yes, .no, "be noted in the resident’s record", [], (.fact "be noted in the resident’s record"), .review, 40689⟩,
  -- (B) Support Services Coordinator. All Level IV facilities with Community Support Residents shall employ a Support Services Coordinator.
  ⟨.duty, "Support Services Coordinator. All Level IV facilities with Community Support Residents", .yes, .no, "employ a Support Services Coordinator", [], (.fact "employ a Support Services Coordinator"), .review, 40690⟩,
  -- The Coordinator is responsible for arranging and coordinating Support Services.
  ⟨.statement, "", .yes, .no, "The Coordinator is responsible for arranging and coordinating Support Services.", [], (.fact "The Coordinator is responsible for arranging and coordinating Support Services."), .nonoperative, 40691⟩,
  -- Support Services is a term applied to a variety of services including health and mental health visits, educational and vocational services, as well as recreational services which are intended to enhance the psychosocial and physical functioning of Community Support Residents.
  ⟨.statement, "", .yes, .no, "Support Services is a term applied to a variety of services including health and mental health visits, educational and vocational services, as well as recreational services which are intended to enhance the psychosocial and physical functioning of Community Support Residents.", [], (.fact "Support Services is a term applied to a variety of services including health and mental health visits, educational and vocational services, as well as recreational services which are intended to enhance the psychosocial and physical functioning of Community Support Residents."), .nonoperative, 40692⟩,
  -- Some of these services will be specified in the resident’s Mental Health Treatment Plan.
  ⟨.procedure, "Some of these services", .yes, .no, "be specified in the resident’s Mental Health Treatment Plan", [], (.fact "be specified in the resident’s Mental Health Treatment Plan"), .review, 40693⟩,
  -- Others can be identified by the resident, the Coordinator or other staff.
  ⟨.statement, "", .yes, .no, "Others can be identified by the resident, the Coordinator or other staff.", [], (.fact "Others can be identified by the resident, the Coordinator or other staff."), .nonoperative, 40694⟩,
  -- The Coordinator is responsible for ensuring all of the services received by a Community Support Resident either within the facility or in the community, are consistent with the Mental Health and Support Services plans.
  ⟨.statement, "", .yes, .no, "The Coordinator is responsible for ensuring all of the services received by a Community Support Resident either within the facility or in the community, are consistent with the Mental Health and Support Services plans.", [], (.fact "The Coordinator is responsible for ensuring all of the services received by a Community Support Resident either within the facility or in the community, are consistent with the Mental Health and Support Services plans."), .nonoperative, 40695⟩,
  -- When questions or conflicts arise among the various staff and consultants involved with these residents, it is the responsibility of the Coordinator to arrange and facilitate communication among the others.
  ⟨.statement, "", .yes, .no, "When questions or conflicts arise among the various staff and consultants involved with these residents, it is the responsibility of the Coordinator to arrange and facilitate communication among the others.", [], (.fact "When questions or conflicts arise among the various staff and consultants involved with these residents, it is the responsibility of the Coordinator to arrange and facilitate communication among the others."), .nonoperative, 40696⟩
]
def art2742p1 : Array Rule := #[
  -- This may involve arranging meetings among facility staff, referring agency staff, consultant staff or others.
  ⟨.permission, "This", .yes, .no, "involve arranging meetings among facility staff, referring agency staff, consultant staff or others", [], (.fact "involve arranging meetings among facility staff, referring agency staff, consultant staff or others"), .review, 40697⟩,
  -- It is the role of the Coordinator to minimize duplication of service, and to ensure the Mental Health Plan required by these regulations is the focus of a consistent and well organized care plan.
  ⟨.statement, "", .yes, .no, "It is the role of the Coordinator to minimize duplication of service, and to ensure the Mental Health Plan required by these regulations is the focus of a consistent and well organized care plan.", [], (.fact "It is the role of the Coordinator to minimize duplication of service, and to ensure the Mental Health Plan required by these regulations is the focus of a consistent and well organized care plan."), .nonoperative, 40698⟩,
  -- The Coordinator should meet regularly with Community Support Residents as well as with the social worker and other facility staff.
  ⟨.procedure, "The Coordinator", .yes, .no, "meet regularly with Community Support Residents as well as with the social worker and other facility staff", [], (.fact "meet regularly with Community Support Residents as well as with the social worker and other facility staff"), .review, 40699⟩,
  -- The Coordinator may also wish to visit other agencies and staff to facilitate linkage and coordination.
  ⟨.permission, "The Coordinator", .yes, .no, "also wish to visit other agencies and staff to facilitate linkage and coordination", [], (.fact "also wish to visit other agencies and staff to facilitate linkage and coordination"), .review, 40700⟩,
  -- Minimum Support Services Coordinator Personnel Requirements:
  ⟨.statement, "", .yes, .no, "Minimum Support Services Coordinator Personnel Requirements:", [], (.fact "Minimum Support Services Coordinator Personnel Requirements:"), .nonoperative, 40701⟩,
  -- (1) Two hours of Support Services shall be provided to each Community Support Resident per week (One full time equivalent per 20 Community Support Residents).
  ⟨.duty, "Two hours of Support Services", .yes, .no, "be provided to each Community Support Resident per week (One full time equivalent per 20 Community Support Residents)", [], (.fact "be provided to each Community Support Resident per week (One full time equivalent per 20 Community Support Residents)"), .review, 40702⟩,
  -- (2) In the event a facility experiences a change in the number of Community Support Residents by five residents more or less, the facility must notify the Department of Public Health to discuss the need for a change in staffing.
  ⟨.duty, "In the event a facility experiences a change in the number of Community Support Residents by five residents more or less, the facility", .yes, .no, "notify the Department of Public Health to discuss the need for a change in staffing", [], (.fact "notify the Department of Public Health to discuss the need for a change in staffing"), .draft, 40703⟩,
  -- (3) The Support Services Coordinator shall receive clinical supervision from the social worker, and shall meet at least monthly, preferably weekly, with the social worker to discuss the resident’s care plans.
  ⟨.duty, "The Support Services Coordinator", .yes, .no, "receive clinical supervision from the social worker, and shall meet at least monthly, preferably weekly, with the social worker to discuss the resident’s care plans", [], (.both (.fact "receive clinical supervision from the social worker,") (.fact "meet at least monthly, preferably weekly, with the social worker to discuss the resident’s care plans")), .review, 40704⟩,
  -- (4) The Support Services Coordinator shall, prior to employment by a Community Support Facility, possess a BA or BS degree in a human services field of study such as Psychology, Nursing or Social Work, have documented evidence of having received appropriate training in the psychosocial problems and needs of Community Support Residents, have knowledge of the Support Services available to Community Support Residents, and have adequate training, as determined by the Department, in the effects and side effects of those drug therapies prescribed for Community Support Residents.
  ⟨.duty, "The Support Services Coordinator", .yes, .no, "prior to employment by a Community Support Facility, possess a BA or BS degree in a human services field of study such as Psychology, Nursing or Social Work, have documented evidence of having received appropriate training in the psychosocial problems and needs of Community Support Residents, have knowledge of the Support Services available to Community Support Residents, and have adequate training, as determined by the Department, in the effects and side effects of those drug therapies prescribed for Community Support Residents", [], (.fact "prior to employment by a Community Support Facility, possess a BA or BS degree in a human services field of study such as Psychology, Nursing or Social Work, have documented evidence of having received appropriate training in the psychosocial problems and needs of Community Support Residents, have knowledge of the Support Services available to Community Support Residents, and have adequate training, as determined by the Department, in the effects and side effects of those drug therapies prescribed for Community Support Residents"), .review, 40705⟩,
  -- (5) Duties of the Support Services Coordinator shall be restricted to the day shift.
  ⟨.duty, "Duties of the Support Services Coordinator", .yes, .no, "be restricted to the day shift", [], (.fact "be restricted to the day shift"), .review, 40706⟩
]
def art2742 : Article := ⟨2742,"105 CMR 150.021",(art2742p0 ++ art2742p1)⟩

-- 105 CMR 150.022 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2743p0 : Array Rule := #[
  -- 105 CMR 150.022 through 105.029 set forth the minimum dementia staff training requirements for all nursing homes, and set forth the minimum standards with which a Dementia Special Care Unit (DSCU) must comply, and apply only to Level I, II and III facilities licensed under 105 CMR 150.000.
  ⟨.duty, "105 CMR 150.022 through 105.029 set forth the minimum dementia staff training requirements for all nursing homes, and set forth the minimum standards with", (.fact "which a Dementia Special Care Unit (DSCU)"), .no, "comply, and apply only to Level I, II and III facilities licensed under 105 CMR 150.000", [], (.fact "comply, and apply only to Level I, II and III facilities licensed under 105 CMR 150.000"), .review, 40707⟩
]
def art2743 : Article := ⟨2743,"105 CMR 150.022",art2743p0⟩

-- 105 CMR 150.023 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2744p0 : Array Rule := #[
  -- The following definitions shall apply to 105 CMR 150.022 through 150.029: Dementia Special Care Unit (DSCU) means a facility licensed pursuant to 105 CMR 150.000, or a unit thereof, that uses any word, term, phrase, or image, or suggests in any way, that it is capable of providing specialized care for residents with dementia, which must comply with 150.022 through 150.029.
  ⟨.construction, "The following definitions", .yes, .no, "apply to 105 CMR 150.022 through 150.029: Dementia Special Care Unit (DSCU) means a facility licensed pursuant to 105 CMR 150.000, or a unit thereof, that uses any word, term, phrase, or image, or suggests in any way, that it is capable of providing specialized care for residents with dementia, which must comply with 150.022 through 150.029", [], (.fact "apply to 105 CMR 150.022 through 150.029: Dementia Special Care Unit (DSCU) means a facility licensed pursuant to 105 CMR 150.000, or a unit thereof, that uses any word, term, phrase, or image, or suggests in any way, that it is capable of providing specialized care for residents with dementia, which must comply with 150.022 through 150.029"), .review, 40708⟩,
  -- The purpose of a DSCU is to care for residents with dementia in the long term.
  ⟨.purpose, "The", .yes, .no, "a DSCU is to care for residents with dementia in the long term", [], (.fact "a DSCU is to care for residents with dementia in the long term"), .review, 40709⟩,
  -- Dementia Special Care Unit Standards means those requirements in 105 CMR 150.022 through 150.029.
  ⟨.definition, "Dementia Special Care Unit Standards", .yes, .no, "those requirements in 105 CMR 150.022 through 150.029", [], (.fact "those requirements in 105 CMR 150.022 through 150.029"), .review, 40710⟩,
  -- Direct Care means any service, whether clinical or not, provided directly to a resident.
  ⟨.definition, "Direct Care", .yes, .no, "any service, whether clinical or not, provided directly to a resident", [], (.fact "any service, whether clinical or not, provided directly to a resident"), .review, 40711⟩,
  -- Evaluation means a determination by the facility that the individual is competent to provide direct care to residents based on the individual’s demonstration of competency in the applicable skills and techniques.
  ⟨.definition, "Evaluation", .yes, .no, "a determination by the facility that the individual is competent to provide direct care to residents based on the individual’s demonstration of competency in the applicable skills and techniques", [], (.fact "a determination by the facility that the individual is competent to provide direct care to residents based on the individual’s demonstration of competency in the applicable skills and techniques"), .review, 40712⟩,
  -- Reasonable Timemeans during the individual resident’s normal waking hours, and absent severe weather conditions.
  ⟨.statement, "", .yes, .no, "Reasonable Timemeans during the individual resident’s normal waking hours, and absent severe weather conditions.", [], (.fact "Reasonable Timemeans during the individual resident’s normal waking hours, and absent severe weather conditions."), .nonoperative, 40713⟩,
  -- Relevant Staff Members means direct care workers, therapeutic activitydirectors and supervisors of direct care workers.
  ⟨.definition, "Relevant Staff Members", .yes, .no, "direct care workers, therapeutic activitydirectors and supervisors of direct care workers", [], (.fact "direct care workers, therapeutic activitydirectors and supervisors of direct care workers"), .review, 40714⟩,
  -- Resident Areasmeans residents’ rooms, common rooms, dining rooms, activities rooms, and any other indoor space meant for resident use.
  ⟨.statement, "", .yes, .no, "Resident Areasmeans residents’ rooms, common rooms, dining rooms, activities rooms, and any other indoor space meant for resident use.", [], (.fact "Resident Areasmeans residents’ rooms, common rooms, dining rooms, activities rooms, and any other indoor space meant for resident use."), .nonoperative, 40715⟩
]
def art2744 : Article := ⟨2744,"105 CMR 150.023",art2744p0⟩

-- 105 CMR 150.024 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2745p0 : Array Rule := #[
  -- (A) The training requirements listed in 105 CMR 150.024 shall supplement training requirements set forth in 105 CMR 150.000 and must be completed in addition to those training requirements.
  ⟨.duty, "The training requirements listed in 105 CMR 150.024", .yes, .no, "supplement training requirements set forth in 105 CMR 150.000 and must be completed in addition to those training requirements", [], (.both (.fact "supplement training requirements set forth in 105 CMR 150.000") (.fact "be completed in addition to those training requirements")), .review, 40716⟩,
  -- (B) Each facility must maintain written documentation that all relevant staff members have met the required training standards set forth in 105 CMR 150.025.
  ⟨.duty, "Each facility", .yes, .no, "maintain written documentation that all relevant staff members have met the required training standards set forth in 105 CMR 150.025", [], (.fact "maintain written documentation that all relevant staff members have met the required training standards set forth in 105 CMR 150.025"), .review, 40717⟩,
  -- (1) Prior to being released from the orientation process (providing care without the supervision of a preceptor), all relevant staff members shall receive a minimum of eight hours of initial training.
  ⟨.duty, "Prior to being released from the orientation process (providing care without the supervision of a preceptor), all relevant staff members", .yes, .no, "receive a minimum of eight hours of initial training", [], (.fact "receive a minimum of eight hours of initial training"), .review, 40718⟩,
  -- After initial training is completed and documented, a staff member does not have to receive initial training if he or she changes jobs or begins working in another long-term care facility unless the individual has a lapse in employment in long term care for 24 consecutive months or more.
  ⟨.statement, "", .yes, .no, "After initial training is completed and documented, a staff member does not have to receive initial training if he or she changes jobs or begins working in another long-term care facility unless the individual has a lapse in employment in long term care for 24 consecutive months or more.", [], (.fact "After initial training is completed and documented, a staff member does not have to receive initial training if he or she changes jobs or begins working in another long-term care facility unless the individual has a lapse in employment in long term care for 24 consecutive months or more."), .nonoperative, 40719⟩,
  -- (2) All relevant staff members providing care in a facility, whether or not care is provided to residents in a DSCU, shall receive a minimum of four hours of ongoing training each calendar year.
  ⟨.duty, "All relevant staff members providing care in a facility, whether or not care is provided to residents in a DSCU", .yes, .no, "receive a minimum of four hours of ongoing training each calendar year", [], (.fact "receive a minimum of four hours of ongoing training each calendar year"), .draft, 40720⟩,
  -- (3) A relevant staff member does not need to receive ongoing training in the same calendar year he or she receives eight hours of initial training as required by 105 CMR 150.025.
  ⟨.statement, "", .yes, .no, "(3) A relevant staff member does not need to receive ongoing training in the same calendar year he or she receives eight hours of initial training as required by 105 CMR 150.025.", [], (.fact "(3) A relevant staff member does not need to receive ongoing training in the same calendar year he or she receives eight hours of initial training as required by 105 CMR 150.025."), .nonoperative, 40721⟩,
  -- (4) Each facilityshall appropriatelytrain its volunteers for the tasks theywill be performing.
  ⟨.statement, "", .yes, .no, "(4) Each facilityshall appropriatelytrain its volunteers for the tasks theywill be performing.", [], (.fact "(4) Each facilityshall appropriatelytrain its volunteers for the tasks theywill be performing."), .nonoperative, 40722⟩,
  -- (C) The DSCU and the facility shall maintain documentation of staff training, which shall be available for the Department’s review.
  ⟨.duty, "The DSCU and the facility", .yes, .no, "maintain documentation of staff training, which shall be available for the Department’s review", [], (.fact "maintain documentation of staff training, which shall be available for the Department’s review"), .review, 40723⟩,
  -- (D) If a facility hires a relevant staff member who received the training as specified in 105 CMR 150.024 at a different location, and the relevant staff member has not had a lapse in employment in long term care for 24 consecutive months or more, the facility must:
  ⟨.duty, "and the relevant staff member has not had a lapse in employment in long term care for 24 consecutive months or more, the facility", (.fact "If a facility hires a relevant staff member who received the training as specified in 105 CMR 150.024 at a different location"), .no, "(D) If a facility hires a relevant staff member who received the training as specified in 105 CMR 150.024 at a different location, and the relevant staff member has not had a lapse in employment in long term care for 24 consecutive months or more, the facility must:", [], (.fact "(D) If a facility hires a relevant staff member who received the training as specified in 105 CMR 150.024 at a different location, and the relevant staff member has not had a lapse in employment in long term care for 24 consecutive months or more, the facility must:"), .review, 40724⟩,
  -- (1) Obtain documentation from the employee’s former employer certifying the employee received the required training and passed the evaluation;
  ⟨.statement, "", .yes, .no, "(1) Obtain documentation from the employee’s former employer certifying the employee received the required training and passed the evaluation;", [], (.fact "(1) Obtain documentation from the employee’s former employer certifying the employee received the required training and passed the evaluation;"), .nonoperative, 40725⟩,
  -- or (2) Train the employee as specified in 105 CMR 150.024.
  ⟨.statement, "", .yes, .no, "or (2) Train the employee as specified in 105 CMR 150.024.", [], (.fact "or (2) Train the employee as specified in 105 CMR 150.024."), .nonoperative, 40726⟩
]
def art2745 : Article := ⟨2745,"105 CMR 150.024",art2745p0⟩

-- 105 CMR 150.025 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2746p0 : Array Rule := #[
  -- (A) All training required for relevant staff members pursuant to 105 CMR 150.024 shall be in accordance with Department guidelines.
  ⟨.duty, "All training required for relevant staff members pursuant to 105 CMR 150.024", .yes, .no, "be in accordance with Department guidelines", [], (.fact "be in accordance with Department guidelines"), .review, 40727⟩,
  -- (B) The training must include a basic introduction to the foundations of dementia and dementia care, as well as any other topics listed in Department guidelines.
  ⟨.duty, "The training", .yes, .no, "include a basic introduction to the foundations of dementia and dementia care, as well as any other topics listed in Department guidelines", [], (.fact "include a basic introduction to the foundations of dementia and dementia care, as well as any other topics listed in Department guidelines"), .review, 40728⟩,
  -- (C) The training must be at least partially interactive, as defined in guidelines of the Department.
  ⟨.duty, "The training", .yes, .no, "be at least partially interactive, as defined in guidelines of the Department", [], (.fact "be at least partially interactive, as defined in guidelines of the Department"), .review, 40729⟩,
  -- (D) Training must include an evaluation, as deemed appropriate by the facility staff development coordinator or his or her designee.
  ⟨.duty, "Training", .yes, .no, "include an evaluation, as deemed appropriate by the facility staff development coordinator or his or her designee", [], (.fact "include an evaluation, as deemed appropriate by the facility staff development coordinator or his or her designee"), .review, 40730⟩,
  -- (1) No training shall be considered complete until the staff member or contractor has taken and passed the evaluation.
  ⟨.construction, "training", .yes, .no, "be considered complete until the staff member or contractor has taken and passed the evaluation", [], (.fact "be considered complete until the staff member or contractor has taken and passed the evaluation"), .review, 40731⟩,
  -- (2) Written documentation the staff member or contractor has passed the evaluation must be available for the Department’s review during inspection.
  ⟨.duty, "Written documentation the staff member or contractor has passed the evaluation", .yes, .no, "be available for the Department’s review during inspection", [], (.fact "be available for the Department’s review during inspection"), .review, 40732⟩,
  -- (3) Training shall be appropriate for the population served by facility, and training must include cultural competency as appropriate.
  ⟨.duty, "Training", .yes, .no, "be appropriate for the population served by facility, and training must include cultural competency as appropriate", [], (.fact "be appropriate for the population served by facility, and training must include cultural competency as appropriate"), .review, 40733⟩,
  -- (E) All training modules, presentations, materials and evaluations must reflect current standards and best practices in the treatment of dementia.
  ⟨.duty, "All training modules, presentations, materials and evaluations", .yes, .no, "reflect current standards and best practices in the treatment of dementia", [], (.fact "reflect current standards and best practices in the treatment of dementia"), .review, 40734⟩
]
def art2746 : Article := ⟨2746,"105 CMR 150.025",art2746p0⟩

-- 105 CMR 150.026 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2747p0 : Array Rule := #[
  -- (A) A facility operating one or more DSCUs shall have a therapeutic activity director for the DSCU(s) who is a qualified therapeutic recreation specialist or an activities professional who:
  ⟨.duty, "A facility operating one or more DSCUs", .yes, .no, "have a therapeutic activity director for the DSCU(s) who is a qualified therapeutic recreation specialist or an activities professional who", [], (.fact "have a therapeutic activity director for the DSCU(s) who is a qualified therapeutic recreation specialist or an activities professional who"), .review, 40735⟩,
  -- (1) Is certified as a therapeutic recreation specialist or as an activities professional by an accrediting body recognized by the Department;
  ⟨.statement, "", .yes, .no, "(1) Is certified as a therapeutic recreation specialist or as an activities professional by an accrediting body recognized by the Department;", [], (.fact "(1) Is certified as a therapeutic recreation specialist or as an activities professional by an accrediting body recognized by the Department;"), .nonoperative, 40736⟩,
  -- (2) Has two years of experience in a social or recreational program within the last five years, one of which was full-time in a resident activities program in a health care setting;
  ⟨.statement, "", .yes, .no, "(2) Has two years of experience in a social or recreational program within the last five years, one of which was full-time in a resident activities program in a health care setting;", [], (.fact "(2) Has two years of experience in a social or recreational program within the last five years, one of which was full-time in a resident activities program in a health care setting;"), .nonoperative, 40737⟩,
  -- or (3) Is a qualified occupational therapist or occupational therapy assistant.
  ⟨.statement, "", .yes, .no, "or (3) Is a qualified occupational therapist or occupational therapy assistant.", [], (.fact "or (3) Is a qualified occupational therapist or occupational therapy assistant."), .nonoperative, 40738⟩,
  -- (B) The responsibilities of the therapeutic activity director shall include:
  ⟨.inclusion, "The responsibilities of the therapeutic activity director", .yes, .no, "(B) The responsibilities of the therapeutic activity director shall include:", [], (.fact "(B) The responsibilities of the therapeutic activity director shall include:"), .review, 40739⟩,
  -- (1) Developing and implementing the therapeutic activity program individualized for each DSCU resident;
  ⟨.statement, "", .yes, .no, "(1) Developing and implementing the therapeutic activity program individualized for each DSCU resident;", [], (.fact "(1) Developing and implementing the therapeutic activity program individualized for each DSCU resident;"), .nonoperative, 40740⟩,
  -- (2) Supervising the activities personnel who assist with therapeutic activities;
  ⟨.statement, "", .yes, .no, "(2) Supervising the activities personnel who assist with therapeutic activities;", [], (.fact "(2) Supervising the activities personnel who assist with therapeutic activities;"), .nonoperative, 40741⟩,
  -- (3) Planning and scheduling therapeutic activities and events;
  ⟨.statement, "", .yes, .no, "(3) Planning and scheduling therapeutic activities and events;", [], (.fact "(3) Planning and scheduling therapeutic activities and events;"), .nonoperative, 40742⟩,
  -- (4) Posting in a conspicuous place a monthly calendar of activities and events;
  ⟨.statement, "", .yes, .no, "(4) Posting in a conspicuous place a monthly calendar of activities and events;", [], (.fact "(4) Posting in a conspicuous place a monthly calendar of activities and events;"), .nonoperative, 40743⟩,
  -- (5) Contributing to each resident’s comprehensive assessment and plan of care;
  ⟨.statement, "", .yes, .no, "(5) Contributing to each resident’s comprehensive assessment and plan of care;", [], (.fact "(5) Contributing to each resident’s comprehensive assessment and plan of care;"), .nonoperative, 40744⟩,
  -- (6) Providing sufficient oversight of the activities personnel;
  ⟨.statement, "", .yes, .no, "(6) Providing sufficient oversight of the activities personnel;", [], (.fact "(6) Providing sufficient oversight of the activities personnel;"), .nonoperative, 40745⟩,
  -- and (7) Assisting as necessary with other DSCU services.
  ⟨.statement, "", .yes, .no, "and (7) Assisting as necessary with other DSCU services.", [], (.fact "and (7) Assisting as necessary with other DSCU services."), .nonoperative, 40746⟩,
  -- (C) Notwithstanding 105 CMR 150.026(A), if the therapeutic activity director is not certified as a therapeutic recreation specialist or an activities professional by an accrediting body recognized bythe Department, or is not a qualified occupational therapist, the therapeutic activity director and the nursing home shall consult with an occupational therapist in the development of a therapeutic activities program that meets the individual needs of each resident in the DSCU.
  ⟨.duty, "or is not a qualified occupational therapist, the therapeutic activity director and the nursing home", (.both (.fact "Notwithstanding 105 CMR 150.026(A)") (.fact "if the therapeutic activity director is not certified as a therapeutic recreation specialist or an activities professional by an accrediting body recognized bythe Department")), .no, "consult with an occupational therapist in the development of a therapeutic activities program that meets the individual needs of each resident in the DSCU", [], (.fact "consult with an occupational therapist in the development of a therapeutic activities program that meets the individual needs of each resident in the DSCU"), .review, 40747⟩,
  -- (D) The same individual shall not serve as both the therapeutic activity director for the DSCU(s) and the activity director for the facility, except when the DSCU comprises the entirety of the facility.
  ⟨.ban, "The same individual", .yes, (.fact "except when the DSCU comprises the entirety of the facility"), "serve as both the therapeutic activity director for the DSCU(s) and the activity director for the facility", [], (.fact "serve as both the therapeutic activity director for the DSCU(s) and the activity director for the facility"), .review, 40748⟩
]
def art2747 : Article := ⟨2747,"105 CMR 150.026",art2747p0⟩

-- 105 CMR 150.027 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2748p0 : Array Rule := #[
  -- (A) A DSCU shall provide a minimum of eight hours of documented therapeutic activities programming per day, of which at least six hours shall be scheduled activities, seven days per week.
  ⟨.duty, "A DSCU", .yes, .no, "provide a minimum of eight hours of documented therapeutic activities programming per day, of which at least six hours shall be scheduled activities, seven days per week", [⟨"at least six hours",.ge,6,1,"hour"⟩], (.fact "provide a minimum of eight hours of documented therapeutic activities programming per day, of which at least six hours shall be scheduled activities, seven days per week"), .review, 40749⟩,
  -- (B) Therapeutic activities shall be planned throughout the day and evening and incorporate the possible need for therapeutic programming during night hours based upon the needs of individual residents.
  ⟨.duty, "Therapeutic activities", (.fact "upon the needs of individual residents"), .no, "be planned throughout the day and evening and incorporate the possible need for therapeutic programming during night hours based", [], (.fact "be planned throughout the day and evening and incorporate the possible need for therapeutic programming during night hours based"), .review, 40750⟩,
  -- (C) Therapeutic activities shall be individualized and designed to improve or maintain residents’ self-awareness and level of functioning and shall be reasonablysuited to the needs and interests of residents.
  ⟨.duty, "Therapeutic activities", .yes, .no, "be individualized and designed to improve or maintain residents’ self-awareness and level of functioning and shall be reasonablysuited to the needs and interests of residents", [], (.both (.fact "be individualized and designed to improve or maintain residents’ self-awareness and level of functioning") (.fact "be reasonablysuited to the needs and interests of residents")), .review, 40751⟩,
  -- Therapeutic activities shall be provided on an individual and group basis.
  ⟨.duty, "Therapeutic activities", .yes, .no, "be provided on an individual and group basis", [], (.fact "be provided on an individual and group basis"), .review, 40752⟩,
  -- (D) DSCU personnel shall seek ways to engage residents in therapeutic activities.
  ⟨.duty, "DSCU personnel", .yes, .no, "seek ways to engage residents in therapeutic activities", [], (.fact "seek ways to engage residents in therapeutic activities"), .draft, 40753⟩,
  -- (E) The DSCU shall provide, maintain, and store basic supplies and equipment for therapeutic activities.
  ⟨.duty, "The DSCU", .yes, .no, "provide, maintain, and store basic supplies and equipment for therapeutic activities", [], (.fact "provide, maintain, and store basic supplies and equipment for therapeutic activities"), .review, 40754⟩,
  -- (F) A DSCU shall provide sufficient space for therapeutic activities contained within the DSCU.
  ⟨.duty, "A DSCU", .yes, .no, "provide sufficient space for therapeutic activities contained within the DSCU", [], (.fact "provide sufficient space for therapeutic activities contained within the DSCU"), .draft, 40755⟩,
  -- The space shall conform to the physical plant requirements listed in 105 CMR 150.029.
  ⟨.duty, "The space", .yes, .no, "conform to the physical plant requirements listed in 105 CMR 150.029", [], (.fact "conform to the physical plant requirements listed in 105 CMR 150.029"), .review, 40756⟩,
  -- (G) Therapeutic activities shall be:
  ⟨.duty, "Therapeutic activities", .yes, .no, "be", [], (.fact "be"), .review, 40757⟩,
  -- (1) Structured and planned to promote or help sustain the physical and emotional well-being of each resident and maximize functional independence;
  ⟨.statement, "", .yes, .no, "(1) Structured and planned to promote or help sustain the physical and emotional well-being of each resident and maximize functional independence;", [], (.fact "(1) Structured and planned to promote or help sustain the physical and emotional well-being of each resident and maximize functional independence;"), .nonoperative, 40758⟩,
  -- (2) Based on an assessment of each resident’s past and current interests and gross motor, self-care, social, sensory, cognitive, and memory skills;
  ⟨.statement, "", .yes, .no, "(2) Based on an assessment of each resident’s past and current interests and gross motor, self-care, social, sensory, cognitive, and memory skills;", [], (.fact "(2) Based on an assessment of each resident’s past and current interests and gross motor, self-care, social, sensory, cognitive, and memory skills;"), .nonoperative, 40759⟩,
  -- (3) Meaningful, purposeful and cognitively stimulating;
  ⟨.statement, "", .yes, .no, "(3) Meaningful, purposeful and cognitively stimulating;", [], (.fact "(3) Meaningful, purposeful and cognitively stimulating;"), .nonoperative, 40760⟩,
  -- (4) Designed to enhance or maintain memory, to the extent practical;
  ⟨.purpose, "", .yes, .no, "enhance or maintain memory, to the extent practical", [], (.fact "enhance or maintain memory, to the extent practical"), .review, 40761⟩,
  -- (5) Designed to provide opportunities for physical, social and emotional outlets and self-expression;
  ⟨.purpose, "", .yes, .no, "provide opportunities for physical, social and emotional outlets and self-expression", [], (.fact "provide opportunities for physical, social and emotional outlets and self-expression"), .review, 40762⟩,
  -- and (6) Implemented in accordance with current standards of practice for treatment of residents with dementia and appropriate to the resident’s stage of disease.
  ⟨.statement, "", .yes, .no, "and (6) Implemented in accordance with current standards of practice for treatment of residents with dementia and appropriate to the resident’s stage of disease.", [], (.fact "and (6) Implemented in accordance with current standards of practice for treatment of residents with dementia and appropriate to the resident’s stage of disease."), .nonoperative, 40763⟩
]
def art2748 : Article := ⟨2748,"105 CMR 150.027",art2748p0⟩

-- 105 CMR 150.028 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2749p0 : Array Rule := #[
  -- (A) A nursing home that holds itself out to the public or advertises having a DSCU shall complete a DSCU disclosure form, as provided in Department guidelines by May 29, 2014 and then annually on March 1st , regardless of whether the information reported in the form has changed.
  ⟨.duty, "A nursing home", (.fact "that holds itself out to the public or advertises having a DSCU"), .no, "complete a DSCU disclosure form, as provided in Department guidelines by May 29, 2014 and then annually on March 1st , regardless of whether the information reported in the form has changed", [], (.fact "complete a DSCU disclosure form, as provided in Department guidelines by May 29, 2014 and then annually on March 1st , regardless of whether the information reported in the form has changed"), .review, 40764⟩,
  -- (B) The most current disclosure form shall be provided by the facility to each of the following parties:
  ⟨.duty, "The most current disclosure form", .yes, .no, "be provided by the facility to each of the following parties", [], (.fact "be provided by the facility to each of the following parties"), .review, 40765⟩,
  -- (1) Each resident or the resident’s representative, seeking to be admitted to the DSCU, prior to the resident’s admission;
  ⟨.statement, "", .yes, .no, "(1) Each resident or the resident’s representative, seeking to be admitted to the DSCU, prior to the resident’s admission;", [], (.fact "(1) Each resident or the resident’s representative, seeking to be admitted to the DSCU, prior to the resident’s admission;"), .nonoperative, 40766⟩,
  -- (2) Any member of the public who requests a copy of the disclosure statement.
  ⟨.statement, "", .yes, .no, "(2) Any member of the public who requests a copy of the disclosure statement.", [], (.fact "(2) Any member of the public who requests a copy of the disclosure statement."), .nonoperative, 40767⟩,
  -- (C) The disclosure form must be posted in a conspicuous place in the facility.
  ⟨.duty, "The disclosure form", .yes, .no, "be posted in a conspicuous place in the facility", [], (.fact "be posted in a conspicuous place in the facility"), .review, 40768⟩,
  -- All pages of the disclosure form must be visible to the public.
  ⟨.duty, "All pages of the disclosure form", .yes, .no, "be visible to the public", [], (.fact "be visible to the public"), .review, 40769⟩,
  -- (D) The facility shall make its disclosure form available to any healthcare facility that requests a copy.
  ⟨.duty, "The facility", .yes, .no, "make its disclosure form available to any healthcare facility that requests a copy", [], (.fact "make its disclosure form available to any healthcare facility that requests a copy"), .draft, 40770⟩,
  -- (E) If a facility has received a waiver for one or more of requirements in 105 CMR 150.024 through 150.029, the facility shall include information about each waiver on its disclosure form.
  ⟨.inclusion, "the facility", (.fact "If a facility has received a waiver for one or more of requirements in 105 CMR 150.024 through 150.029"), .no, "information about each waiver on its disclosure form", [], (.fact "information about each waiver on its disclosure form"), .review, 40771⟩
]
def art2749 : Article := ⟨2749,"105 CMR 150.028",art2749p0⟩

-- 105 CMR 150.029 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2750p0 : Array Rule := #[
  -- (A) General Requirements. (1) A home-like environment is encouraged for design of DSCU.
  ⟨.statement, "", .yes, .no, "(A) General Requirements. (1) A home-like environment is encouraged for design of DSCU.", [], (.fact "(A) General Requirements. (1) A home-like environment is encouraged for design of DSCU."), .nonoperative, 40772⟩,
  -- The design and environment of a unit shall assist residents in their activities of daily living, enhance their quality of life, reduce tension, agitation and problem behaviors, and promote their safety.
  ⟨.duty, "The design and environment of a unit", .yes, .no, "assist residents in their activities of daily living, enhance their quality of life, reduce tension, agitation and problem behaviors, and promote their safety", [], (.fact "assist residents in their activities of daily living, enhance their quality of life, reduce tension, agitation and problem behaviors, and promote their safety"), .review, 40773⟩,
  -- (2) The DSCU must encompass the entirety of a nursing care unit, as defined by 105 CMR
  ⟨.duty, "The DSCU", .yes, .no, "encompass the entirety of a nursing care unit, as defined by 105 CMR", [], (.fact "encompass the entirety of a nursing care unit, as defined by 105 CMR"), .review, 40774⟩
]
def art2750 : Article := ⟨2750,"105 CMR 150.029",art2750p0⟩

-- 105 CMR 150.030 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2751p0 : Array Rule := #[
  -- The following definitions apply to 105 CMR 150.031: Appropriate Resident means a resident whose primary care provider has:
  ⟨.definition, "The following definitions apply to 105 CMR 150.031: Appropriate Resident", .yes, .no, "a resident whose primary care provider has", [], (.fact "a resident whose primary care provider has"), .review, 40775⟩,
  -- (1) Diagnosed a terminal illness or condition can reasonably be expected to cause the resident’s death within six months, whether or not treatment is provided, provided the primarycare provider determines discussion of palliative care services is not contraindicated;
  ⟨.statement, "", .yes, .no, "(1) Diagnosed a terminal illness or condition can reasonably be expected to cause the resident’s death within six months, whether or not treatment is provided, provided the primarycare provider determines discussion of palliative care services is not contraindicated;", [], (.fact "(1) Diagnosed a terminal illness or condition can reasonably be expected to cause the resident’s death within six months, whether or not treatment is provided, provided the primarycare provider determines discussion of palliative care services is not contraindicated;"), .nonoperative, 40776⟩,
  -- or (2) Determined discussion of palliative care services is consistent with the resident’s clinical and other circumstances and the resident’s reasonably known wishes and beliefs.
  ⟨.statement, "", .yes, .no, "or (2) Determined discussion of palliative care services is consistent with the resident’s clinical and other circumstances and the resident’s reasonably known wishes and beliefs.", [], (.fact "or (2) Determined discussion of palliative care services is consistent with the resident’s clinical and other circumstances and the resident’s reasonably known wishes and beliefs."), .nonoperative, 40777⟩,
  -- Hospice Care means careprovided by an entity licensed pursuant to 105 CMR 141.000: Licensure of Hospice Programs.
  ⟨.definition, "Hospice Care", .yes, .no, "careprovided by an entity licensed pursuant to 105 CMR 141.000: Licensure of Hospice Programs", [], (.fact "careprovided by an entity licensed pursuant to 105 CMR 141.000: Licensure of Hospice Programs"), .review, 40778⟩,
  -- Palliative Care means the attempt to prevent or relieve pain and suffering and to enhance the resident’s quality of life, and may include, but is not limited to, interdisciplinary end-of-life care and consultation with residents and families.
  ⟨.definition, "Palliative Care", .yes, .no, "the attempt to prevent or relieve pain and suffering and to enhance the resident’s quality of life, and may include, but is not limited to, interdisciplinary end-of-life care and consultation with residents and families", [], (.fact "the attempt to prevent or relieve pain and suffering and to enhance the resident’s quality of life, and may include, but is not limited to, interdisciplinary end-of-life care and consultation with residents and families"), .review, 40779⟩
]
def art2751 : Article := ⟨2751,"105 CMR 150.030",art2751p0⟩

-- 105 CMR 150.031 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2752p0 : Array Rule := #[
  -- (A) Each long-term care facility shall distribute to appropriate residents , directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options.
  ⟨.duty, "Each long-term care facility", .yes, .no, "distribute to appropriate residents , directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options", [], (.fact "distribute to appropriate residents , directly or through professionally qualified individuals, culturally and linguistically suitable information regarding the availability of palliative care and end-of-life options"), .review, 40780⟩,
  -- This obligation shall be fulfilled by providing the resident with:
  ⟨.duty, "This obligation", .yes, .no, "be fulfilled by providing the resident with", [], (.fact "be fulfilled by providing the resident with"), .review, 40781⟩,
  -- (1) A Department-based informational pamphlet;
  ⟨.statement, "", .yes, .no, "(1) A Department-based informational pamphlet;", [], (.fact "(1) A Department-based informational pamphlet;"), .nonoperative, 40782⟩,
  -- or (2) A similar informational pamphlet that meets the specifications in 105 CMR 150.031(B).
  ⟨.statement, "", .yes, .no, "or (2) A similar informational pamphlet that meets the specifications in 105 CMR 150.031(B).", [], (.fact "or (2) A similar informational pamphlet that meets the specifications in 105 CMR 150.031(B)."), .nonoperative, 40783⟩,
  -- (B) At a minimum, the informational pamphlet shall include:
  ⟨.inclusion, "At a minimum, the informational pamphlet", .yes, .no, "(B) At a minimum, the informational pamphlet shall include:", [], (.fact "(B) At a minimum, the informational pamphlet shall include:"), .review, 40784⟩,
  -- (1) A definition and explanation of advanced care planning, palliative care services, and hospice services;
  ⟨.statement, "", .yes, .no, "(1) A definition and explanation of advanced care planning, palliative care services, and hospice services;", [], (.fact "(1) A definition and explanation of advanced care planning, palliative care services, and hospice services;"), .nonoperative, 40785⟩,
  -- and (2) All other requirements as defined in guidelines of the Department.
  ⟨.definition, "and (2) All other requirements", .yes, .no, "guidelines of the Department", [], (.fact "guidelines of the Department"), .review, 40786⟩,
  -- (C) Each long-term care facility shall provide the information in 105 CMR 150.031(A) to appropriate residents in a timely manner.
  ⟨.duty, "Each long-term care facility", .yes, .no, "provide the information in 105 CMR 150.031(A) to appropriate residents in a timely manner", [], (.fact "provide the information in 105 CMR 150.031(A) to appropriate residents in a timely manner"), .review, 40787⟩,
  -- (D) Each long-term care facility shall have a policy for identifying appropriate residents and ensuring they receive an informational pamphlet.
  ⟨.duty, "Each long-term care facility", .yes, .no, "have a policy for identifying appropriate residents and ensuring they receive an informational pamphlet", [], (.fact "have a policy for identifying appropriate residents and ensuring they receive an informational pamphlet"), .review, 40788⟩,
  -- Such policies shall be made available to the Department upon request.
  ⟨.duty, "Such policies", (.fact "upon request"), .no, "be made available to the Department", [], (.fact "be made available to the Department"), .review, 40789⟩,
  -- (E) Each long-term care facility shall inform all primary care providers providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to residents with a terminal illness or condition.
  ⟨.duty, "Each long-term care facility", .yes, .no, "inform all primary care providers providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to residents with a terminal illness or condition", [], (.fact "inform all primary care providers providing care within or on behalf of the facility of the requirements of M.G.L. c. 111, § 227(c) to offer to provide end-of-life counseling to residents with a terminal illness or condition"), .review, 40790⟩,
  -- (F) Where the resident lacks capacity to reasonably understand and make informed decisions, the information in 105 CMR 150.031(A) shall be provided to the person with legal authority to make health care decisions for that resident.
  ⟨.duty, "the information in 105 CMR 150.031(A)", (.fact "Where the resident lacks capacity to reasonably understand and make informed decisions"), .no, "be provided to the person with legal authority to make health care decisions for that resident", [], (.fact "be provided to the person with legal authority to make health care decisions for that resident"), .review, 40791⟩,
  -- (G) The long-term care facility (level I through IV) shall make available to the Department proof it is in compliance with 105 CMR 150.031(A) and (C) through (E) upon request or at the time of inspection.
  ⟨.duty, "The long-term care facility (level I through IV)", (.fact "upon request or at the time of inspection"), .no, "make available to the Department proof it is in compliance with 105 CMR 150.031(A) and (C) through (E)", [], (.fact "make available to the Department proof it is in compliance with 105 CMR 150.031(A) and (C) through (E)"), .review, 40792⟩
]
def art2752 : Article := ⟨2752,"105 CMR 150.031",art2752p0⟩

-- 105 CMR 150.100 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2753p0 : Array Rule := #[
  -- Facilities shall comply with all state laws and local rules and ordinances applicable to construction, alteration and structural changes.
  ⟨.duty, "Facilities", .yes, .no, "comply with all state laws and local rules and ordinances applicable to construction, alteration and structural changes", [], (.fact "comply with all state laws and local rules and ordinances applicable to construction, alteration and structural changes"), .review, 40793⟩,
  -- In the absence of any ordinance or code, 105 CMR 150.000 shall apply.
  ⟨.construction, "In the absence of any ordinance or code, 105 CMR 150.000", .yes, .no, "apply", [], (.fact "apply"), .review, 40794⟩
]
def art2753 : Article := ⟨2753,"105 CMR 150.100",art2753p0⟩

-- 105 CMR 150.1000 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2754p0 : Array Rule := #[
  -- The provisions of 105 CMR 150.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 150.000", .yes, .no, "The provisions of 105 CMR 150.000 are severable.", [], (.fact "The provisions of 105 CMR 150.000 are severable."), .review, 40795⟩,
  -- If any provision in 105 CMR 150.00 declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision in 105 CMR 150.00 declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 40796⟩,
  -- REGULATORY AUTHORITY 105 CMR 150.000: M.G.L. c. 111, §§ 3, 71 and 72.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 150.000: M.G.L. c. 111, §§ 3, 71 and 72.", [], (.fact "REGULATORY AUTHORITY 105 CMR 150.000: M.G.L. c. 111, §§ 3, 71 and 72."), .nonoperative, 40797⟩
]
def art2754 : Article := ⟨2754,"105 CMR 150.1000",art2754p0⟩

-- 105 CMR 150.110 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2755p0 : Array Rule := #[
  -- Facilities shall be of Type IB construction as set forth under M.G.L. c. 111 and the Massachusetts State Building Code (780 CMR 407.1.1: Other Reference).
  ⟨.duty, "Facilities", .yes, .no, "be of Type IB construction as set forth under M.G.L. c. 111 and the Massachusetts State Building Code (780 CMR 407.1.1: Other Reference)", [], (.fact "be of Type IB construction as set forth under M.G.L. c. 111 and the Massachusetts State Building Code (780 CMR 407.1.1: Other Reference)"), .review, 40798⟩,
  -- 105 CMR 150.110 shall not apply to any facility seeking to upgrade in whole or in part from Level III to a higher level of care if all units, components or additions of said facility were originally constructed as a long-term care facility.
  ⟨.exceptionRule, "105 CMR 150.110", (.fact "if all units, components or additions of said facility were originally constructed as a long-term care facility"), .no, "to any facility seeking to upgrade in whole or in part from Level III to a higher level of care", [], (.fact "to any facility seeking to upgrade in whole or in part from Level III to a higher level of care"), .review, 40799⟩,
  -- 105 CMR 150.110 shall not apply to any unit or units which a hospital seeks to convert to a hospital based long-term care facility as defined in 105 CMR 150.110, provided the unit or units planned for conversion were operating as licensed inpatient unit(s) at any time on or after April 1, 1988.
  ⟨.exceptionRule, "105 CMR 150.110", .yes, .no, "to any unit or units which a hospital seeks to convert to a hospital based long-term care facility as defined in 105 CMR 150.110, provided the unit or units planned for conversion were operating as licensed inpatient unit(s) at any time on or after April 1, 1988", [], (.fact "to any unit or units which a hospital seeks to convert to a hospital based long-term care facility as defined in 105 CMR 150.110, provided the unit or units planned for conversion were operating as licensed inpatient unit(s) at any time on or after April 1, 1988"), .review, 40800⟩
]
def art2755 : Article := ⟨2755,"105 CMR 150.110",art2755p0⟩

-- 105 CMR 150.120 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2756p0 : Array Rule := #[
  -- New construction, conversions, alterations, additions or other structural changes or acquisition of special equipment (not ordinarily provided in long-term-care facilities) in a proposed or existing facility shall not be made until a determination of need, if applicable, has been made by the Department and approval of the final plans and specifications for construction or acquisition of such equipment have been issued by the Department of Public Health.
  ⟨.ban, "New construction, conversions, alterations, additions or other structural changes or acquisition of special equipment (not ordinarily provided in long-term-care facilities) in a proposed or existing facility", (.fact "if applicable, has been made by the Department and approval of the final plans and specifications for construction or acquisition of such equipment have been issued by the Department of Public Health"), .no, "be made until a determination of need", [], (.fact "be made until a determination of need"), .review, 40801⟩
]
def art2756 : Article := ⟨2756,"105 CMR 150.120",art2756p0⟩

-- 105 CMR 150.130 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2757p0 : Array Rule := #[
  -- Conversions of structures not designed, built and licensed as hospitals, convalescent or nursing homes, rest homes, infirmaries maintained in towns, or charitable homes for the aged, to facilities of Level I, II, III or IV care, shall be allowed only with the specific approval of the Department, and only where such conversions will result in compliance with the 105 CMR 150.000.
  ⟨.duty, "Conversions of structures not designed, built and licensed as hospitals, convalescent or nursing homes, rest homes, infirmaries maintained in towns, or charitable homes for the aged, to facilities of Level I, II, III or IV care", (.fact "where such conversions will result in compliance with the 105 CMR 150.000"), .no, "be allowed only with the specific approval of the Department, and only", [], (.fact "be allowed only with the specific approval of the Department, and only"), .review, 40802⟩
]
def art2757 : Article := ⟨2757,"105 CMR 150.130",art2757p0⟩

-- 105 CMR 150.150 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2758p0 : Array Rule := #[
  -- (A) The space that constitutes the premises of the licensed long-term care facility and the premises of the licensed hospital shall not be intermingled space.
  ⟨.ban, "The space", (.fact "that constitutes the premises of the licensed long-term care facility and the premises of the licensed hospital"), .no, "be intermingled space", [], (.fact "be intermingled space"), .review, 40803⟩,
  -- The space that constitutes the hospital shall be contiguous space and the space that constitutes the long-term care facility shall also be contiguous space.
  ⟨.duty, "The space", (.fact "that constitutes the hospital"), .no, "be contiguous space and the space that constitutes the long-term care facility shall also be contiguous space", [], (.fact "be contiguous space and the space that constitutes the long-term care facility shall also be contiguous space"), .review, 40804⟩,
  -- (B) The long-term care facility shall be physically separated from the hospital by means of partitions, doors or other barrier.
  ⟨.duty, "The long-term care facility", .yes, .no, "be physically separated from the hospital by means of partitions, doors or other barrier", [], (.fact "be physically separated from the hospital by means of partitions, doors or other barrier"), .review, 40805⟩,
  -- (C) The long-term care facility shall not be used as thoroughfare to other parts of the hospital building.
  ⟨.ban, "The long-term care facility", .yes, .no, "be used as thoroughfare to other parts of the hospital building", [], (.fact "be used as thoroughfare to other parts of the hospital building"), .review, 40806⟩,
  -- (150.160: Restrictions: Reserved)
  ⟨.statement, "", .yes, .no, "(150.160: Restrictions: Reserved)", [], (.fact "(150.160: Restrictions: Reserved)"), .nonoperative, 40807⟩
]
def art2758 : Article := ⟨2758,"105 CMR 150.150",art2758p0⟩

-- 105 CMR 150.200 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2759p0 : Array Rule := #[
  -- Each facility shall be located on a site subject to the approval of the Department.
  ⟨.duty, "Each facility", (.fact "subject to the approval of the Department"), .no, "be located on a site", [], (.fact "be located on a site"), .review, 40808⟩,
  -- Sites shall be away from nuisances such as large commercial or industrial developments or similar developments that produce high levels of noise or air pollution;
  ⟨.duty, "Sites", .yes, .no, "be away from nuisances such as large commercial or industrial developments or similar developments that produce high levels of noise or air pollution", [], (.fact "be away from nuisances such as large commercial or industrial developments or similar developments that produce high levels of noise or air pollution"), .review, 40809⟩,
  -- and shall afford a safe and sanitary environment for residents.
  ⟨.duty, "and", .yes, .no, "afford a safe and sanitary environment for residents", [], (.fact "afford a safe and sanitary environment for residents"), .review, 40810⟩
]
def art2759 : Article := ⟨2759,"105 CMR 150.200",art2759p0⟩

-- 105 CMR 150.210 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2760p0 : Array Rule := #[
  -- Roads and walks shall be provided separately within the lot lines to the main entrance, ambulance entrance, kitchen entrance and the delivery and receiving areas.
  ⟨.duty, "Roads and walks", .yes, .no, "be provided separately within the lot lines to the main entrance, ambulance entrance, kitchen entrance and the delivery and receiving areas", [], (.fact "be provided separately within the lot lines to the main entrance, ambulance entrance, kitchen entrance and the delivery and receiving areas"), .review, 40811⟩
]
def art2760 : Article := ⟨2760,"105 CMR 150.210",art2760p0⟩

-- 105 CMR 150.220 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2761p0 : Array Rule := #[
  -- (A) Parking shall be provided in accordance with the provisions of local zoning and building ordinances, but in no case shall the ratio of off-street parking be less than one parking space for each four beds.
  ⟨.duty, "Parking", .yes, .no, "be provided in accordance with the provisions of local zoning and building ordinances, but in no case shall the ratio of off-street parking be less than one parking space for each four beds", [], (.fact "be provided in accordance with the provisions of local zoning and building ordinances, but in no case shall the ratio of off-street parking be less than one parking space for each four beds"), .review, 40812⟩,
  -- (B) Disabled Parking. At least two parking spaces shall be provided and identified for use by the physically disabled.
  ⟨.duty, "Disabled Parking. At least two parking spaces", .yes, .no, "be provided and identified for use by the physically disabled", [], (.fact "be provided and identified for use by the physically disabled"), .review, 40813⟩,
  -- These spaces shall be in close proximity to the building entrance and shall comply with 521 CMR 1.00: Architectural Access Board.
  ⟨.duty, "These spaces", .yes, .no, "be in close proximity to the building entrance and shall comply with 521 CMR 1.00: Architectural Access Board", [], (.both (.fact "be in close proximity to the building entrance") (.fact "comply with 521 CMR 1.00: Architectural Access Board")), .review, 40814⟩
]
def art2761 : Article := ⟨2761,"105 CMR 150.220",art2761p0⟩

-- 105 CMR 150.230 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2762p0 : Array Rule := #[
  -- (A) Gradients of Walks. Public walks shall be not less than four feet wide and shall have a gradient that complies with 521 CMR 1.00: Architectural Access Board.
  ⟨.duty, "Gradients of Walks. Public walks", .yes, .no, "be not less than four feet wide and shall have a gradient that complies with 521 CMR 1.00: Architectural Access Board", [⟨"not less than four feet",.ge,4,1,"feet"⟩], (.both (.fact "be not less than four feet wide") (.fact "have a gradient that complies with 521 CMR 1.00: Architectural Access Board")), .review, 40815⟩,
  -- (B) Walks – Continuous Surface. Walks shall be of a continuing common surface, not interrupted by steps or abrupt changes in level.
  ⟨.duty, "Walks – Continuous Surface. Walks", .yes, .no, "be of a continuing common surface, not interrupted by steps or abrupt changes in level", [], (.fact "be of a continuing common surface, not interrupted by steps or abrupt changes in level"), .review, 40816⟩,
  -- Wherever walks cross other walks, driveways or parking lots, they shall blend to a common level.
  ⟨.duty, "Wherever walks cross other walks, driveways or parking lots, they", .yes, .no, "blend to a common level", [], (.fact "blend to a common level"), .draft, 40817⟩,
  -- (C) Access from parking areas through a primary building entrance shall be a continuous level or ramped surface without stairs or abrupt changes in level.
  ⟨.construction, "Access from parking areas through a primary building entrance", .yes, .no, "be a continuous level or ramped surface without stairs or abrupt changes in level", [], (.fact "be a continuous level or ramped surface without stairs or abrupt changes in level"), .review, 40818⟩
]
def art2762 : Article := ⟨2762,"105 CMR 150.230",art2762p0⟩

-- 105 CMR 150.240 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2763p0 : Array Rule := #[
  -- At least 25 square feet of accessible outdoor recreation area shall be provided per licensed bed.
  ⟨.duty, "At least 25 square feet of accessible outdoor recreation area", .yes, .no, "be provided per licensed bed", [], (.fact "be provided per licensed bed"), .review, 40819⟩,
  -- Accessible outdoor recreation areas shall not include parking areas.
  ⟨.ban, "Accessible outdoor recreation areas", .yes, .no, "include parking areas", [], (.fact "include parking areas"), .draft, 40820⟩
]
def art2763 : Article := ⟨2763,"105 CMR 150.240",art2763p0⟩

-- 105 CMR 150.300 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2764p0 : Array Rule := #[
  -- (A) Level I and II nursing units shall consist of not more than 41 beds.
  ⟨.construction, "Level I and II nursing units", .yes, .no, "consist of not more than 41 beds", [], (.fact "consist of not more than 41 beds"), .review, 40821⟩,
  -- (B) Level III nursing units shall consist of not more than 60 beds.
  ⟨.construction, "Level III nursing units", .yes, .no, "consist of not more than 60 beds", [], (.fact "consist of not more than 60 beds"), .review, 40822⟩,
  -- (C) A nursing unit shall not encompass beds on more than one floor.
  ⟨.ban, "A nursing unit", .yes, .no, "encompass beds on more than one floor", [], (.fact "encompass beds on more than one floor"), .draft, 40823⟩,
  -- (D) An HB/LTCF shall consist of at least 20, but not more than 41, beds.
  ⟨.construction, "An HB/LTCF", .yes, .no, "consist of at least 20, but not more than 41, beds", [], (.fact "consist of at least 20, but not more than 41, beds"), .review, 40824⟩
]
def art2764 : Article := ⟨2764,"105 CMR 150.300",art2764p0⟩

-- 105 CMR 150.310 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2765p0 : Array Rule := #[
  -- A unit shall have, centrally located within its area, a special care room, if applicable, a staff workstation, a staff toilet, a walk-in medicine room, a clean utility room, a soiled utility room, a linen storage closet, a drinking fountain or water dispenser, a janitor’s closet and a room for the storage of supplies and equipment.
  ⟨.duty, "A unit", (.fact "if applicable, a staff workstation, a staff toilet, a walk-in medicine room, a clean utility room, a soiled utility room, a linen storage closet, a drinking fountain or water dispenser, a janitor’s closet and a room for the storage of supplies and equipment"), .no, "have, centrally located within its area, a special care room", [], (.fact "have, centrally located within its area, a special care room"), .review, 40825⟩
]
def art2765 : Article := ⟨2765,"105 CMR 150.310",art2765p0⟩

-- 105 CMR 150.320 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2766p0 : Array Rule := #[
  -- (A) Resident bedrooms must adhere to the following:
  ⟨.duty, "Resident bedrooms", .yes, .no, "adhere to the following", [], (.fact "adhere to the following"), .review, 40826⟩,
  -- (1) The floor area of resident bedrooms, excluding closet, vestibule and toilet room areas shall not be less than 125 square feet for single occupancy rooms and 90 square feet per bed for multiple occupancy rooms.
  ⟨.ban, "The floor area of resident bedrooms, excluding closet, vestibule and toilet room areas", .yes, .no, "be less than 125 square feet for single occupancy rooms and 90 square feet per bed for multiple occupancy rooms", [], (.fact "be less than 125 square feet for single occupancy rooms and 90 square feet per bed for multiple occupancy rooms"), .review, 40827⟩,
  -- (2) For HB/LTCFs, the floor area of resident bedrooms, excludingcloset, vestibule and toilet room areas shall not be less than 100 square feet for single occupancy rooms and 80 square feet per bed for multiple occupancy rooms.
  ⟨.ban, "For HB/LTCFs, the floor area of resident bedrooms, excludingcloset, vestibule and toilet room areas", .yes, .no, "be less than 100 square feet for single occupancy rooms and 80 square feet per bed for multiple occupancy rooms", [], (.fact "be less than 100 square feet for single occupancy rooms and 80 square feet per bed for multiple occupancy rooms"), .review, 40828⟩,
  -- (3) Prior to April 30, 2022, no resident bedroom shall contain more than four beds.
  ⟨.duty, "Prior to April 30, 2022, no resident bedroom", .yes, .no, "contain more than four beds", [], (.fact "contain more than four beds"), .draft, 40829⟩,
  -- However, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, each of the affected resident bedrooms may not contain more than two beds.
  ⟨.ban, "However, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, each of the affected resident bedrooms", .yes, .no, "contain more than two beds", [], (.fact "contain more than two beds"), .draft, 40830⟩,
  -- (4) Rooms shall be shaped and sized so each bed can be placed at least three feet from any lateral wall and at least three feet from any window or radiator.
  ⟨.duty, "Rooms", .yes, .no, "be shaped and sized so each bed can be placed at least three feet from any lateral wall and at least three feet from any window or radiator", [⟨"at least three feet",.ge,3,1,"feet"⟩, ⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be shaped and sized so each bed can be placed at least three feet from any lateral wall and at least three feet from any window or radiator"), .review, 40831⟩,
  -- Beds shall be spaced at least three feet from any other bed.
  ⟨.duty, "Beds", .yes, .no, "be spaced at least three feet from any other bed", [⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be spaced at least three feet from any other bed"), .review, 40832⟩,
  -- Facilities must maximize the distance between resident beds and ensure that bed placement is in accordance with Department guidelines, if any.
  ⟨.duty, "Facilities", (.fact "if any"), .no, "maximize the distance between resident beds and ensure that bed placement is in accordance with Department guidelines", [], (.fact "maximize the distance between resident beds and ensure that bed placement is in accordance with Department guidelines"), .review, 40833⟩,
  -- An unobstructed passageway of at least four feet shall be maintained at the foot of each bed.
  ⟨.duty, "An unobstructed passageway of at least four feet", .yes, .no, "be maintained at the foot of each bed", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "be maintained at the foot of each bed"), .review, 40834⟩,
  -- (5) Resident bedrooms shall have a floor level above the grade level adjacent to the building.
  ⟨.duty, "Resident bedrooms", .yes, .no, "have a floor level above the grade level adjacent to the building", [], (.fact "have a floor level above the grade level adjacent to the building"), .draft, 40835⟩,
  -- (6) All resident bedrooms shall be along exterior walls with window access to the exterior.
  ⟨.duty, "All resident bedrooms", .yes, .no, "be along exterior walls with window access to the exterior", [], (.fact "be along exterior walls with window access to the exterior"), .review, 40836⟩,
  -- (7) All resident bedrooms shall open directly to a main corridor and shall be permanently and clearly identified by number on or beside each entrance door.
  ⟨.duty, "All resident bedrooms", .yes, .no, "open directly to a main corridor and shall be permanently and clearly identified by number on or beside each entrance door", [], (.both (.fact "open directly to a main corridor") (.fact "be permanently and clearly identified by number on or beside each entrance door")), .review, 40837⟩,
  -- (8) Each room with more than one bed shall have cubicle curtains or equivalent built-in devices for privacy for each resident.
  ⟨.duty, "Each room with more than one bed", .yes, .no, "have cubicle curtains or equivalent built-in devices for privacy for each resident", [], (.fact "have cubicle curtains or equivalent built-in devices for privacy for each resident"), .review, 40838⟩,
  -- (9) Each resident bedroom shall contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings.
  ⟨.duty, "Each resident bedroom", .yes, .no, "contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings", [⟨"not less than two feet",.ge,2,1,"feet"⟩, ⟨"at least five feet",.ge,5,1,"feet"⟩], (.fact "contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings"), .draft, 40839⟩,
  -- In addition, either a built-in or freestanding multiple-drawer bureau not less than two feet wide with a minimum of one drawer per resident shall be provided.
  ⟨.duty, "In addition, either a built-in or freestanding multiple-drawer bureau not less than two feet wide with a minimum of one drawer per resident", .yes, .no, "be provided", [⟨"not less than two feet",.ge,2,1,"feet"⟩], (.fact "be provided"), .review, 40840⟩,
  -- (10) Each resident bedroom shall be sized and dimensioned to accommodate hospital-type beds of not less than 76 inches long and 36 inches wide, a hospital-type bedside cabinet and an easy chair or comfortable straight-back arm chair.
  ⟨.duty, "Each resident bedroom", .yes, .no, "be sized and dimensioned to accommodate hospital-type beds of not less than 76 inches long and 36 inches wide, a hospital-type bedside cabinet and an easy chair or comfortable straight-back arm chair", [⟨"not less than 76 inches",.ge,76,1,"inch"⟩], (.fact "be sized and dimensioned to accommodate hospital-type beds of not less than 76 inches long and 36 inches wide, a hospital-type bedside cabinet and an easy chair or comfortable straight-back arm chair"), .review, 40841⟩,
  -- (B) On and after April 30, 2022, resident bedrooms must adhere to the following occupancyand square footage requirements:
  ⟨.duty, "On and after April 30, 2022, resident bedrooms", .yes, .no, "adhere to the following occupancyand square footage requirements", [], (.fact "adhere to the following occupancyand square footage requirements"), .review, 40842⟩,
  -- (1) No resident bedroom shall contain more than two beds;
  ⟨.ban, "resident bedroom", .yes, .no, "contain more than two beds", [], (.fact "contain more than two beds"), .review, 40843⟩,
  -- and (2) For facilities that provide Level I, II or III care, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, affected resident bedrooms must:
  ⟨.duty, "and (2) For facilities", (.fact "that provide Level I, II or III care, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, affected resident bedrooms"), .no, "and (2) For facilities that provide Level I, II or III care, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, affected resident bedrooms must:", [], (.fact "and (2) For facilities that provide Level I, II or III care, in the event of new construction or reconstruction, as defined by CMS, of a building or nursing care unit, affected resident bedrooms must:"), .review, 40844⟩,
  -- (a) Be shaped and sized so that each bed can be placed with a minimum clearance of four feet from any lateral wall, window or radiator on the transfer side of the resident bed and three feet from any lateral wall, window or radiator on the non-transfer side of the resident bed.
  ⟨.statement, "", .yes, .no, "(a) Be shaped and sized so that each bed can be placed with a minimum clearance of four feet from any lateral wall, window or radiator on the transfer side of the resident bed and three feet from any lateral wall, window or radiator on the non-transfer side of the resident bed.", [], (.fact "(a) Be shaped and sized so that each bed can be placed with a minimum clearance of four feet from any lateral wall, window or radiator on the transfer side of the resident bed and three feet from any lateral wall, window or radiator on the non-transfer side of the resident bed."), .nonoperative, 40845⟩,
  -- In single occupancy rooms, an unobstructed passageway of at least three feet shall be maintained at the foot of each bed.
  ⟨.duty, "In single occupancy rooms, an unobstructed passageway of at least three feet", .yes, .no, "be maintained at the foot of each bed", [⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be maintained at the foot of each bed"), .review, 40846⟩,
  -- In double occupancy rooms, an unobstructed passageway of at least four feet shall be maintained at the foot of each bed.
  ⟨.duty, "In double occupancy rooms, an unobstructed passageway of at least four feet", .yes, .no, "be maintained at the foot of each bed", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "be maintained at the foot of each bed"), .review, 40847⟩,
  -- In double occupancy rooms, resident beds must be spaced at least six feet apart.
  ⟨.duty, "In double occupancy rooms, resident beds", .yes, .no, "be spaced at least six feet apart", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "be spaced at least six feet apart"), .review, 40848⟩,
  -- (b) The floor area of each of the affected resident bedrooms shall not be less than 125 square feet for single occupancyrooms and 108 square feet per bed for double occupancy rooms.
  ⟨.ban, "The floor area of each of the affected resident bedrooms", .yes, .no, "be less than 125 square feet for single occupancyrooms and 108 square feet per bed for double occupancy rooms", [], (.fact "be less than 125 square feet for single occupancyrooms and 108 square feet per bed for double occupancy rooms"), .review, 40849⟩
]
def art2766p1 : Array Rule := #[
  -- Facilities that are unable to fully comply with 105 CMR 150.320(B)(1) by April 30, 2022 must demonstrate to the Department that the licensee has made good faith efforts to comply with 105 CMR 150.320(B)(1), in accordance with Department guidelines.
  ⟨.duty, "Facilities", (.fact "that are unable to fully comply with 105 CMR 150.320(B)(1) by April 30, 2022"), .no, "demonstrate to the Department that the licensee has made good faith efforts to comply with 105 CMR 150.320(B)(1), in accordance with Department guidelines", [], (.fact "demonstrate to the Department that the licensee has made good faith efforts to comply with 105 CMR 150.320(B)(1), in accordance with Department guidelines"), .review, 40850⟩
]
def art2766 : Article := ⟨2766,"105 CMR 150.320",(art2766p0 ++ art2766p1)⟩

-- 105 CMR 150.330 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2767p0 : Array Rule := #[
  -- (A) In each unit, unless all rooms on the unit are single occupancy, one single bedroom shall be provided for occupancy by a resident requiring isolation or intensive care.
  ⟨.duty, "In each unit, one single bedroom", .yes, (.fact "unless all rooms on the unit are single occupancy"), "be provided for occupancy by a resident requiring isolation or intensive care", [], (.fact "be provided for occupancy by a resident requiring isolation or intensive care"), .review, 40851⟩,
  -- This room shall be located in close proximity to the nurse’s station and shall not have direct access with any other resident room.
  ⟨.duty, "This room", .yes, .no, "be located in close proximity to the nurse’s station and shall not have direct access with any other resident room", [], (.fact "be located in close proximity to the nurse’s station and shall not have direct access with any other resident room"), .review, 40852⟩,
  -- The room shall be included in the quota and may be generally used until such time as it is used for isolation or intensive care.
  ⟨.duty, "The room", .yes, .no, "be included in the quota and may be generally used until such time as it is used for isolation or intensive care", [], (.fact "be included in the quota and may be generally used until such time as it is used for isolation or intensive care"), .review, 40853⟩,
  -- (B) The special care room shall be provided with a separate toilet, lavatory and bathing fixture.
  ⟨.duty, "The special care room", .yes, .no, "be provided with a separate toilet, lavatory and bathing fixture", [], (.fact "be provided with a separate toilet, lavatory and bathing fixture"), .review, 40854⟩
]
def art2767 : Article := ⟨2767,"105 CMR 150.330",art2767p0⟩

-- 105 CMR 150.340 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2768p0 : Array Rule := #[
  -- (A) A nurse’s station shall be conveniently located within each nursing unit and shall be located not more than 100 feet from the entrance to any resident room.
  ⟨.duty, "A nurse’s station", .yes, .no, "be conveniently located within each nursing unit and shall be located not more than 100 feet from the entrance to any resident room", [⟨"not more than 100 feet",.le,100,1,"feet"⟩], (.both (.fact "be conveniently located within each nursing unit") (.fact "be located not more than 100 feet from the entrance to any resident room")), .review, 40855⟩,
  -- That maximum distance may be extended to 150 feet if all resident rooms are private.
  ⟨.permission, "That maximum distance", (.fact "if all resident rooms are private"), .no, "be extended to 150 feet", [], (.fact "be extended to 150 feet"), .review, 40856⟩,
  -- (B) Each nurse’s station shall be sized to accommodate nursing and other clinical staff scheduled to be present during any given shift.
  ⟨.duty, "Each nurse’s station", .yes, .no, "be sized to accommodate nursing and other clinical staff scheduled to be present during any given shift", [], (.fact "be sized to accommodate nursing and other clinical staff scheduled to be present during any given shift"), .review, 40857⟩
]
def art2768 : Article := ⟨2768,"105 CMR 150.340",art2768p0⟩

-- 105 CMR 150.350 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2769p0 : Array Rule := #[
  -- (A) A separate, locked medicine room of sufficient square footage to accommodate staff working with medications shall be provided directly off or immediately adjacent to each nurse’s station.
  ⟨.duty, "A separate, locked medicine room of sufficient square footage to accommodate staff working with medications", .yes, .no, "be provided directly off or immediately adjacent to each nurse’s station", [], (.fact "be provided directly off or immediately adjacent to each nurse’s station"), .review, 40858⟩,
  -- (B) Each medicine room shall contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water.
  ⟨.duty, "Each medicine room", .yes, .no, "contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water", [], (.fact "contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water"), .review, 40859⟩,
  -- (C) A separate locked compartment shall be provided for the storage of narcotics and other dangerous drugs.
  ⟨.duty, "A separate locked compartment", .yes, .no, "be provided for the storage of narcotics and other dangerous drugs", [], (.fact "be provided for the storage of narcotics and other dangerous drugs"), .review, 40860⟩,
  -- (D) Each medicine room shall contain a refrigerator for medication which requires refrigeration.
  ⟨.duty, "Each medicine room", .yes, .no, "contain a refrigerator for medication which requires refrigeration", [], (.fact "contain a refrigerator for medication which requires refrigeration"), .draft, 40861⟩
]
def art2769 : Article := ⟨2769,"105 CMR 150.350",art2769p0⟩

-- 105 CMR 150.360 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2770p0 : Array Rule := #[
  -- One day room solarium, sitting room or equivalent area with direct outside exposure shall be provided in each unit.
  ⟨.duty, "One day room solarium, sitting room or equivalent area with direct outside exposure", .yes, .no, "be provided in each unit", [], (.fact "be provided in each unit"), .review, 40862⟩,
  -- Each such room or area shall have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit.
  ⟨.duty, "Each such room or area", .yes, .no, "have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit", [], (.fact "have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit"), .draft, 40863⟩
]
def art2770 : Article := ⟨2770,"105 CMR 150.360",art2770p0⟩

-- 105 CMR 150.370 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2771p0 : Array Rule := #[
  -- (A) Bathing Facilities. Bathing facilities shall be provided in a ratio of not less than one per 15 residents.
  ⟨.duty, "Bathing Facilities. Bathing facilities", .yes, .no, "be provided in a ratio of not less than one per 15 residents", [], (.fact "be provided in a ratio of not less than one per 15 residents"), .review, 40864⟩,
  -- One of the bathing facilities in the long-term care facility shall be a freestanding tub.
  ⟨.construction, "One of the bathing facilities in the long-term care facility", .yes, .no, "be a freestanding tub", [], (.fact "be a freestanding tub"), .review, 40865⟩,
  -- The freestanding tub shall be accessible from two sides and one end with a minimum three-foot clearance.
  ⟨.duty, "The freestanding tub", .yes, .no, "be accessible from two sides and one end with a minimum three-foot clearance", [], (.fact "be accessible from two sides and one end with a minimum three-foot clearance"), .review, 40866⟩,
  -- The tub shall be equipped with an acceptable type bath lift, except smaller dimensions may be approved for an HB/LTCF, so long as such facilities can accommodate residents using wheelchairs.
  ⟨.duty, "The tub", .yes, (.fact "except smaller dimensions may be approved for an HB/LTCF, so long as such facilities can accommodate residents using wheelchairs"), "be equipped with an acceptable type bath lift", [], (.fact "be equipped with an acceptable type bath lift"), .review, 40867⟩,
  -- (B) Shower Construction. Shower floors shall be flush and shall be without curbs.
  ⟨.duty, "Shower Construction. Shower floors", .yes, .no, "be flush and shall be without curbs", [], (.both (.fact "be flush") (.fact "be without curbs")), .review, 40868⟩,
  -- The floor shall be sloped to the center of the shower stall.
  ⟨.duty, "The floor", .yes, .no, "be sloped to the center of the shower stall", [], (.fact "be sloped to the center of the shower stall"), .review, 40869⟩,
  -- Mixing valves and controls shall be mounted outside the shower stall.
  ⟨.duty, "Mixing valves and controls", .yes, .no, "be mounted outside the shower stall", [], (.fact "be mounted outside the shower stall"), .review, 40870⟩,
  -- Shower enclosure shall be not less than four feet by four feet or five feet wide by thirty inches deep.
  ⟨.duty, "Shower enclosure", .yes, .no, "be not less than four feet by four feet or five feet wide by thirty inches deep", [⟨"not less than four feet",.ge,4,1,"feet"⟩], (.fact "be not less than four feet by four feet or five feet wide by thirty inches deep"), .review, 40871⟩,
  -- A private dressing area adjoining each common shower enclosure shall be provided.
  ⟨.duty, "A private dressing area adjoining each common shower enclosure", .yes, .no, "be provided", [], (.fact "be provided"), .review, 40872⟩,
  -- All common toilet or bathing facilities shall be separated by solid wall partitions or dividers.
  ⟨.duty, "All common toilet or bathing facilities", .yes, .no, "be separated by solid wall partitions or dividers", [], (.fact "be separated by solid wall partitions or dividers"), .review, 40873⟩,
  -- (C) Toilets and Handwashing Facilities.
  ⟨.statement, "", .yes, .no, "(C) Toilets and Handwashing Facilities.", [], (.fact "(C) Toilets and Handwashing Facilities."), .nonoperative, 40874⟩,
  -- (1) All resident bedrooms shall be provided with at least one water closet and one lavatory.
  ⟨.duty, "All resident bedrooms", .yes, .no, "be provided with at least one water closet and one lavatory", [], (.fact "be provided with at least one water closet and one lavatory"), .review, 40875⟩,
  -- Each water closet and lavatory may be positioned between adjacent rooms.
  ⟨.permission, "Each water closet and lavatory", .yes, .no, "be positioned between adjacent rooms", [], (.fact "be positioned between adjacent rooms"), .review, 40876⟩,
  -- They must be directly accessible from each room.
  ⟨.duty, "They", .yes, .no, "be directly accessible from each room", [], (.fact "be directly accessible from each room"), .review, 40877⟩,
  -- (2) One water closet and one lavatory shall be provided for residents of each sex on each unit and shall be located in areas convenient to day rooms and any unit dining rooms.
  ⟨.duty, "One water closet and one lavatory", .yes, .no, "be provided for residents of each sex on each unit and shall be located in areas convenient to day rooms and any unit dining rooms", [], (.both (.fact "be provided for residents of each sex on each unit") (.fact "be located in areas convenient to day rooms and any unit dining rooms")), .review, 40878⟩,
  -- Such areas must be sized to accommodate residents’ wheelchairs.
  ⟨.duty, "Such areas", .yes, .no, "be sized to accommodate residents’ wheelchairs", [], (.fact "be sized to accommodate residents’ wheelchairs"), .review, 40879⟩,
  -- (3) All common toilet facilities shall be separated by solid wall partitions or dividers.
  ⟨.duty, "All common toilet facilities", .yes, .no, "be separated by solid wall partitions or dividers", [], (.fact "be separated by solid wall partitions or dividers"), .review, 40880⟩,
  -- (4) In HB/LTCFs, if each resident room does not have direct access to toilet and handwashing facilities, such facilities shall be provided and located conveniently to the resident rooms at ratios of one toilet fixture to every four residents.
  ⟨.duty, "In HB/LTCFs, such facilities", (.fact "if each resident room does not have direct access to toilet and handwashing facilities"), .no, "be provided and located conveniently to the resident rooms at ratios of one toilet fixture to every four residents", [], (.fact "be provided and located conveniently to the resident rooms at ratios of one toilet fixture to every four residents"), .review, 40881⟩,
  -- (5) In addition to the requirements of 105 CMR 150.370(C), facilities shall have sufficient equipment to meet the toileting needs of their residents.
  ⟨.duty, "In addition to the requirements of 105 CMR 150.370(C), facilities", .yes, .no, "have sufficient equipment to meet the toileting needs of their residents", [], (.fact "have sufficient equipment to meet the toileting needs of their residents"), .review, 40882⟩,
  -- (D) Grab Bars Required for Tubs, Showers, and Toilets.
  ⟨.statement, "", .yes, .no, "(D) Grab Bars Required for Tubs, Showers, and Toilets.", [], (.fact "(D) Grab Bars Required for Tubs, Showers, and Toilets."), .nonoperative, 40883⟩,
  -- All tubs, showers and toilet enclosures shall be equipped with grab bars.
  ⟨.duty, "All tubs, showers and toilet enclosures", .yes, .no, "be equipped with grab bars", [], (.fact "be equipped with grab bars"), .review, 40884⟩,
  -- Grab bars, accessories and anchorage shall meet the structural and strength requirements in 521 CMR: Architectural Access Board.
  ⟨.duty, "Grab bars, accessories and anchorage", .yes, .no, "meet the structural and strength requirements in 521 CMR: Architectural Access Board", [], (.fact "meet the structural and strength requirements in 521 CMR: Architectural Access Board"), .review, 40885⟩,
  -- (E) Hot Water Supply: Maximum Temperature.
  ⟨.statement, "", .yes, .no, "(E) Hot Water Supply: Maximum Temperature.", [], (.fact "(E) Hot Water Supply: Maximum Temperature."), .nonoperative, 40886⟩,
  -- Hot water supplied to fixtures accessible to residents shall be controlled to maintain a temperature between 110° and 120°F.
  ⟨.duty, "Hot water supplied to fixtures accessible to residents", .yes, .no, "be controlled to maintain a temperature between 110° and 120°F", [], (.fact "be controlled to maintain a temperature between 110° and 120°F"), .review, 40887⟩
]
def art2771 : Article := ⟨2771,"105 CMR 150.370",art2771p0⟩

-- 105 CMR 150.380 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2772p0 : Array Rule := #[
  -- (A) Linen Closet. A linen storage closet shall be provided in each unit for the storage of daily linen needs.
  ⟨.duty, "Linen Closet. A linen storage closet", .yes, .no, "be provided in each unit for the storage of daily linen needs", [], (.fact "be provided in each unit for the storage of daily linen needs"), .review, 40888⟩,
  -- (B) Janitor Closets. (1) One janitor’s closet shall be provided for each unit.
  ⟨.duty, "Janitor Closets. (1) One janitor’s closet", .yes, .no, "be provided for each unit", [], (.fact "be provided for each unit"), .review, 40889⟩,
  -- In no event shall there be less than one janitor’s closet per floor.
  ⟨.duty, "In no event", .yes, .no, "there be less than one janitor’s closet per floor", [], (.fact "there be less than one janitor’s closet per floor"), .draft, 40890⟩,
  -- (2) Each janitor’s closet shall contain a service sink equipped with hot and cold running water.
  ⟨.duty, "Each janitor’s closet", .yes, .no, "contain a service sink equipped with hot and cold running water", [], (.fact "contain a service sink equipped with hot and cold running water"), .review, 40891⟩,
  -- (3) Each janitor’s closet shall have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies.
  ⟨.duty, "Each janitor’s closet", .yes, .no, "have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies", [], (.fact "have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies"), .review, 40892⟩,
  -- (C) General Storage. (1) In each unit, a storage closet of at least 50-square feet shall be provided for the storage of supplies and equipment.
  ⟨.duty, "General Storage. (1) In each unit, a storage closet of at least 50-square feet", .yes, .no, "be provided for the storage of supplies and equipment", [], (.fact "be provided for the storage of supplies and equipment"), .review, 40893⟩,
  -- The clear area shall be large enough to permit easy storage of wheel chairs, lockers, resident’s lifts and other types of mechanical equipment.
  ⟨.duty, "The clear area", .yes, .no, "be large enough to permit easy storage of wheel chairs, lockers, resident’s lifts and other types of mechanical equipment", [], (.fact "be large enough to permit easy storage of wheel chairs, lockers, resident’s lifts and other types of mechanical equipment"), .review, 40894⟩,
  -- (2) Where oxygen storage is provided it shall be in accordance with the National Fire Protection Association Code.
  ⟨.duty, "", (.fact "Where oxygen storage is provided it"), .no, "be in accordance with the National Fire Protection Association Code", [], (.fact "be in accordance with the National Fire Protection Association Code"), .review, 40895⟩,
  -- (D) Smaller dimensions may be approved for HB/LTCFs and long term care facilities with 20 or fewer single occupancy resident bedrooms per unit and no multi-bed rooms.
  ⟨.permission, "Smaller dimensions", .yes, .no, "be approved for HB/LTCFs and long term care facilities with 20 or fewer single occupancy resident bedrooms per unit and no multi-bed rooms", [], (.fact "be approved for HB/LTCFs and long term care facilities with 20 or fewer single occupancy resident bedrooms per unit and no multi-bed rooms"), .review, 40896⟩
]
def art2772 : Article := ⟨2772,"105 CMR 150.380",art2772p0⟩

-- 105 CMR 150.390 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2773p0 : Array Rule := #[
  -- (A) Separate Clean and Soiled Rooms Required.
  ⟨.statement, "", .yes, .no, "(A) Separate Clean and Soiled Rooms Required.", [], (.fact "(A) Separate Clean and Soiled Rooms Required."), .nonoperative, 40897⟩,
  -- Each unit shall contain separate clean and soiled utility rooms which shall not be interconnected but shall have separate entrances off the corridor.
  ⟨.duty, "Each unit", .yes, .no, "contain separate clean and soiled utility rooms which shall not be interconnected but shall have separate entrances off the corridor", [], (.fact "contain separate clean and soiled utility rooms which shall not be interconnected but shall have separate entrances off the corridor"), .review, 40898⟩,
  -- (B) Clean Utility Room. The clean utility room shall contain wall hung and base cabinets.
  ⟨.duty, "Clean Utility Room. The clean utility room", .yes, .no, "contain wall hung and base cabinets", [], (.fact "contain wall hung and base cabinets"), .review, 40899⟩,
  -- The base cabinet shall be equipped with a counter top and sink with hot and cold running water and a gooseneck spout.
  ⟨.duty, "The base cabinet", .yes, .no, "be equipped with a counter top and sink with hot and cold running water and a gooseneck spout", [], (.fact "be equipped with a counter top and sink with hot and cold running water and a gooseneck spout"), .review, 40900⟩,
  -- The minimum area shall be 70-square feet with no dimension less than six feet.
  ⟨.duty, "The minimum area", .yes, .no, "be 70-square feet with no dimension less than six feet", [⟨"less than six feet",.lt,6,1,"feet"⟩], (.fact "be 70-square feet with no dimension less than six feet"), .review, 40901⟩,
  -- (C) Soiled Utility Room. The soiled utility room shall contain a service sink with gooseneck faucet and hot and cold running water;
  ⟨.duty, "Soiled Utility Room. The soiled utility room", .yes, .no, "contain a service sink with gooseneck faucet and hot and cold running water", [], (.fact "contain a service sink with gooseneck faucet and hot and cold running water"), .review, 40902⟩,
  -- either a clinical service sink or a device to ensure adequate waste disposal, and washing and sanitizing of equipment;
  ⟨.statement, "", .yes, .no, "either a clinical service sink or a device to ensure adequate waste disposal, and washing and sanitizing of equipment;", [], (.fact "either a clinical service sink or a device to ensure adequate waste disposal, and washing and sanitizing of equipment;"), .nonoperative, 40903⟩,
  -- and a work counter with contiguous space at least 24 inches wide and 36 inches high by four feet long.
  ⟨.statement, "", .yes, .no, "and a work counter with contiguous space at least 24 inches wide and 36 inches high by four feet long.", [⟨"at least 24 inches",.ge,24,1,"inch"⟩], (.fact "and a work counter with contiguous space at least 24 inches wide and 36 inches high by four feet long."), .nonoperative, 40904⟩,
  -- Handwashing facilities shall be provided.
  ⟨.duty, "Handwashing facilities", .yes, .no, "be provided", [], (.fact "be provided"), .review, 40905⟩,
  -- The minimum area shall be 70-square feet with no dimension less than six feet.
  ⟨.duty, "The minimum area", .yes, .no, "be 70-square feet with no dimension less than six feet", [], (.fact "be 70-square feet with no dimension less than six feet"), .review, 40906⟩,
  -- (D) Smaller dimensions maybe approved for HB/LTCFs and long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms.
  ⟨.statement, "", .yes, .no, "(D) Smaller dimensions maybe approved for HB/LTCFs and long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms.", [], (.fact "(D) Smaller dimensions maybe approved for HB/LTCFs and long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms."), .nonoperative, 40907⟩
]
def art2773 : Article := ⟨2773,"105 CMR 150.390",art2773p0⟩

-- 105 CMR 150.400 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2774p0 : Array Rule := #[
  -- Level IV units shall consist of not more than 60 beds.
  ⟨.construction, "Level IV units", .yes, .no, "consist of not more than 60 beds", [], (.fact "consist of not more than 60 beds"), .review, 40908⟩
]
def art2774 : Article := ⟨2774,"105 CMR 150.400",art2774p0⟩

-- 105 CMR 150.410 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2775p0 : Array Rule := #[
  -- All units shall have, centrally located:
  ⟨.duty, "All units", .yes, .no, "have, centrally located", [], (.fact "have, centrally located"), .review, 40909⟩,
  -- (A) a staff workstation; (B) a special care room, if applicable;
  ⟨.statement, "", .yes, .no, "(A) a staff workstation; (B) a special care room, if applicable;", [], (.fact "(A) a staff workstation; (B) a special care room, if applicable;"), .nonoperative, 40910⟩,
  -- (C) a staff toilet; (D) a medicine closet;
  ⟨.statement, "", .yes, .no, "(C) a staff toilet; (D) a medicine closet;", [], (.fact "(C) a staff toilet; (D) a medicine closet;"), .nonoperative, 40911⟩,
  -- (E) a linen storage closet; (F) a drinking fountain or water dispenser;
  ⟨.statement, "", .yes, .no, "(E) a linen storage closet; (F) a drinking fountain or water dispenser;", [], (.fact "(E) a linen storage closet; (F) a drinking fountain or water dispenser;"), .nonoperative, 40912⟩,
  -- (G) a janitor’s closet; and (H) a room for the storage of supplies and equipment.
  ⟨.statement, "", .yes, .no, "(G) a janitor’s closet; and (H) a room for the storage of supplies and equipment.", [], (.fact "(G) a janitor’s closet; and (H) a room for the storage of supplies and equipment."), .nonoperative, 40913⟩
]
def art2775 : Article := ⟨2775,"105 CMR 150.410",art2775p0⟩

-- 105 CMR 150.420 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2776p0 : Array Rule := #[
  -- (A) The floor area of resident bedrooms, excluding closet, vestibule and toilet room areas shall be not less than 125-square feet for single occupancy rooms and 90-square feet per bed for multiple occupancy rooms.
  ⟨.duty, "The floor area of resident bedrooms, excluding closet, vestibule and toilet room areas", .yes, .no, "be not less than 125-square feet for single occupancy rooms and 90-square feet per bed for multiple occupancy rooms", [], (.fact "be not less than 125-square feet for single occupancy rooms and 90-square feet per bed for multiple occupancy rooms"), .review, 40914⟩,
  -- (B) No resident bedroom shall contain more than four beds.
  ⟨.ban, "resident bedroom", .yes, .no, "contain more than four beds", [], (.fact "contain more than four beds"), .draft, 40915⟩,
  -- Multi bedrooms shall be designed to permit no more than three beds side by side parallel to the window wall.
  ⟨.duty, "Multi bedrooms", .yes, .no, "be designed to permit no more than three beds side by side parallel to the window wall", [], (.fact "be designed to permit no more than three beds side by side parallel to the window wall"), .review, 40916⟩,
  -- (C) Rooms shall be shaped and sized so each bed can be placed at least three feet from any lateral walland at least three feet from any window or radiator.
  ⟨.duty, "Rooms", .yes, .no, "be shaped and sized so each bed can be placed at least three feet from any lateral walland at least three feet from any window or radiator", [⟨"at least three feet",.ge,3,1,"feet"⟩, ⟨"at least three feet",.ge,3,1,"feet"⟩], (.fact "be shaped and sized so each bed can be placed at least three feet from any lateral walland at least three feet from any window or radiator"), .review, 40917⟩,
  -- Beds shall be spaced at least three feet from any other bed and an unobstructed passageway of at least four feet shall be maintained at the foot of each bed.
  ⟨.duty, "Beds", .yes, .no, "be spaced at least three feet from any other bed and an unobstructed passageway of at least four feet shall be maintained at the foot of each bed", [⟨"at least three feet",.ge,3,1,"feet"⟩, ⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "be spaced at least three feet from any other bed and an unobstructed passageway of at least four feet shall be maintained at the foot of each bed"), .review, 40918⟩,
  -- Variations in bed placement and dimensions shall be permitted only with the approval of the Department.
  ⟨.duty, "Variations in bed placement and dimensions", .yes, .no, "be permitted only with the approval of the Department", [], (.fact "be permitted only with the approval of the Department"), .review, 40919⟩,
  -- (D) Resident bedrooms shall have a floor level above the grade level adjacent to the building.
  ⟨.duty, "Resident bedrooms", .yes, .no, "have a floor level above the grade level adjacent to the building", [], (.fact "have a floor level above the grade level adjacent to the building"), .draft, 40920⟩,
  -- (E) All resident bedrooms shall be along exterior walls with window access to the exterior.
  ⟨.duty, "All resident bedrooms", .yes, .no, "be along exterior walls with window access to the exterior", [], (.fact "be along exterior walls with window access to the exterior"), .review, 40921⟩,
  -- (F) All resident bedrooms shall open directly to a main corridor and shall be permanently and clearly identified by a number on or beside each entrance.
  ⟨.duty, "All resident bedrooms", .yes, .no, "open directly to a main corridor and shall be permanently and clearly identified by a number on or beside each entrance", [], (.both (.fact "open directly to a main corridor") (.fact "be permanently and clearly identified by a number on or beside each entrance")), .review, 40922⟩,
  -- (G) Each room with more than one bed shall have cubicle curtains or equivalent built-in devices for privacy for each resident.
  ⟨.duty, "Each room with more than one bed", .yes, .no, "have cubicle curtains or equivalent built-in devices for privacy for each resident", [], (.fact "have cubicle curtains or equivalent built-in devices for privacy for each resident"), .review, 40923⟩,
  -- (H) Each resident bedroom shall contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings.
  ⟨.duty, "Each resident bedroom", .yes, .no, "contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings", [⟨"not less than two feet",.ge,2,1,"feet"⟩, ⟨"at least five feet",.ge,5,1,"feet"⟩], (.fact "contain closet interior space of not less than two feet by two feet per resident with at least five feet clear hanging space for the storage of personal belongings"), .draft, 40924⟩,
  -- In addition, either a built-in or free-standing multiple-drawer bureau not less than two feet wide, with a minimum of one drawer per resident, shall be provided.
  ⟨.duty, "In addition, either a built-in or free-standing multiple-drawer bureau not less than two feet wide, with a minimum of one drawer per resident", .yes, .no, "be provided", [⟨"not less than two feet",.ge,2,1,"feet"⟩], (.fact "be provided"), .review, 40925⟩,
  -- (I) Each resident bedroom shall be sized and dimensioned to accommodate household size or hospital-type bed, a bedside cabinet and an easy chair or comfortable straight-back arm chair.
  ⟨.duty, "Each resident bedroom", .yes, .no, "be sized and dimensioned to accommodate household size or hospital-type bed, a bedside cabinet and an easy chair or comfortable straight-back arm chair", [], (.fact "be sized and dimensioned to accommodate household size or hospital-type bed, a bedside cabinet and an easy chair or comfortable straight-back arm chair"), .review, 40926⟩,
  -- (J) Units shall not encompass beds on more than one floor.
  ⟨.ban, "Units", .yes, .no, "encompass beds on more than one floor", [], (.fact "encompass beds on more than one floor"), .draft, 40927⟩
]
def art2776 : Article := ⟨2776,"105 CMR 150.420",art2776p0⟩

-- 105 CMR 150.430 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2777p0 : Array Rule := #[
  -- (A) In each unit, unless all rooms on the unit are single occupancy, one single bedroom shall be available for occupancy by a resident requiring isolation.
  ⟨.duty, "In each unit, one single bedroom", .yes, (.fact "unless all rooms on the unit are single occupancy"), "be available for occupancy by a resident requiring isolation", [], (.fact "be available for occupancy by a resident requiring isolation"), .review, 40928⟩,
  -- This room shall be located in close proximity to the attendant’s station and shall not have direct access with anyother resident room.
  ⟨.duty, "This room", .yes, .no, "be located in close proximity to the attendant’s station and shall not have direct access with anyother resident room", [], (.fact "be located in close proximity to the attendant’s station and shall not have direct access with anyother resident room"), .review, 40929⟩,
  -- The room shall be included in the quota and may be generally used until such time as it is used for isolation.
  ⟨.duty, "The room", .yes, .no, "be included in the quota and may be generally used until such time as it is used for isolation", [], (.fact "be included in the quota and may be generally used until such time as it is used for isolation"), .review, 40930⟩,
  -- (B) This room shall be provided with a separate toilet, lavatory and bathing fixture.
  ⟨.duty, "This room", .yes, .no, "be provided with a separate toilet, lavatory and bathing fixture", [], (.fact "be provided with a separate toilet, lavatory and bathing fixture"), .review, 40931⟩
]
def art2777 : Article := ⟨2777,"105 CMR 150.430",art2777p0⟩

-- 105 CMR 150.440 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2778p0 : Array Rule := #[
  -- (A) An attendant’s station shall be conveniently located within each nursing unit and shall be located not more than 150 feet from the entrance to any resident room.
  ⟨.duty, "An attendant’s station", .yes, .no, "be conveniently located within each nursing unit and shall be located not more than 150 feet from the entrance to any resident room", [⟨"not more than 150 feet",.le,150,1,"feet"⟩], (.both (.fact "be conveniently located within each nursing unit") (.fact "be located not more than 150 feet from the entrance to any resident room")), .review, 40932⟩,
  -- (B) Each attendant’s station shall be sized to accommodate staff scheduled to be present during any given shift.
  ⟨.duty, "Each attendant’s station", .yes, .no, "be sized to accommodate staff scheduled to be present during any given shift", [], (.fact "be sized to accommodate staff scheduled to be present during any given shift"), .review, 40933⟩
]
def art2778 : Article := ⟨2778,"105 CMR 150.440",art2778p0⟩

-- 105 CMR 150.450 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2779p0 : Array Rule := #[
  -- (A) A medicine closet is required within Level IV directly off or immediately adjacent to the attendant’s station.
  ⟨.statement, "", .yes, .no, "(A) A medicine closet is required within Level IV directly off or immediately adjacent to the attendant’s station.", [], (.fact "(A) A medicine closet is required within Level IV directly off or immediately adjacent to the attendant’s station."), .nonoperative, 40934⟩,
  -- (B) A separate locked compartment shall be provided for the storage of narcotics and other dangerous drugs.
  ⟨.duty, "A separate locked compartment", .yes, .no, "be provided for the storage of narcotics and other dangerous drugs", [], (.fact "be provided for the storage of narcotics and other dangerous drugs"), .review, 40935⟩,
  -- (C) Each medicine closet shall contain a refrigerator for medication which requires refrigeration.
  ⟨.duty, "Each medicine closet", .yes, .no, "contain a refrigerator for medication which requires refrigeration", [], (.fact "contain a refrigerator for medication which requires refrigeration"), .draft, 40936⟩,
  -- (D) Each medicine closet shall contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water.
  ⟨.duty, "Each medicine closet", .yes, .no, "contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water", [], (.fact "contain sufficient storage space and be equipped with a counter top and a sink with hot and cold running water"), .review, 40937⟩
]
def art2779 : Article := ⟨2779,"105 CMR 150.450",art2779p0⟩

-- 105 CMR 150.460 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2780p0 : Array Rule := #[
  -- One day room, solarium, sitting room or equivalent space with direct outside exposure shall be provided in each unit.
  ⟨.duty, "One day room, solarium, sitting room or equivalent space with direct outside exposure", .yes, .no, "be provided in each unit", [], (.fact "be provided in each unit"), .review, 40938⟩,
  -- Each such room or area shall have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit.
  ⟨.duty, "Each such room or area", .yes, .no, "have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit", [], (.fact "have a minimum area of nine square feet for each bed authorized in the corresponding nursing unit"), .draft, 40939⟩
]
def art2780 : Article := ⟨2780,"105 CMR 150.460",art2780p0⟩

-- 105 CMR 150.470 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2781p0 : Array Rule := #[
  -- (A) Bathing Facilities. Level IV bathing facilities shall be provided in a ratio of not less than one per 15 residents.
  ⟨.duty, "Bathing Facilities. Level IV bathing facilities", .yes, .no, "be provided in a ratio of not less than one per 15 residents", [], (.fact "be provided in a ratio of not less than one per 15 residents"), .review, 40940⟩,
  -- A free-standing tub is not required within a Level IV Resident unit.
  ⟨.statement, "", .yes, .no, "A free-standing tub is not required within a Level IV Resident unit.", [], (.fact "A free-standing tub is not required within a Level IV Resident unit."), .nonoperative, 40941⟩,
  -- (B) Shower Construction. Shower floors shall be flush and shall be without curbs.
  ⟨.duty, "Shower Construction. Shower floors", .yes, .no, "be flush and shall be without curbs", [], (.both (.fact "be flush") (.fact "be without curbs")), .review, 40942⟩,
  -- The floor shall be sloped to the center of the shower stall.
  ⟨.duty, "The floor", .yes, .no, "be sloped to the center of the shower stall", [], (.fact "be sloped to the center of the shower stall"), .review, 40943⟩,
  -- Mixing valves and controls shall be mounted outside the shower stall.
  ⟨.duty, "Mixing valves and controls", .yes, .no, "be mounted outside the shower stall", [], (.fact "be mounted outside the shower stall"), .review, 40944⟩,
  -- Shower enclosure shall be not less than four feet by four feet or five feet wide by 30 inches deep.
  ⟨.duty, "Shower enclosure", .yes, .no, "be not less than four feet by four feet or five feet wide by 30 inches deep", [⟨"not less than four feet",.ge,4,1,"feet"⟩], (.fact "be not less than four feet by four feet or five feet wide by 30 inches deep"), .review, 40945⟩,
  -- A private dressing area adjoining each common shower enclosure shall be provided.
  ⟨.duty, "A private dressing area adjoining each common shower enclosure", .yes, .no, "be provided", [], (.fact "be provided"), .review, 40946⟩,
  -- (C) Toilet and Handwashing Facilities.
  ⟨.statement, "", .yes, .no, "(C) Toilet and Handwashing Facilities.", [], (.fact "(C) Toilet and Handwashing Facilities."), .nonoperative, 40947⟩,
  -- (1) All resident bedrooms shall be provided with at least one water closet and one lavatory.
  ⟨.duty, "All resident bedrooms", .yes, .no, "be provided with at least one water closet and one lavatory", [], (.fact "be provided with at least one water closet and one lavatory"), .review, 40948⟩,
  -- Each water closet and lavatory may be positioned between adjacent rooms.
  ⟨.permission, "Each water closet and lavatory", .yes, .no, "be positioned between adjacent rooms", [], (.fact "be positioned between adjacent rooms"), .review, 40949⟩,
  -- They shall be directly accessible from each room.
  ⟨.duty, "They", .yes, .no, "be directly accessible from each room", [], (.fact "be directly accessible from each room"), .review, 40950⟩,
  -- (2) One water closet and one lavatory shall be provided for residents of each sex in each unit and shall be located in areas convenient to day rooms and any unit dining rooms.
  ⟨.duty, "One water closet and one lavatory", .yes, .no, "be provided for residents of each sex in each unit and shall be located in areas convenient to day rooms and any unit dining rooms", [], (.both (.fact "be provided for residents of each sex in each unit") (.fact "be located in areas convenient to day rooms and any unit dining rooms")), .review, 40951⟩,
  -- Such areas shall be sized to accommodate residents’ wheelchairs.
  ⟨.duty, "Such areas", .yes, .no, "be sized to accommodate residents’ wheelchairs", [], (.fact "be sized to accommodate residents’ wheelchairs"), .review, 40952⟩,
  -- (3) All common toilet facilities shall be separated by solid wall partitions or dividers.
  ⟨.duty, "All common toilet facilities", .yes, .no, "be separated by solid wall partitions or dividers", [], (.fact "be separated by solid wall partitions or dividers"), .review, 40953⟩,
  -- (4) In addition to the requirements of 105 CMR 150.470(C), facilities shall have sufficient equipment to meet the toileting needs of their residents.
  ⟨.duty, "In addition to the requirements of 105 CMR 150.470(C), facilities", .yes, .no, "have sufficient equipment to meet the toileting needs of their residents", [], (.fact "have sufficient equipment to meet the toileting needs of their residents"), .review, 40954⟩,
  -- (D) Grab Bar Required for Tubs, Showers, and Toilets.
  ⟨.statement, "", .yes, .no, "(D) Grab Bar Required for Tubs, Showers, and Toilets.", [], (.fact "(D) Grab Bar Required for Tubs, Showers, and Toilets."), .nonoperative, 40955⟩,
  -- All tub, shower and toilet enclosures shall be equipped with grab bars.
  ⟨.duty, "All tub, shower and toilet enclosures", .yes, .no, "be equipped with grab bars", [], (.fact "be equipped with grab bars"), .review, 40956⟩,
  -- Grab bars, accessories and anchorage shall meet the structural and strength requirements in 521 CMR: Architectural Access Board.
  ⟨.duty, "Grab bars, accessories and anchorage", .yes, .no, "meet the structural and strength requirements in 521 CMR: Architectural Access Board", [], (.fact "meet the structural and strength requirements in 521 CMR: Architectural Access Board"), .review, 40957⟩,
  -- (E) Hot Water Supply. Hot water supplied to fixtures accessible to residents shall be controlled to maintain a temperature between 110° through 120°F.
  ⟨.duty, "Hot Water Supply. Hot water supplied to fixtures accessible to residents", .yes, .no, "be controlled to maintain a temperature between 110° through 120°F", [], (.fact "be controlled to maintain a temperature between 110° through 120°F"), .review, 40958⟩
]
def art2781 : Article := ⟨2781,"105 CMR 150.470",art2781p0⟩

-- 105 CMR 150.480 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2782p0 : Array Rule := #[
  -- (A) Linen Closet. A linen closet shall be provided in each unit for the storage of daily linen needs.
  ⟨.duty, "Linen Closet. A linen closet", .yes, .no, "be provided in each unit for the storage of daily linen needs", [], (.fact "be provided in each unit for the storage of daily linen needs"), .review, 40959⟩,
  -- (B) Janitor’s Closet. (1) One janitor’s closet shall be provided for each unit.
  ⟨.duty, "Janitor’s Closet. (1) One janitor’s closet", .yes, .no, "be provided for each unit", [], (.fact "be provided for each unit"), .review, 40960⟩,
  -- In no event shall there be less than one janitor’s closet per floor.
  ⟨.duty, "In no event", .yes, .no, "there be less than one janitor’s closet per floor", [], (.fact "there be less than one janitor’s closet per floor"), .draft, 40961⟩,
  -- (2) Each janitor’s closet shall contain a service sink equipped with hot and cold running water.
  ⟨.duty, "Each janitor’s closet", .yes, .no, "contain a service sink equipped with hot and cold running water", [], (.fact "contain a service sink equipped with hot and cold running water"), .review, 40962⟩,
  -- (3) Each janitor’s closet shall have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies.
  ⟨.duty, "Each janitor’s closet", .yes, .no, "have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies", [], (.fact "have adequate space for housekeeping equipment and shelving for the storage of cleaning supplies"), .review, 40963⟩,
  -- (C) General Storage. In each unit, a storage closet of at least 50-square feet shall be provided for the storage of supplies and equipment.
  ⟨.duty, "General Storage. In each unit, a storage closet of at least 50-square feet", .yes, .no, "be provided for the storage of supplies and equipment", [], (.fact "be provided for the storage of supplies and equipment"), .review, 40964⟩
]
def art2782 : Article := ⟨2782,"105 CMR 150.480",art2782p0⟩

-- 105 CMR 150.500 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2783p0 : Array Rule := #[
  -- (A) General Storage. A general storage room or rooms shall be provided in each facility with a total area of at least ten square feet per bed for 100% of the total beds authorized.
  ⟨.duty, "General Storage. A general storage room or rooms", .yes, .no, "be provided in each facility with a total area of at least ten square feet per bed for 100% of the total beds authorized", [], (.fact "be provided in each facility with a total area of at least ten square feet per bed for 100% of the total beds authorized"), .review, 40965⟩,
  -- (B) Central Food Storage. A room with a minimum of 150-square feet shall be provided for the storage of non-perishable foods.
  ⟨.duty, "Central Food Storage. A room with a minimum of 150-square feet", .yes, .no, "be provided for the storage of non-perishable foods", [], (.fact "be provided for the storage of non-perishable foods"), .review, 40966⟩,
  -- Shelves shall be non-combustible and not more than 18 inches deep and 72 inches high and two inches from the wall.
  ⟨.duty, "Shelves", .yes, .no, "be non-combustible and not more than 18 inches deep and 72 inches high and two inches from the wall", [⟨"not more than 18 inches",.le,18,1,"inch"⟩], (.fact "be non-combustible and not more than 18 inches deep and 72 inches high and two inches from the wall"), .review, 40967⟩,
  -- Food supplies shall not be stored on the floor.
  ⟨.ban, "Food supplies", .yes, .no, "be stored on the floor", [], (.fact "be stored on the floor"), .review, 40968⟩,
  -- In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services a separate storage area is not required.
  ⟨.statement, "", .yes, .no, "In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services a separate storage area is not required.", [], (.fact "In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services a separate storage area is not required."), .nonoperative, 40969⟩
]
def art2783 : Article := ⟨2783,"105 CMR 150.500",art2783p0⟩

-- 105 CMR 150.510 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2784p0 : Array Rule := #[
  -- (A) General Activity Room. (1) A general activities room shall be provided for the use of all residents.
  ⟨.duty, "General Activity Room. (1) A general activities room", .yes, .no, "be provided for the use of all residents", [], (.fact "be provided for the use of all residents"), .review, 40970⟩,
  -- The area of this room shall be at least eight square feet per bed for 100% of the total beds authorized.
  ⟨.duty, "The area of this room", .yes, .no, "be at least eight square feet per bed for 100% of the total beds authorized", [], (.fact "be at least eight square feet per bed for 100% of the total beds authorized"), .review, 40971⟩,
  -- (2) A storage closet shall be provided adjacent to the general activities room for equipment utilized in recreational, diversional and religious activities.
  ⟨.duty, "A storage closet", .yes, .no, "be provided adjacent to the general activities room for equipment utilized in recreational, diversional and religious activities", [], (.fact "be provided adjacent to the general activities room for equipment utilized in recreational, diversional and religious activities"), .review, 40972⟩,
  -- (B) Beauty Parlor and Barber Shop.
  ⟨.statement, "", .yes, .no, "(B) Beauty Parlor and Barber Shop.", [], (.fact "(B) Beauty Parlor and Barber Shop."), .nonoperative, 40973⟩,
  -- A room may be provided for the beauty parlor and barber shop.
  ⟨.permission, "A room", .yes, .no, "be provided for the beauty parlor and barber shop", [], (.fact "be provided for the beauty parlor and barber shop"), .review, 40974⟩,
  -- If provided, such a room shall have a minimum floor area of not less than 120-square feet.
  ⟨.duty, "such a room", (.fact "If provided"), .no, "have a minimum floor area of not less than 120-square feet", [], (.fact "have a minimum floor area of not less than 120-square feet"), .draft, 40975⟩,
  -- Each such room shall contain cabinet and counter space and a shampoo basin sink with a mixing faucet and attached spray.
  ⟨.duty, "Each such room", .yes, .no, "contain cabinet and counter space and a shampoo basin sink with a mixing faucet and attached spray", [], (.fact "contain cabinet and counter space and a shampoo basin sink with a mixing faucet and attached spray"), .review, 40976⟩,
  -- (C) Snack Shop. Facilities may provide a snack shop commensurate with the size of the facility.
  ⟨.permission, "Snack Shop. Facilities", .yes, .no, "provide a snack shop commensurate with the size of the facility", [], (.fact "provide a snack shop commensurate with the size of the facility"), .review, 40977⟩,
  -- (D) Gift Shop. Facilities may provide a gift shop commensurate with the size of the facility.
  ⟨.permission, "Gift Shop. Facilities", .yes, .no, "provide a gift shop commensurate with the size of the facility", [], (.fact "provide a gift shop commensurate with the size of the facility"), .review, 40978⟩
]
def art2784 : Article := ⟨2784,"105 CMR 150.510",art2784p0⟩

-- 105 CMR 150.520 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2785p0 : Array Rule := #[
  -- (A) A treatment room shall be available in each facility providing Levels I, II or III care.
  ⟨.duty, "A treatment room", .yes, .no, "be available in each facility providing Levels I, II or III care", [], (.fact "be available in each facility providing Levels I, II or III care"), .review, 40979⟩,
  -- This room may also be used by physicians as an examination room.
  ⟨.permission, "This room", .yes, .no, "also be used by physicians as an examination room", [], (.fact "also be used by physicians as an examination room"), .draft, 40980⟩,
  -- Use for any other purpose shall be approved in writing by the Department.
  ⟨.duty, "Use for any other purpose", .yes, .no, "be approved in writing by the Department", [], (.fact "be approved in writing by the Department"), .review, 40981⟩,
  -- (B) The treatment room shall have a minimum area of 125-square feet with no dimension less than ten feet.
  ⟨.duty, "The treatment room", .yes, .no, "have a minimum area of 125-square feet with no dimension less than ten feet", [], (.fact "have a minimum area of 125-square feet with no dimension less than ten feet"), .draft, 40982⟩,
  -- (C) The treatment room shall include handwashing facilities with hot and cold running water and be sized and dimensioned to accommodate a treatment table, instrument table, and locked storage cabinet.
  ⟨.inclusion, "The treatment room", .yes, .no, "handwashing facilities with hot and cold running water and be sized and dimensioned to accommodate a treatment table, instrument table, and locked storage cabinet", [], (.fact "handwashing facilities with hot and cold running water and be sized and dimensioned to accommodate a treatment table, instrument table, and locked storage cabinet"), .review, 40983⟩
]
def art2785 : Article := ⟨2785,"105 CMR 150.520",art2785p0⟩

-- 105 CMR 150.530 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2786p0 : Array Rule := #[
  -- (A) Administrative Offices. (1) Appropriate space and equipment shall be provided for administrative activities and for the storage of medical records.
  ⟨.duty, "Administrative Offices. (1) Appropriate space and equipment", .yes, .no, "be provided for administrative activities and for the storage of medical records", [], (.fact "be provided for administrative activities and for the storage of medical records"), .review, 40984⟩,
  -- (2) Separate offices of not less than 80-square feet each shall be provided for the use of the Administrator and the Director of Nurses.
  ⟨.duty, "Separate offices of not less than 80-square feet each", .yes, .no, "be provided for the use of the Administrator and the Director of Nurses", [], (.fact "be provided for the use of the Administrator and the Director of Nurses"), .review, 40985⟩,
  -- An office for the Director of Nurses is not required within a free-standing Level IV facility.
  ⟨.statement, "", .yes, .no, "An office for the Director of Nurses is not required within a free-standing Level IV facility.", [], (.fact "An office for the Director of Nurses is not required within a free-standing Level IV facility."), .nonoperative, 40986⟩,
  -- (B) Consultant Offices. (1) Consideration shall be given to provide separate rooms in Level I and II facilities for the use of full-time consultants, such as a medical director, dietitian, social worker and others.
  ⟨.duty, "Consultant Offices. (1) Consideration", .yes, .no, "be given to provide separate rooms in Level I and II facilities for the use of full-time consultants, such as a medical director, dietitian, social worker and others", [], (.fact "be given to provide separate rooms in Level I and II facilities for the use of full-time consultants, such as a medical director, dietitian, social worker and others"), .review, 40987⟩,
  -- (2) Consultant’s offices, if provided, shall be not less than 100-square feet each.
  ⟨.duty, "Consultant’s offices", (.fact "if provided"), .no, "be not less than 100-square feet each", [], (.fact "be not less than 100-square feet each"), .review, 40988⟩,
  -- (3) A room shall be provided for a dietary consultant;
  ⟨.duty, "A room", .yes, .no, "be provided for a dietary consultant", [], (.fact "be provided for a dietary consultant"), .review, 40989⟩,
  -- it shall be located convenient to the kitchen area.
  ⟨.duty, "it", .yes, .no, "be located convenient to the kitchen area", [], (.fact "be located convenient to the kitchen area"), .review, 40990⟩
]
def art2786 : Article := ⟨2786,"105 CMR 150.530",art2786p0⟩

-- 105 CMR 150.540 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2787p0 : Array Rule := #[
  -- (A) General. (1) The following rehabilitation service areas shall be permitted only in facilities providing Levels I or II Care.
  ⟨.duty, "General. (1) The following rehabilitation service areas", .yes, .no, "be permitted only in facilities providing Levels I or II Care", [], (.fact "be permitted only in facilities providing Levels I or II Care"), .review, 40991⟩,
  -- (2) Rehabilitation service areas shall be sized and arranged to the extent consistent with the program of treatment within the particular facility;
  ⟨.duty, "Rehabilitation service areas", .yes, .no, "be sized and arranged to the extent consistent with the program of treatment within the particular facility", [], (.fact "be sized and arranged to the extent consistent with the program of treatment within the particular facility"), .review, 40992⟩,
  -- however, in each case, the following are the minimums that must be provided for the types of therapy programmed.
  ⟨.duty, "however, in each case, the following are the minimums", (.fact "that"), .no, "be provided for the types of therapy programmed", [], (.fact "be provided for the types of therapy programmed"), .review, 40993⟩,
  -- (3) Physical environment for rehabilitation service programs also providing services to outpatients shall include:
  ⟨.inclusion, "Physical environment for rehabilitation service programs also providing services to outpatients", .yes, .no, "(3) Physical environment for rehabilitation service programs also providing services to outpatients shall include:", [], (.fact "(3) Physical environment for rehabilitation service programs also providing services to outpatients shall include:"), .review, 40994⟩,
  -- (a) direct entrance from the outside or direct access from the main lobby that is accessible to persons with disabilities;
  ⟨.statement, "", .yes, .no, "(a) direct entrance from the outside or direct access from the main lobby that is accessible to persons with disabilities;", [], (.fact "(a) direct entrance from the outside or direct access from the main lobby that is accessible to persons with disabilities;"), .nonoperative, 40995⟩,
  -- (b) parking convenient to the entrance to the rehabilitation program area;
  ⟨.statement, "", .yes, .no, "(b) parking convenient to the entrance to the rehabilitation program area;", [], (.fact "(b) parking convenient to the entrance to the rehabilitation program area;"), .nonoperative, 40996⟩,
  -- (c) resident and staff toilet rooms conveniently located near the rehabilitation service program areas;
  ⟨.statement, "", .yes, .no, "(c) resident and staff toilet rooms conveniently located near the rehabilitation service program areas;", [], (.fact "(c) resident and staff toilet rooms conveniently located near the rehabilitation service program areas;"), .nonoperative, 40997⟩,
  -- these toilet rooms must be separate from those serving nursing units;
  ⟨.duty, "these toilet rooms", .yes, .no, "be separate from those serving nursing units", [], (.fact "be separate from those serving nursing units"), .review, 40998⟩,
  -- (d) adequate waiting and reception areas;
  ⟨.statement, "", .yes, .no, "(d) adequate waiting and reception areas;", [], (.fact "(d) adequate waiting and reception areas;"), .nonoperative, 40999⟩,
  -- (e) record storage; and (f) office space.
  ⟨.statement, "", .yes, .no, "(e) record storage; and (f) office space.", [], (.fact "(e) record storage; and (f) office space."), .nonoperative, 41000⟩,
  -- (4) The following equipment shall be provided in rehabilitation areas:
  ⟨.duty, "The following equipment", .yes, .no, "be provided in rehabilitation areas", [], (.fact "be provided in rehabilitation areas"), .review, 41001⟩,
  -- (a) treatment table, footstool and chairs;
  ⟨.statement, "", .yes, .no, "(a) treatment table, footstool and chairs;", [], (.fact "(a) treatment table, footstool and chairs;"), .nonoperative, 41002⟩,
  -- (b) adequate linen supply; (c) sanitary waste containers;
  ⟨.statement, "", .yes, .no, "(b) adequate linen supply; (c) sanitary waste containers;", [], (.fact "(b) adequate linen supply; (c) sanitary waste containers;"), .nonoperative, 41003⟩,
  -- (d) hamper for soiled linen; (e) curtains or cubicles to assure privacy;
  ⟨.statement, "", .yes, .no, "(d) hamper for soiled linen; (e) curtains or cubicles to assure privacy;", [], (.fact "(d) hamper for soiled linen; (e) curtains or cubicles to assure privacy;"), .nonoperative, 41004⟩,
  -- and (f) desk or table and chair for clerical use.
  ⟨.statement, "", .yes, .no, "and (f) desk or table and chair for clerical use.", [], (.fact "and (f) desk or table and chair for clerical use."), .nonoperative, 41005⟩,
  -- (B) Physical Therapy Room. (1) Physical therapy rooms shall have a minimum floor area of 200-square feet with a minimum dimension of not less than ten feet.
  ⟨.duty, "Physical Therapy Room. (1) Physical therapy rooms", .yes, .no, "have a minimum floor area of 200-square feet with a minimum dimension of not less than ten feet", [⟨"not less than ten feet",.ge,10,1,"feet"⟩], (.fact "have a minimum floor area of 200-square feet with a minimum dimension of not less than ten feet"), .draft, 41006⟩,
  -- (2) Physical therapy rooms shall be provided with a closet for the storage of supplies and equipment and a handwashing sink with hot and cold running water.
  ⟨.duty, "Physical therapy rooms", .yes, .no, "be provided with a closet for the storage of supplies and equipment and a handwashing sink with hot and cold running water", [], (.fact "be provided with a closet for the storage of supplies and equipment and a handwashing sink with hot and cold running water"), .review, 41007⟩,
  -- (3) Additional space maybe required to accommodate the outpatient rehabilitation services.
  ⟨.statement, "", .yes, .no, "(3) Additional space maybe required to accommodate the outpatient rehabilitation services.", [], (.fact "(3) Additional space maybe required to accommodate the outpatient rehabilitation services."), .nonoperative, 41008⟩,
  -- The physical therapy room shall include provisions for privacy.
  ⟨.inclusion, "The physical therapy room", .yes, .no, "provisions for privacy", [], (.fact "provisions for privacy"), .draft, 41009⟩,
  -- Dressing facilities and lockers shall be provided for outpatient use.
  ⟨.duty, "Dressing facilities and lockers", .yes, .no, "be provided for outpatient use", [], (.fact "be provided for outpatient use"), .review, 41010⟩
]
def art2787 : Article := ⟨2787,"105 CMR 150.540",art2787p0⟩

-- 105 CMR 150.550 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2788p0 : Array Rule := #[
  -- (A) Toilets, including washing facilities, shall be provided for visitors and staff separate from those facilities used by residents.
  ⟨.duty, "Toilets, including washing facilities", .yes, .no, "be provided for visitors and staff separate from those facilities used by residents", [], (.fact "be provided for visitors and staff separate from those facilities used by residents"), .review, 41011⟩,
  -- (B) Visitor’s toilets shall be convenientlylocated and accessible to the normal visitors’ entrance and lobby.
  ⟨.duty, "Visitor’s toilets", .yes, .no, "be convenientlylocated and accessible to the normal visitors’ entrance and lobby", [], (.fact "be convenientlylocated and accessible to the normal visitors’ entrance and lobby"), .review, 41012⟩,
  -- This toilet room may also serve administrative staff.
  ⟨.permission, "This toilet room", .yes, .no, "also serve administrative staff", [], (.fact "also serve administrative staff"), .draft, 41013⟩,
  -- (C) Staff toilets shall be located in close proximity to the kitchens and employees’ locker rooms.
  ⟨.duty, "Staff toilets", .yes, .no, "be located in close proximity to the kitchens and employees’ locker rooms", [], (.fact "be located in close proximity to the kitchens and employees’ locker rooms"), .review, 41014⟩,
  -- Kitchen toilets shall not open directly into food preparation areas and shall not be open to visitors.
  ⟨.ban, "Kitchen toilets", .yes, .no, "open directly into food preparation areas and shall not be open to visitors", [], (.fact "open directly into food preparation areas and shall not be open to visitors"), .review, 41015⟩,
  -- (D) Visitors and staff toilets shall have toilet paper holders, paper towel dispensers, soap dispensers and mirrors.
  ⟨.duty, "Visitors and staff toilets", .yes, .no, "have toilet paper holders, paper towel dispensers, soap dispensers and mirrors", [], (.fact "have toilet paper holders, paper towel dispensers, soap dispensers and mirrors"), .review, 41016⟩,
  -- (E) At least one public toilet room must be sized and appointed to accommodate the physically disabled.
  ⟨.duty, "At least one public toilet room", .yes, .no, "be sized and appointed to accommodate the physically disabled", [], (.fact "be sized and appointed to accommodate the physically disabled"), .review, 41017⟩
]
def art2788 : Article := ⟨2788,"105 CMR 150.550",art2788p0⟩

-- 105 CMR 150.560 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2789p0 : Array Rule := #[
  -- Each facility must designate a kitchen that meets the following requirements:
  ⟨.duty, "Each facility", .yes, .no, "designate a kitchen that meets the following requirements", [], (.fact "designate a kitchen that meets the following requirements"), .review, 41018⟩,
  -- (A) A handwashing sink with hot and cold running water shall be provided together with disposable towels and towel dispenser and a soap dispenser.
  ⟨.duty, "A handwashing sink with hot and cold running water", .yes, .no, "be provided together with disposable towels and towel dispenser and a soap dispenser", [], (.fact "be provided together with disposable towels and towel dispenser and a soap dispenser"), .review, 41019⟩,
  -- (B) A double-compartment sink with hot and cold running water and an attached 30-inch drain board and backsplash for the preparation and cleaning of fresh vegetables.
  ⟨.statement, "", .yes, .no, "(B) A double-compartment sink with hot and cold running water and an attached 30-inch drain board and backsplash for the preparation and cleaning of fresh vegetables.", [], (.fact "(B) A double-compartment sink with hot and cold running water and an attached 30-inch drain board and backsplash for the preparation and cleaning of fresh vegetables."), .nonoperative, 41020⟩,
  -- (C) A triple-compartment sink with hot and cold running water and an attached 30-inch drain board on each side, with backsplash, shall be provided for the washing of pots and pans.
  ⟨.duty, "A triple-compartment sink with hot and cold running water and an attached 30-inch drain board on each side, with backsplash", .yes, .no, "be provided for the washing of pots and pans", [], (.fact "be provided for the washing of pots and pans"), .review, 41021⟩,
  -- (D) The kitchen floor shall have a floor drain equipped with a grease trap and a backup flow check valve.
  ⟨.duty, "The kitchen floor", .yes, .no, "have a floor drain equipped with a grease trap and a backup flow check valve", [], (.fact "have a floor drain equipped with a grease trap and a backup flow check valve"), .review, 41022⟩,
  -- (E) A separate dishwashing area containing a commercial dishwasher with attached dirty and clean work counters shall be provided.
  ⟨.duty, "A separate dishwashing area containing a commercial dishwasher with attached dirty and clean work counters", .yes, .no, "be provided", [], (.fact "be provided"), .review, 41023⟩,
  -- Access of food carts containing soiled dishware shall not be through the food preparation area.
  ⟨.ban, "Access of food carts containing soiled dishware", .yes, .no, "be through the food preparation area", [], (.fact "be through the food preparation area"), .review, 41024⟩,
  -- The dishwasher shall be equipped with a grease trap.
  ⟨.duty, "The dishwasher", .yes, .no, "be equipped with a grease trap", [], (.fact "be equipped with a grease trap"), .review, 41025⟩,
  -- A separate entrance to the dishwashing area shall be provided.
  ⟨.duty, "A separate entrance to the dishwashing area", .yes, .no, "be provided", [], (.fact "be provided"), .review, 41026⟩,
  -- (F) Dumbwaiters, when provided, shall open into nourishment kitchens or dining rooms and shall be used exclusively for food transportation.
  ⟨.duty, "Dumbwaiters", (.fact "when provided"), .no, "open into nourishment kitchens or dining rooms and shall be used exclusively for food transportation", [], (.both (.fact "open into nourishment kitchens or dining rooms") (.fact "be used exclusively for food transportation")), .review, 41027⟩,
  -- (G) The rear of all equipment not flush and sealed to the wall shall be at least eight inches from the wall.
  ⟨.duty, "The rear of all equipment not flush and sealed to the wall", .yes, .no, "be at least eight inches from the wall", [⟨"at least eight inches",.ge,8,1,"inch"⟩], (.fact "be at least eight inches from the wall"), .review, 41028⟩,
  -- Not less than eight inches of clear space shall be provided between separately installed units.
  ⟨.duty, "Not less than eight inches of clear space", .yes, .no, "be provided between separately installed units", [⟨"Not less than eight inches",.ge,8,1,"inch"⟩], (.fact "be provided between separately installed units"), .review, 41029⟩,
  -- If units are to be joined, a filler strip must be used.
  ⟨.duty, "a filler strip", (.fact "If units are to be joined"), .no, "be used", [], (.fact "be used"), .review, 41030⟩,
  -- The minimum aisle width shall be 42 inches;
  ⟨.duty, "The minimum aisle width", .yes, .no, "be 42 inches", [], (.fact "be 42 inches"), .review, 41031⟩,
  -- except areas where mobile equipment is used shall have a minimum aisle widthof 60 inches.
  ⟨.duty, "", .yes, (.fact "except areas where mobile equipment is used"), "have a minimum aisle widthof 60 inches", [], (.fact "have a minimum aisle widthof 60 inches"), .review, 41032⟩,
  -- (H) Traffic through the food service department shall be limited to authorized personnel.
  ⟨.duty, "Traffic through the food service department", .yes, .no, "be limited to authorized personnel", [], (.fact "be limited to authorized personnel"), .review, 41033⟩,
  -- Food receiving shall be in a separate area with space for scales and counters.
  ⟨.duty, "Food receiving", .yes, .no, "be in a separate area with space for scales and counters", [], (.fact "be in a separate area with space for scales and counters"), .review, 41034⟩,
  -- (I) A separate and defined area shall be provided for food cart washing, if food carts are used on the unit.
  ⟨.duty, "A separate and defined area", (.fact "if food carts are used on the unit"), .no, "be provided for food cart washing", [], (.fact "be provided for food cart washing"), .review, 41035⟩,
  -- (J) A separate janitor’s closet shall be provided specifically for the kitchen use.
  ⟨.duty, "A separate janitor’s closet", .yes, .no, "be provided specifically for the kitchen use", [], (.fact "be provided specifically for the kitchen use"), .review, 41036⟩,
  -- (K) In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services, a separate central kitchen is not required.
  ⟨.statement, "", .yes, .no, "(K) In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services, a separate central kitchen is not required.", [], (.fact "(K) In the case of HB/LTCFs, if the hospital and the long-term care facility share dietary services, a separate central kitchen is not required."), .nonoperative, 41037⟩
]
def art2789 : Article := ⟨2789,"105 CMR 150.560",art2789p0⟩

-- 105 CMR 150.570 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2790p0 : Array Rule := #[
  -- (A) A minimum of ten square feet per bed for 100% of total authorized beds shall be provided for resident dining areas.
  ⟨.duty, "A minimum of ten square feet per bed for 100% of total authorized beds", .yes, .no, "be provided for resident dining areas", [], (.fact "be provided for resident dining areas"), .review, 41038⟩,
  -- (B) A separate dining room shall be provided for staff and employees.
  ⟨.duty, "A separate dining room", .yes, .no, "be provided for staff and employees", [], (.fact "be provided for staff and employees"), .review, 41039⟩
]
def art2790 : Article := ⟨2790,"105 CMR 150.570",art2790p0⟩

-- 105 CMR 150.580 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2791p0 : Array Rule := #[
  -- (A) A nourishment kitchen room or alcove shall be conveniently located on each floor.
  ⟨.duty, "A nourishment kitchen room or alcove", .yes, .no, "be conveniently located on each floor", [], (.fact "be conveniently located on each floor"), .review, 41040⟩,
  -- (B) The nourishment kitchen shall contain a refrigerator, microwave oven, a toaster, a sink with hot and cold running water, and storage cabinets.
  ⟨.duty, "The nourishment kitchen", .yes, .no, "contain a refrigerator, microwave oven, a toaster, a sink with hot and cold running water, and storage cabinets", [], (.fact "contain a refrigerator, microwave oven, a toaster, a sink with hot and cold running water, and storage cabinets"), .review, 41041⟩,
  -- (C) In the case of HB/LTCFs, a nourishment kitchen shall be provided on each unit.
  ⟨.duty, "a nourishment kitchen", (.fact "In the case of HB/LTCFs"), .no, "be provided on each unit", [], (.fact "be provided on each unit"), .review, 41042⟩
]
def art2791 : Article := ⟨2791,"105 CMR 150.580",art2791p0⟩

-- 105 CMR 150.590 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2792p0 : Array Rule := #[
  -- (A) When total laundry service is to be performed on the premises, sufficient space and equipment for such service shall be provided.
  ⟨.duty, "sufficient space and equipment for such service", (.fact "When total laundry service is to be performed on the premises"), .no, "be provided", [], (.fact "be provided"), .review, 41043⟩,
  -- (B) When total laundry service is not to be performed on the premises, a laundry room of not less than 70-square feet shall be provided.
  ⟨.duty, "a laundry room of not less than 70-square feet", (.fact "When total laundry service is not to be performed on the premises"), .no, "be provided", [], (.fact "be provided"), .review, 41044⟩,
  -- Each such room shall contain a washer, a dryer, a double-compartment tub and shelving for the storage of soaps, bleaches and other laundry supplies.
  ⟨.duty, "Each such room", .yes, .no, "contain a washer, a dryer, a double-compartment tub and shelving for the storage of soaps, bleaches and other laundry supplies", [], (.fact "contain a washer, a dryer, a double-compartment tub and shelving for the storage of soaps, bleaches and other laundry supplies"), .review, 41045⟩,
  -- (C) In the case of HB/LTCFs, if the hospital and the long-term care facility share laundry services, a separate central laundry is not required.
  ⟨.statement, "", .yes, .no, "(C) In the case of HB/LTCFs, if the hospital and the long-term care facility share laundry services, a separate central laundry is not required.", [], (.fact "(C) In the case of HB/LTCFs, if the hospital and the long-term care facility share laundry services, a separate central laundry is not required."), .nonoperative, 41046⟩,
  -- (D) Linen Storage. (1) A central linen room shall be provided within each facility with a clear area of at least six feet by nine feet.
  ⟨.duty, "Linen Storage. (1) A central linen room", .yes, .no, "be provided within each facility with a clear area of at least six feet by nine feet", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.fact "be provided within each facility with a clear area of at least six feet by nine feet"), .review, 41047⟩,
  -- Shelving of at least 18 inches in depths shall be provided.
  ⟨.duty, "Shelving of at least 18 inches in depths", .yes, .no, "be provided", [⟨"at least 18 inches",.ge,18,1,"inch"⟩], (.fact "be provided"), .review, 41048⟩,
  -- (2) A central soiled linen room shall be provided within each facility with a clear area of at least six feet by nine feet and shall be equipped with handwashing facilities.
  ⟨.duty, "A central soiled linen room", .yes, .no, "be provided within each facility with a clear area of at least six feet by nine feet and shall be equipped with handwashing facilities", [⟨"at least six feet",.ge,6,1,"feet"⟩], (.both (.fact "be provided within each facility with a clear area of at least six feet by nine feet") (.fact "be equipped with handwashing facilities")), .review, 41049⟩,
  -- (3) Laundry chutes, when provided, shall terminate in the soiled linen room.
  ⟨.duty, "Laundry chutes", (.fact "when provided"), .no, "terminate in the soiled linen room", [], (.fact "terminate in the soiled linen room"), .review, 41050⟩,
  -- Sufficient space shall be provided to accommodate a laundry hamper.
  ⟨.duty, "Sufficient space", .yes, .no, "be provided to accommodate a laundry hamper", [], (.fact "be provided to accommodate a laundry hamper"), .review, 41051⟩,
  -- (4) The soiled linen room must be adjacent to the laundry room if total laundry service is to be performed on the premises.
  ⟨.duty, "The soiled linen room", (.fact "if total laundry service is to be performed on the premises"), .no, "be adjacent to the laundry room", [], (.fact "be adjacent to the laundry room"), .review, 41052⟩,
  -- (5) Smaller dimensions may be approved for a long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms.
  ⟨.permission, "Smaller dimensions", .yes, .no, "be approved for a long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms", [], (.fact "be approved for a long term care facility with 20 or fewer single-occupancy resident bedrooms per unit and no multi-bed rooms"), .review, 41053⟩
]
def art2792 : Article := ⟨2792,"105 CMR 150.590",art2792p0⟩

-- 105 CMR 150.600 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2793p0 : Array Rule := #[
  -- (A) Corridors. (1) Corridors in areas used primarily by residents in nursing homes shall not be less than eight feet wide.
  ⟨.ban, "Corridors. (1) Corridors in areas used primarily by residents in nursing homes", .yes, .no, "be less than eight feet wide", [⟨"less than eight feet",.lt,8,1,"feet"⟩], (.fact "be less than eight feet wide"), .review, 41054⟩,
  -- Corridor width in all other corridors shall comply with 780 CMR 10.00: Means of Egress and International Building Code section 1018.2. (2) Existing corridors in an HB/LTCF may be retained as long as they are at least four feet wide.
  ⟨.duty, "Corridor width in all other corridors", .yes, .no, "comply with 780 CMR 10.00: Means of Egress and International Building Code section 1018.2. (2) Existing corridors in an HB/LTCF may be retained as long as they are at least four feet wide", [⟨"at least four feet",.ge,4,1,"feet"⟩], (.fact "comply with 780 CMR 10.00: Means of Egress and International Building Code section 1018.2. (2) Existing corridors in an HB/LTCF may be retained as long as they are at least four feet wide"), .review, 41055⟩,
  -- (B) Handrails shall be provided on both sides of corridors.
  ⟨.duty, "Handrails", .yes, .no, "be provided on both sides of corridors", [], (.fact "be provided on both sides of corridors"), .review, 41056⟩,
  -- Handrails shall be firmly anchored and shall not project more than 3½ inches into the required minimum width of the corridor and shall be no less than 30 inches above the finished floor.
  ⟨.duty, "Handrails", .yes, .no, "be firmly anchored and shall not project more than 3½ inches into the required minimum width of the corridor and shall be no less than 30 inches above the finished floor", [⟨"no less than 30 inches",.ge,30,1,"inch"⟩], (.fact "be firmly anchored and shall not project more than 3½ inches into the required minimum width of the corridor and shall be no less than 30 inches above the finished floor"), .review, 41057⟩,
  -- They shall have curved returns. (C) A facility shall not permit the installation of any fixed appurtenance with may become an obstacle to traffic or reduce the required minimum width of corridor, ramp or stair.
  ⟨.duty, "They", .yes, .no, "have curved returns. (C) A facility shall not permit the installation of any fixed appurtenance with may become an obstacle to traffic or reduce the required minimum width of corridor, ramp or stair", [], (.fact "have curved returns. (C) A facility shall not permit the installation of any fixed appurtenance with may become an obstacle to traffic or reduce the required minimum width of corridor, ramp or stair"), .review, 41058⟩
]
def art2793 : Article := ⟨2793,"105 CMR 150.600",art2793p0⟩

-- 105 CMR 150.610 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2794p0 : Array Rule := #[
  -- (A) Width of interior ramps in areas used by residents shall conform to width under 105 CMR 150.600(A).
  ⟨.duty, "Width of interior ramps in areas used by residents", .yes, .no, "conform to width under 105 CMR 150.600(A)", [], (.fact "conform to width under 105 CMR 150.600(A)"), .review, 41059⟩,
  -- Outside ramps shall be not less than four feet in width.
  ⟨.duty, "Outside ramps", .yes, .no, "be not less than four feet in width", [⟨"not less than four feet",.ge,4,1,"feet"⟩], (.fact "be not less than four feet in width"), .review, 41060⟩,
  -- (B) Ramp surfaces shall be constructed and maintained in such a manner as to prevent slipping thereon.
  ⟨.duty, "Ramp surfaces", .yes, .no, "be constructed and maintained in such a manner as to prevent slipping thereon", [], (.fact "be constructed and maintained in such a manner as to prevent slipping thereon"), .review, 41061⟩,
  -- (C) Street or ground floors having exits to the exterior above grade shall have at least one ramp leading to grade to accommodate residents using wheelchair and litter residents.
  ⟨.duty, "Street or ground floors having exits to the exterior above grade", .yes, .no, "have at least one ramp leading to grade to accommodate residents using wheelchair and litter residents", [], (.fact "have at least one ramp leading to grade to accommodate residents using wheelchair and litter residents"), .review, 41062⟩,
  -- (D) Handrails shall be provided on both sides of all ramps.
  ⟨.duty, "Handrails", .yes, .no, "be provided on both sides of all ramps", [], (.fact "be provided on both sides of all ramps"), .review, 41063⟩,
  -- Specification as to height, anchorage and curved returns as listed in 105 CMR 150.600(B) shall apply.
  ⟨.construction, "Specification as to height, anchorage and curved returns as listed in 105 CMR 150.600(B)", .yes, .no, "apply", [], (.fact "apply"), .review, 41064⟩,
  -- (E) Ramps shall have a gradient of not greater than 8%.
  ⟨.duty, "Ramps", .yes, .no, "have a gradient of not greater than 8%", [], (.fact "have a gradient of not greater than 8%"), .draft, 41065⟩
]
def art2794 : Article := ⟨2794,"105 CMR 150.610",art2794p0⟩

-- 105 CMR 150.620 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2795p0 : Array Rule := #[
  -- (A) Surfaces of treads and landings shall be constructed and maintained so as to prevent slipping.
  ⟨.duty, "Surfaces of treads and landings", .yes, .no, "be constructed and maintained so as to prevent slipping", [], (.fact "be constructed and maintained so as to prevent slipping"), .review, 41066⟩,
  -- (B) Handrails shall be provided on both sides of all indoor and outdoor stairways.
  ⟨.duty, "Handrails", .yes, .no, "be provided on both sides of all indoor and outdoor stairways", [], (.fact "be provided on both sides of all indoor and outdoor stairways"), .review, 41067⟩,
  -- Specifications as to height, width and anchorage as listed in 105 CMR 150.600(B) shall apply.
  ⟨.construction, "Specifications as to height, width and anchorage as listed in 105 CMR 150.600(B)", .yes, .no, "apply", [], (.fact "apply"), .review, 41068⟩,
  -- They shall have curved returns. (C) Steps in stairways shall not have abrupt (square) nosing, and risers shall be tapered back approximately 1½ inches at bottom of each riser.
  ⟨.duty, "They", .yes, .no, "have curved returns. (C) Steps in stairways shall not have abrupt (square) nosing, and risers shall be tapered back approximately 1½ inches at bottom of each riser", [], (.fact "have curved returns. (C) Steps in stairways shall not have abrupt (square) nosing, and risers shall be tapered back approximately 1½ inches at bottom of each riser"), .review, 41069⟩,
  -- Risers where possible should not exceed seven inches.
  ⟨.procedure, "Risers", (.fact "where possible"), .no, "exceed seven inches", [], (.fact "exceed seven inches"), .review, 41070⟩
]
def art2795 : Article := ⟨2795,"105 CMR 150.620",art2795p0⟩

-- 105 CMR 150.630 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2796p0 : Array Rule := #[
  -- (A) All doors used by residents shall be swing-type at least 41.5 inches in clear width except toilet room doors which shall be at least 32 inches in clear width and, if in-swinging, have pivots and manually operated emergency release.
  ⟨.duty, "All doors used by residents", .yes, (.fact "except toilet room doors which shall be at least 32 inches in clear width and, if in-swinging, have pivots and manually operated emergency release"), "be swing-type at least 41.5 inches in clear width", [⟨"at least 32 inches",.ge,32,1,"inch"⟩], (.fact "be swing-type at least 41.5 inches in clear width"), .review, 41071⟩,
  -- Doors in exit stairway enclosures shall be at least 32 inches in clear width.
  ⟨.duty, "Doors in exit stairway enclosures", .yes, .no, "be at least 32 inches in clear width", [⟨"at least 32 inches",.ge,32,1,"inch"⟩], (.fact "be at least 32 inches in clear width"), .review, 41072⟩,
  -- Resident toilet room doors shall be allowed to be surface mounted sliding doors provided that their specifications comply with the Life Safety Code.
  ⟨.duty, "Resident toilet room doors", (.fact "provided that their specifications comply with the Life Safety Code"), .no, "be allowed to be surface mounted sliding doors", [], (.fact "be allowed to be surface mounted sliding doors"), .review, 41073⟩,
  -- (B) Locks shall not be installed on doors used by residents, unless each lock can be operated without key or tools on both sides of the door.
  ⟨.ban, "Locks", .yes, (.fact "unless each lock can be operated without key or tools on both sides of the door"), "be installed on doors used by residents", [], (.fact "be installed on doors used by residents"), .review, 41074⟩,
  -- (C) All outside doors and doorways shall be made draft-free by the installation of weather stripping or caulking material.
  ⟨.duty, "All outside doors and doorways", .yes, .no, "be made draft-free by the installation of weather stripping or caulking material", [], (.fact "be made draft-free by the installation of weather stripping or caulking material"), .review, 41075⟩,
  -- (D) Kitchen doors shall be a minimum of 42 inches wide.
  ⟨.construction, "Kitchen doors", .yes, .no, "be a minimum of 42 inches wide", [], (.fact "be a minimum of 42 inches wide"), .review, 41076⟩
]
def art2796 : Article := ⟨2796,"105 CMR 150.630",art2796p0⟩

-- 105 CMR 150.640 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2797p0 : Array Rule := #[
  -- (A) The total glass area of windows in each resident room shall be not less than 10% of the entire floor area of such room.
  ⟨.duty, "The total glass area of windows in each resident room", .yes, .no, "be not less than 10% of the entire floor area of such room", [], (.fact "be not less than 10% of the entire floor area of such room"), .review, 41077⟩,
  -- (B) In order to furnish natural fresh air, the windows in each resident bedroom shall be operable.
  ⟨.duty, "In order to furnish natural fresh air, the windows in each resident bedroom", .yes, .no, "be operable", [], (.fact "be operable"), .review, 41078⟩,
  -- Exceptions to this standard will be considered in cases of fully air conditioned facilities or areas.
  ⟨.procedure, "Exceptions to this standard", .yes, .no, "be considered in cases of fully air conditioned facilities or areas", [], (.fact "be considered in cases of fully air conditioned facilities or areas"), .review, 41079⟩,
  -- (C) Windows with sills less than 30 inches from the finished floor shall be provided with readily removable window guards or special safety beams for the protection of residents.
  ⟨.duty, "Windows with sills less than 30 inches from the finished floor", .yes, .no, "be provided with readily removable window guards or special safety beams for the protection of residents", [⟨"less than 30 inches",.lt,30,1,"inch"⟩], (.fact "be provided with readily removable window guards or special safety beams for the protection of residents"), .review, 41080⟩,
  -- (D) Operable windows shall be provided with screens constructed from not less than 16 mesh wire screening.
  ⟨.duty, "Operable windows", .yes, .no, "be provided with screens constructed from not less than 16 mesh wire screening", [], (.fact "be provided with screens constructed from not less than 16 mesh wire screening"), .review, 41081⟩,
  -- (E) All outside windows shall be made draft-free by the installation of either weather stripping or caulking material.
  ⟨.duty, "All outside windows", .yes, .no, "be made draft-free by the installation of either weather stripping or caulking material", [], (.fact "be made draft-free by the installation of either weather stripping or caulking material"), .review, 41082⟩
]
def art2797 : Article := ⟨2797,"105 CMR 150.640",art2797p0⟩

-- 105 CMR 150.650 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2798p0 : Array Rule := #[
  -- Carpet or carpet assemblies, where installed, shall be wall-to-wall and may be provided in all areas except those normallyconsidered to be "wet areas", such as laundries, bathrooms, utility rooms, kitchens.
  ⟨.duty, "Carpet or carpet assemblies", (.fact "where installed"), (.fact "except those normallyconsidered to be \"wet areas\", such as laundries, bathrooms, utility rooms, kitchens"), "be wall-to-wall and may be provided in all areas", [], (.fact "be wall-to-wall and may be provided in all areas"), .review, 41083⟩
]
def art2798 : Article := ⟨2798,"105 CMR 150.650",art2798p0⟩

-- 105 CMR 150.660 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2799p0 : Array Rule := #[
  -- (A) Interior finished surfaces shall conform to local and state codes and to 105 CMR 150.000.
  ⟨.duty, "Interior finished surfaces", .yes, .no, "conform to local and state codes and to 105 CMR 150.000", [], (.fact "conform to local and state codes and to 105 CMR 150.000"), .review, 41084⟩,
  -- (B) Interior wall surfaces of all areas assigned for resident housing, care, and recreation, exclusive of shower enclosures, kitchen, food preparation areas, dishwashing areas, bathrooms, toilets, utility rooms, and nourishment kitchens, shall be finished with a smooth, non-absorbent, washable surface.
  ⟨.duty, "Interior wall surfaces of all areas assigned for resident housing, care, and recreation, exclusive of shower enclosures, kitchen, food preparation areas, dishwashing areas, bathrooms, toilets, utility rooms, and nourishment kitchens", .yes, .no, "be finished with a smooth, non-absorbent, washable surface", [], (.fact "be finished with a smooth, non-absorbent, washable surface"), .review, 41085⟩,
  -- Walls of kitchens, food preparation areas, bathrooms, toilets utility rooms, nourishment kitchen and dishwashing areas shall be finished to a height of at least 72 inches from the finished floor with an impervious material.
  ⟨.duty, "Walls of kitchens, food preparation areas, bathrooms, toilets utility rooms, nourishment kitchen and dishwashing areas", .yes, .no, "be finished to a height of at least 72 inches from the finished floor with an impervious material", [⟨"at least 72 inches",.ge,72,1,"inch"⟩], (.fact "be finished to a height of at least 72 inches from the finished floor with an impervious material"), .review, 41086⟩,
  -- (C) Floors of bathrooms, toilets, showers, food preparation areas, utility rooms and nourishment kitchens shall be covered with an impervious material.
  ⟨.duty, "Floors of bathrooms, toilets, showers, food preparation areas, utility rooms and nourishment kitchens", .yes, .no, "be covered with an impervious material", [], (.fact "be covered with an impervious material"), .review, 41087⟩,
  -- (D) Cove bases shall be provided for all floors where tile covering is directed;
  ⟨.duty, "Cove bases", (.fact "where tile covering is directed"), .no, "be provided for all floors", [], (.fact "be provided for all floors"), .review, 41088⟩,
  -- cove bases shall not project more than a standard cove base beyond the surface of the finished floor or wall.
  ⟨.ban, "cove bases", .yes, .no, "project more than a standard cove base beyond the surface of the finished floor or wall", [], (.fact "project more than a standard cove base beyond the surface of the finished floor or wall"), .review, 41089⟩
]
def art2799 : Article := ⟨2799,"105 CMR 150.660",art2799p0⟩

-- 105 CMR 150.670 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2800p0 : Array Rule := #[
  -- The ceiling height in areas used by residents shall be a minimum of eight feet.
  ⟨.construction, "The ceiling height in areas used by residents", .yes, .no, "be a minimum of eight feet", [], (.fact "be a minimum of eight feet"), .review, 41090⟩
]
def art2800 : Article := ⟨2800,"105 CMR 150.670",art2800p0⟩

-- 105 CMR 150.700 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2801p0 : Array Rule := #[
  -- (A) Every facility shall be equipped with a heating system which is sufficient to maintain a minimum temperature of 75°F throughout the facility at all times at winter design temperatures.
  ⟨.duty, "Every facility", .yes, .no, "be equipped with a heating system which is sufficient to maintain a minimum temperature of 75°F throughout the facility at all times at winter design temperatures", [], (.fact "be equipped with a heating system which is sufficient to maintain a minimum temperature of 75°F throughout the facility at all times at winter design temperatures"), .review, 41091⟩,
  -- (B) Heating fixtures and all exposed pipes shall be shielded for the safety of residents.
  ⟨.duty, "Heating fixtures and all exposed pipes", .yes, .no, "be shielded for the safety of residents", [], (.fact "be shielded for the safety of residents"), .review, 41092⟩,
  -- (C) Each heating fixture shall be equipped with hand controls unless an individual automatic room control is provided.
  ⟨.duty, "Each heating fixture", .yes, (.fact "unless an individual automatic room control is provided"), "be equipped with hand controls", [], (.fact "be equipped with hand controls"), .review, 41093⟩,
  -- (D) Every facility whose architectural plans are approved after the promulgation of 105 CMR 150.700(D) for new construction or major renovations such as the installation of a heating air conditioning and ventilation system or complete interior reconstruction shall be equipped with a cooling system which is capable of maintaining a maximum temperature of 75°F throughout the resident areas affected by the new construction or renovation at all times at summer design temperatures.
  ⟨.duty, "Every facility", (.fact "whose architectural plans are approved after the promulgation of 105 CMR 150.700(D) for new construction or major renovations such as the installation of a heating air conditioning and ventilation system or complete interior reconstruction"), .no, "be equipped with a cooling system which is capable of maintaining a maximum temperature of 75°F throughout the resident areas affected by the new construction or renovation at all times at summer design temperatures", [], (.fact "be equipped with a cooling system which is capable of maintaining a maximum temperature of 75°F throughout the resident areas affected by the new construction or renovation at all times at summer design temperatures"), .review, 41094⟩,
  -- Temperatures must be maintained at a level which ensures the comfort and health of residents of the facility.
  ⟨.duty, "Temperatures", .yes, .no, "be maintained at a level which ensures the comfort and health of residents of the facility", [], (.fact "be maintained at a level which ensures the comfort and health of residents of the facility"), .review, 41095⟩
]
def art2801 : Article := ⟨2801,"105 CMR 150.700",art2801p0⟩

-- 105 CMR 150.710 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2802p0 : Array Rule := #[
  -- (A) Positive mechanical exhaust ventilation shall be provided, regardless of natural ventilation, and must be capable of assuring the minimum number of air changes per hour for the following areas as required under the provisions of the M.G.L. c. 111, § 72C:
  ⟨.duty, "Positive mechanical exhaust ventilation", .yes, .no, "be provided, regardless of natural ventilation, and must be capable of assuring the minimum number of air changes per hour for the following areas as required under the provisions of the M.G.L. c. 111, § 72C", [], (.both (.fact "be provided, regardless of natural ventilation,") (.fact "be capable of assuring the minimum number of air changes per hour for the following areas as required under the provisions of the M.G.L. c. 111, § 72C")), .review, 41096⟩,
  -- (1) Kitchens, dishwashing areas and diet kitchens shall have at least ten air changes per hour.
  ⟨.duty, "Kitchens, dishwashing areas and diet kitchens", .yes, .no, "have at least ten air changes per hour", [], (.fact "have at least ten air changes per hour"), .draft, 41097⟩,
  -- (2) Bathrooms, toilets and showers shall have at least ten air changes per hour.
  ⟨.duty, "Bathrooms, toilets and showers", .yes, .no, "have at least ten air changes per hour", [], (.fact "have at least ten air changes per hour"), .draft, 41098⟩,
  -- (3) Rooms for soiled linen shall have at least ten air changes per hour.
  ⟨.duty, "Rooms for soiled linen", .yes, .no, "have at least ten air changes per hour", [], (.fact "have at least ten air changes per hour"), .draft, 41099⟩,
  -- (4) Utility rooms, janitor’s closets, laundry rooms and nurse’s stations shall have at least ten air changes per hour.
  ⟨.duty, "Utility rooms, janitor’s closets, laundry rooms and nurse’s stations", .yes, .no, "have at least ten air changes per hour", [], (.fact "have at least ten air changes per hour"), .draft, 41100⟩,
  -- (B) All storage rooms, including food storage rooms, oxygen storage rooms, boiler rooms and rooms in which mechanical equipment is stored, shall have separate and independent venting systems providing not less than ten air changes per hour.
  ⟨.duty, "All storage rooms, including food storage rooms, oxygen storage rooms, boiler rooms and rooms in", (.fact "which mechanical equipment is stored"), .no, "have separate and independent venting systems providing not less than ten air changes per hour", [], (.fact "have separate and independent venting systems providing not less than ten air changes per hour"), .review, 41101⟩,
  -- (C) Ducts for ventilating bathrooms, toilets, rooms for soiled linen, laundry rooms and garbage storage rooms shall not be interconnected with other duct systems, but shall lead to the outside independently.
  ⟨.ban, "Ducts for ventilating bathrooms, toilets, rooms for soiled linen, laundry rooms and garbage storage rooms", .yes, .no, "be interconnected with other duct systems, but shall lead to the outside independently", [], (.fact "be interconnected with other duct systems, but shall lead to the outside independently"), .review, 41102⟩,
  -- (D) All ducts penetrating floors or fire rated walls shall be fire dampered at the point of penetration.
  ⟨.duty, "All ducts penetrating floors or fire rated walls", .yes, .no, "be fire dampered at the point of penetration", [], (.fact "be fire dampered at the point of penetration"), .review, 41103⟩,
  -- (E) Corridors and exit halls shall not be used as plenums for the supply or return air to heating or air conditioning systems.
  ⟨.ban, "Corridors and exit halls", .yes, .no, "be used as plenums for the supply or return air to heating or air conditioning systems", [], (.fact "be used as plenums for the supply or return air to heating or air conditioning systems"), .review, 41104⟩,
  -- (F) Exhaust air intakes or hoods shall be located at cooking, dishwashing and high steam of fume-producing areas.
  ⟨.duty, "Exhaust air intakes or hoods", .yes, .no, "be located at cooking, dishwashing and high steam of fume-producing areas", [], (.fact "be located at cooking, dishwashing and high steam of fume-producing areas"), .review, 41105⟩
]
def art2802 : Article := ⟨2802,"105 CMR 150.710",art2802p0⟩

-- 105 CMR 150.720 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2803p0 : Array Rule := #[
  -- (A) The volume and pressure of the water supply shall be sufficient to supply water to all fixtures with a minimum pressure of 15 pounds per square inch at the farthest point of usage during maximum demand periods.
  ⟨.duty, "The volume and pressure of the water supply", .yes, .no, "be sufficient to supply water to all fixtures with a minimum pressure of 15 pounds per square inch at the farthest point of usage during maximum demand periods", [], (.fact "be sufficient to supply water to all fixtures with a minimum pressure of 15 pounds per square inch at the farthest point of usage during maximum demand periods"), .review, 41106⟩,
  -- (B) Domestic hot water heatingequipment shall have adequate capacityto supplythe following: Resident Area Food Preparation Area Laundry Gallons/hour/bed 6½ 4 4½ Temp. °F 110-120 180 180
  ⟨.duty, "Domestic hot water heatingequipment", .yes, .no, "have adequate capacityto supplythe following: Resident Area Food Preparation Area Laundry Gallons/hour/bed 6½ 4 4½ Temp. °F 110-120 180 180", [], (.fact "have adequate capacityto supplythe following: Resident Area Food Preparation Area Laundry Gallons/hour/bed 6½ 4 4½ Temp. °F 110-120 180 180"), .review, 41107⟩,
  -- (C) Water shall be obtained from an approved municipal water system or, in areas where wells are the source of supply, they shall be designed and constructed with the approval of the Department.
  ⟨.duty, "Water", (.fact "where wells are the source of supply, they shall be designed and constructed with the approval of the Department"), .no, "be obtained from an approved municipal water system or, in areas", [], (.fact "be obtained from an approved municipal water system or, in areas"), .review, 41108⟩
]
def art2803 : Article := ⟨2803,"105 CMR 150.720",art2803p0⟩

-- 105 CMR 150.730 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2804p0 : Array Rule := #[
  -- All sewage shall be discharged into a municipal sewerage system where such is available;
  ⟨.duty, "All sewage", (.fact "where such is available"), .no, "be discharged into a municipal sewerage system", [], (.fact "be discharged into a municipal sewerage system"), .review, 41109⟩,
  -- otherwise, the sewage shall be collected, treated and disposed of by means of an independent sewerage system designed and constructed with the approval of the Department.
  ⟨.duty, "otherwise, the sewage", .yes, .no, "be collected, treated and disposed of by means of an independent sewerage system designed and constructed with the approval of the Department", [], (.fact "be collected, treated and disposed of by means of an independent sewerage system designed and constructed with the approval of the Department"), .review, 41110⟩
]
def art2804 : Article := ⟨2804,"105 CMR 150.730",art2804p0⟩

-- 105 CMR 150.740 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2805p0 : Array Rule := #[
  -- (A) Each facility with residents housed on other than the street floor shall provide at least one elevator of hospital type.
  ⟨.duty, "Each facility with residents housed on", .yes, (.fact "other than the street floor"), "provide at least one elevator of hospital type", [], (.fact "provide at least one elevator of hospital type"), .draft, 41111⟩,
  -- (B) Each facility with a capacity of more than 82 beds above the street floor shall provide no less than two elevators, one of which shall be of hospital type.
  ⟨.duty, "Each facility with a capacity of more than 82 beds above the street floor", .yes, .no, "provide no less than two elevators, one of which shall be of hospital type", [], (.fact "provide no less than two elevators, one of which shall be of hospital type"), .review, 41112⟩,
  -- (C) Each facility of one-story construction, in which ancillary resident services are located in the basement or below grade, shall provide a hospital type elevator to accommodate resident transportation to those areas.
  ⟨.duty, "Each facility of one-story construction, in", (.fact "which ancillary resident services are located in the basement or below grade"), .no, "provide a hospital type elevator to accommodate resident transportation to those areas", [], (.fact "provide a hospital type elevator to accommodate resident transportation to those areas"), .review, 41113⟩,
  -- (D) The interior cab dimension shall be not less than 5' 0" x 7' 6" and the door opening not less than 44 inches.
  ⟨.duty, "The interior cab dimension", .yes, .no, "be not less than 5' 0\" x 7' 6\" and the door opening not less than 44 inches", [], (.fact "be not less than 5' 0\" x 7' 6\" and the door opening not less than 44 inches"), .review, 41114⟩
]
def art2805 : Article := ⟨2805,"105 CMR 150.740",art2805p0⟩

-- 105 CMR 150.750 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2806p0 : Array Rule := #[
  -- (A) Mechanical refrigeration, capable of storing perishable and frozen foods shall be provided.
  ⟨.duty, "Mechanical refrigeration, capable of storing perishable and frozen foods", .yes, .no, "be provided", [], (.fact "be provided"), .review, 41115⟩,
  -- At least 1½ cubic feet of refrigerated storage space and ½ cubic foot of freezer space shall be provided for each authorized bed.
  ⟨.duty, "At least 1½ cubic feet of refrigerated storage space and ½ cubic foot of freezer space", .yes, .no, "be provided for each authorized bed", [], (.fact "be provided for each authorized bed"), .review, 41116⟩,
  -- (B) The maximum temperature for the storage of all perishable foods shall be 45°F.
  ⟨.duty, "The maximum temperature for the storage of all perishable foods", .yes, .no, "be 45°F", [], (.fact "be 45°F"), .review, 41117⟩,
  -- Freezers and frozen food compartments of refrigerators shall be maintained at or below -10°F.
  ⟨.duty, "Freezers and frozen food compartments of refrigerators", .yes, .no, "be maintained at or below -10°F", [], (.fact "be maintained at or below -10°F"), .review, 41118⟩,
  -- (C) Thermometers shall be attached to the inside of all refrigerators, freezers, frozen food compartments and refrigerated rooms.
  ⟨.duty, "Thermometers", .yes, .no, "be attached to the inside of all refrigerators, freezers, frozen food compartments and refrigerated rooms", [], (.fact "be attached to the inside of all refrigerators, freezers, frozen food compartments and refrigerated rooms"), .review, 41119⟩,
  -- Thermometers in refrigerated rooms shall be readable from the outside of these rooms.
  ⟨.duty, "Thermometers in refrigerated rooms", .yes, .no, "be readable from the outside of these rooms", [], (.fact "be readable from the outside of these rooms"), .review, 41120⟩
]
def art2806 : Article := ⟨2806,"105 CMR 150.750",art2806p0⟩

-- 105 CMR 150.800 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2807p0 : Array Rule := #[
  -- (A) Electric lighting shall be provided throughout the facility in accordance with the provisions of M.G.L. c. 111, § 72C and the recommended levels of the Illuminating Engineering Society.
  ⟨.duty, "Electric lighting", .yes, .no, "be provided throughout the facility in accordance with the provisions of M.G.L. c. 111, § 72C and the recommended levels of the Illuminating Engineering Society", [], (.fact "be provided throughout the facility in accordance with the provisions of M.G.L. c. 111, § 72C and the recommended levels of the Illuminating Engineering Society"), .review, 41121⟩,
  -- All electrical installations shall be in accordance with 527 CMR 12.00: Massachusetts Electrical Code (Amendments).
  ⟨.duty, "All electrical installations", .yes, .no, "be in accordance with 527 CMR 12.00: Massachusetts Electrical Code (Amendments)", [], (.fact "be in accordance with 527 CMR 12.00: Massachusetts Electrical Code (Amendments)"), .review, 41122⟩,
  -- (B) Adequate lighting fixtures shall be installed in each resident room to provide uniform distribution of light.
  ⟨.duty, "Adequate lighting fixtures", .yes, .no, "be installed in each resident room to provide uniform distribution of light", [], (.fact "be installed in each resident room to provide uniform distribution of light"), .review, 41123⟩,
  -- (C) Outside walks, parking lots and entrances shall be adequately lighted.
  ⟨.duty, "Outside walks, parking lots and entrances", .yes, .no, "be adequately lighted", [], (.fact "be adequately lighted"), .review, 41124⟩
]
def art2807 : Article := ⟨2807,"105 CMR 150.800",art2807p0⟩

-- 105 CMR 150.810 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2808p0 : Array Rule := #[
  -- (A) Night lights shall be provided in corridors, stairways, bathrooms, toilets, nurse’s stations, attendant’s station and resident bedrooms.
  ⟨.duty, "Night lights", .yes, .no, "be provided in corridors, stairways, bathrooms, toilets, nurse’s stations, attendant’s station and resident bedrooms", [], (.fact "be provided in corridors, stairways, bathrooms, toilets, nurse’s stations, attendant’s station and resident bedrooms"), .review, 41125⟩,
  -- (B) Night lights in resident rooms shall be appropriately located and not less than 12 inches above the finished floor.
  ⟨.duty, "Night lights in resident rooms", .yes, .no, "be appropriately located and not less than 12 inches above the finished floor", [⟨"not less than 12 inches",.ge,12,1,"inch"⟩], (.fact "be appropriately located and not less than 12 inches above the finished floor"), .review, 41126⟩,
  -- Fixtures shall be recessed into the wall and shall have slotted covers to produce a subdued light.
  ⟨.duty, "Fixtures", .yes, .no, "be recessed into the wall and shall have slotted covers to produce a subdued light", [], (.both (.fact "be recessed into the wall") (.fact "have slotted covers to produce a subdued light")), .review, 41127⟩,
  -- (C) Night lights in residents’ toilets shall be not less than 15 watts.
  ⟨.duty, "Night lights in residents’ toilets", .yes, .no, "be not less than 15 watts", [], (.fact "be not less than 15 watts"), .review, 41128⟩,
  -- Fixtures shall be mounted not less than 12 inches from the finished floor.
  ⟨.duty, "Fixtures", .yes, .no, "be mounted not less than 12 inches from the finished floor", [⟨"not less than 12 inches",.ge,12,1,"inch"⟩], (.fact "be mounted not less than 12 inches from the finished floor"), .review, 41129⟩,
  -- (D) All night lights shall be controlled either by a switch at the entrance to the resident bedroom or from the nurse’s station.
  ⟨.duty, "All night lights", .yes, .no, "be controlled either by a switch at the entrance to the resident bedroom or from the nurse’s station", [], (.fact "be controlled either by a switch at the entrance to the resident bedroom or from the nurse’s station"), .review, 41130⟩
]
def art2808 : Article := ⟨2808,"105 CMR 150.810",art2808p0⟩

-- 105 CMR 150.820 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2809p0 : Array Rule := #[
  -- A reading light shall be provided for each resident.
  ⟨.duty, "A reading light", .yes, .no, "be provided for each resident", [], (.fact "be provided for each resident"), .review, 41131⟩,
  -- If wall-mounted reading lights are provided they shall be not less than 64 inches from the finished floor and be mounted directly over each bed.
  ⟨.duty, "", (.fact "If wall-mounted reading lights are provided they"), .no, "be not less than 64 inches from the finished floor and be mounted directly over each bed", [⟨"not less than 64 inches",.ge,64,1,"inch"⟩], (.fact "be not less than 64 inches from the finished floor and be mounted directly over each bed"), .review, 41132⟩,
  -- If a reading lamp located on the bedside cabinet is provided, it shall be sufficiently stable and secure so as to minimize the risk of fire.
  ⟨.duty, "it", (.fact "If a reading lamp located on the bedside cabinet is provided"), .no, "be sufficiently stable and secure so as to minimize the risk of fire", [], (.fact "be sufficiently stable and secure so as to minimize the risk of fire"), .review, 41133⟩,
  -- The light switch for the reading light shall be located for easy operation by a resident lying in bed.
  ⟨.duty, "The light switch for the reading light", .yes, .no, "be located for easy operation by a resident lying in bed", [], (.fact "be located for easy operation by a resident lying in bed"), .review, 41134⟩
]
def art2809 : Article := ⟨2809,"105 CMR 150.820",art2809p0⟩

-- 105 CMR 150.830 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2810p0 : Array Rule := #[
  -- (A) An emergency source of electricity shall be connected to circuits designated in 105 CMR 150.830(C) through 150.830(E) for lighting and power to provide electricity during an interruption of the normal electric supply could affect the nursing care, treatment or safety of the occupants.
  ⟨.duty, "An emergency source of electricity", .yes, .no, "be connected to circuits designated in 105 CMR 150.830(C) through 150.830(E) for lighting and power to provide electricity during an interruption of the normal electric supply could affect the nursing care, treatment or safety of the occupants", [], (.fact "be connected to circuits designated in 105 CMR 150.830(C) through 150.830(E) for lighting and power to provide electricity during an interruption of the normal electric supply could affect the nursing care, treatment or safety of the occupants"), .review, 41135⟩,
  -- (B) The emergency source of electricity shall consist of a generating set, including the prime mover and generator.
  ⟨.construction, "The emergency source of electricity", .yes, .no, "consist of a generating set, including the prime mover and generator", [], (.fact "consist of a generating set, including the prime mover and generator"), .review, 41136⟩,
  -- It shall be located on the premises and shall be reserved exclusively for supplying the emergency electrical system.
  ⟨.duty, "It", .yes, .no, "be located on the premises and shall be reserved exclusively for supplying the emergency electrical system", [], (.both (.fact "be located on the premises") (.fact "be reserved exclusively for supplying the emergency electrical system")), .review, 41137⟩,
  -- The set shall be of sufficient kilowatt capacity to supply all lighting and power demands of the emergency system.
  ⟨.duty, "The set", .yes, .no, "be of sufficient kilowatt capacity to supply all lighting and power demands of the emergency system", [], (.fact "be of sufficient kilowatt capacity to supply all lighting and power demands of the emergency system"), .review, 41138⟩,
  -- The power factor rating of the generator shall be not less than 80%.
  ⟨.duty, "The power factor rating of the generator", .yes, .no, "be not less than 80%", [], (.fact "be not less than 80%"), .review, 41139⟩,
  -- (C) Emergency electrical connections shall be provided to circuits for lighting of stairways, corridors, exit ways and exterior approaches thereto, exit and direction signs, nurse’s stations, attendant’s stations, medicine preparation areas, kitchen, dining and recreation areas, generator set location and boiler room.
  ⟨.duty, "Emergency electrical connections", .yes, .no, "be provided to circuits for lighting of stairways, corridors, exit ways and exterior approaches thereto, exit and direction signs, nurse’s stations, attendant’s stations, medicine preparation areas, kitchen, dining and recreation areas, generator set location and boiler room", [], (.fact "be provided to circuits for lighting of stairways, corridors, exit ways and exterior approaches thereto, exit and direction signs, nurse’s stations, attendant’s stations, medicine preparation areas, kitchen, dining and recreation areas, generator set location and boiler room"), .review, 41140⟩,
  -- (D) Emergency electrical connections shall be provided for protection of vital equipment and materials and for operation of equipment essential to health and safety of the occupants, including but not limited to nurse’s call, alarm system, fire pump (if installed), sewerage or sump lift pumps (if installed), one duplex receptacle per bed, corridor duplex receptacles, one elevator, equipment for maintaining telephone service, paging or speaker systems, refrigerators, freezers, and equipment such as burners and pumps necessary for operation of one or more boilers and their controls required for heating.
  ⟨.duty, "Emergency electrical connections", (.fact "if installed), sewerage or sump lift pumps (if installed), one duplex receptacle per bed, corridor duplex receptacles, one elevator, equipment for maintaining telephone service, paging or speaker systems, refrigerators, freezers, and equipment such as burners and pumps necessary for operation of one or more boilers and their controls required for heating"), .no, "be provided for protection of vital equipment and materials and for operation of equipment essential to health and safety of the occupants, including but not limited to nurse’s call, alarm system, fire pump (", [], (.fact "be provided for protection of vital equipment and materials and for operation of equipment essential to health and safety of the occupants, including but not limited to nurse’s call, alarm system, fire pump ("), .review, 41141⟩,
  -- (E) Where electricity is the only source of power normally used for space heating, the emergency service shall provide for heating of resident rooms unless the nursing home is supplied by at least two utility service feeders, each supplied by separate generating sources.
  ⟨.duty, "the emergency service", (.fact "Where electricity is the only source of power normally used for space heating"), (.fact "unless the nursing home is supplied by at least two utility service feeders, each supplied by separate generating sources"), "provide for heating of resident rooms", [], (.fact "provide for heating of resident rooms"), .draft, 41142⟩,
  -- (F) An automatic transfer switch shall be installed to transfer to emergency power within ten seconds.
  ⟨.duty, "An automatic transfer switch", .yes, .no, "be installed to transfer to emergency power within ten seconds", [], (.fact "be installed to transfer to emergency power within ten seconds"), .review, 41143⟩
]
def art2810 : Article := ⟨2810,"105 CMR 150.830",art2810p0⟩

-- 105 CMR 150.840 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2811p0 : Array Rule := #[
  -- (A) Resident rooms shall have not less than one duplex receptacle per bed and in addition, one receptacle on a wall other than the bed headwall.
  ⟨.duty, "Resident rooms", .yes, (.fact "other than the bed headwall"), "have not less than one duplex receptacle per bed and in addition, one receptacle on a wall", [], (.fact "have not less than one duplex receptacle per bed and in addition, one receptacle on a wall"), .review, 41144⟩,
  -- Duplex receptacles shall be installed so as to meet the needs in any given area.
  ⟨.duty, "Duplex receptacles", .yes, .no, "be installed so as to meet the needs in any given area", [], (.fact "be installed so as to meet the needs in any given area"), .review, 41145⟩,
  -- (B) Outlets for portable tray carts shall be provided.
  ⟨.duty, "Outlets for portable tray carts", .yes, .no, "be provided", [], (.fact "be provided"), .review, 41146⟩
]
def art2811 : Article := ⟨2811,"105 CMR 150.840",art2811p0⟩

-- 105 CMR 150.850 https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
def art2812p0 : Array Rule := #[
  -- (A) A nurse’s and attendant’s calling station shall be installed at each resident bedside, in each resident’s toilet, bath and shower room, and in the following additional areas: resident dining room, treatment room, physical therapy rooms, special care room, activity rooms, television rooms, and sitting rooms, consultation rooms and beauty parlor and barber shop.
  ⟨.duty, "A nurse’s and attendant’s calling station", .yes, .no, "be installed at each resident bedside, in each resident’s toilet, bath and shower room, and in the following additional areas: resident dining room, treatment room, physical therapy rooms, special care room, activity rooms, television rooms, and sitting rooms, consultation rooms and beauty parlor and barber shop", [], (.fact "be installed at each resident bedside, in each resident’s toilet, bath and shower room, and in the following additional areas: resident dining room, treatment room, physical therapy rooms, special care room, activity rooms, television rooms, and sitting rooms, consultation rooms and beauty parlor and barber shop"), .review, 41147⟩,
  -- (B) The nurse’s call in the toilet, bath and shower rooms shall be an emergency call.
  ⟨.construction, "The nurse’s call in the toilet, bath and shower rooms", .yes, .no, "be an emergency call", [], (.fact "be an emergency call"), .review, 41148⟩,
  -- A nurse’s call station pull cord shall be reachable by a resident lying on the floor near each toilet and each shower enclosure.
  ⟨.duty, "A nurse’s call station pull cord", .yes, .no, "be reachable by a resident lying on the floor near each toilet and each shower enclosure", [], (.fact "be reachable by a resident lying on the floor near each toilet and each shower enclosure"), .review, 41149⟩,
  -- (C) All calls shall register at the nurse’s or attendant’s station and actuate a visible signal in the corridor by the room where the call originates.
  ⟨.duty, "All calls", (.fact "where the call originates"), .no, "register at the nurse’s or attendant’s station and actuate a visible signal in the corridor by the room", [], (.fact "register at the nurse’s or attendant’s station and actuate a visible signal in the corridor by the room"), .review, 41150⟩,
  -- (D) In rooms containing two or more calling stations, indicating lights shall be provided at each calling station.
  ⟨.duty, "In rooms containing two or more calling stations, indicating lights", .yes, .no, "be provided at each calling station", [], (.fact "be provided at each calling station"), .review, 41151⟩,
  -- (E) Nurse’s call systems which provide two-way communication shall be equipped with an indicating light at each calling station which lights and remains lighted as long as the voice circuit is operative.
  ⟨.duty, "Nurse’s call systems", (.fact "which provide two-way communication"), .no, "be equipped with an indicating light at each calling station which lights and remains lighted as long as the voice circuit is operative", [], (.fact "be equipped with an indicating light at each calling station which lights and remains lighted as long as the voice circuit is operative"), .review, 41152⟩,
  -- (F) In an HB/LTCF, the call system shall not be routinely connected to the hospital call and paging system.
  ⟨.ban, "In an HB/LTCF, the call system", .yes, .no, "be routinely connected to the hospital call and paging system", [], (.fact "be routinely connected to the hospital call and paging system"), .review, 41153⟩,
  -- (G) If a wireless nurse call system is used in lieu of an analog wired call system or digital wired call system, it shall comply with UL Standard 1069: Hospital Signaling and Nurse Call Equipment.
  ⟨.duty, "it", (.fact "If a wireless nurse call system is used in lieu of an analog wired call system or digital wired call system"), .no, "comply with UL Standard 1069: Hospital Signaling and Nurse Call Equipment", [], (.fact "comply with UL Standard 1069: Hospital Signaling and Nurse Call Equipment"), .review, 41154⟩
]
def art2812 : Article := ⟨2812,"105 CMR 150.850",art2812p0⟩

-- 105 CMR 153.001 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2813p0 : Array Rule := #[
  -- (A) The purpose of 105 CMR 153.000 is to set forth the licensure procedures and suitability requirements for long-term care facilities.
  ⟨.purpose, "The", .yes, .no, "105 CMR 153.000 is to set forth the licensure procedures and suitability requirements for long-term care facilities", [], (.fact "105 CMR 153.000 is to set forth the licensure procedures and suitability requirements for long-term care facilities"), .review, 41155⟩,
  -- (B) 105 CMR 153.000 applies to applicants for the licensure of long-term care facilities licensed under M.G.L. c. 111, § 71 in Massachusetts.
  ⟨.scope, "105 CMR 153.000", .yes, .no, "applicants for the licensure of long-term care facilities licensed under M.G.L. c. 111, § 71 in Massachusetts", [], (.fact "applicants for the licensure of long-term care facilities licensed under M.G.L. c. 111, § 71 in Massachusetts"), .review, 41156⟩
]
def art2813 : Article := ⟨2813,"105 CMR 153.001",art2813p0⟩

-- 105 CMR 153.004 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2814p0 : Array Rule := #[
  -- Applicant. Any person who applies to the Department for a license to operate a long-term care facility.
  ⟨.scope, "Applicant. Any person", (.fact "who"), .no, "the Department for a license to operate a long-term care facility", [], (.fact "the Department for a license to operate a long-term care facility"), .review, 41157⟩,
  -- In the case of an applicant which is not a natural person, Applicant shall also mean any shareholder owning 5% or more;
  ⟨.duty, "Applicant", (.fact "In the case of an applicant which is not a natural person"), .no, "also mean any shareholder owning 5% or more", [], (.fact "also mean any shareholder owning 5% or more"), .review, 41158⟩,
  -- any officer and any director of any corporate applicant;
  ⟨.statement, "", .yes, .no, "any officer and any director of any corporate applicant;", [], (.fact "any officer and any director of any corporate applicant;"), .nonoperative, 41159⟩,
  -- any limited partner owning 5% or more and any general partner of any partnership applicant;
  ⟨.statement, "", .yes, .no, "any limited partner owning 5% or more and any general partner of any partnership applicant;", [], (.fact "any limited partner owning 5% or more and any general partner of any partnership applicant;"), .nonoperative, 41160⟩,
  -- any trustees or any trust applicant;
  ⟨.statement, "", .yes, .no, "any trustees or any trust applicant;", [], (.fact "any trustees or any trust applicant;"), .nonoperative, 41161⟩,
  -- any sole proprietor of any applicant which is a sole proprietorship;
  ⟨.statement, "", .yes, .no, "any sole proprietor of any applicant which is a sole proprietorship;", [], (.fact "any sole proprietor of any applicant which is a sole proprietorship;"), .nonoperative, 41162⟩,
  -- any mortgagee in possession; and any executor or administrator of any applicant which is an estate.
  ⟨.statement, "", .yes, .no, "any mortgagee in possession; and any executor or administrator of any applicant which is an estate.", [], (.fact "any mortgagee in possession; and any executor or administrator of any applicant which is an estate."), .nonoperative, 41163⟩,
  -- Applicant also means a person filing a Notice of Intent form.
  ⟨.definition, "Applicant also", .yes, .no, "a person filing a Notice of Intent form", [], (.fact "a person filing a Notice of Intent form"), .draft, 41164⟩,
  -- (Mass. Register #1479, 9/30/22) Commissioner.
  ⟨.statement, "", .yes, .no, "(Mass. Register #1479, 9/30/22) Commissioner.", [], (.fact "(Mass. Register #1479, 9/30/22) Commissioner."), .nonoperative, 41165⟩,
  -- The Commissioner of Public Health or his or her designee.
  ⟨.statement, "", .yes, .no, "The Commissioner of Public Health or his or her designee.", [], (.fact "The Commissioner of Public Health or his or her designee."), .nonoperative, 41166⟩,
  -- Department. The Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "The Massachusetts Department of Public Health", [], (.fact "The Massachusetts Department of Public Health"), .review, 41167⟩,
  -- Facility. A long-term care facility or unit thereof and units within acute hospitals converted under provisions of St. 1988 c. 23, § 32.
  ⟨.definition, "Facility", .yes, .no, "A long-term care facility or unit thereof and units within acute hospitals converted under provisions of St. 1988 c. 23, § 32", [], (.fact "A long-term care facility or unit thereof and units within acute hospitals converted under provisions of St. 1988 c. 23, § 32"), .review, 41168⟩,
  -- Jeopardy. A situation or condition that the Commissioner has determined presents an imminent threat to the health or safety of residents.
  ⟨.definition, "Jeopardy", .yes, .no, "A situation or condition that the Commissioner has determined presents an imminent threat to the health or safety of residents", [], (.fact "A situation or condition that the Commissioner has determined presents an imminent threat to the health or safety of residents"), .review, 41169⟩,
  -- Level I, II, III, and IV Facilities.
  ⟨.statement, "", .yes, .no, "Level I, II, III, and IV Facilities.", [], (.fact "Level I, II, III, and IV Facilities."), .nonoperative, 41170⟩,
  -- Have the meaning of Levels of Long-term Care Facilities or Units as defined in 105 CMR 150.001: Definitions.
  ⟨.definition, "", .yes, .no, "of Levels of Long-term Care Facilities or Units as defined in 105 CMR 150.001: Definitions", [], (.fact "of Levels of Long-term Care Facilities or Units as defined in 105 CMR 150.001: Definitions"), .review, 41171⟩,
  -- License. Any license issued by the Department, including a renewal or a provisional license, or subsequent to a transfer of ownership and a determination bythe Department that the prospective licensee is responsible and suitable for licensure, or, upon the failure of the Department to notify said prospective licensee in writing of its decision within 90 days or one additional period to be agreed upon by the parties not to exceed 30 days, the filing of an application for a license.
  ⟨.definition, "License", (.fact "upon the failure of the Department to notify said prospective licensee in writing of its decision within 90 days or one additional period to be agreed upon by the parties not to exceed 30 days, the filing of an application for a license"), .no, "Any license issued by the Department, including a renewal or a provisional license, or subsequent to a transfer of ownership and a determination bythe Department that the prospective licensee is responsible and suitable for licensure, or", [⟨"not to exceed 30 days",.le,30,1,"day"⟩, ⟨"within 90 days",.le,90,1,"day"⟩], (.fact "Any license issued by the Department, including a renewal or a provisional license, or subsequent to a transfer of ownership and a determination bythe Department that the prospective licensee is responsible and suitable for licensure, or"), .review, 41172⟩,
  -- This application shall have the effect of a license until the Department takes final action on the application pursuant to M.G.L. c. 111, § 71 and 105 CMR 153.000.
  ⟨.duty, "This application", .yes, .no, "have the effect of a license until the Department takes final action on the application pursuant to M.G.L. c. 111, § 71 and 105 CMR 153.000", [], (.fact "have the effect of a license until the Department takes final action on the application pursuant to M.G.L. c. 111, § 71 and 105 CMR 153.000"), .review, 41173⟩,
  -- Licensee. Any person holding a license to operate a long-term care facility.
  ⟨.definition, "Licensee", .yes, .no, "Any person holding a license to operate a long-term care facility", [], (.fact "Any person holding a license to operate a long-term care facility"), .review, 41174⟩,
  -- In the case of a licensee which is not a natural person, Licensee shall also mean any shareholder owning 5% or more, any officer and any director of any corporate licensee;
  ⟨.duty, "Licensee", (.fact "In the case of a licensee which is not a natural person"), .no, "also mean any shareholder owning 5% or more, any officer and any director of any corporate licensee", [], (.fact "also mean any shareholder owning 5% or more, any officer and any director of any corporate licensee"), .review, 41175⟩,
  -- any limited partner owning 5% or more and any general partner of a partnership licensee;
  ⟨.statement, "", .yes, .no, "any limited partner owning 5% or more and any general partner of a partnership licensee;", [], (.fact "any limited partner owning 5% or more and any general partner of a partnership licensee;"), .nonoperative, 41176⟩,
  -- any trustee of any trust licensee;
  ⟨.statement, "", .yes, .no, "any trustee of any trust licensee;", [], (.fact "any trustee of any trust licensee;"), .nonoperative, 41177⟩,
  -- any sole proprietor of any licensee which is a sole proprietorship;
  ⟨.statement, "", .yes, .no, "any sole proprietor of any licensee which is a sole proprietorship;", [], (.fact "any sole proprietor of any licensee which is a sole proprietorship;"), .nonoperative, 41178⟩,
  -- any mortgagee in possession and any executor or administrator of any licensee that is an estate.
  ⟨.statement, "", .yes, .no, "any mortgagee in possession and any executor or administrator of any licensee that is an estate.", [], (.fact "any mortgagee in possession and any executor or administrator of any licensee that is an estate."), .nonoperative, 41179⟩,
  -- Long-term Care Facility. Any institution, whether conducted for charity or profit, that is advertised, announced or maintained for the express or implied purpose of providing four or more individuals admitted thereto with long-term resident, nursing, convalescent or rehabilitative care;
  ⟨.definition, "Long-term Care Facility", .yes, .no, "Any institution, whether conducted for charity or profit, that is advertised, announced or maintained for the express or implied purpose of providing four or more individuals admitted thereto with long-term resident, nursing, convalescent or rehabilitative care", [], (.fact "Any institution, whether conducted for charity or profit, that is advertised, announced or maintained for the express or implied purpose of providing four or more individuals admitted thereto with long-term resident, nursing, convalescent or rehabilitative care"), .review, 41180⟩
]
def art2814p1 : Array Rule := #[
  -- supervision and care incident to old age for ambulatory persons;
  ⟨.statement, "", .yes, .no, "supervision and care incident to old age for ambulatory persons;", [], (.fact "supervision and care incident to old age for ambulatory persons;"), .nonoperative, 41181⟩,
  -- or retirement home care for elderly persons.
  ⟨.statement, "", .yes, .no, "or retirement home care for elderly persons.", [], (.fact "or retirement home care for elderly persons."), .nonoperative, 41182⟩,
  -- Long-term care facility shall include convalescent or nursing homes, rest homes, infirmaries maintained in towns and charitable homes for the aged.
  ⟨.inclusion, "Long-term care facility", .yes, .no, "convalescent or nursing homes, rest homes, infirmaries maintained in towns and charitable homes for the aged", [], (.fact "convalescent or nursing homes, rest homes, infirmaries maintained in towns and charitable homes for the aged"), .review, 41183⟩,
  -- Long-term Care Ombudsman. The program established pursuant to M.G.L. c. 19A, § 28.
  ⟨.definition, "Long-term Care Ombudsman", .yes, .no, "The program established pursuant to M.G.L. c. 19A, § 28", [], (.fact "The program established pursuant to M.G.L. c. 19A, § 28"), .review, 41184⟩,
  -- Notice of Intent Form. A form prescribed by the Department through which an applicant notifies the Department of its intent to acquire a long-term care facility and/or to apply for a license to operate a long-term care facility.
  ⟨.definition, "Notice of Intent Form", .yes, .no, "A form prescribed by the Department through which an applicant notifies the Department of its intent to acquire a long-term care facility and/or to apply for a license to operate a long-term care facility", [], (.fact "A form prescribed by the Department through which an applicant notifies the Department of its intent to acquire a long-term care facility and/or to apply for a license to operate a long-term care facility"), .review, 41185⟩,
  -- Person. Any natural person, corporation, society, association, partnership or other entity.
  ⟨.definition, "Person", .yes, .no, "Any natural person, corporation, society, association, partnership or other entity", [], (.fact "Any natural person, corporation, society, association, partnership or other entity"), .review, 41186⟩,
  -- Provisional or Probationary License.
  ⟨.statement, "", .yes, .no, "Provisional or Probationary License.", [], (.fact "Provisional or Probationary License."), .nonoperative, 41187⟩,
  -- A license issued for not more than one year to an applicant or facility when public necessity and convenience require, or to prevent undue hardship.
  ⟨.statement, "", .yes, .no, "A license issued for not more than one year to an applicant or facility when public necessity and convenience require, or to prevent undue hardship.", [⟨"not more than one year",.le,1,1,"year"⟩], (.fact "A license issued for not more than one year to an applicant or facility when public necessity and convenience require, or to prevent undue hardship."), .nonoperative, 41188⟩,
  -- Resident. Any individual receiving care in a facility or the resident's health care agent, if the resident has an activated health care proxy.
  ⟨.definition, "Resident", (.fact "if the resident has an activated health care proxy"), .no, "Any individual receiving care in a facility or the resident's health care agent", [], (.fact "Any individual receiving care in a facility or the resident's health care agent"), .review, 41189⟩,
  -- Transfer of Ownership. A transfer of a majority interest in the ownership of a long-term care facility.
  ⟨.definition, "Transfer of Ownership", .yes, .no, "A transfer of a majority interest in the ownership of a long-term care facility", [], (.fact "A transfer of a majority interest in the ownership of a long-term care facility"), .review, 41190⟩,
  -- In the case of a corporation, transfer of a majority of the stock thereof.
  ⟨.statement, "", .yes, .no, "In the case of a corporation, transfer of a majority of the stock thereof.", [], (.fact "In the case of a corporation, transfer of a majority of the stock thereof."), .nonoperative, 41191⟩,
  -- In the case of a partnership, transfer of a majority of the partnership interest.
  ⟨.statement, "", .yes, .no, "In the case of a partnership, transfer of a majority of the partnership interest.", [], (.fact "In the case of a partnership, transfer of a majority of the partnership interest."), .nonoperative, 41192⟩,
  -- In the case of a trust, change of the trustee, or majority of trustees.
  ⟨.statement, "", .yes, .no, "In the case of a trust, change of the trustee, or majority of trustees.", [], (.fact "In the case of a trust, change of the trustee, or majority of trustees."), .nonoperative, 41193⟩,
  -- A transfer of ownership shall also be deemed to have occurred where foreclosure proceedings have been instituted by a mortgagee in possession.
  ⟨.duty, "A transfer of ownership", (.fact "where foreclosure proceedings have been instituted by a mortgagee in possession"), .no, "also be deemed to have occurred", [], (.fact "also be deemed to have occurred"), .draft, 41194⟩,
  -- Transfer of Ownership also means any change in the ownership interest or structure of the licensee or the licensee's organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the facility.
  ⟨.definition, "Transfer of Ownership also", .yes, .no, "any change in the ownership interest or structure of the licensee or the licensee's organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the facility", [], (.fact "any change in the ownership interest or structure of the licensee or the licensee's organization or parent organization(s) that the Commissioner determines to effect a change in control of the operation of the facility"), .review, 41195⟩
]
def art2814 : Article := ⟨2814,"105 CMR 153.004",(art2814p0 ++ art2814p1)⟩

-- 105 CMR 153.005 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2815p0 : Array Rule := #[
  -- No person shall establish or maintain a long-term care facility without first having obtained a license from the Department or submitted an application for a license in accordance with 105 CMR 153.006, 153.009(B)(2), and 153.022(D).
  ⟨.ban, "person", .yes, .no, "establish or maintain a long-term care facility without first having obtained a license from the Department or submitted an application for a license in accordance with 105 CMR 153.006, 153.009(B)(2), and 153.022(D)", [], (.fact "establish or maintain a long-term care facility without first having obtained a license from the Department or submitted an application for a license in accordance with 105 CMR 153.006, 153.009(B)(2), and 153.022(D)"), .review, 41196⟩
]
def art2815 : Article := ⟨2815,"105 CMR 153.005",art2815p0⟩

-- 105 CMR 153.006 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2816p0 : Array Rule := #[
  -- (A) Applications for licensure shall be made on forms prescribed by the Department.
  ⟨.duty, "Applications for licensure", .yes, .no, "be made on forms prescribed by the Department", [], (.fact "be made on forms prescribed by the Department"), .review, 41197⟩,
  -- Application as used in 105 CMR 153.000 shall include original and renewal applications.
  ⟨.inclusion, "Application as used in 105 CMR 153.000", .yes, .no, "original and renewal applications", [], (.fact "original and renewal applications"), .review, 41198⟩,
  -- Every application shall be signed either by each applicant or by an applicant(s) who certifies that all other applicants have received copies of the application.
  ⟨.duty, "Every application", .yes, .no, "be signed either by each applicant or by an applicant(s) who certifies that all other applicants have received copies of the application", [], (.fact "be signed either by each applicant or by an applicant(s) who certifies that all other applicants have received copies of the application"), .review, 41199⟩,
  -- (B) In support of an application for an original or renewal license, each applicant shall submit any information required by the Commissioner as part of the application package.
  ⟨.duty, "In support of an application for an original or renewal license, each applicant", .yes, .no, "submit any information required by the Commissioner as part of the application package", [], (.fact "submit any information required by the Commissioner as part of the application package"), .draft, 41200⟩,
  -- (C) Applications for renewal licenses must be filed on or before the expiration date of the previous license.
  ⟨.duty, "Applications for renewal licenses", .yes, .no, "be filed on or before the expiration date of the previous license", [], (.fact "be filed on or before the expiration date of the previous license"), .review, 41201⟩,
  -- (D) An application for an original license shall not be approved until an applicant has been deemed suitable by the Department, or in the case of a transfer of ownership, the applicant has been deemed suitable by the Department or the suitability review period has expired.
  ⟨.ban, "An application for an original license", .yes, .no, "be approved until an applicant has been deemed suitable by the Department, or in the case of a transfer of ownership, the applicant has been deemed suitable by the Department or the suitability review period has expired", [], (.fact "be approved until an applicant has been deemed suitable by the Department, or in the case of a transfer of ownership, the applicant has been deemed suitable by the Department or the suitability review period has expired"), .review, 41202⟩,
  -- (E) An application for a license renewal shall include a sworn statement of the names and addresses of anyperson with an ownership or control interest in the facility or in the real property occupied and used as the facility.
  ⟨.inclusion, "An application for a license renewal", .yes, .no, "a sworn statement of the names and addresses of anyperson with an ownership or control interest in the facility or in the real property occupied and used as the facility", [], (.fact "a sworn statement of the names and addresses of anyperson with an ownership or control interest in the facility or in the real property occupied and used as the facility"), .review, 41203⟩,
  -- For the purposes of 105 CMR 153.006(E), “person with an ownership or control interest” shall mean a person who:
  ⟨.definition, "For the purposes of 105 CMR 153.006(E), “person with an ownership or control interest”", .yes, .no, "a person who", [], (.fact "a person who"), .review, 41204⟩,
  -- (1) has a direct or indirect ownership interest of 5% or more in the facility or the organization that holds the license;
  ⟨.statement, "", .yes, .no, "(1) has a direct or indirect ownership interest of 5% or more in the facility or the organization that holds the license;", [], (.fact "(1) has a direct or indirect ownership interest of 5% or more in the facility or the organization that holds the license;"), .nonoperative, 41205⟩,
  -- (2) is the owner of a whole or part interest in any mortgage, deed of trust, note, or other obligation secured (in whole or in part) by the facility or any of the property or assets thereof, which whole or part interest is equal to or exceeds 5% of the total property and assets of the facility or organization that holds the license;
  ⟨.statement, "", .yes, .no, "(2) is the owner of a whole or part interest in any mortgage, deed of trust, note, or other obligation secured (in whole or in part) by the facility or any of the property or assets thereof, which whole or part interest is equal to or exceeds 5% of the total property and assets of the facility or organization that holds the license;", [], (.fact "(2) is the owner of a whole or part interest in any mortgage, deed of trust, note, or other obligation secured (in whole or in part) by the facility or any of the property or assets thereof, which whole or part interest is equal to or exceeds 5% of the total property and assets of the facility or organization that holds the license;"), .nonoperative, 41206⟩,
  -- (3) is an officer or director of a corporate licensee;
  ⟨.statement, "", .yes, .no, "(3) is an officer or director of a corporate licensee;", [], (.fact "(3) is an officer or director of a corporate licensee;"), .nonoperative, 41207⟩,
  -- or (4) is a partner of a licensee organized as a partnership.
  ⟨.statement, "", .yes, .no, "or (4) is a partner of a licensee organized as a partnership.", [], (.fact "or (4) is a partner of a licensee organized as a partnership."), .nonoperative, 41208⟩
]
def art2816 : Article := ⟨2816,"105 CMR 153.006",art2816p0⟩

-- 105 CMR 153.007 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2817p0 : Array Rule := #[
  -- (A) As a prerequisite for a license:
  ⟨.statement, "", .yes, .no, "(A) As a prerequisite for a license:", [], (.fact "(A) As a prerequisite for a license:"), .nonoperative, 41209⟩,
  -- (1) Level I, II and III facilities must obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department.
  ⟨.duty, "Level I, II and III facilities", .yes, .no, "obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department", [], (.fact "obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department"), .review, 41210⟩,
  -- (2) Level IV facilities must obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by an inspector of the Office of Public Safety and Inspections.
  ⟨.duty, "Level IV facilities", .yes, .no, "obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by an inspector of the Office of Public Safety and Inspections", [], (.fact "obtain a certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by an inspector of the Office of Public Safety and Inspections"), .review, 41211⟩,
  -- (3) All long-term care facilities must obtain a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances.
  ⟨.duty, "All long-term care facilities", .yes, .no, "obtain a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances", [], (.fact "obtain a certificate of inspection, issued by the head of the local fire department, certifying compliance with local ordinances"), .draft, 41212⟩,
  -- (B) No original license shall be issued for a Level I, II or III facility unless the applicant submits a certificate of inspection that each building to be occupied by residents of such facility meets the construction standards of the state building code, and is of at least type 1-B fireproof construction;
  ⟨.ban, "original license", .yes, (.fact "unless the applicant submits a certificate of inspection that each building to be occupied by residents of such facility meets the construction standards of the state building code, and is of at least type 1-B fireproof construction"), "be issued for a Level I, II or III facility", [], (.fact "be issued for a Level I, II or III facility"), .review, 41213⟩,
  -- provided however that this provision shall not apply in the instance of a change of ownership of a facility whose license had not been revoked as of the time of such change of ownership.
  ⟨.exceptionRule, "provided however", (.fact "that this provision"), .no, "in the instance of a change of ownership of a facility whose license had not been revoked as of the time of such change of ownership", [], (.fact "in the instance of a change of ownership of a facility whose license had not been revoked as of the time of such change of ownership"), .review, 41214⟩,
  -- (C) Level IV facilities must apply for licensure designation as a Community Support Facility
  ⟨.construction, "Level IV facilities", .yes, .no, "apply for licensure designation as a Community Support Facility", [], (.fact "apply for licensure designation as a Community Support Facility"), .review, 41215⟩,
  -- (CSF) if at the time of the effective date of 105 CMR 153.000, at least 50% of the residents in the facility are Community Support Residents as defined in 105 CMR 150.001: Definitions.
  ⟨.definition, "at least 50% of the residents in the facility are Community Support Residents", (.fact "if at the time of the effective date of 105 CMR 153.000"), .no, "105 CMR 150.001: Definitions", [], (.fact "105 CMR 150.001: Definitions"), .review, 41216⟩,
  -- Only those Level IV facilities which have at least 50% Community Support Residents shall be eligible for licensure as a CSF.
  ⟨.duty, "Only those Level IV facilities", (.fact "which have at least 50% Community Support Residents"), .no, "be eligible for licensure as a CSF", [], (.fact "be eligible for licensure as a CSF"), .review, 41217⟩,
  -- The application for a license as a CSF shall have the effect of a license until such time as the Department takes action on the application.
  ⟨.duty, "The application for a license as a CSF", .yes, .no, "have the effect of a license until such time as the Department takes action on the application", [], (.fact "have the effect of a license until such time as the Department takes action on the application"), .draft, 41218⟩,
  -- (D) Resident care facilities and multi-level facilities with Level IV units with Community Support Residents having fewer than 50% of their total residents as Community Support Residents as defined in 105 CMR 153.000 prior to the effective date of this CSF licensure designation, shall be permitted to retain such residents, provided that these facilities meet staff and service requirements for CSFs adjusted to the facilities' number of Community Support Residents and their needs as set forth in 105 CMR 153.000.
  ⟨.duty, "Resident care facilities and multi-level facilities with Level IV units with Community Support Residents having fewer than 50% of their total residents as Community Support Residents as defined in 105 CMR 153.000 prior to the effective date of this CSF licensure designation", (.fact "provided that these facilities meet staff and service requirements for CSFs adjusted to the facilities' number of Community Support Residents and their needs as set forth in 105 CMR 153.000"), .no, "be permitted to retain such residents", [], (.fact "be permitted to retain such residents"), .review, 41219⟩,
  -- (E) No facility shall admit any additional Community Support Residents after July 1, 1987 with the exception of those facilities receiving licensure as a CSF under 105 CMR 153.007(C) except in the following circumstances:
  ⟨.ban, "facility", .yes, (.fact "except in the following circumstances"), "admit any additional Community Support Residents after July 1, 1987 with the exception of those facilities receiving licensure as a CSF under 105 CMR 153.007(C)", [], (.fact "admit any additional Community Support Residents after July 1, 1987 with the exception of those facilities receiving licensure as a CSF under 105 CMR 153.007(C)"), .review, 41220⟩,
  -- (1) facilities granted a waiver pursuant to 105 CMR 153.031(B);
  ⟨.statement, "", .yes, .no, "(1) facilities granted a waiver pursuant to 105 CMR 153.031(B);", [], (.fact "(1) facilities granted a waiver pursuant to 105 CMR 153.031(B);"), .nonoperative, 41221⟩,
  -- and (2) facilities seeking to readmit a resident who may need CSF services for stabilization following a period of hospitalization for an acute episode of mental illness.
  ⟨.permission, "and (2) facilities seeking to readmit a resident", (.fact "who"), .no, "need CSF services for stabilization following a period of hospitalization for an acute episode of mental illness", [], (.fact "need CSF services for stabilization following a period of hospitalization for an acute episode of mental illness"), .review, 41222⟩,
  -- (F) Opportunity for Public Comment.
  ⟨.statement, "", .yes, .no, "(F) Opportunity for Public Comment.", [], (.fact "(F) Opportunity for Public Comment."), .nonoperative, 41223⟩,
  -- (1) Public Notice. The applicant must publish notice of its intent to establish a long-term care facility.
  ⟨.duty, "Public Notice. The applicant", .yes, .no, "publish notice of its intent to establish a long-term care facility", [], (.fact "publish notice of its intent to establish a long-term care facility"), .review, 41224⟩,
  -- The public notice, which must be submitted to the Department for approval prior to publication, shall accurately describe the proposed facility and meet the following requirements:
  ⟨.duty, "The public notice", (.fact "which"), .no, "be submitted to the Department for approval prior to publication, shall accurately describe the proposed facility and meet the following requirements", [], (.fact "be submitted to the Department for approval prior to publication, shall accurately describe the proposed facility and meet the following requirements"), .review, 41225⟩,
  -- (a) Publication must be within 21 days following the date on which the applicant received written notice from the Department that its application was substantially complete.
  ⟨.duty, "Publication", .yes, .no, "be within 21 days following the date on which the applicant received written notice from the Department that its application was substantially complete", [⟨"within 21 days",.le,21,1,"day"⟩], (.fact "be within 21 days following the date on which the applicant received written notice from the Department that its application was substantially complete"), .review, 41226⟩,
  -- (b) The notice must contain the name and address of the proposed long-term care facility;
  ⟨.duty, "The notice", .yes, .no, "contain the name and address of the proposed long-term care facility", [], (.fact "contain the name and address of the proposed long-term care facility"), .review, 41227⟩,
  -- name and address of the proposed licensee, if different;
  ⟨.statement, "", .yes, .no, "name and address of the proposed licensee, if different;", [], (.fact "name and address of the proposed licensee, if different;"), .nonoperative, 41228⟩,
  -- and name and address of the owner or owners.
  ⟨.statement, "", .yes, .no, "and name and address of the owner or owners.", [], (.fact "and name and address of the owner or owners."), .nonoperative, 41229⟩,
  -- In addition, the written notice must contain the following statements: "A public hearing may be requested upon petition by any group of ten adults.
  ⟨.duty, "In addition, the written notice", (.fact "upon petition by any group of ten adults"), .no, "contain the following statements: \"A public hearing may be requested", [], (.fact "contain the following statements: \"A public hearing may be requested"), .review, 41230⟩,
  -- Such petition shall include the name, address and signature of each adult.
  ⟨.inclusion, "Such petition", .yes, .no, "the name, address and signature of each adult", [], (.fact "the name, address and signature of each adult"), .review, 41231⟩,
  -- Written comments concerning the proposed facility and petitions for a public hearing may be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification for a period of 14 days following this publication." The notice shall include both physical and electronic mail addresses provided by the Department for the submission of comments.
  ⟨.permission, "Written comments concerning the proposed facility and petitions for a public hearing", .yes, .no, "be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification for a period of 14 days following this publication.\" The notice shall include both physical and electronic mail addresses provided by the Department for the submission of comments", [], (.fact "be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification for a period of 14 days following this publication.\" The notice shall include both physical and electronic mail addresses provided by the Department for the submission of comments"), .review, 41232⟩
]
def art2817p1 : Array Rule := #[
  -- (c) If the notice as published does not contain all of the information listed in 105 CMR 153.007(G)(1)(b), the Department may require republication of the notice within a reasonable period of time.
  ⟨.permission, "the Department", (.fact "If the notice as published does not contain all of the information listed in 105 CMR 153.007(G)(1)(b)"), .no, "require republication of the notice within a reasonable period of time", [], (.fact "require republication of the notice within a reasonable period of time"), .draft, 41233⟩,
  -- (d) The notice shall appear in the Legal Notice section and shall be captioned as appropriate, such as “Public Announcement Concerning (name of health care facility).” An identical notice shall also be published at least once in some other section of the same newspaper.
  ⟨.duty, "The notice", .yes, .no, "appear in the Legal Notice section and shall be captioned as appropriate, such as “Public Announcement Concerning (name of health care facility).” An identical notice shall also be published at least once in some other section of the same newspaper", [], (.fact "appear in the Legal Notice section and shall be captioned as appropriate, such as “Public Announcement Concerning (name of health care facility).” An identical notice shall also be published at least once in some other section of the same newspaper"), .review, 41234⟩,
  -- (e) Such notice shall appear in a daily newspaper published in the city or town of, or nearest to, the location of the facility and be prominently displayed on the facility’s website, if available.
  ⟨.duty, "Such notice", (.fact "if available"), .no, "appear in a daily newspaper published in the city or town of, or nearest to, the location of the facility and be prominently displayed on the facility’s website", [], (.fact "appear in a daily newspaper published in the city or town of, or nearest to, the location of the facility and be prominently displayed on the facility’s website"), .review, 41235⟩,
  -- (f) Within three days of publication of the notice required by 105 CMR 153.007(G)(1), the applicant shall provide a letter, approved in advance by the Department, to the following: 1.
  ⟨.duty, "the applicant", (.fact "Within three days of publication of the notice required by 105 CMR 153.007(G)(1)"), .no, "provide a letter, approved in advance by the Department, to the following: 1", [⟨"Within three days",.le,3,1,"day"⟩], (.fact "provide a letter, approved in advance by the Department, to the following: 1"), .review, 41236⟩,
  -- The Office of the State Long-term Care Ombudsman;
  ⟨.statement, "", .yes, .no, "The Office of the State Long-term Care Ombudsman;", [], (.fact "The Office of the State Long-term Care Ombudsman;"), .nonoperative, 41237⟩,
  -- 2. The Office of the Local Long-term Care Ombudsman;
  ⟨.statement, "", .yes, .no, "2. The Office of the Local Long-term Care Ombudsman;", [], (.fact "2. The Office of the Local Long-term Care Ombudsman;"), .nonoperative, 41238⟩,
  -- 3. The members of the General Court who represent the city or town in which the facility will be located;
  ⟨.procedure, "3. The members of the General Court", (.fact "who represent the city or town in which the facility"), .no, "be located", [], (.fact "be located"), .review, 41239⟩,
  -- and 4. A representative of the local officials of the city or town in which the facility will be located.
  ⟨.procedure, "and 4. A representative of the local officials of the city or town in", (.fact "which the facility"), .no, "be located", [], (.fact "be located"), .review, 41240⟩,
  -- (g) The licensee must provide a copy of the notices to the Department within seven days of publication of the notice and of provision to those parties listed at 105 CMR 153.007(G)(1)(f).
  ⟨.duty, "The licensee", .yes, .no, "provide a copy of the notices to the Department within seven days of publication of the notice and of provision to those parties listed at 105 CMR 153.007(G)(1)(f)", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "provide a copy of the notices to the Department within seven days of publication of the notice and of provision to those parties listed at 105 CMR 153.007(G)(1)(f)"), .review, 41241⟩,
  -- (2) Hearings. (a) Any ten adults may form a group with a designated representative.
  ⟨.permission, "Hearings. (a) Any ten adults", .yes, .no, "form a group with a designated representative", [], (.fact "form a group with a designated representative"), .draft, 41242⟩,
  -- The group's representative may request a hearing through submission of a petition to the Department within 14 days of the date that the public notice appeared in the newspaper.
  ⟨.permission, "The group's representative", .yes, .no, "request a hearing through submission of a petition to the Department within 14 days of the date that the public notice appeared in the newspaper", [⟨"within 14 days",.le,14,1,"day"⟩], (.fact "request a hearing through submission of a petition to the Department within 14 days of the date that the public notice appeared in the newspaper"), .review, 41243⟩,
  -- The petition shall include the name, address and signature of each group member.
  ⟨.inclusion, "The petition", .yes, .no, "the name, address and signature of each group member", [], (.fact "the name, address and signature of each group member"), .review, 41244⟩,
  -- The representative will receive all correspondence regarding the hearing.
  ⟨.procedure, "The representative", .yes, .no, "receive all correspondence regarding the hearing", [], (.fact "receive all correspondence regarding the hearing"), .review, 41245⟩,
  -- (b) The Department shall notify the applicant in writing that a hearing is scheduled under 105 CMR 153.007.
  ⟨.duty, "The Department", .yes, .no, "notify the applicant in writing that a hearing is scheduled under 105 CMR 153.007", [], (.fact "notify the applicant in writing that a hearing is scheduled under 105 CMR 153.007"), .review, 41246⟩,
  -- (c) A hearing will be held by a Departmental representative within three weeks of receipt of a petition for hearing.
  ⟨.procedure, "A hearing", .yes, .no, "be held by a Departmental representative within three weeks of receipt of a petition for hearing", [⟨"within three weeks",.le,3,1,"week"⟩], (.fact "be held by a Departmental representative within three weeks of receipt of a petition for hearing"), .review, 41247⟩,
  -- (d) The Department shall take any written comments and comments presented at the hearing into consideration.
  ⟨.duty, "The Department", .yes, .no, "take any written comments and comments presented at the hearing into consideration", [], (.fact "take any written comments and comments presented at the hearing into consideration"), .review, 41248⟩,
  -- (3) No hearing shall be required pursuant to 105 CMR 153.007 for a licensure application that is the result of a transfer of ownership for which a hearing was conducted pursuant to 105 CMR 153.022 or for an application for a license renewal.
  ⟨.ban, "hearing", .yes, .no, "be required pursuant to 105 CMR 153.007 for a licensure application that is the result of a transfer of ownership for which a hearing was conducted pursuant to 105 CMR 153.022 or for an application for a license renewal", [], (.fact "be required pursuant to 105 CMR 153.007 for a licensure application that is the result of a transfer of ownership for which a hearing was conducted pursuant to 105 CMR 153.022 or for an application for a license renewal"), .review, 41249⟩
]
def art2817 : Article := ⟨2817,"105 CMR 153.007",(art2817p0 ++ art2817p1)⟩

-- 105 CMR 153.008 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2818p0 : Array Rule := #[
  -- An applicant or licensee must be the owner of the premises on which the facility is operated, or at least have such rights of ownership as the Commissioner finds necessary for the operation of a long-term care facility.
  ⟨.construction, "An applicant or licensee", .yes, .no, "be the owner of the premises on which the facility is operated, or at least have such rights of ownership as the Commissioner finds necessary for the operation of a long-term care facility", [], (.fact "be the owner of the premises on which the facility is operated, or at least have such rights of ownership as the Commissioner finds necessary for the operation of a long-term care facility"), .review, 41250⟩
]
def art2818 : Article := ⟨2818,"105 CMR 153.008",art2818p0⟩

-- 105 CMR 153.009 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2819p0 : Array Rule := #[
  -- (A) The Department shall not accept an application for an original or renewal license unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "accept an application for an original or renewal license", [], (.fact "accept an application for an original or renewal license"), .review, 41251⟩,
  -- (1) The application includes all information required by the Department;
  ⟨.inclusion, "The application", .yes, .no, "all information required by the Department", [], (.fact "all information required by the Department"), .review, 41252⟩,
  -- (2) The application, all required attachments and statements, and a Notice of Intent form, if applicable, submitted by the applicant meet the requirements of 105 CMR 153.000;
  ⟨.statement, "", .yes, .no, "(2) The application, all required attachments and statements, and a Notice of Intent form, if applicable, submitted by the applicant meet the requirements of 105 CMR 153.000;", [], (.fact "(2) The application, all required attachments and statements, and a Notice of Intent form, if applicable, submitted by the applicant meet the requirements of 105 CMR 153.000;"), .nonoperative, 41253⟩,
  -- and (3) The applicant has paid all required fees.
  ⟨.statement, "", .yes, .no, "and (3) The applicant has paid all required fees.", [], (.fact "and (3) The applicant has paid all required fees."), .nonoperative, 41254⟩,
  -- (B) In the case of a transfer of ownership of a long term care facility:
  ⟨.statement, "", .yes, .no, "(B) In the case of a transfer of ownership of a long term care facility:", [], (.fact "(B) In the case of a transfer of ownership of a long term care facility:"), .nonoperative, 41255⟩,
  -- (1) an application for licensure shall not be accepted until the applicant has been deemed suitable subsequent to the submission of a Notice of Intent Form;
  ⟨.ban, "an application for licensure", .yes, .no, "be accepted until the applicant has been deemed suitable subsequent to the submission of a Notice of Intent Form", [], (.fact "be accepted until the applicant has been deemed suitable subsequent to the submission of a Notice of Intent Form"), .review, 41256⟩,
  -- and (2) the application of a new owner for a license shall not have the effect of a license unless the new owner has met the requirements for suitability review as outlined in M.G.L. c. 111, § 71, as well as the requirements of 105 CMR 153.009(A)(1) through (3).
  ⟨.ban, "and (2) the application of a new owner for a license", .yes, (.fact "unless the new owner has met the requirements for suitability review as outlined in M.G.L. c. 111, § 71, as well as the requirements of 105 CMR 153.009(A)(1) through (3)"), "have the effect of a license", [], (.fact "have the effect of a license"), .review, 41257⟩
]
def art2819 : Article := ⟨2819,"105 CMR 153.009",art2819p0⟩

-- 105 CMR 153.010 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2820p0 : Array Rule := #[
  -- (A) The Department shall not approve an application for an original or renewal license unless:
  ⟨.ban, "The Department", .yes, (.fact "unless"), "approve an application for an original or renewal license", [], (.fact "approve an application for an original or renewal license"), .review, 41258⟩,
  -- (1) The Commissioner has conducted an inspection or other investigation of the facility and has determined that the applicant complies with 105 CMR 150.000: Standards for Long-term Care Facilities;
  ⟨.statement, "", .yes, .no, "(1) The Commissioner has conducted an inspection or other investigation of the facility and has determined that the applicant complies with 105 CMR 150.000: Standards for Long-term Care Facilities;", [], (.fact "(1) The Commissioner has conducted an inspection or other investigation of the facility and has determined that the applicant complies with 105 CMR 150.000: Standards for Long-term Care Facilities;"), .nonoperative, 41259⟩,
  -- and (2) The Commissioner has conducted an investigation of the applicant and determined that the applicant is suitable and responsible to establish or maintain a long-term care facility.
  ⟨.statement, "", .yes, .no, "and (2) The Commissioner has conducted an investigation of the applicant and determined that the applicant is suitable and responsible to establish or maintain a long-term care facility.", [], (.fact "and (2) The Commissioner has conducted an investigation of the applicant and determined that the applicant is suitable and responsible to establish or maintain a long-term care facility."), .nonoperative, 41260⟩,
  -- (B) The Department may issue a provisional or probationary license for a period not to exceed one year when public necessity and convenience require, or to prevent undue hardship, to an applicant or facility which has been the subject of a proceeding for license revocation or termination of Medicare or Medicaid certification that was resolved by reconsideration or a settlement agreement, if the Commissioner has determined, based upon inspection or investigation:
  ⟨.permission, "The Department", (.fact "when public necessity and convenience require, or to prevent undue hardship, to an applicant or facility which has been the subject of a proceeding for license revocation or termination of Medicare or Medicaid certification that was resolved by reconsideration or a settlement agreement, if the Commissioner has determined, based upon inspection or investigation"), .no, "issue a provisional or probationary license for a period not to exceed one year", [⟨"not to exceed one year",.le,1,1,"year"⟩], (.fact "issue a provisional or probationary license for a period not to exceed one year"), .review, 41261⟩,
  -- (1) the applicant or facility is currently in substantial compliance;
  ⟨.statement, "", .yes, .no, "(1) the applicant or facility is currently in substantial compliance;", [], (.fact "(1) the applicant or facility is currently in substantial compliance;"), .nonoperative, 41262⟩,
  -- and (2) the applicant or facility has demonstrated the potential for maintaining substantial compliance throughout the period of the provisional or probationary license.
  ⟨.statement, "", .yes, .no, "and (2) the applicant or facility has demonstrated the potential for maintaining substantial compliance throughout the period of the provisional or probationary license.", [], (.fact "and (2) the applicant or facility has demonstrated the potential for maintaining substantial compliance throughout the period of the provisional or probationary license."), .nonoperative, 41263⟩
]
def art2820 : Article := ⟨2820,"105 CMR 153.010",art2820p0⟩

-- 105 CMR 153.011 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2821p0 : Array Rule := #[
  -- Each licensee shall update and keep current all information required by 105 CMR 153.000 or otherwise required by the Commissioner.
  ⟨.duty, "Each licensee", .yes, .no, "update and keep current all information required by 105 CMR 153.000 or otherwise required by the Commissioner", [], (.fact "update and keep current all information required by 105 CMR 153.000 or otherwise required by the Commissioner"), .review, 41264⟩,
  -- Any document that amends, supplements, updates or otherwise alters any document required to be filed shall be filed with the Department within 30 days of the execution thereof.
  ⟨.duty, "Any document", (.fact "that amends, supplements, updates or otherwise alters any document required to be filed"), .no, "be filed with the Department within 30 days of the execution thereof", [⟨"within 30 days",.le,30,1,"day"⟩], (.both (.fact "be filed with the Department") (.quantity "elapsed | within 30 days of the execution thereof" ⟨"within 30 days",.le,30,1,"day"⟩)), .review, 41265⟩,
  -- Any changes in or additions to the content of the information contained in any document required to be filed shall be reported to the Department within 30 days of such change or addition.
  ⟨.duty, "Any changes in or additions to the content of the information contained in any document required to be filed", .yes, .no, "be reported to the Department within 30 days of such change or addition", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be reported to the Department within 30 days of such change or addition"), .review, 41266⟩
]
def art2821 : Article := ⟨2821,"105 CMR 153.011",art2821p0⟩

-- 105 CMR 153.012 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2822p0 : Array Rule := #[
  -- (A) Each of the following, in and of itself, constitutes full and adequate ground for deeming an applicant or licensee neither suitable nor responsible to establish or maintain a long-term care facility:
  ⟨.inactive, "", .yes, .no, "(A) Each of the following, in and of itself, constitutes full and adequate ground for deeming an applicant or licensee neither suitable nor responsible to establish or maintain a long-term care facility:", [], (.fact "(A) Each of the following, in and of itself, constitutes full and adequate ground for deeming an applicant or licensee neither suitable nor responsible to establish or maintain a long-term care facility:"), .withheld, 41267⟩,
  -- (1) The applicant or licensee has failed to demonstrate legal capacity, as demonstrated by such documents as articles of incorporation, to provide the services for which a license is sought.
  ⟨.inactive, "", .yes, .no, "(1) The applicant or licensee has failed to demonstrate legal capacity, as demonstrated by such documents as articles of incorporation, to provide the services for which a license is sought.", [], (.fact "(1) The applicant or licensee has failed to demonstrate legal capacity, as demonstrated by such documents as articles of incorporation, to provide the services for which a license is sought."), .withheld, 41268⟩,
  -- (2) The applicant or licensee has acted in a manner resulting in jeopardy to the health, safety or welfare of residents of any health institution or facility.
  ⟨.inactive, "", .yes, .no, "(2) The applicant or licensee has acted in a manner resulting in jeopardy to the health, safety or welfare of residents of any health institution or facility.", [], (.fact "(2) The applicant or licensee has acted in a manner resulting in jeopardy to the health, safety or welfare of residents of any health institution or facility."), .withheld, 41269⟩,
  -- (3) The applicant or licensee has prevented or attempted to impede the work of any duly authorized representative of the Department or the lawful enforcement of any provision of M.G.L. c. 111 or regulations promulgated thereunder.
  ⟨.inactive, "", .yes, .no, "(3) The applicant or licensee has prevented or attempted to impede the work of any duly authorized representative of the Department or the lawful enforcement of any provision of M.G.L. c. 111 or regulations promulgated thereunder.", [], (.fact "(3) The applicant or licensee has prevented or attempted to impede the work of any duly authorized representative of the Department or the lawful enforcement of any provision of M.G.L. c. 111 or regulations promulgated thereunder."), .withheld, 41270⟩,
  -- (4) The applicant plans to assume or has assumed ownership of a long-term care facility in an effort to circumvent the effect and purpose of 105 CMR 153.000.
  ⟨.inactive, "", .yes, .no, "(4) The applicant plans to assume or has assumed ownership of a long-term care facility in an effort to circumvent the effect and purpose of 105 CMR 153.000.", [], (.fact "(4) The applicant plans to assume or has assumed ownership of a long-term care facility in an effort to circumvent the effect and purpose of 105 CMR 153.000."), .withheld, 41271⟩,
  -- (5) The applicant or licensee does not have sufficient financial resources to provide services required by state and federal regulations and/or the financial management of one or more facilities for which an applicant or licensee was licensed has resulted in the filing of a petition for bankruptcy related to the financial solvency of the facility or has otherwise resulted in a lack of sufficient financial resources to provide services required by state and federal regulations.
  ⟨.inactive, "", .yes, .no, "(5) The applicant or licensee does not have sufficient financial resources to provide services required by state and federal regulations and/or the financial management of one or more facilities for which an applicant or licensee was licensed has resulted in the filing of a petition for bankruptcy related to the financial solvency of the facility or has otherwise resulted in a lack of sufficient financial resources to provide services required by state and federal regulations.", [], (.fact "(5) The applicant or licensee does not have sufficient financial resources to provide services required by state and federal regulations and/or the financial management of one or more facilities for which an applicant or licensee was licensed has resulted in the filing of a petition for bankruptcy related to the financial solvency of the facility or has otherwise resulted in a lack of sufficient financial resources to provide services required by state and federal regulations."), .withheld, 41272⟩,
  -- (6) A facility operated by the applicant or licensee or a facility in which the applicant or licensee owns a 50% or greater interest or acts as a corporate officer or member of the board of directors has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility.
  ⟨.inactive, "", .yes, .no, "(6) A facility operated by the applicant or licensee or a facility in which the applicant or licensee owns a 50% or greater interest or acts as a corporate officer or member of the board of directors has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility.", [], (.fact "(6) A facility operated by the applicant or licensee or a facility in which the applicant or licensee owns a 50% or greater interest or acts as a corporate officer or member of the board of directors has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility."), .withheld, 41273⟩,
  -- (7) The applicant or licensee has maintained a substandard level of care, as measured by compliance with applicable licensing regulations in Massachusetts or elsewhere, with applicable federal conditions of participation in Medicare and Medicaid and other pertinent evidence, in any institution for which the applicant or licensee has been a licensee in Massachusetts or elsewhere.
  ⟨.inactive, "", .yes, .no, "(7) The applicant or licensee has maintained a substandard level of care, as measured by compliance with applicable licensing regulations in Massachusetts or elsewhere, with applicable federal conditions of participation in Medicare and Medicaid and other pertinent evidence, in any institution for which the applicant or licensee has been a licensee in Massachusetts or elsewhere.", [], (.fact "(7) The applicant or licensee has maintained a substandard level of care, as measured by compliance with applicable licensing regulations in Massachusetts or elsewhere, with applicable federal conditions of participation in Medicare and Medicaid and other pertinent evidence, in any institution for which the applicant or licensee has been a licensee in Massachusetts or elsewhere."), .withheld, 41274⟩,
  -- (a) The serious violation of applicable regulations shall constitute the maintenance of a substandard level of care.
  ⟨.inactive, "", .yes, .no, "(a) The serious violation of applicable regulations shall constitute the maintenance of a substandard level of care.", [], (.fact "(a) The serious violation of applicable regulations shall constitute the maintenance of a substandard level of care."), .withheld, 41275⟩,
  -- (b) For purposes of 105 CMR 153.012(A)(7), the following factors will be considered in determining whether a violation of applicable regulations is “serious”.
  ⟨.inactive, "", .yes, .no, "(b) For purposes of 105 CMR 153.012(A)(7), the following factors will be considered in determining whether a violation of applicable regulations is “serious”.", [], (.fact "(b) For purposes of 105 CMR 153.012(A)(7), the following factors will be considered in determining whether a violation of applicable regulations is “serious”."), .withheld, 41276⟩,
  -- 1. The extent of any violation including, but not limited to: i. the number of residents affected;
  ⟨.inactive, "", .yes, .no, "1. The extent of any violation including, but not limited to: i. the number of residents affected;", [], (.fact "1. The extent of any violation including, but not limited to: i. the number of residents affected;"), .withheld, 41277⟩,
  -- ii. the length of time the violation persists;
  ⟨.inactive, "", .yes, .no, "ii. the length of time the violation persists;", [], (.fact "ii. the length of time the violation persists;"), .withheld, 41278⟩,
  -- and iii. the frequency of the violation.
  ⟨.inactive, "", .yes, .no, "and iii. the frequency of the violation.", [], (.fact "and iii. the frequency of the violation."), .withheld, 41279⟩,
  -- 2. The actual or potential impact of any violation on residents of the facility.
  ⟨.inactive, "", .yes, .no, "2. The actual or potential impact of any violation on residents of the facility.", [], (.fact "2. The actual or potential impact of any violation on residents of the facility."), .withheld, 41280⟩,
  -- Violation of regulations in the following areas will be presumed to have an adverse impact upon residents: i. residents' rights;
  ⟨.inactive, "", .yes, .no, "Violation of regulations in the following areas will be presumed to have an adverse impact upon residents: i. residents' rights;", [], (.fact "Violation of regulations in the following areas will be presumed to have an adverse impact upon residents: i. residents' rights;"), .withheld, 41281⟩,
  -- ii. nursing services; medication and diet;
  ⟨.inactive, "", .yes, .no, "ii. nursing services; medication and diet;", [], (.fact "ii. nursing services; medication and diet;"), .withheld, 41282⟩,
  -- iii. resident comfort; iv. resident cleanliness and grooming;
  ⟨.inactive, "", .yes, .no, "iii. resident comfort; iv. resident cleanliness and grooming;", [], (.fact "iii. resident comfort; iv. resident cleanliness and grooming;"), .withheld, 41283⟩,
  -- v. resident safety; vi. use of restraints;
  ⟨.inactive, "", .yes, .no, "v. resident safety; vi. use of restraints;", [], (.fact "v. resident safety; vi. use of restraints;"), .withheld, 41284⟩,
  -- vii. sanitation; viii. linen supply;
  ⟨.inactive, "", .yes, .no, "vii. sanitation; viii. linen supply;", [], (.fact "vii. sanitation; viii. linen supply;"), .withheld, 41285⟩,
  -- ix. resident abuse, mistreatment or neglect;
  ⟨.inactive, "", .yes, .no, "ix. resident abuse, mistreatment or neglect;", [], (.fact "ix. resident abuse, mistreatment or neglect;"), .withheld, 41286⟩,
  -- or x. misappropriation of resident property.
  ⟨.inactive, "", .yes, .no, "or x. misappropriation of resident property.", [], (.fact "or x. misappropriation of resident property."), .withheld, 41287⟩,
  -- (B) Factors that have a significant bearing on the suitability and responsibility of an applicant or licensee include, but are not limited to:
  ⟨.inactive, "", .yes, .no, "(B) Factors that have a significant bearing on the suitability and responsibility of an applicant or licensee include, but are not limited to:", [], (.fact "(B) Factors that have a significant bearing on the suitability and responsibility of an applicant or licensee include, but are not limited to:"), .withheld, 41288⟩,
  -- (1) The applicant or licensee has failed to demonstrate competence and experience in operating a long-term care facility.
  ⟨.inactive, "", .yes, .no, "(1) The applicant or licensee has failed to demonstrate competence and experience in operating a long-term care facility.", [], (.fact "(1) The applicant or licensee has failed to demonstrate competence and experience in operating a long-term care facility."), .withheld, 41289⟩,
  -- (2) The applicant or licensee has failed to report patient or resident abuse, mistreatment or neglect to the Department as required under M.G.L. c. 111, § 72(G).
  ⟨.inactive, "", .yes, .no, "(2) The applicant or licensee has failed to report patient or resident abuse, mistreatment or neglect to the Department as required under M.G.L. c. 111, § 72(G).", [], (.fact "(2) The applicant or licensee has failed to report patient or resident abuse, mistreatment or neglect to the Department as required under M.G.L. c. 111, § 72(G)."), .withheld, 41290⟩
]
def art2822p1 : Array Rule := #[
  -- (3) The applicant or licensee has been convicted of, pleaded guilty to, or has, in a judicial proceeding, admitted facts sufficient for a finding that he or she is guilty of, any felony.
  ⟨.inactive, "", .yes, .no, "(3) The applicant or licensee has been convicted of, pleaded guilty to, or has, in a judicial proceeding, admitted facts sufficient for a finding that he or she is guilty of, any felony.", [], (.fact "(3) The applicant or licensee has been convicted of, pleaded guilty to, or has, in a judicial proceeding, admitted facts sufficient for a finding that he or she is guilty of, any felony."), .withheld, 41291⟩,
  -- (4) The Attorney General has filed an action in any court concerning conditions in any health care facility for which the applicant or licensee was licensed, if that lawsuit resulted in an order or judgment against the applicant or licensee granting damages or any form of equitable relief, including an injunction.
  ⟨.inactive, "", .yes, .no, "(4) The Attorney General has filed an action in any court concerning conditions in any health care facility for which the applicant or licensee was licensed, if that lawsuit resulted in an order or judgment against the applicant or licensee granting damages or any form of equitable relief, including an injunction.", [], (.fact "(4) The Attorney General has filed an action in any court concerning conditions in any health care facility for which the applicant or licensee was licensed, if that lawsuit resulted in an order or judgment against the applicant or licensee granting damages or any form of equitable relief, including an injunction."), .withheld, 41292⟩,
  -- (5) A facility owned or operated by the applicant or licensee has been the subject of proceedings that were ultimately resolved by settlement agreement but that were initiated to suspend, deny or revoke the license or renewal license or to deny, cancel or revoke the Medicaid certification of the facility.
  ⟨.inactive, "", .yes, .no, "(5) A facility owned or operated by the applicant or licensee has been the subject of proceedings that were ultimately resolved by settlement agreement but that were initiated to suspend, deny or revoke the license or renewal license or to deny, cancel or revoke the Medicaid certification of the facility.", [], (.fact "(5) A facility owned or operated by the applicant or licensee has been the subject of proceedings that were ultimately resolved by settlement agreement but that were initiated to suspend, deny or revoke the license or renewal license or to deny, cancel or revoke the Medicaid certification of the facility."), .withheld, 41293⟩,
  -- (6) The applicant or licensee has obtained or attempted to obtain a license by fraud or misrepresentation or by submitting false information.
  ⟨.inactive, "", .yes, .no, "(6) The applicant or licensee has obtained or attempted to obtain a license by fraud or misrepresentation or by submitting false information.", [], (.fact "(6) The applicant or licensee has obtained or attempted to obtain a license by fraud or misrepresentation or by submitting false information."), .withheld, 41294⟩,
  -- (7) The applicant or licensee has employed in a management or supervisory position a person whom a hearing officer has determined, pursuant to 105 CMR 153.018, to be unsuitable or not responsible to establish or maintain a long-term care facility.
  ⟨.inactive, "", .yes, .no, "(7) The applicant or licensee has employed in a management or supervisory position a person whom a hearing officer has determined, pursuant to 105 CMR 153.018, to be unsuitable or not responsible to establish or maintain a long-term care facility.", [], (.fact "(7) The applicant or licensee has employed in a management or supervisory position a person whom a hearing officer has determined, pursuant to 105 CMR 153.018, to be unsuitable or not responsible to establish or maintain a long-term care facility."), .withheld, 41295⟩,
  -- (8) The applicant's or licensee's license or certificate of registration as a nursing home administrator has been suspended, revoked or denied.
  ⟨.inactive, "", .yes, .no, "(8) The applicant's or licensee's license or certificate of registration as a nursing home administrator has been suspended, revoked or denied.", [], (.fact "(8) The applicant's or licensee's license or certificate of registration as a nursing home administrator has been suspended, revoked or denied."), .withheld, 41296⟩,
  -- (9) A facility owned or operated by the applicant or licensee has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility.
  ⟨.inactive, "", .yes, .no, "(9) A facility owned or operated by the applicant or licensee has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility.", [], (.fact "(9) A facility owned or operated by the applicant or licensee has been the subject of proceedings that resulted in the suspension, denial or revocation of the license or renewal license of the facility or has been the subject of proceedings that resulted in the denial, cancellation or revocation of the medicaid certification of the facility."), .withheld, 41297⟩
]
def art2822 : Article := ⟨2822,"105 CMR 153.012",(art2822p0 ++ art2822p1)⟩

-- 105 CMR 153.013 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2823p0 : Array Rule := #[
  -- The Commissioner may summarily suspend a license pending further proceedings for revocation of or refusal to renew a license whenever the Commissioner finds jeopardy exists at a long-term care facility.
  ⟨.permission, "The Commissioner", (.fact "whenever the Commissioner finds jeopardy exists at a long-term care facility"), .no, "summarily suspend a license pending further proceedings for revocation of or refusal to renew a license", [], (.fact "summarily suspend a license pending further proceedings for revocation of or refusal to renew a license"), .review, 41298⟩
]
def art2823 : Article := ⟨2823,"105 CMR 153.013",art2823p0⟩

-- 105 CMR 153.014 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2824p0 : Array Rule := #[
  -- Care Facility Each of the following, in and of itself, shall constitute full and adequate ground on which to deny, revoke, or refuse to renew a license to operate a long-term care facility:
  ⟨.construction, "Care Facility Each of the following, in and of itself", .yes, .no, "constitute full and adequate ground on which to deny, revoke, or refuse to renew a license to operate a long-term care facility", [], (.fact "constitute full and adequate ground on which to deny, revoke, or refuse to renew a license to operate a long-term care facility"), .review, 41299⟩,
  -- (A) The applicant or licensee is not suitable or responsible to operate a long-term care facility.
  ⟨.statement, "", .yes, .no, "(A) The applicant or licensee is not suitable or responsible to operate a long-term care facility.", [], (.fact "(A) The applicant or licensee is not suitable or responsible to operate a long-term care facility."), .nonoperative, 41300⟩,
  -- (B) The licensee has failed to remedy or correct a cited violation by the date specified in a written notice from the Department under M.G.L. c. 111, § 72E, or by the date specified in the plan of correction accepted or modified by the Department, unless the licensee demonstrates to the satisfaction of the Department that such failure was not due to any neglect of duty and occurred despite his or her good faith attempt to make correction by the specified time.
  ⟨.statement, "", .yes, .no, "(B) The licensee has failed to remedy or correct a cited violation by the date specified in a written notice from the Department under M.G.L. c. 111, § 72E, or by the date specified in the plan of correction accepted or modified by the Department, unless the licensee demonstrates to the satisfaction of the Department that such failure was not due to any neglect of duty and occurred despite his or her good faith attempt to make correction by the specified time.", [], (.fact "(B) The licensee has failed to remedy or correct a cited violation by the date specified in a written notice from the Department under M.G.L. c. 111, § 72E, or by the date specified in the plan of correction accepted or modified by the Department, unless the licensee demonstrates to the satisfaction of the Department that such failure was not due to any neglect of duty and occurred despite his or her good faith attempt to make correction by the specified time."), .nonoperative, 41301⟩,
  -- (C) There has been a finding of jeopardy in the long-term care facility.
  ⟨.statement, "", .yes, .no, "(C) There has been a finding of jeopardy in the long-term care facility.", [], (.fact "(C) There has been a finding of jeopardy in the long-term care facility."), .nonoperative, 41302⟩,
  -- (D) There are deficiencies in the long-term care facility that seriously limit the capacity of the facility to provide adequate care.
  ⟨.statement, "", .yes, .no, "(D) There are deficiencies in the long-term care facility that seriously limit the capacity of the facility to provide adequate care.", [], (.fact "(D) There are deficiencies in the long-term care facility that seriously limit the capacity of the facility to provide adequate care."), .nonoperative, 41303⟩,
  -- (E) The long-term care facility has been found in violation of the same or a similar regulation twice or more within a 12-month period.
  ⟨.statement, "", .yes, .no, "(E) The long-term care facility has been found in violation of the same or a similar regulation twice or more within a 12-month period.", [], (.fact "(E) The long-term care facility has been found in violation of the same or a similar regulation twice or more within a 12-month period."), .nonoperative, 41304⟩,
  -- (F) The facility has been denied a certificate of inspection by the Department of Public Health, Office of Public Safety and Inspections or the head of the local fire department pursuant to M.G.L. c. 111, § 71.
  ⟨.statement, "", .yes, .no, "(F) The facility has been denied a certificate of inspection by the Department of Public Health, Office of Public Safety and Inspections or the head of the local fire department pursuant to M.G.L. c. 111, § 71.", [], (.fact "(F) The facility has been denied a certificate of inspection by the Department of Public Health, Office of Public Safety and Inspections or the head of the local fire department pursuant to M.G.L. c. 111, § 71."), .nonoperative, 41305⟩,
  -- (G) The applicant or licensee has failed to comply with the change of ownership or closure requirements of 105 CMR 153.000.
  ⟨.statement, "", .yes, .no, "(G) The applicant or licensee has failed to comply with the change of ownership or closure requirements of 105 CMR 153.000.", [], (.fact "(G) The applicant or licensee has failed to comply with the change of ownership or closure requirements of 105 CMR 153.000."), .nonoperative, 41306⟩,
  -- (H) The applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:
  ⟨.statement, "", .yes, .no, "(H) The applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:", [], (.fact "(H) The applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:"), .nonoperative, 41307⟩,
  -- (1) abuse, mistreatment or neglect of any resident of a long-term care facility;
  ⟨.statement, "", .yes, .no, "(1) abuse, mistreatment or neglect of any resident of a long-term care facility;", [], (.fact "(1) abuse, mistreatment or neglect of any resident of a long-term care facility;"), .nonoperative, 41308⟩,
  -- (2) rape, felonious assault or any other felony against a person;
  ⟨.statement, "", .yes, .no, "(2) rape, felonious assault or any other felony against a person;", [], (.fact "(2) rape, felonious assault or any other felony against a person;"), .nonoperative, 41309⟩,
  -- or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program or the misuse of resident funds, unless said applicant or licensee has been determined suitable for licensure pursuant to a formal settlement agreement or the application of previous regulatory provisions.
  ⟨.statement, "", .yes, .no, "or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program or the misuse of resident funds, unless said applicant or licensee has been determined suitable for licensure pursuant to a formal settlement agreement or the application of previous regulatory provisions.", [], (.fact "or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program or the misuse of resident funds, unless said applicant or licensee has been determined suitable for licensure pursuant to a formal settlement agreement or the application of previous regulatory provisions."), .nonoperative, 41310⟩
]
def art2824 : Article := ⟨2824,"105 CMR 153.014",art2824p0⟩

-- 105 CMR 153.015 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2825p0 : Array Rule := #[
  -- (A) If the Commissioner determines that a long-term care facility does not substantially comply with M.G.L. c. 111, §§ 70E and 71 through 72L½, 105 CMR 150.000: Standards for Long-term Care Facilities, 105 CMR 153.000, or 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry;
  ⟨.statement, "", .yes, .no, "(A) If the Commissioner determines that a long-term care facility does not substantially comply with M.G.L. c. 111, §§ 70E and 71 through 72L½, 105 CMR 150.000: Standards for Long-term Care Facilities, 105 CMR 153.000, or 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry;", [], (.fact "(A) If the Commissioner determines that a long-term care facility does not substantially comply with M.G.L. c. 111, §§ 70E and 71 through 72L½, 105 CMR 150.000: Standards for Long-term Care Facilities, 105 CMR 153.000, or 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry;"), .nonoperative, 41311⟩,
  -- or for a long-term care facility that participates in the Medicare or Medicaid program(s), the federal conditions of participation at 42 CFR 483, the Commissioner may issue an order that the long-term care facility shall limit or not admit any new residents after a date specified by the Commissioner.
  ⟨.permission, "or for a long-term care facility", (.fact "that participates in the Medicare or Medicaid program(s), the federal conditions of participation at 42 CFR 483, the Commissioner"), .no, "issue an order that the long-term care facility shall limit or not admit any new residents after a date specified by the Commissioner", [], (.fact "issue an order that the long-term care facility shall limit or not admit any new residents after a date specified by the Commissioner"), .review, 41312⟩,
  -- (B) If the Commissioner determines that jeopardy exists in a long-term care facility, the Commissioner may issue an order that the long-term care facility limit or not admit any new residents as of the date of the order.
  ⟨.permission, "the Commissioner", (.fact "If the Commissioner determines that jeopardy exists in a long-term care facility"), .no, "issue an order that the long-term care facility limit or not admit any new residents as of the date of the order", [], (.fact "issue an order that the long-term care facility limit or not admit any new residents as of the date of the order"), .review, 41313⟩,
  -- Any such order will set forth the facts on which the Commissioner based the determination that a situation or condition occurring at the long-term care facility, such as an uncontrolled "outbreak or cluster" as defined in 105 CMR 300.020: Definitions, presents an imminent threat to the health or safety of residents.
  ⟨.procedure, "Any such order", .yes, .no, "set forth the facts on which the Commissioner based the determination that a situation or condition occurring at the long-term care facility, such as an uncontrolled \"outbreak or cluster\" as defined in 105 CMR 300.020: Definitions, presents an imminent threat to the health or safety of residents", [], (.fact "set forth the facts on which the Commissioner based the determination that a situation or condition occurring at the long-term care facility, such as an uncontrolled \"outbreak or cluster\" as defined in 105 CMR 300.020: Definitions, presents an imminent threat to the health or safety of residents"), .review, 41314⟩,
  -- (C) The Commissioner, absent a determination of jeopardy, shall not order the licensee to limit or not admit new residents until the licensee has been notified that the long-term care facility does not substantially comply with applicable state statutes or regulations or with the applicable federal conditions of participation and that a decision to limit or cease new admissions is contemplated, and the licensee has had a reasonable opportunity to correct the cited deficiencies.
  ⟨.ban, "The Commissioner, absent a determination of jeopardy", .yes, .no, "order the licensee to limit or not admit new residents until the licensee has been notified that the long-term care facility does not substantially comply with applicable state statutes or regulations or with the applicable federal conditions of participation and that a decision to limit or cease new admissions is contemplated, and the licensee has had a reasonable opportunity to correct the cited deficiencies", [], (.fact "order the licensee to limit or not admit new residents until the licensee has been notified that the long-term care facility does not substantially comply with applicable state statutes or regulations or with the applicable federal conditions of participation and that a decision to limit or cease new admissions is contemplated, and the licensee has had a reasonable opportunity to correct the cited deficiencies"), .review, 41315⟩,
  -- (D) Whenever an order to limit or not admit any new residents to the long-term care facility is made, the licensee may appeal the order pursuant to the procedures set forth at 105 CMR 153.018(D).
  ⟨.permission, "the licensee", (.fact "Whenever an order to limit or not admit any new residents to the long-term care facility is made"), .no, "appeal the order pursuant to the procedures set forth at 105 CMR 153.018(D)", [], (.fact "appeal the order pursuant to the procedures set forth at 105 CMR 153.018(D)"), .review, 41316⟩,
  -- (E) An order that a long-term care facility shall limit or not admit any new residents shall be rescinded as soon as practicable after the Commissioner determines (i) that the long-term care facility is in substantial compliance with the applicable state statutes or regulations, or with the applicable federal conditions of participation, or (ii) that the situation or condition on which the determination of jeopardy was based no longer exists or no longer presents an imminent threat to the health or safety of residents at the long-term care facility.
  ⟨.duty, "An order", (.fact "that a long-term care facility"), .no, "limit or not admit any new residents shall be rescinded as soon as practicable after the Commissioner determines (i) that the long-term care facility is in substantial compliance with the applicable state statutes or regulations, or with the applicable federal conditions of participation, or (ii) that the situation or condition on which the determination of jeopardy was based no longer exists or no longer presents an imminent threat to the health or safety of residents at the long-term care facility", [], (.fact "limit or not admit any new residents shall be rescinded as soon as practicable after the Commissioner determines (i) that the long-term care facility is in substantial compliance with the applicable state statutes or regulations, or with the applicable federal conditions of participation, or (ii) that the situation or condition on which the determination of jeopardy was based no longer exists or no longer presents an imminent threat to the health or safety of residents at the long-term care facility"), .review, 41317⟩
]
def art2825 : Article := ⟨2825,"105 CMR 153.015",art2825p0⟩

-- 105 CMR 153.017 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2826p0 : Array Rule := #[
  -- (A) Whenever the Department initiates an action to deny or revoke a license pursuant to 105 CMR 153.000, the Department shall require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative that:
  ⟨.duty, "the Department", (.fact "Whenever the Department initiates an action to deny or revoke a license pursuant to 105 CMR 153.000"), .no, "require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative that", [], (.fact "require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative that"), .review, 41318⟩,
  -- (1) an action to deny or revoke the facility's license has been initiated;
  ⟨.statement, "", .yes, .no, "(1) an action to deny or revoke the facility's license has been initiated;", [], (.fact "(1) an action to deny or revoke the facility's license has been initiated;"), .nonoperative, 41319⟩,
  -- (2) explains the basis for the action;
  ⟨.statement, "", .yes, .no, "(2) explains the basis for the action;", [], (.fact "(2) explains the basis for the action;"), .nonoperative, 41320⟩,
  -- (3) suggests the general timetable for the enforcement process and possible relocation;
  ⟨.statement, "", .yes, .no, "(3) suggests the general timetable for the enforcement process and possible relocation;", [], (.fact "(3) suggests the general timetable for the enforcement process and possible relocation;"), .nonoperative, 41321⟩,
  -- and (4) confirms that a second notice will be transmitted if resident relocation is imminent.
  ⟨.procedure, "and (4) confirms", (.both (.fact "if resident relocation is imminent") (.fact "that a second notice")), .no, "be transmitted", [], (.fact "be transmitted"), .review, 41322⟩,
  -- (B) Whenever it appears likely that a license denial or revocation action commenced pursuant to 105 CMR 153.000 will result in the imminent relocation of residents, the Department shall require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative of:
  ⟨.duty, "the Department", (.fact "Whenever it appears likely that a license denial or revocation action commenced pursuant to 105 CMR 153.000 will result in the imminent relocation of residents"), .no, "require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative of", [], (.fact "require the current owner or licensee to immediately provide notice in writing to each resident or the resident’s legal representative of"), .review, 41323⟩,
  -- (1) the status of the enforcement action;
  ⟨.statement, "", .yes, .no, "(1) the status of the enforcement action;", [], (.fact "(1) the status of the enforcement action;"), .nonoperative, 41324⟩,
  -- (2) the timetable and procedures for the relocation process;
  ⟨.statement, "", .yes, .no, "(2) the timetable and procedures for the relocation process;", [], (.fact "(2) the timetable and procedures for the relocation process;"), .nonoperative, 41325⟩,
  -- and (3) the facility representative to contact with respect to the relocation process.
  ⟨.statement, "", .yes, .no, "and (3) the facility representative to contact with respect to the relocation process.", [], (.fact "and (3) the facility representative to contact with respect to the relocation process."), .nonoperative, 41326⟩,
  -- (C) Whenever the Department initiates an action to summarily suspend a license, the Department shall afford residents or their legal representatives notification of relocation if, and to the extent that, circumstances allow.
  ⟨.duty, "the Department", (.both (.fact "Whenever the Department initiates an action to summarily suspend a license") (.fact "if, and to the extent that, circumstances allow")), .no, "afford residents or their legal representatives notification of relocation", [], (.fact "afford residents or their legal representatives notification of relocation"), .review, 41327⟩,
  -- (D) In those cases where a resident is not competent to understand the notices, the facility shall immediately notify the resident's legal representative.
  ⟨.duty, "In those cases the facility", (.fact "where a resident is not competent to understand the notices"), .no, "immediately notify the resident's legal representative", [], (.fact "immediately notify the resident's legal representative"), .review, 41328⟩
]
def art2826 : Article := ⟨2826,"105 CMR 153.017",art2826p0⟩

-- 105 CMR 153.018 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2827p0 : Array Rule := #[
  -- (A) Suspension of a License. (1) Upon written request, the licensee shall be afforded an opportunity to be heard concerning the suspension of a license by the Commissioner.
  ⟨.duty, "Suspension of a License. (1) the licensee", (.fact "Upon written request"), .no, "be afforded an opportunity to be heard concerning the suspension of a license by the Commissioner", [], (.fact "be afforded an opportunity to be heard concerning the suspension of a license by the Commissioner"), .review, 41329⟩,
  -- (2) Such a hearing shall be initiated pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension.
  ⟨.duty, "Such a hearing", .yes, .no, "be initiated pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension", [⟨"no later than 21 calendar days",.le,21,1,"calendar day"⟩], (.fact "be initiated pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure no later than 21 calendar days after the effective date of the suspension"), .review, 41330⟩,
  -- (3) In cases of suspension of a license, the hearing officer shall determine whether the Department has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, a jeopardy situation.
  ⟨.duty, "In cases of suspension of a license, the hearing officer", .yes, .no, "determine whether the Department has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, a jeopardy situation", [], (.fact "determine whether the Department has proved by a preponderance of the evidence that there existed, immediately prior to or at the time of the suspension, a jeopardy situation"), .review, 41331⟩,
  -- (B) Revocation of or Refusal to Renew License.
  ⟨.statement, "", .yes, .no, "(B) Revocation of or Refusal to Renew License.", [], (.fact "(B) Revocation of or Refusal to Renew License."), .nonoperative, 41332⟩,
  -- (1) A license may be revoked or refused renewal only after a hearing as required by M.G.L. c. 111, § 71.
  ⟨.permission, "A license", .yes, .no, "be revoked or refused renewal only after a hearing as required by M.G.L. c. 111, § 71", [], (.fact "be revoked or refused renewal only after a hearing as required by M.G.L. c. 111, § 71"), .review, 41333⟩,
  -- (2) If the Commissioner determines that a licensee is not suitable or responsible or that a license should be revoked or refused renewal pursuant to 105 CMR 153.000, the Commissioner shall initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure .
  ⟨.duty, "the Commissioner", (.fact "If the Commissioner determines that a licensee is not suitable or responsible or that a license should be revoked or refused renewal pursuant to 105 CMR 153.000"), .no, "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [], (.fact "initiate a hearing pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 41334⟩,
  -- (3) In cases of revocation of or refusal to renew a license, the hearing officer shall determine whether the Department has proved by a preponderance of the evidence that the licensee is not suitable or responsible and/or that the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure.
  ⟨.duty, "In cases of revocation of or refusal to renew a license, the hearing officer", .yes, .no, "determine whether the Department has proved by a preponderance of the evidence that the licensee is not suitable or responsible and/or that the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure", [], (.fact "determine whether the Department has proved by a preponderance of the evidence that the licensee is not suitable or responsible and/or that the license should be revoked or refused renewal, based on relevant facts as they existed at or prior to the time the Commissioner initiated the hearing procedure"), .review, 41335⟩,
  -- (C) License Denial. (1) Upon receipt of notice that an application for licensure hereunder has been denied, an applicant may appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.permission, "License Denial. (1) an applicant", (.fact "Upon receipt of notice that an application for licensure hereunder has been denied"), .no, "appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [], (.fact "appeal to a hearing officer pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 41336⟩,
  -- (2) In cases of denial of an original license, the hearing officer shall determine whether the applicant has proved by preponderance of the evidence that he or she is suitable and responsible for licensure under M.G.L. c. 111, § 71 and 105 CMR 153.000.
  ⟨.duty, "In cases of denial of an original license, the hearing officer", .yes, .no, "determine whether the applicant has proved by preponderance of the evidence that he or she is suitable and responsible for licensure under M.G.L. c. 111, § 71 and 105 CMR 153.000", [], (.fact "determine whether the applicant has proved by preponderance of the evidence that he or she is suitable and responsible for licensure under M.G.L. c. 111, § 71 and 105 CMR 153.000"), .review, 41337⟩,
  -- (D) Limitation on New Admissions.
  ⟨.statement, "", .yes, .no, "(D) Limitation on New Admissions.", [], (.fact "(D) Limitation on New Admissions."), .nonoperative, 41338⟩,
  -- (1) An appeal of the Commissioner's order pursuant to 105 CMR 153.015 to limit or not admit any new residents at a long-term care facility may be requested by filing in writing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure within 14 calendar days of receipt of the order.
  ⟨.permission, "An appeal of the Commissioner's order pursuant to 105 CMR 153.015 to limit or not admit any new residents at a long-term care facility", .yes, .no, "be requested by filing in writing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure within 14 calendar days of receipt of the order", [⟨"within 14 calendar days",.le,14,1,"calendar day"⟩], (.fact "be requested by filing in writing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure within 14 calendar days of receipt of the order"), .review, 41339⟩,
  -- (2) An order to limit or not admit new residents shall remain in effect pending the hearing officer's decision on the appeal.
  ⟨.construction, "An order to limit or not admit new residents", .yes, .no, "remain in effect pending the hearing officer's decision on the appeal", [], (.fact "remain in effect pending the hearing officer's decision on the appeal"), .review, 41340⟩,
  -- (3) If the hearing officer finds the Department has proved by a preponderance of the evidence at the time the determination was made (a) that the subject long-term care facility was not in substantial compliance with the state statutes or regulations set forth in 105 CMR 153.015(A) or the federal conditions of participation at 42 CFR 483, or (b) jeopardy existed at the subject long-term care facility, then the hearing officer shall uphold the determination made by the Commissioner.
  ⟨.duty, "or (b) jeopardy existed at the subject long-term care facility, then the hearing officer", (.fact "If the hearing officer finds the Department has proved by a preponderance of the evidence at the time the determination was made (a) that the subject long-term care facility was not in substantial compliance with the state statutes or regulations set forth in 105 CMR 153.015(A) or the federal conditions of participation at 42 CFR 483"), .no, "uphold the determination made by the Commissioner", [], (.fact "uphold the determination made by the Commissioner"), .review, 41341⟩,
  -- (E) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection.
  ⟨.statement, "", .yes, .no, "(E) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection.", [], (.fact "(E) Denial, Revocation or Refusal to Renew Based on Lack of Certificate of Inspection."), .nonoperative, 41342⟩,
  -- If the Department is notified that the Office of Public Safety and Inspections or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the Office of Public Safety and Inspections, the Commissioner may:
  ⟨.permission, "and", (.both (.fact "If the Department is notified that the Office of Public Safety and Inspections or the head of the local fire department has denied any applicant or licensee a certificate of inspection") (.both (.fact "if requested") (.fact "that an appeal, has been duly denied by the Office of Public Safety and Inspections, the Commissioner"))), .no, "If the Department is notified that the Office of Public Safety and Inspections or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the Office of Public Safety and Inspections, the Commissioner may:", [], (.fact "If the Department is notified that the Office of Public Safety and Inspections or the head of the local fire department has denied any applicant or licensee a certificate of inspection, and that an appeal, if requested, has been duly denied by the Office of Public Safety and Inspections, the Commissioner may:"), .review, 41343⟩,
  -- (1) inform the applicant or licensee that the Department has been notified that a certificate of inspection has been denied;
  ⟨.statement, "", .yes, .no, "(1) inform the applicant or licensee that the Department has been notified that a certificate of inspection has been denied;", [], (.fact "(1) inform the applicant or licensee that the Department has been notified that a certificate of inspection has been denied;"), .nonoperative, 41344⟩,
  -- (2) offer the applicant or licensee an opportunity to submit a current certificate of inspection within two weeks, or within such other time period as the Commissioner shall designate;
  ⟨.duty, "offer the applicant or licensee an opportunity to submit a current certificate of inspection within two weeks, or within such other time period as the Commissioner", .yes, .no, "designate", [⟨"within two weeks",.le,2,1,"week"⟩], (.fact "designate"), .review, 41345⟩,
  -- or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing unless the applicant or licensee submits a current certificate of inspection within the time allowed.
  ⟨.statement, "", .yes, .no, "or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing unless the applicant or licensee submits a current certificate of inspection within the time allowed.", [], (.fact "or (3) deny, revoke or refuse to renew the license of the applicant or licensee without further hearing unless the applicant or licensee submits a current certificate of inspection within the time allowed."), .nonoperative, 41346⟩,
  -- (F) Denial, Revocation or Refusal to Renew Based on Criminal Record.
  ⟨.statement, "", .yes, .no, "(F) Denial, Revocation or Refusal to Renew Based on Criminal Record.", [], (.fact "(F) Denial, Revocation or Refusal to Renew Based on Criminal Record."), .nonoperative, 41347⟩,
  -- (1) If the Department determines that the applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:
  ⟨.statement, "", .yes, .no, "(1) If the Department determines that the applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:", [], (.fact "(1) If the Department determines that the applicant or licensee has been convicted of, pleaded guilty or nolo contendere to, or has, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:"), .nonoperative, 41348⟩,
  -- (a) abuse, mistreatment or neglect of any resident of a long-term care facility;
  ⟨.statement, "", .yes, .no, "(a) abuse, mistreatment or neglect of any resident of a long-term care facility;", [], (.fact "(a) abuse, mistreatment or neglect of any resident of a long-term care facility;"), .nonoperative, 41349⟩,
  -- (b) rape, felonious assault or any other felony against a person;
  ⟨.statement, "", .yes, .no, "(b) rape, felonious assault or any other felony against a person;", [], (.fact "(b) rape, felonious assault or any other felony against a person;"), .nonoperative, 41350⟩,
  -- or (c) a felony involving the misuse of funds in connection with the Medicaid or Medicare program including, but not limited to, the misuse of patient or resident funds, the Commissioner shall notify, in writing, said applicant or licensee that his or her application or license will be denied, revoked or refused renewal unless said applicant or licensee has been determined suitable for licensure pursuant to a formal settlement agreement or the application of previous regulatory provisions.
  ⟨.duty, "or (c) a felony involving the misuse of funds in connection with the Medicaid or Medicare program including, but not limited to, the misuse of patient or resident funds, the Commissioner", .yes, (.fact "unless said applicant or licensee has been determined suitable for licensure pursuant to a formal settlement agreement or the application of previous regulatory provisions"), "notify, in writing, said applicant or licensee that his or her application or license will be denied, revoked or refused renewal", [], (.fact "notify, in writing, said applicant or licensee that his or her application or license will be denied, revoked or refused renewal"), .review, 41351⟩,
  -- (2) Said notice shall include the factual basis for the Department's determination.
  ⟨.inclusion, "Said notice", .yes, .no, "the factual basis for the Department's determination", [], (.fact "the factual basis for the Department's determination"), .draft, 41352⟩
]
def art2827p1 : Array Rule := #[
  -- (3) The Commissioner shall afford the applicant or licensee 21 days, from receipt of the written notification, to submit court records to show that the conviction, plea or admission was not entered or made or has subsequently been vacated or reversed upon appeal.
  ⟨.duty, "The Commissioner", (.fact "upon appeal"), .no, "afford the applicant or licensee 21 days, from receipt of the written notification, to submit court records to show that the conviction, plea or admission was not entered or made or has subsequently been vacated or reversed", [], (.fact "afford the applicant or licensee 21 days, from receipt of the written notification, to submit court records to show that the conviction, plea or admission was not entered or made or has subsequently been vacated or reversed"), .review, 41353⟩,
  -- (4) The Commissioner shall deny, revoke or refuse to renew the license of the applicant or licensee without further hearing unless the applicant or licensee submits the documentation required in 105 CMR 153.018(F)(3).
  ⟨.duty, "The Commissioner", .yes, (.fact "unless the applicant or licensee submits the documentation required in 105 CMR 153.018(F)(3)"), "deny, revoke or refuse to renew the license of the applicant or licensee without further hearing", [], (.fact "deny, revoke or refuse to renew the license of the applicant or licensee without further hearing"), .review, 41354⟩
]
def art2827 : Article := ⟨2827,"105 CMR 153.018",(art2827p0 ++ art2827p1)⟩

-- 105 CMR 153.019 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2828p0 : Array Rule := #[
  -- (A) Determination of Suitability and Responsibility: Any hearing officer conducting a hearing hereunder shall determine the suitability or responsibility of any applicant or licensee on request, whether or not the applicant or licensee is licensed at the time the determination is made.
  ⟨.duty, "Determination of Suitability and Responsibility: Any hearing officer conducting a hearing hereunder", .yes, .no, "determine the suitability or responsibility of any applicant or licensee on request, whether or not the applicant or licensee is licensed at the time the determination is made", [], (.fact "determine the suitability or responsibility of any applicant or licensee on request, whether or not the applicant or licensee is licensed at the time the determination is made"), .review, 41355⟩,
  -- (B) If a hearing officer finds: (1) that the applicant or licensee is unsuitable or not responsible under any single provision of 105 CMR 153.012(A);
  ⟨.statement, "", .yes, .no, "(B) If a hearing officer finds: (1) that the applicant or licensee is unsuitable or not responsible under any single provision of 105 CMR 153.012(A);", [], (.fact "(B) If a hearing officer finds: (1) that the applicant or licensee is unsuitable or not responsible under any single provision of 105 CMR 153.012(A);"), .nonoperative, 41356⟩,
  -- or (2) that the applicant or licensee is unsuitable or not responsible under any combination of factors listed in 105 CMR 153.012(B);
  ⟨.statement, "", .yes, .no, "or (2) that the applicant or licensee is unsuitable or not responsible under any combination of factors listed in 105 CMR 153.012(B);", [], (.fact "or (2) that the applicant or licensee is unsuitable or not responsible under any combination of factors listed in 105 CMR 153.012(B);"), .nonoperative, 41357⟩,
  -- then the hearing officer shall uphold the decision of the Commissioner that the licensee is not suitable or responsible.
  ⟨.duty, "then the hearing officer", .yes, .no, "uphold the decision of the Commissioner that the licensee is not suitable or responsible", [], (.fact "uphold the decision of the Commissioner that the licensee is not suitable or responsible"), .review, 41358⟩,
  -- (C) If the hearing officer finds any single ground for denial of, revocation of or refusal to renew a license pursuant to 105 CMR 153.014, the hearing officer shall uphold the decision of the Commissioner to deny, revoke or refuse to renew the license.
  ⟨.duty, "revocation of or refusal to renew a license pursuant to 105 CMR 153.014, the hearing officer", (.fact "If the hearing officer finds any single ground for denial of"), .no, "uphold the decision of the Commissioner to deny, revoke or refuse to renew the license", [], (.fact "uphold the decision of the Commissioner to deny, revoke or refuse to renew the license"), .review, 41359⟩
]
def art2828 : Article := ⟨2828,"105 CMR 153.019",art2828p0⟩

-- 105 CMR 153.020 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2829p0 : Array Rule := #[
  -- of a License, and License Denial Whenever an applicant or licensee has been determined after hearing to be unsuitable or not responsible to establish or maintain any long-term care facility licensed by the Department, or whenever the license of any applicant or licensee has been revoked or denied or renewal has been refused, the applicant or licensee shall not establish or maintain any long-term care facility subject to licensure by the Department for a period of ten years.
  ⟨.ban, "of a License, and License Denial or the applicant or licensee", (.both (.fact "Whenever an applicant or licensee has been determined after hearing to be unsuitable or not responsible to establish or maintain any long-term care facility licensed by the Department") (.both (.fact "whenever the license of any applicant or licensee has been revoked or denied or renewal has been refused") (.fact "subject to licensure by the Department for a period of ten years"))), .no, "establish or maintain any long-term care facility", [], (.fact "establish or maintain any long-term care facility"), .review, 41360⟩,
  -- An applicant or licensee may establish or maintain a long-term care facility thereafter only if he or she demonstrates that his or her circumstances have significantly changed such that he or she has become suitable and responsible to establish or maintain a long-term care facility.
  ⟨.permission, "An applicant or licensee", (.fact "only if he or she demonstrates that his or her circumstances have significantly changed such that he or she has become suitable and responsible to establish or maintain a long-term care facility"), .no, "establish or maintain a long-term care facility thereafter", [], (.fact "establish or maintain a long-term care facility thereafter"), .review, 41361⟩
]
def art2829 : Article := ⟨2829,"105 CMR 153.020",art2829p0⟩

-- 105 CMR 153.021 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2830p0 : Array Rule := #[
  -- (A) Every long-term care facility's license must be displayed in a conspicuous place in the facility.
  ⟨.inactive, "", .yes, .no, "(A) Every long-term care facility's license must be displayed in a conspicuous place in the facility.", [], (.fact "(A) Every long-term care facility's license must be displayed in a conspicuous place in the facility."), .withheld, 41362⟩,
  -- (B) Each license shall be valid only in the possession of the person to whom it is issued and shall not be subject to sale, assignment or other transfer, voluntary or involuntary.
  ⟨.inactive, "", .yes, .no, "(B) Each license shall be valid only in the possession of the person to whom it is issued and shall not be subject to sale, assignment or other transfer, voluntary or involuntary.", [], (.fact "(B) Each license shall be valid only in the possession of the person to whom it is issued and shall not be subject to sale, assignment or other transfer, voluntary or involuntary."), .withheld, 41363⟩,
  -- (C) No license shall be valid for any building or premises other than those for which the license was originally issued.
  ⟨.inactive, "", .yes, .no, "(C) No license shall be valid for any building or premises other than those for which the license was originally issued.", [], (.fact "(C) No license shall be valid for any building or premises other than those for which the license was originally issued."), .withheld, 41364⟩
]
def art2830 : Article := ⟨2830,"105 CMR 153.021",art2830p0⟩

-- 105 CMR 153.022 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2831p0 : Array Rule := #[
  -- (A) At least 90 calendar days in advance of a proposed transfer of ownership, any applicant who intends to acquire a long-term care facility shall submit a Notice of Intent form to the Department.
  ⟨.duty, "any applicant", (.both (.fact "At least 90 calendar days in advance of a proposed transfer of ownership") (.fact "who intends to acquire a long-term care facility")), .no, "submit a Notice of Intent form to the Department", [], (.fact "submit a Notice of Intent form to the Department"), .review, 41365⟩,
  -- The Department shall notify each applicant in writing of the date on which the form is deemed complete.
  ⟨.duty, "The Department", .yes, .no, "notify each applicant in writing of the date on which the form is deemed complete", [], (.fact "notify each applicant in writing of the date on which the form is deemed complete"), .draft, 41366⟩,
  -- Within 90 days of such date, the Department shall complete its suitability review for licensure.
  ⟨.duty, "the Department", (.fact "Within 90 days of such date"), .no, "complete its suitability review for licensure", [⟨"Within 90 days",.le,90,1,"day"⟩], (.fact "complete its suitability review for licensure"), .review, 41367⟩,
  -- With the consent of the applicant, the Department may extend the 90-day suitability determination period for a maximum of 30 days.
  ⟨.permission, "With the consent of the applicant, the Department", .yes, .no, "extend the 90-day suitability determination period for a maximum of 30 days", [], (.fact "extend the 90-day suitability determination period for a maximum of 30 days"), .review, 41368⟩,
  -- In the event that the Department fails to notify the applicant in writing of its decision regarding suitability within the prescribed time period, the applicant shall be deemed responsible and suitable.
  ⟨.construction, "the applicant", (.fact "In the event that the Department fails to notify the applicant in writing of its decision regarding suitability within the prescribed time period"), .no, "shall be deemed responsible and suitable", [], (.fact "shall be deemed responsible and suitable"), .review, 41369⟩,
  -- (B) Opportunity for Public Input. All applicants must meet the following requirements:
  ⟨.duty, "Opportunity for Public Input. All applicants", .yes, .no, "meet the following requirements", [], (.fact "meet the following requirements"), .review, 41370⟩,
  -- (1) Public Notice. Within seven days of submitting the Notice of Intent form to the Department, the applicant shall also publish notice in the daily newspaper(s) within the city or town of, or nearest to, the location of the facility and prominently display this notice on the website for the long-term care facility being acquired, if available.
  ⟨.duty, "Public Notice. Within seven days of submitting the Notice of Intent form to the Department, the applicant", (.fact "if available"), .no, "also publish notice in the daily newspaper(s) within the city or town of, or nearest to, the location of the facility and prominently display this notice on the website for the long-term care facility being acquired", [⟨"Within seven days",.le,7,1,"day"⟩], (.fact "also publish notice in the daily newspaper(s) within the city or town of, or nearest to, the location of the facility and prominently display this notice on the website for the long-term care facility being acquired"), .review, 41371⟩,
  -- This public notice shall accurately describe the proposed acquisition and meet the following requirements:
  ⟨.duty, "This public notice", .yes, .no, "accurately describe the proposed acquisition and meet the following requirements", [], (.fact "accurately describe the proposed acquisition and meet the following requirements"), .review, 41372⟩,
  -- (a) The notice must contain the name and address of the health care facility being acquired;
  ⟨.duty, "The notice", .yes, .no, "contain the name and address of the health care facility being acquired", [], (.fact "contain the name and address of the health care facility being acquired"), .review, 41373⟩,
  -- name and address of the seller; name and address of the buyer;
  ⟨.statement, "", .yes, .no, "name and address of the seller; name and address of the buyer;", [], (.fact "name and address of the seller; name and address of the buyer;"), .nonoperative, 41374⟩,
  -- potential changes, if any, in the services of the health care facility;
  ⟨.statement, "", .yes, .no, "potential changes, if any, in the services of the health care facility;", [], (.fact "potential changes, if any, in the services of the health care facility;"), .nonoperative, 41375⟩,
  -- and the potential changes, if any, in the bed capacity of the facility.
  ⟨.statement, "", .yes, .no, "and the potential changes, if any, in the bed capacity of the facility.", [], (.fact "and the potential changes, if any, in the bed capacity of the facility."), .nonoperative, 41376⟩,
  -- In addition, the written notice must contain the following statements: “A public hearing may be requested upon petition by any group of ten adults.
  ⟨.duty, "In addition, the written notice", (.fact "upon petition by any group of ten adults"), .no, "contain the following statements: “A public hearing may be requested", [], (.fact "contain the following statements: “A public hearing may be requested"), .review, 41377⟩,
  -- Such petition shall include the name, address and signature of each adult and designate one member as the representative of the group.
  ⟨.inclusion, "Such petition", .yes, .no, "the name, address and signature of each adult and designate one member as the representative of the group", [], (.fact "the name, address and signature of each adult and designate one member as the representative of the group"), .review, 41378⟩,
  -- Written comments concerning the applicant’s abilityto provide qualitylong-term care services and petitions for a public hearing may be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification.” Such notice shall state that a request for hearing may be made for a period of 14 days following publication in the newspaper.
  ⟨.permission, "Written comments concerning the applicant’s abilityto provide qualitylong-term care services and petitions for a public hearing", .yes, .no, "be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification.” Such notice shall state that a request for hearing may be made for a period of 14 days following publication in the newspaper", [], (.fact "be addressed to the offices of the Department of Public Health, Division of Health Care Facility Licensure and Certification.” Such notice shall state that a request for hearing may be made for a period of 14 days following publication in the newspaper"), .review, 41379⟩,
  -- The notice shall include both physical and electronic mail addresses provided by the Department for the submission of comments.
  ⟨.inclusion, "The notice", .yes, .no, "both physical and electronic mail addresses provided by the Department for the submission of comments", [], (.fact "both physical and electronic mail addresses provided by the Department for the submission of comments"), .review, 41380⟩,
  -- (b) If the notice as published does not contain all of the information listed in 105 CMR 153.022(B)(1)(a), the Department may require republication of the notice within a reasonable period of time.
  ⟨.permission, "the Department", (.fact "If the notice as published does not contain all of the information listed in 105 CMR 153.022(B)(1)(a)"), .no, "require republication of the notice within a reasonable period of time", [], (.fact "require republication of the notice within a reasonable period of time"), .draft, 41381⟩,
  -- (c) The newspaper notice shall appear in the Legal Notice section;
  ⟨.duty, "The newspaper notice", .yes, .no, "appear in the Legal Notice section", [], (.fact "appear in the Legal Notice section"), .review, 41382⟩,
  -- and shall be captioned as appropriate, such as "Public Announcement Concerning (name of health care facility)." An identical notice shall also be published at least once in some other section of the same newspaper.
  ⟨.duty, "and", .yes, .no, "be captioned as appropriate, such as \"Public Announcement Concerning (name of health care facility).\" An identical notice shall also be published at least once in some other section of the same newspaper", [], (.fact "be captioned as appropriate, such as \"Public Announcement Concerning (name of health care facility).\" An identical notice shall also be published at least once in some other section of the same newspaper"), .review, 41383⟩,
  -- (d) No final determination of suitability shall be made unless the applicant has submitted a true copy of such notice.
  ⟨.ban, "final determination of suitability", .yes, (.fact "unless the applicant has submitted a true copy of such notice"), "be made", [], (.fact "be made"), .review, 41384⟩,
  -- (2) Within seven days of the Notice of Intent form being submitted to the Department, the current owner or current licensee of a facility that is the subject of a Notice of Intent shall provide a copy of the notice required by 105 CMR 153.022(B)(1) to the following:
  ⟨.duty, "the current owner or current licensee of a facility", (.both (.fact "Within seven days of the Notice of Intent form being submitted to the Department") (.fact "that is the subject of a Notice of Intent")), .no, "provide a copy of the notice required by 105 CMR 153.022(B)(1) to the following", [⟨"Within seven days",.le,7,1,"day"⟩], (.fact "provide a copy of the notice required by 105 CMR 153.022(B)(1) to the following"), .review, 41385⟩,
  -- (a) Each resident of the facility and, where applicable, the resident's legal representative;
  ⟨.statement, "", .yes, .no, "(a) Each resident of the facility and, where applicable, the resident's legal representative;", [], (.fact "(a) Each resident of the facility and, where applicable, the resident's legal representative;"), .nonoperative, 41386⟩,
  -- (b) The designated family member of each resident;
  ⟨.statement, "", .yes, .no, "(b) The designated family member of each resident;", [], (.fact "(b) The designated family member of each resident;"), .nonoperative, 41387⟩,
  -- (c) The facility's resident council;
  ⟨.statement, "", .yes, .no, "(c) The facility's resident council;", [], (.fact "(c) The facility's resident council;"), .nonoperative, 41388⟩
]
def art2831p1 : Array Rule := #[
  -- (d) The facility's family council;
  ⟨.statement, "", .yes, .no, "(d) The facility's family council;", [], (.fact "(d) The facility's family council;"), .nonoperative, 41389⟩,
  -- (e) Each staff member of the facility;
  ⟨.statement, "", .yes, .no, "(e) Each staff member of the facility;", [], (.fact "(e) Each staff member of the facility;"), .nonoperative, 41390⟩,
  -- (f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;
  ⟨.statement, "", .yes, .no, "(f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;", [], (.fact "(f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;"), .nonoperative, 41391⟩,
  -- (g) The Office of the State Long-term Care Ombudsman;
  ⟨.statement, "", .yes, .no, "(g) The Office of the State Long-term Care Ombudsman;", [], (.fact "(g) The Office of the State Long-term Care Ombudsman;"), .nonoperative, 41392⟩,
  -- (h) The Office of the Local Long-term Care Ombudsman;
  ⟨.statement, "", .yes, .no, "(h) The Office of the Local Long-term Care Ombudsman;", [], (.fact "(h) The Office of the Local Long-term Care Ombudsman;"), .nonoperative, 41393⟩,
  -- (i) The members of the General Court who represent the city or town where the facility is located;
  ⟨.statement, "", .yes, .no, "(i) The members of the General Court who represent the city or town where the facility is located;", [], (.fact "(i) The members of the General Court who represent the city or town where the facility is located;"), .nonoperative, 41394⟩,
  -- and (j) A representative of the local officials of the city or town where the facility is located.
  ⟨.statement, "", .yes, .no, "and (j) A representative of the local officials of the city or town where the facility is located.", [], (.fact "and (j) A representative of the local officials of the city or town where the facility is located."), .nonoperative, 41395⟩,
  -- The current owner or licensee shall submit a signed statement to the Department that such notice was provided in accordance with 105 CMR 153.022(B)(2) before a final determination of suitability is rendered for the prospective owner or licensee.
  ⟨.duty, "The current owner or licensee", .yes, .no, "submit a signed statement to the Department that such notice was provided in accordance with 105 CMR 153.022(B)(2) before a final determination of suitability is rendered for the prospective owner or licensee", [], (.fact "submit a signed statement to the Department that such notice was provided in accordance with 105 CMR 153.022(B)(2) before a final determination of suitability is rendered for the prospective owner or licensee"), .review, 41396⟩,
  -- Failure to comply with the requirements of 105 CMR 153.022(B) shall delay a finding of suitability.
  ⟨.duty, "Failure to comply with the requirements of 105 CMR 153.022(B)", .yes, .no, "delay a finding of suitability", [], (.fact "delay a finding of suitability"), .review, 41397⟩,
  -- The provision in 105 CMR 153.022(A) regarding the Department's failure to notify the applicant in writing of its suitability decision shall not apply if the owner or licensee has not submitted the above-mentioned signed statement.
  ⟨.exceptionRule, "The provision in 105 CMR 153.022(A) regarding the Department's failure to notify the applicant in writing of its suitability decision", .yes, .no, "if the owner or licensee has not submitted the above-mentioned signed statement", [], (.fact "if the owner or licensee has not submitted the above-mentioned signed statement"), .review, 41398⟩,
  -- (3) Hearings. (a) Upon receipt of a petition for a hearing, the Department will hold a hearing no later than 45 days before the proposed date for the transfer of ownership.
  ⟨.procedure, "Hearings. (a) the Department", (.fact "Upon receipt of a petition for a hearing"), .no, "hold a hearing no later than 45 days before the proposed date for the transfer of ownership", [⟨"no later than 45 days",.le,45,1,"day"⟩], (.fact "hold a hearing no later than 45 days before the proposed date for the transfer of ownership"), .review, 41399⟩,
  -- (b) The Department shall notify in writing the applicant, the current owner or current licensee, and the petitioner group's representative of any hearing that is scheduled under 104 CMR 153.022.
  ⟨.duty, "The Department", .yes, .no, "notify in writing the applicant, the current owner or current licensee, and the petitioner group's representative of any hearing that is scheduled under 104 CMR 153.022", [], (.fact "notify in writing the applicant, the current owner or current licensee, and the petitioner group's representative of any hearing that is scheduled under 104 CMR 153.022"), .review, 41400⟩,
  -- The current owner or licensee shall immediately post a notice of the hearing in the facility that is subject of the Notice of Intent.
  ⟨.duty, "The current owner or licensee", .yes, .no, "immediately post a notice of the hearing in the facility that is subject of the Notice of Intent", [], (.fact "immediately post a notice of the hearing in the facility that is subject of the Notice of Intent"), .draft, 41401⟩,
  -- The posted notice shall include the date, time, location and purpose of the hearing and shall be placed in locations that are easily visible to residents, employees, and visitors.
  ⟨.inclusion, "The posted notice", .yes, .no, "the date, time, location and purpose of the hearing and shall be placed in locations that are easily visible to residents, employees, and visitors", [], (.fact "the date, time, location and purpose of the hearing and shall be placed in locations that are easily visible to residents, employees, and visitors"), .review, 41402⟩,
  -- At minimum, the notice shall be placed in the dining room, in the activity room, and main entrance.
  ⟨.duty, "At minimum, the notice", .yes, .no, "be placed in the dining room, in the activity room, and main entrance", [], (.fact "be placed in the dining room, in the activity room, and main entrance"), .review, 41403⟩,
  -- A copy of the text of the notice shall be readily available upon request by any resident, a resident’s legal representative, employee or visitor.
  ⟨.duty, "A copy of the text of the notice", (.fact "upon request by any resident, a resident’s legal representative, employee or visitor"), .no, "be readily available", [], (.fact "be readily available"), .review, 41404⟩,
  -- The current owner or licensee shall immediately inform, in writing, the resident council and family council in the facility, if there is a resident council or family council, of the date, time, location, and purpose of any hearing regarding the transfer of ownership.
  ⟨.duty, "The current owner or licensee", (.fact "if there is a resident council or family council, of the date, time, location, and purpose of any hearing regarding the transfer of ownership"), .no, "immediately inform, in writing, the resident council and family council in the facility", [], (.fact "immediately inform, in writing, the resident council and family council in the facility"), .review, 41405⟩,
  -- (c) The Department shall take any written comments and comments presented at the hearing into consideration in its determination of the suitability and responsibility of the potential new owner.
  ⟨.duty, "The Department", .yes, .no, "take any written comments and comments presented at the hearing into consideration in its determination of the suitability and responsibility of the potential new owner", [], (.fact "take any written comments and comments presented at the hearing into consideration in its determination of the suitability and responsibility of the potential new owner"), .review, 41406⟩,
  -- (d) If a single transfer of ownership involves multiple facilities, the Commissioner may in his or her discretion schedule one or more consolidated hearings regarding the transfer of ownership.
  ⟨.permission, "the Commissioner", (.fact "If a single transfer of ownership involves multiple facilities"), .no, "in his or her discretion schedule one or more consolidated hearings regarding the transfer of ownership", [], (.fact "in his or her discretion schedule one or more consolidated hearings regarding the transfer of ownership"), .review, 41407⟩,
  -- (C) Any person applying for a license as a result of any transfer of ownership shall file proof that such transfer has occurred within two business days of the transfer unless an extension of the two business day period is granted by the Commissioner.
  ⟨.duty, "Any person applying for a license as a result of any transfer of ownership", .yes, (.fact "unless an extension of the two business day period is granted by the Commissioner"), "file proof that such transfer has occurred within two business days of the transfer", [⟨"within two business days",.le,2,1,"business day"⟩], (.both (.fact "file proof that such transfer has occurred") (.quantity "elapsed | within two business days of the transfer" ⟨"within two business days",.le,2,1,"business day"⟩)), .review, 41408⟩,
  -- (D) A license application filed as a result of a transfer of ownership, if timely filed, shall have the effect of a license from the date of transfer or until such time as the Department takes action on the application.
  ⟨.duty, "A license application filed as a result of a transfer of ownership", (.fact "if timely filed"), .no, "have the effect of a license from the date of transfer or until such time as the Department takes action on the application", [], (.fact "have the effect of a license from the date of transfer or until such time as the Department takes action on the application"), .review, 41409⟩,
  -- If not timely filed, such an application shall not have such effect.
  ⟨.ban, "such an application", (.fact "If not timely filed"), .no, "have such effect", [], (.fact "have such effect"), .draft, 41410⟩,
  -- (E) In the case of a transfer of ownership, the existing classification shall not be upgraded or downgraded without written approval by the Department.
  ⟨.ban, "the existing classification", (.fact "In the case of a transfer of ownership"), .no, "be upgraded or downgraded without written approval by the Department", [], (.fact "be upgraded or downgraded without written approval by the Department"), .review, 41411⟩,
  -- Except as provided in 105 CMR 153.028(B), the existing number of currently licensed beds shall not be exceeded without Determination of Need approval.
  ⟨.ban, "the existing number of currently licensed beds", .yes, (.fact "Except as provided in 105 CMR 153.028(B)"), "be exceeded without Determination of Need approval", [], (.fact "be exceeded without Determination of Need approval"), .review, 41412⟩
]
def art2831p2 : Array Rule := #[
  -- (F) Any notice of hearing, order or decision that the Department or the Commissioner issues for a facility prior to a transfer of ownership shall be effective against the former owner prior to such transfer and, where appropriate, the new owner, following such transfer unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner.
  ⟨.construction, "Any notice of hearing, order or decision", (.both (.fact "where appropriate, the new owner, following such transfer unless said notice, order or decision is modified or dismissed by the Department or by the Commissioner") (.fact "that the Department or the Commissioner issues for a facility prior to a transfer of ownership")), .no, "be effective against the former owner prior to such transfer and", [], (.fact "be effective against the former owner prior to such transfer and"), .review, 41413⟩,
  -- (G) A transfer of ownership shall not be recognized and the new owner shall not be considered suitable for licensure when the transfer is proposed or made to circumvent the effect and purpose of 105 CMR 153.000.
  ⟨.ban, "A transfer of ownership", (.fact "when the transfer is proposed or made to circumvent the effect and purpose of 105 CMR 153.000"), .no, "be recognized and the new owner shall not be considered suitable for licensure", [], (.fact "be recognized and the new owner shall not be considered suitable for licensure"), .review, 41414⟩,
  -- The Department shall consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 153.000:
  ⟨.duty, "The Department", .yes, .no, "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 153.000", [], (.fact "consider the following factors in determining whether a transfer has been proposed or made to circumvent 105 CMR 153.000"), .review, 41415⟩,
  -- (1) the transferor's record of compliance with Department licensure laws and regulations;
  ⟨.statement, "", .yes, .no, "(1) the transferor's record of compliance with Department licensure laws and regulations;", [], (.fact "(1) the transferor's record of compliance with Department licensure laws and regulations;"), .nonoperative, 41416⟩,
  -- (2) the transferor's current licensure status;
  ⟨.statement, "", .yes, .no, "(2) the transferor's current licensure status;", [], (.fact "(2) the transferor's current licensure status;"), .nonoperative, 41417⟩,
  -- (3) the transferor's familial, business and/or financial relation to the transferee;
  ⟨.statement, "", .yes, .no, "(3) the transferor's familial, business and/or financial relation to the transferee;", [], (.fact "(3) the transferor's familial, business and/or financial relation to the transferee;"), .nonoperative, 41418⟩,
  -- (4) the terms of the transfer; and
  ⟨.statement, "", .yes, .no, "(4) the terms of the transfer; and", [], (.fact "(4) the terms of the transfer; and"), .nonoperative, 41419⟩,
  -- (5) the consequences of the transfer.
  ⟨.statement, "", .yes, .no, "(5) the consequences of the transfer.", [], (.fact "(5) the consequences of the transfer."), .nonoperative, 41420⟩,
  -- (H) The Department shall be notified immediately in writing of any proposed change in name or location of a facility.
  ⟨.duty, "The Department", .yes, .no, "be notified immediately in writing of any proposed change in name or location of a facility", [], (.fact "be notified immediately in writing of any proposed change in name or location of a facility"), .review, 41421⟩,
  -- A license shall not be transferred from one person or entity to another or from one location to another.
  ⟨.ban, "A license", .yes, .no, "be transferred from one person or entity to another or from one location to another", [], (.fact "be transferred from one person or entity to another or from one location to another"), .review, 41422⟩,
  -- (I) The Commissioner may waive the time frame for notification or a hearing where the Commissioner has determined that such a waiver is necessary to protect the health and safety of the facility's residents.
  ⟨.permission, "The Commissioner", (.fact "where the Commissioner has determined that such a waiver is necessary to protect the health and safety of the facility's residents"), .no, "waive the time frame for notification or a hearing", [], (.fact "waive the time frame for notification or a hearing"), .review, 41423⟩,
  -- (J) The Commissioner may, in his or her discretion, determine that a proposed transaction does not rise to the level of a transfer of ownership.
  ⟨.permission, "The Commissioner", .yes, .no, "in his or her discretion, determine that a proposed transaction does not rise to the level of a transfer of ownership", [], (.fact "in his or her discretion, determine that a proposed transaction does not rise to the level of a transfer of ownership"), .review, 41424⟩
]
def art2831 : Article := ⟨2831,"105 CMR 153.022",(art2831p0 ++ (art2831p1 ++ art2831p2))⟩

-- 105 CMR 153.023 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2832p0 : Array Rule := #[
  -- (A) At least 120 days in advance of a proposed closure of a long-term care facility, the holder of a license shall notify the Department of its intent to close and, at the same time, submit a draft closure plan.
  ⟨.inactive, "", .yes, .no, "(A) At least 120 days in advance of a proposed closure of a long-term care facility, the holder of a license shall notify the Department of its intent to close and, at the same time, submit a draft closure plan.", [], (.fact "(A) At least 120 days in advance of a proposed closure of a long-term care facility, the holder of a license shall notify the Department of its intent to close and, at the same time, submit a draft closure plan."), .withheld, 41425⟩,
  -- (1) The notice must include the following information:
  ⟨.inactive, "", .yes, .no, "(1) The notice must include the following information:", [], (.fact "(1) The notice must include the following information:"), .withheld, 41426⟩,
  -- (a) The proposed date of closure; (b) Reasons leading to closure;
  ⟨.inactive, "", .yes, .no, "(a) The proposed date of closure; (b) Reasons leading to closure;", [], (.fact "(a) The proposed date of closure; (b) Reasons leading to closure;"), .withheld, 41427⟩,
  -- (c) The facility representative whom residents or their legal representatives, family members, staff or other interested parties may contact with questions they may have regarding the proposed closure;
  ⟨.inactive, "", .yes, .no, "(c) The facility representative whom residents or their legal representatives, family members, staff or other interested parties may contact with questions they may have regarding the proposed closure;", [], (.fact "(c) The facility representative whom residents or their legal representatives, family members, staff or other interested parties may contact with questions they may have regarding the proposed closure;"), .withheld, 41428⟩,
  -- (d) Notice that a public hearing will be held on the proposed closure at least 90 days prior to the proposed closure date;
  ⟨.inactive, "", .yes, .no, "(d) Notice that a public hearing will be held on the proposed closure at least 90 days prior to the proposed closure date;", [], (.fact "(d) Notice that a public hearing will be held on the proposed closure at least 90 days prior to the proposed closure date;"), .withheld, 41429⟩,
  -- and how information regarding the date, time and place of the hearing will be made available;
  ⟨.inactive, "", .yes, .no, "and how information regarding the date, time and place of the hearing will be made available;", [], (.fact "and how information regarding the date, time and place of the hearing will be made available;"), .withheld, 41430⟩,
  -- (e) Notice that interested parties may file comments on the proposed closure and the draft closure plan with the Department up until the date of the public hearing;
  ⟨.inactive, "", .yes, .no, "(e) Notice that interested parties may file comments on the proposed closure and the draft closure plan with the Department up until the date of the public hearing;", [], (.fact "(e) Notice that interested parties may file comments on the proposed closure and the draft closure plan with the Department up until the date of the public hearing;"), .withheld, 41431⟩,
  -- and (f) Other information as may be specified by the Department.
  ⟨.inactive, "", .yes, .no, "and (f) Other information as may be specified by the Department.", [], (.fact "and (f) Other information as may be specified by the Department."), .withheld, 41432⟩,
  -- (2) The draft closure plan must include the following information:
  ⟨.inactive, "", .yes, .no, "(2) The draft closure plan must include the following information:", [], (.fact "(2) The draft closure plan must include the following information:"), .withheld, 41433⟩,
  -- (a) The steps that will be taken to assist residents or their legal representatives in preparing for closure of the facility, to include: 1.
  ⟨.inactive, "", .yes, .no, "(a) The steps that will be taken to assist residents or their legal representatives in preparing for closure of the facility, to include: 1.", [], (.fact "(a) The steps that will be taken to assist residents or their legal representatives in preparing for closure of the facility, to include: 1."), .withheld, 41434⟩,
  -- Psychological preparation or counseling of each resident as necessary;
  ⟨.inactive, "", .yes, .no, "Psychological preparation or counseling of each resident as necessary;", [], (.fact "Psychological preparation or counseling of each resident as necessary;"), .withheld, 41435⟩,
  -- 2. Efforts to find appropriate alternate placements for all residents in a facility that are capable of meeting all of their needs and including the consideration of the resident's and family's choice of facility;
  ⟨.inactive, "", .yes, .no, "2. Efforts to find appropriate alternate placements for all residents in a facility that are capable of meeting all of their needs and including the consideration of the resident's and family's choice of facility;", [], (.fact "2. Efforts to find appropriate alternate placements for all residents in a facility that are capable of meeting all of their needs and including the consideration of the resident's and family's choice of facility;"), .withheld, 41436⟩,
  -- 3. Consultation with each resident or the resident’s legal representative and, with the resident's or the legal representative’s consent, interested family members regarding placement options and the placement process being considered;
  ⟨.inactive, "", .yes, .no, "3. Consultation with each resident or the resident’s legal representative and, with the resident's or the legal representative’s consent, interested family members regarding placement options and the placement process being considered;", [], (.fact "3. Consultation with each resident or the resident’s legal representative and, with the resident's or the legal representative’s consent, interested family members regarding placement options and the placement process being considered;"), .withheld, 41437⟩,
  -- and 4. Notification of the times during which family meetings will be held to provide information on the closure process and steps the facility will undertake to ensure the appropriate transfer or discharge of each resident.
  ⟨.inactive, "", .yes, .no, "and 4. Notification of the times during which family meetings will be held to provide information on the closure process and steps the facility will undertake to ensure the appropriate transfer or discharge of each resident.", [], (.fact "and 4. Notification of the times during which family meetings will be held to provide information on the closure process and steps the facility will undertake to ensure the appropriate transfer or discharge of each resident."), .withheld, 41438⟩,
  -- (b) The steps that will be taken to assist facility staff in preparing for closure.
  ⟨.inactive, "", .yes, .no, "(b) The steps that will be taken to assist facility staff in preparing for closure.", [], (.fact "(b) The steps that will be taken to assist facility staff in preparing for closure."), .withheld, 41439⟩,
  -- (c) The storage of medical records after closure of the facility.
  ⟨.inactive, "", .yes, .no, "(c) The storage of medical records after closure of the facility.", [], (.fact "(c) The storage of medical records after closure of the facility."), .withheld, 41440⟩,
  -- (d) When the facility will stop admitting new residents, and the process for readmitting residents who are transferred to the hospital during the closure process.
  ⟨.inactive, "", .yes, .no, "(d) When the facility will stop admitting new residents, and the process for readmitting residents who are transferred to the hospital during the closure process.", [], (.fact "(d) When the facility will stop admitting new residents, and the process for readmitting residents who are transferred to the hospital during the closure process."), .withheld, 41441⟩,
  -- (3) A copy of the notice of intent to close and draft closure plan shall also be provided to the following:
  ⟨.inactive, "", .yes, .no, "(3) A copy of the notice of intent to close and draft closure plan shall also be provided to the following:", [], (.fact "(3) A copy of the notice of intent to close and draft closure plan shall also be provided to the following:"), .withheld, 41442⟩,
  -- (a) Each resident of the facility and where applicable the resident's legal representative;
  ⟨.inactive, "", .yes, .no, "(a) Each resident of the facility and where applicable the resident's legal representative;", [], (.fact "(a) Each resident of the facility and where applicable the resident's legal representative;"), .withheld, 41443⟩,
  -- (b) The designated family member of each resident;
  ⟨.inactive, "", .yes, .no, "(b) The designated family member of each resident;", [], (.fact "(b) The designated family member of each resident;"), .withheld, 41444⟩,
  -- (c) The facility's resident council;
  ⟨.inactive, "", .yes, .no, "(c) The facility's resident council;", [], (.fact "(c) The facility's resident council;"), .withheld, 41445⟩,
  -- (d) The facility's family council;
  ⟨.inactive, "", .yes, .no, "(d) The facility's family council;", [], (.fact "(d) The facility's family council;"), .withheld, 41446⟩,
  -- (e) Each staff member of the facility;
  ⟨.inactive, "", .yes, .no, "(e) Each staff member of the facility;", [], (.fact "(e) Each staff member of the facility;"), .withheld, 41447⟩,
  -- (f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;
  ⟨.inactive, "", .yes, .no, "(f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;", [], (.fact "(f) Every labor organization that represents the facility's workforce during the period of the transfer of ownership;"), .withheld, 41448⟩
]
def art2832p1 : Array Rule := #[
  -- (g) The Office of the State Long-term Care Ombudsman;
  ⟨.inactive, "", .yes, .no, "(g) The Office of the State Long-term Care Ombudsman;", [], (.fact "(g) The Office of the State Long-term Care Ombudsman;"), .withheld, 41449⟩,
  -- (h) The Office of the Local Long-term Care Ombudsman;
  ⟨.inactive, "", .yes, .no, "(h) The Office of the Local Long-term Care Ombudsman;", [], (.fact "(h) The Office of the Local Long-term Care Ombudsman;"), .withheld, 41450⟩,
  -- (i) The members of the General Court who represent the city or town where the facility is located;
  ⟨.inactive, "", .yes, .no, "(i) The members of the General Court who represent the city or town where the facility is located;", [], (.fact "(i) The members of the General Court who represent the city or town where the facility is located;"), .withheld, 41451⟩,
  -- and (j) A representative of the local officials of the city or town where the facility is located.
  ⟨.inactive, "", .yes, .no, "and (j) A representative of the local officials of the city or town where the facility is located.", [], (.fact "and (j) A representative of the local officials of the city or town where the facility is located."), .withheld, 41452⟩,
  -- (B) Upon receipt of the notice of intent to close a long-term care facility, the Department shall coordinate with the licensee for the scheduling of a public hearing on the proposed closure.
  ⟨.inactive, "", .yes, .no, "(B) Upon receipt of the notice of intent to close a long-term care facility, the Department shall coordinate with the licensee for the scheduling of a public hearing on the proposed closure.", [], (.fact "(B) Upon receipt of the notice of intent to close a long-term care facility, the Department shall coordinate with the licensee for the scheduling of a public hearing on the proposed closure."), .withheld, 41453⟩,
  -- The hearing shall be held at least 90 days prior to the proposed closure date at a location accessible to residents, family members and facility staff.
  ⟨.inactive, "", .yes, .no, "The hearing shall be held at least 90 days prior to the proposed closure date at a location accessible to residents, family members and facility staff.", [], (.fact "The hearing shall be held at least 90 days prior to the proposed closure date at a location accessible to residents, family members and facility staff."), .withheld, 41454⟩,
  -- (C) A licensee intending to close a long-term care facility shall provide notice of the date, time and location of the public hearing to be held on the proposed closure at least 14 days prior to the public hearing.
  ⟨.inactive, "", .yes, .no, "(C) A licensee intending to close a long-term care facility shall provide notice of the date, time and location of the public hearing to be held on the proposed closure at least 14 days prior to the public hearing.", [], (.fact "(C) A licensee intending to close a long-term care facility shall provide notice of the date, time and location of the public hearing to be held on the proposed closure at least 14 days prior to the public hearing."), .withheld, 41455⟩,
  -- The notice of public hearing must be prepared in a format acceptable to the Department.
  ⟨.inactive, "", .yes, .no, "The notice of public hearing must be prepared in a format acceptable to the Department.", [], (.fact "The notice of public hearing must be prepared in a format acceptable to the Department."), .withheld, 41456⟩,
  -- (1) A copy of the draft closure plan and notice of public hearing shall be posted in the facility and notice of the date, time, and location of the public hearing shall be provided to each person or entity who received the initial notification of intent to close at least 14 days prior to the public hearing.
  ⟨.inactive, "", .yes, .no, "(1) A copy of the draft closure plan and notice of public hearing shall be posted in the facility and notice of the date, time, and location of the public hearing shall be provided to each person or entity who received the initial notification of intent to close at least 14 days prior to the public hearing.", [], (.fact "(1) A copy of the draft closure plan and notice of public hearing shall be posted in the facility and notice of the date, time, and location of the public hearing shall be provided to each person or entity who received the initial notification of intent to close at least 14 days prior to the public hearing."), .withheld, 41457⟩,
  -- (2) Should a licensee fail to distribute either the draft closure plan or notice of hearing in a timely manner, or in a format acceptable to the Department, the public hearing on the proposed closure plan will be rescheduled and the proposed closure date will be extended to allow for a public hearing at least 90 days prior to the proposed closure date.
  ⟨.inactive, "", .yes, .no, "(2) Should a licensee fail to distribute either the draft closure plan or notice of hearing in a timely manner, or in a format acceptable to the Department, the public hearing on the proposed closure plan will be rescheduled and the proposed closure date will be extended to allow for a public hearing at least 90 days prior to the proposed closure date.", [], (.fact "(2) Should a licensee fail to distribute either the draft closure plan or notice of hearing in a timely manner, or in a format acceptable to the Department, the public hearing on the proposed closure plan will be rescheduled and the proposed closure date will be extended to allow for a public hearing at least 90 days prior to the proposed closure date."), .withheld, 41458⟩,
  -- (D) The Department shall complete a review of the draft closure plan and all comments on the proposed closure that have been submitted to the Department by the date of the public hearing, and notify the licensee in writing within 14 days of the public hearing either its approval of the closure plan and an approved closure date, or comments on the closure plan.
  ⟨.inactive, "", .yes, .no, "(D) The Department shall complete a review of the draft closure plan and all comments on the proposed closure that have been submitted to the Department by the date of the public hearing, and notify the licensee in writing within 14 days of the public hearing either its approval of the closure plan and an approved closure date, or comments on the closure plan.", [], (.fact "(D) The Department shall complete a review of the draft closure plan and all comments on the proposed closure that have been submitted to the Department by the date of the public hearing, and notify the licensee in writing within 14 days of the public hearing either its approval of the closure plan and an approved closure date, or comments on the closure plan."), .withheld, 41459⟩,
  -- If the Department comments on the proposed closure plan, the licensee shall respond in writing to the Department comments within 14 days.
  ⟨.inactive, "", .yes, .no, "If the Department comments on the proposed closure plan, the licensee shall respond in writing to the Department comments within 14 days.", [], (.fact "If the Department comments on the proposed closure plan, the licensee shall respond in writing to the Department comments within 14 days."), .withheld, 41460⟩,
  -- (E) Upon receipt of the Department's approval of the closure plan and closure date, the licensee shall post in the facility, and provide to each person or entity who received the initial notification of intent to close, notification of the Department's approval of its closure plan and the approved closure date, and notice that the facility will close.
  ⟨.inactive, "", .yes, .no, "(E) Upon receipt of the Department's approval of the closure plan and closure date, the licensee shall post in the facility, and provide to each person or entity who received the initial notification of intent to close, notification of the Department's approval of its closure plan and the approved closure date, and notice that the facility will close.", [], (.fact "(E) Upon receipt of the Department's approval of the closure plan and closure date, the licensee shall post in the facility, and provide to each person or entity who received the initial notification of intent to close, notification of the Department's approval of its closure plan and the approved closure date, and notice that the facility will close."), .withheld, 41461⟩,
  -- (F) All closures shall be completed in an orderly manner in accordance with the closure plan approved by the Department.
  ⟨.inactive, "", .yes, .no, "(F) All closures shall be completed in an orderly manner in accordance with the closure plan approved by the Department.", [], (.fact "(F) All closures shall be completed in an orderly manner in accordance with the closure plan approved by the Department."), .withheld, 41462⟩,
  -- (1) Upon notification of the Department's approval of its closure plan, the licensee shall provide updates to the Department on its closure activity on a weekly basis, or more frequently upon request.
  ⟨.inactive, "", .yes, .no, "(1) Upon notification of the Department's approval of its closure plan, the licensee shall provide updates to the Department on its closure activity on a weekly basis, or more frequently upon request.", [], (.fact "(1) Upon notification of the Department's approval of its closure plan, the licensee shall provide updates to the Department on its closure activity on a weekly basis, or more frequently upon request."), .withheld, 41463⟩,
  -- (2) Transfers shall take place in an orderly fashion.
  ⟨.inactive, "", .yes, .no, "(2) Transfers shall take place in an orderly fashion.", [], (.fact "(2) Transfers shall take place in an orderly fashion."), .withheld, 41464⟩,
  -- No more than five residents per day may be transferred unless the facility has demonstrated to the Department that it has sufficient staff and resources for transferring a larger number of residents per day in an orderly fashion and has received approval from the Department.
  ⟨.inactive, "", .yes, .no, "No more than five residents per day may be transferred unless the facility has demonstrated to the Department that it has sufficient staff and resources for transferring a larger number of residents per day in an orderly fashion and has received approval from the Department.", [], (.fact "No more than five residents per day may be transferred unless the facility has demonstrated to the Department that it has sufficient staff and resources for transferring a larger number of residents per day in an orderly fashion and has received approval from the Department."), .withheld, 41465⟩,
  -- (3) Copies of all appropriate medical records shall accompany each resident upon transfer or discharge.
  ⟨.inactive, "", .yes, .no, "(3) Copies of all appropriate medical records shall accompany each resident upon transfer or discharge.", [], (.fact "(3) Copies of all appropriate medical records shall accompany each resident upon transfer or discharge."), .withheld, 41466⟩,
  -- (G) Failure to comply with the notice provisions, failure to implement an appropriate relocation plan, or transfer of residents prior to the 60-day notice period as specified in 105 CMR 153.023, may result in a finding that an emergency as defined in M.G.L. c. 111, § 72M exists and the Department may seek the appointment of a receiver.
  ⟨.inactive, "", .yes, .no, "(G) Failure to comply with the notice provisions, failure to implement an appropriate relocation plan, or transfer of residents prior to the 60-day notice period as specified in 105 CMR 153.023, may result in a finding that an emergency as defined in M.G.L. c. 111, § 72M exists and the Department may seek the appointment of a receiver.", [], (.fact "(G) Failure to comply with the notice provisions, failure to implement an appropriate relocation plan, or transfer of residents prior to the 60-day notice period as specified in 105 CMR 153.023, may result in a finding that an emergency as defined in M.G.L. c. 111, § 72M exists and the Department may seek the appointment of a receiver."), .withheld, 41467⟩,
  -- Failure to ensure appropriate notice to and relocation of all residents may result in a finding of abuse, mistreatment or neglect as defined in M.G.L. c. 111, § 72F and 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry.
  ⟨.inactive, "", .yes, .no, "Failure to ensure appropriate notice to and relocation of all residents may result in a finding of abuse, mistreatment or neglect as defined in M.G.L. c. 111, § 72F and 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry.", [], (.fact "Failure to ensure appropriate notice to and relocation of all residents may result in a finding of abuse, mistreatment or neglect as defined in M.G.L. c. 111, § 72F and 105 CMR 155.000: Patient and Resident Abuse Prevention, Reporting, Investigation, Penalties and Registry."), .withheld, 41468⟩,
  -- (H) The Commissioner may waive the 120-day time frame for initial notification of closure or the 90-day time frame for a hearing only in extraordinary circumstances where the Commissioner has determined that such a waiver is necessary to protect the health and safety of the residents served by the facility.
  ⟨.inactive, "", .yes, .no, "(H) The Commissioner may waive the 120-day time frame for initial notification of closure or the 90-day time frame for a hearing only in extraordinary circumstances where the Commissioner has determined that such a waiver is necessary to protect the health and safety of the residents served by the facility.", [], (.fact "(H) The Commissioner may waive the 120-day time frame for initial notification of closure or the 90-day time frame for a hearing only in extraordinary circumstances where the Commissioner has determined that such a waiver is necessary to protect the health and safety of the residents served by the facility."), .withheld, 41469⟩
]
def art2832 : Article := ⟨2832,"105 CMR 153.023",(art2832p0 ++ art2832p1)⟩

-- 105 CMR 153.024 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2833p0 : Array Rule := #[
  -- (A) Pursuant to M.G.L. c. 111, §73, operation of a long-term care facility without a license constitutes a violation of law punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or imprisonment for not more than two years.
  ⟨.statement, "", .yes, .no, "(A) Pursuant to M.G.L. c. 111, §73, operation of a long-term care facility without a license constitutes a violation of law punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or imprisonment for not more than two years.", [⟨"not more than $500",.le,500,1,"dollar"⟩, ⟨"not more than $1,000",.le,1000,1,"dollar"⟩, ⟨"not more than two years",.le,2,1,"year"⟩], (.fact "(A) Pursuant to M.G.L. c. 111, §73, operation of a long-term care facility without a license constitutes a violation of law punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or imprisonment for not more than two years."), .nonoperative, 41470⟩,
  -- (B) Violation of any provision of M.G.L. c. 111, §§ 71 through 73, by a person licensed thereunder, is punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or by imprisonment for not more than two years.
  ⟨.statement, "", .yes, .no, "(B) Violation of any provision of M.G.L. c. 111, §§ 71 through 73, by a person licensed thereunder, is punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or by imprisonment for not more than two years.", [⟨"not more than $500",.le,500,1,"dollar"⟩, ⟨"not more than $1,000",.le,1000,1,"dollar"⟩, ⟨"not more than two years",.le,2,1,"year"⟩], (.fact "(B) Violation of any provision of M.G.L. c. 111, §§ 71 through 73, by a person licensed thereunder, is punishable for a first offense by a fine of not more than $500 and for a subsequent offense by a fine of not more than $1,000 or by imprisonment for not more than two years."), .nonoperative, 41471⟩,
  -- (C) Whoever violates any rule or regulation of the Department, promulgated pursuant to M.G.L. c. 111, §§ 71, 72 or 72C, shall be punished by such fine, not to exceed $50.00, as the Department may establish.
  ⟨.sanction, "Whoever violates any rule or regulation of the Department, promulgated pursuant to M.G.L. c. 111, §§ 71, 72 or 72C", .yes, .no, "shall be punished by such fine, not to exceed $50.00, as the Department may establish", [], (.fact "shall be punished by such fine, not to exceed $50.00, as the Department may establish"), .review, 41472⟩,
  -- If any person violates any such rule or regulation by allowing a condition to exist that may be corrected or remedied, the Department shall order him or her in writing, to correct or remedy such conditions;
  ⟨.permission, "", (.fact "If any person violates any such rule or regulation by allowing a condition to exist that"), .no, "be corrected or remedied, the Department shall order him or her in writing, to correct or remedy such conditions", [], (.fact "be corrected or remedied, the Department shall order him or her in writing, to correct or remedy such conditions"), .review, 41473⟩,
  -- and if such person fails or refuses to comply with such order, each day during which such failure or refusal to comply continues shall constitute a separate offense.
  ⟨.construction, "and each day during", (.both (.fact "if such person fails or refuses to comply with such order") (.fact "which such failure or refusal to comply continues")), .no, "constitute a separate offense", [], (.fact "constitute a separate offense"), .review, 41474⟩,
  -- (D) A licensee is prohibited from acquiring any additional facilities or increasing the bed quota of any existing facilities for five years from the date of the conviction, guilty plea or admission, except with the explicit permission of the Public Health Council, if the licensee has been convicted of, pleaded guilty or nolo contendere to, or have, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of:
  ⟨.ban, "A licensee", .yes, (.fact "except with the explicit permission of the Public Health Council, if the licensee has been convicted of, pleaded guilty or nolo contendere to, or have, in a judicial proceeding, admitted facts sufficient to find that he or she is guilty of"), "acquiring any additional facilities or increasing the bed quota of any existing facilities for five years from the date of the conviction, guilty plea or admission", [], (.fact "acquiring any additional facilities or increasing the bed quota of any existing facilities for five years from the date of the conviction, guilty plea or admission"), .review, 41475⟩,
  -- (1) abuse, mistreatment or neglect of any resident of a long-term care facility;
  ⟨.statement, "", .yes, .no, "(1) abuse, mistreatment or neglect of any resident of a long-term care facility;", [], (.fact "(1) abuse, mistreatment or neglect of any resident of a long-term care facility;"), .nonoperative, 41476⟩,
  -- (2) rape, felonious assault or any other felony against a person;
  ⟨.statement, "", .yes, .no, "(2) rape, felonious assault or any other felony against a person;", [], (.fact "(2) rape, felonious assault or any other felony against a person;"), .nonoperative, 41477⟩,
  -- or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program, or the misuse of resident funds, even if the licensee has been determined suitable for continued licensure pursuant to formal settlement agreements or previous regulations.
  ⟨.statement, "", .yes, .no, "or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program, or the misuse of resident funds, even if the licensee has been determined suitable for continued licensure pursuant to formal settlement agreements or previous regulations.", [], (.fact "or (3) a felony involving the misuse of funds in connection with the Medicaid or Medicare program, or the misuse of resident funds, even if the licensee has been determined suitable for continued licensure pursuant to formal settlement agreements or previous regulations."), .nonoperative, 41478⟩
]
def art2833 : Article := ⟨2833,"105 CMR 153.024",art2833p0⟩

-- 105 CMR 153.026 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2834p0 : Array Rule := #[
  -- (A) Every facility shall be designated by a distinctive name which shall appear on the facility's application and license.
  ⟨.inactive, "", .yes, .no, "(A) Every facility shall be designated by a distinctive name which shall appear on the facility's application and license.", [], (.fact "(A) Every facility shall be designated by a distinctive name which shall appear on the facility's application and license."), .withheld, 41479⟩,
  -- To avoid public confusion or misrepresentation, this name shall not be changed without the prior approval of the Commissioner.
  ⟨.inactive, "", .yes, .no, "To avoid public confusion or misrepresentation, this name shall not be changed without the prior approval of the Commissioner.", [], (.fact "To avoid public confusion or misrepresentation, this name shall not be changed without the prior approval of the Commissioner."), .withheld, 41480⟩,
  -- Such name shall appear on all listings, advertisements and stationery.
  ⟨.inactive, "", .yes, .no, "Such name shall appear on all listings, advertisements and stationery.", [], (.fact "Such name shall appear on all listings, advertisements and stationery."), .withheld, 41481⟩,
  -- (B) The name of a facility shall not contain the words:
  ⟨.inactive, "", .yes, .no, "(B) The name of a facility shall not contain the words:", [], (.fact "(B) The name of a facility shall not contain the words:"), .withheld, 41482⟩,
  -- (1) “Rehabilitation” or “rehabilitative” unless the facility provides skilled nursing and rehabilitative care, and the Commissioner has authorized in writing the use of such words in its name.
  ⟨.inactive, "", .yes, .no, "(1) “Rehabilitation” or “rehabilitative” unless the facility provides skilled nursing and rehabilitative care, and the Commissioner has authorized in writing the use of such words in its name.", [], (.fact "(1) “Rehabilitation” or “rehabilitative” unless the facility provides skilled nursing and rehabilitative care, and the Commissioner has authorized in writing the use of such words in its name."), .withheld, 41483⟩,
  -- (2) “Nursing” or “convalescent” unless the facility is licensed as a Level I, II or III facility.
  ⟨.inactive, "", .yes, .no, "(2) “Nursing” or “convalescent” unless the facility is licensed as a Level I, II or III facility.", [], (.fact "(2) “Nursing” or “convalescent” unless the facility is licensed as a Level I, II or III facility."), .withheld, 41484⟩,
  -- (C) The name of a facility shall not tend in any way to mislead the public as to the type or extent of care provided by the facility.
  ⟨.inactive, "", .yes, .no, "(C) The name of a facility shall not tend in any way to mislead the public as to the type or extent of care provided by the facility.", [], (.fact "(C) The name of a facility shall not tend in any way to mislead the public as to the type or extent of care provided by the facility."), .withheld, 41485⟩
]
def art2834 : Article := ⟨2834,"105 CMR 153.026",art2834p0⟩

-- 105 CMR 153.027 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2835p0 : Array Rule := #[
  -- (A) The Department will license long-term care facilities according to the level of care provided: Level I, II, III and IV.
  ⟨.inactive, "", .yes, .no, "(A) The Department will license long-term care facilities according to the level of care provided: Level I, II, III and IV.", [], (.fact "(A) The Department will license long-term care facilities according to the level of care provided: Level I, II, III and IV."), .withheld, 41486⟩,
  -- (B) A facility shall not be classified to provide more than one level of care unless such facility provides one or more identifiable units for each level of care.
  ⟨.inactive, "", .yes, .no, "(B) A facility shall not be classified to provide more than one level of care unless such facility provides one or more identifiable units for each level of care.", [], (.fact "(B) A facility shall not be classified to provide more than one level of care unless such facility provides one or more identifiable units for each level of care."), .withheld, 41487⟩,
  -- As used in 105 CMR 153.027, classification is not a form of a license within the meaning of M.G.L. c. 30A, § 13.
  ⟨.inactive, "", .yes, .no, "As used in 105 CMR 153.027, classification is not a form of a license within the meaning of M.G.L. c. 30A, § 13.", [], (.fact "As used in 105 CMR 153.027, classification is not a form of a license within the meaning of M.G.L. c. 30A, § 13."), .withheld, 41488⟩,
  -- (C) Written approval for change in classification must be obtained from the Commissioner.
  ⟨.inactive, "", .yes, .no, "(C) Written approval for change in classification must be obtained from the Commissioner.", [], (.fact "(C) Written approval for change in classification must be obtained from the Commissioner."), .withheld, 41489⟩,
  -- (1) In the case of a downgrading, the facility must file a notice of intent and submit architectural plans if construction and renovation is associated with the reclassification.
  ⟨.inactive, "", .yes, .no, "(1) In the case of a downgrading, the facility must file a notice of intent and submit architectural plans if construction and renovation is associated with the reclassification.", [], (.fact "(1) In the case of a downgrading, the facility must file a notice of intent and submit architectural plans if construction and renovation is associated with the reclassification."), .withheld, 41490⟩,
  -- (2) In case of an upgrading, the facility must secure a determination of need when required by 105 CMR 100.000: Determination of Need.
  ⟨.inactive, "", .yes, .no, "(2) In case of an upgrading, the facility must secure a determination of need when required by 105 CMR 100.000: Determination of Need.", [], (.fact "(2) In case of an upgrading, the facility must secure a determination of need when required by 105 CMR 100.000: Determination of Need."), .withheld, 41491⟩,
  -- If no determination of need is required, the facility must submit a notice of intent and architectural plans if construction and renovation is associated with the reclassification.
  ⟨.inactive, "", .yes, .no, "If no determination of need is required, the facility must submit a notice of intent and architectural plans if construction and renovation is associated with the reclassification.", [], (.fact "If no determination of need is required, the facility must submit a notice of intent and architectural plans if construction and renovation is associated with the reclassification."), .withheld, 41492⟩
]
def art2835 : Article := ⟨2835,"105 CMR 153.027",art2835p0⟩

-- 105 CMR 153.028 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2836p0 : Array Rule := #[
  -- (A) Licensed bed capacity shall be the number of beds that the licensee is authorized to operate.
  ⟨.inactive, "", .yes, .no, "(A) Licensed bed capacity shall be the number of beds that the licensee is authorized to operate.", [], (.fact "(A) Licensed bed capacity shall be the number of beds that the licensee is authorized to operate."), .withheld, 41493⟩,
  -- As used 105 CMR 153.028, licensed bed capacity is not a form of a license within the meaning of M.G.L. c. 30, § 13.
  ⟨.inactive, "", .yes, .no, "As used 105 CMR 153.028, licensed bed capacity is not a form of a license within the meaning of M.G.L. c. 30, § 13.", [], (.fact "As used 105 CMR 153.028, licensed bed capacity is not a form of a license within the meaning of M.G.L. c. 30, § 13."), .withheld, 41494⟩,
  -- (B) The licensee must comply with any relevant provisions of 105 CMR 100.000: Determination of Need prior to seeking any increase in licensed bed capacity.
  ⟨.inactive, "", .yes, .no, "(B) The licensee must comply with any relevant provisions of 105 CMR 100.000: Determination of Need prior to seeking any increase in licensed bed capacity.", [], (.fact "(B) The licensee must comply with any relevant provisions of 105 CMR 100.000: Determination of Need prior to seeking any increase in licensed bed capacity."), .withheld, 41495⟩,
  -- The Commissioner may, upon review and approval of notice of intent and architectural plans, grant a one time increase in quota of up to 12 beds.
  ⟨.inactive, "", .yes, .no, "The Commissioner may, upon review and approval of notice of intent and architectural plans, grant a one time increase in quota of up to 12 beds.", [], (.fact "The Commissioner may, upon review and approval of notice of intent and architectural plans, grant a one time increase in quota of up to 12 beds."), .withheld, 41496⟩,
  -- (C) The licensees shall submit written notification of any permanent reduction in the number of licensed beds to the Commissioner.
  ⟨.inactive, "", .yes, .no, "(C) The licensees shall submit written notification of any permanent reduction in the number of licensed beds to the Commissioner.", [], (.fact "(C) The licensees shall submit written notification of any permanent reduction in the number of licensed beds to the Commissioner."), .withheld, 41497⟩,
  -- (D) In cases where temporary removal of beds from service is necessary for construction authorized by the Department, or for implementation of a plan of correction for cited significant physical plant deficiencies;
  ⟨.inactive, "", .yes, .no, "(D) In cases where temporary removal of beds from service is necessary for construction authorized by the Department, or for implementation of a plan of correction for cited significant physical plant deficiencies;", [], (.fact "(D) In cases where temporary removal of beds from service is necessary for construction authorized by the Department, or for implementation of a plan of correction for cited significant physical plant deficiencies;"), .withheld, 41498⟩,
  -- or when permanent removal is necessary for a phased closure of an entire facility, the licensee shall notify the Department in writing of the removal of beds from service, the reason for the removal and the length of time the beds are anticipated to be out-of-service.
  ⟨.inactive, "", .yes, .no, "or when permanent removal is necessary for a phased closure of an entire facility, the licensee shall notify the Department in writing of the removal of beds from service, the reason for the removal and the length of time the beds are anticipated to be out-of-service.", [], (.fact "or when permanent removal is necessary for a phased closure of an entire facility, the licensee shall notify the Department in writing of the removal of beds from service, the reason for the removal and the length of time the beds are anticipated to be out-of-service."), .withheld, 41499⟩,
  -- On receipt of such a notification, the Department will provide the revised “operating bed capacity” to the Office of Medicaid and the Center for Health Information and Analysis.
  ⟨.inactive, "", .yes, .no, "On receipt of such a notification, the Department will provide the revised “operating bed capacity” to the Office of Medicaid and the Center for Health Information and Analysis.", [], (.fact "On receipt of such a notification, the Department will provide the revised “operating bed capacity” to the Office of Medicaid and the Center for Health Information and Analysis."), .withheld, 41500⟩,
  -- (E) In all other cases where beds are temporarily removed from service, the number of beds established as the facility's licensed bed capacity shall be the number of beds that a licensee is authorized to operate.
  ⟨.inactive, "", .yes, .no, "(E) In all other cases where beds are temporarily removed from service, the number of beds established as the facility's licensed bed capacity shall be the number of beds that a licensee is authorized to operate.", [], (.fact "(E) In all other cases where beds are temporarily removed from service, the number of beds established as the facility's licensed bed capacity shall be the number of beds that a licensee is authorized to operate."), .withheld, 41501⟩,
  -- (F) Discontinuance of operation of an entire unit of a facility for any period shall be treated as a permanent reduction in licensed bed capacity, except where the Commissioner has granted permission in advance.
  ⟨.inactive, "", .yes, .no, "(F) Discontinuance of operation of an entire unit of a facility for any period shall be treated as a permanent reduction in licensed bed capacity, except where the Commissioner has granted permission in advance.", [], (.fact "(F) Discontinuance of operation of an entire unit of a facility for any period shall be treated as a permanent reduction in licensed bed capacity, except where the Commissioner has granted permission in advance."), .withheld, 41502⟩,
  -- Such permission shall be given only in exceptional circumstances and for no longer than required.
  ⟨.inactive, "", .yes, .no, "Such permission shall be given only in exceptional circumstances and for no longer than required.", [], (.fact "Such permission shall be given only in exceptional circumstances and for no longer than required."), .withheld, 41503⟩,
  -- (G) Discontinuance of operation of an entire facility or building for any period shall be treated as an abandonment of the license therefor, except where the Commissioner has granted permission in advance.
  ⟨.inactive, "", .yes, .no, "(G) Discontinuance of operation of an entire facility or building for any period shall be treated as an abandonment of the license therefor, except where the Commissioner has granted permission in advance.", [], (.fact "(G) Discontinuance of operation of an entire facility or building for any period shall be treated as an abandonment of the license therefor, except where the Commissioner has granted permission in advance."), .withheld, 41504⟩,
  -- Such permission shall be given only in exceptional circumstances and for no longer than required.
  ⟨.inactive, "", .yes, .no, "Such permission shall be given only in exceptional circumstances and for no longer than required.", [], (.fact "Such permission shall be given only in exceptional circumstances and for no longer than required."), .withheld, 41505⟩
]
def art2836 : Article := ⟨2836,"105 CMR 153.028",art2836p0⟩

-- 105 CMR 153.029 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2837p0 : Array Rule := #[
  -- Every facility shall maintain a board suitable for posting notices and other written materials in an area of the premises accessible to residents, employees and visitors.
  ⟨.inactive, "", .yes, .no, "Every facility shall maintain a board suitable for posting notices and other written materials in an area of the premises accessible to residents, employees and visitors.", [], (.fact "Every facility shall maintain a board suitable for posting notices and other written materials in an area of the premises accessible to residents, employees and visitors."), .withheld, 41506⟩,
  -- Such notices and materials as may be required by the Commissioner shall be conspicuously posted thereon and include, but are not limited to, the following:
  ⟨.inactive, "", .yes, .no, "Such notices and materials as may be required by the Commissioner shall be conspicuously posted thereon and include, but are not limited to, the following:", [], (.fact "Such notices and materials as may be required by the Commissioner shall be conspicuously posted thereon and include, but are not limited to, the following:"), .withheld, 41507⟩,
  -- (1) A framed, current license, or if the facility is operated under an application, the most recent license and a copy of such application.
  ⟨.inactive, "", .yes, .no, "(1) A framed, current license, or if the facility is operated under an application, the most recent license and a copy of such application.", [], (.fact "(1) A framed, current license, or if the facility is operated under an application, the most recent license and a copy of such application."), .withheld, 41508⟩,
  -- (2) The most recent certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department for Level I, II and III facilities or by the Office of Public Safety and Inspections for Level IV facilities.
  ⟨.inactive, "", .yes, .no, "(2) The most recent certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department for Level I, II and III facilities or by the Office of Public Safety and Inspections for Level IV facilities.", [], (.fact "(2) The most recent certificate of inspection of the egresses, the means of preventing the spread of fire, and the apparatus for extinguishing fire, issued by the Department for Level I, II and III facilities or by the Office of Public Safety and Inspections for Level IV facilities."), .withheld, 41509⟩,
  -- (3) Any orders to show cause, notices, orders, decision or other documents issued by agents of the Department that pertain to the facility.
  ⟨.inactive, "", .yes, .no, "(3) Any orders to show cause, notices, orders, decision or other documents issued by agents of the Department that pertain to the facility.", [], (.fact "(3) Any orders to show cause, notices, orders, decision or other documents issued by agents of the Department that pertain to the facility."), .withheld, 41510⟩
]
def art2837 : Article := ⟨2837,"105 CMR 153.029",art2837p0⟩

-- 105 CMR 153.030 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2838p0 : Array Rule := #[
  -- (A) A long-term care facility shall not use any part of the licensed premises for tenant occupancy or for other business.
  ⟨.ban, "A long-term care facility", .yes, .no, "use any part of the licensed premises for tenant occupancy or for other business", [], (.fact "use any part of the licensed premises for tenant occupancy or for other business"), .review, 41511⟩,
  -- Unlicensed space within the long-term care facility premises may be used for tenant occupancy or other business if the following requirements are met:
  ⟨.permission, "Unlicensed space within the long-term care facility premises", (.fact "if the following requirements are met"), .no, "be used for tenant occupancy or other business", [], (.fact "be used for tenant occupancy or other business"), .review, 41512⟩,
  -- (1) The space that constitutes the premises of the licensed long-term care facility and the premises of the tenant occupancy or business shall not be intermingled space.
  ⟨.ban, "The space", (.fact "that constitutes the premises of the licensed long-term care facility and the premises of the tenant occupancy or business"), .no, "be intermingled space", [], (.fact "be intermingled space"), .review, 41513⟩,
  -- The space that constitutes the facility shall be contiguous.
  ⟨.duty, "The space", (.fact "that constitutes the facility"), .no, "be contiguous", [], (.fact "be contiguous"), .review, 41514⟩,
  -- (2) The long-term care facility shall be separate and distinct from that portion of the premises used for tenant occupancy or other business and shall be physically separated from any unlicensed space within the long-term care facility by means of doors, walls, or other barrier.
  ⟨.duty, "The long-term care facility", .yes, .no, "be separate and distinct from that portion of the premises used for tenant occupancy or other business and shall be physically separated from any unlicensed space within the long-term care facility by means of doors, walls, or other barrier", [], (.both (.fact "be separate and distinct from that portion of the premises used for tenant occupancy or other business") (.fact "be physically separated from any unlicensed space within the long-term care facility by means of doors, walls, or other barrier")), .review, 41515⟩,
  -- A fire rated wall which meets the fire protection rating required by the Massachusetts State Building Code shall be provided between the tenant occupancy and the long-term care facility.
  ⟨.duty, "A fire rated wall", (.fact "which meets the fire protection rating required by the Massachusetts State Building Code"), .no, "be provided between the tenant occupancy and the long-term care facility", [], (.fact "be provided between the tenant occupancy and the long-term care facility"), .review, 41516⟩,
  -- In addition, all certified facilities must have a fire rated wall in compliance with the Life Safety Code.
  ⟨.duty, "In addition, all certified facilities", .yes, .no, "have a fire rated wall in compliance with the Life Safety Code", [], (.fact "have a fire rated wall in compliance with the Life Safety Code"), .draft, 41517⟩,
  -- (3) The long-term care facility shall not be used as a thoroughfare for access to the area in which the tenant occupancy or other business is located.
  ⟨.ban, "The long-term care facility", .yes, .no, "be used as a thoroughfare for access to the area in which the tenant occupancy or other business is located", [], (.fact "be used as a thoroughfare for access to the area in which the tenant occupancy or other business is located"), .review, 41518⟩,
  -- (4) The portion of the premises used for tenant occupancy or other business shall not constitute a hazard or nuisance to residents of the long-term care facility.
  ⟨.construction, "The portion of the premises used for tenant occupancy or other business", .yes, .no, "constitute a hazard or nuisance to residents of the long-term care facility", [], (.fact "constitute a hazard or nuisance to residents of the long-term care facility"), .review, 41519⟩,
  -- (5) The presence of an area used for tenant occupancy or other business cannot impede the licensed long-term care facility's ability to comply with the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities and any applicable federal requirements, including:
  ⟨.ban, "The presence of an area used for tenant occupancy or other business", .yes, .no, "impede the licensed long-term care facility's ability to comply with the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities and any applicable federal requirements, including", [], (.fact "impede the licensed long-term care facility's ability to comply with the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities and any applicable federal requirements, including"), .review, 41520⟩,
  -- (a) Fire safety requirements, which shall include, for certified facilities, compliance with the Life Safety Code;
  ⟨.inclusion, "Fire safety requirements", (.fact "which"), .no, "for certified facilities, compliance with the Life Safety Code", [], (.fact "for certified facilities, compliance with the Life Safety Code"), .review, 41521⟩,
  -- (b) Staffing requirements; (c) Resident egress and elopement control;
  ⟨.statement, "", .yes, .no, "(b) Staffing requirements; (c) Resident egress and elopement control;", [], (.fact "(b) Staffing requirements; (c) Resident egress and elopement control;"), .nonoperative, 41522⟩,
  -- (d) Resident access to outdoor recreation area;
  ⟨.statement, "", .yes, .no, "(d) Resident access to outdoor recreation area;", [], (.fact "(d) Resident access to outdoor recreation area;"), .nonoperative, 41523⟩,
  -- and (e) Parking requirements. (6) Prior to any unlicensed part of the premises being used for tenant occupancy or other business, the long-term care facility must ensure the proposal is the product of sound community engagement and consultation regarding the proposed tenant occupancy or other business with the following groups:
  ⟨.duty, "and (e) Parking requirements. (6) Prior to any unlicensed part of the premises being used for tenant occupancy or other business, the long-term care facility", .yes, .no, "ensure the proposal is the product of sound community engagement and consultation regarding the proposed tenant occupancy or other business with the following groups", [], (.fact "ensure the proposal is the product of sound community engagement and consultation regarding the proposed tenant occupancy or other business with the following groups"), .review, 41524⟩,
  -- (a) The facility's resident council;
  ⟨.statement, "", .yes, .no, "(a) The facility's resident council;", [], (.fact "(a) The facility's resident council;"), .nonoperative, 41525⟩,
  -- (b) The facility's family council;
  ⟨.statement, "", .yes, .no, "(b) The facility's family council;", [], (.fact "(b) The facility's family council;"), .nonoperative, 41526⟩,
  -- (c) Staff at the facility; (d) The Office of the State Long-term Care Ombudsman;
  ⟨.statement, "", .yes, .no, "(c) Staff at the facility; (d) The Office of the State Long-term Care Ombudsman;", [], (.fact "(c) Staff at the facility; (d) The Office of the State Long-term Care Ombudsman;"), .nonoperative, 41527⟩,
  -- and (e) The Office of the Local Long-term Care Ombudsman.
  ⟨.statement, "", .yes, .no, "and (e) The Office of the Local Long-term Care Ombudsman.", [], (.fact "and (e) The Office of the Local Long-term Care Ombudsman."), .nonoperative, 41528⟩,
  -- (B) A facility may not provide any services to persons other than residents, except as provided in 105 CMR 153.030(B).
  ⟨.ban, "A facility", .yes, (.fact "other than residents, except as provided in 105 CMR 153.030(B)"), "provide any services to persons", [], (.fact "provide any services to persons"), .review, 41529⟩,
  -- (1) A facility may provide rehabilitation services to persons other than residents as provided in 105 CMR 150.010: Rehabilitation Services: Physical Therapy, Occupational Therapy, Speech, Hearing and Language Therapy (and Therapeutic Recreation in a SNCFC) and 105 CMR 150.540: Rehabilitation Service Areas.
  ⟨.permission, "A facility", .yes, (.fact "other than residents as provided in 105 CMR 150.010: Rehabilitation Services: Physical Therapy, Occupational Therapy, Speech, Hearing and Language Therapy (and Therapeutic Recreation in a SNCFC) and 105 CMR 150.540: Rehabilitation Service Areas"), "provide rehabilitation services to persons", [], (.fact "provide rehabilitation services to persons"), .review, 41530⟩,
  -- (2) Notwithstanding anyrestrictions in 105 CMR 150.012(H), a facility may provide special activities and services described therein to persons other than residents provided that:
  ⟨.permission, "a facility", (.fact "Notwithstanding anyrestrictions in 105 CMR 150.012(H)"), (.fact "other than residents provided that"), "provide special activities and services described therein to persons", [], (.fact "provide special activities and services described therein to persons"), .review, 41531⟩,
  -- (a) Use of such services does not require persons other than residents to pass through resident care areas to access the services.
  ⟨.statement, "", .yes, .no, "(a) Use of such services does not require persons other than residents to pass through resident care areas to access the services.", [], (.fact "(a) Use of such services does not require persons other than residents to pass through resident care areas to access the services."), .nonoperative, 41532⟩,
  -- (b) If articles made by the residents are sold in the gift shop, the money shall be given or credited to those residents.
  ⟨.duty, "the money", (.fact "If articles made by the residents are sold in the gift shop"), .no, "be given or credited to those residents", [], (.fact "be given or credited to those residents"), .review, 41533⟩,
  -- (c) Any snack shop acting as a food establishment, as that term is defined in 105 CMR 590.000: State Sanitary Code Chapter X - Minimum Sanitation Standards for Food Establishments, must so act in accordance with any and all applicable requirements of 105 CMR 590.000.
  ⟨.duty, "Any snack shop acting as a food establishment, as", (.fact "that term is defined in 105 CMR 590.000: State Sanitary Code Chapter X - Minimum Sanitation Standards for Food Establishments"), .no, "so act in accordance with any and all applicable requirements of 105 CMR 590.000", [], (.fact "so act in accordance with any and all applicable requirements of 105 CMR 590.000"), .review, 41534⟩
]
def art2838p1 : Array Rule := #[
  -- A facility that previously received, and can produce a copy of, a waiver from the Department under 105 CMR 153.031 allowing the facility to use unlicensed space on the premises for tenant occupancy, other business, or to provide certain services to persons other than residents may continue to rely on such waiver even if such use or service does not meet the requirements in 105 CMR 153.030(A) or (B);
  ⟨.permission, "A facility", (.both (.fact "if such use or service does not meet the requirements in 105 CMR 153.030(A) or (B)") (.fact "that previously received, and can produce a copy of, a waiver from the Department under 105 CMR 153.031 allowing the facility to use unlicensed space on the premises for tenant occupancy, other business, or to provide certain services to persons")), (.fact "other than residents"), "continue to rely on such waiver even", [], (.fact "continue to rely on such waiver even"), .review, 41535⟩,
  -- provided, however, any such waiver remains subject to the terms or conditions included in the waiver and such a waiver may be revoked due to non-compliance with its terms or conditions or the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities or 105 CMR 153.000.
  ⟨.permission, "provided, however, any such waiver remains", (.fact "subject to the terms or conditions included in the waiver and such a waiver"), .no, "be revoked due to non-compliance with its terms or conditions or the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities or 105 CMR 153.000", [], (.fact "be revoked due to non-compliance with its terms or conditions or the provisions of 105 CMR 150.000: Licensing of Long-term Care Facilities or 105 CMR 153.000"), .review, 41536⟩
]
def art2838 : Article := ⟨2838,"105 CMR 153.030",(art2838p0 ++ art2838p1)⟩

-- 105 CMR 153.031 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2839p0 : Array Rule := #[
  -- (A) Special Projects. The Department will consider proposals for special projects for the innovative delivery of long-term care services.
  ⟨.inactive, "", .yes, .no, "(A) Special Projects. The Department will consider proposals for special projects for the innovative delivery of long-term care services.", [], (.fact "(A) Special Projects. The Department will consider proposals for special projects for the innovative delivery of long-term care services."), .withheld, 41537⟩,
  -- No such proposal shall be implemented without prior written approval of the Department.
  ⟨.inactive, "", .yes, .no, "No such proposal shall be implemented without prior written approval of the Department.", [], (.fact "No such proposal shall be implemented without prior written approval of the Department."), .withheld, 41538⟩,
  -- The Department may impose conditions on special projects as necessary.
  ⟨.inactive, "", .yes, .no, "The Department may impose conditions on special projects as necessary.", [], (.fact "The Department may impose conditions on special projects as necessary."), .withheld, 41539⟩,
  -- (B) Waivers. The Commissioner may waive the applicability to a particular facility of one or more of the requirements imposed by 105 CMR 153.000, 105 CMR 150.000: Standards for Long-term Care Facilities upon finding that:
  ⟨.inactive, "", .yes, .no, "(B) Waivers. The Commissioner may waive the applicability to a particular facility of one or more of the requirements imposed by 105 CMR 153.000, 105 CMR 150.000: Standards for Long-term Care Facilities upon finding that:", [], (.fact "(B) Waivers. The Commissioner may waive the applicability to a particular facility of one or more of the requirements imposed by 105 CMR 153.000, 105 CMR 150.000: Standards for Long-term Care Facilities upon finding that:"), .withheld, 41540⟩,
  -- (1) compliance would cause undue hardship to the facility;
  ⟨.inactive, "", .yes, .no, "(1) compliance would cause undue hardship to the facility;", [], (.fact "(1) compliance would cause undue hardship to the facility;"), .withheld, 41541⟩,
  -- (2) the facility's non-compliance does not affect the health or safety of its residents and does not limit the facility's capacity to give adequate care;
  ⟨.inactive, "", .yes, .no, "(2) the facility's non-compliance does not affect the health or safety of its residents and does not limit the facility's capacity to give adequate care;", [], (.fact "(2) the facility's non-compliance does not affect the health or safety of its residents and does not limit the facility's capacity to give adequate care;"), .withheld, 41542⟩,
  -- (3) the facility has instituted compensating features or has undertaken a special project under 105 CMR 153.031(A) acceptable to the Department;
  ⟨.inactive, "", .yes, .no, "(3) the facility has instituted compensating features or has undertaken a special project under 105 CMR 153.031(A) acceptable to the Department;", [], (.fact "(3) the facility has instituted compensating features or has undertaken a special project under 105 CMR 153.031(A) acceptable to the Department;"), .withheld, 41543⟩,
  -- and (4) the facility provides to the Commissioner written documentation supporting its request for a waiver.
  ⟨.inactive, "", .yes, .no, "and (4) the facility provides to the Commissioner written documentation supporting its request for a waiver.", [], (.fact "and (4) the facility provides to the Commissioner written documentation supporting its request for a waiver."), .withheld, 41544⟩
]
def art2839 : Article := ⟨2839,"105 CMR 153.031",art2839p0⟩

-- 105 CMR 153.032 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2840p0 : Array Rule := #[
  -- Any duly designated officer or employee of the Department shall have the right to enter and inspect at any time, without prior notice, the entire premises of any facility for which an application has been received or for which a license has been issued.
  ⟨.duty, "Any duly designated officer or employee of the Department", .yes, .no, "have the right to enter and inspect at any time, without prior notice, the entire premises of any facility for which an application has been received or for which a license has been issued", [], (.fact "have the right to enter and inspect at any time, without prior notice, the entire premises of any facility for which an application has been received or for which a license has been issued"), .review, 41545⟩,
  -- Any application shall constitute permission for such entry and inspection.
  ⟨.construction, "Any application", .yes, .no, "constitute permission for such entry and inspection", [], (.fact "constitute permission for such entry and inspection"), .review, 41546⟩
]
def art2840 : Article := ⟨2840,"105 CMR 153.032",art2840p0⟩

-- 105 CMR 153.100 https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
def art2841p0 : Array Rule := #[
  -- The provisions of 105 CMR 153.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 153.000", .yes, .no, "The provisions of 105 CMR 153.000 are severable.", [], (.fact "The provisions of 105 CMR 153.000 are severable."), .review, 41547⟩,
  -- If any provision in 105 CMR 153.000 is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision in 105 CMR 153.000 is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 41548⟩,
  -- REGULATORY AUTHORITY 105 CMR 153.000: M.G.L. c. 111, §§ 3, 71 through 73B.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 153.000: M.G.L. c. 111, §§ 3, 71 through 73B.", [], (.fact "REGULATORY AUTHORITY 105 CMR 153.000: M.G.L. c. 111, §§ 3, 71 through 73B."), .nonoperative, 41549⟩
]
def art2841 : Article := ⟨2841,"105 CMR 153.100",art2841p0⟩

-- 105 CMR 155.002 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2842p0 : Array Rule := #[
  -- 105 CMR 155.000 applies to long term care facilities subject to licensing under M.G.L. c. 111, § 71, hospice programs licensed under M.G.L. c. 111, § 57D or 51, and home health agencies and homemaker agencies.
  ⟨.inactive, "", .yes, .no, "105 CMR 155.000 applies to long term care facilities subject to licensing under M.G.L. c. 111, § 71, hospice programs licensed under M.G.L. c. 111, § 57D or 51, and home health agencies and homemaker agencies.", [], (.fact "105 CMR 155.000 applies to long term care facilities subject to licensing under M.G.L. c. 111, § 71, hospice programs licensed under M.G.L. c. 111, § 57D or 51, and home health agencies and homemaker agencies."), .withheld, 41550⟩,
  -- 105 CMR 155.004 through 155.012 are applicable to all individuals working in or employed by a facility, home health agency, homemaker agency or hospice program;
  ⟨.inactive, "", .yes, .no, "105 CMR 155.004 through 155.012 are applicable to all individuals working in or employed by a facility, home health agency, homemaker agency or hospice program;", [], (.fact "105 CMR 155.004 through 155.012 are applicable to all individuals working in or employed by a facility, home health agency, homemaker agency or hospice program;"), .withheld, 41551⟩,
  -- 105 CMR 155.013 through 155.015 are applicable only to nurse aides, home health aides and homemakers.
  ⟨.inactive, "", .yes, .no, "105 CMR 155.013 through 155.015 are applicable only to nurse aides, home health aides and homemakers.", [], (.fact "105 CMR 155.013 through 155.015 are applicable only to nurse aides, home health aides and homemakers."), .withheld, 41552⟩,
  -- 155.003: Definitions As used in 105 CMR 155.000 the following definitions apply, in addition to those appearing in M.G.L. c. 111, § 72F, unless the context or subject matter clearly requires otherwise: Abuse.
  ⟨.inactive, "", .yes, .no, "155.003: Definitions As used in 105 CMR 155.000 the following definitions apply, in addition to those appearing in M.G.L. c. 111, § 72F, unless the context or subject matter clearly requires otherwise: Abuse.", [], (.fact "155.003: Definitions As used in 105 CMR 155.000 the following definitions apply, in addition to those appearing in M.G.L. c. 111, § 72F, unless the context or subject matter clearly requires otherwise: Abuse."), .withheld, 41553⟩,
  -- The willful infliction of injury, unreasonable confinement, intimidation, including verbal or mental abuse, or punishment with resulting physical harm, pain, or mental anguish, or assault and battery;
  ⟨.inactive, "", .yes, .no, "The willful infliction of injury, unreasonable confinement, intimidation, including verbal or mental abuse, or punishment with resulting physical harm, pain, or mental anguish, or assault and battery;", [], (.fact "The willful infliction of injury, unreasonable confinement, intimidation, including verbal or mental abuse, or punishment with resulting physical harm, pain, or mental anguish, or assault and battery;"), .withheld, 41554⟩,
  -- provided, however, that verbal or mental abuse shall require a knowing and willful act directed at a specific patient or resident.
  ⟨.inactive, "", .yes, .no, "provided, however, that verbal or mental abuse shall require a knowing and willful act directed at a specific patient or resident.", [], (.fact "provided, however, that verbal or mental abuse shall require a knowing and willful act directed at a specific patient or resident."), .withheld, 41555⟩,
  -- In determining whether or not abuse has occurred, the following standards shall apply:
  ⟨.inactive, "", .yes, .no, "In determining whether or not abuse has occurred, the following standards shall apply:", [], (.fact "In determining whether or not abuse has occurred, the following standards shall apply:"), .withheld, 41556⟩,
  -- (1) A patient or resident has been abused if:
  ⟨.inactive, "", .yes, .no, "(1) A patient or resident has been abused if:", [], (.fact "(1) A patient or resident has been abused if:"), .withheld, 41557⟩,
  -- (a) An individual has made or caused physical contact with the patient or resident in question, either through direct bodily contact or through the use of some object or substance;
  ⟨.inactive, "", .yes, .no, "(a) An individual has made or caused physical contact with the patient or resident in question, either through direct bodily contact or through the use of some object or substance;", [], (.fact "(a) An individual has made or caused physical contact with the patient or resident in question, either through direct bodily contact or through the use of some object or substance;"), .withheld, 41558⟩,
  -- (b) The physical contact in question resulted in death, physical injury, pain or (MA REG. # 1340, Dated 6-2-17) psychological harm to the patient or resident in question;
  ⟨.inactive, "", .yes, .no, "(b) The physical contact in question resulted in death, physical injury, pain or (MA REG. # 1340, Dated 6-2-17) psychological harm to the patient or resident in question;", [], (.fact "(b) The physical contact in question resulted in death, physical injury, pain or (MA REG. # 1340, Dated 6-2-17) psychological harm to the patient or resident in question;"), .withheld, 41559⟩,
  -- and (c) The physical contact in question cannot be justified under any of the exceptions set forth in 105 CMR 155.003: Abuse(3).
  ⟨.inactive, "", .yes, .no, "and (c) The physical contact in question cannot be justified under any of the exceptions set forth in 105 CMR 155.003: Abuse(3).", [], (.fact "and (c) The physical contact in question cannot be justified under any of the exceptions set forth in 105 CMR 155.003: Abuse(3)."), .withheld, 41560⟩,
  -- (2) A patient or resident has been abused if an individual has knowingly and willfully used oral, written, or gestured language with the intent to injure, confine, intimidate, or punish the patient or resident in question.
  ⟨.inactive, "", .yes, .no, "(2) A patient or resident has been abused if an individual has knowingly and willfully used oral, written, or gestured language with the intent to injure, confine, intimidate, or punish the patient or resident in question.", [], (.fact "(2) A patient or resident has been abused if an individual has knowingly and willfully used oral, written, or gestured language with the intent to injure, confine, intimidate, or punish the patient or resident in question."), .withheld, 41561⟩,
  -- (3) Notwithstanding the provisions of 105 CMR 155.003: Abuse(1)(a) through (c) and (2), if an individual has used physical contact with a patient or resident which harms that patient or resident, such contact shall not constitute abuse if:
  ⟨.inactive, "", .yes, .no, "(3) Notwithstanding the provisions of 105 CMR 155.003: Abuse(1)(a) through (c) and (2), if an individual has used physical contact with a patient or resident which harms that patient or resident, such contact shall not constitute abuse if:", [], (.fact "(3) Notwithstanding the provisions of 105 CMR 155.003: Abuse(1)(a) through (c) and (2), if an individual has used physical contact with a patient or resident which harms that patient or resident, such contact shall not constitute abuse if:"), .withheld, 41562⟩,
  -- (a) The physical contact with the patient or resident occurs in the course of carrying out a prescribed form of care, treatment or therapy, and both the type of physical contact involved and the amount of force used are necessary in order to carry out that prescribed form of care, treatment or therapy, provided that the patient or resident has not refused such care, treatment or therapy;
  ⟨.inactive, "", .yes, .no, "(a) The physical contact with the patient or resident occurs in the course of carrying out a prescribed form of care, treatment or therapy, and both the type of physical contact involved and the amount of force used are necessary in order to carry out that prescribed form of care, treatment or therapy, provided that the patient or resident has not refused such care, treatment or therapy;", [], (.fact "(a) The physical contact with the patient or resident occurs in the course of carrying out a prescribed form of care, treatment or therapy, and both the type of physical contact involved and the amount of force used are necessary in order to carry out that prescribed form of care, treatment or therapy, provided that the patient or resident has not refused such care, treatment or therapy;"), .withheld, 41563⟩,
  -- (b) The physical contact with the patient or resident occurs in the course of providing comfort or assistance to the patient or resident, and both the type of physical contact involved and the amount of force used are necessary in order to provide comfort or assistance to the patient or resident;
  ⟨.inactive, "", .yes, .no, "(b) The physical contact with the patient or resident occurs in the course of providing comfort or assistance to the patient or resident, and both the type of physical contact involved and the amount of force used are necessary in order to provide comfort or assistance to the patient or resident;", [], (.fact "(b) The physical contact with the patient or resident occurs in the course of providing comfort or assistance to the patient or resident, and both the type of physical contact involved and the amount of force used are necessary in order to provide comfort or assistance to the patient or resident;"), .withheld, 41564⟩,
  -- (c) The physical contact with the patient or resident occurs in the course of attempting to restrain the behavior of the patient or resident in question, and both the type of physical contact involved and the amount of force used are necessary in order to prevent that patient or resident from injuring himself, herself, or any other person;
  ⟨.inactive, "", .yes, .no, "(c) The physical contact with the patient or resident occurs in the course of attempting to restrain the behavior of the patient or resident in question, and both the type of physical contact involved and the amount of force used are necessary in order to prevent that patient or resident from injuring himself, herself, or any other person;", [], (.fact "(c) The physical contact with the patient or resident occurs in the course of attempting to restrain the behavior of the patient or resident in question, and both the type of physical contact involved and the amount of force used are necessary in order to prevent that patient or resident from injuring himself, herself, or any other person;"), .withheld, 41565⟩,
  -- or (d) The patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies upon treatment by spiritual means through prayer alone in accordance with a religious method of healing in lieu of medical treatment.
  ⟨.inactive, "", .yes, .no, "or (d) The patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies upon treatment by spiritual means through prayer alone in accordance with a religious method of healing in lieu of medical treatment.", [], (.fact "or (d) The patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies upon treatment by spiritual means through prayer alone in accordance with a religious method of healing in lieu of medical treatment."), .withheld, 41566⟩,
  -- (4) Physical contact with a patient or resident which harms that patient or resident, and which occurs for the purpose of retaliating against that patient or resident, shall constitute abuse.
  ⟨.inactive, "", .yes, .no, "(4) Physical contact with a patient or resident which harms that patient or resident, and which occurs for the purpose of retaliating against that patient or resident, shall constitute abuse.", [], (.fact "(4) Physical contact with a patient or resident which harms that patient or resident, and which occurs for the purpose of retaliating against that patient or resident, shall constitute abuse."), .withheld, 41567⟩,
  -- Accused. An employee of a facility, including an individual working under contract, or a volunteer working in a facility, an employee of, including an individual working under contract, or a volunteer working for a home health agency, homemaker agency or hospice program who is the subject of an allegation of abuse, neglect or mistreatment of a patient or resident, or an allegation of misappropriation of patient or resident property.
  ⟨.inactive, "", .yes, .no, "Accused. An employee of a facility, including an individual working under contract, or a volunteer working in a facility, an employee of, including an individual working under contract, or a volunteer working for a home health agency, homemaker agency or hospice program who is the subject of an allegation of abuse, neglect or mistreatment of a patient or resident, or an allegation of misappropriation of patient or resident property.", [], (.fact "Accused. An employee of a facility, including an individual working under contract, or a volunteer working in a facility, an employee of, including an individual working under contract, or a volunteer working for a home health agency, homemaker agency or hospice program who is the subject of an allegation of abuse, neglect or mistreatment of a patient or resident, or an allegation of misappropriation of patient or resident property."), .withheld, 41568⟩,
  -- Adjudicated Finding. The determination of a hearing officer at the conclusion of a hearing as to whether or not a nurse aide, home health aide, or homemaker abused, neglected, or mistreated a patient or resident or misappropriated patient or resident property.
  ⟨.inactive, "", .yes, .no, "Adjudicated Finding. The determination of a hearing officer at the conclusion of a hearing as to whether or not a nurse aide, home health aide, or homemaker abused, neglected, or mistreated a patient or resident or misappropriated patient or resident property.", [], (.fact "Adjudicated Finding. The determination of a hearing officer at the conclusion of a hearing as to whether or not a nurse aide, home health aide, or homemaker abused, neglected, or mistreated a patient or resident or misappropriated patient or resident property."), .withheld, 41569⟩,
  -- Commissioner. The Commissioner of the Department of Public Health or his or her designee.
  ⟨.inactive, "", .yes, .no, "Commissioner. The Commissioner of the Department of Public Health or his or her designee.", [], (.fact "Commissioner. The Commissioner of the Department of Public Health or his or her designee."), .withheld, 41570⟩,
  -- Department. The Massachusetts Department of Public Health.
  ⟨.inactive, "", .yes, .no, "Department. The Massachusetts Department of Public Health.", [], (.fact "Department. The Massachusetts Department of Public Health."), .withheld, 41571⟩,
  -- Facility. An entity required to be licensed under M.G.L. c. 111, § 71.
  ⟨.inactive, "", .yes, .no, "Facility. An entity required to be licensed under M.G.L. c. 111, § 71.", [], (.fact "Facility. An entity required to be licensed under M.G.L. c. 111, § 71."), .withheld, 41572⟩,
  -- Finding. The Department’s determination, at the conclusion of its investigation, that an allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against an accused is valid or not.
  ⟨.inactive, "", .yes, .no, "Finding. The Department’s determination, at the conclusion of its investigation, that an allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against an accused is valid or not.", [], (.fact "Finding. The Department’s determination, at the conclusion of its investigation, that an allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against an accused is valid or not."), .withheld, 41573⟩
]
def art2842p1 : Array Rule := #[
  -- Harm. Includes, but is not limited to, death, physical injury, pain or psychological injury.
  ⟨.inactive, "", .yes, .no, "Harm. Includes, but is not limited to, death, physical injury, pain or psychological injury.", [], (.fact "Harm. Includes, but is not limited to, death, physical injury, pain or psychological injury."), .withheld, 41574⟩,
  -- Psychological injury includes, but is not limited to, conduct which coerces or intimidates a patient or resident, or which subjects that patient or resident to scorn, ridicule, humiliation, or produces a noticeable level of mental or emotional distress.
  ⟨.inactive, "", .yes, .no, "Psychological injury includes, but is not limited to, conduct which coerces or intimidates a patient or resident, or which subjects that patient or resident to scorn, ridicule, humiliation, or produces a noticeable level of mental or emotional distress.", [], (.fact "Psychological injury includes, but is not limited to, conduct which coerces or intimidates a patient or resident, or which subjects that patient or resident to scorn, ridicule, humiliation, or produces a noticeable level of mental or emotional distress."), .withheld, 41575⟩,
  -- Home Health Aide. An individual hired or employed by a home health agency or a hospice program who provides health services to individuals in their residences.
  ⟨.inactive, "", .yes, .no, "Home Health Aide. An individual hired or employed by a home health agency or a hospice program who provides health services to individuals in their residences.", [], (.fact "Home Health Aide. An individual hired or employed by a home health agency or a hospice program who provides health services to individuals in their residences."), .withheld, 41576⟩,
  -- Home Health Agency. An entity, however organized, whether conducted for profit or not for profit, which is advertised, announced, established or maintained for the purpose of providing health and/or homemaker services to individuals in their residences.
  ⟨.inactive, "", .yes, .no, "Home Health Agency. An entity, however organized, whether conducted for profit or not for profit, which is advertised, announced, established or maintained for the purpose of providing health and/or homemaker services to individuals in their residences.", [], (.fact "Home Health Agency. An entity, however organized, whether conducted for profit or not for profit, which is advertised, announced, established or maintained for the purpose of providing health and/or homemaker services to individuals in their residences."), .withheld, 41577⟩,
  -- Homemaker. An individual hired or employed by a home health agency, homemaker agency, or a hospice program, who works under agency or program supervision, and is trained by an agency or program to provide homemaking services, such as meal preparation, cleaning and laundry as well as other essential nutritional and environmental services, in a patient’s residence, as needed by the patient.
  ⟨.inactive, "", .yes, .no, "Homemaker. An individual hired or employed by a home health agency, homemaker agency, or a hospice program, who works under agency or program supervision, and is trained by an agency or program to provide homemaking services, such as meal preparation, cleaning and laundry as well as other essential nutritional and environmental services, in a patient’s residence, as needed by the patient.", [], (.fact "Homemaker. An individual hired or employed by a home health agency, homemaker agency, or a hospice program, who works under agency or program supervision, and is trained by an agency or program to provide homemaking services, such as meal preparation, cleaning and laundry as well as other essential nutritional and environmental services, in a patient’s residence, as needed by the patient."), .withheld, 41578⟩,
  -- Homemaker Agency. Any entity that hires or employs homemakers to provide homemaking services, which are based upon a patient’s identified health, infirmity or disability related needs, in a patient’s residence.
  ⟨.inactive, "", .yes, .no, "Homemaker Agency. Any entity that hires or employs homemakers to provide homemaking services, which are based upon a patient’s identified health, infirmity or disability related needs, in a patient’s residence.", [], (.fact "Homemaker Agency. Any entity that hires or employs homemakers to provide homemaking services, which are based upon a patient’s identified health, infirmity or disability related needs, in a patient’s residence."), .withheld, 41579⟩,
  -- Hospice Program. An entity required to be licensed under M.G.L. c. 111, § 57D or a hospice service of a hospital licensed under M.G.L. c. 111, § 51.
  ⟨.inactive, "", .yes, .no, "Hospice Program. An entity required to be licensed under M.G.L. c. 111, § 57D or a hospice service of a hospital licensed under M.G.L. c. 111, § 51.", [], (.fact "Hospice Program. An entity required to be licensed under M.G.L. c. 111, § 57D or a hospice service of a hospital licensed under M.G.L. c. 111, § 51."), .withheld, 41580⟩,
  -- Hospice Worker. A paid individual hired by or employed by a hospice program to provide hospice services to a patient.
  ⟨.inactive, "", .yes, .no, "Hospice Worker. A paid individual hired by or employed by a hospice program to provide hospice services to a patient.", [], (.fact "Hospice Worker. A paid individual hired by or employed by a hospice program to provide hospice services to a patient."), .withheld, 41581⟩,
  -- Isolation Technique. Any method of physically segregating a patient or resident from other persons or restricting a patient’s or resident’s opportunities to interact or communicate with other persons.
  ⟨.inactive, "", .yes, .no, "Isolation Technique. Any method of physically segregating a patient or resident from other persons or restricting a patient’s or resident’s opportunities to interact or communicate with other persons.", [], (.fact "Isolation Technique. Any method of physically segregating a patient or resident from other persons or restricting a patient’s or resident’s opportunities to interact or communicate with other persons."), .withheld, 41582⟩,
  -- Emergency or short-term monitored separation from others will not be considered an isolation technique if used for a limited period of time as a therapeutic intervention to reduce agitation until the behavior requiring the intervention is resolved.
  ⟨.inactive, "", .yes, .no, "Emergency or short-term monitored separation from others will not be considered an isolation technique if used for a limited period of time as a therapeutic intervention to reduce agitation until the behavior requiring the intervention is resolved.", [], (.fact "Emergency or short-term monitored separation from others will not be considered an isolation technique if used for a limited period of time as a therapeutic intervention to reduce agitation until the behavior requiring the intervention is resolved."), .withheld, 41583⟩,
  -- Mandatory Reporting Individual. Any person who is paid for caring for a patient or resident, whether on a permanent or temporary basis, who is:
  ⟨.inactive, "", .yes, .no, "Mandatory Reporting Individual. Any person who is paid for caring for a patient or resident, whether on a permanent or temporary basis, who is:", [], (.fact "Mandatory Reporting Individual. Any person who is paid for caring for a patient or resident, whether on a permanent or temporary basis, who is:"), .withheld, 41584⟩,
  -- (1) a physician; (2) a medical intern or resident;
  ⟨.inactive, "", .yes, .no, "(1) a physician; (2) a medical intern or resident;", [], (.fact "(1) a physician; (2) a medical intern or resident;"), .withheld, 41585⟩,
  -- (3) a physician assistant; (4) a registered nurse;
  ⟨.inactive, "", .yes, .no, "(3) a physician assistant; (4) a registered nurse;", [], (.fact "(3) a physician assistant; (4) a registered nurse;"), .withheld, 41586⟩,
  -- (5) a licensed practical nurse; (6) a nurse aide;
  ⟨.inactive, "", .yes, .no, "(5) a licensed practical nurse; (6) a nurse aide;", [], (.fact "(5) a licensed practical nurse; (6) a nurse aide;"), .withheld, 41587⟩,
  -- (7) an orderly; (8) a home health aide;
  ⟨.inactive, "", .yes, .no, "(7) an orderly; (8) a home health aide;", [], (.fact "(7) an orderly; (8) a home health aide;"), .withheld, 41588⟩,
  -- (9) a homemaker; (10) a hospice worker;
  ⟨.inactive, "", .yes, .no, "(9) a homemaker; (10) a hospice worker;", [], (.fact "(9) a homemaker; (10) a hospice worker;"), .withheld, 41589⟩,
  -- (11) an administrator of a facility, home health agency, homemaker agency, or hospice program;
  ⟨.inactive, "", .yes, .no, "(11) an administrator of a facility, home health agency, homemaker agency, or hospice program;", [], (.fact "(11) an administrator of a facility, home health agency, homemaker agency, or hospice program;"), .withheld, 41590⟩,
  -- (12) a responsible person in a rest home;
  ⟨.inactive, "", .yes, .no, "(12) a responsible person in a rest home;", [], (.fact "(12) a responsible person in a rest home;"), .withheld, 41591⟩,
  -- (13) a medical examiner; (14) a dentist;
  ⟨.inactive, "", .yes, .no, "(13) a medical examiner; (14) a dentist;", [], (.fact "(13) a medical examiner; (14) a dentist;"), .withheld, 41592⟩,
  -- (15) an optometrist; (16) an optician;
  ⟨.inactive, "", .yes, .no, "(15) an optometrist; (16) an optician;", [], (.fact "(15) an optometrist; (16) an optician;"), .withheld, 41593⟩,
  -- (17) a chiropractor; (18) a podiatrist;
  ⟨.inactive, "", .yes, .no, "(17) a chiropractor; (18) a podiatrist;", [], (.fact "(17) a chiropractor; (18) a podiatrist;"), .withheld, 41594⟩,
  -- (19) a coroner; (20) a police officer;
  ⟨.inactive, "", .yes, .no, "(19) a coroner; (20) a police officer;", [], (.fact "(19) a coroner; (20) a police officer;"), .withheld, 41595⟩,
  -- (21) a speech pathologist; (22) an audiologist;
  ⟨.inactive, "", .yes, .no, "(21) a speech pathologist; (22) an audiologist;", [], (.fact "(21) a speech pathologist; (22) an audiologist;"), .withheld, 41596⟩,
  -- (23) a social worker; (24) a pharmacist;
  ⟨.inactive, "", .yes, .no, "(23) a social worker; (24) a pharmacist;", [], (.fact "(23) a social worker; (24) a pharmacist;"), .withheld, 41597⟩
]
def art2842p2 : Array Rule := #[
  -- (25) a physical therapist; (26) an occupational therapist;
  ⟨.inactive, "", .yes, .no, "(25) a physical therapist; (26) an occupational therapist;", [], (.fact "(25) a physical therapist; (26) an occupational therapist;"), .withheld, 41598⟩,
  -- or (27) a health officer. Misappropriation of Patient or Resident Property.
  ⟨.inactive, "", .yes, .no, "or (27) a health officer. Misappropriation of Patient or Resident Property.", [], (.fact "or (27) a health officer. Misappropriation of Patient or Resident Property."), .withheld, 41599⟩,
  -- The deliberate misplacement, exploitation or wrongful temporary or permanent use of a patient’s or resident’s belongings or money without such patient’s or resident’s consent.
  ⟨.inactive, "", .yes, .no, "The deliberate misplacement, exploitation or wrongful temporary or permanent use of a patient’s or resident’s belongings or money without such patient’s or resident’s consent.", [], (.fact "The deliberate misplacement, exploitation or wrongful temporary or permanent use of a patient’s or resident’s belongings or money without such patient’s or resident’s consent."), .withheld, 41600⟩,
  -- Mistreatment. The use of medications, or treatments, or isolation, or physical or chemical restraints that harm or are likely to harm the patient or resident.
  ⟨.inactive, "", .yes, .no, "Mistreatment. The use of medications, or treatments, or isolation, or physical or chemical restraints that harm or are likely to harm the patient or resident.", [], (.fact "Mistreatment. The use of medications, or treatments, or isolation, or physical or chemical restraints that harm or are likely to harm the patient or resident."), .withheld, 41601⟩,
  -- In determining whether or not mistreatment has occurred, the following standards shall apply:
  ⟨.inactive, "", .yes, .no, "In determining whether or not mistreatment has occurred, the following standards shall apply:", [], (.fact "In determining whether or not mistreatment has occurred, the following standards shall apply:"), .withheld, 41602⟩,
  -- (1) A patient or resident has been mistreated if:
  ⟨.inactive, "", .yes, .no, "(1) A patient or resident has been mistreated if:", [], (.fact "(1) A patient or resident has been mistreated if:"), .withheld, 41603⟩,
  -- (a) An individual used some type of medication, treatment, isolation technique or restraint on the patient or resident;
  ⟨.inactive, "", .yes, .no, "(a) An individual used some type of medication, treatment, isolation technique or restraint on the patient or resident;", [], (.fact "(a) An individual used some type of medication, treatment, isolation technique or restraint on the patient or resident;"), .withheld, 41604⟩,
  -- (b) The particular use of the medication, treatment, isolation technique or restraint was either intentional or careless in nature, contrary to the patient or resident’s expressed decision to refuse such treatment, or contrary to the patient’s or resident’s written care plan;
  ⟨.inactive, "", .yes, .no, "(b) The particular use of the medication, treatment, isolation technique or restraint was either intentional or careless in nature, contrary to the patient or resident’s expressed decision to refuse such treatment, or contrary to the patient’s or resident’s written care plan;", [], (.fact "(b) The particular use of the medication, treatment, isolation technique or restraint was either intentional or careless in nature, contrary to the patient or resident’s expressed decision to refuse such treatment, or contrary to the patient’s or resident’s written care plan;"), .withheld, 41605⟩,
  -- (c) The particular use of the medication, treatment, isolation technique or restraint resulted, or was likely to result, in harm to the patient or resident involved, including but not limited to, physical injury, pain, or death, unreasonable restriction of the ability to move around, unreasonable restriction of the ability to communicate with others, or psychological harm;
  ⟨.inactive, "", .yes, .no, "(c) The particular use of the medication, treatment, isolation technique or restraint resulted, or was likely to result, in harm to the patient or resident involved, including but not limited to, physical injury, pain, or death, unreasonable restriction of the ability to move around, unreasonable restriction of the ability to communicate with others, or psychological harm;", [], (.fact "(c) The particular use of the medication, treatment, isolation technique or restraint resulted, or was likely to result, in harm to the patient or resident involved, including but not limited to, physical injury, pain, or death, unreasonable restriction of the ability to move around, unreasonable restriction of the ability to communicate with others, or psychological harm;"), .withheld, 41606⟩,
  -- and (d) The particular use of the medication, treatment, isolation technique or restraint cannot be justified under any of the exceptions set forth in 105 CMR
  ⟨.inactive, "", .yes, .no, "and (d) The particular use of the medication, treatment, isolation technique or restraint cannot be justified under any of the exceptions set forth in 105 CMR", [], (.fact "and (d) The particular use of the medication, treatment, isolation technique or restraint cannot be justified under any of the exceptions set forth in 105 CMR"), .withheld, 41607⟩
]
def art2842 : Article := ⟨2842,"105 CMR 155.002",(art2842p0 ++ (art2842p1 ++ art2842p2))⟩

-- 105 CMR 155.003 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2843p0 : Array Rule := #[
  -- (2) Notwithstanding the provisions of 105 CMR 155.003: Mistreatment(1), the following shall not constitute mistreatment:
  ⟨.construction, "the following", (.fact "Notwithstanding the provisions of 105 CMR 155.003: Mistreatment(1)"), .no, "constitute mistreatment", [], (.fact "constitute mistreatment"), .review, 41608⟩,
  -- (a) Use of an isolation technique for the purpose of preventing a documented contagious disease from spreading to other persons, as long as this technique is the least restrictive available method of preventing the spread of that disease, and reasonable care is exercised with the use of that technique;
  ⟨.purpose, "Use of an isolation technique for the", .yes, .no, "preventing a documented contagious disease from spreading to other persons, as long as this technique is the least restrictive available method of preventing the spread of that disease, and reasonable care is exercised with the use of that technique", [], (.fact "preventing a documented contagious disease from spreading to other persons, as long as this technique is the least restrictive available method of preventing the spread of that disease, and reasonable care is exercised with the use of that technique"), .review, 41609⟩,
  -- (b) Use of a particular medication, isolation technique or restraint in the course of carrying out a prescribed form of treatment or therapy, if such use has been authorized by a physician’s order or, when applicable, by a court of competent jurisdiction in accordance with applicable law;
  ⟨.statement, "", .yes, .no, "(b) Use of a particular medication, isolation technique or restraint in the course of carrying out a prescribed form of treatment or therapy, if such use has been authorized by a physician’s order or, when applicable, by a court of competent jurisdiction in accordance with applicable law;", [], (.fact "(b) Use of a particular medication, isolation technique or restraint in the course of carrying out a prescribed form of treatment or therapy, if such use has been authorized by a physician’s order or, when applicable, by a court of competent jurisdiction in accordance with applicable law;"), .nonoperative, 41610⟩,
  -- or (c) Use of a particular medication, isolation technique, or restraint for the purpose of preventing a patient or resident from engaging in behavior which may injure him or her or injure another person, as long as the particular use in question is the least restrictive available alternative which will be effective in preventing such harm and reasonable care is exercised in connection with that use.
  ⟨.permission, "or (c) Use of a particular medication, isolation technique, or restraint for the purpose of preventing a patient or resident from engaging in behavior", (.fact "which"), .no, "injure him or her or injure another person, as long as the particular use in question is the least restrictive available alternative which will be effective in preventing such harm and reasonable care is exercised in connection with that use", [], (.fact "injure him or her or injure another person, as long as the particular use in question is the least restrictive available alternative which will be effective in preventing such harm and reasonable care is exercised in connection with that use"), .review, 41611⟩,
  -- Neglect. Failure to provide goods and services necessary to avoid physical harm, mental anguish or mental illness.
  ⟨.statement, "", .yes, .no, "Neglect. Failure to provide goods and services necessary to avoid physical harm, mental anguish or mental illness.", [], (.fact "Neglect. Failure to provide goods and services necessary to avoid physical harm, mental anguish or mental illness."), .nonoperative, 41612⟩,
  -- In determining whether or not neglect has occurred, the following standards shall apply:
  ⟨.construction, "In determining whether or not neglect has occurred, the following standards", .yes, .no, "apply", [], (.fact "apply"), .review, 41613⟩,
  -- (1) A patient or resident has been neglected if:
  ⟨.statement, "", .yes, .no, "(1) A patient or resident has been neglected if:", [], (.fact "(1) A patient or resident has been neglected if:"), .nonoperative, 41614⟩,
  -- (a) An individual has failed to provide appropriate care, treatment or service to the patient or resident;
  ⟨.statement, "", .yes, .no, "(a) An individual has failed to provide appropriate care, treatment or service to the patient or resident;", [], (.fact "(a) An individual has failed to provide appropriate care, treatment or service to the patient or resident;"), .nonoperative, 41615⟩,
  -- (b) The individual’s failure to provide the treatment, care or service to the patient or resident is either intentional or the result of carelessness;
  ⟨.statement, "", .yes, .no, "(b) The individual’s failure to provide the treatment, care or service to the patient or resident is either intentional or the result of carelessness;", [], (.fact "(b) The individual’s failure to provide the treatment, care or service to the patient or resident is either intentional or the result of carelessness;"), .nonoperative, 41616⟩,
  -- and (c) As a result of the failure to provide the treatment, care or service, the individual has failed to maintain the health or safety of the patient or resident, as evidenced by harm to the patient or resident, or a deterioration in the patient or resident’s physical, mental or emotional condition.
  ⟨.statement, "", .yes, .no, "and (c) As a result of the failure to provide the treatment, care or service, the individual has failed to maintain the health or safety of the patient or resident, as evidenced by harm to the patient or resident, or a deterioration in the patient or resident’s physical, mental or emotional condition.", [], (.fact "and (c) As a result of the failure to provide the treatment, care or service, the individual has failed to maintain the health or safety of the patient or resident, as evidenced by harm to the patient or resident, or a deterioration in the patient or resident’s physical, mental or emotional condition."), .nonoperative, 41617⟩,
  -- (2) Notwithstanding the provisions of 105 CMR 155.003: Neglect(1):
  ⟨.statement, "", .yes, .no, "(2) Notwithstanding the provisions of 105 CMR 155.003: Neglect(1):", [], (.fact "(2) Notwithstanding the provisions of 105 CMR 155.003: Neglect(1):"), .nonoperative, 41618⟩,
  -- (a) A patient or resident shall not be considered to be neglected for the reason that such patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies upon treatment by spiritual means through prayer alone in accordance with a religious method of healing in lieu of medical treatment;
  ⟨.construction, "A patient or resident", (.fact "upon treatment by spiritual means through prayer alone in accordance with a religious method of healing in lieu of medical treatment"), .no, "be considered to be neglected for the reason that such patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies", [], (.fact "be considered to be neglected for the reason that such patient or resident, in accordance with his or her expressed or implied consent, is being furnished or relies"), .review, 41619⟩,
  -- (b) Neglect of a patient or resident shall not be considered to have been caused by an accused if such accused can demonstrate that such neglect was caused by factors beyond his or her control.
  ⟨.construction, "Neglect of a patient or resident", (.fact "if such accused can demonstrate that such neglect was caused by factors beyond his or her control"), .no, "be considered to have been caused by an accused", [], (.fact "be considered to have been caused by an accused"), .review, 41620⟩,
  -- Nonmandatory Reporting Individual.
  ⟨.statement, "", .yes, .no, "Nonmandatory Reporting Individual.", [], (.fact "Nonmandatory Reporting Individual."), .nonoperative, 41621⟩,
  -- Any person who is not a mandatory reporting individual as defined in 105 CMR 155.003 and who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department pursuant to M.G.L. c. 111, § 72G and 105 CMR 155.000.
  ⟨.definition, "Any person", (.fact "who is not a mandatory reporting individual"), .no, "105 CMR 155.003 and who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department pursuant to M.G.L. c. 111, § 72G and 105 CMR 155.000", [], (.fact "105 CMR 155.003 and who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department pursuant to M.G.L. c. 111, § 72G and 105 CMR 155.000"), .review, 41622⟩,
  -- Nurse Aide. Any individual who is not a licensed health professional, but is employed or hired by a facility, and who provides nursing or nursing-related services to residents.
  ⟨.definition, "Nurse Aide", .yes, .no, "Any individual who is not a licensed health professional, but is employed or hired by a facility, and who provides nursing or nursing-related services to residents", [], (.fact "Any individual who is not a licensed health professional, but is employed or hired by a facility, and who provides nursing or nursing-related services to residents"), .review, 41623⟩,
  -- Patient. An individual who receives health, homemaker or hospice services from an individual employed by a home health agency, homemaker agency, or a hospice program.
  ⟨.definition, "Patient", .yes, .no, "An individual who receives health, homemaker or hospice services from an individual employed by a home health agency, homemaker agency, or a hospice program", [], (.fact "An individual who receives health, homemaker or hospice services from an individual employed by a home health agency, homemaker agency, or a hospice program"), .review, 41624⟩,
  -- Registered or Licensed Professional.
  ⟨.statement, "", .yes, .no, "Registered or Licensed Professional.", [], (.fact "Registered or Licensed Professional."), .nonoperative, 41625⟩,
  -- Anyperson engaged in any occupation or profession which is subject to licensure, registration or certification including individuals licensed, registered or certified under M.G.L. c. 112, §§ 2 through 36, 43 through 53, 66 through 81C, 87F through 87KK, 87EEE through 87OOO, 87WWW through 87ZZZ, 89 through 97, 108 through 147, or 163 through 172.
  ⟨.scope, "Anyperson engaged in any occupation or profession", (.fact "which"), .no, "licensure, registration or certification including individuals licensed, registered or certified under M.G.L. c. 112, §§ 2 through 36, 43 through 53, 66 through 81C, 87F through 87KK, 87EEE through 87OOO, 87WWW through 87ZZZ, 89 through 97, 108 through 147, or 163 through 172", [], (.fact "licensure, registration or certification including individuals licensed, registered or certified under M.G.L. c. 112, §§ 2 through 36, 43 through 53, 66 through 81C, 87F through 87KK, 87EEE through 87OOO, 87WWW through 87ZZZ, 89 through 97, 108 through 147, or 163 through 172"), .review, 41626⟩,
  -- Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J Resident.
  ⟨.statement, "", .yes, .no, "Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J Resident.", [], (.fact "Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J Resident."), .nonoperative, 41627⟩,
  -- An individual who resides in a long term care facility licensed under M.G.L. c. 111, § 71.
  ⟨.statement, "", .yes, .no, "An individual who resides in a long term care facility licensed under M.G.L. c. 111, § 71.", [], (.fact "An individual who resides in a long term care facility licensed under M.G.L. c. 111, § 71."), .nonoperative, 41628⟩,
  -- Restraint. Any physical, chemical or mechanical method of restricting a patient’s or resident’s ability to move all or part of his or her body or communicate with other persons.
  ⟨.definition, "Restraint", .yes, .no, "Any physical, chemical or mechanical method of restricting a patient’s or resident’s ability to move all or part of his or her body or communicate with other persons", [], (.fact "Any physical, chemical or mechanical method of restricting a patient’s or resident’s ability to move all or part of his or her body or communicate with other persons"), .review, 41629⟩,
  -- Verbal Abuse. Any use of oral, written or gestured language that willfully includes disparaging, derogatory or frightening terms to patients or residents, or within their hearing distance, regardless of their ability to comprehend, or disability.
  ⟨.definition, "Verbal Abuse", .yes, .no, "Any use of oral, written or gestured language that willfully includes disparaging, derogatory or frightening terms to patients or residents, or within their hearing distance, regardless of their ability to comprehend, or disability", [], (.fact "Any use of oral, written or gestured language that willfully includes disparaging, derogatory or frightening terms to patients or residents, or within their hearing distance, regardless of their ability to comprehend, or disability"), .review, 41630⟩
]
def art2843 : Article := ⟨2843,"105 CMR 155.003",art2843p0⟩

-- 105 CMR 155.004 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2844p0 : Array Rule := #[
  -- (A) Any mandatory reporting individual, as defined in 105 CMR 155.003, shall immediately make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer whenever he or she has reasonable cause to believe that any patient or resident has been abused, neglected or mistreated or had property misappropriated.
  ⟨.duty, "Any mandatory reporting individual, as defined in 105 CMR 155.003", (.fact "whenever he or she has reasonable cause to believe that any patient or resident has been abused, neglected or mistreated or had property misappropriated"), .no, "immediately make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer", [], (.fact "immediately make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer"), .review, 41631⟩,
  -- Upon receiving such report, said supervisor or employer shall immediately notify the Department by oral communication, electronically transmitted report or facsimile in accordance with such guidelines as may be established by the Department.
  ⟨.duty, "said supervisor or employer", (.fact "Upon receiving such report"), .no, "immediately notify the Department by oral communication, electronically transmitted report or facsimile in accordance with such guidelines as may be established by the Department", [], (.fact "immediately notify the Department by oral communication, electronically transmitted report or facsimile in accordance with such guidelines as may be established by the Department"), .review, 41632⟩,
  -- Upon receiving a report regarding misappropriation of patient or resident property, with the exception of a controlled substance, said supervisor or employer shall within 48 hours complete an internal investigation into the matter to determine whether the item(s) in question may have been misappropriated as defined in 105 CMR 155.003.
  ⟨.duty, "with the exception of a controlled substance, said supervisor or employer", (.fact "Upon receiving a report regarding misappropriation of patient or resident property"), .no, "within 48 hours complete an internal investigation into the matter to determine whether the item(s) in question may have been misappropriated as defined in 105 CMR 155.003", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.fact "within 48 hours complete an internal investigation into the matter to determine whether the item(s) in question may have been misappropriated as defined in 105 CMR 155.003"), .review, 41633⟩,
  -- If within 48 hours there is reasonable cause to suspect misappropriation said supervisor or employer shall immediately notify the Department by oral communication, electronically transmitted report or facsimile.
  ⟨.duty, "", (.fact "If within 48 hours there is reasonable cause to suspect misappropriation said supervisor or employer"), .no, "immediately notify the Department by oral communication, electronically transmitted report or facsimile", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.fact "immediately notify the Department by oral communication, electronically transmitted report or facsimile"), .review, 41634⟩,
  -- (B) Any nonmandatory reporting individual, including, but not limited to, volunteers, may make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer whenever he or she has reasonable cause to believe that any patient or resident has been abused, neglected, or mistreated or had property misappropriated.
  ⟨.permission, "Any nonmandatory reporting individual, including, but not limited to, volunteers", (.fact "whenever he or she has reasonable cause to believe that any patient or resident has been abused, neglected, or mistreated or had property misappropriated"), .no, "make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer", [], (.fact "make an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to his or her supervisor or employer"), .review, 41635⟩,
  -- Upon receiving such report, said supervisor or employer shall immediately notify the Department by oral communication, electronically transmitted report or facsimile.
  ⟨.duty, "said supervisor or employer", (.fact "Upon receiving such report"), .no, "immediately notify the Department by oral communication, electronically transmitted report or facsimile", [], (.fact "immediately notify the Department by oral communication, electronically transmitted report or facsimile"), .review, 41636⟩,
  -- (C) Any person who makes an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department pursuant to 105 CMR 155.004(A) or (B) shall also send a written report containing all of the information specified in 105 CMR 155.005 to the Department within 48 hours after making the oral report.
  ⟨.duty, "Any person", (.fact "who makes an oral report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department pursuant to 105 CMR 155.004(A) or (B)"), .no, "also send a written report containing all of the information specified in 105 CMR 155.005 to the Department within 48 hours after making the oral report", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "also send a written report containing all of the information specified in 105 CMR 155.005 to the Department") (.quantity "elapsed | within 48 hours after making the oral report" ⟨"within 48 hours",.le,48,1,"hour"⟩)), .review, 41637⟩,
  -- (D) Notwithstanding the provisions of 105 CMR 155.004(A) and (B), any mandatory or non- mandatory reporting individual may make a direct report to the Department of a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property.
  ⟨.permission, "any mandatory or non- mandatory reporting individual", (.fact "Notwithstanding the provisions of 105 CMR 155.004(A) and (B)"), .no, "make a direct report to the Department of a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property", [], (.fact "make a direct report to the Department of a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property"), .review, 41638⟩,
  -- In the case of an oral report, such report shall be followed up by a written report within 48 hours after making the oral report.
  ⟨.duty, "such report", (.fact "In the case of an oral report"), .no, "be followed up by a written report within 48 hours after making the oral report", [⟨"within 48 hours",.le,48,1,"hour"⟩], (.both (.fact "be followed up by a written report") (.quantity "elapsed | within 48 hours after making the oral report" ⟨"within 48 hours",.le,48,1,"hour"⟩)), .review, 41639⟩,
  -- (E) Written Report shall include, without limitation, an electronically transmitted report and facsimile.
  ⟨.inclusion, "Written Report", .yes, .no, "without limitation, an electronically transmitted report and facsimile", [], (.fact "without limitation, an electronically transmitted report and facsimile"), .review, 41640⟩
]
def art2844 : Article := ⟨2844,"105 CMR 155.004",art2844p0⟩

-- 105 CMR 155.005 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2845p0 : Array Rule := #[
  -- All reports of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.004 shall contain the following information, where applicable:
  ⟨.duty, "All reports of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.004", (.fact "where applicable"), .no, "contain the following information", [], (.fact "contain the following information"), .review, 41641⟩,
  -- (A) The name and gender of the patient or resident who the reporter suspects has been abused, neglected or mistreated or had property misappropriated;
  ⟨.statement, "", .yes, .no, "(A) The name and gender of the patient or resident who the reporter suspects has been abused, neglected or mistreated or had property misappropriated;", [], (.fact "(A) The name and gender of the patient or resident who the reporter suspects has been abused, neglected or mistreated or had property misappropriated;"), .nonoperative, 41642⟩,
  -- (B) The age of the patient or resident, if known to the reporter;
  ⟨.statement, "", .yes, .no, "(B) The age of the patient or resident, if known to the reporter;", [], (.fact "(B) The age of the patient or resident, if known to the reporter;"), .nonoperative, 41643⟩,
  -- (C) The home address of the patient;
  ⟨.statement, "", .yes, .no, "(C) The home address of the patient;", [], (.fact "(C) The home address of the patient;"), .nonoperative, 41644⟩,
  -- (D) The name and address of the facility in which the resident resides;
  ⟨.statement, "", .yes, .no, "(D) The name and address of the facility in which the resident resides;", [], (.fact "(D) The name and address of the facility in which the resident resides;"), .nonoperative, 41645⟩,
  -- (E) The name, address, and telephone number of the home health agency, homemaker agency, or hospice program involved;
  ⟨.statement, "", .yes, .no, "(E) The name, address, and telephone number of the home health agency, homemaker agency, or hospice program involved;", [], (.fact "(E) The name, address, and telephone number of the home health agency, homemaker agency, or hospice program involved;"), .nonoperative, 41646⟩,
  -- (F) The name, address and telephone number of the reporter and where such reporter may be contacted;
  ⟨.permission, "The name, address and telephone number of the reporter and", (.fact "where such reporter"), .no, "be contacted", [], (.fact "be contacted"), .review, 41647⟩,
  -- (G) If known to the reporter, the name and position of the accused, and also, if known, any other documented allegations of patient or resident abuse, neglect or mistreatment or misappropriation of patient or resident property by the accused;
  ⟨.statement, "", .yes, .no, "(G) If known to the reporter, the name and position of the accused, and also, if known, any other documented allegations of patient or resident abuse, neglect or mistreatment or misappropriation of patient or resident property by the accused;", [], (.fact "(G) If known to the reporter, the name and position of the accused, and also, if known, any other documented allegations of patient or resident abuse, neglect or mistreatment or misappropriation of patient or resident property by the accused;"), .nonoperative, 41648⟩,
  -- (H) Any information relative to the nature and extent of the alleged abuse, neglect, mistreatment or misappropriation of the patient’s or resident’s property;
  ⟨.statement, "", .yes, .no, "(H) Any information relative to the nature and extent of the alleged abuse, neglect, mistreatment or misappropriation of the patient’s or resident’s property;", [], (.fact "(H) Any information relative to the nature and extent of the alleged abuse, neglect, mistreatment or misappropriation of the patient’s or resident’s property;"), .nonoperative, 41649⟩,
  -- (I) If known to the reporter, any documented information relative to prior abuse, neglect, or mistreatment of such patient or resident or misappropriation of such patient or resident’s property;
  ⟨.statement, "", .yes, .no, "(I) If known to the reporter, any documented information relative to prior abuse, neglect, or mistreatment of such patient or resident or misappropriation of such patient or resident’s property;", [], (.fact "(I) If known to the reporter, any documented information relative to prior abuse, neglect, or mistreatment of such patient or resident or misappropriation of such patient or resident’s property;"), .nonoperative, 41650⟩,
  -- (J) The circumstances under which the reporter became aware of the alleged abuse, neglect, mistreatment or misappropriation of property;
  ⟨.statement, "", .yes, .no, "(J) The circumstances under which the reporter became aware of the alleged abuse, neglect, mistreatment or misappropriation of property;", [], (.fact "(J) The circumstances under which the reporter became aware of the alleged abuse, neglect, mistreatment or misappropriation of property;"), .nonoperative, 41651⟩,
  -- (K) If known to the reporter, whatever action, if any, was taken to treat or otherwise assist the patient or resident;
  ⟨.statement, "", .yes, .no, "(K) If known to the reporter, whatever action, if any, was taken to treat or otherwise assist the patient or resident;", [], (.fact "(K) If known to the reporter, whatever action, if any, was taken to treat or otherwise assist the patient or resident;"), .nonoperative, 41652⟩,
  -- (L) Any other information which the reporter believes might be helpful in establishing the cause of the alleged abuse, neglect, mistreatment or misappropriation of property and the person or persons responsible therefor;
  ⟨.statement, "", .yes, .no, "(L) Any other information which the reporter believes might be helpful in establishing the cause of the alleged abuse, neglect, mistreatment or misappropriation of property and the person or persons responsible therefor;", [], (.fact "(L) Any other information which the reporter believes might be helpful in establishing the cause of the alleged abuse, neglect, mistreatment or misappropriation of property and the person or persons responsible therefor;"), .nonoperative, 41653⟩,
  -- and (M) Such other information as may be required by the Department.
  ⟨.permission, "and (M) Such other information as", .yes, .no, "be required by the Department", [], (.fact "be required by the Department"), .review, 41654⟩
]
def art2845 : Article := ⟨2845,"105 CMR 155.005",art2845p0⟩

-- 105 CMR 155.006 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2846p0 : Array Rule := #[
  -- (A) The identity of any mandatory or nonmandatory reporting individual who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000;
  ⟨.statement, "", .yes, .no, "(A) The identity of any mandatory or nonmandatory reporting individual who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000;", [], (.fact "(A) The identity of any mandatory or nonmandatory reporting individual who makes a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000;"), .nonoperative, 41655⟩,
  -- or, of any patient or resident whose name appears in a report made pursuant to 105 CMR 155.000;
  ⟨.statement, "", .yes, .no, "or, of any patient or resident whose name appears in a report made pursuant to 105 CMR 155.000;", [], (.fact "or, of any patient or resident whose name appears in a report made pursuant to 105 CMR 155.000;"), .nonoperative, 41656⟩,
  -- or, of any persons whose right to privacy would be abridged by disclosure of their identities shall be treated as confidential information.
  ⟨.duty, "or, of any persons", (.fact "whose right to privacy would be abridged by disclosure of their identities"), .no, "be treated as confidential information", [], (.fact "be treated as confidential information"), .review, 41657⟩,
  -- Except as otherwise required by law, the identity of any of these individuals shall not be disclosed to any person except duly authorized staff of the Department, the Attorney General, or the appropriate registration board, without the prior written consent of the affected individual.
  ⟨.ban, "the identity of any of these individuals", .yes, (.either (.fact "Except as otherwise required by law") (.fact "except duly authorized staff of the Department, the Attorney General, or the appropriate registration board, without the prior written consent of the affected individual")), "be disclosed to any person", [], (.fact "be disclosed to any person"), .review, 41658⟩,
  -- (B) Any person who makes an oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of property to the Department pursuant to 105 CMR 155.000 shall not be liable in any civil or criminal action as a result of that report if such report was made in good faith.
  ⟨.construction, "Any person", (.both (.fact "if such report was made in good faith") (.fact "who makes an oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of property to the Department pursuant to 105 CMR 155.000")), .no, "be liable in any civil or criminal action as a result of that report", [], (.fact "be liable in any civil or criminal action as a result of that report"), .review, 41659⟩,
  -- (C) No facility, home health agency, homemaker agency, hospice program or individual shall discharge, or in any manner discriminate or retaliate against, or take any other adverse action against any person because that person, in good faith:
  ⟨.ban, "facility, home health agency, homemaker agency, hospice program or individual", .yes, .no, "discharge, or in any manner discriminate or retaliate against, or take any other adverse action against any person because that person, in good faith", [], (.fact "discharge, or in any manner discriminate or retaliate against, or take any other adverse action against any person because that person, in good faith"), .review, 41660⟩,
  -- (1) makes, or attempts to make, any report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department;
  ⟨.statement, "", .yes, .no, "(1) makes, or attempts to make, any report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department;", [], (.fact "(1) makes, or attempts to make, any report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property to the Department;"), .nonoperative, 41661⟩,
  -- (2) provides, or attempts to provide, the Department with any information, testimonial or otherwise, during the course of any investigation into any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property;
  ⟨.statement, "", .yes, .no, "(2) provides, or attempts to provide, the Department with any information, testimonial or otherwise, during the course of any investigation into any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property;", [], (.fact "(2) provides, or attempts to provide, the Department with any information, testimonial or otherwise, during the course of any investigation into any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property;"), .nonoperative, 41662⟩,
  -- or (3) testifies or is about to testify in any proceeding about the abuse, neglect, or mistreatment of patients or residents or the misappropriation of patient or resident property.
  ⟨.statement, "", .yes, .no, "or (3) testifies or is about to testify in any proceeding about the abuse, neglect, or mistreatment of patients or residents or the misappropriation of patient or resident property.", [], (.fact "or (3) testifies or is about to testify in any proceeding about the abuse, neglect, or mistreatment of patients or residents or the misappropriation of patient or resident property."), .nonoperative, 41663⟩,
  -- (D) A facility, home health agency, homemaker agency or hospice program which discharges, discriminates or retaliates against such a person shall be liable to the person so discharged, discriminated or retaliated against, for treble damages, costs and attorneys’ fees.
  ⟨.construction, "A facility, home health agency, homemaker agency or hospice program", (.fact "which discharges, discriminates or retaliates against such a person"), .no, "be liable to the person so discharged, discriminated or retaliated against, for treble damages, costs and attorneys’ fees", [], (.fact "be liable to the person so discharged, discriminated or retaliated against, for treble damages, costs and attorneys’ fees"), .review, 41664⟩
]
def art2846 : Article := ⟨2846,"105 CMR 155.006",art2846p0⟩

-- 105 CMR 155.007 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2847p0 : Array Rule := #[
  -- If the Department finds, after investigation, that any mandatory reporting individual, as defined in 105 CMR 155.003, had reasonable cause to believe that a patient or resident may have been abused, neglected or mistreated or had property misappropriated, and that such individual refused or failed to report such suspected case to the Department, the Department shall notify the Attorney General and the appropriate registration board of that finding.
  ⟨.permission, "after investigation", (.both (.fact "If the Department finds") (.fact "that any mandatory reporting individual, as defined in 105 CMR 155.003, had reasonable cause to believe that a patient or resident")), .no, "have been abused, neglected or mistreated or had property misappropriated, and that such individual refused or failed to report such suspected case to the Department, the Department shall notify the Attorney General and the appropriate registration board of that finding", [], (.fact "have been abused, neglected or mistreated or had property misappropriated, and that such individual refused or failed to report such suspected case to the Department, the Department shall notify the Attorney General and the appropriate registration board of that finding"), .review, 41665⟩,
  -- Such individual may be subject to disciplinary actions by such registration board and to a fine of up to $1,000.
  ⟨.permission, "Such individual", (.fact "subject to disciplinary actions by such registration board and to a fine of up to $1,000"), .no, "be", [], (.fact "be"), .review, 41666⟩
]
def art2847 : Article := ⟨2847,"105 CMR 155.007",art2847p0⟩

-- 105 CMR 155.008 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2848p0 : Array Rule := #[
  -- (A) Upon receipt of an oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000, the Department shall:
  ⟨.duty, "neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000, the Department", (.fact "Upon receipt of an oral or written report of suspected patient or resident abuse"), .no, "(A) Upon receipt of an oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000, the Department shall:", [], (.fact "(A) Upon receipt of an oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000, the Department shall:"), .review, 41667⟩,
  -- (1) immediately notify the Attorney General orally, or by electronic transmission or facsimile, of the receipt of said report;
  ⟨.statement, "", .yes, .no, "(1) immediately notify the Attorney General orally, or by electronic transmission or facsimile, of the receipt of said report;", [], (.fact "(1) immediately notify the Attorney General orally, or by electronic transmission or facsimile, of the receipt of said report;"), .nonoperative, 41668⟩,
  -- (2) conduct an investigation into the allegations contained in the report within 24 hours after receipt of the oral report if there is reasonable cause to believe that a patient’s or resident’s health or safety is in immediate danger from further abuse, neglect or mistreatment;
  ⟨.statement, "", .yes, .no, "(2) conduct an investigation into the allegations contained in the report within 24 hours after receipt of the oral report if there is reasonable cause to believe that a patient’s or resident’s health or safety is in immediate danger from further abuse, neglect or mistreatment;", [], (.fact "(2) conduct an investigation into the allegations contained in the report within 24 hours after receipt of the oral report if there is reasonable cause to believe that a patient’s or resident’s health or safety is in immediate danger from further abuse, neglect or mistreatment;"), .nonoperative, 41669⟩,
  -- (3) conduct an investigation into the allegations contained in the report within seven days after receipt of the written report in all other cases;
  ⟨.statement, "", .yes, .no, "(3) conduct an investigation into the allegations contained in the report within seven days after receipt of the written report in all other cases;", [], (.fact "(3) conduct an investigation into the allegations contained in the report within seven days after receipt of the written report in all other cases;"), .nonoperative, 41670⟩,
  -- (4) at the conclusion of the investigation, issue a written report containing the findings and recommendations of its investigation.
  ⟨.statement, "", .yes, .no, "(4) at the conclusion of the investigation, issue a written report containing the findings and recommendations of its investigation.", [], (.fact "(4) at the conclusion of the investigation, issue a written report containing the findings and recommendations of its investigation."), .nonoperative, 41671⟩,
  -- (B) The Department’s investigation into the allegations contained in any report it receives of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000 shall include, but not be limited to, the following:
  ⟨.duty, "The Department’s investigation into the allegations contained in any report it receives of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property made pursuant to 105 CMR 155.000", .yes, .no, "include but not be limited to, the following", [], (.fact "include but not be limited to, the following"), .review, 41672⟩,
  -- (1) a visit to the facility, home health agency, homemaker agency, or hospice program in question, or the residence of the patient involved in the report;
  ⟨.statement, "", .yes, .no, "(1) a visit to the facility, home health agency, homemaker agency, or hospice program in question, or the residence of the patient involved in the report;", [], (.fact "(1) a visit to the facility, home health agency, homemaker agency, or hospice program in question, or the residence of the patient involved in the report;"), .nonoperative, 41673⟩,
  -- (2) notifying the administrator of the facility, or the director of the home health agency, homemaker agency, or hospice program at the time of the on-site visit that the Department is investigating a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000, unless such notification would jeopardize patient or resident health or safety or the Department’s ability to conduct a complete and thorough investigation;
  ⟨.statement, "", .yes, .no, "(2) notifying the administrator of the facility, or the director of the home health agency, homemaker agency, or hospice program at the time of the on-site visit that the Department is investigating a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000, unless such notification would jeopardize patient or resident health or safety or the Department’s ability to conduct a complete and thorough investigation;", [], (.fact "(2) notifying the administrator of the facility, or the director of the home health agency, homemaker agency, or hospice program at the time of the on-site visit that the Department is investigating a case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property pursuant to 105 CMR 155.000, unless such notification would jeopardize patient or resident health or safety or the Department’s ability to conduct a complete and thorough investigation;"), .nonoperative, 41674⟩,
  -- (3) an attempt to interview the patient or resident who was allegedly abused, neglected, mistreated or had property misappropriated;
  ⟨.statement, "", .yes, .no, "(3) an attempt to interview the patient or resident who was allegedly abused, neglected, mistreated or had property misappropriated;", [], (.fact "(3) an attempt to interview the patient or resident who was allegedly abused, neglected, mistreated or had property misappropriated;"), .nonoperative, 41675⟩,
  -- (4) an evaluation and determination of the nature, extent and cause or causes of any injuries sustained by the patient or resident in question;
  ⟨.statement, "", .yes, .no, "(4) an evaluation and determination of the nature, extent and cause or causes of any injuries sustained by the patient or resident in question;", [], (.fact "(4) an evaluation and determination of the nature, extent and cause or causes of any injuries sustained by the patient or resident in question;"), .nonoperative, 41676⟩,
  -- (5) an attempt to identify and interview the person or persons accused of the alleged abuse, neglect, mistreatment or misappropriation of the property of the patient or resident in question;
  ⟨.statement, "", .yes, .no, "(5) an attempt to identify and interview the person or persons accused of the alleged abuse, neglect, mistreatment or misappropriation of the property of the patient or resident in question;", [], (.fact "(5) an attempt to identify and interview the person or persons accused of the alleged abuse, neglect, mistreatment or misappropriation of the property of the patient or resident in question;"), .nonoperative, 41677⟩,
  -- (6) an attempt to interview all witnesses to the event;
  ⟨.statement, "", .yes, .no, "(6) an attempt to interview all witnesses to the event;", [], (.fact "(6) an attempt to interview all witnesses to the event;"), .nonoperative, 41678⟩,
  -- (7) an evaluation of the environment in the facility named in the report and a determination of the risk of physical or psychological injury to any other residents in the facility;
  ⟨.statement, "", .yes, .no, "(7) an evaluation of the environment in the facility named in the report and a determination of the risk of physical or psychological injury to any other residents in the facility;", [], (.fact "(7) an evaluation of the environment in the facility named in the report and a determination of the risk of physical or psychological injury to any other residents in the facility;"), .nonoperative, 41679⟩,
  -- and (8) an evaluation of any and all other pertinent facts.
  ⟨.statement, "", .yes, .no, "and (8) an evaluation of any and all other pertinent facts.", [], (.fact "and (8) an evaluation of any and all other pertinent facts."), .nonoperative, 41680⟩,
  -- (C) If the Department has reasonable cause to believe that a patient or resident has died as a result of abuse, neglect or mistreatment, it shall immediately report such death to the Attorney General, the District Attorney for the county in which such death occurred, and the Medical Examiner for said county.
  ⟨.duty, "neglect or mistreatment, it", (.fact "If the Department has reasonable cause to believe that a patient or resident has died as a result of abuse"), .no, "immediately report such death to the Attorney General, the District Attorney for the county in which such death occurred, and the Medical Examiner for said county", [], (.fact "immediately report such death to the Attorney General, the District Attorney for the county in which such death occurred, and the Medical Examiner for said county"), .review, 41681⟩,
  -- (D) Issuance of the Department’s Written Report
  ⟨.statement, "", .yes, .no, "(D) Issuance of the Department’s Written Report", [], (.fact "(D) Issuance of the Department’s Written Report"), .nonoperative, 41682⟩,
  -- (1) At the conclusion of its investigation, the Department shall issue a written report of its findings and recommendations.
  ⟨.duty, "At the conclusion of its investigation, the Department", .yes, .no, "issue a written report of its findings and recommendations", [], (.fact "issue a written report of its findings and recommendations"), .review, 41683⟩,
  -- The report shall contain no identifying information relating to any patient or resident, reporting individual, or any other person whose right of privacy would be abridged by the disclosure.
  ⟨.duty, "The report", .yes, .no, "contain no identifying information relating to any patient or resident, reporting individual, or any other person whose right of privacy would be abridged by the disclosure", [], (.fact "contain no identifying information relating to any patient or resident, reporting individual, or any other person whose right of privacy would be abridged by the disclosure"), .review, 41684⟩,
  -- (2) The Department shall send a copy of its report to the following:
  ⟨.duty, "The Department", .yes, .no, "send a copy of its report to the following", [], (.fact "send a copy of its report to the following"), .review, 41685⟩,
  -- (a) The Attorney General; (b) The mandatory or nonmandatory reporter of the incident;
  ⟨.statement, "", .yes, .no, "(a) The Attorney General; (b) The mandatory or nonmandatory reporter of the incident;", [], (.fact "(a) The Attorney General; (b) The mandatory or nonmandatory reporter of the incident;"), .nonoperative, 41686⟩,
  -- (c) The facility, home health agency, homemaker agency or hospice program involved;
  ⟨.statement, "", .yes, .no, "(c) The facility, home health agency, homemaker agency or hospice program involved;", [], (.fact "(c) The facility, home health agency, homemaker agency or hospice program involved;"), .nonoperative, 41687⟩,
  -- and (d) The accused.
  ⟨.statement, "", .yes, .no, "and (d) The accused.", [], (.fact "and (d) The accused."), .nonoperative, 41688⟩
]
def art2848 : Article := ⟨2848,"105 CMR 155.008",art2848p0⟩

-- 105 CMR 155.009 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2849p0 : Array Rule := #[
  -- (A) Disclosure of Information while an Investigation is Pending.
  ⟨.statement, "", .yes, .no, "(A) Disclosure of Information while an Investigation is Pending.", [], (.fact "(A) Disclosure of Information while an Investigation is Pending."), .nonoperative, 41689⟩,
  -- Upon written request by any person, the Department shall provide the following information about a pending investigation into a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of property:
  ⟨.duty, "the Department", (.fact "Upon written request by any person"), .no, "provide the following information about a pending investigation into a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of property", [], (.fact "provide the following information about a pending investigation into a report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of property"), .review, 41690⟩,
  -- (1) the date on which Department staff visited the facility, home health agency, homemaker agency, hospice program or patient’s residence to conduct the investigation;
  ⟨.statement, "", .yes, .no, "(1) the date on which Department staff visited the facility, home health agency, homemaker agency, hospice program or patient’s residence to conduct the investigation;", [], (.fact "(1) the date on which Department staff visited the facility, home health agency, homemaker agency, hospice program or patient’s residence to conduct the investigation;"), .nonoperative, 41691⟩,
  -- (2) the estimated date on which the Department expects to complete its investigation and issue its written report;
  ⟨.statement, "", .yes, .no, "(2) the estimated date on which the Department expects to complete its investigation and issue its written report;", [], (.fact "(2) the estimated date on which the Department expects to complete its investigation and issue its written report;"), .nonoperative, 41692⟩,
  -- and (3) information about any actions taken by the Department or by the facility, home health agency, homemaker agency or hospice program to protect and ensure the health and safety of patients or residents.
  ⟨.statement, "", .yes, .no, "and (3) information about any actions taken by the Department or by the facility, home health agency, homemaker agency or hospice program to protect and ensure the health and safety of patients or residents.", [], (.fact "and (3) information about any actions taken by the Department or by the facility, home health agency, homemaker agency or hospice program to protect and ensure the health and safety of patients or residents."), .nonoperative, 41693⟩,
  -- (B) Confidentiality of Reports. (1) any oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property which is made to the Department pursuant to 105 CMR 155.000, or any contents thereof, shall be confidential.
  ⟨.duty, "Confidentiality of Reports. (1) any oral or written report of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property", (.fact "which is made to the Department pursuant to 105 CMR 155.000, or any contents thereof"), .no, "be confidential", [], (.fact "be confidential"), .review, 41694⟩,
  -- (2) the written report issued by the Department at the conclusion of its investigation shall be confidential and shall be made available only to those persons and entities listed in 105 CMR 155.008(D)(2), and the following:
  ⟨.duty, "the written report issued by the Department at the conclusion of its investigation", .yes, .no, "be confidential and shall be made available only to those persons and entities listed in 105 CMR 155.008(D)(2), and the following", [], (.both (.fact "be confidential") (.fact "be made available only to those persons and entities listed in 105 CMR 155.008(D)(2), and the following")), .review, 41695⟩,
  -- (a) the patient or resident in question, his or her legal representative, the appropriate professional board of registration or a social worker assigned to the patient’s or resident’s case, may, upon written request and approval of that request by the commissioner, receive a copy of the Department’s report.
  ⟨.permission, "the patient or resident in question, his or her legal representative, the appropriate professional board of registration or a social worker assigned to the patient’s or resident’s case", (.fact "upon written request and approval of that request by the commissioner"), .no, "receive a copy of the Department’s report", [], (.fact "receive a copy of the Department’s report"), .review, 41696⟩,
  -- (b) the report shall not be made available to any other persons unless the person obtains the written, informed consent of the patient or resident in question or the written approval of the commissioner or an order of a court of competent jurisdiction.
  ⟨.ban, "the report", .yes, (.fact "unless the person obtains the written, informed consent of the patient or resident in question or the written approval of the commissioner or an order of a court of competent jurisdiction"), "be made available to any other persons", [], (.fact "be made available to any other persons"), .review, 41697⟩,
  -- (3) Any and all notes, papers, documents or other investigative materials collected, prepared or compiled by Department staff during the course of its investigation into any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property shall be confidential and shall not be disclosed or otherwise made available to any person except duly authorized staff of the Department and the Attorney General.
  ⟨.duty, "Any and all notes, papers, documents or other investigative materials collected, prepared or compiled by Department staff during the course of its investigation into any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property", .yes, (.fact "except duly authorized staff of the Department and the Attorney General"), "be confidential and shall not be disclosed or otherwise made available to any person", [], (.fact "be confidential and shall not be disclosed or otherwise made available to any person"), .review, 41698⟩
]
def art2849 : Article := ⟨2849,"105 CMR 155.009",art2849p0⟩

-- 105 CMR 155.010 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2850p0 : Array Rule := #[
  -- (A) Each facility, home health agency, homemaker agency and hospice program shall develop and adopt, through an interdisciplinary team, written policies and procedures for preventing patient or resident abuse, neglect, mistreatment and misappropriation;
  ⟨.duty, "Each facility, home health agency, homemaker agency and hospice program", .yes, .no, "develop and adopt, through an interdisciplinary team, written policies and procedures for preventing patient or resident abuse, neglect, mistreatment and misappropriation", [], (.fact "develop and adopt, through an interdisciplinary team, written policies and procedures for preventing patient or resident abuse, neglect, mistreatment and misappropriation"), .review, 41699⟩,
  -- and reporting and responding to suspected cases of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property prior to submitting an application for a license.
  ⟨.statement, "", .yes, .no, "and reporting and responding to suspected cases of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property prior to submitting an application for a license.", [], (.fact "and reporting and responding to suspected cases of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property prior to submitting an application for a license."), .nonoperative, 41700⟩,
  -- Each facility, home health agency, homemaker agency and hospice program shall implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures.
  ⟨.duty, "Each facility, home health agency, homemaker agency and hospice program", .yes, .no, "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures", [], (.fact "implement, and review and revise through an interdisciplinary team as needed but not less than once a year, its written policies and procedures"), .review, 41701⟩,
  -- A facility, home health agency, homemakeragency and hospice program shall ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed.
  ⟨.duty, "A facility, home health agency, homemakeragency and hospice program", .yes, .no, "ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed", [], (.fact "ensure that all staff, including temporary staff and volunteers, are trained and determined to be competent as needed for their duties on the policies and procedures developed"), .review, 41702⟩,
  -- At a minimum, these written policies and procedures shall include provisions to meet the requirements of 105 CMR 155.010, and the following areas.
  ⟨.inclusion, "At a minimum, these written policies and procedures", .yes, .no, "provisions to meet the requirements of 105 CMR 155.010, and the following areas", [], (.fact "provisions to meet the requirements of 105 CMR 155.010, and the following areas"), .review, 41703⟩,
  -- (1) Screening; (2) Training; (3) Prevention;
  ⟨.statement, "", .yes, .no, "(1) Screening; (2) Training; (3) Prevention;", [], (.fact "(1) Screening; (2) Training; (3) Prevention;"), .nonoperative, 41704⟩,
  -- (4) Identification; (5) Investigation;
  ⟨.statement, "", .yes, .no, "(4) Identification; (5) Investigation;", [], (.fact "(4) Identification; (5) Investigation;"), .nonoperative, 41705⟩,
  -- (6) Protection; and (7) Reporting and Response.
  ⟨.statement, "", .yes, .no, "(6) Protection; and (7) Reporting and Response.", [], (.fact "(6) Protection; and (7) Reporting and Response."), .nonoperative, 41706⟩,
  -- (B) Responsibilities in Regard to Each Suspected Case.
  ⟨.statement, "", .yes, .no, "(B) Responsibilities in Regard to Each Suspected Case.", [], (.fact "(B) Responsibilities in Regard to Each Suspected Case."), .nonoperative, 41707⟩,
  -- In regard to each case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, each facility, home health agency, homemaker agency and hospice program shall:
  ⟨.duty, "In regard to each case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, each facility, home health agency, homemaker agency and hospice program", .yes, .no, "In regard to each case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, each facility, home health agency, homemaker agency and hospice program shall:", [], (.fact "In regard to each case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, each facility, home health agency, homemaker agency and hospice program shall:"), .review, 41708⟩,
  -- (1) report all such suspected cases to the Department in accordance with the procedures set forth in 105 CMR 155.004 and 155.005;
  ⟨.statement, "", .yes, .no, "(1) report all such suspected cases to the Department in accordance with the procedures set forth in 105 CMR 155.004 and 155.005;", [], (.fact "(1) report all such suspected cases to the Department in accordance with the procedures set forth in 105 CMR 155.004 and 155.005;"), .nonoperative, 41709⟩,
  -- (2) immediately begin to conduct its own internal investigation into the allegation, interview all witnesses, and obtain their written statements about the case;
  ⟨.statement, "", .yes, .no, "(2) immediately begin to conduct its own internal investigation into the allegation, interview all witnesses, and obtain their written statements about the case;", [], (.fact "(2) immediately begin to conduct its own internal investigation into the allegation, interview all witnesses, and obtain their written statements about the case;"), .nonoperative, 41710⟩,
  -- (3) immediately initiate steps to prevent further potential harm to patients or residents while the investigation is in progress;
  ⟨.statement, "", .yes, .no, "(3) immediately initiate steps to prevent further potential harm to patients or residents while the investigation is in progress;", [], (.fact "(3) immediately initiate steps to prevent further potential harm to patients or residents while the investigation is in progress;"), .nonoperative, 41711⟩,
  -- (4) make available to the Department all information which may be relevant to the Department’s investigation into such suspected cases;
  ⟨.permission, "make available to the Department all information", (.fact "which"), .no, "be relevant to the Department’s investigation into such suspected cases", [], (.fact "be relevant to the Department’s investigation into such suspected cases"), .review, 41712⟩,
  -- and (5) make all reasonable efforts to facilitate the Department’s attempts to interview any and all potential witnesses who may have information relevant to the Department’s investigation.
  ⟨.permission, "and (5) make all reasonable efforts to facilitate the Department’s attempts to interview any and all potential witnesses", (.fact "who"), .no, "have information relevant to the Department’s investigation", [], (.fact "have information relevant to the Department’s investigation"), .review, 41713⟩,
  -- (C) Responsibility to Review Harmful Incidents.
  ⟨.statement, "", .yes, .no, "(C) Responsibility to Review Harmful Incidents.", [], (.fact "(C) Responsibility to Review Harmful Incidents."), .nonoperative, 41714⟩,
  -- Each facility, home health agency, homemaker agency, or hospice program shall immediately review any situation or incident in which a patient or resident suffers physical or psychological injury or harm for any reason.
  ⟨.duty, "Each facility, home health agency, homemaker agency, or hospice program", .yes, .no, "immediately review any situation or incident in which a patient or resident suffers physical or psychological injury or harm for any reason", [], (.fact "immediately review any situation or incident in which a patient or resident suffers physical or psychological injury or harm for any reason"), .review, 41715⟩,
  -- (1) If said review reveals any reasonable basis for believing that patient or resident abuse, neglect or mistreatment caused, or in any way contributed to, that injury or harm, the facility, home health agency, homemaker agency or hospice program shall immediately report the matter to the Department as a case of suspected abuse, neglect or mistreatment in accordance with the procedures set forth in 105 CMR 155.004 and 155.005.
  ⟨.duty, "neglect or mistreatment caused, or in any way contributed to", (.both (.fact "If said review reveals any reasonable basis for believing that patient or resident abuse") (.fact "that injury or harm, the facility, home health agency, homemaker agency or hospice program")), .no, "immediately report the matter to the Department as a case of suspected abuse, neglect or mistreatment in accordance with the procedures set forth in 105 CMR 155.004 and 155.005", [], (.fact "immediately report the matter to the Department as a case of suspected abuse, neglect or mistreatment in accordance with the procedures set forth in 105 CMR 155.004 and 155.005"), .review, 41716⟩,
  -- (2) In all other cases, in regard to facilities only, the facility shall report the matter to the Department as an “incident seriously affecting the health or safety of patients or residents” in accordance with the requirements of 105 CMR 150.002(G).
  ⟨.duty, "In all other cases, in regard to facilities only, the facility", .yes, .no, "report the matter to the Department as an “incident seriously affecting the health or safety of patients or residents” in accordance with the requirements of 105 CMR 150.002(G)", [], (.fact "report the matter to the Department as an “incident seriously affecting the health or safety of patients or residents” in accordance with the requirements of 105 CMR 150.002(G)"), .review, 41717⟩,
  -- The Department shall review such “incident reports” and may in its discretion conduct an investigation to determine whether resident abuse, neglect or mistreatment had occurred.
  ⟨.duty, "The Department", .yes, .no, "review such “incident reports” and may in its discretion conduct an investigation to determine whether resident abuse, neglect or mistreatment had occurred", [], (.fact "review such “incident reports” and may in its discretion conduct an investigation to determine whether resident abuse, neglect or mistreatment had occurred"), .review, 41718⟩,
  -- (3) Whenever a patient or resident has suffered physical or psychological harm as a result of suspected abuse, neglect or mistreatment, a facility, home health agency, homemaker agency, or hospice program shall immediately take any and all protective and/or remedial actions that are reasonably necessary to prevent further harm to that patient or resident and all other patients and residents.
  ⟨.duty, "neglect or mistreatment, a facility, home health agency, homemaker agency, or hospice program", (.fact "Whenever a patient or resident has suffered physical or psychological harm as a result of suspected abuse"), .no, "immediately take any and all protective and/or remedial actions that are reasonably necessary to prevent further harm to that patient or resident and all other patients and residents", [], (.fact "immediately take any and all protective and/or remedial actions that are reasonably necessary to prevent further harm to that patient or resident and all other patients and residents"), .review, 41719⟩,
  -- Such protective and/or remedial action shall not be delayed solely because the Department has not completed its investigation.
  ⟨.ban, "Such protective and/or remedial action", .yes, .no, "be delayed solely because the Department has not completed its investigation", [], (.fact "be delayed solely because the Department has not completed its investigation"), .review, 41720⟩,
  -- (D) Responsibility to Provide Notice.
  ⟨.statement, "", .yes, .no, "(D) Responsibility to Provide Notice.", [], (.fact "(D) Responsibility to Provide Notice."), .nonoperative, 41721⟩,
  -- (1) Each facility shall post, in a conspicuous location on each floor, a notice informing the public of the patient and resident abuse statute, 105 CMR 155.000, and the procedures for reporting to the Department any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property.
  ⟨.duty, "Each facility", .yes, .no, "post, in a conspicuous location on each floor, a notice informing the public of the patient and resident abuse statute, 105 CMR 155.000, and the procedures for reporting to the Department any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property", [], (.fact "post, in a conspicuous location on each floor, a notice informing the public of the patient and resident abuse statute, 105 CMR 155.000, and the procedures for reporting to the Department any case of suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property"), .review, 41722⟩
]
def art2850p1 : Array Rule := #[
  -- The form, content and size of the notice shall be prescribed by the Department.
  ⟨.duty, "The form, content and size of the notice", .yes, .no, "be prescribed by the Department", [], (.fact "be prescribed by the Department"), .review, 41723⟩,
  -- (2) Each home health agency, homemaker agency, or hospice program shall post in the respective agencies’ offices a notice informing the public and staff of the patient abuse statute, 105 CMR 155.000 and the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property.
  ⟨.duty, "Each home health agency, homemaker agency, or hospice program", .yes, .no, "post in the respective agencies’ offices a notice informing the public and staff of the patient abuse statute, 105 CMR 155.000 and the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property", [], (.fact "post in the respective agencies’ offices a notice informing the public and staff of the patient abuse statute, 105 CMR 155.000 and the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property"), .review, 41724⟩,
  -- The form, content and size of the notice shall be prescribed by the Department.
  ⟨.duty, "The form, content and size of the notice", .yes, .no, "be prescribed by the Department", [], (.fact "be prescribed by the Department"), .review, 41725⟩,
  -- Such agencies shall also inform the patients they serve of the patient abuse statute,105 CMR 155.00 and of the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property.
  ⟨.duty, "Such agencies", .yes, .no, "also inform the patients they serve of the patient abuse statute,105 CMR 155.00 and of the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property", [], (.fact "also inform the patients they serve of the patient abuse statute,105 CMR 155.00 and of the procedures for reporting to the Department any case of suspected patient abuse, neglect, mistreatment or misappropriation of patient property"), .review, 41726⟩,
  -- (E) Responsibility to Contact Registry.
  ⟨.statement, "", .yes, .no, "(E) Responsibility to Contact Registry.", [], (.fact "(E) Responsibility to Contact Registry."), .nonoperative, 41727⟩,
  -- (1) All facilities, except rest homes, shall contact the Registry prior to hiring a nurse aide in order to determine whether the prospective employee has met the federal requirements for competency contained in 42 USC § 1396r and has been certified as a nurse aide for employment in a facility.
  ⟨.duty, "All facilities", .yes, (.fact "except rest homes"), "contact the Registry prior to hiring a nurse aide in order to determine whether the prospective employee has met the federal requirements for competency contained in 42 USC § 1396r and has been certified as a nurse aide for employment in a facility", [], (.fact "contact the Registry prior to hiring a nurse aide in order to determine whether the prospective employee has met the federal requirements for competency contained in 42 USC § 1396r and has been certified as a nurse aide for employment in a facility"), .review, 41728⟩,
  -- (2) All facilities shall contact the Registry prior to hiring any employee to ascertain if there is any sanction, finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against the prospective employee.
  ⟨.duty, "All facilities", (.fact "if there is any sanction, finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against the prospective employee"), .no, "contact the Registry prior to hiring any employee to ascertain", [], (.fact "contact the Registry prior to hiring any employee to ascertain"), .review, 41729⟩,
  -- (3) All home health agencies, homemaker agencies, and hospice programs shall contact the Registry prior to hiring an individual who will provide direct care to patients or have access to patients or their property to ascertain if there is any sanction, finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against the prospective employee.
  ⟨.duty, "All home health agencies, homemaker agencies, and hospice programs", (.fact "if there is any sanction, finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property against the prospective employee"), .no, "contact the Registry prior to hiring an individual who will provide direct care to patients or have access to patients or their property to ascertain", [], (.fact "contact the Registry prior to hiring an individual who will provide direct care to patients or have access to patients or their property to ascertain"), .review, 41730⟩,
  -- (4) Except as provided in 105 CMR 155.014(A)(2), no facility, home health agency, homemaker agency or hospice program shall hire or employ an individual whose name appears in the Registry with a finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, or, if a sanction was imposed upon that individual, such individual may not be hired or employed until the terms of such sanction have been fulfilled.
  ⟨.ban, "facility, home health agency, homemaker agency or hospice program", (.fact "if a sanction was imposed upon that individual, such individual may not be hired or employed until the terms of such sanction have been fulfilled"), (.fact "Except as provided in 105 CMR 155.014(A)(2)"), "hire or employ an individual whose name appears in the Registry with a finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, or", [], (.fact "hire or employ an individual whose name appears in the Registry with a finding or adjudicated finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, or"), .review, 41731⟩,
  -- Furthermore, no facility, home health agency, homemaker agency or hospice program shall hire or employ an individual if such individual has been found guilty of, or pleaded guilty or nolo contendere to, or admitted to sufficient facts to support a guilty finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property in a court of law.
  ⟨.duty, "Furthermore, no facility, home health agency, homemaker agency or hospice program", (.fact "if such individual has been found guilty of, or pleaded guilty or nolo contendere to, or admitted to sufficient facts to support a guilty finding of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property in a court of law"), .no, "hire or employ an individual", [], (.fact "hire or employ an individual"), .review, 41732⟩,
  -- (F) Provision of Training. Each facility, home health agency, homemaker agency and hospice program shall provide orientation and annual inservice training programs for all staff on patient and resident abuse, neglect, mistreatment, and misappropriation of patient or resident property.
  ⟨.duty, "Provision of Training. Each facility, home health agency, homemaker agency and hospice program", .yes, .no, "provide orientation and annual inservice training programs for all staff on patient and resident abuse, neglect, mistreatment, and misappropriation of patient or resident property", [], (.fact "provide orientation and annual inservice training programs for all staff on patient and resident abuse, neglect, mistreatment, and misappropriation of patient or resident property"), .review, 41733⟩,
  -- (1) All new employees shall receive orientation before they begin an assignment to care for a patient or resident.
  ⟨.duty, "All new employees", .yes, .no, "receive orientation before they begin an assignment to care for a patient or resident", [], (.fact "receive orientation before they begin an assignment to care for a patient or resident"), .review, 41734⟩,
  -- Such orientation shall include: (a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L, and 105 CMR 155.000;
  ⟨.inclusion, "Such orientation", .yes, .no, "(a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L, and 105 CMR 155.000", [], (.fact "(a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L, and 105 CMR 155.000"), .review, 41735⟩,
  -- (b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;
  ⟨.statement, "", .yes, .no, "(b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;", [], (.fact "(b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;"), .nonoperative, 41736⟩,
  -- and (c) close observation of new employees.
  ⟨.statement, "", .yes, .no, "and (c) close observation of new employees.", [], (.fact "and (c) close observation of new employees."), .nonoperative, 41737⟩,
  -- (2) Immediately after beginning employment and at least once a year thereafter, all personnel of facilities, and those personnel of home health agencies, homemaker agencies and hospice programs who provide services to patients, shall receive inservice training which shall include, but not be limited to, the following:
  ⟨.duty, "Immediately after beginning employment and at least once a year thereafter, all personnel of facilities, and those personnel of home health agencies, homemaker agencies and hospice programs", (.fact "who provide services to patients"), .no, "receive inservice training which shall include, but not be limited to, the following", [], (.fact "receive inservice training which shall include, but not be limited to, the following"), .review, 41738⟩,
  -- (a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L and 105 CMR 155.000;
  ⟨.statement, "", .yes, .no, "(a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L and 105 CMR 155.000;", [], (.fact "(a) provision of information about the requirements of M.G.L. c. 111, §§ 72F through 72L and 105 CMR 155.000;"), .nonoperative, 41739⟩,
  -- (b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;
  ⟨.statement, "", .yes, .no, "(b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;", [], (.fact "(b) instruction on the obligation to report suspected patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, and the reporting procedures as set forth in 105 CMR 155.000;"), .nonoperative, 41740⟩,
  -- (c) instruction in techniques for the management of patients or residents with difficult behavior problems;
  ⟨.statement, "", .yes, .no, "(c) instruction in techniques for the management of patients or residents with difficult behavior problems;", [], (.fact "(c) instruction in techniques for the management of patients or residents with difficult behavior problems;"), .nonoperative, 41741⟩,
  -- (d) identification of factors which contribute to or escalate patient or resident behavior which is threatening or assaultive;
  ⟨.statement, "", .yes, .no, "(d) identification of factors which contribute to or escalate patient or resident behavior which is threatening or assaultive;", [], (.fact "(d) identification of factors which contribute to or escalate patient or resident behavior which is threatening or assaultive;"), .nonoperative, 41742⟩,
  -- (e) assessment of personal responses to patient or resident behavior which is aggressive, threatening or assaultive;
  ⟨.statement, "", .yes, .no, "(e) assessment of personal responses to patient or resident behavior which is aggressive, threatening or assaultive;", [], (.fact "(e) assessment of personal responses to patient or resident behavior which is aggressive, threatening or assaultive;"), .nonoperative, 41743⟩,
  -- (f) identification and reinforcement of positive and adaptive employee and patient or resident coping behavior;
  ⟨.statement, "", .yes, .no, "(f) identification and reinforcement of positive and adaptive employee and patient or resident coping behavior;", [], (.fact "(f) identification and reinforcement of positive and adaptive employee and patient or resident coping behavior;"), .nonoperative, 41744⟩,
  -- (g) training in the use of intervention techniques, including verbal responses and safe, non-injurious physical control techniques, as therapeutic tools for threatening or assaultive patients or residents;
  ⟨.statement, "", .yes, .no, "(g) training in the use of intervention techniques, including verbal responses and safe, non-injurious physical control techniques, as therapeutic tools for threatening or assaultive patients or residents;", [], (.fact "(g) training in the use of intervention techniques, including verbal responses and safe, non-injurious physical control techniques, as therapeutic tools for threatening or assaultive patients or residents;"), .nonoperative, 41745⟩,
  -- and (h) interdisciplinary program and treatment planning for patients and residents, as appropriate.
  ⟨.statement, "", .yes, .no, "and (h) interdisciplinary program and treatment planning for patients and residents, as appropriate.", [], (.fact "and (h) interdisciplinary program and treatment planning for patients and residents, as appropriate."), .nonoperative, 41746⟩
]
def art2850p2 : Array Rule := #[
  -- (G) Adoption of Preventive Policies.
  ⟨.statement, "", .yes, .no, "(G) Adoption of Preventive Policies.", [], (.fact "(G) Adoption of Preventive Policies."), .nonoperative, 41747⟩,
  -- Each facility, home health agency, homemaker agency and hospice program shall adopt and implement preventive administrative, management and personnel policies and practices, including, but not limited to, the following:
  ⟨.duty, "Each facility, home health agency, homemaker agency and hospice program", .yes, .no, "adopt and implement preventive administrative, management and personnel policies and practices, including, but not limited to, the following", [], (.fact "adopt and implement preventive administrative, management and personnel policies and practices, including, but not limited to, the following"), .review, 41748⟩,
  -- (1) careful interviewing of employee applicants;
  ⟨.statement, "", .yes, .no, "(1) careful interviewing of employee applicants;", [], (.fact "(1) careful interviewing of employee applicants;"), .nonoperative, 41749⟩,
  -- (2) close examination of applicant references prior to hiring;
  ⟨.statement, "", .yes, .no, "(2) close examination of applicant references prior to hiring;", [], (.fact "(2) close examination of applicant references prior to hiring;"), .nonoperative, 41750⟩,
  -- (3) in accordance with applicable federal and state laws, obtaining all available criminal offender record information from the criminal history systems board on an applicant under final consideration for a position that involves the provision of direct personal care or treatment to patients or residents.
  ⟨.statement, "", .yes, .no, "(3) in accordance with applicable federal and state laws, obtaining all available criminal offender record information from the criminal history systems board on an applicant under final consideration for a position that involves the provision of direct personal care or treatment to patients or residents.", [], (.fact "(3) in accordance with applicable federal and state laws, obtaining all available criminal offender record information from the criminal history systems board on an applicant under final consideration for a position that involves the provision of direct personal care or treatment to patients or residents."), .nonoperative, 41751⟩,
  -- (4) cooperation with other facilities, home health agencies, homemaker agencies, and hospice programs in providing information to prospective employers about an employee’s competence, including the ability to handle patients or residents with difficult behavioral problems;
  ⟨.statement, "", .yes, .no, "(4) cooperation with other facilities, home health agencies, homemaker agencies, and hospice programs in providing information to prospective employers about an employee’s competence, including the ability to handle patients or residents with difficult behavioral problems;", [], (.fact "(4) cooperation with other facilities, home health agencies, homemaker agencies, and hospice programs in providing information to prospective employers about an employee’s competence, including the ability to handle patients or residents with difficult behavioral problems;"), .nonoperative, 41752⟩,
  -- (5) staff support programs; (6) development of patient or resident care plans which include approaches to dealing with patients or residents who may exhibit hostile behavior;
  ⟨.permission, "staff support programs; (6) development of patient or resident care plans", (.fact "which include approaches to dealing with patients or residents who"), .no, "exhibit hostile behavior", [], (.fact "exhibit hostile behavior"), .review, 41753⟩,
  -- and (7) provision of timely and relevant information to employees regarding patients or residents who are emotionally unstable or have difficult behavior problems, and approaches to be used in caring for them.
  ⟨.statement, "", .yes, .no, "and (7) provision of timely and relevant information to employees regarding patients or residents who are emotionally unstable or have difficult behavior problems, and approaches to be used in caring for them.", [], (.fact "and (7) provision of timely and relevant information to employees regarding patients or residents who are emotionally unstable or have difficult behavior problems, and approaches to be used in caring for them."), .nonoperative, 41754⟩
]
def art2850 : Article := ⟨2850,"105 CMR 155.010",(art2850p0 ++ (art2850p1 ++ art2850p2))⟩

-- 105 CMR 155.011 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2851p0 : Array Rule := #[
  -- (A) If, during its investigation, the Department finds violations of the provisions of 105 CMR 155.000, the Department shall prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the facility, home health agency, homemaker agency, or hospice program in question.
  ⟨.duty, "during its investigation, the Department finds violations of the provisions of 105 CMR 155.000, the Department", (.fact "If"), .no, "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the facility, home health agency, homemaker agency, or hospice program in question", [], (.fact "prepare a deficiency statement citing every violation observed, a copy of which shall be sent to the facility, home health agency, homemaker agency, or hospice program in question"), .review, 41755⟩,
  -- (B) Such facility, home health agency, homemaker agency, or hospice program shall submit to the Department a written plan of correction for each violation cited within ten days of receipt of the deficiency statement.
  ⟨.duty, "Such facility, home health agency, homemaker agency, or hospice program", .yes, .no, "submit to the Department a written plan of correction for each violation cited within ten days of receipt of the deficiency statement", [⟨"within ten days",.le,10,1,"day"⟩], (.both (.fact "submit to the Department a written plan of correction for each violation cited") (.quantity "elapsed | within ten days of receipt of the deficiency statement" ⟨"within ten days",.le,10,1,"day"⟩)), .review, 41756⟩,
  -- Every plan of correction shall set forth with respect to each deficiency cited the specific corrective steps to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 155.000 will be achieved.
  ⟨.duty, "Every plan of correction", .yes, .no, "set forth with respect to each deficiency cited the specific corrective steps to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 155.000 will be achieved", [], (.fact "set forth with respect to each deficiency cited the specific corrective steps to be taken, a timetable for such steps, and the date by which compliance with 105 CMR 155.000 will be achieved"), .review, 41757⟩,
  -- The dates given for the correction of the deficiencies shall ensure that compliance is achieved within a reasonable time period.
  ⟨.duty, "The dates given for the correction of the deficiencies", .yes, .no, "ensure that compliance is achieved within a reasonable time period", [], (.fact "ensure that compliance is achieved within a reasonable time period"), .draft, 41758⟩,
  -- The Department shall review the plan of correction and notify the facility, home health agency, homemaker agency or hospice program of either its acceptance or rejection of the plan of correction.
  ⟨.duty, "The Department", .yes, .no, "review the plan of correction and notify the facility, home health agency, homemaker agency or hospice program of either its acceptance or rejection of the plan of correction", [], (.fact "review the plan of correction and notify the facility, home health agency, homemaker agency or hospice program of either its acceptance or rejection of the plan of correction"), .review, 41759⟩,
  -- A plan which has been rejected must be amended and re-submitted within five days of receipt of the Department's notice.
  ⟨.duty, "A plan", (.fact "which has been rejected"), .no, "be amended and re-submitted within five days of receipt of the Department's notice", [⟨"within five days",.le,5,1,"day"⟩], (.fact "be amended and re-submitted within five days of receipt of the Department's notice"), .review, 41760⟩
]
def art2851 : Article := ⟨2851,"105 CMR 155.011",art2851p0⟩

-- 105 CMR 155.012 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2852p0 : Array Rule := #[
  -- or Resident Property (A) If the Department finds after investigation that a registered or licensed professional, as defined in 105 CMR 155.003, is responsible for patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, the Department shall notify the appropriate registration board of that finding.
  ⟨.duty, "or Resident Property (A) as defined in 105 CMR 155.003, is responsible for patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, the Department", (.fact "If the Department finds after investigation that a registered or licensed professional"), .no, "notify the appropriate registration board of that finding", [], (.fact "notify the appropriate registration board of that finding"), .review, 41761⟩,
  -- Such registered or licensed professionals may be subject to disciplinary actions by their applicable registration or licensing board.
  ⟨.permission, "Such registered or licensed professionals", (.fact "subject to disciplinary actions by their applicable registration or licensing board"), .no, "be", [], (.fact "be"), .review, 41762⟩,
  -- (B) If the Department finds after investigation that any entity or individual is responsible for patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, the Department shall notifythe AttorneyGeneral of that finding.
  ⟨.duty, "neglect, mistreatment or misappropriation of patient or resident property, the Department", (.fact "If the Department finds after investigation that any entity or individual is responsible for patient or resident abuse"), .no, "notifythe AttorneyGeneral of that finding", [], (.fact "notifythe AttorneyGeneral of that finding"), .review, 41763⟩,
  -- The Attorney General may recover a civil penalty of not more than $2,500 if a person abuses, neglects or mistreats a patient or resident or misappropriates patient or resident property.
  ⟨.permission, "The Attorney General", (.fact "if a person abuses, neglects or mistreats a patient or resident or misappropriates patient or resident property"), .no, "recover a civil penalty of not more than $2,500", [⟨"not more than $2,500",.le,2500,1,"dollar"⟩], (.fact "recover a civil penalty of not more than $2,500"), .review, 41764⟩,
  -- Any action brought by the Attorney General pursuant to 105 CMR 155.012 shall be exempt from the provisions of M.G.L. c. 231, § 60B.
  ⟨.duty, "Any action brought by the Attorney General pursuant to 105 CMR 155.012", .yes, .no, "be exempt from the provisions of M.G.L. c. 231, § 60B", [], (.fact "be exempt from the provisions of M.G.L. c. 231, § 60B"), .review, 41765⟩,
  -- The provisions of 105 CMR 155.012 shall not exclude any actions brought by the Attorney General or a private party pursuant to M.G.L. c. 93A, nor limit any recovery thereunder, or to any action by the Department pursuant to 105 CMR 155.000.
  ⟨.ban, "The provisions of 105 CMR 155.012", .yes, .no, "exclude any actions brought by the Attorney General or a private party pursuant to M.G.L. c. 93A, nor limit any recovery thereunder, or to any action by the Department pursuant to 105 CMR 155.000", [], (.fact "exclude any actions brought by the Attorney General or a private party pursuant to M.G.L. c. 93A, nor limit any recovery thereunder, or to any action by the Department pursuant to 105 CMR 155.000"), .review, 41766⟩
]
def art2852 : Article := ⟨2852,"105 CMR 155.012",art2852p0⟩

-- 105 CMR 155.013 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2853p0 : Array Rule := #[
  -- The provisions of 105 CMR 155.013 pertain only to those accused individuals who are nurse aides, home health aides and homemakers.
  ⟨.statement, "", .yes, .no, "The provisions of 105 CMR 155.013 pertain only to those accused individuals who are nurse aides, home health aides and homemakers.", [], (.fact "The provisions of 105 CMR 155.013 pertain only to those accused individuals who are nurse aides, home health aides and homemakers."), .nonoperative, 41767⟩,
  -- (A) Notification. If, following its investigation, the Department makes a finding that a nurse aide, home health aide or homemaker has abused, neglected, or mistreated a patient or resident or misappropriated patient or resident property, it must notify in writing:
  ⟨.duty, "Notification. following its investigation, the Department makes a finding", (.both (.fact "If") (.fact "that a nurse aide, home health aide or homemaker has abused, neglected, or mistreated a patient or resident or misappropriated patient or resident property, it")), .no, "notify in writing", [], (.fact "notify in writing"), .review, 41768⟩,
  -- (1) such nurse aide, home health aide or homemaker;
  ⟨.statement, "", .yes, .no, "(1) such nurse aide, home health aide or homemaker;", [], (.fact "(1) such nurse aide, home health aide or homemaker;"), .nonoperative, 41769⟩,
  -- and (2) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency, or hospice program that employed such nurse aide, home health aide or homemaker at the time the incident occurred.
  ⟨.statement, "", .yes, .no, "and (2) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency, or hospice program that employed such nurse aide, home health aide or homemaker at the time the incident occurred.", [], (.fact "and (2) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency, or hospice program that employed such nurse aide, home health aide or homemaker at the time the incident occurred."), .nonoperative, 41770⟩,
  -- (B) Timing of the Notice. The Department must notify the accused nurse aide, home health aide or homemaker in writing within ten business days of the completion of its report of its investigation.
  ⟨.duty, "Timing of the Notice. The Department", .yes, .no, "notify the accused nurse aide, home health aide or homemaker in writing within ten business days of the completion of its report of its investigation", [⟨"within ten business days",.le,10,1,"business day"⟩], (.fact "notify the accused nurse aide, home health aide or homemaker in writing within ten business days of the completion of its report of its investigation"), .review, 41771⟩,
  -- (C) Contents of the Notice. The notice must include the following:
  ⟨.duty, "Contents of the Notice. The notice", .yes, .no, "include the following", [], (.fact "include the following"), .review, 41772⟩,
  -- (1) the nature of the allegation(s);
  ⟨.statement, "", .yes, .no, "(1) the nature of the allegation(s);", [], (.fact "(1) the nature of the allegation(s);"), .nonoperative, 41773⟩,
  -- (2) the date and time of the occurrence, to the extent known to the Department;
  ⟨.statement, "", .yes, .no, "(2) the date and time of the occurrence, to the extent known to the Department;", [], (.fact "(2) the date and time of the occurrence, to the extent known to the Department;"), .nonoperative, 41774⟩,
  -- (3) the fact that such accused has the right to a hearing;
  ⟨.right, "the fact", (.fact "that such accused"), .no, "a hearing", [], (.fact "a hearing"), .review, 41775⟩,
  -- (4) the Department's intent to report the adjudicated finding to the Registry should the Department prevail at the hearing;
  ⟨.procedure, "the Department's intent to report the adjudicated finding to the Registry", .yes, .no, "the Department prevail at the hearing", [], (.fact "the Department prevail at the hearing"), .review, 41776⟩,
  -- (5) the fact that such accused has 30 days from the date of the notice to respond and request a hearing, and if he or she fails to do so, the Department will report its findings to the Registry;
  ⟨.procedure, "the fact", (.both (.fact "if he or she fails to do so") (.fact "that such accused has 30 days from the date of the notice to respond and request a hearing, and the Department")), .no, "its findings to the Registry", [], (.fact "its findings to the Registry"), .review, 41777⟩,
  -- (6) the consequences of waiving the right to a hearing;
  ⟨.statement, "", .yes, .no, "(6) the consequences of waiving the right to a hearing;", [], (.fact "(6) the consequences of waiving the right to a hearing;"), .nonoperative, 41778⟩,
  -- (7) the consequences of an adjudicated finding that the alleged patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property did occur;
  ⟨.statement, "", .yes, .no, "(7) the consequences of an adjudicated finding that the alleged patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property did occur;", [], (.fact "(7) the consequences of an adjudicated finding that the alleged patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property did occur;"), .nonoperative, 41779⟩,
  -- and (8) the fact that such accused has the right to be represented by an attorney at the individual's own expense.
  ⟨.right, "and (8) the fact", (.fact "that such accused"), .no, "be represented by an attorney at the individual's own expense", [], (.fact "be represented by an attorney at the individual's own expense"), .review, 41780⟩,
  -- (D) From the date of the Department’s notice to the accused nurse aide, home health aide or homemaker until the completion of the case, the Registry will note that a case against such accused is pending.
  ⟨.procedure, "From the date of the Department’s notice to the accused nurse aide, home health aide or homemaker until the completion of the case, the Registry", .yes, .no, "note that a case against such accused is pending", [], (.fact "note that a case against such accused is pending"), .review, 41781⟩,
  -- (E) Failure to Respond or Waiver of a Hearing.
  ⟨.statement, "", .yes, .no, "(E) Failure to Respond or Waiver of a Hearing.", [], (.fact "(E) Failure to Respond or Waiver of a Hearing."), .nonoperative, 41782⟩,
  -- If the accused nurse aide, home health aide or homemaker does not make a written request for a hearing to the Department within 30 days of the date of the Department's notice, it shall be considered a waiver of his or her right to a hearing.
  ⟨.construction, "home health aide or homemaker does not make a written request for a hearing to the Department within 30 days of the date of the Department's notice, it", (.fact "If the accused nurse aide"), .no, "be considered a waiver of his or her right to a hearing", [⟨"within 30 days",.le,30,1,"day"⟩], (.fact "be considered a waiver of his or her right to a hearing"), .review, 41783⟩,
  -- In that case, or in the case that such accused waives the right to a hearing in writing, the Department shall report its finding to the Registry as a final finding.
  ⟨.duty, "In", (.fact "that case, or in the case that such accused waives the right to a hearing in writing, the Department"), .no, "report its finding to the Registry as a final finding", [], (.fact "report its finding to the Registry as a final finding"), .review, 41784⟩
]
def art2853 : Article := ⟨2853,"105 CMR 155.013",art2853p0⟩

-- 105 CMR 155.014 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2854p0 : Array Rule := #[
  -- (A) Upon receipt of a request for a hearing from an accused nurse aide, home health aide or homemaker, the Department must complete the hearing within 120 days from the day it receives the request for a hearing.
  ⟨.duty, "home health aide or homemaker, the Department", (.fact "Upon receipt of a request for a hearing from an accused nurse aide"), .no, "complete the hearing within 120 days from the day it receives the request for a hearing", [⟨"within 120 days",.le,120,1,"day"⟩], (.both (.fact "complete the hearing") (.quantity "elapsed | within 120 days from the day it receives the request for a hearing" ⟨"within 120 days",.le,120,1,"day"⟩)), .review, 41785⟩,
  -- (B) The hearing shall be conducted pursuant to 801 CMR 1.02, The Standard Adjudicatory Rules of Practices and Procedures Informal/Fair Hearing Rules.
  ⟨.duty, "The hearing", .yes, .no, "be conducted pursuant to 801 CMR 1.02, The Standard Adjudicatory Rules of Practices and Procedures Informal/Fair Hearing Rules", [], (.fact "be conducted pursuant to 801 CMR 1.02, The Standard Adjudicatory Rules of Practices and Procedures Informal/Fair Hearing Rules"), .review, 41786⟩,
  -- (C) The Department must hold the hearing at a reasonable place and time convenient for such accused individual.
  ⟨.duty, "The Department", .yes, .no, "hold the hearing at a reasonable place and time convenient for such accused individual", [], (.fact "hold the hearing at a reasonable place and time convenient for such accused individual"), .review, 41787⟩,
  -- (D) A hearing officer shall not make a finding that such accused individual has neglected a patient or resident if the individual demonstrates that such neglect was caused by factors beyond the control of the individual.
  ⟨.ban, "A hearing officer", (.fact "if the individual demonstrates that such neglect was caused by factors beyond the control of the individual"), .no, "make a finding that such accused individual has neglected a patient or resident", [], (.fact "make a finding that such accused individual has neglected a patient or resident"), .review, 41788⟩,
  -- (E) After the adjudication of a case, the hearing officer shall transmit a copy of the decision to the accused nurse aide, home health aide or homemaker and to the Department.
  ⟨.duty, "the hearing officer", (.fact "After the adjudication of a case"), .no, "transmit a copy of the decision to the accused nurse aide, home health aide or homemaker and to the Department", [], (.fact "transmit a copy of the decision to the accused nurse aide, home health aide or homemaker and to the Department"), .review, 41789⟩,
  -- The Department shall then send a copy of the hearing officer’s decision to the following:
  ⟨.duty, "The Department", .yes, .no, "then send a copy of the hearing officer’s decision to the following", [], (.fact "then send a copy of the hearing officer’s decision to the following"), .review, 41790⟩,
  -- (1) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency or hospice program that employed such accused individual;
  ⟨.statement, "", .yes, .no, "(1) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency or hospice program that employed such accused individual;", [], (.fact "(1) the administrator of the facility in which the incident occurred, or the director of the home health agency, homemaker agency or hospice program that employed such accused individual;"), .nonoperative, 41791⟩,
  -- (2) if known to the Department, the administrator of the facility that currently employs such accused individual, if different from the facility in which the incident occurred;
  ⟨.statement, "", .yes, .no, "(2) if known to the Department, the administrator of the facility that currently employs such accused individual, if different from the facility in which the incident occurred;", [], (.fact "(2) if known to the Department, the administrator of the facility that currently employs such accused individual, if different from the facility in which the incident occurred;"), .nonoperative, 41792⟩,
  -- or the director of the home health agency, homemaker agency or hospice program that currently employs such accused, if different from that individual’s place of employment when the incident occurred;
  ⟨.statement, "", .yes, .no, "or the director of the home health agency, homemaker agency or hospice program that currently employs such accused, if different from that individual’s place of employment when the incident occurred;", [], (.fact "or the director of the home health agency, homemaker agency or hospice program that currently employs such accused, if different from that individual’s place of employment when the incident occurred;"), .nonoperative, 41793⟩,
  -- (3) the Attorney General; (4) the registry as defined in 105 CMR 155.003.
  ⟨.definition, "the Attorney General; (4) the registry", .yes, .no, "105 CMR 155.003", [], (.fact "105 CMR 155.003"), .review, 41794⟩,
  -- (F) If the decision rendered by the hearing officer is adverse to the accused nurse aide, home health aide or homemaker, the hearing officer shall also transmit to such individual a notice informing him or her of the right of appeal.
  ⟨.duty, "home health aide or homemaker, the hearing officer", (.fact "If the decision rendered by the hearing officer is adverse to the accused nurse aide"), .no, "also transmit to such individual a notice informing him or her of the right of appeal", [], (.fact "also transmit to such individual a notice informing him or her of the right of appeal"), .review, 41795⟩,
  -- Such appeal shall be made in accordance with the provisions of M.G.L. c. 30A.
  ⟨.duty, "Such appeal", .yes, .no, "be made in accordance with the provisions of M.G.L. c. 30A", [], (.fact "be made in accordance with the provisions of M.G.L. c. 30A"), .review, 41796⟩,
  -- (G) In a neglect case, where there has been a sanction imposed or a finding or adjudicated finding against a nurse aide, home health aide, or homemaker where such sanction or finding was placed on the Registry, such individual may, after one year from the date the sanction or finding was placed on the Registry, petition the Department for removal of the sanction or finding from the Registry.
  ⟨.permission, "In a neglect case, home health aide, or homemaker such individual", (.both (.fact "where there has been a sanction imposed or a finding or adjudicated finding against a nurse aide") (.fact "where such sanction or finding was placed on the Registry")), .no, "after one year from the date the sanction or finding was placed on the Registry, petition the Department for removal of the sanction or finding from the Registry", [], (.fact "after one year from the date the sanction or finding was placed on the Registry, petition the Department for removal of the sanction or finding from the Registry"), .review, 41797⟩,
  -- In order to remove the sanction or finding from the Registry, the Department must determine that the employment and personal history of the individual does not reflect a pattern of abusive behavior or neglect, and that the neglect involved in the original finding was a single occurrence.
  ⟨.duty, "In order to remove the sanction or finding from the Registry, the Department", .yes, .no, "determine that the employment and personal history of the individual does not reflect a pattern of abusive behavior or neglect, and that the neglect involved in the original finding was a single occurrence", [], (.fact "determine that the employment and personal history of the individual does not reflect a pattern of abusive behavior or neglect, and that the neglect involved in the original finding was a single occurrence"), .review, 41798⟩
]
def art2854 : Article := ⟨2854,"105 CMR 155.014",art2854p0⟩

-- 105 CMR 155.015 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2855p0 : Array Rule := #[
  -- of Patient or Resident Property by Nurse Aides, Home Health Aides, and Homemakers
  ⟨.statement, "", .yes, .no, "of Patient or Resident Property by Nurse Aides, Home Health Aides, and Homemakers", [], (.fact "of Patient or Resident Property by Nurse Aides, Home Health Aides, and Homemakers"), .nonoperative, 41799⟩,
  -- (A) Upon making a finding that a nurse aide, home health aide or homemaker abused, neglected, or mistreated a patient or resident, or misappropriated patient or resident property, the Department may, where appropriate, impose the following sanctions in lieu of an adjudicated finding pursuant to a hearing:
  ⟨.permission, "home health aide or homemaker abused, neglected, or mistreated a patient or resident, or misappropriated patient or resident property, the Department", (.both (.fact "Upon making a finding that a nurse aide") (.fact "where appropriate")), .no, "impose the following sanctions in lieu of an adjudicated finding pursuant to a hearing", [], (.fact "impose the following sanctions in lieu of an adjudicated finding pursuant to a hearing"), .review, 41800⟩,
  -- (1) Suspension. The Department may suspend the right of such individual to work as a nurse aide, home health aide or homemaker for such period of time as the Department shall determine.
  ⟨.permission, "Suspension. The Department", .yes, .no, "suspend the right of such individual to work as a nurse aide, home health aide or homemaker for such period of time as the Department shall determine", [], (.fact "suspend the right of such individual to work as a nurse aide, home health aide or homemaker for such period of time as the Department shall determine"), .review, 41801⟩,
  -- The terms of the suspension shall be contained in the Registry unless otherwise removed pursuant to 105 CMR 155.014(G).
  ⟨.duty, "The terms of the suspension", .yes, (.fact "unless otherwise removed pursuant to 105 CMR 155.014(G)"), "be contained in the Registry", [], (.fact "be contained in the Registry"), .review, 41802⟩,
  -- (2) Probation. The Department may impose a period of probation on the accused nurse aide, home health aide or homemaker during which time such individual shall undergo additional training or counseling or such other measures as determined by the Department to be necessary to avoid further incidents by the accused.
  ⟨.permission, "Probation. The Department", .yes, .no, "impose a period of probation on the accused nurse aide, home health aide or homemaker during which time such individual shall undergo additional training or counseling or such other measures as determined by the Department to be necessary to avoid further incidents by the accused", [], (.fact "impose a period of probation on the accused nurse aide, home health aide or homemaker during which time such individual shall undergo additional training or counseling or such other measures as determined by the Department to be necessary to avoid further incidents by the accused"), .review, 41803⟩,
  -- If, during the probationary period, such individual is working in a facility, or employed by a home health agency, homemaker agency or hospice program, such facility or agency shall make reports to the Department as to the progress of the individual in fulfilling the requirements for the probation period.
  ⟨.duty, "during the probationary period, such individual is working in a facility, or employed by a home health agency, homemaker agency or hospice program, such facility or agency", (.fact "If"), .no, "make reports to the Department as to the progress of the individual in fulfilling the requirements for the probation period", [], (.fact "make reports to the Department as to the progress of the individual in fulfilling the requirements for the probation period"), .review, 41804⟩,
  -- The terms of the probation shall be contained in the Registry unless otherwise removed pursuant to 105 CMR 155.014(G).
  ⟨.duty, "The terms of the probation", .yes, (.fact "unless otherwise removed pursuant to 105 CMR 155.014(G)"), "be contained in the Registry", [], (.fact "be contained in the Registry"), .review, 41805⟩,
  -- (3) Warning Letter. The Department may issue a warning letter to the accused nurse aide, home health aide or homemaker.
  ⟨.permission, "Warning Letter. The Department", .yes, .no, "issue a warning letter to the accused nurse aide, home health aide or homemaker", [], (.fact "issue a warning letter to the accused nurse aide, home health aide or homemaker"), .review, 41806⟩,
  -- The warning letter shall indicate that no other penalty will be imposed at the time, but should a subsequent allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property be made against such individual, the initial incident will be raised at any hearing of the subsequent incident.
  ⟨.duty, "The warning letter", .yes, .no, "indicate that no other penalty will be imposed at the time, but should a subsequent allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property be made against such individual, the initial incident will be raised at any hearing of the subsequent incident", [], (.fact "indicate that no other penalty will be imposed at the time, but should a subsequent allegation of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property be made against such individual, the initial incident will be raised at any hearing of the subsequent incident"), .review, 41807⟩,
  -- No record of the issuance of a warning letter shall be contained in the Registry unless there is a subsequent allegation of patient or Resident abuse, neglect, mistreatment or misappropriation of patient or resident property involving such individual.
  ⟨.ban, "record of the issuance of a warning letter", .yes, (.fact "unless there is a subsequent allegation of patient or Resident abuse, neglect, mistreatment or misappropriation of patient or resident property involving such individual"), "be contained in the Registry", [], (.fact "be contained in the Registry"), .review, 41808⟩,
  -- (B) By agreeing to the sanctions described in 105 CMR 155.015(A), an accused nurse aide, home health aide or homemaker waives the right to a hearing.
  ⟨.statement, "", .yes, .no, "(B) By agreeing to the sanctions described in 105 CMR 155.015(A), an accused nurse aide, home health aide or homemaker waives the right to a hearing.", [], (.fact "(B) By agreeing to the sanctions described in 105 CMR 155.015(A), an accused nurse aide, home health aide or homemaker waives the right to a hearing."), .nonoperative, 41809⟩,
  -- If the Department determines that such individual has violated the terms of the suspension or probation, the Department shall report such finding to the Registry as if it had been adjudicated.
  ⟨.duty, "the Department", (.both (.fact "If the Department determines that such individual has violated the terms of the suspension or probation") (.fact "if it had been adjudicated")), .no, "report such finding to the Registry as", [], (.fact "report such finding to the Registry as"), .review, 41810⟩
]
def art2855 : Article := ⟨2855,"105 CMR 155.015",art2855p0⟩

-- 105 CMR 155.016 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2856p0 : Array Rule := #[
  -- (A) The Department shall establish and maintain a registry of all individuals who have met the federal requirements for competency contained in 42 USC § 1396r and have been certified as nurse aides for employment in a facility.
  ⟨.duty, "The Department", .yes, .no, "establish and maintain a registry of all individuals who have met the federal requirements for competency contained in 42 USC § 1396r and have been certified as nurse aides for employment in a facility", [], (.fact "establish and maintain a registry of all individuals who have met the federal requirements for competency contained in 42 USC § 1396r and have been certified as nurse aides for employment in a facility"), .review, 41811⟩,
  -- (B) A facility, other than a rest home, must not hire or employ on a paid, unpaid, temporary or permanent basis, any individual working as a nurse aide for more than four months, unless that individual has completed training within 90 days in accordance with 105 CMR 156.100: Responsibilities of the Facility, and is listed in the Registry as having demonstrated competency in accordance with 105 CMR 155.016
  ⟨.ban, "A facility", .yes, (.either (.fact "other than a rest home") (.fact "unless that individual has completed training within 90 days in accordance with 105 CMR 156.100: Responsibilities of the Facility, and is listed in the Registry as having demonstrated competency in accordance with 105 CMR 155.016")), "hire or employ on a paid, unpaid, temporary or permanent basis, any individual working as a nurse aide for more than four months", [⟨"more than four months",.gt,4,1,"month"⟩, ⟨"within 90 days",.le,90,1,"day"⟩], (.fact "hire or employ on a paid, unpaid, temporary or permanent basis, any individual working as a nurse aide for more than four months"), .review, 41812⟩,
  -- (C) The Registry shall also contain the following:
  ⟨.duty, "The Registry", .yes, .no, "also contain the following", [], (.fact "also contain the following"), .review, 41813⟩,
  -- (1) specific, documented findings or adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property by nurse aides, home health aides and homemakers.
  ⟨.statement, "", .yes, .no, "(1) specific, documented findings or adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property by nurse aides, home health aides and homemakers.", [], (.fact "(1) specific, documented findings or adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property by nurse aides, home health aides and homemakers."), .nonoperative, 41814⟩,
  -- The documentation must include: (a) the name, address, telephone number and social security number of such individual;
  ⟨.duty, "The documentation", .yes, .no, "include: (a) the name, address, telephone number and social security number of such individual", [], (.fact "include: (a) the name, address, telephone number and social security number of such individual"), .review, 41815⟩,
  -- (b) the nature of the allegation and the record number identifying the documents on which the Department’s conclusion were based;
  ⟨.statement, "", .yes, .no, "(b) the nature of the allegation and the record number identifying the documents on which the Department’s conclusion were based;", [], (.fact "(b) the nature of the allegation and the record number identifying the documents on which the Department’s conclusion were based;"), .nonoperative, 41816⟩,
  -- and (c) the date of the hearing if such individual chose to have one, and its outcome.
  ⟨.statement, "", .yes, .no, "and (c) the date of the hearing if such individual chose to have one, and its outcome.", [], (.fact "and (c) the date of the hearing if such individual chose to have one, and its outcome."), .nonoperative, 41817⟩,
  -- (2) a brief statement by the accused nurse aide, home health aide or homemaker disputing the findings, if such individual chooses to provide such statement;
  ⟨.statement, "", .yes, .no, "(2) a brief statement by the accused nurse aide, home health aide or homemaker disputing the findings, if such individual chooses to provide such statement;", [], (.fact "(2) a brief statement by the accused nurse aide, home health aide or homemaker disputing the findings, if such individual chooses to provide such statement;"), .nonoperative, 41818⟩,
  -- (3) if the Department imposed any suspension or probationary period on the nurse aide, home health aide or homemaker, the dates for which such suspension or probation is in effect;
  ⟨.statement, "", .yes, .no, "(3) if the Department imposed any suspension or probationary period on the nurse aide, home health aide or homemaker, the dates for which such suspension or probation is in effect;", [], (.fact "(3) if the Department imposed any suspension or probationary period on the nurse aide, home health aide or homemaker, the dates for which such suspension or probation is in effect;"), .nonoperative, 41819⟩,
  -- and (4) if known to the Department, any guilty findings made against such individual by a court of law, or any guilty pleas, nolo contendere pleas, or admission to facts sufficient to support a guilty finding made in a court of law by such individual accused of patient or resident abuse, neglect, mistreatment, or misappropriation of patient or resident property.
  ⟨.statement, "", .yes, .no, "and (4) if known to the Department, any guilty findings made against such individual by a court of law, or any guilty pleas, nolo contendere pleas, or admission to facts sufficient to support a guilty finding made in a court of law by such individual accused of patient or resident abuse, neglect, mistreatment, or misappropriation of patient or resident property.", [], (.fact "and (4) if known to the Department, any guilty findings made against such individual by a court of law, or any guilty pleas, nolo contendere pleas, or admission to facts sufficient to support a guilty finding made in a court of law by such individual accused of patient or resident abuse, neglect, mistreatment, or misappropriation of patient or resident property."), .nonoperative, 41820⟩,
  -- (D) Disclosure of information on the Registry:
  ⟨.statement, "", .yes, .no, "(D) Disclosure of information on the Registry:", [], (.fact "(D) Disclosure of information on the Registry:"), .nonoperative, 41821⟩,
  -- (1) the Department must disclose information regarding findings and adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, other sanctions imposed against any nurse aide, home health aide or homemaker, as well as any information regarding guilty findings, guilty pleas, nolo contendere pleas or admitted to sufficient facts to support a guilty finding made by such individual in a court of law.
  ⟨.duty, "the Department", .yes, .no, "disclose information regarding findings and adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, other sanctions imposed against any nurse aide, home health aide or homemaker, as well as any information regarding guilty findings, guilty pleas, nolo contendere pleas or admitted to sufficient facts to support a guilty finding made by such individual in a court of law", [], (.fact "disclose information regarding findings and adjudicated findings of patient or resident abuse, neglect, mistreatment or misappropriation of patient or resident property, other sanctions imposed against any nurse aide, home health aide or homemaker, as well as any information regarding guilty findings, guilty pleas, nolo contendere pleas or admitted to sufficient facts to support a guilty finding made by such individual in a court of law"), .review, 41822⟩,
  -- (2) when disclosing such information regarding any nurse aide, home health aide or homemaker, the Department shall also disclose any statement made by such individual disputing the findings.
  ⟨.duty, "home health aide or homemaker, the Department", (.fact "when disclosing such information regarding any nurse aide"), .no, "also disclose any statement made by such individual disputing the findings", [], (.fact "also disclose any statement made by such individual disputing the findings"), .review, 41823⟩
]
def art2856 : Article := ⟨2856,"105 CMR 155.016",art2856p0⟩

-- 105 CMR 155.017 https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
def art2857p0 : Array Rule := #[
  -- The provisions of 105 CMR 155.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 155.000", .yes, .no, "The provisions of 105 CMR 155.000 are severable.", [], (.fact "The provisions of 105 CMR 155.000 are severable."), .review, 41824⟩,
  -- If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 41825⟩,
  -- REGULATORY AUTHORITY 105 CMR 155.000: M.G.L. c. 111, §§ 72F through 72L.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 155.000: M.G.L. c. 111, §§ 72F through 72L.", [], (.fact "REGULATORY AUTHORITY 105 CMR 155.000: M.G.L. c. 111, §§ 72F through 72L."), .nonoperative, 41826⟩
]
def art2857 : Article := ⟨2857,"105 CMR 155.017",art2857p0⟩

-- 105 CMR 156.010 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2858p0 : Array Rule := #[
  -- 105 CMR 156.000 applies to all long-term care facilities licensed pursuant to 105 CMR 153.000: Licensure Procedure and Suitability Requirements for Long-term Care Facilities that employ nurse aides, all nurse aides working in long-term care facilities, and all nurse aide training programs.
  ⟨.scope, "105 CMR 156.000", .yes, .no, "all long-term care facilities licensed pursuant to 105 CMR 153.000: Licensure Procedure and Suitability Requirements for Long-term Care Facilities that employ nurse aides, all nurse aides working in long-term care facilities, and all nurse aide training programs", [], (.fact "all long-term care facilities licensed pursuant to 105 CMR 153.000: Licensure Procedure and Suitability Requirements for Long-term Care Facilities that employ nurse aides, all nurse aides working in long-term care facilities, and all nurse aide training programs"), .review, 41827⟩
]
def art2858 : Article := ⟨2858,"105 CMR 156.010",art2858p0⟩

-- 105 CMR 156.020 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2859p0 : Array Rule := #[
  -- Commissioner. The Commissioner of Public Health or his or her designee.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Public Health or his or her designee", [], (.fact "The Commissioner of Public Health or his or her designee"), .review, 41828⟩,
  -- Contact Hour. 50 consecutive classroom minutes of instruction in accordance with 244 CMR 5.04(1): Amount.
  ⟨.statement, "", .yes, .no, "Contact Hour. 50 consecutive classroom minutes of instruction in accordance with 244 CMR 5.04(1): Amount.", [], (.fact "Contact Hour. 50 consecutive classroom minutes of instruction in accordance with 244 CMR 5.04(1): Amount."), .nonoperative, 41829⟩,
  -- Department. The Massachusetts Department of Public Health.
  ⟨.definition, "Department", .yes, .no, "The Massachusetts Department of Public Health", [], (.fact "The Massachusetts Department of Public Health"), .review, 41830⟩,
  -- Document of Completion. The form prescribed by the Department that records when an individual has successfully completed a nurse aide training course or equivalency evaluation.
  ⟨.definition, "Document of Completion", (.fact "when an individual has successfully completed a nurse aide training course or equivalency evaluation"), .no, "The form prescribed by the Department that records", [], (.fact "The form prescribed by the Department that records"), .review, 41831⟩,
  -- Long-term Care Facility or Facility.
  ⟨.statement, "", .yes, .no, "Long-term Care Facility or Facility.", [], (.fact "Long-term Care Facility or Facility."), .nonoperative, 41832⟩,
  -- A nursing home or rest home licensed pursuant to 105 CMR 150.000: Licensing of Long-term Care Facilities.
  ⟨.statement, "", .yes, .no, "A nursing home or rest home licensed pursuant to 105 CMR 150.000: Licensing of Long-term Care Facilities.", [], (.fact "A nursing home or rest home licensed pursuant to 105 CMR 150.000: Licensing of Long-term Care Facilities."), .nonoperative, 41833⟩,
  -- Minimum Standard Curriculum. The minimum requirements for a nurse aides training course as prescribed by the Department.
  ⟨.definition, "Minimum Standard Curriculum", .yes, .no, "The minimum requirements for a nurse aides training course as prescribed by the Department", [], (.fact "The minimum requirements for a nurse aides training course as prescribed by the Department"), .review, 41834⟩,
  -- Module. A single section of the minimum standard curriculum.
  ⟨.definition, "Module", .yes, .no, "A single section of the minimum standard curriculum", [], (.fact "A single section of the minimum standard curriculum"), .review, 41835⟩,
  -- Nurse Aide. Any individual who provides nursing care under the supervision of a nurse in a long-term care facility.
  ⟨.definition, "Nurse Aide", .yes, .no, "Any individual who provides nursing care under the supervision of a nurse in a long-term care facility", [], (.fact "Any individual who provides nursing care under the supervision of a nurse in a long-term care facility"), .review, 41836⟩,
  -- Nurse Aide includes permanent, temporary, full-time and part-time personnel employed by a long-term care facility and temporary agency personnel employed by a long-term care facility.
  ⟨.inclusion, "Nurse Aide", .yes, .no, "permanent, temporary, full-time and part-time personnel employed by a long-term care facility and temporary agency personnel employed by a long-term care facility", [], (.fact "permanent, temporary, full-time and part-time personnel employed by a long-term care facility and temporary agency personnel employed by a long-term care facility"), .review, 41837⟩,
  -- Nurse aide excludes individuals employed as responsible persons as defined in 105 CMR 150.001: Definitions, registered nurses, licensed practical nurses and volunteers.
  ⟨.statement, "", .yes, .no, "Nurse aide excludes individuals employed as responsible persons as defined in 105 CMR 150.001: Definitions, registered nurses, licensed practical nurses and volunteers.", [], (.fact "Nurse aide excludes individuals employed as responsible persons as defined in 105 CMR 150.001: Definitions, registered nurses, licensed practical nurses and volunteers."), .nonoperative, 41838⟩,
  -- (MA REG. # 1340, Dated 6-2-17) Nursing Care.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1340, Dated 6-2-17) Nursing Care.", [], (.fact "(MA REG. # 1340, Dated 6-2-17) Nursing Care."), .nonoperative, 41839⟩,
  -- Therapeutic or convalescent care provided by nurses or individuals assisting nurses in long-term care facilities.
  ⟨.statement, "", .yes, .no, "Therapeutic or convalescent care provided by nurses or individuals assisting nurses in long-term care facilities.", [], (.fact "Therapeutic or convalescent care provided by nurses or individuals assisting nurses in long-term care facilities."), .nonoperative, 41840⟩,
  -- Primary Instructor. An individual who meets the requirements of 105 CMR 156.220 who is responsible for providing the nurse aide training.
  ⟨.definition, "Primary Instructor", .yes, .no, "An individual who meets the requirements of 105 CMR 156.220 who is responsible for providing the nurse aide training", [], (.fact "An individual who meets the requirements of 105 CMR 156.220 who is responsible for providing the nurse aide training"), .review, 41841⟩,
  -- Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J.
  ⟨.statement, "", .yes, .no, "Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J.", [], (.fact "Registry. Nurse aide registry as established in accordance with M.G.L. c. 111, § 72J."), .nonoperative, 41842⟩,
  -- Training. Clinical and/or classroom instruction to deliver the minimum standard curriculum.
  ⟨.statement, "", .yes, .no, "Training. Clinical and/or classroom instruction to deliver the minimum standard curriculum.", [], (.fact "Training. Clinical and/or classroom instruction to deliver the minimum standard curriculum."), .nonoperative, 41843⟩,
  -- Training Provider. The organization or individual using a curriculum approved by the Department, providing the facilities for and maintaining the records of a nurse aides training course.
  ⟨.definition, "Training Provider", .yes, .no, "The organization or individual using a curriculum approved by the Department, providing the facilities for and maintaining the records of a nurse aides training course", [], (.fact "The organization or individual using a curriculum approved by the Department, providing the facilities for and maintaining the records of a nurse aides training course"), .review, 41844⟩,
  -- 155.100: Responsibilities of the Facility
  ⟨.statement, "", .yes, .no, "155.100: Responsibilities of the Facility", [], (.fact "155.100: Responsibilities of the Facility"), .nonoperative, 41845⟩,
  -- (A) Any long-term care facility that hires a nurse aide shall ensure the nurse aide completes the nurse aide training within 90 days of commencing employment unless:
  ⟨.duty, "Any long-term care facility", (.fact "that hires a nurse aide"), (.fact "unless"), "ensure the nurse aide completes the nurse aide training within 90 days of commencing employment", [⟨"within 90 days",.le,90,1,"day"⟩], (.both (.fact "ensure the nurse aide completes the nurse aide training") (.quantity "elapsed | within 90 days of commencing employment" ⟨"within 90 days",.le,90,1,"day"⟩)), .review, 41846⟩,
  -- (1) The facility verifies through the Registry, as established in accordance with M.G.L. c. 111, § 72J, the individual has a current certification as a nurse aide;
  ⟨.statement, "", .yes, .no, "(1) The facility verifies through the Registry, as established in accordance with M.G.L. c. 111, § 72J, the individual has a current certification as a nurse aide;", [], (.fact "(1) The facility verifies through the Registry, as established in accordance with M.G.L. c. 111, § 72J, the individual has a current certification as a nurse aide;"), .nonoperative, 41847⟩,
  -- or (2) The facility documents the individual is exempt from completing training as a nurse aide subsequent to beginning employment because:
  ⟨.exceptionRule, "or (2) The facility documents the individual", .yes, .no, "completing training as a nurse aide subsequent to beginning employment because", [], (.fact "completing training as a nurse aide subsequent to beginning employment because"), .review, 41848⟩,
  -- (a) The individual is currently certified as a nurse aide in another state, as verified through that state's nurse aide registry;
  ⟨.statement, "", .yes, .no, "(a) The individual is currently certified as a nurse aide in another state, as verified through that state's nurse aide registry;", [], (.fact "(a) The individual is currently certified as a nurse aide in another state, as verified through that state's nurse aide registry;"), .nonoperative, 41849⟩,
  -- (b) The individual has successfully completed a nurse aide training program in another state that has been approved by that state under 42 CFR 483.151;
  ⟨.statement, "", .yes, .no, "(b) The individual has successfully completed a nurse aide training program in another state that has been approved by that state under 42 CFR 483.151;", [], (.fact "(b) The individual has successfully completed a nurse aide training program in another state that has been approved by that state under 42 CFR 483.151;"), .nonoperative, 41850⟩,
  -- or (c) The individual has successfully completed a clinical course in an approved school of nursing, in accordance with 244 CMR 6.00: Approval of Nursing Education Programs and the General Conduct Thereof, which included hands on care skills as specified in the minimum standard curriculum.
  ⟨.statement, "", .yes, .no, "or (c) The individual has successfully completed a clinical course in an approved school of nursing, in accordance with 244 CMR 6.00: Approval of Nursing Education Programs and the General Conduct Thereof, which included hands on care skills as specified in the minimum standard curriculum.", [], (.fact "or (c) The individual has successfully completed a clinical course in an approved school of nursing, in accordance with 244 CMR 6.00: Approval of Nursing Education Programs and the General Conduct Thereof, which included hands on care skills as specified in the minimum standard curriculum."), .nonoperative, 41851⟩
]
def art2859p1 : Array Rule := #[
  -- (B) A long-term care facility shall not continue to employ any individual as a nurse aide for more than four months after commencing employment unless the facility verifies through the Registry that the individual has current certification as a nurse aide.
  ⟨.ban, "A long-term care facility", .yes, (.fact "unless the facility verifies through the Registry that the individual has current certification as a nurse aide"), "continue to employ any individual as a nurse aide for more than four months after commencing employment", [⟨"more than four months",.gt,4,1,"month"⟩], (.fact "continue to employ any individual as a nurse aide for more than four months after commencing employment"), .draft, 41852⟩,
  -- (C) A facility shall ensure that all nurse aides employed through temporary nursing agencies to provide care to the facility's residents meet the training and certification requirements pursuant to 105 CMR 156.100 through:
  ⟨.duty, "A facility", .yes, .no, "ensure that all nurse aides employed through temporary nursing agencies to provide care to the facility's residents meet the training and certification requirements pursuant to 105 CMR 156.100 through", [], (.fact "ensure that all nurse aides employed through temporary nursing agencies to provide care to the facility's residents meet the training and certification requirements pursuant to 105 CMR 156.100 through"), .review, 41853⟩,
  -- (1) a written agreement with the temporary nursing agency that the agency will provide only nurse aides trained in conformity with 105 CMR 156.100;
  ⟨.procedure, "a written agreement with the temporary nursing agency", (.fact "that the agency"), .no, "provide only nurse aides trained in conformity with 105 CMR 156.100", [], (.fact "provide only nurse aides trained in conformity with 105 CMR 156.100"), .review, 41854⟩,
  -- or (2) Verification by the facility prior to employment at the facility, that such nurse aides meet the training and certification requirements of 105 CMR 156.100.
  ⟨.statement, "", .yes, .no, "or (2) Verification by the facility prior to employment at the facility, that such nurse aides meet the training and certification requirements of 105 CMR 156.100.", [], (.fact "or (2) Verification by the facility prior to employment at the facility, that such nurse aides meet the training and certification requirements of 105 CMR 156.100."), .nonoperative, 41855⟩,
  -- (D) The facility shall ensure nurse aides perform only those tasks for which they have been trained and for which they have successfully demonstrated their ability to correctly perform these tasks.
  ⟨.duty, "The facility", .yes, .no, "ensure nurse aides perform only those tasks for which they have been trained and for which they have successfully demonstrated their ability to correctly perform these tasks", [], (.fact "ensure nurse aides perform only those tasks for which they have been trained and for which they have successfully demonstrated their ability to correctly perform these tasks"), .review, 41856⟩
]
def art2859 : Article := ⟨2859,"105 CMR 156.020",(art2859p0 ++ art2859p1)⟩

-- 105 CMR 156.100 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2860p0 : Array Rule := #[
  -- 156.110: Staffing Ratios
  ⟨.statement, "", .yes, .no, "156.110: Staffing Ratios", [], (.fact "156.110: Staffing Ratios"), .nonoperative, 41857⟩
]
def art2860 : Article := ⟨2860,"105 CMR 156.100",art2860p0⟩

-- 105 CMR 156.110 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2861p0 : Array Rule := #[
  -- Nurse aides participating in orientation and in classroom/clinical instruction pursuant to 105 CMR 156.000 may not be counted in the staffing ratios for ancillary personnel as prescribed in 105 CMR 150.007: Nursing Services.
  ⟨.ban, "Nurse aides participating in orientation and in classroom/clinical instruction pursuant to 105 CMR 156.000", .yes, .no, "be counted in the staffing ratios for ancillary personnel as prescribed in 105 CMR 150.007: Nursing Services", [], (.fact "be counted in the staffing ratios for ancillary personnel as prescribed in 105 CMR 150.007: Nursing Services"), .review, 41858⟩,
  -- Nurse aides who have been trained to perform some of the tasks required in the minimum standard curriculum and have successfully demonstrated their ability to perform these tasks may be counted in staffing ratios when they perform these tasks.
  ⟨.permission, "Nurse aides", (.both (.fact "when they perform these tasks") (.fact "who have been trained to perform some of the tasks required in the minimum standard curriculum and have successfully demonstrated their ability to perform these tasks")), .no, "be counted in staffing ratios", [], (.fact "be counted in staffing ratios"), .review, 41859⟩,
  -- 155.120: Nurse Aides Required to Take Training Course
  ⟨.statement, "", .yes, .no, "155.120: Nurse Aides Required to Take Training Course", [], (.fact "155.120: Nurse Aides Required to Take Training Course"), .nonoperative, 41860⟩,
  -- (A) The long-term care facility must ensure that a nurse aide providing care at the facility are trained in accordance with 105 CMR 156.100.
  ⟨.duty, "The long-term care facility", .yes, .no, "ensure that a nurse aide providing care at the facility are trained in accordance with 105 CMR 156.100", [], (.fact "ensure that a nurse aide providing care at the facility are trained in accordance with 105 CMR 156.100"), .review, 41861⟩,
  -- (B) An individual whose certification as a nurse aide has lapsed, and who has not been employed by either a long-term care facility or a temporary nursing agency as a nurse aide or licensed nurse at a long-term care facility at some point in the two years prior to re-commencing employment as a nurse aide shall be considered a new employee, and is required to repeat training and obtain certification as a nurse aide in accordance with 105 CMR 156.100.
  ⟨.construction, "An individual", (.fact "whose certification as a nurse aide has lapsed, and who has not been employed by either a long-term care facility or a temporary nursing agency as a nurse aide or licensed nurse at a long-term care facility at some point in the two years prior to re-commencing employment as a nurse aide"), .no, "be considered a new employee, and is required to repeat training and obtain certification as a nurse aide in accordance with 105 CMR 156.100", [], (.fact "be considered a new employee, and is required to repeat training and obtain certification as a nurse aide in accordance with 105 CMR 156.100"), .review, 41862⟩
]
def art2861 : Article := ⟨2861,"105 CMR 156.110",art2861p0⟩

-- 105 CMR 156.120 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2862p0 : Array Rule := #[
  -- 156.200: Approval of Training Providers 156.210: Responsibilities of Training Providers 156.220: Qualifications of the Primary Instructor 156.230: Responsibilities of the Primary Instructor 156.300: Minimum Curriculum Standards 156.310: Approval of Curriculum 156.400: Documentation of Completed Training 156.500: Competency Evaluation 156.600: Severability
  ⟨.statement, "", .yes, .no, "156.200: Approval of Training Providers 156.210: Responsibilities of Training Providers 156.220: Qualifications of the Primary Instructor 156.230: Responsibilities of the Primary Instructor 156.300: Minimum Curriculum Standards 156.310: Approval of Curriculum 156.400: Documentation of Completed Training 156.500: Competency Evaluation 156.600: Severability", [], (.fact "156.200: Approval of Training Providers 156.210: Responsibilities of Training Providers 156.220: Qualifications of the Primary Instructor 156.230: Responsibilities of the Primary Instructor 156.300: Minimum Curriculum Standards 156.310: Approval of Curriculum 156.400: Documentation of Completed Training 156.500: Competency Evaluation 156.600: Severability"), .nonoperative, 41863⟩
]
def art2862 : Article := ⟨2862,"105 CMR 156.120",art2862p0⟩

-- 105 CMR 156.200 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2863p0 : Array Rule := #[
  -- (A) A training provider shall not offer nurse aide training, or advertise that it provides nurse aides' training, without current approval from the Department to operate a nurse aide training program.
  ⟨.ban, "A training provider", .yes, .no, "offer nurse aide training, or advertise that it provides nurse aides' training, without current approval from the Department to operate a nurse aide training program", [], (.fact "offer nurse aide training, or advertise that it provides nurse aides' training, without current approval from the Department to operate a nurse aide training program"), .review, 41864⟩,
  -- (B) Applications for approval as a nurse aide training provider shall be made to the Department in the format prescribed by the Department, and submitted at least 60 days prior to the proposed commencement of training.
  ⟨.duty, "Applications for approval as a nurse aide training provider", .yes, .no, "be made to the Department in the format prescribed by the Department, and submitted at least 60 days prior to the proposed commencement of training", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "be made to the Department in the format prescribed by the Department, and submitted at least 60 days prior to the proposed commencement of training"), .review, 41865⟩,
  -- (C) A nurse aide training program operated by a vocational high school, a community college, or any other training entity shall obtain all necessary approvals from other appropriate regulatory agencies, in addition to approval from the Department, prior to offering nurse aide training or advertising itself as a nurse aide training provider.
  ⟨.duty, "A nurse aide training program operated by a vocational high school, a community college, or any other training entity", .yes, .no, "obtain all necessary approvals from other appropriate regulatory agencies, in addition to approval from the Department, prior to offering nurse aide training or advertising itself as a nurse aide training provider", [], (.fact "obtain all necessary approvals from other appropriate regulatory agencies, in addition to approval from the Department, prior to offering nurse aide training or advertising itself as a nurse aide training provider"), .review, 41866⟩,
  -- (D) Upon a determination by the Department that an application for approval to operate a nurse aide training program is complete, and the applicant is in compliance with the requirements for training providers, the Department shall issue its approval to the applicant to operate as a nurse aide training provider for a period of not more than two years.
  ⟨.duty, "and the applicant is in compliance with the requirements for training providers, the Department", (.fact "Upon a determination by the Department that an application for approval to operate a nurse aide training program is complete"), .no, "issue its approval to the applicant to operate as a nurse aide training provider for a period of not more than two years", [⟨"not more than two years",.le,2,1,"year"⟩], (.fact "issue its approval to the applicant to operate as a nurse aide training provider for a period of not more than two years"), .review, 41867⟩,
  -- (E) A nurse aide training provider must notify the Department at least 30 days in advance of any substantive changes to its program, and obtain approval from the Department prior to initiating a new training course.
  ⟨.duty, "A nurse aide training provider", .yes, .no, "notify the Department at least 30 days in advance of any substantive changes to its program, and obtain approval from the Department prior to initiating a new training course", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.both (.fact "notify the Department at least 30 days in advance of any substantive changes to its program,") (.fact "obtain approval from the Department prior to initiating a new training course")), .review, 41868⟩,
  -- (F) A nurse aide training provider must file an application for renewal of approval as a training provider in the format specified by the Department at least 60 days prior to the expiration of its current approval period.
  ⟨.duty, "A nurse aide training provider", .yes, .no, "file an application for renewal of approval as a training provider in the format specified by the Department at least 60 days prior to the expiration of its current approval period", [⟨"at least 60 days",.ge,60,1,"day"⟩], (.fact "file an application for renewal of approval as a training provider in the format specified by the Department at least 60 days prior to the expiration of its current approval period"), .review, 41869⟩,
  -- (G) An applicant approved or re-approved as a nurse aide training provider for two years must submit documentation updating its status as a training provider in the format prescribed by the Department one year after receiving approval or re-approval as a training provider.
  ⟨.duty, "An applicant approved or re-approved as a nurse aide training provider for two years", .yes, .no, "submit documentation updating its status as a training provider in the format prescribed by the Department one year after receiving approval or re-approval as a training provider", [], (.fact "submit documentation updating its status as a training provider in the format prescribed by the Department one year after receiving approval or re-approval as a training provider"), .review, 41870⟩,
  -- (H) The Department may withdraw its approval of a nurse aide training provider that fails to comply with the requirements for nurse aide training programs in 105 CMR 156.000 or at 42 CFR 483;
  ⟨.permission, "The Department", .yes, .no, "withdraw its approval of a nurse aide training provider that fails to comply with the requirements for nurse aide training programs in 105 CMR 156.000 or at 42 CFR 483", [], (.fact "withdraw its approval of a nurse aide training provider that fails to comply with the requirements for nurse aide training programs in 105 CMR 156.000 or at 42 CFR 483"), .review, 41871⟩,
  -- and must withdraw its approval of a nurse aide training provider under the conditions specified in 42 CFR 483.151.
  ⟨.duty, "and", .yes, .no, "withdraw its approval of a nurse aide training provider under the conditions specified in 42 CFR 483.151", [], (.fact "withdraw its approval of a nurse aide training provider under the conditions specified in 42 CFR 483.151"), .review, 41872⟩,
  -- In the event of withdrawal of approval by the Department, students who have started training with a training provider for which approval has been withdrawn will be allowed to complete the course.
  ⟨.procedure, "In the event of withdrawal of approval by the Department, students", (.fact "who have started training with a training provider for which approval has been withdrawn"), .no, "be allowed to complete the course", [], (.fact "be allowed to complete the course"), .review, 41873⟩
]
def art2863 : Article := ⟨2863,"105 CMR 156.200",art2863p0⟩

-- 105 CMR 156.210 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2864p0 : Array Rule := #[
  -- (A) Nurse aides training providers shall:
  ⟨.duty, "Nurse aides training providers", .yes, .no, "(A) Nurse aides training providers shall:", [], (.fact "(A) Nurse aides training providers shall:"), .review, 41874⟩,
  -- (1) employ, or have written arrangements with, a primary instructor who meets the qualifications specified in 105 CMR 156.210;
  ⟨.statement, "", .yes, .no, "(1) employ, or have written arrangements with, a primary instructor who meets the qualifications specified in 105 CMR 156.210;", [], (.fact "(1) employ, or have written arrangements with, a primary instructor who meets the qualifications specified in 105 CMR 156.210;"), .nonoperative, 41875⟩,
  -- (2) provide, or have written arrangements to provide, appropriate facilities for classroom instruction and for clinical instruction in a level II or III long-term care facility;
  ⟨.statement, "", .yes, .no, "(2) provide, or have written arrangements to provide, appropriate facilities for classroom instruction and for clinical instruction in a level II or III long-term care facility;", [], (.fact "(2) provide, or have written arrangements to provide, appropriate facilities for classroom instruction and for clinical instruction in a level II or III long-term care facility;"), .nonoperative, 41876⟩,
  -- (3) offer a curriculum that has been approved by the Department;
  ⟨.statement, "", .yes, .no, "(3) offer a curriculum that has been approved by the Department;", [], (.fact "(3) offer a curriculum that has been approved by the Department;"), .nonoperative, 41877⟩,
  -- and (4) ensure that appropriate equipment is available for training in accordance with guidelines issued by the Department.
  ⟨.statement, "", .yes, .no, "and (4) ensure that appropriate equipment is available for training in accordance with guidelines issued by the Department.", [], (.fact "and (4) ensure that appropriate equipment is available for training in accordance with guidelines issued by the Department."), .nonoperative, 41878⟩,
  -- (B) Examples of training providers include but are not limited tovocational high schools, community colleges, long-term care facilities, and temporary nursing agencies.
  ⟨.inclusion, "Examples of training providers", .yes, .no, "but are not limited tovocational high schools, community colleges, long-term care facilities, and temporary nursing agencies", [], (.fact "but are not limited tovocational high schools, community colleges, long-term care facilities, and temporary nursing agencies"), .review, 41879⟩,
  -- (C) The training provider shall submit a curriculum proposal for approval by the Department as specified in 105 CMR 156.310.
  ⟨.duty, "The training provider", .yes, .no, "submit a curriculum proposal for approval by the Department as specified in 105 CMR 156.310", [], (.fact "submit a curriculum proposal for approval by the Department as specified in 105 CMR 156.310"), .review, 41880⟩,
  -- (D) The training provider shall maintain the following documentation for each course offered and shall make it available for inspection by the Department upon request:
  ⟨.duty, "The training provider", (.fact "upon request"), .no, "maintain the following documentation for each course offered and shall make it available for inspection by the Department", [], (.both (.fact "maintain the following documentation for each course offered") (.fact "make it available for inspection by the Department")), .review, 41881⟩,
  -- (1) curriculum outline and record of dates on which courses were taught;
  ⟨.statement, "", .yes, .no, "(1) curriculum outline and record of dates on which courses were taught;", [], (.fact "(1) curriculum outline and record of dates on which courses were taught;"), .nonoperative, 41882⟩,
  -- (2) notification of approval by the Department;
  ⟨.statement, "", .yes, .no, "(2) notification of approval by the Department;", [], (.fact "(2) notification of approval by the Department;"), .nonoperative, 41883⟩,
  -- (3) daily attendance roster; (4) name and resume of each instructor showing he or she meets the requirements specified in 105 CMR 156.220;
  ⟨.statement, "", .yes, .no, "(3) daily attendance roster; (4) name and resume of each instructor showing he or she meets the requirements specified in 105 CMR 156.220;", [], (.fact "(3) daily attendance roster; (4) name and resume of each instructor showing he or she meets the requirements specified in 105 CMR 156.220;"), .nonoperative, 41884⟩,
  -- (5) copies of all documents of completion issued by the training provider;
  ⟨.statement, "", .yes, .no, "(5) copies of all documents of completion issued by the training provider;", [], (.fact "(5) copies of all documents of completion issued by the training provider;"), .nonoperative, 41885⟩,
  -- and (6) copies of all evaluation forms completed by the training provider.
  ⟨.statement, "", .yes, .no, "and (6) copies of all evaluation forms completed by the training provider.", [], (.fact "and (6) copies of all evaluation forms completed by the training provider."), .nonoperative, 41886⟩
]
def art2864 : Article := ⟨2864,"105 CMR 156.210",art2864p0⟩

-- 105 CMR 156.220 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2865p0 : Array Rule := #[
  -- (A) Primary instructors for nurse aides training courses must:
  ⟨.duty, "Primary instructors for nurse aides training courses", .yes, .no, "(A) Primary instructors for nurse aides training courses must:", [], (.fact "(A) Primary instructors for nurse aides training courses must:"), .review, 41887⟩,
  -- (1) Be a registered nurse with current licensure with at least two years' nursing experience, one of which must have been in a level II or level III long-term care facility;
  ⟨.duty, "Be a registered nurse with current licensure with at least two years' nursing experience, one of", (.fact "which"), .no, "have been in a level II or level III long-term care facility", [⟨"at least two years",.ge,2,1,"year"⟩], (.fact "have been in a level II or level III long-term care facility"), .review, 41888⟩,
  -- and (2) Be able to effectively train students as demonstrated:
  ⟨.statement, "", .yes, .no, "and (2) Be able to effectively train students as demonstrated:", [], (.fact "and (2) Be able to effectively train students as demonstrated:"), .nonoperative, 41889⟩,
  -- (a) at least one year's experience in lesson planning, lesson delivery, student evaluation and remediation in a health care setting as an in-service coordinator, staff educator, or other health personnel instructor;
  ⟨.statement, "", .yes, .no, "(a) at least one year's experience in lesson planning, lesson delivery, student evaluation and remediation in a health care setting as an in-service coordinator, staff educator, or other health personnel instructor;", [⟨"at least one year",.ge,1,1,"year"⟩], (.fact "(a) at least one year's experience in lesson planning, lesson delivery, student evaluation and remediation in a health care setting as an in-service coordinator, staff educator, or other health personnel instructor;"), .nonoperative, 41890⟩,
  -- or the equivalent of 24 contact hours in programs that meet continuing education standards currently set forth in 244 CMR 5.00: Continuing Education and that provide instruction in curriculum development, use of teaching strategies for adult learners and student evaluation;
  ⟨.statement, "", .yes, .no, "or the equivalent of 24 contact hours in programs that meet continuing education standards currently set forth in 244 CMR 5.00: Continuing Education and that provide instruction in curriculum development, use of teaching strategies for adult learners and student evaluation;", [], (.fact "or the equivalent of 24 contact hours in programs that meet continuing education standards currently set forth in 244 CMR 5.00: Continuing Education and that provide instruction in curriculum development, use of teaching strategies for adult learners and student evaluation;"), .nonoperative, 41891⟩,
  -- or (b) Meet all of the following qualifications: 1.
  ⟨.statement, "", .yes, .no, "or (b) Meet all of the following qualifications: 1.", [], (.fact "or (b) Meet all of the following qualifications: 1."), .nonoperative, 41892⟩,
  -- A written agreement for consultation with a registered nurse who has the qualifications set forth in 105 CMR 156.220(A)(1) and (2);
  ⟨.statement, "", .yes, .no, "A written agreement for consultation with a registered nurse who has the qualifications set forth in 105 CMR 156.220(A)(1) and (2);", [], (.fact "A written agreement for consultation with a registered nurse who has the qualifications set forth in 105 CMR 156.220(A)(1) and (2);"), .nonoperative, 41893⟩,
  -- 2. Obtain such consultation prior to each course, midway through the course and at the end of the course prior to final evaluation.
  ⟨.statement, "", .yes, .no, "2. Obtain such consultation prior to each course, midway through the course and at the end of the course prior to final evaluation.", [], (.fact "2. Obtain such consultation prior to each course, midway through the course and at the end of the course prior to final evaluation."), .nonoperative, 41894⟩,
  -- This consultation shall include lesson plans, teaching strategies, resource materials, evaluation procedures, and remediation methods;
  ⟨.inclusion, "This consultation", .yes, .no, "lesson plans, teaching strategies, resource materials, evaluation procedures, and remediation methods", [], (.fact "lesson plans, teaching strategies, resource materials, evaluation procedures, and remediation methods"), .review, 41895⟩,
  -- 3. Document the dates and recommendation of the consultations;
  ⟨.statement, "", .yes, .no, "3. Document the dates and recommendation of the consultations;", [], (.fact "3. Document the dates and recommendation of the consultations;"), .nonoperative, 41896⟩,
  -- and 4. Attend program(s) that meets continuing education standards set forth in 244 CMR 5.00: Continuing Education consisting of not less than 24 contact hours of adult education within the first year as instructor.
  ⟨.statement, "", .yes, .no, "and 4. Attend program(s) that meets continuing education standards set forth in 244 CMR 5.00: Continuing Education consisting of not less than 24 contact hours of adult education within the first year as instructor.", [], (.fact "and 4. Attend program(s) that meets continuing education standards set forth in 244 CMR 5.00: Continuing Education consisting of not less than 24 contact hours of adult education within the first year as instructor."), .nonoperative, 41897⟩,
  -- (3) The Commissioner may waive the qualifications of the instructor imposed by 105 CMR 156.210(A)(2) upon finding that:
  ⟨.permission, "The Commissioner", (.fact "upon finding that"), .no, "waive the qualifications of the instructor imposed by 105 CMR 156.210(A)(2)", [], (.fact "waive the qualifications of the instructor imposed by 105 CMR 156.210(A)(2)"), .review, 41898⟩,
  -- (a) The proposed instructor has obtained sufficient experience in the care of long-term care residents and teaching adults how to provide such health care to ensure that he or she may train nurse aides to perform the objectives outlined in the minimum standard curriculum described in 105 CMR 156.000;
  ⟨.permission, "The proposed instructor has obtained sufficient experience in the care of long-term care residents and teaching adults how to provide such health care to ensure", (.fact "that he or she"), .no, "train nurse aides to perform the objectives outlined in the minimum standard curriculum described in 105 CMR 156.000", [], (.fact "train nurse aides to perform the objectives outlined in the minimum standard curriculum described in 105 CMR 156.000"), .review, 41899⟩,
  -- and (b) The training provider provides to the Commissioner written documentation supporting the request for a waiver.
  ⟨.statement, "", .yes, .no, "and (b) The training provider provides to the Commissioner written documentation supporting the request for a waiver.", [], (.fact "and (b) The training provider provides to the Commissioner written documentation supporting the request for a waiver."), .nonoperative, 41900⟩,
  -- (B) Other health care professionals such as dieticians, social workers, physical therapists, occupational therapists, and others may teach lessons or modules of a nurse aides training course.
  ⟨.permission, "Other health care professionals such as dieticians, social workers, physical therapists, occupational therapists, and others", .yes, .no, "teach lessons or modules of a nurse aides training course", [], (.fact "teach lessons or modules of a nurse aides training course"), .review, 41901⟩
]
def art2865 : Article := ⟨2865,"105 CMR 156.220",art2865p0⟩

-- 105 CMR 156.230 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2866p0 : Array Rule := #[
  -- (A) The primary instructor shall prepare the curriculum that he or she will teach as specified in 105 CMR 156.300 and as prescribed in guidelines from the Department, or shall review the existing approved curriculum of the training program, and shall participate in the planning of each lesson, even if he or she does not teach that specific lesson.
  ⟨.duty, "The primary instructor", (.fact "if he or she does not teach that specific lesson"), .no, "prepare the curriculum that he or she will teach as specified in 105 CMR 156.300 and as prescribed in guidelines from the Department, or shall review the existing approved curriculum of the training program, and shall participate in the planning of each lesson, even", [], (.fact "prepare the curriculum that he or she will teach as specified in 105 CMR 156.300 and as prescribed in guidelines from the Department, or shall review the existing approved curriculum of the training program, and shall participate in the planning of each lesson, even"), .review, 41902⟩,
  -- (B) The primary instructor shall evaluate each student to determine whether he or she has satisfactorily completed each module of nurse aides training and shall offer remediation for each student as needed.
  ⟨.duty, "The primary instructor", .yes, .no, "evaluate each student to determine whether he or she has satisfactorily completed each module of nurse aides training and shall offer remediation for each student as needed", [], (.both (.fact "evaluate each student to determine whether he or she has satisfactorily completed each module of nurse aides training") (.fact "offer remediation for each student as needed")), .review, 41903⟩,
  -- (C) The primary instructor shall sign and issue a document of completion for each student upon satisfactory completion of the evaluation that is a part of a nurse aides training course as specified in 105 CMR 156.000.
  ⟨.duty, "The primary instructor", (.fact "upon satisfactory completion of the evaluation that is a part of a nurse aides training course as specified in 105 CMR 156.000"), .no, "sign and issue a document of completion for each student", [], (.fact "sign and issue a document of completion for each student"), .review, 41904⟩,
  -- (D) The primary instructor shall ensure there is a minimum of one instructor for every 25 students in a classroom and a minimum of one instructor for every ten students in practice/ clinical sessions.
  ⟨.duty, "The primary instructor", .yes, .no, "ensure there is a minimum of one instructor for every 25 students in a classroom and a minimum of one instructor for every ten students in practice/ clinical sessions", [], (.fact "ensure there is a minimum of one instructor for every 25 students in a classroom and a minimum of one instructor for every ten students in practice/ clinical sessions"), .review, 41905⟩
]
def art2866 : Article := ⟨2866,"105 CMR 156.230",art2866p0⟩

-- 105 CMR 156.300 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2867p0 : Array Rule := #[
  -- (A) Each nurse aides training course shall be a minimum of 75 hours and shall include all modules of the minimum standard curriculum as prescribed in guidelines from the Department.
  ⟨.construction, "Each nurse aides training course", .yes, .no, "be a minimum of 75 hours and shall include all modules of the minimum standard curriculum as prescribed in guidelines from the Department", [], (.fact "be a minimum of 75 hours and shall include all modules of the minimum standard curriculum as prescribed in guidelines from the Department"), .review, 41906⟩,
  -- (B) Curriculum organization and teaching strategies are at the discretion of the instructor.
  ⟨.statement, "", .yes, .no, "(B) Curriculum organization and teaching strategies are at the discretion of the instructor.", [], (.fact "(B) Curriculum organization and teaching strategies are at the discretion of the instructor."), .nonoperative, 41907⟩,
  -- (C) Facilities requiring nurse aides to perform tasks not included in the minimum standard curriculum shall ensure nurse aides are trained to perform these tasks and have successfully demonstrated their ability to perform these tasks.
  ⟨.duty, "Facilities requiring nurse aides to perform tasks not included in the minimum standard curriculum", .yes, .no, "ensure nurse aides are trained to perform these tasks and have successfully demonstrated their ability to perform these tasks", [], (.fact "ensure nurse aides are trained to perform these tasks and have successfully demonstrated their ability to perform these tasks"), .review, 41908⟩,
  -- Training for such tasks, including training for tasks related to special resident populations, shall be in addition to the minimum standard curriculum.
  ⟨.duty, "Training for such tasks, including training for tasks related to special resident populations", .yes, .no, "be in addition to the minimum standard curriculum", [], (.fact "be in addition to the minimum standard curriculum"), .review, 41909⟩,
  -- (D) Facilities with special resident populations shall use the minimum standard curriculum for nurse aide training but may adapt content and clinical applications to the facility's specific resident population.
  ⟨.duty, "Facilities with special resident populations", .yes, .no, "use the minimum standard curriculum for nurse aide training but may adapt content and clinical applications to the facility's specific resident population", [], (.fact "use the minimum standard curriculum for nurse aide training but may adapt content and clinical applications to the facility's specific resident population"), .review, 41910⟩,
  -- Such adaptations shall continue to require that nurse aides master all objectives in the minimum standard curriculum.
  ⟨.duty, "Such adaptations", .yes, .no, "continue to require that nurse aides master all objectives in the minimum standard curriculum", [], (.fact "continue to require that nurse aides master all objectives in the minimum standard curriculum"), .draft, 41911⟩,
  -- Such skills may be taught with attention to age or other considerations as the resident population dictates.
  ⟨.permission, "Such skills", .yes, .no, "be taught with attention to age or other considerations as the resident population dictates", [], (.fact "be taught with attention to age or other considerations as the resident population dictates"), .review, 41912⟩
]
def art2867 : Article := ⟨2867,"105 CMR 156.300",art2867p0⟩

-- 105 CMR 156.310 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2868p0 : Array Rule := #[
  -- (A) The training provider shall submit a proposed curriculum to the Department in a format specified by the Department.
  ⟨.duty, "The training provider", .yes, .no, "submit a proposed curriculum to the Department in a format specified by the Department", [], (.fact "submit a proposed curriculum to the Department in a format specified by the Department"), .draft, 41913⟩,
  -- (1) The training provider shall submit the curriculum eight weeks prior to the start of the first course and every two years thereafter with the program's application for renewal of approval.
  ⟨.duty, "The training provider", .yes, .no, "submit the curriculum eight weeks prior to the start of the first course and every two years thereafter with the program's application for renewal of approval", [], (.fact "submit the curriculum eight weeks prior to the start of the first course and every two years thereafter with the program's application for renewal of approval"), .review, 41914⟩,
  -- (2) The training provider must submit any modifications of the curriculum to the Department for approval prior to the start of the course.
  ⟨.duty, "The training provider", .yes, .no, "submit any modifications of the curriculum to the Department for approval prior to the start of the course", [], (.fact "submit any modifications of the curriculum to the Department for approval prior to the start of the course"), .draft, 41915⟩,
  -- (B) If the curriculum proposal is not approved, the training provider may revise and re-submit the proposed curriculum, and may not begin a nurse aides training course until the associated curriculum has been approved by the Department.
  ⟨.permission, "the training provider", (.fact "If the curriculum proposal is not approved"), .no, "revise and re-submit the proposed curriculum, and may not begin a nurse aides training course until the associated curriculum has been approved by the Department", [], (.fact "revise and re-submit the proposed curriculum, and may not begin a nurse aides training course until the associated curriculum has been approved by the Department"), .review, 41916⟩
]
def art2868 : Article := ⟨2868,"105 CMR 156.310",art2868p0⟩

-- 105 CMR 156.400 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2869p0 : Array Rule := #[
  -- (A) The training program shall issue to each student who successfully completes the nurse aide training program a documentation of completion in a format specified by the Department.
  ⟨.duty, "The training program", .yes, .no, "issue to each student who successfully completes the nurse aide training program a documentation of completion in a format specified by the Department", [], (.fact "issue to each student who successfully completes the nurse aide training program a documentation of completion in a format specified by the Department"), .draft, 41917⟩,
  -- (B) Facility administrators shall accept the document of completion as proof of meeting the training requirements set forth in 105 CMR 156.000.
  ⟨.duty, "Facility administrators", .yes, .no, "accept the document of completion as proof of meeting the training requirements set forth in 105 CMR 156.000", [], (.fact "accept the document of completion as proof of meeting the training requirements set forth in 105 CMR 156.000"), .review, 41918⟩
]
def art2869 : Article := ⟨2869,"105 CMR 156.400",art2869p0⟩

-- 105 CMR 156.500 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2870p0 : Array Rule := #[
  -- The Department shall conduct competency evaluations in accordance with the guidelines of the Department, consistent with federal standards for evaluating the competency of individuals completing nurse aide training as specified at 42 CFR 483.154.
  ⟨.duty, "The Department", .yes, .no, "conduct competency evaluations in accordance with the guidelines of the Department, consistent with federal standards for evaluating the competency of individuals completing nurse aide training as specified at 42 CFR 483.154", [], (.fact "conduct competency evaluations in accordance with the guidelines of the Department, consistent with federal standards for evaluating the competency of individuals completing nurse aide training as specified at 42 CFR 483.154"), .draft, 41919⟩
]
def art2870 : Article := ⟨2870,"105 CMR 156.500",art2870p0⟩

-- 105 CMR 156.600 https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
def art2871p0 : Array Rule := #[
  -- The provisions of 105 CMR 156.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 156.000", .yes, .no, "The provisions of 105 CMR 156.000 are severable.", [], (.fact "The provisions of 105 CMR 156.000 are severable."), .review, 41920⟩,
  -- If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision herein is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 41921⟩,
  -- REGULATORY AUTHORITY 105 CMR 156.000: M.G.L. c. 111, § 72W.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 156.000: M.G.L. c. 111, § 72W.", [], (.fact "REGULATORY AUTHORITY 105 CMR 156.000: M.G.L. c. 111, § 72W."), .nonoperative, 41922⟩
]
def art2871 : Article := ⟨2871,"105 CMR 156.600",art2871p0⟩

-- 105 CMR 157.010 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2872p0 : Array Rule := #[
  -- 105 CMR 157.000 applies to all temporary nursing service agencies required to be registered pursuant to M.G.L. c. 111, § 72Y.
  ⟨.scope, "105 CMR 157.000", .yes, .no, "all temporary nursing service agencies required to be registered pursuant to M.G.L. c. 111, § 72Y", [], (.fact "all temporary nursing service agencies required to be registered pursuant to M.G.L. c. 111, § 72Y"), .review, 41923⟩
]
def art2872 : Article := ⟨2872,"105 CMR 157.010",art2872p0⟩

-- 105 CMR 157.020 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2873p0 : Array Rule := #[
  -- The following terms as used in 105 CMR 157.000 shall be interpreted as follows unless the context or subject matter clearly requires a different interpretation: Administrator.
  ⟨.duty, "The following terms as used in 105 CMR 157.000", .yes, (.fact "unless the context or subject matter clearly requires a different interpretation: Administrator"), "be interpreted as follows", [], (.fact "be interpreted as follows"), .review, 41924⟩,
  -- A person qualified by training, education or experience to operate a temporary nursing service agency.
  ⟨.statement, "", .yes, .no, "A person qualified by training, education or experience to operate a temporary nursing service agency.", [], (.fact "A person qualified by training, education or experience to operate a temporary nursing service agency."), .nonoperative, 41925⟩,
  -- Commissioner. The Commissioner of Public Health or his or her designee.
  ⟨.definition, "Commissioner", .yes, .no, "The Commissioner of Public Health or his or her designee", [], (.fact "The Commissioner of Public Health or his or her designee"), .review, 41926⟩,
  -- (MA REG. # 1340, Dated 6-2-17) Department.
  ⟨.statement, "", .yes, .no, "(MA REG. # 1340, Dated 6-2-17) Department.", [], (.fact "(MA REG. # 1340, Dated 6-2-17) Department."), .nonoperative, 41927⟩,
  -- The Department of Public Health. Health Care Facility.
  ⟨.statement, "", .yes, .no, "The Department of Public Health. Health Care Facility.", [], (.fact "The Department of Public Health. Health Care Facility."), .nonoperative, 41928⟩,
  -- A hospital or clinic, as defined in M.G.L. c. 111, § 52;
  ⟨.definition, "A hospital or clinic", .yes, .no, "M.G.L. c. 111, § 52", [], (.fact "M.G.L. c. 111, § 52"), .review, 41929⟩,
  -- a long-term facility which is an infirmary maintained in a town;
  ⟨.statement, "", .yes, .no, "a long-term facility which is an infirmary maintained in a town;", [], (.fact "a long-term facility which is an infirmary maintained in a town;"), .nonoperative, 41930⟩,
  -- a convalescent or nursing home, a rest home or a charitable home for the aged, as defined in M.G.L. c. 111D, § 71;
  ⟨.definition, "a convalescent or nursing home, a rest home or a charitable home for the aged", .yes, .no, "M.G.L. c. 111D, § 71", [], (.fact "M.G.L. c. 111D, § 71"), .review, 41931⟩,
  -- a clinical laboratory subject to licensing under M.G.L. c. 111D;
  ⟨.statement, "", .yes, .no, "a clinical laboratory subject to licensing under M.G.L. c. 111D;", [], (.fact "a clinical laboratory subject to licensing under M.G.L. c. 111D;"), .nonoperative, 41932⟩,
  -- a public medical institution, which is any medical institution, and any institution, for the mentally ill or persons with developmental disabilities, supported in whole or in part by public funds, staffed by professional, medical and nursing personnel and providing medical care, in accordance with standards established through licensing, approval or certification for participation in programs administered under Titles XVIII and XIX of the Federal Social Security Act, by the Department of Public Health;
  ⟨.statement, "", .yes, .no, "a public medical institution, which is any medical institution, and any institution, for the mentally ill or persons with developmental disabilities, supported in whole or in part by public funds, staffed by professional, medical and nursing personnel and providing medical care, in accordance with standards established through licensing, approval or certification for participation in programs administered under Titles XVIII and XIX of the Federal Social Security Act, by the Department of Public Health;", [], (.fact "a public medical institution, which is any medical institution, and any institution, for the mentally ill or persons with developmental disabilities, supported in whole or in part by public funds, staffed by professional, medical and nursing personnel and providing medical care, in accordance with standards established through licensing, approval or certification for participation in programs administered under Titles XVIII and XIX of the Federal Social Security Act, by the Department of Public Health;"), .nonoperative, 41933⟩,
  -- and any part of such facilities; provided, however, that Health Care Facility shall not include a facility operated by a religious group relying solely on spiritual means through prayer and healing and in which health care by or under the supervision of doctors of medicine, osteopathy, or dentistry is not provided.
  ⟨.ban, "and any part of such facilities", (.fact "provided, however, that Health Care Facility"), .no, "include a facility operated by a religious group relying solely on spiritual means through prayer and healing and in which health care by or under the supervision of doctors of medicine, osteopathy, or dentistry is not provided", [], (.fact "include a facility operated by a religious group relying solely on spiritual means through prayer and healing and in which health care by or under the supervision of doctors of medicine, osteopathy, or dentistry is not provided"), .review, 41934⟩,
  -- Medical Personnel. Nurses, nursing assistants, nurse aides, and orderlies.
  ⟨.statement, "", .yes, .no, "Medical Personnel. Nurses, nursing assistants, nurse aides, and orderlies.", [], (.fact "Medical Personnel. Nurses, nursing assistants, nurse aides, and orderlies."), .nonoperative, 41935⟩,
  -- Nurse. A licensed practical nurse or a registered nurse as defined by the Board of Registration in Nursing (M.G.L. c. 112, §§ 74 through 81C).
  ⟨.definition, "Nurse", .yes, .no, "A licensed practical nurse or a registered nurse as defined by the Board of Registration in Nursing (M.G.L. c. 112, §§ 74 through 81C)", [], (.fact "A licensed practical nurse or a registered nurse as defined by the Board of Registration in Nursing (M.G.L. c. 112, §§ 74 through 81C)"), .review, 41936⟩,
  -- Nursing Assistant, Nurse Aide, and Orderly.
  ⟨.statement, "", .yes, .no, "Nursing Assistant, Nurse Aide, and Orderly.", [], (.fact "Nursing Assistant, Nurse Aide, and Orderly."), .nonoperative, 41937⟩,
  -- Any individual who provides nursing care under the supervision of a nurse.
  ⟨.statement, "", .yes, .no, "Any individual who provides nursing care under the supervision of a nurse.", [], (.fact "Any individual who provides nursing care under the supervision of a nurse."), .nonoperative, 41938⟩,
  -- Temporary Nursing Agency (Agency) (also referred to as Nursing Pool in M.G.L. c. 111, § 72Y).
  ⟨.statement, "", .yes, .no, "Temporary Nursing Agency (Agency) (also referred to as Nursing Pool in M.G.L. c. 111, § 72Y).", [], (.fact "Temporary Nursing Agency (Agency) (also referred to as Nursing Pool in M.G.L. c. 111, § 72Y)."), .nonoperative, 41939⟩,
  -- Any person, firm, corporation, partnership, or association engaged for hire in the business of providing or procuring temporary employment in health care facilities for medical personnel.
  ⟨.statement, "", .yes, .no, "Any person, firm, corporation, partnership, or association engaged for hire in the business of providing or procuring temporary employment in health care facilities for medical personnel.", [], (.fact "Any person, firm, corporation, partnership, or association engaged for hire in the business of providing or procuring temporary employment in health care facilities for medical personnel."), .nonoperative, 41940⟩,
  -- Temporary Nursing Service Agency shall not include a medical personnel staff arrangement set up by a health care facility solely for its own use where the only costs are the salaries paid to such medical personnel;
  ⟨.ban, "Temporary Nursing Service Agency", (.fact "where the only costs are the salaries paid to such medical personnel"), .no, "include a medical personnel staff arrangement set up by a health care facility solely for its own use", [], (.fact "include a medical personnel staff arrangement set up by a health care facility solely for its own use"), .review, 41941⟩,
  -- or an individual who only engages in providing his or her own services on a temporary basis to health care facilities.
  ⟨.statement, "", .yes, .no, "or an individual who only engages in providing his or her own services on a temporary basis to health care facilities.", [], (.fact "or an individual who only engages in providing his or her own services on a temporary basis to health care facilities."), .nonoperative, 41942⟩,
  -- Transfer of Ownership. A transfer of a majority interest in the ownership of a temporary nursing service agency.
  ⟨.definition, "Transfer of Ownership", .yes, .no, "A transfer of a majority interest in the ownership of a temporary nursing service agency", [], (.fact "A transfer of a majority interest in the ownership of a temporary nursing service agency"), .review, 41943⟩
]
def art2873 : Article := ⟨2873,"105 CMR 157.020",art2873p0⟩

-- 105 CMR 157.100 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2874p0 : Array Rule := #[
  -- Any person who operates a temporary nursing service agency shall register the agency with the Commissioner.
  ⟨.duty, "Any person", (.fact "who operates a temporary nursing service agency"), .no, "register the agency with the Commissioner", [], (.fact "register the agency with the Commissioner"), .review, 41944⟩,
  -- Each separate location of the business of a temporary nursing service agency shall have a separate registration.
  ⟨.duty, "Each separate location of the business of a temporary nursing service agency", .yes, .no, "have a separate registration", [], (.fact "have a separate registration"), .draft, 41945⟩
]
def art2874 : Article := ⟨2874,"105 CMR 157.100",art2874p0⟩

-- 105 CMR 157.110 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2875p0 : Array Rule := #[
  -- Any person initiating operation of a temporary nursing service agency or separate location thereof shall submit an application at least 30 days prior to the commencement of operations.
  ⟨.duty, "Any person initiating operation of a temporary nursing service agency or separate location thereof", .yes, .no, "submit an application at least 30 days prior to the commencement of operations", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "submit an application at least 30 days prior to the commencement of operations"), .review, 41946⟩,
  -- Every application shall be signed by the applicant or applicants and shall include any information required by the Commissioner as part of the application package.
  ⟨.duty, "Every application", .yes, .no, "be signed by the applicant or applicants and shall include any information required by the Commissioner as part of the application package", [], (.both (.fact "be signed by the applicant or applicants") (.fact "include any information required by the Commissioner as part of the application package")), .review, 41947⟩
]
def art2875 : Article := ⟨2875,"105 CMR 157.110",art2875p0⟩

-- 105 CMR 157.120 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2876p0 : Array Rule := #[
  -- Application for renewal registration shall be filed at least 30 days before the expiration of the previous registration.
  ⟨.duty, "Application for renewal registration", .yes, .no, "be filed at least 30 days before the expiration of the previous registration", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "be filed at least 30 days before the expiration of the previous registration"), .review, 41948⟩
]
def art2876 : Article := ⟨2876,"105 CMR 157.120",art2876p0⟩

-- 105 CMR 157.125 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2877p0 : Array Rule := #[
  -- An application for a change of existing location shall be filed at least 30 days prior to the change and shall be treated as a renewal application.
  ⟨.duty, "An application for a change of existing location", .yes, .no, "be filed at least 30 days prior to the change and shall be treated as a renewal application", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.both (.fact "be filed at least 30 days prior to the change") (.fact "be treated as a renewal application")), .review, 41949⟩
]
def art2877 : Article := ⟨2877,"105 CMR 157.125",art2877p0⟩

-- 105 CMR 157.130 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2878p0 : Array Rule := #[
  -- In the case of a transfer of ownership, the new owner shall file an application for initial registration at least 30 days prior to the transfer.
  ⟨.duty, "the new owner", (.fact "In the case of a transfer of ownership"), .no, "file an application for initial registration at least 30 days prior to the transfer", [⟨"at least 30 days",.ge,30,1,"day"⟩], (.fact "file an application for initial registration at least 30 days prior to the transfer"), .review, 41950⟩
]
def art2878 : Article := ⟨2878,"105 CMR 157.130",art2878p0⟩

-- 105 CMR 157.140 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2879p0 : Array Rule := #[
  -- (A) A registration fee shall accompany each application for initial or renewal registration.
  ⟨.duty, "A registration fee", .yes, .no, "accompany each application for initial or renewal registration", [], (.fact "accompany each application for initial or renewal registration"), .review, 41951⟩,
  -- The fee shall be $750.00 for a single location, plus $300.00 for each additional separate location operated by the temporary nursing service agency.
  ⟨.duty, "The fee", .yes, .no, "be $750.00 for a single location, plus $300.00 for each additional separate location operated by the temporary nursing service agency", [], (.fact "be $750.00 for a single location, plus $300.00 for each additional separate location operated by the temporary nursing service agency"), .review, 41952⟩,
  -- (B) The fee for a transfer of ownership shall be $250.00 for a single location plus $100.00 for each additional separate location.
  ⟨.duty, "The fee for a transfer of ownership", .yes, .no, "be $250.00 for a single location plus $100.00 for each additional separate location", [], (.fact "be $250.00 for a single location plus $100.00 for each additional separate location"), .review, 41953⟩,
  -- (C) The fee for a change of location shall be $100.00 for each location.
  ⟨.duty, "The fee for a change of location", .yes, .no, "be $100.00 for each location", [], (.fact "be $100.00 for each location"), .review, 41954⟩
]
def art2879 : Article := ⟨2879,"105 CMR 157.140",art2879p0⟩

-- 105 CMR 157.150 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2880p0 : Array Rule := #[
  -- The Commissioner shall not approve an application for initial or renewal registration unless the application is substantially complete and indicates compliance with 105 CMR 157.000.
  ⟨.ban, "The Commissioner", .yes, (.fact "unless the application is substantially complete and indicates compliance with 105 CMR 157.000"), "approve an application for initial or renewal registration", [], (.fact "approve an application for initial or renewal registration"), .review, 41955⟩
]
def art2880 : Article := ⟨2880,"105 CMR 157.150",art2880p0⟩

-- 105 CMR 157.160 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2881p0 : Array Rule := #[
  -- Upon approval of an application, the Commissioner shall register the temporary nursing service agency at each location approved for a period of two years subject to renewal.
  ⟨.duty, "the Commissioner", (.both (.fact "Upon approval of an application") (.fact "subject to renewal")), .no, "register the temporary nursing service agency at each location approved for a period of two years", [], (.fact "register the temporary nursing service agency at each location approved for a period of two years"), .review, 41956⟩,
  -- The registration shall not be transferable.
  ⟨.ban, "The registration", .yes, .no, "be transferable", [], (.fact "be transferable"), .review, 41957⟩,
  -- The registrant shall comply with 105 CMR 157.000.
  ⟨.duty, "The registrant", .yes, .no, "comply with 105 CMR 157.000", [], (.fact "comply with 105 CMR 157.000"), .review, 41958⟩,
  -- A renewal application filed in accordance with the provisions of 105 CMR 157.120 and 157.140 shall have the effect of a registration until the application is acted upon by the Commissioner.
  ⟨.duty, "A renewal application filed in accordance with the provisions of 105 CMR 157.120 and 157.140", (.fact "upon by the Commissioner"), .no, "have the effect of a registration until the application is acted", [], (.fact "have the effect of a registration until the application is acted"), .review, 41959⟩
]
def art2881 : Article := ⟨2881,"105 CMR 157.160",art2881p0⟩

-- 105 CMR 157.170 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2882p0 : Array Rule := #[
  -- (A) A registration may be denied, revoked or refused renewal for cause which includes, but need not be limited to, any of the following:
  ⟨.permission, "A registration", .yes, .no, "be denied, revoked or refused renewal for cause which includes, but need not be limited to, any of the following", [], (.fact "be denied, revoked or refused renewal for cause which includes, but need not be limited to, any of the following"), .review, 41960⟩,
  -- (1) Failure to submit the required fees.
  ⟨.statement, "", .yes, .no, "(1) Failure to submit the required fees.", [], (.fact "(1) Failure to submit the required fees."), .nonoperative, 41961⟩,
  -- (2) Violation of any state statute pertaining to regulation of temporary nursing service agencies.
  ⟨.statement, "", .yes, .no, "(2) Violation of any state statute pertaining to regulation of temporary nursing service agencies.", [], (.fact "(2) Violation of any state statute pertaining to regulation of temporary nursing service agencies."), .nonoperative, 41962⟩,
  -- (3) Failure to comply with reporting requirements as may be established under 101 CMR 345.000: Temporary Nursing Services.
  ⟨.permission, "Failure to comply with reporting requirements as", .yes, .no, "be established under 101 CMR 345.000: Temporary Nursing Services", [], (.fact "be established under 101 CMR 345.000: Temporary Nursing Services"), .review, 41963⟩,
  -- (4) Having outstanding fines, or otherwise violating 101 CMR 345.000: Temporary Nursing Services.
  ⟨.statement, "", .yes, .no, "(4) Having outstanding fines, or otherwise violating 101 CMR 345.000: Temporary Nursing Services.", [], (.fact "(4) Having outstanding fines, or otherwise violating 101 CMR 345.000: Temporary Nursing Services."), .nonoperative, 41964⟩,
  -- (5) Violation of any applicable provision of 105 CMR 157.000.
  ⟨.statement, "", .yes, .no, "(5) Violation of any applicable provision of 105 CMR 157.000.", [], (.fact "(5) Violation of any applicable provision of 105 CMR 157.000."), .nonoperative, 41965⟩,
  -- (B) Whenever the Commissioner denies an application for initial registration or determines that a registration should be revoked or refused renewal, the Commissioner shall provide written notice thereof to the applicant or registrant.
  ⟨.duty, "the Commissioner", (.fact "Whenever the Commissioner denies an application for initial registration or determines that a registration should be revoked or refused renewal"), .no, "provide written notice thereof to the applicant or registrant", [], (.fact "provide written notice thereof to the applicant or registrant"), .review, 41966⟩,
  -- (C) Within 21 days after receipt of notice that an application for initial registration has been denied or a determination that a registration should be revoked or refused renewal, the applicant or registrant may appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure.
  ⟨.permission, "the applicant or registrant", (.fact "Within 21 days after receipt of notice that an application for initial registration has been denied or a determination that a registration should be revoked or refused renewal"), .no, "appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", [⟨"Within 21 days",.le,21,1,"day"⟩], (.fact "appeal such action by filing a Notice of Claim for an Adjudicatory Proceeding pursuant to 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure"), .review, 41967⟩,
  -- (D) The decision of a hearing officer in any adjudicatory proceeding conducted under 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure shall be reviewed by the Commissioner and his or her decision upon this review shall constitute final agency action.
  ⟨.duty, "The decision of a hearing officer in any adjudicatory proceeding conducted under 801 CMR 1.00: Standard Adjudicatory Rules of Practice and Procedure", (.fact "upon this review shall constitute final agency action"), .no, "be reviewed by the Commissioner and his or her decision", [], (.fact "be reviewed by the Commissioner and his or her decision"), .review, 41968⟩,
  -- (E) Notwithstanding anything in 105 CMR 157.000 to the contrary, no registration may be revoked or refused renewal until there has been final agency action pursuant to 105 CMR 157.170(D), except where the Commissioner makes an initial determination requiring immediate agency action during any pending appeal and has so notified the registrant in writing pursuant to 105 CMR 157.170(B).
  ⟨.ban, "registration", (.fact "Notwithstanding anything in 105 CMR 157.000 to the contrary"), (.fact "except where the Commissioner makes an initial determination requiring immediate agency action during any pending appeal and has so notified the registrant in writing pursuant to 105 CMR 157.170(B)"), "be revoked or refused renewal until there has been final agency action pursuant to 105 CMR 157.170(D)", [], (.fact "be revoked or refused renewal until there has been final agency action pursuant to 105 CMR 157.170(D)"), .review, 41969⟩
]
def art2882 : Article := ⟨2882,"105 CMR 157.170",art2882p0⟩

-- 105 CMR 157.200 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2883p0 : Array Rule := #[
  -- (A) The temporary nursing service agency, at each separate location thereof, shall have an administrator qualified by training, experience or education to operate the temporary nursing service agency.
  ⟨.duty, "The temporary nursing service agency, at each separate location thereof", .yes, .no, "have an administrator qualified by training, experience or education to operate the temporary nursing service agency", [], (.fact "have an administrator qualified by training, experience or education to operate the temporary nursing service agency"), .review, 41970⟩,
  -- (B) The administrator shall have the following responsibilities:
  ⟨.duty, "The administrator", .yes, .no, "have the following responsibilities", [], (.fact "have the following responsibilities"), .review, 41971⟩,
  -- (1) contracting the services of the temporary nursing service agency to health care facilities;
  ⟨.statement, "", .yes, .no, "(1) contracting the services of the temporary nursing service agency to health care facilities;", [], (.fact "(1) contracting the services of the temporary nursing service agency to health care facilities;"), .nonoperative, 41972⟩,
  -- (2) verifying that medical personnel assigned meet the requirements of 105 CMR 157.300;
  ⟨.statement, "", .yes, .no, "(2) verifying that medical personnel assigned meet the requirements of 105 CMR 157.300;", [], (.fact "(2) verifying that medical personnel assigned meet the requirements of 105 CMR 157.300;"), .nonoperative, 41973⟩,
  -- (3) assigning medical personnel in conformance with 105 CMR 157.400;
  ⟨.statement, "", .yes, .no, "(3) assigning medical personnel in conformance with 105 CMR 157.400;", [], (.fact "(3) assigning medical personnel in conformance with 105 CMR 157.400;"), .nonoperative, 41974⟩,
  -- (4) evaluating the performance of medical personnel in conformance with 105 CMR 157.500;
  ⟨.statement, "", .yes, .no, "(4) evaluating the performance of medical personnel in conformance with 105 CMR 157.500;", [], (.fact "(4) evaluating the performance of medical personnel in conformance with 105 CMR 157.500;"), .nonoperative, 41975⟩,
  -- and (5) reporting as required under 105 CMR 157.600.
  ⟨.statement, "", .yes, .no, "and (5) reporting as required under 105 CMR 157.600.", [], (.fact "and (5) reporting as required under 105 CMR 157.600."), .nonoperative, 41976⟩
]
def art2883 : Article := ⟨2883,"105 CMR 157.200",art2883p0⟩

-- 105 CMR 157.210 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2884p0 : Array Rule := #[
  -- The temporary nursing service agency shall maintain hours of operation at each of its locations sufficient to meet the obligations under its written agreements with health care facilities.
  ⟨.duty, "The temporary nursing service agency", .yes, .no, "maintain hours of operation at each of its locations sufficient to meet the obligations under its written agreements with health care facilities", [], (.fact "maintain hours of operation at each of its locations sufficient to meet the obligations under its written agreements with health care facilities"), .draft, 41977⟩
]
def art2884 : Article := ⟨2884,"105 CMR 157.210",art2884p0⟩

-- 105 CMR 157.220 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2885p0 : Array Rule := #[
  -- (A) Temporary nursing service agencies shall provide the services of medical personnel to health care facilities only under the terms of a written agreement with the facility.
  ⟨.duty, "Temporary nursing service agencies", .yes, .no, "provide the services of medical personnel to health care facilities only under the terms of a written agreement with the facility", [], (.fact "provide the services of medical personnel to health care facilities only under the terms of a written agreement with the facility"), .review, 41978⟩,
  -- (B) Written agreements shall include the following at a minimum:
  ⟨.inclusion, "Written agreements", .yes, .no, "the following at a minimum", [], (.fact "the following at a minimum"), .review, 41979⟩,
  -- (1) types and qualifications of medical personnel available for assignment through the temporary nursing service agency;
  ⟨.statement, "", .yes, .no, "(1) types and qualifications of medical personnel available for assignment through the temporary nursing service agency;", [], (.fact "(1) types and qualifications of medical personnel available for assignment through the temporary nursing service agency;"), .nonoperative, 41980⟩,
  -- (2) any requirement for minimum advance notice in order to assure prompt arrival of assigned medical personnel;
  ⟨.statement, "", .yes, .no, "(2) any requirement for minimum advance notice in order to assure prompt arrival of assigned medical personnel;", [], (.fact "(2) any requirement for minimum advance notice in order to assure prompt arrival of assigned medical personnel;"), .nonoperative, 41981⟩,
  -- (3) fees established under 101 CMR 345.000: Temporary Nursing Services;
  ⟨.statement, "", .yes, .no, "(3) fees established under 101 CMR 345.000: Temporary Nursing Services;", [], (.fact "(3) fees established under 101 CMR 345.000: Temporary Nursing Services;"), .nonoperative, 41982⟩,
  -- (4) procedures for investigation and resolution of complaints about the performance of medical personnel assigned including interviews with the medical personnel who may be the subject of the complaint, and other relevant witnesses;
  ⟨.permission, "procedures for investigation and resolution of complaints about the performance of medical personnel assigned including interviews with the medical personnel", (.fact "who"), .no, "be the subject of the complaint, and other relevant witnesses", [], (.fact "be the subject of the complaint, and other relevant witnesses"), .review, 41983⟩,
  -- (5) procedures for notice from health care facilities of failure of medical personnel to report to assignments and for back-up staff in such instances;
  ⟨.statement, "", .yes, .no, "(5) procedures for notice from health care facilities of failure of medical personnel to report to assignments and for back-up staff in such instances;", [], (.fact "(5) procedures for notice from health care facilities of failure of medical personnel to report to assignments and for back-up staff in such instances;"), .nonoperative, 41984⟩,
  -- and (6) procedures for notice of actual or suspected abuse, theft, tampering or other diversion of controlled substances by medical personnel.
  ⟨.statement, "", .yes, .no, "and (6) procedures for notice of actual or suspected abuse, theft, tampering or other diversion of controlled substances by medical personnel.", [], (.fact "and (6) procedures for notice of actual or suspected abuse, theft, tampering or other diversion of controlled substances by medical personnel."), .nonoperative, 41985⟩,
  -- Such procedures shall include: at a minimum that the administrator or his or her designee of the health care facility shall immediately notify the Department's Drug Control Program and file a report" in accordance with the guidelines of the Department.
  ⟨.inclusion, "Such procedures", .yes, .no, "at a minimum that the administrator or his or her designee of the health care facility shall immediately notify the Department's Drug Control Program and file a report\" in accordance with the guidelines of the Department", [], (.fact "at a minimum that the administrator or his or her designee of the health care facility shall immediately notify the Department's Drug Control Program and file a report\" in accordance with the guidelines of the Department"), .review, 41986⟩,
  -- Whenever a Agency employee is suspected of abuse, theft, tampering or other diversion of controlled substances, the administrator of the health care facility shall also send a copy of the report to the Agency for filing in the personnel record of the Agency employee.
  ⟨.duty, "theft, tampering or other diversion of controlled substances, the administrator of the health care facility", (.fact "Whenever a Agency employee is suspected of abuse"), .no, "also send a copy of the report to the Agency for filing in the personnel record of the Agency employee", [], (.fact "also send a copy of the report to the Agency for filing in the personnel record of the Agency employee"), .review, 41987⟩,
  -- (7) a program for monitoring the quality of the temporary nursing service agency's performance which may include questionnaires or other survey of health care facilities with which the temporary nursing service agency has written agreements;
  ⟨.permission, "a program for monitoring the quality of the temporary nursing service agency's performance", (.fact "which"), .no, "include questionnaires or other survey of health care facilities with which the temporary nursing service agency has written agreements", [], (.fact "include questionnaires or other survey of health care facilities with which the temporary nursing service agency has written agreements"), .review, 41988⟩,
  -- (8) the requirements of written agreements as stated in 101 CMR 345.000: Temporary Nursing Services.
  ⟨.statement, "", .yes, .no, "(8) the requirements of written agreements as stated in 101 CMR 345.000: Temporary Nursing Services.", [], (.fact "(8) the requirements of written agreements as stated in 101 CMR 345.000: Temporary Nursing Services."), .nonoperative, 41989⟩
]
def art2885 : Article := ⟨2885,"105 CMR 157.220",art2885p0⟩

-- 105 CMR 157.300 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2886p0 : Array Rule := #[
  -- The temporary nursing service agency shall establish policies and procedures to verify that all medical personnel maintain current licenses, registrations or certifications as applicable.
  ⟨.duty, "The temporary nursing service agency", .yes, .no, "establish policies and procedures to verify that all medical personnel maintain current licenses, registrations or certifications as applicable", [], (.fact "establish policies and procedures to verify that all medical personnel maintain current licenses, registrations or certifications as applicable"), .review, 41990⟩
]
def art2886 : Article := ⟨2886,"105 CMR 157.300",art2886p0⟩

-- 105 CMR 157.310 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2887p0 : Array Rule := #[
  -- The temporary nursing service agency shall establish policies and procedures to verify that all medical personnel have undergone pre-employment physicals and testing for communicable diseases as required by the Department, based upon and prior to assignment.
  ⟨.duty, "The temporary nursing service agency", (.fact "upon and prior to assignment"), .no, "establish policies and procedures to verify that all medical personnel have undergone pre-employment physicals and testing for communicable diseases as required by the Department, based", [], (.fact "establish policies and procedures to verify that all medical personnel have undergone pre-employment physicals and testing for communicable diseases as required by the Department, based"), .review, 41991⟩
]
def art2887 : Article := ⟨2887,"105 CMR 157.310",art2887p0⟩

-- 105 CMR 157.320 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2888p0 : Array Rule := #[
  -- The temporary nursing service agency shall maintain a record for each of the medical personnel it assigns to health care facilities.
  ⟨.duty, "The temporary nursing service agency", .yes, .no, "maintain a record for each of the medical personnel it assigns to health care facilities", [], (.fact "maintain a record for each of the medical personnel it assigns to health care facilities"), .draft, 41992⟩,
  -- Such record shall include: (A) evidence of current registrations, professional licensure or certification as applicable;
  ⟨.inclusion, "Such record", .yes, .no, "(A) evidence of current registrations, professional licensure or certification as applicable", [], (.fact "(A) evidence of current registrations, professional licensure or certification as applicable"), .review, 41993⟩,
  -- (B) evidence that the individual has completed pre-employment physical and testing for communicable disease as applicable;
  ⟨.statement, "", .yes, .no, "(B) evidence that the individual has completed pre-employment physical and testing for communicable disease as applicable;", [], (.fact "(B) evidence that the individual has completed pre-employment physical and testing for communicable disease as applicable;"), .nonoperative, 41994⟩,
  -- (C) evidence of a background or reference check;
  ⟨.statement, "", .yes, .no, "(C) evidence of a background or reference check;", [], (.fact "(C) evidence of a background or reference check;"), .nonoperative, 41995⟩,
  -- (D) copies of reports required under 105 CMR 157.220(B)(6)(b) and 157.600;
  ⟨.statement, "", .yes, .no, "(D) copies of reports required under 105 CMR 157.220(B)(6)(b) and 157.600;", [], (.fact "(D) copies of reports required under 105 CMR 157.220(B)(6)(b) and 157.600;"), .nonoperative, 41996⟩,
  -- and (E) copies of annual performance reviews required under 105 CMR 157.500.
  ⟨.statement, "", .yes, .no, "and (E) copies of annual performance reviews required under 105 CMR 157.500.", [], (.fact "and (E) copies of annual performance reviews required under 105 CMR 157.500."), .nonoperative, 41997⟩
]
def art2888 : Article := ⟨2888,"105 CMR 157.320",art2888p0⟩

-- 105 CMR 157.400 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2889p0 : Array Rule := #[
  -- The temporary nursing service agency shall maintain written procedures for meeting health care facility requests for medical personnel, including usual minimum notice time before medical personnel can be assigned and procedures for back-up if an assignment is not fulfilled.
  ⟨.duty, "The temporary nursing service agency", (.fact "if an assignment is not fulfilled"), .no, "maintain written procedures for meeting health care facility requests for medical personnel, including usual minimum notice time before medical personnel can be assigned and procedures for back-up", [], (.fact "maintain written procedures for meeting health care facility requests for medical personnel, including usual minimum notice time before medical personnel can be assigned and procedures for back-up"), .review, 41998⟩
]
def art2889 : Article := ⟨2889,"105 CMR 157.400",art2889p0⟩

-- 105 CMR 157.500 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2890p0 : Array Rule := #[
  -- The temporary nursing service agency shall establish a procedure for annually assessing its performance of medical personnel it assigns to a health care facility, including at a minimum:
  ⟨.duty, "The temporary nursing service agency", .yes, .no, "establish a procedure for annually assessing its performance of medical personnel it assigns to a health care facility, including at a minimum", [], (.fact "establish a procedure for annually assessing its performance of medical personnel it assigns to a health care facility, including at a minimum"), .review, 41999⟩,
  -- (A) review and response to any facility complaints about agency staff medical personnel;
  ⟨.statement, "", .yes, .no, "(A) review and response to any facility complaints about agency staff medical personnel;", [], (.fact "(A) review and response to any facility complaints about agency staff medical personnel;"), .nonoperative, 42000⟩,
  -- (B) a record of agency staff the reliability medical personnel in fulfilling assignments;
  ⟨.statement, "", .yes, .no, "(B) a record of agency staff the reliability medical personnel in fulfilling assignments;", [], (.fact "(B) a record of agency staff the reliability medical personnel in fulfilling assignments;"), .nonoperative, 42001⟩,
  -- and (C) on-site assessments of medical personnel placed in health care facilities on each shift for which medical personnel are assigned.
  ⟨.statement, "", .yes, .no, "and (C) on-site assessments of medical personnel placed in health care facilities on each shift for which medical personnel are assigned.", [], (.fact "and (C) on-site assessments of medical personnel placed in health care facilities on each shift for which medical personnel are assigned."), .nonoperative, 42002⟩
]
def art2890 : Article := ⟨2890,"105 CMR 157.500",art2890p0⟩

-- 105 CMR 157.510 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2891p0 : Array Rule := #[
  -- The temporary nursing service agency shall establish a procedure for annually assessing its performance under the terms of written agreements developed with health care facilities to which the agency assigns medical personnel.
  ⟨.duty, "The temporary nursing service agency", .yes, .no, "establish a procedure for annually assessing its performance under the terms of written agreements developed with health care facilities to which the agency assigns medical personnel", [], (.fact "establish a procedure for annually assessing its performance under the terms of written agreements developed with health care facilities to which the agency assigns medical personnel"), .draft, 42003⟩,
  -- This review shall include at a minimum:
  ⟨.inclusion, "This review", .yes, .no, "at a minimum", [], (.fact "at a minimum"), .review, 42004⟩,
  -- (1) reports on complaints from contracting health care facilities and their resolution;
  ⟨.statement, "", .yes, .no, "(1) reports on complaints from contracting health care facilities and their resolution;", [], (.fact "(1) reports on complaints from contracting health care facilities and their resolution;"), .nonoperative, 42005⟩,
  -- and (2) record of response to requests for assignment of medical personnel to health care facilities.
  ⟨.statement, "", .yes, .no, "and (2) record of response to requests for assignment of medical personnel to health care facilities.", [], (.fact "and (2) record of response to requests for assignment of medical personnel to health care facilities."), .nonoperative, 42006⟩
]
def art2891 : Article := ⟨2891,"105 CMR 157.510",art2891p0⟩

-- 105 CMR 157.600 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2892p0 : Array Rule := #[
  -- (A) Suspected Abuse, Theft, Tampering or Other Diversion of Controlled Substances.
  ⟨.statement, "", .yes, .no, "(A) Suspected Abuse, Theft, Tampering or Other Diversion of Controlled Substances.", [], (.fact "(A) Suspected Abuse, Theft, Tampering or Other Diversion of Controlled Substances."), .nonoperative, 42007⟩,
  -- Whenever the Agency administrator has knowledge of an incident of suspected abuse, theft, tampering or other diversion of controlled substances and has reason to believe that no written report has been filed with the Department, he or she shall immediately notify the Department's Drug Control Program and file a report in accordance with the guidelines of the Department in writing within seven days.
  ⟨.duty, "theft, tampering or other diversion of controlled substances and has reason to believe", (.both (.fact "Whenever the Agency administrator has knowledge of an incident of suspected abuse") (.fact "that no written report has been filed with the Department, he or she")), .no, "immediately notify the Department's Drug Control Program and file a report in accordance with the guidelines of the Department in writing within seven days", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "immediately notify the Department's Drug Control Program and file a report in accordance with the guidelines of the Department in writing within seven days"), .review, 42008⟩,
  -- (B) Poor Nursing Practice. The temporary nursing service agency shall notify the Board of Registration in Nursing in writing of the name, license number, and circumstances, including the date or dates of the occurrence and the names of relevant witnesses and patients;
  ⟨.duty, "Poor Nursing Practice. The temporary nursing service agency", .yes, .no, "notify the Board of Registration in Nursing in writing of the name, license number, and circumstances, including the date or dates of the occurrence and the names of relevant witnesses and patients", [], (.fact "notify the Board of Registration in Nursing in writing of the name, license number, and circumstances, including the date or dates of the occurrence and the names of relevant witnesses and patients"), .review, 42009⟩,
  -- and shall provide such other information and documentation, including but not limited to patient medical records, as the Board may require, within seven days of having knowledge of or a reasonable basis to suspect a nurse of poor nursing practice.
  ⟨.duty, "and", .yes, .no, "provide such other information and documentation, including but not limited to patient medical records, as the Board may require, within seven days of having knowledge of or a reasonable basis to suspect a nurse of poor nursing practice", [⟨"within seven days",.le,7,1,"day"⟩], (.fact "provide such other information and documentation, including but not limited to patient medical records, as the Board may require, within seven days of having knowledge of or a reasonable basis to suspect a nurse of poor nursing practice"), .review, 42010⟩,
  -- Poor nursing practice shall include failure to adhere to standards of conduct for nurses set forth at 244 CMR 9.03: Standards of Conduct for Nurses and conduct that constitutes grounds for discipline set forth in 244 CMR 7.00: Action on Complaints.
  ⟨.inclusion, "Poor nursing practice", .yes, .no, "failure to adhere to standards of conduct for nurses set forth at 244 CMR 9.03: Standards of Conduct for Nurses and conduct that constitutes grounds for discipline set forth in 244 CMR 7.00: Action on Complaints", [], (.fact "failure to adhere to standards of conduct for nurses set forth at 244 CMR 9.03: Standards of Conduct for Nurses and conduct that constitutes grounds for discipline set forth in 244 CMR 7.00: Action on Complaints"), .review, 42011⟩,
  -- (C) Alleged Violations of the Patient Abuse Law.
  ⟨.statement, "", .yes, .no, "(C) Alleged Violations of the Patient Abuse Law.", [], (.fact "(C) Alleged Violations of the Patient Abuse Law."), .nonoperative, 42012⟩,
  -- A temporary nursing service agency that receives a report of suspected abuse, neglect, mistreatment or misappropriation as defined by M.G.L. c. 111, § 72F from a health care facility with which it has or had a contract regarding any of the temporary nursing service agency's employees or former employees shall ensure that the health care facility has made a report to the Department as required.
  ⟨.duty, "A temporary nursing service agency", (.fact "that receives a report of suspected abuse, neglect, mistreatment or misappropriation as defined by M.G.L. c. 111, § 72F from a health care facility with which it has or had a contract regarding any of the temporary nursing service agency's employees or former employees"), .no, "ensure that the health care facility has made a report to the Department as required", [], (.fact "ensure that the health care facility has made a report to the Department as required"), .review, 42013⟩,
  -- If the temporary nursing agency is not able to determine that a report has been made, or the temporary nursing service agency receives such a report from one of its medical personnel or a source other than a health care facility to which it has assigned medical personnel, the temporary nursing service agency shall make a report directly to the Department in accordance with the requirements of M.G.L. c. 111, § 72G.
  ⟨.duty, "or the temporary nursing service agency receives such a report from one of its medical personnel or a source the temporary nursing service agency", (.fact "If the temporary nursing agency is not able to determine that a report has been made"), (.fact "other than a health care facility to which it has assigned medical personnel"), "make a report directly to the Department in accordance with the requirements of M.G.L. c. 111, § 72G", [], (.fact "make a report directly to the Department in accordance with the requirements of M.G.L. c. 111, § 72G"), .review, 42014⟩
]
def art2892 : Article := ⟨2892,"105 CMR 157.600",art2892p0⟩

-- 105 CMR 157.700 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2893p0 : Array Rule := #[
  -- (A) All records shall be complete, accurate, current, and available on the premises of the temporary nursing service agency for inspection and maintained in a form and manner approved by the Commissioner.
  ⟨.duty, "All records", .yes, .no, "be complete, accurate, current, and available on the premises of the temporary nursing service agency for inspection and maintained in a form and manner approved by the Commissioner", [], (.fact "be complete, accurate, current, and available on the premises of the temporary nursing service agency for inspection and maintained in a form and manner approved by the Commissioner"), .review, 42015⟩,
  -- (B) The Commissioner may visit the temporary nursing service agency to inspect the agency's records during the course of normal business hours.
  ⟨.permission, "The Commissioner", .yes, .no, "visit the temporary nursing service agency to inspect the agency's records during the course of normal business hours", [], (.fact "visit the temporary nursing service agency to inspect the agency's records during the course of normal business hours"), .draft, 42016⟩,
  -- (C) Records of the temporary nursing service agency are to be made available upon request by the Commissioner.
  ⟨.statement, "", .yes, .no, "(C) Records of the temporary nursing service agency are to be made available upon request by the Commissioner.", [], (.fact "(C) Records of the temporary nursing service agency are to be made available upon request by the Commissioner."), .nonoperative, 42017⟩
]
def art2893 : Article := ⟨2893,"105 CMR 157.700",art2893p0⟩

-- 105 CMR 157.800 https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
def art2894p0 : Array Rule := #[
  -- The provisions of 105 CMR 157.000 are severable.
  ⟨.construction, "The provisions of 105 CMR 157.000", .yes, .no, "The provisions of 105 CMR 157.000 are severable.", [], (.fact "The provisions of 105 CMR 157.000 are severable."), .review, 42018⟩,
  -- If any provision in 105 CMR 157.000 is declared unconstitutional or invalid by a court of competent jurisdiction, the validity of the remaining portions shall not be so affected.
  ⟨.ban, "the validity of the remaining portions", (.fact "If any provision in 105 CMR 157.000 is declared unconstitutional or invalid by a court of competent jurisdiction"), .no, "be so affected", [], (.fact "be so affected"), .review, 42019⟩,
  -- REGULATORY AUTHORITY 105 CMR 157.000: M.G.L. c. 111, § 72Y.
  ⟨.statement, "", .yes, .no, "REGULATORY AUTHORITY 105 CMR 157.000: M.G.L. c. 111, § 72Y.", [], (.fact "REGULATORY AUTHORITY 105 CMR 157.000: M.G.L. c. 111, § 72Y."), .nonoperative, 42020⟩
]
def art2894 : Article := ⟨2894,"105 CMR 157.800",art2894p0⟩

-- 105 CMR 158.001 https://www.mass.gov/regulations/105-CMR-15800-licensure-of-adult-day-health-programs
def art2895p0 : Array Rule := #[
  -- (A) The purpose of 105 CMR 158.000 is to set forth the licensure and suitability requirements and standards for maintenance and operation for Adult Day Health Programs.
  ⟨.purpose, "The", .yes, .no, "105 CMR 158.000 is to set forth the licensure and suitability requirements and standards for maintenance and operation for Adult Day Health Programs", [], (.fact "105 CMR 158.000 is to set forth the licensure and suitability requirements and standards for maintenance and operation for Adult Day Health Programs"), .review, 42021⟩,
  -- (B) 105 CMR 158.000 applies to the licensure of all persons who seek to or who currently own and operate Adult Day Health Programs in the Commonwealth of Massachusetts.
  ⟨.scope, "105 CMR 158.000", .yes, .no, "the licensure of all persons who seek to or who currently own and operate Adult Day Health Programs in the Commonwealth of Massachusetts", [], (.fact "the licensure of all persons who seek to or who currently own and operate Adult Day Health Programs in the Commonwealth of Massachusetts"), .review, 42022⟩,
  -- (Mass. Register #1505, 9/29/2023)
  ⟨.statement, "", .yes, .no, "(Mass. Register #1505, 9/29/2023)", [], (.fact "(Mass. Register #1505, 9/29/2023)"), .nonoperative, 42023⟩
]
def art2895 : Article := ⟨2895,"105 CMR 158.001",art2895p0⟩

-- 105 CMR 158.002 https://www.mass.gov/regulations/105-CMR-15800-licensure-of-adult-day-health-programs
def art2896p0 : Array Rule := #[
  -- 105 CMR 158.000 is adopted under the authority of M.G.L. c. 111, § 3 and St. 2011, c. 87 as amended by St. 2012, c. 239, § 21.
  ⟨.statement, "", .yes, .no, "105 CMR 158.000 is adopted under the authority of M.G.L. c. 111, § 3 and St. 2011, c. 87 as amended by St. 2012, c. 239, § 21.", [], (.fact "105 CMR 158.000 is adopted under the authority of M.G.L. c. 111, § 3 and St. 2011, c. 87 as amended by St. 2012, c. 239, § 21."), .nonoperative, 42024⟩
]
def art2896 : Article := ⟨2896,"105 CMR 158.002",art2896p0⟩

-- 105 CMR 158.003 https://www.mass.gov/regulations/105-CMR-15800-licensure-of-adult-day-health-programs
def art2897p0 : Array Rule := #[
  -- 105 CMR 158.000 will be known, and may be cited as, 105 CMR 158.000: Licensure of Adult Day Health Programs.
  ⟨.permission, "105 CMR 158.000 will be known, and", .yes, .no, "be cited as, 105 CMR 158.000: Licensure of Adult Day Health Programs", [], (.fact "be cited as, 105 CMR 158.000: Licensure of Adult Day Health Programs"), .review, 42025⟩
]
def art2897 : Article := ⟨2897,"105 CMR 158.003",art2897p0⟩

-- Check artificial fact patterns against the actual declarations above.
#eval Bench.checkAll #[art2741, art2742, art2743, art2744, art2745, art2746, art2747, art2748, art2749, art2750, art2751, art2752, art2753, art2754, art2755, art2756, art2757, art2758, art2759, art2760, art2761, art2762, art2763, art2764, art2765, art2766, art2767, art2768, art2769, art2770, art2771, art2772, art2773, art2774, art2775, art2776, art2777, art2778, art2779, art2780, art2781, art2782, art2783, art2784, art2785, art2786, art2787, art2788, art2789, art2790, art2791, art2792, art2793, art2794, art2795, art2796, art2797, art2798, art2799, art2800, art2801, art2802, art2803, art2804, art2805, art2806, art2807, art2808, art2809, art2810, art2811, art2812, art2813, art2814, art2815, art2816, art2817, art2818, art2819, art2820, art2821, art2822, art2823, art2824, art2825, art2826, art2827, art2828, art2829, art2830, art2831, art2832, art2833, art2834, art2835, art2836, art2837, art2838, art2839, art2840, art2841, art2842, art2843, art2844, art2845, art2846, art2847, art2848, art2849, art2850, art2851, art2852, art2853, art2854, art2855, art2856, art2857, art2858, art2859, art2860, art2861, art2862, art2863, art2864, art2865, art2866, art2867, art2868, art2869, art2870, art2871, art2872, art2873, art2874, art2875, art2876, art2877, art2878, art2879, art2880, art2881, art2882, art2883, art2884, art2885, art2886, art2887, art2888, art2889, art2890, art2891, art2892, art2893, art2894, art2895, art2896, art2897]

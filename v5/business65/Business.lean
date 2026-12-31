import Std
namespace MA.Business65.Business
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section14E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section26E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section26G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-303
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-304
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-305
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-308
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-310
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-311
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-501
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-502
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-511
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-512
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-513
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-514
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-531
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-532
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-307
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-411
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-412
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-413
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-505
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-605
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-329
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-330
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-402
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-403
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-407
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-408
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-701
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-702
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-703
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-704
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-705
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-706
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-707
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-708
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-709
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-801
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-802
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-803
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-804
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-805
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-806
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-807
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-808
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article9/Section9-809
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter107/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section203A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section301
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section302
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section303
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section304
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section305
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section306
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section401
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section402
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section403
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section404
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section405
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section406
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section407
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section407A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section408
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section409
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section410
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section412
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section413
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section414
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter95/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter95/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter95/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter95/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter96/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter96/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter96/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter97/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter99/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter99/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter99/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter99/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter133/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter133/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter133/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter134/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter134/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter134/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter134/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter134/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter135/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter143/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter143/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter143/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter153/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter154/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter154/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter154/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter154/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter154/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter182/Section9


-- Registration of containers, trade names and licensed uses.
--@ 30162 30164 30169 30174 | 牛奶瓶可分别落入饮料容器及奶罐定义，两条登记公告各四周，出租毛巾仅三周且允许本地发行流通报刊 | 固定符合双重职业、永久标记、两机关申请与分别付费，按每周恰一次连续刊登核对公告义务，不假定欠公告必使登记无效
theorem noticeMedia (weeks : Nat) (publishedHere circulates : Bool) :
    let bottle := publishedHere ∧ weeks≥4
    let towel := circulates ∧ weeks≥3
    (towel ∧ ¬bottle ↔ circulates ∧ weeks≥3 ∧ (¬publishedHere ∨ weeks=3)) := by grind

--@ 30164 30165 30166 | 可退押金不算向登记人买断，无书面许可的饮料商灌售触发禁止和初步证明，真正购入时两条一同排除 | 确属§17登记容器，固定灌装意图出售，有偿仅分真正买断及返还即退款押金，非最终有罪
theorem refundableDeposit (charged deposit written : Bool) :
    let purchase := charged ∧ ¬deposit
    let prohibition := ¬written ∧ ¬purchase
    let primaFacie := ¬purchase ∧ ¬written
    (prohibition ∧ primaFacie ∧ charged ↔ charged ∧ deposit ∧ ¬written) := by grind

--@ 30162 30165 30169 30170 | 同一奶瓶双登记且所有人仅口头同意灌售时，奶罐条的无同意门不触发，饮料条的书面门仍阻断 | 非买断，口头与书面均指覆盖本用途的有效意思，固定奶瓶容器及§21登记，不把单条不禁止当作全局许可
theorem milkBottle (oral written : Bool) :
    let milkBan := ¬(oral ∨ written)
    let beverageBan := ¬written
    (beverageBan ∧ ¬milkBan ↔ oral ∧ ¬written) := by grind

--@ 30168 30173 30171 | 合格投诉并已发令搜得登记物，两条交还文字在奶罐未认定故意违法时分开 | 比较饮料瓶和另案奶罐，均已调查询问，后案只涉未经同意涂改，排除§22和24另因，不论宪法搜查门
theorem ownerReturn (recovered inquiry intentional consent : Bool) :
    let vesselReturn := recovered ∧ inquiry
    let milkReturn := vesselReturn ∧ intentional ∧ ¬consent
    (vesselReturn ∧ ¬milkReturn ↔ recovered ∧ inquiry ∧ (¬intentional ∨ consent)) := by grind

--@ 30170 30171 30179 | 单件登记奶罐未经同意使用不因缺故意毁损而免§22，单次再犯罚金上限是首犯的两倍 | 只考单件罚金路径，§23限故意涂损，§22另有占有初证不据此定罪
theorem canMisuse (useCan marked consent : Bool) (fine : Nat) :
    let useBan := useCan ∧ ¬consent
    let deface := marked ∧ ¬consent
    ((useBan ∧ ¬deface ∧ fine≤10 ∧ ¬(fine≤5)) ↔
      useCan ∧ ¬consent ∧ ¬marked ∧ 6≤fine ∧ fine≤10) := by grind

--@ 30174 30175 30176 30180 | 酒店有效租期内准客人使用已登记毛巾不豁免故意去标，首犯最低十元而再犯最低二十 | 不走其他场地使用例外，同一人许可使用且亲自去标，无业主书面授权，只比较罚金路径
theorem linenException (lease guest wilful : Bool) (amount : Nat) :
    let allowedUse := lease ∧ guest
    let first := 10≤amount ∧ amount≤50
    let repeatFine := 20≤amount ∧ amount≤100
    (allowedUse ∧ wilful ∧ first ∧ ¬repeatFine ↔
     lease ∧ guest ∧ wilful ∧ amount≥10 ∧ amount<20) := by grind

--@ 30181 30184 30185 | 合伙名称含现任合伙人真姓可免别名登记，沿用前合伙人名字仍须其本人或法定代理书面同意 | 本州普通合伙，同一商号另含前合伙人姓名，非信托及其他例外
theorem priorPartner (surname former representative : Bool) :
    let mustFile := ¬surname
    (¬mustFile ∧ ¬(former ∨ representative) ↔
     surname ∧ ¬former ∧ ¬representative) := by grind

--@ 30184 | 两处办事处分别备案只续其一会分化效力，原证满四年仍营业且未续则失效 | 原证同日，均属适用城市，考察第四周年后未满第八周年，及时续期为输入
theorem separateOffices (elapsed : Nat) (a b : Bool) (bound : elapsed<8) :
    let live := fun renewed : Bool => elapsed<4 ∨ renewed ∧ elapsed<8
    ((live a ∧ ¬live b) ∨ (live b ∧ ¬live a)) ↔
    elapsed≥4 ∧ a≠b := by grind

--@ 30182 30183 30177 | 非公司合伙冒称公司与非联邦商家冒用政府词各可独立触发罚则，罚金超过二百非此条授权 | 固定普通非联邦合伙销售商品，非第180章公司，单项成立只论罚金，州展览名另计
theorem titlePenalty (incorporated federalLabel : Bool) (fine : Nat) :
    ((incorporated ∨ federalLabel) ∧ ¬(incorporated ∧ federalLabel) ∧ fine≤200) ↔
    incorporated≠federalLabel ∧ fine<201 := by grind

--@ 30163 | 未发表或未奉献作品任一属性可触发控制人许可公演禁令，场所是否持证不添额外门 | 固定明知且在其控制的公共娱乐场所允许演出，只测本条文本，未处理联邦版权先占
theorem stagePermission (unpublished undedicated consent licensed : Bool) :
    let textBan := (unpublished ∨ undedicated) ∧ ¬consent
    (textBan ∧ ¬(licensed ∧ textBan) ↔
      ¬licensed ∧ ¬consent ∧ (unpublished ∨ undedicated)) := by grind

-- Uniform electronic transactions.
--@ 30260 30261 30262 30263 | 生效日前制作的双方电子交易记录仍可因之后收存进入时间范围，但单方同意或纯家庭法事务不足 | 两人同一交易，类别只比较普通商业与家庭法分别管辖的部分，无其他时间事件和排除，不推接受其他交易
theorem legacyRecord (received stored consentA consentB domestic : Bool) :
    let dateGate := received ∨ stored
    (dateGate ∧ consentA ∧ consentB ∧ ¬domestic ∧ ¬received ↔
     stored ∧ consentA ∧ consentB ∧ ¬received ∧ ¬domestic) := by grind

--@ 30260 30265 30267 | 电子动作归属于本人仍不足以充当签名，还须与记录相连并具签署意思 | 固定由本人采取的电子符号过程，法律要求签字，只测该形式效力，不判断实质合意
theorem signingIntent (own attached logicallyLinked intent : Bool) :
    let signature := own ∧ (attached ∨ logicallyLinked) ∧ intent
    (own ∧ ¬signature ↔ own ∧ ((¬attached ∧ ¬logicallyLinked) ∨ ¬intent)) := by grind

--@ 30265 30266 30256 | 系统已收而书面交付门未过可同时成立，阻止打印或存储任一即够，已读不必 | 适用且当事人无另约，进入指定可取系统，可留存唯一障碍为发送人限制；假定不涉及联邦消费者另门
theorem blockedCopy (entered processable printBlock saveBlock readByHuman : Bool) :
    let received := entered ∧ processable
    let delivered := received ∧ ¬(printBlock ∨ saveBlock)
    (received ∧ ¬delivered ∧ ¬readByHuman ↔
     entered ∧ processable ∧ (saveBlock ∨ printBlock) ∧ ¬readByHuman) := by grind

--@ 30251 30255 | 自动系统能形成合同不排除个人输入错误救济；已无纠错机会且及时通知并妥处对价，若曾受益即失第2项 | 个人与对方电子代理，其他成立条件独立具备，排除程序不遵守通道，通知含无意受约
theorem benefitBreaksAvoidance (automatic prompt returned used : Bool) :
    let avoids := automatic ∧ prompt ∧ returned ∧ ¬used
    ((automatic ∧ prompt ∧ returned ∧ ¬avoids) ↔
     used ∧ automatic ∧ prompt ∧ returned) := by grind

--@ 30251 | 约定查错程序只有一方遵循且另一方遵循即可发现时，受保护方恰一人；双方均未遵循不产生双向撤避 | 固定传送确有错误，程序已约定且相同检测力，仅§10(1)
theorem asymmetricError (a b detects : Bool) :
    let first := a ∧ ¬b ∧ detects
    let second := b ∧ ¬a ∧ detects
    ((first ∨ second) ↔ detects ∧ a≠b) ∧ ¬(first ∧ second) := by grind

--@ 30253 30254 | 单面电子支票不满足留存要求，证据仍不得仅据电子形式排除 | 依法需保留支票，可访问、正面准确，排除后来特别法及机关附加要求，不排除其他证据异议
theorem checkImage (front back accessible solelyElectronic : Bool) :
    let preserved := front ∧ back ∧ accessible
    (front ∧ accessible ∧ ¬preserved ∧ solelyElectronic ↔
      front ∧ accessible ∧ ¬back ∧ solelyElectronic) := by grind

--@ 30257 | 若仅具备普通电子票据属性，仍缺发行人明确同意，不进可转让记录门；取得控制亦不消灭应请提供证明义务 | 假设纸本会属票据，系统已可靠证明控制，持有人无另约，针对执行请求
theorem controlProof (issuer asked proof : Bool) :
    (issuer ∧ ¬(asked → proof=true)) ↔ issuer ∧ asked ∧ ¬proof := by grind

--@ 30258 30259 30260 | 属州长领导的行政部门时制定电子保存办法须含信息技术部门，另定互操作层级标准的裁量不能补其缺位 | 只比行政部门与非行政且非立法司法的州机关，其余两机关均已参与，层级标准适宜且另行设定
theorem agencySelection (executive technology tiered : Bool) :
    let processOK := executive → technology=true
    (tiered ∧ ¬processOK ↔ tiered ∧ executive ∧ ¬technology) := by grind

-- Marks.
--@ 30268 30284 | 连续两年未用只是初证，若无不再使用意思且未丧失标识意义，不能只因该期间推出已弃用并获法院认定 | 两项弃用路径封闭，分别约定最终事实，不排除其他注销事由
theorem abandonmentProof (years : Nat) (intent loss : Bool) :
    let abandoned := (0<years ∧ intent) ∨ loss
    (years≥2 ∧ ¬abandoned ↔ 2≤years ∧ ¬intent ∧ ¬loss) := by grind

--@ 30270 30284 | 欺诈取得注册经法院认定后可无已证明损失而须注销，另付损害按因果损失而定 | 固定登记人故意欺诈且法院认定，损失取非负整元，无其他损失
theorem fraudulentMark (fraud finding : Bool) (injury : Nat) :
    ((fraud ∧ finding) ∧ ¬(fraud ∧ 0<injury)) ↔
    fraud ∧ finding ∧ injury=0 := by grind

--@ 30271 30273 | 只在第12(ii)款标签仿冒路径，禁令请求不需要额外混淆意图，但正额利润或损害救济缺意图或均无数额即受阻 | 已满足州内销售用途等，注册人资格齐备，排除(i)独立依据及普通法抗辩，法院裁量不预测
theorem labelIntent (imitates localSale intent : Bool) (damages profits : Nat) :
    let claim := imitates ∧ localSale
    let potentialMonetary := claim ∧ intent ∧ damages+profits>0
    (claim ∧ ¬potentialMonetary ↔ imitates ∧ localSale ∧ (¬intent ∨ (damages=0 ∧ profits=0))) := by grind

--@ 30272 30275 | 无竞争和混淆仍可能以商誉受损或显著性淡化可能请求禁令，善意普通法权利得保留 | 有效普通法商标，固定不竞争且不混淆，区分救济根据与必准
theorem goodwillGround (goodFaith harm dilute : Bool) :
    (goodFaith ∧ (harm ∨ dilute) ∧ ¬(harm ∧ dilute)) ↔
    goodFaith ∧ harm≠dilute := by grind

--@ 30277 | 在世个人署名书面同意与纯姓氏显著性是独立注册门，五年连续使用证据不能替代书面同意 | 两项均涉，显著性只通过主管机关决定采纳的五年证明，其他事由已排除
theorem surnameConsent (years : Nat) (credit consent : Bool) :
    let distinct := 5≤years ∧ credit
    (distinct ∧ ¬(consent ∧ distinct) ↔
     5≤years ∧ credit ∧ ¬consent) := by grind

--@ 30280 30275 | 注册证对指定商品的专用权初证仍可与善意普通法抗辩并存 | 已有证书并提交，未超证书条件限制，只看抗辩可提出，未判胜诉
theorem registrationDefense (specified goodFaith introduced : Bool) :
    let evidence := specified ∧ introduced
    (evidence ∧ ¬(evidence ∧ ¬goodFaith) ↔
      introduced ∧ specified ∧ goodFaith) := by grind

def preservedAssignment (recordMonth purchaseMonth : Nat) :=
  recordMonth≤3 ∨ recordMonth<purchaseMonth

--@ 30282 30283 | 商标转让登记对抗后续有偿无通知购买人有两个独立时间出口，在登记已可公开查阅的样本中改作同时要求恰漏两个方向 | 随商誉书面转让，确已登记，月份均在整周年对应日，后购在登记前才论三个月挽救
theorem assignmentAlternatives (r p : Nat) (available : Bool) :
    (available ∧ preservedAssignment r p ∧ ¬(r≤3 ∧ r<p)) ↔
    available ∧ ((p≤r ∧ r≤3) ∨ (3<r ∧ r<p)) := by unfold preservedAssignment; grind

--@ 30274 30284 | 法院注销诉讼不得列秘书为被告但须通知且可介入；登记人直接自愿注销并无该诉讼通知步骤 | 只看两个独立来源的注销程序，未排除其他通知
theorem cancellationProcedure (voluntary caseFiled joined notified : Bool) :
    let civilProcess := caseFiled ∧ ¬joined ∧ notified
    (voluntary ∧ caseFiled ∧ ¬civilProcess ↔
     voluntary ∧ caseFiled ∧ (joined ∨ ¬notified)) := by grind


def offerHere (origin directed received : Bool) := origin ∨ (directed ∧ received)
def territorialSeller (sell buy localReply earlierAway : Bool) :=
  sell ∨ (buy ∧ localReply ∧ earlierAway = false)
--@ 30214 30187 30210 | 本州发出买约足以让买方反欺诈条款适用，卖方无本州卖约且已先在外州传达承诺时本项卖方民事连结仍缺 | §414(a)–(d)普通直接交易，排除媒体及其他要约
theorem buyerLink (origin directed received localReply earlierAway : Bool) :
    (offerHere origin directed received ∧
     ¬territorialSeller false (origin || (directed && received)) localReply earlierAway ↔
     (origin ∨ (directed ∧ received)) ∧ (localReply = false ∨ earlierAway)) := by
  simp [offerHere,territorialSeller] <;> grind

--@ 30214 | 本州出版发行中州外份额恰三分之二不触发排除，增一份并相应减州内一份即触发 | 前十二个月固定3k份，合格经常有偿发行，k正
theorem newspaper (k : Nat) (h : 0 < k) :
    ¬(2*(3*k) < 3*(2*k)) ∧ 2*k+1 ≤ 3*k ∧ 2*(3*k) < 3*(2*k+1) := by omega

--@ 30188 30214 | 双方均不在州内且无本州要约，收费证券建议的欺诈仍可由本州实施关键行为连结 | §102两路径及§414(f)，付费且主要针对证券咨询，非仅行为地推断欺诈
theorem paidAdvice (instrument scheme practice : Bool) :
    ((instrument ∧ (scheme ∨ practice)) ∧ ¬territorialSeller false false false false ↔
     (scheme ∧ instrument) ∨ (practice ∧ instrument)) := by
  simp [territorialSeller] <;> grind

def misstatement (untrue necessaryOmission : Bool) := untrue ∨ necessaryOmission
def privateFraud (untrue omitted aware ignorance diligent : Bool) :=
  misstatement untrue omitted ∧ aware = false ∧ ¬(ignorance ∧ diligent)
--@ 30187 30210 | 法定重大失实或必要遗漏已具备时，买者知情或卖方完成双重举证恰阻断本项赔偿 | §101(2)与§410(a)(2)同一手交易，已借该陈述售出，Marram 不另加实际信赖，未判行政制裁
theorem saleDefense (untrue omitted aware ignorant diligent : Bool) :
    (misstatement untrue omitted ∧ ¬privateFraud untrue omitted aware ignorant diligent ↔
     (untrue ∨ omitted) ∧ (aware ∨ (ignorant ∧ diligent))) := by
  unfold privateFraud misstatement
  grind

--@ 30210 | 同一违法卖方的董事与普通雇员均未完成免责时，连带责任差异恰在雇员未实质协助 | 仅§410(b)所述身份，无其他控制权，两人事实抗辩取相同值
theorem assistingStaff (aid ignorant diligent : Bool) :
    ((¬(ignorant ∧ diligent)) ∧ ¬(aid ∧ ¬(ignorant ∧ diligent)) ↔
      aid = false ∧ (ignorant = false ∨ diligent = false)) := by grind

def repurchaseGate (holds accept writtenReject : Bool) (days years : Nat) :=
  years ≤ 4 ∧ (if holds then accept = true else writtenReject = true) ∧ days ≤ 30
--@ 30210 | 发现后四年内且30日内作出单一明确回应时，通过持有与已售两类起诉门之一但不会同时通过 | §410(e)诉前合规书面要约，整年整日，接受或书面拒绝，未断言存在可诉损失
theorem contraryResponses (d y : Nat) (a : Bool) :
    ((repurchaseGate true a (!a) d y ∨ repurchaseGate false a (!a) d y) ↔
     d ≤ 30 ∧ y ≤ 4) ∧
    ¬(repurchaseGate true a (!a) d y ∧ repurchaseGate false a (!a) d y) ∧
    ¬repurchaseGate true false false d y ∧ ¬repurchaseGate false false false d y := by
  cases a <;> simp [repurchaseGate] <;> omega

--@ 30210 | 处置价恰为原价且两者分别计息三年与一年时，差额等于两年单利 | §410(a)金额乘100，费用与收入均取零，不作复利或零以下截断
theorem disposal (price : Nat) :
    (100*price+6*3*price)-(100*price+6*price) = 12*price := by omega

def placement (invest paid disallowed : Bool) (people lead : Nat) :=
  people ≤ 25 ∧ invest ∧ (paid = false ∨ (5 ≤ lead ∧ disallowed = false))
--@ 30200 30201 30189 30194 | 单人各一邀且无本州营业地时，私募交易豁免与经纪商仍须本人注册并存的区间恰为16至25人且满足投资及报酬门 | §§401(c)、402(b)(9)，滚动十二个月非机构人士，不适用其他豁免、联邦覆盖或调整，假设从业构成经纪业务
theorem placementGap (n lead : Nat) (invest paid blocked : Bool) :
    (placement invest paid blocked n lead ∧ ¬(n ≤ 15) ↔
     16 ≤ n ∧ n ≤ 25 ∧ invest ∧ (paid = false ∨ (4 < lead ∧ blocked = false))) := by
  unfold placement
  grind

--@ 30200 30201 | 每位恰收两邀时，按人数误算经纪门槛漏掉八至十五人的分支 | 两类计数同一十二个月，非机构无佣金，投资信念成立，未触发其他排除
theorem twiceOffered (p : Nat) :
    (placement true false false p 0 ∧ 15 < 2*p ∧ p ≤ 15 ↔ 8 ≤ p ∧ p ≤ 15) := by
  simp [placement] <;> omega

--@ 30194 30199 30202 | 联邦覆盖基金不因免州证券注册而免通知效期门，已到州但未到联邦生效日时尚未起效，亦排除一般宣传材料要求 | §306(a)未另注册且无§402豁免、非单位信托、齐件含同意与2000美元、无展期，期末前，§403首句
theorem fundNotice (atState federal today : Nat) (reg exempt covered : Bool) :
    ((¬reg ∧ ¬exempt ∧ (reg ∨ exempt ∨ covered) ∧ today ≥ atState ∧
       today < max atState federal ∧ ¬(¬exempt ∧ ¬covered)) ↔
      ¬reg ∧ ¬exempt ∧ covered ∧ atState ≤ today ∧ today < federal) := by
  cases reg <;> cases exempt <;> cases covered <;> simp <;> omega

--@ 30204 30210 30194 | 注册合规仍向潜在客户误称州已认可证券价值，独立触发§410(a)(1)中的§405(b)分支 | 已售给该客户，误导性表述违反§405(a)实质，非§410(a)(2)举证
theorem meritClaim (registered exempt covered misleads : Bool) :
    ((registered ∨ exempt ∨ covered) ∧
     (¬(registered ∨ exempt ∨ covered) ∨ misleads) ↔
     misleads ∧ (registered ∨ exempt ∨ covered)) := by grind


def agentEffective (receipt noonDay : Nat) (broker issuer beforeExpiry : Bool) :=
  receipt + 30 ≤ noonDay ∧ (broker ∨ issuer) ∧ beforeExpiry
--@ 30189 30190 30213 | 以投邮代收讫会在哪些正午提前承认代理注册效力，精确区间还取决于所属与年末失效 | 无否决、未决、提前或推迟，普通独立申请人，同一到期界，broker 为本章已注册者
theorem prematureAgent (sent got day : Nat) (dealer issuer live : Bool) :
    (agentEffective sent day dealer issuer live ∧ ¬agentEffective got day dealer issuer live ↔
     (dealer ∨ issuer) ∧ live ∧ sent+30 ≤ day ∧ day < got+30) := by
  unfold agentEffective
  grind

--@ 30191 30192 | 注册顾问已及时更正重大错误仍可缺少交易前书面说明，豁免须规则许可且客户书面放弃 | §203(d)无先前§201(b)通知，§203A(b)书面推荐且假定仅有口头披露
theorem adviserCorrection (prompt permit signedWaiver : Bool) :
    (prompt ∧ ¬(permit ∧ signedWaiver) ↔
     (prompt ∧ ¬permit) ∨ (prompt ∧ ¬signedWaiver)) := by grind

def coordination (d bd : Nat) (waiveFile waivePrice stopOrder proceeding : Bool) :=
  ¬stopOrder ∧ ¬proceeding ∧ (waiveFile ∨ 10 ≤ d) ∧ (waivePrice ∨ 2 ≤ bd)
--@ 30195 30198 30197 | 豁免两项等待仍受停止令和待决程序阻却；登记既生效后的首年仅按停止令暂停，两者的差别恰是仅有待决 | 联邦同期协调§302(c)与§304(g)、§305，价在范围内，无撤销等他因
theorem stopOrderPhase (d bd : Nat) (stopOrder proceeding : Bool) :
    (¬coordination d bd true true stopOrder proceeding ∧ ¬stopOrder ↔
     proceeding ∧ ¬stopOrder) ∧
    (coordination d bd false false stopOrder proceeding ↔
     9 < d ∧ 1 < bd ∧ ¬stopOrder ∧ ¬proceeding) := by
  unfold coordination
  grind

--@ 30196 30210 | 仅核确认及付款前履行招股书条件会漏掉更早的非公开首次书面要约或交付，从而漏掉法定责任事由 | 有生效§303(d)条件并已售给对方，按事件时点，允许同时，§410(a)(1)
theorem prospectus (written confirmation payment delivery sent : Nat) :
    (sent ≤ min confirmation payment ∧
       min (min written confirmation) (min payment delivery) < sent ↔
     sent ≤ confirmation ∧ sent ≤ payment ∧ (written < sent ∨ delivery < sent)) := by omega

--@ 30193 30198 30207 | 临时停止行为令书面请求后排期，第16至20日仍可及时；两种注册简易措施已逾，已知事由程序另守30日 | §204暂停撤销、§305停止令、§407A临时令，排期非实际开庭，已知事由自注册生效另算
theorem calendarOrders (opened setAfterRequest : Nat) :
    ((opened ≤ 30 ∧ setAfterRequest ≤ 20 ∧
     ¬(opened ≤ 30 ∧ setAfterRequest ≤ 15)) ↔
     opened ≤ 30 ∧ 16 ≤ setAfterRequest ∧ setAfterRequest ≤ 20) := by omega

--@ 30203 30209 30212 | 提交重大误导性陈述的表面禁令不同于刑责，故意且知情仍须考虑善意遵循有效形式的保护 | 只分层审查要件，不预设善意与故意事实可共存，§412(e)后废不当然失保护
theorem filingKnowledge (material willful knowing followsGoodFaith : Bool) :
    (material ∧ ¬(material ∧ willful ∧ knowing ∧ ¬followsGoodFaith) ↔
     material ∧ (¬willful ∨ ¬knowing ∨ followsGoodFaith)) := by grind

--@ 30202 30209 30210 | 发行人宣传令仅约束提交，不得要求事先认可时，不会触发专以此类事先认可令为条件的赔偿分支或该令本身刑罚 | §403第二句所及发行人令，不扩大至所有对象，其他独立责任不论
theorem literatureOrder (requiresPreapproval penalized breach : Bool)
    (lawful : ¬requiresPreapproval ∧ ¬penalized) :
    ¬((breach ∧ requiresPreapproval) ∨ (breach ∧ penalized)) := by grind

--@ 30205 30213 | 登记册可查不当然开放底层信息，同一工作人员私利使用两类信息仅未公开者受此禁令 | 列入册项本身公开，底层是否已公开为参数，限所获资料
theorem privateUse (benefit rulesRelease otherPublic : Bool) :
    (benefit ∧ ¬(rulesRelease ∨ otherPublic) ↔
      benefit ∧ rulesRelease = false ∧ otherPublic = false) := by grind

--@ 30206 | 主张特权后仍被强制作证仅就相关事项有免诉，证中伪证或藐视不在内 | §407(d)自然人，区分证言行为与相关原交易
theorem witnessException (claimed compelled perjury contempt : Bool) :
    ((claimed ∧ compelled) ∧ ¬(claimed ∧ compelled ∧ ¬(perjury ∨ contempt)) ↔
     claimed ∧ compelled ∧ (perjury ∨ contempt)) := by grind

--@ 30208 30206 | 调查传票执行与禁令两种诉请共用县域联系，已有或将有违规表象仍可能无拒绝传票事实 | 专看州务卿申请窗口，非必然签发，§408不得令其担保
theorem venueOverlap (found lives trades occurred imminent defies : Bool) :
    ((found ∨ lives ∨ trades) ∧ (occurred ∨ imminent) ∧
      ¬((found ∨ lives ∨ trades) ∧ defies) ↔
      (occurred ∨ imminent) ∧ ¬defies ∧ (found ∨ lives ∨ trades)) := by grind


def takeRatio (shares options outstanding : Nat) := outstanding + options < 10*(shares+options)
--@ 30218 | 本人可立即行使新增期权的分子分母须同调，单加分子误报收购比率的精确区间 | §1本州目标公司，各100股既有发行，期权标的未发行，单一要约人，未触发六项排除
theorem optionInflation (p o : Nat) :
    (100 < 10*(p+o) ∧ ¬takeRatio p o 100 ↔
     11 ≤ p+o ∧ 10*p + 9*o ≤ 100) := by unfold takeRatio; omega

--@ 30218 30219 | 持股及取得已超门且持有人满25，仅无影响控制目的不足使§10(a)(2)豁免可用，尚须无该效果 | 只论可另下规则或命令，年内同类全接受增持超2%，其余例外排除
theorem neutralAcquisition (holders : Nat) (purpose effect : Bool) :
    (¬(holders < 25) ∧ ¬purpose ∧ ¬(¬purpose ∧ ¬effect) ↔
      25 ≤ holders ∧ ¬purpose ∧ effect) := by grind

--@ 30221 30229 30223 | 本州受监管银行一方触发即时移送，联邦审批排除会使本章备案移送链不适用 | §12(b)所列主体且另一方非银行，排除(d)等其他豁免，以实际收到§2备案为前提
theorem bankBid (federalApproval filed stateBank : Bool) :
    (stateBank ∧ ¬(¬federalApproval ∧ filed ∧ stateBank) ↔
     stateBank ∧ (federalApproval ∨ ¬filed)) := by grind

--@ 30220 30229 | 保险受管一方与银行受管另一方可在字面同时命中两机关措辞，移送仍受本章适用与备案限制 | §11限定本节的替代，§8移送，非断言其他条或职权冲突
theorem regulatoryPair (insurance bank filed excluded : Bool) :
    ((insurance ∧ ¬excluded) ∧ (bank ∧ filed ∧ ¬excluded) ↔
     bank ∧ insurance ∧ ¬excluded ∧ filed) := by grind

def bidFile (start filing fee age interimAge : Nat) (interim : Bool) :=
  filing = start ∧ fee = 1000 ∧ (age ≤ 90 ∨ (interim ∧ interimAge ≤ 90))
--@ 30223 30225 | 起始日齐缴千元且有三年年报，最近财报超九十日时还需合格中期报表 | §4无联邦文件替代，已公告并向两方交付，日龄为期末距备案，其他资料均备
theorem staleReport (day fee age update : Nat) (supp : Bool) (h : age > 90) :
    (bidFile day day fee age update supp ↔ fee = 1000 ∧ supp ∧ update < 91) := by
  unfold bidFile
  grind

--@ 30225 30226 | 初始披露已含拟用材料仍须在首次发布、使用或寄送的最早日另行备案及互交 | §2允许日起的新征集材料，固定三事皆发生且不早于起始
theorem bidCirculation (post use send filed exchanged : Nat) :
    (filed = min post (min use send) ∧ exchanged = min post (min use send) ↔
     filed = exchanged ∧ filed ≤ post ∧ filed ≤ use ∧ filed ≤ send ∧
      (filed = post ∨ filed = use ∨ filed = send)) := by omega

--@ 30223 30227 | 目标方第五日申请，第十日下令，若从下令日再给20及45日会在两个阶段同时误收 | §2获裁量下令，§6开听、裁决均从备案算，按章文字计时
theorem hearingBase (started decided : Nat) :
    (started ≤ 10+20 ∧ decided ≤ 10+45 ∧ ¬(started ≤ 20) ∧ ¬(decided ≤ 45) ↔
      21 ≤ started ∧ started ≤ 30 ∧ 46 ≤ decided ∧ decided ≤ 55) := by omega

--@ 30227 30223 | 要约人备案费足以覆盖目标方申请费及被要求的押金两者，恰等仅在要求上限 | 不等同于押金最终耗用，未计其他支出
theorem hearingDeposit (amount : Nat) (h : amount ≤ 750) :
    250 + amount ≤ 1000 ∧ (250 + amount = 1000 ↔ amount = 750) := by omega

--@ 30228 | 两人按二比一交存，全数的三分之二收购，先到先得与按比例在总量相等下逐户均不同 | 投入6k、3k，买6k，余已发行股不交存，无零头，仅州章文本
theorem proration (k : Nat) (h : 0 < k) :
    4*k+2*k=6*k ∧ 3*(4*k) = 2*(6*k) ∧ 3*(2*k)=2*(3*k) ∧
    6*k ≠ 4*k ∧ 0 ≠ 2*k := by omega

--@ 30228 30230 | 违反全体同待要求的购买，适格出售人正损害额可来自买时或现时较高价值，民事提起受先届满日约束 | §9(a)(c)，违反与购买关联已定，非撤销路径，整月对应周年边界
theorem bidderDamages (thenValue nowValue paidNow actAge foundAge : Nat) :
    (0 < max thenValue nowValue - paidNow ∧ actAge < 36 ∧ foundAge < 12 ↔
     (paidNow < thenValue ∨ paidNow < nowValue) ∧ max actAge (foundAge+24) < 36) := by omega

def residentGate (holders maH shares maS : Nat) :=
  200 ≤ holders ∧ (holders < 10*maH ∨ shares < 10*maS)
--@ 30231 30239 | 本外州控制股份章都可一名单独足额、另一恰一成，且200位记名人临界仍纳入 | 两家分别符合组织及州内业务联系者，外州含四季之一领先门，按法定记录日及排除调整
theorem controlResidents (maH maS : Nat) :
    (residentGate 200 maH 1000 maS ∧ ¬(20 < maH ∧ 100 < maS) ↔
     (maH ≤ 20 ∧ 101 ≤ maS) ∨ (21 ≤ maH ∧ maS ≤ 100)) := by
  unfold residentGate
  omega

--@ 30231 30239 | 仅本州有实质资产而总部外置时无法满足外州公司联系门，四季之一州内员工数领先替代资产领先也不能补足 | 分开两类发行人，居民及人数均满足，雇员、资产按法定合并口径
theorem corporateNexus (office substantial staff assets : Bool) :
    ((office ∨ substantial) ∧ ¬(office ∧ (staff ∨ assets)) ↔
      (¬office ∧ substantial) ∨ (office ∧ ¬staff ∧ ¬assets)) := by grind

--@ 30232 30240 | 1988起本州默入外州明入，均无章程细则时只在本州新分支适用，旧分支还可依董事会表决 | §2各自合格收购、无其他选入或退出，旧表决及时并合法，外州章仅作同事实比较
theorem optInEra (year : Nat) (board enters exits : Bool) :
    ((if year < 1988 then (enters ∨ board) else ¬exits) ∧ ¬enters ↔
     ¬enters ∧ ((year < 1988 ∧ board) ∨ (1988 ≤ year ∧ ¬exits))) := by
  split <;> grind

def demandValid (done written fundingDetails together expense : Bool) :=
  (done ∨ written) ∧ (¬done → fundingDetails) ∧ together ∧ expense
--@ 30233 30234 30241 30242 | 尚未成交且已善意书面报价，未经财力详述或未随状书面请求、承担合理费用，均不能走特别会议强制召集路径 | 两章§§3–4其他内容、交付、身份满足，费用不含公司反对开支
theorem specialDemand (done written funding together expense : Bool) :
    (demandValid done written funding together expense ↔
      together ∧ expense ∧ (done ∨ (written ∧ funding))) := by
  unfold demandValid
  grind

--@ 30234 30242 | 要求至少等30天且无书面延后时，通知最晚第30天仍有可行开会日 | 两章有效请求后十日内已召集，还须尽速通知，单验20及30至50日硬约束
theorem meetingWindow (notice : Nat) :
    ((∃ day : Nat, notice+20 ≤ day ∧ 30 ≤ day ∧ day ≤ 50) ↔ notice ≤ 30) := by
  constructor
  · rintro ⟨day,h1,h2,h3⟩
    omega
  · intro h
    exact ⟨50,by omega,by omega,by omega⟩

--@ 30238 30245 30232 30240 | 两章均保留其他合法修约权，修订已排除适用也不会追溯改变先前收购 | 原来均适用，均合法退出，按收购相对生效的时刻，避开同瞬间
theorem trustAmendment (effective first second : Nat) (lawful : Bool) :
    (lawful ∧ ¬(lawful ∧ effective < first) ∧ (lawful ∧ effective < second) ↔
     lawful ∧ first ≤ effective ∧ effective < second) := by grind

--@ 30248 30247 30246 | 连续有13-G资格改变三年禁令的持股触发区间为5%至不足15%，人数未达200时差异消失 | 合格境内公司，整百分数，新股东无历史路径，无其余§2排除、§1例外及祖父条款，年限内
theorem statusWindow (percent holders : Nat) :
    ((¬(holders < 200) ∧ 5 ≤ percent) ∧ ¬(¬(holders < 200) ∧ 15 ≤ percent) ↔
      200 ≤ holders ∧ 5 ≤ percent ∧ percent < 15) := by omega

--@ 30246 | 两个例外分别剔除特定高管兼董事及计划的股数、剔除利害股东股数，书面同意不能代替后者开会 | 交易开始100股，剔除10股后持80，其他20中14同意，董事会仅事后批准，未变股本
theorem votingPool (meeting : Bool) :
    (90*90 > 100*80) ∧ (3*14 ≥ 2*20) ∧
    ((100*80 ≥ 90*90 ∨ (meeting ∧ 3*14 ≥ 2*20)) ↔ meeting) := by
  cases meeting <;> decide

--@ 30247 30246 | 股东通过的一般退出修订满12个月后，仍不能切除通过当天已具利害身份者的未满三年禁期 | §2(c)有效修订且无其他例外，lag是成为利害股东后到通过日整月数，按月周年
theorem survivingRestriction (months lag : Nat) :
    (12 ≤ months ∧ months+lag < 3*12 ↔
     lag ≤ 23 ∧ 12 ≤ months ∧ months ≤ 35-lag) := by omega


def employeeBranch (care defect supervisor rail farmFellow aware report : Bool) :=
  care ∧ (defect ∨ supervisor ∨ rail) ∧ ¬farmFellow ∧ ¬(aware ∧ ¬report)
--@ 35826 35827 35828 | 已向负责修理者报告而久未修复可否定自甘风险，知情工人仍可能缺少合格雇主通知 | §1第一类疏忽致缺陷、因果与注意均成立，报告人未必受害者，§2只计及时通知雇主或有总管权上级
theorem differentRecipients (aware toEmployer toRepair : Bool) :
    (toRepair ∧ ¬employeeBranch true true false false false aware toEmployer ↔
     toRepair ∧ aware ∧ ¬toEmployer) := by
  simp [employeeBranch] <;> grind

--@ 35826 35829 | 铁路雇员同事过失致伤的风险抗辩排除可及单车，§1第三类列车路径另看移动及暂时职责控制 | 限无其他信号机车等角色，受害人尽注意义务，无其他§2阻却，车辆致伤
theorem movingCars (careless moving directs : Bool) :
    (careless ∧ ¬employeeBranch true false false (careless && moving && directs) false false false ↔
      careless ∧ (¬moving ∨ ¬directs)) := by
  simp [employeeBranch] <;> grind

--@ 35832 35834 | 雇主仅使用设施可入勘验裁量程序，承包雇员依特别不阻却条还须归其所有或由其提供 | 两个受伤主体分别满足其余前提，勘验已具申请必要、通知与听证，不推出必准
theorem plantInspection (owned used supplied hearing : Bool) :
    ((owned ∨ used) ∧ hearing ∧ ¬(owned ∨ supplied) ↔
     hearing ∧ used ∧ ¬owned ∧ ¬supplied) := by grind

--@ 35833 35826 | §1赔偿可举证抵减仅限出资比例，三份出资中雇主一份时全扣多计两份 | 合格基金给付3k，无重复来源，不断言当然减免
theorem reliefContribution (k : Nat) :
    3*k / 3 = k ∧ 3*k - (3*k / 3) = 2*k := by omega

def smallAssignment (loan months : Nat) (transfer collection formFour written filed : Bool) :=
  (transfer ∨ collection) ∧ loan < 3000 ∧ months ≤ 12 ∧ formFour ∧ written ∧ filed
--@ 35835 35836 35839 | 仅授权收取未来工资也落入小额贷款分支，表格须以每周十元条款替换四分之三项 | 仅§2对雇主路径，整美元整月，表格其他部分相符，含书面接受、正确地点登记及另需同意已备
theorem futureAuthority (loan months : Nat) (col clause accepted recorded : Bool) :
    (smallAssignment loan months false col clause accepted recorded ↔
      loan ≤ 2999 ∧ months < 13 ∧ col ∧ clause ∧ accepted ∧ recorded) := by
  unfold smallAssignment
  grind

--@ 35840 35841 35836 | 期间内未来工资转让即使已向雇主生效，同日先送达后登记仍过不了第三人扣押门 | 本州居民地址不变，按时点非整日，§6登记严格早于送达，其他转让条件齐
theorem trusteePriority (record service earned : Nat) :
    (record ≤ earned ∧ ¬(record < service) ↔ service ≤ record ∧ record ≤ earned) := by omega

--@ 35836 | 小额转让的妻书面同意按性别限读与按配偶通读恰在非丈夫已婚者欠同意时不同 | §2文本敏感度实验，其他门已过，并列模型不裁断平等权、配偶释义或有效性
theorem spousalReading (married husband consent : Bool) :
    (((married ∧ husband) → consent) ∧ ¬(married → consent) ↔
      married ∧ ¬husband ∧ ¬consent) := by grind

def shareTrust (written divided votingOnly : Bool) := written ∧ divided ∧ ¬votingOnly
--@ 39874 39880 39883 | 合格信托修约30日内州务卿和营业地皆收件，若过半持有公用事业仍可漏主管机关 | §1限定义与§§2、3，唯一营业地，按已发行100股，排除额外控制
theorem thirdFiling (votingOnly : Bool) (shares state municipal regulator : Nat) :
    (shareTrust true true votingOnly ∧ state ≤ 30 ∧ municipal ≤ 30 ∧
     ¬(50 < shares → regulator ≤ 30) ↔
     ¬votingOnly ∧ max state municipal ≤ 30 ∧ 51 ≤ shares ∧ 30 < regulator) := by
  cases votingOnly <;> simp [shareTrust] <;> omega

--@ 39880 | 合并后消灭的信托在他方30日内已报州时只免重复州报，地方副本仍要交 | 合并入本州有限责任公司，仅一通常营业地
theorem mergerDuplicate (otherDay : Nat) (selfState clerk : Bool) :
    (((otherDay ≤ 30 ∨ selfState) ∧ clerk) ∧ ¬selfState ↔
      clerk ∧ ¬selfState ∧ otherDay < 31) := by grind

--@ 39881 39874 | 被冒用名义的信托即使纯投票而不属通常定义仍在§2A保护范围，已误收件也可申请禁令 | 受影响人、本州营业中、缺事先备案书面许可，不推定颁令
theorem nameProtection (votes identical confusing prior : Bool) :
    ((identical ∨ confusing) ∧ ¬prior ∧ ¬shareTrust true true votes ↔
     votes ∧ ¬prior ∧ (identical ∨ confusing)) := by
  simp [shareTrust] <;> grind

--@ 39882 | 仅满足联邦非利害人测试仍不足触发受托人独立性拟制 | §2B只论本条正面推定，投资公司定义与SEC登记分别输入
theorem deemedIndependent (company reg uninterested : Bool) :
    (uninterested ∧ ¬(company ∧ reg ∧ uninterested) ↔
     (¬company ∧ uninterested) ∨ (¬reg ∧ uninterested)) := by grind

--@ 39884 39888 | 主管机关检查股权信托不以控股为限，4月1日双报义务与检查权分离恰在少数至半数股 | 单一水公司100股，无另行控制，§4对州与主管机关均报
theorem minorityInquiry (shares : Nat) (fileS fileD : Bool) :
    (0 < shares ∧ ¬(50 < shares) ↔ 1 ≤ shares ∧ shares ≤ 50) ∧
    (¬(50 < shares → fileS ∧ fileD) ↔ 51 ≤ shares ∧ (¬fileS ∨ ¬fileD)) := by grind

--@ 39888 39889 39890 39875 | 任一股权或同受管理路径均可检查和索报，拒查与拒供指令资料分别足以进入罚款及衡平执行范围 | 同一明示信托持有或同控关系，相关资料，§§7–10，单次罚款至5000，不推定已下令
theorem trustBooks (holds common refusal neglect directed : Bool) (fine : Nat) :
    ((holds ∨ common) ∧ (refusal ∨ (directed ∧ neglect)) ∧ fine ≤ 5000 ↔
     (holds ∧ (refusal ∨ (directed ∧ neglect)) ∧ fine < 5001) ∨
     (common ∧ (refusal ∨ (directed ∧ neglect)) ∧ fine < 5001)) := by grind

--@ 39886 39887 | 职业服务信托的个人执业者同等责任与信托可诉、送达一名受托人是独立检查 | 合格服务由受托人履职提供，已造成人身损害，个人标准及履职过失作为外部判定
theorem professionalService (practitioner negligent : Bool) (served : Nat) :
    (practitioner ∧ ¬(negligent ∧ 1 ≤ served) ↔
     practitioner ∧ (¬negligent ∨ served = 0)) := by grind

--@ 39878 | 报告内容合章即应背书，实际完成入档开放还须缴费 | §13年度定费，准确支付，不含§2创设文书
theorem endorsedReport (conforms : Bool) (paid fee : Nat) :
    (conforms ∧ ¬(conforms ∧ paid = fee) ↔
     conforms ∧ (paid < fee ∨ fee < paid)) := by grind


def byClass (a b totalA totalB : Nat) := 2*totalA ≤ 3*a ∧ 2*totalB ≤ 3*b
--@ 35844 | 两类分别持30及60票，第一类仅19票赞成时合算改名通过而逐类不通过的区间 | §10适用公司，无加严章程，两类均在外有权投票，破例行业另核
theorem renameClass (b : Nat) :
    (b ≤ 60 ∧ 2*90 ≤ 3*(19+b) ∧ ¬byClass 19 b 30 60 ↔
     41 ≤ b ∧ b ≤ 60) := by unfold byClass; omega

--@ 35844 35857 | 改名修订按会后30日准备并获审查背书，尚未入档时仍未生效 | §2合规背书与§10公告、缴费、备案各自独立，不把准备期限改作入档期限
theorem nameFiled (day : Nat) (compliant published paid filed : Bool) :
    (day ≤ 30 ∧ compliant ∧ published ∧ paid ∧
     ¬(compliant ∧ published ∧ paid ∧ filed) ↔
     day < 31 ∧ ¬filed ∧ published ∧ compliant ∧ paid) := by grind

--@ 35845 35848 | 组织宗旨未写明互易保险也不构成该项无授权禁令依据 | §12B只限§94B指定互易合同合格认购，§11仅测越权，不判法院签发
theorem incidentalInsurance (charter qualifying relation : Bool) :
    (relation ∧ ¬charter ∧ ¬(relation ∧ ¬(charter ∨ qualifying)) ↔
      relation ∧ ¬charter ∧ qualifying) := by grind

--@ 35847 35849 | 同一合格募资在董事认可合理但未获超额授权时，社区救济特别路径仍可用，普通公益路径受年度总额限制 | 股本公司，上年资本与盈余总额，§12C基本授权具备，§12A当地经营及书面认可已备案，不推排他
theorem charitableRoutes (prior proposed base : Nat) (community extraVote : Bool) :
    (community ∧ ¬(200*(prior+proposed) ≤ base ∨ extraVote) ↔
     community ∧ ¬extraVote ∧ base < 200*prior + 200*proposed) := by grind

--@ 35849 | 同一捐款额可恰落入股本公司与无股本公司的不同授权区间 | 上年盈余相同、无超额授权，股本公司另计资本，核年度合计
theorem surplusDifference (capital surplus total : Nat) :
    (200*total ≤ capital+surplus ∧ ¬(200*total ≤ surplus) ↔
     1 ≤ 200*total - surplus ∧ 200*total - surplus ≤ capital) := by omega

--@ 35850 35851 | 特许公司初会按期组织、闭会及时报证，提前不足七天的逐一送达仍须满足合法书面免除 | 未另定期限，期限为两年及闭会后30日，排除登报，假定初会即完成组织
theorem meetingConstitution (ageMonths daysFiled priorDays : Nat) (unanimous : Bool) :
    (ageMonths ≤ 24 ∧ daysFiled ≤ 30 ∧ (7 ≤ priorDays ∨ unanimous) ∧ priorDays < 7 ↔
     ageMonths ≤ 24 ∧ daysFiled < 31 ∧ priorDays ≤ 6 ∧ unanimous) := by grind

--@ 35852 | 失去合法召集人时人数门与第156章持股门分离的两向区间 | 书面向治安法官申请，156章仅有票权股东且合计按100股计，非强制发令
theorem meetingRequest (count shares : Nat) (pos : 0 < count) :
    (((3 ≤ count) ∧ ¬(0 < count ∧ 10 ≤ shares)) ∨
     ((0 < count ∧ 10 ≤ shares) ∧ ¬(3 ≤ count)) ↔
     (count ≤ 2 ∧ 10 ≤ shares) ∨ (3 ≤ count ∧ shares ≤ 9)) := by omega

--@ 35853 35854 35858 | 改为百元面值后，增资未认股份拍卖的最低价与发行实缴下限同时满足的条件 | 原面值不同、会后十日内手续皆毕，非156章，无另法，认购期从增资表决算
theorem unsoldStock (filing takeDays auction paid : Nat) :
    (filing ≤ 10 ∧ takeDays ≥ 30 ∧ 100 ≤ auction ∧ 100 ≤ paid ↔
     filing < 11 ∧ 29 < takeDays ∧ 100 ≤ min auction paid) := by omega

--@ 35855 35856 | 计入用于公司目的现金溢价才足额且经特别多数确定类别权利后，后发证书仍须明印 | 非156章、非铁路及街铁，组织后表决设优先股，其他发行条件均具
theorem preferredCertificate (commonStock premium preferred yes total : Nat) (printAll : Bool) :
    (commonStock < preferred ∧ preferred ≤ commonStock + premium ∧
     2*total ≤ 3*yes ∧ ¬printAll ↔
     0 < preferred-commonStock ∧ preferred-commonStock ≤ premium ∧
     2*total ≤ 3*yes ∧ ¬printAll) := by
  cases printAll <;> simp <;> omega

--@ 35859 35860 35861 | 受托持股记录在会前60日的调取名单上，随后转让会在后设表决记录日失去该股表决资格 | 非156章，书面请求提前30至60日，记录日不早于60日且无短限，单一过户按日末股东，互异时点
theorem recordLists (request transfer record : Nat) :
    (30 ≤ request ∧ request ≤ 60 ∧ transfer < 60 ∧ record ≤ 60 ∧ record < transfer ↔
     30 ≤ request ∧ request ≤ 60 ∧ record+1 ≤ transfer ∧ transfer ≤ 59) := by omega

--@ 35861 | 合法请求后足15日交股东名单，距年会仍有15至45日 | 无日历顺延，非156章，签署人宣誓形式合规
theorem listInterval (lead : Nat) :
    (30 ≤ lead ∧ lead ≤ 60 ↔ 15 ≤ lead-15 ∧ lead-15 ≤ 45) := by omega

--@ 35868 35874 | 公用事业持股人使用误导名称的没收额只算认定后，末日不足一天仍另算百元 | 无1913年4月17日前名称沿用例外，主管机关已认定，按连续整天加不足日
theorem dailyForfeiture (days : Nat) (part : Bool) :
    ((100*(days+(if part then 1 else 0))) > 100*days ↔ part) := by
  cases part <;> simp <;> omega

--@ 35883 | 解散逾五年仍可复活的特别窗口只及转让财产等专门用途且复活至多一年 | §56所列解散、利害申请和必要判断，整月周年，不推无限期延长
theorem corporateRevival (age term : Nat) (sole : Bool) :
    ((age ≤ 60 ∨ (sole ∧ term ≤ 12)) ∧ 60 < age ↔
     61 ≤ age ∧ sole ∧ term < 13) := by grind

--@ 35884 39876 | 费率审查发现折旧不足触发专款，普通修理不能仅凭该令动用，信托份额投资也不能从182章取得考虑授权 | §5A受监管公司，未有补充命令；§11只检本章授权来源，非绝对禁令
theorem utilityReserves (inadequate further ordinary external : Bool) :
    (inadequate ∧ ¬(further ∨ ¬ordinary) ∧ ¬external ↔
     ordinary ∧ inadequate ∧ ¬further ∧ ¬external) := by grind

--@ 35888 35889 | 名称保留仅在获准延期后及于后30日，保留期间内就重名提出书面异议另从对方入档算30日 | 获准续期且缴费，对方误获备案，按期间届满前时点核保留，冲突近似成立
theorem reservation (age filedAgo : Nat) (extensionGranted : Bool) :
    ((age < 30 ∨ (extensionGranted ∧ age < 60)) ∧ 30 ≤ age ∧ filedAgo ≤ 30 ↔
      extensionGranted ∧ 30 ≤ age ∧ age ≤ 59 ∧ filedAgo < 31) := by grind

--@ 35888 | 名称批准撤回要从记录到满60日，及时异议日替代记录日会提前失权 | 州务卿听证后认定违反并记录，单看行政撤回，另有司法禁令路径
theorem withdrawalEffective (protest recorded today : Nat) :
    (protest ≤ 30 ∧ protest+60 ≤ today ∧ today < recorded+60 ↔
     protest ≤ 30 ∧ 60 ≤ today ∧ protest ≤ today-60 ∧ today-60 < recorded) := by omega


def delinquency (agreement statutory excluded : Bool) (daysLate : Nat) :=
  (agreement ∨ statutory) ∧ ¬excluded ∧ 30 < daysLate
def penalPath (agreement statutory excluded erisaCase : Bool) (daysLate : Nat) :=
  delinquency agreement statutory excluded daysLate ∧ ¬erisaCase
--@ 35616 35630 35623 | 州文欠缴门和排除Federico同类案件后的结果恰在非州法排除、逾30日且受ERISA支配的约定缴费案分开 | 适格雇主，特定雇员养老金计划，§18分适用，非所有计划，非终局可诉性
theorem federalPriority (excluded erisaCase : Bool) (d : Nat) :
    (delinquency true false excluded d ∧ ¬penalPath true false excluded erisaCase d ↔
     ¬excluded ∧ erisaCase ∧ 31 ≤ d) := by
  unfold penalPath delinquency
  grind

--@ 35616 35623 | 某案§11联邦排除不自动抹消对另一未被排除计划的州文门，整章停用会误删第二案 | 两案均有适格约定，第二案仅作假设，已独立核本章与上位法适用
theorem separatePlans (first second : Nat) :
    (delinquency true false false first ∧
     ¬penalPath true false false true first ∧ penalPath true false false false second ↔
      30 < min first second) := by simp [penalPath,delinquency] <;> omega

--@ 35624 35630 35631 | 本章排除与外法等效的书面豁免均可免州登记，但唯一般适用且获准豁免才触发替代副本要求 | 州内参与者，§7排除先查，外法适用且遵守、重合范围、合法书面决定并未撤销
theorem registrationWaiver (excluded parallelLaw granted copies : Bool) :
    ((excluded ∨ (parallelLaw ∧ granted)) ∧
     ¬(¬excluded ∧ parallelLaw ∧ granted → copies) ↔
      ¬excluded ∧ parallelLaw ∧ granted ∧ ¬copies) := by grind

--@ 35624 | 90日内登记且60日无否决，视为批准的最晚满期相对首次适用不超150日，不因登记迟延而提前 | 无书面展期，法定期间均已届满时点，无提前明示决定
theorem silentPlan (file today : Nat) :
    (file ≤ 90 ∧ file+60 ≤ today ↔
     file ≤ min 90 (today-60) ∧ 60 ≤ today) ∧
    (file ≤ 90 → file+60 ≤ 150) := by omega

--@ 35625 35626 35614 | 注册养老金计划26人门控制一般年报和五年复核，混合计划直购保险部分仍可排除 | 按同一计划的两部分，辅助基金符合定义，少于26人另报，不推无任何义务
theorem splitPlan (persons : Nat) (direct : Bool) (months years : Nat) :
    ((¬(persons < 26) ∧ ¬direct ∧ (5 < months ∨ 5 < years)) ↔
      persons ≥ 26 ∧ ¬direct ∧ 6 ≤ max months years) := by
  cases direct <;> simp <;> omega

--@ 35625 35617 | 经办人担保凭证随年度报告提交，承保人资料四个月与年报五个月不同，恰第五个月才齐交会漏前项 | 同一保单年度，无豁免或延期，非仅直购保险，满26人
theorem carrierCertificate (month : Nat) :
    (month ≤ 5 ∧ ¬(month ≤ 4) ↔ month = 5) := by omega

--@ 35617 | 上年有经手金额时按10%计算下界，再用千元下限与十万上限截取，精确给出可选区间 | 金额按十美元计，保额按美元，采用最高限截断，未依其他法律担保及未获豁免
theorem bondBand (handledTens bond : Nat) :
    (min 100000 (max 1000 handledTens) ≤ bond ∧ bond ≤ 100000 ↔
     1000 ≤ bond ∧ bond ≤ 100000 ∧ (handledTens ≤ bond ∨ bond = 100000)) := by omega

--@ 35619 35614 | 終止分红退休或货币购买计划时个人账户全部归属，未归属余额差额含利息，工作人员与董事会通知日不同 | 终止前未归属账户，先取个人账户，非承诺实际足额清偿，另按§14资产不足规则
theorem terminationVesting (principal interest credited days : Nat) (h : credited ≤ principal) :
    (principal+interest-credited = (principal-credited)+interest) ∧
    (days ≤ 30 ∧ ¬(days ≤ 15) ↔ 16 ≤ days ∧ days ≤ 30) := by omega

--@ 35619 | 终止普通养老金计划只有前两级债权时，第二级开始可分而不够全偿恰在两界之间 | 无可接受终止方法，净应退第一、已退休福利第二，未作等级内取整
theorem retirementPriority (assets refund retired : Nat) :
    (0 < assets-refund ∧ assets-refund < retired ↔
     refund < assets ∧ assets < refund+retired) := by omega

--@ 35621 35620 35615 | 文书无投资条款才回落谨慎标准，遵守本条不免其他义务，违反本条的禁令路径另需请求与不可弥补损害 | 只测总检察长依董事会请求，已威胁实施，无临时禁令结论
theorem prudentFallback (hasTerms follows prudent otherLaw request harm : Bool) :
    let complies := if hasTerms then follows else prudent
    ((complies ∧ ¬(complies ∧ otherLaw)) ↔ complies ∧ ¬otherLaw) ∧
    ((request ∧ ¬complies ∧ harm) ↔
      request ∧ harm ∧ ((hasTerms ∧ ¬follows) ∨ (¬hasTerms ∧ ¬prudent))) := by
  cases hasTerms <;> simp <;> grind

--@ 35627 | 给付范围内的视光服务仅许医师受偿的合同会在被保险人选择注册验光师时不足 | §4覆盖基金，服务在双方合法范围，非扩大承保范围
theorem optometryChoice (covered choosesOpt paysOpt paysDoctor : Bool) :
    (covered ∧ paysDoctor ∧ ¬(if choosesOpt then paysOpt else paysDoctor) ↔
     covered ∧ paysDoctor ∧ choosesOpt ∧ ¬paysOpt) := by
  cases choosesOpt <;> simp <;> grind

--@ 35625 35629 | 从基金收款，必要公务合理报酬与应得福利两条独立排除路径不能均删，刑罚另须定罪 | §3(c)限基金直接支付，排除证券与费率调整，§6只核罚金选择上限
theorem trustBenefits (due necessary reasonable convicted : Bool) (fine : Nat) :
    (¬(due ∨ (necessary ∧ reasonable)) ∧ convicted ∧ fine ≤ 10000 ↔
     ¬due ∧ (¬necessary ∨ ¬reasonable) ∧ convicted ∧ fine < 10001) := by grind

--@ 35628 35624 35625 | 注册和后续年报费用分别年度定额，跨年度沿用旧年报费只有金额相同才不改变总额 | 合格注册及年报各一次，不假设两个费项同额
theorem annualFeeChange (registration oldReport newReport : Nat) :
    (registration+oldReport=registration+newReport ↔ oldReport=newReport) := by omega

--@ 35632 | §13困难豁免和届满后渐进提案不共用十三年总池，合计不超156月仍可越界 | 委员会建议、书面申请批准，过度经济困难不利参与者；提案另行审查
theorem hardshipPlan (waiver phase : Nat) :
    (waiver+phase ≤ 156 ∧ ¬(waiver ≤ 36 ∧ phase ≤ 120) ↔
     (37 ≤ waiver ∧ phase ≤ 119 ∧ waiver+phase ≤ 156) ∨
     (121 ≤ phase ∧ waiver ≤ 35 ∧ waiver+phase ≤ 156)) := by omega

def localRefusal (domicile business : Bool) := domicile ∨ business
--@ 35633 35634 35637 | 与合格外国人约定因种族停止交易，州内签约与州内交易限制为两条独立失效路径 | §2(i)(ii)与§5，假设仅商业非雇用，无其他履约违法、法定豁免及联邦优先；外国控制须尽调可辨
theorem agreementReach (foreignControl ascertainable domiciled usual signedHere hereBusiness : Bool) :
    let foreignPartner := foreignControl ∧ ascertainable
    let clauseOne := hereBusiness ∧ localRefusal domiciled usual
    let clauseTwo := signedHere
    (foreignPartner ∧ (clauseOne ∨ clauseTwo) ∧ ¬(clauseOne ∧ clauseTwo) ↔
      foreignControl ∧ ascertainable ∧
       ((hereBusiness ∧ (domiciled ∨ usual) ∧ ¬signedHere) ∨
        (signedHere ∧ (¬hereBusiness ∨ (¬domiciled ∧ ¬usual))))) := by
  unfold localRefusal
  grind

--@ 35634 35638 | 仅惯常营业地足以进入州内业务拒绝保护而不足以触发雇用项住所门，其他反歧视规范仍独立 | §2(iii)(iv)同一人的两种遭遇，均因涉外安排及受保护原因，非穷尽责任
theorem refusalVersusHiring (domicile business exempt otherLaw : Bool) :
    ((localRefusal domicile business ∧ ¬exempt) ∧ ¬(domicile ∧ ¬exempt) ∧
     otherLaw ↔ business ∧ ¬domicile ∧ ¬exempt ∧ otherLaw) := by
  unfold localRefusal
  grind


-- UCC Article 9 Parts 7 and 8 are historical switches.
def switchPriority (change commenced prioritySet : Nat) :=
  change ≤ commenced ∧ change ≤ prioritySet
--@ 29990 29991 29998 29999 30000 30007 | 旧交易也受修法，但既启程序和既定相对顺位各自截断；2001层触发而2013层不触发的精确双日期窗口 | YYYYMMDD，旧交易已成立且仍在范围，仅一般顺位冲突，非跨期连续两次适用结论
theorem priorities (commenced settled : Nat) :
    (switchPriority 20010701 commenced settled ∧ ¬switchPriority 20130701 commenced settled ↔
      20010701 ≤ min commenced settled ∧ min commenced settled < 20130701) := by
  unfold switchPriority
  omega

--@ 29992 29993 29994 | 2001年切换前已可执行者，原足以优于扣押债权者的一年保护不同于原劣后者的一年可执行性 | 非§9-705特例，切换时不满足新完成公示条件，首年内观察，后者至满足时才完善
theorem priorityGrace (month cured : Nat) (inYear : month < 12) :
    ((month < 12 ∨ cured ≤ month) ∧ ¬(cured ≤ month) ↔ month < cured) ∧
    (month < 12 ∧ cured > month ↔ month+1 ≤ cured) := by omega

--@ 30001 30002 | 2013年切换日原已完善但缺新法要件时，持续完善的年内补足必要条件与原未完善者补足日起新完善可分 | §9-805不适用，整月，避开一周年当日，超过一年仅否定持续性
theorem latePerfection (cure today : Nat) :
    (cure ≤ today ∧ ¬(cure ≤ 12) ↔ 13 ≤ cure ∧ cure ≤ today) ∧
    ((cure = 0 ∨ (0 < cure ∧ cure ≤ today)) ↔ cure ≤ today) := by omega

--@ 29994 30003 | 旧登记原到期日甲乙两次修法各受2006或2018年6月30日截断，后一次本州旧登记不截 | 两个独立历史样本，原有效且按旧准据，非传输公用事业，无续期或替代
theorem lapseDates (first second : Nat) (domestic : Bool) :
    (min first 20060630 < first ↔ 20060630 < first) ∧
    ((if domestic then second else min second 20180630) < second ↔
       ¬domestic ∧ 20180630 < second) := by
  cases domestic <;> simp <;> omega

--@ 29994 30003 | 传输公用事业旧登记仅在完善准据移往其他司法辖区时再考虑特别日期 | 2001首次修法与2013外辖登记分例，届时有效且无其他续展
theorem utilitySwitch (newLawElsewhere : Bool) (a b : Nat) :
    ((if newLawElsewhere then min a 20060630 else a) < a ∨
     (if newLawElsewhere then min b 20180630 else b) < b ↔
     newLawElsewhere ∧ (20060630 < a ∨ 20180630 < b)) := by
  cases newLawElsewhere <;> simp <;> omega

--@ 29995 30004 29997 30006 | 受担保人授权且有必要的替代初始备案，两次修法地理条件之差恰为原在本州另一机构 | 新备案可完善且含原始标识、最近续展和效力说明，非一般同处续展
theorem replacementOffice (authorized preserve perfect otherState otherLocal : Bool) :
    let allowed := authorized ∧ (preserve ∨ perfect)
    ((allowed ∧ (otherState ∨ otherLocal)) ∧ ¬(allowed ∧ otherState) ↔
     authorized ∧ (preserve ∨ perfect) ∧ otherLocal ∧ ¬otherState) := by grind

--@ 29996 30005 | 两代旧融资声明，在原州内机构终止的额外通道与在新机构一般修订的通道并非等同 | 原机构非现指定机构，已有符合条件初始件时看修订件是否同时或以后递交，排除另修订式初始件
theorem amendmentSequence (replacement : Bool) (base change : Nat) :
    ((¬replacement ∨ (replacement ∧ base ≤ change)) ↔
     ¬(replacement ∧ change < base)) ∧
    ¬(¬replacement ∧ (replacement ∧ base ≤ change)) := by grind

--@ 29998 | 只有一项系旧无效新有效的先备案时，§9-709(b)回溯生效日路径可用；两项都如此反而排除 | 两项后来依§9-203可执行，限§9-322(a)，非旧顺位已定案
theorem relationBack (first second : Bool) :
    (((first ∧ ¬(first ∧ second)) ∨ (second ∧ ¬(first ∧ second))) ↔
     (first ≠ second)) ∧ ¬((first ∧ ¬second) ∧ (second ∧ ¬first)) := by grind

--@ 29607 29608 | 具备其余流通票据要件，债务确认不等于承诺，付款授权不等于命令，证券等仍排除 | 债务确认书与付款授权书两案，均签署，限第3编，未与第4、9编或联储规则相冲
theorem instrumentEntry (undertake instruct security paymentOrder : Bool) :
    ((undertake ∧ ¬security) ∧ ¬(instruct ∧ ¬paymentOrder) ↔
      ¬security ∧ undertake ∧ (¬instruct ∨ paymentOrder)) := by grind

--@ 29612 29616 30009 30013 30008 | 外币境外付款的非汇票普通合同诉中按到期日折算；另案票据按付款地实付日折美元，两价同值的条件 | 排除交叠，普通合同只计本金，票据未另约定且有明示地，固定外币100单位、汇率以每单位美元毫计
theorem foreignConversion (dueRate paidRate : Nat) :
    ((100*dueRate = 100*paidRate ↔ dueRate = paidRate) ∧
     (100*dueRate + 1000 ≤ 100*paidRate ↔ dueRate+10 ≤ paidRate)) := by omega

--@ 29616 29617 | 票据约定计息却无法确定时，备选营业地选择可改变判断利率；未约定计息则无此差别 | 无指定付款地或地址，恰两营业地，非第4编另定，计息初始时点的判决利率，单位相同
theorem paymentPlaceRate (interest : Bool) (rateA rateB : Nat) :
    ((if interest then rateA else 0) ≠ (if interest then rateB else 0) ↔
      interest ∧ rateA ≠ rateB) := by cases interest <;> simp

--@ 29638 | 支付给受托职务者的票据进非授权账户与支付给其个人的实际明知门分开 | 受领人知道受托身份、本人已主张，被代理人出票，排除其他通知，仅比§3-307(b)(2)和(3)
theorem fiduciaryDeposit (debt benefit outsideAccount knows : Bool) :
    ((debt ∨ benefit ∨ outsideAccount) ∧ ¬knows ↔
      ((debt ∨ benefit) ∧ ¬knows) ∨ (outsideAccount ∧ ¬knows)) := by grind

--@ 29654 29655 29656 | 银行本票发行人与保付支票承兑人分别负付款义务，错误拒付费用与间接损害因特别通知分开 | 直接向有执行权者，金额固定，损失因果齐，§3-411(c)四项例外合并，不含利息
theorem refusedBankCheck (issuer acceptor wrong special defense : Bool) :
    let expense := (issuer ∨ acceptor) ∧ wrong ∧ ¬defense
    (expense ∧ ¬(expense ∧ special) ↔
     ¬special ∧ ¬defense ∧ wrong ∧ (issuer ∨ acceptor)) := by grind

--@ 29656 | 已明示承兑金额锁定责任，未明示且后经善意持票人取得的增额会改变文面金额 | §3-413(b)假定原数正系本应明示者，增额后受让，其他抗辩另判
theorem certificationAmount (before increase : Nat) (express : Bool) :
    ((if express then before else before+increase) > before ↔
      ¬express ∧ increase > 0) := by cases express <;> simp

--@ 29668 30011 | 具名盖章公证抗议书与正常业务记录均可产生拒付证明效力，后者无须确定记账人 | §3-505合式且记载拒付，另论c.107 §13盖章公证初证，通知未载不由第3编推定
theorem dishonorRecords (notary regular recordBook stated : Bool) :
    ((notary ∧ regular ∨ recordBook) ∧ ¬((notary ∧ regular ∨ recordBook) ∧ stated) ↔
     ¬stated ∧ (recordBook ∨ (regular ∧ notary))) := by grind

--@ 29673 | 担保物减损额抵扣追索义务的尺度是缺口增加，过度担保部分不计 | §3-605(e)，已证明降值且未同意或放弃，若融通人已满足知悉门
theorem impairment (recourse before after : Nat) (h : after ≤ before) :
    (recourse-after)-(recourse-before) = min before recourse - min after recourse := by omega

--@ 30015 | 到期仅剩一年不满足无记名转具名的第一途径，市镇已登记证券另行注销换发可走第二途径 | 镇司库签署，其他同意人数过半，同到期及利率，换发费用由请求人负担
theorem reissue (months yes officers : Nat) (sameRate sameMaturity : Bool) :
    (¬(12 < months) ∧ sameRate ∧ sameMaturity ∧ officers < 2*yes ↔
      months ≤ 12 ∧ sameMaturity ∧ sameRate ∧ officers+1 ≤ 2*yes) := by grind

--@ 30016 | 唯一瑕疵为未经授权的同版签样，支票日期在任内但入账在离任后仍可触发司库保证责任 | 银行已付且扣账、无串通或疏失，以任期内出票日期和实际付款日作比较
theorem facsimile (date paid last : Nat) (samePlate neglectOrCollusion : Bool) :
    (samePlate ∧ ¬neglectOrCollusion ∧ date ≤ last ∧ ¬(paid ≤ last) ↔
     date ≤ last ∧ last < paid ∧ samePlate ∧ ¬neglectOrCollusion) := by grind

--@ 30019 30020 | 不计已缴金额的序号或任意顺位赎回，境内公司丧失特许与境外公司营业权停止互斥 | 无分期限制，只比两类公司，不推司法禁令自动发生
theorem arbitraryRedemption (numbered arbitrary domestic : Bool) :
    let barred := numbered ∨ arbitrary
    ((barred ∧ domestic) ∨ (barred ∧ ¬domestic) ↔ barred) ∧
    ¬((barred ∧ domestic) ∧ (barred ∧ ¬domestic)) := by grind

--@ 30023 30028 | 同一员工就同一缺货状态明知签发与受诱导误信的两个主观状态不能并存 | 双方诈骗意图分别固定，仅比§§42、47特定分支，同一批货同一时点且无其他缺陷
theorem billKnowledge (missing informed induced : Bool) :
    ¬((missing ∧ informed) ∧ (missing ∧ induced ∧ ¬informed)) ∧
    ((missing ∧ informed) ∨ (missing ∧ induced ∧ ¬informed) ↔
      missing ∧ (informed ∨ induced)) := by grind

--@ 30025 30023 | 货已齐收且控制不等于不得有违规重复提单，须另看旧正本在外、明知及§7-402 | 同为承运人代理欺诈签发，可流通提单，转引违反按独立事实认定
theorem duplicateBill (receipt control outstanding known invalid : Bool) :
    ((outstanding ∧ known ∧ invalid) ∧ ¬(¬receipt ∨ ¬control) ↔
      receipt ∧ control ∧ known ∧ invalid ∧ outstanding) := by grind

--@ 30026 30027 | 权利瑕疵已披露不等于货物占有缺失已披露，后者单独触发时法定罚金上限可更高 | 同一发货人有偿流通，有欺骗意图、知悉两类瑕疵，§§45、46分别看
theorem billDisclosures (titleTold custodyTold : Bool) (fine : Nat) :
    (¬(¬titleTold) ∧ ¬custodyTold ∧ fine ≤ 5000 ∧ ¬(fine ≤ 1000) ↔
      titleTold ∧ ¬custodyTold ∧ 1001 ≤ fine ∧ fine ≤ 5000) := by grind


--@ 29529 29559 29560 | 尚在发证法支配期内，两种通常业务受让都不能超越权证法与租赁条款共同容许的权利 | 未交回且货未迁出，商人受托、正常业务和时点均具备，分别自出租人续租与自承租人购入
theorem titleCeiling (later buyer statute : Bool) :
    (((later ∧ statute) ∨ (buyer ∧ statute)) ↔ statute ∧ (later ∨ buyer)) ∧
     ((later ∨ buyer) ∧ ¬((later ∧ statute) ∨ (buyer ∧ statute)) ↔
      ¬statute ∧ (later ∨ buyer)) := by grind

--@ 29558 29931 29574 29575 | 消费租赁转占有或委托实质履行，明确书面醒目的违约约款可触发救济但不当然有违约通知权 | §9-407(b)与§2A-303(7)，无放弃、无另有法定通知要求，notice特指合同要求
theorem consumerTransfer (possession delegation specific written conspicuous notice : Bool) :
    let defaultGate := (possession ∨ delegation) ∧ specific ∧ written ∧ conspicuous
    (defaultGate ∧ ¬(defaultGate ∧ notice) ↔
      specific ∧ written ∧ conspicuous ∧ ¬notice ∧ (possession ∨ delegation)) := by grind

--@ 29558 29931 | 已完整履行后的租金请求权转让与单纯担保权创设均排除一般障碍，实质履行委托另核 | 各取一案，§2A-303(3)与§9-407(c)法定排除只到实际委托范围
theorem transferExclusions (completed secured enforced delegated : Bool) :
    (completed ∧ secured ∧ ¬(enforced ∧ delegated) ↔
      (completed ∧ secured ∧ ¬enforced) ∨ (completed ∧ secured ∧ ¬delegated)) := by grind

--@ 29563 | 保留占有的一般善意合理期间安全港与售后回租买方有偿善意路径互不包含 | 分两案，既有债权诈害等独立规则不论，不由未入港推出欺诈
theorem retainedPossession (good ordinary duration value : Bool) :
    ((good ∧ ordinary ∧ duration) ∧ ¬(good ∧ value) ↔
      good ∧ ordinary ∧ duration ∧ ¬value) ∧
    ((good ∧ value) ∧ ¬(good ∧ ordinary ∧ duration) ↔
      good ∧ value ∧ (¬ordinary ∨ ¬duration)) := by grind

--@ 29565 29566 | 先租后附合仍可因附合后的通常业务取得或顺位让与而不再优先，因而不能单靠该顺位移除 | 单一整体权利人，已可行使救济，无先完善再预付例外，另有物损修复补偿
theorem accessionRemoval (lease attachment obtained : Nat) (ordinary yields : Bool) :
    (lease < attachment ∧ ¬(ordinary ∧ attachment < obtained) ∧ ¬yields ↔
      lease < attachment ∧ ¬yields ∧ (obtained ≤ attachment ∨ ¬ordinary)) := by grind

--@ 29584 29585 | 适当拒收后无指令且无惯例佣金时，普通代处置也适用合理金额不超总价一成，速贬商事承租人另须合理努力 | 无担保权阻却，费用中未含佣金，拒收地无代理或营业所，无指令已逾合理期
theorem disposalCommission (merchant rapid : Bool) (gross commission : Nat) :
    (10*commission ≤ gross ∧ ¬(merchant ∧ rapid) ↔
      commission ≤ gross / 10 ∧ (¬merchant ∨ ¬rapid)) := by
  cases merchant <;> cases rapid <;> simp <;> omega

--@ 29586 29587 | 未指出可合理查明瑕疵，若及时指出本可补救或商人间另有完整书面请求，任一路即失援用 | 期限内可补救与有理由相信可接受后的合理延长期各含适时通知及能够替换，排除其他原因
theorem defectBar (within extension merchants written : Bool) :
    ((within ∨ extension ∨ (merchants ∧ written)) ∧ ¬within ↔
      ¬within ∧ (extension ∨ (merchants ∧ written))) := by grind

--@ 29604 29605 | 同批货物受第三人侵害，承租人仅有可保利益即可诉，出租人仍可就承租人违约导致的残值损害求偿 | 分离因果，不重复给付，不处理风险负担或代诉分配
theorem residual (security insurable lesseeDefault : Bool) (loss : Nat) :
    ((security ∨ insurable) ∧ ¬security ∧ lesseeDefault ∧ 0 < loss ↔
      insurable ∧ ¬security ∧ lesseeDefault ∧ loss ≥ 1) := by grind

def consumerDeal (personalDebt secured personalGoods : Bool) :=
  personalDebt ∧ secured ∧ personalGoods
--@ 29864 29873 29927 | 个人消费债务有个人用途担保物且外法要求抗辩保留，缺声明仍按载明处理，误用一般弃抗辩约款的漏项 | §9-102(a)(26)、9-201(b)–(d)、9-403(d)，有记录，原抗辩属保留范围，非一般所有消费纠纷
theorem retainedDefense (personalDebt secured personalGoods required printed : Bool) :
    ((consumerDeal personalDebt secured personalGoods ∧ required) ∧
     ¬(consumerDeal personalDebt secured personalGoods ∧ required ∧ printed) ↔
      personalDebt ∧ secured ∧ personalGoods ∧ required ∧ ¬printed) := by
  unfold consumerDeal
  grind

--@ 29878 29926 | 证券中介在到期即应付的交易中先记后付取得担保利益，仅据该利益推导债务人行为侵权责任会增加无依据路径 | 价款于购入时即应付，其他责任依据单列，比较错误推论
theorem intermediary (credit pay : Nat) (independent : Bool) :
    (((credit < pay) ∨ independent) ∧ ¬independent ↔
      credit+1 ≤ pay ∧ ¬independent) := by grind

--@ 29911 | 同一信用证权利范围，先控制胜后控制或无控制者，有同刻取得时本时间比较不定胜者 | §9-107控制已认定，有控制者均以此完善
theorem creditPriority (c1 c2 : Bool) (t1 t2 : Nat) :
    let beats := fun (one two : Bool) (a b : Nat) => one ∧ (¬two ∨ a < b)
    ¬(beats c1 c2 t1 t2 ∧ beats c2 c1 t2 t1) ∧
    (¬beats c1 c2 t1 t2 ∧ ¬beats c2 c1 t2 t1 ↔
      (¬c1 ∧ ¬c2) ∨ (c1 ∧ c2 ∧ t1 = t2)) := by
  cases c1 <;> cases c2 <;> simp <;> omega

--@ 29912 | 动产担保凭证显示另有具名受担保人让与会阻断两路优先，一般实际明知另阻断非单纯收益路径 | §9-330(a)(b)(f)，普通营业、善意、给新价值及占有或控制均满足，明知非由标记得来
theorem indicatedAssignment (indication knows : Bool) :
    ((¬indication) ∧ ¬(¬(indication ∨ knows)) ↔ ¬indication ∧ knows) := by grind

--@ 29932 | 对合法限制支付无形资产转让条款的一般排除只及合格出售，处分或接受担保物、两项法定客体排除仍独立 | §9-408(a)(b)(d)(f)条款本会妨碍创设，排除亦不当然产生直接执行力
theorem intangibleSale (sale disposition acceptance injury needs : Bool) :
    ((sale ∧ ¬(disposition ∨ acceptance) ∧ ¬(injury ∨ needs)) ↔
     sale ∧ ¬injury ∧ ¬needs ∧ ¬acceptance ∧ ¬disposition) := by grind

--@ 31220 31221 31222 | 两选民触发年任命，撤销适任立即失效；跨镇可量不等于应外出到他镇 | 合格宣誓皮革计量员，收到测量请求，排除另行任命
theorem townMeasurer (voters : Nat) (revoked elsewhere : Bool) :
    ((2 ≤ voters ∧ ¬revoked) ∧ ¬(¬revoked ∧ ¬elsewhere) ↔
     1 < voters ∧ ¬revoked ∧ elsewhere) := by grind

--@ 31222 | 向下取至四分之一平方英尺后，余数恰八分之一不落在明许进一档或明禁进位的分支 | 单位十六分之一，取0至3，文义空档不推定强制舍入
theorem leatherTie (remainder : Nat) (r : remainder < 4) :
    (¬(2 < remainder) ∧ ¬(remainder < 2) ↔ remainder = 2) ∧
    (2 < remainder ↔ remainder = 3) := by omega

--@ 31223 31221 | 外镇宣誓计量与外州合法计量均可免重复测量，双方仅一方书面放弃不行 | 按量销售或要约，先前计量限所列合格者，§4处罚另计
theorem leatherWaiver (otherTown otherState buyer seller : Bool) :
    (¬(otherTown ∨ otherState ∨ (buyer ∧ seller)) ∧ (buyer ∨ seller) ↔
     ¬otherTown ∧ ¬otherState ∧ buyer ≠ seller) := by grind

--@ 31230 31231 | 相邻镇木材计量许可即使只缴一美元且获签发，任期和下次原镇年会哪项先到就先停止 | 原镇年选宣誓，许可地域内，裁量已行使，按截止前时刻
theorem adjacentLicense (term annual visit cents : Nat) :
    (cents ≤ 100 ∧ visit < term ∧ visit < annual ↔
      cents < 101 ∧ visit < min term annual) := by omega

--@ 31228 31318 | 锯材买卖明订其他计量法可改变合同默认，公制换算表的法定承认不代替该约定 | 锯原木按板英尺，限1960表所列换算，不复原固定库受损公式字符
theorem logContract (specified different covered : Bool) :
    (covered ∧ ¬(¬specified ∨ ¬different) ↔
      covered ∧ specified ∧ different) := by grind

--@ 31233 31242 31243 | 外县测量师在本县作业亦可用子午线，年校指南针并未替代量具核准与基线比对 | 已在调查县测量，现场记录及公示另核，未另免校验
theorem compassCheck (resident works approved baseline : Bool) (annual : Nat) :
    ((resident ∨ works) ∧ ¬resident ∧ annual ≥ 1 ∧ ¬(approved ∧ baseline) ↔
      works ∧ ¬resident ∧ 0 < annual ∧ (¬approved ∨ ¬baseline)) := by grind

--@ 31236 31234 | NAD1983两区原点东距与北距交叉拼合不能形成任一合法原点对 | 仅两法定原点，米制X向东Y向北，不排除其他点恰有同值
theorem zoneOrigins (x y : Nat) :
    let valid := (x=200000 ∧ y=750000) ∨ (x=500000 ∧ y=0)
    ((x=200000 ∨ x=500000) ∧ (y=750000 ∨ y=0) ∧ ¬valid ↔
     (x=200000 ∧ y=0) ∨ (x=500000 ∧ y=750000)) := by omega

--@ 31235 31236 31238 31239 31240 | 旧图NAD1927两区原点英尺数均非NAD1983同区原点仅换单位可得 | 解读旧图，按米乘3937除1200精确交叉相乘，绝非真实地面点转换
theorem originIsNotUnits :
    (200000*3937 ≠ 600000*1200) ∧ (500000*3937 ≠ 200000*1200) ∧
      (750000*3937 ≠ 0*1200) := by decide

--@ 31235 | 换算公式与文中十二有效数字常量并非精确等值，1200米单位倍数的整数缩放差为400 | 按十的十一次方放大，不作实际容差或地理定位判断
theorem surveyRounding (units : Nat) :
    3937*100000000000*units = 1200*328083333333*units + 400*units := by omega

--@ 31238 | 即使终止新用命令具备仍可解释旧图 | §14命令与同意作为参数，§17买受人不被迫专赖此描述，非断言存在禁用命令
theorem oldMap (declared concur interpret : Bool) :
    ((¬(declared ∧ concur) ∨ interpret) ∧ (declared ∧ concur) ↔
     declared ∧ concur ∧ interpret) := by grind

--@ 31319 31320 31321 | 同县公制贸易秤送交已领标准的镇检定员须处理，领取同项薪资则不得再收费，商户另负登记及准确义务 | 非副局长自愿检定路径，沿用标准量具一般保管义务，核销售用量具
theorem metricSealer (received county salary recorded accurate : Bool) :
    ((received ∧ county) ∧ ¬(received ∧ county ∧ ¬salary) ∧ ¬(recorded ∧ accurate) ↔
     received ∧ county ∧ salary ∧ (¬recorded ∨ ¬accurate)) := by grind


--@ 33857 33858 33859 | 无主或合理寻找仍未找到者需两处公告及24小时，价值若裁为零仍须支付获准合理支出 | 合格团体申请，法定无价值事由是初证，终值另设，非推定必然无补偿
theorem animalNotice (known found noValueEvidence : Bool) (hours places expense : Nat) :
    ((¬known ∨ ¬found) ∧ 24 ≤ hours ∧ places ≥ 2 ∧ noValueEvidence ∧ 0 < 0+expense ↔
     ¬(known ∧ found) ∧ hours ≥ 24 ∧ 1 < places ∧ noValueEvidence ∧ 0 < expense) := by grind

--@ 33862 33863 33865 33866 | 拾获走失牲畜逾三月可拍卖仍保留年内主人的价款请求，普通财物年内返还未过期 | 未先出现并证权，拾得人描述公告均合法，拍前四日及两公共场所，整月时点
theorem strayAuction (months notice places : Nat) (marks : Bool) :
    (marks ∧ 3 < months ∧ months ≤ 12 ∧ 4 ≤ notice ∧ 2 ≤ places ↔
     marks ∧ 4 ≤ months ∧ months ≤ 12 ∧ 3 < notice ∧ 1 < places) := by grind

--@ 33862 33867 | 未依要求报告而所有开支均失补偿资格时，擅取的双倍合法费用没收额随之为零 | 无第133章例外，无其他合法费用，取走时价值封顶
theorem strayCosts (reported : Bool) (expenses value : Nat) :
    (0 < min (2*(if reported then expenses else 0)) value ↔
      reported ∧ 0 < expenses ∧ 0 < value) := by cases reported <;> simp <;> omega

--@ 33868 33874 | 客运行李与一般铁路货物各满等待期后，三或四周公告仅一般货物通过，净款去向仍不同 | 分案，按规定报纸每周一次，客运120天、一般货物一年，出售后三年内有权人举证请求
theorem carrierAuction (days months weeks : Nat) :
    (days ≥ 120 ∧ months ≥ 12 ∧ weeks ≥ 3 ∧ ¬(weeks ≥ 5) ↔
      119 < days ∧ 11 < months ∧ (weeks = 3 ∨ weeks = 4)) := by omega

--@ 33873 | 易腐列举货物无需广告出售的通知拒收路径和合理寻找不获路径互补 | 到目的地，拒收包含拒绝或遗漏付款及接货，须合理裁量
theorem perishableFreight (found notified refused : Bool) :
    ((¬found ∨ (notified ∧ refused)) ∧ ¬(notified ∧ refused) ↔
      ¬found ∧ (¬notified ∨ ¬refused)) := by grind

--@ 33875 33876 | 镇警手中不明主人财物一个月后及三周公告才可走此拍卖，现金不走拍卖 | 镇视同市，已移交指定人并依法通知，已知者另依挂号实收十日，不当成附加月门
theorem policeAuction (known money monthElapsed : Bool) (receipt weeks : Nat) :
    ((if known then 10 ≤ receipt else monthElapsed = true) ∧ ¬money ∧ weeks ≥ 3 ↔
      ¬money ∧ 2 < weeks ∧ ((known ∧ 9 < receipt) ∨ (¬known ∧ monthElapsed))) := by
  cases known <;> simp <;> grind

--@ 33869 33870 33875 | 进镇库不消灭限期内的净款请求，现金从警员取得起26月，其他从出售起24月 | 两案各起算后经过相同整月，已举证且有部门首长命令，费用已扣
theorem treasuryClaim (age gross charges : Nat) :
    (age ≤ 26 ∧ ¬(age ≤ 24) ∧ gross-charges > 0 ↔
      (age=25 ∨ age=26) ∧ charges < gross) := by omega

--@ 33871 | 洪水木料六个月内提出合理损害付款可替代实付，逾期移除另看与占有人约定 | 临水相邻地，未另议时才看期满归属
theorem floodTimber (age : Nat) (paid tender agreement : Bool) :
    (age ≤ 6 ∧ (paid ∨ tender) ∧ ¬paid ↔ age < 7 ∧ tender ∧ ¬paid) ∧
    (¬(age ≤ 6 ∨ agreement) ↔ 7 ≤ age ∧ ¬agreement) := by grind

--@ 34611 34653 | 收件次日正午前的自行开工期限与紧急立即入场条件分离，迟未开工的普通罚金下限另计 | 无其他处罚，前者用次日分钟，立即入场只核公共安全需要及地方命令，未推定执行
theorem unsafeStructure (minute fine : Nat) (safety order : Bool) :
    (minute ≤ 720 ∧ safety ∧ order ↔ safety ∧ order ∧ minute < 721) ∧
    (720 < minute ∧ 100 ≤ fine ∧ fine ≤ 1000 ↔ 721 ≤ minute ∧ 99 < fine ∧ fine < 1001) := by grind

--@ 34652 34653 | 住宅修缮免责字样要求十二点粗体，字形不符且无另罚时普通罚款范围100至1000 | 以点数恰十二及粗体为合式，未判更大点数或免责实体效力
theorem dwellingFont (bold : Bool) (fine : Nat) :
    (¬bold ∧ 100 ≤ fine ∧ fine ≤ 1000 ↔
      ¬bold ∧ fine-100 ≤ 900 ∧ 100 ≤ fine) := by grind

--@ 36566 36567 36568 | 轨道公司增资4%以内可免先向股东出售，达到面值仍可能因为主管机关认为过低受阻 | 已有资本100等面额股，普通配售自指定日起至少15日，拍卖另行公告
theorem railCapital (newShares days bid par : Nat) (publicHarm : Bool) :
    (¬(newShares ≤ 4) ∧ 15 ≤ days ∧ par ≤ bid ∧ ¬(par ≤ bid ∧ ¬publicHarm) ↔
      newShares ≥ 5 ∧ days > 14 ∧ bid ≥ par ∧ publicHarm) := by grind

--@ 36567 | 拍卖广告在十日内三报合计十五次不足以推出每报五次，恰十五时仅五五五合格 | 固定恰三家指定日报，已在规定地点公开竞价
theorem railAds (a b c : Nat) (sum : a+b+c=15) :
    (a ≥ 5 ∧ b ≥ 5 ∧ c ≥ 5 ↔ a=5 ∧ b=5 ∧ c=5) := by omega

--@ 36569 | 铁路长期债务上限之资本基数仅计1894年7月9日后合格现金溢价 | 单笔按所列法发行，YYYYMMDD，只证明计算基数增加而非授权可发额度
theorem railPremium (date months face premium : Nat) :
    (12 < months ∧ face < face+(if 18940709 < date then premium else 0) ↔
     13 ≤ months ∧ 18940710 ≤ date ∧ 0 < premium) := by split <;> omega

--@ 36570 | 铁路合并最终听证后30日内宣布批准仍不能替代签证备案 | 依法公告、听证、同意，其他要件另核
theorem railVote (last announced filed : Nat) :
    (last ≤ announced ∧ announced ≤ last+30 ∧ announced < filed ↔
     last ≤ announced ∧ announced-last ≤ 30 ∧ filed ≥ announced+1) := by omega

--@ 37560 37561 | 市镇专款挪用，受限持有人不能仅凭信托款专用义务突破救济限制 | 适格票据属第8编，专款误用，明示受托协议限制，另保留受托人权利
theorem municipalNotes (holder trustee restricted diversion : Bool) :
    (diversion ∧ holder ∧ ¬(holder ∧ ¬restricted) ∧ trustee ↔
      diversion ∧ restricted ∧ holder ∧ trustee) := by grind

--@ 38208 38210 38223 | 持牌评级组织五年必查，接受他州检查报告可替代；辅助资料机构不自行备案则属咨询组织 | §8牌照三年内有效且已续，§12只提供辅助资料不自行备案，独立三类测试
theorem organizationAudit (age since : Nat) (renewed accepted assists files : Bool) :
    ((age < 36 ∨ renewed) ∧ 5 ≤ since ∧ ¬accepted ∧ assists ∧ ¬files ↔
      since ≥ 5 ∧ (renewed ∨ age ≤ 35) ∧ ¬accepted ∧ ¬files ∧ assists) := by grind

--@ 38208 38213 38214 | 使用不合规顾问资料的禁止与故意隐瞒影响费率信息的罚款不同 | 保险人依赖推荐且已认定故意隐瞒时，逐次仅核§17上限，其他处罚不相加
theorem advisoryPenalty (breach conceal affectsRates : Bool) (fine : Nat) :
    (breach ∧ conceal ∧ affectsRates ∧ fine ≤ 500 ↔
     conceal ∧ breach ∧ fine < 501 ∧ affectsRates) := by grind

--@ 38219 38209 38210 38212 | 共同再保险就§14仍可被检查，§15年度统计计划并非§13列明转入项目 | 州内该类风险，单独再保与共同再保对照，普通直接承保另适用
theorem jointReinsurance (direct joint : Bool) :
    ((direct ∨ joint) ∧ ¬direct ↔ joint ∧ ¬direct) ∧
     (¬(direct ∨ joint) ↔ ¬direct ∧ ¬joint) := by grind

--@ 38218 38219 38220 38224 | 适用的主业保险人申请费率偏离，过高、过低或不公平差别任一均触发拒绝 | 合格本州直接风险，非海船、航空、机动车，双法重合已选择本章；须先有成员申请
theorem rateFairness (principal residentRisk member high low unfair : Bool) :
    (principal ∧ residentRisk ∧ member ∧ (high ∨ low ∨ unfair) ∧ ¬(high ∨ low) ↔
     principal ∧ residentRisk ∧ member ∧ ¬high ∧ ¬low ∧ unfair) := by grind

--@ 38221 38222 38211 | 火险费率备案默认提前十五日，获令最多再延三十日，生效前开听和城镇申请变更权限有别 | 普通备案，市镇申请经通知听证，延后属有必要的命令，不推断自动变价
theorem fireHearing (lead delay hearing : Nat) (town notified : Bool) :
    (lead=15 ∧ delay ≤ 30 ∧ hearing < lead+delay ∧ town ∧ notified →
      hearing < 45 ∧ hearing-delay ≤ 14 ∧ town ∧ notified) := by grind

--@ 38222 38215 | 在行备案的合格第三人申请与未经听证决定受害保险人申请均30日内开听，通知提前10日与15日的差异 | §7(b)非原备案人且理由善意成立，§18(a)依时书面申请，以收件日起，通知同时书面
theorem rateHearings (notice held : Nat) :
    (held ≤ 30 ∧ notice+10 ≤ held ∧ ¬(notice+15 ≤ held) ↔
     notice ≤ 20 ∧ held ≤ 30 ∧ 10 ≤ held-notice ∧ held-notice ≤ 14) := by omega

--@ 38214 38215 | 未遵令暂停必须过上诉期或获维持，法院未准停止执行不等于已维持 | 固定已上诉无停止、逾延长期且拟书面决定，暂停听证至少提前十日书面告知
theorem suspensionAppeal (notice : Nat) (affirmed stayed : Bool) :
    (10 ≤ notice ∧ ¬stayed ∧ ¬(10 ≤ notice ∧ affirmed) ↔
      notice ≥ 10 ∧ ¬affirmed ∧ ¬stayed) := by grind

--@ 38228 38226 38227 | 协助招揽的代理非纯文员，雇入与终止通知各30日，欺诈罪前科另可启动注册处分 | 持牌俱乐部售会员资格代理，通知起点各异，非自动撤证
theorem clubAgent (clerical assists convicted : Bool) (hire endDay : Nat) :
    (assists ∧ ¬clerical ∧ convicted ∧ ¬(hire ≤ 30 ∧ endDay ≤ 30) ↔
      convicted ∧ ¬clerical ∧ assists ∧ 31 ≤ max hire endDay) := by
  cases assists <;> cases clerical <;> cases convicted <;> simp <;> omega

--@ 38228 38229 38230 38231 | 收费俱乐部提供所列双项保障，已获俱乐部牌照仍需另购获授权保险并报送达代理 | 保释担保及事故疾病或死亡保障均有，非单纯应急救援，送达指定保险专员
theorem clubInsurance (dues promised licensed insurance appointment : Bool) :
    (dues ∧ promised ∧ licensed ∧ ¬(insurance ∧ appointment) ↔
      licensed ∧ dues ∧ promised ∧ (¬insurance ∨ ¬appointment)) := by grind

--@ 38233 38226 | 4月1日为代理注册续期日却已非俱乐部年报日前，同日交齐仍可能逾期 | 无展期，基于前12月31日，两名以上主要高管宣誓，会计师认证六个月内
theorem aprilStatement (leaders age : Nat) (beforeApril onApril : Bool) :
    (2 ≤ leaders ∧ age ≤ 6 ∧ onApril ∧ ¬beforeApril ∧ ¬(beforeApril ∧ 2 ≤ leaders ∧ age ≤ 6) ↔
     1 < leaders ∧ age < 7 ∧ onApril ∧ ¬beforeApril) := by grind

--@ 38234 38235 | 五年期满或审慎判断均触发检查，俱乐部或人员拒绝叠加通知听证可入处分 | 主管机关依法要求，非私人民事调取检查材料
theorem clubVisit (years : Nat) (prudent club staff hearing : Bool) :
    ((5 ≤ years ∨ prudent) ∧ (club ∨ staff) ∧ hearing ∧ years < 5 ↔
     years ≤ 4 ∧ prudent ∧ hearing ∧ (club ∨ staff)) := by grind

--@ 38236 38238 | 同一版面粗体警语在首页，10至13点只满足车辆防护保修的字号门 | 两类文书分别载法定内容，前者至少14点，后者至少10点，形式备案另审
theorem warnings (font : Nat) (bold front : Bool) :
    (front ∧ bold ∧ 10 ≤ font ∧ ¬(front ∧ 14 ≤ font) ↔
     bold ∧ front ∧ 10 ≤ font ∧ font ≤ 13) := by grind

--@ 38237 38238 38241 | 保修人选保险证明责任才联动保险资料登记和直索说明，合格请求60日届满仍不履行才进入直索 | 合同义务人非获授权保险人，保单有效且请求合格，只看保险路径
theorem warrantyInsurance (usesPolicy insurer identified : Bool) (elapsed : Nat) :
    (usesPolicy ∧ ¬insurer ∧ ¬identified ∧ 60 < elapsed ↔
      61 ≤ elapsed ∧ ¬identified ∧ usesPolicy ∧ ¬insurer) := by grind

--@ 38241 38242 | 以母公司审计净值达三千万但欠母公司保证仍缺登记条件，查实单次违反可处罚另负调查成本 | 不向SEC备案，已通知及可听证，登记年费至250与罚款至5000分开
theorem parentWarranty (net fee fine : Nat) (guarantee : Bool) :
    (30000000 ≤ net ∧ ¬(30000000 ≤ net ∧ guarantee) ∧ fee ≤ 250 ∧ fine ≤ 5000 ↔
     net > 29999999 ∧ ¬guarantee ∧ fee < 251 ∧ fine < 5001) := by grind


--@ 37563 29607 | 市镇本章债券票据的明示投资证券定性优先于相反票面记载，可排除第3编票据路径 | 仅核满足第8编证券范围者，无付款指令，固定其余流通条件
theorem securityRecital (issuedHere recital classifiedElsewhere : Bool) :
    let deemed := issuedHere ∨ classifiedElsewhere
    let erroneous := recital ∨ classifiedElsewhere
    (¬erroneous ∧ ¬(¬deemed) ↔ issuedHere ∧ ¬recital ∧ ¬classifiedElsewhere) := by grind


--@ 29091 29093 | 单纯土地有章列公害不当然担责；明知妨碍或违反书面命令另计逐日民事额 | 单一持续违反，行为均明知且属§12对象，仅计算最大额
theorem treeOrders (obstruction order : Bool) (days : Nat) :
    ((if obstruction ∨ order then 25000*days else 0) > 25000 ↔
      (obstruction ∨ order) ∧ 2 ≤ days) := by split <;> grind

--@ 29094 29095 29142 | 位于本镇的州管土地可在地理进入权限内，却被排除在地方主管一般办理义务之外 | 合格受任人员，固定法定公务及其他合法进入条件，州地另有负责人
theorem stateParcel (inside stateControl authorized : Bool) :
    ((inside ∧ authorized) ∧ ¬(inside ∧ ¬stateControl) ↔
     authorized ∧ inside ∧ stateControl) := by grind

--@ 29095 29103 | 镇经理临时指派限缺席或失能，扩展权限还须专门拨款，不能据此推三年正式任命 | 有经理的镇，其他食叶害物，临时且已作指定
theorem actingOfficer (absent disability appropriation : Bool) :
    ((absent ∨ disability) ∧ ¬((absent ∨ disability) ∧ appropriation) ↔
      ¬appropriation ∧ (absent ∨ disability)) := by grind

--@ 29091 29096 29098 | 两项地方财政责任合计不超估价一千五百分之一，达额后进一步援助价值只及超支的一半 | 合规、年度定额、确已支满后再支，应申请而非必获
theorem excessBudget (a b valuation spent aid : Nat) (h : a+b ≤ spent) :
    (1500*(a+b) ≤ valuation ∧ 2*aid ≤ spent-(a+b) ↔
     a+b ≤ valuation/1500 ∧ a+b+2*aid ≤ spent) := by omega

--@ 29098 29101 | 经两项批准可不再拨款用于行道树资助，受助镇须库存五年内、计划批准且不得把除害开支并入一般返还 | 合规、资金已指定且有申请，单验一般照管线与五成上界
theorem ordinaryTrees (age upkeep nuisance request : Nat) (finance commissioner plan : Bool) :
    (finance ∧ commissioner ∧ plan ∧ age ≤ 5 ∧
     2*request ≤ upkeep+nuisance ∧ ¬(2*request ≤ upkeep) ↔
     finance ∧ commissioner ∧ plan ∧ age < 6 ∧
     0 < 2*request-upkeep ∧ 2*request-upkeep ≤ nuisance) := by
  cases finance <;> cases commissioner <;> cases plan <;> simp <;> omega

--@ 29097 29101 29126 | 主管按年列支及提交年报不弥补地方月报遗漏的公私地分列或逾次月25日 | 两类开支均有，上级年度报告已列各镇及州林明细，地方凭证其余齐
theorem localExpenses (day : Nat) (publicSplit elmSeparate annual : Bool) :
    (annual ∧ ¬(day ≤ 25 ∧ publicSplit ∧ elmSeparate) ↔
     annual ∧ (26 ≤ day ∨ ¬publicSplit ∨ ¬elmSeparate)) := by grind

--@ 29105 29108 | 全树命令有特定证明门，九月至二月收到通知且确需延后才可走次年三月底外限 | 只论程序时限，仍需处理，无失控特殊情形，三月底指收件后最近三月底
theorem seasonalDeadline (month days : Nat) (proof necessary byMarch : Bool) (lo : 1 ≤ month) (hi : month ≤ 12) :
    (proof ∧ 30 < days ∧ (days ≤ 30 ∨ ((month ≥ 9 ∨ month ≤ 2) ∧ necessary ∧ byMarch)) ↔
     proof ∧ days ≥ 31 ∧ necessary ∧ byMarch ∧
     (month=1 ∨ month=2 ∨ month=9 ∨ month=10 ∨ month=11 ∨ month=12)) := by grind

--@ 29110 29098 | 困难分摊下所有人初始至少四分之一，地方列账至多四分之三，后续减免不得加入地方列账 | §26F已上诉且必要性和支付困难均获认定，已行使分摊裁量，不混同§16实际援助额
theorem treeApportionment (total owner abatement : Nat) (h : owner ≤ total) (q : total ≤ 4*owner) :
    4*(total-owner) ≤ 3*total ∧
      (total-owner+abatement > total-owner ↔ 0 < abatement) := by omega

--@ 29113 29122 | 林务官调查报告职责不以报酬为前提，给付须明细且同时受核定费率和可用经费限制 | 受指示调查，单计一单位时间，同一年度会议差旅另限一次
theorem wardenPay (rate funds bill : Nat) (itemized : Bool) :
    (itemized ∧ bill ≤ rate ∧ bill ≤ funds ↔
      itemized ∧ bill ≤ min rate funds) ∧ (rate ≤ funds ∨ min rate funds < rate) := by
  cases itemized <;> simp <;> omega

--@ 29114 29115 29116 29141 | §30普通林地购买平均每英亩五元，取得后由州林管理，年度经费与批准另限支出，特别劳务义务限可行 | 不含防火瞭望塔，已获购地批准，后两项也适用于§33购买，非征收价格
theorem forestPurchase (acres cost budget outlay : Nat) (approval practicable : Bool) :
    (cost ≤ 5*acres ∧ approval ∧ outlay ≤ budget ∧ ¬practicable ↔
     approval ∧ ¬practicable ∧ 0 = (cost-5*acres)+(outlay-budget)) := by
  cases approval <;> cases practicable <;> simp <;> omega

--@ 29102 29115 | 土地赠与未在契据保留回购权即无该权，另类实验林购买的回购期届满未购则州林化 | 两宗土地，前案州总检察长准权证，后案限1908年法及相应后法
theorem repurchase (reservation expired repurchased : Bool) :
    (¬reservation ∧ expired ∧ ¬repurchased ↔ ¬(reservation ∨ repurchased) ∧ expired) := by grind

--@ 29119 | 设施许可授予后14日备案与变更后14日上诉不取同一起点，后者从命令副本备案算 | 已通知听证，适格权利人，授予与变更分案，误以签令日计会提前截断
theorem forestAppeal (grantDelay orderFiled filedAppeal : Nat) :
    (grantDelay ≤ 14 ∧ orderFiled ≤ filedAppeal ∧ filedAppeal ≤ orderFiled+14 ∧
      ¬(filedAppeal ≤ 14) ↔
     grantDelay < 15 ∧ 15 ≤ filedAppeal ∧ orderFiled ≤ filedAppeal ∧
     filedAppeal-orderFiled ≤ 14) := by omega

--@ 29118 29115 | 旧回购期未过时不能仅依州林身份推出域内执法职责，第131章特定条款则全州 | 单看旧实验林特别入列路径，授权林务人员，§81与一般鱼鸟兽执法分开
theorem statewideWarden (expiry boughtBack special : Bool) :
    (((expiry ∧ ¬boughtBack) ∨ special) ∧ ¬(expiry ∧ ¬boughtBack) ↔
     special ∧ (¬expiry ∨ boughtBack)) := by grind

--@ 29120 29140 29143 | 镇林提出申请后仍可等现场批准，州苗圃产出须州内使用，另项示范收费不超过实际成本 | 经核准的镇申请地点，检查批准为可暂缓事由而非绝对发放条件
theorem townStock (applied inState inspected approved : Bool) (price cost : Nat) :
    (applied ∧ inState ∧ ¬(inspected ∧ approved) ∧ price ≤ cost ↔
     inState ∧ applied ∧ (¬inspected ∨ ¬approved) ∧ price-cost=0) := by grind

--@ 29123 29124 29125 | 步道可由已有专项资金支持，规划义务不令地方出资自动生效，仍须当地授权并书面约定 | 受控土地州步道，位置另核是否在出资镇内，计划及可用专款单列
theorem trailFunding (plan earmarked authorized written withinTown : Bool) :
    (plan ∧ earmarked ∧ ¬(authorized ∧ written ∧ withinTown) ↔
     plan ∧ earmarked ∧ (¬authorized ∨ ¬written ∨ ¬withinTown)) := by grind

--@ 29123 29150 | 一般步道毗邻人围用要求不妨碍步行，特定步道他用只论不实质干扰，两测试在轻微妨碍时分开 | 两路各自具其他许可要件，未判同一土地上特别法优先
theorem trailUses (interference substantial : Bool) (sub : substantial → interference) :
    ((¬interference ↔ ¬substantial) ↔ (interference ↔ substantial)) ∧
     ¬(substantial ∧ ¬interference) := by grind

--@ 29150 | 阿巴拉契亚步道条文禁止征收不大于200英尺的沿线带，反转宽度方向会令该项禁限的真假全反 | 只核该句禁止项，非断言宽地带即有权征收
theorem narrowStrip (width : Nat) :
    ((width ≤ 200 ∨ width > 200) ∧ ¬(width ≤ 200 ∧ width > 200)) ∧
    (width = 200 → ¬(width > 200)) := by omega

--@ 29164 | 保护区新排废水与雨水设施走不同路径，一二户住宅附属设施例外不解除前项 | 区内非排除河段，固定新废水排放另禁、纯雨水流入，两机关批准缺一均不够
theorem runoff (homes : Nat) (planning conservation : Bool) (positive : 0 < homes) :
    (¬(homes=1 ∨ homes=2) ∧ ¬(planning ∧ conservation) ↔
     3 ≤ homes ∧ (¬planning ∨ ¬conservation)) := by grind

--@ 29128 29138 | 两个委员会到齐均九人，州林业委员会八名委任者全投二选一时仅四四可由当然委员投票 | 许可委员会另由三指定及六委任组成，不套平票规则
theorem forestryBodies (yesVotes : Nat) (all : yesVotes ≤ 8) :
    (3+3+2)+1 = 3+6 ∧ (yesVotes = 8-yesVotes ↔ yesVotes=4) := by omega

--@ 29128 | 委员会自行动议以外的25人请愿路径仍保留至少三地听证 | 限州内合格请愿人，无另行请愿，协作人仅获准履行§42事项
theorem forestHearings (petition venues : Nat) (ownMotion : Bool) :
    ((ownMotion ∨ 25 ≤ petition) ∧ ¬ownMotion ∧ ¬(3 ≤ venues) ↔
     24 < petition ∧ ¬ownMotion ∧ venues ≤ 2) := by grind

def cuttingException (ownerUse : Bool) (boardFeet : Nat) := ownerUse ∨ boardFeet ≤ 25000
--@ 29129 29130 29131 29133 | 非豁免营利采伐已有执照、法定期内无回应，湿地与非湿地的无最终令开工路径分开 | 同一地块一次按板英尺单一计量，无其他例外，通知齐、现场有副本并遵计划；未断言罚款
theorem wetlandPlan (amount : Nat) (privateUse wet licensed silence : Bool) :
    (¬cuttingException privateUse amount ∧ licensed ∧ silence ∧
      ¬(licensed ∧ silence ∧ ¬wet) ↔
     ¬privateUse ∧ 25001 ≤ amount ∧ licensed ∧ silence ∧ wet) := by
  unfold cuttingException
  grind

--@ 29129 29130 | 违反已批计划的一百元每英亩罚款上限与即时停工权不同，等待期沉默未豁免遵守计划 | 非§44地块，整亩，全程无其他缺陷，不由有权发令推已停工
theorem acreFine (acres fine : Nat) (departs : Bool) :
    (departs ∧ 0 < fine ∧ fine ≤ 100*acres ↔
     departs ∧ 0 < acres ∧ 0 < fine ∧ (fine+99)/100 ≤ acres) := by
  cases departs <;> simp <;> omega

--@ 29129 | 林地决定首诉、听证、书面决定和再诉各在末日时恰55日 | 四段为已按适用规则计的经过日，同日送达，无额外间隔
theorem cuttingReview (a b c d : Nat) (x : a ≤ 10) (y : b ≤ 10) (z : c ≤ 5) (w : d ≤ 30) :
    a+b+c+d ≤ 55 ∧ (a+b+c+d = 55 ↔ a=10 ∧ b=10 ∧ c=5 ∧ d=30) := by omega

--@ 29133 29134 29135 29136 | 林业师执业许可按周年到期，营利采伐证按6月30日；初次无证公开自称并作专业估值与届满仍执业不同 | 无欺诈申领，均未续期，前一案无任何林业师证，第二案周年届满但未到当年六月底
theorem distinctLicenses (anniv today : Nat) (claims appraisal : Bool) :
    ((claims ∧ appraisal) ∨ (anniv < today ∧ appraisal)) ∧ today < 630 ↔
      appraisal ∧ today ≤ 629 ∧ (claims ∨ anniv < today) := by grind

--@ 29139 | 研究所咨询会人选齐备且不兼任时，校长唯一可选席使总额17或18 | 已设且主席履职，两院及主席所任者已全部到位
theorem advisorySeat (optional : Nat) :
    (optional ≤ 1 ↔ 6+3+optional+2+2+4 = 17 ∨ 6+3+optional+2+2+4 = 18) := by omega


--@ 29194 29220 29223 | 个人执照、产品登记和经销证分别按期申请且付费，视同续存都至90日期满或通知较早者 | 不把续存终点当新证失效，三项原届满日相同，日数按已过计，通知含续准、修改或拒绝
theorem extensionTriplet (personal product dealer today : Nat) :
    ((today < min 90 personal ∧ today < min 90 product ∧ today < min 90 dealer) ↔
     today < min 90 (min personal (min product dealer))) ∧
    ((today < min 90 personal ∧ ¬(today < min 90 dealer)) ↔
     dealer ≤ today ∧ today < 90 ∧ today < personal) := by omega

--@ 29204 29222 29197 | 小组认定主体不胜任即应拒绝，受不利益者可要求听证，所定窗口最多21日而不必恰为21 | 合格申请、无另因，指定时限且决定载权利通知，及时收到才进入此听证路径
theorem administrativeDenial (limit elapsed : Nat) (incapable adverse : Bool) :
    ((incapable ∨ adverse) ∧ limit ≤ 21 ∧ elapsed ≤ 21 ∧ ¬(elapsed ≤ limit) ↔
     (adverse ∨ incapable) ∧ limit < elapsed ∧ elapsed ≤ 21) := by grind

--@ 29196 29197 | 仅有潜在违反可发行政令，及时听证请求后仍立即暂行执行另须特定危险判断及暂行决定 | 排除已撤回或已届满，均为裁量，不推即时执行当然停止
theorem provisionalOrder (potential danger order appealed : Bool) :
    (potential ∧ appealed ∧ ¬(danger ∧ order) ↔
     (potential ∧ appealed ∧ ¬danger) ∨ (potential ∧ appealed ∧ danger ∧ ¬order)) := by grind

--@ 29198 29199 29201 | 学校通知违规连续两天，已收同项警告时两种民事上限合计22000，收款入专款不自动授权支出 | 年内已警告，两日均在其后，§14民事而非刑罚，§14A另计，单看§§6C–6I
theorem schoolFund (civil admin : Nat) (appropriated : Bool)
    (h : civil ≤ 2*10000) (k : admin ≤ 2*1000) :
    civil+admin ≤ 22000 ∧
    (civil+admin=22000 ↔ civil=20000 ∧ admin=2000) ∧
    (0 < civil+admin ∧ ¬(appropriated ∧ 0 < civil+admin) ↔
     (0 < civil ∨ 0 < admin) ∧ ¬appropriated) := by
  cases appropriated <;> simp <;> omega

--@ 29197 29199 | 指定十四日的一般决定听证与二十一日行政罚听证出现七个不同结果日 | 起算日相同，符合书面送达方式且同日收件，前者为合法指定的示例，后者自通知日期
theorem separateNotices (elapsed : Nat) :
    (elapsed ≤ 21 ∧ ¬(elapsed ≤ 14) ↔ 15 ≤ elapsed ∧ elapsed-15 < 7) := by omega

--@ 29200 29221 | 检查所获秘密工艺依请求且无执行披露需要应保密，公共报告另不得泄露地点身份 | §7A(d)公开发布，不含依法调查或具保密承诺的定向共享，检查有合法令状
theorem inspectionPrivacy (asked enforcement identifies : Bool) :
    (identifies ∧ ¬(asked ∧ ¬enforcement) ↔
     (identifies ∧ ¬asked) ∨ (identifies ∧ enforcement)) := by grind

--@ 29205 | 受任五年主管离任恢复有分类或特别任期者，任内参加晋升考试保护只明及原分类者 | 原已具考试资格，恢复原岗或同部门同薪等职，保留工龄
theorem directorTenure (classified tenure eligible : Bool) :
    ((classified ∨ tenure) ∧ eligible ∧ ¬(classified ∧ eligible) ↔
     tenure ∧ eligible ∧ ¬classified) := by grind

--@ 29195 29206 | 就必要储存限制订规有明确义务，订规还须委员会同意与30A程序，合作协议不由该程序门推出 | 限本章授权，适格合作事项，非认定不受其他法要求
theorem regulationRoute (necessary approved procedure : Bool) :
    (necessary ∧ approved ∧ ¬(approved ∧ procedure) ↔
     necessary ∧ ¬procedure ∧ approved) := by grind

--@ 29210 | 跨两镇的公告不以总版面或平均提前量替代逐镇48小时，机关21天另计 | 适格公用事业线用地，机关与挂号通知均到，版面内容均合格
theorem dualPublication (a b : Nat) :
    ((96 ≤ a+b ∧ ¬(48 ≤ a ∧ 48 ≤ b)) ↔
     (a < 48 ∧ 96 ≤ a+b) ∨ (b < 48 ∧ 96 ≤ a+b)) ∧
    (a+b=96 → (48 ≤ a ∧ 48 ≤ b ↔ a=48 ∧ b=48)) := by omega

--@ 29202 29211 29212 29218 | 私校连续五日无课只使通常户外逐人通知例外，共用区张贴前两工作日及后72小时仍分开 | 非受监督职校训练、非抗微生物及特定蚊控，已备标准通知；不涉及紧急程序
theorem schoolPosting (closed lead afterHours : Nat) (training : Bool) :
    ((training ∨ closed ≥ 5) ∧ ¬(training ∨ (lead ≥ 2 ∧ afterHours ≥ 72)) ↔
     ¬training ∧ 5 ≤ closed ∧ (lead ≤ 1 ∨ afterHours ≤ 71)) := by grind

--@ 29213 29202 | 私立中学计划须兼顾内外，机关备案与现场留存可供公开查阅是两处义务 | 2001年11月1日制度，法定一般计划也须履行，副本按份计
theorem schoolCopies (filed site : Nat) (ins outs : Bool) :
    (filed+site=2 ∧ ins ∧ outs ∧ ¬(1 ≤ filed ∧ 1 ≤ site) ↔
     ins ∧ outs ∧ ((filed=2 ∧ site=0) ∨ (filed=0 ∧ site=2))) := by grind

--@ 29216 | 一次紧急豁免的申请有两个入口，许可承诺与立即威胁、无替代判定并列，不判事后通知 | 仅比较授权条件，主管机关另行决定，事后通知还须必要性，紧急记录转引单列
theorem emergencySchool (unlisted urgent threat viable commitment : Bool) :
    ((unlisted ∨ urgent) ∧ ¬(threat ∧ ¬viable ∧ commitment) ↔
      (urgent ∨ unlisted) ∧ (¬threat ∨ viable ∨ ¬commitment)) := by grind

--@ 29221 | 第一次报告审查公开、系统启动及年度公开的时点依次差一年 | 只核§7A拨款已有、按年周年，未推定审查结果已纳入
theorem reportingMilestones (year : Nat) :
    ((2001 ≤ year ∧ ¬(2002 ≤ year)) ↔ year=2001) ∧
     ((2002 ≤ year ∧ ¬(2003 ≤ year)) ↔ year=2002) := by omega

--@ 23905 23913 | 航空燃油季度均价每加仑为偶数美分时，按5%折成十分之一美分，法定五美分下限何时改变计税 | 适用镇、已计不含税加权价、正税交易，一加仑，刻意避开半值舍入
theorem fuelFloor (pairs : Nat) :
    (max 50 pairs ≠ pairs ↔ 2*pairs < 100) ∧
    (max 50 pairs = 50 ↔ 2*pairs ≤ 100) := by omega

--@ 23905 23908 23913 | Hanscom四镇均采用时总额固定则迁移分布不改任何一镇分配，逐地归属法仅在四等份时相同 | 机场专属收入仅四镇，所有款项以相同最小单位并整除，款项移转不改变适用及总额
theorem hanscom (a b c d k : Nat) (sum : a+b+c+d = 4*k) :
    (a+b+c+d)/4=k ∧ (b+a+c+d)/4=k ∧
    ((a=k ∧ b=k ∧ c=k ∧ d=k) ↔ (a=b ∧ b=c ∧ c=d)) := by omega

--@ 23908 | 若假定仅三镇采用再改为四镇，机场总额12k不变，原三镇各少k，新增一镇得3k | 地方选择敏感度，不声称真实改革，未作HATS支出分配
theorem fourthTown (k : Nat) :
    (12*k)/3 - (12*k)/4 = k ∧ 3*((12*k)/3 - (12*k)/4)=(12*k)/4 ∧
    ((12*k)/3=(12*k)/4 ↔ k=0) := by omega

--@ 23906 23907 | 跨州销售获联邦豁免时，征收即便已交税审机关或总检察长，禁令诉被告仍为税务专员 | 仅章内管辖和诉讼对象，无豁免不推必征或必缴
theorem federalSale (interstate allowed board attorney : Bool) :
    (interstate ∧ ¬allowed ∧ (board ∨ attorney) ↔
      (board ∧ interstate ∧ ¬allowed) ∨ (attorney ∧ interstate ∧ ¬allowed)) := by grind

--@ 23911 23912 | 有用售证仅满足储存并加注的执照门，向另一持牌用售人交付仍须供应商证及双份单据 | 许可均有效，非自用，三年记录保存单核
theorem fuelSeller (supplier user duplicate : Bool) (years : Nat) :
    ((supplier ∨ user) ∧ ¬supplier ∧ duplicate ∧ years ≥ 3 ↔
     user ∧ ¬supplier ∧ 2 < years ∧ duplicate) := by grind

--@ 23914 23915 | 非飞行使用的返还合格最低一美元，合并两笔各未达额但总计足额可跨金额门 | 仅作单一请求金额合计，宣誓、原件和消费事实均齐，不推允许任意合并，通常税负由买方承担
theorem refundClaim (a b : Nat) (ha : a < 100) (hb : b < 100) :
    (100 ≤ a+b ↔ 100-a ≤ b) ∧ (100 ≤ a+b → 0<a ∧ 0<b) := by omega

--@ 23917 | 转让漏书面通知的受让人责任受取得财产价值封顶，日后新增税额不计 | 转让日应计税罚息合计，通知具备时只排除此路径
theorem successionCap (tax penalty interest value : Nat) (notice : Bool) :
    ((if notice then 0 else min value (tax+penalty+interest)) < tax+penalty+interest ↔
     (notice ∧ 0 < tax+penalty+interest) ∨ value < tax+penalty+interest) := by
  cases notice <;> simp <;> omega

--@ 23918 23913 | 未缴税交付给非持牌使用人时，卖方明知或应知与自有租用航空器的使用人路径可分离 | 固定双方未持牌，本州适用镇有到期税，两个收取来源不作双重计税
theorem unlicensedFuel (knows shouldKnow own leased : Bool) :
    (((knows ∨ shouldKnow) ∧ ¬(own ∨ leased)) ∨
     ((own ∨ leased) ∧ ¬(knows ∨ shouldKnow)) ↔
      ¬((knows ∨ shouldKnow) ↔ (own ∨ leased))) := by grind


--@ 23725 23736 | 非连锁业者按直接采购与转售比例双75%入批发定义时，兼制造商同址仍要分证 | 单一口径购入100单位，无独立场所备货路径，两种活动均非豁免
theorem dualTobacco (direct resale : Nat) (maker makerLicense wholesaleLicense : Bool) :
    (75 ≤ min direct resale ∧ maker ∧ makerLicense ∧ ¬(makerLicense ∧ wholesaleLicense) ↔
      75 ≤ direct ∧ 75 ≤ resale ∧ maker ∧ makerLicense ∧ ¬wholesaleLicense) := by
  cases maker <;> cases makerLicense <;> cases wholesaleLicense <;> simp <;> omega

--@ 23736 23726 | 含货且无证机器的封存裁量不必等无标识持有满72小时，空机另有特定持有者例外 | 只核第64C章税务规则，无牌且无标识，非机器经营许可建议
theorem machineTime (elapsed : Nat) (loaded dealer : Bool) :
    (loaded ∧ ¬(72 < elapsed ∧ ¬(¬loaded ∧ dealer)) ↔
     loaded ∧ elapsed ≤ 72) ∧
    (¬loaded ∧ 72 < elapsed ∧ ¬(72 < elapsed ∧ ¬(¬loaded ∧ dealer)) ↔
     ¬loaded ∧ dealer ∧ 73 ≤ elapsed) := by grind

--@ 23727 23764 | 同一销售书面交付和副本保存义务不替代零售商本州留档，三年期内一方遗失即打破全链 | 合格批发销售，双方均无例外，分别用保管月数
theorem recordChain (seller buyer : Nat) (delivered inState : Bool) :
    (delivered ∧ seller ≥ 36 ∧ ¬(inState ∧ buyer ≥ 36) ↔
      delivered ∧ 36 ≤ seller ∧ (¬inState ∨ min seller buyer < 36)) := by
  cases delivered <;> cases inState <;> simp <;> omega

--@ 23728 23729 23730 23733 | 零售推定成本按发票与近30日重置孰低加四分之一；误用孰高会多标哪些合同 | 普通渠道，无折扣、无反证，固定损害竞争意图且无豁免，不以低价初证替代恶意认定
theorem underCost (invoice replacement price : Nat) :
    (4*price < 5*max invoice replacement ∧ ¬(4*price < 5*min invoice replacement) ↔
     (5*invoice ≤ 4*price ∧ 4*price < 5*replacement) ∨
     (5*replacement ≤ 4*price ∧ 4*price < 5*invoice)) := by omega

--@ 23729 23730 23738 | 无替代成本证明、无运费时连锁批销推定加价低于一般批销，协助的高管责任随适用违法而变 | 基本成本200整数单位，固定不正当意图、协助及无其他例外，十店全同主或25处售货机
theorem chainMarkup (stores machines price : Nat) (common : Bool) :
    let chain := (10 ≤ stores ∧ common) ∨ 25 ≤ machines
    (price < 204 ∧ ¬(price < (if chain then 201 else 204)) ↔
     chain ∧ 201 ≤ price ∧ price ≤ 203) := by
  dsimp
  split <;> grind

--@ 23731 23732 | 真清仓须说明原因及数量，落在例外或破产售价均不能用作降价匹配基准 | 竞争者正好成本价、同品、善意，除清仓外无§15事由，仅核§16
theorem clearanceBasis (clear reason qty bankrupt : Bool) :
    (clear ∧ ¬bankrupt ∧ ¬(clear ∧ reason ∧ qty) ↔
      clear ∧ ¬bankrupt ∧ (¬reason ∨ ¬qty)) := by grind

--@ 23734 23735 23737 | 行业调查可为证据并不使破产拍卖低发票价可据以降价，虚价证据仍应考虑 | 确有本区域调查且有伪价线索，正常渠道同量30日重置价格，不推调查定价拘束
theorem costEvidence (survey fictitious forced : Bool) (invoice ordinary : Nat) :
    (survey ∧ fictitious ∧ ¬(¬forced ∨ ordinary ≤ invoice) ↔
      survey ∧ fictitious ∧ forced ∧ invoice+1 ≤ ordinary) := by grind

--@ 23742 23768 23770 | 普通净额仅超169800000部分取四成，特别附加专款误并后何时虚增地方额 | 仅按分配文字且先剔除§6另拨及§§7A、7C等专款，金额乘五避免舍入，未断言现有账目
theorem localAidThreshold (regular a c : Nat) :
    (2*(regular-169800000) < 2*(regular+a+c-169800000) ↔
     169800000 < regular+a+c ∧ 0 < a+c) := by omega

--@ 23766 23768 23770 | 二十支含尼古丁首次征税且无联邦不足额，三层合351美分；误拆压紧分数会多1200美分 | §6按St.2013 c.46 §45核150又二分之一毫，计算单位半毫，固定未先付
theorem fractionSpacing (federalHalfMills : Nat) (h : 16 ≤ federalHalfMills) :
    20*((301+(16-federalHalfMills))+25+25) = 351*20 ∧
    20*(1501+25+25) - 351*20 = 1200*20 := by omega

--@ 23766 23768 23770 | 无烟烟草按价替代各条计支算法，三层160、25、25合210%，正价时错去任一附加都会少征 | 首次适用无重复，购买价为非负整数，金额放大百倍
theorem smokePrice (price : Nat) :
    160*price+25*price+25*price = 210*price ∧
    (160*price+25*price=210*price ↔ price=0) := by omega

--@ 23725 23743 23771 | 获授权贴花者的缴纳义务不等于任一高管个人责任，§7D还看本人负缴纳义务并未缴 | 无另法或特别责任身份，固定公司应纳并欠缴，个人是否负此义务单列
theorem responsibleOfficer (stamp duty officer : Bool) :
    (stamp ∧ officer ∧ ¬(officer ∧ duty) ↔
     stamp ∧ ¬duty ∧ officer) := by grind

--@ 23769 23772 | 同额批价且未出口，普通雪茄及电子尼古丁产品两项税额之差为批价35%，出口时该差消失 | 非小雪茄，联邦允许征收，依各自定义得到同一批价，单位放大百倍
theorem productsExcise (price : Nat) (exported : Bool) :
    let a := if exported then 0 else 40*price
    let b := if exported then 0 else 75*price
    (b-a = (if exported then 0 else 35*price)) ∧ (a=b ↔ exported ∨ price=0) := by
  cases exported <;> simp <;> omega

--@ 23763 23765 | 专组20人为合计，次年3月1日报告与部门每六个月报告独立，一方到齐不能替代另一方 | 两来源单位为全部，年度报告及时，部门两个半年度窗口逐个查
theorem taskForce (a b : Nat) (march first second : Bool) :
    (20 ≤ a+b ∧ a < 20 ∧ b < 20 ∧ march ∧ ¬(first ∧ second) ↔
      20-a ≤ b ∧ a ≤ 19 ∧ b ≤ 19 ∧ march ∧ (¬first ∨ ¬second)) := by grind

--@ 23773 | 本州居民的保管人可本人或通常住所送达，建筑内查获还须建筑张贴且提前十四日 | 正式副本，合格送达人，非裁判结果
theorem hearingService (personal abode posted : Bool) (days : Nat) :
    ((personal ∨ abode) ∧ posted ∧ 14 ≤ days ∧ ¬personal ↔
      posted ∧ abode ∧ ¬personal ∧ 13 < days) := by grind


--@ 31246 31247 31237 31241 | 两岛县承认合格坐标说明足以定位仍不生唯信义务，误用大陆正式标识的差集恰为两岛县 | 仅在州内地界说明采用系统，先满足坐标准确和州平面系统引用门；买方另要资料不否认法定充分性
theorem islandDescription (dukes nantucket plane mainland asksMore : Bool) :
    let proper := plane ∧ (mainland ↔ ¬(dukes ∨ nantucket))
    ((plane ∧ mainland ∧ ¬proper ↔ plane ∧ mainland ∧ (dukes ∨ nantucket)) ∧
     (proper ∧ ¬(proper ∧ ¬asksMore) ↔ proper ∧ asksMore)) := by grind

--@ 29132 29128 | 合作者雇员获准履行§42任务和委员会修改最低规则是两条路径，前者满足并不填补后者听证缺口 | 合格合作组织、主任批准和授权均查，只查有权自行动议修订时的听证地点数
theorem delegatedDuties (places : Nat) (organization approval authorized : Bool) :
    let mayAssist := organization ∧ approval ∧ authorized
    (mayAssist ∧ ¬(mayAssist ∧ 3 ≤ places) ↔
     organization ∧ approval ∧ authorized ∧ places < 3) := by grind

--@ 29219 29221 | 报告系统按时审议纳入范围及公开结论，仍可缺本章一般适用审查或咨询，缺口精确分开 | 拨款已有，§7A(c)针对抗微生物一类，1月31日为零，未把审查义务解释为必须纳入
theorem distinctReviews (publication : Int) (inSystem inChapter consulted : Bool) :
    let published := publication ≤ 0 ∧ inSystem
    (published ∧ ¬(published ∧ inChapter ∧ consulted) ↔
      publication ≤ 0 ∧ inSystem ∧ (¬inChapter ∨ ¬consulted)) := by grind


--@ 28694 28699 | 县投票旧B题多数同意仍被2010州禁止覆盖；A题赛马按投该题人数计算 | 两题投票人数固定相同，2010-01-01后至2027-12-15废止前，只查县门与禁犬条，不论外地转播
theorem countyOverride (horse dog ballots : Nat) :
    let oldPair := ballots < 2*horse ∧ ballots < 2*dog
    let newPair := ballots < 2*horse ∧ False
    (oldPair ∧ ¬newPair ↔ ballots < 2*min horse dog) ∧
    (ballots=100 ∧ horse=51 ∧ dog=51 → oldPair ∧ ¬newPair) := by dsimp; simp <;> omega

--@ 28696 28697 | Berkshire与Hampshire县集市C题的四届周期自1958起同步，四次同向后的重启有独立门 | 各县在原定四年时点分别测试，取首次已连四次且同一日期递交，10%按各县登记总人数
theorem fairQuestion (cycle lead signB signH rollB rollH : Nat) :
    1954+4*(cycle+1)=1958+4*cycle ∧
    ((60≤lead ∧ rollB≤10*signB) ∧ ¬(60≤lead ∧ rollH≤10*signH) ↔
      lead≥60 ∧ rollB≤10*signB ∧ 10*signH<rollH) := by omega

--@ 28691 28694 | 赛马县多数不能替代非集市镇址复决，镇平票即失地方批准 | 假定及时有效12%抗议获重议且未撤销，在45日内复决，县镇各仅计就题投票
theorem trackLocation (yesTown noTown yesCounty noCounty : Nat) :
    (yesCounty+noCounty < 2*yesCounty ∧ ¬(yesTown+noTown < 2*yesTown) ↔
     noCounty < yesCounty ∧ yesTown ≤ noTown) ∧
    (yesTown=noTown → ¬(yesTown+noTown<2*yesTown)) := by omega

--@ 28703 28705 | 二次申请同地同人同年免新听证仍可能越过平地马19时时限，驾车赛时间可过 | 非集市，已按通知听证并处理首件，始时为10点，整点比较§2申报门，排除§3另许
theorem trackRenewal (finish : Nat) (sameSite samePerson inYear : Bool) :
    ((sameSite ∧ samePerson ∧ inYear) ∧ (10 ≤ finish ∧ finish ≤ 24) ∧ ¬(10 ≤ finish ∧ finish ≤ 19) ↔
     sameSite ∧ samePerson ∧ inYear ∧ 20 ≤ finish ∧ finish ≤ 24) := by grind

--@ 28705 28691 | 集市免去一次地方选址批准，不抹去曾获牌集市的1%听证请求 | 州或县集市且证书合格，以授牌后日计，非同年重件，排除较早独立听证事由
theorem fairHearing (signatures population lag : Nat) (fair prior location : Bool) :
    ((fair ∨ location) ∧ ¬location ∧ prior ∧ 100*signatures ≥ population ∧ lag ≤ 30 ↔
     fair ∧ ¬location ∧ prior ∧ population ≤ 100*signatures ∧ lag < 31) := by grind

--@ 28706 | 普通赛马日费的三百元下限在上年日均40万元达到交点，集市减费最高仍至少相差两百 | 以美元计，上年日均为四千整数倍，合资格减费已获适用，未扣退款
theorem dailyHandle (blocks fairFee : Nat) (cap : fairFee ≤ 100) :
    (max 300 (3*blocks) = 300 ↔ 4000*blocks ≤ 400000) ∧
     fairFee + 200 ≤ max 300 (3*blocks) := by omega

--@ 28688 | 非上市公司实益持有恰10%者参与合售超10%要事先书面批准，出售恰10%不触发；公众公司先通知 | 本人无董事高管等他身份，持股与联售总额取整百分数，公众公司比较同一规模股票处置
theorem coordinatedSale (holder sold : Nat) :
    ((10 ≤ holder ∧ 10 < sold) ∧ ¬(10 < holder ∧ 10 ≤ sold) ↔ holder=10 ∧ 11≤sold) ∧
    ((10 < sold ∧ ¬(10 ≤ holder ∧ 10 < sold)) ↔ holder ≤ 9 ∧ 10 < sold) := by omega

--@ 28682 28715 28689 | 禁未成年人入场须核另定规则，准其参押有专罚，单次不叠用§12兜底 | 持牌人，未成年人入场，专罚按罚金上限100，其他无专罚营业违法逐日上限另计
theorem youthProtection (otherDays : Nat) (entryRule allowedWager : Bool) :
    let special := if allowedWager then 100 else 0
    ((allowedWager ∧ ¬entryRule ↔ special = 100 ∧ ¬entryRule) ∧
     (special + 10000*otherDays < 10000*(otherDays+1))) := by
  cases allowedWager <;> simp <;> omega

--@ 28682 | 州籍至少两年之85%要求按全体计算，中途增加一名不合年限者可恰好跨线 | 纯文义，人数起点20的倍数并恰好达线，不判断就业地域门槛合宪性
theorem freshHire (k : Nat) :
    100*(17*k)=85*(20*k) ∧ 100*(17*k)<85*(20*k+1) ∧
    85*(20*k+1) ≤ 100*(17*k+1) := by omega

--@ 28684 28693 28690 | 故意伪票与欺诈干预未遂罚金范围、首犯非法赌池的上限不同 | 仅对照各限定罪名罚金组件，不是合并量刑，§13首犯含监禁，§13C已确认欺诈目的及未遂
theorem raceFineWindows (fine : Nat) :
    ((100 ≤ fine ∧ fine ≤ 3000) ∧ ¬(fine ≤ 1000) ∧ fine ≤ 2000 ↔
      1001 ≤ fine ∧ fine ≤ 2000) ∧
    (fine ≤ 1000 ∧ ¬(100 ≤ fine ∧ fine ≤ 3000) ↔ fine < 100) := by omega

--@ 28705 28709 | 追加评估每日分摊按执照批给天数，次年无日程的退款另计 | 经委会核定为十二天，实跑九天，上年未花余额为正，次年无人获日程且向州库申请
theorem racingAssessment (unit carry : Nat) (positive : carry>0) :
    (36*unit)/12=3*unit ∧ (36*unit)/9=4*unit ∧
    ((36*unit)/12=(36*unit)/9 ↔ unit=0) ∧ 3*unit+carry>3*unit := by omega

--@ 28711 28710 | 会终财报经事先书准改按财年终六十日，不当然改变账户款年度九十日稽核 | 非集市有账户，假定年终与会终同日，财年另晚30日，比较同日分别履行
theorem racingBooks (lag : Nat) (written : Bool) :
    let statements := lag≤60 ∨ (written ∧ lag≤30+60)
    ((statements ∧ lag≤90 ∧ 60<lag) ↔ written ∧ 61≤lag ∧ lag≤90) := by grind

--@ 28712 28714 | 两名监督员到岗仍不等于委员会已定期检查，代表结束任务十日内呈报也不免转送 | 单一跑道，另有指定代表，报告揭示违规必转总检察长，假定宣誓书格式完整
theorem trackSupervision (stewards days : Nat) (visit forwarded : Bool) :
    (stewards=2 ∧ days≤10 ∧ ¬(visit ∧ forwarded) ↔
     stewards=2 ∧ days<11 ∧ (¬visit ∨ ¬forwarded)) := by grind

--@ 28713 | 警员改派遇预警可免批准，尚无实发紧急情形时值勤指挥规则仍可适用 | 公安长官已认定威胁或实发，无其他争议，限已派至现场的警员，§7指定代表
theorem officerCommand (active threatened duty : Bool) :
    ((active ∨ threatened) ∧ (duty ∧ ¬active) ↔ duty ∧ threatened ∧ ¬active) := by grind

--@ 28717 28731 | 紧急规章的健康安全门及90日上限相同，仅为赛事诚信的特别授权限转播分支 | 只比较各章明示紧急授权，排除干预日期、押注方式、经济条件，期限按日
theorem emergencyIntegrity (duration : Nat) (safety integrity restrictedTerms : Bool) :
    let common := ¬restrictedTerms ∧ duration ≤ 90
    ((common ∧ (safety ∨ integrity)) ∧ ¬(common ∧ safety) ↔
      ¬restrictedTerms ∧ duration < 91 ∧ integrity ∧ ¬safety) := by grind


--@ 28720 28685 | 违反转播要求足为吊停牌事由，但仅行使拒发裁量时不触发§11的吊停理由查阅 | 州内受规制牌照，任一人已请求查阅，只比较作成记录义务，不论另有资讯公开法
theorem racingReasons (breach suspension revocation refusal : Bool) :
    (breach ∧ (suspension ∨ revocation ∨ refusal) ∧ ¬(suspension ∨ revocation) ↔
      breach ∧ refusal ∧ ¬suspension ∧ ¬revocation) := by grind

--@ 28721 28718 | Plymouth集市能完成一半场次且双重批准仍不可依该项转播桥接信号 | 仅第一段列举州完整单一赛卡、适格星期及进行中赛事，不涉及天气续播或其他特别授权
theorem plymouthCard (able total : Nat) (listed complete permission municipal : Bool) :
    let qualifies := total≤2*able ∧ permission ∧ municipal
    (qualifies ∧ ¬(qualifies ∧ ¬(listed ∧ complete)) ↔
     permission ∧ municipal ∧ listed ∧ complete ∧ total ≤ 2*able) := by grind

--@ 28720 28721 | 其他条件已具备的两家，协会允一须允全，逐家可否两种但一允一拒不可并存 | 章内特定州、非八月且须事先协会批准的转播，只核协会同意约束，未认定联邦法条件已自然成立
theorem equalPermission (first second : Bool) :
    (((first → second) ∧ (second → first)) ↔
      (first ∧ second) ∨ (¬first ∧ ¬second)) ∧
    (∃ other : Bool, (first → other) ∧ (other → first)) ∧
    (∃ other : Bool, (other → second) ∧ (second → other)) := by
  refine ⟨?_, ⟨first, ?_⟩, ⟨second, ?_⟩⟩ <;> grind

--@ 28707 28710 28722 | 场外方式排除项有合法转播与账户两路，获准不并池不等于转播不合法 | 只核§5(b)限制，账户限非集市原可受理种类，州内持牌接收，另行并池程序已获准则不要求一般路径
theorem racingChannels (sim account fair alternate : Bool) :
    let channels := sim ∨ (account ∧ ¬fair)
    let defaultPool := sim ∧ ¬alternate
    (channels ∧ ¬defaultPool ↔
     (sim ∧ alternate) ∨ (¬sim ∧ account ∧ ¬fair)) := by grind

--@ 28681 28718 28724 28725 | 本州赛每元尾分在两章一致，两类本州转播专项缴存相差组合池的千分之五 | 一笔一元的整数分尾款及两类全日相同尾分总额与组合池基数，组合池200整数单位，非州外主场
theorem breakTransfer (tens cents daily pool : Nat) (small : cents<10) :
    (10*tens+cents)%10=cents ∧
    (daily+(200*pool)/200)-daily=pool ∧
    (daily= daily+(200*pool)/200 ↔ pool=0) := by omega

--@ 28708 28726 28723 | 两章转播请求次年年末起诉界相同，未诉款项九十日内交存且另设专户归来源奖金账户 | 2001年11月15日后，取2024年赛事且截至次年末无其他诉、无和解，按期起诉与否则交存分开，告示独立
theorem unclaimedSimulcast (fileYear remittance : Nat) (separate window : Bool) :
    let a := fileYear ≤ 2024+1
    let c := fileYear ≤ 2025
    (a ↔ c) ∧
    ((¬a ∧ remittance≤90) ∧ ¬(¬c ∧ remittance≤90 ∧ separate ∧ window) ↔
      2026 ≤ fileYear ∧ remittance ≤ 90 ∧ (¬separate ∨ ¬window)) := by grind

--@ 28727 28719 | §9已禁的外州犬赛转播旧分配两项四百分之一被§10明文免除，若两款同指两指定基金则合差二百分之一 | 仅条件对读，原文Improvement单复数有别；假定相同指代，绝不授权转播或本州举办；余额退还另计
theorem racingFunds (lots capital promo : Nat) :
    (400*lots)/400 + (400*lots)/400 - 0 = 2*lots ∧
    (capital + promo = 0 ↔ capital=0 ∧ promo=0) ∧
    ((400*lots)/400 + (400*lots)/400=0 ↔ lots=0) := by omega

--@ 28728 28729 | 犬只处置表与伤害表的签署主体不同，但都要指定代表见证，具名见证不能补正签错人 | 仅检仍适用或历史档案，不假定今有合法州内比赛；伤表跑道兽医，处置表主人驯养人或犬舍经营者
theorem trackForms (representative custodian vet : Bool) :
    (((representative ∧ custodian) ↔ (representative ∧ vet)) ↔
      ¬representative ∨ (custodian ↔ vet)) ∧
    ((representative ∧ custodian) ∧ ¬(representative ∧ vet) ↔
      representative ∧ custodian ∧ ¬vet) := by grind

--@ 28730 28729 | 有理由相信有违规而可暂停仍不保证可撤销，口头申请七年内档案另受保护 | 既有记录仍存，按整年，仍受管制持牌人，限动物待遇程序，撤销还需通知、听证机会和认定
theorem welfareProcess (age : Nat) (grounds notice opportunity found : Bool) :
    let suspension := grounds
    let revoke := grounds ∧ notice ∧ opportunity ∧ found
    (suspension ∧ age<7 ∧ ¬revoke ↔
      age≤6 ∧ grounds ∧ (¬notice ∨ ¬opportunity ∨ ¬found)) := by grind


--@ 28720 28721 | 对同一赛马转播，两家均适格且无第三家已触发时，独立核准与一允俱允可行集合相同恰在该限制未触发时 | 比较各条末段与删去联动的假设程序，限制是否触发是外部参数，不裁定八月自愿同意效力
theorem approvalInvariance (covered : Bool) :
    let linked := fun a b : Bool => covered → ((a → b) ∧ (b → a))
    ((∀ a b, linked a b) ↔ ¬covered) ∧
    (∀ a, ∃ b, linked a b) ∧ (∀ b, ∃ a, linked a b) := by
  refine ⟨⟨fun h hc => Bool.noConfusion ((h true false hc).1 rfl), ?_⟩, ?_, ?_⟩
  · intro h _ _ hc; exact (h hc).elim
  · intro a; exact ⟨a, fun _ => ⟨id,id⟩⟩
  · intro b; exact ⟨b, fun _ => ⟨id,id⟩⟩

--@ 28720 28721 | 一般文八月例外与2025年法第73章§180重述不含八月例外，适用差限特定来源的八月 | 只比事先批准两种文义，固定Suffolk续期主体，假定特别句在该范围控制，不扩及全州，不涉实际批准
theorem augustContrast (month : Nat) (source : Bool) :
    let ordinary := source ∧ month ≠ 8
    let specific := source
    ((specific ∧ ¬ordinary ↔ source ∧ month=8) ∧
      ((specific ↔ ordinary) ↔ ¬source ∨ month≠8)) := by grind

end MA.Business65.Business
#print axioms MA.Business65.Business.noticeMedia
#print axioms MA.Business65.Business.refundableDeposit
#print axioms MA.Business65.Business.milkBottle
#print axioms MA.Business65.Business.ownerReturn
#print axioms MA.Business65.Business.canMisuse
#print axioms MA.Business65.Business.linenException
#print axioms MA.Business65.Business.priorPartner
#print axioms MA.Business65.Business.separateOffices
#print axioms MA.Business65.Business.titlePenalty
#print axioms MA.Business65.Business.stagePermission
#print axioms MA.Business65.Business.legacyRecord
#print axioms MA.Business65.Business.signingIntent
#print axioms MA.Business65.Business.blockedCopy
#print axioms MA.Business65.Business.benefitBreaksAvoidance
#print axioms MA.Business65.Business.asymmetricError
#print axioms MA.Business65.Business.checkImage
#print axioms MA.Business65.Business.controlProof
#print axioms MA.Business65.Business.agencySelection
#print axioms MA.Business65.Business.abandonmentProof
#print axioms MA.Business65.Business.fraudulentMark
#print axioms MA.Business65.Business.labelIntent
#print axioms MA.Business65.Business.goodwillGround
#print axioms MA.Business65.Business.surnameConsent
#print axioms MA.Business65.Business.registrationDefense
#print axioms MA.Business65.Business.assignmentAlternatives
#print axioms MA.Business65.Business.cancellationProcedure
#print axioms MA.Business65.Business.buyerLink
#print axioms MA.Business65.Business.newspaper
#print axioms MA.Business65.Business.paidAdvice
#print axioms MA.Business65.Business.saleDefense
#print axioms MA.Business65.Business.assistingStaff
#print axioms MA.Business65.Business.contraryResponses
#print axioms MA.Business65.Business.disposal
#print axioms MA.Business65.Business.placementGap
#print axioms MA.Business65.Business.twiceOffered
#print axioms MA.Business65.Business.fundNotice
#print axioms MA.Business65.Business.meritClaim
#print axioms MA.Business65.Business.prematureAgent
#print axioms MA.Business65.Business.adviserCorrection
#print axioms MA.Business65.Business.stopOrderPhase
#print axioms MA.Business65.Business.prospectus
#print axioms MA.Business65.Business.calendarOrders
#print axioms MA.Business65.Business.filingKnowledge
#print axioms MA.Business65.Business.literatureOrder
#print axioms MA.Business65.Business.privateUse
#print axioms MA.Business65.Business.witnessException
#print axioms MA.Business65.Business.venueOverlap
#print axioms MA.Business65.Business.optionInflation
#print axioms MA.Business65.Business.neutralAcquisition
#print axioms MA.Business65.Business.bankBid
#print axioms MA.Business65.Business.regulatoryPair
#print axioms MA.Business65.Business.staleReport
#print axioms MA.Business65.Business.bidCirculation
#print axioms MA.Business65.Business.hearingBase
#print axioms MA.Business65.Business.hearingDeposit
#print axioms MA.Business65.Business.proration
#print axioms MA.Business65.Business.bidderDamages
#print axioms MA.Business65.Business.controlResidents
#print axioms MA.Business65.Business.corporateNexus
#print axioms MA.Business65.Business.optInEra
#print axioms MA.Business65.Business.specialDemand
#print axioms MA.Business65.Business.meetingWindow
#print axioms MA.Business65.Business.trustAmendment
#print axioms MA.Business65.Business.statusWindow
#print axioms MA.Business65.Business.votingPool
#print axioms MA.Business65.Business.survivingRestriction
#print axioms MA.Business65.Business.differentRecipients
#print axioms MA.Business65.Business.movingCars
#print axioms MA.Business65.Business.plantInspection
#print axioms MA.Business65.Business.reliefContribution
#print axioms MA.Business65.Business.futureAuthority
#print axioms MA.Business65.Business.trusteePriority
#print axioms MA.Business65.Business.spousalReading
#print axioms MA.Business65.Business.thirdFiling
#print axioms MA.Business65.Business.mergerDuplicate
#print axioms MA.Business65.Business.nameProtection
#print axioms MA.Business65.Business.deemedIndependent
#print axioms MA.Business65.Business.minorityInquiry
#print axioms MA.Business65.Business.trustBooks
#print axioms MA.Business65.Business.professionalService
#print axioms MA.Business65.Business.endorsedReport
#print axioms MA.Business65.Business.renameClass
#print axioms MA.Business65.Business.nameFiled
#print axioms MA.Business65.Business.incidentalInsurance
#print axioms MA.Business65.Business.charitableRoutes
#print axioms MA.Business65.Business.surplusDifference
#print axioms MA.Business65.Business.meetingConstitution
#print axioms MA.Business65.Business.meetingRequest
#print axioms MA.Business65.Business.unsoldStock
#print axioms MA.Business65.Business.preferredCertificate
#print axioms MA.Business65.Business.recordLists
#print axioms MA.Business65.Business.listInterval
#print axioms MA.Business65.Business.dailyForfeiture
#print axioms MA.Business65.Business.corporateRevival
#print axioms MA.Business65.Business.utilityReserves
#print axioms MA.Business65.Business.reservation
#print axioms MA.Business65.Business.withdrawalEffective
#print axioms MA.Business65.Business.federalPriority
#print axioms MA.Business65.Business.separatePlans
#print axioms MA.Business65.Business.registrationWaiver
#print axioms MA.Business65.Business.silentPlan
#print axioms MA.Business65.Business.splitPlan
#print axioms MA.Business65.Business.carrierCertificate
#print axioms MA.Business65.Business.bondBand
#print axioms MA.Business65.Business.terminationVesting
#print axioms MA.Business65.Business.retirementPriority
#print axioms MA.Business65.Business.prudentFallback
#print axioms MA.Business65.Business.optometryChoice
#print axioms MA.Business65.Business.trustBenefits
#print axioms MA.Business65.Business.annualFeeChange
#print axioms MA.Business65.Business.hardshipPlan
#print axioms MA.Business65.Business.agreementReach
#print axioms MA.Business65.Business.refusalVersusHiring
#print axioms MA.Business65.Business.priorities
#print axioms MA.Business65.Business.priorityGrace
#print axioms MA.Business65.Business.latePerfection
#print axioms MA.Business65.Business.lapseDates
#print axioms MA.Business65.Business.utilitySwitch
#print axioms MA.Business65.Business.replacementOffice
#print axioms MA.Business65.Business.amendmentSequence
#print axioms MA.Business65.Business.relationBack
#print axioms MA.Business65.Business.instrumentEntry
#print axioms MA.Business65.Business.foreignConversion
#print axioms MA.Business65.Business.paymentPlaceRate
#print axioms MA.Business65.Business.fiduciaryDeposit
#print axioms MA.Business65.Business.refusedBankCheck
#print axioms MA.Business65.Business.certificationAmount
#print axioms MA.Business65.Business.dishonorRecords
#print axioms MA.Business65.Business.impairment
#print axioms MA.Business65.Business.reissue
#print axioms MA.Business65.Business.facsimile
#print axioms MA.Business65.Business.arbitraryRedemption
#print axioms MA.Business65.Business.billKnowledge
#print axioms MA.Business65.Business.duplicateBill
#print axioms MA.Business65.Business.billDisclosures
#print axioms MA.Business65.Business.titleCeiling
#print axioms MA.Business65.Business.consumerTransfer
#print axioms MA.Business65.Business.transferExclusions
#print axioms MA.Business65.Business.retainedPossession
#print axioms MA.Business65.Business.accessionRemoval
#print axioms MA.Business65.Business.disposalCommission
#print axioms MA.Business65.Business.defectBar
#print axioms MA.Business65.Business.residual
#print axioms MA.Business65.Business.retainedDefense
#print axioms MA.Business65.Business.intermediary
#print axioms MA.Business65.Business.creditPriority
#print axioms MA.Business65.Business.indicatedAssignment
#print axioms MA.Business65.Business.intangibleSale
#print axioms MA.Business65.Business.townMeasurer
#print axioms MA.Business65.Business.leatherTie
#print axioms MA.Business65.Business.leatherWaiver
#print axioms MA.Business65.Business.adjacentLicense
#print axioms MA.Business65.Business.logContract
#print axioms MA.Business65.Business.compassCheck
#print axioms MA.Business65.Business.zoneOrigins
#print axioms MA.Business65.Business.originIsNotUnits
#print axioms MA.Business65.Business.surveyRounding
#print axioms MA.Business65.Business.oldMap
#print axioms MA.Business65.Business.metricSealer
#print axioms MA.Business65.Business.animalNotice
#print axioms MA.Business65.Business.strayAuction
#print axioms MA.Business65.Business.strayCosts
#print axioms MA.Business65.Business.carrierAuction
#print axioms MA.Business65.Business.perishableFreight
#print axioms MA.Business65.Business.policeAuction
#print axioms MA.Business65.Business.treasuryClaim
#print axioms MA.Business65.Business.floodTimber
#print axioms MA.Business65.Business.unsafeStructure
#print axioms MA.Business65.Business.dwellingFont
#print axioms MA.Business65.Business.railCapital
#print axioms MA.Business65.Business.railAds
#print axioms MA.Business65.Business.railPremium
#print axioms MA.Business65.Business.railVote
#print axioms MA.Business65.Business.municipalNotes
#print axioms MA.Business65.Business.organizationAudit
#print axioms MA.Business65.Business.advisoryPenalty
#print axioms MA.Business65.Business.jointReinsurance
#print axioms MA.Business65.Business.rateFairness
#print axioms MA.Business65.Business.fireHearing
#print axioms MA.Business65.Business.rateHearings
#print axioms MA.Business65.Business.suspensionAppeal
#print axioms MA.Business65.Business.clubAgent
#print axioms MA.Business65.Business.clubInsurance
#print axioms MA.Business65.Business.aprilStatement
#print axioms MA.Business65.Business.clubVisit
#print axioms MA.Business65.Business.warnings
#print axioms MA.Business65.Business.warrantyInsurance
#print axioms MA.Business65.Business.parentWarranty
#print axioms MA.Business65.Business.securityRecital
#print axioms MA.Business65.Business.treeOrders
#print axioms MA.Business65.Business.stateParcel
#print axioms MA.Business65.Business.actingOfficer
#print axioms MA.Business65.Business.excessBudget
#print axioms MA.Business65.Business.ordinaryTrees
#print axioms MA.Business65.Business.localExpenses
#print axioms MA.Business65.Business.seasonalDeadline
#print axioms MA.Business65.Business.treeApportionment
#print axioms MA.Business65.Business.wardenPay
#print axioms MA.Business65.Business.forestPurchase
#print axioms MA.Business65.Business.repurchase
#print axioms MA.Business65.Business.forestAppeal
#print axioms MA.Business65.Business.statewideWarden
#print axioms MA.Business65.Business.townStock
#print axioms MA.Business65.Business.trailFunding
#print axioms MA.Business65.Business.trailUses
#print axioms MA.Business65.Business.narrowStrip
#print axioms MA.Business65.Business.runoff
#print axioms MA.Business65.Business.forestryBodies
#print axioms MA.Business65.Business.forestHearings
#print axioms MA.Business65.Business.wetlandPlan
#print axioms MA.Business65.Business.acreFine
#print axioms MA.Business65.Business.cuttingReview
#print axioms MA.Business65.Business.distinctLicenses
#print axioms MA.Business65.Business.advisorySeat
#print axioms MA.Business65.Business.extensionTriplet
#print axioms MA.Business65.Business.administrativeDenial
#print axioms MA.Business65.Business.provisionalOrder
#print axioms MA.Business65.Business.schoolFund
#print axioms MA.Business65.Business.separateNotices
#print axioms MA.Business65.Business.inspectionPrivacy
#print axioms MA.Business65.Business.directorTenure
#print axioms MA.Business65.Business.regulationRoute
#print axioms MA.Business65.Business.dualPublication
#print axioms MA.Business65.Business.schoolPosting
#print axioms MA.Business65.Business.schoolCopies
#print axioms MA.Business65.Business.emergencySchool
#print axioms MA.Business65.Business.reportingMilestones
#print axioms MA.Business65.Business.fuelFloor
#print axioms MA.Business65.Business.hanscom
#print axioms MA.Business65.Business.fourthTown
#print axioms MA.Business65.Business.federalSale
#print axioms MA.Business65.Business.fuelSeller
#print axioms MA.Business65.Business.refundClaim
#print axioms MA.Business65.Business.successionCap
#print axioms MA.Business65.Business.unlicensedFuel
#print axioms MA.Business65.Business.dualTobacco
#print axioms MA.Business65.Business.machineTime
#print axioms MA.Business65.Business.recordChain
#print axioms MA.Business65.Business.underCost
#print axioms MA.Business65.Business.chainMarkup
#print axioms MA.Business65.Business.clearanceBasis
#print axioms MA.Business65.Business.costEvidence
#print axioms MA.Business65.Business.localAidThreshold
#print axioms MA.Business65.Business.fractionSpacing
#print axioms MA.Business65.Business.smokePrice
#print axioms MA.Business65.Business.responsibleOfficer
#print axioms MA.Business65.Business.productsExcise
#print axioms MA.Business65.Business.taskForce
#print axioms MA.Business65.Business.hearingService
#print axioms MA.Business65.Business.islandDescription
#print axioms MA.Business65.Business.delegatedDuties
#print axioms MA.Business65.Business.distinctReviews
#print axioms MA.Business65.Business.countyOverride
#print axioms MA.Business65.Business.fairQuestion
#print axioms MA.Business65.Business.trackLocation
#print axioms MA.Business65.Business.trackRenewal
#print axioms MA.Business65.Business.fairHearing
#print axioms MA.Business65.Business.dailyHandle
#print axioms MA.Business65.Business.coordinatedSale
#print axioms MA.Business65.Business.youthProtection
#print axioms MA.Business65.Business.freshHire
#print axioms MA.Business65.Business.raceFineWindows
#print axioms MA.Business65.Business.racingAssessment
#print axioms MA.Business65.Business.racingBooks
#print axioms MA.Business65.Business.trackSupervision
#print axioms MA.Business65.Business.officerCommand
#print axioms MA.Business65.Business.emergencyIntegrity
#print axioms MA.Business65.Business.racingReasons
#print axioms MA.Business65.Business.plymouthCard
#print axioms MA.Business65.Business.equalPermission
#print axioms MA.Business65.Business.racingChannels
#print axioms MA.Business65.Business.breakTransfer
#print axioms MA.Business65.Business.unclaimedSimulcast
#print axioms MA.Business65.Business.racingFunds
#print axioms MA.Business65.Business.trackForms
#print axioms MA.Business65.Business.welfareProcess
#print axioms MA.Business65.Business.approvalInvariance
#print axioms MA.Business65.Business.augustContrast

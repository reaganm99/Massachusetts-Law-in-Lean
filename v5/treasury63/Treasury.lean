import Std
namespace MA.Treasury63.Treasury
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35CCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35D%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35DDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35HHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35III
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35JJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35KKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35LLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35MMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35NNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35OOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35RRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35SSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35TTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section63%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section63A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section69B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section13W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section3M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section60A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section60B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section60C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23L/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section22P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section28B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4F1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section4T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section6F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7A/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2AAAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2AAAAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2BBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2BBBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2CCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2CCCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2DDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2DDDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2EEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2EEEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2EEEEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2FFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2FFFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2FFFFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2GGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2GGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2GGGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2GGGGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2HHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2HHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2HHHHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2III
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2IIIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2IIIIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2JJJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2JJJJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2KKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2KKKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2KKKKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2LLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2LLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2LLLLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2MMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2MMMMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2NNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2NNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2NNNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2NNNNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2OOOOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2PPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2PPPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2QQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2RRRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2RRRRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2SSSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2SSSSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2TTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2TTTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2TTTTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2VVVVV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2WWWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2WWWWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2XXXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2XXXXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2YYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2YYYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2YYYYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2ZZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2ZZZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section65


-- Chapter 7. Authority, grant information and procurement.

def examination (request funded : Bool) := request ∧ funded

--@ 21643 21644 21523 21524 | 州长或任一院等有权请求者可同时触发估算报告与特别审查，主动审查的强制取证另须州长预准 | 年度拨款含评估筹款，估算材料适用29章3或4条，非自证其罪证据，明确区分审查义务和取证权限
theorem directedExamination (funded request estimate prior : Bool) :
    let compulsory := examination request funded ∨ (funded ∧ prior)
    ((request ∧ estimate) ∧ compulsory ∧ ¬prior) ↔
    request ∧ estimate ∧ funded ∧ ¬prior := by unfold examination;grind

--@ 21522 21614 | 州机构网站放出资助申请表及到期日仍不足，须先立书面资格标准并附财政说明和完整可打印电子参考 | 财政说明七项均齐为输入，固定所有申请表可检索打印，时间为严格先后
theorem grantPage (criteria request : Nat) (written statement printable : Bool) :
    ¬ (written ∧ criteria < request ∧ statement ∧ printable) ↔
    ¬written ∨ request ≤ criteria ∨ ¬statement ∨ ¬printable := by grind

--@ 21528 | 公开检索新资料报送三十日与保留十财年并列，重定向时任一目标不合规即失败 | 非保密且非公债利息、非个人受助人，网站可免费检索汇总下载，恰有两个跳转目标
theorem searchable (lag years : Nat) (redirect first second : Bool) :
    (lag ≤ 30 ∧ years ≥ 10 ∧ ¬(¬redirect ∨ (first ∧ second))) ↔
    lag ≤ 30 ∧ 10 ≤ years ∧ redirect ∧ (¬first ∨ ¬second) := by grind

--@ 21529 21562 21583 21584 21585 | 受州印刷合同约束的年度部门报告，批准、合同吻合、四页成本标示和送存两份独立 | 常设受拨款部门的普通报告，非立法、特别授权或法定列除，纸本支出，采购主管与秘书均批准，送存一份作两年参考
theorem annualBook (pages copies referenceYears : Nat) (approval conforms shown : Bool) :
    (approval ∧ conforms ∧ copies = 2 ∧ 2 ≤ referenceYears ∧ ¬ (pages < 4 ∨ shown)) ↔
    approval ∧ conforms ∧ copies = 2 ∧ 2 ≤ referenceYears ∧ 4 ≤ pages ∧ ¬shown := by grind

--@ 21557 21529 | 由感化院另接合同外印单可请求合同用纸，普通合同账单须严格相符，两款分流 | 固定普通部门印单、感化院确需该纸，仅依条文所列角色，不推断机构仍在运作
theorem reformatoryPaper (inContract needed conforming : Bool) :
    ((¬inContract ∧ needed) ∨ (inContract ∧ conforming)) ↔
    (if inContract then conforming else needed) = true := by cases inContract <;> simp

--@ 21532 21550 | 采购规程一万元以内便利免公告与紧急即时免竞争是不同入口，任命官员违反有效规程后仍须听证方可免职 | 非立法军事，前款需采购主管便利判断，后款须紧急即时；固定另已认定规程违反，不推出自动免职
theorem urgentProcurement (cost : Nat) (expedient immediate hearing : Bool) :
    (immediate ∧ ¬(cost ≤ 10000 ∧ expedient) ∧ ¬hearing) ↔
    immediate ∧ (10000 < cost ∨ ¬expedient) ∧ ¬hearing := by grind

--@ 21532 21551 | 同等条件优先本州制造并销售的规则，经批准扩及公共工程承包采购，遗漏必备条款的免职路径须听证 | 适用州为合同方且有效规程要求列入，非判定个案处分，竞争和上位限制另计
theorem localStipulation (made sold approved inserted hearing : Bool) :
    ((made ∧ sold) ∧ approved ∧ ¬inserted ∧ ¬ (approved ∧ ¬inserted ∧ hearing)) ↔
    made ∧ sold ∧ approved ∧ ¬inserted ∧ ¬hearing := by grind

--@ 21533 21534 | 政治分支机构经州代理联合采购与自组竞标的主体数分歧恰为州加一家 | 限同类标的，各自负担付款，其他采购法齐，数量含合资格特许学校；代理本身不负产品瑕疵责任
theorem buyingPools (subdivisions : Nat) (state eachPays : Bool) :
    (((state ∧ 1 ≤ subdivisions) ∨ 2 ≤ subdivisions) ∧ eachPays ∧ ¬(2 ≤ subdivisions ∧ eachPays)) ↔
    state ∧ subdivisions = 1 ∧ eachPays := by grind

def comparable (low competitor : Nat) (responsive responsible : Bool) :=
  responsive ∧ responsible ∧ 10*competitor ≤ 11*low

def certificationRoute (essential onlyBid inadequate written : Bool) :=
  essential ∧ (onlyBid ∨ inadequate) ∧ written

--@ 21535 21536 | 北爱尔兰同一设施十人以上不认证者，即使有书面必要性与竞争不足说明，若另有合格可比低标仍受限制 | 承办州机关；非新闻电信或医疗例外，唯一另一投标人已认证，按(b)(d)两项均需。可比价以全部提交最低价为底
theorem irishRival (low price staff : Nat)
    (respond responsible essential inadequate filed : Bool) :
    let b := certificationRoute essential false inadequate filed
    (10 ≤ staff ∧ b ∧ ¬(b ∧ ¬comparable low price respond responsible)) ↔
    10 ≤ staff ∧ essential ∧ inadequate ∧ filed ∧ respond ∧ responsible ∧ 10*price ≤ 11*low := by
  simp [certificationRoute,comparable] <;> grind

--@ 21535 21536 21552 | 北爱门槛的可比价与本地产农产品强制购买价格条件，比较基准相同时恰在超出一成才越界 | 两份独立采购，固定另一标响应且负责，农业为普通州机关非高校，联邦准许，无其他例外，单位同分
theorem preferenceRatio (low rival : Nat) :
    comparable low rival true true ↔ rival ≤ low + low / 10 := by
  simp [comparable];omega

--@ 21536 21537 21538 21539 | 只经营合格医疗供应者与混营者的优惠规定例外不同，违反22C或22D的合同列为可撤销 | 只比较22D(b)偏好例外；固定实体不合22C，非22D(a)单项医疗采购，22F授权制定实施规则不等同自动撤销
theorem medicalSupplier (medical other restricted : Bool) :
    (restricted ∧ medical ∧ ¬(medical ∧ ¬other)) ↔
    restricted ∧ medical ∧ other := by grind

--@ 21535 21536 21537 | 书面通知无医疗替代品的合格采购绕开一般限制，商业活动混合不排除这一独立入口 | 固定州机关医疗用品符合用途标准、采购人专业判断另作输入；一般必要性定义含无替代与避免不可挽回损害
theorem medicalNeed (mission noSub harm notice written competition : Bool) :
    let normal := certificationRoute (mission && noSub && harm) false competition written
    ((noSub ∧ notice) ∧ ¬normal) ↔ noSub ∧ notice ∧ (¬mission ∨ ¬harm ∨ ¬competition ∨ ¬written) := by
  simp [certificationRoute] <;> grind

-- The next three theorems separate the historical text from Crosby preemption.

--@ 21540 21541 21543 | 缅甸条文形式模型中，母公司从事该业务，持股五十一即入多数子公司定义，客观合格可在名单更新前 | 纯历史文本；Crosby 案裁定适用受联邦法排除。无新闻与电信例外，其他可靠证据充分，未另自报或直接经营
theorem historicalSubsidiary (percent ageMonths : Nat) (parent listed : Bool) :
    (ageMonths ≤ 3 ∧ (listed ∨ (parent ∧ percent ≥ 51)) ∧ ¬listed) ↔
    ageMonths ≤ 3 ∧ parent ∧ 51 ≤ percent ∧ ¬listed := by grind

--@ 21540 21541 21542 21545 | 在Crosby所判情形，州法纸面采购限制与无效后果须先过联邦优先筛选 | 仅作历史对照。固定已列名，非专营新闻电信，必要性证明已成，合格对手未列名，医疗例外整体输入，不判其他法律效力
theorem crosbyFilter (low other : Nat) (medical displaced : Bool) :
    let violation := comparable low other true true ∧ ¬medical
    (violation ∧ ¬(violation ∧ ¬displaced)) ↔
    10*other ≤ 11*low ∧ ¬medical ∧ displaced := by
  simp [comparable] <;> grind

--@ 21543 21546 | 缅甸历史印刷规则的名单至少三月一更新和一月一日前年度报告互不替代 | 仅历史文字，周期按实历月；Crosby 联邦优先，不作现时行政义务断言
theorem oldCalendar (gap : Nat) (filedByJanuary : Bool) :
    ((gap ≤ 3 ∨ filedByJanuary) ∧ ¬ (gap ≤ 3 ∧ filedByJanuary)) ↔
    (gap ≤ 3 ∧ ¬filedByJanuary) ∨ (3 < gap ∧ filedByJanuary) := by grind

--@ 21547 | 特教项目最终价在二月首周三之后才定，普通现有项目下一财年延用原价，变价差异须价格不同 | 71B非联邦Title XIX可偿，非新设、专一或个别定价，排除前瞻调整和行政复查
theorem educationRate (date deadline current proposed : Nat) :
    ((if date ≤ deadline then proposed else current) ≠ proposed) ↔
    deadline < date ∧ current ≠ proposed := by split <;> grind

--@ 21547 | 社会服务合同十个百分点与二千元取较高上限，超过两万元合同才严格改变处罚上限 | 已听证并选民事罚，币值整数，反复故意可另禁入不超过五年
theorem servicePenalty (payable proposed : Nat) :
    (2000 < proposed ∧ 10*proposed ≤ max 20000 payable) ↔
    2000 < proposed ∧ 10*proposed ≤ payable := by omega

--@ 21548 | 采购小企业十五个百分点努力目标按合同数而非金额，恰差一份时独立本地经营满一年并满足任一小企业定义才补足 | 固定联邦准许及23A企业定义，已计件数不含最后一件；仅算目标不视为硬性禁令
theorem smallGoal (total counted years : Nat) (independent domestic federal program : Bool)
    (gap : 20*counted < 3*total) :
    let qualifies := independent ∧ domestic ∧ 1 ≤ years ∧ (federal ∨ program)
    ((qualifies ∧ 3*total ≤ 20*(counted+1)) ↔
     qualifies ∧ counted+1 = (3*total+19)/20) := by
  have e : 3*total ≤ 20*(counted+1) ↔ counted+1 = (3*total+19)/20 := by omega
  rw [e]

--@ 21549 | 电车及配套充电安装可一并或分别采购，十小时培训下限与授标通知后十日保证上限方向相反 | 2024 c.206 §64使废止条款于2029年6月30日生效；固定州机关、开工前通过认可课程、首份认证工资表附证、其他资质齐
theorem chargingBond (date hours delay : Nat) (jointSeveral multiple : Bool) :
    (date < 20290630 ∧ 10 ≤ hours ∧ delay ≤ 10 ∧ (multiple → jointSeveral)) ↔
    date ≤ 20290629 ∧ 9 < hours ∧ delay < 11 ∧ (¬multiple ∨ jointSeveral) := by grind

--@ 21645 21549 | 充电服务采购路径仍不使配属轻型车通勤里程计入购置规程的年一万五千英里门 | 固定2026合法州乘用电车，预期仅公事和通勤两类，事前文件齐，无主管例外，非推断自动处置
theorem fleetMileage (office commute : Nat) :
    (15000 < office + commute ∧ ¬15000 < office) ↔
    office ≤ 15000 ∧ 15000-office < commute := by omega

--@ 21554 21555 21556 | 机构产品适用咨询与标准化委员会建议不能替代数量核准，已合规有拨款仍可走拒准书面申诉 | 采购主管有审批权，拒准后向专员书面提起，建议未作约束命令
theorem quantityReview (consulted recommended sufficient approved written : Bool) :
    (consulted ∧ recommended ∧ sufficient ∧ ¬approved ∧ written) ↔
    (consulted ∧ recommended ∧ sufficient) ∧ (written ∧ ¬approved) := by grind

--@ 21558 21533 | 旅行服务统筹允许单家供应商，州代理与地方联合采购则另看参与方而非供应商数量 | 固定适格跨机关旅行服务，联合购买由州和至少一家合格地方单位，各自负付款，数量仅区分主体
theorem travelVendor (vendors subdivisions : Nat) :
    ((1 ≤ vendors ∧ 1 ≤ subdivisions) ∧ ¬2 ≤ vendors) ↔
    vendors = 1 ∧ 0 < subdivisions := by omega

--@ 21560 | 两市工程人员在职培训协议各自至少承担一半，合计过半仍可漏掉一地不足 | 固定两个已签协议，仅看各自费用，下限精确不作比例舍入
theorem engineeringTuition (costA paidA costB paidB : Nat) (less : 2*paidA < costA) :
    (costA + costB ≤ 2*(paidA+paidB)) ↔
    costA - 2*paidA ≤ 2*paidB - costB := by omega

--@ 21564 21561 | 人事按年收集与援助协调员年度报告并存，另行偶数年四月十五日公布人事资料 | 人事公布为前六月末在职情况，援助仅针对行为或医疗问题影响工作者，比较年度事件次数下限
theorem personnelOutputs (year : Nat) :
    let ordinary := 2
    (ordinary + (if year%2 = 0 then 1 else 0) = 2) ↔ year%2 = 1 := by split <;> omega

--@ 21569 | 建议评奖三名法定成员可各派代理，代理不扩席，现金开支受拨款限制 | 每位最多一名，固定规则已批准、评为有功，不推断人人获奖
theorem suggestionBoard (reps money costs appropriation : Nat) (bounded : reps ≤ 3) :
    (3-reps+reps = 3 ∧ money+costs ≤ appropriation) ↔
    costs ≤ appropriation ∧ money ≤ appropriation-costs := by omega

--@ 21576 | 遗骸分析超过一年需要协商，协商不成双方各指派三名提出建议，最终仍由委员会决定 | 自批准日起，已认定受本条保护，按两组不同人，非简单多数延长
theorem burialConsult (duration : Nat) (agree : Bool) (a b : Nat) (h : a ≤ 3 ∧ b ≤ 3) :
    (duration > 12 ∧ ¬agree ∧ a+b = 6) ↔
    duration > 12 ∧ ¬agree ∧ a = 3 ∧ b = 3 := by grind

--@ 21581 | 新费六十日前向两院报送与至少三十日前公告、听证的共同最短提前期 | 取恰提前60日议会报送情形，公告与听证同日且在报送后，排除学费、司法收费和两项环境专费，书面意见另须考虑
theorem feeHearings (afterFiling : Nat) : afterFiling+30 ≤ 60 ↔ afterFiling ≤ 30 := by omega

--@ 21621 21622 | 两份非政府协议组成的同一替代服务可各低于但合计达到年度调整线，社区照护设施并非当然排除 | 非后续或续展协议，非纯列举专业服务，IT无有效书面同意，适用限额外部按当年CPI调整输入而非固定50万
theorem seriesValue (one two threshold : Nat) :
    (one < threshold ∧ two < threshold ∧ threshold ≤ one+two) ↔
    one < threshold ∧ threshold-one ≤ two ∧ two < threshold := by omega

--@ 21622 21623 | 相似外包岗位最低工资取公职首级与私营平均之低者，二十小时进入配偶和受扶养子女医疗计划缴费门 | 适用外包定义，计划及覆盖均合格，比较雇主比例，无建筑条款不一致，仅考察两项投标承诺
theorem laborFloors (step average wage hours : Nat) (coverage : Bool) :
    (min step average ≤ wage ∧ ¬ (hours < 20 ∨ coverage)) ↔
    (step ≤ wage ∨ average ≤ wage) ∧ 20 ≤ hours ∧ ¬coverage := by grind

--@ 21623 | 外包比较成本须严格低于公营估计，计入州外履行导致可定量税收损失恰在哪些情况翻转 | 固定监督、过渡与失业退休等其他成本全计，质量条件另合格，不认定每个州外合同都有损失
theorem revenueAdjustment (cost taxLoss internal : Nat) :
    (cost < internal ∧ ¬cost + taxLoss < internal) ↔
    cost < internal ∧ internal-cost ≤ taxLoss := by omega

--@ 21622 21623 21624 | 外包书面证明收件第三十一至六十营业日间，合法延展且未依法撤回才由该异议阻断 | 周末法假剔除，机关及行政专员均已证明，书面异议具体正确；撤回须复核修订证明书及具由书面
theorem auditorExtension (day : Nat) (extended withdrawn : Bool) :
    ((day ≤ (if extended then 60 else 30)) ∧ ¬day ≤ 30 ∧ ¬withdrawn) ↔
    31 ≤ day ∧ day ≤ 60 ∧ extended ∧ ¬withdrawn := by split <;> grind


-- Administration, disability participation, oversight.

--@ 21531 21563 21586 21606 21608 | 行政财政厅归州长并负责行政业务监督，不因公务员委员会列在厅内而直接控制委员会 | 固定同在厅内且本无其他特别法授权，对照普通单位的一般指挥权与4G列名例外
theorem independentCommission (inside listed express : Bool) :
    ((inside ∨ express) ∧ ¬((inside ∧ ¬listed) ∨ express)) ↔
    inside ∧ listed ∧ ¬express := by grind

--@ 21602 21606 21524 | 在4G名单内的机关不是4E的厅外机关，但特别调查的11条法定调取渠道可另成立 | 明确为厅内且无一般指挥权，调查合法，证据相关且无自证其罪，特别审查为9条请求或州长预准
theorem outsideRecords (listed related special : Bool) (inside : Bool) (h : listed → inside) :
    (listed ∧ related ∧ special ∧ ¬(related ∧ ¬inside)) ↔
    listed ∧ related ∧ special := by grind

--@ 21598 21604 21528 | 公开检索网站属问责支出，年度信托转入逾五十万部分须在一次科技成本增额内 | 限29章5D间接费用转入，金额由秘书确定，网站义务独立；非一般预算上限
theorem transparencyTech (amount tech : Nat) :
    (500000 < amount ∧ amount ≤ 500000+tech) ↔
    0 < amount-500000 ∧ amount-500000 ≤ tech := by omega

--@ 21586 21601 21618 | 两名以内助理秘书薪金各受秘书薪金封顶，第一副专员兼副秘书按授权代理不套该职数 | 仅4D特定任命权所聘两人，另有合法第一副职，均已获州长批准，不推断全厅职数总额
theorem assistants (first second senior : Nat) (vacant absent incapable : Bool) :
    ((first ≤ senior ∧ second ≤ senior) ∧ ¬(vacant ∨ absent ∨ incapable)) ↔
    max first second ≤ senior ∧ ¬vacant ∧ ¬absent ∧ ¬incapable := by grind

--@ 21598 21607 21547 | 新政府命令实质财务影响按年累计百分之三或五千美元取低，特教排除，三十日未获决定才有本项视拒申诉 | 有证据和请求，命令原约时未生效且不早于2004年7月1日；排除核心目的支路，特教定价走22N不同入口，均不判胜诉
theorem materialCost (base rise elapsed : Nat) (special silent : Bool) :
    (¬special ∧ 100*rise ≥ min (3*base) 500000 ∧ elapsed > 30 ∧ silent) ↔
    ¬special ∧ (100*rise ≥ 3*base ∨ rise ≥ 5000) ∧ elapsed ≥ 31 ∧ silent := by grind

--@ 21607 21547 | 特教定价规则适用争议与规则效力挑战须分流，前者可入行政上诉部门而后者须高等法院 | 仅有不服适用结果的合格提供者或政府单位，针对一般性规章，法院为Superior Court，行政机构审理不表示撤销规章
theorem priceForum (misapplication facial : Bool) :
    ((misapplication ∨ facial) ∧ ¬(misapplication ∧ ¬facial)) ↔ facial := by grind

--@ 21607 | 公共建设合同争议行政裁判者须额外具建设法经验，公务员两类上诉另需三名全时当量 | 已是州律师且有审判经验，不混同首席任命条件，半职按二分之一计
theorem magistrates (full half : Nat) (construction : Bool) :
    (2*full+half ≥ 6 ∧ ¬construction ∧ full < 3) ↔
    ¬construction ∧ full < 3 ∧ 2*(3-full) ≤ half := by grind

--@ 21608 | 公务员委员会五人至多三人同党，三名登记者全部同党时仍越第二门 | 仅明文同党上限，将多数取严格过半的最小整数，按登记人数计，非当然唯一解释
theorem partyCap (registered same : Nat) (h : registered ≤ 5 ∧ same ≤ registered) :
    (same ≤ 3 ∧ registered/2+1 < same) ↔
    registered = 3 ∧ same = 3 := by omega

--@ 21601 21609 | 三个分部各不超过三局，技术服务至少一局，总数九局只能各三，任职结束的复归另受有因终止例外 | 人事部门三分部穷尽，未合并；固定从分类岗升任且请求复归，有因须委员会裁定
theorem technicalBureaus (management information technical : Nat)
    (h : management ≤ 3 ∧ information ≤ 3 ∧ 1 ≤ technical ∧ technical ≤ 3) :
    management+information+technical = 9 ↔
    management = 3 ∧ information = 3 ∧ technical = 3 := by omega

--@ 21609 21601 | 合格晋升者申请复归，非有因终止时自动路径可回原岗或同机关同薪级，若有因由委员会另判 | 两处并行文本，固定中断不得损及资历退休权，不推断终止有因即无资格
theorem restoration (request cause sameOffice sameGrade former : Bool) :
    (request ∧ ¬cause ∧ ¬(former ∨ (sameOffice ∧ sameGrade))) ↔
    request ∧ ¬cause ∧ ¬former ∧ (¬sameOffice ∨ ¬sameGrade) := by grind

--@ 21610 21606 | 市镇人事咨询板列名无一般控制，五席仅四协会选出者离职时须按原方式替换 | 市镇联盟代表为第五席，四席均有任职前提，不推断第五席永不更换
theorem advisoryVacancy (allLost associationLost : Nat) (leagueLost : Bool)
    (h : allLost = associationLost + (if leagueLost then 1 else 0)) :
    associationLost < allLost ↔ leagueLost := by cases leagueLost <;> simp_all <;> omega

--@ 21611 21532 | 联邦剩余财物分配给非营利机构仍需计划和资格，州剩余财物公开出售前先供市镇另排法定没收车辆 | 两项独立财物，州财物对市镇有用，车辆特指94C章47条没收，不混同受益资格与优先流程
theorem surplusRoutes (nonprofit eligible plan seized : Bool) :
    ((nonprofit ∧ eligible ∧ plan) ∧ ¬(¬seized)) ↔
    nonprofit ∧ eligible ∧ plan ∧ seized := by grind

--@ 21613 | 延病假池在连续二十工作日、其他假耗尽且无补偿或残障给付权时，申请后任一两年期至多一百二十日 | 行政雇员已满一年并依法持续捐假参加，有医学证明无滥用，核指定两年窗，既有集体协议保留
theorem leaveBank (streak used asked : Nat) (comp disability : Bool) (h : 0 < asked) :
    (20 ≤ streak ∧ ¬(comp ∨ disability) ∧ used + asked ≤ 120) ↔
    19 < streak ∧ ¬comp ∧ ¬disability ∧ asked ≤ 120-used := by grind

--@ 21615 | 九席案量预测顾问团五人即法定人数，但五票行动线使五人到会须全赞成 | 缺额不降法定人数，全部到会者分为赞成与其余两类
theorem forecasting (yes other : Nat) (h : yes+other ≤ 9) :
    (5 ≤ yes+other ∧ yes < 5) ↔
    0 < other ∧ yes < 5 ∧ 5-yes ≤ other := by omega

--@ 21616 | 基建成本委员会至少十三席可增员，预测期至少十年与报告十二个月门并行 | 从本届任命计，固定基础席和可增成员类型齐，不将一年任期直接改写为报告起点
theorem projectionHorizon (seats years months : Nat) :
    (13 ≤ seats ∧ 10 ≤ years ∧ months ≤ 12 ∧ seats ≠ 13) ↔
    14 ≤ seats ∧ 9 < years ∧ months < 13 := by omega

--@ 21617 21610 | 民事服务人事规则市镇协商范围与安全就业多样性经理重点不重合，退出体系的市镇仍在后者 | 只看现有、退出两类重点和适用31、31A功绩制的咨询义务，未假定退出排除所有规则
theorem formerTown (current left merit : Bool) (exclusiveStatus : left → ¬current) :
    ((current ∨ left) ∧ ¬merit ∧ ¬current) ↔ left ∧ ¬merit := by grind

--@ 21619 | 退休行政规章呈送四十五日无终局行为且期间未闭会才视准，至少每三年审查另行计算 | 固定两院书记员均收到，观察期已届满，不将未视准当作驳回
theorem retirementReview (years : Nat) (acted prorogued : Bool) :
    (years ≤ 3 ∧ ¬(¬acted ∧ ¬prorogued)) ↔
    years < 4 ∧ (acted ∨ prorogued) := by grind

--@ 21625 | 劝雇员支持和反对组织的咨询费均不得由州合同支付，协助认可工会谈判或执行协议的费用另计 | 三笔可分，第三笔只做例外服务，无其他禁付原因；不判其他费用可付资格
theorem laborAdvice (support oppose admin : Nat) :
    (support+oppose+admin > admin) ↔ support > 0 ∨ oppose > 0 := by omega

def participation (owner hire identify recruit intend : Bool) :=
  owner ∨ hire ∨ (identify ∧ recruit ∧ intend)

--@ 21627 21633 | 61(u)中雇用或锁定并招募且意图雇用合格残障申请人可计入参与目标，不等于58条残障人士所有企业定义 | 固定所有权为否，有真实合格主承包或分包，不判认证或自动获约；服务定义还须实际控制和无转换权投资
theorem disabilityRoute (hire identify recruit intend control investment : Bool) :
    ((participation false hire identify recruit intend) ∧ ¬(false = true ∧ control ∧ investment)) ↔
    hire ∨ (identify ∧ recruit ∧ intend) := by simp [participation]

--@ 21627 21633 | 将参与目标入口错改为残障企业服务定义，只会漏掉非所有人招聘路径或所有权在但缺控制或投资路径 | 两条件独立，有关主体和雇员均符合残障定义，固定投资持续事业且无转换权为独立输入，非数值目标或合同自行满足
theorem ownershipFilter (owner hire recruitment control invested : Bool) :
    ((participation owner hire recruitment true true) ∧ ¬(owner ∧ control ∧ invested)) ↔
    (¬owner ∧ (hire ∨ recruitment)) ∨ (owner ∧ (¬control ∨ ¬invested)) := by
  simp [participation] <;> grind

--@ 21626 21627 21628 21629 21633 | 多样性政策对象范围宽于执行主任对法定州机关的指挥范围，对有明确任务但不受州长控制者不能单凭政策主张指挥权 | 限57到61条，SDO在财政厅内且受秘书指挥，按58条机关定义，不推及所有公共主体
theorem sdoAuthority (policy branch established control : Bool) :
    (policy ∧ branch ∧ established ∧ ¬(branch ∧ established ∧ control)) ↔
    policy ∧ branch ∧ established ∧ ¬control := by grind

--@ 21633 | SDO年度报告从三月十五改六月一，而应请求资料的十二月十五日不变，联合过关只在原截止后到新截止且资料及时才新增 | 2025 c.14 §5自2025年8月5日生效，比较两版完整周期而非倒改当年，MMDD为合法日期
theorem reportReform (sent dataDate : Nat) :
    ((sent ≤ 601 ∧ dataDate ≤ 1215) ∧ ¬ (sent ≤ 315 ∧ dataDate ≤ 1215)) ↔
    316 ≤ sent ∧ sent ≤ 601 ∧ dataDate ≤ 1215 := by omega

--@ 21633 21548 | 两份合同一份计入时，数量占半与金额占半相等的充要条件是金额相同 | 固定同一两份合同同时构成两类报告的完整池，一份同时合格另一份均不合格，按61(s)数量及金额口径，另对照22O合同数口径
theorem awardShares (covered other : Nat) :
    (2*covered = covered+other ↔ covered = other) ∧
    (2*covered < covered+other ↔ covered < other) := by omega

--@ 21634 21641 21640 | 偶数年资本项目十一月一日与改进报告十二月第一周三分别核，灵活工时计划实施满年另有两次半年报 | 跟踪无过渡的完整年度，输入距当年十一月一日非负天数，十二月首周三按日历给定
theorem reportStack (capital reform firstWednesday reports : Nat) :
    (capital = 0 ∧ reform ≤ firstWednesday ∧ reports ≥ 2) ↔
    (capital + reform = reform ∧ ¬(firstWednesday < reform ∨ reports ≤ 1)) := by omega

--@ 21642 | 州属机构消防保护协议可与邻接市镇签订且须秘书认定必要 | 两个候选市镇仅地理相邻性不同，固定州属机构确在目标市镇，限本条授权
theorem fireProtection (a b necessary : Bool) :
    ((a ∧ necessary) ∧ ¬ (b ∧ necessary)) ↔ a ∧ ¬b ∧ necessary := by grind


-- Chapter 7A and Chapter 7B

--@ 21646 21657 | 主计官保证通常二万五，委员会另定须至少四人赞成，五法定加两任命共七席，改额不转嫁保费 | 任命时审保证金额，假定提案为唯一新金额，程序合法，无州款报销
theorem comptrollerBond (yes proposed : Nat) (h : yes ≤ 7) :
    ((if 4 ≤ yes then proposed else 25000) ≠ 25000) ↔
    7-yes ≤ 3 ∧ proposed ≠ 25000 := by split <;> omega

--@ 21647 21648 21649 21657 | 财年末提供账表不代年度财报事前复核和十月末发布，载会计报表的部门报告另须先对账 | 同一批公开日，两份报告独立义务，日期按本年MMDD，恰同日但先后未判定故用严格前日作充分条件
theorem coordinatedRelease (reconcile review publication : Nat) :
    (reconcile < publication ∧ review < publication ∧ publication ≤ 1031) ↔
    max reconcile review < publication ∧ publication ≤ 1031 := by omega

--@ 21652 21657 21661 | 应制定的罚息规章仍须主计咨询板预审，四次会议不能替代四名同意，规章不受30A章调整 | 只看一次正式预审决议和年度会议数量，适用29章29B与联邦条款的债务条件另核
theorem penaltyRegulation (meetings yes : Nat) :
    (4 ≤ meetings ∧ ¬(4 ≤ meetings ∧ 4 ≤ yes)) ↔
    4 ≤ meetings ∧ yes ≤ 3 := by omega

--@ 21653 | 责任管理基金逐年十月一日前定保费，五年经验费率不应重复加已直付免赔，代理州方律师不得从基金获酬 | 采用外部已算合规保费，阶段分清，不构造法定费率
theorem premiumBase (premium deductible attorney cap : Nat) :
    (premium ≤ cap ∧ cap < premium + deductible + attorney) ↔
    premium ≤ cap ∧ cap-premium < deductible+attorney := by omega

--@ 21654 21661 | 联邦工资员工离职假款与特定联邦协定责任合成账户授权额，罚息实施规章不把所有罚息都纳入 | 仅两笔无重叠负债，离职紧前工资来源为变量，协定责任合格，转自29章6B，非必转
theorem leaveFunding (federal : Bool) (leave agreement : Nat) :
    ((if federal then leave else 0)+agreement > agreement) ↔
    federal ∧ 0 < leave := by cases federal <;> simp

def intercept (letters span : Nat) (requested heard waived : Bool) :=
    waived ∨ (letters ≥ 4 ∧ span = 120 ∧ (requested → heard))

--@ 21655 21658 21664 | 市债与州债扣付、服务扣留都以四封一百二十日窗口及应请求听证为程序，地方债通知另含利息滞费信息 | ordinary为相应四封程序，不把期限当任意等待天数，合规宣誓等齐，无其他法例，地方债仅取市镇，waived为该项全部书面具由豁免
theorem offsetNotices (letters span : Nat) (requested heard informed waived : Bool) :
    (intercept letters span requested heard waived ∧
      ¬(intercept letters span requested heard waived ∧ (waived ∨ informed))) ↔
    4 ≤ letters ∧ span = 120 ∧ (¬requested ∨ heard) ∧ ¬informed ∧ ¬waived := by
  unfold intercept;grind

--@ 21664 21658 | 扣付程序全齐不代表可拒供法律规定的健康、福利或公共安全服务 | 同一合格债务人，两程序及市民范围另已满足，法规未另外豁免或限制
theorem essentialService (required health welfare safety : Bool) :
    (required ∧ (health ∨ welfare ∨ safety)) ↔
    (required ∧ health) ∨ (required ∧ welfare) ∨ (required ∧ safety) := by grind

--@ 21656 21658 | 联邦非税债互抵的州付款定义可含雇员费用报销而排除薪资退休金，常规支出凭证仍受拨款和分配额控制 | 适用互抵协议，普通雇员报销，非福利排除类，已认证债务，拨款和分配均要求，未判扣付顺序
theorem reciprocalOffset (expense salary pension appropriation allotment : Nat) :
    (expense ≤ min appropriation allotment ∧ expense < expense+salary+pension) ↔
    expense ≤ appropriation ∧ expense ≤ allotment ∧ (salary > 0 ∨ pension > 0) := by grind

--@ 21658 21660 | 国库支付合同核定副本须先交且年度拨款分配均足额，不可仅以较大一项放行 | 普通合同非豁免，需拨款，限付款前必要条件，不推定州长已发令
theorem treasuryPayment (amount appropriation allotment submitted paid : Nat) :
    (submitted < paid ∧ amount ≤ max appropriation allotment ∧
     ¬ (amount ≤ appropriation ∧ amount ≤ allotment)) ↔
    submitted < paid ∧ min appropriation allotment < amount ∧ amount ≤ max appropriation allotment := by omega

--@ 21663 21664 21665 | 指定会计簿册外须另获准，非税收入系统每年至少审查一次，法定查账例外不自动免格式 | 普通部门，限查账例外，调整要求另按特别法
theorem ledgerReview (prescribed approval exempt : Bool) (reviews : Nat) :
    (exempt ∧ reviews > 0 ∧ ¬(prescribed ∨ approval)) ↔
    exempt ∧ reviews ≥ 1 ∧ ¬prescribed ∧ ¬approval := by grind

--@ 21650 21666 21586 | 编预算与履行审计职责两项均能要求主计机关记录和合作，二者并行时只供一方不足 | 预算主任受州长一般指导；审计主体资格和实际职务给定，非一般公众查阅权
theorem budgetAndAudit (budget audit recordsBudget recordsAudit : Bool) :
    (budget ∧ audit ∧ ¬ ((budget → recordsBudget) ∧ (audit → recordsAudit))) ↔
    budget ∧ audit ∧ (¬recordsBudget ∨ ¬recordsAudit) := by grind

--@ 21667 21671 21673 | 特定转归州有的不动产仍视为原机关合法占有，但出售或永久处分不入项目，提案另须清册和前置批准 | 仅章内视为，原名义权属及转移符合7条，普通机关非高校，不动产告知附清册另需
theorem historicTitle (current transferred sale permanent approved inventory : Bool) :
    ((current ∨ transferred) ∧ ¬current ∧ ¬(sale ∨ permanent) ∧ approved ∧ inventory) ↔
    transferred ∧ ¬current ∧ ¬sale ∧ ¬permanent ∧ approved ∧ inventory := by grind

--@ 21670 21675 | 改用替代采购程序须公开书面认定可行、不碍使命、州利益，平等约束公私的规则不得变，调整资产部门权责还须特授 | 只核委员会授权门，无其他优先法，替代公告评议等另须
theorem assetOverride (feasible free beneficial equal express : Bool) :
    let general := feasible ∧ free ∧ beneficial ∧ ¬equal
    (general ∧ ¬ (general ∧ express)) ↔
    feasible ∧ free ∧ beneficial ∧ ¬equal ∧ ¬express := by grind

--@ 21670 21672 21674 | 核准资产项目收益一半入信托一半入普通基金，合规专家支出若用信托须另获秘书授权 | 已请求设立、关系审查无利益冲突、无其他余额，金额以整数单位且收益为偶数，项目仍有公共利益
theorem expertTrust (proceeds expert : Nat) (authorized : Bool) (h : proceeds%2=0) :
    (expert ≤ proceeds/2 ∧ authorized) ↔
    (2*expert ≤ proceeds ∧ authorized ∧ proceeds-proceeds/2 = proceeds/2) := by
  have halves : proceeds-proceeds/2 = proceeds/2 := by omega
  simp [halves] <;> grind

--@ 21670 | 已批准项目一旦认定公共目的或公共利益任一丧失即须终止，误用且会漏掉恰一项丧失 | 按法定监督标准已经作出相应结论，不以成本变化代替判断
theorem retainedPurpose (approved purpose interest : Bool) :
    ((approved ∧ (¬purpose ∨ ¬interest)) ∧ ¬(approved ∧ ¬purpose ∧ ¬interest)) ↔ approved ∧ purpose ≠ interest := by grind


-- Chapter 7C. Public buildings.
--@ 21676 21710 21721 | 建筑管理局结构工程造价恰二十五万元时§5两道严格不等式均未中，回到§4一般监督且不含最终批准 | §59估计施工费，无特例、无授权或§26事项，不推定无人负责
theorem exactCapital (cost : Nat) :
    (¬(250000 < cost) ∧ ¬(cost < 250000)) ↔ cost = 250000 := by omega

--@ 21721 | 从一般可授权上界起至特许上界前，仅麻大可走特别授权 | 结构项目、有管理能力认定且已请求，指本条两条授权渠道
theorem universityControl (c : Nat) :
    (c < 10000000 ∧ ¬ c < 5000000) ↔ 5000000 ≤ c ∧ c < 10000000 := by omega

--@ 21677 21749 | 咨询会和进度报告同样至多间隔三个月，小额非州承办项目的酌情省略不延长会议期限 | 在管非市镇承办项目，按月，选择在许可范围内一律省略
theorem quarterWorks (c interval report : Nat) (state : Bool) :
    (interval ≤ 3 ∧ (report ≤ 3 ∨ (¬state ∧ c < 25000)) ∧ report > 3) ↔
    interval ≤ 3 ∧ ¬state ∧ c ≤ 24999 ∧ report ≥ 4 := by grind

--@ 21687 21678 21679 | 局长、规划主任、副职连续任命链中，仅前二职的事先书面批准不能替代拨款与局长同意 | 州长、财政秘书先后批准，能力及规划经验足，副职确有工作需求
theorem appointmentChain (governor secretary appropriation commissioner : Bool) :
    (governor ∧ secretary ∧ ¬(governor ∧ secretary ∧ appropriation ∧ commissioner)) ↔
    governor ∧ secretary ∧ (¬appropriation ∨ ¬commissioner) := by grind

--@ 21680 21692 | 项目与设施主管同需州建筑师或工程师注册，设计施工和运行维护经验仅一项达标才使职业资格分流 | 经验输入含经证明能力，固定财秘批准
theorem twoDirectors (arch eng design maintenance : Bool) :
    (((arch ∨ eng) ∧ design) ≠ ((arch ∨ eng) ∧ maintenance)) ↔
    (arch ∨ eng) ∧ design ≠ maintenance := by grind

--@ 21681 21682 | 远期建筑计划通过技术可行性复核仍可在执行图审查因超预算或不符前期研究受阻 | 固定清楚完整、无分段、确须研究且无其他限额
theorem designReview (cost budget : Nat) (feasible aligned : Bool) :
    (feasible ∧ ¬(cost ≤ budget ∧ aligned)) ↔
    feasible ∧ (budget < cost ∨ ¬aligned) := by grind

--@ 21683 21690 21693 | 转设施办公室的工程仍适用人员规则，未注册者仅驻场年资合格而经理不合格的充要条件 | 同口径学位，建设监督经验，现场代表范围另可建议
theorem residentOnly (years : Nat) (degree : Bool) :
    ((10 ≤ years ∨ (degree ∧ 5 ≤ years)) ∧ ¬(degree ∧ 5 ≤ years)) ↔
    10 ≤ years ∧ ¬degree := by grind

def directorOrder (origin past current : Nat) := past * 20 > origin ∨ 5000 ≤ current

--@ 21684 | 把本次估增计入以往已批总增额恰在小额跨越百分之五时多报 | §17首道审批门，法定默认，无另定标准或另案指令
theorem pastOnly (origin past current : Nat) :
    (directorOrder origin (past + current) current ∧ ¬directorOrder origin past current) ↔
    past * 20 ≤ origin ∧ origin < (past + current) * 20 ∧ current < 5000 := by
  unfold directorOrder; omega

--@ 21684 21686 | 口头变更路径中书面通知是前提，索赔及时仍可能因普通成本太早受限 | 项目经理在范围内指令确改成本，通知齐备，书面尽速另核，不是规格缺陷
theorem noticeLag (notice : Bool) (claim age : Nat) :
    (notice ∧ claim ≤ 30 ∧ ¬(notice ∧ claim ≤ 30 ∧ age ≤ 20)) ↔
    notice ∧ claim ≤ 30 ∧ 21 ≤ age := by grind

--@ 21688 21689 | 经书面认定无其他方法而按成本补偿，仍须扣除所发现的资料瑕疵致显著增额 | 有证明要求及调价条款，增额含利润，排除其他调整
theorem correctedPrice (price extra : Nat) (written accurate complete current : Bool) (h : extra ≤ price) :
    (written ∧ (if accurate ∧ complete ∧ current then price else price - extra) < price) ↔
    written ∧ 0 < extra ∧ (¬accurate ∨ ¬complete ∨ ¬current) := by
  split <;> grind

--@ 21691 | 同日接受联邦施工资助和图纸资助，新增局长批准恰在州长准而局长未准时改变可选项 | 施工申请已获双批，分开看接受阶段
theorem aidScopes (governor commissioner : Bool) :
    (governor ∧ ¬(commissioner ∧ governor)) ↔ governor ∧ commissioner = false := by grind

--@ 21694 21696 | 对使用机构的预防维护培训和每年合规说明并存，未遵守标准时须说明理由 | 仅州机构及建筑管理局，住房机关咨询标准另计
theorem prevention (training certified complied explanation : Bool) :
    (training ∧ certified ∧ (complied ∨ explanation) ∧ ¬complied) ↔
    training ∧ certified ∧ explanation ∧ ¬complied := by grind

--@ 21695 | 一家机构不足以成为跨机构共性工程但仍可因紧急且列低优先级提出资本请求 | 限列举a、b且本年已列，无另指定，不断言必须拨款
theorem commonProject (count : Nat) (approval urgent low : Bool) (h : 0 < count) :
    (approval ∧ (1 < count ∨ (urgent ∧ low)) ∧ ¬(1 < count)) ↔
    count = 1 ∧ approval ∧ urgent ∧ low := by grind

--@ 21697 21699 21700 | §30替代能源项目排除的明列范围未及§29、31，合格翻修可同时触发技术采用与建筑节能评估 | 州机构租用并经营，按年计，§25A第11条项目，不作外法推定
theorem greenLease (amount years : Nat) (affect feasible : Bool) :
    ((25000 < amount ∧ affect ∧ feasible) ∧ 10 ≤ years ∧ ¬(11 ≤ (29:Nat) ∧ 29 ≤ 28 ∨ 29 = 30)) ↔
    25001 ≤ amount ∧ affect ∧ feasible ∧ 10 ≤ years := by grind


--@ 21701 21743 | 原在州机构名下且供法院使用的州地产无需另行契据；登记产权的补发证书以分部申请为门 | 单一州机构持登记产权，固定法院用途，无211章第3条例外
theorem courtTitle (agency court petition : Bool) :
    ((agency ∨ court) ∧ ¬(agency ∧ petition) ∧ court ∧ agency) ↔
    agency ∧ court ∧ ¬petition := by grind

--@ 21702 21711 | 不动产交易委托管理员和特殊规则委托机构分别看经验及机构能力 | 已有特殊需求和授权，交易最终定案还须局长书面批准，规则另经同意
theorem mixedProperty (years : Nat) (capable signed rules : Bool) :
    (capable ∧ rules ∧ ¬(10 ≤ years ∧ signed)) ↔
    capable ∧ rules ∧ (years ≤ 9 ∨ ¬signed) := by grind

--@ 21703 | 获处置授权前十八个月内已做步骤即使无需重复，仍不能无视可预见需求 | 报告和宣誓证明齐备，现时不需要，处置与未来需要不相容
theorem surplus (age : Nat) (reports future : Bool) :
    (age ≤ 18 ∧ reports ∧ ¬(¬future ∧ age ≤ 18 ∧ reports)) ↔
    age ≤ 18 ∧ reports ∧ future := by grind

--@ 21704 21705 21713 | 延租超过普通十年上限仍有重谈空间，十五年从最初起算，符合签署或双批条件仍须季报 | 按章取得的原租约，以降价等换延期且书面成本效益有利认定，非临时拨款过渡
theorem extendedYears (initial extra : Nat) (head approval finance : Bool) (h : initial ≤ 10) :
    (10 < initial + extra ∧ initial + extra ≤ 15 ∧ (head ∨ (approval ∧ finance))) ↔
    10 - initial < extra ∧ extra ≤ 15 - initial ∧ (head ∨ (finance ∧ approval)) := by grind

--@ 21702 21706 21707 | 紧急可供缩短一英亩购地通知和免广告的共同理由，不能从此推出同时缩短听证 | 不可预见、原场地不可用或不可得、即时保护需要，均已认证并行使酌权，及时通知当地且尽力竞争，无其他豁免
theorem emergencyLand (unexpected unusable unavailable immediate : Bool) (hearing : Nat) :
    (unexpected ∧ (unusable ∨ unavailable) ∧ immediate ∧ ¬(60 ≤ hearing)) ↔
    unexpected ∧ immediate ∧ hearing ≤ 59 ∧ ¬(¬unusable ∧ ¬unavailable) := by grind

--@ 21706 | 一般出租广告三十天，超过二千五百平方英尺还要连续四周且末次领先八天 | 无豁免，至少每周一次，天数从末次至开标
theorem largeRental (area register weeks lag : Nat) :
    (30 ≤ register ∧ ¬(area ≤ 2500 ∨ (4 ≤ weeks ∧ 8 ≤ lag))) ↔
    30 ≤ register ∧ 2500 < area ∧ (weeks < 4 ∨ lag < 8) := by omega

--@ 21708 | 上市股东与合格分时产权人以同一整百分比持票，只有前者豁免的区间 | 两件独立租约，SEC上市与183A、183B条件满足，后者另核租约后善意公平转让
theorem beneficial (votes : Nat) (transfer : Bool) :
    (votes < 10 ∧ ¬(transfer ∧ votes < 3)) ↔
    votes ≤ 9 ∧ (¬transfer ∨ 3 ≤ votes) := by grind

--@ 21709 21711 | 格式规则中既要受益声明也要清册信息收集，州机构详述与其他机构概述分层 | 固定每类各一物业，年清册按二月十五日截止
theorem inventory (feb : Nat) (format collection detail general : Bool) :
    (format ∧ collection ∧ ¬(feb ≤ 15 ∧ detail ∧ general)) ↔
    format ∧ collection ∧ (15 < feb ∨ ¬detail ∨ ¬general) := by grind

--@ 21712 | 未经建议后立法批准的私用面积加倍一年等于同一面积用两年 | 部门管辖内，整年每平方英尺十美元，由使用人承担
theorem privatePenalty (area : Nat) : 10 * (area + area) = 2 * (10 * area) := by omega

--@ 21714 | 超过一年骨骼分析延期协商失败时双方各指定三人，建议不取代委员会终局权 | 已共同认定原住民遗骸、延期确需，按席位计
theorem consultation (months : Nat) (agree : Bool) (first second : Nat) :
    (12 < months ∧ ¬agree ∧ first = 3 ∧ second = 3) ↔
    13 ≤ months ∧ ¬agree ∧ first = second ∧ first + second = 6 := by grind

--@ 21715 21719 | 合伙申请制图，合伙人过半数注册仍须披露全体而非仅持股逾百分之五者 | §44设计师合伙，假设仅漏报注册者以外的低份额合伙人
theorem partnership (allCount registered : Nat) (h : registered ≤ allCount) :
    (2 * registered > allCount ∧ registered ≠ allCount) ↔
    allCount / 2 < registered ∧ registered < allCount := by omega

--@ 21716 21720 | 全十一人委员会中八名建筑或工程师按四加四组成，抽六人小组至少四名专业且两类都有 | 假设职业互斥且均在册，另两公众一承包人，恰三名非专业人员，§49代表团条件只看人数
theorem panel (arch eng others : Nat) (ha : arch ≤ 4) (he : eng ≤ 4)
    (hn : others ≤ 3) (total : arch + eng + others = 6) :
    (4 ≤ arch + eng ∧ 0 < arch ∧ 0 < eng) ↔
    others ≤ 2 ∧ (arch + eng > 4 ∨ (arch < 4 ∧ eng < 4)) := by omega

--@ 21717 21727 | §4第三四类获两年豁免仍须保留资料并可被检查，不能以不在常规管辖抗辩 | 2025年11月25日后，按书面申请获准，非一二类，月数为自起始已过整月
theorem exemptFile (months : Nat) (info actions records access : Bool) :
    (months < 24 ∧ info ∧ actions ∧ records ∧ ¬(info ∧ actions ∧ records ∧ access)) ↔
    months ≤ 23 ∧ info ∧ actions ∧ records ∧ ¬access := by grind

--@ 21718 21726 | 普通市镇§54(a)未获金额豁免时，§47报纸豁免金额区间必然不适用 | 现行普通建筑、非住房或校建资金非模块能源，合同额和工程估价分开，程序引入§47
theorem municipalPublication (fee cost : Nat) (active : ¬(fee < 30000 ∨ cost < 300000)) :
    ¬ (10000 ≤ cost ∧ cost ≤ 25000) := by omega

--@ 21722 21720 | 预设费用时任命足额名单内第二名需书面理由，协商路径首位失败三十日期满才转下位 | 无排除、无禁入，取前二且均在推荐单，不处理剩余人再失败
theorem nextDesigner (finalists days : Nat) (filed : Bool) :
    (3 ≤ finalists ∧ filed ∧ ¬(3 ≤ finalists ∧ 30 ≤ days)) ↔
    3 ≤ finalists ∧ filed ∧ days < 30 := by grind

--@ 21723 21726 | 合同费和工程估值分别达到两个门槛而未触发超额内控证明，当且仅当双双恰达 | 分别比较§51(a)证明门与§54(f)市镇程序金额门，不据此认定两条必适用同一合同
theorem exactFee (fee cost : Nat) :
    (¬(fee < 30000 ∨ cost < 300000) ∧ ¬(fee > 30000 ∨ cost > 300000)) ↔
    fee = 30000 ∧ cost = 300000 := by omega

--@ 21724 | 已有延聘理由书和批准说明，惟计划未备案时须查规章有无要求 | 限局长延聘授权
theorem continuation (reason approved required filed : Bool) :
    (reason ∧ approved ∧ (required → filed) ∧ ¬filed) ↔
    reason ∧ approved ∧ ¬required ∧ ¬filed := by grind

--@ 21725 21728 | 2025年11月25日两条转引终点同从58移到57，加速入围仍属年度入围清单 | 选择时长危及安全或不能赶上法院或联邦期限，已宣告并依规选定，分析转引整数区间
theorem finalistCoverage (num : Nat) (danger deadline : Bool) :
    ((danger ∨ deadline) ∧ (44 ≤ num ∧ num ≤ 58) ∧ ¬(44 ≤ num ∧ num ≤ 57)) ↔
    num = 58 ∧ (danger ∨ deadline) := by grind

--@ 21731 21735 | 使用单位已签、研究已成仍可能因主任或局长拒签而触发附理由通知 | 设计超出概要阶段与储备拨款两项审核，固定同一拒签事实，无豁免
theorem doubleReview (director commissioner : Bool) (signed : Bool) :
    (signed ∧ ¬(signed ∧ director ∧ commissioner)) ↔
    signed ∧ (¬director ∨ ¬commissioner) := by grind

def perClass (a b : Nat) := 51 ≤ a ∧ 51 ≤ b
--@ 21732 | 两类股等量，逐类占比均达51才合格；仅看合计恰放宽到总和至少102且一类不足 | 其他资格均具备的少数族裔或女性所有公司，非合资，非合同配额
theorem stockClasses (a b : Nat) :
    (102 ≤ a + b ∧ ¬perClass a b) ↔
    (a < 51 ∧ 102 - a ≤ b) ∨ (b < 51 ∧ 102 - b ≤ a) := by unfold perClass;omega

def areaOK (plan final : Nat) := 9*plan ≤ 10*final ∧ 10*final ≤ 11*plan
--@ 21733 21734 21742 | 设计与建造的面积变更双向限幅；预备金单看累计增加，减少可分流 | 统一最新拨款和研究面积为基数，其他实质偏差另审，不推断一定可支
theorem reducedFloor (plan final : Nat) :
    (10*final ≤ 11*plan ∧ ¬areaOK plan final) ↔ 10*final < 9*plan := by unfold areaOK;omega

--@ 21736 21742 21744 | 规划及设计建造准备金都有本年在审、上年失败两禁，抢修条款仅明列上年失败 | 只比类似申请文字门，不排除§62其他要求及账户特有条件
theorem reserveDivergence (pending failed : Bool) :
    (¬failed ∧ ¬(¬pending ∧ ¬failed)) ↔ pending ∧ ¬failed := by grind

--@ 21736 21735 | 规划基金按程序核拨后若另有场地或设计拨款，等额回拨保持净总额 | 无重复在审，已满足§62三级批准，整美元且可足额扣回
theorem planningReturn (allocation next : Nat) (h : allocation ≤ next) :
    next - allocation + allocation = next := by omega

--@ 21698 21737 21738 | 远期方案修订变更也须至少五年展望，文件目录和说明不以个别要求为前提，副本按需交 | 非市镇一般公共机构，排除121B代交，固定相关规划文件
theorem projection (years : Nat) (listed request copy : Bool) :
    (5 ≤ years ∧ listed ∧ (request → copy) ∧ ¬copy) ↔
    5 ≤ years ∧ listed ∧ ¬request ∧ ¬copy := by grind

--@ 21739 21741 | 建造、初始布置和前期费用都计总成本，预算同级信息要求下仅列建造额何时恰等总额 | 其他项目含地产工程法律等归为前期项，金额非负
theorem furnishing (build equip other : Nat) :
    build = build + equip + other ↔ equip = 0 ∧ other = 0 := by omega

--@ 21740 21745 21746 | 秘书公开听证五日预告独立于州长交预算后两段三十日，合规两段合计至多六十日 | §71先审计划建议，§72第二段按首报后起算，均用天
theorem capitalClocks (notice first second : Nat) (h : 5 ≤ notice ∧ first ≤ 30 ∧ second ≤ 30) :
    first + second ≤ 60 ∧ (first + second = 60 ↔ first = 30 ∧ second = 30) ∧ notice > 4 := by omega

--@ 21747 | 隐含碳方案制定期每季会议不当然满足定案前至少三次异地听证 | 固定逐季恰一场且恰一场未列作听证，其余均为分布合格听证
theorem carbonPlan (quarters : Nat) (h : quarters ≥ 1) :
    3 ≤ quarters - 1 ↔ 4 ≤ quarters := by omega

--@ 21748 | 统一条款优先，新增条件仅在统一条款未排除时扩大允许范围 | 针对一项给付，约定沉默时才补充
theorem uniformCondition (addresses granted extra : Bool) :
    ((if addresses then granted else extra) ∧ ¬(addresses ∧ granted)) ↔
    ¬addresses ∧ extra := by split <;> grind


-- Chapter 7D.
--@ 21750 21760 21753 | 非技术厅的执行机构SCIO向两位秘书汇报，战略计划还须CIO批准，州长指定技术秘书兼任CIO才使两种角色重合 | SCIO已会商任命，若不兼任则另经州长批准任命第三人
theorem reportsToBoth (own tech dual third : Bool) :
    (own ∧ tech ∧ ¬(if dual then tech else third)) ↔
    own ∧ tech ∧ ¬dual ∧ ¬third := by split <;> grind

--@ 21751 21752 | 合法共享权限不等于可发布可识别数据；司法数据审查兼顾分类准确和性别风险筛查 | 审查季度内适用的门户资料，两项准确性审查合并输入
theorem justicePortal (lawful shared identified classified : Bool) :
    (lawful ∧ shared ∧ ¬(lawful ∧ ¬identified ∧ classified)) ↔
    lawful ∧ shared ∧ (identified ∨ ¬classified) := by grind

--@ 21754 21762 | 向外州提供服务仅凭更安全不够，集中其他信息服务可凭安全改进 | 前者有协议且看对本州收益，后者已双重咨询且限§3(a)(x)(d)，固定服务改善与效率改善同真值
theorem crossService (security performance cost : Bool) :
    ((security ∨ performance ∨ cost) ∧ ¬(cost ∨ performance)) ↔
    security ∧ ¬cost ∧ ¬performance := by grind

--@ 21755 21756 21757 21758 | 安全主管必设，数据、隐私、数字主管任两项缺任仍不能豁免安全主管 | 只看本章任命义务，已任者适格，不推断其余义务
theorem officePattern (security data privacy digital : Bool) :
    (security ∧ ((if data then 1 else 0) + (if privacy then 1 else 0) + (if digital then 1 else 0) = 1)) ↔
    security ∧ ((data ∧ ¬privacy ∧ ¬digital) ∨ (¬data ∧ privacy ∧ ¬digital) ∨ (¬data ∧ ¬privacy ∧ digital)) := by
  cases data <;> cases privacy <;> cases digital <;> simp

--@ 21759 | 地理资料持续更新分发与对市镇技术支持的拨款前提不同 | 已设局且协调，技术服务未提供
theorem geoServices (updated distributed sufficient : Bool) :
    (updated ∧ distributed ∧ (sufficient → False)) ↔ updated ∧ distributed ∧ sufficient = false := by grind

--@ 21761 | 金额恰在上限也要CIO批准合同，超限另有办公室审查 | 州机构IT合同且涉及支出，无额外要求
theorem itContract (price threshold : Nat) (cio office : Bool) :
    (cio ∧ (threshold < price → office) ∧ ¬office) ↔ cio ∧ price ≤ threshold ∧ ¬office := by grind

-- Chapter 23A.
--@ 20303 20305 | 本地产品撮合计划可收私人赠与，不意味着MOBD可向营利法人作一般项目拨款 | 仅依§1(b)，排除自然人，使命、公益、财务规则与报告均已满足
theorem inboundSupport (privateGift government nonprofit : Bool) :
    (privateGift ∧ ¬(government ∨ nonprofit)) ↔ privateGift ∧ ¬government ∧ ¬nonprofit := by grind

--@ 20306 20334 | 制造协作体和快速响应团队中MOBD主任的法定出席席位不同，后者准代表 | 比较法定组成，两组其余席位齐备，无另行委托
theorem manufacturingSeat (director designee : Bool) :
    ((director ∨ designee) ∧ ¬director) ↔ ¬director ∧ designee := by grind

--@ 20309 | 八人到会须五赞成，通过票数不变时增加出席可失去过半 | 十一席俱在，正规召集非书面一致同意，原票五
theorem partnershipQuorum (present : Nat) (h : present ≤ 11) :
    (8 ≤ present ∧ 2 * 5 > present) ↔ present = 8 ∨ present = 9 := by omega

--@ 20310 20311 20312 | 合作组织内部旅游、贸易、推广机关采规章仍受30A，组织免中央服务不能消除财政身份 | 组织财政合规和下属机关规则分看，不将提供服务者的豁免扩大
theorem partnershipExclusion (law agency rules finance payroll : Bool) :
    (¬payroll ∧ (law ∨ agency ∨ payroll) ∧ ¬(rules ∧ finance)) ↔
    ¬payroll ∧ (law ∨ agency) ∧ (¬rules ∨ ¬finance) := by grind

--@ 20313 20315 | 在合作组织监督下，主任已有拨款且满足通常公务员要求，仍可因未满足顾问聘用法仅可聘普通职员 | 二者均需要，普通职员无特别法
theorem tourismStaff (direction funds staff consultants : Bool) :
    (direction ∧ funds ∧ staff ∧ ¬(direction ∧ funds ∧ consultants)) ↔
    direction ∧ funds ∧ staff ∧ ¬consultants := by grind

--@ 20316 20328 | 十一月一日双报建议和十二月三十一日信托成效不同期限，同日送件可仅后者合时 | 同年十月三十一日后整日序，建议提交合作组织及两院书记，成效报告另须网站发布
theorem tourismDeadlines (d : Nat) :
    (d ≤ 61 ∧ ¬(d ≤ 1)) ↔ 2 ≤ d ∧ d ≤ 61 := by omega

--@ 20317 20323 | 旅游与外贸分别收到的钱由同一保管人信托保管，旅游限定用途款不能挪作外贸 | 两笔均已接受，假设旅游款足额专项使用，外贸款另算
theorem separateCustody (tourism trade used : Nat) (h : used ≤ tourism + trade) :
    (tourism ≤ tourism + trade - used) ↔ used ≤ trade := by omega

--@ 20314 20318 20329 | 一般旅游推广下妇女参政史路线须教育材料与景点等游程，电影体育推广报告另须上线；公路标牌可不设 | 交通秘书合作，固定史址已指定、教育推广已办，报告已经产生
theorem trail (materials itinerary film sports signs : Bool) :
    ((materials ∧ itinerary ∧ film ∧ sports) ∧ ¬(materials ∧ itinerary ∧ film ∧ sports ∧ signs)) ↔
    (film ∧ sports) ∧ (materials ∧ itinerary) ∧ ¬signs := by grind

--@ 20319 | 美国贸易代表征求州同意的请求转递、听证各三十日，若选择报告再限一百二十日 | 当日送达，固定应举行听证的请求，天数从各触发点起
theorem tradeConsent (forward hearing report : Nat) (h : forward ≤ 30 ∧ hearing ≤ 30 ∧ report ≤ 120) :
    forward + hearing + report ≤ 180 ∧ (forward + hearing + report = 180 → report = 120) := by omega

--@ 20320 20322 | 驻外机构租必要办公设备已有拨款，仍不能代替广告合同的执行主任同意 | 两者均属需要，前者由执行主任租入，后者由驻外机构签署
theorem foreignContracts (funds approval equipment : Bool) :
    (funds ∧ equipment ∧ ¬(funds ∧ approval)) ↔ funds ∧ equipment ∧ ¬approval := by grind

--@ 20321 20324 | 驻外主任两年贸易经验与两语流利都不可略，满额各设一名时另有总部执行主任年报义务 | 在驻在国有行政或商业经验，国籍不限制，数责任主体非文件份数
theorem directors (years languages offices duties : Nat) (host : Bool) :
    (years ≥ 2 ∧ languages ≥ 2 ∧ host ∧ duties = offices + 1) ↔
    min years languages ≥ 2 ∧ host ∧ duties > 0 ∧ duties - 1 = offices := by grind

--@ 20325 20326 20327 | 可不设咨询委员会，但仍须签出口援助合同并评估协定政策及审拟议协定 | 在州经营而外销，执行主任或所雇人员分析
theorem exportDuties (council contract review draft : Bool) :
    (¬council ∧ ¬(contract ∧ review ∧ draft)) ↔
    council = false ∧ (¬contract ∨ ¬review ∨ ¬draft) := by grind

--@ 20328 | 千万元房间税与指定博彩收入等余额按四六合分，区域所得净多总额两成 | 完整可分额，附加可用余额为五美元倍数，无舍入
theorem regionalBalance (extra : Nat) :
    let p := 4000000 + 2 * extra
    let q := 6000000 + 3 * extra
    p + q = 10000000 + 5 * extra ∧ 5 * (q - p) = p + q := by omega

--@ 20331 | 同一收款人年内唯一赛事奖助同时受基金半额和至少一比一配套限制 | 2025年11月25日起，余额指授予前同一余额，地理公平及优先顺序不在计算内
theorem eventCap (balance matched amount : Nat) :
    (2 * amount ≤ balance ∧ amount ≤ matched) ↔ amount ≤ min (balance / 2) matched := by omega

def laborScope (services operation : Bool) := services ∨ operation
--@ 20331 | 服务或建设运营任一路触发三年回溯和持续劳动反歧视声明，公有或公租土地施工另查五年学徒披露 | §13W(c)(1)(2)，申请人和所有相关主体逐一满足，含本年持续承诺，排除30B另门
theorem eventConstruction (services operation land construction : Bool) (labor apprentices : Nat) :
    ((laborScope services operation ∧ 3 ≤ labor) ∧ land ∧ construction ∧ ¬(5 ≤ apprentices)) ↔
    (services ∨ operation) ∧ labor ≥ 3 ∧ land ∧ construction ∧ apprentices ≤ 4 := by
  unfold laborScope; grind

--@ 20331 | 已得款的善意不完整与故意不准确分流，重复出现的同一B款在按同一触发日起算下不叠成六十日 | 已取得资助，善意与故意互斥，补正是否满意外给；故意永久终止并三十日内返还全部
theorem duplicateSuspension (day : Nat) (good willful cured : Bool) (h : ¬(good ∧ willful)) :
    ((good ∧ day < 30) ∧ (good ∧ day < 30) ∧ ¬willful) ↔ good ∧ day ≤ 29 ∧
    ¬(willful ∨ (good ∧ day ≥ 30 ∧ ¬cured)) := by grind

--@ 20332 | 2025年七月起新例外精确排除原禁项中的非政府配套或合格展会和接待用途 | 仅§14第四段，不排除私立非营利额上限、审批和用途审查
theorem travelReform (covered matching tradeShow visits : Bool) :
    (covered ∧ ¬(covered ∧ ¬(matching ∨ tradeShow ∨ visits))) ↔
    covered ∧ (matching ∨ tradeShow ∨ visits) := by grind

--@ 20335 | 麻州公司在有镇议会的镇申请外贸区，镇民会同意不能替代议会 | 排除大Fall River特例，只判地方许可
theorem localZone (hasCouncil council meeting : Bool) :
    (meeting ∧ ¬(if hasCouncil then council else meeting)) ↔
    meeting ∧ hasCouncil ∧ ¬council := by split <;> grind


--@ 20337 20348 20349 | 区域发展计划签约与网站公开并行，一次续约至五年只可能三加二 | 合格组织，已决定续，不含重新申请，网站免费可检索含区域组织信息
theorem regionalPlan (years renew : Nat) (web : Bool) (fit : years ≤ 3 ∧ renew ≤ 2) :
    (web ∧ years + renew = 5) ↔ web ∧ years = 3 ∧ renew = 2 := by grind

--@ 20340 20341 | 空店面承租者可不新设岗而获认证，已认证仍列入九十日年报 | 市中心计划已设，至少一年承诺，未增加投资或就业非当然否决，非一般承诺
theorem storefront (months lag : Nat) (listed : Bool) :
    (12 ≤ months ∧ ¬(listed ∧ lag ≤ 90)) ↔
    12 ≤ months ∧ (¬listed ∨ lag ≥ 91) := by grind

--@ 20342 | 两年度EDIP额度按可取年度分别不超三千万，跨年合计可超过 | 按转引口径已算的完整总额，后续合同另核
theorem separateYears (one two : Nat) :
    (one ≤ 30000000 ∧ two ≤ 30000000 ∧ 30000000 < one + two) ↔
    max one two ≤ 30000000 ∧ 30000000 - one < two := by omega

--@ 20343 | 特别税评估头五年最低减税合计为一年底税的一成加一整年 | 每年按完整估值应缴相等且为二十倍，非TIF，整数
theorem taxRelief (unit : Nat) :
    10 * unit + 5 * unit + 5 * unit + unit + unit = 20 * unit + 2 * unit := by omega

--@ 20344 | 项目撤证按重大不遵守税年首日生效，地方终止后特别追评最早在下一税年而非同年 | 都已决定，年份口径一致，地方追评属可选，不据此自动征收
theorem recapture (failure decision : Nat) (h : failure ≤ decision) :
    failure < decision + 1 ∧ (decision + 1 = failure + 1 ↔ failure = decision) := by omega

--@ 20345 | 满足连续普查区个数的都市目标区仅收入分支过关，需低收入家庭至少51%且失业不达相对门槛 | 划区裁量，排除其他标准，收入严格低于都市中位80%者为输入；州失业率正
theorem targetArea (tracts households below unemployment baseline : Nat) :
    (3 ≤ tracts ∧ (5*baseline ≤ 4*unemployment ∨ 100*below ≥ 51*households) ∧
      ¬ (5*baseline ≤ 4*unemployment)) ↔
    3 ≤ tracts ∧ 51*households ≤ 100*below ∧ 4*unemployment < 5*baseline := by omega

--@ 20346 20379 | 许可监察官面对新设扩张企业，小企业监察的联邦政策困难支持可覆盖两者之外 | 2025年7月1日起，只对照指定角色，固定麻州小企业，非排除一般服务
theorem ombudsmen (newFirm expanding hardship : Bool) :
    (hardship ∧ ¬(newFirm ∨ expanding)) ↔
    ¬newFirm ∧ ¬expanding ∧ hardship := by grind

--@ 20347 | 铁路步道保单每事故保险额和免赔额两项卡限，五年期内保额净差至少二百九十五万 | 另有拨款、合格申请和附加被保险人，不视为实际赔款
theorem trailCoverage (limit excess years : Nat)
    (h : 3000000 ≤ limit ∧ excess ≤ 50000 ∧ years ≥ 5) :
    2950000 ≤ limit - excess ∧
    (limit - excess = 2950000 ↔ limit = 3000000 ∧ excess = 50000) := by omega

--@ 20350 20352 | 区域已建立业务关系只结束MOBD首联阶段，迁入意向的无歧视全区域通知仍独立 | 已布置两区人员含西部，恰两个组织，收到请求
theorem businessReferral (relationship moving first second : Bool) :
    (relationship ∧ ¬(moving → first ∧ second)) ↔
    relationship ∧ moving ∧ (¬first ∨ ¬second) := by grind

--@ 20356 20377 | 组织说明双处更新备案与随年报呈交不能互相替代 | 仅看同一最新版，年报报州长和议会
theorem organizationCopy (filed finance annual : Bool) :
    (annual ∧ ¬(filed ∧ finance ∧ annual)) ↔
    annual ∧ (¬filed ∨ ¬finance) := by grind

--@ 20351 | 戏剧抵免试点在适用税年预算达十万仍受单剧与全年两个上限 | 2025起至2030年元旦前；项目已符合条件，个案限额与法定限额均计入，非当然授予
theorem theatre (year budget prior grant lower : Nat) :
    (2025 ≤ year ∧ year < 2030 ∧ budget ≥ 100000 ∧ grant ≤ lower ∧
      grant ≤ 7000000 ∧ prior + grant ≤ 7000000) ↔
    (2025 ≤ year ∧ year ≤ 2029 ∧ budget ≥ 100000 ∧ prior ≤ 7000000 ∧
      grant ≤ min lower (7000000 - prior)) := by omega

--@ 20357 20340 | EACC财年末后九十天与经济秘书十二月末年度汇总不共用截止日 | 同一六月三十财年终点，九十日和至十二月三十一日184日按整日比较
theorem reportingCalendar (elapsed : Nat) :
    (elapsed ≤ 184 ∧ ¬elapsed ≤ 90) ↔ 91 ≤ elapsed ∧ elapsed ≤ 184 := by omega

--@ 20358 | 小企业贷款逐笔过关但合计超额的完整区间，消极不动产目的另禁 | 同一借款人仅有两笔，均同目的
theorem passiveCapital (first next : Nat) (passive : Bool) :
    (first ≤ 500000 ∧ next ≤ 500000 ∧ ¬passive ∧ ¬(first + next ≤ 500000 ∧ ¬passive)) ↔
    ¬passive ∧ first ≤ 500000 ∧ 500000 - first < next ∧ next ≤ 500000 := by grind

--@ 20359 20367 | 两个MBDC代理合同均先给补正机会再最终审查，第二项目另有终止前九十日建议 | 两次不满意确定，按各条明确文字比较，不将首条未定期间解释为立即终止授权
theorem transferPeriod (remedy final report : Bool) (lead : Nat) :
    (remedy ∧ final ∧ report ∧ ¬(remedy ∧ final ∧ report ∧ lead ≥ 90)) ↔
    remedy ∧ final ∧ report ∧ lead < 90 := by grind

--@ 20360 | 从州机构或州管理局任一接受经济发展资金均入签署标准声明的文字范围 | 涉华经营，含非暴力政治活动反歧视努力，限文本，不判联邦先占
theorem codeStatement (agency authority signed : Bool) :
    ((agency ∨ authority) ∧ ¬signed ∧ ¬(agency ∧ authority)) ↔
    agency ≠ authority ∧ ¬signed := by grind

--@ 20362 20381 | 区域规划咨询委员会可不循公务员任命，普通必要雇员另有拨款和公务员门 | 委员合格无薪，可报销，普通雇员无另法
theorem civilianAdvice (citizen funds classified : Bool) :
    (citizen ∧ ¬(funds ∧ classified)) ↔
    citizen ∧ (¬funds ∨ ¬classified) := by grind

--@ 20363 | 不可预期环境成本导致不能履约，只有机构认定资源足且项目仍可行才排除本项违约 | 仅定义，未推定实际损失
theorem environmentalDefault (unexpected failure adequate viable : Bool) :
    (unexpected ∧ failure ∧ ¬(adequate ∧ viable) ∧ adequate) ↔
    unexpected ∧ failure ∧ adequate ∧ ¬viable := by grind

--@ 20364 20365 | 就业培训优先识别的贫困区中，都会人口恰二十五万使两条人口路径均落空，但不排除劳工部长指定 | 有拨款，分别满足贫困地区和贫困普查区非人口要件，非断言丧失受训权
theorem povertyGap (pop : Nat) (labor : Bool) :
    ¬ (labor ∨ 250000 < pop ∨ pop < 250000) ↔ pop = 250000 ∧ ¬labor := by grind

--@ 20366 | 商业设施初证一年、连续逐年续一次时至多九次 | 限有效认证累计十年，资格另审
theorem districtRenewals (prior next : Nat) :
    1 + prior + next ≤ 10 ↔ prior ≤ 9 ∧ next ≤ 9 - prior := by omega

def ruralTown (density pop : Nat) := density < 500 ∨ pop < 7000
--@ 20369 20372 20373 | 两镇均通过公路援助人口门，但未同时通过乡村联合申请资格，当且仅当一镇恰七千且不稀疏 | 同一最近十年普查，均属镇，单一共同服务项目；仅看人口和密度，非拨款保证
theorem twoTowns (p q d e : Nat) (h : p ≤ 7000 ∧ q ≤ 7000) :
    ¬ (ruralTown d p ∧ ruralTown e q) ↔
    (p = 7000 ∧ 500 ≤ d) ∨ (q = 7000 ∧ 500 ≤ e) := by unfold ruralTown;omega

--@ 20369 | 联合项目总额二百万内不保证单镇不超百万 | 两个合格镇，分配单位美元
theorem townAllocation (a b : Nat) (h : a+b = 2000000) :
    (a ≤ 1000000 ∧ b ≤ 1000000) ↔ a = b := by omega

--@ 20371 | 中低收入普查区门槛可重叠，家庭收入比例严格介于81与95之间且贫困率达20%同时符合两项 | 固定两个收入基准相同，只核收入两定义，不解释低超市可及或连接词对资格的效力，整数百分比
theorem censusOverlap (income poverty : Nat) :
    ((20 ≤ poverty ∨ income ≤ 80) ∧ 81 < income ∧ income < 95) ↔
    82 ≤ income ∧ income ≤ 94 ∧ poverty ≥ 20 := by omega

--@ 20374 | 八名商业代表按三行业各至少两名时单一行业至多四席，且达四须另两恰二 | 行业互斥穷尽，三地区另需代表，可与行业席重合
theorem advisorySlots (banks investments insurers : Nat)
    (h : banks + investments + insurers = 8 ∧ 2 ≤ banks ∧ 2 ≤ investments ∧ 2 ≤ insurers) :
    banks ≤ 4 ∧ (banks = 4 ↔ investments = 2 ∧ insurers = 2) := by omega

--@ 20375 | 住宿登记既有申请又获证才进列明范围，实施规章听证和小企业影响陈述均须要求 | c.64G经营者，门牌或税务资料公开另违限制
theorem lodging (applied issued hearing impact number taxDisclosure : Bool) :
    (applied ∧ issued ∧ hearing ∧ impact ∧ ¬(¬number ∧ ¬taxDisclosure)) ↔
    applied ∧ issued ∧ hearing ∧ impact ∧ (number ∨ taxDisclosure) := by grind

--@ 20376 | 微企收入线可高于净利硬限，误将两者均定二十五万会漏选的充要条件 | 主营业地在州内，整美元非负利润，全职人数
theorem microFirm (workers profit revenue cap : Nat) :
    (workers ≤ 10 ∧ profit ≤ 250000 ∧ revenue ≤ cap ∧ ¬(revenue ≤ 250000)) ↔
    workers ≤ 10 ∧ profit ≤ 250000 ∧ 250001 ≤ revenue ∧ revenue ≤ cap := by omega

--@ 20378 | 数据中心完整申请同日递交收悉，沉默满六十日视批准，此后另限十四日书面证明 | §70(d)，固定无批驳、合格，证明超期不撤销视批
theorem silentCertificate (day : Nat) (h : day ≥ 60) :
    (day - 60 ≤ 14) ↔ day ≤ 74 := by omega

--@ 20308 20380 | 私赠由主任受托保管，不能代替其他州机构对40D任务的信息协助 | 已收赠且已按特别任务请求协助
theorem fiduciaryHelp (custody data support : Bool) :
    (custody ∧ ¬(data ∧ support)) ↔
    (custody ∧ ¬data) ∨ (custody ∧ ¬support) := by grind


--@ 20331 | 中选后故意不实须永久终止且三十日内退还全款，善意缺陷获机会后逾期未治亦终止，未自动落入故意返还款 | 仅两种互斥分类，已过补正期，good指善意缺陷，返还金额限已授总额
theorem eventRemedy (good deliberate cured : Bool) (paid returned elapsed : Nat)
    (exclusive : ¬(good ∧ deliberate)) (limit : returned ≤ paid) :
    let endGrant := deliberate ∨ (good ∧ ¬cured)
    let breach := deliberate ∧ ¬(returned = paid ∧ elapsed ≤ 30)
    endGrant ∧ ¬breach ↔
      (good ∧ ¬cured) ∨ (deliberate ∧ paid ≤ returned ∧ elapsed ≤ 30) := by grind

--@ 20370 | 创意经济网络有捐赠余额时仅记支出不满足年报同时交代受托款要求 | 初无余额、单一款项，只比较收支金额
theorem giftAccounting (gift spend : Nat) (h : spend ≤ gift) :
    gift ≠ spend ↔ 0 < gift - spend := by omega

-- Chapters 23D, 23E and 23H.
--@ 20411 20412 | 员工股认定按同类别归并配偶子女父母份额，越过15%即使本人未超也要剔除本人股 | 直接购股作为周转金贷款标的，2025年8月5日起基金在发展融资局；单一类别百分数，无ESOP，未计其他人影响
theorem familyHolding (own spouse child parent : Nat) (h : 0 < own) :
    (own ≤ 15 ∧ (if 15 < own + spouse + child + parent then 0 else own) < own) ↔
    own ≤ 15 ∧ 15 - own < spouse + child + parent := by split <;> omega

--@ 20411 | 合作合伙的最少人数和比例要求可合并为二者较大值 | 伙伴自有自控一人一票，员工不含伙伴
theorem cooperativeFirm (partners employees : Nat) :
    (partners ≥ 3 ∧ employees ≤ partners) ↔ max 3 employees ≤ partners := by omega

--@ 20413 20414 20420 | 中心宣教与项目培训不替代获资助地区劳资委员会自己的教育及外联 | §17和18分别按中心和项目记责，§22有竞争授予
theorem areaOutreach (center training grant educate outreach : Bool) :
    (center ∧ training ∧ ¬(grant → educate ∧ outreach)) ↔
    center ∧ training ∧ grant ∧ (¬educate ∨ ¬outreach) := by grind

--@ 20415 20419 | 州机构启动项目过半雇员不适用150E且计划双方承诺，仍按有无谈判代表分别核同意 | 配套和目的齐备，代表分支含书面同意和参与；无代表须雇主书面同意
theorem representedAgency (staff covered : Nat) (h : covered ≤ staff)
    (union consent employer : Bool) :
    (staff < 2*(staff-covered) ∧ (if union then consent else employer)) ↔
    2*covered < staff ∧ ((union ∧ consent) ∨ (¬union ∧ employer)) := by split <;> grind

--@ 20421 | 参加与拒绝参加均保护，惩处因参与选择而起时反转该选择不改变禁令 | 固定同一因果条件，其余处分事由不评
theorem retaliation (chose cause action : Bool) :
    (action ∧ ((chose ∧ cause) ∨ (¬chose ∧ cause))) ↔ cause ∧ action := by grind

--@ 20417 20422 20423 | 教育资助即使配套获豁免仍限每笔二十万，批准即需双通知 | 依§2规章、其他申请条件满足；配套不足时须定向就业显增、批准的实物价值及实际行使豁免
theorem trainingGrant (amount support : Nat) (waived jobs value notifiedA notifiedB : Bool) (h : support < amount) :
    (amount ≤ 200000 ∧ (amount ≤ support ∨ (waived ∧ jobs ∧ value)) ∧ ¬(notifiedA ∧ notifiedB)) ↔
    amount ≤ 200000 ∧ waived ∧ jobs ∧ value ∧ (¬notifiedA ∨ ¬notifiedB) := by grind

--@ 20425 20426 20427 | 持家者转业服务据咨询意见至少五中心，年度人数逐中心不能只报总数 | 各中心各一行，议会两书记和咨询委员会另收副本，咨询含经费
theorem homemaker (centers rows : Nat) (advised : Bool) :
    (advised ∧ 5 ≤ centers ∧ rows = centers) ↔
    advised ∧ rows ≥ 5 ∧ rows = centers := by grind

--@ 20428 20417 | 工业服务项目共同监督不代替两秘书聘用，至少保留一个融资申请审查岗位 | 已有拨款，经基金会按其权利批准，岗位未复用
theorem financeStaff (hires review : Nat) (h : review ≤ hires) :
    (review ≥ 1 ∧ hires - review ≥ 1) ↔ 1 ≤ review ∧ review < hires := by omega

--@ 20429 | 制造网络五家、单网至多15%且配套至少等额，其中实物至多四分之三，现金至少为州资四分之一 | 各企业满足竞争交易要求，实物按核定金额，固定符合其他条件
theorem networkCash (firms total grant cash kind : Nat)
    (h : firms ≥ 5 ∧ 100*grant ≤ 15*total ∧ grant ≤ cash + kind ∧ 4*kind ≤ 3*(cash+kind)) :
    4*grant ≤ 3*total ∧ grant ≤ 4*cash ∧ 5 ≤ firms := by omega

--@ 20430 20431 | 全年无审计需要的判断不免九十天年报与少数族裔及困难群体人数披露 | 仅项目统计，不公开个人资料
theorem auditNeed (lag : Nat) (minority disadvantaged need audit : Bool) (h : ¬audit) :
    (lag ≤ 90 ∧ minority ∧ disadvantaged ∧ (need → audit)) ↔
    lag ≤ 90 ∧ minority ∧ disadvantaged ∧ ¬need := by grind

--@ 20433 20434 20435 | 危困私企请求引入新业主，外聘咨询另需无力支付且公方不能及时优质提供，优先买方不只员工 | 固定面临关厂并在协助，通知和同等协助另核
theorem rescue (poor timely quality employee resident : Bool) :
    (poor ∧ ¬(timely ∧ quality) ∧ (employee ∨ resident) ∧ ¬employee) ↔
    poor ∧ (¬timely ∨ ¬quality) ∧ resident ∧ ¬employee := by grind

--@ 20436 | 混合记录按保护内容范围排除，非秘密部分不因同一文件自动排除 | 申请企业经营或竞争信息，商业财务或秘密两类已合并标注，公众获取另法再审
theorem mixedRecord (whole sensitive : Nat) (h : sensitive ≤ whole) :
    (sensitive > 0 ∧ whole - sensitive > 0) ↔ 0 < sensitive ∧ sensitive < whole := by omega

--@ 20438 20446 20445 | 部门主任全职负责编制预算；咨询会另提预算意见需七票，不能藉此承担个案裁决 | 常规时段外业另核，程序称谓按条文保存
theorem budgetOpinion (votes : Nat) (outside prepared : Bool) :
    (¬outside ∧ prepared ∧ ¬(7 ≤ votes)) ↔ ¬outside ∧ prepared ∧ votes ≤ 6 := by grind

--@ 20439 20440 | 劳赔基金案件由法务调查并处理，不等于可对欺诈资料省略三十日期限或专批 | 有权请求涵盖的保险人资料，另批期限为已获准实际迟延
theorem fraudInquiry (days : Nat) (legal extension : Bool) :
    (legal ∧ ¬(days ≤ 30 ∨ extension)) ↔ legal ∧ ¬extension ∧ 31 ≤ days := by grind

--@ 20442 | 四个常设区办各至少一名管理级主管，合共仅四个岗位时须各一 | 不计其他职员，以岗位数而非人员数
theorem officePosts (a b c d : Nat) (all : a+b+c+d = 4) :
    (1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c ∧ 1 ≤ d) ↔ a = 1 ∧ b = 1 ∧ c = 1 ∧ d = 1 := by omega

--@ 20444 20445 | 咨询会七票可另提预算，仍须劳工秘书批准聘员并从专款开支 | 仅必要人员
theorem councilStaff (votes : Nat) (approved fund : Bool) :
    (votes ≥ 7 ∧ ¬(approved ∧ fund)) ↔
    6 < votes ∧ (approved = false ∨ fund = false) := by grind

--@ 20447 20450 | 争议解决主管须有两年经历及三项能力，任命不能补足缺项 | 高级法官，固定两年已足，写作能力可用多种证据
theorem seniorJudge (years : Nat) (law management writing appointed : Bool) :
    (2 ≤ years ∧ appointed ∧ ¬(law ∧ management ∧ writing)) ↔
    2 ≤ years ∧ appointed ∧ (¬law ∨ ¬management ∨ ¬writing) := by grind

--@ 20448 20449 | 两党分尽席位时工伤委员会二十一席可十一比十，复审六席须各三 | 仅党籍上限，任期六年和任职资质另核，非要求两党制
theorem accidentBoards (a b c d : Nat) (h : a+b = 21 ∧ c+d = 6) :
    (a ≤ 11 ∧ b ≤ 11 ∧ c ≤ 3 ∧ d ≤ 3) ↔
    (a = 11 ∨ a = 10) ∧ c = 3 ∧ d = 3 := by omega

--@ 20451 20452 | 州长均须行政委员会同意，工作量召回前委员另需请求，现任免职另需调查事由 | 分属不同人员，免职仍属裁量，程序前提另齐
theorem recallAndRemoval (council load request investigated grounds : Bool) :
    (council ∧ load ∧ request ∧ ¬(council ∧ investigated ∧ grounds)) ↔
    council ∧ load ∧ request ∧ (¬investigated ∨ ¬grounds) := by grind

--@ 20453 | 提名评量第三项有学位或四年以上写作主责经历，双重要求恰误排仅中一项者 | 仅考量因素，不等于应任职
theorem writingFactor (degree : Bool) (years : Nat) :
    ((degree ∨ 4 ≤ years) ∧ ¬(degree ∧ 4 ≤ years)) ↔
    (degree ∧ years ≤ 3) ∨ (¬degree ∧ years > 3) := by grind

--@ 20508 20516 | 劳动力委员会在部门内但不受管辖，任命委员任期不超两年，主席须工商代表 | 主席为州长选择且本为任命委员
theorem workforceChair (termMonths : Nat) (business selected : Bool) :
    (termMonths ≤ 24 ∧ selected ∧ ¬(business ∧ selected)) ↔
    termMonths ≤ 24 ∧ selected ∧ ¬business := by grind

--@ 20509 20510 | 历史绩效标准用入项前十二个月与结项一年后两端，专项工作组另有五十万元动用上限 | 不将2004设标期限当新期限，两个制度各自审查
theorem performanceWindow (pre post cost : Nat) :
    (pre = 12 ∧ post = 12 ∧ cost ≤ 500000) ↔ pre + post = 24 ∧ pre = post ∧ cost ≤ 500000 := by omega

--@ 20515 | 就业服务资料另用可走秘书政策且不妨害不抵触，或依法另准另需 | 涉残障安置在内，限定其他用途，不扩大到无授权披露
theorem placementData (policy impede inconsistent law : Bool) :
    (((policy ∧ ¬impede ∧ ¬inconsistent) ∨ law) ∧ impede) ↔ law ∧ impede := by grind

--@ 20517 20519 | 医护就业共同计划每笔不超二十万且须雇主与合格合作方，资格外还需招募筛查 | 三类之一加雇主读法，拨款充足，课改、时限和目标满足
theorem healthGrant (amount : Nat) (ngo union college employer screen : Bool) :
    (amount ≤ 200000 ∧ (ngo ∨ union ∨ college) ∧ employer ∧ ¬screen) ↔
    amount ≤ 200000 ∧ employer ∧ ¬screen ∧ ¬(¬ngo ∧ ¬union ∧ ¬college) := by grind


-- Chapter 23G.
--@ 20456 20457 20458 | 海产加工隔离基金普通贷款不超二十万，为保全原贷经另认定可追加至原额，两笔合计四十万须双达上界 | 同一企业同一原贷，申请齐备，经济刺激、行业及公益认定均具备，不代表必须发放
theorem seafoodFollowup (first next : Nat) (essential : Bool)
    (h : first ≤ 200000 ∧ (next = 0 ∨ (essential ∧ next ≤ first))) :
    first + next ≤ 400000 ∧ (first + next = 400000 ↔ essential ∧ first = 200000 ∧ next = first) := by grind

--@ 20459 20461 | 联邦余地竞标和重建批准各有一年门，公告和取得并非同一起点 | 对当地竞争且无防他人取得必要，一年未延长，无地方预准，按满月
theorem federalLand (notice acquisition now : Nat) (h : notice ≤ acquisition ∧ acquisition ≤ now) :
    (12 ≤ now - notice ∧ ¬(12 ≤ now - acquisition)) ↔
    notice + 12 ≤ now ∧ now < acquisition + 12 := by omega

--@ 20460 20459 | 波士顿海军船厂交割规则中Charlestown特定地块可只转部分给重建局，不以全部联邦权益转融资局为前提 | 两规则分列要件，特例边界与Suffolk登记已核，不视为对特定产权的结论
theorem harborDeed (recorded authority agency allRights : Bool) :
    (recorded ∧ (authority ∨ agency) ∧ ¬(recorded ∧ agency ∧ allRights)) ↔
    recorded ∧ ((authority ∧ ¬agency) ∨ (agency ∧ ¬allRights)) := by grind

--@ 20461 20465 | 依§16取得的孵化土地可重新分块处置，仍须获批方案和条款相符 | 方案听证后批准，非州剩余地，主管已认为条件适宜
theorem reparcel (hearing plan conform same : Bool) :
    (hearing ∧ plan ∧ conform ∧ ¬(same ∧ hearing ∧ plan ∧ conform)) ↔
    ¬same ∧ hearing ∧ plan ∧ conform := by grind

--@ 20463 | 北岸社区学院经高教委员会批准借款，卫生教育设施局以外来源亦可但须获授权 | 仅一笔，资金来源不重叠
theorem northShore (amount : Nat) (board named other : Bool) :
    (board ∧ amount ≤ 12000000 ∧ (named ∨ other) ∧ ¬named) ↔
    board ∧ other ∧ ¬named ∧ amount < 12000001 := by grind

--@ 20464 | Dennis特定地块征收目的兼具濒危栖地与开放空间，原水井保护用途不能替代其一 | 按所指1996命令部分土地和部门图示，第79章程序另核；仅判明列合并目的
theorem habitatPurpose (water habitat space : Bool) :
    (water ∧ (habitat ∨ space) ∧ ¬(habitat ∧ space)) ↔ water ∧ habitat ≠ space := by grind

--@ 20466 20482 | 指定旧抵押本息扣行政费后入土地银行基金，年度收支详报不能把毛额等同净额 | 本金利息行政费同口径，未计转储等其他来源
theorem mortgageNet (principal interest fee : Nat) (h : fee ≤ principal + interest) :
    (principal + interest - fee = principal) ↔ fee = interest := by omega

--@ 20467 20476 | 既有州债及合同援助责任保留，一般新合同每财年六百万、十二年平支总额上限七千二百万 | 前机构一般债务与旧责任另列，排除Devens专项八千万本金项
theorem annualAssistance (year prior : Nat) :
    (12*year + prior ≤ 72000000 + prior) ↔ year ≤ 6000000 := by omega

--@ 20468 20481 | §3(29)交易的可负担住房路径四分之一门取整上界 | 按单位计，完整申请、其他认定合格，不对其他公益路径推及
theorem affordableUnits (total accessible : Nat) :
    (25*total ≤ 100*accessible) ↔ (total+3)/4 ≤ accessible := by omega

--@ 20469 | 十五人治理会出席八至十五人，仅八票可覆盖所有法定出席人数的过半门 | 正常召集，指最小统一保证票数
theorem allQuorums (votes : Nat) :
    (∀ present : Nat, 8 ≤ present → present ≤ 15 → 2 * votes > present) ↔ 8 ≤ votes := by
  constructor
  · intro h
    have := h 15 (by decide) (by decide)
    omega
  · intros;omega

--@ 20470 20471 | 孵化园资助的距离门与专业经理或管理合同替代门合取 | 距最近已批准园整英里且不恰25，需求分析和管理能力已证，合规合同
theorem incubator (distance : Nat) (manager contract : Bool) (h : distance ≠ 25) :
    (¬(distance ≤ 25) ∧ (manager ∨ contract) ∧ ¬manager) ↔
    25 ≤ distance ∧ contract ∧ ¬manager := by grind

--@ 20472 | 新创企业仅有清晰概念未做原型仍可满足这项证据门，但不能免州内就业与融资必要认定 | 可商用前景与用途已定，非一般承租权
theorem ideaStage (idea prototype jobs necessary : Bool) :
    ((idea ∨ prototype) ∧ jobs ∧ necessary ∧ ¬prototype) ↔
    idea ∧ ¬prototype ∧ jobs ∧ necessary := by grind

--@ 20474 20475 | 分别核四千万借款与一亿七千万州债，后者未用空间不得直接填前者超限 | 两项各自法定目的，按各条累计独立测算，非断言可叠加融资
theorem distinctFinancing (borrow bond : Nat) (h : bond ≤ 170000000) :
    (borrow + bond ≤ 210000000 ∧ ¬(borrow ≤ 40000000)) ↔
    40000000 < borrow ∧ borrow - 40000000 ≤ 170000000 - bond := by omega

--@ 20477 | 联邦创新奖配套取十五个百分点与两万较低值，关联公司合计六万容纳三笔满额 | 有资金与竞争授予，单项基数为20倍，三项同额
theorem matchingResearch (units : Nat) :
    let award := min 20000 (3*units)
    3*award ≤ 60000 ∧ (3*award = 60000 ↔ 6667 ≤ units) := by omega

--@ 20479 | 覆盖再融资时应剔除原债，不剔除会虚报超三亿的区间 | 所有债额属本节，上限按未偿本金
theorem refunding (prior refinance issue : Nat) (h : refinance ≤ prior) :
    (prior - refinance + issue ≤ 300000000 ∧ prior + issue > 300000000) ↔
    300000000 < prior + issue ∧ prior + issue ≤ 300000000 + refinance := by omega

--@ 20480 | 场地补助可酌准实物计申请额两成，近环境正义人口的优先不能克服21J排除 | 以第五为单位，主体公共利益等其他合格，排除仅适用贷款的配套豁免
theorem cleanupGrant (unit cash kind : Nat) (approved alternative nearby : Bool) :
    (nearby ∧ ¬alternative ∧ cash + (if approved then kind else 0) = unit ∧ cash < unit) ↔
    nearby ∧ ¬alternative ∧ approved ∧ cash + kind = unit ∧ 0 < kind := by split <;> grind

--@ 20481 20483 | 本机构公布收费表先听证且类似项目不以机构大小差别收费，外部费率监管排除不免自身程序 | 限§3(16)收费表，类似项目相似收费作外部判断
theorem schedule (hearings : Nat) (similar similarFee : Bool) :
    ¬(1 ≤ hearings ∧ (similar → similarFee)) ↔
    hearings = 0 ∨ (similar ∧ ¬similarFee) := by grind

--@ 20484 | 机构判债拒付可请求法院指示支付，不能据此扣押，员工侵权免责只覆盖未为且未直接授权 | 无外法例外、管辖及其他条件具备，免责例外不等于必担责
theorem judgment (refusal committed directed : Bool) :
    (refusal ∧ ¬(¬committed ∧ ¬directed)) ↔
    refusal ∧ (committed ∨ directed) := by grind

--@ 20485 | 出售和出租普通取得土地均不能一概沿用机构免税，121A等特别规则另走 | 仅判普通课税保留文字，非实征
theorem propertyTax (sold leased special : Bool) :
    ((sold ∨ leased) ∧ ¬special ∧ ¬sold) ↔ leased ∧ ¬special ∧ ¬sold := by grind

--@ 20455 20486 20497 20357 | 机构年报财年后九十天与§56汇总报告十二月底并行，不因审计长未要求当年审计免除 | 固定六月底财年，秘书与机构按各自职责计，机关另遵守6A
theorem reportPair (agency secretary : Nat) (audited : Bool) :
    (agency ≤ 90 ∧ secretary ≤ 184 ∧ ¬(agency ≤ 90 ∧ secretary ≤ 184 ∧ audited)) ↔
    ¬audited ∧ agency ≤ 90 ∧ secretary ≤ 184 := by grind

--@ 20487 21733 21734 | 机构设计与施工的百分之十面积限制与7C两阶段数值边界一致，均以对应前期文件为基 | 仅各自适用的平行比较，非推定同案重复约束；写证及其他偏差另核
theorem twoPhases (area design build : Nat) :
    (areaOK area design ∧ areaOK area build) ↔
    9*area ≤ 10*min design build ∧ 10*max design build ≤ 11*area := by unfold areaOK;omega

--@ 20488 20490 | 机构终止时土地归州由财政行政机关控制，档案设备转秘书，分别无需另行动作 | 相应土地权益已持有，材料在保管且涉公务，限定所述特定转移
theorem terminationAssets (ended land custody function : Bool) :
    ((ended ∧ land) ∧ ¬(ended ∧ custody ∧ function)) ↔
    ended ∧ land ∧ (¬custody ∨ ¬function) := by grind

--@ 20489 | 终止时土地银行余额先清其他应付款，不能把本章债券本息亦先扣 | 可足额支付，回归仅供一般基金偿债
theorem reversal (balance other bond : Nat) (h : other + bond ≤ balance) :
    balance - other - bond + bond = balance - other := by omega

--@ 20491 20493 | 终止前有效租约与未结程序继续，存在续租选择权不意味着必须行使 | 均属职权事项，秘书接续，按可选择不续的文字
theorem survival (lease pending option exercised : Bool) :
    (lease ∧ pending ∧ option ∧ (exercised → option) ∧ ¬exercised) ↔
    lease ∧ option ∧ pending ∧ ¬exercised := by grind

--@ 20492 20494 | 孵化计划款须分账，不能直接把其他受限基金收益归入其中 | 固定存在相反信托约定时不可依收益默认授权，入账须另具可用来源
theorem separateFunds (segregated other contrary : Bool) :
    (segregated ∧ (other ∨ ¬contrary) ∧ contrary) ↔
    segregated ∧ other ∧ contrary := by grind

--@ 20495 20496 | 市有文化设施显著历史建筑满125年不受五万平方英尺下限，仍需审委会推荐才可考虑 | 限文化使用过半、其他合格市有设施，已获文化理事会推荐
theorem historic (size age : Nat) (significant committee : Bool) :
    ((50000 ≤ size ∨ (125 ≤ age ∧ significant)) ∧ committee ∧ size < 50000) ↔
    size ≤ 49999 ∧ age ≥ 125 ∧ significant ∧ committee := by grind

--@ 20498 20500 20306 | 先进制造与码头计划均咨询经济秘书，制造计划还须咨询制造协作体 | 仅比较条文点名的设计实施咨询，码头可另协调其他机关
theorem jointConsult (secretary collaborative : Bool) :
    (secretary ∧ ¬(secretary ∧ collaborative)) ↔ secretary = true ∧ collaborative = false := by grind

--@ 20499 | 原始资本技术援助至多两成，业主获工作空间补助另至少同额配套 | 两笔分项核验，非贷款
theorem gateway (capital tech grant owner : Nat) :
    (5*tech ≤ capital ∧ grant ≤ owner) ↔ tech ≤ capital/5 ∧ owner - grant + grant = owner := by omega

--@ 20501 | 即使可获融资，条款阻断成功也可达书面必要门 | 书面认定，其他公益要求另核
theorem necessity (written available defeats : Bool) :
    (written ∧ (¬available ∨ defeats) ∧ available) ↔ written ∧ available ∧ defeats := by grind

--@ 20502 20411 | 员工持股改造五年内才进所列转型项目定义，不把项目本身计入已员工所有企业一成融资目标 | 非新设，达标时间单位年，目标是努力方向
theorem transitionTarget (years total actual proposed : Nat) :
    (years ≤ 5 ∧ 10*actual < total ∧ total ≤ 10*(actual + proposed)) ↔
    years ≤ 5 ∧ 0 < total - 10*actual ∧ total - 10*actual ≤ 10*proposed := by omega

--@ 20503 20507 | 工业设施和机器分别三十与十五年保险期限，超出设备门不自动享已保险贷款投资通道 | 非机器设施，固定其他认定和授权投资条件，排除其他承诺或再保险路径
theorem insuredTerm (years : Nat) :
    (years ≤ 30 ∧ ¬years ≤ 15) ↔ 16 ≤ years ∧ years ≤ 30 := by omega

--@ 20504 20505 | 出口担保默认至少三成储备与基金责任上限不同，足额储备不保证全额清偿 | 已拨已存款视为全储备，董事未调高，单笔最大损失假设全额，非州担保
theorem exportReserve (credit fund : Nat) :
    (3*credit ≤ 10*fund ∧ fund < credit) ↔
    (3*credit+9)/10 ≤ fund ∧ fund + 1 ≤ credit := by omega

--@ 20506 | 40D第12条原则排除内又保留第2款a至k认定，不能一概视作不适用 | 仅§8(a)工业融资，字母从一编号
theorem retainedFindings (sub index : Nat) :
    ¬(sub = 2 ∧ 1 ≤ index ∧ index ≤ 11) ↔ sub ≠ 2 ∨ index = 0 ∨ index ≥ 12 := by omega


--@ 20456 20457 20458 | 两次贷款分别记独立海产账户，保护追加原贷必要性不能代替最初申请三项认定 | 基金额足，均在数值限度，假设审批人同意
theorem fishFund (separate stimulus industry purpose protection : Bool) :
    ((separate ∧ stimulus ∧ industry ∧ purpose) ∧
     ¬(separate ∧ stimulus ∧ industry ∧ purpose ∧ protection)) ↔
    separate ∧ purpose ∧ industry ∧ stimulus ∧ ¬protection := by grind

-- Chapters 23I and 23J.
--@ 20522 | 五区各一现有合格机构，若波士顿区漏选，其他四区各一仍差一席 | 完成咨询，按地区指派数非独立法人
theorem fiveRegions (west central north south boston : Nat)
    (h : west = 1 ∧ central = 1 ∧ north = 1 ∧ south = 1) :
    west + central + north + south + boston = 5 ↔ boston = 1 := by omega

--@ 20524 | 为数据库专门提交资料即使豁免公开，闭门讨论仍须记载目的、不得投票或办无关事务 | 限法定闭门程序，不推定对其他资料豁免
theorem closedData (database recorded unrelated vote : Bool) :
    (database ∧ ¬(recorded ∧ ¬unrelated ∧ ¬vote)) ↔
    database ∧ (vote ∨ unrelated ∨ ¬recorded) := by grind

--@ 20526 20549 | 两中心财务报告转送截止不同，八月十五之后仍在年内会只赶上生命科学报告 | 书记转送，八月一日起含首日为1，对应十二月三十一日为153
theorem centerCalendar (day : Nat) :
    (day ≤ 153 ∧ ¬(day ≤ 15)) ↔ day ≥ 16 ∧ day ≤ 153 := by omega

--@ 20527 20540 | 审计长要求时生命科学中心一般账册与清洁能源中心及董事会的基金支出投资账册范围不同 | 相同资料类型平行比较，只测试明列范围
theorem auditScope (need boardOnly spending investing : Bool) :
    (need ∧ boardOnly ∧ (spending ∨ investing) ∧ ¬(need ∧ ¬boardOnly)) ↔
    need ∧ boardOnly ∧ ¬(¬spending ∧ ¬investing) := by grind

--@ 20528 | 初任与计划生效日在册人员同有九十日书面选择，但十年可计年资令后一路失效 | 初任属(i)且另满足资格，在册仅按(ii)，不套用稍后方获资格的(iii)，起算分别任命和计划生效
theorem optionalRetirement (lag years : Nat) (written : Bool) :
    ((written ∧ lag ≤ 90) ∧ ¬(written ∧ lag ≤ 90 ∧ years < 10)) ↔
    written ∧ lag ≤ 90 ∧ years ≥ 10 := by grind

--@ 20529 20541 20357 | 生命科学与清洁能源中心均受§56协调，漏任一中心就不能完成两家已报数据的年末汇总 | 各有一份按6A提交的适用数据，核秘书而非中心的汇总职责
theorem aggregateData (life energy : Nat) (h : life > 0 ∧ energy > 0) :
    max life energy < life + energy := by omega

--@ 20530 20535 20533 | 生命科学投资每企业至多二十五万且至少取得百分之三，三税年认证按授予年为首 | 未撤销未续，其他条件及董事过半已齐，整百分比
theorem seedEquity (elapsed amount share : Nat) :
    (elapsed < 3 ∧ amount ≤ 250000 ∧ share ≥ 3) ↔
    elapsed ≤ 2 ∧ amount < 250001 ∧ 2 < share := by omega

--@ 20532 20534 | 私立大学补助需重大公共利益且私人利益至多附带，基金行政费不超过授权年额15%另算 | 仅两道必要门，已满足其他地域等要求
theorem universityBenefit (auth overhead : Nat) (publicGain incidental : Bool) :
    (publicGain ∧ incidental ∧ 100*overhead ≤ 15*auth) ↔
    publicGain ∧ incidental ∧ overhead ≤ (3*auth)/20 := by grind

--@ 20536 | 生活费补助每次以五千为步长、每人每年一万五，年内三笔非零只能各一档 | 合格研究生等且逐笔多数批准
theorem livingExpense (a b c : Nat) (h : 0 < a ∧ 0 < b ∧ 0 < c) :
    (5000*a + 5000*b + 5000*c ≤ 15000) ↔ a = 1 ∧ b = 1 ∧ c = 1 := by omega

--@ 20542 | 气候技术公平计划按环境正义社区或低收入社区居住任一进入对象范围，兼具不是必要 | 只看居民分支，非保证获奖
theorem communityRoute (ej low worker : Bool) :
    ((ej ∨ low ∨ worker) ∧ ¬((ej ∧ low) ∨ worker)) ↔ ej ≠ low ∧ ¬worker := by grind

--@ 20544 20547 | 气候技术投资专款允许普通必要管理开支，不使氢能研究所五年每年两百万可选授权转为强制 | 两项独立测算，不主张研究所必从该基金支付，按等额选择
theorem hydrogen (annual administrative balance : Nat) :
    (annual ≤ 2000000 ∧ administrative ≤ balance) ↔
    5*annual ≤ 10000000 ∧ balance - administrative + administrative = balance := by omega

--@ 20545 20553 20533 | 气候技术与海风各五税年相对于生命科学三税年多出第四第五年，年度授权限额不同 | 2024起同税年授予，未撤销续期，各自年度完整口径，固定四千万内
theorem threeIndustries (elapsed volume : Nat) (h : volume ≤ 40000000) :
    ((elapsed < 5 ∧ volume ≤ 35000000) ∧ ¬(elapsed < 5 ∧ volume ≤ 30000000) ∧
      ¬(elapsed < 3 ∧ volume ≤ 40000000)) ↔
    3 ≤ elapsed ∧ elapsed ≤ 4 ∧ 30000000 < volume ∧ volume ≤ 35000000 := by grind

--@ 20550 | 州有地产计划研究完成后一百天，建成设施仍须开放州和地方训练用途 | 假定设施确在州有地，发展计划和后续使用分开
theorem trainingAccess (days : Nat) (state town : Bool) :
    (days ≤ 100 ∧ ¬(state ∧ town)) ↔ days < 101 ∧ (state = false ∨ town = false) := by grind

--@ 20551 20552 | 气候种子资助可及研究者，绿色就业首句对象为法列学校；脱离任何学校的个人不可等同 | 只看受助类别，职业学校按设立条或项目要求，非次句配套计划
theorem greenApplicant (research publicHE townHE vocational equivalentSchool : Bool) :
    (research ∧ ¬(publicHE ∨ townHE ∨ vocational ∨ equivalentSchool)) ↔
    research ∧ ¬publicHE ∧ ¬townHE ∧ ¬vocational ∧ ¬equivalentSchool := by grind

--@ 20554 | 水电升级年度三百万专项排除抽蓄，建成日严格早于1997年12月31日 | 州内合格升级项目，日期编码YYYYMMDD
theorem hydroUpgrade (built annual : Nat) (pumped : Bool) :
    (built < 19971231 ∧ ¬pumped ∧ annual ≤ 3000000) ↔
    built ≤ 19971230 ∧ pumped = false ∧ annual < 3000001 := by grind

--@ 20555 20553 | 海风公司未获§8A认证不一概排除信托资助，但超五百万须认证 | 不含组织类别，多数批准、预期经济利益等另齐
theorem windCompany (amount : Nat) (cert : Bool) :
    (¬cert ∧ (¬cert → amount ≤ 5000000)) ↔ ¬cert ∧ amount ≤ 5000000 := by grind

-- Chapter 23L.
--@ 20627 20629 | 边界改动或筹资等实质变动须按原程序，100%登记所有面积同意分母去掉公共土地 | 非公面积正，公共方未计签署，其他申请材料完备
theorem publicAcres (land exempt signed : Nat) (boundary material : Bool)
    (h : 0 < exempt ∧ exempt < land) :
    ((boundary ∨ material) ∧ signed = land - exempt ∧ signed ≠ land) ↔
    signed + exempt = land ∧ (boundary ∨ material) := by grind

--@ 20630 | 受理起120天内听证、邮件及首次登报各提前14天，尚可排期当且仅当较晚通知不迟于第106天 | 邮寄日为通知日，连续两周报纸及受众均满足，整日
theorem zoneHearing (mail paper : Nat) :
    (∃ hearing : Nat, hearing ≤ 120 ∧ mail + 14 ≤ hearing ∧ paper + 14 ≤ hearing) ↔
    max mail paper ≤ 106 := by
  constructor
  · rintro ⟨h,hh⟩;omega
  · intro h;exact ⟨120,by omega⟩

--@ 20631 20632 | 基础设施评估与债券各有二十五年上限，同一起点但期限各自独立 | 不推断资金实际匹配，另行听证
theorem zoneMaturities (assessment bond : Nat) :
    (assessment ≤ 25 ∧ bond ≤ 25 ∧ assessment < bond) ↔ assessment < bond ∧ bond ≤ 25 := by omega

--@ 20633 20628 20525 20548 | 三章各自债券转让收益有免税文字，开发区内经营主体其他收入不会因此一概免税 | 仅隔离三项已确认的债券收益与区内其他独立应税项，不计算税率
theorem zoneExempt (life energy zone unrelated : Nat) :
    life + energy + zone < life + energy + zone + unrelated ↔ 0 < unrelated := by omega

--@ 20628 20634 | 地方债券选民追认要求不适用，代市镇发行仍须市镇管理机关批准与40Q前提 | 限本章机构代发，计划权责说明另齐
theorem substituteBonds (voters body statutory : Bool) :
    (body ∧ statutory ∧ ¬(body ∧ statutory ∧ voters)) ↔
    body ∧ statutory ∧ voters = false := by grind

--@ 20636 | 市镇按约代收三十日内拨付须连同利息，仅拨本金何时足额 | 含登记费，固定按期且完整转付本金
theorem collectedFees (days principal interest : Nat) :
    (days ≤ 30 ∧ principal = principal + interest) ↔ days ≤ 30 ∧ interest = 0 := by omega


-- Chapter 10. Each balance test concerns its own account.
def closingGate (initial spend later : Nat) := spend ≤ initial + later
def continuousGate (initial spend later : Nat) := spend ≤ initial ∧ closingGate initial spend later

--@ 18744 18749 18854 | 住房信托年末门与洪控基金全程门在年中短缺、后来足额时分流，车检基金另明许预期待收的负余额 | 分别代入同一现金流，2011年后且仅一次支出后一次入款，只比明列限制，不从沉默推定许可
theorem temporaryDeficit (initial spend later : Nat) :
    (closingGate initial spend later ∧ ¬continuousGate initial spend later) ↔
    0 < spend - initial ∧ spend - initial ≤ later := by
  unfold continuousGate closingGate;omega

--@ 18745 18802 | 社区优先基金一千六百万内仍需一致性认证，转衔示范基金按上季联邦增强款在本季第十工作日内转入 | 两项联邦配套分开，前者只测秘书直接支用，后者仅涉主惠失能慢病或老人
theorem healthTransfers (use prior transfer day : Nat) (cert : Bool) :
    (use ≤ 16000000 ∧ cert ∧ transfer = prior ∧ day ≤ 10) ↔
    cert ∧ use < 16000001 ∧ day < 11 ∧ transfer ≤ prior ∧ prior ≤ transfer := by grind

--@ 18750 18751 | 生物多样性基金可接指定公共款与投资收益，不能据此转走自然遗产专款 | 指定款来源独立，§35D明确禁止转其他基金
theorem conservedWildlife (gift interest transfer : Nat) :
    gift + interest + transfer = gift + interest ↔ transfer = 0 := by omega

--@ 18752 18769 | 2025年七月旧港新基金改由保护休闲部门管，州立公园一般基金仍由能源环境秘书支用 | 只按条文管理角色判别，非替换一般公园制度
theorem harborManager (reform secretary department : Bool) :
    (secretary ∧ ¬(if reform then department else secretary)) ↔
    reform ∧ secretary ∧ ¬department := by split <;> grind

--@ 18753 18800 | 公共记录技术资助与宽带弥合差距分别不得任何时点赤字，合并余额法何时掩盖单项违规 | 前账户仅有指定惩罚性赔偿，后账户仅有指定拨款，分别一次合格支用
theorem digitalPooling (damages grant budget broadband : Nat) :
    (grant + broadband ≤ damages + budget ∧ ¬(grant ≤ damages ∧ broadband ≤ budget)) ↔
    (damages < grant ∧ broadband + (grant-damages) ≤ budget) ∨
    (budget < broadband ∧ grant + (broadband-budget) ≤ damages) := by omega

--@ 18754 18795 | 移植及HIV肝炎两项税收指定各留本基金，净总额不变也可发生错拨 | 只测单向从后者转前者，原本均合规，无其他款
theorem organDiversion (organ infection diverted : Nat) (h : diverted ≤ infection) :
    (organ + diverted + (infection-diverted) = organ + infection ∧ organ + diverted ≠ organ) ↔
    0 < diverted := by omega

--@ 18758 18785 18797 | 校舍层面改进款拨后即可分配，学生机会基金年末不回转仍须拨款，二十一世纪教育信托已有款免再拨 | 教育目的分别符合，初笔已入账，排除其他拨款授权，仅看拨款门
theorem schoolFunds (improvement opportunity deposited : Bool) :
    (improvement ∧ deposited ∧ ¬(opportunity ∧ deposited)) ↔
    deposited ∧ improvement ∧ ¬opportunity := by grind

--@ 18762 18765 | 弃船售价为原主保管两年后才归信托，海洋补偿中涉公共航行部分须专项，不能合并作普通可用款 | 两款独立，无原主请求，满月计，只算未归属或定向金额
theorem maritime (months sale navigation : Nat) :
    ((if months < 24 then sale else 0) + navigation = navigation) ↔
    months ≥ 24 ∨ sale = 0 := by split <;> omega

--@ 18766 18803 | 两项循环资金都计还贷及投资收益，长期护理资金另取指定72K民事追回款一半 | 各自偿还额和收益，追回额为偶数；非主张另一账户能收此项
theorem revolvingCredit (loanA interestA loanB interestB halfRecovery : Nat) :
    2*((loanA + interestA) + (loanB + interestB + halfRecovery)) =
    2*(loanA + loanB + interestA + interestB) + 2*halfRecovery := by omega

--@ 18767 | 退休法委员会六任命席分三四五年各两席，另选主席五年，初任合计二十九席年 | 分别三席，均足任，非各届统一任期
theorem retirementCommission (three four five : Nat) (h : three = 2 ∧ four = 2 ∧ five = 2+1) :
    three+four+five = 7 ∧ 3*three+4*four+5*five = 29 := by omega

--@ 18768 18771 | 排放拍卖信托月报按来源和子目，911基金年报含下期计划上期用途和余额 | 两项均无需再拨，十二个月整，计按期齐备的月份
theorem distinctDisclosure (months : Nat) (next prior balance : Bool) (h : months ≤ 12) :
    (next ∧ prior ∧ balance ∧ ¬(months = 12)) ↔
    months ≤ 11 ∧ prior ∧ next ∧ balance := by grind

--@ 18772 18775 | 渔业创新含渔船改进与许可银行，农业创新含蔓越莓增值，均可跨年，各自未用款不能互抵 | 固定两项均已发生合格开支、各有独立结余
theorem innovationCarry (ship berry spendingA spendingB : Nat) (h : spendingA ≤ ship ∧ spendingB ≤ berry) :
    (0 < min (ship-spendingA) (berry-spendingB)) ↔ spendingA < ship ∧ spendingB < berry := by omega

--@ 18778 18783 | 和平园运营款全程不得透支，金博士纪念活动捐赠不能扩张前者余额 | 分账同日测试，后者只作假设错误归入来源
theorem memorial (peace gift cost : Nat) :
    (peace < cost ∧ cost ≤ peace + gift) ↔ 1 ≤ cost - peace ∧ cost - peace ≤ gift := by omega

--@ 18782 18785 18788 | 铅中毒预防十月一日报告，教育和夏令营十二月一日，同一提交日在两截止间时后两项仍及时 | 同年十月一日起偏移整日，不计节假日
theorem childFunds (offset : Nat) :
    (¬(offset ≤ 0) ∧ offset ≤ 61) ↔ 1 ≤ offset ∧ offset < 62 := by omega

--@ 18784 | 娱乐海钓许可收费拨款至少三分之一改善公共可及，误按全部入账会抬高要求 | 金额按整数单位，非许可费或未拨额另列
theorem fishingAccess (appropriated other access : Nat) :
    (appropriated ≤ 3*access ∧ ¬(appropriated+other ≤ 3*access)) ↔
    (appropriated+2)/3 ≤ access ∧ 3*access < appropriated+other := by omega

--@ 18786 18833 18874 | 奥运、奶农和供水账户均强调安全且即时可提；奶农付款另须经认证通知 | 仅比较存款约束，授权代表及其他前提已定，安全收益已最大化
theorem liquidity (olympic milk water available : Nat) (cert : Bool) (h : 0 < milk) :
    (olympic+milk+water ≤ available ∧ ¬cert) →
    olympic+water < available ∧ ¬(cert ∧ milk ≤ available) := by grind

--@ 18789 | 州议会场地非政府使用可酌免收费，留用支出另需两院规则委员会协同咨询 | 合格活动和修复用途，限新收费用
theorem eventFee (fee : Nat) (waived consult : Bool) :
    (0 < (if waived then 0 else fee) ∧ consult) ↔ ¬waived ∧ fee > 0 ∧ consult := by
  split <;> grind

--@ 18793 18866 | 经济赋能信托与高教捐赠激励留存基金都看年末余额，按相同支出测算共同上限为较小余额 | 用途分别符合，两者不回转不等于相互调剂，无更多流量
theorem empowerment (a b use : Nat) :
    (closingGate a use 0 ∧ closingGate b use 0) ↔ use ≤ min a b := by
  unfold closingGate;omega

--@ 18796 18802 | 医疗信息技术基金两类社会保障偿付与示范基金上季增强款不按同一口径入账 | 假定两类XIX及XXI补偿仅付医疗技术、无重叠，第三项全归示范
theorem reimbursement (medicaid chip enhanced day : Nat) :
    (medicaid + chip + enhanced > enhanced ∧ day ≤ 10) ↔ day ≤ 10 ∧ (medicaid > 0 ∨ chip > 0) := by omega

--@ 18799 | 联邦补贴被扣可从可用拨款补入，足额调整后恢复原补贴额 | 已确定扣款、无其他缺口且采取全额划转
theorem bondSupport (promised held available : Nat) (h : held ≤ promised) :
    promised-held + min held available = promised ↔ held ≤ available := by omega

--@ 18804 18857 | MBTA必要改善看2000年七月一日既有计划未列，干道道路债务项另看2007年七月一日以后发行 | 两项目各自合格，前者含无障碍措施不取消旧计划限制，按YYYYMMDD
theorem transitWindows (inPlan : Bool) (issued : Nat) :
    (¬inPlan ∧ ¬(issued > 20070701)) ↔ inPlan = false ∧ issued < 20070702 := by grind

--@ 18810 | 无主或低收入居民拥有的犬猫可享明列疫苗费用用途，二者不必兼备 | 只核费用用途，非个人请求权
theorem animalCare (cat dog homeless lowOwner : Bool) :
    ((cat ∨ dog) ∧ (homeless ∨ lowOwner) ∧ ¬lowOwner) ↔ (cat ∨ dog) ∧ homeless ∧ ¬lowOwner := by grind

--@ 18831 18833 | 煤矿复垦与奶农保障均可依法另转入，不能只按专章收入核账 | 假设两项合法转入非负，无其他款
theorem miningAndMilk (mining dairy otherA otherB : Nat) :
    (mining+otherA+dairy+otherB = mining+dairy) ↔ otherA = 0 ∧ otherB = 0 := by omega

--@ 18858 | 2007年增订§63A中改变授权用途触发六成返还，与违规实际支出可酌令至多六成有别 | 非2008年同号交通基金条款，分别假设，已履行联邦程序，余额为五倍
theorem tunnelReturns (unit discretionary : Nat) (limit : discretionary ≤ 3*unit) :
    (5*unit-discretionary = 2*unit) ↔ discretionary = 3*unit := by omega

--@ 18862 | 特别车牌及收益可免拨款支出仍须主席指示与董事会批准 | 仅合格地方应急资助
theorem securityTrust (fees earnings use : Nat) (chair board : Bool) :
    (use ≤ fees + earnings ∧ chair ∧ ¬(chair ∧ board)) ↔
    chair ∧ ¬board ∧ use ≤ fees + earnings := by grind

def overflow (collected : Nat) := collected - 500000
--@ 18863 18864 | 证券民事与刑事基金各五十万封顶，已扣受害人赔偿后归普通基金的金额不可按合并百万限额计算 | 两账初空，含计入收益，无支出，比较一高一低
theorem securities (civil criminal : Nat) (h : civil > 500000 ∧ criminal < 500000) :
    overflow civil + overflow criminal > civil + criminal - 1000000 := by unfold overflow;omega

--@ 18876 | 2026年4月19日废止前旧顾问会无报酬与实际必要报销并存，废止后不能单凭旧条续算 | 历史文本时间门，未评价新机构或过渡，输入为同年4月日
theorem expiredCouncil (april actual reasonable : Nat) (h : reasonable ≤ actual) :
    (0 < (if april < 19 then reasonable else 0)) ↔ april ≤ 18 ∧ 0 < reasonable ∧ 0 < actual := by
  split <;> omega


-- Chapter 29. Distinct funds, authorizations and clocks.
--@ 21904 21907 | HIPAA合规拨付须防年终赤字，POLST过渡专款仅因跨年可用不构成弥补另一账缺口 | 仅列两项独立现金流，不设互借权
theorem portability (health transition unpaid : Nat) :
    (health < unpaid ∧ unpaid ≤ health + transition) ↔
    transition ≥ unpaid - health ∧ health + 1 ≤ unpaid := by omega

--@ 21911 21961 | 两种需拨款的收入先按来源排除专用酒税与特定联邦医疗比例款，再计算可入账数 | 假设确有64H所指税收与2020年12月4日后合格指定疫情收入，非新设偿付计划
theorem revenueSlices (sales dedicated federal excluded : Nat)
    (h : dedicated ≤ sales ∧ excluded ≤ federal) :
    (sales - dedicated) + (federal - excluded) + dedicated + excluded = sales + federal := by omega

--@ 21912 21918 | 地下油罐清理余款转交通基金，地方援助稳定基金拨予市镇，不能因5C处理而混作一款 | 固定剩余余额与补充分配均正，后项已拨款
theorem transportRemainder (tank aid : Nat) (h : 0 < aid) :
    tank < tank + aid ∧ tank + aid - tank = aid := by omega

--@ 21918 21924 21930 22045 | 博彩收入流向地方援助、经济发展、地方资本与债务四项时漏算任一正项都会低估总流入 | 各项按相应23K条款实际分配且互斥，假设仅四笔，非立法分配比例
theorem gamingLedger (aid development capital debt : Nat) :
    (aid + development + capital + debt = aid + capital) ↔
    development = 0 ∧ debt = 0 := by omega

--@ 21919 21955 22026 | 公民教育及融合并修均十月一日报，幼教公私合作十一月一日；一同提交时错过前二但不误第三的日期范围 | 同年十月一日为0，按整日
theorem autumn (lag : Nat) :
    (lag ≤ 31 ∧ ¬(lag ≤ 0)) ↔ 0 < lag ∧ lag < 32 := by omega

--@ 21925 22014 | 技术救援六月三十与CITI七月一日两个年报门恰差一日 | 同年六月一日为1，按日不顺延
theorem adjacentDeadlines (day : Nat) :
    (day ≤ 31 ∧ ¬day ≤ 30) ↔ day = 31 := by omega

--@ 21931 21953 21990 | 退役者农业教育款跨年可用，农业发展与健康土壤项目各不得年末赤字 | 三项各自合法用途，不以退役基金结余抵补另两项
theorem farmCarry (veterans agriculture soil first second : Nat) :
    (veterans > 0 ∧ ¬(first ≤ agriculture ∧ second ≤ soil)) ↔
    veterans ≥ 1 ∧ (agriculture < first ∨ soil < second) := by omega

--@ 21932 | 四个同号§2EEEEEE的记载生效日错开，按日期累计至第三项而第四项未起的准确区间 | 仅比较所列2024三法与2025年2月生效的儿童精神健康基金，非后法替代
theorem simultaneousLabels (day : Nat) :
    (20240729 ≤ day ∧ 20240924 ≤ day ∧ 20241002 ≤ day ∧ ¬20250201 ≤ day) ↔
    20241002 ≤ day ∧ day < 20250201 := by omega

--@ 21937 21978 | 居家护理技术有滑动费收入及年终余额约束，居家社区政策实验室拨款和非州款另记 | 固定可用费用、专项拨款、其他合资格非州收入各一笔，假设无期初余额
theorem homeAccounts (fees approved outside spend : Nat) :
    (fees < spend ∧ spend ≤ fees + approved + outside) ↔
    spend > fees ∧ spend-fees ≤ approved+outside := by omega

--@ 21938 | 六F旧(c)五年均值至少二亿四千六百万；误逐年检查的反例 | 仅旧版数字支路，每单位百万，假设联邦豁免和计划一致，非认定今日双重支出
theorem managedAverage (last : Nat) :
    ((245 + 246 + 246 + 246 + last) ≥ 5 * 246 ∧ ¬(245 ≥ (246:Nat) ∧ last ≥ 246)) ↔
    last ≥ 247 := by omega

--@ 21938 | 六F(c)修后支出须不低于法定收入额，亦须含全额入账，年均值不能替代 | 条件适用2025 c.73 §18修文，生效依其§197；仅比较两个年度下限
theorem changedFloor (credited revenue spent : Nat) :
    (credited ≤ spent ∧ revenue ≤ spent ∧ spent < 246000000) ↔
    max credited revenue ≤ spent ∧ spent ≤ 245999999 := by omega

--@ 21941 | Medicaid单参机构民事罚款与双参机构本州份额分别入账，双参全额入账产生偏差 | 符合列明不合规情形，双参款分州与非州两部分
theorem dualFacility (one both share : Nat) (h : share ≤ both) :
    (one+both)-(one+share) = both-share ∧ (one+share < one+both ↔ share ≠ both) := by omega

--@ 21942 | 困难医院管理、技术辅助和评估费用共占持有额至多10%，逐项各限会放宽 | 同年、同一资金口径，持有额为十倍
theorem distressed (unit admin technical review : Nat) :
    (admin ≤ unit ∧ technical ≤ unit ∧ review ≤ unit ∧ ¬10*(admin+technical+review) ≤ 10*unit) ↔
    max admin (max technical review) ≤ unit ∧ unit < admin+technical+review := by omega

--@ 21943 22031 | 行为健康平等准入涵居住地与残障，危机照护跨支付方；只消除保险差异不能保证其他两维平等 | 2025年七月后，三维分别表示同需要下准入一致，仅政策目标切片
theorem careEquality (payer residence disability : Bool) :
    (payer ∧ ¬(payer ∧ residence ∧ disability)) ↔
    payer ∧ (residence = false ∨ disability = false) := by grind

--@ 21944 21966 | 重返项目时差支付限最近认证估计额，医用大麻预期收入路径也不得年终赤字 | 分别代入同一时差事实；后者仅算明列年终门，不外推付款权
theorem forecast (estimate received spend : Nat) :
    (spend ≤ estimate ∧ received < spend) ↔
    spend ≥ received+1 ∧ estimate-received ≥ spend-received := by omega

--@ 21947 18766 | 市镇购开放空间与购买开发权分别可借两种循环基金，已有土地目的不当然满足开发权目的 | 限无进一步拨款的法列路径，非断言一定批准
theorem openSpace (municipal land rights : Bool) :
    (municipal ∧ land ∧ ¬(municipal ∧ rights)) ↔
    municipal ∧ land ∧ rights = false := by grind

--@ 21948 21971 | 2025年十一月新增112章74E等指纹费用入背景核查账，140章指定费用每笔二十五元入身份核验账 | 新增指纹项目仅依本条明列，排除已按其他项目计入；各项不重复
theorem fingerprint (newFees count : Nat) (newVersion : Bool) :
    ((if newVersion then newFees else 0) + 25*count > 25*count) ↔
    newVersion ∧ 0 < newFees := by split <;> grind

--@ 21950 21956 | 灾害韧性与环境正义两账均全程不可赤字；环境恢复选址另需经认定的不利社区 | 分别作单次同额拟支测试，后者限不动产污染修复支路，不含研究款
theorem environmentalLocation (resilience justice cost : Nat) (recognized : Bool) :
    (cost ≤ resilience ∧ cost ≤ justice ∧ ¬(recognized ∧ cost ≤ justice)) ↔
    cost ≤ min resilience justice ∧ recognized = false := by grind

--@ 21958 22041 | 儿童专牌收入可支持所列非营利或家庭托育改善，高质量幼教款虽不回转仍须拨款 | 固定双语培训用途，后款未获拨，家庭类含大型
theorem childcare (nonprofit family appropriation : Bool) (plate : Nat) :
    (0 < plate ∧ (nonprofit ∨ family) ∧ ¬appropriation) ↔
    1 ≤ plate ∧ ¬(¬nonprofit ∧ ¬family) ∧ appropriation = false := by grind

--@ 21960 21972 | 环警私人勤务另收10%维修费，培训可免再拨；一般公共安全培训账免5C仍需拨 | 只比较相应用途的预算门，其他行政费用不算基数，勤务价为十倍
theorem policeTraining (units otherFee : Nat) (appropriation : Bool) :
    (10*units + units + otherFee = 11*units ∧ ¬appropriation) ↔
    otherFee = 0 ∧ ¬appropriation := by grind

--@ 21967 22030 22010 | 非公救护与非急性医院九月底报告，MassHealth改革另按医院季末三十天 | 以九月三十为医院季末且是年度截止，偏移为正表示延后
theorem healthQuarter (lag : Nat) :
    (lag ≤ 30 ∧ lag ≠ 0) ↔ lag < 31 ∧ 1 ≤ lag := by omega

--@ 21968 21980 | 读书计划和西麻州医院免再拨且全程禁赤字，两个新设日期间只有前一条达到时间门 | 日期YYYYMMDD，假设每个计划拟支同额，账户余额分别足够
theorem newFunds (day cost books hospital : Nat) (h : cost ≤ min books hospital) :
    ((20250624 ≤ day ∧ cost ≤ books) ∧ ¬(20251125 ≤ day ∧ cost ≤ hospital)) ↔
    20250624 ≤ day ∧ day < 20251125 := by omega

--@ 21969 21998 22027 | 污控与饮用水两循环基金由净水信托管理，行政基金只归指定转款及其投资收入，不能合并两项本金 | 两种转款本属两循环基金的非重叠部分，假设各自可足额转出，无其他交易
theorem waterBooks (pollution drinking p q yieldAmt : Nat) (h : p ≤ pollution ∧ q ≤ drinking) :
    pollution-p + (drinking-q) + (p+q+yieldAmt) = pollution + drinking + yieldAmt := by omega

--@ 21974 22039 | 监察长民事追回基金计应付追回与利息，法院资本基金仍另作年度监督报告 | 假设法院项目受监督不产生任何另付追回款，监督金额不计前基金
theorem inspector (recovery interest reviewed : Nat) :
    recovery + interest + reviewed > recovery + interest ↔ reviewed ≥ 1 := by omega

--@ 21982 21953 | 冰场与农业安全基金各自年末平衡，即使一账盈余完全抵补另一账仍不能以汇总过关 | 固定两账合计收支相等
theorem rink (rink farm paid crops : Nat) (h : rink+farm = paid+crops) :
    (paid ≤ rink ∧ crops ≤ farm) ↔ paid = rink ∧ crops = farm := by omega

--@ 21983 | 同号2NNNN两法不同，区域水务偿付限所引最大额一成，气候适应员工费用限年度支出百分之五 | 两个2014法律各自计算，不将上限混用，不排除29C另有限额
theorem sharedLabel (maximum annual pay wages : Nat) :
    (10*pay ≤ maximum ∧ 20*wages ≤ annual) ↔
    pay ≤ maximum/10 ∧ wages ≤ annual/20 := by omega

--@ 21984 21985 | 高教生资助为补上学年差额须提前十五日通知，学生贷款咨询经费有独立用途 | 2025年十一月后，仅按上一年基准，原差额为正，咨询另已付不计补助
theorem studentAid (prior current award lag : Nat) (h : current < prior) :
    (prior ≤ current + award ∧ 15 ≤ lag) ↔
    0 < prior-current ∧ prior-current ≤ award ∧ 14 < lag := by omega



--@ 21939 21999 | 七F的Medicaid付款除计划或豁免还要求联邦分担可得等，不能从一般医疗援助文字省略 | 限七F(b)与2QQQ各自路径，合格对象，其他联邦支付方法、限额和合同条件已齐，不宣告两条冲突
theorem federalShare (plan waiver federal : Bool) :
    ((plan ∨ waiver) ∧ ¬((plan ∨ waiver) ∧ federal)) ↔
    (plan ∧ ¬federal) ∨ (waiver ∧ ¬federal) := by grind

--@ 21906 22016 | 安全网与医院投资过渡文字以必要联邦审批日、2025年十月一日孰晚触发，并有2027年十月一日后文 | 按各条标记比较，有全部审批事实才代入，不认定已生效；日期YYYYMMDD
theorem federalTiming (approval day : Nat) :
    (max approval 20251001 ≤ day ∧ day < 20271001) ↔
    20251001 ≤ day ∧ approval ≤ day ∧ day < 20271001 := by omega

--@ 22015 21994 | 社区医院再投资拒绝相对价达到中位120%的急性医院，核心服务提供者另有稳定资金用途 | 仅测§2TTTT价格排除，已获执照；不将价格门套给另一基金或断言必给款
theorem hospitalPrice (relative median : Nat) :
    (median ≤ relative ∧ ¬(100*relative ≥ 120*median)) ↔
    median ≤ relative ∧ 5*(relative-median) < median := by omega

--@ 21995 18784 | 商业海产项目只给许可证来源设年度二十五万上限，休闲渔业公共可及取另项费用三分之一 | 前者其他赠款不进上限，后者已拨款
theorem marineFees (license gifts recreational access : Nat) :
    (license ≤ 250000 ∧ 250000 < license+gifts ∧ recreational ≤ 3*access) ↔
    license ≤ 250000 ∧ 250000-license < gifts ∧ (recreational+2)/3 ≤ access := by omega

--@ 21997 22013 | 机关间服务含工伤回收款仍须拨款；责任风险建议奖励独立至多一千 | 不用工伤回收额增加奖励限额，限单项有效建议
theorem riskIncentive (reward charge : Nat) (appropriated : Bool) :
    (reward ≤ 1000 + charge ∧ reward > 1000 ∧ ¬appropriated) ↔
    reward > 1000 ∧ reward - 1000 ≤ charge ∧ ¬appropriated := by grind

--@ 22005 22035 | 纳洛酮批购列持照救护、签约非营利及合格治安官等，肾上腺素项目明列市镇可为辖内学校采购 | 只比较直接加入者的列举类别，治安官满足合同条款，学校非当然加入者
theorem buyers (town ambulance nonprofit sheriff : Bool) :
    ((town ∨ ambulance ∨ nonprofit ∨ sheriff) ∧ ¬town) ↔
    ¬town ∧ ¬(¬ambulance ∧ ¬nonprofit ∧ ¬sheriff) := by grind

--@ 22006 22011 | 两个职业康复偿付账户逐时不许透支，各自年末报告余额相等的条件 | 分别足额、仅一笔支用，同为已净计入的本账金额
theorem vocational (a b costA costB : Nat) (h : costA ≤ a ∧ costB ≤ b) :
    (a-costA = b-costB) ↔ a + costB = b + costA := by omega

--@ 22022 18833 | 奶业均衡基金与生产者保障资金均核认证到款通知，均衡基金另须季度报告 | 分别按94A与128章核对应通知，四季每季恰应报一次
theorem milkReports (due secure : Bool) (quarters : Nat) :
    (due ∧ secure ∧ ¬(due ∧ secure ∧ quarters ≥ 4)) ↔
    due ∧ secure ∧ quarters ≤ 3 := by grind

--@ 22036 | 通信服务付款要求发起者和接收者均免费，文档充分也不得付合同佣金 | 仅季度支付，排除其他激励
theorem twoFree (origin recipient commission : Nat) (documented : Bool) :
    (documented ∧ origin = 0 ∧ recipient = 0 ∧ commission = 0) ↔
    documented ∧ origin + recipient + commission = 0 := by grind

--@ 22040 | 物质使用障碍居住治疗与减污名等款的年度上限不可只按两类合计 | 2025年十一月二十五日起，2028年六月三十日废止前，其他项目另算
theorem treatmentLimits (residential stigma : Nat) :
    (residential ≤ 160000000 ∧ stigma ≤ 135000000 ∧ residential+stigma = 295000000) ↔
    residential = 160000000 ∧ stigma = 135000000 := by omega

--@ 22042 | 污水减负普通债务发行日期含1990年元旦、到期年限严格超过五 | 整年，已满足用途要求，例外纳入债务另审
theorem sewer (issued years : Nat) :
    (issued ≥ 19900101 ∧ years > 5) ↔ issued > 19900100 ∧ 6 ≤ years := by omega

--@ 22046 | 州退税救助支持税年2022起生效的新减负措施，旧措施不能仅凭存续到该年推入 | 仅限目的年份，非个人退税权
theorem reliefYear (start current : Nat) :
    (2022 ≤ current ∧ ¬2022 ≤ start) ↔ start ≤ 2021 ∧ 2022 ≤ current := by omega

--@ 22121 | 仅可委托办公室内一名官员，抽检后转给财秘须咨询，转令须明确范围期限 | 列明权限，转令已作，副本及时性另核
theorem transferredAuthority (count : Nat) (audit consult scope duration : Bool) :
    (count = 1 ∧ audit ∧ consult ∧ ¬(scope ∧ duration)) ↔
    audit ∧ consult ∧ count = 1 ∧ (¬duration ∨ ¬scope) := by grind

end MA.Treasury63.Treasury
#print axioms MA.Treasury63.Treasury.directedExamination
#print axioms MA.Treasury63.Treasury.grantPage
#print axioms MA.Treasury63.Treasury.searchable
#print axioms MA.Treasury63.Treasury.annualBook
#print axioms MA.Treasury63.Treasury.reformatoryPaper
#print axioms MA.Treasury63.Treasury.urgentProcurement
#print axioms MA.Treasury63.Treasury.localStipulation
#print axioms MA.Treasury63.Treasury.buyingPools
#print axioms MA.Treasury63.Treasury.irishRival
#print axioms MA.Treasury63.Treasury.preferenceRatio
#print axioms MA.Treasury63.Treasury.medicalSupplier
#print axioms MA.Treasury63.Treasury.medicalNeed
#print axioms MA.Treasury63.Treasury.historicalSubsidiary
#print axioms MA.Treasury63.Treasury.crosbyFilter
#print axioms MA.Treasury63.Treasury.oldCalendar
#print axioms MA.Treasury63.Treasury.educationRate
#print axioms MA.Treasury63.Treasury.servicePenalty
#print axioms MA.Treasury63.Treasury.smallGoal
#print axioms MA.Treasury63.Treasury.chargingBond
#print axioms MA.Treasury63.Treasury.fleetMileage
#print axioms MA.Treasury63.Treasury.quantityReview
#print axioms MA.Treasury63.Treasury.travelVendor
#print axioms MA.Treasury63.Treasury.engineeringTuition
#print axioms MA.Treasury63.Treasury.personnelOutputs
#print axioms MA.Treasury63.Treasury.suggestionBoard
#print axioms MA.Treasury63.Treasury.burialConsult
#print axioms MA.Treasury63.Treasury.feeHearings
#print axioms MA.Treasury63.Treasury.seriesValue
#print axioms MA.Treasury63.Treasury.laborFloors
#print axioms MA.Treasury63.Treasury.revenueAdjustment
#print axioms MA.Treasury63.Treasury.auditorExtension
#print axioms MA.Treasury63.Treasury.independentCommission
#print axioms MA.Treasury63.Treasury.outsideRecords
#print axioms MA.Treasury63.Treasury.transparencyTech
#print axioms MA.Treasury63.Treasury.assistants
#print axioms MA.Treasury63.Treasury.materialCost
#print axioms MA.Treasury63.Treasury.priceForum
#print axioms MA.Treasury63.Treasury.magistrates
#print axioms MA.Treasury63.Treasury.partyCap
#print axioms MA.Treasury63.Treasury.technicalBureaus
#print axioms MA.Treasury63.Treasury.restoration
#print axioms MA.Treasury63.Treasury.advisoryVacancy
#print axioms MA.Treasury63.Treasury.surplusRoutes
#print axioms MA.Treasury63.Treasury.leaveBank
#print axioms MA.Treasury63.Treasury.forecasting
#print axioms MA.Treasury63.Treasury.projectionHorizon
#print axioms MA.Treasury63.Treasury.formerTown
#print axioms MA.Treasury63.Treasury.retirementReview
#print axioms MA.Treasury63.Treasury.laborAdvice
#print axioms MA.Treasury63.Treasury.disabilityRoute
#print axioms MA.Treasury63.Treasury.ownershipFilter
#print axioms MA.Treasury63.Treasury.sdoAuthority
#print axioms MA.Treasury63.Treasury.reportReform
#print axioms MA.Treasury63.Treasury.awardShares
#print axioms MA.Treasury63.Treasury.reportStack
#print axioms MA.Treasury63.Treasury.fireProtection
#print axioms MA.Treasury63.Treasury.comptrollerBond
#print axioms MA.Treasury63.Treasury.coordinatedRelease
#print axioms MA.Treasury63.Treasury.penaltyRegulation
#print axioms MA.Treasury63.Treasury.premiumBase
#print axioms MA.Treasury63.Treasury.leaveFunding
#print axioms MA.Treasury63.Treasury.offsetNotices
#print axioms MA.Treasury63.Treasury.essentialService
#print axioms MA.Treasury63.Treasury.reciprocalOffset
#print axioms MA.Treasury63.Treasury.treasuryPayment
#print axioms MA.Treasury63.Treasury.ledgerReview
#print axioms MA.Treasury63.Treasury.budgetAndAudit
#print axioms MA.Treasury63.Treasury.historicTitle
#print axioms MA.Treasury63.Treasury.assetOverride
#print axioms MA.Treasury63.Treasury.expertTrust
#print axioms MA.Treasury63.Treasury.retainedPurpose
#print axioms MA.Treasury63.Treasury.exactCapital
#print axioms MA.Treasury63.Treasury.universityControl
#print axioms MA.Treasury63.Treasury.quarterWorks
#print axioms MA.Treasury63.Treasury.appointmentChain
#print axioms MA.Treasury63.Treasury.twoDirectors
#print axioms MA.Treasury63.Treasury.designReview
#print axioms MA.Treasury63.Treasury.residentOnly
#print axioms MA.Treasury63.Treasury.pastOnly
#print axioms MA.Treasury63.Treasury.noticeLag
#print axioms MA.Treasury63.Treasury.correctedPrice
#print axioms MA.Treasury63.Treasury.aidScopes
#print axioms MA.Treasury63.Treasury.prevention
#print axioms MA.Treasury63.Treasury.commonProject
#print axioms MA.Treasury63.Treasury.greenLease
#print axioms MA.Treasury63.Treasury.courtTitle
#print axioms MA.Treasury63.Treasury.mixedProperty
#print axioms MA.Treasury63.Treasury.surplus
#print axioms MA.Treasury63.Treasury.extendedYears
#print axioms MA.Treasury63.Treasury.emergencyLand
#print axioms MA.Treasury63.Treasury.largeRental
#print axioms MA.Treasury63.Treasury.beneficial
#print axioms MA.Treasury63.Treasury.inventory
#print axioms MA.Treasury63.Treasury.privatePenalty
#print axioms MA.Treasury63.Treasury.consultation
#print axioms MA.Treasury63.Treasury.partnership
#print axioms MA.Treasury63.Treasury.panel
#print axioms MA.Treasury63.Treasury.exemptFile
#print axioms MA.Treasury63.Treasury.municipalPublication
#print axioms MA.Treasury63.Treasury.nextDesigner
#print axioms MA.Treasury63.Treasury.exactFee
#print axioms MA.Treasury63.Treasury.continuation
#print axioms MA.Treasury63.Treasury.finalistCoverage
#print axioms MA.Treasury63.Treasury.doubleReview
#print axioms MA.Treasury63.Treasury.stockClasses
#print axioms MA.Treasury63.Treasury.reducedFloor
#print axioms MA.Treasury63.Treasury.reserveDivergence
#print axioms MA.Treasury63.Treasury.planningReturn
#print axioms MA.Treasury63.Treasury.projection
#print axioms MA.Treasury63.Treasury.furnishing
#print axioms MA.Treasury63.Treasury.capitalClocks
#print axioms MA.Treasury63.Treasury.carbonPlan
#print axioms MA.Treasury63.Treasury.uniformCondition
#print axioms MA.Treasury63.Treasury.reportsToBoth
#print axioms MA.Treasury63.Treasury.justicePortal
#print axioms MA.Treasury63.Treasury.crossService
#print axioms MA.Treasury63.Treasury.officePattern
#print axioms MA.Treasury63.Treasury.geoServices
#print axioms MA.Treasury63.Treasury.itContract
#print axioms MA.Treasury63.Treasury.inboundSupport
#print axioms MA.Treasury63.Treasury.manufacturingSeat
#print axioms MA.Treasury63.Treasury.partnershipQuorum
#print axioms MA.Treasury63.Treasury.partnershipExclusion
#print axioms MA.Treasury63.Treasury.tourismStaff
#print axioms MA.Treasury63.Treasury.tourismDeadlines
#print axioms MA.Treasury63.Treasury.separateCustody
#print axioms MA.Treasury63.Treasury.trail
#print axioms MA.Treasury63.Treasury.tradeConsent
#print axioms MA.Treasury63.Treasury.foreignContracts
#print axioms MA.Treasury63.Treasury.directors
#print axioms MA.Treasury63.Treasury.exportDuties
#print axioms MA.Treasury63.Treasury.regionalBalance
#print axioms MA.Treasury63.Treasury.eventCap
#print axioms MA.Treasury63.Treasury.eventConstruction
#print axioms MA.Treasury63.Treasury.duplicateSuspension
#print axioms MA.Treasury63.Treasury.travelReform
#print axioms MA.Treasury63.Treasury.localZone
#print axioms MA.Treasury63.Treasury.regionalPlan
#print axioms MA.Treasury63.Treasury.storefront
#print axioms MA.Treasury63.Treasury.separateYears
#print axioms MA.Treasury63.Treasury.taxRelief
#print axioms MA.Treasury63.Treasury.recapture
#print axioms MA.Treasury63.Treasury.targetArea
#print axioms MA.Treasury63.Treasury.ombudsmen
#print axioms MA.Treasury63.Treasury.trailCoverage
#print axioms MA.Treasury63.Treasury.businessReferral
#print axioms MA.Treasury63.Treasury.organizationCopy
#print axioms MA.Treasury63.Treasury.theatre
#print axioms MA.Treasury63.Treasury.reportingCalendar
#print axioms MA.Treasury63.Treasury.passiveCapital
#print axioms MA.Treasury63.Treasury.transferPeriod
#print axioms MA.Treasury63.Treasury.codeStatement
#print axioms MA.Treasury63.Treasury.civilianAdvice
#print axioms MA.Treasury63.Treasury.environmentalDefault
#print axioms MA.Treasury63.Treasury.povertyGap
#print axioms MA.Treasury63.Treasury.districtRenewals
#print axioms MA.Treasury63.Treasury.twoTowns
#print axioms MA.Treasury63.Treasury.townAllocation
#print axioms MA.Treasury63.Treasury.censusOverlap
#print axioms MA.Treasury63.Treasury.advisorySlots
#print axioms MA.Treasury63.Treasury.lodging
#print axioms MA.Treasury63.Treasury.microFirm
#print axioms MA.Treasury63.Treasury.silentCertificate
#print axioms MA.Treasury63.Treasury.fiduciaryHelp
#print axioms MA.Treasury63.Treasury.eventRemedy
#print axioms MA.Treasury63.Treasury.giftAccounting
#print axioms MA.Treasury63.Treasury.familyHolding
#print axioms MA.Treasury63.Treasury.cooperativeFirm
#print axioms MA.Treasury63.Treasury.areaOutreach
#print axioms MA.Treasury63.Treasury.representedAgency
#print axioms MA.Treasury63.Treasury.retaliation
#print axioms MA.Treasury63.Treasury.trainingGrant
#print axioms MA.Treasury63.Treasury.homemaker
#print axioms MA.Treasury63.Treasury.financeStaff
#print axioms MA.Treasury63.Treasury.networkCash
#print axioms MA.Treasury63.Treasury.auditNeed
#print axioms MA.Treasury63.Treasury.rescue
#print axioms MA.Treasury63.Treasury.mixedRecord
#print axioms MA.Treasury63.Treasury.budgetOpinion
#print axioms MA.Treasury63.Treasury.fraudInquiry
#print axioms MA.Treasury63.Treasury.officePosts
#print axioms MA.Treasury63.Treasury.councilStaff
#print axioms MA.Treasury63.Treasury.seniorJudge
#print axioms MA.Treasury63.Treasury.accidentBoards
#print axioms MA.Treasury63.Treasury.recallAndRemoval
#print axioms MA.Treasury63.Treasury.writingFactor
#print axioms MA.Treasury63.Treasury.workforceChair
#print axioms MA.Treasury63.Treasury.performanceWindow
#print axioms MA.Treasury63.Treasury.placementData
#print axioms MA.Treasury63.Treasury.healthGrant
#print axioms MA.Treasury63.Treasury.seafoodFollowup
#print axioms MA.Treasury63.Treasury.federalLand
#print axioms MA.Treasury63.Treasury.harborDeed
#print axioms MA.Treasury63.Treasury.reparcel
#print axioms MA.Treasury63.Treasury.northShore
#print axioms MA.Treasury63.Treasury.habitatPurpose
#print axioms MA.Treasury63.Treasury.mortgageNet
#print axioms MA.Treasury63.Treasury.annualAssistance
#print axioms MA.Treasury63.Treasury.affordableUnits
#print axioms MA.Treasury63.Treasury.allQuorums
#print axioms MA.Treasury63.Treasury.incubator
#print axioms MA.Treasury63.Treasury.ideaStage
#print axioms MA.Treasury63.Treasury.distinctFinancing
#print axioms MA.Treasury63.Treasury.matchingResearch
#print axioms MA.Treasury63.Treasury.refunding
#print axioms MA.Treasury63.Treasury.cleanupGrant
#print axioms MA.Treasury63.Treasury.schedule
#print axioms MA.Treasury63.Treasury.judgment
#print axioms MA.Treasury63.Treasury.propertyTax
#print axioms MA.Treasury63.Treasury.reportPair
#print axioms MA.Treasury63.Treasury.twoPhases
#print axioms MA.Treasury63.Treasury.terminationAssets
#print axioms MA.Treasury63.Treasury.reversal
#print axioms MA.Treasury63.Treasury.survival
#print axioms MA.Treasury63.Treasury.separateFunds
#print axioms MA.Treasury63.Treasury.historic
#print axioms MA.Treasury63.Treasury.jointConsult
#print axioms MA.Treasury63.Treasury.gateway
#print axioms MA.Treasury63.Treasury.necessity
#print axioms MA.Treasury63.Treasury.transitionTarget
#print axioms MA.Treasury63.Treasury.insuredTerm
#print axioms MA.Treasury63.Treasury.exportReserve
#print axioms MA.Treasury63.Treasury.retainedFindings
#print axioms MA.Treasury63.Treasury.fishFund
#print axioms MA.Treasury63.Treasury.fiveRegions
#print axioms MA.Treasury63.Treasury.closedData
#print axioms MA.Treasury63.Treasury.centerCalendar
#print axioms MA.Treasury63.Treasury.auditScope
#print axioms MA.Treasury63.Treasury.optionalRetirement
#print axioms MA.Treasury63.Treasury.aggregateData
#print axioms MA.Treasury63.Treasury.seedEquity
#print axioms MA.Treasury63.Treasury.universityBenefit
#print axioms MA.Treasury63.Treasury.livingExpense
#print axioms MA.Treasury63.Treasury.communityRoute
#print axioms MA.Treasury63.Treasury.hydrogen
#print axioms MA.Treasury63.Treasury.threeIndustries
#print axioms MA.Treasury63.Treasury.trainingAccess
#print axioms MA.Treasury63.Treasury.greenApplicant
#print axioms MA.Treasury63.Treasury.hydroUpgrade
#print axioms MA.Treasury63.Treasury.windCompany
#print axioms MA.Treasury63.Treasury.publicAcres
#print axioms MA.Treasury63.Treasury.zoneHearing
#print axioms MA.Treasury63.Treasury.zoneMaturities
#print axioms MA.Treasury63.Treasury.zoneExempt
#print axioms MA.Treasury63.Treasury.substituteBonds
#print axioms MA.Treasury63.Treasury.collectedFees
#print axioms MA.Treasury63.Treasury.temporaryDeficit
#print axioms MA.Treasury63.Treasury.healthTransfers
#print axioms MA.Treasury63.Treasury.conservedWildlife
#print axioms MA.Treasury63.Treasury.harborManager
#print axioms MA.Treasury63.Treasury.digitalPooling
#print axioms MA.Treasury63.Treasury.organDiversion
#print axioms MA.Treasury63.Treasury.schoolFunds
#print axioms MA.Treasury63.Treasury.maritime
#print axioms MA.Treasury63.Treasury.revolvingCredit
#print axioms MA.Treasury63.Treasury.retirementCommission
#print axioms MA.Treasury63.Treasury.distinctDisclosure
#print axioms MA.Treasury63.Treasury.innovationCarry
#print axioms MA.Treasury63.Treasury.memorial
#print axioms MA.Treasury63.Treasury.childFunds
#print axioms MA.Treasury63.Treasury.fishingAccess
#print axioms MA.Treasury63.Treasury.liquidity
#print axioms MA.Treasury63.Treasury.eventFee
#print axioms MA.Treasury63.Treasury.empowerment
#print axioms MA.Treasury63.Treasury.reimbursement
#print axioms MA.Treasury63.Treasury.bondSupport
#print axioms MA.Treasury63.Treasury.transitWindows
#print axioms MA.Treasury63.Treasury.animalCare
#print axioms MA.Treasury63.Treasury.miningAndMilk
#print axioms MA.Treasury63.Treasury.tunnelReturns
#print axioms MA.Treasury63.Treasury.securityTrust
#print axioms MA.Treasury63.Treasury.securities
#print axioms MA.Treasury63.Treasury.expiredCouncil
#print axioms MA.Treasury63.Treasury.portability
#print axioms MA.Treasury63.Treasury.revenueSlices
#print axioms MA.Treasury63.Treasury.transportRemainder
#print axioms MA.Treasury63.Treasury.gamingLedger
#print axioms MA.Treasury63.Treasury.autumn
#print axioms MA.Treasury63.Treasury.adjacentDeadlines
#print axioms MA.Treasury63.Treasury.farmCarry
#print axioms MA.Treasury63.Treasury.simultaneousLabels
#print axioms MA.Treasury63.Treasury.homeAccounts
#print axioms MA.Treasury63.Treasury.managedAverage
#print axioms MA.Treasury63.Treasury.changedFloor
#print axioms MA.Treasury63.Treasury.dualFacility
#print axioms MA.Treasury63.Treasury.distressed
#print axioms MA.Treasury63.Treasury.careEquality
#print axioms MA.Treasury63.Treasury.forecast
#print axioms MA.Treasury63.Treasury.openSpace
#print axioms MA.Treasury63.Treasury.fingerprint
#print axioms MA.Treasury63.Treasury.environmentalLocation
#print axioms MA.Treasury63.Treasury.childcare
#print axioms MA.Treasury63.Treasury.policeTraining
#print axioms MA.Treasury63.Treasury.healthQuarter
#print axioms MA.Treasury63.Treasury.newFunds
#print axioms MA.Treasury63.Treasury.waterBooks
#print axioms MA.Treasury63.Treasury.inspector
#print axioms MA.Treasury63.Treasury.rink
#print axioms MA.Treasury63.Treasury.sharedLabel
#print axioms MA.Treasury63.Treasury.studentAid
#print axioms MA.Treasury63.Treasury.federalShare
#print axioms MA.Treasury63.Treasury.federalTiming
#print axioms MA.Treasury63.Treasury.hospitalPrice
#print axioms MA.Treasury63.Treasury.marineFees
#print axioms MA.Treasury63.Treasury.riskIncentive
#print axioms MA.Treasury63.Treasury.buyers
#print axioms MA.Treasury63.Treasury.vocational
#print axioms MA.Treasury63.Treasury.milkReports
#print axioms MA.Treasury63.Treasury.twoFree
#print axioms MA.Treasury63.Treasury.treatmentLimits
#print axioms MA.Treasury63.Treasury.sewer
#print axioms MA.Treasury63.Treasury.reliefYear
#print axioms MA.Treasury63.Treasury.transferredAuthority

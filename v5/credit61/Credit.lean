import Std
namespace MA.Credit61.Credit
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section15K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section2J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section35B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167E/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167I/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter167J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter168/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter169B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter170/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section32B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65C1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section65E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section67B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section75A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section75B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section78A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section80A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section80B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section8F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter171/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter172/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter179/Section9

-- State-chartered credit unions. An input asserting approval denotes
-- an actual decision, not a prediction from the other conditions.
def founders (all resident : Nat) := 10≤all ∧ all<2*resident
def noticeOfFormation (signers lead : Nat) (designated waiver : Bool) :=
  waiver ∨ ((designated ∨ 10<2*signers) ∧ 7≤lead)
def fileArticles (votes days : Nat) (clerk : Bool) :=
  clerk ∧ 7<2*votes ∧ days≤30
--@ 38092 38116 38127 | 恰十名发起人时通常需六名本州居民，非指定者通知签名也须六人，七董事的组织文件另须四名及书记员签字 | 一般新设，书面协议、目的、听审及批准齐，通知均送达且归档，未用全员书面豁免，30日自核准计算
theorem threeMajorities (residents signers directors lead filed : Nat) :
    (founders 10 residents ∧ noticeOfFormation signers lead false false ∧ fileArticles directors filed true ↔
      residents≥6 ∧ signers≥6 ∧ lead≥7 ∧ directors≥4 ∧ filed≤30) ∧
    noticeOfFormation 0 0 false true ∧ ¬fileArticles 7 30 false := by
  simp [founders,noticeOfFormation,fileArticles]; omega

def communityDemonstration (n eligible : Nat) (primarily : Bool) :=
  n<2*eligible ∨ primarily
def lowIncomeStatus (federal accepted : Bool) := federal ∧ accepted
--@ 38081 38103 | 社区发展信用合作社可由主要服务意向跨过证明门，即使百名成员仅50名中低收入；低收入定义另须联邦资格与接受指定 | 固定监管者认可意向，仅演示两条资格路径，获准成立或指定仍需主管决定，未将收入类别混同
theorem differentDesignations (m : Nat) (accepted : Bool) :
    (communityDemonstration 100 m true ∧ ¬communityDemonstration 100 m false ↔ m≤50) ∧
    (lowIncomeStatus true accepted ↔ accepted=true) ∧ ¬lowIncomeStatus false true := by
  simp [communityDemonstration,lowIncomeStatus]; omega

def nameAllowed (incorporated association purpose : Bool) :=
  incorporated ∨ (association ∧ purpose)
def mayTakeFunds (formed certificate bylaws : Bool) (months : Nat) (extension : Bool) :=
  formed ∧ certificate ∧ bylaws ∧ (months≤12 ∨ extension)
--@ 38092 38127 38136 38155 | 名称须含credit union且登记成立后仍待开业证与书面细则核准，超过一年另须有效展期；协会称名例外不授吸存权 | 本州新社初次开业，恰按月周年，展期指已准且覆盖当日，章程登记与发证条件分别满足，不推未列途径
theorem charterNotBusiness (m : Nat) (ext : Bool) :
    (mayTakeFunds true true true m ext ↔ m≤12 ∨ ext) ∧
    (nameAllowed true false false ∧ ¬mayTakeFunds true true false 1 false) ∧
    (nameAllowed false true true ∧ ¬mayTakeFunds false false false 0 false) := by
  simp [nameAllowed,mayTakeFunds]

def eligibleVoter (age tenure : Nat) (pastYear memberRole : Bool) :=
  memberRole ∧ age≥18 ∧ (pastYear=true → tenure≥3)
def changeField (votes : Nat) (approved : Bool) :=
  20<2*votes ∧ approved
--@ 38081 38083 38184 38082 | 成立逾一年的社，18岁入会满三月者可投，改变职业准入条件仍须出席有权20人中过半及书面监管核准 | 本州自然人成员一人一票，余19人十票赞成，合式通知且人数足，测试第20人能否投决定票及修正生效
theorem changingField (age tenure : Nat) (approved : Bool) :
    (eligibleVoter age tenure true true ∧ changeField 11 approved ↔
      18≤age ∧ 3≤tenure ∧ approved) ∧ ¬changeField 10 true ∧
    ¬eligibleVoter 17 12 false true ∧ eligibleVoter 19 1 false true := by
  simp [eligibleVoter,changeField,and_assoc]

def annualCalendar (report meeting posted : Nat) :=
  report≤30 ∧ meeting≤120 ∧ posted+7≤meeting
--@ 38083 38099 38184 | 自十二月最后营业日计，年报可早于年会90日截止，最晚年会须最迟第113日全网点张贴 | 财年终点为0，非日历年末推算，细则取最迟年会，其他通知及报表内容合规，张贴持续到会
theorem latestPosting (report posted : Nat) :
    (annualCalendar report 120 posted ↔ report≤30 ∧ posted≤113) ∧
    ¬annualCalendar 31 120 100 ∧ ¬annualCalendar 30 120 114 := by
  unfold annualCalendar; omega

def committeeSeats (directors audit loans outsiders : Nat) :=
  7≤directors ∧ 3≤audit ∧ audit≤5 ∧ 3≤loans ∧ loans≤5 ∧
  outsiders<loans ∧ audit+(loans-outsiders)≤directors
--@ 38084 38087 | 七人董事会选五人审计与五人信贷，若信贷席位中其余全为董事，外部成员恰须三至四人 | 审计全为董事，信贷至少一董事且不与审计重叠，假定存在足额其他合格候选，此为席位计数可行性
theorem auditSeparation (outside : Nat) :
    (committeeSeats 7 5 5 outside ↔ 3≤outside ∧ outside≤4) ∧
    committeeSeats 7 3 4 0 ∧ ¬committeeSeats 6 3 3 0 := by
  unfold committeeSeats; omega

def hearingPresence (inRoom remote : Nat) (simultaneous : Bool) :=
  inRoom + if simultaneous then remote else 0
def personalLoan (committee present yes : Nat) :=
  2*committee≤3*present ∧ yes=present
--@ 38085 38087 38089 | 五人信贷委员会现场三人加一远程，四人一致可批个人贷款，远程缺席或投反对各自失败 | 有效同时互听，细则无禁，未委托，书面审批及担保、借款利益已满足，非不动产抵押
theorem remoteQuorum (hear : Bool) (yes : Nat) :
    (personalLoan 5 (hearingPresence 3 1 hear) yes ↔ hear ∧ yes=4) ∧
    ¬personalLoan 5 5 4 ∧ personalLoan 3 2 2 := by
  cases hear <;> simp [personalLoan,hearingPresence]

def directorVacancy (lostMembership bankrupt : Bool) := lostMembership ∨ bankrupt
def expulsion (convicted habitual notice opportunity : Bool) :=
  (convicted ∨ habitual) ∧ notice ∧ opportunity
--@ 38084 38086 | 个人破产可自动离董事会，不等于无需程序即可开除成员；刑事定罪另可暂停 | 现任董事，个人救济令已入，未获清偿恢复，无其他事由，停权不推等于除名
theorem officeAndMembership (notice opportunity : Bool) :
    directorVacancy false true ∧
    (¬expulsion true false notice opportunity ↔ ¬notice ∨ ¬opportunity) ∧
    ¬expulsion false false true true ∧ directorVacancy true false := by
  cases notice <;> cases opportunity <;> simp [directorVacancy,expulsion]

def netExit (held owed available : Nat) := min available (held-owed)
--@ 38086 | 除名时先抵欠再按可用余额顺序支付，若先退出者净额70，后者净额30在可用额71至99时只获部分 | 两名顺序确定，前者存100欠30，后者存30无欠，按依次给付模型，不免超额债务
theorem orderedExit (cash : Nat) :
    let first := netExit 100 30 cash
    let later := netExit 30 0 (cash-first)
    (0<later ∧ later<30 ↔ 71≤cash ∧ cash≤99) := by
  unfold netExit; omega

def timelyAudit (assets elapsed : Nat) (outsideQualified : Bool) :=
  elapsed≤3 ∧ (assets>5000000 → outsideQualified=true)
def monthlyCommittees (audit investment credit : Nat) (creditExists : Bool) :=
  audit≥1 ∧ investment≥1 ∧ (creditExists=true → credit≥1)
--@ 38088 38089 38090 | 资产恰500万美元不触发本项外部会计师门，加一美元触发，月会义务不因三年检查频率而消失 | 另有年度审计，独立执业人员要求仅测第16节，在无信贷委员会时仅去该组月会
theorem auditThreshold (assets : Nat) :
    (timelyAudit assets 3 false ↔ assets≤5000000) ∧
    ¬timelyAudit 5000001 4 true ∧ monthlyCommittees 1 1 0 false ∧
    ¬monthlyCommittees 1 0 1 true ∧ ¬monthlyCommittees 1 1 0 true := by
  simp [timelyAudit,monthlyCommittees]

def dualRole (secondCredit grandfather permit : Bool) := grandfather ∨ (¬secondCredit ∧ permit)
def officerPair (president clerk treasurer : Nat) (clerkOnBoard : Bool) :=
  president≠treasurer ∧ clerkOnBoard ∧ (clerk=treasurer → clerk≠president)
--@ 38087 38091 | 非历史保留董事可凭有效书面许可兼储蓄银行职，同一许可证不能解除双信用合作社董事禁令；社内总裁兼财务主管另禁 | 1975年1月1日后，持证指程序和公益理由齐，原社兼书记及财务主管可行，未核联邦兼职限制
theorem outsideOffices (permit : Bool) :
    (dualRole false false permit ↔ permit) ∧ ¬dualRole true false true ∧
    officerPair 1 2 2 true ∧ ¬officerPair 1 2 1 true ∧ ¬officerPair 1 2 2 false := by
  simp [dualRole,officerPair]

def serviceExpense (itemized board : Bool) (paid incurred : Nat) :=
  itemized ∧ board ∧ paid≤incurred
def benefitReimbursement (eligible : Bool) (paid netCost : Nat) :=
  ¬eligible ∧ paid≤netCost
--@ 38093 38098 | 董事服务不得领报酬，实支费用与无法参加团体福利的补偿适用不同上限 | 两类独立请求，实支125经书面逐项及董事核准，后续另报，团体个人净额90，无另行规章调整
theorem reimbursementCaps (amount : Nat) :
    (serviceExpense true true amount 125 ∧ ¬benefitReimbursement false amount 90 ↔
      amount≥91 ∧ amount≤125) ∧ ¬serviceExpense true false 60 125 := by
  simp [serviceExpense,benefitReimbursement]; omega

def defaultOfficer (expressOther knows willful otherPenalty : Bool) :=
  ¬expressOther ∧ knows ∧ willful ∧ ¬otherPenalty
def sanctionPair (fine months : Nat) := fine≤1000 ∧ months≤12
--@ 38094 38095 38096 | 社未报保证保险合规证明时，财务主管兜底不作为罚则取决于未转授、明知故意且无身份专罚 | 固定有担保义务和公司漏报，无主管本人独立义务、帮助或行为，金额与月份仅本条上限可并处
theorem bondOmission (delegated specific : Bool) :
    (defaultOfficer delegated true true specific ↔ ¬delegated ∧ ¬specific) ∧
    ¬defaultOfficer false true false false ∧ sanctionPair 1000 12 ∧ ¬sanctionPair 1000 13 := by
  simp [defaultOfficer,sanctionPair]

def advanceCost (bylaw repay adverse : Bool) := bylaw ∧ repay ∧ ¬adverse
def insurancePower (current formerly coveredCapacity : Bool) :=
  (current ∨ formerly) ∧ coveredCapacity
--@ 38097 | 前任人员职务风险保险权限可在赔偿不准时保留，预付另需返还承诺 | 请求事项已裁定不符善意合理相信最佳利益，细则通常授权；仅测购买权限，保险人实际理赔另判
theorem coverageAndAdvance (repay : Bool) :
    insurancePower false true true ∧ ¬advanceCost true repay true ∧
    (advanceCost true repay false ↔ repay) := by
  simp [insurancePower,advanceCost]

def conditionRight (shares : Nat) (reasonable : Bool) := shares≥1 ∧ reasonable
def balanceCopy (depositor request : Bool) := depositor ∧ request
--@ 38081 38103 38104 38099 38100 | 获准社区发展社可有无股存款人，其索资产负债表副本与成员查阅财务状况表的明示路径分离 | 仅存款无股份，不推定所有披露权限缺失，成员路径固定合理目的请求
theorem depositorWithoutShare (shares : Nat) :
    (balanceCopy true true ∧ ¬conditionRight shares true ↔ shares=0) ∧
    conditionRight 1 true ∧ ¬balanceCopy false true := by
  simp [conditionRight,balanceCopy]

def slipMove (age : Nat) (filmed : Bool) :=
  (2≤age ∧ filmed=true) ∧ age<6
--@ 38101 | 提款凭条过两年妥善微摄后可销原件，第三年之前仍未进入异地存放原件的明示窗口 | 以整周年计，制作与末次记账同日，保存微件至六年，其他记录不适用该销毁例外
theorem keepTheImage (age : Nat) :
    (slipMove age true ∧ age<3 ↔ age=2) ∧ ¬slipMove 3 false ∧ ¬slipMove 6 true := by
  simp [slipMove]; omega

def memberTransfer (shares : Nat) (incidental usual : Bool) :=
  1≤shares ∧ (incidental ∨ usual)
def class53 (memberRole lowIncomeApproved custodialLoan : Bool) :=
  memberRole ∨ lowIncomeApproved ∨ custodialLoan
--@ 38081 38106 38131 | 非成员虽因主要服务低收入人群的社持合格账户而享资金可用期政策披露路径，仍不能仅凭账户要求成员证券转让担保 | 个人非政府单位，低收入服务由董事会认定且账户类型合格，披露限指定票据，证券转让担保是可为
theorem servicesNotMembership (shares : Nat) :
    (class53 false true false ∧ ¬memberTransfer shares false true ↔ shares=0) ∧
    class53 false false true ∧ ¬memberTransfer 1 false false := by
  simp [class53,memberTransfer]

def acceptedOrganization (total assets own insured : Nat) (supplement : Bool) :=
  4*total≤assets ∧ (own≤insured ∨ supplement)
--@ 38104 | 组织成员合计25%和单一存款人超联邦保险须另保是两道独立门 | 假定适用末段的NCUA承保社，资产已定，本例金额为假定同单位，补充保险覆盖全部超额
theorem dualDepositLimits (total own : Nat) :
    (acceptedOrganization total 1000 own 80 false ↔ total≤250 ∧ own≤80) ∧
    acceptedOrganization 250 1000 81 80 true ∧
    ¬acceptedOrganization 251 1000 79 80 true := by
  simp [acceptedOrganization]; omega

def termFunding (months lead : Nat) (written : Bool) :=
  written ∧ months≥3 ∧ 30≤lead ∧ lead≤45
--@ 38104 38107 | 定期账户合格的组织总量不能代替最低三月及满期前寄送通知30至45日窗口 | 董事已定书面计划，其余内容完备，无超保问题，提前日数按邮寄而非收件计
theorem maturityLetter (months lead : Nat) :
    (acceptedOrganization 250 1000 60 80 false ∧ termFunding months lead true ↔
      3≤months ∧ 30≤lead ∧ lead≤45) ∧
    ¬termFunding 6 46 true ∧ ¬termFunding 6 29 true := by
  simp [acceptedOrganization,termFunding]

def ageService (age : Nat) := age≤18 ∨ 65≤age
def minorPayment (age : Nat) (policy : Bool) := age<18 ∧ policy
def capacityBy63 (age : Nat) (accepted enrolled : Bool) :=
  age<18 ∧ (accepted ∨ enrolled)
--@ 38081 38083 38109 38118 38137 | 65岁以下的适格成年成员能投票且享年龄免基本费的交集恰18岁，17岁可依社政策取款且有特定助学合同能力仍无票 | 固定自然人已入会三月、社满一年，符合账户选择告知与举证，学生已获高校录取，未把第63节延至普通交易
theorem eighteenthBirthday (age : Nat) (h : age<65) :
    (eligibleVoter age 4 true true ∧ ageService age ↔ age=18) ∧
    (minorPayment 17 true ∧ capacityBy63 17 true false ∧
      ¬eligibleVoter 17 4 true true ∧ ageService 17) ∧ ¬minorPayment 18 true := by
  simp [eligibleVoter,ageService,minorPayment,capacityBy63]; omega

def pairedAccount (first second : Nat) (spouse : Bool) :=
  (ageService first ∧ (spouse ∨ ageService second)) ∨
  (ageService second ∧ (spouse ∨ ageService first))
--@ 38109 38115 | 双人共同账户受保护域在非配偶时为两人年龄均合格，配偶时为至少一人合格，切换影响恰为年龄资格异或 | 一名社员开联名户，均为自然人，家庭用途，合格一方均愿主张且已告知举证，每人尚有额度，不由共同提款推入会
theorem spouseExpansion (a b : Nat) :
    (pairedAccount a b true ∧ ¬pairedAccount a b false ↔
      (ageService a ∧ ¬ageService b) ∨ (¬ageService a ∧ ageService b)) := by
  unfold pairedAccount ageService
  simp
  omega

def eligibleJoint (age1 age2 : Nat) (spouse proof household : Bool) :=
  pairedAccount age1 age2 spouse ∧ proof ∧ household
--@ 38109 | 65岁与35岁搭配时婚姻关系可能改变联名资格，65岁与18岁可各自过年龄门 | 合格个人各自持有未用选择权，一方合格时可提供证明，未举证仍未获保护
theorem familyEvidence :
    eligibleJoint 65 35 true true true ∧ ¬eligibleJoint 65 35 false true true ∧
    ¬eligibleJoint 65 35 true false true ∧ ¬eligibleJoint 65 35 true true false ∧
    eligibleJoint 65 18 false true true := by
  simp [eligibleJoint,pairedAccount,ageService]

def beneficiaryRelease (trustees dead : Nat) (otherNotice : Bool) :=
  (trustees=1 ∨ trustees=2) ∧ trustees=dead ∧ ¬otherNotice
def funeralAcceptance (regulated : Bool) := regulated=true
--@ 38108 38109 38117 | 一般信托储蓄年龄门看受托人而非未成年受益人，双受托人死一尚不能用全故后的支付路径；合规殡葬信托另有受理授权 | 年龄例一受托人，双人例已披露受益人姓名住址，无其他书面条款通知，殡葬账户是否属免收费另判
theorem separateTrustQuestions (age : Nat) :
    (ageService age ∧ ¬ageService 35 ↔ age≤18 ∨ age≥65) ∧
    ¬beneficiaryRelease 2 1 false ∧ beneficiaryRelease 2 2 false ∧
    ¬beneficiaryRelease 1 1 true ∧ funeralAcceptance true := by
  simp [ageService,beneficiaryRelease,funeralAcceptance]

def pensionRoute (approved permitted legal : Bool) := approved ∧ permitted ∧ legal
def beneficiaryTerm (listed designated : Bool) := listed ∧ designated
--@ 38111 38112 | 列举退休账户指定受益人条款与信用合作社能否受托是两门，受托人不合格不自动改以相反遗嘱 | 独立已设有效408(a)安排，受益人指定合式，另拟由本社承接，计划准许投资本社但缺监管批准例，无联邦争议
theorem testamentaryDifference (commission : Bool) :
    (beneficiaryTerm true true ∧ ¬pensionRoute commission true true ↔ ¬commission) ∧
    ¬pensionRoute true false true := by
  simp [beneficiaryTerm,pensionRoute]

def studyDeposit (assets deposits : Nat) (discriminates : Bool) :=
  5*deposits≤assets ∧ ¬discriminates
def studyLoan (familyMember guarantee : Bool) := familyMember ∧ guarantee
--@ 38113 38137 | 家庭成员关系满足助学贷款资格路径时，担保贷款专用募集计划仍不得歧视其他合格申请人，资金上限20% | 主管核准书面计划，唯一用途，限定条文字面指定担保机构且确有担保，不断言当前存在可用项目或须核贷
theorem equalAccessPlan (deposits : Nat) :
    (studyLoan true true ∧ studyDeposit 500 deposits false ↔ deposits≤100) ∧
    ¬studyDeposit 500 99 true ∧ ¬studyDeposit 500 101 false := by
  simp [studyLoan,studyDeposit]; omega

def rentalAccount (properTrust creditorProtected successor : Bool) :=
  properTrust ∧ creditorProtected ∧ successor
--@ 38114 | 住宅押金信托既须排房东债权追及又须可转后手，只有一项不能满足开户条款 | 假设符合186章15B第3款a项，比较止赎债权人与继受人角色，未判房东对承租人另负的利息义务
theorem foreclosureVsTransfer (s : Bool) :
    (rentalAccount true true s ↔ s) ∧ ¬rentalAccount true false true ∧
    ¬rentalAccount false true true := by
  simp [rentalAccount]

def deceasedPayment (total days : Nat) (demand spouse spouseRecipient : Bool) :=
  total≤10000 ∧ 30≤days ∧ ¬demand ∧ spouse=spouseRecipient
def jointClear (attached contrary : Bool) := ¬attached ∧ ¬contrary
--@ 38120 38115 | 单名死亡小额支付的万元总额与配偶优先门不能套给联名生存人，后者另审扣押和书面处分通知 | 单名例过31日有死亡证和账户凭据，非配偶收款人固定为最近亲，未有遗产管理人请求，联名例无其他障碍
theorem deathClassification (total : Nat) :
    (jointClear false false ∧ ¬deceasedPayment total 31 false true true ↔ 10000<total) ∧
    ¬deceasedPayment 5000 31 false true false ∧ deceasedPayment 5000 31 false false false ∧
    ¬jointClear false true := by
  simp [jointClear,deceasedPayment]

def duplicateShield (papers id priorNotice : Bool) := papers ∧ id ∧ ¬priorNotice
def unlawfulWaiverVoid (agreement unlawful : Bool) := agreement ∧ unlawful
--@ 38123 38124 | 遗失凭证依法补发的保护对预先书面通知受让人有例外，事先约定违法出示付款免责又属无效 | 合式申请含公证、无转让声明及赔偿承诺，例外只说可能负责，后一场景另为非法出示付款
theorem passbookExceptions (notice : Bool) :
    (¬duplicateShield true true notice ∧ unlawfulWaiverVoid true true ↔ notice) ∧
    ¬duplicateShield true false false ∧ ¬unlawfulWaiverVoid true false := by
  cases notice <;> simp [duplicateShield,unlawfulWaiverVoid]

def offsetHeld (acquired collection possession : Nat) (taken : Bool) :=
  acquired≤collection ∧ (taken=true → acquired≤possession)
--@ 38125 | 接管日提前锁定抵销权，接管后至催收诉讼开始期间取得并持有者只过普通时点门 | 固定连续持有、无更早禁令，接管第10日催收第30日，日期代表各事件时点，余款不得作反向判决另计
theorem frozenOffset (acquired : Nat) :
    (offsetHeld acquired 30 10 false ∧ ¬offsetHeld acquired 30 10 true ↔
      10<acquired ∧ acquired≤30) := by
  simp [offsetHeld]; omega

def notifyLoss (defaulted moved sent : Bool) (loss : Nat) :=
  if defaulted && moved && !sent then loss else 0
def securityPower (pledged officer : Bool) := pledged ∧ officer
--@ 38126 38128 | 授权人员可因违约划转质押账户仍须及时寄送法定通知，漏送实际损害不以转款额替代 | 非TILA消费信贷，转本社减债，平信经第一级邮件或电子邮件至已知末址，损害证据固定
theorem noticeIndependent (loss : Nat) (sent : Bool) :
    (securityPower true true ∧ notifyLoss true true sent loss>0 ↔ ¬sent ∧ loss>0) ∧
    notifyLoss true false false 70=0 := by
  cases sent <;> simp [securityPower,notifyLoss]

def adverseException (process party bond fiduciary threatened : Bool) :=
  (process ∧ party) ∨ bond ∨ (fiduciary ∧ threatened)
--@ 38129 | 不利请求仅有受托关系仍不足，单方宣誓路径另须即将侵占的合理根据，法院程序与合格保证另列 | 送达须适格法院且记名人或代表为案方，宣誓材料合式，只测不必承认条款的例外
theorem competingClaim (danger : Bool) :
    (adverseException true false false true danger ↔ danger) ∧
    adverseException false false true false false ∧ adverseException true true false false false := by
  simp [adverseException]

def reduction (assets accounts : Nat) (approved : Bool) := assets<accounts ∧ approved
def allocateExcess (realized : Nat) := min (realized-750) 250
--@ 38130 | 资产按750核减原账户1000后，实现额超750才开始返还，达到1000后按原减额封顶 | 假定主管认可申请、法院已裁减，按合计值，未有后续最终和解金额令，不按人数硬分
theorem recoveryCap (realized : Nat) :
    reduction 750 1000 true ∧ ¬reduction 1000 1000 true ∧
    (allocateExcess realized>0 ↔ realized>750) ∧
    (allocateExcess realized=250 ↔ 1000≤realized) := by
  unfold reduction allocateExcess; simp; omega

-- The two fee decisions are historical, in cents. We compare a
-- hypothetical posted amount with both ceilings. No fee is mandatory.
def processingLimit (posted agency : Nat) := min posted agency
def validReturned (maker household rejected : Bool) :=
  ¬maker ∧ household ∧ rejected
--@ 38109 38119 | 家庭账户特定退票即便列于收费表也受直接成本门，按2024与2025两期决定比较，取表价与法定上限较低者恰在表价不超714美分时不变 | 同一收款人非出票人，出票账户不存在，已选年龄账户，不涉本户透支，比较2025年1月与2026年1月，其他法不计
theorem processingUpdate (posted : Nat) :
    validReturned false true true ∧ ¬validReturned true true true ∧
    (processingLimit posted 824=processingLimit posted 714 ↔ posted≤714) ∧
    processingLimit 750 824=750 ∧ processingLimit 750 714=714 := by
  simp [validReturned,processingLimit]; omega

def increments (before after posted : Nat) :=
  processingLimit posted before - processingLimit posted after
--@ 38119 | 同一明示费表下2025年上限下调的最大模型差额为110美分，仅在表价至少824美分时取到 | 严格限两年度监管决定交集事实，比较最高可列范围，未断定实际收费改变
theorem fullReduction (posted : Nat) :
    increments 824 714 posted≤110 ∧ (increments 824 714 posted=110 ↔ 824≤posted) := by
  unfold increments processingLimit; omega

def cashThreshold (liquid assets : Nat) := 20*liquid≥assets
def freeToLend (cash liquidBills longBonds : Nat) :=
  cashThreshold (cash+liquidBills) (1000+longBonds)
--@ 38133 38148 38157 | 可投资美国债券不等于可入流动储备，四年与六年期同额10替换可跨过5%放贷禁令 | 资产总计1000，除现金和该笔债券外其余不计储备，绝对拥有并控制，六年期不另落其他类别
theorem maturityAndLiquidity (cash : Nat) :
    (freeToLend cash 10 0 ∧ ¬freeToLend cash 0 0 ↔ 40≤cash ∧ cash≤49) ∧
    cashThreshold 50 1000 := by
  unfold freeToLend cashThreshold; omega

def classFirst (budget p s : Nat) := p≤budget ∧ budget<p+s
def smallerFirst (budget p s : Nat) := s<p ∧ s≤budget ∧ budget<p+s
--@ 38133 38089 | 两件信贷委员会已核准申请，一大额个人一小额非个人，按类别优先与按金额优先的严格首选冲突当且仅当大额可付而总额不足 | 两件均不可拆，个人贷款书面全票门已满足，非个人另获必要批准，流动性充足，固定大者100小者60，比较两种假设算法未判断法律优先
theorem twoPriorities (available : Nat) :
    personalLoan 5 4 4 ∧
    (classFirst available 100 60 ∧ smallerFirst available 100 60 ↔
      100≤available ∧ available≤159) ∧ ¬smallerFirst 160 100 60 := by
  unfold personalLoan classFirst smallerFirst; omega

def payDividend (collected previous expenses loanReserve investmentReserve proposal : Nat) :=
  proposal+expenses+loanReserve+investmentReserve≤collected+previous
def releaseReserve (carried required : Nat) := carried-required
--@ 38102 38152 38156 | 贷款准备按会计规则或主管指令、非流动列举投资跌价差按5%计后，可供分红余额须先扣两项，可转超额另算 | 本期已收500，费用含利息200，前期净未分配50，投资账市差400且非特殊股票基金，贷款另需90，无重复拨回
theorem collectedEarnings (proposal : Nat) :
    (payDividend 500 50 200 90 (400*5/100) proposal ↔ proposal≤240) ∧
    releaseReserve 108 90=18 ∧ releaseReserve 20 20=0 := by
  unfold payDividend releaseReserve; omega

def memberLimit (base pledged : Nat) := max (base/5) 10000 + pledged
def countedObligations (direct surety home : Nat) (first resident : Bool) (families : Nat) :=
  direct+surety+(if first=true ∧ resident=true ∧ families≤4 then 0 else home)
--@ 38134 38152 | 会员总负债加担保，首顺位自住四户贷款排除而五户计入，准备金基数五万以内均走一万元底线再加质押 | 普通自然人成员，基数含法定贷款准备、投资准备、未分配及其他盈余，质押2000，年会限额不更紧
theorem firstLienExclusion (base families : Nat) (low : base≤50000) :
    (countedObligations 9000 3000 8000 true true families≤memberLimit base 2000 ↔ families≤4) ∧
    countedObligations 9000 3000 8000 false true 1=20000 := by
  simp [countedObligations,memberLimit]
  split <;> omega

def mortgageCategory (primary caution : Bool) := primary ∧ ¬caution
def leaseBranch (maturity expiry : Nat) := maturity+5≤expiry
--@ 38139 38140 37890 37895 | 银行与信用合作社列举租赁权益均检查到期后五年，谨慎追加且相对低值担保另排出抵押分类 | 只测列举分支，按整周年，假定无其他土地权益和银行额外例外，不以租期本身断定主要担保
theorem qualifyingLease (term expiry : Nat) :
    (leaseBranch term expiry ∧ mortgageCategory true false ↔ term+5≤expiry) ∧
    ¬leaseBranch 20 24 ∧ leaseBranch 20 25 ∧ ¬mortgageCategory false true := by
  simp [leaseBranch,mortgageCategory]

def bankConstructionExclusion (months exposure capital : Nat) (takeout : Bool) :=
  months≤36 ∧ takeout ∧ exposure≤capital
--@ 37890 37895 | 银行商业建筑贷款36月与全款承接条件之外另限资本总量，互助储蓄银行资本按盈余账户而非附加未分配利润 | 无监管调整，有效且有资力完工承接人，假设无其他担保分类例外，分开限额与分类事实
theorem constructionCeiling (amount : Nat) :
    (bankConstructionExclusion 36 amount 1000 true ↔ amount≤1000) ∧
    ¬bankConstructionExclusion 37 900 1000 true ∧
    ¬bankConstructionExclusion 36 900 1000 false := by
  simp [bankConstructionExclusion]

def singleBorrower (amount months collateral : Nat) :=
  amount≤200 ∨ ((amount≤250 ∨ (amount≤1000 ∧ months≤36)) ∧ amount-200≤collateral)
--@ 37898 37890 | 本金资本1000时单一普通借款人超20%部分全额由美国债务担保，过三年仅可至25%，不超过三年可至100% | 按借款票据日期算整月，普通义务已合并，无特别排除，担保足按同值
theorem maturityUplift (amount : Nat) :
    (singleBorrower amount 36 800 ∧ ¬singleBorrower amount 37 800 ↔
      251≤amount ∧ amount≤1000) ∧ ¬singleBorrower 251 36 50 := by
  unfold singleBorrower; omega

def policyReview (annual written aggregate : Bool) (cu : Bool) :=
  annual ∧ written ∧ (cu=true → aggregate=true)
def loanInspection (days : Nat) (tax : Bool) :=
  if tax then days≤181 else days≤91
--@ 37896 37897 38140 38142 | 两类贷款政策均须年度审查核准，合作社还明列总额，违约检查时钟在假定银行120日政策下对本金税款出现反向差异 | 同日违约不同档案，银行检查符合其他政策，合作社91日及181日，持续违约，未断定银行总额可忽略
theorem inspectionCrossing (days : Nat) :
    policyReview true true false false ∧ ¬policyReview true true false true ∧
    (days≤120 ∧ ¬loanInspection days false ↔ 92≤days ∧ days≤120) ∧
    (loanInspection days true ∧ ¬days≤120 ↔ 121≤days ∧ days≤181) := by
  simp [policyReview,loanInspection]; omega

def participating (originator memberRole allowedType : Bool) :=
  if originator then memberRole=true else allowedType=true
def listedPartner (bank insurer federalCU : Bool) (credit : Bool) :=
  bank ∨ insurer ∨ (credit ∧ federalCU)
--@ 38141 38146 38147 37894 | 麻州房产参与贷款由合作社发起须会员，银行发起下合作社按已准类型参与不套66节，双方一般权限均列保险公司 | 借款人是原始付款义务人，银行发起例符合65A半第c款，固定地址及其余贷款门，未由一般权限推翻地理规定
theorem participationRoutes (memberRole : Bool) :
    (participating false memberRole true ∧ ¬participating true memberRole true ↔ ¬memberRole) ∧
    listedPartner false true false true ∧ listedPartner false true false false ∧
    ¬participating false true false := by
  simp [participating,listedPartner]

def adjustmentDates (months days : Nat) := 6≤months ∧ 30≤days
--@ 38140 38145 | 自住首押购房浮息贷款相邻调整间隔与提前通知分别最低六月和30日，协议不得以更长一端抵消另一端 | 四户以内，第一留置权，按主管规则其他内容齐，负摊销许可另看
theorem noOffsetInTiming (m d : Nat) :
    (adjustmentDates m 30 ∧ adjustmentDates 6 d ↔ adjustmentDates m d) ∧
    ¬adjustmentDates 7 29 ∧ ¬adjustmentDates 5 60 := by
  simp [adjustmentDates]

def reverseOwners (youngest families : Nat) (allOccupy approved : Bool) :=
  60≤youngest ∧ families≤4 ∧ allOccupy ∧ approved
def specialCounsel (gross median nonhome : Nat) :=
  2*gross<median ∧ nonhome<120000
def individualized (telephone video inPerson : Bool) (expanded : Bool) :=
  inPerson ∨ (expanded ∧ (telephone ∨ video))
--@ 38143 38144 37900 | 区域中位10万时额外范围严格低于5万且主宅外资产低于12万，两制度文字一致；合作社最年轻产权人须满60 | 四户以内全体自住，受托持有的受益人也按业主，固定合作社计划已准，无联邦项目附加年龄门
theorem strictDoubleThreshold (income outside age : Nat) :
    (specialCounsel income 100000 outside ∧ reverseOwners age 4 true true ↔
      income≤49999 ∧ outside≤119999 ∧ 60≤age) ∧
    ¬specialCounsel 50000 100000 0 ∧ ¬specialCounsel 1 100000 120000 := by
  simp [specialCounsel,reverseOwners]; omega

def changedGate (inScope general opt cert inPerson video phone expanded : Bool) :=
  general ∧ (inScope=true → opt ∧ cert ∧ individualized phone video inPerson expanded)
--@ 38143 38144 37900 | 新增同步视频与电话后，渠道门由拒转过恰须落在额外范围、一般通知与书面选择及及时证明全齐、未面谈且至少一种新增渠道成立 | 仅比较St.2024 c.88 §§11–12插词前后条文，不代表临时措施期间；信用社一般完成通知按65C，银行一般条件另作输入，不推合同效力
theorem channelDifference (scope general opt cert face video phone : Bool) :
    (changedGate scope general opt cert face video phone true ∧
      ¬changedGate scope general opt cert face video phone false ↔
      scope ∧ general ∧ opt ∧ cert ∧ ¬face ∧ (video ∨ phone)) := by
  unfold changedGate individualized
  simp only [Bool.false_eq_true, true_and, false_and, or_false]
  exact ⟨fun ⟨⟨g,h⟩,bad⟩ => by
    have hs : scope=true := by
      by_cases hs : scope=true
      · exact hs
      · exact False.elim (bad ⟨g, fun k => False.elim (hs k)⟩)
    obtain ⟨o,c,m⟩ := h hs
    have f : ¬face=true := fun i => bad ⟨g, fun _ => ⟨o,c,i⟩⟩
    exact ⟨hs,g,o,c,f,(m.resolve_left f).symm⟩,
    fun ⟨s,g,o,c,f,v⟩ => ⟨⟨g,fun _ => ⟨o,c,Or.inr v.symm⟩⟩,fun h => f (h.2 s).2.2⟩⟩

--@ 38143 38144 | 收入49999和资产119999的单人例，电话可使附加渠道门通过，缺一般完成通知时仍过不了 | 有效合格第三方咨询，写明选择、交割前书面证明与完成通知分别可核，不把缺证与未咨询混作同一事实
theorem phoneOnly (notice : Bool) :
    specialCounsel 49999 100000 119999 ∧ reverseOwners 62 1 true true ∧
    (changedGate true notice true true false false true true ↔ notice) ∧
    ¬changedGate true notice true true false false true false := by
  simp [specialCounsel,reverseOwners,changedGate,individualized]

def investAuthority (strong well rating : Bool) (votes directors : Nat) :=
  strong ∧ well ∧ rating ∧ 2*directors≤3*votes
def investmentAmount (requested authorized : Nat) := requested≤authorized ∧ requested≤20
--@ 38150 | 七董事审慎投资申请至少五票，合格评级与强管理足资本均须，申请20%不取代主管核定较低上限 | 额外资质及风险政策齐备，整数百分比，核定15%，年审仍要
theorem prudentStock (votes amount : Nat) :
    (investAuthority true true true votes 7 ∧ investmentAmount amount 15 ↔
      votes≥5 ∧ amount≤15) ∧ ¬investAuthority true true false 7 7 ∧
    ¬investmentAmount 21 25 := by
  simp [investAuthority,investmentAmount]; omega

def paidService (board proportional deemedProper : Bool) :=
  board ∧ (proportional ∨ deemedProper)
def nominee (fiduciary inState : Bool) := ¬fiduciary ∧ inState
--@ 38149 38151 | 董事会认定的合理集体服务费可不同于比例份额，批准采购托管服务仍不能以受托证券走自有证券代名登记 | 假定服务为共同保护资产，登记对象是本州住所合格代名公司，保管合规与损失责任另计
theorem paidButNotNominee (accepted : Bool) :
    (paidService true false accepted ∧ ¬nominee true true ↔ accepted) ∧
    nominee false true ∧ ¬paidService false true true := by
  simp [paidService,nominee]

def federalParity (insured federal rules barred : Bool) := insured ∧ federal ∧ rules ∧ ¬barred
def savingRaffle (soleDeposit equal : Bool) := soleDeposit ∧ equal
--@ 38153 38154 | 储蓄抽奖仅存款对价且各票等概率，只有联邦可做与保险资格不能替代本州实施规章，也不解除其他禁止 | 独立比较6A概括路径与6B定义，不叠设保险条件，抽奖另须满足联邦法与规则
theorem parityNotBlanket (equal : Bool) :
    (savingRaffle true equal ∧ ¬federalParity true true false false ↔ equal) ∧
    ¬savingRaffle false true ∧ ¬federalParity true true true true := by
  simp [savingRaffle,federalParity]

def personalCessation (bylaw secured : Bool) := bylaw ∧ ¬secured
def annualCharge (spent proposed report : Nat) := spent+proposed≤1000/10+30 ∧ report≤10
--@ 38158 38152 | 借款人死亡且细则允许，无其他担保的本人本票可适用停债；备用金年度额度与十日报告另算 | 储备及盈余合计1000，未用借款人供款30，已用70，背书或共同签票不单独排除，不处理超额对停债影响
theorem contingentFund (amount days : Nat) :
    (personalCessation true false ∧ annualCharge 70 amount days ↔ amount≤60 ∧ days≤10) ∧
    ¬personalCessation true true := by
  simp [personalCessation,annualCharge]; omega

def borrowAccount (account amount months : Nat) :=
  amount≤account ∧ months≤12
def priorSaleConsent (cash : Bool) (sold outstanding : Nat) := ¬cash ∨ 5*sold>outstanding
--@ 38159 38160 | 董事会按存款额借一年与出售贷款须事前书面批准的边界不同，非现金等价物仍触发审批 | 出借方为列举银行，年按整月，贷款总额500，现金出售过20%仅超额部分，追索准备另核
theorem obtainLiquidity (quantity : Nat) :
    (borrowAccount 120 quantity 12 ∧ priorSaleConsent true quantity 500 ↔
      101≤quantity ∧ quantity≤120) ∧ priorSaleConsent false 100 500 ∧
    ¬borrowAccount 120 10 13 := by
  simp [borrowAccount,priorSaleConsent]; omega

def fixedAssets (qual : Bool) (proposed shares retained : Nat) :=
  qual ∧ 20*proposed≤shares+retained
def facilityInvestment (approved : Bool) (amount necessary : Nat) :=
  approved ∧ amount≤necessary
--@ 38161 38164 | 固定资产5%免预批分母为股份加留存收益，中央流动性机构常规入会投资另须获准且不得超过必要额 | 适足资本，非特别出租物业，固定资产合计与入会资金属两案，不互用额度
theorem facilityNotFixed (amount : Nat) :
    (fixedAssets true amount 900 100 ∧ ¬facilityInvestment true amount 40 ↔
      41≤amount ∧ amount≤50) ∧ ¬facilityInvestment false 40 40 := by
  simp [fixedAssets,facilityInvestment]; omega

def salesPlanException (authorized licensed withinAgency : Bool) :=
  authorized ∧ licensed ∧ withinAgency
def referral (inquiry bonus : Bool) := inquiry ∧ ¬bonus
--@ 38162 38163 | 主管批准的特定储蓄银行寿险代理仅在许可证内享一般经营计划例外，未持牌柜员转介仍须成员主动询问且不得另奖 | 特定代理非经纪例，转至本社持牌代理，分离先决批准与销售行为
theorem narrowAgency (inScope inquiry bonus : Bool) :
    (salesPlanException true true inScope ∧ referral inquiry bonus ↔
      inScope ∧ inquiry ∧ ¬bonus) ∧ ¬salesPlanException true false true := by
  simp [salesPlanException,referral]

def effectiveCoverage (accepted directors : Bool) := accepted ∧ directors
def confirmationFiled (notice vote president clerk : Bool) :=
  notice ∧ vote ∧ president ∧ clerk
--@ 38165 38136 | 联邦承保同意后仍须董事核准取得保险，开业审查不替代收到书面承保证明后的双人认证送件 | 已依法申请并即时通知，收到书面保险确认后，其他前提齐；不倒置未来承保判断
theorem postCoverage (clerk : Bool) :
    (effectiveCoverage true true ∧ ¬confirmationFiled true true true clerk ↔ ¬clerk) ∧
    ¬effectiveCoverage true false ∧ ¬confirmationFiled true false true true := by
  simp [effectiveCoverage,confirmationFiled]

def consolidationVote (board yes cast : Nat) := 3*board≥2*9 ∧ 2*yes>cast
def liquidateVote (board yes entitled : Nat) := 3*board≥2*9 ∧ 2*yes>entitled
--@ 38166 38174 | 合并与清算董事均需六票，但20名有权出席者中仅14人投票时，8至10赞成只过合并会员门 | 九董事全员计算且各自已同意或建议，两种会议均合法，合并另一社及主管保险审批齐全，无代理争议
theorem abstentionsMatter (yes : Nat) :
    (consolidationVote 6 yes 14 ∧ ¬liquidateVote 6 yes 20 ↔ 8≤yes ∧ yes≤10) ∧
    ¬consolidationVote 5 14 14 := by
  unfold consolidationVote liquidateVote; omega

def disregardGeography (taken insurerTaken joint : Bool) := (taken ∨ insurerTaken) ∧ joint
def approvalExtra (insured approves : Bool) := insured=true → approves=true
--@ 38169 38166 | 接管且主管与保险人共认利益时可不计州内地域限制，不自动免成员社保险董事会书面批准 | 取主管接管、合并中有保险成员、按78节且无其他特则，利益判断不同于书面批准
theorem geographyAndApproval (interests written : Bool) :
    (disregardGeography true false interests ∧ ¬approvalExtra true written ↔
      interests ∧ ¬written) ∧ ¬disregardGeography false false true := by
  simp [disregardGeography,approvalExtra]

def combination (credits banks : Nat) := 1≤credits ∧ 1≤banks
def incorporationPermission (yes : Nat) (qualifies conditionalConsent : Bool) :=
  15<2*yes ∧ (qualifies ∨ conditionalConsent)
--@ 38167 38171 | 一社一互助储蓄银行可进跨类合并路径，外特许社转本州设立另查投票和资产，不合格资产可附期限处置 | 旧特许社有州内通常营业地，专会15人投票，主管附条件批准为输入，合并还须167I章程序
theorem twoBridges (yes : Nat) :
    combination 1 1 ∧ ¬combination 1 0 ∧
    (incorporationPermission yes false true ↔ yes≥8) ∧
    ¬incorporationPermission 15 false false := by
  simp [combination,incorporationPermission]; omega

def mutualBankPlan (lead notify mailing : Nat) :=
  lead≥120 ∧ notify≥90 ∧ mailing≥30
def federalCUPlan (mailing : Nat) := mailing≥14
--@ 38172 38173 | 互助银行转换提前120日送审及90日通知保险人后，会员邮寄提前14至29日仅达联邦信用合作社转换邮寄门 | 固定属指定保险社，两计划分别满足监管核准与披露等，不将会员票数或联邦法一并略过
theorem mailingDelta (lead : Nat) :
    (federalCUPlan lead ∧ ¬mutualBankPlan 120 90 lead ↔ lead≥14 ∧ lead≤29) ∧
    ¬mutualBankPlan 120 89 40 ∧ ¬mutualBankPlan 119 90 40 := by
  unfold federalCUPlan mutualBankPlan; omega

def retirementCharter (approvals : Nat) (regulator : Bool) :=
  approvals≥15 ∧ regulator
def protectsAnnuity (specifiedSupport : Bool) := ¬specifiedSupport
--@ 38175 38176 38177 | 14家合格信用社加一合格银行均获各自董事过半可过协会组织计数，年金普通债务保护不排列举扶养令 | 主管已批准细则，银行属本州特许，员工符合协会计划，第84节仅前段且不判断联邦税与执行法优先
theorem beyondCreditUnions (banks : Nat) :
    (retirementCharter (14+banks) true ↔ banks≥1) ∧
    ¬retirementCharter 15 false ∧ protectsAnnuity false ∧ ¬protectsAnnuity true := by
  simp [retirementCharter,protectsAnnuity]; omega

def siteChoice (county : Bool) (distance : Nat) := county ∨ distance≤100
def firstSite (listed reciprocal permission : Bool) :=
  listed ∧ reciprocal ∧ permission
def schools (branch federalCompliance : Bool) := branch ∧ federalCompliance
--@ 38178 38180 38170 38179 | 主营业地在纽约的外州联邦信用社首次入麻须明示互惠及批准，另县续设按麻州首个合格分行视作主办事处起算百英里，校内项目须守主管条件及联邦法 | 第8A节取2014年466版，首次仅一非167B分行，母法明准及主管公益等其他条件齐，教育项目不混作初设网点
theorem initialBranch (miles : Nat) :
    (firstSite true true true ∧ siteChoice false miles ∧ schools true true ↔ miles≤100) ∧
    ¬firstSite true false true ∧ ¬schools true false ∧ siteChoice true 101 := by
  simp [firstSite,siteChoice,schools]

def examineBranch (operates : Bool) := operates=true
def intervention (insolvent impaired hazard : Bool) := insolvent ∨ impaired ∨ hazard
def discretionaryOnly (violation hazard : Bool) := violation ∧ ¬hazard
--@ 38181 38182 38183 | 州内有分支即须登记并受检查，单纯未登记为可申请门，若同时有经营危险则必须申请禁令 | 外州社，检查确见违反且不资不抵债、不减资，州务卿以外由银行主管向最高司法法院申请，法院救济仍裁量
theorem branchEnforcement (hazard : Bool) :
    examineBranch true ∧ ¬examineBranch false ∧
    (discretionaryOnly true hazard ↔ ¬intervention false false hazard) ∧
    intervention false true false := by
  simp [examineBranch,discretionaryOnly,intervention]

-- G.L. c.167. Fix a locally chartered c.171 institution.
def netBank (primary exclusive : Bool) := primary ∨ exclusive
def cashPension (primary exclusive registered homeOffice : Bool) (d : Nat) :=
  ¬netBank primary exclusive ∧ registered ∧ homeOffice ∧ d≤2500
def leadBar (covered solely : Bool) := covered ∧ solely
--@ 37723 37802 37804 37810 | 州牌信用社主要网上经营足以阻断退休支票兑付门，不阻断协议副本义务或仅因潜在危险含铅材料而差别融资的禁令 | 本州居民足额身份证明，注册原网点无账户，政府退休福利支票，指定4-103(2)协议；购房贷款不涉其他核保理由，容许依法索取申请人或卖方持有的指定报告
theorem leadAndChecks (d : Nat) (p : Bool) :
    (cashPension p false true true d ↔ p=false ∧ d≤2500) ∧
    ¬cashPension true false true true 2500 ∧
    (let chapterBank := true; (chapterBank=true ∨ False) ∧ leadBar chapterBank true) ∧
    ¬cashPension false false true false 2500 := by
  simp [cashPension,netBank,leadBar]

def commissioned (appointee board : Bool) := appointee ∧ board
def certifiedReport (directed certified : Bool) := directed ∧ certified
def shield (cert correct justified details defense enforcement : Bool) :=
  cert ∧ (correct ∨ justified) ∧ ¬details ∧ ¬defense ∧ ¬enforcement
--@ 37805 37807 37808 | 董事会表决任命合格主管，按指示制成的自测报告获认证后须随纠正说明交检查，单报项目存在不失民事保护，披露结论或用作抗辩则失 | 住宅贷款配对测试，主管另须即时实名备案，固定普通州民事诉讼、非机关法定公开资料，未纠正时须书面合理善意判断无须纠正；不推失去保护即采纳
theorem matchedPairs (signed corrected justified details : Bool) :
    commissioned true true ∧ ¬commissioned true false ∧
    (certifiedReport true signed ↔ signed=true) ∧
    (shield signed corrected justified details false false ↔
      signed ∧ (corrected ∨ justified) ∧ details=false) ∧
    ¬shield true true false false true false ∧ ¬shield true true false false false true := by
  simp [commissioned,certifiedReport,shield]

def appealNotice (loans units : Nat) (occupied : Bool) := 5≤loans ∧ units≤4 ∧ occupied
def businessReview (extension : Bool) (day : Nat) := day≤if extension then 60 else 30
--@ 37730 37732 | 第五笔合格住宅贷款、四户自住触发拒绝时书面告知；两板未延长时第31至45日仅住宅尚可按时完成，若延长则第46至60日仅小企业尚可 | 贷款数按同一日历年本州合格住宅计，地点拒贷争议与不合理拒绝小企贷款分别及时提交；住宅45日未完成才依此视为穷尽，不推小企同效果
theorem reviewOverlap (loans d : Nat) :
    (appealNotice loans 4 true ↔ 5≤loans) ∧ ¬appealNotice 10 5 true ∧
    (d≤45 ∧ ¬businessReview false d ↔ 31≤d ∧ d≤45) ∧
    (45<d ∧ businessReview true d ↔ 46≤d ∧ d≤60) := by
  simp [appealNotice,businessReview]; omega

def bothReports (violation : Bool) (loss h : Nat) (reasonable da : Bool) :=
  (violation=true → reasonable ∧ da) ∧ (5000≤loss → h≤48)
--@ 37724 37725 | 短款五千且构成指定违法时，发现48小时内只报监管者仍欠地区检察官报告；短款不足不豁免指定违法报告 | 同时由高管发现，行长和司库书面同日报，合理期独立判断，限定第266章52至53A，故意违任一有200到1000罚金
theorem twoDestinations (h loss : Nat) (da : Bool) :
    (bothReports true 5000 h true da ↔ da ∧ h≤48) ∧
    (bothReports false loss 49 true false ↔ loss<5000) ∧
    ¬bothReports true 1 1 true false := by
  simp [bothReports]

def trustCharge (months : Nat) (deposit publicRisk : Bool) := 12<months ∧ (deposit ∨ publicRisk)
def reverseDecision (votes wd : Nat) := 3<2*votes ∧ wd≤5
--@ 37726 37727 | 背信指控仅有公信风险仍须最高刑逾一年始可暂停；无罪后独立查实疏忽另可暂停，三人组至少两票且五工作日内才翻转后一路决定 | 适格银行董事，风险经主管判断，书面送达，后案调查完成，区分裁量、终审定罪移职及司法救济
theorem separateSuspensions (months votes wd : Nat) :
    (trustCharge months false true ↔ months≥13) ∧
    ¬trustCharge 18 false false ∧
    (¬reverseDecision votes wd ↔ votes≤1 ∨ 6≤wd) := by
  simp [trustCharge,reverseDecision]; omega

def bankFine (days : Nat) (cause wilful : Bool) :=
  if cause && !wilful then 0 else 5*days
def securityFine (days : Nat) := 100*days
--@ 37749 37811 37812 | 信用社安防规则持续违反每日百元，报送失误有正当理由且非故意可免每日五元；未履行的高管通知满15日有个人风险 | 固定两种违反均已成立且同日数，安防合规期届满，报表为未交非修订，区分账簿规则与安防规则，不合计实际制裁
theorem enforcementRate (d : Nat) (cause wilful : Bool) :
    (0<d ∧ securityFine d=20*bankFine d cause wilful ↔
      0<d ∧ (cause=false ∨ wilful=true)) ∧
    (15≤d ∧ bankFine d true false=0 ↔ 15≤d) := by
  cases cause <;> cases wilful <;> simp [securityFine,bankFine] <;> omega

def earlyInvestigation (signers : Nat) (sworn : Bool) := 5≤signers ∧ sworn
def refusalRisk (summoned cause : Bool) := summoned ∧ ¬cause
--@ 37751 37806 37795 | 资本良好银行可适用十八月常规检查，五位存户宣誓申请仍须立即调查，被传证人有正当理由才退出无故拒绝门 | 排除第2条(d)及特别安排，书面逐明利益与理由，检查距今整17月，证人仅拒绝到场作证；召唤本身裁量
theorem unscheduled (n : Nat) (cause : Bool) :
    17<18 ∧ (earlyInvestigation n true ↔ 5≤n) ∧ ¬earlyInvestigation 6 false ∧
    (refusalRisk true cause ↔ cause=false) ∧ ¬refusalRisk false false := by
  simp [earlyInvestigation,refusalRisk]

def receiptLife (age : Nat) (notice final : Bool) :=
  6<age ∧ (¬notice ∨ final)
--@ 37775 37813 37728 | 检查会议确认书须七日内送，超六年处置仍受书面诉讼通知约束；与年报签字不同，无年报三名其他董事门 | 两名董事出席即签，附认证记录并向全员挂号寄送，周年取整且避开第六周年，保管令与主管同意齐，待证通知已实际收到
theorem distinctRecords (sent age : Nat) (final : Bool) :
    (sent≤7 ∧ receiptLife age true final ↔ sent≤7 ∧ 7≤age ∧ final) ∧
    ¬(3≤(2:Nat)) ∧ receiptLife 7 false false := by
  simp [receiptLife]; omega

def regulationWait (elapsed barred : Nat) := 90+barred≤elapsed
def listGates (listed : Bool) := (listed,listed)
--@ 37729 37733 | 社区再投资一般规则备案后过100日，禁正式开会逾10日仍未满等待期；未列名的州牌按揭银行同时缺养老金证券和法定存款资格 | 固定非紧急规则及其余程序，名单独立给定，按揭转付证券或支持债售给公共雇员系统、存款限第29章34及34A，不反推列名必获交易
theorem communityList (barred : Nat) :
    (¬regulationWait 100 barred ↔ 11≤barred) ∧
    listGates false=(false,false) := by
  simp [regulationWait,listGates]; omega

def recoverLoss (actual estimated cut : Nat) :=
  (min (actual-estimated) cut, actual-estimated-cut)
--@ 37748 | 资产损失另已下令减记时，实际回收仅超估值且超过减记额才有余入盈余 | 固定调查后损失超过储备且资产不足，唯一减记户仍在，未把贷款估价等同于全行资产估价
theorem residualSurplus (actual estimate cut : Nat) :
    (0<(recoverLoss actual estimate cut).2 ↔ estimate+cut<actual) ∧
    (recoverLoss actual estimate cut).1+(recoverLoss actual estimate cut).2=actual-estimate := by
  simp [recoverLoss]; omega

def delegation (regulator lender joint toOffice toBank : Bool) :=
  regulator ∧ lender ∧ joint ∧ toOffice ∧ toBank
--@ 37747 37809 | 即使主管已规定银行审计范围，过高房地产贷款专门估价仍须银行选一人及前二人选第三人，书面认证双送 | 固定主管已启动估价且指定第一人，银行付费，普通账簿范围及审计规制不能充当另两人指定或替代银行接收认证
theorem appraisalPanel (bank joint send : Bool) :
    (delegation true bank joint true send ↔ bank ∧ joint ∧ send) ∧
    ¬delegation true true false true true := by
  simp [delegation]

def onlineScope (depositor borrower personal : Bool) :=
  (depositor ∨ borrower) ∧ personal
def chargeNotice (grounds interest : Bool) (interval : Nat) := grounds ∧ interest ∧ 21≤interval
--@ 37765 37766 37767 | 仅有本州借款人的网上银行开展自然人家庭交易即进调查范围，发指控还须合理怀疑与公共利益，送达后听审间隔至少21日 | 假定本州开展业务、规章已确定行为类型，主管可查，信其已涉且符合公益则应启动，排除商业用途
theorem scrutiny (consumer grounds benefit : Bool) (gap : Nat) :
    (onlineScope false true consumer ↔ consumer=true) ∧
    (onlineScope false true consumer ∧ chargeNotice grounds benefit gap ↔
      consumer ∧ grounds ∧ benefit ∧ 21≤gap) ∧
    ¬chargeNotice true false 60 := by
  simp [onlineScope,chargeNotice]

def lateCap (violations : Nat) (final live : Bool) :=
  if final && live then 10000*violations else 0
--@ 37768 37769 37770 37771 | 听审查实每次千元上限与终局有效命令违反每次万元分计，后者超过前者当且仅当终局有效且十倍新次数大于原次数 | 书面停止令已送达，三十日内书面申请最高法院审查，由法院定中止，其他执法权保留，不推并罚或强制取上限
theorem twoCaps (initial later d : Nat) (final live : Bool) :
    (1000*initial<lateCap later final live ↔ final ∧ live ∧ initial<10*later) ∧
    (d≤30 ∧ lateCap later false live=0 ↔ d≤30) := by
  cases final <;> cases live <;> simp [lateCap] <;> omega

def ancillaryWait (extension refused : Bool) (d : Nat) :=
  ¬refused ∧ d≥if extension then 60 else 30
def eligibleSecret (privacy competition condition : Bool) := privacy ∨ competition ∨ condition
--@ 37772 37774 | 州储蓄银行附带业务不豁免时，延长审查仅在30至59日期间因等待本身改变结果；保密请求的竞争损害门独立 | 合法相关且无重大风险，延长时不附条件，拒绝单列，保密请求另随申请提，竞争风险须实质，符合仍由主管裁量
theorem silentExtension (d : Nat) (competitive : Bool) :
    (ancillaryWait false false d ∧ ¬ancillaryWait true false d ↔ 30≤d ∧ d<60) ∧
    ¬ancillaryWait true true 61 ∧ (eligibleSecret false competitive false ↔ competitive=true) := by
  simp [ancillaryWait,eligibleSecret]

def localBranch (stateCharter fed : Bool) := (stateCharter || fed,stateCharter)
def electronicLimit (otherwise : Nat) := min otherwise 50
--@ 37773 37789 37796 37797 37798 | 仅外州州牌与外州联邦银行对照，本州分行均登记、学生储蓄项目规则分流；州牌另有第40条检查及库房账册通行，两类转账责任均削至多五十 | 固定两家均实际开分行，第二输出仅表40、41及州主管项目条件，联邦项目遵联邦法；第2I(3)仅取1693g责任，排除其他依据
theorem branchComparison (d : Nat) :
    localBranch true false=(true,true) ∧ localBranch false true=(true,false) ∧
    (electronicLimit d<d ↔ 50<d) ∧ electronicLimit d≤50 := by
  simp [localBranch,electronicLimit]; omega

def equityApplication (insolvent impaired hazard law : Bool) :=
  (insolvent || impaired || hazard, law)
--@ 37799 37755 | 外州州牌经查资本受损即须申请禁令，即便未另违法；同一事实下州内银行即时接管是裁量，单纯违法也给接管依据 | 仅列破产、资本、危险、违法四项，主管见事实，法院保留禁令与接收人裁量，州内其他接管依据固定假
theorem actionLevels (capital violation : Bool) :
    (equityApplication false capital false violation).1=capital ∧
    ((capital || violation)=true ∧ (equityApplication false capital false violation).1=false ↔
      capital=false ∧ violation=true) ∧ equityApplication false true false false=(true,false) := by
  cases capital <;> cases violation <;> decide

def oldName (formation nameYear : Nat) := formation<1965 ∧ nameYear<1965
def inspectionFee (days : Nat) (extra : Bool) := 100*(days+if extra then 1 else 0)
--@ 37787 37788 | Bankers旧名须成立和已用名均早于1965，例外不排除因名称而查账，拒查多占不足一日也多百元 | 本州普通非银行公司，名作业务描述，无其他豁免，固定查账权按Bankers文字成立，日数按所占不同日计，不同时累算异项
theorem legacyBankers (f n d : Nat) :
    (oldName f n ↔ f≤1964 ∧ n≤1964) ∧ ¬oldName 1955 1965 ∧
    inspectionFee d true=inspectionFee d false+100 := by
  simp [oldName,inspectionFee]; omega

def authorizedClose (governor comm imminent : Bool) := governor ∨ comm ∨ imminent
def planVote (comm comptroller mayor council : Bool) := (comm ∨ comptroller) ∧ mayor ∧ council
--@ 37753 37754 | 工作日有权人员认定迫在眉睫风险即可自行关点，市公款参与重组却须主管或货币监理先批加市长及市议会同意 | 非周六，威胁限人员或财产，受影响网点可顺延次一营业日，嗣后须记原因时间；市官善意勤谨合法存款，限重组损失免责路径
theorem separateAuthorizations (threat mayor council : Bool) :
    (authorizedClose false false threat ↔ threat=true) ∧
    (planVote false true mayor council ↔ mayor ∧ council) ∧ ¬planVote false false true true := by
  simp [authorizedClose,planVote]

def postLienBar (knows notified later : Bool) := (knows ∨ notified) ∧ later
def disposal (court comm : Bool) := (court,comm)
--@ 37756 37757 37758 37786 | 接管知情或受通知后新垫款无留置；主管清算与保全人处置不动产在仅获主管许可时分流，前者须法院，异县另备案 | 固定持有人，新垫款无保全例外，州最高法院或法官令、主管所定条件均按相应批准计，异县为出售申请县异于地产所在县，证明副本送登记处
theorem controlOfSale (known mailed otherCounty : Bool) :
    (postLienBar known mailed true ↔ known ∨ mailed) ∧ ¬postLienBar true true false ∧
    disposal false true=(false,true) ∧
    ((disposal true false).1 ∧ otherCounty ↔ otherCounty=true) := by
  simp [postLienBar,disposal]

def resolution (named accepted paid : Bool) := (named,named && accepted,paid)
--@ 37759 37760 37761 | 受保银行指定联邦清算人可开启听证通知豁免，资产双重权属仍待接受；信用社联邦保险人即使不作接管人也可因赔付代位 | 第167A章适格FDIC银行，印封任命、另须请求确认，豁免仅限第26A条所列权力协助解决；另取NCUA受保信用社，代位依联邦范围
theorem insuranceStages (named accepted paid : Bool) :
    (resolution named accepted paid=(true,false,paid) ↔ named ∧ accepted=false) ∧
    resolution false accepted true=(false,false,true) ∧
    resolution true true false=(true,true,false) := by
  cases named <;> cases accepted <;> simp [resolution]

def supplement (lead months : Nat) := 15≤lead ∧ months≤6
--@ 37762 37763 37764 37784 | 资产表与债权表各双份，驳回诉期与补表及收支估值报告虽同六月，股息申请前补表另须提前十五天 | 同时接管持续，首次债权表已编并含驳回，驳回送达、上次补表及报告同日起算，月份取周年，债权公告另须连续三个月每周刊
theorem threeCalendars (m lead : Nat) :
    2+2=4 ∧ (m≤6 ∧ m≤6 ∧ ¬supplement lead m ↔ m≤6 ∧ lead≤14) ∧
    ¬supplement 15 7 := by
  simp [supplement]; omega

def spend (fund expenses : Nat) (approved certificate : Bool) :=
  if approved && certificate then fund-expenses else 0
def minorDividend (balance : Nat) (court : Bool) := balance≤500 ∨ court
--@ 37776 37777 37778 | 法院批准费用且发证支付后余额才供分派，未成年无已知监护人看存款五百门，不看本次股息，法院批准可越门 | 通知及债权期已过，固定仅此费用且足付，零表示暂不走已付分派路径，普通股息已获授权，支付对象本人或父母之一
theorem smallDividend (fund costs balance : Nat) :
    (0<spend fund costs true true ∧ minorDividend balance false ↔ costs<fund ∧ balance≤500) ∧
    spend fund costs false true=0 ∧ minorDividend 501 true ∧ ¬minorDividend 501 false := by
  simp [spend,minorDividend]; omega

def removalNotice (take mail limit : Nat) := take≤mail ∧ mail+60≤limit
--@ 37779 37780 37785 | 最高法院衡平程序下接管十日申请阻止继续，若同日发保管物挂号信且统一第70日取走期限，两时门同止 | 以接管为日零且寄件与申请均在此后同日，按信面日起至少六十日，未发临时禁令，不推法院必批准或最终取回结果
theorem boxNotice (d : Nat) (h : 0<d) :
    (removalNotice 0 d 70 ↔ d≤10) ∧ 1≤d := by
  unfold removalNotice; omega

def mailing (postal first weeks : Nat) := 30≤postal ∧ 30≤first ∧ 4≤weeks
def finalArchive (months : Nat) (court : Bool) := 72<months ∧ court
--@ 37781 37782 37783 | 清偿后股东会双通知须邮寄及首次刊出均提前三十日，四周连刊；最终分配令满十二月至超过六年前仅触发余款移交，不得走销档门 | 已清偿核准非股东债权、预留未领未付及付清费用，地址已知，同日起邮及刊，整月避开届满瞬间，销毁限主管所持清算文件与法院同意
theorem distributionEnd (lead m : Nat) :
    (mailing lead lead 4 ↔ 30≤lead) ∧ ¬mailing 30 29 4 ∧
    (12<m ∧ ¬finalArchive m true ↔ 13≤m ∧ m≤72) ∧ ¬finalArchive 84 false := by
  simp [mailing,finalArchive]; omega

-- Delineate scope of supervisory functions separately from their exercise.
def meetingFile (send publish : Nat) (correct both : Bool) :=
  send≤7 ∧ publish≤7 ∧ correct ∧ both
def dualFilings (commissioner clerkAsset clerkClaim : Bool) :=
  (commissioner && clerkAsset,commissioner && clerkClaim)
--@ 37775 37728 37762 37764 | 两项双处存档分别须在两处均存，不能以两份同处替代；年报真实性另计声明人以外签字，会议双寄期限亦独立 | 同一银行先正常经营后接管，主管及最高法院书记处分别存资产与债权清单，原表和补表各照办；固定未获豁免董事、声明人本人亦为董事
theorem copiesAndSignatures (other send mail : Nat) (clerk : Bool) :
    ((dualFilings true clerk true).1 ∧ (dualFilings true clerk true).2 ↔ clerk=true) ∧
    (3≤other+1 ∧ ¬3≤other ↔ other=2) ∧
    (meetingFile send mail true true ↔ send≤7 ∧ mail≤7) := by
  simp [dualFilings,meetingFile]; omega

def auditor (union prescribed : Bool) := (prescribed,union && prescribed)
def officerLiability (days : Nat) (account due : Bool) := 15≤days ∧ account ∧ due
--@ 37809 37749 37812 | 主管可对银行规定账簿审计并另为信用社设保管方式，安防标准必须制定；仅违反内部保管安排不当然触发高管报表责任 | 第二项限第6条信用社特别路径，内部故障与通知后应报未报分开，安防规则可要求周期书面报告，本例假定另已依法要求且通知有效
theorem custodyAndFiling (d : Nat) (ordered : Bool) :
    auditor true true=(true,true) ∧ auditor false true=(true,false) ∧
    (officerLiability d true ordered ↔ 15≤d ∧ ordered) ∧
    ¬officerLiability 16 true false := by
  simp [auditor,officerLiability]

def sanctioned (finesAuthorized orderFinal : Bool) (violations : Nat) :=
  (finesAuthorized,lateCap violations orderFinal true)
def equityRoute (holdingChapter : Bool) (num : Nat) :=
  holdingChapter ∨ (22≤num ∧ num≤35)
--@ 37771 37785 37822 | 167A章全章及167章22至35B的衡平执行均有最高法院管辖，消费停止令未生终局效力也不消灭已有其他罚则执行权 | 第167章限无字母主节，附字母者仅在第35条纳入A、B，2A至2F只检验前两条授权覆盖，不否定别的司法依据，其他罚则特指同一不公平行为
theorem retainedPowers (other : Bool) (s n : Nat) :
    (sanctioned other false n)=(other,0) ∧ equityRoute true s ∧
    (¬equityRoute false s ↔ s≤21 ∨ 36≤s) := by
  simp [sanctioned,lateCap,equityRoute]; omega

def approvedList (julyDay : Nat) (privateIssue excluded : Bool) :=
  julyDay≤1 ∧ (¬privateIssue → ¬excluded)
def townOffering (amount : Nat) (rating : Bool) := 50000000≤amount ∧ rating
--@ 37734 37735 | 公开市政计息债按第15B(b)须首发五千万且评级至少A，达标仅有资格；已批公开合法投资不得用私募排除权，七月一日可编表 | 按7月日号，1为一日，公开发行且未私人持有，假定其他程序齐，区分授予前、列名与撤销；未限制第15D独立授权
theorem approvedIssues (amount : Nat) (rating : Bool) :
    (townOffering amount rating ↔ 49999999<amount ∧ rating) ∧
    approvedList 1 true true ∧ ¬approvedList 1 false true ∧ ¬approvedList 2 false false := by
  simp [approvedList,townOffering]; omega

def sisterState (priorDays : Nat) (pledge : Bool) := pledge ∧ priorDays≤120
def cityDebt (inside pledge : Bool) (defaultDays : Nat) := pledge ∧ (inside ∨ defaultDays≤120)
--@ 37736 37737 | 州外州债近二十年内单次逾120日违约挡住此路；州外城市合格债持续违约121日与本州城市分流，均须完整信用担保 | 固定合法发行、均为本金利息一并欠付，市债为唯一一笔，不给市债移植二十年窗口，州债回看事件在窗口内部
theorem publicDefaults (d : Nat) :
    (cityDebt true true d ∧ ¬cityDebt false true d ↔ 120<d) ∧
    (sisterState d true ↔ d≤120) ∧ ¬cityDebt true false 0 := by
  simp [cityDebt,sisterState]

def rail (yes amount : Nat) := 300≤4*yes ∧ 5*amount≤1000
def telecom (domestic : Bool) (issue exposure : Nat) :=
  (domestic ∨ 25≤issue) ∧ 5*exposure≤1000
def electric (issue total one : Nat) :=
  25≤issue ∧ 4*total≤1000 ∧ 25*one≤1000
--@ 37738 37739 37740 | 铁路债可变更承诺的表决下限为金额75%，铁路及电话组合各限20%；州内电话债免2500万原发门，电力另有25%总量及单户4% | 合格美国主体、业务与承诺齐，铁路为普通债且票面总额100单位，原发金额按百万美元，投资组合资产千单位，电力仅按15G(b)非(a)
theorem utilityMix (yes issue total one : Nat) :
    (rail yes total ∧ telecom true 24 total ↔ 75≤yes ∧ total≤200) ∧
    (telecom true issue 200 ∧ ¬telecom false issue 200 ↔ issue<25) ∧
    (electric 25 250 one ↔ one≤40) ∧ ¬electric 24 1 1 ∧ ¬electric 25 251 40 := by
  simp [rail,telecom,electric]; omega

def commonI (preferred target : Bool) := ¬preferred ∧ target
def noteI (preferred target investor : Bool) := commonI preferred target ∧ investor
def thriftStock (allowed target : Bool) := allowed ∧ target
--@ 37741 37742 37744 | 本州股份银行流通优先股使15H(i)普通股及15K(i)票据均失此路；投资者资本不足单独挡后一路；储蓄股另按15I检验 | 使用首项对应读法，本州经营、非联储成员，前两项取普通信托公司，另例为储蓄银行且银行法允许买股，资本充足均按监管定义
theorem issuerVsInvestor (pref target investor : Bool) :
    (commonI pref target ∧ ¬noteI pref target investor ↔
      pref=false ∧ target ∧ investor=false) ∧
    ¬noteI true true true ∧ thriftStock true true ∧ ¬thriftStock true false := by
  cases pref <;> cases target <;> cases investor <;> simp [commonI,noteI,thriftStock]

def mixedFraction (insurance bank buy assets : Nat) := 3*(insurance+bank+buy)≤2*assets
def flatFraction (insurance bank buy assets : Nat) := 300*(insurance+bank+buy)≤662*assets
--@ 37743 | 官网662/3百分比若按六十六又三分之二读，资产300原持合计180时可加至20；平铺相除读法放过21至120 | 固定适格火灾及意外保险公司股，原持含保险80和银行100均按成本，总量不超资产；比较排版读法，不作权威释法
theorem flattenedLimit (buy : Nat) (h : buy≤120) :
    (mixedFraction 80 100 buy 300 ↔ buy≤20) ∧
    (flatFraction 80 100 buy 300 ∧ ¬mixedFraction 80 100 buy 300 ↔ 21≤buy) := by
  unfold flatFraction mixedFraction; omega

-- Holding companies, c.167A. Exclude fiduciary, successor and federal carveouts.
def holding (selfBank : Bool) (count : Nat) := if selfBank then 1≤count else 2≤count
def specialAcquisition (two : Bool) (post : Nat) := two ∧ 5<post
def canConsider (age share : Nat) (waiveAge waiveShare : Bool) :=
  (3≤age ∨ waiveAge) ∧ (share≤3000 ∨ waiveShare)
--@ 37814 37815 | 普通公司与银行自身适用25%持股门时唯有一目标才分流；已控两行后再购第三行仅超5%触发该支，年龄与存款集中两个限制可分别豁免 | 州内公司仅直接表决股，目标数只计各达四分一，非受托或继受等，独立第三行原无股，存款剔境外按基点，豁免指经济条件下已准
theorem separateVotes (count share : Nat) (waive : Bool) :
    (holding true count ∧ ¬holding false count ↔ count=1) ∧
    ¬specialAcquisition true 5 ∧ specialAcquisition true 6 ∧
    (canConsider 2 share true waive ↔ share≤3000 ∨ waive) ∧
    ¬canConsider 2 3001 false true := by
  simp [holding,specialAcquisition,canConsider]; omega

def boardGate (fee assets call period : Nat) (fundNotice : Bool) :=
  fee≥10000 ∧ 9*assets≤1000*call ∧ 10≤period ∧ fundNotice
def possibleRelease (qualified informed : Bool) := ¬qualified ∧ informed
--@ 37818 37823 | 十亿本州资产对应十年九百万住房基金可调额安排，申请费至少一万，缺基金通知仍挡批准；特定财务资料未获保密认定须先通知才可按末句公开 | 按美元，常规控股申请无低息减额协议，仅查覆盖法定额与期间，非实际提款，公开听审竞争及公益另查；不合资格指董事会已决定
theorem housingAndSecrecy (fee call : Nat) (notice : Bool) :
    (boardGate fee 1000000000 call 10 true ↔ fee≥10000 ∧ call≥9000000) ∧
    ¬boardGate 10000 1000000000 9000000 10 false ∧
    (possibleRelease false notice ↔ notice=true) ∧ ¬possibleRelease true true := by
  simp [boardGate,possibleRelease]; omega

def affiliateAgency (same agentMay principalMay sound : Bool) :=
  same ∧ agentMay ∧ principalMay ∧ sound
def holdingExam (affiliate national : Bool) := affiliate ∧ ¬national
--@ 37817 37820 37821 | 同控股姐妹行代办不视作分支且双方自身均须有权限；全国性银行例外只撤该检查权，控股公司明知持续不登记日罚上限至第51日超过个人故意参与上限 | 代理按联邦控股定义，两行另满足州关联关系，州内办收款，安全合规，控股公司另已逾含展期登记期限，比较法定上限
theorem agentNotBranch (a b national : Bool) (d : Nat) :
    (affiliateAgency true a b true ↔ a ∧ b) ∧
    (holdingExam true national ↔ national=false) ∧
    (5000<100*d ↔ 51≤d) := by
  simp [affiliateAgency,holdingExam]; omega

-- c.167B. Use a covered non-bank holder except where stated otherwise.
def electronicInstitution (holder issues agreement excluded : Bool) :=
  (holder ∨ (issues ∧ agreement)) ∧ ¬excluded
def machineAssessment (rate other priorSum : Nat) := 2*rate≤other ∧ priorSum≤3*rate
--@ 37824 37840 | 储蓄银行不入167B金融机构定义却入第24条费率上限，若对单机同一基数试算，非银行费100、前三年合计151时无整额解 | 银行经营一台167C电子分支；仅条件试算，年度总评估下限未必逐机适用，不指实际收费冲突
theorem assessmentUnits (rate sum : Nat) :
    ¬electronicInstitution true true true true ∧ electronicInstitution true false false false ∧
    (machineAssessment rate 100 150 ↔ rate=50) ∧
    ((∃ n, machineAssessment n 100 sum) ↔ sum≤150) := by
  simp [electronicInstitution,machineAssessment]
  constructor
  · omega
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨50,by omega⟩

def noSecondFiling (listed included shared participants lease : Bool) :=
  listed ∧ included ∧ (shared=true → participants ∧ lease)
def outsource (written copy : Bool) := written ∧ copy
--@ 37841 37842 37843 | 组织代报列名且其他资料齐，共用场外电子网点仍需参与者表和租约副本；免另申请不等于已获经营或外包许可 | 本州普通场外、董事票已过、无博彩，固定第4条其他必填齐，主管审批及安全措施仍须，外包仅检书面批准及副本，组织申请45日决定
theorem sharedTerminal (users lease approval : Bool) (day : Nat) :
    (noSecondFiling true true true users lease ↔ users ∧ lease) ∧
    noSecondFiling true true false false false ∧ ¬outsource true false ∧
    (day≤45 ∧ outsource approval true ↔ day≤45 ∧ approval) := by
  simp [noSecondFiling,outsource]

def cardIssue (request verified renew accepted : Bool) :=
  (request ∧ verified) ∨ (renew ∧ accepted)
def identityUse (central identify assist evasion : Bool) :=
  ¬central ∧ ¬identify ∧ assist ∧ ¬evasion
--@ 37844 37829 37845 | 初发须请求并核验，续发可走已接受工具路径；社保号辅证不等同电子识别，日限选五十与限定账户选择两项均须提供 | 其他识别码、账号及其组成未用社保号，排除规避，单人账户，消费者是否实际选择不影响提供义务
theorem verification (request verify identify limit accounts : Bool) :
    (cardIssue request verify false false ↔ request ∧ verify) ∧
    cardIssue false false true true ∧
    (identityUse false identify true false ↔ identify=false) ∧
    ¬identityUse false false true true ∧
    (¬(limit=true ∧ accounts=true) ↔ limit=false ∨ accounts=false) := by
  cases limit <;> cases accounts <;> simp [cardIssue,identityUse]

def varianceNotice (informed selected : Bool) (difference allowed lead : Nat) :=
  10≤lead ∨ (informed ∧ selected ∧ difference≤allowed)
def stopTransfer (gap confirmed : Nat) (advised : Bool) :=
  3≤gap ∧ (advised=true → confirmed≤14)
--@ 37825 37846 | 贷款不得强制预授权电子还款；自愿书面授权变额扣款选定差额十元，差额恰十可免提前十日通知，支付前三营业日口头止付仍有十四日确认问题 | 按时交副本及上限等披露且无超额，已告知可选全通知；口头时银行依法要求书面确认且告知地址，分别计普通日与营业日
theorem automaticPayment (difference lead gap confirm : Nat) (forced : Bool) :
    (¬forced ∧ varianceNotice true true difference 10 lead ↔
      forced=false ∧ (10≤lead ∨ difference≤10)) ∧
    ¬varianceNotice false true 10 10 9 ∧
    (stopTransfer gap confirm true ↔ 3≤gap ∧ confirm≤14) ∧ stopTransfer 3 15 false := by
  simp [varianceNotice,stopTransfer]

def deferred (fixed possible writtenDemand : Bool) :=
  ¬(fixed ∧ possible) ∧ ¬writtenDemand
def refundGate (cashPolicy conspicuous : Bool) := cashPolicy ∧ ¬conspicuous
--@ 37828 37830 37846 | 商家同意电子付款后系统故障仅修好而尚不能完成仍暂停，后续书面另索付款除外；现金可退者未显著披露电子不退时须给现金或贷记 | 自愿购买未强制电子付款，消费者已发起，退货分支另取已付交易；显著披露在成交时，禁搭售独立
theorem merchantOptions (demand notice : Bool) :
    (deferred true false demand ↔ demand=false) ∧ ¬deferred true true false ∧
    (refundGate true notice ↔ notice=false) ∧ ¬refundGate false false := by
  simp [deferred,refundGate]

def privacyPermission (days : Nat) (written minimal party : Bool) :=
  (written ∧ days≤45) ∨ (minimal ∧ party)
def moneyNotice (calendar businessGap : Nat) := calendar≤3 ∧ businessGap≤2
--@ 37831 37848 | 授权过45日后交易方只剩必要范围路径；获知越权披露三日与定期入账通知两营业日分别计 | 限满期书面授权、交易对方，无其他例外；同一付款人每六十日入账且不另正面通知，机构选入账后告知，无电话替代，泄露通知含已知详情
theorem differentUnits (days d b : Nat) (necessary : Bool) :
    (privacyPermission days true necessary true ↔ days≤45 ∨ necessary) ∧
    ¬privacyPermission 46 true true false ∧
    (moneyNotice d b ↔ d≤3 ∧ b≤2) ∧ ¬moneyNotice 4 2 ∧ ¬moneyNotice 3 3 := by
  simp [privacyPermission,moneyNotice]

def newCost (emergency permanent : Bool) (prior : Nat) (later : Bool) :=
  if emergency then (permanent=true → later=true) else 30≤prior
def response (days : Nat) (answer datedAck : Bool) := days≤15 ∧ (answer ∨ datedAck)
--@ 37847 37835 | 加费普通变更须提前三十日，永久安全变更可免前告仍须后告；州咨询解释复议在十五营业日内可用定期答复承诺 | 固定需披露项目且加费，安全变更必要并无保密限制；官方近似解释发生抵触后六十日内出州解释，刊出未满三十日充分书面复议，承诺期合理
theorem delayedNotice (d : Nat) (ack later : Bool) :
    (newCost true true d later ∧ ¬newCost false true d later ↔ later ∧ d<30) ∧
    newCost true false 0 false ∧
    (response d false ack ↔ d≤15 ∧ ack) ∧ ¬response 16 true true := by
  simp [newCost,response]

def writtenTime (arrived ordinary aware : Nat) := min (min arrived ordinary) aware
def lossCeiling (accepted identified disclosed : Bool) (transfer notice loss : Nat) :=
  if accepted ∧ identified ∧ disclosed ∧ transfer<notice then min loss 50 else 0
--@ 37824 37833 37847 | 未授权交易书面通知取接收、通常送达、机构已合理认知之最早，之前单一失窃系列最多五十，机构另须证明订约前两项披露 | 同一系列在同日同刻，已接受工具，发行人有充分潜在责任通知，书面通知为唯一消费者步骤，无更低合同或透支限制；只计责任上界
theorem noticeRace (d : Nat) (shown : Bool) :
    (lossCeiling true true shown d (writtenTime 8 5 7) 300=50 ↔ shown ∧ d<5) ∧
    lossCeiling true false true 4 5 300=0 ∧ lossCeiling false true true 4 5 300=0 ∧
    writtenTime 8 5 3=3 := by
  cases shown <;> simp [lossCeiling,writtenTime]

def failure (short missed known cause stop : Bool) :=
  ((¬short ∨ (short ∧ missed)) ∧ ¬known ∧ ¬cause) ∨ stop
--@ 37834 37825 | 余额不足若因机构漏记本可补足的存款仍有第二路径，已知技术故障抗辩只列第一二项，不能据此豁免合规止付未执行 | 正确指令转账失败，有近因损失，无冻结、超信贷、柜机缺钞等，抗辩须有因果及优势证据；止付分支为另笔有效预授权
theorem missingCredit (missed fault stop : Bool) :
    (failure true missed fault false false ↔ missed ∧ fault=false) ∧
    (failure true missed true false stop ↔ stop=true) ∧
    (stopTransfer 3 14 true ∧ failure true false true true true) := by
  simp [failure,stopTransfer]

def damages (actual extra : Nat) (willful unreasonable : Bool) :=
  (if willful && unreasonable then 3*actual else actual)+extra
def commonFailure (net award : Nat) := award≤500000 ∧ 100*award≤net
--@ 37832 37836 | 明知故意又无合理证据认定账户无错，三倍仅乘实际损失；同一失误集体法定额满五十万至少需净值五千万 | 第20条个人诉讼除外事由均无，法定额100至1000已裁，另计费用，集体部分仅第2款，金额整美元，无成员保底
theorem actualOnly (actual extra net : Nat) (minimum : 100≤extra) :
    3*damages actual extra false true-damages actual extra true true=2*extra ∧
    damages actual extra true true<3*damages actual extra false true ∧
    (commonFailure net 500000 ↔ 50000000≤net) := by
  simp [damages,commonFailure]; omega

def disclosurePenalty (knowing willful model : Bool) :=
  knowing ∧ willful ∧ ¬model
def stateVenue (consent outside : Bool) := consent ∨ outside
--@ 37836 37837 37838 | 单纯形式披露违反即使明知故意，适当示范条款排除两条责任；未走豁免时与禁令救济分开，非住所主营业地的萨福克法院另看同意或州内无营业地 | 仅第20(d)(2)及第21(a)，示范条款嗣后撤销亦同；固定公共利益与主管理由，禁令须检察长申请和法院裁量，违反每次民事上限一万
theorem modelDefense (known willful consent : Bool) (n : Nat) :
    (disclosurePenalty known willful false ∧ ¬disclosurePenalty known willful true ↔
      known ∧ willful) ∧ (stateVenue consent false ↔ consent=true) ∧
    stateVenue false true ∧ (5000<10000*n ↔ 0<n) := by
  simp [disclosurePenalty,stateVenue]; omega

-- c.167C. A machine is not a staffed branch for territorial tests.
def machine (onsite voted authorized listedAccount : Bool) :=
  voted ∧ (onsite ∨ (authorized ∧ listedAccount))
def mobileCounty (main branch approval : Bool) := (main ∨ branch) ∧ approval
--@ 37849 37851 37859 | 仅有自助机的县并无据此设流动银行的资格；场外机取款与行内机的审批及账户限制分流 | 第168章银行自营、本州非销售终端、非纯员工使用，场外其他批准安全条件已满足，账户为明列类别或预批额度，流动另须批准
theorem machineNotOffice (approved listed : Bool) :
    machine true true false false ∧ (machine false true approved listed ↔ approved ∧ listed) ∧
    ¬mobileCounty false false true ∧ mobileCounty false true true := by
  simp [machine,mobileCounty]

def depotGate (lead fee benchmark : Nat) (rating capital troubled denied : Bool) :=
  60≤lead ∧ fee=benchmark ∧ rating ∧ capital ∧ ¬troubled ∧ ¬denied
--@ 37858 37860 | 设本州分行优良机构提前六十日通知仍有书面否决风险，调查费虽可分档仍须与对应信用社费一致 | 最近评估至少满意、资本足、无困境通知，固定已付年度定额，法定理由期内否决，费比仅分行不含存款点
theorem timelyDenial (fee benchmark lead : Nat) (denied : Bool) :
    (depotGate lead fee benchmark true true false denied ↔
      60≤lead ∧ fee=benchmark ∧ denied=false) ∧
    ¬depotGate 61 10 10 true true true false := by
  simp [depotGate]

def branchPower (approved host unsafeFinding : Bool) := approved ∧ host ∧ ¬unsafeFinding
def coordination (agreement accepted : Bool) := (agreement && accepted,true)
--@ 37861 37862 37863 | 收购旧点出州后仍受州主管及所在地法监督；境外新点行使当地权限另受不安全认定限制，接受联合检查报告不消灭独立检查 | 两类均已依法申请并获条件批准，收购付费，合作协议及接受均为裁量，第二输出指独立检查权保留
theorem hostRule (host finding agreement : Bool) :
    (branchPower true host finding ↔ host ∧ finding=false) ∧
    coordination agreement true=(agreement,true) ∧
    ¬branchPower false true false := by
  simp [branchPower,coordination]

def incoming (authorized reciprocal grant : Bool) (age share : Nat) :=
  authorized ∧ reciprocal ∧ grant ∧ canConsider age share false false
def firstBranch (existing reciprocal grant : Bool) := ¬existing ∧ reciprocal ∧ grant
--@ 37852 37853 | 外州行兼并已满三年的本州行，排境外存款恰30%不挡，首次单买分行另要求尚无州内分支 | 无经济豁免，按基点，原法授权及主管事先核准与相应对等分别给定，第14条所引其余第13条条件满足，不臆定新设点有年龄
theorem purchaseRoute (share : Nat) (existing reciprocal : Bool) :
    (incoming true true true 3 share ↔ share≤3000) ∧
    ¬incoming true true true 2 100 ∧
    (firstBranch existing reciprocal true ↔ existing=false ∧ reciprocal) := by
  simp [incoming,canConsider,firstBranch]

def fiduciaryCert (home similar written : Bool) := home ∧ similar ∧ written
def foreignMerger (certificate authorized reciprocal approval : Bool) :=
  certificate ∧ authorized ∧ reciprocal ∧ approval
--@ 37854 37855 37856 | 外国银行合并设点的第15条证书与受托证书分立，受托权限母法及互惠齐仍须书面负担承诺；仅受托不触发指定营业拟制 | 前证书已收住房基金安排通知及其他条件均独立，合并本州银行，受托仅检第17条门，指定排除仅限167章40至42
theorem differentCertificates (cert signed : Bool) :
    (foreignMerger cert true true true ∧ ¬fiduciaryCert true true signed ↔
      cert ∧ signed=false) ∧
    ¬foreignMerger false true true true ∧ fiduciaryCert true true true := by
  simp [foreignMerger,fiduciaryCert]

-- Equal grants exhaust a closed fund. Each entry is a recipient's
-- income measured in percentage points of the same HUD median.
def ceilingOnly (a b : Nat) := a<80 ∧ b<80
def foreignAssistance (a b : Nat) :=
  ceilingOnly a b ∧ 2≤4*((if a<50 then 1 else 0)+(if b<50 then 1 else 0))
def possiblePartner (rule : Nat → Nat → Prop) (a : Nat) := ∃ b, rule a b
--@ 37854 | 外国银行安排资金恰分两笔等额援助时，每人可入选的收入投影与仅看80%相同，联合差集恰为两人都在50%至不足80% | 取同一HUD中位数的整百分比，恰有两笔等额且无其他援助，同一资金口径内另有低收入适格人；比较遗漏四分一要求的假想检查，并非实际州修法
theorem assistanceProjection (a b : Nat) :
    (possiblePartner foreignAssistance a ↔ possiblePartner ceilingOnly a) ∧
    (ceilingOnly a b ∧ ¬foreignAssistance a b ↔ 50≤a ∧ a<80 ∧ 50≤b ∧ b<80) := by
  constructor
  · constructor
    · rintro ⟨x,h⟩
      exact ⟨x,h.1⟩
    · rintro ⟨x,h⟩
      refine ⟨49,⟨h.1,by decide⟩,?_⟩
      split <;> decide
  · unfold foreignAssistance ceilingOnly
    split <;> split <;> omega

def assistanceSplit (low others : Nat) := low+others≤4*low
--@ 37854 | 两笔不等额仅一人收入不足50%时，其所得至少是另一笔三分之一；仅按人数检验会误判 | 仅按金额计且均低于80%，排除其他分配，核对同章资金援助，若按人数计差异另论
theorem assistanceAmount (low others : Nat) :
    (assistanceSplit low others ↔ others≤3*low) ∧
    assistanceSplit 25 75 ∧ ¬assistanceSplit 24 76 := by
  unfold assistanceSplit; omega

-- c.167C §9 vs related-party agency in c.167A.
def openAgency (agentMay principalMay sound : Bool) :=
  agentMay ∧ principalMay ∧ sound
--@ 37864 37817 | 两行同意且双方自身均可收款时，第167C章文字并无同控股要求，未共享母公司不足以走167A章这一路 | 州储蓄银行在本州替另一行收款，安全及合规另给，仅比较两项授权入口，均不据此当作委托行分支
theorem agencyScope (same sound : Bool) :
    (openAgency true true sound ∧ ¬affiliateAgency same true true sound ↔
      sound ∧ same=false) ∧ ¬openAgency true false true := by
  cases sound <;> cases same <;> simp [openAgency,affiliateAgency]

-- Deposits, c.167D.
def protectedTerms (beyond transfer : Bool) := beyond ∧ transfer
inductive Destination where | lessor | association deriving DecidableEq
def interestRecipient (condo : Bool) :=
  if condo then Destination.association else Destination.lessor
--@ 37865 37866 37889 | 在本州获准联邦信用社也可设两类受托专户，均须隔绝管理人债权与可移转，银行付息对象却分业主组织与房东 | 公寓按业主组织决定转该组织或后任经理，住宅押金转后任业主，仅比较银行付款，不确定房东对租客的另行义务
theorem entrustedDeposits (shielded transfer : Bool) :
    (¬protectedTerms shielded transfer ↔ shielded=false ∨ transfer=false) ∧
    interestRecipient true≠interestRecipient false ∧
    interestRecipient false=Destination.lessor := by
  cases shielded <;> cases transfer <;> simp [protectedTerms,interestRecipient]

def lostBook (oath indemnity notarized : Bool) := oath ∧ indemnity ∧ notarized
def voidRelease (unlawful paid : Bool) := unlawful ∧ paid
--@ 37867 37870 | 遗失存折补发的宣誓、公证与书面弥偿不能用对非法提示付款的免责约款替代 | 固定单一合法持有人遗失无转让出质，身份合理，前者为申请条件仍属裁量，后者仅检企图免除银行责任之存款协议
theorem noBlankRelease (indemnity notarized : Bool) :
    (lostBook true indemnity notarized ↔ indemnity ∧ notarized) ∧
    ¬lostBook true false true ∧ voidRelease true true ∧ ¬voidRelease false true := by
  simp [lostBook,voidRelease]

def spouse (amount days : Nat) (demand : Bool) := amount≤10000 ∧ 30<days ∧ ¬demand
def drawer (days : Nat) (written : Bool) := days≤30 ∨ ¬written
--@ 37868 | 个人存款正一万元、无遗产管理人要求，死亡满30日后始有配偶路径；已收到死亡书面通知的付款指令另从开单日起计三十日 | 以日末届满次日为31，死亡证明与交折齐，开单早于死亡10日，存款足额且若健在可取，有权人员仍裁量
theorem unequalOrigins (d : Nat) :
    (spouse 10000 d false ↔ d≥31) ∧
    (drawer (d+10) true ↔ d≤20) ∧
    drawer 100 false ∧ ¬spouse 10001 31 false ∧ ¬spouse 10000 31 true := by
  simp [spouse,drawer]; omega

def withdrawal (months : Nat) (extended : Bool) := months≤if extended then 12 else 6
def writtenAd (active : Bool) (notice largest : Nat) := active=true → largest≤notice
--@ 37869 | 异常提款通知从原通知算，延长仅新增第七至十二月；限制期间书面广告提示须不小于最大号字 | 固定主管已命实施要求，未撤销，扩至法定最大期；广告载明完整限制，区别董事会判断加主管批准下的可选路径
theorem noticeAndType (months size : Nat) :
    (withdrawal months true ∧ ¬withdrawal months false ↔ 7≤months ∧ months≤12) ∧
    (writtenAd true size 18 ↔ size≥18) ∧ writtenAd false 0 18 := by
  simp [withdrawal,writtenAd]; omega

def inherited (plan covered contrary : Bool) := (plan && covered,contrary && !(plan && covered))
def signatureRights (joint active principalDead notified fiduciary : Bool) :=
  joint ∨ (active ∧ (¬(principalDead ∧ notified) ∨ fiduciary))
--@ 37871 37881 37883 | 即便遗嘱相反，有效指定的列举退休账户依指定；联名生存者可取与受限签字人无生存权分离，后者死亡通知后受限 | 分三份独立资产，计划为有效408(a)，不判断联邦优先；联名无扣押、转让异议；书面死亡通知到总行，声明无另定，法院受托人除外
theorem payAfterDeath (contrary : Bool) :
    (inherited true true contrary).1=true ∧ (inherited true true contrary).2=false ∧
    signatureRights true false true true false ∧
    ¬signatureRights false true true true false ∧ signatureRights false true true true true := by
  simp [inherited,signatureRights]

def timelySetoff (acquired possession suit : Nat) (takeover : Bool) :=
  acquired≤suit ∧ (takeover=true → acquired≤possession)
def offsetDamage (notice : Bool) (loss : Nat) := if notice then 0 else loss
--@ 37872 37873 | 银行因违约自行转款漏通知可赔实际损失；反向抗辩中接管后诉前才取得的存款不进接管日抵销 | 非消费信贷，立即一类邮件末址，接管早于催收诉且无更早衡平程序，持续持有含到期利息，取得按日界点，未推实际判额
theorem shiftedDate (acquired loss : Nat) :
    (timelySetoff acquired 5 10 false ∧ ¬timelySetoff acquired 5 10 true ↔
      6≤acquired ∧ acquired≤10) ∧ offsetDamage false loss=loss ∧ offsetDamage true loss=0 := by
  simp [timelySetoff,offsetDamage]; omega

def adverse (process party bond sworn risk : Bool) :=
  (process ∧ party) ∨ bond ∨ (sworn ∧ risk)
def discharged (joined paidIn : Bool) := joined ∧ paidIn
--@ 37874 37875 | 适格诉讼送达、充分担保、受托关系兼将发生挪用的宣誓为替代路径；法院准许追加后仍待缴存入院才有该项免责 | 存款权利人或遗产代理须为当事人，宣誓叙明合理事实，适当程序；三路径仅排除一般无需承认抗辩，追加须银行申请及法院通知裁量
theorem adverseClaims (party danger paid : Bool) :
    (adverse true party false true danger ↔ party ∨ danger) ∧
    adverse false false true false false ∧
    (discharged true paid ↔ paid=true) := by
  simp [adverse,discharged]

def securityGate (federal authority trust : Bool) := federal ∨ authority ∨ trust
def blockedFunds (abroad currency prevented disclosed : Bool) :=
  (abroad ∨ currency) ∧ prevented ∧ disclosed
--@ 37877 37876 37888 | 有权收存保管不授普通私款任意担保，州内外币遇合格阻却也须披露方走免偿门 | 固定银行部协议收存，担保仅列联邦政府存款法定要求、公共机关要求及167G第8条例外；零售开户前及存续披露齐，阻却为战争致还款不能
theorem foreignCurrency (abroad foreign disclosure : Bool) :
    (blockedFunds abroad foreign true disclosure ↔ (abroad ∨ foreign) ∧ disclosure) ∧
    ¬blockedFunds true true true false ∧ blockedFunds false true true true ∧
    ¬securityGate false false false ∧ securityGate false true false := by
  simp [blockedFunds,securityGate]

def raffle (sole equal compliant : Bool) := sole ∧ equal ∧ compliant
--@ 37882 37876 37881 | 定额存款单一对价且等概率才进联邦合规储蓄抽奖特例，双人联名一般收存权不能补额外对价或概率偏差 | 银行部收存协议齐，联名活期为储蓄项目一部分，联邦法和适用规章另满足，不推未符合即赌博违法
theorem equalTicket (owners : Nat) (extra equal : Bool) :
    (2≤owners ∧ raffle (!extra) equal true ↔ 2≤owners ∧ extra=false ∧ equal) ∧
    ¬raffle true false true ∧ ¬raffle false true true := by
  simp [raffle]

def mandatedAccess (bank171 federallyApproved stateSavings : Bool) :=
  ((bank171 || stateSavings) || federallyApproved,stateSavings || federallyApproved)
def accountProperty (agreed requested : Bool) := (agreed,agreed && requested)
--@ 37865 37876 37810 37866 | 州牌信用社入协议副本条，却不入167D一般银行或联邦银行定义，获准联邦信用社另进公寓专户；约定保管与受请代收分开 | 只比较列出的三类，第一项联邦限获准联邦信用社，第二项仅第10条主体，另取州储蓄银行依存放协议收存有价证券及客户要求代收利息
theorem changingSubjects (request : Bool) :
    mandatedAccess true false false=(true,false) ∧
    mandatedAccess false true false=(true,true) ∧
    accountProperty true request=(true,request) ∧ accountProperty false true=(false,false) := by
  simp [mandatedAccess,accountProperty]

def insuranceShare (capital surplus cost : Nat) (stock : Bool) :=
  3*cost≤2*(surplus + if stock then capital else 0)
def minorityCapital (capital surplus cost : Nat) (stock approved : Bool) :=
  approved ∧ 50*cost≤surplus + if stock then capital else 0
--@ 37903 37905 37907 | 信托公司票面资本200盈余100与仅同额盈余互助行，Minbanc经批准投资分别至6与2，火灾险股加原银行保险股成本上限200与66 | 一单位等值金额，票面资本只取流通优先普通股，Minbanc和保险分开试算，后者采用662/3的带分数读法，保险公司有本州资格
theorem reserveBase (v : Nat) :
    (minorityCapital 200 100 v true true ∧ ¬minorityCapital 200 100 v false true ↔ 3≤v ∧ v≤6) ∧
    ¬minorityCapital 200 100 1 true false ∧
    (insuranceShare 200 100 v true ∧ ¬insuranceShare 200 100 v false ↔ 67≤v ∧ v≤200) := by
  simp [insuranceShare,minorityCapital]; omega

def techProvider (operational permitted : Bool) := operational ∧ permitted
--@ 37904 37906 | 银行可采购运营支持不改变无牌柜员转介保险的双重限制，顾客主动询问且不得额外付酬 | 固定向其他企业取得合规及内部审计服务，本行普通保险计划批准、转至本行有牌代理，非仅限储蓄银行人寿特例
theorem staffReferral (asked paid : Bool) :
    techProvider true true ∧
    (referral asked paid ↔ asked ∧ paid=false) ∧
    ¬referral true true ∧ ¬referral false false := by
  simp [techProvider,referral]

def districtHolding (required purchased : Nat) := required=purchased
def reservePrivileges (current : Bool) := current=true
--@ 37909 37912 | 新英格兰住房贷款银行入会所需股额路径与波士顿储备行入会股份不同，退出前者并不决定后者会员权能 | 合格州牌行，前者仅取按要求数买入、可随时退出；后者现会员身份独立给定，未推购股等于入会
theorem memberships (n : Nat) (member : Bool) :
    (districtHolding 20 n ∧ ¬reservePrivileges member ↔ n=20 ∧ member=false) ∧
    ¬districtHolding 20 21 ∧ reservePrivileges true := by
  simp [districtHolding,reservePrivileges,eq_comm]

def bankChecks (old trust agent order : Bool) :=
  (old ∧ (¬agent ∨ trust)) ∨ (¬old ∧ ¬agent ∧ ¬order)
--@ 37908 | 2026年元旦切换，第167F章第4条新文直营支票仍列，旧文信托公司代理、汇票路径不再明列 | 州牌普通银行或信托公司，仅检本条正面授权，order指money order，不据删文断禁止，须另查169B
theorem checksVersion (trust agent order : Bool) :
    (bankChecks true trust agent order ∧ ¬bankChecks false trust agent order ↔
      (agent=false ∨ trust) ∧ (agent ∨ order)) ∧
    bankChecks false true false false ∧ ¬bankChecks false true true false := by
  cases trust <;> cases agent <;> cases order <;> simp [bankChecks]

def trustUnit (authority segregated : Bool) := authority ∧ segregated
def trusteeAssets (unit individualAllowed : Bool) := unit ∧ individualAllowed
def bankOath (secretary delegated knows : Bool) := secretary ∧ delegated ∧ knows
--@ 37914 37915 37916 37918 37920 | 限定目的信托公司亦可经书面许可分账受托，获任后投资仍按同角色个人限制；实际履书记职务者还须授权和知情方可代誓 | 固定法院按合格个人条件任为遗嘱受托人，信托部合规，实际履职人未经细则点名且无其他职务，程序文件涉及信托部
theorem trusteeAndWitness (allowed authorized known : Bool) :
    trustUnit true true ∧ ¬trustUnit true false ∧
    (trusteeAssets true allowed ∧ bankOath true authorized known ↔
      allowed ∧ authorized ∧ known) ∧ ¬bankOath false true true := by
  simp [trustUnit,trusteeAssets,bankOath]

def additionalBond (trustee application ordered : Bool) := ¬trustee ∧ application ∧ ordered
def stockSecurity (common preferred : Nat) := common+preferred
--@ 37914 37919 37922 | 信托公司资本担保含优先及普通流通面值；任命为受托人除外，其他任命须利害人申请加法院决定始生额外担保门 | 法院任命遗产代表与受托人对照，担保不足可撤仍属裁量，未计储蓄行及合作行主管指定资金
theorem additionalProtection (common preferred : Nat) (petition order : Bool) :
    (common<stockSecurity common preferred ↔ 0<preferred) ∧
    (additionalBond false petition order ↔ petition ∧ order) ∧ ¬additionalBond true true true := by
  simp [stockSecurity,additionalBond]

def reorganization (notice approval : Nat) (extended written : Bool) :=
  60≤notice ∧ written ∧ approval≤notice ∧ approval≤if extended then 90 else 60
def retainedCapital (retained assets required : Nat) (approved : Bool) :=
  approved ∧ retained+required≤assets
--@ 37927 37928 37930 37931 | 互助行设股份子行重组，延长期仅使第61至90日书面批准可用，沉默不行；资产留存须不侵子行开业资本储备，存款债务全移且母体失吸存权 | 已提前90日书面送达，储蓄行标准路线，申请章程信息、初始董事、费用齐，预先转走全部存款负债，剩余资产100需转70为合规最低额，留存另获准
theorem reorganizationDelay (approval retained : Nat) :
    (reorganization 90 approval true true ∧ ¬reorganization 90 approval false true ↔
      61≤approval ∧ approval≤90) ∧ ¬reorganization 90 90 true false ∧
    (retainedCapital retained 100 70 true ↔ retained≤30) ∧
    ¬retainedCapital 20 100 70 false := by
  simp [reorganization,retainedCapital]; omega

def allDeposits (liabilities moved : Nat) (substantial : Bool) :=
  substantial ∧ liabilities=moved
def stockArticles (declared minimum : Nat) (listed : Bool) := listed ∧ minimum≤declared
def afterMutual (parent : Bool) := !parent
--@ 37927 37930 37931 | 只转99%原存款即使主要资产负债已移也欠全移；子行列明开业额可低于授权资本但不低于适用最低，母子吸存权分流 | 互助储蓄行普通路线，原存款额100，授权资本100、最低额70为假设单位，其他条件齐，子行已获开业资格
theorem movedObligations (start : Nat) :
    ¬allDeposits 100 99 true ∧ allDeposits 100 100 true ∧
    (stockArticles start 70 true ∧ start<100 ↔ 70≤start ∧ start≤99) ∧
    afterMutual true=false ∧ afterMutual false=true := by
  simp [allDeposits,stockArticles,afterMutual]; omega

def offer (controlled total : Nat) (cash general rights : Bool) :=
  51*total≤100*controlled ∧ ((cash=true ∧ general=true) → rights=true)
--@ 37923 37925 | 可转换证券属证券，新股使董事表决权总数到101时母公司至少保52票；公众现金发行须再给无偿不可转同价认购权 | 已获事前批准，票数按所有类别现有董事选举权，未行使无表决权期权不算票，员工福利计划不作一般公众发行
theorem dilutedVote (votes : Nat) (rights : Bool) :
    (offer votes 101 true true rights ↔ 52≤votes ∧ rights) ∧
    offer 51 100 true false false ∧ ¬offer 51 101 true true true := by
  simp [offer]; omega

def mutualBoard (members insiders : Nat) := 25≤members ∧ 5*insiders≤3*members
def reversePlan (members votes : Nat) (allMerged : Bool) := 2*members≤3*votes ∧ allMerged
--@ 37929 37926 37934 | 互助控股25人会内任职最多15，复归互助行即使全投赞成仍需至少两名其余成员；另转股份控股走不同主管批准权 | 固定至少一家全资子行，计划和监管批准齐、全并及承债保险保留，复归按全员三分二，股份化路线仅第9条不移植人数门
theorem outsideVotes (inside outside : Nat) (h : mutualBoard 25 inside) :
    (reversePlan 25 (inside+outside) true → 2≤outside) ∧
    reversePlan 25 (15+2) true ∧ ¬reversePlan 25 25 false := by
  unfold mutualBoard at h
  simp [reversePlan]; omega

def entityExam (mutualForm affiliate national : Bool) :=
  affiliate ∧ (mutualForm ∨ ¬national)
def convertStock (approval compliance : Bool) := approval ∧ compliance
--@ 37933 37934 37820 | 互助控股转换股份须批准与规章合规，前后两章对全国银行关联企业检查的明文例外不同 | 假定转换后满足167A控股及关联定义，费用各归控股主体，比较两条文字，不排除第6条转引、联邦优先及其他限制
theorem inspectionLanguage (national approval : Bool) :
    (entityExam true true national ∧ ¬entityExam false true national ↔ national=true) ∧
    (convertStock approval true ↔ approval=true) ∧ ¬convertStock true false := by
  simp [entityExam,convertStock]

-- c.167I and c.167J. Distinguish single-class percentage from aggregate.
def votingControl (votes total : Nat) (management : Bool) := management ∨ total≤4*votes
def reportTransfer (held total : Nat) := total≤10*held
--@ 37940 37959 | 单类百票时持10至24票仅触发过户报告；双类合计千票，A类百票持25控制却未达总10%，方向反转 | 固定此前零、登记人自己持有、无管理权或一致行动，单票同权；控制须事前书面通知，记录保管人过户入账后十日内报告
theorem controlVsRegistration (v : Nat) :
    (reportTransfer v 100 ∧ ¬votingControl v 100 false ↔ 10≤v ∧ v≤24) ∧
    votingControl 25 100 false ∧ ¬reportTransfer 25 1000 ∧ votingControl 1 100 true := by
  simp [reportTransfer,votingControl]; omega

def controlWindow (d : Nat) (extend early denied : Bool) :=
  ¬denied ∧ (early ∨ d≥if extend then 90 else 60)
--@ 37940 37928 | 控制权通知与互助重组同为60日可再延30，延满后全程沉默只让前者过门，控制还可获提前书面不反对 | 控制通知资料完整准确，无进一步延长，延长期给满，重组要求书面批准，两项均从收件计满日
theorem silence (d : Nat) :
    (controlWindow d true false false ∧ ¬reorganization d 60 true false ↔ 90≤d) ∧
    controlWindow 1 false true false ∧ ¬controlWindow 89 true false false := by
  simp [controlWindow,reorganization]

def twoBoards (x y : Nat) := 14≤3*x ∧ 14≤3*y
def stockPlan (x y lead holders : Nat) := 7<2*x ∧ 7<2*y ∧ 15≤lead ∧ 200≤3*holders
--@ 37939 37946 37951 | 两个七人董事会，全股收购书面计划均四票可过，普通股份合并或双方适用的资产买卖却均须五票 | 100股一票一股、公司及目标表决证明齐，收购提前15日、股东67，另案两州牌股份银行，费用及主管审批独立，不断定交易可互换
theorem buyAll (x y : Nat) :
    (stockPlan x y 15 67 ∧ ¬twoBoards x y ↔
      4≤x ∧ 4≤y ∧ (x=4 ∨ y=4)) ∧ ¬stockPlan 7 7 14 100 ∧ ¬stockPlan 7 7 15 66 := by
  unfold stockPlan twoBoards; omega

def votingPair (bank other : Nat) (union : Bool) :=
  62≤3*bank ∧ (if union then 31<2*other else 62≤3*other)
def liquidation (votes committee : Nat) (permission : Bool) :=
  62≤3*votes ∧ committee=3 ∧ permission
--@ 37935 37945 37947 37941 | 互助储蓄行31名社员全投须21票，另一同类行亦然，换31人全投信用社只须16票；特别解散另选三人委员会 | 社员为corporators，董事各自表决、主管书面批准等齐；解散投票人按第1条，委员会人选按第15条储蓄行受托董事，清债后分
theorem votingBodies (v u : Nat) :
    (votingPair v u true ∧ ¬votingPair v u false ↔ 21≤v ∧ 16≤u ∧ u≤20) ∧
    liquidation 21 3 true ∧ ¬liquidation 20 3 true ∧ ¬liquidation 31 2 true := by
  simp [votingPair,liquidation]; omega

def salvage (bank fund : Nat) (certified plan findings permit : Bool) :=
  certified ∧ plan ∧ 14≤3*bank ∧ 18≤3*fund ∧ findings ∧ permit
def effective (filed announced : Nat) := max filed announced
--@ 37948 37950 37949 | 加速整合续存机构七人及保险基金九人会须五与六票，生效可晚于备案；一般合并年龄和集中度门恰三年30%两项均不挡 | 已认证不宜继续、书面计划、信心及利益公益判断和书面核准齐，依法备案且指定有效后日；年龄集中另按普通路径测，不解加速优先
theorem rapidConsolidation (v f later : Nat) :
    (salvage v f true true true true ↔ 5≤v ∧ 6≤f) ∧
    ¬salvage 7 9 true true false true ∧
    (10<effective 10 later ↔ 10<later) ∧ canConsider 3 3000 false false ∧
    ¬canConsider 3 3001 true false := by
  simp [salvage,effective,canConsider]; omega

def insuranceNotice (sent vote : Nat) := sent+60≤vote
--@ 37942 37943 | 储蓄行与合作行并入不同类型时同须挂号书面通知60日，前者对社员或股东会，后者对董事会，二会相隔二十日导致不同最迟日 | 均并入州信托公司，合作董事会第70日、储蓄股东会第90日；完成丧失成员资格，未混入转联邦特例
theorem insuranceCalendar (sent : Nat) :
    (insuranceNotice sent 90 ∧ ¬insuranceNotice sent 70 ↔ 11≤sent ∧ sent≤30) := by
  unfold insuranceNotice; omega

def federalConversion (credit approvals fed extra : Bool) :=
  approvals ∧ fed ∧ (credit=true → extra=true)
def emergencyConversion (equity : Nat) (finding : Bool) := equity=0 ∧ finding
--@ 37936 37938 37952 37944 | 联邦信用社转互助行还须80A(m)，联邦银行改州牌另免普通开业程序，互助行监督转股须认定清算无存户权益；临时行仍禁吸存 | 固定各自法定主体、联邦票决文件及州条件批准，监督转换为单独裁量，临时行仅合格持有者多步交易
theorem conversionRoutes (equity : Nat) (extra : Bool) :
    (federalConversion false true true extra ∧ ¬federalConversion true true true extra ↔ extra=false) ∧
    (emergencyConversion equity true ↔ equity=0) ∧ ¬emergencyConversion 0 false := by
  simp [federalConversion,emergencyConversion]

def interimActivity (solePurpose qualified ownerBanking : Bool) :=
  solePurpose ∧ qualified ∧ ¬ownerBanking
def governance (bankingSafe selected recorded : Bool) := bankingSafe ∧ selected ∧ recorded
--@ 37944 37966 | 仅为多步交易设临时行且所有人合格，写入细则选择156D也不能覆盖营业禁令 | 第168章临时储蓄行，主管有条件发证，第三项为临时行自己营业，安全含遵守银行法，选法仅限一致治理程序
theorem noTrading (business : Bool) :
    (interimActivity true true business ↔ business=false) ∧
    ¬governance false true true ∧ ¬governance true true false ∧ governance true true true := by
  simp [interimActivity,governance]

def insider (conditions : Bool) := conditions=true
def interestOmit (bylaw : Bool) (cents : Nat) := bylaw ∧ cents<1000
--@ 37954 37773 37969 37971 | 董事业务受益一般禁令保留依法借款和存款利息，借款仍受所引联邦高管贷款规则；细则可免不足十美元存款利息 | 本州储蓄行董事，利息款无额外业务回扣，条件变量含第2I(6)及适用法，免息不含本金去小数规则
theorem permittedBenefits (conditions : Bool) (cents : Nat) :
    (insider conditions ∧ interestOmit true cents ↔ conditions ∧ cents≤999) ∧
    ¬interestOmit false 100 ∧ ¬interestOmit true 1000 := by
  simp [insider,interestOmit]; omega

def quarterReport (priorEnd businessDay : Bool) (age : Nat) :=
  priorEnd ∨ (businessDay ∧ age≤10) ∨ age≤18
def auditPeriod (hire months filed : Nat) := hire≤30 ∧ months≤12 ∧ filed≤30
--@ 37955 37956 37973 | 季报十日营业日分支被十八日一般分支包含，上月末营业日仍可更早；互助行审计聘任与收件报送及年报三项30日各用独立起点 | 按第11条(i)(ii)或字，季报财务长签，存六年；独立注册会计师年度审计无加频，年报自十二月最后营业日
theorem reportingCycles (age hire filed year : Nat) (prior day : Bool) :
    (quarterReport prior day age ↔ prior ∨ age≤18) ∧
    quarterReport true true 22 ∧
    (auditPeriod hire 12 filed ∧ year≤30 ↔ hire≤30 ∧ filed≤30 ∧ year≤30) ∧
    ¬auditPeriod 30 13 30 := by
  cases prior <;> cases day <;> simp [quarterReport,auditPeriod] <;> omega

def capitalFloor (base surplus floor : Nat) (stock : Bool) :=
  floor≤surplus+(if stock then base else 0)
def surplusIssue (post capital : Nat) := capital≤2*post
--@ 37953 37957 37958 | 股份行资本和盈余达标仍不必然过盈余转股测试，转后资本101须余51；互助机构仅盈余账户走另一基数 | 以假定固定足额资金需求120测试，真实最低由监管机关确定，股本为已发行流通票面，发行另须事前批准
theorem remainingSurplus (s : Nat) :
    (capitalFloor 101 s 120 true ∧ ¬surplusIssue s 101 ↔ 19≤s ∧ s≤50) ∧
    ¬capitalFloor 101 51 120 false ∧ surplusIssue 51 101 := by
  simp [capitalFloor,surplusIssue]; omega

def commonDividend (impaired arrears retirement same authorized : Bool) :=
  ¬impaired ∧ ¬arrears ∧ retirement ∧ (same ∨ authorized)
def approvalNeeded (annual year last first reserve : Nat) := year+last+first<annual+reserve
--@ 37958 37961 | 年净利100前两年留存30和20须转10则过140另需批准；已获不同期授权仍不能跳过累积优先股欠息或减资损失 | 股份行按季现金普通股利，净利可供，未缺其他条件，区别期间例外与年度总量批准
theorem preferredFirst (annual : Nat) (arrears : Bool) :
    (approvalNeeded annual 100 30 20 10 ↔ 140<annual) ∧
    (commonDividend false arrears true false true ↔ arrears=false) ∧
    ¬commonDividend true false true true true := by
  simp [approvalNeeded,commonDividend]; omega

def optionSale (price par votes : Nat) := par≤price ∧ 100<2*votes
def serviceGrant (votes : Nat) (plan : Bool) := 100<2*votes ∧ plan
def noteClasses (a b lead : Nat) := 120≤3*a ∧ 120≤3*b ∧ 10≤lead
--@ 37962 37963 37965 | 百票职工购股多数为51票，期权路径另有面值门，获批计划可按服务出资；资本债两类各60票须各40，合计80不够 | 前两项董事和主管批准齐，计划授权服务仅免具体形式审批，后例独立资本结构并向每位登记股东挂号书面通知
theorem employeeCapital (votes : Nat) :
    (serviceGrant votes true ∧ ¬optionSale 9 10 votes ↔ 51≤votes) ∧
    optionSale 10 10 51 ∧ noteClasses 40 40 10 ∧
    ¬noteClasses 41 39 10 ∧ ¬noteClasses 40 40 9 := by
  simp [serviceGrant,optionSale,noteClasses]; omega

def accountable (delegated knows wills special : Bool) :=
  ¬delegated ∧ knows ∧ wills ∧ ¬special
def offices (permit mortgages household affiliated : Bool) :=
  permit ∨ (¬mortgages ∧ ¬household) ∨ affiliated
--@ 37964 37967 37968 37972 | 主管许可之外，无房贷且不吸个人储蓄或同控股关联可走兼任例外；不替代高管雇员担保，财务长兜底不履职处罚看明示另派与特罚 | 比较两储蓄行董事，排除成立时旧任，担保额度形式董事会定；另取财务长故意明知漏履适用机构义务，无其余个人直接义务
theorem interlocking (mortgage savings delegated special : Bool) :
    (offices false mortgage savings false ↔ mortgage=false ∧ savings=false) ∧
    offices false true true true ∧
    (accountable delegated true true special ↔ delegated=false ∧ special=false) := by
  simp [offices,accountable]

def recordRight (lead : Nat) (thenOwner nowOwner : Bool) :=
  (lead≤60 ∧ thenOwner,nowOwner)
--@ 37960 37959 | 记录日前六十日内合法定日后转让，不改变原登记人表决权，即使新受让人持满10%触发报告 | 无短期细则，董事会预定记录日，单类100股，原持有者全转，无代理及其他表决权争议
theorem transferBooks (held : Nat) :
    (recordRight 60 true false).1 ∧ ¬(recordRight 60 false true).1 ∧
    (reportTransfer held 100 ↔ 10≤held) := by
  simp [recordRight,reportTransfer]; omega

-- c.168 and c.170. Joint seat feasibility at the first board meeting
-- following the shareholders' annual meeting of a mutual cooperative bank.
def ordinaryBoard (n : Nat) := 5≤n ∧ n≤15
def panels (n officers security officersOnSecurity audit : Nat) :=
  3≤security ∧ 3≤audit ∧ officersOnSecurity≤officers ∧ officersOnSecurity≤security ∧
  security+audit+(officers-officersOnSecurity)≤n
def feasiblePanels (n officers : Nat) :=
  ∃ security overlap audit, panels n officers security overlap audit
--@ 38052 38055 38056 | 互助合作银行董事5至15人只看人数尚不够，双委员会席位可行当且仅当至少6人且非经营高管董事至少3人 | 固定普通实任董事，无荣誉董事、离席、其他利益冲突或特别法调整，年会后首次董事会，两委员会同时在任，审计不得兼担保委员会或经营高管，另查宣誓与个案担保物
theorem committeeFeasibility (n officers : Nat) (h : ordinaryBoard n) :
    (feasiblePanels n officers ↔ 6≤n ∧ officers+3≤n) ∧ 5≤n := by
  refine ⟨⟨?_,?_⟩,h.1⟩
  · rintro ⟨s,o,a,p⟩
    unfold panels at p
    omega
  · intro p
    exact ⟨3,min 3 officers,3,by unfold panels; omega⟩

--@ 38055 38056 | 五人董事会即使另设荣誉董事也无双委员会配置；六人恰好时两会各三且所有经营高管董事必须在担保委员会 | 担保委员会指security committee，负责贷款担保物；真实董事才计入，资深十年获荣誉称谓不增加可供选择人数
theorem tightPanels (o s k a : Nat) :
    ordinaryBoard 5 ∧ ¬feasiblePanels 5 o ∧
    (panels 6 o s k a ↔ s=3 ∧ a=3 ∧ k=o ∧ o≤3) := by
  refine ⟨by unfold ordinaryBoard; omega,?_,?_⟩
  · rintro ⟨x,y,z,p⟩
    unfold panels at p
    omega
  · unfold panels; omega

def eligibleReporters (members interested : Nat) := 2≤members-interested
def oathDeadline (cooperative : Bool) (day : Nat) := day≤if cooperative then 30 else 45
--@ 38055 38056 37983 37986 | 担保委员会三人中一人利害尚余两人可报告，两人利害则不足；审核委员宣誓第31至45日仅互助储蓄行尚在期 | 合作行董事或合格估价人已查验不动产，有利害者不作正式报告，储蓄行审核委员会按第18条，均按当选计算且无例外
theorem twoMembersReport (hits day : Nat) :
    (eligibleReporters 3 hits ↔ hits≤1) ∧
    (oathDeadline false day ∧ ¬oathDeadline true day ↔ 31≤day ∧ day≤45) := by
  simp [eligibleReporters,oathDeadline]; omega

def savingSeats (citizens localTown days investment executive audit : Nat) :=
  11<2*citizens ∧ 2≤localTown ∧ days≤30 ∧ 5≤investment ∧ executive≤1 ∧
  3≤audit ∧ investment+audit≤11
--@ 37979 37981 37982 37986 | 十一受托董事的互助储蓄行，最少六州民及两网点镇居民，审计三人时投资会最多八；另有高管上限 | 取十一人最低规模，居住在当选时、均已或30日内成为存户，审计全非经营高管且与投资分离；投资限行长等四职合计一人，不把所有经营高管当四职
theorem savingsOversight (citizens localCount investment executives : Nat) :
    (savingSeats citizens localCount 30 investment executives 3 ↔
      6≤citizens ∧ 2≤localCount ∧ 5≤investment ∧ investment≤8 ∧ executives≤1) ∧
    ¬savingSeats 11 11 31 5 1 3 := by
  unfold savingSeats; omega

def corporators (n localCount insiders : Nat) :=
  25≤n ∧ n<2*localCount ∧ 5*insiders≤3*n
def attendance (n present : Nat) := 50≤present ∨ (13≤present ∧ n≤4*present)
def specialMeeting (request writtenDays : Nat) (mainTown branchCounty : Bool) :=
  10≤request ∧ 7≤writtenDays ∧ (mainTown ∨ branchCounty)
--@ 37976 37977 37978 | 互助储蓄行25社员时13州内公民居民且任职最多15；13人到会足额至52人，200人以上50人封顶，分行所在县可开特别会 | 社员书面请书记员召集，向全体邮件通知，无董事会另令，人数按至少向上，分行县内不必同镇，排除其他失格
theorem smallAndLarge (n localCount officers : Nat) :
    (corporators 25 localCount officers ↔ 13≤localCount ∧ officers≤15) ∧
    (attendance n 13 ↔ n≤52) ∧ attendance n 50 ∧ ¬attendance 200 49 ∧
    specialMeeting 10 7 false true ∧ ¬specialMeeting 9 7 true false := by
  simp [corporators,attendance,specialMeeting]; omega

def absentElection (notice list copy : Nat) :=
  notice≤10 ∧ list≤60 ∧ list≤copy ∧ copy≤list+10
--@ 37983 37984 | 年会选出缺席书记员，名册先归档再到主管，最迟第70日送副本须第60日归档；第10日才发当选通知不顺延45日宣誓 | 当选日为零、按末址书面通知，宣誓为本人到场，名册完整，未计填补空缺裁量
theorem clerkList (list oath : Nat) :
    (absentElection 10 list 70 ∧ oathDeadline false oath ↔ list=60 ∧ oath≤45) ∧
    ¬absentElection 11 60 61 := by
  simp [absentElection,oathDeadline]; omega

def conference (permitted simultaneous : Bool) (onsite calling : Nat) :=
  onsite+if permitted && simultaneous then calling else 0
def monthsApart (cooperative : Bool) (months : Nat) :=
  months≤if cooperative then 2 else 3
--@ 37980 37994 38053 | 互助储蓄董事十一人现场五加双向通话一过半数；股份储蓄同样计到场，互助合作行无豁免每两月至少一次 | 全员同时听到，章程细则决议未改，前者常会间隔三个月，股份储蓄每季会议频率不换算滚动月，合作行间隔两月
theorem calendarAndCall (canHear : Bool) (months : Nat) :
    (11<2*conference true canHear 5 1 ↔ canHear=true) ∧
    conference false true 5 1=5 ∧
    (monthsApart false months ∧ ¬monthsApart true months ↔ months=3) := by
  cases canHear <;> simp [conference,monthsApart] <;> omega

def writtenBoard (members signed : Nat) (meetingOnly : Bool) :=
  members=signed ∧ ¬meetingOnly
--@ 37975 37988 38052 38065 | 两章互助和股份董事会均有书面或电子全体同意路径，若仅准开会则全签也不行，生效默认最后一签 | 仅董事会，签名去重，本人交指定地址及归档符合要求，未另定生效日，第170章第20条及第168章第21A条各适用两种组织
theorem lastSignature (others penultimate lastDay : Nat) (h : penultimate≤lastDay) :
    ¬writtenBoard (others+1) others false ∧
    writtenBoard (others+1) (others+1) false ∧ ¬writtenBoard 7 7 true ∧
    max penultimate lastDay=lastDay := by
  simp [writtenBoard]; omega

def sharesQuorum (own proxyAge : Nat) (opposition endMeeting : Bool) :=
  100<2*(own+if proxyAge≤6 ∧ ¬opposition ∧ ¬endMeeting then 1 else 0)
def memberCapacity (age voted trusts : Nat) := 18≤age ∧ voted=0 ∧ trusts≤1
--@ 37989 37990 38058 38059 38054 | 两类股份行百票自持50加一股共有代理，六个月有效边界与反对通知左右过半；互助合作行另须满十八且不得重复身份 | 无更高法定人数，代理一共有人签、书面特定异议在行使时前，最终休会后失效；另取受托人仅代一信托，不适用法定代理例外
theorem decisiveProxy (age : Nat) (object : Bool) :
    (sharesQuorum 50 age object false ↔ age≤6 ∧ object=false) ∧
    ¬sharesQuorum 50 6 false true ∧ memberCapacity 18 0 1 ∧
    ¬memberCapacity 18 1 1 ∧ ¬memberCapacity 18 0 2 ∧ ¬memberCapacity 17 0 1 := by
  cases object <;> simp [sharesQuorum,memberCapacity] <;> split <;> omega

def stockDirectors (n residents selfElected term : Nat) :=
  7≤n ∧ n≤25 ∧ n<2*residents ∧ selfElected≤2 ∧ term≤3
def presidentChoice (byBoard fromBoard : Bool) := byBoard ∧ fromBoard
--@ 37992 37993 38060 38061 | 两类股份银行董事人数同为七至二十五，七人时须四位州内公民居民，董事会自行选最多二人；行长须由董事会从内部选 | 普通任期至多三年，已获细则授权及现任多数，无补缺，书记员由股东选，主席可另指定
theorem electionBalance (residents selfElected : Nat) :
    (stockDirectors 7 residents selfElected 3 ↔ 4≤residents ∧ selfElected≤2) ∧
    ¬stockDirectors 26 26 0 3 ∧ ¬presidentChoice true false ∧ presidentChoice true true := by
  simp [stockDirectors,presidentChoice]; omega

def auxiliary (fair necessary : Bool) := fair ∧ necessary
def treasurerPower (bylaws assistant express : Bool) := (bylaws ∧ assistant) ∨ express
--@ 37985 37987 38064 38053 38057 | 两章附带权路径均检合理推知和按行业惯例合理必要；互助储蓄可订一般细则，互助合作须订，合作行助理司库可履全部司库职责 | 限无明文独立权并按两条件合并读法，细则不得冲突，助理已设置当选，司库本人另有职责，存管受董事会限制
theorem treasuryDuties (necessary appointed : Bool) :
    (auxiliary true necessary ↔ necessary=true) ∧ ¬auxiliary false true ∧
    (treasurerPower true appointed false ↔ appointed=true) ∧
    ¬treasurerPower false true false := by
  simp [auxiliary,treasurerPower]

def receivership (consistent accepted : Bool) (year : Nat) :=
  1955<year ∨ (year<1955 ∧ (consistent ∨ accepted))
def regulatingBoard (banks revenue treasurer : Bool) := banks ∧ revenue ∧ treasurer
--@ 37974 38051 37999 | 两章设立机关均有银行和税收主管与州司库；1955年前储蓄行与章程抵触的本章条款另须社员接受 | 限设立机关组成非表决，接受限本章，年会或专会，避开1955年元旦，在后例1956年无旧章程限制
theorem savingsContinuity (accept : Bool) :
    (receivership false accept 1954 ↔ accept=true) ∧ receivership false false 1956 ∧
    regulatingBoard true true true ∧ ¬regulatingBoard true false true := by
  simp [receivership,regulatingBoard]

def proposed (founders weeks : Nat) (adequate : Bool) :=
  15≤founders ∧ 3≤weeks ∧ adequate
def initialSummons (majority lead : Nat) (designated waived : Bool) :=
  waived ∨ ((designated ∨ 15<2*majority) ∧ 7≤lead)
--@ 38004 38005 38006 38075 38076 38077 | 储蓄和合作行均十五人起，书面设立协议、董事会认定足额资本与三周连刊并存，证书一年后未开业须看展期 | 固定本州总行、按指定报每周刊、交费及公益条件齐，证书为设立阶段，资本据计划判断非统一定额，满年按逾12个月计
theorem certificateClock (n weeks months : Nat) (extension : Bool) :
    (proposed n weeks true ∧ (months≤12 ∨ extension) ↔
      15≤n ∧ 3≤weeks ∧ (months≤12 ∨ extension)) ∧
    ¬proposed 16 3 false ∧ ¬proposed 14 4 true := by
  simp [proposed,and_assoc]

def boardSignature (president clerk : Bool) (n yes : Nat) := president ∧ clerk ∧ n<2*yes
def beginBusiness (cash insured certificate : Bool) := cash ∧ insured ∧ certificate
--@ 38007 38078 38008 38079 | 两类十五名发起人未指定召集人时须八人签通知，首次会议选出的七董事组织文件另须四人与行长书记员 | 普通股份银行，通知均送并记录，豁免限全员书面，文件两份分别报主管及州务卿，书记员或秘书
theorem firstNotice (signers lead yes : Nat) :
    (initialSummons signers lead false false ∧ boardSignature true true 7 yes ↔
      8≤signers ∧ 7≤lead ∧ 4≤yes) ∧
    initialSummons 0 0 false true ∧ ¬boardSignature true false 7 7 := by
  simp [initialSummons,boardSignature]; omega

--@ 38009 38080 37964 | 储蓄及合作股份银行全额现金与FDIC资格还不能替代开业证，人员担保的形式程度另由本银行董事会定 | 股款盈余及未分利润已缴，名册检查人员资格等齐，董事会定担保额度只测等额覆盖，实际法定条件仍另查
theorem personnelCoverage (required held : Nat) (certificate : Bool) :
    (beginBusiness true true certificate ∧ required≤held ↔ certificate ∧ required≤held) ∧
    ¬beginBusiness true true false ∧ ¬beginBusiness true false true := by
  simp [beginBusiness]

def associationApproval (banks yes : Nat) (approved : Bool) := 15≤banks ∧ 11<2*yes ∧ approved
def retirementDate (savings : Bool) (day : Nat) := day≤if savings then 1201 else 801
--@ 37997 38067 38068 | 两类退休协会各十五行，每行十一名表决人至少六同意并获主管批准；各期报告分十二月一日与八月一日 | 逐行最低赞成人数，沿法条trustees用语，合作行合格401计划，储蓄截至十月底、合作截至前十二月底，当前有效月日编码
theorem differentReports (yes day : Nat) :
    (associationApproval 15 yes true ↔ 6≤yes) ∧ ¬associationApproval 14 11 true ∧
    (retirementDate true day ∧ ¬retirementDate false day ↔ 801<day ∧ day≤1201) := by
  simp [associationApproval,retirementDate]; omega

def benefitScope (participating qualified welfare : Bool) := participating ∧ (¬qualified ∨ welfare)
def benefitReport (months : Nat) (initialTrustees filed : Bool) := months≤6 ∧ initialTrustees ∧ filed
--@ 38000 38001 38070 38071 | 两类另设福利协会均由退休协会参与会员构成，非401合格退休或福利两路；原受托人任首任并报细则，财年后六月内报告 | 固定适格雇员，福利路径独立，报告起点不是退休协会的统一日历截止日
theorem nonQualified (q w : Bool) (months : Nat) :
    (benefitScope true q w ∧ benefitReport months true true ↔
      (q=false ∨ w) ∧ months≤6) ∧ ¬benefitReport 6 false true := by
  simp [benefitScope,benefitReport]

def transferBan (past before support : Bool) := ¬(past ∧ before) ∧ ¬support
--@ 37998 38002 38069 38072 | 两类银行的退休与福利协会四条均保留扶养令，参与行购入既往服务延期年金转回银行限实际退休前 | 仅检该条转让障碍，past包含指定银行、合同及合格雇员，扶养限208、209、273章命令，未推其他法当然允许
theorem pensionException (past support : Bool) :
    (transferBan past false support ∧ ¬transferBan past true support ↔ past ∧ support=false) ∧
    ¬transferBan false false true := by
  cases past <;> cases support <;> simp [transferBan]

-- Former c.169. All expressions with legacy in the name are historical.
def legacyBond (weekly : Nat) := max 50000 (2*weekly)
def legacyEntry (sites licences : Nat) (foreign excluded : Bool) :=
  foreign ∧ ¬excluded ∧ licences≥sites
--@ 38011 38019 38023 | 旧169章境外汇款，两地点须各有执照，保证仅一份，以周合计25000为最低额起变点 | 仅2025普通非豁免非银行、主管已定周均，无加额令，固定本地两点，无多州系统变例，2026元旦废止
theorem legacyLocations (a b licences : Nat) :
    (legacyBond (a+b)=50000 ↔ a+b≤25000) ∧
    (legacyEntry 2 licences true false ↔ 2≤licences) ∧
    ¬legacyEntry 2 2 false false ∧ ¬legacyEntry 2 2 true true := by
  simp [legacyBond,legacyEntry]; omega

def legacySecurity (accepted impaired : Bool) (posted : Nat) :=
  (accepted,if accepted && impaired then 50000-posted else 0)
def legacyAction (injured official : Bool) := (injured,official)
--@ 38020 38021 38022 38017 | 旧法替代担保证券入公开登记，价值实质受损须补足，受害人追保证与主管请求制止两路可并存 | 2025适用旧169章，保证额50000，经双审同意且州司库已接纳，币值不超过原保证；仅分两类原告之高等法院途径
theorem legacyPublicBond (held : Nat) (h : held≤50000) :
    (legacySecurity true true held).1=true ∧
    held+(legacySecurity true true held).2=50000 ∧
    (legacySecurity true false held).2=0 ∧
    legacyAction true true=(true,true) ∧ legacyAction false true=(false,true) := by
  simp [legacySecurity,legacyAction]; omega

def legacyInspection (licensed cause : Bool) := licensed ∨ (¬licensed ∧ cause)
def correction (days : Nat) (cause : Bool) := if cause then 0 else 5*(days-15)
--@ 38012 38013 38026 | 旧法持牌留档至少三年、查账账单收后三十日，非持牌调查需合理怀疑；年报补正15日后每日五元另有正当理由例外 | 2025旧169章，持牌已收检查指令，补正按通知后已过完整日计，期间持续不改且以宽限届满后才计费，非持牌不套账单
theorem legacySupervision (d : Nat) (cause : Bool) :
    (legacyInspection false cause ↔ cause=true) ∧ legacyInspection true false ∧
    (d≤30 ∧ 0<correction d false ↔ 16≤d ∧ d≤30) ∧
    correction d true=0 ∧ ¬(2≥(3:Nat)) := by
  simp [legacyInspection,correction]; omega

def legacyTransfer (day : Nat) (form exception : Bool) :=
  exception ∨ (day≤7 ∧ form)
def legacySentence (fine months : Nat) := fine≤1000 ∧ months≤12
--@ 38024 38025 38018 | 旧法汇出七日期限与核准收据并存，任缺一项越界；旧法罚金一千和监禁一年可并 | 2025年仅普通持牌境外汇款，无授权规章调整例外，不推第七条已作特定豁免；仅测单罪并罚上界
theorem legacyDispatch (d : Nat) (receipt : Bool) :
    (¬legacyTransfer d receipt false ↔ 8≤d ∨ receipt=false) ∧
    legacySentence 1000 12 ∧ ¬legacySentence 1001 0 := by
  cases receipt <;> simp [legacyTransfer,legacySentence] <;> omega

def ordinarySuspension (violation defect hearing : Bool) :=
  (violation ∨ defect) ∧ hearing
def temporaryOrder (finding : Bool) (days : Nat) := finding ∧ days≤20
--@ 38014 38015 38038 38039 | 旧汇款与现兑票两制普通暂停可由原会拒发之事实触发；临时停止令要求不可弥补公共损害书面判断，书面申请收到后20日内排期 | 各取2025与2026，普通暂停只看通知听审后路径，未把临时停止令当吊销，日数为排期非举行；169A第8条指向9(a)照录不改
theorem schedules (days : Nat) (hearing : Bool) :
    (ordinarySuspension false true hearing ↔ hearing=true) ∧
    (temporaryOrder true days ∧ ¬ordinarySuspension true false hearing ↔
      days≤20 ∧ hearing=false) ∧ ¬temporaryOrder false 1 := by
  simp [ordinarySuspension,temporaryOrder]

def cashLicense (cents : Nat) (excluded licensed : Bool) :=
  100<cents ∧ ¬excluded ∧ ¬licensed
def cashExposure (cents days : Nat) (excluded licensed : Bool) :=
  if 100<cents ∧ ¬excluded ∧ ¬licensed then 500*days else 0
--@ 38027 38032 38030 38031 | 兑付收费每张超过一美元才触发，非豁免未领证持续三日罚金分日总上限1500，兼有93A违法及民事执行路径 | 普通非银行按同费率持续兑票，第2条本身违反，区分票数与日数，未判93A损失或合并量刑
theorem casherThreshold (cents : Nat) :
    (cashExposure cents 3 false false=1500 ↔ 101≤cents) ∧
    ¬cashLicense 100 false false ∧ ¬cashLicense 101 true false ∧
    ¬cashLicense 101 false true := by
  simp [cashExposure,cashLicense]; omega

def mobileApplication (registration alternate area : Bool) :=
  (registration ∨ alternate) ∧ area
def changeArea (added newPermit prior : Bool) :=
  prior ∧ (added=true → newPermit=true)
--@ 38033 38035 38036 | 流动车申请可用其他满意识别但不得缺地区描述，改区事前审批，新增区域另领证；单改营业时间仍须立即书面报 | 已在申请列具体时段，区域变更理由及调查费齐，假定保留原区并另加地区，费表修订另须逐点展示
theorem mobileCash (area permit : Bool) :
    (mobileApplication false true area ↔ area=true) ∧
    (changeArea true permit true ↔ permit=true) ∧
    ¬changeArea false true false ∧ ¬mobileApplication false false true := by
  simp [mobileApplication,changeArea]

def patronReceipt (amount fee proceeds : Bool) := amount ∧ fee ∧ proceeds
def feeDisplay (filed posted : Bool) := filed ∧ posted
--@ 38036 38037 38028 | 兑票年费表已报且逐点张贴仍不能替代逐客实收额，检查费账单收后三十日内付 | 三项收据含票额费用实收，表内修订亦展示，不涉监管其他费用
theorem cashReceipts (paid : Bool) (d : Nat) :
    (feeDisplay true true ∧ d≤30 ∧ ¬patronReceipt true true paid ↔ d≤30 ∧ paid=false) ∧
    ¬feeDisplay true false ∧ ¬patronReceipt true false true := by
  simp [feeDisplay,patronReceipt]

def payeeException (signed holdsOut extinguished : Bool) :=
  signed ∧ holdsOut ∧ extinguished
def unlicensedRoute (written inScope exempt outside : Bool) :=
  (written ∧ inScope) ∨ (exempt ∧ ¬outside)
--@ 38043 38045 | 169B收款人代理须书面、公示、收款即清偿且无付款人风险，超免除范围失第二路；持牌商书面授权代表可另走第一路 | 非汇款本身之货物价款，2026年七月后非过渡，代表身份已指定，未兼其他豁免，涵盖自称营业
theorem payeeModel (extinguished : Bool) :
    (payeeException true true extinguished ↔ extinguished=true) ∧
    ¬payeeException false true true ∧ ¬unlicensedRoute false false true true ∧
    unlicensedRoute true true false false ∧ ¬unlicensedRoute true false false false := by
  simp [payeeException,unlicensedRoute]

def presumptive (shares : Nat) (rebutted : Bool) :=
  25≤shares ∨ (10≤shares ∧ ¬rebutted)
def controlNotice (inheritance prior : Bool) (postDays : Nat) :=
  if inheritance then postDays≤15 else prior=true
--@ 38040 38046 | 169B百份表决权，仅10到24份区间受成功反驳推定影响，继承取得控制免事前但须15日报 | 2026年，投票份额按归并后给定，无人事控制或实际影响另路，反驳限符合条件被动投资者；普通取得无其余事后例外，另换关键个人不视为取得
theorem passiveVoting (votes d : Nat) :
    (presumptive votes false ∧ ¬presumptive votes true ↔ 10≤votes ∧ votes≤24) ∧
    (controlNotice true false d ∧ ¬controlNotice false false d ↔ d≤15) ∧
    ¬controlNotice true false 16 := by
  simp [presumptive,controlNotice]; omega

def newBond (average : Nat) := min 500000 (max 100000 average)
def waivedCalculation (posted : Nat) := posted=500000
--@ 38040 38050 38019 | 新制三个月日均负债10万至50万间等于保证额，足额最高档可免算；恰日均20万时等于旧制当且仅当周均汇出10万 | 2026新169B与2025旧169按各自独立口径，90日季每日末合计1800万，未用豁免、额外保证或旧制加额，金额均美元
theorem changedBond (average weekly : Nat) :
    ((newBond average=average) ↔ 100000≤average ∧ average≤500000) ∧
    (newBond (18000000/90)=legacyBond weekly ↔ weekly=100000) ∧
    waivedCalculation (newBond 600000) ∧ ¬waivedCalculation 499999 := by
  unfold newBond legacyBond waivedCalculation; omega

def tangible (asset : Nat) :=
  max 20000000 (6*min asset 100000000)+4*min (asset-100000000) 900000000+
    (asset-1000000000)
--@ 38050 | 有形净值按分段累进并用二百分之一美元精确衡量，十亿资产需2100万，过线后增量0.5%，十万元底至资产3333333 | 输入整美元，三段3%、2%、0.5%，不合并保证金和许可投资，无正当理由减免
theorem marginalAssets (a : Nat) :
    (tangible a=20000000 ↔ a≤3333333) ∧
    tangible (1000000000+a)=200*21000000+a := by
  unfold tangible; omega

def filings (days : Nat) (conditionExtension : Bool) :=
  ((days≤45 ∨ conditionExtension) ∧ days≤45 ∧ days≤90)
def administrativeCosts (count costs : Nat) := 2000*count+costs
--@ 38047 38041 | 第四季同财年末，状态报告单独延期不放宽同时报授权代表的45日及财政90日；违规按日或交易数两算法的本金上限差可比较 | 持牌且有代表，三份同日报，授权代表报告无程序调整，仅比较主管可处上限含相同合理费用，不叠两制
theorem delegatesReport (d t costs : Nat) (extension : Bool) :
    (filings d extension ↔ d≤45) ∧
    (administrativeCosts t costs>administrativeCosts d costs ↔ d<t) := by
  unfold filings administrativeCosts; omega

def moneyVersion (year : Nat) :=
  (decide (2025≤year),decide (2026≤year),decide (2026≤year))
def confidential (agreement publicNeed : Bool) := agreement ∨ publicNeed
--@ 38044 38042 38045 | 第3条协作保密与公开例外先于跨州统一解释考量和第4条牌照，2025年初仅首条已适用，2026三者均进入 | 依固定库日期，按各年度一月一日，保密资料第3条(b)(2)限州或联邦机关代表书面保密或主管按66章认定公共必要；统一性是考虑义务非他州规则自动适用
theorem staggeredDates (year : Nat) (agreement : Bool) :
    (moneyVersion year=(true,false,false) ↔ year=2025) ∧
    moneyVersion 2026=(true,true,true) ∧
    (confidential agreement false ↔ agreement=true) ∧ confidential false true := by
  simp [moneyVersion,confidential]; omega

-- c.172. A common share is a share other than a preferred one.
def directorStock (preferred lien indirect : Bool) (stake par value : Nat) :=
  ¬preferred ∧ ¬lien ∧ (indirect=true → 75≤stake) ∧ (1000≤par ∨ 1000≤value)
def residencyWaiver (global applied granted : Bool) (residents : Nat) :=
  7<2*residents ∨ (global ∧ applied ∧ granted)
--@ 38185 38188 | 信托公司董事持母公司普通股须母公司至少持75%，无负担且面额或就任市值千元；全球托管的居住豁免不补持股 | 七董事，本人实有，居住豁免已书面申请并获全免，不以优先股充任，限按第12条前段
theorem qualifyingHolding (stake value : Nat) :
    (directorStock false false true stake 900 value ↔ 75≤stake ∧ 1000≤value) ∧
    directorStock false false false 0 1000 900 ∧
    ¬directorStock true false true 100 1000 1000 ∧
    residencyWaiver true true true 3 ∧ ¬residencyWaiver true true false 3 := by
  simp [directorStock,residencyWaiver]

def recordProxy (holder challenged invalid : Bool) (age : Nat) :=
  holder ∧ age≤6 ∧ ¬(challenged ∧ invalid)
def electionTrust (votes : Nat) (proxy presentBoard chosen : Bool) :=
  100<2*(votes+if proxy then 2 else 0) ∧ presentBoard ∧ chosen
--@ 38186 38187 38189 | 信托公司百股大会49股亲到，另两股未被推翻的代理才补过半；选出书记员仍不同于董事会从内部选行长 | 固定在登记持有人名下、终局休会前、挑战限及时并由异议方举证，无更高门槛；仅检股东法定人数与行长两条件
theorem challengeBurden (proof proxy : Bool) :
    (recordProxy true true proof 6 ↔ proof=false) ∧
    recordProxy true false true 6 ∧ ¬recordProxy true false false 7 ∧
    (electionTrust 49 proxy true true ↔ proxy=true) ∧
    ¬electionTrust 51 true false true := by
  cases proxy <;> simp [recordProxy,electionTrust]

def consentDay (waived meetingOnly : Bool) (consents date : Nat) :=
  (waived,if ¬meetingOnly ∧ consents=7 then some date else none)
--@ 38190 | 信托董事会免按季开会不免无会行动全体同意，最后一人电子交付即默认生效，强制开会则分流 | 七董事，频率豁免经书面申请获准，材料载明议案按址交付并归档，未另定生效日
theorem frequencyWaiver (waived : Bool) (day : Nat) :
    consentDay waived false 7 day=(waived,some day) ∧
    consentDay true false 6 day=(true,none) ∧
    consentDay true true 7 day=(true,none) := by
  simp [consentDay]

def limitedActivity (written filed : Bool) (month : Nat) (loan deposit : Bool) :=
  written ∧ filed ∧ month≤12 ∧ ¬loan ∧ ¬deposit
def otherState (elapsed : Nat) (extended representative licensed : Bool) :=
  30≤elapsed ∧ ¬extended ∧ ¬(representative ∧ licensed)
--@ 38193 38204 | 附带权不能给限定目的信托公司补贷款吸存权，证书并归档后须一年内开业；异州代表处即逾30日也不能办持牌业务 | 非律师或已有法定受托授权例外，资金与其他条件齐；异州资料齐无延长，三十日按收件后届满，另守所在地法
theorem representativeNotBranch (m d : Nat) :
    (limitedActivity true true m false false ↔ m≤12) ∧
    ¬limitedActivity true true 1 true false ∧ ¬limitedActivity true true 1 false true ∧
    (otherState d false true false ↔ 30≤d) ∧ ¬otherState 31 false true true := by
  simp [limitedActivity,otherState]

def fundStillRequired (converted unrelated otherwiseCovered : Bool) :=
  converted ∧ unrelated ∧ otherwiseCovered
--@ 38204 37818 | 限定目的公司若由普通信托公司转换、后涉非关联交易且无转换本受住房基金条约束，仍须收到安排通知 | 仅取末段反规避转引，其他审批独立，不反推不适用本段则当然免受全章
theorem fundAfterConversion (unrelated covered : Bool) :
    (fundStillRequired true unrelated covered ↔ unrelated ∧ covered) ∧
    ¬fundStillRequired false true true ∧ ¬boardGate 10000 1000000 9000 10 false := by
  simp [fundStillRequired,boardGate]

def grantSurvival (incorporated began : Nat) (extension : Bool) :=
  max incorporated began≤12 ∨ extension
--@ 38197 38199 38200 | 普通信托公司十五人三周连刊经判资本足额，首证存续一年内须兼成立开业，仅成立仍不足 | 本州总行及书面协议齐，指定报纸每周刊，公益审查独立，按整月计，排除正当理由展期
theorem dualMilestone (n weeks start : Nat) :
    (proposed n weeks true ∧ grantSurvival 9 start false ↔
      15≤n ∧ 3≤weeks ∧ start≤12) ∧
    ¬proposed 15 3 false ∧ ¬grantSurvival 11 13 false := by
  simp [proposed,grantSurvival,and_assoc]; omega

--@ 38201 38202 38203 | 普通信托公司指定召集人虽免多数签通知但须七日，九董事章程双本仍须五人联签，开业另须FDIC及业务证 | 无全员放弃，行长、秘书齐签，两份分别送主管及州务卿，普通股份现金全缴，其他条件齐
theorem designatedFounder (lead yes : Nat) (fdic : Bool) :
    (initialSummons 1 lead true false ∧ boardSignature true true 9 yes ∧
      beginBusiness true fdic true ↔ 7≤lead ∧ 5≤yes ∧ fdic) ∧
    ¬beginBusiness true true false := by
  simp [initialSummons,boardSignature,beginBusiness]; omega

-- c.179. Keep common property distinct from individually owned lots
-- under one fence; voting thresholds and service differ.
def commonCall (applicants posted : Nat) (published : Bool) :=
  5≤applicants ∧ 14≤posted ∧ published
def fieldCall (owners applicants personal : Nat) (fenced unanimous posted : Bool) :=
  5≤owners ∧ (fenced ∨ unanimous) ∧ 2≤applicants ∧ (14≤personal ∨ posted)
--@ 39763 39774 39772 39773 | 共同地产组织申请至少五人且张贴加登报，共围田地五业主中两人可请令，逐人提前十四日通知可替代公告 | 前者书面陈明公司目的交治安法官、公告由受令人签，县内有报；后者为分属地块、已围或全同意，posted指整套公告齐
theorem distinctWarrants (applicants days : Nat) :
    (fieldCall 5 applicants days false true false ∧ ¬commonCall applicants 14 true ↔
      2≤applicants ∧ applicants≤4 ∧ 14≤days) ∧
    ¬commonCall 6 14 false ∧ ¬fieldCall 4 4 14 true false true := by
  simp [fieldCall,commonCall]; omega

def organizeLand (heads shares : Nat) := 12<2*heads ∧ 120<2*shares
def sellLand (all heads shares : Nat) (listed : Bool) :=
  10≤all ∧ 2*all<3*heads ∧ 240<3*shares ∧ listed
--@ 39785 39768 39802 39764 | 十二业主共120份且全参加，成立须七人61份，出售须九人81份，恰三分二或通知漏项均不够 | 股份已知，缺席均以书面代理计，分别合法会议且十人门满足，成立后另须具结审批缴费归档
theorem weightedSale (h v : Nat) :
    (organizeLand h v ↔ 7≤h ∧ 61≤v) ∧
    (sellLand 12 h v true ↔ 9≤h ∧ 81≤v) ∧
    ¬sellLand 12 8 120 true ∧ ¬sellLand 12 12 80 true ∧ ¬sellLand 12 12 120 false := by
  simp [organizeLand,sellLand]; omega

def winding (years : Nat) (settlement : Bool) := years<10 ∧ settlement
def custody (divided deposited : Bool) := (divided && deposited,!(divided && deposited))
--@ 39769 39770 39771 39796 | 最终分割后可付费移交所在镇书记员，此前会议表决由宣誓书记员保存；移交不使十年清债筹款期提前结束 | 固定已最终分割，存档含副本认证权限，整年按已过周年，原业主及继承人仍负债，不扩至新业务
theorem recordsSurvive (y : Nat) (deposited : Bool) :
    custody true deposited=(deposited,!deposited) ∧
    (winding y true ↔ y<10) ∧ ¬winding 9 false ∧ ¬winding 10 true := by
  simp [custody,winding]

def monetaryRule (fine : Nat) (approved : Bool) :=
  fine=0 ∨ (fine≤3 ∧ approved)
def officerCollection (bylaw disobedience : Bool) := bylaw ∨ disobedience
--@ 39800 39801 39798 | 附罚细则逐次三元且须县批，会议主持人无拘禁、逐出权，违令金钱罚与细则罚均由司库以自己名义追 | 合法细则，零表示不附罚；违令按镇会同类另定，未套三元；司库代集体受领
theorem moderatorPowers (fine : Nat) :
    (monetaryRule fine true ∧ ¬monetaryRule fine false ↔ 1≤fine ∧ fine≤3) ∧
    officerCollection true false ∧ officerCollection false true ∧
    ¬officerCollection false false := by
  simp [monetaryRule,officerCollection]; omega

def actionBar (corporate same privateAction : Bool) :=
  corporate ∧ same ∧ privateAction
def levy (share assessment : Nat) := 12*assessment=120*share
--@ 39799 39765 | 共同地产受侵公司已起诉，同一侵害个人案才有本条妨诉抗辩；管理摊款另按份额不按诉讼人数 | 已合法表决征120元，共12份，按整元恰可分，不推法院自动驳回，未用分属地块牲畜条
theorem commonTrespass (same : Bool) (share charge : Nat) :
    (actionBar true same true ↔ same=true) ∧ ¬actionBar false true true ∧
    (levy share charge ↔ charge=10*share) := by
  simp [actionBar,levy]; omega

def fieldAssessment (assessors : Nat) (sworn warrant : Bool) :=
  3≤assessors ∧ sworn ∧ warrant
def fieldCollection (owners levyAmount : Nat) (ordered : Bool) :=
  100*levyAmount=400*owners ∧ ordered
--@ 39775 39780 39781 | 三估价员门与书记员令状各自必需，百份四百元则逐份四元，争议另可向县委员申请减免 | 共围田地已选书记员、估价员及征收人，前两职宣誓，应纳份额已剔豁免，征收人按令向指定人员交付
theorem warrantAndRates (n share amount : Nat) :
    (fieldAssessment n true true ∧ fieldCollection share amount true ↔
      3≤n ∧ amount=4*share) ∧ ¬fieldAssessment 4 false true ∧ ¬fieldAssessment 4 true false := by
  simp [fieldAssessment,fieldCollection]; omega

def grazingInterest (total exclusive : Nat) := total-exclusive
def inField (commonIssue ownUse : Bool) := commonIssue ∨ ownUse
--@ 39777 39778 39773 39790 | 放牧表决须剔专围地，原60对40份，首人专围20份即从领先到平手，专围免共同支出亦不得以此地控制余地 | 固定地价已知按相对价值计，自费足围，第二人未专围，公平共益规则只及共同事项，非共同耕作自决
theorem pastureVote (enclosed : Nat) (h : enclosed≤60) :
    (40<grazingInterest 60 enclosed ↔ enclosed<20) ∧
    (40=grazingInterest 60 enclosed ↔ enclosed=20) ∧
    ¬inField false false ∧ inField false true := by
  simp [grazingInterest,inField]; omega

def trespassingStock (count entry exit : Nat) :=
  5<count ∨ entry<10 ∨ 20<exit
def fieldRemedy (stranger injury : Bool) (beasts entry exit : Nat) :=
  ((stranger && injury),(!stranger && decide (5<beasts ∨ entry<10 ∨ 20<exit)))
--@ 39776 39779 39782 | 业主超量、早放或迟撤各自构成侵入且可扣留，外人牲畜致损走单独围地同等救济，可选至少一名驱畜员 | 有效规则上限五头第十至二十日，真有入场，非业主致损另算，不推必扣或自动赔偿；驱畜员限同镇权限
theorem earlyEntry (heads entry leave : Nat) (someHeads : 0<heads) :
    (¬trespassingStock heads entry leave ↔
      1≤heads ∧ heads≤5 ∧ 10≤entry ∧ leave≤20) ∧
    fieldRemedy true true 7 8 24=(true,false) ∧
    fieldRemedy false true 5 9 20=(false,true) := by
  simp [trespassingStock,fieldRemedy]; omega

def fenceGate (used separated agreed : Bool) (viewers : Nat) :=
  used ∧ ¬separated ∧ (agreed ∨ 2≤viewers)
--@ 39783 39784 39786 39790 | 使用中未独围地无协议须至少两验篱员，实物按使用亩数、难分费用按权益，比例可相反；完全弃用则免 | 两人使用亩数3比1、权益1比3，围栏80可分、共费80另计，分段适宜，弃用含不种草木不放牧，排除自费足围
theorem differentFenceWeights (viewers length charge : Nat) :
    (fenceGate true false false viewers ↔ 2≤viewers) ∧
    fenceGate true false true 0 ∧ ¬fenceGate false false true 2 ∧
    ¬fenceGate true true true 2 ∧
    (4*length=3*80 ∧ 4*charge=80 ↔ length=60 ∧ charge=20) := by
  simp [fenceGate]; omega

def repairRoute (urgent : Bool) (hours : Nat) :=
  (if urgent then 24 else 72)<hours
def repairClaim (repair fees : Nat) := 2*(repair+fees)
--@ 39787 39788 39789 | 急迫风灾与普通缺损替修窗口在通知后整25至72小时分流，双倍追偿含核定费用，通知催告一个月未付另可侵权求偿 | 验篱员通知且义务人未修，风灾突然且谷草立刻受险，普通三日按连续24小时简化，至少两人审足签定，催收月按历月不折天
theorem urgentFence (hours cost fees : Nat) :
    (repairRoute true hours ∧ ¬repairRoute false hours ↔ 25≤hours ∧ hours≤72) ∧
    (2*cost<repairClaim cost fees ↔ 0<fees) := by
  simp [repairRoute,repairClaim]; omega

def boundaries (unfenced requested failed : Bool) (days : Nat) :=
  if unfenced ∧ requested ∧ failed ∧ 7≤days then 2 else 0
def fieldOfficer (chosen : Bool) (n : Nat) := chosen=true → 1≤n
--@ 39791 39776 | 未围土地相邻人两年期请求立界石，通知期满不履每次二元归邻人；另选驱畜员非必要，决定选则一人起 | 本期已到应履时点，七日按完整届满，界石共担不推定均半，罚没不是驱畜员报酬
theorem lineStones (d n : Nat) :
    (boundaries true true true d=2 ↔ 7≤d) ∧
    boundaries false true true 9=0 ∧ boundaries true false true 9=0 ∧
    (fieldOfficer true n ↔ 1≤n) ∧ fieldOfficer false 0 := by
  simp [boundaries,fieldOfficer]

def courtField (parcels votes : Nat) (heard benefit : Bool) :=
  5≤parcels ∧ 100<2*votes ∧ heard ∧ benefit
def terminateField (votes months : Nat) := 100<2*votes ∧ 6≤months
--@ 39792 39793 39797 39772 | 五地块、四业主可过法院共围地数量门，但沿用合意围地规则仍不满足五业主常会门；撤销表决另等六月届满 | 权益百份，多数申请已通知听审且共益，法院裁量且命令实际作出；撤销另设合法专会，未推四人必有会议渠道
theorem parcelsNotOwners (votes months : Nat) :
    (courtField 5 votes true true ↔ 51≤votes) ∧ ¬fieldCall 4 4 14 true false true ∧
    (terminateField votes months ↔ 51≤votes ∧ 6≤months) ∧ ¬terminateField 50 10 := by
  simp [courtField,fieldCall,terminateField]; omega

def divisionPetition (applicants present opposed lead committee : Nat) :=
  3≤applicants ∧ present<2*opposed ∧ 30≤lead ∧ committee=5
def separateBodies (returned accepted : Bool) := returned ∧ accepted
--@ 39794 39795 | 请求分场三人起，出席80份须至少41份拒绝，向书记员送达至少三十日后才可委五人，回报待法院接受才分体 | 依法预告特会书面申请、再向法院同请，委员会为本县适格无利害人，法院有裁量，成员签署回报且认定适宜
theorem divisionTiming (votes lead : Nat) :
    (divisionPetition 3 80 votes lead 5 ↔ 41≤votes ∧ 30≤lead) ∧
    ¬divisionPetition 2 80 60 31 5 ∧ ¬divisionPetition 3 80 60 31 4 ∧
    ¬separateBodies true false ∧ separateBodies true true := by
  simp [divisionPetition,separateBodies]; omega

-- Boundary checks: preserve actual subject and procedure changes.
def feeRisk (family payee maker insuff noAccount : Bool) :=
  family ∧ payee ∧ ¬maker ∧ (insuff ∨ noAccount)
--@ 38119 | 持同一费表只要出票人无户即可入退票保护，无须再叠加余额不足；若收款人也是出票人则不入本款 | 州信用社家庭账户，已由收款人存入，支付被拒且由所给原因，未推保护范围外自由收费
theorem makerIdentity (maker insufficient : Bool) :
    (feeRisk true true maker insufficient true ↔ maker=false) ∧
    feeRisk true true false true false ∧ ¬feeRisk true true false false false ∧
    ¬feeRisk false true false true true := by
  simp [feeRisk]

def antiTying (condition approved disclosures acknowledged : Bool) :=
  ¬condition ∧ approved ∧ disclosures ∧ acknowledged
def serviceBank (generalServices licensed : Bool) := (generalServices,licensed)
--@ 37904 37906 | 即使通过第三方订购通常合规服务，仍须销售人持牌；随贷款招揽保险须书面批准披露并获双回执，且不得搭售 | 直接关联个别信贷申请，排除无关群发营销；两文件已实际书面提供，回执书面，永久记录另须，计划及产品其他条件满足
theorem insuranceTiming (ack conditioned : Bool) :
    serviceBank true false=(true,false) ∧
    (antiTying conditioned true true ack ↔ conditioned=false ∧ ack) ∧
    ¬antiTying false true false true ∧ ¬antiTying true true true true := by
  simp [serviceBank,antiTying]

def regulatorCycle (strong : Bool) (months : Nat) (calendar : Bool) :=
  if strong then months≤18 else calendar=true
def calendarVisits (last next : Nat) := last<12 ∧ 12≤next ∧ next<24
--@ 37751 37806 | 每个日历年一次不等于间隔不逾十八个月，连续两年一月和十二月可反向分流；五人合式申请即时调查不受分流影响 | 排除分级检查及替代安排，月初起连续24个月只在第零与末月同日检查，强资本取十八个月路径，calendar仅给定两年窗口
theorem calendarIsNotRolling (n : Nat) :
    calendarVisits 0 23 ∧ regulatorCycle false 23 true ∧ ¬regulatorCycle true 23 true ∧
    (earlyInvestigation n true ↔ 5≤n) := by
  simp [calendarVisits,regulatorCycle,earlyInvestigation]

def officerPenalty (knows intentional omitted agency : Bool) :=
  knows ∧ intentional ∧ omitted ∧ ¬agency
--@ 37724 37725 | 短款不足五千但另犯指定罪，明知故意不报检察官仍可按第11条末句触发，最低二百最高一千 | 支行所在司法区，行长司库在职，无代行，指定违法确成立，仅报主管；比较单次故意违反
theorem oneOmission (fine : Nat) :
    ¬bothReports true 4999 12 true false ∧ bothReports false 4999 12 true false ∧
    officerPenalty true true true false ∧
    (200≤fine ∧ fine≤1000 ↔ 1000≤fine+800 ∧ fine≤1000) := by
  simp [bothReports,officerPenalty]

def candidateCoverage (outsideInvestment operating : Bool) := outsideInvestment ∧ ¬operating
--@ 37981 37982 37986 | 互助储蓄行分行经理即使不任投资委员会，仍属经营高管而不得进审核委员会；未兼其他职的普通董事可入 | 限168章17、20，不外推给170章；分行经理未另兼投资会限制四职，不判断实际选任
theorem managers (investment : Bool) :
    ¬candidateCoverage true true ∧
    (candidateCoverage (!investment) false ↔ investment=false) := by
  simp [candidateCoverage]

def seatsOnSix (officerSecurity officerAudit : Bool) :=
  officerSecurity ∧ ¬officerAudit ∧ panels 6 1 3 1 3
--@ 38052 38055 38056 | 六名董事仅一名经营高管时可把他放入担保委员会，余三无交叠非高管可任审计，调往审计即违反 | 假设行长为该董事，非援引股份行第19条强制兼任；三组任期各二人、州民居民过半、无冲突，另两名无利害关系可报告
theorem sixDirectorsOneOfficer (sec audit : Bool) :
    (seatsOnSix sec audit ↔ sec ∧ audit=false) ∧
    panels 6 1 3 1 3 ∧ ¬panels 6 1 3 0 3 ∧
    eligibleReporters 3 1 := by
  simp [seatsOnSix,panels,eligibleReporters]

def lostCombination (a b : Nat) := ceilingOnly a b ∧ ¬foreignAssistance a b
--@ 37854 | 50与79两个候选各自可与49搭档，两人一起不行；凡遗漏组合两人各配49均可恢复，交换次序同样 | 同一来源资金、全部且仅两笔等额、同一区间同一期间，两名合格低收入备选可替换；百分数均为HUD区域中位数整百分比
theorem replacePartner (a b : Nat) :
    (lostCombination a b → foreignAssistance a 49 ∧ foreignAssistance 49 b ∧
      foreignAssistance b 49 ∧ foreignAssistance 49 a) ∧
    lostCombination 50 79 ∧ ¬lostCombination 49 79 ∧ ¬lostCombination 50 80 := by
  constructor
  · rintro ⟨⟨ha,hb⟩,_⟩
    simp [foreignAssistance,ceilingOnly,ha,hb]
    split <;> split <;> omega
  · simp [lostCombination,foreignAssistance,ceilingOnly]

def routeHours (emergency : Bool) (hours viewers : Nat) :=
  repairRoute emergency hours ∧ 2≤viewers
def afterDemand (unpaid : Bool) (fullMonth : Bool) := unpaid ∧ fullMonth
--@ 39787 39788 39789 | 风灾第25小时替修并非立刻可诉，核定至少两名验篱员，催告后一整月不付才进侵权路径 | 已满足紧迫灾害、验篱员通知、验足修理和签字、义务人未修，核定细节按相邻条转引，不取月等于30日
theorem demandBeforeRecovery (viewers : Nat) (month : Bool) :
    (routeHours true 25 viewers ∧ afterDemand true month ↔ 2≤viewers ∧ month) ∧
    ¬routeHours false 25 2 ∧ ¬afterDemand false true := by
  simp [routeHours,repairRoute,afterDemand]

def certifiedDelivery (supervisor directed reviewed details : Bool) :=
  supervisor ∧ directed ∧ reviewed ∧ details
--@ 37805 37807 37808 | 董事会收到自测报告并纠正后，向主管检查提供认证件及签字说明不当然失去保密；主动向公众披露细节则失该保护 | 自愿住宅配对测试，认证主管已依法表决任命并即时备案，非执法民事诉讼，无防御性使用或机关依法公开资料，细节仅指对外披露
theorem discloseToSupervisor (filed details : Bool) :
    (certifiedDelivery true true true filed ∧ shield true true false details false false ↔
      filed ∧ details=false) ∧
    ¬shield false true true false false false ∧ shield true false true false false false := by
  simp [certifiedDelivery,shield]

def hearingPair (bank supervisor : Nat) (extended : Bool) :=
  bank≤45 ∧ businessReview extended supervisor
--@ 37730 37732 | 同日提请同日完成两案，延长小企审查仅在第31至45日改变共同按时结果；过45日即使延长也不改变交集 | 按揭与小企为独立申请人，第14A条复核、决定、书面告知同日完成；小企延期实际获准，不推共用委员会
theorem jointAppeals (d : Nat) :
    (hearingPair d d true ∧ ¬hearingPair d d false ↔ 31≤d ∧ d≤45) ∧
    ¬hearingPair 46 46 true ∧ businessReview true 46 := by
  simp [hearingPair,businessReview]; omega

def cashOrElectronic (policy refused disclosed : Bool) :=
  policy ∧ refused ∧ ¬disclosed
def unlawfulSale (condition employment sales : Bool) :=
  condition ∧ (employment ∨ sales)
--@ 37846 37830 | 成交时显著说明不退款可排除现金惯例带来的退款门，却不能消除把电子支付设为购买条件的禁令 | 仅商品销售，另示工作条件分支取强制接受电子转账服务，没有从消费人指定合格收款机构推出强制权
theorem merchantCondition (condition : Bool) :
    (unlawfulSale condition false true ∧ ¬cashOrElectronic true true true ↔ condition=true) ∧
    unlawfulSale true true false ∧ cashOrElectronic true true false := by
  simp [cashOrElectronic,unlawfulSale]

def warranty (officer employee amountOK formOK : Bool) :=
  (officer=true ∨ employee=true) → amountOK ∧ formOK
--@ 37964 37967 37968 | 雇员与高管担保须程度和形式并过，另派责任不会使明知故意且无其他特别处罚的指定个人免兜底 | 董事会已定条件，另派限明示，固定要求行为尚未履行，财务长无叠加直接义务，单项上限千元及一年或并
theorem bondAndDuty (form delegated : Bool) :
    (warranty false true true form ↔ form=true) ∧
    ¬warranty true false false true ∧
    (accountable delegated true true false ↔ delegated=false) ∧
    ¬accountable false true true true := by
  simp [warranty,accountable]

-- Enumerate the six unordered pairs of four different people. A and B
-- have incomes of 50 and 79 percent; C and D each have income 49.
def pairCases (rule : Nat → Nat → Prop) :=
  (rule 50 79 ∨ rule 50 49 ∨ rule 50 49) ∧
  (rule 79 49 ∨ rule 79 49 ∨ rule 49 49) ∧
  (rule 50 79 ∨ rule 79 49 ∨ rule 79 49) ∧
  (rule 50 49 ∨ rule 50 49 ∨ rule 49 49) ∧
  (rule 50 49 ∨ rule 79 49 ∨ rule 49 49) ∧
  (rule 50 79 ∨ rule 50 49 ∨ rule 79 49) ∧
  (rule 50 49 ∨ rule 79 49 ∨ rule 49 49) ∧
  (rule 50 79 ∨ rule 50 49 ∨ rule 79 49)
--@ 37854 | 四名候选50、79、49、49两两配对，两规则每人均可入选亦可落选，六对中仅前两人合取被四分一条件排除 | 两个49为不同申请人；全口径仅两笔等额，其余条件同，各人按入与不入交替列出六对各自三种情形，不比较概率
theorem fourPersons :
    pairCases foreignAssistance ∧ pairCases ceilingOnly ∧
    (ceilingOnly 50 79 ∧ ¬foreignAssistance 50 79) ∧
    foreignAssistance 50 49 ∧ foreignAssistance 79 49 ∧ foreignAssistance 49 49 := by
  simp [pairCases,foreignAssistance,ceilingOnly]

end MA.Credit61.Credit
#print axioms MA.Credit61.Credit.threeMajorities
#print axioms MA.Credit61.Credit.differentDesignations
#print axioms MA.Credit61.Credit.charterNotBusiness
#print axioms MA.Credit61.Credit.changingField
#print axioms MA.Credit61.Credit.latestPosting
#print axioms MA.Credit61.Credit.auditSeparation
#print axioms MA.Credit61.Credit.remoteQuorum
#print axioms MA.Credit61.Credit.officeAndMembership
#print axioms MA.Credit61.Credit.orderedExit
#print axioms MA.Credit61.Credit.auditThreshold
#print axioms MA.Credit61.Credit.outsideOffices
#print axioms MA.Credit61.Credit.reimbursementCaps
#print axioms MA.Credit61.Credit.bondOmission
#print axioms MA.Credit61.Credit.coverageAndAdvance
#print axioms MA.Credit61.Credit.depositorWithoutShare
#print axioms MA.Credit61.Credit.keepTheImage
#print axioms MA.Credit61.Credit.servicesNotMembership
#print axioms MA.Credit61.Credit.dualDepositLimits
#print axioms MA.Credit61.Credit.maturityLetter
#print axioms MA.Credit61.Credit.eighteenthBirthday
#print axioms MA.Credit61.Credit.spouseExpansion
#print axioms MA.Credit61.Credit.familyEvidence
#print axioms MA.Credit61.Credit.separateTrustQuestions
#print axioms MA.Credit61.Credit.testamentaryDifference
#print axioms MA.Credit61.Credit.equalAccessPlan
#print axioms MA.Credit61.Credit.foreclosureVsTransfer
#print axioms MA.Credit61.Credit.deathClassification
#print axioms MA.Credit61.Credit.passbookExceptions
#print axioms MA.Credit61.Credit.frozenOffset
#print axioms MA.Credit61.Credit.noticeIndependent
#print axioms MA.Credit61.Credit.competingClaim
#print axioms MA.Credit61.Credit.recoveryCap
#print axioms MA.Credit61.Credit.processingUpdate
#print axioms MA.Credit61.Credit.fullReduction
#print axioms MA.Credit61.Credit.maturityAndLiquidity
#print axioms MA.Credit61.Credit.twoPriorities
#print axioms MA.Credit61.Credit.collectedEarnings
#print axioms MA.Credit61.Credit.firstLienExclusion
#print axioms MA.Credit61.Credit.qualifyingLease
#print axioms MA.Credit61.Credit.constructionCeiling
#print axioms MA.Credit61.Credit.maturityUplift
#print axioms MA.Credit61.Credit.inspectionCrossing
#print axioms MA.Credit61.Credit.participationRoutes
#print axioms MA.Credit61.Credit.noOffsetInTiming
#print axioms MA.Credit61.Credit.strictDoubleThreshold
#print axioms MA.Credit61.Credit.channelDifference
#print axioms MA.Credit61.Credit.phoneOnly
#print axioms MA.Credit61.Credit.prudentStock
#print axioms MA.Credit61.Credit.paidButNotNominee
#print axioms MA.Credit61.Credit.parityNotBlanket
#print axioms MA.Credit61.Credit.contingentFund
#print axioms MA.Credit61.Credit.obtainLiquidity
#print axioms MA.Credit61.Credit.facilityNotFixed
#print axioms MA.Credit61.Credit.narrowAgency
#print axioms MA.Credit61.Credit.postCoverage
#print axioms MA.Credit61.Credit.abstentionsMatter
#print axioms MA.Credit61.Credit.geographyAndApproval
#print axioms MA.Credit61.Credit.twoBridges
#print axioms MA.Credit61.Credit.mailingDelta
#print axioms MA.Credit61.Credit.beyondCreditUnions
#print axioms MA.Credit61.Credit.initialBranch
#print axioms MA.Credit61.Credit.branchEnforcement
#print axioms MA.Credit61.Credit.leadAndChecks
#print axioms MA.Credit61.Credit.matchedPairs
#print axioms MA.Credit61.Credit.reviewOverlap
#print axioms MA.Credit61.Credit.twoDestinations
#print axioms MA.Credit61.Credit.separateSuspensions
#print axioms MA.Credit61.Credit.enforcementRate
#print axioms MA.Credit61.Credit.unscheduled
#print axioms MA.Credit61.Credit.distinctRecords
#print axioms MA.Credit61.Credit.communityList
#print axioms MA.Credit61.Credit.residualSurplus
#print axioms MA.Credit61.Credit.appraisalPanel
#print axioms MA.Credit61.Credit.scrutiny
#print axioms MA.Credit61.Credit.twoCaps
#print axioms MA.Credit61.Credit.silentExtension
#print axioms MA.Credit61.Credit.branchComparison
#print axioms MA.Credit61.Credit.actionLevels
#print axioms MA.Credit61.Credit.legacyBankers
#print axioms MA.Credit61.Credit.separateAuthorizations
#print axioms MA.Credit61.Credit.controlOfSale
#print axioms MA.Credit61.Credit.insuranceStages
#print axioms MA.Credit61.Credit.threeCalendars
#print axioms MA.Credit61.Credit.smallDividend
#print axioms MA.Credit61.Credit.boxNotice
#print axioms MA.Credit61.Credit.distributionEnd
#print axioms MA.Credit61.Credit.copiesAndSignatures
#print axioms MA.Credit61.Credit.custodyAndFiling
#print axioms MA.Credit61.Credit.retainedPowers
#print axioms MA.Credit61.Credit.approvedIssues
#print axioms MA.Credit61.Credit.publicDefaults
#print axioms MA.Credit61.Credit.utilityMix
#print axioms MA.Credit61.Credit.issuerVsInvestor
#print axioms MA.Credit61.Credit.flattenedLimit
#print axioms MA.Credit61.Credit.separateVotes
#print axioms MA.Credit61.Credit.housingAndSecrecy
#print axioms MA.Credit61.Credit.agentNotBranch
#print axioms MA.Credit61.Credit.assessmentUnits
#print axioms MA.Credit61.Credit.sharedTerminal
#print axioms MA.Credit61.Credit.verification
#print axioms MA.Credit61.Credit.automaticPayment
#print axioms MA.Credit61.Credit.merchantOptions
#print axioms MA.Credit61.Credit.differentUnits
#print axioms MA.Credit61.Credit.delayedNotice
#print axioms MA.Credit61.Credit.noticeRace
#print axioms MA.Credit61.Credit.missingCredit
#print axioms MA.Credit61.Credit.actualOnly
#print axioms MA.Credit61.Credit.modelDefense
#print axioms MA.Credit61.Credit.machineNotOffice
#print axioms MA.Credit61.Credit.timelyDenial
#print axioms MA.Credit61.Credit.hostRule
#print axioms MA.Credit61.Credit.purchaseRoute
#print axioms MA.Credit61.Credit.differentCertificates
#print axioms MA.Credit61.Credit.assistanceProjection
#print axioms MA.Credit61.Credit.assistanceAmount
#print axioms MA.Credit61.Credit.agencyScope
#print axioms MA.Credit61.Credit.entrustedDeposits
#print axioms MA.Credit61.Credit.noBlankRelease
#print axioms MA.Credit61.Credit.unequalOrigins
#print axioms MA.Credit61.Credit.noticeAndType
#print axioms MA.Credit61.Credit.payAfterDeath
#print axioms MA.Credit61.Credit.shiftedDate
#print axioms MA.Credit61.Credit.adverseClaims
#print axioms MA.Credit61.Credit.foreignCurrency
#print axioms MA.Credit61.Credit.equalTicket
#print axioms MA.Credit61.Credit.changingSubjects
#print axioms MA.Credit61.Credit.reserveBase
#print axioms MA.Credit61.Credit.staffReferral
#print axioms MA.Credit61.Credit.memberships
#print axioms MA.Credit61.Credit.checksVersion
#print axioms MA.Credit61.Credit.trusteeAndWitness
#print axioms MA.Credit61.Credit.additionalProtection
#print axioms MA.Credit61.Credit.reorganizationDelay
#print axioms MA.Credit61.Credit.movedObligations
#print axioms MA.Credit61.Credit.dilutedVote
#print axioms MA.Credit61.Credit.outsideVotes
#print axioms MA.Credit61.Credit.inspectionLanguage
#print axioms MA.Credit61.Credit.controlVsRegistration
#print axioms MA.Credit61.Credit.silence
#print axioms MA.Credit61.Credit.buyAll
#print axioms MA.Credit61.Credit.votingBodies
#print axioms MA.Credit61.Credit.rapidConsolidation
#print axioms MA.Credit61.Credit.insuranceCalendar
#print axioms MA.Credit61.Credit.conversionRoutes
#print axioms MA.Credit61.Credit.noTrading
#print axioms MA.Credit61.Credit.permittedBenefits
#print axioms MA.Credit61.Credit.reportingCycles
#print axioms MA.Credit61.Credit.remainingSurplus
#print axioms MA.Credit61.Credit.preferredFirst
#print axioms MA.Credit61.Credit.employeeCapital
#print axioms MA.Credit61.Credit.interlocking
#print axioms MA.Credit61.Credit.transferBooks
#print axioms MA.Credit61.Credit.committeeFeasibility
#print axioms MA.Credit61.Credit.tightPanels
#print axioms MA.Credit61.Credit.twoMembersReport
#print axioms MA.Credit61.Credit.savingsOversight
#print axioms MA.Credit61.Credit.smallAndLarge
#print axioms MA.Credit61.Credit.clerkList
#print axioms MA.Credit61.Credit.calendarAndCall
#print axioms MA.Credit61.Credit.lastSignature
#print axioms MA.Credit61.Credit.decisiveProxy
#print axioms MA.Credit61.Credit.electionBalance
#print axioms MA.Credit61.Credit.treasuryDuties
#print axioms MA.Credit61.Credit.savingsContinuity
#print axioms MA.Credit61.Credit.certificateClock
#print axioms MA.Credit61.Credit.firstNotice
#print axioms MA.Credit61.Credit.personnelCoverage
#print axioms MA.Credit61.Credit.differentReports
#print axioms MA.Credit61.Credit.nonQualified
#print axioms MA.Credit61.Credit.pensionException
#print axioms MA.Credit61.Credit.legacyLocations
#print axioms MA.Credit61.Credit.legacyPublicBond
#print axioms MA.Credit61.Credit.legacySupervision
#print axioms MA.Credit61.Credit.legacyDispatch
#print axioms MA.Credit61.Credit.schedules
#print axioms MA.Credit61.Credit.casherThreshold
#print axioms MA.Credit61.Credit.mobileCash
#print axioms MA.Credit61.Credit.cashReceipts
#print axioms MA.Credit61.Credit.payeeModel
#print axioms MA.Credit61.Credit.passiveVoting
#print axioms MA.Credit61.Credit.changedBond
#print axioms MA.Credit61.Credit.marginalAssets
#print axioms MA.Credit61.Credit.delegatesReport
#print axioms MA.Credit61.Credit.staggeredDates
#print axioms MA.Credit61.Credit.qualifyingHolding
#print axioms MA.Credit61.Credit.challengeBurden
#print axioms MA.Credit61.Credit.frequencyWaiver
#print axioms MA.Credit61.Credit.representativeNotBranch
#print axioms MA.Credit61.Credit.fundAfterConversion
#print axioms MA.Credit61.Credit.dualMilestone
#print axioms MA.Credit61.Credit.designatedFounder
#print axioms MA.Credit61.Credit.distinctWarrants
#print axioms MA.Credit61.Credit.weightedSale
#print axioms MA.Credit61.Credit.recordsSurvive
#print axioms MA.Credit61.Credit.moderatorPowers
#print axioms MA.Credit61.Credit.commonTrespass
#print axioms MA.Credit61.Credit.warrantAndRates
#print axioms MA.Credit61.Credit.pastureVote
#print axioms MA.Credit61.Credit.earlyEntry
#print axioms MA.Credit61.Credit.differentFenceWeights
#print axioms MA.Credit61.Credit.urgentFence
#print axioms MA.Credit61.Credit.lineStones
#print axioms MA.Credit61.Credit.parcelsNotOwners
#print axioms MA.Credit61.Credit.divisionTiming
#print axioms MA.Credit61.Credit.makerIdentity
#print axioms MA.Credit61.Credit.insuranceTiming
#print axioms MA.Credit61.Credit.calendarIsNotRolling
#print axioms MA.Credit61.Credit.oneOmission
#print axioms MA.Credit61.Credit.managers
#print axioms MA.Credit61.Credit.sixDirectorsOneOfficer
#print axioms MA.Credit61.Credit.replacePartner
#print axioms MA.Credit61.Credit.demandBeforeRecovery
#print axioms MA.Credit61.Credit.discloseToSupervisor
#print axioms MA.Credit61.Credit.jointAppeals
#print axioms MA.Credit61.Credit.merchantCondition
#print axioms MA.Credit61.Credit.bondAndDuty
#print axioms MA.Credit61.Credit.fourPersons

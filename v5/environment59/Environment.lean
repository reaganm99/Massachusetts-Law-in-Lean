import Std
namespace MA.Environment59.Environment
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section17D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section17G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section2G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section33E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section34B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section34C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section37C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section37D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section3G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section50E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section52A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section10J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section8F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21F/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section6N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21K/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21L/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21L/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21M/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21N/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21O/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section59A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section59B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section48A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section48B
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter253/Section9
-- https://www.mass.gov/regulations/310-CMR-3600-massachusetts-water-resources-management-program-0

def shield (authorized listed compelled willful : Bool) :=
  authorized && listed && !compelled && !willful
def wood (owner removal fee reckless : Bool) :=
  owner && removal && !(fee || reckless)
--@ 19705 19706 | 同一合法免费休闲地许可人非所有人可受17C保护而不因此成为17D取薪材所有人，业主收费时两条都不保护 | 只计各条列明用途、在场公众损失，无其他责任结论
theorem landUses :
    shield true true false false = true ∧ wood false true false false = false ∧
    shield true true true false = false ∧ wood true true true false = false ∧
    wood true true false true = false := by decide

def sponsor (purpose dedicated : Bool) := purpose && dedicated
def event (purpose dedicated asks mandatory severe : Bool) :=
  (sponsor purpose dedicated, shield true true (asks && mandatory) severe)
--@ 19705 19709 | 部门与合格非营利机构合办且专款专用的活动，非必需自愿给付与强制土地使用收费对许可人保护结果相反 | 固定部门地产、法定公益目的及使用费收取主体，不认定志愿者当然享有258章保护
theorem fundEntry :
    event true true true false false = (true,true) ∧
    event true true true true false = (true,false) ∧
    event true false true false false = (false,true) := by decide

def divisions (watershed outsidePark : Bool) :=
  (watershed, !watershed && outsidePark)
def acting (unavailable designated : Bool) := unavailable && designated
def executive (absent choice approval : Bool) :=
  (acting absent choice && approval, acting absent choice)
--@ 19695 19733 19759 | 水源保护与区外公园分属两司，依法代理的专员任命任一司长仍须理事会同意 | 明定流域定义及第二选项为单纯取得代理权限，不处理临设机构
theorem agencyPowers :
    divisions true true = (true,false) ∧ divisions false true = (false,true) ∧
    executive true true false = (false,true) ∧ executive true true true = (true,true) := by decide

def interimHire (absence designation necessary cooling : Bool) :=
  acting absence designation && necessary && !cooling
--@ 19760 19762 19729 | 司长缺位代理人在必要期间有聘用权但理事任内及离任未满一年不得任本部门他职 | 专员依法指定，聘用其他雇员，仅问列示限制
theorem coolingYear (off necessary : Bool) :
    interimHire true true necessary off = true ↔ necessary = true ∧ off = false := by
  simp [interimHire, acting]

def seatPlan (ordinary special shortlist duration : Nat) : Prop :=
  ordinary + special = 13 ∧ ordinary = 11 ∧ shortlist = 6 ∧ duration = 7
--@ 19712 19726 | 满编十三席及一般十一席和六人推荐名单确定另取二人，任期七年 | 固定通常新任，地理与提名资格另审
theorem nomineeSeats (a b c y : Nat) (h : seatPlan a b c y) : b = 2 ∧ b < c ∧ y = 7 := by
  unfold seatPlan at h
  omega

def absenceFile (count lead : Nat) (sick cert : Bool) :=
  (decide (3 ≤ count) && !sick && cert, decide (21 ≤ lead))
--@ 19727 | 连续缺席三次且无医证病假时双重证明所生空缺与听证前21日通知可分离 | 双重证明含主席向两机关备案，未处理免职程序衔接争议
theorem absenceGround :
    absenceFile 3 20 false true = (true,false) ∧
    absenceFile 3 21 true false = (false,true) := by decide

def planClock (file comment advance fiscal : Nat) : Prop :=
  file ≤ 30 ∧ 30 ≤ comment ∧ 45 ≤ advance ∧ fiscal ≤ 90
--@ 19731 19732 19761 | 管理计划通过后双送上限30日，监督策略先公示30日且预算前45日提交，年度报告财政年结后90日内 | 采用公示后即时提交、至少提前45日解释，四种独立起算点
theorem plans (f c a r : Nat) (h : planClock f c a r) : f ≤ c ∧ 75 ≤ c + a ∧ r ≤ 90 := by
  unfold planClock at h
  omega

def parkFunds (designed named withinTown written appropriation : Bool) :=
  (designed && named && withinTown && written, appropriation, designed && named && withinTown)
--@ 19764 19765 | 奥姆斯特德署名设计仍须部门指定，书面申请、本地受益与项目拨款门槛不同，专项基金无需事先拨款 | 第三项仅基金地域及对象范围，未推必获补助
theorem grantRoute :
    parkFunds true false true true true = (false,true,false) ∧
    parkFunds true true true true false = (true,false,true) := by decide

def townCapital (space rehab : Bool) (rate periods : Nat) :=
  (space && decide (rate = 0 ∧ periods = 20), rehab)
--@ 19763 19765 | 城镇开放空间收购贷款零息20期与已适格公园修缮竞争补助不能以同一期数为门槛 | 固定合格项目申请，期为年度且非等额假设
theorem capitalPrograms :
    townCapital true true 0 19 = (false,true) ∧ townCapital true false 0 20 = (true,false) := by decide

def intake (town division joined : Bool) (days : Nat) :=
  (town && !division, town && joined, decide (days ≤ 45))
--@ 19698 19816 19697 | 司有技术顾问与行政权仍不得自行申请，地方组织发起可由合格民团加入，45日内得否决 | 最后一项仅计否决时窗，不推逾期默示批准
theorem watershedApplicant :
    intake false true false 45 = (false,false,true) ∧
    intake true false true 46 = (true,true,false) := by decide

def reservoir (owned1 total1 owned2 total2 : Nat) :=
  decide (total1 ≤ 2*owned1 ∧ total2 ≤ 2*owned2)
def project (areaOK agreement flood related : Bool) :=
  areaOK && agreement && (flood || related)
def annualRequest (share proposed : Bool) := share && proposed
--@ 19699 19700 19701 | 两蓄水池上游土地计划按各池至少一半，合计达标仍可阻却特定防洪建设州分担及相应拨款请求 | 仅拟分担此项建设、其他§13与§14条件已足，非防洪且无关容量不得分担
theorem reservoirPair :
    100+0 ≥ (100+100)/2 ∧
    annualRequest (project (reservoir 100 100 0 100) true true false) true = false ∧
    annualRequest (project (reservoir 50 100 50 100) true false false) true = false ∧
    annualRequest (project (reservoir 50 100 50 100) true true false) true = true := by decide

def reviewTransfer (townExtension impactMinor qualifyingEmergency : Bool) (increase months : Nat) :=
  !townExtension && decide (0 < increase) && !(impactMinor && decide (increase ≤ 1000000)) &&
    !(qualifyingEmergency && decide (months ≤ 6))
--@ 19813 19814 | 跨流域新增超过日百万加仑不能认定微小，排除同市延伸后仅合格紧急连接在当年六个月内可免本条审批 | 固定跨流域且仅问8C，合格紧急连接包括法定授权、供水标准及实际获免期间
theorem significance (small emergency : Bool) (inc months : Nat) (h : 1000000 < inc) :
    reviewTransfer false small emergency inc months = false ↔
      emergency = true ∧ months ≤ 6 := by
  have hp : 0 < inc := by omega
  simp [reviewTransfer, hp, Nat.not_le_of_lt h]

def validHearings (donor recipient : Nat) (afterReview : Bool) :=
  decide (2 ≤ donor + recipient ∧ 0 < donor ∧ 0 < recipient) && afterReview
--@ 19813 19814 19815 | 百万整日增量非当然微小，适用转水审批时环境程序后仅在受水地两次听证不足 | 固定不同社区，无紧急连接，听证条件必要不充分
theorem communities :
    reviewTransfer false true false 1000000 0 = false ∧
    reviewTransfer false false false 1000000 0 = true ∧
    validHearings 0 2 true = false ∧ validHearings 1 1 true = true ∧
    validHearings 1 1 false = false := by decide

def taking (commission yes no : Bool) (elapsed : Nat) :=
  commission && (yes || (!no && decide (90 ≤ elapsed)))
--@ 19811 19817 | 专员监督下水源司的合格征收，地方书面通知后满90日不答复只替代地方同意 | 固定已完成标准审议、征收必要性和用途，不替代水资源委员会
theorem silentCity (days : Nat) (h : days ≥ 90) (commission : Bool) :
    taking commission false false days = commission ∧ taking true false true days = false := by
  simp [taking, show 90 ≤ days from h]

def waterStudy (fed state allCost : Nat) : Prop :=
  fed = state ∧ fed + state ≤ 500000 ∧ allCost ≤ 5000000
--@ 19818 | 十年地下水合作调查直接地方援助对半分担，任一方至多25万，另有总额500万限制 | 以美元计，五十万按直接地方援助合计解释
theorem surveyCap (f s c : Nat) (h : waterStudy f s c) : s ≤ 250000 ∧ f ≤ 250000 := by
  unfold waterStudy at h
  omega

def conservation (attend names : Nat) (consent : Bool) :=
  (decide (13 < 2*attend), decide (names ≤ 3), consent)
--@ 19710 19711 | 十三表决成员的保护委员会七人达到法定人数但主任索取执行秘书四名候选人越限，任命仍须厅长同意 | 不把索取名单视为必需，咨询成员不计
theorem secretaryList :
    conservation 7 4 true = (true,false,true) ∧
    conservation 6 3 false = (false,true,false) := by decide

def district (signatures notice support affected : Nat) (best publicGood : Bool) : Bool :=
  decide (100 ≤ signatures ∧ 10 ≤ notice ∧ affected < support * 2) && (best || publicGood)
def boardAfter (valid : Bool) (days members : Nat) :=
  valid && decide (days ≤ 60 ∧ 5 ≤ members ∧ members ≤ 7)
--@ 19714 19715 | 设区百人请愿与十日公告不补足受影响者过半，依法成立才启动60日内五至七人首届任命 | 已听证记录且资格合格，选定设立路径而非变界
theorem districtBirth :
    boardAfter (district 100 10 100 200 true false) 60 5 = false ∧
    boardAfter (district 100 10 101 200 false true) 60 7 = true ∧
    boardAfter (district 100 10 101 200 true false) 61 7 = false := by decide

def divisionResearch (formed qualifiedPartners : Bool) (districts : Nat) :=
  formed && qualifiedPartners && decide (2 ≤ districts)
--@ 19713 19717 19718 19719 | 经主席过半同意成立的分区行使区际合作研究权，两个区自行联合仍缺适格州或联邦合作 | 限六分区之一行使§§24–25权限，伙伴另核
theorem researchPartners :
    divisionResearch true false 2 = false ∧ divisionResearch true true 2 = true ∧
    divisionResearch true true 1 = false := by decide

def accounts (entrusted requested audit bond delivered : Bool) :=
  audit && (!entrusted || bond) && (!requested || delivered)
--@ 19716 | 年审不能因无受托职员而免，财物受托担保及应索交件各自触发 | 固定一个雇员与有效请求
theorem distinctControls :
    accounts false false false false false = false ∧
    accounts true false true false true = false ∧ accounts false true true false true = true := by decide

def adviceAllowed (necessary sectionNine : Bool) := necessary && sectionNine
--@ 19697 19816 | §9联邦流域计划的行政职责任务可在必要时聘顾问，但任务地位不产生申请资格 | 单论§11顾问权限
theorem consultants : adviceAllowed true true = true ∧ adviceAllowed false true = false ∧
    (intake false true false 0).1 = false := by decide

def conflicts (required : Bool) (paid income : Nat) := required && decide (income ≤ paid * 10)
def dischargeDuty (actual other exempt : Bool) := actual || (other && !exempt)
--@ 19720 19770 | 直接排放方给付候选司长两年适用口径收入一成触发禁任，仅属获豁免的其他活动则不凭本项触发 | 固定正总收入，无其他给付源，限定§43(2)前后句
theorem directorConflict (pay : Nat) (h : 0 < pay) :
    conflicts (dischargeDuty true false true) pay (pay*10) = true ∧
    conflicts (dischargeDuty false true true) pay (pay*10) = false ∧
    conflicts (dischargeDuty true false false) (pay-1) (pay*10) = false := by
  simp [conflicts,dischargeDuty]
  omega

def backed (certified approves eligible : Bool) := certified && approves && eligible
def waterGrant (other supplement cost : Nat) := decide (4*(other+supplement) = cost)
--@ 19723 19744 19743 | 信托放贷先需批准及合格成本证明，§33E折算总援助25%并非§33D可命令施工的唯一授权路径 | 示§29C已授权援助与§33E分别比较，目的和工期令合格，不推实际放贷
theorem grantOrLoan :
    backed false true true = false ∧ waterGrant 12 13 100 = true ∧
    (let authorized := backed true true true && true
     (authorized || waterGrant 12 12 100) = true ∧ waterGrant 12 12 100 = false) := by decide

def seats (people : Nat) := if people > 50000 then 4 else if people > 20000 then 3 else 2
def waterBoard (approved mandatory : Bool) (pop votes : Nat) :=
  (mandatory || approved) && decide ((if mandatory then 3 else seats pop) < votes*2)
--@ 19724 19725 19734 | 单市强制成区三席与自愿成区按区内人口加席，五万零一人时两票仅前者构成全体多数 | 固定合法强制成立或已获市同意，非出席多数
theorem commissionVote :
    waterBoard false true 50001 2 = true ∧ waterBoard true false 50000 2 = true ∧
    waterBoard true false 50001 2 = false ∧ waterBoard false false 20000 2 = false := by decide

def collectionAid (built aided violates prior others : Bool) (cost grant : Nat) :=
  (built || aided) && !violates && (!prior || others) && decide (grant*2 ≤ cost ∧ grant ≤ 3000000)
--@ 19735 19739 | 收集系统接入未建但已获§33建设资助设施，前一年曾受资助须其他就绪项目均已列入可拨名单，另有双上限 | 已拨款且优先顺位满足，固定无额外跨市附款
theorem constructionAid :
    collectionAid false true false true false 6000000 3000000 = false ∧
    collectionAid false true false true true 6000000 3000000 = true ∧
    collectionAid true false true false true 6000000 1 = false ∧
    collectionAid true false false false true 7000000 3000001 = false := by decide

def planning (joint cost federal requested : Nat) :=
  (decide (2 ≤ joint), decide (requested ≤ 30000 ∧ federal+requested ≤ cost))
def returnMatch (committed granted : Nat) (joined : Bool) :=
  (decide (committed = granted), if joined then 0 else granted)
--@ 19736 19737 | 两公共机构联合规划优先仍须扣联邦资助，另项入网配款一比一且失败须返还 | 列示同一地方单位分别申请，规划款无需归还，入网款假设已收
theorem regionalAid :
    planning 2 40000 10001 30000 = (true,false) ∧ planning 1 40000 10000 30000 = (false,true) ∧
    returnMatch 30000 30000 false = (true,30000) ∧ returnMatch 30000 30000 true = (true,0) := by decide

def noFederal (fy share : Nat) := decide (share ≤ 35 ∨ (1986 ≤ fy ∧ fy ≤ 1994 ∧ share ≤ 70))
def extraAid (pop stateShare federal : Nat) :=
  if pop > 20000 ∧ stateShare = 60 then 90 - (60+federal) else 0
--@ 19739 19740 | 无联邦款的合格建设项目70%历史权限截止1994财年，逾二万居民且已获60%的镇另触发补足九成 | 成本与合格成本相同，最新联邦普查，百分数整数点，不假设当年有可用预算
theorem fundingEra :
    noFederal 1994 70 = true ∧ noFederal 1995 36 = false ∧
    extraAid 20000 60 0 = 0 ∧ extraAid 20001 60 0 = 30 := by decide

def substitutePlans (defaulted approval needed bonds : Bool) :=
  (defaulted && approval,defaulted && approval && needed && bonds)
--@ 19741 19742 | 违令后获委员会批准可代作工程文件，以既有债券签约还须有必要及债源 | 固定合格实体、适格报告令和两项批准状态相同
theorem engineeringOrders :
    substitutePlans true true true false = (true,false) ∧
    substitutePlans true false true true = (false,false) ∧ substitutePlans true true true true = (true,true) := by decide

def publicRules (hearing assent health written : Bool) :=
  hearing && assent && (!health || written)
def complianceOrder (delegate ownerOperator validRule : Bool) :=
  delegate && ownerOperator && validRule
--@ 19721 19722 19745 | 授权代表可对兼营设施所有人援引有效规章，涉及公共卫生的未经卫生专员书面同意不能仅依此规章 | 假设其余制定要件满足，不排其他联邦及许可义务
theorem publicHealthRule :
    complianceOrder true true (publicRules true true true false) = false ∧
    complianceOrder true true (publicRules true true false false) = true ∧
    complianceOrder false true (publicRules true true true true) = false := by decide

def inCharge (personal live emergency goodCause paid : Bool) (months : Nat) :=
  personal && live && (if emergency then goodCause && paid && decide (months ≤ 6)
                       else decide (months ≤ 12))
--@ 19746 19747 19748 | 九席污水认证委员会签发证书须负责人本人持有，紧急七个月不符，常规一年可符；另受开支不得超收入限制 | 固定已签发且效期从未缩短、费用和审查无缺陷，月为发证期限
theorem certificateCases :
    inCharge true true true true true 7 = false ∧ inCharge true true false true true 12 = true ∧
    inCharge false true true true true 6 = false ∧ inCharge true true true true true 6 = true ∧
    (let appointed := 7; appointed + 2 = 9 ∧ ¬(1001 ≤ 1000)) := by decide

def bondedProject (inPlan alteration approved vote : Bool) (first last : Nat) :=
  inPlan && (!alteration || approved) && vote && decide (first ≤ 3 ∧ last ≤ 30)
def apportion (debt operating offsets : Nat) := debt + (operating - offsets)
--@ 19738 19749 19750 | 原已核准计划的修改未经同意不能作为此发债基础，三年首偿30年末偿上限，运行抵款不挤减债息本金 | 采用按计划分摊路径，适用收入仅限运维，另已获发行额核准，排短期票据
theorem districtBonds (debt operating receipts : Nat) :
    bondedProject true true false true 3 30 = false ∧ bondedProject true true true true 3 30 = true ∧
    debt ≤ apportion debt operating receipts := by
  refine ⟨by decide, by decide, ?_⟩
  unfold apportion
  omega

def boardSpend (appointed other receipts expenses : Nat) :=
  decide (appointed = 7 ∧ appointed + other = 9 ∧ expenses ≤ receipts)
--@ 19746 | 同一九席董事会七人须由州长任命，年度开支含雇员不超收入 | 仅测席类总额与开支两道独立约束
theorem boardBudget (e i : Nat) :
    boardSpend 7 2 i e = true ↔ e ≤ i := by simp [boardSpend]

def orderGate (loanAuthorized construction33 construction33E purpose : Bool) :=
  purpose && (loanAuthorized || construction33 || construction33E)
--@ 19743 19744 | §33E建设授权可独立支持必要设施建设命令，非建设的规划补助不足 | 前提中已核实授权类别，不以项目资格推定授权
theorem orderPurposes (purpose : Bool) :
    orderGate false false true purpose = purpose ∧
    orderGate false false false purpose = false := by simp [orderGate]

def historic (start issued year federal : Nat) :=
  if start < 19660906 ∧ 19571231 ≤ issued ∧ 1968 ≤ year then 30 - (federal-30) else 0
--@ 19751 | 1966年9月6日前已建或在建且债券在1957年底起发行，1968起联邦款超三成部分逐点冲减 | 日期为有效日，联邦款取1956起且≤六成，本金百分数未计拨款
theorem serialRebate :
    historic 19660905 19571231 1968 31 = 29 ∧ historic 19660906 19571231 1968 31 = 0 ∧
    historic 19660905 19571230 1968 30 = 0 := by decide

def lakeStudy (noBudget : Bool) (fed : Nat) :=
  if noBudget then 70 else if fed = 70 then 30 else 0
--@ 19752 | 同一合格公有湖泊研究项目，有联邦七成款和国会当年未拨研究款下州助上限相差四十点 | 州拨款可用，0仅为两分支均不覆盖，非实施项目
theorem studyShare : lakeStudy true 0 - lakeStudy false 70 = 40 := by decide

def nuisance (included recurring incipient : Bool) (percent : Nat) :=
  (included && decide (percent ≤ if recurring then 20 else 50),
    if incipient then 1 else if recurring then 3 else 2)
--@ 19753 19754 19755 | 法定水生妨害初发控制与例行维护分别第一及第三顺位，21%仅后者超限 | 固定§37B列名且影响资源之对象、三种互斥方案，按年度或项目成本，不判当然获款
theorem nuisanceRank :
    nuisance true false true 21 = (true,1) ∧ nuisance true true false 21 = (false,3) ∧
    nuisance true false false 50 = (true,2) ∧ nuisance false false true 20 = (false,1) := by decide

def instruction (advice assistance : Bool) := advice && assistance
def intern (minor consent : Bool) (term years : Nat) :=
  (!minor || consent) && decide (term = 3 ∧ years ≤ 4)
--@ 19756 | 地方接受Title 5培训须向业主提供意见与合理协助，单有其一不足 | 固定培训与技术援助条件
theorem assistance : instruction true false = false ∧ instruction true true = true ∧
    instruction false true = false := by decide

--@ 19757 | 奖学金实习生未成年另须监护同意、三年服务及四年资助上限 | 固定其余资格与暑期约定
theorem trainingGates :
    intern true false 3 4 = false ∧ intern true true 3 5 = false ∧
    intern false false 3 4 = true := by decide

def waterUse (currentSupply publicUse approval : Bool) :=
  (!currentSupply, !publicUse || approval)
--@ 19758 | 低流量水库不得征取现供市政农业工业用水，水库另作公共供水还要卫生部门批准 | 比较两道否定限制，批准涵盖位置等全部事项
theorem reserveUse :
    waterUse true true true = (false,true) ∧ waterUse false true false = (true,false) := by decide

def inspection (reasonable watershed sewer : Bool) :=
  (reasonable,reasonable && watershed,reasonable && sewer)
--@ 19767 | 法定目的下司长、流域和供排水机构入地调查权限随所辖系统影响不同 | 仅测合理时间及系统联系，不推豁免其他入地限制
theorem inspectionScope :
    inspection true false true = (true,false,true) ∧
    inspection true true false = (true,true,false) ∧ inspection false true true = (false,false,false) := by decide

def interstate (governorProgram commissionProgram governorCompact commissionCompact : Bool) :=
  governorProgram && commissionProgram && governorCompact && commissionCompact
def partialRecommendation (governorProgram commissionProgram governorCompact commissionCompact : Bool) :=
  (governorProgram || governorCompact) && (commissionProgram || commissionCompact) &&
    (governorProgram || commissionProgram) && (governorCompact || commissionCompact)
--@ 19768 | 州际流域水质控制减污方案与邻州协定建议均需面向州长及州际委员会。仅按收件人及议题分别查覆盖会漏任一交叉缺件 | 固定同轮两类建议均需提出、联邦可用补助已处理，不推时限与缔约生效
theorem riverCompacts :
    partialRecommendation true false false true = true ∧
    interstate true false false true = false ∧
    partialRecommendation false true true false = true ∧
    interstate false true true false = false ∧
    interstate true true true true = true := by decide

--@ 19768 | 已核各收件人和各议题均出现时，再核四项送达计数恰为四才等同双向完整 | 每类对每一收件人最多计一次，去重后比较
theorem compactMatrix (a b c d : Bool)
    (summaryOK : partialRecommendation a b c d = true) :
    interstate a b c d = true ↔ a.toNat + b.toNat + c.toNat + d.toNat = 4 := by
  revert summaryOK
  decide +revert

def civilCeiling (operatorViolation : Bool) (days : Nat) :=
  days * (if operatorViolation then 2500 else 50000)
--@ 19748 19769 | §34C单独违反的民事日额上限受§42明文排除，误用一般日额会放大二十倍 | 固定同日数单项违反，仅民事最高额，不叠加刑罚
theorem sanctionScale (days : Nat) :
    civilCeiling false days = civilCeiling true days * 20 := by
  simp [civilCeiling,Nat.mul_assoc]

def warning (first cadence cessation : Nat) :=
  decide (first ≤ 2 ∧ cadence = 8 ∧ cessation ≤ 2)
--@ 19771 | 无延期另令时发现后首告与终止后更新各限两小时，持续排放八小时更新不能代替首告 | 固定§43A所辖排口和首个可行通报时间，时钟独立
theorem alerts :
    warning 2 8 2 = true ∧ warning 8 8 2 = false ∧ warning 2 8 3 = false := by decide

def orderReview (cessation requested : Bool) (fromOrder fromFinal : Nat) :=
  let hearing := cessation && requested && decide (fromOrder ≤ 30)
  (hearing, hearing && decide (fromFinal ≤ 30))
--@ 19772 19773 19775 | §44(1)停止令逾期未请求听证视同同意，终局通知后30日内起诉不能补正 | 固定受不利且未另同意，第一时钟采用令通知日，第二为终局决定通知收讫，排§44(2)
theorem twoReviews :
    orderReview true true 31 1 = (false,false) ∧ orderReview true true 30 31 = (true,false) ∧
    orderReview true true 30 30 = (true,true) := by decide

def relief (imminent substantial requested : Bool) :=
  (imminent && substantial, requested)
--@ 19774 | 面对紧迫且实质威胁，司长必须请求而总检察长仍为得起诉 | 固定存在违法、依请求路径，二输出分别义务和权限
theorem emergencyRelief :
    relief true true false = (true,false) ∧ relief false true true = (false,true) := by decide

def annualDuties (budget report : Bool) := budget && report
--@ 19777 | 年度预算估算交预算主管与法定年度报告各不可少 | 仅两个交件动作，转引内容另核
theorem annualSubmission : annualDuties true false = false ∧ annualDuties false true = false ∧
    annualDuties true true = true := by decide

def terminal (unfit repeated negligence breach : Bool) :=
  (unfit, repeated && negligence, breach)
--@ 19781 19782 | 石油终端设备不适用可令更新，重复污染还须过失认定才强制要求每船围护，违反50A可撤销许可 | 已有§50许可，第三项为撤销裁量触发，不否定§50其他权限
theorem terminalDuties :
    terminal true true false false = (true,false,false) ∧
    terminal false true true true = (false,true,true) := by decide

def specialArea (found habitat recreation mapDrawn : Bool) :=
  (found && (habitat || recreation),mapDrawn)
--@ 19783 19786 | 厅长认定濒危栖息地或公众游憩区可入特别关注范围，绘图并非构成要件 | 仅列两种候选及依法划定，不排其他
theorem specialWaters : specialArea true true false false = (true,false) ∧
    specialArea true false true false = (true,false) ∧ specialArea false true false true = (false,true) := by decide

def financialAssurance (capacity : Nat) := if capacity < 6000 then 5000000 else 1000000000
def vessel (capacity : Nat) (actual likely : Bool) := (financialAssurance capacity,actual || likely)
--@ 19784 19785 | 无获准减额时5999桶与6000桶适用不同财务保证额，合理可能的海事泄漏已足检查副本 | 仅法规文字，联邦优先及执行状态另核，船舶限法定货运目的及马州水域
theorem shipAssurance :
    vessel 5999 false true = (5000000,true) ∧ vessel 6000 false true = (1000000000,true) ∧
    vessel 6000 false false = (1000000000,false) := by decide

def cleanup (appropriated reasonable need : Bool) :=
  (appropriated && reasonable,need)
--@ 19787 | 协同监管分摊合理费用须有拨款，所需清理服务订约另有授权 | 不推无资金可实际支付
theorem cleanupAuthority : cleanup false true true = (false,true) ∧ cleanup true false false = (false,false) := by decide

def oilReturn (receipt proof : Bool) (gallons : Nat) := (receipt || proof) && decide (gallons ≤ 2)
def agencyRequest (commission division : Bool) := commission || division
--@ 19789 19790 | 购油者以非收据购买凭证交回每日两加仑免附加费，拒收构成相关违反时任一机构请求即触发调查追诉 | 已符合指定零售商等前提，超过两加仑只不触发本款全量收取
theorem wasteOil :
    oilReturn false true 2 = true ∧ oilReturn true false 3 = false ∧
    (oilReturn false true 2 && agencyRequest false true) = true ∧
    (oilReturn true false 2 && agencyRequest false false) = false := by decide

def sewerRate (inJurisdiction aqueduct : Bool) (low mid high : Nat) :=
  !(inJurisdiction && !aqueduct) || decide (low < mid ∧ mid-low < high-mid)
--@ 19791 | 适用辖区三等距量级按递增增幅测试，等增幅不合，输水渠服务社区除外 | 增长幅度为明示的模型解释，非官方计费函数，固定全用户基础费
theorem waterTariffs :
    sewerRate true false 10 20 30 = false ∧ sewerRate true false 10 20 31 = true ∧
    sewerRate true true 10 20 30 = true := by decide

def coast (lead : Nat) (hearing approval : Bool) := decide (30 ≤ lead) && hearing && approval
def extraction (license lease explorationOnly : Bool) := lease || (license && explorationOnly)
--@ 19792 19794 | 海岸矿产勘探许可先公告各沿海市镇至少30日并听证，合法勘探目的例外不能替代普通开采租约 | 排除工程专门例外和其他豁免，时间自发送计算，不由此推许可有效
theorem coastMinerals :
    coast 29 true true = false ∧
    extraction (coast 30 true true) false true = true ∧
    extraction (coast 30 true true) false false = false := by decide

def offshore (approval outside : Bool) := approval && outside
--@ 19793 | 涉联邦执行的海上勘采协定分支要求部门批准且超越州海域管辖 | 州内事项仅排该分支
theorem offshoreCooperation :
    offshore true true = true ∧ offshore false true = false ∧ offshore true false = false := by decide

def restriction (value reduced amount : Nat) (substantialAssistance continuing : Bool) :=
  (decide (amount + reduced ≤ value), substantialAssistance, continuing && decide (reduced < value))
--@ 19796 19799 | 流域限制支付以市价差封顶，所在市镇协助令专员满意才共同持有，存续中价值降低另影响通常估税 | 固定合法限制且仅评上限、共同持有、减值反映三项，不等同免税
theorem titleAndAssessment :
    restriction 100 70 31 true true = (false,true,true) ∧
    restriction 100 70 30 false true = (true,false,true) ∧
    restriction 100 70 30 false false = (true,false,false) := by decide

def watershedOversight (conservation hydrology accepted rejected acreage cost : Bool) :=
  (conservation && hydrology, accepted && rejected && acreage && cost)
--@ 19797 19798 | 流域保育顾问委员会州长两席各有资质，项目年报不得遗漏落选者或面积成本 | 第一项两席合规，第二项含各类数量地理分布，排其他要件
theorem evaluation :
    watershedOversight true true true false true true = (true,false) ∧
    watershedOversight true false true true true true = (false,true) := by decide

def survey (necessary registered certified damage : Bool) :=
  (necessary && (registered || certified), damage)
--@ 19800 | 必要测量经挂号或认证邮件通知可入地且不作侵入，实际损害补偿仍独立 | 限授权行为因果成立，未计尽可能恢复原状
theorem lawfulEntry :
    survey true false true true = (true,true) ∧ survey true true false false = (true,false) := by decide

def irrigation (agriculture plumbing fresh rebuilt : Bool) (years : Nat) :=
  let covered := !agriculture && !plumbing && (fresh || rebuilt)
  (covered, covered && decide (3 < years))
--@ 19804 | 绿化灌溉新装或改建纳入中断装置规章指令，农业用地及管道系统排除，三年以上另测检查超期 | 仅制定规章法定内容，非直接认定承包商受罚，整三年尚未超过
theorem landscape :
    irrigation false false false true 3 = (true,false) ∧
    irrigation false false true false 4 = (true,true) ∧
    irrigation true false true false 4 = (false,false) ∧
    irrigation false true true true 4 = (false,false) := by decide

def barrier (agException designated : Bool) (height capacity : Nat) :=
  !agException && decide (6 < height ∧ 15 < capacity) &&
    (designated || decide (25 ≤ height ∨ 50 ≤ capacity))
def narrowedBarrier (agException designated : Bool) (height capacity : Nat) :=
  !agException && decide (6 < height ∧ 15 < capacity) &&
    (designated || decide (25 ≤ height ∧ 50 ≤ capacity))
def omittedBarrier (agException designated : Bool) (height capacity : Nat) : Prop :=
  agException = false ∧ designated = false ∧
    ((25 ≤ height ∧ 15 < capacity ∧ capacity < 50) ∨
     (6 < height ∧ height < 25 ∧ 50 ≤ capacity))
--@ 43492 | 人工拦水设施自动归类的或误写为且，恰漏过无农业例外、无另行指定、未被小规模排除且仅过一条高线者 | 英尺和英亩英尺整数，固定法定测量与有效指定事实，非官方实际误码
theorem barrierError (ag designated : Bool) (h v : Nat) :
    barrier ag designated h v ≠ narrowedBarrier ag designated h v ↔
      omittedBarrier ag designated h v := by
  rw [ne_eq,Bool.eq_iff_iff]
  cases ag <;> cases designated <;> simp [barrier,narrowedBarrier,omittedBarrier] <;> omega

--@ 43492 | 任意项目集合内该误写完全无影响当且仅当集合与遗漏区域不相交 | 固定集合内各项农业例外与另行指定状态
theorem barrierInvariance (projects : Bool → Bool → Nat → Nat → Prop) :
    (∀ a b h v, projects a b h v → barrier a b h v = narrowedBarrier a b h v) ↔
    (∀ a b h v, projects a b h v → ¬ omittedBarrier a b h v) := by
  constructor
  · intro h a b s f hp omitted
    exact ((barrierError a b s f).mpr omitted) (h a b s f hp)
  · intro h a b s f hp
    exact Classical.byContradiction fun hn => h a b s f hp ((barrierError a b s f).mp hn)

def laterRegistration (isDam complete beforeOperating : Bool) :=
  isDam && !(complete && beforeOperating)
--@ 43492 43493 | 2003年7月1日后新建，恰过高度或容量单支的坝投运前申报不完整均不视作收讫，底线或农业例外排除 | 固定产权人、非联邦、申报虽早仍缺法定材料，无有效另行指定
theorem barrierCases :
    laterRegistration (barrier false false 25 16) false true = true ∧
    laterRegistration (barrier false false 7 50) false true = true ∧
    narrowedBarrier false false 25 16 = false ∧ narrowedBarrier false false 7 50 = false ∧
    barrier false false 25 15 = false ∧ barrier false false 6 50 = false ∧
    barrier true false 25 50 = false ∧ barrier false true 10 20 = true := by decide

def damPermit (days : Nat) (approved recorded : Bool) :=
  (decide (days ≤ 60),approved && recorded)
def certificateDue (orderedDone permitSatisfied : Bool) := orderedDone || permitSatisfied
--@ 43494 43496 | 许可申请60日内决定不同于施工前登记和事后合规证，两种完工路径之一可触发签发 | 假设应持证工程和完整申请，裁量附款另计，业主另负登记义务
theorem permitTimeline :
    damPermit 60 true false = (true,false) ∧ damPermit 61 true true = (false,true) ∧
    certificateDue false true = true ∧ certificateDue true false = true := by decide

inductive Hazard where | high | significant | low
def inspectionCycle : Hazard → Nat
  | .high => 2
  | .significant => 5
  | .low => 10
def planNeeded : Hazard → Bool
  | .low => false
  | _ => true
def previousProof (risk : Hazard) (years : Nat) (proof accepted : Bool) :=
  proof && accepted && decide (years ≤ inspectionCycle risk)
--@ 19802 43495 | 已有满意检查可酌认代填表但不能延长周期，五年时高险与显著险分离且两类均需应急计划 | 假定规章检查期恰取法定最大值，非风险分类十年复核
theorem damIntervals :
    previousProof .high 5 true true = false ∧ previousProof .significant 5 true true = true ∧
    previousProof .low 10 true true = true ∧ previousProof .low 10 true false = false ∧
    planNeeded .high = true ∧ planNeeded .significant = true ∧ planNeeded .low = false := by decide

def mitigation (ordered ignored unidentifiable : Bool) := (ordered && ignored) || unidentifiable
def lien (canAct acted : Bool) := canAct && acted
--@ 43495 43497 43498 | §46命令到期不履行或业主不明触发专员处置权，实际依§47处置才生留置权 | 限已认定危险和特定纠正费用，无另行行动
theorem correctivePowers :
    lien (mitigation true true false) false = false ∧
    lien (mitigation true true false) true = true ∧
    lien (mitigation false false true) true = true ∧ mitigation true false false = false := by decide

def reportSet (mmdd : Nat) (includesPrivate deficient steps accessible : Bool) :=
  (decide (mmdd ≤ 630) && includesPrivate, deficient && steps && accessible)
def supported (inside assignedAgency : Bool) := inside && assignedAgency
--@ 19801 19803 43499 | 全体水坝六月底报告不得排除私坝，财政年检查成效报告另列缺陷补救且须公开，§66援助列举仅至48B | 年内合法月日，另满足收件和其余内容，不据机构旧称认定法定继受
theorem damReports :
    reportSet 630 true true true false = (true,false) ∧
    reportSet 701 true true true true = (false,true) ∧
    supported true true = true ∧ supported false true = false := by decide

def ownerExposure (caused officialAdvice : Bool) :=
  (caused, caused && !officialAdvice)
--@ 43500 43501 | 专员许可或建议不减业主违法运营致损责任，误设建议免责时恰漏建议为真分支 | 限自有水库坝且损害因果已确定，第二项是假想误设的免责
theorem approvalNotDefense (officialAdvice : Bool) :
    (ownerExposure true officialAdvice).1 = true ∧
    ((ownerExposure true officialAdvice).2 = false ↔ officialAdvice = true) := by simp [ownerExposure]

def forum (supreme superior : Bool) := supreme || superior
--@ 43503 43501 | §49所涉义务执行可在列明两法院分别取得权限，许可不免除义务 | 只取紧邻条文，不推排他性
theorem damForum : ((ownerExposure true true).1 && forum true false) = true ∧
    forum false true = true := by decide

def signDuty (covered funded : Bool) := (covered && funded,false)
--@ 43504 | 政府所有或控制的法定滚水坝有拨款才需警示，未履行不得作为258章之诉证据 | 第二输出限违反本条之证据资格
theorem boatSigns :
    signDuty true true = (true,false) ∧ signDuty true false = (false,false) := by decide

def millUse (navigable harmsOld lost permission : Bool) :=
  !navigable && !(harmsOld && !lost) && permission
def cranberry (navigable greatOutlet license : Bool) := !(navigable || greatOutlet) || license
--@ 43454 43465 43486 | 普通磨坊须非通航且不侵未失权旧址，蔓越莓租户通航水道或大池出口另有专门许可条件 | 固定土地授权、只测试受损旧址且无其他受害人，后项仅§39
theorem millVsIrrigation :
    millUse true false false true = false ∧ millUse false true false true = false ∧
    millUse false true true true = true ∧ cranberry true false true = true ∧
    cranberry false true false = false := by decide

def compensationForum (inside : Bool) (months : Nat) :=
  (decide (months ≤ 36),if inside then 1 else 2)
def ownerRemedy (material additional : Bool) :=
  let asNew := material && additional
  (asNew,!asNew)
--@ 43466 43487 43464 | 合法旧坝实质变更致额外损害按新坝救济，有章内救济时排普通法，州外土地以坝址县为准 | 以周年整月表示三年，州内1土地县、州外2坝县，第二结果仅指本项排除未触发
theorem newDamage :
    ownerRemedy true true = (true,false) ∧ ownerRemedy true false = (false,true) ∧
    compensationForum false 36 = (true,2) ∧ compensationForum true 37 = (false,1) := by decide

def juryTasks (partyVisit unreasonable yearRound : Bool) (land other benefit : Nat) :=
  (partyVisit, unreasonable || yearRound, land + other - benefit)
--@ 43518 43519 43520 | 当事人请求触发查勘，过高或全年闭坝指控另触发裁决；同人其他土地损失纳入并扣利益 | 固定损害成立、在法定回溯至裁决期内，利益不超损失
theorem juryScope :
    juryTasks false false true 11 4 3 = (false,true,12) ∧
    juryTasks true false false 11 4 3 = (true,false,12) := by decide

def lienRecovery (elected maintained unpaid : Bool) (dueMonths amount : Nat) :=
  (!elected && maintained && unpaid && decide (dueMonths ≤ 36), amount)
--@ 43458 43459 43460 | 未选总额且维持磨坊坝时年补偿延续，未付额的留置与合同追索限最近三年，低于百元也可 | 未有新裁决且已生留置，第二项仅显示该期应付额，固定起诉时占有人
theorem annualLien :
    lienRecovery false true true 35 99 = (true,99) ∧
    lienRecovery false true true 37 99 = (false,99) ∧
    lienRecovery true true true 35 99 = (false,99) := by decide

def redeem (unsatisfied : Bool) (levy month price paid : Nat) :=
  unsatisfied && decide (levy ≤ 30 ∧ month ≤ 12 ∧ price * (100+month) ≤ paid*100)
--@ 43461 43462 | 判后30日内仍未清偿方走土地强制执行，出售后整一年赎回须补年息12% | 固定合法出售、按整月单利折算，赎回年限从出售非判决起
theorem redemption :
    redeem true 30 12 100 112 = true ∧ redeem true 31 12 100 112 = false ∧
    redeem true 30 12 100 111 = false ∧ redeem true 30 13 100 113 = false := by decide

def reassess (qualified dissatisfied refused : Bool) (sinceDue sinceRefusal : Nat) :=
  let file := qualified && dissatisfied && decide (1 ≤ sinceDue)
  (file,file && (!refused || decide (120 ≤ sinceRefusal)))
--@ 43467 43468 | 年款到期满一个月可提调整，曾拒总额者十年内不能重评总额 | 两起点均用整月，固定合法承受人
theorem reconsideration :
    reassess true true true 1 119 = (true,false) ∧ reassess true true true 1 120 = (true,true) ∧
    reassess true true false 0 120 = (false,false) := by decide

def costsShift (increase : Bool) (offer verdict : Nat) :=
  if increase then decide (verdict ≤ offer) else decide (offer ≤ verdict)
--@ 43463 43469 43470 | 法定窗口内拒绝书面提议后诉增减，裁判恰同提议时两向均由起诉方负担费用，优于提议才免特殊分配 | 仅判断胜诉费用一般规则的特殊分支
theorem litigationOffers (offer verdict : Nat) :
    costsShift true offer verdict = true ∧ costsShift false offer verdict = true ↔
      offer = verdict := by
  simp [costsShift]
  omega

def bindingOffer (tenant consent signed filed recorded crossRef : Bool) :=
  (!tenant || consent) && signed && filed && recorded && crossRef
--@ 43471 43472 | 租户接受提议要约束业主须其同意，另须签署、原法院存录及原判决交叉注明 | 双方已接受且其他人均授权
theorem ownerConsent :
    bindingOffer true false true true true true = false ∧
    bindingOffer true true true true true false = false ∧
    bindingOffer true true true true true true = true := by decide

def newClaim (postVerdict : Bool) (interested : Nat) :=
  (postVerdict, postVerdict && decide (2 ≤ interested))
--@ 43473 43477 | 零年补偿判决不挡后发损害新诉，至少两名利害关系人可共同起诉 | 排除事前损失与其他程序障碍，非合并赔偿强制
theorem laterSuit :
    newClaim true 1 = (true,false) ∧ newClaim true 2 = (true,true) ∧
    newClaim false 2 = (false,false) := by decide

def tender (acceptPast acceptFuture : Bool) (past future award ann : Nat) :=
  let residue := !(acceptPast && acceptFuture)
  let exceptional := (!acceptPast && decide (past < award)) || (!acceptFuture && decide (future < ann))
  (residue,residue && !exceptional)
--@ 43474 43475 | 过去损害与未来年款仅接受其一仍可审余额，拒收部分任一裁判严格超提议就排除送交后费用特则 | 已含截至送交时费用，分别固定被接受部分金额，不推最终费用负担
theorem tenderAlternatives :
    tender true true 10 5 10 5 = (false,false) ∧ tender true false 10 5 10 6 = (true,false) ∧
    tender false true 10 5 10 5 = (true,true) ∧ tender false false 10 5 11 5 = (true,false) := by decide

def afterReversal (months recent : Nat) (afterOriginal : Bool) :=
  decide (months ≤ 12) && (decide (recent ≤ 36) || afterOriginal)
--@ 43479 | 因错误撤销胜诉判决后一年内重诉，旧诉开始后损害可超过三年回溯 | 固定同因及适格人，整月
theorem reversal :
    afterReversal 12 40 true = true ∧ afterReversal 13 11 true = false ∧ afterReversal 12 40 false = false := by decide

def highway (notNavigable petition towns occupants hearing issued substantial : Bool) :=
  let valid := notNavigable && petition && towns && occupants && hearing && issued
  (valid,valid && substantial)
--@ 43480 43481 43482 43485 | 磨坊涉公共道路改建须载明高度和道路、通知市镇与受影响方并听证，有效命令与阻却起诉还差实质履行 | 仅列明道路的淹没损害，假设书面授权存录合规，非一般刑事免责
theorem highwayCompliance :
    highway true true true true true true false = (true,false) ∧
    highway true true true false true true true = (false,false) ∧
    highway true true true true true true true = (true,true) := by decide

def highwayAward (months assessed expenses : Nat) :=
  (decide (months ≤ 12), assessed + expenses)
--@ 43483 43484 | 道路申请人兼负损害和程序费用，不服核损一年内申请陪审重评 | 起算为命令记入，固定尚未重评，保证金另计
theorem highwayCosts :
    highwayAward 12 20 3 = (true,23) ∧ highwayAward 13 20 3 = (false,23) := by decide

def icePond (winter tax consent security : Bool) := winter && tax && (consent || security)
--@ 43489 | 非通航冰塘冬期维护须年付税额，建设时足额认可担保可补未同意者 | 固定明确在季内或季外且非端点，担保限全部未同意者
theorem iceSeason : icePond true true false true = true ∧
    icePond false true true false = false ∧ icePond true false true true = false := by decide

def reservoirRights (paid requested ignored extra : Bool) :=
  let order := !paid && requested
  (order,order && ignored && !extra)
--@ 43490 43491 | 本州水库公司未另赔偿时诉中依请求应命担保，满月不遵且无延展则失本章权利 | 第二项固定已下命令且过一月，延展尚存，禁令裁量另计
theorem securityOrder :
    reservoirRights false true true false = (true,true) ∧
    reservoirRights false true true true = (true,false) ∧ reservoirRights true true true false = (false,false) := by decide

def repairVote (signed service guardian : Bool) (days own ward total : Nat) :=
  signed && service && decide (7 ≤ days ∧ days ≤ 30 ∧ total < 2*(own + if guardian then ward else 0))
--@ 43505 43506 43507 43508 43511 | 共有磨坊维修未一致，召集人署名逐人通知提前7至30日，监护人代表权益可使赞成超过半数 | 已合格送达，按份额不按人头，监护份额无重算且现场合法投票
theorem repairMeeting :
    repairVote true true false 7 50 1 100 = false ∧ repairVote true true true 7 50 1 100 = true ∧
    repairVote true true true 31 50 1 100 = false := by decide

def repairBalance (complete demanded : Bool) (due retained : Nat) :=
  if complete && demanded then due - retained else 0
--@ 43509 43510 43515 | 完工请求后按份含自垫付日起息，租利抵收部分不得再通过民事诉追回 | due固定为已含利息的合法按份额，未付款且只计该路径可诉额
theorem recoveryLimit (due retained : Nat) (h : retained ≤ due) :
    repairBalance true true due retained + retained = due := by
  simp [repairBalance,h]

def remainderShare (life value total : Nat) := total - total * life / value
def mortgageShare (before : Bool) (amount recovered : Nat) := if before then amount - recovered else 0
--@ 43512 43513 | 终身权与余留权按价值分配维修额，另项抵押人赎权未封闭时仅负未向占有抵押权人收回额 | 两份独立权益、整除金额，未涉及余留权租利留置
theorem shareAllocation :
    remainderShare 3 5 100 = 40 ∧ mortgageShare true 40 10 = 30 ∧ mortgageShare false 40 10 = 0 := by decide

def defaultRepair (entailed contract : Bool) := (entailed,entailed && !contract)
--@ 43514 43516 | 限嗣继承持有人视作完全所有人，维修特别约定仍获保留 | 第二项只测可不经合同审查使用默认路线
theorem entailedMill : defaultRepair true true = (true,false) ∧ defaultRepair true false = (true,true) := by decide

def deputyAppointment (eligibleActing qualifiedDirector approvedRemoval : Bool) :=
  (eligibleActing && qualifiedDirector,eligibleActing && qualifiedDirector && approvedRemoval)
--@ 19819 19821 | 合格代理厅长可任命合格执法主任，主任免副职另须厅长批准 | 代理含法定事由、州长指定及相似资历，免职测试固定合法任命
theorem enforcementChain :
    deputyAppointment true true false = (true,false) ∧
    deputyAppointment false true true = (false,false) ∧ deputyAppointment true true true = (true,true) := by decide

def environmentPolice (agencyPenal civilProcess onDuty uniformed : Bool) :=
  (agencyPenal, !civilProcess, onDuty && uniformed, onDuty)
--@ 19822 19823 19824 19825 | 环境警官并行执行部门刑法职责，民事送达不在一般警权内；当值且着制服须展示编号章，履职通行不以制服为条件 | 限名单内环境警官，通行固定履职且符合规章，不推搜索权
theorem inUniform :
    environmentPolice true true true false = (true,false,false,true) ∧
    environmentPolice true false true true = (true,true,true,true) := by decide

def marineShift (hours days : Nat) := (decide (hours ≤ 96),450*days)
def paidLeave (duty noFault incapable retired pension cleared : Bool) :=
  duty && noFault && incapable && !(retired || pension || cleared)
--@ 19826 | 船勤轮班最长96连续小时，按值勤日给450美分替代膳费 | 固定对等休息，四个完整值勤日，不推部分日算法
theorem boatShift : marineShift 96 4 = (true,1800) ∧ (marineShift 97 4).1 = false := by decide

--@ 19830 | 无过失因公务受伤丧失工作能力仍受退休、养老金或指定医生认定恢复界限 | 仅带薪假阶段，第三人追偿另计
theorem injuredOfficer :
    paidLeave true true true false false false = true ∧
    paidLeave true true true false true false = false ∧ paidLeave true true true false false true = false := by decide

def noticeFine (days copies : Nat) (accessRule : Bool) :=
  if days ≤ 21 ∧ copies = 6 then (if accessRule then 50 else 250) else 0
def surcharge (responsible environmental ownChapter : Bool) (fine : Nat) :=
  if responsible && environmental && ownChapter then fine / 5 else 0
--@ 19827 19828 19829 | 六联通知21日内§11B规章50美元与90B §§21–24的250美元分开，附加两成须本章且环境警官投诉及责任成立 | 0指本通知路径不符，附加费不推自动适用于到庭缴款
theorem ticket :
    noticeFine 21 6 true = 50 ∧ noticeFine 21 6 false = 250 ∧
    noticeFine 22 6 true = 0 ∧ surcharge true true true 50 = 10 ∧
    surcharge true true false 250 = 0 ∧ surcharge true false true 50 = 0 := by decide

def chairs (votes voting count : Nat) (firstEmployee secondEmployee : Bool) :=
  decide (voting < 2*votes ∧ 4 ≤ count) && !(firstEmployee && secondEmployee)
--@ 19832 | 自行车及行人委员会两主席获多数仍须至少一人非州雇员并每年四会 | 固定同一多数选举两人，未定连续任期歧义
theorem bicycleBoard :
    chairs 8 15 4 true false = true ∧ chairs 8 15 4 true true = false ∧
    chairs 8 15 3 false false = false := by decide

def pathVote (lead votes : Nat) (inTown : Bool) :=
  inTown && decide (20 ≤ lead ∧ 5 < votes*2)
--@ 19833 | 五人公共通道委员会指定路线须当地听证、提前二十日通知当地机关并多数表决 | 五人全体投票
theorem trail :
    pathVote 20 3 true = true ∧ pathVote 19 3 true = false ∧ pathVote 20 2 true = false := by decide

def riverOrder (approval necessary notice : Bool) (yards : Nat) :=
  approval && necessary && notice && decide (yards ≤ 100)
--@ 19834 | 风景河岸相邻地最多每侧百码，必要性、理事会同意及逐户通知仍须满足 | 固定采用或修订命令，法定业主均纳税册登记
theorem scenic :
    riverOrder true true true 100 = true ∧ riverOrder true true true 101 = false ∧
    riverOrder true true false 100 = false := by decide

def healthReview (immediate timelyAtAdoption veto declaration : Bool) (lead : Nat) :=
  (if immediate then timelyAtAdoption else decide (60 ≤ lead),!(veto || declaration))
--@ 19835 | 重大卫生影响规则紧急时可随采用提交，厅长协商后危害判断与卫生专员紧急风险判断各能阻却继续生效 | 固定§12程序，普通路径第二项为不阻却颁布，紧急路径为不阻却存续
theorem healthEmergency :
    healthReview false true false false 59 = (false,true) ∧
    healthReview true true true false 0 = (true,false) ∧
    healthReview true true false true 0 = (true,false) := by decide

def installer (count : Nat) (self highlighted recommends : Bool) :=
  decide (5 ≤ count) && !(self && highlighted) && !recommends
--@ 19837 | 现场化粪系统检查员可列入地方名单，不得突出本人或特荐，须至少五人 | 固定申请列名者足额、批准及联系方式齐全且当场交付
theorem impartiality :
    installer 5 true false false = true ∧ installer 5 true true false = false ∧
    installer 4 false false false = false ∧ installer 6 false false true = false := by decide

def dredged (permit conforms : Bool) := permit && conforms
def disposalLimit (permitted : Bool) (days : Nat) := if permitted then 0 else 25000*days
--@ 19836 19838 | 违反环境法典和海域疏浚物处置许可分别适用每日2.5万美元民事上限，持证但不遵条件不够 | 两个独立对照情境，固定单一路径同日数，不主张叠加
theorem twoCivilLimits (days : Nat) :
    disposalLimit (dredged true false) days = disposalLimit false days ∧
    disposalLimit (dredged true true) days = 0 := by simp [disposalLimit,dredged]

def noNotice (pattern isolated willful error substantial : Bool) :=
  (pattern && !isolated) || (willful && !error) || substantial
def penaltyGate (notice expired exception : Bool) := (notice && expired) || exception
--@ 19840 | 行政处罚一般书面或电子通知后须合理期限届满，模式性非孤例、非错误故意或显著影响可免 | 仅前三项例外，其余报告等豁免固定否，未定罚额
theorem timeToCure :
    penaltyGate true false (noNotice false true true true false) = false ∧
    penaltyGate false false (noNotice true false false false false) = true ∧
    penaltyGate false false (noNotice false true false false true) = true := by decide

def leadRule (childProgram labor : Bool) (days : Nat) :=
  childProgram && labor && decide (days ≤ 180)
--@ 19841 | 土壤铅危险水平规则颁布后180日内，覆盖处置规章须咨询两主管 | 仅咨询及时间窗口，未处理技术标准
theorem leadConsultations : leadRule true true 180 = true ∧ leadRule true true 181 = false ∧
    leadRule true false 179 = false := by decide

def feePermit (approval solelyCleanup recordFindings consulted : Bool) :=
  (approval && !solelyCleanup,recordFindings && consulted)
--@ 19842 | 仅依21E清理规章签发的批准排除在许可定义外，收费规章另须记录认定和委员会咨询 | 限§18定义与程序，未推混合批准应付金额
theorem permitFees : feePermit true true true true = (false,true) ∧
    feePermit true false true false = (true,false) := by decide

def drinkingAssessment (ymd kGallons cents costs : Nat) :=
  decide (19930701 ≤ ymd ∧ cents ≤ kGallons ∧ 20*costs ≤ cents)
--@ 19843 | 饮水评估自1993年7月1日起可征，每千加仑至多一美分，供应商管理费合计不超未结评估5% | 合法日期、整数千加仑与美分，统一费率及成本关联另足
theorem endSupplier :
    drinkingAssessment 19930630 100 100 5 = false ∧ drinkingAssessment 19930701 100 100 5 = true ∧
    drinkingAssessment 19930701 100 100 6 = false := by decide

def opinion (licensed trained assessment managed reviewed observed : Bool) :=
  licensed && trained && (managed || (if assessment then reviewed else observed))
def licenseGate (personal complies continuing : Bool) (years : Nat) :=
  personal && complies && continuing && decide (years ≤ 5)
--@ 19844 19846 19847 | 合规且持续合规、本人五年内许可不可替代具体参与条件，评估的周期审阅与清理的周期观察分开 | 非继任、非法律意见，专业能力和保护性标准另已满足，限定必要条件
theorem cleanupOpinion :
    opinion (licenseGate true true true 5) true true false true false = true ∧
    opinion (licenseGate true true true 5) true false false true false = false ∧
    opinion (licenseGate true true true 6) true true true true true = false := by decide

def cleanupBoard (chairIsCommissioner fulltime successor : Bool) (governorSeats : Nat) :=
  ((chairIsCommissioner || fulltime) && decide (governorSeats+1 = 11), !successor)
--@ 19845 | 十一席委员会主席为代理时须在职全时，州长任命者期满未有合格继任继续留任 | 后项固定有任期届满的十席之一，另具全部资格
theorem cleanupChair :
    cleanupBoard false false false 10 = (false,true) ∧ cleanupBoard true false true 10 = (true,false) := by decide

def restrictedTitle (sincePublication : Nat) (licensed claiming : Bool) :=
  decide (12 ≤ sincePublication) && !licensed && claiming
def penaltyTotals (violation : Bool) (days : Nat) :=
  if violation then (min 10000 (days*1000), min 2 days) else (0,0)
--@ 19846 19848 19854 | §19B首规公布满一年无证自称清理专家触发§19D，按日处罚仍受一万及两年合计上限 | 法定公布目标不代替实际公布月，单项持续违反，金额及监禁均为上限
theorem delayedLicense :
    penaltyTotals (restrictedTitle 11 false true) 11 = (0,0) ∧
    penaltyTotals (restrictedTitle 12 false true) 11 = (10000,2) ∧
    penaltyTotals (restrictedTitle 12 true true) 11 = (0,0) := by decide

def warrants (wantsEntry skip refused necessary : Bool) :=
  let seek := wantsEntry && (skip || refused)
  (seek,seek && necessary)
--@ 19849 | 委员会人员不欲先问许可或已遭拒绝均须申请令状，法院签发另须常规合规核查必要性 | 限委员会主体和有权法院，第二项仅此路径可签发
theorem siteWarrant :
    warrants true true false false = (true,false) ∧ warrants true false true true = (true,true) ∧
    warrants true false false true = (false,false) := by decide

def orderAndSuit (likely violation boardPetition stateEmployee : Bool) :=
  (likely && violation,violation && boardPetition,stateEmployee)
--@ 19850 19853 | 可能促成违反者可受命令，签令不排委员会申请高院禁制；州雇员相关金钱诉仅258章 | 固定确有违反和金钱请求属本组，不裁判实体赔偿
theorem cumulativeRelief :
    orderAndSuit true true true true = (true,true,true) ∧
    orderAndSuit true true false false = (true,false,false) := by decide

def authorityGap (written electronic elapsed ordinary extraDEP : Bool) :=
  (penaltyGate (written || electronic) elapsed (ordinary || extraDEP), penaltyGate written elapsed ordinary)
--@ 19840 19851 | 环保部门§16与委员会§19G免通知前三项同构，额外快速报告例外单独开启时仅前者门槛通过 | 固定各自管辖，未把以往通知次数直接等同模式，电子单列不裁定其书面效力
theorem noticeDifference (written elapsed ordinary extra : Bool) :
    authorityGap written false elapsed ordinary extra = (true,false) ↔
      extra = true ∧ ordinary = false ∧ (written = false ∨ elapsed = false) := by decide +revert

def hearing (limitDays elapsed : Nat) (imminent ordered : Bool) :=
  (decide (limitDays ≤ 21),decide (limitDays < elapsed),imminent && ordered)
--@ 19852 | 具体合理听证期限可短于21日，过期视同同意；及时请求也不阻即时临时生效命令 | 固定适格裁决、有效通知及未被撤回的临时措施
theorem provisional :
    hearing 14 15 false false = (true,true,false) ∧
    hearing 21 21 true true = (true,false,true) ∧ (hearing 22 22 false false).1 = false := by decide

def filing (applies copy report recommendation : Bool) (days : Nat) :=
  (!applies || (copy && decide (days ≤ 20)), report && recommendation)
--@ 19855 19867 | 环境资助申请20日内副本提交与年度自然资源评估所附建议是不同信息义务 | 分别测州机构申请和厅长年报，无替代关系
theorem agencyReporting :
    filing true true true false 20 = (true,false) ∧ filing true true true true 21 = (false,true) := by decide

def jointPowers (number waitDays duration : Nat) (disapproved statutory : Bool) :=
  decide (2 ≤ number ∧ 45 ≤ waitDays) && !disapproved && (statutory || decide (duration ≤ 5))
def implement (request agreed : Bool) (number : Nat) :=
  (request && agreed,decide (2 ≤ number))
--@ 19856 19870 | 两公共机构联合协议听证后45日未否决视准，不经明文授权期限至多五年，内部协调与依请实施另有条件 | 两单位亦为厅内单位，区分协议审批与内部履职，不混同申请即共同同意
theorem jointAgencies :
    jointPowers 2 45 5 false false = true ∧ jointPowers 2 45 6 false false = false ∧
    jointPowers 2 45 6 false true = true ∧ implement false true 2 = (false,true) := by decide

def electricity (substitute : Bool) (uniformMonths : Nat) :=
  substitute || decide (12 ≤ uniformMonths)
--@ 19857 | 基础供电竞争采购须至少一年恒价选项，加入法定联合采购可替代自行招标 | 固定基本服务场景，比较路径非豁免其他采购规则
theorem groupPower :
    electricity false 11 = false ∧ electricity true 11 = true ∧ electricity false 12 = true := by decide

def allowance (annual voluntary cap available : Nat) :=
  decide (100*voluntary ≤ annual ∧ available ≤ cap)
--@ 19858 | 自愿绿电预留以年度配额1%为上限，不改变履约期总可用配额不得超限 | 固定履约期总量已含预留部分
theorem climateCap :
    allowance 999 10 1000 999 = false ∧ allowance 1000 10 1000 1001 = false ∧
    allowance 1000 10 1000 1000 = true := by decide

def recreationMeetings (offRoad wildlifeMin : Nat) (secretary chair commission : Bool) :=
  ((decide (2 ≤ offRoad), secretary || chair),(decide (1 ≤ wildlifeMin),commission))
--@ 19859 19879 | 越野咨询每年两次与渔猎顾问逐季一次分别检查，额外依请开会的请求主体不同 | 第二频数取四季最小值，额外召开不按固定次数机械相加
theorem advisoryBoards :
    recreationMeetings 2 0 false true false = ((true,true),(false,false)) ∧
    recreationMeetings 1 1 false false true = ((false,false),(true,true)) := by decide

def geologicalOffices (amherst secretary geosciences dcr : Bool) :=
  (amherst && secretary,amherst && secretary && geosciences,dcr)
--@ 19860 19878 19733 | 气候学家共同任命、校长咨询厅长和地学系后任命地质学家与DCR专员另有得任命文字分开 | 假定两比较情境中校长和厅长各自行使相应动作的真值相同，不推地质学家条款相斥或同时两人
theorem appointmentRoles :
    geologicalOffices true true false false = (true,false,false) ∧
    geologicalOffices true true true false = (true,true,false) ∧
    geologicalOffices false false false true = (false,false,true) := by decide

def infrastructure (seats : Nat) (exec employeeOverlap : Bool) :=
  decide (seats = 13) && !exec && !employeeOverlap
def seafood (commercial advocacy other : Nat) :=
  decide (commercial = 4 ∧ advocacy = 2 ∧ commercial+advocacy+other = 12)
--@ 19861 | 水务咨询委员会厅长十三席不得有行政部门雇员或同区重合 | 地区按法定认定，行业另足
theorem waterAdvisors : infrastructure 13 false true = false ∧ infrastructure 13 false false = true ∧
    infrastructure 13 true false = false := by decide

--@ 19862 | 海产计划州长十二席四名商业捕捞、两名行业倡议后余六，等额挪移不合 | 六名其他类别另分，按各席不兼算
theorem seafoodPanel (other : Nat) : seafood 4 2 other = true ↔ other = 6 := by
  simp [seafood]
  omega

def tdr (year primeBP : Nat) (paid : Bool) :=
  (if year ≤ 5 then some 0 else if year ≤ 10 then some (primeBP+100) else none,
    decide (10 < year) && !paid)
--@ 19863 | 开发权转移贷款前五年零息，第六至十年最优利率加一个百分点，满十年未还违约 | 正整数第几年，跨入第十一年后不外推利率，基点
theorem developmentLoan :
    tdr 5 450 false = (some 0,false) ∧ tdr 6 450 false = (some 550,false) ∧
    tdr 11 450 false = (none,true) := by decide

def coveredSale (manufacture ppm : Nat) (preOwned recycled excluded : Bool) :=
  decide (20211231 ≤ manufacture ∧ 1000 < ppm) && !(preOwned || recycled || excluded)
def consumerFine (violation units : Nat) :=
  if violation = 1 then min 5000 (100*units)
  else if violation = 2 then min 25000 (250*units) else min 50000 (1000*units)
--@ 19864 | 列明阻燃物新货销售，制造日在2021年12月31日整不属旧库存，1000整不超过；旧货及回收原因独立排除 | 限适格产品单一列名物质、非后增特别规则，日期为库存制造日非执法起始日
theorem inventoryDate :
    coveredSale 20211230 1001 false false false = false ∧ coveredSale 20211231 1000 false false false = false ∧
    coveredSale 20211231 1001 false false false = true ∧
    coveredSale 20211231 1001 true false false = false ∧ coveredSale 20211231 1001 false true false = false := by decide

def waiverFine (good diligent prompt : Bool) (units : Nat) :=
  if good && diligent && prompt then 0 else consumerFine 1 units
--@ 19864 | 首次违反每套作一件100美元封顶5000，超过五十件不再影响上限，善意勤勉及时纠正同时成立才强制免除 | 固定部门已认定相应事实、非明知，不推必罚最高额
theorem waiverCap (units : Nat) (h : 50 ≤ units) (good diligent prompt : Bool) :
    waiverFine good diligent prompt units = 0 ↔
      good = true ∧ diligent = true ∧ prompt = true := by
  cases good <;> cases diligent <;> cases prompt <;> simp [waiverFine,consumerFine] <;> omega

def justiceGuide (benefit cumulative voices : Bool) := benefit && cumulative && voices
def siting (avoidable avoidedOrMinimized mitigated : Bool) :=
  avoidedOrMinimized || (!avoidable && mitigated)
--@ 19865 19868 | 能源基础设施标准须覆盖社区利益与累积影响及各方意见，能避免或减轻选址影响时仅补救不足 | 两项分别检验，适用新通行权项目，不能推所有开发必签社区利益协议
theorem equitySiting :
    justiceGuide true false true = false ∧ justiceGuide true true true = true ∧
    siting true false true = false ∧ siting false false true = true := by decide

def settlement (dollars days : Nat) (informed priorWritten : Bool) :=
  (decide (dollars < 100000 ∧ 30 ≤ days) && informed,
   decide (100000 < dollars) && priorWritten)
--@ 19866 | 总检察长未书面提高限额且两程序手续均足时，恰十万美元不落入严格小于及严格大于任一明文分支 | 含评估成本美元整数，仅文本未覆盖，不推行政机关无权或可自由和解
theorem settlementGap (amount days : Nat) (h : days ≥ 30) :
    settlement amount days true true = (false,false) ↔ amount = 100000 := by
  simp [settlement,show 30 ≤ days from h]
  omega

--@ 19866 | 不足三十日书面通知不满足小额条，超过十万则三十日不能替代事前书面同意 | 只核门槛，无较高书面阈值
theorem settlementClock :
    settlement 99999 29 true true = (false,false) ∧
    settlement 99999 30 true false = (true,false) ∧
    settlement 100001 30 true false = (false,false) ∧
    settlement 100001 0 false true = (false,true) := by decide

def charger (residential : Bool) (units : Nat) (reliability openDefinitions : Bool) :=
  (!(residential && decide (units ≤ 4)),!reliability || openDefinitions)
--@ 19869 | 四户及以下住宅设备排除在该条规章外，可靠性法规制定另需公开界定正常运行与豁免停机 | 仅测适用排除及定义程序，五户不当然受特定要求
theorem chargeStations :
    charger true 4 false false = (false,true) ∧ charger true 5 true false = (true,false) ∧
    charger false 0 true true = (true,true) := by decide

def monitor (ceiling lead : Nat) : Prop := lead ≤ 30 ∧ 30 ≤ lead ∧ lead ≤ ceiling
--@ 19873 | 海洋管理计划同次听证同一法定公告按提前不超过30日与至少30日至多35日合读只余提前30日 | 假设within含端点且公告在先，按日差，不预断主管解释
theorem monitorWindow (lead : Nat) :
    monitor 35 lead ↔ lead = 30 := by
  unfold monitor
  omega

--@ 19873 | 仅修改末句最长提前日时，全部公告时距上的可行性保持不变当且仅当新上限不少于30 | 反事实改字，固定其他条款及前述解释，不代替四周报刊通知
theorem redundantUpper (ceiling : Nat) :
    (∀ gap, monitor ceiling gap ↔ monitor 35 gap) ↔ 30 ≤ ceiling := by
  constructor
  · intro same
    exact ((same 30).mpr ((monitorWindow 30).mpr rfl)).2.2
  · intro h gap
    unfold monitor
    omega

def oceanDraft (months hearings regions weeks finalComment : Nat) :=
  decide (6 ≤ months ∧ 4 ≤ hearings ∧ 4 ≤ regions ∧ 4 ≤ weeks ∧ 60 ≤ finalComment)
def coastalDirector (skill appointed law : Bool) := skill && appointed && law
--@ 19871 19873 | 州海岸区办公室依州法管理项目不替代海洋计划六个月草案公开、四地区、逐周四次与最终听证后60日 | 分别固定海岸区主任资质任命及两种不同程序，周数指听证前连续各周均已刊登
theorem coastalNotice :
    coastalDirector true true true = true ∧ oceanDraft 6 4 3 4 60 = false ∧
    oceanDraft 6 4 4 4 59 = false ∧ oceanDraft 6 4 4 4 60 = true := by decide

def reviews (years : Nat) (requested available : Bool) :=
  decide (years ≤ 4) && (!requested || available)
def appoint (funds approval necessary : Bool) (months : Nat) (emergency : Bool) :=
  (funds && approval && necessary,emergency && decide (months ≤ 6))
--@ 19874 | 每主要计划最长四年复核，收到请求还须提供书面报告 | 固定合格委员会且已交厅长
theorem programControl : reviews 4 true false = false ∧ reviews 4 false false = true ∧
    reviews 5 true true = false := by decide

--@ 19875 19876 | 专家助理须拨款、州长同意和必要性，紧急代理专员则有限六个月 | 对照两项厅长任命路径，已具所需经验
theorem actingHead : appoint false true true 6 true = (false,true) ∧
    appoint true true true 7 true = (true,false) := by decide

def firstSlate (one two three : Nat) : Prop := one = 2 ∧ two = 2 ∧ three = 2
--@ 19880 | 若把州长初任1年2年3年各两席与现五席并置且逐人异任期，则无同一名单 | 严格条件命题，初任为历史过渡，不据此宣称现行编制冲突
theorem staggeredMismatch (one two three : Nat) (h : firstSlate one two three) :
    one + two + three = 6 ∧ one + two + three ≠ 5 := by
  unfold firstSlate at h
  omega

def waterCommission (initial : Bool) (ordinary governor : Nat) :=
  decide (ordinary = 6 ∧ governor = 5 ∧ (initial = true → governor = 2+2+2))
def commissionerPay (appointed funded : Bool) (days : Nat) :=
  if appointed && funded then 50*days else 0
--@ 19880 19881 19885 | 非初任六当然加五委任可成十一席，主席厅长不取委任者日额，获拨款委任者部分日亦按日计 | 日数按提供服务的不同日，差旅实报不混计
theorem laterSlate :
    waterCommission false 6 5 = true ∧ waterCommission true 6 5 = false ∧
    commissionerPay false true 1 = 0 ∧ commissionerPay true true 1 = 50 ∧
    commissionerPay true false 1 = 0 := by decide

def waterStaff (funding estimate report : Bool) :=
  (funding,estimate && report)
--@ 19883 19884 | 水资源委员会技术文员任命须拨款，预算估算和年报义务不以聘员为明示条件 | 仅核法定拨款字样及双交件
theorem commissionResources : waterStaff false true true = (false,true) ∧
    waterStaff true true false = (true,false) := by decide

def gifts (money duty lawful audited : Bool) := duty && (!money || (lawful && audited))
--@ 19886 | 履职赠款支出须合法且账目州审，实物赠与不由本条金钱句施加此条件 | 其他财务法另核
theorem donatedFunds : gifts true true true false = false ∧ gifts false true false false = true ∧
    gifts true true true true = true := by decide

def exploring (aim fee land rights restore disclosure : Bool) :=
  (aim,fee && land && rights && restore,disclosure)
--@ 19894 19896 | 为判明煤藏范围的地表考察也属勘探，申请含费用地块进入依据及复原计划，结束180日后公开结果 | 假设勘探内容已精确列明，第三项为届时是否履行
theorem surveyApplication :
    exploring true true true false true true = (true,false,true) ∧
    exploring true true true true true false = (true,true,false) := by decide

def miningLicense (issued : Bool) (term : Nat) (idleTwo hearing hazard : Bool) :=
  (issued && decide (term ≤ 8),idleTwo && hearing,hazard && hearing)
--@ 19897 19898 | 采煤前须另取最长八年许可，发证两年未开始经听证应终止，健康或安全危险则可停撤 | 第一期限为初证，第二、三输出假设已有有效证且分别表示强制与裁量
theorem mineTerm :
    miningLicense true 8 true true false = (true,true,false) ∧
    miningLicense true 8 false true true = (true,false,true) ∧
    miningLicense false 8 false false false = (false,false,false) := by decide

def restoring (uses alternative stable access finalMaps : Bool) :=
  ((uses || alternative) && stable && access,finalMaps)
--@ 19895 19889 19890 | 复原可保原有可行用途或合理达到同等以上用途，规章仍须水位稳定与用水者安全通道，关闭另须终勘补图报送 | 第一个分量是制度要求，第二为未载工程关闭测绘履行
theorem mineReclamation :
    restoring false true true true false = (true,false) ∧
    restoring true false false true true = (false,true) := by decide

def mineInspection (active water air log certified authorized routine : Bool) :=
  (!active || (water && air && log),certified,authorized && routine)
--@ 19899 19900 19892 | 开采中水气监测与记录均需，州认证检查员随时入场与市镇获授权公职人员通常履职检查有别 | 固定有采矿的市镇及受影响区域
theorem mineOversight :
    mineInspection true true false true true true false = (false,true,false) ∧
    mineInspection true true true true false true true = (true,false,true) := by decide

def ceaseReview (delivered posted directorCopy agrees heard reaffirmed : Bool) :=
  ((delivered || posted) && directorCopy,!agrees,agrees && heard && reaffirmed)
--@ 19900 19901 | 停工令交持证人或现场通知之外仍送专员，调查组不同意即撤销，同意后须经听证专员维持才定整改要求 | 固定即时命令已发、调查在期内，三项依次为请求任组前提、撤销、后续整改
theorem mineReview :
    ceaseReview false true true false false false = (true,true,false) ∧
    ceaseReview true false true true false false = (true,false,false) ∧
    ceaseReview true false true true true true = (true,false,true) := by decide

def emergencyMine (emergency noOther refusal noticed : Bool) :=
  emergency && noOther && refusal && noticed
def initialBand (fine : Nat) := decide (1000 ≤ fine ∧ fine ≤ 5000)
--@ 19888 19893 | 已知产权人拒绝且无人处置的紧急情形仍须通知；另已认定违反§10初犯罚金上限5000不同于越界按亩加算 | 不推拒绝本身即犯罪，明确区分入地和处罚主体
theorem mineEmergency :
    emergencyMine true true true false = false ∧ emergencyMine true true true true = true ∧
    initialBand 5000 = true ∧ initialBand (5000+1000*1) = false := by decide

def advisoryInput (count : Nat) (committee health municipal practicable federal : Bool) :=
  decide (9 ≤ count) && committee && health && municipal && (!practicable || federal)
--@ 19923 19925 | 危废咨询委员会至少九人，制定规则咨询还须卫生厅与地方代表，可行时依联邦标准协调 | 只测规模和列明参与方，不推不一致当然无效
theorem wasteRule :
    advisoryInput 9 true true false true true = false ∧
    advisoryInput 8 true true true false false = false ∧ advisoryInput 9 true true true true true = true := by decide

def generator (premises shortExemption license manifest records report : Bool) (months : Nat) :=
  ((license && manifest) || (premises && shortExemption && decide (months ≤ 9)),records && report)
--@ 19926 19927 | 法规允许时九个月内自产场内短存可免特定许可和联单限制，不消灭针对产生者的记录报告规章任务 | 固定一般九个月情形未另定期限，非危险方式，第二项核法规内容
theorem shortStorage :
    generator true true false false true false 9 = (true,false) ∧
    generator false true false false true true 8 = (false,true) ∧
    generator true true false false true true 10 = (false,true) := by decide

def penalWaste (offPremises hazard knows : Bool) :=
  let breach := offPremises && hazard
  (breach,if !breach then 0 else if knows then 100000 else 25000)
--@ 19912 19926 19903 | 许可人场地以外聚集属收集，可能危害的收集即使持证亦受§5禁令，明知分支刑事罚金上限升至十万 | 限单日单次，假设无其他处理行为或例外，不作定罪判断
theorem knowledgeLevel :
    penalWaste true true true = (true,100000) ∧ penalWaste true true false = (true,25000) ∧
    penalWaste false true true = (false,0) := by decide

def wastePermit (danger injury odors : Bool) := !(danger || injury || odors)
def provisionalOrder (likely violated threat ordered : Bool) (day : Nat) :=
  (likely && violated,decide (day ≤ 21),threat && ordered)
--@ 19928 19930 19904 | 场址资格不容有害恶臭；出现违反时可命可能促成者整改，21日内申请听证不当然暂停临时生效 | 固定法定材料和另行命令，明载听证期限21日，首输出仅命令相对人
theorem odorsAndAppeal :
    wastePermit false false true = false ∧
    provisionalOrder true true true true 21 = (true,true,true) ∧
    provisionalOrder true true false false 22 = (true,false,false) := by decide

def inspectionFile (reasonable protection demand request secret enforcement rcra : Bool) :=
  (reasonable || protection,demand,request && secret && !(enforcement || rcra))
--@ 19929 19905 | 部门履职检查一般限合理时间，保护目的不限时，受控人要求则须申请令状；商业秘密保密不挡必要执法或RCRA披露 | 分开入地时段、求令义务和取得材料后保密屏障，其他宪法条件另核
theorem disclosure :
    inspectionFile false true true true true true false = (true,true,false) ∧
    inspectionFile true false false true true false false = (true,false,true) ∧
    inspectionFile true false true true true false true = (true,true,false) := by decide

def forfeiture (days : Nat) (county suffolk : Bool) :=
  decide (days ≤ 14) && (county || suffolk)
--@ 19907 | 没收起诉扣押后十四日内向扣押县或Suffolk高院提出，单满足地域不够 | 固定所列财产已合法扣押且为法定检察官，后续通知另计
theorem libelVenue :
    forfeiture 14 false true = true ∧ forfeiture 14 true false = true ∧
    forfeiture 15 true true = false := by decide

def fundClaim (filed notice : Nat) (finalJudgment insolvent : Bool) :=
  decide (19860101 ≤ filed ∧ notice ≤ 180) && finalJudgment && insolvent
def uncovered (amount insurance assets joint : Nat) := amount - (insurance+assets+joint)
--@ 19908 19910 19911 | 1986年起已终局未付判决的基金请求仍须起诉后180日内通知，保险、持证人及连带人可用资产合计扣减 | 马州意外事故第三人损害、上诉终结且已核实，低于单次和累计限额
theorem insolvencyFund :
    fundClaim 19860101 180 true true = true ∧ fundClaim 19860101 181 true true = false ∧
    fundClaim 19851231 180 true true = false ∧ uncovered 100 40 35 20 = 5 ∧
    uncovered 100 40 35 25 = 0 := by decide

def assignedDebt (benefits subrogated : Nat) := min benefits subrogated
--@ 19913 19919 | 已给付范围内视为让与，基金视为债权人的额以已代位权利为限 | 固定同一给付产生的可代位权利，非全部原判金额
theorem subrogation (paid rights : Nat) :
    assignedDebt paid rights ≤ paid ∧ assignedDebt paid rights ≤ rights := by
  unfold assignedDebt
  omega

def assessments (noticeToDue payment revenueSum charge : Nat) :=
  (decide (60 ≤ noticeToDue ∧ 30*charge ≤ revenueSum),decide (payment ≤ 30))
--@ 19915 19922 | 同时是产生者和持证人的主体，董事会摊费至少60日后到期且年总额不超前三年州内毛收入均值一成；部门管理摊费通知后30日内缴 | 两独立摊费各自起算，已具书面通知与保险专员核算，排其他类别低限
theorem dualAssessments :
    assessments 60 31 3000 100 = (true,false) ∧ assessments 59 30 3000 100 = (false,true) ∧
    assessments 60 30 2999 100 = (false,true) := by decide

def planRules (approved overdue notice hearingHeld : Bool) :=
  (approved,!approved && overdue && notice && hearingHeld)
def collect (operative unpaid : Bool) := operative && unpaid
--@ 19914 19916 | 基金计划须批准才生效，董事会组织后180日内未交可接受计划则通知听证后制定替代规则，按已生效计划可追欠费 | 仅原始方案及计划路径，替代规则另问，主管监督等已足
theorem fundPlan :
    planRules false true true true = (false,true) ∧
    collect (planRules true false false false).1 true = true ∧
    collect (planRules false false false false).1 true = false := by decide

def distressExam (yes total days : Nat) (goodFaith requested : Bool) :=
  let due := decide (total < 2*yes) && goodFaith && requested
  (due,due && decide (30 < days))
--@ 19918 | 多数表决且善意认为可能受损后提出检查请求，主管应在收到后30日内启动 | 给定尚未启动时测逾期，非完成期限
theorem solvencyCheck :
    distressExam 5 9 30 true true = (true,false) ∧ distressExam 5 9 31 true true = (true,true) ∧
    distressExam 4 9 31 true true = (false,false) := by decide

def fundRecords (proceedingEnded conditionEnded court funds obligations priorNotice : Bool) (days : Nat) :=
  (proceedingEnded || conditionEnded || court, decide (days ≤ 120),funds || obligations || priorNotice)
--@ 19919 19920 | 基金会谈记录未达公开条件仍要120日内年报，以往潜在索赔通知单独触发财报 | 日数从财政年度结束，通知含当年，排法院命令外其他公开法
theorem recordsReport :
    fundRecords false false false false false true 120 = (false,true,true) ∧
    fundRecords false false true false false false 121 = (true,false,false) := by decide

def fundTax (realProperty : Bool) := !realProperty
def supplementBar (available claims : Nat) := decide (available < claims)
--@ 19921 19924 | 基金州及地方税豁免排除不动产，资金不足亦无权强制州补付 | 两项分别表示税豁免与强制请求被排除，非肯定欠税或足额时可请求
theorem publicBackstop :
    fundTax true = false ∧ fundTax false = true ∧ supplementBar 90 100 = true ∧ supplementBar 100 100 = false := by decide

def aggregateReport (consulted requested secret : Bool) :=
  (consulted,requested && secret, true)
--@ 19943 19946 | 州环境影响年报先给委员会评论机会，依请求认定商业秘密不排在年报中汇总统计 | 第三项仅§6不排汇总，不授权披露可识别原记录
theorem secretStatistics :
    aggregateReport true true true = (true,true,true) ∧ aggregateReport false true false = (false,false,true) := by decide

def sitingClocks (review firstBriefing suggestions : Nat) (openToSites : Bool) :=
  (decide (review ≤ 15),decide (firstBriefing ≤ 30),openToSites && decide (suggestions ≤ 50))
--@ 19947 19948 19949 | 完整拟建通知15日审查、可行结论传播完30日首次说明及说明完50日地点建议不可共用起点 | 固定可行且值得支持、无延展、法定提议人，关闭路径已有地点
theorem suggestionWindow :
    sitingClocks 15 30 50 true = (true,true,true) ∧ sitingClocks 16 30 50 true = (false,true,true) ∧
    sitingClocks 15 30 51 true = (true,true,false) ∧ sitingClocks 15 30 1 false = (true,true,false) := by decide

def preliminary (environmental appendix : Bool) (requestDay scopeDay decisionDay : Nat) :=
  (environmental && appendix,decide (requestDay ≤ scopeDay ∧ scopeDay+30 < decisionDay))
--@ 19932 19933 | 每一候选地初步报告含环境报告与社会经济附录；定范围当日申请技术补助仍限其后30日处理 | 后项仅测早申请超时，较迟申请另有裁量
theorem assistanceAfterScope :
    preliminary true false 5 5 35 = (false,false) ∧
    preliminary true true 5 5 36 = (true,true) ∧ preliminary true true 6 5 36 = (true,false) := by decide

def boundaryClaim (touching official written settlement : Bool) (days : Nat) :=
  touching && official && written && settlement && decide (days ≤ 60)
--@ 19942 19936 | 邻接主办地任一地块的市镇须由适格首长在合规认定后60日内请偿，并书面承诺全结与签约 | 固定可证明的不利影响，首长按有无经理分别指定
theorem neighborCompensation :
    boundaryClaim true true true true 60 = true ∧ boundaryClaim true true true false 60 = false ∧
    boundaryClaim false true true true 55 = false ∧ boundaryClaim true true true true 61 = false := by decide

def siteAgreement (majority signed officer arbitration operative : Bool) :=
  ((majority && signed && officer) || arbitration) && operative
def impasse (reported investigated postponed framed : Bool) :=
  reported && investigated && !postponed && framed
--@ 19934 19935 19937 | 选址协议可经多数指示双签或仲裁成立，僵局经调查进入仲裁不等于已裁成，尚须宣告生效 | 固定六十日时适格通报，延期按双方请求已获批准，其他许可另核
theorem hostAgreement :
    impasse true true false true = true ∧ impasse true true true true = false ∧
    siteAgreement false false false false true = false ∧ siteAgreement false false false true true = true ∧
    siteAgreement true true true false false = false := by decide

def acquireSite (permits agreement goodFaithFailed hearingHeld majority : Bool) :=
  (permits && agreement,permits && agreement && goodFaithFailed && hearingHeld && majority)
--@ 19939 19934 | 全部许可和选址协议可请征收，仍须购买或租赁善意未果、听证与地方多数同意 | 采用已宣告生效的协议，固定通知和举证
theorem siteTaking :
    acquireSite true (siteAgreement true true true false true) true true false = (true,false) ∧
    acquireSite true true true true true = (true,true) ∧ acquireSite false true true true true = (false,false) := by decide

def chapterScope (preExisting revokedReapplied receivership onSite land : Bool) :=
  (!preExisting || revokedReapplied) && !receivership && (!onSite || land)
--@ 19940 | 1980年5月1日合格旧设施撤证后重申可回纳，法定接管排除；纯自产场内产生者向土地处置回纳 | 各例分别固定无其他豁免，不解决数项交叉时优先，场内按法定通行权界定
theorem localExceptions :
    chapterScope true false false false false = false ∧ chapterScope true true false false false = true ∧
    chapterScope true true true false false = false ∧ chapterScope false false false true false = false ∧
    chapterScope false false false true true = true := by decide

def threatOrders (liable belief danger : Bool) :=
  (liable && belief,liable && danger)
def scopeChoice (classRisk particular : Bool) := (classRisk,particular)
def assessTargets (extent danger responsible : Bool) := extent && danger && responsible
--@ 19962 19971 19976 19979 | 现所有人法定责任类别下合理相信释放威胁可命评估，另需重大危险判断才命控制；评估涵盖查责，类别规章与特定命令区分 | 固定§5(a)(1)范围无排除且符合应急计划，危险包含可信威胁，非技术指导
theorem releaseOrders :
    threatOrders true true false = (true,false) ∧ threatOrders true true true = (true,true) ∧
    scopeChoice true false = (true,false) ∧ assessTargets true true false = false ∧
    assessTargets true true true = true := by decide

def orderHearing (selectedA : Bool) (deadline elapsed : Nat) :=
  selectedA && decide (deadline ≤ 21 ∧ deadline < elapsed)
--@ 19951 19979 | §9令须标明§10路径，选(a)且指定21日上限内时逾期视同同意，不外推(b) | 已合法通知且无及时申请
theorem orderChoice :
    orderHearing true 14 15 = true ∧ orderHearing true 21 21 = false ∧
    orderHearing false 14 15 = false := by decide

def liabilityAction (allCosts discovery filed : Nat) :=
  decide (filed ≤ max allCosts discovery + 60)
def ordinaryLien (liable recorded due : Bool) := (liable && recorded, liable && due)
--@ 19953 19955 | 总检察长州成本或留置执行诉从全部支出与发现责任人较晚者起五年，留置登记与债到期计息另分 | 以同日整月计，普通债务人财产，登记含全部生效要件，不含特殊持有人
theorem costTiming :
    liabilityAction 1 12 72 = true ∧ liabilityAction 12 1 73 = false ∧
    ordinaryLien true false true = (false,true) := by decide

def secrecy (request trade enforcement recovery federal : Bool) :=
  request && trade && !(enforcement || recovery || federal)
def publicInput (residents : Nat) (written host affected : Bool) :=
  written && (host || affected) && decide (10 ≤ residents)
--@ 19954 19956 | 十名潜在受影响市镇居民书面请愿触发公众参与会议，仍不当然解除经认定商业秘密保密，必要成本追偿披露另论 | 固定同一市镇及有效认定，不把会议等同所有文件公开
theorem releaseMeeting :
    publicInput 10 true false true = true ∧ publicInput 9 true true false = false ∧
    secrecy true true false false false = true ∧ secrecy true true false true false = false := by decide

def injunction (violation rebutted : Bool) := violation && !rebutted
def costAward (residentSuit advances stateParty : Bool) := residentSuit && advances && !stateParty
--@ 19952 19957 | 违反产生不可弥补损害推定可优势证据推翻，居民执行诉费用奖励另看推进本章目的且州非受奖人 | 未将损害推定等同禁令判决，奖励为裁量
theorem residentSuitRemedies :
    injunction true true = false ∧ injunction true false = true ∧
    costAward true true false = true ∧ costAward true true true = false := by decide

def contractor (causedByResponse otherwiseLiable serious outside : Bool) (amount : Nat) :=
  (causedByResponse && !otherwiseLiable, !otherwiseLiable && !serious && !outside && decide (amount ≤ 2000000))
--@ 19958 19959 19960 | 应对承包商仅针对本次应对引起的释放可限严格责任，州约定赔偿另排严重过错、越权或逾两百万，未制规不阻签约 | 同址§5(a)本已负责者同时作潜在责任人，普通过失、单次且合同额上限足，未制规
theorem responseAgreements :
    contractor true false false false 2000000 = (true,true) ∧
    contractor true false false false 2000001 = (true,false) ∧
    contractor true true false false 1 = (false,false) ∧
    contractor true false true false 1 = (true,false) := by decide

def brownfield (distressed contaminated covenant consultation : Bool) :=
  (distressed && contaminated,!covenant || consultation)
--@ 19961 | 困难地区受污染地再利用为策略目标，对§3A不诉协议须逐件咨询总检察长 | 不从策略目标推出个案有权获约
theorem covenantConsult :
    brownfield true true true false = (true,false) ∧ brownfield true true true true = (true,true) := by decide

def clearances (center hull : Nat) := (decide (5000 ≤ center),decide (1500 ≤ hull))
--@ 19963 19964 | 进口终端以储罐中心五千英尺、运输船以船体沿岸一千五百英尺分别测距，不宜合为同一基准 | 固定最近列明受体，按最小净距解释，未处理联邦优先或禁令
theorem terminalDistance :
    clearances 5000 1499 = (true,false) ∧ clearances 4999 1500 = (false,true) := by decide

def schedule (initial : Bool) (year mmdd : Nat) :=
  if initial then decide (year = 1987 ∧ mmdd ≤ 501)
  else decide (1988 ≤ year ∧ mmdd ≤ 930)
def contingency (appropriate compatible : Bool) := !appropriate || compatible
--@ 19966 19967 | 应急计划在适当可行范围协调联邦计划，资源安排1987年初报与1988起每年更新截止不同 | 日期为指定报送年合法月日，§3A(a)人员装备资金计划与§3(b)应急计划分开
theorem distinctPlans :
    schedule true 1987 502 = false ∧ schedule false 1988 930 = true ∧
    schedule false 1988 1001 = false ∧ contingency true false = false := by decide

def processing (filed fee : Nat) (costBased : Bool) :=
  if filed ≤ 19941231 then decide (fee ≤ 6000) else costBased
--@ 19968 19842 | 纯21E清理批准被一般许可定义排除，但本章许可申请仍有费用，最复杂类1994年底前限6000，1995起成本分级 | 日期合法，后项仅成本规则已满足，不推实际费额
theorem applicationEra :
    (feePermit true true true true).1 = false ∧ processing 19941231 6001 true = false ∧
    processing 19950101 6001 true = true ∧ processing 19950101 6000 false = false := by decide

def responseNotice (known located impractical reasonableTime entryNotice : Bool) :=
  (known && located && !impractical,reasonableTime && entryNotice)
--@ 19969 19978 | 应对前通知因不知身份地点或不切实可行免除，不自动消灭另项常规入地合理时间及合理通知条件 | 区分§4应对与§8第一句调查，不就其他紧急入地路径结论
theorem noticeBeforeEntry :
    responseNotice true true true true false = (false,false) ∧
    responseNotice true true false false true = (true,false) ∧
    responseNotice false false false true true = (false,true) := by decide

def shareReply (performed reasonablyLiable target certified : Bool) (day : Nat) :=
  (performed || reasonablyLiable) && target && certified && decide (day ≤ 45)
--@ 19970 | 已作合宜应对者或合理相信可能负责者均可向合理认为负责者通知，回复须收件后45日内认证邮件回执 | 固定非部门、原通知完备、书面回复内容合格，不计延期
theorem contribution :
    shareReply true false true true 45 = true ∧ shareReply false true true true 46 = false ∧
    shareReply false true true true 45 = true ∧ shareReply true true true false 40 = false := by decide

def judicial (deptAction orderB listed : Bool) :=
  (deptAction || orderB,deptAction && !listed)
--@ 19972 19973 | 部门亲自或委托应对可建行政记录且适足性审查受限，单独§10(b)命令可建档但不据此触发同一限制 | 后项仅§5B首句审查禁止，列举诉讼另有条件
theorem remedyRecord :
    judicial true false false = (true,true) ∧ judicial false true false = (true,false) ∧
    judicial true false true = (true,false) := by decide

def defense (contract maintained standard caused sourceOwned : Bool) :=
  (!contract && maintained && standard,!contract && !caused && !sourceOwned)
--@ 19974 19975 | §5C适格人维持解决方案且意见达注意标准，与§5D已知上游来源仅所有人未促成且未曾持有源址分支都排合同责任 | 对照两个另满足法定条件的独立情境，后项有法定通知、进入与防护且未加剧，排未知源
theorem propertyDefense :
    defense true true true false false = (false,false) ∧ defense false true false false false = (false,true) ∧
    defense false true true false true = (true,false) := by decide

def releaseDuty (knows permit application farmStorage bothRegistered below : Bool) :=
  knows && !permit && !(bothRegistered && (application || farmStorage)) && !below
--@ 19977 | 知悉即报的一般规则排合规许可、双重登记农药施用或农业生产者处理储存及低于申报线情形 | 固定适格主体和规章阈值比较，无其他程序例外
theorem reportExceptions :
    releaseDuty true false false true true false = false ∧
    releaseDuty true false false true false false = true ∧ releaseDuty true false false false true false = true ∧
    releaseDuty true true false false false false = false := by decide

def harbor (designated owned maintained port : Bool) (cost aid matching : Nat) :=
  designated && owned && maintained &&
    decide (2*aid ≤ cost ∧ cost ≤ 2*matching ∧ aid ≤ if port then 2000000 else 1500000)
--@ 19981 19982 19983 19984 | 获指定海岸市镇公共改善须公有并维护，申请及配款分别不超及不少于五成，港区另有高上限 | 单项改善，债续期间持续公共、用途与选址条件另足，未计多年总额
theorem portAid :
    harbor true true true true 4000000 2000000 2000000 = true ∧
    harbor true true true false 4000000 2000000 2000000 = false ∧
    harbor true true false true 4000000 1000000 3000000 = false := by decide

def harborReview (economic benefits permitsSought dredging rules : Bool) :=
  (economic || benefits) && permitsSought && !dredging && rules
--@ 19981 19985 19986 | 海港设施定义含疏浚航道但不能将改善援款用于疏浚，法定许可已申请或已获并不消灭此排除 | 固定须许可、附加规则另足，经济效果和公共效益任选其一，不含仅作规划评估
theorem harborDredge :
    harborReview true true true true true = false ∧ harborReview false true true false true = true ∧
    harborReview true false true false false = false := by decide

def waterSystem (connections average days : Nat) :=
  decide (15 ≤ connections ∨ (25 ≤ average ∧ 60 ≤ days))
def mayDeclare (operator petition danger : Bool) := operator && petition && danger
--@ 19998 11809 19993 11843 | 公共管道饮水系统15接点与平均25人且年60日任选，运营者请愿并有法定短缺危险才进入本紧急宣告路径 | 固定非市镇普通运营者、无未经批准关闭等问题，后果仅裁量
theorem publicSupply :
    mayDeclare (waterSystem 15 1 10) true true = true ∧
    mayDeclare (waterSystem 14 25 60) true true = true ∧
    mayDeclare (waterSystem 14 25 59) true true = false := by decide

def extendedEmergency (months : Nat) (necessary updated : Bool) :=
  decide (months ≤ 6) || (necessary && updated)
def emergencyPurchase (declared approved order vote : Bool) (months : Nat) :=
  declared && approved && order && vote && decide (months ≤ 6)
--@ 19993 19994 11845 11844 | 任意十二个月内紧急状态经必要认定、所需计划更新及获准可超六个月，城市实际紧急购水另受累计六个月约束 | 当期有效书面宣告已延长且影响该系统，市议会表决与部门令齐备，非口头短期
theorem emergencyDuration (months : Nat) (h : 6 < months) :
    extendedEmergency months true true = true ∧
    emergencyPurchase true true true true months = false := by
  simp [extendedEmergency,emergencyPurchase,h]

def emergencyOrders (declared federalConflict inside : Bool) :=
  (declared && !federalConflict, declared && !federalConflict && inside)
--@ 19995 11844 | 供水紧急令可跨区域确定分配优先，命拒一切新申请限紧急区域，两者均受联邦冲突限制 | 第二项仅列明特定授权，未推自动拒绝
theorem ordersOutside : emergencyOrders true false false = (true,false) ∧
    emergencyOrders true true true = (false,false) ∧ emergencyOrders true false true = (true,true) := by decide

def droughtRule (level days hour : Nat) (garden permitted : Bool) :=
  if level = 1 then (decide (days ≤ 1 ∧ (hour < 9 ∨ 17 < hour)) || (garden && permitted))
  else if level = 2 then garden && permitted else false
--@ 11813 | 非必要户外用水一级限每周一天且避开9至17时，特定花园例外一级二级得许，三四级全禁 | 已施加条件的通常注册取水，整时刻，例外含器具及另获准，排其他分项
theorem outdoorRestrictions :
    droughtRule 1 1 9 false false = false ∧ droughtRule 1 1 18 false false = true ∧
    droughtRule 2 2 12 true true = true ∧ droughtRule 3 2 12 true true = false := by decide

def aggregateNeed (pointA pointB approved : Nat) := pointA + pointB - approved
def above (total days : Nat) : Prop := 9000000 ≤ total ∧ 100000 * days < total
--@ 20001 11809 11810 11811 11838 | 同人同源两个既有取水点合计扣除书面认可非消耗量后，连续三个月总量至少九百万且日均严格超十万才过线 | 取原文定义的日均与总量双门，固定无外源转入、已通知且无另令，不据此替代实务口径
theorem thresholdConjunction (total days : Nat) (duration : 90 ≤ days) :
    above total days ↔ 100000*days < total := by
  unfold above
  omega

--@ 20001 20002 11810 11809 | 90日两点分别未过线但合计超线一加仑，扣获准非消耗一加仑后恰触线不属严格超出 | 其余期间均未超，历史既有登记门槛，未推等值当然豁免
theorem sharedSource :
    ¬above 4500001 90 ∧ ¬above 4500000 90 ∧ above (aggregateNeed 4500001 4500000 0) 90 ∧
    ¬above (aggregateNeed 4500001 4500000 1) 90 := by
  unfold above aggregateNeed
  decide

def originalRegistration (daily date : Nat) :=
  (decide (100000 < daily ∧ date ≤ 19880101),
   decide (10000 < daily ∧ daily < 100000 ∧ date ≤ 19910701))
--@ 20002 11810 20001 | 既有强制登记与历史自愿登记上限严格分开，恰十万两路径均不触发，自愿一万也不触发 | 固定未调低水源阈值及法定等效日均，不将未触发当作现行一般豁免
theorem oldRegistration :
    originalRegistration 100000 19880101 = (false,false) ∧
    originalRegistration 100001 19880101 = (true,false) ∧
    originalRegistration 10001 19910701 = (false,true) ∧
    originalRegistration 10000 19910701 = (false,false) := by decide

def registrationFile (seasonal documented estimated guidelines conservation : Bool) :=
  (!seasonal || documented) && (!estimated || guidelines) && conservation
def renewRegistration (lead : Nat) (file annual : Bool) :=
  file && annual && decide (6 ≤ lead)
--@ 20003 11812 11816 11817 | 明显季节模式须说明、估算须依指南，提前六个月收续期申请仍须合格及时年报等 | 固定其他要求满足，六个月取至少解释，未判终止为必然
theorem renewalFile :
    renewRegistration 6 (registrationFile true false true true true) true = false ∧
    renewRegistration 6 (registrationFile true true true true true) false = false ∧
    renewRegistration 6 (registrationFile false false true true true) true = true := by decide

def cranberryTransfer (continued actual stable : Bool) (days : Nat) :=
  (continued || actual) && stable && decide (30 ≤ days)
def modifyBog (cranberry appropriate fee : Bool) := cranberry && appropriate && fee
--@ 11814 11815 | 蔓越莓最佳实践条件可按申请修改，研究验证水量改他用须实际用量另核，转让提前30日 | 固定合格申请表、协议及受让承诺，不假设实际量核实足以排除重大变化
theorem cranberryChange :
    modifyBog true true true = true ∧ cranberryTransfer false false true 30 = false ∧
    cranberryTransfer true false true 29 = false ∧ cranberryTransfer true false true 30 = true := by decide

def presumption (certified contrary : Bool) (hundredthAcre : Nat) :=
  !contrary && decide (hundredthAcre ≤ if certified then 930 else 466)
def mustObtain (over building planned exempt : Bool) :=
  over && (building || planned) && !exempt
--@ 20004 11820 | 许可制度生效后预需超线的新建项目开工前亦须取证；蔓越莓未登记超额面积4.67英亩的低量推定取决于认证及相反认定 | 两独立步骤，未获推定不推出实际超量，固定单水源
theorem projectDemand :
    mustObtain true true false false = true ∧ mustObtain true true false true = false ∧
    presumption false false 467 = false ∧ presumption true false 467 = true ∧
    presumption true true 467 = false := by decide

def plannedVolume (a b registered approved : Nat) := a+b-registered-approved
def permitWindow (months : Nat) (resolved : Bool) :=
  decide (12 ≤ months ∧ months ≤ 14) && !resolved
--@ 11822 11821 11832 19989 | 同源多点一申请扣登记与认定非消耗量。每证不超20年，届期前12至14月续请仍待决定可延续；水源另改届期须提前六月通知 | 各时钟独立，固定申请完整及时、无拒绝及临时新证，延续不当作另发20年证
theorem permitExpiry :
    plannedVolume 120 100 40 20 = 160 ∧ permitWindow 12 false = true ∧
    permitWindow 14 false = true ∧ permitWindow 15 false = false ∧ permitWindow 13 true = false := by decide

def expirationChange (permitYears noticeMonths : Nat) :=
  decide (permitYears ≤ 20 ∧ 6 ≤ noticeMonths)
--@ 11821 11832 19989 | 拟调整水源到期日的六个月通知不能使单张新证覆盖超过二十年 | 不外推特殊法令自动延展
theorem separateTerms : expirationChange 21 6 = false ∧ expirationChange 20 5 = false ∧
    expirationChange 20 6 = true := by decide

def priorVariation (groundwater : Bool) (increment deviation : Nat) :=
  if groundwater then decide (increment ≤ deviation) else decide (2*increment ≤ 5*deviation)
--@ 11839 20002 | 历史正常变动认可地下水一个标准差与多来源地表水各2.5倍上限分开 | 固定初次申请窗口，地表水另有总量上限且已满足，只检单源
theorem variationBounds :
    priorVariation true 5 2 = false ∧ priorVariation false 5 2 = true ∧ priorVariation false 6 2 = false := by decide

def advisorySeats (ordinary : Nat) := decide (11 ≤ ordinary)
--@ 20000 | 初任期限分组2、3、3、3合计恰达至少十一人，不推后续只有十一人 | 本章取水管理咨询委员会，非21A水资源委员会
theorem managementAdvisors : advisorySeats (2+3+3+3) = true ∧ advisorySeats 12 = true ∧
    advisorySeats 10 = false := by decide

def localCertificate (sincePublication : Nat) (consistent opposed : Bool) :=
  decide (30 ≤ sincePublication) && consistent && !opposed
def environmentalEvidence (noReport below finalAdequate : Bool) :=
  noReport || below || finalAdequate
def completeFile (info mepa notice municipal basin fee : Bool) :=
  info && mepa && notice && municipal && basin && fee
def dueOrdinary (recommended adequate : Bool) := recommended || adequate
--@ 20006 19988 11827 11828 11829 | 撤水许可本地证明最早公告30日后且无反对，环评三择一完成仍另核全部资料；地方迟延建议不阻有充分依据者裁定 | 新申请，固定其余公示回覆等均已完成，证明与一般建议分开
theorem applicationTriggers :
    localCertificate 30 true false = true ∧ localCertificate 29 true false = false ∧
    localCertificate 30 true true = false ∧
    completeFile true (environmentalEvidence true false false) true true true true = true ∧
    completeFile true (environmentalEvidence false true false) true true true false = false ∧
    dueOrdinary false true = true := by decide

def statutoryLate (certified requiresReport : Bool) (fromCertificate fromCompliance : Nat) :=
  if certified && !requiresReport then decide (30 < fromCertificate)
  else decide (90 < fromCompliance)
def regulatoryLate (fromComplete : Nat) := decide (90 < fromComplete)
--@ 20006 11831 | 同日提交合格地方证明、环评已足且被认定完整，无EIR要求与展期时，两种终局逾期测试只在第31至90日不同 | §9逾期视准，36.27仅规定裁定时钟；未把规章沉默等同拒绝或排除法定效果
theorem permitTimingDifference (day : Nat) :
    statutoryLate true false day day ≠ regulatoryLate day ↔ 30 < day ∧ day ≤ 90 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [statutoryLate,regulatoryLate]
  omega

def publicitySequence (draft noticeLag decision : Nat) : Prop :=
  draft ≤ 30 ∧ draft + noticeLag + 30 ≤ decision
--@ 20006 11831 | 若决定须待草案公告后完整30日评论，且起算重合，法定30日分支能同时满足仅当当日出稿及公告且第30日决定 | 显式建模程序假设，端点可同日，未声称法规明定不得更早决定
theorem compressedWindow (draft lag decision : Nat)
    (sequenceOK : publicitySequence draft lag decision)
    (onTime : statutoryLate true false decision decision = false) :
    draft = 0 ∧ lag = 0 ∧ decision = 30 := by
  unfold publicitySequence at sequenceOK
  simp [statutoryLate] at onTime
  omega

--@ 20006 11831 | 当日完整申请次日草案兼公告，第31日结束评论，法定快线已过而一般规章时限未过，要求EIR则对应慢线 | 假设至该日仍未裁，额外时间未获准，不断言真实个案批准
theorem draftExample :
    publicitySequence 1 0 31 ∧ statutoryLate true false 31 31 = true ∧
    regulatoryLate 31 = false ∧ statutoryLate true true 31 31 = false := by
  unfold publicitySequence
  decide

def extensions (outside mepa comment basin diligent : Bool) :=
  (outside && (mepa || comment || basin),diligent)
--@ 11829 | 非申请人可控环评、评论或跨流域程序未完须延完整申请期限，已尽力仍难补件为可延 | 各项含主管认定，非终局裁定延期
theorem completionExtensions :
    extensions true false true false false = (true,false) ∧
    extensions false false false false true = (false,true) := by decide

def safeBudget (basin remaining firm : Nat) := 55*basin + 100*min remaining firm
def mustDeny (combined budget : Nat) (conflict : Bool) :=
  decide (budget < 100*combined) || conflict
--@ 11818 11830 11834 19989 | 安全产量按旱期流域55%加不超过稳定产量的库存，现有已许拟取合计超出或另有冲突必须拒 | 统一量纲乘百消小数、库存已扣所需量，未超不推应许
theorem safeYield :
    safeBudget 100 50 20 = 7500 ∧ mustDeny 75 (safeBudget 100 50 20) false = false ∧
    mustDeny 76 (safeBudget 100 50 20) false = true ∧ mustDeny 75 (safeBudget 100 50 20) true = true := by decide

def tier (extra surface special bio ground season : Bool) :=
  if !extra then 1 else if surface || special then 2 else if bio || ground || season then 3 else 2
def refined (accepted oldClass modified : Bool) := if accepted then modified else oldClass
--@ 11819 11823 11824 11826 | 2000至2004年基准资料修正若改变生物期分类判断可使一般地下水超基线二级变三级，特定地下水驱动区另列 | 以经批准修正与真实类别改变作输入，不重建水文表；二三级可另加累计影响要求
theorem withdrawalTier :
    tier true false false false (refined false false true) false = 2 ∧
    tier true false false false (refined true false true) false = 3 ∧
    tier true false true false true true = 2 ∧ tier true true false true true true = 2 := by decide

def planningPower (kind : Nat) (consulted : Bool) :=
  consulted && decide (kind = 2 ∨ kind = 3)
--@ 11823 11826 | 额外或替代性累计影响要求可在二三级且经协商施加，二变三不改变此权限 | 仅§36.22(2)而非一般计划义务
theorem samePlanningPower (a b : Bool) :
    planningPower (tier true false false false a false) b = b := by
  cases a <;> cases b <;> decide

def applicationVolume (need source eachRate length : Bool) (term remaining : Nat) :=
  need && source && eachRate && length && decide (term ≤ remaining)
--@ 20005 11825 11821 | 申请须含用水需要、来源、各点速率与期限，不能越过水源下一届满日，Hudson第三次2048年8月31日后按20年重设 | 例取该次到期时下一轮整年数，不编录展期表
theorem nextExpiration :
    applicationVolume true true true true 21 20 = false ∧
    applicationVolume true true false true 20 20 = false ∧
    applicationVolume true true true true 20 20 = true := by decide

def permitTransfer (lead : Nat) (complies significant modify written : Bool) :=
  (decide (30 ≤ lead) && complies && !significant && !modify && written,modify)
def applicantNotice (newPoint rateUp : Bool) := newPoint || rateUp
--@ 11836 11833 11827 | 单纯转证提前30日、无重大变化且书面授权；须改证时转改证申请，增点或提高单点速率由申请人公告 | 费用及协议另足，无书面反向认定，未推其他改证不需部门公告
theorem transferAmend :
    permitTransfer 30 true false false true = (true,false) ∧
    permitTransfer 30 true false true true = (false,true) ∧
    applicantNotice true false = true ∧ applicantNotice false true = true := by decide

def contested (aggrieved intervened changed concurrent : Bool) (received : Nat) :=
  (aggrieved || intervened) && changed && concurrent && decide (received ≤ 21)
--@ 11840 | 改证听证限被改条件，适格不利者或准许介入者21日内部门收讫且同时向地方官送副本 | 收讫起算于收到决定，认证邮寄或手递，另履行其他送达
theorem amendmentAppeal :
    contested false true true true 21 = true ∧ contested true false false true 20 = false ∧
    contested true false true true 22 = false := by decide

def signedDossier (designated manager delegated : Bool) :=
  designated || (manager && delegated)
def feeControl (fee reasonable : Nat) (schedulePaid consistent : Bool) :=
  (decide (fee ≤ reasonable) && schedulePaid,consistent)
--@ 11841 11837 19996 19997 | 公司申请须指定高管或获授权经理签署，费用依表且不超合理成本份额，公共供水费率裁定不得与取水条件冲突 | 独立检查同一受管辖公司，合理成本份额为核定输入，未还原4.00费率
theorem utilityLicense :
    signedDossier false true false = false ∧ signedDossier false true true = true ∧
    feeControl 10 10 true false = (true,false) ∧ feeControl 11 10 true true = (false,true) := by decide

def mayInspect (reasonable identified purpose relevant : Bool) :=
  (reasonable && identified && purpose,reasonable && identified && purpose && relevant)
--@ 19991 11842 | 合理时间出示身份及检查目的触发取水入场配合，查账另看监管相关性 | 限法定代理与所管财产
theorem withdrawalAccess :
    mayInspect true true true false = (true,false) ∧ mayInspect true false true true = (false,false) := by decide

def wells (annual siteNeeded site : Bool) (elapsed : Nat) :=
  (annual && (!siteNeeded || site), decide (30 < elapsed))
def enforcement (breach necessary : Bool) := breach && necessary
--@ 19999 19992 11846 | 年度井业认证不排私人井地方场址许可，完井30日内未报可涉必要执行令及认证处分 | 假设报告未交，第二项仅超时；不把裁量命令写作自动撤证
theorem driller :
    wells true true false 30 = (false,false) ∧
    wells true false false 31 = (true,true) ∧ enforcement (wells true false false 31).2 true = true := by decide

def landfill (contamination imminent investigation : Bool) (request cost : Nat) :=
  (contamination && decide (request ≤ cost),(contamination || imminent) && decide (request ≤ cost),
    investigation && decide (request ≤ cost))
--@ 20008 20009 20010 | 渗滤液仅有迫近威胁时，公共机构清理已污染饮水分支不触发，围控与法定调查可另获全额内援助 | 固定合格设施、适格水源和法定评估用途，三种独立可资助分支，非实付
theorem landfillFunds :
    landfill false true true 100 100 = (false,true,true) ∧
    landfill true false true 101 100 = (false,false,false) := by decide

def scrubber (installed alternative recognized : Bool) :=
  installed || (alternative && recognized)
def disposalPenalty (violation : Bool) (days : Nat) :=
  if violation then 25000 * days else 0
--@ 20011 20028 | 回收及焚烧设施可用部门认定同等以上替代保护；仅违反本项时按每日独立民事上限 | 固定适用时点与单项持续违反，不推刑民叠加
theorem incinerator :
    disposalPenalty (!(scrubber false true true)) 3 = 0 ∧
    disposalPenalty (!(scrubber false true false)) 3 = 75000 := by decide

def imerc (preempt direct required change revised : Bool) (releaseDays : Nat) :=
  preempt || (decide (releaseDays ≤ 30) && (!required || direct) && (!change || revised))
def coordinated (participates consult : Bool) := participates && consult
--@ 20012 20013 20017 | 协调参与IMERC与豁免前跨州咨询分开，合规表式30日内报告仍受额外直报要求；联邦优先限通知 | 固定IMERC表式已经书面提交，不把豁免申请误作获免
theorem mercuryReports :
    imerc false false true false false 30 = false ∧ imerc false true true true true 30 = true ∧
    imerc true false true true false 31 = true ∧ coordinated true false = false := by decide

def vehicleMercury (built : Nat) (available abs airbag : Bool) :=
  (decide (20070101 ≤ built),available && !(abs || airbag))
--@ 20014 | 含汞开关新车禁售依制造日起，流通车辆更换非汞要求另排无市售替代、ABS或气囊部件 | 两列为售车禁令与坏件替换要求，非新装许可
theorem switches :
    vehicleMercury 20061231 true false false = (false,true) ∧
    vehicleMercury 20070101 true true false = (true,false) ∧
    vehicleMercury 20070101 false false false = (true,false) := by decide

def relayException (date : Nat) (alternative industrial integrated federal refurbished : Bool) :=
  federal || refurbished || (decide (date < 20090501) && !alternative && (industrial || integrated))
def departmentException (benefit feasible comparable collection : Bool) (days years : Nat) :=
  benefit && !feasible && !comparable && collection && decide (days ≤ 90 ∧ years ≤ 3)
--@ 20016 20017 | 大件在2009年5月1日前在用且无替代，制造业或不可分集成任一可例外；另申请须四项、审查表限90日初期三年 | date为在用日，翻修特项含原制造时间，四项满足不等于已行使裁量
theorem relayRoutes :
    relayException 20090430 false false true false false = true ∧
    relayException 20090501 false true true false false = false ∧
    departmentException true false false true 90 3 = true ∧
    departmentException true false true true 90 3 = false := by decide

def antiqueBarometer (made : Nat) :=
  let old := decide (made < 1955)
  (!old,!old,!old,old)
--@ 20015 20021 20023 | 含汞古董气压计1955年前销售禁令、回收计划和一般标签均排除，但出售时仍需五项书面告知 | 假设无其他豁免，输出分别为禁令、计划及一般标签适用、古董告知，后段按特别义务解释
theorem antiqueNotice :
    antiqueBarometer 1954 = (false,false,false,true) ∧
    antiqueBarometer 1955 = (true,true,true,false) := by decide

def schoolPurchase (laboratory meter adequate lamp : Bool) :=
  !lamp && !(laboratory && meter && !adequate)
def procurement (feasible worse excluded : Bool) := feasible && !worse && !excluded
--@ 20018 20025 | 中小学实验室无充分非汞替代时测量器具可脱离采购禁令，州采购偏好另看经济可行及整体环境代价 | 两采购主体各自适格，排灯具及法定医疗特项
theorem schoolLab :
    schoolPurchase true true false false = false ∧ schoolPurchase false true false false = true ∧
    procurement true true false = false ∧ procurement true false false = true := by decide

def healthFacility (ppb : Nat) (written fda knowing proper : Bool) :=
  (written && decide (1 < ppb), !fda && knowing && !proper)
--@ 20019 20020 | 医疗机构书面请求下配方产品超过十亿分之一触发披露；FDA汞要求管辖的特定产品仅在处置条有豁免 | 假设产品在院使用，第二项限知情且不合法定路径，FDA项限化妆品或药品
theorem disclosureAndDisposal :
    healthFacility 1 true false true false = (false,true) ∧
    healthFacility 2 true true true false = (true,false) := by decide

def compostRules (generalNeeded yard agriculture : Bool) :=
  (generalNeeded, yard && agriculture)
--@ 20026 20027 | 本章一般必要规章条款与两部门庭院废物和农业堆肥项目各自制规要求分列 | 两法定项目已启动，第一项仅其他实施必要性
theorem compostPrograms :
    compostRules false true true = (false,true) ∧ compostRules true false true = (true,false) := by decide

def reportPlan (listed : Bool) (qty threshold : Nat) (firstEven : Bool) :=
  (listed && decide (threshold ≤ qty),listed && decide (threshold ≤ qty) && firstEven)
def alternate (initial : Bool) (updates : Nat) (training : Bool) :=
  initial && decide (2 ≤ updates) && training
--@ 20030 20031 20032 | 大量使用者达适用量相等即年报，后续首个须报偶数年启动计划，选资源替代计划须一次合格计划及两次更新、签证者另修课程 | 固定无豁免、1994后、具资质签证者及选择年度，不免次年回到更新要求
theorem reportingSequence :
    reportPlan true 100 100 false = (true,false) ∧ reportPlan true 100 100 true = (true,true) ∧
    alternate true 1 true = false ∧ alternate true 2 false = false ∧ alternate true 2 true = true := by decide

def planner (program exam : Bool) (experienceMonths : Nat) (employer : Bool) :=
  (program && exam) || (decide (24 ≤ experienceMonths) && employer)
--@ 20032 20048 | 依法开发计划课与统一考试须合取；仅凭两年工作经验可循雇主设施限定路径 | 认可课程、机构培训与其他要求均适格，仅问活动范围
theorem employeePlanner (program exam : Bool) :
    planner program exam 24 true ≠ planner program exam 24 false ↔
      program = false ∨ exam = false := by decide +revert

def historicalGoal (byproduct1987 byproduct1997 : Nat) :=
  decide (2*byproduct1997 ≤ byproduct1987)
--@ 20033 20040 | 1987至1997全州非产品产出减半目标须按处理前副产品计，后端处理减少不能直接替换 | 全州正基期、固定可比计量，仅政策目标无个体达标责任
theorem byproductGoal :
    historicalGoal 100 51 = false ∧ historicalGoal 100 (51-2) = true ∧ historicalGoal 100 50 = true := by decide

def prioritySegment (delay age : Nat) (designated : Bool) :=
  designated && decide (delay ≤ 4 ∧ age < 5)
def performance (priority : Bool) (below count years : Nat) (massNorm : Bool) :=
  priority && (decide (count < 2*below) || massNorm) && decide (years ≤ 3)
--@ 20034 20035 | 高危指定四年内依法划定，未续满五年优先期届满。全段标准须较外部落后过半或满足州基准分支，合规期至多三年 | 固定获授权所需其他条件，州基准数量不作多数假设，经济可行另核
theorem standardWindow :
    performance (prioritySegment 4 4 true) 5 10 3 true = true ∧
    performance (prioritySegment 4 5 true) 6 10 3 false = false ∧
    performance true 5 10 3 false = false ∧ performance true 6 10 4 false = false := by decide

def planOrder (breach harm repeatBreach : Bool) := breach && (harm || repeatBreach)
def firstAssistance (referred first reporting : Bool) := referred || first || reporting
--@ 20036 20049 20043 | 排放标准违反且有重大危害或前违任一即可命计划，部门转介后优先技术协助，总检察长依请求可另求禁令 | 固定违反同时属本章，权限非自动并罚
theorem futureRisk :
    planOrder true false true = true ∧ planOrder true true false = true ∧
    planOrder true false false = false ∧ firstAssistance true false false = true ∧
    (let requested := true; (planOrder true true false && requested) = true) := by decide

def waiverReview (again : Bool) (days months : Nat) :=
  decide (days ≤ (if again then 60 else 120) ∧ months ≤ 24)
def waiverCure (applicationGood effortGood : Bool) (days : Nat) :=
  if applicationGood && effortGood then decide (60 < days) else decide (21 < days)
--@ 20037 | 暂缓首次申请120日、拒后再请或延长60日，授期至多两年；同为第22日，失信终止与善意努力但失效的宽限不同 | 固定法定认定及相应终止停撤，不延缓消除不合理风险
theorem waiverCureClock (days : Nat) :
    waiverCure false true days ≠ waiverCure true true days ↔ 21 < days ∧ days ≤ 60 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [waiverCure]
  omega

--@ 20037 | 比较同一申请处理时间、初请及再次申请时限 | 固定未申请超两年期间
theorem waiverRenewal : waiverReview false 120 24 = true ∧ waiverReview true 61 24 = false ∧
    waiverReview true 60 24 = true := by decide

def petitionToxics (nearby : Nat) (planRequired : Bool) := decide (10 ≤ nearby) && planRequired
def residentsAction (residents days : Nat) (notice owner pursued : Bool) :=
  decide (10 ≤ residents ∧ 60 ≤ days) && notice && !(owner && pursued)
def officialAction (residents days : Nat) (notice compulsory : Bool) :=
  decide (10 ≤ residents ∧ 60 ≤ days) && notice && compulsory
--@ 20038 | 十英里内十人可请审计划，十名本州居民起诉无相同距离要求，主管勤勉执行对业主经营者之诉另有限制 | 用户为设施所有者，双送及同项执行均已核；公务员被告限非裁量不作为
theorem residentRights :
    petitionToxics 9 true = false ∧ residentsAction 10 60 true true false = true ∧
    petitionToxics 10 true = true ∧ residentsAction 10 60 true true true = false ∧
    officialAction 10 59 true true = false ∧ officialAction 10 60 true false = false := by decide

def employeeProtection (employee exercised causal dismissed hiring other waived : Bool) :=
  let wrong := employee && exercised && causal && (dismissed || hiring || other)
  (wrong, wrong && !waived)
--@ 20038 20044 | 使用者雇员兼居民行使有效请审权，因之被解雇、拒聘或其他歧视各自受保护；加上可放弃条件会漏案 | 请审达门槛为上游输入，固定受保护权利与因果，不从时间先后推报复
theorem waiverError (dismiss hire other waiver : Bool) :
    (employeeProtection true (petitionToxics 10 true) true dismiss hire other waiver).1 ≠
    (employeeProtection true (petitionToxics 10 true) true dismiss hire other waiver).2 ↔
    (dismiss = true ∨ hire = true ∨ other = true) ∧ waiver = true := by decide +revert

def employmentRemedy (finding wages employment fees : Bool) :=
  !finding || (wages && employment && fees)
--@ 20044 | 认定雇主违反后补薪、适当职位及法院确定合理律师费为累积要求，不以任选一项代替 | 雇员已发生三项相应损失和费用，其他救济裁量未计
theorem employmentRemedies :
    employmentRemedy true true true false = false ∧ employmentRemedy true true false true = false ∧
    employmentRemedy true false true true = false ∧ employmentRemedy true true true true = true := by decide

def hardship (workers filing : Nat) (severe goodCause : Bool) :=
  decide (workers < 100 ∧ filing ≤ 701) && severe && goodCause
--@ 20039 | 折算雇员少于百人的严重困难使用者可在7月1日当日申请，正当理由触发减免或延期裁量 | 全时当量固定整数，月日合法，未及一般迟费解释
theorem fewerWorkers :
    hardship 99 701 true true = true ∧ hardship 100 701 true true = false ∧
    hardship 99 702 true true = false := by decide

def agencyCoordination (identified council coordinated : Bool) (initial target : Nat) :=
  (identified && council && decide (initial ≤ 19910101),
   coordinated && decide (target ≤ 19920101))
--@ 20045 20046 20050 | 部门识别报告义务、理事会1991初前识别并建议标准化及其他机关1992初前协调分两步 | 实际可行且已有建议，1991期限限理事会，未把尽力义务绝对化
theorem reportingStages :
    agencyCoordination true true false 19910101 19920101 = (true,false) ∧
    agencyCoordination true true true 19910102 19920101 = (false,true) := by decide

def cerclaSchedule (recommendation action : Nat) :=
  decide (recommendation ≤ 20070801 ∧ action ≤ 20080801)
--@ 20051 | CERCLA保留清单研究所及委员会建议与理事会决定分别截至2007、2008年8月1日 | 仅历史过渡，不判当下单一物质是否在列
theorem listReview : cerclaSchedule 20070801 20080801 = true ∧
    cerclaSchedule 20070802 20080801 = false := by decide

def fuelFee (farm noncommercial government : Bool) (gallons : Nat) :=
  !government && !(farm && noncommercial && decide (gallons ≤ 1100))
def recordsOK (kept : Nat) (accessible : Bool) :=
  decide (4 ≤ kept) && accessible
--@ 20053 20059 20064 | 直接供车船的非商业农业罐1100加仑整排除，超一加仑普通交付费可适用；提单发票自备制留四年且准查 | 适格地下设施，固定非住宅且无其他豁免，费率调整与分摊未计
theorem deliveryRecords :
    fuelFee true true false 1100 = false ∧ fuelFee true true false 1101 = true ∧
    fuelFee false false true 1101 = false ∧ recordsOK 4 true = true ∧ recordsOK 4 false = false := by decide

def feePenalty (late : Bool) (days : Nat) :=
  (if late then 5 else 0) + (if 30 ≤ days then 5 else 0)
def statutoryPayments (penalty interest : Nat) := penalty + interest
--@ 20056 20058 | 在手费用迟缴先5%，至第30日前未缴再5%；部门汇缴罚金及利息归普通基金 | 只计前两档百分数，截至第30日未免除，例本金100且利息为独立输入
theorem remittance :
    statutoryPayments (feePenalty true 29) 2 = 7 ∧
    statutoryPayments (feePenalty true 30) 2 = 12 := by decide

def tankViolations (days : Nat) (separatePenalty : Nat) := 25000*days + separatePenalty
--@ 20057 20056 | 经营者持续违反的独立逐日民事上限不吸收已依法成立的另项迟缴罚款 | 假定两不同违法及另罚已定，不判同一行为累计
theorem tankCivil (days : Nat) :
    tankViolations days (feePenalty true 30) = 25000*days+10 := by rfl

def tankEligible (registered current installation incurred injury finalProof : Bool) :=
  registered && current && installation && incurred && (!injury || finalProof)
def tankPayment (eligible written approval majority forwarded : Bool) :=
  eligible && written && approval && majority && forwarded
--@ 20061 20066 20063 | 适格石油泄漏应对支出与第三人损害走不同判决门槛，均须书面请求批准、多数表决及书送税务专员 | 固定可用拨款、安装适用当时规范且合格，判决含因果和上诉终结
theorem fundClaimTypes :
    tankPayment (tankEligible true true true true false false) true true true true = true ∧
    tankPayment (tankEligible true true true true true false) true true true true = false ∧
    tankPayment (tankEligible true true true true true true) true true false true = false := by decide

def tankDeductible (sites : Nat) :=
  if sites ≥ 3 then 10000 else if sites = 2 then 7500 else 5000
def combinedTank (sites cleanup third : Nat) :=
  min 1500000 cleanup + min 1000000 third - tankDeductible sites
def recoup (negligent : Bool) (paid : Nat) := if negligent then paid else 0
--@ 20062 20061 | 同一合格罐两类费用各封顶150万与100万，合并扣除额按地点个数而非罐数分档 | 固定正地点数，先各封顶后合计扣一次的模型，核定支付顺序另审
theorem tankLimits :
    combinedTank 1 1600000 1100000 = 2495000 ∧ combinedTank 2 1600000 1100000 = 2492500 ∧
    combinedTank 3 1600000 1100000 = 2490000 := by decide

--@ 20054 20062 | 单项修复因他人过失所致，理事会应追实际已付净补偿而非未扣毛支出 | 固定仅发生一项低于分类上限的费用，已核准全额扣除后付款且全由同一他人过失
theorem netRecovery : recoup true (combinedTank 2 100000 0) = 92500 ∧
    recoup false (combinedTank 2 100000 0) = 0 := by decide

def tankReview (delayOnly fundsOnly : Bool) (days : Nat) :=
  !delayOnly && !fundsOnly && decide (days ≤ 30)
--@ 20060 20055 | 单纯报销延误不能免责或独立成诉，依§11针对正式决定30日内仍排仅因资金不足 | 起算决定日，限受不利业主经营者，未把非裁判程序当30A听证
theorem fundingReview :
    tankReview false false 30 = true ∧ tankReview false true 1 = false ∧
    tankReview true false 1 = false ∧ tankReview false false 31 = false := by decide

def responders (chiefTech firefighterTech : Nat) (reviewed adequate : Bool) :=
  (decide (chiefTech = 0 ∧ firefighterTech = 1),reviewed && adequate)
--@ 20068 20069 | 咨询委员会两消防首长代表不可兼技师、两消防员代表一名技师；规章减免另需征询及其他程序充分规制判断 | 固定四名委任，消防员席按指定一名，减免为可选
theorem responseBoard :
    responders 1 1 true true = (false,true) ∧ responders 0 1 true false = (true,false) := by decide

def mitigationResponse (request own declared controlled : Bool) :=
  (request || own,declared && controlled)
def fireDefense (unexpected unavoidable proofBoth : Bool) :=
  unexpected && unavoidable && proofBoth
--@ 20067 20070 20071 | 部门可依请求或自行调派，认定紧迫威胁解除后通知现场指挥；自然事件抗辩须不可预防且优势证明释放和响应成本同源 | 仅特定不可抗自然灾害，其他法定条件均已满足，调派不决定费用责任
theorem naturalEvent :
    mitigationResponse false true true true = (true,true) ∧
    fireDefense true false true = false ∧ fireDefense true true false = false ∧
    fireDefense true true true = true := by decide

def emergencyBill (bill internal judicialDays : Nat) :=
  (decide (bill ≤ 60),decide (internal ≤ 10),decide (judicialDays ≤ 30))
def secured (approved realRecorded landCourt : Bool) :=
  approved && (realRecorded || landCourt)
--@ 20071 20073 20074 | 确认责任人60日交明细、收通知10日内行政复核、复核决定日起30日内司法救济；债权另须批准并依法登记才生不动产留置 | 三个各自时钟，普通责任人地块，不判顺位
theorem emergencyReview :
    emergencyBill 60 10 31 = (true,true,false) ∧ emergencyBill 60 11 30 = (true,false,true) ∧
    secured true false true = true ∧ secured false true false = false := by decide

def dualSecrecy (request secret dep marshal : Bool) :=
  (request && secret && dep,request && secret && marshal)
--@ 20075 19954 | 同一资料分别在两机关依各章取得时，消防总监与环保专员的保密认定不可互相代入 | 排除其他披露义务和§21E执法等必要披露
theorem agencySecrets : dualSecrecy true true true false = (true,false) ∧
    dualSecrecy true true false true = (false,true) := by decide

def organizationalAudit (knowing reckless serious substantial repeatOffense : Bool) (loss : Nat) :=
  let mental := knowing || reckless
  let a := serious && mental
  let b := substantial && mental && decide (25000 < loss)
  (a || (b && repeatOffense),b && !repeatOffense && !a)
--@ 20077 20078 | 组织明知或鲁莽环境违反，致严重人伤须缓刑审计；风险损害严格超25000时初犯可、再犯须 | 已定罪，两列为强制及仅有裁量，固定单一分支，非过失罪
theorem auditThreshold :
    organizationalAudit true false true false false 0 = (true,false) ∧
    organizationalAudit false true false true false 25000 = (false,false) ∧
    organizationalAudit false true false true false 25001 = (false,true) ∧
    organizationalAudit false true false true true 25001 = (true,false) := by decide

def auditSubstitute (equivalent muchCheaper clearEvidence : Bool) :=
  equivalent && muchCheaper && clearEvidence
--@ 20078 | 环境审计替代措施须同效、显著低成本且具清楚令人信服证据，替代后仍应执行 | 仅(d)(4)且不存在其他不执行依据
theorem cheaperAlternative : auditSubstitute true true false = false ∧
    auditSubstitute true false true = false ∧ auditSubstitute true true true = true := by decide

def traffic (recommended proposed coastGuard : Bool) :=
  recommended || (proposed && coastGuard)
def trafficFallback (buzzards negotiatedBy2006 : Bool) := buzzards && !negotiatedBy2006
--@ 20080 20081 | Buzzards法定特别海域未能于2006年初谈成VTS须协商拟案，其他港湾的州建议还要海岸警卫队批准 | 固定法定水域，纯历史节点，未由特别海域反推全部纳入
theorem bayPlan :
    trafficFallback true false = true ∧ trafficFallback false false = false ∧
    traffic false true false = false ∧ traffic false true true = true := by decide

def maritimeText (passenger noDuty noFuture route hazard : Bool) :=
  (!(passenger && noDuty && noFuture),route && !hazard)
--@ 20082 20084 | 酒精文字例外限乘客且现无与将无任务，普通水域推荐航线文字例外为无指定或避即时危险确有必要 | 仅历史州法文字，两输出为酒精限制与航线限制，不主张可执行；排Buzzards特别路线
theorem textualVessel :
    maritimeText true true true true false = (false,true) ∧
    maritimeText true true false true true = (true,false) ∧ maritimeText false true true false false = (true,false) := by decide

def barge (cargo : Nat) (equipped doubleHulled selfPropelled : Bool) :=
  (decide (6000 ≤ cargo) && equipped && !doubleHulled, decide (6000 ≤ cargo) && !selfPropelled)
--@ 20080 20083 20085 | Buzzards在航驳船满6000桶，双壳排除§4(c)所述违规结论，不自动满足§6自航除外 | 第一项固定未达驳船配员标准，第二项仅2005年起法定护航文字，另受联邦优先与禁令沿革限制
theorem bargeExceptions :
    barge 6000 true true false = (false,true) ∧ barge 6000 true false false = (true,true) ∧
    barge 5999 true false false = (false,false) := by decide

def stateDispatch (cargo : Nat) (alone notice asked pilotWaiver tugWaiver : Bool) :=
  let threshold := decide (6000 ≤ cargo) && alone
  (threshold && notice && asked && !pilotWaiver,threshold && !tugWaiver)
--@ 20087 20088 | 州资助护航与引航不是同一触发。满6000桶无拖轮时州护航调派不取决于24小时通知，州引航还需同时请求，紧急豁免可分别处理 | 固定进入Buzzards且无其他拖轮，§8基金用途限授权范围，不推豁免免除泄漏责任
theorem pilotVsEscort :
    stateDispatch 6000 true false false false false = (false,true) ∧
    stateDispatch 6000 true true true false true = (true,false) ∧
    stateDispatch 6000 true true true false false = (true,true) := by decide

def spillFund (emergencyLoan tugDispatch authorized creditedElsewhere : Bool) :=
  ((emergencyLoan || tugDispatch) && authorized,!creditedElsewhere)
--@ 20087 | 防污基金支出限获准用途，应急贷或救援拖轮须符合(f)；指定响应来源已归他基金不得再计 | 收入仅(b)(2)，与支出独立
theorem preventionTrust :
    spillFund true false false false = (false,true) ∧ spillFund false true true true = (true,false) := by decide

def annualGHG (titleV stationary : Bool) (tons : Nat) :=
  (titleV && stationary, stationary && decide (5000 < tons))
--@ 20093 | 固定源温室气体年报的Title V烟囱分支与超过5000吨直接排放分支互不包含 | 正整数吨二氧化碳当量，两项分别按法定报告范围，不假设报告内容全同
theorem emissionRegistry :
    annualGHG true true 5000 = (true,false) ∧ annualGHG false true 5001 = (false,true) ∧
    annualGHG true true 5001 = (true,true) ∧ annualGHG false true 5000 = (false,false) := by decide

def grossEmissions (domestic imported lineLoss : Nat) := domestic+imported+lineLoss
def climateGoals (baseline level sinks : Nat) :=
  (decide (2*level ≤ baseline),decide (4*level ≤ baseline),
   decide (20*level ≤ 3*baseline ∧ level ≤ sinks))
--@ 20089 20094 20097 | 计进口电及输配损失后，2030至少减半、2040至少减四分之三，2050即使净零仍须相较1990至少减85% | 年份为约束下限，sinks 为假定有效等量抵消，毛排放不重复计入损耗，非实际年度清单
theorem climateMilestones :
    climateGoals 100 (grossEmissions 10 5 1) 16 = (true,true,false) ∧
    climateGoals 100 (grossEmissions 10 4 1) 15 = (true,true,true) ∧
    climateGoals 100 15 14 = (true,true,false) := by decide

def sectorPlan (a b overall : Nat) (covers timing : Bool) :=
  decide (a+b ≤ overall) && covers && timing
def retrospective (stateMet : Bool) (actual sublimit : Nat) :=
  !stateMet && decide (sublimit < actual)
--@ 20095 20098 | 制定时部门分限合计不得超总限且路线图逐部门列时序，事后全州达标则当年分限不作约束 | 合并为两组互斥部门，第二结果仅筛选未被但书消解的表面超分限
theorem statewideProviso :
    sectorPlan 30 20 50 true true = true ∧ sectorPlan 30 21 50 true true = false ∧
    retrospective (decide (31+19 ≤ 50)) 31 30 = false ∧
    retrospective (decide (31+20 ≤ 50)) 31 30 = true := by decide

def equityRules (fair lowModerate justice localImpacts prevent benefits : Bool) :=
  (fair && lowModerate && justice, localImpacts && prevent && benefits)
def committee (income localGov academic : Bool) := income && localGov && academic
--@ 20099 20100 20101 | 减排规章须兼顾中低收入与环境正义群体，采用市场机制前须考察社区累积影响与防增排，咨询席须含低收入代表 | 固定措施均可行及其他各席齐全，不把代表参与当成实体保护已足
theorem equityMechanism :
    committee true true true = true ∧ committee false true true = false ∧
    equityRules true true false true true true = (false,true) ∧
    equityRules true true true false true true = (true,false) := by decide

def resilience (years : Nat) (federalPlan assessed outreach : Bool) :=
  (decide (years ≤ 5) && federalPlan,assessed && outreach)
--@ 20089 20090 20091 | 五年综合州计划须含法定减灾计划，市镇脆弱性项目的社区评估与低收入、环境正义、城市群体宣传另核 | 两项目仅列必要构件，评估目录可纳入州计划但非替代
theorem climateReadiness :
    resilience 5 true true false = (true,false) ∧ resilience 6 true true true = (false,true) ∧
    resilience 5 false true true = (false,true) := by decide

def supplierLien (days years : Nat) (paid released : Bool) :=
  decide (30 ≤ days ∧ years < 10) && !(paid || released)
def facility (requirements compliant : Bool) := requirements && compliant
--@ 20092 | 零售商替代合规款通知即生债，首次通知后30日才生留置，十年期间自通知计 | 固定同一通知，已确定债务，未破产暂停、无判决清偿及其他失效，避十周年当日
theorem carbonLien :
    supplierLien 29 0 false false = false ∧ supplierLien 30 0 false false = true ∧
    supplierLien 40 0 false true = false ∧ supplierLien 4020 11 false false = false := by decide

--@ 20102 20099 | 新建扩建只有满足全部适用要求且合规才进入本章不阻却条款，减排规章保护要求另须核 | 固定适用规章已转化为具体条件，不能反推不合即必禁，安全可靠供电义务仍存
theorem facilityRule :
    facility true (equityRules true false true true true true).1 = false ∧
    facility true (equityRules true true true true true true).1 = true := by decide

def removal (permit government : Bool) (charged : Nat) :=
  permit && decide (charged ≤ 200) && (!government || decide (charged = 0))
--@ 20103 | 用过易燃液体的地下罐迁移须先许可，地方收费至多200，州及分支免收费未免许可 | 固定主管授权、地方条例有效，非§2后文定义
theorem relocation :
    removal true false 200 = true ∧ removal true false 201 = false ∧
    removal true true 1 = false ∧ removal false true 0 = false := by decide

def regulatedTank (under total : Nat) (basement allSides otherExcluded : Bool) :=
  decide (total ≤ 10*under) && !(basement && allSides) && !otherExcluded
def financialProof (corrective sudden nonsudden : Bool) := corrective && sudden && nonsudden
--@ 20104 20107 | 连管计地下容积正好一成进入定义，地下室地面以上全侧可见可及则排除；财务保证要求可覆盖突发和非突发 | 仅§§3至9，无其他排除，财务保证指获准制定内容，不推已经发布
theorem storageTest :
    regulatedTank 10 100 false true false = true ∧ regulatedTank 10 100 true true false = false ∧
    regulatedTank 9 100 false false false = false ∧ financialProof true true false = false := by decide

def tankAccess (safety requested reasonable : Bool) :=
  (safety && requested,safety && reasonable)
def orderTank (breach likely : Bool) := breach && likely
--@ 20106 20108 20109 | §4安全目的下业主依请供资料与合理时间入场权限相区分，出现违反可对可能促成者发记录命令 | 授权主体适格，请求和命令为不同路径，排另有研究等事由
theorem tankInvestigation :
    tankAccess true true false = (true,false) ∧ tankAccess true false true = (false,true) ∧
    orderTank true true = true ∧ orderTank false true = false := by decide

def tankConfidential (requested secret enforcement federal : Bool) (days : Nat) :=
  (requested && secret && !(enforcement || federal),decide (days ≤ 30))
--@ 20110 20111 | 主管认定商业秘密不排必要执法披露，决定日起三十日内专门调卷救济。市镇亦可请高院执行处罚 | 文件因实际违反所需，其他不公开法另核，区分两类诉权
theorem ownerRecords :
    tankConfidential true true true false 31 = (false,false) ∧
    tankConfidential true true false false 30 = (true,true) := by decide

def municipalPetition (violated town rebutted : Bool) :=
  (violated && town,violated && !rebutted)
--@ 20110 | 市镇申请高院执行与不可补救推定独立，提出合格反证推翻推定不消灭申请主体资格 | 固定违反已成立，未裁法院救济
theorem townStanding : municipalPetition true true true = (true,false) ∧
    municipalPetition true true false = (true,true) := by decide

def diver (day stateAccess closed : Bool) :=
  (day && stateAccess && !closed, closed)
def publicFill (necessary proper gainsGreater : Bool) :=
  necessary && proper && gainsGreater
--@ 28334 28340 | 潜水属依水用途，日间跨公共游憩地进入受保护但公众关闭时反转；配套州潮地填筑即使必要也须公益净正 | 固定州有潮地、固定路径、无§18特例，不从入水权推填筑权
theorem diverAccess :
    diver true true false = (true,false) ∧ diver true true true = (false,true) ∧
    diver false true false = (false,false) ∧ publicFill true true false = false ∧
    publicFill true true true = true := by decide

def riverProject (ct nonTidal west funded : Bool) :=
  (ct || nonTidal,ct || nonTidal || west,funded)
--@ 28329 28337 28338 | 非潮汐河岸一般监管、特列河段许可和既有公共防洪支出许可范围有别 | 指§10列名河流，Westfield限指定镇桥间，不计别的监管权，固定高水位下工程
theorem streamSpread :
    riverProject false false true false = (false,true,false) ∧
    riverProject false false false true = (false,false,true) ∧
    riverProject false true false true = (true,true,true) := by decide

def construction (legislative direct funded plans notice writing : Bool) :=
  legislative && (direct || funded) && !(plans && notice && writing)
--@ 28338 28351 | 议会授权的非列名溪流工程因已有合格公款支出而转引开工前三项，与直接列名同受书面批准约束 | direct为§20列举工程，funded为§12A水系及工作，书面通知与书面批准独立
theorem projectDelay (p n w : Bool) :
    construction true false true p n w = construction true true false p n w ∧
    (construction true false true p n w = false ↔ p = true ∧ n = true ∧ w = true) := by
  decide +revert

def actsPond (acres : Nat) (authority council change : Bool) :=
  decide (10 < acres) && (!authority || (change && !council))
def drawPond (acres : Nat) (emergency protectedUse notified approved : Bool) :=
  decide (10 < acres) && !emergency && !protectedUse && !(notified && approved)
--@ 28339 28348 28349 28370 | 自然恰十英亩不进大池条款，十一英亩出口改变水位须另核有效授权及总督会议批准，持证降水还须通知并获环保批准 | 首式无议会授权、authority仅一般部门许可；次式已有合法授权；农业等法定用途及紧急只免次关
theorem pondDraw :
    actsPond 10 false false true = false ∧ actsPond 11 false true true = true ∧
    actsPond 11 true false true = true ∧ actsPond 11 true true true = false ∧
    drawPond 11 false false true false = true ∧ drawPond 11 false false true true = false ∧
    drawPond 11 false true false false = false ∧ drawPond 11 true false false false = false := by decide

def pondHearing (citizens acres : Nat) (supply found : Bool) :=
  let need := decide (10 ≤ citizens ∧ 10 < acres) && !supply
  (need, need && found, need && !found)
--@ 28345 28370 | 十位州公民请求通路，面积十与十一分界，联合听证后有路请登记，无路须次年元旦前或当日呈报 | 固定合格必要性主张、调查作出肯定或否定认定，法定供水源排除
theorem lakeAccess :
    pondHearing 10 10 false true = (false,false,false) ∧
    pondHearing 9 11 false true = (false,false,false) ∧
    pondHearing 10 11 false true = (true,true,false) ∧
    pondHearing 10 11 false false = (true,false,true) ∧
    pondHearing 10 11 true true = (false,false,false) := by decide

def harborWork (noticeLead weeks : Nat) (bothPapers lawStructure laterLimit : Bool) :=
  (decide (30 ≤ noticeLead ∧ 3 ≤ weeks) && bothPapers, lawStructure && !laterLimit)
--@ 28369 28340 28343 | 港线听证首刊提前30天与连续三周两地要求并列，越既有线的法定结构例外不能仅凭旧许可突破后来内缩港线 | 第一项报刊条件，第二项旧证在§14及§17下的必要条件，排另行授权与海底线路
theorem innerHarbor :
    harborWork 29 3 true true false = (false,true) ∧
    harborWork 30 2 true true true = (false,false) ∧
    harborWork 30 3 true true true = (true,false) ∧
    harborWork 30 3 true false false = (true,false) := by decide

def wharf (years renew : Nat) (unreasonable cause historic competition : Bool) :=
  (decide (5 + renew < years), unreasonable && !cause && !historic && competition)
--@ 28341 28342 | 波士顿港可撤证未完成部分五年默认期限可按准许逐年展期，妨碍竞争的无因长期不用另触初证问题 | 整年末观察、无另定期限，historic为1912年7月28日前法定实用，不推自动没收
theorem portNonuse :
    wharf 6 1 true false false true = (false,true) ∧
    wharf 6 0 true true false true = (true,false) ∧
    wharf 6 1 true false true true = (false,false) := by decide

def displaced (dug paid alternate road : Bool) :=
  (dug || paid || alternate,!road,paid || !road)
--@ 28352 28353 28355 | 同港等量开挖可结排水补偿，公路桥地方授权仅免州地权补偿，实际收取的任一款归普通基金 | 固定州有地、非§6、应付地权金均实收，另选改善须获认可，第三项仅示有款入账
theorem stateRights :
    displaced true false false true = (true,false,false) ∧
    displaced false true false true = (true,false,true) ∧
    displaced false false true false = (true,true,true) ∧
    displaced false false false false = (false,true,true) := by decide

def oldEncroachment (pond : Bool) (date : Nat) :=
  decide (date < if pond then 18880509 else 18910430)
def nuisanceCeiling (requiresPermission authorized manner : Bool) (days : Nat) :=
  if requiresPermission && (!authorized || !manner) then 25000 * days else 0
--@ 28359 28354 | 池与康州河历史无权占用分别划线，若现仍构成须证妨害，三天民罚上限七万五 | 合法日期，截止日当天仅退出§28明文，不推追溯处罚或当然合法化
theorem oldObstruction :
    oldEncroachment true 18880508 = true ∧ oldEncroachment true 18880509 = false ∧
    oldEncroachment false 18910429 = true ∧ oldEncroachment false 18910430 = false ∧
    nuisanceCeiling true false false 3 = 75000 ∧ nuisanceCeiling true true false 3 = 75000 ∧
    nuisanceCeiling false false false 3 = 0 := by decide

def province (northwest townCharter deer wildlifeOK : Bool) :=
  (northwest,!northwest && !townCharter,northwest && deer && wildlifeOK)
--@ 28356 28357 28358 | 指定折线西北监督与东南排除相对，建镇法例外；辖内狩猎禁令仅鹿类且须合保护法 | 给定线外两侧，第二项限列明省地法不适用，第三项限本条制定禁令权限
theorem provinceHunt :
    province false false true true = (false,true,false) ∧
    province false true true true = (false,false,false) ∧
    province true false false true = (true,false,false) ∧
    province true false true true = (true,false,true) ∧
    province true false true false = (true,false,false) := by decide

def shoreProject (townAccepted liability approved privateShore : Bool) :=
  (!privateShore || (townAccepted && liability)) && approved
--@ 28360 28361 28336 | 镇内公共海滩改善与私产护岸均在地方协议列举范围，私产路径另需镇采纳和承担征收损害 | 固定主管批准、项目必要、款交州库且镇内支出，公共路径承担赔偿属可选
theorem privateCoast (a b : Bool) :
    shoreProject a b true false ≠ shoreProject a b true true ↔ a = false ∨ b = false := by
  decide +revert

def sandRemoval (received willful controls direct barrierSite : Bool) :=
  (received && willful && (controls || direct),direct && barrierSite)
--@ 28364 28365 | 已受书面禁止的故意放任者与实际挖除海岸防蚀屏障者可分别触发，直接行为也可双中 | 固定有效禁令指明同次挖除、controls指控制并许可，未推并罚
theorem sandNotice :
    sandRemoval true true true false true = (true,false) ∧
    sandRemoval false false false true true = (false,true) ∧
    sandRemoval true true false true true = (true,true) := by decide

def harborRepair (inStateHarbor protection improvement governor council : Bool) :=
  (inStateHarbor && (protection || improvement),governor && council)
--@ 28366 28371 | 州内港口保护改善可向国会申请拨款，合格护港合同另须总督及会议书面批准 | 第一项为申请范围，第二项为§31书面同意必要条件，域外例仅示本条范围外不推合同有效
theorem federalHarbor :
    harborRepair true true true true false = (true,false) ∧
    harborRepair true true true false true = (true,false) ∧
    harborRepair true true true true true = (true,true) ∧
    harborRepair false true true true true = (false,true) := by decide

def surveyRecord (funds court lost established hampden hampshire franklin : Bool) :=
  (funds && !(hampden && hampshire && franklin),court && lost && established)
--@ 28367 28368 | 已拨款的康州河测绘须分别认证存三县，不因土地法院另命恢复三角点而补齐缺件 | 第二项限合格法院命令所给许可，存件指已按辖区认证并备案
theorem surveyCopies :
    surveyRecord true true true true true false true = (true,true) ∧
    surveyRecord true false true true true true true = (false,false) ∧
    surveyRecord true true false true true false true = (true,false) ∧
    surveyRecord false true true true false false false = (false,true) := by decide

def abandonedBoat (eligible unattended obstruction storage : Bool) :=
  eligible && unattended && obstruction && !storage
def primaFacie (days : Nat) (consent storage : Bool) :=
  decide (90 < days) && !consent && !storage
--@ 28373 28374 | 未经同意系留超过九十天仅触初证，不等同无人合法看管并被认定妨碍等法定条件，法定修储排除 | 固定合格水域、非水上飞机，妨碍含其他合法使用，未判断故意
theorem evidenceBoat :
    primaFacie 90 false false = false ∧ primaFacie 91 false false = true ∧
    abandonedBoat true true false false = false ∧ abandonedBoat true true true false = true ∧
    primaFacie 91 false true = false ∧ abandonedBoat true true true true = false := by decide

def titleTime (event publication today : Nat) : Prop := max event publication + 90 < today
--@ 28376 28377 | 公告所述签收日起算与正式申请收到回执日起算，前准后不准仅在公告日早于回执到达且日期夹在两端之间 | 有签收和末次公告、各90日完整届满次日才计，未主张通知等同权利；非联邦专管、无认领及移走且余件全
theorem boatNoticeDelta (signed ret lastNotice today : Nat) (h : signed ≤ ret) :
    (titleTime signed lastNotice today ∧ ¬ titleTime ret lastNotice today) ↔
    lastNotice < ret ∧ max signed lastNotice + 90 < today ∧ today ≤ ret + 90 := by
  unfold titleTime
  omega

--@ 28376 28377 | 两种时钟在任意观察日都给出相同时间判断，当且仅当签收当日收到回执或末次公告不早于收到回执 | 仅比较时间门槛，签收方为船主，申请方为收执人，两日同一基准
theorem boatNoticeUnchanged (signed ret lastNotice : Nat) (h : signed ≤ ret) :
    (∀ today, titleTime signed lastNotice today ↔ titleTime ret lastNotice today) ↔
    signed = ret ∨ ret ≤ lastNotice := by
  unfold titleTime
  constructor
  · intro all
    specialize all (ret + 90)
    omega
  · intro h' t
    omega

--@ 28376 28377 | 第0天签收，第35天末刊，回执迟至第40天才收到，第126天通知测试通过，正式时间测试尚待，第131天两者都过 | 迟到回执是假定，已满足无回复30日后三次连续刊登和其余通知，不预测实务
theorem boatExample :
    titleTime 0 35 126 ∧ ¬ titleTime 40 35 126 ∧ titleTime 40 35 131 ∧
    titleTime 0 35 131 ∧ ¬ titleTime 40 35 130 := by
  unfold titleTime
  decide

def claimantPriority (federalOnly emergency jeopardy lien firstFiled : Bool) :=
  let ordinary := !federalOnly && !(emergency && jeopardy)
  (ordinary && lien,ordinary && !lien && firstFiled)
--@ 28376 | 多申请人场景，紧急且程序将危及安全等才禁止优先，联邦专管排除；非紧急时留置权优先于先申请的政府 | 限一名有效海事留置权人和一名列举政府，无同顺位拍卖，输出仅优先
theorem vesselPriority :
    claimantPriority false true false true true = (true,false) ∧
    claimantPriority false true true true true = (false,false) ∧
    claimantPriority true false false false true = (false,false) ∧
    claimantPriority false false false false true = (false,true) := by decide

def titleCosts (certified paid known : Bool) :=
  let issue := certified && paid
  (issue,issue && known,issue && !known)
def insured (control proceeds : Bool) := !control && !proceeds
--@ 28378 28379 28384 | 认证及清税费后应发权证，假定收到后清除费用随原主能否识别切换；赔付保险人单凭保险获保护须无控制且未收出售款 | 其他法无例外，控制含所有行为，失去保护不自动担责，转移费另由申请人负
theorem vesselCosts :
    titleCosts true false true = (false,false,false) ∧
    titleCosts true true true = (true,true,false) ∧ titleCosts true true false = (true,false,true) ∧
    insured false false = true ∧ insured true false = false ∧ insured false true = false := by decide

def quietClaim (abandoned nowObstruct other : Bool) (days : Nat) :=
  abandoned && !nowObstruct && !other && decide (60 < days)
--@ 28373 28380 | 若定义所需妨碍认定和现时妨碍完全等同，六十日无人申请的无妨碍分支不可达 | 条件化检验，§38明留语境例外，非真实空条；假设同一船和时点
theorem obstructionReading (v u o s other : Bool) (days : Nat) :
    quietClaim (abandonedBoat v u o s) o other days = false := by
  cases o <;> simp [quietClaim,abandonedBoat]

--@ 28373 28380 | 区分先前认定与现时事实可使无妨碍分支可达，知悉后完整六十日内他人未启动才开放部门申请 | 固定潮水域、不构成将来风险、不认定当然继续具废弃属性，仅列语境解释
theorem separateObstruction :
    quietClaim (abandonedBoat true true true false) false false 60 = false ∧
    quietClaim (abandonedBoat true true true false) false false 61 = true ∧
    quietClaim (abandonedBoat true true true false) false true 61 = false := by decide

def scrap (prior losesFloat : Bool) (fine : Nat) :=
  !prior && losesFloat && decide (5 ≤ fine ∧ fine ≤ 500)
def expense (consent bond overdue demand unpaid : Bool) :=
  (consent && bond,overdue,overdue && demand && unpaid)
--@ 28386 28387 28388 28389 | 港内无证拆解致普通注意仍不能浮，衡平罚金五至五百；持证工程须预交同意书和保函，逾展期代完工费用追偿另需催而未偿 | 两案分列，限所有人，持证案已代为完工并实际支款，未处理单纯搁浅
theorem scrapBond :
    scrap false true 5 = true ∧ scrap false true 500 = true ∧ scrap false true 501 = false ∧
    scrap true true 5 = false ∧ expense true false false false false = (false,false,false) ∧
    expense true true true false true = (true,true,false) ∧
    expense true true true true true = (true,true,true) := by decide

def salvage (foreignCo protectedRight current bond : Bool) :=
  foreignCo && !protectedRight && !(current && bond)
--@ 28394 28395 | 外州企业打捞许可一年与担保并列，联邦权利发生抵触时不能据此损害该权利 | 限州内可航水域经营，protectedRight指具体抵触范围，不推一切联邦持证者全面豁免
theorem salvageRights (cert bond : Bool) :
    salvage true false cert bond ≠ salvage true true cert bond ↔ cert = false ∨ bond = false := by
  decide +revert

def dredgeCosts (us boston paid : Bool) (days : Nat) :=
  (!us && boston,!us && !paid && decide (10 < days))
def dumping (us aboard assent deepened authorized : Bool) (lead days : Nat) :=
  if us || ((aboard || assent) && !deepened && authorized && decide (3 ≤ lead))
    then 0 else days * 25000
--@ 28396 28397 28400 | 波士顿港潮水清淤监督初由港基金支，州库书面通知机主十日未付才转证主；美方授权代理排除 | 固定月结已到期未清时点及法定证约；第一项仅港基金承担，不指其他款源
theorem dredgePayer :
    dredgeCosts false true false 10 = (true,false) ∧
    dredgeCosts false true false 11 = (true,true) ∧
    dredgeCosts false false false 11 = (false,true) ∧
    dredgeCosts true true false 11 = (false,false) ∧ dredgeCosts false true true 11 = (true,false) := by decide

--@ 28398 28399 28400 | 清淤前三天书面通知，书面同意可替船载监察但不能突破疏深航道禁倒；两日持续违反民罚上限五万，美方例外另计 | 单项按实际违法日，授权指非禁区倾倒授权，不并计刑罚
theorem dumpingDays :
    dumping false false true false true 3 2 = 0 ∧ dumping false false true true true 3 2 = 50000 ∧
    dumping false true false false true 2 2 = 50000 ∧ dumping true false false true false 0 2 = 0 := by decide

def oilWaste (pest declared proper conform : Bool) :=
  (!pest,!(pest && declared && proper && conform))
--@ 28403 28404 | 同一过失油污且有他人财损，除虫用途可排§59日罚却不足以排§59A双赔，后者另需认定孳生地、法定主体和符合规章 | 固定污染达到标准，四项按合取读，仅读两条窄免除，未审其他责任
theorem oilException (pest declared proper conform : Bool) :
    (oilWaste pest declared proper conform = (false,true)) ↔
    pest = true ∧ (declared = false ∨ proper = false ∨ conform = false) := by
  decide +revert

def marina (adequate near sewer treatment toilet trash : Bool) :=
  adequate && (!near || sewer || treatment) && toilet && trash
--@ 28405 | 码头年证近水排放须入市政管或获批处理设施，任一路均不能替代岸厕和垃圾设施 | adequate含清洗净化等其他充分性，必要条件，不推实际发证
theorem tankWaste :
    marina true true true false true true = true ∧ marina true true false true true true = true ∧
    marina true true false false true true = false ∧ marina true true true true false true = false ∧
    marina true false false false true false = false := by decide

def beachProgram (planDE manager mayor council : Bool) :=
  council && (if planDE then manager else mayor)
--@ 28410 | 城市采用海滩旗示时，D或E制经理提交与他制市长批准的切换恰在议会通过且两外部条件异值时改变门槛 | 仅城市、非镇，固定有管辖公众海岸，未扩展州维护且守护义务
theorem flagCharter (m a c : Bool) :
    beachProgram true m a c ≠ beachProgram false m a c ↔ c = true ∧ m ≠ a := by
  decide +revert

def pierTracks (application contract own track shed crane planTrack planStorage : Bool) :=
  (application && (contract || own),track && shed && crane,planTrack && planStorage)
--@ 28375 28411 28413 | 波士顿港铁路公司凭通行合同到达亦可申请应予接轨，码头已有轨道与综合计划须含铁路连接分属不同检查 | 固定州建受控码头，第二项为轨道防火棚吊机齐备，第三项为计划含接轨及堆场，实施受可行性限制
theorem bostonTracks :
    pierTracks true true false false true true true true = (true,false,true) ∧
    pierTracks false true true true true true true false = (false,true,false) ∧
    pierTracks true false true true true true true true = (true,true,true) := by decide
end MA.Environment59.Environment
#print axioms MA.Environment59.Environment.landUses
#print axioms MA.Environment59.Environment.fundEntry
#print axioms MA.Environment59.Environment.agencyPowers
#print axioms MA.Environment59.Environment.coolingYear
#print axioms MA.Environment59.Environment.nomineeSeats
#print axioms MA.Environment59.Environment.absenceGround
#print axioms MA.Environment59.Environment.plans
#print axioms MA.Environment59.Environment.grantRoute
#print axioms MA.Environment59.Environment.capitalPrograms
#print axioms MA.Environment59.Environment.watershedApplicant
#print axioms MA.Environment59.Environment.reservoirPair
#print axioms MA.Environment59.Environment.significance
#print axioms MA.Environment59.Environment.communities
#print axioms MA.Environment59.Environment.silentCity
#print axioms MA.Environment59.Environment.surveyCap
#print axioms MA.Environment59.Environment.secretaryList
#print axioms MA.Environment59.Environment.districtBirth
#print axioms MA.Environment59.Environment.researchPartners
#print axioms MA.Environment59.Environment.distinctControls
#print axioms MA.Environment59.Environment.consultants
#print axioms MA.Environment59.Environment.directorConflict
#print axioms MA.Environment59.Environment.grantOrLoan
#print axioms MA.Environment59.Environment.commissionVote
#print axioms MA.Environment59.Environment.constructionAid
#print axioms MA.Environment59.Environment.regionalAid
#print axioms MA.Environment59.Environment.fundingEra
#print axioms MA.Environment59.Environment.engineeringOrders
#print axioms MA.Environment59.Environment.publicHealthRule
#print axioms MA.Environment59.Environment.certificateCases
#print axioms MA.Environment59.Environment.districtBonds
#print axioms MA.Environment59.Environment.boardBudget
#print axioms MA.Environment59.Environment.orderPurposes
#print axioms MA.Environment59.Environment.serialRebate
#print axioms MA.Environment59.Environment.studyShare
#print axioms MA.Environment59.Environment.nuisanceRank
#print axioms MA.Environment59.Environment.assistance
#print axioms MA.Environment59.Environment.trainingGates
#print axioms MA.Environment59.Environment.reserveUse
#print axioms MA.Environment59.Environment.inspectionScope
#print axioms MA.Environment59.Environment.riverCompacts
#print axioms MA.Environment59.Environment.compactMatrix
#print axioms MA.Environment59.Environment.sanctionScale
#print axioms MA.Environment59.Environment.alerts
#print axioms MA.Environment59.Environment.twoReviews
#print axioms MA.Environment59.Environment.emergencyRelief
#print axioms MA.Environment59.Environment.annualSubmission
#print axioms MA.Environment59.Environment.terminalDuties
#print axioms MA.Environment59.Environment.specialWaters
#print axioms MA.Environment59.Environment.shipAssurance
#print axioms MA.Environment59.Environment.cleanupAuthority
#print axioms MA.Environment59.Environment.wasteOil
#print axioms MA.Environment59.Environment.waterTariffs
#print axioms MA.Environment59.Environment.coastMinerals
#print axioms MA.Environment59.Environment.offshoreCooperation
#print axioms MA.Environment59.Environment.titleAndAssessment
#print axioms MA.Environment59.Environment.evaluation
#print axioms MA.Environment59.Environment.lawfulEntry
#print axioms MA.Environment59.Environment.landscape
#print axioms MA.Environment59.Environment.barrierError
#print axioms MA.Environment59.Environment.barrierInvariance
#print axioms MA.Environment59.Environment.barrierCases
#print axioms MA.Environment59.Environment.permitTimeline
#print axioms MA.Environment59.Environment.damIntervals
#print axioms MA.Environment59.Environment.correctivePowers
#print axioms MA.Environment59.Environment.damReports
#print axioms MA.Environment59.Environment.approvalNotDefense
#print axioms MA.Environment59.Environment.damForum
#print axioms MA.Environment59.Environment.boatSigns
#print axioms MA.Environment59.Environment.millVsIrrigation
#print axioms MA.Environment59.Environment.newDamage
#print axioms MA.Environment59.Environment.juryScope
#print axioms MA.Environment59.Environment.annualLien
#print axioms MA.Environment59.Environment.redemption
#print axioms MA.Environment59.Environment.reconsideration
#print axioms MA.Environment59.Environment.litigationOffers
#print axioms MA.Environment59.Environment.ownerConsent
#print axioms MA.Environment59.Environment.laterSuit
#print axioms MA.Environment59.Environment.tenderAlternatives
#print axioms MA.Environment59.Environment.reversal
#print axioms MA.Environment59.Environment.highwayCompliance
#print axioms MA.Environment59.Environment.highwayCosts
#print axioms MA.Environment59.Environment.iceSeason
#print axioms MA.Environment59.Environment.securityOrder
#print axioms MA.Environment59.Environment.repairMeeting
#print axioms MA.Environment59.Environment.recoveryLimit
#print axioms MA.Environment59.Environment.shareAllocation
#print axioms MA.Environment59.Environment.entailedMill
#print axioms MA.Environment59.Environment.enforcementChain
#print axioms MA.Environment59.Environment.inUniform
#print axioms MA.Environment59.Environment.boatShift
#print axioms MA.Environment59.Environment.injuredOfficer
#print axioms MA.Environment59.Environment.ticket
#print axioms MA.Environment59.Environment.bicycleBoard
#print axioms MA.Environment59.Environment.trail
#print axioms MA.Environment59.Environment.scenic
#print axioms MA.Environment59.Environment.healthEmergency
#print axioms MA.Environment59.Environment.impartiality
#print axioms MA.Environment59.Environment.twoCivilLimits
#print axioms MA.Environment59.Environment.timeToCure
#print axioms MA.Environment59.Environment.leadConsultations
#print axioms MA.Environment59.Environment.permitFees
#print axioms MA.Environment59.Environment.endSupplier
#print axioms MA.Environment59.Environment.cleanupOpinion
#print axioms MA.Environment59.Environment.cleanupChair
#print axioms MA.Environment59.Environment.delayedLicense
#print axioms MA.Environment59.Environment.siteWarrant
#print axioms MA.Environment59.Environment.cumulativeRelief
#print axioms MA.Environment59.Environment.noticeDifference
#print axioms MA.Environment59.Environment.provisional
#print axioms MA.Environment59.Environment.agencyReporting
#print axioms MA.Environment59.Environment.jointAgencies
#print axioms MA.Environment59.Environment.groupPower
#print axioms MA.Environment59.Environment.climateCap
#print axioms MA.Environment59.Environment.advisoryBoards
#print axioms MA.Environment59.Environment.appointmentRoles
#print axioms MA.Environment59.Environment.waterAdvisors
#print axioms MA.Environment59.Environment.seafoodPanel
#print axioms MA.Environment59.Environment.developmentLoan
#print axioms MA.Environment59.Environment.inventoryDate
#print axioms MA.Environment59.Environment.waiverCap
#print axioms MA.Environment59.Environment.equitySiting
#print axioms MA.Environment59.Environment.settlementGap
#print axioms MA.Environment59.Environment.settlementClock
#print axioms MA.Environment59.Environment.chargeStations
#print axioms MA.Environment59.Environment.monitorWindow
#print axioms MA.Environment59.Environment.redundantUpper
#print axioms MA.Environment59.Environment.coastalNotice
#print axioms MA.Environment59.Environment.programControl
#print axioms MA.Environment59.Environment.actingHead
#print axioms MA.Environment59.Environment.staggeredMismatch
#print axioms MA.Environment59.Environment.laterSlate
#print axioms MA.Environment59.Environment.commissionResources
#print axioms MA.Environment59.Environment.donatedFunds
#print axioms MA.Environment59.Environment.surveyApplication
#print axioms MA.Environment59.Environment.mineTerm
#print axioms MA.Environment59.Environment.mineReclamation
#print axioms MA.Environment59.Environment.mineOversight
#print axioms MA.Environment59.Environment.mineReview
#print axioms MA.Environment59.Environment.mineEmergency
#print axioms MA.Environment59.Environment.wasteRule
#print axioms MA.Environment59.Environment.shortStorage
#print axioms MA.Environment59.Environment.knowledgeLevel
#print axioms MA.Environment59.Environment.odorsAndAppeal
#print axioms MA.Environment59.Environment.disclosure
#print axioms MA.Environment59.Environment.libelVenue
#print axioms MA.Environment59.Environment.insolvencyFund
#print axioms MA.Environment59.Environment.subrogation
#print axioms MA.Environment59.Environment.dualAssessments
#print axioms MA.Environment59.Environment.fundPlan
#print axioms MA.Environment59.Environment.solvencyCheck
#print axioms MA.Environment59.Environment.recordsReport
#print axioms MA.Environment59.Environment.publicBackstop
#print axioms MA.Environment59.Environment.secretStatistics
#print axioms MA.Environment59.Environment.suggestionWindow
#print axioms MA.Environment59.Environment.assistanceAfterScope
#print axioms MA.Environment59.Environment.neighborCompensation
#print axioms MA.Environment59.Environment.hostAgreement
#print axioms MA.Environment59.Environment.siteTaking
#print axioms MA.Environment59.Environment.localExceptions
#print axioms MA.Environment59.Environment.releaseOrders
#print axioms MA.Environment59.Environment.orderChoice
#print axioms MA.Environment59.Environment.costTiming
#print axioms MA.Environment59.Environment.releaseMeeting
#print axioms MA.Environment59.Environment.residentSuitRemedies
#print axioms MA.Environment59.Environment.responseAgreements
#print axioms MA.Environment59.Environment.covenantConsult
#print axioms MA.Environment59.Environment.terminalDistance
#print axioms MA.Environment59.Environment.distinctPlans
#print axioms MA.Environment59.Environment.applicationEra
#print axioms MA.Environment59.Environment.noticeBeforeEntry
#print axioms MA.Environment59.Environment.contribution
#print axioms MA.Environment59.Environment.remedyRecord
#print axioms MA.Environment59.Environment.propertyDefense
#print axioms MA.Environment59.Environment.reportExceptions
#print axioms MA.Environment59.Environment.portAid
#print axioms MA.Environment59.Environment.harborDredge
#print axioms MA.Environment59.Environment.publicSupply
#print axioms MA.Environment59.Environment.emergencyDuration
#print axioms MA.Environment59.Environment.ordersOutside
#print axioms MA.Environment59.Environment.outdoorRestrictions
#print axioms MA.Environment59.Environment.thresholdConjunction
#print axioms MA.Environment59.Environment.sharedSource
#print axioms MA.Environment59.Environment.oldRegistration
#print axioms MA.Environment59.Environment.renewalFile
#print axioms MA.Environment59.Environment.cranberryChange
#print axioms MA.Environment59.Environment.projectDemand
#print axioms MA.Environment59.Environment.permitExpiry
#print axioms MA.Environment59.Environment.separateTerms
#print axioms MA.Environment59.Environment.variationBounds
#print axioms MA.Environment59.Environment.managementAdvisors
#print axioms MA.Environment59.Environment.applicationTriggers
#print axioms MA.Environment59.Environment.permitTimingDifference
#print axioms MA.Environment59.Environment.compressedWindow
#print axioms MA.Environment59.Environment.draftExample
#print axioms MA.Environment59.Environment.completionExtensions
#print axioms MA.Environment59.Environment.safeYield
#print axioms MA.Environment59.Environment.withdrawalTier
#print axioms MA.Environment59.Environment.samePlanningPower
#print axioms MA.Environment59.Environment.nextExpiration
#print axioms MA.Environment59.Environment.transferAmend
#print axioms MA.Environment59.Environment.amendmentAppeal
#print axioms MA.Environment59.Environment.utilityLicense
#print axioms MA.Environment59.Environment.withdrawalAccess
#print axioms MA.Environment59.Environment.driller
#print axioms MA.Environment59.Environment.landfillFunds
#print axioms MA.Environment59.Environment.incinerator
#print axioms MA.Environment59.Environment.mercuryReports
#print axioms MA.Environment59.Environment.switches
#print axioms MA.Environment59.Environment.relayRoutes
#print axioms MA.Environment59.Environment.antiqueNotice
#print axioms MA.Environment59.Environment.schoolLab
#print axioms MA.Environment59.Environment.disclosureAndDisposal
#print axioms MA.Environment59.Environment.compostPrograms
#print axioms MA.Environment59.Environment.reportingSequence
#print axioms MA.Environment59.Environment.employeePlanner
#print axioms MA.Environment59.Environment.byproductGoal
#print axioms MA.Environment59.Environment.standardWindow
#print axioms MA.Environment59.Environment.futureRisk
#print axioms MA.Environment59.Environment.waiverCureClock
#print axioms MA.Environment59.Environment.waiverRenewal
#print axioms MA.Environment59.Environment.residentRights
#print axioms MA.Environment59.Environment.waiverError
#print axioms MA.Environment59.Environment.employmentRemedies
#print axioms MA.Environment59.Environment.fewerWorkers
#print axioms MA.Environment59.Environment.reportingStages
#print axioms MA.Environment59.Environment.listReview
#print axioms MA.Environment59.Environment.deliveryRecords
#print axioms MA.Environment59.Environment.remittance
#print axioms MA.Environment59.Environment.tankCivil
#print axioms MA.Environment59.Environment.fundClaimTypes
#print axioms MA.Environment59.Environment.tankLimits
#print axioms MA.Environment59.Environment.netRecovery
#print axioms MA.Environment59.Environment.fundingReview
#print axioms MA.Environment59.Environment.responseBoard
#print axioms MA.Environment59.Environment.naturalEvent
#print axioms MA.Environment59.Environment.emergencyReview
#print axioms MA.Environment59.Environment.agencySecrets
#print axioms MA.Environment59.Environment.auditThreshold
#print axioms MA.Environment59.Environment.cheaperAlternative
#print axioms MA.Environment59.Environment.bayPlan
#print axioms MA.Environment59.Environment.textualVessel
#print axioms MA.Environment59.Environment.bargeExceptions
#print axioms MA.Environment59.Environment.pilotVsEscort
#print axioms MA.Environment59.Environment.preventionTrust
#print axioms MA.Environment59.Environment.emissionRegistry
#print axioms MA.Environment59.Environment.climateMilestones
#print axioms MA.Environment59.Environment.statewideProviso
#print axioms MA.Environment59.Environment.equityMechanism
#print axioms MA.Environment59.Environment.climateReadiness
#print axioms MA.Environment59.Environment.carbonLien
#print axioms MA.Environment59.Environment.facilityRule
#print axioms MA.Environment59.Environment.relocation
#print axioms MA.Environment59.Environment.storageTest
#print axioms MA.Environment59.Environment.tankInvestigation
#print axioms MA.Environment59.Environment.ownerRecords
#print axioms MA.Environment59.Environment.townStanding
#print axioms MA.Environment59.Environment.diverAccess
#print axioms MA.Environment59.Environment.streamSpread
#print axioms MA.Environment59.Environment.projectDelay
#print axioms MA.Environment59.Environment.pondDraw
#print axioms MA.Environment59.Environment.lakeAccess
#print axioms MA.Environment59.Environment.innerHarbor
#print axioms MA.Environment59.Environment.portNonuse
#print axioms MA.Environment59.Environment.stateRights
#print axioms MA.Environment59.Environment.oldObstruction
#print axioms MA.Environment59.Environment.provinceHunt
#print axioms MA.Environment59.Environment.privateCoast
#print axioms MA.Environment59.Environment.sandNotice
#print axioms MA.Environment59.Environment.federalHarbor
#print axioms MA.Environment59.Environment.surveyCopies
#print axioms MA.Environment59.Environment.evidenceBoat
#print axioms MA.Environment59.Environment.boatNoticeDelta
#print axioms MA.Environment59.Environment.boatNoticeUnchanged
#print axioms MA.Environment59.Environment.boatExample
#print axioms MA.Environment59.Environment.vesselPriority
#print axioms MA.Environment59.Environment.vesselCosts
#print axioms MA.Environment59.Environment.obstructionReading
#print axioms MA.Environment59.Environment.separateObstruction
#print axioms MA.Environment59.Environment.scrapBond
#print axioms MA.Environment59.Environment.salvageRights
#print axioms MA.Environment59.Environment.dredgePayer
#print axioms MA.Environment59.Environment.dumpingDays
#print axioms MA.Environment59.Environment.oilException
#print axioms MA.Environment59.Environment.tankWaste
#print axioms MA.Environment59.Environment.flagCharter
#print axioms MA.Environment59.Environment.bostonTracks

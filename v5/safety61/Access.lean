import Std
namespace MA.Access61.Access
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section43O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section12E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159A1~2/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section73A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section73B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section77A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section77B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section78A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section79A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section79B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80H
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section80I
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section85B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section86F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section95
-- https://www.mass.gov/regulations/201-CMR-1200-massachusetts-do-not-call-registry-0
-- https://www.mass.gov/regulations/201-CMR-1400-home-improvement-contractor-arbitration-and-guaranty-fund
-- https://www.mass.gov/regulations/201-CMR-1900-customized-wheelchair-arbitration
-- https://www.mass.gov/regulations/207-CMR-100-procedural-rules
-- https://www.mass.gov/regulations/207-CMR-1000-billing-and-termination-of-cable-service
-- https://www.mass.gov/regulations/207-CMR-1300-consumer-protection-from-the-unauthorized-changing-of-local-or-long-distance-telephone-service-providers
-- https://www.mass.gov/regulations/207-CMR-1500-accelerated-docket-for-disputes-involving-competing-telecommunications-carriers
-- https://www.mass.gov/regulations/207-CMR-200-general-rules
-- https://www.mass.gov/regulations/207-CMR-300-cable-licensing
-- https://www.mass.gov/regulations/207-CMR-3700-automatic-telephone-dialing-systems
-- https://www.mass.gov/regulations/207-CMR-400-transfer-or-assignment-of-control-of-a-final-cable-license
-- https://www.mass.gov/regulations/651-CMR-1200-certification-procedures-and-standards-for-assisted-living-residences
-- https://www.mass.gov/regulations/940-CMR-400-long-term-care-facilities
-- https://www.mass.gov/regulations/940-CMR-4000-assisted-living-residences

/- Municipal cemeteries. Predicate outputs are deliberately local, not grants of title. -/
def cemeteryTown (sites : Nat) (reserved freeForInhabitants : Bool) :=
  decide (sites ≥ 1) && reserved && freeForInhabitants

--@ 32768 32774 | 适宜安葬场所数量无法替代居民免费保留部分 | 镇依法设一处或多处墓地，死亡地在本镇，居民免费范围另判
theorem residentSpace (sites : Nat) : cemeteryTown sites true false = false ∧
    (cemeteryTown sites true true = true ↔ 0 < sites) := by
  simp [cemeteryTown]; omega

def reclaim (years : Nat) (searched located : Bool) :=
  decide (75 ≤ years) && searched && !located
def reuse (kinRequestedAndConsented objection kinBurial remainsStay : Bool) :=
  kinRequestedAndConsented && !objection && kinBurial && remainsStay

--@ 32769 | 空墓执照满七十五年仍须勤勉查找无果，已用墓另受后代异议所阻 | 自颁照计整年，排除地方额外限制，事后查得所有人按取回时公平价支付
theorem twoGraves : reclaim 74 true false = false ∧ reclaim 75 false false = false ∧
    reclaim 75 true false = true ∧ reuse true true true true = false ∧
    reuse true false true true = true := by decide

def petition (need refused unreasonable unable approval : Bool) :=
  need && (refused || unreasonable || unable) && approval
def hearingNotice (lead : Nat) (served special extra : Bool) :=
  decide (14 ≤ lead) && served && (!special || extra)

--@ 32770 32771 | 业主无力出让独立开启申请路径，法人持地另须补充通知 | 选镇委员获镇准向所在地县书面申请，已知业主，通常送达含申请副本
theorem corporateOwner : petition true false false true true = true ∧
    hearingNotice 13 true true true = false ∧ hearingNotice 14 true true false = false ∧
    hearingNotice 14 true true true = true := by decide

def takingStage (heard adjudgedNeeded takes : Bool) (days roundTripMiles : Nat) :=
  (!takes || (heard && adjudgedNeeded), 300 * days + 5 * roundTripMiles)

--@ 32772 32773 | 听取双方裁断必要后仍可不取地，按申请工作日及往返里程给付不随决定改变 | 完成用地四至及数量认定，排除第79章其他要求，每委员美分
theorem travelCost (days miles : Nat) :
    takingStage true true false days miles = takingStage true true true days miles ∧
    takingStage true false true 2 12 = (false,660) := by
  exact ⟨rfl,by decide⟩

def maintainGround (bodies : Nat) (neglected repairOnly : Bool) :=
  (decide (10 ≤ bodies) && neglected, neglected && repairOnly)

--@ 32775 32777 | 业主失管且仅修缮时，年征税与接管维护两路径的数目差异 | 镇内确属疏于照管，无侵权、迁葬、移除或拆毁，分别核本条授权
theorem neglectedGround (bodies : Nat) :
    maintainGround bodies true true = (false,true) ↔ bodies < 10 := by
  simp [maintainGround]

def ancient (years : Nat) (burial suspected specialAct : Bool) :=
  (decide (100 < years) && (burial || suspected) && !specialAct)

--@ 32776 | 未标记且疑有原住民遗骸的地块在百年界点后也受公共征用特别授权限制 | 已确定安葬使用年数，限公共征用，不据特别授权推镇处分许可
theorem suspectedSite : ancient 100 false true false = false ∧
    ancient 101 false true false = true ∧ ancient 101 false true true = false := by decide

def formNonprofit (count : Nat) (impairs : Bool) :=
  decide (5 ≤ count) && !impairs
def individualDefense (unpaid good scope intended gross vehicle fraud : Bool) :=
  unpaid && good && scope && !(intended || gross || vehicle || fraud)

--@ 32779 32780 | 五名创办人合格不产生无条件个人豁免，财务欺诈和驾驶各有保留 | 固定新设非营利组织按179章手续且已获501(c)，无其他财务失当，因果成立
theorem boardService : formNonprofit 5 false = true ∧
    individualDefense true true true false false false false = true ∧
    individualDefense true true true false false false true = false ∧
    individualDefense true true true false false true false = false := by decide

def transferLot (number marker writing publicRecord : Bool) :=
  number && marker && writing && publicRecord

--@ 32781 32774 | 法人与镇的墓位转让共有编号、标记、书面定位及公开记录门槛，收费不能替代 | 合理标记安装费可选，不计入履行，第2条(b)(c)与第15条
theorem transferRecord (n m w o : Bool) :
    transferLot n m w o = true ↔ n = true ∧ m = true ∧ w = true ∧ o = true := by
  decide +revert

def careAccount (amount : Nat) (individualPublic corp president : Bool) :=
  (individualPublic, decide (200 ≤ amount) && (!corp || president))
def interestDate (month day : Nat) (association : Bool) :=
  (decide ((month = 2 ∨ month = 8) ∧ day = 1), !association)

--@ 32778 32782 32783 | 地方收个人公共墓位款须通知书记，州永护款二百元和法人签约另查，利息半年节点另分归属 | 地方真实收存与州备选存款分列，州文件齐，利息第二位表示应付镇而非协会
theorem careDeposit :
    careAccount 199 true false false = (true,false) ∧
    careAccount 200 true true false = (true,false) ∧
    careAccount 200 true true true = (true,true) ∧
    interestDate 8 1 false = (true,true) ∧ interestDate 2 1 true = (true,false) := by decide

def boardRoute (elected accepted voted : Bool) :=
  if elected then (accepted,1,2,3) else (voted,3,3,3)

--@ 32784 32789 | 非年会首次票选与另议任命均为三人，任期向量不同 | 含前法认可，票选从前次年会指定日次日起算，任命依41章21条且受监督
theorem firstTerms : boardRoute true true false = (true,1,2,3) ∧
    boardRoute false false true = (true,3,3,3) ∧
    (boardRoute false true false).1 = false := by decide

def cemeteryDeed (approved consistent followsReg paid : Bool) :=
  (approved && consistent && followsReg, paid)

--@ 32785 32786 | 镇批准合法管理规章与依规出让不替代交费登记 | 限选出的委员会，契据形式齐备；第二位为第262章34(78)款付讫触发记录
theorem recording : cemeteryDeed true true true false = (true,false) ∧
    cemeteryDeed false true true true = (false,true) := by decide

def boardDebt (purpose : Bool) (ordered separateGift debt : Nat) :=
  (purpose && decide (debt ≤ ordered), decide (debt ≤ ordered + separateGift))

--@ 32787 32788 | 把用途受赠款错误并入委员可支配余额恰在何区间放行 | 赠款按附款另账投资且不可支配，限定正当用途，年报义务独立
theorem giftBound (o g d : Nat) :
    boardDebt true o g d = (false,true) ↔ o < d ∧ d ≤ o + g := by
  simp [boardDebt]

def reservedRights (accepted expressRemoval reservedControl : Bool) :=
  (!accepted || !expressRemoval, !accepted || reservedControl)

--@ 32790 | 接受信托后安葬继承权与控制权可分离，未接受而未生效者文书不生效 | 固定原继承人两权具足，信托以接受为生效要件，排除其他处分
theorem heirControl (accepted removed reserved : Bool) :
    (reservedRights accepted removed reserved).1 ≠ (reservedRights accepted removed reserved).2 ↔
    accepted = true ∧ removed = reserved := by decide +revert

def repDefault (owners : Nat) (designation paper press posted heard : Bool) :=
  decide (owners ≥ 2) && !designation && (if paper then press else posted) && heard

--@ 32791 32794 | 镇公墓二人共管而无书面指定时有报须报，单贴公告不足选录代表 | 已设墓委会，听证在登记之前，限定配偶子女共有存续期
theorem representatives : repDefault 1 false false false true true = false ∧
    repDefault 2 false false false true true = true ∧
    repDefault 2 false true false true true = false ∧
    repDefault 2 true true true false true = false := by decide

def vendor (percent days : Nat) := (decide (percent ≥ 10),50 * days)

--@ 32792 | 供应商持股达一成的披露答案变为是，违法日罚不取决于超额多少 | 分别为是否持有门槛及已认定违法的日数，非免披露否定答案
theorem businessHours (days : Nat) :
    vendor 9 days = (false,50 * days) ∧ vendor 10 days = (true,50 * days) ∧
    (vendor 10 (days+1)).2 = (vendor 9 days).2 + 50 := by
  simp [vendor]; omega

def deedEffect (recorded properOfficer certified : Bool) :=
  (recorded, recorded && properOfficer && certified)

--@ 32793 32805 | 法人登记有县登记效力，复制件尚需适格秘书或书记认证才走同等证据路径 | 墓位契约确属应记录种类，证据能力的其他路径不判
theorem registeredCopy : deedEffect true true false = (true,false) ∧
    deedEffect true true true = (true,true) ∧ deedEffect false true true = (false,false) := by decide

def familyLot (mention buried seizedDuringMarriage released : Bool) :=
  (!mention && buried, seizedDuringMarriage && !released)

--@ 32795 32796 32797 | 遗嘱未提且有家人安葬时残余条款不夺继承，任一配偶个人安葬权仍可放弃 | 婚内曾拥有墓位，按男女对等条文，不推其他财产权
theorem spouseRelease (mention buried : Bool) :
    (familyLot mention buried true true).1 = (familyLot mention buried true false).1 ∧
    (familyLot mention buried true true).2 ≠ (familyLot mention buried true false).2 := by
  decide +revert

def landGate (family existing localApproval historic drains writtenDEP : Bool) :=
  (family || existing || localApproval) && (historic || !drains || writtenDEP)

--@ 32798 32799 | 私地专属家墓即使免地方许可仍可受水源审批限制 | 1908年4月10日已按条使用并划定者单独豁免，地方批准内含书面卫生核准及听证
theorem waterException (family prior localOK protectedSite drains dep : Bool) :
    ((family || prior || localOK) = true ∧ landGate family prior localOK protectedSite drains dep = false) ↔
      (family || prior || localOK) = true ∧ protectedSite = false ∧ drains = true ∧ dep = false := by
  decide +revert

def appealUse (elapsed : Nat) (aggrieved heard : Bool) :=
  (aggrieved && decide (elapsed ≤ 60),aggrieved && decide (elapsed ≤ 60) && heard)

--@ 32800 | 不服购置征收或使用批准六十日内可诉至环保部门，裁量撤改还要听证 | 第二位是可行使该权力，不是自动撤销
theorem reviewUse : appealUse 60 true false = (true,false) ∧
    appealUse 60 true true = (true,true) ∧ appealUse 61 true true = (false,false) := by decide

def burialPenalty (violation newspaper published posted : Bool) (amount : Nat) :=
  violation && (if newspaper then published else posted) && decide (20 ≤ amount ∧ amount ≤ 100)

--@ 32798 32801 | 每次违反用地限定的业主没收额还取决于37条公告，不等于违反卫生规章的罚款 | 只检单次美元区间，镇有报纸须刊登
theorem postedNotice (amt : Nat) :
    burialPenalty true true false true amt = false ∧
    (burialPenalty true false false true amt = true ↔ 20 ≤ amt ∧ amt ≤ 100) := by
  simp [burialPenalty]

def closureNotice (long tomb : Bool) (owners served weeks papers : Nat) (hearing : Bool) :=
  !long || (hearing && decide ((if tomb then 1 else min 3 owners) ≤ served ∧ 2 ≤ weeks ∧ 2 ≤ papers))

--@ 32802 | 超一月关闭墓地取三与实有业主较小者，单墓一人，县报数和连续周数不可互补 | 听证机会给全部利害关系人，周数均在听证前
theorem closingOrder :
    closureNotice true false 2 2 2 2 true = true ∧
    closureNotice true false 3 2 2 2 true = false ∧
    closureNotice true true 3 1 2 2 true = true ∧
    closureNotice true true 3 1 4 1 true = false ∧
    closureNotice false false 4 0 0 0 false = true := by decide

def corpReclaim (years : Nat) (searched found later : Bool) (atTaking _currentValue : Nat) :=
  if reclaim years searched found && later then atTaking else 0

--@ 32804 | 适格法人取回空墓后权属明朗，偿付取决于取回日而非现值 | 限特别章程主体且符合取回门槛，只计该条偿付
theorem valueAtTaking (years a b : Nat) (h : years ≥ 75) :
    corpReclaim years true false true a b = a := by
  simp [corpReclaim,reclaim,h]

def closureVerdict (notNuisance notHarmful unnecessary : Bool) := notNuisance && notHarmful && unnecessary
def boardAward (sustained : Bool) (cost : Nat) := if sustained then 2 * cost else 0

--@ 32806 | 陪审认定关闭时无妨害或危害且不必要才触发撤销，维持令另按双倍费用 | 取二种危害均否定，未满足撤销要件不直接推出维持，原告费用仅可追回
theorem closureAppeal (cost : Nat) :
    closureVerdict true true false = false ∧ closureVerdict true true true = true ∧
    boardAward true cost = cost + cost := by
  simp [closureVerdict,boardAward]; omega

def cityWork (legislature residents council : Bool) :=
  (legislature || residents, legislature || council)

--@ 32807 32811 | 市属墓地公共道路与建筑的替代同意主体不同 | 市属围合地，假定无其他保护障碍，居民与议会均需事前同意
theorem cityConsent (act h c : Bool) :
    (cityWork act h c).1 ≠ (cityWork act h c).2 ↔ act = false ∧ h ≠ c := by decide +revert

def passingCamera (onlyPass offPath commercial consent : Bool) :=
  (onlyPass && offPath, commercial && !consent)

--@ 32808 32810 | 另有商业拍摄目的者不属单纯抄近路，仍可能欠事前同意 | 固定有拍摄行为，第二位仅限商业用途及指定同意人
theorem otherPurpose :
    passingCamera false true true false = (false,true) ∧
    passingCamera false true true true = (false,false) ∧
    passingCamera true true false false = (true,false) := by decide

def openAt (month minute sunset : Nat) (sabbath : Bool) :=
  !sabbath && decide (480 ≤ minute ∧ minute < if 6 ≤ month ∧ month ≤ 9 then 1140 else sunset)
def accessAt (openVisit roads holiday : Bool) := (openVisit,openVisit && roads && !holiday)

--@ 32809 | 免税墓地五月第二个星期日等车辆例外改变双通行结果当且仅当开放时段内有可行车道路 | 以当天开放义务为输入，排除周六安息日专用例外和独立关闭令
theorem holidayDifference (s roads : Bool) :
    accessAt s roads true ≠ accessAt s roads false ↔ s = true ∧ roads = true := by decide +revert

--@ 32809 | 取夏季固定晚七点终点时六月与五月开放差异的精确区间 | 采用替代终点读法，固定日落不早于晚七点、非安息日，分钟半开区间
theorem summerWindow (minute sunset : Nat) (h : sunset ≥ 1140) :
    openAt 5 minute sunset false ≠ openAt 6 minute sunset false ↔
      1140 ≤ minute ∧ minute < sunset := by
  rw [ne_eq,Bool.eq_iff_iff]; simp [openAt]; omega

def newGround (established : Nat) (approvedForm profit : Bool) :=
  decide (established < 19360701) || (approvedForm && !profit)
def disposal (specSale dedicated lien : Bool) := specSale || (dedicated && lien)

--@ 32812 32813 | 1936截止日前合法设立者可续原组织形态，却不因其旧制而豁免专用地设保禁令 | 旧组织固定合法续用且无营利，日期为有效年月日，后者限已专用地
theorem legacyCemetery : newGround 19360630 false false = true ∧
    newGround 19360701 false false = false ∧ newGround 19360701 true true = false ∧
    disposal false true true = true ∧ disposal true false false = true := by decide

def interestTransfer (licensee authorized : Bool) := (licensee && authorized, false)

--@ 32767 | 执照持有人经管理机构准许可转安葬权，单凭执照不取得土地所有权 | 限一般定义，无特别相反语境，第二位只问由执照直接取得
theorem licenseScope : interestTransfer true true = (true,false) ∧
    interestTransfer true false = (false,false) := by decide

def grossPayment (established : Nat) (church : Bool) (gross portion : Nat) :=
  decide (established < 19360701) || church || decide (2 * portion ≤ gross)
def surplusSale (debt proceeds : Nat) := (min proceeds debt,proceeds - debt)

--@ 32814 | 固定购地债务用墓位销售总额至多一半，盈余地产出售则先偿债余额入基金 | 非宗教主体且1936界后，债务充足，整数分
theorem separateProceeds (debt gross : Nat) :
    (grossPayment 19360701 false gross debt = true ↔ 2 * debt ≤ gross) ∧
    (surplusSale debt gross).1 + (surplusSale debt gross).2 = gross := by
  simp [grossPayment,surplusSale]; omega

def site43D (acres years : Nat) := decide (20 ≤ acres ∧ 5 ≤ years)
def crematorySite (cemeteryCorp : Bool) (acres years : Nat) (dep dph plans : Bool) :=
  site43D acres years && (if cemeteryCorp then dep else dph) && plans

--@ 32815 32842 32844 32845 | 同受二十英亩五年门槛与图址批准约束，墓地法人选址与专门火化法人购地适宜性认定机关不同 | 截止日后在墓地内建火化设施，紧前实际安葬使用，专门法人必要适当土地不逾五万元，另具部门或指定人详图核准
theorem siteAuthorities (acres years : Nat) :
    crematorySite true acres years true false true ≠ crematorySite false acres years true false true ↔
      20 ≤ acres ∧ 5 ≤ years := by
  rw [ne_eq,Bool.eq_iff_iff]; simp [crematorySite,site43D]

def capitalization (founders equity land par : Nat) :=
  decide (5 ≤ founders ∧ equity ≤ 50000 ∧ land ≤ 50000 ∧ (par = 10 ∨ par = 50))

--@ 32843 32844 | 五人火化非营利公司股本与持地分别有上限，并无这两条合计五万之门槛 | 有股份按列明面额且实缴数量相符，地点条件另具，不主张排除他章限制
theorem separateCaps :
    capitalization 5 50000 50000 10 = true ∧ capitalization 5 50000 50001 10 = false ∧
    capitalization 4 50000 50000 10 = false := by decide

def originalAndChange (submitted signed changed approvedChange : Bool) :=
  submitted && signed && (!changed || approvedChange)

--@ 32816 32817 | 公众可用社区陵墓初始详图书面签证不足以授权偏离图纸 | 环保部门同式审批，建造方另须负担指定监察报酬
theorem departure (changed approved : Bool) :
    originalAndChange true true changed approved = false ↔
      changed = true ∧ approved = false := by decide +revert

def cryptStatus (complete funded : Bool) := (complete,complete && funded)
def upkeep (received assigned : Nat) (distinctFund treasurer savings : Bool) :=
  (distinctFund && decide (3 * received ≤ 10 * assigned),treasurer && savings)

--@ 32818 32819 32821 32822 | 完工后可越过要约时间关，安放另需独立基金，最低三成与保管投资义务分列 | 同一完整分段，第43J条适用，分期按实收，保管缺陷不直接等同未建基金
theorem cryptFirst : cryptStatus true false = (true,false) ∧
    cryptStatus false true = (false,false) ∧ upkeep 101 30 true true true = (false,true) ∧
    upkeep 101 31 true false true = (true,false) ∧ upkeep 101 31 true true true = (true,true) := by decide

--@ 32818 32819 | 单独核验完工时两种用途的可行性结论不变，当且仅当未完工或基金已设立 | 第一位为可越过要约门槛，第二位为安放，无其他障碍
theorem fundingIrrelevance (done fund : Bool) :
    (cryptStatus done fund).1 = (cryptStatus done fund).2 ↔ done = false ∨ fund = true := by
  decide +revert

def publicRemedies (danger uncorrected ownerMissing statutory taxpayer : Bool) :=
  (danger && uncorrected, danger && uncorrected && ownerMissing, statutory && taxpayer)

--@ 32820 32823 | 卫生危险不补救可裁令迁葬，找不到业主另转费用，与纳税人起诉排妨分开 | 固定有遗体社区陵墓，卫生部门已认定，第二位以实际迁葬为条件，第三位限违法设维营
theorem nuisanceStanding :
    publicRemedies true true true false true = (true,true,false) ∧
    publicRemedies false false false true true = (false,false,true) ∧
    publicRemedies true true false true false = (true,false,false) := by decide

def boardForm (inside nobody unable : Bool) (elapsed : Nat) :=
  inside && (nobody || unable) && decide (30 ≤ elapsed)
def ashes (unclaimedThrough12 veteran : Bool) := unclaimedThrough12 && !veteran

--@ 32824 | 辖区卫生机构签署火化申请可因无人认领或无人有权认领，而满十二月骨灰处置另受退伍军人特则 | 持牌殡仪人通知后已满30日，后续须法医查验无进一步调查必要；骨灰限殡仪机构在墓地指定地散放
theorem twoClocks :
    boardForm true true false 29 = false ∧ boardForm true true false 30 = true ∧
    boardForm true false true 30 = true ∧ boardForm false true true 30 = false ∧
    ashes true true = false ∧ ashes true false = true := by decide

def monumentBan (covered express possessed : Bool) := covered && !express && !possessed

--@ 32826 | 对法定范围内特别章程法人，明示销售权保留与生效前库存各能阻却本项禁售 | 法人拥有或经营墓地且1831界日后获特别法，旧库存以实际生效时为输入
theorem legacyStock (right old : Bool) :
    monumentBan true right old = false ↔ right = true ∨ old = true := by decide +revert

def earlyCremation (hours : Nat) (disease permit clearance : Bool) :=
  (decide (48 ≤ hours) || disease) && permit && clearance

--@ 32827 | 州内死亡的传染病例外只改变四十八小时等待，未免两类证书 | 授权法人火化，死因属条定疾病，法医证书含亲验及调查结论
theorem hoursOnly (h : Nat) (p c : Bool) :
    earlyCremation h true p c ≠ earlyCremation h false p c ↔
      h < 48 ∧ p = true ∧ c = true := by
  cases p <;> cases c <;> simp [earlyCremation] <;> omega

def temporaryTransfer (urgent inHand usualSooner : Bool) (hours : Nat) :=
  urgent && inHand && (usualSooner || decide (hours ≤ 36))

--@ 32829 | 州内跨镇临时替代许可须有法定凭据并于36小时内送回，提前取得通常许可除外 | 未葬且通常许可确实来不及，凭据含合格46章9条宣告，时长至实际送回
theorem returnRule :
    temporaryTransfer true true false 36 = true ∧ temporaryTransfer true true false 37 = false ∧
    temporaryTransfer true true true 37 = true ∧ temporaryTransfer true false true 36 = false := by decide

def externalBody (originPermit localPermit details : Bool) :=
  (originPermit || (localPermit && details),originPermit)
def veteranPermit (known affidavit : Bool) (transmit : Nat) :=
  (!known || affidavit, !known || decide (transmit ≤ 30))

--@ 32831 32832 | 外州迁移证自足与本地另发证两路，已知退伍者走后者时普通身份资料不能替宣誓书 | 无证在目的地申请，另限31章21条退伍定义，30日从安置起算，原证路径另有签注送交
theorem newPermit :
    externalBody true false false = (true,true) ∧ externalBody false true false = (false,false) ∧
    externalBody false true true = (true,false) ∧ veteranPermit true false 30 = (false,true) ∧
    veteranPermit true true 31 = (true,false) := by decide

def ashProof (deliveredSite deliveredDirector : Bool) :=
  (deliveredSite,deliveredDirector,deliveredSite && deliveredDirector)

--@ 32833 32834 | 主管人与丧葬承办人均有收到证明的要求，单交其中一人并不足 | 分属两人，合格火化机构证明包括安葬许可及法医证明已交
theorem separateReceipts :
    ashProof false true = (false,true,false) ∧ ashProof true false = (true,false,false) ∧
    ashProof true true = (true,true,true) := by decide

def namePenalty (permitsUse retained : Bool) := if permitsUse && !retained then 50 else 0
def dispositionFine (other : Bool) (amount : Nat) :=
  if other then decide (amount ≤ 50) else decide (100 ≤ amount ∧ amount ≤ 500)

--@ 32825 32837 32830 | 身后处置默认罚金与44至48条另定最高额无交集，45A冒用姓名五十元不超后者 | 单次且只取罚金分支，许可使用姓名却未明确受聘才触发45A，非双罚
theorem penaltyPriority (amount : Nat) :
    ¬ (dispositionFine true amount = true ∧ dispositionFine false amount = true) ∧
    dispositionFine true (namePenalty true false) = true ∧ namePenalty true true = 0 := by
  simp [dispositionFine,namePenalty]; omega

def funeralOffice (registered licensedHere licensedThere named entitled : Bool) :=
  (registered && (licensedHere || licensedThere),licensedHere,named && entitled)

--@ 32835 32839 | 他镇持证注册者得执业且受指定并有安葬权时公司不得拒绝，但不能靠他镇执照在当地设店 | 排除亡者营业延续许可和标示问题，证照均有效
theorem inTown : funeralOffice true false true true true = (true,false,true) ∧
    funeralOffice true false true true false = (true,false,false) := by decide

def chapelChoice (withView withoutView available chapel : Bool) :=
  withView && withoutView && (!available || chapel)

--@ 32840 | 两种墓旁选择都已告知后，遗漏礼拜堂选择的缺陷恰取决于其可用性 | 由法人或受托安排的指定殡仪师通知合格对象
theorem thirdOption (offered : Bool) :
    chapelChoice true true offered false = offered.not := by cases offered <;> rfl

def trustDuty (cemeteryImprovement lotCare diverted requiredInvestment : Bool) :=
  ((cemeteryImprovement || lotCare) && !diverted,requiredInvestment)

--@ 32836 32841 | 信托收益必须限于第五条改善维护等用途，强制投资购葬权另引110A保护 | 分列受托支出与贡献者附加保障，原有其他保障未排除
theorem tiedInvestment :
    trustDuty true false false false = (true,false) ∧ trustDuty false true true true = (false,true) ∧
    trustDuty false true false true = (true,true) := by decide

def fluidRule (thousandths : Nat) (sold offered supplied : Bool) :=
  decide (5000 < thousandths) && (sold || offered || supplied)

--@ 32838 | 阈值等号不触发，超过且仅供给也落入禁止 | 浓度按每升微克换算，含替代品，刑罚另判
theorem supplyEdge (amount : Nat) :
    fluidRule amount false false true = true ↔ amount ≥ 5001 := by
  simp [fluidRule]; omega

/- Massachusetts telephone sales. The two listing clocks below are alternative readings. -/
def unsolicited (requested debt existing optedOut laterMeeting : Bool) :=
  !(requested || debt || (existing && !optedOut) || laterMeeting)

--@ 36686 8012 | 以往24个月账户或业务关系的住宅用户表达停呼意愿后，旧客例外翻转的充要条件 | 固定确属电话销售，debt含未履行合同主要关联，laterMeeting须同时推迟交易完成与付款授权
theorem customerReversal (request debt existing face : Bool) :
    unsolicited request debt existing true face ≠ unsolicited request debt existing false face ↔
    request = false ∧ debt = false ∧ existing = true ∧ face = false := by decide +revert

def listBan (unsol current night fax recording : Bool) :=
  unsol && (current || night || fax || recording)
def registryGate (u current night fax recording : Bool) (elapsed : Nat) :=
  listBan u (current && decide (60 ≤ elapsed)) night fax recording

--@ 36693 8013 8016 | 当季名单出现即核禁令与另等60日两种读法的差异充要条件 | 限未换号未删除住宅用户，从报名后首份可得且出现其姓名号码的季表起算，独立夜间传真录音禁令均保留
theorem appearanceChange (u current night fax recording : Bool) (elapsed : Nat) :
    listBan u current night fax recording ≠ registryGate u current night fax recording elapsed ↔
      u = true ∧ current = true ∧ elapsed < 60 ∧ night = false ∧ fax = false ∧ recording = false := by
  by_cases h : 60 ≤ elapsed
  · simp [registryGate,h,Nat.not_lt.mpr h]
  · simp only [registryGate,h,decide_false,Bool.and_false,Nat.lt_of_not_ge h]
    clear h elapsed
    decide +revert

--@ 36693 8013 8016 | 给定候选通话集，两种名单起算完全不改变筛选结果恰当且仅当每个早期上榜通话都不受管或有另一禁因 | 每次通话均固定同一报名期事实，标记时区以消费者为准，不判断最终执法解释
theorem listInvariant (calls : Bool → Bool → Bool → Bool → Bool → Nat → Prop) :
    (∀ u c n f r d, calls u c n f r d →
      listBan u c n f r = registryGate u c n f r d) ↔
    (∀ u c n f r d, calls u c n f r d → c = true → d < 60 →
      u = false ∨ n = true ∨ f = true ∨ r = true) := by
  constructor
  · intro he u c n f r d hc hlisted hearly
    have hn := mt (appearanceChange u c n f r d).mpr (fun h => h (he u c n f r d hc))
    rw [hlisted] at hn
    simp only [hearly] at hn
    clear he hc hlisted hearly calls c d
    revert hn
    decide +revert
  · intro ho u c n f r d hc
    apply Classical.byContradiction
    intro h
    obtain ⟨hu,hl,hd,hn,hf,hr⟩ := (appearanceChange u c n f r d).mp h
    have hb := ho u c n f r d hc hl hd
    simp [hu,hn,hf,hr] at hb

--@ 36693 8013 8016 | 第59日普通日间真人销售呈现差异，换成录音或等至第60日即消失 | 住宅消费者姓名号码均出现，无例外，其他法源另行适用
theorem registryCases :
    listBan true true false false false = true ∧ registryGate true true false false false 59 = false ∧
    registryGate true true false false true 59 = true ∧ registryGate true true false false false 60 = true := by decide

def registryVendor (months : Nat) (paper otherAtCost : Bool) :=
  decide (24 < months) && paper && otherAtCost
def registerCaller (writtenOnTime feeOnTime approved latest : Bool) :=
  (writtenOnTime && feeOnTime, writtenOnTime && feeOnTime && approved && latest)

--@ 36692 8015 | 私人名单运营者须有超过两年全国经验并按成本限制供表，推销员另须年度注册获准且有最新表 | 按整月，合同含纸质及所供其他载体，文件和费用均在元旦或以前，齐备不推批准
theorem contractorAndCaller :
    registryVendor 24 true true = false ∧ registryVendor 25 false true = false ∧
    registryVendor 25 true true = true ∧ registerCaller true false false true = (false,false) ∧
    registerCaller true true true false = (true,false) := by decide

def selectedNumber (business written changed : Bool) := !(business || written || changed)
def national (fccSingle inFCC otherFederal : Bool) :=
  (fccSingle && inFCC,inFCC || otherFederal)

--@ 36698 8014 8016 | 联邦统一库条件性导入与其他相关联邦机构登记分别测试，住宅号码变更等同删除 | 仅州内消费者，无后续重新登记，第二坐标为规章导入，更新批次与实际删表另判
theorem federalLists :
    national false false true = (false,true) ∧ national true true false = (true,true) ∧
    selectedNumber false true false = selectedNumber false false true ∧
    selectedNumber true false false = false ∧ selectedNumber false false false = true := by decide

def publicData (compliance proceeding disclosed : Bool) :=
  (compliance || proceeding) && !disclosed
def directory (listed soleDirectory soldForMarketing : Bool) :=
  listed && !soleDirectory && soldForMarketing

--@ 36688 36695 | 名单限合规或第八条程序且不得公开，营销目录除名义务独立 | 专供合格电话公司目录及查号者单列，普通营销名单编售以当季登记为准
theorem directories : publicData true false true = false ∧ publicData false true false = true ∧
    directory true false true = true ∧ directory true true false = false := by decide

def blocking (intent toCircumvent installed used : Bool) :=
  (intent && toCircumvent && (installed || used),toCircumvent && (installed || used))

--@ 36694 8013 | 法条明列故意安装或使用，规章同类禁止仍需规避目的，不能从设备存在推出 | 第二位仅作未另列故意的句面筛查，目的与故意可能事实同源，不主张无过错责任
theorem concealment :
    blocking true true true false = (true,true) ∧ blocking true true false true = (true,true) ∧
    blocking true false true true = (false,false) := by decide

def disclosures (first second collection : Nat) :=
  (decide (first < 60 ∧ first < collection), decide (second < collection))

--@ 36696 8013 | 目的与身份说明有首分钟及付款前双限，费用条件等只就付款前检验 | 限非邀约销售，秒数取已过整秒，首分钟半开，collection取要求接受安排最早者，材料完整
theorem minuteRule : disclosures 59 75 90 = (true,true) ∧
    disclosures 59 45 50 = (false,true) ∧ disclosures 65 75 90 = (false,true) ∧
    disclosures 20 50 50 = (true,false) := by decide

def consumerNotice (fee elapsed : Nat) (annual directoryInfo websiteMethods : Bool) :=
  (decide (fee = 0),decide (elapsed ≤ 60) && annual && directoryInfo,websiteMethods)

--@ 36691 36697 8017 | 消费者免费入表、本地交换公司新户六十日与年度告知及白页信息、办公室网站说明不能互补 | 新住宅用户且出版白页，监管规则定义方式及交换公司，网站含权利及多种入表路径
theorem enrollmentDuties : consumerNotice 0 60 true true true = (true,true,true) ∧
    consumerNotice 0 61 true true true = (true,false,true) ∧
    consumerNotice 1 60 true true false = (false,true,false) ∧
    consumerNotice 0 60 true false true = (true,false,true) := by decide

def publicCall (known threatened : Bool) (age amount : Nat) :=
  (known || threatened, known && decide (amount ≤ 5000 ∧ (age < 65 ∨ 1500 ≤ amount)))
def privateCall (sameCallerCount : Nat) (established implemented careful : Bool) :=
  (decide (1 < sameCallerCount), established && implemented && careful)

--@ 36699 36700 8018 | 检察长可调查指控与明知威胁启动程序不等于已可罚，65岁和一年多次来电分别改变公罚与私人路径 | 已知单次违法金额美元，私诉第一位限同一主体十二个月禁止电话的禁令请求门槛，第二位为合理防范抗辩而非免调查
theorem actionThreshold :
    publicCall false true 65 1500 = (true,false) ∧
    publicCall true false 64 1499 = (true,true) ∧ publicCall true false 65 1499 = (true,false) ∧
    privateCall 1 true true true = (false,true) ∧ privateCall 2 true false true = (true,false) ∧
    privateCall 2 true true true = (true,true) := by decide

def outOfState (fromMA toMAConsumer authorized otherCause : Bool) :=
  ((fromMA || toMAConsumer) && authorized,otherCause)

--@ 36686 36689 36690 | 外州打入州内消费者亦可进入本章法院授权，其他诉因不随之消灭 | 外州被告涉批准的诉讼，法院可行使而非必行，保留程序正义及93A独立要件
theorem longArm : outOfState false true true true = (true,true) ∧
    outOfState false true false true = (false,true) ∧ outOfState false false true true = (false,true) := by decide

/- Street and digital transport. -/
def busRoute (railLike fixedTermini interstateOnly : Bool) :=
  (railLike || fixedTermini) && !interstateOnly
def charter (same single flat exclusiveUse underOne : Bool) (riders : Nat) :=
  same && single && flat && exclusiveUse && !underOne && decide (10 ≤ riders + 1)

--@ 36614 36617 | 固定端点营运与按次包车分流，纯州际排除本章证照，九客加驾驶员达到十人 | 公共道路有偿，包车另固定州内共同目的单约整车固定费，不适用其他特许
theorem passengerCount : busRoute false true false = true ∧ busRoute true true true = false ∧
    charter true true true true false 8 = false ∧ charter true true true true false 9 = true ∧
    charter true true true true true 9 = false := by decide

def excursion (committee mayor : Bool) (duration : Nat) (townControl community : Bool) :=
  (committee && mayor && decide (duration ≤ 72),townControl && community)

--@ 36614 36629 | 城市校车公共活动72小时许可与镇教育部门提供团体运输分开 | 城市议会已批准且需市长批准，团体运输限受控车辆，成本补偿另算
theorem schoolBus :
    excursion true true 72 false false = (true,false) ∧
    excursion true true 73 true true = (false,true) ∧
    excursion true false 72 true false = (false,false) := by decide

def municipalAid (authorized serviceNeed reduction grants : Bool) :=
  authorized && (serviceNeed || reduction || grants)

--@ 36618 | 市镇即使不面临停减运仍可为联邦拨款订成本协议 | 仅辖内合法营运客车，成本包括设备租赁等，非授予营运资格
theorem busGrant (authorized : Bool) :
    municipalAid authorized false false true = authorized ∧ municipalAid authorized false false false = false := by
  decide +revert

def detour (listed closed interference temporary direct : Bool) :=
  listed || ((closed || interference) && temporary && direct)

--@ 36626 | 紧急临时绕道不按原路线仍要合理直接便利 | 正式许可具足，关闭系公权所为，干扰限条定维修事故严重拥堵等
theorem alternateRoad : detour false false true true true = true ∧
    detour false true false false true = false ∧ detour false true false true false = false := by decide

def replaceAuthority (miles towns gaps : Nat) (terminal timelyFavor : Bool) :=
  decide (20 ≤ miles) && terminal && !timelyFavor &&
    decide (gaps = 1 ∨ (7 ≤ towns ∧ gaps = 2))

--@ 36627 | 七个中间市镇时第二处未获许可才纳入替代机关门槛 | 全部欠缺处原申请三个月内未获有利处理，起终点具证，已提出请愿；不推核发
theorem twoMissing (miles towns : Nat) :
    replaceAuthority miles towns 2 true false = true ↔ miles ≥ 20 ∧ towns ≥ 7 := by
  simp [replaceAuthority]

def noCertificate (approvalDate : Nat) (year3Passed transitionPassed : Bool) :=
  if approvalDate ≥ 19451101 then year3Passed else transitionPassed
def operateRegular (license certificate route : Bool) := license && certificate && route

--@ 36630 36633 | 始终未获必要便利证的许可证失效按1945年11月1日分流，期限未到不等于可以营运 | 城市按市长准许日，早期证在界日有效，旧五年从界日算，新三年从颁发日算，正规线路
theorem certificateBoundary :
    noCertificate 19451031 true false = false ∧ noCertificate 19451101 true false = true ∧
    operateRegular true false true = false ∧ operateRegular true true false = false := by decide

def temporaryRoute (days : Nat) (served certified renewal repeatSame : Bool) :=
  decide (days ≤ 120) && served && certified && !renewal && !repeatSame

--@ 36631 | 单次临证至多120天且不得以短期重复许可回避 | 同人同紧急事件实质同线，已认突发需要及公共必要，送所有受影响城镇并附证明
theorem singleEmergency : temporaryRoute 120 true true false false = true ∧
    temporaryRoute 121 true true false false = false ∧ temporaryRoute 10 true true true false = false ∧
    temporaryRoute 10 true true false true = false := by decide

def vehicleAuthority (securityOK permit concurrent equipped : Bool) :=
  securityOK && (permit || (concurrent && equipped))

--@ 36632 36635 | 州际州内并运且装备合规可免单车许可证，却不消除担保欠缺 | 同属持证州内承运人授权，非纯州际；担保已失效且未获双重批准替代
theorem simultaneous (permit dual equips : Bool) :
    vehicleAuthority false permit dual equips = false ∧
    (vehicleAuthority true false dual equips = true ↔ dual = true ∧ equips = true) := by
  decide +revert

def transferApproval (sale hearing fit need publicInterest : Bool) :=
  sale && hearing && fit && need && publicInterest

def conditionalTransfer (holderDied representativeApplies pending : Bool) :=
  holderDied && representativeApplies && pending

--@ 36633 36634 | 一般正式转让须真实营业出售，持证人死亡时遗产代表申请临时转让另循法定路径 | 第一位正规听证及三判断，第二位特定持证人而非合伙成员，待适格裁断
theorem succession :
    (transferApproval false true true true true, conditionalTransfer true true true) = (false,true) ∧
    transferApproval true true false true true = false ∧ conditionalTransfer true false true = false := by decide

def physical (age firstDelay between : Nat) (qualified : Bool) :=
  qualified && decide (18 ≤ age ∧ (age < 70 ∨ (firstDelay ≤ 90 ∧ 3 ≤ between ∧ between ≤ 6)))

--@ 36636 | 满70后生日检查及此后年度两次检查的间隔分别适用 | 70岁以上固定每年两次且均合格，firstDelay为70岁生日后天数，between整月，另有注册官执照
theorem olderDriver :
    physical 17 0 0 true = false ∧ physical 69 91 7 true = true ∧
    physical 71 90 3 true = true ∧ physical 71 90 2 true = false ∧ physical 71 91 6 true = false := by decide

--@ 36636 | 假定跨年也按每次间隔三至六月核且每年重复固定两月，则必为六个月间隔 | 只证明这一读法与重复日历的推论，未把跨年限制当已决解释
theorem repeatedCalendar (i j : Nat) (h : i < j) :
    (3 ≤ j - i ∧ j - i ≤ 6 ∧ 3 ≤ 12 + i - j ∧ 12 + i - j ≤ 6) ↔ j = i + 6 := by omega

def dailyFailure (afterNotice : Nat) := 5 * (afterNotice - 15)
def revocationPath (hearing breach noticeRegistrar recommends : Bool) :=
  hearing && breach && noticeRegistrar && recommends

--@ 36615 36616 | 通知修改年报后十五日届满继续怠报每日五元，不直接导致注册撤销 | 仅负本条年报义务；另固定涉车辆违法须听证认定并通知建议，未叠计不合理拒报
theorem reporting (n : Nat) :
    dailyFailure (15+n) = 5*n ∧ revocationPath true true false true = false ∧
    revocationPath true true true true = true := by
  simp [dailyFailure,revocationPath]

def localRules (addressed : Bool) (residents : Nat) := (!addressed, decide (20 ≤ residents))
def complain (citizens : Nat) (interested : Bool) := decide (10 ≤ citizens) || interested

--@ 36619 36622 | 受影响镇同一批兼具居民公民身份者，十至十九人足以投诉违规却不足以居民身份请求修规 | 排除业者铁路等其他请愿资格，事项未被法律或部门覆盖，调查不等于必开听证
theorem petitionSize (n : Nat) :
    (complain n false = true ∧ (localRules false n).2 = false) ↔ 10 ≤ n ∧ n < 20 := by
  simp [complain,localRules]

def fare (deception attempted demanded unpaid : Bool) (dollars : Nat) :=
  (deception && attempted && decide (5 ≤ dollars ∧ dollars ≤ 20), demanded && unpaid)

--@ 36623 | 欺诈未遂形成民事路径与拒绝先付可逐离分开 | 第一位核罚金额及行为，合法票价且持证，不从单纯欠付推欺诈，不推监禁
theorem separateFare :
    fare true true true false 5 = (true,false) ∧ fare false true true true 5 = (false,true) ∧
    fare true true true true 21 = (false,true) := by decide

def vehicleRisk (school forHire willful endanger reckless : Bool) :=
  (school || forHire) && willful && (endanger || reckless)

--@ 36628 | 无偿校车也在保护内，故意行为并轻率漠视生命危险可单独满足主观分支 | 固定法条所列行为且载运学童，排除仅一般过失
theorem protectingRiders : vehicleRisk true false true false true = true ∧
    vehicleRisk false true true true false = true ∧ vehicleRisk true false true false false = false := by decide

def noDisplacement (ch90Valid busLicense : Bool) := (ch90Valid, ch90Valid && busLicense)

--@ 36620 36636 | 公路机关或注册官90章权限未因客运许可而降减，驾驶员仍需双证 | 第一位只问原注册执照，第二位仅核两类驾驶凭证
theorem twoLicenses : noDisplacement false true = (false,false) ∧
    noDisplacement true false = (true,false) ∧ noDisplacement true true = (true,true) := by decide

def rideMethod (appAccepted hailed otherwiseAuthorized : Bool) :=
  (appAccepted && !hailed) || otherwiseAuthorized
def prearranged (accepted departed : Bool) := accepted && !departed

--@ 36637 36643 36647 | 数字网接单即起算，未载客也可已在预约行程内，街头揽客另属民事违例 | 固定无独立授权，行程终点为乘客安全下车，第7(c)开单与罚五百有裁量
theorem pickupTime : prearranged true false = true ∧ prearranged true true = false ∧
    rideMethod false true false = false ∧ rideMethod true false false = true := by decide

def decals (frontA backA frontB backB : Bool) := frontA && backA && frontB && backB
def vehicleCitation (badDecal driverInsuranceFault cited : Bool) (permitting : Nat) :=
  (badDecal || driverInsuranceFault,
    if cited && (badDecal || driverInsuranceFault) then 500 * permitting else 0)

--@ 36642 36645 36647 | 双平台服务中少贴一枚后标或未携带保险证明可成违例，实际依7(a)开单才进入逐平台五百路径 | 司机均在提供服务，第4条合规；permitting是准其服务的平台数，按一次开单，不推必开或实收
theorem fleetExposure (permitting : Nat) :
    vehicleCitation (!(decals true true true false)) false false permitting = (true,0) ∧
    vehicleCitation (!(decals true true true true)) true true permitting = (true,500*permitting) ∧
    vehicleCitation true false true 2 = (true,1000) := by
  simp [vehicleCitation,decals]

def reportStatus (incident requested : Bool) :=
  (incident, incident && requested)

--@ 36645 | 发生人伤财损事故对保险人应交保险资料，是否在服务的说明另以请求触发 | 固定事故时提供服务，对象为两组共同包含的汽车保险人
theorem insuranceDisclosure : reportStatus true false = (true,false) ∧
    reportStatus true true = (true,true) ∧ reportStatus false true = (false,false) := by decide

def permitReview (notice heard finding : Bool) (elapsed : Nat) (stay : Bool) :=
  (notice && heard && finding,decide (elapsed ≤ 30), stay)

--@ 36646 | 告知听证后认定平台违规须择一行动，收终局决定三十日内起诉并不当然停止执行 | 受损方及管辖适格，第三位只问法院明令停止，非自动罚款
theorem superiorReview : permitReview true true true 30 false = (true,true,false) ∧
    permitReview true true true 31 true = (true,false,true) := by decide

def complaintFile (years : Nat) (specific requested process : Bool) :=
  (decide (7 ≤ years),specific && requested && process)

--@ 36648 | 事故档案七年保留与具体刑事投诉请求、适当法律程序的调查材料路径分开 | 限第8(c)首句所需信息，不排除其后另列事件资料，非以年限制止取证
theorem complaintProcess :
    complaintFile 7 true true false = (true,false) ∧
    complaintFile 6 true true true = (false,true) ∧ complaintFile 7 false true true = (true,false) := by decide

def accessProcess (wheelchair allAreas serviceAnimals permitConsistent : Bool) :=
  wheelchair && allAreas && serviceAnimals && permitConsistent
def platformChoice (eligible issues : Bool) := !issues || eligible

--@ 36643 36649 | 平台申请必须核覆盖全服务区域的便利与服务动物等监督，司机合格不强制平台发证 | 司机具备本章所有条件，另无独立强制，第二模型只排除本章从资格推义务
theorem availability : accessProcess true false true true = false ∧ accessProcess true true false true = false ∧
    platformChoice true true = true ∧ platformChoice true false = true := by decide

def airport (port commission scheduled reasonable : Bool) :=
  (!port, commission && scheduled && reasonable)

--@ 36638 | 一般审批加码受限，不妨碍有定期商业客运航班的适格机场委员会收合理接客费 | 非港务局，第一位为额外平台执照禁令，第二位为90章指定机场授权，交通流调控另存
theorem airportException :
    airport false true true true = (true,true) ∧ airport false true false true = (true,false) ∧
    airport true false false false = (false,false) := by decide

def reportingMonth (firstDay : Bool) (rideMonth currentMonth : Nat) :=
  firstDay && decide (rideMonth + 2 = currentMonth)

--@ 36640 | 每月首日上报倒数第二个月行程，跨年亦然 | 用连续月序，1为首年1月，按正常首日报送不论假日，拒载与取消附加数据另核
theorem january : reportingMonth true 11 13 = true ∧ reportingMonth true 12 13 = false ∧
    reportingMonth false 11 13 = false := by decide

def implementProgram (implementation necessary enforcing : Bool) :=
  implementation && (!necessary || enforcing)
def greenhouse (federal enough : Bool) (income median : Nat) :=
  (federal && !enough, decide (100 * income ≤ 65 * median))

--@ 36641 36639 | 电动化单独足够使单设温室气体要求可免，但65%社区的尽量减害及配套规则职责不因此免除 | 联邦允许且收入均按年家庭中位数，第13(b)须有实施规章，另有必要的执法规章须依第11条制定，可同一文书满足
theorem emissionThreshold (income median : Nat) :
    (greenhouse true true income median).1 = false ∧
    (greenhouse true false income median).1 = true ∧
    (greenhouse true true income median).2 = (greenhouse true false income median).2 ∧
    (greenhouse true true 65000 100000).2 = true ∧ (greenhouse true true 65001 100000).2 = false ∧
    implementProgram true true false = false ∧ implementProgram true false false = true := by
  simp [greenhouse,implementProgram]

/- State text tested conditionally where federal motor-carrier law permits its application. -/
def registeredPlate (paidInterstate inState : Bool) (lost damaged unreadable : Bool) :=
  (paidInterstate && inState, lost || damaged || unreadable)

--@ 36651 36652 | 州际有偿境内过路须统一注册；既有识别牌不必遗失，号码不可读也须申请替代 | 第二位限已由部门发牌，费用与是否发给分开
theorem illegible : registeredPlate true true false false true = (true,true) ∧
    registeredPlate true true false false false = (true,false) ∧
    registeredPlate false true true false false = (false,true) := by decide

def plateTransfer (temporary sameCarrier activeLease consent fee : Bool) :=
  if temporary then sameCarrier && activeLease else consent && fee

--@ 36685 36653 | 普通识别牌跨车需同意付费，临租专牌限原承运人另一临租车辆 | 仅第10B特发牌进入例外，州际另须随车租约和记录
theorem leasedPlate : plateTransfer false true true false false = false ∧
    plateTransfer true true true false false = true ∧
    plateTransfer true false true true true = false ∧ plateTransfer false false false true true = true := by decide

def transferRoute (regular whole bonaFide hearing approves : Bool) :=
  (regular || whole) && bonaFide && hearing && approves

--@ 36654 | 普通路线证与不定路线证的部分让与差异恰在实售听证同意且非全让时 | 以公告和适格等均具备为前提，排继受特殊指定程序及类似权限后续限制
theorem transferPart (whole sale hearing approves : Bool) :
    transferRoute true whole sale hearing approves ≠ transferRoute false whole sale hearing approves ↔
      whole = false ∧ sale = true ∧ hearing = true ∧ approves = true := by decide +revert

def oldInterstate (icc extensionGranted : Bool) (months : Nat) :=
  icc && (decide (months ≤ 6) || extensionGranted)
def voluntaryOrCause (written noticeHearing : Bool) (days : Nat) :=
  written || (noticeHearing && decide (10 ≤ days))

--@ 36655 36656 | 历史州际临时转让超六月须有额外授权，与持证人自请停撤不同 | 严限原ICC曾暂准且其他手续具备；第二位固定有违规，通知邮至登记地址，非认旧机构现存
theorem legacyPermit :
    oldInterstate true false 6 = true ∧ oldInterstate true false 7 = false ∧
    oldInterstate true true 7 = true ∧ voluntaryOrCause false true 9 = false ∧
    voluntaryOrCause true false 0 = true := by decide

def disposeFile (yearsBack inactiveYears : Nat) :=
  (decide (2 ≤ yearsBack),decide (5 ≤ inactiveYears))

--@ 36657 | 禁毁当年及上一年识别牌申请，既撤证件五年不生效才可处置 | 前者按日历年差，后者按撤销起已过整年，均为可裁量
theorem disposalRecords :
    disposeFile 1 5 = (false,true) ∧ disposeFile 2 4 = (true,false) := by decide

def driverRest (continuous aggregate rest : Nat) :=
  decide ((12 ≤ continuous ∧ rest < 8) ∨ (16 ≤ aggregate ∧ rest < 10))
def emergencyRun (floodOrUnforeseen couldFinish necessaries : Bool) :=
  floodOrUnforeseen && (couldFinish || necessaries)
def exemptRoute (government waste exclusivelyFederal federalAllows : Bool) :=
  (!(government || waste || exclusivelyFederal), !exclusivelyFederal || federalAllows)

--@ 36658 36668 | 政府或非危险废物车免其他条不免工时，专属联邦工作须另看允许程度 | 12连续与24小时累计16为此前已到界，分别需8或10连续小时合格休息，无紧急例外
theorem restBranch :
    exemptRoute true false false false = (false,true) ∧
    exemptRoute false true false false = (false,true) ∧
    exemptRoute false false true false = (false,false) ∧
    driverRest 12 12 8 = false ∧ driverRest 8 16 8 = true ∧ driverRest 8 16 10 = false := by decide

--@ 36668 | 只核连续工时时遗漏累计禁令的充要区间 | 时数为上一次值勤结束时的记录与随后合格休息，不把三小时中断当作已消除已生禁令
theorem aggregateOmission (cont accum rest : Nat) :
    (driverRest cont accum rest = true ∧ ¬ (12 ≤ cont ∧ rest < 8)) ↔
      16 ≤ accum ∧ rest < 10 ∧ (cont < 12 ∨ 8 ≤ rest) := by
  simp only [driverRest,decide_eq_true_eq]; omega

--@ 36668 | 紧急事件被证明为延误唯一原因的完程与运送必需品为独立路径 | 必需品亦以条首紧急情形为前提，只免本条限制
theorem storm : emergencyRun true true false = true ∧ emergencyRun true false true = true ∧
    emergencyRun true false false = false ∧ emergencyRun false false true = false := by decide

def roadCustody (hasMA violation intoxicated authorizedExaminer : Bool) :=
  ((!hasMA && violation) || (intoxicated && authorizedExaminer))

--@ 36659 | 州驾照在手阻断无证兼违规支路，不阻专任调查员酒驾支路 | 仅法条明列无需令状情形，公路商用车，其他令状例外及宪法条件未判
theorem roadside : roadCustody true true false true = false ∧
    roadCustody true false true true = true ∧ roadCustody false true false false = true := by decide

def loadCheck (uniform insignia loadStop : Bool) (distance : Nat) :=
  (uniform || insignia, (uniform || insignia) && loadStop,
    (uniform || insignia) && decide (distance ≤ 5))
def refusalStop (signaled uniform visible stopped : Bool) :=
  signaled && (uniform || visible) && !stopped

--@ 36660 36661 | 合格州警请求时最近秤五英里与卸货细查地点独立，调查员示停另核外显徽章 | 细查需移出货物，地点限定装卸停靠；仅核调查员未停车分支
theorem scaleDetour : loadCheck false true false 5 = (true,false,true) ∧
    loadCheck true false true 6 = (true,true,false) ∧ refusalStop true false true false = true ∧
    refusalStop true false false false = false := by decide

def farmPermit (principal land properLoads irregular instate : Bool) (filed oath hearing fit rates : Bool) :=
  principal && land && properLoads && irregular && instate && filed && oath && hearing && fit && rates

--@ 36671 36663 | 农业为主有地仍须不定路线及宣誓或书面具结、听证、适格和收费表 | 固定州内有偿合格地块农产及用品，第一条许可路径为可发，听证通知可免
theorem agricultural :
    farmPermit true true true true true true true true true true = true ∧
    farmPermit true true true false true true true true true true = false ∧
    farmPermit true true true true true true false true true true = false ∧
    farmPermit true true true true true true true true true false = false := by decide

def tempCarrier (economical fair noAdequate publicInterest special : Bool) :=
  economical && fair && noAdequate && publicInterest && special
def rateRules (necessary reasonable consistent : Bool) :=
  necessary && reasonable && consistent

--@ 36650 36662 36664 | 特殊短缺下仍受第一条公平政策和费率规范约束，授权规章必须必要合理且与章相容 | 政策一致作为主管认定，限定不当歧视和合理收费维度，非以抽象目的直接定责
theorem temporaryFreight :
    tempCarrier true false true true true = false ∧ tempCarrier true true true true true = true ∧
    tempCarrier true true false true true = false ∧ rateRules true true false = false := by decide

def documentCharge (lessor forHire related controlled refused : Bool) (days : Nat) :=
  (lessor && forHire, if related && controlled && refused then 200 * days else 0)

--@ 36665 36667 | 可检查有偿货运租赁账册不等于拒绝任何资料均按日罚 | 限已适当要求且在掌控内，related须有关公共或合同承运和收费，持续日数独立
theorem leasing (days : Nat) :
    documentCharge true true false true true days = (true,0) ∧
    documentCharge true true true true true days = (true,200*days) := by simp [documentCharge]

def movingAd (household inState printed : Bool) (name number : Bool) :=
  !(household && inState && printed) || (name && number)

--@ 36666 | 州内家庭搬运代理的书面广告须载实际起运授权人名称或商号及规定证号 | 含附属服务，证号按MDPU格式，口头媒介不据此断他法
theorem advertisement : movingAd true true true true false = false ∧
    movingAd true true true false true = false ∧ movingAd true true true true true = true := by decide

def freightFraud (knowing illegalRebate willful device below : Bool) :=
  (knowing && illegalRebate) || ((knowing || willful) && device && below)

--@ 36669 | 明知受违法回扣与故意用虚假手段助人低价运货分别可触发 | 仅第1、2项，限定本章有效运价管辖范围
theorem undercharge : freightFraud true true false false false = true ∧
    freightFraud false false true true true = true ∧ freightFraud false false true true false = false := by decide

def pastDue (government waste : Bool) (billDay workingDays : Nat) (unpaid cash dumpOrder : Bool) :=
  let applies := !(government || waste)
  (applies && decide (7 < billDay), applies && unpaid && decide (15 ≤ workingDays) && (!cash || dumpOrder))

--@ 36670 | 交付后七日账单与寄送后十五日信用期分用日历日及排除周日法休日，现金例外不抵已下达停运令 | 整期已届满，未清偿，限有关机关认定的施工翻斗车停运令，非一般逾期自动发令
theorem cashException :
    pastDue false false 8 14 true false false = (true,false) ∧
    pastDue false false 7 15 true true false = (false,false) ∧
    pastDue false false 7 15 true true true = (false,true) ∧
    pastDue false true 8 16 true false false = (false,false) := by decide

def bostonExemption (certificate permit localService : Bool) :=
  (certificate || permit) && localService

--@ 36672 | 波士顿警察局长另证豁免取决于既有证或许可授权本市业务 | 有偿货运，不免90章独立义务
theorem bostonFreight : bostonExemption false true true = true ∧
    bostonExemption true false true = true ∧ bostonExemption true true false = false := by decide

def sanction (special repeated invalidA offenceA offenceB : Bool) (fine : Nat) :=
  ((offenceA && !invalidA) || offenceB) && !special && decide (fine ≤ if repeated then 200 else 100)

--@ 36673 36674 | 其他条款被宣违宪不会单独改变仍有效违例的默认罚金范围 | 限无独立罚则且其余规定可分，第22条只作法定可分性指示
theorem severed (other : Bool) :
    sanction false false other false true 101 = false ∧ sanction false true other false true 101 = true ∧
    sanction true true other false true 101 = false ∧
    sanction false true true true false 101 = false ∧ sanction false true false true false 101 = true := by
  cases other <;> decide

def permitKind (common contractRole broker licensed asCarrier : Bool) :=
  ((!common || asCarrier) && (!contractRole || asCarrier),!broker || licensed)

--@ 36675 36676 36677 | 收费经纪执照不能代替本人实际承运所需公共承运证或合同承运许可 | asCarrier为按拟经营类别取得相应授权而非任一证通用，排承运人本业等例外
theorem freightBroker : permitKind true false true true false = (false,true) ∧
    permitKind false true false false false = (false,true) ∧
    permitKind false false true false false = (true,false) := by decide

def publishedFreight (filed available : Bool) (tariff actual : Nat) (physical transferFiled : Bool) :=
  (filed && available, (physical && transferFiled) || decide (tariff = actual))
def resale (listed immediate : Bool) (tariff included : Nat) :=
  !(listed && immediate) || decide (tariff = included)

--@ 36678 36679 36682 | 对外费率备案公开不替定价一致，承运人间实物移交例外不自动移入即时转售 | 已发布，表内直达运输无其他返还；比较两种行为，不假定同笔交易
theorem transferAndResale :
    publishedFreight true true 100 95 false true = (true,false) ∧
    publishedFreight true true 100 95 true true = (true,true) ∧
    resale true true 100 95 = false ∧ resale true true 100 100 = true := by decide

def minimumSchedule (days : Nat) (expedited : Bool) (minimum contractFee charged : Nat) :=
  (decide (30 ≤ days) || expedited, decide (contractFee = charged ∧ minimum ≤ charged))

--@ 36683 | 最低价表修改一般三十日起并有正当理由特批，实际金额既须符约也不能低于适用下限 | 非装甲贵重物运输，第二位用届时有效下限，申请加速未必获准
theorem freightSchedule : minimumSchedule 29 false 90 100 100 = (false,true) ∧
    minimumSchedule 29 true 110 100 100 = (true,false) ∧
    minimumSchedule 30 false 90 100 101 = (true,false) := by decide

def outdoorCents (lit secure : Bool) (heightInches : Nat) :=
  if lit && secure && decide (72 ≤ heightInches) then 3500 else 1750

--@ 36680 | 非自愿拖车整24小时户外保管，直接套35美元在何条件下高估 | 非商业乘用车容量9人、警令拖移；仅照明且安全围障至少6英尺才能走全额上限
theorem halfStorage (lit secure : Bool) (height : Nat) :
    outdoorCents lit secure height < 3500 ↔ lit = false ∨ secure = false ∨ height < 72 := by
  cases lit <;> cases secure <;> simp [outdoorCents] <;> split <;> omega

def towingCap (department localVote : Nat) (validVote : Bool) :=
  if validVote then min department localVote else department

--@ 36680 | 警令拖移已有市镇有效投票上限时，不改变部门上限当且仅当地方数值并未更低 | 两层同时筛查，没有市镇高价覆盖州限的结论，不含仓储及加项
theorem towIntersection (state town : Nat) :
    towingCap state town true = towingCap state town false ↔ state ≤ town := by
  simp [towingCap]; omega

/- Construction debt and common carriage in chapter 159. -/
def railwayDebt (authorized fixedPart materials priorNotice : Bool) (laborFiling suit : Nat) :=
  authorized && !fixedPart && (if materials then priorNotice else decide (laborFiling ≤ 30)) &&
    decide (suit ≤ 60)

--@ 36610 36611 36612 36613 36510 | 施工劳动与已用材料都有停供或停工后60日起诉界，劳动另有30日宣誓而材料要事前书面 | 已欠款且向获授权的非铁路业主方供给，排承建全部或指定部分者，书记处及相应262章收费齐
theorem constructionClaims :
    railwayDebt true false false false 30 60 = true ∧ railwayDebt true false false false 31 60 = false ∧
    railwayDebt true false true true 31 60 = true ∧ railwayDebt true false true true 0 61 = false ∧
    railwayDebt true true true true 0 30 = false ∧ railwayDebt true false true false 1 30 = false := by decide

def principalLimit (debt stated : Nat) := min debt stated

--@ 36613 | 声明金额错误本身不灭劳动请求，少报限制本金上限的恰当区间 | 其他要件已过，利息另算，不称当然实收
theorem laborUnderstatement (debt stated : Nat) :
    principalLimit debt stated < debt ↔ stated < debt := by unfold principalLimit; omega

def equalTerms (carrierRate retailRate : Nat) (unfavorable intentional : Bool) :=
  let breach := decide (retailRate < carrierRate) || unfavorable
  (breach,breach && intentional)

--@ 36508 36535 | 同日地同货承运人价格不高仍可能条件较差，故意怠拒另触发给交货方的没收路径 | 普通业务下的非承运人基准，排联邦优先，第二位不含金额计算
theorem freightTerms : equalTerms 100 100 true false = (true,false) ∧
    equalTerms 101 100 false true = (true,true) ∧ equalTerms 99 100 false true = (false,false) := by decide

def badge (serving detective atCompany displayed : Bool) :=
  (serving && !detective, atCompany && displayed)
def employer (official misconduct : Bool) := official && misconduct

--@ 36606 36609 | 侦探豁免执勤佩章，适地佩章只供初步证据，任用企业责任仍须职务不当 | 限依法任用，第二位初证不作终局结论，责任仍同雇员侵权
theorem specialPolice : badge true true true false = (false,false) ∧
    badge true false true true = (true,true) ∧ employer true false = false ∧ employer true true = true := by decide

def trainRemoval (crossedUnpaid refused station authorizedOfficer : Bool) :=
  crossedUnpaid && refused && station && authorizedOfficer
def fareBounds (rail : Bool) (amount : Nat) :=
  if rail then decide (50 ≤ amount ∧ amount ≤ 500) else decide (5 ≤ amount ∧ amount ≤ 20)

--@ 36511 36607 36623 | 铁路公司列车未付移出须加常规客站限制，铁路与客运汽车欺诈罚额区间分离 | 固定已拒付且走铁路警察93条路径，排MBTA专门程序，金额另以欺诈成立为条件
theorem trainStation (dollars : Nat) :
    trainRemoval true true false true = false ∧ trainRemoval true true true true = true ∧
    ¬ (fareBounds true dollars = true ∧ fareBounds false dollars = true) := by
  simp [trainRemoval,fareBounds]; omega

def custodyLocation (arrestTown nextStop passed sameOrNeighbor : Bool) :=
  arrestTown || nextStop || (passed && sameOrNeighbor)
def custodyHours (hours sunday holiday : Nat) :=
  (decide (hours - sunday ≤ 24),decide (hours - sunday - holiday ≤ 24))

--@ 36608 36514 | 特警转交后的羁押地点与第104条到庭时钟有异，非周日法假日只在后者剔除 | 铁路警察依104条拘捕，分别算送达合法羁押地点与到庭，假日不重叠，不从宽钟延长严钟
theorem trainCustody :
    custodyLocation false true false false = true ∧ custodyLocation false false true false = false ∧
    custodyHours 25 0 1 = (false,true) ∧ custodyHours 25 1 0 = (true,true) := by decide

def railSafety (dangerMarked approved unlawful intentional signalDamage : Bool) :=
  (!(dangerMarked && approved),unlawful && intentional && signalDamage)

--@ 36512 36513 | 铁路信号物危险永久标识不合与违法故意损伤信号的要件相互独立 | 前者仅限铁路企业在条定地点使用所列物；标识须显著且方式获准，后者只核损伤
theorem signalProtection :
    railSafety true false false true false = (true,false) ∧
    railSafety true true true true true = (false,true) ∧ railSafety true true true false true = (false,false) := by decide

def regulator (telecom statePublic enumerated exemptProvider : Bool) :=
  let covered := statePublic && enumerated && !exemptProvider
  (covered && telecom,covered && !telecom)
def reservedPower (sec chapter : Nat) :=
  decide ((10 ≤ sec ∧ sec ≤ 26) ∧ ((159 ≤ chapter ∧ chapter ≤ 163) ∨ chapter = 166))

--@ 36509 36517 36515 | 州内公众服务电信与其他分流、法定供给者例外及10至26条权能保留的范围 | 限12条明列并确有必要监督，通信特定市营等例外已具，105条只排所列其他章规定限权
theorem jurisdiction : regulator true true true true = (false,false) ∧
    regulator true true true false = (true,false) ∧ regulator false true true false = (false,true) ∧
    reservedPower 12 166 = true ∧ reservedPower 12 164 = false ∧ reservedPower 27 166 = false := by decide

def thirdParty (separated owned controlled countPay : Bool) :=
  separated && !owned && !controlled && !countPay

--@ 36519 | 电话改约第三方验证须地理独立，间接控制与按确认量计酬独立阻却登记 | 93章109条服务，owned含部分，排其他管理指挥
theorem verification : thirdParty true false false true = false ∧
    thirdParty true false true false = false ∧ thirdParty true false false false = true := by decide

def regulatoryOrder (subject heard inState unjust inadequatePay poorService : Bool) :=
  (subject,subject && heard && inState && (unjust || inadequatePay),subject && heard && poorService)
def recordOrder (vote recommendation order : Bool) := vote || recommendation || order

--@ 36520 36521 36524 36516 | 有权询查不等于已须命令，报酬不足足以触发州内价格路径，服务不适另须响应，建议也记载 | 单一受辖企业，押定部门听后意见和适法范围，无附加例外
theorem rateReview :
    regulatoryOrder true false true true false true = (true,false,false) ∧
    regulatoryOrder true true true false true false = (true,true,false) ∧
    regulatoryOrder true true true false false true = (true,false,true) ∧
    recordOrder false true false = true := by decide

def railwayCourtesy (inUniform onDuty employee emergency approvedCharity blindCert : Bool) :=
  inUniform || onDuty || employee || emergency || approvedCharity || blindCert

--@ 36523 | 指定职业人员穿制服与履职择一，收费慈善减免需批准，盲人登记者有独立路径 | 限铁路对警员等指定职业的前两参数，其他人两者置否，排160章200条等
theorem reducedFare : railwayCourtesy true false false false false false = true ∧
    railwayCourtesy false true false false false false = true ∧
    railwayCourtesy false false false false false true = true ∧
    railwayCourtesy false false false false false false = false := by decide

def abandonment (priorToDecision allIncomeConsidered unfair insufficient : Bool) :=
  (priorToDecision && allIncomeConsidered, unfair || insufficient)

--@ 36525 36521 | 停站前可酌看全部收入，既有听证单项费率是否报酬不足并不由是否行使该裁量决定 | 第一项仅为许可范围中的实际采用，第二位仅在费率程序已具备时判断
theorem revenueEvidence : abandonment true true false false = (true,false) ∧
    abandonment true false false true = (false,true) := by decide

def schedulePresumption (oldFiled changed unjust : Bool) :=
  (oldFiled && !changed, unjust)
def webRate (posted rural approval exempt notice : Bool) :=
  let adapted := posted && (!rural || approval)
  (!adapted, adapted && !exempt && !notice)

--@ 36526 36528 36534 | 州内零售电信合格上网取代19条申表，但非当然免当日电子通知；旧表初证不代替公平审查 | 农村另需批准，排目录援助特则，固定当日变更，价格权限另存
theorem postedTariff : webRate true true false false false = (true,false) ∧
    webRate true true true false false = (false,true) ∧ webRate true false false true false = (false,false) ∧
    schedulePresumption true false true = (true,true) := by decide

def chargeableCalls (listed nonlisted : Nat) := listed + nonlisted - nonlisted - 10

--@ 36529 | 1993年起未列名号码查询既不耗十次额度也不另收费 | 单一住宅线路当月直拨，仅计可能超额次数，排直接免费身份
theorem directoryFree (n hidden : Nat) : chargeableCalls n hidden = n - 10 := by
  simp [chargeableCalls]

def autoCall (generator canDial message optedOut selects : Bool) (disconnect : Nat) :=
  let covered := generator && canDial && message
  (covered && optedOut && selects,covered && decide (5 < disconnect))

--@ 36530 36531 36532 | 已按19C拒接自动拨号者不可被选，五秒释放义务不以登记为前提 | 固定符合随机或顺序号源与存储生成口径，启用机器自动录音系统，时间自被叫挂机起算
theorem dialer :
    autoCall true true true true true 5 = (true,false) ∧
    autoCall true true true false true 6 = (false,true) ∧
    autoCall true true false true true 6 = (false,false) := by decide

def earlyScript (beforeOthers : Bool) (complete second pay : Nat) :=
  (beforeOthers && decide (complete < 60 ∧ complete < pay ∧ second < pay),
    decide (complete < 60 ∧ complete < pay ∧ second < pay))

--@ 36533 36696 | 入户电话推销先闲谈再于首分钟内披露的宽松检测误放充要条件 | 同时属两章，beforeOthers为身份商号商品种类及销售目的先于问候以外话语，完整合并披露固定，无虚假
theorem introductoryRule (beforeOthers : Bool) (first second pay : Nat) :
    earlyScript beforeOthers first second pay = (false,true) ↔
      beforeOthers = false ∧ first < 60 ∧ first < pay ∧ second < pay := by
  cases beforeOthers <;> simp [earlyScript] <;> omega

def telecomIncrease (telecom general : Bool) (publication totalSuspension : Nat) :=
  (telecom && general, decide (21 ≤ publication),decide (totalSuspension ≤ 10))

--@ 36536 | 特定通信一般性涨价强制通知总检察长及听证，登报提前21天与累计暂缓十月分立 | 以监督范围内既有费表变更为前提，后两位均以已进相应程序为条件
theorem increasedRate : telecomIncrease true true 20 10 = (true,false,true) ∧
    telecomIncrease true true 21 11 = (true,true,false) ∧
    telecomIncrease false true 21 10 = (false,true,true) := by decide

def throughRoute (companies : Nat) (adequate connected feasible complaint heard : Bool) :=
  decide (2 ≤ companies) && !adequate && (connected || feasible) && complaint && heard

--@ 36537 | 未有合理直通线路且两线可接续，也可进入命令直通及联合费率的路径 | 有投诉、通知、公开听证，可接续含法定转运方式，不做经济判断
theorem jointRoute :
    throughRoute 2 false false true true true = true ∧ throughRoute 1 false true true true true = false ∧
    throughRoute 2 true true false true true = false := by decide

def railProposal (orderSignal repairs changeReasonable : Bool) :=
  (orderSignal, repairs || changeReasonable, repairs || changeReasonable)
def dutyAdvice (existing recommended courtDischarge : Bool) :=
  (existing && !courtDischarge,existing && !courtDischarge && !recommended)

--@ 36538 36539 36556 36562 | 信号设置命令与改变设施的书面建议、年报收入相区分，建议不解除既有义务 | 第一位主管已命令，维修必要或合理适宜变更按23条成案，另比较误将建议当豁免的假设路径
theorem recommendedOnly :
    railProposal false true false = (false,true,true) ∧ railProposal true false false = (true,false,false) ∧
    dutyAdvice true true false = (true,false) := by decide

def hearingPaths (customers voters : Nat) (official district : Bool) :=
  let hearing := official || decide (20 ≤ customers)
  (hearing,official || decide (20 ≤ voters),hearing && district)

--@ 36540 36541 | 二十客户电信听证与二十选民客运审查不混计，听证涉选区利益还需寄告议员 | 比较两份分别合格书面投诉，无其他听证，两路均另书面通知当事人
theorem districtNotice : hearingPaths 20 19 false true = (true,false,true) ∧
    hearingPaths 19 20 false true = (false,true,false) ∧ hearingPaths 0 0 true false = (true,true,false) := by decide

def inspectScope (necessary used useful occupied properPurpose : Bool) :=
  (necessary && (used || useful),occupied && properPurpose)

--@ 36542 36543 | 公用财产估值可及有用而尚未用者，进入场所另限经营者占用及合法目的 | 监督范围内，估值为执行本章所需，入内主体有授权
theorem appraisal : inspectScope true false true false true = (true,false) ∧
    inspectScope false true false true true = (false,true) := by decide

def crashRules (fatal danger specified : Bool) :=
  (fatal, fatal || specified, fatal || danger, fatal)

--@ 36544 36545 | 危及生命但无人死亡可仅触发检查员调查；死亡还触发就近法医即报、部门24小时报和部门必查 | 受辖客运事故，第二位含部门指定事故类型，第四位仅强制而非裁量
theorem accidentNotice : crashRules false true false = (false,false,true,false) ∧
    crashRules false true true = (false,true,true,false) ∧
    crashRules true false false = (true,true,true,true) := by decide

def doorRisk (permitted notice otherBar : Bool) :=
  (permitted && notice,otherBar || (notice && !permitted))

--@ 36546 | 获准使用车门乘客不因风险自负标记而失损害赔偿资格 | 只问该标记能否作为阻却，不证明侵权成立或未经许可情形
theorem authorizedExit (sign other : Bool) :
    (doorRisk true sign other).2 = other ∧ (doorRisk true sign other).1 = sign := by decide +revert

def complaintPrivacy (employee written defect : Bool) :=
  employee && written && defect
def disclosureBreach (learned told department court byLaw : Bool) :=
  learned && told && !(department || court || byLaw)

--@ 36547 36563 | 书面瑕疵申诉人姓名保密与审查资料披露罚则分立，后者须排指令或法律授权 | 固定雇员向主管机关投诉受辖客运设备，资料是审计所得，罚则例外不自动豁免姓名保密
theorem employeeIdentity :
    complaintPrivacy true true true = true ∧ disclosureBreach true true false true false = false ∧
    disclosureBreach true true false false false = true ∧ disclosureBreach false true false false false = false := by decide

def accounts (alters : Bool) (lead : Nat) (refused unreasonable : Bool) :=
  (!alters || decide (6 ≤ lead),refused || unreasonable)

--@ 36548 36549 | 影响记账的年报变更需期前六月通知，拒绝查账与无理疏于按式记账另触罚 | 前一位仅通知条件，后一位固定铁路和已生效表式，不能以未生效表式制造违反
theorem accountingChange : accounts true 5 false false = (false,false) ∧
    accounts true 6 false true = (true,true) ∧ accounts false 1 true false = (true,true) := by decide

def amendments (day : Nat) := (decide (15 < day),25 * (day - 15))
def referral (violation notice continuingBreach filingFailure : Bool) :=
  (violation && notice && continuingBreach) || filingFailure
def injunctive (actual threatened : Bool) := actual || threatened

--@ 36549 36550 36557 36559 | 限期补正十五日与快运怠报日额、立即移送及威胁行为诉讼区分 | 同属普通承运人的铁路快运，假设请求及命令同日，39条怠报另支不要求先责令其他违法，40条由律师循总检察长监督
theorem amendmentDefault :
    amendments 15 = (false,0) ∧ amendments 17 = (true,50) ∧
    referral true false true false = false ∧ referral false false false true = true ∧
    injunctive false true = true := by decide

def recordInquiry (underScope subpoena verifiedCopy : Bool) :=
  (underScope, underScope && subpoena && verifiedCopy)
def relatedCompany (majority substantialMinority affectsOperations : Bool) :=
  (majority || substantialMinority) && affectsOperations

--@ 36551 36552 | 表决少数实际足以控制亦能纳入关联监督，检查权与依传票要求认证副本分开 | 直接控股关系影响承运营运，文书限定普通承运人的资料，不据关联直接扩张传票
theorem groupBooks : relatedCompany false true true = true ∧ relatedCompany false false true = false ∧
    recordInquiry true false true = (true,false) ∧ recordInquiry true true true = (true,true) := by decide

def railwayAudit (director : Bool) (stock debt capital : Nat) (written chosen : Bool) :=
  (written && (director || decide (50 * stock = capital ∨ 50 * debt = capital)),chosen)

--@ 36553 36554 | 书面申请持恰好五十分之一股票或等值债权足以要求检查及两地登报，不以年度审计启动为前提 | 示例只比较等值与不足，未判断超额持有人；第二位为自主年审已选
theorem mandatoryAudit : railwayAudit false 2 0 100 true false = (true,false) ∧
    railwayAudit false 1 1 100 true true = (false,true) ∧
    railwayAudit false 0 2 100 true false = (true,false) := by decide

def deliverOrder (certified hand sealedMail requiresReply : Bool) :=
  let served := certified && (hand || sealedMail)
  (served,served && requiresReply)

--@ 36555 | 认证件亲递或合格封邮触发立即书面收讫，是否接受遵行仅在另有要求时限期告知 | 适格收件人并已实收，法人另须授权签认
theorem orderDelivery : deliverOrder true false true false = (true,false) ∧
    deliverOrder true true false true = (true,true) ∧ deliverOrder false true true true = (false,false) := by decide

def indemnity (employee requested received accountingOnly : Bool) (repeatOffense : Bool) :=
  (employee && (requested || received) && !accountingOnly, if repeatOffense then 100 else 50)

--@ 36558 | 要求或收取第三方损害担保均可能被禁，仅核算本公司财物例外 | 职员含拟任职，第二位为如成立时罚金上限美元
theorem workBond : indemnity true true false false false = (true,50) ∧
    indemnity true false true false true = (true,100) ∧ (indemnity true true true true false).1 = false := by decide

def publicAppearance (inMA otherState federalBody affectsState deemedDesirable hearingPublic : Bool) :=
  (inMA || otherState || federalBody) && affectsState && deemedDesirable && hearingPublic

--@ 36560 | 外州公听会同样可出席，但须影响本州受辖公共服务且有州利益判断 | 仅立法委员会或公共机关的拟议行动，不论历史ICC请求
theorem interstateHearing :
    publicAppearance false true false true true true = true ∧
    publicAppearance false true false false true true = false ∧
    publicAppearance false false true true false true = false := by decide

def agentBond (citizen resident filed approved : Bool) (sum days : Nat) :=
  decide (days ≤ 30) || (citizen && resident && filed && approved && decide (sum = 2000))

--@ 36565 36575 36583 | 假定第7条所引为前二条时，总代理超过30天须完成适格委任及2000元担保 | 州外协会州内快运，filed含约定送达书及备案，担保有已批准保证人，首月仍有基础义务
theorem generalAgent : agentBond true true true false 2000 30 = true ∧
    agentBond true true true false 2000 31 = false ∧ agentBond true true true true 2000 31 = true ∧
    agentBond true true true true 1999 31 = false := by decide

def expressDiversion (license intentDefraud intentInjure takes uses : Bool) :=
  license && (intentDefraud || intentInjure) && (takes || uses)

--@ 36594 | 针对镇持牌货运者，损害其业务目的与欺诈目的可择一 | 仅列法定取走指令或为执行运输等使用信息，不含普通误收
theorem orderDiversion : expressDiversion true false true true false = true ∧
    expressDiversion true true false false true = true ∧ expressDiversion true false false true false = false := by decide

/- New crossings, ordinary alteration and grade abolition use different paths. -/
def crossingDesign (sameLevel consent notice heard : Bool) :=
  (!sameLevel || consent, sameLevel && consent && notice && heard)

--@ 36572 36573 | 同平面交叉先经同意，附加条件仍须通知听证 | 铁路与轨道交叉，第二位为部门另加限制的程序门槛
theorem tracks : crossingDesign true false true true = (false,false) ∧
    crossingDesign true true false true = (true,false) ∧ crossingDesign true true true true = (true,true) := by decide

def alteration (abolition partialBoston changed : Bool) :=
  (!abolition && partialBoston,!abolition && !partialBoston,!abolition && changed)

--@ 36574 36576 36597 | 涉波士顿一部分即转部门，普通改址可走征用，65至81条内撤除平交不得借用59至64条 | 公共道路，已确定普通改动必要且无其他特别程序，第三位仅第60条路径
theorem ordinaryChange : alteration false true true = (true,false,true) ∧
    alteration false false true = (false,true,true) ∧ alteration true true true = (false,false,false) := by decide

def expensePanel (filedAgreement : Bool) (lead members : Nat) (namedMember : Bool) :=
  filedAgreement || (decide (14 ≤ lead ∧ members = 3) && namedMember)
def juryAward (aggrieved fact : Bool) (days : Nat) := aggrieved && fact && decide (days ≤ 14)

--@ 36577 36578 36579 | 委员会任命听证须至少14日前通知，裁决返院后事实复核最多14日 | 无利害三人含部门指定成员，已备案书面协议选择免设，裁决时钟只适用于实际有裁决者
theorem oppositeFortnights (n : Nat) :
    (expensePanel false n 3 true = true ∧ juryAward true true n = true) ↔ n = 14 := by
  simp [expensePanel,juryAward]; omega

def costRecovery (performed unreasonable affected : Bool) :=
  (performed, !performed && unreasonable && affected)

--@ 36580 | 指定人履行可按分摊追偿，受影响替代方还须无理不履行才可接手 | 第二位仅替代权限，其追偿另以实际完成为限
theorem substitute : costRecovery true false true = (true,false) ∧
    costRecovery false false true = (false,false) ∧ costRecovery false true true = (false,true) := by decide

def gradeProgram (annualDay : Nat) (scheduled heard consent request opportunity : Bool) :=
  (decide (annualDay ≤ 1001),scheduled && heard && consent && (!request || opportunity))

--@ 36581 36584 | 公路部门年度名单最迟十月一日，改变铁路坡度经申请还须专门陈述机会 | 日期为有效月日，固定进入经修订计划及已通知公听；名单准时不替代同意
theorem gradeHearing :
    gradeProgram 1001 true true true true false = (true,false) ∧
    gradeProgram 1002 true true true true true = (false,true) ∧
    gradeProgram 1001 true true false false false = (true,false) := by decide

def sight (left right : Nat) (unnecessary unreasonable : Bool) :=
  decide (150 ≤ left ∧ 150 ≤ right) || (unnecessary && unreasonable)

--@ 36586 | 指定公路撤除平交后两向各150英尺，例外须认定无必要且不合理 | 州道、县道或已请为州道的道路，中心点丈量，不以合计视距替代
theorem sightDistance : sight 151 149 true false = false ∧ sight 150 150 false false = true ∧
    sight 149 149 true true = true := by decide

def agreementOrder (signed hearing approval filed contributes : Bool) :=
  let effective := signed && hearing && approval
  (effective, effective && filed,effective && filed && contributes)
def streetContribution (expense issue approved : Nat) := (expense,decide (issue ≤ approved))

--@ 36595 36588 36587 | 获批协议等效命令，备案才定变更位置，州出资影响征收机关，有轨电车实际出资计财产但非发债额度 | 限双方授权书面完备且需征地，第三位公路部门征地，通常第74条路径经80条特别调整，证券另须批准
theorem agreedLocation :
    agreementOrder true true true false true = (true,false,false) ∧
    agreementOrder true true true true false = (true,true,false) ∧
    agreementOrder true true true true true = (true,true,true) ∧
    streetContribution 80 80 60 = (80,false) := by decide

def damages (publicWay stateHighway late : Bool) :=
  (publicWay && !stateHighway,publicWay && stateHighway,!publicWay,late)
def reviewPayment (requested allWritten : Bool) := requested && !allWritten

--@ 36589 36590 36592 | 普通公路、州道和私路特定损害的首付方不同，逾79章请求期仍可由总检察长参与和解 | 私路限改废、公路限所列损害；全体书面同意排除应请核查金额，不排一般审计
theorem damageAllocation :
    damages true false false = (true,false,false,false) ∧ damages true true true = (false,true,false,true) ∧
    damages false false true = (false,false,true,true) ∧
    reviewPayment true false = true ∧ reviewPayment true true = false := by decide

def overhead (wearSurface stateHighway agreementOtherwise : Bool) :=
  (!agreementOtherwise && !wearSurface,!agreementOtherwise && wearSurface && stateHighway,
    !agreementOtherwise && wearSurface && !stateHighway)

--@ 36591 36595 | 公路跨铁的桥梁结构与铺面默认维修责任有别，第80条协议可另定 | 第一位铁路公司负责上部结构，后二位为州与市镇负责铺面，均仅记录缺省路径
theorem bridgeParts : overhead false true false = (true,false,false) ∧
    overhead true true false = (false,true,false) ∧ overhead true false false = (false,false,true) ∧
    overhead true true true = (false,false,false) := by decide

def gradeRelief (enforce order unlawful : Bool) := (enforce,order && unlawful)

--@ 36593 | 高等法院衡平执行可及协议，最高司法法院审查部门命令仅及违法范围 | 只核65至82条法定分工，非一般上诉
theorem courtRoles : gradeRelief true false true = (true,false) ∧ gradeRelief true true false = (true,false) ∧
    gradeRelief false true true = (false,true) := by decide

def bridgeReview (months : Nat) (request certified failed bound : Bool) :=
  (request || decide (24 ≤ months),certified && failed && bound)

--@ 36598 36599 36600 | 工程检查依请求或每两年，主管通知听证后决定必要维修，合理时间未履可申请执行 | certified含适格请求、通知、听证、决定送达，bound为已有法定协议或裁判义务，另一适格方申请
theorem bridgeOrder :
    bridgeReview 12 true false true true = (true,false) ∧
    bridgeReview 23 false true true true = (false,true) ∧
    bridgeReview 24 false true true false = (true,false) := by decide

def benefitSociety (members residents : Nat) (directors bylaws annual : Bool) :=
  let create := decide (7 ≤ members ∧ members < 2 * residents)
  (create,create && directors,bylaws && annual)

--@ 36601 36602 36603 | 七名合资格职工组互助社须过半州民，铁路公司共同创立另须董事会表决，年度申报不替章程批准 | 限本州法铁路企业，未走事后受邀加入，另无补报要求
theorem railRelief :
    benefitSociety 7 4 false true true = (true,false,true) ∧
    benefitSociety 8 4 true true true = (false,false,true) ∧
    benefitSociety 8 5 true false true = (true,true,false) := by decide

/- Physical access and public health. -/
def restroom (condition device documented : Bool) (staff : Nat)
    (normallyPublic evidentRisk immediatePublic : Bool) :=
  (condition || device) && documented && decide (3 ≤ staff) &&
    !normallyPublic && !evidentRisk && !immediatePublic
def restroomBoth (condition device documented : Bool) (staff : Nat)
    (normallyPublic evidentRisk immediatePublic : Bool) :=
  condition && device && documented && decide (3 ≤ staff) &&
    !normallyPublic && !evidentRisk && !immediatePublic

--@ 44586 | 员工洗手间准入的疾病或造口器具若误译为且，精确漏掉其他条件具备且两支不同的请求 | 正常营业、合法在场、设员工设施，医生书面材料覆盖所主张事实，风险含顾客健康安全和场所保安，供比较而非实务误码
theorem accessXor (condition device doc : Bool) (staff : Nat) (regular risk near : Bool) :
    restroom condition device doc staff regular risk near ≠ restroomBoth condition device doc staff regular risk near ↔
      condition ≠ device ∧ doc = true ∧ staff ≥ 3 ∧ regular = false ∧ risk = false ∧ near = false := by
  by_cases h : 3 ≤ staff
  · simp only [restroom,restroomBoth,h,decide_true]
    clear h staff
    decide +revert
  · simp [restroom,restroomBoth,h,ge_iff_le]

--@ 44586 | 两类单支及双支、三人与两人、通常开放但暂时无公厕的边界 | 仅比较法定准入条件，不断言使用器具者一定无其他病况，不要求改建设施
theorem employeeRestroom :
    restroom true false true 3 false false false = true ∧
    restroom false true true 3 false false false = true ∧
    restroomBoth true true true 3 false false false = true ∧
    restroom true true true 2 false false false = false ∧
    restroom true true true 3 true false false = false ∧
    restroom false true false 3 false false false = false := by decide

def protection (claimsCondition negligence restricted customer companionEmployee : Bool) :=
  claimsCondition && !negligence && restricted && (customer || !companionEmployee)

--@ 44586 | 三人门槛未达仍可自愿允许，非过失且非开放区域时保护可能独立成立 | 主张合格疾病并实际允许进入非公用设施，已致顾客或同行者损伤，雇员同行另排，未推造口器具自动满足(c)
theorem civilShield :
    restroom true false true 2 false false false = false ∧ protection true false true true false = true ∧
    protection true true true true false = false ∧ protection true false true false true = false ∧
    protection true false true false false = true := by decide

def waterFine (refusal oldBill applicantArrears : Bool) (amount : Nat) :=
  refusal && oldBill && !applicantArrears && decide (10 ≤ amount ∧ amount ≤ 20)

--@ 44569 | 因前住户欠费拒供水的罚金路径取决于现申请人是否在该公司另有欠水费 | 申请人他址欠款亦计，供水公司仅因旧账拒供，金额美元
theorem utilities :
    waterFine true true false 10 = true ∧ waterFine true true true 10 = false ∧
    waterFine true true false 21 = false := by decide

def tenementSpitting (families : Nat) (receptacle witnessed unknownName : Bool) :=
  let violation := decide (5 ≤ families) && !receptacle
  (violation,violation && witnessed && unknownName)

--@ 44570 44571 | 五户合住楼厅非指定容器吐痰，另须当场及不知姓名才有第15条权限 | 适格警员当地管辖，非判其他逮捕事由
theorem spitting : tenementSpitting 4 false true true = (false,false) ∧
    tenementSpitting 5 false true false = (true,false) ∧
    tenementSpitting 5 false true true = (true,true) ∧ tenementSpitting 5 true true true = (false,false) := by decide

def litter (anotherLand permission repeatOffense refuses falseInfo : Bool) :=
  let active := anotherLand && !permission
  (active, if repeatOffense then 15000 else 5500, active && refuses, active && falseInfo)

--@ 44572 44573 | 他地倾倒在同意抗辩成立时不走本罚款分支，拒报与虚报姓名地址分别触发不同后果 | 第一位为排除抗辩后，第二位仅条件上限美元，后两位为适格询问下可无令状拘捕与另罚，刑事程序替代另判
theorem ownerPermission :
    litter true true false false false = (false,5500,false,false) ∧
    litter true false true true false = (true,15000,true,false) ∧
    litter true false false false true = (true,5500,false,true) := by decide

def fineSplit (travelerBin : Bool) (dollars : Nat) :=
  if travelerBin then (0,50 * dollars) else (50 * dollars,0)

--@ 44572 44574 | 两种废物罚款各半却受款方不同，一为保育信托一为事发市镇 | 分别已认定普通第16条与公路旅客桶投家庭垃圾第17条，已缴整美元输入，两坐标仅分配半数美分
theorem wasteFunds (dollars : Nat) (h : 200 ≤ dollars) :
    fineSplit true dollars ≠ fineSplit false dollars ∧
    (fineSplit true dollars).2 = (fineSplit false dollars).1 := by
  simp [fineSplit]; omega

def marine (limit distance : Nat) := decide (distance < min limit 12)

--@ 44580 | 禁烧海域取疆界与十二英里较短距离，不能用并集 | 限明确内部点，边界点不作解释，距岸与当地外界同一直线
theorem marineBounds : marine 8 7 = true ∧ marine 8 10 = false ∧ marine 15 13 = false ∧ marine 15 11 = true := by decide

def lenses (impact unsuitable writtenDirection writtenNotice : Bool) :=
  impact || (unsuitable && writtenDirection && writtenNotice)

--@ 44578 | 抗冲击镜片不适用个别患者须专业认定及两项书面行为 | 医生或验光师，限第一段镜片种类，测试义务另核
theorem optical : lenses false true true false = false ∧ lenses false true true true = true ∧
    lenses false false true true = false := by decide

def thermometer (digitalBattery necessity prescription : Bool) :=
  digitalBattery || necessity || prescription

--@ 44584 | 含汞纽扣电池数字体温计排除，普通零售含汞品医生认定必要或处方择一 | 含网售，仅核销售供应禁令，制造商说明义务另存
theorem digitalThermometer (digital determined prescription : Bool) :
    (thermometer digital determined prescription = true ∧ ¬(determined = true ∧ prescription = true)) ↔
      (determined ≠ prescription ∨ (digital = true ∧ determined = false ∧ prescription = false)) := by
  decide +revert

def vending (residence operation displayed : Bool) := (residence || operation) && displayed

--@ 44585 | 冰淇淋车出售其他预包装食品亦须许可，居住地或拟经营地发证不替前挡展示 | 有效年度许可，已履指纹照片等程序，另有地方要求未计，非当然按日累罚
theorem truckPermit : vending true false true = true ∧ vending false true true = true ∧
    vending true true false = false := by decide

def tobaccoStore (foodPermitRequired primary incidental excludesYouth valid : Bool) :=
  !foodPermitRequired && primary && incidental && excludesYouth && valid
def concentrate (thousandths : Nat) (store bar approved exclusiveUse : Bool) :=
  decide (35000 < thousandths) && !store && !bar && !(approved && exclusiveUse)
def tobaccoFine (prior : Nat) := if prior = 0 then 1000 else if prior = 1 then 2000 else 5000

--@ 44582 44589 44594 | 浓度35边界、专店禁入未满21岁与执照条件影响浓度禁售，跨引第6条分次罚 | 单位每毫升千分之一毫克，第29条成品，批准且仅为批准用途销售的产品排除，另有口味与年龄限制
theorem concentration :
    concentrate 35000 false false false false = false ∧
    concentrate 35001 (tobaccoStore false true true true true) false false false = false ∧
    concentrate 35001 (tobaccoStore false true true false true) false false false = true ∧
    tobaccoFine 0 = 1000 ∧ tobaccoFine 1 = 2000 ∧ tobaccoFine 2 = 5000 := by decide

def tobaccoPaths (age : Nat) (store bar sample : Bool) :=
  (decide (age < 21),sample && !store && !bar)
def paperFine (age previous : Nat) :=
  if age ≥ 21 then 0 else if previous = 0 then 25 else if previous = 1 then 50 else 100
def postedCopies (six sixA cessation : Bool) := six && sixA && cessation

--@ 44594 44595 44596 | 未满21卷纸及烟草分罚，商业免费样品例外不更改年龄禁令，门店须并贴法条与戒烟信息 | 成品与卷纸分案，商业零售或厂家发样，例外不推消费者获准入店
theorem rollingPapers :
    tobaccoPaths 20 false false true = (true,true) ∧ tobaccoPaths 21 true false true = (false,false) ∧
    paperFine 20 1 = 50 ∧ paperFine 21 2 = 0 ∧ paperFine 20 3 = 100 ∧
    postedCopies true true false = false := by decide

def smokingRoom (adequate smokeBlocked snack separateArea outdoorVent : Bool) :=
  adequate && smokeBlocked && (!snack || (separateArea && outdoorVent))

--@ 44583 | 跳蚤市场附设小吃区单有隔烟不足，另核实体隔离与独立外排 | 仅第23条内部指定条件，不取代22条工作场所禁令或地方禁令
theorem snackArea : smokingRoom true true false false false = true ∧
    smokingRoom true true true false true = false ∧ smokingRoom true true true true true = true := by decide

def childPackaging (known nicotineGel childProof accessible soluble integrated : Bool) :=
  known && ((nicotineGel && !childProof) || (accessible && soluble && !integrated))

--@ 44587 | 含尼古丁物的外包装与可接触液体容器自身防童设计为独立门槛 | 已知出售，含可预见接触，完全不可接触的密封预装一次性容器排除，联邦标准合规外给
theorem containerDesign :
    childPackaging true true true true true false = true ∧
    childPackaging true true false false false false = true ∧
    childPackaging true false false false true false = false := by decide

def flavored (nonTobaccoTaste aroma tastelessOnly : Bool) :=
  (nonTobaccoTaste || aroma) && !tastelessOnly

--@ 44588 | 烟草产品可辨非烟草气味无须兼有味觉，只有无感添加资料不足 | 仅characterizing flavor定义，不判广告推定和销售违法
theorem flavorAroma : flavored true false false = true ∧ flavored false true false = true ∧
    flavored false false true = false := by decide

def candyLaw (syrup : Bool) (basisPoints : Nat) (sale transfer foreignMatter injury : Bool) :=
  (syrup && sale && decide (100 < basisPoints), (sale || transfer) && foreignMatter && injury)

--@ 44597 44598 | 夹液糖酒精超过百分之一限销售，异物伤害路径还及赠送 | 糖果，伤害为意图或合理预期，未推一项触发另一项
theorem candyEdge :
    candyLaw true 100 true false false false = (false,false) ∧
    candyLaw true 101 true false false false = (true,false) ∧
    candyLaw false 0 false true true true = (false,true) := by decide

def flavorsRule (taste bar onsite inMA excluded : Bool) :=
  taste && inMA && !excluded && !(bar && onsite)

--@ 44588 44589 44582 | 专卖店浓度例外不排口味禁令，吸烟吧另须限现场消费才能适用口味销售例外 | 适格持牌主体均已独立认定，州内成年消费者购兼具口味与高浓度的电子成品，排94G产品，不含广告
theorem twoTobaccoExceptions :
    concentrate 36000 true false false false = false ∧ flavorsRule true false true true false = true ∧
    concentrate 36000 false true false false = false ∧ flavorsRule true true false true false = true ∧
    flavorsRule true true true true false = false := by decide

def adultAgreement (medical directed patient possession intent : Bool) :=
  !directed && patient && (medical || (possession && intent))

--@ 44593 | 指定住院病人未发生实际交付时，院内持有且有交付目的亦可成立 | medical表示已经给售或递交条列物质，病人有条列情状，医师指示另排
theorem hospitalException : adultAgreement false false true true true = true ∧
    adultAgreement false false true true false = false ∧ adultAgreement true true true false false = false := by decide

def containerSales (listedMatter adulterates forSale knowinglySells : Bool) :=
  listedMatter && ((adulterates && forSale) || knowinglySells)
def foodDelivery (contains sold knowinglyDelivers : Bool) :=
  contains && (sold || knowinglyDelivers)

--@ 44565 44592 | 饮用酒类以销售为目的掺入与明知销售分别可触发，特定含物食品明知交付不以有偿为限 | 仅核原文行为与目的，已属法定产品及成分，不推缺少明示主观词就无过错
theorem prohibitedProducts :
    containerSales true true false false = false ∧ containerSales true true true false = true ∧
    containerSales true false false true = true ∧ foodDelivery true false true = true := by decide

def sample (offered nondestructive applies tenders : Bool) :=
  offered && nondestructive && applies && tenders
def productLimit (toy clothing : Bool) (units : Nat) :=
  if toy then decide (0 < units) else decide ((if clothing then 1 else 10) < units)

--@ 44566 44567 44568 | 含砷检样有无损申请及给价条件，玩具不能引用布料微量排除 | 按每平方码百分之一格令计合格衣料与另料，玩具仅以阳性表有含量，排除条列防虫品，固定销售
theorem sampleAccess :
    sample true true true false = false ∧ sample true true true true = true ∧
    productLimit true false 1 = true ∧ productLimit false true 1 = false ∧
    productLimit false true 2 = true ∧ productLimit false false 2 = false := by decide

def dangerousDistribution (covered inPublic fromHouse : Bool) :=
  covered && (inPublic || fromHouse)
def carelessPlacement (negligent malicious people domesticAnimal : Bool) :=
  (negligent || malicious) && (people || domesticAnimal)

--@ 44590 44591 | 公共通道与逐户派送均可进入危险包装物禁令，另一灭鼠药规范及于家养动物风险 | 单核指定包装分发及危险地点放置，后者限定针对鼠类，不需已伤害
theorem exposure : dangerousDistribution true false true = true ∧
    dangerousDistribution true true false = true ∧ carelessPlacement true false false true = true ∧
    carelessPlacement false false true true = false := by decide

def sellerRecords (minor covered id signed deterrent : Bool) (months : Nat) :=
  !(minor && covered) || (id && signed && deterrent && decide (6 ≤ months))
def vapors (intent statutoryPurpose anesthesia : Bool) :=
  intent && statutoryPurpose && !anesthesia

--@ 44576 44577 | 合格产品售未成年人另需识别登记、有效防范及末次记录后六个月留存，不取决于买方目的 | 卖方永久装订册供警方检查，另一输出仅限本人吸入目的与医疗麻醉排除
theorem independentSeller :
    sellerRecords true true true true true 5 = false ∧ sellerRecords true true true true true 6 = true ∧
    sellerRecords true true true true false 6 = false ∧ vapors true false false = false ∧
    vapors true true true = false := by decide

def workingAnimal (user owner stolen attacked crimeUser crimeOwner crimeCustodian : Bool) :=
  (user || owner) && (stolen || attacked) && !(crimeUser || crimeOwner || crimeCustodian)
def economicInclude (claim died missing outOfService : Bool) :=
  claim && (died || missing || outOfService)

--@ 44794 | 辅助动物被人窃取或袭击，使用者与所有人可独立请求；第三人照管不阻，照管人同时犯罪则另阻 | user为实际使用的身体障碍者，限(a)首句与受伤时(c)，不据是否在场推共同犯罪
theorem thirdPartyCare (u o theft attack uc oc : Bool) :
    workingAnimal u o theft attack uc oc false ≠ workingAnimal u o theft attack uc oc true ↔
      (u || o) = true ∧ (theft || attack) = true ∧ uc = false ∧ oc = false := by decide +revert

--@ 44794 | 辅助动物获归还不必然排除等训替代成本，能否重返服务另判 | 有效请求成立，死亡、未归、受伤无法重返任一均进入强制列入路径，不穷尽其他损害
theorem workingLoss :
    economicInclude true false false true = true ∧ economicInclude true false true false = true ∧
    economicInclude true true false false = true ∧ economicInclude true false false false = false ∧
    economicInclude false false false true = false := by decide

def competingMeasures (value vetBills trainedReplacement : Nat) :=
  (3*value,vetBills + trainedReplacement)

--@ 44793 44794 | 不法故意带走他人辅助犬且未返还，三倍价值与兽医及等训替代两项和的大小分界 | 假设两路径事实均满足且无犯罪排除，限主人诉，后者仅列入项，未判重叠救济叠加择一或估值依据
theorem replacementCosts (value veterinary trained : Nat) :
    (competingMeasures value veterinary trained).1 < (competingMeasures value veterinary trained).2 ↔
      veterinary > 3*value ∨ 3*value - veterinary < trained := by
  unfold competingMeasures; simp; omega

def returnAnimal (hours : Nat) (reported returned : Bool) :=
  decide (48 < hours) && !(reported || returned)

--@ 44793 | 走失动物收留超过四十八小时未依规报送的分支与恶意三倍价值请求不同 | 报告、送交均指最近主管机关且含规定信息，未判断另有无权窝藏
theorem animalClock : returnAnimal 48 false false = false ∧ returnAnimal 49 false false = true ∧
    returnAnimal 49 true false = false := by decide

def stableExits (city sprinklers above : Bool) (ground total : Nat) :=
  (!city && !sprinklers && above,
   city && !sprinklers && (above || decide (6 < ground)),
   city && !sprinklers && decide (15 < total))
def noFlame (exits guard fireRoom : Bool) := (exits || guard) && !fireRoom

--@ 44795 44796 44797 44798 | 乡镇二层与城市首层七匹以上的双出口义务分流，城市十六匹以上另须守卫，明火限制引用其一 | 无自动喷淋，城市双出口还须批准且每周逐匹逐出口使用，防火房间例外限点燃烟具
theorem stableLevels :
    stableExits false false true 0 1 = (true,false,false) ∧
    stableExits true false false 6 6 = (false,false,false) ∧
    stableExits true false false 7 7 = (false,true,false) ∧
    stableExits true false false 16 16 = (false,true,true) ∧ noFlame true false false = true ∧
    noFlame true true true = false := by decide

def bucketFloor (blocks water sand : Nat) := decide (4*blocks ≤ water ∧ blocks ≤ sand)

--@ 44796 44799 | 城市无喷淋马厩逐层备桶要求不能靠全楼加总替代 | 两层各恰一千平方英尺且均有马匹，标识可及专用盛满，86A尾句限定城市
theorem twoFloors (w s : Nat) (hw : w ≤ 8) (hs : s ≤ 2) :
    bucketFloor 2 8 2 = true ∧ bucketFloor 1 5 0 = false ∧ bucketFloor 1 3 2 = false ∧
      ((bucketFloor 1 w s = true ∧ bucketFloor 1 (8-w) (2-s) = true) ↔ w = 4 ∧ s = 1) := by
  simp [bucketFloor]; omega

def fireOrder (danger hand posted refuses unreasonable : Bool) (days : Nat) :=
  if danger && (hand || posted) && (refuses || unreasonable) then 10 * days else 0

--@ 44800 44801 | 城市马厩消防整改可亲递或显著张贴，拒绝或不合理怠于履行逐日上限从送达后计 | 适格机关已发现危险发令，按持续完整日，不与86至86D直接违法罚金合并
theorem stableOrder (days : Nat) :
    fireOrder true false true true false days = 10*days ∧
    fireOrder true false false true false days = 0 ∧
    fireOrder true true false false false days = 0 := by simp [fireOrder]

def bodyTransfer (authorized intentional aid purchased tradeIntent : Bool) :=
  (!authorized && (intentional || aid),purchased || tradeIntent)

--@ 44758 44759 | 未获授权且明知协助迁出与遗体买卖或以交易为目的持有分列 | 仅遗体，intentional为故意实施迁出，aid含明知，排其他授权
theorem separateBodies : bodyTransfer false false true false false = (true,false) ∧
    bodyTransfer false false false true false = (false,true) ∧
    bodyTransfer true true false false false = (false,false) := by decide

def monumentRemoval (intentional accepts repair team regulations : Bool) :=
  intentional && !(accepts && repair && team && regulations)
def markerSale (stolen shouldKnow sell receive plan dispose returned : Bool) :=
  let known := stolen && shouldKnow
  (known && sell, known && ((receive && !plan) || (dispose && !returned)))

--@ 44760 44761 44762 | 经地方接受且团队合资格的修复拆除可排73条，另对被盗纪念标记收存看返还意图、处置看实际返还 | 固定故意移除属于条列物，team含三条件，纪念标记限指定身份，返还对象合格，销售含未遂
theorem memorialRepair :
    monumentRemoval true true true true true = false ∧ monumentRemoval true false true true true = true ∧
    markerSale true true true false false false false = (true,false) ∧
    markerSale true true false true true false false = (false,false) ∧
    markerSale true true false false true true false = (false,true) := by decide

def damagedGround (wrongful residual pathDamage unauthorizedFlowers : Bool) :=
  (wrongful && residual && pathDamage,unauthorizedFlowers)

--@ 44763 44764 | 非先条所涵盖的毁损墓园小径与未授权移走墓花不同 | 无需解释前条所指范围的独立事实，排其他重叠行为
theorem pathways : damagedGround true true true false = (true,false) ∧
    damagedGround false true false true = (false,true) := by decide

def publicEasement (enclosed publicUse special priorConsent : Bool) :=
  enclosed && publicUse && !(special || priorConsent)

--@ 44765 32807 | 私人围合墓地上铺公路时，事前权利人同意与特别立法授权各能排除该项违法 | 固定无市镇同意，专取条文共有两路，排百年保护等其他限制
theorem privateWay : publicEasement true true false true = false ∧
    publicEasement true true true false = false ∧ publicEasement true true false false = true := by decide

def workContact (convicted requiredContact : Bool) := convicted && requiredContact
def policeAnimal (intentional mistreat interferes lawful witnessed : Bool) :=
  let breach := intentional && (mistreat || (interferes && lawful))
  (breach,breach && witnessed)

--@ 44766 44767 | 一般虐待罪定罪后接触动物岗位禁令，与故意干扰警犬合法履职的现场逮捕要件不同 | 仅审77条定罪后职业接触；77A另案警犬为机关所有，适格警员，未判其他权限
theorem animalWork :
    workContact true true = true ∧ workContact false true = false ∧
    policeAnimal true false true true false = (true,false) ∧
    policeAnimal true false true true true = (true,true) := by decide

def sponsored (trade educational circus zoo farm : Bool) :=
  trade && !(educational || circus || zoo || farm)

--@ 44768 44772 | 营利招徕展览教育机构可例外，其他企业仍受所列罚金规定 | 限野生动物，排戏剧等其他特则，只计第77B及第79条所指最高罚金，不推其他展览许可
theorem commercialDisplay :
    sponsored true true false false false = false ∧
    (if sponsored true false false false false then 200 else 0) = 200 ∧
    sponsored false false false false false = false := by decide

def foalSale (months : Nat) (withDam horseUnfit : Bool) :=
  (decide (months < 5) && !withDam,horseUnfit)

--@ 44770 44771 | 不满五月马驹私售须伴母，与无法合法役使之马另有独立禁售范围 | 普通私售，排人道与立即处置例外、第78条法定救护用途
theorem youngHorse : foalSale 4 false false = (true,false) ∧ foalSale 4 true true = (false,true) ∧
    foalSale 5 false false = (false,false) := by decide

def showHorse (covered affidavit legalThere ownerResident : Bool) :=
  covered && !(affidavit && legalThere && ownerResident)

--@ 44773 44774 | 两类法定断尾马参展的外州例外，还要求当时所有人为当地合法居民并提交合式宣誓书 | covered已固定按第79A条特定目的和行为，legalThere仅指当时未专门禁止
theorem horseExhibit :
    showHorse true true true false = true ∧ showHorse true true true true = false ∧
    showHorse true false true true = true := by decide

def dogExhibition (vet dogOfficer unhealed certifiedNecessary : Bool) :=
  (unhealed && !vet && !dogOfficer,!certifiedNecessary)

--@ 44778 44779 | 未愈剪耳犬由合法犬管员照管可排初证，展览仍须合理必要认证 | 兽医资格按相应条文不同州别判断，固定实际参展，不从初证推定罪
theorem veterinaryEvidence : dogExhibition false true true false = (false,true) ∧
    dogExhibition false false true true = (true,false) ∧ dogExhibition false false false true = (false,false) := by decide

def takingPet (consent exhibit sellForShow institute : Bool) :=
  !consent && (exhibit || sellForShow) && !institute

--@ 44780 | 未经同意带走宠物意图转售展出亦落入禁止，49A机构依法取得例外 | 猫狗或鸟，限展览而不涉及其他目的
theorem takenPet : takingPet false false true false = true ∧ takingPet false true false true = false ∧
    takingPet true true false false = false := by decide

def ducklings (monthDay count : Nat) (school : Bool) :=
  school || decide (501 ≤ monthDay ∨ 24 ≤ count)
def schoolPet (closed care humane : Bool) := humane && (!closed || care)

--@ 44781 44785 | 商业育种销售幼鸭五月一日前另有24只下限，教学取得不免停课照顾 | 固定未染色不足二月，school是另行教学取得途径，合格公立学校，非展示
theorem springBreak : ducklings 430 23 false = false ∧ ducklings 430 24 false = true ∧
    ducklings 501 23 false = true ∧ schoolPet true false true = false ∧ schoolPet true true true = true := by decide

def crueltyPenalty (prior : Bool) (dollars : Nat) :=
  (decide (100 ≤ dollars),decide (dollars ≤ if prior then 10000 else 5000))

--@ 44782 44783 | 第80E罚金明示下限与80E½按次上限不能互换 | 不同禁止行为已各自成立，只比罚金明示端点，不处理刑种选择
theorem monetaryBounds : crueltyPenalty false 99 = (false,true) ∧
    crueltyPenalty false 5001 = (true,false) ∧ crueltyPenalty true 5001 = (true,true) := by decide

def animalPrize (skill chance husbandry : Bool) := (skill || chance) && !husbandry
def birdGame (sport testSkill wildGame : Bool) := (sport || testSkill) && !wildGame

--@ 44784 44802 | 活动物作竞赛奖品的畜牧计划例外与活鸟娱乐射击的野生猎物例外不互通 | 固定真实参与者，两个活动各核本条，不推其他规范豁免
theorem animalGames :
    animalPrize true false true = false ∧ animalPrize false true false = true ∧
    birdGame false true true = false ∧ birdGame true false false = true := by decide

def collisionReport (prompt owner keeper localPolice : Bool) :=
  prompt && (owner || keeper || localPolice)
def rentalDog (business fee temporary service foster : Bool) :=
  business && fee && temporary && !(service || foster)

--@ 44786 44787 | 寄养免租犬经营禁令，机动车撞伤犬后仍可向保管人即时报告 | 临时有偿且知情，排另列工作犬等例外，碰撞已伤犬，不推医疗费用上限适用于民事
theorem fosterDog :
    rentalDog true true true false true = false ∧ rentalDog true true true false false = true ∧
    collisionReport true false true false = true ∧ collisionReport false true true true = false := by decide

def railConfinement (priorHours rest hours : Nat) (prevented adequateCar : Bool) :=
  !prevented && !adequateCar && decide (28 < (if 5 ≤ rest then 0 else priorHours) + hours)
def careDays (noticeDays untilOwner : Nat) := min 60 (min noticeDays untilOwner)

--@ 44788 44789 | 转接铁路卸载休息不满五小时不重置28小时，执法照管另从通知算至接管且至多60日 | 休息另有饮水饲喂，风暴事故确实阻碍及车内实际足额条件例外，照管以前已依法拘捕为前提
theorem connectingRail :
    railConfinement 16 4 13 false false = true ∧ railConfinement 16 5 13 false false = false ∧
    railConfinement 16 4 13 true false = false ∧ careDays 73 64 = 60 ∧ careDays 40 9 = 9 := by decide

def inspectorWarrant (cause afterSunset speciallyAuthorized exhibition : Bool) :=
  cause && (!afterSunset || speciallyAuthorized || exhibition)
def mustProsecute (known : Bool) (sectionNum : Nat) :=
  known && decide (77 ≤ sectionNum ∧ sectionNum ≤ 81)

--@ 44790 44791 44803 | 一般虐待搜查令与特定斗兽展搜查令的夜间文字不同，执法人员追诉义务限明列条段 | 法院合理事由成立且有适格投诉，另保留宪法和一般程序，第84条仅整数条号例
theorem judicialSearch :
    inspectorWarrant true true false false = false ∧ inspectorWarrant true true false true = true ∧
    inspectorWarrant true true true false = true ∧
    mustProsecute true 81 = true ∧ mustProsecute true 82 = false := by decide

def eventActions (criminalOfficer municipalAnimal expressAgent leagueAgent : Bool) :=
  (criminalOfficer || expressAgent || leagueAgent,criminalOfficer || expressAgent || municipalAnimal)
def eventTiming (hours sun holiday : Nat) := decide (hours - sun - holiday ≤ 24)

--@ 44803 44804 44806 | 斗兽特别持令人员与无令条文列举不同，任一路拘捕后均有扣除周日法假的24小时上限 | 第一位固定警察持合格搜查令，第二位仅核人员列举，expressAgent为保护动物协会特警，不论无令进入合宪性
theorem personnel :
    eventActions false true false false = (false,true) ∧ eventActions false false false true = (true,false) ∧
    eventTiming 27 0 3 = true ∧ eventTiming 27 0 2 = false := by decide

def animalJudgment (notice heard found : Bool) (delay bond : Nat) (executed : Bool) :=
  let forfeited := notice && heard && found
  (forfeited,forfeited && decide (delay ≤ 24 ∧ bond = 200) && !executed)
def expenseAllowance (necessary ordered : Bool) := necessary && ordered

--@ 44807 44808 44810 | 没收判决后24小时内还须尚未执行及二百元具保，必要照管费为另行可准许 | 已申请且听审认定指定动物，受损所有人，保人足额，扣押后安置另判，费用有独立决定
theorem forfeitureAppeal :
    animalJudgment true true true 20 200 true = (true,false) ∧
    animalJudgment true true true 24 200 false = (true,true) ∧
    animalJudgment true true true 25 200 false = (true,false) ∧ expenseAllowance true false = false := by decide

def fightLiability (promotes breeds intendsOffspring preparations present intendsAttend : Bool) :=
  (promotes || (breeds && intendsOffspring),preparations && present && intendsAttend)

--@ 44811 44812 | 推广展览或以指定后代目的饲养，与筹备场所在场且欲出席不同 | 仅第94(ii)(iv)与95筹备分支，无其他参与，不据在场推定意图
theorem presence : fightLiability false false false true true false = (false,false) ∧
    fightLiability false false false true true true = (false,true) ∧
    fightLiability false true true false false false = (true,false) := by decide

/- 207 CMR. Effective exceptions are inputs, not automatic results of a request. -/
def petition207 (interested signed text statuteOverride : Bool) :=
  (interested && signed && text,!statuteOverride && !(interested && signed && text))
def ruleWaiver (own request publicInterest cause : Bool) :=
  (own || request) && publicInterest && cause

--@ 9051 9096 9098 | 制定规章的适格签字附文请求走特别程序，个案豁免还须公共利益及正当理由 | 仅固定有合格请愿的首项样本，第二项对照普通裁判程序，豁免有裁量
theorem rulePetition :
    petition207 true true true false = (true,false) ∧ ruleWaiver false true true false = false ∧
    ruleWaiver true false true true = true := by decide

def partyEntry (during opportunity permitted : Bool) (lead : Nat) :=
  if during then opportunity && permitted else decide (7 ≤ lead)
def pastService (appearedLater requested : Bool) := !appearedLater || requested

--@ 9053 9055 | 参加申请通常提前七日，开庭中申请改须异议机会和允许，后参加者请求补给卷件 | 合格书面申请，公告无另定；对照原参加者须正常送达，无负担救济
theorem participation : partyEntry false false false 7 = true ∧ partyEntry true false true 0 = false ∧
    partyEntry true true true 0 = true ∧ pastService true false = false ∧ pastService true true = true := by decide

def pleadingForm (provided used possibleContents : Bool) :=
  if provided then used else possibleContents
def hearingConference (required discretionary conference recorded : Bool) :=
  (required || discretionary,!conference || recorded)

--@ 9054 9056 9057 | 指定起始文书格式优先，法定听证不能取决于酌定，庭前会议一经召开须入记录 | 无表时按可行范围含规定资料，第二位核会议结果
theorem pleadingCalendar : pleadingForm true false true = false ∧ pleadingForm false false true = true ∧
    hearingConference true false true false = (true,false) ∧ hearingConference false true false false = (true,true) := by decide

def consolidate (law fact repetitive unreliable : Bool) :=
  (law || fact, repetitive || unreliable)

--@ 9058 9059 | 共同法律或事实问题可合并听审，但重复累赘或不可靠证据排除独立 | 主动或适格动议，不推必须合并，证据排除未穷尽特权
theorem combinedEvidence : consolidate true false true false = (true,true) ∧
    consolidate false true false false = (true,false) ∧ consolidate false false false true = (false,true) := by decide

def finalPackage (opinion reasons served rights limits : Bool) :=
  opinion && reasons && served && rights && limits

--@ 9061 9062 9055 | 最终决定与理由均须送各方，告知上诉资格不等于也告知期限 | served指1.05合规送达，权利依25章5条
theorem serviceBundle : finalPackage true true false true true = false ∧
    finalPackage true true true true false = false ∧ finalPackage true true true true true = true := by decide

def rulings (briefFiled beforeLimit : Bool) := (beforeLimit,briefFiled && beforeLimit)

--@ 9060 | 误将提交书状当作依期请求裁定必需条件，恰误排按期但未交书状者 | 当事人，使用指定书状期，只据1.10(1)(3)
theorem briefing (filed timely : Bool) :
    rulings filed timely = (true,false) ↔ timely = true ∧ filed = false := by decide +revert

def cableNotice (request before atAgreement phone clearComplaint : Bool) :=
  ((if request then before else atAgreement),phone && clearComplaint)

--@ 9063 9065 | 订约前已索取计费说明时拖至订约不足，后续账单另须显著电话和投诉说明 | 假设计费说明书面且内容齐，限账单10.03(1)(a)电话项
theorem billNotice : cableNotice true false true true true = (false,true) ∧
    cableNotice false false true true false = (true,false) := by decide

def cableAdvance (months : Nat) (voluntary : Bool) := voluntary || decide (months ≤ 2)
def downgradeFee (totalDisconnect relevantChange : Bool) (since : Nat) :=
  !totalDisconnect && !(relevantChange && decide (since ≤ 30))

--@ 9066 9068 | 预付可自愿超过两个月，降档收费在相关涨价等通知后三十日内受排除 | 无较严许可，预付从服务期末回算，第一日起算，假设费用合理且与成本相关
theorem changes : cableAdvance 3 false = false ∧ cableAdvance 3 true = true ∧
    downgradeFee false true 30 = false ∧ downgradeFee false true 31 = true ∧
    downgradeFee true false 40 = false := by decide

def arrears (dueAge sinceDefault sinceMail : Nat) (disputed lateLetter separateAfter : Bool) :=
  let delinquent := decide (30 ≤ dueAge) && !disputed
  (delinquent && lateLetter && decide (8 ≤ sinceDefault),delinquent && separateAfter && decide (8 ≤ sinceMail))

--@ 9067 9069 | 同一欠款滞纳与断线两段八工作日分别从逾期及另函寄出起算，及时争议部分受保护 | 唯一未付为争议部分时争议期仍在且无争议余额已按期付，其他情形假定全未付，账单到期至少寄出后五工作日
theorem distinctNotices :
    arrears 46 10 7 false true true = (true,false) ∧ arrears 46 10 8 false true true = (true,true) ∧
    arrears 46 10 8 true true true = (false,false) ∧ arrears 46 10 8 false false true = (false,true) := by decide

def complaintReview (undisputedDay investigationBusiness petitionDay : Nat)
    (exhausted signed : Bool) :=
  (decide (investigationBusiness ≤ 30),decide (undisputedDay ≤ 30 ∧ petitionDay ≤ 30) && exhausted && signed)

--@ 9069 | 三个三十日分属无争议款、调查答复工作日与终局后请愿；部门审理须合意签署 | 消费者不服调查，已登记投诉，petitionDay自视为终局时起，exhausted为先用一切可用地方机制
theorem cableReview :
    complaintReview 30 30 30 true false = (true,false) ∧
    complaintReview 30 31 30 true true = (false,true) ∧ complaintReview 31 30 20 true true = (true,false) := by decide

def cableInterest (months refundDays : Nat) :=
  (if 6 ≤ months then months else 0,decide (refundDays ≤ 30))

--@ 9070 | 押金持满半年后按年7%自收取起计而非仅算超过月数，退设备后三十日返还 | 只返回计息整月及退期判断，本金不超设备成本，计息细则未推
theorem sixMonths : cableInterest 5 29 = (0,true) ∧ cableInterest 6 31 = (6,false) ∧
    cableInterest 7 30 = (7,true) := by decide

def carrierChange (doingBusiness maSubscriber everyService valid : Bool) :=
  doingBusiness && maSubscriber && (!everyService || !valid)
def negotiate (elected bothSigned filed : Bool) (days : Nat) :=
  elected && bothSigned && filed && decide (days ≤ 90)

--@ 9078 9079 9081 9082 | 州内电话顾客每类已售服务都要依据，具形式证据仍可能因违法取得成未经授权改约 | 限IXC或LEC，valid为机关认定的取得无瑕疵；选非正式机制后90日内达成双方签字备案，未推部门接受
theorem carrierConsent :
    carrierChange true true false true = true ∧ carrierChange true true true false = true ∧
    carrierChange true false false false = false ∧ negotiate true true false 60 = false ∧
    negotiate true true true 90 = true := by decide

def carrierUpdate (days : Nat) (exceptionGranted : Bool) := exceptionGranted || decide (days ≤ 10)

--@ 9083 9085 | 运营者识别信息变更十工作日通知与有效例外的差距 | 身份资料适用，豁免仅限规章并已授予
theorem updateWindow (n : Nat) :
    carrierUpdate n false ≠ carrierUpdate n true ↔ 10 < n := by
  rw [ne_eq,Bool.eq_iff_iff]; simp [carrierUpdate]

def expedited (registered ma requestCopied : Bool) (days : Nat) :=
  registered && ma && requestCopied && decide (days ≤ 5)

--@ 9086 9087 9088 | 州内竞争电信运营商被申请人请求加速须送达后五日内并同时同式抄送各方 | 已登记主体、正式投诉且请求材料齐全，日数按适用计时规则折算，非当然入列
theorem quickDocket : expedited true true false 5 = false ∧ expedited true true true 6 = false ∧
    expedited true true true 5 = true := by decide

def acceleration (answerDay : Nat) (relevant held furnished : Bool) :=
  (decide (answerDay ≤ 7), !held || !relevant || furnished,answerDay+9,answerDay+9-2)

--@ 9090 9091 9092 | 加速答辩七日、全量重要受控资料、其后九日会议和会前二日追加取证分开 | 以送达为零，固定答辩日及无顺延，材料含数据和实物
theorem extraDiscovery (day : Nat) :
    (acceleration day true true false).2.1 = false ∧
    (acceleration day true true false).2.2.2 = day + 7 ∧
    acceleration 7 true true true = (true,true,16,14) := by
  simp [acceleration]

def hearingAppeal (hearing recommended appeal response : Nat) (good exceptionGranted : Bool) :=
  (decide (31 ≤ hearing ∧ hearing ≤ 34 ∧ recommended ≤ 52),
    exceptionGranted || good || decide (appeal ≤ 5 ∧ response ≤ 3))

--@ 9093 9094 9095 | 加速听证和建议决定从立案算，上诉和答复另从相应文书起，晚到有清楚有力理由或明确豁免另核 | 第二位仅排本条逾时失效，不认必然受理，仅假定具体时限可依法豁免
theorem appealTime :
    hearingAppeal 34 52 5 3 false false = (true,true) ∧
    hearingAppeal 35 52 6 3 false false = (false,false) ∧
    hearingAppeal 31 52 5 4 true false = (true,true) ∧
    hearingAppeal 31 52 6 4 false true = (true,true) := by decide

def exchangeNotification (exchange resale : Bool) (oldLead newLead : Nat) (annual : Bool) :=
  !(exchange || resale) || (decide (oldLead ≤ 60 ∧ newLead ≤ 60) && annual)

--@ 9108 9109 9111 | 本地交换及转售自动拨号拒接名单新老用户均需60日内通知但分别从服务起及计划核准起算 | 第37章专用名单，非201 CMR销售名单，另要求此后至少每年一次
theorem notificationPlans : exchangeNotification false true 60 61 true = false ∧
    exchangeNotification true false 61 60 true = false ∧ exchangeNotification true false 60 60 true = true ∧
    exchangeNotification false true 60 60 false = false := by decide

def transferCable (control affiliates : Bool) (fcc394 : Bool) (fee : Nat) :=
  let transfer := control && !affiliates
  (transfer,!transfer || (fcc394 && decide (fee = 100)))
def transactionReview (outsideFactors changes : Bool) :=
  !outsideFactors && !changes

--@ 9112 9113 9115 | 共同控制转让例外、表394及百元申请费、受让人四方面封闭审查分开 | 限控制得失已确定，关联含间接或母子；审查不借机重谈条款，不推转让许可
theorem cableTransfer :
    transferCable true true false 0 = (false,true) ∧ transferCable true false true 99 = (true,false) ∧
    transferCable true false true 100 = (true,true) ∧ transactionReview false true = false := by decide

def cableLetter (days : Nat) (denied reasons heard : Bool) :=
  (decide (days ≤ 10) && (!denied || reasons),heard && denied)

--@ 9116 9117 | 表394最终行动十日内报部门，拒绝另须详述理由，受损者上诉听后裁量 | 限受损转让申请人依166A章14条上诉，第二位仅所选拒绝案且已受理
theorem tenDayNotice : cableLetter 10 true false true = (false,true) ∧
    cableLetter 11 false false false = (false,false) ∧ cableLetter 10 true true true = (true,true) := by decide

def cableStart (record publicInspection : Bool) (days : Nat) (form statute : Bool) :=
  (!record || publicInspection,decide (days ≤ 90),form && statute)

--@ 9099 9101 9102 | 启动初许可证程序，属公开记录供查阅、截止后90日报告与最终实质合规分别核 | record已由公开记录法确认，form与statute分别指表格要求及166A章3至5条
theorem initialLicenses : cableStart true false 90 true true = (false,true,true) ∧
    cableStart true true 91 true false = (true,false,false) := by decide

def renewal (hearing grant written denialAppeal : Bool) :=
  (hearing, !grant || written, !grant && denialAppeal)

--@ 9103 9104 9107 | 有线电视续证准驳均须先公听，准予同时发书面说明，受损拒绝申请人可上诉 | 公听含事前公告，固定拒绝属3.06(3)，须满足联邦546条，此处未全核
theorem renewalFork : renewal false true false false = (false,false,false) ∧
    renewal true false false true = (true,true,true) ∧ renewal true true true false = (true,true,false) := by decide

def cableAmend (prior post : Nat) (aggrieved written : Bool) :=
  (decide (30 ≤ prior),aggrieved && written && decide (post ≤ 30))

--@ 9105 9106 | 无当地报纸时公开评论前至少30日张贴，受损方在采纳后30日内书面投诉 | 两个不同基准日，调查和听证酌定
theorem thirtyDays : cableAmend 29 30 true true = (false,true) ∧
    cableAmend 30 31 true true = (true,false) ∧ cableAmend 30 30 true true = (true,true) := by decide

/- Private purchases or leases of a new customized wheelchair. Month arithmetic is external.
   For these proofs dates are comparable valid YYYYMMDD dates; the exact lawful last day is given. -/
def chairGate (paid : Nat) (dealerClaims : Bool) (attempts outDays : Nat) :=
  decide (0 < paid) && dealerClaims && decide (4 ≤ attempts ∨ 30 ≤ outDays)

--@ 8061 8062 | 私购或私租有自付部分时，同一重大缺陷四次修理机会与保修失用累计三十日各自足以过对应陈述门槛 | 金额正数，dealerClaims为消费者已具备其他声明含补救期，时段符合保护期，不判真实退赔
theorem attemptsOrDays :
    chairGate 1 true 4 0 = true ∧ chairGate 1 true 0 30 = true ∧
    chairGate 1 true 3 29 = false ∧ chairGate 0 true 4 30 = false := by decide

def filingDates (cutoff stamp postmark : Nat) :=
  (decide (stamp ≤ cutoff ∨ postmark ≤ cutoff),decide (stamp ≤ cutoff))

--@ 8062 8063 | 同日收讫盖章时，及时提交与收到期限不同当且仅当邮戳及时却迟收 | 指定表格齐备、寄给OCABR、非补件，cutoff为接管起十八个月末，排授权例外
theorem chairPostmark (cutoff stamp postmark : Nat) :
    (filingDates cutoff stamp postmark).1 ≠ (filingDates cutoff stamp postmark).2 ↔
      postmark ≤ cutoff ∧ cutoff < stamp := by
  rw [ne_eq,Bool.eq_iff_iff]; simp [filingDates]

--@ 8062 8063 | 若及时提交及收件两关都须过，增加邮戳路径对最终这两关的合取恒无影响 | 同日收讫盖章，未把申请及时当必须受理，未排其他条件
theorem postmarkRedundant (cutoff stamp postmark : Nat) :
    ((filingDates cutoff stamp postmark).1 && (filingDates cutoff stamp postmark).2) =
    decide (stamp ≤ cutoff) := by
  rw [Bool.eq_iff_iff]; simp [filingDates]; omega

--@ 8062 8063 | 在任意候选申请集，改为单看提交及时而丢弃收件关会保持结果当且仅当无及时邮戳迟收件 | 对每份指定候选逐一比较，未认定现实程序曾这样改动
theorem postalFamily (applications : Nat → Nat → Nat → Prop) :
    (∀ c s p, applications c s p → (filingDates c s p).1 = (filingDates c s p).2) ↔
    (∀ c s p, applications c s p → p ≤ c → s ≤ c) := by
  constructor
  · intro h c s p valid hp
    have he := h c s p valid
    have hn : ¬ (p ≤ c ∧ c < s) := fun x => (chairPostmark c s p).mpr x he
    omega
  · intro h c s p valid
    apply Classical.byContradiction
    intro diff
    have hd := (chairPostmark c s p).mp diff
    have hs := h c s p valid hd.1
    omega

--@ 8062 8063 | 2024年1月15日交付的示例，以2025年7月15日为十八月末，当日邮戳次日收与当日收分流 | 假定无顺延，未主张真实申请，日期加月由外部给定
theorem postalExample :
    filingDates 20250715 20250716 20250715 = (true,false) ∧
    filingDates 20250715 20250715 20250714 = (true,true) ∧
    filingDates 20250715 20250718 20250716 = (false,false) := by decide

def manufacturerNotice (priorOpportunity claimed : Bool) (notice : Nat) :=
  (claimed && priorOpportunity,!priorOpportunity && decide (notice ≤ 7))

--@ 8062 8064 | 受理申请时先前已给七工作日最终机会的陈述与受理后通知替代条件不可相互倒推 | 诚实填写且无其他通知，第二位固定实际已受理后七日内寄明文通知触发七工作日，非迟寄当然无效
theorem opportunityOrder :
    manufacturerNotice true true 7 = (true,false) ∧ manufacturerNotice false false 7 = (false,true) ∧
    manufacturerNotice false false 8 = (false,false) := by decide

def chairCalendar (notice hearing decision : Nat) (agree : Bool) :=
  (decide (hearing ≤ 44) && (agree || decide (notice + 21 ≤ hearing)),decide (decision ≤ 45))

--@ 8063 8064 8071 | 从受理日数44日听证与45日书面决定，通常另有受理通知后21日下限 | 无延展，排邮寄听证通知提前10日的独立要求，迟延不当然无效，口头宣布不取代书面
theorem chairHearing :
    chairCalendar 7 27 45 false = (false,true) ∧ chairCalendar 7 27 45 true = (true,true) ∧
    chairCalendar 7 44 46 false = (true,false) ∧ chairCalendar 7 45 45 false = (false,true) := by decide

def wheelDefault (miss sameDay cause : Bool) (showDay : Nat) :=
  let required := miss || sameDay
  (required,required && cause && decide (showDay ≤ 3))
def homeDefault (miss showing cause : Bool) (showDay : Nat) :=
  (miss && showing,miss && showing && cause && decide (showDay ≤ 10))

--@ 8065 8066 8028 8029 | 轮椅当日改期请求转强制缺席处理，家装当日不满足改期先决但缺席认定须实体显示且裁量 | 两类听后正当理由补救分别三与十工作日，家装第二位仅已作缺席决定时可撤
theorem rescheduleDay :
    wheelDefault false true true 3 = (true,true) ∧ wheelDefault false true true 4 = (true,false) ∧
    homeDefault true false true 4 = (false,false) ∧ homeDefault true true true 4 = (true,true) := by decide

def withdrawals (beforeHearingDay settlementFailed consent : Bool) :=
  (beforeHearingDay || settlementFailed,beforeHearingDay || consent)

--@ 8030 8067 | 家装和轮椅听证日前撤回均无偏见，当日撤回后轮椅对方自愿同意可再参加 | 当日均在开庭前有效送达，家装固定非和解撤回且无缺席，未计算重提期限
theorem withdrawConsent :
    withdrawals true false false = (true,true) ∧ withdrawals false false true = (false,true) ∧
    withdrawals false false false = (false,false) := by decide

def chairEvidence (replyLead workOrders : Nat) (ownRecording officialRecording : Bool) :=
  (decide (3 ≤ replyLead ∧ workOrders ≤ 7),!ownRecording && officialRecording)

--@ 8068 8070 | 书面合格请求的回应须会前三工作日，维修商工单另从请求七日，听证仅官方记录 | 双方资料与维修商工单分开，正式副本另可取
theorem evidenceDelivery :
    chairEvidence 3 7 true true = (true,false) ∧ chairEvidence 2 7 false true = (false,true) ∧
    chairEvidence 3 8 false true = (false,true) := by decide

def arbitratorForm (eligible noticeForm personalInterest vetoDemand : Bool) :=
  (eligible && noticeForm,eligible && !personalInterest, vetoDemand && personalInterest)

--@ 8023 8024 8069 | 家装适格通知附利益冲突表，两类仲裁的选择均不需当事人批准，个人利益另障 | 仅常规单人任命，第三位为反对另有实质利益冲突，不推反对即自动撤换
theorem noVeto : arbitratorForm true true false true = (true,true,false) ∧
    arbitratorForm true true true false = (true,false,false) ∧ arbitratorForm true false false false = (false,true,false) := by decide

def awardTimes (chairCorrection chairAppeal homeCorrection homeAppeal : Nat) :=
  (decide (chairCorrection ≤ 14),decide (chairAppeal ≤ 21),
   decide (homeCorrection ≤ 10),decide (homeAppeal ≤ 21))

--@ 8072 8034 | 技术更正申请均不停上诉钟，轮椅14日与家装十工作日更正各自适用 | 轮椅限不服的制造或经销者，上诉从签发算；家装上诉自寄发21日历日，两个更正均从寄发算
theorem correctionNoToll :
    awardTimes 13 22 10 22 = (true,false,true,false) ∧
    awardTimes 15 21 11 21 = (false,true,false,true) := by decide

def damageChoice (beyond fault unrelated repair pay deduct : Bool) :=
  !(beyond && !fault && unrelated) || repair || pay || deduct

--@ 8073 | 非责任方所致、无关缺陷且超正常磨耗的损伤方须三择一 | fault指经销商出租人或制造商责任，限听证前自愿处理，仲裁员已核定扣款另判
theorem repairOrDeduct : damageChoice true false true false false false = false ∧
    damageChoice true false true false false true = true ∧ damageChoice true true true false false false = true := by decide

def warrantyException (copy transferred enforceable consistent repaired : Bool) :=
  copy && transferred && enforceable && consistent && repaired

--@ 8074 | 制造商明保零件仅在五项同时满足时通过排除路径 | 交售时提供副本，已授转且可执行，不抵触法定保修，经销商确保修理；原规转引107(B)照录
theorem dealerRepair : warrantyException true true true true false = false ∧
    warrantyException false true true true true = false ∧ warrantyException true true true true true = true := by decide

def wheelchairPost (sold offered displayed exceptional publicInterest purpose granted : Bool) :=
  (sold || offered || displayed) && !(exceptional && publicInterest && purpose && granted)

--@ 8075 8077 | 仅展示定制轮椅也触发消费者告示，特殊情势和公共利益等不能替代实际豁免 | 州内营业地点，仅假定该项规章义务可被有效豁免，不免独立法定义务
theorem displayOnly :
    wheelchairPost false false true true true true false = true ∧
    wheelchairPost false false true true true true true = false ∧
    wheelchairPost false false true false true true true = true := by decide

def homeConference (unnecessary parties noObjection : Bool) :=
  !(unnecessary || (parties && noObjection))
def homeExhibits (docs inspection : Nat) := (decide (10 ≤ docs),decide (7 ≤ inspection))

--@ 8026 8027 | 预备会的两种免开路径不自动改变会前举证与合理查勘请求提前量 | 业者合理要求，按工作日计，查勘限请求时点
theorem preliminary :
    homeConference false true false = true ∧ homeConference true false false = false ∧
    homeConference false true true = false ∧ homeExhibits 9 7 = (false,true) ∧
    homeExhibits 10 6 = (true,false) := by decide

def homeTimeline (hours : Nat) (needed agree : Bool) (decision payment confirm : Nat) :=
  (decide (hours ≤ 4) || needed || agree,decide (decision ≤ 30),decide (payment ≤ 20),
    decide (21 ≤ confirm ∧ confirm ≤ 30))

--@ 8031 8033 8035 | 家装仲裁听证延长不自动延长结案后决定、邮寄后支付与房主回报时钟 | 超四小时已凭必要性或全体含仲裁员同意延展，后三者工作日，固定房主胜诉且无其他延期
theorem homeAward :
    homeTimeline 5 false true 31 20 21 = (true,false,true,true) ∧
    homeTimeline 5 false false 30 21 20 = (false,true,false,false) := by decide

def tinyUnknown (pt : Nat) (understood : Bool) := decide (pt < 14) && !understood
def plainMinimum (pt : Nat) (plain : Bool) := decide (14 ≤ pt) && plain

--@ 15051 16741 | 保留认证规定时再排除小字且不懂的共同文书对逐份通过结果冗余 | 限两条均适用的首会文件及合取文义，不推93A责任
theorem typeRedundant (pt : Nat) (plain knows : Bool) :
    (plainMinimum pt plain && !(tinyUnknown pt knows)) = plainMinimum pt plain := by
  by_cases h : pt < 14
  · simp [plainMinimum,Nat.not_le.mpr h]
  · simp [tinyUnknown,h]

--@ 15051 16741 | 把合取禁令改成任一即禁，叠加认证规则后只改变十四点以上含本数且浅白但当事人不识语言的文书 | 假想改写，未判定法规真实含义
theorem typeDifference (pt : Nat) (plain knows : Bool) :
    ((plainMinimum pt plain && !(tinyUnknown pt knows)) ≠
     (plainMinimum pt plain && !(decide (pt < 14) || !knows))) ↔
    (14 ≤ pt ∧ plain = true ∧ knows = false) := by
  rw [typeRedundant]
  by_cases h : pt < 14
  · simp [plainMinimum,Nat.not_le.mpr h]
  · cases plain <;> cases knows <;> simp [plainMinimum,Nat.le_of_not_lt h,h]

def alrScope (ordinaryALR nursingOriginal advertise operate maintain : Bool) :=
  if nursingOriginal then advertise || operate || maintain else ordinaryALR
def visitorRefusal (scope danger recorded : Bool) := scope && !(danger && recorded)

--@ 16735 16743 16742 | 普通协助生活住所拒访仅记载无危险仍触发，原许可护理院仅原服务排除，部分场所寻求作此宣传重新纳入且危险要记载 | §71护理院及法定住所，固定拒绝选定来宾，危险及住客和员工，未触发不推准许
theorem refusalExtension :
    visitorRefusal (alrScope true false false false false) false true = true ∧
    visitorRefusal (alrScope false true false false false) true false = false ∧
    visitorRefusal (alrScope false true true false false) true false = true ∧
    visitorRefusal (alrScope false true false true false) true true = false := by decide

def policyDue (existing : Bool) (start : Nat) :=
  if existing then 19941120 else start

--@ 16724 16733 | 1994年10月21日当时已住者可在11月20日给首份政策副本，后入者即使仍在三十日内也须在入住时提供 | 4.11生效次日起算30日无顺延，格式住客及代表或亲属和签收均足，不排年度及请求再供
theorem policyInitial :
    policyDue true 19941018 = 19941120 ∧
    policyDue false 19941022 = 19941022 ∧
    policyDue false 19941210 = 19941210 := by decide

def admissionBars (provider eligible soon becauseSource guarantee designate adjudged : Bool) :=
  (provider && (eligible || soon) && becauseSource,
   guarantee, designate && !adjudged)

--@ 16725 16726 | 即将具资格因预期付款来源被区别对待，协议机构触发该禁因，裁判无能力只解除强制指定代理的这一限制 | 申请人非现领取者，担保与指定均作为入住条件，不推必须收住无款源者
theorem sponsorDemand :
    admissionBars true false true true true true true = (true,true,false) ∧
    admissionBars false false true true true true false = (false,true,true) ∧
    admissionBars true false true false false true false = (false,false,true) := by decide

def rateTopics (initial yearly privateNow ceased changed : Bool) :=
  (initial || yearly || changed,
   ((initial || yearly) && !privateNow) || ceased)

--@ 16727 | 初住或年度到期时的日费项目告知不随私人身份免除，另列的社保覆盖费外服务在结束私人身份时立即补告 | 无项目变更，第二输出限4.05(1)(c)，未涉及两类受领人缺一的解释
theorem separateRates :
    rateTopics true false true false false = (true,false) ∧
    rateTopics false true false false false = (true,true) ∧
    rateTopics false false false true false = (false,true) := by decide

def fundSafeguard (cents : Nat) (resident agent bank petty : Bool) :=
  (resident || agent) && (bank || (decide (cents ≤ 5000) && petty))

--@ 16729 | 财务管理自愿选择中仅用小额现金保管者恰在授权且不超50美元时过两关 | 4.07(4)(5)有效书面授权含范围，固定无其他托管，排强制缴存、专院例外及独立记账要求
theorem pettyLimit (cents : Nat) (resident agent : Bool) :
    fundSafeguard cents resident agent false true = true ↔
      (resident = true ∨ agent = true) ∧ cents ≤ 5000 := by
  simp [fundSafeguard]

def filesDemand (spoken written barred : Bool) (hours lead : Nat) (free : Bool) :=
  ((spoken || written) && !barred && decide (hours > 24),
   decide (lead ≥ 2) && !free)

--@ 16730 | 口头阅卷要求第25小时仍未允许触发，24小时和另法禁止排除，复印预告两工作日仍排法定免费者收费 | 阅卷针对住客自身，复印另设已阅且请求，第二输出限普通社区标准以内可收费途径
theorem fileWindows :
    filesDemand true false false 25 1 false = (true,false) ∧
    filesDemand false true false 24 2 false = (false,true) ∧
    filesDemand true true true 28 2 true = (false,false) := by decide

def dischargeFilters (valid denial exhausted danger attending physician : Bool) :=
  valid && (!denial || exhausted) && (attending || (danger && physician))

--@ 16731 | 护理院危险可令其他医师记载理由替代主治，但不能单独克服支付拒绝下上诉未尽或缺法定理由 | 只读4.09(1)至(3)合取，130 CMR 610.220(A)有效理由给定，医保拒付，通知听证另足，不推准许转院
theorem dischargeRecord :
    dischargeFilters true true false true false true = false ∧
    dischargeFilters true true true true false true = true ∧
    dischargeFilters true true true false false true = false ∧
    dischargeFilters false true true true true true = false := by decide

def copyGaps (annual reasonable requested givenLaw givenPolicies : Bool) :=
  ((annual || reasonable) && !givenLaw, requested && !givenPolicies)

--@ 16737 16738 | 入住后年度法规副本无须索要，合理请求可再触发，行为及服务政策副本另随请求 | 合格协助生活住所及有能力住客，两种索要及交付独立，未计初始交付
theorem separateCopies :
    copyGaps true false false false false = (true,false) ∧
    copyGaps false true true false true = (true,false) ∧
    copyGaps false false true false false = (false,true) := by decide

def arbitrationInfo (oralClause printedClause oralEffect printedEffect rep repTold : Bool) :=
  oralClause && printedClause && oralEffect && printedEffect && (!rep || repTold)

--@ 16740 | 法定代表适用且已完成住客仲裁条款双途径告知时，尚欠口述影响或欠代表披露都不合格 | 限待签含仲裁文件，影响含可能失去陪审与93A法院诉权等全项，代表披露亦含两形式
theorem bothWarnings (oralEffect printedEffect repTold : Bool) :
    arbitrationInfo true true oralEffect printedEffect true repTold = true ↔
      oralEffect = true ∧ printedEffect = true ∧ repTold = true := by
  simp [arbitrationInfo,and_assoc]
end MA.Access61.Access
#print axioms MA.Access61.Access.residentSpace
#print axioms MA.Access61.Access.twoGraves
#print axioms MA.Access61.Access.corporateOwner
#print axioms MA.Access61.Access.travelCost
#print axioms MA.Access61.Access.neglectedGround
#print axioms MA.Access61.Access.suspectedSite
#print axioms MA.Access61.Access.boardService
#print axioms MA.Access61.Access.transferRecord
#print axioms MA.Access61.Access.careDeposit
#print axioms MA.Access61.Access.firstTerms
#print axioms MA.Access61.Access.recording
#print axioms MA.Access61.Access.giftBound
#print axioms MA.Access61.Access.heirControl
#print axioms MA.Access61.Access.representatives
#print axioms MA.Access61.Access.businessHours
#print axioms MA.Access61.Access.registeredCopy
#print axioms MA.Access61.Access.spouseRelease
#print axioms MA.Access61.Access.waterException
#print axioms MA.Access61.Access.reviewUse
#print axioms MA.Access61.Access.postedNotice
#print axioms MA.Access61.Access.closingOrder
#print axioms MA.Access61.Access.valueAtTaking
#print axioms MA.Access61.Access.closureAppeal
#print axioms MA.Access61.Access.cityConsent
#print axioms MA.Access61.Access.otherPurpose
#print axioms MA.Access61.Access.holidayDifference
#print axioms MA.Access61.Access.summerWindow
#print axioms MA.Access61.Access.legacyCemetery
#print axioms MA.Access61.Access.licenseScope
#print axioms MA.Access61.Access.separateProceeds
#print axioms MA.Access61.Access.siteAuthorities
#print axioms MA.Access61.Access.separateCaps
#print axioms MA.Access61.Access.departure
#print axioms MA.Access61.Access.cryptFirst
#print axioms MA.Access61.Access.fundingIrrelevance
#print axioms MA.Access61.Access.nuisanceStanding
#print axioms MA.Access61.Access.twoClocks
#print axioms MA.Access61.Access.legacyStock
#print axioms MA.Access61.Access.hoursOnly
#print axioms MA.Access61.Access.returnRule
#print axioms MA.Access61.Access.newPermit
#print axioms MA.Access61.Access.separateReceipts
#print axioms MA.Access61.Access.penaltyPriority
#print axioms MA.Access61.Access.inTown
#print axioms MA.Access61.Access.thirdOption
#print axioms MA.Access61.Access.tiedInvestment
#print axioms MA.Access61.Access.supplyEdge
#print axioms MA.Access61.Access.customerReversal
#print axioms MA.Access61.Access.appearanceChange
#print axioms MA.Access61.Access.listInvariant
#print axioms MA.Access61.Access.registryCases
#print axioms MA.Access61.Access.contractorAndCaller
#print axioms MA.Access61.Access.federalLists
#print axioms MA.Access61.Access.directories
#print axioms MA.Access61.Access.concealment
#print axioms MA.Access61.Access.minuteRule
#print axioms MA.Access61.Access.enrollmentDuties
#print axioms MA.Access61.Access.actionThreshold
#print axioms MA.Access61.Access.longArm
#print axioms MA.Access61.Access.passengerCount
#print axioms MA.Access61.Access.schoolBus
#print axioms MA.Access61.Access.busGrant
#print axioms MA.Access61.Access.alternateRoad
#print axioms MA.Access61.Access.twoMissing
#print axioms MA.Access61.Access.certificateBoundary
#print axioms MA.Access61.Access.singleEmergency
#print axioms MA.Access61.Access.simultaneous
#print axioms MA.Access61.Access.succession
#print axioms MA.Access61.Access.olderDriver
#print axioms MA.Access61.Access.repeatedCalendar
#print axioms MA.Access61.Access.reporting
#print axioms MA.Access61.Access.petitionSize
#print axioms MA.Access61.Access.separateFare
#print axioms MA.Access61.Access.protectingRiders
#print axioms MA.Access61.Access.twoLicenses
#print axioms MA.Access61.Access.pickupTime
#print axioms MA.Access61.Access.fleetExposure
#print axioms MA.Access61.Access.insuranceDisclosure
#print axioms MA.Access61.Access.superiorReview
#print axioms MA.Access61.Access.complaintProcess
#print axioms MA.Access61.Access.availability
#print axioms MA.Access61.Access.airportException
#print axioms MA.Access61.Access.january
#print axioms MA.Access61.Access.emissionThreshold
#print axioms MA.Access61.Access.illegible
#print axioms MA.Access61.Access.leasedPlate
#print axioms MA.Access61.Access.transferPart
#print axioms MA.Access61.Access.legacyPermit
#print axioms MA.Access61.Access.disposalRecords
#print axioms MA.Access61.Access.restBranch
#print axioms MA.Access61.Access.aggregateOmission
#print axioms MA.Access61.Access.storm
#print axioms MA.Access61.Access.roadside
#print axioms MA.Access61.Access.scaleDetour
#print axioms MA.Access61.Access.agricultural
#print axioms MA.Access61.Access.temporaryFreight
#print axioms MA.Access61.Access.leasing
#print axioms MA.Access61.Access.advertisement
#print axioms MA.Access61.Access.undercharge
#print axioms MA.Access61.Access.cashException
#print axioms MA.Access61.Access.bostonFreight
#print axioms MA.Access61.Access.severed
#print axioms MA.Access61.Access.freightBroker
#print axioms MA.Access61.Access.transferAndResale
#print axioms MA.Access61.Access.freightSchedule
#print axioms MA.Access61.Access.halfStorage
#print axioms MA.Access61.Access.towIntersection
#print axioms MA.Access61.Access.constructionClaims
#print axioms MA.Access61.Access.laborUnderstatement
#print axioms MA.Access61.Access.freightTerms
#print axioms MA.Access61.Access.specialPolice
#print axioms MA.Access61.Access.trainStation
#print axioms MA.Access61.Access.trainCustody
#print axioms MA.Access61.Access.signalProtection
#print axioms MA.Access61.Access.jurisdiction
#print axioms MA.Access61.Access.verification
#print axioms MA.Access61.Access.rateReview
#print axioms MA.Access61.Access.reducedFare
#print axioms MA.Access61.Access.revenueEvidence
#print axioms MA.Access61.Access.postedTariff
#print axioms MA.Access61.Access.directoryFree
#print axioms MA.Access61.Access.dialer
#print axioms MA.Access61.Access.introductoryRule
#print axioms MA.Access61.Access.increasedRate
#print axioms MA.Access61.Access.jointRoute
#print axioms MA.Access61.Access.recommendedOnly
#print axioms MA.Access61.Access.districtNotice
#print axioms MA.Access61.Access.appraisal
#print axioms MA.Access61.Access.accidentNotice
#print axioms MA.Access61.Access.authorizedExit
#print axioms MA.Access61.Access.employeeIdentity
#print axioms MA.Access61.Access.accountingChange
#print axioms MA.Access61.Access.amendmentDefault
#print axioms MA.Access61.Access.groupBooks
#print axioms MA.Access61.Access.mandatoryAudit
#print axioms MA.Access61.Access.orderDelivery
#print axioms MA.Access61.Access.workBond
#print axioms MA.Access61.Access.interstateHearing
#print axioms MA.Access61.Access.generalAgent
#print axioms MA.Access61.Access.orderDiversion
#print axioms MA.Access61.Access.tracks
#print axioms MA.Access61.Access.ordinaryChange
#print axioms MA.Access61.Access.oppositeFortnights
#print axioms MA.Access61.Access.substitute
#print axioms MA.Access61.Access.gradeHearing
#print axioms MA.Access61.Access.sightDistance
#print axioms MA.Access61.Access.agreedLocation
#print axioms MA.Access61.Access.damageAllocation
#print axioms MA.Access61.Access.bridgeParts
#print axioms MA.Access61.Access.courtRoles
#print axioms MA.Access61.Access.bridgeOrder
#print axioms MA.Access61.Access.railRelief
#print axioms MA.Access61.Access.accessXor
#print axioms MA.Access61.Access.employeeRestroom
#print axioms MA.Access61.Access.civilShield
#print axioms MA.Access61.Access.utilities
#print axioms MA.Access61.Access.spitting
#print axioms MA.Access61.Access.ownerPermission
#print axioms MA.Access61.Access.wasteFunds
#print axioms MA.Access61.Access.marineBounds
#print axioms MA.Access61.Access.optical
#print axioms MA.Access61.Access.digitalThermometer
#print axioms MA.Access61.Access.truckPermit
#print axioms MA.Access61.Access.concentration
#print axioms MA.Access61.Access.rollingPapers
#print axioms MA.Access61.Access.snackArea
#print axioms MA.Access61.Access.containerDesign
#print axioms MA.Access61.Access.flavorAroma
#print axioms MA.Access61.Access.candyEdge
#print axioms MA.Access61.Access.twoTobaccoExceptions
#print axioms MA.Access61.Access.hospitalException
#print axioms MA.Access61.Access.prohibitedProducts
#print axioms MA.Access61.Access.sampleAccess
#print axioms MA.Access61.Access.exposure
#print axioms MA.Access61.Access.independentSeller
#print axioms MA.Access61.Access.thirdPartyCare
#print axioms MA.Access61.Access.workingLoss
#print axioms MA.Access61.Access.replacementCosts
#print axioms MA.Access61.Access.animalClock
#print axioms MA.Access61.Access.stableLevels
#print axioms MA.Access61.Access.twoFloors
#print axioms MA.Access61.Access.stableOrder
#print axioms MA.Access61.Access.separateBodies
#print axioms MA.Access61.Access.memorialRepair
#print axioms MA.Access61.Access.pathways
#print axioms MA.Access61.Access.privateWay
#print axioms MA.Access61.Access.animalWork
#print axioms MA.Access61.Access.commercialDisplay
#print axioms MA.Access61.Access.youngHorse
#print axioms MA.Access61.Access.horseExhibit
#print axioms MA.Access61.Access.veterinaryEvidence
#print axioms MA.Access61.Access.takenPet
#print axioms MA.Access61.Access.springBreak
#print axioms MA.Access61.Access.monetaryBounds
#print axioms MA.Access61.Access.animalGames
#print axioms MA.Access61.Access.fosterDog
#print axioms MA.Access61.Access.connectingRail
#print axioms MA.Access61.Access.judicialSearch
#print axioms MA.Access61.Access.personnel
#print axioms MA.Access61.Access.forfeitureAppeal
#print axioms MA.Access61.Access.presence
#print axioms MA.Access61.Access.rulePetition
#print axioms MA.Access61.Access.participation
#print axioms MA.Access61.Access.pleadingCalendar
#print axioms MA.Access61.Access.combinedEvidence
#print axioms MA.Access61.Access.serviceBundle
#print axioms MA.Access61.Access.briefing
#print axioms MA.Access61.Access.billNotice
#print axioms MA.Access61.Access.changes
#print axioms MA.Access61.Access.distinctNotices
#print axioms MA.Access61.Access.cableReview
#print axioms MA.Access61.Access.sixMonths
#print axioms MA.Access61.Access.carrierConsent
#print axioms MA.Access61.Access.updateWindow
#print axioms MA.Access61.Access.quickDocket
#print axioms MA.Access61.Access.extraDiscovery
#print axioms MA.Access61.Access.appealTime
#print axioms MA.Access61.Access.notificationPlans
#print axioms MA.Access61.Access.cableTransfer
#print axioms MA.Access61.Access.tenDayNotice
#print axioms MA.Access61.Access.initialLicenses
#print axioms MA.Access61.Access.renewalFork
#print axioms MA.Access61.Access.thirtyDays
#print axioms MA.Access61.Access.attemptsOrDays
#print axioms MA.Access61.Access.chairPostmark
#print axioms MA.Access61.Access.postmarkRedundant
#print axioms MA.Access61.Access.postalFamily
#print axioms MA.Access61.Access.postalExample
#print axioms MA.Access61.Access.opportunityOrder
#print axioms MA.Access61.Access.chairHearing
#print axioms MA.Access61.Access.rescheduleDay
#print axioms MA.Access61.Access.withdrawConsent
#print axioms MA.Access61.Access.evidenceDelivery
#print axioms MA.Access61.Access.noVeto
#print axioms MA.Access61.Access.correctionNoToll
#print axioms MA.Access61.Access.repairOrDeduct
#print axioms MA.Access61.Access.dealerRepair
#print axioms MA.Access61.Access.displayOnly
#print axioms MA.Access61.Access.preliminary
#print axioms MA.Access61.Access.homeAward
#print axioms MA.Access61.Access.typeRedundant
#print axioms MA.Access61.Access.typeDifference
#print axioms MA.Access61.Access.refusalExtension
#print axioms MA.Access61.Access.policyInitial
#print axioms MA.Access61.Access.sponsorDemand
#print axioms MA.Access61.Access.separateRates
#print axioms MA.Access61.Access.pettyLimit
#print axioms MA.Access61.Access.fileWindows
#print axioms MA.Access61.Access.dischargeRecord
#print axioms MA.Access61.Access.separateCopies
#print axioms MA.Access61.Access.bothWarnings

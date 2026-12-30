import Std
namespace MA.Pensions60.Pensions
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section20C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section22E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section28N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section44B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section44C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section45B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section45C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section57B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section58B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section58C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section58D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section59A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section65J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section77A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section77B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section77C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section77D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section78A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section81A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section81B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section83A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85H1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section85J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section89E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section92A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section95A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section95B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section17Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section11F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9D3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section9I


/- The closed veteran cohort. Calendar dates are valid YYYYMMDD values.
   Monetary rates are percentages of the specified base, not dollar awards. -/
abbrev veteranTest (ordinary badgeRemainder badge wartimeRemainder : Bool) (serviceDate : Nat) :=
  ordinary ∨ (badgeRemainder ∧ badge) ∨
    (wartimeRemainder ∧ 19170406≤serviceDate ∧ serviceDate≤19181111)
--@ 22488 22579 | §56退役身份转§1。普通路径未过且不满足勋章替代时，一战窗口含首尾两日，晚一天失此路 | 只论一次实际美军服役日，已满足第4章§7第43项除本替代时长外要件；badge仅第31章§1所列
theorem veteranWindow (d : Nat) :
    (veteranTest false true false true d ↔ 19170406≤d ∧ d≤19181111) ∧
    veteranTest false true true false 19181112 ∧ ¬veteranTest false true false true 19181112 := by
  simp [veteranTest]

abbrev adoptLegacy (vote earlier : Bool) (acceptDate : Nat) :=
  (vote ∨ earlier) ∧ acceptDate<19460101
abbrev oldVeteran (adopted : Prop) (first credit gap : Nat) :=
  adopted ∧ first≤19390630 ∧ 2*gap≤credit
abbrev longVeteran (path : Prop) (years : Nat) (request approved : Bool) :=
  path ∧ 30≤years ∧ request ∧ approved
--@ 22593 22583 | 地方已适时接受、本人请求且核准，旧制三十年服务恰容十五年间断，首次就业一九三九年六月三十日可、次日不可 | 按本条与前例均须一九四六年前接受的读法，整年、法定可计与本案合计服务相同，gap只计首任后未受雇期间
theorem closedCohort (gap : Nat) :
    (longVeteran (oldVeteran (adoptLegacy true false 19451231) 19390630 30 gap) 30 true true ↔
      gap≤15) ∧
    ¬longVeteran (oldVeteran (adoptLegacy true false 19451231) 19390701 40 0) 40 true true ∧
    ¬adoptLegacy false true 19460101 := by
  simp [longVeteran,oldVeteran,adoptLegacy];omega

--@ 22593 22583 | 当总历时只有服务及间断两段且双方同意时，约束恰为至少三十年并达到历时的三分之二 | 旧制其他门已过，不含双计、军役拟制或非服务仍计入年限的情形
theorem elapsedService (active gap total : Nat) (clock : active+gap=total) :
    (longVeteran (oldVeteran True 19390601 active gap) active true true ↔
      30≤active ∧ 2*total≤3*active) := by simp [longVeteran,oldVeteran];omega

abbrev townAuthority (boardExists boardAssents selectmenAssent : Bool) :=
  if boardExists then boardAssents else selectmenAssent
--@ 22588 22583 22593 | 符合全套旧制时间门的镇雇员，镇有主管退休委员会则不能以镇行政委员同意替代核准，缺该会时才回落 | 固定退休时受雇镇，已请求，非住房、重建机关或区域学区
theorem approvingOfficer (existsBoard : Bool) :
    (longVeteran (oldVeteran True 19390101 30 15) 30 true (townAuthority existsBoard false true)
      ↔ ¬existsBoard) ∧ ¬longVeteran True 31 false true := by
  cases existsBoard <;> decide

abbrev disabilityIncome (years netIncome : Nat) (unable : Bool) :=
  10≤years ∧ netIncome≤1000 ∧ unable
abbrev percentage (years : Nat) := min 65 (50+(years-10))
--@ 22579 22580 | 两条失能路径的收入上限恰含一千，十年起每多一年加一个百分点，满二十五封顶。满三十不自动转入另一费率 | 已过§60，§56另须同意，§57须申请及裁量认定。收入排本给付及联邦战役养老金，整年，按退休职级最高年额
theorem cappedVeteran (years income : Nat) :
    (disabilityIncome years income true ∧ percentage years=65 ↔
      income≤1000 ∧ 25≤years) ∧ percentage 10=50 ∧ percentage 30=65 ∧
    ¬disabilityIncome 40 1001 true := by simp [disabilityIncome,percentage];omega

abbrev vet56 (pay : Prop) (consent : Bool) := pay ∧ consent
abbrev vet57 (pay : Prop) (application : Bool) := pay ∧ application
--@ 22579 22580 22583 | 三十年请求与核准均具备时§58一般路径不复用两失能路径的千元条件，收入超线仍可通过请求退休筛查 | 令§60合格、失能属实，未接受§58C、D。§56含同意后的要求与§57申请触发的裁量分开，不推同时领款
theorem routeDifference (income : Nat) :
    (longVeteran True 30 true true ∧ ¬vet56 (disabilityIncome 30 income true) true ∧
      ¬vet57 (disabilityIncome 30 income true) true ↔ 1000<income) ∧
    vet57 (disabilityIncome 10 1000 true) true ∧ ¬vet56 (disabilityIncome 10 1000 true) false := by
  simp [longVeteran,disabilityIncome,vet56,vet57]

abbrev physicianOK (examined onlyAsPanel : Bool) := ¬examined ∨ onlyAsPanel
abbrev transferExam (date : Nat) (eligible56 eligible57 : Bool) :=
  19460101≤date ∧ (eligible56 ∨ eligible57)
--@ 22581 22592 | 一九四六年元旦起按§56或57退休转用§6(3)，既往诊查排除医生但仅既往残障小组诊查除外 | 仅测试转用及医生身份，退休机关代董事会；费用按原薪资来源，非§58自动转入
theorem panelExclusion (date : Nat) (prior : Bool) :
    (transferExam date false true ∧ ¬physicianOK prior false ↔
      19460101≤date ∧ prior) ∧ physicianOK true true ∧ ¬transferExam 19460101 false false := by
  simp [transferExam,physicianOK]

abbrev ordinaryReview (yearNo : Nat) := yearNo=1 ∨ yearNo=2
abbrev recheckSpacing (months : Nat) := 12≤months
--@ 22581 22629 | 经§57A引入§8复评规则，首二年各评一次受十二月频度上限约束，第二年可排月号不得早于首年对应月 | 已适用评估路径且无另定例外，整月同日、首次退休后第一月记一，排旧过渡和另案请求
theorem secondReview (first second : Nat) (firstBound : first≤12) (secondBound : 1≤second) :
    (ordinaryReview 2 ∧ recheckSpacing (12+second-first) ↔ first≤second) ∧ ¬ordinaryReview 3 ∧ 1≤12+second-first := by
  unfold ordinaryReview recheckSpacing;omega

abbrev reserveAcceptance (planE manager mayor : Bool) (votes seats : Nat) :=
  2*seats≤3*votes ∧ (if planE then manager else mayor)=true
--@ 22582 | 预备警员或应召消防员计年限，十一人市议会需八票。E制由经理同意，其他市由市长同意 | 仅§57B城市地方接受门，已在§§56–60范围且正式任命，具体可计年限由退休机关确认
theorem reserveService (v : Nat) :
    (reserveAcceptance true true false v 11 ∧ ¬reserveAcceptance false true false v 11 ↔
      8≤v) ∧ ¬reserveAcceptance true true true 7 11 := by
  simp [reserveAcceptance];omega

abbrev warCredit (months : Nat) (involuntary beforeCut : Bool) (returnDate : Nat) :=
  if involuntary ∨ (beforeCut ∧ returnDate≤19660630) then months else min 48 months
--@ 22584 | 战时服役四年上限，五年全计须超额属联邦强制，或超额在一九六四年七月前且最迟一九六六年六月三十日复职 | 已有原公共工作、符合§31战时服务并在退役后两年内复原职；超额同质，另段后备部队不并入
theorem overFourYears (forced earlier : Bool) (back : Nat) :
    (warCredit 60 forced earlier back=60 ↔ forced ∨ (earlier ∧ back≤19660630)) ∧
    warCredit 60 false true 19660701=48 := by
  cases forced <;> cases earlier <;> simp [warCredit] <;> split <;> omega

/- Age is an ordered coordinate.  The two symbols b60 and b61 can denote
   instants on birthdays. We do not assume that after attaining excludes
   the birthday day in an actual pension computation. -/
abbrev literalC (t b60 b61 p : Nat) :=
  (t<b60 ∧ p=70) ∨ (t<b61 ∧ p=71) ∨ (b61<t ∧ p=72)
abbrev literalD (t b60 b61 p : Nat) :=
  (t<b60 ∧ p=70) ∨ (b60<t ∧ t<b61 ∧ p=71) ∨ (b61<t ∧ p=72)
--@ 22586 22587 | 若各款严格独立比较，警消条款在六十岁前同时命中70与71，其他市镇雇员条款不会；两段中间条件的差集含达到六十的时点 | 旧制§58分别适格并获当地接受，D另排警员及常任消防。仅检句法，不认定实际有重复给付
theorem beforeSixty (t b60 b61 : Nat) (order : b60<b61) :
    (literalC t b60 b61 70 ∧ literalC t b60 b61 71 ↔ t<b60) ∧
    ¬(literalD t b60 b61 70 ∧ literalD t b60 b61 71) ∧
    (literalC t b60 b61 71 ∧ ¬literalD t b60 b61 71 ↔ t≤b60) := by
  unfold literalC literalD;omega

--@ 22586 22587 | 把after也当作严格时点比较，C未赋率只在达到六十一的点，D另有达到六十的点 | 离散化反事实读法，非生日当天法律待遇空缺的断言，限定各自法定人群
theorem exactInstant (t b60 b61 : Nat) (order : b60<b61) :
    (¬(∃ p, literalC t b60 b61 p) ↔ t=b61) ∧
    (¬(∃ p, literalD t b60 b61 p) ↔ t=b60 ∨ t=b61) := by
  simp [literalC,literalD,exists_or];omega

abbrev bands (t a b : Nat) := if t<a then 70 else if t<b then 71 else 72
--@ 22583 22586 22587 | 若按互斥年龄档且已达到即进下一档，两项替代率与§58一般百分之七十二完全相同的区间为已满六十一 | 以渐进档填补瞬时边界的解释实验，未确认为裁判或实际操作，不叠加一般率
theorem bracketReading (t a b : Nat) (order : a<b) :
    (bands t a b=72 ↔ b≤t) ∧ (bands t a b=71 ↔ a≤t ∧ t<b) ∧ bands a a b=71 := by
  unfold bands;repeat' first | split | omega

abbrev preRetirement (priorApplication optedBeforeEffective cohab cause : Bool) :=
  (priorApplication ∨ optedBeforeEffective) ∧ (cohab ∨ cause)
abbrev chooseWidow (days : Nat) (nonSpouse : Bool) := days≤90 ∧ ¬nonSpouse
--@ 22585 | 申请前死亡或已选后生效前死亡，正当分居可替代同居；系统成员遗孀另有九十日通知且不得有在世非配偶选项d受益人 | priorApplication指书面申请前已死亡。正当分居由机关认定且无条列事由，邮寄日起书面通知，不能并领第十二节给付
theorem electionBar (days : Nat) (cause other : Bool) :
    (preRetirement true false false cause ∧ chooseWidow days other ↔
      cause ∧ days≤90 ∧ ¬other) ∧ ¬chooseWidow 90 true ∧ chooseWidow 90 false := by
  simp [preRetirement,chooseWidow]

--@ 22585 | 减额方案生效后受益人先亡，初始全额与减额为七十二比六十时，恢复金额按死亡时减额的六比五算，不是固定回到初始全额 | 固定同一单位可整除、按交叉乘积计算，方案有效且不得另选
theorem restorePayment (reduced restored : Nat) (ratio : 60*restored=72*reduced) :
    5*restored=6*reduced ∧ (restored=72 ↔ reduced=60) := by omega

abbrev reimbursement (creditedElsewhere certified : Bool) (janDue : Nat) :=
  creditedElsewhere ∧ certified ∧ janDue≤15
--@ 22589 22585 | 第58B条遗孀给付含他单位年资时，原支付方经认证须最迟一月十五日通知。全额偿还指精算分摊而非整笔 | 本单位和另一单位各一份，无其他来源，通知日为一月内有效日，不判违约诉讼必胜
theorem twoEmployers (own away j : Nat) (h : 0<away) :
    (reimbursement true true j ∧ away<own+away ↔ j≤15 ∧ 0<own) ∧ away≤own+away ∧ own<own+away :=
  by simp [reimbursement,h]


abbrev adopted (vote veto overrideVote : Bool) := vote ∧ (¬veto ∨ overrideVote)
abbrev retireVeteran (law action : Prop) (unable : Bool) (years : Nat) :=
  law ∧ action ∧ unable ∧ 10≤years
--@ 22575 22577 22578 | 特定历史战役退役者已失能并满十年，城市接受与个案准退两个表决即使均肯定，两次市长否决须各按宪章推翻 | 历史Indian wars特定群体，未走前法接受，属可退休路径，非当代一般退役待遇
theorem doubleVeto (first second : Bool) :
    (retireVeteran (adopted true true first) (adopted true true second) true 10 ↔ first ∧ second) ∧
    ¬retireVeteran True True true 9 := by simp [retireVeteran,adopted]

abbrev jointService (joint prior : Nat) (immediate : Bool) :=
  10≤joint+(if immediate then prior else 0)
--@ 22576 22577 | 两地共同聘用八年时，一地先前单聘至少两年且紧接共同期才足十年。平均年酬1200时总养老金600双方各300 | 同类历史退役人，失能，两地各已接受且同意退休，prior全在一地无其他期间，均值为紧前两年
theorem dualTown (prior : Nat) (adjacent : Bool) (amount : Nat) :
    (jointService 8 prior adjacent ↔ adjacent ∧ 2≤prior) ∧
    (2*(amount+amount)=1200 ↔ amount=300) := by
  cases adjacent <;> simp [jointService] <;> omega

abbrev association (related management trustees managementVote commission : Bool) (yes present : Nat) :=
  related ∧ management ∧ trustees ∧ managementVote ∧ commission ∧ 2*present≤3*yes
--@ 22555 22558 | 两公司合办年金协会须相关行业、相同或实质相同管理、信托独立及章程获雇主、委员会和投票者三分之二同意。十七人投票十二票过门 | 专门召集，在场投票十七人而非雇员总数，固定缴费机制及合规章程，信托是合规另件
theorem employeeVote (n : Nat) :
    (association true true true true true n 17 ↔ 12≤n) ∧
    ¬association true false true true true 17 17 ∧
    ¬association true true true true false 17 17 := by simp [association];omega

abbrev supportProcess (chapter : Nat) := chapter=208 ∨ chapter=209 ∨ chapter=273
abbrev protectedRight (covered : Bool) (order : Nat) := covered ∧ ¬supportProcess order
--@ 22555 22559 | 协会年金不得让与或扣押的保护不能阻止满足第208、209、273章扶养令。中间两种情况不能填成连续区间 | 仅测试协会雇员本人年金，其他债务及权利另核，不断言法院必须执行或联邦破产法被排除
theorem nonContiguousSupport (c : Nat) :
    (208≤c ∧ c≤273 ∧ protectedRight true c ↔ 210≤c ∧ c≤272) ∧
    ¬protectedRight true 273 := by simp [protectedRight,supportProcess];omega

abbrev teacherTown (boston accepted : Bool) := ¬boston ∧ accepted
abbrev schoolRetire (place : Prop) (years age : Nat) (disabled recommended : Bool) :=
  place ∧ 25≤years ∧ (60≤age ∨ disabled) ∧ recommended
--@ 22560 22561 | 接受1908法且非波士顿，忠实服务二十五年并获校委会推荐，六十岁或认定失能二择；月付款另依校委会证明 | 委员会推荐后退休会可裁量，以二十五年为共同条件，未覆盖现制教师
theorem teacherEligibility (y age : Nat) (disabled : Bool) :
    (schoolRetire (teacherTown false true) y age disabled true ↔
      25≤y ∧ (60≤age ∨ disabled)) ∧ ¬schoolRetire (teacherTown true true) 40 70 true true := by
  simp [schoolRetire,teacherTown]

abbrev teacherLimit (salary payment : Nat) := 2*payment≤salary ∧ payment≤1200
abbrev janitorLimit (basis payment : Nat) := 2*payment=min basis 1500
--@ 22561 22562 | 教师年金半薪及1200双上限与校工半薪封顶750不同。固定相同基数2400时教师可高于校工上限的区间 | 各自适格、教师为退休时年额，校工为末年全职应得，未采其他附加方案
theorem twoSchoolCaps (p : Nat) :
    (teacherLimit 2400 p ∧ 750<p ↔ 751≤p ∧ p≤1200) ∧
    (janitorLimit 2400 p ↔ p=750) := by unfold teacherLimit janitorLimit;omega

abbrev janitorTown (boston approved : Bool) (accepted first : Nat) :=
  ¬boston ∧ approved ∧ accepted<19460101 ∧ first≤19370630
abbrev duties (age years : Nat) (physical injury : Bool) :=
  physical ∧ ((60≤age ∧ 25≤years) ∨ (15≤years ∧ injury))
--@ 22562 22566 | §44校工在非波士顿市须1946年前接受及1937年六月末前含末日受雇，未满六十者仍有十五年因公伤失能路径 | 市长和市议会通过且已推荐，injury为本市履职伤致身体失能，非另条自请退休
theorem janitorException (y : Nat) :
    (janitorTown false true 19451231 19370630 ∧ duties 59 y true true ↔ 15≤y) ∧
    ¬janitorTown true true 19450101 19370601 ∧ ¬janitorTown false true 19460101 19370630 ∧
    ¬janitorTown false true 19451231 19370701 := by simp [janitorTown,duties]

abbrev voluntaryRequest (yes seats age years : Nat) (disabled injury : Bool) :=
  2*seats≤3*yes ∧ (35≤years ∨ (60≤age ∧ 25≤years ∧ disabled) ∨
    (15≤years ∧ disabled ∧ injury))
--@ 22563 22565 | D或E市校工与牙科助理的本人请求路径，有身心失能而未因公受伤者，六十岁可比五十九岁多覆盖二十五至三十四年 | 两职分别固定1937年七月前任职，九席六票按全体，市可指令，获准时按退休年额72%
theorem workAtSixty (y : Nat) :
    (voluntaryRequest 6 9 60 y true false ∧ ¬voluntaryRequest 6 9 59 y true false ↔
      25≤y ∧ y<35) ∧ ¬voluntaryRequest 5 9 60 40 true true ∧
    voluntaryRequest 6 9 40 15 true true := by simp [voluntaryRequest];omega

abbrev widowBefore (years married : Nat) (single together excused : Bool) :=
  20≤years ∧ 10≤married ∧ single ∧ (together ∨ excused)
--@ 22564 | 校工退休前死亡遗孀分支，正当分居不能替代十年婚龄和二十年连续服务，给付以未再婚为限 | 地方已采§44B且可按44或44A退休，按死亡日视同六十岁估算B项三分之二，排除遗弃等法定事由
theorem earlyWidow (y m : Nat) :
    (widowBefore y m true false true ↔ 20≤y ∧ 10≤m) ∧
    ¬widowBefore 30 10 false true false ∧ ¬widowBefore 30 9 true false true := by simp [widowBefore]

abbrev promotionSafe (base highest extra : Bool) (hired promoted : Nat) :=
  base ∧ highest ∧ extra ∧ hired<19370701 ∧ 19370701≤promoted
--@ 22567 22568 | 依最高同级薪资半额的地方另采晋升条款，界日前在职且界日后含当日升主管，不因晋升本身失去原有权利 | 地方已采§44、45A及45B，校工或校舍管理员，非创设原无资格，日期有效
theorem supervisorProtection (day : Nat) :
    (promotionSafe true true true 19370630 day ↔ 19370701≤day) ∧
    ¬promotionSafe true false true 19370630 19370701 ∧ ¬promotionSafe true true true 19370701 19370702 := by
  simp [promotionSafe]

abbrev improvedRate (years : Nat) := min 65 (50+(years-20))
--@ 22567 22569 | 与§45A同职级最高薪一半比较，已完成二十年者依另采§45C从二十一年增益，三十五年封顶 | 限按§44退休且另项接受齐备，同一年度基数，无其他限额，未决定地方额外法律交互
theorem schoolProgression (y : Nat) (eligible : 20≤y) :
    (improvedRate y>50 ↔ 21≤y) ∧ (improvedRate y=65 ↔ 35≤y) ∧
    50≤improvedRate y ∧ y-20+50≥improvedRate y := by
  have upper := Nat.sub_add_cancel eligible
  unfold improvedRate;omega

abbrev prisonCredit (lost cleared restored : Bool) := ¬lost ∨ cleared ∨ restored
abbrev prisonPath (start age years : Nat) (injury : Bool) :=
  start≤19110607 ∧ ((65≤age ∧ 20≤years) ∨ injury ∨ 30≤years)
--@ 22570 22571 | 历史监所人员未满六十五且无伤时，现有二十八年加合格机构两年可达到三十；因不当被免须洗清，同机构复任足证 | 任职始日1911年6月7日，外部推荐已齐，服务忠实，按另两年被排除与否比较，非称当然退休
theorem prisonReappointment (cleared restored : Bool) :
    (prisonPath 19110607 64 (if prisonCredit true cleared restored then 30 else 28) false ↔
      cleared ∨ restored) ∧ ¬prisonPath 19110608 65 40 true := by
  cases cleared <;> cases restored <;> decide

abbrev boardAndLodging (cash noncash pension : Nat) := noncash≤7 ∧ 2*pension=cash+noncash
--@ 22570 22572 | §46已退者全食宿非现金周折额最高七，折前周薪九十三时半薪周等值最高五十可达 | 假设等额周口径供上限比较，部分只按合理比例，不改变按月由州或县支付
theorem fullBoarding (v p : Nat) (h : boardAndLodging 93 v p) :
    p≤50 ∧ (p=50 ↔ v=7) ∧ boardAndLodging 93 7 50 := by
  unfold boardAndLodging at *;omega


abbrev judgeOrdinary (age service gap : Nat) :=
  65≤age ∧ age<70 ∧ 15≤service ∧ gap≤30
abbrev earlierBench (appointed : Nat) (prior : Bool) := appointed<19750102 ∨ prior
--@ 22596 22599 | 上诉或初审普通法官首次任职日期把65A与65D两制分开，但十五年辞任、三十日间隔及六十五至不满七十年龄窗相同 | 非SJC、无早期特别任命，服务十五整年，gap唯一间隔，两任均有服务且任一不足十五年，另核实缴
theorem benchBoundary (appointed age gap : Nat) :
    (earlierBench appointed false ↔ appointed≤19750101) ∧
    (judgeOrdinary age 15 gap ↔ 65≤age ∧ age≤69 ∧ gap≤30) ∧
    ¬judgeOrdinary 70 20 0 ∧ ¬judgeOrdinary 65 15 31 := by simp [earlierBench,judgeOrdinary];omega

abbrev specialCap (last10 career county : Nat) := min county (max last10 career)
--@ 22597 | 遗嘱检验法院特别法官取近十年与全程年均较高后仍受县正式法官年薪限制；当较高数过限才实际截断 | 特别职满十年且合资格辞任，比较乘四分之三前基数，非地区特别法官的任三最高年规则
theorem probateCap (last10 career county : Nat) :
    (specialCap last10 career county<max last10 career ↔ county<last10 ∨ county<career) ∧
    specialCap 90 110 100=100 := by unfold specialCap;omega

abbrev judgeScale (salary : Nat) :=
  8*min 30000 salary + 9*min 15000 (salary-30000) + 10*(salary-45000)
--@ 22599 22597 | 适用65D(b)晚期阶梯的特别法官，四万五以上的百倍扣款为工资十倍减七万五；不符合退休门另有三十日退还本息 | 整美元年薪，1988年1月1日起初入公职，任命、扣缴均在2010年7月1日前且1975年1月2日起任，阶梯作为替代非叠加首句7%，只算不含利息的本金
theorem judicialDeductions (salary : Nat) (high : 45000≤salary) :
    judgeScale salary+75000=10*salary ∧ judgeScale 30000=240000 ∧
    judgeScale 45000=375000 := by unfold judgeScale;omega

abbrev specialRefund (qualified : Bool) (appointed elapsed back principal interest : Nat) :=
  19750102≤appointed ∧ ¬qualified ∧ elapsed≤30 ∧ back=principal+interest
--@ 22597 22599 | 晚期特别法官退任不够资格，退65D(b)扣款单返本金仅在利息为零且三十日内才能满足本息及时测试 | 本息以同币种计，利息数额给定，未判其他退还权
theorem judicialRefund (p i lag : Nat) :
    (specialRefund false 19750102 lag p p i ↔ lag≤30 ∧ i=0) ∧
    ¬specialRefund true 19750102 1 (p+i) p i := by simp [specialRefund]

abbrev seventyFraction (months : Nat) := 75*min 120 months
abbrev seventySpecial (months : Nat) := 36≤months ∧ months<120
--@ 22596 22597 22599 | 七十岁时未走足额路径，普通两制替代分数在一百二十月封顶，特别法官三年至不足十年路径达不到该封顶 | 按完整月，返回年度基数乘数的一万二千分数，普通以退任职位、特别以最高三年平均；仅比率
theorem partialBench (m : Nat) :
    (seventyFraction m=9000 ↔ 120≤m) ∧
    (seventySpecial m → seventyFraction m<9000) ∧ ¬seventySpecial 35 ∧ seventySpecial 36 := by
  unfold seventyFraction seventySpecial;omega

abbrev inactiveJudge (days : Nat) (had : Bool) (returned paid interest : Nat) :=
  days≤30 ∧ (had=true → returned=paid+interest)
--@ 22600 | 原非在职成员获州长任司法职，任命后三十日选择回在职与退还已收年金加回购利息并列。未曾领款者无该退还前件 | 只测试选择期限，不给退还行为虚设三十日期限，系统按原支付方
theorem returnToBench (d p i : Nat) :
    (inactiveJudge d false 0 p i ∧ ¬inactiveJudge d true 0 p i ↔ d≤30 ∧ 0<p+i) ∧
    inactiveJudge 30 true (p+i) p i := by simp [inactiveJudge];omega

abbrev judgeSpouse (electionDay : Nat) (written atRetirement survives : Bool) :=
  electionDay≤30 ∧ written ∧ atRetirement ∧ survives
--@ 22598 22605 | 按65I退休并获终身年金资格者也可选遗属减额方案，退休日或其后三十日书面选定；退休后才结婚不满足原配偶条件 | 固定退休时法定资格，测试身后继续给付减额的三分之二分支，不将续付与配偶先亡后的恢复叠加
theorem survivorElection (d : Nat) (married : Bool) :
    (judgeSpouse d true married true ↔ d≤30 ∧ married) ∧
    ¬judgeSpouse 0 true false true ∧ ¬judgeSpouse 31 true true true := by simp [judgeSpouse]

abbrev activeList (elapsed : Nat) (listed petition approved : Bool) :=
  listed ∧ (elapsed<24 ∨ (elapsed<48 ∧ petition ∧ approved))
abbrev lawPracticeBar (eligible : Prop) (direct indirect : Bool) := eligible ∧ (direct ∨ indirect)
--@ 22601 22602 22603 | SJC、上诉及初审各退休名单首期二年，进入第二期须请求及复准；资格期间禁间接执业不要求实际受派 | 首期开始计完整月，最多一次续期，未辞且无其他终止，原养老金不因列名改变，实际任职另按各章授权
theorem secondTerm (t : Nat) (request approval : Bool) (window : 24≤t) (remaining : t<48) :
    (lawPracticeBar (activeList t true request approval) false true ↔ request ∧ approval) ∧
    ¬activeList t false true true ∧ activeList 23 true false false := by
  simp [lawPracticeBar,activeList,remaining,Nat.not_lt.mpr window]

abbrev countTrialList (trial predecessor listed : Bool) := (trial ∨ predecessor) ∧ listed
--@ 22603 | 初审前身法院退休者可按同样条件进入临时服务路径，但前身身份不能替代列名 | 仅比较退休法院类别及名单两个门，另需相应期限与授权
theorem predecessorList (p l : Bool) :
    (countTrialList false p l ∧ ¬countTrialList false false l ↔ p ∧ l) ∧
    ¬countTrialList true true false := by simp [countTrialList]

abbrev alternateJudge (funded : Bool) (sitting gap : Nat) :=
  funded ∧ 260*10≤sitting ∧ gap≤30
--@ 22604 22599 | 已足额缴款且仅特别法官实坐日折算，十年替代路径比十五年辞职路径多二千六百至三千八百九十九日 | 两任连续且间隔不逾三十日，固定六十五岁和其他资格，65H属选择替代，不补造原文抽取缺失年龄表
theorem judgeServiceBand (s : Nat) :
    (alternateJudge true s 30 ∧ ¬judgeOrdinary 65 (s/260) 30 ↔ 2600≤s ∧ s<3900) ∧
    ¬alternateJudge false 3900 0 := by simp [alternateJudge,judgeOrdinary];omega

abbrev sectionSevenGate (injury permanent misconduct : Bool) := injury ∧ permanent ∧ ¬misconduct
abbrev judicialChoice (self ordinary accidental : Bool) := self ∧ (ordinary ∨ accidental)
--@ 22605 22612 22592 | 法官本人申请、普通失能不成立时，事故途径仍可独立触发第一组待遇，严重故意不当阻却这一途径 | injury含履职时地因果等，permanent含核心职能与很可能永久，小组及其他程序和年龄门另满足，不加州长命令或参事会同意
theorem judicialInjury (injury permanent misconduct : Bool) :
    (judicialChoice true false (decide (sectionSevenGate injury permanent misconduct)) ↔
      injury ∧ permanent ∧ ¬misconduct) ∧ ¬judicialChoice false true true := by
  simp [judicialChoice,sectionSevenGate]

abbrev leaveFive (vacation sick : Nat) (paid : Bool) := (if paid then 0 else 5*vacation)+sick
--@ 22606 | 退休法官未用病假按退时价值五分之一支付，上一假期年度年休已补偿则不能重复。两种付款差仅为年休额 | 五倍金额免舍入，病假折现不改变年金数额，未推年休也必作同样处理
theorem leaveOffset (v s : Nat) :
    leaveFive v s false=leaveFive v s true+5*v ∧
    (leaveFive v s false=leaveFive v s true ↔ v=0) := by simp [leaveFive];omega

abbrev courtOfficer (entry years : Nat) (certified : Bool) (yes total : Nat) :=
  entry≤19370630 ∧ (certified ∨ 20≤years) ∧ total<2*yes
--@ 22607 22608 | 历史法院职员警长已认失能并提出请求，二十年忠实服务分支无需另证无过失因公永久伤；七位法官需四票，年金经费按原州县比例 | 1937年6月底在册，SJC或高等法院，州县三比一，薪8000、年金4000，费用另同比分摊
theorem officersPension (votes state county : Nat) (splitPay : state=3*county) (sumPay : state+county=4000) :
    (courtOfficer 19370630 20 false votes 7 ↔ 4≤votes) ∧ state=3000 ∧ county=1000 ∧
    ¬courtOfficer 19370701 40 true 7 7 := by simp [courtOfficer];omega

abbrev callSurvivors (remarried : Bool) (children : Nat) :=
  if remarried then 260*children else 1000+200*children
abbrev parksSource (assigned ordinary specific : Bool) := if assigned then ordinary else specific
--@ 22614 22615 22654 | 都会公园警员因公死亡，遗孀再婚后每子最高260与未再婚合计上限交界为十七名子女。派州警指挥者从通常收入支付 | 仅数量上限比较，不主张现实人数；合格未成年子女、年内因果及证明均齐，依§89已书面选该项，不可在首付后改选
theorem widowSchedule (n : Nat) :
    (callSurvivors false n<callSurvivors true n ↔ 17≤n) ∧
    parksSource true true false=true ∧ parksSource false true false=false := by
  simp [callSurvivors,parksSource];omega

abbrev lockedElection (firstPayment filed : Bool) := firstPayment ∧ filed
--@ 22614 22654 | 缴费制与法定遗属待遇二选一，书面存档并首次付款后锁定。无遗孀时有适格子女由其代表优先于父母作选 | 仅§71转§89选举语句，亲属身份给定，首付前未锁不推一定可改
theorem electionOrder (widow children father : Bool) :
    (¬widow ∧ children ∧ ¬(¬widow ∧ ¬children ∧ father) ↔ ¬widow ∧ children) ∧
    lockedElection true true ∧ ¬lockedElection false true := by
  cases widow <;> cases children <;> cases father <;> decide

abbrev cleaningPension (start age service : Nat) (disabled injury : Bool) :=
  start<19210701 ∧ disabled ∧ ((60≤age ∧ 15≤service) ∨ (10≤service ∧ injury))
--@ 22617 | 1921年七月前连续任职的法定清洁女工，六十岁时履职受伤使十到十四年者亦可准退，每周三元 | 历史原文身份与主管限定，不主张今日仍可新入或性别条件合法；已失能且经批准
theorem earlyCleaner (s : Nat) :
    (cleaningPension 19210630 60 s true true ∧ ¬cleaningPension 19210630 60 s true false ↔
      10≤s ∧ s≤14) ∧ ¬cleaningPension 19210701 60 20 true true := by
  simp [cleaningPension];omega

abbrev probationAge (start age : Nat) := start≤19370630 ∧ 70≤age
abbrev probationPay (start age faithful : Nat) := probationAge start age ∧ 15≤faithful
--@ 22618 22619 | 1937年6月底前任职的全职缓刑官，届七十须退并不使领取半薪当然成立，§76仍审退休前十五年全职忠实服务 | 在到龄退分支检验§76限定，§76A另作读法比较，不断言全无给付
theorem mandatoryVsEntitled (y : Nat) :
    (probationAge 19370630 70 ∧ ¬probationPay 19370630 70 y ↔ y<15) ∧
    ¬probationAge 19370701 70 := by simp [probationAge,probationPay]

abbrev baseProbation (rate : Nat) := rate=50
abbrev increasedProbation (years rate : Nat) := rate=min 65 (50+(years-20))
--@ 22619 22620 | 在七十岁且已满足十五年、普通年酬等于退休报酬时，§76半薪与§76A加成文字同率恰至二十年，三十五年封顶 | 将加成读作细化半薪，非累领。分列两句作差异检测，不裁决旧法优先或现行受益资格
theorem probationRates (y : Nat) :
    ((∃ r, baseProbation r ∧ increasedProbation y r) ↔ y≤20) ∧
    (increasedProbation y 65 ↔ 35≤y) := by
  simp [baseProbation,increasedProbation];omega


abbrev laborWeeks (weeklyFloor aggregate : Nat) := 32≤weeklyFloor ∧ 25≤aggregate
abbrev laborTime (entry first second : Nat) := entry≤19370630 ∧ 25≤first+second
--@ 22621 22627 | 普通市镇工人六十五岁本人请求的二十五年可间断，仍须各计年实际至少三十二周，某年仅三十一周不能靠总周数补 | 非波士顿已接受1912法，无病伤扣除，恰有二十五服务年，固定首段十年
theorem noncontinuousService (later : Nat) :
    (laborTime 19370630 10 later ↔ 15≤later) ∧ ¬laborTime 19370701 10 30 ∧
    31+24*33≥25*32 ∧ ¬laborWeeks 31 25 ∧ laborWeeks 32 25 := by
  unfold laborTime laborWeeks;omega

abbrev excusedIllness (worked incapacity : Nat) (certificate : Bool) :=
  25≤worked+(if certificate then min incapacity 2 else 0)
--@ 22621 | 六十五岁申请者有合格履职所致疾病证明至多补两年，二十三实年可达而二十二实年不能 | 仅全年度缺勤筛选，未重计年内工时，合格医生，实年已各够周数
theorem illnessCredit (ill : Nat) :
    (excusedIllness 23 ill true ↔ 2≤ill) ∧ ¬excusedIllness 22 ill true ∧
    ¬excusedIllness 23 ill false := by simp [excusedIllness];omega

abbrev jobPromotion (accepted sameDept : Bool) (entry promoted : Nat) :=
  accepted ∧ sameDept ∧ entry<19370701 ∧ 19370701≤promoted
--@ 22624 22627 | 原工人于旧法截止日前受雇，截止后升任主管不失旧权的例外还要同部门，跨部门未过该项 | 地方§77适用且另接受§77C，未把保权条当成新授资格
theorem sameDepartment (start : Nat) (calendar : start≤19370630 ∨ 19370701≤start) :
    (jobPromotion true true start 19370701 ∧ ¬jobPromotion true false start 19370701 ↔
      start≤19370630) ∧ ¬jobPromotion true true 19370701 19370701 := by simp [jobPromotion];omega

abbrev laborOrder (vote request : Bool) (entry years : Nat) :=
  vote ∧ request ∧ entry≤19370630 ∧ 35≤years
--@ 22621 22623 22625 22627 | 本人请求且足三十五年，若按§77退休并另采§77B为65%，按§77D另有指令则为72%，相差七点 | 1937年六月末前受雇，比较两条不同退休决定，§77已满足失能及周数，§77D按三十五年支，不累领
theorem laborSubstitution (years : Nat) (h : laborOrder true true 19370630 years) :
    improvedRate years+7=72 ∧ ¬laborOrder true true 19370701 years := by
  simp [laborOrder,improvedRate] at h ⊢;omega

abbrev widowFloor (deathPay widowPay : Nat) (municipalLabor : Bool) :=
  if municipalLabor then deathPay≤2*widowPay else 2*deathPay≤3*widowPay
--@ 22622 22649 | 退时合法配偶选B后存活，按死亡时年金算的最低续付，市镇工人一半与警消三分之二在年金六百时差额带为三百至不足四百 | 两职业均经地方接受，分别适格，固定给付基数，仅比下限，另核初始减额与精算等值
theorem survivorFloor (amount : Nat) :
    (widowFloor 600 amount true ∧ ¬widowFloor 600 amount false ↔
      300≤amount ∧ amount<400) := by simp [widowFloor];omega

abbrev districtDue (succeeds : Bool) (years prior : Nat) :=
  25≤years+(if succeeds then prior else 0)
abbrev districtLiability (fireOrWater priorPension acceptanceAtNext : Bool) :=
  fireOrWater ∧ priorPension ∧ acceptanceAtNext
--@ 22626 22628 | 接收市水务后承继原工人同一工程年资，现二十年加五年可达强制年龄退休工龄门。旧养老金改由区付另须特定法及接受时点 | 受雇及地区接受时间合规，已六十五。§79只谈原地方应付特定1912或1913法养老金，非所有接收的自动后果
theorem worksTransfer (prior : Nat) :
    (districtDue true 20 prior ∧ ¬districtDue false 20 prior ↔ 5≤prior) ∧
    ¬districtLiability true true false ∧ districtLiability true true true := by simp [districtDue,districtLiability];omega

abbrev oldFire (adopted80 bothNew : Bool) := adopted80 ∧ ¬bothNew
abbrev fireRequest (newer : Bool) (age service : Nat) :=
  60<age ∧ (if newer then age<65 ∧ 20≤service else age<70 ∧ 25≤service)
--@ 22630 22632 | 非波士顿市改采§81A及B即排§80。六十二岁常任消防员自请退休的最低忠实服务由二十五年到连续二十年 | 受雇始于1937年6月底前，原采纳涵盖常任人员，固定连续、无失能。两路径分时比较
theorem fireReplacement (years : Nat) :
    (fireRequest true 62 years ∧ ¬fireRequest false 62 years ↔ 20≤years ∧ years<25) ∧
    oldFire true false ∧ ¬oldFire true true := by simp [fireRequest,oldFire]

abbrev fireRate (service : Nat) := min 72 (60+(service-20))
--@ 22631 22632 22633 | 同一最高职级薪酬基数，普通常任消防员旧率一半，改采后在符合(b)至(d)且至少二十年时至少增十点，满三十二年与(a)伤残率相同 | 比较各自已获准者，排§81A生效后的§81叠加，未把(a)的伤病条件套入(c)
theorem fireIncrease (years : Nat) (h : 20≤years) :
    50+10≤fireRate years ∧ (fireRate years=72 ↔ 32≤years) ∧
    (fireRate years=60 ↔ years=20) := by unfold fireRate;omega

abbrev compulsoryExit (entry age : Nat) := entry≤19370630 ∧ age=65
abbrev definedPension (years : Nat) (duty : Bool) := duty ∨ 20≤years
--@ 22632 22633 22636 22643 | 已采新制的常任市消防、市警或镇警消，六十五到龄无须请求，若未满二十年且非(a)伤残，所列两种金额句均不直接赋率 | 仅测旧聘且到龄者。不是待遇为零的结论，另查特殊法、转引、权利保留和人群实际可达性
theorem rateSilence (s : Nat) :
    (compulsoryExit 19370630 65 ∧ ¬definedPension s false ↔ s<20) ∧
    definedPension 3 true ∧ ¬compulsoryExit 19370701 65 := by simp [compulsoryExit,definedPension]

abbrev earlyCall (accepted mayor boston : Bool) (retired : Nat) :=
  accepted ∧ mayor ∧ ¬boston ∧ retired<19130523
abbrev callProxy (graded : Bool) (firstGrade similar : Nat) := if graded then firstGrade else similar
--@ 22634 22631 | 市应召消防员早于1913年5月23日伤残退休，经采纳仍按§80退休应召标准；有级别取一级常任，无级别看相同职责 | 非波士顿，议会市长同意，固定两参照退休金为七百和六百，不把结论延至当日
theorem historicCall (graded : Bool) :
    earlyCall true true false 19130522 ∧ ¬earlyCall true true false 19130523 ∧
    (callProxy graded 700 600=700 ↔ graded) := by cases graded <;> decide

abbrev newPolice (age service : Nat) := 55<age ∧ age<65 ∧ 20≤service
--@ 22635 22636 22641 | 1937年六月末前服务的常任市警，五十八岁二十连续年可依另采§83A自请，原§83年龄及服务窗不含；新制排原制，紧急返岗改付差额 | 非波士顿，非失能，未判返岗是否另有年金限制，固定全薪不少于年金
theorem policeReplacement (years full pension : Nat) (pay : pension≤full) :
    (newPolice 58 years ∧ ¬fireRequest false 58 years ↔ 20≤years) ∧
    full-pension+pension=full ∧ (full-pension=full ↔ pension=0) := by
  simp [newPolice,fireRequest];omega

abbrev panelVotes (yes : Nat) (accident proximate : Bool) :=
  3<2*yes ∧ (accident=true → proximate=true)
abbrev noSystem (countyDoctor : Bool) (others : Nat) := countyDoctor ∧ 2≤others
--@ 22637 22641 22644 | 无警察养老制地方按§84需市镇医生及另两医证明，§85F三医组多数不替代三人证明；事故还须多数书面因果判断 | 已按期采纳且1937年六月末前受雇，设同三医亦按程序指定，其他永久性和履职条件已足
theorem threeSignatures (v : Nat) :
    (panelVotes (v+1) true true ∧ ¬noSystem true v ↔ v=1) ∧
    ¬panelVotes 3 true false ∧ panelVotes 2 false false := by simp [panelVotes,noSystem];omega

abbrev policeService (regular appointment : Nat) := regular+appointment
--@ 22638 22643 | 镇警察部门成立前依§96受任年资在两制均计入。现连续十八年、六十二岁时，计二至六年只够替代制请求门 | 原§85按期采纳，§85E另获采纳后旧条停止适用，任期已核无重计，1937年截止合格
theorem appointmentCredit (a : Nat) :
    (fireRequest true 62 (policeService 18 a) ∧ ¬fireRequest false 62 (policeService 18 a) ↔
      2≤a ∧ a≤6) := by simp [fireRequest,policeService];omega

abbrev callCeiling (townAuthorized payment : Nat) := payment≤500 ∧ payment=townAuthorized
--@ 22639 22642 | 应召消防失能年金两种地方接受方案，五百上限与同一级常任待遇可同时匹配恰在参照额不超五百且镇授权同额 | 1946年前分别接受、基础失能门已足，比较方案，不断言同镇同时采用或法条不可调和
theorem callAlternatives (regular : Nat) :
    ((∃ fixedByTown, callCeiling fixedByTown regular) ↔ regular≤500) ∧
    ¬callCeiling 500 501 := by simp [callCeiling]

abbrev parkChoice (age park regular : Nat) (incap : Bool) :=
  60≤age ∧ 20≤park+regular ∧ incap
--@ 22640 22641 | 常任公园警六十岁、现十四年，先前同地正式警察至少六年可达到永久失能裁量退休年限门，履职无过失受伤另有强制路径 | 旧聘、地方采纳、认定永久失能，排直接工伤路径，无重计，另核医组
theorem parkPrior (r : Nat) :
    (parkChoice 60 14 r true ↔ 6≤r) ∧ ¬parkChoice 59 30 0 true := by simp [parkChoice];omega

abbrev reserveYears (optional : Bool) (actual awarded : Nat) := if optional then awarded else actual
--@ 22645 22648 | 旧聘预备人员按实际服务计入连续年限；另采§85I改为机关认定。十八年正规服务时原过二十年而另定未过的精确条件 | §§80–85F后续退休，任命在1937年7月前，无并计，实做与裁定年限外给，不主张机关可任意减记
theorem reserveSubstitution (actual awarded : Nat) :
    (20≤18+reserveYears false actual awarded ∧ 18+reserveYears true actual awarded<20 ↔
      2≤actual ∧ awarded<2) := by simp [reserveYears];omega

abbrev temporaryPay (unable retired recovered insured exhausted : Bool) :=
  unable ∧ ¬retired ∧ ¬recovered ∧ (insured=true → exhausted=true)
--@ 22646 | 应召人员无过失履职受伤致原职不能，既有保险尚未尽行权时不得先付；退休或指定医生认定已愈后不再给 | §85H补偿分支，保险限本项覆盖且地方权利均行使认定满足，未推退休金消失
theorem insuranceFirst (retired cured exercised : Bool) :
    (temporaryPay true retired cured false false ∧ ¬temporaryPay true retired cured true exercised ↔
      ¬retired ∧ ¬cured ∧ ¬exercised) ∧ ¬temporaryPay false false false true true := by
  cases retired <;> cases cured <;> simp [temporaryPay]

abbrev callPay9 (accepted : Bool) (a b c : Nat) := if accepted then 2*(a+b+c) else 9*3000
--@ 22646 22647 | 无常任成员的镇准应召者退休，已采§85H½即以周边三镇首年平均薪三分之二替代三千，恰在三镇合计一万三千五时等额 | 仅永久失能已准退的年金，三镇由主管确定，金额乘九避免舍入。不适用于原职业暂时不能的年度补偿最低额
theorem equalCallPension (a b c : Nat) :
    (callPay9 true a b c=callPay9 false a b c ↔ a+b+c=13500) ∧
    (callPay9 true a b c>callPay9 false a b c ↔ 13500<a+b+c) := by simp [callPay9];omega

abbrev helperChild (noWidow payable89 : Bool) (age grant : Nat) :=
  noWidow ∧ ¬payable89 ∧ age<16 ∧ grant≤300
--@ 22653 22654 | 镇协助警察者因公死亡，无遗孀、子女未满十六，若§89已属应付即排§88，即便尚未实际领取 | 假定年会三分之二通过、依要求协助及无过失，至多三百为裁量，给付资格与付款事实分开
theorem noDuplicateAnnuity (age : Nat) :
    (helperChild true false age 300 ∧ ¬helperChild true true age 300 ↔ age<16) ∧
    ¬helperChild true false 15 301 := by simp [helperChild]


abbrev regularElection (pay avg children : Nat) := min (3*max pay avg) (2*max pay avg+936*children)
abbrev statutoryWidow (children : Nat) := 1500+312*children
--@ 22655 22656 | 失去在职警员的未再婚遗孀，受伤时与最后十二月年均较高者为三千，§89B含子女加额从第四名触及总额封顶。§89A基础及每子上限另算 | 一般市警、两条分别假定已经接受，履职与三医多数因果已证，无其余受养人，不并领。§89B输出为三倍年额，§89A不含另设总上限
theorem dependentCeiling (n : Nat) :
    (regularElection 2400 3000 n=9000 ↔ 4≤n) ∧
    regularElection 2400 3000 0=3*(statutoryWidow 0+500) := by
  unfold regularElection statutoryWidow;omega

abbrev benefitRetro (adoptedC adoptedD before unmarried : Bool) :=
  if before ∧ unmarried then if adoptedD then 2000 else if adoptedC then 1500 else 0 else 0
--@ 22657 22658 | 旧因公死亡先于任何遗孀给付法，地方采D后C停止，先采C再采D的未再婚者增五百且不累领 | 比较同一适格事实两个接受状态，生效日同日死亡不满足严格先于；零表示本两项未赋
theorem widowPriority (old single : Bool) :
    (benefitRetro true true old single=benefitRetro true false old single+500 ↔ old ∧ single) ∧
    benefitRetro true true true true≠3500 := by cases old <;> cases single <;> decide

abbrev volunteerAnnuity (benchmark amount : Nat) := 2*benchmark≤3*amount ∧ amount≤benchmark
abbrev changeChoice (firstPayment other100A : Bool) := ¬firstPayment ∧ ¬other100A
--@ 22659 | 市镇选直接年金时基准六万，首年四万至六万，受领选择与政府选择不同，首付款后不得改，§100A不在择一范围 | §89E(a)(1)、(c)，固定合资格身故、存活配偶及正常常任基准，后续生活费调整不计，不将提前改选当权利
theorem volunteerBounds (p : Nat) :
    (volunteerAnnuity 60000 p ↔ 40000≤p ∧ p≤60000) ∧
    ¬changeChoice true false ∧ ¬changeChoice false true := by
  simp [volunteerAnnuity,changeChoice];omega

abbrev ageProcessExclusion (endedForAge : Bool) (age : Nat) := endedForAge ∧ 70≤age
--@ 22635 22636 22661 | 旧市警到龄七十终止与替代制六十五终止不同；不能把§90七十岁民事任职程序排除自动降到六十五 | 两种均为合格常任旧聘且仅因到龄，比较31章§§41–45的这一个排除，不推六十五时一定适用
theorem differingExits (age : Nat) :
    (65≤age ∧ ¬ageProcessExclusion true age ↔ 65≤age ∧ age<70) ∧
    ageProcessExclusion true 70 ∧ ¬ageProcessExclusion false 70 := by simp [ageProcessExclusion]

abbrev writtenPremium (written monthly inEffect : Bool) := written ∧ monthly ∧ inEffect
abbrev overseasOrder (ordered left outsideUSA changed : Bool) := ordered ∧ left ∧ outsideUSA ∧ ¬changed
--@ 22678 22679 | 已离州者的扶养命令原额持续扣缴仍须境外居住且未交变更令，非转让；自愿医疗保费让与须书面按月且保险在退休时有效 | 适格州年金，境外指美国之外，按指定受领人，变更后另按新令，不作其他强制执行豁免推断
theorem orderNotAssignment (abroad changed : Bool) :
    (overseasOrder true true abroad changed ∧ ¬writtenPremium false true true ↔
      abroad ∧ ¬changed) ∧ ¬writtenPremium true true false := by simp [overseasOrder,writtenPremium]

abbrev transition1919 (oldAgency removed newDept : Bool) := oldAgency ∧ removed ∧ newDept
--@ 22680 | 1919年重组只有原属被撤机构且获重组新部门任命才进入本条连续拟制，单原机构撤销不足 | 固定在法生效时受雇，权益保留及连续性仅限养老金
theorem appointments (removed assigned : Bool) :
    (removed ∧ ¬transition1919 true removed assigned ↔ removed ∧ ¬assigned) ∧
    ¬transition1919 false true true := by
  cases removed <;> cases assigned <;> decide

abbrev annuity95 (salary annual : Nat) := 2*annual≤salary ∧ annual≤2000
abbrev townGrant (vote voters : Nat) (recommended : Bool) := 2*voters≤3*vote ∧ recommended
--@ 22684 22688 | 镇年会三十一票至少二十一赞成并获推荐，员工正薪三千六百时§95年金上限一千八百 | 无其他法待遇权、永久全职至少十五年且长期有功，本人年金非遗属后续提额，授予裁量
theorem civicAnnuity (vote p : Nat) :
    (townGrant vote 31 true ∧ annuity95 3600 p ↔ 21≤vote ∧ p≤1800) ∧
    ¬townGrant 31 31 false := by simp [townGrant,annuity95];omega

abbrev oldSpouseCap (newLaw : Bool) (salary : Nat) :=
  min (salary/2) (if newLaw then 6000 else 3000)
--@ 22685 22686 | §95B地方接受后替代§95A，若旧句也作两者较小，则整元授额上限在薪资六千零二起严格提高 | 固定合格非缴费退休、无遗属选择、十五年永久全职、原配偶未再婚；原句未明写较低，列明读法，另行补至1500不计
theorem spouseCapChange (salary : Nat) :
    (oldSpouseCap false salary<oldSpouseCap true salary ↔ 6002≤salary) ∧
    oldSpouseCap true 14000=6000 := by simp [oldSpouseCap];omega

abbrev survivorOther (other own : Bool) := ¬other ∨ own
--@ 22685 22686 | 遗属另领养老金通常排除，但全因其本人服务于州或政治分支的给付保留资格；一概排除会多拒这一类 | 给定单笔其他给付，非雇员死亡派生，按两节各自生效情形
theorem ownPension (other own : Bool) :
    (survivorOther other own ∧ other ↔ other ∧ own) := by cases other <;> cases own <;> decide

abbrev districtIncrease (years prior next votes : Nat) :=
  15≤years ∧ prior<next ∧ next≤1200 ∧ 7<2*votes
--@ 22687 22688 | 区原付1199时仅可增至1200整元，七名委员会需四票且相关服务至少十五年 | 合格原员工或法定家属，区授权，非提高至1200的当然权利
theorem lastDollar (y n v : Nat) :
    (districtIncrease y 1199 n v ↔ 15≤y ∧ n=1200 ∧ 4≤v) ∧
    ¬districtIncrease 40 1200 n 7 := by unfold districtIncrease;omega

abbrev advance (state accepted eligible filed processing : Bool) (amount due : Nat) :=
  (state ∨ accepted) ∧ eligible ∧ filed ∧ processing ∧ amount≤due
--@ 22689 22690 | 申请处理中预付不能超过实欠；州财长与未采纳镇财长对同一金额筛查的差集恰为限内数额 | 已适格并办理，地方需按本条生效表决，均为可预付
theorem interimPay (a d : Nat) :
    (advance true false true true true a d ∧ ¬advance false false true true true a d ↔
      a≤d) ∧ ¬advance false true true false true 0 d := by simp [advance]

abbrev remainActive (elapsed : Nat) (living pensionStarted : Bool) := elapsed≤30 ∧ living ∧ ¬pensionStarted
abbrev thirdParty (sameInjury nonEmployer prosecuted cooperation : Bool) :=
  sameInjury ∧ nonEmployer ∧ ¬prosecuted ∧ ¬cooperation
--@ 22505 22506 | 周付全失能工伤期后另三十日在职权利遇养老金生效即截断；同伤第三方误工权利未充分追诉由会代行，不合作期间才可暂停 | 生存且受第152章所列周付，后段另按§6、7、9之一已享权者，抵销依法定精算表，非必罚
theorem incapacityAndRecovery (lag : Nat) (paid coop : Bool) :
    (remainActive lag true paid ↔ lag≤30 ∧ ¬paid) ∧
    (thirdParty true true false coop ↔ ¬coop) ∧ ¬thirdParty true false false false := by
  simp [remainActive,thirdParty]

abbrev mandatoryProgram (state accepted included excluded : Bool) :=
  (state ∨ accepted) ∧ included ∧ ¬excluded
abbrev wellnessRefund2 (cost count : Nat) := min cost (200*count)
--@ 22590 | 合格地方健康计划费用超过每人二百后半费转每人一百上限；州机关无须地方接受，31章§61A对象排除 | §94列明雇员，地方已采并按九月一日前资料获认证，退款乘二，州机关不适用地方退款
theorem wellnessLimits (c n : Nat) :
    (wellnessRefund2 c n<c ↔ 200*n<c) ∧ mandatoryProgram true false true false ∧
    ¬mandatoryProgram false true true true := by simp [wellnessRefund2,mandatoryProgram];omega

abbrev notImminent (employee employer third : Bool) :=
  if employee=employer then employee else third
abbrev intervention (days : Nat) (a b c : Bool) := 30≤days ∧ notImminent a b c
--@ 22591 | 工伤缺勤满三十工作日，只有前两位医生分歧时第三人判断才改变干预启动 | 真表示复工不迫近；计划应预先设立，进一步评估和组队另审
theorem tieBreaking (d : Nat) (a b : Bool) :
    (intervention d a b true ∧ ¬intervention d a b false ↔ 30≤d ∧ a≠b) := by
  cases a <;> cases b <;> simp [intervention,notImminent]

abbrev disciplinaryBar (breach fraud violation : Bool) := breach ∨ fraud ∨ violation
abbrev localDefense (accepted boardLawyer : Bool) (barred : Prop) :=
  accepted ∧ boardLawyer ∧ ¬barred
abbrev stateDefense (ag boardLawyer : Bool) (barred : Prop) :=
  (ag ∨ boardLawyer) ∧ ¬barred
--@ 22517 22518 | 地方已采纳与州列明委员会成员比较，满足职务范围且无排除行为时，仅总检察长代理的案件落在州条单独明列的代理情形 | 民事抗辩或和解，三种排除为证成受托失责、故意不诚实、故意违法；仅审费用补偿，损害另按258章
theorem boardDefense (ag hired : Bool) :
    (stateDefense ag hired False ∧ ¬localDefense true hired False ↔ ag ∧ ¬hired) ∧
    ¬stateDefense true true (disciplinaryBar false true false) ∧
    ¬localDefense true true (disciplinaryBar true false false) := by
  cases ag <;> cases hired <;> decide

abbrev monthlyEquivalent (payroll due : Nat) := payroll=due
abbrev unionPast (date : Nat) (majority legislature filed : Bool) :=
  19750101<date ∧ majority ∧ legislature ∧ filed
--@ 22545 22547 | 跨州委员会任职与工会代表假共同按留任应缴额缴费；工会追计1975元旦以后期间须委员会过半、立法机关批准及证书存档，另加普通利息 | 州参与且出资的委员会，被选州成员，与适格公职工会代表分别比较，无薪假可兼职，不追给薪资
theorem retroactiveLeave (day base interest : Nat) (positive : 0<interest) :
    (unionPast day true true true ↔ 19750102≤day) ∧ ¬unionPast day true true false ∧
    monthlyEquivalent base base ∧ ¬monthlyEquivalent (base+interest) base := by
  simp [unionPast,monthlyEquivalent];omega

abbrev policeUnits (late : Bool) (extraMonths : Nat) :=
  min 1800 (if late then 1200+5*extraMonths else 1440+6*extraMonths)
abbrev policeRequest (years : Nat) (own : Bool) := 20≤years ∧ own
--@ 22537 22534 | §28A满二十年自请州警转§26(3)(c)，2012年4月2日前入制六十额外月、此日起一百二十月达75%上限，两代同额恰在后者封顶后 | 时间按二十年后且五十五岁生日月末前合格整月，排未满年资另款及退役补贴；比率单位为一个百分点的二十四分之一
theorem policeTranches (m : Nat) :
    policeRequest 20 true ∧ ¬policeRequest 20 false ∧
    (policeUnits false m=1800 ↔ 60≤m) ∧ (policeUnits true m=1800 ↔ 120≤m) ∧
    (policeUnits true m=policeUnits false m ↔ 120≤m) := by simp [policeRequest,policeUnits];omega

abbrev stateCustody (group4 custody transport : Bool) := (group4 ∧ custody) ∨ transport
abbrev countyCustody (jail correction : Bool) := jail ∨ correction
abbrev veteranAddition (years : Nat) := min 300 (15*years)
--@ 22549 22550 | 惩教部门运输职与县警长办公室监所职分别可走二十年申请路径，若可计年限亦满二十，退役身份每年十五补贴必封顶 | 运输为独立列举，县限监所或惩教人员。固定本人请求及足额机关服务，补贴按整年或零年部分上取整
theorem custodyVeterans (y : Nat) :
    stateCustody false false true ∧ ¬stateCustody true false false ∧
    countyCustody true false ∧ (veteranAddition y=300 ↔ 20≤y) := by
  simp [stateCustody,countyCustody,veteranAddition];omega

abbrev correctionTwelfths (m : Nat) := 600+m
--@ 22549 22550 | 州县两款最后十二月年均半额起，超过二十年每整月加百分之一的十二分之一，六十个月为55% | 按基数百分点读法，截止年龄当月末日前，另核其他上限和个人补贴，仅作条内公式
theorem custodyGrowth (m : Nat) :
    correctionTwelfths (m+12)=correctionTwelfths m+12 ∧
    (correctionTwelfths m=12*55 ↔ m=60) := by unfold correctionTwelfths;omega


abbrev refundWindow (ends request paid : Nat) (entitled effective : Bool) :=
  (¬entitled ∨ ¬effective) ∧ ends≤request ∧ request≤paid ∧ paid≤request+60
--@ 22489 22498 | 按§10获年金资格而未生效，终止后十日书面请求，退还累计扣缴的一次支付窗最晚为终止后七十日 | 另无§§3、11、15、25特例或扣押，规定表格，全部相对日序，从终止日算零
theorem refundAfterExit (d : Nat) :
    (refundWindow 0 10 d true false ↔ 10≤d ∧ d≤70) ∧
    ¬refundWindow 0 10 20 true true ∧ ¬refundWindow 11 10 20 false false := by
  simp [refundWindow]

abbrev specialInterest (entry months : Nat) (voluntary : Bool) :=
  19840101<entry ∧ voluntary ∧ months<120
--@ 22498 | 1984年首日后入制自愿退出，未满一百二十个月按3%利率，届满失该特例；全额正常利率不等于本金的百分之百 | 仅适用有退还权者，未直接推另一正常利率的数值
theorem refundInterest (m : Nat) :
    (specialInterest 19840102 m true ∧ ¬specialInterest 19840102 (m+1) true ↔ m=119) ∧
    ¬specialInterest 19840101 12 true ∧ ¬specialInterest 19850101 12 false := by
  simp [specialInterest];omega

abbrev agencyAnswer (d : Nat) (unforeseen alerted target : Bool) :=
  d≤15 ∨ (unforeseen ∧ alerted ∧ target)
--@ 22498 22514 | 退扣申请人与合格配偶受益人两类欠抚养费通知，十五日内不能回复若因不可预见情形仍须说明情形和预计日 | 已收所需资料，均有欠款，仅测试延期告知内容，不能据此无限期延迟
theorem unforeseenDelay (d : Nat) (explained predicted : Bool) :
    (agencyAnswer d true explained predicted ∧ ¬agencyAnswer d false true true ↔
      15<d ∧ explained ∧ predicted) := by
  cases explained <;> cases predicted <;> simp [agencyAnswer]

abbrev fedPlanCheck (government applicable satisfied : Bool) :=
  government ∧ (applicable=true → satisfied=true)
--@ 22503 | 对政府计划适用的联邦最低分配要求独立于州内支付期限，州内按时不足以消除未满足的联邦门 | §414(d)政府计划前提及§401(a)(9)与现行规章适用性和履行状态用外部参数，不据此推联邦起领年龄
theorem governmentPayments (applies : Bool) :
    (refundWindow 0 0 60 false false ∧ ¬fedPlanCheck true applies false ↔ applies) ∧
    fedPlanCheck true true true := by cases applies <;> decide

abbrev teacherDeduction (teacherSystem optedOut : Bool) := teacherSystem ∧ ¬optedOut
abbrev payTreasurer (teacherSystem optedOut : Bool) := teacherSystem ∧ optedOut
--@ 22515 22511 22513 | 非波士顿校委会雇用的法定教师进入教师系统，32B保费默认扣，明确退出改本人付地方财长，不能再当自愿让与重复扣 | 按2025年7月起第一段、合格投保退休成员，养老金足额。波士顿校委会教师入波士顿系统，仅排本路径
theorem teacherPremium (boston optOut : Bool) :
    ((teacherDeduction (!boston) optOut ∨ payTreasurer (!boston) optOut) ↔ ¬boston) ∧
    ¬(teacherDeduction (!boston) optOut ∧ payTreasurer (!boston) optOut) := by
  cases boston <;> cases optOut <;> decide

abbrev employerBill (checkAmount premium : Nat) (notice : Bool) :=
  checkAmount<premium ∧ notice
--@ 22512 22513 | §19A支票不足须另通知原雇主才触发补开账单，与§19B教师系统保费变动通知后三十日内报修订表独立 | 两类扣费程序分别检验，不以支票不足取消投保，不混淆财政年初五月一日名单
theorem premiumShortfall (amount days : Nat) :
    (employerBill amount 100 true ∧ ¬employerBill amount 100 false ∧ days≤30 ↔
      amount≤99 ∧ days≤30) ∧ ¬employerBill 100 100 true := by simp [employerBill];omega

abbrev serviceLeave (authorized paid disabled board : Bool) (months : Nat) :=
  authorized ∧ (paid ∨ disabled ∨ board ∨ months≤12)
abbrev countyBallot (active : Prop) (postmark : Nat) := active ∧ postmark≤20
--@ 22552 22516 | 获准无薪休假十三个月，失能或担任退休会职责可维持在职，郡选举仍须二十日邮戳门 | §3(1)及§20的在职县成员路径，无其他离职，休假同月日计，固定候选及信封合格，未排除其他成员路径
theorem ballotEligibility (medical board : Bool) (postmark : Nat) :
    (countyBallot (serviceLeave true false medical board 13) postmark ↔
      (medical ∨ board) ∧ postmark≤20) ∧ ¬countyBallot (serviceLeave true true false false 20) 21 := by
  simp [serviceLeave,countyBallot]

abbrev statePlan64 (stateService compensated eligible : Bool) :=
  stateService ∧ compensated ∧ ¬eligible
--@ 22556 22552 | 无薪假仍属在职者与无加入资格者不同。§3A转第29章§64须州服务且获州报酬并无加入资格 | 假定在职仍有资格，未展开被转条的扣款办法
theorem inactiveIsDifferent (eligible : Bool) :
    (statePlan64 true true eligible ↔ ¬eligible) ∧ serviceLeave true false false false 12 ∧
    ¬statePlan64 true false false := by simp [statePlan64,serviceLeave]

abbrev discloseGift (interested : Bool) (first second : Nat) := interested ∧ 100<first+second
--@ 22519 | 直接利害来源年度赠礼合计超一百才过金额门，每笔均未超过也能触发，恰一百不触发 | 董事会成员同一来源同一公历年，两笔市值可定，无其他例外
theorem aggregateDisclosure (a : Nat) (h : a≤100) :
    (discloseGift true 60 a ↔ 41≤a) ∧ ¬discloseGift false 60 a ∧ ¬discloseGift true a 0 := by
  simp [discloseGift];omega

abbrev timelyRemand (lag : Nat) (defect : Bool) := lag≤30 ∧ defect
--@ 22520 22489 | §10终止退休金获批后主管收到通知起三十日内可据瑕疵书面发回，逾期无作为视为认可；存在瑕疵不自动停止时钟 | defect为不法程序、缺实质证据、专断或欺诈虚假之一，lag为首次动作，未断言消灭司法救济
theorem deemedApproval (d : Nat) (bad : Bool) :
    (bad ∧ ¬timelyRemand d bad ↔ bad ∧ 30<d) ∧ timelyRemand 30 true := by
  cases bad <;> simp [timelyRemand]

abbrev excludeVendor (asked written : Bool) (noticeLag : Nat) :=
  if asked then written=true else 14≤noticeLag
--@ 22521 | 供应商收到拟禁入通知，第十四日请求听证且当日收件，无延期最迟第七十四日听证，请求后仅等十四日不能替代书面决定 | 禁入而非暂停，written含充分证据及必要期间的具体认定，不将听证日当决定日
theorem vendorDecision (r h : Nat) (req : r≤14) (deadline : h≤r+60) :
    h≤74 ∧ (h=74 → r=14) ∧ excludeVendor false false 14 ∧
    ¬excludeVendor true false 74 := by simp [excludeVendor];omega

abbrev extraTime (mutually : Bool) (days : Nat) := mutually ∧ days≤45
--@ 22531 | 最优合格响应方与委员会合意延长接受期至多四十五日；若另已构成一项违法授标，二倍损失和诉费不计入二千没收上限 | 第23B列举服务采购，单一责任人、无分摊，超期本身不自动构成违法
theorem awardRemedy (d loss costs fine : Nat) (h : fine≤2000) :
    (extraTime true d ∧ ¬extraTime true (d+1) ↔ d=45) ∧
    fine+2*loss+costs≤2000+2*loss+costs ∧ ¬extraTime false 1 := by
  simp [extraTime];omega

abbrev escalation (notice persists : Bool) := notice ∧ persists
--@ 22532 | 发现不遵守并发通知仍持续即交总检察长，故意是另项处罚条件，非移交必需 | 固定受§§1–28约束，已认定违反，故意拒绝或怠于遵守，未代法院判罚
theorem nonWillful (ongoing intent : Bool) :
    (escalation true ongoing ∧ ¬(ongoing ∧ intent) ↔ ongoing ∧ ¬intent) ∧
    ¬escalation false true := by cases ongoing <;> cases intent <;> decide

abbrev fundingFloor (pay1 pay2 rec : Nat) := 13*(pay1+pay2)≤1000*rec
--@ 22524 | 州长对参与系统PRIT减负建议不得低于两薪资科目合计1.3%，各报一项达标不足 | 年度01和02科目，建议非已拨款，举十万、五万为例
theorem salaryPool (r : Nat) :
    (fundingFloor 100000 0 r ∧ ¬fundingFloor 100000 50000 r ↔
      1300≤r ∧ r<1950) := by unfold fundingFloor;omega

abbrev localSchedule (newAmort payment : Nat) :=
  200*newAmort≤209*20000 ∧ 100*payment≥95*100000
--@ 22526 | 适用地方供款表的摊还分量年增不超4.5%，本年支付至少上年拨款95%。两项分母不同 | 非州雇员或教师系统，已采纳，旧摊还两万、旧拨款十万；不处理基金价值底线、特殊更新或精算另期
theorem independentBases (m p : Nat) :
    (localSchedule m p ↔ m≤20900 ∧ 95000≤p) ∧ localSchedule 20900 95000 ∧
    ¬localSchedule 20901 100000 := by unfold localSchedule;omega

abbrev priorFunds (transition currentFunds : Nat) := transition=5 ∧ currentFunds=7
--@ 22535 22522 | §27过渡分配列五，§22现行用途账户列七。强加同一数量变量会使两个数词无法同时满足 | 1946年期初转账与一般入账口径比较，不推法律矛盾、两新增账户追溯适用或转账无效
theorem fundCounts (n : Nat) : ¬priorFunds n n ∧ priorFunds 5 7 := by unfold priorFunds;omega

abbrev separateCosts (base admin higher cola transfer : Nat) :=
  transfer=base+admin+higher+cola
--@ 22525 22522 | 州一般基金足额转入养老金负债基金后，三类另转项目须分账；仅计主项不漏款恰在三项全零 | 固定年度，行政、高教与1981年7月起地方生活费调整补偿不重计，允许分批，合计仅查总额
theorem omissions (b a h c : Nat) :
    (separateCosts b a h c b ↔ a=0 ∧ h=0 ∧ c=0) := by unfold separateCosts;omega

abbrev fiscalReview (competent senate house : Bool) (lag : Nat) :=
  (competent ∨ senate ∨ house) ∧ lag≤90
--@ 22527 | 法定养老金调整影响报告经主管联合常设委员会或任一院筹款委员会请求即可触发，单院请求九十日内应报 | 固定涉及福利或供款及潜在精算责任，非普通议员询问
theorem singleChamber (d : Nat) :
    (fiscalReview false true false d ∧ ¬fiscalReview false false false d ↔ d≤90) ∧
    ¬fiscalReview true true true 91 := by simp [fiscalReview]

abbrev grandfatherFloor (minimum increase newBase : Nat) := max (minimum+increase) newBase
--@ 22533 | 1945末已入制且满足旧龄及工龄条件，旧最低额加适用增加额形成保障，忽略增额会低估的精确带 | 旧最低1000、适用增额100，其他正常年金额为变量，非所有早期成员自动享有
theorem guaranteedIncrease (n : Nat) :
    (grandfatherFloor 1000 100 n>grandfatherFloor 1000 0 n ↔ n<1100) := by
  unfold grandfatherFloor;omega

abbrev ballotMajority (yes no : Nat) := no<yes
--@ 22536 | 一般镇在州选举上按该问题有效投票多数决定，非全体参加选举者多数。六十赞成五十反对时另有十人漏答即可分歧 | 尚未接受、排特殊法系统路径，不以投票日代生效日
theorem townMajority (blank : Nat) :
    (ballotMajority 60 50 ∧ ¬ballotMajority 60 (50+blank) ↔ 10≤blank) := by
  unfold ballotMajority;omega


-- GIC mandates. All insured status and all qualifications named in the scopes are fixed.
def planCap (x : Nat) := min x 200
def dietCap (x : Nat) := min x 5000
def hairCap (x : Nat) := min x 350

--@ 22705 22706 22710 | 三笔独立年度合格费用总上限可达5550恰在各笔均达各自门槛，超支不可跨类调剂 | 合格退休参保者，有拨款且满足计划条件，遗传性氨基酸疾病低蛋白食品、癌症治疗脱发书证必要且已保其他假体，其他限制不收紧；仅比较上限
theorem independentAnnual (eye diet hair : Nat) :
    planCap eye + dietCap diet + hairCap hair = 5550 ↔
      200 ≤ eye ∧ 5000 ≤ diet ∧ 350 ≤ hair := by
  unfold planCap dietCap hairCap
  omega

def milk (months : Nat) (infant mother : Bool) := months < 6 ∧ (infant ∨ mother)
def hospice (months : Nat) := months ≤ 6

--@ 22707 22727 | 六个月预期寿命通过临终关怀时间门，六个月婴儿不通过供乳门；未满六月时婴儿或母亲任一法定障碍即足 | 不同计时对象；前者终末期、许可与医师授权，后者合格乳库、有书面医嘱、医疗必要、住院治疗列明风险或可获益疾病，母方须经哺乳支持仍不足
theorem sixDifferent (t : Nat) (infant mother : Bool) :
    hospice 6 ∧ ¬milk 6 infant mother ∧
    (milk t infant mother ↔ hospice t ∧ t ≠ 6 ∧ (infant ∨ mother)) := by
  cases infant <;> cases mother <;> simp [milk,hospice] <;> omega

def shortBirth (cesarean : Bool) (h : Nat) := h < (if cesarean then 96 else 48)
def timelyScreen (testHour dischargeHour : Nat) (reg : Bool) := testHour < dischargeHour ∨ reg

--@ 22708 22711 | 同住院时长仅剖宫产属提前出院恰在48至未满96小时；出院同时筛查须另看规章路径 | 适用修文后的母婴最低保障时长，缩短须依规由主诊与母亲协商决定；医院转家长照护，未排除别法保障
theorem infantHours (h : Nat) (reg : Bool) :
    ((shortBirth true h ∧ ¬shortBirth false h) ↔ 48 ≤ h ∧ h < 96) ∧
    (timelyScreen h h reg ↔ reg) := by
  simp [shortBirth,timelyScreen]
  omega

def marrow (metastatic criteria : Bool) := metastatic ∧ criteria
def typing (a b dr : Bool) := a ∨ b ∨ dr

--@ 22709 22713 | 仅测DR亦可达供者配型项目门，不推出同时满足乳癌骨髓移植保障的两道门 | 配型确属确定捐献适合性所必需且符合部门细则；另一门为乳癌转移与卫生部门条件，不否认其他给付路径
theorem separateMarrow (progressed criteria : Bool) :
    typing false false true ∧ (¬marrow progressed criteria ↔ ¬progressed ∨ ¬criteria) := by
  cases progressed <;> cases criteria <;> simp [marrow,typing]

def education (direct affiliated : Bool) := direct ∨ affiliated
def shoes (certified prescribed supplier : Bool) := certified ∧ prescribed ∧ supplier

--@ 22712 | 糖尿病教育人员经缔约方关联即可过网络门，足病鞋缺指定供应者则有证有方仍不足 | 持证糖尿病人员，重度足病，待遇种类、合法处方、医疗必要及其他计划条款均满足；不推出须签约
theorem diabetesNetwork (affiliated supplier : Bool) :
    (education false affiliated ∧ ¬shoes true true supplier ↔ affiliated ∧ ¬supplier) := by
  cases affiliated <;> cases supplier <;> simp [education,shoes]

def limbCoins (outside allHigher : Bool) (pct : Nat) := allHigher ∨ pct ≤ (if outside then 40 else 20)

--@ 22714 22710 | 已保人工肢体触发其他假体前提，但不能套用头发假体专属年限额，网外与网内比例数值门相差20点 | 四肢假体或维修；承保网外且合理，未触发全部较高比例例外；排除全保单总限，假发合格费用超350
theorem limbLimits (cost pct : Nat) (h : 350 < cost) :
    hairCap cost < cost ∧
    ((limbCoins true false pct ∧ ¬limbCoins false false pct) ↔ 20 < pct ∧ pct ≤ 40) := by
  simp [hairCap, limbCoins]
  omega

def cleft (age : Nat) (related : Bool) := age < 18 ∧ related

--@ 22715 | 未足18岁与先天裂隙处置相关性缺一不可，年龄并不使无关正畸受保 | 雇员计划已保儿童；主诊开方，证明必要且属于列明服务，其他待遇条件满足
theorem orthodontic (age : Nat) :
    (cleft age true ∧ ¬cleft age false ↔ age+1≤18) := by simp [cleft];omega

def parityStep (oldTarget oldRef newTarget newRef : Nat) :=
  newTarget ≤ newRef ∧ newTarget ≤ oldTarget ∧ newRef ≤ oldRef

--@ 22716 22717 | 仅看自付额且其余相同时，两类药的同额调平都不得超过原先较低一方 | 抗癌口服对已保静注或注射、目录防滥用对已保普通阿片；仅为达标而变动，非一般冻结
theorem parityByReduction (a b common : Nat) :
    parityStep a b common common ↔ common ≤ min a b := by
  unfold parityStep
  omega

def addiction (hours plan : Nat) := hours ≤ 48 ∧ plan ≤ 48
def mental (hours plan : Nat) := hours ≤ 72 ∧ plan ≤ 72

--@ 22719 22724 | 精神急症与戒治急症均免事前审批，但只有前者及时通知恰在两项较晚者超过48且不超72小时 | 两组已具医疗必要性，分别自入院起算，通知入院并给初始方案，非逾期失权规则
theorem afterAdmission (h p : Nat) :
    (mental h p ∧ ¬addiction h p) ↔ 48 < max h p ∧ max h p ≤ 72 := by
  unfold mental addiction
  omega

def combinedTreatment (acute stable : Nat) := acute + stable ≤ 14
def bypass (coveredN licensed certified : Bool) := coveredN ∨ (¬coveredN ∧ (licensed ∨ certified))

--@ 22718 22719 | 急症与稳定期各七天已用满合计期间，余下属17M的住院服务仍能由许可或认证取得免预审 | 后一笔独立确定未受17N覆盖；不把第15日自动归类，不将可于第7日开启利用审查当事先批准
theorem twoWeeks (extra : Nat) (licensed certified : Bool) :
    (combinedTreatment 7 (7+extra) ↔ extra=0) ∧
    (bypass false licensed certified ↔ licensed ∨ certified) := by
  simp [combinedTreatment,bypass]
  omega

def eyeRefill (original : Bool) (want allowed : Nat) := original ∧ want ≤ allowed
def remainingCharge (added : Nat) := added=0

--@ 22720 22721 | 眼药水追加请求量恰等原方注明量过数量门，另一张二类麻醉药部分配发后补足不得另收费 | 17O仅取2016 c.454枝，既保且符Part D指引；17P系依94C第18节少量配发的有成本分摊药
theorem distinctRefills (a extra charge : Nat) :
    (eyeRefill true (a+extra) a ∧ remainingCharge charge ↔ extra + charge = 0) := by
  simp [eyeRefill,remainingCharge]
  omega

def controls (nonOpioid first second : Nat) := nonOpioid ≤ min first second

--@ 22722 | 两种合格阿片管控强度不同时，以较严者为参照会错放两端之间的非阿片药管控 | 2025年7月1日起订立续订或修改，临床适宜且非阿片药经FDA批准治痛；单一可比强度轴
theorem leastRestriction (lo hi trial : Nat) (h : lo < hi) :
    (trial ≤ hi ∧ ¬controls trial lo hi) ↔ lo < trial ∧ trial ≤ hi := by
  unfold controls
  omega

def neuro (date : Nat) (takesEffect renew : Bool) := 20220101 ≤ date ∧ (takesEffect ∨ renew)
def analgesia (date : Nat) (entered renew changed : Bool) :=
  20250701 ≤ date ∧ (entered ∨ renew ∨ changed)

--@ 22722 22723 | 续约可只触发儿童神经综合征新版而不达疼痛管理新版，纯修改在后者界日反向区分 | 有效日期编码YYYYMMDD，单看此次合同事件，不排除先前已适用
theorem policyEvents (date : Nat) :
    ((neuro date false true ∧ ¬analgesia date false true false) ↔
      20220101 ≤ date ∧ date < 20250701) ∧
    (analgesia 20250701 false false true ∧ ¬neuro 20250701 false false) := by
  simp [neuro,analgesia]

def fertility (direct indirect recommended : Bool) := (direct ∨ indirect) ∧ recommended

--@ 22725 | 仅间接影响即可满足生育力保存因果门，但仍须符合标准服务推荐门 | 诊断疾病经治疗很可能影响生育且专业机构认可，合格医师依指南推荐，按其他妊娠相关程序范围
theorem indirectCause (indirect recommended : Bool) :
    fertility false indirect recommended ↔ indirect ∧ recommended := by simp [fertility]

def screening (postpartum major compliant : Bool) := (postpartum ∨ major) ∧ compliant
def visitShare (taxLoss : Bool) (charge : Nat) := if taxLoss then 0 < charge else charge=0

--@ 22726 22728 | 重大抑郁筛查无需再标产后，合规产后家访免分摊另受税收资格例外 | 分属两项服务，筛查按111章247，家访按248；税法管辖且禁止分摊会丧失免税资格才记例外，不推及筛查收费
theorem postpartumDistinct (tax : Bool) (cost : Nat) :
    screening false true true ∧ (visitShare tax cost ↔ (tax ↔ 0 < cost)) := by
  cases tax <;> simp [screening,visitShare] <;> omega

def antagonistRate (amount average balance : Nat) := amount ≤ average ∧ balance = 0
def coachRate (amount massHealth : Nat) := massHealth ≤ amount

--@ 22729 22730 | 假设同额率表，拮抗剂医疗待遇上限与康复辅导合同下限有共同可行金额恰在后者基准不高于前者 | 两项分属不同服务、法律不要求同额；开立或下令机构配发不得差额账单，辅导员合法执业且范围内
theorem dualPrices (average benchmark : Nat) :
    (∃ p, antagonistRate p average 0 ∧ coachRate p benchmark) ↔ benchmark ≤ average := by
  unfold antagonistRate coachRate
  constructor
  · rintro ⟨p,hp,hb⟩
    omega
  · intro h
    exact ⟨benchmark,⟨h,rfl⟩,Nat.le_refl _⟩


def chronicShare (brand tax : Bool) (d : Nat) := if brand then d≤25 else visitShare tax d

--@ 22731 | 非税例外下，同一30日份正额共付仅指定品牌药可过此门且最多25美元 | 2025年7月1日后已续订，指定品牌与仿制药分别比较，无免赔或共同保险；不把连续给药过渡当指定
theorem chronicDrug (fee : Nat) :
    (chronicShare true false fee ∧ ¬chronicShare false false fee ↔ 1≤fee ∧ fee≤25) := by
  simp [chronicShare,visitShare]
  omega

def chargeCeiling (bill allowed : Nat) := bill ≤ allowed
def estimateCeiling (bill told : Nat) := bill ≤ told

--@ 22735 22746 | 同一笔已披露自付服务同时受核定额与先前披露额约束，过前一门不保证过后一门 | 仅第4节保单，实际提供相同必要服务，排除计划另准共付免赔及意外追加服务，金额同口径
theorem disclosedCap (bill allowed told : Nat) :
    (chargeCeiling bill allowed ∧ estimateCeiling bill told ↔ bill ≤ min allowed told) ∧
    (chargeCeiling 35 40 ∧ ¬estimateCeiling 35 30) := by
  unfold chargeCeiling estimateCeiling
  omega

def residual (days visits : Nat) := 60≤days ∧ 24≤visits

--@ 22737 | 其余DSM病种一年内恰有84个抽象单位可分给两个独立最低限额时唯一分配为60日与24次 | 12个月内医疗必要，不属本节其他类及(i)例外；合计预算纯作错误编码测试，住院日不可替代门诊
theorem separateUnits (days visits : Nat) (h : days+visits=84) :
    residual days visits ↔ days=60 ∧ visits=24 := by unfold residual;omega

def careTeam (primary mgr consult : Bool) := primary ∧ mgr ∧ consult
def annualExam (primary licensed : Bool) := primary ∨ licensed

--@ 22738 22752 | 仅有基层医师可达年度心理健康检查人员门，却必须另具管理人与精神科协作才满足协作照护团队定义 | 合资格人员，结构化管理及定期会诊等相应职能随角色具备；不把协作条件加给普通年度检查
theorem collaboration (manager consultant : Bool) :
    annualExam true false ∧ (¬careTeam true manager consultant ↔ ¬manager ∨ ¬consultant) := by
  cases manager <;> cases consultant <;> simp [annualExam,careTeam]

def reportsDue (senate house governor : Nat) := senate ≤ 930 ∧ house ≤ 930 ∧ governor ≤ 930
def annualParity (sent : Nat) := sent ≤ 701

--@ 22736 22739 | 同年同日提交时，质量年报三处均及时而平权年报逾时的窗口恰为7月1日后至9月30日 | MMDD有效日期，前者由委员会送两院书记和州长，后者由同时提供身心等法定待遇的计划送委员会
theorem reportGap (date : Nat) :
    (reportsDue date date date ∧ ¬annualParity date) ↔ 701 < date ∧ date ≤ 930 := by
  unfold reportsDue annualParity
  omega

def hearing (age elapsed left right : Nat) :=
  if age ≤ 21 ∧ 36 ≤ elapsed then min left 2000 + min right 2000 else 0

--@ 22740 | 双耳各一台可合计达4000美元恰需年龄不超21、间隔足36月且两侧价格各达2000 | 同一时间上次双耳给付，听损与医师必要性书证均具备，比较法定设备额度不计额外计划及配套服务
theorem earsSeparate (age elapsed l r : Nat) :
    hearing age elapsed l r = 4000 ↔ age ≤ 21 ∧ 36 ≤ elapsed ∧ 2000 ≤ min l r := by
  unfold hearing
  split <;> omega

def autismExemption (expense increase : Nat) (approved : Bool) :=
  100<expense ∧ 100<increase ∧ approved

--@ 22743 | 自闭症康复三年豁免须两项比例均严格超过100基点，任一恰等则即使批准仍不足 | 2010年末未保新增服务，至少一年经验期，法定精算书面认证、仅该成本导致涨费，适格承保人；不排自愿继续
theorem twoPercentTests (expense increase : Nat) :
    (autismExemption expense increase true ↔ 101 ≤ min expense increase) ∧
    ¬autismExemption 100 increase true := by simp [autismExemption];omega

def speechRoute (school : Bool) := ¬school
def trisomy (d : Nat) (whole part : Bool) := d ≥ 20260101 ∧ (whole ∨ part)

--@ 22740 22744 | 2026年起唐氏综合征部分额外拷贝亦过专项言语治疗病种门，校内场所仍不走通用言语条款 | 细胞分裂错误，合法持证、医疗必要，比较条文字面触发；不解决专项是否承接场所限制
theorem schoolSetting (date : Nat) :
    (trisomy date false true ∧ ¬speechRoute true ↔ 20260101 ≤ date) := by
  simp [trisomy,speechRoute]

def contraceptive (first priorFull : Bool) (months : Nat) :=
  if first then months ≤ 3 else months ≤ 12 ∧ (months = 12 → ¬priorFull)

--@ 22747 | 后续一次发满十二个月取决于本计划年未有一次发满，首次仅三个月 | 同一处方且其他保障条件具备，不依首次是否在该计划；只比较整笔配发
theorem fullFill (prior : Bool) :
    (contraceptive false prior 12 ↔ ¬prior) ∧ ¬contraceptive true prior 4 ∧
    contraceptive true prior 3 := by simp [contraceptive]

def cessation (fees authFree total : Nat) := fees=0 ∧ 1≤authFree ∧ authFree≤total

--@ 22748 | 两种处方通用戒烟产品均无分摊仍可仅一种免预审，零种免预审则不合 | 两种均FDA批准、医疗人员开方，固定均为可及产品且其他管理合理合法；费用为合计
theorem cessationProducts (n : Nat) :
    cessation 0 n 2 ↔ n=1 ∨ n=2 := by unfold cessation;omega

def behavioralRate (phone video office : Nat) := office ≤ phone ∧ office ≤ video
def neutral (emergency regular : Nat) := emergency = regular

--@ 22750 22751 | 假定同等条件急救项目与普通项目报销无差别，面诊基准相同下，两种远程行为服务均不得低于该基准 | 约定非歧视在单一金额轴为同额，175章第1节必要项目；网内且符176O所列提供者，仅同一服务计次
theorem emergencyComparison (p v e r : Nat) (h : neutral e r) :
    behavioralRate p v e ↔ r ≤ min p v := by
  unfold neutral at h
  unfold behavioralRate
  omega

def preservedGuidance (date : Nat) := date ≤ 20230701
def hsaLift (qualifies needed preventive : Bool) := qualifies ∧ needed ∧ ¬preventive

--@ 22753 22754 | 旧指引兜底恰含2023年7月1日；即使需维持HSA资格，联邦预防照护例外仍阻断豁免 | 2026年1月1日后续保且指引有效，服务独立符合两节不同定义，非年中推荐变动；不将所有筛查都视作联邦预防
theorem doublePreventive (d : Nat) (need : Bool) :
    (preservedGuidance (20230701+d) ↔ d=0) ∧ ¬hsaLift true need true := by
  simp [preservedGuidance,hsaLift]
  omega

def lateChallenge (fraud suit paid absent : Bool) := fraud ∨ suit ∨ paid ∨ absent
def earlyChallenge (age days lead : Nat) := age < 12 ∧ 30 ≤ days ∧ 15 ≤ lead

--@ 22759 | 预计他方给付的调整须另给15日预告，早期纠正期满30天也不能抵销；超过十二月后另有独立例外 | 行为服务法定提供者、书面理由及补正说明齐备且须补正；晚期仅测试未提供服务一枝，不定恰满12月
theorem denialTracks (lead : Nat) (absent : Bool) :
    (earlyChallenge 11 30 lead ↔ 15 ≤ lead) ∧ (lateChallenge false false false absent ↔ absent) := by
  simp [earlyChallenge,lateChallenge]

def lifeBasic (death accident : Nat) := death=10000 ∧ accident=10000
def localBasic (death accident : Nat) := 2000 ≤ death ∧ 2000 ≤ accident
def autoStarts (eligible effective today : Nat) := max eligible effective ≤ today

--@ 22760 22761 22803 | 州自动投保从两日期较晚起，基础双一万必达地方双两千下限，地方过线不反推州定额 | 普通在职、未书面退出、无自选附加或之前连续保障，资格和保险均持续；地方已接受本章
theorem twoPolicies (e f day d a : Nat) :
    (autoStarts e f day ↔ e≤day ∧ f≤day) ∧ (lifeBasic d a → localBasic d a) ∧
    localBasic 2000 10000 ∧ ¬lifeBasic 2000 10000 := by
  unfold autoStarts lifeBasic localBasic
  omega

def stateForm (commission : Bool) := commission=true
def unitForm (treasurer approved booklet : Bool) := treasurer ∧ approved ∧ booklet

--@ 22762 22804 | 双轨各自交齐须分别送委员会与地方司库，地方已发册也不抵发前批准 | 不同员工并行，均须完整登记；地方以手册分发路径，费用由保险方负担
theorem forms (commission treasurer approved : Bool) :
    stateForm commission ∧ unitForm treasurer approved true ↔
    commission ∧ treasurer ∧ approved := by simp [stateForm,unitForm]

def stateContract (term premium budget : Nat) := term≤5 ∧ premium≤budget
def services (term : Nat) (best : Bool) := best ∧ term≤5
def wellness (term : Nat) (funded : Bool) := funded ∧ term≤5

--@ 22757 22758 22745 | 同期订保、附加管理服务与健康计划均过年期数值门仍受月度州份额预算限制 | 最佳利益等均满足，健康项目拨款到位且满足评估保密；假定三合同同期限，未把服务合同裁量变强制
theorem threeContracts (years cost budget : Nat) :
    (stateContract years cost budget ∧ services years true ∧ wellness years true ↔
      years≤5 ∧ cost≤budget) ∧
    (services 5 true ∧ wellness 5 true ∧ ¬stateContract 5 (budget+1) budget) := by
  simp [stateContract,services,wellness]
  omega

def appointive (reached : Bool) : Nat := if reached then 15 else 13
def partyOK (reached : Bool) (same : Nat) := 100*same ≤ 55*appointive reached

--@ 22749 | 第19节转入达到45000人触发两席增补，单一政党任命席上界从7升8，恰多容一席 | 满编比较，分母排除两当然席，按触发历史而非实时在册数，不检其余提名资格
theorem commissionParty (same : Nat) :
    (partyOK false same ↔ same≤7) ∧ (partyOK true same ↔ same≤8) ∧
    (partyOK true same ∧ ¬partyOK false same ↔ same=8) := by
  simp [partyOK,appointive]
  omega

def reportFunds (received invested spent : Bool) := received ∧ invested ∧ spent
def roster (annual requested answered : Bool) := annual ∧ (requested → answered)

--@ 22755 22766 | 雇员基金收支都有却缺投资仍未满足年报，咨询名单定期已交后另有请求须回应 | 委员会年度基金报告与咨询委员会名单分列；假定两次独立事件，非提名推荐义务
theorem annualRecords (asked answered invested : Bool) :
    (reportFunds true invested true ∧ roster true asked answered ↔ invested ∧ (asked → answered)) := by
  simp [reportFunds,roster]

def bankRisk (retained largest combined : Nat) := 8*largest≤retained ∧ 4*combined≤retained

--@ 22765 22766 | 假定净保费中员工退休者占一半，超额红利16份留8份入信托，则两银行各一份合格而单行两份越限 | 孤立员工留存余额无其他信托资产，非特别准备金；25%总额与其半单行分别算，忽略别类限制
theorem bankConcentration (u : Nat) (h : 0<u) :
    bankRisk (16*u/2) u (2*u) ∧ ¬bankRisk (16*u/2) (2*u) (2*u) := by
  unfold bankRisk
  omega

def stateTransfer (free comparable : Bool) := free ∧ comparable
def cityTransfer (free comparable dependentNoA second : Bool) :=
  free ∧ comparable ∧ ¬(dependentNoA ∧ second)

--@ 22732 22784 | 同类退休者州转保条文本身触发而地方不触发，恰需本人免费A、精算相当、家属无免费A且须在另一计划维持既有家庭险 | 本人已保且具相应转保产品，家属无免费A指未免费参保且无资格，仅比两节的明文，不推全体系优先序
theorem transferException (free comparable dependent second : Bool) :
    (stateTransfer free comparable ∧ ¬cityTransfer free comparable dependent second ↔
      free ∧ comparable ∧ dependent ∧ second) := by
  cases free <;> cases comparable <;> cases dependent <;> cases second <;>
    simp [stateTransfer,cityTransfer]

def trustees (n : Nat) (prim : Bool) := n=7 ∧ prim
def commonDeed (d : Nat) := 60 ≤ d
def localDeed (d : Nat) := 90 ≤ d

--@ 22741 22742 22787 | 州退休福利基金七人董事会聘PRIM投资，两级信托声明同日提交且均静默时，州默准早于地方生效整30天 | 州已满法定期无最终行动，地方未否决，日数指已满期间，董事数及委托义务仅州基金
theorem deedSilence (days seats : Nat) (prim : Bool) :
    (trustees seats prim ∧ commonDeed days ∧ ¬localDeed days ↔
      seats=7 ∧ prim ∧ 60≤days ∧ days<90) := by
  cases prim <;> simp [trustees,commonDeed,localDeed]

def peracCopy (d : Nat) := d≤90
def enrollmentAudit (months : Nat) := months ≤ 24

--@ 22788 22794 | 两年参保资格审计及时不挽救迟交的GASB估值副本 | 地方已提供保障，合格退休福利估值已收；前者按连续月间隔、后者自收到至交PERAC日数，不推附加资料同限
theorem recordsIndependent (d : Nat) :
    (enrollmentAudit 24 ∧ ¬peracCopy (90+d) ↔ 0 < d) := by
  unfold enrollmentAudit peracCopy
  omega

def fsa (direct : Bool) := direct=true
def hra (direct transferred : Bool) := direct ∨ transferred

--@ 22792 22793 | 仅转入州委员会这一事实可独立满足报销安排明文授权门，灵活支出账户条款未单列此项 | 比较列举路径而非互斥法律身份；均为权限，转入也可能属于已提供保障
theorem spending (direct transfer : Bool) :
    hra direct transfer ∧ ¬fsa direct ↔ ¬direct ∧ transfer := by
  cases direct <;> cases transfer <;> simp [fsa,hra]

def joined (units : Nat) := 2 ≤ units
def protectedJoint (units : Nat) (trust agreement : Bool) := units ≥ 2 ∧ (trust ∨ agreement)

--@ 22777 22796 | 已有第一单位时再增加一单位达联合采购数量门，新增后仍不落明文保留恰在无信托亦无联合采购协议 | 有效接受本章并满足其他要求，仅排除21至23节本身被理解为禁止；不否认其他联合安排
theorem jointPurchase (n : Nat) (trust agreement : Bool) :
    joined (n+1) ∧ ¬protectedJoint (n+1) trust agreement ↔
      n≥1 ∧ ¬trust ∧ ¬agreement := by
  cases trust <;> cases agreement <;> simp [protectedJoint,joined] <;> omega

def design (med : Bool) (copay regular extension : Nat) :=
  copay ≤ (if med then extension else regular)

--@ 22790 22797 | 两类参保人数最多计划的年度公开共付额如不同，选错非Medicare基准恰会错放较低至较高间的差额 | 已满足21节，假定公开的Medicare扩展计划即本案最大Medicare计划且唯一，单一设计项，无缩网
theorem designChoice (lo hi x : Nat) :
    (design false x hi lo ∧ ¬design true x hi lo ↔ lo<x ∧ x≤hi) := by
  simp [design]
  omega

def negotiated (days : Nat) := days ≤ 30
def nextJanuary (date : Nat) := date ≤ 701
def nextJuly (date : Nat) := date ≤ 1201

--@ 22789 22791 | 6月1日收件后用满30天当日签成并通知仍可达翌年1月窗口，迟一天只达翌年7月窗口 | 同年MMDD，同一地方转入路径，其他同意条件齐备、无小组复核；假定次日起算及通知当日送达
theorem lastNotice (lag : Nat) :
    negotiated 30 ∧ (nextJanuary (701+lag) ↔ lag=0) ∧
    nextJuly 702 ∧ ¬nextJanuary 702 := by
  unfold negotiated nextJanuary nextJuly
  omega

def petition (votes : Nat) (retiree : Bool) := 70 ≤ votes+(if retiree then 10 else 0)

--@ 22785 | 委员会请求解释争议仲裁，退休代表10点在其他赞成60至69点时恰可扭转结论 | 整百分点，法定加权已分配，不属(f)且非公方自行请求
theorem retirementVote (v : Nat) :
    (petition v true ∧ ¬petition v false ↔ 60≤v ∧ v<70) := by
  simp [petition]


-- Municipal options are separate enactments. Compare counterfactuals on the same coverage facts.
def bossShare (own dependent : Nat) := (own + dependent)/2
def excludingFamily (own : Nat) := own/2

--@ 22809 22810 | 按Boss解释延续原家庭计划，镇负担家庭全额之一半；只按个人额平分恰在家属增量为零才同额 | 已接受9A的镇，排除9E，家属原来已保且退休者选择继续；以偶数金额避免舍入
theorem totalFamily (base dep : Nat) :
    bossShare (2*base) (2*dep) = excludingFamily (2*base) + dep ∧
    (bossShare (2*base) (2*dep) = excludingFamily (2*base) ↔ dep=0) := by
  unfold bossShare excludingFamily
  omega

def tenureRule (years rate : Nat) := if 10≤years then rate else 0
def permittedLocal (consistent : Bool) (x y : Nat) := consistent ∧ x=y ∧ 50<x

--@ 22779 22818 | 已接受9E，两个原已投保的合格退休者以10年为线分组，地方规则符合一致且同率超半门恰须二人都过线且规则其余合章 | Galenski事实型，连续同类计划，镇拟统一率在51至100间；排除未参保后初次申请，不定地方之间偿付
theorem galenski (a b rate : Nat) (valid : Bool) (h : 50<rate ∧ rate≤100) :
    permittedLocal valid (tenureRule a rate) (tenureRule b rate) ↔
      valid ∧ 10≤a ∧ 10≤b := by
  cases valid <;> simp [permittedLocal,tenureRule] <;> split <;> split <;> omega

def uniformExtra (first second : Nat) := first=second ∧ 50<first
def unionPolicy (activeA activeB retiredA retiredB : Nat) :=
  uniformExtra activeA activeB ∧ uniformExtra retiredA retiredB

--@ 22806 22818 | 在职与退休分别同率检验不要求两组互同，前者60后者79的构造可过两条，各自内部差别仍被识别 | 仅7A和9E均适用的同计划百分比条件，各组率均在50以上，未含集体协议另限
theorem separateClasses (a r : Nat) :
    unionPolicy 60 a 79 r ↔ a=60 ∧ r=79 := by unfold unionPolicy uniformExtra;omega

def survivorBasic (alive married : Bool) (premium : Nat) :=
  if alive && !married then some premium else none
def spouseHalf (n : Nat) := n/2
def spouseMore (n extra : Nat) := n/2-extra

--@ 22812 22815 22816 | 9B普通遗属全付，采9D则半付，采9D½则替代并减额；正额追加时三者严格递减 | 分别有效接受，配偶在世未再婚，已申请，排除警消特则，采用偶数保费及不超过半额的补贴
theorem steppedSpouse (n addon : Nat) (h : 0<addon ∧ addon≤n) :
    survivorBasic true false (2*n)=some (2*n) ∧
    spouseMore (2*n) addon < spouseHalf (2*n) ∧ spouseHalf (2*n) < 2*n ∧
    survivorBasic true true (2*n)=none := by
  simp [survivorBasic,spouseMore,spouseHalf]
  omega

def subHalf (d extra : Bool) (amount premium : Nat) := ¬d ∧ ¬extra ∧ 2*amount<premium
def ballotHalf (d extra : Bool) (amount premium : Nat) := ¬d ∧ ¬extra ∧ 2*amount≤premium

--@ 22817 | 城市等正文少于一半与镇选票至多一半两种语词测试差异恰在未采9D及9D½且正好半额 | 分属不同单位，单独比较措辞，镇条文另回指该付款；不据此断定镇授权范围
theorem halfBallot (d extra : Bool) (cost total : Nat) :
    (ballotHalf d extra cost total ∧ ¬subHalf d extra cost total) ↔
    ¬d ∧ ¬extra ∧ 2*cost=total := by
  cases d <;> cases extra <;> simp [ballotHalf,subHalf] <;> omega

def lineDeath (fire police takeFire takePolice : Bool) (age : Nat) :=
  ((fire ∧ takeFire) ∨ (police ∧ takePolice)) ∧ age<19
def lineContribution (base additional : Nat) := base/2+additional

--@ 22813 22820 | 两种因公死亡路径分别要求其职业与采纳相配；满19岁家属不再过此门；公方除半额外负全部附加 | 在保全职、因公受伤死亡、遗属未再婚存活且按规申请，排除兼职特则；未把9B一般路径叠加
theorem lineFamily (age base premium : Nat) (takeFire takePolice : Bool) :
    (lineDeath true false takeFire takePolice age ∧ ¬lineDeath false true takeFire takePolice age ↔
      takeFire ∧ ¬takePolice ∧ age<19) ∧
    ¬lineDeath false true takeFire takePolice 19 ∧
    lineContribution (2*base) premium=base+premium := by
  cases takeFire <;> cases takePolice <;> simp [lineDeath,lineContribution] <;> omega

def pensionLife (opt : Bool) (greater : Nat) := if opt then greater else 1000

--@ 22809 22819 22692 | 州退休续保人寿一万，地方默认一千，地方9F另定额时只有增至一万才相等 | 原基础险员工已申请继续，地方退休有养老金已按适用程序表决，均非自选；只比人寿，不合并意外险
theorem sameRetiredLife (opt : Bool) (greater : Nat) :
    pensionLife opt greater = 10000 ↔ opt ∧ greater=10000 := by
  cases opt <;> simp [pensionLife]

def noticeMember (remarried : Bool) (date endByOrder endByEither : Nat) :=
  ¬remarried ∧ date < min endByOrder endByEither
def rider (employeeRemarried order : Bool) := employeeRemarried ∧ order

--@ 22699 22821 | 参保人再婚日原免加费路径终止，原配偶可转附约或独立计划恰须判决另授 | 两章分别限有效离婚判决、参保持续、前配偶未再婚；附加路径可另计费，非原条件延续
theorem afterRemarriage (date stop : Nat) (court : Bool) :
    (¬noticeMember true date stop date ∧ rider true court ↔ court) ∧
    (noticeMember false date stop (date+1) ↔ date<stop) := by
  simp [noticeMember,rider]
  omega

def basicState (total : Nat) := total*75/100
def dependentContinuation (noSpouse otherGroup : Bool) := noSpouse ∧ ¬otherGroup

--@ 22698 22763 | 州无配偶遗属分支到取得另一团体险资格止，续保期州按退休者比例，普通四份保费中付三份 | 已申请、缴费安排齐备、仅8节未被拨款等改动的75%基准，排除10B追偿和特殊费率，不估当年实际比例
theorem stateDependent (other : Bool) (unit : Nat) :
    (dependentContinuation true other ↔ ¬other) ∧ basicState (4*unit)=3*unit := by
  simp [dependentContinuation,basicState]
  omega

def childcare (months : Nat) (natural adopted step : Bool) := months<36 ∧ (natural ∨ adopted ∨ step)
def mobilized (orders training : Bool) := orders ∧ ¬training

--@ 22697 22822 | 分别维持原个人负担的州育儿假与地方军假，继子女35月可过前者，单纯训练不入后者 | 州已准照顾受扶养未成年人；地方已采第10及9I，合格国民警卫队或预备役奉召在假，比例依各自制度
theorem absentEmployees (months : Nat) (train : Bool) :
    (childcare months false false true ∧ ¬mobilized true train ↔ months≤35 ∧ train) ∧
    childcare 35 false false true := by
  simp [childcare,mobilized]
  omega

def stateExtra (income requested : Nat) := 1000*(requested+1) ≤ income
def townExtra (requested : Nat) := 1000*requested ≤ 150000

--@ 22693 22771 | 自选增保以千为单位，州一倍工资阶梯中存在超地方上限者恰需工资至少152000 | 正常首次申请并已持基础险，州仅取逐千递增一倍档，不比较多倍特选、降薪续保或核保限制
theorem addOnSalary (wage : Nat) :
    (∃ k, stateExtra wage k ∧ ¬townExtra k) ↔ 152000≤wage := by
  unfold stateExtra townExtra
  constructor
  · rintro ⟨k,h₁,h₂⟩
    omega
  · intro h
    exact ⟨151,h,by decide⟩

def durationRaise (months post : Nat) := months>12 ∧ post≥2

--@ 22774 | 警消因公意外死亡增保，获准加薪正好一年不自动加，超过一年且进入次次月才通过此门 | 已按11D受保且加薪会增加保额；post是距批准月份的月序差，第二个后续月首日起
theorem salaryTiming (months post : Nat) :
    (durationRaise months post ∧ ¬durationRaise 12 post ↔ 13≤months ∧ 2≤post) := by
  unfold durationRaise
  omega

def disability11 (premium publicPart : Nat) := 2*publicPart=premium
def statePrivate (publicPart : Nat) := publicPart=0
def optionalLocal (premium publicPart : Nat) := publicPart≤premium

--@ 22696 22776 22780 | 正额失能险州零出资与地方11F在职半额无共同解，地方15(a)可选长期险却允许零额 | 分别为州工资扣缴、地方接受11F的非职业疾病伤害保障、另采15(a)且拨款等满足；三个独立产品
theorem disabilityCosts (n payer : Nat) (h : n>0) :
    ¬(statePrivate payer ∧ disability11 n payer) ∧ optionalLocal n 0 ∧ optionalLocal (2*n) n := by
  unfold statePrivate disability11 optionalLocal
  omega

def cost15 (emp total : Nat) := emp=total
def base7 (emp total : Nat) := 2*emp=total

--@ 22703 22805 | 同一总价比较，州灾难性疾病险个人比地方普通在职基础险多付一半 | 两项独立保单，前者已购买，后者无7A等额外补助例外，偶数正额
theorem catastropheBaseline (n a b : Nat) (ha : cost15 a (2*n)) (hb : base7 b (2*n)) :
    a=b+n := by
  unfold cost15 at ha
  unfold base7 at hb
  omega

def employee20 (h : Nat) := 20≤h
def traffic (h : Nat) (accepted : Bool) := employee20 h ∨ accepted
def reserveFire (h : Nat) (accepted : Bool) := employee20 h ∨ accepted
def reserveRetired (accepted : Bool) := accepted=true

--@ 22786 22798 22799 | 周工时不足20时交通督导和预备消防员可因分项采纳而资格相异，后者另有退休视同 | 城镇普通固定职位、单一单位，无选举或志愿紧急服务另行批准等路径；仅测2B的退休视同，不推交通者无退休权
theorem hoursOverride (hours : Nat) (a b : Bool) :
    (traffic hours a ∧ ¬reserveFire hours b ↔ hours<20 ∧ a ∧ ¬b) ∧
    (reserveRetired b → reserveFire hours b) := by
  cases a <;> cases b <;> simp [traffic,reserveFire,reserveRetired,employee20] <;> omega

def worcesterLocal (county : Bool) := ¬county
def worcesterState (ordinaryState county : Bool) := ordinaryState ∨ county

--@ 22734 22768 22769 | Worcester县雇员由地方基本章及牙科选择条款两处排除并进入州雇员列举，不能按两地重复推算 | 32A第2(b)用2025年7月1日起文本，普通合资格雇员，县为雇主，非县内市镇
theorem countySwitch (county state : Bool) :
    (worcesterState state county ∧ ¬worcesterLocal county ↔ county) := by
  cases state <;> cases county <;> simp [worcesterState,worcesterLocal]

def schoolVote (trustees directors : Nat) (charter : Bool) :=
  3 ≤ if charter then trustees else directors

--@ 22756 | 五人董事会全投，特许学校看受托人，教育合作体看董事，两个主体只前者触发恰在3票对至多2票 | 仅章生效表决，不替代个人资格与通知
theorem boardMajority (t d : Nat) :
    (schoolVote t d true ∧ ¬schoolVote t d false ↔ 3≤t ∧ d≤2) := by
  simp [schoolVote]
  omega

def elderlyLocal (retired contract pension deduction : Nat) := retired<contract ∧ deduction≤pension
def advancedShare (base surcharge : Nat) := base/2+surcharge
def finance (appropriated applied : Bool) := appropriated ∨ applied

--@ 22734 22694 22772 | 老退休者要求先于本单位合同且退休金足扣，州垫付半额加附加率，地方拨款或申请才过筹资门 | 地方已采11B且获10B保障，偶数基础保费，按半额扣缴；仅本段垫付和地方筹资，未结算年度管理费
theorem olderEmployee (p t n extra : Nat) (applied : Bool) :
    (elderlyLocal t (t+1) p n ∧ finance false applied ↔ n≤p ∧ applied) ∧
    ¬elderlyLocal t t p n ∧ advancedShare (2*n) extra + n=2*n+extra := by
  simp [elderlyLocal,finance,advancedShare]
  omega

def teacherIntake (adoption : Nat) (pension : Bool) := adoption ≤ 20180401 ∧ pension
def acceptedTeacher (applied approved notified : Bool) := applied ∧ approved ∧ notified

--@ 22700 22701 22775 | 退休教师地方制度须另审，2018年4月1日已接受者与次日新接受者不同，批准通知仍不能省略 | 假定11E及32A第12节相关接受均在给定日期完成，教师已领法定年金，已申请；区分拨款义务、审批通知和生效
theorem retiredTeacher (delta : Nat) (approved notified : Bool) :
    (teacherIntake (20180401+delta) true ∧ acceptedTeacher true approved notified ↔
      delta=0 ∧ approved ∧ notified) := by
  simp [teacherIntake,acceptedTeacher]
  omega

def ordinaryBan (accepted : Bool) := accepted=true
def teacherExit (accepted approved hearing : Bool) (lead : Nat) :=
  accepted ∧ approved ∧ hearing ∧ 30≤lead

--@ 22768 22775 22701 | 10节不得撤销的一般文字与11E明文终止前提同见时，已获13节批准并听证仍须提前至少30日通知退休教师 | 仅并列字面门，已预告委员会，听证后表决及终止通知另须履行；专门路径不推出普遍可撤销
theorem terminationText (lead : Nat) (ok : Bool) :
    ordinaryBan true ∧ (teacherExit true ok true lead ↔ ok ∧ 30≤lead) := by
  simp [ordinaryBan,teacherExit]

def optOut19 (months amount rate : Nat) (other comparable : Bool) :=
  6≤months ∧ other ∧ comparable ∧ 4*amount≥12*rate

--@ 22733 | 连续六个月投保后替代险合格，退出给付若行使裁量最低为三个月个人费率 | 1月或7月首日，书面通知且核实另保无州出资，未中途失保，不推必付
theorem leavePayment (m money rate : Nat) :
    (optOut19 m money rate true true ↔ 6≤m ∧ 3*rate≤money) := by
  simp [optOut19]
  omega

def extensionEnd (lost paid other : Nat) := min (max lost paid + 39) other
def stateNotice (working : Nat) := 15≤working
def localNotice (working : Nat) (possible : Bool) := possible → 15≤working

--@ 22704 22782 | 两制39周取离职与已付至日较晚者，遇已获其他团保再截；通知提前量地方另有可行性措辞 | 仅非自愿缺工离职、地方市镇已采纳，按周对齐，其他团保日同时具资格和参保；不免书面通知与另行选择缴费
theorem terminationClock (lost paid other working : Nat) (possible : Bool) :
    (extensionEnd lost paid other = other ↔ other ≤ max lost paid + 39) ∧
    ((localNotice working possible ∧ ¬stateNotice working) ↔ ¬possible ∧ working<15) := by
  cases possible <;> simp [extensionEnd,localNotice,stateNotice] <;> omega


def remainingAnnuity (pot normal extra linemen veteran : Nat) :=
  pot - (normal + extra) - linemen - veteran

--@ 22535 22522 | 1946旧年金储蓄账户按22节用途分流，正常及额外扣款、线路工余额、军人余额分出后转年金准备金；简单全转储蓄基金会多记后三部分 | 非波士顿分支，期初余额足，限定法定两类旧拨款，排除别的转账
theorem assignedAssets (pot normal extra linemen veteran : Nat)
    (enough : normal+extra+linemen+veteran ≤ pot) :
    normal+extra+linemen+veteran+remainingAnnuity pot normal extra linemen veteran=pot ∧
    (pot=normal+extra ↔ linemen+veteran+remainingAnnuity pot normal extra linemen veteran=0) := by
  unfold remainingAnnuity
  omega

def stateExtension (a b : Bool) := a ∨ b
def localExtension (b : Bool) := b=true

--@ 22695 22773 | Medicare延伸计划前保无等待期保护，州明列两章而地方本节仅指本章，文字增量恰为只有州险的前保人 | 假定新计划均已入保并满足联邦条件，比较新保或续保生效前紧接状态；不推其他法律允许等待期
theorem noWaiting (a b : Bool) :
    (stateExtension a b ∧ ¬localExtension b ↔ a ∧ ¬b) := by
  cases a <;> cases b <;> simp [stateExtension,localExtension]

def stateOrg (employee employerPct : Nat) (also : Bool) :=
  employee+employerPct=100 ∧ ¬also
def townOrg (employee : Nat) (also : Bool) := 10≤employee ∧ employee≤50 ∧ ¬also

--@ 22702 22781 | 州按对应既有雇主比例、地方个人10至50，不双保且要求个人同率时可共同满足恰需州雇主份额50至90 | 两个独立健康组织合同，地方另行采纳，假定谈判与其他手续已满足，整数百分数仅比较两节数值界
theorem commonOrgRate (employer : Nat) :
    (∃ p, stateOrg p employer false ∧ townOrg p false) ↔
    50≤employer ∧ employer≤90 := by
  simp [stateOrg,townOrg]
  constructor
  · rintro ⟨p,h,hp⟩
    omega
  · intro h
    exact ⟨100-employer,by omega,by omega⟩

def scheduleUnion (count : Nat) (identical : Bool) := 2≤count ∧ identical
def countyJoin (approved : Bool) (start anniversary : Nat) := approved ∧ start≤anniversary

--@ 22770 | 两县联合计划须表一致；市参加县待遇路线则须批准且投保不晚于下一保单周年日 | 排除Worcester县和波士顿特殊路线，假定已通知且实际日为最早可行；分别检验两条途径
theorem countyConditions (same approved : Bool) (late anniv : Nat) :
    (scheduleUnion 2 same ∧ countyJoin approved (anniv+late) anniv ↔
      same ∧ approved ∧ late=0) := by
  cases same <;> cases approved <;> simp [scheduleUnion,countyJoin] <;> omega

def policyPack (years cost budget : Nat) := years≤5 ∧ cost≤budget
def servicePack (years : Nat) (adequate : Bool) := years≤5 ∧ adequate

--@ 22800 22801 | 地方购买保险时同时另订行政服务，五年期均合格仍须月费不破拨款与理赔信托充足 | 同一非Worcester县，已接受本章且完成咨询，保险与附加行政合同各看数值必要条件
theorem claimsTrust (fee budget : Nat) (adequate : Bool) :
    (policyPack 5 fee budget ∧ servicePack 5 adequate ↔ fee≤budget ∧ adequate) ∧
    ¬servicePack 5 false := by
  simp [policyPack,servicePack]

def otherCoverage (independent coworker : Bool) := independent ∨ coworker
def substituteCondition (written allowed : Bool) := written ∧ allowed

--@ 22802 | 集体协议退出路径可凭独立筹资或同事计划，1992年7月1日已保者还须有替代利益，不必纯货币 | 现假定职工自愿、协议已书面设退出选择，检验该协议对指定人群合法所需条款，非全员现金请求权
theorem grandfather (other employee substitute : Bool) :
    (otherCoverage other employee ∧ substituteCondition true substitute ↔
      (other ∧ substitute) ∨ (employee ∧ substitute)) := by
  cases other <;> cases employee <;> cases substitute <;>
    simp [otherCoverage,substituteCondition]

def residualEmployee (dividend administration : Nat) := (dividend-administration)/2
def grossShare (total : Nat) := total/3

--@ 22807 22808 | 联合地方按毛保费1比2分红，小单位另采8A，先扣管理费后五五分；员工池正额恰需本单位分红高于管理费 | 分红与费用取偶数，前提为第8节所指参与单位；前一日历年管理费、对应保单年保费比例各自固定
theorem allocatedRefund (units cost : Nat) :
    grossShare (6*units)=2*units ∧
    residualEmployee (grossShare (6*units)) (2*cost) = units-cost ∧
    (0 < residualEmployee (grossShare (6*units)) (2*cost) ↔ cost<units) := by
  unfold residualEmployee grossShare
  omega


-- §9E: policy choices before a rate is fixed. Each value is a percentage
-- for identical premiums and the same insurance product, with one rate per class.
def rateBand (r : Nat) := 50<r ∧ r<100
def individualTest (u v : Nat) := rateBand u ∧ rateBand v
def commonPlan (u v : Nat) := individualTest u v ∧ u=v

--@ 22818 | 同计划两类合格退休者，跨备选费率表看任一类投影，强制同率与只逐类测试超半且不足全额的可取值完全相同 | 仅第9E同率及数值门，保费与计划相同，先于地方选定具体比例，固定整数百分点51至99的研究域，不是某镇现实可选全集
theorem marginalRates (r : Nat) :
    ((∃ v, commonPlan r v) ↔ ∃ v, individualTest r v) ∧
    ((∃ u, commonPlan u r) ↔ ∃ u, individualTest u r) := by
  constructor
  · constructor
    · rintro ⟨v,hv,_⟩
      exact ⟨v,hv⟩
    · rintro ⟨v,hr,_⟩
      exact ⟨r,⟨hr,hr⟩,rfl⟩
  · constructor
    · rintro ⟨u,hu,_⟩
      exact ⟨u,hu⟩
    · rintro ⟨u,_,hr⟩
      exact ⟨r,⟨hr,hr⟩,rfl⟩

--@ 22818 | 同一逐类测试恰在两率分别过线却不同的组合上误放；只要备选集有两档，两个相反序对都能作证 | 两个群体、同单位同产品同保费，无其他附加协议；审查器是反事实，非Galenski案中的零出资政策
theorem pairedRates (u v : Nat) :
    ((individualTest u v ∧ ¬commonPlan u v) ↔
      50<u ∧ u<100 ∧ 50<v ∧ v<100 ∧ u≠v) ∧
    (rateBand u → rateBand v → u≠v →
      individualTest v u ∧ ¬commonPlan v u) := by
  unfold commonPlan individualTest rateBand
  omega

--@ 22818 22779 | Erving原79%率与十年门槛合成，六年组得零、十年组得79；即使恢复超半，只补到较低档仍未满足同率 | 79与六年见判决，十年是临界对照组，假设其他有效性通过，反事实下界为整数51；不计本人损失
theorem ervingRepair (newRate : Nat) (h : 50<newRate ∧ newRate<79) :
    tenureRule 6 79=0 ∧ tenureRule 10 79=79 ∧
    ¬individualTest (tenureRule 6 79) (tenureRule 10 79) ∧
    individualTest newRate 79 ∧ ¬permittedLocal true newRate 79 ∧
    permittedLocal true 79 79 := by
  simp [tenureRule,individualTest,rateBand,permittedLocal]
  omega

def notifyClaim (feeLoss within shouldPay : Bool) :=
  feeLoss ∧ within ∧ shouldPay

--@ 22759 | 追溯拒付后十二月判断第二保险责任，恰在期间末已遭拒时，只认转保会漏掉仅因终止保障者的重提请求 | 预期他方付款的调整，以拒付为起点，给定他方已作拒绝且两标志表示原因，未判逾期丧权
theorem corrective (moved ended : Bool) :
    (notifyClaim true (decide (12≤12)) (moved || ended) ∧
     ¬notifyClaim true (decide (12≤12)) moved ↔ ¬moved ∧ ended) := by
  cases moved <;> cases ended <;> simp [notifyClaim]



def terminationReimbursement (charged nextPaid refund : Nat) :=
  if nextPaid=0 then (charged,refund) else (charged-refund,0)

--@ 22695 | 地方下一年无应付保费时退还款直付而非抵扣，仍应付则冲减；两记账后净负担相同 | 只取10C(h)对地方的分摊退款，假设原应计费用不少于退款；无次年保费路径仍可有管理费用，已认证
theorem refundMethod (due next refund : Nat) (h : refund≤due) :
    (terminationReimbursement due next refund).1 + refund =
      due + (terminationReimbursement due next refund).2 ∧
    ((terminationReimbursement due next refund).2 > 0 ↔ next=0 ∧ 0<refund) := by
  by_cases hn : next=0 <;> simp [terminationReimbursement,hn] <;> omega


end MA.Pensions60.Pensions
#print axioms MA.Pensions60.Pensions.veteranWindow
#print axioms MA.Pensions60.Pensions.closedCohort
#print axioms MA.Pensions60.Pensions.elapsedService
#print axioms MA.Pensions60.Pensions.approvingOfficer
#print axioms MA.Pensions60.Pensions.cappedVeteran
#print axioms MA.Pensions60.Pensions.routeDifference
#print axioms MA.Pensions60.Pensions.panelExclusion
#print axioms MA.Pensions60.Pensions.secondReview
#print axioms MA.Pensions60.Pensions.reserveService
#print axioms MA.Pensions60.Pensions.overFourYears
#print axioms MA.Pensions60.Pensions.beforeSixty
#print axioms MA.Pensions60.Pensions.exactInstant
#print axioms MA.Pensions60.Pensions.bracketReading
#print axioms MA.Pensions60.Pensions.electionBar
#print axioms MA.Pensions60.Pensions.restorePayment
#print axioms MA.Pensions60.Pensions.twoEmployers
#print axioms MA.Pensions60.Pensions.doubleVeto
#print axioms MA.Pensions60.Pensions.dualTown
#print axioms MA.Pensions60.Pensions.employeeVote
#print axioms MA.Pensions60.Pensions.nonContiguousSupport
#print axioms MA.Pensions60.Pensions.teacherEligibility
#print axioms MA.Pensions60.Pensions.twoSchoolCaps
#print axioms MA.Pensions60.Pensions.janitorException
#print axioms MA.Pensions60.Pensions.workAtSixty
#print axioms MA.Pensions60.Pensions.earlyWidow
#print axioms MA.Pensions60.Pensions.supervisorProtection
#print axioms MA.Pensions60.Pensions.schoolProgression
#print axioms MA.Pensions60.Pensions.prisonReappointment
#print axioms MA.Pensions60.Pensions.fullBoarding
#print axioms MA.Pensions60.Pensions.benchBoundary
#print axioms MA.Pensions60.Pensions.probateCap
#print axioms MA.Pensions60.Pensions.judicialDeductions
#print axioms MA.Pensions60.Pensions.judicialRefund
#print axioms MA.Pensions60.Pensions.partialBench
#print axioms MA.Pensions60.Pensions.returnToBench
#print axioms MA.Pensions60.Pensions.survivorElection
#print axioms MA.Pensions60.Pensions.secondTerm
#print axioms MA.Pensions60.Pensions.predecessorList
#print axioms MA.Pensions60.Pensions.judgeServiceBand
#print axioms MA.Pensions60.Pensions.judicialInjury
#print axioms MA.Pensions60.Pensions.leaveOffset
#print axioms MA.Pensions60.Pensions.officersPension
#print axioms MA.Pensions60.Pensions.widowSchedule
#print axioms MA.Pensions60.Pensions.electionOrder
#print axioms MA.Pensions60.Pensions.earlyCleaner
#print axioms MA.Pensions60.Pensions.mandatoryVsEntitled
#print axioms MA.Pensions60.Pensions.probationRates
#print axioms MA.Pensions60.Pensions.noncontinuousService
#print axioms MA.Pensions60.Pensions.illnessCredit
#print axioms MA.Pensions60.Pensions.sameDepartment
#print axioms MA.Pensions60.Pensions.laborSubstitution
#print axioms MA.Pensions60.Pensions.survivorFloor
#print axioms MA.Pensions60.Pensions.worksTransfer
#print axioms MA.Pensions60.Pensions.fireReplacement
#print axioms MA.Pensions60.Pensions.fireIncrease
#print axioms MA.Pensions60.Pensions.rateSilence
#print axioms MA.Pensions60.Pensions.historicCall
#print axioms MA.Pensions60.Pensions.policeReplacement
#print axioms MA.Pensions60.Pensions.threeSignatures
#print axioms MA.Pensions60.Pensions.appointmentCredit
#print axioms MA.Pensions60.Pensions.callAlternatives
#print axioms MA.Pensions60.Pensions.parkPrior
#print axioms MA.Pensions60.Pensions.reserveSubstitution
#print axioms MA.Pensions60.Pensions.insuranceFirst
#print axioms MA.Pensions60.Pensions.equalCallPension
#print axioms MA.Pensions60.Pensions.noDuplicateAnnuity
#print axioms MA.Pensions60.Pensions.dependentCeiling
#print axioms MA.Pensions60.Pensions.widowPriority
#print axioms MA.Pensions60.Pensions.volunteerBounds
#print axioms MA.Pensions60.Pensions.differingExits
#print axioms MA.Pensions60.Pensions.orderNotAssignment
#print axioms MA.Pensions60.Pensions.appointments
#print axioms MA.Pensions60.Pensions.civicAnnuity
#print axioms MA.Pensions60.Pensions.spouseCapChange
#print axioms MA.Pensions60.Pensions.ownPension
#print axioms MA.Pensions60.Pensions.lastDollar
#print axioms MA.Pensions60.Pensions.interimPay
#print axioms MA.Pensions60.Pensions.incapacityAndRecovery
#print axioms MA.Pensions60.Pensions.wellnessLimits
#print axioms MA.Pensions60.Pensions.tieBreaking
#print axioms MA.Pensions60.Pensions.boardDefense
#print axioms MA.Pensions60.Pensions.retroactiveLeave
#print axioms MA.Pensions60.Pensions.policeTranches
#print axioms MA.Pensions60.Pensions.custodyVeterans
#print axioms MA.Pensions60.Pensions.custodyGrowth
#print axioms MA.Pensions60.Pensions.refundAfterExit
#print axioms MA.Pensions60.Pensions.refundInterest
#print axioms MA.Pensions60.Pensions.unforeseenDelay
#print axioms MA.Pensions60.Pensions.governmentPayments
#print axioms MA.Pensions60.Pensions.teacherPremium
#print axioms MA.Pensions60.Pensions.premiumShortfall
#print axioms MA.Pensions60.Pensions.ballotEligibility
#print axioms MA.Pensions60.Pensions.inactiveIsDifferent
#print axioms MA.Pensions60.Pensions.aggregateDisclosure
#print axioms MA.Pensions60.Pensions.deemedApproval
#print axioms MA.Pensions60.Pensions.vendorDecision
#print axioms MA.Pensions60.Pensions.awardRemedy
#print axioms MA.Pensions60.Pensions.nonWillful
#print axioms MA.Pensions60.Pensions.salaryPool
#print axioms MA.Pensions60.Pensions.independentBases
#print axioms MA.Pensions60.Pensions.fundCounts
#print axioms MA.Pensions60.Pensions.omissions
#print axioms MA.Pensions60.Pensions.singleChamber
#print axioms MA.Pensions60.Pensions.guaranteedIncrease
#print axioms MA.Pensions60.Pensions.townMajority
#print axioms MA.Pensions60.Pensions.independentAnnual
#print axioms MA.Pensions60.Pensions.sixDifferent
#print axioms MA.Pensions60.Pensions.infantHours
#print axioms MA.Pensions60.Pensions.separateMarrow
#print axioms MA.Pensions60.Pensions.diabetesNetwork
#print axioms MA.Pensions60.Pensions.limbLimits
#print axioms MA.Pensions60.Pensions.orthodontic
#print axioms MA.Pensions60.Pensions.parityByReduction
#print axioms MA.Pensions60.Pensions.afterAdmission
#print axioms MA.Pensions60.Pensions.twoWeeks
#print axioms MA.Pensions60.Pensions.distinctRefills
#print axioms MA.Pensions60.Pensions.leastRestriction
#print axioms MA.Pensions60.Pensions.policyEvents
#print axioms MA.Pensions60.Pensions.indirectCause
#print axioms MA.Pensions60.Pensions.postpartumDistinct
#print axioms MA.Pensions60.Pensions.dualPrices
#print axioms MA.Pensions60.Pensions.chronicDrug
#print axioms MA.Pensions60.Pensions.disclosedCap
#print axioms MA.Pensions60.Pensions.separateUnits
#print axioms MA.Pensions60.Pensions.collaboration
#print axioms MA.Pensions60.Pensions.reportGap
#print axioms MA.Pensions60.Pensions.earsSeparate
#print axioms MA.Pensions60.Pensions.twoPercentTests
#print axioms MA.Pensions60.Pensions.schoolSetting
#print axioms MA.Pensions60.Pensions.fullFill
#print axioms MA.Pensions60.Pensions.cessationProducts
#print axioms MA.Pensions60.Pensions.emergencyComparison
#print axioms MA.Pensions60.Pensions.doublePreventive
#print axioms MA.Pensions60.Pensions.denialTracks
#print axioms MA.Pensions60.Pensions.twoPolicies
#print axioms MA.Pensions60.Pensions.forms
#print axioms MA.Pensions60.Pensions.threeContracts
#print axioms MA.Pensions60.Pensions.commissionParty
#print axioms MA.Pensions60.Pensions.annualRecords
#print axioms MA.Pensions60.Pensions.bankConcentration
#print axioms MA.Pensions60.Pensions.transferException
#print axioms MA.Pensions60.Pensions.deedSilence
#print axioms MA.Pensions60.Pensions.recordsIndependent
#print axioms MA.Pensions60.Pensions.spending
#print axioms MA.Pensions60.Pensions.jointPurchase
#print axioms MA.Pensions60.Pensions.designChoice
#print axioms MA.Pensions60.Pensions.lastNotice
#print axioms MA.Pensions60.Pensions.retirementVote
#print axioms MA.Pensions60.Pensions.totalFamily
#print axioms MA.Pensions60.Pensions.galenski
#print axioms MA.Pensions60.Pensions.separateClasses
#print axioms MA.Pensions60.Pensions.steppedSpouse
#print axioms MA.Pensions60.Pensions.halfBallot
#print axioms MA.Pensions60.Pensions.lineFamily
#print axioms MA.Pensions60.Pensions.sameRetiredLife
#print axioms MA.Pensions60.Pensions.afterRemarriage
#print axioms MA.Pensions60.Pensions.stateDependent
#print axioms MA.Pensions60.Pensions.absentEmployees
#print axioms MA.Pensions60.Pensions.addOnSalary
#print axioms MA.Pensions60.Pensions.salaryTiming
#print axioms MA.Pensions60.Pensions.disabilityCosts
#print axioms MA.Pensions60.Pensions.catastropheBaseline
#print axioms MA.Pensions60.Pensions.hoursOverride
#print axioms MA.Pensions60.Pensions.countySwitch
#print axioms MA.Pensions60.Pensions.boardMajority
#print axioms MA.Pensions60.Pensions.olderEmployee
#print axioms MA.Pensions60.Pensions.retiredTeacher
#print axioms MA.Pensions60.Pensions.terminationText
#print axioms MA.Pensions60.Pensions.leavePayment
#print axioms MA.Pensions60.Pensions.terminationClock
#print axioms MA.Pensions60.Pensions.assignedAssets
#print axioms MA.Pensions60.Pensions.noWaiting
#print axioms MA.Pensions60.Pensions.commonOrgRate
#print axioms MA.Pensions60.Pensions.countyConditions
#print axioms MA.Pensions60.Pensions.claimsTrust
#print axioms MA.Pensions60.Pensions.grandfather
#print axioms MA.Pensions60.Pensions.allocatedRefund
#print axioms MA.Pensions60.Pensions.marginalRates
#print axioms MA.Pensions60.Pensions.pairedRates
#print axioms MA.Pensions60.Pensions.ervingRepair
#print axioms MA.Pensions60.Pensions.corrective
#print axioms MA.Pensions60.Pensions.refundMethod

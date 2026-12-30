import Std
namespace MA.Civic62.Civic
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section115A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section124A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section165B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section166B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section179
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section180
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section183A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section184A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section200
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section214
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section216
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section218
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section23C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter45/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section70A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section70C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section72A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter53/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section19N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter78/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section7M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter81/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section32B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section32C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section40E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter84/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11B3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter85/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter89/Section9

-- G.L. c.53, §§71–116.
def datesOpen (a b : Nat) : Prop := 38 ≤ a ∧ 38 ≤ b
def meetings (a b : Nat) : Prop := datesOpen a b ∧ a ≠ b

--@ 26224 26242 26246 | 同一市镇两党都用正式票制，普通地方选举前各至少38日且须错日，加入错日条件不改变任何一党的日期投影 | 未采初选，排特殊选举，其他手续固定可安排，候选日期以距选举日的日数计，38和39均可，尚未有人先报
theorem meetingProjection (d : Nat) :
    ((∃ b, meetings d b) ↔ 38 ≤ d) ∧
    ((∃ a, meetings a d) ↔ 38 ≤ d) := by
  unfold meetings datesOpen
  constructor
  · constructor
    · rintro ⟨_,⟨h,_⟩,_⟩
      exact h
    · intro h
      exact ⟨if d = 38 then 39 else 38, by split <;> omega⟩
  · constructor
    · rintro ⟨_,⟨_,h⟩,_⟩
      exact h
    · intro h
      exact ⟨if d = 38 then 39 else 38, by split <;> omega⟩

--@ 26224 26246 | 对任意候选清单加入错日检查完全不改变结果恰当且仅当清单不含两党同选合期之日 | 名单是候选日对集合，比较逐党与联合筛查，不假定修法
theorem meetingsUnchanged (pool : Nat → Nat → Prop) :
    (∀ a b, pool a b → (datesOpen a b ↔ meetings a b)) ↔
    (∀ d, 38 ≤ d → ¬ pool d d) := by
  constructor
  · intro h d hd item
    exact ((h d d item).mp ⟨hd,hd⟩).2 rfl
  · intro h a b item
    refine ⟨fun openDays => ⟨openDays, ?_⟩, fun joint => joint.1⟩
    intro he
    subst b
    exact h a openDays.1 item

--@ 26246 | 一党两区须同日，异党同日冲突由先交召集副本者优先 | 同地普通选举，日期分别是两区及第二党的距选举日数，提交有先后，末位仅示同日优先权归第一党
theorem priority :
  let out := fun (a b c : Nat) (filedFirst : Bool) =>
    (decide (a=b),decide (a≠c ∧ b≠c),decide (a=b ∧ b=c) && filedFirst)
  out 40 41 39 true = (false,true,false) ∧ out 40 40 40 true = (true,false,true) ∧
  out 40 40 40 false = (true,false,false) ∧ out 40 40 39 false = (true,true,false) := by decide

--@ 26222 26223 26228 26229 | 未采地方初选且无章程另定则直接相对多数，支持过无党候选人不能成为排除理由，另党投票及名单门槛单查 | 市内两政治党非市级特殊党，挑战宣誓等均另满足，月份取明确11或13，无§76其他障碍
theorem caucus :
  let checkVote := fun (charter _support enrolled listed certificate : Bool) (months : Nat) =>
    (!charter, !enrolled && decide (12 ≤ months) && (listed || certificate))
  checkVote false true false false true 13 = (true,true) ∧
  checkVote false false false true false 11 = (true,false) ∧
  checkVote true true true true true 13 = (false,false) ∧
  checkVote true false false false false 13 = (false,false) := by decide

--@ 26225 26236 | 分区市党及时要求按区开会改变最低场所数，日期告知和场所回报分走14及10日期限 | 非波士顿普通制，一个选区含三投票区，领先两党之一，未指定合区，无其他法源
theorem pollingPlaces :
  let timing := fun (lead request reply : Nat) =>
    (decide (14 ≤ lead ∧ 10 ≤ reply),if 14 ≤ request then 3 else 1)
  timing 14 13 10 = (true,1) ∧ timing 14 14 9 = (false,3) ∧ timing 13 12 10 = (false,1) := by decide

--@ 26226 26227 | 特别选举时间地点与合理提前量由委员会定仍须主席秘书以书面或印刷召集 | 看71至81承认的必要形式，排除其他通知要求
theorem specialCall :
  let form := fun (reasonable joint written printed : Bool) => reasonable && joint && (written || printed)
  form true true false false = false ∧ form true true true false = true ∧
  form false true true true = false ∧ form true false false true = false := by decide

--@ 26237 26238 | 普通制七日通知和最迟晚八时开会，张贴或刊两次，投票至少半小时 | 固定邮局张贴不切实际、通知双方签署且内容全，分钟自午夜算
theorem openMinutes :
  let timing := fun (days start posts published duration : Nat) =>
    decide (7 ≤ days ∧ start ≤ 1200 ∧ (5 ≤ posts ∨ 2 ≤ published) ∧ 30 ≤ duration)
  timing 7 1200 4 2 30 = true ∧ timing 7 1201 5 0 30 = false ∧
  timing 7 1200 5 0 29 = false ∧ timing 6 1199 6 2 45 = false := by decide

--@ 26230 26235 | 党务人员与跨区直接提名席分别由已选人员和选区党委员会补缺，后者限平票者 | 适用各专门平票条款，非§85另投情形
theorem equalVotes :
  let choice := fun (officer tied : Bool) => (officer, !officer && tied)
  choice true false = (true,false) ∧ choice false true = (false,true) ∧
  choice false false = (false,false) := by decide

--@ 26239 26231 | 未选出多数党务人员或公职候选平票时一名合资格在场人反对即改日，证书时钟从最终闭会算 | 普通单区，排跨区特则，拟署证日相对最终闭会后工作日计
theorem newBallot :
  let schedule := fun (few tie objection : Bool) (days : Nat) =>
    let repeatVote := few || tie
    (repeatVote && !objection,repeatVote && objection,decide (days ≤ 3))
  schedule false true true 3 = (false,true,true) ∧ schedule true false false 4 = (true,false,false) ∧
  schedule false false true 2 = (false,false,true) := by decide

--@ 26240 26241 | 保存三个月书面请求与争议至终局两条路径各可独立发动 | 普通制十日内请求，另获票者书面异议工作日计，第二项仅争议职位，不裁判终局在三月前后的销毁
theorem keepList :
  let extra := fun (voters days : Nat) (gotVote : Bool) =>
    (decide (10 ≤ voters),gotVote && decide (days ≤ 3))
  extra 9 3 true = (false,true) ∧ extra 10 4 true = (true,false) ∧
  extra 10 1 true = (true,true) ∧ extra 9 1 false = (false,false) := by decide

--@ 26243 26245 | 正式票制表决与撤回均须晚六至七点半开、投票一小时，撤回另须满一年，决定后十日备案 | 五十名党籍选民书面请求、七日通知及刊登张贴已足，备案三处一并交
theorem revoke :
  let gates := fun (start duration months days : Nat) =>
    let ok := decide (1080 ≤ start ∧ start ≤ 1170 ∧ 60 ≤ duration)
    (ok, ok && decide (12 ≤ months),decide (days ≤ 10))
  gates 1080 60 11 10 = (true,false,true) ∧ gates 1170 60 12 11 = (true,true,false) ∧
  gates 1171 61 13 7 = (false,false,true) ∧ gates 1090 59 12 10 = (false,false,true) := by decide

--@ 26247 26249 | 申领文件与开会通知各走18日和7日，最早收件相对发件日15时算24工作小时 | 正式票制，已有报纸且两类各刊两次，开会14时至19时30
theorem twoNotices :
  let notices := fun (forms hours caucus start : Nat) =>
    (decide (18 ≤ forms ∧ 24 ≤ hours),decide (7 ≤ caucus ∧ 840 ≤ start ∧ start ≤ 1170))
  notices 18 24 7 1170 = (true,true) ∧ notices 17 24 7 840 = (false,true) ∧
  notices 18 23 6 900 = (false,false) ∧ notices 19 25 7 1171 = (true,false) := by decide

--@ 26248 | 场所名单十日前答复，党员二十五人十二日前书面要求多线投票则必须安排 | 正式制，当区本党，召集日已提前两周报
theorem linesRequest :
  let gates := fun (lead voters reply : Nat) => (decide (12 ≤ lead ∧ 25 ≤ voters),decide (10 ≤ reply))
  gates 12 25 9 = (true,false) ∧ gates 11 26 10 = (false,true) ∧ gates 13 24 8 = (false,false) := by decide

--@ 26250 26251 26252 | 限领空白表的主体、附件禁令、跨区签名汇总和密封提前提交均可独立阻断 | 正式制，固定合格空白表、其余印刷内容与45及60合规，亲签人数，工作日，收件者为本党主席或秘书，附件载人名
theorem nomination :
  let receive := fun (recipient attached sealedUp : Bool) (wards voters lead : Nat) =>
    recipient && !attached && sealedUp && decide (5 * wards ≤ voters ∧ 10 ≤ lead)
  receive true false true 3 15 10 = true ∧ receive true false true 3 14 11 = false ∧
  receive false false true 1 5 10 = false ∧ receive true true true 1 6 10 = false ∧
  receive true false false 1 5 10 = false ∧ receive true false true 1 5 9 = false := by decide

--@ 26253 26114 26115 | 提交者开封后两个工作日可改错，另经退回则次日下午五点前重交，市镇异议审查主体不同 | 正式制分阶段测试，后者是退回给委员会秘书，第三项市政律师参加，排其他修正
theorem paperReturn :
  let gates := fun (working minute : Nat) (city : Bool) => (decide (working ≤ 2),decide (minute < 1020),city)
  gates 2 1020 false = (true,false,false) ∧ gates 3 1019 true = (false,true,true) ∧
  gates 2 900 true = (true,true,true) := by decide

--@ 26254 26111 26112 26251 | 空缺由死亡引发可启用镇委员会一般路径，退出则原申报人可另提且须书面接受 | 只看限时退出且同一席位原已提交，退出及替换各自从法定日17时起工作小时，排替换期后发现死亡和其他接替
theorem vacancy :
  let track := fun (death accepted : Bool) (withdraw replaceHours : Nat) =>
    (death, !death && accepted && decide (withdraw ≤ 48 ∧ replaceHours ≤ 24))
  track true true 0 0 = (true,false) ∧ track false true 48 24 = (false,true) ∧
  track false true 49 21 = (false,false) ∧ track false false 48 24 = (false,false) ∧
  track false true 47 25 = (false,false) := by decide

--@ 26116 26117 | 委员会主席秘书未定数量时书记员可定且限每人一票，正式票白纸与连任星号另查 | 固定同一党一镇一连任者，其余票面正确，白纸无另法
theorem printed :
  let check := fun (failure white star : Bool) (count voters : Nat) =>
    (failure && decide (count ≤ voters),white && star)
  check true false true 80 80 = (true,false) ∧ check true true true 81 80 = (false,true) ∧
  check false true false 79 80 = (false,false) := by decide

--@ 26118 26119 26122 26234 | 正式制散会前须让关门时在排队者投票，宣布闭票方公开计票，分区或跨区直接提名须作汇总回报 | §108例外适用专门顺序，未投票决定延长则20时30停排，延长实取21时，其余依法回报和送达
theorem votingQueue :
  let status := fun (extended closed multi precinct : Bool) (joined : Nat) =>
    (decide (joined ≤ if extended then 1260 else 1230),closed,multi || precinct)
  status false false false true 1230 = (true,false,true) ∧
  status false true false false 1231 = (false,true,false) ∧
  status true true true false 1240 = (true,true,true) := by decide

--@ 26228 26120 | 合法挑战须先宣誓，宣誓后票外还要有本人姓名住址及挑战者和原因 | 其余资格无障碍，固定无人依法要求披露，不转为公开资料
theorem challenged :
  let ok := fun (oath voter challenger : Bool) => (oath,oath && voter && challenger)
  ok false true true = (false,false) ∧ ok true true false = (true,false) ∧
  ok true false true = (true,false) ∧ ok true true true = (true,true) := by decide

--@ 26123 26124 | 十名选民可书面索核对名册，重计另须第二日下午五点前具誓词与具体理由 | 同镇，索簿与重计两份申请，重计已签一月一日住所，理由为具体错误或无资格受挑战者投票
theorem certified :
  let triggers := fun (voters minute : Nat) (sworn err ineligible : Bool) =>
    (decide (10 ≤ voters),decide (10 ≤ voters ∧ minute < 1020) && sworn && (err || ineligible))
  triggers 10 1020 true true false = (true,false) ∧ triggers 10 1019 true false true = (true,true) ∧
  triggers 9 600 true true true = (false,false) ∧ triggers 11 1019 false true false = (true,false) := by decide

--@ 26125 26126 | 党务人员至少七人时出席者多数不必是全体多数，临时补缺可过永久未过 | 一正一书记加至少五检查员，简单双过半，临时仅当次且须宣誓
theorem votesNeeded (inspectors present yes : Nat) :
    5 ≤ inspectors ∧ present < inspectors+2 ∧ 2*yes > present ∧ ¬ 2*yes > inspectors+2 ↔
    5 ≤ inspectors ∧ present < 2*yes ∧ 2*yes ≤ inspectors+2 := by omega

--@ 26127 26128 | 首次采用党务人员十日前任命，新设市或重划后次年首次另由市委员会任命并选常任 | 两种触发分别输出，不判同时满足时冲突，第二种固定届时首次会议
theorem firstCaucus :
  let duties := fun (adoption fresh redivided : Bool) (lead : Nat) =>
    (adoption && decide (lead < 10),fresh || redivided)
  duties true false false 9 = (true,false) ∧ duties false true false 1 = (false,true) ∧
  duties true false true 10 = (false,true) := by decide

--@ 26142 | 联邦修正案本会期未批准才进入征求意见程序，下一常会前若无州选举改由议会指定 | 依宪法第五条有效提交，取意见不是批准，已问一次且无另法则不再援引
theorem advisory :
  let route := fun (ratified asked early : Bool) =>
    let ask := !ratified && !asked
    (ask && early, ask && !early)
  route false false true = (true,false) ∧ route false false false = (false,true) ∧
  route false true true = (false,false) ∧ route true false true = (false,false) := by decide

--@ 26143 | 不具约束力议题之签名途径达10%仍可能不足二十，认证后恰35天不能排该次，直接表决途径可到第35天 | 首请十人，90日前未获批，登记官认证及时，无自治替代，直接途径已获所需表决同意
theorem twoPetitions :
  let routes := fun (total votes lead : Nat) =>
    (decide (10 * votes ≥ total ∧ votes ≥ 20 ∧ lead > 35),decide (lead ≥ 35))
  routes 150 15 36 = (false,true) ∧ routes 201 20 37 = (false,true) ∧
  routes 201 21 35 = (false,true) ∧ routes 201 21 36 = (true,true) := by decide

--@ 26144 | 采纳地区双方文稿各限150字词，律师征求和通知、交送资料与寄户期限并查 | 皆为日数，首项决定后征稿，第二项通知至收稿，第三项交送至选举，第四项寄出至选举，缺稿律师补拟另处理
theorem ballotArguments :
  let deadline := fun (seek notice submit mail pro con : Nat) =>
    decide (seek ≤ 7 ∧ 7 ≤ notice ∧ 20 ≤ submit ∧ 7 ≤ mail ∧ max pro con ≤ 150)
  deadline 7 7 20 7 150 150 = true ∧ deadline 6 8 19 7 149 149 = false ∧
  deadline 6 7 20 6 140 150 = false ∧ deadline 7 9 22 10 151 140 = false := by decide

--@ 26152 26153 26157 | 州初选以第七个周二为基线，特殊州选举通常第四、国会席位第六，通则与反腐法受特别规定限制 | 只看一般适用且另规排除此项的情形，日期另无宗教假日、特别法或冲突
theorem primaryRules :
  let regime := fun (special congress exceptionInRange overridesElection : Bool) =>
    ((if special then (if congress then 6 else 4) else 7 : Nat), !exceptionInRange,!overridesElection)
  regime true true false true = (6,true,false) ∧ regime true false true false = (4,false,true) ∧
  regime false true false false = (7,true,true) := by decide

--@ 26211 26213 26157 | 总统初选首个三月周二，投票区域决定须在前一年十一月第三个周三前或当日通报，同日镇常选须独立票 | 适用70B至70H且由市镇法定机关决定区域，输入十一月第几个周三，镇选定在初选当天
theorem presidential :
  let calendar := fun (marchTuesday noticeWed : Nat) (separate : Bool) =>
    (decide (marchTuesday=1),decide (noticeWed ≤ 3),separate)
  calendar 1 3 false = (true,true,false) ∧ calendar 1 4 true = (true,false,true) ∧
  calendar 2 2 true = (false,true,true) := by decide

--@ 26158 26160 26161 26125 | 选举按投票区而初选按整区时书记员须指定人员，两党计票员应对等，党区委成员在初选及正式票制党会资格可分离 | 只看成员资格这一障碍，初选非党会，人数为两大党计票员
theorem tellers :
  let result := fun (different member : Bool) (a b : Nat) =>
    (different,decide (a=b),true,!member)
  result true true 2 2 = (true,true,true,false) ∧ result false false 2 1 = (false,false,true,true) := by decide

--@ 26162 26173 | 州初选仅纸票授权看决定前最近一次提交的逐区统计，恰5%不合，即使新数据已到统计基准日 | 一镇一区，仅测试该政党比例，另无低比例党，旧报告40人、新报告50人，总数各1000，正在十日提交期限内
theorem paperOnly :
  let authority := fun (reported : Bool) (delay : Nat) =>
    let n : Nat := if reported then 50 else 40
    (decide (20*n < 1000),decide (delay ≤ 10))
  authority false 9 = (true,true) ∧ authority true 9 = (false,true) ∧
  authority true 11 = (false,false) := by decide

--@ 26163 26169 | 每党样票供给三张和现场保持张贴三张须分别满足，主持员及记录员都缺才交检查员 | 两党不同色前提另列，发票前交、全程在贴数，固定一党另一党足量
theorem samples :
  let ok := fun (color warden clerk : Bool) (supply posted : Nat) =>
    (color && decide (3 ≤ supply),decide (3 ≤ posted),!warden && !clerk)
  ok true false false 4 2 = (true,false,true) ∧ ok false true false 3 3 = (false,true,false) ∧
  ok true false true 2 2 = (false,false,false) := by decide

--@ 26164 | 市镇空白名额等应选人数，州初选仅补足印名缺额，两算法同值当且仅当零席或无人印名 | 排市章程例外，州无缺额时仅计该句所要求最低补足
theorem blanks (names seats : Nat) :
    seats = seats-names ↔ seats=0 ∨ names=0 := by omega

--@ 26165 26171 26172 | 州缺席初选书面明确欲票及政党即可等效，错请另一党的登记选民仍发本党票，非政党政治标志视同未入党 | 同一次只发一党，固定申请乙，甲党已登记或无党二选一，无更正凭证或其他冲突
theorem absentee :
  let action := fun (written specifies enrolledA : Bool) =>
    let request := written && specifies
    (request,request && enrolledA,request && !enrolledA)
  action true true true = (true,true,false) ∧ action true true false = (true,false,true) ∧
  action true false false = (false,false,false) := by decide

--@ 26170 26171 | 未入党者现场和缺席各记录选择而年度登记保持未入党，记录时点不同 | 固定已实际投票，缺席由处理人员记录而非现场投放者补记，输出现场宣布选择、缺席记录、年度新增党籍
theorem partyRecord :
  let record := fun (mail : Bool) => (!mail,mail,false)
  record true = (false,true,false) ∧ record false = (true,false,false) := by decide

--@ 26172 26171 | 州务卿十日提示与§38二十日禁改文字分开运行，同为登记甲党有效申请乙党缺席票，结果恰在第10至19日中午分离 | 仅比较两种处理假设，既有登记亲临变更，工作日中午即收，按第20日20时起禁改读，避开20日另句效力疑点，改籍后才处理申请且未领票
theorem changeDay (lead : Nat) (offBoundary : lead ≠ 20) :
  let issueB := fun (accepted : Prop) => accepted
  (issueB (20 < lead) ↔ issueB (10 ≤ lead)) ↔ ¬(10 ≤ lead ∧ lead ≤ 19) := by
  dsimp
  omega

--@ 26172 26171 | 2026年9月1日州初选，8月17日中午既有甲籍选民请求改乙，20日模型发甲而10日模型发乙 | 两模型各在申请改籍后处理一份及时有效的乙党缺席票申请，甲乙均为政党，无纠错例外
theorem augustRequest :
  let issue := fun (updateDays : Nat) (requestedB : Bool) =>
    let effective := decide (updateDays ≤ 31-17+1)
    (requestedB && !effective,requestedB && effective)
  issue 20 true = (true,false) ∧ issue 10 true = (false,true) := by decide

-- G.L. c.78.
--@ 27377 27400 27411 | 合法既存法律图书协会保留权责，同县另组条件不成立但县民依细则到馆权单查 | 麻州律师本县居住，若无协会方援引第2条，访问以既有馆为对象
theorem countyLibrary :
  let position := fun (existsNow resident respectsRules : Bool) =>
    (existsNow,!existsNow,existsNow && resident && respectsRules)
  position true true true = (true,false,true) ∧ position true false true = (true,false,false) ∧
  position false true true = (false,true,false) := by decide

--@ 27417 27418 27419 | 县内有法律图书协会须征询维持建议，已成立法人馆每分馆另增一套立法文献 | 同一县只有零或一个协会且为法人，三类文献每种分别计
theorem journals :
  let copies := fun (association : Bool) (branches : Nat) =>
    (association,if association then 1+branches else 0)
  copies true 2 = (true,3) ∧ copies true 0 = (true,1) ∧ copies false 0 = (false,0) := by decide

--@ 27420 27421 | 读者身份与阅读兴趣同时可识别的记录不属公开记录，合作目的可以交互信息而出借由书面条件另控 | 免费镇馆跨镇借阅，前提确有两种信息，仅考馆际协作这一可披露路径
theorem readerData :
  let statuses := fun (cooperate terms : Bool) => (false,cooperate,terms)
  statuses true true = (false,true,true) ∧ statuses false true = (false,false,true) ∧
  statuses true false = (false,true,false) := by decide

--@ 27422 | 议决拒收还须公文主管请求才可停送，退州馆与交换处置批准分开 | 州务卿可送出版物，退回由馆付费，非退回途径看委员会同意
theorem endMail :
  let permits := fun (vote request sanction : Bool) => (vote && request,true,sanction)
  permits true false true = (false,true,true) ∧ permits true true false = (true,true,false) ∧
  permits false true false = (false,true,false) := by decide

def governed (city association special : Bool) := !city && !association && !special

--@ 27378 27381 27402 | §10镇馆选举人数须可三等分，但城市、协会、特别法馆另排除，已接纳不同管理条件再排除 | 镇资助镇有免费馆，条件指部分或全部受赠附带且已接受；仅输出是否要求及六人或七人的不合规
theorem boardElection :
  let required := fun (city assoc special terms : Bool) (count : Nat) =>
    let applies := governed city assoc special && !terms
    (applies,applies && decide (count%3≠0))
  required false false false false 7 = (true,true) ∧
  required false false false false 6 = (true,false) ∧
  required false false true false 7 = (false,false) ∧
  required false true false false 7 = (false,false) ∧
  required true false false false 7 = (false,false) ∧
  required false false false true 7 = (false,false) := by decide

--@ 27379 27380 27381 27402 | 管理镇馆财产与年度报镇的适用范围同受排除，年度未用余额不因已管理就可漏报 | 仅查11至12，非遗赠，余额为正，其他年报项全，先管理后报告
theorem custody :
  let flaws := fun (city assoc special manages balance : Bool) =>
    let duty := governed city assoc special
    (duty && !manages,duty && !balance)
  flaws false false false true false = (false,true) ∧
  flaws false false false false true = (true,false) ∧
  flaws false false true false false = (false,false) ∧
  flaws true false false false false = (false,false) := by decide

--@ 27382 | 州九人委员会初任或补任不足三年不算一完整任，随后一整任仍可接任 | 任期连续，初段不足三年或正好一整任比较，其他任职资格已具备
theorem consecutive :
  let allowed := fun (initialMonths subsequent : Nat) =>
    decide ((if initialMonths < 36 then 0 else 1) + subsequent < 2)
  allowed 35 1 = true ∧ allowed 60 1 = false ∧ allowed 35 2 = false := by decide

--@ 27383 27385 | 免费公立馆咨询为应为，州县机构图书馆咨询限请求后可为，有声书项目须配合国会图书馆 | 非免费州机构与普通免费非机构馆二分，第三项是另行项目义务
theorem advice :
  let functions := fun (publicFree requested talkingProject : Bool) =>
    (publicFree,!publicFree && requested,talkingProject)
  functions true false true = (true,false,true) ∧ functions false false true = (false,false,true) ∧
  functions false true false = (false,true,false) := by decide

--@ 27386 27387 | 仅向镇民开放或收取普通服务费均不达认证标准，合标认证后年付迟于七月一日越界 | 无豁免，足额拨款且其他19A条件成立，以认证状态另给，余标准含互惠及年报均已满足
theorem openAccess :
  let outcomes := fun (allResidents charges certifiedNow : Bool) (mmdd : Nat) =>
    (allResidents && !charges, certifiedNow && decide (701 < mmdd))
  outcomes false false false 702 = (false,false) ∧ outcomes true true false 701 = (false,false) ∧
  outcomes true false true 701 = (true,false) ∧ outcomes true false true 702 = (true,true) := by decide

--@ 27388 27389 | 地区系统最多六个且各设管理机关与成员理事会，州资助至少一半职位全兼职均不受居住要求 | 馆已接受本条资金并依比例识别地区职位，单位百分数，比较最低机关与理事会配置数
theorem regional :
  let checks := fun (regions admins councils percent : Nat) (_fullTime : Bool) =>
    (decide (regions ≤ 6 ∧ regions ≤ admins ∧ regions ≤ councils),decide (50 ≤ percent))
  checks 6 6 6 50 false = (true,true) ∧ checks 7 7 7 49 true = (false,false) ∧
  checks 6 5 6 60 true = (false,true) ∧ checks 6 6 5 50 false = (false,true) := by decide

--@ 27390 27391 | 跨州协作看服务可得性增益，另与区域外馆安排的给付限相关成本及批准计划服务 | 拨款已足，指定馆经委员会与非19C(1)(2)馆安排，外州服务的两个授权分开
theorem cooperation :
  let scope := fun (gain approved : Bool) (paid related : Nat) => (gain,approved && decide (paid ≤ related))
  scope true true 601 600 = (true,false) ∧ scope false true 600 600 = (false,true) ∧
  scope true false 599 600 = (true,false) := by decide

--@ 27392 27393 27394 27396 | 市议会多数和市长批准不能替代地方投入承诺，私人捐赠可计入地方匹配而州资助仍限四分之三 | 市建免费公馆，成本含利息规划，匹配只测是否达到另给承诺额，文件齐且获准计入，非应给付结论
theorem project :
  let check := fun (majority mayor committed : Bool) (grant cost own gift pledged : Nat) =>
    (majority && mayor && committed && decide (4*grant ≤ 3*cost),decide (pledged ≤ own+gift))
  check true true true 75 100 20 5 25 = (true,true) ∧
  check true true true 76 100 25 0 25 = (false,true) ∧
  check true false true 70 100 20 4 25 = (false,false) ∧
  check true true false 70 100 30 0 25 = (false,true) := by decide

--@ 27395 | 馆舍翻修优先因素中无可行替代须与结构、无障碍或危险情形合看 | 仅19J(f)，委员会认为必要，非整体排序或拨款结论
theorem alternatives :
  let factor := fun (unsound inaccessible dangerous option : Bool) =>
    (unsound || inaccessible || dangerous) && !option
  factor false true false false = true ∧ factor true true true true = false ∧
  factor false false false false = false ∧ factor false false true false = true := by decide

--@ 27397 27398 27399 | 网络资助须订最低门槛，协作委员会细则须获批，两项目均在管理规章范围 | 经费具备，分别输出最低标准缺漏、细则欠批及网络与咨询保障两项中尚欠必要规则的项数
theorem network :
  let out := fun (minimum bylaws ruleL ruleM : Bool) =>
    (!minimum,!bylaws,(if ruleL then 0 else 1 : Nat)+(if ruleM then 0 else 1))
  out true false false false = (false,true,2) ∧ out false true true false = (true,false,1) ∧
  out true true true true = (false,false,0) := by decide

--@ 27401 27403 27405 | 在州执业的专业资格才落入认证咨询会人选，部分州资任用不适用一般文官章，另不由任用推出专业身份 | §20固定委员会权限下，是否具备等同认可教育的知识由独立材料认定，专业资格与证书分开
theorem advisors :
  let scope := fun (practices equivalent paidPart : Bool) =>
    (practices && equivalent,paidPart)
  scope true true false = (true,false) ∧ scope true false true = (false,true) ∧
  scope false true true = (false,true) := by decide

--@ 27406 | 拒证或停撤经申请须给听证安排；规章送审90日，意见60日，回应30日分别计 | 仅看有争议决定的听证及确有建议的规章审查两程序，提交与转送同日
theorem certificationRules :
  let review := fun (denied suspended revoked requested : Bool) (sent comment reply : Nat) =>
    (requested && (denied || suspended || revoked),decide (90 ≤ sent ∧ 60 ≤ comment ∧ 30 ≤ reply))
  review false true false true 90 60 30 = (true,true) ∧
  review true false false false 90 60 29 = (false,false) ∧
  review false false true true 90 59 31 = (true,false) := by decide

--@ 27408 27409 27412 | 认证事务文书费用须有拨款，发证续证可收费，申请人查询条件免费及有考生时每半年考试不可转收费豁免 | 固定查询者为潜在申请人，首项必要行政开支许可，末项有考生的本半年未办考试
theorem certificateTerms :
  let outcomes := fun (funds issue renewal applicants exam : Bool) =>
    (funds,issue || renewal, applicants && !exam)
  outcomes false false true true false = (false,true,true) ∧
  outcomes true false false true true = (true,false,false) ∧
  outcomes true true false false false = (true,true,false) := by decide

--@ 27410 | 误要求本州资格与外州证书双具会恰漏两途径异真的申请者 | 已用规定表，认可校毕业或考核通过，外州有效证另须认可该州标准
theorem outOfState (graduate exam valid accepted : Bool) :
    let home := graduate || exam
    let other := valid && accepted
    ((home || other) && !(home && other)) = true ↔ home ≠ other := by
  cases graduate <;> cases exam <;> cases valid <;> cases accepted <;> decide

--@ 27414 | 进修事先书约，复职服务为假期两倍，未完按所欠比例返薪，服务过半时返薪不足一半 | 接受本节，半年全薪12000，按月比例且无其他减免，书约与一年上限已满足，公式中每欠月1000
theorem studyLeave (months : Nat) (limit : months ≤ 12) :
    1000*(2*6-months) < 6000 ↔ months > 6 := by omega

--@ 27415 27416 | 善意且按批准政策选书受免解雇保护，受150E约束的合同例外不自动撤销该保护 | 免费公馆雇员，仅看因选书解雇及基础条件书面合同，未受保护不推当然可解雇
theorem books (good follows collective : Bool) :
  let outcomes := fun (covered : Bool) => (good && follows,!covered)
  (outcomes collective).1 = (outcomes (!collective)).1 ∧
  (outcomes collective).2 ≠ (outcomes (!collective)).2 ∧
  ((outcomes collective).1 = true ↔ good = true ∧ follows = true) := by
  cases good <;> cases follows <;> cases collective <;> decide

-- G.L. c.45.
--@ 25732 25745 25762 | 镇不得涵盖市，镇选三或五人，市任命五人且财政年度结束三十日内向市议会报告 | 固定合法选任途径各自齐备，镇年会已报告，无其他指令
theorem parkBodies :
  let tests := fun (city : Bool) (size elapsed : Nat) =>
    (decide (size=5) || (!city && decide (size=3)),city && decide (elapsed > 30))
  tests true 3 31 = (false,true) ∧ tests false 3 31 = (true,false) ∧
  tests true 5 30 = (true,false) ∧ tests false 4 40 = (false,false) := by decide

--@ 25732 25743 | 市镇公地专供公众或连续满二十年拨作公众使用，均触发链环金属球网禁令 | 非另有游乐场或活动中心属性，固定链环金属篮球网，专供与期间分立
theorem chainNet :
  let barred := fun (dedicated : Bool) (years : Nat) => dedicated || decide (20 ≤ years)
  barred true 0 = true ∧ barred false 19 = false ∧ barred false 20 = true := by decide

--@ 25755 25756 | 园地购买须另循40章14节，连接道路接管需原机关同意且毗邻业主书面过半 | 固定园地仅购买或受赠，连接路在范围内，分别测试前置条件而非产权结论
theorem connections :
  let checks := fun (purchase authority : Bool) (owners signed : Nat) =>
    (purchase,authority && decide (owners < 2*signed))
  checks true true 10 5 = (true,false) ∧ checks false true 10 6 = (false,true) ∧
  checks true false 9 8 = (true,false) := by decide

--@ 25757 25753 | 管理委员会园外活动须拨款，园内依法使用规章违反罚款上限另计 | 管辖内依法制定规章，固定罚款请求200或201，非当然适用园外
theorem parkScope :
  let limits := fun (budget violates : Bool) (fine : Nat) =>
    (budget,violates && decide (fine ≤ 200))
  limits false true 200 = (false,true) ∧ limits true true 201 = (true,false) ∧
  limits true false 100 = (true,false) := by decide

--@ 25758 | 特许租约密封投标在超过五万人时启动，特定公益青少年组织例外，最高报价还需负责适任 | 固定决定出租，例外仅取非营利且专为援助青少年项目成立者，第二项只测适用时最高报价人满足文义身份
theorem concessions :
  let selection := fun (people : Nat) (youth reliable fit : Bool) =>
    let process := decide (people > 50000) && !youth
    (process,process && reliable && fit)
  selection 50000 false true true = (false,false) ∧
  selection 50001 true true true = (false,false) ∧
  selection 50001 false true false = (true,false) ∧
  selection 50001 false true true = (true,true) := by decide

--@ 25760 | 波士顿指定公园无一般结构例外时超过六百平方英尺须立法许可，违反时十名当地纳税居民可请禁建 | 固定公共专用园地，地面面积，不推当然获令
theorem parkBuilding :
  let gates := fun (feet : Nat) (leave : Bool) (residents : Nat) =>
    let violation := decide (600 < feet) && !leave
    (violation,violation && decide (10 ≤ residents))
  gates 600 false 10 = (false,false) ∧ gates 601 false 9 = (true,false) ∧
  gates 601 false 10 = (true,true) ∧ gates 800 true 10 = (false,false) := by decide

--@ 25761 | 军事组织未经同意进入禁令排除暴乱、起义、叛乱或战争 | 本章设置之公园，固定进入，非许可其他行为
theorem entry (consent riot uprising rebellion war : Bool) :
  (!consent && !(riot || uprising || rebellion || war)) = true ↔
  consent = false ∧ riot = false ∧ uprising = false ∧ rebellion = false ∧ war = false := by
  cases consent <;> cases riot <;> cases uprising <;> cases rebellion <;> cases war <;> decide

--@ 25734 | 接受建筑线规则后距离最多25英尺，高度70英尺不计获准屋顶 | 连接受控道路，已循82章37节，仅另有屋顶附加高度
theorem buildingLine :
  let limits := fun (offset body roof : Nat) (approved : Bool) =>
    decide (offset ≤ 25 ∧ body+(if approved then 0 else roof) ≤ 70)
  limits 25 70 1 true = true ∧ limits 25 70 1 false = false ∧ limits 26 69 0 true = false := by decide

--@ 25735 25736 | 指定无需通行的开放地交合格法人照管后，故意或恶意驾车穿行可罚至二十美元付法人 | 已作其他必要安排，首项看本辖区法人受托路径，后项仅测本节上限
theorem donatedCare :
  let gates := fun (unneeded assigned wilful malicious : Bool) (fine : Nat) =>
    let protectedArea := unneeded && assigned
    (protectedArea,protectedArea && (wilful || malicious) && decide (fine ≤ 20))
  gates true true false true 20 = (true,true) ∧ gates true true true false 21 = (true,false) ∧
  gates true true false false 10 = (true,false) ∧ gates false false true true 10 = (false,false) := by decide

--@ 25737 25738 25739 | 自行开游乐场不自动采纳§15，超过五千人镇的十分之一请愿使表决必需，过半才触发采纳 | 未依旧法接受且未满足配置，活动另在私人同意场地，按年选前十五日提交，本次采纳仅经请求路线，赞成和总票均有效
theorem playground :
  let outcome := fun (people voters petition yes votes : Nat) (_program : Bool) =>
    let call := decide (5000 < people ∧ voters ≤ 10*petition)
    (call,call && decide (votes < 2*yes))
  outcome 5000 1000 100 60 100 true = (false,false) ∧
  outcome 5001 1001 100 60 100 true = (false,false) ∧
  outcome 5001 1000 100 50 100 true = (true,false) ∧
  outcome 5001 1000 100 51 100 false = (true,true) := by decide

--@ 25737 25742 | 仅为公园取得的地不能套用§14，兼游乐场的其他教育用途需同意，主管另可决定按年龄使用游乐场 | 仅看特定条款，固定其他条件获认可、年龄限制由主管酌定，不裁断平等权限制
theorem recreation :
  let scope := fun (combined consent ageDecision : Bool) =>
    (combined && consent,combined && ageDecision)
  scope false true true = (false,false) ∧ scope true false true = (false,true) ∧
  scope true true false = (true,false) := by decide

--@ 25740 | 邻里游乐场租约须卫生委员会同意，单次不逾十五年，租金不超税额 | 城市公园委员受理合资格业主申请，不排续期，税额外给
theorem neighborhood :
  let available := fun (approval : Bool) (years rent assessed : Nat) =>
    approval && decide (years ≤ 15 ∧ rent ≤ assessed)
  available true 15 901 901 = true ∧ available true 16 900 901 = false ∧
  available true 15 902 901 = false ∧ available false 1 1 901 = false := by decide

--@ 25741 | 波士顿游玩封路需运输书令和警察书准，即使二者俱有仍排州路和景观道 | 期间明确，兼顾相邻人及公众，无其他路别，parkway或boulevard合为一项
theorem playStreet :
  let closure := fun (order approval state scenic : Bool) => order && approval && !state && !scenic
  closure true true false false = true ∧ closure true false false false = false ∧
  closure true true false true = false ∧ closure true true true false = false := by decide

--@ 25744 25747 | 取得公有领域须三分之二，可为保护供水，供水水域集水区却不得纳入镇林 | 镇年会，项目为保护供水或造林，第二项仅分离水源排除不作林地认定
theorem watershed :
  let filters := fun (yes total : Nat) (supply : Bool) => (decide (2*total ≤ 3*yes),!supply)
  filters 6 9 true = (true,false) ∧ filters 5 9 false = (false,true) ∧ filters 6 9 false = (true,true) := by decide

--@ 25748 25749 | 公有领域可盖公共教育休闲建筑，先有足额估算拨款，超额开支合同无效 | 单一公共教育与休闲工程，拨款已按§19成立，第二项单查超额无效事由
theorem civicConstruction :
  let check := fun (instruction : Bool) (budget estimate contract : Nat) =>
    (instruction && decide (estimate ≤ budget),decide (budget < contract))
  check true 500 500 501 = (true,true) ∧ check true 500 501 500 = (false,false) ∧
  check false 600 500 400 = (false,false) ∧ check true 600 500 600 = (true,false) := by decide

--@ 25750 25751 25752 | 滨潮水镇年会命令后须请愿，县听证认定公众必要应于12月1日前含当日呈议会，议会授权才可建立 | 决定在年内十月，日期MMDD，授权独立给出，市排除，不计征收救济
theorem reservation :
  let duties := fun (town ordered necessary authorized : Bool) (filed : Nat) =>
    let petition := town && ordered
    (petition,petition && necessary && decide (1201 < filed),petition && necessary && authorized)
  duties true true true false 1201 = (true,false,false) ∧
  duties true true true true 1202 = (true,true,true) ∧
  duties false true true true 1115 = (false,false,false) ∧
  duties true true false false 1101 = (true,false,false) := by decide

--@ 25754 | 私营冰场同受显著张贴指定急救运输服务电话义务，泛用电话不能替代 | 固定泛用电话并非指定号码，只看所展示内容与显著性
theorem iceRink :
  let deficiency := fun (_public designated visible : Bool) => !(designated && visible)
  deficiency false true true = false ∧ deficiency false false true = true ∧
  deficiency true true false = true := by decide

-- G.L. c.89, §§1–12 and c.85.
def outside5 (directions work closed : Bool) := directions || work || closed

--@ 27825 27831 27837 | 会车与不足四百英尺视距的靠右义务可分别发动，警察指令、授权工作必需偏离或施工禁普通车道另排除 | 机动车，固定安全可行且无改标，无私道左转，work已包含操作必须性，closed为施工或修理阻断
theorem keepRight :
  let casesOn := fun (meeting directions work closed : Bool) (sight : Nat) =>
    let scope := !(outside5 directions work closed)
    (scope && meeting,scope && decide (sight < 400))
  casesOn true false false false 400 = (true,false) ∧
  casesOn false false false false 399 = (false,true) ∧
  casesOn true true false false 300 = (false,false) ∧
  casesOn true false true false 300 = (false,false) ∧
  casesOn true false false true 300 = (false,false) := by decide

--@ 27829 27731 | 普通机动车右超在宽度充足无碍时仍需左转或单向条件，骑车者超行车道移动机动车有另条 | 同向，路足两列无障碍，未施特别管制，均不免安全条件
theorem passingRight :
  let allow := fun (bicycle left oneWay : Bool) => bicycle || left || oneWay
  allow false false false = false ∧ allow true false false = true ∧
  allow false true false = true ∧ allow false false true = true := by decide

--@ 27832 27833 | 一般右侧行驶与超车例外不解除摩托车超车单列及不得同道超其他机动车的限制 | 分道，普通右侧可用，固定摩托车在超车，左侧换道另已查安全，另车也是机动车
theorem motorcycle :
  let lanes := fun (same otherBike single : Bool) =>
    (false,single && (!same || otherBike))
  lanes true false true = (false,false) ∧ lanes true true true = (false,true) ∧
  lanes false false true = (false,true) ∧ lanes false true false = (false,false) := by decide

--@ 27834 27837 | 超过2.5吨的货运非公交车辆，在同向超车道多于一条时普通非紧急超车限下一道，四个月后投诉不走百元路径 | 固定用了再外侧车道，§5例外全无，重量按十分之一吨，整月2或4
theorem goodsVehicle :
  let rules := fun (tenths lanes elapsed : Nat) (bus emergency : Bool) =>
    let violation := decide (25 < tenths ∧ 1 < lanes) && !bus && !emergency
    (violation, violation && decide (elapsed ≤ 3))
  rules 25 2 2 false false = (false,false) ∧ rules 26 2 2 false false = (true,true) ∧
  rules 26 2 4 false false = (true,false) ∧ rules 30 1 1 false false = (false,false) ∧
  rules 30 2 1 false true = (false,false) ∧ rules 30 2 1 true false = (false,false) := by decide

--@ 27835 27836 27837 | 标示专属自行车道有紧急例外且受§5排除，公交道另依标示或警察授权，不因§5延伸 | 并列两种道路，同为停放，警察指令适用两者，施工为正在授权且须偏离，公交另标即准停，仅比较这两条
theorem dedicated :
  let prohibited := fun (emergency police work sign : Bool) =>
    (!(emergency || outside5 police work false),!(police || sign))
  prohibited true false false false = (false,true) ∧
  prohibited false false false true = (true,false) ∧
  prohibited false true false false = (false,false) ∧
  prohibited false false true false = (false,true) := by decide

--@ 27835 27837 27828 | 自行车道违规罚款虽不作机动车保费移动违规，仍区分第十二节法定五元附加 | 非紧急、§5例外均无、三个月内投诉、认定责任并已课满五十美元，不含其他费
theorem surcharge :
  let sum := fun (base : Nat) (assessed : Bool) =>
    (decide (base ≤ 50),if assessed then base+5 else 0,false)
  sum 50 true = (true,55,false) ∧ sum 51 false = (false,0,false) := by decide

--@ 27838 27839 | 有轨车解释上通常排除出前五节的车辆，但街车遇赴火警消防车有停至通过的直接义务 | 另明文纳入时才改变解释，固定已接近
theorem railCar :
  let obligations := fun (express passed : Bool) => (express,!passed,(25 : Nat))
  obligations false false = (false,true,25) ∧ obligations true false = (true,true,25) ∧
  obligations false true = (false,false,25) := by decide

--@ 27840 27841 | 遇赴火警须尽右停车，故意阻碍优先通行初犯固定五十罚金、再犯上限五百、第三次起另可停牌 | 假定明确故意阻碍另证，金额只取罚款替代项不叠停车罚，次数含本次
theorem emergencyPriority :
  let out := fun (passed wilful : Bool) (count : Nat) =>
    (!passed, if wilful then (if count=1 then 50 else 500 : Nat) else 0,wilful && decide (3 ≤ count))
  out false true 1 = (true,50,false) ∧ out true true 2 = (false,500,false) ∧
  out true true 3 = (false,500,true) ∧ out false false 1 = (true,0,false) := by decide

--@ 27842 | 紧急公共任务准谨慎超速，逆路口信号还须先停；红灯闪烁校车上下客规则保留 | 固定合格执勤车辆，警察未另指挥，第三项接近校车须按90章14节
theorem emergencySignal :
  let gate := fun (care stopped bus : Bool) => (care,care && stopped,bus)
  gate true false true = (true,false,true) ∧ gate true true false = (true,true,false) ∧
  gate false true true = (false,false,true) := by decide

--@ 27843 | 静止闪灯救援车须减速，另换非相邻道以总四道、同向两道且可行为累积条件 | 仅车辆类别已符合者，减速按路况合理安全，无其他法源
theorem moveOver :
  let obligations := fun (flashing feasible : Bool) (total same : Nat) =>
    (flashing,flashing && feasible && decide (4 ≤ total ∧ 2 ≤ same))
  obligations true true 4 2 = (true,true) ∧ obligations true true 3 2 = (true,false) ∧
  obligations true true 4 1 = (true,false) ∧ obligations true false 4 2 = (true,false) ∧
  obligations false true 4 2 = (false,false) := by decide

--@ 27844 | 仅财损事故且能安全自力驶离应即移车，执法机关另依瘫痪致紧急认定移车 | 公路行车道，安全含无续损无人伤，后者不受仅财损限制
theorem crashLane :
  let actors := fun (damageOnly safe mobile emergencyFound : Bool) =>
    (damageOnly && safe && mobile,!mobile && emergencyFound)
  actors true true true false = (true,false) ∧ actors false true false true = (false,true) ∧
  actors true false true false = (false,false) ∧ actors true true false false = (false,false) := by decide

--@ 27845 27747 | 红灯停车后左转须两条单向街，地方禁转须有效告示，州路标志由非主管部门设置另须书准 | 已依法停车让行，禁转决定已作，标示仅测试已满足其他法律要求者，第三项单测非主管部门设置在州路所需书准
theorem redTurn :
  let rules := fun (fromOne toOne notice written : Bool) =>
    (!notice,fromOne && toOne && !notice,written)
  rules true true false true = (true,true,true) ∧ rules true false false false = (true,false,false) ∧
  rules true true true true = (false,false,true) ∧ rules false true false true = (true,false,true) := by decide

--@ 27846 27827 | 绿灯不能免除堵塞路口禁令或有人横过、出口空间不足时不得进入标线横道之责 | 固定机动车绿灯，无反向警令，路口必堵及横道外足够空间独立认定，同向车道停止让人车辆不另超越
theorem green :
  let bars := fun (blocked pedestrian room : Bool) => (blocked,pedestrian || !room)
  bars false true true = (false,true) ∧ bars true false true = (true,false) ∧
  bars true false false = (true,true) ∧ bars false false true = (false,false) := by decide

--@ 27827 | 无有效信号时行人在车辆半侧或从对侧接近十英尺内均须让，不是已到本侧才让 | 标准横道，距离为英尺整数，避正好十英尺的语义边界
theorem opposite (own : Bool) (feet : Nat) (clearBoundary : feet ≠ 10) :
    ((own || decide (feet ≤ 10)) = true ∧ own = false) ↔ own = false ∧ feet < 10 := by
  cases own <;> simp <;> omega

--@ 27829 27826 | 单行道使右超途径可用仍须宽度无碍，逆行本身不使驾驶人或乘员成为民事侵入者 | 固定单行道，首项只看顺行者，后两项假定唯一主张依据为逆行，不免疏忽责任
theorem oneWay :
  let outcomes := fun (wide clear : Bool) => (wide && clear,false,false)
  outcomes true true = (true,false,false) ∧ outcomes true false = (false,false,false) ∧
  outcomes false true = (false,false,false) := by decide

--@ 27726 27747 27750 | 非州级非保育部门路口方向牌地方维持，州路其他机关一般标志须局方书准，学校过街合规物件有单独例外 | 固定地方岔路通外镇且无§2其他例外，另查州路的他机关拟设置，非学校一般物件与学校合规保护物件区分
theorem waySigns :
  let gates := fun (state recreation school written : Bool) =>
    (!(state || recreation),state && !school && !written)
  gates true false true false = (false,false) ∧ gates true false false false = (false,true) ∧
  gates false false false false = (true,false) ∧ gates false true false true = (false,false) := by decide

--@ 27759 27761 | 州路碍雪移车由主管部门和获授权警察分轨，清楚标示的州有车为警察该款排除，部门须记车号和去处 | 仅考查两条文所列权源，不将§2C排除当然转用于§2A，已实移者才有记录要求
theorem plowing :
  let measures := fun (blocking markedState policePower moved : Bool) =>
    (blocking,blocking && !markedState && policePower,blocking && moved)
  measures true true true true = (true,false,true) ∧ measures true false true false = (true,true,false) ∧
  measures false false true false = (false,false,false) := by decide

--@ 27760 27731 | 快速州路自行车禁入须有明确标志才排除通行权，一般限制罚则上限与禁运危险物品分开 | 固定按§2B已设禁令，后两项单比两类法规罚款上限，不推实际罚款或涉及运输时间专款
theorem limitedAccess :
  let bands := fun (signed : Bool) (fine : Nat) => (signed,decide (fine ≤ 35),decide (fine ≤ 500))
  bands false 35 = (false,true,true) ∧ bands true 36 = (true,false,true) ∧
  bands true 501 = (true,false,false) := by decide

--@ 27762 | 服务指示牌规章两院同时多数反对才能拦截，六十日内休会须从下届首日重算 | 依条文字面，不评议会否决条款合宪性，固定已转交审查，两院在适用窗口表决，输入从各自基准日算的日数
theorem serviceSigns :
  let effective := fun (prorogue house senate : Bool) (sinceFiling sinceNew : Nat) =>
    !(house && senate) && decide (60 ≤ if prorogue then sinceNew else sinceFiling)
  effective false true false 60 0 = true ∧ effective false true true 61 0 = false ∧
  effective true false false 80 59 = false ∧ effective true false false 81 60 = true := by decide

--@ 27747 27763 | 排除州路机动车的一般无效规定须让位§2E低速车永久限制授权，当前限速本身不作风险认定前提 | 固定有权局方依规永久排除低速车，所需不可合理承受死伤风险另证且无其他依据，75罚额仅上限
theorem slowVehicle :
  let tests := fun (risk : Bool) (_posted fine : Nat) => (risk,risk && decide (fine ≤ 75))
  tests true 25 75 = (true,true) ∧ tests true 40 76 = (true,false) ∧ tests false 40 70 = (false,false) := by decide

--@ 27774 27775 | 对外开放未成公路的命名须事先批准，重名或相似致混淆另经通知听证可改名 | 固定同市镇内存在比较道路，混淆由有权机关判断，第二项对已有名称另测
theorem streetName :
  let authority := fun (approval identical confusion hearing : Bool) =>
    (approval,(identical || confusion) && hearing)
  authority false true false true = (false,true) ∧ authority true false true false = (true,false) ∧
  authority true false true true = (true,true) := by decide

--@ 27776 27777 | 镇沿街自建合规人行道骑马一美元民事追偿不及市，清雪地方罚则市镇上限另分 | 已具罚则，前者固定沿道骑行，后者仅看每违罚额
theorem paths :
  let amounts := fun (city : Bool) => ((if city then 0 else 1 : Nat),(if city then 50 else 10 : Nat))
  amounts true = (0,50) ∧ amounts false = (1,10) := by decide

--@ 27778 27779 | 采纳制度的镇清扫永久硬质人行道可分担成本，11月1日或之前书面约定次年自清且履行才保留豁免 | 选定混凝土人行道，已决定分担，协议有效要件另足，不算评估金额
theorem sidewalk :
  let available := fun (accepted : Bool) (mmdd : Nat) (performed : Bool) =>
    accepted && !(decide (mmdd ≤ 1101) && performed)
  available true 1101 true = false ∧ available true 1101 false = true ∧
  available true 1102 true = true ∧ available false 1102 false = false := by decide

--@ 27780 | 海运设施仓棚例外须盐度超十且历史同址或有市镇约定，污染危险禁令不因例外消失 | 位于河口50码内而不争200 hundred误写，历史同址含1991年5月10日以前或当日储运，均另有书面管理措施
theorem saltShed :
  let duties := fun (salinity : Nat) (prior agreement risk : Bool) =>
    (!(decide (10 < salinity) && (prior || agreement)),risk)
  duties 10 true true false = (true,false) ∧ duties 11 true false true = (false,true) ∧
  duties 11 false true false = (false,false) ∧ duties 11 false false true = (true,true) := by decide

--@ 27781 | 州路堆雪须妨碍车流才落该罚则，公务及承包服务雇员例外 | 固定向州路推雪，承包方受州或地方委托，罚款上限150
theorem snowBank :
  let cap := fun (state contractor impedes : Bool) =>
    if impedes && !state && !contractor then 150 else 0
  cap false false true = 150 ∧ cap true false true = 0 ∧ cap false true true = 0 ∧
  cap false false false = 0 := by decide

--@ 27782 27783 27784 | 伸入道路不足十二英寸排除§8，其他违规则须五日移除通知，闪灯分心停用令独立 | 非列举公用公司，固定广告无时间天气内容，地方移除通知已送且规则违背，命令依据公开听证后分心认定
theorem projecting :
  let controls := fun (inches days : Nat) (hearing distract : Bool) =>
    (decide (12 ≤ inches ∧ 5 ≤ days),hearing && distract)
  controls 11 7 true true = (false,true) ∧ controls 12 4 true false = (false,false) ∧
  controls 12 6 false true = (true,false) := by decide

--@ 27727 27728 27729 | 镇雪橇规制一般罚至20，指定滑行时段不得及州路，危险速度地方违例拘留时钟排星期日 | 非机动车，另案有权警员无令逮捕危险驾驭牲畜违例，小时已扣星期日，仅看应送法官时限
theorem coasting :
  let rules := fun (state : Bool) (fine hours : Nat) =>
    (!state,decide (fine ≤ 20),decide (24 < hours))
  rules true 20 24 = (false,true,false) ∧ rules false 21 25 = (true,false,true) ∧
  rules false 20 23 = (true,true,false) := by decide

--@ 27731 27733 | 城市非商业区为安全所需普通车可上人行道，电助力自行车不得沿用；自然土路另有听证后允许路径 | 普通车无地方禁令，另为纯土非机动车步道，许可输入含有权机关公告、听证与有效放行
theorem bikeSurface :
  let outcomes := fun (electric need allow : Bool) => (!electric && need,electric && !allow)
  outcomes false true false = (true,false) ∧ outcomes true true false = (false,true) ∧
  outcomes true true true = (false,false) ∧ outcomes false false false = (false,false) := by decide

--@ 27731 27732 27735 | 同为16岁乘客，自行车封闭保护拖车例外不得直接搬到滑板车，租自行车时向每名承租者提供头盔机会独立于年龄 | 合格封闭舱，公共通道，另取自行车租赁商，末项只测试末句文字不裁断告示免责
theorem headgear :
  let obligations := fun (age : Nat) (protectedTrailer rented : Bool) =>
    (decide (age≤16) && !protectedTrailer,decide (age≤16),rented)
  obligations 16 true true = (false,true,true) ∧ obligations 16 false false = (true,true,false) ∧
  obligations 17 false true = (false,false,true) := by decide

--@ 27731 27736 | 骑车后灯不足只能另有截停后执法，拒报姓名住址可无令逮捕，票面漏注骑车身份有抗辩 | 成年，夜间后灯不足，截停后警员亲见交通违法并要求身份，末项限已开票，独立于初次拦停事由
theorem cyclistStop :
  let outcomes := fun (otherStop refusal marked : Bool) =>
    (otherStop,otherStop && refusal,otherStop && !marked)
  outcomes true true false = (true,true,true) ∧ outcomes true false true = (true,false,false) ∧
  outcomes false false false = (false,false,false) := by decide

--@ 27735 | 只检查头盔告示和同时检查向承租者提供头盔，两读分歧恰为已贴而未备 | 固定自行车零售租赁，前为广义视为完全合规，后为独立落实末句，均不推侵权赔偿
theorem rentalReading (notice madeAvailable : Bool) :
    (notice ≠ (notice && madeAvailable)) ↔ notice = true ∧ madeAvailable = false := by
  cases notice <;> cases madeAvailable <;> decide

--@ 27738 27740 | 白天一般灯光条件未到仍须开丧葬车队前后灯，限速55以上高速路车队仍至多55 | 非高速路按标限减五，均为机动车，日中光线足且无需雨刷
theorem procession :
  let check := fun (funeral highway : Bool) (posted speed : Nat) =>
    (funeral,decide (speed ≤ (if funeral then (if highway then 55 else posted-5) else posted)))
  check true true 65 56 = (true,false) ∧ check false true 65 56 = (false,true) ∧
  check true false 30 26 = (true,false) ∧ check true false 30 25 = (true,true) := by decide

--@ 27739 27740 | 超五千磅普通商车驾驶须备三件警示器，故障停车时遇白天雨刷触发开灯亦进入布设条件 | 非公交出租服务车等特殊类别，无照明豁免，公路行车部分停驶，日间光足
theorem visibility :
  let checks := fun (pounds flares : Nat) (wipers : Bool) =>
    (decide (5000 < pounds ∧ flares < 3),decide (5000 < pounds) && wipers)
  checks 5000 2 true = (false,false) ∧ checks 5001 2 false = (true,false) ∧
  checks 5001 3 true = (false,true) := by decide

--@ 27740 27741 27742 | 日落后45分钟属开灯而非依请求报身份时段，75分钟两者俱有；驾驶人违例基本罚额不超五元 | 假定离日出充足，无雨刷能见度触发、车辆例外或豁免，固定警察已要求；仅测单项罚
theorem evening :
  let triggers := fun (after fine : Nat) =>
    (decide (30 ≤ after),decide (60 ≤ after),decide (fine ≤ 5))
  triggers 45 5 = (true,false,true) ∧ triggers 75 6 = (true,true,false) ∧
  triggers 15 5 = (false,false,true) := by decide

inductive Purpose where
  | alms | newspaper | charity | ticket | politics
  deriving DecidableEq
def printedBan (signal : Bool) (purpose : Purpose) (permit : Bool) :=
  signal && (purpose == .alms || purpose == .ticket || (purpose == .charity && !permit))
def enforcedBan (signal : Bool) (purpose : Purpose) (permit : Bool) :=
  printedBan signal purpose permit && false

--@ 27743 | 同路同招手对象仅更目的使平静求助和售报、获准慈善劝募、政治交流分离，SJC判§17A整条无效后单依此节均不罚 | 地方非州管公路向行驶车辆打信号，公益许可有效，非其他交通妨碍，采用Fall River判决
theorem messages :
  printedBan true .alms false = true ∧ printedBan true .newspaper false = false ∧
  printedBan true .charity true = false ∧ printedBan true .charity false = true ∧
  printedBan true .politics false = false ∧ enforcedBan true .alms false = false ∧
  enforcedBan true .ticket false = false := by decide

--@ 27743 | 仅切去求助项无法复制整条失效，普通门票销售是反例；对全部候选信号差集可精确界定 | 只看五类互斥目的，排§17A第二句另涉州路销售，许可输入仅用于合格非营利组织
theorem selectiveRemoval (signal permit : Bool) (purpose : Purpose) :
    ((printedBan signal purpose permit && !(purpose == .alms)) ≠ enforcedBan signal purpose permit) ↔
    signal = true ∧ (purpose = .ticket ∨ (purpose = .charity ∧ permit = false)) := by
  cases signal <;> cases permit <;> cases purpose <;> decide

--@ 27744 27745 | 公交侧搭看负责人同意，公路移屋另须指定机关书准，普通口头同意不能替代 | 两类公路使用许可区别，口头者明确同意，移屋主管为镇委员或道路委员
theorem waysPermissions :
  let violations := fun (agreed written : Bool) => (!agreed,!(agreed && written))
  violations true false = (false,true) ∧ violations false false = (true,true) ∧
  violations true true = (false,false) := by decide

--@ 27746 | 公路运危险野生动物须妥善固定且用有盖车或笼，未经合规保护的罚款五至二十 | 非伤害后果，固定熊在公路，专看罚额
theorem animal :
  let penalty := fun (secure covered cage : Bool) (dollars : Nat) =>
    !(secure && (covered || cage)) && decide (5 ≤ dollars ∧ dollars ≤ 20)
  penalty true true false 5 = false ∧ penalty false true true 5 = true ∧
  penalty true false false 20 = true ∧ penalty false false false 21 = false := by decide

--@ 27748 27749 27751 | 县桥限速规则千元造价门槛与镇桥骑马步行五百门槛不同，法人桥骑马规则未设这两门槛 | 固定本县建设且非州管，镇内，法人项按另一已成立法人桥，金额为造价，输出各项条文可定罚款最高额
theorem horseBridge :
  let cap := fun (cost : Nat) =>
    ((if 1000 ≤ cost then 2 else 0 : Nat),(if 500 ≤ cost then 1 else 0 : Nat),(2 : Nat))
  cap 499 = (0,0,2) ∧ cap 500 = (0,1,2) ∧ cap 1000 = (2,1,2) := by decide

--@ 27752 27753 27754 | 州有桥旅行规章须州长会同议事会，罚款另受两端白底黑字告示限制，桥端所在镇地院有管辖 | c.85 §23规章，属§24和25之前置组内，无需判20节范围，管辖只算明授权不推专属
theorem bridgeNotice :
  let result := fun (approved start finish terminal : Bool) =>
    (if approved && start && finish then 50 else 0, terminal)
  result true true false true = (0,true) ∧ result false true true true = (0,true) ∧
  result true true true false = (50,false) := by decide

--@ 27755 27756 | 公费桥开合通航规章须不冲突且获局批，生效后须配专人及就近张贴 | 主管机关已定，罚额不超50，不以未张贴直接推出规章无效
theorem drawTender :
  let fault := fun (consistent approved tender posted : Bool) =>
    let valid := consistent && approved
    (valid,valid && !tender,valid && !posted)
  fault true true false true = (true,true,false) ∧ fault true true true false = (true,false,true) ∧
  fault true false false false = (false,false,false) := by decide

--@ 27757 27758 | 疏忽致桥损船主侵权与碍航移船可以分别成立，违例不必故意才可能致损，规则违例移船路径则须故意 | 已生效规章，损害输入含因果，排不听桥员命令或擅系，移船费用另追
theorem vessel :
  let paths := fun (harm negligent breach obstructs wilful : Bool) =>
    (harm && (negligent || breach),obstructs || (breach && wilful))
  paths true false true false false = (true,false) ∧
  paths false false false true false = (false,true) ∧
  paths true true true false true = (true,true) := by decide

--@ 27765 27766 | 三轴不超20吨免本项总重许可，其他充气轮胎超15吨需申请；超过登记重量或额定值任一不得批 | 州路总重吨，排90章19A及其他重量、压强、季节限制，第二项只查触发本项申请后的拒绝理由
theorem permitWeight :
  let limits := fun (three pneumatic : Bool) (weight registered rating : Nat) =>
    let need := decide (weight > (if pneumatic then 15 else 14)) && !(three && decide (weight ≤ 20))
    (need,need && decide (min registered rating < weight))
  limits true false 20 19 19 = (false,false) ∧
  limits false true 15 16 16 = (false,false) ∧
  limits false true 16 16 15 = (true,true) ∧ limits true true 21 20 22 = (true,true) ∧
  limits false false 15 15 15 = (true,false) := by decide

--@ 27768 27769 | 超限规则违背罚款百元封顶，道路归属定受款者，不能据此改变公共主体对损害的责任 | 仅看30至32条，称应付额先假设独立权源已定，受损公路分州与镇
theorem roadDamage :
  let money := fun (state : Bool) (fine established : Nat) =>
    (decide (fine ≤ 100),if state then fine else 0,established)
  money true 100 450 = (true,100,450) ∧ money false 80 460 = (true,0,460) ∧
  money false 101 460 = (false,0,460) := by decide

--@ 27770 27771 | 旧桥两头限载牌至少百尺、五十尺可读；驾驶特别许可排罚不自动抹除所有人超重损害责任 | 1960年6月1日以前普通公路桥，已载明限额而非1975补牌，检验较小距离及可读度，另看牌有效时
theorem postedLoad :
  let results := fun (offset readable load limit : Nat) (permit : Bool) =>
    (decide (100 ≤ offset ∧ 50 ≤ readable),decide (limit < load),decide (limit < load) && !permit)
  results 100 50 11 10 true = (true,true,false) ∧ results 100 50 11 10 false = (true,true,true) ∧
  results 99 55 10 10 false = (false,false,false) := by decide

--@ 27772 | 易漏撒砂石需防逃漏与危险时完全覆盖，牵引撒砂另排除 | 固定道路机动车，未涉清洁养护
theorem escaped :
  let barred := fun (traction secured hazard covered : Bool) =>
    !traction && (!secured || (hazard && !covered))
  barred false true true false = true ∧ barred false false false true = true ∧
  barred true false false false = false ∧ barred false true false false = false := by decide

--@ 27773 | 有偿承运合同在2012年7月1日起订续改延，转嫁受保人自己过失或故意的条款无效，联运设备排除 | 日期为最近相关行为，限于该条的无效事由
theorem carriers :
  let voided := fun (date : Nat) (intermodal negligent intentional : Bool) =>
    decide (20120701 ≤ date) && !intermodal && (negligent || intentional)
  voided 20120630 false true true = false ∧ voided 20120701 false true false = true ∧
  voided 20120701 false false true = true ∧ voided 20130101 true true true = false := by decide

-- Code true denotes party B, false denotes party A.
def clerkGivesB (wasA changesToB accepted : Bool) : Bool := !wasA || (changesToB && accepted)
def underText (wasA changesToB atTwenty : Bool) (lead : Nat) :=
  clerkGivesB wasA changesToB (decide (20 < lead) || (atTwenty && decide (lead=20)))
def underGuidance (wasA changesToB : Bool) (lead : Nat) :=
  clerkGivesB wasA changesToB (decide (10 ≤ lead))

--@ 26172 26171 | 既有两党登记人按期请求乙党缺席票，两套改籍时钟给不同票当且仅当甲党人确实申请转乙且落入十至十九日或取严格读法的第二十日 | 乙籍无反向变更，排市镇党、误登证明、非政党标志、提前投票和已发票，日中送达，第20日两读为参数
theorem changedBallot (wasA changesToB atTwenty : Bool) (lead : Nat) :
    (underText wasA changesToB atTwenty lead ≠ underGuidance wasA changesToB lead) ↔
    wasA = true ∧ changesToB = true ∧
      ((10 ≤ lead ∧ lead < 20) ∨ (lead = 20 ∧ atTwenty = false)) := by
  unfold underText underGuidance clerkGivesB
  rw [Ne, Bool.eq_iff_iff]
  cases wasA <;> cases changesToB <;> cases atTwenty <;> simp <;> omega

--@ 26157 26172 26171 | 2026特别法将州初选提前，错误复用§28第七个周二会在同一改党事实下掩盖两种时钟差异 | 11月3日倒数第七周二9月15日，特别法改为9月1日；8月17日中午已登记甲变乙后请求乙缺席票
theorem electionCalendar :
    let projection := fun (septemberDay : Nat) =>
      let lead := (31-17)+septemberDay
      (underText true true false lead,underGuidance true true lead)
    projection 15 = (true,true) ∧ projection 1 = (false,true) := by decide

-- G.L. c.84.
--@ 27695 27698 27697 | 镇内非州路受县资改良后镇仍须养护，安全工程报销与冬季合作均不当然新增州赔偿责任 | 固定普通须镇修路，已具拨款和书面请求，输出报销、县资改良后可继续援助、选定且有本地作业可补充、镇未履除雪义务
theorem winterAid :
  let allocation := fun (approved countyAided chosen localEffort : Bool) =>
    (approved,countyAided,chosen && localEffort,!localEffort)
  allocation true true true true = (true,true,true,false) ∧
  allocation false true true false = (false,true,false,true) ∧
  allocation true false false true = (true,false,false,false) := by decide

--@ 27707 27717 27718 | 同县两镇负担桥而争执，经申请通知听证可定令，违令县须接手，费用通知满六十日仍未付另经听证方可发令追偿 | 县已行使可选权，逾期未依令完成且县已垫付并有效通知，时钟从通知计，利率仅测年百分数上限
theorem jointBridge :
  let steps := fun (hearing breach second : Bool) (elapsed rate : Nat) =>
    let finish := hearing && breach
    (hearing,finish,finish && second && decide (60 < elapsed ∧ rate ≤ 10))
  steps true true true 60 10 = (true,true,false) ∧
  steps true true true 61 10 = (true,true,true) ∧
  steps true true false 61 9 = (true,true,false) ∧ steps false false false 0 0 = (false,false,false) := by decide

--@ 27720 27722 27710 | 邻镇代除雪不自动改变人员归属，铲或压实以适于通行为准，镇怠于履行可受法院罚 | 邻接镇已接受并授权有效协议，固定积雪需处理，若不合格镇确有怠忽，人员属实际工作镇
theorem snowWork :
  let checks := fun (neighbor remove tread safe : Bool) =>
    (neighbor, (remove || tread) && safe,!((remove || tread) && safe))
  checks true false true true = (true,true,false) ∧
  checks true true false false = (true,false,true) ∧
  checks false false false false = (false,false,true) := by decide

--@ 27721 | 铺油后三小时安全覆盖、半幅先行安全、可用替代路线是独立合规路径 | 无其他材料或替代方式，半幅比例按百分数，绕行已确认便捷安全
theorem tar :
  let pass := fun (minutes firstPct : Nat) (firstSafe detour : Bool) =>
    decide (minutes ≤ 180) || (decide (firstPct ≤ 50) && firstSafe) || detour
  pass 181 50 true false = true ∧ pass 181 51 true false = false ∧
  pass 181 80 false true = true ∧ pass 180 100 false false = true := by decide

--@ 27723 27724 | 修路令常规公交停驶需提前48小时通知，移除防疫路障还需卫生委员会命令 | 同一施工，路线为MBTA定线，路障防危险疾病，不从通知推移除授权
theorem roadWorks :
  let errors := fun (interrupts : Bool) (hours : Nat) (ordered : Bool) =>
    (interrupts && decide (hours < 48),!ordered)
  errors true 48 false = (false,true) ∧ errors true 47 true = (true,false) ∧
  errors false 4 true = (false,false) := by decide

--@ 27725 27696 | 道路水流改线影响房屋或营业可投诉现场查看后变更，毗邻业主另依修路行为财损求偿 | 固定水流改线为修路，投诉已提，主体皆毗邻所有人，第二项仅第79章救济路径
theorem runoff :
  let relief := fun (building business view damage : Bool) =>
    ((building || business) && view,damage)
  relief false true true false = (true,false) ∧ relief true false false true = (false,true) ∧
  relief true false true true = (true,true) := by decide

--@ 27699 27700 27701 | 私道合法占用所有人四名三人书请七日公告后，可分担修费；欠缴与代收未交两种契约利息分离 | 会已依法表决且有权催告，两类违约各取本金百元，不计其他救济
theorem privateWay :
  let meeting := fun (owners requests days : Nat) =>
    decide (4 ≤ owners ∧ 3 ≤ requests ∧ 7 ≤ days)
  let debt := fun (amount : Nat) => (amount+10*amount/100,amount+20*amount/100)
  meeting 4 3 7 = true ∧ meeting 3 3 7 = false ∧ meeting 4 3 6 = false ∧
  debt 100 = (110,120) ∧ debt 250 = (275,300) := by decide

--@ 27702 27704 | 缺陷实际或应知可分支，车辆含载重超六吨排诉，单因冰雪且本来适行另有免责 | 法定修路县市镇，避施工与私人责任，损害单因符合，合理可防，通知起诉均合规，输出本节门槛不推赔偿
theorem defects :
  let possible := fun (actual constructive snow otherwiseSafe : Bool) (tons : Nat) =>
    (actual || constructive) && !(snow && otherwiseSafe) && decide (tons ≤ 6)
  possible false true false false 6 = true ∧ possible true false false false 7 = false ∧
  possible true true true true 6 = false ∧ possible false false false false 2 = false := by decide

--@ 27702 | 州估值千分之二与五千上限，前者在估值至少二百五十万时才不进一步削减五千 | 赔偿损失足额，固定县市镇，精确按美元可比不取整
theorem valuation (value : Nat) :
    (∀ proposed : Nat, proposed ≤ 5000 → 500 * proposed ≤ value) ↔ 2500000 ≤ value := by
  constructor
  · intro h
    exact h 5000 (by decide)
  · intro h proposed hp
    omega

--@ 27703 | 跨距超过五十英尺的桥，未经同意超过二十匹或车外载物超4500磅致桥伤，维修方责任排除 | 仅看第16节，马匹与机动车载重可各为零，损害因果已固定
theorem bridgeHarm :
  let shield := fun (span horses pounds : Nat) (consent : Bool) =>
    !consent && decide (50 < span ∧ (20 < horses ∨ 4500 < pounds))
  shield 50 21 0 false = false ∧ shield 51 21 0 false = true ∧ shield 51 0 4501 false = true ∧
  shield 51 0 4501 true = false ∧ shield 51 20 4500 false = false := by decide

--@ 27705 27706 | 受伤后通知三十日，障碍使无法通知则自解除起算，但侵权起诉三年另计 | 法定市镇义务人，书签全项、送达正确且未赔，非死亡，受伤日2023年4月15日，时效无另外中止，按周年整日
theorem disabilityNotice :
  let checks := fun (incapacitated : Bool) (injuryElapsed recoveredElapsed filingDate : Nat) =>
    (decide ((if incapacitated then recoveredElapsed else injuryElapsed) ≤ 30),decide (filingDate ≤ 20260415))
  checks true 65 30 20260416 = (true,false) ∧ checks true 66 31 20260414 = (false,true) ∧
  checks false 31 0 20250415 = (false,true) := by decide

--@ 27705 27708 | 无误导的误写获保留，遗漏另适用五日书催与五日补正回溯，两种地址都无则无需催 | 及时合格主体请求损害，首项不准确确无误导意图或事实，遗漏是不同待比较情形，补件完整且催告合格
theorem correction :
  let canObject := fun (address : Bool) (ask fixDays : Nat) =>
    (!address || (decide (ask ≤ 5) && decide (5 < fixDays)))
  let inaccurate := fun (intent misled : Bool) => !intent && !misled
  inaccurate false false = true ∧ inaccurate false true = false ∧
  canObject true 5 5 = false ∧ canObject true 5 6 = true ∧
  canObject true 6 6 = false ∧ canObject false 9 9 = true := by decide

--@ 27709 27705 | 天气冰雪致私人处所缺陷可用显著张贴及交占有人组合路径，未通知抗辩还须证明不利 | 固定有占有人，天气积雪，原告未走其他送达，签名内容合规，排不可抗力或死亡，非通常公共道路
theorem icyPremises :
  let defense := fun (posted delivered prejudice : Bool) (days : Nat) =>
    prejudice && !(posted && delivered && decide (days ≤ 30))
  defense true true true 30 = false ∧ defense true false true 30 = true ∧
  defense true true false 31 = false ∧ defense true true true 31 = true := by decide

--@ 27711 27712 27713 | 开放未正式设路者原则不让镇负担，安全要求下既不封也不警示有例外，六年内维修另禁否认位置 | 无正式设立，已具公共奉献，其余诉讼要件另足，历史维修只测举证抗辩，取五或七年
theorem caution :
  let tests := fun (closed warned : Bool) (years : Nat) =>
    (!(closed || warned),decide (years < 6))
  tests false false 7 = (true,false) ∧ tests false true 5 = (false,true) ∧
  tests true false 7 = (false,false) ∧ tests false false 5 = (true,true) := by decide

--@ 27714 | 市内建筑与路间供公众使用部分经合理通知，既不修也不实质隔断可代修 | 主管认定必要，限要求确及这两种替代措施
theorem frontage :
  let power := fun (notice repair guard : Bool) => notice && !repair && !guard
  power true false true = false ∧ power true true false = false ∧
  power true false false = true ∧ power false false false = false := by decide

--@ 27715 27716 | 边路开挖五十尺内五尺护栏义务与因缺栏致谨慎旅客受伤的控制人侵权责任不互推 | 业主亦控制人，未回填，距离49或51，危险缺栏因果另认定而非由高度决定
theorem trench :
  let claims := fun (distance height : Nat) (causalHarm : Bool) =>
    (decide (distance < 50 ∧ height < 5),causalHarm)
  claims 49 4 false = (true,false) ∧ claims 51 4 true = (false,true) ∧
  claims 49 5 false = (false,false) := by decide

-- G.L. c.6.
--@ 20814 | 五个任命席最多同党三人，若仅两党则两党各二或三；居民与社区业主两条件不得遗漏 | 不计两个当然席，业主与居民由候选证据分别证明，不推二者必为不同人
theorem mobileCommission (left right : Nat) (resident owner : Bool) (total : left + right = 5) :
    (left ≤ 3 ∧ right ≤ 3 ∧ resident = true ∧ owner = true) ↔
    ((left = 2 ∨ left = 3) ∧ resident = true ∧ owner = true) := by
  constructor
  · rintro ⟨h1,h2,h3,h4⟩
    exact ⟨by omega,h3,h4⟩
  · rintro ⟨h,h3,h4⟩
    exact ⟨by omega,by omega,h3,h4⟩

--@ 20814 | 固定已有三人两甲一乙且居住和业主门槛已足，余两席各人可取任一党籍，唯双甲被同党上限排除 | 比较逐席资格和联合组成，两个布尔分别为末两席是否甲，候选人池两党各有两位不同合资格人
theorem lastTwo (a b : Bool) :
  let fits := fun (x y : Bool) =>
    let left : Nat := 2 + x.toNat + y.toNat
    left ≤ 3 ∧ 5 - left ≤ 3
  (∃ y, fits a y) ∧ (∃ x, fits x b) ∧ (¬ fits a b ↔ a = true ∧ b = true) := by
  cases a <;> cases b <;> decide

--@ 20818 | 列入零售标价规则仍须排除另须单位印价及明标且恰一或二整数单位，单位和总售价均应公示 | 已听证拟列必需包装品，数量按十分之一单位，测试规则制定边界和义务缺漏，非认定实际目录
theorem package :
  let violation := fun (amount : Nat) (individual marked unit total : Bool) =>
    !individual && !(marked && decide (amount=10 ∨ amount=20)) && !(unit && total)
  violation 10 false true false true = false ∧ violation 20 false false false true = true ∧
  violation 15 false true true false = true ∧ violation 15 true false false false = false ∧
  violation 15 false true true true = false := by decide

--@ 20840 20841 | 三任命委员同党不得超两人，任命委员日或部分日服务累计封顶；可行时联合后勤建议另作义务 | 其余法定角色与代表已足，日数含部分日，固定新协调项目须审查
theorem welfare :
  let duties := fun (maxParty days : Nat) (feasible : Bool) =>
    (decide (maxParty ≤ 2),min (days*50) 5000,feasible)
  duties 2 99 true = (true,4950,true) ∧ duties 3 100 false = (false,5000,false) ∧
  duties 2 101 false = (true,5000,false) := by decide

--@ 20842 20843 | 总顾问团如设为三十无薪且年会，地区顾问团沿用类别而人数是上限 | 只比较编制和类别，给定成员来自相同列举类别，地区未必逐类设一名
theorem regionalAdvisors :
  let size := fun (count annual : Nat) (categories : Bool) =>
    (decide (count=30 ∧ 1 ≤ annual) && categories,decide (count ≤ 30) && categories)
  size 29 1 true = (false,true) ∧ size 30 0 true = (false,true) ∧ size 30 1 true = (true,true) ∧
  size 31 1 true = (false,false) ∧ size 30 1 false = (false,false) := by decide

--@ 20948 | 教育通讯委员会首批任期须四、五、五分配，仅总数十四不足 | 固定首任，代表资格另具
theorem stagger :
  let initial := fun (one two three : Nat) =>
    (decide (one+two+three=14),decide (one=4 ∧ two=5 ∧ three=5))
  initial 5 4 5 = (true,false) ∧ initial 4 5 5 = (true,true) ∧ initial 4 5 4 = (false,false) := by decide

--@ 20947 | 文化交流委员会文义三项身份条件合取且补任限余期 | 固定七席之一空缺，七年期已过五年，国籍、血统、州内居住为文本要件，不裁断合宪性
theorem exchange :
  let remaining := fun (citizen ancestry resident : Bool) (elapsed : Nat) =>
    if citizen && ancestry && resident then 7 - elapsed else 0
  remaining true true true 5 = 2 ∧ remaining true false true 5 = 0 ∧
  remaining true true false 5 = 0 ∧ remaining false true true 5 = 0 := by decide

--@ 21223 | 勇气奖以不顾自身安危勇救他人为条件，未救成功本身不排，公民及非常勇气均独立 | §214文义候选筛查，假定无其他条件，非自动获奖，法定年颁日9月11
theorem bravery :
  let eligible := fun (citizen courage effort _success : Bool) (mmdd : Nat) =>
    (citizen && courage && effort,decide (mmdd=911))
  eligible true true true false 911 = (true,true) ∧ eligible true true true true 912 = (true,false) ∧
  eligible false true true true 911 = (false,true) ∧ eligible true true false false 911 = (false,true) := by decide

--@ 21118 21211 | 消防服务委员会四位局长须自八人名单且代表四类，消防安全委员会电线检查席另需执照和十年经验 | 只核特定席位，名单含义为四名均出自指定协会有效名单，四类按分别代表计
theorem firePanels :
  let conditions := fun (fromList licensed : Bool) (types years : Nat) =>
    (fromList && decide (types=4),licensed && decide (10 ≤ years))
  conditions true true 3 10 = (false,true) ∧ conditions true true 4 9 = (true,false) ∧
  conditions true false 4 12 = (true,false) ∧ conditions false true 4 10 = (false,true) := by decide

--@ 21211 21212 | 九名安全委员兼喷淋上诉委员，五人听证组构成全板多数且其中多数已达三票，附加票数门槛冗余 | 固定三当然六任命全员，无替补缺额，五人全部听证，判断支持上诉票
theorem sprinklers (yes : Nat) :
    (2*5 > 3+6) ∧ ((2*yes > 5 ∧ 3 ≤ yes) ↔ 3 ≤ yes) := by omega

--@ 21212 | 喷淋上诉送达后45日、提交后30日听证、至少提前10日通知、听证后30日决定，紧迫危险证据只影响停止 | 固定148章26G有受害人资格及表费齐备，未约延期，消防主管举证，后项仅在及时上诉下测试
theorem fireTimeline :
  let stages := fun (file hearing notice decision : Nat) (peril : Bool) =>
    let timely := decide (file ≤ 45)
    (timely,timely && !peril,timely && decide (hearing ≤ 30 ∧ 10 ≤ notice ∧ decision ≤ 30))
  stages 45 30 10 30 true = (true,false,true) ∧ stages 45 31 10 30 false = (true,true,false) ∧
  stages 46 20 12 29 false = (false,false,false) ∧ stages 44 25 9 30 false = (true,true,false) := by decide

--@ 21178 21181 | 水下考古委员会任主任以全体多数和训练经验为条件，沉船有历史价值另须无人认领百年或值五千 | 六当然加三任命满员，州内水域，沉船路径不含附属物，未判断联邦优先
theorem archaeology :
  let tests := fun (votes years value : Nat) (qualified historic : Bool) =>
    (qualified && decide (2*votes>6+3),historic && decide (years≥100 ∨ value≥5000))
  tests 4 100 4000 true true = (false,true) ∧ tests 5 99 5000 true true = (true,true) ∧
  tests 5 99 4999 true true = (true,false) ∧ tests 6 200 6000 false false = (false,false) := by decide

--@ 21182 21183 | 营养委员会须有专长医师及营养师等九任命席，年报须三处送达而立法建议可选 | 仅看指定两席及向州长、委员和议会报告，其他成员齐备
theorem nutrition :
  let checks := fun (physician diet governor heads legislature _bills : Bool) =>
    (physician && diet,governor && heads && legislature)
  checks true false true true true false = (false,true) ∧
  checks true true true false true true = (true,false) ∧
  checks true true true true true false = (true,true) := by decide

--@ 21188 | 汽车保险成本委员会年报最迟11月1日须载实现的成本因素降幅及认定必要的建议 | 送参议院书记，必要性由委员会定
theorem costs :
  let complete := fun (day : Nat) (reductions necessary recommendations : Bool) =>
    decide (day ≤ 1101) && reductions && (!necessary || recommendations)
  complete 1101 true false false = true ∧ complete 1102 true true true = false ∧
  complete 1101 true true false = false ∧ complete 1031 false false true = false := by decide

--@ 21190 | 法证监督主席不投票，季度最小报告需逐机构且逐人服务量，只有合计不够 | 十三位任命席齐备，十四为错误计票对照，报告其他各项含县别均齐
theorem lab :
  let review := fun (erroneousChairVote facility employee : Bool) =>
    (13 + (if erroneousChairVote then 1 else 0),facility && employee)
  review false true false = (13,false) ∧ review false true true = (13,true) ∧
  review true false true = (14,false) := by decide

--@ 21197 | 教育提名委员会名单须至少为缺位两倍，不能考虑在任委员，候选人受保护特征变化保持评价 | 非校友席且能力品行等不变，特征输入仅种族、宗教、性别、年龄、族裔、性取向及党派，不推任何具体人应被任命
theorem nominees (vacancies names : Nat) (member willing qualified : Bool) (first second : Nat) :
  let rule := fun (_traits : Nat) => (decide (2*vacancies ≤ names),!member && willing && qualified)
  rule first = rule second ∧
  ((rule first).2 = true ↔ member = false ∧ willing = true ∧ qualified = true) ∧
  ((rule first).1 = false ↔ names < 2*vacancies) := by
  simp [and_assoc]

--@ 21197 | 代表人数与同意票是独立门槛，候选遇州长拒绝触发另提名单 | 仅考普通空缺，交合格名单后州长拒绝，任用另由州长
theorem councilVote :
  let duties := fun (seats votes : Nat) (refused : Bool) =>
    (decide (12 ≤ seats ∧ seats ≤ 15 ∧ seats < 2*votes),refused)
  duties 12 6 false = (false,false) ∧ duties 15 8 true = (true,true) ∧
  duties 16 9 false = (false,false) := by decide

--@ 21210 | 州议会艺术作品送案三十日内报告州长，最终批准发生在作品抵达，尚未抵达不延后已到报告期 | 仅州议会大厦艺术作品，计划已提交
theorem art :
  let stages := fun (elapsed : Nat) (arrived sent : Bool) =>
    (decide (30 < elapsed) && !sent,arrived)
  stages 31 false false = (true,false) ∧ stages 30 true true = (false,true) ∧
  stages 31 true false = (true,true) := by decide

--@ 21251 21252 | 两所州营退伍军人院各五理事当然入会，十九席满员时十人出席六票可通过，九人全赞成不够 | 末例另假设三院看阈值，固定各职无兼任且全组合法，主任、国民警卫、州长四任命与卫生三任命均在，按出席人数过半，非全员多数
theorem veterans :
  let pass := fun (homes present yes : Nat) =>
    let size := 1+1+4+3+5*homes
    decide (size < 2*present ∧ present < 2*yes)
  pass 2 10 6 = true ∧ pass 2 9 9 = false ∧ pass 2 10 5 = false ∧
  pass 3 10 6 = false := by decide

-- G.L. c.6A.
--@ 21303 21304 21306 | 退伍军人事务厅长本人任用须退伍身份，全体州营院舍管理职责缺席由副职履行 | 州长任用，全职条件另足，院舍正在州营，副职已合法任命，代行不等于继任
theorem homeAdministration :
  let office := fun (veteran absent stateHome : Bool) =>
    (veteran, veteran && !absent && stateHome,veteran && absent && stateHome)
  office true false true = (true,true,false) ∧ office true true true = (true,false,true) ∧
  office false true true = (false,false,false) ∧ office true false false = (true,false,false) := by decide

--@ 21305 21303 | 为处理军役对美索赔必要访华盛顿旅费有专门依据，其他必要支出授权仍看年度拨款 | 身份固定本州公民，索赔类型仅比较军役与非军役，限此代理权限和访问开支
theorem visits :
  let paths := fun (military necessary funds : Bool) =>
    (military,military && necessary,military && necessary && funds)
  paths true true false = (true,true,false) ∧ paths true false true = (true,false,false) ∧
  paths false true true = (false,false,false) ∧ paths true true true = (true,true,true) := by decide

def collection (date : Nat) (collect covered : Bool) := decide (20260101 ≤ date) && collect && covered

--@ 21307 | 2026年元旦起族裔数据分类须容许多选、自填或汇总，代填须本人指示或法定要求 | 法定机构收集州民种族或族裔，未获豁免，前三项为同一表的选项，第二输出为无权代填
theorem formDate :
  let errors := fun (date : Nat) (multi write aggregate directed required : Bool) =>
    let applies := collection date true true
    (applies && !(multi && write && aggregate),applies && !(directed || required))
  errors 20251231 false false false false false = (false,false) ∧
  errors 20260101 true false true true false = (true,false) ∧
  errors 20260101 true true true false false = (false,true) ∧
  errors 20260102 true true true false true = (false,false) := by decide

--@ 21307 21316 | 非公民符合其余条件且联邦容许、已拨款时，拒绝填写族裔信息不改变州给付权限 | 2026年起，固定无豁免州机关，§411(c)福利，不以不给数据增设资格条件，授权非给付请求权，不预判联邦法
theorem nonparticipation (federal funded other declines citizen : Bool) :
  let available := fun (_declines _citizen : Bool) => federal && funded && other
  available declines citizen = available (!declines) (!citizen) ∧
    (available declines citizen = true ↔ federal = true ∧ funded = true ∧ other = true) := by
  simp [and_assoc]

--@ 21307 21333 | 青少年等候门户含族裔字段但门户不公开，非公开与§109另作剔除个人识别信息的发布不可混同 | 2026年起主体及收集适用，首项限独立去识别数据且其他法允许，第二项为门户本身，第三项为申请部分豁免理由，非已获准
theorem separatePortal :
  let gates := fun (direct combination contact conflict burden impossible : Bool) =>
    (!(direct || combination || contact),false,conflict || burden || impossible)
  gates false false false false false false = (true,false,false) ∧
  gates false true false false true false = (false,false,true) ∧
  gates false false true false false false = (false,false,false) ∧
  gates true false false false false true = (false,false,true) := by decide

--@ 21313 21332 | 健康公平办公室年度消差计划与咨询理事会七月一日报告各自履行，双方共同主席或其一加九人触发另会 | 16AA仅取2018年第154章第7节来源块，16O另有定期会，不把特殊请求当唯一开会条件
theorem disparity :
  let obligations := fun (plan both one : Bool) (others report : Nat) =>
    (!plan,decide (701 < report),both || (one && decide (9 ≤ others)))
  obligations true true false 0 701 = (false,false,true) ∧
  obligations false false true 8 702 = (true,true,false) ∧
  obligations true false true 9 630 = (false,false,true) := by decide

--@ 21314 21330 | 118E服务交付政策实施前先请审查，满65仅非急性照护被排除；支付委员会政策计划另提前90日送达 | 固定卫生厅内部机构及相关服务可报，支付政策为另项适用，急性按厅长定义，仅看期限不代替批准
theorem payment :
  let tests := fun (age lead : Nat) (acute : Bool) =>
    (decide (age < 65) || acute,decide (90 ≤ lead))
  tests 64 89 false = (true,false) ∧ tests 65 90 false = (false,true) ∧
  tests 65 89 true = (true,false) ∧ tests 66 91 true = (true,true) := by decide

--@ 21315 21321 | 17岁有症状者不属于年满18远程会诊分支，988热线独立须24小时七天，五天会诊不可替代 | 已有拨款，固定向合格医护提供物质使用障碍支持，热线已指定至少一处，天数和每日小时为实际最低
theorem consultation :
  let failures := fun (age days perDay weekly : Nat) =>
    (decide (17 < age ∧ days < 5),decide (perDay < 24 ∨ weekly < 7))
  failures 17 4 24 6 = (false,true) ∧ failures 18 4 24 7 = (true,false) ∧
  failures 18 5 23 7 = (false,true) ∧ failures 18 5 24 7 = (false,false) := by decide

--@ 21317 | 向监察员善意投诉或供料受到反报复保护，明列民事至三倍损害条款主体更窄 | 住户或雇员确遭因果报复，长期照护设施或辅助生活住所对比其他实体，只算明列民事上界，另有费用
theorem retaliation :
  let remedies := fun (facility complaint information : Bool) (loss : Nat) =>
    let protectedAct := complaint || information
    (protectedAct,if protectedAct && facility then 3*loss else 0)
  remedies true true false 100 = (true,300) ∧ remedies true false true 50 = (true,150) ∧
  remedies false false true 50 = (true,0) ∧ remedies true false false 50 = (false,0) := by decide

--@ 21318 21334 | 管理照护咨询委员会七任命席包括残障及慢性病组织代表，儿童行为健康会议若按细则闭门也不得作决定 | 两独立咨询机关并列，首项仅核七席及该代表，后两项仅核细则授权及闭门仍表决这一违规
theorem sessionLimits :
  let gates := fun (seats : Nat) (rep rules voting : Bool) =>
    (decide (seats=7) && rep,rules,rules && voting)
  gates 7 true true true = (true,true,true) ∧ gates 7 false true false = (false,true,false) ∧
  gates 6 true false false = (false,false,false) := by decide

--@ 21319 21321 21343 | 卫生类三个年报各有时点，3月初热线相关委员会、7月初行为健康办公室、年底肺高压专组 | 前两报当年交件日MMDD，末项允许次年以加10000计，受件全，第二项另含官网张贴；迟交分别看
theorem annualReports :
  let checks := fun (crisis promotion pressure : Nat) (online : Bool) =>
    (decide (crisis ≤ 301),decide (promotion ≤ 701) && online,decide (pressure ≤ 1231))
  checks 302 701 1231 true = (false,true,true) ∧
  checks 301 701 1231 false = (true,false,true) ∧
  checks 301 702 10101 true = (true,false,false) := by decide

--@ 21322 | 长期承担照护才属家庭，非亲属专业服务者排除，弹性援助另受拨款和部门权限条件 | 固定残障或慢性病，父母亲属或监护人，非亲属专业人员可为监护人，示例为辅助技术
theorem familyHelp :
  let conditions := fun (ongoing excluded funds authority : Bool) =>
    let family := ongoing && !excluded
    (family,family && funds && authority)
  conditions true false true true = (true,true) ∧ conditions true true true true = (false,false) ∧
  conditions true false false true = (true,false) ∧ conditions true false true false = (true,false) := by decide

--@ 21323 21336 | 学区项目有拨款时应含线上现场远程，儿童购买协调指南的心理健康及教育机关咨询另查 | 固定分别设计实施儿童服务指南和相似教育指南，教育端须早教与中小学两位，未推个体治疗
theorem schoolSupport :
  let gates := fun (funded web inPerson remote mental early elementary : Bool) =>
    (funded && !(web && inPerson && remote),mental,early && elementary)
  gates true true false true true false true = (true,true,false) ∧
  gates false false false false false true true = (false,false,true) ∧
  gates true true true true false true false = (false,false,false) := by decide

--@ 21326 | 围产项目亦及十二个月内承担养育的收养或寄养父母和失孕者，不能只选怀孕或分娩 | 固定符合实体、已拨款，仅看服务对象定义，月数取明确11或13，失孕为列举原因
theorem perinatal :
  let target := fun (pregnant : Bool) (birth custody loss : Nat) =>
    pregnant || decide (birth < 12 ∨ custody < 12 ∨ loss < 12)
  target false 13 11 13 = true ∧ target false 13 13 11 = true ∧
  target false 13 13 13 = false ∧ target true 13 13 13 = true := by decide

def youngPortal (age hours : Nat) := decide (age ≤ 22 ∧ 12 ≤ hours)
def selfReferral (age : Nat) := decide (16 ≤ age ∧ age < 22)

--@ 21333 21335 | 只取等候入院门户与本人转介，双过须16至21且等满12小时；22岁等满后仅前者 | 全部评估、医学稳定及治疗需要完成后起计，排另两入库项，跨机关未决急需协作、复杂需要和可能资格均已具，本人外仍可能有转介人
theorem differentAges (age hours : Nat) :
    (youngPortal age hours = true ∧ selfReferral age = true ↔ 16 ≤ age ∧ age ≤ 21 ∧ 12 ≤ hours) ∧
    (youngPortal age hours = true ∧ selfReferral age = false ↔
       12 ≤ hours ∧ (age < 16 ∨ age = 22)) := by
  simp [youngPortal,selfReferral]
  omega

--@ 21333 21335 | 若人为把年龄上限都改为未满22则门户恰漏满22且已等12小时，转介门槛无变化 | 仅行为健康这两个分支，比较假想错误归一化，不推出法定矛盾
theorem strictMistake (age hours : Nat) :
    (youngPortal age hours ≠ decide (age < 22 ∧ 12 ≤ hours) ↔ age = 22 ∧ 12 ≤ hours) ∧
    (selfReferral age = decide (16 ≤ age ∧ age < 22)) := by
  constructor
  · rw [Ne,Bool.eq_iff_iff]
    simp [youngPortal]
    omega
  · rfl

--@ 21335 | 居家等待达五日，开会及审结上限从5与30工作日缩至1与5，缩组仍须儿童倡导代表 | 合格转介，居家等待评估服务或适当安置，审结从收齐审阅必要资料同日算，例中等于转介日
theorem teamDeadlines :
  let ok := fun (waitDays convene complete : Nat) (advocate : Bool) =>
    let fast := decide (5 ≤ waitDays)
    (advocate && decide (convene ≤ if fast then 1 else 5),decide (complete ≤ if fast then 5 else 30))
  ok 4 5 30 true = (true,true) ∧ ok 5 2 6 true = (false,false) ∧
  ok 5 1 5 true = (true,true) ∧ ok 6 1 5 false = (false,true) := by decide

--@ 21338 | 惯常旷课有校内程序应先转，开除后不因社区服务成败免教育途径 | 学校准备转社区或家庭资源中心，教育须通往复学或文凭，特殊教育保护保留
theorem truancy :
  let duties := fun (program expelled _communityWorked : Bool) => (program,expelled)
  duties true true true = (true,true) ∧ duties false true false = (false,true) ∧
  duties true false true = (true,false) := by decide

--@ 21340 21341 | 临宿同伴处最多30日按排除路径视无固定居所，至24岁可属无陪伴青年，合同拨款和第三方报销任选，团聚须最佳利益 | 无父母监护照管，无永久或租赁提议，超过30日另假定持续安全满足一般定义，排拘押，给付非自动
theorem youth :
  let obligations := fun (age stay : Nat) (detained budget payer best : Bool) =>
    let target := decide (age ≤ 24 ∧ stay ≤ 30) && !detained
    (target,target && (budget || payer),target && (budget || payer) && best)
  obligations 24 30 false false true true = (true,true,true) ∧
  obligations 24 31 false true true true = (false,false,false) ∧
  obligations 25 10 false true true true = (false,false,false) ∧
  obligations 20 20 true true false true = (false,false,false) ∧
  obligations 17 24 false true false false = (true,true,false) := by decide

-- G.L. c.81.
--@ 27538 27551 27565 | 地方道路机关可获免费咨询、被要求须交信息；申请借州有机械另限至12000人镇 | 合格镇道路委员，三个路径分别提出，机械限镇内筑修，费用镇付
theorem highwayServices :
  let responses := fun (consult asked machines : Bool) (people : Nat) =>
    (consult,asked,machines && decide (people ≤ 12000))
  responses true false true 12000 = (true,false,true) ∧
  responses false true true 12001 = (false,true,false) ∧
  responses true true false 9000 = (true,true,false) := by decide

--@ 27569 27570 27575 | 地方认为公共需要可书面请求，州接管须另公示听证、认定并县镇两处备案，限入道路仅依指定点 | 固定一镇一县，第三项为限入道路按命令的通行点，不以申请代接管
theorem takeover :
  let effects := fun (petition notice finding county town point : Bool) =>
    let established := notice && finding && county && town
    (petition,established,established && point)
  effects true true true true false true = (true,false,false) ∧
  effects true true true true true false = (true,true,false) ∧
  effects false true true true true true = (false,true,true) := by decide

--@ 27571 27541 | 改线与撤销州路均需县镇备案，撤销转镇路还须县同意 | 第5节已建路，本地及县文件均按所选行为完整，比较两方案
theorem discontinue :
  let scope := fun (county town concurrence : Bool) =>
    (county && town,county && town && concurrence)
  scope true true false = (true,false) ∧ scope true true true = (true,true) ∧
  scope false true true = (false,false) ∧ scope true false true = (false,false) := by decide

--@ 27572 27573 27574 27576 | 新州路在既有范围外必要土地、必要连接路、毗邻护坡及州路内管线四种权限条件分别可缺 | 只看州路建设，前三项分别限特定取得权，护坡假定合法布设已有征收权，末项为授予管线地役权
theorem corridors :
  let available := fun (outside need connection slope wires : Bool) =>
    (outside && need,connection,slope,wires)
  available false true true true false = (false,true,true,false) ∧
  available true true false false true = (true,false,false,true) ∧
  available true false true false true = (false,true,false,true) := by decide

--@ 27577 27540 | 为筑路材料买地须州长及议事会预准，另售不再需要土地须委员会认定，受款后交契 | 各查不同阶段，受限材料用地不假定可售，出售例仅一般公路地且已交库
theorem disposal :
  let authorizations := fun (governor council unnecessary paid : Bool) =>
    (governor && council,unnecessary,unnecessary && paid)
  authorizations true false true false = (false,true,false) ∧
  authorizations true true false false = (true,false,false) ∧
  authorizations true true true true = (true,true,true) := by decide

--@ 27578 27579 27583 | 一般勘测准两类邮寄通知，公用设施迁移专条仅列挂号，均排建筑，后者还限特定征收 | 迁移因原公用地征收所必需且第二次按7G征收，registered与certified区分，未论一般送达等效法
theorem accessMail :
  let entryRights := fun (registered certified building taken : Bool) =>
    ((registered || certified) && !building,registered && !building && taken)
  entryRights false true false true = (true,false) ∧ entryRights true false false true = (true,true) ∧
  entryRights true false true true = (false,false) ∧ entryRights true false false false = (true,false) := by decide

--@ 27580 27584 | 公众停车设施专条租期五年须双准，另作无妨碍非公路用途的上空权租赁限99年 | 两种用途分开，其他宣誓与招标等全具，非让停车项目自行择法
theorem leaseTerms :
  let permits := fun (years : Nat) (governor council safe : Bool) =>
    (governor && council && decide (years ≤ 5),governor && safe && decide (years ≤ 99))
  permits 5 true true true = (true,true) ∧ permits 6 true true true = (false,true) ∧
  permits 99 true false true = (false,true) ∧ permits 100 true true true = (false,false) ∧
  permits 5 true true false = (true,false) := by decide

--@ 27581 27582 27566 | 联邦助建合作授权与联邦要求的迁移合规分开，公共交通协议还须涉及设施且可能扰动 | 固定所引联邦助建计划，仅看原条文的历史权限与条件，非认定现行机关结构
theorem federal :
  let program := fun (federalProject condition facility disruption : Bool) =>
    (federalProject,federalProject && condition,facility && disruption)
  program true false true true = (true,false,true) ∧
  program true true true false = (true,true,false) ∧ program false false true true = (false,false,true) := by decide

--@ 27585 27544 | 联邦公路历史场址取得看史委批准及联邦补偿可用，显著场址用地替代还须无可行审慎方案 | 两项授权独立，位于道路旁，第二项固定联邦项目确需该显著场址，取得替代地后须转给原主
theorem historic :
  let powers := fun (approval reimbursement feasible prudent : Bool) =>
    (approval && reimbursement,!(feasible && prudent))
  powers true true true true = (true,false) ∧ powers false true true false = (false,true) ∧
  powers true true false true = (true,true) := by decide

--@ 27586 27546 27588 | 新建州路须县内两报及波士顿三日报，养护可不预公告，拟投标资格声明不随公告一并免除 | 固定公路局非房建，实际提出投标，单县，末位声明遗漏；不推合同当然有效
theorem bids :
  let missing := fun (maintenance sworn : Bool) (county boston : Nat) =>
    (!maintenance && decide (county < 2 ∨ boston < 3),!sworn)
  missing false true 2 2 = (true,false) ∧ missing true false 0 0 = (false,true) ∧
  missing false true 2 3 = (false,false) ∧ missing false false 1 3 = (true,true) := by decide

--@ 27589 | 规定路线车流超七万才触发一般高峰限工，另列128段不以此为条件，紧急项目排除 | 固定平日非假日，上午8时进城公路维护，紧急即立即确保安全所需，128限Braintree至Lynnfield指定段
theorem rush :
  let barred := fun (segment emergency : Bool) (adt : Nat) =>
    !emergency && (segment || decide (70000 < adt))
  barred false false 70000 = false ∧ barred false false 70001 = true ∧
  barred true false 69000 = true ∧ barred true true 80000 = false := by decide

--@ 27539 27557 27558 | 地方参与拟建州路须经授权书约；州资改善普通路部分不因此转州养护 | 第二途径有指定道路拨款，可只改善部分，第三项只看已改善部分镇义务，成本例外另排
theorem shareWorks :
  let tracks := fun (authorized written allocated improved state : Bool) =>
    (authorized && written,allocated,improved && !state)
  tracks true false true true false = (false,true,true) ∧
  tracks true true true true true = (true,true,false) ∧
  tracks false true false false false = (false,false,false) := by decide

--@ 27542 27543 27545 | 州路清理灌木和可行植荫树不同于邻地视线障碍须业主同意，百尺带景观权另须自愿 | 州路，邻地阻视结论已认定，范围内自愿书契且税条件已满足
theorem vegetation :
  let actions := fun (practical consent offered : Bool) (depth : Nat) =>
    (practical,consent,offered && decide (depth ≤ 100))
  actions true false true 99 = (true,false,true) ∧ actions false true true 101 = (false,true,false) ∧
  actions false true false 80 = (false,true,false) := by decide

--@ 27552 27553 | 州路人行道需公共便利及必要认定，照明另看安全必要性且属可为 | 交通岛旁路段，仅看主管部门路径
theorem illumination :
  let decisions := fun (convenience necessity safety : Bool) => (convenience && necessity,safety)
  decisions true false true = (false,true) ∧ decisions true true false = (true,false) ∧
  decisions false true false = (false,false) := by decide

--@ 27549 27554 | 镇必要临修可免批准，挖路还须即时必要及七日挂号回执通知，不取代缺陷立即书报 | 同一州路，固定已发现缺陷，临修与免批开挖分别测试，及时复原另具
theorem excavation :
  let acts := fun (needed immediate registered : Bool) (noticeDay : Nat) =>
    (needed,needed && immediate,needed && immediate && registered && decide (noticeDay ≤ 7))
  acts true false true 1 = (true,false,false) ∧ acts true true true 8 = (true,true,false) ∧
  acts true true true 7 = (true,true,true) ∧ acts true true false 6 = (true,true,false) := by decide

--@ 27548 27702 | 同估值地方道路五千和州路四千双上限按整数候选仅在估值低于2000500时等效 | 两名各自损害充足的合格旅客，比较整数美元候选额，两法用同一镇估值，排栏杆、人行道、施工、超重及其他免责
theorem capsSame (value : Nat) :
    (∀ amount : Nat, ((amount ≤ 5000 ∧ 500*amount ≤ value) ↔
      (amount ≤ 4000 ∧ 500*amount ≤ value))) ↔ value < 2000500 := by
  constructor
  · intro h
    specialize h 4001
    omega
  · intro hv amount
    omega

--@ 27548 27705 27706 | 州路损害三十日书签通知仍适用但收件人为部门成员，仅交镇不能代替，护栏和人行道各排除 | 州路旅行者车行道缺陷，非施工，排死亡失能，送达普通载明完整材料，未查其他补正
theorem publicClaim :
  let gate := fun (member signed sidewalk railing : Bool) (days : Nat) =>
    member && signed && !sidewalk && !railing && decide (days ≤ 30)
  gate true true false false 30 = true ∧ gate false true false false 29 = false ∧
  gate true true false true 30 = false ∧ gate true true true false 20 = false ∧
  gate true false false false 20 = false := by decide

--@ 27559 27561 27563 | §26非州路援助须历史估值及里程比双严格门槛，合格镇被告知分担额，支出仍要书面请愿 | 固定1945年法定估值口径，比例按美分，金额不另计算，支出仅测必要条件，非认定现行拨款
theorem smallTown :
  let gates := fun (value ratio : Nat) (written : Bool) =>
    let eligible := decide (value < 5000000 ∧ ratio < 1200)
    (eligible,eligible && written)
  gates 4999999 1199 false = (true,false) ∧ gates 4999999 1199 true = (true,true) ∧
  gates 5000000 1199 true = (false,false) ∧ gates 4999999 1200 true = (false,false) := by decide

--@ 27560 27562 27564 | 县援助协议、镇请部门派工与另设普通道路需镇委员同意各有权限条件 | 第26节工程条件已足，前两项同一工程，末项另比较镇内改线，selectmen为对相关方案同意
theorem roadPowers :
  let tracks := fun (department selectmen request state : Bool) =>
    (department && selectmen,request,!state && selectmen)
  tracks true true false true = (true,false,false) ∧ tracks false true true false = (false,true,true) ∧
  tracks true false true false = (false,true,false) := by decide

-- G.L. c.82.
--@ 27591 27603 27627 | 合法组成小组获授权才能行使议会县路权，书请交书记即启动而要求担保时未交不能先行动 | 有政府议会县内，公共需要书请，有权小组与指定书记，排另法
theorem roadsPetition :
  let status := fun (delegated filed require bond : Bool) =>
    (filed,delegated && filed && (!require || bond))
  status true true true false = (true,false) ∧ status true true false false = (true,true) ∧
  status false true true true = (true,false) ∧ status true false true true = (false,false) := by decide

--@ 27613 27628 27636 | 有图时镇书记提前十五日及业主提前七日，利益人要求须查看，异议再听证，无异议十二月内可免再通知 | 固定需取得用地，县公路新设，其他通知和听证及公共必要性齐备，无主动勘验
theorem roadHearing :
  let gates := fun (town owner months : Nat) (requested objected : Bool) =>
    (decide (town ≥ 15 ∧ owner ≥ 7),requested,objected,!objected && decide (months ≤ 12))
  gates 15 7 11 true false = (true,true,false,true) ∧ gates 14 7 6 false true = (false,false,true,false) ∧
  gates 15 6 13 false false = (false,false,false,false) := by decide

--@ 27592 27593 | 既有路修理足替新路时须经查看听证并通知，另一镇内改线申请可由镇或五居民发起 | 仅考正常申请，排无申请定界职权，替代修理已确认可行
theorem alternativesToLayout :
  let paths := fun (view hearing notice town : Bool) (people : Nat) =>
    (view && hearing && notice,town || decide (5 ≤ people))
  paths true true true false 4 = (true,false) ∧ paths true true false false 5 = (false,true) ∧
  paths false true true true 1 = (false,true) := by decide

--@ 27594 27578 | 县勘验列挂号而州勘验另列认证邮件，均排建筑 | 两类项目分别满足必要性，按明列样式，不处理一般送达等效条
theorem highwayEntry :
  let powers := fun (registered certified building : Bool) =>
    (registered && !building,(registered || certified) && !building)
  powers false true false = (false,true) ∧ powers true false false = (true,true) ∧
  powers true true true = (false,false) := by decide

--@ 27637 27625 25734 | 县一般路和已采纳市镇建筑线至四十英尺，另公园路径仅至二十五 | 三种授权对比，适格路径，另测交会处安全、地方采纳与公园条款采纳，未处理同时适用优先性
theorem setback (feet : Nat) (safety accepted park : Bool) :
    ((safety = true ∧ feet ≤ 40) ∧ (accepted = true ∧ feet ≤ 40) ∧ ¬ (park = true ∧ feet ≤ 25)) ↔
    safety = true ∧ accepted = true ∧ feet ≤ 40 ∧ (park = false ∨ 26 ≤ feet) := by
  cases safety <;> cases accepted <;> cases park <;> simp <;> omega

--@ 27638 27618 | 道路必要取得与设路同时，附带护坡权要求本有征收授权且毗邻 | 固定县有权机关，三种列举路务之一，比较同日完成与另有护坡要求，非产权认定
theorem slope :
  let checks := fun (needed simultaneous authority adjacent : Bool) =>
    (needed && !simultaneous,authority && adjacent)
  checks true false true true = (true,true) ∧ checks true true true false = (false,false) ∧
  checks false false true true = (false,true) := by decide

--@ 27639 27640 | 镇仅须完成境内获令任务，县可令镇修作地下通行并负担部分费用 | 固定指定涵洞，未另定履行人，县费决定不决定施工主体
theorem culvert :
  let duties := fun (inside ordered countyPays : Bool) => (inside && ordered,ordered && countyPays)
  duties true true false = (true,false) ∧ duties true true true = (true,true) ∧
  duties false false false = (false,false) := by decide

--@ 27595 27596 27599 | 最终设路县先负损害，未最终设路时具保人负程序费，县分担正式支付令另看验收 | 仅测新建程序，排提前酌付，无特别修理，县存在应付份额
theorem inspection :
  let stages := fun (finalized bond inspected proper : Bool) =>
    (finalized,!finalized && bond,finalized && inspected && proper)
  stages false true false false = (false,true,false) ∧ stages true true true false = (true,false,false) ∧
  stages true true true true = (true,false,true) := by decide

--@ 27597 27598 27611 | 公路逾期县可代完工，26或27程序镇路六个月逾期则应代完工，县垫支通知后六十日还需听证才可令偿 | 公路按指定期限，镇路未另指定期限，实代工并通知，欠款，十厘年息按整年，执行费用另计
theorem defaultTown :
  let steps := fun (months days : Nat) (highwayLate hearing : Bool) =>
    (highwayLate,decide (6 < months),decide (60 < days) && hearing)
  let amount := fun (expense : Nat) => expense + expense/10
  steps 7 60 false true = (false,true,false) ∧ steps 8 61 true true = (true,true,true) ∧
  steps 7 62 true false = (true,true,false) ∧ steps 6 59 true true = (true,false,false) ∧ amount 1000 = 1100 := by decide

--@ 27600 27601 27602 27604 | 地方并行改线不得减仍需路宽，终局记录两周内送县；上诉听证分别十四日与登报七日，铁路特别规定保留 | 镇内道路，未属不再公用段，末项确认§20不改铁路法，非免其他程序
theorem roadAppeal :
  let valid := fun (narrow : Bool) (send days paper : Nat) =>
    (!narrow,decide (send ≤ 14),decide (14 ≤ days ∧ 7 ≤ paper),false)
  valid true 14 14 7 = (false,true,true,false) ∧ valid false 15 14 6 = (true,false,false,false) ∧
  valid false 11 13 7 = (true,true,false,false) := by decide

--@ 27605 27612 27615 | 一镇仅本镇居民用私路可走地方程序，涉及外镇使用者或跨镇可走县程序并可要求担保 | 外镇使用人例取全部外镇，单镇与跨镇二分，不推排他
theorem privateApplication :
  let powers := fun (outside cross ordered : Bool) =>
    (!(outside || cross),outside || cross,(outside || cross) && ordered)
  powers false false true = (true,false,false) ∧ powers true false true = (false,true,true) ∧
  powers false true false = (false,true,false) := by decide

--@ 27606 27607 27608 27616 | 镇路线取得的提前七日通知、备案至接受至少七日、闭会起120日采取取得措施、书记收到描述十日记录分开 | 非城市，通常住所送书面，有效镇会接受，非业主未知，记录与征收仅检各自时钟
theorem fourPeriods :
  let deadlines := fun (service acceptance acquire record : Nat) =>
    (decide (7 ≤ service),decide (7 ≤ acceptance),decide (acquire ≤ 120),decide (record ≤ 10))
  deadlines 7 7 120 10 = (true,true,true,true) ∧ deadlines 6 8 121 9 = (false,true,false,true) ∧
  deadlines 10 6 100 11 = (true,false,true,false) := by decide

--@ 27609 27702 | 已采纳镇先铺管道不算道路施工进场，未建前仅接管者可受该项评征，未由此启动§15镇责 | 镇道有法定布设，除铺管尚未施工，固定唯一进场，第二项只看是否发生道路施工入场
theorem pipeEntry :
  let consequences := fun (adopted connected : Bool) =>
    (adopted && connected,false)
  consequences true true = (true,false) ∧ consequences true false = (false,false) ∧
  consequences false true = (false,false) := by decide

--@ 27614 | 镇拒废路受损人书请可由县处置，县新设或停路两年内镇不得自行翻转 | 固定县设镇道，年数按一或三整年，前者只看县受理
theorem reversal :
  let paths := fun (aggrieved written : Bool) (years : Nat) =>
    (aggrieved && written,decide (years < 2))
  paths true true 1 = (true,true) ∧ paths true false 3 = (false,false) ∧ paths false true 1 = (false,true) := by decide

--@ 27617 | 废而不用的路停止养护须听证、毗邻人挂号回执、连续两周刊登及张贴，首次刊和张贴各提前十四日 | 固定主管认定已废弃不用且公共便利与必要不再要求维护
theorem unused :
  let procedure := fun (mail hearings : Bool) (weeks first post : Nat) =>
    mail && hearings && decide (weeks ≥ 2 ∧ first ≥ 14 ∧ post ≥ 14)
  procedure true true 2 14 14 = true ∧ procedure true true 1 15 14 = false ∧
  procedure true true 2 13 15 = false ∧ procedure true true 2 15 13 = false := by decide

--@ 27619 | 雪栅每年不得早于十一月一日设且次年五月一日前含当日撤 | 固定跨年，日期按各自MMDD
theorem snowFence :
  let season := fun (start finish : Nat) => decide (1101 ≤ start ∧ finish ≤ 501)
  season 1101 501 = true ∧ season 1031 501 = false ∧ season 1201 502 = false := by decide

--@ 27620 27622 27623 | 公用步行道从镇路程序，自行车道从公共道路程序，轨道步道还要原铁路用地已改公共维护的非机动车廊道 | 固定改善维护与非机动用途，只看程序来源和法定定义
theorem pathsOpen :
  let checks := fun (townProcess publicProcess priorRail publicOwned : Bool) =>
    (townProcess,publicProcess,publicProcess && priorRail && publicOwned)
  checks true false true true = (true,false,false) ∧
  checks false true false true = (false,true,false) ∧ checks true true true true = (true,true,true) := by decide

--@ 27624 | 自行车道赶牲畜侵入，仅穿越或划定例外范围不适用二十元上限的处罚 | 固定§35自行车道，排轨道步道条号变化疑问
theorem animalCrossing :
  let cap := fun (cross exceptionArea : Bool) => if cross || exceptionArea then 0 else 20
  cap true false = 0 ∧ cap false true = 0 ∧ cap false false = 20 := by decide

--@ 27626 27540 | 取筑路材料排已作公用和他镇所有，公路局依转引另须州长议事会事先批准 | 固定县市镇辖内，拟购买，限明示条件
theorem materialsSite :
  let gates := fun (publicUse otherTown approval : Bool) =>
    (!(publicUse || otherTown),!(publicUse || otherTown) && approval)
  gates true false true = (false,false) ∧ gates false false false = (true,false) ∧
  gates false false true = (true,true) ∧ gates false true true = (false,false) := by decide

--@ 27629 27630 27633 | 非紧急普通作业预告提前不少于72可计小时且至多30天，预标不超500英尺，另有82A许可前置 | 固定属于开挖，州建筑规范许可证需作业，非紧急以无迫切安全或恢复基本公用事业需要，合规通知另查
theorem digNotice :
  let paths := fun (danger immediate : Bool) (hours days feet : Nat) (permit : Bool) =>
    let ordinary := !(danger || immediate)
    let timely := decide (72 ≤ hours ∧ days ≤ 30 ∧ feet ≤ 500)
    (ordinary,ordinary && timely,ordinary && timely && permit)
  paths false false 72 5 500 false = (true,true,false) ∧
  paths false false 73 31 300 true = (true,false,false) ∧
  paths false false 71 5 400 true = (true,false,false) ∧
  paths true false 0 0 10 true = (false,false,false) := by decide

--@ 27631 27632 | 公司初次标识从系统收件扣周末节假日七十二小时，标识毁损要求重标另从收请求计二十四小时 | 无另约、非紧急、无过长路线，均收到有效请求
theorem remark :
  let timing := fun (hours excluded elapsed : Nat) =>
    (decide (hours-excluded ≤ 72),decide (elapsed ≤ 24))
  timing 120 48 25 = (true,false) ∧ timing 121 48 24 = (false,true) ∧
  timing 72 0 24 = (true,true) := by decide

--@ 27634 | 听证认定初犯可培训代罚，十二个月内再犯五千至一万，政府40A或40C及住宅业主自地未预标例外 | 政府和住宅输入已含行为种类，例外仅指本条不强制缴罚，非免合规义务
theorem digPenalty :
  let amounts := fun (publicBody residential repeatInYear training : Bool) =>
    if publicBody || residential then (0,0)
    else if repeatInYear then (5000,10000) else if training then (0,0) else (1000,1000)
  amounts true false true false = (0,0) ∧ amounts false true false false = (0,0) ∧
  amounts false false true false = (5000,10000) ∧ amounts false false false true = (0,0) ∧
  amounts false false false false = (1000,1000) := by decide

-- G.L. c.83.
--@ 27646 27668 | 公共便利或健康支撑一般制度，营养物富集专制另需多数采纳和获准水资源综合规划 | 固定市镇，非服务区，专制必要性另证，票数为有效票
theorem nutrient :
  let gates := fun (convenience health plan : Bool) (yes allVotes : Nat) =>
    (convenience || health,plan && decide (2*yes > allVotes))
  gates true false true 50 100 = (true,false) ∧ gates false false true 51 100 = (false,true) ∧
  gates false true false 60 100 = (true,false) := by decide

def housing (units restricted medianPct costPct : Nat) : Prop :=
  100 * restricted ≥ 15 * units ∧ medianPct ≤ 80 ∧ costPct ≤ 30

--@ 27669 27670 | 契约限制住房共同条件在二十户中须至少三户，80与30两个上限均含等号 | 总户固定二十，受限户同一资格上限，分别为地区中位收入比例及住房占收入比例，本命题仅核共同定义
theorem deedRestricted (restricted medianPct costPct : Nat) :
    housing 20 restricted medianPct costPct ↔
    3 ≤ restricted ∧ medianPct ≤ 80 ∧ costPct ≤ 30 := by
  unfold housing
  omega

--@ 27669 27670 | 启用时的应接必要条件与后续公共用途可接不同，未列入规划的禁句与任时授权同遇需明确优先假设 | 仅住房支路，固定临街主排管，其他公共服务及初始流量和故障条件均否；首项并查规划，后两项比较规划持续约束与后条优先读法
theorem plans (included affordable capacity : Bool) :
    let opening := included && affordable
    let limited := included && affordable && capacity
    let overridePlan := affordable && capacity
    (opening = true → included = true) ∧
    (limited ≠ overridePlan ↔ included = false ∧ affordable = true ∧ capacity = true) := by
  cases included <;> cases affordable <;> cases capacity <;> decide

--@ 27668 27669 27673 | 即使规划已批，规划增补还需公开听证和部门同意，执行中另禁上位法所禁的法列歧视 | 固定制度有效，其余手续无缺，歧视以独立成立输入，未把表决或接管政策直接定性
theorem planRevision :
  let gates := fun (adopted hearing approval listed prohibited : Bool) =>
    (adopted && hearing && approval,adopted && listed && prohibited)
  gates true true true true true = (true,true) ∧ gates true false true true false = (false,false) ∧
  gates true true true false true = (true,false) := by decide

--@ 27670 | 扩建比对法规容量与合法实流较大者，误用较小者恰漏两值之间流量 | 运行后最终区域，容量另足，卫生委员会确认，规划无冲突且排公共用途特例及其他失败路径
theorem discharge (flow regulation actual : Nat) :
    (flow ≤ max regulation actual ∧ ¬ flow ≤ min regulation actual) ↔
    (actual < flow ∧ flow ≤ regulation ∨ regulation < flow ∧ flow ≤ actual) := by omega

--@ 27687 27688 27648 | 普通制度拨款年临街接管可由卫委命令或业主申请触发，私路管破维修另需请求实付，拒令罚款另看 | 镇已铺主管，拨款年，业主同为建筑物业主，第二项是另一私路故障
theorem drains :
  let paths := fun (order requested pay refuses : Bool) =>
    (order || requested,requested && pay,if order && refuses then 200 else 0)
  paths true false false true = (true,false,200) ∧ paths false true true false = (true,true,0) ∧
  paths false true false false = (true,false,0) ∧ paths false false true true = (false,false,0) := by decide

--@ 27649 27648 | 私有排水管修理命令十日后持续不履行按日二十上限，接公共污水管命令另按二百上限 | 固定已接受前者，均为已有效送达且不履行，按完整超期日，非重叠罚款相加
theorem sanitaryOrders (late : Nat) : 20 * late > 200 ↔ 11 ≤ late := by omega

--@ 27689 27694 | 公路排水沟须为第4条设置，投放阻水物十美元另赔损失、移除和复原费 | 本人或代理投放，各金额不重复，赔付主管实体
theorem ditch :
  let award := fun (covered obstructs : Bool) (harm cleanup repair : Nat) =>
    if covered && obstructs then (10,harm+cleanup+repair) else (0,0)
  award true true 80 35 12 = (10,127) ∧ award false true 88 12 33 = (0,0) ∧
  award true false 32 10 0 = (0,0) := by decide

--@ 27690 27650 | 分设雨污两管后临街或连接任一的业主须分流，最高司法法院及高院均有衡平执行权 | 镇内公路，未分流时仅示救济权限，非必获禁令
theorem separateWater :
  let gates := fun (dual abuts connects splitFlows : Bool) =>
    let duty := dual && (abuts || connects)
    (duty,if duty && !splitFlows then 2 else 0)
  gates true true false false = (true,2) ∧ gates true false true true = (true,0) ∧
  gates false true true false = (false,0) := by decide

--@ 27691 27692 | 污水设施须持续充分，主管查得水污染或可能滋扰可书令改善，工业废物局部归因可另限流 | 专测两项权源，工业干扰已调查且必要，第一项为履行充分性要件而非全部合规
theorem plant :
  let gates := fun (adequate polluted nuisance partialWaste : Bool) =>
    (adequate,polluted || nuisance,partialWaste)
  gates true false true false = (true,true,false) ∧ gates false false false true = (false,false,true) ∧
  gates false true false true = (false,true,true) := by decide

--@ 27693 27633 | 公路铺修排水须书准，紧急只豁免特定副本前置；州建筑许可不得替代开挖通知和82A程序 | 副本以83章8节所指另需通知成立为前提，不擅自把指向82章40改写成40A，行政许可效力分开
theorem excavationPermit :
  let obstacles := fun (emergency copyFiled written notified other : Bool) =>
    (!written,!emergency && !copyFiled,!(notified && other))
  obstacles true false false true true = (true,false,false) ∧
  obstacles false false true true true = (false,true,false) ∧
  obstacles false true true true false = (false,false,true) := by decide

--@ 27647 27650 | 污水管使用有效规章违例每日五千民罚上限，与两院衡平管辖并存 | 普通污水管，单项按连续日，未断言必处罚
theorem daily :
  let exposures := fun (days : Nat) (valid : Bool) =>
    (if valid then 5000*days else 0,valid && decide (0 < days))
  exposures 2 true = (10000,true) ∧ exposures 0 true = (0,false) ∧ exposures 2 false = (0,false) := by decide

--@ 27676 | 镇主管道平图说明与真实收费评征记录由书记处保管，另有地方法规指定机关时可改处所 | 只测试文件齐全及异地存放权限
theorem plansKept :
  let tests := fun (plans records clerk bylaw : Bool) => plans && records && (clerk || bylaw)
  tests true true false true = true ∧ tests true true false false = false ∧
  tests true false true true = false ∧ tests false true true false = false := by decide

--@ 27682 27552 | 州路上人行道的设置权限不等同挖掘同意，行人横道新换路缘须设斜面 | 后两项仅独立市镇公路，第一项只查州方公共便利必要认定
theorem curb :
  let duties := fun (finding consent crosswalk replacement : Bool) =>
    (finding,!consent,crosswalk && replacement)
  duties true false true true = (true,true,true) ∧ duties false true true false = (false,false,false) ∧
  duties false false false true = (false,true,false) := by decide

--@ 21399 21421 21480 | 规划执行主任与内部审计主任均有原因移职门槛，厅长任州长意旨，审计空缺只补六年余期 | 各由法定任免主体行权，分别看该项权限与任期，排除独立限制
theorem directorRemoval :
  let options := fun (cause secretary inspector : Bool) (served : Nat) =>
    (cause && secretary,cause && inspector,true,6-served)
  options false true true 3 = (false,false,true,3) ∧
  options true true false 2 = (true,false,true,4) ∧
  options true false true 5 = (false,true,true,1) := by decide

--@ 21400 21401 | 五年计划需先听证并符合标准，标准委员会须至少六次逐区听证及连续两周报纸提前十四日首刊，可行时还须连续张贴 | 计划已准时刊登，标准其余条件已齐，张贴天数紧接听证
theorem districtInput :
  let checks := fun (plan aligned allDistricts successive feasible : Bool) (count lead posted : Nat) =>
    (plan && aligned,allDistricts && successive && decide (6 ≤ count ∧ 14 ≤ lead) &&
     (!feasible || decide (14 ≤ posted)))
  checks true true true true false 6 14 0 = (true,true) ∧
  checks true false true true true 6 14 14 = (false,true) ∧
  checks false true true true true 6 14 13 = (false,false) ∧
  checks true true false true true 7 14 14 = (true,false) ∧
  checks true true true true false 6 13 0 = (true,false) := by decide

--@ 21402 21403 21444 | 资产管理属必列核心，信息技术指定与全厅单一平台另受技术主管审批，合格地方系统仍可并行 | 局部核指定义务、审批及可选内部服务须可比与有竞争价格，不把地方另设理解为州方免责
theorem technology :
  let obligations := fun (itOK systemOK compares price separateLocal : Bool) =>
    (true,itOK,systemOK,compares && price, !systemOK && separateLocal)
  obligations false true false true true = (true,false,true,false,false) ∧
  obligations true false true true true = (true,true,false,true,true) ∧
  obligations true true true false false = (true,true,true,false,false) := by decide

--@ 21403 21423 21428 | 资产委员会十月一日与厅长年终后九十日是两个时钟，厅长活动报告与长期规划均有上网要求 | 当年，财政年度之后天数另算，上网只查有无不推相同限期
theorem planningReports :
  let checks := fun (md elapsed : Nat) (posted planOnline : Bool) =>
    (decide (md ≤ 1001),decide (elapsed ≤ 90),posted && planOnline)
  checks 928 90 true false = (true,true,false) ∧
  checks 1001 93 false true = (true,false,false) ∧
  checks 1002 94 true true = (false,false,true) := by decide

--@ 21456 21467 | 绩效公布至少当年加前五年，两个地区合并达通勤减少一成目标不足以保证逐区达标 | 同一滚动五年，各区基期等权一百，已作经济季节调整，非个人考评
theorem regionalTargets (left right prior : Nat) :
    (5 ≤ prior ∧ left + right ≤ 180 ∧ ¬ (left ≤ 90 ∧ right ≤ 90)) ↔
    5 ≤ prior ∧ left + right ≤ 180 ∧ (91 ≤ left ∨ 91 ≤ right) := by omega

--@ 21456 21468 21404 | 绩效报告公开与人事考评、电子收费信息保密分立，收费户专属资料另可书面请求 | 三类资料互不交叉，仅问法定网上公布、排除公开记录及本人路径，不含一般执法调取
theorem tollPrivacy :
  let route := fun (scorecard staff toll written solely : Bool) =>
    (scorecard,staff || toll,toll && written && solely)
  route true false false false false = (true,false,false) ∧
  route false true false true true = (false,true,false) ∧
  route false false true true true = (false,true,true) ∧
  route false false true true false = (false,true,false) ∧
  route false false true false true = (false,true,false) := by decide

--@ 21409 21414 | 厅方民事争讼总检察长出面排除三机构，执行规则可由厅诉请高院制止，本章不创设私人执行权 | 厅为当事人或诉中官方行为受质疑，非三机构人员，排除其他诉权
theorem publicRemedy :
  let legal := fun (mbta regional port agencyPetition breach : Bool) =>
    (!(mbta || regional || port),agencyPetition && breach,false)
  legal false false false true true = (true,true,false) ∧
  legal false true false false true = (false,false,false) ∧
  legal false false true true false = (false,false,false) ∧
  legal true false false true true = (false,true,false) := by decide

--@ 21416 21417 | 与地方联合调查获授权也不免主管遇合理公正性疑问须回避，投资兼容性另测 | 本章目的内，投资本身无不良影响且无法定冲突才兼容，不含土地交易
theorem jointStudy :
  let review := fun (municipal purpose doubts compatible : Bool) =>
    (municipal && purpose,doubts,compatible)
  review true true true true = (true,true,true) ∧
  review true false false true = (false,false,true) ∧
  review true true false false = (true,false,false) := by decide

--@ 21424 21432 21449 | 规划处设单位受拨款限制，道路与公共交通两部文字都列三个必设道路单位，另增办公室需厅长批准 | 额外单位均确有必要，必设项看工程建设养护齐全，依印本文本不修正§54
theorem extraUnits :
  let assess := fun (funded approval roadTrio transitTrio : Bool) =>
    (funded,approval, !roadTrio, !transitTrio)
  assess true false true false = (true,false,false,true) ∧
  assess false true false true = (false,true,true,false) ∧
  assess true true true true = (true,true,false,false) := by decide

--@ 21429 21446 21450 21454 | §36道路定义范围与公共交通、机动车条文明定范围重叠，航空不重叠 | 先算裸条号范围，后以语境选义，§57A不作整数条处理
theorem definitionScope (s : Nat) :
    (41 ≤ s ∧ s ≤ 56 ∧ ((52 ≤ s ∧ s ≤ 54) ∨ (56 ≤ s ∧ s ≤ 57) ∨ (59 ≤ s ∧ s ≤ 61))) ↔
    (52 ≤ s ∧ s ≤ 54) ∨ s = 56 := by omega

--@ 21430 21431 21447 21448 21455 21457 | 三部主任各受厅长监督，公路管81章、公交管161C与161D及协调地区交通、航空管90章35至52 | 第四项为相应部监督缺失，航空只测所列段落，不排其他航空法律
theorem routeLaw :
  let route := fun (ch sec : Nat) (regional roadsOK transitOK aviationOK : Bool) =>
    let roads := decide (ch = 81)
    let transit := regional || decide (ch = 16103 ∨ ch = 16104)
    let air := decide (ch = 90 ∧ 35 ≤ sec ∧ sec ≤ 52)
    (roads,transit,air,(roads && !roadsOK) || (transit && !transitOK) || (air && !aviationOK))
  route 81 1 false false true true = (true,false,false,true) ∧
  route 16103 4 false true false true = (false,true,false,true) ∧
  route 90 52 false true true false = (false,false,true,true) ∧
  route 90 53 false false false false = (false,false,false,false) ∧
  route 16102 1 true false true false = (false,true,false,false) := by decide

--@ 21451 21452 21458 | 登记官空缺至继任者具资格由副职代行，登记处和航空两份组织说明均须两处备档 | 两机关分别检查州务与行政财政档，不凭副职代行豁免
theorem deputy :
  let tests := fun (vacant qualified registryState registryFinance airState airFinance : Bool) =>
    (vacant && !qualified,registryState && registryFinance,airState && airFinance)
  tests true false true false true true = (true,false,true) ∧
  tests true true true true false true = (false,true,false) ∧
  tests false false false true true false = (false,false,false) := by decide

--@ 21453 21477 | 保险询问仅承保或申请人个别记录路径，电动车部署数据面向区域规划会员或市镇，匿名汇总上半年更新三季公示 | 请求已提，分别作用于不同数据库，前一年数据正为最新十二个月，日期按月日
theorem vehicleData :
  let access := fun (insured applicant member city deployment : Bool) (updated posted : Nat) =>
    (insured || applicant,(member || city) && deployment,decide (updated ≤ 630 ∧ posted ≤ 930))
  access false true false false true 630 930 = (true,false,true) ∧
  access false false true false true 701 930 = (false,true,false) ∧
  access true false false true false 630 1001 = (true,false,false) ∧
  access false false false true true 630 930 = (false,true,true) := by decide

--@ 21435 21436 | 高速公路实习生七名上限且准同初级职级，合作学生工程师八名上限须低职级且限六年 | 居住、学历、考试及名册等另足，给定在职人数含新人，职级0低1平2高
theorem engineeringSeats (count grade years : Nat) :
  let intern := count ≤ 7 ∧ grade ≤ 1
  let student := count ≤ 8 ∧ grade < 1 ∧ years ≤ 6
  (student ∧ ¬ intern ↔ count = 8 ∧ grade = 0 ∧ years ≤ 6) ∧
  (intern ∧ ¬ student ↔ count ≤ 7 ∧ (grade = 1 ∨ (grade = 0 ∧ 6 < years))) := by omega

--@ 21435 21436 | 学生满两年可申请实习考，认证仍要学位，实习满两年有缺方可免考任初级 | 仅各阶段列明必要门槛，另满足大三等报考资格，非直接晋用
theorem engineeringPath :
  let stage := fun (studentYears internYears : Nat) (degree vacancy : Bool) =>
    (decide (2 ≤ studentYears),degree,vacancy && decide (2 ≤ internYears))
  stage 2 0 false true = (true,false,false) ∧ stage 2 2 true false = (true,true,false) ∧
  stage 1 2 true true = (false,true,true) := by decide

--@ 21426 | 健康交通协约小组仅限成员，主席二席为交通与卫生人服首长或代行者，改善行动受限者获取属框架目标 | 六席法定人员齐，各输入分别为非成员数与两类主席出任、框架内容，不推个人给付
theorem mobility :
  let gaps := fun (outside : Nat) (transport health access : Bool) =>
    (decide (0 < outside),!(transport && health),!access)
  gaps 1 true true true = (true,false,false) ∧ gaps 0 false true true = (false,true,false) ∧
  gaps 0 true true false = (false,false,true) ∧ gaps 0 true false true = (false,true,false) := by decide

--@ 21434 | 道路合同索赔除39Q外听证，任一方请求或主动均须传证人，报告公开不等同私诉胜诉 | 承包商针对分部裁定，最后一项另假定已审结有报告
theorem hearingExaminer :
  let actions := fun (q contractor division own : Bool) =>
    (!q,!q && (contractor || division || own), !q)
  actions true true true true = (false,false,false) ∧
  actions false false true false = (true,true,true) ∧
  actions false false false false = (true,false,true) ∧
  actions false false false true = (true,true,true) := by decide

--@ 21437 | 复核委员会至少三至五人含两名指定评估师，每年两会且九月一日前含当日报告 | 只测机构人数、会议和年度报告，假定指定执业资格方面恰两人
theorem appraisalMeetings :
  let checks := fun (members meetings md : Nat) =>
    (decide (3 ≤ members ∧ members ≤ 5),decide (2 ≤ meetings),decide (md ≤ 901))
  checks 3 2 901 = (true,true,true) ∧ checks 5 1 830 = (true,false,true) ∧
  checks 6 2 902 = (false,true,false) ∧ checks 2 3 901 = (false,true,true) := by decide

--@ 21445 | 地区交通改善协议签署后180日内市镇应发包，超期主任可书面追还而非第181日自动归还 | 款已实付、其他条件皆有，比较发包日与事后追还书面要求
theorem regionalContract :
  let gates := fun (day : Nat) (written : Bool) => (decide (day ≤ 180),written && decide (180 < day))
  gates 180 false = (true,false) ∧ gates 181 false = (false,false) ∧
  gates 181 true = (false,true) := by decide

--@ 21453 | 过错事故单独碰撞险赔付扣除免赔后超千至五千为小事故，超五千为大 | 无人身或多重赔付，输入已扣免赔，不推具体保费变化
theorem collisionScale (net : Nat) :
    ((1000 < net ∧ net ≤ 5000) ∨ 5000 < net ↔ 1001 ≤ net) ∧
    (¬ ((1000 < net ∧ net ≤ 5000) ∧ 5000 < net)) := by omega

--@ 21405 21460 | 一般工程适用30章39M及149章指定竞标要求，但两种公私合约排除这些竞标要求而仍须遵守工资法 | 普通合约分支设本属相应采购法范围，另一分支为63条合约，30B及特列例外另核
theorem competitive :
  let gates := fun (designFinance designOperate wage : Bool) =>
    (!(designFinance || designOperate),(designFinance || designOperate) && !wage)
  gates false false true = (true,false) ∧ gates true false false = (false,true) ∧
  gates false true true = (false,false) := by decide

--@ 21460 21461 21472 | 招标设计及开发文件要求、部门与委员会双审批、初复与异议与报告三个时钟互不替代 | 三个计时另用已批请求，定稿前已书面答复建议，起算分别为请求、收到合同草案、批准请求，异议为实质且已书面
theorem proposal :
  let check := fun (design develop dep commission : Bool) (response object report : Nat) =>
    (design && develop && dep && commission,decide (response ≤ 15),decide (object ≤ 30),decide (report ≤ 30))
  check true true true false 15 30 30 = (false,true,true,true) ∧
  check true true true true 16 30 31 = (true,false,true,false) ∧
  check false true true true 15 31 29 = (false,true,false,true) ∧
  check true false true true 14 27 30 = (false,true,true,true) := by decide

--@ 21459 21461 21470 | 设施部分落地或直接影响的辖区可列协议当事人，受影响地方执法进入不以签约为条件 | 设州内市镇，入场为在设施界内行使固有职权，未推地域外新权力
theorem localPolice (part direct signs enforcement : Bool) :
    let affected := part || direct
    let correct := affected && enforcement
    let restricted := affected && signs && enforcement
    correct ≠ restricted ↔ (part = true ∨ direct = true) ∧ signs = false ∧ enforcement = true := by
  cases part <;> cases direct <;> cases signs <;> cases enforcement <;> decide

--@ 21462 21463 | 持续重大违约非不可抗力且书面通知过三十日未补救才可按此终止，选择终止后约定存续义务仍在 | 计至届满后检查，承包人或融资方均可补救，假定未到期且无别的解约事由
theorem breach :
  let consequences := fun (ongoing forceEvent contractor lender elect survive : Bool) (elapsed : Nat) =>
    let mayEnd := ongoing && !forceEvent && !(contractor || lender) && decide (30 < elapsed)
    (mayEnd,mayEnd && elect && !survive)
  consequences true false false false true false 30 = (false,false) ∧
  consequences true false false false true true 31 = (true,false) ∧
  consequences true false false false true false 31 = (true,true) ∧
  consequences true true false false true false 31 = (false,false) ∧
  consequences true false false true true false 31 = (false,false) ∧
  consequences true false false false false false 31 = (true,false) := by decide

--@ 21418 21466 | 本厅适用12A，设施及专用有形动产须循69条转引，动产两种提供来源可择一 | 固定设施合格，专用修饰动产，甲为厅所有且交运营者，乙为代厅取得或提供；不判断税务问题
theorem oversight :
  let applyTo := fun (agency facility exclusiveUse transferred forAgency : Bool) =>
    agency || facility || (exclusiveUse && (transferred || forAgency))
  applyTo true false false false false = true ∧ applyTo false true false false false = true ∧
  applyTo false false true true false = true ∧ applyTo false false true false true = true ∧
  applyTo false false false true true = false ∧ applyTo false false true false false = false := by decide

--@ 21473 21474 | 干线工程邻接1930年指定标志须修复或翻新，收费路服务站燃料合同订立、续约或重议须含替代燃料 | 两类采购清单，均为列明路网及合同，替代燃料按90章定义
theorem clauses :
  let gaps := fun (abuts repair rehab newDeal renew renegotiate alternative : Bool) =>
    (abuts && !(repair || rehab),(newDeal || renew || renegotiate) && !alternative)
  gaps true false true false true false false = (false,true) ∧
  gaps true false false true false false true = (true,false) ∧
  gaps false false false false false true false = (false,true) ∧
  gaps true true false false false false false = (false,false) := by decide

--@ 21475 | 州有换乘停车场无人照看的车辆逾二十一日才达本条可移储权限 | 以整日计，运营方裁量，不推拖车费用与其他权源
theorem unattended (days : Nat) (stateLot unmanned : Bool) :
    (stateLot && unmanned && decide (21 < days)) ≠
    (stateLot && unmanned && decide (21 ≤ days)) ↔
    stateLot = true ∧ unmanned = true ∧ days = 21 := by
  cases stateLot <;> cases unmanned <;> simp <;> omega

--@ 21478 | 指定混凝土来源地质勘验距报告最多六十日，连续五年获批且有年度报告方开多年许可路径，记录至少三十年 | 普通一年，已合资格用途，非实际续发，不将地质报告有效期等同许可证年限
theorem aggregateSource :
  let checks := fun (inspection years : Nat) (annual : Bool) (records : Nat) =>
    (decide (inspection ≤ 60),annual && decide (5 ≤ years),decide (30 ≤ records))
  checks 60 5 true 30 = (true,true,true) ∧ checks 61 5 false 30 = (false,false,true) ∧
  checks 59 4 true 29 = (true,false,false) := by decide

def specialOrder (access barrier routine certified : Bool) (cost deposit : Nat) :=
  (access || barrier) && !routine && certified && decide (deposit = 5000 ∧ cost ≤ 1000000)

--@ 21476 | 采用独立无障碍项目路径与叠加一般五十万上限的读法差异，恰为条件齐备且逾五十万至一百万 | 单笔整美元，发包方为交通局，排除在先工会雇员例行维护，39M程序与最低系数已备，比较两个文义模型
theorem barrierWork (access barrier routine certified : Bool) (cost deposit : Nat) :
  let special := specialOrder access barrier routine certified cost deposit
  let both := special && decide (cost ≤ 500000)
  special ≠ both ↔
    (access = true ∨ barrier = true) ∧ routine = false ∧ certified = true ∧
    deposit = 5000 ∧ 500001 ≤ cost ∧ cost ≤ 1000000 := by
  dsimp only [specialOrder]
  rw [Ne, Bool.eq_iff_iff]
  simp
  grind

--@ 21476 | 取消一般上限叠加时固定其他条件合格，任意两单逐单结果均不变当且仅当无单落差异带 | 比较额外五十万限制与仅百万限制，不推采购可拆分，准入同前
theorem contractPool (a b : Nat) :
  let band := fun (price : Nat) => 500000 < price ∧ price ≤ 1000000
  ((a ≤ 500000 ↔ a ≤ 1000000) ∧ (b ≤ 500000 ↔ b ≤ 1000000)) ↔ ¬ (band a ∨ band b) := by omega

--@ 21471 21414 | 公私设施审批既有豁免放弃不受减损与本章不创设私人执行诉权可并存 | 独立诉因和放弃均须外部法源，固定涉州方参与或批准，仅查这两关不推胜诉
theorem waiver (externalAction waiverElsewhere : Bool) :
  let ownAction := false
  let survives := waiverElsewhere
  let twoGates := (ownAction || externalAction) && survives
  (survives = true ∧ twoGates = false) ↔ waiverElsewhere = true ∧ externalAction = false := by
  cases externalAction <;> cases waiverElsewhere <;> decide

--@ 21383 21389 | 副厅长与监督类顾问都需拨款与州长批准，经验外前者须知领域后者须具技能 | 顾问岗位必要，任命路径另足，未混同薪酬审批与任命
theorem deputies (funds approval experience knows skill : Bool) :
    let under := funds && approval && experience && knows
    let adviser := funds && approval && experience && skill
    under ≠ adviser ↔ funds = true ∧ approval = true ∧ experience = true ∧ knows ≠ skill := by
  cases funds <;> cases approval <;> cases experience <;> cases knows <;> cases skill <;> decide

--@ 21389 | 从分类职晋非分类监督职，终止申请恢复，有因解职转公务委员会判断 | 合格原职位，恢复含同机构同薪级及权益保障
theorem restoration :
  let path := fun (request cause same equivalent rights : Bool) =>
    (request && cause, request && !cause && !((same || equivalent) && rights))
  path true true false false false = (true,false) ∧
  path true false false true true = (false,false) ∧
  path true false true false false = (false,true) ∧
  path true false false false true = (false,true) ∧
  path false true false false false = (false,false) := by decide

--@ 21300 21387 | 本厅秘书可阅下属法定州机关持有记录，另法禁止优先，法定报送副本和职务信息请求分列 | 仅第2节办公室首长，机关按29章先定，记录按30章先定，禁止同时及于提供
theorem officeFiles :
  let obligations := fun (head agency barred filed dutyRequest : Bool) =>
    let access := head && agency && !barred
    (access,access && (filed || dutyRequest))
  obligations true true false false false = (true,false) ∧
  obligations true true false true false = (true,true) ∧
  obligations true true true true true = (false,false) ∧
  obligations false true false true true = (false,false) ∧
  obligations true false false false true = (false,false) ∧
  obligations true true false false true = (true,true) := by decide

--@ 21385 21386 | 机关运作研究与有必要才建议修法另列，绩效目标与进展均须三月一日以前含当日上线 | 当年一次更新，主管已认定修法是否合宜，其余持续指标工作另具
theorem agencies :
  let gaps := fun (study desirable recommend goals progress : Bool) (md : Nat) =>
    (!study,desirable && !recommend, !goals || !progress || decide (301 < md))
  gaps false false false true true 301 = (true,false,false) ∧
  gaps true true false true true 302 = (false,true,true) ∧
  gaps true true true true false 228 = (false,false,true) ∧
  gaps true false false false true 301 = (false,false,true) := by decide

--@ 21309 21391 | 教育纵向数据系统受技术部门监督，实作信息技术另需许可，调走资源则可凭书面通知指令 | 固定学前至高教教育数据整合义务，仅查技术审批及调度路径，不推对各教育委员会一般权力
theorem longitudinal :
  let readiness := fun (supervised approved written : Bool) =>
    (supervised && approved,written)
  readiness true false true = (false,true) ∧ readiness false true false = (false,false) ∧
  readiness true true false = (true,false) ∧ readiness true true true = (true,true) := by decide

--@ 21339 21480 | 卫生福利诚信局正职四年可指定临时主管，交通内部审计六年空缺补余期，均由监察长监督 | 前者有因免职、后者有空缺时分别算路径，正式年期按整年，非任职保障
theorem inspectors :
  let options := fun (cause interimNeeded : Bool) (served : Nat) =>
    (4,cause && interimNeeded,6-served)
  options true true 3 = (4,true,3) ∧ options false true 1 = (4,false,5) ∧
  options true false 2 = (4,false,4) := by decide

--@ 21393 | 先前未知墓地受扰必须迁移且州考古官确认身份，安葬支出保障至三百 | 本条仅指州考古官认定为美洲原住民，金额整数，不推其他救济
theorem remains :
  let cover := fun (unknown disturbed relocation identified : Bool) (cost : Nat) =>
    if unknown && disturbed && relocation && identified then min cost 300 else 0
  cover true true true true 330 = 300 ∧ cover true true true true 175 = 175 ∧
  cover false true true true 350 = 0 ∧ cover true true false true 300 = 0 ∧
  cover true true true false 300 = 0 := by decide

--@ 21395 21121 | 桥梁监督至少逐季与宗教服务委员会一年至少四次有别，后者特别会议可由主席、厅长或过半成员请求 | 四季计数，特殊会议只查可请求，不推必须召开
theorem quarterly :
  let counts := fun (spring summer fall winter votes size : Nat) (chair head : Bool) =>
    (decide (0 < spring ∧ 0 < summer ∧ 0 < fall ∧ 0 < winter),
     decide (4 ≤ spring+summer+fall+winter),chair || head || decide (size < 2*votes))
  counts 2 1 1 0 4 8 false false = (false,true,false) ∧
  counts 1 1 1 1 5 8 false false = (true,true,true) ∧
  counts 1 0 0 1 0 8 true false = (false,false,true) ∧
  counts 0 0 0 4 1 9 false true = (false,true,true) := by decide

--@ 20809 | 委员会前次出席并表决者三分之二可免本月会，全年会议不得过十五 | 固定有有效前会，本月未开，变量为前次正反票与全年度实开次数，无实体审查效力判断
theorem omitMeeting (yes no total : Nat) :
    (3*yes ≥ 2*(yes+no) ∧ total ≤ 15) ↔ 2*no ≤ yes ∧ total < 16 := by omega

--@ 21227 | STEM理事会二十至三十不含当然委员，执行层恰七人，误含当然席超额条件 | 各席合资格且无重计，按任命席与当然席拆开
theorem advisorySeats (regular exOfficio executive : Nat) :
    ((20 ≤ regular ∧ regular ≤ 30 ∧ executive = 7) ∧
       ¬ (20 ≤ regular + exOfficio ∧ regular + exOfficio ≤ 30 ∧ executive = 7)) ↔
    20 ≤ regular ∧ regular ≤ 30 ∧ executive = 7 ∧ 31 ≤ regular + exOfficio := by omega

--@ 21179 21225 21110 | 教育厅长为内阁成员，军事工作组可由代行者入席，副官长不因代行安排改变军职隶属 | 排除另指定任内阁，第三项副官长本人是否到会，第四项本州联邦议员留至新任首个完整年
theorem militarySeats :
  let seats := fun (educationProxy generalProxy congressMember firstYear underGovernor : Bool) =>
    (!educationProxy,underGovernor,!generalProxy,congressMember && firstYear)
  seats true true true false true = (false,true,false,false) ∧
  seats false true true true false = (true,false,false,true) ∧
  seats true false false false true = (false,true,true,false) := by decide

--@ 20834 20839 20987 | 州长决定委员报酬的一般默认受纪念委员会无薪明文排除，必要差旅与州迎宾官可酌偿不同 | 仅州长任命委员及事前确定实际合理公务开销，非强制支付迎宾官
theorem expenses :
  let pay := fun (statutoryNoPay necessaryTrip director budget : Bool) =>
    (!statutoryNoPay,statutoryNoPay && necessaryTrip,director && budget)
  pay true true false true = (false,true,false) ∧
  pay true false true true = (false,false,true) ∧
  pay true true true false = (false,true,false) ∧
  pay false false true true = (true,false,true) := by decide

--@ 20807 21292 | 州长可派州官员赴美国境内福祉会议，境内港河水域联邦科学调查另有州长及参事会合作义务 | 两类州代表行为并列，调查限定麻州水域，州长与行政参事会代表本州
theorem representatives :
  let scope := fun (officer us welfare federal waters : Bool) =>
    (officer && us && welfare,federal && waters)
  scope true true true false true = (true,false) ∧
  scope true false true true true = (false,true) ∧
  scope false true true true false = (false,false) ∧
  scope true true false true true = (false,true) := by decide
end MA.Civic62.Civic
#print axioms MA.Civic62.Civic.meetingProjection
#print axioms MA.Civic62.Civic.meetingsUnchanged
#print axioms MA.Civic62.Civic.priority
#print axioms MA.Civic62.Civic.caucus
#print axioms MA.Civic62.Civic.pollingPlaces
#print axioms MA.Civic62.Civic.specialCall
#print axioms MA.Civic62.Civic.openMinutes
#print axioms MA.Civic62.Civic.equalVotes
#print axioms MA.Civic62.Civic.newBallot
#print axioms MA.Civic62.Civic.keepList
#print axioms MA.Civic62.Civic.revoke
#print axioms MA.Civic62.Civic.twoNotices
#print axioms MA.Civic62.Civic.linesRequest
#print axioms MA.Civic62.Civic.nomination
#print axioms MA.Civic62.Civic.paperReturn
#print axioms MA.Civic62.Civic.vacancy
#print axioms MA.Civic62.Civic.printed
#print axioms MA.Civic62.Civic.votingQueue
#print axioms MA.Civic62.Civic.challenged
#print axioms MA.Civic62.Civic.certified
#print axioms MA.Civic62.Civic.votesNeeded
#print axioms MA.Civic62.Civic.firstCaucus
#print axioms MA.Civic62.Civic.advisory
#print axioms MA.Civic62.Civic.twoPetitions
#print axioms MA.Civic62.Civic.ballotArguments
#print axioms MA.Civic62.Civic.primaryRules
#print axioms MA.Civic62.Civic.presidential
#print axioms MA.Civic62.Civic.tellers
#print axioms MA.Civic62.Civic.paperOnly
#print axioms MA.Civic62.Civic.samples
#print axioms MA.Civic62.Civic.blanks
#print axioms MA.Civic62.Civic.absentee
#print axioms MA.Civic62.Civic.partyRecord
#print axioms MA.Civic62.Civic.changeDay
#print axioms MA.Civic62.Civic.augustRequest
#print axioms MA.Civic62.Civic.countyLibrary
#print axioms MA.Civic62.Civic.journals
#print axioms MA.Civic62.Civic.readerData
#print axioms MA.Civic62.Civic.endMail
#print axioms MA.Civic62.Civic.boardElection
#print axioms MA.Civic62.Civic.custody
#print axioms MA.Civic62.Civic.consecutive
#print axioms MA.Civic62.Civic.advice
#print axioms MA.Civic62.Civic.openAccess
#print axioms MA.Civic62.Civic.regional
#print axioms MA.Civic62.Civic.cooperation
#print axioms MA.Civic62.Civic.project
#print axioms MA.Civic62.Civic.alternatives
#print axioms MA.Civic62.Civic.network
#print axioms MA.Civic62.Civic.advisors
#print axioms MA.Civic62.Civic.certificationRules
#print axioms MA.Civic62.Civic.certificateTerms
#print axioms MA.Civic62.Civic.outOfState
#print axioms MA.Civic62.Civic.studyLeave
#print axioms MA.Civic62.Civic.books
#print axioms MA.Civic62.Civic.parkBodies
#print axioms MA.Civic62.Civic.chainNet
#print axioms MA.Civic62.Civic.connections
#print axioms MA.Civic62.Civic.parkScope
#print axioms MA.Civic62.Civic.concessions
#print axioms MA.Civic62.Civic.parkBuilding
#print axioms MA.Civic62.Civic.entry
#print axioms MA.Civic62.Civic.buildingLine
#print axioms MA.Civic62.Civic.donatedCare
#print axioms MA.Civic62.Civic.playground
#print axioms MA.Civic62.Civic.recreation
#print axioms MA.Civic62.Civic.neighborhood
#print axioms MA.Civic62.Civic.playStreet
#print axioms MA.Civic62.Civic.watershed
#print axioms MA.Civic62.Civic.civicConstruction
#print axioms MA.Civic62.Civic.reservation
#print axioms MA.Civic62.Civic.iceRink
#print axioms MA.Civic62.Civic.keepRight
#print axioms MA.Civic62.Civic.passingRight
#print axioms MA.Civic62.Civic.motorcycle
#print axioms MA.Civic62.Civic.goodsVehicle
#print axioms MA.Civic62.Civic.dedicated
#print axioms MA.Civic62.Civic.surcharge
#print axioms MA.Civic62.Civic.railCar
#print axioms MA.Civic62.Civic.emergencyPriority
#print axioms MA.Civic62.Civic.emergencySignal
#print axioms MA.Civic62.Civic.moveOver
#print axioms MA.Civic62.Civic.crashLane
#print axioms MA.Civic62.Civic.redTurn
#print axioms MA.Civic62.Civic.green
#print axioms MA.Civic62.Civic.opposite
#print axioms MA.Civic62.Civic.oneWay
#print axioms MA.Civic62.Civic.waySigns
#print axioms MA.Civic62.Civic.plowing
#print axioms MA.Civic62.Civic.limitedAccess
#print axioms MA.Civic62.Civic.serviceSigns
#print axioms MA.Civic62.Civic.slowVehicle
#print axioms MA.Civic62.Civic.streetName
#print axioms MA.Civic62.Civic.paths
#print axioms MA.Civic62.Civic.sidewalk
#print axioms MA.Civic62.Civic.saltShed
#print axioms MA.Civic62.Civic.snowBank
#print axioms MA.Civic62.Civic.projecting
#print axioms MA.Civic62.Civic.coasting
#print axioms MA.Civic62.Civic.bikeSurface
#print axioms MA.Civic62.Civic.headgear
#print axioms MA.Civic62.Civic.cyclistStop
#print axioms MA.Civic62.Civic.rentalReading
#print axioms MA.Civic62.Civic.procession
#print axioms MA.Civic62.Civic.visibility
#print axioms MA.Civic62.Civic.evening
#print axioms MA.Civic62.Civic.messages
#print axioms MA.Civic62.Civic.selectiveRemoval
#print axioms MA.Civic62.Civic.waysPermissions
#print axioms MA.Civic62.Civic.animal
#print axioms MA.Civic62.Civic.horseBridge
#print axioms MA.Civic62.Civic.bridgeNotice
#print axioms MA.Civic62.Civic.drawTender
#print axioms MA.Civic62.Civic.vessel
#print axioms MA.Civic62.Civic.permitWeight
#print axioms MA.Civic62.Civic.roadDamage
#print axioms MA.Civic62.Civic.postedLoad
#print axioms MA.Civic62.Civic.escaped
#print axioms MA.Civic62.Civic.carriers
#print axioms MA.Civic62.Civic.changedBallot
#print axioms MA.Civic62.Civic.electionCalendar
#print axioms MA.Civic62.Civic.winterAid
#print axioms MA.Civic62.Civic.jointBridge
#print axioms MA.Civic62.Civic.snowWork
#print axioms MA.Civic62.Civic.tar
#print axioms MA.Civic62.Civic.roadWorks
#print axioms MA.Civic62.Civic.runoff
#print axioms MA.Civic62.Civic.privateWay
#print axioms MA.Civic62.Civic.defects
#print axioms MA.Civic62.Civic.valuation
#print axioms MA.Civic62.Civic.bridgeHarm
#print axioms MA.Civic62.Civic.disabilityNotice
#print axioms MA.Civic62.Civic.correction
#print axioms MA.Civic62.Civic.icyPremises
#print axioms MA.Civic62.Civic.caution
#print axioms MA.Civic62.Civic.frontage
#print axioms MA.Civic62.Civic.trench
#print axioms MA.Civic62.Civic.mobileCommission
#print axioms MA.Civic62.Civic.lastTwo
#print axioms MA.Civic62.Civic.package
#print axioms MA.Civic62.Civic.welfare
#print axioms MA.Civic62.Civic.regionalAdvisors
#print axioms MA.Civic62.Civic.stagger
#print axioms MA.Civic62.Civic.exchange
#print axioms MA.Civic62.Civic.bravery
#print axioms MA.Civic62.Civic.firePanels
#print axioms MA.Civic62.Civic.sprinklers
#print axioms MA.Civic62.Civic.fireTimeline
#print axioms MA.Civic62.Civic.archaeology
#print axioms MA.Civic62.Civic.nutrition
#print axioms MA.Civic62.Civic.costs
#print axioms MA.Civic62.Civic.lab
#print axioms MA.Civic62.Civic.nominees
#print axioms MA.Civic62.Civic.councilVote
#print axioms MA.Civic62.Civic.art
#print axioms MA.Civic62.Civic.veterans
#print axioms MA.Civic62.Civic.homeAdministration
#print axioms MA.Civic62.Civic.visits
#print axioms MA.Civic62.Civic.formDate
#print axioms MA.Civic62.Civic.nonparticipation
#print axioms MA.Civic62.Civic.separatePortal
#print axioms MA.Civic62.Civic.disparity
#print axioms MA.Civic62.Civic.payment
#print axioms MA.Civic62.Civic.consultation
#print axioms MA.Civic62.Civic.retaliation
#print axioms MA.Civic62.Civic.sessionLimits
#print axioms MA.Civic62.Civic.annualReports
#print axioms MA.Civic62.Civic.familyHelp
#print axioms MA.Civic62.Civic.schoolSupport
#print axioms MA.Civic62.Civic.perinatal
#print axioms MA.Civic62.Civic.differentAges
#print axioms MA.Civic62.Civic.strictMistake
#print axioms MA.Civic62.Civic.teamDeadlines
#print axioms MA.Civic62.Civic.truancy
#print axioms MA.Civic62.Civic.youth
#print axioms MA.Civic62.Civic.highwayServices
#print axioms MA.Civic62.Civic.takeover
#print axioms MA.Civic62.Civic.discontinue
#print axioms MA.Civic62.Civic.corridors
#print axioms MA.Civic62.Civic.disposal
#print axioms MA.Civic62.Civic.accessMail
#print axioms MA.Civic62.Civic.leaseTerms
#print axioms MA.Civic62.Civic.federal
#print axioms MA.Civic62.Civic.historic
#print axioms MA.Civic62.Civic.bids
#print axioms MA.Civic62.Civic.rush
#print axioms MA.Civic62.Civic.shareWorks
#print axioms MA.Civic62.Civic.vegetation
#print axioms MA.Civic62.Civic.illumination
#print axioms MA.Civic62.Civic.excavation
#print axioms MA.Civic62.Civic.capsSame
#print axioms MA.Civic62.Civic.publicClaim
#print axioms MA.Civic62.Civic.smallTown
#print axioms MA.Civic62.Civic.roadPowers
#print axioms MA.Civic62.Civic.roadsPetition
#print axioms MA.Civic62.Civic.roadHearing
#print axioms MA.Civic62.Civic.alternativesToLayout
#print axioms MA.Civic62.Civic.highwayEntry
#print axioms MA.Civic62.Civic.setback
#print axioms MA.Civic62.Civic.slope
#print axioms MA.Civic62.Civic.culvert
#print axioms MA.Civic62.Civic.inspection
#print axioms MA.Civic62.Civic.defaultTown
#print axioms MA.Civic62.Civic.roadAppeal
#print axioms MA.Civic62.Civic.privateApplication
#print axioms MA.Civic62.Civic.fourPeriods
#print axioms MA.Civic62.Civic.pipeEntry
#print axioms MA.Civic62.Civic.reversal
#print axioms MA.Civic62.Civic.unused
#print axioms MA.Civic62.Civic.snowFence
#print axioms MA.Civic62.Civic.pathsOpen
#print axioms MA.Civic62.Civic.animalCrossing
#print axioms MA.Civic62.Civic.materialsSite
#print axioms MA.Civic62.Civic.digNotice
#print axioms MA.Civic62.Civic.remark
#print axioms MA.Civic62.Civic.digPenalty
#print axioms MA.Civic62.Civic.nutrient
#print axioms MA.Civic62.Civic.deedRestricted
#print axioms MA.Civic62.Civic.plans
#print axioms MA.Civic62.Civic.planRevision
#print axioms MA.Civic62.Civic.discharge
#print axioms MA.Civic62.Civic.drains
#print axioms MA.Civic62.Civic.sanitaryOrders
#print axioms MA.Civic62.Civic.ditch
#print axioms MA.Civic62.Civic.separateWater
#print axioms MA.Civic62.Civic.plant
#print axioms MA.Civic62.Civic.excavationPermit
#print axioms MA.Civic62.Civic.daily
#print axioms MA.Civic62.Civic.plansKept
#print axioms MA.Civic62.Civic.curb
#print axioms MA.Civic62.Civic.directorRemoval
#print axioms MA.Civic62.Civic.districtInput
#print axioms MA.Civic62.Civic.technology
#print axioms MA.Civic62.Civic.planningReports
#print axioms MA.Civic62.Civic.regionalTargets
#print axioms MA.Civic62.Civic.tollPrivacy
#print axioms MA.Civic62.Civic.publicRemedy
#print axioms MA.Civic62.Civic.jointStudy
#print axioms MA.Civic62.Civic.extraUnits
#print axioms MA.Civic62.Civic.definitionScope
#print axioms MA.Civic62.Civic.routeLaw
#print axioms MA.Civic62.Civic.deputy
#print axioms MA.Civic62.Civic.vehicleData
#print axioms MA.Civic62.Civic.engineeringSeats
#print axioms MA.Civic62.Civic.engineeringPath
#print axioms MA.Civic62.Civic.mobility
#print axioms MA.Civic62.Civic.hearingExaminer
#print axioms MA.Civic62.Civic.appraisalMeetings
#print axioms MA.Civic62.Civic.regionalContract
#print axioms MA.Civic62.Civic.collisionScale
#print axioms MA.Civic62.Civic.competitive
#print axioms MA.Civic62.Civic.proposal
#print axioms MA.Civic62.Civic.localPolice
#print axioms MA.Civic62.Civic.breach
#print axioms MA.Civic62.Civic.oversight
#print axioms MA.Civic62.Civic.clauses
#print axioms MA.Civic62.Civic.unattended
#print axioms MA.Civic62.Civic.aggregateSource
#print axioms MA.Civic62.Civic.barrierWork
#print axioms MA.Civic62.Civic.contractPool
#print axioms MA.Civic62.Civic.waiver
#print axioms MA.Civic62.Civic.deputies
#print axioms MA.Civic62.Civic.restoration
#print axioms MA.Civic62.Civic.officeFiles
#print axioms MA.Civic62.Civic.agencies
#print axioms MA.Civic62.Civic.longitudinal
#print axioms MA.Civic62.Civic.inspectors
#print axioms MA.Civic62.Civic.remains
#print axioms MA.Civic62.Civic.quarterly
#print axioms MA.Civic62.Civic.omitMeeting
#print axioms MA.Civic62.Civic.advisorySeats
#print axioms MA.Civic62.Civic.militarySeats
#print axioms MA.Civic62.Civic.expenses
#print axioms MA.Civic62.Civic.representatives

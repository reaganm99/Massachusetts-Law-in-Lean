import Std
namespace MA.Health59.Health
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section36C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section38B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section38C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section7F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section100A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section100B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section100C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section100D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section101A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section17D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section38B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section44B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section74A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section1I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section40B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section52A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section75A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section77A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section90A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section90B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section11%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section1H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section7G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section9

/- Agricultural marketing. Vote counts and prior-season units in distinct denominators.
   Petition signatures use the entire affected population instead of participants. -/
def referendum (voters yes sales sold : Nat) : Prop :=
  (65*voters ≤ 100*yes ∧ 51*sales ≤ 100*sold) ∨
  (51*voters ≤ 100*yes ∧ 65*sales ≤ 100*sold)

--@ 28535 28537 | 苹果令两组比例门槛等价于两维均满51%且至少一维满65% | 麻州销售用苹果，7月1日至次年6月30日的前一季投票人销量，人数与销量正基数，另足通知及听证机会
theorem doubleGate (v y s u : Nat) : referendum v y s u ↔
    (51*v ≤ 100*y ∧ 51*s ≤ 100*u ∧ (65*v ≤ 100*y ∨ 65*s ≤ 100*u)) := by
  unfold referendum
  omega

--@ 28535 28537 | 将两支错误合取漏掉两种边界且两维64%仍不够 | 各100投票人与10000单位前季销量，单独发行门槛，不推定必须发行
theorem voteExamples : referendum 100 65 10000 5100 ∧ referendum 100 51 10000 6500 ∧
    ¬referendum 100 64 10000 6400 ∧ ¬(65*10000 ≤ 100*5100) ∧ ¬(65*100 ≤ 100*51) := by
  unfold referendum
  decide

def changeOrder (allAffected signed participating supporting : Nat) : Prop :=
  25*allAffected ≤ 100*signed ∧ 51*participating ≤ 100*supporting

--@ 28537 | 100受影响、80投票、41人赞成时20人签名只过错误分母，25人过正确强制变更门槛 | 确认适格书面请求、通知听证，未达请愿比例仍保留酌情权
theorem modifyDenominators :
    ¬changeOrder 100 20 80 41 ∧ changeOrder 80 20 80 41 ∧ changeOrder 100 25 80 41 := by
  unfold changeOrder
  decide

def agreement (approved signed : Bool) := approved && signed
def issue (notice hearing vote board : Bool) := notice && hearing && vote && board
def composition (inside outside : Nat) : Bool :=
  decide (5 ≤ inside + outside) && decide (inside + outside ≤ 9) && decide (outside ≤ 1)

--@ 28536 28544 28547 | 独立发行路径的委员会5至9席且至多一名外部代表，批准协议单独只约束签字人 | 其余产业提名、资质和构成均满足，非签字人另受有效命令不矛盾
theorem ordersApart (approved signed : Bool) :
    (agreement approved signed, issue true true true (composition 4 1)) =
      (approved && signed, true) ∧ ¬(agreement true false = true) ∧
    issue true true true (composition 8 2) = false ∧ composition 5 2 = false ∧
    composition 4 0 = false ∧ composition 9 0 = true := by decide +revert

def marketing (research promotion ancillary : Bool) := research || promotion || ancillary
def pause (seasons : Nat) (notice hearing unnecessary : Bool) :=
  notice && hearing && unnecessary && decide (0 < seasons) && decide (seasons ≤ 1)

--@ 28540 28541 28543 | 合格研究或促销项目可纳入，考量竞争品价格不自动导致暂停；连续两季超过暂停限期 | 无分级项目，附带条款限执行所必需，整季正数，价格可酌情考虑且另需确认为不必要
theorem marketPause (competitorConsidered : Bool) :
    marketing true false false = true ∧ marketing false true false = true ∧
    marketing false false false = false ∧
    (competitorConsidered && pause 1 true true false) = false ∧
    pause 1 true true true = true ∧ pause 2 true true true = false := by decide +revert

def budget (gross cost assessed : Nat) : Prop := cost ≤ assessed ∧ 100*assessed ≤ 5*gross

--@ 28538 28539 | 预算仅靠一次征评且采用销售额上限时，可覆盖成本的征额存在当且仅当销售额不少于成本二十倍 | 单一缴款人和同一命令，整数货币单位，排处理量口径，不由不等式推无权另调预算
theorem feasibleBudget (gross cost : Nat) :
    (∃ amount, budget gross cost amount) ↔ 20*cost ≤ gross := by
  unfold budget
  constructor
  · rintro ⟨amount, h⟩
    omega
  · intro h
    exact ⟨cost, by omega⟩

def depositBack (approved : Bool) (deposit ownUnused : Nat) :=
  if approved then min deposit ownUnused else 0
def trustCharge (necessary sameOrder expenseOrEnforcement : Bool) :=
  necessary && sameOrder && expenseOrEnforcement

--@ 28545 28546 28548 | 表决通过后单一申请人押金返还受本令未用余额限制，必要执法费不得转嫁另一令信托 | 正在执行且无其他分摊，诉讼费用已发生，不涉终止后过小余额例外
theorem separateTrust (own other : Nat) (h : own < 300) (j : 300 ≤ own + other) :
    depositBack true 300 own = own ∧ depositBack true 300 (own+other) = 300 ∧
    trustCharge true true true = true ∧ trustCharge true false true = false := by
  simp [depositBack, trustCharge]
  omega

def dairyRebate (balance paid past interest request : Nat) : Prop :=
  request + past ≤ paid + interest ∧ 1000000 + request ≤ balance
def dairyNotice (days : Nat) (written : Bool) := written && decide (days ≤ 90)

--@ 28560 28561 | 违约书面通知末日和非违约退款地板分别起算，余额1000100、可退200时只过100美元而不过101 | §13B(c)已获准且金额为美元，§13A从常规到期日另算，不把退款地板加到违约索赔
theorem milkPaths :
    dairyNotice 90 true = true ∧ dairyNotice 91 true = false ∧
    dairyRebate 1000100 225 35 10 100 ∧ ¬dairyRebate 1000100 225 35 10 101 := by
  unfold dairyRebate
  decide

def initialLicense (minimum cause approved lawWritten interestWritten : Bool) :=
  (!minimum || cause, minimum && !cause && approved && lawWritten && interestWritten)
def nonSeedResearch (hemp industrial research registered seedWork : Bool) :=
  (hemp && industrial && research && registered, seedWork)

--@ 28549 28550 28551 28552 | 专作工业用途且属规定研究的登记使用与种子许可分开，准发须双书面认定且不能有法定拒因 | 已确认属麻类且农业批准监督另足，仅研究不涉商业，§118(b)种子生产或分发另需许可
theorem researchReview :
    nonSeedResearch true true true true true = (true,true) ∧
    nonSeedResearch true false true true false = (false,false) ∧
    initialLicense true false true true false = (false,false) ∧
    initialLicense true true false true true = (true,false) ∧
    initialLicense true false true true true = (false,true) := by decide

def compliance (emergencyNeeded participant necessary violation process : Bool) :=
  (emergencyNeeded, participant && necessary, violation && process)
def licAppeal (fine licenseAction : Bool) (afterReceipt : Nat) :=
  (fine || licenseAction) && decide (afterReceipt ≤ 21)

--@ 28554 28555 28556 28557 | 紧急规章必要性与参与者记录查阅是独立权限；经过法定程序方触发处分选择，处分与罚金均可在收讫21日内上诉 | 规章另足30A §2，查阅限履职所需记录，受不利者向部门递交通知，处分三选一
theorem licenseReview :
    compliance false true true true false = (false,true,false) ∧
    compliance true false true true true = (true,false,true) ∧
    licAppeal false true 21 = true ∧ licAppeal true false 21 = true ∧
    licAppeal true true 22 = false := by decide

def insideStock (producer validToJuly agentWithinYear evidence dated outsider giftSaleExchange : Bool) :=
  (outsider && giftSaleExchange) ||
  (((producer && validToJuly) || agentWithinYear) && evidence && dated)

--@ 28530 28565 28566 28567 | 属苗木的草莓植株，种植者证书未满十二月但过检查后下一个7月1日失效；代理与非业者例外分支不同 | 州内，种植者证已签发、代理一年内且未撤销，证据随件，非业者仅售赠换例外
theorem stockPapers :
    insideStock true false false true true false true = false ∧
    insideStock false false true true true false true = true ∧
    insideStock false false true false true false true = false ∧
    insideStock false false false false false true true = true ∧
    insideStock false false false false false true false = false := by decide

def shipment (current report reciprocal applied : Bool) :=
  (current && report, reciprocal && applied)

--@ 28570 28579 | 互惠免检费不免州外苗木有效检验证和即时报到 | 另一州对等且协议实际适用，非独立禁运，报告含收货人及所需追加信息
theorem reciprocalFee (current report : Bool) :
    shipment current report true true = (current && report,true) ∧
    shipment true true false false = (true,false) := by decide +revert

def berry (found exercised written dispute : Bool) (days : Nat) :=
  let qualifies := found && exercised && written && decide (days ≤ 30)
  (qualifies, if qualifies && dispute then 3 else 0)

--@ 28572 28574 | 外来受害栽培浆果灌木在目的地仅查获不产生销毁补偿；实际依法销毁、按时书面申报且争议则三人裁断 | §21所涉且§23销毁法律依据已确认，从请求权发生日起，不涉其他法赔偿
theorem berryAward :
    berry true false true true 5 = (false,0) ∧ berry true true true true 30 = (true,3) ∧
    berry true true true false 30 = (true,0) ∧ berry true true true true 31 = (false,0) := by decide

def collect (sustained newNotice neglected incurred unpaid : Bool) (afterCost : Nat) :=
  sustained && newNotice && neglected && incurred && unpaid && decide (90 < afterCost)

--@ 28575 28578 | 维持后另发书面指令，逾期代治并书面确认成本后未付超过90日才过本追偿门槛 | 不从维持决定日起算，拒绝或疏忽已判定，追诉为授权
theorem nuisanceCosts :
    collect true true true true true 90 = false ∧ collect true true true true true 91 = true ∧
    collect true false true true true 200 = false := by decide

def moth (specific nursery adjoining abateDuty hindrance : Bool) (fine : Nat) :=
  let scope := !specific || nursery || adjoining
  (scope && abateDuty, scope && hindrance && decide (10 ≤ fine) && decide (fine ≤ 100))

--@ 28564 28580 28581 | 指定蛾类的非苗圃且非邻地排除§16进入和§29阻挠罚金，邻地恢复；金额含10和100 | 另足严重病害消除职务及合法阻挠事实输入，罚金额仅表示落在法定区间
theorem abatement :
    moth true false false true true 10 = (false,false) ∧
    moth true false true true true 100 = (true,true) ∧
    moth true true false true true 10 = (true,true) ∧
    moth false false false true true 101 = (true,false) := by decide

def school (teach rent endorsed inTerm : Bool) :=
  ((if teach then 20+30 else 0) + (if rent then 100 else 0), !teach || (endorsed && inTerm))

--@ 28530 28582 28583 | 兼营出租马场和有偿教学的首办费合计150，单有场所证或教员证未签名不能过教学门槛 | 含一匹出租马，教员已批准，期限至下一个3月31日且未提前撤销，仅条文金额不推收费实务
theorem instructors :
    school true true false true = (150,false) ∧ school true true true false = (150,false) ∧
    school false true false true = (100,true) ∧ school true false true true = (50,true) := by decide

def shield (spectator close unauthorized inherent racing faulty cause recklessPick : Bool) :=
  ((!spectator || close || unauthorized) && inherent && !racing && !(faulty && cause), !recklessPick)

--@ 28585 28586 | 农场兼营马术与自采时，已知器具缺陷须致伤才触发该项马术排除，自采另看恣意轻率行为 | 分别求两项屏障，马术其他参与要素及标示另足、无其他(c)项，自采另无故意恣意，排除屏障不推赔偿
theorem farmEvents :
    shield true false false true false false false false = (false,true) ∧
    shield false false false true false true false true = (true,false) ∧
    shield false false false true false true true false = (false,true) ∧
    shield false false false true true false false true = (false,false) := by decide

/- GL 128 §§7A–7F. 'Families of low income' expressly includes persons.
   The two income measures and subsistence thresholds are separate inputs. The
   child branch is fixed; the predicate is membership in the priority union. -/
def gardenPriority (surplus exercise child : Bool) (age annual net needA needF : Nat) : Prop :=
  ((65 ≤ age ∨ (surplus ∧ exercise ∧ 62 ≤ age)) ∧ annual < needA) ∨ net < needF ∨ child

--@ 28651 28653 | 仅有适合园地使用的剩地时降龄恰新增62至未满65、年收入过低而净年收入未过低、无儿童分支且实际动用裁量者 | 限园地或果园优先并集，家庭明含个人，各自生活标准可异；仅果园可用的剩地不足，62至65间最长者优待另算
theorem priorityDelta (s e child : Bool) (age annual net needA needF : Nat) :
    (gardenPriority s e child age annual net needA needF ∧
    ¬gardenPriority s false child age annual net needA needF) ↔
    (s ∧ e ∧ 62 ≤ age ∧ age < 65 ∧ annual < needA ∧ needF ≤ net ∧ ¬child) := by
  unfold gardenPriority
  cases s <;> cases e <;> cases child <;> simp <;> omega

--@ 28651 28653 | 同人同标准且净额不高于年额时，不论是否降低年龄，优先组并集均简化为家庭个人分支或儿童分支 | 只比较布尔优先资格；净额关系和同标准是另加前提，不推出实际分配不变
theorem unchangedPriority (s e child : Bool) (age annual net need : Nat) (h : net ≤ annual) :
    gardenPriority s e child age annual net need need ↔ net < need ∨ child := by
  unfold gardenPriority
  constructor
  · rintro (⟨_,hh⟩ | h₁)
    · left; omega
    · exact h₁
  · exact Or.inr

--@ 28651 28653 | 不同标准可破坏冗余，即使净额更低，年额恰等标准则又不入组 | 仅作各阈值独立的假设反例，不认定部门采用不同标准
theorem priorityContrast :
    gardenPriority true true false 63 90 85 100 80 ∧
    ¬gardenPriority true false false 63 90 85 100 80 ∧
    ¬gardenPriority true true false 63 100 85 100 80 := by
  unfold gardenPriority
  decide

def usePlan (gov inUse plan maintain rules grant breach : Bool) :=
  (gov && !inUse && plan && maintain && rules, grant && breach)
def landContract (noDate written timely harvestOver privateOffer agreed : Bool) :=
  (noDate && written && timely && harvestOver, privateOffer && agreed)

--@ 28651 28652 28654 28655 | 公益占用不属空闲公地；已发许可违约丧失与无期用地合同终止分离，私人供地须另议条件 | 无期合同已满足60日书面通知口径仍须等收获季结束，私约另承§7B免责安排
theorem gardens :
    usePlan true true true true true false false = (false,false) ∧
    usePlan true false true true true true true = (true,true) ∧
    landContract true true true false true true = (false,true) ∧
    landContract true true true true true false = (true,false) := by decide

def ruleValidity (hearing procedure conform permitsGardenSale : Bool) :=
  hearing && procedure && conform && !permitsGardenSale

--@ 28653 28656 | 即使已听证且履行30A，允许销售园地果园产品的规则仍不符合一致性条件 | conform为其他§§7A至7E一致性，不把禁售扩至农场
theorem gardenSales (hearing procedure conform : Bool) :
    ruleValidity hearing procedure conform true = false ∧
    ruleValidity true true true false = true := by decide +revert

def demo (selected willing : Bool) (flock : Nat) (directed essential cleared loss : Bool) :=
  (selected && willing, decide (20 ≤ flock), directed && essential && cleared && loss)

--@ 28670 28531 28542 | 合作示范羊场选址与自愿、20只最低存栏及合规买卖损失补偿三项分开 | 已设时按指示、必要性和健康审查，损失限业主合理补偿项，不量化使用和劳务
theorem flockCases :
    demo true true 19 true true true false = (true,false,false) ∧
    demo true true 20 true true true true = (true,true,true) ∧
    demo true true 21 true true false true = (true,true,false) := by decide

def apiary (owners fee colonies cards : Nat) (extraRequest extraReport annual : Bool) :=
  (decide (fee ≤ 5*owners), decide (cards = colonies), annual && (!extraRequest || extraReport))

--@ 28591 28595 28596 | 每人五美元上限不随群数增，检查卡逐群附，年报不能替代另请报告 | 一名登记人、全部已查，每群至多一张合格卡，另备记录，按授权制定登记规则
theorem colonyScale :
    apiary 1 10 2 1 true false true = (false,false,false) ∧
    apiary 1 5 2 2 true true true = (true,true,true) := by decide

def foodCap (prior : Nat) (mixedHoney brandedHoney noMaple mapleWord : Bool) :=
  if (mixedHoney && brandedHoney) || (noMaple && mapleWord)
  then if prior = 0 then 2000 else if prior = 1 then 5000 else 10000
  else 0

--@ 28597 28598 28600 | 混合物标蜂蜜、无枫糖浆标枫两个违规路径的行政上限分别按首、二、后次分级 | 单一违规，蜂蜜字样为品牌非配料表，不用§33或§35较低罚档，零仅无本触发
theorem misleadingBrand :
    foodCap 0 true true false false = 2000 ∧ foodCap 1 false false true true = 5000 ∧
    foodCap 2 false false true true = 10000 ∧ foodCap 3 true false false false = 0 := by decide

def exhibition (agricultural locatedMA designatedBuilding needed : Bool) :=
  (agricultural, agricultural && locatedMA, designatedBuilding && needed)

--@ 28601 28602 28603 | 促进农业的州内展会受监督、可列保存计划，但非指定馆舍不能动用该维护基金 | 仅测指定建筑和土地的必要维修用途，另足1980 c.579，不保证拨款
theorem exhibitionMoney :
    exhibition true true false true = (true,true,false) ∧
    exhibition true true true true = (true,true,true) := by decide

def extension (vocational countyCommissioner : Bool) (terms trustees staff : Nat) :=
  (!vocational && (countyCommissioner || decide (terms ≤ 2)) &&
    decide (trustees = 9) && decide (1 ≤ staff))
def volunteers (official unpaid : Bool) (aid expense : Nat) :=
  official && unpaid && decide (100*expense ≤ aid)

--@ 28606 28608 28609 | 非职农校县九名理事、一名以上指导员，非县委员理事最多连续两整届；无偿志工正式会议费至农业拨款1% | 测适用县，教育计划项目费用，选任地域等另足
theorem countyLimits :
    extension false false 3 9 1 = false ∧ extension false true 3 9 1 = true ∧
    extension false false 2 9 0 = false ∧ volunteers true true 10000 100 = true ∧
    volunteers true true 10000 101 = false := by decide

def countyBudget (suffolk : Bool) (necessary estimate thousands prepaid : Nat) :=
  if suffolk then (true, 7*thousands-prepaid) else (decide (necessary ≤ 2*estimate),0)

--@ 28610 28611 | 一般县年度估列至少认定需要的一半，Suffolk四地估值每千美元7美分并抵预缴 | 固定足额拨款、整千等值，应征合计与抵扣均美分，预缴不超本地份额
theorem countyTax :
    countyBudget false 101 50 0 0 = (false,0) ∧ countyBudget false 101 51 0 0 = (true,0) ∧
    countyBudget true 101 0 1000 500 = (true,6500) := by decide

def demonstration (town resident guided farmersClub : Bool) (applied returned : Nat) :=
  ((town || resident) && guided, farmersClub && decide (applied = 11), decide (returned = 10))

--@ 28612 28614 | 镇级示范可支持本镇居民土地上受指导的活动，参与的定期农社另有11月申领和10月反馈两个时钟 | 同一获赠刊物农社举办的示范，按年度各看月份，无先后推断
theorem farmClub :
    demonstration false true true true 11 10 = (true,true,true) ∧
    demonstration false true false true 10 11 = (false,false,false) := by decide

def fair (applied : Bool) (copies hours : Nat) (temporary inside consent ruleBroken : Bool) :=
  (applied, decide (5 ≤ copies) && decide (48 ≤ hours),
    if (temporary && inside && !consent) || ruleBroken then 20 else 0)

--@ 28613 28615 28616 28618 | 法人农社会长请求触发必要警力；规章至少5份提前48小时张贴；无许可临时设摊或另犯有效规章没收至20美元 | 会期距场不足半英里、非通常营业，张贴不足不直接推罚或规章无效，单一违规
theorem fairBooths :
    fair true 5 48 true true false false = (true,true,20) ∧
    fair false 4 60 true true true false = (false,false,0) ∧
    fair true 6 48 false false true true = (true,true,20) := by decide

def proceedings (commissioner designated brought reported : Bool) :=
  (commissioner || designated,!brought || reported)

--@ 28588 28617 | 苗木案件的授权起诉主体与农业部门年度列报结果义务相互独立 | 限§16至27适用案件，报告字段仅看已追诉案件及结果
theorem prosecutions :
    proceedings false true true false = (true,false) ∧
    proceedings false false true true = (false,true) := by decide

def trustProperty (orderFunds educationGift restricted : Bool) :=
  (orderFunds || educationGift, orderFunds && restricted)

--@ 28605 28546 | 农教赠款与营销令征款均有信托授权，仅后者在本例归入指定苹果令账户 | 不对赠款作可自由支用推论，限定无其他捐赠限制
theorem propertySources :
    trustProperty false true true = (true,false) ∧ trustProperty true false true = (true,true) := by decide

/- Feed, fertilizer, and seed. Marketing, procedure and remedies only. -/
def feedPapers (mix byCustomer otherRegistered registered invoice ordinary : Bool) :=
  let special := mix && byCustomer
  (special || otherRegistered || registered, if special then invoice else ordinary)

--@ 28619 28620 28621 28623 | 最终买方逐批指定的混合饲料免登记仍须发票标签，已有他人登记的普通品牌仍须普通标签 | 州内分销，第二输出只测§55(c)所引§53，标签输入含适用的其他信息
theorem feedPapersCases :
    feedPapers true true false false false true = (true,false) ∧
    feedPapers true true false false true false = (true,true) ∧
    feedPapers true false true false true false = (true,false) ∧
    feedPapers true false false false false true = (false,true) := by decide

def feedAction (possible added ordinary misbrand : Bool) :=
  let bad := possible && (added || ordinary)
  (bad,bad || misbrand)

--@ 28622 28624 | 非添加且通常无害的数量落在§54(1)但书，错标仍可独立触发制造分销禁止 | 只看该款与§56(a)，错标、可能致害及通常致害为外部已定事实，不评定安全
theorem feedRestricted :
    feedAction true false false true = (false,true) ∧
    feedAction true false false false = (false,false) ∧
    feedAction true true false false = (true,true) := by decide

def accessReport (feed station sentBoth violation : Bool) (requestDays beforePublication : Nat) :=
  (station,if feed then sentBoth else decide (15 ≤ beforePublication),
    feed && violation && decide (requestDays ≤ 30))

--@ 28626 28627 28641 28648 | 两类法定样品均交指定试验站；饲料结果双送并按违规后请求时限提供部分样品，肥料公布另有15日提前量 | 行政送达与机构限定；饲料登记人自收结果请求，肥料已发标签列名者，不比较检验方法
theorem productReports :
    accessReport true true true true 30 0 = (true,true,true) ∧
    accessReport true false false true 31 0 = (false,false,false) ∧
    accessReport false true false false 0 14 = (true,false,false) ∧
    accessReport false true false false 0 15 = (true,true,false) := by decide

def seizure (withinPart cause written corrected requested : Bool) (days : Nat) :=
  let order := withinPart && cause && written
  let delayed := order && !corrected && decide (30 < days)
  (order,delayed,delayed && requested)

--@ 28629 28649 | 书面停售后过30天仍不合规，分销人请求将可启动没收程序转为应启动；仅违反§59与仅违反§77分处两段授权外内 | 前者停售实体范围§§52至58，后者§§65至78，另认定为分销中违反，仅程序不推法院没收
theorem salesOrders :
    seizure false true true false true 31 = (false,false,false) ∧
    seizure true true true false false 31 = (true,true,false) ∧
    seizure true true true false true 31 = (true,true,true) ∧
    seizure true true true true true 31 = (true,false,false) := by decide

def saleFine (prior : Bool) (amount : Nat) :=
  if prior then decide (100 ≤ amount ∧ amount ≤ 500) else decide (25 ≤ amount ∧ amount ≤ 100)

--@ 28630 28650 | 饲料与肥料一般销售违规的首再罚幅唯一交点为100美元 | 各条内部比较，另足违法与程序，不跨产品合并前次
theorem sanctionIntersection (amount : Nat) :
    (saleFine false amount = true ∧ saleFine true amount = true) ↔ amount = 100 := by
  simp [saleFine]
  omega

def bulletin (advisable discloseBusiness exposeReturn : Bool) :=
  (advisable && !discloseBusiness, advisable && !discloseBusiness && !exposeReturn)

--@ 28628 28631 28658 28639 | 主管认为适宜公布的饲料与肥料报告均受申请人一般经营信息保密约束，肥料另不得由吨数申报揭露任何人的业务 | 前项饲料后项肥料，已满足其余程序，第三输入特指肥料申报
theorem reportsLimits :
    bulletin true true false = (false,false) ∧ bulletin true false true = (true,false) ∧
    bulletin true false false = (true,true) := by decide

def saleRule (necessary : Bool) (number : Nat) :=
  (necessary && decide (52 ≤ number ∧ number ≤ 62), necessary && decide (64 ≤ number ∧ number ≤ 83))

--@ 28632 28660 | 饲料与肥料销售授权的执行目标分别止于§62和§83 | 仅所列授权，对象以相应产品限定，第65A等附号另看
theorem ruleBounds :
    saleRule true 62 = (true,false) ∧ saleRule true 63 = (false,false) ∧
    saleRule true 83 = (false,true) ∧ saleRule true 84 = (false,false) := by decide

def specialSale (nonFarm licensed registered : Bool) (lbs : Nat) :=
  (if nonFarm then registered else licensed, nonFarm && decide (lbs ≤ 10))

--@ 28633 28636 28638 | 主要非农用途的专用肥采用产品登记，小包装合并收费适用于至多10磅部分 | 同品牌等级混售，以非制造商消费者为对象，第二项是每年25美元合并档而非逐包征费
theorem fertilizerWeight :
    specialSale true false true 10 = (true,true) ∧ specialSale true false true 11 = (true,false) ∧
    specialSale false false true 10 = (false,false) ∧ specialSale false true false 10 = (true,false) := by decide

def certificates (bulk delivered fixed falseWords likely : Bool) :=
  let required := if bulk then delivered else fixed
  (!required || falseWords,falseWords || likely)

--@ 28637 28645 28647 | 散装须交付时随文，容器须附签；虚假售标与足误导的证名拒发依据分开 | 普通肥料同一名称，§66信息确缺，第二输出为可拒非必拒
theorem saleCertificate :
    certificates true false true false false = (true,false) ∧
    certificates false true true false true = (false,true) ∧
    certificates false true true true false = (true,true) := by decide

def turf (covered boughtApplied authorized need newArea : Bool) :=
  covered && (boughtApplied || authorized) && !(need || newArea)

--@ 28635 | 已属非农草坪含磷肥场景时，委托施用亦受两项替代例外约束 | 需要已由土检指示，新设用途已确认，罚则仅另论违反规章
theorem turfAlternatives :
    turf true false true false false = true ∧ turf true false true true false = false ∧
    turf true true false false true = false ∧ turf true false false false false = false := by decide

def labelTransition (laterNutrient prescribed elemental : Bool) (toEffect elapsed : Nat) :=
  ((!laterNutrient || !prescribed || elemental),decide (6 ≤ toEffect),decide (elapsed < 24))

--@ 28634 28646 | NPK以外的受规保证须元素表示；保证分析规章至少六个月方生效，生效后两年内另有磷钾等值并列窗口 | 已适用要求元素表示的规章，第三项仅计磷钾额外标法的整月窗口，从生效另算
theorem labelMonths :
    labelTransition true true false 6 23 = (false,true,true) ∧
    labelTransition true true true 6 24 = (true,true,false) ∧
    labelTransition false false false 5 0 = (true,false,true) := by decide

def deficiency (units published indexValue : Nat) :=
  max (2*(units*published)) (2*indexValue)
def shortage (actualValue days : Nat) := (4*actualValue,decide (days ≤ 30))

--@ 28642 28643 28644 | 两个含量不足罚额取大不相加，按公布单位值核算；短重另按四倍并在通知后30日内支付 | 第一例双触发且单一主要成分，消费者可找到，三个月期限另算；短重为另案，不推并罚
theorem penaltiesSeparate :
    deficiency 3 20 70 = 140 ∧ deficiency 3 20 50 = 120 ∧
    shortage 60 30 = (240,true) ∧ shortage 60 31 = (240,false) := by decide

def reporting (toLicensedMixer minor bestWritten : Bool) :=
  (!toLicensedMixer,!toLicensedMixer && minor && bestWritten)

--@ 28659 28661 | 给已持适格许可的混配商自由发运与一般销售轻微违规书面警告免强制报送不同 | 仅本章发运限制，无其他独立违法；第二项要求适宜书面警告最符公共利益认定
theorem minorReferral :
    reporting true false false = (false,false) ∧ reporting false true true = (true,true) ∧
    reporting false true false = (true,false) := by decide

def seedLot (sowing processing marked representation purchaserPresent proper english : Bool) :=
  let scope := sowing && (!(processing && marked) || representation)
  (scope,scope && !(english || (purchaserPresent && proper)))

--@ 28663 28673 28674 | 播种用合规加工托运但书不免加工前的表示，普通散售从妥标容器当面取出可视为符合标签 | 只测英文姓名住址等标签分支，未另作虚假说明，标记为法定加工字样
theorem seedLabels :
    seedLot true true true false false false false = (false,false) ∧
    seedLot true true true true false false false = (true,true) ∧
    seedLot true false false false true true false = (true,false) := by decide

def seedDetails (share ounces : Nat) (peas gardenFlower : Bool) :=
  (decide (5 < share),decide (ounces ≤ if peas then 16 else 4),gardenFlower,decide (4 ≤ ounces))

--@ 28664 28665 28666 28667 | 农种成分超过5%才过此列名门槛，普通菜种小包与树种详签在4盎司边界分别含等号，豌豆到16，家用花种另依包型 | 四种独立包装对应成分名、小包日期、花种日期和树种来源字段；整数百分比，非§92
theorem seedSizes :
    seedDetails 5 4 false true = (false,true,true,true) ∧
    seedDetails 6 5 false false = (true,false,false,true) ∧
    seedDetails 7 16 true false = (true,true,false,true) := by decide

def seedMarketing (months : Nat) (falseAd : Bool) :=
  (falseAd, falseAd || decide (9 < months))

--@ 28662 28671 28672 | 标签外虚假广告既禁传播又阻隔销售，即使在默认九月窗口内 | 普通农种需检，从完成月份后计，未另定较长或较短期，不含加工例外
theorem seedOffers :
    seedMarketing 9 true = (true,true) ∧ seedMarketing 9 false = (false,false) ∧
    seedMarketing 10 false = (false,true) := by decide

def dueHearing (reasonable dayHourPlace description opportunity : Bool) :=
  reasonable && dayHourPlace && description && opportunity

--@ 28625 28675 | 主管提起饲料或种子追诉，指定时地而缺指控说明或缺听取机会均不满足程序 | 各章授权人员与指定听取人均适格，仅两条共同必要项
theorem priorNotice :
    dueHearing true true false true = false ∧ dueHearing true true true false = false ∧
    dueHearing true true true true = true := by decide

def stopOrDispose (aggrieved : Bool) (days : Nat) (courtViolation ordered opportunity : Bool) :=
  (aggrieved && decide (days ≤ 10),courtViolation && ordered && opportunity)

--@ 28676 28677 | 种子停售令入案后10日可申请上诉，另案处分前须给权利人申请更正或放行机会 | 受不利者在适格县高院，没收案件已适格起诉，不从实际收令日算
theorem lotSeizure :
    stopOrDispose true 10 true true false = (true,false) ∧ stopOrDispose true 11 true true true = (false,true) := by decide

def seedTests (resident doingBusiness officialSample specified approved ch30A : Bool) :=
  (resident || doingBusiness,officialSample && specified,approved && ch30A)

--@ 28678 28679 28680 | 居民或州内营业者可依规送样，§95官方样品指定分析结果须报告，采标准另须批准与30A | 区分私人申请、官方报告和蔬菜花种标准程序，不由送样推免收费
theorem seedRecords :
    seedTests false true false false true true = (true,false,true) ∧
    seedTests false false true true false true = (false,true,false) := by decide

def potato (generalViolation nonconforming unavailable waived : Bool) :=
  (if generalViolation then 500 else 0,
   if nonconforming && !(unavailable && waived) then 500 else 0)

--@ 28532 28533 28662 | 种薯属于农种，专条暂豁不自动消除一般虚标的500美元上限 | 无合格无病货且主管实际暂豁方排第二项，第一项独立故意虚标，无§93抗辩，分别列上限
theorem potatoRelease :
    potato true true true true = (500,0) ∧ potato false true true false = (0,500) := by decide

/- G.L. c.129. Distinguish legal analogies for access; no judgment on federal status. -/
def dogAccess (hearingBusiness actualHearingTraining accompanied raising training : Bool) :=
  (hearingBusiness && actualHearingTraining, accompanied && (raising || training))

--@ 28733 28792 28794 | 州内听力犬企业拥有并在训的犬只，业务人在实际训练中且携犬可兼入两类参照；单独携服务犬培养可只入§39F | 限已属服务犬的输入，§39D参照聋人公共设施待遇，§39F参照ADA待遇，不裁联邦独立权利
theorem hearingAccess :
    dogAccess true true true false true = (true,true) ∧
    dogAccess false false true true false = (false,true) ∧
    dogAccess true false true false false = (false,false) := by decide

def dogBusiness (professional accredited ma guard hearing : Bool) :=
  (!(professional && accredited && ma), guard, hearing)

--@ 28789 28790 28791 | 专业服务犬机构获ADI认证且总部在州内仅排宠物商店条，另营护卫犬或听力犬业务仍各看许可 | 已达到宠物店定义且无其余除外，三类均按条文到下一12月31日、未提前撤销
theorem dogLicenses :
    dogBusiness true true true false true = (false,false,true) ∧
    dogBusiness true true false true true = (true,true,true) ∧
    dogBusiness true false true true false = (true,true,false) := by decide

def dogRecords (licensee recipient collar lead : Bool) (months : Nat) :=
  (licensee && recipient,collar && lead,decide (months ≤ 3))

--@ 28791 28813 | 听力犬业务两次及时报姓名地址和亮色项圈牵带为并列义务，法定协会检查记录另有三个月 | 已许可且已提供犬；两协会授权检查者向动物卫生部门备案，不把三月移作经营期限
theorem recordsDog :
    dogRecords true false true true 3 = (false,true,true) ∧
    dogRecords true true true false 4 = (true,false,false) := by decide

def failureCap (neglect met : Bool) := if neglect && !met then 500 else 0

def nominate (accepted manager nominatedMarch transmitted approved : Bool) :=
  (if accepted then 2 else if manager then 1 else 0,
    nominatedMarch && transmitted, approved)

--@ 28746 28747 | 已采纳卫生委员会提名的镇由其取代经理，3月提名及4月前报送不同于主管批准；镇拒怠方涉每次500上限 | 有卫生委员会，第二输出为提报合规；一般任命需批准，主管补任另论，不从未批准推镇过错
theorem animalNomination :
    nominate true true true true false = (2,true,false) ∧
    nominate false true true false true = (1,false,true) ∧
    failureCap true (nominate false false false true false).2.1 = 500 ∧
    failureCap false (nominate false false false true false).2.1 = 0 := by decide

def reimbursement (appointedByDirector : Bool) (valuation compensation days : Nat) :=
  ((!appointedByDirector || decide (compensation ≤ 500)),
    if valuation < 2500000 then min 250 (compensation / 2) else 0, decide (days ≤ 90))

--@ 28748 28749 | 主管任命年薪上限500，镇估值严格低于250万方有半额至250补偿，初训按任命后90日 | 已有核准证明、年薪偶数美元，后续每两年培训另计，第一项仅查明示上限
theorem inspectorPay :
    reimbursement true 2499999 500 90 = (true,250,true) ∧
    reimbursement false 2500000 600 91 = (true,0,false) ∧
    reimbursement false 2499999 600 91 = (true,250,false) := by decide

def inspectorFiles (officialBoston ordinary prescribed electronic : Bool) (years : Nat) :=
  (!(officialBoston || ordinary) || (prescribed && electronic && decide (10 ≤ years)))

--@ 28759 28765 28758 | 波士顿正式履行职能者同负检查记录义务，法定表册须由主管数据库电子保留至少十年 | 普通检查员和波士顿职能者并列，输出为整体制度条件，不把建库责任移给个人
theorem bostonRecords :
    inspectorFiles true false true true 9 = false ∧ inspectorFiles false true true true 10 = true ∧
    inspectorFiles true false true false 11 = false := by decide

def reportingLines (location names residence annualWritten quarantineRestricted : Bool) :=
  (location && names && residence,annualWritten,quarantineRestricted)

--@ 28756 28787 28757 | 牛舍详报须姓名住址、年度报告须含§23资料，另份§24隔离通知仅送主管 | §21所涉通知已即时书面附令，区分通知与年度汇报资料，不推公共公开
theorem cattleReports :
    reportingLines true true false true true = (false,true,true) ∧
    reportingLines true true true true false = (true,true,false) := by decide

def noticeChannels (owned supervised vaccinated routine hand home posted : Bool) :=
  !(owned && supervised && vaccinated && routine) && (hand || home || posted)

--@ 28754 28755 | 警犬排除须四条件并足，否则本条可选当面、通常住所或所在场所张贴送达 | §21另足，指定警察机关所有、直接控制和§145B等为已核事实，限定§22送达路径
theorem serviceModes :
    noticeChannels true true true true true false false = false ∧
    noticeChannels true true true false false false true = true ∧
    noticeChannels false true true true false true false = true := by decide

def animalRules (governor council recorded copies published designated certified : Bool) :=
  (governor && council,recorded && copies && published,designated && certified)

--@ 28751 28808 28796 28734 | 规章批准、分部登记逐员送达与按令公布、指定书记认证副本证明资格分别判断 | 仅§2规章非个别命令，证明资格非终局且不补正批准
theorem regulationCopy :
    animalRules true false true true true true true = (false,true,true) ∧
    animalRules true true true false true true false = (true,false,false) := by decide

def assistance (requested interfering : Bool) (fine months : Nat) :=
  (requested, interfering && decide (fine ≤ 100) && decide (months ≤ 2))

--@ 28809 28810 | 合资格检查员请求时警员应协助，妨碍者并处罚金和刑期的上限独立各为100美元及两月 | 已满足合法检查权限，不推无令进入，刑罚仅查并处上界
theorem obstructing :
    assistance true true 100 2 = (true,true) ∧ assistance true true 99 3 = (true,false) ∧
    assistance false true 101 1 = (false,false) := by decide

def challenge (arbitrators : Bool) (sinceLoss sinceAward : Nat) :=
  decide ((if arbitrators then sinceAward else sinceLoss) ≤ 30)

--@ 28767 | 第60日申请损害评估，已有第30日仲裁裁决与从未仲裁的期限输出相反 | 适格争议，任命且裁决时从裁决日算，另足管辖送达
theorem compensationClock : challenge true 60 30 = true ∧ challenge false 60 0 = false ∧
    challenge true 60 31 = false := by decide

def cattleTruck (withinNov revoked leftPlate exemption bill : Bool) (months : Nat) :=
  (withinNov && !revoked && leftPlate,revoked,exemption || bill,
   exemption || decide (months ≤ 6) || bill)

--@ 28788 28797 28799 | 牛交易车辆左牌随许可至11月30日、撤证须交回；六个月牛运输须单，但接收的超过六月门槛未到 | 持证商在公路买卖运输，§39依规豁免仅移除§41项，另有签收要求
theorem cattleAge :
    cattleTruck true false true false false 6 = (true,false,false,true) ∧
    cattleTruck true false true false false 7 = (true,false,false,false) ∧
    cattleTruck true true true false true 8 = (false,true,true,true) ∧
    cattleTruck true false false true false 8 = (false,false,true,true) := by decide

def horseFees (stable : Bool) (vehicles : Nat) := (if stable then 5 else 50) + 5*vehicles

--@ 28583 28804 28805 | 已持§2B马场证只降马商许可费，车辆每辆5美元照计；两类总额恒差45 | 不含已有场证及续期，马商至下一个10月31日，非提早撤销，不涉及仅拍卖
theorem horseFeeSaving (vehicles : Nat) : horseFees true vehicles + 45 = horseFees false vehicles := by
  simp [horseFees]
  omega

def horseDocs (immediate certificate bill : Bool) :=
  (immediate || certificate,!immediate || bill)

--@ 28802 28806 28807 | 立即屠宰马进口可免§44证明但买卖公路运输须票据，独犯§47首罚上限100 | 马而非全部马类，普通进口另有合格一年内证明，罚款只按§48首犯
theorem horseDocuments :
    horseDocs true false false = (true,false) ∧ horseDocs false false true = (false,true) ∧
    (if (horseDocs true false false).2 then 0 else 100) = 100 := by decide

def licenseWindow (mmdd : Nat) := (decide (mmdd ≤ 1031), decide (mmdd ≤ 1130), decide (mmdd ≤ 1231))

--@ 28793 28804 28789 | 同年初颁发的马商、家禽拍卖、宠物店许可在11月1日及12月1日形成不同有效组合 | 分属不同业务、无豁免撤销续证，合法月日输入
theorem expiration :
    licenseWindow 1101 = (false,true,true) ∧ licenseWindow 1201 = (false,false,true) := by decide

/- Marine fisheries. The legislature displays 2025 c.73 §§44–46 as paired paragraphs.
   'Explicit' below means express wording in that particular paragraph only. -/
def amended (date : Nat) := decide (20251125 ≤ date)

def marineDefault (date : Nat) (other chapterViolation regulation : Bool) :=
  !other && (chapterViolation || (amended date && regulation))

--@ 28845 | §2第四段新增规章通道恰在无另定、规章违反且无独立章内违反时改变一般制裁明文入口 | 2025 c.73 §44，11月25日含当天，不推旧法实务免罚
theorem marineDifference (other chapterViolation regulation : Bool) :
    marineDefault 20251124 other chapterViolation regulation ≠
      marineDefault 20251125 other chapterViolation regulation ↔
      (¬other ∧ ¬chapterViolation ∧ regulation) := by decide +revert

def statistics (date : Nat) (refusal failure falseKnowing corrected : Bool) :=
  let conduct := refusal || failure || falseKnowing
  (conduct, (failure || falseKnowing) && !corrected, amended date && conduct)

--@ 28848 28845 | §21暂停交回与新证限制措辞在两日相同，明示章内违反新增；一般罚则另受另定条款限制 | 2025 c.73 §§44至45，现有证已发，另无专定罚则才测一般入口，不从旧条沉默断定无章内违反
theorem reportingRevision (r f k c : Bool) :
    (statistics 20251124 r f k c).1 = (statistics 20251125 r f k c).1 ∧
    (statistics 20251124 r f k c).2.1 = (statistics 20251125 r f k c).2.1 ∧
    (statistics 20251124 r f k c).2.2 = false ∧
    marineDefault 20251125 false (statistics 20251125 r f k c).2.2 false = (r || f || k) := by
  decide +revert

def rawLanding (date : Nat) (holder breaching : Bool) :=
  holder && !(amended date && breaching)

--@ 28922 | 商业登陆原鱼首两句的通过条件，在任意两个跨生效日日期变化当且仅当有证但违反其条件 | 2025 c.73 §46，无§§38、75及其他特项，未将新增明文禁令当作旧法全面许可
theorem landingChange (before afterDate : Nat) (holder breach : Bool)
    (h : before < 20251125) (j : 20251125 ≤ afterDate) :
    rawLanding before holder breach ≠ rawLanding afterDate holder breach ↔ (holder ∧ breach) := by
  have k : ¬20251125 ≤ before := by omega
  cases holder <;> cases breach <;> simp [rawLanding, amended, k, j]

--@ 28922 | 任意候选登陆集合在两日逐项通过结果不变，当且仅当集合不含持证违证条件组合 | 固定其他规则与事实，集合为任意二元谓词，日期直接按生效日计算
theorem landingUnchanged (pool : Bool → Bool → Prop) :
    (∀ h b, pool h b → rawLanding 20251124 h b = rawLanding 20251125 h b) ↔ ¬pool true true := by
  constructor
  · intro h k
    have impossible := h true true k
    contradiction
  · intro h x y k
    cases x <;> cases y <;> first | rfl | exact False.elim (h k)

--@ 28922 28845 | 2025年11月25日持证违反本项成为明确§80通道，专门罚条阻止直接代一般罚条 | 对照专条三年与一般两年半刑期上限，不计其他违法或并罚
theorem permitPenalty :
    rawLanding 20251124 true true = true ∧ rawLanding 20251125 true true = false ∧
    marineDefault 20251125 true true false = false ∧ (3*12 : Nat) > 2*12+6 := by decide

def annualCatch (monthly : Bool) (janDay : Nat) (refuse deliberateNeglect falseCulpable : Bool) :=
  (!monthly && decide (janDay < 31), refuse || deliberateNeglect || falseCulpable)

--@ 28864 28848 | §33年报为1月31日前，主管可改月报；单纯不交与明知故意怠报在两条暂停明文要素不同 | 不假定同一份报表；§21另作适格统计报告，§33只看知情或故意怠报、拒报、明知故意虚报
theorem separateReports :
    annualCatch false 30 false false false = (true,false) ∧
    annualCatch false 31 false false false = (false,false) ∧
    annualCatch true 10 false true false = (false,true) ∧
    (statistics 20251125 false true false false).1 = true := by decide

def fishRecords (decSale nextJan endorsed audited affidavit : Bool) (duplicateFee : Nat) :=
  (decSale && nextJan && endorsed, audited, affidavit && decide (duplicateFee = 3))

--@ 28874 28835 28860 | 12月预售须次年元旦起用且批注销售日，销毁许可簿须审计，补发遗失许可须宣誓件及3美元 | 三阶段各测本条条件，销毁补发仅为可授权，已申请
theorem licensePaper :
    fishRecords true true false true true 3 = (false,true,true) ∧
    fishRecords true true true false true 2 = (true,false,false) := by decide

def localOpening (publicHearing writtenCommission commissioner directConsent : Bool) (afterRequest : Nat)
    (timelyReply : Bool) :=
  publicHearing && writtenCommission && commissioner &&
    (directConsent || (decide (45 < afterRequest) && !timelyReply))

--@ 28836 28825 | 区域开闭已走规章程序且地方收到请求，45日内无书面答复到46日才用默示同意，不能以地方特别渔权保留条概括阻断 | §17A活动属§104除外，地方听证另足，及时回复限拒绝或另有明示同意
theorem areaDecision :
    localOpening true true true false 45 false = false ∧
    localOpening true true true false 46 false = true ∧
    localOpening true true true false 46 true = false := by decide

def emergencyWindow (declared approved noticed : Bool) (days : Nat) :=
  declared && approved && noticed && decide (days ≤ 45)

--@ 28835 28836 | 同为45日，紧急规章总期间超过45日不获此授权，地方默许须待45日经过 | 章30A通知、紧急必要及主管批准，地方沉默为另一普通程序
theorem twoFortyFives :
    emergencyWindow true true true 45 = true ∧ emergencyWindow true true true 46 = false ∧
    localOpening true true true false 46 false = true := by decide

def directorChair (appointed approved : Bool) := appointed && approved

def marinePanels (appointees years sessions : Nat) (paid : Bool) :=
  (decide (appointees = 14) && decide (years = 3) && decide (sessions ≥ 2) && !paid)

--@ 28842 28844 | 分部主任任免的咨询委员会批准与主任或代理主持的贝类小组不同，小组另委14名各三年无偿且年至少两会 | 主管任命主任，第二项只看主席另委席，类别、地域与当然成员另足
theorem boardAllocation :
    directorChair true false = false ∧ directorChair true true = true ∧
    marinePanels (1+2+1+2+3+1+2+1+1) 3 2 false = true ∧
    marinePanels 14 3 1 false = false ∧ marinePanels 14 3 2 true = false := by decide

def localAid (total priorMoney priorService stateAmount municipal : Nat) (advice : Bool) :=
  (advice && (decide (total ≤ 4*priorMoney) || decide (total ≤ 4*priorService)),
    decide (stateAmount = municipal))

--@ 28846 28847 | 一年内已投足四分之一或核定服务等值够§20配套，不等于§20A自助项目货币等额 | 两项目分别计算，§20另有书面生物学家意见，§20A年度核证拨款另足
theorem aidAlternatives :
    localAid 400 0 100 300 100 true = (true,false) ∧
    localAid 400 100 0 300 300 false = (false,true) := by decide

def sourcePollution (emergency accident authorized heated drainage : Bool) :=
  (!(emergency || accident || authorized), !(drainage || (heated && authorized)))

--@ 28850 28852 | 两条实体要素均足时，合许可的非热排放可只排§23；经有效排水批准可只排§25 | 海岸水域实害及公共健康危险等另定，无其他法，排水批准依法含必要咨询
theorem waterGates :
    sourcePollution false false true false false = (false,true) ∧
    sourcePollution false false true true false = (false,false) ∧
    sourcePollution false false false false true = (true,false) := by decide

def cityRemedies (viol23 viol25 requested : Bool) (damage fine : Nat) :=
  (if viol23 then 3*damage else 0, if viol25 then 3*damage else 0,
   requested && (viol23 || viol25), viol25 && decide (150 ≤ fine ∧ fine ≤ 5000))

--@ 28851 28853 28854 | 镇内贝类损害依各自前置条文分列三倍，受请检察长可诉，§27罚金档150至5000 | 两条损害额不相加，固定镇内非私有贝类直接因果，另有刑罚，§26限衡平管辖
theorem pollutionDamages :
    cityRemedies true false true 500 150 = (1500,0,true,false) ∧
    cityRemedies false true false 500 150 = (0,1500,false,true) ∧
    cityRemedies false true true 500 5001 = (0,1500,true,false) := by decide

def ordinaryFishAction (expressElsewhere : Bool) (months : Nat) :=
  !expressElsewhere && decide (months ≤ 12)

def coastalReview (mailDays leaseYears petitionDays offenses : Nat) :=
  (decide (21 ≤ mailDays), decide (25 ≤ leaseYears ∧ petitionDays ≤ 90), 25000*offenses)

--@ 28826 28831 | 沿海湿地令听证前21日邮知，25年承租人可收悉后90日请求审查，连续每日独算民罚上限 | 仅承租利益，§14一般一年不得取代特别期限，申请非普通追诉，单项连续违规
theorem wetlands :
    ordinaryFishAction false 12 = true ∧ ordinaryFishAction false 13 = false ∧
    ordinaryFishAction true 4 = false ∧ coastalReview 21 25 90 2 = (true,true,50000) ∧
    coastalReview 20 24 30 1 = (false,false,25000) ∧
    coastalReview 21 25 91 1 = (true,false,25000) := by decide

def chase (nh ri authorized adjacent reciprocal : Bool) :=
  (nh || ri) && authorized && adjacent && reciprocal
def localPower (coastal reserve gear ownerConsent : Bool) := coastal && reserve && gear && !ownerConsent

--@ 28833 28927 28862 | 新罕布什尔或罗德岛海域连续追捕入邻水须有对等立法，沿海镇后备警对§31未经同意使用渔具有列举授权 | 两种不同警员，分别满足原境内查获、职务及规章条件，非通用跨境权限
theorem coastalOfficers :
    chase true false true true false = false ∧ chase false true true true true = true ∧
    localPower true true true false = true ∧ localPower false true true false = false ∧
    localPower true true true true = false := by decide

def searchText (home belief reasonable sworn : Bool) :=
  (!home && belief && reasonable, !home && sworn && belief && reasonable)

--@ 28815 28928 | 住宅排除同时限制§9与§10路径，合格船舶有实际相信与合理根据而缺宣誓控告只过前者字面门槛 | 分别对警员、控告人与签发者评价；不裁宪法允许或搜查结果证据资格
theorem marineWarrant :
    searchText true true true true = (false,false) ∧
    searchText false true true false = (true,false) ∧ searchText false true true true = (true,true) := by decide

def fishEvidence (whole partOnly belief request refuse flagged contaminated preserve : Bool) :=
  ((whole || partOnly) && belief && request && refuse, flagged && contaminated, !contaminated && !preserve)

--@ 28814 28830 28829 | 部分鱼体亦属持有；合格即时出示请求遭拒可触发逮捕，已扣污染区贝类不得按普通出售 | 已有依法扣押，排§89，标记来源明确并显然来自§74片区，普通路径还受及时保存请求限制
theorem fishDisposition :
    fishEvidence false true true true true true true false = (true,true,false) ∧
    fishEvidence true false true true false false false true = (false,false,false) ∧
    fishEvidence false false true true true false false true = (false,false,false) := by decide

def tideStructure (years height : Nat) (both signed filed ch91 : Bool) :=
  (decide (years ≤ 5) && signed && filed && ch91, both && decide (6 ≤ height))

--@ 28834 28857 28861 | 潮水固定渔具地方授权至五年，双书面批准和备案另受91章约束，标号两端至少六英寸 | 港线外或无港线，双端指岸侧与海侧，号码及醒目等已足
theorem fixedGear :
    tideStructure 5 6 true true true true = (true,true) ∧
    tideStructure 5 5 true true true true = (true,false) ∧
    tideStructure 6 7 true true true true = (false,true) ∧
    tideStructure 5 7 true true false true = (false,true) := by decide

def developmentFund (required absent adjudicated : Bool) (received : Nat) :=
  if required && absent && adjudicated then received else 0

def recreational (age : Nat) (disabled charter reciprocal freeDay : Bool) :=
  (decide (16 ≤ age) && !(disabled || charter || reciprocal || freeDay),
   decide (16 ≤ age ∧ age < 60))

--@ 28838 28839 | 60岁个人可免许可费却仍可能需证，15岁免证，16岁另看法定残障、合格包船等；无证违规所收罚款归指定基金 | 成年人在非开放日休闲捕鳍鱼，无其他例外，第二项仅年龄未排许可费，不含代理费，75仅设为实际收到金额
theorem anglerAge :
    recreational 15 false false false false = (false,false) ∧
    recreational 16 false false false false = (true,true) ∧
    recreational 60 false false false false = (true,false) ∧
    recreational 16 true false false false = (false,true) ∧
    developmentFund (recreational 60 false false false false).1 true true 75 = 75 ∧
    developmentFund (recreational 15 false false false false).1 true false 0 = 0 := by decide

def launchPanel (attendance votes : Nat) :=
  decide (3 ≤ attendance ∧ attendance ≤ 5 ∧ votes ≤ attendance ∧ attendance < 2*votes)

--@ 28838 28844 | 五名休闲渔业小组满三人才有法定人数且赞成过出席者之半，不能套给另委十四人的贝类小组 | 合法召集，均须年至少两会，不推定贝类小组表决规则
theorem panelVotes :
    launchPanel 2 2 = false ∧ launchPanel 3 2 = true ∧ launchPanel 4 2 = false ∧
    launchPanel 5 3 = true ∧ launchPanel 14 8 = false := by decide

def noNet (hook allowedOther immediate alive : Bool) :=
  (hook || (allowedOther && immediate), hook || (allowedOther && immediate && alive))

--@ 28818 28819 | 鲈与西鲱法定兼捕例外均须即返，西鲱明加活体限制；两条例外不同恰在非钩且合法他捕即返但不活 | 测§100B及C文字，返回原水域，其他法规及物种特别禁令另审
theorem incidentalFish (hook other immediate alive : Bool) :
    (noNet hook other immediate alive).1 ≠ (noNet hook other immediate alive).2 ↔
      (¬hook ∧ other ∧ immediate ∧ ¬alive) := by decide +revert

def fishLengths (striped eel : Nat) (elver : Bool) :=
  (decide (striped < 16), elver || decide (eel < 9))

--@ 28817 28820 | 条纹鲈16英寸限制规章授权，鳗9英寸限制捕持且幼鳗另禁，两个结论类型不同 | 依各条长度定义，非养殖特别许可，不从最低限推现行可捕
theorem statutoryFloor :
    fishLengths 15 9 false = (true,false) ∧ fishLengths 16 8 false = (false,true) ∧
    fishLengths 16 9 true = (false,true) := by decide

def aquaculture (written separated plantApproval compliant : Bool) :=
  (written && separated,(written || plantApproval) && compliant)

--@ 28837 28823 | 鱼类养殖跨季尺寸特许须书面许可且与天然种群分离；海洋植物养殖可走书面批准但仍守规 | 两个独立申请，首输入为各自书面许可，鱼类已足许可条件，不推植物受鱼类豁免
theorem culture :
    aquaculture true false false true = (false,true) ∧
    aquaculture false false true true = (false,true) ∧
    aquaculture true true false false = (true,false) := by decide

def pond (director dep injurious unlawfulSeason : Bool) :=
  (director && dep,!injurious,!unlawfulSeason)
def passage (illegal dam mill equipment : Bool) := illegal && !(dam || mill || equipment)

--@ 28856 28841 | 私地人工潮池开挖须双批、独占权不消灭鱼种与季节限制；洄游通道清障简易程序排除水坝等 | 同一工程另位于符合条件的河段，清障限§19(1)授权，不推水坝合法
theorem flowingWater :
    pond true false false true = (false,true,false) ∧
    pond true true true false = (true,false,true) ∧
    passage true true false false = false ∧ passage true false false false = true := by decide

def reserved (disagreement referred posted improperEntry contraryFishing : Bool) :=
  (!disagreement || referred,posted && (improperEntry || contraryFishing))

--@ 28888 28840 | 管理分界争议须交专员，分界本身不能替代受保护水域张贴，已张贴违规则另论 | 限同一入海河段，已由主管划设使用，第二输出只测有告示时路径，不论无告示普通侵入
theorem boundaryNotice :
    reserved true true false false true = (true,false) ∧
    reserved true false true false true = (false,true) := by decide

def inspectionScope (gearOrCatch operatingLandingOffloading stockOrStore openPublic : Bool) :=
  (gearOrCatch && operatingLandingOffloading,stockOrStore && openPublic)

--@ 28887 | 商业船舶作业或卸载期间的渔具鱼舱检查与商店对外开放时储鱼处检查相互独立 | 已持商业许可与适格人员，限行政检查文本，不裁其他权限
theorem fishStores :
    inspectionScope true true true false = (true,false) ∧
    inspectionScope false true true true = (false,true) := by decide

def wildlife (willful detention : Bool) (unlawfulFins : Nat) :=
  (if willful && detention then 500 else 0,500*unlawfulFins,1000*unlawfulFins)

--@ 28822 28827 | 故意扣灰海豹单项罚至500，鱼翅违法逐片计，二片若全走罚金档合计1000至2000 | 两种独立案件，鱼翅已排科研许可及合法分离处置，刑罚选择不合并
theorem protectedMarine :
    wildlife true true 2 = (500,1000,2000) ∧ wildlife false true 0 = (0,0,0) := by decide

def smelt (date days : Nat) (outside evidence incidental liveRelease : Bool) :=
  (decide (315 ≤ date ∧ date ≤ 615) && !(outside && evidence), incidental && liveRelease,
    decide (days ≤ 60))

--@ 28865 28866 28867 | 胡瓜鱼3月15日至6月15日经销凭证、特定兼捕须立即活放、溪流封闭每年60日上限各自独立 | 州外来源须凭证，第二项限许可时法网捕特定他鱼，第三项限产卵期已合法张贴，非全区放行
theorem smeltSeason :
    smelt 315 60 true false true true = (true,true,true) ∧
    smelt 615 61 true true true false = (false,false,false) ∧
    smelt 616 30 false false false true = (false,false,true) := by decide

def crab (family pots written marked report : Bool) (perDay : Nat) :=
  (family && !pots && decide (perDay ≤ 50),written && marked && report)

--@ 28868 28869 | 家用可食蟹每日50只且不用笼方过豁免，绿蟹另有书面通知、统一标记和年报 | 并列不同蟹类，不把§37免证延及§37A，其他规章另审
theorem crabCategories :
    crab true false false true true 50 = (true,false) ∧
    crab true true true true true 50 = (false,true) ∧ crab true false true true false 51 = (false,false) := by decide

def noncommercial (family coResident sale first : Bool) (own shared : Nat) :=
  family && coResident && !sale && first && decide (own+shared ≤ 10)
def retrieval (normal storm ownerLicensed inspection : Bool) :=
  normal || (storm && ownerLicensed) || inspection

--@ 28870 28873 | 同户家属共用非商业证十笼合计，一户一年一证；危险风暴可由适格持证人越时收笼 | 仅罐笼自食，家属限条内列举，普通期按日出前日落后各半小时，检查另列
theorem traps :
    noncommercial true true false true 6 4 = true ∧ noncommercial true true false true 6 5 = false ∧
    noncommercial true false false true 5 0 = false ∧
    retrieval false true true false = true ∧ retrieval false true false false = false := by decide

def divingSign (tank bothSides : Bool) (height width : Nat) :=
  tank && bothSides && decide (12 ≤ height ∧ 12 ≤ width)

--@ 28871 | 单人潜捕标号除气瓶还须水面双面板，长宽各至少12英寸 | 颜色字体直立等另足，不把船载浮标尺寸代入
theorem dive :
    divingSign true true 12 12 = true ∧ divingSign true true 12 11 = false ∧
    divingSign false true 14 14 = false := by decide

def lobsterReports (omitted falsified aggregate : Bool) (fine suspended : Nat) :=
  (aggregate, (omitted || falsified) && decide (500 ≤ fine ∧ fine ≤ 1000 ∧ suspended ≤ 3))

--@ 28872 | 商捕龙虾个体数据仅可汇总披露；漏完整报表或造假可涉500至1000美元及至多三年资格暂停 | 非自动处罚，期限单位年，汇总只是必要条件
theorem lobsterReport :
    lobsterReports true false false 500 3 = (false,true) ∧
    lobsterReports false true true 1000 4 = (true,false) := by decide

def spawnException (date : Nat) (licensed authorized directions : Bool) :=
  decide (301 ≤ date ∧ date ≤ 1031) && licensed && authorized && directions
def lobsterFine (released authorized removed subsequent : Bool) :=
  if removed then (if subsequent then 2000 else 1000)
  else if released || authorized then 0 else if subsequent then 1000 else 500

--@ 28876 28877 28878 28879 | §42指定用途仍须§43逐项授权，3月1日至10月31日含端点；带卵捕获与非自然去卵的罚金上限区分 | §41立即原水活放限捕获者，§41A已证非自然去卵，单只上限，无其他例外，不推监禁
theorem lobsterExceptions :
    lobsterFine false (spawnException 301 true true true) false false = 0 ∧
    lobsterFine false (spawnException 1031 true true true) false false = 0 ∧
    lobsterFine false (spawnException 1101 true true true) false false = 500 ∧
    lobsterFine true false false true = 0 ∧ lobsterFine false false true true = 2000 := by decide

def protection (commission ch30 permit : Bool) (length minimum : Nat) :=
  (commission && ch30 && permit, decide (length < minimum))

--@ 28881 28880 | V形缺刻保护计划有批准、30A及法定缺刻人资格条件，尺寸违规另按实际最低值判 | 首项仅规定形状位置带卵雌虾纳入计划所需，第二项为销售，长度等比例，未固化1989年数值
theorem lobsterSize :
    protection true true true 330 330 = (true,false) ∧ protection true false true 329 330 = (false,true) := by decide

def voyage (superseded : Bool) (trip rolling : Nat) :=
  !superseded && (decide (100 < trip) || decide (500 < rolling + trip))

--@ 28882 | 未被取代的条文情景，非笼不超24小时航次100仍可超七日500；计划取代后不能套此条 | 仅历史或条件模型，销售登陆，不称现行有效数值
theorem earlierLimit :
    voyage false 100 400 = false ∧ voyage false 100 401 = true ∧
    voyage false 101 0 = true ∧ voyage true 101 401 = false := by decide

def carrier (federal marked knew : Bool) := (!federal && !marked,!federal && !marked && knew)
def seized (alive short known : Bool) := (alive && short,known,!(alive && short))

--@ 28884 28886 28885 28889 | 龙虾包装漏标的扣没与承运人明知要件不同；联邦过境排除；实扣活且短者释放，其余走没收并通知已知托运人 | 仅§47交运扣押，标识含适用许可号，释放与立即通知分别考察
theorem cargo :
    carrier false false false = (true,false) ∧ carrier true false true = (false,false) ∧
    seized true true true = (true,true,false) ∧ seized false true true = (false,true,true) := by decide

def retailSeafood (wholeAmerican statedNonCrab mixedCrab transportOnly soaked : Bool) :=
  (wholeAmerican,!mixedCrab || statedNonCrab,soaked && !transportOnly)

--@ 28890 28891 28929 | 龙虾肉须全为指定种，含蟹肉混合品逐项列非蟹比例，浸泡扇贝的运输承运人排除另限普通承运 | 分别是三种标签或销售规则，第三项仅持有且有运送意图，别无经营，不推豁免零售
theorem seafoodLabels :
    retailSeafood false true true false true = (false,true,true) ∧
    retailSeafood true false true true true = (true,false,false) := by decide

def alewifeLease (created nonPrivate granted stayed separateAuction : Bool) (years monthDay : Nat) :=
  ((created && nonPrivate) || (granted && !stayed)) && separateAuction &&
    decide (years ≤ 5) && decide (monthDay ≤ 615)

--@ 28930 28931 28933 | 镇建渔场与获准管控公共渔场租赁路径不同，后者遇邻镇申诉停效；鲱鱼渔场须分开公拍、最长五年、6月15日后不得经营 | 不涉受保护早期私权，分别限§93非私池与§94有效令，公告和租期终止日另足
theorem fishLease :
    alewifeLease true true false false true 5 615 = true ∧
    alewifeLease false false true true true 5 615 = false ∧
    alewifeLease false false true false true 5 616 = false ∧
    alewifeLease true true false false false 3 614 = false := by decide

def passClaim (municipality lessee : Bool) (days : Nat) :=
  !(municipality || lessee) && decide (days ≤ 30)

--@ 28932 28831 | 镇建渔场无许可阻鱼的诉期特定30日取代一般一年 | 镇或承租人许可均排本项，已实施且无其他诉因
theorem fishClaim :
    passClaim false false 30 = true ∧ passClaim false false 31 = false ∧
    passClaim false true 27 = false ∧ ordinaryFishAction true 2 = false := by decide

/- Shellfish. Reconstruction of the two readings does not decide which controls. -/
def meeting (places days : Nat) (localPress published attended : Bool) :=
  decide (3 ≤ places) && decide (10 ≤ days) && (!localPress || published) && attended

def renewal (narrow : Bool) (monthsLeft years : Nat) (process : Bool) :=
  process && decide (0 < monthsLeft ∧ monthsLeft ≤ 24) && decide (0 < years ∧ years ≤ 15) &&
    (!narrow || decide (years ≤ 10))

--@ 28897 28898 28901 | 续准按§57类似期限十年并限与§58专门十五年两读，差异恰为程序齐、届满前两年窗口且请求11至15整年 | 只测近期首证届满的续期时长，整月窗口，其他适用初许可条件另足，非请求权
theorem renewalDelta (months years : Nat) (proc : Bool) :
    (renewal false months years proc ∧ ¬renewal true months years proc) ↔
    (proc ∧ 0 < months ∧ months ≤ 24 ∧ 10 < years ∧ years ≤ 15) := by
  cases proc <;> simp [renewal] <;> omega

--@ 28897 28898 28901 | 仍余12个月、公告3处提前10日、当地有报且刊载并听证，续15年分歧；公告缺失两读均不过 | 其他材料和公告内容齐备；§58适用原程序以合适者为限，§60明列续准
theorem fifteenYears :
    renewal false 12 15 (meeting 3 10 true true true) = true ∧
    renewal true 12 15 (meeting 3 10 true true true) = false ∧
    renewal false 12 15 (meeting 3 10 true false true) = false ∧
    renewal true 12 15 (meeting 3 10 true false true) = false := by decide

def multipleTerms (plural renewedAlready : Bool) (years : Nat) :=
  (plural || !renewedAlready) && decide (0 < years ∧ years ≤ 15)

--@ 28898 | 在相同15年单期限口径下，1986年前单次读法与可多次续准仅在已有续期且本次时长合格时分开 | Rose案第39至40页的旧法讨论及1986 c.692；不读成单期无上限，不处理转名
theorem successive (prior : Bool) (years : Nat) :
    multipleTerms true prior years ≠ multipleTerms false prior years ↔
      (prior ∧ 0 < years ∧ years ≤ 15) := by
  cases prior <;> simp [multipleTerms]

def shellIssue (survey plans approved certificate closedRecently : Bool) (days : Nat) :=
  (survey && plans && approved && certificate && !closedRecently, decide (days ≤ 60))

--@ 28894 28897 28899 | 有申请测绘且获批准，仍须无重大不利影响认证，市镇培育闭季结束未满两年不能发证；60日书面决定另判 | 完整书面材料、§60另足，决定含拒绝，不从逾期推出默许，闭季最长三年
theorem areaLicense :
    shellIssue true true true true true 60 = (false,true) ∧
    shellIssue true true true false false 61 = (false,false) ∧
    shellIssue true true true true false 60 = (true,true) := by decide

def shellPermit (nameOfBody vote oneMember clerk recorded : Bool) :=
  (nameOfBody && vote && (oneMember || clerk),recorded)

--@ 28892 28893 | 地方获权签发的采贝许可，经表决可由一名成员或书记签字，登记另负 | 仅简式签署路径，许可仍须机关名义，非养殖牌照
theorem permitStyle :
    shellPermit true true false true false = (true,false) ∧
    shellPermit true true true false true = (true,true) ∧
    shellPermit false true true false true = (false,true) := by decide

def alienPermit (newBedford : Bool) (town county commercial : Nat) :=
  newBedford || decide (5 ≤ town) || (decide (5 ≤ county) && decide (5 ≤ commercial))

--@ 28895 | 商业采贝§55文字中New Bedford排除、连续当地五年、县五年并在其地商业采贝五年是不同分支 | 固定条文所谓alien，申请前紧接完整年，纯历史或印本文义，不判合宪、执行或准发
theorem residenceBranches :
    alienPermit true 0 0 0 = true ∧ alienPermit false 4 5 4 = false ∧
    alienPermit false 4 5 5 = true ∧ alienPermit false 5 5 0 = true := by decide

def localShell (licensed accompanying assisted joint otherEqual : Bool) :=
  (licensed && accompanying && !assisted,!joint || otherEqual)

--@ 28892 28896 | 单陪同持证者或代驾未参与协助免地方许可，共有渔业行使控制权仍须给其他共有市镇公民同等待遇 | 陪同含合格代驾，排其他主动行为，仅本条市镇许可
theorem aboard :
    localShell true true false true false = (true,false) ∧
    localShell true true true true true = (false,true) := by decide

def marker (maintained deliberate : Bool) (height loss costs : Nat) :=
  (!maintained || decide (height < 2), if deliberate then 2*loss + costs else 0)

--@ 28902 28907 | 界标号码至少两英寸并合理维持，否则可撤；第三人故意毁标另负双倍及费用 | 专门标记合格与独立侵害分开，受害许可人损失确定
theorem shellBoundaries :
    marker true true 2 100 40 = (false,240) ∧ marker true false 1 100 40 = (true,0) := by decide

def registration (initial entered : Bool) (paid day : Nat) :=
  let fee := if initial then 5 else 1
  (fee,decide (day ≤ 30),decide (fee ≤ paid) && entered)
def acreage (whole : Nat) (fraction : Bool) (rate late : Nat) :=
  (decide (5 ≤ rate ∧ rate ≤ 25),rate * (whole + if fraction then 1 else 0),decide (6 < late))

--@ 28903 28905 | 初发记录及成本5美元、转让记录1美元，付款并登记才生效；年度零头英亩亦按整数，拖欠超过六月丧失 | paid为已缴指定项目，首项按发证后30日；late为仍未缴年度费的完整逾期月，非迟缴复效
theorem shellFees :
    registration true false 5 30 = (5,true,false) ∧ registration false true 1 30 = (1,true,true) ∧
    acreage 1 true 25 7 = (true,50,true) ∧ acreage 2 false 26 3 = (false,52,false) := by decide

def shellTrespass (consent otherAuthority dredge night holder : Bool) (loss : Nat) :=
  (if !consent && !otherAuthority then 3*loss else 0,
   !consent && dredge,night,night && holder)

--@ 28904 28908 28909 | 有效区内采贝未同意且无他权源的三倍求偿、未同意用工具禁令与夜间绝对时段分列，持证人自身夜间亦涉丧失 | 已实际采挖，夜为日落半小时后至日出半小时前，首项另排法定授权，未重复加§57
theorem exclusiveShell :
    shellTrespass false false true false false 100 = (300,true,false,false) ∧
    shellTrespass true false true true true 100 = (0,false,true,true) := by decide

def permitReturn (mmdd below : Nat) (director municipality oath prescribed : Bool) :=
  (decide (mmdd ≤ 228) && director && municipality && oath, prescribed && decide (3 ≤ below))

--@ 28906 | 每年2月28日前含当日宣誓双报，另定年产值连续三年未达标可致丧失 | 合法月日，below为定标后连续年数，非当然没收
theorem threeYears :
    permitReturn 228 2 true true true true = (true,false) ∧
    permitReturn 229 3 true false true true = (false,true) ∧
    permitReturn 301 5 true true true false = (false,false) := by decide

def seedLimit (seed total : Nat) (replant unavoidable : Bool) :=
  (decide (20*seed > total) && !replant,unavoidable && decide (20*seed ≤ total))

--@ 28911 28912 | 特定未达尺寸贝类超过5%且无回植许可与扇贝拣后难免残留至5%的两种口径在边界不同 | 前项适用§2，后项只测出售持有例外；各以适用批次或剩余总量为分母
theorem fivePercent :
    seedLimit 5 100 false true = (false,true) ∧ seedLimit 6 100 false true = (true,false) ∧
    seedLimit 6 100 true true = (false,false) := by decide

def summerScallop (storm strandedAuthorized petition investigation director localPermit resident : Bool) :=
  (storm && strandedAuthorized) || (petition && investigation && director && localPermit && resident)

--@ 28912 28913 28915 | 7月普通禁采期的成贝可有风潮搁浅特别授权或异常情形临时本地居民许可两条通道 | 指定地原床冲离并认定不能存活，另一支有权调查认定且时间数量内，不推幼贝可售
theorem harvestSeason :
    summerScallop true true false false false false false = true ∧
    summerScallop false false true true true true true = true ∧
    summerScallop false false true true true true false = false := by decide

def contaminated (specific listed ordinaryProcedure emergency safe ended : Bool) (days : Nat) :=
  let covered := !specific || listed
  (covered && ordinaryProcedure,covered && emergency && !(safe && ended),decide (days ≤ 30))

--@ 28916 28917 | 紧急认定不等待常规公告，30日是启动复查期限，解除须安全结论和原机关声明；扇贝海螺均须特别列入 | 充分事实外给，第三输出仅时限，逾期不推当然解除，常规程序含定界刊发备案等
theorem emergencyClosure :
    contaminated false false false true true false 31 = (false,true,false) ∧
    contaminated true false true true false false 1 = (false,false,true) ∧
    contaminated true true true true true true 30 = (true,false,true) := by decide

def controlledLot (permit approved director accepts user : Bool) :=
  (permit && approved, director && accepts, user)

--@ 28918 28919 28920 | §74指定区书面许可后拟食用仍须认可处理，州厂接收由主任或代表控制，服务使用者另负年定收费 | 第二项指主管同意接收第一步，公共卫生规则另足，实际使用触发，不推许可保证接收
theorem shellPlant :
    controlledLot true false true true true = (false,true,true) ∧
    controlledLot true true true false false = (true,false,false) := by decide

def interstateShell (area74 common certified transit source date number nameAddress : Bool) (days : Nat) :=
  (area74 || common || (certified && transit),
    area74 || (source && date && (number || nameAddress) && decide (60 ≤ days)))

--@ 28923 28924 | 州外食贝州内运送的普通承运人例外不免经销收货标签与60日记录，§74污染区另排两条 | 普通未加工批，运输与收货两主体，排除仅指本两条，不代表准售
theorem carriers :
    interstateShell false true false false true true false true 59 = (true,false) ∧
    interstateShell false false false false true true true false 60 = (false,true) ∧
    interstateShell true false false false false false false false 0 = (true,true) := by decide

def permitCharges (externalAgent authorized : Bool) (length fee cents : Nat) :=
  (if length ≥ 100 then 3 else if length ≥ 60 then 2 else 1,
    if externalAgent && authorized && decide (cents ≤ 150) then 100*fee+cents else 100*fee)

--@ 28925 28835 | §83渔船按整英尺分三档，获授权非州雇员代售每证至多另收150美分 | 以给定类别基费美元试算，不从超额推自动免收，输出仅加合法请求额
theorem boatFees :
    permitCharges true true 59 20 150 = (1,2150) ∧ permitCharges false true 60 20 150 = (2,2000) ∧
    permitCharges true true 100 20 151 = (3,2000) := by decide

def constable (course other cause demand refused : Bool) (term : Nat) :=
  ((course || other) && decide (term = 3),cause && demand && refused)

--@ 28935 | 认证培训为资质充分路径，三年任期；有因要求出示遭拒方入无令逮捕授权 | 限沿海贝类执达员，另有训练经验亦可适格，不裁宪法问题
theorem marineTraining :
    constable true false true true false 3 = (true,false) ∧ constable false true true true true 3 = (true,true) := by decide

/- Conservation and interstate compacts. -/
def oldArtifact (reasonable : Bool) (made : Nat) := reasonable && decide (made < 19730101)
def specialLot (owned separate finalPlan endorsed : Bool) (sqft acres : Nat) :=
  owned && separate && (finalPlan || endorsed) && decide (sqft ≤ 3000 ∧ 3 ≤ acres)

--@ 29072 29073 | 古物须可合理认定早于1973元旦，单户房地块例外则看1990元旦所有、独立及两种图则 | 前者仅濒危种古物列举行为，后者另足近道单车道等，限本章例外
theorem historicLimits :
    oldArtifact true 19721231 = true ∧ oldArtifact true 19730101 = false ∧
    specialLot true true false true 3000 3 = true ∧ specialLot true true true false 3001 4 = false ∧
    specialLot true false true true 2500 5 = false := by decide

def habitat (designated important hearing certified : Bool) (lead appeal : Nat) :=
  (designated && important, hearing && certified && decide (30 ≤ lead),decide (appeal ≤ 21))

--@ 29071 29074 | 关键栖息地要有法定划定，重要特征不足替代；听证挂号通知提前30日，划定后21日内可申诉 | 受影响登记所有人，按法定certified mail，申诉收件人及送达方式另足，不等同其他保护区
theorem conservationNotice :
    habitat false true true true 29 21 = (false,false,true) ∧
    habitat true true true true 30 22 = (true,true,false) := by decide

def wildlifeCivil (individuals assessments fees : Nat) :=
  (10000*individuals,assessments+fees)

--@ 29076 29077 | 逐个动植物独立违法的民事评定上限与实际入基金的评定款加审查费不同 | 每个体仅一次禁止行为，均已由州收讫，无其他罚款，不以法定上限代实收
theorem speciesFund (items assessments fees : Nat) :
    (wildlifeCivil (items+1) assessments fees).1 = (wildlifeCivil items assessments fees).1 + 10000 ∧
    (wildlifeCivil items assessments (fees+1)).2 = (wildlifeCivil items assessments fees).2 + 1 := by
  simp [wildlifeCivil]
  omega

def collateralFree (home participating agreed prohibited proof : Bool) :=
  home && participating && agreed && !prohibited && proof

--@ 29081 29082 29083 | 主要居所在缔约州、签发时本人承诺且未被禁止并有充分身份证明才用同等待遇免保证路径 | §2(b)(iii)不延误政策须读§4(b)例外，不因排除自动羁押
theorem wildlifeCitation :
    collateralFree true true true false true = true ∧
    collateralFree true true true true true = false ∧
    collateralFree true true true false false = false := by decide

def compactRecognition (foreignSuspension localEquivalent maListed reported outstanding : Bool) :=
  (reported && outstanding && localEquivalent && maListed,foreignSuspension)

--@ 29078 29084 29085 | §5不履行报告的州内暂停必须过本州对应门槛；§6可承认外州既存暂停不以本地同违法为必要 | 麻州已入约假设，§1限定按§5的行动；§6只列任意承认授权的窄读，不推已采取或能避开其他州法
theorem optionalRecognition :
    compactRecognition true false false true true = (false,true) ∧
    compactRecognition false true true true true = (true,false) ∧
    compactRecognition false true true true false = (false,false) := by decide

def independentState (usOrCanada active listed notice heard authority : Bool) :=
  usOrCanada && active && listed && notice && heard && authority

--@ 29086 29066 | 公约保留本州独立权；美国或加拿大另一辖区同类禁权存续且主管经通知和听取机会认定列举违法时本州也禁发 | 只依c.131 §90A，设无公约明文抵触，不要求对方已入约，heard指机会
theorem foreignLicense :
    independentState true true true true true true = true ∧
    independentState true true true true false true = false ∧
    independentState true true false true true true = false := by decide

def compactVote (states attendance favorable : Nat) : Prop :=
  states < 2*attendance ∧ states < 2*favorable

--@ 29087 | 各州一票且赞成数不超出席州数时，全体票绝对多数已经蕴含出席州过半；不能改为到会多数 | 代表合法，替补经书面通知，仅会议表决门槛
theorem compactMajority (states attendance yes : Nat) (h : yes ≤ attendance) :
    (compactVote states attendance yes ↔ states < 2*yes) ∧
    (2*3 > 5 ∧ ¬compactVote 8 5 3) := by
  unfold compactVote
  omega

def membership (states notice : Nat) (joining : Bool) :=
  decide (2 ≤ states) && decide ((if joining then 60 else 90) ≤ notice)

def compactSurvives (parties : Nat) (withdrawn oneStateInvalid severableInIssue : Bool) :=
  (decide (2 ≤ parties), !withdrawn && (!oneStateInvalid || severableInIssue))

--@ 29088 29080 | 公约两州即足生效，加入通知60日与退出90日不同，退出或个别州违宪均不使其他州间当然失效 | 固定至少两其他缔约州、足式通知，违宪仅个别州法律，未裁本州其他部分可分性
theorem compactTimes :
    membership 2 60 true = true ∧ membership 2 60 false = false ∧
    membership 2 90 false = true ∧ membership 1 100 true = false ∧
    compactSurvives 3 true false true = (true,false) ∧
    compactSurvives 3 false true false = (true,false) ∧
    compactSurvives 3 false true true = (true,true) := by decide

def repeated (counts animals yearsSince : Nat) (species exception : Bool) :=
  let triggered := species && decide (3 ≤ counts ∧ 3 ≤ animals)
  (triggered,triggered && !exception && decide (yearsSince < 10))

--@ 29067 29068 | 10年三罪三只的加重与其后至少10年证照限制不同于一般两年追诉期 | 仅列举物种和四条罪的有效定罪，§23证类除外，期满不推必发
theorem repeatClocks :
    repeated 3 2 0 true false = (false,false) ∧ repeated 3 3 9 true false = (true,true) ∧
    repeated 3 3 9 true true = (true,false) ∧ repeated 4 4 10 true false = (true,false) ∧
    decide (25 ≤ 2*12) = false := by decide

/- State wildlife boards, procedure and licenses. -/
def managementBoard (district outside qualifiedFarm years : Nat) (biologist : Bool) :=
  decide (district = 5 ∧ outside = 2 ∧ 1 ≤ qualifiedFarm ∧ years = 5) && biologist
def boardCost (used requested : Nat) := min requested (3000-used)

--@ 28958 28961 | 五区各一、两名全州席，农民条件落在分区席、全州含生物学家，报销年度3000为全体总额 | 农民自有地实际五年，按已付确定余额，仅必要实际费用且有资金，非确定超额分配顺序
theorem boardMembers :
    managementBoard 5 2 1 5 true = true ∧ managementBoard 5 2 0 5 true = false ∧
    managementBoard 5 2 1 5 false = false ∧ boardCost 2750 500 = 250 := by decide

def vacancy (consecutive noticeDays : Nat) (sickCertified dualFiled hearing consent : Bool) :=
  let ground := decide (3 ≤ consecutive) && !sickCertified
  (ground && dualFiled,ground && decide (21 ≤ noticeDays) && hearing && consent)

--@ 28959 | 无医生证明连续缺席三次，主席向两处认证备案的视为空缺与一般免职听证21日前送指控要件可分离 | 两项各按明文条件独立观察，不断言是否仍须一般听证
theorem officeLoss :
    vacancy 3 20 false true false true = (true,false) ∧
    vacancy 3 21 false false true true = (false,true) ∧
    vacancy 4 22 true true true true = (false,false) := by decide

def officials (board director approval training : Bool) :=
  (board && training,director && approval && training)
def wildlifeReports (fiscal request : Nat) := (decide (fiscal ≤ 90), decide (request ≤ 15))

--@ 28963 28965 | 主任由委员会任命，局主管须主任任命并委员会批准，均须训练经验 | 任职资格输入分别就候选人核实，此例设相同，均不适用31章一般程序
theorem appointments :
    officials true true false true = (true,false) ∧
    officials false true true true = (false,true) ∧ officials true true true false = (false,false) := by decide

--@ 28964 28966 | 主任财年报告90日与农业地鹿害答复15日不同，前者从财年终、后者从收到请求 | 合§61A土地和鹿或驼鹿损害，答复非必须补偿
theorem directorDeadlines :
    wildlifeReports 90 16 = (true,false) ∧ wildlifeReports 91 15 = (false,true) := by decide

def preserve (qualified hearing filed reasons plan council : Bool) :=
  qualified && hearing && filed && reasons && plan && council
def release (constitutional consulted considered : Bool) := constitutional && consulted && considered

--@ 28939 28941 28942 | 州有地列保护区须30A听证、载理由计划的奉献声明，实施咨询委员会；解除另须宪法及主管部门咨询考量 | 只测所述必要项，不由程序齐备推已解除，土地主管部门存在
theorem preserveProgram :
    preserve true true true true false true = false ∧
    preserve true true true true true true = true ∧ release false true true = false ∧
    release true true true = true := by decide

def councilComposition (advisors ecologists lay : Nat) := decide (advisors = 4 ∧ ecologists = 2 ∧ lay = 1)
def advisory (board trained knowledge favor : Nat) :=
  decide (board = 1 ∧ trained = 3 ∧ knowledge = 3 ∧ 7 < 2*favor)

--@ 28940 29025 | 两个七人组织的席别不同，保护区理事会四名来自咨询委员会，后者按全体过半选主席 | 限名额和有效赞成数，首届分期与任命批准另足
theorem sevenSeats :
    councilComposition 4 2 1 = true ∧ councilComposition 3 3 1 = false ∧
    advisory 1 3 3 3 = false ∧ advisory 1 3 3 4 = true := by decide

def wildlifeTrust (legislature principalAllowed : Bool) (income principal required : Nat) :=
  legislature || decide (required ≤ income + if principalAllowed then principal else 0)
def useRules (ownerConsent agency governor : Bool) := ownerConsent && agency && governor

--@ 29039 29052 | 野保地信托未经立法批准不得承诺超过信托允许本金与收益，业主同意控制路径下使用规章另须主管同意和州长批准 | 不涉购买租赁等其他控制路径，信托已获州长同意
theorem sanctuaryUse :
    wildlifeTrust false false 5 10 6 = false ∧ wildlifeTrust false true 5 10 15 = true ∧
    useRules true true false = false ∧ useRules true true true = true := by decide

def sanctuary (generalPosting publication federal written : Bool) (spacing : Nat) :=
  (generalPosting && publication,!(federal && written),decide (300 < spacing))

--@ 29064 28938 28999 | §9设令公告张贴与§10边界300英尺告示缺漏抗辩分开，另有§4(2)书面授权受联邦法限制 | 每周刊登连续两周且其余手续另足，间距超标设构成未依法告示，不推设令无效
theorem sanctuaryDefense :
    sanctuary true true true false 301 = (true,true,true) ∧
    sanctuary true true true true 300 = (true,false,false) ∧
    sanctuary true true false true 300 = (true,true,false) := by decide

def feeStamp (exempt free issuedWithResident : Bool) :=
  if exempt || free || issuedWithResident then 0 else 5
def fishingCost (age : Nat) := feeStamp (decide (age < 15)) false false

--@ 28943 28946 28838 | 内陆垂钓未满15岁免证及印花，假设15岁首次有偿许可需5美元印花时海岸休闲鳍鱼仍免证 | 其他许可豁免均排，另测免费证或随当前居民证已购，不把示例有偿当实务收费
theorem differentAges :
    fishingCost 14 = 0 ∧ fishingCost 15 = 5 ∧ feeStamp false true false = 0 ∧
    feeStamp false false true = 0 ∧ (recreational 15 false false false false).1 = false := by decide

def classroom (course held : Bool) (issued : Nat) := course || (held && decide (issued < 20070101))

--@ 28943 28947 | 成年狩猎申请提出完成课程或2007元旦以前持证，元旦当日首次持证不能走旧证路径 | 仅§14首句及§11合规证明，不涉青少年或其他特例
theorem hunterEducation :
    classroom false true 20061231 = true ∧ classroom false true 20070101 = false ∧
    classroom true false 0 = true := by decide

def fishingLand (domiciled principal club bordering named conspicuous permission : Bool) :=
  (domiciled && principal && !club && bordering,named && conspicuous && !permission)

--@ 28945 28994 28640 | 农地毗邻水域执照例外不废止入地限制，张贴禁令须署名醒目；土地业主申请防侵告示副本价格不得低于成本 | 第一项假定合法居民家人举证，第二项另看涉入之张贴私地，副本印制不视为已有效张贴
theorem landNotices :
    fishingLand true true false true true true false = (true,true) ∧
    fishingLand true true false true false true false = (true,false) ∧
    decide (100 ≤ (99 : Nat)) = false := by decide

def courtesy (reciprocal governor issued : Bool) := reciprocal && governor && issued
def duplicateLicense (loss affidavit toDirector notIssuer statement : Bool) :=
  loss && affidavit && (!(toDirector && notIssuer) || statement)

--@ 28948 28949 | 他州行政官员互惠赠证需批准且实际持有；一般丢证补发需宣誓，向非原发主任申请加原发说明 | 分列资格与补发的一般证件路径，另足补发费，不涉及遗失虚报
theorem certificateCases :
    courtesy false true true = false ∧ courtesy true true true = true ∧
    duplicateLicense true true true true false = false ∧ duplicateLicense true true true false false = true := by decide

def clerkRevenue (paid : Bool) := if paid then (50,100) else (0,0)
def optOut (sent received : Nat) := decide (701 ≤ sent ∧ sent ≤ received ∧ received ≤ 731)

--@ 28950 28951 28952 | 镇书记普通收费证可从证费留50美分并另收市政100美分，免费证均零；停售通知7月底前须到达 | 无另定，寄发与到达均当年，停售影响次年计划，不把未通知解释成强制出售
theorem townIssuer :
    clerkRevenue true = (50,100) ∧ clerkRevenue false = (0,0) ∧
    optOut 701 731 = true ∧ optOut 731 801 = false := by decide

def licensingOffice (authorized nonState bondOK logTime : Bool) :=
  authorized && (!nonState || bondOK) && logTime
def licenseExpiry (short assigned inYear : Bool) := if short then assigned else inYear

--@ 28944 28953 28990 28943 | 受权非州雇员经营场所发证须担保及记录日期时间；连续短期证以指定日为准，不能延至年底 | bondOK为6000美元合格保证，年度证无特别期限，含12月预售仅看生效年度
theorem licenseDuration :
    licensingOffice true true false true = false ∧ licensingOffice true true true true = true ∧
    licenseExpiry true false true = false ∧ licenseExpiry false false true = true := by decide

def displayDuty (automated carries visible : Bool) := carries && (automated || visible)
def legacyCarry (definite : Bool) (prior : Nat) :=
  if !definite || 2 ≤ prior then 3 else if prior = 1 then 2 else 1

--@ 28944 28992 28993 | 自动系统后随身携证不要求外露；旧制未携佩但确证有效时首报、二停30日、其后适用§34 | 旧制序码1报告2暂停3一般路径，另足判罚条件，未认定自动系统实际启用日
theorem automatedWear :
    displayDuty true true false = true ∧ displayDuty false true false = false ∧
    displayDuty true false false = false ∧ legacyCarry true 0 = 1 ∧
    legacyCarry true 1 = 2 ∧ legacyCarry true 2 = 3 := by decide

def voided (forged possessed convicted excluded : Bool) :=
  (forged && possessed,forged && possessed && convicted && !excluded)

--@ 28991 28992 | 持伪造证件即入禁止，§34判后证件失效仍排特列§23证 | 假设因§33定罪，无其他处置，本例只问被告另持的真实证件
theorem falsePapers :
    voided true true false false = (true,false) ∧ voided true true true false = (true,true) ∧
    voided true true true true = (true,false) := by decide

def ledgers (sold stamps interest : Nat) := (sold+stamps,interest)
def caseFunds (stateOfficer : Bool) (evenHalf : Nat) :=
  if stateOfficer then (0,0,2*evenHalf) else (evenHalf,evenHalf,0)

--@ 28984 28985 28986 28987 | 内陆基金内购地子目列每证1元和印花收入、利息归总基金；罚没一般县镇平分，受州薪控告人则归州基金 | 仅指定证种，印花为实收美元；half为总额一半，独立于许可账，不推利息指定给子目
theorem wildAccounts :
    ledgers 5 20 3 = (25,3) ∧ caseFunds true 60 = (0,0,120) ∧ caseFunds false 60 = (60,60,0) := by decide

def annualWindow (statuteForbids : Bool) (days fee : Nat) :=
  !statuteForbids && decide (days = 2 ∧ fee = 0)

--@ 29012 | 截瘫者年度特别许可两天且免费，其他法禁猎区域不能用该规定突破 | 仅该特别安排，指定地区和日期其余条件已足
theorem accommodation :
    annualWindow false 2 0 = true ∧ annualWindow true 2 0 = false ∧ annualWindow false 2 1 = false := by decide

def trial (months : Nat) (paid buildings staff provided : Bool) :=
  (decide (6 ≤ months) && paid, buildings || staff || provided)
def preserveArea (oneParcel : Bool) (acres : Nat) := oneParcel && decide (100 ≤ acres ∧ acres ≤ 500)

--@ 28968 28969 28989 | 社团连续六个月居住条件、使用分部资源的另行许可触发与商业猎场单地块100至500英亩不同 | 分列活动许可，不从场地条件推参与者豁免；社团成员均属公民，建筑人员按主任认定
theorem activitySites :
    trial 6 true false true false = (true,true) ∧ trial 5 true false false false = (false,false) ∧
    preserveArea true 100 = true ∧ preserveArea false 500 = false ∧ preserveArea true 501 = false := by decide

def traveling (covered act sameResident movie permitted exhibition veterinary transferResident : Bool) :=
  covered && act && !(sameResident || (movie && permitted && !exhibition) || veterinary || transferResident)

--@ 28957 | 巡演涵盖动物的取景例外须制作公司与许可俱足且无公开活体展，定居转运另排 | 仅§19C(b)(c)，其余运输表演定义外给，不扩大解释(d)的章内罚词
theorem performances :
    traveling true true false true true false false false = false ∧
    traveling true true false true true true false false = true ∧
    traveling true true false false false false false true = false := by decide

def reportEffective (filed : Bool) (reportDate event : Nat) :=
  decide (20190601 ≤ event) || (filed && decide (reportDate ≤ event))

--@ 28956 | 报告提交提前触发，逾期则2019年6月1日兜底生效 | 合格报告提交指全部规定收件人，不断定实际日期，合法年月日输入
theorem fallback (filed : Bool) (reportDate event : Nat) (h : 20190601 ≤ event) :
    reportEffective filed reportDate event = true := by simp [reportEffective,h]

def farmPermit (farmer crops livestock : Bool) (checks : Nat) :=
  (farmer && (crops || livestock),decide (2 ≤ checks))

--@ 28568 28996 | 符合§1A如奶业的申请人，农作物损害或牲畜健康危险可分别支持特别许可，另须日检两次 | 危险来自鸟类，其他标识申请条件另足，第二项为获准后最低频次，不判实际处置
theorem farmOwner :
    farmPermit true false true 1 = (true,false) ∧ farmPermit true true false 2 = (true,true) ∧
    farmPermit false true true 2 = (false,true) := by decide

def deerSale (lawful reported furTax : Bool) :=
  (lawful && reported && furTax, lawful && reported)
def buyers (resident : Bool) (months : Nat) (established citizen : Bool) :=
  (resident || established,citizen && decide (6 ≤ months))

--@ 28971 28981 28982 | 合法猎鹿报备后鹿头和皮仅售持证毛皮买家或标本师，蹄胫另可售他人；标本师州内固定营业和本地公民买家六个月分开 | furTax指任一证实持；买家第二项仅居民公民类，不据申请资格推有证
theorem deerProducts :
    deerSale true true false = (false,true) ∧ deerSale true false true = (false,false) ∧
    buyers false 0 true true = (true,false) ∧ buyers true 6 false true = (true,true) := by decide

def dealer (clauseSix propagator tagged lawfulOrigin legalImport : Bool) :=
  ((clauseSix || propagator) && tagged,clauseSix && lawfulOrigin && legalImport)
def zoo (approved stateMuseum discretion written : Bool) :=
  (approved || (stateMuseum && discretion),written)

--@ 28973 28974 28975 28979 | 按§23授权售作食品的鸟兽须标记，适格繁育者可免另办商证，境外批次采购另查来源合法及州内准入 | 两笔独立交易，第一项已杀并其余条件齐，第二项仅商证路径且包装另足
theorem originTrade :
    dealer false true true true true = (true,false) ∧
    dealer true false false true true = (false,true) ∧ dealer true false true false true = (true,false) := by decide

--@ 28983 28973 | 联邦认可动物园排§23，州办公立博物馆仅在主管裁量豁免时排；受保护标本转让另须书面授权 | 两个主体分列，第二项只测授权必要条件
theorem zooTransfers :
    zoo true false false false = (true,false) ∧ zoo false true false true = (false,true) ∧
    zoo false true true false = (true,false) := by decide

def reportingDeer (sport regulatoryApproved : Bool) (hours : Nat) :=
  (!sport && regulatoryApproved,decide (hours ≤ 24))

--@ 28972 28995 | 产权人合法防损致鹿死亡仍须24小时内详报，非运动猎获的处置另属委员会批准下规章路径 | 已适格防损，第二项不适用年度1月31日其他动物报告，不授权处置
theorem deerReporting :
    reportingDeer false true 24 = (true,true) ∧ reportingDeer false true 25 = (true,false) ∧
    reportingDeer false false 25 = (false,false) := by decide

def farmBoard (quarter call written : Bool) (members : Nat) :=
  quarter || call || (written && decide (2 ≤ members))

--@ 29002 | 农地咨询组除季度会及专员召集还受任两人书面请求触发 | 仅开会事由，不以开会抵年度报告
theorem farmland :
    farmBoard false false true 1 = false ∧ farmBoard false false true 2 = true ∧
    farmBoard false false false 3 = false ∧ farmBoard true false false 0 = true ∧ farmBoard false true false 0 = true := by decide

def inlandDamage (notice violateWetlands violateWater possible actual excluded : Bool) (damage : Nat) :=
  (notice, if (violateWetlands || violateWater) && possible && actual && !excluded then 2*damage else 0)

--@ 29003 29004 | 有价值内水收到主任书面认定后主管应行动；违法废物排放致鱼损失的州侵权额按两倍 | notice含法定发收，排§42例外，行政行动不要求损失，损额按当前商值另定不论和解
theorem inlandTort :
    inlandDamage true true false true false false 200 = (true,0) ∧
    inlandDamage false false true true true false 200 = (false,400) ∧
    inlandDamage true false true true true true 200 = (true,0) := by decide

def waterLevel (emergency excluded written : Bool) (days : Nat) :=
  emergency || excluded || (written && decide (10 ≤ days))

--@ 29010 29004 | 危及鱼类的排水有10日书面通知、紧急或特定用途例外，§42水位支明确保留§48 | 仅明文转引，不从履行通知推免其他污染责任，排除用途含公共供水
theorem levels :
    waterLevel false false true 9 = false ∧ waterLevel false false true 10 = true ∧
    waterLevel true false false 0 = true ∧ waterLevel false true false 0 = true := by decide

def measurement (width depthInches : Nat) :=
  decide (50 ≤ width ∧ 12 ≤ depthInches)
def pondJurisdiction (main branch : Nat) (included approved : Bool) :=
  approved && decide (main + (if included then branch else 0) ≤ 500)

--@ 29008 29007 | 大池主体499英亩，另2英亩支汊宽深达门槛且计入会跨过一般500英亩地方渔规权限 | 宽英尺、正常深度英寸；必要尺寸外其余计入条件已足，规则经认可，非特别船舶权限
theorem pondMeasure :
    measurement 49 12 = false ∧ measurement 50 11 = false ∧
    pondJurisdiction 499 2 (measurement 50 12) true = false ∧
    pondJurisdiction 499 2 (measurement 49 12) true = true := by decide

def privateFish (passage propagation shiners permit written : Bool) :=
  (passage && (!propagation || shiners || permit),written)
def crossPond (reciprocal entitled activeRules : Bool) :=
  (reciprocal && entitled,reciprocal && activeRules)

--@ 29009 28973 | 特定私池围界须适合洄游通道，人工繁育另要§23许可但有§52特例；合法持证水域垂钓另要书面同意 | 限适格非大天然池、大小不限人工池等，shiners输入为已合法获特例，书面权利项仅持证场地
theorem enclosed :
    privateFish true true false false false = (false,false) ∧
    privateFish true true false true false = (true,false) ∧
    privateFish false true false true true = (false,true) := by decide

def statutePreserved (placeStatute alewife : Bool) := placeStatute || alewife

--@ 29011 29020 | 跨州湖对等资格可先成立，时令等暂停还要替代规则生效，特别地方特权另保留 | 仅跨州池相应事项，非以互惠暂停全部法律
theorem pondRules :
    crossPond true true false = (true,false) ∧ crossPond true true true = (true,true) ∧
    crossPond false true true = (false,false) ∧
    statutePreserved true false = true ∧ statutePreserved false true = true := by decide

def specialNets (cityPermit herring commercialPermit carp : Bool) :=
  (cityPermit && herring) || (commercialPermit && carp)
def coastTrout (hook streamRule : Bool) := hook && streamRule

--@ 29013 28988 29014 | 内水网捕的地方鲱鱼许可与主任鲤鱼销售特别许可为替代路径；沿岸指定鳟另须垂钓且合溪流规则 | 仅比较§50通常手段与列举例外，非穷尽，排其他授权
theorem permittedCatch :
    specialNets true true false false = true ∧ specialNets false false true true = true ∧
    specialNets false true true false = false ∧ coastTrout true false = false := by decide

def eels (licensed salePermit diked artificial elver : Bool) (length : Nat) :=
  licensed && salePermit && !(diked || artificial || elver) && decide (9 ≤ length)

--@ 29016 28820 | 商业内水美洲鳗纵有销售许可仍受9英寸、幼鳗及有堤出海池等限制；与海域法数字对照 | 仅各自适用范围，不以两条同时管辖，不推渔季或现行细则允许
theorem watersCompared :
    eels true true false false false 9 = true ∧ eels true true true false false 9 = false ∧
    (fishLengths 18 9 false).2 = false ∧ eels true true false false false 8 = false := by decide

def inlandGear (controlled ice netViolated : Bool) (hooks : Nat) :=
  (!controlled,decide ((if ice then 5 else 2) < hooks),netViolated)

--@ 29017 29018 29019 | 浮具手控定义、冰钓与普通钩数上限、违法网具没收分列 | 确为带饵线浮具，另有使用违法网具的独立事实，不把没收扩至任意超钩，无法定例外
theorem gearChecks :
    inlandGear false true true 5 = (true,false,true) ∧
    inlandGear true false false 3 = (false,true,false) ∧ inlandGear true true false 6 = (false,true,false) := by decide

def preserveHunt (sunday specialSunday permission openSeason : Bool) :=
  (!sunday || specialSunday) && permission && openSeason

--@ 29021 29023 | 市有公园猎鸟普通管理许可仍受星期日闭季限制 | 非除外州森林或指定州园，openSeason仅通常季节，另无特别授权
theorem sundayPark :
    preserveHunt true false true true = false ∧ preserveHunt false false true true = true ∧
    preserveHunt false false false true = false := by decide

def propertyRights (consent ownerOrAgent intentional lawful damage : Bool) :=
  (!consent,!ownerOrAgent && intentional && lawful && damage)

--@ 29006 29026 | 渔者弃垃圾须业主等许可；对合法活动的故意妨碍致损可诉但土地所有人承租人或受权者排除 | 同场不同主体，损害额与惩罚性赔偿裁量另计
theorem propertyChecks :
    propertyRights false true true true true = (true,false) ∧
    propertyRights true false true true true = (false,true) := by decide

def damageDuty (knows reports negligent damage : Bool) (lost : Nat) :=
  (knows && !reports, if negligent && damage then lost else 0)

--@ 29028 29029 | 人身伤亡的知情者未立即报警也涉报告义务；他人财畜损害的过失侵权按实际损失 | 同一狩猎事故分别评知情者及责任人，已确认因果，财产赔偿另于处罚
theorem fieldLoss :
    damageDuty true false false true 1000 = (true,0) ∧
    damageDuty true true true true 1000 = (false,1000) := by decide

def impairment (bac : Nat) (influenced inhalation : Bool) :=
  decide (8 ≤ bac) || influenced || inhalation

--@ 29030 28992 | 狩猎酒精重量百分数达0.08或实际受影响各自触发，首次§62违规另有§34一至三年失证期 | bac按百分之一百分点，第三项指已满足法定吸入违法，另足定罪且证未除外
theorem impairmentPaths :
    impairment 8 false false = true ∧ impairment 7 true false = true ∧
    impairment 7 false false = false ∧ decide (1 ≤ (3 : Nat) ∧ 3 ≤ 3) = true := by decide

def accessibility (permanent unable licensedEvidence procedure : Bool) :=
  permanent && unable && licensedEvidence && procedure

--@ 29038 | §69特殊准入要求永久残障、不能使用普通弓、持证医师证明及规章程序齐备 | 仅必要条件，不确认医学事实或发证
theorem certification :
    accessibility true false true true = false ∧ accessibility true true false true = false ∧
    accessibility true true true true = true := by decide

def waterfowl (coastal migration boatOrBlind : Bool) (orange : Nat) :=
  (coastal && migration,boatOrBlind || decide (500 ≤ orange))

--@ 29040 29041 | 指定鹿季，沿海或盐沼水禽季用犬例外与船或隐蔽棚内水禽猎者橙衣例外不重合 | 指定开季及水禽活动，第二项仅500平方英寸门槛或排除，其他展示要求另足
theorem seasonalExceptions :
    waterfowl true true false 499 = (true,false) ∧
    waterfowl false true true 0 = (false,true) ∧ waterfowl true true false 500 = (true,true) := by decide

def deerTag (lawfulExemption attached otherwiseAuthorized : Bool) :=
  (!lawfulExemption && !attached,!lawfulExemption && !attached && !otherwiseAuthorized)

--@ 29042 | 合法无证猎鹿者排除本条，普通未附签且无其他授权才入尸体持有初步证据路径 | 第三参数表示另获授权，第一项仅通常附签缺漏，非终局违法
theorem evidenceTag :
    deerTag true false false = (false,false) ∧ deerTag false false false = (true,true) ∧
    deerTag false false true = (true,false) := by decide

def birdNest (commonException prey preyApproval turkey seasonRule : Bool) :=
  (!commonException,prey && !preyApproval,turkey && !seasonRule)

--@ 29044 29045 29046 | 一般禁扰巢有四种例外，猛禽巢特许与野火鸡§5分支只排各自特别条 | 同一取巢行为逐条筛查，不从特别例外推出一般法失效，非冲突裁断
theorem nests :
    birdNest true false false false false = (false,false,false) ∧
    birdNest false true true false false = (true,false,false) ∧
    birdNest false false false true false = (true,false,true) := by decide

def moose (hunted outsideActive afterNotice : Bool) := (hunted,hunted && outsideActive && afterNotice)
def removal (listed landConsent express : Bool) := express || (listed && landConsent)

--@ 29043 29066 29047 | 驼鹿列本州禁猎且属于跨域禁证对应条，另有指定穴居哺乳动物经地主授权移除的独立例外 | §90A对应认定另足，移除仅§76，不外推至驼鹿或其他禁令
theorem mammalLimits :
    moose true true true = (true,true) ∧ moose true false true = (true,false) ∧
    moose false true true = (false,false) ∧
    removal true true false = true ∧ removal false true false = false := by decide

def petDocuments (sterile inoculated proof : Bool) := sterile && inoculated && proof
def hybridException (owned permit registered : Bool) (acquired generations : Nat) :=
  (owned && permit && decide (acquired ≤ 19940731)) || (registered && decide (3 ≤ generations))

--@ 29048 29049 | 宠物雪貂须有购时绝育等证据，混种规则的旧持有人及时许可与认证宠猫三代无野祖另列 | 旧持有指1994元旦，registered含认可登记及相应谱系认证；各自种类，不混同其他规章
theorem petExclusions :
    petDocuments true true false = false ∧
    hybridException true true false 19940731 0 = true ∧ hybridException true true false 19940801 0 = false ∧
    hybridException false false true 0 3 = true := by decide

def officersBird (official species poison privateEntry consent : Bool) :=
  official && species && !poison && (!privateEntry || consent)

--@ 29051 29057 | 公共设施主管处置指定麻雀椋鸟是一般捕具禁止列举例外，仍禁毒并须取得私地进入同意 | 仅§83身份物种及权限，措施合理另足，不推其他法放行
theorem municipalBirds :
    officersBird true true false true false = false ∧
    officersBird true true true false true = false ∧ officersBird true true false true true = true := by decide

def closureEntries (owner written otherLawful : Bool) :=
  owner || (written && otherLawful)
def dogsAtLarge (published rescinded : Bool) (hours : Nat) :=
  published && !rescinded && decide (48 ≤ hours)

--@ 29055 29056 | 林火危险公告下书面准入不含猎钓捕目的；另行犬只禁放令登报48小时生效 | 极旱且州长指定林地，业主等免限入非免禁猎，犬令未另撤销
theorem entryRestrictions :
    closureEntries false true false = false ∧ closureEntries false true true = true ∧
    dogsAtLarge true false 47 = false ∧ dogsAtLarge true false 48 = true := by decide

def pigeon (owned agent : Bool) := !(owned || agent)
def reserveGate (printed entryRight fishing : Bool) := printed && (!entryRight || fishing)

--@ 29058 29060 | 信鸽主人或代理可排干扰禁令，但不带来进入已告示研究地或在那里垂钓的授权 | 同一寻鸽人，告示合格、进入和干扰分别判断
theorem homing :
    pigeon false true = false ∧ reserveGate true false false = true ∧
    pigeon false false = true ∧ reserveGate true true false = false := by decide

def shipmentState (licensed localLegal fed originLegal : Bool) :=
  (licensed && localLegal && fed,!originLegal)

--@ 29059 28979 | 非居民以许可运出依法取得动物仍受联邦限制，运入时来源地违法不能由本州商证治愈 | 限法定保护对象，两个方向分别测试，第二项为禁止输入
theorem stateLines :
    shipmentState true true false true = (false,false) ∧ shipmentState true true true false = (true,true) := by decide

def fieldAuthority (found belief demand refused warrant transit : Bool) :=
  (found,belief && demand && refused,warrant && !transit)

--@ 29061 29062 29063 | 当场发现违法与合理相信后立即出示遭拒两条逮捕路径不同，令状扣没另排联邦过境 | 各自适格官员、物品在令状内，纯条文字面，不裁宪法合法性
theorem inlandAuthority :
    fieldAuthority false true true true true true = (false,true,false) ∧
    fieldAuthority true true true false true false = (true,false,true) := by decide

def baitNet (listed licensed sale : Bool) (surface : Nat) :=
  listed && licensed && !sale && decide (surface ≤ 36)

--@ 29015 | 自用列举饵鱼的矩形网至36平方英尺，商业用途不能移用此支 | 非售用单网路径，另有出售专条和放归要求
theorem baitRestrictions :
    baitNet true true false 36 = true ∧ baitNet true true false 37 = false ∧
    baitNet true true true 30 = false := by decide

def farmDairy (traded unsanitary reported obstruction repeatCase : Bool) :=
  (traded,unsanitary && reported,if obstruction then if repeatCase then 200 else 100 else 0)

--@ 28569 28553 28559 28562 | 乳品执法授权下购销须调查，获知牛舍不卫生须另报，妨碍履职首后罚额100与200 | 办公室已知并确认卫生状况，reported指已通报至该局，另有法定检查职务
theorem dairyCase :
    farmDairy true false true true false = (true,false,100) ∧
    farmDairy false true true true true = (false,true,200) ∧
    farmDairy true true false false false = (true,false,0) := by decide

def development (idle collected best scheduled : Bool) (month : Nat) :=
  (idle && collected && best, scheduled && decide (month = 10))

--@ 28587 28563 | 复用闲置农地资料可依最佳利益传播，访镇员工年度10月详报另属义务 | 同一闲地调查，已完成法定走访，scheduled表示详报已提交
theorem townReports :
    development true true true true 11 = (true,false) ∧ development true true false true 10 = (false,true) := by decide

def produceReview (covered farmSubject operatorRequest reasonable : Bool) :=
  reasonable && ((covered && farmSubject) || operatorRequest)

--@ 28558 | 产品或农场有一项不属联邦覆盖即须经营者请求；合理时间是一并条件 | 仅§124(c)检查，不取文本尾后章日期附记作本条生效日
theorem produceFarm :
    produceReview true false false true = false ∧ produceReview false true false true = false ∧
    produceReview false false true true = true ∧ produceReview true true false true = true := by decide

def animalEntry (lead : Nat) (dual buyer : Bool) :=
  (decide (15 ≤ lead ∧ lead ≤ 30),!dual || buyer)

--@ 28954 28955 | §19鱼类许可申请须装运前15至30日收到，§19A双证商的受管鸟兽另须提供已落实有证买家的证据 | 两种申请各核必要条件，不涉豁免动物、投放或处理
theorem speciesApplication :
    animalEntry 15 true false = (true,false) ∧ animalEntry 30 true true = (true,true) ∧
    animalEntry 31 false false = (false,true) := by decide

def quarantineLaw (imposed further ownerSite publicGood resource others written : Bool) :=
  let active := imposed && !further
  (active,active && ownerSite,active && (publicGood || resource || others) && written)

--@ 28976 28977 28978 | 合法隔离持续期间法定视为患病，原处费用由持有人负担；后续书面处置令另需三种认定之一 | 纯法律效果，限定主任已检查决定、进一步命令为解除，不涉及技术操作
theorem statusAndCosts :
    quarantineLaw true false true false false false true = (true,true,false) ∧
    quarantineLaw true false false false true false true = (true,false,true) ∧
    quarantineLaw true true true true true true true = (false,false,false) := by decide

def disabilityRoute (permanent cannot certified procedures licensed paraplegia : Bool) :=
  (accessibility permanent cannot certified procedures,licensed && paraplegia)

--@ 29032 29038 29033 | §64交§69的残障许可条件与§65截瘫者持证交通辅助条件不同 | 仅准入前提，固定车辆不在运动、其余程序另足，非技术或操作指引
theorem disabilityDistinction :
    disabilityRoute true true true true true false = (true,false) ∧
    disabilityRoute true false true true true true = (false,true) := by decide

def restrictionPeriod (online convicted : Bool) (years : Nat) :=
  (online && decide (3 ≤ years ∧ years ≤ 5),convicted && decide (1 ≤ years ∧ years ≤ 3))

--@ 29034 28992 | 网络射猎禁发3至5年与§34列举首次一般1至3年仅在3年相交 | 两件独立§12执照案件，前者从违法日起，后者限首次§62被判定，非累加
theorem licensePeriods (years : Nat) :
    restrictionPeriod true true years = (true,true) ↔ years = 3 := by
  simp [restrictionPeriod]
  omega

def violationFine (interfere drain : Bool) (dollars : Nat) :=
  (interfere && decide (100 ≤ dollars ∧ dollars ≤ 500),
   drain && decide (50 ≤ dollars ∧ dollars ≤ 100))

--@ 29065 29026 29010 | §90(a)(3)故意妨碍与(a)(4)违反排水通知独立罚金档只在100相交 | 已满足§5C及§48各自要件，单独罚金选项，不算监禁
theorem fineCommon (amount : Nat) :
    violationFine true true amount = (true,true) ↔ amount = 100 := by
  simp [violationFine]
  omega

def mountain (written approved amendedVote : Bool) (yes voters elapsed : Nat) :=
  (written && approved,amendedVote && decide (2*voters ≤ 3*yes),decide (elapsed ≤ 21))

--@ 28998 | Berkshire采纳市镇山地管制边界备案与批准取较迟，改线须三分之二，豁免认定21日 | 备案已同步送认证副本，有效票正基数，申请按certified mail，另无延期
theorem regionalBoundaries :
    mountain true false true 6 9 22 = (false,true,false) ∧
    mountain true true true 5 9 21 = (true,false,true) := by decide

def inlandOrder (approved silent reasons : Bool) (days fullMonths : Nat) :=
  approved || (silent && decide (30 < days)) || (!silent && reasons && decide (6 < fullMonths))

--@ 29001 28826 | 内陆湿地令沉默逾30日默许、明拒经过六个月并审酌理由后的路径，不置换沿海听证通知和收悉后救济 | 第三支保守只测第7整月，非六个月届满日解释；两类承租人均固定25年
theorem wetlandDecision :
    inlandOrder false true false 31 0 = true ∧ inlandOrder false false false 45 7 = false ∧
    inlandOrder false false true 220 7 = true ∧ (coastalReview 21 25 91 1).2.1 = false := by decide

def greatInquiry (natural : Bool) (acres : Nat) (accessNeeded approval : Bool) :=
  (natural && decide (20 ≤ acres), accessNeeded && approval)

--@ 28937 29007 29027 | 20英亩天然池才入大池定义，公共垂钓项目取得必要进出权另须委员会批准 | §45一般公共垂钓情景排供水等例外，§6为取得权授权，不由水面公共推可穿私地
theorem accessRoutes :
    greatInquiry true 20 true false = (true,false) ∧ greatInquiry true 19 true true = (false,true) ∧
    greatInquiry false 300 false true = (false,false) := by decide

/- Parks and ocean sanctuaries. -/
def trustLand (outside purpose granted : Bool) := outside && purpose && granted
def reimbursementCap (city : Bool) (cost request : Nat) (funding approved complete restricted access : Bool) :=
  funding && approved && complete && (if city then decide (5*request ≤ 4*cost)
     else restricted && access && decide (2*request ≤ cost))

--@ 29146 29147 | 项目总成本100时地方项目报80、非营利报50封顶，后者另要永久保护限制及适当公众进入 | 主体资格及申请批准已另核，地方足额投票或拨转、非营利足额能力认证分别输入；保留§11½联邦引文疑点
theorem grants :
    reimbursementCap true 100 80 true true true false false = true ∧
    reimbursementCap true 100 81 true true true true true = false ∧
    reimbursementCap false 100 50 true true true true true = true ∧
    reimbursementCap false 100 50 true true true false true = false ∧
    reimbursementCap false 100 51 true true true true true = false := by decide

def parkTaking (outside suitable funded trustProperty council town silent : Bool) (days : Nat) :=
  outside && suitable && funded && !trustProperty && council &&
    (town || (silent && decide (30 < days)))

--@ 29144 29179 29180 | 城市公园区外适格捐赠与征收不同；镇收书面通知30日无答复不能替管理委员会批准或克服公共信托排除 | 一镇，已满足其余c.79条件，土地赠与须守约，另有保管委员会的实际认可
theorem parkConsent :
    trustLand true true true = true ∧ parkTaking true true true true true false true 31 = false ∧
    parkTaking true true true false false false true 31 = false ∧
    parkTaking true true true false true false true 31 = true := by decide

def parkControl (outside petitioner county confirms transferred : Bool) :=
  (outside && (petitioner || county) && confirms,outside && !transferred)

--@ 29174 29191 | 县委员自己申请时可不另取县许可，未转管的区外州立园地仍由主任顾问协助 | 合格委员会已请，另足审批，转管非自动
theorem care :
    parkControl true true false true false = (true,true) ∧
    parkControl true false false true false = (false,true) ∧
    parkControl true false true true true = (true,false) := by decide

def publicFacility (alreadyUsed commercial essential highway health commerce : Bool) :=
  (alreadyUsed, !commercial || essential, highway && health && commerce)

--@ 29175 29176 29177 | 长期公园计划可接收已公众使用设施，商业活动限安静享用所必需，规划须三部门协助 | 公私组织供地，首项仅该接收路径，保留原条机构称谓
theorem quietEnjoyment :
    publicFacility true true false true true true = (true,false,true) ∧
    publicFacility true true true true false true = (true,true,false) := by decide

def veteranCharge (disabledVeteran purple disabled plate veteran : Bool) :=
  (disabledVeteran || purple || (disabled && plate), (disabledVeteran || purple || disabled) && plate, veteran)

--@ 29178 | 特别车牌修饰最后一类与修饰全部两种读法，差异恰无牌且属残障退役或紫心；另有退役军人停车减免裁量 | 只测两种句法，不主张机关采用其一；第三项为§115 6A适格身份
theorem plateReadings (d p h l v : Bool) :
    ((veteranCharge d p h l v).1 ≠ (veteranCharge d p h l v).2.1 ↔
      (¬l ∧ (d ∨ p))) ∧ (veteranCharge d p h l v).2.2 = v := by decide +revert

def temporaryChief (employee absent disabled : Bool) := employee && (absent || disabled)
def appointedChief (approved qualified : Bool) (years : Nat) := approved && qualified && decide (years = 5)

--@ 29168 29172 | 游憩处主管正式五年任命须资历和批准，处长缺席或失能时可临时指定分部雇员 | 两项分别限常任与临时管理，非自动继任
theorem actingChief :
    temporaryChief true false true = true ∧ temporaryChief false true true = false ∧
    appointedChief true true 4 = false ∧ appointedChief true true 5 = true := by decide

def bureaus (approval mandatedFire statutoryLeisure forestryTask consolidated : Bool) :=
  (mandatedFire || approval,statutoryLeisure || approval,forestryTask && approval,consolidated)

--@ 29169 29170 29171 | 新交办防火游憩和林务须批准，法定原有职责保留；整合时原集体谈判单位继续 | 固定主任已要求的法定范围任务，末项仅整合时位于相应谈判单位的人员
theorem unitFunctions :
    bureaus false true false true true = (true,false,false,true) ∧
    bureaus true false false true false = (true,true,true,false) := by decide

def parkOffice (director hours annual : Bool) := (director && hours, annual)

--@ 29167 29173 29192 | 州园分部由主任行政监督且办公时间全职，专员另向年度报告负责 | 限明文职能，未将分部主任与专员视为同职
theorem supervision :
    parkOffice true false true = (false,true) ∧ parkOffice true true false = (true,false) := by decide

def parkOfficers (deputized observed demand refused dcr : Bool) :=
  (deputized && observed && demand && refused,!dcr)

--@ 29183 29184 29181 | 副环境警任命的园警目睹§7规则违反后要求身份遭拒才入特别逮捕路径；DCR控制州地不能依时效取权 | 同一场地不同主张，第二项只问§3B排除是否不适用，逮捕限条文授权
theorem parkEnforcement :
    parkOfficers true true true true true = (true,false) ∧ parkOfficers false true true true true = (false,false) := by decide

def propertySale (delivered money proven risk boston reasonable : Bool) (months : Nat) :=
  (delivered, !money && !proven &&
    ((decide (6 < months) && boston) || (risk && decide (months ≤ 6) && reasonable)))

--@ 29185 29186 29187 29188 | 雇员向指定人交物才卸责，普通物六个月无人证明后须波士顿报纸公告，易腐等可先合理通知提前拍卖 | 非金钱且无人证明，早拍按特别通知读法，不裁§7D是否还需累加，先交付保管
theorem foundGoods :
    propertySale true false false false true false 7 = (true,true) ∧
    propertySale true false false false true true 5 = (true,false) ∧
    propertySale true false false true false true 5 = (true,true) ∧
    propertySale true true false false true false 9 = (true,false) := by decide

def auction (sale expense months : Nat) (proved : Bool) :=
  (sale-expense, if proved && decide (months ≤ 24) then sale-expense else 0)

--@ 29189 29190 | 变卖净额先缴州，出售后两年内认领确权由国库专户免拨款支付同一净额 | 仅变卖收入、合理费用不超过所得，第二项为后续支付不重复扣费
theorem proceeds :
    auction 250 15 24 true = (235,235) ∧ auction 250 15 25 true = (235,0) ∧
    auction 250 15 20 false = (235,0) := by decide

def ocean (cape emergency temporary consistent renewable factors permits lawful : Bool) :=
  (consistent && ((emergency && temporary) || (!cape && renewable && factors)),
   !cape && permits && lawful)

--@ 29154 29156 29157 | Cape Cod海洋保护区排规模合适可再生支与一般电力豁免；紧急临时发电的另一支仍单独判断 | 已按§13边界定位，因子含区域法定审查，§16另需全部许可合规，不推仍可建海床设施
theorem capeFacility :
    ocean true false false true true true true true = (false,false) ∧
    ocean true true true true false false true true = (true,false) ∧
    ocean false false false true true true true true = (true,true) := by decide

def discharge (eligible application baseline tenClauses extraRequired extraMet adopted : Bool) :=
  (eligible && application && baseline,
   tenClauses && (!extraRequired || extraMet),adopted)

--@ 29152 29159 29161 29163 | 适格申请最低24月监测、十项实体和三指定区新排放附加要求分别核，批准所附条件转入21章许可 | 仅POTW新改项目，实体包括水质计划等全部，第三项仅已采条件须带入，未把齐件等同批准
theorem oceanReview :
    discharge true true (decide (23 ≥ 24)) true true true true = (false,true,true) ∧
    discharge true true (decide (24 ≥ 24)) true true false false = (true,false,false) := by decide

def bay (combined approved harm : Bool) (depth : Nat) :=
  combined && approved && harm && decide (30 ≤ depth)

--@ 29160 | 指定湾内处理既存合流溢流的设施路径，低潮平均水深低于30英尺受限 | 固定Plymouth等指明湾界，设施专用且已审批、有害或危险，早年豁免另排
theorem depthRule :
    bay true true true 29 = false ∧ bay true true true 30 = true ∧ bay false true true 31 = false := by decide

def agencyRule (needed special consultation risk : Bool) :=
  (needed && !special,consultation && !risk)

--@ 29153 29155 29165 | 无另定时办公室须制必要规则，其他机构应咨询且不得许可显著损害保护区生态的活动 | 位于已定区，非16G至K特项，risk限明文重大改变危险，未推另需办公室许可
theorem agencyApproval :
    agencyRule true false true true = (true,false) ∧ agencyRule true true true false = (false,true) := by decide

/- Additional checks for cross-reference scope. -/
def otherParkRule (stateControlled adverse prescription independentTitle : Bool) :=
  (!stateControlled && (adverse || prescription), independentTitle)
def rangerFine (rule posted certificate : Bool) (dollars : Nat) :=
  (posted && certificate,rule && decide (dollars ≤ 20))

--@ 29181 29183 | 对DCR州地时效取得两路均封闭，另有独立权源不属这项；园地违规罚金20上限与张贴宣誓证据分别测 | 独立权源已另核，张贴证据仅初步，文字上限不含后法或其他罚款
theorem parkRights (adv prescription : Bool) :
    otherParkRule true adv prescription true = (false,true) ∧
    rangerFine true true true 20 = (true,true) ∧
    rangerFine true true false 21 = (false,false) := by decide +revert

def trainingDog (owner business training breeding actualPurpose : Bool) :=
  (owner && business && (training || breeding),business && training && actualPurpose)

--@ 28733 28792 | 企业在州内拥有且正繁育供助听的犬可入定义第二支，人仅繁育未实际训练不入§39D | 未完成结业，非对既有助听犬另一路的排除
theorem trainingActual :
    trainingDog true true false true false = (true,false) ∧ trainingDog true true true false true = (true,true) := by decide

def standardNotice (fee cost : Nat) (requested tenant : Bool) :=
  requested && tenant && decide (cost ≤ fee)

--@ 28640 28994 | 承租人申请铭示副本按成本即可过价款项；现场张贴无姓名仍不过§36 | 主管已选印§36摘录，合理份数，副本与现场告示不等同
theorem signPrice :
    standardNotice 100 100 true true = true ∧ standardNotice 99 100 true true = false ∧
    (fishingLand true true false true false true false).2 = false := by decide

def specialStatute (specialPlace shellfish alewife regulated : Bool) :=
  specialPlace && !(shellfish || alewife || regulated)

--@ 28825 29020 | 特定地点已有特别渔权，§130保留条对§17A规管事项等另设排除；内陆章保留文字不同 | 仅判断明文保留，未判其他法是否仍保护
theorem specialPlaces :
    specialStatute true false false false = true ∧ specialStatute true false false true = false ∧
    specialStatute true true false false = false ∧ statutePreserved true false = true := by decide

def projectRisk (tmdlExists tmdlMet inconsistent supply fishingInterference : Bool) :=
  (!tmdlExists || tmdlMet) && !(inconsistent || supply || fishingInterference)

--@ 29159 29155 29156 | 海洋保护区污水例外的TMDL仅已有时须符合，重大补给损害或渔船干扰各能单独阻断 | 市政POTW，其他审查条件及特殊地区要求另足，不由全部必要条件推出准予
theorem waterProtection :
    projectRisk false false false false false = true ∧ projectRisk true false false false false = false ∧
    projectRisk false false false true false = false ∧ projectRisk true true false false true = false := by decide

--@ 28651 28653 | 对任意一批成年申请人，启用降龄前后优先资格逐人均不变恰当不存在落在差集的人 | 固定适于园地使用的剩地且主任决定降至62，排儿童且年龄为足岁，不推内部排序
theorem populationInvariant (pool : Nat → Nat → Nat → Nat → Nat → Prop) :
    (∀ age a n e f, pool age a n e f →
      (gardenPriority true true false age a n e f ↔ gardenPriority true false false age a n e f)) ↔
    ¬∃ age a n e f, pool age a n e f ∧ 62 ≤ age ∧ age < 65 ∧ a < e ∧ f ≤ n := by
  constructor
  · rintro h ⟨age,a,n,e,f,hp,lo,hi,inc,net⟩
    have bad := h age a n e f hp
    simp [gardenPriority] at bad
    omega
  · intro h age a n e f hp
    simp [gardenPriority]
    have absent : ¬(62 ≤ age ∧ age < 65 ∧ a < e ∧ f ≤ n) := by
      intro hk
      exact h ⟨age,a,n,e,f,hp,hk⟩
    omega
end MA.Health59.Health
#print axioms MA.Health59.Health.doubleGate
#print axioms MA.Health59.Health.voteExamples
#print axioms MA.Health59.Health.modifyDenominators
#print axioms MA.Health59.Health.ordersApart
#print axioms MA.Health59.Health.marketPause
#print axioms MA.Health59.Health.feasibleBudget
#print axioms MA.Health59.Health.separateTrust
#print axioms MA.Health59.Health.milkPaths
#print axioms MA.Health59.Health.researchReview
#print axioms MA.Health59.Health.licenseReview
#print axioms MA.Health59.Health.stockPapers
#print axioms MA.Health59.Health.reciprocalFee
#print axioms MA.Health59.Health.berryAward
#print axioms MA.Health59.Health.nuisanceCosts
#print axioms MA.Health59.Health.abatement
#print axioms MA.Health59.Health.instructors
#print axioms MA.Health59.Health.farmEvents
#print axioms MA.Health59.Health.priorityDelta
#print axioms MA.Health59.Health.unchangedPriority
#print axioms MA.Health59.Health.priorityContrast
#print axioms MA.Health59.Health.gardens
#print axioms MA.Health59.Health.gardenSales
#print axioms MA.Health59.Health.flockCases
#print axioms MA.Health59.Health.colonyScale
#print axioms MA.Health59.Health.misleadingBrand
#print axioms MA.Health59.Health.exhibitionMoney
#print axioms MA.Health59.Health.countyLimits
#print axioms MA.Health59.Health.countyTax
#print axioms MA.Health59.Health.farmClub
#print axioms MA.Health59.Health.fairBooths
#print axioms MA.Health59.Health.prosecutions
#print axioms MA.Health59.Health.propertySources
#print axioms MA.Health59.Health.feedPapersCases
#print axioms MA.Health59.Health.feedRestricted
#print axioms MA.Health59.Health.productReports
#print axioms MA.Health59.Health.salesOrders
#print axioms MA.Health59.Health.sanctionIntersection
#print axioms MA.Health59.Health.reportsLimits
#print axioms MA.Health59.Health.ruleBounds
#print axioms MA.Health59.Health.fertilizerWeight
#print axioms MA.Health59.Health.saleCertificate
#print axioms MA.Health59.Health.turfAlternatives
#print axioms MA.Health59.Health.labelMonths
#print axioms MA.Health59.Health.penaltiesSeparate
#print axioms MA.Health59.Health.minorReferral
#print axioms MA.Health59.Health.seedLabels
#print axioms MA.Health59.Health.seedSizes
#print axioms MA.Health59.Health.seedOffers
#print axioms MA.Health59.Health.priorNotice
#print axioms MA.Health59.Health.lotSeizure
#print axioms MA.Health59.Health.seedRecords
#print axioms MA.Health59.Health.potatoRelease
#print axioms MA.Health59.Health.hearingAccess
#print axioms MA.Health59.Health.dogLicenses
#print axioms MA.Health59.Health.recordsDog
#print axioms MA.Health59.Health.animalNomination
#print axioms MA.Health59.Health.inspectorPay
#print axioms MA.Health59.Health.bostonRecords
#print axioms MA.Health59.Health.cattleReports
#print axioms MA.Health59.Health.serviceModes
#print axioms MA.Health59.Health.regulationCopy
#print axioms MA.Health59.Health.obstructing
#print axioms MA.Health59.Health.compensationClock
#print axioms MA.Health59.Health.cattleAge
#print axioms MA.Health59.Health.horseFeeSaving
#print axioms MA.Health59.Health.horseDocuments
#print axioms MA.Health59.Health.expiration
#print axioms MA.Health59.Health.marineDifference
#print axioms MA.Health59.Health.reportingRevision
#print axioms MA.Health59.Health.landingChange
#print axioms MA.Health59.Health.landingUnchanged
#print axioms MA.Health59.Health.permitPenalty
#print axioms MA.Health59.Health.separateReports
#print axioms MA.Health59.Health.licensePaper
#print axioms MA.Health59.Health.areaDecision
#print axioms MA.Health59.Health.twoFortyFives
#print axioms MA.Health59.Health.boardAllocation
#print axioms MA.Health59.Health.aidAlternatives
#print axioms MA.Health59.Health.waterGates
#print axioms MA.Health59.Health.pollutionDamages
#print axioms MA.Health59.Health.wetlands
#print axioms MA.Health59.Health.coastalOfficers
#print axioms MA.Health59.Health.marineWarrant
#print axioms MA.Health59.Health.fishDisposition
#print axioms MA.Health59.Health.fixedGear
#print axioms MA.Health59.Health.anglerAge
#print axioms MA.Health59.Health.panelVotes
#print axioms MA.Health59.Health.incidentalFish
#print axioms MA.Health59.Health.statutoryFloor
#print axioms MA.Health59.Health.culture
#print axioms MA.Health59.Health.flowingWater
#print axioms MA.Health59.Health.boundaryNotice
#print axioms MA.Health59.Health.fishStores
#print axioms MA.Health59.Health.protectedMarine
#print axioms MA.Health59.Health.smeltSeason
#print axioms MA.Health59.Health.crabCategories
#print axioms MA.Health59.Health.traps
#print axioms MA.Health59.Health.dive
#print axioms MA.Health59.Health.lobsterReport
#print axioms MA.Health59.Health.lobsterExceptions
#print axioms MA.Health59.Health.lobsterSize
#print axioms MA.Health59.Health.earlierLimit
#print axioms MA.Health59.Health.cargo
#print axioms MA.Health59.Health.seafoodLabels
#print axioms MA.Health59.Health.fishLease
#print axioms MA.Health59.Health.fishClaim
#print axioms MA.Health59.Health.renewalDelta
#print axioms MA.Health59.Health.fifteenYears
#print axioms MA.Health59.Health.successive
#print axioms MA.Health59.Health.areaLicense
#print axioms MA.Health59.Health.permitStyle
#print axioms MA.Health59.Health.residenceBranches
#print axioms MA.Health59.Health.aboard
#print axioms MA.Health59.Health.shellBoundaries
#print axioms MA.Health59.Health.shellFees
#print axioms MA.Health59.Health.exclusiveShell
#print axioms MA.Health59.Health.threeYears
#print axioms MA.Health59.Health.fivePercent
#print axioms MA.Health59.Health.harvestSeason
#print axioms MA.Health59.Health.emergencyClosure
#print axioms MA.Health59.Health.shellPlant
#print axioms MA.Health59.Health.carriers
#print axioms MA.Health59.Health.boatFees
#print axioms MA.Health59.Health.marineTraining
#print axioms MA.Health59.Health.historicLimits
#print axioms MA.Health59.Health.conservationNotice
#print axioms MA.Health59.Health.speciesFund
#print axioms MA.Health59.Health.wildlifeCitation
#print axioms MA.Health59.Health.optionalRecognition
#print axioms MA.Health59.Health.foreignLicense
#print axioms MA.Health59.Health.compactMajority
#print axioms MA.Health59.Health.compactTimes
#print axioms MA.Health59.Health.repeatClocks
#print axioms MA.Health59.Health.boardMembers
#print axioms MA.Health59.Health.officeLoss
#print axioms MA.Health59.Health.appointments
#print axioms MA.Health59.Health.directorDeadlines
#print axioms MA.Health59.Health.preserveProgram
#print axioms MA.Health59.Health.sevenSeats
#print axioms MA.Health59.Health.sanctuaryUse
#print axioms MA.Health59.Health.sanctuaryDefense
#print axioms MA.Health59.Health.differentAges
#print axioms MA.Health59.Health.hunterEducation
#print axioms MA.Health59.Health.landNotices
#print axioms MA.Health59.Health.certificateCases
#print axioms MA.Health59.Health.townIssuer
#print axioms MA.Health59.Health.licenseDuration
#print axioms MA.Health59.Health.automatedWear
#print axioms MA.Health59.Health.falsePapers
#print axioms MA.Health59.Health.wildAccounts
#print axioms MA.Health59.Health.accommodation
#print axioms MA.Health59.Health.activitySites
#print axioms MA.Health59.Health.performances
#print axioms MA.Health59.Health.fallback
#print axioms MA.Health59.Health.farmOwner
#print axioms MA.Health59.Health.deerProducts
#print axioms MA.Health59.Health.originTrade
#print axioms MA.Health59.Health.zooTransfers
#print axioms MA.Health59.Health.deerReporting
#print axioms MA.Health59.Health.farmland
#print axioms MA.Health59.Health.inlandTort
#print axioms MA.Health59.Health.levels
#print axioms MA.Health59.Health.pondMeasure
#print axioms MA.Health59.Health.enclosed
#print axioms MA.Health59.Health.pondRules
#print axioms MA.Health59.Health.permittedCatch
#print axioms MA.Health59.Health.watersCompared
#print axioms MA.Health59.Health.gearChecks
#print axioms MA.Health59.Health.sundayPark
#print axioms MA.Health59.Health.propertyChecks
#print axioms MA.Health59.Health.fieldLoss
#print axioms MA.Health59.Health.impairmentPaths
#print axioms MA.Health59.Health.certification
#print axioms MA.Health59.Health.seasonalExceptions
#print axioms MA.Health59.Health.evidenceTag
#print axioms MA.Health59.Health.nests
#print axioms MA.Health59.Health.mammalLimits
#print axioms MA.Health59.Health.petExclusions
#print axioms MA.Health59.Health.municipalBirds
#print axioms MA.Health59.Health.entryRestrictions
#print axioms MA.Health59.Health.homing
#print axioms MA.Health59.Health.stateLines
#print axioms MA.Health59.Health.inlandAuthority
#print axioms MA.Health59.Health.baitRestrictions
#print axioms MA.Health59.Health.dairyCase
#print axioms MA.Health59.Health.townReports
#print axioms MA.Health59.Health.produceFarm
#print axioms MA.Health59.Health.speciesApplication
#print axioms MA.Health59.Health.statusAndCosts
#print axioms MA.Health59.Health.disabilityDistinction
#print axioms MA.Health59.Health.licensePeriods
#print axioms MA.Health59.Health.fineCommon
#print axioms MA.Health59.Health.regionalBoundaries
#print axioms MA.Health59.Health.wetlandDecision
#print axioms MA.Health59.Health.accessRoutes
#print axioms MA.Health59.Health.grants
#print axioms MA.Health59.Health.parkConsent
#print axioms MA.Health59.Health.care
#print axioms MA.Health59.Health.quietEnjoyment
#print axioms MA.Health59.Health.plateReadings
#print axioms MA.Health59.Health.actingChief
#print axioms MA.Health59.Health.unitFunctions
#print axioms MA.Health59.Health.supervision
#print axioms MA.Health59.Health.parkEnforcement
#print axioms MA.Health59.Health.foundGoods
#print axioms MA.Health59.Health.proceeds
#print axioms MA.Health59.Health.capeFacility
#print axioms MA.Health59.Health.oceanReview
#print axioms MA.Health59.Health.depthRule
#print axioms MA.Health59.Health.agencyApproval
#print axioms MA.Health59.Health.parkRights
#print axioms MA.Health59.Health.trainingActual
#print axioms MA.Health59.Health.signPrice
#print axioms MA.Health59.Health.specialPlaces
#print axioms MA.Health59.Health.waterProtection
#print axioms MA.Health59.Health.populationInvariant

import Std
namespace MA.Service60.Service
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section137A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section67B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section88B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section88C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section112A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section58B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section76B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33A/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115B/Section3


-- Chapter 115. Only the named routes are open in each model.
def daysVeteran (days : Nat) (good : Bool) := days≥90 ∧ good
def localNexus (entered served : Bool) (residence : Nat) := entered ∨ served ∨ 1≤residence
def ordinaryWait (residentAtDuty : Bool) (priorDays : Nat) := residentAtDuty ∨ 1≤priorDays

--@ 32846 32867 | 单靠九十日服役路径，州内服役满足定义的联系门，若当时不是本州居民，申请前仍须满一日居住 | 本人非遗属、目前本州居民、服役期间居住事实与服役地点分别认定，最后一次退役非不名誉，无其他路径
theorem placeVsResidence (service prior : Nat) :
    (daysVeteran service true ∧ localNexus false true prior ∧ ¬ordinaryWait false prior ↔
      service≥90 ∧ prior=0) ∧ ordinaryWait true 0 := by
  simp [daysVeteran,localNexus,ordinaryWait]

def withoutHome (early benefitsOnly affidavit : Bool) :=
  ¬early ∧ ¬benefitsOnly ∧ affidavit
def filing (signed needs service : Bool) := signed ∧ needs ∧ service

--@ 32846 32866 | 无固定住所仍可完成申请，居住宣誓陈述不能替代书面签字与所需信息，反之亦然 | 人在本地且无明确近期迁离计划，非专为福利进入；affidavit含身份、上次住所和定居意向，另有4节列明资料
theorem separateStatements (residence signed : Bool) :
    (withoutHome false false residence ∧ filing signed true true ↔ residence ∧ signed) ∧
    ¬withoutHome false true true ∧ ¬withoutHome true false true := by
  simp [withoutHome,filing]

def trainingMember (served disability : Bool) := served ∧ disability
def priorParent (years : Nat) := 5≤years
def subordinate (age : Nat) (statute selfSupport : Bool) :=
  age≤18 ∨ statute ∨ (23≤age ∧ ¬selfSupport)

--@ 32846 | 仅训练的警卫队员获服役相关残疾认定不须另满九十日；其成年子女在19至22岁仍要独立满足家庭法转引 | 第(d)资格，州联系已过，无死亡；子女按周岁，家庭法标准由外部给定，满23后不能自养另计
theorem trainingFamily (age : Nat) (family independent : Bool) (h : 19≤age ∧ age≤22) :
    trainingMember true true ∧
    (subordinate age family independent ↔ family) ∧ ¬daysVeteran 89 true := by
  cases family <;> cases independent <;> simp [trainingMember,subordinate,daysVeteran] <;> omega

def parentProperty (special : Bool) (value workDays : Nat) :=
  ¬special ∧ 1500<value ∧ 3≤workDays
def attachValue (value : Nat) := value-1500

--@ 32846 32868 | 以战前五年亲职关系认定的受养父母，单宗权益仅超1500部分入留置，挂号寄送后至少三个计入日 | 无其他亲属路径；五年为战时服务开始前紧接时间，排周末法定假，战时阵亡或规定服役残疾死亡的父母除外
theorem parentalLien (years value work : Nat) (special : Bool) :
    (priorParent years ∧ parentProperty special value work ↔
      years≥5 ∧ 0<attachValue value ∧ 3≤work ∧ ¬special) := by
  cases special <;> simp [priorParent,parentProperty,attachValue] <;> omega

def enforceLien (father mother permission : Bool) (sinceRecording : Nat) :=
  father ∧ mother ∧ permission ∧ sinceRecording < 20

--@ 32868 | 登记起第十九周年双亲均亡仍需书面同意，满二十周年不再满足执行门 | 已成立且未清偿、解除或困难豁免，按足年；非以死亡日重算二十年
theorem lienExpires (f m p : Bool) :
    (enforceLien f m p 19 ∧ ¬enforceLien f m p 20 ↔ f ∧ m ∧ p) := by
  simp [enforceLien]

def beforeApplication (accident illness agent approval : Bool) (days : Nat) :=
  0<days ∧ days≤60 ∧ (accident ∨ illness) ∧ agent ∧ approval
def warParentRetro (days : Nat) := days=0

--@ 32867 | 普通严重事故或疾病必要援助在推荐并获准时可追至申请前60日，战时阵亡父母专项文字另有限制 | 比较分支，前者非后段特殊父母；只检向前追补，紧急先于批准的支付不等于先于申请
theorem priorBenefit (d : Nat) (ill agent : Bool) :
    (beforeApplication false ill agent true d ∧ ¬warParentRetro d ↔
      1≤d ∧ d≤60 ∧ ill ∧ agent) := by
  cases ill <;> cases agent <;> simp [beforeApplication,warParentRetro] <;> omega

def generalAid (income support : Nat) (capable need : Bool) :=
  income<support ∧ ¬capable ∧ need
def resources (income annuity : Nat) (includePayment : Bool) :=
  income + if includePayment then annuity else 0

--@ 32867 32871 | 按一般收入门，误把第6B年金2500算入会误拒恰在原收入不足且加后达到支持线 | 同一比较年度，州资助服务，非联邦不计反而有损的裁量例外，客观不能自养且必要已认定，无其他调整
theorem annuityExclusion (income enough : Nat) :
    (generalAid (resources income 2500 false) enough false true ∧
      ¬generalAid (resources income 2500 true) enough false true ↔
     income<enough ∧ enough≤income+2500) := by
  simp [generalAid,resources]

def basicRetro (death : Nat) (parent : Bool) :=
  max death (if parent then 19980701 else 20051111)
def retroHome (deceased applicant thenNow : Bool) :=
  (deceased ∨ applicant) ∧ thenNow

--@ 32871 | 死亡时死者或申请人一人本州居住即过首个地域门，还须申请时申请人在州；父母起点早于配偶恰在死亡早于2005年11月11日 | 2025年7月起第三段，未再婚，战时等现役伤病致死；起点另不早于各自法定日，不估首期折算
theorem retroDifference (date : Nat) (spouse now : Bool) :
    (retroHome false spouse now ↔ spouse ∧ now) ∧
    (basicRetro date true < basicRetro date false ↔ date<20051111) := by
  simp [retroHome,basicRetro]
  omega

def spouseWords (version : Nat) (remarried : Bool) :=
  if version<20250701 then ¬remarried else True

--@ 32871 | 同为合格原配偶，旧第三段与2025年7月1日修订段单就明文再婚限制的通过集合差恰为再婚者 | 固定其他前提且按版本日比较，不裁定遗属一词范围、过渡付款、受理实务或溯及力
theorem remarriageDeletion (r : Bool) (date : Nat) :
    (spouseWords date r ∧ ¬spouseWords 20250630 r ↔ 20250701≤date ∧ r) := by
  cases r <;> simp [spouseWords]

def visual (acuity field : Nat) := acuity≤5 ∨ (5<acuity ∧ field≤20)
def payableVision (acuity field : Nat) (verified funded : Bool) :=
  visual acuity field ∧ verified ∧ funded

--@ 32871 32872 | 更佳眼矫正后视力恰5/200独立过门，6/200须视野最宽不逾20度，两者均不替代证明和拨款 | VA记录双眼永久损害，分子同以200作分母，第二枝固定有收缩缺陷，已申请并持续；verified含秘书审查向主计官证明
theorem visionBoundary (field : Nat) (verified funded : Bool) :
    (payableVision 5 field verified funded ∧ ¬payableVision 6 field verified funded ↔
     verified ∧ funded ∧ 20<field) := by
  cases verified <;> cases funded <;> simp [payableVision,visual] <;> omega

def hearingLimit (rejection inaction emergency : Bool) :=
  if rejection || inaction || emergency then 45 else 90
def secondReview (lag : Nat) := lag≤10

--@ 32857 | 行政上诉分部快速门触发时，决定与请求进一步复核的合计最迟55日，普通线100日；合计未超仍能漏单段 | 从向分部提出上诉起算，拒绝或未处理申请或紧急困难不援助，决定当日收悉；不混同秘书非正式听证后90日
theorem appealDeadlines (r f e : Bool) (decision further : Nat)
    (h : decision≤hearingLimit r f e) (p : secondReview further) :
    (decision+further≤55 ∨ (¬r ∧ ¬f ∧ ¬e ∧ decision+further≤100)) ∧
      (44+11≤55 ∧ ¬secondReview 11) := by
  cases r <;> cases f <;> cases e <;>
    simp [hearingLimit,secondReview] at * <;> omega

def interimPayment (applicantWon : Bool) (amount : Nat) :=
  if applicantWon then amount else 0
def correction (invalid : Bool) (paid allowed : Nat) := if invalid then paid else paid-allowed

--@ 32857 32858 | 申请人赢得秘书决定后代理人上诉不停止即时支付；州长与参事会支持代理人时，无效争议停全部、金额争议仅停超额 | 假定依法经分部及进一步复核的相应终局结果；比较已付中明文须偿还的基数，不另定第6节比例
theorem paymentWhileAppealed (paid allowed : Nat) (h : allowed≤paid) :
    interimPayment true paid=paid ∧
    correction false paid allowed+allowed=correction true paid allowed ∧
    (correction false paid allowed=paid ↔ allowed=0) := by
  simp [interimPayment,correction]
  omega

def fileNotice (full : Nat) (posted givenAtStart givenYearly : Bool) :=
  50<full → posted ∧ givenAtStart ∧ givenYearly

--@ 32862 | 正好50名全职不触发本款；增至51人后只张贴且每年发放，却漏掉一名兼职新雇员的入职发放即可失败 | 州内单一雇主，给定所有人员范围且其余发放齐备，张贴显著可接触，非仅退役雇员
theorem postedOnly (count : Nat) :
    (fileNotice count true false true ∧ ¬fileNotice (count+1) true false true ↔ count=50) := by
  simp [fileNotice]
  omega

def discriminationReport (day : Nat) (findings recommendations : Bool) :=
  day=301 ∧ findings ∧ recommendations
def opportunity (workforce measurable consultation : Bool) := workforce ∧ measurable ∧ consultation

--@ 32859 32860 | 五人委员会3月1日交齐歧视调查结论及建议，仍可能缺少雇主项目独立要求的可衡量目标程序 | MMDD有效日，前者调查基于退役身份的就业歧视；后者已有劳动力评估培训及征询，measurable含招聘培训留用认证评估
theorem jobsProgram (day : Nat) (goals : Bool) :
    (discriminationReport day true true ∧ ¬opportunity true goals true ↔ day=301 ∧ ¬goals) := by
  simp [discriminationReport,opportunity]

def licensingInfo (practicable tests : Bool) := practicable → tests=true
def skills (compile agencies online : Bool) := compile ∧ agencies ∧ online

--@ 32861 | 个人执照信息的可行性限定不能移植到军事技能整理与公布路径，少网站一项仍缺 | 只看考试信息与编表机关分发及网站，国家安全和隐私已遵守，其余项目齐备，不涉及个人档案公开
theorem licensingTwoDuties (feasible online : Bool) :
    (licensingInfo feasible false ∧ ¬skills true true online ↔ ¬feasible ∧ ¬online) := by
  simp [licensingInfo,skills]

def specialNotice (d : Nat) := d≤3
def penalty3 (d : Nat) (fault : Bool) := if 3<d ∧ fault then 25 else 0
def certificate (appointed : Bool) (trained certified : Nat) := appointed ∧ trained≤6 ∧ certified≤6

--@ 32863 32865 | §3任命后培训与认证均在6个月内仍可能漏3日特别照顾申请通知，逾时还要拒绝或不合理疏忽才触发25元 | 未获豁免，代理人已收到合格申请，分别从收件日与任命日起算，整月同日，不替代以后每年培训和三年测验
theorem specialCare (trained certified day : Nat) (fault : Bool) :
    (certificate true trained certified ∧ ¬specialNotice day ∧ penalty3 day fault=25 ↔
      max trained certified≤6 ∧ 3<day ∧ fault) := by
  cases fault <;> simp [certificate,specialNotice,penalty3] <;> omega

def filingCopy (photo original : Bool) := photo ∨ original
def recordedCopy (recorded attested : Bool) := recorded ∧ attested

--@ 32863 32864 | 退役证影印件足以提交，代理人录存副本要依3节取得与原件同等证据效果仍有认证门 | 同一退役证，已依申请无费录存；不判无认证时依其他证据规则能否采用
theorem copyFunctions (attested : Bool) :
    (filingCopy true false ∧ ¬recordedCopy true attested ↔ ¬attested) := by
  simp [filingCopy,recordedCopy]

def disclosure (benefit necessary order : Bool) := benefit ∨ necessary ∨ order

--@ 32865 | 保密信息若只放行依法命令，会额外阻断对退役者有益或合理必要帮助的无命令披露 | 服役援助中机密传达，比较3B(f)例外门；不判必须披露，也不免别法要求
theorem confidentiality (benefit necessary order : Bool) :
    (disclosure benefit necessary order ∧ ¬order ↔
       (benefit ∨ necessary) ∧ ¬order) := by
  cases order <;> simp [disclosure]

def ordinaryReimbursement (reduced : Bool) (amount : Nat) :=
  if reduced then amount/2 else 3*amount/4
def federalSite (residence prior : Nat) := 1≤residence ∧ residence≤48 ∧ prior<6

--@ 32865 32869 | 通常获准费用每四元原偿三元，人员违规走减额路径时降至二元，差额每四元为一元 | 非联邦土地100%制度，无附随费用；只算减额及全合规后补足该差的读法，不推具体整改期
theorem allowanceLoss (u : Nat) :
    ordinaryReimbursement false (4*u)=3*u ∧
    ordinaryReimbursement true (4*u)+u=ordinaryReimbursement false (4*u) := by
  simp [ordinaryReimbursement]
  omega

--@ 32869 | 联邦土地永久住房全额偿还的48个居住月与搬入前同镇其他住处连续6月是独立门 | 本镇受领人，依从第一至第四十八个月读法，足月无间断；不判超期后适用何率
theorem monthFortyEight (prior : Nat) :
    (federalSite 48 prior ∧ ¬federalSite 49 prior ↔ prior≤5) ∧
    ¬federalSite 1 6 := by
  unfold federalSite
  omega


def transition (death marriage : Nat) :=
  if marriage<20250701 then 20250701 else basicRetro death false

--@ 32871 | 早于2025年7月再婚，若只沿用修订正文的一般配偶追溯公式会把起点算早，差额取决于死亡日和2005年界日孰后 | St.2025 c.9 §130的特别起点，死亡先于再婚，死时与申请时居住门已满足，2025年7月起申请；只比较日期，不算期款
theorem spouseOverride (death marriage : Nat) (order : death<marriage)
    (prior : marriage<20250701) :
    transition death marriage=20250701 ∧
    basicRetro death false < transition death marriage ∧
    (basicRetro death false=death ↔ 20051111≤death) := by
  simp [transition,prior,basicRetro]
  omega

--@ 32871 | 2004年死亡、2011年再婚的合资格假例，修法前、只看修法后正文、加上过渡法三种处理各不同 | 假定居民条件成立，申请在生效后，首年不以日期的数值差表示实际款额
theorem threeReadings :
    ¬spouseWords 20250630 true ∧ spouseWords 20250701 true ∧
      basicRetro 20040101 false=20051111 ∧ transition 20040101 20110101=20250701 := by
  simp [spouseWords,transition,basicRetro]

def advanceRelease (settled agreed removed : Bool) :=
  settled ∨ agreed ∨ removed
def releaseCredit (settled : Bool) (u : Nat) := if settled then u else 0

--@ 32865 32869 | 整改计划达成可满足停止减额的一项文字条件，却不等于完全合规后才补入的款已可补 | 固定正常75%经扣减为50%、差额暂存，未到另定期限且未撤换人员；按各列选项理解，不判可自行选择
theorem cureVsPayment (settled plan : Bool) (u : Nat) (h : 0<u) :
    (advanceRelease settled plan false ∧
      ordinaryReimbursement true (4*u)+releaseCredit settled u < ordinaryReimbursement false (4*u) ↔
      ¬settled ∧ plan) := by
  cases settled <;> cases plan <;> simp [advanceRelease,ordinaryReimbursement,releaseCredit] <;> omega

def serviceDistrict (towns cities : Nat) :=
  2≤towns+cities ∧ cities≤1
def quitVote (lead : Nat) (filed : Bool) := 60≤lead ∧ filed
def pooling (towns : Nat) := 2≤towns

--@ 32847 32863 | 一市各配若干镇时，恰有一镇能达设区数量却未达共任代理人的两镇数；两市不能满足此设区门 | 相邻且表决同意，3节只谈镇数，不把市当镇；10节限每区至多一市
theorem sharedOfficer (towns : Nat) :
    ((serviceDistrict towns 1 ∧ ¬pooling towns) ↔ towns=1) ∧
    ¬serviceDistrict towns 2 := by
  unfold serviceDistrict pooling
  omega

def districtMax (certified first second : Nat) := first+second≤certified

--@ 32847 32848 | 镇在财年末退出表决提前满60日还须存送通知；本年两笔各不超核定总额仍可能超支 | 已属区、表决主体合格，区会已命付款，非过晚入区特支，核定100先付70
theorem exitAndShare (lead rest : Nat) (filed : Bool) :
    ((quitVote lead filed ∧ districtMax 100 70 rest) ↔
      60≤lead ∧ filed ∧ rest≤30) ∧ ¬districtMax 100 70 31 := by
  cases filed <;> simp [quitVote,districtMax] <;> omega

def flexibleExpense (valuation census unanimousFair : Bool) := valuation ∨ census ∨ unanimousFair
def auditAllocation (valuation : Bool) := valuation=true

--@ 32848 32852 | 普通区费可按最近普查人口或一致公平另法，年度审计费法定税值分摊不能直接复用两者 | 单选计算依据，测试授权方法，非断言计算出来的份额必不同；审计费州先垫
theorem separateApportionment (v c u : Bool) :
    (flexibleExpense v c u ∧ ¬auditAllocation v ↔ ¬v ∧ (c ∨ u)) := by
  cases v <;> simp [flexibleExpense,auditAllocation]

def advice (size sectionNo : Nat) (request : Bool) :=
  5≤size ∧ size≤15 ∧ 9<sectionNo ∧ request

--@ 32849 | 居民咨询会恰五至十五人合规，主任请求协助第10节可以触发，第9节不触发 | 假定已设立且任命合规，取无后缀节号，不推禁止自愿协助
theorem volunteers (seats : Nat) :
    (advice seats 10 true ∧ ¬advice seats 9 true ↔ 5≤seats ∧ seats≤15) := by
  simp [advice]

def communityHelp (federal hospital : Bool) := federal ∧ hospital
def separateOffice (shared pays : Bool) := shared → pays=true

--@ 32850 32851 | 协调联邦机构并争取医院支持仍不解除机构物理分离要求，同址须属发放救济或本章福利机关例外 | 以实际不独立的同址为shared，已取得现行资料，仅检协作与选址两门
theorem cooperationNotSharing (sharing pays : Bool) :
    (communityHelp true true ∧ ¬separateOffice sharing pays ↔ sharing ∧ ¬pays) := by
  simp [communityHelp,separateOffice]

def requestedRegistry (suspected : Bool) := suspected=true
def selfIdentified (reports exposed : Bool) := reports ∧ exposed

--@ 32854 32855 | 定期评估提示可能暴露即入自动登记请求范围，仍不能代替州数据库的本人申明 | 18节只用2024 c.178 §139，固定合格部署已实际暴露的警卫队员；不推已列入联邦名单，也不公开数据
theorem dualRegistry (suspect reports : Bool) :
    (requestedRegistry suspect ∧ ¬selfIdentified reports true ↔ suspect ∧ ¬reports) := by
  simp [requestedRegistry,selfIdentified]

def burialWindow (inService : Bool) (death interred apply : Nat) :=
  apply≤(if inService then interred else death)+60
def canExpend (price grant : Nat) := price ≤ 5000 ∧ grant≤4000 ∧ grant≤price
def expenseOK (age net : Nat) := net≤(if age<7 then 500 else 900)

--@ 32873 32874 | 服役中死亡、最终安葬晚十日且未告知代理人，申请差集为死亡后第61至70日；丧葬发放数值通过不保证地方获偿 | 无第7节身份排除，财产不足，代理机关调查认定，成年费用4000无排除项目；只验授权数字，非全额给付断言
theorem burialLayers (d : Nat) :
    ((burialWindow true 0 10 d ∧ ¬burialWindow false 0 10 d) ↔ 60<d ∧ d≤70) ∧
    canExpend 4000 4000 ∧ ¬expenseOK 21 4000 := by
  simp [burialWindow,canExpend,expenseOK]
  omega

--@ 32874 | 七岁与未满七岁报销费用门差集为扣除可排除项目后超过500且至多900；总额过5000不达一般发放门 | 净额已扣墓穴购买、开穴和墓园强制水泥衬垫，未以净额替代首段总额，其他条件齐
theorem childCost (net : Nat) :
    (expenseOK 7 net ∧ ¬expenseOK 6 net ↔ 500<net ∧ net≤900) ∧
    ¬canExpend 5001 net := by
  simp [expenseOK,canExpend]
  omega

def certification (generalDays burialMonths : Nat) := generalDays≤30 ∧ burialMonths≤3
def nextYear (mmdd : Nat) := mmdd≤1110
def reimbursed (general burial flag : Nat) := 3*(general+burial+flag)/4

--@ 32869 32874 32875 | 通常救济、获准安葬和国旗三笔州偿付均截至次年11月10日，旗帜安放费与一般支付经费误入每四元多报三元 | 通常费率无扣减，已获批准且费用分别合格；救济月底后30日与安葬后3个月各自起算；以四倍数消除舍入
theorem reimbursementBases (g b f placement overhead : Nat) :
    certification 30 3 ∧ nextYear 1110 ∧ ¬nextYear 1111 ∧
    reimbursed (4*g+4*overhead) (4*b) (4*f+4*placement) =
      reimbursed (4*g) (4*b) (4*f)+3*(placement+overhead) := by
  unfold certification nextYear reimbursed
  omega

def gravesSeat (veteranAvailable spouse family : Bool) (term : Nat) :=
  ¬veteranAvailable ∧ (spouse ∨ family) ∧ term≤5
def cemeteryExpansion (newSite funds : Bool) := newSite → funds=true

--@ 32875 32876 | 无合格愿任退役者时配偶可过五年任期门，但州另设墓园仍须资金可用 | 配偶为本地居民、非本人退役者；地方维护职务与州既有两园运营及增设权限分开，不把资金当当然增设
theorem cemeteryOffices (t : Nat) (funds : Bool) :
    (gravesSeat false true false t ∧ ¬cemeteryExpansion true funds ↔ t≤5 ∧ ¬funds) ∧
      ¬gravesSeat true true false t := by
  simp [gravesSeat,cemeteryExpansion]


-- Chapter 115A
def ordinaryHome (veteran : Bool) (recent : Nat) := veteran ∧ 5≤recent
def permittedRule (veteran enacted : Bool) (ever : Nat) := veteran ∧ enacted ∧ 5≤ever
def homeRoute (veteran enacted : Bool) (recent ever : Nat) :=
  ordinaryHome veteran recent ∨ permittedRule veteran enacted ever

--@ 32878 32890 32882 | 一般门须申请前紧连五年；若另按授权制定既往连续五年规则，新增者恰为其余合格、眼下不足而曾满五年者 | 115A第1、3节与§12(a)(iii)(B)，recent为紧接年数，ever为最长连续年数，enacted仅假设另规落实，不推已制定或实有床位
theorem residenceRelaxation (v rule : Bool) (recent ever : Nat) :
    (homeRoute v rule recent ever ∧ ¬ordinaryHome v recent ↔
      v ∧ rule ∧ recent<5 ∧ 5≤ever) := by
  cases v <;> cases rule <;> simp [homeRoute,ordinaryHome,permittedRule] <;> omega

--@ 32846 32867 32878 32890 | 在州外开始和完成90日合格服役后返州恰一日，通常救济居住与身份门通过不推出退役军人院普通五年门 | 本人合格退役、真实居住、从未在州连续满五年，无特别入口；不判给付金额或录取
theorem distinctResidence :
    daysVeteran 90 true ∧ localNexus false false 1 ∧ ordinaryWait false 1 ∧
      ¬ordinaryHome true 0 := by
  simp [daysVeteran,localNexus,ordinaryWait,ordinaryHome]

def mexican (date : Nat) (guard : Bool) :=
  19160619≤date ∧ date≤19170203 ∧ guard
def china (date : Nat) := 19291030≤date ∧ date≤19300630
def nicaragua (date : Nat) := 19120828≤date ∧ date≤19291030

--@ 32889 | 尼加拉瓜与中国列举日期窗仅共享1929年10月30日；墨西哥边境服务首尾日另须麻州国民警卫队身份 | 每一战役另须服役证明，交点不指同人在两地，不将历史清单扩大为现行第1节的全部条件
theorem campaignIntersection (date : Nat) (guard : Bool) :
    (china date ∧ nicaragua date ↔ date=19291030) ∧
    (mexican 19160619 guard ∧ mexican 19170203 guard ↔ guard) := by
  cases guard <;> simp [mexican,china,nicaragua] <;> omega

def alliedPoland (date : Nat) (delayed denied : Bool) :=
  19171007≤date ∧ date≤19190131 ∧ ¬delayed ∧ ¬denied

--@ 32891 32878 | 美国招募、波兰一战合格服役者于末日仍在窗内，但使第1节合资格人延后或拒绝任一即阻断 | 已具退役、信息、国籍和住所要求；另有第1节申请人已过第3节，纯历史条款
theorem patientPriority (v delay denial : Bool) :
    (ordinaryHome v 5 ∧ ¬alliedPoland 19190131 delay denial ↔ v ∧ (delay ∨ denial)) ∧
    ¬alliedPoland 19190201 false false := by
  cases v <;> cases delay <;> cases denial <;> simp [alliedPoland,ordinaryHome]

def legacy (unclaimed sinceDelivery : Nat) := 3<unclaimed ∧ 6<sinceDelivery
def petitionBook (notOwner noSupport : Bool) (years : Nat) :=
  (notOwner ∨ noSupport) ∧ years≤7

--@ 32893 32894 | 患者款交州库超过六年转遗赠基金仍可主张，存折交托管人后满七年的法定异议门按七年内另算 | 前者先无人认领逾三年且有余额，后者已满足欠款与无人认领逾二年宣誓程序；比较第七年间及超过七年两点，不判逾期其他救济
theorem twoUnclaimedAssets (ownership debt : Bool) :
    legacy 4 7 ∧ legacy 4 8 ∧
    (petitionBook ownership debt 7 ↔ ownership ∨ debt) ∧ ¬petitionBook ownership debt 8 := by
  simp [legacy,petitionBook]

def toTreasury (months : Nat) := 36<months
def bankAffidavit (months : Nat) (owed balance request : Nat) :=
  24<months ∧ request≤balance ∧ request≤owed

--@ 32893 32894 | 存折逾两年而患者款尚未逾三年的窗口为第25至36完整月，存折请求又不得越余额与欠费较少者 | 同日出院起无人认领，持有及宣誓其他内容齐备，由主席选择呈交而非自动取得；两笔独立财产
theorem bookMonths (months owed balance request : Nat) :
    (bankAffidavit months owed balance request ∧ ¬toTreasury months ↔
      25≤months ∧ months≤36 ∧ request≤min balance owed) := by
  unfold bankAffidavit toTreasury
  omega

def chapel (purpose director board : Bool) := purpose ∧ director ∧ board
def access (equal facilities : Bool) := equal ∧ facilities

--@ 32895 | 礼拜堂持续使用且院长和董事都满意不足以证明平等礼拜，另须机会与设施均满足 | 已获授权租赁，后组为各信仰患者的独立保障；不判违反此保障的租约救济
theorem worship (opportunity adequate : Bool) :
    chapel true true true ∧ (¬access opportunity adequate ↔ ¬opportunity ∨ ¬adequate) := by
  cases opportunity <;> cases adequate <;> simp [chapel,access]

def domicile (room federal state : Bool) := room ∧ federal ∧ state
def commonServices (women men : Nat) := women=men

--@ 32896 32890 | 女性申请院内居住亦须一般州门；同条件同项目男女人数虽不入等同测试，给付量不同即可不满足 | 仅普通第3节路径且联邦合格，有床位；对照同质服务一个数量坐标，数量相等不证明服务完全等同
theorem equalCare (years women men : Nat) :
    (domicile true true (decide (years≥5)) ∧ ¬commonServices women men ↔
      5≤years ∧ women≠men) := by
  simp [domicile,commonServices]

def trainingProgram (chosen approved : Bool) := chosen ∧ approved
def publicEmployeeFromGrant (received : Bool) := ¬received
def personnel31 (appointment exempt : Bool) := appointment ∧ ¬exempt

--@ 32879 32882 | 已批准的住院培训补助受领人不适用第31章，办公室普通雇员任命则原则上适用，医师培训仅有院长决定还不足 | 不额外受雇，补助与另项获秘书同意的办公室任命分开，后者无其他法定例外
theorem residentStatus (approved : Bool) :
    (trainingProgram true approved ↔ approved) ∧
    ¬publicEmployeeFromGrant true ∧ ¬personnel31 true true ∧ personnel31 true false := by
  simp [trainingProgram,publicEmployeeFromGrant,personnel31]

def director (years : Nat) (military other : Bool) :=
  5≤years ∧ (military ∨ other)
def superintendent (licensed veteran experience : Bool) := licensed ∧ (veteran ∨ experience)

--@ 32882 32884 | 非退役者可凭管理退役者经历过院长经历门仍需执照；同样经历可过办公室主任经验分支但另须五年医疗管理 | 固定长期护理机构任职且计入两类经验，末端任命提名及空缺通知另核，未把办公室监督当每日运营权
theorem administrators (experience license : Bool) (years : Nat) :
    (superintendent license false experience ∧ ¬director years false experience ↔
      license ∧ experience ∧ years<5) := by
  cases experience <;> cases license <;> simp [superintendent,director] <;> omega

def oversight (regulation evaluation consulted : Bool) := regulation ∧ evaluation ∧ consulted
def dailyManagement (superintendentRuns executiveRuns : Bool) :=
  superintendentRuns ∧ ¬executiveRuns

--@ 32882 32883 32884 | 运行规章、秘书与执行主任持续评估及院长日常管理可并存，若交执行主任日常控制即越界 | 已采取必要安全措施，仅区分权力配置；不推秘书不能监督
theorem controlsAtHome (executive consulted : Bool) :
    (oversight true true consulted ∧ dailyManagement true executive ↔ consulted ∧ ¬executive) := by
  simp [oversight,dailyManagement]

def safeAgainst (good filed disclosed cooperated : Bool) :=
  good ∧ (filed ∨ disclosed ∨ cooperated)

--@ 32885 | 调查协助者不必是投诉人；只保护投诉人的读法恰遗漏善意投诉下未投诉但披露或协助者 | 限院内员工，已证明报复性因果，善意指原投诉，披露与协助来自该投诉的调查，保密仅尽力
theorem retaliation (good filed disclosures helps : Bool) :
    (safeAgainst good filed disclosures helps ∧ ¬(good ∧ filed) ↔
      good ∧ ¬filed ∧ (disclosures ∨ helps)) := by
  cases good <;> cases filed <;> simp [safeAgainst]

def recordsReview (governor leaders committees : Bool) := governor ∧ leaders ∧ committees
def annualDonation (attorney director secretary council homes : Bool) :=
  attorney ∧ director ∧ secretary ∧ council ∧ homes

--@ 32887 32888 | 年度病历系统复核送齐州长及法定议会收件人，捐赠活动年报另送齐州级收件人仍须覆盖每所院 | 各自内容均齐，捐赠来自有益居民的非营利机构，leaders与committees分别指全部法定领导及委员会
theorem separateMail (bothLeaders allHomes : Bool) :
    (recordsReview true bothLeaders true ∧ ¬annualDonation true true true true allHomes ↔
      bothLeaders ∧ ¬allHomes) := by
  simp [recordsReview,annualDonation]

-- Chapter 115B
abbrev executiveBody (constituent housing : Bool) := constituent ∨ housing
def advocateInvestigates (within serious failure imminent : Bool) :=
  within ∧ (serious ∨ (failure ∧ imminent))

--@ 32897 32898 | 州教育办公室下属机构也在执行机关定义；未发生伤亡时，合理认定失职造成迫近重大风险即可触发调查 | 115B第2(x)，无其他机关路径；failure含对失职的合理根据，imminent含因果和严重伤亡风险，不定侵权责任
theorem nearRisk (failure risk : Bool) :
    (advocateInvestigates (decide (executiveBody true false)) false failure risk ↔ failure ∧ risk) ∧
    advocateInvestigates true true false false := by
  simp [advocateInvestigates,executiveBody]

def advocateAppointment (nominees votes previous : Nat) := nominees=3 ∧ 2≤votes ∧ previous<2
def advocateRemoval (votes : Nat) (cause written : Bool) := 2≤votes ∧ cause ∧ written

--@ 32899 | 初次及第二完整任期的任命同须三人名单和法定三人多数，免任即使有两票也另需事由及书面说明 | 完整五年任期，不将补缺余期算完整任期；书面含免任当时送达和公开，候选其他条件具备
theorem appointRemove (v terms : Nat) (cause written : Bool) :
    (advocateAppointment 3 v terms ∧ ¬advocateRemoval v cause written ↔
      2≤v ∧ terms≤1 ∧ (¬cause ∨ ¬written)) ∧ ¬advocateAppointment 3 v 2 := by
  cases cause <;> cases written <;> simp [advocateAppointment,advocateRemoval] <;> omega


-- c.33: status and civil entitlements.
def localMilitia (citizen declared fit resident : Bool) :=
  (citizen ∨ declared) ∧ fit ∧ resident
def unorganized (eligible organized : Bool) := eligible ∧ ¬organized
def militaryForces (organized drafted voluntary : Bool) := organized ∨ drafted ∨ voluntary

--@ 24028 24039 23977 | 适龄适体在州声明入籍者即使归未组织民兵，未征入且未接纳志愿时仍不在本章军力列举 | 固定30岁、非公民、无其他豁免，无个人另行任命，志愿指已依法接受，非推自动负服役义务
theorem residentClass (declared drafted accepted : Bool) :
    (localMilitia false declared true true ∧ unorganized declared false ∧
      ¬militaryForces false drafted accepted ↔ declared ∧ ¬drafted ∧ ¬accepted) := by
  simp [localMilitia,unorganized,militaryForces]

def armed (active inactive defense : Bool) := active ∨ inactive ∨ defense
def organized (forces staff retired : Bool) := forces ∨ staff ∨ retired
def guardUnit (formed compliant : Bool) := formed ∧ compliant

--@ 23978 24050 23989 | 合规授权组建的非现役警卫队也属武装力量，单因退休名册身份则仅入有组织民兵 | 封闭三类样本，成员身份独立给定，联邦组建要求已足，不把非现役当离队
theorem components (valid : Bool) :
    (guardUnit true valid ∧ armed false true false ↔ valid) ∧
    (organized false false true ∧ ¬armed false false false) := by
  simp [armed,organized,guardUnit]

def militaryBan (protectedReason separate adverse : Bool) := protectedReason ∧ (separate ∨ adverse)
def adverseWork (purpose effect : Bool) := purpose ∨ effect

--@ 24000 24009 | 军中因性取向隔离无须再有第二项歧视行为；工作利益的敌意环境分支目的与效果二择 | 两个分别适格事例，工作中以造成敌意环境方式不合理干扰，测试13(a)利益定义而非完整USERRA请求
theorem independentHarms (segregation purpose effect : Bool) :
    (militaryBan true segregation false ↔ segregation) ∧
    (adverseWork purpose effect ∧ ¬(purpose ∧ effect) ↔ purpose≠effect) := by
  cases purpose <;> cases effect <;> simp [militaryBan,adverseWork]

def employmentRights (works ordered : Bool) := works ∧ ordered
def reliefRights (resides ordered : Bool) := resides ∧ ordered

--@ 24009 24022 | 外州武装人员受命服现役，在麻工作但不居住可只过州法就业扩张门，居住不工作则相反 | 固定外州合法命令，两款州拟制范围独立，未检验联邦法本身权利
theorem crossBorder (works lives active : Bool) :
    ((employmentRights works active ∧ ¬reliefRights lives active) ↔ works ∧ ¬lives ∧ active) ∧
    ((reliefRights lives active ∧ ¬employmentRights works active) ↔ lives ∧ ¬works ∧ active) := by
  cases active <;> cases lives <;> cases works <;> simp [employmentRights,reliefRights]

def letterFirst (counter crossClaim : Bool) (afterMail : Nat) :=
  counter ∨ crossClaim ∨ 30≤afterMail
def refused (receipt today : Nat) := receipt+30≤today

--@ 24022 | 邮寄第30日可以过起诉前置时间门，若收件较晚则尚不能仅因沉默视为拒绝；反诉及交叉请求例外 | 13A(f)，收件日相对邮寄日，已满30日才作不回复判定，第三人之诉未列入例外
theorem twoPostalClocks (receipt : Nat) :
    (letterFirst false false 30 ∧ ¬refused receipt 30 ↔ 0<receipt) ∧
    (letterFirst true false 0 ∧ letterFirst false true 0 ∧ ¬letterFirst false false 0) := by
  simp [letterFirst,refused]
  omega

def civilRecovery (intent knowledge faithAware : Bool) (loss : Nat) :=
  if intent || knowledge || faithAware then max 5000 (3*loss) else max 1000 loss

--@ 24022 | 胜诉实际损失整元，明知违法即过加重门，三倍赔偿越过5000下限的最小损失为1667；一般最低1000 | 13A(g)损失按实际额，被告恶意拒绝且有理由知道为独立分支；不含律师费、93A或其他救济
theorem trebleBoundary (loss : Nat) :
    (5000<civilRecovery false true false loss ↔ 1667≤loss) ∧
    civilRecovery false false true loss > civilRecovery false false false loss := by
  simp [civilRecovery]
  omega

def annualPay (hours : Nat) := hours≤40*24
def missionFull (title32 : Bool) (day : Nat) := ¬title32 ∧ day≤30
def offsetSalary (salary base : Nat) := salary-base

--@ 24073 | 第59(a)以24小时计40日，(b)任务首30日全薪门排除Title32，(c)同薪期扣基薪不含津贴 | 州员工三类独立比较，无跨界或重合任务，基本军饷与津贴和不高于原薪，不推其他假期待遇消失
theorem payroll (hours salary base allowance : Nat) (h : base+allowance≤salary) :
    (annualPay hours ↔ hours≤960) ∧ missionFull false 30 ∧ ¬missionFull true 30 ∧
    (offsetSalary salary base > offsetSalary salary (base+allowance) ↔ 0<allowance) := by
  simp [annualPay,missionFull,offsetSalary]
  omega

def orderedPay (rate us : Nat) := max 200 rate - us
def prematureFloor (rate us : Nat) := max 200 (rate-us)

--@ 24097 24073 | 任务军酬若先保底再扣同薪期联邦给付，颠倒次序高估恰在联邦给付非零且毛额不足200加给付；州文职扣减只取基薪 | 单日38、40或41任务，拨款及权限具备，先保底作为受(c)限制的读法；联邦款示例全部为津贴，排第一月，未裁定实务
theorem offsetOrder (rate us : Nat) :
    (orderedPay rate us < prematureFloor rate us ↔ 0<us ∧ rate<200+us) ∧
      orderedPay 200 20=180 ∧ offsetSalary 200 0=200 := by
  unfold orderedPay prematureFloor offsetSalary
  omega

def trainingYear (days assemblies : Nat) := 15≤days ∧ 48≤assemblies
def stateTraining (federal : Bool) (article : Nat) :=
  ¬federal ∧ (article=60 ∨ article=61)
def includedOffset (article : Nat) := article=38 ∨ article=40 ∨ article=41 ∨ article=60
def inKind (article : Nat) (override : Bool) := includedOffset article ∧ ¬override

--@ 24076 24077 | 活跃国民警卫队年度训练至少15天并另集训48次，两类合计63个数值仍须独立过线 | 非州防卫队，无另令加训，替代操练已计入；不同单位相加只作误码测试
theorem separateTraining (days drills : Nat) (h : days+drills=63) :
    trainingYear days drills ↔ days=15 ∧ drills=48 := by
  unfold trainingYear
  omega

--@ 24097 24099 | 非联邦训练两类皆可按第83(a)考虑军饷，只有第60节另列在联邦抵扣与默认实物给养中 | 仅比较所列节号，无副官长另示，不从第61节未列推出禁止支付或提供
theorem dutyLists (s : Nat) :
    (stateTraining false s ∧ includedOffset s ∧ inKind s false ↔ s=60) ∧
    (stateTraining false s ∧ ¬inKind s false ↔ s=61) := by
  simp [stateTraining,inKind,includedOffset]
  omega

def meetingMiles (prior : Bool) (n : Nat) := prior ∧ n≤4
def travelDue (owned : Bool) (mileage commercial : Nat) := if owned then mileage else commercial

--@ 24078 24098 | 军官教学会第四次仍须事先核准里程；一般依法必须且核准出差的商业运费不随私车里程额变 | 两项权限分别比较，里程额已按当期费率计算，拨款等齐备；不推教学会当然属于必须出差
theorem travelKinds (prior : Bool) (car ticket : Nat) :
    (meetingMiles prior 4 ↔ prior) ∧ ¬meetingMiles true 5 ∧
    (travelDue true car ticket = travelDue false car ticket ↔ car=ticket) := by
  simp [meetingMiles,travelDue]

def derivative (base claim : Nat) := min base claim
def stateProduct (licensed designated : Bool) := licensed ∧ designated
def alternativeShare (equalQuality : Bool) (base claim : Nat) :=
  if equalQuality then derivative base claim else 0

--@ 24103 24104 | 同等寿险保费按一半且不超联邦基准一半，另有州赞助保险渠道不当然享此补贴 | 成员为麻州警卫队，偶数保费按半额单位；州赞助产品须有州内持照保险人及指定提供者，渠道身份不替代等同性
theorem insuranceProducts (benchmark alt : Nat) (licensed designated equivalent : Bool) :
    (derivative benchmark alt=benchmark ↔ benchmark≤alt) ∧
    (stateProduct licensed designated ∧ 0 < alternativeShare equivalent benchmark alt ↔
      licensed ∧ designated ∧ equivalent ∧ 0 < benchmark ∧ 0 < alt) ∧
    (stateProduct true true ∧ alternativeShare false benchmark alt = 0) := by
  have hp : 0 < min benchmark alt ↔ 0 < benchmark ∧ 0 < alt := by omega
  have hm : min benchmark alt=benchmark ↔ benchmark≤alt := by omega
  cases equivalent <;> simp [stateProduct,alternativeShare,derivative,hp,hm,and_assoc]

def boardPanel (n : Nat) (grade counsel medical : Bool) := n=3 ∧ grade ∧ counsel ∧ medical
def benefit (orders neglect unable : Bool) := orders ∧ ¬neglect ∧ unable
def writing (personal proxy facts : Bool) := (personal ∨ proxy) ∧ facts

--@ 24101 24107 24110 | 伤残实体门、赔偿委组成、代理签署通知各自独立；无本人签名可由代表签名补足，不能补缺医务成员 | 麻州有组织民兵依法受伤失去本职能力，无故意疏忽；三名少校以上含军法官，书面及时且信息齐备，另须任命与批准
theorem disabilityRoute (personal proxy medical : Bool) :
    (benefit true false true ∧ boardPanel 3 true true medical ∧
      writing personal proxy true ∧ ¬personal ↔ medical ∧ proxy ∧ ¬personal) ∧
    ¬benefit true true true := by
  cases personal <;> cases proxy <;> cases medical <;> simp [benefit,boardPanel,writing]

def section88Work (onlyService : Bool) := ¬onlyService
def stateEmployee (ordinary : Bool) := ordinary=true

--@ 24110 24101 | 依法履职致失能可以单独过赔偿门，却不能仅凭这段服务取得州雇员资格或其他养老金 | 假定除本段外无独立州雇用，具体事故与合理期限通知齐备；身份排除限于该服务本身
theorem nonemployment :
    benefit true false true ∧ ¬section88Work true ∧ ¬stateEmployee false := by
  simp [benefit,section88Work,stateEmployee]

def childPool (spouse : Bool) (children : Nat) :=
  if !spouse && 0<children then 200000 else 0
def parentPool (spouse : Bool) (children parents : Nat) :=
  if !spouse && children==0 && 0<parents then 200000 else 0

--@ 24101 | 无配偶时两名子女各十万且父母不分；无子女且两位合格父母才换父母平分 | 固定2019年4月2日后履职致死且未有终局决定，两时间条件均足；父母含收养并已处理优先顺序，排故意疏忽
theorem singlePayment (children : Nat) :
    childPool false 2 / 2 = 100000 ∧ parentPool false 2 2=0 ∧
    (parentPool false children 2 / 2 = 100000 ↔ children=0) ∧ childPool true children=0 := by
  simp [childPool,parentPool]
  split <;> omega

def thirdRecovery (paid recovery : Nat) := 4*(recovery-paid)

--@ 24107 24109 | 第90节获批并已支付后另有第三人赔偿，申请人只分超额的五分之四；回收五个超额单位，州留一单位 | 州已选择执行第三人责任，输出按五倍免舍入，既付定额不含别项请求
theorem subrogation (paid recovery u : Nat) :
    (0<thirdRecovery paid recovery ↔ paid<recovery) ∧
    5*(paid+5*u) - thirdRecovery paid (paid+5*u)=5*(paid+u) := by
  unfold thirdRecovery
  omega


-- §1 makes commissioned and noncommissioned seats disjoint for this test.
def enlisted (commission warrant : Bool) := ¬commission ∧ ¬warrant
def nco (commission warrant qualifyingGrade : Bool) :=
  enlisted commission warrant ∧ qualifyingGrade

--@ 23977 24038 | 士兵受审时要有一名更资深士官，第1节士官属于士兵，不能让同一席兼作委任军官 | 只比较本章法定身份，不讨论兼有不同机关委任或临时身份者；限定同一身份同一时点
theorem disjointSeats (commission warrant grade : Bool) :
    nco commission warrant grade → ¬commission := by
  intro h
  exact h.1.1

def threeTotal (officers others : Nat) := officers+others=3 ∧ officers=3
def representation (enlistedCase : Bool) (others : Nat) := enlistedCase → others≥1

--@ 23977 24038 | 若三席封闭且全体均为委任军官，士兵案件的士官席要求使该组席位约束不可满足；非士兵案件有解 | 29(a)同一次审查。两类席位按第1节互斥，others只取士官，已满足资历与指定；不是对法律无解的断言
theorem literalPanel (subjectEnlisted : Bool) :
    (∃ a b, threeTotal a b ∧ representation subjectEnlisted b) ↔ ¬subjectEnlisted := by
  constructor
  · rintro ⟨a,b,⟨h,e⟩,qualified⟩ se
    have k := qualified se
    omega
  · intro h
    exact ⟨3,0,⟨rfl,rfl⟩,fun se => False.elim (h se)⟩

--@ 24038 23977 | 三军官加一士官与三席中改一席为士官都容纳代表，前者变更总数，后者变更军官数 | 比较二种调整，不判哪种已有法律根据；固定士兵受审、法定资历、同种身份不重计
theorem panelReadings (officers : Nat) :
    (officers=3 ∧ representation true 1 ↔ officers+1=4) ∧
    (officers+1=3 ∧ representation true 1 ↔ officers=2) ∧
    ¬threeTotal 3 1 ∧ ¬threeTotal 2 1 := by
  simp [representation,threeTotal]

def testsReady (graduate eligible : Bool) := graduate ∧ eligible
def appointment (recommended approved : Bool) := recommended ∧ approved
def registered (registration lawful : Bool) := registration ∧ lawful

--@ 24030 24031 24032 | 军校毕业并持特定军衔联邦证明可过免考门，不替代州军法长注册、合法执业及推荐批准 | 同时假设适用两项资格，宪法修正案LIII条件齐备，最终由州长任命；不推应被任命
theorem waiverVsAppointment (lawful recommended approval : Bool) :
    testsReady true true ∧
    (¬(registered true lawful ∧ appointment recommended approval) ↔
      ¬lawful ∨ ¬recommended ∨ ¬approval) := by
  cases lawful <;> cases recommended <;> cases approval <;> simp [testsReady,registered,appointment]

def witnessOath (commissioned warrant other : Bool) := commissioned ∨ warrant ∨ other
def ready (oath tests : Bool) := oath ∧ tests

--@ 24033 24034 24095 | 由适格准尉监誓足过监誓人门，但履职前仍须实际宣誓签署及法定测试 | 普通国民警卫队委任军官，非退休或副官，州军或美军准尉，最低资格与委任文件另已满足
theorem qualifiedWitness (oath tests : Bool) :
    witnessOath false true false ∧ (ready oath tests ↔ ¬(¬oath ∨ ¬tests)) := by
  cases oath <;> cases tests <;> simp [witnessOath,ready]

def senior (date otherDate lower otherLower : Nat) (older : Bool) :=
  date<otherDate ∨ (date=otherDate ∧ (lower<otherLower ∨ (lower=otherLower ∧ older)))

--@ 24036 | 同衔同日任命时，年龄能改变顺位恰在此前低衔日期仍不能区分 | 只余一个可比低衔，较早日期居先，年龄不同，无其他争议
theorem rankTie (d a b : Nat) :
    (senior d d a b true ∧ ¬senior d d a b false ↔ a=b) := by
  simp [senior]
  omega

def termRetire (total last : Nat) := total≥20 ∧ last≥5
def medicalExit (count : Nat) (incapable : Bool) := 3≤count ∧ incapable
def dischargePaper (released : Bool) := released=true

--@ 24041 24042 24040 | 满20年但末段仅4年，未过年资列册门，三名医官以上确认不能履职仍有裁量退离路径；如已解职则有证明 | 未满65，末段为本州指定序列，其余年资合格，无其他列册路径；医组已依令组成
theorem medicalAlternate (count : Nat) :
    ¬termRetire 20 4 ∧ (medicalExit count true ↔ 3≤count) ∧ dischargePaper true := by
  simp [termRetire,medicalExit,dischargePaper]

def optionalDischarge (prison : Bool) (months : Nat) := prison ∨ months≥2
def dishonorable (sentence : Bool) := sentence=true

--@ 24038 24046 | 民事法院缓期监禁可入裁量解职门，却不能替代军事法庭不名誉退役判决 | 已获监禁判刑且无连续两月擅离，另审其他资格；仅判必要条件
theorem noConversion (prison sentence : Bool) :
    (optionalDischarge prison 0 ∧ ¬dishonorable sentence ↔ prison ∧ ¬sentence) := by
  simp [optionalDischarge,dishonorable]

def retiredDuty (underOrders ceremony : Bool) := underOrders ∨ ceremony
def paradeDefense (worthy parade ceremony : Bool) := worthy ∧ (parade ∨ ceremony)

--@ 24043 24115 | 名册退休者奉令须着退休衔制服，非在役且非因本人不适格退役者则在典礼或军队游行有例外 | 分属不同对象，前者典礼许可，后者不在退役回家或联邦另授权分支，未判断处罚
theorem wearDifference (ceremony : Bool) :
    (retiredDuty true ceremony ∧ ¬paradeDefense true false ceremony ↔ ¬ceremony) ∧
      paradeDefense true true false := by
  simp [retiredDuty,paradeDefense]

def ranksCode (appoint promotion reduction : Bool) := appoint ∧ promotion ∧ reduction
def discretionaryRules (chose present : Bool) := chose → present=true

--@ 24044 24045 | 招募服役解职规章可选择制定，不能因此略去任命晋升降级主体程序规章 | 只审两条授权及命令范围，前三项均考察方式与决定人，假设未行使34节授权
theorem enlistedRules (down : Bool) :
    (discretionaryRules false false ∧ ¬ranksCode true true down ↔ ¬down) := by
  simp [discretionaryRules,ranksCode]

def staffRemoval (cause hearing agreement : Bool) := cause ∧ hearing ∧ agreement
def aideRemoval (choice : Bool) := choice=true

--@ 24020 24023 | 调任州长副官可由州长随时撤换；基地消防副职有事由和听证仍受适用集体协议拘束 | 不同职务，分别由州长与消防长决定，后者平民而非一般公务员，不消除新制服人员法定条件
theorem staffRemovalGap (complied : Bool) :
    (aideRemoval true ∧ ¬staffRemoval true true complied ↔ ¬complied) := by
  simp [aideRemoval,staffRemoval]

def academicBoard (active : Nat) := 12<2*active
def removeCommandant (yes : Nat) := 12<2*yes

--@ 24026 | 满编十二人军校学术委员会，任命时七名现役达到组成门，解除校长仍另需七票，六比六不足 | 全员参与，法定顾问及校长席齐，未走辞职或届满
theorem separateMajorities (yes : Nat) :
    (academicBoard 7 ∧ ¬removeCommandant yes ↔ yes≤6) ∧ removeCommandant 7 := by
  unfold academicBoard removeCommandant
  omega

def convention (guard enlistedNumber : Nat) := guard+enlistedNumber≤30
def allowedCost (outlay hrRate : Nat) := outlay≤hrRate

--@ 24016 | 两协会年度代表合计30，首会17名留13名；单人超人事核定费率不能靠人数减少抵消 | 仅活跃警卫队代表必要费用，拨款在位且裁量同意
theorem delegates (n expense limit : Nat) :
    (convention 17 n ∧ ¬allowedCost expense limit ↔ n≤13 ∧ limit<expense) := by
  unfold convention allowedCost
  omega

def guardHours (member d₁ d₂ : Nat) := member+d₁+d₂≤130
def familyGate (service : Nat) (reup additional good remaining : Bool) :=
  20<service ∨ (reup ∧ additional ∧ good ∧ remaining)

--@ 24018 24019 | 家属分割额度与本人已用合并上限130；本人用100后，两人各要16虽各不过30仍不能同时满足 | 合格转让、直系DEERS登记，均有余座且学籍合格；不把每名家属另算130
theorem familyHours (x y : Nat) :
    (guardHours 100 x y ↔ x+y≤30) ∧ guardHours 100 16 0 ∧ guardHours 100 0 16 ∧
    ¬guardHours 100 16 16 := by
  unfold guardHours
  omega

def dependentWindow (separation age26 today : Nat) := today≤max (separation+120) age26

--@ 24019 | 已满20年整尚不能用超过20年例外；分离后十年与26岁两时点若误取较早会在两界之间漏用 | 服役年限独立于既转额度使用期，月号在同一固定日比较，界点按含当日假设；不称超过20年即可超额
theorem latestUse (s birthday today : Nat) :
    ¬familyGate 20 false false false false ∧ familyGate 21 false false false false ∧
    ((dependentWindow s birthday today ∧ ¬(today≤s+120 ∧ today≤birthday)) ↔
      min (s+120) birthday < today ∧ today≤max (s+120) birthday) := by
  simp [familyGate,dependentWindow]
  omega

def supportSeat (places full waiver requests : Nat) := full+waiver+requests≤places

--@ 24018 24019 | 缴费生与奖免生之后剩一席，本人与受让家属均能分别过余座门却不能同时占位 | 同一课程，已排除两组重复，均持续合格且各自和合计学分足，未指定谁优先
theorem lastSeat (paid scholarships : Nat) :
    supportSeat (paid+scholarships+1) paid scholarships 1 ∧
    ¬supportSeat (paid+scholarships+1) paid scholarships 2 := by
  unfold supportSeat
  omega

def appropriatedUniform (special officer : Bool) := special ∧ ¬officer
def supplied (necessary other : Bool) := necessary ∧ ¬other

--@ 23980 24037 24114 | 必需制服的一般供应不能取代特别拨款，军官另负自备义务 | 只检本章默认供应与军官自行提供的分工；把军官自备列为另有规定，不推有拨款才可个人购买
theorem clothingBudget (special : Bool) :
    supplied true false ∧ (appropriatedUniform special false ↔ special) ∧
    ¬appropriatedUniform special true ∧ ¬supplied true true := by
  simp [supplied,appropriatedUniform]

def returnDue (directed separated demanded : Bool) := directed ∨ separated ∨ demanded
def useOK (duty : Bool) := duty=true

--@ 23981 23982 | 配发品军用合法也可能须立即交还，未获副官长收回指令时离职或指挥官要求另触发 | 本人领用州财产，separated含调任或退役，正常损耗不取消返还
theorem returnProperty (separated demand : Bool) :
    (useOK true ∧ returnDue false separated demand ↔ separated ∨ demand) := by
  simp [useOK,returnDue]

def offense107 (knows issued lawful : Bool) := knows ∧ ¬issued ∧ ¬lawful
def negligentLoss (neglect : Bool) (value charge : Nat) := neglect ∧ charge=value

--@ 23984 23986 23991 | 依法领用时的持有不落107节，后来疏忽遗失仍可按评估值追偿；另案明知非法持有人罚额上限十倍 | 所有权属州或联邦，原领用人损失已调查，111节侵权路径不把相同价值重计
theorem distinctLiability (value charge fine : Nat) :
    ¬offense107 true true false ∧ offense107 true false false ∧
    (negligentLoss true value charge ∧ fine≤10*value ↔ charge=value ∧ fine≤10*charge) := by
  simp [offense107,negligentLoss]
  omega

def alternativeBond (individual schedule approved : Bool) := individual ∨ (schedule ∧ approved)
def publicPremium (s : Nat) := s=15 ∨ s=108 ∨ s=109

--@ 23987 23988 23990 | 已要求个人保函的军官改用合格统保可以替代，换函不改变州付保险公司担保费；列举并非连续节号 | 已领公物、保函条款及继任交接具备，统保含该职位且经副官长认可
theorem surety (approved : Bool) :
    (alternativeBond false true approved ↔ approved) ∧
    publicPremium 108 ∧ publicPremium 109 ∧ publicPremium 15 ∧ ¬publicPremium 107 := by
  simp [alternativeBond,publicPremium]

def accountable (verified : Bool) := ¬verified
def successor (immediate named : Bool) := immediate ∨ named

--@ 23992 23987 | 交给直接继任人可同时满足两种交接对象条件，仍未收到副官长账目无误通知时责任持续 | 卸任而非死亡或离队失踪，账册钱物全部已交；替代受领人的指定机关分别为州长和副官长
theorem transferNotRelease (governor adjutant verified : Bool) :
    successor true governor ∧ successor true adjutant ∧
    (accountable verified ↔ ¬verified) ∧
    (successor false governor ∧ ¬successor false adjutant ↔ governor ∧ ¬adjutant) := by
  simp [successor,accountable]

def perishable (spoil investigation sale secular : Bool) := spoil ∧ investigation ∧ (sale ∨ secular)

--@ 23993 | 易腐给养来不及普通处置程序时，已调查后出售和捐赠的差异在于受赠机构非宗派性 | 排除普通报废批准，固定慈善机构，指派调查、报告报送和销售款上缴另遵守
theorem charityRoute (spoil reviewed secular : Bool) :
    (perishable spoil reviewed true secular ∧ ¬perishable spoil reviewed false secular ↔
      spoil ∧ reviewed ∧ ¬secular) := by
  cases spoil <;> cases reviewed <;> simp [perishable]

def grantUse (federal protectedInterest : Bool) := federal ∧ protectedInterest
def nonmilitaryRent (paid upkeep : Nat) := upkeep=paid

--@ 23994 24003 | 联邦军方使用州财产的利益保护条件不替代军械库非军用补偿款维护专用义务 | 两条出租权限比较，均获各主管授权；正额补偿，不推非军用必须收费
theorem armoryReceipts (paid saved : Nat) (h : 0<paid) :
    grantUse true true ∧ ¬nonmilitaryRent paid 0 ∧
    (nonmilitaryRent paid saved ↔ saved=paid) := by
  simp [grantUse,nonmilitaryRent]
  omega

def treasuryGift (money securities : Bool) := money ∨ securities
def winding (equitable : Bool) := ¬equitable

--@ 23996 24112 | 已批准遗赠证券须立即交州财长，解散单位基金无公平受领者才转给财长；联邦服役临时代管不能替代解散 | 假定个人财产已依法接受且解散有余额，两种转交财长的原因分列
theorem twoDeposits (securities recipient : Bool) :
    (treasuryGift false securities ∧ winding recipient ↔ securities ∧ ¬recipient) := by
  simp [treasuryGift,winding]

def federalPeriod (duty : Bool) := duty=true
def operationsGrant (funds duty : Bool) := funds ∧ ¬duty

--@ 24112 24113 | 联邦现役期间可由副官长代管单位既有基金但不满足季度行政维护拨款的非联邦服务门 | 同单位已入美国现役，拨款足，后项本属裁量，非每季当然受款
theorem grantDuringService (duty : Bool) :
    (federalPeriod duty ∧ ¬operationsGrant true duty ↔ duty) ∧ operationsGrant true false := by
  cases duty <;> simp [federalPeriod,operationsGrant]

def forfeiture (years : Nat) := 2*5000*years
def paidHall (stateNotified : Bool) (agreement : Nat) := if stateNotified then 0 else agreement
def rentDates (bill certificate : Nat) := bill≤601 ∧ certificate≤630

--@ 23997 23998 23999 24001 | 同镇两单位共享一厅可行，若两者均持续未获保障每年没收上限一万；另有一厅合意租金到州供给并通知停止，六月两期限不互抵 | 分时比较，按整年，驻地及无州设施前提；州设施已容两单位，MMDD合法日期，只算此后无新增租金，非追缴
theorem sharedArmory (y amount : Nat) :
    forfeiture y=10000*y ∧ paidHall false amount=amount ∧ paidHall true amount=0 ∧
    rentDates 601 630 ∧ ¬rentDates 602 630 := by
  simp [forfeiture,paidHall,rentDates]

def approvedConstruction (site plans amount : Bool) := site ∧ plans ∧ amount

--@ 24007 | 新建项购地不得只批地点图纸漏总额，重建义务也不能单独替代前置审批 | 仅一般军械库新建或重建，非处置，州长批准
theorem landApproval (plans amount : Bool) :
    (¬approvedConstruction true plans amount ↔ ¬plans ∨ ¬amount) := by
  cases plans <;> cases amount <;> simp [approvedConstruction]

def foreignTraining (us localApproval : Bool) := us ∧ localApproval
def dualSanction (fine jail : Nat) := fine≤500 ∧ jail≤6
def civilDefault (fine : Nat) := 200≤fine ∧ fine≤500

--@ 24010 24011 24014 | 外军使用设施另须州长授权；已认定130节违法与另案民职失职的一般金钱上限均500，后者另有200下限 | 联邦同意入境，前者仅判131节罚金并监禁可并处，后者无明定特别罚，非称单欠授权已犯罪
theorem sanctionRanges (fine : Nat) :
    ¬foreignTraining true false ∧ dualSanction 500 6 ∧
    (dualSanction fine 6 ∧ ¬civilDefault fine ↔ fine<200) := by
  simp [foreignTraining,dualSanction,civilDefault]
  omega

def associationLaw (state federal : Bool) := state ∧ federal
def distinctUniform (approved : Bool) := approved=true

--@ 24012 24015 | 历史炮兵会社章程须不抵触两级法律，两个学员团保名并不自动保有未获准特色制服权 | 不同法定团体，制服以州长认可为门，其他32编特权另审
theorem historicalPrivileges (state federal approved : Bool) :
    (associationLaw state federal ∧ ¬distinctUniform approved ↔ state ∧ federal ∧ ¬approved) := by
  simp [associationLaw,distinctUniform,and_assoc]


def initialEnd (age : Nat) := min (age+6) 65

--@ 24024 | 非副官长初任六年受65岁截断，59岁就任可足六年而60岁不可 | 生日当日就任，年龄不到65，已获联邦认可且无提前离职或2014旧任过渡；其后两年续任仅为机会
theorem firstAppointment (age : Nat) (young : age<65) :
    (initialEnd age - age = 6 ↔ age≤59) ∧
    initialEnd 60=65 := by
  unfold initialEnd
  omega

def organizedReg (consistent : Bool) := consistent=true
def delegated (given forbidden : Bool) := given ∧ ¬forbidden
def organizationLaw (federalConflict : Bool) := ¬federalConflict

--@ 24063 24088 24089 | 州长授权副官长不消除组织规章合州法和编制令不抵触联邦法两门，法律禁止转授时授权仍不足 | 只检有组织民兵管理中的权力来源；命令与规章分别看，非称一切职权可转
theorem separateAuthority (lawful prohibited conflict : Bool) :
    (delegated true prohibited ∧ organizedReg lawful ∧ organizationLaw conflict ↔
      ¬prohibited ∧ lawful ∧ ¬conflict) := by
  simp [delegated,organizedReg,organizationLaw]

def provisions (approved furnished : Bool) := approved ∧ furnished
def surplus (kept recorded : Bool) := kept ∧ recorded

--@ 24061 24062 | 两支历史部队的特色制服分别需州长批准与副官长提供，免费接收剩余物资仍要保留州产权并记账 | 仅比较各自列明的动作，固定两队章程合规且有可用物资，未判拨款例外
theorem historicUnits (approval suppliedByState records : Bool) :
    (provisions approval suppliedByState ∧ ¬surplus true records ↔
      approval ∧ suppliedByState ∧ ¬records) := by
  simp [provisions,surplus,and_assoc]

def raiseUnits (needed lawful : Bool) := needed ∧ lawful
def dissolveUnit (short weak : Bool) := short ∨ weak

--@ 24075 24106 | 已达编制但效能未达仍可入解散审查，另建志愿单位需独立有必要 | 联邦法允许，非并列强制执行两动作；不对实际部队作判断
theorem unitChoices (need weak : Bool) :
    (dissolveUnit false weak ∧ ¬raiseUnits need true ↔ weak ∧ ¬need) := by
  simp [raiseUnits,dissolveUnit]

def escortPower (escort emergency : Bool) := escort ∨ emergency
def requiredCall (invasion uprising : Bool) := invasion ∨ uprising
def optionalAid (unrest disaster inadequate support : Bool) :=
  unrest ∨ disaster ∨ inadequate ∨ support

--@ 24048 24051 24052 | 单有自然灾害与救援必要可并过两条裁量入口，不能推出40节必须召集；另有叛乱威胁才改变本例强制门 | 无入侵，固定组织和目的适格，uprising包括威胁，非判断实际命令
theorem aidModalities (uprising : Bool) :
    (escortPower false true ∧ optionalAid false true false false ∧
      ¬requiredCall false uprising ↔ ¬uprising) := by
  simp [escortPower,requiredCall,optionalAid]

def orderedPaper (possible written signed purpose specifies : Bool) :=
  (possible → written ∧ signed) ∧ purpose ∧ ¬specifies
def acknowledged (ordered alerted : Bool) := ordered ∧ alerted

--@ 24054 24055 | 书面不可行只影响签字书面门，目的说明和立即通知独立，已发下级令不替代回报 | 第41节命令，另固定不得指定具体措施与下级命令，通知须依法定渠道
theorem mandateRecord (possible alerted : Bool) :
    (orderedPaper possible false false true false ∧ acknowledged true alerted ↔
      ¬possible ∧ alerted) ∧ ¬orderedPaper false true true false false := by
  simp [orderedPaper,acknowledged]

def mustAppear (called excused : Bool) := called ∧ ¬excused
def excuse47 (excused physician : Bool) := excused → physician=true

--@ 24057 24058 | 41节被召未休假者没有失能医师证明时，合法免除与到场义务不能任择；有证明不等于已免 | 只检到场前件，装备与服从义务另存，未判医证充分性
theorem certifiedExcuse (excused : Bool) :
    (excuse47 excused false ↔ mustAppear true excused) ∧
    (excuse47 false true ∧ mustAppear true false) := by
  simp [excuse47,mustAppear]

def fundedSection (n : Nat) := n=38 ∨ n=40 ∨ n=41 ∨ n=54 ∨ n=60 ∨ n=61
def expenseReport (ended sent : Bool) := ended → sent=true

--@ 24059 24060 | 第48节拨款开支权限与任务终止后认证不同，数字39未列在38至41中，38项有拨款仍须在服务结束后认证 | 州长已下令，取38任务已支费用，39只测试列表非实际支出，认证人为副官长或指定代表
theorem expenditure (ended sent : Bool) :
    ¬fundedSection 39 ∧ (fundedSection 38 ∧ ¬expenseReport ended sent ↔ ended ∧ ¬sent) := by
  simp [fundedSection,expenseReport]

def outsideConsent (order consent : Bool) := order ∨ consent
def vehicleApproval (order emergency need : Bool) := order ∧ (emergency ∨ need)

--@ 24049 24105 | 仅同意携州军产越州能过39节，但不足以满足89节车辆合同所需州长命令 | 两项授权分开，设自然灾害已成法定事由、车辆军用，无其他合同命令，未判采购手续
theorem orderVsConsent (consent order : Bool) :
    (outsideConsent order consent ∧ ¬vehicleApproval order true false ↔ consent ∧ ¬order) := by
  cases order <;> simp [outsideConsent,vehicleApproval]

def consentEntry (owner tenant : Bool) := owner ∨ tenant
def occupancyComp (substantial : Bool) (use harm : Nat) := harm + if substantial then use else 0
def personalBar (beyond chapter : Bool) := ¬beyond ∧ ¬chapter

--@ 24065 24066 24067 | 同一经同意的合法进入，军人个人责任排除不消除州的财产补偿，实质占用与短暂经过相差使用额 | 非紧急，必要且州长依法下令，实际占有承租人同意，非明显越权亦无258章其他规定，给定同额财损与协定使用额
theorem separateDefendants (use harm : Nat) :
    consentEntry false true ∧ personalBar false false ∧
    occupancyComp true use harm=occupancyComp false use harm+use ∧
    (0<occupancyComp false use harm ↔ 0<harm) := by
  simp [consentEntry,personalBar,occupancyComp]

def traffic64 (convenience safety : Bool) := convenience ∨ safety
def bounds65 (stopsRoad : Bool) := ¬stopsRoad
def priority50 (stationed disrupts : Bool) := stationed ∧ ¬disrupts
def sanction66 (violatesLimits interfere : Bool) := violatesLimits ∨ interfere

--@ 24080 24081 | 公共安全需要可过州长演习交通限制门，但不能由当值指挥官改以营界阻断道路 | 固定法定演习与营地，分机关及权限，不推行人通常可入
theorem roadLimits (safety blocks : Bool) :
    (traffic64 false safety ∧ ¬bounds65 blocks ↔ safety ∧ blocks) := by
  simp [traffic64,bounds65]

--@ 24064 24082 | 在依法执行公务、路口有适格指挥且不干扰消防等前提下，妨碍通行权可独立入第66节，不以越营界为前提 | 只取第50节特定通行条件，无其他违法路径，interference指对该通行权的阻碍；不推当然拘留
theorem protectedPassage (disrupts interference : Bool) :
    (priority50 true disrupts ∧ sanction66 false interference ↔
      ¬disrupts ∧ interference) := by
  simp [priority50,sanction66]

def additionalForce (allOrdered extra : Bool) (chapter : Nat) :=
  allOrdered ∧ extra ∧ (chapter=40 ∨ chapter=41)
def proclamation (written oral proclaimed : Bool) := written ∨ oral ∨ proclaimed
def muster (shortened : Bool) (months : Nat) := if shortened then months<36 else months=36

--@ 24068 24069 24070 | 只援38令不满足54补充门，41节全召仍需增员时，地方个人口头通知属列明选项，法定三年并非不可缩短 | 已符第3节例外、州长公告、接受志愿及交名册，缩短另有州长命令；仅审法律形式与期限
theorem termAndNotice (sectionNo : Nat) :
    (additionalForce true true sectionNo ↔ sectionNo=40 ∨ sectionNo=41) ∧
    ¬additionalForce true true 38 ∧ proclamation false true false ∧
      muster true 24 ∧ ¬muster false 24 := by
  simp [additionalForce,proclamation,muster]

def clasps (years : Nat) := years/3-1
def competitionPower (competition outstanding : Bool) := competition ∨ outstanding

--@ 24083 24086 | 合格服役六至八年恰一枚附扣，无竞赛或杰出表现也不改变按年限授予规则 | 不属非现役警卫队、荣誉服役整年，不累计其他识别装置，第68节属另行裁量
theorem yearAward (years : Nat) :
    (clasps years=1 ↔ 6≤years ∧ years<9) ∧ ¬competitionPower false false := by
  simp [clasps,competitionPower]
  omega

def fallbackKin (spouse child sibling parent : Bool) := ¬(spouse ∨ child ∨ sibling ∨ parent)
def fidelity (date : Nat) (entered lived guard : Bool) := 19411206<date ∧ (entered ∨ lived ∨ guard)

--@ 24084 24085 | 自由勋章侄甥递补要求无四类在世近亲，忠诚勋章的州联系可由死亡时警卫队身份独立满足且服役须晚于1941年12月6日 | 前者已属州内适格因公训练事故死者；后者另案服务相关创伤病因致死，日期为最后服役日，不混同亲属定义
theorem awards (date : Nat) (sibling guard : Bool) :
    (fallbackKin false false sibling false ∧ fidelity date false false guard ↔
      ¬sibling ∧ 19411206<date ∧ guard) := by
  simp [fallbackKin,fidelity]


-- Chapter 33A. A filter describes the named statutory conditions only.
def serviceMember (guard other : Bool) := guard ∨ other
def personalGate (guard other federal : Bool) := serviceMember guard other ∧ ¬federal
def territorial (duty efficient : Bool) := duty ∨ efficient
def crossBranch (same army air : Bool) := same ∨ army ∨ air

--@ 24116 24162 24195 24159 | 麻州国民警卫队成员在州外因非值勤时的行为受审，跨部队由陆或空军警卫队审理仍须排除联邦第十编身份并有运作联系 | 本章定义下的非值勤情形，已确立第2条事项联系，按第5条另检运作联系；不因境外排除民事管辖
theorem outsideStatus (federal efficient army air : Bool) :
    (personalGate true false federal ∧ territorial false efficient ∧ crossBranch false army air ↔
      ¬federal ∧ efficient ∧ (army ∨ air)) ∧ ¬personalGate false false false := by
  simp [personalGate,serviceMember,territorial,crossBranch]

def civilianFirst (declined dismissed attached : Bool) :=
  (declined ∨ dismissed) ∧ ¬attached
def previousTrial (finalGuilt evidenceDismissal : Bool) := finalGuilt ∨ evidenceDismissal

--@ 24162 24189 | 民刑双重违反中的非军事罪，即使普通机关撤诉也要另问危险是否附着及既往程序是否算一次审判 | 未同意再审，同一罪；此前军审证据提出后裁判前因证人缺失依控方动议撤销且被告无过错，与民事撤诉区分；第44条仅按本章
theorem priorFinding (attached finalGuilt : Bool) :
    (civilianFirst false true attached ∧ ¬previousTrial finalGuilt false ↔ ¬attached ∧ ¬finalGuilt) ∧
    ¬(civilianFirst false true attached ∧ ¬previousTrial false true) := by
  simp [civilianFirst,previousTrial]

def ordinaryCharge (elapsed excluded : Nat) := elapsed - excluded ≤ 6
def fraudHearing (years stayed : Nat) (charged : Bool) := charged ∧ ordinaryCharge years stayed

--@ 24173 24188 | 欺诈退役本身仍受六年时效约束，单凭可审该指控不恢复对退役前其他行为的追审权 | 自发生到有权军官收到宣誓控书整年，扣民事羁押等并集，无战时或重提；第3条路径另须该项定罪，其他指控另检
theorem laterDischarge (years stayed : Nat) (convicted : Bool) :
    (fraudHearing years stayed true ∧ ¬(fraudHearing years stayed true ∧ convicted) ↔
      years≤6+stayed ∧ ¬convicted) := by
  cases convicted <;> simp [fraudHearing,ordinaryCharge] <;> omega

def saving (expires received : Nat) (included : Bool) :=
  expires ≤ 180 ∧ received ≤ 180 ∧ included

--@ 24188 | 原控书有缺陷被撤，重提超过原时效仍可获救济的新增区间为到期后至撤后第一百八十日 | 本例撤时尚余整日，重提由有权者收件，所控行为同一或被原控书包含，忽略其他延展
theorem cureCharge (expires received : Nat) (included : Bool) :
    (saving expires received included ∧ expires<received ↔
      included ∧ expires<received ∧ received≤180) := by
  cases included <;> simp [saving] <;> omega

def pickup (authority harm actor : Bool) := authority ∧ harm ∧ actor
def laterOrder (issuer delivered cause : Bool) := issuer ∧ delivered ∧ cause

--@ 24220 24244 24252 | 有权人依双重合理根据带离，不能使另行委托他人决定对军官的正式拘束合法 | 不含平乱和暂时看守，只检第7条a；被拘者为军官，上级可经另一军官送达但不可转让决定权，无其他法律规章授权，触及第97条风险而非既判
theorem custodySplit (harm actor delegated : Bool) :
    (pickup true harm actor ∧ ¬laterOrder (!delegated) true (harm && actor) ↔
      harm ∧ actor ∧ delegated) ∧ laterOrder true true true := by
  cases harm <;> cases actor <;> cases delegated <;> simp [pickup,laterOrder]

def pendingSteps (notice trial dismiss release : Bool) :=
  notice ∧ (trial ∨ (dismiss ∧ release))
def processFault (delay knowing deliberate : Bool) := delay ∨ (knowing ∧ deliberate)

--@ 24117 24253 | 审前拘束后不推进审判而撤诉仍需释放及立即告知的措施；第98条不必要拖延责任不以故意违反程序为必要 | trial等表勤勉采取相应步骤，固定另一条路径确有程序未遵守；拖延归责独立认定，非缺步骤必然构罪
theorem delayVsRelease (notice release deliberate : Bool) :
    (pendingSteps notice false true release ↔ notice ∧ release) ∧
    (processFault true false deliberate ∧ ¬processFault false false deliberate) := by
  simp [pendingSteps,processFault]

def receiving (signed exception : Bool) := signed ∧ ¬exception
def properHolding (together over minor disciplinary : Bool) :=
  ¬together ∧ ¬over ∧ (¬minor ∨ disciplinary)

--@ 24128 24139 24140 | 满足接收义务不意味着可与敌俘立即同拘，纪律轻罚例外也不容增加超必要拘束 | 指定场所、州军官提交已签指控陈述、无拒收授权，待审仅有轻罚；已排除其他处罚，不处理报告时间
theorem separateCells (together over disciplinary : Bool) :
    (receiving true false ∧ properHolding together over true disciplinary ↔
      ¬together ∧ ¬over ∧ disciplinary) ∧ ¬receiving true true := by
  simp [receiving,properHolding]

def interrupted (given convicted : Bool) := given ∧ convicted
def returnToServe (given convicted answered request : Bool) :=
  interrupted given convicted ∧ answered ∧ request

--@ 24149 | 服刑中应请求移交并被普通法庭定罪足以中断，尚不足以触发返还原处继续执行 | 已实际移交，answered 指已经向普通机关履责，request 为有权军事机关返还请求
theorem interruptOnly (convicted answered request : Bool) :
    (interrupted true convicted ∧ ¬returnToServe true convicted answered request ↔
      convicted ∧ (¬answered ∨ ¬request)) := by
  cases convicted <;> simp [interrupted,returnToServe] <;> grind

def majorCombined (extra restriction : Nat) := extra≤45 ∧ restriction≤60 ∧ extra+restriction≤60

--@ 24157 | 少校对士兵额外勤务与限制连续执行，分别不超上限仍可能超合并限额 | 本部轻微过犯，两个种类实际并用且以60日为最长授权，非同步、不解释日历折算；先告知可请求军审
theorem disciplinaryCap (extra restriction : Nat) (he : extra≤45) (hr : restriction≤60) :
    (majorCombined extra restriction ↔ restriction≤60-extra) ∧ ¬majorCombined 45 16 := by
  unfold majorCombined
  omega

--@ 24157 24188 | 一般轻微过犯，非司法惩戒两年与军审六年形成不同时间窗 | 已知或应知均在事发日，收到宣誓控书与拟处罚同日，整年无排除中止，非无时限罪，未先处分
theorem disciplinaryTime (years : Nat) :
    (ordinaryCharge years 0 ∧ ¬(years≤2) ↔ 3≤years ∧ years≤6) := by
  unfold ordinaryCharge
  omega

def fullPanel (size enlisted : Nat) := size≥5 ∧ 3*enlisted≥size
def shortPanel (size enlisted : Nat) := size≥3 ∧ 3*enlisted≥size

--@ 24158 24168 | 被告士兵及时本人提出合式请求后，一般庭五名成员至少两名士兵；特别庭三名至少一名 | 法官不入成员分母，排除独任，无物理或军事紧急障碍，成员均他单位且等级资格等齐备
theorem enlistedFraction (enlisted : Nat) :
    (fullPanel 5 enlisted ↔ 2≤enlisted) ∧ (shortPanel 3 enlisted ↔ 1≤enlisted) ∧
    ¬fullPanel 4 3 := by
  unfold fullPanel shortPanel
  omega

--@ 24158 24168 24172 | 五名成员中一名士兵合法退出，补一非士兵可补人数却未补士兵配额；再增一士兵可兼顾，增两非士兵则配额进一步上升 | 初始恰两士兵，一般庭补员须当庭在法定人员前宣读既有记录证据，固定完成，持续适用已请求比例，无例外
theorem refillPanel (enlisted : Nat) :
    ¬fullPanel 4 1 ∧ ¬fullPanel 5 1 ∧ fullPanel 6 2 ∧ (fullPanel 7 enlisted ↔ enlisted≥3) := by
  unfold fullPanel
  omega

def specialLimit (months amount pay span : Nat) :=
  months≤12 ∧ 3*amount≤2*pay ∧ span≤12
def summaryLimit (months amount pay restriction : Nat) :=
  months≤1 ∧ 3*amount≤2*pay ∧ restriction≤2

--@ 24160 24161 24163 | 同为可罚的士兵案件，特别庭与简易庭没收上限在一月同分数，纯监禁长度出现分流，一般庭不受该特别上限制约 | 月薪及单月没收，整月，仅比较庭别新增限制，无异议无退役处分；一般庭仍受全章及总司令限制
theorem tribunalLimits (months amount pay : Nat) :
    (specialLimit months amount pay 1 ∧ ¬summaryLimit months amount pay 0 ↔
      2≤months ∧ months≤12 ∧ 3*amount≤2*pay) ∧
    ¬specialLimit 13 0 pay 1 := by
  unfold specialLimit summaryLimit
  omega

def generalRoute (codeOffense personalOK otherwiseLegal : Bool) :=
  codeOffense ∧ personalOK ∧ otherwiseLegal
def summaryRoute (codeOffense personalOK otherwiseLegal officer objection : Bool) :=
  generalRoute codeOffense personalOK otherwiseLegal ∧ ¬officer ∧ ¬objection

--@ 24160 24163 | 简易庭的军官排除与可受简易管辖者的异议是不同障碍，均不凭此关闭一般庭 | 非学员等，其他限制满足；异议后的改庭为可选非必然
theorem objection (officer objectionMade : Bool) :
    (generalRoute true true true ∧ ¬summaryRoute true true true officer objectionMade ↔
      officer ∨ objectionMade) := by
  simp [summaryRoute,generalRoute] <;> grind

def generalPower (wing : Bool) := wing = true
def specialPower (wing station : Bool) := generalPower wing ∨ station
def summaryPower (wing station company : Bool) := specialPower wing station ∨ company

--@ 24165 24166 24167 | 独立联队主官的召集权沿一般到特别再到简易逐层传递，独立连主官并无逆向传递 | 只列独立联队、驻站和独立连三种来源，非控告人，无上级另召、其他授权或仅一军官情形
theorem conveningChain (wing station company : Bool) :
    (summaryPower wing station company ∧ ¬generalPower wing ↔ ¬wing ∧ (station ∨ company)) ∧
    (generalPower true ∧ specialPower true false ∧ summaryPower true false false) := by
  cases wing <;> simp [summaryPower,specialPower,generalPower]

def laterDefense (witness request prosecutor : Bool) := (¬witness ∨ request) ∧ ¬prosecutor
def laterOfficer (witness investigated counsel : Bool) := ¬witness ∧ ¬investigated ∧ ¬counsel
def reviewAdvisor (witness member judge : Bool) := ¬witness ∧ ¬member ∧ ¬judge

--@ 24210 24168 24169 24170 | 同案证人因本人明确请求才可能转任辩护，却仍不得任成员、法官或复核顾问；曾代控方则请求无补 | 一般庭，无其他不合格身份，资格审查另计；顾问只指向复核机关，非所有咨询
theorem formerWitness (request prosecutor : Bool) :
    (laterDefense true request prosecutor ∧ ¬laterOfficer true false false ∧
      ¬reviewAdvisor true false false ↔ request ∧ ¬prosecutor) ∧
    ¬reviewAdvisor false true false ∧ ¬reviewAdvisor false false true := by
  simp [laterDefense,laterOfficer,reviewAdvisor]

def courtStaff (reporter sworn interpreter swornInterpreter : Bool) :=
  reporter ∧ sworn ∧ (interpreter → swornInterpreter)


--@ 24171 24187 | 书记员必配、口译员可配，选择后仍须履职前宣誓或确认 | 一般或特别军审，无外部语言保障要求，固定关系人员在被告面前作合式誓言或确认
theorem discretionaryInterpreter (sworn interpreter : Bool) :
    (courtStaff true sworn interpreter false ↔ sworn ∧ ¬interpreter) ∧
    ¬courtStaff false true true true ∧ courtStaff true true true true := by
  simp [courtStaff]

def oathPower (advocate adjutant : Bool) := advocate ∨ adjutant
def chargedProperly (officer qualified personal investigated trueBelief : Bool) :=
  officer ∧ qualified ∧ (personal ∨ investigated) ∧ trueBelief
def mayDepose (signedCharge forbidden : Bool) := signedCharge ∧ ¬forbidden

--@ 24145 24174 24194 | 仅有第136条b取证职务宣誓权不当然满足控书宣誓，直接知悉与调查择一；控书合格后仍可因正当理由禁止取证 | 本章签署人作两项法定声明，主持者为军官，只开a项军法顾问或副官路径，第49条另须书面合理通知
theorem qualifiedOath (adj investigated forbidden : Bool) :
    (mayDepose (decide (adj=true ∧ investigated=true)) forbidden ↔
      chargedProperly true (false || adj) false investigated true ∧ ¬forbidden) ∧
    ¬oathPower false false ∧ oathPower false true := by
  simp [mayDepose,chargedProperly,oathPower,and_assoc]

def swornCharge (adv adj direct inquiry : Bool) :=
  oathPower adv adj ∧ (direct ∨ inquiry)
--@ 24145 24174 | 合格军官兼a项权源与事实声明分两轴，个人知悉可代调查但不能补职权 | 发誓人及真实性声明合格，四个输入仅含a项两类军官与控书声明
theorem factsAndOffice (adv adj : Bool) :
    (swornCharge adv adj true false ↔ swornCharge adv adj false true) ∧
    ¬swornCharge false false true true ∧ ¬swornCharge true true false false := by
  simp [swornCharge,oathPower]

def questionPath (nature silence use coercion : Bool) :=
  nature ∧ silence ∧ use ∧ ¬coercion

--@ 24175 24180 | 程序规则即使沿用一般军事证据原则，也不能把漏告沉默权的嫌疑人陈述用于对付本人；三告知齐全仍受胁迫排除 | 本章适用者讯问，未涉其他违法影响或诱导，仅判第31条排除；不判断其他场合效力
theorem warningOverride (custom nature use coercion : Bool) :
    ¬(custom ∧ questionPath nature false use coercion) ∧
    (custom ∧ questionPath true true true coercion ↔ custom ∧ ¬coercion) := by
  simp [questionPath]

def hearingGate (held waived : Bool) := held ∨ waived
def writtenAdvice (writing offense jurisdiction hasReport warranted : Bool) :=
  writing ∧ offense ∧ jurisdiction ∧ (hasReport → warranted)

--@ 24176 24178 | 合法放弃初听且无报告仅去除报告证据门，不免书面意见所需的罪名与管辖认定 | 一般庭，writing含签名、结论和建议等；违第32条不当然构成管辖错误，不从程序缺陷推无权
theorem waivedReport (writing offense jurisdiction warranted : Bool) :
    (hearingGate false true ∧ writtenAdvice writing offense jurisdiction false warranted ↔
      writing ∧ offense ∧ jurisdiction) ∧
    (hearingGate true false ∧ writtenAdvice true true true true warranted ↔ warranted) := by
  simp [hearingGate,writtenAdvice]

def victimAccess (named direct requested : Bool) := named ∧ direct ∧ requested
def crossRight (testifies relevant : Bool) := testifies ∧ relevant

--@ 24176 | 初听被害人可拒证且请求取得录音，不因可取得录音便有对拒证者实际交叉询问机会 | 指控明列且声称直接受害，拒证视作本次初听不可得，不延伸至正审
theorem declinesWitness (named direct requested : Bool) :
    (victimAccess named direct requested ∧ ¬crossRight false true ↔ named ∧ direct ∧ requested) ∧
    ¬crossRight true false := by
  simp [victimAccess,crossRight]

def referralClock (days : Nat) (practicable explanation : Bool) :=
  if practicable then days≤8 else explanation=true
def afterService (days : Nat) (general objectionMade : Bool) :=
  ¬objectionMade ∨ (if general then 10 else 6) ≤ days

--@ 24177 24179 | 拘束后第八日可及时转送且同日送达，遇异议时一般庭仍要自送达另算十日 | 设转送手续齐备并于同日送达，拘束日为零，延误不可行时须书面报告；不据此设总工期
theorem twoStarts (trialDay : Nat) (h : 8≤trialDay) :
    (referralClock 8 true false ∧ afterService (trialDay-8) true true ↔ 18≤trialDay) ∧
    ¬referralClock 9 true true ∧ referralClock 9 false true := by
  simp [referralClock,afterService]
  omega

def sessionGate (days : Nat) (general adjourned : Bool) :=
  afterService days general true ∧ ¬adjourned

--@ 24179 24183 24185 | 有异议时送达后第六到九日，特别庭可过无成员开庭的时间门而一般庭不可，若已获延期仍不可如期进行 | 按39条subject to 35读，已转审合议庭、法官传讯听答辩、各方在场并记录，延期仅指法官因合理理由已酌准覆盖本日
theorem separateSessions (days : Nat) (adjourned : Bool) :
    (sessionGate days false adjourned ∧ ¬sessionGate days true adjourned ↔
      6≤days ∧ days<10 ∧ ¬adjourned) := by
  cases adjourned <;> simp [sessionGate,afterService] <;> omega

def outsideProsecutor (adv forum home : Bool) := adv ∧ forum ∧ home

--@ 24195 24170 24182 | 州外军审检方律师须同时满足开庭州及麻州律师资格，州外管辖许可不豁免第二项 | 州军事单位在外州，一般或特别庭，adv为合格军法顾问，两州最高法院资格按良好执业状态，未用辩方临时资格
theorem twoBars (adv forum home : Bool) :
    ((adv ∧ forum) ∧ ¬outsideProsecutor adv forum home ↔ adv ∧ forum ∧ ¬home) ∧
    ¬outsideProsecutor true false true := by
  cases adv <;> cases forum <;> simp [outsideProsecutor]

def evaluationViolation (witnessEvaluated counselPenalized : Bool) :=
  witnessEvaluated ∨ counselPenalized
def influenceBan (courseOnly openCourt : Bool) := ¬courseOnly ∧ ¬openCourt

--@ 24181 | 公开法庭陈述获a项例外，不替代b项考绩保护；评价证人履职与因尽力辩护压低考绩任一即触及b项 | 限有资格人员当庭陈述，考绩用于晋升，无一般课程情形
theorem evaluationFirewall (witnessEvaluated counselPenalized : Bool) :
    (¬influenceBan false true ∧ evaluationViolation witnessEvaluated counselPenalized ↔
      witnessEvaluated ∨ counselPenalized) ∧ influenceBan false false := by
  simp [influenceBan,evaluationViolation]

def retainDetail (selected approved : Bool) := ¬selected ∨ approved

--@ 24176 24182 | 初听自选军辩且可获时，原指派军辩原则退出，准许兼任属裁量 | 固定自选者取得资格且已实际代理，批准指应请求批准兼任；无民聘律师及另增助手
theorem secondCounsel (approved : Bool) :
    (retainDetail true approved ↔ approved) ∧ retainDetail false false := by
  simp [retainDetail]

def underQuota (members : Nat) (general : Bool) := members < (if general then 5 else 3)
def useStrikeNow (below cause : Bool) (remaining : Nat) :=
  below ∧ ¬cause ∧ 0<remaining

--@ 24158 24172 24186 | 一般庭降到四人须补员，但补员前如因有因回避所致不得用无因回避，如因首次无因回避所致仍须用或放弃余次 | 每方起初三次，未放弃且尚有其他成员，限对原成员；有因回避须先处理已显原因，补员后对新合格对象另计
theorem refillTiming (cause : Bool) (used : Nat) (hu : used≤3) :
    underQuota 4 true ∧ ¬underQuota 4 false ∧
    (useStrikeNow true cause (3-used) ↔ ¬cause ∧ used<3) := by
  cases cause <;> simp [underQuota,useStrikeNow] <;> omega

def pleaStands (accepted inconsistency withdrawn : Bool) := accepted ∧ ¬inconsistency ∧ ¬withdrawn
def convictionGate (validPlea : Bool) (yes present : Nat) := validPlea ∨ yes=present

--@ 24190 24199 | 已接受认罪并即时记罪后宣刑前撤回，应回到不认罪程序；少一赞成票时不能再走定罪票门 | 一般或特别庭有成员，原认罪正当完整；是否实际定罪及其他程序另计
theorem withdrawnPlea (yes : Nat) (withdrawn : Bool) :
    (pleaStands true false withdrawn ∧ convictionGate (!withdrawn) yes (yes+1) ↔ ¬withdrawn) ∧
    ¬convictionGate false yes (yes+1) ∧ ¬pleaStands true true false := by
  simp [pleaStands,convictionGate]

def compulsory (equalAccess consistent enforceable : Bool) := equalAccess ∧ consistent ∧ enforceable
def nonappearance (validFee tendered willful : Bool) := (validFee ∨ tendered) ∧ willful

--@ 24191 24192 | 跨州传唤在当地可依法执行，不免向非本章证人支付或提出差旅及费用的处罚前提 | 固定程序有效、符合本章、平等机会与送达，故意不到场；两种给付均指全额费用加里程，法院可罚不等于必须
theorem civilianSubpoena (paid tendered : Bool) :
    (compulsory true true true ∧ ¬nonappearance paid tendered true ↔ ¬paid ∧ ¬tendered) ∧
    ¬nonappearance true true false ∧ ¬compulsory true false true := by
  simp [compulsory,nonappearance] <;> grind

def contemptMember (days fine : Nat) := days≤30 ∧ (fine=0 ∨ fine=100)

--@ 24193 | 本章人员当庭威吓可同时罚一百美元及至多三十日拘束，非本章人员不直接套用这组限额 | 仅按b项字面固定罚款额，零指未选罚款；不推否定依法减处或减免
theorem combinedContempt (days : Nat) :
    (contemptMember days 100 ↔ days≤30) ∧ ¬contemptMember 31 0 ∧ ¬contemptMember 1 99 := by
  simp [contemptMember]

def depositionDistance (miles : Nat) (outside : Bool) := outside ∨ miles>100
def inquiryProof (priorParty sameIssue consent : Bool) :=
  (priorParty ∧ sameIssue) ∨ consent

--@ 24194 24196 | 庭地州内证人在百英里边界，书面证言的距离分支不通不排除取得同意后使用调查庭宣誓记录 | 前者无其他不可得等分支，后者另设无法获口证，非免官案件；均经适格认证且无其他证据障碍，不把两种记录相互替代
theorem differentRecords (miles : Nat) (consent : Bool) :
    (¬depositionDistance miles false ∧ inquiryProof false true consent ↔
      miles≤100 ∧ consent) ∧ depositionDistance 1 true := by
  simp [depositionDistance,inquiryProof]

def mentalVerdict (support present : Nat) := 2*support>present
def presentlyUnable (understand defend : Bool) := ¬understand ∨ ¬defend

--@ 24197 24199 24229 | 五人庭三票足以就责任能力特别抗辩作专门无罪判断，尚不够定罪票数；现时不能参与辩护是另一转介事由 | 合法提出，行为时因重症无法理解性质或错误性由被告清楚且令人信服证明，支持票指认可证明；分情形而非同票双用，转介州法不等于当然收治
theorem mentalVotes (support : Nat) (understand defend : Bool) :
    (mentalVerdict support 5 ∧ ¬convictionGate false support 5 ↔ support≥3 ∧ support≠5) ∧
    (¬presentlyUnable understand defend ↔ understand ∧ defend) := by
  simp [mentalVerdict,convictionGate,presentlyUnable] <;> grind

def lowerGrade (higherDoubt lowerDoubt included : Bool) :=
  higherDoubt ∧ ¬lowerDoubt ∧ included

--@ 24198 24232 | 较重层级有合理怀疑仍可能降级，不能仅凭名称较轻跳过必然包含与较轻罪自身排疑 | 按审判前指示与第79条，限既遂必含罪路径，无未遂，无对全部有罪的怀疑
theorem lesserProof (included lowerDoubt : Bool) :
    (lowerGrade true lowerDoubt included ↔ included ∧ ¬lowerDoubt) ∧
    ¬lowerGrade true true true ∧ ¬lowerGrade false false true := by
  simp [lowerGrade,and_comm]


-- Consequences, review and restoration
def recordSigner (solo judge trial : Bool) : Nat :=
  if judge then 0 else if trial then 1 else if solo then 3 else 2

--@ 24201 24171 | 独任与合议庭签证人分流恰在法官及检方律师均因法定事由不能签时，独任由书记员代 | 0法官1检方2成员3书记员，限死、失能、缺席；即使已配书记员及完整逐字记录亦不提前替代
theorem signatureSequence (judge trial : Bool) :
    (recordSigner false judge trial ≠ recordSigner true judge trial ↔ ¬judge ∧ ¬trial) ∧
    recordSigner true false false=3 ∧ recordSigner false false false=2 := by
  cases judge <;> cases trial <;> simp [recordSigner]

def submissionEnd (announcement transcript advice extensionDays : Nat) (summary : Bool) :=
  (if summary then announcement+7 else max transcript advice+10)+extensionDays

--@ 24200 24201 24211 | 确定即宣刑、认证即交付时，一般有罪庭与简易庭书面提交截止的差为三日加后到材料滞后 | 宣刑日零，认证记录与必须建议均已送达，简易庭从宣刑起，不另等副本，获准相同正当展期不超二十日，无放弃
theorem laterMaterial (copy advice extra : Nat) (he : extra≤20) :
    submissionEnd 0 copy advice extra false =
      submissionEnd 0 copy advice extra true+3+max copy advice ∧
    submissionEnd 0 copy advice extra true≤27 := by
  simp [submissionEnd]
  omega

def actTime (considered deadline waived : Nat) := min considered (min deadline waived)

--@ 24211 | 书面放弃当日视作期满，只有早于原期限及实际考虑材料时才使最早行动节点提前 | 以各事件日取最早者，不存在者给严格较大哨兵，须先履行意见等其他前提；放弃不可撤回，未计算节点后具体时刻
theorem irrevocableWaiver (considered deadline waived : Nat) :
    (actTime considered deadline waived < min considered deadline ↔
      waived<considered ∧ waived<deadline) := by
  unfold actTime
  omega

def sentenceType (cruel security irons death : Bool) (months cap : Nat) :=
  ¬cruel ∧ (irons → security) ∧ ¬death ∧ months≤cap ∧ months≤120

--@ 24202 24203 | 保管目的仅能处理戒具例外，不能突破残酷处罚、死刑或十年上限 | 军事罪，cap合并行为时手册及其他上限，整月，独立判断残酷性
theorem cumulativeCeiling (months cap : Nat) :
    (sentenceType false true true false months cap ↔ months≤min 120 cap) ∧
    ¬sentenceType true true true false 1 2 ∧ ¬sentenceType false true false true 1 2 ∧
    ¬sentenceType false false true false 1 2 := by
  simp [sentenceType]
  omega

def felonyGate (general : Bool) (possible : Nat) := general ∧ 12<possible
def convictionStatus (summary : Bool) := ¬summary

--@ 24203 24160 24161 24163 | 一般庭军事罪的重罪界线看可判而非实判，特别庭刑期受一年限制，简易庭定罪不属刑事定罪 | 对实际判一月作比较，法定最高可判按各庭及其他门合并，固定相应管辖均满足
theorem classification (possible : Nat) (h : 1≤possible) :
    (felonyGate true possible ↔ 13≤possible) ∧ ¬felonyGate false possible ∧
    specialLimit 1 0 0 0 ∧ summaryLimit 1 0 0 0 ∧ ¬convictionStatus true ∧
    (specialLimit possible 0 0 0 ↔ ¬felonyGate true possible) := by
  simp [felonyGate,specialLimit,summaryLimit,convictionStatus]
  omega

def daysCredited (sinceSentence deferred : Nat) := sinceSentence-deferred
def grantedDelay (start execution revoked : Nat) := min execution revoked - start

--@ 24204 24205 | 监禁判决日起算，申请获准暂缓后，执行令或先行撤销截断扣除区间 | 仅第57A条a，单一暂缓无其他停止，判决日起算已过整日，撤销缺席取晚哨兵，区间半开；不采c项转引
theorem deferredTime (start execution revoked now : Nat)
    (hs : start≤min execution revoked) (he : execution≤now) :
    daysCredited now (grantedDelay start execution revoked) + min execution revoked =
      now+start ∧
    (daysCredited now (grantedDelay start execution revoked)>now-execution+start ↔
      revoked<execution) := by
  unfold daysCredited grantedDelay
  omega

def authorizedPlace (stateFacility countyFacility : Bool) := stateFacility ∨ countyFacility
def housingCharge (fee legalException : Bool) := ¬fee ∨ legalException

--@ 24128 24206 24220 | 在合格场所执行监禁仍不许无授权收费，接收和执行阶段的收费例外分别检查 | 只列州及县设施，费用另有法律依据作两项输入，非本章外待遇；执行地不因已开除自动失格
theorem feeLayers (receipt custody : Bool) :
    (authorizedPlace true false ∧ housingCharge true receipt ∧ housingCharge true custody ↔
      receipt ∧ custody) ∧ ¬authorizedPlace false false ∧ housingCharge false false := by
  simp [authorizedPlace,housingCharge]

def reducedGrade (grade months : Nat) (bad : Bool) := 1<grade ∧ (bad ∨ 0<months)
def automaticLoss (months : Nat) (bad : Bool) :=
  6<months ∨ (0<months ∧ months≤6 ∧ bad)

--@ 24207 24208 | E2以上士兵获批有监禁刑，降级而未跨自动没收门恰为一至六月且无列明退役处分 | 仅一般或特别庭，bad合并不名誉与行为不良退役，排除免官，未处理暂缓、赡养豁免与另判没收
theorem gradeWithoutPayLoss (grade months : Nat) (bad : Bool)
    (hg : grade≥2) (hm : months>0) :
    (reducedGrade grade months bad ∧ ¬automaticLoss months bad ↔
      months≤6 ∧ ¬bad) := by
  cases bad <;> simp [reducedGrade,automaticLoss] <;> omega

--@ 24207 24208 | 最终七月改为六月且无退役处分，恢复先前自动没收额的条件成就，仍有监禁故降级未随之恢复 | 初始核准七个月、E3已降级并发生没收，最终仅缩减，无撤销或否准；复核各专条触发
theorem restoreOne (months : Nat) :
    (automaticLoss 7 false ∧ reducedGrade 3 7 false ∧
      ¬automaticLoss months false ∧ reducedGrade 3 months false ↔
      1≤months ∧ months≤6) := by
  simp [reducedGrade,automaticLoss] <;> omega

def earnsLoss (approved accrued due : Nat) := approved≤accrued ∧ approved≤due
def lostShare (pay benefits : Nat) (general : Bool) :=
  if general then pay+benefits else 2*pay/3

--@ 24204 24208 | 批准前已累积的薪金不因批准后到期就可没收；批准后合格期内两庭没收差为一份三分之一薪金加全部津贴 | 固定监禁未缓且七月，已覆盖批准后应计到期的薪津，薪为三倍单位，特别庭只没收薪金，不计豁免、假释
theorem accrualDate (approved accrued due u allowance : Nat) (h : approved≤due) :
    (¬earnsLoss approved accrued due ↔ accrued<approved) ∧
    lostShare (3*u) allowance false+u+allowance = lostShare (3*u) allowance true := by
  simp [earnsLoss,lostShare]
  omega

def waivedMonths (dependents : Bool) (underLoss approved : Nat) :=
  if dependents then min underLoss (min approved 6) else 0

--@ 24208 | 有受养人且七个月均应没收，即使准予六个月全额豁免，仍至少一月不在豁免内 | 已酌准，approved为实际核准月数，按整月全免，豁免额依指示给受养人，不算给本人
theorem dependentsWaiver (approved : Nat) (h : approved≤6) :
    1≤7-waivedMonths true 7 approved ∧ waivedMonths false 7 approved=0 ∧
    (7-waivedMonths true 7 approved=1 ↔ approved=6) := by
  simp [waivedMonths]
  omega

def legalError (err prejudice : Bool) := err ∧ prejudice
def reduceFinding (power included : Bool) := power ∧ included

--@ 24209 24211 24232 | 无实质损害时不能独凭法律错误否定裁判，不阻止有权者另行只核准原裁判包含的较轻罪 | 原罪含必含罪，无未遂；第60条变更与第59条核准均为权限，并非当然撤销或改判
theorem independentReduction (power included : Bool) :
    (¬legalError true false ∧ reduceFinding power included ↔ power ∧ included) ∧
    ¬reduceFinding true false := by
  simp [legalError,reduceFinding]

def newPanel (fresh acquitted : Bool) := fresh ∧ ¬acquitted
def rehearFindings (disapproved reasons evidence : Bool) := disapproved ∧ reasons ∧ evidence

--@ 24211 24214 24215 | 驳回原有罪认定与量刑并附理由仍不能以重审补足原来证据不足，开重审也不得沿用旧成员 | 仅认定重审，召集机关及副官长分别有权时，原来无罪罪项不得重试；另判量刑重审不套用
theorem rehearingBarrier (fresh evidence acquitted : Bool) :
    (rehearFindings true true evidence ∧ newPanel fresh acquitted ↔ evidence ∧ fresh ∧ ¬acquitted) ∧
    ¬rehearFindings true true false ∧ ¬newPanel false false := by
  simp [rehearFindings,newPanel]

def originalBound (months original : Nat) (mandatory newOffense : Bool) :=
  months≤original ∨ mandatory ∨ newOffense

--@ 24214 | 重审加重刑期的两项一般例外，不能使旧无罪罪项重新可审 | 同质监禁，无庭前协议变更，newOffense指初次未实质处理罪名此次定罪，不排除其他刑期限制
theorem exceptionsDoNotRetry (months original : Nat) (mandatory newOffense : Bool)
    (h : original<months) :
    (originalBound months original mandatory newOffense ↔ mandatory ∨ newOffense) ∧
    ¬newPanel true true := by
  simp [originalBound,newPanel]
  omega

def sendGeneral (correct discharge regulation : Bool) (months : Nat) :=
  correct ∨ discharge ∨ months>6 ∨ regulation
def onward (legalCorrection adequate : Bool) := legalCorrection ∧ ¬adequate

--@ 24215 24216 | 刚满六月未越量刑门，纠正建议仍会触发卷宗特别移送，继续报总司令须另看依法纠正意见与实际处理 | 已完成有罪书面复核，排除退役免官和其他规章门；通常卷宗处理服从特别移送，adequate为有利程度至少相符
theorem recordsUpward (correct legalCorrection adequate : Bool) :
    (sendGeneral correct false false 6 ∧ onward legalCorrection adequate ↔
      correct ∧ legalCorrection ∧ ¬adequate) ∧
    sendGeneral false false false 7 ∧ sendGeneral false false true 0 := by
  simp [sendGeneral,onward]

def expressWithdrawal (personal defense filed : Bool) := personal ∧ defense ∧ filed
def dischargeExecution (withdrawn internalDone reviewed lawFinal : Bool) :=
  if withdrawn then internalDone=true else reviewed ∧ lawFinal

--@ 24212 24218 24222 24215 | 双签明示撤回合规提交，仅把执行退役门切换为内部复核完成，未撤回时仍须州上诉法院审结并依法终局 | 第61条a路径，未另放弃或依b撤回，州内刑案上诉程序，内部完成含第64条后续行动，仅及列明身份处分部分
theorem executionAfterWithdrawal (defense filed internalDone : Bool) :
    (expressWithdrawal true defense filed ∧ dischargeExecution true internalDone false false ↔
      defense ∧ filed ∧ internalDone) ∧ ¬dischargeExecution false true true false ∧
    dischargeExecution false false true true := by
  simp [expressWithdrawal,dischargeExecution,and_assoc]

def requestedLawyer (stateAppeals beforeReview asked : Bool) :=
  (stateAppeals ∨ beforeReview) ∧ asked

--@ 24218 24221 | 州提起上诉，刑事上诉程序下的军法代理请求不只限于复核机关；本人上诉的c款明文则仅说复核机关 | 比较明列机关措辞，不能由此否定其他来源权利或断言两机关不重合；无公费民聘律师推论
theorem appellateRepresentation (beforeReview asked : Bool) :
    (requestedLawyer true beforeReview asked ∧ ¬requestedLawyer false beforeReview asked ↔
      asked ∧ ¬beforeReview) := by
  cases asked <;> simp [requestedLawyer]

def hearingRequired (general special bad : Bool) := general ∨ (special ∧ bad)
def revocationExecution (vacated dismissal restricted : Bool) :=
  vacated ∧ ¬dismissal ∧ ¬restricted

--@ 24223 24222 | 特别庭含行为不良退役才走列明听证，撤销缓刑后仍不得突破上诉期间的执行障碍 | special为特别庭，非一般庭，固定已请求军辩、听证及移送齐备，不含免官，未撤回未放弃且尚未终审
theorem revocationWait (bad : Bool) :
    (hearingRequired false true bad ↔ bad) ∧ hearingRequired true false false ∧
    ¬dischargeExecution false true false false ∧ ¬revocationExecution true false true := by
  simp [hearingRequired,revocationExecution,dischargeExecution]

def timelyPetition (years : Nat) (newEvidence fraud : Bool) :=
  years≤2 ∧ (newEvidence ∨ fraud)
def substituteAdmin (executed goodCause : Bool) := executed ∧ goodCause

--@ 24224 24225 24227 | 判决终局仍保留新审申请和有因改行政退役的不同途径，第三年新证据单凭本章已过申请窗却未当然封闭后者 | 以批准后周年计，已执行身份处分，总司令酌情替代，仅比较法定入口，均非必然改判
theorem finalExceptions (years : Nat) (goodCause : Bool) :
    (substituteAdmin true goodCause ∧ ¬timelyPetition years true false ↔
      goodCause ∧ 2<years) ∧ timelyPetition 2 false true ∧ ¬timelyPetition 2 false false := by
  simp [substituteAdmin,timelyPetition]

def generalRestoration (executedDismissal ordered repeated : Bool) :=
  ¬executedDismissal ∧ ¬(ordered ∧ repeated)
def creditedPeriod (old newPeriod gap : Nat) (reappointed : Bool) :=
  old + newPeriod + if reappointed then gap else 0

--@ 24226 | 已执行免官不属通常返还；新审未再免官且获重新任命时，中间期间计实际服役，即使无职位空缺 | 只算本款新增的中断计时，排除其他计资途径，重新任命及等级属裁量；普通财产权若重审重施则不返
theorem interveningService (old newPeriod gap : Nat) (reappointed : Bool) :
    ¬generalRestoration true true false ∧ ¬generalRestoration false true true ∧
    generalRestoration false true false ∧
    (creditedPeriod old newPeriod gap reappointed>old+newPeriod ↔ reappointed ∧ 0<gap) := by
  cases reappointed <;> simp [generalRestoration,creditedPeriod]

def pendingLeave (approved today : Nat) (unsuspended pendingReview : Bool) :=
  approved≤today ∧ unsuspended ∧ pendingReview

--@ 24228 24222 | 未缓列明退役处分在核准日即可能被要求休假，仍不可因已可休假就提前执行退役 | 依法规，未放弃且未撤回，复核未完，尚未提前终止休假；非自动停薪推论
theorem leaveBeforeDischarge (approved today : Nat) (unsuspended : Bool) :
    (pendingLeave approved today unsuspended true ∧ ¬dischargeExecution false true false false ↔
      approved≤today ∧ unsuspended) ∧ ¬pendingLeave approved today true false := by
  simp [pendingLeave,dischargeExecution]


-- Liability elements. Predicates stand for independent findings, not fact-finding rules.
def principal (direct aids causes : Bool) := direct ∨ aids ∨ causes
def accessory (knows assists obstruct : Bool) := knows ∧ assists ∧ obstruct

--@ 24230 24231 24162 | 仅在事后知情帮助且有阻碍追责目的触及事后帮助，不能据此倒推参与实施或单按帮助行为决定管辖 | 行为人受本章约束，前罪已遂，排除促成及代为行为；管辖按前罪，underlying表示前罪事项联系
theorem afterOnly (obstruct underlying : Bool) :
    (accessory true true obstruct ∧ ¬principal false false false ∧ underlying ↔
      obstruct ∧ underlying) ∧ principal false true false ∧ ¬accessory true true false := by
  simp [accessory,principal]

def attemptGate (specific beyond tends : Bool) := specific ∧ beyond ∧ tends
def agreementGate (agreement overt : Bool) := agreement ∧ overt
def attemptVerdict (charged included specific beyond tends : Bool) :=
  (charged ∨ included) ∧ attemptGate specific beyond tends

--@ 24234 24235 24232 | 一名共谋者已有促成行为，不等于被告本人已超过准备阶段；未遂可及必含罪，成事证据本身不排除该裁判 | 被告亲身未遂，无代责，合意成立且行为由他人所作，固定具体故意及趋向；不判竞合处罚
theorem preparationGap (beyond included : Bool) :
    (agreementGate true true ∧ ¬attemptVerdict false included true beyond true ↔
      ¬included ∨ ¬beyond) ∧ attemptVerdict true false true true true ∧
    ¬agreementGate true false := by
  cases included <;> simp [agreementGate,attemptVerdict,attemptGate]

def solicitationRate (firstGroup attempted completed : Bool) :=
  completed ∨ (firstGroup ∧ attempted)

--@ 24236 24239 24249 24254 | 第82条两组教唆按完成行为处罚的路径分歧恰在仅未遂，范围分别取第85条或94条叛变与第99条或94条煽动 | 仅比较处罚转引，均已成立教唆，结果由独立事实判断，未转引仍可处罚；不把第94条未报告纳入
theorem solicitationDisposition (attempted completed : Bool) :
    (solicitationRate true attempted completed ∧ ¬solicitationRate false attempted completed ↔
      attempted ∧ ¬completed) := by
  cases completed <;> simp [solicitationRate]

def ownEnrollment (falsehood conceal pay benefit : Bool) :=
  (falsehood ∨ conceal) ∧ (pay ∨ benefit)
def ownSeparation (falsehood conceal : Bool) := falsehood ∨ conceal
def officialProcessing (prohibited known : Bool) := prohibited ∧ known

--@ 24237 24238 24173 | 本人虚假入伍与虚假离队在未领薪津时分流，经办者明知法定不合格仍办理另判 | 两个本人案均已因明知虚假或刻意隐瞒而取得结果；经办者受本章拘束；实际属欺诈退役情形才另按第3条，未推离队一律等同退役
theorem enlistmentVsExit (pay benefits prohibited known : Bool) :
    (ownSeparation true false ∧ ¬ownEnrollment true false pay benefits ∧
      officialProcessing prohibited known ↔
      ¬pay ∧ ¬benefits ∧ prohibited ∧ known) ∧ ownEnrollment false true false true := by
  simp [ownSeparation,ownEnrollment,officialProcessing,and_assoc] <;> grind

def unexcused (authorized expected absent : Bool) := ¬authorized ∧ expected ∧ absent
def permanentExit (authorized absent permanent : Bool) := ¬authorized ∧ absent ∧ permanent
def missedDuty (assigned neglect design : Bool) := assigned ∧ (neglect ∨ design)

--@ 24239 24240 24241 24188 | 同一未经许可缺勤，第86条不含永久离开意图门，而第85条a1含；超过六年不能一概以普通时效否决第86和87条 | 第87条另设确已错过法定必参加事项且过失或故意；仅第43条a明列两罪，非司法惩戒另计；不据此判第85条其他路径
theorem absentElements (permanent neglect : Bool) (years : Nat) (hy : 6<years) :
    (unexcused false true true ∧ ¬permanentExit false true permanent ↔ ¬permanent) ∧
    (missedDuty true neglect false ↔ neglect) ∧ ¬ordinaryCharge years 0 := by
  simp [unexcused,permanentExit,missedDuty,ordinaryCharge]
  omega

def chargeTime (years excluded : Nat) (absence missed : Bool) :=
  absence ∨ missed ∨ ordinaryCharge years excluded

--@ 24188 24240 24241 | 两项明列无时限指控与普通罪的差异，仅在剔除法定停算后超过六年出现 | 开关指分别已经指控未经许可缺勤、错过规定移动的罪名，军审非第15条；整年、无战时及重提
theorem unlimitedWindow (years excluded : Nat) :
    (chargeTime years excluded true false ∧ chargeTime years excluded false true ∧
      ¬chargeTime years excluded false false ↔ years>excluded+6) := by
  simp [chargeTime,ordinaryCharge]
  omega

def officialWords (commissioned listed : Bool) := commissioned ∧ listed
def superiorDisrespect (rank command : Bool) := rank ∨ command
def officerConduct (commissioned cadet : Bool) := commissioned ∨ cadet

--@ 24116 24242 24243 24142 | 军官培养学员即使未任命也列入第133条主体，非第88条明列行为人；第89条的上级关系还可由指挥关系成立 | 本章学员符合正式教育定义，无委任，分别比较主体资格，非推言辞必为失格行为；后者对象为委任军官
theorem studentOfficer (command : Bool) :
    (officerConduct false true ∧ ¬officialWords false true ∧
      superiorDisrespect false command ↔ command) ∧ ¬officialWords true false := by
  simp [officerConduct,officialWords,superiorDisrespect]

def specificDisobedience (eligible legal willful : Bool) := eligible ∧ legal ∧ willful
def distinctOrder (known binding legal : Bool) := known ∧ binding ∧ legal

--@ 24245 24246 24247 | 有意违反合法命令的两项特定关系条款，不能机械替代明知且应遵守的其他合法命令条款 | 仅90(2)上级委任军官与91(2)准尉等两种主体场景分别赋值，92(2)非一般命令；固定已未履行，不据文本省略推严格责任
theorem lawfulnessShared (willful known binding : Bool) :
    (distinctOrder known binding true ∧ ¬specificDisobedience true true willful ↔
      known ∧ binding ∧ ¬willful) ∧ ¬specificDisobedience true false true ∧
    ¬distinctOrder true true false ∧ ¬specificDisobedience false true true := by
  simp [specificDisobedience,distinctOrder,and_assoc]

def cruelTreatment (underOrders oppressed maltreated : Bool) :=
  underOrders ∧ (oppressed ∨ maltreated)
def captiveTreatment (war authority justCause : Bool) := war ∧ authority ∧ ¬justCause

--@ 24248 24123 | 受令关系与战时被俘期间对同类被俘者有权力不是同一门槛，第105条第二种还列无正当原因 | 两情形分别比较，固定已属虐待、行为人受本章约束，第二项其余身份情境满足；不推第93条排除一般抗辩
theorem treatmentScope (underOrders war authority : Bool) :
    (cruelTreatment underOrders false true ∧ ¬captiveTreatment war authority false ↔
      underOrders ∧ (¬war ∨ ¬authority)) ∧ ¬captiveTreatment true true true := by
  cases war <;> simp [cruelTreatment,captiveTreatment]

def detainedEscape (custody confinement : Bool) := custody ∨ confinement
def keeperFault (unauthorizedRelease neglect design : Bool) :=
  unauthorizedRelease ∨ neglect ∨ design

--@ 24250 24251 | 在押者脱离与受托看守者责任可分离，不能从前者直接推出后者过失或故意 | 前者确有脱离，固定依法在押，后者未主动释放；第96条另明定不以严格合规收押为限，不延及第95条
theorem distinctActors (neglect design : Bool) :
    (detainedEscape false true ∧ ¬keeperFault false neglect design ↔
      ¬neglect ∧ ¬design) ∧ keeperFault true false false := by
  simp [detainedEscape,keeperFault] <;> grind

def documentaryWrong (knows deceive duty : Bool) := knows ∧ deceive ∧ duty
def claimPaper (knows approval : Bool) := knows ∧ approval

--@ 24125 24141 | 明知虚假文书用于向州申领款项，与履职中故意欺骗签署虚假官方文书的列明要件可分离 | 同一已签且使用文书，固定欺骗意图，对比107条第一支及132(2)A，未处理其他支与罪数
theorem falseWriting (knows duty approval : Bool) :
    (documentaryWrong knows true duty ∧ ¬claimPaper knows approval ↔
      knows ∧ duty ∧ ¬approval) ∧
    (claimPaper knows approval ∧ ¬documentaryWrong knows true duty ↔
      knows ∧ approval ∧ ¬duty) := by
  cases knows <;> simp [documentaryWrong,claimPaper]

def shortDelivery (certified delivered : Nat) (knows : Bool) :=
  knows ∧ delivered<certified

--@ 24141 | 明知少交款物以收据额为界，实交等于收据额不越界，不用另定一个重大性阈值 | 本人控制联邦或麻州为军队提供或拟提供的同类款物，向有权者交付，未判其他欺诈或一般抗辩
theorem certificateBoundary (certified delivered : Nat) (knows : Bool) :
    (shortDelivery certified delivered knows ↔ knows ∧ 0<certified-delivered) ∧
    ¬shortDelivery certified certified true := by
  cases knows <;> simp [shortDelivery] <;> omega

def militaryDamage (military authorized willful neglect : Bool) :=
  military ∧ ¬authorized ∧ (willful ∨ neglect)
def otherWaste (military willful reckless : Bool) :=
  ¬military ∧ (willful ∨ reckless)
def negligentHazard (vessel negligence : Bool) := vessel ∧ negligence

--@ 24126 24127 24129 | 仅过失造成损害的财物属性会区分第108与109条列明路径；军用船只过失致险另有不以既有损害为文字条件的路径 | 本章适用者，无授权，无故意或鲁莽；109条只比较浪费毁损分支，110条b独立认定危险，不推法外免责
theorem propertyCategories (military vessel : Bool) :
    (militaryDamage military false false true ∧ ¬otherWaste military false false ↔ military) ∧
    (negligentHazard vessel true ↔ vessel) ∧
    ¬(militaryDamage military false true false ∧ otherWaste military true false) := by
  simp [militaryDamage,otherWaste,negligentHazard]

def timelyProperty (notice delivery : Bool) := notice ∧ delivery
def privateGain (received expects : Bool) := received ∨ expects

--@ 24121 | 及时通知不代替移交，交易期待利益不以利益已实现为必要 | 固定受控遗弃财产及独立交易，利益为本人或关联人直接或间接利益，未涉及其他款
theorem separatePropertyDuties (delivery expects : Bool) :
    (timelyProperty true delivery ∧ privateGain false expects ↔ delivery ∧ expects) ∧
    ¬timelyProperty true false := by
  simp [timelyProperty,privateGain]

def ordinaryDrunk (watch duty : Bool) := ¬watch ∧ duty
def watchDrunk (watch onPost : Bool) := watch ∧ onPost

--@ 24131 24133 | 醉酒且在岗时第112与113条按哨兵或瞭望员身份互斥覆盖，漏做排除会重复归类 | 仅条文明列醉酒路径，执勤且在其岗位，非确定罪刑、值勤概念冲突或下岗后责任
theorem complementaryEntries (watch : Bool) :
    (ordinaryDrunk watch true ∨ watchDrunk watch true) ∧
    ¬(ordinaryDrunk watch true ∧ watchDrunk watch true) ∧
    (¬ordinaryDrunk watch true ∧ ¬watchDrunk watch false ↔ watch) := by
  cases watch <;> simp [ordinaryDrunk,watchDrunk]

def scheduled (named presidential federal : Bool) :=
  named ∨ (¬named ∧ presidential) ∨ (¬named ∧ ¬presidential ∧ federal)
def wrongfulPossession (wrong covered : Bool) := wrong ∧ covered

--@ 24132 | 三层名录按剩余类别读取，覆盖与并集等价，但物质入列仍不免错误持有要件 | 仅持有路径，named含列举衍生物，federal为联邦第I至V表，按文内i、ii指前两列，名单及wrongfulness独立核定
theorem schedulesUnion (named presidential federal : Bool) :
    (scheduled named presidential federal ↔ named ∨ presidential ∨ federal) ∧
    ¬wrongfulPossession false true := by
  cases named <;> cases presidential <;> simp [scheduled,wrongfulPossession]

def reportingDuty (known sent imminent prompt : Bool) :=
  known ∧ (sent ∨ imminent) ∧ ¬prompt

--@ 24134 | 未参与决斗也可能因明知挑战即将发出且未及时报告触及独立条款 | 固定未涉及其余参与路径，prompt为向适格机关及时报告，比较仅处理已发挑战的读法
theorem timelyNotice (known sent imminent prompt : Bool) :
    (reportingDuty known sent imminent prompt ∧ ¬reportingDuty known sent false prompt ↔
      known ∧ ¬sent ∧ imminent ∧ ¬prompt) := by
  cases sent <;> simp [reportingDuty]

def simulatedIllness (avoid pretends : Bool) := avoid ∧ pretends

--@ 24135 24240 | 为躲避服役装病不以已缺勤为列明门槛；未经许可实际缺勤也未以装病为必需 | 两条各取一路，已存在需到岗的指定时间地点，无权限，实际是否缺勤与装病目的分别给定
theorem absenceVsPurpose (avoid absent : Bool) :
    (simulatedIllness avoid true ∧ ¬unexcused false true absent ↔ avoid ∧ ¬absent) ∧
    (unexcused false true absent ∧ ¬simulatedIllness false true ↔ absent) := by
  simp [simulatedIllness,unexcused]

def peaceOffense (causes participates : Bool) := causes ∨ participates
def reproach (otherSubject words gestures : Bool) := otherSubject ∧ (words ∨ gestures)

--@ 24136 24137 | 受本章约束者之间挑衅手势的文字门槛不要求扰乱已发生，参与扰乱也未必指向本章另一人 | 仅比较列明要件，未作合宪性、表达保护、因果及其他抗辩判断
theorem speechAndPeace (otherSubject causes participates : Bool) :
    (reproach otherSubject false true ∧ ¬peaceOffense causes participates ↔
      otherSubject ∧ ¬causes ∧ ¬participates) ∧
    ¬reproach false true true ∧ peaceOffense false true := by
  simp [peaceOffense,reproach] <;> grind

def generalArticle (disorder neglect prejudice discredit : Bool) :=
  ((disorder ∨ neglect) ∧ prejudice) ∨ discredit

--@ 24143 24162 24116 | 第134条有损声誉路径不要求另证第一路径的秩序损害，双重违法仍依第2条审查联系 | 仅本章文本，按第1条明列134为军事罪，不将普通机关先处理的非军事罪条件套给全部双重违法；未判表达或宪法问题
theorem prejudiceAlternative (nexus discredit : Bool) :
    (generalArticle true false false discredit ∧ nexus ↔ discredit ∧ nexus) ∧
    generalArticle false true true false ∧ ¬generalArticle false true false false := by
  simp [generalArticle]


-- Degree and stage predicates refer only to the textually listed paths.
def elevatedGroup (permanent majorRefusal authorityPurpose civilRevolt beforeEnemy alleged99 : Bool) :=
  (permanent || (majorRefusal && authorityPurpose),
   civilRevolt || (beforeEnemy && alleged99))

--@ 24236 24239 24249 24254 | 第85条永久缺勤路和94条叛变路对应第82条a；94条煽动路与99条在敌前失当对应b；仅未遂时两组处罚转引不同 | 固定被教唆者只涉及所列互斥类别之一；permanent为85(a)(1)全门，majorRefusal含共同拒令，authorityPurpose为夺权目的，civilRevolt含共同与颠覆目的，alleged99为第99条列举事由；仅比较转引不推实际处罚
theorem referralClasses (intent nearEnemy : Bool) :
    elevatedGroup true false false false false false = (true,false) ∧
    elevatedGroup false true intent false false false = (intent,false) ∧
    elevatedGroup false false false true false false = (false,true) ∧
    elevatedGroup false false false false nearEnemy true = (false,nearEnemy) ∧
    solicitationRate true true false ∧ ¬solicitationRate false true false := by
  cases intent <;> cases nearEnemy <;> simp [elevatedGroup,solicitationRate]

def enumeratedAttempt (complete attempted : Bool) := complete ∨ attempted
def generalAttempt (specific beyond tends specificallyCovered : Bool) :=
  attemptGate specific beyond tends ∧ ¬specificallyCovered

--@ 24118 24122 24120 24234 | 第100条强迫路径及104条第一款明列未遂，不应一概套用第80条b的一般处罚；第102条正文只列完成行为 | 纯粹比较是否另有明列，设行为各自符合未遂门，102条假定无其他特别规定；不作罪数或实际量刑判断
theorem expressAttempt (attempted : Bool) :
    (enumeratedAttempt false attempted ∧ ¬generalAttempt true true true true ↔ attempted) ∧
    generalAttempt true true true false ∧ ¬generalAttempt true false true false := by
  simp [enumeratedAttempt,generalAttempt,attemptGate]

def wartimeStatements (war unauthorized different known : Bool) :=
  war ∧ (unauthorized ∨ (different ∧ known))

--@ 24119 | 第101条战时是两支共同前提，向有权者给出不同口令还须明知差异 | unauthorized为向无权者披露，different仅指向有权者给出与应给不符者；只做抽象构成要件比较
theorem wartimeScope (war known : Bool) :
    (wartimeStatements war true false known ∧ ¬wartimeStatements war false true known ↔
      war ∧ ¬known) ∧ ¬wartimeStatements false true true true := by
  cases war <;> simp [wartimeStatements]

def inquiryParty (investigated direct requested : Bool) :=
  investigated ∨ (direct ∧ requested)
def factsBoard (officers : Nat) (counsel : Bool) := 3≤officers ∧ counsel
def compensationBoard (officers : Nat) := 1≤officers ∧ officers≤3

--@ 24144 24148 | 一般调查庭与财产损害调查委员会若分别设立且军官人数相同，唯一共同人数为三，前者还要另配律师 | 比较两个独立程序的组成，不作机构互代；均已合法酌定召开，人数只算委任军官成员
theorem inquiriesDiffer (officers : Nat) (counsel : Bool) :
    (factsBoard officers counsel ∧ compensationBoard officers ↔ officers=3 ∧ counsel) ∧
    compensationBoard 1 ∧ ¬factsBoard 1 true := by
  cases counsel <;> simp [factsBoard,compensationBoard] <;> omega

--@ 24144 24196 | 行为被调查者须列当事人，直接利益人请求才有权列入；是否列入影响以后同一争点无同意使用记录的路径 | 本章人员，按权利均落实且未额外指定假设；一般庭非免官、宣誓记录已认证、证人不可得、其余合格
theorem recordPath (investigated direct requested : Bool) :
    (inquiryParty investigated direct requested ∧ inquiryProof true true false ↔
      investigated ∨ (direct ∧ requested)) ∧ ¬inquiryProof false true false ∧
    inquiryProof false false true := by
  simp [inquiryParty,inquiryProof]

def inspection (request code regs : Bool) := request → code ∧ regs
def escalated (believes applied refused : Bool) := believes ∧ applied ∧ refused

--@ 24146 24147 | 成员请求查阅本章及规章不以先向主官寻求救济遭拒为条件，向上级正式申诉却有此前置门 | 固定认为主官不当，查阅仅供本人阅览；正式申诉后上级须转交有权者调查，查阅不是申诉前置
theorem memberAccess (regs applied refused : Bool) :
    (¬inspection true true regs ∧ ¬escalated true applied refused ↔
      ¬regs ∧ (¬applied ∨ ¬refused)) ∧ inspection false false false := by
  cases applied <;> simp [inspection,escalated]

def apportion (total first second : Nat) (firstThere secondThere : Bool) :=
  first+second=total ∧ (first>0 → firstThere) ∧ (second>0 → secondThere)

--@ 24148 | 责任人不明但所属单位已知，核定总额只向两成员分摊且第二人未在场，则全额只能落在第一人 | 已行使分摊裁量，正额，第一人经认定在场且方案公允，未断言必须分摊，非个人过错认定
theorem presentMembersOnly (total first second : Nat) :
    (apportion total first second true false ↔ first=total ∧ second=0) ∧
    (apportion total first second true true ↔ first+second=total) := by
  simp [apportion]
  omega

def conveneByDelegation (article22 delegated : Bool) := delegated ∧ ¬article22
def independentPower (own delegated : Bool) := own ∨ delegated

--@ 24150 24165 | 总司令的一般庭召集权不能借通常委托转出，受托人本身是副官长时仍可据独立列举身份召集 | 仅第22条权限，非控方，排除其他独立权源；授权书不创设法定职务
theorem noConveyance (own delegated : Bool) :
    ¬conveneByDelegation true delegated ∧
    (independentPower own false ↔ own) ∧ conveneByDelegation false true := by
  simp [conveneByDelegation,independentPower]

def justiceFund (cost : Nat) (elsewhere : Bool) := if elsewhere then 0 else cost

--@ 24151 24192 | 若证人里程及费用已由专门拨款可付，按无其他来源的剩余口径不重复动用军法基金 | 明示将末尾限定理解为适用全列，另有拨款独立且足额；不主张唯一资金归属或两账户实际上独立
theorem expensePriority (fee miles : Nat) (other : Bool) :
    (justiceFund (fee+miles) other = 0 ↔ other ∨ (fee=0 ∧ miles=0)) ∧
    justiceFund (fee+miles) false = fee+miles := by
  cases other <;> simp [justiceFund]

def retainAvailable (fine due future : Nat) := min fine (due+future)
def garnishment (delinquent legal : Bool) := delinquent ∧ legal

--@ 24152 24193 | 对本章人员处一百美元藐视罚金，现时应付不足而连未来给付可足额扣抵，不等于可越过逾期条件扣押 | 同币种整数，只有本次罚金，支付渠道及扣抵选择已合法确定，无其他扣减；利息费用另计
theorem fineRecovery (due future : Nat) :
    (contemptMember 0 100 ∧ due<100 ∧ retainAvailable 100 due future=100 ↔
      due<100 ∧ 100≤due+future) ∧ ¬garnishment false true := by
  simp [retainAvailable,garnishment,contemptMember]
  omega

def codeVersion (transitionDate event : Nat) := transitionDate≤event

--@ 24153 24203 | 联邦军事证据规则及本州惩罚手册各取行为时版，改用庭审日版恰在变更落于其间时选错 | 每部规范独立套用同一时间判据，单次变更、生效日含当日、无持续犯或过渡条款，不推两版结果必异
theorem offenseSnapshot (change act hearing : Nat) (h : act≤hearing) :
    (¬(codeVersion change act ↔ codeVersion change hearing) ↔ act<change ∧ change≤hearing) := by
  unfold codeVersion
  omega

def immunityFor (dutyCovered didAct omission : Bool) := dutyCovered ∧ (didAct ∨ omission)
def unaffected (samePortion otherInvalid : Bool) := ¬(samePortion ∧ otherInvalid)

--@ 24154 24155 | 仅本章其他可分条款失效，不当然消灭文职人员在本章职务内不作为的个人责任豁免 | 设职务来源及豁免本身均有效，失效仅及无关条款，未判州或机构责任、联邦请求权和职权外行为
theorem severedImmunity (dutyCovered otherInvalid : Bool) :
    (unaffected false otherInvalid ∧ immunityFor dutyCovered false true ↔ dutyCovered) ∧
    ¬immunityFor false true true := by
  simp [unaffected,immunityFor]

def authorityPending (executionOrdered referenceMatched : Bool) :=
  executionOrdered ∧ referenceMatched

--@ 24205 24218 | 已命执行且州上诉待决时，若把57A(c)的67(a)校读成67A会新增暂缓裁量入口 | 第67条a在固定文本缺位，未解析按保守无匹配处理，非无权结论；只作敏感性分析，非建议更改法条
theorem crossReferenceSensitivity (executionOrdered stateAppeal : Bool) :
    (authorityPending executionOrdered stateAppeal ∧ ¬authorityPending executionOrdered false ↔
      executionOrdered ∧ stateAppeal) ∧ ¬authorityPending false true := by
  simp [authorityPending]

-- The family tuition rule and a deliberately weaker pair of individual checks.
def individualHours (spent first second : Nat) :=
  spent + first ≤ 130 ∧ spent + second ≤ 130

--@ 24018 24019 | 家属两项新增学分的合并检查与分别检查在两个一维投影上都相等，另一方取零即可见证 | 只比较学分约束，持有者先用spent学分，两名合格家属可以不申请，按申请分割、其他资格固定具备；分别检查属假想编码
theorem bothProjections (spent one : Nat) :
    ((∃ other, guardHours spent one other) ↔ ∃ other, individualHours spent one other) ∧
    ((∃ other, guardHours spent other one) ↔ ∃ other, individualHours spent other one) := by
  unfold guardHours individualHours
  constructor <;> constructor <;> rintro ⟨o,h⟩ <;> exact ⟨0,by omega⟩

--@ 24018 24019 | 两制联合差集非空的充要条件是本人所用少于130，双方各取全部余量见证；恰用完则无差 | 自然数小时、余量正时均可分别使用该额度，只检合并上限；假想审核器不是实际制度或实务错误
theorem jointDivergence (spent : Nat) :
    (∃ first second, individualHours spent first second ∧ ¬guardHours spent first second) ↔
      spent<130 := by
  unfold individualHours guardHours
  constructor
  · rintro ⟨a,b,h⟩
    omega
  · intro h
    exact ⟨130-spent,130-spent,by omega⟩

--@ 24018 24019 | 若分别另有固定个人最多可修学分，错误的分别审核与联审在所有申请结果相同恰在两项有效上限之和不超过剩余额度 | 先用不超130，个人上限是当期可报名或可申请量的外生假设，非另设法定配额；无名额竞争和既分割约束
theorem applicationRedundancy (spent u v : Nat) (h : spent≤130) :
    (∀ a b, a≤u → b≤v → (individualHours spent a b ↔ guardHours spent a b)) ↔
      min u (130-spent) + min v (130-spent) ≤ 130-spent := by
  unfold individualHours guardHours
  constructor
  · intro all
    have eq := all (min u (130-spent)) (min v (130-spent)) (by omega) (by omega)
    omega
  · intro sum a b ha hb
    omega


def conditionedAuthority (federalClassification stateOrder complies appropriate necessary : Bool) :=
  (federalClassification ∨ stateOrder) ∧ complies ∧ appropriate ∧ necessary

--@ 24021 | 联邦认定与总司令另命按二选一读时，另命最多补前一来源，不能消除规章限制、适当性与必要性 | 只比较第139节授权范围，按开头限定管辖全句，保护客体符合所列条件，规章限制已外部认定；不推必须行使
theorem limitedAuthority (federalClassification complies appropriate necessary : Bool) :
    (conditionedAuthority federalClassification true complies appropriate necessary ∧
      ¬conditionedAuthority federalClassification false complies appropriate necessary ↔
      ¬federalClassification ∧ complies ∧ appropriate ∧ necessary) ∧
    ¬conditionedAuthority true true false true true := by
  cases federalClassification <;> simp [conditionedAuthority]

--@ 24019 | 服役超过二十年者即使不延长服役也可越过(d)列举条件，已用完额度时仍不能分出正学分 | 按unless涵盖四项读，固定已合格转让场景的其他要求；不判实际发证或院校另受资助
theorem exceptionKeepsCap (years first second : Nat) (h : 20<years) :
    familyGate years false false false false ∧
    (guardHours 130 first second ↔ first=0 ∧ second=0) := by
  simp [familyGate,guardHours,h] <;> omega

end MA.Service60.Service
#print axioms MA.Service60.Service.placeVsResidence
#print axioms MA.Service60.Service.separateStatements
#print axioms MA.Service60.Service.trainingFamily
#print axioms MA.Service60.Service.parentalLien
#print axioms MA.Service60.Service.lienExpires
#print axioms MA.Service60.Service.priorBenefit
#print axioms MA.Service60.Service.annuityExclusion
#print axioms MA.Service60.Service.retroDifference
#print axioms MA.Service60.Service.remarriageDeletion
#print axioms MA.Service60.Service.visionBoundary
#print axioms MA.Service60.Service.appealDeadlines
#print axioms MA.Service60.Service.paymentWhileAppealed
#print axioms MA.Service60.Service.postedOnly
#print axioms MA.Service60.Service.jobsProgram
#print axioms MA.Service60.Service.licensingTwoDuties
#print axioms MA.Service60.Service.specialCare
#print axioms MA.Service60.Service.copyFunctions
#print axioms MA.Service60.Service.confidentiality
#print axioms MA.Service60.Service.allowanceLoss
#print axioms MA.Service60.Service.monthFortyEight
#print axioms MA.Service60.Service.spouseOverride
#print axioms MA.Service60.Service.threeReadings
#print axioms MA.Service60.Service.cureVsPayment
#print axioms MA.Service60.Service.sharedOfficer
#print axioms MA.Service60.Service.exitAndShare
#print axioms MA.Service60.Service.separateApportionment
#print axioms MA.Service60.Service.volunteers
#print axioms MA.Service60.Service.cooperationNotSharing
#print axioms MA.Service60.Service.dualRegistry
#print axioms MA.Service60.Service.burialLayers
#print axioms MA.Service60.Service.childCost
#print axioms MA.Service60.Service.reimbursementBases
#print axioms MA.Service60.Service.cemeteryOffices
#print axioms MA.Service60.Service.residenceRelaxation
#print axioms MA.Service60.Service.distinctResidence
#print axioms MA.Service60.Service.campaignIntersection
#print axioms MA.Service60.Service.patientPriority
#print axioms MA.Service60.Service.twoUnclaimedAssets
#print axioms MA.Service60.Service.bookMonths
#print axioms MA.Service60.Service.worship
#print axioms MA.Service60.Service.equalCare
#print axioms MA.Service60.Service.residentStatus
#print axioms MA.Service60.Service.administrators
#print axioms MA.Service60.Service.controlsAtHome
#print axioms MA.Service60.Service.retaliation
#print axioms MA.Service60.Service.separateMail
#print axioms MA.Service60.Service.nearRisk
#print axioms MA.Service60.Service.appointRemove
#print axioms MA.Service60.Service.residentClass
#print axioms MA.Service60.Service.components
#print axioms MA.Service60.Service.independentHarms
#print axioms MA.Service60.Service.crossBorder
#print axioms MA.Service60.Service.twoPostalClocks
#print axioms MA.Service60.Service.trebleBoundary
#print axioms MA.Service60.Service.payroll
#print axioms MA.Service60.Service.offsetOrder
#print axioms MA.Service60.Service.separateTraining
#print axioms MA.Service60.Service.dutyLists
#print axioms MA.Service60.Service.travelKinds
#print axioms MA.Service60.Service.insuranceProducts
#print axioms MA.Service60.Service.disabilityRoute
#print axioms MA.Service60.Service.nonemployment
#print axioms MA.Service60.Service.singlePayment
#print axioms MA.Service60.Service.subrogation
#print axioms MA.Service60.Service.disjointSeats
#print axioms MA.Service60.Service.literalPanel
#print axioms MA.Service60.Service.panelReadings
#print axioms MA.Service60.Service.waiverVsAppointment
#print axioms MA.Service60.Service.qualifiedWitness
#print axioms MA.Service60.Service.rankTie
#print axioms MA.Service60.Service.medicalAlternate
#print axioms MA.Service60.Service.noConversion
#print axioms MA.Service60.Service.wearDifference
#print axioms MA.Service60.Service.enlistedRules
#print axioms MA.Service60.Service.staffRemovalGap
#print axioms MA.Service60.Service.separateMajorities
#print axioms MA.Service60.Service.delegates
#print axioms MA.Service60.Service.familyHours
#print axioms MA.Service60.Service.latestUse
#print axioms MA.Service60.Service.lastSeat
#print axioms MA.Service60.Service.clothingBudget
#print axioms MA.Service60.Service.returnProperty
#print axioms MA.Service60.Service.distinctLiability
#print axioms MA.Service60.Service.surety
#print axioms MA.Service60.Service.transferNotRelease
#print axioms MA.Service60.Service.charityRoute
#print axioms MA.Service60.Service.armoryReceipts
#print axioms MA.Service60.Service.twoDeposits
#print axioms MA.Service60.Service.grantDuringService
#print axioms MA.Service60.Service.sharedArmory
#print axioms MA.Service60.Service.landApproval
#print axioms MA.Service60.Service.sanctionRanges
#print axioms MA.Service60.Service.historicalPrivileges
#print axioms MA.Service60.Service.firstAppointment
#print axioms MA.Service60.Service.separateAuthority
#print axioms MA.Service60.Service.historicUnits
#print axioms MA.Service60.Service.unitChoices
#print axioms MA.Service60.Service.aidModalities
#print axioms MA.Service60.Service.mandateRecord
#print axioms MA.Service60.Service.certifiedExcuse
#print axioms MA.Service60.Service.expenditure
#print axioms MA.Service60.Service.orderVsConsent
#print axioms MA.Service60.Service.separateDefendants
#print axioms MA.Service60.Service.roadLimits
#print axioms MA.Service60.Service.protectedPassage
#print axioms MA.Service60.Service.termAndNotice
#print axioms MA.Service60.Service.yearAward
#print axioms MA.Service60.Service.awards
#print axioms MA.Service60.Service.outsideStatus
#print axioms MA.Service60.Service.priorFinding
#print axioms MA.Service60.Service.laterDischarge
#print axioms MA.Service60.Service.cureCharge
#print axioms MA.Service60.Service.custodySplit
#print axioms MA.Service60.Service.delayVsRelease
#print axioms MA.Service60.Service.separateCells
#print axioms MA.Service60.Service.interruptOnly
#print axioms MA.Service60.Service.disciplinaryCap
#print axioms MA.Service60.Service.disciplinaryTime
#print axioms MA.Service60.Service.enlistedFraction
#print axioms MA.Service60.Service.refillPanel
#print axioms MA.Service60.Service.tribunalLimits
#print axioms MA.Service60.Service.objection
#print axioms MA.Service60.Service.conveningChain
#print axioms MA.Service60.Service.formerWitness
#print axioms MA.Service60.Service.discretionaryInterpreter
#print axioms MA.Service60.Service.qualifiedOath
#print axioms MA.Service60.Service.factsAndOffice
#print axioms MA.Service60.Service.warningOverride
#print axioms MA.Service60.Service.waivedReport
#print axioms MA.Service60.Service.declinesWitness
#print axioms MA.Service60.Service.twoStarts
#print axioms MA.Service60.Service.separateSessions
#print axioms MA.Service60.Service.twoBars
#print axioms MA.Service60.Service.evaluationFirewall
#print axioms MA.Service60.Service.secondCounsel
#print axioms MA.Service60.Service.refillTiming
#print axioms MA.Service60.Service.withdrawnPlea
#print axioms MA.Service60.Service.civilianSubpoena
#print axioms MA.Service60.Service.combinedContempt
#print axioms MA.Service60.Service.differentRecords
#print axioms MA.Service60.Service.mentalVotes
#print axioms MA.Service60.Service.lesserProof
#print axioms MA.Service60.Service.signatureSequence
#print axioms MA.Service60.Service.laterMaterial
#print axioms MA.Service60.Service.irrevocableWaiver
#print axioms MA.Service60.Service.cumulativeCeiling
#print axioms MA.Service60.Service.classification
#print axioms MA.Service60.Service.deferredTime
#print axioms MA.Service60.Service.feeLayers
#print axioms MA.Service60.Service.gradeWithoutPayLoss
#print axioms MA.Service60.Service.restoreOne
#print axioms MA.Service60.Service.accrualDate
#print axioms MA.Service60.Service.dependentsWaiver
#print axioms MA.Service60.Service.independentReduction
#print axioms MA.Service60.Service.rehearingBarrier
#print axioms MA.Service60.Service.exceptionsDoNotRetry
#print axioms MA.Service60.Service.recordsUpward
#print axioms MA.Service60.Service.executionAfterWithdrawal
#print axioms MA.Service60.Service.appellateRepresentation
#print axioms MA.Service60.Service.revocationWait
#print axioms MA.Service60.Service.finalExceptions
#print axioms MA.Service60.Service.interveningService
#print axioms MA.Service60.Service.leaveBeforeDischarge
#print axioms MA.Service60.Service.afterOnly
#print axioms MA.Service60.Service.preparationGap
#print axioms MA.Service60.Service.solicitationDisposition
#print axioms MA.Service60.Service.enlistmentVsExit
#print axioms MA.Service60.Service.absentElements
#print axioms MA.Service60.Service.unlimitedWindow
#print axioms MA.Service60.Service.studentOfficer
#print axioms MA.Service60.Service.lawfulnessShared
#print axioms MA.Service60.Service.treatmentScope
#print axioms MA.Service60.Service.distinctActors
#print axioms MA.Service60.Service.falseWriting
#print axioms MA.Service60.Service.certificateBoundary
#print axioms MA.Service60.Service.propertyCategories
#print axioms MA.Service60.Service.separatePropertyDuties
#print axioms MA.Service60.Service.complementaryEntries
#print axioms MA.Service60.Service.schedulesUnion
#print axioms MA.Service60.Service.timelyNotice
#print axioms MA.Service60.Service.absenceVsPurpose
#print axioms MA.Service60.Service.speechAndPeace
#print axioms MA.Service60.Service.prejudiceAlternative
#print axioms MA.Service60.Service.referralClasses
#print axioms MA.Service60.Service.expressAttempt
#print axioms MA.Service60.Service.wartimeScope
#print axioms MA.Service60.Service.inquiriesDiffer
#print axioms MA.Service60.Service.recordPath
#print axioms MA.Service60.Service.memberAccess
#print axioms MA.Service60.Service.presentMembersOnly
#print axioms MA.Service60.Service.noConveyance
#print axioms MA.Service60.Service.expensePriority
#print axioms MA.Service60.Service.fineRecovery
#print axioms MA.Service60.Service.offenseSnapshot
#print axioms MA.Service60.Service.severedImmunity
#print axioms MA.Service60.Service.crossReferenceSensitivity
#print axioms MA.Service60.Service.bothProjections
#print axioms MA.Service60.Service.jointDivergence
#print axioms MA.Service60.Service.applicationRedundancy
#print axioms MA.Service60.Service.limitedAuthority
#print axioms MA.Service60.Service.exceptionKeepsCap

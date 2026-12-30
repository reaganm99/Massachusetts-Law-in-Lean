import Std
namespace MA.Corporate61.Corporate
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter155/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section83A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156B/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section1.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section1.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section1.40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section1.50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.03
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.04
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.05
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.06
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.07
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.08
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section10.22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.03
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.06
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.07
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section11.08
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section12.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section12.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section14.40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.06
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section15.23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section17.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section17.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section17.03
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section17.04
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section2.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section2.07
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section3.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section3.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section3.03
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section3.04
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.03
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section6.31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section7.23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section7.29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section7.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section7.32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.01
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.02
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section8.59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156D/Section9.56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter157B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter158/Section9


-- Professional corporations. Membership in a statutory list is distinct
-- from substantive qualifications and from a final agency determination.
def generalScope (domestic stock profit exclusion express oldConflict professionalConflict : Bool) :=
  ((domestic ∧ stock ∧ profit ∧ ¬exclusion) ∨ express) ∧ ¬oldConflict ∧ ¬professionalConflict
def residual156A (inconsistent : Bool) := ¬inconsistent

--@ 36268 35967 | 专业公司冲突部分排除一般公司法，其他法明确援引能排通常行业排除却不能绕过冲突限定 | 第156D章17.01两分支只取明确援引范围内事项，专业公司按156A §4，旧特许冲突指1831年3月11日前不可修废而仍有效部分
theorem purposeOverride (inconsistent express : Bool) :
    (generalScope true true true false false false inconsistent ↔ residual156A inconsistent) ∧
    (generalScope true true true true express false inconsistent ↔ express ∧ ¬inconsistent) ∧
    ¬generalScope true true true true true true false := by
  simp [generalScope,residual156A]

def otherProfession (licensingOnly permitted opted forbidden : Bool) :=
  licensingOnly ∧ (permitted ∨ (opted ∧ ¬forbidden))
def combinedPractice (first second prohibition : Bool) :=
  first ∧ second ∧ ¬prohibition

--@ 35965 35966 35964 | 非列举职业在监管机关沉默时可走选择且无禁止路径；两门职业分别过关不排除跨职业组合被明令禁止 | 限仅凭麻州执照可做的工作，禁止组合的规章已合法制定且符合本章及职业标准；未削弱对自然人的监管权
theorem jointPractice (opted prohibition : Bool) :
    (otherProfession true false opted false ∧ ¬combinedPractice true opted prohibition ↔
      opted ∧ prohibition) ∧ ¬otherProfession false true true false := by
  cases opted <;> simp [otherProfession,combinedPractice]

def defaultPurpose (lawful restricted : Bool) := lawful ∧ ¬restricted
def professionalPurpose (professional ancillary : Bool) := professional ∨ ancillary
def permittedAssets (appropriate necessary investment : Bool) :=
  appropriate ∨ necessary ∨ investment

--@ 35966 35967 36279 | 可投资房地产不等于可另营与专业无关的普通业务，普通公司章程未限目的时结论可不同 | 单一专业，投资合法且只是运用资金，另一活动为合法但非附随经营；普通公司只测3.01的默认授权
theorem capitalNotBusiness (ancillary restricted : Bool) :
    (permittedAssets false false true ∧ ¬professionalPurpose false ancillary ∧
      defaultPurpose true restricted ↔ ¬ancillary ∧ ¬restricted) ∧
    professionalPurpose true false := by
  simp [permittedAssets,professionalPurpose,defaultPurpose]

def mayServe (licensed supervised allowed : Bool) := licensed ∨ (supervised ∧ allowed)
def needsRegistration (office coveredAct : Bool) := office ∨ coveredAct
def certificates (holders exceptions localWork : Bool) (directors total : Nat) :=
  holders ∧ exceptions ∧ localWork ∧ total < 2*directors

--@ 35965 35968 35962 | 外州专业公司在麻设办即须登记；无照雇员受合法监督的一般服务例外不能直接改写登记时对实际执业者的执照文字 | 第2节把外国公司纳入第5节，第17(b)(3)将该雇员算实际服务者的条件读法；若辅助角色不属该类则另判，不宣称实务冲突
theorem crossBorderService (supervised allowed : Bool) :
    needsRegistration true false ∧
    (mayServe false supervised allowed ∧ ¬certificates true true false 2 3 ↔
      supervised ∧ allowed) ∧ certificates true true true 2 3 := by
  simp [mayServe,needsRegistration,certificates]

def payObligation (authorized paid : Nat) := authorized-paid
def personalException (special ownAct : Bool) := special ∨ ownAct

--@ 35969 36295 | 以专业公司股东身份享有限责，不当然免欠缴认股对价或本人专业行为责任 | 第6(a)(b)及第6.22条，购买发行股份，无其他法例或章程例外，本人行为已独立成立请求，欠额不计利息
theorem ownerAndPractitioner (authorized paid : Nat) (own : Bool) :
    (0<payObligation authorized paid ∧ ¬personalException false own ↔
      paid<authorized ∧ ¬own) ∧ personalException false true := by
  simp [payObligation,personalException]
  omega

def signers (number : Nat) (signed delivered : Bool) := 1≤number ∧ signed ∧ delivered
def professionalFiling (number qualified directors board : Nat) :=
  number=qualified ∧ board<2*directors

--@ 35970 36272 | 两位个人签署送交普通设立文件不替代专业执照证明，四人董事会需至少三名合格且两位发起人都合格 | 专业目的及全体原始名单齐，股东与总裁、副总裁均另获执照证明；只测第7节附加文件要件，不等于秘书已接受
theorem licensedFounders (qualified directors : Nat) :
    (signers 2 true true ∧ professionalFiling 2 qualified directors 4 ↔
      qualified=2 ∧ 3≤directors) ∧ ¬signers 0 true true := by
  unfold signers professionalFiling
  simp
  omega

def nameClear (consent required undertaking judgment : Bool) :=
  (consent ∧ (required → undertaking)) ∨ judgment
def professionalName (suffix boardRules : Bool) := suffix ∧ boardRules

--@ 35962 35971 35965 36246 | 外州专业公司用易混淆名称，已有法定词尾和书面同意仍可能同时缺承诺与行业名称条件 | 已申请且秘书要求满意改名承诺，无第15.06(d)承继；judgment指递交认证的管辖法院终局判决，词尾固定P.C.，独立检验专业监管规则
theorem dualName (undertaking judgment boardRules : Bool) :
    (nameClear true true undertaking judgment ∧ professionalName true boardRules ↔
      (undertaking ∨ judgment) ∧ boardRules) ∧
    ¬nameClear true true false false ∧ ¬professionalName true false := by
  simp [nameClear,professionalName]

def protestWindow (protested withdrawn : Nat) :=
  protested ≤ 90 ∧ protested ≤ withdrawn ∧ withdrawn ≤ 180

--@ 36246 | 更名异议在交付后九十日内且撤回批准于被异议备案后百八十日内生效，末日异议只余九十日 | 交付备案同日，具权利者书面提出，秘书已作违法认定，无另行救济或暂停；不把召开听证当必经
theorem protestTiming (elapsed : Nat) :
    (protestWindow 90 (90+elapsed) ↔ elapsed≤90) ∧ ¬protestWindow 91 92 := by
  unfold protestWindow
  omega

inductive Holder where
  | individual | partnership | profession | ordinary | llc
  deriving DecidableEq

def narrowCategory (who : Holder) :=
  who = .individual ∨ who = .partnership ∨ who = .profession
def issueCategory (who : Holder) :=
  narrowCategory who ∨ who = .ordinary ∨ who = .llc
def qualifiedPerson (who : Holder) (eligible : Bool) := narrowCategory who ∧ eligible
def ordinaryTransfer (who : Holder) (eligible : Bool) := qualifiedPerson who eligible

--@ 35955 35965 | 原始发行列举与普通自愿转让按第2(e)类目封闭解释时，差集恰为普通商业公司及有限责任公司 | 五类均已各自获准开展章程服务，合伙只取普通合伙，无质押法定移转判令或其他限制；上下文另有要求的扩张解释另列，不推所有此类转让必然无效
theorem issueVsTransfer (who : Holder) :
    (issueCategory who ∧ ¬ordinaryTransfer who true ↔
      who = .ordinary ∨ who = .llc) := by
  cases who <;> simp [issueCategory,ordinaryTransfer,qualifiedPerson,narrowCategory]

def annualCategory (licensed partners professional : Bool) := licensed ∨ partners ∨ professional
def registrationClass (natural gp pc : Bool) := natural ∨ gp ∨ pc

--@ 35955 35962 35963 | 获准的有限责任公司虽在发行名单，外州登记股东声明的明列类目与年报证明的狭读均有缺口 | 固定无本体执照、非普通合伙和专业公司的单一LLC；年报另向监管机关同时免手续费交原件，不排除有其他证明解释
theorem reportingGap (licensed : Bool) :
    (issueCategory .llc ∧ ¬registrationClass false false false ∧
      ¬annualCategory licensed false false ↔ ¬licensed) ∧
    registrationClass false true false := by
  simp [issueCategory,registrationClass,annualCategory]

def transferException (qualified pledge legal courtOrder : Bool) :=
  qualified ∨ pledge ∨ legal ∨ courtOrder
def redemptionClock (trigger exempt transferred : Bool) :=
  trigger ∧ ¬exempt ∧ ¬transferred

--@ 35955 35957 | 依法移转给不合格者未被一般转让限制阻却，仍可能触发赎回；质押本身并非这里假定的权属移转 | 多股东本地公司，第13节不适用，受让后十二月内全股转给合格者为替代，未缩短期限，其他触发排除
theorem temporaryHolder (transfer : Bool) :
    (transferException false false true false ∧ redemptionClock true false transfer ↔
      ¬transfer) ∧ transferException false true false false ∧
    ¬redemptionClock false false false := by
  simp [transferException,redemptionClock]

def trustGrace (months : Nat) (allQualified : Bool) := allQualified ∨ months≤6
def alternateSale (months : Nat) := months≤12
def restrictedProxy (qualified limited : Bool) := qualified ∨ limited

--@ 35956 35957 | 死亡后信托继续宽限与全股另转窗口相差第七到十二月，不能把未过赎回期当投票信托当然有效 | 原受益人死亡、无其他缺陷，事件同日，整月，未缩短，未超额指定；仅测可继续及另转时间门
theorem trustClock (months : Nat) :
    (alternateSale months ∧ ¬trustGrace months false ↔ 7≤months ∧ months≤12) := by
  simp [trustGrace,alternateSale]
  omega

def soleExit (sole trigger corporationStops : Bool) := (sole ∧ trigger) ∨ corporationStops
def voteException (qualified limited exitCase : Bool) := qualified ∨ (limited ∧ exitCase)

--@ 35956 35957 35958 | 唯一股东被认定失格满六个月时，限于第13条事项的委托才可走非合格人例外 | 本地公司仍在营且未失格，唯一触发是已确定失格的持续长度；不等满六个月才判定，未引入其他委托瑕疵
theorem exitProxy (period : Nat) (limited : Bool) :
    (voteException false limited (decide (6≤period)) ↔ limited ∧ 6≤period) ∧
    (soleExit true (decide (6≤period)) false ↔ period≥6) ∧
    ¬restrictedProxy false false := by
  simp [voteException,soleExit,restrictedProxy]

def ordinaryConversion (stopped authorized : Bool) := stopped ∨ authorized
def mergeGate (via14 allEligible providing complies : Bool) :=
  (via14 ∨ allEligible) ∧ (providing → complies)

--@ 35958 35959 35961 | 专业并入的全员合格门在第14节转换路线有例外，存续者在麻继续专业服务另审合规 | 以第13节十二月内选择合并为例，转普通公司已停止或依法可继续，未以转换授权取代交易文件和第16(b)条
theorem survivingProfession (authorized complies : Bool) :
    (ordinaryConversion false authorized ∧ mergeGate authorized false true complies ↔
      authorized ∧ complies) ∧ ¬mergeGate false false false true ∧
    mergeGate false true false false := by
  cases authorized <;> simp [ordinaryConversion,mergeGate]

def serviceFreeze (months : Nat) (acted owners other : Bool) :=
  12<months ∧ ¬acted ∧ ¬(owners ∧ other)
def boardNotice (days : Nat) := 60≤days
def foreignRevocation (days : Nat) (cured : Bool) := boardNotice days ∧ ¬cured

--@ 35957 35958 35960 | 唯一股东事件后逾十二月未作第13条安排触及裁量解散，补齐股东但仍欠其他合规时停止执业状态未解除 | 固定合格第12(a)事件，第15条第一途径，解散另走第156D章14.21；不把停止执业等同解散
theorem suspensionAfterExit (months : Nat) (other : Bool) :
    (serviceFreeze months false true other ↔ 13≤months ∧ ¬other) ∧
    ¬serviceFreeze 13 false true true ∧ ¬serviceFreeze 12 false false false := by
  simp [serviceFreeze]
  omega

--@ 35960 35962 | 监管机关证书路径，国内解散的六十日通知时间门通过并不等于外国登记撤销也通过，后者另要求生效前未补正 | 证书有管辖权与事实说明，国内送交副本及国外法定通知同日，均可酌定，不否认国内其他法救济
theorem differentCure (days : Nat) (cured : Bool) :
    (boardNotice days ∧ ¬foreignRevocation days cured ↔ days≥60 ∧ cured) := by
  cases cured <;> simp [boardNotice,foreignRevocation]


-- 156D. Context: St. 2003, c. 127 §§22–24, effective 2004-07-01.
def chapterAfter (stamp : Nat) (oldInScope : Bool) := 20040701≤stamp ∧ oldInScope
def legacyCoverage (profit barred explicit : Bool) := (profit ∧ ¬barred) ∨ explicit

--@ 36014 36268 | 在第156B章原属适用且第156D章直接适用的内资股份公司中，切换不以重新设立为条件；同一行业排除跨期仍在 | St.2003 c.127 §§22–24，2004年6月30日存续、无特别法、专业或古特许例外，只比较普通营利行业与银行；不处理既得请求权
theorem switchWithoutReincorporation (day : Nat) (bank : Bool) :
    (legacyCoverage true bank false ↔ generalScope true true true bank false false false) ∧
    (chapterAfter day (!bank) ↔ 20040701≤day ∧ ¬bank) := by
  simp [legacyCoverage,generalScope,chapterAfter]

def preexistingAuthority (old : Bool) := old = true
def preservedPenalty (old new : Nat) (imposed : Bool) :=
  if imposed then old else min old new

--@ 36269 36270 | 外州公司在生效日已获许可无须新申请，旧181章违法未处罚时改用新较低处罚，已处罚者不改 | 仅相同单位和可比固定处罚，违法在废止前；诉讼程序仍有保留，不将本条移植到156B
theorem penaltySaving (old new : Nat) (imposed : Bool) :
    (preexistingAuthority true ∧ preservedPenalty old new imposed<old ↔
      ¬imposed ∧ new<old) ∧ preservedPenalty old new true=old := by
  cases imposed <;> simp [preexistingAuthority,preservedPenalty] <;> omega

def retainedPower (subject invalidPart independent : Bool) :=
  subject ∧ (¬invalidPart ∨ independent)

--@ 36173 36271 | 适用对象跨内外国公司，修法一处无效时其余独立可执行部分的效力不随之失去 | 法院有管辖权，修法已生效，不把保留修法权读成对未入章者或不可独立部分当然适用
theorem amendmentSeverability (independent : Bool) :
    (retainedPower true true independent ↔ independent) ∧
    retainedPower true false false ∧ ¬retainedPower false true true := by
  simp [retainedPower]

def interpretiveWeight (controlling equivalent : Bool) := ¬controlling ∧ equivalent
def necessaryRule (requiredDuty reasonable : Bool) := requiredDuty ∧ reasonable

--@ 36188 36184 | 解释州务卿制定规章的权力，外州对等法解释应获重要权重不代替本章任务与合理必要性 | 无控制性麻州先例，固定存在外州法院对实质相同条文的解释，未把其当约束判决
theorem persuasiveNotPower (requiredDuty reasonable : Bool) :
    (interpretiveWeight false true ∧ ¬necessaryRule requiredDuty reasonable ↔
      ¬requiredDuty ∨ ¬reasonable) ∧ ¬interpretiveWeight true true ∧
    ¬interpretiveWeight false false := by
  simp [interpretiveWeight,necessaryRule] <;> grind

def crisis (catastrophe unavailable : Bool) := catastrophe ∧ unavailable
def prepareMove (expected current overrideRule : Bool) :=
  (expected ∨ current) ∧ ¬overrideRule
def reduceQuorum (current overrideRule : Bool) := current ∧ ¬overrideRule

--@ 36278 36281 | 预期灾变已可调整办公地点，尚未因灾不能迅速凑齐董事法定人数则紧急细则不生效且不能用紧急降额 | 章程不排除，已有合法紧急细则，无明文冲突细则；只论第3.03条特别权限，非通常搬址
theorem anticipationOnly (expected catastrophe unavailable : Bool) :
    (prepareMove expected (catastrophe && unavailable) false ∧
      ¬crisis catastrophe unavailable ∧ ¬reduceQuorum (catastrophe && unavailable) false ↔
      expected ∧ (¬catastrophe ∨ ¬unavailable)) ∧ ¬reduceQuorum true true := by
  cases catastrophe <;> cases unavailable <;> simp [prepareMove,crisis,reduceQuorum]

def emergencyProtection (good follows ordinary : Bool) := good ∧ (follows ∨ ordinary)

--@ 36278 36281 | 真实紧急期善意行为，两款保护若各自另需依紧急细则或推进日常业务，合并成双重要求会漏两类 | 前者据2.07(c)后者据3.03(c)且在本条内采取；ordinary含依3.03行事，保护仅限本次行为，不推其他免责
theorem emergencyRoutes (follows ordinary : Bool) :
    (emergencyProtection true follows ordinary ∧ ¬(follows ∧ ordinary) ↔ follows≠ordinary) ∧
    ¬emergencyProtection false follows ordinary := by
  cases follows <;> cases ordinary <;> simp [emergencyProtection]

def agGround (fraud continuousExcess : Bool) := fraud ∨ continuousExcess
def statutoryChallenge (injunction insider ag : Bool) := injunction ∨ insider ∨ ag
def venue (ag inState : Bool) : Nat := if ag then 1 else if inState then 2 else 3

--@ 36282 36235 36236 | 单次越权不当然满足总检察长持续越权解散事由，股东求禁令可独立质疑；总检察长解散案审判地不随总部走 | 章程无欺诈、非持续滥权，禁令是公司股东对公司；1萨福克，2州内主办地，3登记地，取现或最后地点，后两者限其他解散案
theorem challengeVenue (principal : Bool) :
    ¬agGround false false ∧ statutoryChallenge true false false ∧
    venue true principal = 1 ∧ venue false false=3 ∧ venue false true=2 := by
  simp [agGround,statutoryChallenge,venue]

def threshold40 (petition total : Nat) := 0<total ∧ 2*total≤5*petition
def deadlockDirectors (stuck canBreak injury : Bool) := stuck ∧ ¬canBreak ∧ injury
def electionFailure (tie : Bool) (annual : Nat) (injury : Bool) := tie ∧ 2≤annual ∧ injury
def deadlockGround (petition total : Nat) (stuck canBreak tie : Bool)
    (annual : Nat) (injury : Bool) :=
  threshold40 petition total ∧
    (deadlockDirectors stuck canBreak injury ∨ electionFailure tie annual injury)

--@ 36235 36188 | 各持一半的两名股东董事案，真实管理僵局未满两次年会也可达解散事由，关键是股东无法打破并有不可弥补损害或威胁 | 适用Koshy案控制性解释，按解散议题表决权，stuck已经过实质瘫痪判断，非仅意见不合，非当然判令解散
theorem koshyGround (canBreak injury : Bool) :
    (deadlockGround 50 100 true canBreak true 1 injury ↔ ¬canBreak ∧ injury) ∧
    ¬interpretiveWeight true true ∧
    ¬deadlockGround 39 100 true false true 3 true := by
  simp [deadlockGround,threshold40,deadlockDirectors,electionFailure,interpretiveWeight]

--@ 36235 | 选举僵局须未选出到期董事继任者达连续两届年会，两人各20%均不能单独申请但合计恰可过门 | 无独立管理僵局，表决权同一基准，年会日连续、任期届满或应于继任届满，伤害含威胁
theorem votingCoalition (annual : Nat) (injury : Bool) :
    (deadlockGround (20+20) 100 false false true annual injury ↔ 2≤annual ∧ injury) ∧
    ¬deadlockGround 20 100 false false true annual injury := by
  simp [deadlockGround,threshold40,deadlockDirectors,electionFailure]

def creditorGround (insolvent judgment unsatisfied written : Bool) :=
  insolvent ∧ ((judgment ∧ unsatisfied) ∨ written)
def decreeAllowed (ground hearing : Bool) := ground ∧ hearing
def claimantNotice (entered alreadyDone : Bool) := entered ∧ ¬alreadyDone

--@ 36235 36238 | 债权人有判决但执行未退回不获清偿时，书面承认到期欠款仍可与无力偿债及听证共同打开裁量门 | 无其他事由；判决退回条件按未满足处理。作出解散令后须指示清算并补足未完成的通知，令生效日另定
theorem creditorRoute (insolvent written hearing : Bool) :
    (creditorGround insolvent true false written ∧ decreeAllowed true hearing ↔
      insolvent ∧ written ∧ hearing) ∧ claimantNotice true false ∧
    ¬claimantNotice true true := by
  simp [creditorGround,decreeAllowed,claimantNotice,and_assoc]

def appointmentHearing (parties designated hearing : Bool) := parties ∧ designated ∧ hearing
def changeManager (business owners creditors : Bool) := business ∧ owners ∧ creditors

--@ 36236 36237 | 正式任命接管人前当事人均获通知仍不替代被指定利害关系人通知与听证，改任管理人还须兼顾三方最佳利益 | 股东未被个别求偿且不必列为当事人，但已指定为利害关系人；不将正式任命前置机械延及临时命令
theorem absentShareholder (designated hearing : Bool) :
    (appointmentHearing true designated hearing ↔ designated ∧ hearing) ∧
    ¬changeManager true true false ∧ changeManager true true true := by
  simp [appointmentHearing,changeManager]

def planAction (confirmed closed : Bool) (trustees support : Nat) :=
  confirmed ∧ ¬closed ∧ trustees<2*support
def planFiling (acted filed fee : Bool) := acted ∧ filed ∧ fee

--@ 36239 | 联邦重整有四名受托人在任时三人即可依令行动，免再表决不免依法备案及通常费用，结案终令后不能再走此门 | 仅法令指定权限、计划内合并，有在任受托人，无其他代表；结案已解除受托人，限本条法定异议股估值排除
theorem confirmedPlan (votes : Nat) (closed : Bool) :
    (planAction true closed 4 votes ↔ ¬closed ∧ 3≤votes) ∧
    ¬planFiling true true false ∧ ¬planFiling true false true := by
  simp [planAction,planFiling]
  omega

def cashDeposit (lost incompetent : Bool) := lost ∨ incompetent
def returnFunds (deposited proof : Bool) := deposited ∧ proof

--@ 36238 36240 | 依令清算后即使已通知完毕，不能受领者对应资产仍须变现保管，付款另须充分权利证明 | 固定已解散且应移交，受领人已找到但无能力，无其他受领障碍；可向其代表支付
theorem claimantSafekeeping (proof : Bool) :
    (¬claimantNotice true true ∧ cashDeposit false true ∧ returnFunds true proof ↔ proof) ∧
    cashDeposit true false ∧ ¬cashDeposit false false := by
  simp [claimantNotice,cashDeposit,returnFunds]

def formerAgent (withdrawn unregistered businessLiability : Bool) :=
  (withdrawn ∨ unregistered) ∧ businessLiability
def appointee (withdrawn authorizationPeriod : Bool) := withdrawn ∧ authorizationPeriod
def processFee (criminal : Bool) := if criminal then 0 else 10

--@ 36250 36252 | 一般退出经同意生效后，授权期内与实际经营期内两个送达连接点可不同；州刑事违法送达不收十元 | 第15.20申请已指定秘书，假设停止营业后尚在授权期且新事由，未主张第15.10(c)经营责任；费用仅比较第15.10(d)(f)同一可用路径
theorem liabilityInterval (duringBusiness : Bool) :
    (appointee true true ∧ ¬formerAgent true false duringBusiness ↔ ¬duringBusiness) ∧
    processFee false=10 ∧ processFee true=0 := by
  simp [appointee,formerAgent,processFee]

def deemedService (noncompliance unavailable refused outstanding : Bool) :=
  (noncompliance ∨ unavailable ∨ refused) ∧ outstanding

--@ 36250 | 外州公司已备案且未拒绝也可能拟制指定州务卿，关键为有权者尽力仍未找到代理人且营业责任未清 | 最新地址符合法定要求，限b款，不将其当唯一送达方式
theorem processAlternative (unavailable outstanding : Bool) :
    (deemedService false unavailable false outstanding ↔ unavailable ∧ outstanding) ∧
    ¬deemedService true true true false := by
  simp [deemedService]

def civilFalse (knows reason relies afterCorrection prudent : Bool) :=
  (knows ∨ reason) ∧ relies ∧ ¬afterCorrection ∧ ¬prudent
def penalFalse (knows material : Bool) := knows ∧ material

--@ 36251 | 外州公司高管签署重大虚假报告，虽有理由知道可过民事认识门，仍不等于明知；正确备案后新订债另排 | 州内法定报告，债权人实际依赖致损，prudent含善意与相应勤谨，限a、b、d款，民事以实际损害为限
theorem creditorReliance (reason afterCorrection prudent : Bool) :
    (civilFalse false reason true afterCorrection prudent ∧ ¬penalFalse false true ↔
      reason ∧ ¬afterCorrection ∧ ¬prudent) ∧
    ¬civilFalse true true true true false := by
  simp [civilFalse,penalFalse]

def automaticExit (domestic formedByFiling : Bool) := domestic ∧ formedByFiling
def mustApplyExit (formedByFiling : Bool) := ¬formedByFiling
def transferAuthority (external requiresAuthority : Bool) := external ∧ requiresAuthority

--@ 36185 36253 36254 36255 | 同一获准外州营利公司转换，目标实体若设立须备案且营业也须申请，州内自动退出，州外申请转移；非备案实体另须申请退出 | 固定other entity，排除非营利、政府和公司，formedByFiling指创设是否需公开组织文件，营业授权申请与创设备案两个事实独立
theorem conversionMatrix (domestic : Bool) :
    (automaticExit domestic true ↔ domestic) ∧
    (transferAuthority (!domestic) true ↔ ¬domestic) ∧
    mustApplyExit false ∧ ¬automaticExit true false ∧ ¬mustApplyExit true := by
  simp [automaticExit,mustApplyExit,transferAuthority]

--@ 36185 36254 36255 | 外国非备案实体若营业另须申请资格，逐项按字面测试时两路径入口重合 | 非备案只指设立方式，授权要求另假设可成立；未证明实际存在相应实体，未断言应重复申请或法律矛盾
theorem authorityOverlap (formationFiling authorizationFiling : Bool) :
    (mustApplyExit formationFiling ∧ transferAuthority true authorizationFiling ↔
      ¬formationFiling ∧ authorizationFiling) ∧
    ¬(mustApplyExit formationFiling ∧ transferAuthority true formationFiling) := by
  cases formationFiling <;> simp [mustApplyExit,transferAuthority]


-- The B examples are historical text comparisons, never concurrent commands
-- imposed on an ordinary D corporation merely because B remains online.
def controlPair (parent subsidiary sisterParent sisterOwned : Bool) :=
  parent ∨ subsidiary ∨ (sisterParent ∧ sisterOwned)
def oldGuarantee (linked relatedBusiness ownBoard : Bool) :=
  linked ∧ relatedBusiness ∧ ownBoard

--@ 36098 36280 | 同受全资控制的姐妹公司担保，旧9B条另列董事会必要便利认定，新3.02(b)条有法定拟制 | 分时读法；直接或间接均按全资，章程未排除，关联方业务需要已满足，只比较必要便利门，不推免普通授权或忠实义务
theorem commonParent (allA allB ownBoard : Bool) :
    (controlPair false false allA allB ∧ ¬oldGuarantee (allA && allB) true ownBoard ↔
      allA ∧ allB ∧ ¬ownBoard) := by
  cases allA <;> cases allB <;> simp [controlPair,oldGuarantee]

def oldCash (par amount : Nat) := par≤amount
def modernCash (amount minimum : Nat) (specified adequate : Bool) :=
  (specified → minimum≤amount) ∧ adequate

--@ 36000 36294 | 旧现金平价底线与现行仅提面值分开，若董事已认定充分且无明定底价，两门差恰为现金低于面值 | 历史第18节对比6.21(c)(d)，只比较已实收现金、不用票据，发行权限等具备，不推过低对价已合法
theorem parAlone (par amount : Nat) :
    (modernCash amount par false true ∧ ¬oldCash par amount ↔ amount<par) ∧
    (modernCash amount par true true ↔ oldCash par amount) := by
  simp [oldCash,modernCash]

def issuedHistorically (authorized : Bool) (due received : Nat) :=
  authorized ∧ due≤received
def installment (total received : Nat) := received<total

--@ 36001 36004 36007 | 旧现金分期发行已交到期额可过发行门，未缴的未来期款仍保留催缴，不等于已逾期 | 第19、21、23节，已有合法股东票或授权董事票，从未逾期，首期到期额为due、分期总价total，证书披露齐备
theorem issuedWithBalance (due received total : Nat) :
    (issuedHistorically true due received ∧ installment total received ↔
      due≤received ∧ received<total) ∧
    ¬installment total total := by
  simp [issuedHistorically,installment]

def callNotice (lead : Nat) := lead≥7
def auctionRight (afterDue notice : Nat) := afterDue≥30 ∧ notice≥10
def auctionShares (afterDue holder original : Nat) :=
  auctionRight afterDue holder ∧ original≥10

--@ 36006 36008 36009 | 旧现金催缴无细则时预告七日，逾三十日并提前十日通知现持有人仍可能不足以卖分期股 | 两案均过认购人本人或持有人通知门，分期案另有不同原认购人；全付前仅拍认购权，分期案拍已发股；不假设通知必须先等三十天
theorem dualAuctionNotice (lead afterDue notice original : Nat) :
    (callNotice lead ∧ auctionRight afterDue notice ∧ ¬auctionShares afterDue notice original ↔
      7≤lead ∧ 30≤afterDue ∧ 10≤notice ∧ original<10) := by
  unfold callNotice auctionRight auctionShares
  simp [auctionRight] <;> omega

def postTransfer (unpaid overdue auction : Bool) := ¬(unpaid ∧ overdue) ∨ auction
def originalLiable (judgment : Bool) (days : Nat) := judgment ∧ days≥30

--@ 36001 36009 | 旧分期欠付逾期仍可依第25节拍卖过户；原认购人责任另等对违约持有人判决未偿三十日 | 同一分期股，拍卖确已合法成交且有差额，买受人负以后分期；未把逾期日当判决日
theorem auctionException (days : Nat) :
    (postTransfer true true true ∧ ¬originalLiable true days ↔ days<30) ∧
    ¬postTransfer true true false ∧ postTransfer true false false := by
  simp [postTransfer,originalLiable]

def revocationLock (elapsed : Nat) (unanimous : Bool) := elapsed<6 ∧ ¬unanimous
def rescind (days : Nat) (unpaid varied : Bool) := days>20 ∧ unpaid ∧ ¬varied

--@ 36293 36294 | 设立前认购未满默认六个月即使本人受约束，仍需董事接受才约束公司；书面催付满二十日未到解除转售门 | 月按未到周年月计算，未另定、未全体延长，另取已接受违约案，已发股不因撤销改变状态；设立后适用6.21
theorem preincorporation (elapsed days : Nat) (accepted : Bool) :
    (revocationLock elapsed false ∧ ¬accepted ↔ elapsed<6 ∧ ¬accepted) ∧
    (rescind days true false ↔ 21≤days) ∧ ¬rescind 20 true false := by
  simp [revocationLock,rescind]
  omega

def oldPreemption (articles reservedBylaw : Bool) := articles ∨ reservedBylaw
def newPreemption (articles corporateContract : Bool) := articles ∨ corporateContract

--@ 36003 36301 | 旧第20节的专属股东细则与现行6.30的公司参加合同作独立明示来源，两项清单的结果不同恰在章程沉默且来源不同 | 固定同类未发股票，只测各自明列来源，未推细则在具体法上一定不构成合同，不断定旧有权利被取消
theorem preemptiveShift (articles bylaw contract : Bool) :
    (¬(oldPreemption articles bylaw ↔ newPreemption articles contract) ↔
      ¬articles ∧ bylaw≠contract) := by
  cases articles <;> cases bylaw <;> cases contract <;> simp [oldPreemption,newPreemption]

def preIssueReturn (board holders : Bool) := board ∨ holders
def remainingAuthorization (authorized buyback : Nat) (barred : Bool) :=
  if barred then authorized-buyback else authorized

--@ 36005 36010 36302 | 旧制恢复未发行状态经任一机关投票；第156D章购回即属未发行，禁止再发时授权总数相应减少 | 两制分时，旧章程细则无额外门，原类别系列再发例外仅及另交证明，现行购回合法且未超授权数
theorem reacquisition (authorized buyback : Nat) (h : buyback≤authorized) :
    preIssueReturn false true ∧ ¬preIssueReturn false false ∧
    remainingAuthorization authorized buyback true + buyback =
      remainingAuthorization authorized buyback false ∧
    (remainingAuthorization authorized buyback true=authorized ↔ buyback=0) := by
  simp [preIssueReturn,remainingAuthorization]
  omega

def oldSeriesFiling (restored sameSeries : Bool) := ¬(restored ∧ sameSeries)
def seriesAmend (approval fee : Bool) := approval ∧ fee

--@ 36005 36010 36051 | 旧董事定系列条款时，合法恢复且同系列再发可免该证明，跨系列重发未缴费不能仅凭批准主张证明生效 | 章程授权，限同一类别内，未有细则障碍，§6费用应付，变更前新系列尚未发股
theorem restoredSeries (sameSeries fee : Bool) :
    preIssueReturn true false ∧
    (oldSeriesFiling true sameSeries ∧ ¬seriesAmend true fee ↔ ¬sameSeries ∧ ¬fee) ∧
    oldSeriesFiling false true := by
  simp [oldSeriesFiling,seriesAmend,preIssueReturn]

def twoAuthorizations (cap a b : Nat) (amendment : Bool) := a+b≤cap ∧ amendment
def actualIssue (a b x y : Nat) := x≤a ∧ y≤b

--@ 36289 36290 36291 | 董事设定两系列数量，分系列各自发行不超本系列还要看授权总数；二者俱足推出实际发行总数界 | 仅两个系列，股东章程总额已定、授权董事且已送交修正，权利类别规定齐备，无重购；第三个结论是只看分项的反例
theorem issueAggregate (cap a b x y : Nat)
    (hc : twoAuthorizations cap a b true) (hi : actualIssue a b x y) :
    x+y≤cap ∧ actualIssue 60 60 50 50 ∧ ¬twoAuthorizations 100 60 60 true := by
  unfold twoAuthorizations at hc
  unfold actualIssue at hi
  unfold twoAuthorizations actualIssue
  omega

def rightsTogether (votes residual : Nat) := 0<votes ∧ 0<residual
def ongoingRights (outstanding votes residual : Nat) := outstanding>0 → rightsTogether votes residual

--@ 36289 36291 36302 | 两种权利分属两类，仍有一股净资产权股时全部购回投票权股会破坏在外条件，即使授权结构还保留两类 | 所有无限票权仅随A类，所有净资产权仅随B类，先各有股；仅检本条持续结构，不代替6.40分配检验
theorem lastVote (votes buyback : Nat) (hv : 0<votes) (h : buyback≤votes) :
    (rightsTogether votes 1 ∧ ¬ongoingRights (votes-buyback+1) (votes-buyback) 1 ↔
      votes=buyback) ∧ ongoingRights 0 0 0 := by
  simp [rightsTogether,ongoingRights]
  omega

def dividendPermission (charter : Bool) (issued supporters third thirdYes : Nat) :=
  (charter ∨ issued=0 ∨ issued<2*supporters) ∧
  (third=0 ∨ charter ∨ third<2*thirdYes)

--@ 36296 | 跨类派发优先股，即使拟发类原无流通股，存在受影响第三类时仍需章程授权或第三类多数 | 第6.23(b)分配优于受领类且对第三类至少实质相同，本例一第三类，全体在外股作分母，基本派发权限已足
theorem thirdClass (third yes : Nat) (h : 0<third) :
    (dividendPermission false 0 0 third yes ↔ third<2*yes) ∧
    ¬dividendPermission false 0 0 10 5 ∧ dividendPermission true 0 0 10 0 := by
  simp [dividendPermission]
  omega

def acquisitionCondition (owns offers cutoff : Nat) := cutoff≤owns ∨ cutoff≤offers
def optionalBlock (condition chosen : Bool) := condition ∧ chosen

--@ 36018 36297 | 两版期权条款均可兼顾提出收购者，误只看持有量会漏已达要约门者；现行另列失效选项 | 比较同一假设合法条款，以绝对股数为界，董事已判断合理符合公司利益，受让人不在例内；不推法定自动失效
theorem optionThreshold (held offered cutoff : Nat) :
    (acquisitionCondition held offered cutoff ∧ ¬(cutoff≤held) ↔
      held<cutoff ∧ cutoff≤offered) ∧
    ¬optionalBlock true false ∧ optionalBlock true true := by
  unfold acquisitionCondition optionalBlock
  simp
  omega

def oldFacsimile (authorized externalSigner : Bool) := authorized ∧ externalSigner
def newSignature (twoOfficers : Bool) := twoOfficers=true

--@ 36011 36298 | 合式两名高管签传真时，旧制另查外部代理或登记人签章，现行该项不列；签后离职本身均不碍 | 旧主席等与财务长等职组合同时获新制指定，均非手签，另有法例除外；只判两条列明门
theorem signatures (externalSigner : Bool) :
    (newSignature true ∧ ¬oldFacsimile true externalSigner ↔ ¬externalSigner) ∧
    ¬newSignature false := by
  simp [newSignature,oldFacsimile]

def noncertificated (hadCertificate surrendered : Bool) := ¬hadCertificate ∨ surrendered
def noticeSummary (basic classes applicable restriction : Bool) :=
  basic ∧ classes ∧ (applicable → restriction)
def restrictionSignal (paper mark statement : Bool) :=
  (paper ∧ mark) ∨ (¬paper ∧ statement)

--@ 36298 36299 36300 | 董事改用无纸股不溯及未交回证书，已无纸时一般资料和类别信息不能代替适用的转让限制披露 | 细则章程无排除，已授权，设限制生效、受让人不知情，转让后合理时间书面通知；只审明列信息，不推知情时当然可执行
theorem restrictionsFollowForm (surrendered disclosed : Bool) :
    (noncertificated true surrendered ∧ noticeSummary true true true disclosed ↔
      surrendered ∧ disclosed) ∧
    (restrictionSignal false true disclosed ↔ disclosed) ∧
    ¬restrictionSignal true false true := by
  simp [noncertificated,noticeSummary,restrictionSignal]

def earlierShares (party voted groups : Bool) := party ∨ voted ∨ groups

--@ 36300 | 旧股不赞成也未参与协议，每组达到章程修订所需比例的细则修订仍可越过溯及门；单有票数不免明示要求 | 固定持有人不知情的受让人，合法限制及修订，纸股检证面显著记载，groups含全部投票组
theorem previousIssue (groups conspicuous : Bool) :
    (earlierShares false false groups ∧ restrictionSignal true conspicuous false ↔
      groups ∧ conspicuous) ∧ earlierShares false true false := by
  simp [earlierShares,restrictionSignal]

def scripRights (fraction term : Bool) := fraction ∨ term
def fullExchange (hundredths : Nat) (expired : Bool) := 100≤hundredths ∧ ¬expired

--@ 36012 | 旧法实际碎股有投票等权，凑够整股的代券在换前仍未必有投票权 | 可按百分单位累计、无其他限制，持有人呈交，董事已合法设到期条款，代券无另赋权
theorem fractionAndScrip (a b : Nat) :
    (fullExchange (a+b) false ∧ ¬scripRights false false ↔ 100≤a+b) ∧
    scripRights true false ∧ ¬fullExchange 100 true := by
  simp [scripRights,fullExchange]

def replacement (lawBylaws requested adequate : Bool) :=
  lawBylaws ∧ (requested → adequate)
def collateral (substantial : Bool) := substantial=true

--@ 36013 36015 | 旧质权人凭充分债务描述有权取得明示质押的新证，不因此取得投票权；遗失换发时可另有担保门 | 原已移交有证股份，质押人独享投票；另设该证遗失，106章8-405及细则其余合格，董事已要求足额担保
theorem pledgeAndLoss (substantial adequate : Bool) :
    (collateral substantial ∧ ¬replacement true true adequate ↔ substantial ∧ ¬adequate) ∧
    replacement true false false := by
  simp [collateral,replacement]

def beneficial (enrolled scopeRight : Bool) := enrolled ∧ scopeRight
def datedElectronic (sender date : Bool) := sender ∧ date
def deemedReceived (specified sentThere officeCustodian : Bool) :=
  if specified then sentThere=true else officeCustodian=true

--@ 36316 36322 | 名义持股中已承认受益人行使本项权利，电子签署日期可识别不等于公司已视为收讫 | 已选程序且其他认证要求具备，无指定地址则须寄主要办公室保管记录人员，指定地址优先；不论其他可用送达方式
theorem electronicReceipt (right specified office : Bool) :
    (beneficial true right ∧ datedElectronic true true ∧ ¬deemedReceived specified false office ↔
      right ∧ (specified ∨ ¬office)) ∧ ¬datedElectronic true false := by
  cases specified <;> simp [beneficial,datedElectronic,deemedReceived]

def trustStart (today firstRegistration : Nat) := firstRegistration≤today
def bindsExtension (signed trusteeConsent : Bool) := signed ∧ trusteeConsent
def allSigned (signed total : Nat) := signed=total

--@ 36323 36325 | 投票信托自首股登记起，二人签延长并有受托人书面同意只约束两人，不自动满足三人公司第7.32条书面协议的全签要求 | 原协议合法，第三人未签，期限依各约定；后者仅走独立书面协议已告知公司，不否定别条普通约定
theorem selectiveExtension (today first : Nat) :
    (trustStart today first ∧ bindsExtension true true ∧ ¬bindsExtension false true ↔ first≤today) ∧
    ¬allSigned 2 3 := by
  simp [trustStart,bindsExtension,allSigned]

def oldVoting (holders others : Nat) (writing : Bool) :=
  writing ∧ (2≤holders ∨ (1≤holders ∧ 1≤others))
def preShare (issued : Nat) := issued=0

--@ 36030 36033 36272 36325 | 旧章一股东与一外人可签投票安排；初发前两版发起人权限及新版协议特别拟制不应在初发后继续套用 | 分阶段比较，旧约当事人均签，新7.32(g)亦及认购人；不认为非全签一般安排自动享7.32效力
theorem preShareParticipants (issued : Nat) :
    oldVoting 1 1 true ∧ ¬oldVoting 1 0 true ∧ (¬preShare issued ↔ 0<issued) := by
  simp [oldVoting,preShare]
  omega

def purchaseKnowledge (actual shown deliveredByPurchase : Bool) :=
  actual ∨ (shown ∧ deliveredByPurchase)
def timelyRescission (elapsedDiscovery elapsedPurchase twoYearDays : Nat) :=
  elapsedDiscovery≤90 ∧ elapsedPurchase≤twoYearDays

--@ 36325 36299 | 无纸股7.32协议的事后书面披露可在合理时间内却未达到买时拟制知情；发现后九十日还须受购买后两年约束 | 假定无实际知识，补发未致协议本身无效；两年周年距日数独立输入，起诉在发现后，无其他期限中止
theorem lateInformation (lag after anniversary : Nat) :
    (¬purchaseKnowledge false true false ∧ timelyRescission after (lag+after) anniversary ↔
      after≤90 ∧ lag+after≤anniversary) ∧
    ¬timelyRescission 90 740 731 ∧ purchaseKnowledge false true true := by
  simp [purchaseKnowledge,timelyRescission]



def boardMinimum (owners : Nat) := max 1 (min owners 3)
def retainedByOwners (statute charter bylaws : Bool) := statute ∨ charter ∨ bylaws
def boardDefault (eliminated : Bool) := ¬eliminated
def powersMove (authorized market : Bool) := authorized ∧ ¬market

--@ 36036 36045 | 第156B章三名董事有二人、一人及未发股例外，缩小董事会不能转移依法或依组织文件保留给股东的事项 | owners按持股人而非票数，零只指初发前，固定未分别授予；最少三人仍可多设
theorem smallCompany (owners : Nat) :
    (boardMinimum owners=3 ↔ 3≤owners) ∧ (boardMinimum owners=1 ↔ owners≤1) ∧
    boardMinimum 2=2 ∧ retainedByOwners false false true := by
  unfold boardMinimum retainedByOwners
  simp
  omega

--@ 36334 36325 | 合规协议消除董事会且转移管理裁量权，符合上市等自动终止条件后不能继续靠同一协议免设 | 仅7.32豁免，约定有效期内；market为全国交易所上市或法定市场经常交易，移转事项的法定责任随权限归属，不指定复设期限
theorem revivedBoard (authorized market : Bool) :
    (boardDefault (authorized && !market) ↔ ¬authorized ∨ market) ∧
    (powersMove authorized market ↔ ¬boardDefault (authorized && !market)) := by
  cases authorized <;> cases market <;> simp [boardDefault,powersMove]

def qualifyDirector (requireHome requireHolder home holder : Bool) :=
  (requireHome → home) ∧ (requireHolder → holder)
def setPay (charterBlocks rulesBlock : Bool) := ¬charterBlocks ∧ ¬rulesBlock

--@ 36335 36344 | 章程和细则都可改变董事资格与自定报酬默认规则，非居民非股东能任职不自动保证董事会可定薪 | 两项资格分别由章程、细则限定，报酬仅细则设禁；不涉及利益冲突和其他法定限制
theorem independentOverrides (residentRule holderRule blocked : Bool) :
    (qualifyDirector residentRule holderRule false false ∧ ¬setPay false blocked ↔
      ¬residentRule ∧ ¬holderRule ∧ blocked) ∧ setPay false false := by
  simp [qualifyDirector,setPay,and_assoc]

def establishedAgent (resident business vote filed : Bool) := resident ∧ business ∧ vote ∧ filed
def clerkLocation (clerk agent : Bool) := clerk ∨ agent
def certificateDefault (stillMissing : Bool) (days : Nat) := stillMissing ∧ 30<days

--@ 36037 36038 36044 | 第156B章书记员不在州内时，仅有董事任命代理人决议未备案仍缺居住替代，即使高管变更证明已交也可能触及罚则 | 自然人代理已有本州住所及营业地址，独立两条入口，§53最高五百并非定额；无发起人另任
theorem missingAgent (filed : Bool) (days : Nat) :
    (¬clerkLocation false filed ∨ certificateDefault false days ↔
      ¬establishedAgent true true true filed) ∧
    ¬certificateDefault true 30 ∧ certificateDefault true 31 := by
  simp [clerkLocation,certificateDefault,establishedAgent]

def agencyDates (addressDelay exitLead : Nat) := addressDelay≤5 ∧ 30≤exitLead

--@ 36038 | 住所代理人营业地址变更最迟五日备案，与辞任至少三十日预告起点不同；同日备案时两端间隔至少三十日 | 固定自然人代理，日期为合法完整日序，辞任通知邮寄和文件内容齐备，时钟从地址变化及辞任备案分别起算
theorem separateFilings (delay lead : Nat) (h : agencyDates delay lead) :
    30≤delay+lead ∧ delay≤5 ∧ ¬agencyDates 6 30 ∧ ¬agencyDates 5 29 := by
  unfold agencyDates at *
  omega

def classifiedTerm (years : Nat) (annualExpiry : Bool) :=
  1≤years ∧ years≤5 ∧ annualExpiry
def boardForCause (voters total : Nat) (cause notice opportunity : Bool) :=
  total<2*voters ∧ cause ∧ notice ∧ opportunity

--@ 36040 36042 | 旧章程可定五年分级董事任期，不排任中董事会多数有因免职，少听取意见机会则该路不通 | 非50A法定分级、无章程细则特别规定；每年有一组届满，无其他提前终止，董事会免的是股东选任董事而非任命高管
theorem termNotImmunity (support : Nat) (opportunity : Bool) :
    classifiedTerm 5 true ∧ ¬classifiedTerm 5 false ∧
    (boardForCause support 5 true true opportunity ↔ 3≤support ∧ opportunity) := by
  cases opportunity <;> simp [classifiedTerm,boardForCause] <;> omega

def enlargement (authority : Bool) (support total : Nat) := authority ∧ total<2*support
def vacancyPower (charterRule bylawProcedure : Bool) := ¬charterRule ∧ ¬bylawProcedure
def delegation (authorized excluded : Bool) := authorized ∧ ¬excluded

--@ 36036 36043 36046 | 经细则授权扩大董事会，新增空缺可按缺省由董事填补，但不能转授委员会扩编或补位 | 旧章无特殊填补规则，细则只授权扩编未指定补位，人数按扩编前在任；不推先前授权免除责任
theorem committeeBoundary (yes : Nat) :
    (enlargement true yes 6 ∧ vacancyPower false false ∧ ¬delegation true true ↔
      4≤yes) ∧ ¬vacancyPower false true := by
  simp [enlargement,vacancyPower,delegation]
  omega

def meetingNotice (regular fixed notice waiver attends timelyProtest : Bool) :=
  (regular ∧ fixed) ∨ notice ∨ waiver ∨ (attends ∧ ¬timelyProtest)

--@ 36047 36049 | 旧董事特别会议即使时间地点已定仍须通知，未通知者到场开会时未异议可免；定时定址常会另有豁免 | 无相反细则，书面豁免含会前或会后签署归档，异议限事前或开会时
theorem attendanceWaiver (waiver protest : Bool) :
    (meetingNotice false true false waiver true protest ↔ waiver ∨ ¬protest) ∧
    meetingNotice true true false false false false ∧
    ¬meetingNotice false true false false false false := by
  simp [meetingNotice]

def boardMotion (n present yes : Nat) := n<2*present ∧ present<2*yes
def remotePresent (audible : Bool) := if audible then 1 else 0
def writtenBoard (n agree : Nat) (filed : Bool) := n=agree ∧ filed

--@ 36048 36050 | 五人董事会两人现场加一人同步互听，二票可过普通决议；同两人签字不能代替不开会全体同意 | 旧章无特别比例与禁止远程，远程者仅计出席，现场二人赞成，通知已足，不把委员会人数并入
theorem hybridBoard (audible : Bool) :
    (boardMotion 5 (2+remotePresent audible) 2 ↔ audible) ∧
    ¬writtenBoard 5 2 true ∧ ¬writtenBoard 5 5 false := by
  cases audible <;> simp [boardMotion,remotePresent,writtenBoard]

def committeeReport (director onCommittee trusted contrary : Bool) :=
  director ∧ ¬onCommittee ∧ trusted ∧ ¬contrary
def oldStandard (good care best : Bool) := good ∧ care ∧ best
def contribution (voted compliant : Bool) := voted ∧ ¬compliant

--@ 36057 36058 | 旧制已被成功追责者向其他投赞成票董事求分担，还需后者未达善意、审慎、合理相信最佳利益的标准 | 同一行为，法律无明文排除，分担不含仅出席未投赞成者，高管参与路径另列
theorem faultContribution (good care best voted : Bool) :
    (contribution voted (good && care && best) ↔
      voted ∧ (¬good ∨ ¬care ∨ ¬best)) ∧
    ¬oldStandard false true true ∧ ¬contribution false false := by
  cases good <;> cases care <;> simp [contribution,oldStandard] <;> grind

--@ 36057 36351 36356 | 两版均明列非本委员会董事可信赖委员会，现行高管明列清单不含以高管身份援同项 | 旧制额外固定合法组成、所托权限内，均无使信赖不当的已知事实时才可；不排高管另以雇员专家报告或兼任董事路径
theorem reportReliance (member confidence contrary : Bool) :
    (committeeReport true member confidence contrary ∧ ¬committeeReport false member confidence contrary ↔
      ¬member ∧ confidence ∧ ¬contrary) ∧ ¬committeeReport true false true true := by
  simp [committeeReport]

def independentApproval (eligible yes : Nat) := eligible<2*yes ∧ 2≤yes
def conflictSafe (board holders fair : Bool) := board ∨ holders ∨ fair
def shareholderVote (count votes : Nat) := count<2*votes

--@ 36352 | 利益冲突交易仅一名无利害董事赞成不能越单人禁限，但已证明公平仍可排除仅因利益而撤销 | 重大利益已成立，事实利益充分披露，无股东批准；不等于交易对其他瑕疵有效
theorem fairnessIndependent (fair : Bool) :
    ¬independentApproval 1 1 ∧ independentApproval 3 2 ∧
    (conflictSafe false false fair ↔ fair) := by
  simp [independentApproval,conflictSafe]

def loanBoard (benefit specific plan : Bool) := benefit ∧ (specific ∨ plan)

--@ 36352 36353 | 董事贷款兼利益冲突审查，排除受益董事后尚有六十股，其中二十股受另一利益董事控制且均反对，二十一票可过冲突门却未过贷款门 | 每股一票，其他40股有权计入，均合式表决；冲突门已知材料、无其他公平董事路径，贷款无董事利益认定及特别法；比较两项独立门，不推借款人免责
theorem twoElectorates (yes : Nat) :
    (shareholderVote 40 yes ∧ ¬shareholderVote 60 yes ↔ 21≤yes ∧ yes≤30) ∧
    ¬loanBoard false true true ∧ loanBoard true false true := by
  simp [shareholderVote,loanBoard]
  omega

--@ 36352 36353 | 同规则下反向差异亦可出现，若受排除二十股全投赞成，其他票十一至二十时只过贷款股东比例门 | 固定两组股权数与利益身份，贷款单组汇合，冲突另排受控股；未考虑其他批准途径
theorem electorateReversal (neutral : Nat) :
    (shareholderVote 60 (neutral+20) ∧ ¬shareholderVote 40 neutral ↔
      11≤neutral ∧ neutral≤20) := by
  unfold shareholderVote
  omega

def officerAuthority (rules board superior delegated consistent : Bool) :=
  rules ∨ ((board ∨ (superior ∧ delegated)) ∧ consistent)
def mayAppoint (bylaws board : Bool) := bylaws ∨ board

--@ 36354 36355 | 细则授权高管另任助手仍不自动取得为其他高管定职责的董事会转授权；有授权也不能抵触细则 | 现行第8.40(b)和8.41，已合法获任，高管职责非直接来自细则或董事会
theorem officerDelegation (delegated consistent : Bool) :
    (mayAppoint true false ∧ officerAuthority false false true delegated consistent ↔
      delegated ∧ consistent) ∧ ¬officerAuthority false false true true false := by
  simp [mayAppoint,officerAuthority]

def futureReplacement (accepted : Bool) (choice effective takesOffice : Nat) :=
  accepted ∧ choice<effective ∧ effective≤takesOffice
def contractSurvives (preexisting : Bool) := preexisting=true

--@ 36357 36358 | 已接受延后生效辞任时可以提前选任但不能提前履职，任免本身不创造或抹去独立合同权 | 生效日10，董事任命在先；合同仅指辞任时公司既有权或免职时高管既有权，不判解除损害额
theorem pendingVacancy (start : Nat) (contract : Bool) :
    (futureReplacement true 9 10 start ↔ 10≤start) ∧
    ¬futureReplacement false 9 10 10 ∧ (futureReplacement true 9 10 start ∧ ¬contractSurvives contract ↔ 10≤start ∧ ¬contract) := by
  simp [futureReplacement,contractSurvives]

def changeNotice (trigger failed : Bool) (elapsed : Nat) := trigger ∧ failed ∧ 30<elapsed
def listedChange (common role : Bool) := common ∨ role

--@ 36044 36354 36359 | 旧变更名单用clerk，新8.40及8.45用secretary但签变更证仍写clerk或assistant clerk；不能把变更人一律当合格签者 | 按两职位有别，其他共同职务无变更；公司即时义务独立，超过三十日未报才比较利害人另报路径，未断定书记等同
theorem twoOfficerTitles (days : Nat) :
    ¬listedChange false false ∧ listedChange false true ∧
    (changeNotice true true days ∧ ¬changeNotice false true days ↔ 31≤days) := by
  simp [listedChange,changeNotice]
  omega

def bindingInstrument (president treasurer reliance : Bool) := president ∧ treasurer ∧ reliance

--@ 35992 36354 36360 | 可兼职的总裁兼财务长独自签署，两版不动产文书保护门不额外要求两名不同自然人，仍保留善意信赖条件 | 可登记、公司名义、持两职、无权限外部瑕疵，测试善意信赖者分支，非当然推无善意即无效
theorem singleOfficer (reliance : Bool) :
    (bindingInstrument true true reliance ↔ reliance) ∧ ¬bindingInstrument true false true := by
  simp [bindingInstrument]

def disinterested (party relation influence : Bool) :=
  ¬party ∧ ¬(relation ∧ influence)
def directDecision (count votes : Nat) := 2≤count ∧ count<2*votes

--@ 36361 36364 36366 | 三名董事中一人为被诉方，另一人与受偿人有亲属关系，只有合理预期影响判断时才把直接无利害票人数压到不足二人 | 第三人无瑕疵，可投者均赞成，只看直接董事路径；预付可改通常董事票，实质赔偿判断另可选律师或股东，非一概不可决定
theorem fewerThanTwo (influence : Bool) :
    ¬disinterested true false false ∧
    (disinterested false true influence ↔ ¬influence) ∧
    (directDecision (if influence then 1 else 2) (if influence then 1 else 2) ↔ ¬influence) := by
  cases influence <;> simp [disinterested,directDecision]

def fundStandard (good plan criminal reason exempt : Bool) :=
  (good ∧ plan ∧ (criminal → ¬reason)) ∨ exempt
def specificDecision (standard determined authorized : Bool) :=
  standard ∧ determined ∧ authorized

--@ 36361 36362 36366 | 因董事职责服务福利计划可视为应公司要求，合理相信为参与者和受益人利益满足不相反门，刑事案件仍有独立认识门 | 善意，无章程免责、无其他公司利益路径，无8.54特别命令，须先判断本案允许再授权；刑事结案本身不决定标准
theorem employeePlan (reason determined authorized : Bool) :
    (fundStandard true true true reason false ∧
      specificDecision true determined authorized ↔ ¬reason ∧ determined ∧ authorized) ∧
    fundStandard true true false true false := by
  simp [fundStandard,specificDecision]

def advancePapers (affirm promise : Bool) := affirm ∧ promise
def repayAdvance (wholly failureFound : Bool) := ¬wholly ∧ failureFound

--@ 36363 36364 | 预付要求两份书面文件，偿还承诺以无完全胜诉强制补偿且最终未达标准为联合门 | 因董事身份，合理费用，未限权，affirm含免责替代，promise为无限一般债务不必担保；最终认定依8.54或8.55，不推失败即应还
theorem undertaking (wholly failureFound : Bool) :
    ¬advancePapers true false ∧ advancePapers true true ∧
    (¬repayAdvance wholly failureFound ↔ wholly ∨ ¬failureFound) := by
  cases wholly <;> simp [advancePapers,repayAdvance]

def orderRelief (mandatory promised equitable : Bool) := mandatory ∨ promised ∨ equitable
def mandatoryCosts (mandatory promised : Bool) := mandatory ∨ promised

--@ 36363 36365 36369 | 仅公平合理一项获司法救济时，请求该命令本身的合理费用仍属可命而非随同必命 | 8.54(a)三条均已由法院分别认定，mandatory为完全胜诉，promised为8.58有效约定，通知等前提齐备
theorem enforcementCosts (mandatory promised equitable : Bool) :
    (orderRelief mandatory promised equitable ∧ ¬mandatoryCosts mandatory promised ↔
      ¬mandatory ∧ ¬promised ∧ equitable) := by
  cases mandatory <;> cases promised <;> simp [orderRelief,mandatoryCosts]

def extraProtection (director onlyOfficer good intentional knowing : Bool) :=
  (¬director ∨ onlyOfficer) ∧ good ∧ ¬intentional ∧ ¬knowing

--@ 36367 | 双职者仅因高管行为被诉可入补充保障，但故意不当或明知违法排除，即使已约定 | 限8.56(a)(2)(b)，不判一般董事保障或8.56(c)对非董事高管另给的路径
theorem doubleRole (onlyOfficer intentional knowing : Bool) :
    (extraProtection true onlyOfficer true intentional knowing ↔
      onlyOfficer ∧ ¬intentional ∧ ¬knowing) ∧
    extraProtection false false true false false := by
  simp [extraProtection]

def mayInsure (role requested : Bool) := role ∨ requested
def oldIndemnity (power adverse : Bool) := power ∧ ¬adverse
def anyRight (statutory independent : Bool) := statutory ∨ independent

--@ 36059 36368 36370 | 旧法不利诚信裁断封闭本条赔偿并不当然阻却投保；现行8.57亦将投保权独立，8.59不排其他既有权 | 两法分时，现任董事因职务担责，独立权源须另证，未推保险必承保、可绕开不可放弃的限制
theorem insuranceSeparate (independent : Bool) :
    ¬oldIndemnity true true ∧ mayInsure true false ∧
    (anyRight false independent ↔ independent) ∧ ¬anyRight false false := by
  simp [oldIndemnity,mayInsure,anyRight]

def obligatedAdvance (full excludes affirm promise : Bool) :=
  full ∧ ¬excludes ∧ advancePapers affirm promise

--@ 36364 36366 36369 | 最大程度赔偿的预约通常包含预付授权，不能省略书面承诺，也不能以预先授权直接代替8.55实质判断 | 本人非前身董事，事前有效约定、无章程限权；只测授权与材料，赔偿允许性按8.51、8.55另判
theorem promiseNotDecision (excludes promise : Bool) :
    (obligatedAdvance true excludes true promise ↔ ¬excludes ∧ promise) ∧
      ¬specificDecision true false true := by
  simp [obligatedAdvance,advancePapers,specificDecision]


-- Historical B provisions; post-transition references must be checked separately.
def oldOpt (before unalterable : Bool) (a b : Nat) :=
  before ∧ unalterable ∧ 3*a≥200 ∧ 3*b≥200
def survivesOld (accruedBefore : Bool) := accruedBefore=true

--@ 36014 36027 36039 36051 | 1831年3月11日前不可修改特别设立公司的自愿采纳，以两类各一百股计均需六十七票，备案生效不剥夺1965年10月前责任的既有救济 | 固定1965年10月1日存续、其余满足3(a)、有效会议、法定双签，无更高或合并门；旧义务与采纳后新债分开
theorem legacyOptIn (a b : Nat) (fee : Bool) :
    (oldOpt true true a b ∧ seriesAmend true fee ↔ 67≤a ∧ 67≤b ∧ fee) ∧
    ¬oldOpt false true 100 100 ∧ survivesOld true := by
  cases fee <;> simp [oldOpt,seriesAmend,survivesOld] <;> omega

def governingUpdate (affected replacement effective : Bool) :=
  affected ∧ replacement ∧ effective

--@ 36063 36173 36268 | 旧章保留后续修法适用，受影响的普通股份公司不能用成立日锁定法条；跨期替代仍需法令已生效 | 2004年6月30日已受旧法，St.2003 c.127 §§22–24，自2004年7月起比较已被替代条款转引；排除另有特别法及归属问题
theorem reservedChange (day : Nat) (replacement : Bool) :
    (governingUpdate true replacement (decide (day≥20040701)) ↔
      replacement ∧ chapterAfter day true) ∧
    ¬governingUpdate false true true := by
  simp [governingUpdate,chapterAfter]

def oldUltra (ag relation unauthorized : Bool) := ag ∧ relation ∧ unauthorized
def withdrawName (timely violation : Bool) := timely ∧ violation
def contestName (days : Nat) (standing : Bool) := standing ∧ days≤30

--@ 35974 35986 | 越权经营禁令有总检察长依秘书提请路径，名称异议的行政三十日窗不构成第11(a)名称禁令的明文前提 | 两项各自已有未经授权经营及名称违规事实，名称申请人为受影响者，非主张超过一切期限仍必准
theorem nameAndBusiness (days : Nat) :
    (oldUltra true true true ∧ ¬contestName days true ↔ 30<days) ∧
    ¬withdrawName false true ∧ ¬oldUltra true false true := by
  simp [oldUltra,contestName,withdrawName]

def Bformation (age delay : Nat) (signed paid : Bool) :=
  age≥18 ∧ delay≤30 ∧ signed ∧ seriesAmend true paid
def postCorrection (original corrected : Nat) (harmed : Bool) :=
  if harmed then corrected else original

--@ 35994 36051 36062 | 十八周岁单一自然人缴费且合式签署，设立生效可后延三十日；纠错对实质受损者与一般人时间不同 | 已获认可、按备案日算，初始会议或全体书面决议齐；纠错另取无后延文件，末句filing date按更正备案读
theorem filingClocks (delay original corrected : Nat) (h : original<corrected) :
    (Bformation 18 delay true true ↔ delay≤30) ∧ ¬Bformation 17 0 true true ∧
    postCorrection original corrected false<postCorrection original corrected true := by
  simp [Bformation,seriesAmend,postCorrection,h]

def officeMove (certificate annualReport : Bool) := certificate ∨ annualReport
def officerFee (annual : Bool) (rate : Nat) := if annual then rate else 0

--@ 35996 35984 35991 | 董事变更主办址可经专证或年报备案，专证无费并不能据此免年报费 | 两路径均写明本州新街址且已合式备案，费率按当年定额，不免另行年报
theorem addressCharge (rate : Nat) :
    officeMove true false ∧ officeMove false true ∧ ¬officeMove false false ∧
    (officerFee false rate=officerFee true rate ↔ rate=0) := by
  simp [officeMove,officerFee,eq_comm]

def holdingForbidden (total direct indirect : Nat) (gas inState special : Bool) :=
  total<10*(direct+indirect) ∧ ¬special ∧ ¬(gas ∧ inState)

--@ 35997 | 一百股中持十股加间接一股，只有本州主要营业地与燃气公司组合可用一般例外，铁路公司不在内 | 被投企业均为国内合资格企业、燃气企业在州经营；直接与间接不重计，无特别法
theorem utilityHolding (gas inState : Bool) :
    ¬holdingForbidden 100 10 0 false false false ∧
    (¬holdingForbidden 100 10 1 gas inState false ↔ gas ∧ inState) ∧
    ¬holdingForbidden 100 10 1 false false true := by
  simp [holdingForbidden]

def bylawAuthority (charter bylaw reserved : Bool) :=
  charter ∧ bylaw ∧ ¬reserved
def bylawNotice (announced next : Nat) := announced≤next

--@ 35998 35999 | 细则给董事修订权仍不能补章程授权不足；保留给股东的事项不随一般授权转移，通知最迟为下次会议通知时 | 章程中的等效细则条款已合并入bylaw，修改内容合法，通知全体有权投票者，股东仍可修改
theorem oldBylaw (charter reserved : Bool) (sent next : Nat) :
    (bylawAuthority charter true reserved ∧ ¬bylawNotice sent next ↔
      charter ∧ ¬reserved ∧ next<sent) ∧ ¬bylawAuthority false true false := by
  simp [bylawAuthority,bylawNotice,and_assoc]

def contributionIssue (bad18 bad21 voted president treasury : Bool) :=
  (bad18 ∨ bad21) ∧ (voted ∨ president ∨ treasury)

--@ 36052 36000 36004 | 对价足面值仍未实收当期现金时，投票董事及总裁财务长均在第60节列举责任范围 | 按旧章已发行、股东实际损害因果成立，固定无65节完全抗辩；高管不须兼投票人，不计算共负额外惩罚
theorem considerationFault (due received : Nat) :
    (contributionIssue false (decide (received<due)) false true false ↔
      ¬issuedHistorically true due received) ∧
    contributionIssue true false true false false ∧
    contributionIssue true false false false true ∧
    ¬contributionIssue true true false false false := by
  simp [contributionIssue,issuedHistorically]

def distributionExposure (paid safe returned : Nat) (lawfulAtVote : Bool) :=
  if lawfulAtVote then 0 else paid-safe-returned
def charterExculpation (afterEffective loyal forbidden : Bool) :=
  afterEffective ∧ loyal ∧ ¬forbidden

--@ 35995 36053 | 第61节超额分派责任不在董事章程免责范围，未返还超额才有余额；授权时两门均合法的嗣后恶化另有保护 | 非本公司股份分配，投赞成董事，仅章程超额路径，授权时也已违规，无其他抗辩，safe为最大合规金额，returned仅返超额
theorem dividendBalance (paid safe returned : Nat) :
    (distributionExposure paid safe returned false>0 ∧ ¬charterExculpation true true true ↔
      safe+returned<paid) ∧ distributionExposure paid safe returned true=0 ∧
      ¬charterExculpation false true false := by
  simp [distributionExposure,charterExculpation]
  omega

def oldLoan (voted knowingOfficer directors holders : Bool) :=
  (voted ∨ knowingOfficer) ∧ ¬(directors ∨ holders)

--@ 35995 36054 | 旧章对内部贷款的未还部分追责，无利害董事或股东任一合格追认可排除该项，不能靠章程免责 | 受款人为公司高管，另一高管明知参与；两个批准均指剔除直接间接受款者所得合格多数及合理期待公司受益，另无抗辩
theorem ratification (directors holders : Bool) :
    (oldLoan false true directors holders ∧ ¬charterExculpation true true true ↔
      ¬directors ∧ ¬holders) ∧ ¬oldLoan false false false false := by
  simp [oldLoan,charterExculpation] <;> grind

def creditorsClaim (debt correction : Nat) := debt<correction
def investorClaim (reliance correction : Nat) := reliance<correction

--@ 36055 36056 36062 | 不实定期报告与设立文件更正的保护节点不同，债务早于更正而股东依赖晚于更正会分流 | 两件分别成立重大不实与依赖致损，签字人均为高管、无65节抗辩；不取同刻，不以追溯一般规则改写明文例外
theorem correctionCut (debt reliance correction : Nat) (h : reliance≠correction) :
    (creditorsClaim debt correction ∧ ¬investorClaim reliance correction ↔
      debt<correction ∧ correction<reliance) := by
  unfold creditorsClaim investorClaim
  omega

def reportAct (localLaw filedOnly : Bool) := localLaw ∨ ¬filedOnly
def reportSanction (amount years : Nat) := amount≤5000 ∧ years≤3

--@ 36060 36061 | 两类明知重大虚假报告均列五千及三年可并罚，单独备案仅第68节明列 | 假设唯一动作不是制作签署公布或使其发生，另一法域要求且在本州实施，纯列词比较，不推备案不能构成公布或必然免责
theorem reportVerbs (filing : Bool) :
    (reportAct true filing ∧ ¬reportAct false filing ↔ filing) ∧
    reportSanction 5000 3 ∧ ¬reportSanction 5001 0 ∧ ¬reportSanction 0 4 := by
  simp [reportAct,reportSanction]

def oldPetition (a b : Nat) := 100<2*a ∧ 100<2*b
def voluntary (a b : Nat) (charter : Bool) := (200≤3*a ∧ 200≤3*b) ∨ charter
def classSuper (grouped : Bool) (a b : Nat) :=
  if grouped then 400≤3*(a+b) else 200≤3*a ∧ 200≤3*b

--@ 36096 35975 36074 | 每类百股，法院解散申请授权只须各过半，自愿解散通常各须三分之二；合并表决可使六十与八十通过后者 | 旧章两类均有权，无更高要求和另定自愿路径；第三项单测章程明确合并，非71或74受不利修订；申请授权非裁决
theorem twoDissolutions (votes : Nat) :
    (oldPetition votes 80 ∧ ¬voluntary votes 80 false ↔ 51≤votes ∧ votes≤66) ∧
    ¬classSuper false 60 80 ∧ classSuper true 60 80 ∧ voluntary 0 0 true := by
  simp [oldPetition,voluntary,classSuper]
  omega

def oldDeadlock (shares total : Nat) (failed : Bool) := threshold40 shares total ∧ failed
def newElection (power total annual : Nat) (injury : Bool) :=
  threshold40 power total ∧ electionFailure true annual injury

--@ 36096 36235 | 只走股东选举僵局，旧按股数四成已达、确未选出继任董事，现行转按合并表决力、连续两年会及不可弥补损害 | 固定一百股有权、合计一百表决力，share与power分开输入，年度已失败至少一次；仅旧申请与新事由门，旧裁决另须最佳利益，新仍属裁量
theorem electionTransition (power annual : Nat) (injury : Bool) :
    (oldDeadlock 40 100 true ∧ ¬newElection power 100 annual injury ↔
      power<40 ∨ annual<2 ∨ ¬injury) := by
  cases injury <;> simp [oldDeadlock,threshold40,newElection,electionFailure] <;> omega

--@ 36096 36235 | 表决权重新加权可向两个方向改变四成结果；每股一票且两次年会和损害齐时两项门完全相同 | 两类各有权，均已僵局且继任选举失败，总票数可与总股数不同；固定股东申请，无其他理由，不含法院裁量
theorem weightedShares (shares total : Nat) :
    (oldDeadlock shares total true ↔ newElection shares total 2 true) ∧
    (oldDeadlock 40 100 true ∧ ¬newElection 40 160 2 true) ∧
    (¬oldDeadlock 30 100 true ∧ newElection 60 130 2 true) := by
  simp [oldDeadlock,newElection,threshold40,electionFailure]

def courtReturn (decree secretaryInformed : Bool) := decree ∧ secretaryInformed
def voluntarySequence (revenueDay filedDay lead : Nat) :=
  revenueDay≤30 ∧ revenueDay≤filedDay ∧ lead≤30

--@ 35982 36096 35975 | 第99节裁定后书记官立即报送再由秘书通知，不等于第100节授权后三十日寄税务通知；后者生效延迟另从备案算 | 旧司法与自愿两案比较；同日先寄后备，合法双签，两三十日不限制中间另过时间，备案前仍可合法放弃
theorem twoThirtyDays (filing : Nat) (h : 30≤filing) :
    voluntarySequence 30 filing 30 ∧ ¬voluntarySequence 31 filing 0 ∧
    courtReturn true true ∧ ¬courtReturn true false := by
  unfold voluntarySequence courtReturn
  simp [h]

def defaultGround (years : Nat) (inactive publicBenefit : Bool) :=
  years≥2 ∨ (inactive ∧ publicBenefit)
def reportCure (elapsed effective : Nat) := elapsed+10≤effective
def regularStanding (reports fees pending filed : Bool) := reports ∧ fees ∧ ¬pending ∧ ¬filed

--@ 35976 35993 | 两年连续漏报走九十日无听证路径，最晚第八十日补齐可挡解散，仍未消除待决程序这一良好状态障碍 | 仅报告，秘书已发适格通知，未在六十日内请听证，日零通知且无延后；在程序仍待决时看良好状态，不推补交后必然待决
theorem lateReport (elapsed : Nat) :
    defaultGround 2 false false ∧
    (reportCure elapsed 90 ↔ elapsed≤80) ∧
    ¬regularStanding true true true false ∧ regularStanding true true false false := by
  simp [defaultGround,reportCure,regularStanding]

def taxCure (elapsed findingNotice : Nat) (certificate : Bool) :=
  reportCure elapsed (findingNotice+30) ∧ certificate

--@ 35976 | 税款未缴事由经听证认定后，通知三十日后解散，供款在认定通知后二十日内仍须秘书取得税务证明 | 单一欠税事由，通知在初始通知至少六十日后，税务证明覆盖全部应报应缴，生效前已收，排除公益撤回
theorem taxClock (notice lag : Nat) (certificate : Bool) :
    (taxCure (notice+lag) notice certificate ↔ lag≤20 ∧ certificate) ∧
    ¬taxCure (notice+21) notice true := by
  cases certificate <;> simp [taxCure,reportCure] <;> omega

def suitContinuation (timely pending : Bool) (postJudgment : Nat) :=
  timely ∧ (pending ∨ postJudgment≤90)
def permittedDistribution (period mail : Bool) (weeks : Nat) (hearing protectedInterests : Bool) :=
  period ∧ mail ∧ weeks≥3 ∧ hearing ∧ protectedInterests

--@ 35977 35978 36053 | 三年后有及时提起的未决诉讼才用该延展，终判后九十日窗口内申请分配仍须三周公告及其他条件，依令分派排除第61节责任 | 固定已在第三年内起诉、无其他延展，裁令与分派符合要求，通知含已知债权人及所列机关，不推延长期可继续营业
theorem windingWindow (days weeks : Nat) :
    (suitContinuation true false days ∧ permittedDistribution true true weeks true true ↔
      days≤90 ∧ 3≤weeks) ∧
    ¬suitContinuation false true 0 := by
  simp [suitContinuation,permittedDistribution]

def levy (elapsed : Nat) (paid exhibited unsatisfied : Bool) :=
  30≤elapsed ∧ ¬paid ∧ ¬exhibited ∧ unsatisfied
def terminatedRoute (terminated creditor holder : Bool) := terminated ∧ (creditor ∨ holder)

--@ 35979 35980 | 公司终止后股东可走衡平接管入口，另依执行无着路径须催告后三十日仍未清偿也未展示足额可执行财产 | 旧章两个独立权限，不以第一路径需要先判决；执行案已有判决和退回，含执行费用，是否任命另决
theorem receivership (days : Nat) (exhibited : Bool) :
    terminatedRoute true false true ∧
    (levy days false exhibited true ↔ 30≤days ∧ ¬exhibited) ∧
    ¬levy 30 false false false := by
  simp [terminatedRoute,levy]

def balanceToOwners (fund debt : Nat) := fund-debt
def ratable (fund debt : Nat) := min fund debt

--@ 35981 | 两债权人已核准债额比二比一，资金不足时按比例分摊，清偿后才有股东余款 | 仅两人无优先顺序，总债3d，资金3u，避免舍入；两人分2倍及1倍较小值，股东依法有权
theorem creditorPriority (u d : Nat) :
    2*min u d+min u d=ratable (3*u) (3*d) ∧
    3*min u d+balanceToOwners (3*u) (3*d)=3*u ∧
    (balanceToOwners (3*u) (3*d)>0 ↔ d<u) := by
  unfold ratable balanceToOwners
  omega

def ratified (allPurposes exception otherwiseLegal : Bool) :=
  allPurposes ∧ ¬exception ∧ otherwiseLegal

--@ 35983 35977 | 清算续存不许原经营，另获全面恢复后只因解散才有瑕疵的行为有追认路径，独立违法者不获补救 | 限秘书已备案全面恢复证书，无相反条件，限期或限目的证书另按文字；不评新法
theorem revivalNotCureAll (legal : Bool) :
    (ratified true false legal ↔ legal) ∧ ¬ratified false false true ∧
    ¬ratified true true true := by
  simp [ratified]

def reportLate (mmdd : Nat) := 315<mmdd
def oldMax (afterNotice : Nat) := 10*min 15 (afterNotice-30)+200*(afterNotice-45)
def injunctionLift (paid filed : Bool) := paid ∧ filed

--@ 35984 35989 35990 | 历年结账三月十五后迟报，另过六个月收到通知仍逾三十日，通知后第四十六日上界跃至350；仅缴钱不满足禁令解除条件 | 旧章有效MMDD，首段追加费另定，连续违约，算通常日罚上界而非实际裁量；萨福克衡平令已发，含利息费用
theorem delinquency (days : Nat) :
    ¬reportLate 315 ∧ reportLate 316 ∧ oldMax 46=350 ∧
    (oldMax days>150 ↔ days>45) ∧ ¬injunctionLift true false := by
  unfold reportLate oldMax injunctionLift
  simp
  omega


def articleChange (validFiled registryOnly : Bool) := validFiled ∧ ¬registryOnly
def shareDisclosure (age boston county : Nat) :=
  2≤age ∧ boston≥3 ∧ county≥3
def protectedPurpose (selling unrelated : Bool) := ¬selling ∧ ¬unrelated

--@ 36002 35995 36062 | 旧法组织文件包括已备案列明修正，但初始地址及高管资料不并入永久章程；纠错生效日另判 | 以第72节修订和13(c)资料比较，前者已有效，非实质受损者以原备案日为准
theorem recordNotCharter (first later : Nat) :
    articleChange true false ∧ ¬articleChange true true ∧ postCorrection first later false=first := by
  simp [articleChange,postCorrection]

--@ 36016 | 每五年一次公告应列未领满两年的股利，两地总六次不足以替代各连续三周 | 总次数恰六，按各地各连续周计，波士顿及主办县分别有合格报纸且名单地址齐备，不裁定同报能否兼具
theorem twoPublicationSites (boston county : Nat) (h : boston+county=6) :
    (shareDisclosure 2 boston county ↔ boston=3 ∧ county=3) ∧
    ¬shareDisclosure 1 3 3 := by
  unfold shareDisclosure
  omega

def contemporaneous (held statutorySuccessor : Bool) := held ∨ statutorySuccessor

--@ 36017 36035 | 事后自愿受让者有真实股东目的时不落名册转售抗辩，仍可能过不了代表公司起诉的同期持股门 | 查股及过户记录，现为股东；无其他用途，法定承继前手原须持股，不将代表诉讼条件加给一般查阅
theorem laterInvestor (sale unrelated inherited : Bool) :
    (protectedPurpose sale unrelated ∧ ¬contemporaneous false inherited ↔
      ¬sale ∧ ¬unrelated ∧ ¬inherited) ∧ contemporaneous false true := by
  simp [protectedPurpose,contemporaneous,and_assoc]

def annualMeeting (months : Nat) := months≤6
def substituteMeeting (dateSet held : Bool) := ¬dateSet ∨ ¬held
def withinStateOrPermitted (inside elsewhereUS charter : Bool) :=
  inside ∨ (elsewhereUS ∧ charter)

--@ 36019 36021 | 旧年度会错过原定日期可开替代会，未逾六个月仍须满足州内或获准美国境内会址门 | 会址限定美国境内，外州另须章程允许；不认为替代会消除此前逾期责任
theorem substituteVenue (months : Nat) (charter : Bool) :
    (annualMeeting months ∧ substituteMeeting true false ∧
      withinStateOrPermitted false true charter ↔ months≤6 ∧ charter) ∧
      ¬withinStateOrPermitted false false true := by
  simp [annualMeeting,substituteMeeting,withinStateOrPermitted]

def registeredCarry (current previousApplied : Bool) (months : Nat) :=
  current ∨ (previousApplied ∧ months<12)
def specialRequest (registered : Bool) (stake : Nat) :=
  (if registered then 40 else 10) ≤ stake

--@ 36020 36041 | 停止证券登记后第六个月，董事分级条款仍可视作登记公司，但不得仅凭该条局部定义将特别会议门由十提至四十 | 原在50A(a)下、未选择退出，现已无投票类登记，34按原词独立读；无相反安排，持股按百分整数，已提出书面请求
theorem temporaryRegistration (stake : Nat) :
    (registeredCarry false true 6 ∧ specialRequest false stake ∧ ¬specialRequest true stake ↔
      10≤stake ∧ stake<40) ∧ ¬registeredCarry false false 6 := by
  simp [registeredCarry,specialRequest]

def noticeShareholder (votes required given waiver : Bool) :=
  (votes ∨ required) → (given ∨ waiver)
def ordinaryNotice (lead : Nat) := 7≤lead

--@ 36022 36023 | 非表决股东仍可能依章程有通知权，提前六日不能满足通常七日通知，事后书面弃权归档可替代 | 固定唯一受通知者，书面地点时刻目的、主体和送达均合式，弃权由本人或适格代理签，非推单纯到场即豁免
theorem entitledNonvoter (required waiver : Bool) :
    ¬ordinaryNotice 6 ∧ ordinaryNotice 7 ∧
    (noticeShareholder false required false waiver ↔ ¬required ∨ waiver) := by
  cases required <;> simp [ordinaryNotice,noticeShareholder]

def booksOpenRecord (meeting : Bool) (notice action : Nat) :=
  if meeting then notice-1 else action

--@ 36031 36022 | 未定登记日且未封簿，会议按通知前一日营业终了；恰提前七日通知则与开会相隔八日 | 日期按日序且前一日营业，非会议事项取董事行动当日，排除书面豁免
theorem registerClock (notice action : Nat) (h : 0<notice) :
    booksOpenRecord true notice action+8 = notice+7 ∧
    booksOpenRecord false notice action=action ∧ ordinaryNotice 7 := by
  simp [booksOpenRecord,ordinaryNotice]
  omega

def annualQuorum (present entitled : Nat) := entitled<2*present
def holderConsent (entitled signed : Nat) (filed : Bool) := entitled=signed ∧ filed

--@ 36026 36032 | 三名各持一票股东，两名出席够通常法定人数，替代会议的书面同意仍须三人且归档 | 同一事项，均已发行在外有权，无更严章程；不计获通过所需表决门
theorem meetingVersusWriting (signed : Nat) (h : signed≤3) :
    (annualQuorum signed 3 ∧ ¬holderConsent 3 signed true ↔ signed=2) ∧
    ¬holderConsent 3 3 false := by
  simp [annualQuorum,holderConsent]
  omega

def issuerVote (beneficial fiduciary : Bool) := ¬beneficial ∨ fiduciary
def installmentBlock (properDemand unpaidLate : Bool) := properDemand ∧ unpaidLate

--@ 36028 36029 36006 | 受信持股不被本公司投票禁令本身排除，但分期股已依法催付且逾期未缴仍不许投 | 旧章无催缴细则，书面邮寄，受信身份独立；另有投票授权，非为自己利益投自股
theorem fiduciaryArrears (lead : Nat) (overdue : Bool) :
    (issuerVote true true ∧ installmentBlock (decide (7≤lead)) overdue ↔ callNotice lead ∧ overdue) ∧
      ¬issuerVote true false := by
  simp [issuerVote,installmentBlock,callNotice]

def ordinaryProxy (months : Nat) (ended : Bool) := months≤6 ∧ ¬ended
def interestProxy (alive shortenedOut : Bool) := alive ∧ ¬shortenedOut

--@ 36029 | 有充分利益且明示不可撤销并未另设短期的代理，六个月后仍可能有效；普通代理受最终休会另限 | 利益持续与否另给，普通代理已列本次会议，备有合法签署，无共有反对通知
theorem securedProxy (months : Nat) (alive : Bool) :
    (interestProxy alive false ∧ ¬ordinaryProxy months false ↔ alive ∧ months>6) ∧
    ¬ordinaryProxy 0 true ∧ ¬interestProxy true true := by
  simp [interestProxy,ordinaryProxy]

def holderExposure (received excess : Nat) := min received excess
def relativeRecovery (paid quota : Nat) := paid-quota

--@ 36034 36053 | 授权时合法、支付时才破产，董事可获第61节时点保护，持股人上限仍按收款计算且超份额可求分担 | 两人各收2u，致破产超额2u，第一人先付全部，等额应分各u，无章程特约，非股票分配
theorem paymentRisk (u : Nat) :
    distributionExposure (4*u) (2*u) 0 true=0 ∧
    holderExposure (2*u) (2*u)=2*u ∧
    relativeRecovery (2*u) u=u := by
  simp [distributionExposure,holderExposure,relativeRecovery]
  omega

def partnerB (charter selfPower : Bool) := charter ∧ selfPower
def benefitAffiliate (eligible owned : Nat) := eligible≤2*owned
def parentPensionD (interest : Bool) := interest=true

--@ 36086 36097 36280 | 旧章为关联公司雇员设养老金取董事选举票股至少半数，普通合伙另需章程授权；新版第3.02条对有权益公司另表述 | 旧9(l)、9A与新3.02(a)(9)(12)按版本比较，百股均有权，持股即有权益，未排除其他权限或另有资格条件
theorem investmentPowers (owned : Nat) :
    (parentPensionD (decide (0<owned)) ∧ ¬benefitAffiliate 100 owned ↔
      0<owned ∧ owned<50) ∧ ¬partnerB false true ∧
    benefitAffiliate 100 50 := by
  simp [parentPensionD,benefitAffiliate,partnerB]
  omega


def seriesApproval (votes : Nat) (impaired : Bool) :=
  if impaired then 200≤3*votes else 100<2*votes
def extraRestriction (permitted creates changes abolishes : Bool) :=
  ¬permitted ∧ (creates ∨ (changes ∧ ¬abolishes))
def adheresCapital (newPar book added : Nat) := newPar≤book+added

--@ 36064 36065 36071 | 旧授权股数变化若同时新增原章程不许的转让限制，默认从各类过半升至各类三分之二；只废除限制不同 | 每类百股，原章程未预许该变更，单一不利来源，无更高或降低门，§70账面资本上限另存
theorem adverseAmendment (votes : Nat) :
    extraRestriction false true false false ∧ ¬extraRestriction false false true true ∧
    (seriesApproval votes false ∧ ¬seriesApproval votes true ↔ 51≤votes ∧ votes≤66) ∧
    ¬adheresCapital 110 100 9 := by
  simp [extraRestriction,seriesApproval,adheresCapital]
  omega

def adverseSeries (combined affected : Nat) :=
  3*combined≥300 ∧ 3*affected≥90

--@ 36074 36065 36068 | 旧重述夹带修订，合并150股足百票仍不能替代受损方式不同的45股系列组合自身30票 | 假设合并授权有效，45股系同受损方式合组，默认三分之二，各投票事项另核；第8条保留特别表决
theorem protectedSeries (yes : Nat) :
    (adverseSeries 100 yes ↔ 30≤yes) ∧ ¬adverseSeries 120 29 ∧
    ¬adverseSeries 99 45 := by
  simp [adverseSeries]
  omega

def restatementFee (base amend : Nat) (modifies : Bool) :=
  base+if modifies then amend else 0
def Bdelay (restatement inText inVote : Bool) (days : Nat) :=
  days≤30 ∧ (if restatement then inText ∨ inVote else inText ∧ inVote)

--@ 35991 36068 36066 | 旧重述夹带修改加收独立修订费；重述延日可由文件或表决指定，普通修订尚须条款依照表决 | 单个修订，同一费用年度，延后日数正且无不一致的冲突日期；仅测明示指定，两案均合式提交
theorem formAndFee (base add days : Nat) :
    (restatementFee base add true>restatementFee base add false ↔ 0<add) ∧
    (Bdelay true false true days ∧ ¬Bdelay false false true days ↔ days≤30) := by
  simp [restatementFee,Bdelay]

def approvalOverride (confirmed final : Bool) := confirmed ∧ ¬final

--@ 36067 36239 | 两版联邦重整计划可免再表决且排除所指法定估价，旧章修订延日仍至多三十，新章按其备案规则 | 有权法院确认且未终结解除在任受托人，重整内法令已指示，旧法与新法分别检验，非协议回购排除
theorem planVersions (closed : Bool) :
    (approvalOverride true closed ↔ planAction true closed 3 2) ∧
    Bdelay false true true 30 ∧ ¬Bdelay false true true 31 := by
  simp [approvalOverride,planAction,Bdelay]

def expandedNotice (lead : Nat) (everyone : Bool) := 20≤lead ∧ everyone
def Bsale (substantially pledge charter : Bool) := if pledge then charter=true else substantially=true

--@ 36069 36022 | 全部资产出售通知全体登记人至少二十日，提前七至十九日虽过普通门仍不足；担保设定默认免同意 | 旧第75节含非表决股东，独立假设另一担保案章程未另定；同样检验地点时刻目的等字段
theorem allAssetNotice (days : Nat) :
    (ordinaryNotice days ∧ ¬expandedNotice days true ↔ 7≤days ∧ days<20) ∧
    ¬expandedNotice 25 false ∧ Bsale true false false ∧ ¬Bsale true true false := by
  simp [expandedNotice,ordinaryNotice,Bsale]

def Bpayment (completed adverse written votedFor : Bool) :=
  completed ∧ adverse ∧ written ∧ ¬votedFor
def noticeEligible (written votedFor : Bool) := written ∧ ¬votedFor

--@ 36070 36071 36082 36083 36084 | 受表决前书面异议且未投赞成者的通知程序，不自行创造修订估价权；转让限制仅废除时可出现差异 | 已予会议说明、章程修订生效，无其他不利及特别条款，written含拟请求支付；第88节按已向可能受损群体通知情形，不推主观误认即生义务
theorem noticeNotRight (written votedFor : Bool) :
    ¬extraRestriction false false true true ∧
    (noticeEligible written votedFor ∧ ¬Bpayment true false written votedFor ↔
      written ∧ ¬votedFor) ∧ Bpayment true true true false := by
  simp [extraRestriction,noticeEligible,Bpayment]

def optionalSurvivorVote (changed requiresVote authorized : Bool) (issued pre : Nat) :=
  ¬changed ∧ ¬requiresVote ∧ authorized ∧ 100*issued≤15*pre

--@ 36072 36004 36081 | 存续方原二百股时新发三十股仍可进董事单独批准门，已获旧21节授权且章程不改不另要求；无须股东票时该方持有人被排除 | 旧78(c)单类无库存交付、股权有权发行，交易有效，85节排除仅存续方，不及另一方
theorem fifteenBoundary (issued : Nat) :
    (optionalSurvivorVote false false true issued 200 ↔ issued≤30) ∧
    ¬optionalSurvivorVote false false false 30 200 ∧
    ¬optionalSurvivorVote true false true 30 200 := by
  simp [optionalSurvivorVote]
  omega

def mergerFiling (foreign consents applicableLaw : Bool) (deferDays : Nat) :=
  applicableLaw ∧ (foreign → consents) ∧ deferDays≤30
def filingCopy (enumerated : Bool) (paid : Nat) := enumerated ∧ paid=10

--@ 36073 36079 36080 | 跨州公司合并及与LLC合并均可指定三十日内后延，前者外州存续另有承诺；十元证明的明列清单未列83A | 旧79节承诺含本州责任送达，83A各方已按成立法含78方式通过；证明仅测84条原词清单，不推不能由转引或另规取得
theorem mergerCertificate (consents : Bool) (delay : Nat) :
    (mergerFiling false false true delay ∧ ¬mergerFiling true consents true delay ↔
      delay≤30 ∧ ¬consents) ∧ filingCopy true 10 ∧ ¬filingCopy false 10 := by
  cases consents <;> simp [mergerFiling,filingCopy]

def funded (assets stock required : Nat) := required≤assets+stock

--@ 36075 36076 | 旧合并承继债务不因融资而消灭，给定资本股及全部所需款项与所承债务，补足融资的最小差额可求 | 普通两营利公司排除180章例外，债务含税且与现金款项不重叠，按同一价值单位；证明充足性非法定融资下限
theorem mergerFunding (payments assumed stock debt : Nat) :
    (funded debt stock (payments+assumed) ↔ payments+assumed-stock≤debt) ∧
    (funded 0 stock payments ∧ ¬funded 0 stock (payments+assumed) ↔
      payments≤stock ∧ stock<payments+assumed) := by
  unfold funded
  omega

def parentShares (a b : Nat) := 90≤a ∧ 90≤b
def simplifiedDemand (mail wait : Nat) := mail≤10 ∧ wait≤20

--@ 36077 36078 36082 | 母子公司或合格信托路线九成测试均逐类，合计180股仍可失败，合格者按特别通知后书面请求而非一般事前异议 | 子公司或标的参与权益各类百份；分别固定麻州子公司与第83条合格关系均有异议，通知挂号且身份合式；第86条例外仅及两类
theorem parentMerger (a b : Nat) (h : a+b=180) :
    (parentShares a b ↔ a=90 ∧ b=90) ∧
    ¬parentShares 89 91 ∧ simplifiedDemand 10 20 ∧ ¬simplifiedDemand 9 21 := by
  unfold parentShares simplifiedDemand
  omega

def payBy (mailDay : Nat) := mailDay+20+30
def appraisalSuit (agreed : Bool) (months : Nat) := ¬agreed ∧ months≤4

--@ 36084 36085 36087 | 普通估价通知生效后十日，书面要求按邮寄日起二十日，支付三十日从要求期间届满起算，争议诉讼另有四个月 | 固定起算日零、合格请求、及时通知，无价值合意；月以届满后同日周年独立计，不把四个月当120日
theorem demandClock (mail wait : Nat) (h : simplifiedDemand mail wait) :
    payBy mail≤60 ∧ (mail+wait+30=payBy mail ↔ wait=20) ∧
    appraisalSuit false 4 ∧ ¬appraisalSuit true 3 := by
  unfold simplifiedDemand at h
  simp [payBy,appraisalSuit]
  omega

def appraisalParty (demand agreement : Bool) := demand ∧ ¬agreement
def serviceOnHolder (party proper : Bool) := party ∧ proper

--@ 36087 36088 | 一名请求人提估价诉讼应及其他未议定者，漏通知一人不使另一人受合式通知的程序失效 | 在限期内起诉，公司已交核实清单，第二人通知独立，法院可在终令前补充通知；不判漏通知者最终权利
theorem groupClaim (otherAgreed : Bool) :
    (appraisalParty true otherAgreed ∧ serviceOnHolder true true ∧ ¬serviceOnHolder true false ↔
      ¬otherAgreed) ∧ ¬appraisalParty false false := by
  simp [appraisalParty,serviceOnHolder]

def transferForAward (paper delivered instructed : Bool) :=
  if paper then delivered=true else instructed=true
def awardDate (vote : Nat) := vote-1
def interestStart (vote : Nat) := vote

--@ 36089 36092 | 价格基准日比裁定补偿利息起点早一日，交付有证股与无纸过户指令分流 | 表决日正整数、估值剔除期待和实现增值；已听证裁定，利率金额另判，无纸指已收转股指示
theorem valuationDays (vote : Nat) (h : 0<vote) :
    awardDate vote+1=interestStart vote ∧
    transferForAward true true false ∧ ¬transferForAward false true false := by
  simp [awardDate,interestStart,transferForAward]
  omega

def taxablePool (base expert master notice : Nat) (appointed : Bool) :=
  (base + if appointed then master else 0, notice, expert)

--@ 36090 36092 | 法院选择特别调查官时合理费用进入可分摊池，当事人专家费不入，股东通知费另由公司承担 | base不含律师费，expert为自聘，第三个返回值仅标识被排除额；不判实际裁量分担
theorem specialMaster (base expert master notice : Nat) :
    (taxablePool base expert master notice true).1 =
      (taxablePool base expert master notice false).1+master ∧
    (taxablePool base expert master notice true).2.1=notice := by
  simp [taxablePool]

def stockRights (timely dismissed approved withdrawn : Bool) :=
  ¬timely ∨ dismissed ∨ (approved ∧ withdrawn)
def earlierDividend (record vote : Nat) := record<vote

--@ 36091 36093 | 请求后违反股证标记命令未必恢复投票，须确有该股东被驳回等路径；此前登记股利仍可例外 | 估价之诉及时，法院已应动议下令，驳回另属裁量；无书面撤回，record为有权股利登记日
theorem dismissalRestores (dismissed : Bool) (record vote : Nat) :
    (stockRights true dismissed false false ↔ dismissed) ∧
    (¬stockRights true false false true ∧ earlierDividend record vote ↔ record<vote) := by
  simp [stockRights,earlierDividend]

def treasuryStatus (paid merger : Bool) : Nat :=
  if paid then if merger then 2 else 1 else 0
def appraisalException (illegal fraudulent : Bool) := illegal ∨ fraudulent

--@ 36094 36095 | 旧估价付款后合并按本应取得的存续证券归库存，一般案件原股归库存；违法或欺诈任一保留适当救济路径 | 仅旧法列明分支，1原股2转换证券，0指未因付款触发；不推违法或欺诈已成立，不把价格争执本身等同欺诈
theorem treasuryAndRelief (illegal fraudulent : Bool) :
    treasuryStatus true true≠treasuryStatus true false ∧
    (¬appraisalException illegal fraudulent ↔ ¬illegal ∧ ¬fraudulent) := by
  simp [treasuryStatus,appraisalException] <;> grind


def deleteClause (required issued board founders directors : Bool) :=
  required=false ∧ (if issued then directors=true else if board then directors=true else founders=true)
--@ 36189 36190 36191 | 删除条款受内容与提案主体双重约束，未发股且无董事会时发起人可通过，发股后发起人不能替董事 | 只核董事会步骤，排除重整、重述等例外，必需性按生效文本判断
theorem initialAmendment (r : Bool) :
    (deleteClause r false false true false ↔ r=false) ∧
    ¬deleteClause r true true true false ∧ ¬deleteClause true false true false true := by
  simp [deleteClause]

def classIncrease (general first second : Nat) (together : Bool) :=
  90 < 2*general ∧ (if together then 120 ≤ 3*(first+second)
    else 60 ≤ 3*first ∧ 60 ≤ 3*second)
--@ 36191 36192 | 仅增两既有类授权股数，普通90票过半，两个非通常表决类各30股且实质同受影响，合组时一类超额可抵另一类不足 | 无更高或更低门槛，分组对比指定分开，非股息增发，不含章程特殊授权
theorem groupOffset (g r : Nat) :
    (classIncrease g 25 r true ↔ 46≤g ∧ 15≤r) ∧
    (classIncrease g 25 r false ↔ 46≤g ∧ 20≤r) := by
  simp [classIncrease]; omega

def renameRestate (newName suffix blockByCharter shareholderStatement boardStatement : Bool) :=
  if newName then if suffix && !blockByCharter then boardStatement=true
    else shareholderStatement=true
  else True
def nameDocket (former later dismissed : Nat) := former+later-dismissed
--@ 36193 36194 36195 36196 | 重述夹带仅换公司字尾的修订，选择董事单办时须有免股东批准声明，章程排除该路径时须股东批准声明，改名前诉讼不消灭 | 声明包括相应正式通过，重述合并证明等齐备，普通名称变更另走股东，延续性仅指更名本身
theorem suffixChange (blockade : Bool) (pending later : Nat) :
    (renameRestate true true blockade false true ↔ blockade=false) ∧
    renameRestate false true blockade false false ∧
    (nameDocket pending later 0=later ↔ pending=0) := by
  cases blockade <;> simp [renameRestate,nameDocket]

def lowerDirectorVote (authorized reserved : Bool) (present votes : Nat) :=
  authorized=true ∧ reserved=false ∧ (present≥4 ∧ votes≥4) ∧ (present≥6 ∧ votes≥5)
--@ 36197 36199 | 董事会拟删除更高到会和赞成要求时同时受一般修章门槛与原条款门槛约束 | 章程授权、未为股东保留，下例普通门槛4及4，待删门槛6及5，事后通知另计
theorem lowerBylaw (p v : Nat) (auth onlyShareholders : Bool) :
    (lowerDirectorVote auth onlyShareholders p v ↔
      auth=true ∧ onlyShareholders=false ∧ p≥6 ∧ v≥5) := by
  cases auth <;> cases onlyShareholders <;> simp [lowerDirectorVote] <;> omega

def viaBusinessRules (exchange ownExchange ownMerger : Bool) :=
  ownMerger=false ∧ (exchange=true → ownExchange=false)
def membershipExchange (members acquired : Nat) (ownExchange ownMerger : Bool) :=
  0<members ∧ members=acquired ∧ viaBusinessRules true ownExchange ownMerger
--@ 36200 36201 36202 | 本州非营利主体唯一类别会员权益换股须全取，本法直接借用商事公司程序比合并多查本身换股程序 | 无其他类别，收购方本州公司，仅比较程序空缺时的法定替代路径，不决定实体授权
theorem nonprofitExchange (n : Nat) (e m : Bool) :
    (membershipExchange 30 n e m ↔ n=30 ∧ e=false ∧ m=false) ∧
    (viaBusinessRules false e m ↔ m=false) := by
  cases e <;> cases m <;> simp [membershipExchange,viaBusinessRules,eq_comm]

def mergerDebt (withdrawTime : Nat) (filed : Bool) (old added : Nat) :=
  if filed = true ∧ withdrawTime < 20 then old else old+added
--@ 36205 36206 36207 | 已向州务卿备案合并，生效前正式撤回阻止债务并入，漏办不动产登记不阻止并入 | 约定第20日生效，以正式撤回文件备案时计，州内被并公司有土地且未补登，计划无特别限制，排除独立债因
theorem stopBeforeEffect (day debt : Nat) (h : 0<debt) :
    (mergerDebt day true 90 debt=90 ↔ day<20) ∧ mergerDebt day false 90 debt=90+debt := by
  simp [mergerDebt]; omega

def assetApproval (ordinary lien wholly charter : Bool) (yes : Nat) :=
  if ordinary || lien || wholly then charter=false else 3*yes≥2*99
--@ 36208 36209 | 章程无特别要求时非常规对外整体出售至少66票，整体设担保或转全资公司可免 | 唯一99股表决群，无附加门槛，董事会已行动，章程特定要求分支仅记录免批不可用
theorem assetVote (yes : Nat) :
    (assetApproval false false false false yes ↔ 66≤yes) ∧
    assetApproval false true false false 0 ∧ assetApproval false false true false 0 ∧
    ¬assetApproval true false false true 0 := by
  simp [assetApproval]; omega


def outboundPlan (permitted plan : Bool) (yes groupYes : Nat) :=
  permitted=true ∧ plan=true ∧ 2*120≤3*yes ∧ 2*21≤3*groupYes
--@ 36371 36372 | 迁往外州即便当地免计划，麻州仍需计划，一般120股和另行改为现金的21股分别需80与14票 | 已过董事会、无较高较低比例或旧并购条款，假设21股平时不投票
theorem cashReclassification (yes groupYes : Nat) :
    (outboundPlan true true yes groupYes ↔ 80≤yes ∧ 14≤groupYes) ∧
    ¬outboundPlan true false 120 21 ∧ ¬outboundPlan false true 120 21 := by
  simp [outboundPlan]; omega

def applicationGap (contextual : Bool) (yes : Nat) : Option Bool :=
  if contextual then some (decide (2*120≤3*yes)) else none
def byArticle (merger amendment : Bool) (nonprofit : Bool) :=
  merger=true ∨ (nonprofit=true ∧ amendment=true)
--@ 36378 36389 | 两种转换的第5款照字面指迁册计划，严格类型匹配不返回本款阈值，按上下文则79与80票分界，第6款章程分组条件也不同 | 只测本款文字，不以缺值代批准，120股单组，分组另例假定无10.04触发及旧并购条款
theorem scopeOfParagraphFive (yes : Nat) :
    applicationGap false yes=none ∧ (applicationGap true yes=some true ↔ 80≤yes) ∧
    byArticle false true true ∧ ¬byArticle false true false := by
  simp [applicationGap,byArticle]; omega

def conversionNotice (allTold planIncluded copyOnly summaryOnly : Bool) (profitToNonprofit : Bool) :=
  allTold=true ∧ planIncluded=true ∧
    (copyOnly=true ∨ (profitToNonprofit=false ∧ summaryOnly=true))
--@ 36378 36389 | 股东会议通知只附计划摘要和新组织文件摘要，普通实体转换与非营利转换的后者副本条件不同 | 计划摘要依法合格、目的已明示，所有股东含无表决权者，独立于比例争议
theorem noticeDifference (everyone : Bool) :
    (conversionNotice everyone true false true false ↔ everyone=true) ∧
    ¬conversionNotice everyone true false true true ∧ conversionNotice true true true false true := by
  cases everyone <;> simp [conversionNotice]

def surrenderRoute (kind : Nat) (destinationPermits plan jurisdiction nonfiling address : Bool) :=
  destinationPermits=true ∧ plan=true ∧ jurisdiction=true ∧
    (kind=2 ∧ nonfiling=true → address=true)
--@ 36374 36377 36380 36387 36388 36391 | 迁往外州、转外州非营利、转外州其他实体均申报新辖区，第三种转非备案实体另报转换后即时行政办公地址 | 三路分别记0、1、2，目的地均允许，计划含必要内容并获通过，其他声明已备
theorem extraAddress (k : Nat) (notFiled : Bool) :
    (surrenderRoute k true true true notFiled false ↔ k≠2 ∨ notFiled=false) ∧
    ¬surrenderRoute 1 true false true false true ∧ ¬surrenderRoute 2 false true true true true ∧
    ¬surrenderRoute 0 true true false false true := by
  cases notFiled <;> simp [surrenderRoute]

def entityPlan (foreignTarget jurisdiction fullText : Bool) (amountBefore amountAfter : Nat) :=
  (foreignTarget=true → jurisdiction=true) ∧ fullText=true ∧ amountBefore=amountAfter
--@ 36387 36388 36389 | 转其他实体有完整组织文件仍不得在股东批准后按预留修改权提高对价，股东负个人责任另需书面同意或主张估价权 | 改价无重新送审，固定一名新增责任股东，不判估价权来源
theorem consentAndPrice (cash : Nat) (signed asserted : Bool) :
    (entityPlan true true true 50 cash ∧ (asserted=false → signed=true) ↔
      cash=50 ∧ (signed=true ∨ asserted=true)) ∧
    ¬entityPlan false false false 50 50 ∧ ¬entityPlan true false true 50 50 := by
  cases asserted <;> cases signed <;> simp [entityPlan,eq_comm]

def withdrawBefore (approved filed day due : Nat) :=
  approved≤filed ∧ filed<day ∧ day<due
--@ 36376 36382 36393 | 三类向外变更均已交还章程文件，若同一工作日统一办理撤回则窗口受最晚备案与最早生效共同限制 | 三家独立公司，计划均默认允许董事会撤回，撤回决定与声明同日送交备案，仅考察不同日
theorem synchronizedExit (day : Nat) :
    (withdrawBefore 1 4 day 10 ∧ withdrawBefore 1 6 day 14 ∧ withdrawBefore 3 5 day 8 ↔ day=7) ∧
    ¬(withdrawBefore 1 4 day 10 ∧ withdrawBefore 1 7 day 14 ∧ withdrawBefore 3 5 day 8) := by
  unfold withdrawBefore; omega

def incoming (allowed filed withdrawn : Bool) := allowed && filed && !withdrawn
def existingForeignPermit (authority allowed filed withdrawn : Bool) :=
  authority && !(incoming allowed filed withdrawn)
--@ 36371 36373 36383 36384 36386 | 外州商事迁入与非营利迁入并转商事均以原法允许为前提，原有相应外州资格在生效时自动取消，合法撤回阻断取消 | 已有相应授权，备案且到预定生效日，非营利一例按外州法撤销并在生效前于本州备案，未另丧失资格
theorem foreignQualification (permit withdrawal : Bool) :
    (existingForeignPermit true permit true withdrawal=true ↔ permit=false ∨ withdrawal=true) ∧
    existingForeignPermit true true false false=true ∧
    existingForeignPermit true true true true=true := by
  cases permit <;> cases withdrawal <;> decide

def incompleteTitleRecord (stateEffective : Bool) (needed recorded : Nat) :=
  stateEffective=true ∧ recorded<needed
--@ 36379 36384 36390 | 三类转换各涉不动产的地区数不同，三主备案均生效且三区、两区、一区各需补录，同一登记进度下仅首例未齐恰在两区 | 固定三个独立主体，登记在正确地区，已登数以各自所需数为上限，漏登记不消灭转换效力
theorem titleRecordProgress (r : Nat) :
    (incompleteTitleRecord true 3 (min 3 r) ∧
      ¬incompleteTitleRecord true 2 (min 2 r) ∧
      ¬incompleteTitleRecord true 1 (min 1 r) ↔ r=2) := by
  simp [incompleteTitleRecord]; omega

def preservedOld (arose effective : Nat) (oldExposure : Bool) :=
  oldExposure=true ∧ arose<effective
def possibleNew (arose effective : Nat) (newExposure : Bool) :=
  newExposure=true ∧ effective<arose
--@ 36375 36385 36392 | 原属人债务存续与新产生属人责任的时间门不相交，跨两次变更则同一债可既过首次新债门又过次次存续门 | 外州商事或非营利入州成为商事公司，旧外州法责任与新责任分计，后一步另取其他实体转商事的旧债规则作时间比较，不推定具体责任
theorem exposureIntervals (debt cut : Nat) (past future : Bool) :
    ¬(preservedOld debt cut past ∧ possibleNew debt cut future) ∧
    (possibleNew debt 10 true ∧ preservedOld debt 12 true ↔ debt=11) := by
  cases past <;> cases future <;> simp [preservedOld,possibleNew] <;> omega

def nonprofitPostGap (oldPath newPath : Bool) (whenDebt : Nat) :=
  (oldPath=true ∧ whenDebt>20) ∧ possibleNew whenDebt 20 newPath
--@ 36381 | 本州商事转本州非营利后，若把第c款旧股东规则与第d款新负担时间上限同时套用，后债会同时落入排除域与时间门 | 生效日与时间统一，跳过同日，第d款仅为必要条件，不能据此推出后债须由股东承担
theorem necessaryOnly (debt : Nat) :
    (nonprofitPostGap true true debt ↔ 20<debt) ∧
    ¬(nonprofitPostGap true true debt ∧ preservedOld debt 20 true) := by
  simp [nonprofitPostGap,possibleNew,preservedOld] <;> omega


def validBenefit (covered initial declared amendment terminated : Bool) :=
  covered ∧ ((initial ∧ declared) ∨ (¬initial ∧ amendment)) ∧ ¬terminated
def holdOutBar (organized compliant : Bool) := ¬(organized ∧ compliant)
--@ 36402 36404 36405 36407 | 设立时须在章程明示，已存公司可改章选择，身份存在也可能触发对外自称禁令 | covered指156A或156D，amendment为有效改章，存续状态与完全合规分开，其他要件齐备
theorem statusAndPublicity (compliant ended : Bool) :
    (validBenefit true true true false ended ∧ holdOutBar true compliant ↔
      ¬ended ∧ ¬compliant) ∧ ¬validBenefit true true false true false ∧
    validBenefit true false false true false := by
  simp [validBenefit,holdOutBar]

def benefitVote (a b : Nat) := 3*a≥2*75 ∧ 3*b≥2*15
def pooledVote (a b : Nat) := 3*(a+b)≥2*90
--@ 36402 36405 36408 | 既有商事公司直接改章或并入公益公司时，通常不投票的类也须单独过三分之二，合计60票达线时分配唯一 | 两类各75和15票，转为公益的合并计划，其他批准均有，不把第8节b款套给纯转换，估价权另走程序
theorem statusAllocation (a b : Nat) (h : a+b=60) :
    pooledVote a b ∧ (benefitVote a b ↔ a=50 ∧ b=10) ∧
    ¬benefitVote 51 9 ∧ ¬benefitVote 49 11 := by
  unfold pooledVote benefitVote; omega

def benefitClaim (company director shareholder designated : Bool) (parentStake : Nat) :=
  company ∨ director ∨ shareholder ∨ designated ∨ 100*parentStake≥5*200
def employeeTest (discretion apparent considers : Bool) :=
  (discretion ∧ apparent) → considers=true
--@ 36395 36397 36399 | 高管有裁量且合理看来可能实质影响公益时须考虑供应商员工，但仅为受益人不自动取得公益执行诉讼资格 | 缺漏该因素，非股东、董事或指定人，比较母组织200权益单位中的门槛，只核法定主体，其他请求权未判
theorem stakeholderAndStanding (discretion apparent : Bool) (stake : Nat) :
    (¬employeeTest discretion apparent false ∧ ¬benefitClaim false false false false stake ↔
      discretion ∧ apparent ∧ stake≤9) ∧
    benefitClaim false false true false 0 := by
  cases discretion <;> cases apparent <;> simp [employeeTest,benefitClaim] <;> omega

def presumedLink (benefitOfficerOnly familyExecutive : Bool) (personal association held : Nat) :=
  ¬benefitOfficerOnly ∨ familyExecutive ∨ 20*personal≥1000 ∨
    (20*association≥1000 ∧ 20*held≥200)
def mustIndependent (professional alternate : Bool) := ¬professional ∧ ¬alternate
--@ 36402 36396 | 普通公益董事兼公益官本身不触发不独立推定，间接持股须两层各达5%，专业公司或协议替代履职者另有豁免 | 固定一年内受雇仅任公益官，非关联机构负责人，无家庭高管，股本1000与200；触发推定不等于终局判断
theorem independenceCascade (assocShare stake : Nat) :
    (presumedLink true false 0 assocShare stake ↔ 50≤assocShare ∧ 10≤stake) ∧
    mustIndependent false false ∧ ¬mustIndependent true false ∧
    ¬mustIndependent false true := by
  simp [presumedLink,mustIndependent]; omega

def changeBenefit (general removed significant relax : Bool) :=
  general ∧ (removed=true → ¬significant) ∧ ¬relax
--@ 36402 36403 36409 35966 | 专业公司可附加向低收入社区供给的特定公益目的，不能以股东协议免掉一般公益，删除特定目的也不得显著削弱一般公益 | 固定合法专业活动，特定目的删除走正常改章，仅测该条内容界限，协议冲突部分无效
theorem professionalMission (damage : Bool) :
    (changeBenefit true true damage false ↔ ¬damage) ∧
    ¬changeBenefit false false false true ∧ ¬professionalPurpose false false := by
  simp [changeBenefit,professionalPurpose]

def credibleReport (representatives days : Nat) (consistent explanation : Bool) :=
  3*representatives≤16 ∧ 30≤days ∧ (consistent ∨ explanation)
--@ 36400 36402 | 标准机构16席最多5名该类代表且公开征求意见至少30天，跨年不一致须解释，解释不能补公众参与天数 | 固定标准独立公信等其他条件，无额外第三方审计要求，仅比较这三门
theorem socialStandard (reps days : Nat) (explained : Bool) :
    (credibleReport reps days false explained ↔ reps≤5 ∧ days≥30 ∧ explained=true) ∧
    ¬credibleReport 5 29 false true ∧ credibleReport 5 30 true false := by
  cases explained <;> simp [credibleReport] <;> omega

def reportChain (benefitOfficer officerPrepared directorOpinion payIncluded : Bool) :=
  (benefitOfficer=true → officerPrepared=true) ∧ directorOpinion ∧ payIncluded
def redaction (web filing payOnly confidentialOnly : Bool) :=
  payOnly ∨ (confidentialOnly ∧ (web ∨ filing))
--@ 36396 36398 36400 36401 | 无公益官仍须编年报含公益董事意见及董事报酬，对外副本可删报酬，纯保密事项在无网站应索本的列举与网刊备案不同 | 假定非财务非专有，仅比较本章明示可删项目，不据沉默断定其他保密法或披露义务
theorem disclosureLayers (web filing : Bool) :
    reportChain false false true true ∧ ¬reportChain true false true true ∧
    ¬reportChain false false false true ∧ ¬reportChain false false true false ∧
    redaction false false true false ∧
    (redaction web filing false true ↔ web ∨ filing) := by
  simp [reportChain,redaction]

def delivery (other benefit : Nat) := benefit=other ∨ benefit≤120
--@ 36401 | 按年报同时送达或年度终结后120日内的析取读法，两个日期不同的年度送达安排何时都接受同一天 | 以财年结束后整日计，均有其他年报，比较独立公司，未将同步读作必须同时满足
theorem sameDelivery (a b d : Nat) (h : a≠b) :
    (delivery a d ∧ delivery b d ↔ d≤120) ∧ delivery 130 130 ∧ ¬delivery 130 129 := by
  unfold delivery; omega


-- Chapter 156C. The default rules below are conditional on the form
-- and subject matter of any contrary operating agreement.
def taxStorage (maOffice : Bool) (age : Nat) := maOffice ∧ age<3
def returnDemand (writing purpose standards : Bool) :=
  writing ∧ purpose ∧ standards
--@ 36143 36171 36100 | 最近三年报税件在麻州办公室留存与书面请求逐年税表的范围不同，第四年存本仍可在合格请求内 | 以最新为0，第四年税表实际可供提取，成员目的相关并受合理标准限制，办公室非营业地也可
theorem archiveVsAccess (age : Nat) :
    (returnDemand true true true ∧ ¬taxStorage true age ↔ age≥3) ∧
    ¬returnDemand true false true ∧ ¬taxStorage false 0 := by
  simp [returnDemand,taxStorage]

def appointedManager (chosen : Bool) (writtenOnly : Bool) (oral written : Bool) :=
  chosen ∧ (written ∨ (oral ∧ ¬writtenOnly))
def ordinarySigner (managers : Nat) (manager memberRole : Bool) :=
  if managers=0 then memberRole=true else manager=true
--@ 36110 36114 36115 36105 | 口头经营协议可指定经理而阻却普通成员的默认经营签字权，无经理时普通经营签字与州备案证书签字仍分轨 | 无相反约定、委托或接管，州证书须经理或组织证书记载授权人，企业已经成立
theorem ordinaryVsFiled (listed : Bool) :
    appointedManager true false true false ∧
    ¬ordinarySigner 1 false true ∧ ordinarySigner 0 false true ∧
    ((false=true ∨ listed=true) ↔ listed=true) := by
  simp [appointedManager,ordinarySigner]

def complianceFacts (hasManager otherSigner residentConsent : Bool) :=
  (hasManager=false → otherSigner=true) ∧ residentConsent=true
def filingNotice (onFile required stated : Bool) := onFile ∧ required ∧ stated
--@ 36102 36108 | 无经理时列至少一其他签署人是必要记载，登记对这项事实发生法定通知，纯自愿列出的不动产签字人不能由同一规则推出 | 固定有代理人书面同意，签字人已列名，另无兼任必要职务，不判其他通知制度
theorem optionalPublicity (manager : Bool) :
    (¬complianceFacts manager false true ↔ manager=false) ∧
    filingNotice true true true ∧ ¬filingNotice true false true ∧
    ¬complianceFacts manager true false := by
  cases manager <;> simp [complianceFacts,filingNotice]

def firstMember (formation scheduled : Nat) := max formation scheduled
def corporateStart (file scheduled : Nat) := max file scheduled
--@ 36102 36111 | 设立取得权益的首名成员入会须等形成与约定条件两者均成就，晚于首次备案的生效日可能控制入会时间 | 已实质符合，经营协议指定日期且届时条件满足，无影子出资门槛，比较时间规则不推断无成员期间存续
theorem laterOfThree (file effective entry date : Nat) :
    (firstMember (corporateStart file effective) entry≤date ↔
      file≤date ∧ effective≤date ∧ entry≤date) := by
  unfold firstMember corporateStart; omega

def promptAmend (initialFalse laterIncorrect material : Bool) :=
  initialFalse ∨ (laterIncorrect ∧ material)
def foreignCorrection (initialFalse laterIncorrect : Bool) :=
  initialFalse ∨ laterIncorrect
--@ 36103 36146 | 同一陈述后变得不准确，本州组织证书与外州登记申请的迅速修正触发差异恰在原真且后变不重大时 | 本州责任人已知，非经理和签署人变更，外州证明另须授权人宣誓
theorem correctionThreshold (orig change serious : Bool) :
    (foreignCorrection orig change ∧ ¬promptAmend orig change serious ↔
      ¬orig ∧ change ∧ ¬serious) := by
  cases orig <;> cases change <;> cases serious <;> simp [foreignCorrection,promptAmend]

def recordOrder (required failure affected proper : Bool) :=
  required ∧ failure ∧ affected ∧ proper
def paperFiling (original duplicate : Bool) := original ∧ duplicate
--@ 36105 36106 36107 | 必须签署者拒签，受损人申请且法院确认适当时应令州务卿登记，普通代理签字不以另示授权证据为前提仍须双份 | 证书路径，非经营协议，默认允许代理，排除另行允许的签署方式
theorem substituteRecording (refused copyDoc : Bool) :
    (recordOrder true refused true true ∧ ¬paperFiling true copyDoc ↔ refused ∧ ¬copyDoc) ∧
    ¬recordOrder true true false true := by
  simp [recordOrder,paperFiling]

def restatedOn (file future query : Nat) :=
  file≤query ∧ future≤query
def heading (amended marked : Bool) := amended=marked
--@ 36107 36109 36103 | 更换经理与重述同时办理须标修订并重述，未来生效前旧证未被替代，原设立日不随重述重置 | 经理变化触发13(c)，重述无其他欠缺，原设立日早于备案；不处理19(c)无差异措辞问题
theorem futureRestatement (day : Nat) :
    (restatedOn 5 9 day ∧ heading true true ↔ 9≤day) ∧
    ¬heading true false ∧ ¬restatedOn 5 9 8 := by
  unfold restatedOn heading; simp; omega

def cancellationBasis (dissolved wound mergerNotSurviving : Bool) (members : Nat) :=
  (dissolved ∧ wound) ∨ members=0 ∨ mergerNotSurviving
def windActivity (necessary distribute : Bool) := necessary ∨ distribute
--@ 36102 36104 36107 36138 | 仅解散尚有成员且清算未完不能单由此注销，清算后注销与清算限定续存须分别判断 | 假设无合并，取消证书已备案时按约定生效日，注销后仅第45条范围内收尾，不断言一般法人持续
theorem postCancellation (count effective today : Nat) :
    (cancellationBasis true false false count ↔ count=0) ∧
    (cancellationBasis true true false count ∧ effective≤today ∧ windActivity false true ↔
      effective≤today) ∧ ¬windActivity false false := by
  simp [cancellationBasis,windActivity]

def canAct (memberApproval managerApproval waiveMember waiveManager : Bool) :=
  (waiveMember ∨ memberApproval) ∧ (waiveManager ∨ managerApproval)
def timelyAllocation (decision : Bool) (vest now : Nat) := decision ∧ vest≤now
--@ 36112 36117 36123 36126 | 分配时点未预定而依两类投票决议确定时，仅免成员投票仍可能缺经理同意，届期才有债权人地位 | 协议要求两组除明免部分，固定经理组未同意且成员组已同意，无退出、清算或变更债权条款
theorem creditorStart (managerWaived : Bool) (now : Nat) :
    (canAct true false true managerWaived ∧ timelyAllocation true 8 now ↔
      managerWaived ∧ 8≤now) ∧ ¬timelyAllocation true 8 7 := by
  simp [canAct,timelyAllocation]

def cashSubstitute (serviceValue performed : Nat) (elect : Bool) :=
  if elect then serviceValue-performed else 0
def defaultWeight (received returned : Nat) := received-returned
--@ 36118 36119 36120 36122 | 承诺服务计为可出资种类但未履行部分不进默认损益或分配权重，选择现金补缴后到账才变 | 记录约定价值90，无退回与书面免除，不能履行本身不消灭义务，补缴前后均无其他约定
theorem servicesVsReceived (worked : Nat) (h : worked≤90) :
    let due := cashSubstitute 90 worked true
    defaultWeight (worked+due) 0=90 ∧ (defaultWeight worked 0=90 ↔ due=0) := by
  simp [cashSubstitute,defaultWeight]; omega

def enforceOriginal (advance : Nat) (reliance called waived : Bool) :=
  5<advance ∧ advance<15 ∧ reliance ∧ (called ∨ waived)
--@ 36119 | 全体成员妥协后，合理信赖的债权人仍须跨过授信时窗和条件履行或豁免两道门 | 第5日载入义务，第15日修入妥协，裁量催缴属条件，按不同日排序，仅限合理信赖范围
theorem conditionalCall (day : Nat) (callMade : Bool) :
    (enforceOriginal day true callMade false ↔ 6≤day ∧ day≤14 ∧ callMade) ∧
    ¬enforceOriginal 15 true true true := by
  cases callMade <;> simp [enforceOriginal] <;> omega

def inKindExcess (units : Nat) := 100*units>30*50
def specificRight (title agreement : Bool) := title ∨ agreement
--@ 36125 36130 | 享30%分配比例不持公司特定物权，不得强迫收取50个等单位资产中的第16个，也不得仅凭出资形式要求原物分配 | 无书面特别约定，比例仅测不得强迫部分，不从未超限推定绝对可强迫
theorem specificAssets (units : Nat) :
    (inKindExcess units ↔ 16≤units) ∧ ¬inKindExcess 15 ∧ ¬specificRight false false := by
  simp [inKindExcess,specificRight]; omega

def exposedExcess (votes assents : Bool) (paid permitted : Nat) :=
  if votes || assents then paid-permitted else 0
def carefulReport (good reasonable selected : Bool) := good ∧ reasonable ∧ selected
--@ 36101 36113 36127 | 仅凭经理身份无个人债责，赞成超协议分配触发超额责任条文，报告虽善意但选任不谨慎不能由第11节推出保护 | 固定两年内起诉、无其他责任事实，仅演示报告信赖门与责任文字，不裁判竞合优先
theorem excessWithBadSelection (amount : Nat) :
    exposedExcess false false amount 50=0 ∧
    (0<exposedExcess false true amount 50 ↔ amount>50) ∧
    ¬carefulReport true true false := by
  simp [exposedExcess,carefulReport]; omega

def memberExit (months : Nat) (atOffice parties : Bool) :=
  months≥6 ∧ atOffice ∧ parties
def managerExit (prior parties : Bool) := prior ∧ parties
def exitBalance (fair damages : Nat) := fair-damages
--@ 36124 36128 36129 | 兼任者在禁辞条款下提前书面通知全员时，辞经理可早于退出成员；退出权益公允价值可被违约损害抵销 | 固定至少提前整一月、地址合规，另送公司，书面协议对退出分配沉默，按退出日价值并已选择抵销
theorem rolesAndOffset (months loss : Nat) :
    (managerExit true true ∧ ¬memberExit months true true ↔ months<6) ∧
    (memberExit months true true ∧ exitBalance 120 loss=0 ↔ months≥6 ∧ loss≥120) ∧
    ¬memberExit 6 false true := by
  simp [managerExit,memberExit,exitBalance]; omega


def reservedName (days : Nat) (requested extended : Bool) :=
  days<60 ∨ (requested ∧ extended ∧ days<120)
def nameBar (sameOrDeceptive consent : Bool) := sameOrDeceptive ∧ ¬consent
--@ 36121 36132 36144 | 外州登记可另用合格名称，既存同名主体事先备案书面同意与名称独占延展的书面请求效力不同 | 从0计完整60日区间，备选名后缀合格且另无冲突，既存同名与独占期间分设两案
theorem selectAlternate (grant : Bool) (day : Nat) (h : 60≤day) :
    (reservedName day true grant ↔ grant ∧ day<120) ∧
    ¬nameBar true true ∧ nameBar true false ∧ ¬reservedName 120 true true := by
  cases grant <;> simp [reservedName,nameBar] <;> omega

def assignmentGate (allOthers writtenRoute : Bool) := allOthers ∨ writtenRoute
def inheritedContribution (joined known discoverable : Bool) :=
  joined ∧ ¬(¬known ∧ ¬discoverable)
--@ 36111 36131 36133 36134 | 受让人与仅有受让人权利的扣押债权人不因经济利益移转自动管理，入会受让人对既有出资义务有双重不知例外 | 依有权法院扣押令范围，除外豁免，受让人入会后默认承接第28节义务，不含第35节责任
theorem transferredNotManaged (known visible : Bool) :
    ¬assignmentGate false false ∧ assignmentGate true false ∧
    (inheritedContribution true known visible ↔ known ∨ visible) ∧
    ¬inheritedContribution false true true := by
  cases known <;> cases visible <;> simp [assignmentGate,inheritedContribution]

def oldDissolution (formed consent : Nat) (agreement : Bool) :=
  formed<19970101 ∧ ¬agreement ∧ 90<consent
def estateExercise (estatePurpose overrides : Bool) := estatePurpose ∧ ¬overrides
--@ 36135 36136 | 自然人成员死亡后，遗产代表为清理遗产行权与旧制公司是否解散属不同判断；同意延至91日的影响只在1997年前成立组 | 余员全部续营同意，协议无另行死亡处理，仅变量为书面续营权，无更早事由
theorem survivalOnDeath (formed : Nat) (right : Bool) :
    estateExercise true false ∧
    (oldDissolution formed 91 right ∧ ¬oldDissolution formed 90 right ↔
      formed<19970101 ∧ ¬right) := by
  simp [estateExercise,oldDissolution]

def pendingBankruptcy (age : Nat) (dismissed : Bool) := 120≤age ∧ ¬dismissed
def decreePossible (eligible impracticable : Bool) := eligible ∧ impracticable
--@ 36110 36136 36137 | 旧制未驳回的被动重组程序满120天才达本分支，司法解散可申请与已有裁定分开 | 1996年设立，无续营同意或约定，固定程序无其他破产事件，不推演联邦破产法优先或自动中止
theorem decreeNotPetition (days : Nat) (entered : Bool) :
    (decreePossible true true ∧ ¬((pendingBankruptcy days false ∧ oldDissolution 19960101 95 false) ∨ entered) ↔
      days<120 ∧ ¬entered) := by
  cases entered <;> simp [decreePossible,pendingBankruptcy,oldDissolution]

def secondTier (assets : Nat) := min 35 (assets-70)
def thirdTier (assets : Nat) := min 25 (assets-70-35)
--@ 36166 36126 36139 | 成员贷款与到期分配同具债权属性但清算时不同级，70贷款之后才清35分配，超过105才有余返还25出资 | 无其他请求及相反约定，贷款合法且尚未另作拨备，分配依31或32，忽略同级分摊
theorem rankedMember (assets : Nat) :
    (secondTier assets=35 ∧ thirdTier assets=0 ↔ assets=105) ∧
    (0<thirdTier assets ↔ 105<assets) ∧ secondTier 90=20 := by
  unfold secondTier thirdTier; omega

def foreignDispatch (day : Nat) (lawful foreignText translated agent : Bool) :=
  day≤10 ∧ lawful ∧ (foreignText=true → translated=true) ∧ agent
--@ 36140 36141 36142 36145 | 外州公司经营第10日交件可及时，纯内部法差异不阻登记，外语存在证明须宣誓译件且须任命代理 | 确属开展业务，代理已书面同意，审查通过时视为登记；只合并下列交件与准入门，不推迟报绝不补正
theorem registrationPackage (day : Nat) (translation : Bool) :
    (foreignDispatch day true true translation true ↔ day≤10 ∧ translation) ∧
    ¬foreignDispatch 10 false false false true ∧ ¬foreignDispatch 10 true false false false := by
  simp [foreignDispatch]

def gapResident (replacement day : Nat) := 31≤day ∧ day<replacement
--@ 36154 36143 | 原代理辞任备案后第31日终止，替任迟至第34日出现连续三日无代理窗口 | 仅本州LLC，副本已送达，合格继任代理书面同意且生效前未另指定
theorem agentContinuity (day : Nat) :
    (gapResident 34 day ↔ day=31 ∨ day=32 ∨ day=33) ∧ ¬gapResident 31 day := by
  unfold gapResident; omega

def cancelTax (paid provided noAssets : Bool) := paid ∨ provided ∨ noAssets
def withdrawalTax (paid provided stopped : Bool) := stopped ∧ (paid ∨ provided)
--@ 36104 36147 | 登记注销可陈述无资产，普通撤出不能用无资产替代税费安排 | 已停止州内经营，注销一案另满足14节清算注销事由，所欠税费未另缴付，区分表述门与实体税债
theorem withdrawalDifference (provided empty : Bool) :
    (cancellationBasis true true false 2 ∧ cancelTax false provided empty ∧
      ¬withdrawalTax false provided true ↔ empty ∧ ¬provided) := by
  cases provided <;> cases empty <;> simp [cancellationBasis,cancelTax,withdrawalTax]

def filingDisability (failure defending : Bool) := failure ∧ ¬defending
def secretaryService (unregistered missing refused outstanding : Bool) :=
  (unregistered ∨ missing ∨ refused) ∧ outstanding
--@ 36148 36149 | 可用自身名义应诉不表示未登记期间可维持起诉，已登记但依法勤查仍找不到代理也可能由州务卿受送达 | 经营中外州LLC，现存州内经营债务，不含原已退出者的另一路，不否定合同
theorem defendWhileBarred (registered outstanding : Bool) :
    filingDisability true false ∧ ¬filingDisability true true ∧
    (secretaryService (!registered) true false outstanding ↔ outstanding) ∧
    ¬secretaryService false false false true := by
  simp [filingDisability,secretaryService]

def suitVote (memberUnits managers : Nat) := 2*memberUnits>90 ∨ 2*managers>4
def feePower (benefit improper unreasonable : Bool) :=
  benefit ∧ (improper ∨ unreasonable)
--@ 36120 36149 36150 36152 | 公司名义诉讼的授权可选按未退还出资过半或按经理人数过半，两路均缺也不能仅以欠授权抗辩或重诉 | 经理管理、无利益相反者，无相反书面约定，出资基准90，四经理，第58节只排除该理由
theorem alternativeVote (units managers : Nat) :
    (¬suitVote units managers ↔ units≤45 ∧ managers≤2) ∧
    suitVote 46 0 ∧ suitVote 0 3 := by
  unfold suitVote; omega

def expenseAdvance (undertaking adverse : Bool) := undertaking ∧ ¬adverse
--@ 36151 36170 | 代表诉讼实质有益与动机不当可同触发两种费用裁量，预付抗辩费仍另需偿还承诺 | 仅比较文字前提，非双向必付，章程与协议无限制，未有不诚信裁判，不以支付能力为额外门槛
theorem expensesApart (badPurpose undertake : Bool) :
    (feePower true badPurpose false ∧ ¬expenseAdvance undertake false ↔
      badPurpose ∧ ¬undertake) ∧ ¬expenseAdvance true true := by
  simp [feePower,expenseAdvance]

def separateLLC (yesA yesB : Nat) := 2*yesA>70 ∧ 2*yesB>20
--@ 36153 36156 36120 | 本州LLC与外州专业公司合并应逐组计算未退还出资过半，诉讼授权汇总门槛不能移植 | 默认两组70和20单位，外方另行通过，未用特别书面约定，授权诉讼沿用前例无相反利益
theorem mergerNotSuit (a b : Nat) :
    (separateLLC a b → suitVote (a+b) 0) ∧
    (suitVote (a+b) 0 ∧ ¬separateLLC a b ↔ a+b≥46 ∧ (a≤35 ∨ b≤10)) := by
  unfold separateLLC suitVote; omega

def postMerger (now : Nat) := if 10≤now then 80+40 else 80
--@ 36157 36158 36104 | 已交合并证书并约定第10日生效时，未存续本州LLC注销与债务转入同步，无须默认先清算 | 两笔债分别80和40，无相反约定，未偿债务与担保不因合并消灭
theorem mergerCarry (now : Nat) :
    ((postMerger now=120) ↔ now≥10) ∧ cancellationBasis false false true 4 := by
  simp [postMerger,cancellationBasis]

def agreementShield (acting relianceGood : Bool) := acting ∧ relianceGood
def writtenRelease (certificate written : Bool) := certificate ∨ written
--@ 36110 36159 36170 | 善意依口头经营协议行事的特定保护与证书或书面协议明定限责的形式门有差别 | 固定存在协议及职责，限内部对象，无其他限责来源，不据口头形式推断一切职责修改无效
theorem oralAndWritten (inWriting certificate : Bool) :
    (agreementShield true true ∧ ¬writtenRelease certificate inWriting ↔
      ¬inWriting ∧ ¬certificate) := by
  cases certificate <;> cases inWriting <;> simp [agreementShield,writtenRelease]

def trusteePlan (votes : Nat) (confirmed closed : Bool) :=
  confirmed ∧ ¬closed ∧ 2*votes>5
--@ 36160 | 联邦法重整计划经法院确认且五名受托人在任，三名足以按令实施，终局结案并解除任职后不再适用 | 无其他授权，计划范围内行为，按多数路径不须成员再表决
theorem reorganizationEnds (votes : Nat) :
    (trusteePlan votes true false ↔ votes≥3) ∧ ¬trusteePlan 5 true true := by
  simp [trusteePlan]; omega

def insuredPractice (specified attested : Bool) (business member target : Nat) :=
  specified ∧ attested ∧ business≥target ∧ member≥target
--@ 36155 36161 | 专业LLC指明服务并附监管合规证明后，保额还须按主管机构规则覆盖公司及成员 | 单人实例，假定有效规则同额覆盖且风险齐备，不把法条当统一保额表
theorem professionalCoverage (firm individual amount : Nat) :
    (insuredPractice true true firm individual amount ↔ amount≤min firm individual) ∧
    ¬insuredPractice true false amount amount amount := by
  simp [insuredPractice]; omega

def deedReliance (manager land good : Bool) := (manager ∨ land) ∧ good
def certifiedAuthority (manager filer good : Bool) := (manager ∨ filer) ∧ good
--@ 36162 36163 | 仅列一般州备案权者能证明未列名人的权限，却不因此成为第66节列明的不动产签字人，善意信赖为共同前提 | 同一国内LLC登记材料，表列经理可走两门，固定可登记的地产文书，不排其他代理理论
theorem listedButDifferent (good manager : Bool) :
    (certifiedAuthority manager true good ∧ ¬deedReliance manager false good ↔
      good ∧ ¬manager) ∧ deedReliance true false true := by
  cases good <;> cases manager <;> simp [deedReliance,certifiedAuthority]

def goodStanding (appears cancelFiled : Bool) (paid : Nat) :=
  appears ∧ ¬cancelFiled ∧ 500+500≤paid
--@ 36164 36102 36107 | 设立与一次年报费合计1000已付仍不足以抵消注销备案，即使注销另定日尚未生效 | 假定账面显示存在，无别项费用，按备案文字判断良好状态，不推断丧失诉权
theorem filedBeforeExpiry (paid : Nat) :
    (goodStanding true false paid ↔ paid≥1000) ∧
    ¬goodStanding true true paid ∧ ¬(3≤(5:Nat) ∧ 7≤5) := by
  simp [goodStanding]

def convertLLC (mergerRules mergerApproval assetApprovalDone bothPapers : Bool) :=
  (if mergerRules then mergerApproval=true else assetApprovalDone=true) ∧ bothPapers
--@ 36165 36153 | 合伙转本州LLC须双证，已有合并审批规则时出售全资产表决不能替代，59节可并入的外州公司不由69节列举 | 治理程序同时覆盖转换及经营协议，申请前批准，不排其他转换途径
theorem conversionFallback (hasProcedure docs : Bool) :
    (convertLLC hasProcedure false true docs ↔ ¬hasProcedure ∧ docs) ∧
    ¬convertLLC true true false false := by
  cases hasProcedure <;> simp [convertLLC]

def adminGrounds (foreignLLC inactive interest : Bool) (consecutive : Nat) :=
  consecutive≥2 ∨ ((foreignLLC ∨ inactive) ∧ interest)
def restore (resolved accurate nameOK : Bool) := resolved ∧ accurate ∧ nameOK
--@ 36167 36169 36168 36121 | 公益理由未附不活跃事实时本外州启动门不同，两年连续缺报会消去差异，恢复仍须名称合格 | 已分别满足州务卿判断，比较可启动与恢复法定条件，不代替通知及90日补救程序
theorem adminAsymmetry (years : Nat) (inactive interest : Bool) :
    (adminGrounds true inactive interest years ∧ ¬adminGrounds false inactive interest years ↔
      years≤1 ∧ interest ∧ ¬inactive) ∧
    ¬restore true true false ∧ restore true true true := by
  cases inactive <;> cases interest <;> simp [adminGrounds,restore] <;> omega


-- Chapter 157B. Corporate naming and operating under a name are
-- distinguished. The narrowed reading is an explicit hypothesis.
def housingName (subject otherRules word : Bool) :=
  subject=true → otherRules=true ∧ word=true
def wordPenalty (trade bank chapter157 word close : Bool) (days : Nat) :=
  if trade && !bank && !chapter157 && (word || close) then 100*days else 0
def limitedPenalty (withinB trade bank chapter157 word close : Bool) (days : Nat) :=
  if withinB then 0 else wordPenalty trade bank chapter157 word close days
--@ 36446 36448 36451 36452 | 依本章新设的非银行非157住房合作社，以法定全称在州内营业，合规名称与字面第8节零罚额仅在零营业日可同时满足 | 其他命名条件齐备，营业名即全称，完整营业日，固定属于corporation，罚额为文本暴露不等于法院判令
theorem compulsoryName (word near : Bool) (days : Nat) :
    (housingName true true word ∧ wordPenalty true false false word near days=0 ↔
      word=true ∧ days=0) ∧
    (housingName true true word → wordPenalty true false false word near days=100*days) := by
  cases word <;> cases near <;> simp [housingName,wordPenalty] <;> omega

--@ 36441 36446 36451 36452 | 按本章住房目的限缩第8节以排除本章合作社时，合规全称同日零罚，章外主体、已有例外或未营业均不受两读法切换影响 | 限缩仅为待检解释，不宣称法定新增豁免，固定确有该词，排除营业名不同情形
theorem scopeRepair (withinB trade bank c157 : Bool) (days : Nat) :
    (limitedPenalty withinB trade bank c157 true false days =
      wordPenalty trade bank c157 true false days ↔
      ¬withinB ∨ ¬trade ∨ bank ∨ c157 ∨ days=0) ∧
    housingName true true true ∧ limitedPenalty true true false false true false 1=0 ∧
    wordPenalty true true false true false 1=0 := by
  cases withinB <;> cases trade <;> cases bank <;> cases c157 <;>
    simp [limitedPenalty,housingName,wordPenalty] <;> omega

def forProfitAmountCap (employee bank agriculture proper : Bool) (days : Nat) :=
  if employee || bank || agriculture || proper then 0 else 10*days
def workerName (elected word shorter : Bool) := elected ∧ (word ∨ shorter)
--@ 36434 36436 36428 36452 | 已选择员工合作制的第156D章公司许可用词，157第8节有员工例外；若营业名含带连字符变体且落入157B近似词则出现另一字面罚额 | 固定章程已依法选择，营利营业，非157组织，co-operative视为获准词的拼写变体是假设，分别测两章不相加
theorem separateExemptions (close : Bool) :
    workerName true true false ∧ forProfitAmountCap true false false false 1=0 ∧
    (wordPenalty true false false false close 1=100 ↔ close=true) ∧
    forProfitAmountCap false false false false 1=10 := by
  cases close <;> simp [workerName,forProfitAmountCap,wordPenalty]

def newHousing (residents : Nat) (transfer dividend value : Bool) :=
  3≤residents ∧ transfer ∧ dividend ∧ value
def tradingCoop (residents : Nat) (named : Bool) := 7≤residents ∧ named
--@ 36450 36421 36423 | 住房组织最低三名居民与普通农业商业或直接收费采购最低七名形成三至六人区间 | 各自目的、相应名称、面额等条件分案齐备，三项章程字段表示已说明而非限制必须为真
theorem organizers (n : Nat) :
    (newHousing n true true true ∧ ¬tradingCoop n true ↔ 3≤n ∧ n≤6) ∧
    ¬newHousing 7 true true false := by
  simp [newHousing,tradingCoop]; omega

def eligibleDividend (authorized noncumulative reserve : Bool) (pct : Nat) :=
  authorized ∧ noncumulative ∧ reserve ∧ pct≤10
def allocateVote (stockholders onlyBoard : Bool) :=
  stockholders ∧ ¬onlyBoard
--@ 36442 36443 36450 36453 | 股东采用章程细则处理净节余时，董事会先置充足准备金，股息仍受非累积10%与章程授权限制 | 仅按第6与11节股息路径，第10节h指向12节的疑点不作自动补正，董事会自行修细则不能替代股东
theorem housingReturns (rate : Nat) (setAside : Bool) :
    (eligibleDividend true true setAside rate ↔ setAside ∧ rate≤10) ∧
    ¬eligibleDividend true false true 9 ∧ ¬eligibleDividend false true true 9 ∧
    ¬allocateVote false true := by
  simp [eligibleDividend,allocateVote]

def terminateLeases (votes stricter : Nat) := 80≤votes ∧ stricter≤votes
def unitMajority (yes : Nat) := 2*yes>5
--@ 36442 36444 36448 | 一户一票下普通多数和终止全部产权租约需承租人持至少80%股份会反向分离，章程可再提高股份门 | 五户各一持有表决股的承租股东，股份40、40、8、7、5，普通事项全投且按简单多数，前二与后三分别同意
theorem tenantMajorities (higher : Nat) :
    ¬unitMajority 2 ∧ (terminateLeases (40+40) higher ↔ higher≤80) ∧
    unitMajority 3 ∧ ¬terminateLeases (8+7+5) higher := by
  unfold unitMajority terminateLeases; omega

def proprietaryPledge (state bank insurance lease shares : Bool) :=
  state ∧ (bank ∨ insurance) ∧ lease ∧ shares
--@ 36445 36448 | 本州保险监管的金融机构也可用产权租约与对应股份组合担保，单有占用合同不足 | 房屋归合作社、承租人持股，按房地产抵押贷款同一限制，未断定具体可贷
theorem dualPledge (shares : Bool) :
    (proprietaryPledge true false true true shares ↔ shares=true) ∧
    ¬proprietaryPledge false true false true true ∧ ¬proprietaryPledge true true false false true := by
  simp [proprietaryPledge]

def ownLimit (value total : Nat) := 10*value≤total
def sixHousingEqual (held : Nat) := held=200
def housingVotes (unitRule : Bool) (units : Nat) := if unitRule then units else 1
--@ 36424 36449 36442 | 六单元住宅合作社等股结构可越一般十分之一限制，若第157B章明定按户计与每成员一票冲突，以本章为先 | 两个设定分开，前例适用157第4节六户六人1200等股，后例一成员两户且已有效采用户票，限实际冲突
theorem housingPriority (held : Nat) :
    (sixHousingEqual held → ¬ownLimit held 1200) ∧
    housingVotes true 2=2 ∧ housingVotes false 2=1 := by
  simp [sixHousingEqual,ownLimit,housingVotes]; omega

def generalTrade (share : Nat) := share≤1000
def directPurchase (price goods charge cost : Nat) := price=goods ∧ charge=cost
--@ 36410 36420 36421 36423 36424 | 第一节一般合作贸易个人面值千元与第三及三B节十分之一的上限在总面值一万处相等，三B不得把运营成本摊入售价 | 分别比较不同设立路径，不判跨路径兼属，非住房，直接收费按股东比例归集，成本正
theorem parAndPricing (cap share cost : Nat) (h : cost>0) :
    (ownLimit share 10000 ↔ generalTrade share) ∧
    (ownLimit 1001 cap ↔ cap≥10010) ∧
    directPurchase 50 50 cost cost ∧ ¬directPurchase (50+cost) 50 0 cost := by
  unfold ownLimit generalTrade directPurchase; omega

def reserveGate (previous base profit appropriated : Nat) :=
  10*previous≥3*base ∨ 10*appropriated≥profit
--@ 36420 36426 | 一般贸易按已发在外资本与第3节按实缴资本的30%准备金门，在实缴较低时可能仅后者已足 | 比较已发1000实缴800，拟不另提而净利为正，既有准备金上界按条文，不判不缴足发行是否合法
theorem reserveBase (fund : Nat) :
    (reserveGate fund 800 100 0 ∧ ¬reserveGate fund 1000 100 0 ↔
      240≤fund ∧ fund<300) ∧ reserveGate fund 1000 100 10 := by
  unfold reserveGate; omega

def cooperativeAcceptance (yes : Nat) (sworn approved : Bool) :=
  2*yes>21 ∧ sworn ∧ approved
def cooperativeFee (c3 c3A c3B : Bool) := c3 ∨ c3A ∨ c3B
--@ 36427 36429 | 既有合格组织接受3至7节须过半并经证明与认可，初始设立缴费条款列3、3A、3B，未直接列接受证明 | 全体21位股东开会一人一票，另有第7节自己的年度定额收费，不推论免费或费率相同
theorem acceptanceNotFormation (yes : Nat) :
    (cooperativeAcceptance yes true true ↔ 11≤yes) ∧
    ¬cooperativeAcceptance 21 false true ∧ ¬cooperativeFee false false false ∧
    cooperativeFee false false true := by
  simp [cooperativeAcceptance,cooperativeFee]; omega

def eligibleFarm (producer qualifiedLandlord : Bool) := producer ∨ qualifiedLandlord
def handleFarm (memberRole storage : Bool) := memberRole ∨ storage
def agTax (sectionTen foreignSimilarNoStock : Bool) := sectionTen ∨ foreignSimilarNoStock
--@ 36411 36412 36415 36419 | 无股本互益农社中以收成抵租的地主可具资格，未入会前非会员货物仅仓储例外，类似外州无股本组织也进第18节税类 | 限第10节互益非本社营利、章程列产品，第63章不征不排第59章
theorem landlordNotMember (storeOnly : Bool) :
    eligibleFarm false true ∧ (handleFarm false storeOnly ↔ storeOnly=true) ∧
    agTax true false ∧ agTax false true ∧ ¬agTax false false := by
  simp [eligibleFarm,handleFarm,agTax]

def plannedBoard (months outside : Nat) (ratified : Bool) :=
  months≤6 ∧ ratified ∧ 5*outside≤14
--@ 36413 36414 | 筹备预选的14人董事会须在六个月内首次会议追认，即便追认也不能设三名非会员咨询董事 | 依细则选任，非会员全为咨询董事，按全体计五分之一
theorem advisoryLimit (month count : Nat) :
    (plannedBoard month count true ↔ month≤6 ∧ count≤2) ∧
    ¬plannedBoard 6 3 true ∧ ¬plannedBoard 6 2 false := by
  simp [plannedBoard]; omega

def postalAmend (returned yes : Nat) := 5*returned≥3*100 ∧ 4*yes≥3*returned
def inPersonAmend (participating yes : Nat) := 4*yes≥3*participating
--@ 36414 36416 | 无股本农社百名成员改章邮投，赞成45固定仅返票60合格，第61张反对或59张返票皆不足 | 有邮投细则，一人一票，返票皆有效，亲临会议例另假定合法召集与法定人数
theorem moreCanFail (r : Nat) :
    (postalAmend r 45 ↔ r=60) ∧ inPersonAmend 59 45 ∧
    ¬postalAmend 59 45 ∧ ¬postalAmend 61 45 := by
  unfold postalAmend inPersonAmend; omega

def marketRelief (years : Nat) (breach threat : Bool) :=
  years≤10 ∧ (breach ∨ threat)
--@ 36417 36418 | 十年独家经销合同未违约仅有威胁已可进入禁令裁量，约定金额损害仍以违约为门 | 限明确排他销售交付，超过十年不由本条授权，未推合同当然无效
theorem injunctionBeforePayment (years : Nat) :
    (marketRelief years false true ∧ ¬marketRelief years false false ↔ years≤10) ∧
    ¬marketRelief 11 true true := by
  simp [marketRelief]

def workerMembership (fullTime partTime : Bool) (issued : Nat) :=
  (fullTime ∨ partTime) ∧ issued=1
def accounted (a b reserve : Nat) := a+b+reserve=180
--@ 36437 36439 36431 | 合格兼职与全职成员各持一会员股各一票，按工作量一比二分配90，账面180含共同储备则其余额受约束 | 内部资本账户合作社，两人原账户各20，工作量按章程计，分配全记账，期末调整后无其他变化
theorem votingNotWork (first second reserve : Nat)
    (pay : first+second=90) (ratio : second=2*first) :
    workerMembership true false 1 ∧ workerMembership false true 1 ∧
    first=30 ∧ second=60 ∧ (accounted (20+first) (20+second) reserve ↔ reserve=50) := by
  simp [workerMembership,accounted]; omega

def shareRecall (terminated triggersLiability : Bool) :=
  terminated ∧ ¬triggersLiability
def ordinaryAmendWorker (memberVote adverse affectedVote : Bool) :=
  memberVote ∧ (adverse=true → affectedVote=true)
--@ 36438 36440 | 细则须规定终止时召回赎回但触发第61节责任时不得赎回，会员批准不能替代不利改章的受影响群体表决 | 固定属于旧文所引责任及不利变动，实务转引按会期法另核，股东通常无票不消除特定例外
theorem amendmentAndRecall (affected : Bool) :
    (ordinaryAmendWorker true true affected ↔ affected=true) ∧
    ordinaryAmendWorker true false false ∧ ¬shareRecall true true ∧ shareRecall true false := by
  simp [ordinaryAmendWorker,shareRecall]

def workerCombinationBar (elected revoked otherEmployee : Bool) :=
  elected ∧ ¬revoked ∧ ¬otherEmployee
--@ 36434 36432 | 已有效选择的员工合作社不得在未撤销前与非员工合作公司合并，即使一般公司法认可 | 撤销另须改章处理会员股和账户，排除特别禁止不等于交易生效
theorem mergerWhileElected (other : Bool) :
    (workerCombinationBar true false other ↔ ¬other) ∧ ¬workerCombinationBar true true false := by
  simp [workerCombinationBar]


-- Chapter 158. All examples are conditional on chapter coverage.
def inChapter (named excluded franchise special : Bool) :=
  (named ∨ (¬excluded ∧ franchise)) ∧ ¬special
def steam (n capital : Nat) := n≥10 ∧ 1000≤capital ∧ capital≤500000
def residualCompany (n capital : Nat) := n≥3 ∧ 1000≤capital ∧ capital≤1000000
--@ 36454 36476 36487 | 具其他适格公共道路特许权时，普通残余事业与蒸汽供能组的组织门在人数及资本两轴分离 | 无特别法不一致，残余例为未列排除且非燃气电力公司，特殊例另假设本章适用
theorem capitalAxes (n cap : Nat) :
    inChapter false false true false ∧ ¬inChapter false true true false ∧
    (residualCompany n cap ∧ ¬steam n cap ↔
      n≥3 ∧ 1000≤cap ∧ cap≤1000000 ∧ (n<10 ∨ cap>500000)) := by
  simp [inChapter,residualCompany,steam]; omega

def incorporationPacket (town parWritten endorsed paidFee : Bool) (directors : Nat) :=
  town ∧ parWritten ∧ 5<2*directors ∧ endorsed ∧ paidFee
--@ 36465 36498 36507 36491 | 设立书面协议须载麻州城镇与面额，另有证书、五名董事过半签誓及年度核定组织费，无费不能走领证证明路径 | 协议其他字段及签名齐，首次会议登记在卷，主席、财务主管已签誓，州务卿核准，测第9节领证不倒推无证绝无主体
theorem originalPacket (votes : Nat) (fee : Bool) :
    (incorporationPacket true true true fee votes ↔ votes≥3 ∧ fee) ∧
    ¬incorporationPacket false true true true 5 ∧ ¬incorporationPacket true false true true 5 := by
  cases fee <;> simp [incorporationPacket] <;> omega

def firstCall (days : Nat) (everyone paper noticeRecord : Bool) :=
  (everyone ∧ paper) ∨ (7≤days ∧ noticeRecord)
def clerkRecord (temporary permanent : Bool) := temporary ∧ permanent
--@ 36504 35952 36506 35953 36466 | 首会仅提前六日且无全体书面豁免不够，通知豁免不免临时书记员及正式书记员的记录职责 | 按158对156第8、9节的明示转引，签名、日期地点和送达方式合规，临时记录至正式书记员宣誓含该选任
theorem waivingNotRecord (d : Nat) :
    (firstCall d false true true ↔ 7≤d) ∧ firstCall 6 true true false ∧
    ¬firstCall 6 true false true ∧ ¬clerkRecord false true := by
  simp [firstCall,clerkRecord]

def subscriberElection (subscribed first paid : Bool) :=
  subscribed ∧ first ∧ paid
def initialOperational (org paid filed : Bool) := org ∧ paid ∧ filed
--@ 36505 36507 36479 | 认购人可于首会选股并按催缴付款，领组织证书之后仍有实缴及备案两项开业前置 | 无另约，固定在可取份额内，不解释第7节比例语义，不以单一股东付款代全额
theorem formedNotOpen (paid filed : Bool) :
    subscriberElection true true true ∧
    (¬initialOperational true paid filed ↔ ¬paid ∨ ¬filed) := by
  cases paid <;> cases filed <;> simp [subscriberElection,initialOperational]

def changeBusiness (yes signatures : Nat) (lawful : Bool) :=
  yes=25 ∧ 5<2*signatures ∧ lawful
def needMeeting (convey mortgage : Bool) (leaseMonths : Nat) :=
  convey ∨ mortgage ∨ leaseMonths>12
--@ 36455 36456 | 不动产租赁恰一年与十三个月股东授权要求不同，变更事业则须全体股东且不得转入非法事业 | 25股东5董事，主席财务主管均已签，排除164特别例外，经营变更含签誓门不含后续备案
theorem lawfulChange (yes sig : Nat) :
    (changeBusiness yes sig true ↔ yes=25 ∧ sig≥3) ∧
    ¬changeBusiness 25 5 false ∧ ¬needMeeting false false 12 ∧ needMeeting false false 13 := by
  simp [changeBusiness,needMeeting]; omega

def roadAuthorization (written necessary : Bool) := written ∧ necessary
def roadReimbursement (liable notice : Bool) (award costA costB : Nat) :=
  if liable && notice then award+costA+costB else 0
def canControl (pipes impact : Bool) := pipes ∧ impact
--@ 36457 36458 36459 36476 | 书面同意铺蒸汽管不阻损害请求与地方管制，镇胜向公司追偿时加双方应税诉费但须公司负担且获合理应诉通知 | 已有道路缺陷造成伤害、镇被判给付，管线已埋且影响安全，仅测本条追偿，金额非命令
theorem roadConsent (a b : Nat) :
    roadAuthorization true true ∧ canControl true true ∧
    roadReimbursement true true 500 a b=500+a+b ∧
    roadReimbursement true false 500 a b=0 := by
  simp [roadAuthorization,canControl,roadReimbursement]

def fishOutlet (permit buy file : Nat) (certified inspected : Bool) :=
  permit<buy ∧ permit≤file ∧ file≤permit+30 ∧ certified ∧ inspected
--@ 36460 36489 | 鲱鱼通道项目书面许可须先于购地，许可后30日内交书记认证副本，交件前另经查验 | 不涉同日先后例，手续其余完备，未先行其他工程
theorem fishPermissions (buy filed : Nat) :
    (fishOutlet 3 buy filed true true ↔ buy≥4 ∧ 3≤filed ∧ filed≤33) ∧
    ¬fishOutlet 3 2 10 true true ∧ ¬fishOutlet 3 5 20 true false := by
  simp [fishOutlet]; omega

def guarantyInterest (months : Nat) := months>6
def annualReturn (deposit collateralListed : Bool) := deposit ∧ collateralListed
--@ 36461 36484 | 预收保证金持有超过六个月才进年度计息抵费规则，年报列报担保品价值不可只报现金 | 属本章有道路特许的有线通信公司，跨过六个月且有实物担保时报送，利率由机构定，罚款另计
theorem annualGuarantee (months : Nat) :
    (guarantyInterest months ∧ ¬annualReturn true false ↔ months≥7) ∧
    ¬guarantyInterest 6 ∧ guarantyInterest 7 := by
  simp [guarantyInterest,annualReturn]; omega

def boxEnd (arrearsMonths noticeDays : Nat) (paidToNotice : Bool) :=
  12≤arrearsMonths ∧ 60≤noticeDays ∧ ¬paidToNotice
def boxOpen (officer outsideNotary : Bool) := officer ∧ outsideNotary
--@ 36462 | 拖欠一年后有效通知满60日仍欠至通知日租金则失去使用权，银行职员在场也不能替代非通常受雇公证人 | 合格出租银行、通知依法邮寄，开箱在届满之后，未论后续处置
theorem accessBeforeOpening (days : Nat) :
    (boxEnd 12 days false ∧ ¬boxOpen true false ↔ days≥60) ∧
    ¬boxEnd 11 90 false ∧ ¬boxEnd 12 60 true := by
  simp [boxEnd,boxOpen]

def boardSetup (directors : Nat) (insider voted : Bool) :=
  3≤directors ∧ insider ∧ voted
def holdover (elected qualified : Bool) := ¬(elected ∧ qualified)
--@ 36463 36464 | 至少三董事且董事自选其中一人为主席，年度选出继任董事尚未具资格时原任续职 | 固定董事年度届满，无辞职罢免，临时补缺从细则
theorem presidentAndSuccessor (n : Nat) (q : Bool) :
    (boardSetup n true true ∧ holdover true q ↔ 3≤n ∧ ¬q) ∧
    ¬boardSetup 4 false true := by
  simp [boardSetup,holdover]

def originalStockCertificate (sealed treasurer assistant designated : Bool) :=
  sealed ∧ (treasurer ∨ assistant) ∧ designated
def replacementAvailable (lost reasonable : Bool) := lost ∧ reasonable
--@ 36467 36468 | 原证可由助理财务主管与指定高管联签盖印，遗失补证由董事定合理条件 | 固定细则另指定签字人，补证可行不等于必须无条件签发
theorem replacementConditions (reasonable : Bool) :
    (originalStockCertificate true false true true ∧ replacementAvailable true reasonable ↔ reasonable=true) ∧
    ¬originalStockCertificate true false true false := by
  simp [originalStockCertificate,replacementAvailable]

def charterCapital (firstFixed clerkRecorded : Bool) (after : Nat) :=
  firstFixed ∧ clerkRecorded ∧ after≤5000
--@ 36469 36470 | 特许公司首会定股并由书记记载后，专会增资不得突破特许上限 | 无另定，原资本3000、特许上限5000，股数同步调整
theorem finiteIncrease (more : Nat) :
    (charterCapital true true (3000+more) ↔ more≤2000) ∧
    ¬charterCapital true false 4000 := by
  simp [charterCapital]; omega

def specialCap (s : Nat) := 5*s≤2*(900+s)
def workerCap (w : Nat) := 5*w≤2*(900+w)
--@ 36471 36472 | 普通实缴900且三种股票全额实缴时，特别股与雇员股分别最多600，两者均达线可超过合并资本的五分之二 | 仅两条各自分母，不断言可同时发行，特别股赞成达四分之三且半年度数不逾4%，雇员股每股10
theorem separateDenominators (s w : Nat) :
    (specialCap s ∧ workerCap w ↔ s≤600 ∧ w≤600) ∧
    specialCap 600 ∧ workerCap 600 ∧ 5*(600+600)>2*(900+600+600) := by
  unfold specialCap workerCap; omega

def workerPayment (months dividend : Nat) :=
  months≥10 ∧ dividend*50=10*5
def validDestination (employee company : Bool) := employee ∨ company
--@ 36472 36473 36474 | 雇员股每月实缴一元需十期才全额，普通面额50派5时按比例应派1，离职不能转给普通外人 | 单股持续支付到股息资格日，固定已有股息，分期为选择，转回公司仍属例外
theorem paidWorker (months div : Nat) :
    (workerPayment months div ↔ months≥10 ∧ div=1) ∧
    ¬validDestination false false ∧ validDestination false true := by
  simp [workerPayment,validDestination]; omega

def auctionChecks (prior newAmount days weeks : Nat) :=
  prior+newAmount≤100 ∧ 30≤days ∧ 3≤weeks
--@ 36475 36477 36478 | 累计催缴不得超面值，逾期满30日仍须连续三周公告才能走拍卖路径 | 已缴80面值100，排除164和166特别定价，依法召集与县报公告齐，检查时长不推公告必可提前
theorem assessmentSale (due days weeks : Nat) :
    (auctionChecks 80 due days weeks ↔ due≤20 ∧ 30≤days ∧ 3≤weeks) ∧
    ¬auctionChecks 80 21 35 4 ∧ ¬auctionChecks 80 20 35 2 := by
  unfold auctionChecks; omega

def propertyValue (fair endorsed : Bool) (amount : Nat) :=
  if fair && endorsed then amount else 0
--@ 36479 36480 | 开业资本1000中现金700，实物须公允且附认可证明，估值300才补足 | 适格签誓、明细及资本证明备案齐，未将公允认定交由程序
theorem propertyContribution (value : Nat) :
    (initialOperational true (decide (700+propertyValue true true value≥1000)) true ↔ value≥300) ∧
    ¬initialOperational true (decide (700+propertyValue true false 300≥1000)) true := by
  simp [propertyValue,initialOperational]; omega

def quorumProxy (written : Bool) (age units : Nat) :=
  100<2*(42+(if written=true ∧ age≤6 then units else 0))
--@ 36481 36482 | 默认按权益过半，现场42单位另9单位委托时，五个月前书面委托达线而七个月前不足 | 总权益100，日期签署均在同一时点，模型以六个月内含端点为约定，见证避开端点，细则未另定
theorem proxyWindow (units : Nat) :
    (quorumProxy true 5 units ↔ 9≤units) ∧ ¬quorumProxy true 7 9 ∧
    ¬quorumProxy false 5 9 := by
  simp [quorumProxy]; omega

def confirmDefect (requested : Nat) (vote endorsed filed : Bool) :=
  5<2*requested ∧ vote ∧ endorsed ∧ filed
--@ 36483 36491 | 组织后手续瑕疵经治安法官召特别会路径，五名现任董事三人书面要求且确认投票和核准备案均齐才取得本条补正效果 | 不属初设资格争议，书记员宣誓证明完备，行政主管依年度费项核定，不推断无备案即实体无效
theorem correctiveFiling (count : Nat) :
    (confirmDefect count true true true ↔ count≥3) ∧ ¬confirmDefect 5 true true false := by
  simp [confirmDefect]; omega

def annualWindow (file : Nat) :=
  (file≤30 ∨ (70≤file ∧ file≤70+30)) ∧ file≤92
def dissolutionHearing (years : Nat) (petition notice hearing : Bool) :=
  years≥2 ∧ petition ∧ notice ∧ hearing
--@ 36484 36485 36490 | 终会延至第70日时30日申报窗受三月上限挤压，漏报两期另可申请解散，单次漏报公司与高管各一笔二百 | 固定三个月折合92日，只测散会后，未将迟报等同彻底漏报，须通知听审且裁量，管理层一笔共同责任
theorem shortenedReturn (day : Nat) (h : day≥70) :
    (annualWindow day ↔ day≤92) ∧ dissolutionHearing 2 true true true ∧
    ¬dissolutionHearing 1 true true true ∧ ¬dissolutionHearing 2 true false true ∧
    (200:Nat)+200=400 := by
  simp [annualWindow,dissolutionHearing]; omega

def capitalFee (late : Bool) (ordinary added : Nat) :=
  ordinary + if late then added else 0
--@ 36486 36489 36491 | 最后一期实缴后超过30日的增资证明若获准补交，迟交审查额与普通备案费并存 | 依年度核定额为输入，假定另有必要部门送件合规，不断言补报消灭先前责任
theorem lateFee (day ordinary extra : Nat) :
    (capitalFee (decide (day>30)) ordinary extra=ordinary ↔ day≤30 ∨ extra=0) := by
  by_cases h : day>30
  · simp [capitalFee,h]; omega
  · simp [capitalFee,h]; omega

def truthException (falseStatement known signed : Bool) := falseStatement ∧ known ∧ signed
def enforcement (judgment returned noPayment noProperty : Bool) (days : Nat) :=
  judgment ∧ returned ∧ noPayment ∧ noProperty ∧ days≥30
--@ 36489 36492 36494 | 已备案审核仍可举证签字人明知虚假，债务追索另需对公司判决、催执行满30天未清偿未展示足值财产并执行不获 | 此处仅第五类高管责任，无其他例外，执行催告不同于工资请求
theorem falseCertificate (days : Nat) (knew : Bool) :
    (truthException true knew true ∧ enforcement true true true true days ↔ knew ∧ days≥30) ∧
    ¬enforcement true true true false 31 := by
  simp [truthException,enforcement]

def wageGround (months : Nat) (refused : Bool) := months≤6 ∧ refused
--@ 36493 36494 36497 | 工人工资近六个月的实体责任与先诉公司执行门分离，五个月内服务且拒付仍不能跳过执行回证 | 固定一般股东，工资催告与执行催告均有，按起诉时股东范围作全体债权人衡平诉讼，无其他债因
theorem operativeRecovery (days : Nat) (returned : Bool) :
    (wageGround 5 true ∧ enforcement true returned true true days ↔ returned ∧ 30≤days) ∧
    ¬wageGround 7 true ∧ ¬enforcement true false true true 50 := by
  simp [wageGround,enforcement]

def listDamages (refusal deliberateFalse : Bool) (harm : Nat) :=
  if refusal || deliberateFalse then 2*harm else 0
--@ 36495 36496 | 判决执行不获后合理请求起诉时的股东高管名单，无理拒绝或故意作假均为所致损失两倍，两者并存不按四倍 | 固定保管记录的职员，应提供认证名单，损害因果与金额为输入
theorem certifiedRoster (loss : Nat) :
    listDamages true true loss=listDamages false true loss ∧
    (listDamages true false loss>loss ↔ 0<loss) := by
  simp [listDamages]; omega

def equityShares (one two : Nat) := 2*one=two ∧ one≤100 ∧ two≤200
--@ 36497 36499 36500 | 衡平分摊按起诉时100比200持股且各有面值上限，一人诉中死亡不扩大其遗产承担额 | 两人均属有责被告，按整元精确分摊，遗产足额，未处理不可整分或增补
theorem estateMaximum (a b : Nat) (h : equityShares a b) :
    a+b≤300 ∧ (a+b=300 ↔ a=100 ∧ b=200) := by
  unfold equityShares at h; omega

def dismissal (order reasonableNotice : Bool) := order ∧ reasonableNotice
def missingParty (notified ignored : Bool) := notified ∧ ignored
def defendPetition (aim petition : Bool) := aim ∧ petition
--@ 36501 36502 36503 | 原公司诉中为追及高管而准其申请抗辩，与后续衡平诉缺列被告及原告自撤门相互独立 | 初诉干预属法院裁量，后诉已告知遗漏仍须无理忽略才突破不终止保护，撤诉须命令和法院认可通知
theorem proceduralSeparation (neglect : Bool) :
    (defendPetition true true ∧ ¬dismissal false true ∧ ¬missingParty true neglect ↔ ¬neglect) ∧
    ¬missingParty false true ∧ ¬defendPetition true false := by
  simp [defendPetition,dismissal,missingParty]


def transmitDPH (formation amendment licensed : Bool) :=
  (formation ∨ amendment) ∧ licensed
def residualScope (listed explicitReferral : Bool) := ¬listed ∨ explicitReferral
--@ 35843 35865 | 虽第156D章通常排除，审批经营须卫生部门许可的护理机构章程或新增该权限的修章仍触发向卫生部门送副本 | 非保险企业，审批已完成，另无特别冲突，送件不代表授照
theorem expressInclusion (licensed : Bool) :
    ¬residualScope true false ∧
    (residualScope true true ∧ transmitDPH false true licensed ↔ licensed=true) ∧
    transmitDPH true false true ∧ ¬transmitDPH false false true := by
  simp [transmitDPH,residualScope]

def reservedAmendment (byGeneral : Bool) (charterDay : Nat) :=
  byGeneral ∨ charterDay≥18310311
--@ 35866 36447 | 适用155章的一般法设立公司与157B住房合作社均保留后续变更公司权利义务可能性，旧特许另受时间门限 | 两类独立条文，未将155章整体套给住房合作社，旧请求受保护条款另判
theorem continuingLegislation (d : Nat) :
    reservedAmendment true d ∧
    (reservedAmendment false d ↔ d≥18310311) ∧ ¬reservedAmendment false 18310310 := by
  simp [reservedAmendment]

def depositsException (duration due : Nat) (obligation proceeds : Bool) :=
  duration≤60 ∧ ((obligation ∧ due≤duration) ∨ proceeds)
--@ 35867 | 公共服务公司短期存款仅期限不够，偿债例须期内到期，售证券所得另有短期路径 | 1924年末后且非文中受监管承运人，非列明存款机构
theorem maturity (duration due : Nat) :
    (depositsException duration due false true ∧
      ¬depositsException duration due true false ↔ duration≤60 ∧ duration<due) ∧
    ¬depositsException 61 30 true true := by
  simp [depositsException]; omega

def issuePledge (arrears properInstrument : Bool) := ¬arrears ∧ properInstrument
--@ 35869 35870 | 有逾期欠款阻过户，结清后为担保过户且文书足述债务才能由此主张质权人新证，投票仍属出质人 | 仅过户及证书两步，证面担保标记与人名齐，非一般所有权转让
theorem collateralRegistration (debt overdue : Bool) :
    (issuePledge false debt ∧ ¬issuePledge overdue debt ↔ debt ∧ overdue) := by
  cases debt <;> cases overdue <;> simp [issuePledge]

def publishing (years boston county : Nat) := years≥2 ∧ boston≥3 ∧ county≥3
def falsePublish (knowing material : Bool) := knowing ∧ material
--@ 35871 35872 35873 | 五年披露点满两年未领股息须在两地连续刊三次，次数齐不排明知重大虚假，两地法定报告均在麻刊发时可分别比对 | 两份不同法源报告，行为人明知，未认定数罪或重复处罚，假定本州要求的股息清单作为报告
theorem publishAndTruth (n : Nat) (material : Bool) :
    (publishing 2 3 n ∧ falsePublish true material ↔ n≥3 ∧ material) ∧
    ¬publishing 1 3 3 ∧ ¬falsePublish false true := by
  simp [publishing,falsePublish]

def dissolutionVote (a b : Nat) := 2*a>70 ∧ 2*b>30
def courtPetition (failureYears : Nat) (inactive interest : Bool) :=
  failureYears≥2 ∨ (inactive ∧ interest)
--@ 35875 35876 35882 | 自愿清算授权按两类分别过半，连续漏报两年可独立启动机构申请；仅申请不触发裁判录入回报 | 两类70和30均有表决权，约定未改门槛，非僵局，解散属法院裁量，法院书记员另在裁定后立即报
theorem multiplePetitions (yes : Nat) :
    (dissolutionVote 70 yes ↔ 16≤yes) ∧
    (¬dissolutionVote 70 15 ∧ courtPetition 2 false false) ∧
    ¬courtPetition 1 true false := by
  simp [dissolutionVote,courtPetition]; omega

def tailPeriod (timely pending : Bool) (afterJudgment : Nat) :=
  timely ∧ (pending ∨ afterJudgment≤60)
def distributionPetition (mail proper hearing : Bool) (weeks : Nat) :=
  mail ∧ proper ∧ hearing ∧ weeks≥3
--@ 35877 35878 | 解散三年内起诉且仍在诉时可测试延长期内清算分配许可，判决超过60日不能仅靠该诉讼延长 | 仅原三年届满后，指定对象挂号或认证邮寄及连续周报；法院须认定权益受合理保护，裁量不等同批准
theorem petitionDuringSuit (weeks : Nat) :
    (tailPeriod true true 0 ∧ distributionPetition true true true weeks ↔ 3≤weeks) ∧
    ¬tailPeriod true false 61 ∧ ¬tailPeriod false true 0 := by
  simp [tailPeriod,distributionPetition]

def shareholderResidue (funds : Nat) := funds-125
def surrenderNonprofit (count units : Nat) (reason papers : Bool) :=
  (19<2*count ∨ 100<2*units) ∧ reason ∧ papers
--@ 35881 35879 35880 | 一般非营利组织自交回证书可按人数或权益多数，在公告材料交妥后解散，接管人先满足已证债款才有成员剩余 | 非铁路、非保险监管且无营利分股，理由合格，人数19权益100，另有债权人申请且法院已任接管人，债额125
theorem estateAfterSurrender (headUnits funds : Nat) :
    (surrenderNonprofit 9 headUnits true true ∧ shareholderResidue funds>0 ↔
      51≤headUnits ∧ funds≥126) ∧ ¬surrenderNonprofit 19 100 true false := by
  simp [surrenderNonprofit,shareholderResidue]; omega

def penaltyBylaw (c156 lawful : Bool) (amount : Nat) := ¬c156 ∧ lawful ∧ amount≤20
def landAuthority (pres treasurer good : Bool) := pres ∧ treasurer ∧ good
--@ 35885 35886 35887 | 通常合法细则可有每次20美元上限，但相反内部决议不能单独破坏合格不动产文书善意信赖路径 | 非156企业，无其他限制，持地有权，正副总裁与正副财务主管资格可归同人
theorem internalVsTitle (amount : Nat) :
    (penaltyBylaw false true amount ∧ landAuthority true true true ↔ amount≤20) ∧
    ¬penaltyBylaw true true 20 ∧ ¬landAuthority true false true := by
  simp [penaltyBylaw,landAuthority]


def allowedChallenge (lack soleOtherReason : Bool) :=
  (lack=false ∨ soleOtherReason=true) ∧ soleOtherReason=true
--@ 36150 36152 | 两组投票均不足时仅以欠授权为由的抗辩仍被排除，另具独立理由则只剩后者待审 | 测第58节排除范围，非认可其他抗辩成立，另案同因重诉亦不能仅凭此理由
theorem suitAndDefense (units managers : Nat) :
    (¬suitVote units managers ∧ ¬allowedChallenge true false ↔
      units≤45 ∧ managers≤2) ∧ allowedChallenge true true := by
  simp [suitVote,allowedChallenge]; omega

def onDocket (entered notified : Bool) := entered ∧ ¬notified
--@ 35876 35882 | 机构合并申请中的两家连续漏报企业可只有一家被裁定解散，回报义务随各自裁定发生 | 法院仅采纳第一家，两家均未报告，已行通知，政府申请本身不等同裁定
theorem combinedPetition (years : Nat) :
    (courtPetition years false false ∧ courtPetition 2 false false ∧
      onDocket true false ∧ ¬onDocket false false ↔ 2≤years) := by
  simp [courtPetition,onDocket]

def tradeAsRegistered (formal alternate useFormal : Bool) :=
  if useFormal then formal else alternate
--@ 36451 36452 | 法定名相同但营业别名不含该词或近似词时，字面罚额与是否直接用法定名营业等价 | 假设该别名制度另行合法，固定一天确无其他使用，仅检验同名使用这个事实桥梁
theorem businessAlias (same : Bool) :
    housingName true true true ∧
    (wordPenalty true false false (tradeAsRegistered true false same) false 1=100 ↔ same) := by
  cases same <;> simp [tradeAsRegistered,housingName,wordPenalty]

end MA.Corporate61.Corporate
#print axioms MA.Corporate61.Corporate.purposeOverride
#print axioms MA.Corporate61.Corporate.jointPractice
#print axioms MA.Corporate61.Corporate.capitalNotBusiness
#print axioms MA.Corporate61.Corporate.crossBorderService
#print axioms MA.Corporate61.Corporate.ownerAndPractitioner
#print axioms MA.Corporate61.Corporate.licensedFounders
#print axioms MA.Corporate61.Corporate.dualName
#print axioms MA.Corporate61.Corporate.protestTiming
#print axioms MA.Corporate61.Corporate.issueVsTransfer
#print axioms MA.Corporate61.Corporate.reportingGap
#print axioms MA.Corporate61.Corporate.temporaryHolder
#print axioms MA.Corporate61.Corporate.trustClock
#print axioms MA.Corporate61.Corporate.exitProxy
#print axioms MA.Corporate61.Corporate.survivingProfession
#print axioms MA.Corporate61.Corporate.suspensionAfterExit
#print axioms MA.Corporate61.Corporate.differentCure
#print axioms MA.Corporate61.Corporate.switchWithoutReincorporation
#print axioms MA.Corporate61.Corporate.penaltySaving
#print axioms MA.Corporate61.Corporate.amendmentSeverability
#print axioms MA.Corporate61.Corporate.persuasiveNotPower
#print axioms MA.Corporate61.Corporate.anticipationOnly
#print axioms MA.Corporate61.Corporate.emergencyRoutes
#print axioms MA.Corporate61.Corporate.challengeVenue
#print axioms MA.Corporate61.Corporate.koshyGround
#print axioms MA.Corporate61.Corporate.votingCoalition
#print axioms MA.Corporate61.Corporate.creditorRoute
#print axioms MA.Corporate61.Corporate.absentShareholder
#print axioms MA.Corporate61.Corporate.confirmedPlan
#print axioms MA.Corporate61.Corporate.claimantSafekeeping
#print axioms MA.Corporate61.Corporate.liabilityInterval
#print axioms MA.Corporate61.Corporate.processAlternative
#print axioms MA.Corporate61.Corporate.creditorReliance
#print axioms MA.Corporate61.Corporate.conversionMatrix
#print axioms MA.Corporate61.Corporate.authorityOverlap
#print axioms MA.Corporate61.Corporate.commonParent
#print axioms MA.Corporate61.Corporate.parAlone
#print axioms MA.Corporate61.Corporate.issuedWithBalance
#print axioms MA.Corporate61.Corporate.dualAuctionNotice
#print axioms MA.Corporate61.Corporate.auctionException
#print axioms MA.Corporate61.Corporate.preincorporation
#print axioms MA.Corporate61.Corporate.preemptiveShift
#print axioms MA.Corporate61.Corporate.reacquisition
#print axioms MA.Corporate61.Corporate.restoredSeries
#print axioms MA.Corporate61.Corporate.issueAggregate
#print axioms MA.Corporate61.Corporate.lastVote
#print axioms MA.Corporate61.Corporate.thirdClass
#print axioms MA.Corporate61.Corporate.optionThreshold
#print axioms MA.Corporate61.Corporate.signatures
#print axioms MA.Corporate61.Corporate.restrictionsFollowForm
#print axioms MA.Corporate61.Corporate.previousIssue
#print axioms MA.Corporate61.Corporate.fractionAndScrip
#print axioms MA.Corporate61.Corporate.pledgeAndLoss
#print axioms MA.Corporate61.Corporate.electronicReceipt
#print axioms MA.Corporate61.Corporate.selectiveExtension
#print axioms MA.Corporate61.Corporate.preShareParticipants
#print axioms MA.Corporate61.Corporate.lateInformation
#print axioms MA.Corporate61.Corporate.smallCompany
#print axioms MA.Corporate61.Corporate.revivedBoard
#print axioms MA.Corporate61.Corporate.independentOverrides
#print axioms MA.Corporate61.Corporate.missingAgent
#print axioms MA.Corporate61.Corporate.separateFilings
#print axioms MA.Corporate61.Corporate.termNotImmunity
#print axioms MA.Corporate61.Corporate.committeeBoundary
#print axioms MA.Corporate61.Corporate.attendanceWaiver
#print axioms MA.Corporate61.Corporate.hybridBoard
#print axioms MA.Corporate61.Corporate.faultContribution
#print axioms MA.Corporate61.Corporate.reportReliance
#print axioms MA.Corporate61.Corporate.fairnessIndependent
#print axioms MA.Corporate61.Corporate.twoElectorates
#print axioms MA.Corporate61.Corporate.electorateReversal
#print axioms MA.Corporate61.Corporate.officerDelegation
#print axioms MA.Corporate61.Corporate.pendingVacancy
#print axioms MA.Corporate61.Corporate.twoOfficerTitles
#print axioms MA.Corporate61.Corporate.singleOfficer
#print axioms MA.Corporate61.Corporate.fewerThanTwo
#print axioms MA.Corporate61.Corporate.employeePlan
#print axioms MA.Corporate61.Corporate.undertaking
#print axioms MA.Corporate61.Corporate.enforcementCosts
#print axioms MA.Corporate61.Corporate.doubleRole
#print axioms MA.Corporate61.Corporate.insuranceSeparate
#print axioms MA.Corporate61.Corporate.promiseNotDecision
#print axioms MA.Corporate61.Corporate.legacyOptIn
#print axioms MA.Corporate61.Corporate.reservedChange
#print axioms MA.Corporate61.Corporate.nameAndBusiness
#print axioms MA.Corporate61.Corporate.filingClocks
#print axioms MA.Corporate61.Corporate.addressCharge
#print axioms MA.Corporate61.Corporate.utilityHolding
#print axioms MA.Corporate61.Corporate.oldBylaw
#print axioms MA.Corporate61.Corporate.considerationFault
#print axioms MA.Corporate61.Corporate.dividendBalance
#print axioms MA.Corporate61.Corporate.ratification
#print axioms MA.Corporate61.Corporate.correctionCut
#print axioms MA.Corporate61.Corporate.reportVerbs
#print axioms MA.Corporate61.Corporate.twoDissolutions
#print axioms MA.Corporate61.Corporate.electionTransition
#print axioms MA.Corporate61.Corporate.weightedShares
#print axioms MA.Corporate61.Corporate.twoThirtyDays
#print axioms MA.Corporate61.Corporate.lateReport
#print axioms MA.Corporate61.Corporate.taxClock
#print axioms MA.Corporate61.Corporate.windingWindow
#print axioms MA.Corporate61.Corporate.receivership
#print axioms MA.Corporate61.Corporate.creditorPriority
#print axioms MA.Corporate61.Corporate.revivalNotCureAll
#print axioms MA.Corporate61.Corporate.delinquency
#print axioms MA.Corporate61.Corporate.recordNotCharter
#print axioms MA.Corporate61.Corporate.twoPublicationSites
#print axioms MA.Corporate61.Corporate.laterInvestor
#print axioms MA.Corporate61.Corporate.substituteVenue
#print axioms MA.Corporate61.Corporate.temporaryRegistration
#print axioms MA.Corporate61.Corporate.entitledNonvoter
#print axioms MA.Corporate61.Corporate.registerClock
#print axioms MA.Corporate61.Corporate.meetingVersusWriting
#print axioms MA.Corporate61.Corporate.fiduciaryArrears
#print axioms MA.Corporate61.Corporate.securedProxy
#print axioms MA.Corporate61.Corporate.paymentRisk
#print axioms MA.Corporate61.Corporate.investmentPowers
#print axioms MA.Corporate61.Corporate.adverseAmendment
#print axioms MA.Corporate61.Corporate.protectedSeries
#print axioms MA.Corporate61.Corporate.formAndFee
#print axioms MA.Corporate61.Corporate.planVersions
#print axioms MA.Corporate61.Corporate.allAssetNotice
#print axioms MA.Corporate61.Corporate.noticeNotRight
#print axioms MA.Corporate61.Corporate.fifteenBoundary
#print axioms MA.Corporate61.Corporate.mergerCertificate
#print axioms MA.Corporate61.Corporate.mergerFunding
#print axioms MA.Corporate61.Corporate.parentMerger
#print axioms MA.Corporate61.Corporate.demandClock
#print axioms MA.Corporate61.Corporate.groupClaim
#print axioms MA.Corporate61.Corporate.valuationDays
#print axioms MA.Corporate61.Corporate.specialMaster
#print axioms MA.Corporate61.Corporate.dismissalRestores
#print axioms MA.Corporate61.Corporate.treasuryAndRelief
#print axioms MA.Corporate61.Corporate.initialAmendment
#print axioms MA.Corporate61.Corporate.groupOffset
#print axioms MA.Corporate61.Corporate.suffixChange
#print axioms MA.Corporate61.Corporate.lowerBylaw
#print axioms MA.Corporate61.Corporate.nonprofitExchange
#print axioms MA.Corporate61.Corporate.stopBeforeEffect
#print axioms MA.Corporate61.Corporate.assetVote
#print axioms MA.Corporate61.Corporate.cashReclassification
#print axioms MA.Corporate61.Corporate.scopeOfParagraphFive
#print axioms MA.Corporate61.Corporate.noticeDifference
#print axioms MA.Corporate61.Corporate.extraAddress
#print axioms MA.Corporate61.Corporate.consentAndPrice
#print axioms MA.Corporate61.Corporate.synchronizedExit
#print axioms MA.Corporate61.Corporate.foreignQualification
#print axioms MA.Corporate61.Corporate.titleRecordProgress
#print axioms MA.Corporate61.Corporate.exposureIntervals
#print axioms MA.Corporate61.Corporate.necessaryOnly
#print axioms MA.Corporate61.Corporate.statusAndPublicity
#print axioms MA.Corporate61.Corporate.statusAllocation
#print axioms MA.Corporate61.Corporate.stakeholderAndStanding
#print axioms MA.Corporate61.Corporate.independenceCascade
#print axioms MA.Corporate61.Corporate.professionalMission
#print axioms MA.Corporate61.Corporate.socialStandard
#print axioms MA.Corporate61.Corporate.disclosureLayers
#print axioms MA.Corporate61.Corporate.sameDelivery
#print axioms MA.Corporate61.Corporate.archiveVsAccess
#print axioms MA.Corporate61.Corporate.ordinaryVsFiled
#print axioms MA.Corporate61.Corporate.optionalPublicity
#print axioms MA.Corporate61.Corporate.laterOfThree
#print axioms MA.Corporate61.Corporate.correctionThreshold
#print axioms MA.Corporate61.Corporate.substituteRecording
#print axioms MA.Corporate61.Corporate.futureRestatement
#print axioms MA.Corporate61.Corporate.postCancellation
#print axioms MA.Corporate61.Corporate.creditorStart
#print axioms MA.Corporate61.Corporate.servicesVsReceived
#print axioms MA.Corporate61.Corporate.conditionalCall
#print axioms MA.Corporate61.Corporate.specificAssets
#print axioms MA.Corporate61.Corporate.excessWithBadSelection
#print axioms MA.Corporate61.Corporate.rolesAndOffset
#print axioms MA.Corporate61.Corporate.selectAlternate
#print axioms MA.Corporate61.Corporate.transferredNotManaged
#print axioms MA.Corporate61.Corporate.survivalOnDeath
#print axioms MA.Corporate61.Corporate.decreeNotPetition
#print axioms MA.Corporate61.Corporate.rankedMember
#print axioms MA.Corporate61.Corporate.registrationPackage
#print axioms MA.Corporate61.Corporate.agentContinuity
#print axioms MA.Corporate61.Corporate.withdrawalDifference
#print axioms MA.Corporate61.Corporate.defendWhileBarred
#print axioms MA.Corporate61.Corporate.alternativeVote
#print axioms MA.Corporate61.Corporate.expensesApart
#print axioms MA.Corporate61.Corporate.mergerNotSuit
#print axioms MA.Corporate61.Corporate.mergerCarry
#print axioms MA.Corporate61.Corporate.oralAndWritten
#print axioms MA.Corporate61.Corporate.reorganizationEnds
#print axioms MA.Corporate61.Corporate.professionalCoverage
#print axioms MA.Corporate61.Corporate.listedButDifferent
#print axioms MA.Corporate61.Corporate.filedBeforeExpiry
#print axioms MA.Corporate61.Corporate.conversionFallback
#print axioms MA.Corporate61.Corporate.adminAsymmetry
#print axioms MA.Corporate61.Corporate.compulsoryName
#print axioms MA.Corporate61.Corporate.scopeRepair
#print axioms MA.Corporate61.Corporate.separateExemptions
#print axioms MA.Corporate61.Corporate.organizers
#print axioms MA.Corporate61.Corporate.housingReturns
#print axioms MA.Corporate61.Corporate.tenantMajorities
#print axioms MA.Corporate61.Corporate.dualPledge
#print axioms MA.Corporate61.Corporate.housingPriority
#print axioms MA.Corporate61.Corporate.parAndPricing
#print axioms MA.Corporate61.Corporate.reserveBase
#print axioms MA.Corporate61.Corporate.acceptanceNotFormation
#print axioms MA.Corporate61.Corporate.landlordNotMember
#print axioms MA.Corporate61.Corporate.advisoryLimit
#print axioms MA.Corporate61.Corporate.moreCanFail
#print axioms MA.Corporate61.Corporate.injunctionBeforePayment
#print axioms MA.Corporate61.Corporate.votingNotWork
#print axioms MA.Corporate61.Corporate.amendmentAndRecall
#print axioms MA.Corporate61.Corporate.mergerWhileElected
#print axioms MA.Corporate61.Corporate.capitalAxes
#print axioms MA.Corporate61.Corporate.originalPacket
#print axioms MA.Corporate61.Corporate.waivingNotRecord
#print axioms MA.Corporate61.Corporate.formedNotOpen
#print axioms MA.Corporate61.Corporate.lawfulChange
#print axioms MA.Corporate61.Corporate.roadConsent
#print axioms MA.Corporate61.Corporate.fishPermissions
#print axioms MA.Corporate61.Corporate.annualGuarantee
#print axioms MA.Corporate61.Corporate.accessBeforeOpening
#print axioms MA.Corporate61.Corporate.presidentAndSuccessor
#print axioms MA.Corporate61.Corporate.replacementConditions
#print axioms MA.Corporate61.Corporate.finiteIncrease
#print axioms MA.Corporate61.Corporate.separateDenominators
#print axioms MA.Corporate61.Corporate.paidWorker
#print axioms MA.Corporate61.Corporate.assessmentSale
#print axioms MA.Corporate61.Corporate.propertyContribution
#print axioms MA.Corporate61.Corporate.proxyWindow
#print axioms MA.Corporate61.Corporate.correctiveFiling
#print axioms MA.Corporate61.Corporate.shortenedReturn
#print axioms MA.Corporate61.Corporate.lateFee
#print axioms MA.Corporate61.Corporate.falseCertificate
#print axioms MA.Corporate61.Corporate.operativeRecovery
#print axioms MA.Corporate61.Corporate.certifiedRoster
#print axioms MA.Corporate61.Corporate.estateMaximum
#print axioms MA.Corporate61.Corporate.proceduralSeparation
#print axioms MA.Corporate61.Corporate.expressInclusion
#print axioms MA.Corporate61.Corporate.continuingLegislation
#print axioms MA.Corporate61.Corporate.maturity
#print axioms MA.Corporate61.Corporate.collateralRegistration
#print axioms MA.Corporate61.Corporate.publishAndTruth
#print axioms MA.Corporate61.Corporate.multiplePetitions
#print axioms MA.Corporate61.Corporate.petitionDuringSuit
#print axioms MA.Corporate61.Corporate.estateAfterSurrender
#print axioms MA.Corporate61.Corporate.internalVsTitle
#print axioms MA.Corporate61.Corporate.suitAndDefense
#print axioms MA.Corporate61.Corporate.combinedPetition
#print axioms MA.Corporate61.Corporate.businessAlias

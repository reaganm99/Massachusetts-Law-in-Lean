import Std
namespace MA.Safety60.Safety
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter141/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section50B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section50C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section56A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section88A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section17G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section39B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter147/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section10H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section20C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section25E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26F1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26G%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section26I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section27B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section28B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section34B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section34C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section34D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section38J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section52A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter148/Section9A
-- https://www.mass.gov/regulations/230-CMR-600-hoisting-machinery
-- https://www.mass.gov/regulations/248-CMR-300-general-provisions-governing-the-conduct-of-plumbing-and-gas-fitting-work-performed-in-the-commonwealth
-- https://www.mass.gov/regulations/522-CMR-100-general-provisions
-- https://www.mass.gov/regulations/522-CMR-1700-piping
-- https://www.mass.gov/regulations/522-CMR-1800-continuing-education
-- https://www.mass.gov/regulations/522-CMR-200-power-boilers
-- https://www.mass.gov/regulations/522-CMR-300-power-reactor-vessels-and-piping-and-unfired-pressure-vessels-as-used-in-atomic-energy-installations
-- https://www.mass.gov/regulations/522-CMR-400-heating-boilers-and-other-heat-storage-sources
-- https://www.mass.gov/regulations/522-CMR-700-air-tanks
-- https://www.mass.gov/regulations/522-CMR-900-refrigeration-and-air-conditioning-systems

def supervision (journey first second : Nat) :=
  decide (first + second ≤ journey ∧ first ≤ 1 ∧ second ≤ 1)
--@ 34479 34490 | 持A证企业与非A固定雇主自有场所均有受雇总数和逐师上限。两学徒分配即便各自可选任一师，也不能同选一人 | 固定合规两名熟练工均能亲自直接监督，学徒归属唯一；不含剧团临时布线
theorem individualProjection :
    supervision 2 2 0 = false ∧ supervision 2 0 2 = false ∧
    supervision 2 1 1 = true ∧ supervision 1 1 1 = false ∧
    ∀ first second : Bool, supervision 2 (first.toNat+second.toNat)
      ((!first).toNat+(!second).toNat) = true ↔ first ≠ second := by decide

def wireGate (lift apprentice inactive security electric additional : Bool) :=
  lift || apprentice || inactive || (electric && (!security || additional))
--@ 34481 34489 | 独立营业者安装安防系统仅有电工资质仍缺第二证，电梯布线、合规学徒及持照单位不实际施工的助理另论 | 仅第141章两证门槛，排除电信例外，不消灭第147章独立要求
theorem twoLicenses :
    wireGate false false false true true false = false ∧
    wireGate false false false true true true = true ∧
    wireGate true false false false false false = true ∧
    wireGate false true false false false false = true ∧
    wireGate false false true false false false = true := by decide

def examRoute (places rounds : Nat) (announced uniform approved : Bool) :=
  (decide (places ≥ 5 ∧ rounds ≥ 2) && announced,uniform && approved)
--@ 34482 34483 | 波士顿以外五地两轮和公告不代替统一要求与考官批准，反向四地即使批准亦不足 | 取全年每地两轮安排，波士顿经常考试另足；退伍军人加分另计
theorem examCount :
    examRoute 5 2 true true false = (true,false) ∧
    examRoute 4 2 true true true = (false,true) ∧
    examRoute 5 2 false false true = (false,false) := by decide

def gradeA (months : Nat) (passed transferred : Bool) :=
  passed && decide (12 ≤ months) && !transferred
def removal (hearing refusal other : Bool) := hearing && (refusal || other)
--@ 34485 34486 | 个人A证须至少十二个月B证及通过考试，受让不能替代；违反要求也须听证方可依本条撤销 | 固定经营准备与交费，从证书本人路径申请，不给单凭A证亲自施工资格
theorem masterGate :
    gradeA 11 true false = false ∧ gradeA 12 true false = true ∧
    gradeA 12 true true = false ∧ removal false true true = false ∧
    removal true false true = true := by decide

def liableGate (covered knows agrees authorizes : Bool) :=
  covered && !(knows || agrees || authorizes)
--@ 34488 | A或C持证人就雇员工作受阻却，以知情同意授权三者任一即解除阻却，误作全要件会多阻却的精确条件 | 不直接推出责任成立
theorem agencyBasis (a b c : Bool) :
    liableGate true a b c ≠ !(a && b && c) ↔
    (a || b || c) = true ∧ (a && b && c) = false := by decide +revert

def sanction (prior amount : Nat) (personal voucher : Bool) :=
  (personal || voucher) && decide (1000+500*min prior 2 ≤ amount ∧ amount ≤ 1500+500*min prior 2)
def stateReceipts (fine fee : Nat) (assessed : Bool) :=
  fee + if assessed then fine else 0
--@ 34491 34487 34480 | 熟练工或系统技师申请资格虚述及为之担保均引入分次罚款档。1500跨前两档，第三次起2000起，实际收缴罚费归州 | 仅罚金选择，第三次起另有徒刑选项。假定已收所列罚款与章内费用
theorem electricalReceipts :
    sanction 0 1500 true false = true ∧ sanction 1 1500 false true = true ∧
    sanction 2 1500 true true = false ∧ sanction 3 2000 false true = true ∧
    stateReceipts 2000 60 (sanction 3 2000 false true) = 2060 ∧
    stateReceipts 0 60 false = 60 := by decide

def bondGate (self insurance security signed : Bool) :=
  !self || insurance || security || signed
--@ 34490 34508 | 两章许可保证均收业主或代理签名替代。仅改变自雇身份使给排水条款放宽而电工条款仍拦的充要条件 | 两工种各持适格执照且须取证，保险含完工责任，另合格保证或等效补偿；给排水统一表勾选另足
theorem signatureGate (self coverage bond owner : Bool) :
    bondGate self coverage bond owner ≠ bondGate true coverage bond owner ↔
    self = false ∧ coverage = false ∧ bond = false ∧ owner = false := by decide +revert

def training (age count : Nat) (gas ownRole onSite rightEmployer : Bool) :=
  (rightEmployer && onSite && decide (count ≤ 1) && (gas || ownRole),
   rightEmployer && onSite && decide (count ≤ 1 ∧ 16 ≤ age) && ownRole)
--@ 34492 34511 10004 | 仅按章内燃气学徒定义与雇主、监督条款的宽读较按规章同工种直接带教的严格读法，差异只在低龄或跨工种且其他前提均足 | 固定已申请持照、非职校、合格师傅雇主，监管身份为输入；低龄为反事实筛选，不断言可领证
theorem trainingDelta (age count : Nat) (gas role present employer : Bool) :
    (training age count gas role present employer).1 ≠
    (training age count gas role present employer).2 ↔
    employer = true ∧ present = true ∧ count ≤ 1 ∧ (gas = true ∨ role = true) ∧
      (age < 16 ∨ role = false) := by
  rw [ne_eq,Bool.eq_iff_iff]
  cases gas <;> cases role <;> cases present <;> cases employer <;> simp [training] <;> omega

--@ 34492 34511 34510 10004 | 管道熟练工本可做燃气工；若带燃气学徒，以其非同工种作输入两读相异，按实际执行燃气工身份则消差 | 不把能做燃气工作推成当然有带教资格。固定普通燃气学徒受雇于燃气师傅，单人现场
theorem roleSwitch :
    training 17 1 true false true true = (true,false) ∧
    training 17 1 true true true true = (true,true) ∧
    training 17 1 true true false true = (false,false) ∧
    training 17 2 true true true true = (false,false) := by decide

def ordinaryBusiness (nontrade own occupied officer master : Bool) :=
  (nontrade && own && occupied,officer && master)
--@ 34514 34512 10005 | 非本业公司仅为自营自有场所作业不需企业证，扩大到他人场所失去例外；普通管道公司证另需师傅为公司高管 | 限公司非个人或DBA，固定正式雇用适格持证工、无学徒，排除纯液化气业务。第二位仅高管资格
theorem premisesWork :
    ordinaryBusiness true true true false true = (true,false) ∧
    ordinaryBusiness true false true false true = (false,false) ∧
    ordinaryBusiness false true true true true = (false,true) := by decide

def learnerWork (sent craftLicense registered trainingOnly : Bool) :=
  sent && !trainingOnly && !(craftLicense || registered)
--@ 34499 34510 34501 | 学徒被派独立做熟练工工作，当学徒资格不能替代熟练工资格时，触发适用及不逾100美元罚款分支 | 仅计个人独立无证熟练工分支，依法注册视作满足，非燃气公司授权雇员
theorem learnerDispatch :
    learnerWork true false false false = true ∧ learnerWork true false true false = false ∧
    learnerWork false false false true = false ∧
    ∀ amount : Nat, learnerWork true false false false && decide (amount ≤ 100) ↔ amount < 101 := by
  simp [learnerWork]
  omega

def cityRoute (people : Nat) (city adoption buildings : Bool) :=
  if city && adoption && decide (75000 < people) then 2 else if buildings then 1 else 0
def continuousCredit (practice wartime : Nat) := decide (60 ≤ practice + wartime)
--@ 34494 34495 | 接受条款的城市逾75000人改由市长任命，等于阈值仍循建筑检查员或卫生委员会，通常五年连续经验含战时服务 | 路径2市长、1建筑检查员、0卫生委员会，经验按紧前60月无重叠分项；第31章另验
theorem appointRoute :
    cityRoute 75000 true true true = 1 ∧ cityRoute 75001 true true true = 2 ∧
    cityRoute 75001 true false false = 0 ∧ continuousCredit 52 8 = true ∧
    continuousCredit 52 7 = false := by decide

def district (towns letters days : Nat) (agreed specifies : Bool) :=
  decide (2 ≤ towns ∧ days ≤ 15) && agreed &&
    (decide (towns ≤ letters) || (specifies && decide (1 ≤ letters)))
--@ 34493 10005 | 合意共担费用的两镇检查区，任命通报第15天可各镇各函或任命镇一函明列其他成员，第16天两函仍迟 | 工作覆盖全区，计不同镇合格公函，限向州委员会报任命，非离职时钟
theorem districtLetters :
    district 1 1 15 true true = false ∧ district 2 1 15 true true = true ∧
    district 2 1 15 true false = false ∧ district 2 2 16 true false = false ∧
    district 2 2 15 true false = true := by decide

def inspection (annual interest outsideArea : Bool) :=
  (!annual && interest,annual && !outsideArea)
--@ 34497 | 非年薪制遇本人或同事工程另派检查，年薪制禁止本人辖内从业但辖外熟练工有例外 | 两位为本条另派及从业限制，独立伦理要求仍须核
theorem inspectorScope :
    inspection false true false = (true,false) ∧ inspection true true false = (false,true) ∧
    inspection true false true = (false,false) := by decide

def townLoss (filedBeforeJune : Bool) (months : Nat) :=
  if filedBeforeJune then 0 else months*50
--@ 34500 34501 | 适用城镇漏报上一年事项，6月1日前未报且持续怠于履行，按持续月数每月50归州 | 已归责于城镇，月份输入为已认定持续月，不处理零头月与补正效力
theorem reportingLoss (k : Nat) :
    townLoss false (k+1) = townLoss false k + 50 ∧ townLoss true k = 0 := by
  simp [townLoss,Nat.add_mul]

def courseRoute (feeBefore feeGiven : Nat) (completed late excused allowed : Bool) :=
  decide (feeBefore = feeGiven) && completed && (!late || (excused && allowed))
--@ 34515 34516 34517 | 年定费与两年续期分离，达到规定继续教育条件并准确缴费，5月1日后普通续期还需法定障碍及考官认可 | 仅合并三门槛，不推出继续教育必为当期发照先决条件；排除迟延补领路径
theorem ordinaryRenewal :
    courseRoute 60 60 true true true false = false ∧
    courseRoute 60 60 true true true true = true ∧
    courseRoute 60 60 false false false false = false ∧
    courseRoute 80 60 true false false false = false := by decide

def probation (years months : Nat) (signed endorsed : Bool) :=
  signed && endorsed && decide (3 ≤ years ∧ months < 6)
--@ 34513 | 三年学徒或口头教学、雇主签字担责并约定期满应试，考官可发免费六个月试用证 | 固定其他申请材料，按发证后已过整月计算，非强制发证
theorem provisional :
    probation 3 5 true true = true ∧ probation 3 6 true true = false ∧
    probation 3 5 true false = false ∧ probation 2 1 true true = false := by decide

def boardRoute (opinion merit requested : Bool) :=
  (opinion,merit && requested)
--@ 34518 10009 | 镇主管认定当地持证人违规即须报考官，不等于已接公投诉并发出书面回应要求。委员会认为有据且提出要求才触发回应 | 固定存在独立书面投诉，匿名调查与发出要求均有裁量，不断言通知自动等于投诉
theorem responseTriggers :
    boardRoute true true false = (true,false) ∧
    boardRoute false true true = (false,true) ∧ boardRoute true true true = (true,true) := by decide

def discGround (retained named regular elsewhere : Bool) :=
  (retained && !(named && regular)) || elsewhere
--@ 10003 10008 | 其他独立段无效不消灭仍有效条文下的违规处分事由，例如打折广告漏列商品或原价 | 固定折扣广告，需指明商品及通常价格。末参数为另一独立部分已成立的违规事由；不推一定处分
theorem separateSections :
    discGround true true false false = true ∧ discGround true false true false = true ∧
    discGround true true true false = false ∧ discGround false true false true = true ∧
    discGround false true false false = false := by decide

def tankSale (installed junk markings : Bool) :=
  installed || junk || markings
def listing (listed designated satisfies : Bool) :=
  listed || (designated && satisfies)
--@ 34502 34506 10006 | 未装普通炉用水箱缺标不得卖，已装或按废品卖排除该项；受规管实际使用另需产品列名或获指定标准替代 | 普通非铸铁前板、无保温夹套，仅比较销售与使用两种行为，不从标示义务例外推出可安装
theorem tankTransactions :
    tankSale false false false = false ∧ tankSale true false false = true ∧
    tankSale false true false = true ∧ listing false false true = false ∧
    listing false true true = true := by decide

def serviceTest (pressure stamped : Nat) :=
  decide (2*pressure ≤ stamped ∧ (15 < pressure → 200 ≤ stamped))
def capacityTest (marked actual : Nat) :=
  decide (37 * marked ≤ 40 * actual ∧ 40 * actual ≤ 43 * marked)
--@ 34503 | 普通贮水箱许可工作压力不逾标试压一半，另在超过15时需试压至少200。附加条件改变判断精确限于16到99及相应试压区间 | 普通安装且工作与所储压力相等，整数psi，其他设计另验，非工程建议
theorem pressureOverlap (p t : Nat) :
    serviceTest p t ≠ decide (2*p ≤ t) ↔ 16 ≤ p ∧ p ≤ 99 ∧ 2*p ≤ t ∧ t < 200 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [serviceTest]
  omega

def tankProtection (p temp : Nat) (valve thermal : Bool) :=
  (decide (p ≤ 15) || valve) && (decide (temp ≤ 212) || thermal)
def defectAmount (build devices : Bool) (fine : Nat) :=
  !(build && devices) && decide (fine ≤ 50)
--@ 34503 34504 34509 | 容量容差正负7.5%可含边，压力与温度保护分别触发；仅缺其一也可进入50美元罚款上限分支 | 固定非即热普通安装连接、无另行自动切断替代，设备能力华氏度，独立真空等义务另足
theorem inspectionFailure :
    capacityTest 40 37 = true ∧ capacityTest 40 43 = true ∧ capacityTest 40 44 = false ∧
    tankProtection 15 212 false false = true ∧
    defectAmount (serviceTest 16 200) (tankProtection 16 212 false true) 50 = true ∧
    defectAmount (serviceTest 15 200) (tankProtection 15 213 true false) 51 = false ∧
    defectAmount (serviceTest 15 200) (tankProtection 15 213 true false) 50 = true := by decide

def planCheck (town listedBuilding approved : Bool) :=
  (town,listedBuilding && !approved)
--@ 34505 34507 | 普通市镇适用条款排除第21条，州或列举机关建筑仍独立触发计划报批 | 第一位表示一般市镇条款，第二为需批而未批；地点在市镇内不代替特定产权使用建设身份
theorem plansSeparate :
    planCheck true false false = (true,false) ∧
    planCheck true true false = (true,true) ∧ planCheck true true true = (true,false) := by decide

def firstCheck (required outside shop national chief district : Bool) :=
  if outside && shop then national && chief else district && required
def pressureItem (boiler sourceDefined : Bool) := !boiler && sourceDefined
--@ 34681 34685 34746 14444 | 锅炉不再计同一定义的压力容器；本州强检容器及锅炉首次检查取地区工程检查员，外州锅炉厂另有全国资质加核准者 | 首检分支输入为应检锅炉或应检压力容器；外州工厂检验与本州首次检验为不同行为
theorem inspectionRoles :
    pressureItem true true = false ∧ pressureItem false true = true ∧
    firstCheck (pressureItem false true) false false true true false = false ∧
    firstCheck true false false false false true = true ∧
    firstCheck true true true true false false = false ∧
    firstCheck true true true true true false = true := by decide

def steamDuty (horse pressure grate : Nat) (heat privateHome farm : Bool) :=
  !privateHome && !farm && decide (3 < horse) &&
    !(heat && decide (pressure ≤ 15 ∧ grate < 4))
def residual (exclusive exempt applied : Bool) :=
  (exclusive && exempt,exclusive && exempt && applied)
--@ 34746 34763 34694 14444 | 供热锅炉压力15且炉排不足四平方英尺或恰三马力可排除年检；专供热且无其他强检的仍有安全器具及依所有人申请检查 | 蒸汽，排除联邦及运输工具等其他例外，假定无其他章内强检，单位整马力、psi、平方英尺
theorem heatingScope :
    steamDuty 4 15 3 true false false = false ∧ steamDuty 4 15 4 true false false = true ∧
    steamDuty 3 16 4 true false false = false ∧ steamDuty 4 16 4 true false true = false ∧
    residual true true false = (true,false) ∧ residual true true true = (true,true) := by decide

def canStart (oath work : Nat) (civil : Bool) :=
  decide (oath ≤ 10 ∧ oath < work) && !civil
def entryAttempt (duty boiler placed : Bool) := duty && boiler && placed
--@ 34692 34728 34707 34708 | 任命后第十日宣誓与次日履职可兼容，民事送达除外。锅炉在场阻挠企图也入罚金20至500区间 | 时间按日序且不测试同日先后。地区检查员执行检查，罚金选择支，非任意强制搜查权
theorem inspectorEntry :
    canStart 10 11 false = true ∧ canStart 11 12 false = false ∧
    canStart 10 11 true = false ∧ entryAttempt (canStart 10 11 false) true true = true ∧
    (∀ d : Nat, entryAttempt true true true && decide (20 ≤ d ∧ d ≤ 500) ↔
      19 < d ∧ d < 501) := by simp [canStart,entryAttempt]; omega

def ruleClock (months : Nat) (filed newBuild requested granted : Bool) :=
  filed && (!newBuild || decide (6 ≤ months) || (requested && granted))
def amendment (places lead : Nat) (further : Bool) :=
  further && decide (6 ≤ places ∧ 10 ≤ lead)
--@ 34693 34704 34715 | 变更经听证程序并交州务卿备案，一般生效与新锅炉建造六个月延时分开，过渡期申请获准才提前适用 | 六市逐市至少一报，首次听证后认为宜改，其他程序均足；限期内制造安装
theorem filingDelay :
    amendment 6 9 true = false ∧ amendment 5 10 true = false ∧
    amendment 6 10 true = true ∧ ruleClock 5 true false false false = true ∧
    ruleClock 5 true true true false = false ∧ ruleClock 5 true true true true = true ∧
    ruleClock 6 true true false false = true := by decide

def extensionRequest (months : Nat) (written before letter publicNeed : Bool) :=
  written && before && letter && publicNeed && decide (months ≤ 6)
def reviewTracks (decision aggrieved hearing : Bool) :=
  (decision,decision && aggrieved,decision && hearing && aggrieved)
--@ 34746 14446 14442 | 书面展期须届满前、附适格检查员信且至多六月；主任准驳均交委员会阅记，受不利者另可请求复审 | 固定所有人及公众利益便利，第二位为主动复审资格，第三位另假定委员会听证后决定且仍受不利
theorem extensionRoute :
    extensionRequest 6 true true true true = true ∧ extensionRequest 7 true true true true = false ∧
    extensionRequest 6 true false true true = false ∧
    reviewTracks true false false = (true,false,false) ∧
    reviewTracks true true false = (true,true,false) ∧
    reviewTracks true true true = (true,true,true) := by decide

def variance (safe purpose sign evidence : Bool) :=
  safe && purpose && sign && evidence
--@ 14445 14442 | 规章变通需证明安全与目的均无损，材料齐全不代替证明。听证后不利决定可循高等法院路径 | 固定所有人、书面适格表格，满足门槛仍可拒绝或要求资料；限第30A章第14条条件均足
theorem varianceReview :
    variance true false true true = false ∧ variance false true true true = false ∧
    variance true true true true = true ∧ (reviewTracks true true true).2.2 = true := by decide

def insuredLocation (report finish : Nat) (guaranteed : Bool) :=
  guaranteed || decide (report < finish)
def codeLocation (report start : Nat) := decide (report < start)
def carryExemption (report start : Nat) (guaranteed : Bool) :=
  guaranteed || codeLocation report start
--@ 34682 14470 | 同一动力锅炉，法条完工前含周期保险检查例外；规章按开工前且不输入例外，差异精确为未早于开工且有例外或尚未完工 | 报告已书面提交，开工早于完工，日期同单位可区分瞬间；依规章独立文义比较，非认定例外失效
theorem locationDelta (r start finish : Nat) (guaranteed : Bool) (h : start < finish) :
    insuredLocation r finish guaranteed ≠ codeLocation r start ↔
    start ≤ r ∧ (guaranteed = true ∨ r < finish) := by
  rw [ne_eq,Bool.eq_iff_iff]
  cases guaranteed <;> simp [insuredLocation,codeLocation] <;> omega

--@ 34682 14470 | 若把§10保险检查例外一并读入规章，只有未享例外且在开工至完工之间报告者有差异；边界含开工不含完工 | 仅首次位置报告，另有安装前申请检查，假定该项已履行
theorem inheritedDelta (r start finish : Nat) (g : Bool) (h : start < finish) :
    insuredLocation r finish g ≠ carryExemption r start g ↔
    g = false ∧ start ≤ r ∧ r < finish := by
  rw [ne_eq,Bool.eq_iff_iff]
  cases g <;> simp [insuredLocation,carryExemption,codeLocation] <;> omega

--@ 34682 14470 | 任意项目集上法条与独立规章文字逐项同判，当且仅当每个开工后含当时才报告的项目均无保险例外并已完工 | 项目集仅含实际提交且起讫有序者，不涵盖完全漏报。保险例外为授权保险人保证定期检查
theorem everyInstallation (caseset : Nat → Nat → Nat → Bool → Prop)
    (order : ∀ r s f g, caseset r s f g → s < f) :
    (∀ r s f g, caseset r s f g → insuredLocation r f g = codeLocation r s) ↔
    (∀ r s f g, caseset r s f g → s ≤ r → g = false ∧ f ≤ r) := by
  constructor
  · intro same r s f g mem late
    have hn : ¬ (g = true ∨ r < f) :=
      fun h => (locationDelta r s f g (order r s f g mem)).mpr ⟨late,h⟩ (same r s f g mem)
    simp at hn
    exact hn
  · intro rule r s f g mem
    apply Classical.byContradiction
    intro dif
    obtain ⟨late,either⟩ := (locationDelta r s f g (order r s f g mem)).mp dif
    obtain ⟨hg,hf⟩ := rule r s f g mem late
    simp [hg,Nat.not_lt_of_ge hf] at either

--@ 34682 14470 | 第10日开工20日完工，第15日未享例外申报受时间差影响，第21日享例外申报仅受是否保留例外影响 | 相对日序，保险全程有效且持续检查，申报与检验申请分别办理
theorem workExamples :
    insuredLocation 15 20 false = true ∧ codeLocation 15 10 = false ∧
    carryExemption 15 10 false = false ∧ insuredLocation 21 20 true = true ∧
    codeLocation 21 10 = false ∧ carryExemption 21 10 true = true := by decide

def filingTime (application standAlone : Nat) (serves : Bool) :=
  if serves then min application standAlone else standAlone
--@ 34682 14470 | 若同一合格申请在开工前已报明位置并足以兼作书面报告，则任何另报日期都不改变这项结论 | 兼作与否是待证输入，要求同主体、适格收件人及申报内容，不把检查申请当然视作位置报告
theorem sameFiling (app later start finish : Nat) (g : Bool)
    (ap : app < start) (seq : start < finish) :
    insuredLocation (filingTime app later true) finish g = true ∧
    codeLocation (filingTime app later true) start = true := by
  simp [insuredLocation,codeLocation,filingTime]
  omega

def schedulePower (inner outer gap : Nat) (onSteam : Bool) :=
  (decide (inner ≤ 12 ∧ outer ≤ 12) && onSteam,decide (gap ≤ 6))
--@ 34746 34683 14470 | 年内内外检且运转中外检仍可能错过内检后六个月外检期限 | 正常动力锅炉无延期，内外检自各上次已过整月，外检在本轮内检后，年取十二个月
theorem twoIntervals :
    schedulePower 12 12 7 true = (true,false) ∧
    schedulePower 12 12 6 true = (true,true) ∧ schedulePower 12 12 6 false = (false,true) := by decide

def competence (resident signer domestic : Bool) :=
  (resident,signer,!signer && domestic,!signer && !domestic)
--@ 34686 34687 34688 | 保险人雇有本州居民合格检查员不保证签字检查员有证，签发无资质签署检验证时本州和外州公司处分路径不同 | 已签发且签署人实施该检验；后两位为可启动第175章第6条程序或第5条撤停许可
theorem signerRisk :
    competence true false true = (true,false,true,false) ∧
    competence true false false = (true,false,false,true) ∧
    competence false true true = (false,true,false,false) := by decide

def inspectionReport (agency filed allOrders : Bool) (days : Nat) :=
  filed && (!agency || (allOrders && decide (days ≤ 14)))
def noticeCease (cancel refusal ceased : Bool) := (cancel || refusal,ceased)
--@ 34689 34690 34691 34682 | 机关人员均须报告，保险人检后14日且含全部命令，取消或拒保立即报；被保险锅炉停检另触发业主即时书报 | 分开机关基本提交、保险人检后报告及两种即时通知。拒保未必曾承检，停检未必退保
theorem distinctNotices :
    inspectionReport false false false 1 = false ∧
    inspectionReport true true true 14 = true ∧ inspectionReport true true false 14 = false ∧
    inspectionReport true true true 15 = false ∧ noticeCease false true false = (true,false) ∧
    noticeCease false false true = (false,true) ∧ noticeCease true false true = (true,true) := by decide

def noticeDue (request external installing lapsed : Bool) :=
  request && !(external || installing || lapsed)
def resumeWork (banned unsafeCancellation insurerSatisfied divisionCert : Bool) :=
  (!banned || divisionCert) && (!unsafeCancellation || insurerSatisfied || divisionCert)
--@ 34695 34705 | 不安全退保后仅使保险人满意而无州检验证，恰在另有州检查员禁令时无法满足两条复工门槛 | 固定因安全取消，保险人确认已安全，州证含复检，排除其他停用退役要求
theorem overlappingStops (ban satisfied cert : Bool) :
    resumeWork ban true satisfied cert ≠ (satisfied || cert) ↔
    ban = true ∧ satisfied = true ∧ cert = false := by decide +revert

def testing (suspected directed : Bool) := suspected && directed
--@ 34695 34706 14471 | 请求后14日准备通知在带汽外检例外下可免，检查员决定作水压试验仍需按指示准备，动力锅炉另有书面试验日通知 | 固定不明缺陷且检查员要求的试验属水压试验，普通未逾检，日期通知责任为主管工程师
theorem preparation :
    noticeDue true true false false = false ∧ noticeDue true false false false = true ∧
    (∀ days : Nat, noticeDue true false false false && decide (14 ≤ days) ↔ 13 < days) ∧
    testing true true = true ∧ testing true false = false := by simp [noticeDue,testing]; omega

def tankFee (other repair : Bool) (gallons original : Nat) :=
  (other && decide (10000 < gallons),if other && repair && decide (10000 < gallons) then original else 0)
--@ 34696 | 非水储罐超过一万加仑才入容量检验费支，维修沿原收费表预缴 | 固定费率及最低费已折入原额，第二位仅表示维修收费，不推其他项目免费
theorem largeTankFee :
    tankFee true true 10000 70 = (false,0) ∧
    tankFee true true 10001 70 = (true,70) ∧ tankFee false true 10001 70 = (false,0) := by decide

def insuredIssue (conforms notify both : Bool) (months : Nat) (safe paid : Bool) :=
  (conforms,notify && both && decide (months ≤ 1),conforms && both && safe && paid)
--@ 34700 34699 34788 | 首次承保未检未发证锅炉，符合规则方能承保，立即通知且一月内内外检与部门收证费后核证分层 | 合格安全资料已由保险人提交，证费年定，第三位只比较核证实质与缴费，不消迟检
theorem policyIssue :
    insuredIssue true true true 1 true false = (true,true,false) ∧
    insuredIssue true true true 2 true true = (true,false,true) ∧
    insuredIssue false true true 1 true true = (false,true,false) := by decide

def portableGate (passed issued portable room kept : Bool) :=
  passed && issued && if portable then kept else room
def safeDisplay (stamped metal wired : Bool) :=
  (stamped || metal,metal && wired)
--@ 34697 34701 34774 | 地区检查员安全合规认定和已发证不代替展示，固定机房可读与移动炉随附可取不能互换 | 证件内容齐且当前有效，未发证不得运行；另有规章更严张贴要求另计
theorem portableCertificate :
    portableGate true false true true true = false ∧
    portableGate true true false true false = true ∧
    portableGate true true true true false = false ∧
    portableGate true true true false true = true := by decide

--@ 34698 14444 | 仅钢印编号满足法条编号选项，但不满足规章非铁金属牌与非铁线悬挂要求 | 固定机关已检，牌含核准注册号、显眼，金属输入限合格非铁牌
theorem tagExtra :
    safeDisplay true false false = (true,false) ∧ safeDisplay false true false = (true,false) ∧
    safeDisplay false true true = (true,true) := by decide

def pressureChecks (operating valve maximum : Nat) (equipped untouched : Bool) :=
  (equipped && decide (operating ≤ maximum),untouched && decide (valve ≤ maximum))
--@ 34684 34787 | 实际运行压力与安全阀加载分别不得超过证载上限，法定装置具备亦不容篡改 | 仅文字比较，证载与规章安全上限一致
theorem twoPressures :
    pressureChecks 40 41 40 true true = (true,false) ∧
    pressureChecks 41 40 40 true true = (false,true) ∧
    pressureChecks 40 40 40 true false = (true,false) := by decide

def defect (discovered harmful revoked urgent : Bool) (days : Nat) :=
  (discovered,harmful,revoked && urgent,harmful && decide (days ≤ 14))
--@ 34703 14447 14470 | 所有人发现危及安全缺陷须立即报，授权检查员认定危害公共安全要退役并14日报，危险致摘证另须立即书报 | 末两位分别为紧急通知触发和普通退役通知及时。固定授权在役检查员，危险与退役事实另给
theorem unsafeReports :
    defect true false false false 0 = (true,false,false,false) ∧
    defect true true true true 14 = (true,true,true,true) ∧
    defect true true true true 15 = (true,true,true,false) := by decide

def storageGate (actual design diameter volume : Nat) :=
  (decide (actual > 50),decide (design > 50 ∧ diameter > 6 ∧ volume > 1))
def exceptionsAir (diver refiller substation stamp secure standards : Bool) :=
  (diver && refiller) || (substation && stamp && secure && standards)
--@ 34709 14444 | 储气压力超过50的法定证门槛与设计压力、直径和容积合取的规章定检门槛不可互代 | 仅非豁免整量英制，设计压力不低于储气压力。规章门槛未过不推法定放行
theorem airScope :
    storageGate 51 60 6 2 = (true,false) ∧ storageGate 51 60 7 1 = (true,false) ∧
    storageGate 50 60 7 2 = (false,true) ∧ storageGate 51 60 7 2 = (true,true) := by decide

--@ 34709 | 潜水员用罐须充装机构检查，法定电力公司变电站用罐另需印记、封锁与合标检查维护 | 两个互不重叠例外，固定无车辆、救火或液压用途
theorem specificAir :
    exceptionsAir true false false false false false = false ∧
    exceptionsAir true true false false false false = true ∧
    exceptionsAir false false true true false true = false ∧
    exceptionsAir false false true true true true = true := by decide

def assignedAir (policy carrier moved : Bool) :=
  (policy && carrier && !moved,moved || !(policy && carrier))
def fundingAir (n fee : Nat) := n*fee
--@ 34711 14486 | 保险且由保险检查员检查才免部门两年常检，移位须重作地区工程检查员首检 | 两位为仅靠合格保险检查或另需地区检查，固定首检已过，移位另验，排除7.01(2)
theorem movedAir :
    assignedAir true true false = (true,false) ∧ assignedAir true false false = (false,true) ∧
    assignedAir true true true = (false,true) := by decide

def noticeAir (location submitted orders : Bool) (days : Nat) :=
  (location,submitted && orders && decide (days ≤ 14))
--@ 34712 34713 14486 | 所有人位置通知与保险人检后报告各有责任主体，第14日附全命令可过，位置未报仍独立缺项 | 固定合格表格与收件人，保险人报告含全部适用规则，州消防主管与检查主任均已分别处理
theorem notificationsAir :
    noticeAir false true true 14 = (false,true) ∧ noticeAir true true false 14 = (true,false) ∧
    noticeAir true true true 15 = (true,false) := by decide

--@ 34716 34717 34712 | 每次空气罐检查费另预缴，单违反§40非§41所引34至39范围；漏报位置进入50美元上限支 | 不推欠费无其他后果。固定两次同费率、直接条文违反，无另规；未取监禁分支
theorem airFeeDistinction (fee : Nat) :
    fundingAir 2 fee = fee+fee ∧
    (let charge := fun (s f : Nat) => decide (34 ≤ s ∧ s ≤ 39 ∧ f ≤ 50)
     charge 40 50 = false ∧ charge 37 50 = true ∧ charge 37 51 = false) := by
  constructor
  · exact Nat.two_mul _
  · decide

def ultra (diam head1 head2 top bottom : Nat) :=
  decide (diam ≤ 36 ∧ 2 ≤ head1 ∧ 2 ≤ head2 ∧ 2 ≤ top ∧ 2 ≤ bottom)
--@ 34714 14486 | 直径36可取超声路径；同为八区仅分布合规才过，37不因加测而适用 | 限厚度测量替代资格，固定分区不重叠与其余报告条件，规章仍用许可性措辞
theorem zonesAir :
    ultra 36 2 2 2 2 = true ∧ ultra 36 1 3 2 2 = false ∧ ultra 37 3 3 3 3 = false := by decide

def clearance (gap : Nat) (strapped removable waived fullRecord visible : Bool) :=
  decide (gap ≥ 12) || (strapped && removable) || (waived && fullRecord && visible)
--@ 14485 | 12英寸净距，绑带式可移便携例外与酌情豁免两支独立；获准仍须完整记录和可见可接近 | 固定外检可及，记录含净距不足与完成内外检两项
theorem roomAir :
    clearance 12 false false false false false = true ∧
    clearance 11 true true false false false = true ∧
    clearance 11 false false true true false = false ∧
    clearance 11 false false true true true = true := by decide

def airEquipment (gauge limit : Nat) (asme national interference protectedV : Bool) :=
  (decide (2*gauge ≥ 3*limit),asme && national && (!interference || protectedV))
--@ 34710 14487 14488 | 委托制定压力表与安全装置规则，刻度至少1.5倍与阀门合标及避免干扰各自必要 | 数值仅作法条逻辑测试，既定最大压力，干扰指直接连接有风险，排除露天冰冻特殊情形
theorem delegatedGates :
    airEquipment 149 100 true true false false = (false,true) ∧
    airEquipment 150 100 true true true false = (true,false) ∧
    airEquipment 150 100 true true true true = (true,true) := by decide

def airPhases (sectionVIII part3 credential distribution : Bool) :=
  (sectionVIII,part3 && credential && distribution)
--@ 14484 14489 | 初造VIII卷条件不覆盖后续焊修的第三部分、R证及表格分发 | 2021版初造，限规章采纳文字；表格含附件和签署，未断言新证足以治愈初造
theorem repairAir :
    airPhases true true false true = (true,false) ∧
    airPhases true true true false = (true,false) ∧ airPhases false true true true = (false,true) := by decide

def ammonia (valve bindingRules requested furnished : Bool) :=
  (valve,valve && bindingRules,!requested || furnished)
--@ 34718 34720 | 氨压缩机须有安全阀，装有不等于已满足另行制定的有效规则，索取规则另触发供给 | 固定委员会已制定有效规则，第三位只判依请求提供义务
theorem ammoniaRules :
    ammonia true false true true = (true,false,true) ∧
    ammonia true true true false = (true,true,false) ∧
    ammonia false true false false = (false,false,true) := by decide

--@ 34721 34704 34715 | 氨阀规则变更回指听证与生效条款，依文义仅新锅炉建造特别延迟，非该类不自动等六月 | 固定纯氨压缩机变更、已备案并符合其余程序，排除同时修改锅炉建造
theorem amendmentScope :
    amendment 6 10 true = true ∧ amendment 6 8 true = false ∧
    ruleClock 0 true false false false = true ∧ ruleClock 0 true true false false = false := by decide

def refrigeration (apartments tons : Nat) (federal farm : Bool) :=
  decide (5 ≤ apartments ∧ 20 ≤ tons) && !(federal || farm)
--@ 34722 14490 | 公寓恰五户系统恰20吨同时越过两个小规模排除，联邦辖下仍例外；适用者启用前首检和逐年复检 | 非私人住宅或交通工具，农用只测专用，不推混用；首检可由合格在役检查员
theorem coolingScope :
    refrigeration 5 20 false false = true ∧ refrigeration 4 20 false false = false ∧
    refrigeration 5 19 false false = false ∧ refrigeration 5 20 true false = false := by decide

def refrigerationCodes (ash15 ash34 iiar2 iiar4 : Bool) :=
  (ash15 && ash34 && iiar2,ash15 && ash34 && iiar4)
--@ 14491 14492 | 闭路氨制冷初造与安装均涉两项ASHRAE，另各核IIAR 2或4，取其中一个无法替代 | 固定闭路氨且对应各期指定版本，安装为15及34的2022版和4的2020版，未编码外标内容
theorem coolingStandards :
    refrigerationCodes true true true false = (true,false) ∧
    refrigerationCodes true true false true = (false,true) ∧
    refrigerationCodes true false true true = (false,false) := by decide

def records (hp pressure : Nat) :=
  (decide (9 < hp),decide (9 ≤ hp ∧ 25 < pressure))
--@ 34724 34733 | 日维护清单与每日记录相异的完整条件，含恰九马力且超过25psi，及超过九马力而不超过25psi | 同一固定蒸汽炉，非住宅、联邦、农业等排除，分别看操作员和主管义务，不能推其他日志全免
theorem recordsDelta (hp pressure : Nat) :
    (records hp pressure).1 ≠ (records hp pressure).2 ↔
    hp = 9 ∧ 25 < pressure ∨ 9 < hp ∧ pressure ≤ 25 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [records]
  omega

def attendance (hp : Nat) :=
  if hp < 9 then 0 else if hp ≤ 250 then 1 else if hp ≤ 500 then 2 else 3
def staffing (hp visits : Nat) (periodic remote manned : Bool) :=
  match attendance hp with
  | 0 => true
  | 1 => periodic
  | 2 => periodic && remote && decide (4 ≤ visits ∧ visits ≤ 6)
  | _ => manned
--@ 34723 34724 34733 | 恰9马力第46条周期值守含日志所需维护，即使第46A条清单门槛未过。251至500马力还需远控及每班四至六检 | 单台非豁免蒸汽炉，整数马力，周期项含同楼、停机装置和全套要求，含清单和记录不重复主张
theorem overlappingLogs :
    attendance 9 = 1 ∧ records 9 26 = (false,true) ∧
    staffing 250 3 true false false = true ∧ staffing 251 3 true true false = false ∧
    staffing 500 4 true true false = true ∧ staffing 501 6 true true false = false := by decide

def evidenceRepeat (licensed repeated : Bool) (days : Nat) :=
  !licensed && repeated && decide (7 < days)
--@ 34723 34725 34739 | 无证持续超过一周再发现触发初步证据，和违反46条罚金10至300的成立判断分开 | 第二次同为无证，取严格过一周不判恰同一时刻。§47前条按无证语境回指46而非46A，排除制造厂等特例
theorem repeatedFinding :
    evidenceRepeat false true 8 = true ∧ evidenceRepeat false true 6 = false ∧
    evidenceRepeat false false 8 = false ∧
    (let fine := fun (proved : Bool) (d : Nat) => proved && decide (10 ≤ d ∧ d ≤ 300)
     fine false 10 = false ∧ fine true 10 = true ∧ fine true 301 = false) := by decide

def greaterThanNine (input output : Nat) :=
  (decide (9 * 41840 < input),decide (9 * 33475 < output))
--@ 34726 14470 34724 | 用铭牌每小时输入与输出两种折算，不预取整时九马力清单触发差恰为仅一项越过相应乘积 | 以整数Btu/h计，两种法定取值读法作敏感性分析，不认定可任选低结果，排除铭牌缺损
theorem heatInput (i o : Nat) :
    (greaterThanNine i o).1 ≠ (greaterThanNine i o).2 ↔
    (376560 < i ∧ o ≤ 301275 ∨ i ≤ 376560 ∧ 301275 < o) := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [greaterThanNine]
  omega

def specialPlant (engine aggregate : Nat) (water engineer : Bool) :=
  decide (engine ≤ 50 ∧ aggregate ≤ 250) || (water && engineer)
def studentGate (age : Nat) (pupil evidence : Bool) :=
  (evidence && (pupil || decide (18 ≤ age)),decide (18 ≤ age))
--@ 34727 | 特定厂执照发动机50及锅炉总250边界，场内水力特例还须工程师证 | 固定指定厂书面请求、能力可信，主机大半年全场内水力且低水期辅助蒸汽，特例仅可授
theorem plantException :
    specialPlant 50 250 false false = true ∧ specialPlant 51 250 true false = false ∧
    specialPlant 50 251 false true = false ∧ specialPlant 51 251 true true = true := by decide
--@ 34729 | 二等司炉考试学生例外不放宽就业使用年龄 | 学生限列举职业学校课程或岗位，第二位只问持证后就业年龄
theorem vocationalLimit :
    studentGate 17 true true = (true,false) ∧ studentGate 17 false true = (false,false) ∧
    studentGate 18 false true = (true,true) := by decide

def nuclearRoster (senior engineer assistant : Nat) (supervised : Bool) :=
  decide (senior ≥ 1 ∧ engineer ≥ 1 ∧ assistant ≥ 1) && supervised
def entryOperator (months : Nat) (authorized : Bool) :=
  decide (12 ≤ months) && authorized
--@ 34730 34731 34732 | 助理报考须至少一年特定经验和合格签证；持证助理需受监督，主管工程师不能直接替代每班运行工程师名额 | 年限按整月，异人各岗，固定同一厂一班，签证为签署书面培训经验证明，非其他监管许可
theorem distinctStaff :
    entryOperator 11 true = false ∧ entryOperator 12 true = true ∧
    nuclearRoster 2 0 1 true = false ∧ nuclearRoster 1 1 1 false = false ∧
    nuclearRoster 1 1 1 true = true := by decide

def education (hours : Nat) (specialCourse approved finalCertificate topics : Bool) :=
  approved && finalCertificate && topics && decide ((if specialCourse then 6 else 30) ≤ hours)
--@ 34727 14459 14460 14462 | 五年期内特种证6小时与普通证30小时不可混同，普通课题须覆盖而分项学时是建议，认可机构与最终证书另验 | 普通工程师、司炉与特种主动续期。认可按消防主管会商主任，转学仅取最终获认定学时。特种课题另足
theorem certificateHours :
    education 6 true true true true = true ∧ education 6 false true true true = false ∧
    education 30 false true false true = false ∧ education 30 false true true false = false ∧
    education 30 false true true true = true := by decide

def inactiveRoute (request fee accepted : Bool) :=
  (request && fee,request && fee && accepted)
--@ 14463 14459 | 续期时书面请求非活动并缴费，若准予，继续教育不足不等同于未续失效，但仍不得操作或主管 | 固定普通工程师，第二位为非活动状态本身的禁业。不比较其他禁业
theorem renewalStatus :
    inactiveRoute true true true = (true,true) ∧ inactiveRoute true false true = (false,false) ∧
    inactiveRoute true true false = (true,false) ∧ education 29 false true true true = false := by decide

def examInterval (gap score : Nat) (writtenRequested accepted : Bool) :=
  (decide (60 ≤ gap),decide (70 ≤ score) || (writtenRequested && accepted))
--@ 34742 34754 | 同级再申请至少60天与通常笔试70分分别判断；有正当理由书面申请获准仅口试者另行处理 | 固定普通工程师或司炉考试，除上诉，豁免输入为已准不考笔试，不用豁免补救已考不及格
theorem scoreLimits :
    examInterval 59 70 false false = (false,true) ∧ examInterval 60 69 false false = (true,false) ∧
    examInterval 60 0 true true = (true,true) := by decide

def examinerPanel (people other : Nat) (request fee representative : Bool) :=
  (request && fee && decide (people = 3),decide (other = 0) || (decide (other = 1) && representative))
--@ 34747 34749 34744 | 保险检查员考试公司书面请求及交费、三检查员考委、陪同一名须属雇主或拟雇主代表 | 普通非申诉考试，最多一人可记笔记。人数仅计法定考委
theorem panelLimit :
    examinerPanel 3 1 true true true = (true,true) ∧ examinerPanel 2 1 true true false = (false,false) ∧
    examinerPanel 3 0 false true false = (false,true) := by decide

def examineAuthority (chief supervisor inspector marshal funded : Bool) :=
  (chief || inspector,chief || supervisor || inspector,marshal && funded)
--@ 34740 34760 34762 | 司炉及工程师与油燃技师考官名列范围分别计，年度拨款用于考试装置之权限属于消防主管 | 燃油监督检查员若兼普通检查员另给双身份；拨款限章内考查工程师司炉设备，非燃油装置拨款
theorem examinerAllocation :
    examineAuthority false true false false true = (false,true,false) ∧
    examineAuthority true false false false true = (true,true,false) ∧
    examineAuthority false false false true false = (false,false,false) ∧
    examineAuthority false false false true true = (false,false,true) := by decide

def lostCredential (gap : Nat) (lost proven incompetent : Bool) :=
  (lost && proven,decide (12 ≤ gap),incompetent)
--@ 34745 34751 | 检查员证遗失可凭满意证明免试补件，但停任满一年证失效需重考，无能力另应撤证 | 停任按整月；第一位仅遗失证明分支，不能使已失效资格复活，排除其他届满
theorem credentialLoss :
    lostCredential 11 true true false = (true,false,false) ∧
    lostCredential 12 true true false = (true,true,false) ∧
    lostCredential 0 false false true = (false,false,true) := by decide

def tempGate (authorized trained exam permit carried driver : Bool) :=
  (authorized && trained && exam,permit && carried && driver)
--@ 34735 34741 34756 34737 | 短租方获授权并完成训练考试才进入临证发放路径，实际操作另须随身临证及有效驾照 | 需证的机械动力非蒸汽紧凑型，固定年龄等条件，排除农业等例外；第二位只测携带
theorem compactDocs :
    tempGate true true true true true false = (true,false) ∧
    tempGate false true true false false true = (false,false) ∧
    tempGate true true true true true true = (true,true) := by decide

def permitSpan (firstYear : Bool) : Nat := if firstYear then 28 else 14
def issueGap (old next : Nat) := decide (old + 45 ≤ next)
def expiryGap (old next : Nat) (firstYear : Bool) :=
  decide (old + permitSpan firstYear + 45 ≤ next)
--@ 34756 9351 | 临证任意45日一次按发证间隔读，与届满后留足45日读法的精确差异，宽度等于原证持续日数 | 分析性半开日段，按完整有效期且租约全期，第二次是新发非续期。不把规章文字直接断作禁发期
theorem rentalBand (old next : Nat) (initial : Bool) :
    issueGap old next ≠ expiryGap old next initial ↔
      old + 45 ≤ next ∧ next < old + 45 + permitSpan initial := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [issueGap,expiryGap]
  omega

--@ 34756 9351 | 给定两次申请相距天数，前证14日与当年首证28日在届满时钟下只于59至72日有差异 | 发证日为第0日，取下一日开始时为前日结束，满45日另判培训要求
theorem rentalChange (later : Nat) :
    expiryGap 0 later false ≠ expiryGap 0 later true ↔ 59 ≤ later ∧ later < 73 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [expiryGap,permitSpan]
  omega

--@ 34756 9351 | 所有候选间隔判断都不变，当且仅当不含59至72日；相隔65日原证换长度可变，按发证计则不变 | 各候选均为独立档案、两次新发，排除其他临证及培训障碍，是两种时长比较而非真实修法前后认定
theorem rentalPopulation (pool : Nat → Prop) :
    ((∀ d, pool d → expiryGap 0 d false = expiryGap 0 d true) ↔
      (∀ d, pool d → d < 59 ∨ 73 ≤ d)) ∧ issueGap 0 65 = true ∧
    expiryGap 0 65 false = true ∧ expiryGap 0 65 true = false := by
  refine ⟨⟨?_,?_⟩,by decide⟩
  · intro equal d h
    have outside : ¬ (59 ≤ d ∧ d < 73) := fun mid => (rentalChange d).mpr mid (equal d h)
    omega
  · intro outside d h
    apply Classical.byContradiction
    intro ne
    have := (rentalChange d).mp ne
    have := outside d h
    omega

def retrain (elapsed : Nat) := decide (45 < elapsed)
--@ 9351 | 规章另有超过届满45天再租时的重训考试义务，按满45天门槛读存在已满但未超过的一日节点 | 仅比较严格超过与满，不推当日免一般培训或可自动拿证
theorem trainingBoundary :
    expiryGap 0 73 true = true ∧ retrain (73-28) = false ∧ retrain (74-28) = true := by decide

def trainee (registered direct category apprenticeTeacher carrying : Bool) :=
  registered && direct && category && !apprenticeTeacher && carrying
--@ 34736 9353 | 学徒训练许可以登记为前提，操作期间适类正式持证人直接指导且学徒证随身 | 适格培训期，依法登记、已获证，排除其他特殊项目
theorem supervisedLift :
    trainee true true true true true = false ∧ trainee true true false false true = false ∧
    trainee true true true false false = false ∧ trainee true true true false true = true := by decide

def fineFloor (obstruct enables : Bool) := if enables then 1000 else if obstruct then 250 else 500
def newLicense (revoked penalized written practical : Bool) :=
  if revoked || penalized then written && practical else written
--@ 34738 34755 | 妨碍检查、一般违规、放任无证分别有250、500、1000罚金下限，受罚者或撤证者再申皆需笔试实操并过 | 三种独立单项，最高3000，选罚金。普通对照固定所属类别仅要求笔试，非所有类别
theorem hoistingPenalty :
    fineFloor true false = 250 ∧ fineFloor false false = 500 ∧ fineFloor false true = 1000 ∧
    newLicense false false true false = true ∧ newLicense false true true false = false ∧
    newLicense true false true true = true := by decide

def singleAppeal (days votes : Nat) (hoist commissioner : Bool) :=
  decide (days ≤ 7 ∧ 2 ≤ votes) && (hoist == commissioner)
--@ 34757 34758 | 单考官拒停撤证一周内申诉，起重与司炉分投职业许可专员和消防检查主任，三人团二票足 | 限条列单考官决定，投票是待给事实，不含临证。起重另遵§53(c)规章程序
theorem appealForum :
    singleAppeal 7 2 true true = true ∧ singleAppeal 7 2 false true = false ∧
    singleAppeal 7 2 false false = true ∧ singleAppeal 8 3 true true = false ∧
    singleAppeal 7 1 true true = false := by decide

def dueHoist (months fee : Nat) (initial : Bool) :=
  (decide (12 < months ∧ months ≤ 24),decide ((if initial then 75 else 60) ≤ fee))
def liftingEducation (general specific : Nat) (inactiveApproved : Bool) :=
  inactiveApproved || decide (1 ≤ general ∧ 1 ≤ specific)
--@ 34759 9352 | 起重初发证以超过12不超24月内生日定位，初发及续费下界75与60，普通1A续期两学时不可只修设备 | 生日为输入，非闰日，未服现役，第二位仅法定最低额。获准非活动状态另排继续教育门槛
theorem liftRenewal :
    dueHoist 12 75 true = (false,true) ∧ dueHoist 24 60 true = (true,false) ∧
    dueHoist 13 60 false = (true,true) ∧ liftingEducation 0 2 false = false ∧
    liftingEducation 1 1 false = true ∧ liftingEducation 0 0 true = true := by decide

def firmPermit (own designated trained : Bool) (hours : Nat) :=
  own && designated && trained && decide (4 ≤ hours)
--@ 34735 9354 9355 | 仅自有场地经营公司豁免中，2A内部证要求四学时且现场负责监督不能由培训替代 | 固定获专门授权的设备与企业在职培训计划，其他§53(g)条件足，监督员全程在场持州证
theorem internalTraining :
    firmPermit true true true 3 = false ∧ firmPermit true true true 4 = true ∧
    firmPermit true false true 4 = false ∧ firmPermit false true true 4 = false := by decide

def chartAccess (signals literate visible : Bool) (intermediate : Nat) :=
  (signals && literate,visible && decide (2 ≤ intermediate))
def higherThreshold (other : Nat) := max 2 other
--@ 9356 9357 9358 | 1A会读载重图不代替现场可见图表，臂架吊机至少两个中间位。若另有可比更高保护下限则取高 | 最大最小位另足，条件性应用OSHA冲突条款，不断言联邦另有具体较高下限
theorem craneEvidence :
    chartAccess true true true 1 = (true,false) ∧ chartAccess false true true 2 = (false,true) ∧
    chartAccess true true false 2 = (true,false) ∧
    (∀ n : Nat, higherThreshold n ≠ 2 ↔ 2 < n) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  intro n
  unfold higherThreshold
  omega

def incidentReports (call report : Nat) := decide (call ≤ 1 ∧ report ≤ 48)
def reinstate (days deadline : Nat) (agreed : Bool) := decide ((if agreed then deadline else 10) < days)
--@ 9359 9360 34735 | 应报事故1小时电话与48小时书面并行；另有紧急停证令时10日未听证须恢复，合意另期除外 | 事故发生即知，操作员报告；停证与责令停机不同。听证实际未举行且非缺席，天数为检查时已经过天数
theorem liftIncident :
    incidentReports 1 48 = true ∧ incidentReports 2 48 = false ∧ incidentReports 1 49 = false ∧
    reinstate 11 14 false = true ∧ reinstate 11 14 true = false ∧ reinstate 15 14 true = true := by decide

def combinedVisit (externalMonths internalMonths : Nat) (permits due concurrent : Bool) :=
  (decide (externalMonths ≤ 12) && (!permits || decide (internalMonths ≤ 36)),due && concurrent)
--@ 34764 34765 | 热水炉年外检、结构准许则三年内检；内检到期年度同时进行才免外检费 | 限第70条设备、部门收费、整月，第二位为外检不收费，与频率合规独立
theorem combinedFees :
    combinedVisit 12 36 true true true = (true,true) ∧
    combinedVisit 12 36 true true false = (true,false) ∧
    combinedVisit 12 37 true false true = (false,false) ∧
    combinedVisit 12 37 false false false = (true,false) := by decide

def waterInspector (resident competent company shop national chief : Bool) :=
  (resident,competent && company && (!shop || (national && chief)))
--@ 34764 34767 34769 34770 | 热水锅炉首检可由合格保险检查员完成，个人须有能力证，公司另有本州持证雇员下限；外州锅炉厂其他检查员另核委员会证及主任批准 | 个人非居民不否定公司另有一名本州合格居民，外州限授权保险人雇员，工厂检验非安装首检
theorem waterInspection :
    waterInspector true true true false false false = (true,true) ∧
    waterInspector true false true false true true = (true,false) ∧
    waterInspector false true true true true true = (false,true) ∧
    waterInspector true true true true true false = (true,false) := by decide

def waterNotice (external requested hydro cancellation : Bool) (days : Nat) :=
  (!external && requested,hydro,decide (days ≤ 14),cancellation)
--@ 34766 34772 34771 | 热水锅炉外检虽无应请求14日准备通知，已要求水压试验仍须准备；保险人检后报告与即时退保报告各自独立 | 第三位按检后已过整日，第四位为已取消保险触发，排除新装迟检
theorem threeClocks :
    waterNotice true true true true 14 = (false,true,true,true) ∧
    waterNotice false true false false 15 = (true,false,false,false) := by decide

def valveRecord (setting maximum : Nat) (both protectedCopy : Bool) :=
  (decide (setting ≤ maximum),both && protectedCopy)
def boilerFine (amount : Nat) :=
  (decide (50 ≤ amount ∧ amount ≤ 500),decide (amount ≤ 5000))
--@ 34768 34773 34775 | 热水炉安全阀超证载压力与证件未记不同使用人是独立问题，刑罚选罚金50到500与可开民事罚单5000上限分开 | 固定所有人与使用人不同，证件易读防污且其余栏全；罚金不叠加，不推必开单
theorem valveAndRecord :
    valveRecord 60 60 false true = (true,false) ∧ valveRecord 61 60 true true = (false,true) ∧
    boilerFine 500 = (true,true) ∧ boilerFine 501 = (false,true) ∧
    boilerFine 5001 = (false,false) := by decide

def classifications (welder process learner district : Bool) :=
  (welder && process && learner,district)
--@ 34777 34778 | 管道技工资格分类至少含焊工、工艺管道及学徒，与派地区工程检查员应考官分开 | 第二位限指定职业许可部门检查员，非排斥其他类别
theorem pipeExams :
    classifications true true false true = (false,true) ∧
    classifications true true true false = (true,false) := by decide

def sprinkler (licensed learning supervised : Bool) (helpers journey : Nat) :=
  licensed && learning && supervised && decide (helpers ≤ journey)
def lawfullyWorking (authorized exempt : Bool) := authorized || exempt
--@ 34776 34779 34781 | 学徒须由持证消防喷淋承包商雇用且学习协助，承包商亲自监督不能代替按熟练工人数设的雇用总上限，另须学徒执照 | 固定预先申请及缴费，非水系统例外。第一门检雇用和监督，第二门单看资格
theorem sprinklerRoster :
    sprinkler true true true 2 1 = false ∧ sprinkler true true true 2 2 = true ∧
    lawfullyWorking false false = false ∧ lawfullyWorking true false = true := by decide

def exceptionHydrant (employee contractor hydrant other : Bool) :=
  (employee || contractor) && hydrant && !other
--@ 34785 34779 | 公共供水常雇员或获准为其服务承包商的辖内消火栓应急维修例外不及其他喷淋部件 | 比较整项工作是否全落例外，兼做另一部件只否定整项豁免
theorem hydrantOnly :
    lawfullyWorking false (exceptionHydrant true false true false) = true ∧
    lawfullyWorking false (exceptionHydrant false true true true) = false ∧
    lawfullyWorking false (exceptionHydrant false false true false) = false := by decide

def onsiteExempt (regular plantWork college : Bool) :=
  regular && plantWork && college
def systemSize (limit actual : Nat) (allSizes exempt : Bool) :=
  exempt || allSizes || decide (actual ≤ limit)
--@ 34783 34784 34782 | 学院常雇员本场所所需管道与制冷维修各有排除，外聘不因学院场所获免，制冷执照另可取得不限设备尺寸资格 | 固定学院与所需本业，外聘不适用工程师司炉例外。尺寸为可比较的同单位分类上限
theorem campusService :
    onsiteExempt true true true = true ∧ onsiteExempt false true true = false ∧
    systemSize 10 11 false (onsiteExempt true true true) = true ∧
    systemSize 10 11 false (onsiteExempt false true true) = false ∧
    systemSize 10 11 true false = true := by decide

def contractorApplication (designated ownApplication transferable : Bool) :=
  designated && ownApplication && !transferable
def sprinklerFine (repeatViolation : Bool) (d : Nat) :=
  if repeatViolation then decide (50 ≤ d ∧ d ≤ 500) else decide (10 ≤ d ∧ d ≤ 100)
--@ 34780 34779 34786 | 喷淋承包申请需指定法定代表同期本人申请，受让不替代，实际无证营业首犯与再犯罚金重叠50至100 | 前项仅申请筛选。后项固定实际无证经营及违法成立、选择罚金，非仅申请失败受罚
theorem contractorPenalty :
    contractorApplication true false false = false ∧ contractorApplication true true true = false ∧
    (∀ d, (sprinklerFine false d && sprinklerFine true d) = true ↔ 50 ≤ d ∧ d ≤ 100) := by
  refine ⟨by decide,by decide,?_⟩
  intro d
  simp [sprinklerFine]
  omega

def potable (hp pressure temp heat gallons : Nat) :=
  decide (3 < hp ∧ pressure ≤ 160 ∧ temp ≤ 210 ∧
    (200000 < heat ∨ 210 < temp ∨ 120 < gallons))
--@ 14478 | 饮水热水设备该类先限定温度不超210华氏度，再排除三指标均不超者，内层超温支恒不改变范围 | 限4.01(2)(d)，英制，不消除HLW安全装置例外中的保留义务，不推其他分项不适用
theorem redundantTemperature (h p t b g : Nat) :
    potable h p t b g = true ↔
    3 < h ∧ p ≤ 160 ∧ t ≤ 210 ∧ (200000 < b ∨ 120 < g) := by
  simp [potable]
  omega

def boilerStandards (section4 nb1 nb3 : Bool) :=
  (section4,nb1,section4 && nb3)
--@ 14479 14481 14480 | 供热锅炉初造、安装、恢复原规范的重建分别引入第IV卷、安装第一部、第三部加第IV卷 | 取2021版，分阶段布尔贡献，非全套技术要求
theorem heatingStandards :
    boilerStandards true true false = (true,true,false) ∧
    boilerStandards true false true = (true,false,true) ∧
    boilerStandards false true true = (false,true,false) := by decide

def oldCode (existing compliant maintained designated exceptionRule registered : Bool) :=
  if existing then compliant && maintained && designated && !exceptionRule
  else compliant && registered
--@ 14443 14448 14449 | 新装强制注册与既有设备按原用途延续路径分开，既有须安装时合规、持续维护且无另规 | 固定制造和安装阶段各依当时适用规范，登记含NB及文件可查，仅检本续用条款
theorem legacyUse :
    oldCode true true true true false false = true ∧ oldCode true true false true false false = false ∧
    oldCode true true true true true true = false ∧ oldCode false true true true false false = false := by decide

def heatRecovery (built : Nat) (sectionI installed : Bool) :=
  (decide (built ≤ 20000501) || sectionI,installed)
def repairPower (weld part3 credential supervised : Bool) (days : Nat) :=
  if weld then part3 && credential else supervised && decide (days ≤ 7)
--@ 14465 14467 14469 | 余热蒸汽发生器2000年5月1日后建造触发安装时采纳第I卷另验，安装规范不同 | 合法年月日，固定安装时所采为2021版及安装按NBIC第一部，仅测余热特别条款，不免除其他建造要求
theorem generatorDate :
    heatRecovery 20000501 false true = (true,true) ∧ heatRecovery 20000502 false true = (false,true) ∧
    heatRecovery 20000502 true false = (true,false) := by decide

--@ 14468 | 动力炉外管机械维修受主管监督且七日内报，焊修另核第三部及R证 | 各分支固定其他表格记录和报告义务，不把机械修报期移用于焊修
theorem repairTiming :
    repairPower false false false true 7 = true ∧ repairPower false true true true 8 = false ∧
    repairPower true true false true 1 = false ∧ repairPower true true true false 8 = true := by decide

def assurance (atomic nb1 xi nb2 nb3 : Bool) :=
  (atomic && nb1,atomic && xi && nb2 && nb3)
def temperatureTest (temp : Nat) (authorized : Bool) := decide (temp ≤ 120) || authorized
--@ 14472 14474 14475 14477 | 核能设施非受火容器亦在范围内，安装与在役检修标准独立，法定检查员同意才过文字温度例外 | 仅检查标准引入及许可节点，法规英制上限，专业检验条件另验
theorem vesselAssurance :
    assurance true true false true true = (true,false) ∧ assurance true false true true true = (false,true) ∧
    temperatureTest 120 false = true ∧ temperatureTest 121 false = false ∧
    temperatureTest 121 true = true := by decide

def pipeScope (nominal heat pressure : Nat) :=
  decide (4 ≤ nominal ∧ (750 < heat ∨ 1025 < pressure))
--@ 14458 | 发电站其他管系最低覆盖以公称4及温压任一越阈为条件，误把内层写成合取时漏掉恰一项越阈 | 英制原列数字，限新增最低范围，不推其余管系全免
theorem coveredPiping (n h p : Nat) :
    pipeScope n h p ≠ decide (4 ≤ n ∧ 750 < h ∧ 1025 < p) ↔
      4 ≤ n ∧ ((750 < h ∧ p ≤ 1025) ∨ (h ≤ 750 ∧ 1025 < p)) := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [pipeScope]
  omega

def reserveCap (regular : Nat) :=
  5 + (min regular 30 - 15)/3 + (min regular 80 - 30)/5 + (regular - 80)/10
def reserveOfficer (approved duty : Bool) (regular reserve : Nat) :=
  approved && duty && decide (reserve ≤ reserveCap regular)
--@ 34792 34793 34794 | 城市采纳后预备队递增上限按三、五、十人分段，须在勤才随赋正式权责 | 固定非特别法城市、合法指派与任命；按完整人数档，超额只表示名册方案不合，不断言已任者当然失权
theorem policeCaps :
    reserveCap 15 = 5 ∧ reserveCap 17 = 5 ∧ reserveCap 18 = 6 ∧ reserveCap 30 = 10 ∧
    reserveCap 80 = 20 ∧ reserveCap 89 = 20 ∧ reserveCap 90 = 21 ∧
    reserveOfficer true true 90 21 = true ∧ reserveOfficer true false 90 21 = false := by decide

def listedReserve (town ordinary accepted listed : Bool) :=
  !accepted || (listed && (!town || ordinary))
--@ 34795 34796 34797 | 采纳后预备警任命须至迟在采纳日已列入法定名单，镇条另明定任命受第31章约束 | 固定已有合格预备队，town真取非特别法已采纳13A镇，假仅比较城市13B文字，不消灭11条约束
theorem appointmentDeltas :
    listedReserve true false true true = false ∧ listedReserve true true true true = true ∧
    listedReserve false true true false = false ∧ listedReserve true true false false = true := by decide

def annualCount (window off : Nat) := (365 / window)*off
--@ 34798 34799 34800 34801 34802 34803 34804 | 六个单独适用的警察轮休制度，每个365日完整不重叠周期的最低休数恰为第17条年下限12、24、45、52、60、104 | 分别固定六类地方接受史及适用，未跨年滚算。应急推迟须尽快补休且不得抵年假。仅算术对读，不推总数达标即周期合规
theorem restFloors :
    annualCount 30 1 = 12 ∧ annualCount 15 1 = 24 ∧ annualCount 8 1 = 45 ∧
    annualCount 7 1 = 52 ∧ annualCount 6 1 = 60 ∧ annualCount 7 2 = 104 := by decide

def petition (registered signed days : Nat) (statewide : Bool) :=
  decide (registered ≤ 10*signed ∧ (if statewide then 90 else 30) ≤ days)
--@ 34803 | 五日制请愿10%条件相同，市镇选举30日与州选90日导致列票差异的精确条件 | 地方先未通过，已核签且送适格机关，票决通过另需就该问有效票中过半
theorem petitionGap (n signatures lead : Nat) :
    petition n signatures lead false ≠ petition n signatures lead true ↔
    n ≤ 10*signatures ∧ 30 ≤ lead ∧ lead < 90 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [petition]
  omega

def overtime (base offered : Nat) (enhanced : Bool) :=
  decide ((if enhanced then 3 else 2)*base ≤ 2*offered)
def fallbackComp (adopted impossible : Bool) (base offered : Nat) :=
  !adopted && impossible && overtime base offered true
--@ 34806 34811 34807 | 同为已授权六天42小时，单独采17B与单独采17G的支付下界差在原时薪至一点五倍之间；未采17B另可用不能补休时的17C | 同一正式警员，单位整数分、无更高定额。对照仅看各条现金率门槛，不裁两条并采，排除其他劳动法
theorem higherPay (base offered : Nat) :
    (overtime base offered false ≠ overtime base offered true ↔
      base ≤ offered ∧ 2*offered < 3*base) ∧
    fallbackComp false true 20 30 = true ∧ fallbackComp true true 20 30 = false ∧
    fallbackComp false false 20 30 = false := by
  refine ⟨?_,by decide⟩
  rw [ne_eq,Bool.eq_iff_iff]
  simp [overtime]
  omega

def holiday (required onDuty shortage chief : Bool) := (required && shortage,onDuty && chief)
def estateDue (covered death paid : Bool) := covered && death && !paid
--@ 34805 34810 34809 | 须于七月四日工作的一般警员不能额外休息时另获工资，主管特别条款不以代休能否安排为前提，死亡时17A应付未补款归遗产 | 已采纳，第17F只判指定主管，不算双计，不将17F直接纳入17E
theorem terminalPay :
    holiday true true false true = (false,true) ∧ holiday true true true false = (true,false) ∧
    holiday false false true true = (false,false) ∧
    estateDue true true false = true ∧ estateDue true true true = false := by decide

def delegateLeave (delegate inState : Bool) (days : Nat) :=
  delegate && inState && decide (days ≤ 2)
--@ 34808 | 参加本州警察协会年会正式代表可免到勤不扣薪两日，第三日不由本条给付 | 已实际参会，区分普通参加人
theorem delegateDays :
    delegateLeave true true 2 = true ∧ delegateLeave true true 3 = false ∧
    delegateLeave false true 1 = false := by decide

def stationDuty (population endorsements : Nat) :=
  (decide (30000 < population),decide (30000 < population ∨ 10 ≤ endorsements))
def matron (station assigned cityCovered boston : Bool) :=
  (station && assigned,station && !assigned && (cityCovered || boston))
--@ 34812 34813 | 非波士顿人口30000与30001，指定站点强制性同十名女性居民书面推荐要求反向变化 | 固定最近联邦普查，第二位只验推荐门槛，按§19两句回指从窄不推废除§18任命，历史性别文字不认定现行可执行
theorem matronThreshold :
    stationDuty 30000 9 = (false,false) ∧ stationDuty 30000 10 = (false,true) ∧
    stationDuty 30001 9 = (true,true) := by decide

--@ 34816 34817 | 法定站点含暂拘逮捕者地点，附女看守则立即召，无附设时按城市条件尽快转移 | 固定女性被捕到站，转送目的地波士顿另有规定，不推变更管辖
theorem custodialRoute :
    matron true true true false = (true,false) ∧ matron true false false true = (false,true) ∧
    matron true false true false = (false,true) ∧ matron false false true false = (false,false) := by decide

def cadet (age : Nat) (bos : Bool) := decide (18 ≤ age ∧ age ≤ (if bos then 25 else 23))
--@ 34818 | 警员培训生波士顿上限额外覆盖仅24与25岁 | 当地公民居民、地方批准、体格品格等另足，仅年龄
theorem bostonCadet (age : Nat) :
    cadet age true ≠ cadet age false ↔ age = 24 ∨ age = 25 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [cadet]
  omega

def policing (accepted schoolAuthorized employed : Bool) :=
  (accepted || schoolAuthorized,employed)
def countyBadge (duty metal visible textOK : Bool) :=
  !duty || (metal && visible && textOK)
--@ 34790 34867 | 可任停车管理员的采纳地或获停车规则授权学校，与县警须县雇员且在勤明佩金属章分开 | 停车员仅第90章列明权限，县警铭文含County Police及县名，不从停车身份推出县警权
theorem policeRoles :
    policing false true false = (true,false) ∧ policing false false true = (false,true) ∧
    countyBadge true true true false = false ∧ countyBadge true true true true = true := by decide

def inspectionOffice (governor authorized sheriffApproval gift : Bool) :=
  (governor,governor && authorized,sheriffApproval,gift)
--@ 34789 34815 34868 34828 | 管理规则须州长认可，与检查员携章许可、县治安官下属机构人员授权是不同主体门槛；因公收礼另触免职 | 第一位限部门制定所需批准，第二位含专员授权，第三位限机构职员非副手，末位间接收礼也算
theorem separateAuthorities :
    inspectionOffice true false true false = (true,false,true,false) ∧
    inspectionOffice false true false true = (false,false,false,true) ∧
    inspectionOffice true true false true = (true,true,false,true) := by decide

def clerkDuty (appointed noChief octoberOne : Bool) (days : Nat) :=
  (appointed && decide (7 < days),noChief && octoberOne)
--@ 34830 | 镇委任警长后八日仍未通知与无警长镇十月一日全员名单是不同义务 | 固定未报，第二位仅表示当日应报
theorem annualPolice :
    clerkDuty true false false 7 = (false,false) ∧ clerkDuty true false false 8 = (true,false) ∧
    clerkDuty false true true 0 = (false,true) := by decide

-- Hypothetical competing effective dates. Neither clock is an adjudication.
structure Inquiry where
  underColor : Bool
  protectedCare : Bool
  lawfulHere : Bool
  compelled : Bool
  staff : Bool
  otherAgent : Bool
  priorRecipient : Bool
  newStateAgency : Bool
  supplies : Bool
  usesResources : Bool

def trigger (f : Inquiry) :=
  f.underColor && f.protectedCare && f.lawfulHere && !f.compelled
def originalBlock (f : Inquiry) :=
  trigger f && f.staff && f.supplies && f.priorRecipient
def amendedBlock (f : Inquiry) :=
  trigger f && (f.staff || f.otherAgent) &&
  ((f.supplies && (f.priorRecipient || f.newStateAgency)) || f.usesResources)
def newOnly (f : Inquiry) :=
  trigger f && (f.staff || f.otherAgent) &&
   ((f.supplies && (f.priorRecipient || f.newStateAgency)) || f.usesResources) &&
   (!f.staff || !f.supplies || !f.priorRecipient)
def prohibitAt (effective today : Nat) (f : Inquiry) :=
  if effective ≤ today then amendedBlock f else originalBlock f
--@ 34866 | 保护医疗调查协助禁令扩张恰限共同要件、新主体及新行为范围齐备而旧主体、旧受领方或提供行为至少缺一 | 固定同一州或地方执法机关与依法行事，联邦法强制优先排除，资源支按独立行为读；不判施行日期
theorem shieldScope (f : Inquiry) :
    (amendedBlock f ≠ originalBlock f ↔ newOnly f = true) ∧
    (originalBlock f = true → amendedBlock f = true) := by
  unfold originalBlock amendedBlock newOnly
  generalize trigger f = g
  cases f
  simp only
  decide +revert

--@ 34866 | 采用不同生效日，日期落在较早节点起至较晚节点前且恰为新增禁止行为，判断才改变 | 合法日序，两节点有先后。按既定法版本比较，未证明选用何时钟，不反推旧法积极授权
theorem shieldDate (early late day : Nat) (f : Inquiry) (h : early ≤ late) :
    prohibitAt early day f ≠ prohibitAt late day f ↔
      early ≤ day ∧ day < late ∧ newOnly f = true := by
  unfold prohibitAt
  by_cases h₁ : early ≤ day
  · by_cases h₂ : late ≤ day
    · simp [h₁,h₂,Nat.not_lt_of_ge h₂]
    · simpa [h₁,h₂,Nat.lt_of_not_ge h₂] using (shieldScope f).1
  · have h₂ : ¬ late ≤ day := fun p => h₁ (Nat.le_trans h p)
    simp [h₁,h₂]

--@ 34866 | 任意调查集逐案判断不变，当且仅当时钟分歧期间没有新增禁止行为 | 案件含行为日及全部事实，比较仅限第63条b款而非整体法律后果
theorem shieldDocket (pool : Nat → Inquiry → Prop) (a b : Nat) (h : a ≤ b) :
    (∀ d f, pool d f → prohibitAt a d f = prohibitAt b d f) ↔
    (∀ d f, pool d f → a ≤ d → d < b → newOnly f = false) := by
  constructor
  · intro eq d f atPool lower upper
    apply Bool.eq_false_iff.mpr
    intro on
    exact (shieldDate a b d f h).mpr ⟨lower,upper,on⟩ (eq d f atPool)
  · intro noNew d f atPool
    apply Classical.byContradiction
    intro ne
    obtain ⟨lower,upper,on⟩ := (shieldDate a b d f h).mp ne
    rw [noNew d f atPool lower upper] at on
    contradiction

def inquiryCase (agent recipient resources compelled : Bool) : Inquiry :=
  ⟨true,true,true,compelled,!agent,agent,!recipient,recipient,!resources,resources⟩
def pairCase (f : Inquiry) :=
  (prohibitAt 20251105 20261230 f,prohibitAt 20270701 20261230 f)
--@ 34866 | 2026年12月30日分别仅变代理人、外州非执法机关、纯内部资源使用三种见证各使时钟输出不同，联邦强制则均否 | 候选时钟按签署后90日与编注日期，不认可两者同等效力；资源使用须确与调查相关
theorem shieldWitnesses :
    pairCase (inquiryCase true false false false) = (true,false) ∧
    pairCase (inquiryCase false true false false) = (true,false) ∧
    pairCase (inquiryCase false false true false) = (true,false) ∧
    pairCase (inquiryCase false false false false) = (true,true) ∧
    pairCase (inquiryCase false true false true) = (false,false) ∧
    prohibitAt 20270701 20270701 (inquiryCase false true false false) = true := by decide

def remedyAt (effective today : Nat) (f : Inquiry) :=
  (prohibitAt effective today f,decide (effective ≤ today) && amendedBlock f)
--@ 34866 | 对两版均禁止的协助，b款行为判定不变，新c款明文赋予总检察长寻求禁令等衡平救济路径却改变 | 仅指本条新增明文授权，假定存在需制止行为，不推必定起诉、胜诉或旧法无别的权源
theorem hiddenRemedy :
    let f := inquiryCase false false false false
    remedyAt 20251105 20261230 f = (true,true) ∧
    remedyAt 20270701 20261230 f = (true,false) := by decide

def licenseCheck (endorsements years : Nat) (oath kin : Bool) :=
  decide (endorsements ≥ 3 ∧ years ≥ 3) && oath && !kin
def disqualification (felony hearing approved : Bool) :=
  (!felony,!felony || (hearing && approved))
--@ 34821 34822 34861 34862 | 私探与安防均核三名无亲属关系且相识至少三年证明人；重罪记录下，安防另有听证后裁量适格路径 | 固定三名适格当地居民，各自年限取最短，其他专业要求足，不含窃听记录或原证处理，比较准入不推必发
theorem criminalHistory :
    licenseCheck 3 3 true false = true ∧ licenseCheck 3 2 true false = false ∧
    disqualification true true false = (false,false) ∧ disqualification true true true = (false,true) := by decide

def detectiveAd (advertises hiredInquiry employee licensed : Bool) :=
  advertises && hiredInquiry && !employee && !licensed
def securityAd (advertises electric security : Bool) := advertises && !(electric && security)
--@ 34819 34820 34860 | 有偿测谎查他人行为属侦探定义，独立无证招揽可触发；持证人雇员另排。安防安装广告仅一证仍缺 | 固定非豁免业务，排除公用事业电信等独立例外，未推测谎另法可行
theorem publicAdvertising :
    detectiveAd true true false false = true ∧ detectiveAd true true true false = false ∧
    securityAd true true false = true ∧ securityAd true true true = false := by decide

def renewalPrice (late original renew : Nat) := if 6 < late then original else renew
def clearanceCheck (first : Bool) (filing clearance : Nat) :=
  decide (filing ≤ (if first then 250 else 125) ∧ clearance ≤ 50)
--@ 34823 34864 | 私探逾六月续证改按原始费，安防原始与续证上限250与125，雇员背景证均50 | 分职业比较，非统一费额，按已过整月且不推逾期可执业
theorem renewalSchedule :
    renewalPrice 6 200 100 = 100 ∧ renewalPrice 7 200 100 = 200 ∧
    clearanceCheck true 200 50 = true ∧ clearanceCheck false 200 50 = false ∧
    clearanceCheck true 200 51 = false := by decide

def statementGate (sworn felony transparent : Bool) :=
  (sworn && !felony,sworn && transparent)
--@ 34825 34863 | 私探雇员须能宣誓未有重罪，安防雇员陈述是否有罪后另行安检，两项不能共用否定筛选 | 限真实完整声明、无道德败坏其他罪；安防第二位仅文件条件，不表示可雇或审查通过
theorem employmentDisclosure :
    statementGate true true true = (false,true) ∧ statementGate true false true = (true,true) ∧
    statementGate false false true = (false,false) := by decide

def laborGuard (entry laborPurpose knowing coercion : Bool) :=
  (entry && laborPurpose,knowing && coercion)
def uniformGuard (uniform left police armed recordsKept : Bool) :=
  (uniform && left && !police,!armed || recordsKept)
--@ 34824 34829 | 因组织职工进入工作场所与明知干预组工会权两项各可单独成立 | 固定持证人自身行为，未入场也可干预，仅考两项禁令
theorem laborRights :
    laborGuard true true true false = (true,false) ∧ laborGuard false false true true = (false,true) ∧
    laborGuard true true true true = (true,true) := by decide

--@ 34826 34827 | 统一着装左胸徽章不得含Police，携枪另触发机构逐日记录 | 固定守卫执勤且无禁用徽记，携行资格另足，记录含人员目的归属
theorem guardRecords :
    uniformGuard true true true true true = (false,true) ∧
    uniformGuard true true false true false = (true,false) := by decide

def event (boxing tough authorized dayMatch : Bool) (bond : Nat) :=
  boxing && !tough && authorized && dayMatch && decide (bond = 50000)
--@ 34831 34832 34833 | 普通拳击赛以戴拳套合法击打运动定义为输入，获准日及五万担保分开，类toughman不得使其许可化 | 普通赛事非特殊免担保，假定保证人与条件均合规，个案没收另有限制
theorem eventDate :
    event true false true true 50000 = true ∧ event true true true true 50000 = false ∧
    event true false true false 50000 = false ∧ event true false true true 10000 = false := by decide

def score (left right draw : Nat) :=
  if left > right+draw then 1 else if right > left+draw then 2 else 0
def amateur (events bouts : Nat) (supervised : Bool) :=
  supervised && decide (events ≤ 2 ∧ bouts ≤ 3)
--@ 34835 34836 | 普通三裁判全分散应判平局，业余制另优先遵指定组织规则及七日两锦标赛与午至次日零时半三场限制 | 两个场景对照。普通场固定裁判与医师在场，业余限获组织认可监督的拳击
theorem scoring :
    score 1 1 1 = 0 ∧ score 2 0 1 = 1 ∧ score 1 2 0 = 2 ∧
    amateur 2 3 true = true ∧ amateur 3 3 true = false ∧ amateur 2 4 true = false := by decide

def promoter (filed interest prepaid : Bool) :=
  (filed,!interest && !prepaid)
--@ 34837 34849 | 经理或推广合约赛前按期备案不能治愈持证人对自有场地拳手间接利益或提前付酬 | 固定合约其他条件和拳手参赛场地关系，不推委员会合同处理结果
theorem promoterDuties :
    promoter true true false = (true,false) ∧ promoter true false true = (true,false) ∧
    promoter false false false = (false,true) := by decide

def commissionPenalty (sectionNo amount : Nat) (rule discredit : Bool) :=
  (decide (32 ≤ sectionNo ∧ sectionNo ≤ 51) || discredit,
   (decide (32 ≤ sectionNo ∧ sectionNo ≤ 45) || rule) && decide (amount ≤ 2000))
--@ 34838 34848 | 违反第46条范围内直接条文可入一般处分，但不自动入第42条两千上限的32至45条行政罚分支 | 仅比较范围，假定确有相应法条违反且须持证，委员会规则违反另入；不推必罚
theorem penaltyScope :
    commissionPenalty 45 2000 false false = (true,true) ∧
    commissionPenalty 46 2000 false false = (true,false) ∧
    commissionPenalty 46 2000 true false = (true,true) ∧
    commissionPenalty 45 2001 false false = (true,false) := by decide

def ringEntry (age losses : Nat) (ordinary clearance discretion reexam : Bool) :=
  ordinary && decide (18 ≤ age) && (decide (age < 35) || (clearance && discretion)) &&
  (decide (losses < 6) || reexam)
--@ 34839 34841 34842 | 普通职业拳手恰35岁且十二月内六次指定失利，常规书面适赛证明、酌准与特别复查独立 | 排除世界冠军等例外，指定医师许可及重新检查按实际输入，可同次满足；无仍在生效的停赛
theorem ageRepeat :
    ringEntry 34 5 true false false false = true ∧ ringEntry 35 6 true true true false = false ∧
    ringEntry 35 6 true true true true = true ∧ ringEntry 35 6 false true true true = false := by decide

def rounds (mma title sanctioned : Bool) (count duration : Nat) :=
  (decide (count ≤ (if mma then 3 else 10)) || (title && sanctioned)) &&
    decide (duration ≤ (if mma then 5 else 3))
--@ 34840 | 冠军赛事先批准可超局数并不放宽每局分钟，综合格斗三局与拳击十局分别判断 | 固定无另触七十二小时职业累计上限，最长单局整分钟
theorem championship :
    rounds true true true 4 5 = true ∧ rounds true true true 4 6 = false ∧
    rounds false false false 10 3 = true ∧ rounds false false true 11 3 = false := by decide

def insuranceEvent (medical death : Nat) :=
  decide (10000 ≤ medical ∧ 100000 ≤ death)
--@ 34843 | 每名参赛人医疗与死亡险双下限不能用总保额代替 | 限普通需担保许可，委员会未定更高额
theorem insuranceSplit :
    insuranceEvent 10000 100000 = true ∧ insuranceEvent 9000 101000 = false ∧
    insuranceEvent 11000 99000 = false := by decide

def eventCents (tickets broadcast : Nat) :=
  (4*tickets + min (2*broadcast) 7500000,tickets)
def distributable (amount cost : Nat) := amount - cost
--@ 34845 34846 34853 | 门票4%和转播2%入委员会且转播项封顶75000，另1%拳手基金不入扣费后按镇分配余款 | 美元输入美分输出，非附带赛事、非迟延付费点播，按时付款。仅一镇且有正净余，年度11月1日前含当日
theorem eventFees :
    eventCents 10000 4000000 = (7540000,10000) ∧
    distributable (eventCents 10000 4000000).1 50000 = 7490000 ∧
    eventCents 10000 100000 = (240000,10000) := by decide

def summons (withinScope : Bool) (voters : Nat) :=
  (withinScope,decide (5 ≤ voters))
--@ 34850 34851 | 委员会辖内调查传证权与五名合法选民共同申请高等法院制止无证赛事是不同路径 | 第二位仅选民人数，已正式提出适格事实，非排除其他法定申请人
theorem judicialRoute :
    summons true 4 = (true,false) ∧ summons true 5 = (true,true) := by decide

def course (qualified exemptHost decision fee demonstration : Bool) :=
  (qualified && exemptHost,!decision && !fee && demonstration)
--@ 34852 34856 34857 | 认可学校合格监督课程可免普通证，免费无胜负技术展示可设特别许可。免证本身不能替代51条须持33条证条件 | 两个独立场景，51条另须合规，不推其他罪名成立
theorem demonstration :
    course true true false false false = (true,false) ∧
    course false false false false true = (false,true) ∧
    (let shield := fun licensed compliant : Bool => licensed && compliant
     shield false true = false ∧ shield true true = true) := by decide

def cityVeto (issueNotice days report : Nat) (vote mayor : Bool) :=
  (decide (issueNotice ≤ 24),decide (days ≤ 7) && vote && mayor,decide (report ≤ 24))
--@ 34854 34832 | 赛事证仅指定日有效且发证后城市可在七日内多数及市长批准禁止，双方各有24小时通知，迟发通知不自动移动法定起算 | 仅城市。合规禁止通知到达后委员会立即通知推广者、证应撤销；迟报后果不判
theorem localProhibition :
    cityVeto 25 7 24 true true = (false,true,true) ∧ cityVeto 24 8 10 true true = (true,false,true) ∧
    cityVeto 24 7 25 true false = (true,false,false) := by decide

def mower (sold offered held guards : Bool) := (sold || offered || held) && !guards
--@ 34859 | 仅存货待售已有制造厂合标准防护门槛，每次罚款至多五百 | 固定动力割草机，持有有出售意图，按已认定次数计上限
theorem saleIntent (count : Nat) :
    mower false false true false = true ∧ mower false false true true = false ∧
    (count+1)*500 = count*500+500 := by simp [mower,Nat.add_mul]

def activeDuty (active : Bool) (releasedDays : Nat) := active || decide (releasedDays ≤ 90)
--@ 34865 34759 | 职业许可部门证件与起重许可的合格现役军人均保留退役后至少90日保障，即使原续期已过 | 输入为退役后天数，固定适格、无停撤，后一日仅不在最低保障，不推当然失效
theorem militaryExtension :
    activeDuty true 0 = true ∧ activeDuty false 90 = true ∧ activeDuty false 91 = false := by decide

def mandate (workers months : Nat) (ordered noncompliance : Bool) :=
  ordered && decide (4 ≤ workers ∧ 6 < months) && noncompliance
--@ 34905 34918 | 木工作坊二楼以上通常四人，接令后六个月仍未装喷淋进入一千上限分支；三人不因同样期限被涵盖 | 固定业主已收消防主管指令，整月取超过六个月，不裁当天
theorem workOrder :
    mandate 4 7 true true = true ∧ mandate 3 7 true true = false ∧
    mandate 4 7 false true = false ∧ (∀ n : Nat, decide (n ≤ 1000) ↔ n < 1001) := by
  simp [mandate]
  omega

def highRise (height built : Nat) (hospital library : Bool) :=
  (decide (70 < height) && !hospital,
   decide (70 < height ∧ built < 19750101) && !hospital && !library)
--@ 34906 34907 | 两条高楼喷淋文字均排医院病房；旧楼条另排图书馆，只据一般文字会多纳入 | 高出平均地面英尺，建成日有效；排除宗教、电话、共管等其他例外。分列各条文字，不裁冲突适用
theorem libraryCase :
    highRise 71 19741231 false true = (true,false) ∧ highRise 71 19741231 true false = (false,false) ∧
    highRise 70 19741231 false false = (false,false) ∧ highRise 71 19750101 false false = (true,false) := by decide

def residentialTracks (height units : Nat) (built sale : Bool) :=
  let alarm := decide (height ≤ 70) && built
  let residualC := decide (height ≤ 70 ∧ 6 ≤ units) && !alarm
  let others := decide (height ≤ 70 ∧ 1 ≤ units ∧ units ≤ 5) && !alarm && !residualC
  (alarm,residualC,others,others && sale)
--@ 34908 34909 34911 34912 | 70英尺普通住宅新造触发26B，原有六户26C，三至五户剩余建筑26E另在转让时触发26F卖方义务 | 住宅非旅馆，六户以上公寓，排除26A等，built含实质改建，按各条适用范围比较，非完整探测规格
theorem alarmSplit :
    residentialTracks 70 6 true true = (true,false,false,false) ∧
    residentialTracks 70 6 false true = (false,true,false,false) ∧
    residentialTracks 70 5 false true = (false,false,true,true) ∧
    residentialTracks 70 3 false false = (false,false,true,false) := by decide

def batteryRoute (interval days minutes : Nat) (identified primaryPower : Bool) :=
  primaryPower || (identified && decide (interval ≤ 60 ∧ 7 ≤ days ∧ 4 ≤ minutes))
--@ 34910 34911 | 一两户适用场景，受监控电池须至少每分钟故障信号连续七天及指定状态四分钟报警；获批主电源另支 | 限位置已合规，按最大间隔秒、连续整日与分钟，其他认证及报警后故障信号另足
theorem batteryChecks :
    batteryRoute 60 7 4 true false = true ∧ batteryRoute 61 7 4 true false = false ∧
    batteryRoute 60 6 4 true false = false ∧ batteryRoute 60 7 3 true true = true := by decide

def residentialCO (occupied fossil garage : Bool) := occupied && (fossil || garage)
--@ 34913 | 住宅一氧化碳报警门槛为燃化石燃料设备或室内封闭停车任一，误写合取漏纳精确域 | 固定适用住宅，无另规豁免。租赁开始与年维护为后续，不推仅卖方义务
theorem coGap (r f g : Bool) :
    residentialCO r f g ≠ (r && f && g) ↔ r = true ∧ f ≠ g := by decide +revert

def gross (main basement : Nat) (water agriculture : Bool) :=
  water && !agriculture && decide (7500 < main+basement)
def nightclub (people : Nat) (prior : Bool) := decide (100 ≤ people) && prior
--@ 34914 34915 | 地下室纳入总面积后7500与7501分界独立于夜店百人及特定既存或早期许可条件 | 非农业非露天停车新造或重大改造，水量压力足，无危险替代；仅测夜店第二段，非排除其他超员路径
theorem mixedThresholds :
    gross 7000 500 true false = false ∧ nightclub 100 true = true ∧
    gross 7000 501 true false = true ∧ nightclub 99 true = false ∧
    gross 7000 501 true true = false := by decide

def housing (persons units : Nat) (adoptH adoptI newBuild water : Bool) :=
  (adoptH && water && decide (6 ≤ persons),adoptI && newBuild && decide (4 ≤ units) && !water)
--@ 34916 34917 | 地方均采纳的四户寄宿楼，六名合格房客在H有供水门槛，I新建缺水反须准用合规替代 | 已过H五年期限，非宿舍兄弟会等排除；人数排除二亲等内，第二位仅为I替代义务
theorem lodging :
    housing 6 4 true true true false = (false,true) ∧ housing 6 4 true true true true = (true,false) ∧
    housing 5 4 true true false true = (false,false) := by decide

def fireDevices (permit temporary repair immediate restored : Bool) :=
  (permit || (temporary && repair && immediate),restored)
def hydrantSnow (exempt concealed outlet : Bool) :=
  !exempt && (concealed || outlet)
--@ 34919 34920 | 消火栓紧急临断维修须即时通知且恢复另告，堆雪仅盖出口亦属禁止，指定公共雇员例外限后条 | 前者限建筑控制人，后者限道路设备。第二通知位为已恢复时是否通知
theorem hydrants :
    fireDevices false true true true false = (true,false) ∧
    fireDevices false true true false true = (false,true) ∧
    hydrantSnow false false true = true ∧ hydrantSnow true true true = false := by decide

def localOrders (consistent official suspected dog : Bool) :=
  (consistent,official && suspected,dog)
--@ 34921 34922 34923 | 消防首长地方规则须一致，公务所见疑似建筑违规须报主管部门，商业设施警犬另需向消防提供控制人资料 | 固定商业设施及有效基本规则，第一位仅一致性，第二位公务人员适格，第三位设施控制人义务
theorem orderDuties :
    localOrders false true true false = (false,true,false) ∧
    localOrders true true false true = (true,false,true) := by decide

def costOrder (valuation cost : Nat) (fixture : Bool) :=
  (fixture,decide (20*cost ≤ valuation))
--@ 34924 | 永久添附命令对业主，其他对占用人；两者支出均不得突破最近估值5% | 产权与占用分离，排除38B至I，使用人另付合理费用不计此处
theorem assessedCap :
    costOrder 1000 50 true = (true,true) ∧ costOrder 1000 51 false = (false,false) := by decide

def lostFire (suspicious unlawful unknown : Bool) (countedHours : Nat) :=
  let urgent := suspicious || unlawful || unknown
  (urgent,!urgent && decide (countedHours ≤ 48),suspicious)
--@ 34889 34926 34973 | 有财损火灾可疑、疑违法或原因不明立即报，其他48小时书报。仅可疑且地方首长已报另触法定调查和结果返告 | 计时剔除周日及节假日。第三位假定消防主管收到通报，其他仍有酌查及利害关系人告知
theorem noticeLoss :
    lostFire false false true 10 = (true,false,false) ∧ lostFire true false false 50 = (true,false,true) ∧
    lostFire false false false 48 = (false,true,false) ∧ lostFire false false false 49 = (false,false,false) := by decide

def schoolFire (grade hours : Nat) (immediate : Bool) :=
  (decide (1 ≤ grade ∧ grade ≤ 12),immediate && decide (hours ≤ 24))
--@ 34925 34889 | 一至十二年级学校未经许可点火，无财损或消防未出动仍须校长立即报并24小时书报；不以一般财损调查替代 | 固定该年级有教学，校内或校地，不判另有义务
theorem schoolReport :
    schoolFire 1 24 true = (true,true) ∧ schoolFire 12 25 true = (true,false) ∧
    schoolFire 5 1 false = (true,false) ∧ lostFire false false false 25 = (false,true,false) := by decide

def townHead (department engineer : Bool) :=
  if department then 0 else if engineer then 1 else 2
def localNeglect (wilful : Bool) (fine : Nat) := wilful && decide (25 ≤ fine ∧ fine ≤ 200)
--@ 34870 34889 34970 | 无消防部门镇依次以总工程师或镇议事会主席为首长，故意怠于履行调查义务入地方官员25至200罚档 | 固定当地发生财损及履责主体，0表示有部门另核，1总工程师2主席
theorem localSubstitute :
    townHead false true = 1 ∧ townHead false false = 2 ∧
    localNeglect true 25 = true ∧ localNeglect true 201 = false ∧ localNeglect false 100 = false := by decide

def fireRule (days amount : Nat) (heard knowing : Bool) :=
  (heard && decide (10 ≤ days),knowing && decide (100 ≤ amount ∧ amount ≤ 1000))
--@ 34871 34873 | 规则变更再听证提前十日与明知违反有效规则罚金100至1000分别判断 | 前位限委员会考虑变更，第二位独立假设有效且无特别罚则，不从程序瑕疵直接推规则失效
theorem fireRuleDates :
    fireRule 10 99 true true = (true,false) ∧ fireRule 9 100 true true = (false,true) ∧
    fireRule 10 1000 true false = (true,false) := by decide

def separateFee (units : Nat) :=
  if units = 1 then 50 else if units = 2 then 100 else if units ≤ 6 then 150 else 500
def alarmCharge (units : Nat) (together : Bool) :=
  if together then 0 else separateFee units
--@ 34872 34912 34913 | 转让烟警检查与一氧化碳检查同时进行，后者新增费归零；分开单户50双户100三至六户150七以上500 | 先取较具体户数，按整栋非单独户，分开费用是上限。六户以上仅给收费表，不假定必触发26F
theorem alarmFees :
    alarmCharge 1 false = 50 ∧ alarmCharge 2 false = 100 ∧ alarmCharge 6 false = 150 ∧
    alarmCharge 7 false = 500 ∧ alarmCharge 3 true = 0 := by decide

def oilWork (minor owner apprentice supervisor scope : Bool) :=
  (minor && owner) || (apprentice && supervisor && scope)
--@ 34874 34876 34877 | 业主在自有建筑做法定小项可免证，持学徒证一般协助须由证书涵盖该类安装的技师监督 | 非电气接线，限业主清洁滤网与普通协助，另有物业经理及其固定雇员路径
theorem burnerSupport :
    oilWork true true false false false = true ∧ oilWork false true false false false = false ∧
    oilWork false false true true false = false ∧ oilWork false false true true true = true := by decide

def oilTechnician (age days : Nat) (certifiedStaff : Bool) :=
  (decide (18 ≤ age ∧ 30 ≤ days),certifiedStaff)
--@ 34875 34879 | 个人技师年满18且30天申请间隔与企业由持证技师作业而免自持证条件分列 | 限重复申请和普通企业，申请合格不等同已获证
theorem technician :
    oilTechnician 18 30 false = (true,false) ∧ oilTechnician 17 30 true = (false,true) ∧
    oilTechnician 18 29 true = (false,true) := by decide

def burnerAppeal (appeal inspectors hearing : Nat) :=
  (decide (appeal ≤ 10),decide (inspectors = 3 ∧ hearing ≤ 30))
--@ 34878 | 技师拒停撤证十日可上诉，三名检查员三十日内听审另计 | 受不利法定主体，听证天数按上诉后计，原处分通知听证另足
theorem oilReview :
    burnerAppeal 10 3 30 = (true,true) ∧ burnerAppeal 11 3 30 = (false,true) ∧
    burnerAppeal 10 2 29 = (true,false) := by decide

def localArticle (published mailed : Nat) (hearing licensed : Bool) :=
  hearing && licensed && decide (7 ≤ published ∧ 7 ≤ mailed)
def injunction (violation qualifiedCourt : Bool) := violation && qualifiedCourt
--@ 34882 34886 | 非豁免营业储存许可听证需报纸与全体指定地主挂号信各提前七天，违法使用可由最高司法或高等法院限制 | 已有实质第13条违反是另给事实，法院有权非必须。排除许可变更等路径
theorem premiseLicense :
    localArticle 7 7 true true = true ∧ localArticle 7 6 true true = false ∧
    localArticle 6 7 true true = false ∧ injunction true true = true ∧ injunction true false = false := by decide

def garage (old vehicles people : Nat) (inhabited accessory : Bool) :=
  if old ≤ 19110701 then decide (vehicles ≤ 2 ∧ people ≤ 20) && !inhabited
  else accessory && decide (vehicles ≤ 3)
--@ 34883 34882 | 机动车内油料视作建筑内存放之例外，1911年7月1日已存在建筑最多两车且无居住及超20人活动，后建附属私人车库三车 | 日期为建成日，人数含列举各类最大值。仅排除第14条拟制，不豁免另存物
theorem garageDates :
    garage 19110701 3 1 false true = false ∧ garage 19110702 3 1 false true = true ∧
    garage 19110701 2 21 false true = false ∧ garage 19110701 2 20 false false = true := by decide

def transport (knowing regulated ordinary : Bool) (fine : Nat) :=
  let specific := knowing && regulated
  (specific && decide (fine ≤ 1000),!specific && ordinary && decide (fine ≤ 100))
--@ 34974 34884 34885 | 第9条规管易燃物运输明知违规优先适用15条，不能沿用16条百元普通罚金 | 另设16条普通构成事实，不推不知即属普通，排除其他特别条款，仅罚金
theorem articlePriority :
    transport true true true 500 = (true,false) ∧ transport true true true 50 = (true,false) ∧
    transport false true true 100 = (false,true) := by decide

def storageRecord (applied issued manufacture localLicense : Bool) :=
  (applied || issued,!manufacture || localLicense)
def expertExpenditure (funded assigned : Bool) := funded && assigned
--@ 34880 34881 | 爆炸物储存许可申请即视同意定期行政检查，烟火制造另有地方执照；消防主管可用年度拨款聘执法专家 | 检查限列举设施记录，专家协助并非当然有权检查，固定获指派的章内用途
theorem delegatedAssistance :
    storageRecord true false true false = (true,false) ∧
    storageRecord false false true true = (false,true) ∧ expertExpenditure false true = false ∧
    expertExpenditure true true = true := by decide

def stateBond (towns extra : Nat) := (decide (1 < towns),20000 + extra)
def singleBond (amount : Nat) (blanket : Bool) :=
  decide (amount ≤ (if blanket then 15000 else 10000))
def bondClaim (employee personal : Bool) := !(employee && personal)
--@ 34888 34890 34891 | 爆破普通及一揽保证上限一万与一万五，多地另可向州交两万加核增；雇员人身损害不走保证金 | 范围限债券路径，已获适格批准且损害因果满足，州债券按准用，未分配超额索赔
theorem bondRoutes :
    singleBond 12000 false = false ∧ singleBond 12000 true = true ∧
    stateBond 2 1000 = (true,21000) ∧ bondClaim true true = false ∧ bondClaim true false = true := by decide

def examBond (months fee : Nat) := (decide (months ≤ 3),fee/2,fee/2)
def enforcementSuit (state municipality covered : Bool) := (state || municipality) && covered
--@ 34892 34894 | 个人资质申请三月内考试，申请费考试证件均分；政府诉请高院衡平执行另有法定主体 | 固定偶数美分且发证，第二路径限州与市镇，不从考试延误推出违法操作
theorem certificateAndSuit :
    examBond 3 200 = (true,100,100) ∧ examBond 4 200 = (false,100,100) ∧
    enforcementSuit false false true = false ∧ enforcementSuit true false true = true ∧
    enforcementSuit false true false = false := by decide

def compensation (direct blasting explosion illegalStorage : Bool) :=
  (direct && blasting,explosion && illegalStorage)
--@ 34893 34895 | 作业直接损害无需过失证明，与违法储运物爆炸致伤的侵权路径不等价 | 固定致因及适格受害人，前项他人人身财产，后项违法者责任，不推责任竞合结果
theorem separateTorts :
    compensation true true false false = (true,false) ∧ compensation false false true true = (false,true) := by decide

def household (volatileQ otherGal : Nat) (approved domestic hydrant : Bool) :=
  (approved && domestic && decide (volatileQ ≤ 1 ∧ otherGal ≤ 10),!hydrant)
--@ 34896 34897 34898 | 住宅危险物一般禁止保留23条小额条件；消防栓防冻使用易燃液不因家庭数量获得例外 | 固定无另规，含挥发物合格容器单位夸脱及非挥发家用加仑。第二位仅问另作消防栓防冻
theorem householdException :
    household 1 10 true true true = (true,false) ∧ household 2 10 true true false = (false,true) ∧
    household 1 11 true true false = (false,true) := by decide

def heatingCases (elevation sand : Nat) (usedFuel unvented : Bool) :=
  (decide (4 ≤ elevation ∧ 2 ≤ sand),!usedFuel,!unvented)
--@ 34899 34900 34901 | 木地板建筑干燥炉两个最低距离均必要，二手列举燃料便炉与无排气液燃取暖器销售各有禁止 | 英寸。其他铺设要求已足；三类产品各自为独立交易，usedFuel表示二手列举便炉，不推工程合规
theorem applianceClasses :
    heatingCases 4 2 true false = (true,false,true) ∧ heatingCases 3 2 false true = (false,true,false) ∧
    heatingCases 4 1 false false = (false,true,true) := by decide

def productRules (size : Nat) (reignites hazardous : Bool) :=
  (reignites && hazardous,decide (size ≤ 14) && hazardous)
--@ 34902 34903 | 复燃装饰蜡烛与含14码以内童衣各有制定规则责任，认定火险后才可专门禁售 | 第二类还可禁制造。输入为各自已认定危险，不表示自动禁售
theorem productLimit :
    productRules 14 false true = (false,true) ∧ productRules 15 true true = (true,false) ∧
    productRules 12 true false = (false,false) := by decide

def residentialGas (made : Nat) (residential propane intermittent label : Bool) :=
  residential && !propane && if intermittent then !label else decide (19880601 < made)
--@ 34904 | 住宅用途非丙烷器具销售，非间歇自动点火以1988年6月1日后为界，间歇型另检可见标签 | 后者假定制造在本节生效后，排除热水器等明示类别、酒店和汽车旅馆。不推其他销售要求
theorem ignitionLabel :
    residentialGas 19880601 true false false false = false ∧
    residentialGas 19880602 true false false true = true ∧ residentialGas 20250101 true false true false = true ∧
    residentialGas 20250101 true false true true = false := by decide

def continued (actual : Bool) (days : Nat) :=
  (if actual then days*50 else 0,if actual then days*100 else 0)
def postedPenalty (posted removed : Bool) (fine : Nat) :=
  posted && removed && decide (fine ≤ 50)
--@ 34927 34928 34932 | 已通知持续违反规则命令与章内一般持续违法每日上限不同，非法移除张贴通知另有单次50上限 | 两种无特别罚则的独立样本，限实际通知后日数，移除只取罚金，不叠加
theorem continuing :
    continued true 3 = (150,300) ∧ continued false 3 = (0,0) ∧
    postedPenalty true true 50 = true ∧ postedPenalty true true 51 = false := by decide

def equitableCourt (order housing district superior : Bool) :=
  order && (housing || district || superior)
--@ 34936 34927 | 消防主管及地方首长合法命令的衡平执行并非只有高等法院 | 仅第34D条命令，固定管辖地域及合法申请，委员会规章不硬套
theorem equitableVenues :
    equitableCourt true true false false = true ∧ equitableCourt true false true false = true ∧
    equitableCourt true false false true = true ∧ equitableCourt false true true true = false := by decide

def fireImmunity (reasonable fraud malice crime : Bool) :=
  reasonable && !(fraud || malice || crime)
--@ 34930 | 保险机构依法合理披露的民刑保护排除欺诈、恶意或犯罪任一，不能限三者同时出现 | 固定主体及本条调查协助关联，接收官员保密另论，不从失去保护推责任成立
theorem disclosureBar (r a b c : Bool) :
    fireImmunity r a b c ≠ (r && !(a && b && c)) ↔
    r = true ∧ (a || b || c) = true ∧ (a && b && c) = false := by decide +revert

def assistance (ordered localArea : Bool) (month day : Nat) :=
  (ordered && localArea,decide (month < 2 ∨ (month = 2 ∧ day < 15)))
--@ 34931 34972 | 消防主管可令当地首长辖内协助，年度向保险专员报告需早于二月十五日 | 正常有效月日，当地已被请求协助，不推可延后年报
theorem fireStudy :
    assistance true true 2 14 = (true,true) ∧ assistance true true 2 15 = (true,false) ∧
    assistance true false 1 31 = (false,true) := by decide

def venueRisk (blocked overCapacity repeatConviction : Bool) (fine : Nat) :=
  (blocked || overCapacity) && decide (fine ≤ (if repeatConviction then 25000 else 5000))
def graveResult (reckless severe death : Bool) := reckless && (severe || death)
--@ 34933 34934 | 集会场所阻塞出口或超员即可触第一条，首次与再次定罪罚款上限不同；鲁莽法规违反致重伤死亡另核 | 已控制场地且造成或容许，固定无另三危险情形。后者须建筑或消防规范违反与因果已成立，reckless含恣意
theorem injuryDistinction :
    venueRisk true false false 5001 = false ∧ venueRisk false true true 25000 = true ∧
    venueRisk true false false 5000 = true ∧ graveResult true false false = false ∧
    graveResult true true false = true := by decide

def codeRepeat (prior continuing actual appealed timely : Bool) :=
  (prior || (continuing && actual)) && !(appealed && timely)
--@ 34935 | 再犯或实际通知后继续违反二择一，但在第143章第100条及时上诉审理中两支均排除 | 上诉未决是独立事实，非任意程序均可暂停
theorem reviewExclusion (a b c p t : Bool) :
    codeRepeat a b c p t ≠ (a || (b && c)) ↔
    p = true ∧ t = true ∧ (a = true ∨ (b = true ∧ c = true)) := by decide +revert

def permitTank (gallons : Nat) (water underground : Bool) :=
  decide (10000 < gallons) && !water && !underground
--@ 34939 34942 34696 | 同样一万零一加仑非水容器，地下状态改变消防许可支而不在第146章检验费容量文字中 | 只比较已落各自定义的考察对象，消防委员会管建设使用维护规则；费用为容量筛选
theorem tankJurisdiction :
    permitTank 10000 false false = false ∧ permitTank 10001 false false = true ∧
    permitTank 10001 false true = false ∧ (tankFee true false 10001 50).1 = true := by decide

def grantTank (stateAgency owns removal replacement : Bool) (grant cost : Nat) :=
  !stateAgency && owns && (removal || replacement) && decide (grant*2 ≤ cost)
--@ 34940 34941 | 合格地方政府移除或替换油罐补助至多半费，州属机关即使金额合格也排除 | 业主或运营者、地下罐条件、声明、期限和经费另足，未推有权领满
theorem removalGrant :
    grantTank false true false true 50 100 = true ∧ grantTank false true true false 51 100 = false ∧
    grantTank true true true true 50 100 = false := by decide

def oilUpgrade (units yearDate : Nat) (contact underground elevated complete : Bool) :=
  decide (1 ≤ units ∧ units ≤ 4) && contact && !underground && !elevated &&
  !(decide (19900101 ≤ yearDate) && complete)
--@ 34944 | 住宅一至四户油管升级，1990年元旦后含当日旧施工须同时具合规认证手续才能用排除，地下罐及完整高位条件另排 | 固定自用，接触含供回管，complete含所引两规合规、持证检查、证明及送交
theorem upgradeDate :
    oilUpgrade 4 19891231 true false false true = true ∧
    oilUpgrade 4 19900101 true false false true = false ∧
    oilUpgrade 4 19900101 true false false false = true ∧
    oilUpgrade 4 19891231 true false true false = false := by decide

def supervisedShow (lead fee : Nat) (written transferred approved : Bool) :=
  written && !transferred && approved && decide (15 ≤ lead ∧ fee ≤ 25)
def classifiedFine (seller : Bool) (d : Nat) :=
  if seller then decide (100 ≤ d ∧ d ≤ 1000) else decide (10 ≤ d ∧ d ≤ 100)
--@ 34945 34946 | 监督展示书面申请提前十五天，费至多25且不可转；另一般违法销售及持有罚金档仅在100相交 | 获批人员与安全核验另足。普通交易排除展示许可使用、州外直接运输等法定例外，罚金分支
theorem fireworksScope :
    supervisedShow 15 25 true false true = true ∧ supervisedShow 14 25 true false true = false ∧
    supervisedShow 15 25 true true true = false ∧
    (∀ d, (classifiedFine true d && classifiedFine false d) = true ↔ d = 100) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  intro d
  simp [classifiedFine]
  omega

def bondLimits (manufacture display extra : Nat) :=
  (decide (10000 ≤ manufacture),decide (display = 15000+extra))
def judgmentAction (judgment employee courseOfJob : Bool) (months : Nat) :=
  judgment && !(employee && courseOfJob) && decide (months ≤ 12)
--@ 34948 34950 34949 34951 | 制造保证下限一万，展示保证一万五加核增。追索要有判决且原诉十二月内提出，职务中雇员工伤排除 | 已满足地方核定额与其他要件，时限自原因发生至原诉，不误作判决后索赔期限
theorem judgmentLimit :
    bondLimits 10000 15000 200 = (true,false) ∧ bondLimits 10000 15200 200 = (true,true) ∧
    judgmentAction true false false 12 = true ∧ judgmentAction true false false 13 = false ∧
    judgmentAction true true true 10 = false := by decide

def signalPenalty (stored lifeProtection otherBreach : Bool) (amount : Nat) :=
  !(stored || lifeProtection) && otherBreach && decide (amount ≤ 500)
--@ 34952 34953 | 船或铁路信号虽列烟火，其储存或保护生命财产用途排除前四节，不由这些义务转入45条罚款 | 仅按相关四节为前提，储存与使用分情境，非全面豁免
theorem signalException :
    signalPenalty true false true 500 = false ∧ signalPenalty false true true 50 = false ∧
    signalPenalty false false true 500 = true := by decide

def stoveSales (flash weight : Nat) (specified packaging : Bool) :=
  decide (flash < 140) && !(specified && packaging && decide (5 ≤ weight))
--@ 34954 | 炉具抛光材料销售适用闪点严格小于140，特定铸造膏例外还须包装与毛重至少五磅 | 指定主体自用与标签、封装、用途和其他规则均作为前提，只作法规筛选
theorem stovePolish :
    stoveSales 139 4 true true = true ∧ stoveSales 139 5 true true = false ∧
    stoveSales 140 4 false false = false := by decide

def inspectionTrigger (institution inn interest : Bool) (months : Nat) :=
  ((institution || inn) && decide (3 ≤ months),interest)
--@ 34947 34957 | 受管机构及旅馆每三个月检查，适格利害关系人投诉另触现场调查而不必等到期 | 固定合理时间、管辖权、法定机关及必要授权。不推强制无令状进入所有场所
theorem inspections :
    inspectionTrigger true false false 3 = (true,false) ∧ inspectionTrigger false true true 2 = (false,true) ∧
    inspectionTrigger false true true 3 = (true,true) := by decide

def forfeiture (probable actual seized notice heard : Bool) :=
  (probable && actual,seized && notice && heard)
--@ 34958 34959 | 申请人有合理原因且实际怀疑可进入令状路径，依令扣押之后仍须通知及听审才可没收 | 合格法官与特定非法存放，第二位输入限依50条有效扣押，不推必然签发或没收
theorem seizureSteps :
    forfeiture true false false false false = (false,false) ∧
    forfeiture true true true true false = (true,false) ∧
    forfeiture true true true true true = (true,true) := by decide

def matchesSale (intact protectedBox closed needed explosive : Bool) :=
  (!(intact || (protectedBox && (closed || needed))),explosive)
--@ 34960 34961 | 商店存放火柴完好箱或合格容器临时必要开启可过保管门槛，爆响火柴另禁待售 | 固定备售库存，第二位为另行禁止，不判断处罚合并
theorem storedMatches :
    matchesSale true false false false true = (false,true) ∧
    matchesSale false true false true false = (false,false) ∧
    matchesSale false true false false false = (true,false) := by decide

def forestDrop (vehicle nearForest field intoForest permitted : Bool) :=
  (vehicle && (nearForest || field)) || (intoForest && !permitted)
--@ 34963 | 沿林地或旷野道路车上抛掷与未经法律许可置于林地分别触发 | 固定法列燃着物，许可但书仅修饰后支作字面比较
theorem roadAndForest :
    forestDrop true false true false false = true ∧ forestDrop false false false true false = true ∧
    forestDrop false false false true true = false := by decide

def ballPenalty (sale knowing repeated : Bool) (fine : Nat) :=
  (sale || knowing) && decide (fine ≤ (if repeated then 1000 else 500))
--@ 34964 | 法定危险球销售或明知使用，500以上罚金区分初次与再犯 | 固定法定危险性，排除制造及备售分支
theorem ballSales :
    ballPenalty true false false 501 = false ∧ ballPenalty false true true 501 = true ∧
    ballPenalty false false true 500 = false := by decide

def openParking (accepted exempt authority fireHead : Bool) :=
  !accepted || exempt || (authority && fireHead)
--@ 34965 | 地方采纳后露天停车经营须适格机关许可和消防首长批准，交通局所列场地及主体组合例外 | authority按波士顿交通专员或他地主管区分，豁免含法定承租持证者，非所有公共停车场
theorem parkingPermits :
    openParking true false true false = false ∧ openParking true false true true = true ∧
    openParking true true false false = true := by decide

def extinguisher (own trained department freeService : Bool) :=
  trained && (own || (department && freeService))
--@ 34967 | 自有设备由专训自家人员维护，或消防部门免费为公众补充且经培训两种例外 | 限本条分类发证规则适用，不包括个人随意自用、厂家初装等另支
theorem ownService :
    extinguisher true true false false = true ∧ extinguisher false true true false = false ∧
    extinguisher false true true true = true := by decide

def addressSign (posted practicable visible : Bool) := posted && (!practicable || visible)
--@ 34968 | 建筑均须附地址号，可行时还须最近通车道路可见，不能以不可见免安装 | 可行性及最近道路既定，限此两项
theorem numberRule :
    addressSign false false false = false ∧ addressSign true false false = true ∧
    addressSign true true false = false := by decide

def noVent (useIt sell allow offer : Bool) := useIt || sell || allow || offer
--@ 34969 34901 | 两条对共同范围内无排气液燃取暖器均及准许他人使用与仅要约，金额上限同为100 | 固定满足25B定义，不把重复禁令当两个可累加处罚
theorem sharedProhibition :
    noVent false false true false = true ∧ noVent false false false true = true ∧
    (∀ d : Nat, (noVent true false false false && decide (d ≤ 100)) = true ↔ d < 101) := by
  simp [noVent]
  omega

def novelty (date : Nat) (collectible temporary destined : Bool) :=
  !(collectible && decide (date < 19800101)) && !(temporary && !destined)
--@ 34971 | 儿童吸引型打火机旧藏品须早于1980元旦，州际暂存须无本州销售使用意图 | 固定符合定义，排除仅图案标识例外，日期为制造日
theorem antiqueLimit :
    novelty 19791231 true false true = false ∧ novelty 19800101 true false true = true ∧
    novelty 19800101 false true false = false ∧ novelty 19800101 false true true = true := by decide

def modelScope (commercial loaded modelShape recovery nonmetal : Bool) :=
  commercial && loaded && modelShape && recovery && nonmetal
--@ 34975 | 模型火箭专门规章定义须商制预装合格发动机、模型类型、可回收再飞及非金属结构 | 固定定义其余要素。未入定义不排除其他规管
theorem modelDefinition :
    modelScope true true true true false = false ∧ modelScope true true true true true = true ∧
    modelScope true false true true true = false := by decide

--@ 34866 | 对任意单案，早晚时钟的行为与本条新增救济二元输出不同，恰在分歧期且新版禁止。即使旧版也禁止，新增路径仍可独立检出 | 第二项只看c款明文，限存在待制止行为及其他救济前提，不把明文缺失等同于州无权
theorem fullOutputs (a b d : Nat) (f : Inquiry) (order : a ≤ b) :
    remedyAt a d f ≠ remedyAt b d f ↔ a ≤ d ∧ d < b ∧ amendedBlock f = true := by
  by_cases early : a ≤ d
  · by_cases late : b ≤ d
    · simp [remedyAt,prohibitAt,early,late,Nat.not_lt_of_ge late]
    · have keep := (shieldScope f).2
      cases old : originalBlock f <;> cases newer : amendedBlock f <;>
        simp [remedyAt,prohibitAt,early,late,Nat.lt_of_not_ge late,old,newer] at *
  · have late : ¬ b ≤ d := fun h => early (Nat.le_trans order h)
    simp [remedyAt,prohibitAt,early,late]

--@ 34866 | 全档案二元输出均不变当且仅当两个生效节点间连新条覆盖的旧有禁例也不存在 | 同一批事实仅改变生效日，比较本条文字后果，不是对案卷作实证统计
theorem docketWithRemedy (pool : Nat → Inquiry → Prop) (a b : Nat) (h : a ≤ b) :
    (∀ d f, pool d f → remedyAt a d f = remedyAt b d f) ↔
    (∀ d f, pool d f → a ≤ d → d < b → amendedBlock f = false) := by
  constructor
  · intro eq d f member lo hi
    apply Bool.eq_false_iff.mpr
    intro yes
    exact (fullOutputs a b d f h).mpr ⟨lo,hi,yes⟩ (eq d f member)
  · intro hn d f member
    apply Classical.byContradiction
    intro ne
    obtain ⟨lo,hi,yes⟩ := (fullOutputs a b d f h).mp ne
    rw [hn d f member lo hi] at yes
    contradiction

def alarmOnTransfer (home sale fossil garage : Bool) :=
  (residentialCO home fossil garage,home && sale)
--@ 34913 | 住宅无化石燃料及封闭停车并不消灭转让时的合规检查文字，原报警义务和转让检查不应共用触发器 | 固定(c)款检查，(d)款新建或等同改建可能叠加许可日规范
theorem COInspection (f g : Bool) :
    (alarmOnTransfer true true f g).1 ≠ (alarmOnTransfer true true f g).2 ↔
      f = false ∧ g = false := by decide +revert

def exposure (days : Nat) (citation : Bool) :=
  citation && decide (days ≤ 30)
--@ 34775 | 书面警告不等于可循30日程序申诉的民事罚单，起算为收到通知而非签发日 | 固定依法送达、已知收到时间，日序不跨法定顺延，不推责任成立
theorem receiptClock (sent delay appeal : Nat) (order : sent+delay ≤ appeal) :
    exposure (appeal-sent) true ≠ exposure (appeal-(sent+delay)) true ↔
    sent+30 < appeal ∧ appeal ≤ sent+delay+30 := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [exposure]
  omega
end MA.Safety60.Safety
#print axioms MA.Safety60.Safety.individualProjection
#print axioms MA.Safety60.Safety.twoLicenses
#print axioms MA.Safety60.Safety.examCount
#print axioms MA.Safety60.Safety.masterGate
#print axioms MA.Safety60.Safety.agencyBasis
#print axioms MA.Safety60.Safety.electricalReceipts
#print axioms MA.Safety60.Safety.signatureGate
#print axioms MA.Safety60.Safety.trainingDelta
#print axioms MA.Safety60.Safety.roleSwitch
#print axioms MA.Safety60.Safety.premisesWork
#print axioms MA.Safety60.Safety.learnerDispatch
#print axioms MA.Safety60.Safety.appointRoute
#print axioms MA.Safety60.Safety.districtLetters
#print axioms MA.Safety60.Safety.inspectorScope
#print axioms MA.Safety60.Safety.reportingLoss
#print axioms MA.Safety60.Safety.ordinaryRenewal
#print axioms MA.Safety60.Safety.provisional
#print axioms MA.Safety60.Safety.responseTriggers
#print axioms MA.Safety60.Safety.separateSections
#print axioms MA.Safety60.Safety.tankTransactions
#print axioms MA.Safety60.Safety.pressureOverlap
#print axioms MA.Safety60.Safety.inspectionFailure
#print axioms MA.Safety60.Safety.plansSeparate
#print axioms MA.Safety60.Safety.inspectionRoles
#print axioms MA.Safety60.Safety.heatingScope
#print axioms MA.Safety60.Safety.inspectorEntry
#print axioms MA.Safety60.Safety.filingDelay
#print axioms MA.Safety60.Safety.extensionRoute
#print axioms MA.Safety60.Safety.varianceReview
#print axioms MA.Safety60.Safety.locationDelta
#print axioms MA.Safety60.Safety.inheritedDelta
#print axioms MA.Safety60.Safety.everyInstallation
#print axioms MA.Safety60.Safety.workExamples
#print axioms MA.Safety60.Safety.sameFiling
#print axioms MA.Safety60.Safety.twoIntervals
#print axioms MA.Safety60.Safety.signerRisk
#print axioms MA.Safety60.Safety.distinctNotices
#print axioms MA.Safety60.Safety.overlappingStops
#print axioms MA.Safety60.Safety.preparation
#print axioms MA.Safety60.Safety.largeTankFee
#print axioms MA.Safety60.Safety.policyIssue
#print axioms MA.Safety60.Safety.portableCertificate
#print axioms MA.Safety60.Safety.tagExtra
#print axioms MA.Safety60.Safety.twoPressures
#print axioms MA.Safety60.Safety.unsafeReports
#print axioms MA.Safety60.Safety.airScope
#print axioms MA.Safety60.Safety.specificAir
#print axioms MA.Safety60.Safety.movedAir
#print axioms MA.Safety60.Safety.notificationsAir
#print axioms MA.Safety60.Safety.airFeeDistinction
#print axioms MA.Safety60.Safety.zonesAir
#print axioms MA.Safety60.Safety.roomAir
#print axioms MA.Safety60.Safety.delegatedGates
#print axioms MA.Safety60.Safety.repairAir
#print axioms MA.Safety60.Safety.ammoniaRules
#print axioms MA.Safety60.Safety.amendmentScope
#print axioms MA.Safety60.Safety.coolingScope
#print axioms MA.Safety60.Safety.coolingStandards
#print axioms MA.Safety60.Safety.recordsDelta
#print axioms MA.Safety60.Safety.overlappingLogs
#print axioms MA.Safety60.Safety.repeatedFinding
#print axioms MA.Safety60.Safety.heatInput
#print axioms MA.Safety60.Safety.plantException
#print axioms MA.Safety60.Safety.vocationalLimit
#print axioms MA.Safety60.Safety.distinctStaff
#print axioms MA.Safety60.Safety.certificateHours
#print axioms MA.Safety60.Safety.renewalStatus
#print axioms MA.Safety60.Safety.scoreLimits
#print axioms MA.Safety60.Safety.panelLimit
#print axioms MA.Safety60.Safety.examinerAllocation
#print axioms MA.Safety60.Safety.credentialLoss
#print axioms MA.Safety60.Safety.compactDocs
#print axioms MA.Safety60.Safety.rentalBand
#print axioms MA.Safety60.Safety.rentalChange
#print axioms MA.Safety60.Safety.rentalPopulation
#print axioms MA.Safety60.Safety.trainingBoundary
#print axioms MA.Safety60.Safety.supervisedLift
#print axioms MA.Safety60.Safety.hoistingPenalty
#print axioms MA.Safety60.Safety.appealForum
#print axioms MA.Safety60.Safety.liftRenewal
#print axioms MA.Safety60.Safety.internalTraining
#print axioms MA.Safety60.Safety.craneEvidence
#print axioms MA.Safety60.Safety.liftIncident
#print axioms MA.Safety60.Safety.combinedFees
#print axioms MA.Safety60.Safety.waterInspection
#print axioms MA.Safety60.Safety.threeClocks
#print axioms MA.Safety60.Safety.valveAndRecord
#print axioms MA.Safety60.Safety.pipeExams
#print axioms MA.Safety60.Safety.sprinklerRoster
#print axioms MA.Safety60.Safety.hydrantOnly
#print axioms MA.Safety60.Safety.campusService
#print axioms MA.Safety60.Safety.contractorPenalty
#print axioms MA.Safety60.Safety.redundantTemperature
#print axioms MA.Safety60.Safety.heatingStandards
#print axioms MA.Safety60.Safety.legacyUse
#print axioms MA.Safety60.Safety.generatorDate
#print axioms MA.Safety60.Safety.repairTiming
#print axioms MA.Safety60.Safety.vesselAssurance
#print axioms MA.Safety60.Safety.coveredPiping
#print axioms MA.Safety60.Safety.policeCaps
#print axioms MA.Safety60.Safety.appointmentDeltas
#print axioms MA.Safety60.Safety.restFloors
#print axioms MA.Safety60.Safety.petitionGap
#print axioms MA.Safety60.Safety.higherPay
#print axioms MA.Safety60.Safety.terminalPay
#print axioms MA.Safety60.Safety.delegateDays
#print axioms MA.Safety60.Safety.matronThreshold
#print axioms MA.Safety60.Safety.custodialRoute
#print axioms MA.Safety60.Safety.bostonCadet
#print axioms MA.Safety60.Safety.policeRoles
#print axioms MA.Safety60.Safety.separateAuthorities
#print axioms MA.Safety60.Safety.annualPolice
#print axioms MA.Safety60.Safety.shieldScope
#print axioms MA.Safety60.Safety.shieldDate
#print axioms MA.Safety60.Safety.shieldDocket
#print axioms MA.Safety60.Safety.shieldWitnesses
#print axioms MA.Safety60.Safety.hiddenRemedy
#print axioms MA.Safety60.Safety.criminalHistory
#print axioms MA.Safety60.Safety.publicAdvertising
#print axioms MA.Safety60.Safety.renewalSchedule
#print axioms MA.Safety60.Safety.employmentDisclosure
#print axioms MA.Safety60.Safety.laborRights
#print axioms MA.Safety60.Safety.guardRecords
#print axioms MA.Safety60.Safety.eventDate
#print axioms MA.Safety60.Safety.scoring
#print axioms MA.Safety60.Safety.promoterDuties
#print axioms MA.Safety60.Safety.penaltyScope
#print axioms MA.Safety60.Safety.ageRepeat
#print axioms MA.Safety60.Safety.championship
#print axioms MA.Safety60.Safety.insuranceSplit
#print axioms MA.Safety60.Safety.eventFees
#print axioms MA.Safety60.Safety.judicialRoute
#print axioms MA.Safety60.Safety.demonstration
#print axioms MA.Safety60.Safety.localProhibition
#print axioms MA.Safety60.Safety.saleIntent
#print axioms MA.Safety60.Safety.militaryExtension
#print axioms MA.Safety60.Safety.workOrder
#print axioms MA.Safety60.Safety.libraryCase
#print axioms MA.Safety60.Safety.alarmSplit
#print axioms MA.Safety60.Safety.batteryChecks
#print axioms MA.Safety60.Safety.coGap
#print axioms MA.Safety60.Safety.mixedThresholds
#print axioms MA.Safety60.Safety.lodging
#print axioms MA.Safety60.Safety.hydrants
#print axioms MA.Safety60.Safety.orderDuties
#print axioms MA.Safety60.Safety.assessedCap
#print axioms MA.Safety60.Safety.noticeLoss
#print axioms MA.Safety60.Safety.schoolReport
#print axioms MA.Safety60.Safety.localSubstitute
#print axioms MA.Safety60.Safety.fireRuleDates
#print axioms MA.Safety60.Safety.alarmFees
#print axioms MA.Safety60.Safety.burnerSupport
#print axioms MA.Safety60.Safety.technician
#print axioms MA.Safety60.Safety.oilReview
#print axioms MA.Safety60.Safety.premiseLicense
#print axioms MA.Safety60.Safety.garageDates
#print axioms MA.Safety60.Safety.articlePriority
#print axioms MA.Safety60.Safety.delegatedAssistance
#print axioms MA.Safety60.Safety.bondRoutes
#print axioms MA.Safety60.Safety.certificateAndSuit
#print axioms MA.Safety60.Safety.separateTorts
#print axioms MA.Safety60.Safety.householdException
#print axioms MA.Safety60.Safety.applianceClasses
#print axioms MA.Safety60.Safety.productLimit
#print axioms MA.Safety60.Safety.ignitionLabel
#print axioms MA.Safety60.Safety.continuing
#print axioms MA.Safety60.Safety.equitableVenues
#print axioms MA.Safety60.Safety.disclosureBar
#print axioms MA.Safety60.Safety.fireStudy
#print axioms MA.Safety60.Safety.injuryDistinction
#print axioms MA.Safety60.Safety.reviewExclusion
#print axioms MA.Safety60.Safety.tankJurisdiction
#print axioms MA.Safety60.Safety.removalGrant
#print axioms MA.Safety60.Safety.upgradeDate
#print axioms MA.Safety60.Safety.fireworksScope
#print axioms MA.Safety60.Safety.judgmentLimit
#print axioms MA.Safety60.Safety.signalException
#print axioms MA.Safety60.Safety.stovePolish
#print axioms MA.Safety60.Safety.inspections
#print axioms MA.Safety60.Safety.seizureSteps
#print axioms MA.Safety60.Safety.storedMatches
#print axioms MA.Safety60.Safety.roadAndForest
#print axioms MA.Safety60.Safety.ballSales
#print axioms MA.Safety60.Safety.parkingPermits
#print axioms MA.Safety60.Safety.ownService
#print axioms MA.Safety60.Safety.numberRule
#print axioms MA.Safety60.Safety.sharedProhibition
#print axioms MA.Safety60.Safety.antiqueLimit
#print axioms MA.Safety60.Safety.modelDefinition
#print axioms MA.Safety60.Safety.fullOutputs
#print axioms MA.Safety60.Safety.docketWithRemedy
#print axioms MA.Safety60.Safety.COInspection
#print axioms MA.Safety60.Safety.receiptClock

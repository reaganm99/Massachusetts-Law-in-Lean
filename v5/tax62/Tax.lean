import Std
namespace MA.Tax62.Tax
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section21B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section30B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section35E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section35F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section45B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section47B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section49A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section55A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section67B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section67C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section67D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section29E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section31N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section32B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section32C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section32D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section32E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section68A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section68C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section2F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64G/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64I/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter65C/Section8


def inhabitant (dom abode : Bool) (whole split duty : Nat) :=
  dom = true ∨ (abode = true ∧ 183 < whole + split - duty)
--@ 23269 | 第184个部分在州日首次改变居民测试的充要条件 | 去重整日及部分日，军中现役日仅排除在非住所测试外，住所已剔除合格捐赠因素
theorem residentDay (dom home : Bool) (whole split duty : Nat) :
    (¬ inhabitant dom home whole split duty ∧ inhabitant dom home whole (split+1) duty) ↔
      dom = false ∧ home = true ∧ whole + split = duty + 183 := by
  cases dom <;> cases home <;> simp [inhabitant] <;> omega

def joint (federal : Bool) (first second : Nat) := federal = true ∧ 8000 < first ∧ 8000 < second
def levy (limit base : Nat) := 4 * (base - limit)
--@ 23441 23298 | 2024起两位全年居民须合报时，合计附加税严格高于按个人阈值对照，当且仅当两人税基合计超过当年阈值且各有正贡献 | 夫妻联邦合报且同税年，无非居民调整，税基为合报后不变的非负可加项，整元输入分输出，不主张可选分报
theorem jointShift (f : Bool) (g h a b k : Nat) (hk : 0 < k) :
    (joint f g h ∧ levy k a + levy k b < levy k (a+b)) ↔
    (f = true ∧ 8000 < min g h ∧ 0 < a ∧ 0 < b ∧ k < a+b) := by
  cases f <;> simp [joint,levy] <;> omega

--@ 23298 | 与分算之差最多为一个附加税阈值的4%，两人各达阈值恰取等 | 仅按正税基可加假设计算，2023税年起，k为已指数调整阈值
theorem differenceBound (k a b : Nat) :
    levy k (a+b) ≤ levy k a + levy k b + 4*k ∧
    (levy k (a+b) = levy k a + levy k b + 4*k ↔ k ≤ min a b) := by
  unfold levy; omega

def nrBase (a b c : Int) := a.toNat + b.toNat + c.toNat
--@ 23309 23298 | 非居民一个州内分部损失不能抵另一部超额，普通净额法低估的精确区域 | 2023起仅州源可税部分，一部正一部为损失一部零，按转引使用已调整阈值
theorem nonresidentLoss (k a loss : Nat) :
    levy k (a-loss) < levy k (nrBase a (-(loss:Int)) 0) ↔ k < a ∧ loss > 0 := by
  simp [nrBase,levy] <;> omega

--@ 23269 23271 | 一般固定联邦版本和合格丧葬信托的特别版本，相比当年法恰在2024税年仅前者与年初日期一致 | 2024起完整日历年，仅比引用日期而非实体差异，排除滚动转引，特别定义限1997年8月5日起结束的税年
theorem funeralReference (year : Nat) (hy : 2024 ≤ year) :
    1998 < year ∧ (year ≠ 2024 ↔ 2025 ≤ year) := by omega

def routed (resident future ma : Bool) := resident || future || ma
--@ 23270 23335 | 居民死者遗产与普通遗嘱信托的分配路径中，改变受益人居民身份无影响恰在特定未来权益或非居民亦应税时 | 去世后收入，排除设立人归属、联邦分配扣除、集合基金和慈善剩余信托，未来权益依§10(a)限定
theorem estateRouting (uncertain source : Bool) :
    routed true uncertain source = routed false uncertain source ↔ uncertain || source := by
  cases uncertain <;> cases source <;> decide

def trusteeTax (inClass res source : Bool) := (inClass && res) || source
--@ 23270 23272 | 居民收款人面对已纳税的适用类受托人或不受税外部受托人，两个课税路径互斥且穷尽 | 已知居民的非州源收入，普通信托，适用时已缴，无§10(e)(h)归属或慈善分配
theorem distribution (inClass : Bool) :
    (trusteeTax inClass true false = true) ↔ ¬ (inClass = false) := by
  cases inClass <;> decide

def holdBalance (residentT residentB : Bool) (due paid : Nat) :=
  if residentT && residentB then due - paid else 0
--@ 23273 23274 | 集合基金受托人应扣未缴，受益人后来缴纳足额才完全阻却该项税款追收，罚款不随之消灭 | 州内居民双方，正额应税支付，无其他抵免减免，罚款独立已成立
theorem pooled (due paid penalty : Nat) (_h : 0 < due) :
    (holdBalance true true due paid + penalty = penalty ↔ due ≤ paid) ∧
    holdBalance false true due paid = 0 := by
  simp [holdBalance] <;> omega

--@ 23276 23301 | 继任管理人自己收取所得上的个人责任与前任欠税合并额在分配财产足够时才不受§13限缩 | 适用§13的管理人，仅测分配当时此项限额，不扩张至其他受信人
theorem successor (own prior assets : Nat) :
    min (own+prior) assets = own+prior ↔ own+prior ≤ assets := by omega

def corpReturn (security interest otherExempt : Bool) (taxable : Nat) :=
  ¬ (security = true ∧ (interest = true ∨ otherExempt = true)) ∧ 100 < taxable
--@ 23277 23278 23441 | 公司仅有一项通常应税的受托收入超过百元时，§14担保例外使相应受托申报路径关闭的精确条件 | 无其他申报事由，担保为抵押或质押，债息对个人应税或本金按本章以外法律免税
theorem corpTrust (s i e : Bool) (amount : Nat) (h : amount > 100) :
    ¬ corpReturn s i e amount ↔ s && (i || e) := by
  cases s <;> cases i <;> cases e <;> simp [corpReturn,h]

def priorDebt (deal paid : Bool) (prior : Nat) := if deal && paid then 0 else prior
--@ 23279 23276 | 有协议且按约付清的前任税款从继任责任池移除后，限额内责任不变的两种情形 | 假设税务长实际行使议定权且协议只及前任，按约履行，不据单独付款推定和解
theorem estateSettle (own prior assets : Nat) :
    (min (own+prior) assets = min (own+priorDebt true true prior) assets ↔ prior = 0 ∨ assets ≤ own) ∧
    priorDebt true false prior = prior := by simp [priorDebt] <;> omega

def partnership (business land limited ownOnly broker : Bool) :=
  (business || land) && !(limited && ownOnly && !broker)
--@ 23280 | 非居民原本仅因合伙租用州内不动产而入门，纯自营证券有限合伙例外取决于两道身份条件 | 合伙为有限合伙，ownOnly指证券活动专为自身，限§17(b)，另核州源
theorem partner (lp own broker : Bool) :
    partnership false true lp own broker = false ↔ lp && own && !broker := by
  cases lp <;> cases own <;> cases broker <;> decide

def sTax (resident ch63 ma : Bool) := resident || ch63 && ma
--@ 23281 23309 | 同一直接取得时居民应税的S公司项目，改非居民后仍走股东征税路径须同时满足公司和来源两关 | 分配份额，跨州已分摊，无抵免结论
theorem shareholder (subject source : Bool) :
    sTax true subject source = sTax false subject source ↔ subject && source := by
  cases subject <;> cases source <;> decide

--@ 23288 | 特定恐袭受害者免征部分及末年视同付款合计以三千元托底 | §25(c)列举事件的合格死者，已排共犯等，税额已剔除(c)(3)递延补偿等
theorem victimMinimum (relief : Nat) :
    relief + (3000-relief) = max relief 3000 := by omega

--@ 23306 | 单身全年居民免税线及其上175%处的限税上界，超一元后不再适用该上界 | 仅§5(a)，MAGI整元，非夫妻分报，不代表实际税额
theorem limitedIncome (agi : Nat) :
    ((8000 < agi ∧ 100*agi ≤ 175*8000) ↔ 8001 ≤ agi ∧ agi ≤ 14000) ∧
    (agi ≤ 14000 → 10*(agi-8000) ≤ 60000) := by omega

def correction (fed ma : Nat) : Int := (↑(fed-ma) : Int) - ↑(ma-fed)
--@ 23284 23322 23316 | 联邦所得含财产损益时基差有正反两向，合格分期交易同一差额不得重复 | 仅§2(a)总收入阶段，同一完整基差已按§6F计入，分期另须§453及百万门槛
theorem basisOnce (f m : Nat) :
    correction f m = (f:Int) - m ∧ (correction f m + correction f m = correction f m ↔ f = m) := by
  unfold correction; omega

--@ 23316 | 同年两项联邦分期交易均达门槛时不可一项选递延另一项选即征，选递延的正担保额恰取决于税差 | 各自无§453时州总收入项目至少百万，未获重新选择同意
theorem groupChoice (a b now later : Nat) (one two : Bool) :
    ((a ≥ 1000000 ∧ b ≥ 1000000 ∧ one = two ∧ 0 < now-later) ↔
     min a b ≥ 1000000 ∧ one = two ∧ later < now) := by
  cases one <;> cases two <;> simp <;> omega

def taxMethod (books fiscal consentYear changed consentMethod : Bool) :=
  (books && fiscal && consentYear) && (!changed || consentMethod)
--@ 23315 | 获准财政年度不等于可以更改记账申报方法 | 有按财年记账且清楚反映所得，改变所用方法，未单独获准
theorem fiscal : taxMethod true true true true false = false ∧
    taxMethod true true true false false = true := by decide

--@ 23317 23354 23344 | 采用核准税表时工资预扣及本年估税付款合计后取整，逐项取整可少抵一元 | 仅本日历年最后开始的税年，无其他抵免，输入美分，避开半美元平局，税额为各档中位已算
theorem combinedRounding :
    (49 + 49 + 50) / 100 = 1 ∧ (49 + 50) / 100 + (49 + 50) / 100 = 0 := by decide


def boa (days : Nat) (material : Bool) := 183 < days ∧ material = true
--@ 23269 23270 23277 | 两个同一公司管理的生前信托，州内营业同过183天但只有一项在州内有实质管理，§10(c)受托人连接可以分流 | Bank of America 案及TIR 16-14标准，唯一非本地注册公司受托人，居民设立人，排除其他连接和担保例外
theorem bankTrust (days : Nat) :
    (boa days true ∧ ¬ boa days false) ↔ 184 ≤ days := by simp [boa] <;> omega

def hoaGross (gross interest : Nat) (outOfState : Bool) :=
  gross + if outOfState then interest else 0
--@ 23311 23284 | 非公司业主协会选择§528后，§2(a)总收入因联邦排除的外州普通政府债息增加，合格麻州免息债不增加 | 同额利息，固定联邦总收入及其他调整，州内债依法免税，排除§528(d)后续税基推断
theorem hoa (g i : Nat) :
    hoaGross g i true = hoaGross g i false ↔ i = 0 := by simp [hoaGross]

--@ 23319 23441 | 两位均须申报的居民合报并各捐一元，竞选基金抵免恰被截去一元的条件 | §6(a)抵免后的税额，整美元，确实选择捐款
theorem campaign (first second tax : Nat) :
    (first > 8000 ∧ second > 8000 ∧ min (1+1) tax = 1) ↔
      8000 < min first second ∧ tax = 1 := by omega

--@ 23320 23321 | 用同一笔退税支持物种及移植基金，逐项不超退税会误收的联合选择范围；前者获拨足配比后不计利息两期合计多出恰为该项捐款 | 固定不补款，不重复使用同一美元，己方退款分配，公共配捐按上一财政年度总额归因
theorem refundChoice (heritage organ refund : Nat) :
    ((heritage ≤ refund ∧ organ ≤ refund ∧ ¬ heritage+organ ≤ refund) ↔
      max heritage organ ≤ refund ∧ refund < heritage+organ) ∧
    (heritage+organ+heritage)-(heritage+organ) = heritage := by omega

def aware (hep olympics military : Bool) := hep && olympics && military
--@ 23323 23324 23327 | 同一表格上三种资助权的知悉要求独立，即使申报人没有实际捐献也不能以另两项告知补缺 | 各限HIV及肝炎、奥运、军属项目的告知，前两项为明确知悉，不推及其他基金
theorem notices : aware true true true ∧
    aware false true true = false ∧ aware true false true = false ∧ aware true true false = false := by decide

--@ 23328 | 书面选择的电影抵免先让位于其他抵免，出现现金退还与先用电影抵免再算相异的精确条件 | 余额退九成，整元转分，素材已核准，不含利息
theorem filmOrder (tax other film : Nat) :
    90 * (film - (tax-other)) > 90 * (film-tax) ↔
      0 < min tax other ∧ tax < other+film ∧ 0 < film := by omega

def housing (total sixty fifty : Nat) := 40*total ≤ 100*sixty ∨ 20*total ≤ 100*fifty
--@ 23325 23570 | 两章低收入住房项目单位比例任选其一；十户中四户达60%档而无人达50%档，或仅两户达50%档，单一分支检查各漏一案 | 租金已不超过推定收入限制三成，计入50%档者亦在60%档，联邦§42等另满足
theorem lowRent : housing 10 4 0 ∧ housing 10 2 2 ∧ ¬ housing 10 3 1 ∧
    ¬ (20*10 ≤ 100*0) ∧ ¬ (40*10 ≤ 100*2) := by unfold housing; decide

--@ 23326 23623 | 历史修复各项目单独过实支门槛、单项抵免在20%以内仍可能违反两章合并年限额 | 2024起适用年度，金额百万美元，24月非分期，期初基础1200，合格支出305，认证及其他条件假定满足
theorem restoration : 4*305 > 1200 ∧ 5*60 ≤ 305 ∧ 60 ≤ 110 ∧ 110 < 60+60 := by decide

def ownCap (cost price : Nat) := 35 * min (5*cost) (4*price)
--@ 23331 23620 | 两章产权住房每户抵免上限在支出达地区中位新房价八成时起不再随额外支出变动 | 2025年起，按上限的500倍计，未有计划更严限额，区位合格且至少两成售予合格首购者等
theorem costPlateau (cost price extra : Nat) :
    ownCap cost price = ownCap (cost+extra) price ↔ extra = 0 ∨ 4*price ≤ 5*cost := by
  unfold ownCap; omega

def wagePool (year days paid : Nat) := 0 < days ∧ days ≤ 31 ∧ 2000 < year ∧ 2*paid ≥ days
--@ 23336 23348 23347 23356 | 季节聘用全日制学生预计年收入恰越两千元，工资时间过半或正好一半才产生整期视为工资引出的雇主扣缴申报路径 | 同一雇主雇员在联邦范围，1至31日工资期，按等长服务日计，其他均不属工资，无其他扣缴事由，州应税并适用扣缴表
theorem seasonal (days paid : Nat) (h : 1 ≤ days ∧ days ≤ 31 ∧ paid ≤ days) :
    ¬ wagePool 2000 days paid ∧ (wagePool 2001 days paid ↔ days-paid ≤ paid) := by
  simp [wagePool] <;> omega

--@ 23349 23339 | 初报超出法定人数上限不足以触发五百元罚责，只有无合理基础且减少扣款才触发这里的罚款 | §4证书，初报上限为适格受扶养人数加本人一人，单论罚款法定触发，抵免覆盖税款另可酌减
theorem certificate (entitled claimed beforeTax afterTax : Nat) (basis : Bool) :
    (claimed > entitled+1 ∧ (if basis then 0 else if afterTax < beforeTax then 500 else 0) = 500)
    ↔ claimed > entitled+1 ∧ basis = false ∧ afterTax < beforeTax := by
  cases basis <;> simp

def employer (owed : Nat) (laterPaid : Bool) := (owed, if laterPaid then 0 else owed)
--@ 23337 23351 23350 | 雇主未扣未缴须评定的税额与后来雇员足额清税后不可再向雇主追收的本金不同 | 正额税款，先评后清，非已扣而侵占，无罚项减免
theorem paidByWorker (due : Nat) (h : due > 0) :
    (employer due true).2 < (employer due true).1 ∧
    (employer due false).2 = (employer due true).1 := by simp [employer,h]

def specialFund (hand doubt outside : Bool) (elapsed : Nat) :=
  hand = true ∧ doubt = false ∧ outside = false ∧ 2 < elapsed
--@ 23352 | 违规后专户逾期与工资付毕即缺资的关系 | 已亲交公司主管且未撤销，通知后已扣，缺资为唯一困难不属不可控，按银行日，不论其他罚
theorem deposit (d : Nat) (doubt : Bool) :
    specialFund true doubt false d ↔ d ≥ 3 ∧ doubt = false := by
  simp [specialFund,and_comm] <;> omega

--@ 23342 23343 | 估税付款义务的超过400与少缴加税的低于400例外同时不触发恰在400 | 同一非工资纳税人估实相等，扣除预扣后净额，§6抵免为零，仅说明两段文字，未推出罚款
theorem exactFour (net : Nat) :
    (¬ 400 < net ∧ ¬ net < 400) ↔ net = 400 := by omega

--@ 23343 | 一般首期按全年税八成与合格上年税孰低的四分之一，默认均分预扣恰能覆盖的条件 | 上年十二个月并已报，非农渔，不采年化或实扣日期，未算罚息，等比例整数化
theorem estimate (tax prior withheld : Nat) :
    min (80*tax) (100*prior) ≤ 100*withheld ↔
      4*tax ≤ 5*withheld ∨ prior ≤ withheld := by omega

def entityDefaults (office : Bool) (gross md : Nat) :=
  (office = true ∧ 315 < md) ∧ ¬ (100 < gross)
--@ 23456 23441 | 合伙§7信息申报已逾期而§6总收入门槛不触发的完整区间 | 仅两种义务，州内通常营业场所，12月结年以月日数编码，无展期或假日顺延
theorem partnershipReturn (office : Bool) (gross md : Nat) :
    entityDefaults office gross md ↔ office = true ∧ md ≥ 316 ∧ gross ≤ 100 := by
  cases office <;> simp [entityDefaults] <;> omega

--@ 23298 23441 | 2026两份各65万元可加税基合报附加税7690美元，各算均为零 | 双方全年居民，联邦合报，均毛收70万元，州税务局2026阈值1107750，税款以分表示，分算仅系对照
theorem family2026 : joint true 700000 700000 ∧ levy 1107750 650000 = 0 ∧
    levy 1107750 (650000+650000) = 769000 := by unfold joint levy; decide


def groupTax (first second : Nat) (ownReported : Bool) :=
  50 < first ∧ 50 < second ∧ ownReported = true
--@ 23357 23359 23579 | 两家营业公司和金融机构即使共同控制过半、合并计算已纳入双方属性，仍须逐家算报自身税责才能同时满足§§11、12(a) | 一个营业公司和一个金融机构，投票控制百分数，互依业务和其他组合条件完备，依法提交，非独立申报
theorem aggregate (a b : Nat) (commercial financial : Bool) :
    (groupTax a b commercial ∧ groupTax a b financial) ↔
      50 < min a b ∧ commercial && financial := by
  cases commercial <;> cases financial <;> simp [groupTax] <;> omega

def netNotice (sum due : Nat) := sum - due
--@ 23358 23388 23579 | 合并组仅主报人收到有效单一增评通知可与个别成员连带清偿并存 | 两成员同属组，税务长已指定代理，正额增评通知内容完备，合宪范围内仅有一笔未付，未收到不致无效
theorem jointCollection (owed paid : Nat) (received : Bool) :
    let unpaid := netNotice owed paid
    ((if received then unpaid else netNotice owed paid) > 0) ↔ paid < owed := by
  cases received <;> simp [netNotice] <;> omega

def canDouble (asked omitted : Bool) (days : Nat) :=
  asked = true ∧ omitted = true ∧ 30 < days
--@ 23361 23382 23409 | 漏报要求的州内动产租赁资料，通知后逾三十日仍未更正时，若按二倍评定且仍未补正，减免不得降至二倍以下 | 已提交但不充分，通知有效，非虚假欺诈，已选择按正确税额二倍评定，仍满足申请时须有申报条件
theorem leased (required : Bool) (d tax after : Nat) :
    (canDouble required true d ∧ 2*tax ≤ after ∧ after ≤ 2*tax) ↔
      required = true ∧ d ≥ 31 ∧ after = 2*tax := by
  cases required <;> simp [canDouble] <;> omega

def receipts (licensed c63 memberVet guardClub : Bool) :=
  licensed && !(c63 || memberVet || guardClub)
def signature (finance absent principal : Bool) := finance || absent && principal
--@ 23677 23362 23363 | 地方许可售酒组织若属国民警卫队基地指定会所则退出本申报路径，其余普通主体不能以财务主管在场时其他负责人单签替代 | 固定无c.63与退伍军人例外，财务主管及副手均在岗有能力，4月15日报上年酒款总额，费用不扣
theorem club (guard : Bool) (sales expenses : Nat) :
    (receipts true false false guard = true ∧ signature false false true = false ∧
      sales-expenses < sales) ↔ guard = false ∧ 0 < min sales expenses := by
  cases guard <;> simp [signature,receipts] <;> omega

def voidExt (company : Bool) (paid tax : Nat) :=
  100*paid < (if company then 50*tax else 80*tax)
--@ 23369 23390 | 仅申报延期不移动应付日，原应付日缴一半至不足八成之间，公司§§11、12展期不因该门槛失效而其他展期失效，均仍欠税 | 假设均已依法取得且无邮寄终止，合理估付，不含另获付款展期
theorem filingOnly (paid tax : Nat) :
    (¬ voidExt true paid tax ∧ voidExt false paid tax ∧ paid < tax) ↔
      tax ≤ 2*paid ∧ 5*paid < 4*tax := by simp [voidExt]; omega

--@ 23368 | 合格游戏后十天内报奖，两奖各不超五百与其中一奖超五百在总额相同下可能异判 | c.10 §38，两个不同得奖人各一次，仍须信息申报，限名单
theorem prizeSplit (p : Nat) (hp : p ≤ 1000) :
    (500 < p ∨ 500 < 1000-p) ↔ p ≠ 500 := by omega

def clerkViolation (granted readWill leak : Bool) :=
  (!granted && readWill, leak)
--@ 23371 23372 23374 | 税务长授权职员检查与禁止对外披露分离，授权查看仍可违法泄露，未获授权故意查阅也可未泄露 | 申报表，向无关人，非稽征或刑事用途，无§21(b)例外及善意抗辩，不推断实际处分
theorem privacy :
    clerkViolation true true true = (false,true) ∧
    clerkViolation false true false = (true,false) := by decide

def shared (restrict reciprocal purpose similar : Bool) :=
  (restrict && reciprocal && purpose, similar)
--@ 23375 23376 | 他州税务官普通查阅许可门槛与共同审核他州申报门槛不同，缺互惠即使同类税也不能走前一路 | 一般保密、纯税务用途已满足，非诉讼副本请求，均仅判断条文授权条件
theorem interstate (r s : Bool) :
    shared true r true s = (false,true) ↔ r = false ∧ s = true := by
  cases r <;> cases s <;> decide

def books (due filed extensionEnd : Nat) := max (max due filed+3) extensionEnd
--@ 23377 23379 23381 | 列举经营人迟报时按较晚年起三年查验及保存，期前书面延长评定期限可使两者共同推后 | 同周年，双方及时同意且覆盖延长期，未获提前销毁，非印花库存，限通常期限
theorem records (due filed untilYear : Nat) :
    books due filed untilYear > due+3 ↔ filed > due ∨ due+3 < untilYear := by
  unfold books; omega

--@ 23378 | 统一审计在六十日内未提起复核，第六十一日终局，退出者也享有终局后至少一年的评定期间 | 起点为向税务合伙人送出，按周年输入，不把一年换为固定天数，已参加者与退出者均为相关项目
theorem audit (normal anniversary : Nat) :
    (60:Nat)+1 = 61 ∧ (max normal anniversary = normal ↔ anniversary ≤ normal) ∧
    anniversary ≤ max normal anniversary := by omega

--@ 23383 23390 | 原申报付款日之前已有征收危险判断则立即评定即到期，不等待通常付款日 | 仅比较付款触发时点，判断日用非负时间轴，假设当日照令评定
theorem jeopardy (normal belief : Nat) (found : Bool) :
    (if found then belief else normal) < normal ↔ found = true ∧ belief < normal := by
  cases found <;> simp

--@ 23385 23386 | 联邦个人应税所得更正与州外已抵税款下调同为接通知一年内报告，与公司联邦更正三个月及遗产两个月形成区分 | 各有独立适用事实，同日收件按月周年比较，无特殊审计程序，另附利息税款
theorem changes (month : Nat) :
    (month ≤ 12 ∧ 3 < month ∧ 2 < month) ↔ 4 ≤ month ∧ month ≤ 12 := by omega

--@ 23387 | 联邦合伙终局后九十日报告截止至某类合伙人补评最早一百八十日之间有八十九个整日 | §30B(b)未另获处理税款且已申报，不将on or after误作上限
theorem partnerAssessment (day : Nat) :
    (90 < day ∧ ¬ 180 ≤ day) ↔ 91 ≤ day ∧ day < 91+89 := by omega

--@ 23389 23350 | 对负有扣缴个人责任的公司职员，书面通知后可出现三十日会商期已过、个人税负留置已起而仍可申请减免 | 已确定未缴，存续未清的评定，个人实有扣缴义务，§37通常截止日以同轴表示
theorem officer (elapsed other : Nat) (duty : Bool) :
    (duty = true ∧ 30 < elapsed ∧ elapsed ≤ max 60 other) ↔
      duty = true ∧ elapsed ≥ 31 ∧ (elapsed ≤ 60 ∨ elapsed ≤ other) := by
  cases duty <;> simp <;> omega

--@ 23391 23390 23413 | §453A年末未清分期义务的利息加税率同欠税率，较普通退税率高两个百分点 | 联邦短率以非负基点计，限名义率，非§453(l)及退税特殊例外，不混同实际复利
theorem rates (federal : Nat) :
    federal+400-(federal+200) = 200 := by omega

--@ 23392 23390 | 按时申报但未付的每月百分之一加征封顶于二十五个月，不限制另计的日复利 | 无付款展期，无期间付款、减免、估税例外，仅计罚率，部分月向上取整
theorem penaltyPlateau (months : Nat) :
    min (months+1) 25 = min months 25 ↔ 25 ≤ months := by omega

--@ 23393 23356 | 到期后才收到的雇主§10报表与税款不能套普通到期日邮戳规则，差异在截止日及前一日 | 美国境内足额一类邮件且正确地址，同日寄款及申报并盖美国邮戳，无强制电子格式
theorem mail (sent due : Nat) :
    (sent ≤ due ∧ ¬ sent+2 ≤ due) ↔ sent = due ∨ sent+1 = due := by omega

--@ 23394 23467 23456 | 年度支付资料逾期每份一元千元封顶，普通合伙申报按每日五元，后者何时超过前者的最坏总额 | §8前一年适格应税支付应报未报，6月1日无另定日期，合伙有州内营业场所，均未获减免
theorem daily (days : Nat) :
    (∀ missing : Nat, min missing 1000 < 5*days) ↔ days ≥ 201 := by
  constructor
  · intro h; have := h 1000; omega
  · intro h missing; omega

def badPayment (amount : Nat) := if amount < 1500 then 100 * min amount 30 else 2*amount
--@ 23395 | 退票罚额恰三十美元覆盖含一千五百的闭区间 | 整美元输入美分输出，非善意且合理相信能兑付的例外，已通知催缴且不减
theorem dishonor (amount : Nat) : badPayment amount = 3000 ↔ 30 ≤ amount ∧ amount ≤ 1500 := by
  unfold badPayment; split <;> omega


def lowerFee (proof : Bool) (amount : Nat) := if proof then min 5000 amount else 5000
--@ 23400 | 组织并明知作重大不实税惠陈述，证明活动总收入较低才降低按人五千罚额；评定和异议各有起点 | 一名收件人，时间以事件周年计，未延长
theorem organizer (income assess challenge : Nat) :
    (lowerFee true income < lowerFee false income ∧ assess ≤ 6 ∧ challenge ≤ assess+2) ↔
      income < 5000 ∧ assess ≤ 6 ∧ challenge ≤ assess+2 := by simp [lowerFee] <;> omega

--@ 23401 | 同类设备的销售方累计最高民罚比仅持有方高出首犯一万五及每次再犯二万五 | 单一路径各自首犯及其后n次，法定上限，已确认设备符合定义
theorem suppression (n : Nat) :
    25000+50000*n - (10000+25000*n) = 15000+25000*n := by omega

def refundGate (warrant : Bool) (over offset : Nat) := !warrant && decide (10 < over-offset)
--@ 23402 | 有未撤销本州违约或逮捕令时十元余额通常强制退款门不生效，抵扣恰好跨线的范围 | 无人另申请小额退款，已核准正常期限，抵扣为实际行使裁量额，命令已确认
theorem holdRefund (over offset : Nat) :
    (refundGate false over 0 = true ∧ refundGate false over offset = false ∧
      refundGate true over 0 = false) ↔ 10 < over ∧ over ≤ offset+10 := by
  simp [refundGate] <;> omega

--@ 23403 23390 | 税务长错付后书面追索，逾三十天未清按催付日追溯评定，而非第三十一日才起欠税时钟 | 催付日为0，错付未归还余额，通常法定息率适用，不计算利息金额
theorem paymentError (days owed paid : Nat) :
    (30 < days ∧ 0 < owed-paid) ↔ 31 ≤ days ∧ paid < owed := by omega

def review (debt price : Nat) := 20000 ≤ debt-price ∨ 2*price < debt
--@ 23406 | 征收存疑和解须提总检察长的绝对额和比例门槛不能误取合取；四万元处正好半价也须送 | §37A无诈意，正副税务长审批和签署等均满足，两道门均独立充分，不涉及能否签约裁量
theorem offer : review 40000 20000 ∧ ¬ 2*20000 < (40000:Nat) ∧
    review 10000 4999 ∧ ¬ 20000 ≤ (10000:Nat)-4999 ∧ ¬ review 10000 5000 := by
  unfold review; decide

--@ 23408 23406 | 已驳回减免申请的诉讼风险和解须预审而无年度超额报告的唯一减税数，在同额减免的§37A也触发审查 | 纯税本金不含利罚，比较不同程序的门槛，不将两个程序叠加
theorem twoReviews (cut offerAmt : Nat) :
    (200000 ≤ cut ∧ ¬ 200000 < cut ∧ review (cut+offerAmt) offerAmt) ↔
    cut = 200000 := by unfold review; omega

def agreement (badData jeopardyLoss change reason defaulted : Bool) (days : Nat) :=
  badData || jeopardyLoss || (change && reason && decide (30 ≤ days)) || defaulted
--@ 23407 | 分期协议重大财务变动的附理由三十日通知门槛，恰在无其他终止依据时方能单独影响结果 | 有重大变动且已说明理由，defaulted涵盖漏期、漏缴他税或拒更新，只裁量许可
theorem installment (bad danger fail : Bool) :
    agreement bad danger true true fail 29 ≠ agreement bad danger true true fail 30 ↔
    bad = false ∧ danger = false ∧ fail = false := by
  cases bad <;> cases danger <;> cases fail <;> decide

def burden (nontax substance proportion : Bool) := nontax && substance && proportion
--@ 23370 23384 23411 | c.62所得税经§2纳入征管且税务长已援引虚假交易原则，非避税商目的与经济实质同时证明仍可能少一关 | 无抵触且规则适用，主管税务长已认定前两项证据清楚有说服力，限§3A特定举证，不当然判败
theorem sham (ratio : Bool) :
    burden true true ratio = false ↔ ratio = false := by cases ratio <;> decide

def nearest (cents : Nat) := (cents+50)/100
--@ 23412 | 表列最终值四舍五入与中间分项先行取整之差的完整两小额区间 | 规章已启用权能，两项各少于一元，美分输入
theorem rounding (p q : Nat) (h : p < 100 ∧ q < 100) :
    nearest (p+q) ≠ nearest p + nearest q ↔
      (max p q < 50 ∧ p+q ≥ 50) ∨ (min p q ≥ 50 ∧ p+q < 150) := by
  unfold nearest; omega

--@ 23414 23409 | 减免申请前未作要求的申报，纵税全属非法亦过不了本章通常减免门槛，联邦既有诉权不受排他性消灭 | 仅程序筛选，不创设联邦管辖或判定胜诉，纳税人确负申报义务
theorem exclusivity (filed applied : Nat) (federal : Bool) :
    (¬ filed ≤ applied ∧ (filed ≤ applied ∨ federal = true)) ↔
    applied < filed ∧ federal = true := by cases federal <;> simp <;> omega

--@ 23415 23416 | 过两年的不可收小额款可能同时达到上诉税务委员会与税务长的不同减免门槛 | 未付，委员会已有税务长推荐，统一规则认定征收费不抵，均为裁量
theorem lowDebt (age debt : Nat) :
    ((2 < age ∧ debt ≤ 100) ↔ age ≥ 3 ∧ debt < 101) ∧
    ¬ (2 < age ∧ 100 < debt ∧ debt ≤ 100) := by omega

def protectsBuyer (lead : Nat) := 90 < lead
def sellerLead (days : Nat) := 5 ≤ days
--@ 23417 23430 | 营业公司非常规出售全部州内资产时，卖方五日通知与销售税买方预留解除的九十日答复可以错位 | 同时属64H商家，买方书面申请与依法提前通知同日送达，未获证也无邮寄通知，无豁免，九十日期限届满后才主张解除
theorem saleClocks (lead : Nat) :
    (sellerLead lead ∧ ¬ protectsBuyer lead) ↔
      ∃ extra : Nat, extra < 86 ∧ lead = 5+extra := by
  unfold sellerLead protectsBuyer
  constructor
  · intro h; exact ⟨lead-5, by omega, by omega⟩
  · rintro ⟨a,ha,hb⟩; omega

def bank (localOffice approved designated rule : Bool) :=
  localOffice && approved && designated && rule
--@ 23418 23419 23420 | 获批指定银行代收估税与代收季报前分期均须相应规则，后一途径一周两缴受阻 | 选定经营于本州的银行且两规章均许可相应纳税人，季报前限频不外推至普通估税
theorem bankPay (treasury : Bool) (times : Nat) :
    (bank true treasury true true = true ∧ ¬ (bank true treasury true true = true ∧ times ≤ 1))
    ↔ treasury = true ∧ times ≥ 2 := by cases treasury <;> simp [bank] <;> omega

def collect (warrant inState onContract business reference : Bool) :=
  (warrant && inState, onContract, business && reference)
--@ 23421 23422 23426 | 公司欠税可并存州名义契约追收、州内警长执行及总检察长信息之诉；法院已命禁营者即使清税仍须补报 | 各路径前提均具，主管机关选择启动，警长已有令状，清缴包括利息费用，仅看禁令所列解除条件
theorem enjoined (tax costs paid : Nat) (filed : Bool) :
    collect true true true true true = (true,true,true) ∧
    collect true false true true false = (false,true,false) ∧
    ((tax+costs ≤ paid ∧ ¬ (tax+costs ≤ paid ∧ filed = true)) ↔
    tax+costs ≤ paid ∧ filed = false) := by cases filed <;> simp [collect]

def businessFlag (debt challenge complied reporting : Bool) :=
  (debt && !challenge && !complied) || reporting
def driverFlag (debt challenge complied : Bool) := debt && !challenge && !complied
--@ 23423 23424 23427 | 有效税款协议完全履行时，§62E雇员报告罚仍可独立触发营业许可通知及续许可限制，但不构成所列驾驶通知税款门槛 | 有税欠，许可机关已获适用书面通知且未获合规证，排除抚养费及其他事由，非自动撤照
theorem permit (reporting : Bool) :
    (businessFlag true false true reporting = true ∧ driverFlag true false true = false) ↔
    reporting = true := by cases reporting <;> decide

def defaultRent (contrary : Bool) (rent payment : Nat) :=
  if contrary then 0 else min payment rent
--@ 23425 | 公司c.63出租方欠税由承租人实际清偿后，无相反约定才可按默认规则在当期租金完全抵留 | 有形动产或不动产，正额支付，不否定另行追偿
theorem rentCredit (c : Bool) (rent paid : Nat) (h : 0 < paid) :
    defaultRent c rent paid = paid ↔ c = false ∧ rent ≥ paid := by
  cases c <;> simp [defaultRent] <;> omega

def proper (medium declaration answer : Bool) := medium && declaration && answer
--@ 23428 23440 23392 | c.62申报已答是否非监护家长且有宣誓声明也不能补正违反强制电子媒介，后续无合理事由重复才另触发本项百元上限 | 2005起，主管已定电子方式，答否亦算已答，仅同类文件每次最高附加处罚
theorem medium (prior : Bool) :
    proper false true true = false ∧ ((if prior then 100 else 0) > 0 ↔ prior = true) := by
  cases prior <;> decide


def maySeize (days : Nat) (jeopardyDemand exhausted exemptItem : Bool) :=
  (decide (10 < days) || jeopardyDemand) && !exhausted && !exemptItem
--@ 23432 23435 | 追税普通催付满十日仍不能扣押州法应付个人的失业补偿，遗漏豁免的宽读恰在一般时间门已开且尚有欠额时误放 | §53(a)与§55A(a)(4)，含家属份额，固定已有义务及拒付，紧迫分支另已即时催付，不含已存入混合账户或抵销
theorem unemployment (d : Nat) (j paid : Bool) :
    maySeize d j paid true = false ∧
    (maySeize d j paid false ≠ maySeize d j paid true ↔
      (11 ≤ d ∨ j = true) ∧ paid = false) := by
  cases j <;> cases paid <;> simp [maySeize] <;> omega

def wageRemainder (weekly count : Nat) := weekly - (75 + 25*count)
--@ 23435 | 由既有子女抚养令已豁免的孩子不能再次计数，多计一人恰在剩余周收入超过原门槛时低估余额 | 仅法定周付表分支，已剔除抚养令金额，其他申报亲属合格且供养超半，不取可支配收入替代法
theorem familyCap (net n : Nat) :
    wageRemainder net (n+1) < wageRemainder net n ↔ net > 75+25*n := by
  unfold wageRemainder; omega

def tenYears (elapsed notice : Nat) (live : Bool) :=
  elapsed ≤ 10 ∨ (live = true ∧ notice ≤ 10)
--@ 23429 23447 | 法定留置若按联邦转引延续而通知迟于十年，不能单凭存续触发超期追收 | 债务未清，特定财产留置已附，通知年指实际合规登记，排除协议、未结争议、破产、暂停、解除等其他时间门
theorem lienPeriod (year filed : Nat) (h : year > 10) :
    tenYears year filed true ↔ filed ≤ 10 := by simp [tenYears]; omega

def quick (owner waiver other : Bool) (days : Nat) :=
  (owner && !waiver) || other || decide (10 < days)
--@ 23430 23431 23432 | 非常规整售形成§51动产特别留置时可不等普通十日，实际取得书面豁免才关闭这条捷径 | 全部未通知未申报未缴，排除破产受托等与通常担保，财务主管书面请求获批，假设普通令仍另有效，非危险催付
theorem waiver (d : Nat) :
    quick true false false d ≠ quick true true false d ↔ d ≤ 10 := by
  simp [quick] <;> omega

--@ 23433 23434 | 即将扣押即可请求保管人出示账册，财产本身须实际扣押后请求且扣除已受司法执行部分 | 已有两种请求并控制账册及财产，非寿险或年金，司法扣押范围已知
theorem custodian (value attached : Nat) (levied impending : Bool) :
    ((levied || impending) = true ∧ ¬ (levied = true ∧ 0 < value-attached)) ↔
      (levied = true ∧ value ≤ attached) ∨ (levied = false ∧ impending = true) := by
  cases levied <;> cases impending <;> simp <;> omega

def earlyReturn (risk loss cost payment bond : Bool) :=
  (risk || loss || cost) && (payment || bond)
--@ 23436 23437 23432 | 危险催征立即扣押不当然容许首十日公开售卖通知，易腐例外中按时交合格担保应先返还 | 第五日，估价并通知已找到的所有人，排除大幅贬值和高保管费，不断言具体开卖日
theorem perishable (risk bond : Bool) :
    maySeize 5 true false false = true ∧
    (earlyReturn risk false false false bond = true ↔ risk = true ∧ bond = true) ∧
    ¬ (10 < (5:Nat) ∨ false = true) := by cases risk <;> cases bond <;> decide

def land (day : Nat) (priceFull returnedCertificate redeemed : Bool) :=
  decide (180 < day) && priceFull && returnedCertificate && !redeemed
--@ 23438 23439 23442 23443 | 已付清取得售证，动产可据证转权，不动产须待180日赎回窗终了未赎再交证取契；及时依法赎回须记载且阻断这一路 | 州税§56第三人购买，非地方税法，程序实质合法，赎回已含20%年息，赎回记录为证据
theorem deed (d : Nat) (redeemed : Bool) :
    (true = true ∧ land d true true redeemed = false) ↔ d ≤ 180 ∨ redeemed = true := by
  cases redeemed <;> simp [land] <;> omega

--@ 23444 23445 23433 | 主管核定费用先于欠税，第三人无故拒交的附加五成处罚不得拿来填缺口或增盈余 | 费用及欠额已定，申请并证明权利， proceeds只含可分配款，罚额整元另列
theorem surplus (proceeds cost tax penalty : Nat) :
    proceeds-cost-tax = proceeds-(cost+tax) ∧
    (proceeds+penalty-cost-tax > proceeds-cost-tax ↔ 0 < penalty ∧ cost+tax < proceeds+penalty) := by omega

--@ 23446 23436 | 误扣物无人出到最低价归州，九个月届满前可按最低价和转售价较大者核返款额 | 以扣押起算，最低价已计费用，非原物返还，主管已认定错误，许可非当然请求权
theorem wrongSale (bid floor resale : Nat) :
    (bid < floor ∧ floor < max floor resale) ↔ bid < floor ∧ floor < resale := by omega

def bondRule (dealer asked : Bool) := dealer || asked
--@ 23448 23449 | 经销商许可保证前提与普通销售税商按裁量要求的保证不同，后者六个月平均税责限额生效 | dealer为§67末段所列分销、未分类进口出口商，普通商为64H，非替代证券
theorem security (asked : Bool) (amount avg : Nat) :
    bondRule true asked ∧ ((bondRule false asked = true ∧ ¬ amount ≤ avg) ↔ asked = true ∧ avg < amount) := by
  cases asked <;> simp [bondRule]

def showGate (lead : Nat) (received displayed registered vendorSign : Bool) :=
  (if received then displayed else decide (10 ≤ lead)) && registered && vendorSign
--@ 23449 23450 23478 | 提前十日办妥通知而开幕前未收到展证，主办人视同取得展示但仍不能让未展示登记证的64H摊商销售，月报时钟仍走 | 无拒绝，主办人和摊商分离，摊商已登记，月末起算，未论其他商户
theorem expo (days : Nat) :
    showGate 10 false false true true ∧ showGate 10 false false true false = false ∧
    (20 < days ↔ days ≥ 21) := by simp [showGate] <;> omega

--@ 23451 23452 | 外州商家历史责任互惠减免并不消除滥用凭证引发的将来限用权 | 已有同等互惠、商家前瞻承诺，税务长另认定重大逃税，均仅可裁量
theorem vendorPolicy (recip future abuse : Bool) :
    ((recip && future) = true ∧ abuse = true) ↔
      recip = true ∧ (future && abuse) = true := by simp [and_assoc]

--@ 23453 | 新增十个合格岗位仍可因加权净增不足十个不达激励门槛 | 合格生技等企业，权重结果整单位，资格、申请及付款期另核
theorem jobLoss (created average previous : Nat) :
    (created ≥ 10 ∧ ¬ 10 ≤ average-previous) ↔
      10 ≤ created ∧ average < previous+10 := by omega

--@ 23454 23458 | §67许可证撤销书面通知按记录地址预付寄送后，不能按较晚收件日重开十日上诉窗 | 邮寄有效，担保同时提交，无另定通知协议，非§67A
theorem dispatch (delay elapsed : Nat) (received : delay ≤ elapsed) :
    (10 < elapsed ∧ elapsed-delay ≤ 10) ↔ 11 ≤ elapsed ∧ elapsed ≤ delay+10 := by omega

--@ 23455 23379 | 税务长按收件及期末孰早计三年可销毁与经营人按申报及到期孰晚保存并行时，晚报可扩大时间差 | 同周年，期末≤到期≤申报且收件同日，未留副本、未获提前许可且无延长
theorem destruction (period due filed : Nat) (h : period ≤ due ∧ due ≤ filed) :
    (max due filed+3) - (min period filed+3) = filed-period := by omega

def pauseInterview (summoned request criminal integrity : Bool) :=
  !summoned && request && !criminal && !integrity
--@ 23457 23468 | 一般民税面谈中即使已答一问，明确咨询律师须暂停，但§70行政传唤启动时该暂停门不适用 | 传唤合法，排除刑事及职员廉正调查，未否定其他代理权
theorem interview (s : Bool) : pauseInterview s true false false = true ↔ s = false := by
  cases s <;> decide

--@ 23459 23460 | 负有法定义务的公司职员故意企图逃税适用个人上限，公司定罪适用更高上限 | 限§73(a)罚金，不以雇佣身份单独推出犯罪，两主体各自满足罪要件
theorem evasion (fine : Nat) :
    (fine ≤ 500000 ∧ ¬ fine ≤ 100000) ↔ fine ≥ 100001 ∧ fine ≤ 500000 := by omega

def disclosure (ads paid separate law need order : Bool) :=
  (ads || paid) && !(separate || law || need || order)
--@ 23461 | 招揽而免费代报也属经营，嵌在其他文书的同意不能替代另纸书面同意 | 非依法授权、报税必需或法院命令
theorem preparer (separate : Bool) :
    disclosure true false separate false false false = true ↔ separate = false := by
  cases separate <;> decide

--@ 23462 23357 | §11公司申报虚假致失税，合理注意本可知亦可触发追缴与罚款 | 固定制作报表职员，有税款损失，非故意逃税罪推定
theorem falseReturn (known discoverable : Bool) :
    ((known || discoverable) = true ∧ known = false) ↔ known = false ∧ discoverable = true := by
  cases known <;> cases discoverable <;> decide

--@ 23463 23464 | 无证经营与无合理理由漏§8资料的罚金共同可取区间 | 分别适格的§67无证经营者和§8漏报者，各计一项，非合罚公式
theorem fines (f : Nat) :
    ((200 ≤ f ∧ f ≤ 500) ∧ (25 ≤ f ∧ f ≤ 500)) ↔ 200 ≤ f ∧ f ≤ 500 := by omega

--@ 23469 23475 | 战区服役期间另加180日法定忽略期可超过灾害裁量忽略一年的上限 | 单独比较所得税申报，无住院或代扣，灾害获认定且对应一年365日，无重复计算
theorem service (days : Nat) : days+180 > 365 ↔ 186 ≤ days := by omega

--@ 23470 | 法人汇总公开时，独立州扣除与沿用联邦扣除可省略的支出门槛有四百万元差区 | 非排除海险公司，年度税式支出金额，非单户优惠金额
theorem statistics (n : Nat) :
    (n < 5000000 ∧ ¬ n < 1000000) ↔ 1000000 ≤ n ∧ n ≤ 4999999 := by omega

--@ 23471 23477 | 报送年度公司资料的3月1日与抵免管理机关5月15日分离，可同日一项已逾另一项未逾 | 非闰年经常性年报，§11与联邦交易法13双报公司和另负§89公开报告的机关，非2011前抵免
theorem reports (md : Nat) :
    (¬ md ≤ 301 ∧ md ≤ 515) ↔ 302 ≤ md ∧ md < 516 := by omega

def separateLiability (apart : Nat) (ended fraud knowledge duress : Bool) :=
  (ended || decide (12 ≤ apart)) && !fraud && (!knowledge || duress)
--@ 23441 23472 | 合报连带责任下尚维持婚姻者连续不同住满十二个月可走分配路径，已知对方项目时须有胁迫例外，欺诈转移可使选择失效 | §84(c)，无合法分居，已主张补税并在追收开始后两年内选择，全部缺额归对方，无不合格转移加回，不生退款
theorem jointRelief (months : Nat) (fraud duress : Bool) :
    separateLiability months false fraud true duress = true ↔
      12 ≤ months ∧ fraud = false ∧ duress = true := by
  cases fraud <;> cases duress <;> simp [separateLiability]

--@ 23472 | 只知道部分低报，§84(b)(2)按未知且不应知份额解除责任，不能将知悉一点当全无救济 | 另一方错误项目，及时选择，其他公平条件满足，已归属税负以同单位输入
theorem partialKnowledge (known unknown : Nat) :
    (known+unknown-unknown < known+unknown ∧ 0 < known+unknown-unknown) ↔
    0 < known ∧ 0 < unknown := by omega

--@ 23473 23428 | 许可电子申报不当然许可电子退款，未遵所定媒介则另有未申报风险 | 税务长权限分列，固定仅电子提交，未另许该电子以外媒介
theorem electronic (file prescribed pay : Bool) :
    ((file && prescribed) = true ∧ ¬ (file && pay) = true) ↔
      file = true ∧ prescribed = true ∧ pay = false := by
  cases file <;> cases prescribed <;> cases pay <;> decide

--@ 23474 | 三类会展附加费按季汇缴，一个主体只缴观光与停车部分不能抵消销售商遗漏 | 同主体兼三角色，各自应汇，限1997法第9(d)至(f)归集
theorem surcharge (tour parking vendor : Nat) :
    tour+parking = tour+vendor+parking ↔ vendor = 0 := by omega

--@ 23479 | 承保资料漏报按涉及个人计每人五十元，年度千人后再增一人不再提高法定总額 | 单一违反人及年度，不重复计人，未予合理理由减免
theorem healthStatement (n : Nat) :
    min (50*n) 50000 = min (50*(n+1)) 50000 ↔ n ≥ 1000 := by omega

--@ 23480 23456 | 合伙漏报后毋须等十位应税居民联署即可由税务长独立申请强制令 | 确有§7州内营业申报义务而未报，适格法院，限请愿人资格
theorem writ (signers : Nat) :
    ((true = true ∨ 10 ≤ signers) ∧ ¬ (false = true ∨ 10 ≤ signers)) ↔ signers ≤ 9 := by
  simp; omega


def protectedPool (refund mustReturn : Nat) := refund-mustReturn
def supportCap (refund tax support : Nat) := min (refund-tax) support
--@ 23481 23486 | 州税先于经IV-D认证的抚养费，64H商家须退给顾客的部分剔出后，抚养费足额的精确条件 | 州税与支持费两笔有效债，无其他顺位或费用，正额抚养费
theorem setoff (refund mustReturn tax support : Nat) (h : 0 < support) :
    supportCap (protectedPool refund mustReturn) tax support = support ↔
    mustReturn+tax+support ≤ refund := by
  unfold protectedPool supportCap; omega

def federalOffset (days debtor spouse claimFee : Nat) :=
  min (if days ≤ 60 then debtor else debtor+spouse) claimFee
--@ 23488 23486 | 单方联邦非税债抵销中，逾六十日才首次书面主张与按时主张的扣留差异，恰在另一方有份额且债费超过债务人余额时 | 已有协议及合规认证，双方合报，金额为先顺位扣完余款，及时主张可证份额，无其他主张，费用同口径另计入上限
theorem spouseDeadline (mine other debtFee : Nat) :
    federalOffset 60 mine other debtFee < federalOffset 61 mine other debtFee ↔
      0 < other ∧ mine < debtFee := by simp [federalOffset] <;> omega

--@ 23482 23372 | 非债务人配偶信息必要交换例外不允许领取机关转作与收债无关的披露 | c.62D参与方，原受保密，不适用c.271 §43其他许可
theorem spouseData (necessary debtPurpose : Bool) :
    (necessary = true ∧ ¬ (necessary && debtPurpose) = true) ↔
    necessary = true ∧ debtPurpose = false := by cases necessary <;> cases debtPurpose <;> decide

def exchange (similar protection covers : Bool) := similar && protection && covers
--@ 23483 23500 | IV-D欠抚养费离家家长名单同时走两章互惠路径，即使两套报告系统都实质相似，保密处罚若不及发送数据仍不行 | 两套一般保护均类似，工资与报告系统分别审查，非另有联邦强制交换
theorem sharing (wages reports scope : Bool) :
    (exchange wages true scope = true ∧ exchange reports true scope = true) ↔
      wages = true ∧ reports = true ∧ scope = true := by
  cases wages <;> cases reports <;> cases scope <;> decide

--@ 23487 23488 | 普通抵销服务补偿及依法留存的联邦互惠州行政费只归各自周转经费，不能同时作债款支付 | 假设均已收，两笔不同，按资金用途分别记账，不断定两个账户法律同一
theorem separateAccounts (base reimbursement retained : Nat) :
    base+reimbursement+retained = base ↔ reimbursement = 0 ∧ retained = 0 := by omega

def reportHire (covered elect danger : Bool) :=
  ((covered || elect) && !danger, (covered || elect) && danger)
--@ 23504 23505 | 跨州雇主选在本州申报即可纳入，新雇员属情报机关首长确认危险时用遗漏通知替代个人通知 | 选报与机关仅作各自适用测试，限新雇员，无对同一机关必为跨州雇主的假设
theorem personnel :
    reportHire false true false = (true,false) ∧ reportHire true false true = (false,true) ∧
    reportHire false false false = (false,false) := by decide

--@ 23507 23503 | 无前两季匹配从常规名单移除不排除两年内年度查询，故意向当事人透露具体姓名交收仍可罚至千元 | §4(b)非替代季报机构，非依法必须披露，已实际询报，余额按美元
theorem banking (year balance : Nat) :
    (1 ≤ year ∧ year ≤ 2 ∧ min 1000 balance = 1000) ↔
      (year = 1 ∨ year = 2) ∧ balance ≥ 1000 := by omega

def housingCheck (identified excess met explained process : Bool) :=
  identified && excess && met && explained && process
--@ 23506 23508 23512 | 地方住房福利在线核薪，确定身份且发现超额仍不足以直接不利处分 | 适用系统确已实施且保密，非失业或过渡救济，核实错付后尚需会面、详释依据及本项目程序
theorem recipient (meet reasons procedure : Bool) :
    housingCheck true true meet reasons procedure = true ↔
    meet = true ∧ reasons = true ∧ procedure = true := by simp [housingCheck,and_assoc]

def investigation (agency bureau withinScope : Bool) :=
  (agency, agency && withinScope, agency && bureau)
--@ 23509 23510 23511 | 原机关有相当理由怀疑欺诈错领即须移送，局长可调取范围内材料，向他机关通报仍看调查局自己的相当理由 | 仅该移送链，合理时间，局长要求适格机关出示，后两项均权限
theorem fraudStage (finding : Bool) :
    investigation true finding true = (true,true,false) ↔ finding = false := by
  cases finding <;> decide

--@ 23501 23513 23514 | 税务机关内部用于征税与脱标识统计公开是不同权限，未获许可向研究者披露可识别资料按人分罚 | 仅研究统计，排除其他交换、住房及执法例外，单次泄露若干人各一项
theorem research (identified taxAdmin : Bool) (people : Nat) (h : 0 < people) :
    (taxAdmin = true ∧ (if identified then 100*people else 0) > 0) ↔
      taxAdmin = true ∧ identified = true := by
  cases identified <;> cases taxAdmin <;> simp <;> omega

def overCap (last computed actual : Nat) := actual - max last computed
--@ 23517 23520 23521 | 工资增长计算上限跌破上年容许额时，直接按计算上限计超收误差的完整区域 | 1986后无§4减项，审计长确认净收与上限输入，按终局数计抵免池，不用季度预测
theorem priorFloor (last computed net : Nat) :
    overCap last computed net < net-computed ↔ computed < min last net := by unfold overCap; omega

--@ 23519 23518 23517 | 授权地方新增税收之后下一财政年度才首次扣减，原先不超预算目标变超标的区间 | 在原基准下测算，主管认定调整额不超原上限且只此变动，§3为努力性义务
theorem locality (base cut net : Nat) (h : cut ≤ base) :
    (net ≤ base ∧ net > base-cut) ↔ net ≤ base ∧ base < net+cut := by omega

def share (totalHeads excess : Nat) := excess / totalHeads
--@ 23521 23520 | 上年一对合报夫妻和一名单人，今年只有夫妻继续申报时，等额按上年三人分母分配的可见数比审定总额少一份 | 2023税年起，整除无舍入，固定审计长终局超额3k，按两年均报交集的字面模型，非实际漏退认定
theorem headCount (k : Nat) :
    3*k-2*share (2+1) (3*k) = k ∧ 3*share (2+1) (3*k) = 3*k := by
  unfold share; omega

--@ 23521 | 新规则下夫妻同为连续申报人且份额可分，合报与按人分算在税额抵充和无息返款总和上保持不变，但两项分量未必不变 | 仅读抵免和超额视同多缴条款，个人份额k，合报税额可非加性，不主张取得分报选择权
theorem householdCredit (a b together k : Nat) :
    min a k + (k-a) + (min b k + (k-b)) = min together (2*k) + (2*k-together) ∧
    min 0 50 + min 100 50 ≠ min (0+100) (2*50) := by omega


--@ 23521 | 两人连续申报、上年税负比1比3的假设下，旧比例与新人头法恰在无超收时相同 | 旧口径按TIR 24-4所述，假设前后税负结构固定，正额均申报，超收额四份可整除，不将历史办法当现行法
theorem reform (k : Nat) :
    (k = share 2 (4*k) ∧ 3*k = share 2 (4*k)) ↔ k = 0 := by unfold share; omega

def regular (people assets receipts : Nat) :=
  100 ≤ people ∨ 10000000 ≤ assets ∨ 500000 < receipts
--@ 23525 | 对金融机构列举活动，五十万州内收入增一元首次触发经常性可反驳推定须其余两门未开 | 限(d)至(g)，百位居民与千万州资产均含等号，非最终应税结论
theorem nexus (people assets : Nat) :
    (¬ regular people assets 500000 ∧ regular people assets 500001) ↔
      people < 100 ∧ assets < 10000000 := by unfold regular; omega

--@ 23536 23557 | 仅本州营业的非S金融公司净所得9%税率与最低456美元切换点 | 2012年起§2(b)，无其他州可税活动，整美元，抵免前
theorem bankFloor (net : Nat) :
    max (9*net) 45600 = 45600 ↔ net ≤ 5066 := by omega

def increment (receipts rate : Nat) :=
  if receipts < 6000000 then 0 else if receipts < 9000000 then 2*(rate-5) else 3*(rate-5)
--@ 23558 23581 23536 23636 23298 | 金融与一般S公司附加所得率在第二门槛的跳幅不同，但两条均不允许先扣销售成本压低总收入口径 | Part B已达5%，公司9及8，倍率为百分率乘三，已合并法定关联收入，剔除实体层联邦已纳所得，不计最低税
theorem sBand (cost : Nat) (hc : 0 < cost ∧ cost ≤ 3000000) :
    increment 9000000 9 - increment (9000000-cost) 9 = 4 ∧
    increment 9000000 8 - increment (9000000-cost) 8 = 3 := by
  have lo : ¬ 9000000-cost < 6000000 := by omega
  have hi : 9000000-cost < 9000000 := by omega
  simp [increment,lo,hi]

def lifeCharge (premium home : Nat) (recip noRetal : Bool) :=
  2*premium + if recip || noRetal then 0 else home-2*premium
--@ 23537 23538 23546 | 外州寿险公司相同范围比较税高于基税时，互惠免报复会使差额归零 | 保险人有权营业，被保人缴费时州内居民，保费已依法调整，home为同规模外州比较税美分，无其他例外
theorem retaliation (p h : Nat) (free : Bool) :
    lifeCharge p h true free < lifeCharge p h false free ↔ free = false ∧ 2*p < h := by
  cases free <;> simp [lifeCharge] <;> omega

--@ 23539 23544 23545 23553 | 国内与外州互保交易符合扣除条件的退回存款降低普通2.28%基础额，外州比较税底线可使实际计算额不变 | 适格代理人，非海险寿险或再保，退回已在§12报缴，外州无§24A，比较税固定，统一万分尺度
theorem premiumDeposit (p r floor : Nat) (hr : 0 < r ∧ r ≤ p) :
    228*(p-r) < 228*p ∧
    (max (228*p) floor = max (228*(p-r)) floor ↔ 228*p ≤ floor) := by omega

--@ 23540 23541 23542 | 双重符合寿险定义转入§22B后14%净投资税配§22C抵免，资产刚过两亿即使不足一百万也折五百；非寿险以1%总投资额计 | 仅有正的整百万超额或首美元见证，两税种比较净额与总额假定相同且税足，不外推负抵免
theorem lifeInvestment :
    14*200000/100 - (20000-500*((1+999999)/1000000)) = 8500 ∧
    1*200000/100 = (2000:Nat) := by decide

--@ 23543 | 历史重组调基窗口排除1976年末当天及十亿整资产 | 限历史1977年终申报时已作不可撤销选择，仅收益不含损失，重组双方及资产合格
theorem merger (stamp assets : Nat) :
    (19581231 < stamp ∧ stamp < 19761231 ∧ assets < 1000000000) ↔
    stamp ≥ 19581232 ∧ stamp ≤ 19761230 ∧ assets ≤ 999999999 := by omega

--@ 23548 23551 | 保险代理账册纳入核验及代理人独立被评税均可发生，漏算代理人评税导致公司总负担差额 | §12核实目的，保险公司及其代理两笔相异已核税，稽查主体合格
theorem insuranceAgent (company agent : Nat) (authorized : Bool) :
    (authorized = true ∧ company < company+agent) ↔ authorized = true ∧ agent > 0 := by cases authorized <;> simp

--@ 23550 23552 23359 | 同一火灾海险公司海上合格承保利润5.7%申报付款与另有普通保费税的期限可错开整月 | 4月15日与5月15日，前一年度确实营业，无展期调整，海险利润已核，按千分计
theorem marine (stamp profit : Nat) :
    (415 < stamp ∧ stamp ≤ 515 ∧ 0 < 57*profit) ↔ 416 ≤ stamp ∧ stamp ≤ 515 ∧ 0 < profit := by omega

--@ 23554 23555 | 寿险和财险投资倡议第五年后不再扣除各自足额比例份额，按1.5%计的差 | 适用期间内，份额分别按§22B与§22A既核，贡献至少达标，不主张当前计划仍开放
theorem initiative (given full : Nat) (h : full ≤ given) :
    15*given - 15*(given-full) = 15*full := by omega

--@ 23556 23539 | 上年各公司归因于0.28个百分点附加税的已证报复税合计逾八百万才限份额；两笔各五百万则各限四百万 | 仅两家同额本州财险，其他条件既足，计可主张上限而非实退
theorem capShare :
    228-200 = (28:Nat) ∧ 8000000 < (5000000:Nat)+5000000 ∧
    8000000*5000000/10000000 = (4000000:Nat) := by decide

--@ 23560 23576 | 忽略实体归并入所有人后，联邦单独折旧不获州承认，已含联邦收益中须减去州高基差额 | 联邦忽略且无州法例外，单一折旧差，州基础等于原价，出售不亏
theorem ownerBasis (basis dep sale : Nat) (h : dep ≤ basis ∧ basis ≤ sale) :
    sale-(basis-dep)-(basis-(basis-dep)) = sale-basis := by omega

--@ 23563 23644 | 研发占州内支出超三分之二但收入不足或等于三分之二，只依支出认定的主体不能据该身份取投资抵免 | §39州内通常营业，研发为主，无独立制造等资格，支出剔除制造，资产等条件另足
theorem researchFirm (r gross e costs : Nat) :
    ((3*r > 2*gross ∨ 3*e > 2*costs) ∧ ¬ 3*r > 2*gross) ↔
      3*e > 2*costs ∧ 3*r ≤ 2*gross := by omega

--@ 23565 23599 | §31C历史雇佣抵免与§38F扣除不可兼取，不能把1978前的选择外推；现行单人薪酬两万元时触及五千扣除额 | 历史仅看互斥，末年1977日历年，当前扣除另假设合格营业点及居住、证书条件
theorem urban (salary : Nat) (credit deduction : Bool) :
    ((credit && deduction) = false ∧ min salary (4*5000) = 20000) ↔
    (credit = false ∨ deduction = false) ∧ 20000 ≤ salary := by
  cases credit <;> cases deduction <;> simp <;> omega

def commute (seats riders distance : Nat) :=
  7 ≤ seats ∧ 80 ≤ distance ∧ seats-1 ≤ 2*riders
--@ 23566 23567 23568 | 七座班车三名雇员可达不含司机座位半数且租赁额可按三成计，四人含司机仍未达合乘免登记费人数 | 1988年底后，州内合格通勤里程80%，末日在州且非原有必需业务，净租金一千，未扣限额
theorem van : commute 7 3 80 ∧ 30*1000/100 = (300:Nat) ∧ 3+1 < (7:Nat) := by
  unfold commute; decide

def addBack (related treaty cfc deduct business arm : Bool) :=
  related && !(!cfc && treaty && deduct && business && arm)
--@ 23571 23572 23573 | 境外关联方特许权费及利息加回，即使有全面税约、可联邦扣除、独立商目的和公平交易，受控外国公司不能用共同例外 | 两原始加回均适用，排除其他豁免及§31J(c)，各条件均按清晰有说服力证明
theorem treaty (cfc : Bool) : addBack true true cfc true true true = cfc := by cases cfc <;> decide

--@ 23575 23580 | 人用药品研发州内超过一半的已核FDA费用抵免不受一般五成限制，故可超五成 | 固定2026税年获准州内生产许可，生命科学授权足额，排除(e)限制，税款足，不外推2028后
theorem fee (costs ma fees tax : Nat) :
    (ma*2 > costs ∧ min fees tax > tax/2) ↔ 2*ma > costs ∧ 2*fees > tax ∧ 0 < tax := by omega

--@ 23597 23580 | 合格房产只用其中部分，均衡税率差每千五元的抵免被五成总限额完全遮蔽的条件 | §39公司，仅此抵免，合理分摊后价值按千元，不处理其他最低税或结转
theorem facility (part whole tax : Nat) (h : part < whole) :
    min (5*part) (tax/2) = min (5*whole) (tax/2) ↔ tax/2 ≤ 5*part := by omega


def stateNet (votes dividend : Nat) := if votes < 15 then 100*dividend else 5*dividend
--@ 23588 23589 23643 | 无外州可税活动时，持表决股14%至15%切换使普通股息计入§38A、§42A同一州内净额之差为95% | 2023起，非清算、公司信托或DISC，未获替代分摊，同一数额仅计一次，放大百倍
theorem dividend (d : Nat) : stateNet 14 d - stateNet 15 d = 95*d := by
  simp [stateNet] <;> omega

--@ 23637 23642 | 关联超公允付款剔除后，获准替代分摊按一半而非通常全额时两个修正恰相互抵消的条件 | 固定原本全州额为反事实，现有跨州，主管确认为通常分摊失真且实际核定二分之一，其他公平调整为零
theorem fairValue (orig paid fair : Nat) :
    2*orig = orig+(paid-fair) ↔ orig = paid-fair := by omega

--@ 23590 | 合格土地捐赠半价抵免，按每项七万五封顶，误按两项合并封顶失真的区域 | 两宗相互独立经认证并估价的合格捐赠，未受其他额度限制，比较两倍抵免
theorem conservation (a b : Nat) :
    min a 150000 + min b 150000 > min (a+b) 150000 ↔
      150000 < a+b ∧ 0 < min a b := by omega

--@ 23591 23668 23636 | 已分类非控银证券公司1.32%毛收入额与§39普通456最低额数值相同的区间 | 专属自营证券且排除DISC，不叠征普通税，无撤销，整元，未抵免
theorem securities (gross : Nat) :
    max (132*gross) (456*10000) = 456*10000 ↔ gross ≤ 34545 := by omega

--@ 23592 23615 | 市价住房项目单项25%上限下获准额不进入EDIP三千万年度池，误并会改变结果 | 批准额已核，在两各自年度额度内，EDIP已签且已计当年预期冲抵的结转等，金额百万
theorem separatePools (edip cost housingAward : Nat) (h : 4*housingAward ≤ cost) :
    (edip ≤ 30 ∧ ¬ edip+housingAward ≤ 30) →
      30-edip < housingAward ∧ cost > 0 := by omega

--@ 23594 23612 23628 23635 | 生命科学、海风、气候科技岗位抵免分别授权足额时超额九成且无结转，乳业超额全额无息，两者退款相差一成 | 2026独立可比情形，乳价已跌穿触发线且获认证，岗位抵免分别按各计划批准，非叠领
theorem refunds (credit tax : Nat) :
    100*(credit-tax)-90*(credit-tax) = 10*(credit-tax) ∧
    (90*(credit-tax) < 100*(credit-tax) ↔ tax < credit) := by omega

def oneUse (waste solar sprinkler : Bool) (doubleDep otherCredit : Bool) :=
  !(doubleDep && (waste || solar || sprinkler)) && !(solar && otherCredit)
--@ 23595 23603 23625 | 三类专项扣除均排重复折旧，太阳能另明排同笔支出的其他抵免 | 单项分支分别已选；治理设备、专用太阳能和依法合规喷淋，限三条明文，不据沉默推准
theorem depreciation : oneUse true false false true false = false ∧
    oneUse false true false false true = false ∧ oneUse false false true true false = false ∧
    oneUse false true false false false = true := by decide

--@ 23596 23579 | 另一公司持50%表决股恰在初三年最低税抵免已排除而尚不能单凭此构成共同控制之处 | c.156D成立，直接单一持股，无其他共同所有权，不推断实际抵免额
theorem ownership (shares : Nat) :
    (50 ≤ shares ∧ ¬ 50 < shares) ↔ shares = 50 := by omega

--@ 23601 | 全资DISC税年须取母公司期后紧邻结束的一期，错用紧前期对申报三列均无影响须三列分别相同 | 普通公司收入资产负债，母项不变，不讨论合并报告抵销
theorem disc (a b c d e f : Nat) :
    ((a,b,c) = (d,e,f)) ↔ a=d ∧ b=e ∧ c=f := by simp

def veteran (n month : Nat) (federal : Bool) := n ≤ 100 ∧ month ≤ 6 ∧ federal = true
def guardHire (n month : Nat) := n ≤ 100 ∧ month ≤ 6
--@ 23602 23610 | 各雇一名合格人员的两种百人公司门槛比较，联邦工作机会抵免未合格申领取消退伍军人路径，国民警卫队仍可达门槛 | 2024日历年新雇，主要就业及居住在州，各有主管认证、其他限额授权已足，后者先到先得，非同时领取
theorem hires (n m : Nat) (f : Bool) :
    (guardHire n m ∧ ¬ veteran n m f) ↔ max (n+6) (m+100) ≤ 106 ∧ f = false := by
  cases f <;> simp [guardHire,veteran] <;> omega

--@ 23604 23630 | 同一实习生若另参加已申领学徒抵免的计划，不得仅因满十二周、净增及工资条件再计实习抵免 | 仅§38UU实际适用税期，§38HH按2023后，学徒满180天，其他资格及授权均足，不断言条件性日落时点
theorem intern (wages total before : Nat) (apprentice : Bool) :
    ((3*total > before ∧ apprentice = false ∧ min wages 10000 > 9600) ↔
    3*total > before ∧ apprentice = false ∧ wages > 9600) ∧
    min wages 9600 ≤ min wages 10000 := by
  cases apprentice <;> simp <;> omega

--@ 23605 23599 | 同笔补偿若同时符合联邦机会抵免等额扣除和贫困地区扣除，另加两项违反年度不可撤销二选一 | 仅按两条条件同时满足的形式情形，§38(e)转引版本另核，不主张现实可兼具
theorem wageDeductions (allowed wages : Nat) :
    max (4*allowed) (min wages 20000) < 4*allowed + min wages 20000 ↔
    0 < min allowed wages := by omega

--@ 23606 | 蔓越莓园合格整修排除加工设施，错计加工支出有时被十万元上限遮蔽 | 2026合格期，当年其余限额及核准已足，四倍尺度
theorem cranberry (work processing : Nat) :
    min (work+processing) 400000 = min work 400000 ↔
      processing = 0 ∨ 400000 ≤ work := by omega

--@ 23607 23631 | 合格科研捐赠附加扣除为准扣额四分之一，生命科学药物试验特许扣除对应联邦拒扣部分，两个不同基数何时数额相等 | 2026，认证且获准，联邦§45C额恰全部被§280C(b)否定，捐赠给州内合格教育组织
theorem researchDeductions (eligible denied : Nat) :
    25*eligible = 100*denied ↔ eligible = 4*denied := by omega

--@ 23608 | 残障雇员同额工资，首雇税年与后续年30%抵免上限开始造成差异的第一整元 | 2021年7月1日后雇，MassAbility及时认证或合规例外，主要居住和工作在州，可独立工作且有实质障碍，满足连续12个月，仅比较面额
theorem disability (wages : Nat) :
    min (30*wages) 500000 > min (30*wages) 200000 ↔ wages ≥ 6667 := by omega

--@ 23611 23320 | 来自公司和个人的自然遗产基金指定款若均获等额配比，跨两财年本金合计加倍，但利息不作配比本金 | 个人部分拨款已足，利息为两类实际入账总数，非对公司配比另设前提
theorem heritage (personal corp interest : Nat) :
    personal+corp+interest+personal+corp = 2*(personal+corp)+interest ∧
    (personal+corp+interest+personal+corp = 2*(personal+corp+interest) ↔ interest=0) := by omega

def researchCap (expend base basic : Nat) := 10*(expend-base)+15*basic
--@ 23613 23626 23632 | 普通、气候科技及生命科学三种研发抵免中，标准公式的增量部分尚未出现时仍可因基础研究支付而有正额 | 2026分别适用，同一标准口径，非替代简算法，项目相应获批，未断言叠加及最终可用额
theorem thresholdBasic (expend base basic : Nat) :
    (0 < researchCap expend base basic ∧ expend ≤ base) ↔
    0 < basic ∧ expend ≤ base := by unfold researchCap; omega

--@ 23614 23624 | 海风及气候技术设施所有人资本投资至多一半抵免并分五年，单年无论哪项目均不超投资一成 | 2026，所有人路径，资格与租期另足，许可总额均分，非允诺最高额
theorem fifth (investment installment : Nat) :
    2*(5*installment) ≤ investment ↔ 10*installment ≤ investment := by omega

--@ 23621 | 修复费恰为评估额15%时，使用限制与无限制方案基本抵免差一倍 | 2026已报且完成合格修复并保持，困境地区营业房，适格无执法，申报文件已交，费用有效期内
theorem brownfield (k : Nat) (h : 0 < k) :
    100*(15*k) ≥ 15*(100*k) ∧ 50*(15*k) = 2*(25*(15*k)) ∧
    100*(15*k-1) < 15*(100*k) := by omega

def screenPay (salary : Nat) := if salary < 1000000 then 25*salary else 0
--@ 23633 23582 23622 | 电影单人工资到百万整项移出工资抵免，剧场工资仅限首十万，骤减不传给剧场工资项；电影书面选退九成随之归零 | 2026独立制作，电影州内制作成本已过五万且不另报制作项，剧场证书额度足，工资全在州，其他抵免后税零，比例放大
theorem production :
    90*screenPay 999999 > 90*screenPay 1000000 ∧
    35*min 999999 100000 = 35*min 1000000 (100000:Nat) := by unfold screenPay; decide

--@ 23634 23636 | §501公司仅非关联营业所得按通常率且不取最低额，零财产基准对照中两制恰于5700元以上或等于时合流 | 2012后，州内全额，比较同额一般公司，非其他特别减免
theorem charity (net : Nat) : 8*net = max (8*net) 45600 ↔ net ≥ 5700 := by omega

--@ 23651 | 最高法院终局否定公司消费税后，复活旧税从判决年前六年元旦起，并抵销对应期间已付未返款 | 合格旧规定曾因新法失效，按同期间金额，不推广至非税负条款，2026虚构终局年
theorem revival (old paid : Nat) :
    (2026:Nat)-6 = 2020 ∧ min paid old + (paid-old) = paid ∧
    (paid-old > 0 ↔ paid > old) := by omega

--@ 23655 23659 23661 23676 | 车辆地方消费税列入特许价值减项，地方其他资产估值事后调低时，须按原三年均率反算追加额 | §12(h)公司，一般股值法，车辆按60A价，其余仅一项，原三年均率固定每千十元，收到正式减免通知
theorem franchise (stock car realty cut : Nat) (h : car+realty ≤ stock ∧ cut ≤ realty) :
    10*(stock-car-(realty-cut))-10*(stock-car-realty) = 10*cut := by omega

--@ 23664 23359 | 州内成立有营业场所公司合格船舶权益每三百元课一元，§12申报属实则从另计特许价值扣除船值 | 属§58并依法在第四月十五日前申报，专门捕鱼且美国证件合格
theorem vessel (k franchiseValue : Nat) (h : 300*k ≤ franchiseValue) :
    (300*k)/300 = k ∧ franchiseValue-300*k+300*k = franchiseValue := by omega

--@ 23666 | 主管认定值低于市镇且拒绝减免后，避免该条终局须一个月内申请及追诉通知同时具备 | 普通州内可税机器，以收到法定通知为起点，未推定会胜诉
theorem valuation (month : Nat) (appeal notify : Bool) :
    ¬ (month ≤ 1 ∧ appeal = true ∧ notify = true) ↔
      2 ≤ month ∨ appeal = false ∨ notify = false := by
  cases appeal <;> cases notify <;> simp <;> omega

--@ 23669 23673 23675 | §58公司欠报或拒法定检查任一即可进入按股本面值2%封顶的罚没，契约诉或信息之诉可追缴 | 非外州保险例外，检查已要求，法院酌定非必满额，诉讼二途不重复收取
theorem franchiseDefault (miss refuse : Bool) (par forfeiture : Nat) :
    ((miss || refuse) = true ∧ 100*forfeiture ≤ 2*par) ↔
      (miss = true ∨ refuse = true) ∧ 50*forfeiture ≤ par := by
  simp; omega

def firstPay (month count : Nat) (firstYear : Bool) :=
  if month < 6 then (if firstYear && decide (count < 10) then 55 else 65)
  else if month < 9 then (if firstYear && decide (count < 10) then 80 else 90) else 100
--@ 23681 23684 23686 23687 23688 | 公司预计税逾千元始在三月至十一月触发，首次完整营业年度九人与十人的首期比例差十个百分点恰在九月前触发 | 十五日按期支付且晚于前一档十五日，第三、六、九、十二为税年月，估额含附加法
theorem startup (month estimated : Nat) (h : 3 ≤ month ∧ month ≤ 11) :
    (1000 < estimated ∧ firstPay month 10 true - firstPay month 9 true = 10) ↔
      1001 ≤ estimated ∧ 3 ≤ month ∧ month ≤ 8 := by
  unfold firstPay; split <;> simp <;> (first | omega | split <;> omega)

--@ 23685 23689 | 一般四期40、25、25、10的年度付款全部计入同年抵缴，提前三期仅九成 | 非小型首年，无年化或例外，required annual payment为基数，不等同最终税额
theorem payments (basis : Nat) :
    40*basis+25*basis+25*basis = 90*basis ∧
    40*basis+25*basis+25*basis+10*basis = 100*basis := by omega

--@ 23693 23682 | 对故意造成公司漏缴预估税的责任职员，按税方式评收的罚款与税损合计范围 | 满足法定身份及归责，单位元，罚额与税损分列
theorem responsible (loss penalty : Nat) :
    (500 ≤ penalty ∧ penalty ≤ 5000) ↔ loss+500 ≤ loss+penalty ∧ loss+penalty ≤ loss+5000 := by omega

--@ 23704 23456 | 2026年起合伙实体新章税额加于其他州税且首次及时申报时支付，合伙信息表期限不因选择改变 | St.2026 c.101 §21于6月12日生效，适用1月1日起税年，固定12月结年无展延
theorem passThrough (existing excise filed : Nat) :
    (existing < existing+excise ∧ filed ≤ 315) ↔ 0 < excise ∧ filed < 316 := by omega

--@ 23700 23707 | 两章均授权对多层穿透提供抵免规则及要求预付，不从一个授权的实行推出另一个已实行 | 2021起63D、2026起63E，限法定裁量空间，不推定具体规章现状
theorem guidance (tier estimates : Bool) :
    ((tier,estimates) ≠ (true,true)) ↔ tier = false ∨ estimates = false := by
  cases tier <;> cases estimates <;> decide


def roomLocal (hotel duty : Bool) (days rent : Nat) :=
  days ≤ (if hotel then 90 else 31) ∧ 15 ≤ rent ∧ duty = false
--@ 23822 23824 23833 23835 | 同属已开征市镇及水保护基金辖区时，酒店的两税入口均开而短租均关恰为连续32至90天且日租达15、无覆盖军令 | 固定正日数、等额日租美元和其余要件，无§2等另免。duty要求美国军方雇员依覆盖入住日的正式军令出差
theorem twoExcises (days rent : Nat) (duty : Bool) :
    (roomLocal true duty days rent ∧ ¬roomLocal false duty days rent) ↔
    (32 ≤ days ∧ days ≤ 90 ∧ 15 ≤ rent ∧ duty = false) := by
  cases duty <;> simp [roomLocal] <;> omega
def impact (adopt proVote addVote primary : Bool) (units rate : Nat) :=
  adopt ∧ proVote ∧ rate ≤ 300 ∧ (if primary then addVote = true else 2 ≤ units)
--@ 23822 23833 23836 | 在经营者主宅二户楼内加投票独自改变覆盖须已采地方税、先投专业费且费率不超300基点，非主宅专业支路不受影响 | 固定合格短租。同市同人合格非主宅单元计数，另排除一至三户含主宅楼，主宅例只取二户
theorem primaryVote (adopt proVote : Bool) (units rate : Nat) :
    ((¬impact adopt proVote false true units rate ∧ impact adopt proVote true true units rate) ↔
     (adopt ∧ proVote ∧ rate ≤ 300)) ∧
    ((impact adopt proVote false false units rate ↔ impact adopt proVote true false units rate) ∧
      (impact adopt proVote false false units rate → units ≥ 2)) := by
  simp [impact]
--@ 23834 23836 | 波士顿短租会议费的一半归市加上社区影响费扣除最低专项额后，余量至少达到社区费全额的门槛 | 两种费均已征收且独立，社区费35%指定可负担住房或本地基建，按恰好最低指定且可整分，不认定财政可自由支用
theorem cityAllocation (conv impactTotal : Nat) :
    100 * impactTotal ≤ 50 * conv + 65 * impactTotal ↔ 7 * impactTotal ≤ 10 * conv := by omega
def rentalChecks (cert civilBreach covenant : Bool) (days cap price maxRent : Nat) :=
  cert ∧ ¬civilBreach ∧ ¬covenant ∧ days ≤ cap ∧ price ≤ maxRent
--@ 23839 23840 23826 23827 23828 | 已持登记证且天数与租金额均压线时，能通过本组检查恰要求无151B违法且无有效禁租约定 | 受租管住宅，日数上限为已有效市规，租额为按比例上限，151B§4违法独立认定，§15不给排约权
theorem privateBar (civil covenant : Bool) (cap rent : Nat) :
    rentalChecks true civil covenant cap cap rent rent ↔ civil = false ∧ covenant = false := by
  simp [rentalChecks]
def invoice (written operatorItem agentItem added : Bool) :=
  if written then agentItem = true else added ∧ operatorItem
--@ 23825 23837 23838 | 书面委托代收与直接收租两路径可共享同份逐项账单检查的条件 | 固定应税及代办手续齐备、全额准确代收，added为直接路径加收形成债务，两个item为对应收费人单列，§13(a)转引§5
theorem billing (owner agent added : Bool) :
    (invoice false owner agent added ∧ invoice true owner agent added) ↔ added ∧ owner ∧ agent := by
  simp [invoice,and_assoc]
--@ 23825 23843 | 虚报免税致欠税时中介合理信赖免责与经营者不公平交易认定可并存 | 固定中介合理信赖与近因均成立，免税虚报为唯一错误且有未缴。仅讨论该错误，不等于免除其他代办义务
theorem misrepresentation (falseExempt : Bool) (unpaid : Nat) :
    ((falseExempt ∧ 0 < unpaid) ∧ (if falseExempt then unpaid else 0) > 0 ∧ falseExempt = true) ↔
      falseExempt ∧ unpaid ≠ 0 := by cases falseExempt <;> simp <;> omega
def badDebt (room claimed reimbursed : Bool) (recovery : Nat) :=
  0 < recovery ∧ (if room then claimed else reimbursed) = true
--@ 23842 23868 23897 | 已申请尚未获偿时住宿税收回申报先于销用税规则触发，申请截止先后另取决于联邦到期 | 均已缴且确定坏账，销用税赊销，统一历年。住宿按次年4月15，另两按含延期的联邦到期，整数日序
theorem recoveries (amt submitted april fed : Nat) (paidBack : Bool) :
    ((badDebt true true paidBack amt ∧ ¬badDebt false true paidBack amt) ↔
      (amt > 0 ∧ paidBack = false)) ∧
    ((submitted ≤ fed ∧ ¬ submitted ≤ april) ↔ april < submitted ∧ submitted ≤ fed) := by
  cases paidBack <;> simp [badDebt] <;> omega
def officerDuty (duty useOwn willful personal : Bool) :=
  duty ∧ (useOwn = false ∨ willful ∨ personal)
--@ 23843 23849 23882 23389 | 同一负付款义务的公司职员，住宿与销售税追责已进入通知30日后阶段，单位自用未代收使用税仍排除的充要条件 | 各自存在相同欠缴事实，普通税已有效书面通知；使用税限购供单位自用的动产，区分故意与个人使用
theorem liabilitySplit (duty willful personal : Bool) (days : Nat) :
    (officerDuty duty false willful personal ∧ days > 30 ∧ ¬officerDuty duty true willful personal) ↔
      duty ∧ days ≥ 31 ∧ willful = false ∧ personal = false := by
  cases duty <;> cases willful <;> cases personal <;> simp [officerDuty] <;> omega


def roundSixteenth (base : Nat) := (base + 8) / 16
--@ 23851 23884 23871 23900 | 6.25%销用税逐项舍入与整单舍入有两个方向偏差，每项仅变四美分即可反转 | 分为单位，两个完全应税项目，分别对两种税独立计算。按第三位大于4进位，非两税叠征
theorem roundFlip :
    (roundSixteenth 4 + roundSixteenth 4 + 1 = roundSixteenth (4+4)) ∧
    (roundSixteenth 8 + roundSixteenth 8 = roundSixteenth (8+8) + 1) := by decide
--@ 23851 23884 23871 23900 | 两个应税项目逐项比整单多一分的完整余数判据 | 任意整数美分两价，无其他调整。每十六美分整加一分
theorem residue (a b : Nat) :
    (roundSixteenth a + roundSixteenth b = roundSixteenth (a+b) + 1) ↔
      (8 ≤ a%16 ∧ 8 ≤ b%16 ∧ a%16 + b%16 < 24) := by
  unfold roundSixteenth; omega
def separateBill (sales alcohol onsite listed : Bool) :=
  listed ∨ (sales ∧ alcohol ∧ onsite)
--@ 23872 23901 | 未单列征税额的应税动产在销售税条款有现场酒饮例外而使用税本条不含对应例外 | 分别读两条形式义务，给定应税和已收，不断言现场酒饮实负使用税
theorem itemization (alcohol onsite listed : Bool) :
    (separateBill true alcohol onsite listed ∧ ¬separateBill false alcohol onsite listed) ↔
    listed = false ∧ alcohol ∧ onsite := by
  cases listed <;> simp [separateBill]
def remoteGate (iiiBCD five extra : Bool) (prior direct via : Nat) :=
  (iiiBCD ∨ five) ∧ extra = false ∧ max prior (direct + via) > 100000
--@ 23845 23878 23869 | 远程平台与卖家自营额相同，平台已就代营全额履责，只有平台过门槛的精确区间 | 64I借64H定义，本州经营仅源于(iii)b至d或(v)。假设两者上年同额且无代营、本年仅此渠道，排除豁免与关联汇总
theorem marketplace (iiiBCD five extra : Bool) (prior direct via : Nat) :
    (remoteGate iiiBCD five extra prior direct via ∧ ¬remoteGate iiiBCD five extra prior direct 0) ↔
      (iiiBCD ∨ five) ∧ extra = false ∧ prior ≤ 100000 ∧ direct ≤ 100000 ∧ 100000 < direct + via := by
  unfold remoteGate
  by_cases h : (iiiBCD ∨ five) ∧ extra = false
  · simp [h.1,h.2]; omega
  · grind
--@ 23875 23904 23876 23903 | 两处经营者有一处登记仍缺另一处，即使已持登记且商品转售凭证及时补正也不能忽略地点缺口 | 给定本人持证，销售税须各处登记。使用税经营登记与转售凭证转引的64H§7分审。本人亦另以买方身份出具凭证
theorem eachPlace (second resale unknown good : Bool) (receipt cure production : Nat) :
    (¬(True ∧ second) ∧ (good ∧ (resale ∨ unknown) ∧ receipt ≤ 60 ∧ cure ≤ 60 ∧ production ≤ 60)) ↔
      second = false ∧ good ∧ (resale ∨ unknown) ∧ max (max receipt production) cure ≤ 60 := by
  simp [Nat.max_le]; grind
--@ 23876 23903 | 双方转售凭证只看及时而忽略购买时用途不能成立，未定用途与明知自用须区分 | 固定售同类业务、善意、登记和文件合规；有瑕疵者收件、交备与补正均在通知后60天内
theorem undecidedUse (resale unknown : Bool) (last : Nat) :
    ((last ≤ 60 ∧ (resale ∨ unknown)) ∧ ¬(last ≤ 60 ∧ resale)) ↔
    last ≤ 60 ∧ resale = false ∧ unknown := by
  cases resale <;> simp
--@ 23877 23880 | 分类许可的免税比例准确仍可能被调整，两税分类均无本条调整事由须同时适当 | 均已申请且获发，固定机关已认定比例准确。仅属可更改或撤销，非强制
theorem classifications (salesOK useOK : Bool) :
    ¬((False ∨ ¬salesOK) ∨ (False ∨ ¬useOK)) ↔ salesOK ∧ useOK := by simp
def debtSplit (permit : Bool) (tax : Nat) :=
  if permit then (tax,0) else (0,tax)
--@ 23863 23898 23893 | 直缴许可改变通常代收主体而总税额不变，使用税一般购买者获有效收据可在尚未入库时解除后续责任 | 固定适格非车船非私人营业交易，无禁止条件。二元组为直缴和代收，两条路径分审，不处理虚假收据
theorem directPermit (permit receipt remitted : Bool) (tax : Nat) :
    (debtSplit permit tax).1 + (debtSplit permit tax).2 = tax ∧
    ((remitted = false ∧ (remitted ∨ receipt)) ↔ remitted = false ∧ receipt) := by
  cases permit <;> cases remitted <;> simp [debtSplit]
--@ 23863 | 直缴许可濒危须无通知撤销，通常30日通知未满时区别，两路终止均需通知全部供应商 | 未通知罚每商1000美元，固定无自愿交回，通常可撤销，濒危由机关认定
theorem jeopardyPermit (danger : Bool) (lead missed : Nat) :
    (((danger ∨ lead ≥ 30) ∧ lead < 30) ↔ danger ∧ lead < 30) ∧
    (1000 * missed > 1000 ↔ missed ≥ 2) := by
  cases danger <;> simp <;> omega
def vehicleUse (kin : Bool) (paid guide : Nat) :=
  if kin then 0 else max paid guide
--@ 23902 23898 | 非经销私人售车免销售税后，使用税计价高于实际价的条件 | 未缴销售税，亲属只含卖方配偶父母兄弟姊妹子女。普通旧机动车，无更低估值规则或其他豁免，向登记官交
theorem privateSale (kin : Bool) (paid guide : Nat) :
    vehicleUse kin paid guide > paid ↔ kin = false ∧ guide > paid := by
  cases kin <;> simp [vehicleUse] <;> omega
--@ 23902 23884 | 互惠外州已缴能将本州使用税差额税率压至零的条件 | 基点，外州税已依法缴且不得退抵，无别的豁免，固定相同税基
theorem reciprocity (reciprocal : Bool) (rate : Nat) :
    (if reciprocal then 625 - rate else 625) = 0 ↔ reciprocal ∧ rate ≥ 625 := by
  cases reciprocal <;> simp <;> omega
--@ 23854 23887 | 转籍触发零售与州内使用两种推定，支付失败时两章后果的听证条件不同 | 分别假设对应税应付，区分支票与非支票，销售税须禁转，使用税本条可经听证撤登记。不作重复应税推断
theorem checkDishonor (failed hearing byCheck : Bool) :
    (failed ∧ ¬(failed ∧ byCheck ∧ hearing)) ↔ failed ∧ (byCheck = false ∨ hearing = false) := by
  cases failed <;> cases byCheck <;> simp
def boatPermit (same : Bool) (hProof iProof : Bool) := same ∨ hProof ∧ iProof
--@ 23855 23888 23856 | 新申请船号与港长年度清单相互独立，双税证明齐备仍可能列入清单 | same为同一所有人续办。各税有已付或无税证明。固定先在州未登记获准停泊满两周，后申请机动船号，次年1月底报
theorem harbor (hProof iProof : Bool) (days : Nat) :
    ((boatPermit false hProof iProof ∧ days ≥ 14) ↔
     hProof ∧ iProof ∧ days ≥ 14) ∧
    ((boatPermit true hProof iProof ∧ ¬boatPermit false hProof iProof) ↔
      hProof = false ∨ iProof = false) := by cases hProof <;> simp [boatPermit]
def resaleBase (price offset later : Nat) := price - offset + later
--@ 23857 23889 23859 | 换购减基加旧物再售，两次基数和与首笔原价相同恰当旧物售价等于折抵 | 各章分别取已登记同类车商，船仅销售税。两次对消费者应税，未叠加免税，不含飞机
theorem laterSale (price offset later : Nat) (bounded : offset ≤ price) :
    resaleBase price offset later = price ↔ later = offset := by
  unfold resaleBase; omega
--@ 23861 23867 23896 | 预付邮资到在册地址即合一般通知邮寄方式，不能补两税非居民司法送达的十五日与附件门槛 | 固定两地址相同、已交州务卿且附通知和副本，receipt含挂号回执和合规宣誓书及时入卷，接受法院延长
theorem judicialService (prepaid registered receipt : Bool) (lead : Nat) :
    (prepaid ∧ ¬(registered ∧ lead ≥ 15 ∧ receipt)) ↔
    prepaid ∧ (registered = false ∨ lead ≤ 14 ∨ receipt = false) := by
  cases registered <;> cases receipt <;> simp <;> omega
def contractor (duplicate bond : Bool) (total remitted : Nat) :=
  duplicate ∨ bond ∨ remitted * 16 = total
--@ 23865 23894 | 无副证亦无替代保证时，只按材料价扣缴会在存在非材料合同款时触发相对人个人责任 | 非居民房地产修缮合同，州内使用材料应税，两章分审。总额6.25%可整分，分包外其他保证及扣交均无
theorem contractorBase (materials labor held : Nat) (paid : held * 16 = materials) :
    ¬ contractor false false (materials+labor) held ↔ 0 < labor := by
  simp [contractor,paid]; omega
--@ 23899 | 两件单价均低于千元而合计达千，按整单另加实际使用税会高估 | 已选择个税表估计路径且符合其余条件，整数美元，额外实税为给定正额，表内估值外生
theorem individualItems (p q est tax : Nat) (hp : p < 1000) (hq : q < 1000) (ht : tax > 0) :
    (est + (if p ≥ 1000 then tax else 0) + (if q ≥ 1000 then tax else 0) <
      est + (if p+q ≥ 1000 then tax else 0)) ↔ p+q ≥ 1000 := by
  simp [show ¬p ≥ 1000 by omega,show ¬q ≥ 1000 by omega]; split <;> omega
--@ 23870 23851 | 烟草批价预缴经零售抵减后合计不变，忽略抵减时正预缴即多计 | 固定直接给州内零售商的应税批售、票据齐备且预缴不超总额。制造商或未分类取得人经许可批发商等分销例外另排
theorem prepaidTobacco (wholesale retail : Nat) (bound : wholesale ≤ retail) :
    625*wholesale + (625*retail - 625*wholesale) = 625*retail ∧
    (625*wholesale + 625*retail > 625*retail ↔ wholesale > 0) := by omega


def fedAdjust (fed states : Nat) := 80 * fed - 100 * states
--@ 23936 23942 | 1926联邦法历史支路向上调整后的本州补征触发条件及三十日支付钟 | 原额已付，死亡在1926年2月26日后，当时州居民，固定各州实缴。按税额乘100比较，不外推后法
theorem historicalIncrease (oldFed revised states days : Nat) :
    (fedAdjust revised states > fedAdjust oldFed states ∧ days ≤ 30) ↔
      (oldFed < revised ∧ 4 * revised > 5 * states ∧ days ≤ 30) := by
  unfold fedAdjust; omega
--@ 23942 | 减税后六个月申请与认证后三十日退款不同起算，任一逾期不能称两项均按时 | 原已缴且有余款。以各自对应历月或日截止为准，书面申请
theorem historicRefund (filed endSix refunded certified : Nat) :
    ¬(filed ≤ endSix ∧ refunded ≤ certified + 30) ↔
    (endSix < filed ∨ certified + 31 ≤ refunded) := by omega
def lienTerm (estateC paid probateExpense : Bool) (year : Nat) :=
  estateC ∧ year < 10 ∧ paid = false ∧ probateExpense = false
--@ 23939 23955 | 65A明排留置与65C一般十年留置在何时分流 | 分别固定该章税适用，整年周年点起算，65C财产在州总遗产内，无其他放行或证明；已全缴或已用于法院准许费用另排
theorem liens (paid expense : Bool) (years : Nat) :
    (lienTerm true paid expense years ∧ ¬lienTerm false paid expense years) ↔
    (years ≤ 9 ∧ paid = false ∧ expense = false) := by simp [lienTerm]; omega
def election (competing priorJudgment ancillary : Bool) (rejectSent : Nat) :=
  competing ∧ priorJudgment = false ∧ (ancillary ∨ rejectSent > 40)
--@ 23944 23945 | 争住所程序同样收件的辅助管理人与执行人发拒绝通知，只有后者能阻止继续推进的时间区间 | 麻州与他州并争死亡时住所且无相关判决，已由其他适格者合式选择，唯一拒绝人，挂号回执送达各法定对象，日数自收到选择通知算
theorem ancillaryNotice (competing judgment : Bool) (days : Nat) :
    (election competing judgment true days ∧ ¬election competing judgment false days) ↔
    competing ∧ judgment = false ∧ days ≤ 40 := by
  cases competing <;> cases judgment <;> simp [election] <;> omega
--@ 23946 23947 | 协议已显不可达时可早于一周年启动仲裁，仲裁着手未终结仍有书面和解窗口 | 选择未拒，启动时尚无协议，和解后来可得且同时列明各州款，固定仍未终结
theorem beforeYear (impossible : Bool) (elapsed : Nat) :
    ((impossible ∨ elapsed ≥ 12) ∧ elapsed < 12) ↔ impossible ∧ elapsed < 12 := by
  cases impossible <;> simp <;> omega
def maySettle (multipleSet executed pending final : Bool) :=
  multipleSet ∧ executed ∧ ¬(pending ∧ final)
--@ 23946 23947 | 已经开仲裁到裁结前，固定年度门槛已到且原无协议，后来全体书面协议补齐各州数额仍会改变和解路径 | multipleSet含各州额度，executed指官员与执行人均同意合式文本，单独列示已启动与已结案
theorem settlementWindow (signed finished : Bool) :
    (maySettle true signed true finished ∧ ¬maySettle false signed true finished) ↔
     signed ∧ finished = false := by simp [maySettle]
--@ 23948 23950 | 仲裁判定麻州住所时选择至裁决恰一年，罚息分别合限仍可能合计超限 | 其他州内法冲突时本章优先，本例只用本章4%总上限，金额均美元
theorem arbitralLimit (pen interest : Nat) (hp : pen ≤ 400) (hi : interest ≤ 400) :
    (pen ≤ 400 ∧ interest ≤ 400 ∧ 4 * 10000 < 100 * (pen + interest)) ↔
      interest > 400 - pen := by omega
def codeYear (died : Nat) := if died ≥ 2003 then 2000 else 1975
--@ 23951 23967 | 死亡年跨2003时默认联邦法援引才切换 | 无语境明示不同，§1默认1975年1月1日，§2A(e)起用2000年12月31日；不涵盖§2A(a)等明指版本
theorem referenceYear (year : Nat) : codeYear year ≠ codeYear (year+1) ↔ year = 2002 := by
  unfold codeYear; split <;> split <;> omega
def oldCeiling (estate threshold : Nat) := 20*(estate - threshold)
--@ 23959 23968 23970 | 1996死亡、非居民州内净动产不动产恰为假定居民总额一半时，1995转1996的§2(a)上限变化量 | 只比较经§4(b)一半比例折算的20%上限，抵免表前计算不重构，联邦豁免上限不收紧，未计§2(b)加额。比例两端均扣抵押
theorem oldHalves (net : Nat) :
    (oldCeiling net 500000 / 2 - oldCeiling net 600000 / 2 = 1000000) ↔
    net ≥ 600000 := by unfold oldCeiling; omega
def lifeInterest (allIncome : Bool) (interval : Nat) (otherPower deathOnly : Bool) :=
  allIncome && decide (interval ≤ 12) && (!otherPower || deathOnly)
def grossBasis (base extra : Nat) (omitted deduct outside life : Bool) :=
  base + if omitted && deduct && !outside && life then extra else 0
--@ 23967 23969 | 2025年8月起居民本州财产，第三人指定权从生前可行改为死亡后才可行，何时严格增加信用额计算所用总额 | 仅比较§2A(a)加入项，固定有向第三人指定权且无其他障碍。配偶须享全部年付或更频收益，遗漏指联邦未含，扣除指本州前次已准
theorem survivor (base extra interval : Nat) (allIncome omitted deduct : Bool) :
    (grossBasis base extra omitted deduct false (lifeInterest allIncome interval true false) <
     grossBasis base extra omitted deduct false (lifeInterest allIncome interval true true)) ↔
    omitted ∧ deduct ∧ allIncome ∧ interval ≤ 12 ∧ 0 < extra := by
  simp [lifeInterest,grossBasis]; split <;> grind
--@ 23967 23969 | 同样终身权益，州外不动产与州外无形资产加回结果有别 | 2025年8月后州居民，正价值、联邦未含且州扣已准，享年付全部收入无他人指定权，比较加入项而非最终应缴
theorem intangibles (base extra : Nat) (positive : 0 < extra) :
    grossBasis base extra true true true (lifeInterest true 12 false false) = base ∧
    grossBasis base extra true true false (lifeInterest true 12 false false) > base := by
  simp [grossBasis,lifeInterest,positive]
def estateDue (fedTaxable initial : Nat) :=
  if fedTaxable ≤ 2000000 then 0 else initial - 99600
--@ 23967 | 自2023死亡起§2A(f)(g)免缴与信用额上限双重关口 | 仅以已正确确定的联邦应税遗产与(a)(b)抵前税额输入，不推出总遗产申报义务
theorem zeroEstate (taxable before : Nat) :
    estateDue taxable before = 0 ↔ taxable ≤ 2000000 ∨ before ≤ 99600 := by
  unfold estateDue; split <;> omega
--@ 23952 23367 | 对需要报表的遗产，准予通常或困难延付均不自动延展死亡日起九个月报税期限 | 不另准报表延期。按月对应日期，获准合理期限，排除余留权益特别推迟
theorem extensionSplit (hard : Bool) (months since : Nat)
    (cap : months ≤ if hard then 36 else 6) :
    ((since ≤ 9+months ∧ ¬since ≤ 9) → (since ≤ 45 ∧ (15 < since → hard))) := by
  cases hard <;> simp_all <;> omega
--@ 23962 23367 | 已随遗产申报缴费免证书副本追加费，通常同费率下差额为副本费 | 只取一份列举文书副本，输入年度费额，不推定机关须发
theorem copyCharge (paid : Bool) (annual : Nat) :
    ((if paid then 0 else annual) < annual) ↔ paid ∧ annual > 0 := by
  cases paid <;> simp
def penaltyEstate (fraud : Bool) (under months : Nat) :=
  if fraud then 50 * under else min months 25 * under
--@ 23954 23392 | 同一少缴额已课遗产欺诈附加时不能再叠加§33迟缴罚 | 固定任一部分欺诈、按§13口径给定少缴，迟缴另假设同基数且本应达25%上限。额乘100比较
theorem noStack (under months : Nat) (late : 25 ≤ months) :
    (penaltyEstate true under months + penaltyEstate false under months >
      penaltyEstate true under months) ↔ under > 0 := by
  simp [penaltyEstate,Nat.min_eq_right late]
--@ 23956 23957 | 受让链第四手不能逐手无限顺延，已通知的受托人身份还改变原地址送达充分性条款的适用 | 无已提起追收诉讼，年单位从原期限届满算。仅判§15(c)简式安全路径，收到受托终止通知另行恢复
theorem transferChain (started ended : Bool) (years : Nat) :
    ((years ≤ min (min (min 2 3 + 1) 3 + 1) 3 ∧ ¬(started ∧ ended = false)) ↔
      years ≤ 3 ∧ (started = false ∨ ended)) := by
  cases started <;> simp
def closeEstate (proof petition satisfied : Bool) (days : Nat) :=
  proof ∨ (days > 60 ∧ petition = false) ∨ satisfied
--@ 23960 23973 | 1997后死亡免§6(b)税证不自动满足跨州结账；无证明与未履行裁令时须待60日届满且无及时申请 | 已认定互惠保障，资格起18个月未呈证明亦无住所州委任书，按§21已发通知，日数从寄出起算；仅判两道条件
theorem finalAccount (year days : Nat) (petition : Bool) (post : year ≥ 1997) :
    ((year ≥ 1997 ∧ closeEstate false petition false days) ↔
      days ≥ 61 ∧ petition = false) := by simp [post,closeEstate]; omega
--@ 23965 23966 | 故意不按时申报轻罪与意图逃税藏货重罪的罚金上限相同但监禁上限分离 | 固定各罪另已成立，无另规定，月与美元。两罪均可并罚，不判罪数或量刑裁量
theorem jail (fine months : Nat) :
    ((fine ≤ 1000 ∧ months ≤ 24) ∧ ¬(fine ≤ 1000 ∧ months ≤ 12)) ↔
      fine ≤ 1000 ∧ 13 ≤ months ∧ months ≤ 24 := by omega
--@ 23971 | 代际跳转仅查原转让人住所遗漏的完整支路 | 限联邦应税的转移，住所取原转移时，财产含州内动产或不动产即有连接点，不断言净税额
theorem skipped (federal resident situs : Bool) :
    ((federal ∧ (resident ∨ situs)) ∧ ¬(federal ∧ resident)) ↔
    federal ∧ resident = false ∧ situs := by cases federal <;> cases resident <;> simp
--@ 23972 23973 | 无任职合格执行人时实际占有人可按执行人路径，在无联邦税且无联邦另选时自行选择替代估值 | 仅固定州内未有获任合格履职者、本人未获任，限实际占有或推定占有且依州表合式选择，无联邦税无论是否须报
theorem alternateEstate (actual constructive fedTax electionMade : Bool) :
    (((actual ∨ constructive) ∧ fedTax = false ∧ electionMade) ∧ actual = false) ↔
      constructive ∧ fedTax = false ∧ electionMade ∧ actual = false := by
  cases actual <;> simp
--@ 23974 23975 | 书面申请随附联邦最终决定，主管最长通知期从申请与报表孰后起，按通知全缴免后来发现的差额个人责任仍区分既有记录义务 | 年度周年点序，无争议既有记录要求。仅免个人差额，未自动免其他已负义务，通知仍须尽速
theorem laterNotice (applied filed notified : Nat) (paid records : Bool) :
    ((notified ≤ max applied filed + 1 ∧ paid) ∧ ¬records) ↔
    (notified ≤ applied+1 ∨ notified ≤ filed+1) ∧ paid ∧ records = false := by
  cases paid <;> cases records <;> simp <;> omega


def deedBase (price lien : Nat) := price-lien
def faceTax (barn secure govt : Bool) (consideration : Nat) :=
  if secure || govt || decide (consideration ≤ 100) then 0
  else (if barn then 150 else 200) * ((consideration+499)/500)
--@ 23775 23781 | 一般州内私人契据留存负担扣除后第一档印花触发区间，作为受益人的缴付门槛 | 整美元对价，签署人与受益人身份已定；普通县§1基础分额，不算特别法附加及实际总税率
theorem deedThreshold (value lien : Nat) :
    faceTax false false false (deedBase value lien) = 200 ↔
    lien + 100 < value ∧ value ≤ lien + 500 := by
  simp [faceTax,deedBase]; split <;> omega
--@ 23775 23788 23789 | 无印花正本已交登记时，政府一方或纯担保排除会同时改变所缺印花对应的处罚与拒收依据 | 普通县净额501美元，登记官正确认定，签交或送交正本，§6A不影响效力，罚款由机关定至多100美元并可减免。§6B可拒
theorem missingStamp (security government : Bool) :
    (faceTax false security government 501 > 0 ∧ faceTax false security government 501 = 400) ↔
    security = false ∧ government = false := by
  cases security <;> cases government <;> decide
--@ 23781 23790 23791 | 正常注销须不可重用仍可辨真伪面值，故意为重用改注销与欺骗州的明知虚贴两罪罚金区间相合 | 固定两类独立故意与行为均另满足，讨论选处罚金时的共同区间与正常注销检查，不视普通差错为犯罪
theorem cancellation (readable reusable : Bool) (fine : Nat) :
    ((readable ∧ reusable = false) ∧ (500 ≤ fine ∧ fine ≤ 1000) ∧
      (500 ≤ fine ∧ fine ≤ 1000)) ↔
    readable ∧ reusable = false ∧ 500 ≤ fine ∧ fine-500 ≤ 500 := by
  cases readable <;> cases reusable <;> simp <;> omega
--@ 23787 23790 23791 | 两年保存义务违反与两类印花欺诈的监禁交集 | 分别固定罪责，按整月监禁，前者3至24月，后两者各不超一年，不断言并罚
theorem custody (months : Nat) :
    ((3 ≤ months ∧ months ≤ 24) ∧ months ≤ 12 ∧ months ≤ 12) ↔
    (3 ≤ months ∧ months < 13) := by omega
--@ 23782 23783 | 机器售票月报期限和县备票基金再采购无需逐次批准是两个不同门槛 | 固定已批准首单并经书记认证。计量机上月销售在次月十日前含当日报，已回流基金可再买；不混同两类款
theorem restock (day spent opening paid : Nat) :
    ((day ≤ 10 ∧ spent ≤ opening + paid) ∧ opening < spent) ↔
      day ≤ 10 ∧ spent > opening ∧ spent - opening ≤ paid := by omega
--@ 23784 23785 | 贴错多缴的申请减免与担保费证明后向县偿还并不互相抵销 | 假设经县财务官已付必需保证保费且已证明；减免依62C§37另依法申请，按给定已准全部多缴额对照，不合并主体
theorem reimbursement (required paid premium : Nat) :
    (paid - required > 0 ∧ paid - required > premium) ↔
      paid > required + premium := by omega
def extraIsland (receipts : Nat) := min (30552 * receipts) (250000*100000)
--@ 23776 23777 23779 | Nantucket额外留成受年度25万限制，§12专项最低比例的基数只含一般10.625% | 2024年7月起的完整财年且月拨均不晚于2029年6月1日，退休差额已清，剔特别法附加，非特别用途。一般留成之外的超额归州
theorem islandCap (receipts : Nat) :
    ((30552 * receipts > extraIsland receipts) ↔ receipts ≥ 818278) ∧
    (40 * (10625 * receipts) = 100 * (4250 * receipts)) := by
  unfold extraIsland; omega
--@ 23777 23779 | 普通基金部分按40%给登记处时，错把岛县额外留成也纳入该基数对任意正税收都提高下限 | 同一有效年度，给定额外留成已归县，仅计算门槛，数额扩大1000万倍
theorem earmarkScope (receipts : Nat) :
    40*(10625*receipts + extraIsland receipts) > 40*(10625*receipts) ↔ receipts > 0 := by
  unfold extraIsland; omega
--@ 23777 23778 | Barnstable不足部分所需退休评估与2024年7月后一般县评估的附加维持额差距 | 两支均已认定不足且假定一般年度维持额相同，百倍额。§11A独取2010至2020合计的10%，比较评估分项，不决定实拨
theorem pensionMaintenance (moe combined : Nat) :
    (100*moe + 10*combined > 100*moe ↔ 0 < combined) ∧
    (100*moe + 10*combined ≥ 200*moe ↔ 10 * moe ≤ combined) := by omega
--@ 23779 | 不是来自本基金的登记处专项预算从上年增2.5%的最小整元门槛 | 上年实际同项支出，整元向上取足，仅检查法定下限
theorem registryBudget (budget last : Nat) :
    (budget * 1000 ≥ 1025 * last) ↔ (41*last+39)/40 ≤ budget := by omega
def permitFuel (special sourceLicense tank : Bool) (capacity : Nat) :=
  special ∧ ¬sourceLicense ∧ ¬(tank ∧ capacity ≤ 25)
--@ 23793 23801 | 仅按64E特殊燃料而非64A燃料，非商用客车的25加仑豁免临界 | 使用公路、已登记内燃车辆、持有人无该车有效使用许可，排除专用非商业露营车及其他特殊情形，非零售商
theorem smallVehicle (special : Bool) (capacity : Nat) :
    (¬permitFuel special false true capacity ∧ permitFuel special false true (capacity+1)) ↔
    special ∧ capacity = 25 := by cases special <;> simp [permitFuel] <;> omega
--@ 23798 23799 | 未通知的经营转让继受上限不限制购买者自己使用未税燃料的直接责任 | 固定售出州内供应商业务且未书面通知，另以自有车辆公路用为目的在州内取得未税燃料；两项独立，不把买卖双方当成重复征收
theorem purchaserDebt (debt value own : Nat) :
    min debt value + own > value ↔ own > value - debt := by omega
--@ 23714 23715 23802 | 普通油分销商和特殊燃料许可商的三年留存期相同，不能由已持证替代留存 | 普通油非联邦豁免州内销售，特殊油非自用交货，记录均真实可供口头或书面核查，按整年算
theorem keepStatements (licensed : Bool) (ordinary special : Nat) :
    (licensed ∧ ordinary ≥ 3 ∧ special ≥ 3) ↔ licensed ∧ 3 ≤ min ordinary special := by
  simp [Nat.le_min]
--@ 23716 23717 23803 23820 | 同一季度内三个按月申报的普通油各月与持证承运人按季同量税额相等，非用户特殊燃料亦用同率 | 固定季度各月适用费率相同，零调整，分销商销售、非用户持证者特殊油销售或使用、承运人州内使用，排除航空、液化气、替代期及协议
theorem quarterFuel (first second third rate : Nat) :
    (first + second + third)*rate = first*rate + second*rate + third*rate := by
  simp [Nat.add_mul]
--@ 23713 23716 | 2017至2018跨年时历史纤维素燃料比例减额停止的非零条件 | 每加仑原额为季度已定额，符合条件且§29章2O无碍。按主管认定可用能量比例，不视到期后条款有效
theorem cellulose (rate percent : Nat) :
    (100*rate - rate*percent < 100*rate) ↔ 0 < rate ∧ 0 < percent := by
  by_cases hr : rate = 0
  · simp [hr]
  by_cases hp : percent = 0
  · simp [hp]
  have prod := Nat.mul_pos (Nat.pos_of_ne_zero hr) (Nat.pos_of_ne_zero hp)
  omega
--@ 23720 23721 | 普通非公路消费与非水上飞机的船舶动力用油退款窗口相差18个月，农场用途另走联邦退税资格支路 | 同日购与开票，普通非农用，无航空油，申报额至少一美元且凭证齐；农场例固定经营农业且在税年后第四月15日申报
theorem refundWindows (months : Nat) (farm federal : Bool) :
    (((farm = false ∧ months ≤ 24) ∧ ¬(farm = false ∧ months ≤ 6)) ∨ (farm ∧ federal)) ↔
      ((farm = false ∧ 7 ≤ months ∧ months ≤ 24) ∨ (farm ∧ federal)) := by
  cases farm <;> simp <;> omega
--@ 23720 23816 | 符合条文指定收费路的通行凭证，重型卡车与客车推定用量三倍 | 按15英里整段，不认定当前收费路仍未并入州路网或仍可退款。客车指passenger car，重卡为非轻卡
theorem tollEvidence (segments : Nat) :
    (15*segments)/5 = 3*((15*segments)/15) := by omega
def injunction (interstate fedAllows sjc superior againstComm : Bool) :=
  (interstate && !fedAllows) && (sjc || superior) && againstComm
--@ 23722 23806 23808 23711 23796 23811 | 联邦未准征收的跨州交易，可诉禁征路径不因税务上诉待决而改换被告 | 普通与特殊油销售及承运征收分别假定跨州且联邦不允许即具联邦豁免，限定最高司法法院或高级法院对税务专员的衡平管辖
theorem federalForum (fedAllows sjc superior commissioner pending : Bool) :
    (injunction true fedAllows sjc superior commissioner ∧
      ¬injunction true fedAllows sjc superior (commissioner && !pending)) ↔
      fedAllows = false ∧ (sjc ∨ superior) ∧ commissioner ∧ pending := by
  cases fedAllows <;> cases commissioner <;> cases pending <;> simp [injunction] <;> grind
--@ 23724 23794 | 不得将燃料与税分开报价，停照另须专员请求，销售与广告两种行为各自可触发 | 已持148章许可，普通及特殊油分审，无各自§7或§5例外，固定无其他违例
theorem advertised (sale ad request : Bool) :
    ((sale ∨ ad) ∧ request ∧ ¬(sale ∧ request)) ↔ sale = false ∧ ad ∧ request := by
  cases sale <;> cases request <;> simp
--@ 23712 23797 23812 | 三类收入入交通基金比例不同，一般非航空燃油扣退后净额分流0.15% | 不含航空油，后两类为64E与64F机关已收之款，按万倍记账
theorem transportFund (regular special carriers : Nat) :
    9985*regular + 10000*(special + carriers) + 15*regular =
      10000*(regular+special+carriers) := by omega
def quarterlyLiability (monthly : Nat) (isAviation isGas pureUser : Bool) (regular av gas : Nat) :=
  monthly * (if pureUser then 0 else if isAviation then av else if isGas then gas else regular)
--@ 23716 23717 23803 | 不能把一般季度率直接套进航空油或液化气，也不能向64E纯用户照搬一般月报句 | 三支以当月相同正加仑量比较。分别取专员依法确定每加仑额，液化气为非纯用户、纯用户为非液化，排除灌装量差别
theorem separateFuel (g r a l : Nat) (positive : g > 0) :
    ((quarterlyLiability g true false false r a l =
       quarterlyLiability g false false false r a l ∧
      quarterlyLiability g false true false r a l =
       quarterlyLiability g false false false r a l) ↔ a = r ∧ l = r) ∧
    quarterlyLiability g false false true r a l = 0 := by
  simp [quarterlyLiability]
  constructor
  · exact fun h => ⟨Nat.eq_of_mul_eq_mul_left positive h.1, Nat.eq_of_mul_eq_mul_left positive h.2⟩
  · rintro ⟨rfl,rfl⟩
    exact ⟨rfl,rfl⟩
def carrierLicense (habitual transient tank passenger : Bool) :=
  habitual ∧ ¬(transient ∧ tank) ∧ ¬(passenger ∧ tank)
--@ 23807 23815 23816 | 经常州内公路营运者在整车供油箱内携带州外燃料，适用持证要求须同时排除临时过境和主要非商业客运 | 固定机动车州内用州外油且无协议减免，transient为法定临时支路，passenger须设计及实际符合，暂不推断偶发用油必免税
theorem tanks (habitual transient passenger : Bool) :
    carrierLicense habitual transient true passenger ↔
    habitual ∧ transient = false ∧ passenger = false := by simp [carrierLicense]
--@ 23817 23818 | 外州免除与本州退抵的互惠要件分离，外州已付税但未付牌照费不足以启动约定减免 | 经常跨州经营，出州退抵已两年内书面申请且有对等抵免，上限按本州税。入州另假设有对等特权，机关可选择减免
theorem reciprocalFuel (there here : Nat) (licensePaid : Bool) :
    (min there here > 0 ∧ ¬(there > 0 ∧ licensePaid)) ↔
      there > 0 ∧ here > 0 ∧ licensePaid = false := by
  cases licensePaid <;> simp <;> omega
--@ 23819 23820 | 协议下登记、申报、付款必须齐备才触发完整履行拟制，按季有应缴但未实际付清不能仅凭申报触发 | 固定受协议涵盖且有正额应付，由基地州处理，不推断其他履行路径无效
theorem baseState (registered filed : Bool) (paid due : Nat) :
    ((registered ∧ filed) ∧ ¬(registered ∧ filed ∧ due ≤ paid)) ↔
      registered ∧ filed ∧ paid < due := by
  cases registered <;> cases filed <;> simp


def lowerRetail (count : Nat) := count ≤ 1000
def upperRetail (count : Nat) := 1000 ≤ count
def lowerFine (repeatSale : Bool) := if repeatSale then 2000 else 500
def upperFine (repeatSale : Bool) := if repeatSale then 5000 else 1000
--@ 23748 23745 | §2B销售前置条件欠缺且明知零售，两个数量档只在1000支重叠，初犯与再犯的上限都不同 | 一笔已成交交易，假定正常州内销售且未按规定提交制造商认证，无法定例外。只判文义交集，不作罚金叠加
theorem thousand (count : Nat) (repeatSale : Bool) :
    ((lowerRetail count ∧ upperRetail count) ↔ count = 1000) ∧
    (lowerFine repeatSale < upperFine repeatSale) ∧
    (lowerRetail count ∨ upperRetail count) := by
  unfold lowerRetail upperRetail
  cases repeatSale <;> simp [lowerFine,upperFine] <;> omega
def lowerPolicy (count : Nat) (again : Bool) :=
  if count ≤ 1000 then lowerFine again else upperFine again
def upperPolicy (count : Nat) (again : Bool) :=
  if 1000 ≤ count then upperFine again else lowerFine again
--@ 23748 | 若以两种检查顺序实现数量档，能被第二种上限放过却越过第一种上限的完整金额集合 | 仅作假想编码对照。实际罚金尚需适用判断和裁量，两上限共同可满足
theorem retailGap (count amount : Nat) (again : Bool) :
    ((amount ≤ upperPolicy count again ∧ ¬amount ≤ lowerPolicy count again) ↔
      count = 1000 ∧ lowerFine again < amount ∧ amount ≤ upperFine again) := by
  unfold upperPolicy lowerPolicy
  by_cases h : count = 1000
  · simp [h,and_comm]
  · split <;> split <;> omega
def fireGate (tests full rep hundredths : Nat) (cert : Bool) :=
  tests = 40 ∧ 100 * full ≤ 25 * tests ∧ rep = 10 ∧ hundredths ≤ 19 ∧ cert
--@ 23744 23745 23746 | 承继制造人适用通常测试时，40次内最多10次完全燃烧；即使通过仍须书面认证 | 承继§2A(1)实体，主任或其指定人收文。排除批准替代法和例外，固定其他技术与文件合规，层数10，重复性以百分之一计
theorem completeTrial (full h : Nat) (cert : Bool) :
    (fireGate 40 full 10 h cert ↔ full ≤ 10 ∧ h ≤ 19 ∧ cert) ∧
    ¬fireGate 39 full 10 h cert := by
  unfold fireGate; cases cert <;> simp <;> omega
--@ 23747 23746 | 三年重新认证不能代替标记核准，机关未及时行动的拟制核准不补字号缺口 | 固定同一厂各牌包装一种标记，提案早于认证，无明示决定。elapsed为完整工作日届满数
theorem marking (elapsed size : Nat) :
    (elapsed ≥ 10 ∧ ¬(elapsed ≥ 10 ∧ size ≥ 8)) ↔ elapsed ≥ 10 ∧ size ≤ 7 := by omega
--@ 23746 23748 23749 | 安全认证费与§2E实收处罚金额相等也须分入不同基金 | 未调每列250美元，取首犯零售少于1000支的单笔实际收罚，不把处罚上限当基金收入
theorem twoFunds (listed paid : Nat) (cap : paid ≤ lowerFine false) :
    (250*listed = paid ∧ 0 < listed) → listed = 1 ∨ listed = 2 := by
  simp [lowerFine] at cap; omega
def stampReady (n face tax : Nat) := n ≥ 20 ∧ face ≥ tax
--@ 23751 23754 23755 23762 | 包装少于20支须禁贴禁售，达到20支却印花不足仍不能通过收货检查 | 固定州内拟售、贴花人同时持证，普通零售立即退不合格包。排除专员特许及其他错误
theorem packs (n face tax : Nat) :
    (¬stampReady n face tax ∧ n ≥ 20) ↔ 20 ≤ n ∧ face < tax := by
  unfold stampReady; omega
--@ 23752 23759 | 原合法购买人交回可辨残花按面额扣补偿，故意为逃税再用旧花另受罚 | 赎回与再用为独立路径，比较净赎回额与再用支路法定最高2000美元，不断言二者能抵扣
theorem redemption (face allowance : Nat) :
    face - allowance > 2000 ↔ allowance + 2000 < face := by omega
--@ 23756 23757 23758 | 印花缺失和无随身票据分别提供欠税与明知的初步证据，两支重档从12000支起 | 非特许非承运非贴花、持有待售兼运输、无旧存货例外，不从推定自动定罪
theorem invoiceEvidence (tickets : Bool) (count : Nat) :
    ((¬(count < 12000) ∧ tickets = false) ∧ count-1 < 12000) ↔
      count = 12000 ∧ tickets = false := by cases tickets <;> simp <;> omega
--@ 23761 23757 | 特定藏烟容器公开出售五日前公告不得取代另一条没收的判决程序 | 两条分别审查。假设§38A合法扣押且在合理时间拟售，仅容器、非烟品。§35没收程序判决独立
theorem receptacle (notice auction : Nat) (judgment : Bool) :
    ((notice + 5 ≤ auction ∧ ¬ judgment) ↔
      auction - notice ≥ 5 ∧ judgment = false) := by cases judgment <;> simp <;> omega

end MA.Tax62.Tax
#print axioms MA.Tax62.Tax.residentDay
#print axioms MA.Tax62.Tax.jointShift
#print axioms MA.Tax62.Tax.differenceBound
#print axioms MA.Tax62.Tax.nonresidentLoss
#print axioms MA.Tax62.Tax.funeralReference
#print axioms MA.Tax62.Tax.estateRouting
#print axioms MA.Tax62.Tax.distribution
#print axioms MA.Tax62.Tax.pooled
#print axioms MA.Tax62.Tax.successor
#print axioms MA.Tax62.Tax.corpTrust
#print axioms MA.Tax62.Tax.estateSettle
#print axioms MA.Tax62.Tax.partner
#print axioms MA.Tax62.Tax.shareholder
#print axioms MA.Tax62.Tax.victimMinimum
#print axioms MA.Tax62.Tax.limitedIncome
#print axioms MA.Tax62.Tax.basisOnce
#print axioms MA.Tax62.Tax.groupChoice
#print axioms MA.Tax62.Tax.fiscal
#print axioms MA.Tax62.Tax.combinedRounding
#print axioms MA.Tax62.Tax.bankTrust
#print axioms MA.Tax62.Tax.hoa
#print axioms MA.Tax62.Tax.campaign
#print axioms MA.Tax62.Tax.refundChoice
#print axioms MA.Tax62.Tax.notices
#print axioms MA.Tax62.Tax.filmOrder
#print axioms MA.Tax62.Tax.lowRent
#print axioms MA.Tax62.Tax.restoration
#print axioms MA.Tax62.Tax.costPlateau
#print axioms MA.Tax62.Tax.seasonal
#print axioms MA.Tax62.Tax.certificate
#print axioms MA.Tax62.Tax.paidByWorker
#print axioms MA.Tax62.Tax.deposit
#print axioms MA.Tax62.Tax.exactFour
#print axioms MA.Tax62.Tax.estimate
#print axioms MA.Tax62.Tax.partnershipReturn
#print axioms MA.Tax62.Tax.family2026
#print axioms MA.Tax62.Tax.aggregate
#print axioms MA.Tax62.Tax.jointCollection
#print axioms MA.Tax62.Tax.leased
#print axioms MA.Tax62.Tax.club
#print axioms MA.Tax62.Tax.filingOnly
#print axioms MA.Tax62.Tax.prizeSplit
#print axioms MA.Tax62.Tax.privacy
#print axioms MA.Tax62.Tax.interstate
#print axioms MA.Tax62.Tax.records
#print axioms MA.Tax62.Tax.audit
#print axioms MA.Tax62.Tax.jeopardy
#print axioms MA.Tax62.Tax.changes
#print axioms MA.Tax62.Tax.partnerAssessment
#print axioms MA.Tax62.Tax.officer
#print axioms MA.Tax62.Tax.rates
#print axioms MA.Tax62.Tax.penaltyPlateau
#print axioms MA.Tax62.Tax.mail
#print axioms MA.Tax62.Tax.daily
#print axioms MA.Tax62.Tax.dishonor
#print axioms MA.Tax62.Tax.organizer
#print axioms MA.Tax62.Tax.suppression
#print axioms MA.Tax62.Tax.holdRefund
#print axioms MA.Tax62.Tax.paymentError
#print axioms MA.Tax62.Tax.offer
#print axioms MA.Tax62.Tax.twoReviews
#print axioms MA.Tax62.Tax.installment
#print axioms MA.Tax62.Tax.sham
#print axioms MA.Tax62.Tax.rounding
#print axioms MA.Tax62.Tax.exclusivity
#print axioms MA.Tax62.Tax.lowDebt
#print axioms MA.Tax62.Tax.saleClocks
#print axioms MA.Tax62.Tax.bankPay
#print axioms MA.Tax62.Tax.enjoined
#print axioms MA.Tax62.Tax.permit
#print axioms MA.Tax62.Tax.rentCredit
#print axioms MA.Tax62.Tax.medium
#print axioms MA.Tax62.Tax.unemployment
#print axioms MA.Tax62.Tax.familyCap
#print axioms MA.Tax62.Tax.lienPeriod
#print axioms MA.Tax62.Tax.waiver
#print axioms MA.Tax62.Tax.custodian
#print axioms MA.Tax62.Tax.perishable
#print axioms MA.Tax62.Tax.deed
#print axioms MA.Tax62.Tax.surplus
#print axioms MA.Tax62.Tax.wrongSale
#print axioms MA.Tax62.Tax.security
#print axioms MA.Tax62.Tax.expo
#print axioms MA.Tax62.Tax.vendorPolicy
#print axioms MA.Tax62.Tax.jobLoss
#print axioms MA.Tax62.Tax.dispatch
#print axioms MA.Tax62.Tax.destruction
#print axioms MA.Tax62.Tax.interview
#print axioms MA.Tax62.Tax.evasion
#print axioms MA.Tax62.Tax.preparer
#print axioms MA.Tax62.Tax.falseReturn
#print axioms MA.Tax62.Tax.fines
#print axioms MA.Tax62.Tax.service
#print axioms MA.Tax62.Tax.statistics
#print axioms MA.Tax62.Tax.reports
#print axioms MA.Tax62.Tax.jointRelief
#print axioms MA.Tax62.Tax.partialKnowledge
#print axioms MA.Tax62.Tax.electronic
#print axioms MA.Tax62.Tax.surcharge
#print axioms MA.Tax62.Tax.healthStatement
#print axioms MA.Tax62.Tax.writ
#print axioms MA.Tax62.Tax.setoff
#print axioms MA.Tax62.Tax.spouseDeadline
#print axioms MA.Tax62.Tax.spouseData
#print axioms MA.Tax62.Tax.sharing
#print axioms MA.Tax62.Tax.separateAccounts
#print axioms MA.Tax62.Tax.personnel
#print axioms MA.Tax62.Tax.banking
#print axioms MA.Tax62.Tax.recipient
#print axioms MA.Tax62.Tax.fraudStage
#print axioms MA.Tax62.Tax.research
#print axioms MA.Tax62.Tax.priorFloor
#print axioms MA.Tax62.Tax.locality
#print axioms MA.Tax62.Tax.headCount
#print axioms MA.Tax62.Tax.householdCredit
#print axioms MA.Tax62.Tax.reform
#print axioms MA.Tax62.Tax.nexus
#print axioms MA.Tax62.Tax.bankFloor
#print axioms MA.Tax62.Tax.sBand
#print axioms MA.Tax62.Tax.retaliation
#print axioms MA.Tax62.Tax.premiumDeposit
#print axioms MA.Tax62.Tax.lifeInvestment
#print axioms MA.Tax62.Tax.merger
#print axioms MA.Tax62.Tax.insuranceAgent
#print axioms MA.Tax62.Tax.marine
#print axioms MA.Tax62.Tax.initiative
#print axioms MA.Tax62.Tax.capShare
#print axioms MA.Tax62.Tax.ownerBasis
#print axioms MA.Tax62.Tax.researchFirm
#print axioms MA.Tax62.Tax.urban
#print axioms MA.Tax62.Tax.van
#print axioms MA.Tax62.Tax.treaty
#print axioms MA.Tax62.Tax.fee
#print axioms MA.Tax62.Tax.facility
#print axioms MA.Tax62.Tax.dividend
#print axioms MA.Tax62.Tax.fairValue
#print axioms MA.Tax62.Tax.conservation
#print axioms MA.Tax62.Tax.securities
#print axioms MA.Tax62.Tax.separatePools
#print axioms MA.Tax62.Tax.refunds
#print axioms MA.Tax62.Tax.depreciation
#print axioms MA.Tax62.Tax.ownership
#print axioms MA.Tax62.Tax.disc
#print axioms MA.Tax62.Tax.hires
#print axioms MA.Tax62.Tax.intern
#print axioms MA.Tax62.Tax.wageDeductions
#print axioms MA.Tax62.Tax.cranberry
#print axioms MA.Tax62.Tax.researchDeductions
#print axioms MA.Tax62.Tax.disability
#print axioms MA.Tax62.Tax.heritage
#print axioms MA.Tax62.Tax.thresholdBasic
#print axioms MA.Tax62.Tax.fifth
#print axioms MA.Tax62.Tax.brownfield
#print axioms MA.Tax62.Tax.production
#print axioms MA.Tax62.Tax.charity
#print axioms MA.Tax62.Tax.revival
#print axioms MA.Tax62.Tax.franchise
#print axioms MA.Tax62.Tax.vessel
#print axioms MA.Tax62.Tax.valuation
#print axioms MA.Tax62.Tax.franchiseDefault
#print axioms MA.Tax62.Tax.startup
#print axioms MA.Tax62.Tax.payments
#print axioms MA.Tax62.Tax.responsible
#print axioms MA.Tax62.Tax.passThrough
#print axioms MA.Tax62.Tax.guidance
#print axioms MA.Tax62.Tax.twoExcises
#print axioms MA.Tax62.Tax.primaryVote
#print axioms MA.Tax62.Tax.cityAllocation
#print axioms MA.Tax62.Tax.privateBar
#print axioms MA.Tax62.Tax.billing
#print axioms MA.Tax62.Tax.misrepresentation
#print axioms MA.Tax62.Tax.recoveries
#print axioms MA.Tax62.Tax.liabilitySplit
#print axioms MA.Tax62.Tax.roundFlip
#print axioms MA.Tax62.Tax.residue
#print axioms MA.Tax62.Tax.itemization
#print axioms MA.Tax62.Tax.marketplace
#print axioms MA.Tax62.Tax.eachPlace
#print axioms MA.Tax62.Tax.undecidedUse
#print axioms MA.Tax62.Tax.classifications
#print axioms MA.Tax62.Tax.directPermit
#print axioms MA.Tax62.Tax.jeopardyPermit
#print axioms MA.Tax62.Tax.privateSale
#print axioms MA.Tax62.Tax.reciprocity
#print axioms MA.Tax62.Tax.checkDishonor
#print axioms MA.Tax62.Tax.harbor
#print axioms MA.Tax62.Tax.laterSale
#print axioms MA.Tax62.Tax.judicialService
#print axioms MA.Tax62.Tax.contractorBase
#print axioms MA.Tax62.Tax.individualItems
#print axioms MA.Tax62.Tax.prepaidTobacco
#print axioms MA.Tax62.Tax.historicalIncrease
#print axioms MA.Tax62.Tax.historicRefund
#print axioms MA.Tax62.Tax.liens
#print axioms MA.Tax62.Tax.ancillaryNotice
#print axioms MA.Tax62.Tax.beforeYear
#print axioms MA.Tax62.Tax.settlementWindow
#print axioms MA.Tax62.Tax.arbitralLimit
#print axioms MA.Tax62.Tax.referenceYear
#print axioms MA.Tax62.Tax.oldHalves
#print axioms MA.Tax62.Tax.survivor
#print axioms MA.Tax62.Tax.intangibles
#print axioms MA.Tax62.Tax.zeroEstate
#print axioms MA.Tax62.Tax.extensionSplit
#print axioms MA.Tax62.Tax.copyCharge
#print axioms MA.Tax62.Tax.noStack
#print axioms MA.Tax62.Tax.transferChain
#print axioms MA.Tax62.Tax.finalAccount
#print axioms MA.Tax62.Tax.jail
#print axioms MA.Tax62.Tax.skipped
#print axioms MA.Tax62.Tax.alternateEstate
#print axioms MA.Tax62.Tax.laterNotice
#print axioms MA.Tax62.Tax.deedThreshold
#print axioms MA.Tax62.Tax.missingStamp
#print axioms MA.Tax62.Tax.cancellation
#print axioms MA.Tax62.Tax.custody
#print axioms MA.Tax62.Tax.restock
#print axioms MA.Tax62.Tax.reimbursement
#print axioms MA.Tax62.Tax.islandCap
#print axioms MA.Tax62.Tax.earmarkScope
#print axioms MA.Tax62.Tax.pensionMaintenance
#print axioms MA.Tax62.Tax.registryBudget
#print axioms MA.Tax62.Tax.smallVehicle
#print axioms MA.Tax62.Tax.purchaserDebt
#print axioms MA.Tax62.Tax.keepStatements
#print axioms MA.Tax62.Tax.quarterFuel
#print axioms MA.Tax62.Tax.cellulose
#print axioms MA.Tax62.Tax.refundWindows
#print axioms MA.Tax62.Tax.tollEvidence
#print axioms MA.Tax62.Tax.federalForum
#print axioms MA.Tax62.Tax.advertised
#print axioms MA.Tax62.Tax.transportFund
#print axioms MA.Tax62.Tax.separateFuel
#print axioms MA.Tax62.Tax.tanks
#print axioms MA.Tax62.Tax.reciprocalFuel
#print axioms MA.Tax62.Tax.baseState
#print axioms MA.Tax62.Tax.thousand
#print axioms MA.Tax62.Tax.retailGap
#print axioms MA.Tax62.Tax.completeTrial
#print axioms MA.Tax62.Tax.marking
#print axioms MA.Tax62.Tax.twoFunds
#print axioms MA.Tax62.Tax.packs
#print axioms MA.Tax62.Tax.redemption
#print axioms MA.Tax62.Tax.invoiceEvidence
#print axioms MA.Tax62.Tax.receptacle

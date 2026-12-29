import Std
namespace MA.Utility59.Utility
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section12T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section5E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section102A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section102B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section102C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section105A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section116B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section126A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section127A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section139A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section147A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section1I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section34B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section47E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section55A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section56E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section57B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section57C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section58F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69H1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69J1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69J1~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69K1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69L1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69O1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section69W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section70A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section72A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section75H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section76B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section76C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section76D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section84A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section85B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section92A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section92B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section92C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section94F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section94G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section99A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter165/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section21G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section22M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter166A/Section9


abbrev steamPower (safety ruleViolation considered : Bool) :=
  safety ∧ ruleViolation ∧ considered
abbrev notifyAG (breach : Bool) := breach=true
--@ 37580 37581 37582 | 蒸汽分配安全年度报告三月一日到期，违反本章须书面通知总检察长，不当然有规章罚款依据 | 未按期报告且该项属章内要求，罚款路径另查规章违反、严重程度和善意努力；保留市镇及消防监管
theorem steamSafety (rule circumstances : Bool) :
    (notifyAG true ∧ ¬steamPower true rule circumstances ↔ ¬rule ∨ ¬circumstances) ∧
    ¬steamPower false true true := by cases rule <;> simp [notifyAG,steamPower]

abbrev inScope (municipal landlord : Bool) := ¬municipal ∧ ¬landlord
abbrev lawfulStart (written proof111 : Bool) := written ∧ proof111
abbrev inspection (covered comply : Bool) := covered ∧ ¬comply
--@ 37584 37600 37615 37616 | 管道分销并销售的民营供水须先有系统适足书准并交111章证明，缺一进入监督合规缺口；已有环保权限不因州公用部门核准而消失 | 限1至11定义，房东仅供自己房客与市法人排出，不断言被排者无别的义务；固定111章对项目另适用
theorem waterEntry (municipal landlord approval : Bool) :
    (inspection (decide (inScope municipal landlord)) (decide (lawfulStart approval false)) ↔
      ¬municipal ∧ ¬landlord) ∧ ¬lawfulStart false true ∧ lawfulStart true true := by
  simp [inspection,inScope,lawfulStart]

abbrev meterError (actual recorded : Nat) :=
  102*actual < 100*recorded ∨ 100*recorded < 98*actual
abbrev refundTest (customer : Bool) (actual recorded : Nat) :=
  customer ∧ meterError actual recorded ∧ actual<recorded
--@ 37584 37585 | 百份真量，偏高或低两份均视为准。偏低超限可纠正但不触发客户所申请检表费退还，退费充要为读数至少103 | 适用章内民营公司，检验费先由申请者付；仅费返还，不计客户受损的差额返还
theorem meterTolerance (r : Nat) :
    (refundTest true 100 r ↔ 103≤r) ∧ (meterError 100 r ∧ ¬refundTest true 100 r ↔ r≤97) ∧
    ¬refundTest false 100 103 ∧ ¬meterError 100 98 ∧ ¬meterError 100 102 := by
  simp [refundTest,meterError];omega

abbrev meterFine (water labor parts : Nat) := max 1000 (3*(water+labor+parts))
abbrev aqueductRecovery (damage : Nat) := 3*damage
--@ 37586 37608 | 破坏水表选罚金时水值人工维修合计至333美元仍取一千，恶意损坏引水设施对公司三倍民事赔偿无此底线 | 比较各自构成已满足的整数损失，不合并处罚；另有前者监禁与后者向镇至百元没收
theorem waterDamage (w l p : Nat) :
    (meterFine w l p > aqueductRecovery (w+l+p) ↔ w+l+p≤333) ∧
    meterFine 320 10 4=1002 := by unfold meterFine aqueductRecovery;omega

abbrev arrearsEntry (debt addressChanged mailed : Bool) (hours : Nat) :=
  debt ∧ (addressChanged=true → mailed=true) ∧ 36≤hours
abbrev dwellingNotice (tenant listed : Bool) (day : Nat) := tenant=true → listed ∧ 15≤day ∧ day≤30
abbrev sickBar (ill health physician : Bool) := ill ∧ (health ∨ physician)
abbrev waterScreens (days : Nat) (health physician : Bool) :=
  arrearsEntry true false false (24*days) ∧ dwellingNotice true true days ∧ ¬sickBar true health physician
--@ 37587 37588 37591 | 住户不是登记户，欠费通知和逐户通知同日，列明停水日15至30日天然足36小时；重病住户有卫生机关或医生书证即挡下 | 私营供水，本户欠合法已用水费，营业日正午故意断供，日期经主管确定，内容齐，比较三道州法门，不推断符合220 CMR或实际可断
theorem tenantScreen (d : Nat) (health physician : Bool) :
    (waterScreens d health physician ↔ 15≤d ∧ d≤30 ∧ ¬health ∧ ¬physician) ∧
    ¬arrearsEntry true true false 720 ∧ ¬dwellingNotice true false 20 := by
  cases health <;> cases physician <;> simp [waterScreens,arrearsEntry,dwellingNotice,sickBar] <;> omega

abbrev enterHall (badge reasonable postNotice : Bool) := badge ∧ reasonable ∧ postNotice
--@ 37590 37591 37587 | 佩带雇主颁发照片证件的供水雇员可于合理时间进公用走廊送达，首送未满三十六小时仍不能据欠费条款进去关阀 | 限登记户与住户不同，关阀须另有合规送达并在营业时段，非任意进入住宅
theorem postingNotCutoff (h : Nat) (badge : Bool) :
    (enterHall badge true true ∧ ¬arrearsEntry true false false h ↔ badge ∧ h<36) ∧
    ¬enterHall true false true := by simp [enterHall,arrearsEntry]

abbrev ownerRefusal (ownerApplies priorBasis : Bool) := ownerApplies ∧ priorBasis
--@ 37587 37589 | 前任业主旧债不能作为拒绝新业主申请的依据；仅通知已满也不能将旧债转为新客户欠款路径 | 无承债、无新欠款，新业主已申请，未审担保或其他拒供事由
theorem successorDebt (hours : Nat) :
    ownerRefusal true true ∧ ¬ownerRefusal true false ∧ ¬arrearsEntry false false false hours ∧
    (arrearsEntry true false false hours ↔ 36≤hours) := by simp [ownerRefusal,arrearsEntry]

abbrev interim (agreement ruling : Bool) (elapsed : Nat) :=
  ¬agreement ∧ ¬ruling ∧ elapsed<15
abbrev restoreWater (afterCut : Bool) (required paid : Nat) := afterCut ∧ required≤paid
--@ 37591 | 未议定部分付款且预定停日未定额，续供等待裁定至多十五日；达成数额在停后收到仍须尽快复供 | elapsed从预定日，谓词为等待期内的上界，不将未按期裁定视作授权停供；固定双方同意或主管确定的部分
theorem tenantPayment (days required paid : Nat) :
    (interim false false days ↔ days≤14) ∧ ¬interim false true 0 ∧
    (restoreWater true required paid ∧ ¬restoreWater false required paid ↔ required≤paid) := by
  simp [interim,restoreWater];omega

abbrev plasticNotice (owner occupant inspector warning : Bool) := (owner ∨ occupant) ∧ inspector ∧ warning
--@ 37602 | 塑管连接先通知房主或占有人并抄检查员和警告；通知仅到占有人仍以通知后三十日为房主接地界 | 给定合格通知日，无其他届期规则，检查在期满，未完成罚五十至一百
theorem grounding (owner occupant : Bool) (d : Nat) :
    (plasticNotice owner occupant true true ∧ 30<d ↔ (owner ∨ occupant) ∧ 31≤d) ∧
    plasticNotice false true true true ∧ ¬plasticNotice true true false true ∧
    ¬plasticNotice true false true false := by simp [plasticNotice];omega

abbrev tariff (district municipal mwra valley : Bool) :=
  (district ∨ municipal) ∧ mwra ∧ ¬valley
abbrev dutyTariff (district schedule : Bool) := district=true → schedule=true
--@ 37613 37614 | 水区即使在康州河谷引水例外仍报费率表；该例外免本款递增阶梯约束，合格市镇即使非水区仍入计价条款 | 只比较两节主体，区内全用户基准价而高耗量递增，不推其他费率法
theorem districtPricing (zone valley : Bool) :
    (tariff true false zone valley ↔ zone ∧ ¬valley) ∧
    ¬tariff true false true true ∧ ¬dutyTariff true false ∧
    tariff false true true false ∧ dutyTariff false false := by simp [tariff,dutyTariff]

abbrev affiliated (majority substantial common unequal : Bool) :=
  majority ∨ substantial ∨ common ∨ unequal
abbrev missingContract (written copy allTerms : Bool) (days : Nat) :=
  10<days ∨ ¬(if written then copy=true else allTerms=true)
--@ 37617 37515 | 供水服务合同转引控制定义，同控或议价失衡也独立触发；新口头约变更十日内报全部条款，交书面副本指示不能替代 | 民营水公司为接受服务付费者，按转引替换主体，排多数票及实质少数控制，持续不报每日五元
theorem waterAffiliate (common unequal : Bool) (d : Nat) :
    (affiliated false false common unequal ∧ missingContract false false true d ↔
      (common ∨ unequal) ∧ 10<d) ∧ missingContract false true false 1 ∧
    ¬missingContract true true false 10 := by simp [affiliated,missingContract]


abbrev waterRules (consistent needed : Bool) := consistent ∧ needed
abbrev depService (stock before request : Bool) := stock ∧ before ∧ request
abbrev waterPower (whole unused hearing dep : Bool) := whole ∧ unused ∧ hearing ∧ dep
--@ 37601 37615 37618 37620 | 公用部门的一般规章权限于必要且一致，不能代替环保部门对特许区新水源取得的同意；发行审查另有事前应请免费工程协助 | 整市特许区内未被占用作公共供水，公告听证及必要便利认定，区分前置同意和工程协助
theorem separateAgencies (consent request : Bool) :
    (waterRules true true ∧ waterPower true true true consent ∧ ¬depService true true request ↔
      consent ∧ ¬request) ∧ ¬waterRules false true ∧ ¬waterPower true false true true ∧
    ¬depService true false true := by simp [waterRules,waterPower,depService]

abbrev annualReport (charterCommission requiredSummary decisionIncluded summaryIncluded : Bool) :=
  (charterCommission=true → decisionIncluded=true) ∧ (requiredSummary=true → summaryIncluded=true)
--@ 37619 37621 | 镇收购特别法供水商原拟委员定价改由公用部门裁定，年度报告所有行动中不得以不摘录申报资料省略该行动 | 特许法已设定价委员，假定价格已定，requiredSummary指部门认为适宜的申报摘录，未审价格
theorem valuationReport (summary : Bool) :
    ¬annualReport true false false summary ∧ annualReport true false true false ∧
    ¬annualReport true true true false := by
  simp [annualReport]

abbrev nameGate (water label conflict priorFiled : Bool) :=
  (water ∨ label) ∧ (¬conflict ∨ priorFiled)
abbrev articleGate (name common preferred premium : Nat) :=
  0<name ∧ 1000≤common+preferred ∧ preferred≤common+premium
--@ 37603 37442 37443 | 供水转引免燃气或电力字样，未免报名称、最低千元、优先股比例与冲突名预存同意；无溢价单一普通股仍须千元 | 名称长度示已填，冲突限有权方可书面同意类型，未审其余章程内容，不推要求供水企业自称燃气业
theorem waterArticles (amount : Nat) (consent : Bool) :
    (nameGate true false true consent ∧ articleGate 3 amount 0 0 ↔ consent ∧ 1000≤amount) ∧
    ¬nameGate false false false true ∧ ¬articleGate 0 1000 0 0 ∧
    ¬articleGate 3 499 501 1 ∧ articleGate 3 499 501 2 := by
  simp [nameGate,articleGate]

abbrev newUtility (combined authority hearing : Bool) (subscriber : Nat) :=
  (combined=true → authority ∧ hearing) ∧ 1000≤subscriber
--@ 37417 37443 | 新设兼营燃气电力公司，即使股本达到第六节标准仍须公告听证及公共便利证明 | 第5节部门向州务卿认证，固定普通章程其余条件已足，subscriber为申报股本美元
theorem dualCertificate (stock : Nat) :
    (newUtility false false false stock ∧ ¬newUtility true true false stock ↔ 1000≤stock) ∧
    newUtility true true true 1000 ∧ ¬newUtility true false true 1000 := by simp [newUtility]

abbrev digStreet (written pass existingOther notice hearing : Bool) :=
  written ∧ pass ∧ (existingOther=true → notice ∧ hearing)
--@ 37604 37622 | 镇内既有在营供水者时另一引水公司埋管，书准和车辆通行外还需先通知各利害方并听证 | 同次同一机关书准，普通镇道仅比较这两处，不推取地授权
theorem occupiedStreet (notice hearing : Bool) :
    (digStreet false true true notice hearing ↔ False) ∧
    (digStreet true true true notice hearing ↔ notice ∧ hearing) ∧
    digStreet true true false false false ∧ ¬digStreet true false false true true := by simp [digStreet]

abbrev attachHydrant (days : Nat) (refusal careful : Bool) :=
  14≤days ∧ refusal ∧ careful
abbrev freeDraw (burning secured : Bool) := burning ∧ secured
--@ 37609 37610 | 请求满两周公司不理可由消防工程师谨慎自接，费用归镇。即便可接，没有建筑着火仍不由§25取得免费取水路径 | 镇认定需要并指令请求，接处必要；仅必要消防水，设施须限灭火
theorem hydrantDelay (d : Nat) :
    (attachHydrant d true true ∧ ¬freeDraw false true ↔ 14≤d) ∧
    ¬attachHydrant 14 true false ∧ ¬freeDraw true false ∧ freeDraw true true := by
  simp [attachHydrant,freeDraw]

abbrev realExcess (necessary convenient contrary : Bool) := (necessary ∨ convenient) ∧ ¬contrary
abbrev diversionClaim (injury entitlement : Bool) := injury ∧ entitlement
--@ 37611 37612 | 超额持地授权可因便利而非必要，仍排公共利益相悖；引水受损按79章另需独立赔偿权源 | 比较引水公司超特别法持地的裁量门与取水作业后求偿门，不处理旧机关名称继受或决定
theorem landEffects (convenience right : Bool) :
    (realExcess false convenience false ∧ ¬diversionClaim true right ↔ convenience ∧ ¬right) ∧
    ¬realExcess true true true ∧ ¬diversionClaim false true := by simp [realExcess,diversionClaim]

abbrev privateExecution (found satisfied : Bool) (months : Nat) :=
  ¬found ∧ ¬satisfied ∧ 6≤months
--@ 37606 37607 | 解散时公司土地按股成共有人，与判后六个月未清偿且找不到公司财产的私人执行门不同 | 两人同类股一比二、土地价值3k作比例例，满六月期已届，固定解散后取得对股东判决，未推财产当然找不到
theorem dissolution (k months : Nat) :
    (3*k)/3=k ∧ 3*k-k=2*k ∧
    (privateExecution false false months ∧ ¬privateExecution true false months ↔ 6≤months) := by
  simp [privateExecution];omega

abbrev elected (directors index : Nat) := 0<index ∧ index≤directors
abbrev firstBooks (sworn votes owners quantities : Bool) := sworn ∧ votes ∧ owners ∧ quantities
--@ 37595 37596 37597 | 旧制引水公司选择书记后须宣誓记议事且首次即记股东股数，董事人数自由不许在所选董事外选总裁 | 特定旧组织法下已任书记，索引从一开始，会议合法，未推可以零人履行选总裁义务
theorem historicalAqueduct (n : Nat) (recorded : Bool) :
    (elected n 1 ∧ firstBooks true true true recorded ↔ 0<n ∧ recorded) ∧
    ¬elected n (n+1) ∧ ¬firstBooks true true false true := by
  simp [elected,firstBooks];omega

abbrev assessmentSale (defaultDays weeks posted : Nat) := 30≤defaultDays ∧ (3≤weeks ∨ 30≤posted)
--@ 37598 | 引水股款催缴违约三十日与公告条件独立，连续三周县报和镇内张贴满三十日为择一，溢价归原股东 | 仅售足够股数，价外成本算必要费，违约与公告分别计时，不判起算是否重叠
theorem auctionBalance (days weeks posted paid total : Nat) (cover : total≤paid) :
    (assessmentSale days weeks posted ∧ posted<30 ↔
      30≤days ∧ 3≤weeks ∧ posted<30) ∧ total+(paid-total)=paid := by
  unfold assessmentSale;omega


abbrev approvals (decision filed certificate issued : Nat) :=
  decision≤30 ∧ filed≤7 ∧ certificate≤3 ∧ certificate<issued
abbrev departmentSeat (aqueduct stateSecretary : Bool) :=
  if aqueduct then stateSecretary=true else stateSecretary=false
--@ 37592 37687 37695 | 引水公司转用电信发行审查时§§4、5主管改州务卿；决定后三日证明和七日决定存档不同，签发同日证明按分日不能满足在先 | 终听后30日内决定，后续各日从决定起算，实际先后若同日待查，限适用§4的发行及§5机关申请
theorem issueOffice (d : Nat) (secretary : Bool) :
    (departmentSeat true secretary ∧ ¬departmentSeat false secretary ↔ secretary) ∧
    (approvals 30 7 d 3 ↔ d≤2) ∧ approvals 30 7 3 4 ∧ ¬approvals 30 3 7 8 := by
  simp [departmentSeat,approvals];omega

abbrev aqueductCapital (count signed : Nat) (officers valueInCert endorsed : Bool) :=
  count<2*signed ∧ officers ∧ valueInCert ∧ endorsed
--@ 37593 37594 37699 37592 | 引水公司实物作价与电信公司先付现金须按特别规定区分，四名董事中仅二人签署仍不通过，另须价值细目及认可 | 限引水公平计价已付足证书，总裁与财务官签誓且州务卿批准，§12明留本章特别规定；与本州普通电信股作对照
theorem propertyCapital (n signatures : Nat) :
    (aqueductCapital n signatures true true true ↔ n/2<signatures) ∧
    aqueductCapital 4 3 true true true ∧ ¬aqueductCapital 4 2 true true true ∧
    ¬aqueductCapital 4 4 true true false ∧ ¬(100≤(0:Nat)) := by
  simp [aqueductCapital];omega

abbrev telephoneBuild (subscribed paid capital : Nat) := 3*capital≤4*subscribed ∧ capital≤2*paid
abbrev debtLimited (paid debt : Nat) := 2*debt≤paid
abbrev liability (wilful complies : Bool) := wilful ∧ ¬complies
--@ 37624 37642 37675 | 资本400认足300实付200恰可开线，负债只能至100；故意违反债限可使总裁及财务官对全部债务连带负责 | 传统电话公司，认股无条件、现金已付，十日宣誓备案；不含47E地方电厂及合作社
theorem inceptionDebt (debt : Nat) :
    telephoneBuild 300 200 400 ∧ ¬telephoneBuild 299 300 400 ∧ ¬telephoneBuild 300 199 400 ∧
    (liability true (decide (debtLimited 200 debt)) ↔ 101≤debt) ∧
    ¬liability false false := by simp [telephoneBuild,liability,debtLimited];omega

abbrev officers (unauthorized knowledge : Bool) := unauthorized ∧ knowledge
--@ 37687 37695 37696 | 发行收益移作未列目的，部门可循衡平管辖求执行；经理责任另须明知，单有偏离不推刑事主观 | 普通公司股票，主管有有效条件，固定已适格申请，法院管辖不等于必给救济
theorem purposeRestriction (listed knew : Bool) :
    (¬listed ∧ ¬officers (!listed) knew ↔ ¬listed ∧ ¬knew) ∧ officers true true := by
  cases listed <;> simp [officers]

abbrev shareholderRoute (market price days : Nat) := market≤price ∧ 15≤days
abbrev bypassAuction (capital increase papers notices : Nat) :=
  100*increase≤4*capital ∧ 3≤papers ∧ 5≤notices
--@ 37697 37698 | 旧股一千，直接拍卖绕过按比例先购只到增资四十，公告每报五次至少三报，不能以总十五次替代；通常认购期从定价起至少十五日 | 主管已批、十日窗口各报同次数、最高价达票面现金、地点合格，未认购余股另属必须拍卖
theorem shareRoutes (increase days : Nat) :
    (bypassAuction 1000 increase 3 5 ∧ ¬shareholderRoute 20 20 days ↔ increase≤40 ∧ days≤14) ∧
    ¬bypassAuction 1000 40 5 3 ∧ ¬shareholderRoute 20 19 30 := by
  simp [bypassAuction,shareholderRoute];omega

abbrev badCertificate (dividend : Bool) (paid par : Nat) := dividend ∨ paid<par
abbrev directorPenalty (invalid dissent absent voted : Bool) :=
  invalid ∧ ¬(dissent ∨ (absent ∧ ¬voted))
--@ 37699 37625 | 票面现金未先足付使凭证无效，发行前书面异议或缺席且从未投赞成可免个人一千处罚，不恢复凭证 | 本州公司发行，异议已向书记提交且由董事证明，按单名董事
theorem voidShare (dissent absent voted : Bool) :
    (badCertificate false 99 100 ∧ ¬directorPenalty true dissent absent voted ↔
      dissent ∨ (absent ∧ ¬voted)) ∧ badCertificate true 100 100 ∧
    directorPenalty true false true true := by cases dissent <;> simp [badCertificate,directorPenalty]

abbrev earlyChapter (plant47 : Bool) := ¬plant47
abbrev expandedChapter (plant47 ordinary : Bool) := plant47 ∨ ordinary
abbrev lateReturn (d : Nat) :=
  5*min 15 d + 10*min 15 (d-15) + 15*(d-30)
--@ 37624 37626 37627 | 47E电厂虽出§§1至10仍入年报，逾期满三十日累计225，其后日罚上界15 | 经营电信，当年三月31或有因延期后逾期日数，前两段固定逐日计，不加无理拒报另罚
theorem plantAnnual (d : Nat) :
    ¬earlyChapter true ∧ expandedChapter true false ∧
    (225<lateReturn d ↔ 30<d) ∧ lateReturn 15=75 ∧ lateReturn 31=240 := by
  simp [earlyChapter,expandedChapter,lateReturn];omega

abbrev financialFiling (annual condensed clerk stockholder : Bool) :=
  annual ∧ condensed ∧ (clerk ∨ stockholder)
--@ 37626 37627 37628 | 符合要求的股东年报只替各地摘要副本，不抵向主管交双报。只缺地方件同适用§12罚表 | 各件须含法定项目且两负责人签誓，固定一地一件漏交，未乘以多市镇
theorem clerkAlternative (d : Nat) :
    financialFiling true true false true ∧ ¬financialFiling true false true true ∧
    ¬financialFiling true true false false ∧ (lateReturn d=0 ↔ d=0) := by
  simp [financialFiling,lateReturn];omega

abbrev ordinaryLink (rights tender : Bool) (feet prepaid cost : Nat) :=
  rights ∧ tender ∧ (5280<feet → cost≤prepaid)
abbrev telegraphLink (applied equalClass : Bool) := applied ∧ equalClass
--@ 37629 37630 | 同类服务不歧视，普通申请已得通行权且按惯例给付，恰一英里和超一英尺仅在延伸实费未预足时有别；电报公司申请另列 | 传统交换局固定单一主路，§15衡平执行就§14审，不借两前节语义确定§13现行范围，未论现代替代制
theorem mileCrossing (paid cost : Nat) :
    (ordinaryLink true true 5280 paid cost ∧ ¬ordinaryLink true true 5281 paid cost ↔ paid<cost) ∧
    ¬ordinaryLink false true 500 0 0 ∧ telegraphLink true true ∧ ¬telegraphLink true false := by
  simp [ordinaryLink,telegraphLink]

abbrev handset (ask : Bool) (months : Nat) := ask ∧ 36≤months
--@ 37633 37629 | §13把47E地方经营者扩至§15D，故合格用户已另付手持电话费三十六月且请求即入无附加费路径 | 限原替墙机或桌机设备的同一用户，未免基本资费
theorem localHandset (m : Nat) :
    (expandedChapter true false ∧ handset true m ∧ ¬handset false m ↔ 36≤m) := by
  simp [expandedChapter,handset]

abbrev disposition (yes holding total years : Nat) (foreign : Bool) :=
  2*total≤3*yes ∧ total<2*holding ∧ (foreign=true → 20≤years)
--@ 37634 | 卖方百股时外州受让人持51股足多数仍需总赞成67股，连续州内州际经营满20年；本州买方无该年限 | 双方组织目的齐备且会议合法，公共道路位置确认另查逐市镇备案
theorem transferStock (votes years : Nat) :
    (disposition votes 51 100 years true ↔ 67≤votes ∧ 20≤years) ∧
    disposition 67 51 100 0 false ∧ ¬disposition 100 50 100 20 true := by simp [disposition];omega


abbrev courtReading (adjacent : Bool) (sectionCode : Nat) :=
  if adjacent then sectionCode=140 ∨ sectionCode=141 else sectionCode=130 ∨ sectionCode=140
--@ 37629 37630 37631 37632 | §15两前节若按紧邻取14与14A或按整数取13与14，两读交集仅普通申请的14；电报接入与增强911分属差集 | 用130、140、141编码13、14、14A，限本转引是否给衡平管辖，未裁历史读法和其他管辖根据
theorem telephoneJurisdiction (s : Nat) :
    (courtReading true s ∧ courtReading false s ↔ s=140) ∧
    (courtReading true s ∧ ¬courtReading false s ↔ s=141) ∧
    (courtReading false s ∧ ¬courtReading true s ↔ s=130) := by simp [courtReading];omega

abbrev emergencyUse (response ensuing : Bool) := response ∨ ensuing
abbrev sharedLine (emergency refused pretext knows : Bool) :=
  (emergency ∧ refused) ∨ (¬emergency ∧ pretext ∧ knows)
--@ 37631 37635 | 明知假借紧急要求让线与真有紧急却故拒让线是分支，前者即使没有真实灾情，后续调查已拨911的虚假报告仍属资料用途 | 伙伴线，故意和报告目的分别给定，两事件均未授权一般商用，资料已依(d)转接至合格接警点
theorem emergencyClaim (k : Bool) :
    (sharedLine false false true k ∧ emergencyUse false true ↔ k) ∧
    sharedLine true true false false ∧ ¬emergencyUse false false := by simp [sharedLine,emergencyUse]

abbrev localCarrier (municipal : Bool) (users : Nat) := municipal ∨ 1000≤users
abbrev relayRegulated (certified revoked : Bool) := certified ∧ ¬revoked
--@ 37637 20769 | 退出一般无线监管不排§15E专项中继监管，FCC认证撤回会断此路径；普通本地交换千户与47E市办列入成本申报的门分开 | 固定费率程序拟计入中继费用，另列市办定义按独立扩张理解，不将其作所有无线主体
theorem relayCompetence (users : Nat) (revoked : Bool) :
    (localCarrier true users ∧ ¬localCarrier false users ↔ users<1000) ∧
    (relayRegulated true revoked ↔ ¬revoked) ∧ ¬relayRegulated false false := by
  simp [localCarrier,relayRegulated]

abbrev residentialAccess (residential verified hearing sight other ask : Bool) :=
  residential ∧ verified ∧ (hearing ∨ sight ∨ other) ∧ ask
--@ 37637 | 住宅用户书面验证与请求给定，漏掉其他残障机关认证分支恰丢无前两类认证而有第三类者 | 专业验证须州许可并有资格，三机关分别认证设备需要或指定代办；仅问应提供设备，不预判价格
theorem accessibleDevice (h v o : Bool) :
    (residentialAccess true true h v o true ∧ ¬residentialAccess true true h v false true ↔
      ¬h ∧ ¬v ∧ o) ∧ ¬residentialAccess true false true true true true ∧
    ¬residentialAccess true true true true true false := by
  cases h <;> cases v <;> simp [residentialAccess]

abbrev scpeCharge (certified schedule : Bool) (full price : Nat) :=
  price=0 ∨ (certified ∧ schedule ∧ price<full)
--@ 37637 | SCPE服务免费与减价两句若一律零价或容许先认证后按表减价，差集为经双门且严格介于零和全价间 | 已有住宅资格及请求，按同一费用对象作文字对读，未判实际分发、替换、服务计划是否同项
theorem costReading (approved scheduled : Bool) (full price : Nat) :
    (scpeCharge approved scheduled full price ∧ price≠0 ↔
      approved ∧ scheduled ∧ 0<price ∧ price<full) := by
  cases approved <;> cases scheduled <;> simp [scpeCharge] <;> omega

abbrev accessQuarter (n equipped : Nat) := n≤4*equipped
abbrev baseAccess (n mandatory equipped : Nat) := mandatory≤equipped ∧ equipped≤n
abbrev withQuarter (n mandatory equipped : Nat) :=
  baseAccess n mandatory equipped ∧ accessQuarter n equipped
--@ 37637 | 同一服务者一类公共电话，既有规范固定至少k部须合规时加入25%门不改变任何可行装机总数，充要为4k不少于总数 | 额外装置任意，已有强制设备都属合格来电放大控制，n和k同一计数域；不认定某地只需一部或曾实际改法
theorem allOutcomesUnchanged (n k : Nat) (h : k≤n) :
    (∀ a, baseAccess n k a ↔ withQuarter n k a) ↔ n≤4*k := by
  constructor
  · intro stable
    exact ((stable k).mp ⟨Nat.le_refl _,h⟩).2
  · intro bound a
    exact ⟨fun g => ⟨g, Nat.le_trans bound (Nat.mul_le_mul_left 4 g.1)⟩,fun g => g.1⟩

--@ 37637 | 新门恰排除已符合旧约束且不足向上取整四分之一的装机数；全体已强制则总是冗余，k等于一时四增至五生效 | 仅选同一类公共收费电话，保留原有指定设备，不将公共和半公共、不同行政范围随意合并
theorem exactLoss (n k a : Nat) :
    (baseAccess n k a ∧ ¬withQuarter n k a ↔ k≤a ∧ a<(n+3)/4) ∧
    (baseAccess n n a ↔ withQuarter n n a) ∧
    withQuarter 4 1 1 ∧ baseAccess 5 1 1 ∧ ¬withQuarter 5 1 1 := by
  unfold withQuarter baseAccess accessQuarter;omega

--@ 37637 | 四部公共电话只需满足数量项时，任意一部可不装，但四部均不装被排除；若另有四部全部装的规范，这些投影也随之收缩 | 总体合格台数为所观察的一部与另外三部之和，仅在无其他约束的计数模型比较投影
theorem handsetProjection (one : Nat) (possible : one≤1) :
    (∃ rest, rest≤3 ∧ accessQuarter 4 (one+rest)) ∧
    ¬accessQuarter 4 0 ∧ (∀ rest, rest≤3 → 4≤one+rest → one=1) := by
  refine ⟨⟨1, by decide, ?_⟩, by decide, ?_⟩
  · unfold accessQuarter;omega
  · intro r hr total;omega


abbrev monitored (connected written : Bool) := ¬connected ∧ ¬written
abbrev observationYear (filed : Bool) (firstHalf secondHalf : Nat) :=
  filed ∧ 1≤firstHalf ∧ 1≤secondHalf
--@ 37694 | 用户书面反对使接通前的服务观察也被挡下，接通后无反对同样应停；年内检查两次若挤在同半期不够 | 电话公司服务观察，不含司法监听，检查按每半年一期，年度完整报告另要
theorem monitoringWindow (connected : Bool) (p q : Nat) (two : p+q=2) :
    (monitored connected false ∧ ¬monitored connected true ↔ ¬connected) ∧
    (observationYear true p q ↔ p=1) ∧ ¬observationYear false 1 1 := by
  simp [monitored,observationYear];omega

abbrev telegramBreach (paid faithful equalRate : Bool) :=
  (paid ∧ ¬faithful) ∨ ¬equalRate
abbrev forfeiture (intent : Bool) (fault : Prop) := intent ∧ fault
--@ 37638 37639 37640 | 已付费且忠实转发仍可能因异价而构成故意违约没收，同地同日外来电报和个人件应同价 | 营业所从另一公司或邮局收报，故意另给事实，向发报或欲发报者至多一百
theorem telegramParity (intent equal : Bool) :
    (forfeiture intent (telegramBreach true true equal) ↔ intent ∧ ¬equal) ∧
    forfeiture true (telegramBreach true false true) ∧
    ¬forfeiture false (telegramBreach true false false) := by simp [forfeiture,telegramBreach]

abbrev writtenClaim (rail : Bool) (day : Nat) := ¬rail ∧ day≤60
abbrev stampPenalty (sent received surcharge : Bool) (count : Nat) :=
  if sent ∧ received ∧ ¬surcharge then 0 else 100*count
--@ 37641 37643 | 传输过失书面请求第六十日尚在期内，铁路附带营业例外不受本节；州内件缺收发时分或另收费按件百元上限另算 | 铁路例外含该所收件递送，另设同类全部违例电报若干，罚款不抵民事百元内实际损害
theorem telegraphClocks (day count : Nat) :
    (writtenClaim false day ∧ ¬writtenClaim true day ↔ day≤60) ∧
    stampPenalty true false false count=100*count ∧ stampPenalty true true true count=100*count ∧
    stampPenalty true true false count=0 := by simp [writtenClaim,stampPenalty]

abbrev serviceFine (value : Nat) := if value<5000 then 3000 else 10000
abbrev preserveCase (warrant incident conviction : Bool) := (warrant ∨ incident) ∧ conviction
--@ 37691 37692 | 有意骗取持牌有线电视服务未遂，估值五千触发较高罚额；§42B另罪至三万，所列扣押后销毁仍以该罪定罪为门 | 只比法定金额上限与先扣后毁序列，incident为合法逮捕附带，未推并罚或授权实物处置
theorem separateTelecom (cost : Nat) (warrant incident : Bool) :
    (serviceFine cost=10000 ↔ 5000≤cost) ∧ serviceFine cost<30000 ∧
    ¬preserveCase warrant incident false ∧
    (preserveCase warrant incident true ↔ warrant ∨ incident) := by
  simp [serviceFine,preserveCase];split <;> omega

abbrev telecomOffice (sworn full industry financial agent : Bool) :=
  sworn ∧ full ∧ (industry=true → ¬financial ∧ ¬agent)
--@ 20761 20762 20763 | 受监管电话业公司中，即使宣誓全职，无财务联系也仍可能因代理提供专业服务而触禁 | 州长全期任命且可随时去职，明确受166章监管，非仅110A或1910特别法受辖；无其它利益冲突
theorem commissionerConflict (pecuniary service : Bool) :
    (telecomOffice true true false pecuniary service ∧ ¬telecomOffice true true true pecuniary service ↔
      pecuniary ∨ service) ∧ ¬telecomOffice false true true false false ∧
    ¬telecomOffice true false true false false := by
  cases pecuniary <;> simp [telecomOffice]

abbrev coverageData (advanced needs fcc : Bool) := advanced ∧ needs ∧ fcc
abbrev confidentialPart (proved : Bool) (amount necessary : Nat) :=
  amount≤if proved then necessary else 0
--@ 20761 20770 20765 | 识别高速宽带不足地区可请求必要资料，但在章内程序中请求保密仍由主张人举证，保护量不能超必要部分 | 给定高速交换式收发全部列明内容，符合FCC政策，资料属可保护类型，数为划分的记录单位，未推一定保密
theorem limitedRedaction (needed : Nat) :
    coverageData true true true ∧ ¬coverageData true false true ∧
    (confidentialPart false needed needed ↔ needed=0) ∧ ¬confidentialPart true (needed+1) needed :=
  by simp [coverageData,confidentialPart]

abbrev reports (firstWed day lateMarch : Nat) := day≤firstWed ∧ lateMarch=0
--@ 20766 37626 | 主管向州长及议会提交上财年报告十一月首周三，和企业三月底前上一日历年年报是两套期限 | 固定无个案延期、十一月首周三为第七日，day为十一月日期，lateMarch为超过三月31天数
theorem novemberReports (day daysLate : Nat) :
    (reports 7 day daysLate ↔ day≤7 ∧ daysLate=0) ∧
    ¬reports 7 7 1 ∧ ¬reports 7 8 0 := by simp [reports]

abbrev voiceIP (realTime broadband network : Bool) := realTime ∧ broadband ∧ network
abbrev residualIP (service : Bool) (voice : Prop) := service ∧ ¬voice
abbrev noRatePower (voip ip : Prop) (wireless : Bool) := voip ∨ ip ∨ wireless
--@ 20767 20769 | 实时双向IP语音失去普遍接打公用网功能后可退入一般IP类别，仍未恢复州费率管制；无线另受部门权限排除 | 一般IP收发前提已足，限DTC直接管接入费率，排普遍消费者法、911、中继、联邦、既有运营商及其他保存事项
theorem residualClassification (broadband network wireless : Bool) :
    let v := voiceIP true broadband network
    (residualIP true v ↔ ¬v) ∧ noRatePower v (residualIP true v) wireless ∧
    (noRatePower False False wireless ↔ wireless) := by
  cases broadband <;> cases network <;> simp [voiceIP,residualIP,noRatePower]

abbrev assessment (revenue fee days : Nat) := 500*fee≤revenue ∧ days≤30
--@ 20768 37626 | 电话公司年报总收入未必全是受辖州内营业额，用全额会错放超过受辖部分千分之二而未过总额千分之二的征收额 | 征收上限与通知后30日付款，年度费率已核、排除福利及无余额抵扣，不认定可按上限任意收
theorem taxableReceipts (withinState excluded fee d : Nat) :
    (assessment (withinState+excluded) fee d ∧ ¬assessment withinState fee d ↔
      withinState<500*fee ∧ 500*fee≤withinState+excluded ∧ d≤30) ∧
    assessment 500 1 30 ∧ ¬assessment 500 1 31 := by unfold assessment;omega


abbrev sharedTrench (called mapped exposed qualified : Bool) :=
  called ∧ mapped ∧ (exposed=true → qualified=true)
abbrev overhead (volts inches : Nat) (exempt : Bool) := 440<volts ∧ inches<72 ∧ ¬exempt
--@ 37636 37645 37650 | 共同地下沟槽的带电设施有双向通知且无法避开接触时另需派员。架空作业高压须超过440伏并排法定人员任务 | 地下电话修理开挖与架空普通雇员吊装分案，取明显不足六英尺，不裁恰六英尺，非现场安全标准
theorem distinctLines (volts : Nat) (exposure : Bool) :
    (sharedTrench true true exposure false ↔ ¬exposure) ∧
    ¬sharedTrench true false false true ∧ ¬sharedTrench false true false true ∧
    (overhead volts 60 false ↔ 441≤volts) ∧ ¬overhead volts 60 true := by
  simp [sharedTrench,overhead];omega

abbrev precautions (barrier deenergized groundNeeded grounded boom : Bool) :=
  (barrier ∨ (deenergized ∧ (groundNeeded=true → grounded=true))) ∧ boom
abbrev notifiedWork (notice deal : Bool) := notice ∧ deal
--@ 37645 37646 37649 | 吊装进入所述区域，防护两路为择一，另需合格吊臂防具及提前通知议妥，仅做到物理项仍可能不满足程序 | 非例外、非挖掘斗及公路运输，固定应接地，防具含适配维护检查，未审联邦标准或实际可作业性
theorem craneLayers (barrier off ground : Bool) :
    (precautions barrier off true ground true ∧ notifiedWork true true ↔ barrier ∨ (off ∧ ground)) ∧
    ¬precautions true true true true false ∧ ¬notifiedWork true false ∧
    ¬notifiedWork false true := by simp [precautions,notifiedWork]

abbrev sign (h w distance : Nat) (inside outside colors : Bool) :=
  5≤h ∧ 7≤w ∧ 12≤distance ∧ inside ∧ outside ∧ colors
--@ 37647 37648 37650 | 操控位置可视不替代外部可视，尺寸五乘七与十二英尺可辨、黄底黑字分别必要 | 已批准防候、内容准确且持续维护，机械在范围内，尺寸英寸，距离英尺
theorem signPosition (h w : Nat) :
    (sign h w 12 true true true ↔ 5≤h ∧ 7≤w) ∧ ¬sign 5 7 11 true true true ∧
    ¬sign 5 7 12 true false true ∧ ¬sign 5 7 12 true true false := by simp [sign]

abbrev contactDebt (breach causal : Bool) (damage liabilities : Nat) :=
  if breach ∧ causal then damage+liabilities else 0
--@ 37649 37651 | 通知不合规即可能落罚则，因该违反引起接触才在本款计线路方损失及其对外责任，不受一千罚金顶限制 | 固定无通知且入适用范围，另有罚金低一百高一千或监禁或并科，金额无重复
theorem ownerRecovery (damage liabilities : Nat) :
    ¬notifiedWork false false ∧ (1000<contactDebt true true damage liabilities ↔
    1000<damage+liabilities) ∧ contactDebt true false damage liabilities=0 := by
  simp [notifiedWork,contactDebt]

abbrev corridorEntity (incorporated member plant exterior : Bool) :=
  incorporated ∨ member ∨ (plant ∧ exterior)
abbrev publicLine (eligible bridge interferes : Bool) := eligible ∧ ¬bridge ∧ ¬interferes
--@ 37644 37693 | 47E地方电厂仅区外施工由§21明文及，合格非法人业主协会虽无公司形式也按适用部分受章约束；桥梁和妨碍通行不可由此授权 | 只论章适用与明示通行限制，不据§43自动扩大特许，排水域及跨州特别情形
theorem corridorLimits (outside : Bool) :
    (corridorEntity false false true outside ↔ outside) ∧
    corridorEntity false true false false ∧ ¬publicLine true true false ∧ ¬publicLine true false true := by
  simp [corridorEntity,publicLine]

abbrev publicOrder (newWork : Bool) (days petitioners : Nat) (certified hearing : Bool) :=
  2≤petitioners ∧ (newWork=true → 7≤days ∧ certified ∧ hearing)
--@ 37652 | 两家共同维护既有设施可无听证，改为新建共享需给相邻业主至少七日寄告、听证并证明 | 已书请且主体有地点，newWork为共同新建，现有共用取法定无听证路径，记录和费用已齐，非单纯修换或铁路
theorem jointLocation (n : Nat) (cert : Bool) :
    (publicOrder false n 2 false false ∧ ¬publicOrder true n 2 cert true ↔ n<7 ∨ ¬cert) ∧
    ¬publicOrder false 7 1 true true := by cases cert <;> simp [publicOrder]

abbrev lineIncluded (volts : Nat) (distribution alarmOnly : Bool) :=
  ¬(20000<volts ∧ ¬distribution) ∧ ¬alarmOnly
abbrev removeAlarm (covered order alarm : Bool) := covered ∧ order ∧ alarm
--@ 37653 37662 | 纯输电排除的相间电压须超过两万，兼配电不排；专用警消杆与被拆共杆不同，后者警消防线由市镇付费且不得妨碍 | 公路上地面以上，仅此两项排除，alarmOnly固定符合工程师监督，§22D已有效
theorem alarmPole (volts : Nat) :
    (lineIncluded volts false false ↔ volts≤20000) ∧
    ¬lineIncluded volts true true ∧ removeAlarm (decide (lineIncluded volts true false)) true true ∧
    ¬removeAlarm (decide (lineIncluded volts true true)) true true := by simp [lineIncluded,removeAlarm]

abbrev ordinance (published mailed : Nat) (heard filed : Bool) :=
  5≤published ∧ published≤15 ∧ heard ∧ filed ∧ mailed≤30
abbrev newBreach (replace upgrade special : Bool) := ¬replace ∧ ¬upgrade ∧ ¬special
--@ 37654 37655 37658 37659 | 禁新线程序听证报纸公告须提前5至15日、报告归档、通过后三十日寄文，已有效时替换升级及特殊许可均可能排禁止 | 一次总发行报、全部有名受影响者、明确地域；特许为紧急或异常且不歧视，在核准期间条件内，未断言瑕疵当然无效
theorem newLineBan (notice post : Nat) (authorization : Bool) :
    (ordinance notice post true true ∧ newBreach false false authorization ↔
      5≤notice ∧ notice≤15 ∧ post≤30 ∧ ¬authorization) ∧
    ¬newBreach true false false ∧ ¬newBreach false true false ∧ ¬ordinance 7 30 true false := by
  simp [ordinance,newBreach,and_assoc]

abbrev removalBase (distribution : Bool) (gross delivery : Nat) :=
  if distribution then 7*delivery else 2*gross
abbrev safeRemoval (need : Bool) (days cost credit target : Nat) (plan filed paidGood : Bool) :=
  paidGood ∨ ((need=true → days≤60) ∧ plan ∧ filed ∧ target≤100*(cost+credit))
--@ 37652 37653 37656 37657 | 拆线不视违反的普通计划中需替代时六十日内请地下位置、报计划年表及净投入，履行合作协议付款期另保；配电用零售输配收入7% | 后续日历年，前一年本地输配额一万排供电等四类，credit仅可结转超额，三月底宣誓申报；不把未入安全港当作违反
theorem undergroundPlan (cost credit days : Nat) (agreement : Bool) :
    (safeRemoval true days cost credit (removalBase true 16000 10000) true true agreement ↔
      agreement ∨ (days≤60 ∧ 700≤cost+credit)) ∧
    safeRemoval false 90 320 0 (removalBase false 16000 10000) true true false ∧
    ¬safeRemoval true 61 700 0 70000 true true false := by
  cases agreement <;> simp [safeRemoval,removalBase] <;> omega

abbrev cooperation (baseAmount paid spent : Nat) := baseAmount≤100*paid ∧ spent≤paid
--@ 37656 37657 | 直接施工计划允许以前超支作信用，合作协议每年仍列明付款下限且市镇支出不得超实付 | 单年协议非配电收入一万，直接路径手续齐，未把市镇预算权等同协议付款义务
theorem creditDifference (paid credit : Nat) :
    (safeRemoval false 0 paid credit (removalBase false 10000 0) true true false ∧
      ¬cooperation 20000 paid paid ↔ paid<200 ∧ 200≤paid+credit) ∧
    ¬cooperation 20000 200 201 := by simp [safeRemoval,cooperation,removalBase];omega

abbrev customerRun (feet : Nat) (ordered : Bool) :=
  if ordered then 0 else feet-min 50 feet
--@ 37656 37660 37661 | 按要求提出延伸至建筑或五十英尺中较短者，条例命公司装户侧设施才使超五十部分的安装责任转移 | 直线单段且费表仅到该界，客户负责区间不等于费用归属，条令要求的公司安装支出计计划，合作工程拆前完成
theorem distanceBoundary (feet : Nat) :
    (customerRun feet true < customerRun feet false ↔ 50<feet) ∧
    min 50 feet + customerRun feet false=feet := by simp [customerRun];omega

abbrev delayCovered (due limit actual : Nat) := actual≤due+limit
--@ 37656 37663 | §22D条例规定的行为确因不可控限制不能按期，延展同长度，原截止后恰在受阻期长度内变化 | 仅条例所限行为，限制不重叠、不扩大到§22C或法定一般报表期限
theorem forcedDelay (due blocked actual : Nat) :
    (delayCovered due blocked actual ∧ ¬delayCovered due 0 actual ↔
      due<actual ∧ actual-due≤blocked) := by unfold delayCovered;omega

abbrev differential (adopting served : Nat) := 0<adopting ∧ adopting<served
abbrev surcharge (removal compliant legacy override7 : Bool) (months : Nat) :=
  removal ∧ compliant ∧ 12≤months ∧ (¬legacy ∨ override7)
--@ 37655 37656 37664 37665 | 仅部分市镇禁新线触发专有差价程序；拆除条例下配电7%附加另须满一年、未违反且旧例外未阻 | 两类条例独立；已通知听证，不实质超仅因禁令的增费，旧2%或工程进行中已完成须另采7%，另加保证金率利息
theorem undergroundFees (n months : Nat) (legacy override7 : Bool) :
    (differential n 2 ↔ n=1) ∧
    (surcharge true true legacy override7 months ↔ 12≤months ∧ (¬legacy ∨ override7)) ∧
    differential 1 2 ∧ ¬surcharge false true false true 24 ∧
    ¬differential 2 2 ∧ surcharge true true true true 12 := by
  simp [differential,surcharge];omega


abbrev citizenLine (citizen telecom : Bool) := citizen ∧ telecom
abbrev privateLine (privateUse telecom electricity : Bool) := privateUse ∧ (telecom ∨ electricity)
abbrev removePrivate (built notice hearing : Bool) := built ∧ notice ∧ hearing
--@ 37667 37668 | 州公民在镇通信与私人用电线的授权范围不同；私线公共道内杆架建成归镇，但命拆仍须通知听证 | 同为镇许可，telecom限有线电话电报；只比较两款明文入口及§24程序，保留裁量
theorem privatePoles (citizen : Bool) :
    ¬citizenLine citizen false ∧ privateLine true false true ∧
    ¬removePrivate true true false ∧ removePrivate true true true := by
  simp [citizenLine,privateLine,removePrivate]

abbrev powerRestriction (city ordinance across approved : Bool) :=
  (city=true → ordinance=true) ∧ (across=true → approved=true)
abbrev wireRemedy (notice continued unreasonable : Bool) := notice ∧ (continued ∨ unreasonable)
--@ 37669 37671 37672 | 跨镇电力线的市规有条例形式仍须主管批准，司法制止续建或不合理拖延另看详告 | 主体非镇自用、非街车，固定不符有效规则；市镇线路受害人程序另计
theorem boundaryApproval (form consent : Bool) :
    (powerRestriction true form true consent ↔ form ∧ consent) ∧
    powerRestriction true true false false ∧ ¬wireRemedy false true true ∧
    wireRemedy true true false ∧ wireRemedy true false true := by simp [powerRestriction,wireRemedy]

abbrev expandPole (municipal deniedCapacity reasonable : Bool) :=
  ¬municipal ∧ deniedCapacity ∧ reasonable
--@ 37670 20769 | 无线业务一般管辖排除保留附挂权限，因容量拒绝且合理可扩时由无线方负担扩容；地方电厂排该段 | 无线方非utility，非大宗供电同意例外，拒绝以无歧视及法列原因，未推拒绝自动违法
theorem capacityRemedy (capacity feasible : Bool) :
    (expandPole false capacity feasible ∧ ¬expandPole true capacity feasible ↔ capacity ∧ feasible) ∧
    ¬expandPole false false true := by simp [expandPole]

abbrev polePrice (increment total rate : Nat) := increment≤rate ∧ 10*rate≤total
--@ 37670 | 附挂占全部可用空间十分之一时，以追加成本为下限和资本运营费比例为上限，存在可行费率充要为总费至少追加成本十倍 | 同期同货币单位、双方未谈妥、合格附挂；增量和总费为假定口径，未计外部调整，不认定实际倒挂或法矛盾
theorem rateIntersection (increment total : Nat) :
    ((∃ r, polePrice increment total r) ↔ 10*increment≤total) ∧
    ¬(∃ r, polePrice 101 1000 r) ∧ polePrice 100 1000 100 := by
  refine ⟨⟨?_,fun h => ⟨increment,by unfold polePrice;omega⟩⟩,?_,by decide⟩
  · rintro ⟨r,h⟩;unfold polePrice at h;omega
  · rintro ⟨r,h⟩;unfold polePrice at h;omega

abbrev escalation (refused : Bool) (months : Nat) := refused ∨ 3≤months
abbrev siting (newLaw board refused : Bool) (months : Nat) :=
  (newLaw=board) ∧ escalation refused months
abbrev localSupport (twoAdjacent : Bool) (yes total : Nat) := twoAdjacent ∨ total<2*yes
--@ 37673 37652 | 2026年3月1日由原部门切换选址委员会，拒绝或满三月未准的申请门不变，准予另看相邻两地或严格多数已获并接受许可 | 非电话电报，必须穿越，§22普通公共道路申请，固定程序、公共便利和利益均足，比较各版本内新案，未裁过渡案件
theorem sitingTransition (months : Nat) (refused : Bool) :
    (siting true true refused months ↔ siting false false refused months) ∧
    ¬siting true false true months ∧
    (siting true true refused months ↔ refused ∨ 3≤months) ∧
    ¬localSupport false 2 4 ∧ localSupport false 3 4 ∧ localSupport true 2 6 := by
  simp [siting,escalation,localSupport]

abbrev damageClaim (abutter injury : Bool) := abutter ∧ injury
abbrev townRecovery (publicWay : Bool) (damages cost : Nat) :=
  if publicWay then damages+cost else 0
--@ 37674 37690 | 邻接土地因电报线路建设减值不以拥有路基为必要；公共道路杆线伤害如已向市镇获赔，公司偿付还含费用 | 区分79章建设损害与设备致人身财损，固定政府责任已成立，不重复求偿
theorem publicWayDamages (feeOwner : Bool) (damages cost : Nat) :
    (damageClaim true true ∧ ¬(feeOwner ∧ damageClaim true true) ↔ ¬feeOwner) ∧
    (damages<townRecovery true damages cost ↔ 0<cost) := by simp [damageClaim,townRecovery]

abbrev entrySafety (power entryInsulated protector internalInsulation : Bool) :=
  entryInsulated ∧ (if power then internalInsulation=true else protector=true)
abbrev inspectorNotice (faulty unreadable : Bool) := faulty ∨ unreadable
--@ 37676 37678 | 进楼线均要求入口绝缘，非动力线另阻过流、动力线内部绝缘。即使标志可读也须通知设备不当者 | 动力含照明热能，固定在检查范围且非已检成品建筑例外，其余支撑附件已合规
theorem wireSupervision (power : Bool) :
    (entrySafety power true false true ↔ power) ∧
    (inspectorNotice (!(decide (entrySafety power true false true))) false ↔ ¬power) ∧
    ¬entrySafety false false true true := by cases power <;> decide

abbrev tagWire (different rail feedCross : Bool) :=
  (different ∧ ¬rail) ∨ (rail ∧ feedCross)
abbrev inspectorAction (required marked petition : Bool) :=
  required ∧ ¬marked ∧ petition
--@ 37677 37678 37680 | 共横臂不同线主原则逐线标识，铁路一般例外不及与他人线共杆的馈线；应标未标有移除和检查员请求衡平执行两路 | 以§31、32均在§33前三节为限，限应标导线，初费由市镇负担可合同追索，司法救济另须申请
theorem markedWires (other : Bool) :
    (inspectorAction (decide (tagWire true true other)) false true ↔ other) ∧
    tagWire true false false ∧ ¬inspectorAction true true true ∧
    ¬inspectorAction true false false := by simp [inspectorAction,tagWire]

abbrev dualEmployment (accepted licensed : Bool) := accepted ∧ licensed
abbrev recuse (own employer worker peer : Bool) := own ∨ employer ∨ worker ∨ peer
--@ 37678 37679 | 合规采纳后持照检查员可兼业，辖内同事所作工程仍须本人回避，可任助理处理 | 已按法定票决采纳，辖内监督一般职责不替代回避；未采纳仅不据§32A授权
theorem wiringConflict (colleague : Bool) :
    dualEmployment true true ∧ (recuse false false false colleague ↔ colleague) ∧
    ¬dualEmployment true false ∧ recuse false true false false := by simp [dualEmployment,recuse]

abbrev poleWarning (wood street underground : Bool) (volts ohms : Nat) :=
  ¬wood ∧ 2000<volts ∧ ¬(street ∧ volts≤10000 ∧ ohms≤2 ∧ underground)
--@ 37681 | 非木专用街灯杆在地下进线与永久接地二欧姆情形，例外覆盖2000伏以上至10000，三欧姆不及 | 仅比醒目标识，公众可达部分均接，绝缘独立；不作技术施工指示
theorem markingBand (v : Nat) :
    (poleWarning false true true v 3 ∧ ¬poleWarning false true true v 2 ↔ 2000<v ∧ v≤10000) ∧
    ¬poleWarning true false false v 9 ∧ poleWarning false true false 10000 2 := by
  simp [poleWarning];omega

abbrev attachFine (priorConsent complaint : Bool) := ¬priorConsent ∧ complaint
abbrev ownerTagFine (marked : Bool) := ¬marked
--@ 37682 37683 37684 | 他人财物上附设线路须先得所有者或代理同意，长期使用不产生授权推定；已有同意仍可因未标运营者单独受罚 | 已实际安装、所有人或房客投诉，排独立地役权，比较两项各至一百的构成
theorem privateAttachment (years : Nat) (tagged : Bool) :
    attachFine false true ∧ ¬attachFine true true ∧ (ownerTagFine tagged ↔ ¬tagged) ∧
    (attachFine false true ∧ ¬attachFine (decide (20≤years)) true ↔ 20≤years) := by
  simp [attachFine,ownerTagFine]

abbrev requestedMove (office : Bool) (lead : Nat) := lead=(if office then 7 else 10)
abbrev interruption (lawful wilful noticed : Bool) := lawful ∧ wilful ∧ ¬noticed
abbrev wireFine (hour : Nat) := if hour<7 ∨ 16<hour then 1000 else 500
--@ 37685 37686 37688 37689 | 迁楼断线无当地办公室走预付邮寄十日前途径，有办事处提前七日交。未通知故意中断受时段罚，违法立杆排39与40 | 恰按列明提前日示例，不推早交通知无效，比较15时与17时，未判临界钟点或§38其他独立行为
theorem movedBuilding (lawful : Bool) :
    requestedMove true 7 ∧ requestedMove false 10 ∧
    (interruption lawful true false ↔ lawful) ∧ ¬interruption true true true ∧
    wireFine 17=2*wireFine 15 ∧ wireFine 6=1000 := by simp [requestedMove,interruption,wireFine]


abbrev cableAuthority (city planDE manager mayor selectmen : Bool) :=
  if city then (if planDE then manager=true else mayor=true) else selectmen=true
abbrev cableLicense (villages licenses years : Nat) (exclusive : Bool) :=
  villages=licenses ∧ years≤15 ∧ ¬exclusive
--@ 37700 37712 37716 | D或E制城市由经理、其他城市由市长、镇由镇董，市镇自营同须逐地非独占书面许可；只获一地不及两地 | 满足联邦设施定义，已计必经布线地且每地至多一份互异有效许可，期限初授，范围及日期已写
theorem townCable (years : Nat) :
    cableAuthority true true true false false ∧ ¬cableAuthority true false true false false ∧
    cableAuthority false false false false true ∧ ¬cableLicense 2 1 years false ∧
    (cableLicense 2 2 years false ↔ years≤15) ∧ ¬cableLicense 2 2 10 true := by
  simp [cableAuthority,cableLicense]

abbrev disclosure (basisPoints : Nat) (declared : Bool) := 100≤basisPoints → declared=true
abbrev renewal (heard : Bool) (years : Nat) := heard ∧ years≤10
--@ 37717 37704 37716 | 公司首次及续证的名义或实益股东明列门含1%本数，十一至十五年仅过初授期限 | 仅此披露项，未否定真实所有人与资金全面披露，固定书请、适格和听证
theorem renewalWindow (years share : Nat) :
    (cableLicense 1 1 years false ∧ ¬renewal true years ↔ 11≤years ∧ years≤15) ∧
    (¬disclosure share false ↔ 100≤share) ∧ disclosure 100 true := by
  simp [cableLicense,renewal,disclosure];omega

abbrev hearingMethod (press : Bool) (days weeks : Nat) :=
  14≤days ∧ (press=true → 2≤weeks)
abbrev hearingAPA (s : Nat) := s=11 ∨ s=14 ∨ s=15 ∨ s=16
--@ 37719 37710 37704 | 初授听证有报须连续两周且首登提前十四日，无报时显处张贴十四日；初授和续展均公开但不入本章所列30A听证 | 正规报纸或市镇厅，无其他通知法；未把初授公告方式移到续证
theorem cableNotice (d : Nat) :
    (hearingMethod false d 0 ∧ ¬hearingMethod true d 1 ↔ 14≤d) ∧
    hearingMethod true 14 2 ∧ ¬hearingAPA 6 ∧ ¬hearingAPA 13 := by simp [hearingMethod,hearingAPA]

abbrev yearlyLicenseFee (count : Nat) := if 250<count then 130*count else 0
abbrev municipalFee (count : Nat) := if 250<count then 50*count else 0
--@ 37722 37720 | 控制权转让审理申请一百美元不随用户数变；年费上年末250到251用户从零跳32630美分，其中地方12550 | 主体须持牌，3月15日到期，适格书请附费是考虑申请前提，不代书面事先同意
theorem feeCliff (n : Nat) :
    (yearlyLicenseFee n=0 ↔ n≤250) ∧ yearlyLicenseFee 251=32630 ∧ municipalFee 251=12550 ∧
    yearlyLicenseFee 251-municipalFee 251=80*251 ∧ municipalFee 250+10000=10000 := by
  simp [yearlyLicenseFee,municipalFee];omega

abbrev canConsent (application heard unbuilt substantial : Bool) :=
  application ∧ heard ∧ ¬(unbuilt ∧ substantial)
abbrev revokeTransfer (transferred consent hearing : Bool) := transferred ∧ ¬consent ∧ hearing
--@ 37720 37702 37710 | 未建成且有重大牌照对价时即使听证不得同意，无事前书准转手后须另经§11听证才可吊销 | 转让双方签署授权齐，§7听证与§11听证程序不同，无其他吊销事由，未将可吊销说成必吊销
theorem unbuiltAssignment (unbuilt substantial : Bool) :
    (¬canConsent true true unbuilt substantial ↔ unbuilt ∧ substantial) ∧
    ¬revokeTransfer true false false ∧ revokeTransfer true false true ∧
    ¬hearingAPA 7 ∧ hearingAPA 11 := by simp [canConsent,revokeTransfer,hearingAPA]

abbrev cableInsurance (property individual group : Nat) :=
  200000≤property ∧ 100000≤individual ∧ 300000≤group
abbrev revokedCoverage (bond cover heard : Bool) := (¬bond ∨ ¬cover) ∧ heard
--@ 37718 37702 | 财损每事故二十万、伤亡单人十万多人三十万下限独立，有保函也不能补保险单人不足，吊销原因不以反复为限 | 经许可机关认可的险种、固定应持保证且已听证，仅(b)事由
theorem threeFloors (p : Nat) :
    (revokedCoverage true (decide (cableInsurance 200000 p 300000)) true ↔ p<100000) ∧
    revokedCoverage false true true ∧ ¬cableInsurance 199999 100001 300000 ∧
    ¬cableInsurance 200000 100001 299999 := by simp [revokedCoverage,cableInsurance]

abbrev rolling (done next : Nat) := done=100 ∨ (10≤next ∧ done+next≤100)
--@ 37716 37718 37702 | 每年布线服务至少10%并不足以满足六年建成，若前五年同速且未完，末年须补足余额；每年十点末年须五十 | 单一固定100面积单位，不重叠整数，最后一年仍有至少十待建，牌照未定更早期限，逾六年仅产生可吊销理由
theorem buildOut (rate final : Nat) (lo : 10≤rate) (hi : rate≤18) :
    (rolling (5*rate) final ∧ 5*rate+final=100 ↔ final=100-5*rate) ∧
    rolling 50 10 ∧ 50+10<100 ∧ rolling 50 50 := by unfold rolling;omega

abbrev credit (hours : Nat) := 24≤hours
--@ 37718 | 两次中断合计二十四小时不当然触发连续时数抵退，只有一次达到才过 | 服务已恢复分隔，各时段单独连续，只问比例抵扣或返还义务
theorem outageSplit (a b : Nat) (h : a+b=24) :
    (credit (a+b) ∧ ¬credit a ∧ ¬credit b ↔ 0<a ∧ 0<b) := by unfold credit;omega

abbrev repeatViolation (found repeated heard : Bool) := found ∧ repeated ∧ heard
abbrev campaign (used equalOpp contrary : Bool) := used=true → equalOpp ∧ contrary
--@ 37718 37721 37707 37702 | 允许候选人使用设施后须给同职他人平等机会并给反面观点合理机会；本项和信号质量的吊销理由均另需主管认定反复 | §5(j)及§16标准固定有效，合格候选人，联邦条件另审，无其他原因
theorem campaignSignal (equalOpp contrary : Bool) :
    (campaign true equalOpp contrary ↔ equalOpp ∧ contrary) ∧
    campaign false false false ∧ ¬repeatViolation true false true ∧ repeatViolation true true true := by
  simp [campaign,repeatViolation]

abbrev inspectFinance (balance owner operations : Bool) := balance ∧ owner ∧ ¬operations
abbrev willfulPenalty (violation direct aid : Bool) := violation ∧ (direct ∨ aid)
--@ 37721 37708 37709 37703 | 资产负债及所有权表公开不推出收支表公开，检查发现违规须报许可机关，可诉强制但刑罚另须故意 | operations指向公众公开仅供公务表，direct和aid均含明知故意，固定有管辖，未断言不公开等于拒绝监管
theorem financialOversight (intent aid : Bool) :
    inspectFinance true true false ∧ ¬inspectFinance true true true ∧
    (¬willfulPenalty true intent aid ↔ ¬intent ∧ ¬aid) := by simp [inspectFinance,willfulPenalty]

abbrev cableHearing (formal administrative assigned : Bool) :=
  ¬formal ∧ ¬administrative ∧ assigned
abbrev competition (investigation hearing adequate : Bool) := investigation ∧ hearing ∧ adequate
--@ 37715 37711 37706 37710 | 非正式非行政事项可指定员工调查书报待决定，费率暂停监管仍须听证调查和竞争替代认定并定期复核 | 固定三年研究期已过，仅章内路径，保留25C权限和联邦优先，员工不代作最终决定
theorem suspensionReview (adequate : Bool) :
    cableHearing false false true ∧ ¬cableHearing true false true ∧ hearingAPA 15 ∧
    (competition true true adequate ↔ adequate) ∧ ¬competition true false true := by
  simp [cableHearing,competition,hearingAPA]

abbrev legalAppeal (petition entry : Nat) := petition≤20 ∧ entry≤10
--@ 37711 37715 20706 | 依法视作受损的消费者代表循一般复审，送达后20日向机关、再10日向SJC。总30日只有分段均用尽才足 | 无专门上诉例外与准延，终局法律争点、书请及证书齐，不因上诉自动停止执行
theorem appealTiming (d e : Nat) (total : d+e=30) :
    (legalAppeal d e ↔ d=20) ∧ ¬legalAppeal 21 9 ∧ ¬legalAppeal 19 11 := by
  unfold legalAppeal;omega

abbrev deemedConsent (copy signed : Bool) := copy ∧ signed
abbrev premisesEntry (requests : Nat) := 1≤requests
abbrev unitInstall (requests : Nat) (permission : Bool) := premisesEntry requests ∧ permission
--@ 37714 37682 | 一人请求足以挡楼主阻入却不能替另一户准装。交条文副本和签署承诺视作所有人同意，仅消§35相应缺同意问题 | 已服务多户住宅、文件交业主或合法代理，设无明示同意，单户安装另须该承租人准许，保留安全合理条件与损害赔偿
theorem cableTenant (requests : Nat) (permission : Bool) :
    (premisesEntry requests ∧ ¬unitInstall requests permission ↔ 1≤requests ∧ ¬permission) ∧
    ¬attachFine (decide (deemedConsent true true)) true ∧
    attachFine (decide (deemedConsent false true)) true ∧ premisesEntry 1 ∧ ¬unitInstall 1 false := by
  cases permission <;> simp [unitInstall,premisesEntry,attachFine,deemedConsent] <;> omega

--@ 37714 | 禁止按有线订阅区别租金与业主向运营方要求合理补偿并存，向订户单独转嫁正额立即破坏等价 | 同楼同基准租金只差订阅，补偿已按79章程序确定，比较假设的全额转嫁，不推合法一般调租
theorem rentSeparation (rent compensation : Nat) :
    (rent+compensation≠rent ↔ 0<compensation) ∧
    (∀ charge, charge≤compensation → (rent+charge=rent ↔ charge=0)) := by
  constructor
  · omega
  · intro c _;omega


abbrev peakPool (signed total : Nat) := 3*total<4*signed
abbrev withdrawPool (adopted dissented : Bool) := adopted ∧ dissented
abbrev survivePool (exit explicitEnd : Bool) := ¬(exit ∧ explicitEnd)
--@ 37553 37564 37576 | 电力池上年峰荷开门严格高于75%，修订不赞同者可退，退会本身不终止§3或4合同，合同另定可变 | 开放区域协议、联邦生效与备案已足，假定已依约修订并实际退出，explicitEnd限明确退会终止
theorem exitAndContract (load : Nat) (explicitEnd : Bool) :
    (peakPool load 400 ↔ 301≤load) ∧ withdrawPool true true ∧
    (survivePool true explicitEnd ↔ ¬explicitEnd) ∧ ¬withdrawPool true false := by
  simp [peakPool,withdrawPool,survivePool];omega

abbrev domestic (here office : Bool) := here ∨ office
abbrev poolProject (dom member inState partner : Bool) :=
  member ∧ (dom ∨ (inState ∧ partner))
--@ 37553 37573 37574 | 州外注册但主要营业地在州内仍属本州成员可单独参与，真正外州成员在州内参加须联合至少一家本州电业 | 仅看新英格兰池项目权，非其他法授权，不推境内零售
theorem poolIdentity (office partner : Bool) :
    (poolProject (decide (domestic false office)) true true partner ↔ office ∨ partner) ∧
    poolProject true true false false ∧ ¬poolProject false true false true ∧
    ¬poolProject true false true true := by simp [poolProject,domestic]

abbrev financeLocal (government filed : Bool) := ¬government ∧ ¬filed
abbrev taxesInLieu (government : Bool) := government=true
--@ 37554 37577 | 外州私营为本州设施融资有合格外部监管证明可免附加融资要求，未因此享政府替代税；政府主体则两处分别排出和纳入 | 仅§10(b)(2)与特许税等§7列明类型，事前通知、年报及其余税未免
theorem outOfState (gov certificate : Bool) :
    (¬financeLocal gov certificate ∧ ¬taxesInLieu gov ↔ ¬gov ∧ certificate) ∧
    ¬financeLocal true false ∧ taxesInLieu true := by
  cases gov <;> simp [financeLocal,taxesInLieu]

abbrev chapterExclusion (held total : Nat) (authorized : Bool) := total<2*held ∧ authorized
--@ 37570 37579 | 本州成员不单因入池免其他法，外企依本章取得本州电业过半股本所有或控制才有明文§10专项排除 | 以一百股、持股即控制为例，限§25所引181章条款，不断言旧转引现仍有负担
theorem capitalMajority (held : Nat) :
    (chapterExclusion held 100 true ∧ ¬chapterExclusion held 100 false ↔ 51≤held) := by
  simp [chapterExclusion];omega

abbrev facilityLine (kv : Nat) (designated financing approved : Bool) :=
  69≤kv ∧ designated ∧ (financing=true → approved=true)
abbrev landConsent (held consent : Bool) := held=true → consent=true
--@ 37553 37569 37487 | 69千伏已指定并获融资核准的州内池线可按§24申请且有§23特定拟制，但征既有或拟建线路权益仍要原电力或输电公司同意 | 2026年3月1日后选址委员会，限州内本章用途，§23仅按所引40A第10节拟制，不推分区豁免，另留97条土地
theorem poolLine (kv : Nat) (consent : Bool) :
    (facilityLine kv true true true ∧ ¬landConsent true consent ↔ 69≤kv ∧ ¬consent) ∧
    ¬facilityLine 69 true true false ∧ facilityLine 69 true false false := by
  simp [facilityLine,landConsent]

abbrev startAgain (reapply months : Nat) := 12≤reapply ∧ months≤12
--@ 37487 | 驳回再请至少一年、征地进入并建线至多一年，若错误统一成同向期限，只有满一年边界两测试同时过 | 2026年3月1日后，不同事件各自起算，整周年月，依法进入且实际建设，未把不需征地的项目列为强请
theorem oppositeYears (m : Nat) : (startAgain m m ↔ m=12) := by unfold startAgain;omega

abbrev townVotes (m : Nat) := 2≤m ∧ m≤13
abbrev newPoolPlant (m : Nat) (approved unimpaired : Bool) :=
  12≤m ∧ m≤24 ∧ approved ∧ unimpaired
--@ 37397 37571 37553 | 镇新建电业兼取电力池章权力，同两次会议在2至13月与12至24月交集中只剩12、13整月 | 1973年1月1日后新增，章已多数采纳，两次均清册投票达三分之二，建厂前已认公共利益且不损供给；按整周年月
theorem twoMonthBand (m : Nat) :
    (townVotes m ∧ newPoolPlant m true true ↔ m=12 ∨ m=13) ∧
    townVotes 11 ∧ ¬newPoolPlant 11 true true ∧
    newPoolPlant 14 true true ∧ ¬townVotes 14 ∧ ¬newPoolPlant 12 true false := by
  simp [townVotes,newPoolPlant];omega

abbrev cityPlant (twoYears ratified : Bool) := twoYears ∧ ratified
--@ 37396 37397 37571 | 市相邻两市政年表决不等于镇的2至13月。若相距十四月且选民追认，可过市和新池厂时间门但不合镇门 | 普通市议会两届均三分之二，固定确属连续两市政年，有效选举、审核齐；市未追认再提限一年，镇规定失败组合两年
theorem cityNotTown (ratified : Bool) :
    (cityPlant true ratified ∧ newPoolPlant 14 true true ∧ ¬townVotes 14 ↔ ratified) ∧
    ¬cityPlant false true := by simp [cityPlant,newPoolPlant,townVotes]

abbrev filedVote (initial immediate : Bool) (elapsed : Nat) :=
  if initial then immediate=true else elapsed≤10
--@ 37398 37399 37400 | 首轮购厂表决记录须立即转，授权后举债表决副本十日内。把初轮也作十日即漏非立即迟报的至25元责任风险 | 立即性独立事实、两次均须认证，罚额为上界
theorem municipalClerk (d : Nat) :
    (filedVote false false d ∧ ¬filedVote true false d ↔ d≤10) ∧
    ¬filedVote false true 11 := by simp [filedVote]

abbrev loadGap (retail oldWholesale reserve capacity : Nat) := retail+oldWholesale+reserve-capacity
abbrev poolDebtReview (necessary timely sufficient : Bool) := necessary ∧ timely ∧ sufficient
--@ 37579 37345 37566 | 计划投产三年后的零售与1973年4月1日既有批发加备用先扣他项容量，漏扣会误示仍有缺口。普通收益债审查还须合理必要并按时决定 | 仅现金流债券审批中负荷算例，未把存在缺口当足够核准，§21再融资免此追加负荷门，§14终听后30日
theorem loadDeduction (capacity days : Nat) :
    (loadGap 60 30 10 capacity=0 ∧ 0<loadGap 60 30 10 0 ↔ 100≤capacity) ∧
    (poolDebtReview true (decide (days≤30)) true ↔ days≤30) ∧
    ¬poolDebtReview false true true := by simp [loadGap,poolDebtReview];omega

abbrev debtLife (notes renewals bond : Nat) :=
  notes+renewals≤6 ∧ notes+renewals+bond≤40
abbrev refund (lead newAge : Nat) := lead≤5 ∧ newAge≤40
--@ 37555 37556 37566 | 预借原票与续票共六年，等额债期从预借起总限四十年，用足后只剩三十四年。再融资可早五年仍不能刷新最后日期 | 同额整年、部门核准与票决有效，固定原债依法可满四十年，lead距原到期或赎回
theorem debtMaturity (a b c : Nat) (h : a+b=6) :
    (debtLife a b c ↔ c≤34) ∧ ¬debtLife 4 3 1 ∧ refund 5 40 ∧ ¬refund 6 40 ∧ ¬refund 5 41 := by
  unfold debtLife refund;omega

abbrev chapterNote (majority twoThirds approved : Bool) := majority ∧ twoThirds ∧ approved
abbrev blockedApproval (filed expense paper : Bool) := filed ∧ ¬expense ∧ ¬paper
--@ 37553 37556 37567 37572 | 无需章外增设批准并未免采纳多数、发票三分二与章内核准。特定违宪终裁通知后，先前支出责任认定或预借票据可保存批准债权能 | 仅市镇电业，filed为§27列明情形已合格书报，既有票据先于申报，保留权限非自动发行
theorem requiredApprovals (expense paper : Bool) :
    ¬chapterNote true true false ∧ ¬chapterNote true false true ∧
    (¬blockedApproval true expense paper ↔ expense ∨ paper) ∧ ¬blockedApproval false false false := by
  cases expense <;> simp [chapterNote,blockedApproval]

abbrev secureFund (permits plantMortgage insuredBank federal : Bool) :=
  permits ∧ ¬plantMortgage ∧ (insuredBank ∨ federal)
--@ 37557 37558 | 信托允许的发行款可存合资格银行或联邦担保债，允许质押收入不许抵厂；他项基金仅限自身用电付款承诺 | 只审明列存款与联邦工具，无其他法路径，票面有限责任已列，未据此排§9(b)融资审查
theorem assetBoundary (bank federal : Bool) :
    (secureFund true false bank federal ↔ bank ∨ federal) ∧
    ¬secureFund true true true true ∧ ¬secureFund false false true false := by
  simp [secureFund]

abbrev municipalSecurity (underChapter fiduciary allowedPurpose : Bool) :=
  underChapter ∧ (fiduciary ∨ allowedPurpose)
--@ 37562 | 本章债票可由受托人投资或作准用州债场合的存入，州内免税也及出售获利，受让人角色不改变该属性 | 固定合格票据，不推州外或联邦税收，未将法定可投当受托人适当性结论
theorem depositPurpose (authorized : Bool) :
    municipalSecurity true true authorized ∧ (municipalSecurity true false authorized ↔ authorized) ∧
    ¬municipalSecurity false true true := by simp [municipalSecurity]

abbrev neighboringControl (facility outside affects : Bool) := facility ∧ outside ∧ affects
--@ 37579 37491 | 市营电业本章附加地方控制仅及零售区外电力设施，且须可能影响居民安全健康便利或财产 | 排已有独立地方依据，固定持有相关权益，未据此免区内监管
theorem zoneAuthority (facility affects : Bool) :
    (neighboringControl facility true affects ∧ ¬neighboringControl facility false affects ↔
      facility ∧ affects) := by simp [neighboringControl]


abbrev poolStatus (inMA authorized facility : Bool) := inMA ∧ authorized ∧ facility
abbrev outsideFunds (usedElectric undertaking : Bool) := usedElectric ∧ undertaking
abbrev exemptReturn (underChapter inMA : Bool) (gain : Nat) :=
  if underChapter ∧ inMA then gain else 0
--@ 37568 37553 | 特定分区转引的州内拟制与池设施自身资格分开，低于69千伏输电线路不能只凭州内使用进入 | 限州内外业者依章使用的输电设施，已指定无融资，未将旧交叉条号自动更新
theorem zoningFiction (kv : Nat) :
    (poolStatus true true (decide (facilityLine kv true false false)) ↔ 69≤kv) ∧
    ¬poolStatus false true true ∧ ¬poolStatus true false true := by
  simp [poolStatus,facilityLine]

--@ 37555 37559 | 合并发行不使各市镇就他镇份额连带，章外资金只受本镇用电付款承诺所限 | 两参与方各获准且表决允许合并，限份额算例；不论追偿权顺位
theorem severalTowns (own other : Nat) :
    (own<own+other ↔ 0<other) ∧ outsideFunds true true ∧
    ¬outsideFunds false true ∧ ¬outsideFunds true false := by simp [outsideFunds]

--@ 37565 | 州内本章债票出售获利同属免税范围，只排利息的算法在售价高于成本时低计 | 单笔正收益取自然数差，纯州内法定范围，不求税额
theorem gainOmission (sale cost : Nat) :
    (0<exemptReturn true true (sale-cost) ↔ cost<sale) := by simp [exemptReturn];omega

abbrev townSale (authorized localUse retail : Bool) := authorized ∧ localUse ∧ retail
abbrev muniStock (charter : Bool) (amount : Nat) := if charter then amount else 1
--@ 37393 37414 37412 | 镇营电业和合作电信的附属设备销售均限拨款、服务地和零售市价，合作社成员表决默认一票可依章程另订 | 已实际经营，限必要附属物，章程含细则，零表示剥夺，不用售货授权推融资授权
theorem municipalMerchandise (territory budget : Bool) :
    (townSale budget territory true ↔ budget ∧ territory) ∧ ¬townSale true true false ∧
    muniStock false 0=1 ∧ muniStock true 0=0 := by simp [townSale,muniStock]

abbrev streetTariff (state noPlant retained : Bool) (notice : Nat) :=
  (state ∨ noPlant ∨ retained) ∧ 60≤notice
--@ 37394 | 路灯改费制，州机关不受未建地方厂或原企业留配电设施条件，但仍须双通知；未收购设备拆卸成本另加未摊减残值 | 固定合格费表与原设备，州机关定义满足，双方同日通知，残值不超未摊
theorem lightingConversion (days salvage remaining removal : Nat) (ok : salvage≤remaining) :
    (streetTariff true false false days ∧ ¬streetTariff false false false days ↔ 60≤days) ∧
    (remaining<remaining-salvage+removal ↔ salvage<removal) := by simp [streetTariff];omega

abbrev replacementPole (longApproved : Bool) (hours days months : Nat) :=
  48≤hours ∧ (if longApproved then months≤6 else days≤90)
--@ 37395 37652 | 合法旧杆替换无须重取位置命令，开工通知仍要48小时，获准商工项目预计超过一年时移旧杆限六个月 | 配电或电话公司，统一以新杆安装起算日与月，例取四整月且超90日；不把特别期限外推到其他维修
theorem poleReplacement (lead : Nat) :
    (replacementPole true lead 120 4 ∧ ¬replacementPole false lead 120 4 ↔ 48≤lead) ∧
    ¬replacementPole true 47 90 3 ∧ replacementPole false 48 90 3 := by simp [replacementPole]

abbrev plantWork (inZone vote ordinary newCustomer : Bool) :=
  inZone ∧ (ordinary ∨ newCustomer ∨ vote)
abbrev municipalBorrow (inZone vote : Bool) := inZone ∧ vote
--@ 37402 37403 37411 | 通过市营委员会取得界外设施可计厂，仍不等于配送疆域外的§40举债权；§41普通换修和新户必要设备免特别票不延及借款 | inZone为授权配送区，非地理市界，给定已采厂，vote为44章8节表决，未认一般换修可借款
theorem municipalBorrowing (inside : Bool) :
    (plantWork inside false true false ∧ ¬municipalBorrow inside false ↔ inside) ∧
    plantWork true false false true ∧ ¬plantWork true false false false ∧
    ¬municipalBorrow false true := by simp [plantWork,municipalBorrow]

abbrev bargain (dealer present agreement ratified : Bool) := dealer ∧ present ∧ agreement ∧ ratified
abbrev valuationWindow (dealer present agreement : Bool) (days : Nat) :=
  dealer ∧ present ∧ ¬agreement ∧ 150<days ∧ days≤180
--@ 37404 37405 | 既有经营者与镇协议购买仍需追认，最后票决后一百五十日未议妥且愿售才入随后三十日申请核价 | dealer为首票时照明销售、present为标的在镇内，固定持续未协议和愿售，申请不等同已经受让
theorem purchaseDeadline (d : Nat) :
    (valuationWindow true true false d ↔ 151≤d ∧ d≤180) ∧
    ¬valuationWindow true true true 151 ∧ ¬bargain true true true false ∧
    bargain true true true true := by simp [valuationWindow,bargain];omega

abbrev neighboringBuy (privateCompany purchased : Bool) := ¬privateCompany ∧ purchased
abbrev neighboringExtend (supplied publicOrder : Bool) := ¬supplied ∧ publicOrder
--@ 37407 37408 37409 | 邻镇无私营业者而已有市营供应，随厂购邻镇设施可承接原权义，不触发无供应的新延线分支 | 已依法收购本地厂，邻镇部分符合42至43，publicOrder含公告听证，原卖方权义另核
theorem neighboringRoutes (purchased : Bool) :
    (neighboringBuy false purchased ∧ ¬neighboringExtend true true ↔ purchased) ∧
    ¬neighboringBuy true true ∧ neighboringExtend false true := by
  simp [neighboringBuy,neighboringExtend]

abbrev outwardRetail (reciprocal adjacentDeal order : Bool) :=
  reciprocal ∨ adjacentDeal ∨ order
--@ 37410 37409 37444 | 市营厂区外零售通常须互开，合格邻区合意或法定命令不计区外，拒供申诉本身不等于命令 | 邻区交易固定具§47或60相应要件，经销批发另排，互开只检必要条件
theorem reciprocalSales (adjacent ordered : Bool) :
    (outwardRetail false adjacent ordered ↔ adjacent ∨ ordered) ∧
    ¬outwardRetail false false false ∧ outwardRetail true false false := by
  simp [outwardRetail]

abbrev confidentialPlant (necessary category adverse : Bool) := necessary ∧ category ∧ adverse
--@ 37413 37427 | 由§56C另设的合同文本供查，不宜只据对66章和30A明列豁免删掉；专有、必要和不利认定须合取 | 适用的委员会所签合同，比较法条明确列的对象，未裁其他保密法或实际公开范围
theorem accessReferences (adverse : Bool) (cost : Nat) :
    (5000≤cost ∧ confidentialPlant true true adverse ↔ 5000≤cost ∧ adverse) ∧
    ¬confidentialPlant false true true ∧ ¬confidentialPlant true false true := by simp [confidentialPlant]

abbrev purchaseRail (city other approved : Bool) (years : Nat) :=
  ¬city ∧ ¬other ∧ approved ∧ years≤10
abbrev railwayMeter (specified part : Bool) := specified ∧ part
--@ 37418 37419 37420 | 普通购电授权保留街车特款，无其他发配电销售者的镇须十年内并听证获准，指定交付点和系统内电表另计 | 已表决建厂且街车在镇营运，非市，不以普通合同绕过§52
theorem railwaySupply (years : Nat) (part : Bool) :
    (purchaseRail false false true years ∧ railwayMeter true part ↔ years≤10 ∧ part) ∧
    ¬purchaseRail true false true 1 ∧ ¬purchaseRail false true true 1 ∧
    ¬purchaseRail false false false 1 := by simp [purchaseRail,railwayMeter]

abbrev railFix (price method publicTravel : Bool) := (price ∨ method) ∧ publicTravel
--@ 37419 37421 | 合格街车合同届满，价格或交付方式任一不合即可申请，主管固定两项仍取决于铁路客运利益认定 | 适格镇已申请，合理通知和听证已足，未将持续供电等同原期自动续约
theorem railExtension (price method : Bool) :
    (railFix price method true ∧ ¬railFix price method false ↔ price ∨ method) ∧
    ¬railFix false false true := by simp [railFix]

abbrev townLight (n : Nat) (city : Bool) := ¬city ∧ (n=3 ∨ n=5)
abbrev waterSupport (owned operated agreed : Bool) := owned ∧ operated ∧ agreed
--@ 37419 37422 37423 | §52末句排市及随后三节，§55镇选三或五人董事可与当地自有自营水务约定支持，不能从§55推出市选举路径 | 镇已设厂，董事为当地公民，首届错开，§55A独立及城市已有机构，未由选举推服务义务
theorem boardWater (n : Nat) :
    (townLight n false ∧ waterSupport true true true ↔ n=3 ∨ n=5) ∧
    ¬townLight 3 true ∧ ¬waterSupport true false true ∧ ¬waterSupport true true false := by
  simp [townLight,waterSupport]

abbrev notifyInterest (stock bonds : Nat) (written withdrew : Bool) :=
  (100<stock ∨ 100<bonds) → written ∧ withdrew
--@ 37425 | 受任经理就任先保，另涉公司合同的利益例外界为严格超百分之一，超线后仅披露未回避不够 | 基点数为本人或一名直系家庭成员持控量，经理持该公司股份，排本人雇佣合同，written为即时书面，违法可撤不自动无效
theorem conflictBoundary (percent : Nat) :
    (notifyInterest percent 100 true false ↔ percent≤100) ∧
    notifyInterest 101 102 true true ∧ ¬notifyInterest 100 101 false true := by simp [notifyInterest]

abbrev lightRecord (amount days : Nat) (written : Bool) := 5000≤amount → written ∧ days≤7
abbrev lightAdvert (actual estimate : Nat) (urgent energy : Bool) :=
  50000≤max actual estimate ∧ ¬urgent ∧ ¬energy
--@ 37425 37426 37427 37428 | 特别法照明委员会采购设备，五千书签和一周送审计、五万实际或预计触发至少一周广告；紧急例外不自动免前两项 | 适格法定委员会，非拆分，金额为实际合同价和估价；供电合同排广告，固定公开开标及报纸合规
theorem tenderSplit (cost : Nat) :
    (¬lightRecord cost 8 true ∧ ¬lightAdvert cost cost false false ↔
      5000≤cost ∧ cost≤49999) ∧
    lightAdvert 49000 50000 false false ∧ ¬lightAdvert 50000 50000 true false ∧
    ¬lightRecord 50000 7 false ∧ ¬lightAdvert 60000 60000 false true := by
  simp [lightRecord,lightAdvert];omega

abbrev removalNotice (notice decision : Nat) := 3≤notice ∧ decision≤2
abbrev continueMember (elapsed : Nat) (appeal affirmed : Bool) :=
  elapsed≤30 ∨ (appeal ∧ ¬affirmed)
--@ 37429 | 被免任命委员听证前至少三日、后至多二日均排周日节假日，过三十日申诉期仍在任须及时上诉且未被维持 | 已具法定原因、特定书面通知，elapsed从收决定算，未审上诉期内即获法院确认
theorem removalPending (elapsed : Nat) (appeal affirmed : Bool) :
    removalNotice 3 2 ∧ ¬removalNotice 2 3 ∧
    (30<elapsed ∧ continueMember elapsed appeal affirmed ↔ 30<elapsed ∧ appeal ∧ ¬affirmed) := by
  cases appeal <;> cases affirmed <;> simp [continueMember,removalNotice] <;> omega


abbrev advanceBill (appropriated approved disallowed : Bool) := appropriated ∧ approved ∧ ¬disallowed
--@ 37424 37431 | 指定用尚未收取的部门收入支付维护费，可先行垫付并在实收后补回；仍须账单获批，拒付款项不能垫 | 普通镇无特别法，核准主体镇董，固定拒付部分，未混同年度举债
theorem billReview (approved : Bool) (receipts advance : Nat) (h : advance≤receipts) :
    (advanceBill true approved false ↔ approved) ∧ ¬advanceBill true true true ∧
    receipts-advance+advance=receipts := by simp [advanceBill];omega

abbrev ringFence (debt escrow taxes ownUse : Nat) := debt+escrow+taxes≤ownUse
--@ 37432 37433 37439 | 44章厂债资金收益、保险托管收益和认证费率实收都限厂用，前两项足额留厂仍会遗漏最后一项 | 三类分别无重叠且不可替代，ownUse仅为三项中留厂总额，不检其他专门用途
theorem restrictedReceipts (debt escrow collected : Nat) :
    (ringFence debt escrow collected (debt+escrow) ↔ collected=0) ∧
    ringFence debt escrow collected (debt+escrow+collected) := by unfold ringFence;omega

abbrev annualFunding (bonds : Bool) (expense income : Nat) := ¬bonds ∧ expense≤income
--@ 37456 37459 37430 | 合同承诺当年支付全部学费时，必需书籍实验器具实费同入本年厂费并从厂收入付，不准靠年度费用发债补 | 全额约定，当年发生，收入已扣其他年度义务，未把多年合同全计首年
theorem cadetCosts (tuition books lab : Nat) :
    (annualFunding false (tuition+books+lab) tuition ↔ books=0 ∧ lab=0) ∧
    ¬annualFunding true tuition tuition := by simp [annualFunding] <;> omega

abbrev lightCosts (other blocks : Nat) := other+3*blocks
abbrev yieldOK (net blocks : Nat) := net≤8*blocks
--@ 37411 37430 37434 | 界外合格设备也计厂值，净厂值每百默认折旧三元，扣后收益至八元；每十度中两度路灯时该项分担五分之一 | 无地水权和另核比例，计价厂值同基数，其他费用和基数取五的倍数，无特别路灯费表
theorem streetShare (other hundred net : Nat) :
    (2*lightCosts (5*other) (5*hundred))/10=other+3*hundred ∧
    (yieldOK net (5*hundred) ↔ net≤40*hundred) := by
  unfold yieldOK lightCosts;omega

abbrev effectiveChange (months day report : Nat) (published : Bool) :=
  3≤months ∧ day=1 ∧ published ∧ report≤60
abbrev belowCost (price cost : Nat) (written : Bool) := price<cost ∧ written
--@ 37434 37441 37447 | 市营厂调价间隔至少三月、月初生效、事先广告及六十日内报备分层；获准低于成本仍属部门年报披露事项 | 镇内有报纸，经理通知自定价算，漏报罚至25；已获书准不消其余义务
theorem priceReturn (m d : Nat) :
    (effectiveChange m 1 d true ↔ 3≤m ∧ d≤60) ∧ ¬effectiveChange 3 2 60 true ∧
    belowCost 90 100 true ∧ ¬belowCost 90 100 false := by simp [effectiveChange,belowCost]

--@ 37447 37627 | 镇供能年报漏交与电话年报首三十日同段罚额，镇年报被令改正而逾期后的固定日罚十五在此前三十日均较高 | 各自按真正逾期天数，改正自十五日纠正期届满另算，不计无理拒绝加罚，超过三十日按上限对比
theorem amendmentPenalty (days : Nat) :
    (lateReturn days<15*days ↔ 0<days) ∧
    (30≤days → 15*days-lateReturn days=225) := by unfold lateReturn;omega

abbrev boardRoute (town hasBoard boardVoted selectmenVoted : Bool) :=
  town ∧ (if hasBoard then boardVoted=true else selectmenVoted=true)
abbrev lienStart (accepted recorded collector owner : Bool) (late : Nat) :=
  accepted ∧ recorded ∧ collector ∧ owner ∧ 1≤late
--@ 37455 37436 37437 | 镇无照明委员会由镇董采纳留置机制，正副备案已齐、业主请求且欠费时次日生效，不始于到期当日 | 原业主同一物业，可登记债，未付未减免，排仅租户申请情形，未审第三人顺位
theorem lienActivation (day : Nat) (owner : Bool) :
    (lienStart (decide (boardRoute true false false true)) true true owner day ↔ owner ∧ 1≤day) ∧
    ¬lienStart true true false true 1 ∧ ¬boardRoute true true false true := by
  simp [lienStart,boardRoute]

abbrev successorBlock (expired successor liable : Bool) := expired ∧ successor ∧ ¬liable
abbrev securityInterest (months : Nat) := 6<months
--@ 37435 37437 | 消费者押金超过六月才入利息门，前用户留置终止后不得向无责继受人停供催旧账；设备三月违约拆除不推对新人权限 | 固定未于下一财年转税且无其他消灭，于到期年后第三年10月1日终止；仅查特别禁令和计息，实际断供另审
theorem successorLimit (months : Nat) (liable : Bool) :
    (securityInterest months ∧ successorBlock true true liable ↔ 7≤months ∧ ¬liable) ∧
    (3≤months ∧ ¬securityInterest months ↔ 3≤months ∧ months≤6) := by
  simp [securityInterest,successorBlock];omega

abbrev commitCharge (exempt : Bool) (base charge : Nat) := if exempt then charge else base+charge
abbrev abatement (filed cap assessed due : Nat) := filed≤cap ∧ due<assessed
--@ 37438 37439 37440 | 免税地留置未付本费本身作为税，仍适用相应利息及拟制税期内超额减免路径 | 准备税册时留置有效且未转，申请人为业主、董事会已认正当应缴额，减额幅度另议
theorem exemptParcel (base fee due filed deadline : Nat) :
    commitCharge false base fee-commitCharge true base fee=base ∧
    (abatement filed deadline (commitCharge true base fee) due ↔ filed≤deadline ∧ due<fee) := by
  simp [commitCharge,abatement]

abbrev serviceCondition (assessment paid order : Bool) := (assessment=true → paid=true) ∧ order
--@ 37444 37445 | 合法公平设施分摊不强制缴纳却可作供给先决条件，选择支付仍不能代主管强供命令 | 分开镇对付款条件与申请人要求强供两项，命令与收费无抵触，不推收到命令后仍可拒绝
theorem optionalAssessment (paid ordered : Bool) :
    (serviceCondition true paid ordered ↔ paid ∧ ordered) ∧
    ¬serviceCondition true true false ∧ serviceCondition false false true := by simp [serviceCondition]

abbrev townBylaw (applicable : Bool) (penalty : Nat) := applicable ∧ penalty≤50
--@ 37446 37449 37450 37454 | 特别法授权的镇营天然气厂在适用范围内仍受章及自身条例，防事故市镇条例罚额上限五十 | 厂含燃气设备，四项适用性均固定且特别法无相反规定，不论独立州罚则
theorem gasBylaw (fine : Nat) :
    (townBylaw true fine ∧ ¬townBylaw false fine ↔ fine≤50) ∧ ¬townBylaw true 51 :=
  by simp [townBylaw]

abbrev plantSale (abandon approved votes : Bool) := approved ∧ (abandon=true → votes=true)
abbrev protectGrant (pending violation : Bool) := pending ∧ ¬violation
abbrev enforcement (department : Bool) (taxpayers : Nat) := department ∨ 20≤taxpayers
--@ 37451 37452 37453 37397 | 设厂表决程序中无违反则保留原特许，弃供出售重走镇双票且另需主管认可；二十纳税居民可请法院制止违法出售 | 主站或主要设施在镇，镇双票间隔及程序已核，主管认定不减供应与符合公益，司法申请非自动禁令
theorem abandonSale (taxpayers : Nat) :
    protectGrant true false ∧ ¬protectGrant true true ∧
    ¬plantSale true true (decide (townVotes 14)) ∧
    plantSale false true false ∧ ¬plantSale false false true ∧
    (enforcement false taxpayers ↔ 20≤taxpayers) := by
  simp [protectGrant,plantSale,townVotes,enforcement]

abbrev cadetPanel (members educators days : Nat) (manager : Bool) :=
  5≤members ∧ members≤7 ∧ 2≤educators ∧ 21≤days ∧ manager
abbrev admittedEngineer (age : Nat) (listExists : Bool) := 17≤age ∧ age≤25 ∧ ¬listExists
--@ 37455 37456 37457 | 经理加至少两位本地合格教育者须在五至七人委员会内，提前三周公告；合格申请人仍因签约时有可用公职名单受阻 | 经理与教育者不同，申请和签约同年龄，有高中及工程录取，未成年父母书同意，不把通过条件当获选
theorem cadetScreen (age : Nat) :
    cadetPanel 5 2 21 true ∧ ¬cadetPanel 7 1 21 true ∧ ¬cadetPanel 8 3 21 true ∧
    (admittedEngineer age false ∧ ¬admittedEngineer age true ↔ 17≤age ∧ age≤25) := by
  simp [cadetPanel,admittedEngineer]

abbrev graduateComplete (required active credited : Nat) :=
  required≤60 ∧ required≤active+credited
abbrev creditedWork (permanent paid study : Bool) := permanent ∧ paid ∧ ¬study
--@ 37455 37456 37458 | 学员毕业实训最长五年，获准军役抵月可使到期资格改变；毕业前轮训转正式全职补费可计，纯在校不可计 | 以整月算履约，服役信用系董事裁量已给，不替退休缴款；两阶段均不受公职法，毕业实训另常规扣退休款
theorem cadetCredit (worked credit : Nat) (paid : Bool) :
    (graduateComplete 60 worked credit ∧ ¬graduateComplete 60 worked 0 ↔
      worked<60 ∧ 60≤worked+credit) ∧
    (creditedWork true paid false ∧ ¬creditedWork true paid true ↔ paid) ∧
    ¬graduateComplete 61 61 0 := by simp [graduateComplete,creditedWork];omega


abbrev wayRepair (damage caused warned : Bool) := damage ∧ caused ∧ warned
--@ 37484 37490 37518 | 镇已有燃气经营者时新铺管书准仍需听证，获准不免修复也不免镇追偿；追偿另须原案合理答辩通知 | 因施工公共道路缺陷已判镇赔且公司负责，追偿含双方可税讼费，不把获准当损害成立
theorem gasStreet (hearing warned : Bool) :
    (digStreet true true true true hearing ∧ wayRepair true true warned ↔ hearing ∧ warned) ∧
    ¬wayRepair true true false := by simp [digStreet,wayRepair]

--@ 37485 37673 | 跨市燃气与电力均有拒绝或三月未准的上提门，但无相邻两地已获且接受时，仅电力条款另列沿线多数 | 新电线取2026年3月1日后；五地中三地、必要公益及程序已足，天然气仍向部门
theorem secondLocation (yes : Nat) (adj : Bool) :
    (escalation false 3 ∧ localSupport adj yes 5 ∧ ¬adj ↔ 3≤yes ∧ ¬adj) ∧
    ¬escalation false 2 := by cases adj <;> simp [escalation,localSupport] <;> omega

abbrev authorizedLine (covered follows : Bool) := covered ∧ follows
--@ 37486 37644 37652 | 电力建线一般转引166章，越过普通共同新建设施的七日及证明要求不能据§71获得授权 | 普通两公司、非铁路，未受本章者仅此处既不授权亦不禁止
theorem transmissionReference (days : Nat) :
    (authorizedLine true (decide (publicOrder true days 2 true true)) ↔ 7≤days) ∧
    ¬authorizedLine false true ∧ ¬publicLine true true false := by
  simp [authorizedLine,publicOrder,publicLine]

abbrev survey (board registered : Bool) (days : Nat) :=
  board ∧ registered ∧ 5≤days
abbrev condemnation (allTowns : Bool) (hearings : Nat) := allTowns ∧ 1≤hearings
--@ 37488 37495 37494 | 2026年3月后天然气管道调查转用电力条，选址委员会授权及挂号至少五日。征收另需每镇通知、至少一地听证，不能互代 | 合格管道公司，土地调查在先、依法提出征收图，调查损害另赔，不推至少一场就必须准
theorem pipelineSurvey (days : Nat) (allTowns : Bool) :
    (survey true true days ∧ condemnation allTowns 1 ↔ 5≤days ∧ allTowns) ∧
    ¬survey true false 5 ∧ ¬condemnation true 0 ∧ ¬condemnation false 3 := by simp [survey,condemnation]

abbrev railCross (agreed regulator support : Bool) := (agreed ∨ regulator) ∧ (support=true → agreed=true)
--@ 37489 37494 | 在私地铁路位置敷设管线可协议不成取主管同意，但设新杆塔须铁路方同意 | 2026年后§75C末段转引§73，主管已定措施及补偿，既有合法设施另论
theorem railConsent (support : Bool) :
    (railCross false true support ↔ ¬support) ∧ railCross true false true ∧
    ¬railCross false false false := by simp [railCross]

abbrev relaxedMeter (external rule approved : Bool) := external ∧ rule ∧ approved
abbrev pipeRule (necessary consistent consistentFed : Bool) :=
  necessary ∧ consistent ∧ consistentFed
--@ 37492 37496 37503 | 一般规章权受必要及章内一致所限，管线安全另须与联邦法规则一致；户外表放宽另须有规则和批准 | 分立对象分别审，气表安装更换、天然气管道，未认所有燃气表受管线条款
theorem safetyRules (fed approved : Bool) :
    (pipeRule true true fed ∧ relaxedMeter true true approved ↔ fed ∧ approved) ∧
    ¬pipeRule true false true ∧ ¬relaxedMeter true false true := by simp [pipeRule,relaxedMeter]

abbrev applicantPipeline (fed state : Bool) := fed ∨ state
abbrev pipelineStatus (qualified certified filed : Bool) := qualified ∨ (certified ∧ filed)
--@ 37493 37499 | 申请联邦证或提州请已足处理许可的拟制地位，不足一般公司资格；联邦证发出仍须交认证副本 | 州内管道意图明确、qualified为州内组织听证认定通过，许可可另附生效条件
theorem provisionalStatus (issued filed : Bool) :
    (applicantPipeline true false ∧ ¬pipelineStatus false issued filed ↔ ¬issued ∨ ¬filed) ∧
    applicantPipeline false true ∧ pipelineStatus true false false := by
  cases issued <;> simp [applicantPipeline,pipelineStatus]

abbrev restoreSoil (owns agreement : Bool) := ¬owns ∧ ¬agreement
abbrev exactMap (owns requested : Bool) := ¬owns ∧ requested
--@ 37497 37498 | 新铺地下管无所有权但有约定时，六十日复原专项门排出，六十日标记和书面请求后三十日交图仍在 | 75F按无所有权也无约束协议理解，非维修，假设第40日请求，交图可到70日，标记不因此延期
theorem pipeSurface (agreement : Bool) (day : Nat) :
    (exactMap false true ∧ ¬restoreSoil false agreement ↔ agreement) ∧
    (60<day ∧ day≤40+30 ↔ 61≤day ∧ day≤70) ∧ ¬exactMap false false := by
  simp [exactMap,restoreSoil];omega

abbrev highMain (residential : Bool) (pressure : Nat) := ¬residential ∧ 200<pressure
abbrev noticeSystem (normal weekend holiday : Bool) := normal ∧ ¬weekend ∧ ¬holiday
--@ 37502 37504 | 高压主管上道路施工门为表压严格超200且非住宅车道，地下防损系统受理时间另按营业日；一项不改变另一项 | 固定已有82章应通知作业，法定最低开办时间，不推周末可免通知
theorem noticeHours (p : Nat) (holiday : Bool) :
    (highMain false p ∧ noticeSystem true false holiday ↔ 200<p ∧ ¬holiday) ∧
    ¬highMain true 201 ∧ ¬noticeSystem true true false := by simp [highMain,noticeSystem]

abbrev generalPower (producer : Bool) := ¬producer
abbrev writtenViolation (law order : Bool) := law ∨ order
abbrev equityOrder (lawful petition : Bool) := lawful ∧ petition
--@ 37500 37506 37507 | 一般燃气电力监管排替代能源生产者；普通配电商违反合法命令须双向通知，主管申请衡平执行另有管辖条件 | 非例外普通主体，双向为给公司和总检察长，未把发通知当已经起诉
theorem complianceProceeding (petition : Bool) :
    ¬generalPower true ∧ generalPower false ∧
    (writtenViolation false true ∧ ¬equityOrder true petition ↔ ¬petition) ∧
    ¬equityOrder false true := by simp [generalPower,writtenViolation,equityOrder]

abbrev reviewAffiliate (controls effect : Bool) := controls ∧ effect
abbrev servicePenalty (controls : Bool) (days : Nat) := if controls then 5*(days-10) else 0
--@ 37501 37515 37516 | 同控服务合同不论是否影响运营，满十日未报有每日五元；§76A特定监督还要求影响运营 | 新签付费服务协议未交，书面或口头均计，持续不报，未推每案必追加为当事人
theorem serviceAffiliation (d : Nat) (affects : Bool) :
    (0<servicePenalty (decide (affiliated false false true false)) d ∧
      ¬reviewAffiliate true affects ↔ 10<d ∧ ¬affects) ∧ servicePenalty true 13=15 := by
  simp [servicePenalty,affiliated,reviewAffiliate];omega

abbrev limitedBooks (minor complete energy : Bool) := energy ∧ (minor ∨ complete)
abbrev plantRecord (required delivered : Bool) := required=true → delivered=true
--@ 37509 37510 37511 37512 | 制造商燃电业务占次要时账目和年报均限相关业务，仍须保留主管要求的厂务记录；企业另获异地存书许可不消检查 | 前段为兼营制造商，另取普通电业存账与检查分别判断，不扩张地点例外
theorem manufacturingBooks (minor : Bool) :
    (limitedBooks minor false true ↔ minor) ∧ ¬limitedBooks true true false ∧
    ¬plantRecord true false := by simp [limitedBooks,plantRecord]

abbrev officeInspection (elsewhere approved accessible : Bool) :=
  (elsewhere=true → approved=true) ∧ accessible
abbrev employeeDisclosure (dept court statute : Bool) := dept ∨ court ∨ statute
--@ 37509 37515 | 允许异地账簿不消授权检查权，检查人员取得信息后无部门指令、法院指令或法律授权不得泄露 | 给定合理时段与有权调查，异地仅指账簿，厂址镇办事处另保留
theorem informationAccess (access : Bool) :
    (officeInspection true true access ∧ ¬employeeDisclosure false false false ↔ access) ∧
    ¬officeInspection true false true ∧ employeeDisclosure false true false := by
  simp [officeInspection,employeeDisclosure]

abbrev accountsSigned (annual : Bool) (n signed : Nat) (officers : Bool) :=
  officers ∧ (annual=true → n<2*signed)
--@ 37512 37514 37513 37505 | 公司摘要与正报均须两职签誓，仅正报另要多数董事；摘要漏报仍适用分段罚。主管可酌摘录但主要人员姓名地址保留 | 法定副职可签，正报和摘要分开，固定一处摘要逾期16日，不计额外罚，未把签名缺陷直接视为漏报
theorem reportSignatures (n signed : Nat) :
    (accountsSigned false n signed true ∧ ¬accountsSigned true n signed true ↔ 2*signed≤n) ∧
    ¬accountsSigned false n n false ∧ lateReturn 16=85 := by
  simp [accountsSigned,lateReturn]

abbrev responseHours (assessment : Nat) := min 24 assessment
abbrev denyRecovery (failed material causal : Bool) := failed ∧ material ∧ causal
--@ 37517 | 应急更新自评损完成和24小时较早者开始，超过24小时完工不直接触发成本拒偿，仍需未落实计划、因果和实质延长 | 投资者所有配电商，应急事件及听证调查事实固定，拒偿为裁量，未将向地方漏报500与向州每日500混同
theorem outageCause (a : Nat) (causal : Bool) :
    (responseHours a=24 ↔ 24≤a) ∧
    (denyRecovery true true causal ↔ causal) ∧ ¬denyRecovery true false true := by
  simp [responseHours,denyRecovery];omega

abbrev earlierElectric (existing railway consent : Bool) :=
  existing ∧ ¬railway ∧ ¬consent
abbrev bulkEnforcement (sole signed applicant : Bool) := sole ∧ signed ∧ applicant
--@ 37519 37521 37527 37528 | 既有供电地另一企业架线通常须听证同意，街车热动力例外；仅大宗供电可另加条件并由指定申请人请求执行，获授权跨镇市营同享相关权利 | 既有者为跨镇获准的市营，申请人限主管或当地市长镇董，签发有效且当地销售，未论独立供电义务
theorem bulkConditions (railway : Bool) :
    (earlierElectric true railway false ↔ ¬railway) ∧ bulkEnforcement true true true ∧
    ¬bulkEnforcement false true true ∧ ¬bulkEnforcement true true false := by
  simp [earlierElectric,bulkEnforcement]

abbrev bulkGas (loss hearing : Bool) := ¬loss ∧ hearing
--@ 37530 37518 | 主管受理大宗燃气拒供请求不排永久亏损禁令；即使可命供气，在营镇新铺管地点仍需另得听证同意 | 固定书请、合理价格与出示理由通知，既有另一经营者，主管仅可为之
theorem gasOrder (loss localConsent : Bool) :
    (bulkGas loss true ∧ ¬digStreet localConsent true true true true ↔ ¬loss ∧ ¬localConsent) ∧
    ¬bulkGas true true := by simp [bulkGas,digStreet]

abbrev gridSchedule (lead review : Nat) := 150≤lead ∧ review+70≤lead
--@ 37531 37532 | 电网更新计划最晚提前150日送咨询会，须留70日返还，恰在最晚送时会审至多80日；早送可长于80日 | 五年周期，返还带建议，主管七个月内可准、修准或拒，未将建议当批准
theorem advisoryDays (d : Nat) :
    (gridSchedule 150 d ↔ d≤80) ∧ gridSchedule 151 81 ∧ ¬gridSchedule 149 70 := by
  unfold gridSchedule;omega

--@ 37532 | 咨询会十三个任命席若含十二类各一且每电企一名无票者也算在内，恰容一家。另列无票者会留下一个未按十二类定位的席位 | 仅检不同人占不同席的两种句法，不认定实有企业数、任命无效或官方人数错误
theorem advisorySeats (companies : Nat) :
    (12+companies=13 ↔ companies=1) ∧ (13-12:Nat)=1 ∧ 12+3>13 := by omega


abbrev gasMisconduct (dissent everYes : Bool) := ¬(dissent ∧ ¬everYes)
--@ 37292 37308 37699 37625 | 同为违法股票凭证，燃电董事免责须事前异议且从未赞成，电信为事前异议或缺席且从未赞成，前者可追而后者免责恰有两种模式 | 两类本州公司分别发行未批准的违法凭证，异议已书面交书记且能证明，everYes含此前投票，不假定与最后缺席互斥
theorem directorDifference (dissent absent everYes : Bool) :
    (gasMisconduct dissent everYes ∧ ¬directorPenalty true dissent absent everYes ↔
      (dissent ∧ everYes) ∨ (¬dissent ∧ absent ∧ ¬everYes)) ∧
    (directorPenalty true dissent absent everYes → gasMisconduct dissent everYes) := by
  cases dissent <;> cases absent <;> cases everYes <;> decide

abbrev equityAuthorization (yes total : Nat) (consent : Bool) :=
  total<2*yes ∧ consent
abbrev stockNotice (converted : Bool) (d : Nat) := ¬converted ∧ 30<d
abbrev opening (paid filed : Bool) := paid ∧ filed
--@ 37331 37277 37379 | 过半授权且获准的可转债转股免普通末期收款后三十日通知；初始资本虽缴足却不能借通知期在备案前开业 | 普通新公司初发和后续转股分开，paid含核准部分缴付，转换条件已满足
theorem capitalOpening (votes d : Nat) :
    (equityAuthorization votes 100 true ∧ stockNotice false d ∧ ¬stockNotice true d ↔
      51≤votes ∧ 31≤d) ∧ ¬opening true false ∧ ¬stockNotice false 30 := by
  simp [equityAuthorization,stockNotice,opening];omega

abbrev mortgage (direct authorized board : Bool) := direct ∨ (authorized ∧ board)
abbrev priorBond (principal pledged : Nat) (consent : Bool) := pledged≤principal ∧ consent
--@ 37332 37344 37345 37357 | 整体抵押与优先留置债均须股东多数直接表决或授权董事，后者另需核准、额度不超被保本金，且排§15邀标限制 | 固定合法召集，优先留置发行作担保且按14审查，排§15不扩及普通债
theorem priorSecurity (n : Nat) :
    mortgage false true true ∧ ¬mortgage false false true ∧
    (priorBond 2000000 n true ↔ n≤2000000) ∧ ¬priorBond 2000000 100 false := by
  simp [mortgage,priorBond]

abbrev competitive (months face : Nat) (exempt : Bool) :=
  60<months ∧ 1000000<face ∧ ¬exempt
abbrev discountedDebt (months : Nat) (below authorized : Bool) :=
  12<months ∧ below ∧ ¬authorized
--@ 37345 37357 37360 | 普通票据超一年折价发行须获例外许可，超过五年且面额超百万才另触发邀标，两金额期限均严格 | 主管监督，非股非13A，无听证豁免，折价许可按14记录并摊销，整月
theorem securityClocks (m : Nat) :
    (discountedDebt m true false ∧ ¬competitive m 1000001 false ↔ 13≤m ∧ m≤60) ∧
    ¬competitive 61 1000000 false ∧ ¬competitive 61 1000001 true ∧
    ¬discountedDebt 61 true true := by simp [competitive,discountedDebt];omega

abbrev impairment (stock debt value : Nat) := stock+debt-value
abbrev depreciationUse (plant further : Bool) := plant ∨ further
--@ 37361 37362 37363 | 核准发行时资本受损，要求先减资本额不得超缺口；折旧不足另须分账无进一步命令不许普通修理，违反16命令的经理明知另查 | value已含法定资产；仅示先减上界，未把16A全部义务移入17刑罚
theorem deficientCapital (value requested : Nat) :
    (0<requested ∧ requested≤impairment 300 200 value ↔
      0<requested ∧ requested+value≤500) ∧
    ¬depreciationUse false false ∧ depreciationUse false true ∧ ¬officers true false := by
  simp [impairment,depreciationUse,officers];omega

abbrev loans (special rules written : Bool) := special ∨ rules ∨ written
--@ 37364 37579 | 附加适用于市营电业的贷款审查在仍持池设施或章债未清时延续，规则内与书准为替代；特定工业开发批发商例外另审 | 曾依章取得设施权益，仅论§9补入的17A，不从排出推出无限贷款权
theorem poolLoans (hold debt rules : Bool) :
    ((hold ∨ debt) ∧ ¬loans false rules false ↔ (hold ∨ debt) ∧ ¬rules) ∧
    loans false false true ∧ loans true false false := by simp [loans]

abbrev stockSale (par price paid : Nat) (special : Bool) := (par≤price ∨ special) ∧ price≤paid
--@ 37292 37365 37366 | 未发普通股如获主管批准折价，按核定价格现金先缴可比一概用票面多过一段 | 非原始实物出资，固定主管无法平价售出判断、表决和摊销要求，非拍卖
theorem approvedDiscount (paid : Nat) :
    (stockSale 100 85 paid true ∧ ¬stockSale 100 100 paid false ↔ 85≤paid ∧ paid≤99) ∧
    ¬stockSale 100 85 100 false := by simp [stockSale];omega

abbrev depositRule (listed maturity proceeds : Bool) (days : Nat) :=
  listed ∨ (days≤60 ∧ (maturity ∨ proceeds))
--@ 37381 37380 | 未列银行的短存例外需六十日内且为期间到期债务或出售证券所得；受托经营厂务不能因可存款免议会授权 | 同一企业两类行为分别适用，固定无明示替代授权
theorem separateAuthorities (d : Nat) (statute : Bool) :
    (depositRule false true false d ∧ ¬statute ↔ d≤60 ∧ ¬statute) ∧
    ¬depositRule false false false 1 ∧ depositRule false false true 60 := by simp [depositRule]

abbrev validProxy (age : Nat) (adjourned opposed : Bool) := age≤6 ∧ ¬adjourned ∧ ¬opposed
abbrev voteSeparate (first second : Nat) := 200≤3*first ∧ 200≤3*second
--@ 37382 37383 37522 37524 | 联名股一人已签代理仍受六个月、散会和书面异议限制；受损类有独投权时合票可误放六十与八十 | 两类各一百、重述并加§8A修改，有独投权及实质不利，章程拟合票，固定一股一票
theorem classProtection (months : Nat) :
    (validProxy months false false ↔ months≤6) ∧ ¬validProxy 6 false true ∧
    ¬validProxy 6 true false ∧ 400≤3*(60+80) ∧ ¬voteSeparate 60 80 := by
  simp [validProxy,voteSeparate]

abbrev voteMajor (a b : Nat) := 100<2*a ∧ 100<2*b
abbrev parChange (newValue original days : Nat) := newValue≤original ∧ days≤30
--@ 37508 37522 37524 | 仅票面变更与变更经营项目的各类门槛不同。两类各百且票数相同，五十一至六十六之间仅过前者，放入重述也不降后者门槛 | 无更严或合并表决，票面总额不得增加且期限内申请并获准，非纯重述
theorem voteBand (n : Nat) :
    (voteMajor n n ∧ ¬voteSeparate n n ↔ 51≤n ∧ n≤66) ∧
    parChange 100 100 30 ∧ ¬parChange 101 100 30 ∧ ¬parChange 100 100 31 := by
  simp [voteMajor,voteSeparate,parChange];omega

abbrev charterDeadline (approval : Nat) := max 60 (approval+30)
abbrev refiled (approved paid : Bool) (effectiveDelay : Nat) := approved ∧ paid ∧ effectiveDelay≤30
--@ 37523 37524 37391 37416 | 修改及重述提交期限取表决后六十与必要批准后三十的较晚日，批准在第31日后才延出；重述纳修改另加费、指定延生效至多三十 | 以表决日为零，必要批准非此前，完整文件获州务卿认可且缴清，延生效日依表决
theorem charterDelay (d base fee : Nat) :
    (60<charterDeadline d ↔ 30<d) ∧ (base<base+fee ↔ 0<fee) ∧
    refiled true true 30 ∧ ¬refiled true true 31 ∧ ¬refiled true false 0 := by
  simp [charterDeadline,refiled];omega

abbrev confirmed (special certificate filed : Bool) := special ∧ certificate ∧ filed
--@ 37525 37386 37391 | 纠正瑕疵程序要特别会确认、有证书并备案，适用另核费用。高管变动证书无此项费但副本仍须立即报 | 限条文可补程序，不免其他备案费，假定适格署名和证明内容
theorem correctedActs (filed : Bool) (fee : Nat) :
    (confirmed true true filed ↔ filed) ∧ ¬confirmed true false true ∧
    (0<fee ↔ (0:Nat)≠fee) := by simp [confirmed];omega

abbrev hydroMax (common pref : Nat) := pref≤2*common
--@ 37526 37443 | 水电公司专项可批优先股两倍上限不代表创设章程普通股加适用溢价上限；固定普通一千无溢价两测试的差额带 | 分别比较设立条款及后续发行专项限度，未判两者同一阶段竞合优先顺序
theorem hydroPreferred (n : Nat) :
    (hydroMax 1000 n ∧ ¬articleGate 1 1000 n 0 ↔ 1000<n ∧ n≤2000) := by
  simp [hydroMax,articleGate];omega

abbrev statusName (found days : Nat) := 100*(days-found)
abbrev gasStock (home principal : Bool) (share : Nat) := share≤10 ∨ (home ∧ principal)
--@ 37384 37389 | 设厂当地公司持股超百分之十须本州公司且主营业地也在州内才有此例外。持股不消误导名称认定后按日没收 | 整百分比，拟供照明燃气；名称由主管认定误导，found为认定前日数，按日或部分日
theorem holdingLimit (n d : Nat) :
    (gasStock true true n ∧ ¬gasStock true false n ↔ 10<n) ∧
    statusName 3 (3+d)=100*d := by simp [gasStock,statusName]

abbrev gasExtension (authorized hearing climate stranded alternatives : Bool) :=
  authorized ∧ hearing ∧ climate ∧ stranded ∧ alternatives
--@ 37387 37388 37518 | 特别法设燃气公司跨镇经营仍审公告听证及三项考量，已有在营者时另需道路同意 | 固定合理及公共利益审查，替代服务考量含成本，未要求一定有替代服务
theorem otherTown (reviewed consent : Bool) :
    (gasExtension true true true true reviewed ∧ digStreet consent true true true true ↔
      reviewed ∧ consent) ∧ ¬gasExtension true true false true true := by simp [gasExtension,digStreet]

abbrev advertisement (promotion political conservation mandated emergency : Bool) :=
  (promotion ∨ political) ∧ ¬(conservation ∨ mandated ∨ emergency)
--@ 37392 | 宣传或政治广告禁止直接间接转嫁，但节能、法定或安全紧急通知排出该定义；忽略排除会扩大禁令 | 假定商业媒介广发，非招聘、费表或另列例外，不从定义排出推必回收
theorem politicalException (c r e : Bool) :
    (¬advertisement true true c r e ↔ c ∨ r ∨ e) ∧ advertisement true false false false false := by
  cases c <;> cases r <;> simp [advertisement]


abbrev eachClass (p q : Nat) := 3*p≥2*60 ∧ 3*q≥2*30
abbrev combineGas (pair hearing : Bool) (p q : Nat) := ¬pair ∧ hearing ∧ eachClass p q
--@ 37547 37280 | 两类各六十及三十股，合计三分之二未必逐类通过。即使全票且部门认定公共利益，本段不授权指定波士顿两公司合并 | §96(b)限本州有表决权股份，其余公司条件固定满足，非蒸汽或批发发电等特例
theorem separateVotes (p q : Nat) :
    (combineGas false true p q ↔ 40≤p ∧ 20≤q) ∧
    ¬combineGas true true 60 30 ∧ (3*(50+10)≥2*90 ∧ ¬combineGas false true 50 10) := by
  simp [combineGas,eachClass];omega

abbrev considerSale (value plant days : Nat) :=
  50000<value ∧ value≤200000 ∧ 10*value>plant ∧ 45≤days
--@ 37548 | 按账面净厂值一百五十万美元，需多数票兼书面预告的交集；预告恰四十五天时可提前十五天发暂停令的最迟时点 | §97实际连接的合格电力财产，固定其余电力公司无更低门槛。暂停为裁量，超过二十万另有强制审批
theorem plantVote (v d : Nat) :
    (considerSale v 1500000 45 ↔ 150000<v ∧ v≤200000) ∧ (d+15≤45 ↔ d≤30) := by
  unfold considerSale;omega

abbrev transferredRight (applicable lawful : Bool) := applicable ∧ lawful
--@ 37548 37549 | 购买方可承继适用权利，但不得因购买行使本章不许电力公司行使的特许权；限制及义务按适用性承接 | 只审§97首种交易在州内的行使，未判断其他授权
theorem inheritedFranchise (useful : Bool) :
    (transferredRight useful true ∧ ¬transferredRight useful false ↔ useful) := by simp [transferredRight]

abbrev keptSums (stock debt : Nat) := stock≤120 ∧ debt≤80
--@ 37550 | 合并前合计股本一百二十、债八十，合并不改变两项总和时，两项各不增当且仅当逐项不变 | 仅因合并产生的净变动，另核增发或交换审批
theorem cannotOffset (s d : Nat) (h : s+d=200) : keptSums s d ↔ s=120 ∧ d=80 := by unfold keptSums;omega

abbrev dealApproval (dual vote approval : Bool) (months : Nat) := dual ∧ vote ∧ approval ∧ months≤4
--@ 37278 37279 | 双业公司将电力或燃气一端资产出售，及时申请与部门批准分别必要；在第四月有批准而迟一月者失及时性 | 取§100、§101路径，授权表决同日，§§96、98、99其他适用条件另满足
theorem splitAssets (m : Nat) :
    (dealApproval true true true m ∧ ¬dealApproval true true true (m+1) ↔ m=4) ∧
    ¬dealApproval true true false 1 := by simp [dealApproval];omega

abbrev fileSchedule (v o f e r : Nat) := f≤max v o+60 ∧ e≤f+30 ∧ r≤e+20
--@ 37281 | 以表决与命令最晚者为零，合并文件提交即备案，延后生效再登记物权地副本，最迟一百一十日可达 | 未放弃协议，三时点有序，登记地区有不动产，非主张满一百一十日可补先前逾期
theorem deedDeadline (v o f e r : Nat) (h : fileSchedule v o f e r) :
    r≤max v o+110 ∧ fileSchedule v o (max v o+60) (max v o+90) (max v o+110) := by
  unfold fileSchedule at *;omega

abbrev deedDoc (copy paid issued : Bool) (lag : Nat) := lag≤20 ∧ (copy ∨ (paid ∧ issued))
--@ 37281 37282 | 原认证副本缺失时得以缴费获发的州务卿证书替代，只有缴费不足以备案 | 假定本路径§102B证书均由正常缴费取得，年定费用，效日起算
theorem substituteProof (paid cert : Bool) (d : Nat) :
    (deedDoc false paid cert d ↔ d≤20 ∧ paid ∧ cert) ∧ deedDoc true false false 20 := by simp [deedDoc]

--@ 37551 | 共有水库放弃分割二十五年，若可用于电力事业期限更短则超出本条期间保护 | 州内按份共有，期间同步起始，不推无效
theorem partitionWaiver (t : Nat) : (¬25≤t ↔ t≤24) := by omega

abbrev specifyPurpose (shares yes clients : Nat) (approved : Bool) :=
  2*shares≤3*yes ∧ 2≤clients ∧ approved
--@ 37552 | 已组建电力公司事后限定目的，九十一计票额及两家指定公司需六十一票并获部门批准 | 合格州内或毗邻州照明动力企业，依法召集，非直接判断某笔销售
theorem purposeVote (n : Nat) :
    (specifyPurpose 91 n 2 true ↔ 61≤n) ∧ ¬specifyPurpose 91 91 1 true := by
  simp [specifyPurpose];omega

abbrev certificateRule (y m day : Nat) :=
  1973<y ∨ (y=1973 ∧ (10<m ∨ (m=10 ∧ 1<day)))
--@ 37401 | 156B章§27(b)(c)对一九七三年十月首日发出证书不适用，首日之后始跨过界点 | 仅核准用条款日期条件，给定有效公历日期
theorem octoberIssue (d : Nat) : certificateRule 1973 10 d ↔ 2≤d := by unfold certificateRule;omega

abbrev gasRefund (reduced costBased pipe hearing : Bool) := hearing ∧ ((reduced ∧ costBased) ∨ pipe)
--@ 37541 | 即使费率不基于后降成本，若已有联邦命令且收到管道公司退款，仍可另走听证后裁量退款 | 沿用原文机构称谓和程序，含通知、动议或投诉，首路仅取令后期间实际退款
theorem refundRoutes (p : Bool) :
    (gasRefund true false p true ↔ p) ∧ ¬gasRefund true true true false := by simp [gasRefund]

abbrev fuelHearing (published heard result : Nat) := published+7≤heard ∧ heard≤14 ∧ result≤heard+30
--@ 37542 | 燃料费方案的十四日内听证与至少七日前登报推出最迟第七日报纸通知和第四十四日决定，末日决定迫使第十四日开听 | 普通分支，排除(a)例外，以申请日零点，尚须即行安排公告并具体批准
theorem hearingLag (p h d : Nat) (ok : fuelHearing p h d) :
    p≤7 ∧ d≤44 ∧ (d=44 → h=14) := by unfold fuelHearing at ok;omega


abbrev inferMeter (business residential : Bool) (days reads : Nat) :=
  business ∧ ¬residential ∧ (31≤days ∨ 1≤reads)
--@ 37325 37327 | 燃气和电表的初步证据规则，以三十一日或首次抄表较早者为准，误取两项齐备漏两片，住宅用户排出 | 仅适用商业工业主体且当时经该表供给，已证条文所述设备异常，非推有罪，不排其他合格证据
theorem firstReading (d r : Nat) :
    (inferMeter true false d r ∧ ¬(31≤d ∧ 1≤r) ↔ (d<31 ∧ 1≤r) ∨ (31≤d ∧ r=0)) ∧
    ¬inferMeter true true d r := by simp [inferMeter];omega

abbrev excessRecovery (damages : Nat) := max (3*damages) 1000 - damages
abbrev publicPart (plant : Bool) (d : Nat) := if plant then 0 else excessRecovery d
--@ 37328 | 故意违法干扰使供方受损，超实际损失部分在三百三十三和三百三十四整美元处转式；市营照明厂起诉时超额也归厂 | 无其他损失，d含能源及设备修复替换，不从初步证据推主观
theorem meterSurplus (d : Nat) :
    (publicPart false d=2*d ↔ 334≤d) ∧
    (publicPart false d=1000-d ↔ d≤333) ∧ publicPart true d=0 := by
  simp [publicPart,excessRecovery];omega

abbrev entryPretense (falseRole accessPurpose : Bool) (jailMonths fine : Nat) :=
  falseRole ∧ accessPurpose ∧ jailMonths≤24 ∧ fine≤1000
--@ 37326 37325 37327 | 假冒燃电职员以进入场所为目的，最高监禁比条列两种仪表犯罪高一年；刑期与罚金可并用 | 比较各罪各自成立时月数和美元上界，假冒未要求实际入内，不累计
theorem upperSentences (m : Nat) :
    (entryPretense true true m 1000 ∧ ¬(m≤12 ∧ 1000≤1000) ↔ 13≤m ∧ m≤24) ∧
    ¬entryPretense true false 1 1 := by simp [entryPretense];omega

abbrev guaranteeViolation (months : Nat) (paid reported : Bool) := ¬reported ∨ (6<months ∧ ¬paid)
--@ 37329 | 持保证金逾六月才触发年度付息，已完整申报但未付息者首个整月界点为七；少报另可罚 | 享街道特许并使用者，保证金系预防欠费，假定本期已到报告与适用付息日，罚额一百至五百
theorem guaranteeMonths (m : Nat) :
    (guaranteeViolation m false true ↔ 7≤m) ∧ guaranteeViolation 12 true false := by
  simp [guaranteeViolation];omega

abbrev startTrust (members assets limit : Nat) (authorized executed : Bool) :=
  2≤members ∧ (if authorized then limit else 250000)≤assets ∧ executed
--@ 37330 37333 37334 | 两个合格参与者签适格信托，保险专员依申请把余额改定二十万，放宽带恰为二十万至未满二十五万 | 市营电力部门经董事会投票，受托人已申请。未批准则不变，不排提高额度
theorem alternateBalance (v : Nat) :
    (startTrust 2 v 200000 true true ∧ ¬startTrust 2 v 200000 false true ↔
      200000≤v ∧ v<250000) ∧ ¬startTrust 1 v 1 true true := by simp [startTrust]

abbrev inForceGate (file elapsed : Nat) := file≤60 ∧ file≤elapsed
--@ 37333 37335 | 一般保险豁免仍保留基金章内的备案门；约定从设立即收费，第六十日备案，首六十日可收费却未过承保门 | 设立日为零，已满足其他生效条件，未判逾期备案效力
theorem earlyPremium (d : Nat) :
    (d≤60 ∧ ¬inForceGate 60 d ↔ d<60) ∧ inForceGate 60 60 := by unfold inForceGate;omega

abbrev petitionTrust (prev current idle contrary : Bool) := (¬prev ∧ ¬current) ∨ (idle ∧ contrary)
--@ 37333 37334 | 两年连续不按四月一日要求报前年底状况可申请强制解散，若头年合报则仅余闲置且续存不符公益路径 | 仅检这两年，idle和contrary均由专员认定。专员可向最高法院申请，未自动解散
theorem annualFailures (filed idle harmful : Bool) :
    (petitionTrust true filed idle harmful ↔ idle ∧ harmful) ∧
    (petitionTrust false filed true false ↔ ¬filed) := by simp [petitionTrust]

abbrev pressureHearing (written govt : Bool) (customers : Nat) :=
  written ∧ (govt ∨ 20≤customers)
abbrev pipelineMax (repeatOffense : Bool) (days : Nat) :=
  if repeatOffense then min (1000000*days) 20000000 else min (500000*days) 10000000
--@ 37287 | 仅用户书面压力投诉从二十人起须通知听证，裁量发令。单项连续管道违规的系列罚上限二十日即达，三年内类似再犯两上限同步翻倍 | 一日一项同系列，联邦§60105年度认证已提交并生效，主管认定再犯。分开投诉与已认定违规
theorem gasEnforcement (n d : Nat) :
    (pressureHearing true true n ∧ ¬pressureHearing true false n ↔ n<20) ∧
    pipelineMax true d=2*pipelineMax false d ∧
    (pipelineMax true d=20000000 ↔ 20≤d) := by simp [pressureHearing,pipelineMax];omega

abbrev gradeCheck (next : Nat) := min next 12
--@ 37350 | 二级漏气最迟六月复查、十二月修换；三级至下次调查或十二月较早者复查，因此二级复查外限更早并非恒真 | 持续未消除，未换主管，按分类或上次评价同日起算，无更早安全请求，不减免更高复查频率或一级即时措施
theorem reviewOrder (next : Nat) :
    (gradeCheck next<6 ↔ next<6) ∧ (6<gradeCheck next ↔ 6<next) ∧
    (gradeCheck next=12 ↔ 12≤next) := by unfold gradeCheck;omega

abbrev boxWork (existing maintained alternative checked tested : Bool) :=
  (existing → maintained=true) ∧ (existing ∨ alternative) ∧ (¬checked → tested=true)
--@ 37302 37350 | 公路重大维修既有燃气闸盒不能仅以另备安全替代物免维护改善，关键阀过去十二月未经检验仍须核实 | 州或市镇维修、充分通知且暴露确认管网，同一关键关断阀；tested含可操作及可达，替代物须合理确保安全
theorem valveDuties (maint testValve : Bool) :
    (boxWork true maint true false testValve ↔ maint ∧ testValve) ∧
    boxWork false false true true false ∧ ¬boxWork false false false true true := by simp [boxWork]

abbrev qualityReport (timely leaks changes : Bool) := timely ∧ leaks ∧ changes
abbrev qualityCap (revenue assessed : Nat) := 40*assessed≤revenue
--@ 37350 37375 | 投资者所有燃气配气公司三月一日及时报仍不得漏改级记录。另有服务质量不达标时，上一年输配收入一百万的罚款至多二万五 | leaks含存量、地点、分级及修理日期；无推定漏报即不达标。罚为裁量
theorem serviceAndLeaks (r : Bool) (p : Nat) :
    (qualityReport true true r ∧ qualityCap 1000000 p ↔ r ∧ p≤25000) ∧
    ¬qualityReport true false true := by simp [qualityReport,qualityCap];omega

abbrev schoolPriority (required : Bool) (feet : Nat) := required ∧ feet≤50
--@ 37350 | 已须管线修复时校区外缘五十英尺仍优先，六十英尺内一概优先会多计十个整数距离 | 固定合格中小学校地产，按最近点整数英尺，不由优先产生修复义务
theorem schoolLeak (f : Nat) :
    (f≤60 ∧ ¬schoolPriority true f ↔ 51≤f ∧ f≤60) ∧ ¬schoolPriority false 0 := by
  simp [schoolPriority];omega


abbrev emergencyWork (actual expected approved timely : Bool) := (actual ∨ expected) ∧ approved ∧ timely
--@ 37336 | 经理已认预期中断亦可启动市营互助，适时接受或提供不适用所列采购方法限制，外地援助者不因该事实单独纳入监管 | 仅列举的市营修复合同，保留其他监管连接及主管权限
theorem anticipatedAid (p t : Bool) :
    (emergencyWork false true p t ∧ ¬emergencyWork false false p t ↔ p ∧ t) ∧
    ¬emergencyWork true true false true := by simp [emergencyWork]

abbrev groupLaunch (town city : Nat) (mayor : Bool) := 20<2*town ∧ 10<2*city ∧ mayor
--@ 37337 | 一镇一市联合聚合两地须分别过半且普通市长同意，镇十六市五合票通过仍不合格 | 分母二十和十固定，非D或E市，启动不等于计划获批
theorem jointLoad (a b : Nat) :
    (groupLaunch a b true ↔ 11≤a ∧ 6≤b) ∧ 30<2*(16+5) ∧
    ¬groupLaunch 16 5 true ∧ ¬groupLaunch 16 6 false := by simp [groupLaunch];omega

--@ 37337 | 启用后第三十日才自动移入的用户，第一百八十日内退出免罚且回基本服务，最晚保护点相对启用日为第二百一十日 | 符合转入条件的初始用户，未另行选退，按整日，不称再晚必有罚
theorem laterExit (transfer lag : Nat) (a : transfer≤30) (b : lag≤180) :
    transfer+lag≤210 ∧ (transfer+lag=210 ↔ transfer=30 ∧ lag=180) := by omega

abbrev corporateRetail (inside : Bool) (votes : Nat) (generation wiresBeyondMeters : Bool) :=
  ¬inside ∧ 8<2*votes ∧ ¬generation ∧ ¬wiresBeyondMeters
abbrev cooperativeService (served : Bool) := ¬served
--@ 37338 37339 37340 | 州内非营利关联单位位于市营供区却未受其服务，按地点排除公司聚购及公共团购路径，按实际供给的合作社门不同 | 假想分离事实，不称确有此地；公司八人董事会，固定依法成立、非发电、仅持表及适格公共计划
theorem locationMismatch (inside served : Bool) :
    (cooperativeService served ∧ ¬corporateRetail inside 5 false false ∧ ¬(¬inside) ↔
      ¬served ∧ inside) ∧ ¬corporateRetail false 8 false true ∧ ¬corporateRetail false 4 false false := by
  simp [cooperativeService,corporateRetail]

abbrev propertyException (ppa metering : Bool) := ppa ∨ metering
--@ 37340 | 合格计划内州地租赁免竞争招标与公共工程工资转引可同时存在；两种协议误取合取会漏单一协议 | 仅可再生能源、工程已认定公共建设，两协议之一且属本条计划，保留149章§§26–27D
theorem leaseAndConstruction (ppa net works : Bool) :
    (propertyException ppa net ∧ (propertyException ppa net ∧ works) ∧ ¬(ppa ∧ net) ↔
      works ∧ ((ppa ∧ ¬net) ∨ (¬ppa ∧ net))) := by cases ppa <;> cases net <;> cases works <;> decide

abbrev territoryPermission (written dpu clerk : Bool) := written ∧ dpu ∧ clerk
--@ 37368 37338 | 公司聚购外售许可不解除原服务商配电义务；第三人提供区内配电还需书面同意及两处存案 | 1998年3月1日后独占义务未终止，第三方另提配电非聚合商持网，固定原有输配义务
theorem retailIsNotWires (d c : Bool) :
    corporateRetail false 5 false false ∧
    (¬territoryPermission true d c ↔ ¬d ∨ ¬c) ∧ ¬territoryPermission false true true := by
  cases d <;> cases c <;> decide

abbrev marketingCompliance (authorization joint shared : Bool) := authorization ∧ ¬joint ∧ ¬shared
abbrev mandatoryArbitration (alleged asked : Bool) := alleged ∧ asked
--@ 37369 37283 | 向营销关联方分享专有客户信息已书面授权仍不容共同广告或共用雇员。零售客户主张电企不公平并请求仲裁另触发参加义务 | 预先书面授权且其他分离已满足，§102C(a)总检察长执法与(b)仲裁分开，未认定当然违法或免听审
theorem affiliateConsent (ad staff asked : Bool) :
    (¬marketingCompliance true ad staff ∧ mandatoryArbitration true asked ↔ (ad ∨ staff) ∧ asked) ∧
    ¬marketingCompliance false false false := by cases ad <;> cases staff <;> cases asked <;> decide

abbrev initialReduction (price : Nat) := 100*price≤90*200
abbrev combinedReduction (price : Nat) := 100*price≤85*200
--@ 37367 37368 37373 | 历史过渡同价前提下满足首阶段十分之一降幅却未达后阶段百分之十五的价格带；报计划后声称无法满足首阶段须请示，另选供应商须公共利益且必要 | 1998年3月及1999年9月两个基准均设二百，无通胀、早期特约折扣或替代基期。另选为裁量，非当前费率
theorem transitionPrices (p : Nat) (claimed interest necessary : Bool) :
    (initialReduction p ∧ ¬combinedReduction p ↔ 171≤p ∧ p≤180) ∧
    (claimed=true ∧ ¬(claimed=true ∧ interest=true ∧ necessary=true) ↔
      claimed=true ∧ (¬interest ∨ ¬necessary)) := by
  constructor
  · unfold initialReduction combinedReduction;omega
  · cases claimed <;> cases interest <;> cases necessary <;> decide

abbrev financingClock (decision retry : Nat) (ordered : Bool) :=
  decision≤120 ∧ (ordered=true → retry≤decision+45)
--@ 37374 | 融资令被拒且明令重报时最迟到第一百六十五日。无命令时此项四十五日期限不启动 | 原申请日为零，拒绝和命令同日，retry为重报日
theorem financingRetry (d r : Nat) (h : financingClock d r true) :
    r≤165 ∧ financingClock 120 166 false ∧ ¬financingClock 120 166 true := by
  simp [financingClock] at h ⊢;omega

abbrev switchClock (request customer send provider decision : Nat) :=
  request≤10 ∧ customer≤15 ∧ send≤15 ∧ provider≤5 ∧ decision≤25
--@ 37372 | 未授权换商投诉后连续五阶段上限合七十个工作日，取等迫每段同时用尽 | 已在账单通知日期后三十日内投诉，送达即时，两供应商并行取慢者，届时验证与材料齐，不混入三十个日历日
theorem switchLag (a b c d e : Nat) (ok : switchClock a b c d e) :
    a+b+c+d+e≤70 ∧ (a+b+c+d+e=70 ↔ a=10 ∧ b=15 ∧ c=15 ∧ d=5 ∧ e=25) := by
  unfold switchClock at ok;omega

abbrev neighborSite (count : Nat) (owns serves : Bool) := 10≤count ∧ (owns ∨ serves)
abbrev creditOwner (site : Prop) (owner : Bool) (produced used : Nat) := site ∧ owner ∧ used<produced
--@ 37341 37346 | 单社区同配电十户只受供即可能满足邻里设施定义，盈余额度指定给某户仍要求其有所有权 | 合格级别，设施同区，指定、比例、书面通知等齐备；个户是否持有不由全组持有与否推出
theorem groupAndOwner (n g k : Nat) :
    (creditOwner (neighborSite n false true) true g k ∧
     ¬creditOwner (neighborSite n false true) false g k ↔ 10≤n ∧ k<g) := by simp [creditOwner,neighborSite]

abbrev classOneSite (kw : Nat) (loadOK : Bool) :=
  kw≤60 ∧ (kw≤25 ∨ (25<kw ∧ loadOK))
--@ 37341 37342 | 一类可再生项目二十五千瓦以上至六十，非寄生或站用的现场负载会改变§139(i)两路容量豁免筛选 | 私营非输电，设计等于铭牌，2021年元旦后已签互联；两路积分制度不同，四月至次年三月年超额另核
theorem onsiteRange (kw : Nat) :
    (classOneSite kw true ∧ ¬classOneSite kw false ↔ 26≤kw ∧ kw≤60) ∧ classOneSite 25 false := by
  simp [classOneSite];omega

abbrev hydroProgram (kw committed : Nat) := kw≤2000 ∧ committed+kw≤60000
--@ 37343 | 小水电单站两兆瓦符合定义，若州内已有五十八点五兆瓦则新增可容一千五百千瓦 | 假定已实施项目、已接配电公司并通知、同一批无争额，仅审容量，月款按实收量乘本地默认费率
theorem hydroRoom (kw : Nat) :
    (hydroProgram kw 58500 ↔ kw≤1500) ∧ hydroProgram 2000 58000 ∧
    ¬hydroProgram 2001 0 := by unfold hydroProgram;omega

abbrev smallTownUnit (kw : Nat) (classI : Bool) := kw<10000 ∧ classI
--@ 37349 | 市营一类可再生设施严格小于十兆瓦；采购启动与首次发电各十五天双报，后者相隔四十日时窗口不相交 | 固定设计与可达总容量相同，§11F分类外给，报送两机关，非合并一次即可
theorem twoReports (k d : Nat) :
    (smallTownUnit k true ↔ k≤9999) ∧ ¬smallTownUnit 10000 true ∧
    ¬(d≤15 ∧ 40≤d ∧ d≤55) := by simp [smallTownUnit];omega

abbrev cleanEnergy (eff emission limit : Nat) := 60≤eff ∧ emission<limit
--@ 37348 | 年效六十含等号，排放低于标准不含等号，把二者不等号交换恰误分两条边 | 固定分布式发电、同口径排放数值且公平考虑成本，不据此发许可
theorem mixedBounds (e z m : Nat) :
    (¬(cleanEnergy e z m ↔ 60<e ∧ z≤m) ↔
      (e=60 ∧ z<m) ∨ (60<e ∧ z=m)) := by unfold cleanEnergy;omega


/- Length in feet. Only the two enumerated new-line tests, not a residual category. -/
abbrev upperLine (fresh : Bool) (kv feet : Nat) :=
  if fresh then 69≤kv ∧ 5280≤feet else 115≤kv ∧ 52800≤feet
abbrev lowerLine (fresh : Bool) (feet : Nat) := feet≤(if fresh then 5280 else 52800)
abbrev atSeam (fresh : Bool) (kv feet : Nat) :=
  (fresh ∧ 69≤kv ∧ feet=5280) ∨ (¬fresh ∧ 115≤kv ∧ feet=52800)
--@ 37460 20743 | 大小清洁输电新线的两项明文里程测试同中，当且仅当新廊道恰一英里且设计至少六十九千伏，或旧廊道恰十英里且至少一百一十五千伏 | 2026年7月后新申请、直接接入清洁能源，非化石专接、改线重建或其他兜底路径。只比列举项，未推双重管辖
theorem lineOverlap (fresh : Bool) (kv feet : Nat) :
    (upperLine fresh kv feet ∧ lowerLine fresh feet ↔ atSeam fresh kv feet) := by
  cases fresh <;> simp [upperLine,lowerLine,atSeam] <;> omega

--@ 37460 20743 | 新廊道六十八千伏比一英里多一英尺，两列举测试都不命中；同样六十九千伏时任意长度至少命中一个。旧廊道对应电压界为一百一十五 | 两个明列距离分支的覆盖性，保留其他基础设施、分区豁免及兜底，未推法律空档
theorem voltageCoverage (fresh : Bool) (kv : Nat) :
    (∀ feet, upperLine fresh kv feet ∨ lowerLine fresh feet) ↔ (if fresh then 69 else 115)≤kv := by
  constructor
  · intro allFeet
    have h := allFeet 52801
    cases fresh <;> simp [upperLine,lowerLine] at h ⊢ <;> exact h
  · intro high feet
    cases fresh <;> simp [upperLine,lowerLine] at high ⊢ <;> omega

abbrev optionalPetition (small automatic request cause : Prop) :=
  small ∧ ¬automatic ∧ request ∧ cause
--@ 37460 20743 37479 37480 | 若将已中大型线长与电压门者按§69T认作自动管辖，则重叠点从§69U另请路径排除。无此优先筛选的假想审核器恰多出重叠点 | 在两明列分支内检验假定映射，已请求且有正当理由。仅比较申请路径，不以命题裁定自动管辖事实或公共利益
theorem routePriority (fresh : Bool) (kv feet : Nat) :
    (lowerLine fresh feet ∧
      ¬optionalPetition (lowerLine fresh feet) (upperLine fresh kv feet) True True ↔
      atSeam fresh kv feet) := by
  rw [← lineOverlap]
  unfold optionalPetition
  apply Iff.intro
  · intro h
    exact ⟨Classical.byContradiction (fun absent => h.2 ⟨h.1,absent,trivial,trivial⟩),h.1⟩
  · intro h
    exact ⟨h.2,fun opt => opt.2.1 h.1⟩

abbrev missingOrder (deadline firstFinal : Nat) := deadline<firstFinal
--@ 37479 37480 37481 | 大型十五个月与小型两路十二个月的外限比较，若各类型均取外限，首次通常决定在第十三至十五整月才触发小型独有的逾期分支 | 同日认定完整，无更短类型期限或中止。触发应发附通用条件许可，不假定同一申请适用两种期限
theorem decisionWindow (t : Nat) :
    (missingOrder 12 t ∧ ¬missingOrder 15 t ↔ 13≤t ∧ t≤15) ∧
    ¬(missingOrder 15 t ∧ ¬missingOrder 12 t) := by unfold missingOrder;omega

abbrev coveredSolar (kwDC : Nat) := 25000≤kwDC
abbrev coveredBattery (kwh : Nat) := 100000≤kwh
abbrev boardLocal (big : Prop) (state municipal : Bool) := state ∧ (¬big → municipal=true)
--@ 37460 20743 37479 37481 | 地面光伏直流铭牌二十五兆瓦、储能额定一百兆瓦时恰归大型；低一单位走§69V的州级整合许可不能代替地方许可 | 两种项目分别比较，均需地方许可，state指依法取得相应完整委员会许可，另排联邦委托和转办，不作开工充分条件
theorem separatePermits (pv storage : Nat) :
    (¬boardLocal (coveredSolar pv) true false ↔ pv<25000) ∧
    (¬boardLocal (coveredBattery storage) true false ↔ storage<100000) ∧
    boardLocal (coveredSolar 24999) true true ∧ boardLocal (coveredBattery 100000) true false := by
  simp [boardLocal,coveredSolar,coveredBattery]

abbrev localReferral (shortage comprehensive consent : Bool) (d : Nat) :=
  shortage ∧ ¬comprehensive ∧ (d≤60 ∨ consent)
--@ 20743 37482 | 地方无能力在十二月内审结，收件第六十日后须申请人同意才能用书面移送路径，40B综合许可排出 | 2026年7月后§21(g)(i)转§69W(a)，资源人员能力均不足，无申请人先行撤回；不同于最终决定后私方三十日期限
theorem afterSixty (d : Nat) :
    (localReferral true false true d ∧ ¬localReferral true false false d ↔ 61≤d) ∧
    ¬localReferral true true true d := by simp [localReferral];omega

abbrev deNovoSteps (days affected months : Nat) := days≤30 ∧ 1≤affected ∧ months≤6
abbrev reviewRight (post director finalDecision : Bool) :=
  if post then finalDecision=true else director=false
--@ 20743 37482 37475 | 地方终局决定后受特定实质影响者三十日内书面请求，至少一人获认定则主任六月内裁定；新司法复核文字纳主任终局决定 | 非40B，固定有利害且受损，仅对读新旧§69P机关和终局文字，旧路径只作文本对照，另审25章§5及其他程序
theorem deNovoReview (d n m : Nat) :
    (deNovoSteps d n m ↔ d≤30 ∧ n≠0 ∧ m≤6) ∧
    reviewRight true true true ∧ ¬reviewRight true true false ∧ ¬reviewRight false true true := by
  simp [deNovoSteps,reviewRight];omega

abbrev highAutomatic (auto total : Nat) := total<2*auto
abbrev dashboard (recent aggregate machine : Bool) := recent ∧ aggregate ∧ machine
--@ 20743 20681 | 地方推定批准季度回看前二十四月，一百件中第五十一件触发六月内跨部门报告，正好一半不触发；有看板当期数据不能免累计及机器可读 | 单看依法处理的全州小型项目，设施选址部门看板另设，未声称其统计范围等于地方分母
theorem reportRate (n : Nat) (agg machine : Bool) :
    (highAutomatic n 100 ↔ 51≤n) ∧
    (¬dashboard true agg machine ↔ ¬agg ∨ ¬machine) := by
  constructor
  · unfold highAutomatic;omega
  · cases agg <;> cases machine <;> decide

abbrev privateCopy (oil : Bool) (ownersAtFiling ownersAtOrder : Bool) :=
  if oil then ownersAtOrder=true else ownersAtFiling=true
--@ 37477 37478 | 征收程序对每位受影响业主的明文发副本时点互换，燃电在申请时、油管在认证命令时。仅作其一恰使两条明文测试分歧 | 2026年3月起各自合格项目，协商失败，均有准令，地方送达另已满足，未推其他程序免通知。油管§69S末句转引另核
theorem copyAtStage (early late : Bool) :
    (¬(privateCopy true early late ↔ privateCopy false early late) ↔
      (early ∧ ¬late) ∨ (¬early ∧ late)) := by cases early <;> cases late <;> decide

abbrev municipalGrant (inside criteria intervening : Bool) (pop : Nat) :=
  intervening ∧ (criteria ∨ (inside ∧ pop<7500))
--@ 37356 | 人口未满七千五百的设施所在市镇免(c)标准，仍须已获介入地位才可最终给付；有条件预授与实授分开 | 2026年3月起固定§69G设施、申请和身份合格，未推免提交或有权获款
theorem smallIntervenor (pop : Nat) :
    (municipalGrant true false true pop ↔ pop≤7499) ∧
    ¬municipalGrant false false true pop ∧ ¬municipalGrant true true false pop := by
  simp [municipalGrant];omega

abbrev grantCaps (singleOverride totalOverride : Bool) (other request : Nat) :=
  (request≤150000 ∨ singleOverride) ∧ (other+request≤500000 ∨ totalOverride)
--@ 37356 | 同案其余已占四十万，单份通常十五万仍压至十万；只开单份例外完全无增益，只开总额例外则多十万以上至十五万 | 两类例外指已依正当理由裁量放宽到足额，单份另经请求。只核额度，超额分配按相对困难、协作降重另审
theorem pooledLimit (r : Nat) :
    (grantCaps true false 400000 r ↔ grantCaps false false 400000 r) ∧
    (grantCaps false true 400000 r ∧ ¬grantCaps false false 400000 r ↔ 100000<r ∧ r≤150000) := by
  simp [grantCaps];omega

abbrev fundUse (carried balance request : Nat) (appeal : Bool) :=
  request≤balance+carried ∧ ¬appeal
abbrev supportRole (adjudication input counsel : Bool) := ¬adjudication ∧ ¬input ∧ ¬counsel
--@ 20686 20687 37356 | 基金结转可填补机关程序资助缺口，不能资助司法上诉；公众参与部门主任决定款项仍不得介入实体裁决、沟通或代理当事人 | 依法拨付及其他条件已足，balance仅本年可用，input含对裁决人员意见或联络，另聘外部律师有别
theorem restrictedFund (carry now need : Nat) (contact : Bool) :
    (fundUse carry now need false ∧ ¬fundUse 0 now need false ↔ now<need ∧ need≤now+carry) ∧
    ¬fundUse carry now need true ∧ (supportRole false contact false ↔ ¬contact) := by
  simp [fundUse,supportRole];omega


abbrev incidentIncome (age percent : Nat) (retirement : Bool) :=
  if 60<age ∧ retirement=true then 50≤percent else 10≤percent
--@ 37460 37461 | 公众委员任命前两年有规定来源所得，年占比十至不足五十时退休例外的六十与六十一岁分界改变测试 | 一年整百分比，另一年无该来源，假定此项确属退休给付，排除不知来源的分散投资
theorem pensionScreen (p : Nat) :
    (incidentIncome 60 p true ∧ ¬incidentIncome 61 p true ↔ 10≤p ∧ p<50) ∧
    (incidentIncome 61 p false ↔ 10≤p) := by simp [incidentIncome]

abbrev boardOrder (present yes : Nat) := 5≤present ∧ present<2*yes
--@ 37461 | 五人出席时三票能通过，增加一名弃权者即不能通过。固定三赞成仅五人出席能同时满足法定人数与多数 | 申请终局表决，弃权者计出席，无回避
theorem attendanceLoss (attend : Nat) :
    (boardOrder attend 3 ↔ attend=5) ∧ ¬boardOrder 4 4 := by unfold boardOrder;omega

abbrev hydroClass (water : Bool) (gross : Nat) := water ∧ gross<25000
abbrev appealsBoard (exhausted : Bool) (d : Nat) := exhausted ∧ d≤10
--@ 37460 37462 | 固定常规水力机组，无其他§69G设施特征时，总容量达二十五兆瓦即离开简化定义；在内时用尽救济后十日板内上诉不等于司法救济时限 | 设计和可达容量相同，非另列清洁设施，整千瓦，合格最终行为或未作为
theorem waterPowerProcedure (kw d : Nat) :
    (hydroClass true kw ∧ appealsBoard true d ↔ kw≤24999 ∧ d≤10) ∧
    ¬appealsBoard false 1 ∧ ¬hydroClass true 25000 := by simp [hydroClass,appealsBoard];omega

abbrev forecastGate (gas city : Bool) (span gap : Nat) :=
  city ∨ ((if gas then 5 else 10)≤span ∧ gap≤2)
abbrev constructionTest (approved required aligned : Bool) := approved ∧ (required=true → aligned=true)
--@ 37463 37464 | 私营燃气五年与电力十年预测同须至少两年一报。预测覆盖长度符合前者却不符合后者的区间，已须报时开工需另合最新批准预测 | 2026年3月起非大小清洁、非发电的适格设施，市营是§§34–36授权者，仅作最低预测长度检验
theorem planInterval (years gap : Nat) :
    (forecastGate true false years gap ∧ ¬forecastGate false false years gap ↔
      5≤years ∧ years<10 ∧ gap≤2) ∧
    forecastGate false true 1 4 ∧ ¬constructionTest true true false ∧ constructionTest true false false := by
  simp [forecastGate,constructionTest];omega

abbrev chapterExemption (generator integrated affiliate : Bool) :=
  generator ∧ (¬integrated ∨ ¬affiliate)
abbrev exemptNumber (sectionNo : Nat) := (3≤sectionNo ∧ sectionNo≤33) ∨ sectionNo=93
--@ 37378 37463 | 发电且非垂直整合或无州内配电关联方的电企，对§§3–33及93有豁免，此豁免不及§69I预测 | 发电为共同前件，固定符合预测所用电企定义，非市营，非联邦优占，未判其他除外
theorem generationException (integrated affiliate : Bool) :
    (chapterExemption true integrated affiliate ∧ exemptNumber 4 ∧ ¬exemptNumber 69 ↔
      ¬integrated ∨ ¬affiliate) ∧ ¬chapterExemption false false false := by
  cases integrated <;> cases affiliate <;> decide

abbrev combinedFee (generates : Bool) (extra : Nat) := extra=1 ∨ (generates ∧ extra=2)
--@ 37465 | 一件发电申请随附两件非发电申请仍有合收费授权，所列非发电主申请仅随一件有同项明文 | 仅比较两项合并授权，未推多件免收费，费用及留存另按规章与§12S
theorem applicationCount (extra : Nat) :
    (combinedFee true extra ∧ ¬combinedFee false extra ↔ extra=2) ∧ combinedFee false 1 := by
  simp [combinedFee];omega

abbrev hearingsReady (community evidence : Nat) := community≤60 ∧ evidence≤180
--@ 37466 37476 | 普通发电建设请愿虽可联合外州机构在州外听证，只有州外证据听证仍不能满足设施所在地六十日听证；两期限同日满足须在六十日内 | 2026年3月起非大小清洁项目，单一州内所在地，均从提交计。只审时地不判两听证可合办
theorem jointForum (d : Nat) (inTown : Bool) :
    (hearingsReady d d ∧ inTown ↔ d≤60 ∧ inTown) ∧
    (d≤180 ∧ ¬(hearingsReady d d ∧ False) ↔ d≤180) := by
  cases inTown <;> simp [hearingsReady] <;> omega

abbrev considerCertificate (blocked delay conflict : Bool) :=
  (blocked ∧ delay) ∨ conflict
--@ 37467 37468 | 一般与发电专门环境及公共利益证书均有许可冲突信念路径，不限于因不当延误受阻。两路初次签发期限均不超五年 | 非发电公司与发电申请人分案看，conflict指申请人相信资源使用许可相异，不认定实际冲突，其他理由排出
theorem alternativeGrounds (delay conflict : Bool) (term : Nat) :
    (considerCertificate true delay conflict ∧ ¬delay ∧ term≤5 ↔
      conflict ∧ ¬delay ∧ term<6) ∧ considerCertificate false false true := by
  cases delay <;> cases conflict <;> simp [considerCertificate] <;> omega

abbrev confidentialProcess (majority discharge agency : Bool) := majority ∧ ¬discharge ∧ ¬agency
--@ 37469 37470 | 两种申请均须区分工艺秘密、排水排气性质组成数据及同案政府机关，已说服多数仍非全面禁止披露 | 已满足相应材料及程序前提，agency仅同事项另一政府机关，不判其他保密规定
theorem processRecords (discharge agency : Bool) :
    (¬confidentialProcess true discharge agency ↔ discharge ∨ agency) ∧
    ¬confidentialProcess false false false := by cases discharge <;> cases agency <;> decide

abbrev hearingBand (printed actual h : Nat) :=
  max printed actual + 60≤h ∧ h≤max printed actual + 90
--@ 37471 37472 | 公告提交日为零、实际迟十日，听证须第七十至一百日；有权收通知官员声明仍从公告提交日起三十日，最少相距四十日 | 合规申请，声明与听证均按期，非从公开听证通知起算的公众评论期，另有多数允许介入
theorem hearingShift (h officer : Nat) (filed : officer≤30) (timely : hearingBand 0 10 h) :
    officer+40≤h ∧ h≤100 ∧ hearingBand 0 10 70 ∧ ¬hearingBand 0 10 69 := by
  unfold hearingBand at *;omega

abbrev bypassDelay (generation blocks : Bool) (last : Nat) :=
  blocks ∧ (last≤8 ∨ (¬generation ∧ last≤12))
--@ 37473 37474 | 三月改法后普通证书六月决定与发电证书一百八十日决定的环保程序排除范围不等，§62I至L是两句差集 | 仅比较第30章§62字母范围，A记1、L记12，假定遵守相应项确会妨碍按期决定，仅在该程度内，未把六月换算成一百八十日
theorem statutoryLetters (k : Nat) :
    (bypassDelay false true k ∧ ¬bypassDelay true true k ↔ 9≤k ∧ k≤12) ∧
    ¬bypassDelay false false k := by simp [bypassDelay];omega

abbrev twoClocks (days6 decision : Nat) := decision≤days6 ∧ 180<decision
--@ 37473 37474 | 同日起算六个历月如长于一百八十天，两种决定期限之间恰存在一方仍及时的整数日 | 分支对应不同案件，给定历法换算结果，另有尽快决定要求
theorem calendarMonth (days6 : Nat) :
    (∃ d, twoClocks days6 d) ↔ 181≤days6 := by
  constructor
  · rintro ⟨d,ok⟩
    unfold twoClocks at ok;omega
  · intro bound
    exact ⟨181,bound,by decide⟩


abbrev countedLoss (supply delivered internalUse : Nat) := supply-delivered-internalUse
abbrev discountDuty (low moderate : Bool) := low ∨ moderate
--@ 37347 37353 | 费率评估须看地热示范失计气量数据。购气总量及交付不变，自用增加就可能降低该差额，不能据此推漏损减少或免可负担性补偿 | 假定购入覆盖交付和自用，固定现场发电规模对低收入或适格中等收入客户的影响，另审其他因素
theorem accountingDrop (d u v s : Nat) (h : d+u+v≤s) (low : Bool) :
    countedLoss s d (u+v)+v=countedLoss s d u ∧ discountDuty low true := by
  simp [countedLoss,discountDuty];omega

abbrev thermalPlan (heat cool : Bool) := heat ∨ cool
abbrev replacementProject (heat cool : Bool) := heat ∨ (heat ∧ cool)
--@ 37351 37354 | 仅供冷恰区分§145供热或冷与§147A供热或兼冷的两个定义，不把后一个定义搬进前条 | 固定公用规模替代燃气配网、两种燃料及能源零排放描述均满足，各条定义限本条，不推可回收
theorem coolingOnly (heat cool : Bool) :
    (thermalPlan heat cool ∧ ¬replacementProject heat cool ↔ cool ∧ ¬heat) := by
  cases heat <;> cases cool <;> decide

abbrev gasRecovery (amount revenue : Nat) (higher : Bool) (limit : Nat) :=
  200*amount≤3*revenue ∨ (higher ∧ 3*revenue<200*limit ∧ amount≤limit)
--@ 37351 | 收入百万时主管依法另定两万上限较普通百分之一点五多出的当年可计额区间，超额另可能递延 | 上年确定供应合同收入含销售和运输，项目合理审定，固定主管认定，不承诺回收
theorem planCap (a : Nat) :
    (gasRecovery a 1000000 true 20000 ∧ ¬gasRecovery a 1000000 false 20000 ↔
      15000<a ∧ a≤20000) := by simp [gasRecovery];omega

abbrev resiliencyMap (peak congestion vulnerability : Bool) := peak ∧ congestion ∧ vulnerability
abbrev nonWires (renew stress weather carbon : Bool) := renew ∨ stress ∨ weather ∨ carbon
--@ 37352 | 年报热图三项并需，但一旦选择征求非线路方案，单有减排目标可命中列举择一。不把后项写成四者并需 | 私营配电，peak含其他负载，固定其余选择因素应考虑，非推必招或中标
theorem heatMap (c v : Bool) :
    (nonWires false false false true ∧ ¬resiliencyMap true c v ↔ ¬c ∨ ¬v) ∧
    ¬nonWires false false false false := by cases c <;> cases v <;> decide

abbrev advancedAnalysis (federal proposed : Bool) := federal ∧ proposed
abbrev advancedDiscretion (federal cheaper : Bool) := federal ∧ cheaper
--@ 37358 | 配输网资本改进提案需多方案成本与工期分析，若无更划算替代则未命中该授权的择优批准条件 | 其他申报程序，联邦许可分析及批准设为同值，不限于省钱还须达成网络目标
theorem gridAlternatives (f cheaper : Bool) :
    (advancedAnalysis f true ∧ ¬advancedDiscretion f cheaper ↔ f ∧ ¬cheaper) := by
  cases f <;> cases cheaper <;> decide

abbrev safetyFile (risk stamp housed : Bool) := risk=true → stamp=true ∧ housed=true
--@ 37355 | 经部门认定可能有实质公共危险的燃气工程图，即便公司留存且视为向公权机关备案，仍须注册工程师盖章 | 公司或代公司制图，留存可稽核，不涉及图纸实质合格
theorem materialRisk (s h : Bool) :
    (¬safetyFile true s h ↔ ¬s ∨ ¬h) ∧ ¬safetyFile true false true := by
  cases s <;> cases h <;> decide

abbrev mustAuthorize (code listed approved rated certified access : Bool) :=
  code ∧ (listed ∨ approved) ∧ rated ∧ certified ∧ access
abbrev modelReply (d : Nat) (granted publish reasons : Bool) :=
  d≤60 ∧ (if granted then publish else reasons)=true
--@ 37359 | 住宅表座适配器实验室列名与认可二择一但认证与可接近性另需；型号六十日内批准应公告，否决给请求商说明 | 有效国家标准和主管认可实验室，额定匹配，不因第三方持座排除，厂商提出，时限仅指决定
theorem meterAdapter (listed approved : Bool) (d : Nat) :
    (mustAuthorize true listed approved true true true ↔ listed ∨ approved) ∧
    ¬mustAuthorize true true true true false true ∧
    (modelReply d true true false ∧ ¬modelReply d false true false ↔ d≤60) := by simp [mustAuthorize,modelReply]


abbrev capReceiver (customers affiliate : Nat) (joint emergency failure evidence : Bool) :=
  customers<100000 ∧ ¬(100000<affiliate ∧ joint) ∧ emergency ∧ (failure ∨ evidence)
--@ 20705 | 危机接管中本体少于十万户，州内关联方超过十万且共同恢复才排除；恰十万作本体和关联方后果有别 | 投资人所有配电公司，唯一州内关联，法院认定紧急及实质违反或有力证据，单独工会活动非紧急，准许而非命令
theorem affiliateExclusion (customers affiliate : Nat) (j : Bool) :
    (capReceiver customers affiliate j true false true ↔
      customers<100000 ∧ (affiliate≤100000 ∨ ¬j)) ∧
    capReceiver 99999 100000 true true true false ∧ ¬capReceiver 100000 0 false true true true ∧
    ¬capReceiver 99999 0 false false true true := by
  cases j <;> simp [capReceiver] <;> omega

abbrev emergencyExtension (ratify : Nat) (endSet : Bool) := ratify<30 ∧ endSet
--@ 20704 | 紧急命令若按三十工作日届满，第三十日届满后批准已晚；终止紧急状态与收到发票异日造成两项九十日界点错开 | 已有州长声明和授权，以整工作日末比较追认，另两项按自然日，假定发票在状态结束十日后收到
theorem emergencyClocks (d : Nat) :
    (emergencyExtension d true ↔ d≤29) ∧ ¬emergencyExtension 29 false ∧
    (10≤d ∧ d≤10+90 ∧ ¬d≤90 ↔ 91≤d ∧ d≤100) := by simp [emergencyExtension];omega

abbrev specificVenue (officer legislator : Bool) (users : Nat) := officer ∨ legislator ∨ 20≤users
--@ 20703 | 巴士客运停服听证，二十客户可触发地点要求；公众和地方官书面通知错开二十日时，后一个十四日要求更迟 | 部门已命听证，公众在零日、地方长官第二十日收通知，满三十日后计算，其他程序另核
theorem venueAndLead (n h : Nat) :
    (specificVenue false true n ∧ ¬specificVenue false false n ↔ n<20) ∧
    (30<h ∧ 20+14≤h ↔ 34≤h) := by simp [specificVenue];omega

abbrev commissionOrder (assigned report : Bool) (deciders yes : Nat) :=
  assigned ∧ report ∧ 2≤deciders ∧ deciders<2*yes
--@ 20702 20707 | 正式指定雇员可行使听证传唤取证权，书面报告交委员会。最终决定二人参加须两票，三人参加也只需两票 | 非形式或行政事项，主席指定且另一委员同意，投票不超出席，未令全员参加
theorem examinerVote (n : Nat) :
    (commissionOrder true true 2 n ↔ commissionOrder true true 3 n) ∧
    ¬commissionOrder true false 3 3 ∧ ¬commissionOrder true true 1 1 := by
  simp [commissionOrder];omega

abbrev witnessExpense (requested : Bool) (attendance travel service : Nat) :=
  if requested then attendance+travel+service else 0
--@ 20678 20707 | 运输主任传唤证人适用§5A费用。应当事人之请时其支付出庭旅费及送达，不能按普通认证州付计算 | 依规在适用程序中传唤，金额依高等法院标准，计算请求方支付额，无预付推论
theorem partyRequest (a t s : Nat) :
    (witnessExpense true a t s=witnessExpense false a t s ↔ a=0 ∧ t=0 ∧ s=0) := by
  simp [witnessExpense];omega

abbrev staffingRail (experts inspectors : Nat) (reviewable : Bool) :=
  1≤experts ∧ inspectors≤25 ∧ reviewable
--@ 20713 20677 20670 | 共同承运人报告专家至少一人；运输部门派驻调查审查员最多二十五。若两类分设共二十七则至少两名专家，§7人员仍受委员会复核 | 限§159第83节报告专家与§12F两类人员合计，不推总编制只能二十七；复核仅指§7人员
theorem staffing (e i : Nat) (h : e+i=27) :
    (staffingRail e i true ↔ 2≤e) ∧ ¬staffingRail e i false := by simp [staffingRail];omega

abbrev utilityExpert (executive : Bool) (cost funds : Nat) := executive ∧ cost≤funds
--@ 20714 20716 | 承运人事务可酌购意见及出州旅行；不能凭该授权省去燃水电专家聘用的州长及参事会同意和年度拨款门 | 固定承运人项目认定必要且有经费，分开审看燃水电另聘专家
theorem specialExpert (approved : Bool) (cost funds : Nat) :
    (¬utilityExpert approved cost funds ↔ ¬approved ∨ funds<cost) ∧
    ¬utilityExpert false 1 100 := by cases approved <;> simp [utilityExpert]

abbrev ruleMaking (chapter30A hearing compatible : Bool) := chapter30A ∧ hearing ∧ compatible
--@ 20708 20709 | 同循30A程序，§33A执行规章明定先公开听证，铁路危险物规章明定符合现行联邦规章；两项核查中任一缺失会漏项 | 并行审计两套规章，固定均有相关法源，不推铁路程序普遍免听证
theorem separateRulebooks (hearing compatible : Bool) :
    (¬ruleMaking true hearing compatible ↔ ¬hearing ∨ ¬compatible) := by
  cases hearing <;> cases compatible <;> decide

abbrev protectedAmount (need : Bool) (necessary withheld : Nat) :=
  if need then withheld≤necessary else withheld=0
--@ 20710 | 申请限制公开负举证责任，已证仅需保护三页时全卷十页不合，仅保护零至三页通过数量筛查 | 第25章程序中适格材料，按整页且所遮均属必要范围，仅审上限不判断应否少遮
theorem disclosureLimit (p : Nat) :
    (protectedAmount true 3 p ∧ ¬protectedAmount false 3 p ↔ 1≤p ∧ p≤3) ∧
    ¬protectedAmount true 3 10 := by simp [protectedAmount];omega

abbrev auditMarker (steam : Bool) (years fine maximum : Nat) :=
  ¬steam ∧ (3≤years ∨ maximum≤2*fine)
--@ 20711 37375 | 距上次审查未到三年，按上一年输配收入百万的最大服务罚额算，一万二千五百达到一半复查标记，蒸汽排除 | §5E首句下可审计文件范围，不把达到标记视为当然下令独立审计，书面总检要求另有三十日启动程序
theorem qualityAudit (f : Nat) :
    (auditMarker false 2 f 25000 ↔ 12500≤f) ∧
    auditMarker false 3 0 25000 ∧ ¬auditMarker true 3 f 25000 := by simp [auditMarker];omega

abbrev payAssessment (notice receipt paid : Nat) (steam : Bool) :=
  paid≤(if steam then receipt else notice)+30
--@ 20691 20692 20699 | 蒸汽按收到通知后三十日，一般燃电摊费和网约车附加费按通知日期后三十日，延迟送达一周产生第31至37日差集 | 三个分支分案，通知日零日，网约车逾期仅可能暂停撤照，非自动
theorem deliveryGap (d : Nat) :
    (payAssessment 0 7 d true ∧ ¬payAssessment 0 7 d false ↔ 31≤d ∧ d≤37) := by
  simp [payAssessment];omega

abbrev steamDebit (stateTotal prior : Nat) := (stateTotal-prior)/4
--@ 20692 | 蒸汽总摊费六十万美元上限，未用款抵扣后，州内收入恰四分之一者应摊最多十五万且抵扣为正即下降 | 全部参与者合计，整元可四等分，无上期未计项，已于三月末前报上年收入
theorem unusedCredit (prior : Nat) :
    steamDebit 600000 prior≤150000 ∧ (steamDebit 600000 prior<150000 ↔ 0<prior) := by
  unfold steamDebit;omega

abbrev routedElectric (operations storms : Nat) := 2438000≤operations ∧ 165000≤storms
--@ 20691 20682 20683 | 电业监管信托与风暴调查信托须分流。剔除附带和间接成本后若两笔恰合两最低额，则监管、风暴分配唯一 | §18第二三段，1998财年以后，假定无追加提高，另分账户结转及投资收益，不混用，风暴项不得求费率回收
theorem separateTrusts (r s : Nat) (h : r+s=2603000) :
    routedElectric r s ↔ r=2438000 ∧ s=165000 := by unfold routedElectric;omega

abbrev trustReturn (siting carriers : Nat) (separate : Bool) := siting≤1 ∧ carriers≤1 ∧ separate
--@ 20684 20685 | 选址运营与统一承运注册各有独立用途及十二月一日年报。一方提前不能抵销另一方晚报 | 两户分别报齐收支余额及对象，以十一月末为零，separate含费用来源及用途隔离
theorem independentReturns (s c : Nat) (h : s+c=2) :
    (trustReturn s c true ↔ s=1 ∧ c=1) ∧ ¬trustReturn 1 1 false := by
  simp [trustReturn];omega

abbrev defaultFilingFee (other commonwealth subdivision : Bool) :=
  ¬other ∧ ¬commonwealth ∧ ¬subdivision
--@ 20672 | 州内费率表通常按年定额收费，其他法律要求收费或由州及政治分支提交，任一即可排本条默认收费 | 仅§10B，未推免其他法费用
theorem publicFiling (other state sub : Bool) :
    (¬defaultFilingFee other state sub ↔ other ∨ state ∨ sub) := by
  cases other <;> cases state <;> cases sub <;> decide

abbrev noConflict (stock contract carrier : Bool) := ¬stock ∧ (contract=true → carrier=true)
--@ 20701 | 委员与受监管企业订立普通业务合同受限，承运服务契约例外不延伸到持股 | 固定符合法定承运人契约描述，无其他经济联系，企业不只因110A章或1910年第651章受监管
theorem carrierContract (stock : Bool) :
    (noConflict stock true true ↔ ¬stock) ∧ ¬noConflict false true false := by simp [noConflict]

abbrev meetings (n : Nat) := 4≤n
--@ 20700 | 能源顾问会十三席扣除电气四席、环保商业四席尚五席；全年满足四次不推出逐季一次 | 其余消费者、劳工、节能、独立电力、秘书各一，按财年计
theorem advisoryYear (n : Nat) :
    (4+4+n=13 ↔ n=5) ∧ meetings (0+2+1+1) ∧ ¬meetings 3 := by unfold meetings;omega

abbrev efficiencyLevies (municipal exports competition elected : Bool) (kwh : Nat) :=
  (if municipal then 0 else 25*kwh) +
  (if !municipal || (exports && competition) || elected then 5*kwh else 0)
--@ 20693 20696 | 每千瓦时按十分之一毫计，普通用户两费合三十，市营默认需同时外供和开放零售才收五。豁免厂可不可撤回选择缴纳 | §19(a)及§20(a)(b)(1)，只算两项基础征费，排其他自选计划和附加项目，电量固定正一单位
theorem plantCharges (outside retail : Bool) :
    (efficiencyLevies true outside retail false 1=5 ↔ outside ∧ retail) ∧
    efficiencyLevies false false false false 1=30 ∧ efficiencyLevies true false false true 1=5 := by
  cases outside <;> cases retail <;> decide

abbrev lowIncomeBudgets (power gas : Nat) := 100≤power ∧ 200≤gas
--@ 20693 20694 | 可负担和公平列为优先事项，低收入专项另有可计算下限，两项各千的电气计划不能以合计三百替代分别百分之十和二十 | 限本条综合需求侧管理教育支出，定性优先另应审视安全安保可靠与减排，未由原则推出比例
theorem targetedSpending (p g : Nat) (sum : p+g=300) :
    (lowIncomeBudgets p g ↔ p=100 ∧ g=200) ∧ ¬lowIncomeBudgets 150 150 := by
  unfold lowIncomeBudgets;omega

abbrev planSubmission (yes : Nat) (comments unresolved : Bool) :=
  (2*15≤3*yes ∨ comments) ∧ unresolved
--@ 20697 20698 | 十五有票者全投须十票才批准计划，九票不妨以意见及未决事项说明一并提交；一百二十日内部门决定另核 | 2025–27起三年计划，2028年变更前席位，含十月三十一日前提交、公开听证等其他程序外给，未推必批准
theorem councilComments (n : Nat) :
    (planSubmission n true true ∧ ¬planSubmission n false true ↔ n≤9) ∧
    ¬planSubmission 15 true false := by simp [planSubmission];omega

abbrev fifthRole (yr : Nat) (industry incomes : Bool) := if yr<2028 then industry else incomes
--@ 20698 | 一月一日切换的第五席由制造业变为低及中收入利益，候选人两种身份相异时才改变该席的代表匹配 | 仅对照2027及2028版本第(a)款，未判任期衔接或其他席位变化
theorem seatChange (i l : Bool) :
    (fifthRole 2027 i l≠fifthRole 2028 i l ↔ (i ∧ ¬l) ∨ (¬i ∧ l)) := by
  cases i <;> cases l <;> decide


abbrev chapterApplied (special apt : Bool) := special ∧ apt
abbrev fuelsTransfer (plant gas applicable : Bool) := plant ∧ gas ∧ applicable
abbrev townBound (special apt plant gas ordinance : Bool) :=
  chapterApplied special apt ∧ fuelsTransfer plant gas apt ∧ ordinance
--@ 37449 37450 37454 37446 | 特别授权镇按§65转入后，有照明厂且含燃气厂才沿§69A引回事故预防权。对镇自身适用的已订条例仍有五十美元上限 | 仅此引法链，apt合并各节点适用性，固定镇实际经营、有保护目的，无独立相反授权
theorem municipalSelfRule (gas law : Bool) (amount : Nat) :
    (townBound true true true gas law ∧ townBylaw true amount ↔ gas ∧ law ∧ amount≤50) ∧
    ¬townBound true false true true true ∧ ¬townBound true true false true true := by
  simp [townBound,chapterApplied,fuelsTransfer,townBylaw,and_assoc]

abbrev minimumAbstract (officerNames officerAddresses boardNames boardAddresses : Bool) :=
  officerNames ∧ officerAddresses ∧ boardNames ∧ boardAddresses
--@ 37505 | 年报可酌定摘录范围，但有主要人员及董事姓名时，任何一类地址缺失都会低于明文要求 | 只审监管部门年报最低身份字段，非企业自行提交的报告
theorem addressesRequired (officer board : Bool) :
    (¬minimumAbstract true officer true board ↔ ¬officer ∨ ¬board) := by
  cases officer <;> cases board <;> decide

abbrev changeComplete (secretary duplicate prompt : Bool) (charged : Nat) :=
  secretary ∧ duplicate ∧ prompt ∧ charged=0
--@ 37386 37391 | 高管变更已向州务卿免费备案，未立即向部门报副本仍缺手续，补缴款项不能替代及时副本 | §156B第53节变更，prompt为事实判断，不编造宽限日
theorem officerNotice (sent promptly : Bool) (fee : Nat) :
    (changeComplete true sent promptly 0 ↔ sent ∧ promptly) ∧
    ¬changeComplete true false true fee ∧ ¬changeComplete true true false fee := by simp [changeComplete]

abbrev operationsBar (franchise lease contract statute alternative : Bool) :=
  (franchise ∨ lease ∨ contract) ∧ ¬statute ∧ ¬alternative
--@ 37380 | 转特许、出租及委托经营任一即进入授权门，未转特许而仅出租或委托仍受限制，另有明示规定除外 | 受章约束法人，排除独立合法授权，未检合同实体效力
theorem retainedFranchise (lease managed : Bool) :
    (operationsBar false lease managed false false ↔ lease ∨ managed) ∧
    ¬operationsBar true true true false true ∧ ¬operationsBar true true true true false := by
  simp [operationsBar]

abbrev enforceStanding (proper regulator ag shareholder interested : Bool) :=
  proper ∧ (regulator ∨ ag ∨ shareholder ∨ interested)
--@ 37695 37696 | 适格法院可受理股东单独申请执行，申请人无须先证经理明知，实质刑事责任的明知条件仍独立 | 最高司法法院或高等法院，确有§4违反，给定股东身份或其他利害，衡平管辖非判决胜诉
theorem equityAndMensRea (share interested knew : Bool) :
    (enforceStanding true false false share interested ∧ ¬officers true knew ↔
      (share ∨ interested) ∧ ¬knew) ∧ ¬enforceStanding false true true true true := by
  simp [enforceStanding,officers]

abbrev cableEnforce (proper compel restrain : Bool) := proper ∧ (compel ∨ restrain)
--@ 37703 37708 37709 | 检查已见不合规，依法报告发证方与主管起诉或介入分开；只求制止也可有该诉权且未达故意罚则 | 管辖适格，起诉制止非法行为，非必诉，已见不合规固定为真，不适用协助教唆
theorem enforcementNotPenalty (restrain willful : Bool) :
    (cableEnforce true false restrain ∧ ¬willfulPenalty true willful false ↔
      restrain ∧ ¬willful) ∧ ¬cableEnforce false true true := by simp [cableEnforce,willfulPenalty]

abbrev steamTimely (month day : Nat) := month<3 ∨ (month=3 ∧ day≤1)
--@ 37581 37582 20692 | 蒸汽安全报告三月一日、州内营收三月三十一日。三月同日提交两表仅首日双及时，其余日期前表迟而后表及时 | 有效日期，主管受辖，迟报确定为章内违反时书面通知总检察长，不把两报告合一
theorem marchMismatch (d : Nat) (hd : 1≤d) (hm : d≤31) :
    (steamTimely 3 d ∧ d≤31 ↔ d=1) ∧
    (notifyAG (decide (¬steamTimely 3 d)) ∧ d≤31 ↔ 2≤d) := by
  simp [steamTimely,notifyAG];omega

abbrev agencyPriorities (safety security reliable affordability equity climate : Bool) :=
  safety ∧ security ∧ reliable ∧ affordability ∧ equity ∧ climate
--@ 20694 37347 | 根据25章首要事项审费率，兼顾公平及可负担性不能取代现场发电影响下的全额补偿调整 | 固定安全安保可靠减排均已考虑且低收入受影响，不将政策优先推为彼此排序
theorem prioritiesAndRemedy (afford equity adjusted : Bool) :
    (agencyPriorities true true true afford equity true ∧ ¬(discountDuty true false → adjusted=true) ↔
      afford ∧ equity ∧ ¬adjusted) := by simp [agencyPriorities,discountDuty,and_assoc]

abbrev railroadBudget (carrierPurpose deemedNec : Bool) := carrierPurpose ∧ deemedNec
--@ 20714 20716 | 共同承运事务必要出州差旅的授权不以另聘公用事业专家所需审批为条件，差旅必要性消失则该款授权也消失 | 两种支出并列，年度资金充足，保留其他财政控制
theorem travelMandate (necessary executive : Bool) :
    (railroadBudget true necessary ∧ ¬utilityExpert executive 1 1 ↔ necessary ∧ ¬executive) ∧
    ¬railroadBudget false true := by simp [railroadBudget,utilityExpert]

abbrev testimonyGate (assigned second proper : Bool) := assigned ∧ second ∧ proper
--@ 20702 20707 | 非形式事项委派雇员用委员传唤权，另须一名委员同意且限指定事项；委员自身权力无该委派门 | 正当调查听证，未讨论传票送达
theorem delegatedSummons (second sameMatter : Bool) :
    (¬testimonyGate true second sameMatter ↔ ¬second ∨ ¬sameMatter) ∧
    ¬testimonyGate false true true := by cases second <;> cases sameMatter <;> decide


end MA.Utility59.Utility
#print axioms MA.Utility59.Utility.steamSafety
#print axioms MA.Utility59.Utility.waterEntry
#print axioms MA.Utility59.Utility.meterTolerance
#print axioms MA.Utility59.Utility.waterDamage
#print axioms MA.Utility59.Utility.tenantScreen
#print axioms MA.Utility59.Utility.postingNotCutoff
#print axioms MA.Utility59.Utility.successorDebt
#print axioms MA.Utility59.Utility.tenantPayment
#print axioms MA.Utility59.Utility.grounding
#print axioms MA.Utility59.Utility.districtPricing
#print axioms MA.Utility59.Utility.waterAffiliate
#print axioms MA.Utility59.Utility.separateAgencies
#print axioms MA.Utility59.Utility.valuationReport
#print axioms MA.Utility59.Utility.waterArticles
#print axioms MA.Utility59.Utility.dualCertificate
#print axioms MA.Utility59.Utility.occupiedStreet
#print axioms MA.Utility59.Utility.hydrantDelay
#print axioms MA.Utility59.Utility.landEffects
#print axioms MA.Utility59.Utility.dissolution
#print axioms MA.Utility59.Utility.historicalAqueduct
#print axioms MA.Utility59.Utility.auctionBalance
#print axioms MA.Utility59.Utility.issueOffice
#print axioms MA.Utility59.Utility.propertyCapital
#print axioms MA.Utility59.Utility.inceptionDebt
#print axioms MA.Utility59.Utility.purposeRestriction
#print axioms MA.Utility59.Utility.shareRoutes
#print axioms MA.Utility59.Utility.voidShare
#print axioms MA.Utility59.Utility.plantAnnual
#print axioms MA.Utility59.Utility.clerkAlternative
#print axioms MA.Utility59.Utility.mileCrossing
#print axioms MA.Utility59.Utility.localHandset
#print axioms MA.Utility59.Utility.transferStock
#print axioms MA.Utility59.Utility.telephoneJurisdiction
#print axioms MA.Utility59.Utility.emergencyClaim
#print axioms MA.Utility59.Utility.relayCompetence
#print axioms MA.Utility59.Utility.accessibleDevice
#print axioms MA.Utility59.Utility.costReading
#print axioms MA.Utility59.Utility.allOutcomesUnchanged
#print axioms MA.Utility59.Utility.exactLoss
#print axioms MA.Utility59.Utility.handsetProjection
#print axioms MA.Utility59.Utility.monitoringWindow
#print axioms MA.Utility59.Utility.telegramParity
#print axioms MA.Utility59.Utility.telegraphClocks
#print axioms MA.Utility59.Utility.separateTelecom
#print axioms MA.Utility59.Utility.commissionerConflict
#print axioms MA.Utility59.Utility.limitedRedaction
#print axioms MA.Utility59.Utility.novemberReports
#print axioms MA.Utility59.Utility.residualClassification
#print axioms MA.Utility59.Utility.taxableReceipts
#print axioms MA.Utility59.Utility.distinctLines
#print axioms MA.Utility59.Utility.craneLayers
#print axioms MA.Utility59.Utility.signPosition
#print axioms MA.Utility59.Utility.ownerRecovery
#print axioms MA.Utility59.Utility.corridorLimits
#print axioms MA.Utility59.Utility.jointLocation
#print axioms MA.Utility59.Utility.alarmPole
#print axioms MA.Utility59.Utility.newLineBan
#print axioms MA.Utility59.Utility.undergroundPlan
#print axioms MA.Utility59.Utility.creditDifference
#print axioms MA.Utility59.Utility.distanceBoundary
#print axioms MA.Utility59.Utility.forcedDelay
#print axioms MA.Utility59.Utility.undergroundFees
#print axioms MA.Utility59.Utility.privatePoles
#print axioms MA.Utility59.Utility.boundaryApproval
#print axioms MA.Utility59.Utility.capacityRemedy
#print axioms MA.Utility59.Utility.rateIntersection
#print axioms MA.Utility59.Utility.sitingTransition
#print axioms MA.Utility59.Utility.publicWayDamages
#print axioms MA.Utility59.Utility.wireSupervision
#print axioms MA.Utility59.Utility.markedWires
#print axioms MA.Utility59.Utility.wiringConflict
#print axioms MA.Utility59.Utility.markingBand
#print axioms MA.Utility59.Utility.privateAttachment
#print axioms MA.Utility59.Utility.movedBuilding
#print axioms MA.Utility59.Utility.townCable
#print axioms MA.Utility59.Utility.renewalWindow
#print axioms MA.Utility59.Utility.cableNotice
#print axioms MA.Utility59.Utility.feeCliff
#print axioms MA.Utility59.Utility.unbuiltAssignment
#print axioms MA.Utility59.Utility.threeFloors
#print axioms MA.Utility59.Utility.buildOut
#print axioms MA.Utility59.Utility.outageSplit
#print axioms MA.Utility59.Utility.campaignSignal
#print axioms MA.Utility59.Utility.financialOversight
#print axioms MA.Utility59.Utility.suspensionReview
#print axioms MA.Utility59.Utility.appealTiming
#print axioms MA.Utility59.Utility.cableTenant
#print axioms MA.Utility59.Utility.rentSeparation
#print axioms MA.Utility59.Utility.exitAndContract
#print axioms MA.Utility59.Utility.poolIdentity
#print axioms MA.Utility59.Utility.outOfState
#print axioms MA.Utility59.Utility.capitalMajority
#print axioms MA.Utility59.Utility.poolLine
#print axioms MA.Utility59.Utility.oppositeYears
#print axioms MA.Utility59.Utility.twoMonthBand
#print axioms MA.Utility59.Utility.cityNotTown
#print axioms MA.Utility59.Utility.municipalClerk
#print axioms MA.Utility59.Utility.loadDeduction
#print axioms MA.Utility59.Utility.debtMaturity
#print axioms MA.Utility59.Utility.requiredApprovals
#print axioms MA.Utility59.Utility.assetBoundary
#print axioms MA.Utility59.Utility.depositPurpose
#print axioms MA.Utility59.Utility.zoneAuthority
#print axioms MA.Utility59.Utility.zoningFiction
#print axioms MA.Utility59.Utility.severalTowns
#print axioms MA.Utility59.Utility.gainOmission
#print axioms MA.Utility59.Utility.municipalMerchandise
#print axioms MA.Utility59.Utility.lightingConversion
#print axioms MA.Utility59.Utility.poleReplacement
#print axioms MA.Utility59.Utility.municipalBorrowing
#print axioms MA.Utility59.Utility.purchaseDeadline
#print axioms MA.Utility59.Utility.neighboringRoutes
#print axioms MA.Utility59.Utility.reciprocalSales
#print axioms MA.Utility59.Utility.accessReferences
#print axioms MA.Utility59.Utility.railwaySupply
#print axioms MA.Utility59.Utility.railExtension
#print axioms MA.Utility59.Utility.boardWater
#print axioms MA.Utility59.Utility.conflictBoundary
#print axioms MA.Utility59.Utility.tenderSplit
#print axioms MA.Utility59.Utility.removalPending
#print axioms MA.Utility59.Utility.billReview
#print axioms MA.Utility59.Utility.restrictedReceipts
#print axioms MA.Utility59.Utility.cadetCosts
#print axioms MA.Utility59.Utility.streetShare
#print axioms MA.Utility59.Utility.priceReturn
#print axioms MA.Utility59.Utility.amendmentPenalty
#print axioms MA.Utility59.Utility.lienActivation
#print axioms MA.Utility59.Utility.successorLimit
#print axioms MA.Utility59.Utility.exemptParcel
#print axioms MA.Utility59.Utility.optionalAssessment
#print axioms MA.Utility59.Utility.gasBylaw
#print axioms MA.Utility59.Utility.abandonSale
#print axioms MA.Utility59.Utility.cadetScreen
#print axioms MA.Utility59.Utility.cadetCredit
#print axioms MA.Utility59.Utility.gasStreet
#print axioms MA.Utility59.Utility.secondLocation
#print axioms MA.Utility59.Utility.transmissionReference
#print axioms MA.Utility59.Utility.pipelineSurvey
#print axioms MA.Utility59.Utility.railConsent
#print axioms MA.Utility59.Utility.safetyRules
#print axioms MA.Utility59.Utility.provisionalStatus
#print axioms MA.Utility59.Utility.pipeSurface
#print axioms MA.Utility59.Utility.noticeHours
#print axioms MA.Utility59.Utility.complianceProceeding
#print axioms MA.Utility59.Utility.serviceAffiliation
#print axioms MA.Utility59.Utility.manufacturingBooks
#print axioms MA.Utility59.Utility.informationAccess
#print axioms MA.Utility59.Utility.reportSignatures
#print axioms MA.Utility59.Utility.outageCause
#print axioms MA.Utility59.Utility.bulkConditions
#print axioms MA.Utility59.Utility.gasOrder
#print axioms MA.Utility59.Utility.advisoryDays
#print axioms MA.Utility59.Utility.advisorySeats
#print axioms MA.Utility59.Utility.directorDifference
#print axioms MA.Utility59.Utility.capitalOpening
#print axioms MA.Utility59.Utility.priorSecurity
#print axioms MA.Utility59.Utility.securityClocks
#print axioms MA.Utility59.Utility.deficientCapital
#print axioms MA.Utility59.Utility.poolLoans
#print axioms MA.Utility59.Utility.approvedDiscount
#print axioms MA.Utility59.Utility.separateAuthorities
#print axioms MA.Utility59.Utility.classProtection
#print axioms MA.Utility59.Utility.voteBand
#print axioms MA.Utility59.Utility.charterDelay
#print axioms MA.Utility59.Utility.correctedActs
#print axioms MA.Utility59.Utility.hydroPreferred
#print axioms MA.Utility59.Utility.holdingLimit
#print axioms MA.Utility59.Utility.otherTown
#print axioms MA.Utility59.Utility.politicalException
#print axioms MA.Utility59.Utility.separateVotes
#print axioms MA.Utility59.Utility.plantVote
#print axioms MA.Utility59.Utility.inheritedFranchise
#print axioms MA.Utility59.Utility.cannotOffset
#print axioms MA.Utility59.Utility.splitAssets
#print axioms MA.Utility59.Utility.deedDeadline
#print axioms MA.Utility59.Utility.substituteProof
#print axioms MA.Utility59.Utility.partitionWaiver
#print axioms MA.Utility59.Utility.purposeVote
#print axioms MA.Utility59.Utility.octoberIssue
#print axioms MA.Utility59.Utility.refundRoutes
#print axioms MA.Utility59.Utility.hearingLag
#print axioms MA.Utility59.Utility.firstReading
#print axioms MA.Utility59.Utility.meterSurplus
#print axioms MA.Utility59.Utility.upperSentences
#print axioms MA.Utility59.Utility.guaranteeMonths
#print axioms MA.Utility59.Utility.alternateBalance
#print axioms MA.Utility59.Utility.earlyPremium
#print axioms MA.Utility59.Utility.annualFailures
#print axioms MA.Utility59.Utility.gasEnforcement
#print axioms MA.Utility59.Utility.reviewOrder
#print axioms MA.Utility59.Utility.valveDuties
#print axioms MA.Utility59.Utility.serviceAndLeaks
#print axioms MA.Utility59.Utility.schoolLeak
#print axioms MA.Utility59.Utility.anticipatedAid
#print axioms MA.Utility59.Utility.jointLoad
#print axioms MA.Utility59.Utility.laterExit
#print axioms MA.Utility59.Utility.locationMismatch
#print axioms MA.Utility59.Utility.leaseAndConstruction
#print axioms MA.Utility59.Utility.retailIsNotWires
#print axioms MA.Utility59.Utility.affiliateConsent
#print axioms MA.Utility59.Utility.transitionPrices
#print axioms MA.Utility59.Utility.financingRetry
#print axioms MA.Utility59.Utility.switchLag
#print axioms MA.Utility59.Utility.groupAndOwner
#print axioms MA.Utility59.Utility.onsiteRange
#print axioms MA.Utility59.Utility.hydroRoom
#print axioms MA.Utility59.Utility.twoReports
#print axioms MA.Utility59.Utility.mixedBounds
#print axioms MA.Utility59.Utility.lineOverlap
#print axioms MA.Utility59.Utility.voltageCoverage
#print axioms MA.Utility59.Utility.routePriority
#print axioms MA.Utility59.Utility.decisionWindow
#print axioms MA.Utility59.Utility.separatePermits
#print axioms MA.Utility59.Utility.afterSixty
#print axioms MA.Utility59.Utility.deNovoReview
#print axioms MA.Utility59.Utility.reportRate
#print axioms MA.Utility59.Utility.copyAtStage
#print axioms MA.Utility59.Utility.smallIntervenor
#print axioms MA.Utility59.Utility.pooledLimit
#print axioms MA.Utility59.Utility.restrictedFund
#print axioms MA.Utility59.Utility.pensionScreen
#print axioms MA.Utility59.Utility.attendanceLoss
#print axioms MA.Utility59.Utility.waterPowerProcedure
#print axioms MA.Utility59.Utility.planInterval
#print axioms MA.Utility59.Utility.generationException
#print axioms MA.Utility59.Utility.applicationCount
#print axioms MA.Utility59.Utility.jointForum
#print axioms MA.Utility59.Utility.alternativeGrounds
#print axioms MA.Utility59.Utility.processRecords
#print axioms MA.Utility59.Utility.hearingShift
#print axioms MA.Utility59.Utility.statutoryLetters
#print axioms MA.Utility59.Utility.calendarMonth
#print axioms MA.Utility59.Utility.accountingDrop
#print axioms MA.Utility59.Utility.coolingOnly
#print axioms MA.Utility59.Utility.planCap
#print axioms MA.Utility59.Utility.heatMap
#print axioms MA.Utility59.Utility.gridAlternatives
#print axioms MA.Utility59.Utility.materialRisk
#print axioms MA.Utility59.Utility.meterAdapter
#print axioms MA.Utility59.Utility.affiliateExclusion
#print axioms MA.Utility59.Utility.emergencyClocks
#print axioms MA.Utility59.Utility.venueAndLead
#print axioms MA.Utility59.Utility.examinerVote
#print axioms MA.Utility59.Utility.partyRequest
#print axioms MA.Utility59.Utility.staffing
#print axioms MA.Utility59.Utility.specialExpert
#print axioms MA.Utility59.Utility.separateRulebooks
#print axioms MA.Utility59.Utility.disclosureLimit
#print axioms MA.Utility59.Utility.qualityAudit
#print axioms MA.Utility59.Utility.deliveryGap
#print axioms MA.Utility59.Utility.unusedCredit
#print axioms MA.Utility59.Utility.separateTrusts
#print axioms MA.Utility59.Utility.independentReturns
#print axioms MA.Utility59.Utility.publicFiling
#print axioms MA.Utility59.Utility.carrierContract
#print axioms MA.Utility59.Utility.advisoryYear
#print axioms MA.Utility59.Utility.plantCharges
#print axioms MA.Utility59.Utility.targetedSpending
#print axioms MA.Utility59.Utility.councilComments
#print axioms MA.Utility59.Utility.seatChange
#print axioms MA.Utility59.Utility.municipalSelfRule
#print axioms MA.Utility59.Utility.addressesRequired
#print axioms MA.Utility59.Utility.officerNotice
#print axioms MA.Utility59.Utility.retainedFranchise
#print axioms MA.Utility59.Utility.equityAndMensRea
#print axioms MA.Utility59.Utility.enforcementNotPenalty
#print axioms MA.Utility59.Utility.marchMismatch
#print axioms MA.Utility59.Utility.prioritiesAndRemedy
#print axioms MA.Utility59.Utility.travelMandate
#print axioms MA.Utility59.Utility.delegatedSummons

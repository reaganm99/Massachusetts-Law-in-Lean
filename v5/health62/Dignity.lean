import Std
namespace MA.Dignity62.Dignity
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section131~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13B3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13H
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13H1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13H3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13I
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13J
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13K
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13L
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13M
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section13N
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section18C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section24C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section26C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section26D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section104A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section104B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section111A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section111B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section111C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section116A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section121A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section123A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section126A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section126B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section127A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section127B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section138A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section139A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section141A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section142A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section143H
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section29B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section30B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section30C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section30D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section60A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section60B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section67B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section67C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section69A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section71A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section75F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section87A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section91A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section91B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section92A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section98A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section99A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section13E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section32B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section8

-- Single conviction, first paragraph, direct statutory choices. Zero means no such component.
-- Upper date converted outside to C days in the same comparison calendar. No assumed days per year.
def transitSentence (both : Bool) (C days fine : Nat) : Prop :=
  (days = 0 ∨ (90 ≤ days ∧ days ≤ C)) ∧ (fine = 0 ∨ (500 ≤ fine ∧ fine ≤ 5000)) ∧
  (days ≠ 0 ∨ fine ≠ 0) ∧ (both = true ∨ days = 0 ∨ fine = 0)

def sentencingDate (date : Nat) (oldAlsoBoth : Bool) :=
  decide (20260303 ≤ date) || oldAlsoBoth

--@ 44071 | 无论旧或字取择一还是兼容并科，旧新在两种单轴投影上完全相同，含零 | 同一公职被害人故意既遂且明知履职，首段单一罪刑，监禁上限C为两年半日数外给，整数美元
theorem sentencingProjections (both : Bool) (C : Nat) (ok : 90 ≤ C) :
    (∀ d, (∃ f, transitSentence both C d f) ↔ d = 0 ∨ 90 ≤ d ∧ d ≤ C) ∧
    (∀ f, (∃ d, transitSentence both C d f) ↔ f = 0 ∨ 500 ≤ f ∧ f ≤ 5000) := by
  constructor
  · intro d
    constructor
    · rintro ⟨_, h, _⟩
      exact h
    · rintro (z | hd)
      · exact ⟨500, by unfold transitSentence; omega⟩
      · exact ⟨0, by unfold transitSentence; omega⟩
  · intro f
    constructor
    · rintro ⟨_, _, h, _⟩
      exact h
    · rintro (z | hf)
      · exact ⟨90, by unfold transitSentence; omega⟩
      · exact ⟨0, by unfold transitSentence; omega⟩

--@ 44071 | 以行为日为界，改法相对旧读恰增加旧排并科且在生效日起的双正合法组合 | 仅普通首段既有共同事实，排独立刑项、缓刑、减免和其他法源
theorem sentencingGap (oldAlsoBoth : Bool) (date C d f : Nat) :
    (transitSentence (sentencingDate date oldAlsoBoth) C d f ∧
        ¬transitSentence oldAlsoBoth C d f) ↔
    20260303 ≤ date ∧ oldAlsoBoth = false ∧ 90 ≤ d ∧ d ≤ C ∧ 500 ≤ f ∧ f ≤ 5000 := by
  cases oldAlsoBoth <;> simp [transitSentence, sentencingDate] <;> omega

--@ 44071 | 任意候选刑对集上的合规结果完全不变当且仅当候选中没有两项各在法定正区间的并科对 | 旧择一读法，固定3月2日及3日比较，未假定裁判事件改判
theorem sentencingFamily (C : Nat) (plans : Nat → Nat → Prop) :
    (∀ d f, plans d f → (transitSentence (sentencingDate 20260302 false) C d f ↔
       transitSentence (sentencingDate 20260303 false) C d f)) ↔
    ¬ ∃ d f, plans d f ∧ 90 ≤ d ∧ d ≤ C ∧ 500 ≤ f ∧ f ≤ 5000 := by
  change (∀ d f, plans d f → (transitSentence false C d f ↔ transitSentence true C d f)) ↔ _
  constructor
  · rintro eq ⟨d,f,h,k⟩
    have hh := eq d f h
    simp [transitSentence] at hh
    omega
  · intro none d f h
    have hn : ¬ (90 ≤ d ∧ d ≤ C ∧ 500 ≤ f ∧ f ≤ 5000) :=
      fun k => none ⟨d,f,h,k⟩
    simp [transitSentence]
    omega

--@ 44071 | 九十日和五百美元单独都可实现，择一旧读不容合并，新文允许，旧若兼容亦允许 | 整数边界，直接选科，不推执行日数或法院裁量
theorem dayAndFine (C : Nat) (ok : C ≥ 90) :
    transitSentence false C 90 0 ∧ transitSentence false C 0 500 ∧
    ¬transitSentence (sentencingDate 20260302 false) C 90 500 ∧
    transitSentence (sentencingDate 20260303 false) C 90 500 ∧
    transitSentence (sentencingDate 20260302 true) C 90 500 := by
  simp [sentencingDate,transitSentence,ok]

def transitOffense (date : Nat) (battery duty publicJob transitWorker knownPublic knownTransit : Bool) :=
  battery && duty && ((publicJob && knownPublic) ||
    (decide (20260303 ≤ date) && transitWorker && knownTransit))

--@ 44071 | 适用扩张的充要条件可经任一合格且已知身份进入，既按公职进入者不变 | 限故意既遂，按2026年11月6.210要求实际明知身份及在岗，非仅应知
theorem transitExtension (date : Nat) (battery duty pub tr kp kt : Bool) :
    (transitOffense date battery duty pub tr kp kt ≠ transitOffense 20260302 battery duty pub tr kp kt) ↔
    (20260303 ≤ date ∧ battery = true ∧ duty = true ∧ tr = true ∧ kt = true ∧ (pub && kp) = false) := by
  by_cases h : 20260303 ≤ date <;>
    cases battery <;> cases duty <;> cases pub <;> cases kp <;> simp [transitOffense,h]

def transitArrest (date : Nat) (pub tr driving probable : Bool) :=
  transitOffense date true true pub tr pub tr && pub && driving && probable

--@ 44071 | 私营承包司机已知履职在生效日加入普通首段，原无令逮捕分支的公职条件不随之扩张 | 固定有权警员、既遂且当时开公交车，特定权源，非断言无其他拘捕权
theorem transitEmployee :
    transitOffense 20260302 true true false true false true = false ∧
    transitOffense 20260303 true true false true false true = true ∧
    transitArrest 20260303 false true true true = false ∧
    transitArrest 20260303 true true true true = true ∧
    transitArrest 20260303 true true false true = false := by decide

--@ 44071 44079 | 同为值勤公立急救员运送病人，仅袭击而未成殴打会分开两个保护分支 | 固定明知、非交通雇员、其他条件齐，未推竞合并罚
theorem medicalTransport (day : Nat) (assault battery transporting : Bool) :
    (((assault || battery) && transporting) = true ∧
      transitOffense day battery true true false true false = false) ↔
    (assault = true ∧ battery = false ∧ transporting = true) := by
  cases assault <;> cases battery <;> simp [transitOffense]

def noReview (premeditated extreme capitalPredicate : Bool) (age : Nat) (mattis : Bool) :=
  (premeditated || extreme || capitalPredicate) && decide (age ≥ if mattis then 21 else 18)

--@ 44060 44100 | 无假释文本分支纳入Mattis后，差异恰限一级且行为时已满十八未满二十一 | 已证谋杀且陪审按法定依据定级，谓词罪路径另已满足Brown，年龄十四以上无减刑，非释放认定
theorem constitutionalLimit (pm ex pred : Bool) (age : Nat) :
    (noReview pm ex pred age false ≠ noReview pm ex pred age true) ↔
      (pm || ex || pred) = true ∧ 18 ≤ age ∧ age < 21 := by
  cases h : (pm || ex || pred) <;> simp [noReview,h] <;> omega

def matchScope (aid promotion privateBout participant paid authorized : Bool) :=
  ((aid || promotion) && !authorized, privateBout && participant && paid && !authorized)

--@ 44061 44063 | 在符合前条格斗与私下竞技双重事实时仅担任助手不等于领取报酬的参赛者，授权除外可同时排除 | 此例授权仅用147章32至50均适用，50A单列情形排除，报酬含承诺
theorem privateBout :
    matchScope true false true false true false = (true,false) ∧
    matchScope false false true true true false = (false,true) ∧
    matchScope true true true true true true = (false,false) := by decide

def drivingTerm (years served : Nat) (impaired : Bool) :=
  (decide (years > 0 ∧ years ≤ 20) && (!impaired || decide (5 ≤ years)),
   impaired && decide (served < 5))

--@ 44064 44065 | 普通过失杀人和指定酒驾的州监刑上限同为二十年，四年刑与服满四年时的特定假释阻却分离 | 成年自然人，排266章102至102C，后者固定90章24(1)(a)等要件，未算并科或特别外出
theorem drivingMinimum :
    drivingTerm 4 0 false = (true,false) ∧ drivingTerm 4 0 true = (false,true) ∧
    drivingTerm 20 4 true = (true,true) ∧ drivingTerm 20 5 true = (true,false) ∧
    drivingTerm 21 0 false = (false,false) := by decide

def loanTerm (collect repeatConv received promised : Bool) (years : Nat) :=
  (collect && (if repeatConv then decide (5 ≤ years ∧ years ≤ 10) else decide (3 ≤ years ∧ years ≤ 5)),
   collect && (received || promised))

--@ 44070 44075 | 为追债殴打的州监刑在五年处初再犯区间相接，另获酬金承诺可触发有偿重罪附加刑 | 固定该罪属重罪且为报酬实施，非把贷款本身当报酬，未推并行连续
theorem commissionedDebt :
    loanTerm true false false false 5 = (true,false) ∧
    loanTerm true true false true 5 = (true,true) ∧
    loanTerm true false true false 6 = (false,true) ∧
    loanTerm true true false false 4 = (false,false) := by decide

def underFourteen (age : Nat) (reporter attemptedListed prior : Bool) :=
  (decide (age < 14),decide (age < 14) && (reporter || attemptedListed),decide (age < 14) && prior)

--@ 44067 44068 44069 | 未满十四的基本保护、强制报告人或列名伴随犯罪未遂加重、以往列名裁判再犯三层可各自筛出 | 共同基础行为成立，前案含青少年司法确认，不推能重复处罚
theorem childProtection :
    underFourteen 13 false false false = (true,false,false) ∧
    underFourteen 13 false true false = (true,true,false) ∧
    underFourteen 13 false false true = (true,false,true) ∧
    underFourteen 14 true true true = (false,false,false) := by decide

def elderProtection (age : Nat) (disabled knownIntellectual : Bool) :=
  (decide (age ≥ 14),decide (60 ≤ age) || disabled,knownIntellectual)

--@ 44074 44076 44081 | 六十岁临界影响特殊高龄档，已知智力障碍另触发13F而十三H援引13K认定高龄或残障 | 固定基本行为及其他要件，已知指确有且明知，不解释13F首犯罪期或字
theorem elderBoundary :
    elderProtection 59 false false = (true,false,false) ∧
    elderProtection 60 false false = (true,true,false) ∧
    elderProtection 59 true false = (true,true,false) ∧
    elderProtection 59 true true = (true,true,true) := by decide

def careInference (minor barred responsible danger lives regular reliance : Bool) :=
  !minor && !barred && responsible && danger && (lives || regular || reliance)

--@ 44081 | 自愿主要照护不必同住，有依赖理由可供推论，未成年或被判无能力则阻断 | 合理人会认为失职影响身体健康，依赖理由来自受照护者行为，非必然认定
theorem careWithoutHome :
    careInference false false true true false false true = true ∧
    careInference false false true true false false false = false ∧
    careInference true false true true true true true = false ∧
    careInference false true true true false true true = false := by decide

def contactConsent (officer fakeOfficer custody clinical fakeClinical falseReason inconsistent : Bool) :=
  ((officer || fakeOfficer) && custody, (clinical || fakeClinical) && falseReason && inconsistent)

--@ 44077 44078 44108 | 冒名执法及冒名医疗的同意推定门槛不同，后一项两类起诉均需虚假专业目的取得且不合惯例 | 14岁以上，分别在相应起诉和诊疗情境内，仅比较视为不能同意，非认定犯罪全部
theorem consentContexts :
    contactConsent false true true false true false true = (true,false) ∧
    contactConsent true false false false true true true = (false,true) ∧
    contactConsent false false true true false true false = (false,false) := by decide

def neglect (age : Nat) (care actual duty risk awareness gross : Bool) :=
  (decide (age < 14) && care && actual,
   decide (age < 18) && duty && risk && awareness && gross)

--@ 44080 44082 | 同一失责不作为在十四至十七岁仍可满足严重风险分支，十三岁仅有危险无结果不满足容许伤害结果分支 | 固定未合理缓解，第一支另证恣意或鲁莽，第二支重大不正当风险和明知无视，临时照护也可
theorem noResult :
    neglect 13 true false true true true true = (false,true) ∧
    neglect 14 true true true true true true = (false,true) ∧
    neglect 13 true true false true true true = (true,false) ∧
    neglect 18 true true true true true true = (false,false) := by decide

def familyPaths (marriage commonChild dating qualifyingMisdemeanor relation209A : Bool) :=
  (marriage || commonChild || dating,qualifyingMisdemeanor && relation209A)

--@ 44083 44084 | 家庭攻击案身份与轻罪记录身份分别取法定范围，仅同住可给出异向输出，只有未裁定延续亦可能要干预而无定罪记录 | 记录输入依209A第1条，前后婚姻及事实认定实质约会均含，轻罪定罪须含指定武力或持致命武器威胁要素
theorem familyRecords :
    familyPaths false false false true true = (false,true) ∧
    familyPaths false true false false true = (true,false) ∧
    familyPaths false false true true true = (true,true) := by decide

def programDuty (violation continued good specific unfit : Bool) :=
  (violation || continued) && !(good && specific) && !unfit

--@ 44083 | 未作有罪认定而延续时仅有正当理由或只有书面说明不足，项目自身不适合判断可单独排除 | 针对家庭成员案件，特定书面裁断须说明不命令理由
theorem programException (good specific unfit : Bool) :
    programDuty false true good specific unfit = false ↔
    (good = true ∧ specific = true) ∨ unfit = true := by
  cases good <;> cases specific <;> cases unfit <;> decide

def impairmentKinds (lasting deathRisk longLoss briefLoss : Bool) :=
  (lasting || deathRisk || longLoss,lasting || deathRisk || longLoss || briefLoss)

--@ 44071 44090 | 警员身体重伤的长期丧失文字与窒息罪未写长期的文字，在仅短期功能丧失且无其他列项时分流 | 固定身体伤害，限文义对读，未推每种轻微影响足够
theorem protracted (a b c d : Bool) :
    (impairmentKinds a b c d).1 ≠ (impairmentKinds a b c d).2 ↔
    (a = false ∧ b = false ∧ c = false ∧ d = true) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def violentIntent (intent listed weapon assault result : Bool) :=
  (intent && weapon && assault && result,intent && listed && assault)

--@ 44085 44086 | 以法定毁损目的持械袭击但结果未生，十五条目的支成立而十四条持械致害支不成立 | 排十四条其他路径，仅比较指定残伤与未致实际伤害
theorem intendedOnly :
    violentIntent true true true true false = (false,true) ∧
    violentIntent true true true true true = (true,true) ∧
    violentIntent true true false true false = (false,true) := by decide

def methodCap (assaultWithIntent otherAttempt : Bool) (years : Nat) :=
  (assaultWithIntent && decide (years ≤ 10),!assaultWithIntent && otherAttempt && decide (years ≤ 20))

--@ 44086 44093 | 十六条其他方法排除构成有谋杀故意袭击者，州监上限十年与二十年分开 | 成年被告且选州监正年数，非十六条特别列举方法
theorem attemptedMurder :
    methodCap true true 10 = (true,false) ∧ methodCap true true 11 = (false,false) ∧
    methodCap false true 20 = (false,true) ∧ methodCap false true 21 = (false,false) := by decide

def syringeCap (battery : Bool) (years fine : Nat) :=
  if battery then decide (years ≤ 15 ∧ fine ≤ 5000) else decide (years ≤ 10 ∧ fine ≤ 1000)

--@ 44089 | 注射器袭击与殴打两条并科区间，监禁或罚金额任一过低档上限即可仅过高档 | 固定正州监刑及罚金，法定器具已满足
theorem instrumentPenalty (years fine : Nat) :
   (syringeCap true years fine = true ∧ syringeCap false years fine = false) ↔
   years ≤ 15 ∧ fine ≤ 5000 ∧ (10 < years ∨ 1000 < fine) := by
  simp [syringeCap]
  omega

def armedRobberyFloor (repeated firearm : Bool) :=
  if repeated then (if firearm then 15 else 10) else 5

--@ 44094 | 伪装非枪与持枪不伪装的两个最低年限初犯相同，再犯相差五年 | 分别满足各自再犯前提，不处理双重加重交集
theorem twoFloors (prior : Bool) :
   armedRobberyFloor prior true - armedRobberyFloor prior false = (if prior then 5 else 0) := by
  cases prior <;> decide

def invasion (known remainAware threat injury felonyAssault : Bool) :=
  ((known || remainAware) && (threat || injury),felonyAssault)

--@ 44096 44098 | 入室后才有理由知道有人并威胁即刻用力的无伤情形可触发入侵，18A另需重罪故意袭击 | 固定明知进入他人住宅且携危险武器，无实际用力，injury限故意致伤，重罪意图另给
theorem laterKnowledge :
    invasion false true true false false = (true,false) ∧
    invasion false false true false true = (false,true) ∧
    invasion true false false true true = (true,true) := by decide

def separateGun (control large machine : Bool) (base years : Nat) :=
  (decide (0 < base ∧ base ≤ 15), control && decide ((if large || machine then 10 else 5) ≤ years))

--@ 44097 44092 | 15F既是未遂仍属可判州监之罪，18B另有持控门槛，大容量或机枪条文分别提高下限 | 独立逐条测试18B初次情形，15F最高十五年，仅将其当可判州监输入，不推两罪可累加
theorem predicateTerm :
    separateGun true true false 15 9 = (true,false) ∧ separateGun true false false 16 5 = (false,true) ∧
    separateGun true false true 15 10 = (true,true) ∧ separateGun false false false 1 8 = (true,false) := by decide

def theftIntent (depository purposeCar fear forceOpening completed : Bool) :=
  (depository && (fear || forceOpening),purposeCar && fear,completed)

--@ 44102 44103 | 对保管处威逼开锁未遂与为取车使人恐惧的两条均不依赖最终取得 | 固定相应窃取目的，排其他手段，前者含胁迫未得逞，后者非当然加重
theorem theftOutcome :
    theftIntent true false false true false = (true,false,false) ∧
    theftIntent false true true false false = (false,true,false) ∧
    theftIntent false true true false true = (false,true,true) := by decide

def completeChoice (both bench reasons : Bool) (C days fine : Nat) : Prop :=
  transitSentence both C days fine ∧ (bench = true → days = 0 → reasons = true)

--@ 44071 44139 | 高院或六人陪审庭记录理由未足时只能通过监禁路径，择一旧读下正罚金投影消失，并科新读由九十日见证恢复 | 法定刑与程序一并审核，缺理由不推当然撤判，不模型缓刑
theorem reasonsMatter (C fine : Nat) (ok : 90 ≤ C) (lo : 500 ≤ fine) (hi : fine ≤ 5000) :
    ¬ (∃ d, completeChoice false true false C d fine) ∧
    completeChoice true true false C 90 fine ∧
    completeChoice false true true C 0 fine := by
  refine ⟨?_,?_,?_⟩
  · rintro ⟨d,h⟩
    simp [completeChoice,transitSentence] at h
    omega
  · simp [completeChoice,transitSentence,ok,lo,hi]
  · simp [completeChoice,transitSentence,lo,hi]
    omega

def repeatAssault (age : Nat) (priorA priorB prior18 : Bool) (served : Nat) :=
  (decide (age ≥ 60) && (priorA || priorB || prior18) && decide (served < 12),
   decide (age ≥ 60) && priorA && decide (served < 24))

--@ 44087 44088 44095 | 15B(a)可数15A(a)与18(a)前案，单独15A(a)同型前案时两条减刑阻却相差一年 | 年龄以本次受害人计，分案比较同到二年最低刑的特殊减刑文字，前案含18(a)特指持械对六十岁以上有抢劫或杀人意图，第二输出仅同型前案路径
theorem priorComparison :
    repeatAssault 60 false false true 11 = (true,false) ∧
    repeatAssault 60 true false false 12 = (false,true) ∧
    repeatAssault 60 true false false 24 = (false,false) ∧
    repeatAssault 59 true true true 1 = (false,false) := by decide

def residualAttack (felony otherwiseProvided : Bool) := felony && !otherwiseProvided

--@ 44101 44125 | 不持械强力袭击且意图抢劫已在20条有刑罚时，29条兜底即排除 | 选择州监正年刑检验十年上限，逾限并不会重开兜底
theorem specifiedPenalty (years : Nat) :
    ((decide (years ≤ 10),residualAttack true true) = (false,false)) ↔ 10 < years := by
  simp [residualAttack]

def protectedAct (age : Nat) (forced team injury prior : Bool) :=
  (forced && team,forced && decide (age < 16),
   forced && decide (age < 16) && (team || injury),forced && decide (age < 16) && prior)

--@ 44104 44105 44106 44107 | 强迫共同实施与未满十六的基础、伤害或共同实施加重及前案再犯逐层区分 | 限22(a)共同实施与22B(b)(e)，重伤按13J，其他加重均否，列名前案含少年裁判，分项不推并罚
theorem aggravatingBranches :
    protectedAct 16 true true false true = (true,false,false,false) ∧
    protectedAct 15 true false true false = (false,true,true,false) ∧
    protectedAct 15 true false false true = (false,true,false,true) ∧
    protectedAct 15 true true false false = (true,true,true,false) := by decide

def gapCases (age gap : Nat) (reporter prior : Bool) :=
  (decide (age < 16) && (reporter || decide ((if age < 12 then 5 else 10) < gap)),
   decide (age < 16) && prior)

--@ 44110 44111 | 年龄差严格大于五或十年随十二岁切换，报告人可独立触发，先前列罪另归再犯 | 固定基础构成，十二归较大组，年龄与年龄差取精确整年而非周岁相减，同生月日例
theorem agesTwelve :
    gapCases 11 5 false false = (false,false) ∧ gapCases 11 6 false false = (true,false) ∧
    gapCases 12 10 false true = (false,true) ∧ gapCases 12 11 false false = (true,false) ∧
    gapCases 13 10 true false = (true,false) ∧ gapCases 16 11 true true = (false,false) := by decide

def venueAndName (listedBoth onlyVenue transport origin crime judge : Bool) :=
  (((listedBoth || onlyVenue) && transport && (crime || origin)),listedBoth && !judge)

--@ 44113 44115 44074 | 跨县运送时原县可审不等于名字必在24C明列范围，13F是单列于24A例 | 名字限指定警察法院记录及公开检查，限13F与13B对照，未推其他保密法不适用
theorem privacyList :
    venueAndName false true true true false false = (true,false) ∧
    venueAndName true false true true false false = (true,true) ∧
    venueAndName true false false false true false = (false,true) ∧
    venueAndName true false true false true true = (true,false) := by decide

def severeAssault (age : Nat) (recidivist : Bool) :=
  (recidivist && decide (18 < age),recidivist)

--@ 44112 44114 | 未满十六被害人特殊条的首处再犯文字要求行为人超过十八，普通条首处再犯文字无此附加年龄 | 仅比较各自再犯条件，不主张同案选法，按各自首处再犯条款判断，不判后句二十年下限范围
theorem subsequentThreshold :
    severeAssault 17 true = (false,true) ∧ severeAssault 19 true = (true,true) ∧
    severeAssault 30 false = (false,false) := by decide

def confinement (unauthorized forced relative taking whereDone moved involuntary : Bool) :=
  (unauthorized && forced && involuntary && (whereDone || moved),
   unauthorized && relative && taking && (whereDone || moved))

--@ 44117 44118 44122 44123 | 在行为县外被带到县，两种起诉各有审理连接，亲属违法从监护人处带走不必兼有强拘要件 | 未满十八，第一条取州内强拘违意支，第二条取亲属从合法监护带走支，排父母特例，moved为被带到
theorem carriedCounty :
    confinement true false true true false true false = (false,true) ∧
    confinement true true false false false true true = (true,false) ∧
    confinement true true true true false false true = (false,false) ∧
    confinement true true true true true false true = (true,true) := by decide

def harmfulPurpose (qualifyingAct killOrInjure confinementIntent extortion : Bool) (years : Nat) :=
  (qualifyingAct && killOrInjure,
   confinementIntent && decide ((if extortion then 15 else 10) ≤ years))

--@ 44119 44124 | 致害目的与使失能后拘禁目的分开，后者另有勒索目的才走十五年下限 | 假定26B手段及非法拘禁目的背景与28规定行为分别具备，年限为定期州监
theorem purposeComparison :
    harmfulPurpose true true false false 12 = (true,false) ∧
    harmfulPurpose true false true true 12 = (false,false) ∧
    harmfulPurpose true false true false 12 = (false,true) := by decide

def electronic (age : Nat) (belief move purpose online attempt : Bool) :=
  ((decide (age < 16) || belief) && move && purpose,
   decide (age < 18) && online && attempt)

--@ 44120 44121 | 误信年龄及场所移动引诱与电子引诱未遂有不同年龄和行为门槛 | 首支实际引诱且欲犯列罪，后支明知且属26D(c)列明目的，实际年龄由事实给定，不推他罪
theorem separateEnticement :
    electronic 17 false true true true true = (false,true) ∧
    electronic 18 true true true false false = (true,false) ∧
    electronic 15 false false true true true = (false,true) := by decide

def duelRule (resident arranged localDeath participant attending established : Bool) :=
  (resident && arranged && localDeath && (participant || attending) && !established)

--@ 44126 44137 44149 | 本州约定境外决斗伤者州内死亡，参与者及在场助手各有死亡县路径，成立的境外同罪前判均阻断 | 两类均为州内居民且满足致命伤条件，前判含无罪，助手限受创时在场，非一般前诉
theorem pleadedBar :
    duelRule true true true false true false = true ∧ duelRule true true true true false true = false ∧
    duelRule true true true false true true = false ∧ duelRule true true false true false false = false := by decide

def carrierSafety (inUse control gross radio earphones : Bool) :=
  (inUse && control && gross, inUse && radio && !earphones)

--@ 44127 44140 | 公共载客运输工具的管理重大疏忽与无耳机使用广播设备并非同一主体条件 | 固定正在公共载客使用，后项排其他替代装置，前项限控制管理相关
theorem passengerAndOperator :
    carrierSafety true false false true false = (false,true) ∧
    carrierSafety true true true true true = (true,false) ∧
    carrierSafety false true true true false = (false,false) := by decide

def objectRelease (glass publicWay sporting willful negligent danger aim : Bool) :=
  (glass && publicWay,publicWay && (willful || negligent) && danger,sporting && willful && aim)

--@ 44129 44132 44133 | 公路玻璃不以赛事伤人故意为要，普通物须核危及公众与过错，赛事支要故意及目的 | 固定投掷或落下，排海滩及特别道路，公路兼满足90章way定义
theorem locationRisk :
    objectRelease true true false false true false false = (true,false,false) ∧
    objectRelease false true false false true true false = (false,true,false) ∧
    objectRelease false false true true false false true = (false,false,true) := by decide

def rights (coercion willful rightCovered bias intimidation battery damage injury : Bool) :=
  (coercion && willful && rightCovered,
   bias && intimidation && (battery || damage),bias && intimidation && battery && injury)

--@ 44134 44136 | 非公权力主体威胁强力故意干预权利未遂与纯偏见毁物恐吓可互成单支，两者同时成立不必触发伤害加重 | 37限法定权利且成立干预或未遂，39取殴打或毁物而排独立袭击，偏见须列名原因
theorem biasAndRights :
    rights true true true false false false false false = (true,false,false) ∧
    rights false false false true true false true false = (false,true,false) ∧
    rights true true true true true true false false = (true,true,false) ∧
    rights true true true true true true false true = (true,true,true) := by decide

def biasReason (handicap primarilySubstances otherGround : Bool) :=
  (handicap && !primarilySubstances) || otherGround

--@ 44136 | 主要由酒或受控物质所致的排除仅切掉单靠残障事由者，兼有种族等动机时不冗余地保留独立路径 | 固定151B第1(17)与94C第1定义输入，仅比较特定本条恐吓意图
theorem disabilityExclusion (handicap primarily other : Bool) :
    (biasReason handicap primarily other ≠ (handicap || other)) ↔
    handicap = true ∧ primarily = true ∧ other = false := by
  cases handicap <;> cases primarily <;> cases other <;> decide

def civilPenalty (injury : Bool) (fine : Nat) :=
  (decide (fine ≤ if injury then 10000 else 1000),decide (fine ≤ if injury then 10000 else 5000))

--@ 44134 44136 | 双满足时两条罚金上限只在无伤的一千以上五千以内给不同答案 | 共同成立殴打且伤害由之引起，正美元，同额上限不代表监禁或多元培训相同
theorem finesDiverge (injury : Bool) (fine : Nat) :
    (civilPenalty injury fine).1 ≠ (civilPenalty injury fine).2 ↔
      injury = false ∧ 1000 < fine ∧ fine ≤ 5000 := by
  cases injury <;> simp [civilPenalty] <;> omega

def harassmentPaths (alarm annoyance distress threat : Bool) :=
  ((alarm || annoyance) && distress && threat,alarm && distress)

--@ 44141 44142 | 严重烦扰含特定威胁而无严重惊恐与严重惊恐无威胁可互成单支 | 同一人故意恶意连续行为明知形成模式，客观显著情绪痛苦另核，威胁须意图引起即刻死亡伤害之恐惧，排受保护表达
theorem stalkingContrast :
    harassmentPaths false true true true = (true,false) ∧
    harassmentPaths true false true false = (false,true) ∧
    harassmentPaths true true false true = (false,false) ∧
    harassmentPaths true false true true = (true,true) := by decide

def recruitment (age : Nat) (purpose repeated : Bool) (years : Nat) :=
  decide (age < 18) && purpose && (if repeated then decide (5 ≤ years ∧ years ≤ 10) else decide (3 ≤ years ∧ years ≤ 5))

--@ 44143 | 对未满十八殴打迫入刑事合谋，五年州监两档可容而六年只容再犯 | 已定274章7合谋招募目的，非要求一定为特定帮派或加入成功
theorem gangRecruitment :
    recruitment 17 true true 6 = true ∧ recruitment 17 true false 6 = false ∧
    recruitment 18 true true 6 = false ∧ recruitment 17 true false 5 = true := by decide

def vending (listed vendor officer probable : Bool) (fine : Nat) :=
  (listed && vendor && decide (fine = 1000), officer && probable)

--@ 44147 | 冰淇淋车销售条款罚金为定额，特别无令拘捕授权基于有权者及相当理由而非须先定罪 | 仅罚金选项，登记与销售按6章178C和270章25，理由针对本条，排其他法律
theorem vendingAuthority :
    vending true true false true 1000 = (true,false) ∧
    vending true true true true 999 = (false,true) ∧
    vending false true true false 1000 = (false,false) := by decide

def traffic (commercial promised forced serviceThreat recruit prior : Bool) :=
  (commercial && promised && recruit,
   forced && serviceThreat && recruit,prior && recruit && ((commercial && promised) || (forced && serviceThreat)))

--@ 44148 44150 44151 44152 | 承诺任何价值即可参与商业活动定义，严重伤害威胁用于取得服务另入强迫路径，前案可跨两条 | 固定明知招募及目的，承诺为交换，第二支服务与威胁有因果，前案在先且为50或51定罪或少年裁判
theorem mixedTraffic :
    traffic true true false false true false = (true,false,false) ∧
    traffic false false true true true true = (false,true,true) ∧
    traffic true true true true false true = (false,false,false) := by decide

def trafficVenue (offense plaintiff defendant business : Bool) :=
  offense || plaintiff || defendant || business

--@ 44150 44151 | 两种受害人侵权诉若只查事发县，遗漏恰为其余三地联系的并集去除事发县 | 两条限(a)被害人高院诉讼，business仅被告营业地，不把共同经营等当当然成立
theorem tortCounty (crime claimant respondent business : Bool) :
    (trafficVenue crime claimant respondent business ≠ crime) ↔
    crime = false ∧ (claimant = true ∨ respondent = true ∨ business = true) := by
  cases crime <;> cases claimant <;> cases respondent <;> cases business <;> decide

def fineFlow (onlineFine sex labor organ : Nat) :=
  (decide (10000 ≤ onlineFine ∧ 0 < organ ∧ organ ≤ 50000), onlineFine + sex + labor)

--@ 44121 44153 44154 | 电子引诱再犯与50、51收缴款转专项基金，不从54列举移入器官贩运款 | 固定26D(d)再犯与53(a)成年被害人知情收取利益，按已收全额罚金，另查这两笔各自界限，不推其余款去向
theorem fundAccounts :
    fineFlow 10000 6000 8000 50000 = (true,24000) ∧
    fineFlow 9999 6000 8000 50000 = (false,23999) ∧
    fineFlow 10000 6000 8000 50001 = (false,24000) := by decide

def assetPaths (intended cash restitution vehicle perfected : Bool) :=
  (intended && cash && restitution,intended && vehicle,intended && vehicle && perfected)

--@ 44155 44156 | 预定用于促进50或51的金钱遇赔偿命令须供被害人，车辆可列入而既有完善担保不消灭 | 分别测试同案现金与运载工具，担保已在没收诉立案时完善，不认仅有清单即已没收
theorem victimAssets :
    assetPaths true true true true true = (true,true,true) ∧
    assetPaths true true false true false = (false,true,false) ∧
    assetPaths false true true true true = (false,false,false) := by decide

def trafficRelief (listed possession coerced adult childAdjudication official probability motion : Bool) :=
  (listed && coerced,listed && ((adult && official) || childAdjudication),
   (listed || possession) && probability && motion)

--@ 44157 44159 | 在案胁迫抗辩、裁后可推翻推定和撤销分开，单纯持有分支无本条推定仍可撤销 | 受害人身份及因果另足，listed限共同列举卖淫类，裁后法定处分，成年人公文与少年裁判满足特定条件，probability为最终认定
theorem traffickingMotion :
    trafficRelief false true true true false true true true = (false,false,true) ∧
    trafficRelief true false false true false false true true = (false,false,true) ∧
    trafficRelief true false true false true false false true = (true,true,false) ∧
    trafficRelief true false true true false true true false = (true,true,false) := by decide

def femaleProtection (age : Nat) (licensed necessary requested : Bool) :=
  decide (age < 18) && !(licensed && (necessary || requested))

--@ 44161 | 十八岁门槛与持照者医疗必要或本人请求性别重置的例外相交，习俗及普通家长同意不作抗辩 | 限其他要件给定的60(b)筛选，必要含治疗期间保护健康，不把一般同意当本人特定请求
theorem protectUnderage :
    femaleProtection 17 false false false = true ∧ femaleProtection 18 false false false = false ∧
    femaleProtection 16 true false true = false ∧ femaleProtection 15 true true false = false := by decide

def taken (age : Nat) (contact control weapon : Bool) :=
  (weapon && contact, !weapon && decide (age ≥ 60) && (contact || control))

--@ 44094 44099 | 强取他人财物时武装当身取得与六十岁以上无武装即时控制范围不同 | 固定同时袭击且暴力强取，contact取自人身，首项只验明文当身，不排裁判扩展
theorem immediateControl :
    taken 60 false true false = (false,true) ∧ taken 59 true false false = (false,false) ∧
    taken 60 true false true = (true,false) := by decide

def fireClass (dwelling adjacent ordinary forest reckless malicious motor : Bool) :=
  (malicious && (dwelling || adjacent),malicious && ordinary && !dwelling && !adjacent,
   malicious && motor,reckless && forest)

def firefighter (dwelling adjacent ordinary forest reckless malicious motor injury : Bool) :=
  let v := fireClass dwelling adjacent ordinary forest reckless malicious motor
  (v.1 || v.2.1 || v.2.2.1 || v.2.2.2) && injury

--@ 44163 44262 44309 44339 44072 | 空置住宅、毗邻住宅的商店、孤立普通商店、自有机动车与鲁莽致损他人林木分别经列罪进入消防员因公受伤条 | 固定建筑物或车辆故意恶意焚烧、树林鲁莽因果各自满足，injury含当值且由之导致，未合并处罚
theorem firePredicate :
    fireClass true false false false false true false = (true,false,false,false) ∧
    fireClass false true true false false true false = (true,false,false,false) ∧
    fireClass false false true false false true false = (false,true,false,false) ∧
    firefighter false false false true true false false true = true ∧
    firefighter false false false false false true true true = true ∧
    firefighter true false false false false true false false = false := by decide

def ownSpread (negligent wilful damage city accepts timely : Bool) :=
  ((negligent || wilful) && damage && timely,(negligent || wilful) && damage && !city && accepts)

--@ 44357 44369 | 自地火灾过界损他物，八条市镇灭火费用诉期与九条采纳及城市排除分别影响结果 | timely为请求权发生后两年内，九条只看接受的镇，不以两法重复获赔
theorem fireExpense :
    ownSpread true false true true true true = (true,false) ∧
    ownSpread false true true false true false = (false,true) ∧
    ownSpread true false false false true true = (false,false) := by decide

def insuredDamage (insured attempted fraud malice actual : Bool) :=
  (malice && actual,insured && fraud && (attempted || actual))

--@ 44164 44163 | 受保住宅意图欺骗保险人未遂可先达十条，实际恶意焚烧无保险仍触第一条 | 固定故意，对第一条只看实际点燃或焚毁路径，排教唆帮助
theorem insuredHouse :
    insuredDamage true true true true false = (false,true) ∧
    insuredDamage false false true true true = (true,false) ∧
    insuredDamage true false true true true = (true,true) := by decide

def fireTimes (minutesBefore : Nat) (during malicious : Bool) :=
  (!during && decide (0 < minutesBefore ∧ minutesBefore ≤ 1440),during && malicious)

--@ 44182 44197 | 灾前二十四小时与灾中行为按时间和恶意要求区分 | 固定当处法定设施故意无权毁损，非零分钟，灾前不取精确端点作解释定论
theorem timingOfFire :
    fireTimes 1439 false false = (true,false) ∧ fireTimes 1441 false true = (false,false) ∧
    fireTimes 0 true false = (false,false) ∧ fireTimes 0 true true = (false,true) := by decide

def restitutionLibrary (value paid fine : Nat) :=
  (decide (paid = value),decide (100 ≤ fine ∧ fine ≤ 1000))

--@ 44165 | 图书馆材料毁损的重置赔偿与附加罚款不可用一笔总额替代 | 固定故意毁损及选罚金，按美元，排独立收款规则
theorem libraryValue :
    restitutionLibrary 200 200 100 = (true,true) ∧
    restitutionLibrary 200 100 200 = (false,true) ∧
    restitutionLibrary 200 300 0 = (false,false) := by decide

def deviceTerms (years : Nat) := (decide (10 ≤ years ∧ years ≤ 20),
  decide (10 ≤ years ∧ years ≤ 25),decide (15 ≤ years ∧ years ≤ 25),decide (years ≤ 25))

--@ 44167 44168 44170 44171 | 法定四类公共危险罪各取州监刑时共同区间恰为十五至二十年 | 各案独立已成立102(c)、102A、102B、102C，排授权及未遂，不涉及实施手段或并罚
theorem deviceIntersection (years : Nat) :
    deviceTerms years = (true,true,true,true) ↔ 15 ≤ years ∧ years ≤ 20 := by
  simp [deviceTerms]
  omega

def seizedRule (seized keepSafe convicted final : Bool) :=
  (seized,seized && !keepSafe,convicted,seized && convicted && final)

--@ 44172 | 102至102C查扣即报，不能安全保管才有特定处置裁量，定罪听证不同于最终定罪没收 | 仅法定物件，区分听证、没收与安全处置权
theorem custodySteps :
    seizedRule true false false false = (true,true,false,false) ∧
    seizedRule true true true false = (true,false,true,false) ∧
    seizedRule true true true true = (true,false,true,true) := by decide

def propertyDamage (building vessel listed purpose actual : Bool) :=
  ((building || vessel) && listed && purpose,building && actual)

--@ 44173 44174 | 污损目的法条还及船舶且不以已毁损为该行为门槛，普通建筑损坏条重结果 | 固定故意无权、法定污物行为或另种实际损害，未推未遂规则
theorem damageOrPurpose :
    propertyDamage false true true true false = (true,false) ∧
    propertyDamage true false false false true = (false,true) ∧
    propertyDamage true false true true true = (true,true) := by decide

def fieldFines (fine : Nat) := (decide (50 ≤ fine ∧ fine ≤ 200),decide (fine ≤ 10))

--@ 44175 44177 | 同为故意无权移除时球场门柱和圈地石墙罚金单额无交集 | 仅分别满足各自对象的罚款，排量刑减免
theorem structures (fine : Nat) : fieldFines fine ≠ (true,true) := by
  simp [fieldFines]
  omega

def animalCases (research malicious repeatOffense : Bool) :=
  ((if research then (if malicious then 10 else 5) else 0),if research || !malicious then 0 else if repeatOffense then 10 else 7)

--@ 44176 44188 | 研究设施无权故意干扰与一般恶意伤害他人动物的州监上限因恶意和再犯分别改变 | 两种固定事实独立，第二项排研究设施路径，零仅表示该支不适用
theorem animalCaps :
    animalCases true false false = (5,0) ∧ animalCases false true false = (0,7) ∧
    animalCases false true true = (0,10) ∧ animalCases true true false = (10,0) := by decide

def waterWorks (merchant hinder decrease bridge bank intent : Bool) :=
  (merchant && (hinder || decrease),bridge || (bank && intent))

--@ 44178 44179 | 商业用冰损害须阻碍开采或减值，公共桥损坏与运河堤缺口的特别意图另查 | 固定无权故意，bridge为实际损公桥，bank只验堤上开口而未另成毁损
theorem waters :
    waterWorks true false true false true false = (true,false) ∧
    waterWorks true false false true false false = (false,true) ∧
    waterWorks true true false false true true = (true,true) := by decide

def shippingLoss (destroyed assist plan defraud : Bool) :=
  (destroyed && defraud,assist && plan && defraud)

--@ 44180 44181 | 仅协助装载且同时有毁船计划与诈害目的已入装备路径，不以船已毁为要 | 针对船或货所有人或保险人，毁船路径固定直接行为
theorem maritime :
    shippingLoss false true true true = (false,true) ∧
    shippingLoss true true false true = (true,false) ∧
    shippingLoss true true true false = (false,false) := by decide

def maritimeProof (owner participates invoice protest intent : Bool) :=
  ((owner || participates) && invoice && intent,owner && protest && intent)

--@ 44183 44184 | 船货所有人出示虚假货单或虚假宣誓抗议文书分别进入两条，装货参与人单列货单 | 固定对保险人诈害目的，未兼任船长等，不把仅参与装货视为当然符合111身份
theorem seaPapers :
    maritimeProof true false false true true = (false,true) ∧
    maritimeProof false true true false true = (true,false) ∧
    maritimeProof true true true true false = (false,false) := by decide

def insurer (claim application motor material : Bool) :=
  (claim && material,motor && (claim || application) && material)

--@ 44185 44186 | 车险投保而未索赔可独立进入111B，一般索赔与特种合同在交集同时触发文字 | 固定适格公司、书面虚假证明明知且意图诈害，motor含指定盗抢或综合险
theorem insuranceSubmission :
    insurer false true true true = (false,true) ∧ insurer true false false true = (true,false) ∧
    insurer true false true true = (true,true) ∧ insurer true true true false = (false,false) := by decide

def runnerBar (pecuniary attempt cooperation fraudulent media allowed : Bool) :=
  pecuniary && attempt && cooperation && fraudulent && !(media || allowed)

--@ 44187 | 有偿招揽未遂亦可触定义，但公共媒体及合法转介各自排除 | 给定与法定提供者合作、明知且保险欺诈目的，媒体须合定义
theorem referral (media permitted : Bool) :
    runnerBar true true true true media permitted = true ↔ media = false ∧ permitted = false := by
  cases media <;> cases permitted <;> decide

def orchard (intent took malicious unlicensed : Bool) :=
  (intent && unlicensed,took && malicious && unlicensed,took && unlicensed)

--@ 44189 44191 44194 | 果园意图取果的无权进入、恶意入内偷果及无许可实际取走各门槛不同 | 固定故意进入他人果园，所取为果实，未排其他分支，took包含进入后另起意
theorem fruit :
    orchard true false true true = (true,false,false) ∧
    orchard false true false true = (false,false,true) ∧
    orchard true true true true = (true,true,true) := by decide

def gateHerd (malice leftOpen keeper written posted : Bool) :=
  (malice && leftOpen,keeper && (written || posted))

--@ 44190 44195 | 故意恶意开门留下不关与管理牲畜明令后容其进入分别判断 | 固定无权开栅门及故意容许牲畜入他人果园，告知人合法，单有口头不计书面或张贴
theorem gateAndStock :
    gateHerd true true true false false = (true,false) ∧
    gateHerd false false true false true = (false,true) ∧
    gateHerd true true true true false = (true,true) := by decide

def flower (publicWay another written necessary sale reason : Bool) :=
  let harm := (publicWay || (another && !written)) && !necessary
  (harm,harm && sale && reason)

--@ 44193 | 野生兰花植株损伤例外与后续明知或有理由相信违规的销售分开 | 仅检验采花所合理必要的损伤，非拔挖，私人地须有书面权源
theorem wildFlower :
    flower false true false false true false = (true,false) ∧
    flower false true true false true true = (false,false) ∧
    flower true false false true true true = (false,false) ∧
    flower true false false false true true = (true,true) := by decide

def holdover (direct posted court tenancy : Bool) :=
  (direct || posted || court) && !tenancy

--@ 44198 | 合法起始的住宅逾期占有人即使有直接驱离通知也排除本条，业主须另走民事程序 | 固定无现权继续留在建筑，法院令为特定条款，住宅例只测到期争议
theorem tenantLimit :
    holdover true false false true = false ∧ holdover false false true false = true ∧
    holdover false true false false = true ∧ holdover false false false false = false := by decide

def tow (owner forbidden consent warning : Bool) :=
  (owner,forbidden && (consent || warning))

--@ 44199 44202 | 车主登记只属停车侵入诉的表面证据，非自愿拖走另需禁止与事前通知警方 | 私路或指定地产，警告形式内容另足且未被例外取代，不推拖车即合法
theorem towingProof :
    tow true false false true = (true,false) ∧ tow false true false true = (false,true) ∧
    tow true true false false = (true,false) ∧ tow false true true false = (false,true) := by decide

def repairVisit (bond hours days : Nat) (care damage : Bool) :=
  (decide (bond = 1000 ∧ hours ≤ 8 ∧ days ≤ 30) && care && !damage)

def surveyEntry (necessary notice building privateClient : Bool) :=
  necessary && notice && !building && privateClient

--@ 44200 44201 | 邻墙维修无损与测量入地抗辩不同，八小时工具和年三十日限制不移植给合规测量 | 维修为防损耗所必需、拒准、事先通知警方、快捷复原等均足，测量者已注册且距离合理，损害责任保留
theorem adjoining :
    repairVisit 1000 8 30 true false = true ∧ repairVisit 1000 9 30 true false = false ∧
    repairVisit 1000 8 31 true false = false ∧ repairVisit 1000 8 30 true true = false ∧
    surveyEntry true true false true = true ∧ surveyEntry true true true true = false := by decide

def medicalAccess (order oral posted obstruct threatened : Bool) :=
  let breach := (order || oral || posted) && obstruct
  (breach,breach || threatened)

--@ 44203 | 医疗机构可基于有理由相信即将违反请求衡平救济，无须等到已受阻，三种通知均可 | 固定合格机构，实际受阻指通知后明知堵塞出入，threatened为将发生本条禁止行为，排和平无阻纠察
theorem anticipatedObstruction :
    medicalAccess false false true true false = (true,true) ∧
    medicalAccess false true false true false = (true,true) ∧
    medicalAccess true false false false true = (false,true) ∧
    medicalAccess false false false true false = (false,false) := by decide

def withdrawal (hospital dayImpeding hours marked posted writing : Bool) (elapsed remaining : Nat) :=
  !hospital && dayImpeding && hours && marked && posted && writing &&
   decide (elapsed < min 480 remaining)

--@ 44204 44203 | 医院内虽仍是普通医疗机构，生殖保健特别撤离令排除；营业只余九十分钟时不能按八小时继续 | 固定提供法定服务、当日重大妨碍、签发时营业、25英尺标界及张贴、合格书面命令，remaining为签发至关门分钟
theorem hospitalDistinction :
    medicalAccess true false false true false = (true,true) ∧
    withdrawal true true true true true true 10 90 = false ∧
    withdrawal false true true true true true 89 90 = true ∧
    withdrawal false true true true true true 90 90 = false ∧
    withdrawal false true true true true true 480 600 = false := by decide

--@ 44204 | 只保留八小时会误延的充要条件是闭店已至、尚未八小时且签发其余门槛成立 | 分钟从签发起，闭店即止，比较有效期间不等于命令必发或罚则成立
theorem clinicClock (hospital today hours mark post written : Bool) (elapsed left : Nat) :
    (withdrawal hospital today hours mark post written elapsed left ≠
     (!hospital && today && hours && mark && post && written && decide (elapsed < 480))) ↔
     (!hospital && today && hours && mark && post && written) = true ∧ left ≤ elapsed ∧ elapsed < 480 := by
  unfold withdrawal
  cases h : (!hospital && today && hours && mark && post && written) <;> simp <;> omega

def motorEntry (junction distinguished forbidden : Bool) :=
  !junction || distinguished || forbidden

--@ 44206 44207 | 机动车擅入在公共路与铺装私路交界有双重反例外，持枪目的另需要求离开后仍在 | 同一无权入私地者，给定特定使用目的与机动车要件，forbidden针对进入、leave针对离开
theorem roadJunction :
    let armed := fun leave stays : Bool => leave && stays
    motorEntry true false false = false ∧ motorEntry true true false = true ∧
    motorEntry true false true = true ∧ armed false true = false ∧ armed true true = true := by decide

def cheques (whole : Bool) (cents items : Nat) :=
  !whole && decide (25000 < cents ∨ 3 ≤ items)

--@ 44254 | 公司支票规则若误写且，遗漏恰为非整车且仅满足金额或件数之一 | 固定适格持证人，同客户同日仅此一笔，金额为美分，整车仅是持证人收购
theorem companyCheck (whole : Bool) (cents items : Nat) :
    (cheques whole cents items ≠ (!whole && decide (25000 < cents ∧ 3 ≤ items))) ↔
    whole = false ∧ ((25000 < cents ∧ items < 3) ∨ (cents ≤ 25000 ∧ 3 ≤ items)) := by
  cases whole <;> by_cases ha : 25000 < cents <;> by_cases hb : 3 ≤ items <;> simp [cheques,ha,hb] <;> omega

--@ 44254 | 恰二百五十美元三件与多一美分两件都要求公司支票，整车排除 | 仅(b)(3)(4)，未将整车例外移植到其他分款
theorem converterExamples :
    cheques false 25000 3 = true ∧ cheques false 25001 2 = true ∧
    cheques false 25000 2 = false ∧ cheques true 30000 3 = false := by decide

def markBands (count value : Nat) :=
  (decide (count ≤ 100 ∨ value ≤ 1000),decide ((100 < count ∧ count < 1000) ∨ (1000 < value ∧ value < 10000)),
   decide (1000 ≤ count ∨ 10000 ≤ value))

--@ 44253 | 初犯非制造的首末两档文字交集恰在数量低而总额高或数量高而总额低 | 限(b)(1)(3)无其他升格，按(c)跨标识汇总，未判先后或定罪
theorem overlappingBands (n v : Nat) :
    ((markBands n v).1 = true ∧ (markBands n v).2.2 = true) ↔
    (n ≤ 100 ∧ 10000 ≤ v) ∨ (1000 ≤ n ∧ v ≤ 1000) := by
  simp [markBands]
  omega

--@ 44253 | 同案两种标识分看各只低档，按强制合计后跨中档，另有件少价高双入首末例 | 固定每件正常出售的单价，全额按条文计，排部件，服务数未参与
theorem aggregateMarks :
    markBands 60 720 = (true,false,false) ∧
    markBands (60+60) (720+720) = (false,true,false) ∧
    markBands 20 10000 = (true,false,true) := by decide

def notices (warning official otherwiseSet performance licensed before will malice : Bool) :=
  (warning && will,official && !otherwiseSet && will && malice,performance && licensed && before && will && malice)

--@ 44208 44211 44212 | 警示侵入告示不要求恶意，法定张贴一般条保留另有规定，演出广告另限有证且尚未举行 | 固定撕除、非合法控制处，行为人无放任无故替代分支
theorem signs :
    notices true true true false false false true false = (true,false,false) ∧
    notices false true false true true false true true = (false,true,false) ∧
    notices false false false true true true true true = (false,false,true) := by decide

def institutions (statePlace departOrder publicWater forbidden pollution repeatConv : Bool) :=
  ((statePlace && departOrder), if publicWater && forbidden then
    (if pollution then (if repeatConv then 10000 else 5000) else 1000) else 0)

--@ 44209 44210 | 指定公立机构命离不走与公共水设施禁入后故意擅入，后者污染目的再犯影响罚金额 | 固定拒离和独立擅入要件，首项仅123后半，第二输出为上限且零表未入，重犯限(b)
theorem publicSites :
    institutions true true false false false false = (true,0) ∧
    institutions false false true true false true = (false,1000) ∧
    institutions false false true true true false = (false,5000) ∧
    institutions false false true true true true = (false,10000) := by decide

def posted (required written complaint malicious tag intent : Bool) :=
  (!required && !written && complaint,malicious,tag && intent)

--@ 44213 44214 44215 | 未先获书面许可且有权人投诉的非法定张贴与恶意毁损及团体涂记意图分开 | 固定他物张贴，126A另有故意恶意实际标损，126B给定标签团体行为，不判断126B罚金歧义
theorem postedMarks :
    posted false false true false false false = (true,false,false) ∧
    posted true false true true false false = (false,true,false) ∧
    posted false false false false true true = (false,false,true) := by decide

def schoolAction (site wrongful intimidation listed harm parent judgment : Bool) :=
  let wrong := (site && wrongful) || (intimidation && listed)
  (wrong && harm,wrong && harm && parent && judgment)

--@ 44217 44136 44218 | 毁损学校或因列名事由毁物恐吓可独立支持民诉，损失及未解放未成年判决再接家长责任 | 固定相应要件和毁物事实，harm为原告因果损失，parent含法定监护，未另要求刑事定罪
theorem propertyRemedy :
    schoolAction true true false false true true false = (true,false) ∧
    schoolAction false false true true true true true = (true,true) ∧
    schoolAction true true true true false false false = (false,false) := by decide

def defaceFine (value loss : Nat) :=
  (max 1500 (3*value),if loss > 5000 then 3*value else max 2000 (3*value))

--@ 44214 44217 | 普通涂损与学校财产两种罚款上限在损失不超五千时相等恰当且仅当标的三倍值达两千 | 仅各自处罚上限，两条共同事实，不判双重处罚，价值与损失分输
theorem defaceCeil (v l : Nat) (h : l ≤ 5000) :
    (defaceFine v l).1 = (defaceFine v l).2 ↔ 2000 ≤ 3*v := by
  simp [defaceFine,Nat.not_lt.mpr h]
  omega

def markedMilk (can caseId changed taken permission : Bool) :=
  (can && changed && !permission,caseId && taken && !permission)

--@ 44219 44250 | 奶罐经销标志的明知故意涂盖与永久标记塑料奶箱的拿走或据为己有不等价 | 两案都排除所有人许可，罐仅看第一分支
theorem dairyCases :
    markedMilk true false true false false = (true,false) ∧
    markedMilk false true false true false = (false,true) ∧
    markedMilk true true true true true = (false,false) := by decide

def jailMonths (state county : Bool) (months : Nat) :=
  (state && decide (months ≤ 36),county && decide (6 ≤ months ∧ months ≤ 30))

--@ 44220 44222 | 州惩教机构和县看守所囚犯毁物不同档，同为公物并故意恶意时五个月和三十一个月均落在县档外 | 分别假定符合各机构及公物范围，只验正刑期上限与县档下限
theorem jailDamage :
    jailMonths true false 31 = (true,false) ∧ jailMonths false true 31 = (false,false) ∧
    jailMonths false true 5 = (false,false) ∧ jailMonths false true 6 = (false,true) := by decide

def hotelFire (responsible aware threat damaged : Bool) :=
  (responsible && aware,responsible && aware && threat,damaged)

--@ 44234 44221 | 旅馆知火即须报消防部门，客房蔓延威胁另须鸣警，恶意损设施的保证善行命令独立 | 负责人含经理不在的实际负责人，damaged指另已依13条定罪，非疏忽漏报
theorem guestSafety :
    hotelFire true true false false = (true,false,false) ∧
    hotelFire true true true false = (true,true,false) ∧
    hotelFire false false false true = (false,false,true) := by decide

def treeArrest (caught sunday malicious injury : Bool) (nextDay : Nat) :=
  caught && sunday && (malicious || injury) && decide (nextDay ≤ 1)

--@ 44223 | 周日现场恶意毁损才考虑本例无令拘留时间上限，不能延到后天 | 仅周日且现场的保守子域，不解释树木独立分支，排投诉和取得令状更早终止
theorem detentionDay :
    treeArrest true true true false 1 = true ∧ treeArrest true true true false 2 = false ∧
    treeArrest false true true false 0 = false := by decide

def buoyFine (injured : Bool) (third : Nat) :=
  (decide (3*third ≤ if injured then 100 else 50),third,2*third)

--@ 44227 | 美国政府导航标浮系泊与故意破坏的罚金档令相同整数分成可行性不同 | 固定可航州水域，选罚款且整三美元，后两项给投诉人和州
theorem markerShares :
    buoyFine false 16 = (true,16,32) ∧ buoyFine false 17 = (false,17,34) ∧
    buoyFine true 33 = (true,33,66) := by decide

def damCases (mill jurisdiction dam withdrawal farm : Bool) :=
  (mill && !jurisdiction,dam || withdrawal,farm)

--@ 44229 44230 44231 | 州内合法磨坊受坝蓄水损害有法院排除，毁坝或无权放水及农业输水设备损坏另走各条 | mill含无权明知及州公民等，jurisdiction指州法院可消除该坝，其余各有故意及权源要求
theorem millRemedies :
    damCases true true true false false = (false,true,false) ∧
    damCases true false false false false = (true,false,false) ∧
    damCases false false false true true = (false,true,true) := by decide

def identifier (motor malice machine conceal priorKnowledge : Bool) :=
  (motor && malice,machine && conceal,motor && priorKnowledge)

--@ 44232 44233 | 车辆编号故意恶意更动与机器编号隐匿身份目的不同，持有已改车辆并应知另生表面证据 | 固定各自改动，机器排其他目的，第三项限占有且达到知情标准，未推定有罪
theorem numberEvidence :
    identifier true false false false true = (false,false,true) ∧
    identifier false false true true false = (false,true,false) ∧
    identifier true true false false false = (true,false,false) := by decide

def dealerEvidence (dealer changed intent : Bool) (damages : Nat) :=
  (dealer && changed,changed && intent,max 1500 (3*damages))

--@ 44237 44238 | 里程变更经销商证据门槛可与误导买方特定目的区分，民事金额在实际损害500美元处切换 | 固定有意改里程已触141，赔付另加费用，表面证据不当终局认定
theorem mileage :
    dealerEvidence true true false 499 = (true,false,1500) ∧
    dealerEvidence false true true 500 = (false,true,1500) ∧
    dealerEvidence true true true 501 = (true,true,1503) := by decide

def dealerBook (copper gold : Bool) (cents : Nat) :=
  (copper || (gold && decide (cents ≥ 5000)),gold)

--@ 44239 44240 | 商户回收铜线无五十美元门槛，金银铂入簿按单件而卖家带照证件条未写金额门槛 | 固定经营性购买，后项限交易前出示证件
theorem scrapBook :
    dealerBook true false 4999 = (true,false) ∧ dealerBook false true 4999 = (false,true) ∧
    dealerBook false true 5000 = (true,true) := by decide

def mediaTransfer (gain consent live sale package properUse officer : Bool) :=
  let scope := !(properUse || officer)
  (scope && sale && !consent,scope && gain && live && !consent,scope && gain && !package)

--@ 44242 44243 44244 44245 | 未获许可转录出售、营利无许可录现场与营利包装信息缺失有不同条件，法定执法排除可同时生效 | 各场景均明知，第三支为出售，首支转录待售，非归档播送，执法限合法履职
theorem recordingRights :
    mediaTransfer true true false true false false false = (false,false,true) ∧
    mediaTransfer false false false true true false false = (true,false,false) ∧
    mediaTransfer true false true true false false true = (false,false,false) ∧
    mediaTransfer true false true true true false false = (true,true,false) := by decide

def quantityBands (audio audiovisual : Nat) :=
  (decide ((100 ≤ audio ∧ audio < 1000) ∨ (7 ≤ audiovisual ∧ audiovisual < 65)),
   decide (1000 ≤ audio ∨ 65 ≤ audiovisual))

--@ 44246 | 声音与视听件数各满足不同档时，中档及上档文字可同时为真 | 143E(ii)误植less the 65按小于65条件给定，各类件数不重计，不判优先或能否混同一罪
theorem mediaRanges :
    quantityBands 99 6 = (false,false) ∧ quantityBands 100 6 = (true,false) ∧
    quantityBands 100 65 = (true,true) ∧ quantityBands 1000 64 = (true,true) := by decide

def cinema (capable consent unlawful official reasonable proper convicted : Bool) :=
  (capable && !consent && unlawful && !official,reasonable && proper,convicted)

--@ 44241 44247 44248 44249 | 影院行为成立、合理拘留抗辩与定罪后得处置设备分别判断 | 限放映中明知操作具备记录或传播影片一部功能，排合法执法，proper含授权地点合理方式时长，reasonable含企图
theorem screening :
    cinema true false true false true false false = (true,false,false) ∧
    cinema true true true false true true false = (false,true,false) ∧
    cinema true false true false true true true = (true,true,true) := by decide

def dayEntry (broken felony fear : Bool) :=
  (broken && !felony,broken && felony && fear,broken && felony && !fear)

--@ 44257 44258 44259 | 白日破入建筑以轻罪意图和重罪意图再按合法在场人恐惧分流，恰一条 | 固定为轻罪或重罪二选一，依法在内的业主同人，排夜间与其他门径
theorem daytimeSplit (felony fear : Bool) :
    dayEntry true felony fear = (true,false,false) ∨
    dayEntry true felony fear = (false,true,false) ∨
    dayEntry true felony fear = (false,false,true) := by
  cases felony <;> cases fear <;> decide

def houseNight (lawful armed later attack : Bool) :=
  (lawful && (armed || later || attack),!(armed || later || attack))

--@ 44235 44255 | 夜间破入住宅的14与15两支均排除恰在无人在内且携武器或在内取得武器等 | 固定重罪故意，attack须针对合法在场人，未推事实空白等于不罚
theorem absentResident (lawful armed later attack : Bool) :
    houseNight lawful armed later attack = (false,false) ↔
      lawful = false ∧ (armed || later || attack) = true := by
  cases lawful <;> cases armed <;> cases later <;> cases attack <;> decide

--@ 44261 44264 44265 | 不破入时白天进货柜的重罪意图已可入罪，铁路车辆对应支限夜，实际偷取另判 | 分别测试两类，排破入，货柜偷窃不预设重罪意图
theorem freight :
  let paths := fun rail container night felony theft : Bool =>
    (rail && night && felony, container && felony, container && theft)
  paths true false false true false = (false,false,false) ∧
  paths false true false true false = (false,true,false) ∧
  paths false true true false true = (false,false,true) ∧
  paths true false true true false = (true,false,false) := by decide

--@ 44266 44268 44269 | 火警移出财物被窃与灾时移走两日不返不报可分开，指定前罪被要求能还不还另检 | 固定23条财物已移走且通知对象正确；21条另案指定前罪，24条为火警移出失窃
theorem fireReturn :
  let recover := fun asked able withheld returned reported theft : Bool =>
    (asked && able && withheld,!(returned || reported),theft)
  recover false true true false true true = (false,false,true) ∧
  recover true false true false false false = (false,true,false) ∧
  recover true true true false true false = (true,false,false) := by decide

--@ 44267 44223 | 家禽圈舍窃意进入与周日现行恶意破坏，次日仍可能受不同无令时限检验 | 家禽情形周一进入不停表，另例周日行为，排更早法定终止，输出仅查持续时长
theorem privateDetention :
  let cap := fun h day : Nat => (decide (h ≤ 24),decide (day ≤ 1))
  cap 24 1 = (true,true) ∧ cap 25 1 = (false,true) ∧ cap 40 2 = (false,false) := by decide

--@ 44270 44099 | 从人身行窃高龄分支与无武装强取高龄分支年龄差恰为六十至六十四周岁 | 两罪分别足，单比受害人年龄，非同案择罪
theorem twoAges (age : Nat) : (¬ age ≥ 65 ∧ age ≥ 60) ↔ 60 ≤ age ∧ age ≤ 64 := by omega

--@ 44272 44302 | 工具再犯罚金定额与自行车第二次十美元以上条件，在一百以下边界区分 | 独立案件，各自对象及地点已足；第二输出仅该条适用，不推一般罪罚
theorem stolenEquipment :
  let caps := fun (later : Bool) (fine bikeValue : Nat) =>
    (if later then decide (fine = 100) else decide (fine ≤ 100),decide (10 < bikeValue))
  caps true 99 10 = (false,false) ∧ caps false 99 11 = (true,true) ∧
  caps true 100 10 = (true,false) := by decide

--@ 44273 44274 | 受保车辆诈保藏匿可为自己车辆，知或应有理由知系赃车才走指定28(a)隐匿路径 | 固定已藏车、保险为盗窃险，排其他损车取件支
theorem hiddenCar :
  let bars := fun covered fraud stolen knew reason : Bool =>
    (covered && fraud,stolen && (knew || reason))
  bars true true false false false = (true,false) ∧ bars false false true false true = (false,true) ∧
  bars true false true false false = (false,false) := by decide

--@ 44275 44277 | 同一登记车先失窃后烧毁会并生向警方和消防部门分别签署宣誓声明义务 | 报警另含挪用，不把报其中一方当作另一方履行
theorem vehicleReports :
  let needs := fun stolen misapplied fire sentPolice sentFire : Bool =>
    ((stolen || misapplied) && !sentPolice, fire && !sentFire)
  needs true false true true false = (false,true) ∧ needs false true true false true = (true,false) ∧
  needs true false true false false = (true,true) := by decide

def storeRights (cents : Nat) (gun : Bool) :=
  (decide (cents < 25000),decide (25000 ≤ cents) && (gun || decide (120000 < cents)))

--@ 44279 44280 | 零售价值不足二百五十排除一般盗窃条，正好该数排除消失，一般高档非枪严格越过一千二百 | 已同时具备两条偷窃文字且一般价值等于零售价，后项限30(1)高档候选，不推可并罚
theorem merchandise :
    storeRights 24999 true = (true,false) ∧ storeRights 25000 false = (false,false) ∧
    storeRights 120000 false = (false,false) ∧ storeRights 120001 false = (false,true) ∧
    storeRights 25000 true = (false,true) := by decide

--@ 44281 44282 | 特定装置持有另需明知与盗窃帮助目的，票据持有另需诈害商户目的 | 仅30B(b)与30C持有支，给定对象已合定义
theorem retailPurpose :
  let paths := fun device knowledge theft receipt fraud : Bool =>
    (device && knowledge && theft,receipt && fraud)
  paths true true false true true = (false,true) ∧ paths true true true true false = (true,false) ∧
  paths true false true true false = (false,false) := by decide

def groupTheft (group within resell : Bool) (first second : Nat) :=
  (group && within && resell && decide (250000 < first+second),
   group && within && resell && decide (1000000 < first+second))

--@ 44283 | 在180日期间共同行动并为转售，同一零售系列可合计时，逐笔低于普通门槛仍可越过 | 与至少二人，金额美分，合计为可用路径非强制，一万整不达加重
theorem aggregation :
    groupTheft true true true 125000 125000 = (false,false) ∧
    groupTheft true true true 125000 125001 = (true,false) ∧
    groupTheft true true true 500000 500000 = (true,false) ∧
    groupTheft true true true 500001 500000 = (true,true) ∧
    groupTheft true false true 500001 500000 = (false,false) := by decide

--@ 44284 44286 44288 44289 | 赊购仅口头虚称支付能力时签名和剥夺财物分支均受排除，已用书面签署才移除该挡，不移植至33的另得付款展期 | 假设同笔基础行为、文书可构伪造和展期取得各足；非一般欺诈豁免
theorem purchaseCredit :
  let paths := fun deferred written signed signature property extension : Bool =>
    let openGate := !deferred || (written && signed)
    (openGate && signature,openGate && property,extension)
  paths true true false true true true = (false,false,true) ∧
  paths true true true true true false = (true,true,false) ∧
  paths false false false false true false = (false,true,false) := by decide

--@ 44287 44288 | 商业计算服务欺诈未遂与三十四条诱使相对人实际放弃利益按结果区分 | 限虚假陈述且有诈骗目的，前者服务有偿，排独立财物取得
theorem paidService :
  let g := fun paid attempted parted : Bool => (paid && (attempted || parted),paid && parted)
  g true true false = (true,false) ∧ g true false true = (true,true) ∧ g false true true = (false,false) := by decide

--@ 44285 44298 44299 | 承运代收款违令或未经同意与建筑贷款未付清挪用分别触发，船长转占船员款不因合伙身份当然排除 | 三个独立受托资金情形，船长已欺诈转占，承运款已欺诈处置，建筑款有指定担保
theorem entrustedFunds :
  let g := fun crew converted contrary consent fullyPaid diverted : Bool =>
    (crew && converted,contrary || !consent,!fullyPaid && diverted)
  g true true false true true true = (true,false,false) ∧
  g true false true true true true = (false,true,false) ∧
  g false false false false false true = (false,true,true) := by decide

--@ 44292 | 退票收通知后两日内补清本金、费用及拒付费只消除指定表面证据，不改变按取得结果区分未遂的模型 | 针对开立人，固定已另证明诈意与明知不足，按日无顺延
theorem dishonored :
  let g := fun (days : Nat) (principal costs obtained : Bool) =>
    (!(decide (days ≤ 2) && principal && costs),obtained)
  g 2 true false true = (true,true) ∧ g 2 true true true = (false,true) ∧
  g 3 true true false = (true,false) := by decide

--@ 44293 44294 44295 | 无卡面适格持卡人同意而盗取，后续诈取金额恰一千二百不达37C(d)高档条件 | 合格发行人签发，持卡人为卡面并受益人，整体有诈意，排其他取卡和用卡路径
theorem cardThreshold :
  let g := fun (named benefit consent stole : Bool) (dollars : Nat) =>
    let theft := named && benefit && !consent && stole
    (theft,theft && decide (1200 < dollars))
  g true true false true 1200 = (true,false) ∧ g true true false true 1201 = (true,true) ∧
  g true true true true 1600 = (false,false) := by decide

--@ 44297 | 冒名欺诈条不要求已取得付给，另有骚扰支，受害人财务损失定义不能反加作全部构成 | 明知待证意图输入，使用身份信息且无明确授权，第二项限自然人遭财务损失
theorem identityLoss :
  let g := fun fraud attempt harass loss : Bool => (fraud && (attempt || harass),loss)
  g true true false false = (true,false) ∧ g true false true false = (true,false) ∧
  g true true false true = (true,true) := by decide

--@ 44301 | 先后两次经起诉书定罪与同庭三件不同盗窃两条路径互不涵盖 | 第一支须后罪在前定罪后，正犯或事前从犯，第二项计不同罪
theorem notorious :
  let g := fun (prior later : Bool) (count : Nat) => (prior && later) || decide (count ≥ 3)
  g false false 2 = false ∧ g false false 3 = true ∧ g true true 1 = true ∧ g true false 1 = false := by decide

--@ 44303 44304 | 特定银行印件偷取与印制或保管人员未经银行知情同意留存分别进入同一目的限制 | 固定当作真品行使的诈害目的，第二条经前条定义对象
theorem printing :
  let g := fun blank theft staff keep : Bool => (blank && theft,blank && staff && keep)
  g true true false false = (true,false) ∧ g true false true true = (false,true) ∧
  g false true true true = (false,false) := by decide

--@ 44307 44266 | 被捕时警员保全列单，定罪后返失主，另与本人有能力经请求拒还的责任分开 | 固定涉窃被捕、标的同一，拒还另须21列罪定罪，未推所有权争议
theorem recoveredItems :
  let g := fun arrest conviction demand able refuse : Bool =>
    (arrest,arrest && conviction,conviction && demand && able && refuse)
  g true false true true true = (true,false,false) ∧
  g true true true false true = (true,true,false) ∧ g true true true true true = (true,true,true) := by decide

--@ 44310 44311 | 州库任职者库内欺诈本身与地方官侵占所属或保管财产各有身份范围 | 各自独立事实，地方支取实际欺诈转占
theorem publicCustody :
  let g := fun staff fraud officer owned held diverted : Bool =>
    (staff && fraud, officer && (owned || held) && diverted)
  g true true false false false false = (true,false) ∧ g false false true false true true = (false,true) ∧
  g true false true false false true = (false,false) := by decide

--@ 44312 44313 44314 | 银行占有本行款的转占不问保管委托，串谋取款可归于雇员，53A一般挪用支排前两类 | 固定法定银行人员、外人以非法合谋诈取或员工直接转占，53A仅首支
theorem bankAttribution :
  let g := fun direct outside agreement misapplied : Bool =>
    let attributed := direct || (outside && agreement)
    (attributed,misapplied && !attributed)
  g false true true true = (true,false) ∧ g false true false true = (false,true) ∧
  g true false false false = (true,false) := by decide

--@ 44315 44316 | 银行职员明知破产容许收存款与清算代理人擅用因任职占有的财物分别判断 | 给定任命或职员资格，后支限故意挪用
theorem liquidation :
  let g := fun knew accept permit officePossession misapplied : Bool =>
    (knew && (accept || permit),officePossession && misapplied)
  g true false true false true = (true,false) ∧ g false true false true true = (false,true) ∧
  g true true false true true = (true,true) := by decide

--@ 44317 44367 | 经纪人背离书面指示转占与受托销售人以托物为自己借款质押两条独立 | 共同假定违反诚信且诈意，分别已受托，后者并非必须有书面指示
theorem agents :
  let g := fun written contrary converts pledge proceeds : Bool =>
    (written && contrary && converts,pledge || proceeds)
  g false true true true false = (false,true) ∧ g true true true false false = (true,false) ∧
  g false false false false true = (false,true) := by decide

--@ 44319 44320 | 自愿团体普通成员经交付后侵占团体财物可成立简易盗窃，任职者另及因职务管领的他物 | 固定对象可窃且实际诈占，成员利益非豁免
theorem membershipAssets :
  let g := fun staff owned care delivered : Bool =>
    (staff && (owned || care),owned && delivered)
  g false true false true = (false,true) ∧ g true false true false = (true,false) ∧
  g true true true true = (true,true) := by decide

--@ 44321 44163 44262 | 仅协助企图而无实际焚烧时仍可覆盖住宅及前条其他建筑，但不等于已完成焚烧 | 故意恶意且达未遂程度，普通建筑排住宅毗邻等，不从时间先后推自动双罚
theorem attemptBuildings :
  let g := fun home listed attempted helped actual : Bool =>
    ((home || listed) && attempted && helped,home && actual,!home && listed && actual)
  g true false true true false = (true,false,false) ∧ g false true true true false = (true,false,false) ∧
  g false true false false true = (false,false,true) := by decide

--@ 44323 44324 44327 | 明知收赃与作为贷款担保接受被盗商业秘密范围不同，三件同次定罪可独立成惯常收赃 | 明知已证，商业秘密取30定义，第三项仅实质收赃已定罪并具同类前案或同庭计数
theorem receiving :
  let g := fun (ordinary secret collateral prior : Bool) (count : Nat) =>
    (ordinary,secret && collateral,ordinary && (prior || decide (3 ≤ count)))
  g false true true false 0 = (false,true,false) ∧ g true false false false 2 = (true,false,false) ∧
  g true false false false 3 = (true,false,true) ∧ g true false false true 1 = (true,false,true) := by decide

--@ 44325 44283 | 一般跨县合并须另可并审且法院有至少一罪管辖，有组织零售盗窃另可取任一涉店行窃县 | 两路径检验不推排他，零售系列满足法定聚合及转售等条件
theorem joiningCounties :
  let g := fun joinable oneCourt theftCounty : Bool => (joinable && oneCourt,theftCounty)
  g false true true = (false,true) ∧ g true true false = (true,false) ∧
  g true false false = (false,false) := by decide

--@ 44328 44329 | 无权恶作剧使用非机动车与租车欺诈里程陈述测试区分 | 固定他人车辆，排他物及合法保管人同意，陈述含租前预定与租后实际里程
theorem carriage :
  let g := fun motor right hired fraud prior afterUse : Bool =>
    (!motor && !right,hired && fraud && (prior || afterUse))
  g true true true true false true = (false,true) ∧ g false false false true true false = (true,false) ∧
  g true false false false false false = (false,false) := by decide

--@ 44330 44331 | 超越法定或公司有效授权的股份发行与诈给无权人不以彼此成立为前提 | 取实际发行，第二项固定欺诈意图
theorem corporateLimits :
  let g := fun (count statute vote : Nat) (wrongRecipient : Bool) =>
    (decide (statute < count ∨ vote < count),wrongRecipient)
  g 10 10 9 false = (true,false) ∧ g 10 10 10 true = (false,true) ∧ g 10 9 10 true = (true,true) := by decide

--@ 44332 44335 | 公司簿册意图欺诈遗漏与30章39R记录明知故意遗漏可因意图和对象分流 | 固定有义务记实项而未记，67取首支，67C可间接造成
theorem contractingBooks :
  let g := fun officer fraud subject knowledge intentional : Bool =>
    (officer && fraud,subject && knowledge && intentional)
  g true false true true true = (false,true) ∧ g true true false true true = (true,false) ∧
  g true true true true true = (true,true) := by decide

--@ 44333 44334 | 公共采购重大误导样件与明知虚假公共请求可在不同阶段独立触发 | 固定主管机关，前者故意提交，后者知情虚假债权请求，不把后者限定采购
theorem procurement :
  let g := fun publicBuy misleading material claim knowingly : Bool =>
    (publicBuy && misleading && material,claim && knowingly)
  g true true true false false = (true,false) ∧ g false true true true true = (false,true) ∧
  g true true false true false = (false,false) := by decide

--@ 44337 44338 44340 | 已登记团体徽章冒充、工会标识诈用和未经授权退伍组织物业标志分流 | 非成员故意使用，退伍组织限列名且虚称为会址，工会条取150A范围
theorem associationMarks :
  let g := fun registered pose union fraud veteran place : Bool =>
    (registered && pose,union && fraud,veteran && place)
  g true true true false false false = (true,false,false) ∧
  g false true true true false false = (false,true,false) ∧ g false false false false true true = (false,false,true) := by decide

--@ 44341 44342 44343 | 冒充入会收款与明知使用近似名称、书面诈用在先名称分别有权限和近似条件 | 固定合格组织，第三项含在州使用优先权，第二项近似限可混淆仿冒
theorem similarName :
  let g := fun authority fee deceptive knowing written priority : Bool =>
    (!authority && fee,deceptive && knowing,!authority && written && priority && deceptive)
  g false true false true false false = (true,false,false) ∧
  g true false true true true true = (false,true,false) ∧ g false false true true true true = (false,true,true) := by decide

--@ 44344 44323 | 假冒正常营业诈取实物后，知其来源的受让人还需独立诈意才入特定收受支 | 固定原行为诈意及普通交易虚假陈述，受让人实际收受，排普通盗赃路径
theorem courseOfTrade :
  let g := fun obtained knew purpose : Bool => (obtained,obtained && knew && purpose)
  g true true false = (true,false) ∧ g true false true = (true,false) ∧ g true true true = (true,true) := by decide

--@ 44345 44374 | 公司人员无权利用公司信用自利和发布歪曲公司价值的诈欺文件各有独立触发 | 第一支故意借名，第二支故意且诈意，限虚假或故意夸大并有改变表观价值倾向
theorem apparentValue :
  let g := fun own authorized falseItem exaggerated trend : Bool =>
    (own && !authorized,(falseItem || exaggerated) && trend)
  g true false false false true = (true,false) ∧ g false true false true true = (false,true) ∧
  g true true true false false = (false,false) := by decide

--@ 44346 44279 44353 | 骗术取得财物按同值窃罪处理时普通低档与高档不同于普通法严重诈骗独立州监上限 | 非枪仅取30(1)，州监最高年数零表该项未给此种刑，不推普通法罪同时成立
theorem fraudScale :
  let g := fun value : Nat => (if 1200 < value then 5 else 0,10)
  g 1200 = (0,10) ∧ g 1201 = (5,10) := by decide

--@ 44347 44348 | 未经授权操作未遂与意图供诈骗而赠与特定器具并不要求同一行为 | 仅法定收费装置及特定客体，排已获服务其他路径
theorem serviceCharge :
  let g := fun attempt authorized gave intent : Bool =>
    (attempt && !authorized,gave && intent)
  g true false false true = (true,false) ∧ g false false true true = (false,true) ∧ g true true true false = (false,false) := by decide

def giftChecks (months : Nat) (payUse reduces fee onCard onWrap tip consent : Bool) :=
  (decide (months < 84) && !payUse,reduces,fee && !(onCard || onWrap),tip && !consent)

--@ 44349 44350 44351 44352 | 七年有效期的使用时付款例外、缩水费本身、费用告知和小费同意四项互不替代 | 仅255D章1定义礼券，使用时始有付款义务，第一输出限销售，告知为印在券或包装
theorem certificatePaths :
  giftChecks 83 false false false false false false false = (true,false,false,false) ∧
  giftChecks 83 true true true true false false false = (false,true,false,false) ∧
  giftChecks 84 false false true false false false false = (false,false,true,false) ∧
  giftChecks 84 false false true false true true false = (false,false,false,true) := by decide

--@ 44350 44351 | 已披露也不能消除减损型费用，遗漏披露独立改变筛选结果恰在不缩水且无任一载体 | 假定有单项费用，排其他违例
theorem voucherDisclosure (reduces card packagePrint : Bool) :
    (reduces || !(card || packagePrint)) ≠ reduces ↔ reduces = false ∧ card = false ∧ packagePrint = false := by
  cases reduces <;> cases card <;> cases packagePrint <;> decide

--@ 44354 44355 | 银纯度两标识门槛不同，黄金成色标高超过一克拉才中该支 | 银千分数按最低含量读，金成色取整克拉且整件标示，不判镀层重量分支
theorem assay :
  let g := fun silver actual marked : Nat => (decide (silver ≥ 925),decide (silver ≥ 900),decide (actual+1 < marked))
  g 900 16 17 = (false,true,false) ∧ g 899 16 18 = (false,false,true) ∧ g 925 18 18 = (true,true,false) := by decide

--@ 44356 44376 | 仅仿制皮毛不等于表示真品，虚假动物谱系书面明知展示无需另取得注册 | 限以销售或交换为目的等要件及谱系展示支
theorem animalClaims :
  let g := fun imitation genuine written pedigree knew : Bool =>
    (imitation && genuine,written && pedigree && knew)
  g true false true true true = (false,true) ∧ g true true false true true = (true,false) ∧
  g true true true true false = (true,false) := by decide

--@ 44361 44362 44365 | 抵押或租赁动产出售双重欠缺与租物无书面同意销售不同，已告知买方可分流 | 同一类出售分别具备相应身份，第三支另假定87所需意图，排其他转化抗辩
theorem buyerNotice :
  let g := fun mortgage rent written informed : Bool =>
    (mortgage && !written && !informed,rent && !written && !informed,rent && !written)
  g true false false false = (true,false,false) ∧ g false true false true = (false,false,true) ∧
  g false true true false = (false,false,false) := by decide

--@ 44363 44364 | 债未届期未经授权处分担保物与受领者明知且意图诈欺分别举证 | 固定债权人处置已质物及受方收受
theorem securityTransfer :
  let g := fun due authorized known fraud : Bool => (!due && !authorized,known && fraud)
  g false false true false = (true,false) ∧ g true false true true = (false,true) ∧ g false true false true = (false,false) := by decide

--@ 44365 | 届满后十日的不还与妥善催还后十日的意图表面证据，只有两末日之间会出现前者超期后者未超 | 同日计数，妥善实际通知，未另有虚假身份，非有罪推定
theorem returnClocks (expiry demand returned : Nat) :
    ((expiry + 10 < returned) ∧ ¬ demand + 10 < returned) ↔
      expiry < demand ∧ expiry+10 < returned ∧ returned ≤ demand+10 := by omega

--@ 44366 44275 | 租车失窃登记车主的报案与承租人报案可并存，超出控制而无失窃或挪用时另有87A | 适格登记车主，承租人与其不同，输出为29所述警方声明及87A警方报告，不判一份文件足两者
theorem leasedCar :
  let g := fun leased theft misappropriation beyond : Bool =>
    (theft || misappropriation,leased && (theft || beyond))
  g true false false true = (false,true) ∧ g false true false true = (true,false) ∧ g true true false true = (true,true) := by decide

--@ 44368 44370 | 虚报个人学位与诈称院校背书各有书面性及不同对象 | 固定合法授予学位院校及可背书法人身份，陈述明知虚假，背书作广告
theorem credentials :
  let g := fun written degree endorsement : Bool =>
    (written && degree,written && endorsement)
  g true true false = (true,false) ∧ g false true true = (false,false) ∧ g true false true = (false,true) := by decide

def advert (stated other notSell scheme innocent : Bool) :=
  ((stated || notSell) && scheme,(stated || other || notSell) && !innocent)

--@ 44372 44373 | 明示价格和另行传达价格影响诱饵广告的刑事与禁令路径，另须区分方案及善意媒介 | 只比较仍拟售但拒另行报价与完全不卖，善意媒介仅检验91B例外，诉讼主体另足
theorem sellingPlan :
  advert false true false true false = (false,true) ∧ advert true false false false false = (false,true) ∧
  advert false false true true false = (true,true) := by decide

--@ 44371 44373 | 误导事实经合理调查可知不等于实际明知，善意不知的广告代理人仍可在两条获传播例外 | 固定广告代理人两条身份及各自基础事实，不推代理人承担广告主意图
theorem advertisingAgent :
  let g := fun knew discover good : Bool =>
    ((knew || discover) && !(good && !knew),good && !knew)
  g false true true = (false,true) ∧ g false true false = (true,false) ∧ g true true true = (true,false) := by decide

--@ 44375 | 知情警车出售发票披露与标识清除不是同一义务，政府卖方例外只在后支 | 固定非警用最终用户，clear含相应州警车单色重漆，未测其他车辆
theorem policeResale :
  let g := fun known written government cleared : Bool =>
    (known && !written,!government && !cleared)
  g true false true false = (true,false) ∧ g true true false false = (false,true) ∧
  g true false false false = (true,true) := by decide

--@ 44377 44378 | 毁损边界标志需故意无权，纪念历史标志故意或恶意一项可足且定罪另须偿还州损害 | 各自适格标志，第二项仅测试构成不同心理文字
theorem publicMarker :
  let g := fun boundary historic will malicious right : Bool =>
    (boundary && will && !right,historic && (will || malicious))
  g true true true false false = (true,true) ∧ g false true false true false = (false,true) ∧
  g true false true false true = (false,false) := by decide

--@ 44379 44380 | 州属建筑和县用场所均有一百至一千罚金额，但赔偿分别向州及县 | 固定选择罚款及足额损害，分列定罪，未扣抵
theorem buildingPayee :
  let g := fun (county : Bool) (fine loss : Nat) =>
    (decide (100 ≤ fine ∧ fine ≤ 1000),if county then 0 else loss,if county then loss else 0)
  g true 100 600 = (true,0,600) ∧ g false 1000 600 = (true,600,0) ∧ g false 99 300 = (false,300,0) := by decide

--@ 44381 44382 | 学校附属设备不因非公共游乐场失去学校保护，公园游乐器材另有独立分支 | 两条共同过错前提为故意无权或无故放任，不推学校一定向公众开放
theorem playground :
  let g := fun school park unlawful wanton : Bool =>
    (school && (unlawful || wanton),park && (unlawful || wanton))
  g true false true false = (true,false) ∧ g false true false true = (false,true) ∧
  g true true false false = (false,false) := by decide

--@ 44383 44384 44165 | 藏匿携出估价超过二百五十才进高档；正常借出收到逾期通知后故意逾三十日与损毁是另两支 | 固定馆藏目录所列物件、借出支已逾馆规期限，损毁按100规定过错，计件
theorem libraryPaths :
  let g := fun (collection conceal borrow harm : Bool) (value days : Nat) =>
    (collection && conceal && decide (250 < value),collection && borrow && decide (30 < days),collection && harm)
  g true true false false 250 0 = (false,false,false) ∧ g true true false false 251 0 = (true,false,false) ∧
  g true false true false 270 31 = (false,true,false) ∧ g true false true true 100 30 = (false,false,true) := by decide

def falsePaper (paper current intent knows ten utter : Bool) :=
  (paper && current && intent && knows && ten,
   paper && current && intent && knows && utter,paper && !current && intent && knows && utter)

--@ 44386 44415 44405 | 十张同时持有与一张当真行使为不同支，不流通无价值纸币另有行使路径 | 固定票据要件，前两支为现行银行票仿冒，后一支为无价值不流通票，目的同时含骗害
theorem documentCounts :
  falsePaper true true true true true false = (true,false,false) ∧
  falsePaper true true true true false true = (false,true,false) ∧
  falsePaper true false true true false true = (false,false,true) := by decide

--@ 44388 44404 | 仿冒银行纸币持有与不流通无价值银行纸币持有分别检查一张和同时五张 | 两情形分案，均明知且意图当真行使诈害，不含其他仿品支
theorem bankPapers :
  let g := fun n : Nat => (decide (n ≥ 1),decide (n ≥ 5))
  g 0 = (false,false) ∧ g 4 = (true,false) ∧ g 5 = (true,true) := by decide

--@ 44390 44391 | 银行两人证词可免之四十英里例外与政府证券宣誓证明采纳分开 | 固定相关起诉，银行人员同址，政府证明为指定官员依被冒用主体出具，保留对质权
theorem proofChannels :
  let g := fun (outside : Bool) (distance : Nat) (sworn issuing : Bool) =>
    (outside || decide (40 < distance),sworn && issuing)
  g false 40 true true = (false,true) ∧ g false 41 false true = (true,false) ∧
  g true 5 true false = (true,false) := by decide

--@ 44392 44401 | 虚构公司代理人签名及数件真票据产生额外一件分别视为伪造 | 固定公司债据诈签目的与使全部当真行使目的，不要求人物真实存在
theorem deemedForgery :
  let g := fun fictitious corporate debt extra allTrue : Bool =>
    (fictitious && corporate && debt,extra && allTrue)
  g true true true false true = (true,false) ∧ g false true true true true = (false,true) ∧
  g true false true true false = (false,false) := by decide

--@ 44393 44394 44395 44387 | 伪币持有十件切换17与18，19只回指18，伪钞惯常行使另回指10 | 固定知假当真意图且仅持币，另测同庭三项纸币10条定罪，两支均排在先定罪
theorem coinPrior :
  let g := fun pieces coinCharges paperCharges : Nat =>
    (decide (10 ≤ pieces),decide (0 < pieces ∧ pieces < 10 ∧ 3 ≤ coinCharges),decide (3 ≤ paperCharges))
  g 9 3 2 = (false,true,false) ∧ g 10 3 3 = (true,false,true) ∧
  g 1 2 3 = (false,false,true) := by decide

--@ 44398 44399 44400 | 一般发行例外与低额票据例外清单不同，零碎美元银行券流通另查 | 固定充作货币，ordinary排州联邦等共同例外，foreign为21另列，分额限银行券
theorem tenderExceptions :
  let g := fun (ordinary foreign bankFraction : Bool) (amount due : Nat) =>
    (ordinary && !foreign,ordinary && decide (amount < 500 ∨ due < 500),bankFraction)
  g true true false 400 400 = (false,true,false) ∧ g true false false 500 500 = (true,false,false) ∧
  g true false false 500 499 = (true,true,false) ∧ g false false true 175 175 = (false,false,true) := by decide

--@ 44402 44403 | 持有受损钞票需另有相关情状才过专门证据限制，恶意囤票另需目的可证明总额 | 固定合法流通票，第二项先有恶意聚集，目的限妨害或非常规强迫；不推充分证明
theorem circulation :
  let g := fun possession connection impair compel amount : Bool =>
    (possession && connection,(impair || compel) && amount)
  g true false true false true = (false,true) ∧ g true true false false true = (true,false) ∧
  g false false false true true = (false,true) := by decide

--@ 44396 44410 44412 | 铁路票证伪造与无权盖戳、明知当真行使不必同步 | 特定票证，前后两支各有诈害目的，4条限铁路票或里程簿，盖戳可用真章
theorem railPass :
  let g := fun altered stamp authority used knew fraud : Bool =>
    (altered && fraud,stamp && !authority,used && altered && knew && fraud)
  g false true false false false false = (false,true,false) ∧
  g true false false true false true = (true,false,false) ∧
  g true true true true true true = (true,false,true) := by decide

--@ 44413 44414 44408 44409 | 州债及银行票两类伪造案发现物件即须查扣交上级法院，酌给补偿另须定罪或出庭保证没收 | 固定7或8条伪造要件，物件均为30所列票据，补偿限31合格公诉和证据保管人员
theorem exhibits :
  let g := fun debt bank officerAware conviction forfeited : Bool =>
    ((debt || bank) && officerAware,(debt || bank) && (conviction || forfeited))
  g true false true false false = (true,false) ∧ g false true true false true = (true,true) ∧
  g false true true true false = (true,true) := by decide

--@ 44420 44439 44451 | 指使他人司法伪证实际发生接同刑，未导致伪证仍可入教唆未遂 | 固定依法具结且有故意虚假，材料性另查，未遂支限已达到企图程度
theorem testimony :
  let g := fun deliberate material procured attempt : Bool =>
    (deliberate && material && procured,attempt && !(deliberate && material))
  g true true true true = (true,false) ∧ g false false false true = (false,true) ∧
  g true false false true = (false,true) := by decide

--@ 44438 44464 | 依法应作的具罚则声明书免另具结但重大故意虚假仍为伪证，谎报车辆另有特定表格与受理人 | 签署发出且书面声明具备，第二项限明知虚假指称窃取或转占
theorem writtenOath :
  let g := fun required material wilful form recipient : Bool =>
    (required,required && material && wilful,form && recipient && wilful)
  g true true true false true = (true,true,false) ∧ g false true true true true = (false,false,true) ∧
  g true false false true true = (true,false,false) := by decide

--@ 44465 44467 | 卷宗法院合理推定伪证后人身处分和为起诉扣留必要已出示文件分别可行 | 满足依法宣誓受询或宣誓书等条件，扣留仅至仍必要，均属裁量
theorem perjuryPapers :
  let g := fun grounds produced needed : Bool => (grounds,grounds && produced && needed)
  g true true false = (true,false) ∧ g true true true = (true,true) ∧ g false true true = (false,false) := by decide

--@ 44422 44428 | 影响在审决定的腐败许诺与受任者实际收受分离 | 适格审理人员，给方影响目的，收方取当事人利益，拒绝不消给方企图
theorem jurorGift :
  let g := fun offer influence take party : Bool => (offer && influence,take && party)
  g true true false true = (true,false) ∧ g true false true true = (false,true) ∧
  g true true true true = (true,true) := by decide

--@ 44423 44425 | 法庭附近纠察的妨碍或影响意图与实际故意扰乱司法程序分开 | 固定法定地点行为及直接参与，排受宪法保护情形，蔑视法庭权另在
theorem courtPeace :
  let g := fun near impede influence disruption participant : Bool =>
    (near && (impede || influence),disruption && participant)
  g true false true false false = (true,false) ∧ g false false false true true = (false,true) ∧
  g true false false false true = (false,false) := by decide

--@ 44426 44427 | 妨碍司法所为大陪审记录传播与意图损坏正式程序证物即使尚未立案各有不同例外 | 前者含特定目的持有且明知，排第一修正案保护，官方披露须合规则；后者已达企图且程序类型符合法定
theorem proceedings :
  let g := fun transcript distribute obstruct official impair attempted : Bool =>
    (transcript && distribute && obstruct && !official,impair && attempted)
  g true true true true false false = (false,false) ∧ g true true true false false false = (true,false) ∧
  g false false false false true true = (false,true) := by decide

--@ 44429 44430 | 陪审解雇为蔑视，刑案证人雇主威胁有独立禁止句，不能只保留前一传票及提前通知句 | 固定因出庭缺勤，证人非被害人，最后一项按第二句独立读法
theorem appearanceProtection :
  let g := fun juror witness notified fired threat : Bool =>
    (juror && fired,witness && notified && fired,witness && (fired || threat))
  g true false false true false = (true,false,false) ∧
  g false true false false true = (false,false,true) ∧ g false true true true false = (false,true,true) := by decide

--@ 44431 44435 | 向法定处所输送已具特定意图即可触发首支，实际协助脱离羁押另及未遂 | 固定为非法助逃、对象依法羁押，排强力营救等分支
theorem twoCustodies :
  let g := fun delivered intent aid escaped tried : Bool =>
    (delivered && intent,aid && (escaped || tried))
  g true true false false false = (true,false) ∧ g false true true false true = (false,true) ∧
  g false true false true false = (false,false) := by decide

--@ 44432 44433 | 市镇监所既遂和惩教机构人员出庭羁押未遂受不同文字覆盖 | 固定合法羁押，16条按法定囚犯在法院路径，不推市镇监所当然排除一般条
theorem courtTransfer :
  let g := fun localJail penal tried completed : Bool => (localJail && completed,penal && (tried || completed))
  g true false true false = (false,false) ∧ g false true true false = (false,true) ∧
  g true false false true = (true,false) := by decide

--@ 44436 44437 44440 | 看守对在押者主动放走时以机构雇员和已决犯门槛优先走19条，过失放走另走20条 | 18明除后条情形，均具羁押，人员符合两条共同主体，未判量刑
theorem jailException :
  let g := fun institution convicted voluntary negligent : Bool =>
    (voluntary && !(institution && convicted),institution && convicted && voluntary,negligent)
  g true true true false = (false,true,false) ∧ g true false true false = (true,false,false) ∧
  g true true false true = (false,false,true) := by decide

--@ 44443 44444 | 故意迟延搜查令送达和腐败迟延拘捕导致逃脱所需结果不同 | 授权警员已接合法文书，第二支只取迟延而非拒绝
theorem delayService :
  let g := fun searchOrder arrestOrder willful corrupt escape : Bool =>
    ((searchOrder || arrestOrder) && willful,arrestOrder && willful && corrupt && escape)
  g true false true true true = (true,false) ∧ g false true true true false = (true,false) ∧
  g false true true true true = (true,true) := by decide

--@ 44447 44448 44450 | 狱内酒类经医师指示与看守供给所需书面医疗证明分开，公共机构内自用亦受专条 | 固定各自法定主体和酒类，26仅测交付目的持有，27测试院内个人消费目的持有，29限供给
theorem writtenCertificate :
  let g := fun delivery personal ordered keeper written : Bool =>
    (delivery && !ordered,personal && !ordered,keeper && !written)
  g true false true true false = (false,false,true) ∧ g false true false false false = (false,true,false) ∧
  g true false false true true = (true,false,false) := by decide

--@ 44449 44453 | 狱区内拟交付的无许可持有与拟外带的违规收受方向和许可门槛不同 | 前者无主管准许，后者另要求无有权人知悉及许可且违反规则
theorem prisonProperty :
  let g := fun give permit receive outbound prohibited knew : Bool =>
    (give && !permit,receive && outbound && prohibited && !knew && !permit)
  g true false false false true false = (true,false) ∧ g false false true true true false = (false,true) ∧
  g true true true true true false = (false,false) := by decide

--@ 44455 44072 | 妨碍消防无需消防员受伤，法定火罪引起履职受伤无需另有故意妨碍 | 固定消防合法执行及第二项的因果关系，第一项仅故意妨碍或干扰
theorem fireDuty :
  let g := fun blocked forceBlocked enumerated injury : Bool =>
    (blocked || forceBlocked,enumerated && injury)
  g true false false false = (true,false) ∧ g false true true true = (true,true) ∧
  g false false true true = (false,true) := by decide

def officerColor (uniform credential assigned goodFaith : Bool) :=
  (uniform || credential) && assigned && goodFaith

--@ 44456 | 便衣须出示警证，正常指派且善意判断即检职权外观；非法拘捕本身抗辩排除另有过度武力例外 | 固定有意抗拒且使用强力或制造实质伤害风险，excess为足以产生正当防卫，不推必然免责
theorem arrestColor :
  let g := fun uniform credential good excess : Bool =>
    let underColor := officerColor uniform credential true good
    (underColor,underColor && !excess)
  g false false true false = (false,false) ∧ g false true true true = (true,false) ∧
  g true false true false = (true,true) ∧ g true false false false = (false,false) := by decide

def impersonate (date : Nat) (state federal acted requested : Bool) :=
  (state || (federal && decide (20251125 ≤ date))) && (acted || requested)

--@ 44457 | 2025年11月25日首日扩入联邦人员精确覆盖仅联邦身份且行使职权或请求协助的冒充 | state为旧列举，联邦按实际联邦权限身份，固定假冒且请求事项与职务相关，不推联邦起诉
theorem federalChange (day : Nat) (st fed act ask : Bool) :
    (impersonate day st fed act ask ≠ impersonate 20251124 st fed act ask) ↔
      20251125 ≤ day ∧ st = false ∧ fed = true ∧ (act || ask) = true := by
  by_cases h : 20251125 ≤ day <;> cases st <;> cases fed <;> cases act <;> cases ask <;> simp [impersonate,h]

--@ 44457 44458 | 未持证对外自称铅漆检查员与假冒官员另需行为有别，旧列举身份的罚金上限也随日改变 | 只验各罪罚金单项，铅漆条仅自称支不要求已检查，官员为旧列举，排授权
theorem inspectorClaim :
  let g := fun (day fine : Nat) (act : Bool) =>
    (impersonate day true false act false && decide (fine ≤ if 20251125 ≤ day then 1000 else 400), decide (fine ≤ 5000))
  g 20251124 500 true = (false,true) ∧ g 20251125 500 true = (true,true) ∧
  g 20251125 400 false = (false,true) := by decide

--@ 44459 44460 | 阻挠权利的伪装不以实现为要，逮捕后故意明知假身份与可酌给金钱赔偿另需区别 | 后者向执法者提供且系法定信息，赔偿限被冒名人因之经济损失
theorem identityAfterArrest :
  let g := fun disguise hinder post falseInfo monetary : Bool =>
    (disguise && hinder,post && falseInfo,post && falseInfo && monetary)
  g true true false true true = (true,false,false) ∧ g false false true true false = (false,true,false) ∧
  g false false true true true = (false,true,true) := by decide

--@ 44462 44466 | 收取利益许诺隐瞒重罪与列名重罪在场知情可安全报告的义务有不同范围 | 固定知有重罪，第一项包括承诺与默示约定，第二项仅可无危险按合理尽早报告
theorem safeReport :
  let g := fun payment agreement listed scene danger : Bool =>
    (payment && agreement,listed && scene && !danger)
  g false false true true false = (false,true) ∧ g true true true true true = (true,false) ∧
  g true true true true false = (true,true) := by decide

--@ 44468 44469 44470 | 向公用事业部门故意虚报、公务中明知重大书面虚报及法院送达回证虚报送达种类分开 | 排155章48至49，受文机关、任职及送达员身份按各案另足
theorem falseFilings :
  let g := fun agency official material written served kind : Bool =>
    (agency,official && material && written,served || kind)
  g true false false false false false = (true,false,false) ∧
  g false true true true false false = (false,true,false) ∧ g false false false false false true = (false,false,true) := by decide

--@ 44472 44474 | 胁迫候补人拒绝分类公务任命的身份要求与监管执法部门致敬宴筹款的民选豁免分别判断 | 固定法定任用权人、合格名单，第二项以受致敬者为准，限法定募款行为
theorem appointments :
  let g := fun threaten refuse lawOffice elected solicit : Bool =>
    (threaten && refuse,lawOffice && !elected && solicit)
  g true true true true true = (true,false) ∧ g false false true false true = (false,true) ∧
  g true true false false true = (true,false) := by decide

--@ 44554 44555 | 同意参加的危险入会行为不消灭责任，旁人在场也须确有安全报告途径 | 固定学生组织入会、明知他人受害的在场目击者与另名组织主犯，知情后尽快报执法机关，风险及故意或轻率均独立认定
theorem initiation :
  let gate := fun (culpable physical mental _consent dangerSelf dangerOther : Bool) =>
    let risk := culpable && (physical || mental)
    (risk, risk && !dangerSelf && !dangerOther)
  gate true false true true false false = (true,true) ∧
  gate true true false true false true = (true,false) ∧
  gate false true true false false false = (false,false) := by decide

--@ 44556 | 学校知道非隶属团体存在即可触发发放，团体须再向申请者发放，不由此取得认可 | 中学或高教，非校内、不许用名用场、个人仅可能为入会申请者，末项是团体年交认证义务
theorem knownGroup :
  let copies := fun (recognized known applicant : Bool) =>
    let included := recognized || known
    (included,included && applicant,included)
  copies false true true = (true,true,true) ∧
  copies false true false = (true,false,true) ∧
  copies false false true = (false,false,false) := by decide

--@ 44551 | 三次以上静默呼叫还须导致至少三次出勤，虚报导致错误出勤另成路径 | 恶意故意，静默只看自动位置号码而无主动信息，虚假已知或应知且导致错误地点或虚警出动
theorem dispatch :
  let covered := fun (falseDispatch : Bool) (calls responses : Nat) =>
    falseDispatch || decide (3 ≤ calls ∧ 3 ≤ responses)
  covered false 3 2 = false ∧ covered false 3 3 = true ∧
  covered true 0 0 = true := by decide

--@ 44520 44557 44558 44559 | 达集会门槛后居住当地且获通知而失职的指定人员与在场拒令者分别受规制，两人另可要求必要援助 | 违法暴乱集会，命令已依法发出仍无故拖延，首项对已收通知而怠于前往的治安法官看居住，第二项看在场拒助或拒离，第三项看§4共同授权
theorem orderedAid :
  let effects := fun (armed total officers : Nat) (resident refused : Bool) =>
    let required := decide (5 ≤ armed ∨ 10 ≤ total)
    (required && resident, required && refused, required && decide (2 ≤ officers))
  effects 5 5 1 true true = (true,true,false) ∧
  effects 0 10 2 false true = (false,true,true) ∧
  effects 4 9 2 true true = (false,false,false) := by decide

--@ 44562 44563 | 拆屋既遂行为人的全额侵权责任与镇四分之三赔偿份额分别判断 | 均共同实际拆毁且满十人，镇内建筑，损失即价值，业主双重勤勉，活动当时被观察并报警，无重复受偿结论，美元整除
theorem destruction :
  let liability := fun (people damage : Nat) (reported : Bool) =>
    (damage, if 15 ≤ people ∧ 50 ≤ damage ∧ reported then 3*damage/4 else 0)
  liability 14 100 true = (100,0) ∧ liability 15 100 true = (100,75) ∧
  liability 15 48 true = (48,0) ∧ liability 15 100 false = (100,0) := by decide

--@ 44540 44541 | 家长非出售交付与出售不同，持运动执照未带属地许可者的公共持有与发射亦可分离 | 未满十八家长交付，无成人陪同，公共场所，不涉及街道等禁区，仅看本两节禁止
theorem distinctPossession :
  let violations := fun (sale sport permit : Bool) =>
    (sale, !(sport && permit), !sport)
  violations true true false = (true,true,false) ∧
  violations false true true = (false,false,false) ∧
  violations false false true = (false,true,true) := by decide
end MA.Dignity62.Dignity
#print axioms MA.Dignity62.Dignity.sentencingProjections
#print axioms MA.Dignity62.Dignity.sentencingGap
#print axioms MA.Dignity62.Dignity.sentencingFamily
#print axioms MA.Dignity62.Dignity.dayAndFine
#print axioms MA.Dignity62.Dignity.transitExtension
#print axioms MA.Dignity62.Dignity.transitEmployee
#print axioms MA.Dignity62.Dignity.medicalTransport
#print axioms MA.Dignity62.Dignity.constitutionalLimit
#print axioms MA.Dignity62.Dignity.privateBout
#print axioms MA.Dignity62.Dignity.drivingMinimum
#print axioms MA.Dignity62.Dignity.commissionedDebt
#print axioms MA.Dignity62.Dignity.childProtection
#print axioms MA.Dignity62.Dignity.elderBoundary
#print axioms MA.Dignity62.Dignity.careWithoutHome
#print axioms MA.Dignity62.Dignity.consentContexts
#print axioms MA.Dignity62.Dignity.noResult
#print axioms MA.Dignity62.Dignity.familyRecords
#print axioms MA.Dignity62.Dignity.programException
#print axioms MA.Dignity62.Dignity.protracted
#print axioms MA.Dignity62.Dignity.intendedOnly
#print axioms MA.Dignity62.Dignity.attemptedMurder
#print axioms MA.Dignity62.Dignity.instrumentPenalty
#print axioms MA.Dignity62.Dignity.twoFloors
#print axioms MA.Dignity62.Dignity.laterKnowledge
#print axioms MA.Dignity62.Dignity.predicateTerm
#print axioms MA.Dignity62.Dignity.theftOutcome
#print axioms MA.Dignity62.Dignity.reasonsMatter
#print axioms MA.Dignity62.Dignity.priorComparison
#print axioms MA.Dignity62.Dignity.specifiedPenalty
#print axioms MA.Dignity62.Dignity.aggravatingBranches
#print axioms MA.Dignity62.Dignity.agesTwelve
#print axioms MA.Dignity62.Dignity.privacyList
#print axioms MA.Dignity62.Dignity.subsequentThreshold
#print axioms MA.Dignity62.Dignity.carriedCounty
#print axioms MA.Dignity62.Dignity.purposeComparison
#print axioms MA.Dignity62.Dignity.separateEnticement
#print axioms MA.Dignity62.Dignity.pleadedBar
#print axioms MA.Dignity62.Dignity.passengerAndOperator
#print axioms MA.Dignity62.Dignity.locationRisk
#print axioms MA.Dignity62.Dignity.biasAndRights
#print axioms MA.Dignity62.Dignity.disabilityExclusion
#print axioms MA.Dignity62.Dignity.finesDiverge
#print axioms MA.Dignity62.Dignity.stalkingContrast
#print axioms MA.Dignity62.Dignity.gangRecruitment
#print axioms MA.Dignity62.Dignity.vendingAuthority
#print axioms MA.Dignity62.Dignity.mixedTraffic
#print axioms MA.Dignity62.Dignity.tortCounty
#print axioms MA.Dignity62.Dignity.fundAccounts
#print axioms MA.Dignity62.Dignity.victimAssets
#print axioms MA.Dignity62.Dignity.traffickingMotion
#print axioms MA.Dignity62.Dignity.protectUnderage
#print axioms MA.Dignity62.Dignity.immediateControl
#print axioms MA.Dignity62.Dignity.firePredicate
#print axioms MA.Dignity62.Dignity.fireExpense
#print axioms MA.Dignity62.Dignity.insuredHouse
#print axioms MA.Dignity62.Dignity.timingOfFire
#print axioms MA.Dignity62.Dignity.libraryValue
#print axioms MA.Dignity62.Dignity.deviceIntersection
#print axioms MA.Dignity62.Dignity.custodySteps
#print axioms MA.Dignity62.Dignity.damageOrPurpose
#print axioms MA.Dignity62.Dignity.structures
#print axioms MA.Dignity62.Dignity.animalCaps
#print axioms MA.Dignity62.Dignity.waters
#print axioms MA.Dignity62.Dignity.maritime
#print axioms MA.Dignity62.Dignity.seaPapers
#print axioms MA.Dignity62.Dignity.insuranceSubmission
#print axioms MA.Dignity62.Dignity.referral
#print axioms MA.Dignity62.Dignity.fruit
#print axioms MA.Dignity62.Dignity.gateAndStock
#print axioms MA.Dignity62.Dignity.wildFlower
#print axioms MA.Dignity62.Dignity.tenantLimit
#print axioms MA.Dignity62.Dignity.towingProof
#print axioms MA.Dignity62.Dignity.adjoining
#print axioms MA.Dignity62.Dignity.anticipatedObstruction
#print axioms MA.Dignity62.Dignity.hospitalDistinction
#print axioms MA.Dignity62.Dignity.clinicClock
#print axioms MA.Dignity62.Dignity.roadJunction
#print axioms MA.Dignity62.Dignity.companyCheck
#print axioms MA.Dignity62.Dignity.converterExamples
#print axioms MA.Dignity62.Dignity.overlappingBands
#print axioms MA.Dignity62.Dignity.aggregateMarks
#print axioms MA.Dignity62.Dignity.signs
#print axioms MA.Dignity62.Dignity.publicSites
#print axioms MA.Dignity62.Dignity.postedMarks
#print axioms MA.Dignity62.Dignity.propertyRemedy
#print axioms MA.Dignity62.Dignity.defaceCeil
#print axioms MA.Dignity62.Dignity.dairyCases
#print axioms MA.Dignity62.Dignity.jailDamage
#print axioms MA.Dignity62.Dignity.guestSafety
#print axioms MA.Dignity62.Dignity.detentionDay
#print axioms MA.Dignity62.Dignity.markerShares
#print axioms MA.Dignity62.Dignity.millRemedies
#print axioms MA.Dignity62.Dignity.numberEvidence
#print axioms MA.Dignity62.Dignity.mileage
#print axioms MA.Dignity62.Dignity.scrapBook
#print axioms MA.Dignity62.Dignity.recordingRights
#print axioms MA.Dignity62.Dignity.mediaRanges
#print axioms MA.Dignity62.Dignity.screening
#print axioms MA.Dignity62.Dignity.daytimeSplit
#print axioms MA.Dignity62.Dignity.absentResident
#print axioms MA.Dignity62.Dignity.freight
#print axioms MA.Dignity62.Dignity.fireReturn
#print axioms MA.Dignity62.Dignity.privateDetention
#print axioms MA.Dignity62.Dignity.twoAges
#print axioms MA.Dignity62.Dignity.stolenEquipment
#print axioms MA.Dignity62.Dignity.hiddenCar
#print axioms MA.Dignity62.Dignity.vehicleReports
#print axioms MA.Dignity62.Dignity.merchandise
#print axioms MA.Dignity62.Dignity.retailPurpose
#print axioms MA.Dignity62.Dignity.aggregation
#print axioms MA.Dignity62.Dignity.purchaseCredit
#print axioms MA.Dignity62.Dignity.paidService
#print axioms MA.Dignity62.Dignity.entrustedFunds
#print axioms MA.Dignity62.Dignity.dishonored
#print axioms MA.Dignity62.Dignity.cardThreshold
#print axioms MA.Dignity62.Dignity.identityLoss
#print axioms MA.Dignity62.Dignity.notorious
#print axioms MA.Dignity62.Dignity.printing
#print axioms MA.Dignity62.Dignity.recoveredItems
#print axioms MA.Dignity62.Dignity.publicCustody
#print axioms MA.Dignity62.Dignity.bankAttribution
#print axioms MA.Dignity62.Dignity.liquidation
#print axioms MA.Dignity62.Dignity.agents
#print axioms MA.Dignity62.Dignity.membershipAssets
#print axioms MA.Dignity62.Dignity.attemptBuildings
#print axioms MA.Dignity62.Dignity.receiving
#print axioms MA.Dignity62.Dignity.joiningCounties
#print axioms MA.Dignity62.Dignity.carriage
#print axioms MA.Dignity62.Dignity.corporateLimits
#print axioms MA.Dignity62.Dignity.contractingBooks
#print axioms MA.Dignity62.Dignity.procurement
#print axioms MA.Dignity62.Dignity.associationMarks
#print axioms MA.Dignity62.Dignity.similarName
#print axioms MA.Dignity62.Dignity.courseOfTrade
#print axioms MA.Dignity62.Dignity.apparentValue
#print axioms MA.Dignity62.Dignity.fraudScale
#print axioms MA.Dignity62.Dignity.serviceCharge
#print axioms MA.Dignity62.Dignity.certificatePaths
#print axioms MA.Dignity62.Dignity.voucherDisclosure
#print axioms MA.Dignity62.Dignity.assay
#print axioms MA.Dignity62.Dignity.animalClaims
#print axioms MA.Dignity62.Dignity.buyerNotice
#print axioms MA.Dignity62.Dignity.securityTransfer
#print axioms MA.Dignity62.Dignity.returnClocks
#print axioms MA.Dignity62.Dignity.leasedCar
#print axioms MA.Dignity62.Dignity.credentials
#print axioms MA.Dignity62.Dignity.sellingPlan
#print axioms MA.Dignity62.Dignity.advertisingAgent
#print axioms MA.Dignity62.Dignity.policeResale
#print axioms MA.Dignity62.Dignity.publicMarker
#print axioms MA.Dignity62.Dignity.buildingPayee
#print axioms MA.Dignity62.Dignity.playground
#print axioms MA.Dignity62.Dignity.libraryPaths
#print axioms MA.Dignity62.Dignity.documentCounts
#print axioms MA.Dignity62.Dignity.bankPapers
#print axioms MA.Dignity62.Dignity.proofChannels
#print axioms MA.Dignity62.Dignity.deemedForgery
#print axioms MA.Dignity62.Dignity.coinPrior
#print axioms MA.Dignity62.Dignity.tenderExceptions
#print axioms MA.Dignity62.Dignity.circulation
#print axioms MA.Dignity62.Dignity.railPass
#print axioms MA.Dignity62.Dignity.exhibits
#print axioms MA.Dignity62.Dignity.testimony
#print axioms MA.Dignity62.Dignity.writtenOath
#print axioms MA.Dignity62.Dignity.perjuryPapers
#print axioms MA.Dignity62.Dignity.jurorGift
#print axioms MA.Dignity62.Dignity.courtPeace
#print axioms MA.Dignity62.Dignity.proceedings
#print axioms MA.Dignity62.Dignity.appearanceProtection
#print axioms MA.Dignity62.Dignity.twoCustodies
#print axioms MA.Dignity62.Dignity.courtTransfer
#print axioms MA.Dignity62.Dignity.jailException
#print axioms MA.Dignity62.Dignity.delayService
#print axioms MA.Dignity62.Dignity.writtenCertificate
#print axioms MA.Dignity62.Dignity.prisonProperty
#print axioms MA.Dignity62.Dignity.fireDuty
#print axioms MA.Dignity62.Dignity.arrestColor
#print axioms MA.Dignity62.Dignity.federalChange
#print axioms MA.Dignity62.Dignity.inspectorClaim
#print axioms MA.Dignity62.Dignity.identityAfterArrest
#print axioms MA.Dignity62.Dignity.safeReport
#print axioms MA.Dignity62.Dignity.falseFilings
#print axioms MA.Dignity62.Dignity.appointments
#print axioms MA.Dignity62.Dignity.initiation
#print axioms MA.Dignity62.Dignity.knownGroup
#print axioms MA.Dignity62.Dignity.dispatch
#print axioms MA.Dignity62.Dignity.orderedAid
#print axioms MA.Dignity62.Dignity.destruction
#print axioms MA.Dignity62.Dignity.distinctPossession

import Std
namespace MA.LocalTax62.LocalTax
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35BBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35E%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35EEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35FFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35GGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35M%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35PPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35QQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35ZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section42C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section59A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2AAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2DDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2FFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2HHHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2IIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2JJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2KKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2LLLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2MMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2MMMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2OOOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2SSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2UUU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2WWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2XXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section18C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section18F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section28C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter58A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section23D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section52A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section52C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section57C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section57D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section59A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section72A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section76B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section76C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section77B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section80A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section80B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section80C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section37B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section38B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section39I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section43B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section51B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter35/Section9


def activeFarm (acres woodland gross programs : Nat) (development : Bool) :=
  decide (5 ≤ acres) && (development ||
    decide (100 * (gross+programs) ≥ 50000 + 500*(acres-5-woodland) + 50*woodland))
--@ 23242 23225 | 农园地五英亩以上普通增量与林湿地增量标准相差每英亩450美分，销售加项目支付落入差额区才使结果翻转 | gross与programs为整数美元，额外n英亩全部改作合格林湿地，固定无委员会认定正常开发期的明确举证路径
theorem woodlandBand (n sales paid : Nat) :
    (activeFarm (5+n) n sales paid false ∧ ¬activeFarm (5+n) 0 sales paid false) ↔
      1000+n ≤ 2*(sales+paid) ∧ sales+paid < 500+5*n := by
  simp [activeFarm]; omega
--@ 23242 | 有明确开发期达标证明只在已达最低面积但当前不足额时改变结果 | 固定普通超额英亩，证明须足以在法定正常产品开发期达到该笔适用标准
theorem developmentCase (acres gross program : Nat) :
    (activeFarm acres 0 gross program true ∧ ¬activeFarm acres 0 gross program false) ↔
    5 ≤ acres ∧ gross + program < 500 + 5 * (acres-5) := by
  simp [activeFarm]; omega
def primaryUse (livestock market produce forestry plan : Bool) :=
  market && (livestock || produce || (forestry && plan))
def energyUse (farm exclusive incentive unimpeded : Bool) (output need : Nat) :=
  farm && ((exclusive && decide (4*output ≤ 5*need)) || (incentive && unimpeded))
--@ 23223 23235 23241 | 出售动物、园艺产品或持方案林品的主用途与能源并用，何时仅太阳能激励路径保留用途 | 每类活动已直接主要从事，限通常经营销售，林品有核准管理方案；不含附带活动。采(а)(b)各为独立分支，能需含所有者相关联地
theorem dualUse (animals crop forest plan sales privateUse safe : Bool) (made need : Nat) :
    let base := primaryUse animals sales crop forest plan
    (energyUse base privateUse true safe made need ∧
      ¬ energyUse base privateUse false safe made need) ↔
    (sales ∧ (animals ∨ crop ∨ (forest ∧ plan))) ∧ safe ∧ (privateUse = false ∨ 5*need < 4*made) := by
  simp [primaryUse,energyUse]; grind
--@ 23243 23246 | 已批准五英亩以上、当年及前两税年连续合格，额外相连土地等面积可纳，再一英亩超限 | 同一所有权，额外土地由年度表覆盖且未作商工居用，隔水路或通行道等仍相连。只审纳入全部附属地
theorem contiguous (active other prior : Nat) (onForm : Bool) :
    ((active ≥ 5 ∧ prior ≥ 2 ∧ onForm ∧ other ≤ active) ∧
      ¬(active ≥ 5 ∧ prior ≥ 2 ∧ onForm ∧ other+1 ≤ active)) ↔
    active ≥ 5 ∧ prior ≥ 2 ∧ onForm ∧ other = active := by
  cases onForm <;> simp <;> omega
def recreational (acres : Nat) (preserves listed compatible openToAll nonprofit : Bool) :=
  decide (5 ≤ acres) && (preserves || (listed && compatible && (openToAll || nonprofit)))
--@ 23250 | 主休闲路径不开放给公众时，向非营利团体成员开放何时能改变资格 | 第一支须法定状态且显著保育；第二支主用途限列举项目且无实质损害，不含赛马赛犬及通常场馆运动
theorem nonprofitAccess (acres : Nat) (preserves listed compatible : Bool) :
    (recreational acres preserves listed compatible false true ∧
     ¬recreational acres preserves listed compatible false false) ↔
      acres ≥ 5 ∧ preserves = false ∧ listed ∧ compatible := by
  cases preserves <;> simp [recreational] <;> grind
def revalTime (complete certified : Bool) (filed regular last : Nat) :=
  decide (filed ≤ regular) || (complete && certified && decide (filed ≤ last))
--@ 23246 23248 23262 23264 | 两章迟报仍按时的新增区间为上年12月1日之后至重估减免申请末日，须全市镇完成重估且经认证 | 对应税年日序，2022年第268号法§§92、94、96、98后；固定分别向当地评估委员会提交规定表格。特殊顺延另排
theorem revaluationSwitch (complete certified : Bool) (filed regular last : Nat) :
    (revalTime complete certified filed regular last ∧ ¬filed ≤ regular) ↔
    complete ∧ certified ∧ regular < filed ∧ filed ≤ last := by
  cases complete <;> cases certified <;> simp [revalTime] <;> omega
def mirrored (crossed timely : Bool) (farmOK recreationOK : Bool) (actual substitute : Nat) :=
  let surplus := actual-substitute
  (if timely && farmOK && (!crossed || recreationOK) then surplus else 0,
   if timely && recreationOK && (!crossed || farmOK) then surplus else 0)
--@ 23248 23264 | 重估减免条文各自第二句按对方用途读取，与同用途假说结果相异，当且仅当按时、差额为正且只具一种资格 | 仅两条特定减额，不排除一般减免。对同一地分别演算农地或休闲申请，批准恰随本类资格，假设两路径同等差额
theorem mirrorXor (farm recOK timely : Bool) (actual substitute : Nat) :
    (mirrored true timely farm recOK actual substitute ≠
     mirrored false timely farm recOK actual substitute) ↔
      (timely ∧ actual > substitute ∧ farm ≠ recOK) := by
  cases farm <;> cases recOK <;> cases timely <;> simp [mirrored] <;> omega
--@ 23248 23264 | 两种读法在每类单独观察时都容许零或同额，逐项比较漏掉两类不同额的组合 | 假定四个资格组合皆列入逻辑测试域，及时且同等差额。结论仅关乎两个假想申请的投影，不假设实际能并领或同一地能同时进入两章
theorem mirrorProjection (farm recOK : Bool) (n : Nat) :
    (mirrored false true farm recOK n 0).1 = (mirrored true true farm farm n 0).1 ∧
    (mirrored false true farm recOK n 0).2 = (mirrored true true recOK recOK n 0).2 ∧
    (mirrored true true farm recOK n 0).1 = (mirrored true true farm recOK n 0).2 := by
  cases farm <;> cases recOK <;> simp [mirrored]
--@ 23235 23242 23243 23246 23248 23250 23264 | 六英亩果园按年销售1000美元、连续三年、非保育且不作休闲，两种减额读取相差600 | 固定商业主要用途，已批准，重估年迟于通常日20天而未过法定减免末日；仅§8第二句，未断定实际不给退款
theorem orchard :
    let farm := primaryUse false true true false false && activeFarm 6 0 1000 0 false &&
                decide (2 ≥ (2:Nat))
    let rest := recreational 6 false false true false false
    let time := revalTime true true 21 1 60
    mirrored true time farm rest 1600 1000 = (0,0) ∧
      mirrored false time farm rest 1600 1000 = (600,0) := by decide
def boardOutcome (noAction allowed : Bool) (elapsed : Nat) :=
  allowed || (noAction && decide (elapsed ≥ 3))
--@ 23249 23265 | 农园与休闲均三个月未裁视准，但认定逃税目的时明示拒绝授权与必须拒绝不同 | elapsed计届满历月，固定未另认资格缺失，农园授权、休闲须拒；仅比较文字结果，忽略未按时履职的救济
theorem delay (elapsed : Nat) (found : Bool) :
    (boardOutcome true false elapsed ∧ found ∧ ¬boardOutcome false false elapsed) ↔
    (elapsed ≥ 3 ∧ found) := by simp [boardOutcome]
def mustReject (isRec ineligible evasion : Bool) := ineligible || isRec && evasion
--@ 23249 23265 | 两章只有逃税目的认定且未认定不合格时拒绝义务不同 | 就独立明示拒绝要求建模，农地授权未视为命令，两章均可因逃税拒绝
theorem evasion (ineligible found : Bool) :
    (mustReject false ineligible found ≠ mustReject true ineligible found) ↔
    ineligible = false ∧ found := by cases ineligible <;> cases found <;> decide
--@ 23249 23265 | 批准后首报、断档重报或登记属主变化均触发登记；未登声明不能对抗不知情善意买受人 | 初始留置，固定买受人善意，无其他登记或实际知识，不认为迟发十日通知必然撤销批准
theorem recordTrigger (first gap newOwner recorded : Bool) :
    ((first ∨ gap ∨ newOwner) ∧ ¬recorded ∧ ¬first) ↔
    first = false ∧ (gap ∨ newOwner) ∧ recorded = false := by
  cases first <;> simp
--@ 23247 23263 23246 23262 | 有效递表后至次年六月间实际转用，仍错按特惠估价时，补列差额恢复通常价 | 固定12月1日至6月30日内部转用、次税年错评后已知悉，本应作废。仅比较估值，不冲销转让或追征税
theorem omitted (ordinary special : Nat) (higher : special ≤ ordinary) :
    special + (ordinary-special) = ordinary ∧
    (ordinary-special ≠ 0 ↔ special < ordinary) := by omega
--@ 23224 23225 | 按县和作物查下年度每英亩表并取本地经验，不能把4月1日前的及时寄表替代作物特定性 | 评估局只按农园价值，假定有法定经验及同县范围表，寄表是行政时点不作实体否决条件
theorem cropEvidence (mailed april : Nat) (specific : Bool) :
    (mailed ≤ april ∧ ¬(mailed ≤ april ∧ specific)) ↔
    mailed ≤ april ∧ specific = false := by cases specific <;> simp


def qualifiedForest (left right : Nat) (oneTitle way cert : Bool) :=
  cert ∧ oneTitle ∧ way ∧ 10 ≤ left+right
--@ 23214 23215 | 同属一个权利人的林地只被道路隔开时，两块各不足十英亩仍能达标 | 已作林业生产，表证及十年计划齐备，无不相容负担，扣除建筑附属地。日期对应同年7月1日前申请、12月1日前交证均含当日
theorem dividedForest (a b : Nat) (ha : a < 10) (hb : b < 10) (cert : Bool) :
    ((qualifiedForest a b true true cert ∧
      ¬(qualifiedForest a 0 true true cert ∨ qualifiedForest 0 b true true cert)) ↔
      cert ∧ 10-a ≤ b) := by cases cert <;> simp [qualifiedForest] <;> omega
--@ 23215 23246 23262 | 同为12月1日交当地评估人并不统一此前林业程序，三类获准均以随后1月1日为分类起点 | 固定均获准的日期计算与迟交判别分审；林证十年重交，农园与休闲逐年，非重估特例。日期用日序，税从后续财年起
theorem forestDate (file july proof dec : Nat) :
    (proof ≤ dec ∧ ¬(file ≤ july ∧ proof ≤ dec)) ↔ july < file ∧ proof ≤ dec := by omega
def rateClass (accept : Bool) (commercial openRate : Nat) :=
  if accept then openRate else commercial
--@ 23215 23216 23243 23244 23261 22951 | 林与农园从第三类商业率切至第二类开放地率的变额条件，休闲地接受条款后也用第二类 | 分别比较当地有效采纳与未采纳，固定正值税基，按比例计算不舍入。对休闲仅断言已接受的分支
theorem switchClass (base r2 r3 : Nat) (positive : 0 < base) :
    (base * rateClass true r3 r2 = base * rateClass false r3 r2) ↔
    r2 = r3 := by
  simp [rateClass]
  exact ⟨Nat.eq_of_mul_eq_mul_left positive, fun h => congrArg (base * ·) h⟩
--@ 23218 23229 23251 22937 | 三类土地住宅建筑及家庭生活用地仍走一般估值，采纳年中增建句何时改变1月1日范围 | 住宅已征税，楼在此前财年1月2日至6月30日期间附着时按采纳地纳入，时间为从1月1日起经过日数
theorem ordinaryHome (attached endJune : Nat) (adopted : Bool) :
    ((attached = 0 ∨ (adopted ∧ 0 < attached ∧ attached ≤ endJune)) ∧ attached ≠ 0) ↔
    adopted ∧ 1 ≤ attached ∧ attached ≤ endJune := by
  cases adopted <;> simp <;> omega
def yearlyRate (years : Nat) := 10-years
def plateauRate (years : Nat) := if years < 5 then 10 else if years < 10 then 5 else 0
--@ 23220 23226 23266 | 在共同起算点的十年内，林农转用递减税率与休闲阶梯率仅第1和第6年相同 | 整年数取出售前完整周年数。取得、本人最早连续利用及首次分类财年起点同日，正常转作他用非例外契据，限追征比较前
theorem ratesAgree (years : Nat) (h : years < 10) :
    yearlyRate years = plateauRate years ↔ years = 0 ∨ years = 5 := by
  simp [yearlyRate,plateauRate,h]; split <;> omega
--@ 23220 23226 23266 | 购买人已按原用途宣誓，未连续保持五年会把本应由卖方负的正转让税改由买方承担 | 各按原用途，固定改变部分正应缴、无其他例外及追征替代，只测满年数
theorem affidavit (continued due : Nat) :
    ((if continued ≥ 5 then 0 else due) > 0) ↔ 0 < due ∧ continued < 5 := by
  split <;> omega
def conversionTax (sale roll : Nat) := if sale < roll then (0,roll) else (sale,0)
--@ 23226 23227 23266 23267 | 农园与休闲的追征严格超过转让税才取代，合计取二者大值，相等时保留转让税 | 固定已转用且仍在分类，当年与前四年中已享特评的差额已正确求和，无保护收购、能源等例外，各章分审
theorem selectHigher (sale roll : Nat) :
    (conversionTax sale roll).1 + (conversionTax sale roll).2 = max sale roll ∧
    conversionTax sale sale = (sale,0) := by
  unfold conversionTax; split <;> simp <;> omega
--@ 23227 23241 23267 | 变更时已非分类地，农园既往合规并用能源的十年回看与通常五年回看，何时新增窗口影响两税择一总额 | 固定发生新的不合格转用且不属能源等豁免，近五年与再前五年分别对实际享受年度求和。休闲仅五年
theorem extendedRollback (recent older sales : Nat) :
    max sales (recent+older) > max sales recent ↔
    0 < older ∧ sales < recent+older := by omega
def remaining (acres separated : Nat) (stillUsed compliant : Bool) :=
  5 ≤ acres - separated ∧ stillUsed ∧ compliant
--@ 23230 23231 23252 23253 23242 23250 | 分出不合格部分并转移产权，不当然消灭余地特评。余地继续使用且其余条件均足时只差五英亩门槛 | 首次享受后，分出部分另审，仍按各自用途。追征义务人另取丧失资格时权利人
theorem separation (acres removed : Nat) (changeTitle : Bool) :
    (remaining acres removed true true ∧ changeTitle) ↔
    removed+5 ≤ acres ∧ changeTitle := by simp [remaining]; omega
def payRoute (proportional paid : Nat) (forestOrRecreation : Bool) :=
  (proportional ≤ paid, forestOrRecreation ∧ proportional ≤ paid)
--@ 23219 23232 23254 | 暂缓受益费部分转用按临街长度到期，在收款门槛上林休应解除而农园本句授权可解除 | 已按要求书面附图，利息从转用日起计并已结清，原临街100米，暂停本金1000美元。只判本条解除动词，农园另核§9
theorem frontage (changed paid : Nat) (h : changed ≤ 100) :
    let due := 10*changed
    ((payRoute due paid true).2 ∧ (payRoute due paid false).1 ∧ ¬(payRoute due paid false).2) ↔
    100 * paid ≥ 1000 * changed ∧ due ≤ 1000 := by
  simp [payRoute]; omega
--@ 23232 23249 | 农园特评欠款已全部付清且权利人申请并证实时，§9另有应解除；§18孤立的可解除读法会遗漏强制路径 | 同一到期部分、申请合规、证明充分。假想实现把§18裁量当唯一来源；并未认定两句逻辑冲突
theorem releaseDuty (paid filed proven exercise : Bool) :
    ((paid ∧ filed ∧ proven) ∧ ¬(paid ∧ filed ∧ exercise)) ↔
    paid ∧ filed ∧ proven ∧ exercise = false := by
  cases paid <;> cases filed <;> simp
--@ 23222 23228 23268 | 林农休的转用途径均排除特定亲属住宅与全职雇员居所，但雇员须符合所在用地的工作条件 | 固定仍分类期间实建住宅无出售，亲属例固定为兄弟。未认定税收其他条款的资格延续，仅考察该通知支路
theorem lodging (sibling employed workMatches : Bool) :
    (¬(sibling ∨ (employed ∧ workMatches)) ∧ (sibling ∨ employed)) ↔
      sibling = false ∧ employed ∧ workMatches = false := by
  cases sibling <;> cases employed <;> simp
--@ 23222 23228 23268 | 三次估价30、60、90日使用同一转用通知起点，叠加最终议价后的120日可得行权最迟上界 | 非售转用，送达同日，第三次定价日即送达，未撤回，行权另有听证及书面通知等要件
theorem appraisal (first second last exercise : Nat)
    (h1 : first ≤ 30) (h2 : second ≤ 60) (h3 : last ≤ 90) (h4 : exercise ≤ last+120) :
    exercise ≤ 210 ∧ (exercise = 210 → last = 90) ∧ first+second ≤ 90 := by omega
--@ 23234 23256 | 两章权利人各请求一份转让税证明，两份须各自二十天内发且总费十二美元，已付证登记不释放事后资格丧失追征 | 只取收税员已付证明已登记支路，避开61B§15另一录文歧义。日数独立起算，后发留置另存
theorem certificates (a b paid : Nat) (future : Bool) :
    (a ≤ 20 ∧ b ≤ 20 ∧ paid = 2*6 ∧ ¬future) ↔
    max a b ≤ 20 ∧ paid = 12 ∧ future = false := by
  cases future <;> simp <;> omega
def equalizationYear (year : Nat) := year ≥ 1966 ∧ (year-1966)%2 = 0
--@ 22879 23236 23257 | 偶年1月1日平衡估值时，农园与休闲用地改用各自用途价值，合计不变条件为两项差额相抵 | 1966起每两年6月1日前提出；农园对本章外一般估价另按普通标准，本题限州平衡估值
theorem eqUses (fairFarm fairRec farmUse recUse : Nat) :
    equalizationYear 2026 ∧ ¬equalizationYear 2027 ∧
    ((fairFarm + fairRec = farmUse + recUse) ↔
      (fairFarm:Int) - farmUse = (recUse:Int) - fairRec) := by
  unfold equalizationYear; omega
--@ 22970 22971 22972 23237 23258 | 农园和休闲税册事实项目均不减，电子册也须在征收移交前供查，异地属主住址已知才要求列出 | 市镇1月1日前备册；固定异地主姓名、描述、分类与税额等均已列，无住址外其他缺漏
theorem books (ready jan deposit commit : Nat) (known stated : Bool) :
    (ready ≤ jan ∧ deposit < commit ∧ (known → stated) ∧ stated = false) ↔
    ready ≤ jan ∧ deposit+1 ≤ commit ∧ known = false ∧ stated = false := by
  cases stated <;> cases known <;> simp <;> omega
--@ 22973 22937 | 附着房地产的单栋估值册含水轮而剔除地价、水力与楼内机器 | 分项价值无重叠，固定无另免，限册上单栋列示，不据此判断机器免税
theorem wheel (shell wheelValue land power machines : Nat) :
    shell + wheelValue = shell + wheelValue + land + power + machines ↔
    land = 0 ∧ power = 0 ∧ machines = 0 := by omega
--@ 23239 | 农园程序故意逃税时三倍给付与可判罚金分别计算，三倍本身何时超过罚金上限 | 固定逃税目的成立，整数美元，不将一年监禁折款
theorem treble (amount : Nat) :
    3*amount > 10000 ↔ amount ≥ 3334 := by omega


def transit (maHome business immediate original licensed partyLease : Bool) :=
  !maHome && !business && immediate && original && licensed && !partyLease
--@ 22915 22913 22946 | 同一外州非公司货主原包装到库即存，改租该库位会同时改变在途排除与仓库名单例外 | 1月1日在库，非船舶、非进口商原包及待出口货，非免税，无州内住所营业地，托运或收货人无所有权。十日内准抄名单
theorem warehouse (licensed : Bool) (days : Nat) :
    (transit false false true true licensed false ∧ ¬transit false false true true licensed true ∧ days ≤ 10) ↔
      licensed ∧ days ≤ 10 := by simp [transit]
def mortgageRole (qualified first junior : Bool) :=
  if first then 2 else if qualified then (if junior then 3 else 1) else 0
--@ 22904 22907 | 通常未占有时抵押人视为所有人，特别条款改作共同，第一顺位占有时两者同归于该人 | 1月1日状态。0抵押人、1共同、2第一顺位单独、3次顺位占有者与在先共同；比較通常组不含次顺位
theorem firstPossession (first : Bool) :
    (mortgageRole false first false = mortgageRole true first false ↔ first = true) ∧
    (mortgageRole true first true = 3 ↔ first = false) := by
  cases first <;> decide
--@ 22913 22914 22965 | 普通有形货物在地课税，设质后改以质权人为被评人须1月1日实际占有，不能由次日占有补足 | 固定在州内同一市镇，非船、非其他专门类别，货物不免税；仍可对所有人征收
theorem pledgeDate (situated possessJan later : Bool) :
    (((situated ∧ (possessJan ∨ later)) ∧ ¬(situated ∧ possessJan)) ↔
      situated ∧ possessJan = false ∧ later) ∧
    ((situated ∨ (situated ∧ possessJan)) ↔ situated) := by
  cases situated <;> cases possessJan <;> simp
--@ 22904 22909 | 已死亡者仍列1月1日登记人，未分遗产另可不具名向继承人评税，任一人先缴全额后按份追偿 | 限遗嘱或继承人姓名尚未载当地遗嘱法院记录，二人份额已定且全可追偿，比较出口非税额叠加
theorem coheirs (first second : Nat) (namesListed : Bool) :
    (¬namesListed ∧ (first+second)-second = first ∧ first+second > first) ↔
      namesListed = false ∧ second > 0 := by cases namesListed <;> simp
--@ 22910 22911 | 遗嘱争议致权属不明仍可向遗产概称评税，不能自动发生所有权查询费用留置 | 后者限先前未评、现查明登记人并登记，善意无通知受让人排除。比较留置种类，查询额含登记费
theorem searchLien (assessed found recorded bonaNoNotice : Bool) :
    (¬assessed ∧ found ∧ recorded ∧ ¬bonaNoNotice) →
      ¬(assessed ∧ found) ∧ ¬bonaNoNotice := by grind
def taxablePublicUse (profit nonpublic exemptGround leaseCongress : Bool) :=
  (profit || nonpublic) && !exemptGround && !leaseCongress
--@ 22938 22963 22976 | 联邦房地产本体豁免不排除经国会准许的租赁权益评税，§3E与§2B的适用关系 | 固定本体受联邦禁税保护，国会许可仅及租权，§2B其他排除为exemptGround。两路径均不以本体留置或变卖强制，排除另有联邦限制
theorem leaseOnly (profit nonpublic exemptGround congress : Bool) :
    (taxablePublicUse profit nonpublic exemptGround congress ∨ congress) ↔
    ((profit ∨ nonpublic) ∧ exemptGround = false) ∨ congress := by
  cases congress <;> simp [taxablePublicUse]
--@ 22938 | 已具其他征税条件且有同年替代支付时，本条净额归零的最小门槛 | 非联邦特别排除、非公用地役或机场公共必要用途，未另规定。未约定税负不影响进入评税
theorem creditedPILOT (tax paid : Nat) :
    tax - paid = 0 ↔ tax ≤ paid := by omega
--@ 22939 23031 | 镇为卖方和镇为买方两方向，1月2日至6月30日交易均可涉及次财年，但落在相反的收款与减免方向 | 普通镇有地售给不免税买主，或镇非征收取得地后主管部门已书面请求。固定正次年额，售出通知加30日与无息日取迟
theorem twoDirections (sold jan june due notice : Nat) :
    (jan < sold ∧ sold ≤ june ∧ notice+30 > due) ↔
    (jan+1 ≤ sold ∧ sold ≤ june ∧ max (notice+30) due ≠ due) := by omega
def blindCredit (accepted : Bool) (rate : Nat) :=
  if accepted then 50000 else max (5000 * rate / 1000) 43750
--@ 22976 | 第37A款当地采纳后替代第37款，满额抵减提高、持平、降低的完整费率分界 | 每千美元税率以美分输入。合法州居民盲人，七月一日满足自有或共有且实际为住所，非逃税转让，应缴及估价足够。未计地方追加
theorem blindness (rate : Nat) :
    (blindCredit true rate > blindCredit false rate ↔ rate < 10000) ∧
    (blindCredit true rate = blindCredit false rate ↔ rate = 10000) ∧
    (blindCredit true rate < blindCredit false rate ↔ 10000 < rate) := by
  simp [blindCredit]; omega
--@ 22976 | 原固定额较有利时改采第37A款，州负担不变而地方负担增加6250美分 | 现行法两种文本路径分算，原抵减437.50美元，新500美元，州均负87.50美元。无其他减免及地方附加
theorem allocationBlind (rate : Nat) (bound : rate ≤ 8750) :
    (blindCredit true rate - 8750) = (blindCredit false rate - 8750) + 6250 := by
  simp [blindCredit]; omega
--@ 22976 | 对同处房产已享第37或37A款时，另一项附加免税只有第18或45款避开本节一般互斥 | 仅判互斥，不保证任一额外款成立。18A不同于18，无其他特别法调整
theorem stacking (same hardship renewable : Bool) :
    ((¬same ∨ hardship ∨ renewable) ∧ same) ↔ same ∧ (hardship ∨ renewable) := by
  cases same <;> simp
--@ 22976 22997 | 直接竞争者可在三个月内提起慈善免税资格争议，无须是该组织自身。竞争不单独满足运动场部分失免 | 市镇内适格受损者，非申请组织。第三款(b)还须直接竞争应税同业、评估人认定存在非列举用途时间，本案其他免税均满足
theorem competition (rival unauthorized : Bool) (months : Nat) :
    ((rival ∧ months ≤ 3) ∧ ¬(rival ∧ unauthorized)) ↔
    rival ∧ months ≤ 3 ∧ unauthorized = false := by
  cases rival <;> cases unauthorized <;> simp
--@ 22976 | 慈善机构专项医疗照护的两个四分之一不能用合计比例替代 | 本款(c)通常支路，按价值和收入各100单位，受益者、无偿住院及用途已核，不含法定强制收治机构及额外条件
theorem dualQuarter (property income : Nat) :
    ((property+income ≥ 50 ∧ ¬(property ≥ 25 ∧ income ≥ 25)) ↔
       property+income ≥ 50 ∧ min property income < 25) := by omega
def farmExcise (value : Nat) := if 5*value < 10000 then 0 else 5*value
--@ 23050 | 农具牲畜每千五美元，未满十美元不征，整元估价2000时出现跃变 | 普通非公司主农业使用者按期宣誓，标的非另免，未地方免征。额以千分之一美元计
theorem farmFloor (v : Nat) :
    (farmExcise v = 0 ∧ farmExcise (v+1) > 0) ↔ v = 1999 := by
  unfold farmExcise; split <;> split <;> omega
--@ 23040 23050 | 船舶及农用动产同为合理迟报可减至特别税额的150%而截止分别为12月31日和10月31日 | 合格美国登记且专捕鱼船权益与非豁免农机各估6000美元，仅比较迟报减税下限。日序在通常四月一日与三月一日后
theorem lateFloor (file oct dec : Nat) :
    ((file ≤ dec ∧ ¬file ≤ oct) ↔ oct < file ∧ file ≤ dec) ∧
    (6000 / 300) * 3 / 2 = 30 ∧ (6000 * 5 / 1000) * 3 / 2 = 45 := by omega
def statutoryPipeline (miles : Nat) (utility : Bool) := miles ≥ 25 ∧ utility = false
--@ 22952 22961 | 天然气输送管线在25英里门槛进入动产专门估值，未报不可控与明知重大虚报的上诉障碍不同 | 排除164章气电公司，1月底应报，默认估算；固定已认证、单一管网一市镇且7月15日前。虚报与未报分支独立
theorem pipeline (miles : Nat) (utility returned beyond falseMaterial : Bool) :
    (statutoryPipeline miles utility ∧
     ((returned ∧ ¬falseMaterial) ∨ (¬returned ∧ beyond))) ↔
      (25 ≤ miles ∧ utility = false ∧
       (if returned then falseMaterial = false else beyond = true)) := by
  cases returned <;> simp [statutoryPipeline,and_assoc]
--@ 22959 22966 | 电话公司估值上诉中，被上诉人另诉最迟日何时越过七月底固定日，资料提供依税务专员请求另审 | 七月日序延续至八月，单一业主单一市镇，未在7月15日前自行上诉；资料限所知或占有
theorem phone (received : Nat) (requested known : Bool) :
    (max 30 (received+15) > 30 ∧ requested ∧ known) ↔
    received > 15 ∧ requested ∧ known := by cases requested <;> cases known <;> simp <;> omega
--@ 22960 22961 | 公司本可征收而协议买入的地产权益与按专门估值的管线不可混按地产 | 无章程或法定免税且非州公产、铁路，分别比较地产有无征收权及管线专条。§3B关闭不推免税
theorem domain (taken purchase could line : Bool) :
    ((taken ∨ (purchase ∧ could)) ∧ ¬line ∧ ¬taken) ↔
    taken = false ∧ purchase ∧ could ∧ line = false := by
  cases taken <;> simp [and_assoc]
--@ 22964 22951 | 同一楼房部分合格托育改按居住类后，其他商业部分不变时总税额不变的充要条件 | 合40A§9C且无其他豁免，估值与分档率固定，未作金额舍入
theorem childcare (childcarePart rest residential commercial : Nat) :
    childcarePart * residential + rest * commercial =
    childcarePart * commercial + rest * commercial ↔ childcarePart = 0 ∨ residential = commercial := by
  by_cases h : childcarePart = 0
  · simp [h]
  simp only [Nat.add_right_cancel_iff,h,false_or]
  exact ⟨Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero h),fun h => congrArg (childcarePart * ·) h⟩
--@ 22958 | 发电设施贬值的历史过渡支付在2001、2002两个财年按90%、80%比较，固定税率时次年差额需增加八分之一方持平 | 仅历史期、合格主体，无排除性约定，正同率，价值差分别以1996年1月1日对2000及2001相应价
theorem power (gap1 gap2 : Nat) :
    90*gap1 = 80*gap2 ↔ 8*gap2 = 9*gap1 := by omega


def budgetNet (aid unpaid : Nat) := aid - unpaid
--@ 22841 22849 22916 | 分配到期抵扣的净额与地方反向欠州净额不能同时为正，预算援助毛额十二期等额不保证净收等额 | 固定同一到期份额、同一笔应付款且无重复扣减；只演算给付时抵扣，不以§20四期字面代替§18C月付
theorem crossDebt (aid owed : Nat) :
    min (budgetNet aid owed) (owed-aid) = 0 ∧
    budgetNet aid owed + owed = (owed-aid) + aid ∧
    budgetNet 100 30 ≠ budgetNet 100 0 := by
  unfold budgetNet; omega
--@ 22840 22841 22916 | 同等年度名义总额按四季发与按月发在季度末累计一致，前两个月不同 | §18B公路四等份与§18C预算援助十二等份分别演算，§20亦列季度时限。固定按最迟日付、足额与无欠款；不主张两种时限不能协调
theorem monthlyQuarterly (part month : Nat) (h : part > 0) :
    ((month/3)*(3*part) = month*part) ↔ month%3 = 0 := by
  rw [← Nat.mul_assoc]
  constructor
  · intro hx
    have := Nat.eq_of_mul_eq_mul_right h hx
    omega
  · intro hx
    rw [show month / 3 * 3 = month by omega]
--@ 22840 | 公路基金不足按比例削减与有余按比例加发两公式拼成同一比例 | 固定分配总应得正数，交叉相乘，单个市镇原应得为share，不假定可任意舍入
theorem highwayPool (share available total : Nat) :
    (if available ≤ total then share*available else
      share*total+share*(available-total)) = share*available := by
  split
  · rfl
  · rw [← Nat.mul_add,show total+(available-total) = available by omega]
--@ 22844 22841 | 区域学区第70章款项11月底后若上年报告未获接纳认证，即使落在常规教育月付范围也受阻 | 限本条列举区域学区，接纳证明以州库收到为准，不推成所有市镇预算援助冻结
theorem aidHold (novemberEnd payment : Nat) (accepted delivered : Bool) :
    (novemberEnd < payment ∧ ¬(accepted ∧ delivered)) ↔
    novemberEnd + 1 ≤ payment ∧ (accepted = false ∨ delivered = false) := by
  cases accepted <;> cases delivered <;> simp <;> omega
--@ 22853 22840 22926 | 各局2月1日前报次财年估计，专员3月1日前通知。一般公路款排除中的§18B例外会降低待征缺口 | 整数金额，需求已扣其他适用估收；特殊公路分配为正且还有缺口才严格减少。另排贷款与一般税收
theorem roadEstimate (need other roads : Nat) :
    need - (other+roads) < need-other ↔ need > other ∧ roads > 0 := by omega
--@ 22919 22926 22931 | 估计州县税不足次年补，多估次年抵，铁路认购负债利息超过收入部分还须另加 | 前年无令或证明时先定率，年度净额有符号差，固定铁路缺口未在一般需求重复计算，无借债替代
theorem nextEstimate (first next actual rail income : Nat) :
    (first:Int) + (next + ((actual:Int)-first) + (↑(rail-income):Int)) =
      actual + (next:Int) + (↑(rail-income):Int) := by omega
--@ 22922 22823 22924 | 属最低考核范围的人员培训经指定须参加，与非常事件调整税额限制的书面条件相互独立 | 调整另固定符合基年、非经常及偏离原意，普通以自由现金减征属于正常做法，仅判断可调整前提
theorem freeCash (needed written usual : Bool) :
    (needed ∧ ¬(written ∧ ¬usual)) ↔ needed ∧ (written = false ∨ usual) := by
  cases written <;> cases usual <;> simp
--@ 22927 22928 | 定税率即通知与至少每月通报减免共用镇会计员、否则镇财务官的后备路径 | 只建镇上此接收人分支，不排除审计员另收。给定定率月与有减免月，可同人但一次报告不能覆盖不同月
theorem reporting (fixed abated : Nat) (accountant : Bool) :
    ((if accountant then (fixed,1) else (fixed,2)) =
     (if accountant then (abated,1) else (abated,2))) ↔ fixed = abated := by
  cases accountant <;> simp
--@ 22933 22934 22935 23055 | 州县两税可并评；被要求税种漏评须另派，五个月追偿与罚则触发不同 | 固定依法应评、逾原期限且镇未付。州县从令证收悉算，区税仅同属两百美元以内罚款范围，镇税漏评另派但不入§93
theorem lapse (stateCounty district ownTown : Bool) (months : Nat) :
    ((stateCounty ∨ district ∨ ownTown) ∧ ¬(stateCounty ∨ district) ∧
      ¬(stateCounty ∧ months ≥ 5)) ↔
      stateCounty = false ∧ district = false ∧ ownTown := by
  cases stateCounty <;> cases district <;> simp
def preliminaryOK (prior estimate extra : Nat) := 80*estimate ≤ 41*prior + 40*extra
--@ 22930 22990 | §23D与§57C一般预征上限按前税额102.5%的一半，季度体系另计改良税增一半时新增区间 | 固定所需批准完备、无公投净增及其他费用，§23D只取一般式不叠加例外。按金额同单位精确比较
theorem improved (prior proposed improvement : Nat) :
    (preliminaryOK prior proposed improvement ∧ ¬preliminaryOK prior proposed 0) ↔
    41*prior < 80*proposed ∧ 80*proposed - 41*prior ≤ 40*improvement := by
  unfold preliminaryOK; omega
def quarterCount (small : Bool) (dollars mailed dec : Nat) :=
  if mailed > dec ∨ (small ∧ dollars ≤ 100) then 1 else 2
--@ 22988 22990 | 接纳小额优先规则恰在实际账单不超百元且不晚于12月底寄出时改变季度两期结果 | 2017年7月起财年，普通季度方案、正额，未另发第三季度预单，迟寄本已单期
theorem smallBill (amount mail dec : Nat) :
    (quarterCount false amount mail dec ≠ quarterCount true amount mail dec) ↔
    amount ≤ 100 ∧ mail ≤ dec := by
  unfold quarterCount; simp; split <;> split <;> omega
--@ 22990 23248 23264 | 在重估年，12月底后寄出实际税单时，两章延展申请期最后日何时晚于5月1日 | 依据§59一般期限及DLS说明，实际首期无息末日作减免末日，普通季度无额外预单，不考虑周末顺延
theorem lateMail (mail may filed : Nat) :
    (may < filed ∧ filed ≤ max may (mail+30)) ↔
    may < filed ∧ filed ≤ mail+30 := by omega
--@ 22991 | 地址誓表上一财年住宅豁免与共管公寓任一免交，通知后30日补正未果才入罚款裁量 | 固定其余须交、未履行且已送达，罚以每份预单100美元，未付设留置为另一步裁量
theorem address (prior condo : Bool) (elapsed bills : Nat) :
    (¬(prior ∨ condo) ∧ elapsed > 30 ∧ 100*bills ≥ 200) ↔
    prior = false ∧ condo = false ∧ elapsed ≥ 31 ∧ bills ≥ 2 := by
  cases prior <;> cases condo <;> simp <;> omega
--@ 22871 22942 22943 | 处方表交所有应税人，名单须宣誓，波士顿仅排除本条主持宣誓的规定 | 固定已给规定空表，评估员或经认证公证人主持。波士顿另依适用程序，不推出可免宣誓
theorem oath (sworn boston assessor notarySeal : Bool) :
    ((sworn ∧ (boston ∨ assessor ∨ notarySeal)) ∧ ¬(sworn ∧ (assessor ∨ notarySeal))) ↔
    sworn ∧ boston ∧ assessor = false ∧ notarySeal = false := by
  cases sworn <;> cases assessor <;> cases notarySeal <;> simp
def bookComplete (electronic clauses certificates signed : Bool) :=
  (if electronic then clauses && certificates else certificates && clauses) && signed
--@ 22972 22977 22979 | 合法电子册仍须含签证及指定条文，未签§52声明罚十美元但不据此使原本合法税失效 | 固定一项镇内评税且其余有效。分开记费与效力
theorem unsigned (electronic clauses certificates signed valid : Bool) :
    (¬bookComplete electronic clauses certificates signed ∧
      (if signed then 0 else 10) > 0 ∧ valid) ↔
    signed = false ∧ valid := by cases signed <;> simp [bookComplete]
--@ 22978 23046 22976 | 首十五款免税及地方公共用途免税须列册，7月1日前报告总额与分类，第三款另列不能重复入总额 | 三项为互斥分组，只有第三款、其余十四款和地方公共用途
theorem exemptReport (charity other municipal : Nat) :
    (charity + other + municipal + charity = charity + other + municipal) ↔
    charity = 0 := by omega
--@ 22980 22982 22972 | 收到修订界址图须移送土地法院，电子记录公开不因此当然授权直接接入终端 | 给定权利人可查其本人估值并索取副本，其他人使用设备须专员授权，另法权限不计
theorem maps (newMap revised official : Bool) :
    ((newMap ∨ revised) ∧ ¬official) ↔
      (newMap ∧ official = false) ∨ (revised ∧ official = false) := by
  cases official <;> simp
def committed (collector treasurer approved district separateList : Bool) :=
  collector ∧ treasurer ∧ approved ∧ (district → separateList)
--@ 22983 22984 22985 22986 | 征税移交有签保及格式条件；原令灭失补发同效且可无印，不能据此合并区税清单 | 镇已选征收员，collector与treasurer各指担保已批准，approved合专员格式和令载职责时点对象。区税另须单和令
theorem districtList (collector treasurer ok district : Bool) :
    (committed collector treasurer ok district true ∧ ¬committed collector treasurer ok district false) ↔
    collector ∧ treasurer ∧ ok ∧ district := by
  cases collector <;> cases treasurer <;> cases ok <;> simp [committed]
--@ 22995 | 棕地欠税和解要求当地已采纳且商业或工业区划，仅住宅区不满足 | 固定合格主体、已释放油或危险物质、为继续清理再开发，已按本地审批及通知公证，另验书记员见证，属裁量
theorem remediation (adopt commercial industrial attest : Bool) :
    ((adopt ∧ (commercial ∨ industrial) ∧ attest) ∧ ¬(adopt ∧ commercial)) ↔
    adopt ∧ commercial = false ∧ industrial ∧ attest := by
  cases adopt <;> cases commercial <;> simp
--@ 23001 23002 23003 | 跨市水源地一般1946年前路径三年均值不含建筑，1946年后分支含建筑。相同地价下三倍均值何时不变 | 固定年初持有且不在六个排除地，非为保护既有水源取得，无特别重估、特殊持有人、未独评或免税，估价均扣减免
theorem waterEra (net b1 b2 b3 : Nat) :
    net = net + b1 + b2 + b3 ↔ b1 = 0 ∧ b2 = 0 ∧ b3 = 0 := by omega
--@ 23002 23003 | 平均估值认证后的异议，旧支路收后六月与新支路认证后三月之间的窗口 | 固定认证即收，主体适格且受损，§5F重新认证估值通知后另有六月，不纳本例
theorem waterReview (elapsed : Nat) :
    (elapsed ≤ 6 ∧ ¬elapsed ≤ 3) ↔ elapsed = 4 ∨ elapsed = 5 ∨ elapsed = 6 := by omega
--@ 23004 23005 | 四流域持有地支付设前额地板，受管而未持有地另按估值差，不能对同一持有状态叠加 | 第一支固定指定分局持有且符合水源条件，第二支为§107A管制且两机关均不持有，固定差额非负。地板按前财年给付，排除重估另保底
theorem watershed (held : Bool) (prior current lower upper : Nat) :
    ((held ∧ max prior current > current) ∨
      (held = false ∧ upper-lower > 0)) ↔
    ((held ∧ prior > current) ∨ (held = false ∧ upper > lower)) := by
  cases held <;> simp <;> omega
--@ 23022 | 减免拒绝上诉中半额付款取实际或法定视同额较低者，错误要求两项会缩小申请集 | 固定无息及时缴、现无力付余款且提动议、其余遵守，委员会可附条件，不保证获准
theorem payHalf (actual deemed paid : Nat) :
    ((2*paid ≥ actual ∨ 2*paid ≥ deemed) ∧ ¬(2*paid ≥ actual ∧ 2*paid ≥ deemed)) ↔
    min actual deemed ≤ 2*paid ∧ 2*paid < max actual deemed := by omega
--@ 23029 22928 | 动产无法征收书面具结后应三十天内处理，酌减后的书面证明解除对应部分，月度减免通报另计 | 固定征收员确认无法收取、已调查且实际获减并认证，月报为另一义务
theorem abated (tax reduced days : Nat) :
    (days ≤ 30 ∧ tax - reduced = 0 ∧ reduced ≤ tax) ↔
    days ≤ 30 ∧ reduced = tax := by omega
--@ 23033 23043 | 指名合格公司资产明细逾请求30日有百元罚，终局减免还另须即时通知原值 | 非银行、应纳63章税的股份经营公司，固定已请求且有终局减免，两义务分时
theorem companyInfo (days : Nat) (instant : Bool) :
    (days > 30 ∧ instant) ↔
    (if days ≤ 30 then 0 else 100) = 100 ∧ instant := by
  split <;> cases instant <;> simp_all <;> omega
--@ 23047 23049 | 依认证投票评税的责任排除仍保留诚信例外，故意以低估招徕迁入的违法不能靠认证投票开脱 | 固定评估人已同意该提议时缺乏诚信。§89定额一千美元，不判断其他责任
theorem integrity (vote bargain : Bool) :
    ¬((vote ∧ bargain = false) ∧ bargain) ∧
    ((if bargain then 1000 else 0) > 0 ↔ bargain = true) := by
  cases bargain <;> simp
--@ 23052 23053 23054 | 蓄意逃税隐匿与提交虚假清单的罚金交集仅千元，拒报应税住客姓名二十元不在交集 | 固定各自成立并选罚金，申请住客信息的人具法定权限，非认定同案并罚
theorem returnFines (fine : Nat) :
    ((1000 ≤ fine ∧ fine ≤ 5000) ∧ fine ≤ 1000) ↔ fine = 1000 ∧ fine ≠ 20 := by omega
--@ 23056 22973 | §46遗漏分类汇总也属于违反整条义务，疏忽可课至多两百美元 | 给定单栋估价已正确入册，若欠册末各类汇总且属疏忽，按单次正罚金上限
theorem noSummary (neglect summary : Bool) (fine : Nat) :
    (neglect ∧ ¬summary ∧ 0 < fine ∧ fine ≤ 200) ↔
    neglect ∧ summary = false ∧ 1 ≤ fine ∧ fine < 201 := by
  cases neglect <;> cases summary <;> simp <;> omega


def tender (total amount : Nat) := 10 ≤ amount ∧ total ≤ amount * 10
def principal (waivable choose : Bool) (interest charges amount : Nat) :=
  if waivable && choose then amount else amount - interest - charges
--@ 23079 23080 23111 | 合格单列地块部分付款何时足额达到受领线而本金一分未减 | 移交征收后、编拍卖广告或认证等截止前，利息和催收费确已加入。无可免且决定优先冲本两条件的合取，整元，不超欠本
theorem payment (total amount interest charges : Nat) (waivable choose : Bool) :
    (tender total amount ∧ principal waivable choose interest charges amount = 0) ↔
    (max 10 ((total+9)/10) ≤ amount ∧ (waivable = false ∨ choose = false) ∧ amount ≤ interest+charges) := by
  cases waivable <;> cases choose <;> simp [tender,principal] <;> omega
--@ 23077 23079 23080 | 部分付款后最终确定的税低于付款，返超额无息；若最终无税，出示减免证前费用也免 | 固定付款均已冲本、无其他成本，单列地部分支付并未终止原先正确催告
theorem excess (paid final fees : Nat) (h : paid > final) :
    paid-final = paid ∧ (if final = 0 then 0 else fees) = 0 ↔ final = 0 := by
  split <;> omega
--@ 23076 23029 23192 | 采纳地区非土地且非动产专条的未缴税低于25可走立即处理，准减后征收员获相应贷记 | 另对动产无力缴纳具结后的30日上限对照；均非必然获减，固定机关确已核准并证明
theorem uncollectible (amount reduced day : Nat) (part : reduced ≤ amount) :
    (amount < 25 ∧ amount-reduced = 0 ∧ day ≤ 30) ↔
      amount ≤ 24 ∧ amount = reduced ∧ day ≤ 30 := by omega
--@ 23066 23059 23060 23194 | 离任人应审计后移交，收到有权保管的书记员要求须立即交还，违反时两条500美元上限均可涉及 | 固定已审计，前征收员持有且接到要求，比较文字范围不叠加罚款。非前任的普通持有人仍可受§101
theorem oldPapers (former requested refused : Bool) (fine : Nat) :
    ((requested ∧ refused ∧ fine ≤ 500) ∧ ¬(former ∧ requested ∧ refused ∧ fine ≤ 500)) ↔
      former = false ∧ requested ∧ refused ∧ fine ≤ 500 := by
  cases former <;> cases requested <;> cases refused <;> simp
--@ 23061 23076 23169 23191 23196 | 征收员拒依两月查账令出示账目收据的2.5%与违反周转缴或账簿检查义务的最低罚款在何额相等 | 各项依法要求独立成立，按移交征收额整数美元，非实际并罚
theorem auditFloor (committedAmount : Nat) :
    (25*committedAmount = 1000*300 ↔ committedAmount = 12000) ∧
    (25*committedAmount < 1000*300 ↔ committedAmount < 12000) := by omega
--@ 23062 23097 23193 | 征收受阻后适当被要求者拒助与征收员自身拒绝出账分别关系没收及免职 | 固定适当人被要求并拒，拒助没收上限10美元，征收员拒法定要求出示账簿时任免机关可免职，不据受阻本身免职
theorem assistance (blocked officerRefused : Bool) (fine : Nat) :
    (blocked ∧ 0 < fine ∧ fine ≤ 10 ∧ ¬officerRefused) ↔
    blocked ∧ fine ≥ 1 ∧ fine < 11 ∧ officerRefused = false := by
  cases blocked <;> cases officerRefused <;> simp <;> omega
--@ 23063 23121 | 外地税权人代理受领要约有效，明知索取超赎回许可金额即使未收亦触发百元罚上限 | §62第二段末句取法定最高赎回额外生。已合式指定居住代理人，固定有权人向其足额提出；未外推期间
theorem excessDemand (tendered asked lawful : Nat) (knowing : Bool) :
    (tendered = lawful ∧ knowing ∧ asked > lawful) ↔
    tendered = lawful ∧ knowing ∧ asked-tendered ≥ 1 := by
  cases knowing <;> simp <;> omega
--@ 23064 23137 23152 | 处置登记可用电子表，不能仅凭现金收支记录覆盖重新评估或获减日期 | 已用专员认可表，固定收款日期数据齐备；只测另有非现金处置必须注明日期
theorem cashBook (reassess reduce dated : Bool) :
    ¬((reassess → dated) ∧ (reduce → dated)) ↔
      (reassess ∨ reduce) ∧ dated = false := by cases dated <;> cases reassess <;> simp
--@ 23067 23194 22983 | 新任接过未收账款要求独立保证，普通保证再高也不能替代 | 固定非本人续任，余账经审计重交，镇财务官保证与一般担保均已批准，独立保证额未达主管下限亦不足
theorem successorBond (legacy separate : Bool) (bond floor : Nat) :
    ¬(legacy → separate ∧ floor ≤ bond) ↔ legacy ∧ (separate = false ∨ bond < floor) := by
  cases legacy <;> cases separate <;> simp
--@ 23068 23067 | 原保证不可追及且尚有未收税的镇满三年须另任特别征收员并另具担保，城市不入 | 原保证制度另可因未提供而宣告缺职。取三年届满节点而非滚动重任
theorem specialCollector (town recoverable : Bool) (uncollected : Nat) :
    (town ∧ 0 < uncollected ∧ recoverable = false) ↔
      town ∧ uncollected ≠ 0 ∧ ¬recoverable := by
  cases town <;> simp <;> omega
--@ 23071 23104 22926 | 土地税收取回专项周转基金不能突破余额和授权双限，利息归一般基金。取地必要额经证明另列筹资 | 固定接受、合格费用、已审批，未使用授权额为cap，专项利息不能当余额。筹资列入额不视为自动增加授权
theorem revolving (remaining cap yieldAmt request : Nat) :
    (request ≤ min (remaining + yieldAmt) cap ∧ ¬(request ≤ remaining ∧ request ≤ cap)) ↔
    remaining < request ∧ request ≤ remaining + yieldAmt ∧ request ≤ cap := by omega
--@ 23073 23098 23102 | 满十四日催告未缴后，一般不动产两年与其他税三年征收期可能分开，附有效留置的土地另有可售门槛 | 年月限从评估日历年4月1日起整月算，普通程序，税令后处分须另满足其他程序。非认定届满一律灭债
theorem collectionTimes (days months : Nat) :
    ((days ≥ 14 ∧ months ≤ 36) ∧ ¬(days ≥ 14 ∧ months ≤ 24)) ↔
      (days ≥ 14 ∧ 25 ≤ months ∧ months ≤ 36) := by omega
--@ 23075 23100 | 认为信用可疑或将离州可发特别令的入口，早于欠税合同追收的一般到期条件 | 已移交、未付款。只判断特别令的授权触发，非允许绕过§29法院审查或其他正当程序；无自愿预付
theorem acceleration (doubt leaving : Bool) (day due : Nat) :
    ((doubt ∨ leaving) ∧ ¬(due ≤ day)) ↔
      (doubt ∧ day < due) ∨ (leaving ∧ day < due) := by
  simp [or_and_right]
--@ 23078 23093 | 人名错可辨且本人应税可向拟征者收，§3漏通知本条不使原合法税失效 | 两项分别固定错名和漏发，仍须另审催告和正当程序。错名路径只论可收
theorem misnomer (identified taxable : Bool) :
    ¬(identified ∧ taxable) ↔ identified = false ∨ taxable = false := by
  cases identified <;> simp
--@ 23087 23098 | 占有人被征而非所有人时，三月离区例外只免催告不免两令及九个月在场门槛 | 原征时住区内后迁离，业主牲畜或出产在当地，月数分别自离区及移交起，普通§34程序权源另有
theorem absentTenant (months since : Nat) (first second : Bool) :
    (months ≥ 3 ∧ since ≤ 9 ∧ first ∧ second) ↔
    3 ≤ min months 3 ∧ since < 10 ∧ first ∧ second := by
  cases first <;> cases second <;> simp <;> omega
--@ 23090 23107 | 依法指定银行接收的付款按当日入账，错误印迟的同年缴款日会改变迟付判断 | 无错误年份，按§3A(a)取同年较迟印刷日，合同已依法批准不超过三年，银行清算滞后不得推迟收款日
theorem bankDate (years due printed paid settled : Nat) :
    (years ≤ 3 ∧ due < paid ∧ paid ≤ max due printed ∧ max due printed < settled) ↔
    (years ≤ 3 ∧ due < paid ∧ paid ≤ printed ∧ printed < settled) := by omega
--@ 23091 | 私人催收报酬取原应收费和所收税三分之一的较大值，错误取较小值时的差集 | 非地产税且已催告，已连续两周广告末次在开标一周前，已公开开标且按最低负责者或书面理由，所收不含利息费用，逐笔
theorem outsourcing (fee tax cost : Nat) :
    (3*cost ≤ max (3*fee) tax ∧ ¬(cost ≤ fee ∧ 3*cost ≤ tax)) ↔
    (fee < cost ∧ 3*cost ≤ tax) ∨ (3*cost > tax ∧ cost ≤ fee) := by omega
--@ 23091 | 公告连续两周与末次距开标至少一周是并列条件，非最低负责价另须书面理由 | 固定地方报纸每周刊登并公开开标，主体合格。仅测可入选，不保证中标
theorem proposals (weeks lead : Nat) (lowest reasons : Bool) :
    (weeks ≥ 2 ∧ lead ≥ 7 ∧ (lowest ∨ reasons) ∧ ¬lowest) ↔
    weeks ≥ 2 ∧ lead ≥ 7 ∧ lowest = false ∧ reasons := by
  cases lowest <;> simp
--@ 23092 | 出售应收款的强制回购期至多三年且不晚于留置失效前六个月，按总价10%限额须剔(3)款偿还 | 固定可转让、有相应约定，期间以自购买起历月，留置余期至少六月，不涉自选回购特殊六个月
theorem repurchase (expiry term price principal reimbursement : Nat) (h : 6 ≤ expiry) :
    ((term ≤ min 36 (expiry-6) ∧ 10*principal ≤ price ∧ 10*(principal+reimbursement) > price) ↔
      (term ≤ 36 ∧ term+6 ≤ expiry ∧ 10*principal ≤ price ∧ price < 10*principal+10*reimbursement)) := by omega
--@ 23093 23080 | 分开评估地块须主动分别寄发，只单独列册地块至少经利害关系人申请须分开出具 | 仅比较两条法定要求，主动发放仍可，利害关系与地块识别无争议
theorem distinctBill (assessed listed requested : Bool) :
    ((assessed ∨ ((assessed ∨ listed) ∧ requested)) ∧ ¬assessed) ↔
    assessed = false ∧ listed ∧ requested := by
  cases assessed <;> simp
--@ 23094 23099 23098 | 税令、暂缓经过及具备文书都不能消灭足额保证的禁止继续羁押条件 | 只做文本中禁止门槛，假设法院另作§29所需认定、其余手续和给合理取保时间。保证含税息费、保证人认可，不延长三十日
theorem sufficientBond (bond tax extras days : Nat) (surety : Bool) :
    (tax+extras ≤ bond ∧ days ≤ 30 ∧ surety) ↔
    (tax ≤ bond ∧ extras ≤ bond-tax ∧ days ≤ 30 ∧ surety) := by
  cases surety <;> simp <;> omega
--@ 23095 23096 23192 | 无力缴纳依法获释后，征收人两年以内程序例外与贷记口径对齐 | 仅在收单即移交且执行与收押同日、税仍未付，无镇另豁免免除或酌减；不推定征收人的责任可直接执行
theorem afterRelease (elapsed : Nat) (releaseGiven : Bool) :
    (releaseGiven ∧ ¬(elapsed ≤ 24)) ↔ releaseGiven ∧ elapsed ≥ 25 := by cases releaseGiven <;> simp <;> omega
--@ 23101 22909 | 遗产收款人经催告且收到可用款才因违付负个人责任，继承人税责不能替代任一前提 | 分属不同身份，固定未支付，款足额且专可支付本税，限§36本路径
theorem estateDefault (demanded funds : Bool) :
    ((demanded ∨ funds) ∧ ¬(demanded ∧ funds)) ↔ demanded ≠ funds := by
  cases demanded <;> cases funds <;> decide
--@ 23102 23103 23192 | 普通登记让与与财年后三年半两者中较迟者控制期限；有合法障碍并登记声明时可继续但获悉解除后须六月内行动 | 让与登记与转让同日，未退未付，无§61或无效取地另延、上位法另限，声明副本应交审计并临时贷记
theorem continuedLien (alien elapsed since : Nat) :
    (max 42 alien ≤ elapsed ∧ since ≤ 6) ↔
    (42 ≤ elapsed ∧ alien ≤ elapsed ∧ since ≤ 6) := by omega
--@ 23106 23102 | 一月完成指定地点登记交付的情形，正式催告后满十四天仍可能不能刊出售广告 | 固定有效留置，日序参数为两历月实际长度，给定早于该界，普通免催告情形另排
theorem posted (days twoMonths : Nat) :
    (days ≥ 14 ∧ ¬(days ≥ twoMonths)) ↔
    14 ≤ days ∧ days+1 ≤ twoMonths := by omega
--@ 23109 23110 23112 | 同一税单自愿捐赠，奖助与老人残障税援项目一般至少1美元，退役军人条未列同一下限 | 各自已接受授权获批且无另定金额。只判条文明列门槛，退役军人基金用途与监管另受限，不保证实际可捐零钱
theorem gifts (cents : Nat) :
    (0 < cents ∧ ¬(100 ≤ cents ∧ 100 ≤ cents)) ↔ 0 < cents ∧ cents ≤ 99 := by omega


--@ 23132 22904 | 可用登记共有人中一个或数人姓名进行评估，但出售或取地对象须整体 | 两人共有，各有严格正份额，固定§43等条件均满足，份额单位不变
theorem namedOwner (nameOne nameTwo : Bool) (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    ((nameOne ∨ nameTwo) ∧ a < a+b ∧ b < a+b ∧ ¬(nameOne ∧ nameTwo)) ↔
      nameOne ≠ nameTwo := by
  cases nameOne <;> cases nameTwo <;> simp [ha,hb]
--@ 23156 23158 | 申请时预存估计费用，实际产权审查费按法院核准数；若收费低有余而终局登记遗漏，处分备忘不能替代 | 固定其他费用与估计相同，仅考察终局登记与不作处分备忘，申请通知已登记
theorem examination (other estimated allowed : Nat) (registered memo : Bool) :
    (other+allowed < other+estimated ∧ ¬(registered ∧ ¬memo)) ↔
    (allowed < estimated ∧ (¬registered ∨ memo)) := by
  cases registered <;> cases memo <;> simp
--@ 23158 23172 | §80B确权申请未说明瑕疵不妨碍提出，但受§75一般通知语言与登记要求 | 固定宣誓、来源地块地点卷页及已知关系人齐，未有优先程序。须易懂且附最常用七种语言提示，数量够不代表所选语言正确
theorem translated (used topSeven : Nat) (plain filing : Bool) :
    ((used ≥ 7 ∧ topSeven ≤ used ∧ topSeven = 7) ∧ plain ∧ filing) ↔
    7 ≤ used ∧ topSeven = 7 ∧ plain ∧ filing := by
  cases plain <;> cases filing <;> simp <;> omega
--@ 23159 23160 | 整体欠税后已登记分割，所涉部分所有人或抵押权人在止赎申请前可寻求分部赎回，仍须通知他人 | 已按整体征取或出售，仅§76A首段，排除另走拟分割方案；法院仍有裁量，止赎后§68另审
theorem partialParcel (mortgage owner registered others : Bool) (petition foreclosure : Nat) :
    ((owner ∨ mortgage) ∧ registered ∧ others ∧ petition < foreclosure ∧ ¬owner) ↔
    mortgage ∧ registered ∧ others ∧ petition < foreclosure ∧ owner = false := by
  cases owner <;> simp
--@ 23161 | 赎回裁令排除水费等项目后，镇经书面催付三个月未付而权利人诉期一年自赎回起，两期可挤空 | 月份为周年同日起算的整月格点，限等足三月后才起诉，利息年6%另算；不主张错误使其他有效税权无效
theorem utilityDemand (delay : Nat) :
    (∃ filing : Nat, delay+3 ≤ filing ∧ filing ≤ 12) ↔ delay ≤ 9 := by
  constructor
  · rintro ⟨filing,h,k⟩
    omega
  · intro h
    exact ⟨12,by omega,by omega⟩
--@ 23162 23163 | 城镇止赎后持有免评，仍须书面通知征收员，评估人经请求另获通知。止赎前付费契约限实际受益期间例外 | 只取镇有税权，无转让，benefit含间接受益，不推止赎前契约当然有效
theorem owned (foreclosed held request benefit : Bool) :
    ((foreclosed ∧ held) ∧ ¬(foreclosed ∧ request) ∧ ¬(¬foreclosed ∧ benefit)) ↔
      foreclosed ∧ held ∧ request = false := by
  cases foreclosed <;> cases held <;> simp
def publicNotice (mail post spots : Nat) := 14 ≤ mail ∧ 14 ≤ post ∧ 2 ≤ spots
--@ 23165 | 契据转让与拍卖通知分开，公告满十四日并不足以替代两处张贴和原所有人挂号通知 | §77B由保管员拍卖，固定地址、内容及承诺明细正确。该条明定通知不足本身不使产权无效，不审宪法问题
theorem saleNotice (mail post spots : Nat) :
    (post ≥ 14 ∧ ¬publicNotice mail post spots) ↔
      (14 ≤ post ∧ (mail < 14 ∨ spots < 2)) := by unfold publicNotice; omega
--@ 23165 | 两受让人须各递宣誓陈述，契据尚须载明已收，欠税但有善意待审减免可通过相应内容条件 | 无列举犯罪，只有一人欠同地地产税。分别检查陈述内容、递交与契据记载，不以其他人合格替代
theorem bothGrantees (one two recital goodFaith : Bool) :
    ((one ∧ two ∧ recital ∧ goodFaith) ∨
      (one ∧ two ∧ ¬recital ∧ goodFaith)) ↔
      one ∧ two ∧ goodFaith := by cases recital <;> simp
def modest (price cap debt fee : Nat) :=
  price ≤ cap ∧ price < debt + min 500 fee
--@ 23168 | 低值土地不能只看逐年调整上限，费用不足门槛另以实际与500美元取小 | 固定超过90日、单地块权属要件已证，其他债费合计为debt。只比较一个法定法律费用项，无重复计入
theorem modestLand (price cap debt fee : Nat) :
    (modest price cap debt fee ∧ debt ≤ price) ↔
    price ≤ cap ∧ debt ≤ price ∧ price-debt < 500 ∧ price-debt < fee := by
  unfold modest; omega
--@ 23168 23170 | 普通成交契据签署后十五日登记与十日不付改由镇购后六十日内登记的差异 | 以销售日为零，首支同日签契，另支原买主超过10日未付转镇购，镇售契据期限自销售起
theorem recordSale (days : Nat) :
    (days ≤ 60 ∧ days > 10 ∧ ¬days ≤ 15) ↔ 16 ≤ days ∧ days ≤ 60 := by omega
--@ 23168 23171 23173 | §79公告完成不能代替§80A挂号送达门，二十年补正路径另有及时起诉与登记限制 | 固定未事前赎回或诉禁且契据合式登记；只测成文法障碍，未裁宪法通知与财产保障。例中20年内已有完备登记诉讼且获救济
theorem barred (served claim notice relief : Bool) :
    (¬served ∧ ¬(¬(claim ∧ notice ∧ relief))) ↔
       served = false ∧ claim ∧ notice ∧ relief := by simp
--@ 23168 | 数块合卖余额按原取价比例分配，恰为2比3时任一等分方案在正额时改变双方数 | 单位金额为10的倍数，扣足依法成本，有权人五年内请求。限低值出售，不适用通常土地法院终局止赎余额程序
theorem surplusSplit (k : Nat) :
    (4*k + 6*k = 10*k) ∧ (4*k = 5*k ↔ k = 0) ∧ (6*k > 5*k ↔ k > 0) := by omega
--@ 23183 23102 | 有效留置经催告十四日可以出售或取地，当地已指定出售时裁量集合缩小 | 固定选择前市规有效无在途程序，其他程序另行满足，不对旧案溯及
theorem directed (elapsed : Nat) (directSale : Bool) :
    (elapsed ≥ 14 ∧ ¬(elapsed ≥ 14 ∧ directSale = false)) ↔
    elapsed ≥ 14 ∧ directSale := by cases directSale <;> simp
--@ 23184 23185 22983 | 未设征收员亦无警役而移交县警长，张贴后30日内不得扣押，期间缴纳收5% | 固定依法移交且同时张贴，金额为20美元倍数，不论后续救济
theorem sheriff (days blocks : Nat) :
    (days ≤ 30 ∧ (20*blocks)*5/100 = blocks) ↔ days ≤ 30 := by omega
--@ 23187 23189 23152 | 财务官兼征收员的副手六十日交还令，仍须每周转款或存专户和至少每月报未收令 | 固定一笔仍未收另有收款，副手具保证，现金账另记收款人及日期，按完整周与月判断
theorem deputy (returnDays : Nat) (turn deposit monthly : Bool) :
    ((returnDays ≤ 60 ∧ monthly ∧ (turn ∨ deposit)) ∧ ¬turn) ↔
      returnDays ≤ 60 ∧ monthly ∧ turn = false ∧ deposit := by
  cases turn <;> simp
--@ 23188 23100 | 州内经营外州公司税已到期未缴的一般诉权先于六十日停止经营禁令门槛 | 合法移交，已到期另经过正整数日，衡平禁令须申请且法院可发，非自动停业
theorem suitFirst (days : Nat) :
    (0 < days ∧ ¬(0 < days ∧ days ≥ 60)) ↔ days ≥ 1 ∧ days ≤ 59 := by omega
--@ 23190 23192 | 镇向欠税人应付款扣留不超含息费未付额，已扣由征收人获贷记 | 固定已移交、应付且经征收员请求，取可用最大额，无论镇有无税权。未决其他权利不在本模型
theorem offset (payable unpaid fees : Nat) :
    let withheld := min payable (unpaid+fees)
    withheld + (unpaid+fees-withheld) = unpaid+fees ∧
      (payable-withheld > 0 ↔ payable > unpaid+fees) := by
  simp; omega
def vet (rating : Nat) (unemployable : Bool) :=
  decide (rating = 100) || unemployable
--@ 23197 | 退役人员服役致残合并评级100%或个别无法就业择一即可，两种误漏的完整条件 | 仅这两条退役支路，联邦退伍军人事务部已认定且c.4§7身份合格，车辆本人所有已登或租用，自用非商业且仅一辆，无其余免税
theorem veteran (rating : Nat) (unemployable : Bool) :
    (vet rating unemployable ∧ ¬(rating = 100 ∧ unemployable)) ↔
    ((rating = 100 ∧ unemployable = false) ∨ (rating ≠ 100 ∧ unemployable)) := by
  cases unemployable <;> simp [vet]
def reliefPair (one two : Bool) := ¬(one ∧ two)
--@ 23197 | 对同一合格人两辆符合其余条件的私用非商业车，逐辆可享检查遗漏唯一的双享组合 | 仅判本段一辆上限。分别免任一辆是未违反上限，并未推定选择次序或机关批准
theorem singleCar (first second : Bool) :
    reliefPair first false ∧ reliefPair false second ∧
    (¬reliefPair first second ↔ first ∧ second) := by simp [reliefPair]
--@ 23197 | 同月换车另付该月税，旧车可额外减全年十二分之一，但五美元最低余额与最小减额要同时满足 | 固定全年整数月额、已申请并符合转让及登记条件。base为旧车应征，ordinary为通常申请额；只判申请全额通过
theorem sameMonth (base ordinary extra : Nat) :
    ((5 ≤ ordinary+extra ∧ ordinary+extra+5 ≤ base) ∧ ordinary < 5) ↔
    ordinary < 5 ∧ 5-ordinary ≤ extra ∧ ordinary+extra+5 ≤ base := by omega
--@ 23197 23202 | 2025年7月明纳登记撤销、暂停及类似状态不等于恢复车辆登记效力 | 只测本节明示的拓展，普通有效登记已存在时该拓展不增加入口；§2A例外独立
theorem registered (normal revoked suspended similar : Bool) :
    ((normal ∨ revoked ∨ suspended ∨ similar) ∧ ¬normal) ↔
    normal = false ∧ (revoked ∨ suspended ∨ similar) := by
  cases normal <;> simp
--@ 23201 23205 23206 23212 | 车辆征收沿用60章但具结无法收取与错过减免申请的未付部分分审，后者另须意见及指南 | 前者三十日内处理且经调查，后者每年8月1日前报告。船舶只限确实相宜时转用，不自动导入车辆专属要件
theorem exciseRelief (collectable favorable complies relevant : Bool) (balance : Nat) :
    (relevant ∧ balance > 0 ∧ favorable ∧ complies ∧ ¬(¬collectable)) ↔
    relevant ∧ balance ≠ 0 ∧ favorable ∧ complies ∧ collectable := by
  cases relevant <;> cases favorable <;> cases complies <;> cases collectable <;> simp <;> omega
--@ 23213 22913 | 七一联邦登记且船主为本州居民才入年度名册，普通非商运非商业捕鱼船的习惯泊地认定另审 | 船舶年度名册须报习惯泊地，税址另有主要所在地后备，名册并非税责证明
theorem vesselList (documented resident moored : Bool) :
    (documented ∧ resident ∧ ¬(documented ∧ resident ∧ moored)) ↔
    documented ∧ resident ∧ moored = false := by
  cases documented <;> cases resident <;> simp


--@ 22824 22825 22826 | 书面索取可取得资料满30日仍未交触发不得作证及本镇决定终局，8月10日前递状不独自保证可审 | 固定合格书面请求、持续不交，截止前合法收到拟估值通知，6月10日前听证，7月20日前改值通知，受损镇拟普通上诉
theorem lostTestimony (days : Nat) (obtainable : Bool) (submitted aug10 : Nat) :
    (submitted ≤ aug10 ∧ ¬(obtainable ∧ days ≥ 30)) ↔
    (submitted ≤ aug10 ∧ (obtainable = false ∨ days ≤ 29)) := by
  cases obtainable <;> simp <;> omega
--@ 22826 22827 22886 | 上诉次年一月二十日届满未裁视拒，至一月三十一日终局平衡估值期限之间有十一天 | 固定次年一月日号，到期日起算后首日为21。旧报告初步证据效力到新报告，不以视拒代替新报告
theorem equalized (day : Nat) (replacement : Bool) :
    (20 < day ∧ day ≤ 31 ∧ ¬replacement) ↔
    (1 ≤ day - 20 ∧ day - 20 ≤ 11 ∧ replacement = false) := by
  cases replacement <;> simp <;> omega
--@ 22829 22830 22831 | 2019后州有地估值隔年调整，3月1日前确定的地块增减仍进入年报，等面积进出不改变总值 | 同市镇且同亩价，调整后基数外生，年报只看及时已认定地，州有地资格已核
theorem stateLand (base per gained sold : Nat) (positive : 0 < per) :
    (base + per*gained = base + per*sold ↔ gained = sold) ∧
    ((2026-2019)%2 ≠ 0 ∧ (2027-2019)%2 = 0) := by
  simp
  exact ⟨Nat.eq_of_mul_eq_mul_left positive, fun h => congrArg (per * ·) h⟩
--@ 22829 22833 22834 | 州有地年报比例乘核拨额，某镇报告比例不变时受拨额不变的充要条件 | 比例整数同一尺度，含零份额。估值年次年7月1日起财年，未计其他援款
theorem PILOT (share old revised : Nat) :
    share*old = share*revised ↔ share = 0 ∨ old = revised := by
  by_cases h : share = 0
  · simp [h]
  simp only [h,false_or]
  exact ⟨Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero h),fun e => congrArg (share * ·) e⟩
--@ 22836 22854 | 防洪征取认证11月1日、州库给付11月20日，交通补助认证也在20日，不能用相同最后日概括三项 | 已符合法定征取，固定未改采重估，以前五年均估和现税率。交通只取教育专员已核项目
theorem november (flood paid travel : Nat) :
    (max flood (max paid travel) ≤ 20 ∧ ¬(flood ≤ 1 ∧ paid ≤ 20 ∧ travel ≤ 20)) ↔
      2 ≤ flood ∧ flood ≤ 20 ∧ paid ≤ 20 ∧ travel ≤ 20 := by omega
--@ 22837 23003 | 州林品收入按1987年6月1日取得日期分8%和50%，市镇跨境流域另按立木价8%，相同百分数未必同额 | 固定有权采伐，三个替代情形，不含MWRA。以百分之一计，面额已按各自口径给出
theorem stumpage (old recent town : Nat) :
    (8*old = 50*recent ∧ 8*old = 8*town) ↔
    4*old = 25*recent ∧ old = town := by omega
--@ 22846 22951 | 初始住宅系数65%在两类模型中满足非住宅征额不超价值比150%的精确边界 | 只有住宅与商业且两者正，满额估值总份额100，住宅承担其价值占比的65%。仅§1A首轮上调检查，固定无后续特别调整
theorem classLimit (home : Nat) (h : home ≤ 100) :
    10000 - 65*home ≤ 150*(100-home) ↔ home ≤ 58 := by omega
--@ 22847 22896 | 公司分类异议取4月30日和名单发出后30日孰后，四月一日当日发出亦延至五月一日 | 合格受损方含评估委员会，按四月日序，税务上诉委员会有管辖，书面决定通知十日另算
theorem aprilList (dispatch : Nat) :
    (max 30 (dispatch+30) > 30 ↔ dispatch > 0) ∧ max 30 ((1:Nat)+30) = 31 := by omega
--@ 22852 22844 | §18A无款亦要通知市镇财务官，11月底后未收接纳证明时有应款也不得拨 | 截止后、独立无欠州扣减，给付入口等同正额且已收证明；通知与实付分开
theorem certification (amount : Nat) (approved : Bool) :
    ((amount = 0 ∨ ¬approved) ↔ ¬(amount > 0 ∧ approved)) := by
  cases approved <;> simp
--@ 22858 | 州库信托存款年度征收按上年平均额的百分之一的二十分之一，年末数替代恰在等于平均时不变 | 仅依法须存机构，上年月度等权整均值已确定，以二千分之一计，不含舍入
theorem depositAverage (prior total : Nat) :
    (12*2000*prior = 2000*total) ↔ 12*prior = total := by omega
--@ 22861 | 外州类似税互惠执行，征收权限证书具终局证明力而相似性证书只作初步证据 | 固定授权与相似性证明各已交，有效反证仅冲破相似性，法定应纳且非罚息
theorem comity (reciprocal contrary : Bool) :
    ((reciprocal ∧ ¬contrary) ∨ (reciprocal ∧ contrary)) ∧
     ¬(reciprocal ∧ ¬contrary) ↔ reciprocal ∧ contrary := by
  cases contrary <;> simp
--@ 22863 22870 22922 | 必要培训触发出席及本地负担注册、材料和必要差旅，无须把全额列为州技术服务抵扣 | 固定§1标准下§3所办项目，专员必要判定同时影响要求出席与开支，比较仅付注册费基准
theorem training (necessary : Bool) (fee materials trip : Nat) :
    (if necessary then fee + materials + trip else 0) > fee ↔
      necessary ∧ (materials > 0 ∨ trip > 0) := by cases necessary <;> simp <;> omega
--@ 22867 22868 22869 22870 22849 | 未遵整改到法院命令后由镇申请州服务，州先负担再从可拨款扣除，有缺口的条件 | 已认定估值违法且源于最低标准、书面通知后合理时间不改，法院已命。只测§4B申请服务已提供分支、无其他扣款
theorem correction (order asked supplied : Bool) (due cost : Nat) :
    ((order ∧ asked ∧ supplied) ∧ min due cost < cost) ↔
    order ∧ asked ∧ supplied ∧ due < cost := by
  cases order <;> cases asked <;> cases supplied <;> simp <;> omega
--@ 22865 23238 23259 | 农园及休闲主管须定实施表式，59至65C范围内实质符合的电子表格不因格式偏差失效 | 固定主管已规定、其他程序完备；不从实质不合推出当然无效。本条只保证差异本身不影响
theorem substantial (identical conforms electronic : Bool) :
    ((identical ∨ conforms) ∧ ¬identical ∧ electronic) ↔
    identical = false ∧ conforms ∧ electronic := by
  cases identical <;> simp
--@ 22872 22873 | 一般房地产可调取评估人资料，欠缴核查取得特定居民宣誓资料后必须纳入且另转车辆登记官 | 已取得的宣誓资料与普通自愿调研不同，不赋予公众查阅权
theorem unpaidAudit (got included forwarded : Bool) :
    ¬(got → included ∧ forwarded) ↔ got ∧ (included = false ∨ forwarded = false) := by
  cases got <;> cases included <;> simp
--@ 22875 22877 | 已缴明显文书错误按申请前至多三个财年审查，市镇§5减免补偿请求不同、须在相关财年末前提 | 给定有权补偿、对主管申请时钟与补偿另申请。年度整数，同年在补偿截止前，专员书面许可酌减且不计息
theorem reimburseTime (year filed : Nat) :
    (filed > year ∧ filed ≤ year+3 ∧ ¬(filed ≤ year)) ↔
    filed-year = 1 ∨ filed-year = 2 ∨ filed-year = 3 := by omega
--@ 22878 | 可负担住宅新业主协议减免税本额至多75%，利息费用至多全额，平均总额75%测试并不等价 | 固定当地采纳、合格开发商、所担保债务不由新业主负责且程序完备。酌定，未处理其他减免
theorem redevelopment (principal extras : Nat) :
    (3*principal + 4*extras > 3*(principal+extras)) ↔ extras > 0 := by omega
--@ 22880 22895 | 五名委员同党上限三，在仅两党填满五席时各至少两名，拨款下五名律师另计 | 固定无党籍交叉、五名受聘律师非委员，不把雇员名额加入党籍分母
theorem partySplit (a b : Nat) (full : a+b=5) :
    ((a ≤ 3 ∧ b ≤ 3) ↔ a = 2 ∨ a = 3) ∧ a+b+5 = 10 := by omega
--@ 22891 22894 | 波士顿外听证可依法安排，距波士顿五十英里内过夜费用仍不合理 | 取1至50英里，已实付公务支出，仅判明确排除，超界并不当然报销
theorem travel (miles : Nat) (positive : 0 < miles) :
    miles ≤ 50 ↔ miles-1 < 50 := by omega
--@ 22892 22893 | 选择公共利益裁判出版不缩减年度工作统计，遗漏非公开案例可能改变结案均时 | 仅两案已结同组，一件出版，整数日均时用倍数比较；年报另需未结数与成员逐项信息
theorem reports (printed other : Nat) :
    2*printed = printed+other ↔ printed = other := by omega
--@ 22881 22888 | 证据前要求或委员会指示正式记录时，地方普通上诉可再用三个月裁决，另有事实报告时钟 | 固定非专员且非简易小额，已记录即取得延长权限不代表必用。记录关闭含书状，从届满月比较
theorem recording (timely directed : Bool) (months : Nat) :
    (months ≤ (if timely ∨ directed then 6 else 3) ∧ months > 3) ↔
    (timely ∨ directed) ∧ 4 ≤ months ∧ months ≤ 6 := by
  split <;> grind
--@ 22882 | 主席书面指定职员可主持宣誓，传唤证人权另授委员 | 仅审本句明示权，不否定其他授权
theorem oathPower (member designated written : Bool) :
    ((member ∨ (designated ∧ written)) ∧ ¬member) ↔ ¬member ∧ designated ∧ written := by
  cases member <;> simp
--@ 22883 22884 | 先前由委员会定公平现金价，此后两财年业主再诉且新估更高时向被上诉方转移证明责任 | 同一地块，原值已判；未能举证可加判合理准备审理费，并非自动给付，给付经§12证明
theorem laterValuation (elapsed old assessed : Nat) (positive : elapsed > 0) :
    (elapsed ≤ 2 ∧ assessed > old) ↔
    ((elapsed = 1 ∨ elapsed = 2) ∧ assessed-old > 0) := by omega
--@ 22885 22886 22889 | 同类比较可采及官方比率初步证据不代替损害额计算，普通非分类市镇估值分母受上年最终平衡值封顶 | 已认定不成比例，税总额与该物业价值正。取税总额1000、物业100，用交叉相乘比较应付额，不涉已实施分类
theorem equalRate (cash final : Nat) (p : 0 < cash) (q : 0 < final) :
    0 < min cash final ∧ ((100000*min cash final < 100000*cash) ↔ final < cash) := by omega
--@ 22887 22846 | 合条件气电上诉启动重分类后，未曾估值上诉人有三十日迟诉通道 | 已有§56认证或§1A认定，§64或65案已立未决前动议且重分类命令已出，时间自该决定命令起
theorem utilityOrder (filed before : Bool) (day : Nat) :
    (filed ∧ before = false ∧ day ≤ 30) ↔ filed ∧ ¬before ∧ day < 31 := by
  cases filed <;> cases before <;> simp <;> omega
def silenceClock (board : Bool) (withdraw : Nat) := if board then 3 else max 6 withdraw
--@ 22896 23249 23265 | 本地书面减免三个月沉默视拒，地类申请三个月视准，专员减免另有六个月或撤回同意孰迟 | 分别审一般地方无书面延期、农业与休闲分类、专员经书面同意后撤回且仍未裁的路径。均不自动停止征收
theorem silence (months withdraw : Nat) :
    (boardOutcome true false months ∧ silenceClock true withdraw ≤ months ∧
      ¬silenceClock false withdraw ≤ months) ↔
    3 ≤ months ∧ (months < 6 ∨ months < withdraw) := by
  simp [boardOutcome,silenceClock]; omega
--@ 22897 22902 22900 | 形式程序原则一申请一地，数申请可合审且无需同一申请人，预付一类邮件可送达 | 同镇同一地区，未特别许多地合状，主席可并审，普通邮寄到法定地址，另令送达另审
theorem petitions (parcels : Nat) (near postedOK : Bool) :
    (parcels ≥ 2 ∧ near ∧ postedOK ∧ ¬parcels = 1) ↔
    parcels > 1 ∧ near ∧ postedOK := by
  cases near <;> cases postedOK <;> simp <;> omega
--@ 22898 22897 | 不动产简易程序转正式的2万估价门槛与正式立案费5万分档间存在中间区 | 申请人已选简易，转移通知书面已缴转费，三十日内可选择，不推费用数额
theorem transfer (value days : Nat) :
    ((value > 20000 ∧ days ≤ 30) ∧ ¬(value > 50000)) ↔
    20001 ≤ value ∧ value ≤ 50000 ∧ days ≤ 30 := by omega
def smallClaims (formalOnly principalIssue : Bool) (principal ancillary : Nat) :=
  formalOnly = false ∧ (if principalIssue then principal else ancillary) ≤ 25000
--@ 22899 | 小额争议按每个法定单位，争税本额时通常排除罚息，仅争罚息则对罚息本身设限 | 同一年度同一税种，正式程序未主动要求，无其他特别排除，不把本金和附项合计
theorem claims (tax interest : Nat) :
    ((smallClaims false true tax interest ∧ ¬smallClaims false false tax interest) ↔
    tax ≤ 25000 ∧ interest ≥ 25001) := by simp [smallClaims]; omega
--@ 22901 22898 22899 | 简易和小额不适用本条转引的231章发现程序，不据此豁免物业查验；评估报告交换另有30日门槛 | 固定动产不动产有形标的场景，拒查可驳回，另固定已准交换动议或主动指示。仅对照§8A明文排除，不主张小额案必涉物业
theorem discovery (informal small : Bool) (lead : Nat) :
    (¬(informal ∨ small) ∧ ¬(30 ≤ lead)) ↔
    informal = false ∧ small = false ∧ lead ≤ 29 := by
  cases informal <;> cases small <;> simp <;> omega


def substitute (suffolk nantucket absent : Bool) (service : Nat) (bonded : Bool) :=
  !(suffolk || nantucket) && absent && decide (service ≥ 1) && bonded
--@ 24334 24349 24367 | 波士顿及楠塔基特镇财长兼任的两县不适用普通助理任命授权；其他县正职不能履职时，任满一年及年度担保两门缺一不可 | 仅核新任助理临时代行，假定其他州县衔接法不排除，其他任命手续齐，未检查保函副本备案
theorem substituteYear (s n unable bonded : Bool) (yrs : Nat) :
    (substitute s n unable (yrs+1) bonded ∧ ¬substitute s n unable yrs bonded) ↔
    ¬s ∧ ¬n ∧ unable ∧ bonded ∧ yrs=0 := by
  simp [substitute]; grind
def ordinaryBill (suffolk majority clerk vouchers boston : Bool) :=
  majority && clerk && (if suffolk then boston else vouchers)
--@ 24337 24344 24397 | 普通付款命令多数签署并经书记员记录认证后，波士顿审计放行与原凭证随附对两种县产生不同门槛 | 仅普通非例外账单，§18没有将§11全体排除，§42作为Suffolk补充。非特别财政制度
theorem auditChange (majority clerk vouchers boston : Bool) :
    ordinaryBill true majority clerk vouchers boston ≠ ordinaryBill false majority clerk vouchers boston ↔
    majority ∧ clerk ∧ vouchers ≠ boston := by
  cases majority <;> cases clerk <;> simp [ordinaryBill] <;> grind
--@ 24335 24340 24344 | 适格债权虽在批准后三十日内支付，款项超未用预算仍触发个人责任 | 非Suffolk，非法律特别要求且无§34例外，凭证及证明齐备；不主张付款时限授权超支
theorem timelyOverdraft (delay remaining bill : Nat) :
    (delay ≤ 30 ∧ ¬ (bill ≤ remaining)) ↔ delay < 31 ∧ 0 < bill-remaining := by omega
--@ 24336 24335 | 联邦项目配套资金准予支付不等于可以转交县委员二次支出 | 非Suffolk，已获配套拨款；批准者为县委员会。只审转付步骤
theorem federalRoute (matching approved onward : Bool) :
    ((matching ∧ approved) ∧ ¬(matching ∧ approved ∧ ¬onward)) ↔
      matching ∧ approved ∧ onward := by grind
def originalToState (court indigent : Bool) := court || indigent
--@ 24338 24339 | 最高或高级法院特定开庭费用及合格贫困方费用原件均送州，不能仅从县债归档规则推断县应留原件 | 两类依指定转引；另有独立县债凭据须妥存，测试二选一归档设备遗漏何时发生
theorem twoFiles (court indigent countyDebt : Bool) :
    (originalToState court indigent ∧ countyDebt ∧
      ¬(originalToState court indigent ∧ ¬countyDebt)) ↔
    countyDebt ∧ (court ∨ indigent) := by simp [originalToState];grind
def season (closed money highways : Bool) (sent : Nat) :=
  closed && money && highways && decide (sent<1101)
--@ 24341 24342 24357 24358 24360 | 七月十日旧账窗口结束后分栏收支表与道路等政务报告均入年报，十一月一日当天寄出不合 | 非两特县，按主管账式齐备计money，过十日立即制表，其余附件及收件齐；日期用同年MMDD
theorem reportDate (closed money roads : Bool) (sent : Nat) :
    (closed ∧ money ∧ roads ∧ sent≤1101 ∧ ¬season closed money roads sent) ↔
     closed ∧ money ∧ roads ∧ sent=1101 := by simp [season];grind
--@ 24357 | 分项目报告不能把甲欠支与乙超支先净额再列，重合恰在至少一方差额为零 | 两项目预算甲多支a、乙少支b，另附政务报告中税收预借与长期借款必须分列，不能用净额补正
theorem separateBudget (a b : Nat) :
    (a-b=a ∧ b-a=b) ↔ a=0 ∨ b=0 := by omega
--@ 24345 24394 24418 24419 | 当月县财长薪资、核准助理费、真实适当出差开支纳县负担，工资首日支付和差旅首日明细报核不等于差旅首日到期 | 非Suffolk无特别薪期；工资单合规，差旅仅计当日已审计核准；办公室费用排除
theorem expenseSlip (salary clerical travel : Nat) (authorized audited : Bool) :
    salary+(if authorized then clerical else 0)+(if audited then travel else 0)=salary+clerical+travel ↔
    (authorized ∨ clerical=0) ∧ (audited ∨ travel=0) := by
  cases authorized <;> cases audited <;> simp <;> omega
def kin (prior earned other : Nat) (beneficiary demand notice : Bool) :=
  !demand && !notice && decide ((if beneficiary then 0 else prior+earned)+other≤2500)
--@ 24346 24347 | 职工死亡有退休指定受益人时休假款先归其而不进遗产，可使其他应付款落入2500美元简易渠道 | 已采纳且应付前一年度未给与本年度已赚，无补偿，有效申请；死亡已逾一月，其余遗产就业债权正，遗产管理人书面催告及已知遗产程序阻断裁量
theorem deathPay (prev earned other : Nat) (demand notice : Bool) (owed : other>0) :
    (kin prev earned other true demand notice ∧ ¬kin prev earned other false demand notice) ↔
    (¬demand ∧ ¬notice ∧ 1≤other ∧ other≤2500 ∧ 2500 < prev+earned+other) := by
  simp [kin]; grind
--@ 24345 24348 | 在职薪金入账户取明示授权，县退休金汇信用社另须退休者书面指定金额 | 同人不同时期，固定合格成员已指定信用社，扣款一旦选择就须转交，仅有明确口头同意不满足书面
theorem twoConsents (explicit written amount : Bool) :
    (explicit ∧ ¬(written ∧ amount)) ↔
    (explicit ∧ ¬written) ∨ (explicit ∧ ¬amount) := by grind
--@ 24351 24356 | 依法向县交账缴款的官员满十天仍欠即通知地区检察官，不以提前30日利息通知为条件 | 欠额固定且到期日法定，整年欠款，专条年8%，仅本途利息；县为原告不推及所有被诉程序财长必列
theorem interestGate (principal days lead : Nat) (positive : 0<principal) :
    (days ≥ 10 ∧ (if 30≤lead then 8*principal else 0)=0) ↔
    10≤days ∧ lead<30 := by split <;> omega
--@ 24350 24420 | 财长故意失职追缴由州检察长为县提起，非针对县起诉，无§20一律列财长为县方当事人的触发 | 固定单次故意失职，比较法定50至1000与错误只取上限；作为违法人被告身份另论
theorem forfeiture (amount : Nat) (againstCounty : Bool) :
    ((50 ≤ amount ∧ amount ≤ 1000) ∧ ¬(againstCounty ∨ amount=1000)) ↔
    50 ≤ amount ∧ amount<1000 ∧ ¬againstCounty := by cases againstCounty <;> simp <;> omega
def eligibleBank (excess current prior : Bool) (months : Nat) :=
  excess && !current && !(prior && decide (months < 36))
--@ 24352 24353 | 最佳可得利率仍要排除现任或前三年内任职银行；跨越三年边界只对历史关联有影响 | 固定县财长、合格州内银行、非即时所需，无其他存放授权重写；以整月索引，比较离职满35月和37月，避开周年日
theorem lookback (excess current prior : Bool) :
    eligibleBank excess current prior 35 ≠ eligibleBank excess current prior 37 ↔
    excess ∧ ¬current ∧ prior := by simp [eligibleBank]
--@ 24352 24354 | 法院书记员存款利息默认归州，法院指示归本诉当事人时从年度移交中去除 | 已归还本金，另无别项分配；第一到第十日年度划付，比较旧账现金总数
theorem courtInterest (gross directed : Nat) (h : directed≤gross) :
    gross-directed+directed=gross ∧ (gross-directed=gross ↔ directed=0) := by omega
--@ 24355 | 无主款两年后入县，原权人六年期限自入县而非原收款时起算 | 无其他处置法律，以到账两周年后延迟k月转付，按月份位置不推日终
theorem staleClaim (lag after : Nat) :
    (after ≤ 72 ∧ 72 < 24+lag+after) ↔ after ≤ 72 ∧ 48 < lag+after := by omega
--@ 24361 24334 | 多县公共机构由主管认定总部或主所在地县保管，非每一个出资县财长 | 双县均出资，一县为Nantucket镇财长兼任，独立适用§27A且无特别法；总部已确定
theorem oneCustodian (headquartersHere : Bool) :
    (if headquartersHere then (true,false) else (false,true)) ≠ (true,true) ∧
    ((if headquartersHere then (true,false) else (false,true)).1 ↔ headquartersHere) := by
  cases headquartersHere <;> decide
--@ 24337 24359 24362 | 受资产管理机关管辖并适用州资本项目编列流程的县设施，设计与施工面积各自偏离不超原数一成，二者间仍可差两成 | 固定转引项目定义与流程适用、无特法，书面认证并满足预算及无重大偏离等独立条件。比较原面积十倍k与两个极端方案，不判实际审批
theorem squareFeet (k : Nat) (h : k>0) :
    let stage := fun n => 9*(10*k) ≤ 10*n ∧ 10*n ≤ 11*(10*k)
    stage (9*k) ∧ stage (11*k) ∧ 10*(11*k) > 11*(9*k) ∧ 11*k-9*k=2*k := by
  dsimp; omega
--@ 24362 24360 | 县预算与年报传送截止相差一天，前者可十一月一日，后者须此前 | 同一日寄出给重叠法定对象，已依法分送；预算提前听证及张贴、登报、邮寄三项至少十四日
theorem hearingDate (post press mail date : Nat) :
    (14 ≤ min post (min press mail) ∧ date ≤ 1101 ∧ ¬date < 1101) ↔
      14≤post ∧ 14≤press ∧ 14≤mail ∧ date=1101 := by omega


def beforeAllocation (net carry tenth : Nat) (allCarry : Bool) :=
  net - (if allCarry then carry else carry-tenth)
--@ 24368 | 以去年征额十分之一为界，超额扣与全扣两读的差等于余额和该界的较小数；进入分摊前已出现 | 非两特县，批准预算和补充预算减非贷款预计收入足额，另有偿债安排。仅比较同一净额一次扣的竞争口径，不认定后段重复扣款
theorem carryPolicy (net carry tenth : Nat) (enough : carry ≤ net) :
    beforeAllocation net carry tenth false - beforeAllocation net carry tenth true = min carry tenth ∧
    (beforeAllocation net carry tenth false = beforeAllocation net carry tenth true ↔ carry=0 ∨ tenth=0) := by
  simp [beforeAllocation]; omega
--@ 24368 24369 24356 | 两等权市镇、每镇两等期条件下，拨款基数1000、余额120、上年税1000，两读下每期相差25，提前通知后整年利息相差2 | 假定最新均衡分摊各半，十一月一日及次年五月一日，无贷款扣除无欠债另征；固定至少提前30日有效通知，8%年率仅单个期款
theorem splitLevy :
    let installment := fun flag => beforeAllocation 1000 120 100 flag / 2 / 2
    installment false=245 ∧ installment true=220 ∧
    8*(installment false - installment true)=2*100 := by decide
--@ 24370 24375 | 预备金不能直接支票，异常或未预见支出申请45日未决可转报，不等同可直接划用 | 一名以上应税居民或州检察长方满足本条司法执行申请人门；即使无人申请亦不改变转报时间
theorem reserve (emergency unplanned ag : Bool) (silent inhabitants : Nat) :
    ((emergency ∨ unplanned) ∧ 45 ≤ silent ∧ ¬(ag ∨ inhabitants≥1)) ↔
    (emergency ∨ unplanned) ∧ silent≥45 ∧ ¬ag ∧ inhabitants=0 := by grind
--@ 24371 | 新增养老金拨备须同时受去年特定县税的百分之五和参加市镇总均衡估值十分之一约束 | 顾问会建议，现储备含利息且未超，追加后即时，冻结其他流入流出，整数单位
theorem addReserve (last valuation balance deposit : Nat) (h : 10*balance≤valuation) :
    (deposit≤min (last/20) (valuation/10-balance)) ↔
    20*deposit≤last ∧ 10*(balance+deposit)≤valuation := by omega
--@ 24371 24345 | 全额追收联邦拨款产生的未来养老金成本前，工资表即使签字合格亦不能使用拨款支付工资 | 已授权追收，非Suffolk，选择现金门且不计非现金；比较两种审核器
theorem federalSalary (signed : Bool) (cash kind due : Nat) :
    ((signed ∧ due ≤ cash+kind) ∧ ¬(signed ∧ due≤cash)) ↔
    signed ∧ cash<due ∧ due-cash≤kind := by cases signed <;> simp <;> omega
--@ 24373 | 预算前按不劣条件延展合同取十二月三十一及次年预算通过后六十日之晚者，仍受前半年月均约束 | 当期适格合同，day为同一日序，半年总额sum，新月均数exact，不纳另有规则的地产租赁及团险
theorem contractTail (dec budget day sum exactCost : Nat) :
    (day≤max dec (budget+60) ∧ dec<day ∧ 6*exactCost≤sum) ↔
    (dec<day ∧ day≤budget+60 ∧ exactCost≤sum/6) := by omega
--@ 24370 24373 24374 | 公路协议可突破普通拨款与临时支出限制，但合计不超前一财年公路拨款且跨年余额用至九月三十日 | 按82、84章合格约定，两项为全部，同财年形成，下年日历日MMDD，单笔均合限。仅审余款
theorem roadGrant (a b last date : Nat) (ha : a≤last) (hb : b≤last) :
    ¬(a+b≤last ∧ date≤930) ↔
    b>last-a ∨ 931≤date ∧ a≤last ∧ b≤last := by omega
--@ 24376 24395 24396 | 六月监所公务款入账须附宣誓明细并立即副送；次月十五日既是月报也是监所年报的截止 | 固定无其余违规，六月收付款已归账，月报已在同日送县委员；另就刑事事项七月宣誓报表不混用十五日
theorem jailReturn (sworn duplicate : Bool) (july : Nat) (p : july>0) :
    (sworn ∧ duplicate ∧ july≤31 ∧ ¬(july≤15 ∧ july≤15)) ↔
    sworn ∧ duplicate ∧ 16≤july ∧ july≤31 ∧ july>0 := by grind
def emergencyLoan (unforeseen bargaining rejected trust letter : Bool) (months : Nat) :=
  unforeseen && !bargaining && !rejected && (!trust || letter) && decide (months≤24)
--@ 24377 | 紧急借款的受托机构书面请求只有在其他资格已满足并且确属受托事项时才改变准入 | 须突发不可避免且年度送审时不可合理预见，非集体议约或本财年否决项目，有全员过半监督机关批准，上限两年，排除保留地
theorem emergencyPaper (unexpected labor rejected trust : Bool) (months : Nat) :
    (emergencyLoan unexpected labor rejected trust true months ∧
     ¬emergencyLoan unexpected labor rejected trust false months) ↔
    unexpected ∧ ¬labor ∧ ¬rejected ∧ trust ∧ months≤24 := by simp [emergencyLoan];grind
--@ 24378 | 当年税未核准用前一年度上限，核准后借款资格变化完全由额度所处区间判断 | 非一般信用借款；当年税预借，限合法当年收入偿还且续借自原借起累计一年内；取本笔为全部
theorem taxCapacity (last current note oldTerm extension : Nat) :
    ((oldTerm+extension≤12 ∧ note≤last) ∧ ¬(oldTerm+extension≤12 ∧ note≤current)) ↔
    (oldTerm+extension≤12 ∧ current<note ∧ note≤last) := by omega
--@ 24379 24383 | 为提前赎回专户保留的资金可突破普通八成投资限制，受偿日后才到期的投资不在例外 | 以全部拨入合法信托，固定合格工具，利息仅用于原券，排除经营赤字。普通限额以债券收入为分母，假设两资金池同额
theorem investment (size invested due redemption : Nat) :
    ((invested≤size ∧ due≤redemption) ∧ ¬(5*invested≤4*size)) ↔
      size*4/5 < invested ∧ invested≤size ∧ due≤redemption := by omega
--@ 24378 24380 | 同样续期累计13到24个月时，税预借不合而序列债预借可能合格；二者均有招标公告例外 | 普通县、原票期短于一年，月为整数，目的及偿还方式均合，序列终期未延。不将公告例外作借款授权
theorem anticipation (spent more : Nat) (short : spent<12) :
    (spent+more≤24 ∧ ¬spent+more≤12) ↔
    13-spent≤more ∧ more≤24-spent := by omega
--@ 24381 24384 | 新增债务普通发行须县内及波士顿分别公告，利率经委员批准不能补足任一不足 | 固定1920年4月22日后发行、县内至少两报、非例外；假定一份报纸可同时符合两地，仅当确有重合，审算术下界
theorem advertise (inCounty daily overlap : Nat) (rateApproved : Bool) (p : overlap≤inCounty) (q : overlap≤daily) :
    (2≤inCounty ∧ 3≤daily ∧ rateApproved ∧ inCounty+daily-overlap < 5) ↔
    2≤inCounty ∧ 3≤daily ∧ rateApproved ∧ 5+overlap>inCounty+daily ∧ overlap≤min inCounty daily := by grind
--@ 24382 24383 | 在获准可带溢价赎回后换发，限额仅计净新本金，不再双计原债，也不把赎回溢价计入 | 无其他特别规定，财长与委员会已批准，换债期限不延、信托条件齐，只有本金和溢价，不含其他债
theorem refundLimit (face premium original cap : Nat) :
    (face≤cap ∧ ¬face+premium+original≤cap) ↔
    face≤cap ∧ cap-face<premium+original := by omega
--@ 24379 24386 24385 | 活期县票不能发行也不能认证，合格定期县票最早可提前五日认证，计息仍从票载发行日 | 送件齐、用途与表决一致、无其余违法，比较先认证后签发的自然日差
theorem certifyFirst (lead : Nat) (onDemand : Bool) :
    (¬onDemand ∧ lead≤5 ∧ lead≠0) ↔ ¬onDemand ∧ 1≤lead ∧ lead<6 := by grind
--@ 24386 24387 24390 | 序列无记名县票可在预先另交买受人姓名后容许票上空栏；认证才产生表面证据 | 假定署名盖印及其他要求合格，选择主管肯认，比较因漏填票面而误拒的情形；不排除反证
theorem bearerProof (printed serial bearer filed recognized : Bool) :
    ((printed ∨ (serial ∧ bearer ∧ filed ∧ recognized)) ∧ ¬printed) ↔
    ¬printed ∧ serial ∧ bearer ∧ filed ∧ recognized := by grind
--@ 24388 24389 | 付清即通知并说明来源，筹得资金前注销才有退认证费裁量，通常偿还并不进入退费分支 | 单张票已缴费且获证，已取款才可能付清。仅本条退费；不讨论注销即付款的特别协议
theorem paidNotice (obtained paid cancelled : Bool) (h : paid → obtained) :
    ¬(paid ∧ cancelled ∧ ¬obtained) ∧
    ((paid ∨ (cancelled ∧ ¬obtained)) ∧ obtained ↔ paid) := by grind
def printedSignature (written majority filed stamp : Bool) :=
  (written || (majority && filed)) && stamp
--@ 24391 24392 24393 | 印刷县印与签名不同，后者须多数书面授权存财长处；合法签署后离任不造成缺陷 | 获准债券，印章真印或印刷均有效，授权书签名真本可查，比较交付时仍在任的附加测试
theorem officerLeaves (written majority filed impressed facsimile still : Bool) :
    let signed := printedSignature written majority filed (impressed || facsimile)
    (signed ∧ ¬(signed ∧ still)) ↔
      (written ∨ (majority ∧ filed)) ∧ (impressed ∨ facsimile) ∧ ¬still := by
  simp [printedSignature];grind
--@ 24398 | 县偿债基金委员会所持序列无记名票可请求换同效记名票，索取空白样式时应先提供，违法上限50 | 属规定发行人，票已合法发行；比较无请求与收到请求，罚则仅拒绝或怠于履行，非自动罚款
theorem exchangeRight (asked formRequested furnished refused : Bool) (penalty : Nat) :
    (asked ∧ (formRequested → furnished) ∧ refused ∧ 0<penalty ∧ penalty≤50) ↔
    asked ∧ (¬formRequested ∨ furnished) ∧ refused ∧ penalty≥1 ∧ penalty<51 := by grind
--@ 24399 24400 | 多年全任期职务保证后改法须逐年，后年度保单承保期间内违约排除原保单追偿；两特县财长不适用县付保费默认 | 固定后续已接收且担保公司适格，仅按此条阻断。财长保函依§3检察长批式，非他人默认高院
theorem newBond (laterDefault suffolk nantucket : Bool) (term : Nat) :
    (term>1 ∧ laterDefault ∧ ¬(¬suffolk ∧ ¬nantucket)) ↔
    2≤term ∧ laterDefault ∧ (suffolk ∨ nantucket) := by grind
--@ 24402 24420 | 仅漏登现金簿须连续超过十日才触发百元上限，若同一人在另门内为故意失职财长，正罚区间交于50至100 | 仅比较两法定集合，不断定财长在每个县均属§§44或45，不判可并罚；无其他拒绝报告情形
theorem ledgerFine (days fine : Nat) :
    (days>10 ∧ fine≤100 ∧ 50≤fine ∧ fine≤1000) ↔
     11≤days ∧ 50≤fine ∧ fine≤100 := by omega


--@ 24403 24411 24407 24415 | 县委员提出修订，四县联署跨出提议县；席位是三席，不能把四县误作四位委员投票 | 依§48原设结构条件演算，固定非主管主动提案、三十日内有报告且委员会已通过，目标未参与。排除Suffolk及依法另设机构县
theorem countiesNotSeats (joining : Nat) (suffolk opted : Bool) :
    ((4≤joining ∧ ¬suffolk ∧ ¬opted) ∧ ¬(4≤min joining 3)) ↔
    joining>3 ∧ ¬suffolk ∧ ¬opted := by grind
--@ 24404 24410 24411 | 县资金非全薪仍可能因机构主要受资进入分类；内部工作可另用名，不能把异名移至工资表 | 无指定排除，未涉医院区；固定受损人对分类书面上诉已交本县委员，须连报告和建议转送，尚未完成两项时无完整案卷
theorem rosterAppeal (allPay supported report recommendation : Bool) :
    ((allPay ∨ supported) ∧ ¬allPay ∧ ¬(report ∧ recommendation)) ↔
    supported ∧ ¬allPay ∧ (¬report ∨ ¬recommendation) := by grind
--@ 24410 24407 24415 | Suffolk计划制定归波士顿市议会但§51(c)分类申诉例外，须保留委员会裁决路径 | 限§52受损申请，固定上诉已转、听证机会已给。非§51解职听证，未解释其他特别章程安排
theorem councilBoundary (suffolk classificationAppeal : Bool) :
    ((suffolk ∧ ¬classificationAppeal) ≠ suffolk) ↔ suffolk ∧ classificationAppeal := by
  cases suffolk <;> cases classificationAppeal <;> simp
--@ 24407 | 五年以上且不在列举排除者解职听证提前三日、听后两日内书面理由均剔除周日假日 | 理由正当且其余充分听证条件具备，比较未经剔除的日历算法只会误拒决定或误准听证；每窗口恰一排除日
theorem justCause (lead decision : Nat) (pl : 1≤lead) (pd : 1≤decision) :
    ((lead≥3 ∧ decision≤2) ∧ ¬(lead-1≥3 ∧ decision-1≤2) ↔ lead=3 ∧ decision≤2) ∧
    ((lead-1≥3 ∧ decision-1≤2) ∧ ¬(lead≥3 ∧ decision≤2) ↔ lead≥4 ∧ decision=3) := by omega
--@ 24407 | 五日内申请复听，开审在申请后3至10日、完成在30日内，通知在完成后10日内。自收到解职通知至复听决定通知最迟45日 | 固定普通受保护者，简单规范日差，各阶段依序且无顺延；不把司法复审起算改为收到通知
theorem appealLadder (request opened finished notice : Nat)
    (h : request≤5 ∧ opened≥3 ∧ opened≤10 ∧ opened≤finished ∧ finished≤30 ∧ notice≤10) :
    request+finished+notice ≤ 45 ∧
    (request+finished+notice=45 ↔ request=5 ∧ finished=30 ∧ notice=10) := by omega
def liftFloor (permit applies : Bool) (floorRate old : Nat) :=
  if permit && applies then max floorRate old else old
--@ 24408 24409 24413 | 初任最低档默认被紧急高薪招聘许可突破时，同县同分类在职者需抬到招聘价。特别投票地域限制只影响被排除又低于新价者 | §51B(4)缺人等法定紧急情形经双方申请并认定，许可未撤且不超一年或依法续；未用4A等其他通道。不是常规晋档
theorem scopeRaise (rate old : Nat) (permit inside : Bool) :
    liftFloor permit true rate old ≠ liftFloor permit inside rate old ↔
    permit ∧ ¬inside ∧ old<rate := by
  cases permit <;> cases inside <;> simp [liftFloor] <;> omega
def linkedRates (permit : Bool) (rate minimum current : Nat) :=
  (if permit then rate else minimum, liftFloor permit true rate current)
--@ 24408 24409 24413 | 同岗位分类两人，独立审核员允许任取许可状态拼接，逐人投影相同却额外放过两种组合 | 两个可选状态是最低档新招与依法紧急高薪新招；同县在职者低于新档，无特别限域，且无独立调薪。抽象许可决策，非声称真实系统误判
theorem jointRecruitment (base old high : Nat) (a b : Bool) (h : base≤old) (r : old<high) :
    let pair := fun choice => linkedRates choice high base old
    let candidate := ((pair a).1,(pair b).2)
    (candidate.1 = (pair a).1 ∧ candidate.2 = (pair b).2) ∧
    ((∃ choice, pair choice = candidate) ↔ a=b) := by
  cases a <;> cases b <;> simp [linkedRates,liftFloor,Bool.exists_bool] <;> omega
--@ 24409 24413 | 进入薪阶后一般至少一年才可升档，县委员不同意时委员会批准额仍不得超过部门主管建议 | 已有正式建议及提交，年度普通档次无1957过渡或法定例外。金额不超过建议是必要非充分
theorem stepApproval (months ask amount : Nat) :
    ((months≥12 ∧ amount≤ask) ∧ ¬(months≥12 ∧ amount+1≤ask)) ↔
    1≤months/12 ∧ amount=ask := by omega
def diversityDirector (staff commissioner aptitude college : Bool) (service : Nat) :=
  staff && !commissioner && aptitude && (college || decide (service≥36))
--@ 24412 | 平等行动主管应为现职非县委员，符合学历路径而人事经验不足三年时，误取两门皆必要会排除适格者 | 仅定向已雇员designated，固定其余全部知识技能，经验用全职等效人事月数，学历为认可相关本科。无其他经验或研究生路径，不新增薪酬人员
theorem degreeRoute (staff commissioner competent degree : Bool) (service : Nat) :
    (diversityDirector staff commissioner competent degree service ∧
      ¬(degree ∧ service≥36)) ↔
    staff ∧ ¬commissioner ∧ competent ∧ degree ≠ decide (service≥36) := by
  simp [diversityDirector];grind
--@ 24412 24414 | 平权主管不得因指定另加工资，服务费应入县库；全额报酬一般条款保留必要商务支出报销 | 固定县雇员适用§55，报销真额、非加班，无其他特法。比较使用所收公务费用直接抵支与分列，金额相同也不免入库
theorem refundNotPay (salary fees actual : Nat) :
    (salary+fees=salary+actual ∧ fees>0) ↔ (fees=actual ∧ actual>0) := by omega
--@ 24416 24417 | 三名合格财长共同竞标可触发延期报酬与IRA两条免再招标路线，IRA还要求个人授权 | 竞标条件同等且产品相符，财长已选，无两条(a)独立路径，仅审(b)，不把投标例外作扣款授权
theorem pooledBids (members : Nat) (comparable authorized : Bool) :
    (3≤members ∧ comparable ∧ ¬(3≤members ∧ comparable ∧ authorized)) ↔
    members≥3 ∧ comparable ∧ ¬authorized := by grind
--@ 24416 | 仅按县法固定数字，正常退休前最后三税年补额度的提升在未用额和提高后余量间取小 | 仅测§57文字，未主张替代联邦现行额度，假定年报酬至少22500美元故基数7500，未用额已核
theorem deferralLift (unused : Nat) :
    min 15000 (7500+unused)-7500 = min 7500 unused ∧
    (min 15000 (7500+unused)=15000 ↔ unused≥7500) := by omega


--@ 18703 | 州财长其他劳动收入禁令保留非劳动及被动收入，同额收入改变构成即可改变合规 | 整数金额，来源预先分类，薪额法定基数及八季度调整不算其他来源，不推报税
theorem outsidePay (total passive : Nat) (p : passive≤total) :
    (total-passive=0 ∧ total>0) ↔ passive=total ∧ passive≠0 := by omega
--@ 18718 18734 | 州库十万履职保证，合格公司独保或至少三位批准保证人，存州务卿处后两条起诉命令途径 | 已合法存放并仅审起诉命令，州长路径须咨询同意，议会命令独立。公司独保时自然人数0
theorem bondSuit (corporate governor council legislature : Bool) (individuals : Nat) :
    let validBond := if corporate then individuals=0 else individuals≥3
    ((validBond ∧ ((governor ∧ council) ∨ legislature)) ∧ ¬(governor ∧ council)) ↔
    ((corporate ∧ individuals=0) ∨ (¬corporate ∧ individuals>2)) ∧ legislature ∧ (¬governor ∨ ¬council) := by
  split <;> grind
--@ 18823 18835 | 因缺席按资序代职不等于已具宣誓、查验危急及保证后可指定第一副手的条件 | 假定危及州库的缺席为唯一§4事由且其他副手可代行，州长顾问同意；不判先后冲突
theorem absenceOnly (absent sworn verified bonded : Bool) :
    (absent ∧ ¬(absent ∧ sworn ∧ verified ∧ bonded)) ↔
    absent ∧ (¬sworn ∨ ¬verified ∨ ¬bonded) := by grind
--@ 18835 18849 18719 | 州退休委员会助理的薪额受年度合计拨款限制，人员规则变化须即时补报 | 固定属财长部门、聘任所需助理，已按二月首周三报告，其余人员支出未超；报不报变化不增加额度
theorem assistantBudget (used budget old newRate : Nat) (ok : used+old≤budget) :
    (used+newRate>budget ∧ newRate≠old) ↔
    newRate-old>budget-(used+old) := by omega
--@ 18708 18709 18710 | 空缺封存清点后向具资格继任者交接，双份收据一存一交足以证明交付，索要盘点副本另计 | 旧任及在州保证人两次通知，二受命人协办，完整财物；固定每个请求者一份清单副本，不计封存包清单
theorem custody (requests papers : Nat) :
    (2+(1+requests)≤papers ∧ ¬(2+(1+requests+1)≤papers)) ↔ papers=requests+3 := by omega
--@ 18711 | 培训学校未领款本金经会计官证明及州检察长书面批准后归原受益者，不含移交后累积 | 按申请者个人份额，原受益者在世，充分余额，与普通信托另计
theorem unclaimedWard (certified written : Bool) (principal gains : Nat) :
    (certified ∧ written ∧ principal+gains>principal) ↔
    certified ∧ written ∧ gains≠0 := by grind
--@ 18712 18715 | 州图书馆指定赠与有专门法源，不能以普通无专法赠与的州长批准及拨款替代两院预算委员会事前同意 | 分别固定相应受托人或机关已请求且信托允许；一般账户受赠资格和支出条件合在一起比较
theorem specificGift (library house senate governor appropriation : Bool) :
    let route := if library then house ∧ senate else governor ∧ appropriation
    (¬route ∧ governor ∧ appropriation) ↔
    library ∧ governor ∧ appropriation ∧ (¬house ∨ ¬senate) := by
  split <;> grind
--@ 18713 18714 | 智力障碍服务赠与依对应部门请求，军费赠与由副官长请求并另须州长及顾问批准 | 均已收、收益可支且指定用途相符，固定请求分别已到。比较相同审批状态时额外审批对第二项的影响
theorem agencyRequest (dds adjutant governor council : Bool) :
    (dds ∧ adjutant ∧ ¬(adjutant ∧ governor ∧ council)) ↔
    dds ∧ adjutant ∧ (¬governor ∨ ¬council) := by grind
--@ 18705 18851 | 投资部门管临时现金，超过小企贷款均值才有尽可能优待；不排除安全下最高收益 | 仅两合法安全备选银行，另一家恰为均值，第一家不低于均值；比较哪种情形可同时优待并达到最高收益
theorem bankPreference (average lending rate neutral : Nat) :
    (average<lending ∧ max rate neutral=rate) ↔
    lending-average≥1 ∧ neutral≤rate := by omega
--@ 18716 18717 | 四人三十日不选第五席，州长补任与原任留任至新任具资格可重叠；服务无薪而实损经批准可报 | 原任合格且任满，仍履职，无及时选任；只看触发任命、留任与损失报销相交，不将任命视资格已完
theorem holdover (elapsed wages costs : Nat) (qualified approved : Bool) :
    (elapsed≥30 ∧ ¬qualified ∧ (if approved then wages+costs else 0)>0) ↔
    30≤elapsed ∧ ¬qualified ∧ approved ∧ (0<wages ∨ 0<costs) := by
  cases approved <;> simp <;> omega
--@ 18716 18720 | 同为五席，退休板四名选择者与消防救济委员会两组各二委任的任满继任期三年与两年不同，届中空缺均补余期 | 退休板仅第五席，消防仅委任席；届中余期为两边相同月数，不超过24，整任和补缺分别比较
theorem appointiveTerm (midterm : Bool) (remaining : Nat) (r : remaining≤24) :
    ((if midterm then remaining else 36) = (if midterm then remaining else 24) ↔ midterm) ∧
    (if midterm then remaining else 24)≤24 := by cases midterm <;> simp [r]
--@ 18704 18880 | 九月第二周三报告未付支付令及人名；五月首周一专报债券等本息到期未付或条件未履 | 两份年报对象分列。固定同一组债券记录，一条同时本金利息欠款不重计，支付令另报
theorem arrears (warrants principalOnly interestOnly both breachOnly : Nat) :
    warrants+(principalOnly+both)+(interestOnly+both)+breachOnly =
      warrants+(principalOnly+interestOnly+both+breachOnly)+both := by omega
--@ 18706 18881 | 现金流季度展望和季度债务表不同，债务服务覆盖24个月、拟售12个月 | 已识别有发债权机关报经证表；固定在季首起算、一为首月，比较同一月事件，季度展望只审所指下一季的三个月窗口
theorem horizons (month : Nat) :
    (month≤24 ∧ ¬month≤12 ∧ ¬month≤3) ↔ 13≤month ∧ month≤24 := by omega
--@ 18867 18878 18879 | 州财长收到退伍军人之家、修路及森林防火联邦款，只有公路这一项按§8指定记入公路基金 | 三笔给付各符法定目的，无其他重分类。退伍之家仅拨款后用于维持，不另断森林款最终账户
theorem federalFunds (home road forest : Nat) (appropriated : Bool) :
    (home+road+forest-road = forest+(if appropriated then home else 0)) ↔
    appropriated ∨ home=0 := by cases appropriated <;> simp <;> omega


def discharge (honorable other evidence orientation identity expression hiv : Bool) :=
  honorable || (other && evidence && (orientation || identity || expression || hiv))
--@ 18877 | 只录荣誉条件会遗漏四项明示例外且只遗漏符合原因及文书要求者 | §78(b)(1)、(g)，最终服役期，other指因列明原因在其他非荣誉条件下退役，两状态互斥且原因以DD214或同等文书为据；固定其余入伍前六个月住所与指定行动等资格
theorem honorableGate (h other documented o i e hiv : Bool) (exclusive : other → ¬h) :
    discharge h other documented o i e hiv ≠ h ↔
    other ∧ documented ∧ (o ∨ i ∨ e ∨ hiv) := by
  simp [discharge]; grind
def warAward (eligible foreignDanger six : Bool) :=
  if !eligible then 0 else if foreignDanger then 1000 else if six then 500 else 0
--@ 18877 | 境外获国防部危险补助的首次合格行动与满六月无危险补助行动，分别漏计1000和500 | 适用上款身份纠正的两例，固定文书仅性别表现原因，active排除列明训练，首笔无须拨款。第二例境外，避开(b)(3)修饰歧义
theorem dischargeWitness :
    let ok := discharge false true true false false true false
    warAward ok true true - warAward false true true = 1000 ∧
    warAward ok false true - warAward false false true = 500 ∧
    warAward (discharge false true false false false true false) true true=0 := by decide
--@ 18877 | 同样合格首次与后一次回返的半额增加不改变总额，恰在后次无拨款或后次不达实体门槛 | 仅一轮后续部署，无部分拨款。以未拨款表示当前未支付，非权利永久消灭
theorem laterDeployment (initial : Nat) (funded eligible danger six : Bool) :
    (initial+(if funded then warAward eligible danger six/2 else 0)=initial) ↔
    ¬funded ∨ ¬eligible ∨ (¬danger ∧ ¬six) := by
  cases funded <;> cases eligible <;> cases danger <;> cases six <;> simp [warAward]
def medalPay (days months : Nat) (incapacity otherBonus : Bool) :=
  if months≥6 ∧ (days≥90 ∨ incapacity) ∧ ¬otherBonus then 300 else 0
--@ 18877 | 远征勋章路线身体失能只豁免服役九十日，不免入伍紧前六个月住所，也不突破该期间无其他州战时奖金 | 具境外服役和勋章及退役资格，失能确使服役未完成。比较申请时有无该原因
theorem medal (days domicile : Nat) (other : Bool) :
    (medalPay days domicile true other - medalPay days domicile false other=300) ↔
    domicile≥6 ∧ days<90 ∧ ¬other := by
  unfold medalPay; split <;> split <;> grind
def survivorPayment (unpaid : Nat) (activeDeath : Bool) :=
  unpaid + (if activeDeath then 1000 else 0)
--@ 18877 | §78(b)(5)末及(d)重复死亡加项，逐句累加比同一事件一次计多一千的充要条件 | 假设两句均覆盖已核准的同一勋章申请且原款尚未给付，比较错误重复执行与按州指导一次执行，非主张两次给付权；遗属总额非逐个等分
theorem oneEvent (base : Nat) (activeDeath : Bool) :
    (survivorPayment (survivorPayment base activeDeath) activeDeath -
      survivorPayment base activeDeath = 1000 ↔ activeDeath) ∧
    (survivorPayment base activeDeath=base ↔ ¬activeDeath) := by
  cases activeDeath <;> simp [survivorPayment]
def keno (debtor felony objection hearing approval : Bool) (mail notice : Nat) :=
  !debtor && !felony && decide (21≤min mail notice) && (!objection || (hearing && approval))
--@ 18729 | §27执照申请Keno，公函和网站均提前21日，正式地方书面反对可经听证与书面公共利益批准克服 | 限§27A(b)新发，其他通知内容齐；排除欠州款和重罪，非1996年前执照撤销
theorem localObjection (debt felony hearing approval : Bool) (mail notice : Nat) :
    keno debt felony true hearing approval mail notice ≠ keno debt felony false hearing approval mail notice ↔
      ¬debt ∧ ¬felony ∧ 21≤mail ∧ 21≤notice ∧ (¬hearing ∨ ¬approval) := by
  simp [keno];grind
--@ 18729 | 从未有Keno的市镇，两类潜在持牌人均无时有增长款路径；引入首个普通持牌人可能反失 | 仅§27A(c)正增长、无撤销暂停或历年保底、无听证豁免，新增§27普通持牌者并未获Keno，另一类为138章§12
theorem growthLoss (hospitality hadRetail : Bool) :
    let path := fun (retail : Bool) => ¬retail ∧ ¬hospitality
    (path hadRetail ∧ ¬path true) ↔ ¬hadRetail ∧ ¬hospitality := by simp
--@ 18721 18817 | 州彩票法§22列举区间未含§36仍有单独三年一次审计要求，不因可追加审计而延长 | 按整节编号，附字母不推断。以已足三年为到期，仅示列举过滤器会漏何项
theorem auditOutside (elapsed : Nat) :
    let named := fun (k : Nat) => (22≤k ∧ k≤35) ∨ (37≤k ∧ k≤40) ∨ (56≤k ∧ k≤58)
    (named 35 ∧ ¬named 36 ∧ named 37 ∧ elapsed≥3) ↔ elapsed>2 := by dsimp;omega
--@ 18819 18818 | 先有beano牌，售票另证且仅限许可场所与法定目的；普通市议会多数及市长同意不能替代团体存在五年 | 非波士顿市已允许，合格团体，主管两证均愿发。比较四年与五年，宗教慈善教育其一即满足目的
theorem premises (council mayor place education charity religion : Bool) :
    let ok := fun (years : Nat) => council ∧ mayor ∧ 5≤years ∧ place ∧ (education ∨ charity ∨ religion)
    (ok 5 ∧ ¬ok 4) ↔ council ∧ mayor ∧ place ∧ (education ∨ charity ∨ religion) := by
  dsimp;grind
--@ 18818 | 授权组织按零售值十分之一购票，票面总值100单位，佣金成本最多5，组织毛利30与最低派奖45之和仍未穷尽余款 | 同批等比例计，以毛利法定上限、最低奖及委员会成本上限为独立界；未处理差额归属
theorem ticketBalance (k cost : Nat) (p : k>0) :
    ((2*cost≤10*k ↔ cost≤5*k) ∧
      100*k-(10*k+30*k+45*k)=15*k ∧ 0<15*k) := by omega
--@ 18819 18820 | 改期不能突破同星期几、年内三次、提前三十日并维持显著求助标识 | §38排期与§38A独立经营义务一并审，原两日及允许时段均符，标识含名称号码及求助可用说明。前三次可改，第四次不行
theorem reschedule (prior lead : Nat) (sameDay notice : Bool) :
    let ok := fun n => n≤3 ∧ lead≥30 ∧ sameDay ∧ notice
    (ok (prior+1) ∧ ¬ok (prior+2)) ↔ prior=2 ∧ lead≥30 ∧ sameDay ∧ notice := by
  dsimp;grind
--@ 18821 18824 | 按实际游戏收入5%随表缴，超过十日但获准延长可免单纯迟延；假报仍在罚则分支 | 固定充足付款且未有另行处罚，书面表按规定。grant为额外天数，缺少主观要件问题不推定
theorem beanoReturn (day grant receipts tax : Nat) (falseInfo : Bool) (paid : receipts=20*tax) :
    ((day>10 ∧ ¬(day>10+grant ∨ falseInfo)) ∧ 100*tax=5*receipts) ↔
     10<day ∧ day-10≤grant ∧ ¬falseInfo := by grind
--@ 18821 | 扣完退款等净收先二比三分，六月或十二月一日未拨余转普通基金，初分不等同永久留存 | 净额5k，彩票基金中已拨a不超其份额，其余未拨
theorem sweep (k a : Nat) (h : a≤2*k) :
    a+(3*k+(2*k-a))=5*k ∧ (3*k+(2*k-a)=5*k ↔ a=0) := by omega
--@ 18819 18822 | 双证机构地方审批机关书面请求触发beano须暂停或撤销，raffle违法则主管另有裁量 | 地方请求仅及beano，不推定raffle当然违法。比较强制措施与另一证可处分的分歧
theorem twoPermits (request statutory regulation : Bool) :
    (request ≠ (statutory ∨ regulation)) ↔
    (request ∧ ¬statutory ∧ ¬regulation) ∨ (¬request ∧ (statutory ∨ regulation)) := by
  cases request <;> cases statutory <;> cases regulation <;> simp


def halfShare (pool rollover : Nat) := pool/2+rollover
--@ 18826 18827 18828 | 六月底选举基金各半之后，若初选未用余额转入州选举账户，一组正副州长配对先记75万，新增转入款仅在未补齐前影响该队 | 条件演算，将§42B初选结余视为来自§42A账户、general指state；原文§43编号须另核。唯一合格队，余额另有合格候选人，记账不等于实际拨款
theorem firstCredit (fund rollover : Nat) :
    min 750000 (halfShare fund 0) ≠ min 750000 (halfShare fund rollover) ↔
    fund<1500000 ∧ rollover>0 := by unfold halfShare;omega
--@ 18827 | 两支合格州长副州长竞选搭档各按一个账户，若把四名搭档拆开逐人记满额，将额外挤占其他候选人空间 | 州选举账户可用额不低于两队满额，另有一人合格，演示假想错码，非实务发现
theorem campaignTeams (available : Nat) (enough : available≥1500000) :
    available-2*750000-(available-4*750000)=min 1500000 (available-1500000) := by omega
--@ 18828 18829 | 初选四个付款节点、州选举两个均需认证，候选人为州审计长时事后账目另由会计长审 | 按各自选前第几周二的批次编号，非限定必须当天付款；不取消州审计长对全基金年度审查及次年4月1日前报告责任
theorem auditCandidate (node : Nat) (auditor certified : Bool) :
    ((node=8 ∨ node=6 ∨ node=4 ∨ node=2) ∧ certified ∧ auditor ∧ ¬(node=4 ∨ node=2)) ↔
    certified ∧ auditor ∧ (node=8 ∨ node=6) := by grind
--@ 18838 | 十四县十九席且每县一到三席，恰有0、1或2个三席县，二席县数由之唯一决定 | 满编、每人仅归一县、均为合格非民选私人成员，仅比较县籍计数
theorem residenceVector (one two three : Nat) (counties : one+two+three=14) :
    (one+2*two+3*three=19) ↔
    (three≤2 ∧ two=5-2*three ∧ one=9+three) := by omega
def room (remaining target : Nat) : Prop :=
  ∃ extra : Nat, extra≤2*remaining ∧ remaining+extra=target
--@ 18838 | 任选两县各取一至三席均能补足十九席，但三个县同时三席则不能 | room仅核余县共享附加席位容量，下一定理把每县额外至多二席实现为三种县数。计数不保证有候选人
theorem pairScope (a b : Nat) (ha : 1≤a ∧ a≤3) (hb : 1≤b ∧ b≤3) :
    room 12 (19-a-b) ∧ ¬room 11 (19-3-3-3) := by
  constructor
  · exact ⟨7-a-b, by omega, by omega⟩
  · rintro ⟨e,_,h⟩;omega
--@ 18838 | 余县容量条件可由二、三席县分解实现 | 只算任意剩余数量的县及总席，偶奇分解分配余席
theorem realizeRoom (count seats : Nat) :
    room count seats ↔
    ∃ singles doubles triples : Nat, singles+doubles+triples=count ∧ singles+2*doubles+3*triples=seats := by
  constructor
  · rintro ⟨e,h,k⟩
    exact ⟨count-e/2-e%2,e%2,e/2,by omega,by omega⟩
  · rintro ⟨s,d,t,h,k⟩
    exact ⟨d+2*t,by omega,by omega⟩
--@ 18838 18845 | 州文化委员会届中补缺补余期，地方或区域委员会替补重开三年 | 非连续第三届，交接不延迟，以整月估算。余任不足36个月，差额为原任已过月数
theorem vacancyArt (elapsed : Nat) (h : elapsed≤36) :
    (36-(36-elapsed)=elapsed) ∧ (36-elapsed=36 ↔ elapsed=0) := by omega
--@ 18839 18840 18841 | 推广艺术可接受私人捐赠与签约，但联邦专项由财长保管而委员会独立支出，项目需另符合联邦目标及获批准 | 仅§5(h)联邦款与促进委员会明确任务的项目，不推及所有艺术资金可免拨款，签约不等于支出
theorem federalArts (promotes approved objective : Bool) :
    (promotes ∧ ¬(promotes ∧ approved ∧ objective)) ↔
    promotes ∧ (¬approved ∨ ¬objective) := by grind
--@ 18844 18842 | 半年净额先保留150万，超额转地方援助；艺术分配池另含以前净留与其他合法来源未分配额，不把超额再加入 | 净额已扣奖与两类经拨款认证成本，假定净额够。分开§57(b)与§56已核付艺术款
theorem artsPool (newNet earlier other : Nat) (enough : 1500000≤newNet) :
    (newNet-1500000)+(1500000+earlier+other)=newNet+earlier+other ∧
    (1500000+earlier+other=newNet+earlier+other ↔ newNet=1500000) := by omega
def artsCert (members : Nat) (repaired plan necessary : Bool) :=
  decide (5≤members ∧ members≤22) || (necessary && (repaired || plan))
--@ 18840 18842 18845 | 地方委员会组成不足或超限，通知后改正或提交满意计划且认定必要或可取，方能走组成瑕疵的裁量核付 | 原人数为通知时状态，其余指南达标且已建立。仅看地方委员会，未获核付资金不推定没收
theorem artsRemedy (members : Nat) (repair plan : Bool) :
    (artsCert members repair plan true ∧ ¬artsCert members repair plan false) ↔
      (members<5 ∨ members>22) ∧ (repair ∨ plan) := by
  simp [artsCert];grind
--@ 18845 | 地方及区域艺术行政开支含成员费用，单列均不超5%仍可合计超 | 仅计州艺术彩票实收款，费用真实必要，整数单位，恰二类行政费用
theorem artAdmin (fund office claims : Nat) (h : 20*office≤fund) (k : 20*claims≤fund) :
    20*(office+claims)>fund ↔
    0<claims ∧ 0<office ∧ fund/20-office<claims := by omega
--@ 18846 | 请求发展文化区触发委员会协助，行政部门等发掘支持项目并确保可及的职责不依个别申请 | 限明示义务。文保准则另须咨询历史委员会，不断言所有地理区域可指定
theorem districtDuty (wishes assisted identified accessible : Bool) :
    ((wishes → assisted) ∧ ¬(identified ∧ accessible)) ↔
      (¬wishes ∨ assisted) ∧ (¬identified ∨ ¬accessible) := by grind
--@ 18847 18848 | 合格复照附加费每再一次递增50，入脊髓专户不再计入脑伤专户。脑伤§24非住宿与§20两用途分开 | 已因符合窗口次数的违法暂停且本次申请复照，prior仅本条既往复照；不从次数自动推定停驾
theorem injuryTrust (prior brain20 brain24 : Nat) :
    let spinal := 50*(prior+1)
    (brain20+brain24+spinal)-(brain20+brain24)=spinal ∧
    (brain20+brain24=brain20 ↔ brain24=0) ∧ spinal-50=50*prior := by dsimp;omega



def baseGrowth (cpi sales : Nat) :=
  if cpi=0 ∨ sales=0 then 0 else
    if cpi<3000 ∧ sales<cpi then sales else min cpi 3000
--@ 18801 | MBTA基数增长实际分支与三项取小公式恰在通胀至少3%且销售税增幅正但不足3%时不同 | FY2015之后，百分之一千分之一为单位，非正率均预先归零；通胀按增长因子，净除餐食，未做美元舍入
theorem cpiBreak (cpi sales : Nat) :
    baseGrowth cpi sales ≠ min (min cpi sales) 3000 ↔
    3000≤cpi ∧ 0<sales ∧ sales<3000 := by
  unfold baseGrowth; split
  · omega
  · split <;> omega
--@ 18801 | 销售税增幅固定为0.760%时，通胀2.999%到3.000%跨界，基数增幅从0.760%跃至3% | 假想边界值，正增幅，严格小于按条文读取，非两财年的观测
theorem breakWitness : baseGrowth 2999 760 = 760 ∧ baseGrowth 3000 760 = 3000 := by decide
def nextFloor (prior rate : Nat) := (prior * (100000+rate)+50000)/100000
--@ 18801 | FY27会计长例按3.125%通胀、0.760%销售税增长复算保底1270109499，三取小少27621799 | FY26认证基数1233116018，以最近美元复现；错误公式仅作反事实，差值不是实际少付
theorem certifiedFY27 :
    let rule := nextFloor 1233116018 (baseGrowth 3125 760)
    let wrong := nextFloor 1233116018 (min (min 3125 760) 3000)
    rule=1270109499 ∧ wrong=1242487700 ∧ rule-wrong=27621799 := by decide
def trustCredit (sales floor assessments : Nat) := max sales floor + assessments
--@ 18801 | 错误低保底完全不改年度入账当且仅当专项收入至少等于正确保底；否则传导差额受两道差额约束 | 以§35T(a)年度两类入账为对象，§9分摊相同，不预测实际提款、预拨或调整次序
theorem maskGap (sales lo hi assessments : Nat) (h : lo<hi) :
    (trustCredit sales hi assessments = trustCredit sales lo assessments ↔ hi≤sales) ∧
    trustCredit sales hi assessments - trustCredit sales lo assessments = min (hi-lo) (hi-sales) := by
  unfold trustCredit; omega
--@ 18801 18746 | 学校建设和交通两项指定销售税均排餐食。共享其余同额税源时，交通项多1.6亿仍可能被基数抬高 | FY2015起，假设无学校特殊收入排除项、减免、利息罚金及口径差异，传入1%已计完的共同金额，分摊另列
theorem salesPools (shared floor : Nat) :
    max (shared+160000000) floor - shared = max 160000000 (floor-shared) := by omega
--@ 18747 18812 18790 18777 | 同类实际收取的停车费各一笔，四地附加额分别1、2、3及长者2或非长者4；长者差只改一项 | 限Douglas、Horseneck、Salisbury、Nantasket明确列举停车项目，每地n次同一年龄组，排除免收费
theorem parkSurcharges (n : Nat) :
    let sum := fun (senior : Bool) => n+2*n+3*n+(if senior then 2*n else 4*n)
    sum false-sum true=2*n ∧ (sum true=8*n ∧ sum false=10*n) := by dsimp; omega
--@ 18760 18791 18790 | 非本州露营两地各加5，Salisbury每笔加3且无该文字限制；迁入本州后总附加恰少两地合额 | 固定三处分别x、y、z张实际收取的露营费用，不将露营人头等同收费笔数
theorem camping (x y z : Nat) :
    5*x+5*y+3*z-3*z=5*(x+y) ∧
    (5*x+5*y+3*z=3*z ↔ x=0 ∧ y=0) := by omega
--@ 18794 | Revere新停车站收入及违停收入各至少半数入专款，合并达标仍可能违法 | 仅2021年元旦起安装，两个来源各2k，第二项恰多转一，第一项少转一。只看两条下限
theorem beachHalf (k : Nat) (p : k≥1) :
    (k-1)+(k+1)=2*k ∧ k+1≤2*k ∧ ¬(2*k≤2*(k-1)) := by omega
--@ 18816 21923 21935 | Scusset和水坝安全信托不得年内任何时点透支，危险物响应基金则列年终测算并允许预计收入 | 单笔支出后才有确定到账，年内无其余收支，固定用途拨款及数额合格且无另行限制；不说年终条件足以授权
theorem chronology (before incoming cost : Nat) :
    (cost≤before+incoming ∧ ¬cost≤before) ↔
    0<cost-before ∧ cost-before≤incoming := by omega
--@ 21923 21935 | 同为25万，危险物基金按年末未支余额回转，水坝安全按入账额超限回转，不能都套年末公式 | 条件化固定同额计入基数，仅比较两个回转函数，危险物以期初与本年合计可用额，水坝以本年贷记额；不认定前者可以年收超限
theorem reversion (pool spent : Nat) :
    (pool-250000)-(pool-spent-250000)=min spent (pool-250000) := by omega
--@ 21905 18815 | 运动委员会免再拨款支出和年末余额各50万；辩护薪酬基金则对年收及支出各1200万设限 | 对比单年从零起算，同看一个收支差。运动项实际支出合限且未超到账，辩护项只看收入口径
theorem twoCeilings (receipts outlay : Nat) (p : outlay≤500000) (q : outlay≤receipts) :
    (receipts-outlay≤500000 → receipts≤12000000) ∧
    (500000<receipts-outlay ∧ receipts≤12000000 ↔
      outlay+500000<receipts ∧ receipts≤12000000) := by omega
--@ 18815 | 每笔15美元刑事轻罪私人申请费，80万份刚好达到全年1200万界 | 非执法官或检察官，实际全额收取，无赠款或其他收入，无支出；不推申请必获受理
theorem indigentFees (applications : Nat) :
    15*applications-12000000 = 15*(applications-800000) := by omega
--@ 18748 18755 | 军属救济管理费固定年额上限与器官登记管理费按持有资金3%的上限在250万相遇 | 两基金分别合法履职，持有额全年稳定，比较上限非共用科目。精确比例，费用单位美元
theorem adminCaps (held : Nat) :
    (100*75000<3*held ↔ 2500000<held) ∧ (100*75000=3*held ↔ held=2500000) := by omega
--@ 18774 | 港务培训一般行政费25%上限按总支出或按行政支出作分母结果何时相反 | 条文关系从句有歧义；仅两类支出，排除另准必要雇员，暂不选解释
theorem harborBase (admin trainingCost : Nat) :
    (4*admin≤admin+trainingCost ∧ ¬4*admin≤admin) ↔
    0<admin ∧ 3*admin≤trainingCost := by omega
--@ 18787 | 越野车列举罚没仅75%入项目，规费全入，专项活动年度下限25%用实际入账作分母 | 全部罚没4k、§22规费另计，无其余来源；法定项目直接支出与经授权补助同算
theorem vehicleGrant (fees k direct grant : Nat) :
    (fees+3*k≤4*(direct+grant) ∧ ¬fees+4*k≤4*(direct+grant)) ↔
    direct+grant≥(fees+3*k+3)/4 ∧ 4*(direct+grant)<fees+4*k := by omega
--@ 18798 | 校长基金利息与360万取大为总上限，两项最多42%及15%，故至少43%须落在两项外 | 两用途不重合，百分比基于实际支出，非收入。假设资金足够
theorem outsideShare (interest total a b : Nat)
    (h : total≤max interest 3600000) (ha : 100*a≤42*total) (hb : 100*b≤15*total) :
    43*total≤100*(total-a-b) ∧ (3600000<total → total≤interest) := by omega
--@ 18806 18811 18779 | 职业许可、卫生与医疗董事会的费用增收不能无差别五五分，2013年7月起职业全入、2002元旦后医师许可增额全入 | 固定三项分属不同主管，卫生限§35X(b)而非(c)，排除医学注册委员会。均在2013年7月后，各项按增加收入非全部费
theorem boardReceipts (occupation health medicine : Nat) :
    2*occupation+health+2*medicine-(occupation+health+medicine) = occupation+medicine := by omega
--@ 18780 18779 | 2025年8月5日起新发和续发完整医照每件另收至少50进入同侪支持，与普通许可涨价进入医委会基金分开 | 仅§112第2条医师，假设不把独立附加再算作普通涨价，单位统一，排除其余许可
theorem peerSupport (issued renew price rise : Nat) (minimum : 50≤price) :
    rise+price*(issued+renew)≥rise+50*issued+50*renew := by
  have h := Nat.mul_le_mul_right (issued+renew) minimum
  rw [Nat.mul_add] at h
  omega
--@ 18757 | 同一35EEE编号下两个基金，能源初始转入50万不得与市警培训的年1000万附加费上限合算 | 2018年第154号§11与第69号§14，固定初始年度作账例，不推实际流入
theorem sameNumber (surcharge : Nat) :
    500000+min surcharge 10000000 - min (500000+surcharge) 10000000 =
    min 500000 (surcharge-9500000) := by omega
--@ 18763 | 两部2018法同标35GGG，儿童行为健康特定项以本财年存入为分母，气候基金雇员成本以本财年支出为分母 | 2018年第208号§7与第209号§3。比较相同成本数额，分别适用本基金法定用途，不称同一基金
theorem differentDenominator (deposits spent amount : Nat) :
    (20*amount≤deposits ∧ ¬20*amount≤spent) ↔ spent<20*amount ∧ 20*amount≤deposits := by omega
--@ 18759 21949 | 清洁能源与文化演出两项目的管理运营费皆按总资产，统一套15%将误放超7%的文化项目 | 同资产和同开支额作审核器差分，分账而非资金混用，文化项目四分之三与四分之一用途另核
theorem assetTest (assets admin ops : Nat) :
    (100*(admin+ops)≤15*assets ∧ ¬100*(admin+ops)≤7*assets) ↔
    7*assets/100<admin+ops ∧ admin+ops≤15*assets/100 := by omega
--@ 18807 | 社会创新按成效合同的完全信用担保总上限5000万，不按项目重置 | 限两笔为全部，独立评价和具体成效等要求齐备，固定实际受担保支付，非合同名义总额
theorem pledgedSum (first second : Nat) (h : first≤50000000) :
    (second≤50000000 ∧ 50000000<first+second) ↔
    50000000-first<second ∧ second≤50000000 := by omega
--@ 18814 | 乔治浅滩指定未监测水域捕捞软体贝按船35000，同船多人不能按捕捞者重复 | 只测有且仅有一船且多人同船，法定地域与毒素监测范围均满足
theorem sharedBoat (crew : Nat) (active : 0<crew) :
    35000*crew-35000=35000*(crew-1) ∧ (35000*crew=35000 ↔ crew=1) := by omega


--@ 21954 | 私人坝主可申请贷款而非补助；在合格公共海堤补助既定后，私人坝贷可补足各半支出 | 仅两笔组成全部支出，适格申请九月一日前含当天已到。排序评分另核，不断言必获
theorem seawall (dam wall : Nat) (loan : Bool) :
    (loan ∧ 2*dam=dam+wall ∧ 2*wall=dam+wall) ↔ loan ∧ dam=wall := by grind
--@ 21959 21965 | 州管登记与六县登记技术计划均在首次转委后30日无最终行动进入拨付，县途另须咨询州务卿 | 固定六县内县管分支及州管对照，CIO标准和互操作等其余项相同，咨询时点在拟案，比较程序完备性
theorem registerPlan (elapsed : Nat) (cio secretary acted : Bool) :
    ((30≤elapsed ∧ cio ∧ ¬acted) ∧ ¬(30≤elapsed ∧ cio ∧ secretary ∧ ¬acted)) ↔
    elapsed≥30 ∧ cio ∧ ¬secretary ∧ ¬acted := by grind
--@ 21977 | 数学基金单个机构20%与第五项用途5%两限制相交而不能相加 | 固定本机构全部受款分一般与第五项，其他机构无第五项支出，基金足额，整数单位
theorem mathFund (fund regular special : Nat) (h : 5*regular≤fund) :
    (5*(regular+special)≤fund ∧ 20*special≤fund) ↔
    special≤min (fund/5-regular) (fund/20) := by omega
--@ 21979 | 种族灭绝教育支出向公校学区至少一半，新增非公项前的剩余空间等于原两类差 | 公校和学区不重计，所有其他合并，固定年度
theorem schoolFloor (schools others next : Nat) (h : others≤schools) :
    2*schools≥schools+others+next ↔ next≤schools-others := by omega
--@ 21973 | 低收入服务非营利机构太阳能补助须全量受益，五万额度合格仍可能被拒 | 仅核获益比例与每笔金额，指定场址合格且正产量，电量仅分本机构与外部
theorem solarBenefit (grant retained other : Nat) (h : 0<retained+other) :
    (grant≤50000 ∧ retained=retained+other) ↔
    grant≤50000 ∧ retained>0 ∧ other=0 := by omega
--@ 22009 | 最后手段教育补助中失业转岗与低收入任一路径可入，生活支出最多900 | 假设合格紧缺专业，其他资助用尽，无另设标准，按贫困线整数百分率，最高3000，误用AND且实际合格的分歧
theorem rewards (dislocated : Bool) (income grant living : Nat)
    (p : grant≤3000) (q : 10*living≤3*grant) :
    living≤900 ∧ (((dislocated ∨ income≤200) ∧ ¬(dislocated ∧ income≤200)) ↔
     dislocated ≠ decide (income≤200)) := by
  cases dislocated <;> simp <;> omega
--@ 22009 | 全日制不超三分之一不保证半时及以下至少三分之二，漏洞来自中间学时组 | 全额拨款都用于补助，三种学时互斥，文字未将中间组直接列为禁止对象，非实际发放
theorem middleGroup (full middle half : Nat) :
    let total := full+middle+half
    (3*full≤total ∧ ¬(2*total≤3*half)) ↔
    2*full≤middle+half ∧ half<2*(full+middle) ∧ middle>0 := by dsimp;omega
--@ 22019 | 产业实习匹配每生限五千，同生两笔拆分会多算 | 固定麻州学生公立高教、各有相应不超五千的产业支持，比较最大匹配非实得，年度宣传十万另计
theorem oneStudent (a b : Nat) (p : a≤5000) (q : b≤5000) :
    min a 5000 + min b 5000 - min (a+b) 5000 = a+b-5000 := by omega
--@ 22003 22029 | 职工培训普通补助二年25万门与竞争力补助三年50万门的差集 | 两个项目各自另满足实体资格，限后者已获至少三成共同投入的项目，仅测年限额与共同投入，不推项目可互换
theorem trainingGap (months grant matched : Nat) :
    ((months≤36 ∧ grant≤500000 ∧ 3*grant≤10*matched) ∧ ¬(months≤24 ∧ grant≤250000)) ↔
     months≤36 ∧ grant≤min 500000 (10*matched/3) ∧ (24<months ∨ 250000<grant) := by omega
--@ 21989 | 制造及服务技能基金三类合计不超年度持有额一成，遗漏评估费的假通过区间 | 固定至少两项法定用途；三类即管理、对受资人技术支持与项目评价
theorem programCost (held admin assistance evaluation : Nat) :
    (10*(admin+assistance)≤held ∧ 10*(admin+assistance+evaluation)>held) ↔
    admin+assistance≤held/10 ∧ held/10-(admin+assistance)<evaluation := by omega
--@ 22034 | 地区规划配比总额至少一成且实物不得超过匹配额一半，现金最低为资助额二十分之一 | 固定一地区，除实物就是现金，整数；允许自筹高于最低数
theorem matchingFunds (grant cash : Nat) :
    (∃ kind : Nat, 10*(cash+kind)≥grant ∧ 2*kind≤cash+kind) ↔ grant≤20*cash := by
  constructor
  · rintro ⟨k,h,p⟩; omega
  · intro h; exact ⟨cash,by omega,by omega⟩

end MA.LocalTax62.LocalTax
#print axioms MA.LocalTax62.LocalTax.woodlandBand
#print axioms MA.LocalTax62.LocalTax.developmentCase
#print axioms MA.LocalTax62.LocalTax.dualUse
#print axioms MA.LocalTax62.LocalTax.contiguous
#print axioms MA.LocalTax62.LocalTax.nonprofitAccess
#print axioms MA.LocalTax62.LocalTax.revaluationSwitch
#print axioms MA.LocalTax62.LocalTax.mirrorXor
#print axioms MA.LocalTax62.LocalTax.mirrorProjection
#print axioms MA.LocalTax62.LocalTax.orchard
#print axioms MA.LocalTax62.LocalTax.delay
#print axioms MA.LocalTax62.LocalTax.evasion
#print axioms MA.LocalTax62.LocalTax.recordTrigger
#print axioms MA.LocalTax62.LocalTax.omitted
#print axioms MA.LocalTax62.LocalTax.cropEvidence
#print axioms MA.LocalTax62.LocalTax.dividedForest
#print axioms MA.LocalTax62.LocalTax.forestDate
#print axioms MA.LocalTax62.LocalTax.switchClass
#print axioms MA.LocalTax62.LocalTax.ordinaryHome
#print axioms MA.LocalTax62.LocalTax.ratesAgree
#print axioms MA.LocalTax62.LocalTax.affidavit
#print axioms MA.LocalTax62.LocalTax.selectHigher
#print axioms MA.LocalTax62.LocalTax.extendedRollback
#print axioms MA.LocalTax62.LocalTax.separation
#print axioms MA.LocalTax62.LocalTax.frontage
#print axioms MA.LocalTax62.LocalTax.releaseDuty
#print axioms MA.LocalTax62.LocalTax.lodging
#print axioms MA.LocalTax62.LocalTax.appraisal
#print axioms MA.LocalTax62.LocalTax.certificates
#print axioms MA.LocalTax62.LocalTax.eqUses
#print axioms MA.LocalTax62.LocalTax.books
#print axioms MA.LocalTax62.LocalTax.wheel
#print axioms MA.LocalTax62.LocalTax.treble
#print axioms MA.LocalTax62.LocalTax.warehouse
#print axioms MA.LocalTax62.LocalTax.firstPossession
#print axioms MA.LocalTax62.LocalTax.pledgeDate
#print axioms MA.LocalTax62.LocalTax.coheirs
#print axioms MA.LocalTax62.LocalTax.searchLien
#print axioms MA.LocalTax62.LocalTax.leaseOnly
#print axioms MA.LocalTax62.LocalTax.creditedPILOT
#print axioms MA.LocalTax62.LocalTax.twoDirections
#print axioms MA.LocalTax62.LocalTax.blindness
#print axioms MA.LocalTax62.LocalTax.allocationBlind
#print axioms MA.LocalTax62.LocalTax.stacking
#print axioms MA.LocalTax62.LocalTax.competition
#print axioms MA.LocalTax62.LocalTax.dualQuarter
#print axioms MA.LocalTax62.LocalTax.farmFloor
#print axioms MA.LocalTax62.LocalTax.lateFloor
#print axioms MA.LocalTax62.LocalTax.pipeline
#print axioms MA.LocalTax62.LocalTax.phone
#print axioms MA.LocalTax62.LocalTax.domain
#print axioms MA.LocalTax62.LocalTax.childcare
#print axioms MA.LocalTax62.LocalTax.power
#print axioms MA.LocalTax62.LocalTax.crossDebt
#print axioms MA.LocalTax62.LocalTax.monthlyQuarterly
#print axioms MA.LocalTax62.LocalTax.highwayPool
#print axioms MA.LocalTax62.LocalTax.aidHold
#print axioms MA.LocalTax62.LocalTax.roadEstimate
#print axioms MA.LocalTax62.LocalTax.nextEstimate
#print axioms MA.LocalTax62.LocalTax.freeCash
#print axioms MA.LocalTax62.LocalTax.reporting
#print axioms MA.LocalTax62.LocalTax.lapse
#print axioms MA.LocalTax62.LocalTax.improved
#print axioms MA.LocalTax62.LocalTax.smallBill
#print axioms MA.LocalTax62.LocalTax.lateMail
#print axioms MA.LocalTax62.LocalTax.address
#print axioms MA.LocalTax62.LocalTax.oath
#print axioms MA.LocalTax62.LocalTax.unsigned
#print axioms MA.LocalTax62.LocalTax.exemptReport
#print axioms MA.LocalTax62.LocalTax.maps
#print axioms MA.LocalTax62.LocalTax.districtList
#print axioms MA.LocalTax62.LocalTax.remediation
#print axioms MA.LocalTax62.LocalTax.waterEra
#print axioms MA.LocalTax62.LocalTax.waterReview
#print axioms MA.LocalTax62.LocalTax.watershed
#print axioms MA.LocalTax62.LocalTax.payHalf
#print axioms MA.LocalTax62.LocalTax.abated
#print axioms MA.LocalTax62.LocalTax.companyInfo
#print axioms MA.LocalTax62.LocalTax.integrity
#print axioms MA.LocalTax62.LocalTax.returnFines
#print axioms MA.LocalTax62.LocalTax.noSummary
#print axioms MA.LocalTax62.LocalTax.payment
#print axioms MA.LocalTax62.LocalTax.excess
#print axioms MA.LocalTax62.LocalTax.uncollectible
#print axioms MA.LocalTax62.LocalTax.oldPapers
#print axioms MA.LocalTax62.LocalTax.auditFloor
#print axioms MA.LocalTax62.LocalTax.assistance
#print axioms MA.LocalTax62.LocalTax.excessDemand
#print axioms MA.LocalTax62.LocalTax.cashBook
#print axioms MA.LocalTax62.LocalTax.successorBond
#print axioms MA.LocalTax62.LocalTax.specialCollector
#print axioms MA.LocalTax62.LocalTax.revolving
#print axioms MA.LocalTax62.LocalTax.collectionTimes
#print axioms MA.LocalTax62.LocalTax.acceleration
#print axioms MA.LocalTax62.LocalTax.misnomer
#print axioms MA.LocalTax62.LocalTax.absentTenant
#print axioms MA.LocalTax62.LocalTax.bankDate
#print axioms MA.LocalTax62.LocalTax.outsourcing
#print axioms MA.LocalTax62.LocalTax.proposals
#print axioms MA.LocalTax62.LocalTax.repurchase
#print axioms MA.LocalTax62.LocalTax.distinctBill
#print axioms MA.LocalTax62.LocalTax.sufficientBond
#print axioms MA.LocalTax62.LocalTax.afterRelease
#print axioms MA.LocalTax62.LocalTax.estateDefault
#print axioms MA.LocalTax62.LocalTax.continuedLien
#print axioms MA.LocalTax62.LocalTax.posted
#print axioms MA.LocalTax62.LocalTax.gifts
#print axioms MA.LocalTax62.LocalTax.namedOwner
#print axioms MA.LocalTax62.LocalTax.examination
#print axioms MA.LocalTax62.LocalTax.translated
#print axioms MA.LocalTax62.LocalTax.partialParcel
#print axioms MA.LocalTax62.LocalTax.utilityDemand
#print axioms MA.LocalTax62.LocalTax.owned
#print axioms MA.LocalTax62.LocalTax.saleNotice
#print axioms MA.LocalTax62.LocalTax.bothGrantees
#print axioms MA.LocalTax62.LocalTax.modestLand
#print axioms MA.LocalTax62.LocalTax.recordSale
#print axioms MA.LocalTax62.LocalTax.barred
#print axioms MA.LocalTax62.LocalTax.surplusSplit
#print axioms MA.LocalTax62.LocalTax.directed
#print axioms MA.LocalTax62.LocalTax.sheriff
#print axioms MA.LocalTax62.LocalTax.deputy
#print axioms MA.LocalTax62.LocalTax.suitFirst
#print axioms MA.LocalTax62.LocalTax.offset
#print axioms MA.LocalTax62.LocalTax.veteran
#print axioms MA.LocalTax62.LocalTax.singleCar
#print axioms MA.LocalTax62.LocalTax.sameMonth
#print axioms MA.LocalTax62.LocalTax.registered
#print axioms MA.LocalTax62.LocalTax.exciseRelief
#print axioms MA.LocalTax62.LocalTax.vesselList
#print axioms MA.LocalTax62.LocalTax.lostTestimony
#print axioms MA.LocalTax62.LocalTax.equalized
#print axioms MA.LocalTax62.LocalTax.stateLand
#print axioms MA.LocalTax62.LocalTax.PILOT
#print axioms MA.LocalTax62.LocalTax.november
#print axioms MA.LocalTax62.LocalTax.stumpage
#print axioms MA.LocalTax62.LocalTax.classLimit
#print axioms MA.LocalTax62.LocalTax.aprilList
#print axioms MA.LocalTax62.LocalTax.certification
#print axioms MA.LocalTax62.LocalTax.depositAverage
#print axioms MA.LocalTax62.LocalTax.comity
#print axioms MA.LocalTax62.LocalTax.training
#print axioms MA.LocalTax62.LocalTax.correction
#print axioms MA.LocalTax62.LocalTax.substantial
#print axioms MA.LocalTax62.LocalTax.unpaidAudit
#print axioms MA.LocalTax62.LocalTax.reimburseTime
#print axioms MA.LocalTax62.LocalTax.redevelopment
#print axioms MA.LocalTax62.LocalTax.partySplit
#print axioms MA.LocalTax62.LocalTax.travel
#print axioms MA.LocalTax62.LocalTax.reports
#print axioms MA.LocalTax62.LocalTax.recording
#print axioms MA.LocalTax62.LocalTax.oathPower
#print axioms MA.LocalTax62.LocalTax.laterValuation
#print axioms MA.LocalTax62.LocalTax.equalRate
#print axioms MA.LocalTax62.LocalTax.utilityOrder
#print axioms MA.LocalTax62.LocalTax.silence
#print axioms MA.LocalTax62.LocalTax.petitions
#print axioms MA.LocalTax62.LocalTax.transfer
#print axioms MA.LocalTax62.LocalTax.claims
#print axioms MA.LocalTax62.LocalTax.discovery
#print axioms MA.LocalTax62.LocalTax.substituteYear
#print axioms MA.LocalTax62.LocalTax.auditChange
#print axioms MA.LocalTax62.LocalTax.timelyOverdraft
#print axioms MA.LocalTax62.LocalTax.federalRoute
#print axioms MA.LocalTax62.LocalTax.twoFiles
#print axioms MA.LocalTax62.LocalTax.reportDate
#print axioms MA.LocalTax62.LocalTax.separateBudget
#print axioms MA.LocalTax62.LocalTax.expenseSlip
#print axioms MA.LocalTax62.LocalTax.deathPay
#print axioms MA.LocalTax62.LocalTax.twoConsents
#print axioms MA.LocalTax62.LocalTax.interestGate
#print axioms MA.LocalTax62.LocalTax.forfeiture
#print axioms MA.LocalTax62.LocalTax.lookback
#print axioms MA.LocalTax62.LocalTax.courtInterest
#print axioms MA.LocalTax62.LocalTax.staleClaim
#print axioms MA.LocalTax62.LocalTax.oneCustodian
#print axioms MA.LocalTax62.LocalTax.squareFeet
#print axioms MA.LocalTax62.LocalTax.hearingDate
#print axioms MA.LocalTax62.LocalTax.carryPolicy
#print axioms MA.LocalTax62.LocalTax.splitLevy
#print axioms MA.LocalTax62.LocalTax.reserve
#print axioms MA.LocalTax62.LocalTax.addReserve
#print axioms MA.LocalTax62.LocalTax.federalSalary
#print axioms MA.LocalTax62.LocalTax.contractTail
#print axioms MA.LocalTax62.LocalTax.roadGrant
#print axioms MA.LocalTax62.LocalTax.jailReturn
#print axioms MA.LocalTax62.LocalTax.emergencyPaper
#print axioms MA.LocalTax62.LocalTax.taxCapacity
#print axioms MA.LocalTax62.LocalTax.investment
#print axioms MA.LocalTax62.LocalTax.anticipation
#print axioms MA.LocalTax62.LocalTax.advertise
#print axioms MA.LocalTax62.LocalTax.refundLimit
#print axioms MA.LocalTax62.LocalTax.certifyFirst
#print axioms MA.LocalTax62.LocalTax.bearerProof
#print axioms MA.LocalTax62.LocalTax.paidNotice
#print axioms MA.LocalTax62.LocalTax.officerLeaves
#print axioms MA.LocalTax62.LocalTax.exchangeRight
#print axioms MA.LocalTax62.LocalTax.newBond
#print axioms MA.LocalTax62.LocalTax.ledgerFine
#print axioms MA.LocalTax62.LocalTax.countiesNotSeats
#print axioms MA.LocalTax62.LocalTax.rosterAppeal
#print axioms MA.LocalTax62.LocalTax.councilBoundary
#print axioms MA.LocalTax62.LocalTax.justCause
#print axioms MA.LocalTax62.LocalTax.appealLadder
#print axioms MA.LocalTax62.LocalTax.scopeRaise
#print axioms MA.LocalTax62.LocalTax.jointRecruitment
#print axioms MA.LocalTax62.LocalTax.stepApproval
#print axioms MA.LocalTax62.LocalTax.degreeRoute
#print axioms MA.LocalTax62.LocalTax.refundNotPay
#print axioms MA.LocalTax62.LocalTax.pooledBids
#print axioms MA.LocalTax62.LocalTax.deferralLift
#print axioms MA.LocalTax62.LocalTax.outsidePay
#print axioms MA.LocalTax62.LocalTax.bondSuit
#print axioms MA.LocalTax62.LocalTax.absenceOnly
#print axioms MA.LocalTax62.LocalTax.assistantBudget
#print axioms MA.LocalTax62.LocalTax.custody
#print axioms MA.LocalTax62.LocalTax.unclaimedWard
#print axioms MA.LocalTax62.LocalTax.specificGift
#print axioms MA.LocalTax62.LocalTax.agencyRequest
#print axioms MA.LocalTax62.LocalTax.bankPreference
#print axioms MA.LocalTax62.LocalTax.holdover
#print axioms MA.LocalTax62.LocalTax.appointiveTerm
#print axioms MA.LocalTax62.LocalTax.arrears
#print axioms MA.LocalTax62.LocalTax.horizons
#print axioms MA.LocalTax62.LocalTax.federalFunds
#print axioms MA.LocalTax62.LocalTax.honorableGate
#print axioms MA.LocalTax62.LocalTax.dischargeWitness
#print axioms MA.LocalTax62.LocalTax.laterDeployment
#print axioms MA.LocalTax62.LocalTax.medal
#print axioms MA.LocalTax62.LocalTax.oneEvent
#print axioms MA.LocalTax62.LocalTax.localObjection
#print axioms MA.LocalTax62.LocalTax.growthLoss
#print axioms MA.LocalTax62.LocalTax.auditOutside
#print axioms MA.LocalTax62.LocalTax.premises
#print axioms MA.LocalTax62.LocalTax.ticketBalance
#print axioms MA.LocalTax62.LocalTax.reschedule
#print axioms MA.LocalTax62.LocalTax.beanoReturn
#print axioms MA.LocalTax62.LocalTax.sweep
#print axioms MA.LocalTax62.LocalTax.twoPermits
#print axioms MA.LocalTax62.LocalTax.firstCredit
#print axioms MA.LocalTax62.LocalTax.campaignTeams
#print axioms MA.LocalTax62.LocalTax.auditCandidate
#print axioms MA.LocalTax62.LocalTax.residenceVector
#print axioms MA.LocalTax62.LocalTax.pairScope
#print axioms MA.LocalTax62.LocalTax.realizeRoom
#print axioms MA.LocalTax62.LocalTax.vacancyArt
#print axioms MA.LocalTax62.LocalTax.federalArts
#print axioms MA.LocalTax62.LocalTax.artsPool
#print axioms MA.LocalTax62.LocalTax.artsRemedy
#print axioms MA.LocalTax62.LocalTax.artAdmin
#print axioms MA.LocalTax62.LocalTax.districtDuty
#print axioms MA.LocalTax62.LocalTax.injuryTrust
#print axioms MA.LocalTax62.LocalTax.cpiBreak
#print axioms MA.LocalTax62.LocalTax.breakWitness
#print axioms MA.LocalTax62.LocalTax.certifiedFY27
#print axioms MA.LocalTax62.LocalTax.maskGap
#print axioms MA.LocalTax62.LocalTax.salesPools
#print axioms MA.LocalTax62.LocalTax.parkSurcharges
#print axioms MA.LocalTax62.LocalTax.camping
#print axioms MA.LocalTax62.LocalTax.beachHalf
#print axioms MA.LocalTax62.LocalTax.chronology
#print axioms MA.LocalTax62.LocalTax.reversion
#print axioms MA.LocalTax62.LocalTax.twoCeilings
#print axioms MA.LocalTax62.LocalTax.indigentFees
#print axioms MA.LocalTax62.LocalTax.adminCaps
#print axioms MA.LocalTax62.LocalTax.harborBase
#print axioms MA.LocalTax62.LocalTax.vehicleGrant
#print axioms MA.LocalTax62.LocalTax.outsideShare
#print axioms MA.LocalTax62.LocalTax.boardReceipts
#print axioms MA.LocalTax62.LocalTax.peerSupport
#print axioms MA.LocalTax62.LocalTax.sameNumber
#print axioms MA.LocalTax62.LocalTax.differentDenominator
#print axioms MA.LocalTax62.LocalTax.assetTest
#print axioms MA.LocalTax62.LocalTax.pledgedSum
#print axioms MA.LocalTax62.LocalTax.sharedBoat
#print axioms MA.LocalTax62.LocalTax.seawall
#print axioms MA.LocalTax62.LocalTax.registerPlan
#print axioms MA.LocalTax62.LocalTax.mathFund
#print axioms MA.LocalTax62.LocalTax.schoolFloor
#print axioms MA.LocalTax62.LocalTax.solarBenefit
#print axioms MA.LocalTax62.LocalTax.rewards
#print axioms MA.LocalTax62.LocalTax.middleGroup
#print axioms MA.LocalTax62.LocalTax.oneStudent
#print axioms MA.LocalTax62.LocalTax.trainingGap
#print axioms MA.LocalTax62.LocalTax.programCost
#print axioms MA.LocalTax62.LocalTax.matchingFunds

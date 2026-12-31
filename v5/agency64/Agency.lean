import Std
namespace MA.Agency64.Agency
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter11/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter14/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter16/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter20/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter24A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter24A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter24A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter24A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter26/Section8L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter27/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter27/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter27/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter27/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter27/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AAAAAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CCCCCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FFFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15WWWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section26C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section26D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section27B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section27C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section27D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter38/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter68A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter124/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter125/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter126/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section130B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section130C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section133A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section133D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section133D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section151N


-- Public proclamations, schools and the State House.

def studentDay (firstFriday otherFriday permission : Bool) :=
  firstFriday ∨ otherFriday ∧ permission

--@ 20869 20894 | 学生政府日另选周五须教育主管同意，国际教育周另选周须配合联邦认可周，互不替代 | 两项均改期且前者仍是周五，年度公告和建议依旧
theorem twoDepartures (education federal : Bool) :
    (studentDay false true education ∧ (False ∨ federal)) ↔ education ∧ federal := by
  simp [studentDay]

--@ 20869 | 学生两院按40与240人，备补分别不超过本院席位，计入备补最多560人，达到上限须两院都配满 | 仅校内选举学生议员及备补，不据现行真实州众院席位缩减学生名额，不含受邀行政岗位
theorem studentDelegation (sen house : Nat) (hs : sen ≤ 40) (hh : house ≤ 240) :
    40 + 240 + sen + house ≤ 560 ∧
    (40 + 240 + sen + house = 560 ↔ sen = 40 ∧ house = 240) := by omega

def safetyWeek (yes instructor named opening exclusive : Bool) (day : Nat) :=
  yes → (instructor ∨ named) ∧ opening ∧ day = 1 ∧ exclusive

--@ 20869 21046 | 校委会赞成后首个上课日必须集会，主管须属两路之一，赠款限项目使用，不能转给州机关收作学生政府日开支 | 公立学区K至12年级，其余活动已齐，有赠款，州机关不得收支，必要文书协助可另请求
theorem twoSchoolFunds (instructor named opening exclusive stateTakes : Bool) (d : Nat) :
    ¬ (safetyWeek true instructor named opening exclusive d ∧ ¬stateTakes) ↔
    (¬instructor ∧ ¬named) ∨ ¬opening ∨ d ≠ 1 ∨ ¬exclusive ∨ stateTakes := by
  unfold safetyWeek;grind

--@ 20871 21046 | 校委未通过可以不建交通周项目，但不影响州长对在州内列举机构注册的外国学生发出联合国日邀请 | 邀请与七年级至高中末年建议活动分列，注册限州内所列项目
theorem invitation (foreignStudent enrolled invited : Bool) :
    ¬ (safetyWeek false false false false false 0 ∧ (foreignStudent ∧ enrolled → invited)) ↔
      foreignStudent ∧ enrolled ∧ ¬invited := by unfold safetyWeek; grind

--@ 20877 20970 | 五月最后一个星期一同时触发阵亡将士纪念日及金星家庭纪念，五座明列桥梁当日均须金色照明 | 已知当月合法星期一，以后七日超出五月判断最后一次，五座仅为下限
theorem memorialLights (d lit : Nat) (may : 1 ≤ d ∧ d ≤ 31) (listed : lit ≤ 5) :
    (d+7 > 31 ∧ lit ≥ 5) ↔ d ≥ 25 ∧ d ≤ 31 ∧ lit = 5 := by omega

--@ 20956 | 同号两部新增法自各自生效日起并存，2025年2月4日两个法源均已生效但只有罗莎帕克斯日吻合当日 | 以八位日期编码，分别为2024年178章与371章，仅判断纪念日，不推公告必须当日发出
theorem twoActsSameNumber :
    20240808 ≤ 20250204 ∧ 20250108 ≤ 20250204 ∧
    20250204 % 10000 = 204 ∧ 20250204 % 10000 ≠ 522 := by decide

--@ 20981 20988 20990 21090 | 在四份传统月公告中选择突出三月或四月具体贡献时，对应咨询门分别为爱尔兰裔或亚美尼亚裔咨询 | 固定四项公告均发布，省略五月与十月可选具体事迹，不削减一般承认和建议，四月条未写年度
theorem recognition (mar apr may oct : Bool) (month : Nat) (h : month = 3 ∨ month = 4) :
    ((month = 3 → mar) ∧ (month = 4 → apr) ∧ (month = 5 → may) ∧ (month = 10 → oct)) ↔
      month = 3 ∧ mar ∨ month = 4 ∧ apr := by grind

--@ 21288 21294 21295 | 在州内操控法定设施且无事先许可时，本条许可禁令仍以联邦对同类活动要求许可为条件，申请意见与裁判证明另列 | 固定属定义内操作人，限许可条第一句及实际违法路径，申请与裁定均属裁量，不推断历史机关现权限
theorem licenseAndRelief (federal opinion showing : Bool) :
    (federal ∧ opinion ∧ ¬(opinion ∧ showing)) ↔
    federal ∧ opinion ∧ ¬showing := by grind

--@ 21290 21293 | 主席另召州外会议不能补足州内四次，未列机关经州长指定后还须按指定目的持续研究 | 州内外会议均由主席召集，研究责任与年报并立，未列机关不属七类明列机关
theorem annualReview (inside outside : Nat) (named studies report : Bool)
    (h : inside + outside ≥ 4) :
    (¬(4 ≤ inside ∧ (named → studies) ∧ report)) ↔
    (inside < 4 ∧ 0 < outside) ∨ (named ∧ ¬studies) ∨ ¬report := by grind

--@ 21764 21785 21787 | 三人名单中选出具财务与运营背景的全职主管后，可按需要聘清洁员，周薪制下无按比例加班酬时最多33小时 | 主管能力经验及选任主体已齐，工程背景非必需，超时只测支付门，不核薪级
theorem cleanerWeek (shortlist hours : Nat) (full needed extra : Bool) :
    (shortlist = 3 ∧ full ∧ needed ∧ (hours > 33 → extra) ∧ ¬extra) ↔
    shortlist = 3 ∧ full ∧ needed ∧ hours ≤ 33 ∧ ¬extra := by grind

--@ 21765 21772 21773 | 联合委员会房间书面同意须两院，获准使用纪念室的关联团体不能据此推出列名退伍组织必获另设办公室 | 三项分开，前两项设已具备两院同意及行政专员批准，第三项依其空间判断，不适用第10条残句中GAR的转引
theorem separateRooms (house senate museum space furnished : Bool) :
    ((house ∧ senate) ∧ museum ∧ (space → furnished) ∧ ¬furnished) ↔
    house ∧ senate ∧ museum ∧ ¬space ∧ ¬furnished := by grind

--@ 21774 21776 21777 | 各组织成员以外的历史资料搜集者仍可看列举组织档案，公众可在合理时间看退伍纪念物清册，但带出军旗仍须议会明示许可 | 固定遵守适当规则的非成员，现存组织，区分查册与移出实物
theorem collectionAccess (history reasonable permission : Bool) :
    ((False ∨ history) ∧ reasonable ∧ ¬permission) ↔
      history ∧ reasonable ∧ ¬permission := by simp

--@ 21778 21780 21783 | 同为永久性纪念物，女性政府贡献艺术品的接收授权与历任州长肖像的取得授权均不替代议会安放批准 | 州长肖像另需参事会程序、安装前送艺术委员会审查并由其指导，分别测试两条路径
theorem permanentPortrait (women governor council reviewed directed legislature : Bool) :
    ((women ∧ legislature) ∨ (governor ∧ council ∧ reviewed ∧ directed ∧ legislature)) ↔
    legislature ∧ (women ∨ governor ∧ council ∧ reviewed ∧ directed) := by grind

--@ 21769 21782 21793 | 活动费经酌减以支票缴入专项基金后，基金内军史博物馆维护支出仍受一万美元年限，老议会楼另列七万五千元年度法定给付 | 足额基金且无留用，测试年内两笔及两项合计，未断言现实付款或可互相挪用
theorem twoMuseums (cost discount deposit first next : Nat) (h : discount ≤ cost) :
    (deposit = cost-discount ∧ first+next ≤ 10000) ↔
    deposit + discount = cost ∧ 75000 + first + next ≤ 85000 := by omega

--@ 21788 21789 21790 | 住户申报后主管指挥保护性修缮，休会期意外损坏免拨款与主管直接采购五千美元限额可分离 | 限主管本人和必要保全，超限只失去6A路径，不判断其他采购授权
theorem emergencyRepair (amount : Nat) (recess casualty requested : Bool) :
    (requested ∧ recess ∧ casualty ∧ ¬(requested ∧ amount ≤ 5000)) ↔
    requested ∧ recess ∧ casualty ∧ amount ≥ 5001 := by grind

--@ 21771 21792 | 议会楼听证室可进入、功能可用、安全及公众指定车位仍不允许以铁路授权覆盖周边开敞地 | 特定无障碍设施与禁建铁路并测，不把安保移归主管
theorem accessAndGrounds (access usable safe parking rail : Bool) :
    ¬(access ∧ usable ∧ safe ∧ parking ∧ ¬rail) ↔
      ¬access ∨ ¬usable ∨ ¬safe ∨ ¬parking ∨ rail := by grind


-- Secretary of the Commonwealth, public access, custody and elections.

--@ 21794 21807 21831 | 同时有四名副手时州务卿出缺由第一副手履行法定职责至继任合格，仍须季度宣誓报费，临时失能另论 | 固定第一副手在职，匹配代行期间到期的季度报告，不将工资及兼职限制一并移转
theorem vacantQuarter (deputy : Nat) (vacant qualified due filed : Bool) (h : 1 ≤ deputy ∧ deputy ≤ 4) :
    ((vacant ∧ ¬qualified ∧ deputy = 1) ∧ due ∧ ¬filed) ↔
    vacant ∧ ¬qualified ∧ deputy < 2 ∧ due ∧ ¬filed := by grind

--@ 21796 21807 21829 | 因110A执法增聘所需助手且薪金合计未超年拨款，变动生效仍须修报给两院筹款委员会 | 固定年度首个二月星期三前已有初报，限正式部门雇员
theorem enforcementHire (salary newPay budget : Nat) (need amended : Bool) :
    (need ∧ salary+newPay ≤ budget ∧ ¬amended) ↔
    need ∧ salary ≤ budget ∧ newPay ≤ budget-salary ∧ ¬amended := by grind

--@ 21797 21798 21806 | 原州有缅因土地转让登记由州务卿保管，认证加大印副本有原件证据效力，不能据此套用两年后销毁公司文书原件的授权 | 对照法定应留公司档案，假设均有价值，已过完整两年以整年大于二示例，不定两周年当天
theorem sealAndOriginal (years : Nat) (cert stamped durable : Bool) :
    ((cert ∧ stamped) ∧ ¬(False ∧ durable ∧ years > 2) ∧ (True ∧ durable ∧ years > 2)) ↔
    cert ∧ stamped ∧ durable ∧ years ≥ 3 := by grind

--@ 21799 21806 | 州有铜版不落64章4条例外且处分符合州利益时可处分，另行出售的无价值纸本文书之收入须上缴 | 固定主管已判断无价值，不把对版材的处分标准直接套到文书
theorem disposal (exceptional best : Bool) (sale remitted : Nat) :
    (¬exceptional ∧ best ∧ ¬(remitted = sale)) ↔
    best ∧ ¬exceptional ∧ (remitted < sale ∨ sale < remitted) := by grind

def validation (notary justice renamed unregistered expired applied : Bool) (fee : Nat) :=
  ((notary ∧ renamed ∧ unregistered) ∨ ((notary ∨ justice) ∧ expired)) ∧ applied ∧ fee = 5

--@ 21802 21803 | 一月名单中指定治安法官在委任到期后继续行为，名单载明期限不等于自动补正，须本人申请付五美元方可发证 | 非公证人，c.207 §39 指定，期限以名单为准，未撤指定，签发属裁量，婚姻或裁判改名分支不适用
theorem justiceCertificate (act expiry fee : Nat) (listed application : Bool) :
    (listed ∧ validation false true true true (decide (expiry < act)) application fee) ↔
    listed ∧ expiry < act ∧ application ∧ fee = 5 := by simp [validation]

--@ 21804 21829 21835 21844 | 公共记录主管依法任命，66章必要差旅文书合计年度不超三千，人员专报不免除上一财年工作年报 | 固定胜任在任、本年无其他该项支出，专报与工作报告分别测试
theorem recordsOfficer (travel clerical : Nat) (appointed personnel annual : Bool) :
    (appointed ∧ travel + clerical ≤ 3000 ∧ personnel ∧ ¬(personnel ∧ annual)) ↔
      appointed ∧ travel ≤ 3000 ∧ clerical ≤ 3000-travel ∧ personnel ∧ ¬annual := by grind

--@ 21809 | 中央登记簿一般公告及相应报送门须估价严格超额且非保全人身财产健康安全所需的紧急采购 | 公共部门合约机会，未适用其他法律独立公告命令，秘书所定金额参数化
theorem registerException (value threshold : Nat) (emergency : Bool) :
    ¬(threshold < value ∧ ¬emergency) ↔ value ≤ threshold ∨ emergency := by grind

--@ 21810 21828 21830 | 公司向选民登记教育或档案馆项目的实物捐赠均可接收，另以保存计划受赠基金开支仍需项目核准及两院筹款委预准 | 第2A项固定合法受赠及合规用途，第2C项不推保存计划拨款已批，三款绝不混账
theorem archivePrograms (voter museum project senate house : Bool) :
    ((voter ∨ museum) ∧ project ∧ ¬(project ∧ senate ∧ house)) ↔
    (voter ∨ museum) ∧ project ∧ (¬senate ∨ ¬house) := by grind

--@ 21811 21812 21813 | 州际合作委员会派员至多三人，每一新顾问组至少含一委员，费用凭证的明确书面充分授权需主席或副主席加另四人 | 五人签署仅取明示充分途径，不要求参会人签署，委员会核准的组员由主席任命
theorem delegatesOnly (trip peers insiders : Nat) (chair : Bool) (h : peers+1 ≤ trip) :
    (trip ≤ 3 ∧ 1 ≤ insiders) →
    ¬(chair ∧ 4 ≤ peers) ∧ insiders ≠ 0 := by grind

--@ 21811 21814 | 议员委员四年任期中提前离任，替补承接未满任期，年度十二月报告不以换届重置 | 从任期首月起算48个月，离任时已履职月数，限无其他任期变化
theorem commissionCalendar (elapsed : Nat) (h : elapsed < 48) (month : Nat) (filed : Bool) :
    elapsed + (48-elapsed) = 48 ∧
    (¬(month = 12 → filed) ↔ month = 12 ∧ ¬filed ∧ 0 < 48-elapsed) := by grind

def districtPay (days : Nat) (other : Bool) := if other then 0 else min (25*days) 2500

--@ 21849 | 选区审查委员每日或不足一日计25美元，另任全职有薪州职者无此报酬，否则从第100个服务日起全年封顶 | 以有实际服务的不同日计，必要开支另付
theorem districtCap (days : Nat) (paidOffice : Bool) :
    (districtPay days paidOffice = 2500 ↔ ¬paidOffice ∧ days ≥ 100) ∧
    (districtPay days paidOffice = 0 ↔ paidOffice ∨ days = 0) := by
  cases paidOffice <;> simp [districtPay] <;> omega

--@ 21836 21837 21838 | 常会闭会年度汇编和小册子即便合计不超三万仍可能分项超限，会议期间累计变更表另须印 | 固定印足总上限，两分项分别至多一万和二万，表随会期更新
theorem separateEditions (vol pamphlet : Nat) (h : vol+pamphlet = 30000) (updated : Bool) :
    (vol ≤ 10000 ∧ pamphlet ≤ 20000 ∧ updated) ↔
      vol = 10000 ∧ pamphlet = 20000 ∧ updated := by grind

--@ 21839 21840 21841 21842 | 新镇取得全套判例等须先证明适当保管且不得公费重领同书，镇图书馆年度退伍组织合订本与申请的公共报告分开 | 固定单份合订本与不同的一份报告、无先前供应，无保管问题，既领变量仅指判例全套
theorem libraryBundle (certificate prior request : Bool) :
    (1 + (if request then 1 else 0) + (if certificate ∧ ¬prior then 1 else 0) = (3 : Nat)) ↔
    request ∧ certificate ∧ ¬prior := by split <;> split <;> grind

--@ 21843 | 议员分配副本年末后满三个月仍未处置才回归公有再分配，发行后第三个月可能太早 | 以完整月计，发行月份1至12，发行月末至年末还余12减发行月
theorem reversion (issue elapsed : Nat) (h : 1 ≤ issue ∧ issue ≤ 12) :
    (12-issue+3 ≤ elapsed) ↔ 15 ≤ issue+elapsed := by omega

def techPortion (date count : Nat) := if date < 20300701 then 5*count else 0
def generalPortion (date count : Nat) := if date ≥ 20300701 then 5*count else 0

--@ 21833 | 州务卿控制的登记处每笔五美元附费在2030年7月1日改归普通基金，合计保持不变且两基金不同时增收 | 合法日期不早于2003年3月15日，6月30日按相邻整日连续读法，无例外，未计其他费
theorem fundMigration (date count : Nat) :
    techPortion date count + generalPortion date count = 5 * count ∧
    (techPortion date count = 0 ∨ generalPortion date count = 0) ∧
    (0 < count → (generalPortion date count > 0 ↔ date ≥ 20300701)) := by
  unfold techPortion generalPortion; split <;> split <;> omega

def eeoCycle (year kind : Nat) :=
  kind = 1 ∨ ((kind = 3 ∨ kind = 5) ∧ year % 2 = 1) ∨ (kind = 4 ∧ year % 2 = 0)

--@ 21834 | 州务卿最迟4月1日转报覆盖雇主已交数据，2026与2027两年交集仅1类，并集为1、3、4、5类 | c.149 §105E定义作前提，不推雇主申报责任延续时间，工资数据不列公共记录
theorem eeoTransition (kind : Nat) :
    ((eeoCycle 2026 kind ∧ eeoCycle 2027 kind) ↔ kind = 1) ∧
    ((eeoCycle 2026 kind ∨ eeoCycle 2027 kind) ↔
      kind = 1 ∨ kind = 3 ∨ kind = 4 ∨ kind = 5) := by unfold eeoCycle;omega


-- Historic resources and unmarked burials.

--@ 21816 21822 21823 | 历史委员会项目可同时有两类资金，州务卿受赠现金须立即交财政主管信托管理，联邦专款由其保管，委员会核准合目的项目可免专拨支出 | 另区分委员会本身为计划接受捐赠的授权，旧联邦法条编号照录，不推当期拨款存在
theorem heritageFunds (gift transmitted federal approved applies : Bool) :
    ((gift → transmitted) ∧ (federal ∧ approved ∧ applies) ∧ ¬transmitted) ↔
    ¬gift ∧ federal ∧ approved ∧ applies ∧ ¬transmitted := by grind

def registerPlace (national district ordinance easement certified byRule : Bool) :=
  national ∨ district ∨ ordinance ∨ easement ∨ certified ∨ byRule

--@ 21819 21820 21821 | 在无前四种独立列入事由时，已完成签发的地标认证仍待登记通知才生效，提名符合规则也须委员会实际选择列入 | 历史地标重大性及书面同意已具备，正式提名且被受理，未撤销
theorem recordedNotice (recorded eligible selected : Bool) :
    ¬ registerPlace false false false false recorded (decide (eligible ∧ selected)) ↔
    ¬recorded ∧ (¬eligible ∨ ¬selected) := by simp [registerPlace] <;> grind

--@ 21818 21819 21824 | 私人项目取得部分州资金或须州发项目许可均触发审查，已有国家名录资格的建筑遭不利影响，收通知后30日内认定与申请后第30日前入清册是不同门槛 | 固定财产已入州册，普通无关地点的执业许可排除，单一申请日期，限及时不利认定下立即磋商，迟认定后果未决
theorem twoThirtyDays (decision inventory : Nat) (money permit general : Bool) :
    ((money ∨ permit ∧ ¬general) ∧ decision ≤ 30 ∧ inventory < 30 ∧ 30 ≤ decision) ↔
      (money ∨ permit ∧ ¬general) ∧ decision = 30 ∧ inventory ≤ 29 := by grind

--@ 21817 21818 21824 | 150年且有认定意义的遗址与50年且有价值的标本门槛分开，进入州有地欲调查即可触发许可门，六十日答复不等于获准 | 物证性质及来源已齐，进入调查是定义分支，未获许可不把逾期视作许可
theorem siteAndSpecimen (age reply : Nat) (entry granted : Bool) :
    (¬(age ≥ 150) ∧ age ≥ 50 ∧ entry ∧ reply ≤ 60 ∧ ¬granted) ↔
      age ≥ 50 ∧ age ≤ 149 ∧ entry ∧ reply < 61 ∧ ¬granted := by grind

--@ 21825 | 百年家族占有亦可申请，核实后纪念牌可用已知建造年份替代百年字样，不准列公职者姓名 | 固定现占有人、已申请经认证，限年代与姓名项目，申请人负担全费
theorem homesteadPlaque (years : Nat) (known useYear century official : Bool) :
    (100 ≤ years ∧ (century ∨ known ∧ useYear) ∧ ¬official ∧ ¬century) ↔
      years > 99 ∧ known ∧ useYear ∧ ¬official ∧ ¬century := by grind

--@ 21817 21826 21847 | 一般公众付规定费用取得议会楼选定照片印本，不能据此要求公开考古清册；法定人口普查机关请求资料是另一受众 | 固定照片已制且底片归委员会，普查请求另指州务卿持有普通资料，不判定受保护资料是否应移交联邦
theorem differentAudiences (paid publicInventory census held requested : Bool) :
    (paid ∧ ¬publicInventory ∧ (census ∧ held → requested) ∧ ¬requested) ↔
    paid ∧ ¬publicInventory ∧ (¬census ∨ ¬held) ∧ ¬requested := by grind

--@ 21817 21824 24511 | 发现无标识遗骸先报法医，疑百年即须转报考古官，若属应停活动则评估完成仍不足以单独解除暂停 | 以确已依法通知和停工触发为独立前提，不擅将9章的38章6B、6C旧引等同于现6(b)、(c)，只测百年分支
theorem remainsHold (years : Nat) (notice evaluated agreed : Bool) :
    ((years ≥ 100 → notice) ∧ years ≥ 100 ∧ evaluated ∧ ¬(evaluated ∧ agreed)) ↔
    years > 99 ∧ notice ∧ evaluated ∧ ¬agreed := by grind

--@ 21817 24511 | 认定很可能为原住民遗骸即须通知印第安事务委员会，由其组织评价，确属墓地还须联合调查且不得向公众开放记录 | 固定法医已转报，测试可能性与评价结论两阶段
theorem burialPrivacy (likely confirmed told joint released : Bool) :
    ((likely → told) ∧ (confirmed → joint ∧ ¬released) ∧ likely ∧ released) ↔
    likely ∧ told ∧ ¬confirmed ∧ released := by grind

-- Chapter 38. Jurisdiction, independent review and release.

--@ 24495 24504 | 首席法医由州长从法定医事调查委员会至少三名候选人中任命并须在六个月内居住本州，另索候选不能以人数替代来源 | 执照与各项专科资格、任期五年固定，初送与增送为不重复且均来自同一法定委员会
theorem examinerSlate (initial added months : Nat) (proper : Bool) (h : initial < 3) :
    (proper ∧ initial+added ≥ 3 ∧ months ≤ 6) ↔
    proper ∧ 3-initial ≤ added ∧ added > 0 ∧ months < 7 := by grind

--@ 24505 24507 24508 | 未满十八岁任何死亡同时属于儿童死亡定义及立即报告范围，收到报告必须查问但是否正式接管仍取决于法定意见 | 已知死亡且无其他报告事由，接管只测暴力、非自然及需进一步调查的自然死分支
theorem childNotification (age : Nat) (violent unnatural investigate : Bool) :
    (age < 18 ∧ ¬(age < 18 ∧ (violent ∨ unnatural ∨ investigate))) ↔
    age ≤ 17 ∧ ¬violent ∧ ¬unnatural ∧ ¬investigate := by grind

--@ 24507 | 胎死的二十周或三百五十克为独立通知事由，二者误写为同时满足将恰漏两类 | 已符合111章202条定义，无其他通报事由，周数整周，非指实际系统错误
theorem alternativeThresholds (weeks grams : Nat) :
    ((weeks ≥ 20 ∨ grams ≥ 350) ∧ ¬(weeks ≥ 20 ∧ grams ≥ 350)) ↔
    weeks < 20 ∧ grams ≥ 350 ∨ weeks ≥ 20 ∧ grams < 350 := by omega

--@ 24507 24508 24509 24510 | 事故死亡通知无需四小时内，查问后涉及唯一驾驶乘员、无他人涉入且可得样本时，特定州警实验室送检义务仍有四小时门 | 固定事故可能致伤死亡，州警实验室服务可用，其他合适实验室仅测所需服务不可得的备用路径
theorem singleDriver (minutes : Nat) (alone other available obtainable : Bool) :
    ((minutes ≤ 4*60 ∧ alone ∧ ¬other ∧ obtainable) ∧ ¬(¬available) ∧ minutes ≥ 240) ↔
    minutes = 240 ∧ alone ∧ ¬other ∧ obtainable ∧ available := by grind

--@ 24509 | 独立分析超过六十日的含量证据排除与至少保存120日可以同时适用，第61至119日为严格内部重合区 | 阳性，近亲书面申请并付费，取样起算同一日序，60日起点系明示模型假定，未断言120日即可销毁
theorem retentionOverlap (day : Nat) :
    (60 < day ∧ day < 120) ↔ 61 ≤ day ∧ day ≤ 119 := by omega

--@ 24502 | 仅归因于II至VI任一列管物质摄入的确定死亡触发向联邦及州双报，不能只看分级 | 仅测16(a)，与急性医院儿童暴露月报分开
theorem dualReports (schedule : Nat) (sole federal state : Bool) :
    ¬((2 ≤ schedule ∧ schedule ≤ 6 ∧ sole) → federal ∧ state) ↔
    1 < schedule ∧ schedule < 7 ∧ sole ∧ (¬federal ∨ ¬state) := by grind

--@ 24498 24499 24500 | 调查中防腐须事先许可，调查后交还时保留完整器官须通知，火葬另须法定费额不少于75且无进一步查问必要 | 主管已定费额且收取，验看询问已作，器官仅为查明死因保留，不代入其他用途近亲同意例外
theorem releaseSequence (fee : Nat) (prior retained informed more : Bool) :
    ¬(prior ∧ (retained → informed) ∧ fee ≥ 75 ∧ ¬more) ↔
    ¬prior ∨ (retained ∧ ¬informed) ∨ fee ≤ 74 ∨ more := by grind

def spousePriority (charged cleared beforeRelease : Bool) := ¬charged ∨ cleared ∧ beforeRelease

--@ 24499 | 配偶被控致死犯罪后撤诉或无罪，在交还前恢复优先权，在交还后不恢复 | 次序中下一人适格，排除同刻和另有法院命令，控罪后24小时申请与裁定二个工作日另行
theorem releaseCutoff (clearTime release : Nat) (h : clearTime ≠ release) :
    (spousePriority true true (decide (clearTime < release)) ↔ clearTime < release) ∧
    (¬spousePriority true true (decide (clearTime < release)) ↔ release < clearTime) := by
  simp [spousePriority] <;> omega


--@ 24512 24513 24514 | 涉受监管公共交通的致死事故启动死因调查，另涉机动车则须同时通知车辆登记处，结案后三十日内还应送经审核书面批准的笔录及账单 | 检察官要求开庭，死因可能涉及他人行为，固定部门管辖，另测立即向适格检察官报告，不推一般公开
theorem dualNotices (day : Nat) (prosecutor dept registry written sent : Bool) :
    (prosecutor ∧ dept ∧ registry ∧ written ∧ sent ∧ day ≤ 30 ∧ 30 ≤ day) ↔
    prosecutor ∧ dept ∧ registry ∧ written ∧ sent ∧ day = 30 := by grind

--@ 24496 24497 | 死因调查报告指控犯罪且当事人在逃，检方请求即须发拘捕程序，可与笔录尚处初始封存并存 | 固定无不提交大陪审团证明，另取已确认起诉或不起诉结果的正式通知为解封触发，非公开查阅充分条件
theorem inquestProcess (named atLarge request result filed : Bool) :
    ((named ∧ atLarge ∧ request) ∧ ¬(result ∧ filed)) ↔
    named ∧ atLarge ∧ request ∧ (¬result ∨ ¬filed) := by grind

def inspectInquest (decline trueBill noBill renewed : Bool) :=
  (decline ∨ trueBill ∨ noBill) ∧ ¬renewed

--@ 24496 24513 | 报告完成时调查目标可查报告与一般公众仍不能查可并存，即使法定触发已到，法院依正当理由另封仍阻公众查阅 | 三个变量仅指已依法提交之证明或通知，按Globe案区分报告与笔录法源，排除其他独立限制
theorem inquestAccess (target cert indictment none renewed : Bool) :
    (target ∧ ¬inspectInquest cert indictment none renewed) ↔
    target ∧ ((¬cert ∧ ¬indictment ∧ ¬none) ∨ renewed) := by
  unfold inspectInquest;grind

-- Religious associations, governance and property.

--@ 26658 26669 26670 26691 26702 26709 | 延续的地域教区既有权利受本章限制，章程允许非居民加入也不能免除书面同意，书面退出后不负其后新约 | 固定合法旧组织与无其他资格障碍的非居民，已接受入会后向书记备案退出，不论既有产权与此前债务
theorem parishMembership (allowed written filed : Bool) (contract resignation : Nat) :
    ((allowed ∧ written) ∧ filed ∧ resignation < contract ∧ contract ≤ resignation+1) ↔
    allowed ∧ written ∧ filed ∧ contract = resignation+1 := by grind

--@ 26659 26660 26661 26662 26663 26672 | 评估员任期至多三年，既有委员会无理拒召时五人书请治安法官并依法提前七日送达可走替代途径，未入令状的事项仍不得决议 | 固定默认召集权、无另订通知方式，令状已签发且事项由五人书请，未断言未列入可使其他议题无效
theorem refusedMeeting (term applicants days : Nat) (refusal written included : Bool) :
    let alternate := term ≤ 3 ∧ refusal ∧ 5 ≤ applicants ∧ written ∧ 7 ≤ days
    (alternate ∧ ¬(alternate ∧ included)) ↔
    term < 4 ∧ refusal ∧ applicants > 4 ∧ written ∧ days > 6 ∧ ¬included := by grind

--@ 26664 26665 26710 26711 | 年会投票选出的征收员须宣誓，在场拒任立即重选，缺席经传唤七日未到宣誓再选 | 普通法人年会，非特别教派，宣誓可由获权书记或治安法官主持，缺席者持续未到
theorem oathReplacement (present accepts summoned : Bool) (days : Nat) :
    ¬((present ∧ ¬accepts) ∨ (¬present ∧ summoned ∧ days ≥ 7)) ↔
    (present → accepts) ∧ (¬present → ¬summoned ∨ days ≤ 6) := by grind

--@ 26666 26667 26677 26678 26679 | 即使特别设立法另有抵触，非年会讨论圣乐开支可循五人书请书记提前七日召集，获票不授权向成员征人头税 | 合法议程，必要费用，无其他召集路径，另有长椅评估规则，限最小门槛对
theorem musicAppropriation (signers notice : Nat) (written poll : Bool) :
    ((signers ≥ 5 ∧ written ∧ notice ≥ 7 ∧ ¬poll) ∧ (signers-1 < 5 ∧ notice-1 < 7)) ↔
    signers = 5 ∧ notice = 7 ∧ written ∧ ¬poll := by grind

def converted (size applicants lead : Nat) (certificate : Bool) :=
  size ≥ 10 ∧ applicants ≥ 5 ∧ lead ≥ 7 ∧ certificate
def newlyFormed (applicants lead : Nat) (certificate : Bool) :=
  applicants ≥ 10 ∧ lead ≥ 7 ∧ certificate

--@ 26671 26672 26673 | 同为十名以上、相同书面申请人数与通知及证书，原有非法人团体能满足而新组建途径不能满足恰在五至九名申请人 | 固定有权签令及其他组织步骤均齐，无男女比例，证书指主持人与书记即时签誓提交
theorem applicationGap (size applicants lead : Nat) (filed : Bool) (h : size ≥ 10) :
    (converted size applicants lead filed ∧ ¬newlyFormed applicants lead filed) ↔
    5 ≤ applicants ∧ applicants ≤ 9 ∧ lead ≥ 7 ∧ filed := by
  unfold converted newlyFormed;grind

--@ 26673 26674 26675 | 拟建礼拜堂者依新组建路线完成后，礼拜堂之外的财产受必要限额且年收入限于教区用途 | 依法定路径完成所有未列步骤，必要额度作为输入，不以建筑本身挤占该额度
theorem meetingHouseAssets (builders lead land cash need : Nat) (filed parish : Bool) :
    (newlyFormed builders lead filed ∧ land+cash ≤ need ∧ parish) ↔
    builders ≥ 10 ∧ lead ≥ 7 ∧ filed ∧ land ≤ need ∧ cash ≤ need-land ∧ parish := by
  unfold newlyFormed;grind

def auctionGate (arrears lead unpaid : Nat) := arrears ≥ 3 ∧ lead ≥ 21 ∧ unpaid > 0

--@ 26681 26682 26683 26689 | 长椅属动产，交征后满三个月尚欠税与拍卖提前三周告示分别判断，售后六个月内登记所附宣誓书可证张贴 | 欠款至拍卖时持续，税额与合理附费之上余额归前业主，不认迟登即无其他证明
theorem pewAuction (months days debt charge proceeds sworn : Nat) (h : proceeds ≥ debt+charge) :
    (auctionGate months days debt ∧ sworn ≤ 6) →
    days ≥ 3*7 ∧ 0 < debt ∧ proceeds - (debt + charge) + debt + charge = proceeds ∧ sworn < 7 := by
  unfold auctionGate;omega

def pewBalance (unfit : Bool) (value sold : Nat) := if unfit then 0 else value - sold

--@ 26668 26684 26685 | 为重建拆除长椅，经至少三名无利害关系人预估，新椅拍卖不足须三十日内补，原堂不适礼拜不生此项赔偿 | 拆除目的限共同适用的重建，零仅指本条差额，不排除其他请求权
theorem pewDeficiency (value sale appraisers days : Nat) (unfit : Bool) :
    (appraisers ≥ 3 ∧ pewBalance unfit value sale > 0 ∧ days > 30) ↔
    appraisers > 2 ∧ ¬unfit ∧ sale < value ∧ days ≥ 31 := by
  cases unfit <;> simp [pewBalance] <;> omega

--@ 26686 26687 26688 | 1845年3月25日以前取得的礼拜堂无全体椅主同意时，以到场投票三分之二决议启用评估，一年内椅主申请还触发三人估价回购 | 固定先约定并记录评估价，适当会议与有效投票，期限为周年内，不将仅全体同意而未投票推作回购
theorem oldPewElection (yes no : Nat) (owner inTime : Bool) :
    (3*yes ≥ 2*(yes+no) ∧ owner ∧ inTime) ↔
    yes ≥ 2*no ∧ owner ∧ inTime := by grind

--@ 26680 26690 26710 26711 | 保留教会纪律自治下，圣公会特例无长椅课征时可免另选征收员或评估员，但代履委员会职务的教职者仍须投票选出 | 限列举两类教会与合规章程，免选授权不意味着一有税就排除章程代行
theorem wardenBallot (assess collect delegate ballot : Bool) :
    ((¬assess ∧ ¬collect) ∧ ¬(delegate → ballot)) ↔
    ¬assess ∧ ¬collect ∧ delegate ∧ ¬ballot := by grind

--@ 26692 26693 26694 26695 26745 | 联合卫理公会受托人可以法人持产，但三人申请首次会议、秘书履职前宣誓、法定十日内交认证副本均不能替代土地转让的教区会议同意 | 限联合卫理公会，10日期限见本章26条，从组织会议起算，涉及教会土地，无其他授权
theorem conferenceConsent (persons filing : Nat) (oath copy consent : Bool) :
    ¬(persons ≥ 3 ∧ oath ∧ copy ∧ filing ≤ 10 ∧ consent) ↔
    persons < 3 ∨ ¬oath ∨ ¬copy ∨ filing > 10 ∨ ¬consent := by grind

--@ 26696 26697 26698 | 罗马天主教特定设立途径由三名职务者过半与两名平信徒签署双份并分别登记，平信徒一年任期，单堂非堂舍财产十万封顶 | 限正式教区职务者或继任者、符合资格教友，证书已依法确认，固定合规任期
theorem diocesanAssets (officers lay cash land : Nat) (state county : Bool) (h : officers ≤ 3) :
    (2*officers > 3 ∧ lay = 2 ∧ state ∧ county ∧ cash+land ≤ 100000) ↔
    (officers = 2 ∨ officers = 3) ∧ lay = 2 ∧ state ∧ county ∧
      land ≤ 100000 ∧ cash ≤ 100000-land := by grind

--@ 26699 26700 26701 26704 | 一般教会设立张贴至少十五天，至少一位成员签名，选常务委员会须三至二十四人，组织证明程序另付五元 | 固定居民成员投票与宣誓，未选择其他代行机关，五元限51条程序
theorem churchNotice (days signers seats fee : Nat) :
    (days ≥ 15 ∧ signers ≥ 1 ∧ seats ≥ 3 ∧ seats ≤ 24 ∧ fee = 5) ↔
    days > 14 ∧ signers ≠ 0 ∧ seats ≥ 3 ∧ seats - 3 ≤ 21 ∧ fee = 5 := by omega

def actionValid (associates sensitive ratified timelyWritten : Bool) (elapsed petitioners : Nat) :=
  ¬(associates ∧ sensitive) ∨ ratified ∨ (elapsed ≥ 60 ∧ ¬(timelyWritten ∧ petitioners ≥ 10))

--@ 26703 26705 26707 | 关联团体四分之三授权财产移入与教会另议处分时的有效性不同，联系会员参与后六十日内十名书请阻止沉默生效 | 两次会议分开，教会无另定召集法由常务委员会指示，联系会员限获准财务表决，本行动涉及处分，未获纯会员会议追认
theorem assetTransfer (yes no days signers : Nat) (committee written : Bool) :
    ((4*yes ≥ 3*(yes+no)) ∧ committee ∧ ¬actionValid true true false written days signers) ↔
    yes ≥ 3*no ∧ committee ∧ (days < 60 ∨ written ∧ signers ≥ 10) := by
  unfold actionValid;grind

--@ 26705 | 只看每人可否签名不能判定联系会员参与的降薪决议是否已过等待门，九人和十人两案在第60日分流 | 纯会员会议未追认，合法财务投票，假设各人都可及时书请，第60日为已满60日
theorem tenthSignature :
    actionValid true true false true 60 9 ∧ ¬actionValid true true false true 60 10 := by
  unfold actionValid;decide

--@ 26706 26713 26725 | 本州居民执事与共同受赠的牧师等就指定赠与视为法人，教会完成法定设立后可按原信托与用途移交 | 明确赠与执事及继任人与列举教职共同受赠，本例限章68持产，非普遍法人资格
theorem trustContinuity (residents joined incorporated sameUse sameTrust : Bool) :
    (residents ∧ joined ∧ ¬(incorporated ∧ sameUse ∧ sameTrust)) ↔
    residents ∧ joined ∧ (¬incorporated ∨ ¬sameUse ∨ ¬sameTrust) := by grind

--@ 26708 | 东正教特别设立路径仅获书面许可仍不足，必须附证且证书载明特定宗旨及教阶服从内容 | 仅限条定教会与未设法人状态，其他途径未决
theorem orthodoxCertificate (writing attached doctrine obedience : Bool) :
    (writing ∧ ¬(writing ∧ attached ∧ doctrine ∧ obedience)) ↔
    writing ∧ (¬attached ∨ ¬doctrine ∨ ¬obedience) := by grind


-- Religious trusts and charitable solicitation.

--@ 26714 26715 | 贵格会预备会三名受托人接管不动产后，原监督人保管动产赠与的收入仍与不动产收入合计受五千美元年限，不动产处分还须书面同意 | 同一预备会，固定原有信托条款获遵守，收入为非负美元
theorem quakerPortfolio (real personal : Nat) (written : Bool) :
    (real ≤ 5000 ∧ personal ≤ 5000 ∧ written ∧ ¬(real+personal ≤ 5000 ∧ written)) ↔
    real ≤ 5000 ∧ personal ≤ 5000 ∧ written ∧ real > 5000-personal := by grind

--@ 26716 26736 26743 | 非法人团体亦可依赠与条件管理，选择不超五名的信托受托人后修改既定规章须全体在任受托人同意兼团体三分之二票 | 正人数、均在任，区分第4条专为第1条目的组成的法人受托人，不将其视为唯一途径
theorem trusteeVeto (trustees approved yes no : Nat) (h : approved ≤ trustees) :
    (trustees ≤ 5 ∧ 3*yes ≥ 2*(yes+no) ∧ ¬(approved = trustees ∧ 3*yes ≥ 2*(yes+no))) ↔
    trustees ≤ 5 ∧ yes ≥ 2*no ∧ approved < trustees := by omega

--@ 26717 26718 | 镇受赠公益基金的受托人须年报并向相应议事机构开账，五人申请可启动引证，拒报即使适任仍可依该条撤换 | 固定五名申请人，诉称未报为拒报或怠忽，撤换有裁量，单一拒绝查账非本项独立依据
theorem reportAndRemoval (report inspect able fit : Bool) :
    (¬(report ∧ inspect) ∧ ¬(¬report ∨ ¬able ∨ ¬fit)) ↔
    report ∧ ¬inspect ∧ able ∧ fit := by grind

--@ 26744 26747 | 非圣公会教会为追究执事账目可选委员会在必要时起诉，州公民牧师就牧师宅地的独立诉权并非同一门 | 固定合法牧师及合格宅地授予、账目诉讼必要，委员会路径受教派限制
theorem separateStanding (citizen episcopal appointed : Bool) :
    (citizen ∧ ¬(¬episcopal ∧ appointed)) ↔
    citizen ∧ (episcopal ∨ ¬appointed) := by grind

def smallOpening (cash donors : Nat) (volunteer clean : Bool) :=
  (cash ≤ 5000 ∨ donors ≤ 10) ∧ volunteer ∧ clean

def lateDuty (raised received elapsed : Nat) (filed : Bool) :=
  raised > 5000 ∧ received > 5000 ∧ elapsed > 30 ∧ ¬filed

--@ 26722 26723 26726 | 首句小额或少人数文字命中而但书登记义务已过期未履行，当且仅当收自至多十人、超过五千、跨线逾三十日且未报 | 仅68章19条募捐登记，非宗教、全无薪且无内部给付，同日全额到账的公众现金整美元，不排除12章8E独立登记
theorem solicitationProviso (cash donors elapsed : Nat) (filed : Bool) :
    (smallOpening cash donors true true ∧ lateDuty cash cash elapsed filed) ↔
    donors ≤ 10 ∧ cash ≥ 5001 ∧ elapsed ≥ 31 ∧ ¬filed := by
  unfold smallOpening lateDuty;grind

--@ 26722 26726 | 同一总额中排除具有直接权益的真会员会费后，误将会费计入会恰在实际现金不超过五千而合计越线时假触发逾期条件 | 公众捐款均按整美元即时到账，固定第31日未报，未判承诺与收讫时差
theorem duesError (gift dues : Nat) :
    (lateDuty (gift+dues) (gift+dues) 31 false ∧ ¬lateDuty gift gift 31 false) ↔
    gift ≤ 5000 ∧ dues > 5000-gift := by unfold lateDuty; simp <;> omega

--@ 26723 26724 | 退役军人慈善指定申请人免第19条登记费，三年指定不能替代有效登记证，适格未豁免者在首份财报前仍需证书 | 已依法先申请，其他组织首次募款费五十，十日发证期只在合规时触发，无自动发证
theorem veteransFee (applicant certificate : Bool) (ageMonths : Nat) :
    ((if applicant then 0 else 50 : Nat) = 0 ∧ ageMonths < 36 ∧ ¬certificate) ↔
    applicant ∧ ageMonths ≤ 35 ∧ ¬certificate := by cases applicant <;> simp <;> omega

--@ 26722 26728 26730 | 受聘筹款顾问一旦控制款项改按职业募款人，年费从四百升至一千并需二万五千保证，合同订立十日内备案仍须在招募之前 | 固定原仅策划、非本机构常规职员、服务须证组织，合同书面双签，预算只算年费，保证金另列
theorem custodySwitch (budget filing launch : Nat) (takes : Bool) :
    (budget ≥ 400 ∧ budget < (if takes then 1000 else 400) ∧ filing ≤ 10 ∧ filing < launch) ↔
    takes ∧ 400 ≤ budget ∧ budget ≤ 999 ∧ filing ≤ 10 ∧ launch > filing := by
  cases takes <;> simp <;> omega

--@ 26729 26734 26735 26742 | 职业募款人逐户卖募捐广告，双署授权最长一年且应要求出示，显著付费标牌不替代发行地与发行量等额外披露 | 固定非宗教且直接有偿，授权已备案并本人签署，主管依29条要求的其他事项为输入，不计纯费用偿还
theorem paidAdvertising (months : Nat) (shown badge geography circulation rules : Bool) :
    (months ≤ 12 ∧ shown ∧ badge ∧ ¬(badge ∧ geography ∧ circulation ∧ rules)) ↔
    months ≤ 12 ∧ shown ∧ badge ∧ (¬geography ∨ ¬circulation ∨ ¬rules) := by grind

--@ 26720 26731 26732 | 公共道路代理募款收款人须随时供检察长查账，应交存文件在机关指定时间供公众查阅，内部财务账至少保留登记期满后三年并按要求供主管查 | 限需证组织及受规章覆盖活动，内部账非另须交存件，三年届满不推销毁许可
theorem recordsByAudience (months : Nat) (ag scheduled demand division kept : Bool) :
    (ag ∧ ¬scheduled ∧ (demand → division) ∧ (months < 36 → kept) ∧ ¬kept) ↔
    ag ∧ ¬scheduled ∧ (¬demand ∨ division) ∧ months ≥ 36 ∧ ¬kept := by grind

--@ 26733 26738 | 外州慈善组织在州内募款，互惠协议下实质类似资料可替代提交，仍有州务卿法定送达及挂号回执转送路径 | 依法受本章约束，波士顿亲递并留副本，使用登记地址或无表时最后已知地址，接受替代有裁量
theorem reciprocity (foreignOffice foreignLaw agreement similar personal forwarded : Bool) :
    (agreement ∧ similar ∧ ((foreignOffice ∨ foreignLaw) ∧ personal ∧ ¬forwarded)) ↔
    agreement ∧ similar ∧ personal ∧ ¬forwarded ∧ (foreignOffice ∨ foreignLaw) := by grind

--@ 26737 | 民事调查至少提前十日通知，申请变更须在指定日前且送达后二十一日内，整日最后一日为两者之小 | 限主管法院有正当理由裁量，非刑事，送达日记零，排除日期顺延
theorem civilMotion (hearing motion : Nat) (h : hearing ≥ 10) :
    (motion < hearing ∧ motion ≤ 21) ↔ motion ≤ min (hearing-1) 21 := by omega

def charityExposure (days : Nat) := min ((days-30)*50) 10000
def professionalExposure (days : Nat) := min ((days-30)*500) 25000

--@ 26723 26728 26730 26739 | 登记、合同或职业注册义务违法经合规寄告持续未改，职业一方第80日达到民事罚上限，慈善组织第230日，期间只有前者封顶 | 19、22、24条适用违法，无正当理由，天数自寄发，过30日逐日按最大额，非必罚或实际数额
theorem differentCaps (days : Nat) :
    (professionalExposure days = 25000 ∧ charityExposure days < 10000) ↔
      80 ≤ days ∧ days ≤ 229 := by unfold professionalExposure charityExposure;omega

--@ 26739 | 罚款未付时司法复核未提起须过六十日，有提起则须终局决定，两路均不以负责人身份听证通知代替 | 按罚款通知日期起算，复核诉合法及时，执行诉有裁量
theorem enforcementWait (elapsed : Nat) (review finalOrder : Bool) :
    ¬((¬review ∧ elapsed > 60) ∨ (review ∧ finalOrder)) ↔
    (review ∧ ¬finalOrder) ∨ (¬review ∧ elapsed ≤ 60) := by grind

--@ 26740 26741 | 经手公众慈善捐款视为受信人，符合共同基金成员条件的本州组织受信投资仍受创设文书所禁限制 | 固定本州设立及另有受信文书，限可投资资金额
theorem nonprofitPool (amount investable : Nat) (member publicGiving otherFid prohibition : Bool) :
    (member ∧ amount ≤ investable ∧ ¬((publicGiving ∨ otherFid) ∧ prohibition) ∧ publicGiving) ↔
    member ∧ amount ≤ investable ∧ ¬prohibition ∧ publicGiving := by grind

--@ 26749 26750 26751 26756 | 现行对应税条定义下的私人基金会信托，自利交易致税与年度分配不足可同时触发；排除需法院既判相抵又判不可妥改 | 限两项获同范围裁判，非分割权益不适用款项，联邦应税性与避免税额所需分配外给，含后续对应修法
theorem foundationTrust (paid required : Nat) (tax contrary immutable : Bool) :
    (tax ∧ paid < required ∧ ¬(contrary ∧ immutable)) ↔
    tax ∧ paid < required ∧ (¬contrary ∨ ¬immutable) := by grind

--@ 26752 26754 26755 | 法人私人基金会致税的自利交易禁令即使落在法院确定的狭窄不适用范围，也不减损州检察长及法院既有权力 | 限适格法院对相关文件两项均认定，既有权力外给，不推另有违法或管辖
theorem foundationAuthority (tax contrary immutable prior : Bool) :
    (tax ∧ ¬(tax ∧ ¬(contrary ∧ immutable)) ∧ prior) ↔
    tax ∧ contrary ∧ immutable ∧ prior := by grind


-- State correction administration. State transfer rules are applied separately to county texts.

--@ 20798 20799 33560 | 署长须有至少五年成人惩教管理经验且经州长批准，署长指定的人事训练副手另须公共安全秘书批准任命，替代适岗经验可满足后者 | 其余品格资格齐，副手负责训练任免等程序规划，署长缺席时得指定暂代，不将副手资格以五年硬截断
theorem twoAppointments (years : Nat) (governor secretary similar alternate designated : Bool) :
    ((years ≥ 5 ∧ governor) ∧ (secretary ∧ (similar ∨ alternate)) ∧ designated ∧ ¬similar) ↔
    years ≥ 5 ∧ governor ∧ secretary ∧ alternate ∧ designated ∧ ¬similar := by grind

--@ 33558 33559 33568 | 选新州设施用地须州长批准且取得产权归州，不能据此停用明列的Framingham，停用仍须议会专门授权批准 | 只测125章1(n)点名设施，不把定义中的开放例示当作所有设施均点名
theorem replacementSite (governor commonwealth named special : Bool) :
    ((governor ∧ commonwealth) ∧ ¬(named → special)) ↔
    governor ∧ commonwealth ∧ named ∧ ¬special := by grind

def exemptCare (staff terminal pregnant juvenile chronic : Bool) (hospital : Nat) :=
  staff ∨ terminal ∨ pregnant ∨ juvenile ∨ chronic ∨ hospital > 30

--@ 33558 | 连续住院由30日至31日改变个人收费豁免当且仅当其余五类均未命中，保险结算与不得因财务拒治仍独立 | 限一般就诊费，排除伤害成本另行扣款，保险变量为已有保险且已服务
theorem careThreshold (staff terminal pregnant juvenile chronic insured billed financialRefusal : Bool) :
    ((¬exemptCare staff terminal pregnant juvenile chronic 30 ∧
       exemptCare staff terminal pregnant juvenile chronic 31) ↔
      ¬staff ∧ ¬terminal ∧ ¬pregnant ∧ ¬juvenile ∧ ¬chronic) ∧
    ((exemptCare staff terminal pregnant juvenile chronic 31 ∧ ¬((insured → billed) ∧ ¬financialRefusal)) ↔
      insured ∧ ¬billed ∨ financialRefusal) := by
  unfold exemptCare;grind

--@ 33563 33564 33566 33567 | 州机构状况截至11月30日、羁押所及县惩教院截至12月31日，法院年报须1月15日前含当日，设施下半年报告尚可至1月30日 | 以次年一月日序，月度分性别分罪名捕人统计另报，署长年报选取适当资料，不设虚构月报截止
theorem januaryReports (jan : Nat) (stateNov countyDec monthly : Bool) :
    (stateNov ∧ countyDec ∧ monthly ∧ ¬(jan ≤ 15) ∧ jan ≤ 30) ↔
    stateNov ∧ countyDec ∧ monthly ∧ jan ≥ 16 ∧ jan < 31 := by grind

--@ 33566 33567 | 怠忽一次法院年度报告的二百元没收额与四次月度漏报五十元罚金相当 | 固定各次独立成立，不推罚次合并规则
theorem separateDefaults (count : Nat) :
    (count * 50 = 200 ↔ count = 4) ∧ (count * 50 > 200 ↔ 5 ≤ count) := by omega

--@ 33569 33572 33574 33579 33584 | 州机构正式主管履职前须具结、签誓，与副手同有驻地义务但可获豁免，署长指定临时主管的保证可另要求 | 临时主管仅测空缺或缺席或失能时指定与保证门，正式主管各担保手续齐，未推未要求保证者必得代薪
theorem actingBond (oath resident waived vacancy designated demand bond : Bool) :
    let regular := oath ∧ (resident ∨ waived) ∧ bond
    let substitute := vacancy ∧ designated ∧ (demand → bond)
    (¬regular ∧ substitute) ↔ vacancy ∧ designated ∧
      ((bond ∧ (¬oath ∨ (¬resident ∧ ¬waived))) ∨ (¬bond ∧ ¬demand)) := by grind

--@ 33570 33573 | 联邦法院定罪判刑者未约定全部维持费用时可不收，一旦实际收押，主管依令管护至法定终止事由 | 仅考察联邦来犯实际已收入的情况，非主张一有协议即必收
theorem federalCustody (paid received served discharged removed : Bool) :
    (¬paid ∧ received ∧ ¬(served ∨ discharged ∨ removed)) ↔
    ¬paid ∧ received ∧ ¬served ∧ ¬discharged ∧ ¬removed := by grind

--@ 33568 33571 | 合法羁押但未判罪者仍属于在押人，高于五十美元且可行才须永久标识，移取同一物品前仍须给收据 | 固定属州机构或126章所设机构，财产超过五十，比较标识不可行情形，不推低价物品结论
theorem receiptStillRequired (value : Nat) (committed other practical receipt : Bool) :
    ((committed ∨ other) ∧ ¬committed ∧ value > 50 ∧
      ¬(value > 50 ∧ practical) ∧ ¬receipt) ↔
    other ∧ ¬committed ∧ value ≥ 51 ∧ ¬practical ∧ ¬receipt := by grind

--@ 33575 33600 | 女性候审者县所须即送应要求的收押令摘要，转往Framingham独立候审区还须县所不适及署长批准 | c.276 §42候审，固定已收押且要求摘要，转移由县警长选择，非判刑后通常路径
theorem pretrialTransfer (sent suitable approval pending : Bool) :
    (sent ∧ pending ∧ ¬(pending ∧ ¬suitable ∧ approval)) ↔ sent ∧ pending ∧ (suitable ∨ ¬approval) := by grind

--@ 33576 33601 | 县所内死亡且无亲友请求时公墓安葬的条文路径与Sherborn一英亩权限范围不重合 | 固定不涉113章例外，死亡地点只能一个，法医及交还程序另核，不将Framingham安葬授权延伸到县所
theorem distinctBurial (county framingham requested : Bool) (acre : Nat) (h : ¬(county ∧ framingham)) :
    ((county ∧ ¬requested) ∧ ¬(framingham ∧ acre ≤ 1)) ∨ (framingham ∧ acre ≤ 1) ↔
    (county ∧ ¬requested) ∨ (framingham ∧ acre ≤ 1 ∧ ¬county) := by grind

--@ 33577 33578 | Bridgewater医院医师主任获精神健康主管批准不替代该机构酒精依赖治疗收押的111B与123章条件 | 只测明示转引，两章各自适用条件外给，不断言实际床位或现机构安排
theorem hospitalCommitment (physician approval first second : Bool) :
    (physician ∧ approval ∧ ¬(first ∧ second)) ↔
    physician ∧ approval ∧ (¬first ∨ ¬second) := by grind

--@ 33581 33585 | 州机构财务员具结建账，物资与服务单据分别核对，若仅前者正确则仅前者入账且后者应通知 | 限两张独立账单，已送达且无其他错误
theorem invoiceSplit (bond goods service : Bool) :
    (bond ∧ (goods ∨ service) ∧ ¬service) ↔ bond ∧ goods ∧ ¬service := by grind

--@ 33582 33653 | 惩教员运送与防逃职务不以署长书荐州长任命特别警员为先决，任命满三年后无新任命也可区分 | 只测部门雇员，未提前免任，无特别警权外推
theorem transportDuty (correction recommended appointed : Bool) (months : Nat) :
    (correction ∧ ¬(recommended ∧ appointed ∧ months < 36)) ↔
    correction ∧ (¬recommended ∨ ¬appointed ∨ months ≥ 36) := by grind

--@ 33573 33586 | 主管认为应变更管理规则须书面建议，未建议或等待修订不解除州机构安全存放义务 | 仅制服惩教员通勤携带物的保管处，未模拟执法
theorem writtenProposal (advisable written storage : Bool) :
    ¬((advisable → written) ∧ storage) ↔ (advisable ∧ ¬written) ∨ ¬storage := by grind

--@ 33587 33628 | 按规定须穿制服的州机构雇员由州负担，县条另以县委员准支为条件，失去准支不影响州条 | 对照原条分配，县机构实际付款先核34B及2009年61章，非现时拨款结论
theorem uniforms (required authorized : Bool) :
    (required ∧ ¬(required ∧ authorized)) ↔ required ∧ ¬authorized := by grind

--@ 33588 | 重罪或轻罪且因该案入狱者，有实质贡献证明仍不得任惩教员等列举职务，单有轻罪未入狱不触此门 | 仅成人，119章60条例外不适用，测试本条任命障碍，非完整就业资格
theorem hiringDisability (felony minor confined certificate barred : Bool) :
    let record := felony ∨ (minor ∧ confined)
    ¬(record → certificate ∧ ¬barred) ↔
      (felony ∨ minor ∧ confined) ∧ (¬certificate ∨ barred) := by grind

--@ 24315 24316 24317 24328 33594 33596 | Hampshire县警长雇员在1998年9月1日随监所职能移转且薪级与报酬不得因移转降低，警长仍为集体协商意义上的雇主 | 限移转前立即在职且履行法定职责者，警长议定集体合同须呈州长，保留工会代表，无其他例外，不冻结日后措施
theorem hampshireTransfer (date oldPay newPay oldGrade newGrade : Nat) (retained agreement governor : Bool) :
    (date = 19980901 ∧ ¬(newPay ≥ oldPay ∧ newGrade ≥ oldGrade ∧ retained ∧ (agreement → governor))) ↔
    date = 19980901 ∧ (newPay < oldPay ∨ newGrade < oldGrade ∨ ¬retained ∨ agreement ∧ ¬governor) := by grind

--@ 24328 24329 24330 24331 | Suffolk及Berkshire登记机构1999年7月1日除职能、财产和债务移转外，同日前仍生效有效租约之权利义务一并转接 | 仅登记机构且无本章例外，财产已持有、债务有效，租约须另测，日期为有效年月日编码
theorem registrySuccession (date : Nat) (valid inForce : Bool) :
    ((date ≥ 19990701) ∧ ¬(date ≥ 19990701 ∧ valid ∧ inForce)) ↔
    date ≥ 19990701 ∧ (¬valid ∨ ¬inForce) := by grind


-- County provisions before any superseding transfer of responsibility.

--@ 33589 33599 33609 | 巡视每年两次且间隔不得逾八个月，若每年重复两个月份，跨年间隔使两次须相差四至八个月，得单独谈话且显见违法应即报检方 | 固定月中同日，巡视者依法组成，已通过私下面谈发现违法，谈话不要求看守在场
theorem inspectionInterval (first second : Nat) (privateTalk notified : Bool)
    (h : 1 ≤ first ∧ first < second ∧ second ≤ 12) :
    (second-first ≤ 8 ∧ first+12-second ≤ 8 ∧ privateTalk ∧ notified) ↔
      first+4 ≤ second ∧ second ≤ first+8 ∧ privateTalk ∧ notified := by grind

--@ 33590 33591 33592 33624 | 同县惩教院劳动刑在每个刑事庭期须报就业与未就业人数并解释后者，管理账目审查及看守所另交名册不可互替 | 人数穷尽且不重，固定有未就业者、除首册外庭期新增亦列，依原机关分工
theorem distinctRolls (total labor idle : Nat) (explained accounts opening added : Bool)
    (h : labor + idle = total) :
    (labor < total ∧ accounts ∧ opening ∧ added ∧ ¬(idle > 0 → explained)) ↔
      idle > 0 ∧ accounts ∧ opening ∧ added ∧ ¬explained := by grind

--@ 33594 33595 33626 | 非Suffolk惩教院主管由警长任命，任前及以后间隔不逾一年须担保，警长不得就所供住所收租 | 依126章原分工，Suffolk惩教院任命权归波士顿相关专员，排除不同移交安排
theorem countyKeeper (suffolk sheriff boston initial : Bool) (months rent : Nat) :
    (((¬suffolk ∧ sheriff) ∨ (suffolk ∧ boston)) ∧ ¬suffolk ∧ initial ∧ months ≤ 12 ∧ rent = 0) ↔
    ¬suffolk ∧ sheriff ∧ initial ∧ months < 13 ∧ rent = 0 := by grind

--@ 33597 | 县羁押机构雇员因执行职务受在管人员暴力致伤且享工伤给付，缺勤少于八日仍补工资差额且病假余额不扣 | 固定受伤因果与152章资格，普通周薪不低于现金给付，不自行补足工伤资格
theorem injurySupplement (salary benefit days available used : Nat) (h : benefit ≤ salary) :
    (days < 8 ∧ used ≤ available ∧ used = 0) →
    benefit + (salary-benefit) = salary ∧ available-used = available ∧ days ≤ 7 := by omega

--@ 33602 33603 | 警长辞职与死亡在继任尚未合格时的过渡不同，死亡时原受命看守可因州长依法更换提前结束 | 原看守在任，州长经参事会建议同意同时免任另派，另派者须担保
theorem caretaker (death qualified replaced : Bool) :
    ((¬death ∧ ¬qualified) ∨ (death ∧ ¬qualified ∧ ¬replaced)) ↔
    ¬qualified ∧ (¬death ∨ ¬replaced) := by grind

--@ 33604 33605 33606 33623 | 县监所日常清洁义务不免，疫病迁移走书面指定备案，邻楼火灾危及时必要安全移置不算脱逃也不触因监所缺陷脱逃赔付 | 固定邻楼火灾、安全临时处所、疾病必要性判断，按法定期限拘留，非另有真实脱逃
theorem safetyMove (clean designation filed danger necessary defective independentEscape : Bool) (h : ¬independentEscape) :
    let escaped := independentEscape ∧ ¬(danger ∧ necessary)
    (clean ∧ ¬(designation ∧ filed) ∧ danger ∧ necessary ∧ ¬(defective ∧ escaped)) ↔
    clean ∧ (¬designation ∨ ¬filed) ∧ danger ∧ necessary := by grind

--@ 33607 33608 33613 33614 | Suffolk必要燃料开支由原条看守或主管安排并送波士顿审计，县委员一般采购不适用，市长指定供应仍须遵从 | 固定州罪名下羁押、完整账目，按原条测采购和付款，不主张当代实际负担
theorem suffolkSupplies (suffolk audit approved ordered supplied : Bool) :
    (suffolk ∧ ¬(¬suffolk) ∧ audit ∧ approved ∧ ¬(ordered → supplied)) ↔
    suffolk ∧ audit ∧ approved ∧ ordered ∧ ¬supplied := by grind

--@ 33610 33611 | 获权人员为即用支出申请预支，三百为同时上限，具体用途书证获批并交县财政后付款 | 一笔整美元预支，无在途余额，旧县程序
theorem immediateAdvance (amount : Nat) (cert approved filed : Bool) :
    (amount ≤ 300 ∧ cert ∧ approved ∧ filed ∧ amount+1 > 300) ↔
      amount = 300 ∧ cert ∧ approved ∧ filed := by grind

--@ 33615 33616 33617 | 工业农场土地最多五百英亩需准，单栋临时住宿建筑三千封顶且须先批图，调人另需请求及警长判断可有效工作 | 原县法文字，固定永久取得、低成本临时必要宿舍一栋，土地获准不等于图纸批准
theorem industrialFarm (area cost : Nat) (land plans request suitable : Bool) :
    (area ≤ 500 ∧ cost ≤ 3000 ∧ land ∧ ¬(plans ∧ request ∧ suitable)) ↔
    area ≤ 500 ∧ cost ≤ 3000 ∧ land ∧ (¬plans ∨ ¬request ∨ ¬suitable) := by grind

--@ 33616 33618 33619 | 县工业农场取得与建造两笔借款年度合计一万，债券最长五年，清偿前每年征足到期本息 | 仅年度两笔，建造符合36条，价格签署合规，先算未出售时一年度所需
theorem farmDebt (land build term principal interest levy : Nat) :
    (land+build ≤ 10000 ∧ build ≤ 3000 ∧ term ≤ 5 ∧ levy ≥ principal+interest) ↔
    land ≤ 10000 ∧ build ≤ min 3000 (10000-land) ∧ term ≤ 5 ∧ interest ≤ levy ∧
    principal ≤ levy-interest := by omega

--@ 33620 33622 | 同县数所可择其一不解除无证逮捕者暂置看守所的专门限制，待地区法院出庭且未保释还须无适当临时拘留室 | 仅该临时拘留路径，无其他羁押令或独立依据
theorem lockupChoice (jails : Nat) (bail available : Bool) :
    (jails > 1 ∧ ¬(¬bail ∧ ¬available)) ↔
      jails ≥ 2 ∧ (bail ∨ available) := by grind

--@ 33624 33625 33627 | 非Dukes受法院命建的惩教院，州拨款且所附条件满足才转接结构责任，暂用看守所仍须合格封闭场地 | 原县章，固定尚无惩教院且选择替代使用，转结构不消灭原条运营维护
theorem yardSubstitute (dukes funds conditions yard fenced : Bool) :
    (¬dukes ∧ (funds ∧ conditions) ∧ ¬(yard ∧ fenced)) ↔
    ¬dukes ∧ funds ∧ conditions ∧ (¬yard ∨ ¬fenced) := by grind


-- Parole. Statutory text, controlling decisions and actual release are separate.

def firstDegreeText (age : Nat) := 18 ≤ age
def afterMattis (age : Nat) := firstDegreeText age ∧ ¬(18 ≤ age ∧ age < 21)

--@ 33669 | 一级谋杀终身刑按条文本身的年龄排除，与Mattis排除违宪适用后的差集恰为作案时十八至二十岁 | 单份终身刑、非Bridgewater医院、州惩教机构，未推立即适格、释囚或自动获得未成年专属文字权利
theorem emergingAdult (age : Nat) :
    ((firstDegreeText age ∧ ¬afterMattis age) ↔ age = 18 ∨ age = 19 ∨ age = 20) ∧
    (afterMattis age ↔ age ≥ 21) := by unfold afterMattis firstDegreeText;omega

--@ 20802 20803 33669 | 满编七人、无利益冲突时，终身刑听证到场四人已过多数门，但三分之二许可仍需五票，缺席者阅卷投票可改变结果 | 主席认定其余确不能到场，法定通知和证明齐，四人均赞成，缺席非冲突三人应阅卷投票，委员会有裁量
theorem hearingMajorities (absentYes : Nat) (h : absentYes ≤ 3) :
    2*4 > 7 ∧ 3*4 < 2*7 ∧
    (3*(4+absentYes) ≥ 2*7 ↔ absentYes ≥ 1) ∧ 4+absentYes ≤ 7 := by omega

--@ 20802 20805 | 普通七席之外特别任命同时最多三人，单案最多一人，积案至少三十日且六十日内无法消化才可申请 | 固定积案显著、认证咨询及名单资格满足，退休法官未曾审理本案，单次期限最长一年，可再指定，非推十票
theorem substituteCeiling (pending active thisCase months : Nat) (clearable : Bool) :
    (pending ≥ 30 ∧ ¬clearable ∧ active ≤ 3 ∧ thisCase ≤ active ∧ thisCase ≤ 1 ∧ months ≤ 12 ∧ thisCase > 0) ↔
    pending ≥ 30 ∧ ¬clearable ∧ 1 ≤ active ∧ active ≤ 3 ∧ thisCase = 1 ∧ months ≤ 12 := by grind

def mandatoryRelease (credits : Nat) (approved minimum habitual : Bool) :=
  credits ≥ 30 ∧ approved ∧ minimum ∧ ¬habitual

--@ 33663 33664 | 130B到日强制签发须至少30天结业积分、获批计划且非排除对象，依其获签反而排除130C逐月最多十五日守规积分 | 州监州刑非终身，已到计算日且先前无证，无法定最低期例外，minimum指已服满，habitual限279章25(b)，两项都在生效后
theorem releaseExclusion (credits month : Nat) (plan minimum habitual route : Bool)
    (h : mandatoryRelease credits plan minimum habitual → route) :
    (mandatoryRelease credits plan minimum habitual →
       ¬(¬route ∧ month ≤ 15 ∧ month > 0)) ∧
    (minimum ∧ ¬route → credits < 30 ∨ ¬plan ∨ habitual) := by
  unfold mandatoryRelease at *;grind

--@ 33663 | 不并行两段刑期最高期限合计，合计一千日时各项扣减超过三百五十日均不使监督释放日再提前 | 固定适用州监本州刑，有效扣减总额已依法计算，仅测日期下界，非确认获证
theorem releaseFloor (first second deductions : Nat) (h : first+second = 1000) :
    (max (first+second-deductions) ((first+second)*65/100) = 650 ↔ deductions ≥ 350) := by
  rw [h];omega

--@ 33664 | 2019年1月13日生效前已获证者不能取得守规积分，若生效后获普通证且最低期已满，月累计上限仍十五日 | 2018年72章17、21条，行为满意、非终身、非130B，获证与释放同日，授予属裁量且可撤销
theorem creditCycle (grant first next : Nat) (minimum : Bool) :
    (grant ≥ 20190113 ∧ minimum ∧ first+next ≤ 15) ↔
    grant ≥ 20190113 ∧ minimum ∧ first ≤ 15 ∧ next ≤ 15-first := by grind

def paperCPSL (years petition hearing notice : Nat) :=
  years ≥ 15 ∧ hearing ≤ petition + 60 ∧ petition ≤ notice ∧ notice + 30 ≤ hearing

--@ 33672 33673 | 终身社区监督条文本身十五年后申请，六十日内听证与提前三十日通知只容申请后三十日内发通知，但Cole下不能据此恢复该监督及其派生定位要求 | 仅纸面历史模型且通知不早于申请，定位门区分其他法院监督，未判断独立法源合宪性
theorem historicalSupervision (years petition hearing notice : Nat) (otherCourt validCPSL offense : Bool)
    (h : paperCPSL years petition hearing notice) (cole : ¬validCPSL) :
    notice ≤ petition+30 ∧ (((validCPSL ∨ otherCourt) ∧ offense) ↔ otherCourt ∧ offense) := by
  unfold paperCPSL at *;grind

-- Interstate compact.

--@ 33695 33696 33703 | 获准跨州的社区受监管者包括被依法按成人处理的未成年人，对非缔约州活动还须重大影响可能性才落入监测分支 | 固定犯罪后社区释放且依法受监督，分开成员州监督与非成员州监测
theorem compactAdult (adult treated party significant : Bool) :
    ((adult ∨ treated) ∧ (party ∨ (¬party ∧ significant)) ∧ ¬adult) ↔
    treated ∧ ¬adult ∧ (party ∨ significant) := by grind

--@ 33698 33701 | 麻州五人理事会至少每年两会，州际委员会每年至少一会，前者四类代表各不少于一时特定类别最多两席 | 以一人只代表一类且四类穷尽为附加假设，机构年会不能互抵
theorem stateCouncil (leg jud exe victim stateMeet interstate : Nat)
    (h : leg + jud + exe + victim = 5) :
    (leg ≥ 1 ∧ jud ≥ 1 ∧ exe ≥ 1 ∧ victim ≥ 1 ∧ stateMeet ≥ 2 ∧ interstate ≥ 1) →
    leg ≤ 2 ∧ (leg = 2 → jud = 1 ∧ exe = 1 ∧ victim = 1) ∧ stateMeet+interstate ≥ 3 := by omega

--@ 33700 33701 33705 | 一般事项出席过半与首次十二月内章程全体过半及修约全州一致不可混用 | 已合法开会且无更高章程门槛，按每州一名有票者比较相同赞成人数，非以委员投票替代各州立法
theorem threeMajorities (yes present total : Nat) (h : yes ≤ present ∧ present ≤ total) :
    (2*yes > present ∧ ¬(2*yes > total)) →
    yes < total ∧ present < total ∧ (total-present) ≥ 1 := by omega

--@ 33699 33702 33708 | 合法公布的州际规则原有约束力，缔约州立法机关过半依法驳回则对所有州失效，恰半数不足 | 固定未受其他撤销且在生效日后，适用法定程序，不等同全体同意修改协定
theorem legislativeVeto (reject retain : Nat) :
    (¬(2*reject > reject+retain) ↔ reject ≤ retain) ∧
    (reject = retain → ¬(2*reject > reject+retain)) := by omega

--@ 33702 | 紧急规则即时生效时，六十日司法申请与九十日通常程序绝对外限之间有三十日区间 | 公布采纳同日，通常程序仍须尽早履行，未断言第九十日才做一定适当
theorem emergencyRules (elapsed : Nat) :
    (elapsed ≤ 90 ∧ ¬(elapsed ≤ 60)) ↔ 61 ≤ elapsed ∧ elapsed-61 < 30 := by omega

--@ 33704 33706 | 退出州仍负退出生效日前含当日发生的分摊等义务，即使履行日在后，委员会自身承担债务前仍应确保资金 | 固定合法年度分摊，退出日等于废止生效日，另计委员会拟承担的开支
theorem accruedAssessment (incurred repeal due available cost : Nat) :
    (incurred ≤ repeal ∧ due > repeal ∧ ¬(available ≥ cost)) ↔
    incurred ≤ repeal ∧ repeal < due ∧ available < cost := by omega

--@ 33707 33708 | 违宪越权部分不能将原州权限转给州际委员会，可分割的有效部分仅在冲突范围优先 | 固定独立可分条款，一项可能越权，另一项有效，未作实体违宪判断
theorem compactPriority (conflict exceeds independent : Bool) :
    (¬(conflict ∧ ¬exceeds) ∧ independent) ↔
    independent ∧ (¬conflict ∨ exceeds) := by grind


-- Registration, public audit and records.

--@ 26723 26726 | 小型慈善组织五千整元时可同时免第19条募捐登记且负12章8E首登义务，若按第19条免掉两项会漏掉先行登记和100美元 | 限两章定义均符合且不在12章8E例外，首募前无其他工作，非宗教全无薪无内益，当年内仅一批实收，8E仅作旧条交叉参照
theorem separateFilings (amount donors register solicitation fee : Nat) (h : amount ≤ 5000) :
    (smallOpening amount donors true true ∧ ¬(register < solicitation ∧ fee = 100)) ↔
    solicitation ≤ register ∨ fee ≠ 100 := by unfold smallOpening;grind

--@ 18882 18888 21794 | 州审计长和州务卿法定基数均165000且不得另取劳动收入，前者保证另须参事会认可，副审计长保证最多五千 | 不计双年加项，固定州长同意、担保人及担保额合规，分开被动所得
theorem officersBonds (council income : Bool) (deputy : Nat) :
    (¬income ∧ deputy ≤ 5000 ∧ ¬(¬income ∧ council)) ↔
    ¬income ∧ deputy < 5001 ∧ ¬council := by grind

--@ 18883 18884 18886 18887 | 一般审计及联合联邦项目审计调取排除报税表，特别调查局在有欺诈根据并书请时另可查州报税表，联邦税局来件仍排除 | 固定指定救助项目和相关个人，非扩大审计职权，不涉及审计议会的权限争议
theorem taxAccess (returnForm federalSource fraud written : Bool) :
    let auditPath := ¬returnForm
    let investigation := fraud ∧ written ∧ ¬federalSource
    (¬auditPath ∧ investigation) ↔
    returnForm ∧ ¬federalSource ∧ fraud ∧ written := by grind

--@ 18884 18891 18892 | 联邦联合审计合同归档且款项分存后成本限实收，部门薪资另限拨款，人员变动生效须补报 | 仅有部门薪金预算与独立联邦项目两项，未将免专拨经费列作部门工资，年度人员初报已交
theorem federalAudit (audit allot salary budget : Nat) (filed deposited changed amendment : Bool) :
    (filed ∧ deposited ∧ audit ≤ allot ∧ salary ≤ budget ∧ ¬(changed → amendment)) ↔
    filed ∧ deposited ∧ audit ≤ allot ∧ salary ≤ budget ∧ changed ∧ ¬amendment := by grind

--@ 18891 18893 | 地方负担处五年复核触发为扩服务、增员、增开支任一，单以开支增加筛选恰漏其余非空组合 | 限州法与行政法规要求地方执行，现有法规，自上次复核满五年，非29章补偿结论
theorem localImpact (services personnel expense : Bool) (years : Nat) :
    ((services ∨ personnel ∨ expense) ∧ years ≥ 5 ∧ ¬(expense ∧ years ≥ 5)) ↔
    (services ∨ personnel) ∧ ¬expense ∧ years ≥ 5 := by grind

--@ 20232 20233 20234 20235 | 州消防主管由消防服务委员会任命并全职主管部门，防火规章委员会另有两当然成员和十四名委任者，九人足过半，主席只在平票时投票 | 固定满编无私人利害、主席在场、未涉148章10条例外，其余到场人全部二选一投票
theorem fireBoard (yes no : Nat) (appointed full : Bool) :
    (appointed ∧ full ∧ 2*(yes+no+1) > 2+14 ∧ yes = no) ↔
    appointed ∧ full ∧ yes = no ∧ yes ≥ 4 := by grind

--@ 20235 | 防火规章委员会普通受薪成员按实际履职日付3125分，年度125000分上限，四十日达到 | 排除主管及消防部门负责人，必要费用不入上限
theorem boardPay (days : Nat) :
    (min (3125*days) 125000 = 125000 ↔ days ≥ 40) ∧
    (days < 40 → min (3125*(days+1)) 125000 - min (3125*days) 125000 = 3125) := by omega

--@ 20238 20239 20245 20252 | 州警数据库主管向因检索被识别且被控者提供仅本人记录，书面与电子申请任一足够，保密一般规则仍禁无授权的他人披露 | 固定仅10(b)(3)可用，无其他授权，不在普通犯罪记录系统存储
theorem individualAccess (written digital identified charged subject : Bool) :
    ¬((written ∨ digital) ∧ identified ∧ charged ∧ subject) ↔
    (¬written ∧ ¬digital) ∨ ¬identified ∨ ¬charged ∨ ¬subject := by grind

--@ 20240 20246 20247 | 依法须履行者在押时入所十日期限与不得提前释放并存，贫困免成本不免义务，刑罚另须告知后故意不履行 | 固定州监可处罚定罪、已过期限且未交，上诉不自动停止，排除其他抗辩
theorem costExemption (elapsed : Nat) (indigent notice willful : Bool) :
    (elapsed > 10 ∧ indigent ∧ ¬(notice ∧ willful)) ↔
    elapsed ≥ 11 ∧ indigent ∧ (¬notice ∨ ¬willful) := by grind

--@ 20241 20243 | 因职故意向无权人披露与意图干扰下未遂两种违法的最高罚金分别一千与五千，后者的县刑期上限亦较长 | 分开两案，以罚金及县刑同时受限为模型，两年半按30个月，非实际定刑或累加
theorem penaltyRegions (fine months : Nat) :
    ((fine ≤ 5000 ∧ months ≤ 30) ∧ ¬(fine ≤ 1000 ∧ months ≤ 6)) ↔
    fine ≤ 5000 ∧ months ≤ 30 ∧ (1000 < fine ∨ months > 6) := by omega

--@ 20244 | 原裁判被撤且案被驳回后，终局满一年或原案不再追诉的检察官书面授权均可开辟向高院申请删除记录路径 | 限原裁判导致入库，申请资格不等于删除已获准
theorem expungement (reversed dismissed written : Bool) (months : Nat) :
    ((reversed ∧ dismissed ∧ (months ≥ 12 ∨ written)) ∧ months < 12) ↔
    reversed ∧ dismissed ∧ written ∧ months ≤ 11 := by grind

--@ 20245 20248 20249 20250 20251 | 部门供材、转交主管与主管负责保管并未因可外包而消失，受聘独立机构必须符合监管标准 | 仅法定管理角色，外包必要性、完整移交及合规均以外部事实输入，不处理技术
theorem independentProvider (supply transfer director contract compliant : Bool) :
    (contract ∧ ¬(supply ∧ transfer ∧ director ∧ (contract → compliant))) ↔
    contract ∧ (¬supply ∨ ¬transfer ∨ ¬director ∨ ¬compliant) := by grind

--@ 20664 20665 20668 | 标准处副职任用须州长批准，临聘专家每期不超九十日，机关合作调查职责不当然授予主管对其他单位的控制 | 消费者事务办公室，分别测人事权限与和检察长合作的既定义务，不将临聘例外用于副职
theorem standardsStaff (days : Nat) (governor need cooperation : Bool) :
    (need ∧ days ≤ 90 ∧ cooperation ∧ ¬(governor ∧ cooperation)) ↔
    need ∧ days < 91 ∧ cooperation ∧ ¬governor := by grind

--@ 20666 | 公用事业一般年度分摊1355145美元扣上年未用款后加福利，福利上限为人员基数22%，电力额外分摊另限75000 | 以整美元算总额，假定无其他调整，类别和各公司州内营收比例另定
theorem consumerFund (unused personnel fringe electric : Nat) (h : unused ≤ 1355145)
    (b : 100*fringe ≤ 22*personnel) (e : electric ≤ 75000) :
    100*(1355145-unused+fringe+electric) + 100*unused ≤ 143014500 + 22*personnel := by omega


-- Revenue administration and agricultural resources.

--@ 19154 19159 19160 19161 | 税务主管经行政财政秘书任命州长批准，子女扶养执行副职由税务主管任命秘书批准，统一监督不抹去与税务业务分离或上诉税务委员会独立 | 固定能力和全职资格齐，考察两项任命批准与业务边界
theorem supportDivision (governor secretary separateUnit directed appellateControl : Bool) :
    (governor ∧ secretary ∧ directed ∧ ¬(separateUnit ∧ ¬appellateControl)) ↔
    governor ∧ secretary ∧ directed ∧ (¬separateUnit ∨ appellateControl) := by grind

def clinic (low other : Nat) := 100*low ≥ 95*(low+other)

--@ 19157 | 纳税人诊所九成五客户低收入等价低收入者至少为其他客户十九倍，在19加1的边界新增一名恰好四倍贫困线客户不会失格 | 正人数，合资格机构，费用仅补实支，拨款及最多三年资助均非自动，收入与贫困线同口径
theorem taxpayerClinic (low other income poverty : Nat) (h : low = 19*other) :
    (clinic low other ↔ 19*other ≤ low) ∧
    ((if income ≤ 4*poverty then clinic (low+1) other else clinic low (other+1)) ↔
      income ≤ 4*poverty) := by unfold clinic;split <;> omega

--@ 19158 18893 | 同一税收支出若还要求地方扩大服务则两种五年审查并行，各自最后审查年不同，较早一项控制下一次合并审查 | 固定双重适用且原审查均完成，假设可同年完成，非要求合并或强制最后一年才做
theorem simultaneousReviews (taxLast townLast year : Nat) :
    (year ≤ taxLast+5 ∧ year ≤ townLast+5) ↔
    year ≤ min taxLast townLast + 5 := by omega

--@ 19162 19164 19165 | 私人催收分派须事先至少三十日送意向通知，减免退款须决定后三十日内发出，同一时间差双过仅三十日，年报另列承包信息和组织说明 | 固定招标公开开启、已签约，减免成立，两独立案件取相同经过日，年报列全
theorem oppositeThirties (span : Nat) (procured contractors description : Bool) :
    (procured ∧ 30 ≤ span ∧ span ≤ 30 ∧ contractors ∧ description) ↔
    span = 30 ∧ procured ∧ contractors ∧ description := by grind

--@ 19154 19163 | 监管岗位分类例外至多二十五，副主管、局负责人及账务主管本身不归此额度，已有二十四时新增两个普通例外超限 | 仅测双重推荐后秘书豁免的实质监管职位，三类另定职位无论多少均不占该数
theorem classificationLimit (ordinary separatePosts : Nat) :
    (24+ordinary ≤ 25 ∧ 24+ordinary+separatePosts > 25) ↔
    (ordinary = 0 ∧ separatePosts ≥ 2) ∨ (ordinary = 1 ∧ separatePosts ≥ 1) := by omega

--@ 19166 19167 | 直接税务管理且兼征收上级的人员既须年训及定期更新，也不得仅按执法结果考评，多元评价仍不许可用该结果暗示个人指标 | 既用执法结果又有其他评估因素，培训两类均应完成，指标仅指以结果记录为工具
theorem enforcementQuota (yearly update other quota : Bool) :
    (yearly ∧ update ∧ other ∧ ¬(other ∧ ¬quota)) ↔
    yearly ∧ update ∧ other ∧ quota := by grind

--@ 19388 19389 19390 | 环保部门负责的固废设施结束后，土地处置须给所在市镇先行书面报价至少覆盖未偿债本，明确拒绝可不等两个月 | 固定州最佳利益、部门同意与用途相容，未接受，排除其他处置路径
theorem municipalOffer (price debt elapsed : Nat) (written refused : Bool) :
    (written ∧ price ≥ debt ∧ (elapsed ≥ 2 ∨ refused) ∧ elapsed < 2) ↔
    written ∧ price ≥ debt ∧ refused ∧ elapsed ≤ 1 := by grind

--@ 19391 19392 19394 | 区域固废区新成员实际获得服务前不分摊，服务后按已听证确定的金额抵扣预存款 | 区域已指定，金额已按类别、处置份额、可归属资本和其他用户费调整，预存不超应计
theorem districtService (served : Bool) (assessed prepaid : Nat) (h : prepaid ≤ assessed) :
    ((if served then assessed-prepaid else 0) = 0 ↔ ¬served ∨ prepaid = assessed) := by
  cases served <;> simp <;> omega

--@ 19394 19395 | 私营回收设施按吨税的替代规则保留单纯土地房产税，转运站不进该定义，部门持有设施用地另有年度代税偿付 | 比较不同地块，私营设施适用年度调率已知且为正，土地税已独立核定，不以1981年前基准代现价
theorem separateLand (rate tons property : Nat) (station : Bool) (h : rate > 0) :
    ((if station then 0 else tons*rate) + property = property) ↔
    station ∨ tons = 0 := by
  cases station <;> simp [Nat.mul_eq_zero, Nat.ne_of_gt h]

--@ 19670 19673 19683 19688 19689 19690 | 农业行政主管与助理上班均须全职，助理与分支主管任命走委员会审批，十三席中主业农民至少九人故其他至多四席 | 固定州长批准任命部门主管且由其指挥检查，委员会审查为分别批准，并非要求全体同意
theorem agriculturalOffices (farmers others : Nat) (h : farmers+others = 13)
    (head assistant assistantVote divisionVote inspections : Bool) :
    (farmers ≥ 9 ∧ head ∧ assistant ∧ assistantVote ∧ divisionVote ∧ inspections) ↔
    others ≤ 4 ∧ head ∧ assistant ∧ assistantVote ∧ divisionVote ∧ inspections := by grind

--@ 19672 19676 | 主管决定一般上诉十日和农业保护优先权听证申请十个工作日不可互换，后一路原约合计不足九十日另须地主书面同意延长 | 两件独立程序，前者适格当事人在居住地或Suffolk，后者从收件算且含行权与转让后完成交易的总期
theorem farmlandHearing (elapsed work exercise close : Nat) (extend : Bool) :
    (¬(elapsed ≤ 10) ∧ work ≤ 10 ∧ (exercise+close < 90 → extend) ∧ ¬extend) ↔
    elapsed ≥ 11 ∧ work ≤ 10 ∧ exercise+close ≥ 90 ∧ ¬extend := by grind

--@ 19676 19677 19678 | 主管部门行使优先权决定三工作日内认证邮寄，保护委员会听证后十五工作日内终决，另将市镇提交项目按受理拒绝及地理分布等报年报 | 分开送达、听证及项目年报，排除邮程和合理开庭等待，不把十八日当总程序上限
theorem preservationClock (mail afterHearing accepted denied total : Nat) (mapped : Bool) :
    (mail ≤ 3 ∧ afterHearing ≤ 15 ∧ accepted+denied = total ∧ mapped) →
    mail+afterHearing ≤ 18 ∧ (mail+afterHearing = 18 → mail = 3 ∧ afterHearing = 15) ∧
      denied = total-accepted ∧ mapped := by grind

--@ 19675 19679 19680 | 有限期不开发契约虽免指定估价程序，保护限制土地的估值上限另须活跃合格用途，实施资助还需业主证明法定成效之一 | 固定两个不同制度组，估值依据61A，已取得184章31条限制，不将短期契约等同该限制，资助仍属裁量
theorem restrictedFarm (short active owner demonstrated : Bool) (assessment cap : Nat) :
    (short ∧ (active → assessment ≤ cap) ∧ owner ∧ ¬(owner ∧ demonstrated) ∧ assessment > cap) ↔
    short ∧ ¬active ∧ owner ∧ ¬demonstrated ∧ assessment > cap := by grind

--@ 19681 19682 | 关联农业贷款每笔不超五十万且全程限二千五百万，基金不得赤字，余量不足五十万时个人上限不再决定实际可贷上界 | 合资格项目、年满18岁本州农民且无动物饲养照护待决违规程序，期限至多4年，剩余额按未动用计划额度
theorem linkedLoan (previous proposed balance term : Nat) (h : previous ≤ 25000000) :
    (term ≤ 4 ∧ proposed ≤ 500000 ∧ previous+proposed ≤ 25000000 ∧ proposed ≤ balance) ↔
    term ≤ 4 ∧ proposed ≤ min 500000 (min (25000000-previous) balance) := by omega

--@ 19681 19682 19685 | 奶业推广与农业贷款余额均可跨年但不得互相填补各基金赤字，合计够不代表贷款基金够 | 无法定新划转，已满足贷款项目条件，奶业项目的收支专属其委员会
theorem separateBalances (loanBalance dairyBalance loanCost dairyCost : Nat) :
    (loanCost + dairyCost ≤ loanBalance+dairyBalance ∧ loanCost > loanBalance) ↔
    loanCost > loanBalance ∧ (loanCost-loanBalance) + dairyCost ≤ dairyBalance := by omega

--@ 19687 | 部门取得土地不保证公众通行，未达议会三分之二授权时仍有合格或初业农户购买且永久保护的途径 | 限章3第5A所列途径与本条出售路径，已满足其他条件，无另行开放协议
theorem farmDisposition (yes no : Nat) (qualified beginning permanent : Bool) :
    ((3*yes ≥ 2*(yes+no) ∨ (qualified ∨ beginning) ∧ permanent) ∧ yes < 2*no) ↔
    yes < 2*no ∧ permanent ∧ (qualified ∨ beginning) := by grind

--@ 19691 | 农业动物健康实习奖学金最多四年，未成年人须监护同意且毕业后三年服务与在学暑期义务并行，规定豁免仅及有关假期 | 固定公民、居民、教育与录取资格，合同约定，资金及竞争择优另核
theorem summerService (years : Nat) (minor consent service summer exempt : Bool) :
    (years ≤ 4 ∧ (minor → consent) ∧ service ∧ (summer ∨ exempt) ∧ ¬summer) ↔
    years ≤ 4 ∧ (¬minor ∨ consent) ∧ service ∧ exempt ∧ ¬summer := by grind

--@ 19670 19692 19693 | 农业委员会、马业咨询及食品政策理事会即便全年合计十一次，也只有6、1、4的分配同时达到三机构通常最低会次 | 按不同会议计，不计另行召集要求，食品会议公开
theorem agricultureMeetings (board equine food : Nat) (h : board+equine+food=11) :
    (board ≥ 6 ∧ equine ≥ 1 ∧ food ≥ 4) ↔ board=6 ∧ equine=1 ∧ food=4 := by omega


-- Banking, disability access and insurance supervision.

--@ 20771 20773 20776 20779 | 银行与保险两主管共同处理全署事务而保证分别为二万和一万，贷款监管副职另五千，合计三万五不能替代各自定额 | 固定三人分别就任，贷款副职任用获州长及参事会批准，担保人和批准机关合规
theorem threeBonds (bank insurance loans : Nat) (h : bank+insurance+loans = 35000) :
    (bank = 20000 ∧ insurance = 10000 ∧ loans = 5000) ↔
    bank = 2*insurance ∧ insurance = 2*loans := by omega

--@ 20774 20780 | 两主管同时失能，银行副职亦不在时由副职兼总法律顾问承接，保险第一副职不在则由资历最长副职承接 | 各初位替代人若可履职即优先，固定后备人员明确，未延伸至双重永久空缺
theorem secondLine (bankDeputy first general longest : Bool) :
    ((bankDeputy ∨ ¬bankDeputy ∧ general) ∧ (first ∨ ¬first ∧ longest) ∧ ¬bankDeputy ∧ ¬first) ↔
    general ∧ longest ∧ ¬bankDeputy ∧ ¬first := by grind

--@ 20775 | 银行消费者援助部门对监管范围外投诉可由主管认定适当予以协助，学生贷款监察专员协作共享不取决于是否选择协助 | 固定所需信息合法可共享，不推向公众披露
theorem complaintReferral (regulated appropriate share : Bool) :
    ((regulated ∨ appropriate) ∧ ¬regulated ∧ ¬share) ↔
    appropriate ∧ ¬regulated ∧ ¬share := by grind

--@ 20777 20778 | 小额贷款委员会由三名银行设立委员和另两人组成，固定新增席各服务一日且无其他州职，两名合计报酬6350分 | 列举三名州官不计这项日酬，新增一人代表劳工，开支另计，非许可人负担分摊结果
theorem loansPanel (first second : Nat) (h : first ≤ 1 ∧ second ≤ 1) :
    (3+first+second = 5 ↔ 3175*(first+second)=6350) ∧
    (3+first+second = 5 → first = 1 ∧ second = 1) := by omega

--@ 20780 20784 | 已生效的汽车保险上诉规则中指定听证官依法备案的命令是委员会最终决定，不能仅从非主管亲自听证机械推出三日内可再诉主管 | 2025年7月1日起文本，授权类别和批准已齐，比较两款文字要件，不判救济排他或司法审查权
theorem finalAndReview (days : Nat) (extended filed delegated : Bool) :
    (delegated ∧ filed ∧ ¬(days ≤ 3 ∨ extended)) ↔
      delegated ∧ filed ∧ 4 ≤ days ∧ ¬extended := by grind

def bureauLiable (date : Nat) (core dental : Bool) :=
  core ∨ (date ≥ 20250701 ∧ dental)

--@ 20781 20782 20795 | 2025年7月1日新增176E至7A分摊主体；7B应请提供个人资料的列举并未同步扩大；8L执行权限另含176F | core指175、176A、176B、176G任何一章牌照，dental仅作176E标识，不包括Medicaid，分摊属可征
theorem dentalAddition (core dental extraF : Bool) :
    ((bureauLiable 20250701 core dental ∧ ¬bureauLiable 20250630 core dental) ↔
      dental ∧ ¬core) ∧
    ((core ∨ dental ∨ extraF) ∧ ¬bureauLiable 20250701 core dental ↔
      extraF ∧ ¬core ∧ ¬dental) := by unfold bureauLiable;grind

--@ 20782 | Medicaid例外仅解除社会安全号码的绝对排除，不放开诊断或治疗资料，也不免必要最少原则 | 适用111M的请求，保密且非公共记录，未推例外下必能披露
theorem minimalData (medicaid minimal ssn diagnosis treatment : Bool) :
    (minimal ∧ ¬diagnosis ∧ ¬treatment ∧ (ssn → medicaid) ∧ ssn) ↔
    minimal ∧ ¬diagnosis ∧ ¬treatment ∧ medicaid ∧ ssn := by grind

--@ 20785 20786 20787 | 保险监管运营征费扣相关收入后最高二百万，四分之三全体和四分之一本州两池合计不变，欺诈索赔六十日回报与收到征费后三十日付款不同 | 费用按四的倍数整美元测池，固定10月1日以前认证，两通知同收，无个体权重推论
theorem insurancePools (quarter days : Nat) :
    (4*quarter ≤ 2000000 ∧ days ≤ 60 ∧ ¬(days ≤ 30)) ↔
    quarter ≤ 500000 ∧ 3*quarter+quarter ≤ 2000000 ∧ 31 ≤ days ∧ days ≤ 60 := by omega

--@ 20787 20788 20792 20793 | 评级局及医疗责任分析局收费明写通知日后三十天，运营收费从收件起，寿险维护费另按通知，通知即收时共同截止三十天 | 分别适用不同保险人，不把8J不明确的送达起点强行定为寄发，假设其通知同日完成
theorem assessmentLag (issue receive paid : Nat) (h : issue ≤ receive) :
    ((paid ≤ issue+30 ∧ paid ≤ receive+30) ↔ paid ≤ issue+30) ∧
    (issue = receive → (paid ≤ issue+30 ↔ paid ≤ receive+30)) ∧
    (issue < receive → issue+30 < receive+30) := by omega

--@ 20789 20666 | 保险车辆分摊未用款按文义抵该财年，公用事业分摊抵下财年，基础额分别1151542与1355145 | 固定仅各有一笔未用且不超基数，不含福利间接成本及另项，车年估实差另调
theorem carryTiming (auto utility : Nat) (h : auto ≤ 1151542 ∧ utility ≤ 1355145) :
    ((1151542-auto)+1355145) + (1151542+(1355145-utility)) =
    2*(1151542+1355145) - (auto+utility) ∧
    (1151542-auto=1151542 ↔ auto=0) := by omega

--@ 20790 | 车损估价师认定安全或排放任一可能不达标应撤验车证，重发须复检同时符合两方面 | 同一事实取初判与复检一致的两位简化比较，固定核准检验机构，不推初判等于实测
theorem sticker (unsafeVehicle emissionsFail : Bool) :
    (unsafeVehicle ∨ emissionsFail) ↔ ¬(¬unsafeVehicle ∧ ¬emissionsFail) := by grind

--@ 20791 20794 | 合格学生健康险可能例外于一般年度最低指引，仍属精神健康平价检查覆盖，通常至少四年一次 | c.15A §18学生计划，排除更频繁检查情形，仅测章26权限和时距
theorem studentParity (qualified licensed : Bool) (years : Nat) :
    ((qualified ∨ licensed) ∧ ¬(licensed ∧ ¬qualified) ∧ years ≥ 4) ↔
    qualified ∧ years ≥ 4 := by grind

def noParityFine (cause willful : Bool) (correctedAfter : Nat) :=
  (cause ∧ ¬willful) ∨ correctedAfter ≤ 30

--@ 20794 | 已确认平价违法且很可能造成拒绝服务，三十日内改正或有合理原因且非故意疏忽时禁罚，仍须要求补救 | 限8K(b)(c)，故意疏忽与原因均依主管认定，其他情况仅可能罚，不指定具体救济
theorem parityRemedy (cause willful likely : Bool) (elapsed : Nat) :
    ((likely ∧ noParityFine cause willful elapsed) ∧ elapsed > 30) ↔
    likely ∧ cause ∧ ¬willful ∧ elapsed ≥ 31 := by unfold noParityFine;grind

--@ 20794 | 平价单年度处罚按受影响人、产品线、日合计达一万单位时封顶百万，口头投诉补书面后九十日内须书面处置 | 已选择处罚且无免责，年度仅此案，单位数由逐项核定输入，投诉与违法起日分开
theorem parityLimit (units written decision : Nat) :
    (min (100*units) 1000000 = 1000000 ∧ written ≤ decision ∧ decision ≤ written+90) ↔
    units ≥ 10000 ∧ written ≤ decision ∧ decision-written ≤ 90 := by omega

def ableOnset (taxYear onset : Nat) := onset < (if taxYear ≥ 2026 then 46 else 26)
def ableAccount (taxYear onset : Nat) (stateDisability federalOther : Bool) :=
  stateDisability ∧ federalOther ∧ ableOnset taxYear onset

--@ 19324 | ABLE州残障定义不限定当前年龄，项目须符联邦条件，2026起发生年龄门变化新增恰是26至45岁发生且其他条件齐全者 | 日历税年对照，26 USC 529A(e)，岁数为发生时已满周年，盲或合格残障，其他资格固定，非自动开户
theorem ableAmendment (onset : Nat) (stateStatus federalOther : Bool) :
    (ableAccount 2026 onset stateStatus federalOther ∧ ¬ableAccount 2025 onset stateStatus federalOther) ↔
    stateStatus ∧ federalOther ∧ 26 ≤ onset ∧ onset ≤ 45 := by
  unfold ableAccount ableOnset; simp <;> grind

--@ 19324 | 对照错误的现龄门，同为46岁以上的现在申请者在46岁生日前发生残障仍可满足发生年龄门；将发生年龄误写成至多46恰多放46岁时发生者 | 仅2026日历税年年龄条件，其他条件固定，假设错误审查器，非断言州机关实际如此
theorem onsetNotCurrentAge (now onset : Nat) (h : onset ≤ now) :
    ((ableOnset 2026 onset ∧ ¬(now < 46)) ↔ onset ≤ 45 ∧ now ≥ 46) ∧
    ((onset ≤ 46 ∧ ¬ableOnset 2026 onset) ↔ onset = 46) ∧
    (now < 46 → ableOnset 2026 onset) := by unfold ableOnset; simp <;> omega


-- Financing instruments and student savings. Dollar examples omit federal tax treatment.

--@ 19300 19302 19334 | 一般可续票据权限下，预期收入债发行的票据含续期仍从原发行限五年，州非一般债务人 | 固定整月自发行日计，对照预期债票据，收入已具可用且未质押或为对应发债所得，票面限制另列
theorem renewals (original extension : Nat) (proceeds revenues pledged disclaimer : Bool) :
    (original+extension ≤ 60 ∧ (proceeds ∨ revenues ∧ ¬pledged) ∧ disclaimer ∧ pledged) ↔
    original ≤ 60 ∧ extension ≤ 60-original ∧ proceeds ∧ disclaimer ∧ pledged := by grind

--@ 19301 19304 19307 | 合格公司受托人可依信托协议保护持有人权利，决议或协议对某项执行权有限制时不能只按普遍诉权推导；款项仍限法定用途 | 固定已依法设信托且机构有受托权能，仅测试15条相应救济
theorem bondRemedy (trustee holder resolution agreement properUse : Bool) :
    ((trustee ∨ holder) ∧ ¬(¬resolution ∧ ¬agreement) ∧ properUse) ↔
    (trustee ∨ holder) ∧ (resolution ∨ agreement) ∧ properUse := by grind

--@ 19303 19331 19332 | 按期费用须顾及管理、其他质押收入不足的本息溢价、已定储备及服务审核成本，仍以章内已提供资金负担 | 同期各不重叠，储备可选择，若不存在填零，无额外应付款项
theorem revenueMargin (fee admin debt pledged reserve audit : Nat) :
    fee ≥ admin + (debt-pledged) + reserve + audit ↔
      admin + reserve + audit ≤ fee ∧ admin + debt + reserve + audit ≤ fee+pledged := by omega

--@ 19305 19306 | 州属院校参与基金收益可作机关其他合法用途，大学机会基金收益仍限储蓄与学费协议项目 | 限未质押收益且无信托附加限制，排除本金和其他预算
theorem earningsScope (lawful savings tuition : Bool) :
    (lawful ∧ ¬(lawful ∧ (savings ∨ tuition))) ↔
    lawful ∧ ¬savings ∧ ¬tuition := by grind

--@ 19308 19311 19325 | 章内再融资债券属于定义内债券，列举受信人得投资，州与地方对转让和出售利润免税 | 仅本章州内税，不把州普通债同一化，售款超过成本部分为演示利润
theorem exemptGain (cost sale : Nat) (refund ordinary trustee executor : Bool) :
    let bond := ordinary ∨ refund
    ((bond ∧ (trustee ∨ executor)) ∧ bond ∧ sale-cost > 0 ∧ ¬ordinary) ↔
    refund ∧ (trustee ∨ executor) ∧ sale > cost ∧ ¬ordinary := by grind

--@ 19309 19310 | 一般投资规则明示服从再融资第17(c)和专项债决议，超保险定存无足额抵押时只剩一年内到期且发行行高级长期债四最高等级路径 | 限第18条第六类合格银行，两个前置特别规则均未另定，等级从1起
theorem timeDeposit (months rank : Nat) (secured exceptionRule : Bool) (h : rank ≥ 1) :
    (¬exceptionRule ∧ (secured ∨ (months ≤ 12 ∧ rank ≤ 4)) ∧ ¬secured) ↔
    ¬exceptionRule ∧ ¬secured ∧ months ≤ 12 ∧ 1 ≤ rank ∧ rank < 5 := by grind

--@ 19314 19330 | 参与机构可做浮动利率教育贷款，补充贷款计划的专项拨款仍限合理必要开发与储备等担保安排 | 限已设计划，选择可调利率，未评价其他联邦费率约束
theorem programCosts (fund development reserves diversion : Nat) (participating variableRate fixedRate : Bool) :
    (participating ∧ (variableRate ∨ fixedRate) ∧ ¬fixedRate ∧ development+reserves+diversion ≤ fund ∧ diversion=0) ↔
    participating ∧ variableRate ∧ ¬fixedRate ∧ development ≤ fund ∧ reserves ≤ fund-development ∧ diversion=0 := by grind

--@ 19315 19317 | 债券发行可不遵守一般发行程序，不等于能省略另行完善收入担保优先权所需的融资声明及本条指引 | 同一收入，竞争权利后来完善，固定其余条件，不判其他优先权来源
theorem perfection (filed reference chapter general : Bool) (first later : Nat) :
    ((chapter ∨ general) ∧ ¬general ∧ ¬(filed ∧ reference ∧ first < later)) ↔
    chapter ∧ ¬general ∧ (¬filed ∨ ¬reference ∨ later ≤ first) := by grind

--@ 19316 | 教育融资机关普通职务行为赔偿限十万、诉期不逾三年，员工不协助仅在损及防御程度内另有共同责任 | 无故意违法或故意失信，固定可赔实际损失，排除惩罚性与判前利息，不作其他时效延长
theorem officialClaims (months loss : Nat) (cooperated prejudice : Bool) :
    (months ≤ 36 ∧ min loss 100000 = 100000 ∧ ¬(¬cooperated ∧ prejudice)) ↔
    months ≤ 36 ∧ loss ≥ 100000 ∧ (cooperated ∨ ¬prejudice) := by grind

--@ 19322 19332 19333 | 机构提供的贷款担保出资在本息已清或充分备付且满足决议与解除担保后依比例返还，不能一概作解散净余归州 | 机构原出资比1比2，可返还剩余为三的倍数，先行完成返还，非解散清算顺序结论
theorem institutionReturn (one two : Nat) (paid provided conditions released : Bool) :
    ((paid ∨ provided) ∧ conditions ∧ released ∧ 3*one=one+two) ↔
    (paid ∨ provided) ∧ conditions ∧ released ∧ two=2*one := by grind

--@ 19325 19327 19328 19329 | 获财政主管批准且可行的大学机会储蓄债须记载购买人与受益人，未到期且未提前赎回不能付本息 | 属州一般债务凭证这一分支，区分融资机关自身债券，不推提前赎回必准
theorem beneficiaryLedger (purchaser beneficiary matured redeemed pay : Bool) :
    ((purchaser ∧ beneficiary) ∧ (pay → matured ∨ redeemed) ∧ pay ∧ ¬matured) ↔
    purchaser ∧ beneficiary ∧ redeemed ∧ pay ∧ ¬matured := by grind


-- Economic development, transportation and intergovernmental finance.

--@ 21324 21328 21388 | 经济发展主管接受一般指定捐赠须批准并专户存放，信托基金按核定预期收入可缓解年中错配但年末不得负，港区贷款年度报告另按当年有无支出 | 三项流程分列，不把港区款混入信托基金，固定专户合规、准用用途、仅处理收入时差
theorem fiscalTiming (cash spending certified received : Nat) (approval portUse report : Bool) :
    (approval ∧ spending > cash ∧ spending ≤ cash+certified ∧ spending ≤ cash+received ∧
      (portUse → report) ∧ ¬report) ↔
    approval ∧ 0 < spending-cash ∧ spending-cash ≤ min certified received ∧ ¬portUse ∧ ¬report := by grind

--@ 21406 21407 21420 | 运输部门员工工资不得入资本支出除非作联邦项目州配套，财务计划与收支年报均须上网，二月一日资本报告及十月三十一日收支报告独立 | 固定同年有效月日编码，限部门自身，排除MBTA等，未假定网页发布另有相同截止
theorem transportFinance (capital statement : Nat) (wage matchFunds plan online : Bool) :
    (capital ≤ 201 ∧ statement ≤ 1031 ∧ (wage → matchFunds) ∧ plan ∧ online ∧ wage) ↔
    capital ≤ 201 ∧ statement ≤ 1031 ∧ matchFunds ∧ plan ∧ online ∧ wage := by grind

--@ 21408 21415 21479 | 收款属信托资金，原收费公路债尚在时须续守契约，终止立法若无足额备付不得生效 | 无其他未偿债券，单一承继债务，信托使用合规不等于足额备付
theorem turnpikeDebt (outstanding trustUse covenants provision : Bool) :
    (trustUse ∧ (outstanding → covenants) ∧ ¬(outstanding → provision)) ↔
    trustUse ∧ outstanding ∧ covenants ∧ ¬provision := by grind

--@ 21410 21469 | 两种法定公私合作模式均可征收，依6C章征收的私人地块只部分住宅使用也可由业主在腾退通知日起三十日内挂号书请延三个月 | 固定已征收、书面、挂号求回执，期限从上诉日起三个月，79章40条权利另核，不估作九十天
theorem mixedParcel (days : Nat) (financed ordinary residential whole registered : Bool) :
    ((financed ∨ ordinary) ∧ (whole ∨ residential) ∧ ¬whole ∧ days ≤ 30 ∧ registered) ↔
    (financed ∨ ordinary) ∧ residential ∧ ¬whole ∧ days < 31 ∧ registered := by grind

def ordinaryLease (years : Nat) (governor : Bool) :=
  years ≤ 99 ∧ (years ≥ 40 → governor)

--@ 21398 21412 21440 21441 | 波士顿延伸段常规地面及空权租期最多99年且40年起须州长批准，第15地块指定开发商空权特别路线可至198年 | 常规两案各自前提满足，特别交易公平价格、交通保留、区位及可负担房承诺等均齐，排除未决其他审批
theorem parcelFifteen (years : Nat) (governor : Bool) :
    (years ≤ 198 ∧ ¬ordinaryLease years governor) ↔
    (100 ≤ years ∧ years ≤ 198) ∨ (40 ≤ years ∧ years ≤ 99 ∧ ¬governor) := by
  unfold ordinaryLease;grind

--@ 21419 21440 21441 | 部门自身不负此项税，不意味着承租人免税，空权租赁承租人计建筑等而不含土地，地面租赁含两项 | 固定两案建筑价值相等且无其他改良，普通租赁，原课税条适用，未触发代税支付
theorem leaseValue (land structureValue : Nat) :
    ((land + structureValue) = structureValue ↔ land = 0) ∧
    (land+structureValue)-structureValue = land := by omega

--@ 21412 | 指定空权交易完成且资金不足时，机构认证已识别至少51840平方英尺可行项目的改行12%，不是与最高20%相加 | 固定政策范围内、正数收入、满足地点与其他前提，仅模型认证分支，用百分额等式避舍入
theorem housingShare (receipts transfer area : Nat) (h : receipts > 0)
    (a : area ≥ 51840) (certified : Bool) (c : certified) (p : 100*transfer = 12*receipts) :
    100*transfer < 20*receipts ∧ 100*transfer ≠ 32*receipts ∧ certified ∧ area ≥ 51840 := by grind

--@ 21398 21422 | 都市公路系统拟变收费结构至少两场听证均须提前三十日，会后各两周意见期均结束时距生效仍至少十六日 | 固定两场、合规地点及事先公开替代方案，日序忽略依法顺延
theorem tollNotice (first second effective : Nat) (h : first ≤ second) :
    (first+30 ≤ effective ∧ second+30 ≤ effective) ↔
    second+14+16 ≤ effective := by omega

--@ 21425 21464 21465 | 联邦示范项目专路受拨款约束，公私合作章另可接受联邦款或部门发债，不因能收款将该债视作州宪法意义的州债 | 固定项目同时符合两类目的，分开接受权限与可支出，未推免除其他拨款限制
theorem demonstration (federal appropriation issue stateDebt : Bool) :
    ((federal ∨ issue) ∧ ¬(federal ∧ appropriation) ∧ (issue → ¬stateDebt) ∧ federal) ↔
    federal ∧ ¬appropriation ∧ (¬issue ∨ ¬stateDebt) := by grind

--@ 21433 | 除雪超支入口自2025年7月1日起由已支四千万降至三千五百万，五千万负额上限不变，新获入口恰在中间区且满足余额条件 | 2025年9章7与138条，已获交通主管协商后批准，负额为拟支后当年最大值，计美元
theorem snowAmendment (spent negative : Nat) :
    ((spent ≥ 35000000 ∧ negative ≤ 50000000) ∧
      ¬(spent ≥ 40000000 ∧ negative ≤ 50000000)) ↔
    35000000 ≤ spent ∧ spent < 40000000 ∧ negative ≤ 50000000 := by omega

--@ 21433 | 城镇提交五年计划可解除跨年半额门，不能免五年用款，除非另获延期 | 固定市政道路项目合规，无其他收回事由，判断在五年期限外继续用款所需的单独许可
theorem cityCarry (carry allocation years : Nat) (outline waiver : Bool) :
    ((2*carry > allocation → outline) ∧ (years > 5 → waiver) ∧
      2*carry > allocation ∧ years > 5) ↔
    outline ∧ waiver ∧ 2*carry > allocation ∧ years ≥ 6 := by grind

--@ 21438 | 指令迁移公用设施获满意及时且符合设计标准后，仅迁移成本计最低一半，改良绝不计入 | 固定符合法定公路资金来源，美元整数，外包劳动条件另核
theorem utilityRelocation (cost betterment repayment : Nat) :
    (2*repayment ≥ cost ∧ ¬(2*repayment ≥ cost+betterment)) ↔
    cost ≤ 2*repayment ∧ 2*repayment-cost < betterment := by omega

-- County transfers; pre-existing rights and counterexamples to consolidation.

--@ 24313 24317 24318 | 登记机构雇员移交保留有效集体合同，符合32B团保资格或已保者的保险管辖在移转四个月后才变 | 固定Suffolk登记机构1999年7月1日转州，合同持续有效，以该日为零累计整月，未推过渡期断保
theorem insuranceTransition (months : Nat) (eligible insured agreement : Bool) :
    ((eligible ∨ insured) ∧ agreement ∧ ¬((eligible ∨ insured) ∧ months ≥ 4)) ↔
    (eligible ∨ insured) ∧ agreement ∧ months ≤ 3 := by grind

--@ 24320 24321 24322 | 撤县原退休者与移交在职者分流，Essex特定农技学院雇员保留地区制，亦不直接套一般地区管理规则 | 固定已转州在职且未退休，Essex排除除非明文，学院后继机关负担另核
theorem essexException (essex institute retired : Bool) (h : institute → essex) :
    ((retired ∨ institute) ∧ ¬retired ∧ ¬(¬essex)) ↔
    institute ∧ ¬retired := by grind

--@ 24324 | 普通地区章程委员会的加入途径含市议会兼行政长批准，或镇民会议、镇委员表决，毗邻也可 | 限(a)，非Hampshire特别规则，依法取得加入资格不等于已经签约
theorem contiguousTown (withinCounty contiguous city executive meeting selectmen : Bool) :
    ((withinCounty ∨ contiguous) ∧ ((city ∧ executive) ∨ meeting ∨ selectmen) ∧ ¬withinCounty ∧ ¬executive) ↔
    contiguous ∧ (meeting ∨ selectmen) ∧ ¬withinCounty ∧ ¬executive := by grind

--@ 24325 24326 24332 24333 | 财政行政主管规划、县财政主管协助移交，州承债扣资产的追偿差额不能把应即时分付各市镇的犬只专款无据再算一次 | 以依法核定总额为输入，反例假设专款已排除或已核算，仅测重复扣减，不决定法定分类及(e)分配
theorem recoveryDifference (liabilities assets earmark : Nat) (plan cooperate : Bool) :
    (plan ∧ cooperate ∧ liabilities-assets ≠ liabilities-(assets+earmark)) ↔
    plan ∧ cooperate ∧ liabilities > assets ∧ earmark > 0 := by grind

end MA.Agency64.Agency
#print axioms MA.Agency64.Agency.twoDepartures
#print axioms MA.Agency64.Agency.studentDelegation
#print axioms MA.Agency64.Agency.twoSchoolFunds
#print axioms MA.Agency64.Agency.invitation
#print axioms MA.Agency64.Agency.memorialLights
#print axioms MA.Agency64.Agency.twoActsSameNumber
#print axioms MA.Agency64.Agency.recognition
#print axioms MA.Agency64.Agency.licenseAndRelief
#print axioms MA.Agency64.Agency.annualReview
#print axioms MA.Agency64.Agency.cleanerWeek
#print axioms MA.Agency64.Agency.separateRooms
#print axioms MA.Agency64.Agency.collectionAccess
#print axioms MA.Agency64.Agency.permanentPortrait
#print axioms MA.Agency64.Agency.twoMuseums
#print axioms MA.Agency64.Agency.emergencyRepair
#print axioms MA.Agency64.Agency.accessAndGrounds
#print axioms MA.Agency64.Agency.vacantQuarter
#print axioms MA.Agency64.Agency.enforcementHire
#print axioms MA.Agency64.Agency.sealAndOriginal
#print axioms MA.Agency64.Agency.disposal
#print axioms MA.Agency64.Agency.justiceCertificate
#print axioms MA.Agency64.Agency.recordsOfficer
#print axioms MA.Agency64.Agency.registerException
#print axioms MA.Agency64.Agency.archivePrograms
#print axioms MA.Agency64.Agency.delegatesOnly
#print axioms MA.Agency64.Agency.commissionCalendar
#print axioms MA.Agency64.Agency.districtCap
#print axioms MA.Agency64.Agency.separateEditions
#print axioms MA.Agency64.Agency.libraryBundle
#print axioms MA.Agency64.Agency.reversion
#print axioms MA.Agency64.Agency.fundMigration
#print axioms MA.Agency64.Agency.eeoTransition
#print axioms MA.Agency64.Agency.heritageFunds
#print axioms MA.Agency64.Agency.recordedNotice
#print axioms MA.Agency64.Agency.twoThirtyDays
#print axioms MA.Agency64.Agency.siteAndSpecimen
#print axioms MA.Agency64.Agency.homesteadPlaque
#print axioms MA.Agency64.Agency.differentAudiences
#print axioms MA.Agency64.Agency.remainsHold
#print axioms MA.Agency64.Agency.burialPrivacy
#print axioms MA.Agency64.Agency.examinerSlate
#print axioms MA.Agency64.Agency.childNotification
#print axioms MA.Agency64.Agency.alternativeThresholds
#print axioms MA.Agency64.Agency.singleDriver
#print axioms MA.Agency64.Agency.retentionOverlap
#print axioms MA.Agency64.Agency.dualReports
#print axioms MA.Agency64.Agency.releaseSequence
#print axioms MA.Agency64.Agency.releaseCutoff
#print axioms MA.Agency64.Agency.dualNotices
#print axioms MA.Agency64.Agency.inquestProcess
#print axioms MA.Agency64.Agency.inquestAccess
#print axioms MA.Agency64.Agency.parishMembership
#print axioms MA.Agency64.Agency.refusedMeeting
#print axioms MA.Agency64.Agency.oathReplacement
#print axioms MA.Agency64.Agency.musicAppropriation
#print axioms MA.Agency64.Agency.applicationGap
#print axioms MA.Agency64.Agency.meetingHouseAssets
#print axioms MA.Agency64.Agency.pewAuction
#print axioms MA.Agency64.Agency.pewDeficiency
#print axioms MA.Agency64.Agency.oldPewElection
#print axioms MA.Agency64.Agency.wardenBallot
#print axioms MA.Agency64.Agency.conferenceConsent
#print axioms MA.Agency64.Agency.diocesanAssets
#print axioms MA.Agency64.Agency.churchNotice
#print axioms MA.Agency64.Agency.assetTransfer
#print axioms MA.Agency64.Agency.tenthSignature
#print axioms MA.Agency64.Agency.trustContinuity
#print axioms MA.Agency64.Agency.orthodoxCertificate
#print axioms MA.Agency64.Agency.quakerPortfolio
#print axioms MA.Agency64.Agency.trusteeVeto
#print axioms MA.Agency64.Agency.reportAndRemoval
#print axioms MA.Agency64.Agency.separateStanding
#print axioms MA.Agency64.Agency.solicitationProviso
#print axioms MA.Agency64.Agency.duesError
#print axioms MA.Agency64.Agency.veteransFee
#print axioms MA.Agency64.Agency.custodySwitch
#print axioms MA.Agency64.Agency.paidAdvertising
#print axioms MA.Agency64.Agency.recordsByAudience
#print axioms MA.Agency64.Agency.reciprocity
#print axioms MA.Agency64.Agency.civilMotion
#print axioms MA.Agency64.Agency.differentCaps
#print axioms MA.Agency64.Agency.enforcementWait
#print axioms MA.Agency64.Agency.nonprofitPool
#print axioms MA.Agency64.Agency.foundationTrust
#print axioms MA.Agency64.Agency.foundationAuthority
#print axioms MA.Agency64.Agency.twoAppointments
#print axioms MA.Agency64.Agency.replacementSite
#print axioms MA.Agency64.Agency.careThreshold
#print axioms MA.Agency64.Agency.januaryReports
#print axioms MA.Agency64.Agency.separateDefaults
#print axioms MA.Agency64.Agency.actingBond
#print axioms MA.Agency64.Agency.federalCustody
#print axioms MA.Agency64.Agency.receiptStillRequired
#print axioms MA.Agency64.Agency.pretrialTransfer
#print axioms MA.Agency64.Agency.distinctBurial
#print axioms MA.Agency64.Agency.hospitalCommitment
#print axioms MA.Agency64.Agency.invoiceSplit
#print axioms MA.Agency64.Agency.transportDuty
#print axioms MA.Agency64.Agency.writtenProposal
#print axioms MA.Agency64.Agency.uniforms
#print axioms MA.Agency64.Agency.hiringDisability
#print axioms MA.Agency64.Agency.hampshireTransfer
#print axioms MA.Agency64.Agency.registrySuccession
#print axioms MA.Agency64.Agency.inspectionInterval
#print axioms MA.Agency64.Agency.distinctRolls
#print axioms MA.Agency64.Agency.countyKeeper
#print axioms MA.Agency64.Agency.injurySupplement
#print axioms MA.Agency64.Agency.caretaker
#print axioms MA.Agency64.Agency.safetyMove
#print axioms MA.Agency64.Agency.suffolkSupplies
#print axioms MA.Agency64.Agency.immediateAdvance
#print axioms MA.Agency64.Agency.industrialFarm
#print axioms MA.Agency64.Agency.farmDebt
#print axioms MA.Agency64.Agency.lockupChoice
#print axioms MA.Agency64.Agency.yardSubstitute
#print axioms MA.Agency64.Agency.emergingAdult
#print axioms MA.Agency64.Agency.hearingMajorities
#print axioms MA.Agency64.Agency.substituteCeiling
#print axioms MA.Agency64.Agency.releaseExclusion
#print axioms MA.Agency64.Agency.releaseFloor
#print axioms MA.Agency64.Agency.creditCycle
#print axioms MA.Agency64.Agency.historicalSupervision
#print axioms MA.Agency64.Agency.compactAdult
#print axioms MA.Agency64.Agency.stateCouncil
#print axioms MA.Agency64.Agency.threeMajorities
#print axioms MA.Agency64.Agency.legislativeVeto
#print axioms MA.Agency64.Agency.emergencyRules
#print axioms MA.Agency64.Agency.accruedAssessment
#print axioms MA.Agency64.Agency.compactPriority
#print axioms MA.Agency64.Agency.separateFilings
#print axioms MA.Agency64.Agency.officersBonds
#print axioms MA.Agency64.Agency.taxAccess
#print axioms MA.Agency64.Agency.federalAudit
#print axioms MA.Agency64.Agency.localImpact
#print axioms MA.Agency64.Agency.fireBoard
#print axioms MA.Agency64.Agency.boardPay
#print axioms MA.Agency64.Agency.individualAccess
#print axioms MA.Agency64.Agency.costExemption
#print axioms MA.Agency64.Agency.penaltyRegions
#print axioms MA.Agency64.Agency.expungement
#print axioms MA.Agency64.Agency.independentProvider
#print axioms MA.Agency64.Agency.standardsStaff
#print axioms MA.Agency64.Agency.consumerFund
#print axioms MA.Agency64.Agency.supportDivision
#print axioms MA.Agency64.Agency.taxpayerClinic
#print axioms MA.Agency64.Agency.simultaneousReviews
#print axioms MA.Agency64.Agency.oppositeThirties
#print axioms MA.Agency64.Agency.classificationLimit
#print axioms MA.Agency64.Agency.enforcementQuota
#print axioms MA.Agency64.Agency.municipalOffer
#print axioms MA.Agency64.Agency.districtService
#print axioms MA.Agency64.Agency.separateLand
#print axioms MA.Agency64.Agency.agriculturalOffices
#print axioms MA.Agency64.Agency.farmlandHearing
#print axioms MA.Agency64.Agency.preservationClock
#print axioms MA.Agency64.Agency.restrictedFarm
#print axioms MA.Agency64.Agency.linkedLoan
#print axioms MA.Agency64.Agency.separateBalances
#print axioms MA.Agency64.Agency.farmDisposition
#print axioms MA.Agency64.Agency.summerService
#print axioms MA.Agency64.Agency.agricultureMeetings
#print axioms MA.Agency64.Agency.threeBonds
#print axioms MA.Agency64.Agency.secondLine
#print axioms MA.Agency64.Agency.complaintReferral
#print axioms MA.Agency64.Agency.loansPanel
#print axioms MA.Agency64.Agency.finalAndReview
#print axioms MA.Agency64.Agency.dentalAddition
#print axioms MA.Agency64.Agency.minimalData
#print axioms MA.Agency64.Agency.insurancePools
#print axioms MA.Agency64.Agency.assessmentLag
#print axioms MA.Agency64.Agency.carryTiming
#print axioms MA.Agency64.Agency.sticker
#print axioms MA.Agency64.Agency.studentParity
#print axioms MA.Agency64.Agency.parityRemedy
#print axioms MA.Agency64.Agency.parityLimit
#print axioms MA.Agency64.Agency.ableAmendment
#print axioms MA.Agency64.Agency.onsetNotCurrentAge
#print axioms MA.Agency64.Agency.renewals
#print axioms MA.Agency64.Agency.bondRemedy
#print axioms MA.Agency64.Agency.revenueMargin
#print axioms MA.Agency64.Agency.earningsScope
#print axioms MA.Agency64.Agency.exemptGain
#print axioms MA.Agency64.Agency.timeDeposit
#print axioms MA.Agency64.Agency.programCosts
#print axioms MA.Agency64.Agency.perfection
#print axioms MA.Agency64.Agency.officialClaims
#print axioms MA.Agency64.Agency.institutionReturn
#print axioms MA.Agency64.Agency.beneficiaryLedger
#print axioms MA.Agency64.Agency.fiscalTiming
#print axioms MA.Agency64.Agency.transportFinance
#print axioms MA.Agency64.Agency.turnpikeDebt
#print axioms MA.Agency64.Agency.mixedParcel
#print axioms MA.Agency64.Agency.parcelFifteen
#print axioms MA.Agency64.Agency.leaseValue
#print axioms MA.Agency64.Agency.housingShare
#print axioms MA.Agency64.Agency.tollNotice
#print axioms MA.Agency64.Agency.demonstration
#print axioms MA.Agency64.Agency.snowAmendment
#print axioms MA.Agency64.Agency.cityCarry
#print axioms MA.Agency64.Agency.utilityRelocation
#print axioms MA.Agency64.Agency.insuranceTransition
#print axioms MA.Agency64.Agency.essexException
#print axioms MA.Agency64.Agency.contiguousTown
#print axioms MA.Agency64.Agency.recoveryDifference

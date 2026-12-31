import Std
namespace MA.Statutes66.Statutes
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183B/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter185/Section21~2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter185C/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter185C/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section1-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section1-104
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-916
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter202/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter202/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter202/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter203/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter203A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter204/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter204/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter204/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter204/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter204/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter211F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter214/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter220/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter264/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section120F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section37D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter267A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section21B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter268B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10H
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10I
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10J
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section10K
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section12G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter269/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter271A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section21B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28E
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28F
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28G
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28H
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section28I
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section29B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section29C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section29D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section30D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section77C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section801~2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section97A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section99A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter274/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter280/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartV/TitleI/Chapter281/Section9


--@ 45328 45329 45330 | 1920年底重编不打断同文规定；旧有限期特别规定不因重编抵触提前截止 | 以1920-12-31后首日为零，旧条未另废且原定终止为右开端点，§2第二句仅旧法援引确已重订者
theorem temporaryCarry (day expiry : Nat) (inForce same conflicts : Bool) :
    let temporary := inForce ∧ day < expiry
    ((temporary ∨ same) ∧ ¬((temporary ∧ ¬conflicts) ∨ same) ↔
      inForce ∧ day < expiry ∧ conflicts ∧ ¬same) := by grind

--@ 45328 45332 45334 | 重编前既存民事案件与在途追罚均获保留，必要时适用新程序，旧遗嘱检验裁判上诉除外 | 同一时点前已存在的两案，假定程序有改变且有衔接必要，非一般未来修法规则
theorem continuingCases (year : Nat) (probateAppeal needed : Bool) :
    let legacy := year ≤ 1920
    (legacy ∧ needed ∧ ¬(legacy ∧ needed ∧ ¬probateAppeal) ↔
      year<1921 ∧ needed ∧ probateAppeal) := by grind

--@ 45333 45334 | 追罚未因重编消灭，较轻处罚的适用取决于裁判在废止后，仍有裁量 | 既已发生的罚责，旧法追罚诉在途，单一金额；时间原点取废止之时
theorem mitigationOption (oldFine reduced judgment : Nat) (applied : Bool) :
    let changed := if 0<judgment ∧ reduced<oldFine ∧ applied then reduced else oldFine
    (changed = oldFine ↔ judgment=0 ∨ oldFine≤reduced ∨ ¬applied) := by
  dsimp
  split <;> grind

--@ 45335 45336 | 旧职继续和在任薪酬保护并非同一条件，新任期规定阻止自动留任时也不能据此降低在任薪酬 | 切换时确在职且未撤职，假定继续履职，比较薪酬下限而不推固定新工资
theorem nonDiminution (oldPay proposed : Nat) (differentTenure : Bool) :
    (¬(¬differentTenure ∧ proposed<oldPay) ∧ max oldPay proposed ≠ proposed ↔
      differentTenure ∧ proposed<oldPay) := by grind

--@ 45337 | 遗嘱或遗产管理旧期间已起算且被缩短时，按旧期与依新期续算仅在两端之间相异 | 仅比较已届满，非此类的一般规则限同类期间，均从同一起算日
theorem estatesClock (elapsed old newLen : Nat) (shorter : newLen < old) :
    ((old≤elapsed ↔ newLen≤elapsed) ↔ elapsed<newLen ∨ old≤elapsed) := by omega

--@ 45309 45318 | 州名义侵权追回法定罚金能另委律师仍需检察官动议和款项至少部分不归州 | 有管辖权且无特别法，委任属裁量，受任人不能控案或向州领薪
theorem collectionCounsel (fine stateShare : Nat) (motion commonwealth : Bool) (cap : stateShare ≤ fine) :
    (commonwealth ∧ ¬(commonwealth ∧ motion ∧ stateShare < fine) ↔
     commonwealth ∧ (¬motion ∨ stateShare = fine)) := by grind

--@ 45317 45325 | 同期高院两类罚金总额不变，普通第90章交通罚款改为指定超速罚款改变地方和州分账，均在证明范围 | 每笔偶数金额，排除和解、其他分配，州份进公路基金，庭期证明取全额
theorem speedingSplit (traffic speed : Nat) :
    let city := 2*traffic+speed
    let certified := 2*traffic+2*speed
    (city+speed = certified ∧ (city=certified ↔ speed=0) ∧ (city=speed ↔ traffic=0)) := by omega

--@ 45326 45327 | Suffolk两类书记同月汇缴的第10日边界不同，后类扣依法准支款 | 分别取§8列明者与§9其余须向州报账者，正日序、无非工作日调整，均需宣誓核账
theorem suffolkTenth (day receipts spent : Nat) (paid : spent≤receipts) :
    (day≤10 ∧ ¬(day<10) ↔ day=10) ∧
    (day<10 ∧ receipts≠receipts-spent ↔ day≤9 ∧ 0<spent) := by omega

--@ 45314 45315 | 缴给监所的默认欠罚款按前三个月汇缴，首次跨年季度不含新收款 | 仅§14已合法收取，令上一年10至12月及当年1月各收一笔，1月1日宣誓逐人报
theorem quarterlyFines (oct nov dec jan : Nat) :
    (oct+nov+dec=nov+dec+jan ↔ oct=jan) ∧
    (oct+nov+dec<oct+nov+dec+jan ↔ jan≠0) := by omega

--@ 45310 45326 | §8列明法院证人服务费凭证签署可以是书记或所服务官员，不能误作双签 | 名称、案号、服务内容、金额均已列明，非其他法院
theorem witnessCertificate (listed clerk officer : Bool) :
    (listed ∧ (clerk ∨ officer) ∧ ¬(clerk ∧ officer) ↔ listed ∧ clerk≠officer) := by grind

--@ 45316 | 刑诉费用核准后三年内提出，地院书记另须报全部上次以来罚金和满一年未交费用 | 按月周年，已妥适认证，留存费只一笔，核计满36月当日
theorem clerkException (months retained : Nat) (clerk fines fees : Bool) :
    (months≤36 ∧ ¬(¬clerk ∨ (fines ∧ (retained<12 ∨ fees))) ↔
      months<37 ∧ clerk ∧ (¬fines ∨ (12≤retained ∧ ¬fees))) := by grind

--@ 45319 45320 45321 | 州负担刑案必要上诉副本费不等于可作惩罚性费用另征，被告失期另有过错及无正当理由门 | SJC法律问题、检方依法印制，不涉及缓刑或附条件撤诉
theorem prosecutionCosts (copies base : Nat) (intent negligent cause : Bool) :
    (copies+base>base ∧ ¬((intent ∨ negligent) ∧ ¬cause) ↔
     0<copies ∧ ((¬intent ∧ ¬negligent) ∨ cause)) := by grind

--@ 45322 | 特别费用以未缓期实际剩余的四分之一计算，只有非监禁型机动车罪及少年例外先行排除 | 罚金为四倍单位，无其他豁免，经济困难裁量另论，车辆罪是否可监禁按法定而非实判
theorem costBase (balance suspended : Nat) (vehicle jailable juvenile : Bool) :
    let amount := if (vehicle ∧ ¬jailable) ∨ juvenile then 0 else (4*balance)/4
    (amount=balance+suspended ↔ suspended=0 ∧ (balance=0 ∨ ((¬vehicle ∨ jailable) ∧ ¬juvenile))) := by
  dsimp
  split <;> grind

--@ 45322 45324 | 一般特别费与另项毒品分析费归属不同，不拨款也不把分析费转入一般基金 | 两项已分别核定，分析服务用款限已拨，按可用额度核算，不假定已支
theorem feeFunds (special analysis budget : Nat) :
    (special + min analysis budget = special + analysis ↔ analysis ≤ budget) ∧
    (special = special+analysis ↔ analysis=0) := by omega


--@ 45298 45299 45303 | 旧死刑程序中仅重罪谋杀不触发特定听证；陪审选择并非有加重情节即自动成立 | 仅历史反事实，Colon-Cruz排除此制度，非州现行授权；假定无放弃加重情节声明，认定均达法定标准且一致
theorem juryChoice (deliberate cruel aggravator outweigh choose : Bool) :
    let hearing := deliberate ∨ cruel
    let necessary := hearing ∧ aggravator ∧ outweigh
    let literal := necessary ∧ choose
    ((necessary ∧ ¬literal ↔ hearing ∧ aggravator ∧ outweigh ∧ ¬choose) ∧
     (¬deliberate ∧ ¬cruel → ¬literal)) := by grind

--@ 45298 45299 | 历史条文允许相关减轻材料不受通常准入限制，加重证据须审前告知且通常可采 | 假设双方分别提供相关资料，前者包括其他相关年龄情状，后者限§69(a)所列
theorem hearingAsymmetry (over75 ageRelevant prior ordinary : Bool) :
    ((over75 ∨ ageRelevant) ∧ ¬(prior ∧ ordinary) ↔
      ((over75 ∨ ageRelevant) ∧ ¬prior) ∨ ((over75 ∨ ageRelevant) ∧ ¬ordinary)) := by grind

--@ 45298 45303 | 仅陪审路径出现旧死刑风险的充要条件与上位法剔除 | 393 Mass.150，假设相同案情、认罪已获接受与陪审审判对照，联邦案件除外；判决后可执行参数取假
theorem pleaDisparity (eligible unanimous choice enforceable : Bool) :
    let risk := fun jury : Bool => jury ∧ eligible ∧ unanimous ∧ choice
    ((risk true ∧ ¬risk false ↔ eligible ∧ unanimous ∧ choice) ∧
     (((risk true ∧ enforceable) ↔ (risk false ∧ enforceable)) ↔ ¬enforceable ∨ ¬eligible ∨ ¬unanimous ∨ ¬choice)) := by grind

--@ 45304 45298 | 历史假设下任一复审瑕疵均触发撤销，重新听证和改判终身为两条路径，听证错误本身不撤定罪 | 限§71四项及§68末句，假设无其他定罪错误，非现行裁判指引
theorem sentenceReview (bias lacking balance excessive rehear : Bool) :
    let defect := bias ∨ lacking ∨ balance ∨ excessive
    ((defect ∧ rehear) ∨ (defect ∧ ¬rehear) ↔ defect) ∧
    (defect ∧ ¬bias ∧ ¬lacking ∧ ¬balance ↔ excessive ∧ ¬bias ∧ ¬lacking ∧ ¬balance) := by grind

--@ 45291 45292 | 历史文本中判前法院认定怀孕须暂不宣判，判后由州长及议会顾问认定而暂缓，机关不可替代 | 状态均未解除，分别只看法定阶段和认定，现行州死刑不可施行
theorem pregnancyStage (sentenced court council : Bool) :
    ((¬sentenced ∧ court) ∨ (sentenced ∧ council) ↔
      if sentenced then council = true else court = true) := by
  cases sentenced <;> simp

--@ 45292 45293 45294 | 历史缓期权有医疗、赦免调查和司法问题三路，后一路不以行政同意为门 | 已指定两名精神科医生完成法定医学审查，均为一定期间的裁量救济，限旧法
theorem reprieveBranches (medical pardon consent judicial : Bool) :
    let executive := consent ∧ (medical ∨ pardon)
    ((executive ∨ judicial) ∧ ¬executive ↔
     judicial ∧ (¬consent ∨ (¬medical ∧ ¬pardon))) := by grind

--@ 45286 45288 45295 | 旧文缓期撤销须给州长完整核证记录，与不得对一般公众预告的限制并行 | 仅历史文件与知情资格，比较另获主管许可的三名以内其他人员与无特殊身份者
theorem confidentialDocket (others : Nat) (revoked approval : Bool) :
    (revoked ∧ ¬(approval ∧ others≤3) ↔
     (revoked ∧ ¬approval) ∨ (revoked ∧ 4≤others)) := by grind

--@ 45296 45297 | 历史形式核验中的医学复核和法院回执互不替代 | 仅旧文并行职责，假设法院命令及令状同时具备，无现行州内执行前提
theorem distinctReturns (exam returnFiled : Bool) :
    ((exam ∨ returnFiled) ∧ ¬(exam ∧ returnFiled) ↔ exam≠returnFiled) ∧
    (¬exam → ¬(exam ∧ returnFiled)) := by grind

--@ 44822 44826 44827 | 同一合法扶养命令下，有财力或赚取能力且故意不履行只入普通档，民事案存在不阻追诉但禁止降低当前扶养额 | 限两条共同列举的第209C章及非婚生未成年，无跨州和遗弃；不叠加两罪
theorem orderSupport (cash earning willful : Bool) (before after fine : Nat) :
    let liability := willful ∧ (cash ∨ earning)
    ((liability ∧ fine ≤ 5000) ∧ ¬(liability ∧ fine ≤ 5000 ∧ before ≤ after) ↔
     willful ∧ (cash ∨ earning) ∧ fine ≤ 5000 ∧ after<before) := by grind

--@ 44826 44829 44842 | 亲子关系既无承认亦无裁判必须中止先确立；民事证据上限不独立取消中止 | §16转§7；涉嫌者同为父，§15明示承认或既判有终局性，仅论所举两种事由
theorem paternityStay (acknowledged adjudicated civilProof : Bool) :
    let concluded := acknowledged ∨ adjudicated
    ((civilProof ∨ concluded) ∧ ¬concluded ↔ civilProof ∧ ¬acknowledged ∧ ¬adjudicated) := by grind

--@ 44822 44826 44843 | 无抚养裁判与已失监护权即使并存也不消灭法定义务，令状不履行与离州分支仍须区分 | 未成年子女的父母、离州不作合理安排或故意不履行可履行的共同列举命令，限两支，不推自动有罪
theorem custodyBranches (order exitState lost : Bool) :
    let trigger := exitState ∨ order
    ((trigger ∧ ¬order ∧ lost) ↔ exitState ∧ ¬order ∧ lost) ∧
    ((trigger ∧ ¬lost) ∨ (trigger ∧ lost) ↔ trigger) := by grind

--@ 44827 44828 | 蓄意转移与知情收受资产适用隐匿条的罚金界，不能借跨州欠养万元上限覆盖 | 对比两罪各自罚金，隐匿令举209A，未分流；跨州不作合理安排
theorem supportAsset (fine : Nat) (sender receiver knowledge : Bool) :
    let liable := sender ∨ (receiver ∧ knowledge)
    ((liable ∧ fine≤10000 ∧ ¬(fine≤5000)) ↔
     (sender ∨ (knowledge ∧ receiver)) ∧ 5001≤fine ∧ fine<10001) := by grind

--@ 44827 | 维持就业与遵守扶养令是周末刑双条件，缓刑遵令分支不须该就业门 | 已定罪，限两项替代裁量可选性，非宣告必得
theorem weekendSupport (work obey : Bool) :
    ((obey ∧ ¬(work ∧ obey)) ↔ obey ∧ ¬work) ∧
    ((¬obey ∧ work) → ¬(work ∧ obey)) := by grind

--@ 44829 44834 44836 | 子女欠养与贫困父母案件的高院地域备选项不同，前者由§16扩至非婚生 | 假定同一被告异案均适格，被告独居，第一案无共同住所或配偶连接，仅比较两案对方父母的本县住所
theorem parentVenue (defendant coparent elder : Bool) :
    (((defendant ∨ coparent) ↔ (defendant ∨ elder)) ↔ defendant ∨ (coparent ↔ elder)) := by grind

--@ 44830 | 父母婚姻与子女身份或最佳利益可允许驳回，但禁止续诉另需最佳利益认证 | §15至18案，认证作为专门司法行为，婚姻一支固定身份获满足
theorem dismissalCertificate (marriage legitimate best certified : Bool) (valid : certified → best) :
    (((marriage ∧ legitimate) ∨ best) ∧ ¬certified ∧ ¬best ↔
      marriage ∧ legitimate ∧ ¬best) := by grind

--@ 44841 44829 44831 | 欠养具保到庭且现可执行民事令均遵守才失效；仅不具履行能力时不能单据欠付保留 | §15单一民事令，保金仅在实际没收或收回后可转付缓刑官供养儿童
theorem supportBond (appears able enforce complies : Bool) :
    let voidBond := appears ∧ ((able ∧ enforce) → complies)
    ((voidBond ∧ ¬complies) ↔ appears ∧ ¬complies ∧ (¬able ∨ ¬enforce)) := by grind

--@ 44831 44839 | 罚金转交和没收保证金用途不重合，只有前者明列入库供儿童家庭部门使用 | 已交给该部门，§15A罚金与§18没收款均已收取，法院裁量，各自可用金额范围
theorem probationMoneys (fine deposit requested : Nat) :
    (requested≤fine+deposit ∧ ¬(requested≤fine) ↔
      fine<requested ∧ requested-fine≤deposit) := by omega

--@ 44832 | 扶养令复审中两路可扩展保障不能误作合取，雇主一途成立未必还有其他合理成本来源 | 保障可及性已由法院认定，第二路指其他渠道，§119A合规另核
theorem supportPolicy (employer reasonable : Bool) :
    ((employer ∨ reasonable) ∧ ¬(employer ∧ reasonable) ↔
      (employer ∧ ¬reasonable) ∨ (reasonable ∧ ¬employer)) := by grind

--@ 44836 44837 | 贫困父母地院适格提出与审前命令被告同意分开，认罪或不争辩及定罪另开路径 | 固定适格地域，子女或福利部门投诉，无其他投诉人，§5转引效力另审，仅核授权文字
theorem destituteOrder (child agency consent plea conviction : Bool) :
    let standing := child ∨ agency
    (standing ∧ (consent ∨ plea ∨ conviction) ∧ ¬consent ↔
      (child ∨ agency) ∧ ¬consent ∧ (plea ∨ conviction)) := by grind

--@ 44838 | 困难残障者父母无理不养罚金与监禁可并处，罚金500以内不补正超两年 | 固定无理拒绝成立，仅核金额与月数双上界
theorem disabilitySupport (fine months : Nat) :
    (fine≤500 ∧ ¬(fine≤500 ∧ months≤24) ↔ fine≤500 ∧ 25≤months) := by omega

--@ 44846 44847 44849 | 事前帮助追究实体罪不依赖主犯已判；事后从犯另有帮助地管辖 | 已具各自实体要件，非共同起诉从犯罪路径，主犯法域与实体案发生县相同，事前帮助地点在外
theorem accessoryVenue (principalCounty aidCounty convicted : Bool) :
    ((principalCounty ∨ aidCounty) ∧ ¬principalCounty ↔ aidCounty ∧ ¬principalCounty) ∧
    ((principalCounty ∧ ¬(principalCounty ∧ convicted)) ↔ principalCounty ∧ ¬convicted) := by grind

--@ 44848 | 事后从犯亲属抗辩与限缩交叉询问互异，只有仅证关系时限制，伪证记录例外 | 已知且有逃避故意、法定亲属，伪证包括教唆伪证，未论其他证据规则
theorem familyImpeachment (family solely perjury : Bool) :
    let limited := family ∧ solely
    (limited ∧ ¬(limited ∧ ¬perjury) ↔ family ∧ solely ∧ perjury) := by grind

--@ 44850 44851 44852 | 非终身有期重罪恰十年时，未遂与共谋第二档边界分开，教唆第二第三档文字重叠 | 无专门刑罚及§30盗窃，单一目的与手段同档，按整年，未裁教唆两档优先
theorem tenYearOverlap (years : Nat) :
    ((5≤years ∧ 10≤years ∧ ¬(10<years)) ↔ years=10) ∧
    ((10≤years ∧ 5≤years) ↔ 10≤years) ∧
    ((5≤years ∧ ¬(10≤years)) ↔ 5≤years ∧ years≤9) := by omega

--@ 44851 | 共谋目的与手段取最高档而非仅看目的，一项手段越十年即升档 | 无特别法、无终身，三者均有限年重罪，恰十年不越线
theorem conspiracyMeans (objective first second : Nat) :
    (10 < max objective (max first second) ∧ ¬(10<objective) ↔
      objective≤10 ∧ (11≤first ∨ 11≤second)) := by omega


--@ 40826 40829 40833 | 馆藏定期借存定义若机械限为定期，使不定期终止通知分支失效；上下文读法精确补回不定期项 | 同一无赠意、非寄售普通借存，有无书约另定为参数。§1保留上下文例外，指定期间是否含约定不定期非本证明裁定
theorem indefiniteLoan (fixed ended overrideAgreement : Bool) :
    let notice := ¬fixed ∨ (fixed ∧ ended)
    let strict := fixed ∧ notice ∧ ¬overrideAgreement
    let contextual := notice ∧ ¬overrideAgreement
    ((contextual ∧ ¬strict ↔ ¬fixed ∧ ¬overrideAgreement) ∧
     ((strict ↔ contextual) ↔ fixed ∨ overrideAgreement)) := by grind

--@ 40827 40829 | 邮件回执于六十日内收到仍以投递为通知日；把起算挪至回执日会推迟无人回应领取的一年期 | 定期已满，无另约、无回应、无领取，挂号合式，取所计周年均365日，按周年后整日比较
theorem deliveredReceipt (delivery receipt day : Nat) (h : delivery ≤ receipt) :
    let valid := receipt≤60
    ((valid ∧ delivery+365<day) ∧ ¬(valid ∧ receipt+365<day) ↔
      valid ∧ delivery+365<day ∧ day≤receipt+365) ∧
    ((valid ∧ receipt+365<day) → delivery+365<day) := by grind

--@ 40827 | 必须两地公告时取两地最后一期较晚者，漏一地与日期错误分开 | 邮寄不合式且有地址记录，各地连续三周每周一次，weeks 表示已满足连续周数
theorem dualPublication (w1 w2 last1 last2 : Nat) :
    (3≤w1 ∧ ¬(3≤w1 ∧ 3≤w2 ∧ max last1 last2=last1) ↔
      3≤w1 ∧ (w2<3 ∨ last1<last2)) := by omega

--@ 40826 40828 | 已知有明确借期的借品构成危险且无法联系，三十日内必须处置可开授权，立即威胁另负事后通知 | 仅§3(a)(2)路线，非赠予或寄售，无可立即保全必要及第三支、无书约改写
theorem museumHazard (hazard immediate unreachable : Bool) (limit : Nat) :
    let canAct := hazard ∧ (immediate ∨ (unreachable ∧ limit≤30))
    ((canAct ∧ ¬immediate ↔ hazard ∧ ¬immediate ∧ unreachable ∧ limit<31) ∧
     (hazard ∧ immediate → canAct)) := by grind

--@ 40829 40831 | 无应答未领取周年后取得所有权与超过两年不得起诉是两种不同后果 | 固定有效通知，按月周年后比较，不适用书面合同另项阻却，未推定可胜诉
theorem museumDates (months : Nat) :
    ((12<months ∧ ¬(24<months)) ↔ 13≤months ∧ months≤24) ∧
    (24<months → 12<months) := by omega

--@ 40831 40832 | 未收法定通知而能证明馆已收合格权益通知者仍有特定回复救济，标的处分后转合理价值 | 资格人签署含伪证责任、物品可识别及权属文件齐备，§6(f)只越过(d)(e)
theorem interestRescue (received identifies docs signature disposed : Bool) :
    let special := ¬received ∧ identifies ∧ docs ∧ signature
    ((special ∧ disposed) ∨ (special ∧ ¬disposed) ↔ special) ∧
    (¬received ∧ identifies ∧ ¬special ↔ ¬received ∧ identifies ∧ (¬docs ∨ ¬signature)) := by grind

--@ 40832 40833 | 章内最短留存终点取十年和解散之早者，另有书面约定不被当然排除 | 只比较章内底线与另约较长假设，不推解散后履行人
theorem archiveFloor (dissolves term : Nat) :
    (max term (min 10 dissolves)>min 10 dissolves ↔
       10<term ∨ dissolves<term) := by omega

--@ 40877 | 照顾者教育授权不从属医疗监督门，医疗同意可走本州专业人员建议或监督 | 有效宣誓书且无另限，仅比章内权限
theorem caregiverAuthority (affidavit licensed supervision advice : Bool) :
    (affidavit ∧ ¬(affidavit ∧ licensed ∧ (supervision ∨ advice)) ↔
     affidavit ∧ (¬licensed ∨ (¬supervision ∧ ¬advice))) := by grind

--@ 40891 | 首任后一年内改任，继任保证后半年与原任命余期取长；原期末倒推六个月是交界 | 首任与保证同日，继任与保证同日，单位月，暂定所有利害方同意或已通知，宣誓及加入另审
theorem substituteBond (appointed filed : Nat) (recent : appointed≤12) (later : appointed≤filed) :
    (filed-appointed≤max 6 (12-appointed) ↔ filed≤max (appointed+6) 12) ∧
    (12<max (appointed+6) 12 ↔ 6<appointed) := by omega

--@ 40893 40894 | 从同一首任具保起，普通债权保护与管理费用保护相差五年 | 善意有偿已登记，无保留资产令、许可或已备案请求等例外，月周年后比较，非税费、遗赠等
theorem debtVsAdministration (months : Nat) :
    ((12<months ∧ ¬(6*12<months)) ↔ 12<months ∧ months-12≤60) ∧
    (6*12<months → 12<months) := by omega

--@ 40930 | 雇员信托可由任一方出资、收入或本金任一分配，两层均误作双重要求精确漏区 | 雇主为部分或全部雇员设立列举计划，仅核州永续限制，联邦优先另论
theorem benefitTrust (employer employee income principal : Bool) :
    let valid := (employer ∨ employee) ∧ (income ∨ principal)
    (valid ∧ ¬(employer ∧ employee ∧ income ∧ principal) ↔
      valid ∧ (employer≠employee ∨ income≠principal)) := by grind

--@ 41105 41123 | 为付债处分许可对据此取得产权有终局性，受托人另依通知及受益门请求放弃或有权不要求债权终局 | 固定合资格管理人，债权仍可争，比较许可已授与另一放弃授权可请求的分离
theorem independentRelease (sale title notice benefit : Bool) :
    let settled := sale ∧ title
    ((notice ∧ benefit) ∧ ¬settled ↔ notice ∧ benefit ∧ (¬sale ∨ ¬title)) ∧
    (settled ∧ ¬(notice ∧ benefit) ↔ sale ∧ title ∧ (¬notice ∨ ¬benefit)) := by grind

--@ 41118 41120 | 创设文书明禁解除时不依通常原则主张可解除，合法拒绝接受路径未随之消失 | 固定拒绝接受另有合法方式，只核§35保留，不把保留解释成新增授权
theorem appointmentRoutes (forbidden lawfulRelease lawfulDisclaimer : Bool) :
    (lawfulDisclaimer ∧ ¬(¬forbidden ∧ lawfulRelease) ↔
     lawfulDisclaimer ∧ (forbidden ∨ ¬lawfulRelease)) := by grind

--@ 40364 40946 41121 | 遗嘱检验与共同信托可分割句明设独立生效门，指定权可分割文字未重述此门 | 仅比较另一个适用场景的明示条件，不据沉默推定实际不可分或全部有效
theorem severabilityText (invalid different independent : Bool) :
    let common := invalid ∧ different ∧ independent
    let powers := invalid ∧ different
    ((powers ∧ ¬common ↔ invalid ∧ different ∧ ¬independent) ∧
     (common → powers)) := by grind

--@ 40362 40579 | 以遗嘱明定分摊优先实现遗愿，两个受益人等额指示仅在税额为零时与一比二默认相同 | 计税价值比例1比2，税额6倍单位，无§(i)等特别情形和罚息调整，§1-102为解释目的
theorem estateTaxShift (unit : Nat) (equalWill : Bool) :
    let a := if equalWill then 3*unit else 2*unit
    let b := if equalWill then 3*unit else 4*unit
    a+b=6*unit ∧ ((a=2*unit ∧ b=4*unit) ↔ ¬equalWill ∨ unit=0) := by
  cases equalWill <;> simp <;> omega

--@ 40794 40800 40801 | 被明确保留的外章不因笼统抵触废止句移除，且独立条款无效不当然波及保留句 | 仅比较第200A章内部协调，取§14列举对象例如128A §5A，无后法另改
theorem propertySaving (named inconsistent invalidElsewhere : Bool) :
    let repeal := inconsistent ∧ ¬named
    ((inconsistent ∧ ¬repeal ↔ inconsistent ∧ named) ∧
     (named ∧ invalidElsewhere → ¬repeal)) := by grind

--@ 40174 40288 40289 | 两部门副管理员均受§10限制，住房法院首席法官专属的调任法官权不随部门行政权共享 | 交叉c.211B §10(i)(ii)，仅部门内法官调任及书记办公室人员任命例外，不论上诉
theorem reservedAssignment (housingChief landDeputy housingDeputy clerkStaff : Bool) :
    let official := housingChief ∨ landDeputy ∨ housingDeputy
    (official ∧ ¬housingChief ∧ ¬(official ∧ ¬clerkStaff) ↔
      ¬housingChief ∧ (landDeputy ∨ housingDeputy) ∧ clerkStaff) := by grind

--@ 41659 | 量刑委员会三法官须含基层与高院，五名投票者肯定即可，不能按十五人过半重算 | 法官人选合式，波士顿市法院归基层，普通动议，排除特别多数，非表决六人不计
theorem sentencingPanel (lower upper yesVotes : Nat) (all : lower+upper=3) :
    ((0<lower ∧ 0<upper) ↔ lower=1 ∨ lower=2) ∧
    (5≤yesVotes ∧ ¬(9+6<2*yesVotes) ↔ 5≤yesVotes ∧ yesVotes≤7) := by omega

--@ 41660 41668 | 续资要求目标合规与评估，避免无根据量刑差异不排除正当个别化 | 仅核§2(4)目的及§4(a)(4)必要门；假定其他目标、标准和程序均满足
theorem programFunding (fair individual evaluated appropriation : Bool) :
    let goal := fair ∧ individual
    (goal ∧ ¬(goal ∧ evaluated ∧ appropriation) ↔
     fair ∧ individual ∧ (¬evaluated ∨ ¬appropriation)) := by grind

--@ 41663 41666 41667 | 缓刑服务按令可获或本人同意均可启用，仍不属于中间制裁；候审监督走本人同意路径 | 不属于§3判处者，分别固定适格服务，候审限§3A(b)，不扩到法院(a)路径
theorem separatePrograms (ordered available agrees fitsDefinition : Bool) :
    let supervision := (ordered ∧ available) ∨ agrees
    let pretrial := agrees
    let sanctions := fitsDefinition ∧ ¬supervision ∧ ¬pretrial
    ((supervision ∧ ¬pretrial ↔ ordered ∧ available ∧ ¬agrees) ∧
     ((fitsDefinition ∧ ¬sanctions) ↔ fitsDefinition ∧ ((ordered ∧ available) ∨ agrees)) ∧
     (pretrial → ¬sanctions)) := by grind

--@ 41666 | 拘押长官建议的两份异议各按本人收件十四日，统一起算的漏收区间 | 先后收到同一建议，分别有异议且书面提交，无日历顺延，听证可选，命令仍须本人同意
theorem objectionReceipts (first second filed : Nat) (filedAfter : second≤filed) :
    (filed-second≤14 ∧ ¬(filed-first≤14) ↔ first+15≤filed ∧ filed≤second+14) := by omega

--@ 41668 41670 | 州主任与县顾问会均收服务者报告，县会再报主任与委员会，两个回报间隔不同 | 已拨款，主任依法任命，取同年各月15日，不设前后报告具有法定因果顺序
theorem providerReports (optional : Nat) (limit : optional ≤ 4) :
    (8≤8+optional ∧ 8+optional≤12) ∧
    5-3=2 ∧ 11-8=3 ∧ (3+5=8 ∧ 8+5≠11) := by omega

--@ 42028 44445 44446 | 和平法官目睹扰乱且表明身份即排除不知职务托辞，拒协助沿用前条罚界 | 在场受合法命令捉拿且拒绝，§24最高五十或一个月，非要求书面令状
theorem peaceOfficer (known announced : Bool) (fine months : Nat) :
    let cap := (months=0 ∧ fine≤50) ∨ (fine=0 ∧ months≤1)
    ((known ∨ announced) ∧ cap ∧ ¬known ↔
      announced ∧ ¬known ∧ cap) := by grind


def specialAgency (participated recent pending : Bool) (peak : Nat) :=
  participated ∨ recent ∨ (pending ∧ 60<peak)

--@ 44502 44477 44484 | 州县市特别雇员以各自机关未决为唯一连接时，60变61天才改变范围，既往参与或近一年主管使变化消失 | 同构条合一验证，仅各条(a)(c)，政府直接重大利害、无其他例外，天数为任一连续365日中服务最大值
theorem serviceSixty (participated recent pending : Bool) :
    ((specialAgency participated recent pending 60 ↔ specialAgency participated recent pending 61) ↔
     participated ∨ recent ∨ ¬pending) := by unfold specialAgency; grind

--@ 44503 44478 44485 | 曾实质参与的离职代理限制不随一年届满消失；仅有末两年主管责任时低酬前镇法律顾问例外改变结果 | 同层级原机关前亲自知情代私人出面，前雇主实质利害；顾问年费整美元，排除特别合同协助例外
theorem formerCounsel (participated responsible : Bool) (months retainer : Nat) :
    let ordinary := participated ∨ (months < 12 ∧ responsible)
    let town := participated ∨ (months < 12 ∧ responsible ∧ 2000≤retainer)
    (ordinary ∧ ¬town ↔ ¬participated ∧ responsible ∧ months≤11 ∧ retainer≤1999) := by grind

--@ 44503 44510 | 离职一年内博彩与公用事业禁限活动不同，单纯持有利益不能代替新受雇或游说 | 取同一天数两种原任身份对比，前者参与特定博彩事务后新取得牌照持有者财务利益，后者受任内管辖公司，排除另罪
theorem industryExit (month : Nat) (hired lobbying acquired : Bool) :
    let game := month<12 ∧ (hired ∨ acquired)
    let utility := month<12 ∧ (hired ∨ lobbying)
    ((game ↔ utility) ↔ 12≤month ∨ hired ∨ (acquired ↔ lobbying)) := by grind

--@ 44504 44479 44486 | 同一任命链的财务冲突申报，市雇员获事先书面认定与州县向委员会同时报告的差别 | 限任命制、职责须参与、利益已明知，非银行例外，任命官认定符合实质标准；比较程序非判断责任
theorem conflictDisclosure (toAppointer determination commission : Bool) :
    let town := toAppointer ∧ determination
    let higher := town ∧ commission
    ((town ∧ ¬higher ↔ determination ∧ toAppointer ∧ ¬commission) ∧
     (higher → town)) := by grind

--@ 44507 44480 44488 | 三层公职合同股票不足百分之一和善意三十日内完整披露兼退出是两路；错把披露当充分漏掉的区间 | 只持公司股份，以万分点计，明知或应知、同级合同；善意且无其余列举豁免
theorem contractCure (points disclosure disposal : Nat) :
    let good := points<100 ∨ (disclosure≤30 ∧ disposal≤30)
    ((points<100 ∨ disclosure≤30) ∧ ¬good ↔
      100≤points ∧ disclosure<31 ∧ 31≤disposal) := by omega

--@ 44511 44481 44489 | 追加赔偿书面批准三路并列，县门等于州市两门交集，恰一人批准不能启动县路径 | 同一列举类违法分三个平行假设，已认定经济利益，刑事终局定罪或无罪裁判设为参数；仅为裁量启动门
theorem extraDamages (finalJudgment ag da : Bool) :
    let state := ¬finalJudgment ∧ ag
    let county := ¬finalJudgment ∧ ag ∧ da
    let city := ¬finalJudgment ∧ da
    ((county ↔ state ∧ city) ∧
     ((state ∨ city) ∧ ¬county ↔ ¬finalJudgment ∧ ag≠da)) := by grind

--@ 44481 44489 44511 | 基础赔偿五百下限与委员会二万五命令上限分开，超额可诉 | 正经济利益，单一基础赔偿无追加或第三人返还，非刑罚
theorem economicAdvantage (gain : Nat) :
    (max gain 500 > 25000 ↔ gain>25000) ∧
    (min 25000 (max gain 500)=gain ↔ 500≤gain ∧ gain≤25000) := by omega

--@ 44511 44489 | 实质影响政府行为时市级撤销另列行政裁决和机关请求，不能从州文径直移植 | 固定各自§8违规，比较撤销事由，不涉及无辜第三人或法院最终处理
theorem rescission (material finding request : Bool) :
    (material ∧ ¬(material ∧ finding ∧ request) ↔
      (material ∧ ¬finding) ∨ (material ∧ finding ∧ ¬request)) := by grind

--@ 44482 44490 44509 | 州县镇同一委员会任命本会在任成员受限，而镇事前年会批准构成专门例外 | 仅本会成员选任受该会监督职位，不扩及前任能否援例；前任普通期按完整三十日已届满
theorem selfAppointment (member town priorAnnual : Bool) (days : Nat) :
    let ordinary := member ∨ days<30
    let exception := member ∧ town ∧ priorAnnual
    ((ordinary ∧ ¬(ordinary ∧ ¬exception) ↔ exception) ∧
     (¬member → (ordinary ↔ days≤29))) := by grind

--@ 44491 44490 | 镇年会允许委员会任命不授权镇经理索要无日期辞呈，五百上限只属后者 | 同一职位确属镇经理管辖并由委员会成员任命，假定在任成员获年会预准且经理索函为先决条件
theorem resignationDemand (approved demand undated : Bool) (fine : Nat) :
    (approved ∧ demand ∧ undated ∧ ¬(fine≤500) ↔
      501≤fine ∧ approved ∧ undated ∧ demand) := by grind

--@ 44494 | 州办高校卸任民选学生受托人一年门与普通三年门差异，兼职及无酬另分 | 同校，学生例外限仍就读，按周年已过月数，非其他利益冲突规则
theorem trusteeDelay (months : Nat) (unpaid studying partTime : Bool) :
    let student := unpaid ∨ (studying ∧ partTime) ∨ 12≤months
    let other := unpaid ∨ 36≤months
    (student ∧ ¬other ↔ ¬unpaid ∧ months<36 ∧ (12≤months ∨ (studying ∧ partTime))) := by grind

--@ 44505 44512 | 依法须作实质影响财务的公职决定仍看相对公众效应，国会议员和全区选校董除外 | 州级初选提名或州选产生且在任，已知效果按同尺度，正负方向已作可比化
theorem officialInterest (effect general : Nat) (congress districtSchool : Bool) :
    let official := ¬congress ∧ ¬districtSchool
    (official ∧ ¬(effect≤general) ↔ effect>general ∧ ¬(congress ∨ districtSchool)) := by grind

--@ 44506 44495 | 亲属披露在应聘时即须书面作成，录用后明确公开义务不反向缩小填报人 | 直列关系或父母子女兄弟姐妹的配偶在州任职，公开限法律许可范围，未判未录用必保密
theorem applicantRecord (direct inLaw hired lawful : Bool) :
    let named := direct ∨ inLaw
    (named ∧ ¬(named ∧ hired ∧ lawful) ↔
      (named ∧ ¬hired) ∨ (named ∧ hired ∧ ¬lawful)) := by grind

--@ 44493 44495 | 表见偏私披露须按有无任命机关分流，书面默认可查不等于一律只交上级 | 仅(b)(3)推定排除，已完整书面揭示，不豁免实际财务冲突
theorem impartiality (appointed delivered published : Bool) :
    (((appointed ∧ delivered) ∨ (¬appointed ∧ published)) ∧ ¬published ↔
     appointed ∧ delivered ∧ ¬published) := by grind

--@ 44496 | 被起诉后停职限合法送达，终结时任何一项有罪均排除全案无罪恢复支 | 县市镇等适格职员，已作停职决定，亲交含律师，挂号限列举地点；恢复支含薪资和退休计年
theorem indictmentRemoval (hand registered concluded guiltyA guiltyB : Bool) :
    let restore := (hand ∨ registered) ∧ concluded ∧ ¬(guiltyA ∨ guiltyB)
    ((hand ∨ registered) ∧ concluded ∧ ¬guiltyA ∧ ¬restore ↔
      (hand ∨ registered) ∧ concluded ∧ ¬guiltyA ∧ guiltyB) := by grind

--@ 44498 44499 | 入职两项三十日初始要求后，六整周年按年摘要与两年培训相差三次 | 从同一初办日同步计算，首办另计，完成证明保存六年，非每人日历年度实际计划
theorem ethicsRefresh (years : Nat) :
    (1+years=1+years/2 ↔ years=0) ∧
    (years=6 → (1+years)-(1+years/2)=3) ∧
    ((1+years)-(1+years/2)=(years+1)/2) := by omega

--@ 44500 44498 | 高级职员入职与改任联络人起算日不同，联络变更三十日内另须书面通知 | 同一市镇职员，初次摘要签收与机构改任通知假设同日进行，已任后一段时期才改任
theorem liaisonChange (change filed : Nat) (later : change ≤ filed) :
    (filed-change≤30 ∧ ¬(filed≤30) ↔ 31≤filed ∧ filed≤change+30) := by omega

--@ 44476 44514 44492 | 镇律师按详实事实出具书面意见须在镇备案，不能代替委员会对申请人善意如实依从的刑事抗辩 | 限§22与§3(g)两路径，镇律师请求保密不等于意见保密；联邦法或其他抗辩不论
theorem ethicsOpinions (details commission current good accurate : Bool) :
    let defense := commission ∧ current ∧ good ∧ accurate
    (details ∧ ¬defense ↔ details ∧ (¬commission ∨ ¬current ∨ ¬good ∨ ¬accurate)) := by grind

--@ 44487 44501 | 腐败目的转移任何有价物与知情酬谢重大价值门不同，五十美元以下仍可过前者的价值门 | 单笔无合并且已按930 CMR 5.05估价，无合法职务及其他例外，分别假定主观要件，不把酬谢直接当贿赂
theorem bribeThreshold (value : Nat) :
    (0<value ∧ ¬(50≤value) ↔ 1≤value ∧ value≤49) ∧
    (49<value → 0<value) := by omega

--@ 44501 44517 44512 | 两笔均不足五十仍可能合并跨重大价值线；受限游说人向同户受养子女送礼无此门 | 一赠方一年窗口已决定合并、固定适格申报者及其子女，知情故意且无§5.09等豁免
theorem lobbyFamily (first second : Nat) (dependent resident : Bool) (h : first<50) (k : second<50) :
    let covered := dependent ∧ resident
    ((covered ∧ ¬(50≤first+second) ↔ covered ∧ first<50-second) ∧
     (50≤first+second → 0<first ∧ 0<second)) := by dsimp; constructor <;> grind

--@ 44508 | 竞争工程中可审保证形式但不能指定承保人，要求申请或提交资料即进入禁止范围 | 公共工程合约，均向同一指定公司要求，非投标人自选
theorem bidInsurance (application data purchase review : Bool) :
    let barred := application ∨ data ∨ purchase
    (barred ∧ review ∧ ¬purchase ↔ review ∧ ¬purchase ∧ (application ∨ data)) := by grind

--@ 44515 | 伦理调查转裁决的知悉五年与最后行为六年双界，以知悉迟一年为分水岭 | 假定已有合理根据及法定多数启动，按月周年、无中止或另定时效
theorem ethicsLimit (knowledge filing : Nat) (later : knowledge ≤ filing) :
    (filing-knowledge≤60 ∧ filing≤72 ↔ filing≤min (knowledge+60) 72) ∧
    (knowledge+60<72 ↔ knowledge<12) := by omega

--@ 44515 44518 44519 | 宣誓投诉与足够证据都能启动初查，向委员会依法提供信息受保护，不当然准许泄密 | 公职雇员，举报后遭报复威胁，另有违反初查保密的独立行为，非获准移送检方，罚金只核该项
theorem whistleblower (sworn evidence supplied breach : Bool) (fine : Nat) :
    ((sworn ∨ evidence) ∧ supplied ∧ breach ∧ ¬sworn ∧ fine≤1000 ↔
      evidence ∧ supplied ∧ breach ∧ ¬sworn ∧ fine<1001) := by grind


--@ 44034 44048 44053 | 两种叛国构成与知情隐匿不及时告知有别，单给州长或合格法官及时告知即排去后者的欠告知门 | 固定他人已犯、己知情且隐瞒；归附兼援助或发动战争才入§2终身刑文字，未核证据及联邦限制
theorem treasonNotice (war adhere aid governor judge : Bool) :
    let direct := war ∨ (adhere ∧ aid)
    ((¬direct ∧ ¬(governor ∨ judge)) ↔ ¬war ∧ (¬adhere ∨ ¬aid) ∧ ¬governor ∧ ¬judge) ∧
    ((governor ∨ judge) ∧ ¬(governor ∧ judge) ↔ governor≠judge) := by grind

--@ 44036 | 为私利募款穿列举组织制服联邦授权外另有组织或分部许可路径 | 特取第266章§70团体，非冒用政府身份，未判断有效性
theorem uniformException (profit federal parent unit : Bool) :
    (profit ∧ ¬federal ∧ ¬(profit ∧ ¬federal ∧ ¬(parent ∨ unit)) ↔
     profit ∧ ¬federal ∧ (parent ∨ unit)) := by grind

--@ 44037 44049 | 旧教育禁令定罪撤销须撤令，任职失格五年后仅可能酌除，未判刑不能代替撤销 | 历史文字比较，不断言有效，已因§11定罪并有禁令；申请、忠诚判断均为裁量路径要件
theorem restoredTeaching (vacated petition loyal : Bool) (years : Nat) :
    let optional := ¬vacated ∧ 5≤years ∧ petition ∧ loyal
    (¬(vacated ∧ optional)) ∧
    ((vacated ∨ optional) ↔ vacated ∨ (years>4 ∧ petition ∧ loyal)) := by grind

--@ 44041 | 师资互换中本校续薪不因异地服务当然消失，外国教师享有不相容宣誓豁免 | 两个联邦计划下任一合格安排，双方各由原校付薪，宣誓不相容另核
theorem exchangeTeacher (first second homeSalary incompatible : Bool) :
    let arrangement := (first ∨ second) ∧ homeSalary
    (arrangement ∧ ¬(arrangement ∧ incompatible) ↔
      homeSalary ∧ ¬incompatible ∧ (first ∨ second)) := by grind

--@ 44043 44044 44045 44051 | 按旧文字，一般三人组织定义不等于场馆条已有司法裁判，点名组织另列 | 仅历史范围，知情场馆负责人，未决期间不代入终局；不宣称禁令可执行
theorem organizationJudgment (members : Nat) (aim named adjudicated : Bool) :
    let designated := named ∨ (3≤members ∧ aim)
    let venue := named ∨ adjudicated
    (designated ∧ ¬venue ↔ 2<members ∧ aim ∧ ¬named ∧ ¬adjudicated) := by grind

--@ 44046 44047 44050 44052 | 旧组织程序的不可采排除及于会员、档案、捐赠三罪，不能以裁判事实替代各项知情 | 只比较§18末句，排除独立知情证据时的误扩张；另受联邦优先，非现行定罪
theorem associationEvidence (membership files contribution knowledge finding : Bool) :
    let act := membership ∨ files ∨ contribution
    ((act ∧ (knowledge ∨ finding)) ∧ ¬(act ∧ knowledge) ↔
     (membership ∨ files ∨ contribution) ∧ finding ∧ ¬knowledge) := by grind

--@ 44044 44047 44052 | Hood案件起诉所依的知情会员与捐赠两支均在先占门下截止 | 取判例认定联邦先占的该类起诉，固定被点名组织；不外推所有州内行为
theorem hoodPriority (member donor knows preempted : Bool) :
    let written := knows ∧ (member ∨ donor)
    ((written ↔ (written ∧ ¬preempted)) ↔
      ¬knows ∨ (¬member ∧ ¬donor) ∨ ¬preempted) := by grind

--@ 44046 | 旧文法院通知挂号提前十四日与连续两周刊登不能替代，司法上诉中另停效 | 特取已知负责人，刊登周数按连续每周一次，未评估合宪性
theorem orderOfNotice (days weeks : Nat) (appeal : Bool) :
    (days≥14 ∧ weeks≥2 ∧ ¬(days≥14 ∧ weeks≥2 ∧ ¬appeal) ↔
     days>13 ∧ weeks>1 ∧ appeal) := by grind

--@ 44055 44056 | 广告吸睛附着视同在旗上，珠宝例外另要求无广告联系且非广告用途 | 限美国旗且旗面无其他标记，非纯信息出版物；只对照文本，Goguen另排除含糊侮蔑条款
theorem flagJewelry (attached connected advertises : Bool) (implies : attached → connected) :
    let exception := ¬connected ∧ ¬advertises
    (¬exception ∧ ¬attached ↔ ¬attached ∧ (connected ∨ advertises)) ∧
    (attached → ¬exception) := by grind

--@ 44057 44058 | 认可外宾并有州长公告也未将公立学校外墙纳入例外；附字展示与建筑位置门分开 | 和平外国，比较纯文字，固定合格外交官来访，未指控观点表达违法
theorem foreignFlag (school proclaimed writing : Bool) :
    let locationBar := school ∨ ¬proclaimed
    (locationBar ∧ proclaimed ∧ ¬writing ↔ school ∧ proclaimed ∧ ¬writing) := by grind

--@ 44059 | 按州文完整独立无增饰也不当然排除特殊用途分支 | 仅公共场所，取列举用途，不核实际表演或效力
theorem ceremonialUse (whole standalone plain specialUse : Bool) :
    let separate := whole ∧ standalone ∧ plain
    ((¬separate ∨ specialUse) ∧ separate ↔ whole ∧ standalone ∧ plain ∧ specialUse) := by grind

--@ 44062 44162 | 州内预约居民出州斗殴条的州监上限与州内一般预约斗殴不同，罚金上限相同 | 两地分别取独立案件，排除合法体育例外；非两罪并罚
theorem arrangedContest (months fine : Nat) :
    (months≤120 ∧ ¬(months≤60) ∧ fine≤5000 ↔
     61≤months ∧ months≤120 ∧ fine<5001) := by omega

--@ 44109 44144 | 未满十六特定罪控不得无认定续办或存案，旧终身社区假释起点另取三事件最早 | 仅历史起点，假定§45当年适用无§275例外，Cole已否定终身监管制度；不类推处置禁令
theorem ageAndDisposition (age prison probation center : Nat) :
    let starts := min prison (min probation center)
    (age<16 ∧ starts<prison ↔ age≤15 ∧ (probation<prison ∨ center<prison)) := by omega

--@ 44116 | 恶意指控威胁中仅图迫使他人违意行事也可满足法定目的，未取得金钱非当然缺项 | 所列通信方式和威胁已具，只审目的，不据一般压力推罪
theorem extortionPurpose (money advantage compulsion : Bool) :
    ((money ∨ advantage ∨ compulsion) ∧ ¬(money ∨ advantage) ↔
      compulsion ∧ ¬money ∧ ¬advantage) := by grind

--@ 44138 | 管理或控制训练的严重伤害门分为重大死亡风险、全残和持续功能损失或重损 | 前置意志及因果均具备，仅第三支读取持续期间，不裁断全残持续期
theorem trainingInjury (risk disabled loss impaired extended : Bool) :
    let severe := risk ∨ disabled ∨ ((loss ∨ impaired) ∧ extended)
    (severe ∧ ¬extended ↔ (risk ∨ disabled) ∧ ¬extended) := by grind

--@ 44145 | 无罪后本条分配阻却消退但独立民事优势证据路径仍可能阻却，无罪不等于必可获益 | 限故意重罪杀人案件的遗产利益，转c.190B §2-803(g)，利害人声请及法院肯定认定另需，未裁两法冲突
theorem slayerAcquittal (acquitted petition civilFinding : Bool) :
    let permittedHere := acquitted
    let notExcluded := permittedHere ∧ ¬(petition ∧ civilFinding)
    ((permittedHere ↔ notExcluded) ↔ ¬acquitted ∨ ¬petition ∨ ¬civilFinding) := by grind

--@ 44145 | 已登记备忘录仍不得剥夺此前已付公平对价的第三人 | 非被告及继承受遗赠者，时间严格先于，同刻顺序未决，仅核§46保护
theorem estateRecording (paid recorded judgment : Nat) (fair : Bool) :
    let reached := recorded≤judgment ∧ ¬(fair ∧ paid<recorded)
    (recorded≤judgment ∧ ¬reached ↔ fair ∧ paid<recorded ∧ recorded≤judgment) := by grind

--@ 44146 | 列举罪缓刑逐人审查，文字自动定位与Feliz个别合理性加Rodriguez事前听证门的精确差集 | 只核指定GPS前提，不以通过门推必须下令，另有合法依据或既判问题不计
theorem reviewBeforeMonitoring (listed probation hearing reasonable : Bool) :
    let literal := listed ∧ probation
    let survives := literal ∧ hearing ∧ reasonable
    (literal ∧ ¬survives ↔ listed ∧ probation ∧ (¬hearing ∨ ¬reasonable)) ∧
    ((literal ↔ survives) ↔ ¬listed ∨ ¬probation ∨ (hearing ∧ reasonable)) := by grind

--@ 44146 | 同一合格家庭中本人或家属或被扶养人重大困难均可开启费用减免裁量 | 假定个别化裁判已合法施加，比较仅检查本人的错误路径
theorem monitoringWaiver (self family dependent : Bool) :
    ((self ∨ family ∨ dependent) ∧ ¬self ↔
      ¬self ∧ (family ∨ dependent)) := by grind

--@ 44158 44091 | 视为武装不替代§15E实际发射法定枪械的行为要件 | 只看法定装置持有与暴力犯罪的拟制，不论该罪其他加重
theorem deemedArmed (device violent discharge : Bool) :
    ((device ∧ violent) ∧ ¬(violent ∧ discharge) ↔
     device ∧ violent ∧ ¬discharge) := by grind

--@ 44205 | 初始明知无权与后来才明知而不停用为两个入口；认证限制通知本身不填充明知事实 | 未经授权前提，纯构成逻辑，不推定任何真实系统访问权限
theorem accessTiming (knew later terminated : Bool) :
    ((knew ∨ (later ∧ ¬terminated)) ∧ ¬knew ↔
     ¬knew ∧ later ∧ ¬terminated) ∧
    (terminated → ((knew ∨ (later ∧ ¬terminated)) ↔ knew)) := by grind

--@ 44224 44225 | 两类财产保护的受益人不同，实际损害可高于罚金，救生设施定罪信息人取已付罚金一半 | 鸽床非本人合法占地，设施非预期使用人，固定其他要件均成立，后者罚款正偶数
theorem actualAndShare (damage halfFine : Nat) (limit : 2*halfFine≤200) :
    (2*halfFine)/2 ≤ 100 ∧ (damage > 20 ∧ damage ≤ halfFine ↔
      21≤damage ∧ 2*damage≤2*halfFine) := by omega

--@ 44236 44308 | 多车钥匙交易的合理理由与持有罪中的实际盗窃意图不能互换 | 分别固定明知持有与销售两案，交易用途不限盗窃，未推断具体工具
theorem intentStandards (knows reason theft : Bool) :
    (((knows ∨ reason) ∧ ¬theft) ∨ (theft ∧ ¬(knows ∨ reason)) ↔
     (knows=true ∨ reason=true) ≠ (theft=true)) := by grind

--@ 44251 | 记录保管人陈述对有管辖权警员构成合理根据，暂扣仍另看时间和方式 | 明确陈述有§145违反，保管人亦有合理根据，非必捕
theorem archivalDetention (statement authorized manner time : Bool) :
    (statement ∧ authorized ∧ ¬(manner ∧ time) ↔
      authorized ∧ statement ∧ (¬time ∨ ¬manner)) := by grind

--@ 44252 | 商业垃圾容器排除家庭污水物质，权利人或合法控制者同意均可排除无同意门 | 固定故意无权倾倒的处置物、他人商业容器
theorem commercialWaste (sewage owner control : Bool) :
    (¬sewage ∧ ¬owner ∧ ¬(¬sewage ∧ ¬(owner ∨ control)) ↔
     control ∧ ¬sewage ∧ ¬owner) := by grind

--@ 44256 44260 44263 | 夜间入楼重罪意图支与无破门虚假借口入宅支分离，后者也可由入内后盗窃触发 | 固定住宅建筑、夜间、虚假借口、无人被吓，§20限楼内实际窃取，排除保险柜分支
theorem premisesBranches (breakIn intent stolen : Bool) :
    let first := breakIn ∧ intent
    let second := ¬breakIn ∧ (intent ∨ stolen)
    (¬(first ∧ second)) ∧ ((first ∨ second) ∧ ¬stolen ↔ intent ∧ ¬stolen) ∧
    (second ∧ ¬intent ↔ ¬breakIn ∧ stolen ∧ ¬intent) := by grind

--@ 44290 | 三处住宅触发模式档，自然人与其他实体罚金比仍十倍 | 每处适格一至四户，固定§(b)故意违反，§(c)实体合规仅供量刑酌减；按不同住宅数而非申请次数
theorem fraudPattern (properties : Nat) :
    let individual := if 3≤properties then 50000 else 10000
    let entity := if 3≤properties then 500000 else 100000
    entity=10*individual ∧ (individual>10000 ↔ properties≥3) := by dsimp; split <;> omega

--@ 44296 | 公用事业信息条开头的意图或知情与末句发布定义的意图门对读 | 固定向至少一人传达且无他项，假定目的相同；仅识别字面合并后差异，不作扩大解释
theorem communicationDefinition (intent knows : Bool) (audience : Nat) :
    ((0<audience ∧ (intent ∨ knows)) ∧ ¬(0<audience ∧ intent ∧ (intent ∨ knows)) ↔
     1≤audience ∧ ¬intent ∧ knows) := by grind

--@ 44300 44336 | 遗嘱披露排除与财产账册可采文字有别，后者只及§65至67案的实际或有权接触 | 两独立审判，同一抽象取证档案，前者限定191章§14不利使用，非一般采纳规则
theorem propertyEvidence (disclosed access entitled : Bool) :
    ((access ∨ entitled) ∧ disclosed ∧ ¬access ↔
      entitled ∧ disclosed ∧ ¬access) := by grind

--@ 44326 | 初次收受赃物足额赔还后禁州监，已返还部分扣除，全部返还后余值为零 | 须§60首次定罪且原盗为简单窃取，金额为未返还余值
theorem receivingRestitution (restored total restitution : Nat) (valid : restored ≤ total) :
    (total-restored ≤ restitution ↔ total ≤ restored+restitution) ∧
    (restored=total → total-restored=0) := by omega

--@ 44358 44359 | 知道土地负担的披露须早于对价支付，查封出售另需欺诈意图 | 另假定查封同时为已知负担，交易已完成，披露若有只在支付与过户同刻，比较漏告知分支
theorem landNotice (told intent : Bool) (paid announced : Nat) :
    ((¬told ∨ paid≤announced) ∧ ¬(¬told ∧ intent) ↔
     (¬told ∧ ¬intent) ∨ (told ∧ paid≤announced)) := by grind


--@ 44318 44326 | 仅看两条对州监处罚的限制，普通赃物案返还及赔还合计达全额时即与受托欺诈条区分 | 各案已符合要件，收赃案§60初犯且所涉为简单盗窃，排除其他特别法
theorem prisonDifference (paid returned value years : Nat) (cap : returned ≤ value) :
    let fiduciary := 0<years ∧ years≤10
    let barred := value-returned ≤ paid
    (fiduciary ∧ barred ↔ 1≤years ∧ years≤10 ∧ value≤returned+paid) := by omega

--@ 44306 | 持证且依法佩圈为擅摘条共同前提，六个月及百元可并 | 固定不当移除，月数金额分别核，非实际量刑
theorem collarFine (licensed collared : Bool) (months fine : Nat) :
    let dog := licensed ∧ collared
    (dog ∧ ¬(dog ∧ months≤6 ∧ fine≤100) ↔
       licensed ∧ collared ∧ (7≤months ∨ 101≤fine)) := by grind

--@ 44360 | 抵押动产欺诈移转与出租等动产违法售酒用途为替代支，不以抵押一支囊括后者 | 分别预设专门故意及非法使用，非解释抵押人同意条
theorem chattelPurpose (mortgage leased fraud unlawful : Bool) :
    ((mortgage ∧ fraud) ∨ ((mortgage ∨ leased) ∧ unlawful)) ∧ ¬mortgage ↔
     leased ∧ unlawful ∧ ¬mortgage := by grind

--@ 44389 44397 44406 | 票据及硬币对应条的罚金加拘禁支不可拆开，仿票广告则有独立罚金支 | 分别已定罪，不描述器具，排除州监选项，只比正额罚金与拘禁的组合文字
theorem counterfeitOptions (fine months : Nat) (positive : fine>0) :
    let combined := fine≤1000 ∧ 0<months ∧ months≤24
    let ad := fine≤50 ∧ months=0
    (¬(combined ∧ ad)) ∧ (ad → fine≤1000 ∧ months≤24 ∧ ¬combined) ∧
    (combined → fine+months≥2) := by grind

--@ 44407 44411 44461 | 土地法院真印无权加盖与市镇印记另需冒充公信意图，转用伪文另需知情及致害或欺诈 | 三种独立构成对读，固定相应行为，非一个案必同时适用
theorem sealIntent (unauthorized appearance knows harm fraud : Bool) :
    let town := unauthorized ∧ appearance
    let utter := knows ∧ (harm ∨ fraud)
    (unauthorized ∧ ¬town ∧ ¬utter ↔
      unauthorized ∧ ¬appearance ∧ (¬knows ∨ (¬harm ∧ ¬fraud))) := by grind

--@ 44416 44418 | 银行以外符合定义的保险人亦可入报告门；联邦安排不再允许并有州检请求双条件 | 仅核该条后备义务，非断言FinCEN现已停止，法定应报种类已定，不涉及自愿通报
theorem financialReports (bank insurer unavailable request : Bool) :
    ((bank ∨ insurer) ∧ unavailable ∧ request ∧ ¬(bank ∧ request) ↔
      insurer ∧ unavailable ∧ request ∧ ¬bank) := by grind

--@ 44419 44668 | 两没收条均要求直接所得，前者限定§2，后者用整章，直接性缺失时转引程序不扩张范围 | 独立比较两条触发事实，均转94C §47(b)至(j)，不假定有其他可没收依据
theorem proceedsScope (direct laundering enterprise : Bool) :
    (((direct ∧ laundering) ↔ (direct ∧ enterprise)) ↔
      ¬direct ∨ (laundering ↔ enterprise)) := by grind

--@ 44666 | 三次关联非孤立行为，末次距另一次五年内即可，不要求首末均在五年 | 仅三次、末次在生效后，按月周年，符合企业犯罪定义，未论第2条其他要件
theorem enterpriseSpan (first middle last : Nat) (h : first≤middle) (g : middle≤last) :
    ((last-first≤60 ∨ last-middle≤60) ↔ last-middle≤60) ∧
    ((last-first≤60 ∨ last-middle≤60) ∧ ¬(last-first≤60) ↔
     first+60<last ∧ last≤middle+60) := by omega

--@ 44441 44452 | 访谈同意门与狱警违反规章允许访问不同，许可来源不足不能等同守规 | 狱内普通交谈，仅看§30无许可及§21容许违章探视，不计扰乱或另种行为
theorem prisonPermission (permit staff ruleViolated : Bool) :
    ((staff ∧ ruleViolated) ∧ ¬(¬permit) ↔ staff ∧ ruleViolated ∧ permit) ∧
    (¬permit ∧ ¬(staff ∧ ruleViolated) ↔ ¬permit ∧ (¬staff ∨ ¬ruleViolated)) := by grind

--@ 44442 | 矫正机构受雇人与承包者同受约束，直接监管的另一支不取决于该机构监禁身份，表面同意不排除 | 所列行为与职务或合同有法定关联，固定在外发生，未论监管外案
theorem custodialCapacity (contract staff confined direct purported : Bool) :
    let scope := (contract ∨ staff) ∧ (confined ∨ direct)
    (scope ∧ ¬confined ∧ ¬(scope ∧ ¬purported) ↔
      (contract ∨ staff) ∧ direct ∧ ¬confined ∧ purported) := by grind

--@ 44454 44547 44548 | 公路求助箱与无正当原因虚报火警及故意明知向警察虚报犯罪三支罚金同界，警用信号箱支交集仅五百 | 分别认定违法，核罚金区间，不推拘禁并用
theorem alarmFines (fine : Nat) :
    ((100≤fine ∧ fine≤500) ∧ (500≤fine ∧ fine≤1000) ↔ fine=500) ∧
    (100≤fine ∧ fine≤500 ∧ ¬(500≤fine ∧ fine≤1000) ↔ 100≤fine ∧ fine<500) := by omega

--@ 44522 44543 | 两项特定定罪的没收后处理不同，书面法院令后依法转送与必须销毁要区分 | 对照§10A与§12D(c)明示，非一般处置建议，主管在后一支有处置裁量
theorem confiscationOrder (first second written : Bool) :
    let forward := (first ∨ second) ∧ written
    let mandatory := first ∧ written
    (forward ∧ ¬mandatory ↔ second ∧ written ∧ ¬first) := by grind

--@ 44524 44525 | §10D重罪未遂亦触发，州监与地方区间在两年半相交，§10C最高七年不是§10D上界 | 假定各自要件成立，§10C犯罪目的另核，仅月数比较
theorem prisonIntervals (months : Nat) :
    ((12≤months ∧ months≤30) ∧ (30≤months ∧ months≤60) ↔ months=30) ∧
    (months≤84 ∧ ¬(12≤months ∧ months≤60) ↔ months<12 ∨ (60<months ∧ months≤84)) := by omega

--@ 44526 | 同一法定十二个月内两批合计可升强制档，逐笔均低于三且合计达三时总数只能三或四 | 两批均正整数，均已法院认定属于同一违法系列，非量刑叠加
theorem aggregateSeries (one two : Nat) (lo : 0<one) (hi : 0<two) :
    (one<3 ∧ two<3 ∧ 3≤one+two ↔
      (one=1 ∧ two=2) ∨ (one=2 ∧ two=1) ∨ (one=2 ∧ two=2)) ∧
    (one<3 ∧ two<3 → one+two<10) := by omega

--@ 44527 44526 | 两项未服满最低期仍保留押解临时离监例外，最低期限不同导致同一服刑月数的假释限制不同 | §10F(a)成年对象初犯与§10E第二档，临时离监仅举经主管推荐且专人押解参加亲属葬礼，均裁量
theorem supervisedLeave (months : Nat) (recommended custody funeral : Bool) :
    ((months<60 ∧ ¬(months<30)) ∧ recommended ∧ custody ∧ funeral ↔
      30≤months ∧ months≤59 ∧ recommended ∧ custody ∧ funeral) := by grind

--@ 44528 | 三次不同事件的两个合格类别可合并，不能只对单一类型重复三次判档 | 固定当前§10(a)(c)(h)之一且三次前罪均可计，未判资格或实际最低刑效力
theorem priorMix (violent serious : Nat) (all : violent+serious=3) :
    (violent<3 ∧ serious<3 ↔ (violent=1 ∧ serious=2) ∨ (violent=2 ∧ serious=1)) := by omega

--@ 44529 | 法定数值或实际受影响任一路均可成立，错取两者同具的差集 | 有效列举许可与携带要件已满足，数值按百分数的百分之一计量，不推定低值安全
theorem impairmentGate (hundredths : Nat) (impaired : Bool) :
    ((8≤hundredths ∨ impaired) ∧ ¬(8≤hundredths ∧ impaired) ↔
      (hundredths<8 ∧ impaired) ∨ (7<hundredths ∧ ¬impaired)) := by grind

--@ 44530 | §10I(a)(b)(c)三段法定刑相邻端点相接但无共同年数 | 仅区间关系，非认为各构成互斥、可叠罚或事实成立
theorem threeBands (years : Nat) :
    ((5≤years ∧ years≤10) ∧ (10≤years ∧ years≤20) ↔ years=10) ∧
    ((10≤years ∧ years≤20) ∧ 20≤years ↔ years=20) ∧
    ¬(5≤years ∧ years≤10 ∧ 10≤years ∧ years≤20 ∧ 20≤years) := by omega

--@ 44531 44532 | 两类基础侵入罪州监上限相差五年且罚金额相同，伤人加重后差距消失 | 分别固定§10J(a)或(c)与§10K(a)，不使用§10J(b)争议转引，不推起诉合并
theorem premisesSeverity (years fine : Nat) (injury : Bool) :
    (years≤10 ∧ fine≤10000 ∧ ¬(years≤(if injury then 10 else 5) ∧ fine≤10000) ↔
      ¬injury ∧ 5<years ∧ years≤10 ∧ fine≤10000) := by cases injury <;> simp <;> omega

--@ 44533 | 州承担制作印刷和送抵市镇，张贴由当地负担，费用总额不揭示各方负担 | 费用同单位，比较将运送误作张贴的两本账
theorem posterCosts (printCost transit posting : Nat) :
    printCost+transit+posting=printCost+(transit+posting) ∧
    ((printCost+transit=printCost ∧ posting=transit+posting) ↔ transit=0) := by omega

--@ 44534 44535 44536 | 同一定义下重罪中持有另有独立要件，持有推定可反驳不能代替重罪 | 由§121明确符合不可追踪定义，分开§11C推定、反证及§11B重罪含未遂，非终局定罪
theorem rebuttablePossession (defined possession felony rebutted : Bool) :
    let held := defined ∧ possession
    let inference := held ∧ ¬rebutted
    let other := held ∧ felony
    ((inference ↔ other) ↔ ¬held ∨ (¬rebutted ↔ felony)) := by grind

--@ 44543 | 仅具政府任职资格不能消除职务或训练范围和胜任主管授权双门 | 仅(d)(i)至(iii)池内，其他许可及狩猎等路径不适用
theorem authorityLimits (officer designated duty training : Bool) :
    (officer ∧ ¬(officer ∧ designated ∧ (duty ∨ training)) ↔
      (officer ∧ ¬designated) ∨ (officer ∧ designated ∧ ¬duty ∧ ¬training)) := by grind

--@ 44544 44546 | 业主同意排除邻近距离条，不能据此排除故意或鲁莽击中在用建筑的另一条 | 同意已明，固定通常范围内，排除防卫、执法、场地等例外；两条均不豁免噪音法规
theorem buildingConsent (consent struck intentional reckless : Bool) :
    let proximity := ¬consent
    let impact := struck ∧ (intentional ∨ reckless)
    (impact ∧ ¬proximity ↔ consent ∧ struck ∧ (intentional ∨ reckless)) := by grind

--@ 44545 | 航空条(b)所列占用和尝试的明知隐匿要件，不因持有许可自动消失 | 固定法定地点与物品，无其他豁免，限比较许可抗辩误加
theorem aviationLicense (actual attempt knows concealed permit : Bool) :
    let covered := (actual ∨ attempt) ∧ knows ∧ concealed
    (covered ∧ ¬(covered ∧ ¬permit) ↔ (actual ∨ attempt) ∧ knows ∧ concealed ∧ permit) := by grind

--@ 44549 | 公共表达不因威胁条本身获追诉授权；实际定罪且有损失时，赔偿不替代已有罚金 | 只核赔偿与罚金有无相加，假定法院已考虑支付能力，非固定金额
theorem additionalRestitution (fine award : Nat) :
    (fine+award>max fine award ↔ 0<fine ∧ 0<award) ∧
    (fine+award=fine ↔ award=0) := by omega

--@ 44550 | 反复联系专为骚扰一支不以交谈接通为前提，另支用语要求不自动并入 | 限一次以上且已达法定反复程度，用语支另假定符合宪法限缩
theorem repeatedContact (repeated sole words conversation : Bool) :
    let covered := repeated ∧ (sole ∨ words)
    (covered ∧ ¬conversation ∧ ¬words ↔ repeated ∧ sole ∧ ¬conversation ∧ ¬words) := by grind

--@ 44552 44553 | 两个销售条首犯罚金范围重合仅百元，第二项未满十五者的二犯额不再重合 | 两种商品分别适用，无交易指导，仅就法定整数额及年龄
theorem salesPenalties (age fine : Nat) :
    (10≤fine ∧ fine≤200 ∧ age<15 ∧ fine=100 ↔ age≤14 ∧ fine=100) ∧
    ¬(10≤fine ∧ fine≤200 ∧ age<15 ∧ fine=500) := by omega

--@ 44560 44561 | 现场双人命令路径与原有特定上级命令分开，余众不足五人不使§6文字当然失效 | 固定第33章召集，取有两名法定人员指挥和拒散情况，仅形式要件不主张宪法免责
theorem assemblyAuthority (officers remaining : Nat) (prior : Bool) :
    ((prior ∨ 2≤officers) ∧ remaining<5 ∧ ¬prior ↔
      ¬prior ∧ officers≥2 ∧ remaining≤4) := by grind


--@ 41664 41668 | 社区矫正办公室即使有拨款且主任经专员任命，项目续资仍另受拨款、守规与评估三门限制 | 主任受专员指导和批准，仅证明前置条件，未推出拨款义务
theorem providerRenewal (office appointed program compliant evaluated : Bool) :
    let functioning := office ∧ appointed
    (functioning ∧ ¬(functioning ∧ program ∧ compliant ∧ evaluated) ↔
      office ∧ appointed ∧ (¬program ∨ ¬compliant ∨ ¬evaluated)) := by grind


--@ 44612 | 行政调取受联邦禁止和内容、网络去向双重限制，最初接入服务器例外仅解除去向限制 | 固定州或地区检察长合理有据、适格服务者、调查相关且重要，收令日起14日内交付，另行令状不论
theorem subscriberRecords (federal content sites initial : Bool) (delay : Nat) :
    let release := ¬federal ∧ ¬content ∧ ¬(sites ∧ ¬initial) ∧ delay≤14
    (sites ∧ release ↔ sites ∧ initial ∧ ¬federal ∧ ¬content ∧ delay≤14) ∧
    (content → ¬release) := by grind

--@ 44613 44622 | 非法政策彩票经营行为本身不代替场所令状的宣誓与足证条件，造访人不明姓名不阻令状 | 经营或作为代理协助管理，不属23K或23N；宣誓含场所用途及人员前往，仅形式门槛，不裁宪法搜捕标准
theorem gamingPremises (ownerManaging agentManaging oath sufficient : Bool) :
    let management := ownerManaging ∨ agentManaging
    let warrantGate := oath ∧ sufficient
    (management ∧ ¬warrantGate ↔ (ownerManaging ∨ agentManaging) ∧ (¬oath ∨ ¬sufficient)) ∧
    (warrantGate ∧ ¬management ↔ oath ∧ sufficient ∧ ¬ownerManaging ∧ ¬agentManaging) := by grind

--@ 44636 44637 44638 | 差价结算的经营人意思可单独满足定义，传递行情则另需协助等意图 | §35(a)信用或保证金交易，固定无真实买卖并具行情结算目的的各方标志，固定要约与传递，不论单纯经营场所分支
theorem quotationIntent (buyer seller keeper aiding : Bool) :
    let offer := (buyer ∧ seller) ∨ keeper
    ((offer ∧ ¬(offer ∧ aiding) ∧ ¬(buyer ∧ seller)) ↔
     keeper ∧ ¬aiding ∧ (¬buyer ∨ ¬seller)) := by grind

--@ 44639 | 应客户要求就已执行订单提供买卖书面明细，失期形成的初步证据不等同差价交易定义 | 以小时计，仅拒绝或疏于提供，固定真实交易且无§35其他分支
theorem orderEvidence (demand neglect : Bool) (hours : Nat) :
    let inference := demand ∧ neglect ∧ 24<hours
    (inference ∧ ¬(hours≤24) ↔ demand ∧ neglect ∧ 25≤hours) ∧
    (hours=24 → ¬inference) := by grind

--@ 44640 44641 | 同为球队代理人的参赛运动员，收受限制胜幅利益的专门条与普通商业条的主体排除不一致 | 仅收受分支，约定影响其在雇主业务中的行为，且为限胜幅，非经济威胁；专条未写付款人为雇员等排除
theorem sportsPayee (accepted employee principal beneficiary : Bool) :
    let business := accepted ∧ ¬employee ∧ ¬principal ∧ ¬beneficiary
    ((accepted ∧ ¬business) ↔ accepted ∧ (employee ∨ principal ∨ beneficiary)) ∧
    (business → accepted) := by grind

--@ 44643 44644 | 公用企业应公职请求任用，列举职位例外只消去该身份，另任市长仍触发 | 仅比较以市长或公证人身份请求，固定受规制公司依请求任用，整数美元
theorem patronage (mayor notary : Bool) (fine : Nat) :
    let covered := mayor ∧ 50≤fine ∧ fine≤100
    ((mayor ∨ notary) ∧ 50≤fine ∧ fine≤100 ∧ ¬covered ↔
      notary ∧ ¬mayor ∧ 50≤fine ∧ fine≤100) := by grind

--@ 44646 | 福利名单一般行政用途兼合规要求不排挤另列的工资核诈与抚养费必要披露 | 固定来源合格个人资料及披露，核诈限税务专员随工资系统向法定接收人，抚养费限IV-D
theorem welfareDisclosure (admin rules wages support : Bool) :
    let exceptionGate := (admin ∧ rules) ∨ wages ∨ support
    (exceptionGate ∧ ¬admin ↔ (wages ∨ support) ∧ ¬admin) ∧
    (¬exceptionGate ∧ admin ↔ admin ∧ ¬rules ∧ ¬wages ∧ ¬support) := by grind

--@ 44652 | 整年贷款名义利息未过20%仍可因可归责费用越界，事前两年通知与完整记录缺一不能走(d) | 固定明知、正本金、费用均属(a)，通知未满两周年有效，排除(e)另有利率监管或贷款人受监管；法院无效宣告系裁量
theorem annualCharges (principal interest fees months : Nat) (notice records : Bool)
    (rate : 5*interest≤principal) :
    let gate := 5*(interest+fees)>principal ∧ ¬(notice ∧ months<24 ∧ records)
    (gate ↔ principal-5*interest < 5*fees ∧ (¬notice ∨ 24≤months ∨ ¬records)) ∧
    (gate → fees>0) := by cases notice <;> cases records <;> simp <;> omega

--@ 44656 | 古董设备三十年推定以扣押或逮捕任一时点计，但当事人持有时用于赌博排除该抗辩 | 以完整周年计，仅论推定加用途条件、不排除另证古董；排除23K和23N许可
theorem antiqueDefense (atSeizure atArrest : Nat) (used : Bool) :
    ((30≤atSeizure ∨ 30≤atArrest) ∧ ¬used ∧ atSeizure<30 ↔
     atSeizure≤29 ∧ atArrest≥30 ∧ ¬used) := by cases used <;> simp <;> omega

--@ 44656 44657 | 设备纳入前条定义也可进电子抽奖条，但食品杂货零售折扣排除有独立条件 | 固定明知运作、娱乐显示、机会奖、合法主营杂货零售；无其他例外；仅判5B排除，不免5A
theorem groceryDisplay (electronic slot related cash discount : Bool) :
    let channel := electronic ∨ slot
    let excepted := related ∧ ¬cash ∧ discount
    ((channel ∧ ¬excepted ∧ ¬electronic) ↔
     slot ∧ ¬electronic ∧ (¬related ∨ cash ∨ ¬discount)) := by grind


--@ 44669 44685 | 诱拐目的与年龄门不同，满十六后第1条未满十六分支排除，第2条未写相同年龄门 | 固定欺诈带离未婚者且无监护人同意，仅比较秘密结婚与§2所列目的，不假定未成年婚姻有效
theorem abductionPurposes (marriage other : Bool) (age : Nat) :
    (other ∧ ¬(marriage ∧ age<16) ↔ other ∧ (¬marriage ∨ 16≤age)) ∧
    (marriage ∧ age<16 ∧ ¬other → age≤15) := by grind

--@ 44677 | §2、4、6起诉一年内与独证实质补强是不同阶段，非独证不消除过期 | 固定三类独立案的基础定性，§2欺诈带离、§4未满18等、§6营利场所，周年月同日比较，排除停算及特殊法
theorem singleWitness (months : Nat) (onlyOne corroborated : Bool) :
    let process := months≤12
    let proofGate := ¬onlyOne ∨ corroborated
    ((process ∧ ¬proofGate ↔ months≤12 ∧ onlyOne ∧ ¬corroborated) ∧
     (proofGate ∧ ¬process ↔ 13≤months ∧ (¬onlyOne ∨ corroborated))) := by grind

--@ 44685 44723 44745 | §2、§4普通监禁上限一年、两年半，而§6量刑文字五年并设两年减刑底线 | §2及§4仅取监狱或矫正所，§6取州监减刑下限至原额的数值包络，不称中间任意刑期均可判
theorem sentenceBands (months : Nat) :
    (months≤30 ∧ ¬(months≤12) ∧ (24≤months ∧ months≤60) ↔
      24≤months ∧ months≤30) ∧ (months≤12 → months<24) := by omega

--@ 44678 | 职业介绍所虽欠明知仍有合理查明分支，其与明知分支罚金重合在100至200 | 经营者直接安排，目的地符合文字，均只取罚金分支，不判断累加
theorem placementAgency (knowing discoverable : Bool) (fine : Nat) :
    (knowing ∧ 100≤fine ∧ fine≤500 ∧ discoverable ∧ 50≤fine ∧ fine≤200 ↔
     knowing ∧ discoverable ∧ 100≤fine ∧ fine≤200) ∧
    (¬knowing ∧ discoverable ∧ fine=50 → 50≤fine ∧ fine≤200 ∧ fine<100) := by grind

--@ 44679 44708 | 两项特定目的不互代，比较相应州监期限上限五年与定期刑下限十年 | 分案已满足§13与§3，§3另有终身分支，不把目的当作既遂结果
theorem intentCustody (months : Nat) :
    (¬(months≤60) ∧ ¬(120≤months) ↔ 61≤months ∧ months≤119) ∧
    (months≤60 → ¬(120≤months)) := by omega

--@ 44681 | 自愿离开且连续七年本人不知生存与合法离婚两类例外，满七年本身不足 | 前配偶在生，本州再婚，排除海外分支；不知限再婚人本人，周年计
theorem remarriage (divorced withdrew knows : Bool) (years : Nat) :
    let exceptionGate := divorced ∨ (withdrew ∧ 7≤years ∧ ¬knows)
    (7≤years ∧ ¬exceptionGate ↔ 7≤years ∧ ¬divorced ∧ (¬withdrew ∨ knows)) ∧
    (exceptionGate ∧ years<7 ↔ divorced ∧ years<7) := by grind

--@ 44686 44687 | 注册药师凭处方或非处方路径与私营设施免被强令接诊可以同在 | 目的仅避孕，固定非紧急常规渠道，排除自动售卖；仅§21B首句入院，不外推转介或其他强制法
theorem pharmacyAccess (prescribed otc privateFacility : Bool) :
    let dispense := prescribed ∨ otc
    (dispense ∧ privateFacility ∧ ¬prescribed ↔ otc ∧ privateFacility ∧ ¬prescribed) ∧
    (dispense ∧ ¬privateFacility ↔ (prescribed ∧ ¬privateFacility) ∨ (otc ∧ ¬privateFacility)) := by grind

--@ 44688 44689 | 同起诉中谋杀无罪仍可定隐瞒，若活产可明则须另有能否被害不明 | 父母、非婚生前提及故意隐瞒已证，仅演示§23授权，不判合宪性
theorem acquittalCounts (acquitted unclearBirth unclearMurder : Bool) :
    let remaining := acquitted ∧ (unclearBirth ∨ unclearMurder)
    ((remaining ∧ ¬unclearBirth) ↔ acquitted ∧ unclearMurder ∧ ¬unclearBirth) ∧
    (remaining ∧ ¬unclearMurder ↔ acquitted ∧ unclearBirth ∧ ¬unclearMurder) := by grind

--@ 44690 44805 44670 | 按令拘留控制者二十四小时限额与现场有合理原因认为经营场所的另行拘捕授权区分 | 仅看§24经营及§9适格宣誓获令后的两条依据，不推无令可延押或证人同限
theorem premisesProcess (manager reasonBrothel reasonOther : Bool) (hours : Nat) :
    let otherBasis := reasonBrothel ∨ reasonOther
    (otherBasis ∧ ¬(manager ∧ hours≤24) ↔
     (reasonBrothel ∨ reasonOther) ∧ (¬manager ∨ 25≤hours)) ∧
    (manager ∧ hours≤24 ∧ ¬otherBasis ↔ manager ∧ hours<25 ∧ ¬reasonBrothel ∧ ¬reasonOther) := by grind

--@ 44691 44692 44693 | 获批包厢排除该项，仍可因第二项的定罪触发书记员立即送证，后项独有25至49罚金 | 有证餐厅，仅看§25遮蔽且无阻碍入口、§26经营者明知容许，固定其他定罪条件；整数、仅罚金
theorem restaurantNotice (approved tolerated : Bool) (fine : Nat) :
    let send := (¬approved ∧ 50≤fine ∧ fine≤500) ∨ (tolerated ∧ 25≤fine ∧ fine≤500)
    (send ∧ approved ↔ approved ∧ tolerated ∧ 25≤fine ∧ fine≤500) ∧
    (send ∧ fine<50 ↔ tolerated ∧ 25≤fine ∧ fine≤49) := by grind

--@ 44673 44769 | §77C扣押并获刑事控诉可申请担保，逾期即失与定罪后独立没收区分 | 法院已准、无免除，普通十个工作日或获准延至第二十个，针对同一被扣动物及负担担保被告
theorem animalCustody (extended convicted : Bool) (businessDays : Nat) :
    let forfeiture := (if extended then 20 else 10)<businessDays
    ((forfeiture ∨ convicted) ∧ ¬forfeiture ↔
     convicted ∧ (businessDays≤10 ∨ (extended ∧ businessDays≤20))) ∧
    (forfeiture ∧ businessDays≤20 ↔ ¬extended ∧ 11≤businessDays ∧ businessDays≤20) := by
  cases extended <;> simp <;> grind

--@ 44769 | 法院控制动物及涉动物岗位禁限按释放后不少于五年，定罪后五年未必足 | 仅(d)(ii)法院定期限制，刑期按整月，无羁押折抵假设，释放起算，另有(i)
theorem animalRestriction (custody proposed : Nat) :
    (60≤proposed ∧ ¬(custody+60≤proposed) ↔
      60≤proposed ∧ proposed-60<custody) := by omega

--@ 44777 | 同为四年保存期，兽医从最后接触起而委员会从收件起，年度通报日也不同 | 限犬猫法定记录，固定收件早于最后接触，以周年月同日计，两个三月截止非同一报告
theorem veterinaryRecord (receipt contact review : Nat) (order : receipt≤contact) :
    ((review<contact+48 ∧ ¬(review<receipt+48)) ↔
      receipt+48≤review ∧ review<contact+48) ∧
    (review<receipt+48 → review<contact+48) ∧ 30-1=29 := by omega

--@ 44674 | 商户更衣室监控警示需各入口和内部兼有，法院记录阅览另属列举身份及关联审查 | (d)范围与另案(g)阅览比较，后案无特别法院命令，不判商户合法与否
theorem surveillancePrivacy (doors inside listed connected : Bool) :
    ((doors ∧ inside) ∧ ¬(listed ∧ connected) ↔
      doors ∧ inside ∧ (¬listed ∨ ¬connected)) ∧
    (doors ∧ ¬inside → ¬(doors ∧ inside)) := by grind

--@ 44675 44036 | 为私利穿军装募款的文字门不问实际所得，而欺诈冒军籍须取得实益 | 固定美国陆军制服、无联邦许可、未经授权故意冒充且意图获益，排除军章分支；仅比文字
theorem valorBenefit (solicits gained : Bool) :
    ((solicits ∧ ¬(solicits ∧ gained)) ↔ solicits ∧ ¬gained) ∧
    (((solicits ∧ gained) ↔ solicits) ↔ ¬solicits ∨ gained) := by cases solicits <;> cases gained <;> decide

--@ 44676 44738 44775 | §8及§53A(b)(c)罚金归信托，§53A(a)另算，全部归入与法定合计一致当且仅当(a)实收为零 | 分列四案、实收非负整数，未处罚金为零，不论其他基金分配
theorem victimReceipts (solicitation recipient payer child : Nat) :
    (solicitation+recipient+payer+child=solicitation+payer+child ↔ recipient=0) ∧
    (1000≤payer → recipient≤500 → recipient<payer) := by omega


--@ 44694 44712 | 非普通淫秽亦可能满足未成年人有害三项合取，电子通信另需特定定向意图 | 固定故意传播、明知有害及明知或相信接收者未成年，无亲属及机构抗辩；三项按作品整体与当地成年人标准等分别判定
theorem directedMessages (obscene appeal contrary lacksValue targeted : Bool) :
    let harmful := obscene ∨ (appeal ∧ contrary ∧ lacksValue)
    ((harmful ∧ targeted ∧ ¬obscene) ↔ appeal ∧ contrary ∧ lacksValue ∧ targeted ∧ ¬obscene) ∧
    (obscene ∧ ¬targeted → ¬(harmful ∧ targeted)) := by grind

--@ 44696 44697 | 书籍程序三十日返期与挂号提前十四日合成最迟第十六日寄出，获准延答不延发信 | 人名见书且法院已下令，返期按命令日起整数日，另完成连续两周刊登，不论起算节假日
theorem publisherNotice (mail due answer extension : Nat) (maxDue : due≤30) :
    (mail+14≤due → mail≤16) ∧
    (mail+14≤due ∧ answer≤due+extension ∧ ¬(answer≤due) ↔
      mail+14≤due ∧ due<answer ∧ answer≤due+extension) := by omega

--@ 44697 44698 44699 | 两名利害关系人中仅一人及时出庭答辩则适用听审并先处理未答者，非全体缺席 | 仅两人，均计法院准延，§28E的自行或依申请一般缺席令仍属裁量
theorem bookAppearances (first second : Bool) :
    let hearing := first ∨ second
    let unanswered := ¬first ∨ ¬second
    (hearing ∧ unanswered ↔ first≠second) ∧
    (¬hearing ↔ ¬first ∧ ¬second) := by grind

--@ 44700 44701 44703 | 对物程序不因仅求裁判且未求知情救济而受阻，后案若仅先行立案则仅推知内容 | §29书籍、行为在立案后，固定实体为淫秽，排除其他异议和证据，终局方向互斥；仅法条推定文字，不主张合宪
theorem bookKnowledge (filed final adverse bareDecree : Bool) :
    let knowledge := filed ∧ final ∧ adverse
    let noKnowledge := filed ∧ final ∧ ¬adverse
    let contentsOnly := filed ∧ ¬final
    ((knowledge ∨ noKnowledge ∨ contentsOnly) ↔ filed) ∧
    ¬(knowledge ∧ noKnowledge) ∧
    ((contentsOnly ∧ ¬(filed ∧ ¬bareDecree)) ↔ filed ∧ ¬final ∧ bareDecree) := by grind

--@ 44702 44703 44709 | 涉书籍传播的刑诉及禁令程序均有先行条件，禁令程序本身不构成刑诉先决 | 仅§29与§30，固定符合书籍、先行程序指§28I明列条件各依适用阶段，排除其他诉前障碍
theorem bookPrerequisite (complied knowing injunction : Bool) :
    let prosecutionGate := complied ∧ knowing
    (prosecutionGate ∧ ¬(prosecutionGate ∧ injunction) ↔ complied ∧ knowing ∧ ¬injunction) ∧
    (¬complied → ¬prosecutionGate ∧ ¬(complied ∧ injunction)) := by grind

--@ 44709 44711 | §30D承接§30程序，答辩后一日审理和审结后二日裁决不等于答辩后三日结案 | 合格禁令请求，未论临时令另须通知；按整数日不折假日，两案同一程序
theorem injunctionClock (startDelay duration decisionDelay : Nat) :
    ((startDelay≤1 ∧ decisionDelay≤2) → startDelay+duration+decisionDelay≤duration+3) ∧
    (3<duration → 3<startDelay+duration+decisionDelay) ∧
    ((2:Nat)+0+1≤3 ∧ ¬((2:Nat)≤1)) := by omega

--@ 44704 44705 44706 | 三条罚金均取整数，§29A通常上限与§29B三倍收益分界16667，§29C初犯与前两条仅在10000重叠 | 分案各已满足法定构成，罚金单项域；§29B取更高上限路径，不论低于上限量刑
theorem publicationCaps (gain fine : Nat) :
    ((50000 < max 50000 (3*gain)) ↔ 16667≤gain) ∧
    (10000≤fine ∧ fine≤50000 ∧ 10000≤fine ∧ fine≤max 50000 (3*gain) ∧
      1000≤fine ∧ fine≤10000 ↔ fine=10000) := by omega

--@ 44707 | 少年抗辩及§29A至D，自身唯一入像独立成立，另一分支恰受十六、十八双界及自愿和不外传限制 | 2024 c.118 §7，已属少年案件，单人影像，按行为时周岁；不论另案或分流、登记
theorem juvenileDefense (selfOnly voluntary noOther : Bool) (age subjectAge : Nat) :
    let defense := selfOnly ∨ (age<18 ∧ 16≤subjectAge ∧ voluntary ∧ noOther)
    ((defense ∧ ¬selfOnly) ↔ ¬selfOnly ∧ age≤17 ∧ 16≤subjectAge ∧ voluntary ∧ noOther) ∧
    (subjectAge<16 → (defense ↔ selfOnly)) := by grind

--@ 44713 | 影院排除同及§28、29、29A，经理相较放映员另受选片权限限制 | 固定法定牌照及受雇放映关联，三条分别假设其余条件，利益及权力作为独立事实；不延至29B
theorem cinemaRoles (licensed financial selects : Bool) :
    let operator := licensed ∧ ¬financial
    let manager := operator ∧ ¬selects
    ((operator ∧ ¬manager) ↔ licensed ∧ ¬financial ∧ selects) ∧
    (manager → operator) := by grind

--@ 44682 | 公开严重行为须兼具理性人受惊标准及实际受惊，两者误用其一的差集恰为异或 | 依州陪审指引7.400，固定故意、公开及他人在场等要件；仅反驳把主客观混同
theorem audienceReaction (objective actual : Bool) :
    ((objective ∨ actual) ∧ ¬(objective ∧ actual) ↔ objective≠actual) ∧
    (objective ∧ ¬actual → ¬(objective ∧ actual)) := by grind

--@ 44715 44716 | 成年人私下合意的司法限制同时作用于两条，不能仅凭一方条文字样保留另一条 | 仅比较成人之间、各假定表面对应，依436 Mass.132，不外推未成年或非合意
theorem adultPrivacy (privatePlace consent first second : Bool) :
    let survives := ¬(privatePlace ∧ consent)
    ((first ∧ survives) ∨ (second ∧ survives) ↔ (first ∨ second) ∧ (¬privatePlace ∨ ¬consent)) ∧
    (privatePlace ∧ consent → ¬(first ∧ survives) ∧ ¬(second ∧ survives)) := by grind

--@ 44683 44717 | 两类保护罪分别按禁婚血亲与低于十六岁门槛，年龄不替代亲属门，后者再犯另有至少五年规则 | 固定各自行为要件，第二项行为人已过十九岁，年龄指对方周岁，未讨论其他罪或量刑竞合
theorem relationshipAge (kin repeatOffense : Bool) (age : Nat) :
    (kin ∧ ¬(age<16 ∧ repeatOffense) ↔ kin ∧ (16≤age ∨ ¬repeatOffense)) ∧
    ((age<16 ∧ repeatOffense ∧ ¬kin) ↔ age≤15 ∧ repeatOffense ∧ ¬kin) := by grind

--@ 44733 44734 44756 | 三条限制假释等各有实服二、三、五年门槛，三年后可能仅未到五年 | 各已定罪，分案仅考查法定禁止时间，不保证准予或仍服刑，整月
theorem benefitProhibitions (months : Nat) :
    (¬(months<24) ∧ months<36 ∧ months<60 ↔ 24≤months ∧ months≤35) ∧
    (¬(months<24) ∧ ¬(months<36) ∧ months<60 ↔ 36≤months ∧ months≤59) := by omega


--@ 44724 44737 | 校舍、校地、学校相关活动任一符合即可，两条学生不作少年违法裁断的保护不等于只看校址 | 2018 c.69 §§159–160，小学或中学学生，限§40、§53(b)，按校园地点与活动分开，不论校纪
theorem schoolEvents (student building grounds event : Bool) :
    let statutoryBar := student ∧ (building ∨ grounds ∨ event)
    let campusOnly := student ∧ (building ∨ grounds)
    ((statutoryBar ∧ ¬campusOnly) ↔ student ∧ event ∧ ¬building ∧ ¬grounds) ∧
    (campusOnly → statutoryBar) := by grind

--@ 44724 | 只按行为日适用新§40与按Ashe A.兼纳生效日未结案之差恰是生效前行为且当日未决的受保护案 | 仅学校集会案，2018年4月13日未决与新案，不外推终局、非学校案件或§53
theorem schoolTransition (before pending protectedStudent : Bool) :
    let dateOnly := ¬before ∧ protectedStudent
    let judicial := (¬before ∨ pending) ∧ protectedStudent
    ((judicial ∧ ¬dateOnly) ↔ before ∧ pending ∧ protectedStudent) ∧
    (dateOnly → judicial) := by grind

--@ 44724 44725 44726 | 图书馆条前条若指§40与若指§40A，正整数单罚金差异恰51至100，罚款加一日监禁另有分歧 | 仅§41行为已满足，前者最高50或一月，后者最高100或三十日或兼，文义敏感性，未判实际量刑
theorem libraryCrossReference (fine : Nat) (positive : 0<fine) :
    let under40 := fun jail : Bool => fine≤50 ∧ ¬jail
    let under40A := fun _jail : Bool => fine≤100
    (((under40 false ↔ under40A false) ↔ fine≤50 ∨ 101≤fine) ∧
     ((under40A true ∧ ¬under40 true) ↔ 1≤fine ∧ fine≤100)) := by simp <;> omega

--@ 44724 44726 44725 44727 44730 | 丧礼与公共交通明确指§40，不能用图书馆的相对指代统一覆盖，三者共同单罚金域至多50 | 假设图书馆走邻接§40A的100上限，分别满足要件，整数，排除并罚与宪法保护言论
theorem expressReferences (library funeral transit total : Nat)
    (sum : total=library+funeral+transit) :
    ((library≤100 ∧ funeral≤50 ∧ transit≤50) → total≤200) ∧
    ((library=funeral ∧ funeral=transit) →
      (library≤100 ∧ funeral≤50 ∧ transit≤50 ↔ library≤50)) := by omega

--@ 44725 | 学校准许非营利机构用楼不当然批准售酒，校外时段、许可和授权需齐备 | 非药用、公共校舍、非营利组织、已获场地许可；牌照按c.138 §14，仅看明文排除
theorem schoolPermission (afterHours licensed authorized : Bool) :
    (afterHours ∧ ¬(afterHours ∧ licensed ∧ authorized) ↔
      (afterHours ∧ ¬licensed) ∨ (afterHours ∧ licensed ∧ ¬authorized)) ∧
    (¬authorized → ¬(afterHours ∧ licensed ∧ authorized)) := by grind

--@ 44721 44724 | 合法礼拜集会均受文字保护，故意扰乱时一般条与特别条单罚金允许上限不同 | 成人、非学校、非受保护表达；只比较法条数字，不论吸收或并罚
theorem worshipAssembly (fine months : Nat) :
    ((fine≤1000 ∧ ¬(fine≤50)) ↔ 51≤fine ∧ fine≤1000) ∧
    (months≤12 ∧ ¬(months≤1) ↔ 2≤months ∧ months≤12) := by omega

--@ 44722 | 宗教露营集会周边临时摊贩限制不要求一贯固定商户停业 | 限聚会进行时、一英里范围、同年单次不逾连续30日、售卖食品饮料场所分支
theorem regularVendor (authorized regular : Bool) (duration : Nat) :
    let candidate := duration≤30 ∧ ¬authorized
    (candidate ∧ ¬(candidate ∧ ¬regular) ↔ duration≤30 ∧ ¬authorized ∧ regular) ∧
    (duration=30 ∧ ¬authorized ∧ ¬regular → candidate ∧ ¬regular) := by grind

--@ 44728 44729 | 同一军人葬礼建筑附近故意扰乱，军人专条与一般条罚金、矫正所上限均成倍 | 仪式进行中，五百英尺内，分别取罚金与监禁单项，排除单纯言论、墓地边界，不主张实际合宪或竞合并罚
theorem funeralScale (fine months : Nat) :
    ((2*fine≤2000 ∧ 2*months≤24) ↔ fine≤1000 ∧ months≤12) ∧
    (fine≤2000 ∧ months≤24 ∧ ¬(fine≤1000 ∧ months≤12) ↔
      fine≤2000 ∧ months≤24 ∧ (1001≤fine ∨ 13≤months)) := by omega

--@ 44730 44731 | 交通工具以外MBTA设施可进吸烟条，不当然落入车内扰序条 | 固定吸烟及构成扰序行为，仅比较地点，排除其他条例
theorem facilityReach (aboard terminal otherFacility : Bool) :
    ((aboard ∨ terminal ∨ otherFacility) ∧ ¬aboard ↔
      ¬aboard ∧ (terminal ∨ otherFacility)) ∧
    ¬(aboard ∧ ¬(aboard ∨ terminal ∨ otherFacility)) := by grind

--@ 44737 44739 | §53(b)初次扰序只科罚金与公共场所现行拘留法条并存，扣除法定时段可使实际时间超过24小时 | 成年，警员现场，首次、符合判例限缩，周日与法定假日不重复计算，至可送审为止；不论其他及时审查要求
theorem publicCustody (fine elapsed excepted : Nat) (valid : excepted≤elapsed) :
    ((fine≤150 ∧ elapsed-excepted≤24 ∧ 24<elapsed) ↔
      fine≤150 ∧ 25≤elapsed ∧ elapsed≤excepted+24) ∧
    (elapsed-excepted≤24 ∧ 24<elapsed → 0<excepted) := by omega

--@ 44741 44742 | 上诉期间再犯同类触发具结违反，与善行具结酌释的期限门不等价 | 限§53，分别假定同类再犯、善行申请保证人与费用均具，不把前者具结套用后者年限
theorem recognizance (taken beforeJudgment : Bool) (months : Nat) :
    ((taken ∧ beforeJudgment) ∧ ¬(6≤months ∧ months≤24) ↔
      taken ∧ beforeJudgment ∧ (months≤5 ∨ 25≤months)) ∧
    (6≤months ∧ months≤24 ∧ ¬(taken ∧ beforeJudgment) ↔
      6≤months ∧ months≤24 ∧ (¬taken ∨ ¬beforeJudgment)) := by grind

--@ 44743 | 雇用未满十五者乞求不要求兼有监护，单纯容许分支另需照管或监护 | 仅雇用关系，区别成年人和平表达，未作效力裁判
theorem employmentAndCare (employ care permits : Bool) (age : Nat) :
    let trigger := age<15 ∧ (employ ∨ (care ∧ permits))
    (trigger ∧ ¬care ↔ age≤14 ∧ employ ∧ ¬care) ∧
    (trigger ∧ ¬employ ↔ age≤14 ∧ ¬employ ∧ care ∧ permits) := by grind

--@ 44744 44746 | 现场垃圾轻罪要求即清未清且身份不知，查明后无令须释，与故意涉酒条例条分开 | 固定有权警员、合法地方条文、已目睹；垃圾支需合理勤勉，涉酒仅取饮酒内容分支，非持续羁押许可
theorem localIdentity (refused unknown warrant willful : Bool) :
    let litter := refused ∧ unknown
    (willful ∧ ¬litter ↔ willful ∧ (¬refused ∨ ¬unknown)) ∧
    ((¬unknown ∧ ¬warrant) ∧ ¬litter ↔ ¬unknown ∧ ¬warrant) := by grind

--@ 44737 44748 | 两次同罪前科证明是特别条较普通§53(a)更长矫正所期限的独立门 | 只比既往两次与不足两次的同一夜游指控，固定其他要件；不适用按性别分列旧机构路径，不断言现行效力
theorem recidivistRange (twiceProven : Bool) (months : Nat) :
    (((months≤6 ∨ (twiceProven ∧ months≤30)) ∧ ¬(months≤6)) ↔
      twiceProven ∧ 7≤months ∧ months≤30) := by grind

--@ 44749 44750 44751 | 流动且无工作或明显生活来源的旧处罚及据此拘捕同受Alegata排除，不能由一般警员可与州警须的差异复活 | 限17岁以上、无乞讨、无其他罪；353 Mass.287第297至298页，valid取假，未评其他分支
theorem vagrancyPredicate (roves noMeans statePolice valid : Bool) :
    let predicate := roves ∧ noMeans
    let custody := predicate ∧ valid
    let compulsory := custody ∧ statePolice
    (¬valid → ¬custody ∧ ¬compulsory) ∧
    (custody ∧ ¬compulsory ↔ roves ∧ noMeans ∧ valid ∧ ¬statePolice) := by grind

--@ 44752 44753 | 单纯和平乞求的无照或不属§63两支均不能在Benefit后支撑仅据此拘捕 | 424 Mass.918，公共场所，固定有请求或警员信息，存续参数取假，不涉及胁迫行为
theorem peacefulAppeal (licensed classified standing : Bool) :
    let textGate := ¬licensed ∨ ¬classified
    ((textGate ∧ ¬(textGate ∧ standing)) ↔
      ¬standing ∧ (¬licensed ∨ ¬classified)) ∧
    (¬standing → ¬(textGate ∧ standing)) := by grind

--@ 44754 44755 | 可疑举止旧条即使以确有前科限缩仍经Alegata认定无效，及时送审不能补回依据 | 列举处所，仅凭§68，valid取假；旧送审24小时扣除周日和法定假日
theorem suspiciousConduct (prior suspicious valid : Bool) (counted : Nat) :
    let timely := prior ∧ suspicious ∧ counted≤24
    (timely ∧ ¬(prior ∧ suspicious ∧ valid) ↔ prior ∧ suspicious ∧ counted≤24 ∧ ¬valid) ∧
    (¬valid → ¬(timely ∧ valid)) := by grind

--@ 44815 | 收债使用仿法院文书被禁，责令说明程序另需展示兼提交及居所或经营地辖区 | 固定投诉指明使用，副本可，法院可发通知，不等同已处藐视
theorem collectionNotice (shown filed resident business : Bool) :
    let possible := shown ∧ filed ∧ (resident ∨ business)
    (possible ∧ ¬resident ↔ shown ∧ filed ∧ business ∧ ¬resident) ∧
    (¬possible ∧ resident ↔ resident ∧ (¬shown ∨ ¬filed)) := by grind

--@ 44821 | 陪审团商议保密条涵盖未遂及借他人窃听，未实际取得不消除意图门 | 固定所列装置与秘密手段，意图限获取有关陪审团或成员行为信息
theorem juryProtection (success attempt throughOther intent : Bool) :
    let offense := intent ∧ (success ∨ attempt ∨ throughOther)
    (offense ∧ ¬success ↔ intent ∧ ¬success ∧ (attempt ∨ throughOther)) ∧
    (offense ∧ ¬attempt ∧ ¬success → throughOther) := by grind


--@ 44852 | 教唆有限重罪十年以上同时落入第二三档，州监六至十年或单罚5001至10000可区分两种上限 | 只计算各档单项上限敏感性，目的重罪最高整年数，排除终身与另定法，不推双重处罚
theorem solicitationConsequences (exposure jail fine : Nat) :
    let overlap := 10≤exposure ∧ 5≤exposure
    (overlap ∧ ((jail≤10 ∧ ¬(jail≤5)) ∨ (fine≤10000 ∧ ¬(fine≤5000))) ↔
     10≤exposure ∧ ((6≤jail ∧ jail≤10) ∨ (5001≤fine ∧ fine≤10000))) := by omega

--@ 40037 | 分时单位新设或建造均须符合无障碍规章，单看施工会漏掉只新设的违规单位 | 限本章单位，c.22 §13A规章适用及豁免已另核，以欠缺合规为给定
theorem timeshareAccess (created built conform : Bool) :
    let deficit := (created ∨ built) ∧ ¬conform
    ((deficit ∧ ¬(built ∧ ¬conform)) ↔ created ∧ ¬built ∧ ¬conform) ∧
    (deficit → (conform=false)) := by grind

--@ 41735 | 接管人由指定法院任命且须保证金才触发已废条转引，动态无继受的遗漏仅在双门同开 | c.203 §7废除后假设静态保留与动态仅查现存文本两种解析，非裁继受规则、旧案保留或免保证金
theorem receiverBond (appointed required oldIncorporated replacement : Bool) :
    let trigger := appointed ∧ required
    ((trigger ∧ oldIncorporated) ∧ ¬(trigger ∧ replacement) ↔
      appointed ∧ required ∧ oldIncorporated ∧ ¬replacement) ∧
    ((¬appointed ∨ ¬required) → ¬trigger) := by grind

--@ 44131 | 纹身旧禁令两代医师注册均排除，Lanphear生效后即无注册也不据此罚 | 仅旧刑事条文比判决后，排除场所卫生规定，2001年1月31日起
theorem tattooTransition (registered predecessor judgment : Bool) :
    let ban := ¬registered ∧ ¬predecessor
    ((ban ∧ ¬(ban ∧ ¬judgment)) ↔ judgment ∧ ¬registered ∧ ¬predecessor) ∧
    (judgment → ¬(ban ∧ ¬judgment)) := by grind

--@ 44747 | 后罪在前次定罪后发生、且再定罪在特定释放后，跨县不改变旧§61期限门 | c.127 §140在1980 c.155 §4被废，限历史适格释放，不把废法后普通释放当成旧事实，整月含十二个月
theorem previousDischarge (conviction offense release next months : Nat) :
    let eligible := conviction<offense ∧ release<next ∧ months≤12
    (eligible ∧ ¬(release<offense) ↔
     conviction<offense ∧ offense≤release ∧ release<next ∧ months≤12) ∧
    (offense≤conviction → ¬eligible) := by omega

--@ 45273 | 旧农场醉酒收押六个月上限不当然套到另列的两类收治 | 仅历史文义，原c.272 §§44至50已废，c.123两条作为历史例外输入，不称现行刑罚
theorem stateFarm (first second drunkenness : Bool) (months : Nat) :
    let legacyGate := first ∨ second ∨ (drunkenness ∧ months≤6)
    (legacyGate ∧ 6<months ↔ (first ∨ second) ∧ 7≤months) ∧
    (¬first ∧ ¬second ∧ legacyGate → drunkenness ∧ months≤6) := by grind

--@ 44718 44719 | 旧宗教言词与比赛对象条年龄条件不同，满十六且具双重指向时单罚交集不逾五十 | 仅在两条表面行为均具的历史假设，前条罚金上限三百，绝不推导对受保护言论的有效处罚
theorem speechThreshold (age fine : Nat) :
    (fine≤300 ∧ 16≤age ∧ fine≤50 ↔ 16≤age ∧ fine≤50) ∧
    (fine≤300 ∧ ¬(16≤age ∧ fine≤50) ↔ fine≤300 ∧ (age≤15 ∨ 51≤fine)) := by omega

--@ 44714 | 有偿展示条的明列特征与人工形成外观可各自满足对象门 | 按原文仅取白化病及人工外观两支，成年人，排除其他身份；仅文本审读，不判断平等或言论审查结果
theorem paidExhibition (paid albinism artificial : Bool) :
    let trigger := paid ∧ (albinism ∨ artificial)
    ((trigger ∧ ¬(paid ∧ albinism)) ↔ paid ∧ artificial ∧ ¬albinism) ∧
    (¬paid → ¬trigger) := by grind

--@ 44757 | 以诉中程序或执行程序扣取遗体各自足以进入列举人员限制，罚金与监禁为选择 | 固定行为主体为治安官，分别核金额与整月上限，不论其他行为
theorem executionLimits (interim execution : Bool) (fine months : Nat) :
    let sanction := (fine≤500 ∧ months=0) ∨ (months≤6 ∧ fine=0)
    ((interim ∨ execution) ∧ sanction ∧ 0<months ↔
     (interim ∨ execution) ∧ fine=0 ∧ 1≤months ∧ months≤6) := by grind

--@ 44813 | 故意交报社刊发的虚假出生、婚姻或死亡通知不以死亡一项概括 | 取刊登目的已具，不以实登为条件，仅核旧文字和百元上限，不主张合宪
theorem falseNotice (birth marriage death : Bool) (fine : Nat) :
    ((birth ∨ marriage ∨ death) ∧ fine≤100 ∧ ¬(death ∧ fine≤100) ↔
      (birth ∨ marriage) ∧ ¬death ∧ fine≤100) := by grind

--@ 44539 | 运动团体例外不等于一切销售，适格社团与实际赛事用途须相交 | 仅条末明列运动品销售，比较未排除时的50至1000罚金额，不论其他器具、持有或宪法效力
theorem eventClub (association sports : Bool) (fine : Nat) :
    ((50≤fine ∧ fine≤1000 ∧ ¬(association ∧ sports)) ∧ association ↔
      50≤fine ∧ fine≤1000 ∧ association ∧ ¬sports) := by grind

end MA.Statutes66.Statutes
#print axioms MA.Statutes66.Statutes.temporaryCarry
#print axioms MA.Statutes66.Statutes.continuingCases
#print axioms MA.Statutes66.Statutes.mitigationOption
#print axioms MA.Statutes66.Statutes.nonDiminution
#print axioms MA.Statutes66.Statutes.estatesClock
#print axioms MA.Statutes66.Statutes.collectionCounsel
#print axioms MA.Statutes66.Statutes.speedingSplit
#print axioms MA.Statutes66.Statutes.suffolkTenth
#print axioms MA.Statutes66.Statutes.quarterlyFines
#print axioms MA.Statutes66.Statutes.witnessCertificate
#print axioms MA.Statutes66.Statutes.clerkException
#print axioms MA.Statutes66.Statutes.prosecutionCosts
#print axioms MA.Statutes66.Statutes.costBase
#print axioms MA.Statutes66.Statutes.feeFunds
#print axioms MA.Statutes66.Statutes.juryChoice
#print axioms MA.Statutes66.Statutes.hearingAsymmetry
#print axioms MA.Statutes66.Statutes.pleaDisparity
#print axioms MA.Statutes66.Statutes.sentenceReview
#print axioms MA.Statutes66.Statutes.pregnancyStage
#print axioms MA.Statutes66.Statutes.reprieveBranches
#print axioms MA.Statutes66.Statutes.confidentialDocket
#print axioms MA.Statutes66.Statutes.distinctReturns
#print axioms MA.Statutes66.Statutes.orderSupport
#print axioms MA.Statutes66.Statutes.paternityStay
#print axioms MA.Statutes66.Statutes.custodyBranches
#print axioms MA.Statutes66.Statutes.supportAsset
#print axioms MA.Statutes66.Statutes.weekendSupport
#print axioms MA.Statutes66.Statutes.parentVenue
#print axioms MA.Statutes66.Statutes.dismissalCertificate
#print axioms MA.Statutes66.Statutes.supportBond
#print axioms MA.Statutes66.Statutes.probationMoneys
#print axioms MA.Statutes66.Statutes.supportPolicy
#print axioms MA.Statutes66.Statutes.destituteOrder
#print axioms MA.Statutes66.Statutes.disabilitySupport
#print axioms MA.Statutes66.Statutes.accessoryVenue
#print axioms MA.Statutes66.Statutes.familyImpeachment
#print axioms MA.Statutes66.Statutes.tenYearOverlap
#print axioms MA.Statutes66.Statutes.conspiracyMeans
#print axioms MA.Statutes66.Statutes.indefiniteLoan
#print axioms MA.Statutes66.Statutes.deliveredReceipt
#print axioms MA.Statutes66.Statutes.dualPublication
#print axioms MA.Statutes66.Statutes.museumHazard
#print axioms MA.Statutes66.Statutes.museumDates
#print axioms MA.Statutes66.Statutes.interestRescue
#print axioms MA.Statutes66.Statutes.archiveFloor
#print axioms MA.Statutes66.Statutes.caregiverAuthority
#print axioms MA.Statutes66.Statutes.substituteBond
#print axioms MA.Statutes66.Statutes.debtVsAdministration
#print axioms MA.Statutes66.Statutes.benefitTrust
#print axioms MA.Statutes66.Statutes.independentRelease
#print axioms MA.Statutes66.Statutes.appointmentRoutes
#print axioms MA.Statutes66.Statutes.severabilityText
#print axioms MA.Statutes66.Statutes.estateTaxShift
#print axioms MA.Statutes66.Statutes.propertySaving
#print axioms MA.Statutes66.Statutes.reservedAssignment
#print axioms MA.Statutes66.Statutes.sentencingPanel
#print axioms MA.Statutes66.Statutes.programFunding
#print axioms MA.Statutes66.Statutes.separatePrograms
#print axioms MA.Statutes66.Statutes.objectionReceipts
#print axioms MA.Statutes66.Statutes.providerReports
#print axioms MA.Statutes66.Statutes.peaceOfficer
#print axioms MA.Statutes66.Statutes.serviceSixty
#print axioms MA.Statutes66.Statutes.formerCounsel
#print axioms MA.Statutes66.Statutes.industryExit
#print axioms MA.Statutes66.Statutes.conflictDisclosure
#print axioms MA.Statutes66.Statutes.contractCure
#print axioms MA.Statutes66.Statutes.extraDamages
#print axioms MA.Statutes66.Statutes.economicAdvantage
#print axioms MA.Statutes66.Statutes.rescission
#print axioms MA.Statutes66.Statutes.selfAppointment
#print axioms MA.Statutes66.Statutes.resignationDemand
#print axioms MA.Statutes66.Statutes.trusteeDelay
#print axioms MA.Statutes66.Statutes.officialInterest
#print axioms MA.Statutes66.Statutes.applicantRecord
#print axioms MA.Statutes66.Statutes.impartiality
#print axioms MA.Statutes66.Statutes.indictmentRemoval
#print axioms MA.Statutes66.Statutes.ethicsRefresh
#print axioms MA.Statutes66.Statutes.liaisonChange
#print axioms MA.Statutes66.Statutes.ethicsOpinions
#print axioms MA.Statutes66.Statutes.bribeThreshold
#print axioms MA.Statutes66.Statutes.lobbyFamily
#print axioms MA.Statutes66.Statutes.bidInsurance
#print axioms MA.Statutes66.Statutes.ethicsLimit
#print axioms MA.Statutes66.Statutes.whistleblower
#print axioms MA.Statutes66.Statutes.treasonNotice
#print axioms MA.Statutes66.Statutes.uniformException
#print axioms MA.Statutes66.Statutes.restoredTeaching
#print axioms MA.Statutes66.Statutes.exchangeTeacher
#print axioms MA.Statutes66.Statutes.organizationJudgment
#print axioms MA.Statutes66.Statutes.associationEvidence
#print axioms MA.Statutes66.Statutes.hoodPriority
#print axioms MA.Statutes66.Statutes.orderOfNotice
#print axioms MA.Statutes66.Statutes.flagJewelry
#print axioms MA.Statutes66.Statutes.foreignFlag
#print axioms MA.Statutes66.Statutes.ceremonialUse
#print axioms MA.Statutes66.Statutes.arrangedContest
#print axioms MA.Statutes66.Statutes.ageAndDisposition
#print axioms MA.Statutes66.Statutes.extortionPurpose
#print axioms MA.Statutes66.Statutes.trainingInjury
#print axioms MA.Statutes66.Statutes.slayerAcquittal
#print axioms MA.Statutes66.Statutes.estateRecording
#print axioms MA.Statutes66.Statutes.reviewBeforeMonitoring
#print axioms MA.Statutes66.Statutes.monitoringWaiver
#print axioms MA.Statutes66.Statutes.deemedArmed
#print axioms MA.Statutes66.Statutes.accessTiming
#print axioms MA.Statutes66.Statutes.actualAndShare
#print axioms MA.Statutes66.Statutes.intentStandards
#print axioms MA.Statutes66.Statutes.archivalDetention
#print axioms MA.Statutes66.Statutes.commercialWaste
#print axioms MA.Statutes66.Statutes.premisesBranches
#print axioms MA.Statutes66.Statutes.fraudPattern
#print axioms MA.Statutes66.Statutes.communicationDefinition
#print axioms MA.Statutes66.Statutes.propertyEvidence
#print axioms MA.Statutes66.Statutes.receivingRestitution
#print axioms MA.Statutes66.Statutes.landNotice
#print axioms MA.Statutes66.Statutes.prisonDifference
#print axioms MA.Statutes66.Statutes.collarFine
#print axioms MA.Statutes66.Statutes.chattelPurpose
#print axioms MA.Statutes66.Statutes.counterfeitOptions
#print axioms MA.Statutes66.Statutes.sealIntent
#print axioms MA.Statutes66.Statutes.financialReports
#print axioms MA.Statutes66.Statutes.proceedsScope
#print axioms MA.Statutes66.Statutes.enterpriseSpan
#print axioms MA.Statutes66.Statutes.prisonPermission
#print axioms MA.Statutes66.Statutes.custodialCapacity
#print axioms MA.Statutes66.Statutes.alarmFines
#print axioms MA.Statutes66.Statutes.confiscationOrder
#print axioms MA.Statutes66.Statutes.prisonIntervals
#print axioms MA.Statutes66.Statutes.aggregateSeries
#print axioms MA.Statutes66.Statutes.supervisedLeave
#print axioms MA.Statutes66.Statutes.priorMix
#print axioms MA.Statutes66.Statutes.impairmentGate
#print axioms MA.Statutes66.Statutes.threeBands
#print axioms MA.Statutes66.Statutes.premisesSeverity
#print axioms MA.Statutes66.Statutes.posterCosts
#print axioms MA.Statutes66.Statutes.rebuttablePossession
#print axioms MA.Statutes66.Statutes.authorityLimits
#print axioms MA.Statutes66.Statutes.buildingConsent
#print axioms MA.Statutes66.Statutes.aviationLicense
#print axioms MA.Statutes66.Statutes.additionalRestitution
#print axioms MA.Statutes66.Statutes.repeatedContact
#print axioms MA.Statutes66.Statutes.salesPenalties
#print axioms MA.Statutes66.Statutes.assemblyAuthority
#print axioms MA.Statutes66.Statutes.providerRenewal
#print axioms MA.Statutes66.Statutes.subscriberRecords
#print axioms MA.Statutes66.Statutes.gamingPremises
#print axioms MA.Statutes66.Statutes.quotationIntent
#print axioms MA.Statutes66.Statutes.orderEvidence
#print axioms MA.Statutes66.Statutes.sportsPayee
#print axioms MA.Statutes66.Statutes.patronage
#print axioms MA.Statutes66.Statutes.welfareDisclosure
#print axioms MA.Statutes66.Statutes.annualCharges
#print axioms MA.Statutes66.Statutes.antiqueDefense
#print axioms MA.Statutes66.Statutes.groceryDisplay
#print axioms MA.Statutes66.Statutes.abductionPurposes
#print axioms MA.Statutes66.Statutes.singleWitness
#print axioms MA.Statutes66.Statutes.sentenceBands
#print axioms MA.Statutes66.Statutes.placementAgency
#print axioms MA.Statutes66.Statutes.intentCustody
#print axioms MA.Statutes66.Statutes.remarriage
#print axioms MA.Statutes66.Statutes.pharmacyAccess
#print axioms MA.Statutes66.Statutes.acquittalCounts
#print axioms MA.Statutes66.Statutes.premisesProcess
#print axioms MA.Statutes66.Statutes.restaurantNotice
#print axioms MA.Statutes66.Statutes.animalCustody
#print axioms MA.Statutes66.Statutes.animalRestriction
#print axioms MA.Statutes66.Statutes.veterinaryRecord
#print axioms MA.Statutes66.Statutes.surveillancePrivacy
#print axioms MA.Statutes66.Statutes.valorBenefit
#print axioms MA.Statutes66.Statutes.victimReceipts
#print axioms MA.Statutes66.Statutes.directedMessages
#print axioms MA.Statutes66.Statutes.publisherNotice
#print axioms MA.Statutes66.Statutes.bookAppearances
#print axioms MA.Statutes66.Statutes.bookKnowledge
#print axioms MA.Statutes66.Statutes.bookPrerequisite
#print axioms MA.Statutes66.Statutes.injunctionClock
#print axioms MA.Statutes66.Statutes.publicationCaps
#print axioms MA.Statutes66.Statutes.juvenileDefense
#print axioms MA.Statutes66.Statutes.cinemaRoles
#print axioms MA.Statutes66.Statutes.audienceReaction
#print axioms MA.Statutes66.Statutes.adultPrivacy
#print axioms MA.Statutes66.Statutes.relationshipAge
#print axioms MA.Statutes66.Statutes.benefitProhibitions
#print axioms MA.Statutes66.Statutes.schoolEvents
#print axioms MA.Statutes66.Statutes.schoolTransition
#print axioms MA.Statutes66.Statutes.libraryCrossReference
#print axioms MA.Statutes66.Statutes.expressReferences
#print axioms MA.Statutes66.Statutes.schoolPermission
#print axioms MA.Statutes66.Statutes.worshipAssembly
#print axioms MA.Statutes66.Statutes.regularVendor
#print axioms MA.Statutes66.Statutes.funeralScale
#print axioms MA.Statutes66.Statutes.facilityReach
#print axioms MA.Statutes66.Statutes.publicCustody
#print axioms MA.Statutes66.Statutes.recognizance
#print axioms MA.Statutes66.Statutes.employmentAndCare
#print axioms MA.Statutes66.Statutes.localIdentity
#print axioms MA.Statutes66.Statutes.recidivistRange
#print axioms MA.Statutes66.Statutes.vagrancyPredicate
#print axioms MA.Statutes66.Statutes.peacefulAppeal
#print axioms MA.Statutes66.Statutes.suspiciousConduct
#print axioms MA.Statutes66.Statutes.collectionNotice
#print axioms MA.Statutes66.Statutes.juryProtection
#print axioms MA.Statutes66.Statutes.solicitationConsequences
#print axioms MA.Statutes66.Statutes.timeshareAccess
#print axioms MA.Statutes66.Statutes.receiverBond
#print axioms MA.Statutes66.Statutes.tattooTransition
#print axioms MA.Statutes66.Statutes.previousDischarge
#print axioms MA.Statutes66.Statutes.stateFarm
#print axioms MA.Statutes66.Statutes.speechThreshold
#print axioms MA.Statutes66.Statutes.paidExhibition
#print axioms MA.Statutes66.Statutes.executionLimits
#print axioms MA.Statutes66.Statutes.falseNotice
#print axioms MA.Statutes66.Statutes.eventClub

import Std
namespace MA.Road58.Road
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section19L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section1I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section20H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section221~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section241~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section30A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section30B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section31~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32E3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32E7~8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32G1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section32J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section33B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section34R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section39G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section3G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section40I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section51N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7N1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7R1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section8N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section26E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section28B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section20F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90F/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90K/Section9


/- Obligations, permissions, opportunities for a defense and presumptions
   are interpreted separately. A false gate never grants a license. -/
abbrev observed (police personal evidence investigation : Bool) :=
  personal ∨ evidence ∨ (police ∧ investigation)
abbrev fitReport (police personal evidence investigation effect ageAlone : Bool) :=
  observed police personal evidence investigation ∧ effect ∧ ¬ageAlone

--@ 27919 | 实际影响证据与非单凭年龄均成立时，调查路径只对执法人员新增许可；无影响证据的疾病诊断不够 | 假定112章列举医护在专业活动中或执法员，已有合理根据、善意说明、医学资料，调查须详述；许可与不报告豁免并存
theorem investigationOnly (p e i effect age : Bool) :
    (fitReport true p e i effect age ∧ ¬fitReport false p e i effect age ↔
      ¬p ∧ ¬e ∧ i ∧ effect ∧ ¬age) ∧ ¬fitReport true true true true false false := by
  cases p <;> cases e <;> cases i <;> cases effect <;> cases age <;> decide

abbrev reviewDuty (days : Nat) (considered : Bool) := days ≤ 30 ∧ considered
abbrev consultGate (registrar specialists board : Bool) := registrar ∧ specialists ∧ board
abbrev boardComposition (physicians optometrists chiropractic : Nat) :=
  physicians+optometrists+chiropractic = 15 ∧ optometrists ≤ 1 ∧ chiropractic ≤ 1

--@ 27919 28136 | 卫生主管制定功能障碍规则须咨询登记官、专家和§8C委员会，合规委员会至少13医师；个案30日审查即使按时仍须在决定中考虑报告 | 15名任命者按资格互斥计数，不含主席，登记官任命且主管同意，个案已收合规报告且涉及发照或暂停
theorem advisoryBoard (p o c : Nat) (ok : boardComposition p o c) :
    13 ≤ p ∧ (p=13 ↔ o=1 ∧ c=1) ∧ ¬consultGate true true false ∧
    ¬reviewDuty 30 false ∧ ¬reviewDuty 31 true := by
  unfold boardComposition at ok
  refine ⟨by omega,by omega,by decide,by decide,by decide⟩

abbrev windowApplication (written attested sensitive : Bool) := written ∧ attested ∧ sensitive
abbrev stickerStage (granted issued posted : Bool) := (granted → issued) ∧ (issued → posted)
--@ 28136 28152 | 私客车光敏豁免的合规书面申请与委员会认定形成授予义务，已授予后发贴和张贴不可相互替代 | 车主或驾驶员，州内有照医师书面证明必要，委员会认定光敏，贴驾驶员紧邻侧窗；主管登记另核，不把应授当已授
theorem photosensitivity (w a s i p : Bool) :
    (windowApplication w a s ∧ ¬stickerStage true i p ↔ w ∧ a ∧ s ∧ (¬i ∨ ¬p)) ∧
    ¬windowApplication true false true := by
  cases w <;> cases a <;> cases s <;> cases i <;> cases p <;> decide

abbrev opticsReading (mirrors : Bool) (reflected throughLight : Nat) :=
  mirrors ∧ (reflected ≤ 35 ∨ 35 ≤ throughLight)
--@ 28152 | 第四例外按反射或透光的文字读法，与误作两者均需的差集为双镜合规且两个测量同低或同高的精确区域 | 仅审计§9D(4)后窗文字，整数百分比，合格双镜后视清楚，排其他例外，不评价实际检验标准
theorem reflectanceText (r t : Nat) (m : Bool) :
    (opticsReading m r t ∧ ¬(m ∧ r ≤ 35 ∧ 35 ≤ t) ↔
      m ∧ ((r ≤ 35 ∧ t < 35) ∨ (35 < r ∧ 35 ≤ t))) := by
  cases m <;> simp [opticsReading] <;> omega

abbrev blindStop (approach crossing blind dog cane : Bool) :=
  approach ∧ crossing ∧ blind ∧ (dog ∨ cane)
abbrev stopSignal (electrical signal handDown : Bool) :=
  if electrical then signal = true else handDown = true
--@ 27858 27859 | 视障行人试过街，导盲犬和举起合色手杖任一触发全停；停车影响他车且电信号缺失时还须先作手臂向下信号 | 接近的机动车，含部分盲，完全缺失提示亦不消灭普通行人权利或证明过失，已做必要避伤措施
theorem guideAndStop (dog cane stopped downward : Bool) :
    (blindStop true true true dog cane ∧ ¬(stopped ∧ stopSignal false false downward) ↔
      (dog ∨ cane) ∧ (¬stopped ∨ ¬downward)) ∧
    blindStop true true true false true ∧ blindStop true true true true false := by
  cases dog <;> cases cane <;> cases stopped <;> cases downward <;> decide

abbrev donorAccess (registered approved idPurpose : Bool) := registered ∧ approved ∧ idPurpose
abbrev donorQuestion (applies asked : Bool) := applies → asked
--@ 28137 28138 | 身份证申请人须书面被问捐赠意向，已问不等于获准向采购机构提供捐赠者身份资料，须已登记且限识别目的 | 已发§8E证，限服务州内并有双重适格的器官采购机构，§8D电子传送；未判一般隐私法
theorem registeredDonor (registered purpose : Bool) :
    (donorQuestion true true ∧ ¬donorAccess registered true purpose ↔ ¬registered ∨ ¬purpose) ∧
    ¬donorQuestion true false := by cases registered <;> cases purpose <;> decide

abbrev idGate (age : Nat) (resident license documents : Bool) :=
  resident ∧ 14 ≤ age ∧ ¬license ∧ documents
abbrev designation (kind : Nat) (demandsProof : Bool) := kind < 3 ∧ ¬demandsProof
--@ 28138 28147 | X、M、F均不得要求性别证明，未免身份证一般材料；发证时无有效驾照是卡面所指时点 | 限本州居民，合法在境期间另已满足，性别数字0、1、2对应该三项，不把发证时点状态推至将来或联邦用途
theorem genderEvidence (age kind : Nat) (license : Bool) (k : kind < 3) :
    (idGate age true license true ∧ designation kind false ↔ age ≥ 14 ∧ ¬license) ∧
    ¬designation kind true ∧ ¬idGate age true license false := by simp [idGate,designation,k]

abbrev snapshotID (licensedThen sealedCard inscription : Bool) :=
  ¬licensedThen ∧ sealedCard ∧ inscription
--@ 28142 | 身份证按发证日无有效照封装标明不排除后来领照满足驾驶资格，两时点合并会误拒 | 私车普通本州驾驶，现年满16且其他驾驶条件满足，未暂停，卡只作历史说明不代驾驶证，未判留卡权
theorem laterLicense (thenLicensed nowLicensed : Bool) :
    (snapshotID thenLicensed true true ∧ nowLicensed ↔ ¬thenLicensed ∧ nowLicensed) ∧
    (¬(snapshotID nowLicensed true true ∧ nowLicensed)) := by
  cases thenLicensed <;> cases nowLicensed <;> decide

abbrev shortID (present term : Nat) (known : Bool) :=
  12 ≤ present ∧ 12 ≤ term ∧ term < 60 ∧ (if known then term = present else term ≤ 12)
--@ 28138 | 自申请至签发同日且合法停留至少12月，未给可信离境日期时短证只剩12月，已知日期则须同期 | 以整月计，无治疗延期或续发，present在未知分支仅代表已证最低期限，不推实际停留日期
theorem durationIntersection (m t : Nat) :
    (shortID m t false ↔ 12 ≤ m ∧ t = 12) ∧
    (shortID m t true ∧ shortID m t false ↔ m = 12 ∧ t = 12) := by
  simp [shortID]; omega

abbrev cardReturn (duplicate found canceled : Bool) := (duplicate ∧ found) ∨ canceled
abbrev forbiddenCard (canceled held : Bool) := canceled ∧ held
--@ 28140 28141 28144 | 补证后找回原证须即交，不必先证已注销；已注销则须交且不得持有 | 仅比较这两个交还路径和已注销持有禁令，非伪卡，不从补发推断注销
theorem surrenderNotCancellation (d f c : Bool) :
    (cardReturn d f c ∧ ¬forbiddenCard c true ↔ d ∧ f ∧ ¬c) ∧
    cardReturn false false true ∧ forbiddenCard true true := by
  cases d <;> cases f <;> cases c <;> decide

abbrev addressReport (idCard written old new : Bool) (days : Nat) :=
  written ∧ new ∧ (idCard → old) ∧ days ≤ 30
--@ 28143 27949 | 同一人有身份证并登记车辆，迁址书面报告只列新址时在30日内仍不满足身份证明列双址要求 | 同时改变卡示和居址，§26A只检所列变更内容，不判未附旧址的行政表格是否合规，主管可另更新
theorem addressContents (old : Bool) (d : Nat) :
    (addressReport false true old true d ∧ ¬addressReport true true old true d ↔
      ¬old ∧ d ≤ 30) := by cases old <;> simp [addressReport]

abbrev voterMove (licenseForm optedOut : Bool) := licenseForm ∧ ¬optedOut
--@ 28145 27949 | 在州驾照迁址表明示排除选民地址变更时，州内按时报告仍可成立但联邦默认通知效果消失 | §8L转引旧42 USC 1973gg–3，现52 USC 20504(d)，仅已登记者合规驾照变址表，不推州自动登记
theorem electionAddress (out : Bool) (d : Nat) :
    (addressReport false true true true d ∧ ¬voterMove true out ↔ d ≤ 30 ∧ out) := by
  cases out <;> simp [addressReport,voterMove]

abbrev federalTransmission (lead elapsed : Nat) :=
  elapsed ≤ if 1 ≤ lead ∧ lead ≤ 5 then 5 else 10
--@ 28145 | 驾照渠道受理完整选民申请时，登记截止前1至5日受理比普通10日转交期限少五日 | §8L引52 USC 20504(e)，登记截止日当天不在研究范围，限向适格州选举官转送，不决定登记结果
theorem electionTransmission (lead elapsed : Nat) (h : lead > 0) :
    (elapsed ≤ 10 ∧ ¬federalTransmission lead elapsed ↔
      lead ≤ 5 ∧ 6 ≤ elapsed ∧ elapsed ≤ 10) := by
  unfold federalTransmission; split <;> omega

abbrev licensePath (age days : Nat) (ordinary returned unlifted : Bool) :=
  age ≥ 16 ∧ (ordinary ∨ (returned ∧ days ≤ 45)) ∧ ¬unlifted
--@ 27848 | 仅持海外军方签发许可证返国者在45日与46日的资格差异，未恢复的本州停权排除两路 | 给定符合境外现役返回条件、随身持证，其余学员外州配偶等另路均排除，停权后尚无恢复或新照
theorem returnLicense (age : Nat) (localLicense suspended : Bool) :
    (licensePath age 45 localLicense true suspended ∧
      ¬licensePath age 46 localLicense true suspended ↔
      age ≥ 16 ∧ ¬localLicense ∧ ¬suspended) := by
  cases localLicense <;> cases suspended <;> simp [licensePath]

abbrev carryRental (original copy agreement : Bool) := original ∨ (copy ∧ agreement)
abbrev substituted (d : Nat) (receipt inspection suspension : Bool) :=
  d < 60 ∧ (receipt ∨ (inspection ∧ ¬suspension))
--@ 27850 | 租车登记证复印件须配租约，因检查交回携带书面要求的60日替代不能扩至暂停交回 | 无原证，非豁免主体，按签发日计第0日起60日，非吊销，不能及时签发的收费收据是另路
theorem documentPaths (c a : Bool) (d : Nat) :
    (carryRental false c a ∧ substituted d false true false ↔ c ∧ a ∧ d < 60) ∧
    ¬substituted d false true true := by cases c <;> cases a <;> simp [carryRental,substituted]

abbrev learnerCar (minor night emancipated qualified parent : Bool) :=
  qualified ∧ (minor ∧ night → emancipated ∨ parent)
--@ 28135 | 普通车学员证虽可替代驾照，未满18非独立未成年人凌晨仅有合格非监护陪驾仍视为无照 | 16岁以上学员证在手，陪驾21岁以上有照一年经验且邻座，限0至5时内部，非摩托或轻便车
theorem learnerNight (minor night independent relative : Bool) :
    (¬learnerCar minor night independent true relative ↔
      minor ∧ night ∧ ¬independent ∧ ¬relative) ∧
    ¬learnerCar false false true false true := by
  cases minor <;> cases night <;> cases independent <;> cases relative <;> decide

abbrev attempts (first second : Nat) := first ≤ 6 ∧ second ≤ 6
--@ 28135 | 足两年学员证共考12次仅两年各六满足次数上限，只查总数漏掉不均匀分配 | 证持续有效，未先获驾照，按签发周年，较短许可另算
theorem annualAttempts (a b : Nat) (h : a+b=12) :
    (attempts a b ↔ a=b) ∧ ¬attempts 5 7 ∧ attempts 6 6 := by unfold attempts; omega

abbrev employerFine (repeatOffense : Bool) (f : Nat) :=
  if repeatOffense then 1000 ≤ f ∧ f ≤ 1500 else f ≤ 1000
--@ 27851 | 明知付酬聘无照驾驶者时，初犯和再犯单罚区间交点仅1000美元 | 限(a)罚金上限和再犯范围，非车主许可或违锁，未计算可能拘禁和登记处分
theorem hireFine (f : Nat) :
    (employerFine false f ∧ employerFine true f ↔ f=1000) := by simp [employerFine]; omega


abbrev officerCall (inDuty writtenDirective federal : Bool) :=
  inDuty ∧ (writtenDirective ∨ federal)
abbrev deviceGate (hand inDuty writtenDirective federal : Bool) :=
  hand ∧ officerCall inDuty writtenDirective federal
--@ 27852 27853 | 公共汽车运营中免提亦受专禁，一手握盘只满足一般条件；即使公务也须符合书面指引或联邦主管命令 | 列明机构所有或授权公共客车，成年人，不触8M或13B独立限制，无紧急抗辩，非指铁道船舶也有方向盘要求
theorem noHandsFreeShortcut (h duty written federal : Bool) :
    (h ∧ ¬deviceGate h duty written federal ↔ h ∧ (¬duty ∨ (¬written ∧ ¬federal))) ∧
    deviceGate true true false true ∧ ¬deviceGate true false false true := by
  cases h <;> cases duty <;> cases written <;> cases federal <;> decide

abbrev defenseCall (disabled aid safety crash : Bool) := disabled ∨ aid ∨ safety ∨ crash
abbrev surchargeEvent (violation roadway : Bool) := violation ∧ roadway
--@ 27852 | 车辆未瘫痪仍可因车上医疗需要取得抗辩，非机动车道场景无本条加费不等于无500元罚则 | 移动电话联系他人报告法定紧急情形且能举证；违例是否最终成立给定，分开看抗辩与加费条件
theorem defenseAndInsurance (aid violation : Bool) :
    (defenseCall false aid false false ↔ aid) ∧
    (surchargeEvent violation true ∧ ¬surchargeEvent violation false ↔ violation) := by
  cases aid <;> cases violation <;> decide

abbrev duckCoach (camera proximity guide : Bool) := camera ∧ proximity ∧ ¬guide
--@ 27856 | 收费水陆观光车即有盲区摄像头也不能免近距感应器，设备齐备仍禁止司机兼导游 | 公共道路运行，其他规定设备齐全，未涉及船舶水上运营
theorem guideBar (p g : Bool) :
    (¬duckCoach true p g ↔ ¬p ∨ g) ∧ ¬duckCoach true true true := by
  cases p <;> cases g <;> decide

abbrev redRevocation (ended unauthorized : Bool) := ended ∨ unauthorized
abbrev sirenPermission (duty callFire registrar : Bool) := (callFire ∧ duty) ∨ registrar
--@ 27864 28107 | 召唤消防员自有车值勤可落警报器例外，红灯许可滥用仍须撤销，终止任务同样触发 | 车主有召唤消防员身份，注册官无另授权，已发红灯证且未终职时仍须按用途启用；书面撤证请求另属裁量
theorem warningDevices (d u : Bool) :
    (sirenPermission d true false ∧ redRevocation false u ↔ d ∧ u) ∧
    redRevocation true false := by cases d <;> cases u <;> decide

abbrev pedestrianRule (writing published : Bool) := writing ∧ published
abbrev zoneRule (stateRoad approval : Bool) := stateRoad → approval
--@ 27873 27874 | 接纳两条的市镇，普通道路安全区不待州批准，行人规则须书面批准与刊登；州公路另需批准 | 其他授权给定，非波士顿、适当本地报纸已刊，20英里安全区依法标示，区别批准要求
theorem municipalApproval (p : Bool) :
    (zoneRule false p ∧ ¬pedestrianRule p true ↔ ¬p) ∧
    ¬zoneRule true false ∧ ¬pedestrianRule true false := by cases p <;> decide

abbrev pedestrianFine (previous : Nat) := if previous < 3 then 1 else 2
--@ 27873 | 同一法院辖区同历年内行人规则第四件始2美元，把另一辖区记录并入只在跨过3个既往时多算 | 限规则本身违规走非刑事结案，非拒报姓名地址，按同一人
theorem districtAggregation (here there : Nat) :
    (pedestrianFine (here+there) > pedestrianFine here ↔ here<3 ∧ here+there≥3) := by
  unfold pedestrianFine; split <;> split <;> omega

abbrev bikeUse (speed : Nat) (permit federal : Bool) := speed ≤ 25 ∧ permit ∧ federal
abbrev scooterUse (speed : Nat) (permit federal night rider : Bool) :=
  speed ≤ 20 ∧ permit ∧ federal ∧ ¬night ∧ ¬rider
--@ 27889 27890 27892 | 机动自行车与滑板车均须联邦标准及有效证件，日间单人速度分隔区为20以上至25，后者即使低速也禁载客 | 16岁以上、道路允许、含合格学员证、头盔信号等已满足，单位英里每时
theorem smallVehicleBand (v : Nat) (p f : Bool) :
    (bikeUse v p f ∧ ¬scooterUse v p f false false ↔ p ∧ f ∧ 20<v ∧ v≤25) ∧
    ¬scooterUse 10 true true false true ∧ ¬scooterUse 10 true true true false := by
  cases p <;> cases f <;> simp [bikeUse,scooterUse] <;> omega

abbrev saleBike (sticker plate paid : Bool) := (sticker ∨ plate) ∧ paid
abbrev saleLow (font retention : Nat) (signed copied : Bool) :=
  10 ≤ font ∧ 2 ≤ retention ∧ signed ∧ copied
--@ 27891 27894 | 同商家两项销售合规取交集，机动自行车牌可替贴但仍须缴转费用，低速车已签并留两年不能替交客户副本 | 分开两笔合资格交易，编号和公示文本合规，字体点数、实存年数，不把保留瑕疵等同未提供每次罚25
theorem pairedSales (fee copy : Bool) :
    (saleBike false true fee ∧ saleLow 10 2 true copy ↔ fee ∧ copy) ∧
    ¬saleLow 9 3 true true ∧ ¬saleBike false false true := by cases fee <;> cases copy <;> decide

abbrev crossingBand (base beforeRoad afterRoad crossed : Nat) (control : Bool) :=
  beforeRoad ≤ base ∧ afterRoad ≤ base ∧ base ≤ crossed ∧ crossed ≤ base+15 ∧ control
--@ 27893 27894 | 低速车横穿限速高于30的道路时，受控路口两端均合限才保留31至45横穿窗口，不是沿线行驶许可 | §1F结合§1G法定告知解释45端点，整数英里每时，排禁行标识、地方禁令与限制出入等，横穿安全
theorem throughNotAlong (x y z : Nat) (control : Bool) (h : 30 < z) :
    (crossingBand 30 x y z control ↔ max x y ≤ 30 ∧ z ≤ 45 ∧ control) ∧
    ¬crossingBand 30 30 31 45 true ∧ crossingBand 30 30 30 45 true := by
  cases control <;> simp [crossingBand] <;> omega

abbrev midRange (v : Nat) := 30<v ∧ v≤40
abbrev trikeRestriction (v : Nat) := 30≤v ∧ v≤40
--@ 27895 27896 | 平地能力速度恰30可进入封闭三轮限制裁量带但未入非低速车特设登记带 | 假设速度口径一致，三轮具原产证等且未曾登记，另一类型满足相应联邦标准，均公路设计，不把裁量当已限制
theorem cabBoundary (v : Nat) :
    (trikeRestriction v ∧ ¬midRange v ↔ v=30) ∧
    (midRange v → trikeRestriction v) := by unfold midRange trikeRestriction; omega

abbrev noiseClass (wheels : Nat) (cab : Bool) := wheels ≤ 3 ∧ ¬cab
abbrev noiseLimit (zone : Nat) := if zone ≤ 45 then 82 else 86
abbrev enforceReading (zone db : Nat) := noiseLimit zone + 2 < db
--@ 28124 28125 28126 | 按声级定义及规定实测，限速45与46区执法界线仅在大于84且不高于88分贝出现差异；非50英尺另调 | 限在用公路注册摩托、标准车道中央50英尺、无权重注明按A计，把正2作为执法容差；§7S首句编号异常，仅条件采用术语
theorem noiseShift (db : Nat) :
    (enforceReading 45 db ∧ ¬enforceReading 46 db ↔ 84<db ∧ db≤88) ∧
    ¬noiseClass 3 true ∧ noiseClass 3 false := by
  simp [noiseClass,enforceReading,noiseLimit]

abbrev measuredLimit (zone distance adjustment : Nat) :=
  noiseLimit zone + (if distance=50 then 0 else adjustment) + 2
--@ 28125 28126 | 执法把非标准距离的正向修正叠加容差时，漏修正错拦的读数恰介于两界间 | 假设规程对应正向修正值，未从条文自行制定系数；仅在用公路车
theorem distanceAdjustment (v dist db adj : Nat) (h : dist ≠ 50) :
    (enforceReading v db ∧ db ≤ measuredLimit v dist adj ↔
      noiseLimit v + 2 < db ∧ db ≤ noiseLimit v+2+adj) := by
  simp [enforceReading,measuredLimit,h]; omega


abbrev commercialBase (capacity : Nat) (heavy hazmat : Bool) :=
  heavy ∨ capacity > 16 ∨ hazmat
abbrev commercialForNine (capacity : Nat) (heavy hazmat : Bool) :=
  commercialBase capacity heavy hazmat ∨ capacity ≥ 16
abbrev firstStateMinimum (capacity : Nat) (hazmat : Bool) :=
  if capacity > 15 ∨ hazmat then 180 else 90

--@ 28292 28307 | 座位恰16含司机、无重量或危险品入口时，§9专门纳入联邦定义改变§1字面筛选，§9(E½)首次违反停运令落180日档 | 商业客运设计人数，49 CFR 383.5其他入口排除，无适用豁免。仅比较州文义，不推第16人以下联邦驾驶资格或最终停驾天数
theorem sixteenthSeat (c : Nat) (h p : Bool) :
    (commercialForNine c h p ∧ ¬commercialBase c h p ↔ c=16 ∧ ¬h ∧ ¬p) ∧
    firstStateMinimum 16 false = 180 ∧ firstStateMinimum 15 false = 90 := by
  cases h <;> cases p <;> simp [commercialForNine,commercialBase,firstStateMinimum] <;> omega

--@ 28307 | 联邦首违最低180日与州普通档合查时，加入州内客运或危险品档对下限交集没有增量 | 假定同时落49 USC 31310的180天要求及州§9(E½)，仅比下限，非合并执行或定实际禁驾
theorem federalFloor (n : Nat) (p : Bool) :
    max 180 (firstStateMinimum n p) = 180 := by
  unfold firstStateMinimum; split <;> decide

abbrev disqualTest (refusal tested : Bool) (hundredths : Nat) :=
  refusal ∨ (tested ∧ 4 ≤ hundredths)
abbrev swornFile (consent suspicion warned : Bool) := consent ∧ suspicion ∧ warned
--@ 28294 28292 | 商用驾驶已被依法要求及告知时，拒检或检测至少0.04各触发宣誓报告，误作双需将全漏互斥样本 | 本州公路，已合法拦查、有相当理由，互斥完整样本，浓度以每100毫升血或210升呼气的百分之一克计
theorem refusalExclusive (r t : Bool) (v : Nat) (h : r ≠ t) :
    (swornFile true true true ∧ disqualTest r t v ∧ ¬(r ∧ t ∧ v≥4) ↔
      r ∨ v≥4) ∧ disqualTest false true 4 ∧ ¬disqualTest false true 3 := by
  cases r <;> cases t <;> simp_all [swornFile,disqualTest]

abbrev disqualification (count : Nat) (hazard : Bool) : Option Nat :=
  if 2 ≤ count then none else some (if hazard then 3 else 1)
--@ 28294 28307 | 一拒与一达标分属不同事件并有相应定罪时，两条混合计数均进入终身路径，初次载应标示危险品则三年 | 已收两份合格报告，第二案§9(A)定罪，首次拒呼气检，排重复事件，none代表初始终身，未判后续缩短
theorem mixedEvents (r p : Nat) (h : 0 < r) (h' : 0 < p) :
    disqualification (r+p) false = none ∧ disqualification 1 true = some 3 ∧
    disqualification 1 false = some 1 := by
  have hp : 2 ≤ r+p := by omega
  simp [disqualification,hp]

abbrev outboundNotice (cdl commercial parking : Bool) := ¬parking ∧ (cdl ∨ commercial)
abbrev employerNotice (elsewhere parking : Bool) (day : Nat) :=
  (¬parking ∧ day ≤ 30, ¬parking ∧ elsewhere)
--@ 28295 28301 | 外州持照者在麻州非停车定罪，CDL持有与商用车二择一触发十日转告；本州商用司机州内定罪仍须30日内书面报雇主 | 对比两个司机，各属交通管制违例。对本州司机另报登记官的分支仅外州或加拿大省，未套30日
theorem noticesAcrossBorder (cdl cmv : Bool) (d : Nat) :
    (outboundNotice cdl cmv false ∧ d ≤ 10 ↔ (cdl ∨ cmv) ∧ d ≤ 10) ∧
    (employerNotice false false 30).1 ∧ ¬(employerNotice false false 30).2 ∧
    ¬outboundNotice true true true := by simp [outboundNotice]

abbrev hireHistory (required provided certified : Bool) (years : Nat) :=
  required ∧ provided ∧ certified ∧ years ≥ 10
abbrev checkStates (cdlis ndr states : Bool) (years : Nat) :=
  cdlis ∧ ndr ∧ states ∧ 10 ≤ years
--@ 28301 28302 28300 28306 | 就业十年经历与申请CDL的十年持照州资料不可互替，雇主须要求且司机须提供认证，登记官另查系统和各州 | 雇主名单地址期间原因均满足，持照州已依§2全报，§8资料须调取查过，联邦其余事项给定
theorem tenYearHistories (years : Nat) (r cert n : Bool) :
    (hireHistory r true cert years ∧ checkStates true n true years ↔
      years ≥ 10 ∧ r ∧ cert ∧ n) ∧ ¬hireHistory false true true 10 ∧
    ¬checkStates true true false 10 := by
  cases r <;> cases cert <;> cases n <;> simp [hireHistory,checkStates]

abbrev oldLicenses (elapsed count : Nat) := count ≤ 1 ∨ elapsed < 10
abbrev hiringBar (known banned : Bool) (elapsed count : Nat) :=
  known ∧ (banned ∨ ¬oldLicenses elapsed count)
--@ 28300 28302 | 驾驶者与雇主十日多证过渡只及多证理由，不能治愈停权或申领前未交回他州CDL | 签发日为第0日，雇主明知，§6限另州已持CDL申请人须先交全部证件；不假定重复发照有效
theorem dualLicenses (d : Nat) (ban : Bool) :
    (oldLicenses d 2 ∧ hiringBar true ban d 2 ↔ d < 10 ∧ ban) ∧
    oldLicenses 9 2 ∧ ¬oldLicenses 10 2 := by
  cases ban <;> simp [oldLicenses,hiringBar]

abbrev issueCDL (nonlocal surrendered suspended : Bool) :=
  (nonlocal → surrendered) ∧ ¬suspended
--@ 28304 28300 | §2如实声明不持多辖区CDL者，若仍持一外州CDL仍须依§6交回各州证件，不能用签发后十日替代 | 固定现一辖区CDL、本州居民申请新照，考试等已齐，仅核交证、暂停及十日规则
theorem priorSurrender (returned : Bool) :
    (oldLicenses 1 2 ∧ ¬issueCDL true returned false ↔ ¬returned) ∧
    ¬issueCDL false true true := by cases returned <;> decide

abbrev recognized (northern mexican cleared : Bool) :=
  (northern ∨ mexican) ∧ cleared
abbrev notLocalBar (residentDays : Nat) := residentDays < 30
--@ 28299 28305 | 认可外州等商照的§16文字与居住满30日的§7禁令有交集，按两条件都查的模型将排除该交集 | 仅候选解释，北美合规外州或加拿大、或墨西哥适格认可，未停权禁驾，§16 notwithstanding与§7的位阶未裁定
theorem residenceOverlap (north mexico clear : Bool) (d : Nat) :
    (recognized north mexico clear ∧ ¬notLocalBar d ↔
      (north ∨ mexico) ∧ clear ∧ d≥30) ∧
    recognized true false true ∧ ¬notLocalBar 30 := by
  simp [recognized,notLocalBar,and_assoc]

abbrev learnerCMV (valid companion beside instruction barred : Bool) :=
  valid ∧ companion ∧ beside ∧ instruction ∧ ¬barred
--@ 28303 28304 | 商用学员在公路有证且合格陪驾仍需邻座指导，停运令或禁驾使该路径失效 | 车类相符，本州学员证不超12月，未获联邦相容豁免，非一般持证人路径
theorem instructorPosition (seat instruct bar : Bool) :
    (¬learnerCMV true true seat instruct bar ↔ ¬seat ∨ ¬instruct ∨ bar) := by
  cases seat <;> cases instruct <;> cases bar <;> decide

abbrev thirdPartySkills (same agreement authorized : Bool) := same ∧ agreement ∧ authorized
--@ 28304 28298 | 登记官有章内规章及协议权，设第三方考试规则不替代合规协议，协议本身也不替代相同考试与授权 | 以§6实质限制具体化一般裁量，协议须合49 CFR 383.75，一般规则不当成已订协议或强制外包
theorem privateExam (same signed : Bool) :
    (¬thirdPartySkills same signed true ↔ ¬same ∨ ¬signed) ∧
    ¬thirdPartySkills true true false := by cases same <;> cases signed <;> decide

abbrev recordRequest (employer fee : Bool) := employer → fee
--@ 28296 | 驾驶记录由雇主或潜在雇主申请须付费，同一资料由他州发证机构索取另受30日及至少10年双界约束 | 已正式请求，未把雇主条件套至州际路径，费按§33另定
theorem recordSpan (d years : Nat) :
    ¬recordRequest true false ∧ recordRequest false false ∧
    (¬(d ≤ 30 ∧ years ≥ 10) ↔ d>30 ∨ years<10) := by
  simp [recordRequest]; omega

abbrev carrierKnowledge (k driver truck carrier : Bool) :=
  k ∧ (driver ∨ truck ∨ carrier)
abbrev penaltyEdition (day : Nat) (outOfService : Bool) :=
  if day < 20250805 then (if outOfService then 11000 else 10000)
  else 0
--@ 28302 28292 | 仅承运经营受停运令仍触发明知准驾禁令且驾驶者不得违令，2025年8月5日改为引联邦罚表；道口旧上限不同 | 固定有效命令及驾驶违令事实，旧额为雇主民罚上限，0是新法转引标记非零罚款；新额与联邦实施另核
theorem orderTransition (k : Bool) :
    (carrierKnowledge k false false true ↔ k) ∧
    penaltyEdition 20250804 true = 11000 ∧ penaltyEdition 20250804 false = 10000 ∧
    penaltyEdition 20250805 true = 0 ∧ penaltyEdition 20250805 false = 0 := by cases k <;> decide

abbrev crossRevocation (notice foreignSuspended issued : Bool) :=
  notice ∧ foreignSuspended ∧ issued
--@ 27909 28306 | 收到他州正式停权通知，已发照即无事前听证撤销；后来他州恢复仅打开重申请路径 | §22(c)与90F §8交集，已核收件形式及主体，未把仅交通定罪自动当成停权，未判重申请结果
theorem interstateRemedy (n s issued : Bool) :
    (crossRevocation n s issued ∨ crossRevocation n s (!issued) ↔ n ∧ s) ∧
    ¬crossRevocation true false true := by cases n <;> cases s <;> cases issued <;> decide


abbrev regulatoryWaiver (promulgated consistent : Bool) := promulgated ∧ consistent
--@ 28297 28303 | CDL一般规则制定权不能使不合联邦法的豁免生效，授权和实际制定分开 | 核必要规则下的豁免门槛，无联邦相容认定不作当然免除
theorem federalConsistency (consistent : Bool) :
    (regulatoryWaiver true consistent ↔ consistent) ∧ ¬regulatoryWaiver false consistent := by
  cases consistent <;> decide

abbrev reinstatement (parking freight part acquitted : Bool) :=
  ¬parking ∧ ¬freight ∧ part ∧ acquitted
--@ 27914 28226 | §22已撤证且后来法院无罪，§22D包括部分因该违章，误限唯一原因会漏混合理由 | 仅§22被覆盖处分，依90C §1排地方停车和159B，非撤诉、拒检独立处分或其他禁驾
theorem partialGround (parking freight acquittal other : Bool) :
    (reinstatement parking freight true acquittal ∧
      ¬reinstatement parking freight (!other) acquittal ↔
      ¬parking ∧ ¬freight ∧ acquittal ∧ other) := by
  cases parking <;> cases freight <;> cases acquittal <;> cases other <;> decide

abbrev ordinarySuspension (notice request length : Nat) (complete incapable : Bool) :=
  notice ≥ 14 ∧ (request ≤ 14 → complete) ∧ (incapable ∨ length ≤ 30)
--@ 27909 | 普通不当操作暂停，及时请求必须等听证完结；超30日另需无能力认定，紧急路径不同 | §22(b)无其他法定例外，按通知日算请求天数，决定有正当根据；非(a)公共即时威胁
theorem preHearing (days : Nat) (done unable : Bool) :
    (ordinarySuspension 14 14 days done unable ↔ done ∧ (unable ∨ days≤30)) ∧
    ¬ordinarySuspension 13 15 days true true := by simp [ordinarySuspension]

abbrev appealDay (date days : Nat) := days ≤ if 20250701 ≤ date then 30 else 10
--@ 27951 | 第28条修订只把第11至30日申请加入通常上诉窗口，及时上诉本身不停止原决定 | 2025 c9 §§36、37、138，决定与申请同侧、无过渡争议，不含另有特别司法复核路径
theorem appealDelta (d : Nat) :
    (appealDay 20250701 d ∧ ¬appealDay 20250601 d ↔ 11≤d ∧ d≤30) := by
  simp [appealDay]; omega

abbrev debtStop (insured : Nat) (mixed separate indemnified : Bool) :=
  insured < 5000 ∧ (¬mixed ∨ separate) ∧ ¬indemnified
--@ 27911 | 财损和伤亡混合判决仅单独认定财损才进程序，保险额恰5000或具特定担保均排除 | 已听证且满足法院故意拒付认定、通知和时限，保险限事故时获准保单，另有恢复路径
theorem mixedJudgment (i : Nat) (s b : Bool) :
    (debtStop i true s b ↔ i<5000 ∧ s ∧ ¬b) ∧ ¬debtStop 5000 false true false := by
  simp [debtStop]

abbrev habitual (clean six : Bool) (major all : Nat) :=
  ¬(clean ∧ six) ∧ (3≤major ∨ 12≤all)
abbrev ordinaryReturn (years : Nat) (course exam : Bool) := years≥4 ∧ course ∧ exam
--@ 27916 | 五年内三件重项或十二件计入项，初无前科且全部六小时内合一可移除任一入口 | 限多件、六小时同一组全部，all含重项，计入项须可停权至少30日且应报告；听证和本人认定另核
theorem shortCluster (m n : Nat) (priorFree : Bool) :
    (habitual false true m n ∧ ¬habitual priorFree true m n ↔
      priorFree ∧ (m≥3 ∨ n≥12)) := by cases priorFree <;> simp [habitual] <;> omega

abbrev hardshipSlot (traffic served : Bool) (months : Nat) :=
  if traffic then 12 ≤ months else served ∧ months < 60
--@ 27916 27910 | 惯常违章困难听证与普通恢复至少相隔三年门槛；特定毒品处分服刑已毕可在剩余期请求困难听证 | 前者以周年届满后算，后者限列举94C §32E且假定五年停权期和定罪起算，均不保证获照
theorem hardshipThreshold (years : Nat) :
    (hardshipSlot true false (12*years) ∧ ¬ordinaryReturn years true true ↔
      1≤years ∧ years<4) ∧ hardshipSlot false true 6 ∧ ¬hardshipSlot false false 6 := by
  simp [hardshipSlot,ordinaryReturn]; omega

abbrev specialTrash (litter knows permits : Bool) := litter ∨ (knows ∧ permits)
abbrev trashInTwelve (days : Nat) := 30 ≤ days ∧ days ≤ 7
--@ 27917 27916 | 司机亲扔垃圾或明知放任乘客任一触发至多七日停权审查，单靠这七日达不到习惯违章的30日标准 | 听证后可裁量，限§22F十二件标准，不据§20一般罚金推定与停权并罚
theorem litterHearing (l k p : Bool) :
    (specialTrash l k p ∧ ¬l ↔ ¬l ∧ k ∧ p) ∧ (∀ d, ¬trashInTwelve d) := by
  refine ⟨?_,by intro d; unfold trashInTwelve; omega⟩
  cases l <;> cases k <;> cases p <;> decide

abbrev rule20 (undesignated prior : Bool) (fine : Nat) :=
  if undesignated then (if prior then 35≤fine ∧ fine≤75 else fine≤35)
  else (if prior then 500≤fine ∧ fine≤1000 else fine≤500)
--@ 27898 | 未曾签发驾照且无§10例外者第二次定罪罚金与§20一般兜底二犯区间完全不交 | 本州须领照、非停权复驾、同12个月内仅两次，限金额不判罪
theorem specialUnlicensed (f : Nat) :
    ¬(rule20 true true f ∧ rule20 false true f) ∧
    rule20 false true 500 ∧ ¬rule20 true true 500 := by
  simp [rule20]; omega

abbrev parkingTag (special accepted triplicate numbered secured : Bool) :=
  accepted ∧ triplicate ∧ secured ∧ (special → numbered)
abbrev tagTamper (regular unlawful : Bool) := regular ∧ unlawful
--@ 27899 27900 27903 | 两种停车程序依法附车通知均受防损保护，§20A½预编号要求不能用三联取代 | 地方均适用各自制度，普通路径也假定编号，其他程序满足，限车上实际张贴被违法移除或毁损，不评价邮寄通知
theorem tamperScope (s u : Bool) :
    (tagTamper (decide (parkingTag s true true true true)) u ↔ u) ∧
    ¬parkingTag true true true false true := by cases s <;> cases u <;> decide

abbrev parkingCriminal (unpaid : Nat) (owner city : Bool) :=
  5<unpaid ∧ (owner ∨ city)
abbrev caseRecord (criminalFiled civilHeard specialParking : Bool) :=
  (criminalFiled ∨ civilHeard) ∧ ¬specialParking
--@ 27902 27950 | 同城未缴停车罚单六张才开放申请转刑事，程序转性本身不删§27对两停车条的明文排除 | 已由适格一方向有管辖权法院申请，假定仍按§20A或½违法记录，不涉及租车§20E或其他登记义务
theorem parkingRecords (n : Nat) (o t : Bool) :
    (parkingCriminal n o t ∧ ¬caseRecord true false true ↔
      n≥6 ∧ (o ∨ t)) ∧ caseRecord false true false := by
  simp [parkingCriminal,caseRecord]; omega

abbrev lessorRelief (noticeMonths responseDays : Nat) (driver dataReady : Bool) :=
  noticeMonths ≤ 24 ∧ responseDays ≤ 45 ∧ (driver → dataReady)
--@ 27904 | 出租车主收到停车违规通知，两年与45天双界恰足时，承租人兼驾驶员才需额外驾照州号和出生日期 | 限有效书面通知、姓名地址已交及营业中确已出租；承租人21日另从新通知签发起
theorem twoStageParking (same data : Bool) :
    (¬lessorRelief 24 45 same data ↔ same ∧ ¬data) ∧
    ¬lessorRelief 25 1 false true ∧ ¬lessorRelief 1 46 false true := by
  cases same <;> cases data <;> decide

abbrev unpaidFacility (absent late resolved : Bool) := (absent ∨ late) ∧ ¬resolved
--@ 27906 27907 | 运输部门与Tobin桥两条分别在缺席或逾期未付触发，异州居民撤驾驶权仅持续到解决 | 给定各自合法规范与通知，非出租人，限法条指定机关入口，不推当前桥务主管沿用旧制
theorem tollUnresolved (a l r : Bool) :
    (unpaidFacility a l r ∧ ¬(a ∧ l) ↔ a ≠ l ∧ ¬r) ∧
    ¬unpaidFacility true true true := by cases a <;> cases l <;> cases r <;> decide

abbrev refuseRoute (hours worth cost : Nat) := 72<hours ∧ worth<cost
abbrev custodianRoute (hours worth cost : Nat) := 72<hours ∧ cost<worth
--@ 27913 27912 | 估值等于费用时§22C的两项处置分支都未触及；接纳§22B(k)的三日仓费口径也用严格低于 | 超72小时疑弃，市镇主管合理判断，各口径成本在本事实恰等，另有贴签通知程序，不推整体无法处置
theorem equalDisposal (h w c : Nat) (old : 72<h) :
    (¬refuseRoute h w c ∧ ¬custodianRoute h w c ∧ ¬w<c ↔ w=c) := by
  unfold refuseRoute custodianRoute; omega

abbrev partFine (f : Nat) := 50≤f ∧ f≤300
abbrev towFine (f : Nat) := 1000≤f
--@ 27915 27930 | 公共道路弃车取配件与违法移走整车两罚金区间不交 | 各自事实已成立，整车既无车主明确同意也无警方书面许可，排法定处置，限单罚金数额，未判断并罚
theorem partOrWhole (f : Nat) : ¬(partFine f ∧ towFine f) ∧ partFine 300 ∧ towFine 1000 := by
  unfold partFine towFine; omega

abbrev animalCargo (side rear : Nat) (alternative : Bool) :=
  alternative ∨ (side ≥ 46 ∧ rear ≥ 46)
--@ 27918 | 敞开货斗仅靠围栏两边及尾部最低46英寸，合规交叉系带或固定笼等替代时高度不足不决定结果 | 公共道路，side为两边较低值，其他保护须实能防脱出
theorem cargoSides (s r : Nat) :
    (animalCargo s r true ∧ ¬animalCargo s r false ↔ min s r < 46) := by
  simp [animalCargo]; omega

abbrev accident (hurt : Bool) (a b : Nat) := hurt ∨ max a b > 1000
abbrev twoDeadlines (operatorDay officialDay : Nat) := operatorDay ≤ 5 ∧ officialDay ≤ 15
--@ 27948 27952 | 各车损失均不超1000但相加超额，无伤时不能合计触发；触发后驾驶5日与主管15日分开 | 限两车、驾驶具能力、事故属辖区，重伤死亡另须即时通报，书面表与副本齐备
theorem perVehicle (a b : Nat) (h : 1000<a+b) :
    (¬accident false a b ∧ a+b>1000 ↔ a≤1000 ∧ b≤1000) ∧
    twoDeadlines 5 15 ∧ ¬twoDeadlines 6 14 := by
  simp [accident,twoDeadlines,h]; omega

abbrev recoveredCosts (conviction recovered : Bool) (tow storage damage : Nat) :=
  if conviction && recovered then tow+storage+damage else 0
--@ 27921 27928 | §24(2)(a)明知无权使用且已定罪，车找回时除车损外必要拖存费使总额增加当且仅当其一为正 | 限对车主的§24F民事责任，必要费用和因果车损已定，未触发记0只表示本条未计
theorem returnedVehicle (t s d : Nat) :
    (d < recoveredCosts true true t s d ↔ 0<t ∨ 0<s) ∧
    recoveredCosts true false t s d=0 := by simp [recoveredCosts]; omega

abbrev safetyFunds (a b : Nat) := a+b ≤ 5000000
--@ 27989 | 同年度两城高事故地点认证合计上限500万，单查各城会错纳跨额组合 | 仅两笔部门核定分配、无联邦替代，有比例外拨款另计
theorem certificationPair (p : Nat) (h : p≤5000000) :
    safetyFunds p 0 ∧ safetyFunds 0 p ∧ (safetyFunds p p ↔ p≤2500000) := by
  unfold safetyFunds; omega

abbrev signedBefore (signed ended effective : Nat) := signed < ended ∧ ended < effective
--@ 27988 | 合法任命的副登记官签署后、生效前因故离任，签名仍可跨越离任间隔 | 已获授权签发，时间按序号，§29任免与委任，§33A只保签名效力，未承认事后补签
theorem officeInterval (s e : Nat) :
    ((∃ endTime, signedBefore s endTime e) ↔ s+2 ≤ e) := by
  constructor
  · rintro ⟨t,h⟩; unfold signedBefore at h; omega
  · intro h; exact ⟨s+1,by unfold signedBefore; omega⟩


abbrev officerSignal (uniform badge refuses : Bool) := (uniform ∨ badge) ∧ refuses
abbrev shortCustody (predicate : Bool) (h : Nat) := predicate ∧ h≤24
--@ 27947 27908 | 警员示停制服或显佩徽章任一即可，§25拒停落§21无证逮捕路径而普通工作日拘留不得超过24小时 | 正驾驶机动车，无星期六日或法定假日介入，排其他权限与合理理由争议，未断言须逮捕
theorem refusalStop (u b r : Bool) :
    (shortCustody (decide (officerSignal u b r)) 24 ↔ (u ∨ b) ∧ r) ∧
    ¬shortCustody true 25 := by cases u <;> cases b <;> cases r <;> decide

abbrev afterNotice (driver agent boss restored newLicense : Bool) :=
  (driver ∨ agent ∨ boss) ∧ ¬restored ∧ ¬newLicense
--@ 27920 27848 | 无本州照驾驶权已停，非居民持外州证仍受禁，暂停通知由雇主或代理收取的文字路径不要求本人也收 | 限有权者发出相应通知并禁驾后继续驾驶，恢复或新发均无，排除特殊刑罚及其他通知争议
theorem noticeRecipient (a b : Bool) :
    (afterNotice false a b false false ↔ a ∨ b) ∧
    ¬licensePath 35 0 true true true ∧ ¬afterNotice true true true true false := by
  cases a <;> cases b <;> decide

abbrev useReport (convicted linked felony theft other : Bool) :=
  convicted ∧ linked ∧ (felony ∨ theft ∨ other)
--@ 27923 | 即使盗窃非重罪且不属其他列项，定罪并有车辆关联仍须书记员即报 | 车辆关联与庭审披露事实给定，非仅起诉，号码仅在已披露范围
theorem reportTheft (convicted linked : Bool) :
    (useReport convicted linked false true false ∧ ¬useReport convicted linked false false false
      ↔ convicted ∧ linked) := by cases convicted <;> cases linked <;> decide

abbrev unauthorizedSignature (official useAuthority : Bool) := official ∧ ¬useAuthority
--@ 27924 27988 | 原登记官签名印模即使任职终止前依法签署仍有效，同一印模无权使用另入禁止 | 真实驾照，签署在任内，离任在生效前，后续行为独立，非依法委任，限无权使用分支
theorem signatureAuthority (authority : Bool) :
    (signedBefore 1 2 3 ∧ unauthorizedSignature true authority ↔ ¬authority) := by
  cases authority <;> decide

abbrev dispositionD (consent prior used serious : Bool) (years : Nat) :=
  consent ∧ ¬serious ∧ (¬prior ∨ (years≥10 ∧ ¬used))
abbrev dispositionE (d pending investigation compliance : Bool) :=
  d ∧ ¬pending ∧ investigation ∧ compliance
--@ 27926 27927 | §24D单次旧案满十年且未用终身一次通道仍可被§24E的先行待决停权通知阻断 | 酒精醉驾、无重伤死亡、取得同意、已充分配合调查遵守一年缓刑，仅核资格非必然处分
theorem oldOffense (years : Nat) (used pending : Bool) :
    (dispositionD true true used false years ∧
      ¬dispositionE (decide (dispositionD true true used false years)) pending true true ↔
      10≤years ∧ ¬used ∧ pending) := by
  cases used <;> cases pending <;> simp [dispositionD,dispositionE]

abbrev reinstatementLock (prior ownsAll leasedAll drivesAll : Bool) :=
  prior → ownsAll ∧ leasedAll ∧ drivesAll
abbrev fleetSanctions (owner : Bool) (prior : Nat) :=
  (owner ∧ 2≤prior,owner ∧ 3≤prior)
--@ 27922 27945 27946 | 再犯复权时仅经营但非自有车辆亦受点火锁条件，登记取消与没收入口分别需自有且既往至少二、三次 | 所列普通酒精定罪或移送已停权，数字不含本次，排共有权异议，后两项均裁量，不将没收作必然
theorem distinctPriorCounts (n : Nat) (ownsVehicle : Bool) :
    ((fleetSanctions ownsVehicle n).1 ∧ ¬(fleetSanctions ownsVehicle n).2 ↔
      ownsVehicle ∧ n=2) ∧ ¬reinstatementLock true true true false ∧
    ¬(fleetSanctions false n).1 := by
  cases ownsVehicle <;> simp [reinstatementLock] <;> omega

abbrev driveRestricted (restricted working : Bool) := restricted ∧ ¬working
abbrev controller (known permission restricted working : Bool) :=
  known ∧ permission ∧ driveRestricted restricted working
--@ 27941 27851 | 限制驾照者驾驶未装有效点火锁车辆时，车辆控制人另须明知并准许才触及其责任 | §24S与§12(c)，公共道路，无独立抗辩，不计算具体刑罚
theorem distinctOperators (k p : Bool) :
    (driveRestricted true false ∧ ¬controller k p true false ↔ ¬k ∨ ¬p) ∧
    ¬controller true true true true := by cases k <;> cases p <;> decide

abbrev tamperIntent (interference disable : Bool) := interference ∧ disable
abbrev prohibitedAssistance (knowledge purpose act : Bool) := knowledge ∧ purpose ∧ act
--@ 27942 27943 | 故意使装置失效和明知为限制持照者提供可运行车辆的帮助，主观要件不可互替 | 给定§24T认证设备，帮助限§24U列举行为，确认书作为证据不等于终局认定
theorem interlockActors (disable help : Bool) :
    (tamperIntent true disable ∧ ¬prohibitedAssistance true help true ↔ disable ∧ ¬help) ∧
    prohibitedAssistance true true true ∧ ¬tamperIntent false true := by
  cases disable <;> cases help <;> decide

abbrev recklessOUI (concentration : Nat) (impaired endangered causal : Bool) :=
  (concentration ≥ 8 ∨ impaired) ∧ endangered ∧ causal
--@ 27929 27934 | 过失危及公众并导致死亡或严重身体伤害的两项加重入口，酒精影响证据只在浓度不足0.08时改变此要件结果 | 公共通行区域，分别假定相应后果，浓度按百分数百分位，不含其他毒品，限§24G(a)与§24L(1)
theorem impairmentDelta (c : Nat) (risk cause : Bool) :
    (recklessOUI c true risk cause ∧ ¬recklessOUI c false risk cause ↔
      c<8 ∧ risk ∧ cause) := by cases risk <;> cases cause <;> simp [recklessOUI]

abbrev minorPassenger (current : Bool) (age : Nat) := current ∧ age ≤ 14
abbrev lifetimeG (current priorProgram priorConviction : Bool) := current ∧ (priorProgram ∨ priorConviction)
--@ 27944 27940 | §24G(a)定罪兼载14岁儿童，另罪与终身撤照可分，后者还需先前项目安排或列举前科 | 限§24R(b)本州法院先前安排或认可列举定罪，儿童年龄按行为时，未定并罚
theorem childAndLifetime (p c : Bool) :
    (minorPassenger true 14 ∧ ¬lifetimeG true p c ↔ ¬p ∧ ¬c) ∧
    ¬minorPassenger true 15 ∧ lifetimeG true true false := by cases p <;> cases c <;> decide

abbrev operatorBottle (driver hirePassenger resealed : Bool) :=
  ¬resealed ∧ (driver ∨ ¬hirePassenger)
--@ 27931 | 有偿载客乘客例外不及司机，依法复封瓶不算开瓶但仍限制乘客区运输 | 已开封含酒精容器，乘客区内，无生活区，复封按138章§12，乘客区另限
theorem openContainer (driver : Bool) :
    (operatorBottle driver true false ↔ driver) ∧ operatorBottle false false false ∧
    ¬operatorBottle true false true := by cases driver <;> decide

abbrev residualYouth (age : Nat) (coveredConviction suspendedA : Bool) :=
  age<18 ∧ coveredConviction ∧ ¬suspendedA
--@ 27938 | 未满18初犯§24I定罪入补充180日门槛取决于同次未受(a)停权；18岁已不适用 | 只查(b)，不以起诉代定罪，不判其他处分
theorem youthResidual (age : Nat) (a : Bool) :
    (residualYouth age true a ↔ age≤17 ∧ ¬a) ∧
    ¬residualYouth 18 true false := by cases a <;> simp [residualYouth] <;> omega

abbrev askService (conviction plea disposition : Bool) := conviction ∨ plea ∨ disposition
abbrev nextNotice (conviction written : Bool) := conviction → written
--@ 27932 27937 | §24D酒精处分虽无定罪仍触发量刑前供酒询问，§24O再犯说明以定罪为触发 | 仅比较两条触发，另有定罪或认罪分支，获取信息后须送委员会等，未说无书面通知义务的其他依据
theorem serviceInquiry (d : Bool) :
    (askService false false d ∧ nextNotice false false ↔ d) ∧
    ¬nextNotice true false ∧ askService false true false := by cases d <;> decide

abbrev screeningSequence (first calibration second : Nat) := first < calibration ∧ calibration < second
abbrev training (police courts : Bool) := police ∧ courts
--@ 27933 27935 | 一般执法人员和司法人员培训齐备仍不能替代个案认证操作者或样本中间校准顺序 | §24M两机关各负培训义务，§24K批准方法认证红外设备，限合格样本顺序及人员门槛，不判证据最终采纳
theorem trainingNotCertification (cert : Bool) :
    (training true true ∧ ¬(cert ∧ screeningSequence 1 2 3) ↔ ¬cert) ∧
    ¬screeningSequence 1 3 2 ∧ ¬training true false := by cases cert <;> decide

abbrev failedTest (age bac : Nat) := 8≤bac ∨ (age<21 ∧ 2≤bac)
abbrev judgeFallback (policeDone proof : Bool) (age bac : Nat) :=
  ¬policeDone ∧ proof ∧ failedTest age bac
--@ 27921 27936 | 起诉后警员未依法暂停且检方初步证明并认证时，未满21的额外测试入口在0.02至不足0.08 | §24(f)(2)与§24N(i)，百分数百分位，提讯阶段另要件已齐，非拒检及无起诉分支
theorem youthCutoff (b : Nat) (done : Bool) :
    (judgeFallback done true 20 b ∧ ¬judgeFallback done true 21 b ↔
      ¬done ∧ 2≤b ∧ b<8) := by
  cases done <;> simp [judgeFallback,failedTest] <;> omega

abbrev entryWaiver (years : Nat) := 18<years ∧ years<21
abbrev inclusiveEntry (years : Nat) := 18≤years ∧ years<21
--@ 27938 | 把项目入组免停权的over 18误解或另解为满18，在仅记录整岁时两读法只差18 | 年龄仅作整岁记录，固定(a)初次适格进入且未失败，时间年龄解释待核，不断言18岁全年无豁免
theorem ageEncoding (y : Nat) :
    (inclusiveEntry y ∧ ¬entryWaiver y ↔ y=18) := by unfold inclusiveEntry entryWaiver; omega

abbrev assessment (bac : Nat) (prior : Bool) := 20≤bac ∨ prior
abbrev indigency (filed verified findings : Bool) := filed ∧ verified ∧ findings
--@ 27939 | 列举酒精案件即便无前次安排，0.20也足以触发评估，支付困难免拒另需宣誓调查书面认定全具 | 按原文not less .20含等号读法，固定已定罪并量刑，调查确认贫困或家庭严重困难，不等于免除评估
theorem assessDespiteMeans (b : Nat) (v f : Bool) :
    (assessment b false ∧ ¬indigency true v f ↔ b≥20 ∧ (¬v ∨ ¬f)) ∧
    assessment 19 true := by cases v <;> cases f <;> simp [assessment,indigency]


abbrev wheel (tight : Bool) (pounds : Nat) := pounds ≤ if tight then 18000 else 22400
abbrev gross (axles pounds : Nat) := pounds ≤ if axles=2 then 46000 else 80000

--@ 27876 | 两轴与三轴车逐轴合限已蕴含普通总重条件，即使采用较宽的22400磅上界 | 仅核§19A首句这两组数值，未处理轴组公式、专证、其他联邦或道路限制；总重简化为各轴测量和
theorem redundantGross (a b c : Nat) (x y z : Bool)
    (ha : wheel x a) (hb : wheel y b) (hc : wheel z c) :
    gross 2 (a+b) ∧ gross 3 (a+b+c) := by
  unfold wheel at *
  simp [gross]
  split at ha <;> split at hb <;> split at hc <;> omega

abbrev fourAxles (a b c d : Nat) :=
  wheel false a ∧ wheel false b ∧ wheel false c ∧ wheel false d ∧ gross 4 (a+b+c+d)

--@ 27876 | 四轴全非紧邻，任意三轴的合规区间积都能以正载第四轴补全，四轴同重超过20000才被总重过滤 | 仅两个数值条件投影，第四轴构造取12800磅，每轴间距至少六英尺，排除轴组公式，不声称真实车辆或道路许可
theorem smallestAxleWitness (a b c : Nat)
    (ha : a ≤ 22400) (hb : b ≤ 22400) (hc : c ≤ 22400) :
    fourAxles a b c 12800 ∧ (fourAxles a a a a ↔ a ≤ 20000) ∧
    ¬fourAxles 20001 20001 20001 20001 := by
  simp [fourAxles,wheel,gross,ha,hb,hc]; omega

abbrev federalWeight (grossLoss axleLoss : Bool) := ¬grossLoss ∧ ¬axleLoss
--@ 27876 27880 | 州内两轴数值许可入口不能排除州际公路导致联邦援助丧失的总重或轴重禁止 | 仅检州际国防系统，是否损失由Title 23适用外生给定，不推实际允许重量
theorem interstateWeight (g a : Bool) :
    (gross 2 40000 ∧ wheel false 20000 ∧ ¬federalWeight g a ↔ g ∨ a) := by
  cases g <;> cases a <;> decide

abbrev siteWidth (construction snow : Bool) (yards width : Nat) :=
  width ≤ 102 ∨ (construction ∧ yards ≤ 200) ∨ snow
--@ 27875 27884 27885 | 宽超102英寸，公路施工合同车离工地200码内与公共合同清雪车均免宽度门槛，清雪无200码条件 | 限本应受§19宽度限制、非§19F或G、无不可分载荷证，任务机关及公路条件满足，不扩张至长度或全部重量
theorem workSites (d w : Nat) :
    (siteWidth false true d w ∧ ¬siteWidth true false d w ↔ 102<w ∧ 200<d) := by
  simp [siteWidth]

abbrev summerPlow (publicOwned folds : Bool) (lbs : Nat) :=
  ¬publicOwned ∧ lbs < 26000 ∧ ¬folds
--@ 27886 27885 | 承包清雪不使私人车夏季自动免拆挂接装置，26000磅和合格平折任一可排除该义务 | 限7月无降雪、非政府运营、非原永久焊接，仅挂接件；清雪作业例外仅比较§19J宽度
theorem plowLimits (w : Nat) (folded : Bool) :
    (siteWidth false true 300 103 ∧ summerPlow false folded w ↔ w<26000 ∧ ¬folded) ∧
    ¬summerPlow true false w := by cases folded <;> simp [siteWidth,summerPlow]

abbrev stickerUnits (special : Bool) (weight baseline : Nat) :=
  if special then 0 else ((weight-baseline)+999)/1000
--@ 27879 27987 27876 | 普通许可贴按超出§19A可营重量每千磅不足按一档，不可分载荷专证不需贴 | 基线已综合总重、轴重和轴组等，含最大载荷，书面批准、重量证明等齐备，实际单价另定
theorem permitFractions (w b k : Nat) :
    (stickerUnits false w b ≤ k ↔ w≤b+1000*k) ∧ stickerUnits true w b=0 := by
  simp [stickerUnits]; omega

abbrev networkAccess (service roadExcluded route : Bool) (feet : Nat) :=
  (service ∧ feet ≤ 5280 ∧ ¬roadExcluded) ∨ route
abbrev deemedRoute (denial laterBlocked : Bool) (days : Nat) :=
  days>90 ∧ ¬denial ∧ ¬laterBlocked
--@ 27881 27882 | 通向终点站超过一路英里时，书面请求满90日无及时具体安全否决可走视为批准，后来仍可书面因安全阻断 | 限获准上国家路网但普通道路非§19免证车辆，无其他批准，按期满次日观察，不套在后来否决以前的行程
theorem accessAfterNinety (deny later : Bool) (d : Nat) :
    (networkAccess true false (decide (deemedRoute deny later d)) 5281 ↔
      90<d ∧ ¬deny ∧ ¬later) ∧ networkAccess true false false 5280 := by
  simp [networkAccess,deemedRoute]

abbrev recordPenalty (days : Nat) := min (500*days) 2500
abbrev carrierOrder (official federalBan registered : Bool) :=
  (official ∧ federalBan ∧ ¬registered, official ∧ federalBan ∧ registered)
--@ 27887 27963 | 单项记录违规第五日达累计2500上限，不替代联邦禁运通知；收到后未登记则拒登，已登记则停撤 | 记录项按每日最高计，联邦机关适格且通知形式认可，非严重安全模式罚项，二者未设因果
theorem terminalAndBan (d : Nat) (r : Bool) :
    (recordPenalty d=2500 ↔ 5≤d) ∧
    ((carrierOrder true true r).1 ↔ ¬r) ∧ ((carrierOrder true true r).2 ↔ r) ∧
    ¬(carrierOrder true false r).1 := by simp; unfold recordPenalty; omega

abbrev registrationProof (publicOwner certificate otherwiseShown : Bool) :=
  publicOwner ∨ certificate ∨ otherwiseShown
abbrev signedCertificate (authorized notRevoked : Bool) (insurance registration : Nat) :=
  authorized ∧ notRevoked ∧ registration ≤ insurance
--@ 27888 27992 27993 | 私车仅走保险证明路径时，员工书面授权未撤及保险至少覆盖登记期均必要，登记官另认已满足则不依赖该路径 | 同日起，须备案的授权及其他格式条件齐，排临时承保、担保、公共所有和特殊主体，不推实际发证
theorem insuranceEvidence (authorized valid : Bool) (i r : Nat) :
    (registrationProof false (decide (signedCertificate authorized valid i r)) true ∧
      ¬registrationProof false (decide (signedCertificate authorized valid i r)) false ↔
      ¬authorized ∨ ¬valid ∨ i<r) := by
  cases authorized <;> cases valid <;> simp [registrationProof,signedCertificate]

abbrev bodily (one accidentLimit : Nat) := 25000≤one ∧ 50000≤accidentLimit
abbrev temporaryNonresident (validDays one multi property : Nat) :=
  validDays≤20 ∧ bodily one multi ∧ property≥30000
--@ 27957 27992 28006 | 非居民外运登记临牌有效期20日与人身单人25000、事故50000及财产30000美元四界，任一不足不能由其他补偿 | 2024 c275 §4自2025年7月1日起签发续期保单，事故多人，已证外地居所和返乡登记用途、经销商申请缴费
theorem temporaryPlates (d p a v : Nat) :
    (¬temporaryNonresident d p a v ↔ d>20 ∨ p<25000 ∨ a<50000 ∨ v<30000) ∧
    ¬temporaryNonresident 20 25000 51000 29000 := by
  unfold temporaryNonresident bodily; omega

--@ 27994 27992 | 多车可同一保单但人身限额逐车而非平均，两个事故限额合计刚足时只能各五万 | 两车均§2申请，普通责任险单人均合限，采用2025年7月新签续期标准，非担保
theorem twoCarLimits (a b : Nat) (h : a+b=100000) :
    (bodily 25000 a ∧ bodily 25000 b ↔ a=b) ∧ ¬bodily 25000 49000 := by
  unfold bodily; omega

abbrev minorOwner (self parent guardian filedForMinor : Bool) :=
  (self ∨ parent ∨ guardian) ∧ filedForMinor
--@ 27897 27954 | 未成年人所有车可由父母或法定监护人代申，但登记所有人仍为未成年人 | 已报本人及代申者姓名年龄住所和地址，普通车辆所有人申请路径，不判驾驶资格
theorem minorRepresentative (p g named : Bool) :
    (minorOwner false p g named ↔ named ∧ (p ∨ g)) ∧ ¬minorOwner false true true false := by
  cases p <;> cases g <;> cases named <;> decide

abbrev transferDuties (sold terminated : Bool) := (sold, sold || terminated)
--@ 27897 27955 | 普通出售触发登记届满及移除可见有效标记，另行终止登记无出售也要移除 | 比较§2转移分支与§2B，非死亡破产例外，不是责令拆除车牌本身
theorem plateEvidence (sold ended : Bool) :
    (¬(transferDuties sold ended).1 ∧ (transferDuties sold ended).2 ↔ ¬sold ∧ ended) := by
  cases sold <;> cases ended <;> decide

abbrev environmental (fee cost : Nat) := fee-cost
abbrev seriesBondLoss (count cost revenue : Nat) := if count<3000 then cost-revenue else 0
--@ 27958 27959 | 环境牌扣发行直接成本后入基金，特别系列五年未达三千张按缺口由保证金补足，相同收支下两正额不可能并存 | 两条分别适用，环境附加费每次至少20，系列已交十万担保及750申请，差额不超保证金，比较各自法定成本收入基数
theorem plateAccounts (fee cost n : Nat) :
    ¬(0 < environmental fee cost ∧ 0 < seriesBondLoss n cost fee) ∧
    seriesBondLoss 2999 100 70 = 30 ∧ seriesBondLoss 3000 100 70 = 0 := by
  refine ⟨?_,by decide,by decide⟩
  unfold environmental seriesBondLoss; split <;> omega

abbrev lowPlate (cycles rate : Nat) := ((cycles+1)/2)*rate
--@ 27960 27987 | 低速车辆适用§33(2)两年收费，首登起第1与2年同额，进入第3年累计增加一次 | 整年连续登记、起点缴费、固定费率，按客牌，不计特别牌附加费和中途终止
theorem biennialLow (r : Nat) :
    lowPlate 1 r=lowPlate 2 r ∧ lowPlate 3 r=lowPlate 2 r+r := by
  simp [lowPlate]; omega

abbrev customAuto (year age : Nat) (modified nonoriginal : Bool) :=
  year>1948 ∧ age≥25 ∧ (modified ∨ nonoriginal)
abbrev beltReview (model : Nat) (belts : Bool) := model≥1966 ∧ ¬belts
--@ 27961 27962 | 合格改制车即使已达25车款年，缺乘员安全带的1966分界仍分别决定能否按该款拒撤 | 非街车等其余分类，制造年和原厂车款年分开，未处理气囊、检查及已有州VIN路径
theorem customBelts (year age model : Nat) (belt : Bool) :
    (customAuto year age true false ∧ beltReview model belt ↔
      year≥1949 ∧ age≥25 ∧ model≥1966 ∧ ¬belt) := by
  cases belt <;> simp [customAuto,beltReview] <;> omega

abbrev outsidePlate (reciprocal deemedResident insured : Bool) (days : Nat) :=
  reciprocal ∧ ¬deemedResident ∧ (days≤30 ∨ insured)
--@ 27964 27970 28148 | 非居民豁免被本州居民报税事实阻断，即便互惠且有保险；无视同居住时年度第31日才需依靠保险例外 | §3½视同条款按未推翻适用，非在州有新住业点或长期由居民操作，外州合法登记且互惠足期，§9一般登记义务其余条件另核
theorem registrationResidence (taxReturn insured : Bool) :
    (outsidePlate true taxReturn insured 30 ∧ ¬outsidePlate true taxReturn insured 31 ↔
      ¬taxReturn ∧ ¬insured) ∧ ¬outsidePlate true true true 1 := by
  cases taxReturn <;> cases insured <;> decide

abbrev militaryGrace (armedPlate travel qualifyingPurchase : Bool) (days : Nat) :=
  days≤30 ∧ ((armedPlate ∧ travel) ∨ qualifyingPurchase)
--@ 28090 28150 | 军人州外购且该州登记与美军境外发牌两种30日路径，后者限定入州赴住地或值勤 | 以各自30日期间的第几日计；前者为服役本州居民并满足§3B，非消防警务互惠
theorem militaryTravel (purpose purchased : Bool) :
    (militaryGrace true purpose purchased 30 ↔ purpose ∨ purchased) ∧
    ¬militaryGrace true true true 31 := by cases purpose <;> cases purchased <;> decide

abbrev militaryMark (assigned display authorized : Bool) := assigned ∧ display ∧ authorized
--@ 28089 | 总标及单车识别字码虽合法附用，操作者本人未授权仍在罚款分支 | 本州军队控制、州内道路，已经取得登记，未把标志当一般驾驶许可
theorem militaryAuthority (authorized : Bool) :
    (¬militaryMark true true authorized ↔ ¬authorized) ∧ ¬militaryMark true false true := by
  cases authorized <;> decide

abbrev validPlate (single rear front legible : Bool) := rear ∧ legible ∧ (¬single → front)
--@ 28091 28096 28095 | 古董车特别尺寸设计不替代后方号码可见要求，登记官只发一牌时仅改变前牌条件 | 车非拖车、已发古董设计，清楚可读无障碍，其他照明另定
theorem antiqueDisplay (r f l : Bool) :
    (validPlate true r f l ∧ ¬validPlate false r f l ↔ r ∧ l ∧ ¬f) ∧
    ¬validPlate true false true true := by cases r <;> cases f <;> cases l <;> decide

abbrev returnPlates (foreclosure subrogation : Bool) (day : Nat) :=
  (foreclosure ∨ subrogation) ∧ day≤2
--@ 28097 | 止赎和代位取得均到取得日后第二日结束前归还车牌，误合取会漏单项取得 | 归还给原号牌登记所有人，日序0为取得日
theorem possessionClock (f s : Bool) :
    (returnPlates f s 2 ∧ ¬returnPlates f s 3 ↔ f ∨ s) := by cases f <;> cases s <;> decide

abbrev vintageGlass (year : Nat) (safe : Bool) := year<1936 ∨ safe
--@ 28149 27961 | 原厂年1936至1948的改造车可在街车定义年代内但不享安全玻璃旧车例外 | 限满足街车改制条件，车辆含玻璃，制造年与车款年相同，非当前违法认定
theorem glassAge (y : Nat) :
    (y<1949 ∧ ¬vintageGlass y false ↔ y≥1936 ∧ y≤1948) := by
  simp [vintageGlass]; omega

abbrev rimService (contain posted trained : Bool) := contain ∧ posted ∧ trained
--@ 28151 | 多片式轮圈充气作业的约束装置、显著指引和员工培训缺一不能达标 | 限经营者允许员工实际作业，培训合OSHA Part 1910及具体轮圈型式，非技术操作建议
theorem trainingAndEquipment (c p t : Bool) :
    (¬rimService c p t ↔ ¬c ∨ ¬p ∨ ¬t) := by cases c <;> cases p <;> cases t <;> decide


abbrev agency (existing ownClient newPlate : Bool) := existing ∧ ownClient ∧ ¬newPlate
--@ 27965 27966 27967 | 合理时间可查非隐私记录却未必能用终端，保险企业委托通道并不允许为非客户服务或发新牌 | 前者普通公众无其他列举身份。后者限本州及其他资格已足、既办业务、委托订约为裁量，仅查2009年11月1日已存在、本人客户及无新牌三项
theorem inspection (onList during privacyOK : Bool) :
    ((during ∧ privacyOK) ∧ ¬onList ↔ during=true ∧ privacyOK=true ∧ onList=false) ∧
    ¬agency true false false ∧ ¬agency true true true ∧ ¬agency false true false := by
  cases onList <;> cases during <;> cases privacyOK <;> decide

abbrev cReport (limit : Bool) (days : Nat) := (limit → days≤14)
--@ 27968 | 本州主管机关限照行动及其裁判的14日上报期限与退出协定通知满6个月两道门槛可独立变化，退出前定罪报告效力得保留 | 假定协定适用并已按程序废止通知，后者只问退出不影响留约方依赖原报告，非所有州际通报附14日
theorem reportOnExit (d mo : Nat) (prior : Bool) :
    (cReport true d ∧ (6≤mo ∧ prior) ↔ d<15 ∧ 5<mo ∧ prior) := by
  cases prior <;> simp [cReport] <;> omega

abbrev freightPenalty (fine offenses : Nat) (suspended : Bool) :=
  100≤fine ∧ fine≤1000 ∧ (2≤offenses → suspended)
abbrev freightSpeed (department hearing restrictedWay : Bool) := department ∧ hearing ∧ ¬restrictedWay
--@ 27969 27971 | 普通注册官规则权不含公路限速，运输主管部门对非排除道路货运经听证可规制，首犯与再犯罚额相交而再犯另停登记 | 只论本授权，私人财物原文personal property指动产，审批生效条件另足，定罪且同一有效规则，暂停期限裁量
theorem ruleAuthority (fine : Nat) :
    ¬freightSpeed false true false ∧ freightSpeed true true false ∧
    ¬freightSpeed true false false ∧ ¬freightSpeed true true true ∧
    (freightPenalty fine 1 false ∧ ¬freightPenalty fine 2 false ∧ freightPenalty fine 2 true ↔
       100≤fine ∧ fine≤1000) := by
  refine ⟨by decide,by decide,by decide,by decide,?_⟩
  simp [freightPenalty]

abbrev bookException (noFee equalLog : Bool) := noFee ∧ equalLog
abbrev numberEligible (damaged applies : Bool) := damaged ∧ applies
--@ 27972 27973 28071 | 维修商免费保管且等效维修记录可免专册，号码损坏须申请才进入恢复号证裁量，均不延长一般登记车借租5日上限 | 同一持普通营业资格与general registration的维修商控制车辆，其他条件均足，号证非当然发放
theorem serviceShop (d : Nat) (logOk request : Bool) :
    (bookException true logOk ∧ numberEligible true request ∧ ¬d≤5 ↔
      logOk ∧ request ∧ 6≤d) := by
  simp [bookException, numberEligible];omega

abbrev rentalsOK (mileage accurate other facts consent : Bool) (months : Nat) :=
  ¬mileage ∨ (accurate ∧ 12≤months ∧ (other → facts ∧ consent))
--@ 27975 27976 27977 27981 | 里程定价并附机械表、承租人让他人驾驶，准确计量与签约披露及同意仍不能消除提前毁档违法；违法代驾在指定保险条款仍视为获出租人同意 | 自驾出租业务，无欺诈，按记录日起整月毁档，披露含非自驾及驾驶人资料，§32F只验罚金单罚区间
theorem rentalEntries (mo amount : Nat) :
    (¬rentalsOK true true true true true mo ∧ (25≤amount ∧ amount≤250) ↔
       mo<12 ∧ 24<amount ∧ amount<251) ∧
    ¬rentalsOK true true true true false mo ∧ ¬rentalsOK true false false true true mo := by
  simp [rentalsOK];omega

abbrev rentalProperty (newRule valid : Bool) (days : Nat) :=
   days≤30 ∧ ¬(newRule ∧ valid)
abbrev sharing (perTransfer : Bool) := ¬perTransfer
--@ 27904 27977 27978 27986 | 每次重签书面协议排除共享车定义，31日是市镇收费意义的租用却超短租定义；足额保险使出租人补充财损保障义务满足的版本差恰在30日内 | 满足§32C且公共短租公司及会员车队其他前提，2026年2月24日起与此前分计。valid 指有效可收取且达法定最低的承租方责任险，另一端为全无保障。只测§32E本身
theorem rentalFork (d : Nat) :
    ¬sharing true ∧ (d≤31 ∧ ¬d≤30 ↔ d=31) ∧
    (rentalProperty false true d ∧ ¬rentalProperty true true d ↔ d<31) ∧
    (rentalProperty false false d ↔ rentalProperty true false d) := by
  simp [sharing, rentalProperty]; omega

abbrev policeFee (hourly tnc : Bool) (h : Nat) := if tnc || (hourly && decide (h<12)) then 0 else 200
abbrev disclosed (base visible ad : Bool) := ¬base ∧ visible ∧ ad
--@ 27979 27980 27904 | 同一州内短租按小时不足12免警训费仍收60美分市镇费，12小时恢复两美元，分列且显著还须州内广告说明 | 非网约，书面短租、在州内广告，正整数小时，警训费按合同，分列前提，金额为美分
theorem rentalFees (h : Nat) :
    ((60+policeFee true false h=60 ∧ 60+policeFee false false h=260) ↔ h<12) ∧
    ¬disclosed false true false ∧ disclosed false true true := by
  simp [policeFee,disclosed]

abbrev policeGeneral (contracts : Nat) := 2*contracts-10000000
--@ 27980 27990 | 警训附加费年度一般基金溢出额等于同笔数摩托登记专项一般基金金额减千万后截零，第五百万零一笔才溢出 | 均是应缴且全收，摩托每次§2登记，只比较各两美元流向，不合并用途
theorem streams (d : Nat) :
    policeGeneral d + min (2*d) 10000000 = 2*d ∧ (0<policeGeneral d ↔ 5000000<d) := by
  unfold policeGeneral;omega

abbrev permitHours (emancipated written proved : Bool) (age months hours : Nat) :=
  198≤age ∧ 6≤months ∧ (40≤hours ∨ ((emancipated ∨ written) ∧ proved ∧ 30≤hours))
--@ 28132 27983 | 未满18岁，封闭场地进阶课程可抵十小时，解放未成年人免书面同意，恰在30至39小时可能改变结果 | 本州有效学习证且连续清洁期间、普通课等其余条件固定，获证且结业证提交及合格证明，年龄用整月，比较合法参加进阶班对照未参加
theorem hoursSaved (age d h : Nat) :
    (permitHours true false true age d h ∧ ¬permitHours false false false age d h ↔
      198≤age ∧ 6≤d ∧ 30≤h ∧ h<40) ∧
    (permitHours true false true age d h ↔ permitHours false true true age d h) := by
  simp [permitHours];omega

--@ 27982 27984 | 驾校与摩托出租经营均逐营业地点按年取照，即使在两个地点合计有足量牌照也未必逐处合格 | 各业分别套用，年度新发或续期且未停撤，每处至少一张本业有效执照
theorem licensedPlaces (d t : Nat) (hd : d+t=2) :
    ((1≤d ∧ 1≤t) ↔ d=t) ∧ (¬(1≤d ∧ 1≤t) ↔ (d=2 ∨ t=2)) := by
  omega


abbrev rentalDeposit (days : Nat) := 10000 + (if days ≤ 30 then 1000 else 0)
--@ 27995 27977 | 自驾出租采用缴存路线，承租人全无保障时，财损附加缴存与出租人财损保障同在第31日跨界 | §32C且选择该替代路线，2026年2月24日起，金额为最低初始担保，不把千元缴存解释成保单限额
theorem securityStep (d : Nat) :
    (10000<rentalDeposit d ↔ rentalProperty true false d) ∧
    rentalDeposit 30 = rentalDeposit 31 + 1000 := by
  simp [rentalDeposit,rentalProperty];split <;> omega

abbrev holdFunds (expired notice paid finished : Bool) := ¬expired ∨ (notice ∧ ¬paid ∧ ¬finished)
--@ 27996 27997 27995 | 缴存担保案件已双向书面通知，即使起诉期限已过，仍须保留至支付或充分终结证明，现金执行款在一万美元截顶 | 单一人身执行含利息费用，缴存完整、无前次扣款，接传票即通知注册官及财长，后者已收案，追加担保另裁量
theorem preserve (exec : Nat) (paid finished : Bool) :
    (holdFunds true true paid finished ↔ ¬paid ∧ ¬finished) ∧
    (min exec 10000 < exec ↔ 10000 < exec) ∧ holdFunds false true paid finished := by
  simp [holdFunds]; omega

abbrev seize (notice reinstate policy : Bool) (lead : Nat) :=
  notice ∧ ¬reinstate ∧ ¬(policy ∧ 2≤lead)
--@ 27997 27999 28007 | 财长报缴存失维后另发车主通知，逾5日未补证致撤销并通知警方，现场出示日期提前至少2日的新保单仍可阻断扣牌 | §1A车辆，假定实际撤销及警方收到通知，未恢复，不以保单日期代替向注册官交证日期
theorem certificateLag (elapsed lead : Nat) :
    (5<elapsed ∧ seize true false false lead ∧ ¬seize true false true lead ↔
      6≤elapsed ∧ 2≤lead) ∧ ¬seize true true false lead := by
  simp [seize];omega

abbrev assuredPlan (resident household other industrial excluded : Bool) :=
  resident ∧ ¬household ∧ ¬other ∧ ¬industrial ∧ ¬excluded
--@ 28005 28004 27995 | 缴存车无PIP时合格外人进入指派索赔，车主户内人或有工伤资格者排除；指派后应付PIP欠超30日触发合同诉权，并可按书面授权从缴存追偿 | 本州居民州内道路事故，无其他可用PIP、无§34A排除，外人非无保车主或登记人，指派保险人已承担合格合理费用，欠付日从实际应付起算
theorem assignedPIP (household industrial : Bool) (late : Nat) :
    (assuredPlan true household false industrial false ∧ 30<late ↔
      household=false ∧ industrial=false ∧ 31≤late) ∧
    ¬assuredPlan true false true false false := by
  cases household <;> cases industrial <;> simp [assuredPlan] <;> omega

abbrev pursuit (unpaid : Bool) (day : Nat) := unpaid ∧ 30<day
--@ 27998 28000 28004 | 同一第三十一日门槛以不同事件起算，不能将担保判决迟付日直接移给PIP欠付日，任一人可请求披露保证人名称辅助查找 | 登记记录识别保证人，债权人自费以州名诉保证人，判决未清。另案指派与否无碍已到期PIP，日数整日
theorem twoClocks (judgment due today : Nat) :
    (pursuit true (today-judgment) ∧ ¬ pursuit true (today-due) ↔
      judgment+30<today ∧ today≤due+30) := by simp [pursuit];omega

abbrev exposure (hired nonowner general multi : Bool) := (hired ∨ nonowner) ∧ (general ∨ multi)
abbrev propertyOffense (know : Bool) (d : Nat) := rentalProperty true false d ∧ know
--@ 28008 28001 27977 | 非车主租车可用一般或综合责任批单，单有授权不消除出租人财损欠保；驾驶人不知情例外在短租内改变§34J结论 | 新§32E下无实际其他保障的§32C车，§1A适用，固定欠财损其余均有，分开许可出单与是否实际投保，不推定有罪
theorem nonowner (d : Nat) :
    (exposure true true true false ∧ exposure true true false true ∧
     propertyOffense true d ∧ ¬propertyOffense false d ↔ d<31) := by
  simp [exposure,propertyOffense,rentalProperty];omega

abbrev crashDisclosure (listed copied named : Bool) (points : Nat) :=
  listed ∧ copied ∧ named ∧ 10≤points
--@ 28009 | 非原厂主要碰撞件估价单通知字体刚好10点，若实际订单仍未记厂商或供应人仍构成不公平或欺骗行为 | 可见外部金属板或塑料件，书面清楚列示并附法定通知和交付，实际也使用，由修理商承担
theorem crashNotice (size : Nat) :
    (crashDisclosure true true true size ∧ ¬crashDisclosure true true false size ↔ 9<size) := by
  simp [crashDisclosure];omega

abbrev processA (away hasD : Bool) := away ∧ ¬hasD
abbrev processB (away hasD : Bool) := ¬ processA away hasD ∧ ¬hasD
--@ 28024 28025 28027 | 道路碰撞中无§3D授权的外州居民走A，其余本州居民走B，已有适用D授权排除两者，三路互斥穷尽 | 自然人本人驾车，D指申请获发且事故在证照涵盖期内，无其他D授权；只论注册官代理依据，另须通知，非认定管辖
theorem servicePaths (away issued : Bool) :
   (processA away issued ∨ processB away issued ∨ issued) ∧
   ¬(processA away issued ∧ processB away issued) ∧
   (issued → ¬processA away issued ∧ ¬processB away issued) := by
  cases away <;> cases issued <;> decide

abbrev cNotice (known filed proof : Bool) (elapsed deadline : Nat) :=
  filed ∧ elapsed≤deadline ∧ (known ∨ proof)
abbrev costsTaxed (valid paid won : Bool) := valid ∧ paid ∧ won
--@ 28026 28027 28028 28029 | 邮寄通知无回执且无实际通知证明，§3C(1)已知外州证照与不知证照两案有别；若C被判违宪，D独立有效时胜诉仍计服务费 | C为原告已正确挂号寄送且没收到回执，提交宣誓书，无延期；D为两份、缴费、按册末址寄出，限§3F可分规则，不预测宪法裁断
theorem serviceFiling (day deadline : Nat) (won : Bool) :
    (cNotice true true false day deadline ∧ ¬ cNotice false true false day deadline ↔
      day ≤ deadline) ∧ (costsTaxed true true won ↔ won) ∧ ¬costsTaxed false true won := by
  simp [cNotice,costsTaxed]

abbrev bodilySecurity (p q r : Nat) := min (min p 5000 + min q 5000 + min r 5000) 10000
--@ 28030 | 非居民民事担保每人五千与事故一万双限，前二人均达五千后第三人不再增额，第一人仅四千则第三人可增千 | 州内同事故三人身体伤害，书面动议、简审及或然过失，系法院可命上限，非终局赔偿上限，财产损害另限
theorem injurySecurity (d : Nat) :
    bodilySecurity 5000 5000 d=10000 ∧ bodilySecurity 4000 5000 d=9000 + min d 1000 := by
  unfold bodilySecurity;omega


abbrev replacementAccess (filed listed asked : Bool) (delay : Nat) :=
  filed ∧ listed ∧ asked ∧ 30<delay
--@ 28000 27998 | 对特定车提出请求即应给承保或保证人名称；据此查得名称不意味着已届诉保证人日期 | 州记录有该担保关系，filed 指本案有未偿判决，listed 指有记录，仅验通过请求获名与诉期同时具备，获名不是起诉要件
theorem suretyLookup (late : Nat) (asked : Bool) :
    (asked ∧ ¬replacementAccess true true asked late ↔ asked ∧ late≤30) := by
  cases asked <;> simp [replacementAccess]

abbrev independentService (cInvalid dOtherValid useD : Bool) := if useD then dOtherValid else !cInvalid
--@ 28029 28027 28028 | C项违宪不改变独立D项送达，因而不改变由此有效送达的胜诉计费 | 只切换§3C有效性，§3D其余效力及已缴费固定
theorem severability (dValid win : Bool) :
    (costsTaxed (independentService true dValid true) true win ↔
      costsTaxed (independentService false dValid true) true win) ∧
    independentService true true false = false := by
  simp [independentService]

abbrev shell (registered authorized notified : Bool) (count : Nat) :=
  registered ∧ authorized ∧ notified ∧ count≤50
--@ 28092 | 洛根机场水域采贝，登记不替代渔业部门授权和事先通知，第51人触发总人数限制 | 限安全区内依(b)(3)(ii)路径，政策许可条件齐备，排除执法军人及其他禁止活动
theorem totalFishers (others : Nat) :
    (shell true true true (others+1) ∧ ¬shell true true true (others+2) ↔ others=49) ∧
    ¬shell true true false others ∧ ¬shell false true true others := by
  simp [shell];omega

abbrev namedAction (report action reissue : Bool) := (action,action && reissue, report && !action)
--@ 28093 | §22I仅有报告尚未停撤照不启动§62实名通知，实际停撤及复发各有通知 | 固定无其余触发项，停撤时通知居住地警局并附驾驶记录，复发仅验通知，不把复发与恢复决定等同
theorem repeatedNotice (reported : Bool) :
    (namedAction reported true false).1 ∧ ¬(namedAction reported true false).2.1 ∧
    (namedAction reported true true).2.1 ∧ ¬(namedAction true false false).1 := by
  cases reported <;> decide

abbrev targeted (based intent significant mixed individualized timely reliable : Bool) :=
  based ∧ (intent ∨ significant) ∧ ¬(mixed ∧ individualized ∧ timely ∧ reliable)
abbrev correction (annualRG : Bool) (month : Nat) := annualRG ∧ month < 12
--@ 28094 | 报告提示种族或性别画像而启动全面采集，不等于个案已满足(h)定义；特定嫌疑人及时可靠个别描述与其他因素结合改变结论 | 基于实际或感知受列举特征的差别待遇，意图或统计显著证据为输入；一年从机关执行起算，限追捕目的，检察长衡平诉权为裁量
theorem profiling (intent sig : Bool) (month : Nat) :
    (correction true month ∧ ¬targeted true intent sig true true true true ∧
     targeted true intent sig true true false true ↔ month≤11 ∧ (intent ∨ sig)) ∧
    (targeted true true false false true true true ∧ ¬correction false month) := by
  cases intent <;> cases sig <;> simp [correction,targeted] <;> omega

abbrev annualBucket (age minute : Nat) :=
  (decide (age≥30),if minute=0 then 3 else (minute-1)/360)
--@ 28094 | 交通拦停公开统计，午夜属末档，0点1分归首档，29和30岁分档；并行三地听证的最晚统一公告日为收报后第16日 | 固定分钟精度且用24小时制，三场各区同日，收报后统一按法定渠道通知。聚合分档不证明无法重新识别
theorem publicDays (notice : Nat) :
    annualBucket 29 0=(false,3) ∧ annualBucket 30 1=(true,0) ∧
    annualBucket 29 360=annualBucket 29 1 ∧
    ((∃ hearing : Nat, notice+14≤hearing ∧ hearing≤30) ↔ notice≤16) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  constructor
  · rintro ⟨h,hh,h30⟩;omega
  · intro he;exact ⟨30,by omega,by omega⟩

abbrev tractorBrake (horse speed : Nat) (offWay : Bool) := horse≤10 ∧ speed≤18 ∧ offWay
abbrev drumPass (oversize safe : Nat) (lining : Bool) := oversize≤60 ∧ oversize≤safe ∧ lining
--@ 28098 | 专为非行车地面设计的牵引机单制动例外须同时满足牵引功率及最高速，任一超出即失败 | 马力及英里每时取整数，单制动已能在规定距离停车，排除其他特别类型，不推定整车合格
theorem singleBrake (hp speed : Nat) :
    (tractorBrake hp speed true ∧ ¬tractorBrake (hp+1) speed true ↔ hp=10 ∧ speed≤18) ∧
    ¬tractorBrake hp speed false := by
  simp [tractorBrake];omega

--@ 28109 28110 | 客车装旧制动鼓且换衬片，六十千分英寸并非唯一上限，还须符合标示安全直径与获准衬片 | 1971年1月1日后制造并安装，均按相对标称值千分英寸非负增量，合格标记
theorem brakeSet (e maxDelta : Nat) :
    (drumPass e maxDelta true ↔ e≤min 60 maxDelta) ∧
    ¬drumPass 60 59 true ∧ ¬drumPass e maxDelta false := by
  simp [drumPass];omega

abbrev alarmAllowed (newRule mema charitable alarm : Bool) := (charitable ∨ (newRule ∧ mema)) ∧ alarm
--@ 28111 | 新版§7I增列应急管理机关车辆，警报装置使用分支改变恰在机关车且不属原慈善车、正在响应正式警报 | 2025年8月5日切换，仅比较该条授权，装置符合§7E，排除其他使用依据
theorem agencyAlarm (mema charity responded : Bool) :
    (alarmAllowed true mema charity responded ∧ ¬alarmAllowed false mema charity responded ↔
       mema ∧ ¬charity ∧ responded) := by
  cases mema <;> cases charity <;> cases responded <;> decide

abbrev busRules (cert perm : Bool) := ¬(cert ∧ perm)
abbrev busDeparture (accepts seated : Bool) (kids seats : Nat) := ¬accepts ∨ (kids≤seats ∧ seated)
--@ 28103 28114 | 校车建造设备规则的两证排除不豁免采纳市镇校车乘坐条件，人数未超仍须全员落座再出发 | 同为校车，§159A两证系c.159A §§7与8，§7L当地采纳；未采纳情形只评价本款
theorem seatException (cert perm : Bool) (kids slots : Nat) :
    (¬busRules cert perm ∧ busDeparture true true kids slots ∧
      ¬busDeparture true false kids slots ↔ cert ∧ perm ∧ kids≤slots) := by
  simp [busRules,busDeparture,and_assoc]

abbrev handleFine (prior : Nat) := if prior=0 then 25 else 50
--@ 28112 28113 | 摩托把手规则首犯与不合格轮胎出售的罚金上限差25美元，再犯上限相等 | 有效把手规则，经听证制定；1968年1月1日后制轮胎，纯比较上限，轮胎另有拘禁选项
theorem equipmentCeilings (n : Nat) :
    (50-handleFine n=25 ↔ n=0) ∧ (handleFine n=50 ↔ n>0) := by
  unfold handleFine;split <;> omega

abbrev saleTire (safe left right : Bool) (size : Nat) := safe ∧ left ∧ right ∧ 3≤size
abbrev roadTire (knows fails : Bool) := knows ∧ fails
--@ 28113 28115 28121 | 合格翻新胎销售须双面永久标且字高至少3/16英寸，出售合规不保证其后知悉胎纹不达标仍可上路 | 1968年1月1日后制、无另需次品标记、法定用语清晰可见。单位十六分之一英寸，后续缺陷独立输入，驾驶人实际知情
theorem tireTimeline (letters : Nat) :
    (saleTire true true true letters ∧ ¬saleTire true true false letters ∧
     roadTire true true ↔ 2<letters) ∧ ¬roadTire false true := by
  simp [saleTire,roadTire];omega

abbrev repairAttempts (visits days : Nat) (persists : Bool) := (3≤visits ∧ persists) ∨ 15≤days
abbrev bothRepairs (visits days : Nat) (persists : Bool) := (3≤visits ∧ persists) ∧ 15≤days
--@ 28117 | 新车担保法合理维修次数的两条推定路径，误作合取会精确漏掉恰一种路径成立的案件 | (4)同一瑕疵三次且未除或期内复发，或任意瑕疵维修累计停用15营业日，期内有效计数。未定退车，另给厂商最多7营业日机会，延期另核
theorem repairXor (v d : Nat) (p : Bool) :
    (repairAttempts v d p ∧ ¬bothRepairs v d p ↔
       ((3≤v ∧ p) ∧ d<15) ∨ ((v<3 ∨ ¬p) ∧ 15≤d)) ∧
    repairAttempts 3 4 true ∧ repairAttempts 1 15 false := by
  refine ⟨?_,by decide,by decide⟩
  cases p <;> simp [repairAttempts,bothRepairs] <;> omega

abbrev engine (temporary approved cleaner : Bool) := temporary ∨ (approved ∧ cleaner)
abbrev change (gross diff : Nat) := 10000<gross ∨ diff≤2
--@ 28119 28120 | 同次永久拆换排放器与升高车身，减排且获批仍不排除超高，两英寸边界受原厂额定总重影响 | 满足联邦排放规制设备前提，按§7P首句，排除另获规则允许改装；整磅、绝对高度差整英寸。重车只指本句门槛不适用
theorem modification (g h : Nat) :
   (engine false true true ∧ ¬change g h ↔ g≤10000 ∧ 3≤h) ∧
   ¬engine false true false ∧ engine true false false := by
  simp [engine,change];omega

abbrev vin (year : Nat) (displays : Bool) := year<1979 ∨ displays
--@ 28122 28123 | 1979款登记车依法展示识别号，不授权经销商未经书面同意另贴广告，买方仍可请求去除修复 | 按§§2–5登记，广告已贴，无事前同意，识别号展示符合规则
theorem sellerLogo (model : Nat) (consent : Bool) :
    (vin model true ∧ ¬vin model false ∧ ¬consent ↔ 1979≤model ∧ ¬consent) := by
  simp [vin]

abbrev freeRecheck (safety fumes repaired same : Bool) := (¬safety ∨ ¬fumes) ∧ repaired ∧ same
abbrev auditPower (licensed fleet hours : Bool) := (licensed ∨ fleet) ∧ hours
--@ 28099 28127 28129 28131 | 任一检测失败即拒证；全修后原站免费复检。另指定复核站可委托，并不使异站进入原站免费条件。执法查册权限于营业时间内许可站或车队站 | §7A年度安全且纳入排放检测，两项结果既定，无豁免，§7X仅测试委托机构与原站不同，§7Z限所列执法目的
theorem reinspection (s e : Bool) :
    (freeRecheck s e true true ↔ ¬(s ∧ e)) ∧ ¬freeRecheck s e true false ∧
    auditPower false true true ∧ ¬auditPower true false false := by
  cases s <;> cases e <;> decide

abbrev station (request classOne fitted doc : Bool) (investment : Nat) :=
  request ∧ classOne ∧ fitted ∧ doc ∧ 2500000≤investment
--@ 28128 28130 | 一级经销商达到建设投资门槛且资质设备证明齐备须获站照，仍不能让无个人认证人员验排放 | 依请求且合格项目投入美元，人员证不可转让，只论站照特别取得和个人证必要条件
theorem distinctApproval (d : Nat) (cert : Bool) :
    (station true true true true d ∧ ¬(station true true true true d ∧ cert) ↔
     2500000≤d ∧ ¬cert) ∧ ¬station true true true false d := by
  cases cert <;> simp [station]

--@ 28127 28130 | 检查证与排放检查员规则同用30日两阶段，委员会第30日报告则最终规则向主席提交最早为第60日 | 固定同日作出并提交报告，均从转交后按日量，非最终生效日，后续州秘书备案另计
theorem inspectorRegulations (r f : Nat) :
    (r≤30 ∧ r+30≤f ∧ f<60 ↔ r<30 ∧ r+30≤f ∧ f<60) ∧
    (30+30≤f ↔ 60≤f) := by omega


abbrev referee (designated contracted : Bool) := designated ∧ (contracted → designated)
abbrev audited (openly covert data quality complaints : Bool) := openly ∧ covert ∧ data ∧ quality ∧ complaints
--@ 28129 28099 | 指定复核站是义务，委托运营是选项；质控计划只做公开审计而无隐蔽审计仍缺一项 | 仅列复核指定和质量审计维度，质控还应查装备数据、质量记录程序及投诉回复，承包者须符合其他适用条件
theorem certificationSystem (concealed : Bool) :
   ((referee true false ∧ audited true concealed true true true) ↔ concealed) ∧
   ¬referee false true ∧ ¬audited false true true true true := by
  cases concealed <;> decide

abbrev obstructs (chain height ground : Nat) (localRule logan : Bool) :=
  ¬localRule ∧ ¬logan ∧ 30<ground ∧ chain≤10560 ∧
  (150<height ∨ (chain≤3000 ∧ chain<20*height))
--@ 28012 28014 | 进近带30英尺地上高度豁免独立于相对跑道高；旧楼加高在原高恰125与126英尺时分叉 | 限中线延长线上机场跑道外侧，非洛根，无本地规则，1960年1月1日后首次批准前旧楼，非维修；只看§35B无证门槛和§35D例外
theorem approachCone (chain height ground : Nat) :
    (obstructs chain height ground false false ↔
       30<ground ∧ chain≤10560 ∧ min 3000 chain < 20*height) ∧
    (obstructs 1800 160 160 false false ∧ ¬125<125 ∧ 125<126) ∧
    ¬obstructs chain height 30 false false := by
  refine ⟨?_,by decide,?_⟩ <;> simp [obstructs] <;> omega

abbrev highAddition (before final : Nat) (prior : Bool) :=
   obstructs 1800 final final false false ∧ ¬(prior ∧ 125<before)
--@ 28012 28014 28013 | 拒绝进近许可后20日内可书面请求公听；加高至160英尺若满足§35D旧高排除则无该许可需求 | 与上例同一地点与时点，原高低于拟建，地面与跑道同高，已寄合规拒信并以法定起算日计
theorem permitHearing (old elapsed : Nat) :
    (highAddition old 160 true ∧ elapsed≤20 ↔ old≤125 ∧ elapsed<21) := by
  simp [highAddition,obstructs];omega

abbrev clearNavigation (alt floor : Nat) (interferes danger : Bool) :=
   floor<alt ∧ ¬interferes ∧ ¬danger
--@ 28010 28047 | 超过规定最低安全高度也不排除低飞干扰与迫切危险两个独立例外 | §35(p)可航空间，interferes 含过低且实际影响地上水面既有利用，危险指对下方合法人或财产，只检州法文字
theorem floorAlone (alt floor : Nat) (disturb harm : Bool) :
    (floor<alt ∧ ¬clearNavigation alt floor disturb harm ↔
      floor<alt ∧ (disturb ∨ harm)) := by
  cases disturb <;> cases harm <;> simp [clearNavigation]

abbrev facilityRule (federal conflict approved : Bool) := ¬federal ∧ ¬conflict ∧ approved
abbrev siteCheck (fed priv lake vote request : Bool) (lead : Nat) :=
  ¬fed ∧ ¬priv ∧ (lake → vote) ∧ (request → 7≤lead)
--@ 28016 28018 | 联邦经营设施同时排除委员会一般规则和选址条款；州内普通市镇机场有居民请求时7日登报仍不能弥补都会区外湖址未获当地先行批准 | 非商业私人限制降落区另有书面告知及安全义务；规则授权含州长及参事会批准且不与联邦规范冲突，仅验这些条件
theorem airportSite (fed vote : Bool) (days : Nat) :
    (facilityRule fed false true ∧ siteCheck fed false true vote true days ↔
      ¬fed ∧ vote ∧ 7≤days) ∧ ¬facilityRule false true true ∧
    ¬siteCheck true false false true true days := by
  simp [facilityRule,siteCheck]

abbrev technology (requested feasible inPlan : Bool) := requested ∧ feasible ∧ inPlan
abbrev buildAid (appropriated necessary : Bool) := appropriated ∧ necessary
--@ 28017 28021 | 符合州计划的市镇机场可申请免费技术支持；缺乏建设拨款阻断委员会自建导航设施特定授权，不等同技术服务裁量被排除 | 两项均为可，固定服务可取且可行、导航设施为法定便利安全目的，未评价其他预算约束
theorem distinctAssistance (req plan appropr : Bool) :
    (technology req true plan ∧ ¬buildAid appropr true ↔ req ∧ plan ∧ ¬appropr) := by
  simp [technology,buildAid,and_assoc]

abbrev stateCeiling (combined cost : Nat) :=
  if combined = cost then 50 else if cost≤2*combined then 40 else 0
abbrev awardable (cleared : Bool) (localAmount grant contract : Nat) :=
  cleared ∧ contract≤localAmount+grant
--@ 28019 28022 28083 | 合并资金达到全成本，§39F特别上限较半额档增十个百分点；§39C仍区分州拨款与可无拨款联邦资金，授标不得突破可用资金 | 正成本，符合州计划，未超额，全额档按第二句特别规则读；实际额委员会定且财长依请求支付，§51K已订补助协议及获批，无其他资金
theorem grantStep (cost budget grant : Nat) (p : 0<cost) (s : budget+grant≤cost) :
    (stateCeiling (budget+grant) cost=40 ↔ cost≤2*(budget+grant) ∧ budget+grant<cost) ∧
    (awardable true budget grant cost ↔ stateCeiling (budget+grant) cost=50) ∧
    ¬awardable false budget grant cost := by
  unfold stateCeiling awardable;split <;> simp_all <;> split <;> omega

abbrev reimbursementSource (federal available appropr : Bool) := available ∧ (federal ∨ appropr)
--@ 28019 28083 | 可用联邦款在无州拨款时可收转，但不消除联邦要约触发的代理指定与订约要求 | 限依法设立机场委员会取得联邦资助要约，可用且各项公法限制满足，州款限§39C
theorem fundingRoutes (funds budget : Bool) :
    (reimbursementSource true funds budget ∧ ¬reimbursementSource false funds budget ↔
     funds ∧ ¬budget) ∧ (∀ agent agreement : Bool, (reimbursementSource true true false ∧ agent ∧ agreement ↔ agent ∧ agreement)) := by
  cases funds <;> cases budget <;> simp [reimbursementSource]

abbrev cityApproach (boston publicAirport localArea commissionAG recorded : Bool) :=
  ¬boston ∧ publicAirport ∧ localArea ∧ commissionAG ∧ recorded
abbrev reviewGate (yes silent : Bool) (days : Nat) := yes ∨ (silent ∧ 30≤days)
--@ 28033 28041 28035 | 非波士顿市在本域为邻市公有机场立进近规章，州委沉默满30日只开放后续步骤，不取代听证、总检察长批准或登记 | 有发行报纸，听证公告提前15日，市议会有权会议，§40I与§40A合读只论委员会步骤，排除否决与域外监管
theorem approachSequence (days lead : Nat) (ag recorded : Bool) :
    (15≤lead ∧ reviewGate false true days ∧ cityApproach false true true ag recorded ↔
      15≤lead ∧ 30≤days ∧ ag ∧ recorded) ∧
    ¬cityApproach true true true true true ∧ ¬reviewGate false false days := by
  simp [reviewGate, cityApproach]

abbrev rightPermit (conforms noMoreHazard : Bool) := conforms ∨ noMoreHazard
abbrev variance (difficulty hardship consistent : Bool) := (difficulty ∨ hardship) ∧ consistent
--@ 28034 28036 28037 | 原不符规建筑同等危险替换可依法取证，与困难或不必要艰难且合乎公益的变通许可不同，设行政机构时两申请同由该机构审理 | 已实施许可制，不高于采纳时高度且不增危险，无§40G取得，固定已委托执法机构
theorem grandfather (d h pub : Bool) :
    (rightPermit false true ∧ ¬variance d h pub ↔ (¬d ∧ ¬h) ∨ ¬pub) ∧
    variance false true true ∧ variance true false true := by
  cases d <;> cases h <;> cases pub <;> decide

abbrev correctionCost (tree : Bool) (elapsed expense : Nat) :=
  if tree || decide (elapsed<30) then 0 else expense
--@ 28038 | 违规建物与树木两个纠正窗口，拒不履行满30而未满60日只能开始代处建物；代处树木费用不得转嫁 | 时长按完整届满窗口计。建物挂号通知、树木请求同日起，依法执行，费用为建物另行核定计税
theorem trim (elapsed expense : Nat) (positive : 0<expense) :
    (0<correctionCost false elapsed expense ∧ elapsed<60 ↔ 30≤elapsed ∧ elapsed<60) ∧
    correctionCost true elapsed expense=0 := by
  simp [correctionCost];split <;> omega

abbrev damagesDue (applied mailed : Nat) (denied : Bool) :=
  if decide (applied≤12) && denied then max 24 (mailed+12) else 24
--@ 28039 28036 | 进近规章本身构成征收，登记一年内申请变通且全部或部分被拒，拒绝通知在一年后寄出才会延长两年请求期 | 按同一日期周年换整月，均在登记后，法院征收前提已足，比较最后两个届满日期
theorem takingLimit (a m : Nat) (denied : Bool) :
    (24<damagesDue a m denied ↔ a≤12 ∧ denied ∧ 12<m) := by
  cases denied <;> simp [damagesDue] <;> split <;> omega

--@ 28040 28046 28041 | 受规制公用公司不服规章，部门路径从采纳起，法院路径从生效起，若生效迟30日则第31日两期限状态相反 | 不断定救济竞合、先行程序或司法延长。州委无动作满30日且余项于该时完成是假设
theorem approachAppeal (d lag : Nat) (h : lag≤d) :
    (30<d ∧ d-lag≤30 ↔ 30<d ∧ d≤lag+30) ∧
    (30<(31:Nat) ∧ 31-30≤30) := by omega

abbrev instantPower (presence breach aviation : Bool) := presence ∧ breach ∧ aviation
abbrev mandatoryInquiry (accident personal : Bool) := accident ∧ personal
--@ 28032 28042 | 机关必须调查州内涉人身伤害航空事故不要求检查员亲见，明文现行逮捕权另要当面、扰乱治安且违法 | 限法定航空检查员和该明示权限，不排除一般执法权，不断言实际机构设置
theorem investigationDuty (present breach : Bool) :
    (mandatoryInquiry true true ∧ ¬instantPower present breach true ↔ ¬present ∨ ¬breach) ∧
    ¬mandatoryInquiry true false := by
  cases present <;> cases breach <;> decide

abbrev equityCase (lawful enforce : Bool) := lawful ∧ enforce
abbrev archive (state office : Bool) := state ∧ office
--@ 28043 28044 28051 | 委员会规则须两处留档，法院违法案经认证摘要则送委员会并在合理营业时间开放；留档不替代衡平执行的合法性门槛 | 委员会一般规则及被控案件，未定罪亦记载，不把留档不足推成规则无效
theorem airRecords (secretary office charged : Bool) :
    (office ∧ charged ∧ ¬archive secretary office ↔ office ∧ charged ∧ ¬secretary) ∧
    ¬equityCase false true := by
  cases secretary <;> cases office <;> cases charged <;> decide

--@ 28045 | 酒后驾驶航空器特别监禁上限高于一般违规，整月7至24仅在前者量刑区间 | 仅比较条文中的监禁选项，一般违规还可罚金，不裁定吸收、并罚或实际刑
theorem custodyBands (mo : Nat) :
    (1≤mo ∧ mo≤24 ∧ ¬(1≤mo ∧ mo≤6) ↔ 7≤mo ∧ mo≤24) := by omega

abbrev lesson (dual instructor solePurpose : Bool) := dual ∧ instructor ∧ solePurpose
abbrev flight (dual certInstructor certPilot sole pilotLicense pilotReg aircraftCert : Bool) :=
  (pilotLicense ∨ lesson dual certInstructor sole) ∧
  (pilotReg ∨ lesson dual certPilot sole) ∧ aircraftCert
--@ 28048 28049 28050 | 专用双控教学有合格教员掌控一套，驾驶人许可和个人注册各有除外，不能免除飞机证件 | 本州居民非豁免普通飞机，教员兼§49(e)合格驾驶员，非测试且飞机无许可豁免，其他联邦条件另计
theorem instruction (dual instr sole aircraft : Bool) :
    (flight dual instr true sole false false aircraft ↔ dual ∧ instr ∧ sole ∧ aircraft) ∧
    ¬flight true false true true false false true ∧ ¬flight true true true true false false false := by
  cases dual <;> cases instr <;> cases sole <;> cases aircraft <;> decide


abbrev stopClock (order notice action : Nat) (stay : Bool) :=
  order≤30 ∧ order≤notice ∧ notice+10≤action ∧ action≤order+30 ∧ ¬stay
--@ 28053 28054 28052 | 航空事故报告后30日内作决定，自决定起30日内停照且先10日书面通知；无待听证暂缓时，最迟在决定后20日通知 | 当日送达，固定法定方式、决定后安排，责任与未缴担保已定，无豁免；受影响人依§49C请求听证须暂缓，不推延期计算
theorem airTimeline (o n : Nat) :
    ((∃ a, stopClock o n a false) ↔ o≤30 ∧ o≤n ∧ n≤o+20) ∧ ¬stopClock o n 60 true := by
  constructor
  · constructor
    · rintro ⟨a,h⟩;simp [stopClock] at h;omega
    · intro h;exact ⟨n+10,by simp [stopClock];omega⟩
  · simp [stopClock]

abbrev governmental (owned operated leased exclusiveControl : Bool) :=
  (owned ∧ operated) ∨ (leased ∧ exclusiveControl)
abbrev operatorCase (thirdDamage : Nat) (otherHarm stationary clearOfPassengers publicExclusion : Bool) :=
  ¬publicExclusion ∧ (otherHarm ∨ 100<thirdDamage) ∧ ¬(stationary ∧ clearOfPassengers)
--@ 28052 28054 28065 | 非业主驾驶人，第三方财损101美元、合法静止停放且有乘客正在登机，仍越过小额与空机两排除；政府承租并独控另排除 | 机关已认定有索赔归责，无其他伤亡、保险或豁免，财损为非控制非机载，发动机未开未启动。登机者为搭乘目的
theorem boarding (loss : Nat) :
    (operatorCase loss false true false (governmental false false true false) ∧
      ¬operatorCase loss false true true false ↔ 101≤loss) ∧
    ¬operatorCase loss false true false (governmental false false true true) := by
  simp [operatorCase,governmental];omega

abbrev passengerMin (hire : Bool) (seats : Nat) := if hire then 10000*seats else 5000*seats
--@ 28055 28059 | 同一事故两名以上乘客受伤，担保命令上限用座位数而非受害人数，营业飞行对应上限为非营业的两倍 | 仅乘客累计子限，非雇员工伤，分别满足每人一万或五千，§49I另准酌计保额不足的保单，不把上限当必令缴额
theorem passengerSeats (seats injured : Nat) (h : 2≤injured) (k : injured≤seats) :
   passengerMin true seats=2*passengerMin false seats ∧
   (passengerMin false seats>10000 ↔ 2<seats) ∧ passengerMin true seats≥20000 := by
  simp [passengerMin];omega

abbrev selfCancel (days lead : Nat) (finalJudgment : Bool) :=
  finalJudgment ∧ 30<days ∧ 10≤lead
--@ 28052 28057 28054 | 自保证书免事故担保；对终局判决30日未付且提前10日通知后须撤证，普通合理原因仅可撤 | 限已核发且仅该自保依据，损害赔偿判决终局，提前通知为保守联合门槛，不追溯既往事故
theorem selfInsured (days lead : Nat) :
    (selfCancel days lead true ∧ ¬selfCancel days lead false ↔ 31≤days ∧ 10≤lead) := by
  simp [selfCancel];omega

abbrev returnClock (noSuit : Bool) (since : Nat) := noSuit ∧ 12≤since
--@ 28056 28060 | 原事故后已满一年不等于暂停后满一年，缴存返还证据窗口与停照解除替代窗口起算点不同 | 独立两案，无和解违约再担保，第一案十日通知及证明、无诉未清等满足，第二案始终未缴、无诉且证据足，无其他恢复事由，整月周年
theorem airRelease (accident suspension now : Nat) (same : accident≤suspension) :
    (returnClock true (now-accident) ∧ ¬returnClock true (now-suspension) ↔
      accident+12≤now ∧ now<suspension+12) ∧
    (returnClock true (now-suspension) → returnClock true (now-accident)) := by
  simp [returnClock];omega

abbrev inbound (pilot owner responsible symmetric : Bool) (notice : Nat) :=
  (pilot ∨ (owner ∧ responsible)) ∧ symmetric ∧ 10≤notice
--@ 28058 28054 | 州外未交航空事故担保导致本州居民停权，本州对等处理以反向适用、驾驶或负法律责任的机主和十日通知为界 | 已收外州通知，外州按未交担保停撤、尚无合规证明，symmetric 表示相同事实下本州会暂停非居民操作权
theorem reciprocalSuspension (d : Nat) (same : Bool) :
    (inbound true false false same d ∧ ¬inbound false true false same d ∧
      inbound false true true same d ↔ same ∧ 10≤d) := by simp [inbound]

abbrev affectedAccess (request affected : Bool) := request ∧ affected
abbrev genuine (proved intent effect : Bool) := proved ∧ ¬intent ∧ ¬effect
--@ 28061 28062 | 权利受影响的受让人书面调阅不等于停登飞机过户，真实买卖仍可能以规避效果受阻 | 机关认可为真实、主观无规避，资料属本法行政形成，不影响另有担保权者
theorem saleAndAccess (written effect : Bool) :
    (affectedAccess written true ∧ ¬genuine true false effect ↔ written ∧ effect) := by
  simp [affectedAccess,genuine]

abbrev filingDuty (suspended returned : Bool) := suspended ∧ ¬returned
abbrev returnFine (suspended returned intentional : Bool) (sum : Nat) :=
  filingDuty suspended returned ∧ intentional ∧ 10≤sum ∧ sum≤500
--@ 28063 28064 28068 | 停登后未即还证须请求法院，故意与否改变罚金条件；破产免责不解除本法要求 | 未还证与经营另罚分开，法院听证后可令归还，限州法文字不判联邦破产法优先
theorem certificateDefault (fine : Nat) :
   filingDuty true false ∧ ¬returnFine true false false fine ∧
    (returnFine true false true fine ↔ 10≤fine ∧ fine≤500) := by
  simp [returnFine,filingDuty]

abbrev alternateService (registeredPath otherValid : Bool) := registeredPath ∨ otherValid
abbrev airMail (operated declaration affidavit receipt : Bool) (fee days : Nat) :=
  operated ∧ declaration ∧ fee=2 ∧ days≤10 ∧ affidavit ∧ receipt
--@ 28067 28072 28066 | 州内驾驶即使无证也进入事故代理送达；按§49Q最后地址挂号途径，两美元十日内寄且须交宣誓书与原收据，其他法定途径保留 | 单一被告，原文所称主席与行政长及§§3A–E衔接均假定已妥善解决，仅算指定邮寄步骤，非判决送达有效性
theorem airProcess (d : Nat) (other : Bool) :
    (alternateService (airMail true true true true 2 d) other ∧
      ¬alternateService (airMail true true true false 2 d) other ↔ d≤10 ∧ ¬other) := by
  cases other <;> simp [alternateService, airMail]

abbrev independentReturn (otherInvalid discharged suspended returned : Bool) :=
  let q := ¬otherInvalid
  let r := ¬discharged
  (q,r,filingDuty suspended returned)
--@ 28069 28087 28068 28063 | 固定有效的独立停登根据，另一条失效、个案适用无效及免责的组合不改变还证要求 | §49S及§52可分规则，另一项选§49Q邮寄步骤，停登已有效且不依赖该步骤，联邦优先问题不处理
theorem savings (i b s r : Bool) :
   ((independentReturn i b s r).2.2 ↔ (independentReturn false false s r).2.2) ∧
    (independentReturn true true true false).2.2 := by
  simp [filingDuty]

abbrev municipalBoard (n experts : Nat) := 3≤n ∧ n≤11 ∧ n%2=1 ∧ 1≤experts ∧ experts≤n
abbrev appointers (county countyBoard mayorCouncil : Bool) :=
   if county then countyBoard else mayorCouncil
--@ 28023 28077 | 普通市机场要求奇数3至11且至少一名有经验者，县机场沿用人数与经验而改由县委员任命 | 仅单一市与单一县，排除1947年前特别法及联合机场，满编
theorem countyAirport (n : Nat) :
    (municipalBoard n 1 ↔ n=3 ∨ n=5 ∨ n=7 ∨ n=9 ∨ n=11) ∧
    appointers true true false ∧ ¬appointers false true false ∧ ¬municipalBoard n 0 := by
  simp [municipalBoard,appointers];omega

abbrev leaseTerm (special approval : Bool) (years : Nat) :=
  approval ∨ (¬special ∧ years≤20)
abbrev publicUse (reasonable uniform exclusiveRental : Bool) := reasonable ∧ uniform ∧ ¬exclusiveRental
--@ 28078 28080 28085 | 市有机场划地自驾车租赁特许，一般20年不需额外长期批准也不得排他，特别市镇短期仍需批准 | 用于机场目的地块，特别为New Bedford、Beverly、Southbridge，合理收费且不剥夺公共依法同等使用，协议明文排他
theorem concession (duration : Nat) :
   (leaseTerm false false duration ∧ ¬leaseTerm true false duration ∧
     publicUse true true false ∧ ¬publicUse true true true ↔ duration≤20) ∧
   leaseTerm true true duration ∧ ¬publicUse false true false := by
  simp [leaseTerm,publicUse]

abbrev municipalLand (appropriated withinTown outsidePurchase : Bool) :=
  appropriated ∧ (withinTown ∨ outsidePurchase)
abbrev townRule (approved published consistent : Bool) := approved ∧ published ∧ consistent
--@ 28076 28079 28082 | 拨款后可为设机场跨界购地，辖外设施使用规则亦须州航空批准和依法公布 | 两地均为市镇自设、机关控制设施，已符合其余法律，购地非征用，规则与联邦州法一致
theorem airportOutside (appropr pub : Bool) :
    (municipalLand appropr false true ∧ ¬townRule true pub true ↔ appropr ∧ ¬pub) ∧
    ¬townRule false true true ∧ ¬municipalLand false true false := by
  simp [municipalLand,townRule]

abbrev federalProcedure (direct agent : Bool) (federal : Nat) :=
  0<federal ∧ (direct ∨ agent)
--@ 28081 28084 | 市镇机场施工合同只要部分联邦出资，委员会直接或经州航空代理均可依联邦程序；全地方资金无此入口 | 两款交集施工事项，联邦机关依法规定程序、授权委托有效，非免除全部州实体法
theorem jointProcurement (amount : Nat) :
    (federalProcedure true false amount ∧ federalProcedure false true amount ↔ 1≤amount) ∧
    ¬federalProcedure true false 0 := by simp [federalProcedure];omega

abbrev jointVote (partners votes : Nat) := 2≤partners ∧ votes=partners
--@ 28086 | 两个以上市镇联合机场，涉及资本性扩建的协议修改须各市镇同意，简单多数不足的最小规模是三 | 其余法定手续满足，城市为市长和市议会均批准，镇为镇民大会同意，每市镇只计一票
theorem airportUnanimity (p votes : Nat) (hv : votes≤p) (hp : 2≤p) :
   (p<2*votes ∧ ¬jointVote p votes → 3≤p) ∧
   (3<2*(2:Nat) ∧ ¬jointVote 3 2) := by
  unfold jointVote;omega


abbrev camera (stopSpace laneStanding lawfulDirection : Bool) :=
  stopSpace ∨ (laneStanding ∧ ¬lawfulDirection)
abbrev campaign (signed : Bool) (days : Nat) := signed ∧ 60≤days
--@ 28319 28322 28325 | 站点禁停与公交专道依警员指挥停驻分开，挂牌和宣传满60日不消灭急救运送驾驶人例外 | 采纳区域，站点为已标识站点停车，专道只有停驻无站点停车，急救为救护车紧急履职送医。只论驾驶人豁免
theorem cameraCoverage (d : Nat) (ambulance : Bool) :
    (camera true false false ∧ ¬camera false true true ∧ campaign true d ∧ ¬ambulance ↔
      60≤d ∧ ¬ambulance) ∧ camera false true false ∧ ¬campaign false d := by
  simp [camera,campaign]

abbrev redirect (complete : Bool) (days : Nat) := complete ∧ days≤45
abbrev notifyRMV (n : Nat) := 5≤n
--@ 28321 28319 | 租车公司书面完整资料45日从违规日起算，第五张未决通知按同一执法主体而非跨主体合并 | 已确认租用及违章；站点由受服务市镇执法，车载由公交机构，两主体。只测各主体通知义务，未含迟交纠正或登记官收到后的执行
theorem dividedNotices (bus town days : Nat) (h : bus+town=5) :
    (redirect true days ∧ ¬notifyRMV bus ∧ ¬notifyRMV town ↔
      days<46 ∧ 0<bus ∧ 0<town) ∧ ¬redirect false days := by
  simp [redirect,notifyRMV];omega

abbrev disclosureGate (supports rebuts material : Bool) := (supports ∨ rebuts) ∧ material
abbrev photoBasis (captures masked : Bool) := ¬captures ∨ masked
--@ 28323 | 照片不利与有利于违章认定均可过法院披露的关联性必要条件，但拍到车内人员未遮挡的原片仍不能作本章处罚依据 | 外部程序且违章与民刑责任认定有关，未断定法院准予；登记车主例外限发现与采纳，不覆盖处罚依据
theorem sensitivePhoto (relevant : Bool) :
   (disclosureGate false true relevant ∧ disclosureGate true false relevant ∧
     ¬photoBasis true false ↔ relevant) ∧ ¬disclosureGate false false true := by
  simp [disclosureGate,photoBasis]

abbrev annualCompliance (data equity publication filed : Bool) (date : Nat) :=
  data ∧ equity ∧ publication ∧ filed ∧ date≤301
--@ 28324 28326 | 采取全额可回收合理成本抵扣时，公交相机净额可为零，仍须按时公开递交含社会与种族公平影响的年报 | 采纳机关，无其他抵扣，实收扣至零，月日编码，data 为罚单数量与地点，filed 含全部法定收件人
theorem zeroNet (collect cost : Nat) (equity : Bool) :
    (collect-cost=0 ∧ annualCompliance true equity true true 301 ↔
      collect≤cost ∧ equity) ∧ ¬annualCompliance true true true true 302 := by
  simp [annualCompliance];omega

abbrev consultation (board compact : Bool) := board ∧ compact
abbrev inclusiveRoad (safe allAges allAbilities multiple : Bool) := safe ∧ allAges ∧ allAbilities ∧ multiple
--@ 28313 28314 28316 28327 | 无障碍覆盖须含所有能力群体；完整街道项目两处咨询均须履行，制定细则为可，与公交相机实施必要规则的应当区分 | 地方自筹新旧道路市镇补助计划，安全可达和多方式既定，不推导个案补助资格。相机规则限authority
theorem inclusivePractice (abilities board compact : Bool) :
    (inclusiveRoad true true abilities true ∧ consultation board compact ↔
      abilities ∧ board ∧ compact) ∧
    (∃ streets cameraRule : Bool, cameraRule ∧ ¬streets) := by
  exact ⟨by simp [inclusiveRoad,consultation],false,true,by decide⟩

abbrev lockable (frame first rear : Bool) := frame ∧ first ∧ rear
--@ 28288 28291 | 停车设施须能锁车架和两轮，普通公交站旁合格停车地方分担率是普通自行车道两倍，独特区域项目地方分担为零 | 合格拨款申请，同成本按四元单位、非机动两轮，独特区域由专员认定
theorem cycleShare (d : Nat) :
    lockable true true true ∧ ¬lockable true true false ∧
    4*d-2*d=2*(4*d-3*d) ∧ 4*d-4*d=0 := by
  simp [lockable];omega

abbrev comment (agency elected notified affected : Bool) :=
  affected ∧ (agency ∨ elected ∨ notified)
--@ 28289 | 自行车道方案受影响主体，普通团体合理书面通知改变参与机会，公机构或相关市镇民选官员无此门槛 | 提前至各阶段定案或承诺前可考虑意见，只论明列范围
theorem cycleVoice (agency elected : Bool) :
   (comment agency elected true true ∧ ¬comment agency elected false true ↔ ¬agency ∧ ¬elected) := by
  simp [comment]

abbrev gateway (road work : Bool) := road ∧ work
abbrev interstateParty (border publicAgency : Bool) := border ∧ publicAgency
--@ 28308 28309 28311 28312 | 指定门户路段的排水改善，主管可与私人订约，部长跨州专门路径限邻州列举机关 | 取North Adams 8号交点至纽约界2号公路，范围外普通道路不属本计划。仅比较两项明文授权
theorem gatewayAgreement (inSegment : Bool) :
    (gateway inSegment true ∧ ¬interstateParty true false ∧ interstateParty true true ↔ inSegment) ∧
    ¬interstateParty false true := by simp [gateway,interstateParty]

abbrev committee (called met : Bool) (chief : Nat) := (called → met) ∧ chief=1
--@ 28158 28159 28160 | 安全委员会一名执行主任与州长召集开会是不同要求，必要合理旅行费可支未支不消除开会义务 | 州长已配置必要人员，支出限履责合理差旅，未支不推定故意阻挠
theorem safetyMeeting (n : Nat) :
    (committee true true n ∧ ¬committee true false n ↔ n=1) ∧
    (∃ paid : Nat, paid=0 ∧ committee true true 1) := by
  exact ⟨by simp [committee],0,by decide⟩

abbrev lateDefense (missing unstoppable delay judicial : Bool) :=
  missing ∧ ¬(unstoppable ∨ delay ∨ judicial)
--@ 28229 28232 | 普通当场交付抗辩与非警员申请刑事控告无需证明开单分开；身份调查确需额外时间即排除该项抗辩 | 不含致死、电子例外或其他特殊条款，警员依法尽快补记，民众申请限§3(B)，不保证获准
theorem noticeDefense (unable judicial : Bool) :
   (lateDefense true unable false judicial ∧ ¬lateDefense true unable true judicial ↔
      ¬unable ∧ ¬judicial) := by simp [lateDefense]

abbrev campus (onGround separateData : Bool) := onGround ∧ separateData
--@ 28230 28094 | 州立高校警员校内开单权限与单独采集分析义务并存，单纯采集失败不依§63(c)使拦停无效 | 限董事会依法任命的州立大学或社区学院警员，拦停其他合法性给定，权限不扩及校外，分别分析
theorem campusStops (grounds valid : Bool) :
   (campus grounds true ∧ ¬campus grounds false ∧ valid ↔ grounds ∧ valid) ∧
    ¬campus false true := by simp [campus]

abbrev falsify (knows completed tried : Bool) := knows ∧ (completed ∨ tried)
--@ 28227 28238 28234 | 纸本用完两份审计表返还与留存各一，不当处置罚单构成职务不当；明知而仅未遂已在处罚条文列举 | 固定有权限的主管，讨论不当销毁单据而非合法作废；既遂才按§9本项，§10罚及未遂
theorem auditTrail (sent kept : Nat) (h : sent+kept=2) :
   ((0<sent ∧ 0<kept) ↔ sent=1 ∧ kept=1) ∧
    falsify true false true ∧ ¬falsify false true true := by
  simp [falsify];omega

abbrev electronic (court registrar justice : Bool) := registrar ∧ (court → justice)
--@ 28235 28236 | 与法院间纯电子通信须共同决定，其他登记通信可单定；州际互惠协议另需公共安全部长同意 | 只检实施两章的授权及协议批准，不假定已经启用
theorem interstateElectronic (judge secretary : Bool) :
   (electronic false true judge ∧ ¬electronic true true judge ∧ secretary ↔
      ¬judge ∧ secretary) := by simp [electronic]


abbrev requiredTrailer (weight : Nat) := 3000<weight
abbrev ordinaryTime (application registration : Nat) := application≤10 ∧ application≤registration
--@ 28252 28282 28255 | 总重3001磅拖车转手有十日内申请及新登记前置要求，报废证豁免却不设此重量界 | 限无其余豁免、章生效后取得，登记申请在办证申请之后或同日稍晚，§20B各类拖车均不必取得salvage title
theorem trailerBoundary (weight day : Nat) :
    (requiredTrailer weight ∧ ¬ordinaryTime day 9 ∧ day≤10 ↔
      3001≤weight ∧ day=10) ∧ ¬requiredTrailer 3000 := by
  simp [requiredTrailer,ordinaryTime];omega

abbrev voluntary (agricultural special knows personal : Bool) :=
  (agricultural ∨ special) ∧ knows ∧ personal
--@ 28239 28252 28283 | 农业机具与特殊移动设备虽可自愿领证，仍不得损及不知情受让人，另须符合一般动产担保完善法 | 主要为农业用途设计适配且按定义，固定已领自愿证及本章步骤，测试两项必要门槛
theorem optionalTitle (knows personal : Bool) :
    (voluntary true false knows personal ∧ voluntary false true knows personal ↔
      knows ∧ personal) ∧ ¬voluntary true false false true := by
  simp [voluntary]

abbrev originDoc (model : Nat) (present safe dual : Bool) :=
   present ∧ (1980≤model → safe) ∧ dual
--@ 28284 28285 | 新车经特许经销商销售首次申领，1980款起产地证须安全纸，双签不能替代 | 州内厂家交付特许经销商、后由其零售，新车，安全纸经批准，dual 指车主和经销商均签字，只检两项
theorem originPaper (year : Nat) :
   (originDoc year true true true ∧ ¬originDoc year true false true ↔ 1980≤year) ∧
   ¬originDoc year true true false := by simp [originDoc]

abbrev recordCheck (titled theft : Bool) := titled ∧ theft
abbrev conversionIgnore (conversion warrant : Bool) := conversion ∧ ¬warrant
--@ 28286 28287 28275 | 首证车号双库核对，若登记证按编号、失窃记录皆全而少查其一仍不足；侵占报告无逮捕令时可不采，非所有失窃均可不采 | 警察失窃报告与车主侵占报告分开；§9的车号索引外还须证号及姓名索引，非断定无匹配即可领证
theorem firstSearch (regular reports : Bool) :
   (¬recordCheck regular reports ↔ ¬regular ∨ ¬reports) ∧ conversionIgnore true false ∧
    ¬conversionIgnore true true ∧ ¬conversionIgnore false false := by
  cases regular <;> cases reports <;> decide

abbrev lateClaim (elapsed : Nat) (notice application surrendered : Bool) :=
  4≤elapsed ∧ ¬notice ∧ application ∧ surrendered
--@ 28240 28243 | 外州原登记法不以列名完善，未交§12(b)保证金的特别证满4月无通知仍须申请交回才换证；保证金路线额度为车价1.5倍 | 不混用§36历史警示证。两案分别以无异议及主管未确信而要求担保为前提，车价取偶数美元，非担保当然获准
theorem priorLien (elapsed half : Nat) :
    (lateClaim elapsed false true true ∧ ¬lateClaim elapsed false true false ↔ 4≤elapsed) ∧
    2*(3*half)=3*(2*half) ∧ (0<half → 2*half<3*half) := by
  simp [lateClaim];omega

abbrev delivery (lien electronic waived : Bool) :=
  (lien && !(electronic && waived), !lien)
--@ 28241 28242 28245 28251 | 纸本新证和副本通常寄首位留置权人，无则寄业主；电子记载下免寄首位须裁量，副本转让申请另等15日 | 普通首证及转让，未清偿、无§11A新清偿例外，副本另按§14(b)仅计受让人新证等待，不断言届时必签发
theorem firstLien (d : Nat) :
    delivery true false false=(true,false) ∧ delivery false false false=(false,true) ∧
    delivery true true false≠delivery true true true ∧ (¬15≤d ↔ d≤14) := by
  refine ⟨by decide,by decide,by decide,?_⟩;omega

abbrev wrongfulTitle (fee contrary fake incomplete special : Bool) :=
  ¬fee ∨ (contrary ∧ ¬special) ∨ fake ∨ incomplete
abbrev salvageApplication (abandoned attempts : Nat) (claimPaid dealer : Bool) :=
  2≤attempts ∧ ((claimPaid ∧ ¬dealer) ∨ (¬claimPaid ∧ dealer ∧ 30<abandoned))
--@ 28253 28254 28244 28243 | 未赔付且保险人安排二或三级经销商接收的遗弃车辆，30日整不够；两次书面催取后第31日可免交原证，但不豁免费用，§12疑权保证程序排除 | §20(e)(2)，按末任车主与全部已知留置权人正确寄发，证据齐，非高龄车，无虚假资料，§13只验非所有人与欠费两项
theorem abandoned (d count : Nat) :
   (salvageApplication d count false true ∧ ¬wrongfulTitle true true false false true ↔
     31≤d ∧ 2≤count) ∧ wrongfulTitle false true false false true ∧
     wrongfulTitle true true false false false := by
  simp [salvageApplication,wrongfulTitle];omega

abbrev insuredSalvage (age attempts : Nat) :=
   age<10 ∧ salvageApplication 0 attempts true false
--@ 28253 28255 28254 | 保险人已付全损并取得所有权但取不到原证，书面两试后，九年和十年乘用车在报废证申请义务投影不同 | 非§20(e)(2)经销商，已按指定对象索证且无其他豁免。十年起不必领报废证，不将免领等同禁止领取或一概自动取得普通证
theorem agingCar (age tries : Nat) :
    (insuredSalvage age tries ∧ ¬insuredSalvage (age+1) tries ↔ age=9 ∧ 2≤tries) := by
  simp [insuredSalvage,salvageApplication];omega

abbrev electronicSale (signed process paper handled assigned titleBefore : Bool) :=
  signed ∧ process ∧ (paper → handled) ∧ assigned ∧ titleBefore
--@ 28281 28264 28246 28242 | 电子程序与有效电子签名未解除交车时转交权证、买方先取权再投保或登记及既有纸证管理 | 2026年1月1日起§24规定交易程序已具备、符合110G签名要求，规定形式保管、注销或交回之一均算，非推测系统上线
theorem transferDigital (paperHandled transfer firstTitle : Bool) :
   (electronicSale true true false paperHandled transfer firstTitle ∧
     ¬electronicSale true true true paperHandled transfer firstTitle ↔
    ¬paperHandled ∧ transfer ∧ firstTitle) := by
  cases paperHandled <;> cases transfer <;> cases firstTitle <;> decide

abbrev widowIssue (willOverrides affidavit old oldReturned paid : Bool) :=
   ¬willOverrides ∧ affidavit ∧ (if old then oldReturned else paid)
--@ 28247 28250 28269 | 州内已婚居民自用车继承，旧证转名免变更费；无旧证且须首次领证则适用应缴费用 | 存活配偶已书面申请并交死亡证明，确为自用、无其他减免，宣誓书另需，不对遗嘱解释作判断
theorem survivor (willOverrides affidavit : Bool) :
   (widowIssue willOverrides affidavit true true false ∧
    ¬widowIssue willOverrides affidavit false false false ↔ ¬willOverrides ∧ affidavit) := by
  cases willOverrides <;> cases affidavit <;> decide

abbrev skipDealer (business inState resale gotTitle : Bool) :=
   business ∧ inState ∧ resale ∧ gotTitle
abbrev skipCreditor (succeeds resale : Bool) := succeeds ∧ resale
--@ 28239 28246 28248 28249 | 本州经销商收证待售暂免寄证，与收回车辆并继受待售的留置权人免领新证不同；仅待售不足 | 前者买入持有销售，后者依协议合法终止，非普通转让；后续转售手续保留
theorem resale (resale got succeeds : Bool) :
   (skipDealer true true resale got ∧ ¬skipCreditor succeeds resale ↔
     resale ∧ got ∧ ¬succeeds) ∧ ¬skipDealer true false true true := by
  cases resale <;> cases got <;> cases succeeds <;> decide

abbrev salvageTransfer (licensed : Bool) (d : Nat) := licensed ∨ d≤10
abbrev junked (d : Nat) (cancelled futureReg : Bool) := d≤10 ∧ cancelled ∧ ¬futureReg
--@ 28256 28258 | 报废证车辆普通受让人与拆毁接收均有交付起10日窗口，持证经销商在前一窗口例外，交回注销后不能再次登记上路 | 普通受让限§20C(b)再申报废证，拆毁为另一案§20E交回注销，无其他违法后果判断
theorem junkPath (d : Nat) :
   (salvageTransfer true d ∧ ¬junked d true false ↔ 10<d) ∧
   (salvageTransfer false d ↔ junked d true false) ∧ ¬junked d true true := by
  simp [salvageTransfer,junked]

abbrev inspectBefore (salvage restored recovered welded : Bool) (frames : Nat) :=
  (salvage ∧ (restored ∨ recovered)) ∨ (¬salvage ∧ welded ∧ 2≤frames)
--@ 28257 28259 | 被盗全损车找回无需等重建便触发注册销售前申领及检测；非全损拼车则在拼接两车车架触发 | 全损案已有报废证，非全损案所有车架均非全损。检查不等同适路检验
theorem reconstructed (n : Nat) :
   (inspectBefore true false true false n ∧ ¬inspectBefore false false true true n ↔ n<2) ∧
   inspectBefore false false false true 2 := by simp [inspectBefore]

abbrev newLien (independent dealer : Bool) := independent ∧ ¬dealer
abbrev lienBundle (application fee certificate : Bool) := application ∧ fee ∧ certificate
--@ 28261 28262 28271 28267 | 租金仅随出售变价不创设担保；另行创设且非经销商库存等排除时才进入本章专属完善通知路径，列名须交申请、证和费 | 限本章发证车辆、无其他排除。independent 为独立担保成立事实；只验新增留置权记录流程，不裁定优先权
theorem securityRoute (created dealer : Bool) :
   (newLien created dealer ∧ lienBundle true true true ∧ ¬lienBundle true false true ↔
     created ∧ ¬dealer) ∧ ¬newLien false false := by simp [newLien,lienBundle]

abbrev namedDisclosure (named written : Bool) := named ∧ written
--@ 28263 28266 | 担保权已转让而受让人尚未列名时，原列名人仍负义务；不知转让者与其交易受保护，书面询问另有要求 | 业主书面问借款和担保协议、原权人仍列名，受让人非业主，不把列名当转让生效要件
theorem assignmentLag (known written : Bool) :
    (namedDisclosure true written ∧ ¬known ↔ written ∧ ¬known) ∧
    ¬namedDisclosure false written := by simp [namedDisclosure]

abbrev releaseBy (demand : Nat) := min (demand+3) 10
abbrev administrative (noticeExpired pattern deliberate officialFault : Bool) :=
  (noticeExpired ∨ pattern ∨ deliberate) ∧ ¬officialFault
--@ 28264 28265 | 权证在清偿权人手中，催告后3日与绝对10日的约束第7日相交；即便超期且属模式性违规，登记机关致误仍排除行政责任 | 电子款到账即清偿，催告不早于清偿。通知及合理期限均足或模式非孤立或故意非错误，行政裁罚为可
theorem dischargeLine (demand d : Nat) :
   (releaseBy demand<10 ↔ demand<7) ∧
   (releaseBy demand<d ∧ administrative false true false false ∧
     ¬administrative true true true true ↔ demand+3<d ∨ 10<d) := by
  simp [releaseBy,administrative];omega

abbrev titleAction (notice hearing fraud error scrapped : Bool) :=
  notice ∧ hearing ∧ (fraud ∨ error ∨ scrapped)
--@ 28268 28272 27951 28273 | 错发证经通知和听证机会触发停撤，受害方按修后30日窗口可审查，该章本身不设发证损害赔偿 | 2025年7月1日后普通决定。只看§30转引时间和§31本章，未判断另法救济，停撤本身不废证上担保
theorem titleReview (notice hearing : Bool) (d : Nat) :
   (titleAction notice hearing false true false ∧ appealDay 20260101 d ↔
     notice ∧ hearing ∧ d≤30) := by
  simp [titleAction,appealDay,and_assoc]

abbrev priorRegistered (active lastMA : Bool) := active ∨ lastMA
abbrev appliesOld (prior transferred issued encumbered failed : Bool) (date : Nat) :=
 ¬prior ∨ transferred ∨ issued ∨ encumbered ∨ failed ∨ 19820901≤date
--@ 28276 28277 28278 28279 28280 | 旧车从过渡豁免进入本章不代表旧担保已转换完善规则，警示证无列名时仍走原规则；旧登记不因标题证书无效当然无效 | 历史情形，1972年9月1日前登记且生效前末次本州登记，无中途转让等触发，§36警示证为可，§37含名领证为分界
theorem transition (date : Nat) :
   (appliesOld (priorRegistered false true) false false false false date ↔ 19820901≤date) ∧
    appliesOld true false true false false date := by
  simp [appliesOld,priorRegistered]


abbrev escalation (prior twelve amount : Nat) :=
  if prior=0 then 500≤amount else if 5≤twelve then 5000≤amount else 1000≤amount ∧ amount≤2000
--@ 28274 28265 28264 | 留置权人未依法释放经§24A认定违规，过去12月已被引证处罚五次与四次，法定再罚区间分离 | 同一留置权人再犯，涉及§24，数额为整美元，不推定机关已认定责任或忽略行政抗辩
theorem titleEscalation (amt : Nat) :
    ¬(escalation 5 4 amt ∧ escalation 5 5 amt) ∧ escalation 5 4 2000 ∧
    escalation 5 5 5000 ∧ escalation 0 0 500 := by
  simp [escalation];omega

abbrev numbered (mechanical federal : Bool) := mechanical ∧ ¬federal
abbrev titledBoat (mechanical designed federal : Bool) (feet : Nat) :=
   (mechanical ∨ designed) ∧ ¬federal ∧ 14≤feet
abbrev inMA (elsewhere current : Bool) (days : Nat) := ¬(elsewhere ∧ current ∧ days≤60)
--@ 28162 28176 28195 28202 | 合格外州编号效力延至连续60日但不改变14英尺以上机动船的权证分类，61日开始本州编号例外失去 | 主要在州内使用，实际机械推进，外州制度获准，无有效联邦海事文书和其他例外。§36只论定义，非推定具体领证日期
theorem boatCategories (length days : Nat) :
   (numbered true false ∧ titledBoat true true false length ∧ inMA true true days ↔
      14≤length ∧ 61≤days) ∧ ¬numbered true true ∧ ¬titledBoat true true true length := by
  simp [numbered,titledBoat,inMA];omega

abbrev nightPair (length : Nat) (white combined : Bool) :=
  (length<16 ∨ (16≤length ∧ length<26)) ∧ white ∧ combined
--@ 28209 28215 28166 | 甲和一类机动船夜航均需尾白灯等，出租人不能因由租客负责装备便放行缺灯船；日落后缺灯且有重大风险可终止 | 普通§5(b)航行，不含另设灯制或例外，灯具其余规格合格，警员已观察并判断风险，终止为可
theorem nightLaunch (length : Nat) (risk : Bool) :
   (nightPair length true true ∧ ¬nightPair length false true ∧ risk ↔
      length<26 ∧ risk) := by
  cases risk <;> simp [nightPair] <;> omega

abbrev kayakSafety (beg novice skirt wet : Bool) (people vests : Nat) :=
  people≤vests ∧ ((beg ∨ novice) ∧ skirt → wet)
--@ 28169 28210 | 有偿皮艇初学课堂，任一阶段用连接式防水裙即需湿式脱离训练，人人有合格浮具也不替代，限责免责条款无效 | 非竞赛，无额外浮具令，非§5无动力船，教员三项认证齐全，浮具适合且可取
theorem instructorDuty (n v : Nat) (skirt : Bool) :
   (kayakSafety false true skirt true n v ∧ ¬kayakSafety false true skirt false n v ↔
      n≤v ∧ skirt) := by
  cases skirt <;> simp [kayakSafety]

abbrev jet (acres age : Nat) (near slow : Bool) := 75≤acres ∧ 16≤age ∧ (near → slow)
abbrev twelveLimit (established : Bool) (mph : Nat) := established → mph≤12
--@ 28220 28164 | 白日穿救生衣骑水上摩托，75英亩16岁达界也须近岸可舵最低速；没有所列限速的水域不套12英里特限 | 就§11与§9A检验，各类近距用距岸100英尺及离岸远超150英尺两案，未评价其他限速或安全证
theorem jetLimits (acres age mph : Nat) :
   (jet acres age true true ∧ ¬jet acres age true false ∧ twelveLimit false mph ∧
    ¬twelveLimit true mph ↔ 75≤acres ∧ 16≤age ∧ 12<mph) := by
  simp [jet,twelveLimit,and_assoc]

abbrev diverSpeed (distance speed : Nat) := distance≤100 → speed≤3
--@ 28168 28170 | 可见潜水旗近区超过每小时三英里触发驾驶人10至50罚金区间，外区仍须谨慎 | 旗与潜者位置合格，速度距离按整数，采用半径含边界，不评其他违法
theorem flagBand (radius mph amount : Nat) :
   (¬diverSpeed radius mph ∧ 10≤amount ∧ amount≤50 ↔
     radius≤100 ∧ 4≤mph ∧ 9<amount ∧ amount<51) := by
  unfold diverSpeed;omega

abbrev inspectObstruction (prevents refuses : Bool) := prevents ∨ refuses
--@ 28165 28204 28167 28205 | 依法登船检查时企图阻止或拒示编号证均触及百元罚金，裁定后20%另附，逮捕另需相当理由 | 各案单一已认定责任，拒证为驾驶人应要求拒示，非一般未交回，逮捕为可，未计其他费用
theorem officerDemand (cause : Bool) :
   (inspectObstruction true false ∧ inspectObstruction false true ∧ cause ↔ cause) ∧
   100+100*20/100=(120:Nat) := by
  cases cause <;> decide

abbrev inTime (dead : Bool) (hours : Nat) := hours≤ if dead then 48 else 120
abbrev alert (threshold loss : Nat) (injury : Bool) := injury ∨ threshold<loss
--@ 28219 28190 | 无伤亡财产损失51至500美元，越野事故须立即通知并48小时内书报；机动船不触发立即通知仍须五日内书报 | 分属两案，符合各自事故定义，五日以同刻不跨时制简化，船员救助身份披露另计
theorem incidentFork (loss hours : Nat) :
   (alert 50 loss false ∧ ¬alert 500 loss false ∧ ¬(hours≤48) ∧ inTime false hours ↔
      51≤loss ∧ loss≤500 ∧ 49≤hours ∧ hours≤120) ∧
   (inTime true hours ↔ hours≤48) := by simp [alert,inTime];omega

abbrev transmit (federal authorized proper : Bool) := federal ∧ authorized ∧ proper
--@ 28163 28219 | 个别船难报告不公开，合法授权联邦机关正式请求仍须移交，不因可做额外统计而允许披露个案 | §10以分局已掌握信息为限，非司法证据采纳，仅法定联邦传送入口
theorem restrictedRecords (formal : Bool) :
   (transmit true true formal ∧ ¬transmit false true formal ∧ ¬transmit true false formal ↔
    formal) := by simp [transmit]

abbrev boatRule (approved conflicts numbering : Bool) (notice : Nat) :=
    approved ∧ ¬conflicts ∧ ¬numbering ∧ 5≤notice
--@ 28171 28174 | 地方船舶规章五日公告与主管批准均必要，编号事项另排除，一般行政程序只在相容时适用 | 本辖水域、一般发行报刊，conflicts 指与章或规则冲突，§18只论第30A章补充适用
theorem waterAuthority (lead : Nat) (consistent : Bool) :
    (boatRule true false false lead ∧ ¬boatRule true false true lead ∧ consistent ↔
      lead≥5 ∧ consistent) ∧ ¬boatRule false false false lead := by simp [boatRule]

abbrev replaceNumber (mutilated encloses : Bool) (day fee : Nat) :=
    day≤15 ∧ fee=1 ∧ (mutilated → encloses)
--@ 28206 28170 | 编号证遗失与毁损均15日一美元，毁损不清仍应随附；手续违法罚金上限50 | 合格书面说明证明及申请，单论§4和§14(a)一般上限，不计附费与程序性处分
theorem substitute (day : Nat) :
    (replaceNumber false false day 1 ∧ ¬replaceNumber true false day 1 ↔ day≤15) ∧
    ¬replaceNumber true true 16 1 := by simp [replaceNumber]

--@ 28207 28208 28211 | 伪造船号证与为隐藏身份毁去船厂编号的罚金上限不同，后者与船用加油枪不合规同为500 | 假定伪造行为及毁号主观要件已足，§5B要求自动关断且不可锁开，单项只论罚金，不含附加及毁号监禁
theorem marineFine (amount : Nat) :
    (amount≤500 ∧ ¬amount≤100 ↔ 101≤amount ∧ amount≤500) := by omega

abbrev freeze (default record satisfied : Bool) := default ∧ record ∧ ¬satisfied
--@ 28212 28213 | 禁排区船用卫生系统排放欠罚款，记录送到即使仅欠部分亦停办并撤销已有编号；§5D另案二次违规罚金至500且证件处分为可 | 前者已指定区域，含已处理污水，satisfied 表示已收清偿通知；后者为转引§37B(g)定罪，非混用处罚
theorem marineDefault (notified : Bool) :
    (freeze true true notified ∧ ¬freeze true false notified ↔ ¬notified) ∧
    (∀ fine : Nat, 100≤fine ∧ fine≤500 → fine≤2000) := by
  constructor
  · simp [freeze]
  · intro f;omega

abbrev racing (approved before trial record : Bool) (elapsed : Nat) :=
  approved ∧ elapsed≤48 ∧ ((before ∧ trial) ∨ (¬before ∧ record))
--@ 28214 28164 | 经批准比赛，前48小时试航排气切换例外不能照搬到赛后，赛后限官方速度纪录试验 | 参赛车艇，紧邻比赛，§11审批已足，无其他适用限制评价
theorem raceWindow (elapsed : Nat) :
   (racing true true true false elapsed ∧ ¬racing true false true false elapsed ∧
    racing true false false true elapsed ↔ elapsed≤48) := by simp [racing]

abbrev rider15 (cc adult : Nat) (visual verbal training parent : Bool) :=
  cc≤90 ∧ 18≤adult ∧ visual ∧ verbal ∧ training ∧ parent
--@ 28177 28178 28184 | 15岁ATV驾驶人即便课程及家长环节合格，排量90与91、成人监督是否兼具视听沟通导致许可分叉 | 本州非赛事，无豁免，已携证明，家长至少一课，监督为全程就环境合理相信保持目视及口头交流，另有设备地点条件
theorem teenageATV (cc adult : Nat) :
   (rider15 cc adult true true true true ∧ ¬rider15 (cc+1) adult true true true true ∧
    ¬rider15 cc adult true false true true ↔ cc=90 ∧ 18≤adult) ∧
   ¬rider15 90 18 true true true false := by simp [rider15];omega

abbrev vintageSnow (years : Nat) (restored transferred : Bool) := 25<years ∧ restored ∧ ¬transferred
--@ 28179 28180 28181 | 雪地车满26年且实质原状或修复，特别登记可越普通两年有效期但转手终止，两日移交通知另算 | 按已过整年，在正常噪排条件、偶尔自用且登记费已缴，未撤销，卖方书面通知并退证含买方签址
theorem vintageTransfer (years elapsed : Nat) :
   (vintageSnow years true false ∧ ¬vintageSnow years true true ∧ 24≤elapsed ↔
    26≤years ∧ 24≤elapsed) ∧ (2<(3:Nat)) := by simp [vintageSnow];omega

abbrev offRoadNoise (date measured : Nat) :=
   measured≤ if 19980101≤date then 96 else 101
abbrev discipline (hearing notified fail : Bool) := hearing ∧ notified ∧ fail
--@ 28182 28191 | 1998年元旦的制造分界使97至101分贝超标结论不同，持续不符且已通知听证才满足这一路裁量处分条件 | 非获准私人赛道或封闭场，非1985前例外，20英寸规定测试，排除异常噪声独立事由
theorem machineNoise (db : Nat) :
   (offRoadNoise 19971231 db ∧ ¬offRoadNoise 19980101 db ↔ 97≤db ∧ db≤101) ∧
    (discipline true true true ∧ ¬discipline true false true) := by
  simp [offRoadNoise,discipline];omega

abbrev nonresident (home reciprocal designated : Bool) := home ∧ reciprocal ∧ designated
abbrev roadEscape (impassable enacted necessary : Bool) := impassable ∧ enacted ∧ necessary
--@ 28196 28199 28183 28194 | 他州互惠且被指定只关登记，未赋私地产或公路通行权；紧急临时规则可免通常公听却仍限必要健康安全用途 | 一般禁止路段，普通规则须公听；特例为注册官认定常车无法通行、实际颁布且紧急持续，未纳入其他许可
theorem offRoadEntry (need : Bool) :
   (nonresident true true true ∧ ¬roadEscape true true need ↔ ¬need) ∧
   ¬nonresident true true false ∧ ¬roadEscape true false true := by
  simp [nonresident,roadEscape]

abbrev adultPermits (age : Nat) (violates negligent : Bool) := age<18 ∨ (violates ∧ negligent)
--@ 28189 28184 | 成年控制人明知允许他人驾驶，17岁升18岁时，违反本章且过失驾驶才保持两侧的连带损害责任 | 已有操作致损，控制人非车主与年龄误判均不抗辩；仅损害项，另分§26(b)须违规、罚金及返还责任
theorem jointDamage (violates negligent : Bool) :
    (adultPermits 17 violates negligent ∧ ¬adultPermits 18 violates negligent ↔
      ¬violates ∨ ¬negligent) := by cases violates <;> cases negligent <;> decide

abbrev blood (age bac : Nat) := if 21≤age then 8≤bac else 2≤bac
abbrev monthsWait (age : Nat) (prior : Bool) := (if 21≤age then 12 else 24) + if prior then 12 else 0
--@ 28185 28193 | 20与21岁雪地车血醇独立分支仅在0.02%至不足0.08%分离，若都定罪则普通再许可等待期差一年 | 百分比保留两位、检测合法，无其他受影响路径，已有证、即时停照、无改判、按同一次序，困难限制证另计
theorem recreationAlcohol (b : Nat) (prior : Bool) :
   (blood 20 b ∧ ¬blood 21 b ↔ 2≤b ∧ b<8) ∧
   monthsWait 20 prior = monthsWait 21 prior + 12 := by
  cases prior <;> simp [blood,monthsWait]

abbrev hitRun (injury : Bool) (loss : Nat) := injury ∨ 500<loss
abbrev returnYears (death prior : Bool) := if death then (if prior then 15 else 5) else if prior then 2 else 1
--@ 28186 28187 28192 28188 | 单财损离场超500才触发(b)，有伤逃逸(c)进入没收程序及强制停照；(e)过失致死再许可较(c)首犯长4年再犯长13年 | 已明知未停未报身份，(e)另满足危及公众并致死；成年人有证且未翻案，不判实际没收。法院相信应召则两类控告均可发传票
theorem recCollision (d : Nat) (prior : Bool) :
   (hitRun true d ∧ ¬hitRun false d ↔ d≤500) ∧
    returnYears true prior - returnYears false prior = (if prior then 13 else 4) := by
  cases prior <;> simp [hitRun,returnYears]

abbrev vehicleFine (prior : Bool) (fee : Nat) := if prior then 500≤fee ∧ fee≤2500 else fee=250
--@ 28200 28187 28184 | 非法许可未成年人驾驶违反§26(b)，再犯下限是首罚两倍，再犯车辆进入可没收范围 | 已经定罪或裁定，罚金与没收程序分开，未裁判亲属等权益
theorem secondVehicle (amount : Nat) :
   (vehicleFine false amount → vehicleFine true (2*amount) ∧ ¬vehicleFine true amount) ∧
   vehicleFine true 2500 := by simp [vehicleFine];omega

--@ 28201 28205 28203 28200 | §21单项罚款400美元并另加20%，其中300入越野基金、两执法机构各50，附征80另入警务基金；定罪另须书面告知再犯规则 | 本章定罪且全额收缴，非其他附费，两执法单位，告知用易懂文字
theorem assessedShares (f : Nat) (h : 250≤f ∧ f≤500) (k : f%40=0) :
    3*f/4 + 2*(f/8) + f/5 = 6*f/5 ∧ 50≤f/5 ∧ f/5≤100 ∧ 3*(400:Nat)/4 + 2*(400/8) + 400/5=480 := by
  omega


abbrev delayDays (unavailable freeVehicle : Bool) (lost : Nat) :=
  if unavailable && freeVehicle then lost else 0
--@ 28117 | 罢工直接中断维修时，提供免费代用车使15日和最后7日窗口同步延长；已达三修持续瑕疵路径不因停用门槛右移而消失 | (4)限罢工、无其他延期，厂方已证明，整营业日无重叠。既有维修三次均在原期，无偿替车含提供安排
theorem strikeExtends (lost days : Nat) :
    (15+delayDays true false lost≤days ∧ ¬15+delayDays true true lost≤days ↔
      15≤days ∧ days<15+lost) ∧
    (7+delayDays true true lost)-(7+delayDays true false lost)=lost ∧
    repairAttempts 3 (days-lost) true := by
  simp [delayDays,repairAttempts]

abbrev vintageIssue (made registrarChose : Bool) := made ∧ registrarChose
--@ 28095 | 古董车须发牌，尺寸设计由登记官选；允许多种设计不产生拒绝发牌选项 | 已符合发牌条件，尺寸变量是具体设计编号，固定均可由机关合法选定
theorem vintageDesign (size : Nat) :
    (∃ alternative : Nat, size≠alternative ∧ vintageIssue true true) ∧
    ¬vintageIssue false true := by
  exact ⟨⟨size+1,by omega,by decide⟩, by decide⟩

abbrev oldLienRoute (pre named : Bool) := pre ∧ ¬named
abbrev registrationPreserved (early valid otherGround : Bool) := early ∧ valid ∧ ¬otherGround
--@ 28278 28279 28280 | 过渡警示证本身不等于列名，列名改变旧担保走第106章的过渡条件；既有有效登记独立不被标题证瑕疵破坏 | 历史，最迟1972年8月登记，实际签发警示证且仍无列名，registrationPreserved只指§38范围，otherGround 非标题证本身问题
theorem transitionLimits (named : Bool) :
   (oldLienRoute true named ∧ registrationPreserved true true false ↔ ¬named) ∧
    oldLienRoute true false ∧ ¬oldLienRoute false false := by simp [oldLienRoute,registrationPreserved]

abbrev trainedInvestigation (jurisdiction trained cause : Bool) := jurisdiction ∧ trained ∧ cause
abbrev reportResult (disposed snow : Bool) := disposed ∨ snow
abbrev summonsPossible (charged appear : Bool) := charged ∧ appear
--@ 28173 28198 28188 28186 | §26B(c)人伤逃逸尚未法院处理，§32报告已触发，调查及申请控告决定须专项合格，§26D传票还要法院预期应召 | 两个报告条款仅作蕴涵比较，不以§17削弱§32；执法人员有地域权限并已发现实际违规，未判继续逮捕权限
theorem trainedOfficer (trained likely : Bool) :
   (reportResult false true ∧ ¬reportResult false false ∧ trainedInvestigation true trained true ∧
    summonsPossible true likely ↔ trained ∧ likely) ∧ reportResult true false := by
  simp [reportResult,trainedInvestigation,summonsPossible]

abbrev nozzles (automatic lockOpen : Bool) := automatic ∧ ¬lockOpen
abbrev tamper (changed intent : Bool) := changed ∧ intent
--@ 28208 28211 | 船用加油枪即使自动停止仍不能锁开，艇机编号损毁则须隐匿意图，两者最高罚金相同不表示违法条件相同 | §4B前段直接实施，未涉及持有推定与出售，§5B为供艇燃油设备
theorem equipmentIntent (lockOpen intent : Bool) :
   (¬nozzles true lockOpen ∧ ¬tamper true intent ↔ lockOpen ∧ ¬intent) := by simp [nozzles,tamper]

abbrev publicFinance (cost allowed : Nat) := cost≤allowed
--@ 28159 28160 28158 | 一名执行主任且依召集开会时，无差旅与在合理必要额度内支出均与法定职能并存，超限不由该项授权 | 固定人员、办公室等，allowed 为本案必要合理差旅上限，其他财务授权未判
theorem committeeExpense (amount cap : Nat) :
    (committee true true 1 ∧ publicFinance amount cap ↔ amount≤cap) ∧
    publicFinance 0 cap := by simp [committee,publicFinance]

abbrev writtenWarning (convicted written simple : Bool) := convicted → written ∧ simple
--@ 28203 28205 | 本章定罪与仅认定责任均触发罚款附加，只有前者触发§37的易懂书面告知 | 两者均已处罚，限所引条，不推论其他通知义务
theorem marineWarning (written simple : Bool) :
   (writtenWarning false written simple ∧ ¬writtenWarning true written simple ↔
     ¬written ∨ ¬simple) := by cases written <;> cases simple <;> decide

abbrev statuteAction (suspend rights : Bool) := suspend ∧ rights
abbrev forfeitable (injuryConv repeat26 : Bool) := injuryConv ∨ repeat26
--@ 28187 28192 28200 | 首次§26B(c)定罪可进入对物程序且须停驾撤登记；仅有§26再犯即使满足没收门槛也不当然满足§28A | 成年有证已登记，仅§26(b)再犯对比，排除其他触发，没收程序非实际丧失
theorem recConsequences (c repeat26 : Bool) :
   (forfeitable c repeat26 ∧ ¬statuteAction c c ↔ ¬c ∧ repeat26) ∧
     forfeitable true false ∧ statuteAction true true := by cases c <;> cases repeat26 <;> decide

abbrev airportApplications (delegated admin : Bool) := delegated → admin
--@ 28037 28036 28034 | 指定执法机构不改变变通实体要件，却改变申请受理者；原有违章高度不当然允许增加 | 指定机关受理许可与变通两类；未指定时限变通可递市议会或镇委员，非§40G情形
theorem varianceForum (hardship consistent : Bool) :
   (airportApplications false false ∧ ¬airportApplications true false ∧
     variance false hardship consistent ↔ hardship ∧ consistent) ∧
     airportApplications true true := by simp [airportApplications,variance]

abbrev airBooks (charged complete certified : Bool) := charged → complete ∧ certified
--@ 28051 28044 | 两机关分别存档，委员会命令双处留档不替代法院在被控即完整记录并移交认证摘要 | 无定罪前提，法院摘要含指定内容，未加入合理开放时间判定
theorem chargedRecords (complete cert : Bool) :
    (archive true true ∧ ¬airBooks true complete cert ↔ ¬complete ∨ ¬cert) ∧
    ¬archive true false := by cases complete <;> cases cert <;> decide


end MA.Road58.Road
#print axioms MA.Road58.Road.investigationOnly
#print axioms MA.Road58.Road.advisoryBoard
#print axioms MA.Road58.Road.photosensitivity
#print axioms MA.Road58.Road.reflectanceText
#print axioms MA.Road58.Road.guideAndStop
#print axioms MA.Road58.Road.registeredDonor
#print axioms MA.Road58.Road.genderEvidence
#print axioms MA.Road58.Road.laterLicense
#print axioms MA.Road58.Road.durationIntersection
#print axioms MA.Road58.Road.surrenderNotCancellation
#print axioms MA.Road58.Road.addressContents
#print axioms MA.Road58.Road.electionAddress
#print axioms MA.Road58.Road.electionTransmission
#print axioms MA.Road58.Road.returnLicense
#print axioms MA.Road58.Road.documentPaths
#print axioms MA.Road58.Road.learnerNight
#print axioms MA.Road58.Road.annualAttempts
#print axioms MA.Road58.Road.hireFine
#print axioms MA.Road58.Road.noHandsFreeShortcut
#print axioms MA.Road58.Road.defenseAndInsurance
#print axioms MA.Road58.Road.guideBar
#print axioms MA.Road58.Road.warningDevices
#print axioms MA.Road58.Road.municipalApproval
#print axioms MA.Road58.Road.districtAggregation
#print axioms MA.Road58.Road.smallVehicleBand
#print axioms MA.Road58.Road.pairedSales
#print axioms MA.Road58.Road.throughNotAlong
#print axioms MA.Road58.Road.cabBoundary
#print axioms MA.Road58.Road.noiseShift
#print axioms MA.Road58.Road.distanceAdjustment
#print axioms MA.Road58.Road.sixteenthSeat
#print axioms MA.Road58.Road.federalFloor
#print axioms MA.Road58.Road.refusalExclusive
#print axioms MA.Road58.Road.mixedEvents
#print axioms MA.Road58.Road.noticesAcrossBorder
#print axioms MA.Road58.Road.tenYearHistories
#print axioms MA.Road58.Road.dualLicenses
#print axioms MA.Road58.Road.priorSurrender
#print axioms MA.Road58.Road.residenceOverlap
#print axioms MA.Road58.Road.instructorPosition
#print axioms MA.Road58.Road.privateExam
#print axioms MA.Road58.Road.recordSpan
#print axioms MA.Road58.Road.orderTransition
#print axioms MA.Road58.Road.interstateRemedy
#print axioms MA.Road58.Road.federalConsistency
#print axioms MA.Road58.Road.partialGround
#print axioms MA.Road58.Road.preHearing
#print axioms MA.Road58.Road.appealDelta
#print axioms MA.Road58.Road.mixedJudgment
#print axioms MA.Road58.Road.shortCluster
#print axioms MA.Road58.Road.hardshipThreshold
#print axioms MA.Road58.Road.litterHearing
#print axioms MA.Road58.Road.specialUnlicensed
#print axioms MA.Road58.Road.tamperScope
#print axioms MA.Road58.Road.parkingRecords
#print axioms MA.Road58.Road.twoStageParking
#print axioms MA.Road58.Road.tollUnresolved
#print axioms MA.Road58.Road.equalDisposal
#print axioms MA.Road58.Road.partOrWhole
#print axioms MA.Road58.Road.cargoSides
#print axioms MA.Road58.Road.perVehicle
#print axioms MA.Road58.Road.returnedVehicle
#print axioms MA.Road58.Road.certificationPair
#print axioms MA.Road58.Road.officeInterval
#print axioms MA.Road58.Road.refusalStop
#print axioms MA.Road58.Road.noticeRecipient
#print axioms MA.Road58.Road.reportTheft
#print axioms MA.Road58.Road.signatureAuthority
#print axioms MA.Road58.Road.oldOffense
#print axioms MA.Road58.Road.distinctPriorCounts
#print axioms MA.Road58.Road.distinctOperators
#print axioms MA.Road58.Road.interlockActors
#print axioms MA.Road58.Road.impairmentDelta
#print axioms MA.Road58.Road.childAndLifetime
#print axioms MA.Road58.Road.openContainer
#print axioms MA.Road58.Road.youthResidual
#print axioms MA.Road58.Road.serviceInquiry
#print axioms MA.Road58.Road.trainingNotCertification
#print axioms MA.Road58.Road.youthCutoff
#print axioms MA.Road58.Road.ageEncoding
#print axioms MA.Road58.Road.assessDespiteMeans
#print axioms MA.Road58.Road.redundantGross
#print axioms MA.Road58.Road.smallestAxleWitness
#print axioms MA.Road58.Road.interstateWeight
#print axioms MA.Road58.Road.workSites
#print axioms MA.Road58.Road.plowLimits
#print axioms MA.Road58.Road.permitFractions
#print axioms MA.Road58.Road.accessAfterNinety
#print axioms MA.Road58.Road.terminalAndBan
#print axioms MA.Road58.Road.insuranceEvidence
#print axioms MA.Road58.Road.temporaryPlates
#print axioms MA.Road58.Road.twoCarLimits
#print axioms MA.Road58.Road.minorRepresentative
#print axioms MA.Road58.Road.plateEvidence
#print axioms MA.Road58.Road.plateAccounts
#print axioms MA.Road58.Road.biennialLow
#print axioms MA.Road58.Road.customBelts
#print axioms MA.Road58.Road.registrationResidence
#print axioms MA.Road58.Road.militaryTravel
#print axioms MA.Road58.Road.militaryAuthority
#print axioms MA.Road58.Road.antiqueDisplay
#print axioms MA.Road58.Road.possessionClock
#print axioms MA.Road58.Road.glassAge
#print axioms MA.Road58.Road.trainingAndEquipment
#print axioms MA.Road58.Road.inspection
#print axioms MA.Road58.Road.reportOnExit
#print axioms MA.Road58.Road.ruleAuthority
#print axioms MA.Road58.Road.serviceShop
#print axioms MA.Road58.Road.rentalEntries
#print axioms MA.Road58.Road.rentalFork
#print axioms MA.Road58.Road.rentalFees
#print axioms MA.Road58.Road.streams
#print axioms MA.Road58.Road.hoursSaved
#print axioms MA.Road58.Road.licensedPlaces
#print axioms MA.Road58.Road.securityStep
#print axioms MA.Road58.Road.preserve
#print axioms MA.Road58.Road.certificateLag
#print axioms MA.Road58.Road.assignedPIP
#print axioms MA.Road58.Road.twoClocks
#print axioms MA.Road58.Road.nonowner
#print axioms MA.Road58.Road.crashNotice
#print axioms MA.Road58.Road.servicePaths
#print axioms MA.Road58.Road.serviceFiling
#print axioms MA.Road58.Road.injurySecurity
#print axioms MA.Road58.Road.suretyLookup
#print axioms MA.Road58.Road.severability
#print axioms MA.Road58.Road.totalFishers
#print axioms MA.Road58.Road.repeatedNotice
#print axioms MA.Road58.Road.profiling
#print axioms MA.Road58.Road.publicDays
#print axioms MA.Road58.Road.singleBrake
#print axioms MA.Road58.Road.brakeSet
#print axioms MA.Road58.Road.agencyAlarm
#print axioms MA.Road58.Road.seatException
#print axioms MA.Road58.Road.equipmentCeilings
#print axioms MA.Road58.Road.tireTimeline
#print axioms MA.Road58.Road.repairXor
#print axioms MA.Road58.Road.modification
#print axioms MA.Road58.Road.sellerLogo
#print axioms MA.Road58.Road.reinspection
#print axioms MA.Road58.Road.distinctApproval
#print axioms MA.Road58.Road.inspectorRegulations
#print axioms MA.Road58.Road.certificationSystem
#print axioms MA.Road58.Road.approachCone
#print axioms MA.Road58.Road.permitHearing
#print axioms MA.Road58.Road.floorAlone
#print axioms MA.Road58.Road.airportSite
#print axioms MA.Road58.Road.distinctAssistance
#print axioms MA.Road58.Road.grantStep
#print axioms MA.Road58.Road.fundingRoutes
#print axioms MA.Road58.Road.approachSequence
#print axioms MA.Road58.Road.grandfather
#print axioms MA.Road58.Road.trim
#print axioms MA.Road58.Road.takingLimit
#print axioms MA.Road58.Road.approachAppeal
#print axioms MA.Road58.Road.investigationDuty
#print axioms MA.Road58.Road.airRecords
#print axioms MA.Road58.Road.custodyBands
#print axioms MA.Road58.Road.instruction
#print axioms MA.Road58.Road.airTimeline
#print axioms MA.Road58.Road.boarding
#print axioms MA.Road58.Road.passengerSeats
#print axioms MA.Road58.Road.selfInsured
#print axioms MA.Road58.Road.airRelease
#print axioms MA.Road58.Road.reciprocalSuspension
#print axioms MA.Road58.Road.saleAndAccess
#print axioms MA.Road58.Road.certificateDefault
#print axioms MA.Road58.Road.airProcess
#print axioms MA.Road58.Road.savings
#print axioms MA.Road58.Road.countyAirport
#print axioms MA.Road58.Road.concession
#print axioms MA.Road58.Road.airportOutside
#print axioms MA.Road58.Road.jointProcurement
#print axioms MA.Road58.Road.airportUnanimity
#print axioms MA.Road58.Road.cameraCoverage
#print axioms MA.Road58.Road.dividedNotices
#print axioms MA.Road58.Road.sensitivePhoto
#print axioms MA.Road58.Road.zeroNet
#print axioms MA.Road58.Road.inclusivePractice
#print axioms MA.Road58.Road.cycleShare
#print axioms MA.Road58.Road.cycleVoice
#print axioms MA.Road58.Road.gatewayAgreement
#print axioms MA.Road58.Road.safetyMeeting
#print axioms MA.Road58.Road.noticeDefense
#print axioms MA.Road58.Road.campusStops
#print axioms MA.Road58.Road.auditTrail
#print axioms MA.Road58.Road.interstateElectronic
#print axioms MA.Road58.Road.trailerBoundary
#print axioms MA.Road58.Road.optionalTitle
#print axioms MA.Road58.Road.originPaper
#print axioms MA.Road58.Road.firstSearch
#print axioms MA.Road58.Road.priorLien
#print axioms MA.Road58.Road.firstLien
#print axioms MA.Road58.Road.abandoned
#print axioms MA.Road58.Road.agingCar
#print axioms MA.Road58.Road.transferDigital
#print axioms MA.Road58.Road.survivor
#print axioms MA.Road58.Road.resale
#print axioms MA.Road58.Road.junkPath
#print axioms MA.Road58.Road.reconstructed
#print axioms MA.Road58.Road.securityRoute
#print axioms MA.Road58.Road.assignmentLag
#print axioms MA.Road58.Road.dischargeLine
#print axioms MA.Road58.Road.titleReview
#print axioms MA.Road58.Road.transition
#print axioms MA.Road58.Road.titleEscalation
#print axioms MA.Road58.Road.boatCategories
#print axioms MA.Road58.Road.nightLaunch
#print axioms MA.Road58.Road.instructorDuty
#print axioms MA.Road58.Road.jetLimits
#print axioms MA.Road58.Road.flagBand
#print axioms MA.Road58.Road.officerDemand
#print axioms MA.Road58.Road.incidentFork
#print axioms MA.Road58.Road.restrictedRecords
#print axioms MA.Road58.Road.waterAuthority
#print axioms MA.Road58.Road.substitute
#print axioms MA.Road58.Road.marineFine
#print axioms MA.Road58.Road.marineDefault
#print axioms MA.Road58.Road.raceWindow
#print axioms MA.Road58.Road.teenageATV
#print axioms MA.Road58.Road.vintageTransfer
#print axioms MA.Road58.Road.machineNoise
#print axioms MA.Road58.Road.offRoadEntry
#print axioms MA.Road58.Road.jointDamage
#print axioms MA.Road58.Road.recreationAlcohol
#print axioms MA.Road58.Road.recCollision
#print axioms MA.Road58.Road.secondVehicle
#print axioms MA.Road58.Road.assessedShares
#print axioms MA.Road58.Road.strikeExtends
#print axioms MA.Road58.Road.vintageDesign
#print axioms MA.Road58.Road.transitionLimits
#print axioms MA.Road58.Road.trainedOfficer
#print axioms MA.Road58.Road.equipmentIntent
#print axioms MA.Road58.Road.committeeExpense
#print axioms MA.Road58.Road.marineWarning
#print axioms MA.Road58.Road.recConsequences
#print axioms MA.Road58.Road.varianceForum
#print axioms MA.Road58.Road.chargedRecords

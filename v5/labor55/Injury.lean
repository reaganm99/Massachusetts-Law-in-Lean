import Std
namespace MA.Labor55.Injury
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section11W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section15%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150E/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section25W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section52G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section55A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section60A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section60B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section60C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section60D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section65O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section69B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section73A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section74A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section75A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section75B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section7F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section7G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section6
-- https://www.mass.gov/regulations/454-CMR-2200-deleading-and-lead-safe-renovation-regulations
-- https://www.mass.gov/regulations/454-CMR-2800-the-removal-containment-maintenance-or-encapsulation-of-asbestos
-- https://www.mass.gov/regulations/456-CMR-1100-definitions
-- https://www.mass.gov/regulations/456-CMR-1200-general-provisions
-- https://www.mass.gov/regulations/456-CMR-1300-conduct-of-hearings
-- https://www.mass.gov/regulations/456-CMR-1400-questions-of-representation
-- https://www.mass.gov/regulations/456-CMR-1500-investigations
-- https://www.mass.gov/regulations/456-CMR-1600-various-provisions-of-mgl-c-150e
-- https://www.mass.gov/regulations/456-CMR-1700-agency-service-fee
-- https://www.mass.gov/regulations/456-CMR-1800-designation-of-department-agents
-- https://www.mass.gov/regulations/456-CMR-200-administration-of-the-labor-relations-law
-- https://www.mass.gov/regulations/456-CMR-2100-rules-for-interest-mediation-fact-finding-and-interest-arbitration-in-disputes-involving-public-employers-and-public-employees-private-sector-interest-mediation
-- https://www.mass.gov/regulations/456-CMR-2200-grievance-mediation-in-the-public-and-private-sectors
-- https://www.mass.gov/regulations/456-CMR-2300-conduct-of-grievance-arbitration-proceedings
-- https://www.mass.gov/regulations/456-CMR-2400-administration-of-the-transportation-network-driver-labor-relations-law-mgl-c-150f


/- Employment protection. A failure of this particular statutory route
   does not entail permission under another statute. -/
abbrev preference (compLoss sameEmployer suitable incumbent cba civilService : Bool) :=
  compLoss ∧ sameEmployer ∧ suitable ∧ ¬incumbent ∧ ¬cba ∧ ¬civilService
abbrev protectedReason (exercised testified helped : Bool) :=
  exercised ∨ testified ∨ helped
abbrev retaliation (adverse becauseProtected knowingFraud conflictingCBA : Bool) :=
  adverse ∧ becauseProtected ∧ ¬knowingFraud ∧ ¬conflictingCBA
abbrev qualified (workInjury performs accommodated : Bool) :=
  workInjury ∧ (performs ∨ accommodated)

--@ 35809 35810 | 原雇主有合适空缺时，因索赔拒录的反报复路径与法定优先录用的差异恰在在岗对手或公务员规则冲突且无集体协议冲突 | §75A与§75B(2)(3)，两者均与同一协议有或无直接冲突，按条文明列优先项，固定因可赔伤丢职、无明知参与欺诈，不推断实际聘用
theorem preferenceGap (current agreement chapter31 : Bool) :
    (retaliation true true false agreement ∧
      ¬preference true true true current agreement chapter31) ↔
      ¬agreement ∧ (current ∨ chapter31) := by
  cases current <;> cases agreement <;> cases chapter31 <;> decide

--@ 35810 | 经合理便利能履行核心职责即进入第151B章资格路径；仅因协助调查受不利待遇也有独立保护，明知参与欺诈例外限后一路 | 在职且工伤，协助是原因，协议无冲突，未证明歧视责任或其余资格
theorem protectedWitness :
    qualified true false true ∧ ¬qualified true false false ∧
    protectedReason false false true ∧ retaliation true true false false ∧
    ¬retaliation true true true false := by decide

/- Separate the insurer, insured employer, and possibly negligent third party. -/
abbrev releaseInsurer (filed paid proceedings : Bool) := filed ∨ paid ∨ proceedings
abbrev releaseInsured (paid settlement : Bool) := paid ∨ settlement

--@ 35669 | 同一伤害下仅保险人取得本条普通法请求免除，恰在未收补偿未订和解而已申请或参加指定程序 | §23仅比较本条两句，不认为§24已保留诉权，不及第三人
theorem releaseGap (claim paid hearing settlement : Bool) :
    (releaseInsurer claim paid hearing ∧ ¬releaseInsured paid settlement) ↔
      ¬paid ∧ ¬settlement ∧ (claim ∨ hearing) := by
  cases claim <;> cases paid <;> cases hearing <;> cases settlement <;> decide

abbrev preserved (hiredBefore notified atHire : Bool) (days : Nat) :=
  notified ∧ (if hiredBefore then days ≤ 30 else atHire)
abbrev unreserved (preserve withdraw : Bool) (elapsed : Nat) :=
  ¬preserve ∨ (withdraw ∧ 5 ≤ elapsed)
abbrev covered (unreservedMA outOfState preservedThere course street : Bool) :=
  unreservedMA ∧ (¬outOfState ∨ ¬preservedThere) ∧ (course ∨ street)

--@ 35670 35695 | 先受雇后投保者第三十日书面保留仍有效；撤回交付五日后本州障碍才消失，外州发生事故还要独立检查当地保留 | 通知方式合格，普通工作中事故，外州仍有效保留为输入，未判断其他资格
theorem reservationTiming :
    preserved true true false 30 ∧ ¬preserved true true false 31 ∧
    ¬unreserved true true 4 ∧ unreserved true true 5 ∧
    covered true false true true false ∧ ¬covered true true true true false ∧
    covered true true false false true := by decide

abbrev indemnity (compliant written defense : Bool) (judgment costs : Nat) :=
  if compliant ∧ written ∧ defense then judgment + costs else 0

--@ 35671 | 符合保单义务且已书面通知并给抗辩机会时应付全额判款及核定诉费，少任一程序前提不能据此索赔 | 雇员在保险期内受伤，法院判赔，零仅指本条路径未启动
theorem judgmentCosts (damages fees : Nat) (h : 0 < fees) :
    damages < indemnity true true true damages fees ∧
    indemnity true true false damages fees = 0 ∧ indemnity true false true damages fees = 0 := by
  simp [indemnity, h]

abbrev noDeathBar (injuryCaused incapable evidence : Bool) :=
  injuryCaused ∧ incapable ∧ evidence
abbrev presumedWork (course climate extra byPeer participant : Bool) :=
  course ∧ ((climate ∧ ¬extra) ∨ (byPeer ∧ ¬participant))

--@ 35695 35696 | 在职时未参与同事肢体活动而受伤可获起因推定，但死亡请求另需优势证据证明损伤导致心智失常及不负行为责任 | 同一既定伤害的两阶段，限§26A所列自致死亡，未肯定家属资格或推定医学因果
theorem distinctPresumptions :
    presumedWork true false false true false ∧ ¬presumedWork true false false true true ∧
    ¬noDeathBar true true false ∧ noDeathBar true true true := by decide

abbrev commonDuty (employers : Nat) (compensable shared : Bool) :=
  2 ≤ employers ∧ compensable ∧ shared
abbrev wageFraction (total first other firstPaid : Nat) :=
  firstPaid * (first + other) = total * first

--@ 35697 | 两受保雇主共同任务时内部份额按并发工资三比二分担，错误均摊与该比例不相容 | 对外连带不变，工资600和400，总额500仅示例，不处理取整
theorem concurrentShares :
    commonDuty 2 true true ∧ ¬commonDuty 2 true false ∧
    wageFraction 500 600 400 300 ∧ wageFraction 500 400 600 200 ∧
    ¬wageFraction 500 600 400 250 := by decide

abbrev tortClock (insured selfInsured : Bool) (elapsedMonths : Nat) :=
  ¬insured ∧ ¬selfInsured ∧ elapsedMonths ≤ 240
abbrev noFaultDefenseBar (insured selfInsured election : Bool) :=
  ¬insured ∧ ¬selfInsured ∧ ¬election
abbrev displaced (insured selfInsured eligiblePublic : Bool) :=
  insured ∨ selfInsured ∨ eligiblePublic

--@ 35792 35793 35794 | 未投保但有法定选择权时二十年诉期仍可适用而无过错抗辩排除被截断；自保者不适用本组§66且指定其他章节排除 | 雇员人身伤害就业中且因工作，首次知因果起按整月周年计；§68只指所列法律
theorem employerElection :
    tortClock false false 240 ∧ ¬tortClock false false 241 ∧
    ¬noFaultDefenseBar false false true ∧ noFaultDefenseBar false false false ∧
    ¬tortClock false true 1 ∧ displaced false true false ∧ displaced false false true := by decide

/- Claim intake and the scope of procedural powers. -/
abbrev filedRule (filed impossible sameProceeding : Bool) :=
  filed ∧ ¬(impossible ∧ sameProceeding)
abbrev contradictionNotice (sent decision : Nat) (explicit written : Bool) :=
  sent ≤ decision ∧ explicit ∧ written

--@ 35745 | 已备案规则使成文法无法适用时只在本程序排除，书面通知最迟决定当日，不能据此撤销规则 | §5明确冲突已认定，不以解释疑问代替无法适用，不推断其他案卷是否另有排除
theorem localConflict (day : Nat) :
    ¬filedRule true true true ∧ filedRule true true false ∧
    ¬filedRule false false false ∧ contradictionNotice day day true true ∧
    ¬contradictionNotice (day+1) day true true := by
  simp [filedRule, contradictionNotice]

abbrev intake (attached required : Nat) := attached = required
abbrev productionRequest (filed namedRecipient : Bool) := filed ∧ namedRecipient
abbrev inspectSite (causeInquiry businessUse : Bool) := causeInquiry ∧ businessUse

--@ 35663 35745 35819 | 部门调查进入营业中场所不以前置立案为要件，个人资料请求需已经提交，而资料不齐不能通过受理门槛 | 列明申领或变更、停止案件；所附均属必需且不重复，申请已提交但尚未受理作条件示例
theorem processGates :
    inspectSite true true ∧ ¬inspectSite true false ∧ ¬productionRequest false true ∧
    productionRequest true true ∧ ¬intake 2 3 ∧ intake 3 3 := by decide

abbrev presumption7A (deadAtWork unable injuryCause : Bool) :=
  deadAtWork ∨ (unable ∧ injuryCause)
abbrev statementGate (denied writtenRequest completeCopy : Bool) (elapsed : Nat) :=
  denied ∧ writtenRequest ∧ ¬(completeCopy ∧ elapsed ≤ 10)
abbrev doctorEvidence (unavailable examined medicalLink : Bool) :=
  unavailable ∧ examined ∧ medicalLink

--@ 35813 35814 35666 | 存活雇员因伤不能作证可获初步推定，保险人拒赔后被书面索取的录音逐字稿逾十日未交仍受排除，医师报告另需独立认定 | §7A仅初步证据；§7B案情录音；§20B治疗医师已故、报告来自诊疗且委员可裁量，三者不相互代替
theorem evidenceRoutes :
    presumption7A false true true ∧ ¬presumption7A false true false ∧
    statementGate true true true 11 ∧ ¬statementGate true true true 10 ∧
    statementGate true true false 8 ∧ doctorEvidence true true true ∧
    ¬doctorEvidence true true false := by decide

abbrev representation (designated suspended : Bool) := designated ∧ ¬suspended
abbrev compensationAllowed (lawyer listedEmployer fullTime regularPay : Bool) :=
  lawyer ∨ (listedEmployer ∧ fullTime ∧ regularPay)
abbrev attendanceNotice (date time place allParties : Bool) := date ∧ time ∧ place ∧ allParties

--@ 35815 35646 | 受指定的非律师可代理，工会全职雇员正常工资例外不涵盖额外代理费；代理并不免除对利害关系各方的完整程序通知 | §7C未被暂停，工会支付自身雇员；§11B通知不讨论通过代理送达的方式
theorem advocateNotice :
    representation true false ∧ ¬representation true true ∧
    compensationAllowed false true true true ∧ ¬compensationAllowed false true true false ∧
    attendanceNotice true true true true ∧ ¬attendanceNotice true true true false := by decide

abbrev referArbitration (lead clearMonths : Nat) (signed terms : Bool) :=
  5 < lead ∧ 12 ≤ clearMonths ∧ signed ∧ terms
abbrev arbitrationStay (forwarded award bilateral : Bool) := forwarded ∧ ¬(award ∨ bilateral)
abbrev collectiveADR (recognized exclusive adr : Bool) := recognized ∧ exclusive ∧ adr

--@ 35642 35643 | 集体协议可约定替代争议程序，不自动满足个案仲裁时限和仲裁人回避门槛；有效转送后同伤新诉须等裁决或共同书面退出 | 普通§10B个案与§10C集体机制分开，提前天数按严格早于会前五日，仲裁人满一年未为任何一方出庭代理
theorem arbitrationPaths :
    collectiveADR true true true ∧ ¬collectiveADR true false true ∧
    referArbitration 6 12 true true ∧ ¬referArbitration 5 12 true true ∧
    ¬referArbitration 7 11 true true ∧ arbitrationStay true false false ∧
    ¬arbitrationStay true true false ∧ ¬arbitrationStay true false true := by decide

abbrev agreementApproval (prescribed lawful : Bool) := prescribed ∧ lawful
abbrev ordinaryVacatur (arbitration : Bool) (law equity : Bool) :=
  ¬arbitration ∧ (law ∨ equity)
abbrev discontinuanceWithdrawal (written department employee : Bool) :=
  written ∧ department ∧ employee

--@ 35660 35642 | 法定表格且合法的协议进入批准义务，停止投诉撤回还须双方送达；仲裁裁决不能只依普通协议衡平路径撤改 | 排除§7不同支付方式，§10B(4)另循第251章，普通撤改只判起诉依据
theorem agreementRemedies :
    agreementApproval true true ∧ ¬agreementApproval true false ∧
    ordinaryVacatur false false true ∧ ¬ordinaryVacatur true false true ∧
    discontinuanceWithdrawal true true true ∧ ¬discontinuanceWithdrawal true true false := by decide

abbrev costRoute (claimant successfulAppeal enforcement : Bool) :=
  (claimant ∧ successfulAppeal) ∨ enforcement
abbrev testifiedFees (employeeDocs insurerDocs : Nat) (wins : Bool) :=
  if wins ∧ 1 < insurerDocs then min employeeDocs insurerDocs else 0

--@ 35650 35824 | 胜诉雇员的对等医师费即使保险人出庭医师继续增多也以己方人数为限，执行令合理费用路径不要求申请人先胜上诉 | §9A末句限定各方实际合格证言，费用合理，首句途径另论；§12A执行申请人系利害关系人
theorem physicianCap (e i : Nat) (h : 2 ≤ i) (h' : e ≤ i) :
    testifiedFees e i true = e ∧ costRoute false false true ∧ ¬costRoute false true false := by
  have hi : 1 < i := h
  simp [testifiedFees, hi, Nat.min_eq_left h', costRoute]

abbrev feeWindow (byDay : Nat) (authorized : Bool) :=
  (if authorized then 35 else 21) < byDay
abbrev initialFeeBase (missed excused : Bool) := if missed ∧ ¬excused then 350 else 700

--@ 35652 | 初次责任争议在会议前同意付款时，合法延至三十五日改变不付费窗口恰在第22至35日；缺席有不可控事由不减半 | 收件起算，此前未付，延期经协商判断并书面入卷。700与350为条文基准，十月指数调整与必要费用另算
theorem initialFeeGap (d : Nat) :
    ((feeWindow d false ∧ ¬feeWindow d true) ↔ 22 ≤ d ∧ d ≤ 35) ∧
    initialFeeBase true true = 2 * initialFeeBase true false := by
  simp [feeWindow, initialFeeBase]
  omega

abbrev insurerSanction (groundless : Bool) (cost extra : Nat) :=
  if groundless then cost + 2 * extra else 0
abbrev annualDelivery (advisory insurance split : Bool) := advisory ∧ insurance ∧ split

--@ 35653 35818 35652 | 无合理依据抗辩且后令追给时双倍补偿罚额加全案费用，禁止计入费率的标识与年度双向报送均不可缺 | §14(1)排除第3款，罚额不含应付本金；§7F账册只指所列项目含§13A，不称§14罚款必列§7F
theorem sanctionAndRecord :
    insurerSanction true 75 100 = 275 ∧ insurerSanction true 75 0 = 75 ∧
    annualDelivery true true true ∧ ¬annualDelivery true false true ∧
    ¬annualDelivery true true false := by decide

abbrev thirdAction (paid : Bool) (months : Nat) := paid ∧ 7 ≤ months
abbrev grossExcess (gross benefit : Nat) := gross - benefit
abbrev interimPay (carriers : Nat) (agree : Bool) := 2 ≤ carriers ∧ agree
abbrev priorityHearing (carriers : Nat) (agree : Bool) := 2 ≤ carriers ∧ ¬agree

--@ 35655 | 保险人已依法给付仍要等七个月才可追第三人；回收总额按先补给付再给毛超额恒守恒 | 赔偿已按指定条款支付，毛额仅为§15定义，未扣律师费、利息和费用，不裁可归属项目
theorem thirdPartyBalance (gross paid : Nat) :
    min gross paid + grossExcess gross paid = gross ∧
    ¬thirdAction true 6 ∧ thirdAction true 7 ∧ ¬thirdAction false 8 := by
  constructor
  · unfold grossExcess
    omega
  · decide

--@ 35656 | 争议仅在由谁负担时先付，与连可赔性都不能共识时优先听证互斥且完备 | 已申报，至少两家潜在责任保险人，给付人另由约定或委员选定
theorem carrierDispute (k : Nat) (many : 2 ≤ k) (agreed : Bool) :
    (interimPay k agreed ↔ ¬priorityHearing k agreed) := by
  cases agreed <;> simp [interimPay, priorityHearing, many]

abbrev rehear (deathAge endAge : Nat) (priorBad cause permission : Bool) :=
  deathAge ≤ 3 ∧ endAge ≤ 12 ∧ (¬priorBad ∨ (cause ∧ permission))

--@ 35657 | 终止给付后第十个月死亡时，家属尚有两个月同时满足死亡三月与终止一年；被认滥诉的再申请另有门槛 | 原已给付或记录有权，因失能消失而停，日期为无月末歧义的同日整月
theorem deathRehearing (delay : Nat) :
    (rehear delay (10+delay) false false false ↔ delay ≤ 2) ∧
    ¬rehear 2 12 true true false ∧ rehear 2 12 true true true := by
  simp [rehear]
  omega

abbrev statutoryContract (ancillary premises highway : Bool) :=
  ¬ancillary ∧ (premises ∨ highway)
abbrev recoverFromSub (paid prior : Nat) := paid - prior
abbrev leasing (main retains longTerm temporary : Bool) :=
  main ∧ retains ∧ longTerm ∧ ¬temporary

--@ 35659 | 合同必需使用公路使场所要件成立但不能克服纯附随排除，分包追偿还须扣除先回收额 | 自雇员执行本可赔、承保发包人、分包未投保，费用及待遇已支付，无特殊雇佣
theorem highwayWork (benefits prior : Nat) (h : prior ≤ benefits) :
    statutoryContract false false true ∧ ¬statutoryContract true false true ∧
    recoverFromSub benefits prior + prior = benefits := by
  simp [statutoryContract, recoverFromSub, Nat.sub_add_cancel h]

--@ 35654 | 即使保留重要人事管理权，季节性临时补岗也不符合长期租员企业定义 | §14A主业及合同已核，保险专员可另定持单规则，不自动确认投保人
theorem seasonalHelp :
    leasing true true true false ∧ ¬leasing true true true true ∧
    ¬leasing true true false false ∧ ¬leasing true false true false := by decide

abbrev initialNotice (policySecured underHire aboutHire : Bool) :=
  (policySecured ∧ underHire) ∨ aboutHire
abbrev expirationNotice (ceasing renewal : Bool) := ceasing ∧ ¬renewal

--@ 35667 35668 | 在册员工投保时与新员工订约前分别须通知，续保免去到期通知但不免新雇通知 | 合格书面、印刷或获准方式，届满日为终止通知最迟日，另须备案副本
theorem renewalNotices :
    initialNotice true true false ∧ initialNotice false false true ∧
    ¬expirationNotice false true ∧ expirationNotice true false := by decide

/- Insured employers, stop-work orders and the two uses of the first day. -/
abbrev compliant25A (policy approvedGroup annualLicense : Bool) :=
  policy ∨ approvedGroup ∨ annualLicense
abbrev stopRequired (listedPublic mustCover secured : Bool) :=
  ¬listedPublic ∧ mustCover ∧ ¬secured
abbrev delegatedClaims (selfInsurer retained : Bool) := selfInsurer ∧ retained

--@ 35672 35673 35674 35675 | 年度自保证照、保险和合法团体成员资格是替代路径，单聘理赔管理人不能代替；所列公共单位不走§25A停工链 | §25C主管已查明有义务而未覆盖，排除其他豁免；§25B仅本条除外，不否定公共雇主其他责任
theorem coveragePaths :
    compliant25A false false true ∧ compliant25A false true false ∧
    delegatedClaims true true ∧ ¬compliant25A false false false ∧
    stopRequired false true true = False ∧ stopRequired false true false ∧
    ¬stopRequired true true false := by
  simp [compliant25A, delegatedClaims, stopRequired]

abbrev paused (appealDay : Nat) (pending : Bool) := appealDay ≤ 10 ∧ pending
abbrev stopFine (elapsed : Nat) (adverseHearing : Bool) :=
  (if adverseHearing then 250 else 100) * (elapsed+1)
abbrev escrowRelief (hearingDay : Nat) (serious cannotPay : Bool) :=
  hearingDay ≤ 20 ∧ (serious ∨ cannotPay)

--@ 35674 | 持续不合规至补证和付款同日时，听证不利与直接补正的日罚差恰为首尾全计天数乘一百五十 | §25C(1)(2)无中断且未获撤销，不以暂缓停工扣减不合规日，不计其他罚款
theorem stopFineGap (elapsed : Nat) :
    stopFine elapsed true = stopFine elapsed false + 150*(elapsed+1) := by
  simp [stopFine]
  omega

--@ 35674 | 行政申诉第十日仍可暂缓，司法复核托管替代须另看二十日内初审和重大问题或无力支付，四千罚额对应五千保证 | 两个不同起算事件，法院可准延、免或令担保，非自动替换
theorem twoStopClocks :
    paused 10 true ∧ ¬paused 11 true ∧ ¬paused 10 false ∧
    escrowRelief 20 false true ∧ escrowRelief 20 true false ∧
    ¬escrowRelief 21 true true ∧ (4000 : Nat)*125 = 5000*100 := by decide

abbrev groupAuthority (issued ended revoked : Bool) := issued ∧ ¬ended ∧ ¬revoked
abbrev surrenderOK (allInsured filed written : Bool) := allInsured ∧ filed ∧ written
abbrev revokeGate (notice hearing insolvent unpaid material : Bool) :=
  notice ∧ hearing ∧ (insolvent ∨ unpaid ∨ material)

--@ 35677 35679 35692 | 团体获证后出现未缴监管费只是可撤销事由，未实际撤销前证照继续；主动终止另需已发生责任全覆盖及备案书批 | §25H含已知请求及费用，§25U仅所选事由，听证指有机会
theorem certificateLife :
    ¬groupAuthority false false false ∧ revokeGate true true false true false ∧
    groupAuthority true false false ∧ ¬groupAuthority true false true ∧
    ¬surrenderOK true true false ∧ surrenderOK true true true := by decide

abbrev privateCapital (premium wealth security : Nat) :=
  250000 ≤ premium ∧ 1000000 ≤ wealth ∧ 100000 ≤ security
abbrev statementException (members years1999 : Nat) (maintained : Bool) :=
  1000 < members ∧ 5 ≤ years1999 ∧ maintained

--@ 35678 | 首年私雇主团体总毛保费、净值与担保各有下限；旧团体成员恰一千不免报表，逾千仍须持续达净值 | §25G(1)(c)(k)(2)，历史存续年数截至1999年末，豁免仅(c)项，无更高主管要求
theorem privateScreen :
    privateCapital 250000 1000000 100000 ∧ ¬privateCapital 250000 1000000 99999 ∧
    ¬statementException 1000 5 true ∧ statementException 1001 5 true ∧
    ¬statementException 1100 5 false := by decide

abbrev initialAgreement (annual deposit : Nat) (byCoverage : Bool) :=
  annual ≤ 4*deposit ∧ byCoverage
abbrev statutoryPlan (publicGroup : Bool) (ageYears : Nat) (accepted : Bool) :=
  ¬publicGroup ∧ ¬(5 ≤ ageYears ∧ accepted)
abbrev installmentPlan (annual deposit balanceMonth : Nat) (beforeStart : Bool) :=
  annual ≤ 4*deposit ∧ beforeStart ∧ balanceMonth ≤ 8

--@ 35678 35688 | 同日开始承保及基金年度，恰于当日交四分之一可满足入组约定的时间和比例，却晚于普通缴费计划；满五年获认可计划另有例外 | 私营普通新团体，估算年净保费恰等年保费，按月分期；公共雇主另须可接受计划
theorem premiumClocks (v : Nat) (h : v > 0) :
    initialAgreement (4*v) v true ∧ ¬installmentPlan (4*v) v 8 false ∧
    installmentPlan (4*v) v 8 true ∧ ¬installmentPlan (4*v) (v-1) 8 true ∧
    statutoryPlan false 4 true ∧ ¬statutoryPlan false 5 true ∧ ¬statutoryPlan true 1 true := by
  simp [initialAgreement, installmentPlan, statutoryPlan]
  omega

abbrev privateTrustees (members insiders : Nat) (administrator residing : Bool) :=
  3 ≤ members ∧ 2 ≤ insiders ∧ ¬administrator ∧ residing
abbrev publicThree (officials : Nat) (residing : Bool) := officials = 3 ∧ residing
abbrev mergeGate (publicOrigin publicOther related assumes : Bool) :=
  (publicOrigin = publicOther) ∧ related ∧ assumes

--@ 35681 35679 | 三人私团体董事会两名内部人仍不得让管理人兼任，三人公共团体合格公职管理人可兼任；同业全额承债也不容公私混并 | 选举任期和居住或公司高管条件已核，合并另需主管批准，请求时须听证
theorem groupForms :
    privateTrustees 3 2 false true ∧ ¬privateTrustees 3 2 true true ∧
    publicThree 3 true ∧ ¬publicThree 2 true ∧ ¬mergeGate true false true true ∧
    mergeGate true true true true := by decide

abbrev annualAccounts (known ibnr : Nat) := known + ibnr
abbrev examinedTimely (months : Nat) := months ≤ 36
abbrev auditTimely (fiscalMonth : Nat) := fiscalMonth ≤ 6

--@ 35680 35685 35688 | 年报未报已发生赔案准备金会漏计同额负债，六个月审计财报与至多三年一次检查不能相互代替 | §25Q(2)含公共团体，金额含相关费用，其他负债不变；两期限各按自己的起点
theorem reserveOmission (known unseen : Nat) :
    annualAccounts known unseen - annualAccounts known 0 = unseen ∧
    auditTimely 6 ∧ ¬auditTimely 7 ∧ examinedTimely 36 ∧ ¬examinedTimely 37 := by
  simp [annualAccounts, auditTimely, examinedTimely]

abbrev joins (approved day : Nat) (application publicEmployer indemnified : Bool) :=
  approved ≤ day ∧ application ∧ (publicEmployer ∨ indemnified)
abbrev refundMember (surplus wholeYear : Bool) (months : Nat) :=
  surplus ∧ wholeYear ∧ 6 ≤ months
abbrev continuesAfter (daysAfterNotice : Nat) (agencyReplacement : Bool) :=
  daysAfterNotice ≤ 30 ∧ ¬agencyReplacement

--@ 35682 35687 | 会员批准前不能倒签，满基金年后退出不消灭既往年度退款资格，替保通知可提前结束三十日续保 | 退款已宣告且该年有盈余，等待六个月，主管机关已获会员终止通知；不免原成员期内责任
theorem formerMember :
    ¬joins 5 4 true false true ∧ joins 5 5 true true false ∧
    refundMember true true 6 ∧ ¬refundMember true false 6 ∧
    continuesAfter 30 false ∧ ¬continuesAfter 10 true := by decide

abbrev solicitOK (insider licensed misstates omits : Bool) :=
  (insider ∨ licensed) ∧ ¬(misstates ∨ omits)

--@ 35683 35684 | 团体领取薪金的雇员可适用招募执照例外，但不能免除重大遗漏禁令 | §25L列举人员，限招募会员，其他要求不论
theorem solicitation (licensed : Bool) :
    solicitOK true licensed false false ∧ ¬solicitOK true licensed false true := by
  simp [solicitOK]

abbrev ownRates (experienceYears : Nat) (approval : Bool) :=
  2 ≤ experienceYears ∧ approval
abbrev manualPremium (base debit credit discount : Nat) (approved : Bool) :=
  base + debit - credit - if approved then discount else 0

--@ 35686 | 普通团体未满两年不足以自定费率，手册保费按经验调增减后只有获批才扣预折 | 非公共安全团体特别路径，金额代表已依分类及手册计算结果
theorem premiumApproval :
    ¬ownRates 1 true ∧ ownRates 2 true ∧
    manualPremium 1000 0 100 75 true = 825 ∧ manualPremium 1000 0 100 75 false = 900 := by decide

abbrev statutoryDeficit (liabilities reserves assets : Nat) := liabilities + reserves - assets
abbrev orderRequired (age : Nat) (assessed madeUp : Bool) := 30 < age ∧ ¬assessed ∧ ¬madeUp
abbrev deemedInsolvent (noAssessment afterOrder unpaid afterAssessment : Bool) :=
  (noAssessment ∧ afterOrder) ∨ (unpaid ∧ afterAssessment)

--@ 35688 35689 35692 | 资产刚抵普通义务但未备足准备金仍有不足，初次三十日触发命令与命令后未摊派或摊后未补足导致视同无力偿付分阶段 | 无另延，后两期分别已逾三十、六十日为输入，撤证仍需程序与裁量
theorem shortfallStages :
    statutoryDeficit 500 120 500 = 120 ∧ orderRequired 31 false false ∧
    ¬orderRequired 30 false false ∧ ¬deemedInsolvent true false true false ∧
    deemedInsolvent true true false false ∧ deemedInsolvent false false true true ∧
    ¬revokeGate false false true false false := by decide

abbrev basicCap (acts : Nat) := min (1000 * acts) 10000
abbrev orderCap (acts : Nat) := min (10000 * acts) 100000

--@ 35690 35691 | 一般违反与违反停止命令两种最高罚额同在十次封顶，后者对等次数总上限恒为前者十倍 | 违法事实已认定，分别已通知并给听证机会，非自动征收或两罚叠加
theorem orderPenalty (n : Nat) :
    orderCap n = 10 * basicCap n ∧ (basicCap n = 10000 ↔ 10 ≤ n) := by
  unfold basicCap orderCap
  omega

/- Cross-chapter governance. A certified §25E group is not an insurer in
   general, but the two named chapters expressly include such entities. -/
inductive InsuranceChapter where
  | general | risk | governance
  deriving DecidableEq
abbrev specificRegime (group certified : Bool) (chapter : InsuranceChapter) :=
  group ∧ certified ∧ (chapter = .risk ∨ chapter = .governance)
abbrev riskManagement (own groupHas coversUnit : Bool) :=
  own ∨ (groupHas ∧ coversUnit)
abbrev riskAssessment (annualDone changed reassessed : Bool) :=
  annualDone ∧ (¬changed ∨ reassessed)

--@ 35676 35693 39738 39739 39740 | 获准工伤自保团体仍受风险治理专章约束；集团框架须覆盖本单位，年度评估后重大变化仍须重评 | §25E一般排除限未另规定保险法，§25V及176V明列纳入，已排除§5豁免、过渡与特别命令
theorem riskOverride :
    specificRegime true true .risk ∧ ¬specificRegime true true .general ∧
    riskManagement false true true ∧ ¬riskManagement false true false ∧
    riskAssessment true false false ∧ ¬riskAssessment true true false := by decide

abbrev smallUnitLargeGroup (unit combined : Nat) :=
  unit < 500000000 ∧ 1000000000 ≤ combined
abbrev summaryComplete (first second : Bool) := first ∧ second

--@ 39738 39742 35693 | 两保险人集团中工伤团体个体低于五亿、集团恰达十亿时，分报摘要仍须合计覆盖两家 | §176V第5(b)款，法定口径保费，主管要求摘要且过渡已过，无(d)(e)特例，第二家未在第一件报告内
theorem sharedReports :
    smallUnitLargeGroup 400000000 1000000000 ∧ ¬smallUnitLargeGroup 400000000 999999999 ∧
    ¬summaryComplete true false ∧ summaryComplete true true := by decide

abbrev keyInformation (essential comparable crossRef : Bool) :=
  essential ∨ (comparable ∧ crossRef)
abbrev requiredSupport (exam request : Bool) := exam ∨ request

--@ 35694 39747 39748 39750 39743 | 自保团体治理披露可用已送同等资料交叉指引避免重报，但不能仅称已送；风险摘要与治理资料均可因单独要求启动备查 | §§25W、176W第2(f)与4款，实质信息其余完整，ORSA适用且无豁免，两种报告互不替代
theorem governanceReference :
    specificRegime true true .governance ∧ ¬specificRegime false true .governance ∧ keyInformation false true true ∧
    ¬keyInformation false true false ∧ ¬keyInformation false false true ∧
    requiredSupport false true ∧ requiredSupport true false := by decide

abbrev regulatoryUse (official privateDiscovery : Bool) := official ∧ ¬privateDiscovery
abbrev consultant (noConflict procedures notified onlyAdvisory : Bool) :=
  noConflict ∧ procedures ∧ notified ∧ onlyAdvisory

--@ 35680 39744 39751 39752 | 自保检查底稿、风险摘要和治理披露受保护，监管用途不等于私人开示；外聘顾问另须无冲突、内控、通知并限咨询 | 三类各已在法定控制范围，治理披露外聘由主管控制，另有同等保密及书面协议要求
theorem consultantLimits :
    regulatoryUse true false ∧ ¬regulatoryUse true true ∧
    consultant true true true true ∧ ¬consultant true true false true ∧
    ¬consultant true true true false := by decide

abbrev governanceRule (notice opportunity needed : Bool) := notice ∧ opportunity ∧ needed
abbrev riskRule (notice opportunity needed chapter30A : Bool) :=
  governanceRule notice opportunity needed ∧ chapter30A

--@ 39746 39749 | 两套治理规则授权均须通知且给陈述机会，风险法另明示循第30A章 | 仅文本明示前提，未推论治理披露专章可免行政程序法或主管必须发令
theorem rulemaking (procedure : Bool) :
    (riskRule true true true procedure ↔ procedure) ∧
    ¬governanceRule false true true ∧ ¬governanceRule true false true := by
  simp [riskRule, governanceRule]

/- Health care, dependency and settlement. -/
abbrev switchAllowed (changes : Nat) (emergency insurer judge : Bool) :=
  changes < 1 ∨ emergency ∨ insurer ∨ judge
abbrev specialistSwitch (referral : Bool) (changes : Nat) := referral ∧ changes < 1

--@ 35704 | 已用一次普通更换仍可在转诊专科内更换一次，紧急情况另允许增加服务者 | 首次预约及优先机构安排已处理，限同一专科，未认定医疗必要性或给付额
theorem independentChoices :
    ¬switchAllowed 1 false false false ∧ specialistSwitch true 0 ∧
    ¬specialistSwitch true 1 ∧ switchAllowed 1 true false false := by decide

abbrev identificationRules (potentialNeed : Bool) := potentialNeed = true
abbrev referralReport (incapMonths : Nat) := 3 ≤ incapMonths
abbrev voluntaryRehab (needed employee insurer : Bool) := needed ∧ employee ∧ insurer
abbrev placementEffort (disabled eligible : Bool) := disabled ∧ eligible

--@ 35707 35708 35711 35797 | 公职雇员持续失能三个月的人事转报与早期识别不以先有双方自愿康复协议为前提，合格失能者另有协助就业路径 | §69B三个月仍失能；§30F制定识别通报规则，§30E鼓励自愿，§30I机关协作不保证工作
theorem rehabilitationStages :
    identificationRules true ∧ ¬identificationRules false ∧ ¬referralReport 2 ∧ referralReport 3 ∧ ¬voluntaryRehab true true false ∧
    voluntaryRehab true true true ∧ placementEffort true true ∧ ¬placementEffort true false := by decide

abbrev formerChild (under18 incapacitated : Bool) := under18 ∨ incapacitated
abbrev payDependents (own former each spousePay guardianPay : Nat) :=
  spousePay = (1+own)*each ∧ guardianPay = former*each
abbrev equalShares (spouse children : Nat) (pool each : Nat) :=
  (spouse+children)*each = pool

--@ 35712 35713 | 有前婚未成年子女时，存活配偶与两名合格子女平分，前婚子女份额由其监护人或法定代表人收取 | §31及§32(c)假设配偶资格和总额已定、子女均健在且合格，示例金额整除，不计算追加额
theorem mixedFamily :
    formerChild true false ∧ formerChild false true ∧
    equalShares 1 2 450 150 ∧ ¬equalShares 1 2 450 225 ∧
    payDependents 1 1 150 300 150 ∧ ¬payDependents 1 1 150 450 0 := by decide

abbrev wageGrowth (youngEvidence openMarket : Bool) := youngEvidence ∧ openMarket
abbrev ordinaryBase (base outsideBenefit : Nat) (expressOffset : Bool) :=
  if expressOffset then base - outsideBenefit else base

--@ 35730 35747 | 外部保险在无明示扣减情形不压低既定赔付，工资成长可另据开放市场预期考虑 | §51年龄经验及自然增长证据已核，非必增，§38本命题不决定任何具体抵扣
theorem outsideInsurance (a b : Nat) :
    ordinaryBase a b false = a ∧ wageGrowth true true ∧ ¬wageGrowth true false := by
  simp [ordinaryBase, wageGrowth]

abbrev proxyClaim (minor incompetent guardian friend : Bool) :=
  (minor ∨ incompetent) ∧ (guardian ∨ friend)
abbrev totalWithAppointment (benefit fees outlays : Nat) (required : Bool) :=
  benefit + if required then fees + outlays else 0

--@ 35731 35733 | 权利发生时未成年者可由近友主张，依法确需指定监护人的合理费用与必要支出加在赔偿之外 | 非必须指定案仅检本条附加给付，近友不自动成为领款人
theorem guardianship (b fees outlays : Nat) (h : 0 < fees + outlays) :
    proxyClaim true false false true ∧ ¬proxyClaim false false true false ∧
    b < totalWithAppointment b fees outlays true := by
  simp [proxyClaim, totalWithAppointment, h]

abbrev permittedAgreement (waiveRights bindingArbitration : Bool) :=
  ¬waiveRights ∧ bindingArbitration
abbrev releaseInvalid (employment benefits future discharge : Bool) :=
  employment ∨ benefits ∨ future ∨ discharge

--@ 35740 35743 35809 | 选择有约束力仲裁不同于放弃赔偿，整笔和解附带禁止就业的释放无效，仍须另查优先录用的空缺条件 | §46只考察仲裁条款，§48(3)释放无效不表示整份必无效，§75A无其他冲突
theorem releaseLimits :
    permittedAgreement false true ∧ ¬permittedAgreement true true ∧
    releaseInvalid true false false false ∧ releaseInvalid false false true false ∧
    preference true true true false false false ∧ ¬preference true true false false false false := by decide

abbrev reimbursement (excluded paid found laterPayment before : Bool) :=
  excluded ∧ paid ∧ (found ∨ laterPayment) ∧ before
abbrev judicialReviewNeeded (counsel lienDecision requested : Bool) :=
  ¬counsel ∨ lienDecision ∨ requested
abbrev attach (veteran welfare medical support : Bool) :=
  veteran ∨ welfare ∨ medical ∨ support

--@ 35741 35742 35743 | 已代付的除外保险可在款项付出前请求偿还，委任律师也不免解除留置金额提交法官判定的审批分支；普通债权不当然可扣 | §46A私人保单，另测§47列举合法扶养令例外；§48(1)当事人确实请求判定金额，普通申请留置本身不等同
theorem settlementLien :
    reimbursement true true false true true ∧ ¬reimbursement true true true false false ∧
    judicialReviewNeeded true true false ∧ ¬judicialReviewNeeded true false false ∧
    ¬attach false false false false ∧ attach false false false true := by decide

abbrev medAfter (established substantial unforeseen causal : Bool) (months : Nat) :=
  established ∨ (substantial ∧ unforeseen ∧ causal ∧ months ≤ 12)
abbrev rehabTime (months : Nat) := months ≤ 24
abbrev rehabSettlement (employed : Nat) (done consent order : Bool) :=
  6 ≤ employed ∨ done ∨ consent ∨ order

--@ 35743 | 和解前尚未确责时不可预见的实质恶化医疗请求与康复申请采用不同起算点和期限，合适康复人选和解另有四择一门槛 | §48(2)(3)原伤本应可赔，医疗自首次知因果，康复自协议完成，连续就业整月；确责后医疗仅指和解未消灭
theorem settlementTimes :
    medAfter false true true true 12 ∧ ¬medAfter false true true true 13 ∧
    medAfter true false false false 13 ∧ rehabTime 24 ∧ ¬rehabTime 25 ∧
    ¬rehabSettlement 5 false false false ∧ rehabSettlement 5 false true false := by decide

/- Public employment and reporting. Service-day and calendar-day clocks
   are deliberately kept separate. -/
abbrev injuryReport (lost days exclusions : Nat) := 5 ≤ lost ∧ 7 < days - exclusions
abbrev brochure (employerNotice otherIndication : Bool) := employerNotice ∨ otherIndication
abbrev reportFineThreshold (violations : Nat) := 3 ≤ violations
abbrev specialRevenue (fine : Nat) (collected : Bool) := if collected then fine else 0

--@ 35767 35798 | 不能挣足工资满五个日历日即看通知义务，申报七日剔除周日与法假；即使未获雇主来报，其他可赔迹象也须立即邮寄说明 | 疑似在职受伤，扣除天数按集合去重，不含起算争议，brochure不等于已经可赔
theorem reportDays (days skipped : Nat) :
    (injuryReport 5 days skipped ↔ 7 + skipped < days) ∧ ¬injuryReport 4 days skipped ∧
    brochure false true ∧ ¬brochure false false := by
  simp [injuryReport, brochure]
  omega

--@ 35767 35799 35777 | 同年第三次触及申报处罚线，实际收取的罚款归特殊收入基金，不能作为信托基金的无保险赔付款入账 | 只检本次一百元，不判首两次回溯，无第25C条特殊去向，运营支出仍须拨款
theorem reportReceipts :
    ¬reportFineThreshold 2 ∧ reportFineThreshold 3 ∧
    specialRevenue 100 true = 100 ∧ specialRevenue 100 false = 0 := by decide

abbrev trustClaim (approved jurisdiction uninsured otherEntitlement : Bool) :=
  approved ∧ jurisdiction ∧ uninsured ∧ ¬otherEntitlement
abbrev trustAmount (ordinary : Nat) (eligible : Bool) := if eligible then ordinary else 0

--@ 35777 | 无保险雇主救济要求个人管辖、违规未保、请求核准且他州无待遇权，只付普通给付不加§28额和§50息 | §65(2)(e)无其他例外，外地资格指有权而非实际领取
theorem trustExclusions :
    trustClaim true true true false ∧ ¬trustClaim true true true true ∧
    ¬trustClaim true false true false ∧ trustAmount 600 true ≠ 600 + 600 + 15 := by decide

abbrev coveredPublic (accepted labor inmate : Bool) := accepted ∧ labor ∧ ¬inmate
abbrev maintenanceBase (cash : Nat) (full continued : Bool) :=
  cash + if full ∧ ¬continued then 30 else 0
abbrev personnelVoucher (award proper certified : Bool) := award ∧ proper ∧ certified

--@ 35795 35806 | 接受本条的地方单位中，营利业务劳工也可覆盖而指定囚工排除，全膳宿在完全失能时继续供给会使计薪基数少三十 | §69、74劳工，已认定工作中受伤，由机构合法酌定全部维持，非周给付直接少三十
theorem inKindSupport (cash : Nat) :
    coveredPublic true true false ∧ ¬coveredPublic true true true ∧
    maintenanceBase cash true false = maintenanceBase cash true true + 30 := by
  simp [coveredPublic, maintenanceBase]

--@ 35797 35801 | 州雇员获裁后适当凭单不需再授权，但缺人事主管签证仍不能经此支付 | §70和§69B合读，仅州付款
theorem stateVoucher :
    personnelVoucher true true true ∧ ¬personnelVoucher true true false ∧
    ¬personnelVoucher true false true := by decide

abbrev stateReports (hours days : Nat) := hours ≤ 48 ∧ days ≤ 14
abbrev agentNeeded (state allInsured : Bool) := state ∨ ¬allInsured
abbrev copySent (days : Nat) (commission board certified : Bool) :=
  days ≤ 15 ∧ commission ∧ board ∧ certified

--@ 35808 35797 35821 | 州机关须指定代理人，初报四十八小时和详报两周独立；分局另须十五日内向两个退休机关寄核证副本 | 伤时起算前两期，后者从§86所列裁定起算；地方全员投保才看§75地方例外
theorem stateNotice :
    agentNeeded true true ∧ ¬agentNeeded false true ∧ stateReports 48 14 ∧
    ¬stateReports 49 14 ∧ copySent 15 true true true ∧ ¬copySent 15 true false true := by decide

abbrev publicSuit (underlying claimed withdrawn : Bool) := underlying ∧ claimed ∧ ¬withdrawn

--@ 35802 35803 35670 | 适用地方单位中依法原可起诉的工人须依§24保留，未保留或已有效撤回不走§72例外 | 工作中伤害，入职时已受制度覆盖，书面方式合格，未论实体胜诉
theorem municipalElection :
    preserved false true true 0 ∧ publicSuit true true false ∧
    ¬publicSuit true false false ∧ ¬publicSuit false true false ∧ ¬publicSuit true true true := by decide

abbrev pensionConflict (same injuryPay pension specialRule : Bool) :=
  same ∧ injuryPay ∧ pension ∧ ¬specialRule
abbrev adapted (suitable state classified division administrator : Bool) :=
  suitable ∧ (¬state ∨ division) ∧ (¬classified ∨ administrator)

--@ 35804 35805 | 同伤年金与补偿原则上须选一，适配职位不替代选领；州分类职位两项批准相互独立 | §69部分失能、听证定减损，§32章第14条例外作为外部输入，无特法年金，适岗已认定
theorem adjustedPosition :
    pensionConflict true true true false ∧ ¬pensionConflict true true true true ∧
    adapted true true true true true ∧ ¬adapted true true true false true ∧
    ¬adapted true true true true false := by decide

abbrev aid (necessary requested authorized course : Bool) := necessary ∧ requested ∧ authorized ∧ course
abbrev reimbursementDue (lawful paid : Nat) := min lawful paid
abbrev aidNotice (janDay : Nat) (certified : Bool) := janDay ≤ 15 ∧ certified

--@ 35807 | 跨单位授权援助中原单位依法实付应全额偿还，凭认证次年一月十五日仍在通知期 | 两个适格受保政府单位，主管已认必要，请求单位负担，限上财政年度依法支付
theorem mutualAid (v : Nat) :
    aid true true true true ∧ ¬aid true true false true ∧
    reimbursementDue v v = v ∧ aidNotice 15 true ∧ ¬aidNotice 16 true := by
  simp [aid, reimbursementDue, aidNotice]

/- Rate procedures and policy issuance. A gate is a test of the cited clause;
   satisfaction does not establish every independent licensing condition. -/
abbrev statePreference (authorized due preferredElsewhere : Bool) :=
  authorized ∧ due ∧ ¬preferredElsewhere
abbrev grouping (authorized approval : Bool) := authorized ∧ approval
abbrev commonAssets (own other contingent : Nat) := own + other + contingent

--@ 35751 35757 | 授权互助公司经批准按风险分组，理赔资产仍含其他组和或有资金，雇主欠费的州法优先条款只比较未另获优先请求 | §52B仅州法措辞，不判断联邦破产分配效力，§53按同一公司计算
theorem riskSegregation :
    grouping true true ∧ ¬grouping true false ∧ commonAssets 90 140 20 = 250 ∧
    statePreference true true false ∧ ¬statePreference true true true := by decide

abbrev ratingDecision (days : Nat) := days ≤ 60
abbrev activeRating (months : Nat) (suspended revoked : Bool) := months < 36 ∧ ¬suspended ∧ ¬revoked
abbrev fileClass (member authorized rated : Bool) (months : Nat) :=
  member ∧ authorized ∧ rated ∧ months ≤ 24

--@ 35752 35758 | 评级机构牌照仍在三年期内不能把风险分类备案也拖到三年，二十五个月已过通常两年周期 | 申请后六十日决定，承保人合格且授权会员代报，未遇提前加报要求，按完整月计
theorem classificationDates :
    ratingDecision 60 ∧ ¬ratingDecision 61 ∧ activeRating 25 false false ∧
    fileClass true true true 24 ∧ ¬fileClass true true true 25 ∧
    ¬fileClass false true true 24 := by decide

abbrev hearingNotice (priorNotice : Nat) (noPriorHearing : Bool) :=
  (if noPriorHearing then 15 else 10) ≤ priorNotice
abbrev complianceSuspend (overdue appeal upheld windowClosed : Bool) :=
  overdue ∧ (if appeal then upheld else windowClosed)

--@ 35753 35754 35755 | 评级争议及停牌听证十天通知与既有无听证令的补听十五天通知，合规差域为十至十四天；已上诉未维持不得因不遵令停牌 | §52D费率适用申诉、§52E书面指明违法及§52F(a)，其他程序另核
theorem ratingHearings (n : Nat) :
    (hearingNotice n false ∧ ¬hearingNotice n true ↔ 10 ≤ n ∧ n ≤ 14) ∧
    ¬complianceSuspend true true false true ∧ complianceSuspend true false false true := by
  simp [hearingNotice, complianceSuspend]
  omega

abbrev ratingTime (affected invalid : Bool) (elapsed : Nat) :=
  ¬(affected ∧ invalid) ∧ elapsed ≤ 30

--@ 35755 35756 | §52C至F的一项独立条句无效并不把未经听证命令的书面听证请求期限一并消去 | 假定被判无效的是另一可分条句；通知后三十日，未处理其他救济
theorem ratingSeverance (d : Nat) : ratingTime false true d ↔ d ≤ 30 := by
  simp [ratingTime]

abbrev voidContract (elective includesComp : Bool) := ¬elective ∧ ¬includesComp
abbrev formReady (elapsed : Nat) (approved disapproved : Bool) :=
  (30 ≤ elapsed ∨ approved) ∧ ¬disapproved
abbrev ordinaryPolicyBinding (issued voidUnder54A : Bool) := issued ∧ ¬voidUnder54A

--@ 35760 35761 | 单纯提前签发未获书批不当然使工伤保单失约束力，但非任选雇员的纯责任险漏保法定赔偿时不能援引保单保全句 | §55第二段被§54A明文排除，普通已签保单无其他无效原因，未论合同外救济
theorem policySaving :
    ¬formReady 29 false false ∧ formReady 29 true false ∧ ¬formReady 30 false true ∧
    ordinaryPolicyBinding true false ∧ voidContract false false ∧
    ¬ordinaryPolicyBinding true true ∧ ¬voidContract true false := by decide

abbrev midtermGround (unpaid fraud hazard : Bool) := unpaid ∨ fraud ∨ hazard
abbrev noticeMature (days : Nat) (replacement : Bool) := 10 ≤ days ∨ replacement
abbrev assignedObjection (days : Nat) := days ≤ 10
abbrev renewalDue (nonpayment received : Bool) (paidDay effectiveDay : Nat) :=
  nonpayment ∧ received ∧ paidDay ≤ effectiveDay

--@ 35762 35775 35779 | 中途取消虽有欠费理由且通知已满十日，指定承保人于生效日收足仍须签发准确续单；雇主十日异议另从收件算 | 指定保单，评级机构书面通知与雇主实际收件分别给定，保险人本人收足，假定其他手续具备，不延伸至一般拒续
theorem cancellationDays :
    midtermGround true false false ∧ ¬midtermGround false false false ∧
    noticeMature 10 false ∧ noticeMature 1 true ∧ renewalDue true true 10 10 ∧
    ¬renewalDue true true 11 10 ∧ assignedObjection 10 ∧ ¬assignedObjection 11 := by decide

abbrev jointPolicy (authorizedCompanies : Nat) (approved : Bool) := 2 ≤ authorizedCompanies ∧ approved
abbrev issuanceNotice (continued : Bool) (days : Nat) := continued ∨ days ≤ 5

--@ 35763 35775 | 两家获授权且有批准才走共同连带保单门槛，首发后五日通知和原公司单纯延续例外有别 | 各签发公司通知义务分别考察，未把延续当成联合签发批准
theorem jointCoverage :
    jointPolicy 2 true ∧ ¬jointPolicy 1 true ∧ ¬jointPolicy 2 false ∧
    ¬issuanceNotice false 6 ∧ issuanceNotice true 6 := by decide

abbrev depositOrder (days assumedRateBP : Nat) (written : Bool) :=
  written ∧ 3 ≤ days ∧ assumedRateBP ≤ 400
abbrev mayReview (days : Nat) := days ≤ 5
abbrev depositExcess (deposited reduced : Nat) := deposited - reduced
abbrev resumeAuthority (complied certificate : Bool) := complied ∧ certificate
abbrev dailyForfeit (days : Nat) := 100*days

--@ 35764 35765 35769 35771 35772 | 国内保险人三日期限可早于五日复审截止，申请无自动停止效力；第四日补缴后仍须特别证方可恢复发单 | 合法书面命令，折现率万分点，第三日届满后迟延完整一日假设，日没收不含违约发单另罚
theorem petitionNotStay :
    depositOrder 3 400 true ∧ ¬depositOrder 2 400 true ∧ ¬depositOrder 3 401 true ∧
    mayReview 4 ∧ dailyForfeit 1 = 100 ∧ ¬resumeAuthority true false ∧
    resumeAuthority true true ∧ depositExcess 900 600 = 300 := by decide

abbrev trusteePayment (companyWritten approved necessary direction : Bool) :=
  companyWritten ∧ approved ∧ necessary ∧ direction
abbrev receiverDuty (priorOrder outstanding sufficient : Bool) :=
  priorOrder ∧ outstanding ∧ sufficient
abbrev deductCustody (applied notified heard approved : Bool) :=
  applied ∧ notified ∧ heard ∧ approved

--@ 35766 35768 35770 | 接管前命令未履行且资产足时接管人须缴，转给受托人与扣保管费各有独立程序要求 | §59公司书面请求、部门批准及书面支付指示，§60B仅主管裁定并批准扣费路径
theorem receivership :
    receiverDuty true true true ∧ ¬receiverDuty true true false ∧
    trusteePayment true true true true ∧ ¬trusteePayment true false true true ∧
    deductCustody true true true true ∧ ¬deductCustody true true true false := by decide

abbrev foreignBond (licensed months : Nat) (approvedAlternative : Bool) :=
  licensed ≤ months ∨ approvedAlternative
abbrev foreignDeposit (age obligations first remainder : Nat) :=
  (age < 5 ∨ 4 * first = obligations) ∧ (age < 30 ∨ first + remainder = obligations)

--@ 35773 35774 | 外地保险人保证涵盖期不短于牌照期或另有满意担保，退出后五日四分之一与三十日余款两个节点不可合并 | 期限届满日终核对，主管确认金额可整除，已收首笔，非确定提前付清效力
theorem foreignWithdrawal (q : Nat) (h : 0 < q) :
    ¬foreignBond 12 11 false ∧ foreignBond 12 11 true ∧
    foreignDeposit 5 (4*q) q 0 ∧ ¬foreignDeposit 30 (4*q) q 0 ∧
    foreignDeposit 30 (4*q) q (3*q) := by
  simp [foreignBond, foreignDeposit]
  omega

abbrev assignment (insurers : Nat) (safety premiumDefault : Bool) :=
  2 ≤ insurers ∧ safety ∧ ¬premiumDefault
abbrev poolSubstitution (members arranged approved : Bool) := members ∧ arranged ∧ approved
abbrev directFees (service application transaction : Nat) :=
  service + application + transaction = 0

--@ 35778 35781 35791 | 两保险人拒绝且雇主符合安全与保费前提可获指定，池内改由另一家签发须批准，直接申请不得收费 | §65A经申诉、拒绝或五日不受理两家公司；不把不得收三项手续费用于保费或获准经纪佣金
theorem poolApplication :
    assignment 2 true false ∧ ¬assignment 2 true true ∧
    poolSubstitution true true true ∧ ¬poolSubstitution true true false ∧
    directFees 0 0 0 ∧ ¬directFees 0 0 1 := by decide

abbrev poolLoss (paid expected : Nat) := paid + expected
abbrev primaryUnpaid (due paid : Nat) := due - paid
abbrev changedEstimate (oldEstimate newEstimate : Nat) :=
  oldEstimate ≠ newEstimate

--@ 35780 35783 35784 35785 | 指定风险损失池由实付加预计损失组成，计划允许估损后调时上调一元不改变原承保人对雇员的未付本金 | §65C池内分摊比例另定，假设计划依§65H允许后调，§65I保留首要债务，不推定必调
theorem riskPool (p e due : Nat) :
    changedEstimate e (e+1) ∧ poolLoss p (e+1) = poolLoss p e + 1 ∧
    (p ≤ due → primaryUnpaid due p + p = due) := by
  unfold changedEstimate poolLoss primaryUnpaid
  omega

abbrev inspectRisk (assigned inForce : Bool) := assigned ∧ inForce
abbrev injunctionRoute (refused process foreignCompany : Bool) :=
  refused ∧ process ∧ ¬foreignCompany
abbrev specialReview (days : Nat) := days ≤ 30
abbrev judicialStay (petition judgeAllows : Bool) := petition ∧ judgeAllows

--@ 35786 35788 35789 | 在有效指定保单内检查本为许可，但不遵合法命令经程序认定后本州公司进入禁令申请路径；三十日内复审不自动停令 | §65J检查一经进行须依法报告，§65L含通知及听证，外地公司另循牌照处分；§65M法院另准方停
theorem assignedEnforcement :
    inspectRisk true true ∧ ¬inspectRisk true false ∧
    injunctionRoute true true false ∧ ¬injunctionRoute true true true ∧
    specialReview 30 ∧ ¬specialReview 31 ∧ ¬judicialStay true false ∧ judicialStay true true := by decide

abbrev rideReport (rides lapse : Nat) := 5 ≤ rides ∧ lapse ≤ 14
abbrev aboveMedian (rides median : Nat) := 5 ≤ rides ∧ median < rides

--@ 35426 14050 14053 | 上两季单平台计数可达上报线但未过活跃线，误把中位数相等算入恰多出中位数档 | 均为州内起程，单平台，整数中位数，已按规定安全上报
theorem activeDriver (rides med : Nat) (h : 5 ≤ med) :
    ((rideReport rides 14 ∧ med ≤ rides ∧ ¬aboveMedian rides med) ↔ rides = med) ∧
    ¬rideReport 5 15 ∧ rideReport 5 14 := by unfold rideReport aboveMedian; omega

abbrev designationOK (timely mandatory : Bool) := timely ∧ mandatory
abbrev incompleteAdvice (valid : Prop) (optionalNames : Bool) := valid ∧ optionalNames = false
abbrev securityPolicy (filed compliant accessible sharing : Bool) :=
  filed ∧ compliant ∧ accessible ∧ sharing
abbrev fivePercent (policy : Prop) (valid total : Nat) := policy ∧ total ≤ 20 * valid
abbrev electionPath (five : Prop) (withinYear prior exc : Bool) :=
  five ∧ withinYear ∧ (prior = false ∨ exc)

--@ 35429 14054 14055 14056 14057 | 百人中五份合格授权即使未列平台及语言仍可过线，漏附安全政策或一年内已选百分之五路径且无正当理由则本路径不通 | 均为最近季度活跃名册，其他申请要件齐，安全声明含合规措施、可查阅和安全共享，已作五个百分点认定方可请选
theorem designationPolicy :
    incompleteAdvice (designationOK true true) false ∧ ¬designationOK false true ∧
    (let f := fivePercent (securityPolicy true true true true) 5 100
     electionPath f true false false ∧ ¬electionPath f true true false ∧
     electionPath f true true true ∧ ¬electionPath f false false false) ∧
    ¬fivePercent (securityPolicy false true true true) 5 100 ∧
    ¬fivePercent (securityPolicy true true false true) 6 100 := by decide

abbrev requestWithoutVote (support count : Nat) := count ≤ 4 * support
abbrev directCert (support count : Nat) := count < 2 * support
abbrev rivalTrigger (other none count : Nat) := count ≤ 4 * other ∨ count ≤ 4 * none
abbrev forcedBallot (s c other none : Nat) :=
  requestWithoutVote s c ∧ ¬directCert s c ∧ rivalTrigger other none c

--@ 35429 14058 | 半数整须等待，另一组织与反对任何组织两路证据误作合取会精确漏掉单一路径过四分之一的情形 | 申请人已达四分之一且未过半，双方通知齐后七日内，固定原名册、无禁期或待决质疑，按24.09明文含半数
theorem forcedBallotGap (s c r p : Nat) (lo : c ≤ 4 * s) (hi : 2 * s ≤ c) :
    (forcedBallot s c r p ∧ ¬(c ≤ 4 * r ∧ c ≤ 4 * p)) ↔
    (c ≤ 4 * r ∧ 4 * p < c) ∨ (4 * r < c ∧ c ≤ 4 * p) := by
  unfold forcedBallot requestWithoutVote directCert rivalTrigger
  omega

abbrev votesCert (support valid : Nat) := valid < 2 * support
abbrev runoffTwo (a b none : Nat) :=
  ¬votesCert a (a+b+none) ∧ ¬votesCert b (a+b+none) ∧ ¬votesCert none (a+b+none)

--@ 35429 14058 14059 | 百名过半直接认定与半数且有竞争证据触发投票不同，实际投票可只凭四十票中的二十一票胜出 | 无异议或禁期，秘密投票，两组织加不选组织三项，排除无人组织项过半时的文本交叉
theorem bargainingDenominator :
    directCert 51 100 ∧ ¬directCert 50 100 ∧
    forcedBallot 50 100 25 0 ∧ forcedBallot 50 100 0 25 ∧
    votesCert 21 40 ∧ ¬directCert 21 100 ∧ runoffTwo 20 12 8 ∧ ¬runoffTwo 21 11 8 := by decide

abbrev annualMessage (sms email app : Bool) (start : Nat) := sms ∧ email ∧ app ∧ start ≤ 7
abbrev incidentReport (suspected actual : Bool) := suspected ∨ actual

--@ 14053 14060 14063 | 平台首收活跃司机身份名单后三十日补联系方式与七日启动三渠道告知各自计时，疑似泄露也须及时报告 | 依实质触发文字识别首次名单，24.11 转引与 24.04 段号不一致，泄露要求在固定库并入 24.14 项
theorem noticePeriods (d : Nat) :
    ((d ≤ 30 ∧ ¬annualMessage true true true d) ↔ 8 ≤ d ∧ d ≤ 30) ∧
    ¬annualMessage true true false 7 ∧ incidentReport true false := by
  simp [annualMessage, incidentReport]
  omega

abbrev regularAgent (employed assignedFunction : Bool) := employed ∧ assignedFunction
abbrev agentRoute (regular : Prop) (specialPurpose : Bool) := regular ∨ specialPurpose

--@ 14001 14003 14010 14063 | 私部和司机程序分别移植代理指定权，部门雇员承办指定调查有一般入口，欠缺一般入口仍须检查特别指定权 | 前者替换为150A目的，后者为150F，特别指定的必要或妥适由主管认定，不绕过具体主持人资格
theorem adaptedDesignations :
    agentRoute (regularAgent true true) false ∧
    agentRoute (regularAgent false false) true ∧
    ¬agentRoute (regularAgent false true) false := by decide

abbrev motionTime (oral onRecord writtenByFirstDay good : Bool) :=
  (oral ∧ onRecord) ∨ (oral = false ∧ (writtenByFirstDay ∨ good))
abbrev intervene24 (tnc tnd org other : Bool) (form : Prop) :=
  (tnc ∨ tnd ∨ org ∨ other) ∧ form

--@ 13917 14051 | 司机程序将平台、司机及其组织分别代入一般介入权，听证中载入记录的口头动议不同于逾首日书面动议 | 非原当事人且有具体实质影响，理由已述，非选票介入特别程序，准许仍属裁量
theorem driverIntervention :
    intervene24 true false false false (motionTime true true false false) ∧
    ¬intervene24 false true false false (motionTime false false false false) ∧
    intervene24 false false true false (motionTime false false false true) := by decide

abbrev generalRules (designation construction : Bool) := designation = false ∧ construction = false
abbrev signedService (signed sworn : Bool) := signed ∧ sworn
abbrev issuesNotice (multiple shared : Bool) := multiple ∧ shared
abbrev consolidation (notice : Prop) (ordered : Bool) := notice ∧ ordered

--@ 13915 13916 13918 14005 | 私部多案共同争点须具体通知，一般签名不能代替同期宣誓送达证明，通知不自动合案 | 2.00普通程序，无其他指定形式，单独18.00指定程序不直接套12.00
theorem commonIssues :
    generalRules false false ∧ ¬generalRules true false ∧
    issuesNotice true true ∧ ¬issuesNotice true false ∧
    ¬signedService true false ∧ signedService true true ∧
    ¬consolidation (issuesNotice true true) false := by decide

abbrev appear (self entered : Bool) := self ∨ entered
abbrev withdraw (written served permission : Bool) := written ∧ served ∧ permission
abbrev discipline (misconduct dueNotice hearing : Bool) := misconduct ∧ dueNotice ∧ hearing

--@ 13919 13920 13923 | 可自行出席或登记代理，代理退出须书面送达且获准，失仪可当场排除但停业处分还须通知和听证 | 分开主动撤回与惩戒，均非当然放弃管辖异议
theorem disruption :
    appear true false ∧ appear false true ∧ ¬withdraw true true false ∧
    withdraw true true true ∧ ¬discipline true true false ∧ discipline true true true := by decide

abbrev settleConference (pending required : Bool) := pending ∧ required
abbrev delayRequest (lead : Nat) (good formalities : Bool) := 3 ≤ lead ∧ good ∧ formalities

--@ 13921 13924 13925 | 待决期间可随时要求参加和解会议，安排延期即便以和解获认正当理由也仍需提前三日及其他手续 | 首次申请，手续含书面详述备选日期和各方意见，和解本身不强制
theorem settlementConference (lead : Nat) :
    settleConference true true ∧ (¬delayRequest lead true true ↔ lead < 3) ∧
    ¬delayRequest 4 true false := by simp [settleConference, delayRequest]

abbrev presReceipt (postal : Bool) (issue laterProved : Nat) :=
  max (if postal then issue + 3 else issue) laterProved
abbrev reviewTimely (receipt shift submitted : Nat) := submitted ≤ receipt + 10 + shift

--@ 13922 13945 | 电子与邮寄默认收悉日若均无推迟，受影响的复核申报日恰在发出后十一至十三日，较晚收悉证据可推翻前提 | 10日自次日起算，两个截止日均为工作日，未延长且通知和补充陈述齐备，0表无更迟证明
theorem serviceGap (issued filed : Nat) :
    ((reviewTimely (presReceipt true issued 0) 0 filed ∧
      ¬reviewTimely (presReceipt false issued 0) 0 filed) ↔
      issued + 11 ≤ filed ∧ filed ≤ issued + 13) ∧
    reviewTimely (presReceipt false issued (issued+4)) 0 (issued+14) := by
  simp only [presReceipt, reviewTimely, ↓reduceIte, Bool.false_eq_true]
  omega

abbrev submitCharge (written signed sworn parties specific : Bool) :=
  written ∧ signed ∧ sworn ∧ parties ∧ specific
inductive FilingStage where
  | initial | afterInvestigation
  deriving DecidableEq
abbrev responseDays (stage : FilingStage) (rule15 : Bool) (caseDays : Option Nat) : Nat :=
  caseDays.getD (match stage with
    | .initial => if rule15 then 14 else 5
    | .afterInvestigation => 10)
abbrev responseRight (day : Nat) (rule15 : Bool) (overrideDays : Option Nat) :=
  day ≤ responseDays .initial rule15 overrideDays
abbrev answerOverdue (day : Nat) (overrideDays : Option Nat) (filed : Bool) :=
  responseDays .afterInvestigation true overrideDays < day ∧ filed = false
abbrev treatedAsConceded (denied explained noKnowledge good : Bool) :=
  ¬(denied ∨ explained ∨ noKnowledge ∨ good)

--@ 35407 13914 13967 13968 13969 13973 | §11(a)初始回应权默认五日，机关另定一般十四日；正式答辩义务一般十日，个案另定优先 | 比较各自送达后相同经过日数，按11.04转换术语；书面署名宣誓、双方信息与涉嫌违反款项及事实均须齐
theorem phaseClock (day overrideDays : Nat) :
    ((responseRight day true none ∧ ¬responseRight day false none) ↔ 6 ≤ day ∧ day ≤ 14) ∧
    ((responseRight day true none ∧ answerOverdue day none false) ↔ 11 ≤ day ∧ day ≤ 14) ∧
    (responseRight day true (some overrideDays) ↔ day ≤ overrideDays) ∧
    (answerOverdue day (some overrideDays) false ↔ overrideDays < day) ∧
    ¬submitCharge true true false true true ∧ ¬submitCharge true true true true false ∧
    submitCharge true true true true true ∧
    ¬treatedAsConceded false false true false ∧ treatedAsConceded false false false false := by
  simp [responseDays, responseRight, answerOverdue, submitCharge, treatedAsConceded]
  omega

abbrev sixMonths (within good : Bool) := within ∨ good
abbrev privateLimit (membership : Bool) (noticeDays : Nat) (within good : Bool) :=
  if membership then noticeDays ≤ 15 else sixMonths within good

--@ 13970 14008 14009 14060 | 调查章六个月例外随司机程序移入，私部另设期限，强制会员资格案不能直接按六个月处理 | 私部6A从提前收到工会请求不利处分通知计，其他自行为计，独立延期不计
theorem importedLimits (d : Nat) :
    ((sixMonths true false ∧ ¬privateLimit true d true false) ↔ 15 < d) ∧
    privateLimit false 25 false true ∧ ¬privateLimit false 25 false false ∧ sixMonths false true := by
  simp [privateLimit, sixMonths]

abbrev meetsParties (dismiss defer refer : Bool) := ¬(dismiss ∨ defer ∨ refer)
abbrev investigationRecord (presented writingAllowed : Bool) := presented ∨ writingAllowed
abbrev expedite (temporary writtenGood : Bool) := temporary ∨ writtenGood
abbrev initialBoard (partyRequest good : Bool) := partyRequest ∧ good

--@ 13971 13974 13975 13928 13929 | 未被处置的控告须会晤，准交的会后书面材料可入卷，临时救济可支持两阶段加速但不足以启动当事人请委员会初审路径 | 已指派调查员，无驳回、暂缓或移转，初审方式与加速仍由机关定，初审未由当事人申请
theorem investigationSteps :
    meetsParties false false false ∧ ¬meetsParties false true false ∧
    investigationRecord false true ∧ ¬investigationRecord false false ∧
    expedite true false ∧ expedite false true ∧ ¬initialBoard false true := by decide

abbrev interimBargain (refusal unit request exceptionFound : Bool) :=
  refusal ∧ unit ∧ request ∧ exceptionFound = false
abbrev blockingMotion (occurred violates affects : Bool) := occurred ∧ violates ∧ affects

--@ 13976 13977 | 因单位范围争议拒绝善意谈判可触发临时谈判令，不能由此省略选举阻断所需干扰证据 | 在任专属代表、相关申请待决，已提出请求且前两项有相当理由，阻断未自动获准
theorem interimNotBlock (excepted interference : Bool) :
    (interimBargain true true true excepted ∧ ¬blockingMotion true true interference) ↔
    excepted = false ∧ interference = false := by cases excepted <;> cases interference <;> decide

abbrev generalHearing (representation construction mediation : Bool) :=
  ¬(representation ∨ construction ∨ mediation)
abbrev rideshareHearing (member designatedAttorney quorum : Bool) :=
  member ∨ designatedAttorney ∨ quorum
abbrev remedyOrder (scope : Prop) (proved : Bool) := scope ∧ proved

--@ 13927 13929 14052 | 一般听证排除代表权特别程序，司机案件另限主持人，指定律师主持且优势证据证明不公平行为时进入制止令路径 | 分别演算一般13.01与24.03移入13.03(e)(k)的替换，指定人员为委员会指定部门律师
theorem adaptedHearing :
    ¬generalHearing true false false ∧ ¬generalHearing false false true ∧
    remedyOrder (rideshareHearing false true false) true ∧
    ¬remedyOrder (rideshareHearing false false false) true ∧
    ¬remedyOrder (rideshareHearing true false false) false := by decide

abbrev publicAudience (exceptional restricted : Bool) := ¬(exceptional ∧ restricted)
abbrev questionWitness (rulemaking party official : Bool) :=
  if rulemaking then official = true else party = true

--@ 13931 13932 13984 | 裁判听证可由当事人交叉询问，一般公开不赋旁听人此权，规则听证仅机关及代理可发问 | 有法定规则制定听证前提，特殊情形还须机关实际限制
theorem audienceRights :
    publicAudience true false ∧ ¬publicAudience true true ∧
    questionWitness false true false ∧ ¬questionWitness false false false ∧
    ¬questionWitness true true false ∧ questionWitness true false true := by decide

abbrev precloseRelief (written detailed laterInadequate : Bool) := written ∧ detailed ∧ laterInadequate
abbrev rulingStands (overruled modified : Bool) := ¬(overruled ∨ modified)
abbrev timelyMotionReply (days : Nat) := days ≤ 7
abbrev objection (oral grounds recorded : Bool) := oral ∧ grounds ∧ recorded

--@ 13930 13934 13935 | 口头说明异议记入记录后继续参审不失权，另请即时纠正仍须书面说明事后救济不足，原裁定在未改前持续 | 非听证中一般动议，答复从送达算且无另行指示，复核不自行中断程序
theorem objectionPaths :
    objection true true true ∧ ¬precloseRelief false true true ∧
    ¬precloseRelief true true false ∧ precloseRelief true true true ∧
    rulingStands false false ∧ timelyMotionReply 7 ∧ ¬timelyMotionReply 8 := by decide

abbrev refuseSubpoena (lead : Nat) (defect : Bool) := defect ∨ lead < 5
abbrev subpoenaOfficer (assigned available : Bool) := assigned ∧ available
abbrev alternateTestimony (outside unable : Bool) := outside ∨ unable

--@ 13933 13936 13940 | 有权签发的听证官可处理完整无缺申请，提前五日排除不足五日事由，外州证人仍可另定取证方式 | 其他拒发事由含格式过宽压迫和法律瑕疵，无可用听证官则交主管，替代方式属裁量
theorem subpoenaGrounds (days : Nat) :
    (¬refuseSubpoena days false ↔ 5 ≤ days) ∧ refuseSubpoena 5 true ∧
    subpoenaOfficer true true ∧ ¬subpoenaOfficer true false ∧ alternateTestimony true false := by
  simp [refuseSubpoena, subpoenaOfficer, alternateTestimony]

abbrev jointWaiver (joint approved : Bool) := joint ∧ approved
abbrev uncontested (noContest consent allFacts : Bool) := noContest ∨ consent ∨ allFacts
abbrev disregard (illegal facialError : Bool) := illegal ∨ facialError
abbrev papersRequired (waiver : Prop) (provided : Bool) := waiver ∧ provided = false

--@ 13937 13939 13944 | 共同免听获批仍须供应全部支持材料，明显错误的约定可不采；不争执答辩则另可无证据发令 | 材料未提供指共同程序未履行义务，单方途径仅指机关权限
theorem noHearingRoutes :
    papersRequired (jointWaiver true true) false ∧ ¬jointWaiver true false ∧
    disregard false true ∧ uncontested true false false ∧ uncontested false true false ∧
    ¬uncontested false false false := by decide

abbrev recordNeeded (cause : Bool) := cause = false
abbrev otherRecord (litigated couldHave : Bool) := litigated ∨ couldHave
abbrev reopenNotify (beforeFinal reopened : Bool) := beforeFinal ∧ reopened

--@ 13938 13942 13943 | 终局前重开要告知时地，无正当理由听证须录制，相关代表权前案可诉而未诉的事实也有酌纳前案记录的路径 | 重开及纳入属裁量，仅处理重开时通知义务与听证层案卷，未断言复核必采全部
theorem hearingRecord :
    reopenNotify true true ∧ ¬reopenNotify true false ∧
    recordNeeded false ∧ ¬recordNeeded true ∧ otherRecord false true ∧ ¬otherRecord false false := by decide

abbrev contractFile (days : Nat) (moa earlier attached : Bool) :=
  days ≤ 30 ∧ ((moa ∧ earlier) → attached = true)
abbrev arbitrationPetition (days : Nat) (entire sworn cause : Bool) :=
  entire ∧ sworn ∧ (days ≤ 60 ∨ cause)

--@ 13978 13979 13981 | 提交援引旧约的备忘录要附旧约，申请强制仲裁也要整约和宣誓，正当理由只排除六十日障碍 | 已签署且获资助，备案按电子副本，仲裁时钟从用尽申诉程序算，均固定其他格式要件
theorem agreementsFiled :
    ¬contractFile 30 true true false ∧ contractFile 30 true false false ∧
    ¬contractFile 31 false false true ∧ ¬arbitrationPetition 61 true true false ∧
    arbitrationPetition 61 true true true ∧ ¬arbitrationPetition 61 false true true ∧
    ¬arbitrationPetition 60 true false false := by decide

abbrev strikeServe (officer employees affidavit : Bool) := officer ∧ employees ∧ affidavit
abbrev enforceOrder (specified directAffidavits : Bool) := specified ∧ directAffidavits
abbrev enforcementReply (days : Nat) (accepts explainedBacked : Bool) :=
  days ≤ 10 ∧ (accepts ∨ explainedBacked)

--@ 13980 13985 | 公职罢工申请须双向送达并证明，执行申请另需直接知情者宣誓，十日内可承认或有据说明不实 | 有工会和具名公职人员，已说明罢工事实，执行答复不等同于初次控告回应
theorem affidavits :
    ¬strikeServe true false true ∧ strikeServe true true true ∧
    ¬enforceOrder true false ∧ enforceOrder true true ∧
    enforcementReply 10 false true ∧ ¬enforcementReply 11 true false := by decide

abbrev reportingUnion (annual change : Nat) (changed affirmed : Bool) :=
  annual ≤ 60 ∧ (changed → change ≤ 30) ∧ affirmed

--@ 13982 | 年度两表同时报送及时仍可能违反三十日改报要求，组织请求介入另须宣誓合规 | 非延期，财年结日起算年度表，相关更名等变更日起算改报
theorem unionReports (d : Nat) :
    (¬reportingUnion 60 d true true ↔ 30 < d) ∧
    reportingUnion 60 d false true ∧ ¬reportingUnion 60 1 true false := by simp [reportingUnion]

inductive Petitioner where
  | employer | organization | person
  deriving DecidableEq

abbrev clarifyUnit (p : Petitioner) (sworn unitChanges : Bool) :=
  p ≠ .person ∧ sworn ∧ unitChanges

--@ 13946 13947 13948 13949 | 澄清现有单位时，具备宣誓和岗位说明的雇主或组织有申请渠道，个人补足这些材料仍不具该身份 | 固定规定格式、必要资料、送达、既有单位及可申请期间，非请求取消资格
theorem clarifyCapacity (p : Petitioner) :
    (clarifyUnit p true true ↔ p ≠ .person) ∧
    ¬clarifyUnit p false true ∧ ¬clarifyUnit p true false := by simp [clarifyUnit]

abbrev representationInterest (represented : Bool) (support total : Nat) :=
  if represented then total ≤ 2 * support else 3 * total ≤ 10 * support
abbrev ballotIntervention (incumbent : Bool) (support size days : Nat) :=
  days ≤ 30 ∧ (incumbent ∨ size ≤ 10 * support)

--@ 13948 13949 13950 13963 | 新设代表与已有代表争议的支持线只在三成至不足一半分离，介入另为一成，在任免支持线但未免动议期限 | 普通申请与撤销代表，排除非常情况及正当理由，介入从听证通知起，证据及送达合规
theorem representationGap (s n : Nat) :
    ((representationInterest false s n ∧ ¬representationInterest true s n) ↔
       3*n ≤ 10*s ∧ 2*s < n) ∧
    ballotIntervention true 0 100 30 ∧ ¬ballotIntervention true 0 100 31 ∧
    ballotIntervention false 10 100 30 ∧ ¬ballotIntervention false 9 100 30 := by
  simp [representationInterest, ballotIntervention]

abbrev contractBar (remaining cureDay : Nat) (filed correction changedJob : Bool) :=
  (filed ∨ (correction ∧ cureDay ≤ 30)) ∧ changedJob = false ∧
    ¬(150 ≤ remaining ∧ remaining ≤ 180)
abbrev unitGate (college exceptional aligned : Bool) := college ∨ exceptional ∨ aligned

--@ 13951 13952 | 州普通单位另受规定编组限制，协议屏障允许在届满前150至180日申请，迟补备案与新增岗位澄清各有后果 | 有效协议屏障前三年，收到不合规通知后获完整30日补正期，无正当理由，新增岗位限澄清，学院仅排除本层限制
theorem unitRestrictions (d : Nat) :
    (¬contractBar d 30 false true false ↔ 150 ≤ d ∧ d ≤ 180) ∧
    ¬contractBar 149 31 false true false ∧ ¬contractBar 149 0 true false true ∧
    ¬unitGate false false false ∧ unitGate true false false := by simp [contractBar, unitGate]

abbrev repHearing (clarify question factual : Bool) :=
  if clarify then factual = true else question = true
abbrev coveredSubpoena (privateSector selected : Bool) := privateSector ∨ selected
abbrev hearingElection (properUnit recordBasis secret : Bool) := properUnit ∧ recordBasis ∧ secret

--@ 13953 13954 13955 14006 | 代表争议与澄清听证的合理理由判断对象不同，私部移入听证规则与公部列举移入均及传票，举行听证后决定须依卷 | 只看选择指令秘密投票一支，未断言必须选择该支；不处理未列举程序是否移入
theorem representationHearing :
    repHearing false true false ∧ ¬repHearing true true false ∧
    coveredSubpoena true false ∧ coveredSubpoena false true ∧
    ¬hearingElection true false true ∧ hearingElection true true true := by decide

abbrev consentElection (agreed approved roll : Bool) := agreed ∧ approved ∧ roll
abbrev removeFromBallot (multi written printed posted : Bool) :=
  multi ∧ written ∧ ¬(printed ∨ posted)

--@ 13956 13957 | 合意选举须获批且指定选民清册依据，事后书面退出虽在印票前仍可因已张贴而被挡 | 所有必要方同意且有时间地点单位范围，两组织，及时向机关及各方声明放弃，无其他障碍
theorem ballotPrint (printed posted : Bool) :
    consentElection true true true ∧ ¬consentElection true false true ∧
    ¬consentElection true true false ∧
    (¬removeFromBallot true true printed posted ↔ printed ∨ posted) := by
  cases printed <;> cases posted <;> decide

abbrev compulsoryRunoff (a b eligible : Nat) (objections : Bool) :=
  a + b = eligible ∧ 2*a = eligible ∧ 2*b = eligible ∧ objections = false
abbrev tiedLower (a b c : Nat) := a = b ∧ b < c ∧ 2*c ≤ a + b + c

--@ 13958 13959 | 全员有效且两组织各半无异议触发强制决选；三方低位并列、领先者未过半仅落入可重选情形 | 初选，选择含无组织，未决异议阻挡决选，未把酌情重选等同于强制决选
theorem tieEffects (n : Nat) (h : 0 < n) :
    compulsoryRunoff n n (2*n) false ∧ ¬compulsoryRunoff n n (2*n) true ∧
    tiedLower n n (2*n) ∧ ¬tiedLower n n (2*n+1) := by
  simp [compulsoryRunoff, tiedLower]
  omega

abbrev reviseCert (good heard : Bool) := good ∧ heard
abbrev revokeRequest (certified written disclaimer served : Bool) :=
  certified ∧ written ∧ disclaimer ∧ served

--@ 13960 13961 | 自请撤销须书面全面放弃且送达，依职权再查后改证另有正当理由和听证要求 | 仅为提出申请与机关改证权限，不表示提交即撤证
theorem certificationReview :
    revokeRequest true true true true ∧ ¬revokeRequest true true false true ∧
    ¬revokeRequest true true true false ∧ ¬reviseCert true false ∧ reviseCert true true := by decide

abbrev cardEvidence (written withinSix withinYear : Bool) :=
  if written then withinYear = true else withinSix = true
abbrev authorizationForm (privateSector complianceStatement : Bool) :=
  privateSector ∨ complianceStatement
abbrev yearBar (recentVote verification certified good : Bool) :=
  (recentVote ∨ verification ∨ certified) ∧ good = false
abbrev referral (otherRepresentation otherWritten : Bool) := otherRepresentation ∨ otherWritten

--@ 13964 13965 13966 14004 14011 | 私部普通支持卡与多数书面卡分别看六个月和十二个月，后者排除合规声明栏却仍受年度障碍及并案转调查机制 | 同类单位，八个月卡，无撤回障碍；14.19(1)(g)私部排除，其他组织在认证前另提同类申请不得借介入替代调查
theorem writtenRoute :
    ¬cardEvidence false false true ∧ cardEvidence true false true ∧
    authorizationForm true false ∧ ¬authorizationForm false false ∧
    yearBar false true false false ∧ ¬yearBar true false false true ∧
    referral false true ∧ referral true false := by decide

abbrev formalImpasse (publicUnit reasonable stalemate joint statedService : Bool) :=
  publicUnit ∧ reasonable ∧ stalemate ∧ (joint ∨ statedService)
abbrev mustMediate (publicUnit bargaining joint : Bool) := publicUnit ∧ bargaining ∧ joint
abbrev mayAssignPrivate (privateSector asked : Bool) := privateSector ∧ asked

--@ 14014 14016 14017 14033 | 公营协商中双方联合求助即有提供调解员路径，无须先陷僵局；正式单方申请漏载送达则暂停，私部请求是酌派 | 州县市区公职范围内，联合求助与调解查实申请分开，私部仅适用专款
theorem impasseFiling (reasonable stalemate : Bool) :
    mustMediate true true true ∧
    (¬formalImpasse true reasonable stalemate true false ↔ ¬(reasonable ∧ stalemate)) ∧
    ¬formalImpasse true true true false false ∧ formalImpasse true true true false true ∧
    ¬mustMediate false true true ∧ mayAssignPrivate true true := by
  cases reasonable <;> cases stalemate <;> decide

abbrev sessionReady (consulted ordered authorized publicPresent : Bool) :=
  consulted ∧ (ordered → authorized = true) ∧ publicPresent = false
abbrev disputeReport (concluded written confidential : Bool) :=
  concluded → written ∧ confidential
abbrev noncompellable (admin arb civil inMediation : Bool) :=
  (admin ∨ arb ∨ civil) ∧ inMediation

--@ 14015 14019 14020 14021 14035 | 调解员定期须先协商，受令出席者须有签约权且不开放旁听；书面秘密报告与两类调解中所获信息不受强制作证规则并存 | 只查行政仲裁及非刑事司法程序，报告义务限利益调解，未处理刑事程序或独立取得资料
theorem confidentialSession :
    sessionReady true true true false ∧ ¬sessionReady true true false false ∧
    ¬sessionReady true false true true ∧ ¬disputeReport true true false ∧
    disputeReport true true true ∧ noncompellable false true false true ∧
    ¬noncompellable false true false false := by decide

abbrev appointProcess (unresolved : Bool) := unresolved = true
abbrev finderRemoval (representedLastYear otherBias bilateralWaiver : Bool) :=
  representedLastYear ∨ (otherBias ∧ bilateralWaiver = false)
abbrev withdrawAfter (jointFiled crossed bothAgree : Bool) := bothAgree ∨ ¬(jointFiled ∨ crossed)

--@ 14022 14023 14045 | 僵局未解启动查实人任命；近期代理与其他偏见推定分开；单方撤回查实申请的切点为任命，申诉仲裁则为举行听证 | 初始均单方申请，提出者撤回；十二个月内代理按强制撤任句，豁免只用于其他已披露偏见
theorem appointmentCutoff :
    appointProcess true ∧ finderRemoval true false false ∧
    ¬finderRemoval false true true ∧ finderRemoval false true false ∧
    withdrawAfter false false false ∧ ¬withdrawAfter false true false ∧
    ¬withdrawAfter true false false ∧ withdrawAfter true true true := by decide

abbrev absencePath (properNotice absent continued : Bool) := properNotice ∧ absent ∧ continued = false
abbrev factEvidence (disclosed response : Bool) := disclosed ∧ response
abbrev arbitrationReopen (extraordinary rebuttal : Bool) := extraordinary ∧ rebuttal

--@ 14024 14026 14043 14046 | 两程序缺席推进要核通知和延期，查实方自行取得证据须披露和留答复，仲裁重开另需非常情形且容反驳 | 查实已书面通知双方及机关，仲裁提前合理通知且缺席已经调查，不以缺席直接判败
theorem missingParty :
    absencePath true true false ∧ ¬absencePath true true true ∧ ¬absencePath false true false ∧
    ¬factEvidence true false ∧ factEvidence true true ∧
    ¬arbitrationReopen false true ∧ arbitrationReopen true true := by decide

abbrev finderContinues (served agreed : Bool) := served = false ∨ agreed
abbrev staffOption (received unsettled : Bool) := received ∧ unsettled
abbrev notifySettlement (mediatedByFinder settled : Bool) := mediatedByFinder ∧ settled
abbrev exhaustedCert (asked exhausted : Bool) := asked ∧ exhausted

--@ 14025 14028 14029 14031 | 报告及澄清送达后未合意则查实人止职，未决仍可另派调解员；达成和解须报，程序完成证明另需请求及认定穷尽 | 完成证明任一方可请，和解指查实人促成，未决本身不等于穷尽
theorem postReport :
    ¬finderContinues true false ∧ finderContinues true true ∧ staffOption true true ∧
    notifySettlement true true ∧ ¬exhaustedCert true false ∧ exhaustedCert true true := by decide

abbrev clarifyFinder (d : Nat) := d ≤ 7
abbrev correctAward (d : Nat) (plainError formOnly extended served : Bool) :=
  (plainError ∨ formOnly) ∧ (d ≤ 14 ∨ extended) ∧ served
abbrev publicAward (issued : Bool) := issued = true
abbrev publishAward (objection : Bool) (d : Nat) := ¬(objection ∧ d ≤ 30)

--@ 14027 14047 14048 | 查实建议与仲裁计算显误的申请天数相差八至十四日；三十日内书面反对可阻出版但不能阻公众查阅裁决 | 分别自报告日及收裁决日起，同一经过天数，无延期，单方更正已同时送达，查实请求已抄送；出版另自裁决日起
theorem reportAndAward (d : Nat) :
    ((correctAward d true false false true ∧ ¬clarifyFinder d) ↔ 8 ≤ d ∧ d ≤ 14) ∧
    ¬correctAward 7 true false false false ∧ publicAward true ∧
    ¬publishAward true 30 ∧ publishAward true 31 := by
  simp [correctAward, clarifyFinder, publicAward, publishAward]
  omega

abbrev externalArbitrator (required : Bool) := required = true
abbrev dailyBill (days rate expense : Nat) := days * rate + expense
abbrev halfBill (total share : Nat) := 2 * share = total

--@ 14030 14049 | 协议指定外部仲裁员时应从名单任命并移用查实计费，两个计费日加通常必要开支的默认均摊 | 含一个不足整日，日费取备案履历，金额为假设单位，无其他协议，申请费另计
theorem externalFee (rate e : Nat) :
    externalArbitrator true ∧ halfBill (dailyBill 2 rate (2*e)) (rate+e) ∧
    ¬halfBill (dailyBill 2 rate (2*e)) (rate+e+1) := by
  simp only [externalArbitrator, halfBill, dailyBill, true_and]
  omega

abbrev interestArbitration (joint written : Bool) := joint ∧ written
abbrev grievanceArbitration (covered tribunal petition statedService : Bool) :=
  covered ∧ tribunal ∧ petition ∧ statedService
abbrev preventive (submitted interpretation : Bool) := submitted ∧ interpretation
abbrev driverMediation (finalOrder org companies : Bool) := finalOrder ∧ org ∧ companies
abbrev driverArb (finalOrder org companies authorized : Bool) :=
  finalOrder ∧ (org ∨ companies) ∧ authorized

--@ 14032 14034 14036 14040 14041 14062 | 联合利益仲裁、可先行预防性调解与单方申诉仲裁入口有别；司机终局决定后单方可依约求仲裁但不足以走联合调解 | 普通申诉发生在协议有效期，机关已获选，单方已送达且明载才不暂停，司机限终局决定相关争议
theorem mediationConsent (org companies : Bool) :
    ¬interestArbitration false true ∧ preventive true true ∧
    grievanceArbitration true true true true ∧ ¬grievanceArbitration true true true false ∧
    ((driverArb true org companies true ∧ ¬driverMediation true org companies) ↔ org ≠ companies) ∧
    ¬driverArb true true true false := by cases org <;> cases companies <;> decide

abbrev dualRole (writtenBoth : Bool) := writtenBoth = true
abbrev arbitrationDateMoves (both : Bool) := both = true
abbrev compromiseExcluded (fromMediation inArbitration : Bool) := fromMediation ∧ inArbitration
abbrev arbitrationSubpoena (lead : Nat) (defective : Bool) := 5 ≤ lead ∧ defective = false
abbrev challengeWrit (elapsed : Nat) (byAppearance : Bool) := elapsed ≤ 5 ∧ byAppearance

--@ 14038 14039 14044 | 书面同意兼任不自动延期或使调解和解建议可采，证人挑战须同时满足送达后五日和不晚于到场时 | 申诉调解接申诉仲裁，传票另有提前五日和合法性门槛，未认定传票能迫使调解员披露
theorem subpoenaLimits :
    dualRole true ∧ ¬arbitrationDateMoves false ∧ compromiseExcluded true true ∧
    arbitrationSubpoena 5 false ∧ ¬arbitrationSubpoena 4 false ∧
    challengeWrit 5 true ∧ ¬challengeWrit 5 false ∧ ¬challengeWrit 6 true := by decide

abbrev firstVote (count shareNumer shareDen : Nat) :=
  2 ≤ count ∧ 4 * shareDen ≤ 5 * shareNumer
abbrev ratifies (trips yes turnout : Nat) := 100 ≤ trips ∧ turnout < 2*yes
abbrev contestBar (anotherAtFive withinSix election : Bool) :=
  anotherAtFive ∧ withinSix ∧ election = false

--@ 35426 35429 35430 | 过中位数、能参加建议表决、平台同意是三种筛选；已有其他组织获五个百分点认定六个月内还须检查选举屏障 | 无行业协会，平台市场份额取前两季直接签约骑次，司机表决资格取上季，五个百分点已认定，示例无弃权
theorem distinctElectorates :
    aboveMedian 90 80 ∧ ¬ratifies 90 6 10 ∧
    ¬aboveMedian 110 110 ∧ ratifies 110 6 10 ∧
    ¬firstVote 1 90 100 ∧ firstVote 2 80 100 ∧ ¬firstVote 2 79 100 ∧
    contestBar true true false ∧ ¬contestBar true true true := by decide

abbrev driverConference (attemptCoercion : Bool) := attemptCoercion = false
abbrev applyDriverPriority (conflict150A : Bool) := conflict150A = true
abbrev preservedEnactment (state moreProtective : Bool) := state ∧ moreProtective
abbrev separateArbitratorReview (challengeSecretary : Bool) := challengeSecretary = true
abbrev possibleReversal (specialOrder arbitrary : Bool) := specialOrder → arbitrary = true

--@ 35427 35432 35424 | 司机有直接协商空间但平台不得借协商胁迫，150A发生冲突适用专门优先规则，其他更保护性州法仍获保留 | 保留条款限州立法，两个情境各自测试，若150A本身提供更强保护未消解位阶交叉
theorem directConference :
    driverConference false ∧ ¬driverConference true ∧
    applyDriverPriority true ∧ ¬applyDriverPriority false ∧
    preservedEnactment true true ∧ ¬preservedEnactment false true := by decide

--@ 35433 | 部长终局令和特定代表权终局令撤销须恣意专断认定，不得单独请求审查本章仲裁判断 | 仅建模必要条件，仲裁判断须在挑战部长终局令程序中提出，不保证可撤销
theorem reviewChannels :
    ¬possibleReversal true false ∧ possibleReversal true true ∧
    ¬separateArbitratorReview false ∧ separateArbitratorReview true := by decide

abbrev faultyEvidence (support against : Nat) := 4*support ≥ 100 ∧ 4*against ≥ 100

--@ 35429 14058 | 固定100人、40名有效指定申请组织，恰25名支持竞争组织或恰25名反对任何组织两种单支证据都须选举 | 取互不重叠人群，均在七日窗口，排除禁期及其他异议；数字是假设，合取仅作错误实现
theorem driverSingleBranches :
    forcedBallot 40 100 25 0 ∧ forcedBallot 40 100 0 25 ∧
    ¬faultyEvidence 25 0 ∧ ¬faultyEvidence 0 25 ∧
    ¬forcedBallot 40 100 24 24 ∧
    forcedBallot 40 100 25 25 ∧ faultyEvidence 25 25 := by decide

abbrev timelyReport (days : Nat) := days ≤ 30
abbrev secretLabor (criminal asMediator : Bool) := criminal = false ∧ asMediator
abbrev immediateLaborNotice (known serious occurred : Bool) := known ∧ (serious ∨ occurred)
abbrev restoreAds (papers days : Nat) (heard normal : Bool) :=
  3 ≤ papers ∧ 3 ≤ days ∧ heard ∧ normal

--@ 35353 35354 | 严重罢工威胁已触发地方通知义务，争议后解除广告限制还需恢复正常认定及双三门槛 | 雇主申请，公告为本州不同日报，已另寄可知地址且勤勉通知，两项门槛是完整听证的必要条件
theorem strikeNotices (papers days : Nat) :
    immediateLaborNotice true true false ∧ ¬immediateLaborNotice false true true ∧
    (¬restoreAds papers days true true ↔ papers < 3 ∨ days < 3) ∧
    ¬restoreAds 3 3 true false := by
  simp [immediateLaborNotice, restoreAds]
  omega

abbrev chooseFee (mediation publicSector waived : Bool) :=
  if waived then 0 else if mediation then 150 else if publicSector then 600 else 1200
abbrev feeShare (mediation publicSector waived : Bool) :=
  chooseFee mediation publicSector waived / 2

--@ 35356 14041 | 单方提请申诉仲裁不使提交方独担申请费，按章内基值各半，调解另档且可豁免 | 无更高费率，货币美元，演示法定基值不报现时收费，资格和送达另查
theorem splitFiling :
    feeShare false true false = 300 ∧ feeShare false false false = 600 ∧
    feeShare true false false = 75 ∧ feeShare false false true = 0 := by decide

abbrev expertPayment (days daily travel : Nat) := days * min daily 30 + travel
abbrev localArbPay (days : Nat) := min 50 (days * 15)
abbrev announce (expert actedNotice : Bool) := expert → actedNotice = true
abbrev localDecision (days : Nat) := days ≤ 10
abbrev witnessPaid (travel attendance : Nat) (signedWriting : Bool) :=
  if signedWriting then travel + attendance else 0

--@ 35357 35358 35359 | 地方仲裁实际四日即触及每案50元上限，州方专家另计每日30上限及旅费，曾参与须给终议通知，证人另须书证出席旅程 | 地方已有书面批准，决定在听证结束十日内，书面证明仅作证人付款触发
theorem localBoard (days : Nat) :
    (localArbPay days = 50 ↔ 4 ≤ days) ∧
    expertPayment 4 30 10 = 130 ∧ ¬announce true false ∧ localDecision 10 ∧
    ¬localDecision 11 ∧ witnessPaid 10 20 true = 30 := by
  simp [localArbPay, expertPayment, announce, localDecision, witnessPaid]
  omega

abbrev commissionReport (hearing report : Nat) (reviewed : Bool) :=
  timelyReport hearing ∧ timelyReport report ∧ reviewed

--@ 35352 | 立法委员会须三十日内听证并出报告，董事会须考虑报告，不以完全采纳为条件 | 已完成转介，均自提交起算，定稿须另行送交
theorem legislativeReferral (d : Nat) :
    (commissionReport 30 d true ↔ d ≤ 30) ∧ ¬commissionReport 31 29 true ∧
    ¬commissionReport 29 30 false := by simp [commissionReport, timelyReport]

--@ 35350 14015 14035 | 以调解人身份取得的劳动争议信息在非刑事仲裁程序享不被强制披露保护，刑事程序排除 | 排除本章保护不等于要求披露，仲裁员仅在调解职能内
theorem criminalCarveout :
    secretLabor false true ∧ ¬secretLabor true true ∧
    noncompellable false true false true ∧ ¬noncompellable false false false true := by decide

abbrev domesticWorker (age hours : Nat) := 17 < age ∧ 16 ≤ hours
abbrev protectedDomestic (age hours : Nat) (coerce : Bool) := domesticWorker age hours ∧ coerce
abbrev reprisalInference (scope : Prop) (known inQuarter : Bool) := scope ∧ known ∧ inQuarter

--@ 35364 35365 35366 35367 | 私宅家务通常排除，但成年每周十六小时起限列举条款纳入，自组受胁迫可投诉，已知投诉后三个月内解雇有可反驳推定 | 使用已满周岁，非本人亲属雇主，§4(1)胁迫及投诉事实固定，三个月不换算九十日，未泛化到整章
theorem domesticThreshold (age hrs : Nat) :
    (reprisalInference (protectedDomestic age hrs true) true true ↔ 18 ≤ age ∧ 16 ≤ hrs) ∧
    ¬reprisalInference (protectedDomestic 18 16 true) false true ∧
    ¬reprisalInference (protectedDomestic 18 16 true) true false := by
  simp [reprisalInference, protectedDomestic, domesticWorker]
  omega

abbrev farmUnit (permanentNonfamily : Nat) (employerUnit : Bool) :=
  4 < permanentNonfamily ∧ employerUnit
abbrev recognized (votes size : Nat) := size < 2*votes
abbrev refuseUnfair (exclusive recognizedByEmployer refused : Bool) :=
  exclusive ∧ recognizedByEmployer ∧ refused

--@ 35364 35369 35371 35372 | 农业五名长期非亲属雇员启动整雇主单位规则，过半选定与雇主承认后组织拒谈责任区分 | 不触及获官方批准的季节协议，五名均为合格投票人，拒谈限已被雇主承认的专属代表
theorem agriculturalUnit :
    ¬farmUnit 4 true ∧ farmUnit 5 true ∧ ¬farmUnit 5 false ∧ recognized 3 5 ∧
    refuseUnfair true true true ∧ ¬refuseUnfair true false true := by decide

abbrev strikeCarve (illegalAim institutional : Bool) := illegalAim ∨ institutional
abbrev nurseRemedy (unsettled publicOwned contracted suppliesClause : Bool) :=
  unsettled ∧ publicOwned = false ∧ ¬(contracted ∧ suppliesClause)

--@ 35368 35370 35379 35380 | 罢工权保留排除强使实施不公平行为和特定护理机构罢工，私立护理争议在没有适用仲裁条款时仍有法定仲裁入口 | 假设州劳动关系法适用，排除联邦优先问题，专属代表和合理协商已具备，公有且公营设施排除
theorem careDispute :
    strikeCarve true false ∧ strikeCarve false true ∧ ¬strikeCarve false false ∧
    nurseRemedy true false false false ∧ nurseRemedy true false true false ∧
    ¬nurseRemedy true false true true ∧ ¬nurseRemedy true true false false := by decide

abbrev unionComplaint (eligible properGround request : Bool) (days : Nat) :=
  eligible ∧ properGround ∧ request ∧ days ≤ 15
abbrev unionReview (finalOrder aggrieved : Bool) := finalOrder ∧ aggrieved
abbrev maintainDues (discipline charge review : Bool) := discipline ∨ charge ∨ review

--@ 35374 35375 35376 14009 | 强制入会下不公拒绝且工会要求解雇者须十五日内控告，最终许可或拒绝救济的命令可申请复核，复核中仍续缴正常费用 | 有资格，非职务违法或欠费，已由工会通知，私部且无上位法障碍
theorem memberProcedure :
    unionComplaint true true true 15 ∧ ¬unionComplaint true false true 15 ∧
    ¬unionComplaint true true true 16 ∧ unionReview true true ∧
    ¬unionReview false true ∧ maintainDues false false true := by decide

abbrev copyAuthority (reasonable related : Bool) := reasonable ∧ related
abbrev laborPenalty (willful onDuty : Bool) (fine years : Nat) :=
  willful ∧ onDuty ∧ fine ≤ 5000 ∧ years ≤ 1

--@ 35377 35378 35411 | 调查复制权受合理时间和关联性限制，故意妨阻私部委员或公部调解员履职均容许罚金与监禁并用 | 两个法域分别测试，妨阻已成立，金额美元，监禁以整年上限比较
theorem obstruction :
    copyAuthority true true ∧ ¬copyAuthority true false ∧
    laborPenalty true true 5000 1 ∧ ¬laborPenalty true true 5001 1 ∧
    ¬laborPenalty false true 5000 1 := by decide

abbrev employee150B (disputeStopped replaced : Bool) := disputeStopped ∧ replaced = false
abbrev notifyGovernor (employee : Prop) (rail unsettled imminent : Bool) :=
  employee ∧ rail = false ∧ unsettled ∧ imminent
abbrev emergency (danger unresolved unavailable : Bool) :=
  danger ∧ (unresolved ∨ unavailable)
abbrev publicInjunction (state governorDirected : Bool) := state ∧ governorDirected
abbrev moderatorPay (days expenses : Nat) := 50*days + expenses

--@ 35382 35383 35387 | 因劳动争议停工且未找到实质同等常职者仍属雇员，迫切威胁基本供应中断时须上报；铁路法保护者例外 | 私部、部长已认定协商未果且有重大威胁，铁路法管辖且保护须兼具，员工测试仅停工延续支
theorem essentialScope (rail equivalent : Bool) :
    notifyGovernor (employee150B true equivalent) rail true true ↔
    equivalent = false ∧ rail = false := by simp [notifyGovernor, employee150B]

--@ 35383 35384 35385 35388 | 政府介入可指定中立调解主持人，紧急状态不要求事先程序已尝试而失败，无法适用也是入口；禁令另须州长指令 | §3已认定并公告公共利益及危险，§4有现实或迫切中断危及社区，§5不含§4(c)；费用用指定主持人两日加合规开支
theorem emergencyRoutes :
    emergency true false true ∧ emergency true true false ∧ ¬emergency true false false ∧
    ¬publicInjunction true false ∧ ¬publicInjunction false true ∧
    publicInjunction true true ∧ moderatorPay 2 12 = 112 := by decide

abbrev writtenArb (written revoked : Bool) := written ∧ revoked = false
abbrev directArb (agreement : Prop) (deemed inScope delegated : Bool) :=
  (agreement ∨ deemed) ∧ (inScope ∨ delegated)

--@ 35380 35389 35397 | 有效书面条款在范围内可请求强制仲裁，约定把条款解释交仲裁时不能单凭该范围争议拒绝；护理争议有拟制路径 | 私立合格机构、未达成约定且履行合理协商；申请法院已认定协议存在或依法拟制，不以实体胜诉为门槛
theorem deemedArbitration :
    directArb (writtenArb true false) false true false ∧
    directArb (writtenArb true false) false false true ∧
    ¬directArb (writtenArb false false) false true false ∧
    directArb (writtenArb false false) true true false ∧
    ¬directArb (writtenArb true true) false true false := by decide

abbrev candidatesAfter (a b shared : Nat) := 5 + shared - (a+b)
abbrev arbitratorMajority (support total : Nat) := total < 2 * support
abbrev signedAward (support signers total : Nat) :=
  arbitratorMajority support total ∧ signers = support

--@ 35398 35399 35402 | 约定选任方法失灵后法院五人名单双方各删两人至少余一；三人庭过半与同意裁决者签字是两项要求 | 删除重合人数为输入，双方均用满，无相反协议，书面裁决，法院选任与三人庭为两个场景
theorem arbitratorNumbers (overlap : Nat) (h : overlap ≤ 2) :
    1 ≤ candidatesAfter 2 2 overlap ∧ candidatesAfter 2 2 overlap ≤ 3 ∧
    signedAward 2 2 3 ∧ ¬signedAward 2 1 3 ∧ ¬signedAward 1 1 3 := by
  simp [candidatesAfter, signedAward, arbitratorMajority]
  omega

abbrev noticeSatisfied (lead : Nat) (appears : Bool) := 5 ≤ lead ∨ appears
abbrev counselRight (priorWaiver atProceeding : Bool) := atProceeding ∨ priorWaiver = false
abbrev awardCosts (ordinary counsel : Nat) (agreed : Bool) :=
  if agreed then ordinary + counsel else ordinary

--@ 35400 35401 35404 | 出庭可免五日前通知异议，事先放弃律师不能取消出庭代理权，裁决默认分配的开支排除律师费 | 无相反程序条款，通知书面合规，费用比较仅显式纳入与无约定两种
theorem waiverContrasts (ordinary legal : Nat) (h : 0 < legal) :
    noticeSatisfied 4 true ∧ ¬noticeSatisfied 4 false ∧ counselRight true true ∧
    awardCosts ordinary legal false < awardCosts ordinary legal true := by
  simp [noticeSatisfied, counselRight, awardCosts, h]

abbrev statutoryCorrection (elapsed : Nat) (figures formal : Bool) :=
  elapsed ≤ 10 ∧ (figures ∨ formal)
abbrev courtCorrection (elapsed : Nat) (figures formal outside spared : Bool) :=
  elapsed ≤ 30 ∧ (figures ∨ formal ∨ (outside ∧ spared))
abbrev vacateTimely (delivery discovery : Nat) (fraud : Bool) :=
  (if fraud then discovery else delivery) ≤ 30

--@ 35403 35392 14047 | 同一显算错误自交付起，仲裁员法定十日与部门规章十四日表面差域为十一至十四日，法院三十日另计 | 假定送达和收件同日，无延期或在院案，分别检测文本，不主张规章延长成文法或能获更正
theorem correctionClocks (d : Nat) :
    ((correctAward d true false false true ∧ ¬statutoryCorrection d true false) ↔
      11 ≤ d ∧ d ≤ 14) ∧
    courtCorrection 30 false false true true ∧ ¬courtCorrection 30 false false true false := by
  simp [correctAward, statutoryCorrection, courtCorrection]
  omega

abbrev shallConfirm (timelyGrounds : Bool) := timelyGrounds = false
abbrev enterJudgment (confirm modify correct : Bool) := confirm ∨ modify ∨ correct
abbrev appealVacated (vacated rehearing : Bool) := vacated ∧ rehearing = false

--@ 35390 35391 35392 35393 35396 | 欺诈撤销以实际或应知起算三十日，可能在法院算误更正已逾期时仍及时；未及时提出理由须确认，撤销后命重审不在该项上诉清单 | 已申请，交付后45日、知悉或应知后15日，判决另行可上诉，未判断欺诈成立
theorem lateDiscovery :
    vacateTimely 45 15 true ∧ ¬vacateTimely 45 15 false ∧
    ¬courtCorrection 45 true false false false ∧ shallConfirm false ∧
    enterJudgment true false false ∧ enterJudgment false true false ∧
    appealVacated true false ∧ ¬appealVacated true true := by decide

abbrev firstVenue (covered : Nat) (suffolk : Bool) := 2 ≤ covered ∨ suffolk
abbrev venueTransfer (suffolk motion substantial : Bool) := suffolk ∧ motion ∧ substantial

--@ 35395 | 首次申请仅一名受覆盖雇员工作地仍可选萨福克，移转另需利害关系人动议和实质人数工作地 | 县高院，未及法院另有指示的后续申请
theorem venueException (n : Nat) :
    (firstVenue n true ∧ ¬firstVenue n false ↔ n < 2) ∧
    ¬venueTransfer true false true ∧ venueTransfer true true true := by simp [firstVenue, venueTransfer]

abbrev managerGround (policy bargaining appellate : Bool) := policy ∨ bargaining ∨ appellate
abbrev confidentialGround (direct confidential : Bool) := direct ∧ confidential
abbrev exclusionCandidate (uniformSubordinate : Bool) (grounds : Prop) :=
  uniformSubordinate = false ∧ grounds
abbrev professionalConsent (favor professionals : Nat) := professionals < 2*favor

--@ 35405 35413 | 公营协商管理门槛有三支，机密人员须直接机密协助，消防制服下属另有分类禁令；混合单位须专业组过半同意 | 管理分支均含实质性等定性要求，仅为排除候选，无其他排除身份，专业表决另例
theorem protectedClassification :
    exclusionCandidate false (managerGround false true false) ∧
    ¬exclusionCandidate true (managerGround false true false) ∧
    ¬confidentialGround false true ∧ confidentialGround true true ∧
    ¬professionalConsent 5 10 ∧ professionalConsent 6 10 := by decide

abbrev organizing (lawful mutualAidPurpose bargaining : Bool) := lawful ∧ (mutualAidPurpose ∨ bargaining)
abbrev publicCoercion (protectedAction : Prop) (coerced : Bool) := protectedAction ∧ coerced
abbrev petitionStrike (now imminent : Bool) := now ∨ imminent
abbrev prohibitedAction (direct induced encouraged condoned : Bool) :=
  direct ∨ induced ∨ encouraged ∨ condoned

--@ 35412 35406 35421 | 合法互助集体活动不要求同时为了谈判，机关胁迫可构成禁止行为；鼓励公职罢工另受禁，临近罢工雇主即须申请调查 | 劳动法覆盖公职雇员，罢工定性外给，不把合法互助归为罢工
theorem publicAction :
    publicCoercion (organizing true true false) true ∧
    ¬publicCoercion (organizing false true true) true ∧
    prohibitedAction false false true false ∧ petitionStrike false true := by decide

abbrev grievanceWithoutUnion (opportunity consistent : Bool) := opportunity ∧ consistent
abbrev orientation (days duration : Nat) (charged : Bool) :=
  days ≤ 10 ∧ 30 ≤ duration ∧ charged = false
abbrev contactClock (school : Bool) (accept hire send : Nat) :=
  send ≤ (if school then accept else hire) + 10

--@ 35414 35415 35416 | 获多数指定可承认专属代表，个别申诉须给其到场机会而非强制出席，学校新聘资料从接受日计而会面从入职计 | 已获承认，无冲突调整，会面按日历日且不得扣薪假，其他员工资料从入职日计
theorem schoolContact :
    recognized 6 10 ∧ ¬recognized 5 10 ∧ grievanceWithoutUnion true true ∧
    ¬grievanceWithoutUnion false true ∧ orientation 10 30 false ∧
    ¬orientation 10 29 false ∧ ¬orientation 10 30 true ∧
    ¬contactClock true 0 5 11 ∧ contactClock false 0 5 11 := by decide

abbrev listEntry (name serviceOfficer date affiliations : Bool) :=
  name ∧ serviceOfficer ∧ date ∧ affiliations
abbrev unionOperation (president secretary : Bool) := president ∧ secretary
abbrev distributeToMembers (days : Nat) := days ≤ 90

--@ 35409 35410 13982 | 工会入列资料不能替代运营双签，年终后六十一至九十日可能及时向会员提供报表却迟报机关 | 仅会员取得年度财报，财年同一截止日，两份电子表同日送机关，无变更或延长
theorem unionReportingDifference (d : Nat) :
    listEntry true true true true ∧ ¬unionOperation true false ∧
    ((distributeToMembers d ∧ ¬reportingUnion d 0 false true) ↔ 61 ≤ d ∧ d ≤ 90) := by
  simp [listEntry, unionOperation, distributeToMembers, reportingUnion]
  omega

abbrev agreementTerm (years : Nat) := years ≤ 3
abbrev termsContinue (negotiated successor : Bool) := negotiated ∧ successor = false
abbrev orderArbitration (hasProcedure request : Bool) := hasProcedure = false ∧ request
abbrev grievanceExclusive (dismissal selected : Bool) := dismissal ∧ selected
abbrev impasseBySilence (notified delivery : Nat) := delivery + 10 < notified
abbrev mediatorAppointment (days : Nat) (alternative : Bool) := days ≤ 5 ∨ alternative

--@ 35418 35419 35420 | 三年约满可依延续条款维持原条件，适用程序下选择仲裁解决解雇争议具排他性；谈判十日未通知视为僵局，认定后五日任命或另选调解员 | 新约尚未自愿达成，缺程序时机关可依请求下令，僵局时钟从收到合格请求而非期满起计
theorem continuedAgreement :
    agreementTerm 3 ∧ ¬agreementTerm 4 ∧ termsContinue true false ∧
    ¬termsContinue true true ∧ grievanceExclusive true true ∧
    orderArbitration false true ∧ ¬orderArbitration true true ∧
    impasseBySilence 11 0 ∧ ¬impasseBySilence 10 0 ∧
    ¬mediatorAppointment 6 false ∧ mediatorAppointment 6 true := by decide

/- Historical service-fee procedure. The last guard is external federal law,
   not a purported affirmative source of authority for collecting any fee. -/
abbrev oldServiceClock (hired effective today : Nat) :=
  max hired effective + 30 ≤ today
abbrev oldRatification (executed : Bool) (yes valid : Nat) := executed ∧ valid < 2*yes
abbrev oldDemand (written terms copy reports : Bool) := written ∧ terms ∧ copy ∧ reports
abbrev janusGate (publicNonmember affirmative : Bool) := publicNonmember → affirmative = true

--@ 35408 13986 13987 13989 14000 | 历史公职代理费以入职和协议生效较晚者后第三十日为界，投票和书面要求合规仍不替代现行个人同意 | 2016年17章限150E第12条；Janus后无积极同意的公职非会员不能强收，模型未从积极同意推出足够授权
theorem janusGuard (hired effective day : Nat) :
    (oldServiceClock hired effective day ↔ hired + 30 ≤ day ∧ effective + 30 ≤ day) ∧
    oldRatification true 6 10 ∧ ¬oldRatification true 5 10 ∧
    oldDemand true true true true ∧ ¬oldDemand true true false true ∧
    ¬janusGate true false := by
  simp [oldServiceClock, oldRatification, oldDemand, janusGate]
  omega

inductive DisputeKind where
  | amount | validity
  deriving DecidableEq
abbrev oldCharge (timely good : Bool) := timely ∨ good
abbrev feeDefect (kind : DisputeKind) (political ratified demand : Bool) :=
  match kind with
  | .amount => political = true
  | .validity => ¬(ratified ∧ demand)
abbrev proofByAgent (kind : DisputeKind) := kind = .amount

--@ 13988 13990 13999 | 历史费额含竞选支出即有金额问题，形式表决和催缴合法仍可质疑，金额与有效性的证明承担者相反 | 2016年机制，六个月自书面要求起，优势证据；金额由组织证成许可，程序缺陷由控告人证明；不复活强制收费
theorem historicalBurden :
    feeDefect .amount true true true ∧ ¬feeDefect .validity true true true ∧
    proofByAgent .amount ∧ ¬proofByAgent .validity ∧
    ¬oldCharge false false ∧ oldCharge false true := by decide

abbrev escrowBalance (fee settled : Nat) := fee - settled
abbrev historicDeferral (escrow books neutral costsPaid : Bool) :=
  escrow ∧ books ∧ neutral ∧ costsPaid
abbrev noSanction (paid pending required escrow : Bool) :=
  paid ∨ (pending ∧ (required → escrow = true))

--@ 13991 13992 14000 | 历史部分和解只托管争议余额，暂交退款程序仍查中立裁决和费用负担，已付款或提出异议并满足托管可以阻却处分 | 2016年文本程序，付款早于处分决定，未决含相关司法上诉，其他移送条件已齐，不作现行处分依据
theorem historicalEscrow (q paid : Nat) (h : paid ≤ q) :
    escrowBalance q paid + paid = q ∧ historicDeferral true true true true ∧
    ¬historicDeferral true true false true ∧ noSanction false true true true ∧
    noSanction true false true false ∧ noSanction false true false false := by
  simp [escrowBalance, historicDeferral, noSanction]
  omega

abbrev historicReferral (invalid disputed efforts : Bool) := (invalid ∨ disputed) ∧ efforts
abbrev earlyWithdrawal (complaintIssued : Bool) := complaintIssued = false
abbrev hearingBooks (byInvestigation : Bool) (lead : Nat) := byInvestigation ∧ 7 ≤ lead
abbrev recordOnReview (onRecord necessary requested : Bool) := (onRecord ∧ necessary) ∨ requested

--@ 13993 13994 13995 13997 13998 13945 | 历史金额争议调查须出账册，听证前应请求另有七日要求，正式申诉后控告人不能套用先前撤回权；复核卷按需移入 | 2016年机制，已尽合理解决努力，按需部分仅指原卷证据，决定及补充陈述另计
theorem historicalHearing :
    historicReferral false true true ∧ ¬earlyWithdrawal true ∧
    ¬hearingBooks true 6 ∧ ¬hearingBooks false 7 ∧ hearingBooks true 7 ∧
    ¬recordOnReview true false false ∧ recordOnReview true false true := by decide

abbrev childFacility (year age visitOne visitTwo annualHours : Nat) :=
  year < 1978 ∧ age < 6 ∧ 3 ≤ visitOne ∧ 3 ≤ visitTwo ∧
  6 ≤ visitOne + visitTwo ∧ 60 ≤ annualHours
abbrev renovationScope (paid housing : Bool) (facility : Prop) := paid ∧ (housing ∨ facility)
abbrev specialWaiver (impossible hardship safe written : Bool) :=
  (impossible ∨ hardship) ∧ safe ∧ written

--@ 13788 13789 | 同一幼儿两日合计满六小时不等于每天三小时；有偿非住宅在两日各三小时且年满六十小时可达场所线 | 1977年建、幼儿五岁、同一周恰两次不同日且其余周未达周条件，小时取整数，未计特定公用区
theorem childVisits (a b : Nat) (h : a + b = 6) :
    renovationScope true false (childFacility 1977 5 a b 60) ↔ a = 3 ∧ b = 3 := by
  simp [renovationScope, childFacility]
  omega

--@ 13788 13864 | 含铅装修及石棉规章的例外申请分别有无法遵守或过度负担两支，但都不得减损保护且须完整书面申请 | 只判定授权门槛，不替代主管裁量或免除其他法要求
theorem exceptionRequirements (impossible hardship : Bool) :
    (specialWaiver impossible hardship true true ↔ impossible ∨ hardship) ∧
    ¬specialWaiver impossible hardship false true ∧
    ¬specialWaiver impossible hardship true false := by simp [specialWaiver]

abbrev contractorTrigger (advertised : Bool) (scope total : Nat) :=
  advertised ∨ total < 2*scope
abbrev moderateOnly (renovationLicense trainedSupervisor otherwiseCompliant : Bool) :=
  renovationLicense ∧ trainedSupervisor ∧ otherwiseCompliant
abbrev workerCompliance (age : Nat) (trained currentCertificate : Bool) :=
  18 ≤ age ∧ (trained ∨ currentCertificate)

--@ 13790 13793 13798 | 承包业务广告可独立触发，投标列举项须除铅价值过半；中危专做替代牌照有监督条件，装修工免个人证仍受培训和年龄限制 | 未列举的业务另查；承包例外不及其他业务，工人只作受规章覆盖的有偿装修，当前证为列明培训证
theorem workCredentials :
    contractorTrigger true 0 100 ∧ ¬contractorTrigger false 50 100 ∧
    contractorTrigger false 51 100 ∧ moderateOnly true true true ∧
    ¬moderateOnly true false true ∧ workerCompliance 18 false true ∧
    ¬workerCompliance 17 true true ∧ ¬workerCompliance 18 false false := by decide

abbrev approveTraining (sponsored equivalent : Bool) := sponsored ∧ equivalent
abbrev supervisorApplication (age score : Nat) (training : Prop) :=
  18 ≤ age ∧ 70 ≤ score ∧ training
abbrev incompleteLoss (elapsed : Nat) (missing : Bool) := missing ∧ 60 < elapsed

--@ 13792 13795 | 主管准入的外州培训要认可来源及实质等效，年满十八仍须考试七成；漏件经书面通知超过六十日不处理且没收费 | 测试主管而非普通工人，来源含州或EPA认可，实质等效由主管定，其他申请材料固定
theorem leadEligibility :
    supervisorApplication 18 70 (approveTraining true true) ∧
    ¬supervisorApplication 18 70 (approveTraining true false) ∧
    ¬supervisorApplication 18 69 (approveTraining true true) ∧
    ¬incompleteLoss 60 true ∧ incompleteLoss 61 true ∧ ¬incompleteLoss 61 false := by decide

abbrev coverageFile (employees insurance selfPlan binder sworn : Bool) :=
  ((insurance ∨ selfPlan) ∧ binder) ∨ (employees = false ∧ sworn)
abbrev renewalRecommendation (before : Nat) := 30 ≤ before
abbrev analyticalPortal (lead : Nat) := 14 ≤ lead ∧ lead ≤ 30

--@ 13794 13869 13870 | 除铅培训、石棉分析和咨询的工伤证明各容许保障文件或经公证无雇员声明，确有雇员时不能用空声明代替 | 文件为保单证明或承保函且覆盖申请事项，自保获州认可；其他申报和独立合规证明另行要求
theorem providerCoverage (employees : Bool) :
    (coverageFile employees false false false true ↔ employees = false) ∧
    coverageFile employees false true true false ∧ coverageFile employees true false true false ∧
    ¬coverageFile employees true false false false := by simp [coverageFile]

--@ 13869 13870 | 石棉分析服务线上续证同时满足一般建议和强制收件窗口恰在提前三十日；咨询服务的一般建议未载同一线上窗口 | 提交即收到，取距到期日天数。一般建议未达不等于拒绝；仅比较两段明文
theorem portalIntersection (d : Nat) :
    ((renewalRecommendation d ∧ analyticalPortal d) ↔ d = 30) ∧
    ((analyticalPortal d ∧ ¬renewalRecommendation d) ↔ 14 ≤ d ∧ d < 30) ∧
    (renewalRecommendation 31 ∧ ¬analyticalPortal 31) := by
  unfold renewalRecommendation analyticalPortal
  omega

abbrev givePhysicianCopy (working : Nat) := working ≤ 2
abbrev produceRecords (outOfState notarized original : Bool) (days : Nat) :=
  outOfState ∧ (notarized ∨ original) ∧ days ≤ 5
abbrev projectNotice (classOne : Bool) (days business : Nat) :=
  if classOne then 10 ≤ days else 5 ≤ business
abbrev noticePrerequisite (given : Bool) (timing : Prop) := given ∧ timing

--@ 13796 13800 | 医师报告收到两工作日内给本人副本，州外总部按主管要求五营业日内交相关记录或公证副本 | 两项分别起算，后者限22.13(1)(d)(e)，不代替现场存档
theorem separateCopies :
    givePhysicianCopy 2 ∧ ¬givePhysicianCopy 3 ∧
    produceRecords true true false 5 ∧ ¬produceRecords true false false 5 ∧
    ¬produceRecords true false true 6 := by decide

--@ 13797 13799 | 施工前实际通知是必要条件，第一类至少十日与中危至少五营业日不能统一为五营业日 | 合格持牌人，地点及受通知人齐，未走业主自行作业等例外，日和营业日分别输入
theorem noticeClass (elapsed work : Nat) :
    ((noticePrerequisite true (projectNotice false elapsed work) ∧
      ¬noticePrerequisite true (projectNotice true elapsed work)) ↔ 5 ≤ work ∧ elapsed < 10) ∧
    ¬noticePrerequisite false (projectNotice true 10 6) := by simp [noticePrerequisite, projectNotice]

abbrev leadHalt (violation endangered : Bool) := violation ∧ endangered
abbrev summaryLead (emergency willful : Bool) := emergency ∧ willful
abbrev maintainSummary (facts likelihood : Bool) := facts ∧ likelihood
abbrev licenseLeadTime (date filed : Nat) := filed ≤ date + 14
abbrev licenseAsbestosTime (receipt filed : Nat) := filed ≤ receipt + 14

--@ 13801 13802 | 危及住户等主体的违规可立即停工；紧急停证还查故意漠视，听证后维持需事实支持及正式听证可维持的高度可能 | 主管裁量，停工和停证是不同处分，不假定自动并发
theorem twoSanctions :
    leadHalt true true ∧ ¬leadHalt true false ∧ ¬summaryLead true false ∧
    summaryLead true true ∧ ¬maintainSummary true false ∧ maintainSummary true true := by decide

--@ 13802 13879 | 一般许可决定申请听证同为十四日，除铅从通知日而石棉从收悉日，差域为发文后十四日之后且收悉后十四日内 | 两种普通行政许可决定平行演算，书面请求，日历日，无另行规则，非停工令
theorem licensureReceipt (issued received filed : Nat) :
    (licenseAsbestosTime received filed ∧ ¬licenseLeadTime issued filed) ↔
    issued + 14 < filed ∧ filed ≤ received + 14 := by
  unfold licenseAsbestosTime licenseLeadTime
  omega

abbrev reciprocalAsbestos (approved content length : Bool) := approved ∧ content ∧ length
abbrev approvedAdvertisement (approved numbered accurate : Bool) := approved ∧ numbered ∧ accurate
abbrev consultantCross (inspector planner : Bool) := inspector ∨ planner
abbrev adultAsbestos (age : Nat) := 18 ≤ age

--@ 13866 13868 13870 | 培训互认限获认可者及内容时长实质相符；获批后书面宣传需课程号，管理规划师可免另领检查员执照，年龄门槛独立 | 互认仅可考虑，涉及许可及列明课程，不扩展其他跨专业资格
theorem trainingScope :
    reciprocalAsbestos true true true ∧ ¬reciprocalAsbestos true true false ∧
    ¬approvedAdvertisement true false true ∧ ¬approvedAdvertisement false true true ∧
    consultantCross false true ∧ ¬consultantCross false false ∧
    adultAsbestos 18 ∧ ¬adultAsbestos 17 := by decide

abbrev stateMonitoring (publicOrExempt abatement associated maintenance : Bool) :=
  publicOrExempt ∧ (abatement ∨ associated ∨ maintenance)
abbrev schoolNotification (subject afterDate : Bool) (notices : Nat) :=
  (subject ∧ afterDate) → 1 ≤ notices

--@ 13864 13866 13867 13876 | 公共单位不因联邦执法豁免而免州级监测要求；受AHERA约束的学校每学年至少一次告知 | 场景为州有中小学、2020年7月1日后已规划或在办相关活动，监测只判雇主义务不涉及方法
theorem publicSchool :
    stateMonitoring true false false true ∧ stateMonitoring true true false false ∧
    ¬stateMonitoring true false false false ∧ ¬schoolNotification true true 0 ∧
    schoolNotification true true 1 := by decide

abbrev workingDay (weekday holiday : Bool) := weekday ∧ holiday = false
abbrev ordinaryAsbestosNotice (count : Nat) := 10 ≤ count
abbrev emergencyAsbestosNotice (afterWorkDays : Nat) := afterWorkDays ≤ 1
abbrev ownContractorException (ownSite regular supervised trained compliant : Bool) :=
  ownSite ∧ regular ∧ supervised ∧ trained ∧ compliant
abbrev inhouseNotice (ownFacility response : Bool) := ownFacility ∧ response

--@ 13865 13872 13873 | 自用设施承包资格例外不免通知；两周十个平日中若有一假日，则普通提前十工作日条件未达 | 其余条件合格，工作日周一至五扣假；紧急项目依28.09(2)单列一工作日内，不免其他通知
theorem onsiteNotification :
    ownContractorException true true true true true ∧
    ¬ownContractorException true false true true true ∧ inhouseNotice true true ∧
    ordinaryAsbestosNotice (9 + if workingDay true false then 1 else 0) ∧
    ¬ordinaryAsbestosNotice (9 + if workingDay true true then 1 else 0) ∧
    emergencyAsbestosNotice 1 ∧ ¬emergencyAsbestosNotice 2 := by decide

abbrev maintenanceExemption (trained refreshed compliant : Bool) :=
  trained ∧ refreshed ∧ compliant
abbrev keepYears (maintenance pipe : Bool) (elapsed : Nat) :=
  elapsed < if pipe then 2 else if maintenance then 15 else 30
abbrev responseCopies (days : Nat) := days ≤ 10
abbrev relocationCompliance (notice action : Nat) := notice ≤ 30 ∧ action ≤ 60

--@ 13874 13877 13878 | 维护免证要求培训等合规；普通记录与维护记录最低保留期差域为满十五未满三十年，水泥管终检记录另按两年 | 三类独立记录，前二自完成，后自终检；培训排除特列免训路径，书面索取按营业日，迁址另算通知和执行指示
theorem recordMinimums (years : Nat) :
    maintenanceExemption true true true ∧ ¬maintenanceExemption true false true ∧
    ((keepYears false false years ∧ ¬keepYears true false years) ↔ 15 ≤ years ∧ years < 30) ∧
    keepYears false true 1 ∧ ¬keepYears false true 2 ∧
    responseCopies 10 ∧ ¬responseCopies 11 ∧ relocationCompliance 30 60 ∧
    ¬relocationCompliance 31 60 := by
  simp [maintenanceExemption, keepYears, responseCopies, relocationCompliance]
  omega

abbrev closeSite (compromised licensingViolation : Bool) := compromised ∨ licensingViolation
abbrev stopHearingRequest (served days : Nat) := days ≤ served + 10
abbrev penaltyRange (counts total : Nat) :=
  100*counts ≤ total ∧ total ≤ 5000*counts

--@ 13879 13880 13881 | 许可违规可成为停工事由，书面听证请求不替代立即遵令，停工十日比普通许可十四日短；两项罚金可处范围另计 | 假设同日送达和收悉，未变更或撤令，罚金只看28.18明文每项区间，不推定必罚
theorem stopAndLicense (d : Nat) :
    closeSite false true ∧
    ((licenseAsbestosTime 0 d ∧ ¬stopHearingRequest 0 d) ↔ 11 ≤ d ∧ d ≤ 14) ∧
    penaltyRange 2 200 ∧ penaltyRange 2 10000 ∧ ¬penaltyRange 2 199 := by
  simp [closeSite, licenseAsbestosTime, stopHearingRequest, penaltyRange]
  omega

abbrev occupationalProgram (specialists investigate evaluate assist educate : Bool) :=
  specialists ∧ investigate ∧ evaluate ∧ assist ∧ educate
abbrev surcharge (individual firms analysts training : Nat) :=
  25 * individual + 50 * (firms + analysts + training)

--@ 20258 20282 13792 | 职业健康部门设专才与调查评估等职责并存，个人除铅许可另有25元年附加费，企业及培训另档 | 仅算已核定的独立年度收费项目，不含底费、减免或重复收费推断；§11A职责不能由发照替代
theorem licenseAdministration (n : Nat) :
    ¬occupationalProgram true true true true false ∧
    occupationalProgram true true true true true ∧
    surcharge n 1 0 1 = surcharge (n+4) 0 0 0 ∧
    surcharge 1 0 0 0 = 25 := by
  simp [occupationalProgram, surcharge]
  omega

abbrev councilSeats (labor employers publicSeats exOfficio : Nat) :=
  labor = 3 ∧ employers = 3 ∧ publicSeats = 2 ∧ exOfficio = 2 ∧
    labor + employers + publicSeats + exOfficio = 10
abbrev deputy (secretary governor : Bool) := secretary ∧ governor
abbrev validStandards (floorMet ratioAligned : Bool) := floorMet ∧ ratioAligned

--@ 20260 20261 20262 20266 | 学徒委员会十席中八任命两当然，副主任任命另须州长批准，建议和设定标准不得低于法定底线或冲突指定比例 | 假定已存在获准的联合培训计划比例，未指定具体行业数值
theorem apprenticeCouncil :
    councilSeats 3 3 2 2 ∧ ¬councilSeats 4 3 1 2 ∧ deputy true true ∧
    ¬deputy true false ∧ ¬validStandards false true ∧ ¬validStandards true false := by decide

abbrev apprentice (age : Nat) (agreement : Bool) := 16 ≤ age ∧ agreement
abbrev minimumTraining (employment classroom : Nat) (licensed applicableMet : Bool) :=
  2000 ≤ employment ∧ (if licensed then applicableMet = true else 150 ≤ classroom)
abbrev initialCardFee (veteran title38 : Bool) := ¬(veteran ∧ title38)
abbrev agreementHours (floor agreed hours : Nat) := floor ≤ hours ∧ agreed ≤ hours

--@ 20263 20264 20266 20272 20273 | 满十六且有协议仍须查两千小时和年度课堂要求，集体合同较高标准不因满足法定最低而失效，初卡费的退伍例外须正领取指定教育给付 | 无抵扣，一般工种与持照行业分别核，举例集体协议2200小时，初卡豁免不延伸续卡
theorem higherStandard (n : Nat) :
    apprentice 16 true ∧ ¬apprentice 16 false ∧
    ((minimumTraining n 150 false false ∧ ¬agreementHours 2000 2200 n) ↔
      2000 ≤ n ∧ n < 2200) ∧
    ¬minimumTraining 2200 150 true false ∧
    initialCardFee true false ∧ ¬initialCardFee true true := by
  simp [apprentice, minimumTraining, agreementHours, initialCardFee]
  omega

abbrev anyCauseTermination (months elapsed : Nat) := elapsed ≤ 12 ∧ 4*elapsed ≤ months
abbrev sponsorReady (cba abnormal : Bool) (weeks : Nat) :=
  abnormal = false ∧ (cba → 2 ≤ weeks)
abbrev changeNotice (material : Bool) (days : Nat) := material → days ≤ 30

--@ 20264 20267 | 学徒双方任意终止期取一年和四分之一较短者，集体协议申请预送两周仍不能越过罢工等暂缓，登记后实质变更另报 | 月份为完整周年月点，限合同要求，不含副主任终止；项目申请且已有协议声明
theorem apprenticeshipMonths (months : Nat) :
    (anyCauseTermination months 12 ↔ 48 ≤ months) ∧
    anyCauseTermination 24 6 ∧ ¬anyCauseTermination 24 7 ∧
    sponsorReady true false 2 ∧ ¬sponsorReady true true 2 ∧
    ¬sponsorReady true false 1 ∧ ¬changeNotice true 31 := by
  simp [anyCauseTermination, sponsorReady, changeNotice]

abbrev apprenticeGrievance (knew constructive filed : Nat) (exhausted : Bool) :=
  filed ≤ min knew constructive + 6 ∧ exhausted
abbrev programCause (misstatement violation serious : Bool) :=
  misstatement ∨ violation ∨ serious
abbrev requiredHearing (program : Bool) := program = true
abbrev internalReview (workDays : Nat) := workDays ≤ 10
abbrev superiorAppeal (days : Nat) := days ≤ 30

--@ 20266 20270 20271 | 学徒投诉先查内部六个月和穷尽，注销整个项目需听证，限单一协议时无同样强制；内部和法院审查各有时钟 | 月数按同日起算，内部投诉以实际或合理应知较早者，注销决定内部十营业日、主管决定法院三十日，申请人已适格
theorem apprenticeshipProcess :
    ¬apprenticeGrievance 2 0 7 true ∧ apprenticeGrievance 2 0 6 true ∧
    ¬apprenticeGrievance 2 0 6 false ∧ programCause false true false ∧
    requiredHearing true ∧ ¬requiredHearing false ∧ internalReview 10 ∧
    ¬internalReview 11 ∧ superiorAppeal 30 ∧ ¬superiorAppeal 31 := by decide

abbrev occupations (high required jobs pay : Bool) := high ∧ (required ∨ jobs ∨ pay)
abbrev publicPlan (governor bothClerks consulted posted : Bool) :=
  governor ∧ bothClerks ∧ consulted ∧ posted
abbrev wageSeries (year series : Nat) :=
  series = 1 ∨ (year % 2 = 1 ∧ (series = 3 ∨ series = 5)) ∨ (year % 2 = 0 ∧ series = 4)

--@ 20279 | 高需求行业的资格目录在认证非必需时仍涵盖显著改善就业或加薪机会的职业，漏任一支各有反例 | 固定年度二月一日教育部门名单，显著性外给，未判断课程是否可获得
theorem certificationList (jobs pay : Bool) :
    (occupations true false jobs pay ∧ ¬(jobs ∧ pay)) ↔ jobs ≠ pay := by
  cases jobs <;> cases pay <;> decide

--@ 20280 | 工资劳动力汇总表每年有EEO一，三和五为奇数年，四为偶数年，仅逐年核对第一表会漏变动 | 雇主数据已转交，年度七月一日前机关按行业汇总公布，非个别雇主报送日
theorem wageCalendar (y : Nat) :
    wageSeries y 1 ∧ (wageSeries y 3 ↔ wageSeries y 5) ∧
    (wageSeries y 4 ↔ ¬wageSeries y 3) ∧ (wageSeries (y+1) 4 ↔ wageSeries y 3) := by
  unfold wageSeries
  omega

abbrev divisionReport (elapsed : Nat) (written outcomes timings staff payments : Bool) :=
  elapsed ≤ 120 ∧ written ∧ outcomes ∧ timings ∧ staff ∧ payments

--@ 20278 20302 | 地下经济委员会年度报告须送州长及两院书记并上网，劳动关系部门财政年报告另有一百二十日及未决案、人员和支出披露 | 前者咨询后提出变更建议且其余项目齐；后者书面交议会，不能用网页替代收件人
theorem reportingOffices :
    publicPlan true true true true ∧ ¬publicPlan true false true true ∧
    ¬publicPlan true true true false ∧ divisionReport 120 true true true true true ∧
    ¬divisionReport 121 true true true true true ∧ ¬divisionReport 120 true true true false true := by decide

abbrev emergencyCommission (necessity signed revoked : Bool) :=
  necessity ∧ signed ∧ revoked = false
abbrev emergencyRules (necessity consent : Bool) := necessity ∧ consent

--@ 20290 | 生活必需品紧急委员会书面授权可撤回，州长紧急规则另查参议机关同意 | 仅指州长认定紧急且依法行使权力，委员会授权与规则制定各核
theorem emergencyAuthorization :
    emergencyCommission true true false ∧ ¬emergencyRules true false ∧
    ¬emergencyCommission true true true ∧ emergencyRules true true := by decide

abbrev benefitsRules (property approved certified filed : Bool) :=
  filed ∧ (property → approved ∧ certified)
abbrev advisoryComposition (employers workers publicSeats : Nat) (publicChair : Bool) :=
  employers = 2 ∧ workers = 2 ∧ publicSeats = 2 ∧ publicChair
abbrev benefitStaff (funded merit officer partyCommittee : Bool) :=
  funded ∧ merit ∧ ¬(officer ∨ partyCommittee)

--@ 20292 20293 20295 | 失业救济规则影响财产权时要咨询会批准及证明，六人咨询会主席从公众席指定，任职党委员会者不因有预算和功绩而可受聘 | 不涉及免费职业介绍所操作，已与主任磋商且送核证本，工作人员与咨询会成员分开
theorem unemploymentGovernance :
    benefitsRules false false false true ∧ ¬benefitsRules true true false true ∧
    benefitsRules true true true true ∧ advisoryComposition 2 2 2 true ∧
    ¬advisoryComposition 2 2 2 false ∧ ¬benefitStaff true true false true := by decide

abbrev officeControl (admin adjudicative : Bool) := admin ∧ adjudicative = false
abbrev boardInformation (reasonable interferes : Bool) := reasonable ∧ interferes = false
abbrev politicalBalance (size sameParty : Nat) := size = 3 ∧ sameParty ≤ 2
abbrev directorProcess (recommended declinedAll reopened : Bool) :=
  (recommended ∧ declinedAll = false) ∨ (declinedAll ∧ reopened)

--@ 20296 20299 20301 | 劳动部门行政隶属不延伸个案人事，独立委员会只配合不干扰的合理索资，三席不得同党，主任候选全拒须重开 | 人事仅判裁决人员，主任程序分为任用或重开两分支，不推定候选人获聘
theorem independentBoard :
    officeControl true false ∧ ¬officeControl true true ∧
    boardInformation true false ∧ ¬boardInformation true true ∧
    politicalBalance 3 2 ∧ ¬politicalBalance 3 3 ∧
    directorProcess false true true ∧ ¬directorProcess false true false := by decide

abbrev committeeAssistance (municipal police fire : Bool) :=
  municipal ∧ (police ∨ fire)
abbrev assignedReferral (police fire assigned : Bool) := (police ∨ fire) ∧ assigned

--@ 20297 13971 | 争议办公室协助联合委员会的市警消范围窄于调查员可转介警消的文字 | 只比较明列的协助授权和转介动议，不判其他权限或实际受理，调查员已获派
theorem fireReferral (municipal police fire : Bool) :
    (assignedReferral police fire true ∧ ¬committeeAssistance municipal police fire) ↔
    (police ∨ fire) ∧ municipal = false := by
  cases municipal <;> cases police <;> cases fire <;> decide

abbrev selectionPanel (designer manager agency : Nat) := designer = 1 ∧ manager = 1 ∧ agency ≥ 2
abbrev guaranteedPrice (completion incentive estimated : Nat) :=
  60 ≤ completion ∧ 100*incentive ≤ estimated
abbrev tradeSelection (listed selected : Bool) (value floor : Nat) :=
  (listed ∨ selected) ∧ floor ≤ value

--@ 35344 35345 35346 | 风险管理施工项目遴选委员会公众机构代表至少两人，确定保证最高价的设计成熟度与激励上限不能相互抵偿，专业分包门槛含等额 | 遴选审查、合同和分包时点分别判断，完工文件按百分数，激励上限按估算造价，44F金额外给
theorem procurementRules (est bonus : Nat) :
    selectionPanel 1 1 2 ∧ ¬selectionPanel 1 1 1 ∧
    (guaranteedPrice 60 bonus est ↔ 100*bonus ≤ est) ∧ ¬guaranteedPrice 59 0 est ∧
    tradeSelection false true est est ∧ ¬tradeSelection false false est est := by
  simp [selectionPanel, guaranteedPrice, tradeSelection]

abbrev importedLabor (building cmRisk : Bool) := building ∧ cmRisk
abbrev statutorySubcontractor (trade sub special jSub : Bool) :=
  if special then trade ∨ jSub else trade ∨ sub

--@ 35327 35328 | 风险管理施工房建项目引入30章39F，分包商通常含两类，第3款须再按第8条(a)及(j)筛选 | 仅做1至10条转用定义与规范选择，特殊款假设专业分包属(a)，不直接判定付款资格
theorem procurementReference :
    importedLabor true true ∧ ¬importedLabor true false ∧
    statutorySubcontractor false true false false ∧ ¬statutorySubcontractor false true true false ∧
    statutorySubcontractor true false true false := by decide

abbrev oversight (cost : Nat) := 50000000 < cost
abbrev internalOverseer (engineer : Bool) (experience : Nat) (independence : Bool) :=
  engineer ∧ 5 ≤ experience ∧ independence

--@ 35333 | 适用交通工程核定估价超过五千万才触发重大合同监督，内部工程师还须同类五年及独立性文件 | 仅(a)至(c)普通门槛，其他资格与费用条件固定，原文重复定义不重复计
theorem oversightBoundary :
    ¬oversight 50000000 ∧ oversight 50000001 ∧
    ¬internalOverseer true 4 true ∧ ¬internalOverseer true 5 false ∧
    internalOverseer true 5 true := by decide

abbrev designerReady (employee retained : Bool) := employee ∨ retained
abbrev selectionMode (substantial variableQuality best detailedWeights : Bool) :=
  ((substantial ∧ variableQuality) → best = true) ∧ (best → detailedWeights = true)

--@ 35336 35337 35339 | 设计施工两阶段制可用现有专业人员，工程判断重大且质量差异显著时必须最佳价值，征案书须一并披露评分及权重 | 资格征询前已落实全程人员，重大和差异均由招标机关认定，无其他特别程序
theorem bidMethod :
    designerReady true false ∧ ¬designerReady false false ∧
    ¬selectionMode true true false false ∧ ¬selectionMode true true true false ∧
    selectionMode true true true true ∧ selectionMode true false false false := by decide

/- TCR-26-12010. The bulletin records a threshold and a seven-day
   waiting period. The certificate records the absence of each 25%
   showing. Neither is evidence for a particular headcount. -/
abbrev mustElect (rival opposed : Bool) := rival ∨ opposed
abbrev certifyAfterWait (rival opposed : Bool) := rival = false ∧ opposed = false
abbrev badElectionTest (rival opposed : Bool) := rival ∧ opposed
abbrev noChallengeRecord (rival opposed : Bool) := rival = false ∧ opposed = false

--@ 35429 14058 | 在适用等待程序且期限届满后，必须选举与应无选举认证恰互补，假想合取测试和真规则一致恰在两项过线状态相同 | §5(D)(4)(a)及24.09(4)(5)，证据种类和提交者适格，无外部障碍；布尔值只表示有无达到25%的有效证据
theorem certificationPartition (rival opposed : Bool) :
    (certifyAfterWait rival opposed ↔ ¬mustElect rival opposed) ∧
    ((mustElect rival opposed ↔ badElectionTest rival opposed) ↔ rival = opposed) := by
  cases rival <;> cases opposed <;> decide

--@ 35429 14058 | TCR案卷记载七日内两支均未出现合格证据，真实认证分支不足以区分合取错误；只新增一支即可区分 | 2026年5月15日通知至5月22日认证，后两项为反事实，未假定支持人数或行政软件实际错误
theorem tcr2612010 :
    noChallengeRecord false false ∧ certifyAfterWait false false ∧
    ¬mustElect false false ∧ ¬badElectionTest false false ∧
    mustElect true false ∧ ¬badElectionTest true false ∧
    mustElect false true ∧ ¬badElectionTest false true := by decide

abbrev activeRecord (n s r p : Nat) :=
  0 < n ∧ n ≤ 4*s ∧ 2*s ≤ n ∧ s+r+p ≤ n
abbrev exactlyOneShowing (n r p : Nat) :=
  (n ≤ 4*r ∧ 4*p < n) ∨ (4*r < n ∧ n ≤ 4*p)

--@ 35429 14058 | 在双方确认适用七日等待的整数名册中，可对任意十人倍数构造互斥人群的两种单支过线反例 | 本命题用四成申请、一方三成、另一方零，其余未表态；无重复计数及其他禁期，人数均为假设
theorem disjointWitnesses (k : Nat) (h : 0 < k) :
    activeRecord (10*k) (4*k) (3*k) 0 ∧ activeRecord (10*k) (4*k) 0 (3*k) ∧
    exactlyOneShowing (10*k) (3*k) 0 ∧ exactlyOneShowing (10*k) 0 (3*k) ∧
    forcedBallot (4*k) (10*k) (3*k) 0 ∧ forcedBallot (4*k) (10*k) 0 (3*k) := by
  unfold activeRecord exactlyOneShowing forcedBallot requestWithoutVote directCert rivalTrigger
  omega

abbrev validPrivateGroup (count years : Nat) (industry sameTrade relatedCBA pool : Bool) :=
  5 ≤ count ∧ (industry ∨ (sameTrade ∧ 2 ≤ years) ∨ relatedCBA) ∧ pool
abbrev validPublicGroup (count : Nat) (allPublic pool : Bool) :=
  5 ≤ count ∧ allPublic ∧ pool

--@ 35676 35693 35694 | 共保五家公营与合格私营团体可同时进入风险治理和年度治理披露专章，私团体只靠同一行业协会时该协会须已存续两年 | 固定非营利、私团体满足组织形式、州内两种责任均入池、获批，其他两项联系分支各自另验；适用专章不排除报告豁免
theorem recognizedGroups :
    ¬validPrivateGroup 5 1 false true false true ∧
    validPrivateGroup 5 2 false true false true ∧
    validPrivateGroup 5 1 false false true true ∧
    ¬validPublicGroup 4 true true ∧ validPublicGroup 5 true true ∧
    specificRegime true true .risk ∧ specificRegime true true .governance := by decide

abbrev obeyStop (service day : Nat) (lifted : Bool) := service ≤ day ∧ lifted = false
abbrev mistakenStay (service day : Nat) (lifted challenged : Bool) :=
  obeyStop service day lifted ∧ ¬(challenged ∧ stopHearingRequest service day)

--@ 13880 | 已送达且未撤销的石棉停工令不因十日内申请听证而失效 | 机关已向适格人送达，假设没有其他救济令，只讨论履行义务
theorem stopDuringContest (served day : Nat) (challenged : Bool) :
    (obeyStop served day false ∧ ¬mistakenStay served day false challenged) ↔
    served ≤ day ∧ day ≤ served + 10 ∧ challenged := by
  cases challenged <;> simp [obeyStop, mistakenStay, stopHearingRequest]
  omega

end MA.Labor55.Injury
#print axioms MA.Labor55.Injury.preferenceGap
#print axioms MA.Labor55.Injury.protectedWitness
#print axioms MA.Labor55.Injury.releaseGap
#print axioms MA.Labor55.Injury.reservationTiming
#print axioms MA.Labor55.Injury.judgmentCosts
#print axioms MA.Labor55.Injury.distinctPresumptions
#print axioms MA.Labor55.Injury.concurrentShares
#print axioms MA.Labor55.Injury.employerElection
#print axioms MA.Labor55.Injury.localConflict
#print axioms MA.Labor55.Injury.processGates
#print axioms MA.Labor55.Injury.evidenceRoutes
#print axioms MA.Labor55.Injury.advocateNotice
#print axioms MA.Labor55.Injury.arbitrationPaths
#print axioms MA.Labor55.Injury.agreementRemedies
#print axioms MA.Labor55.Injury.physicianCap
#print axioms MA.Labor55.Injury.initialFeeGap
#print axioms MA.Labor55.Injury.sanctionAndRecord
#print axioms MA.Labor55.Injury.thirdPartyBalance
#print axioms MA.Labor55.Injury.carrierDispute
#print axioms MA.Labor55.Injury.deathRehearing
#print axioms MA.Labor55.Injury.highwayWork
#print axioms MA.Labor55.Injury.seasonalHelp
#print axioms MA.Labor55.Injury.renewalNotices
#print axioms MA.Labor55.Injury.coveragePaths
#print axioms MA.Labor55.Injury.stopFineGap
#print axioms MA.Labor55.Injury.twoStopClocks
#print axioms MA.Labor55.Injury.certificateLife
#print axioms MA.Labor55.Injury.privateScreen
#print axioms MA.Labor55.Injury.premiumClocks
#print axioms MA.Labor55.Injury.groupForms
#print axioms MA.Labor55.Injury.reserveOmission
#print axioms MA.Labor55.Injury.formerMember
#print axioms MA.Labor55.Injury.solicitation
#print axioms MA.Labor55.Injury.premiumApproval
#print axioms MA.Labor55.Injury.shortfallStages
#print axioms MA.Labor55.Injury.orderPenalty
#print axioms MA.Labor55.Injury.riskOverride
#print axioms MA.Labor55.Injury.sharedReports
#print axioms MA.Labor55.Injury.governanceReference
#print axioms MA.Labor55.Injury.consultantLimits
#print axioms MA.Labor55.Injury.rulemaking
#print axioms MA.Labor55.Injury.independentChoices
#print axioms MA.Labor55.Injury.rehabilitationStages
#print axioms MA.Labor55.Injury.mixedFamily
#print axioms MA.Labor55.Injury.outsideInsurance
#print axioms MA.Labor55.Injury.guardianship
#print axioms MA.Labor55.Injury.releaseLimits
#print axioms MA.Labor55.Injury.settlementLien
#print axioms MA.Labor55.Injury.settlementTimes
#print axioms MA.Labor55.Injury.reportDays
#print axioms MA.Labor55.Injury.reportReceipts
#print axioms MA.Labor55.Injury.trustExclusions
#print axioms MA.Labor55.Injury.inKindSupport
#print axioms MA.Labor55.Injury.stateVoucher
#print axioms MA.Labor55.Injury.stateNotice
#print axioms MA.Labor55.Injury.municipalElection
#print axioms MA.Labor55.Injury.adjustedPosition
#print axioms MA.Labor55.Injury.mutualAid
#print axioms MA.Labor55.Injury.riskSegregation
#print axioms MA.Labor55.Injury.classificationDates
#print axioms MA.Labor55.Injury.ratingHearings
#print axioms MA.Labor55.Injury.ratingSeverance
#print axioms MA.Labor55.Injury.policySaving
#print axioms MA.Labor55.Injury.cancellationDays
#print axioms MA.Labor55.Injury.jointCoverage
#print axioms MA.Labor55.Injury.petitionNotStay
#print axioms MA.Labor55.Injury.receivership
#print axioms MA.Labor55.Injury.foreignWithdrawal
#print axioms MA.Labor55.Injury.poolApplication
#print axioms MA.Labor55.Injury.riskPool
#print axioms MA.Labor55.Injury.assignedEnforcement
#print axioms MA.Labor55.Injury.activeDriver
#print axioms MA.Labor55.Injury.designationPolicy
#print axioms MA.Labor55.Injury.forcedBallotGap
#print axioms MA.Labor55.Injury.bargainingDenominator
#print axioms MA.Labor55.Injury.noticePeriods
#print axioms MA.Labor55.Injury.adaptedDesignations
#print axioms MA.Labor55.Injury.driverIntervention
#print axioms MA.Labor55.Injury.commonIssues
#print axioms MA.Labor55.Injury.disruption
#print axioms MA.Labor55.Injury.settlementConference
#print axioms MA.Labor55.Injury.serviceGap
#print axioms MA.Labor55.Injury.phaseClock
#print axioms MA.Labor55.Injury.importedLimits
#print axioms MA.Labor55.Injury.investigationSteps
#print axioms MA.Labor55.Injury.interimNotBlock
#print axioms MA.Labor55.Injury.adaptedHearing
#print axioms MA.Labor55.Injury.audienceRights
#print axioms MA.Labor55.Injury.objectionPaths
#print axioms MA.Labor55.Injury.subpoenaGrounds
#print axioms MA.Labor55.Injury.noHearingRoutes
#print axioms MA.Labor55.Injury.hearingRecord
#print axioms MA.Labor55.Injury.agreementsFiled
#print axioms MA.Labor55.Injury.affidavits
#print axioms MA.Labor55.Injury.unionReports
#print axioms MA.Labor55.Injury.clarifyCapacity
#print axioms MA.Labor55.Injury.representationGap
#print axioms MA.Labor55.Injury.unitRestrictions
#print axioms MA.Labor55.Injury.representationHearing
#print axioms MA.Labor55.Injury.ballotPrint
#print axioms MA.Labor55.Injury.tieEffects
#print axioms MA.Labor55.Injury.certificationReview
#print axioms MA.Labor55.Injury.writtenRoute
#print axioms MA.Labor55.Injury.impasseFiling
#print axioms MA.Labor55.Injury.confidentialSession
#print axioms MA.Labor55.Injury.appointmentCutoff
#print axioms MA.Labor55.Injury.missingParty
#print axioms MA.Labor55.Injury.postReport
#print axioms MA.Labor55.Injury.reportAndAward
#print axioms MA.Labor55.Injury.externalFee
#print axioms MA.Labor55.Injury.mediationConsent
#print axioms MA.Labor55.Injury.subpoenaLimits
#print axioms MA.Labor55.Injury.distinctElectorates
#print axioms MA.Labor55.Injury.directConference
#print axioms MA.Labor55.Injury.reviewChannels
#print axioms MA.Labor55.Injury.driverSingleBranches
#print axioms MA.Labor55.Injury.strikeNotices
#print axioms MA.Labor55.Injury.splitFiling
#print axioms MA.Labor55.Injury.localBoard
#print axioms MA.Labor55.Injury.legislativeReferral
#print axioms MA.Labor55.Injury.criminalCarveout
#print axioms MA.Labor55.Injury.domesticThreshold
#print axioms MA.Labor55.Injury.agriculturalUnit
#print axioms MA.Labor55.Injury.careDispute
#print axioms MA.Labor55.Injury.memberProcedure
#print axioms MA.Labor55.Injury.obstruction
#print axioms MA.Labor55.Injury.essentialScope
#print axioms MA.Labor55.Injury.emergencyRoutes
#print axioms MA.Labor55.Injury.deemedArbitration
#print axioms MA.Labor55.Injury.arbitratorNumbers
#print axioms MA.Labor55.Injury.waiverContrasts
#print axioms MA.Labor55.Injury.correctionClocks
#print axioms MA.Labor55.Injury.lateDiscovery
#print axioms MA.Labor55.Injury.venueException
#print axioms MA.Labor55.Injury.protectedClassification
#print axioms MA.Labor55.Injury.publicAction
#print axioms MA.Labor55.Injury.schoolContact
#print axioms MA.Labor55.Injury.unionReportingDifference
#print axioms MA.Labor55.Injury.continuedAgreement
#print axioms MA.Labor55.Injury.janusGuard
#print axioms MA.Labor55.Injury.historicalBurden
#print axioms MA.Labor55.Injury.historicalEscrow
#print axioms MA.Labor55.Injury.historicalHearing
#print axioms MA.Labor55.Injury.childVisits
#print axioms MA.Labor55.Injury.exceptionRequirements
#print axioms MA.Labor55.Injury.workCredentials
#print axioms MA.Labor55.Injury.leadEligibility
#print axioms MA.Labor55.Injury.providerCoverage
#print axioms MA.Labor55.Injury.portalIntersection
#print axioms MA.Labor55.Injury.separateCopies
#print axioms MA.Labor55.Injury.noticeClass
#print axioms MA.Labor55.Injury.twoSanctions
#print axioms MA.Labor55.Injury.licensureReceipt
#print axioms MA.Labor55.Injury.trainingScope
#print axioms MA.Labor55.Injury.publicSchool
#print axioms MA.Labor55.Injury.onsiteNotification
#print axioms MA.Labor55.Injury.recordMinimums
#print axioms MA.Labor55.Injury.stopAndLicense
#print axioms MA.Labor55.Injury.licenseAdministration
#print axioms MA.Labor55.Injury.apprenticeCouncil
#print axioms MA.Labor55.Injury.higherStandard
#print axioms MA.Labor55.Injury.apprenticeshipMonths
#print axioms MA.Labor55.Injury.apprenticeshipProcess
#print axioms MA.Labor55.Injury.certificationList
#print axioms MA.Labor55.Injury.wageCalendar
#print axioms MA.Labor55.Injury.reportingOffices
#print axioms MA.Labor55.Injury.emergencyAuthorization
#print axioms MA.Labor55.Injury.unemploymentGovernance
#print axioms MA.Labor55.Injury.independentBoard
#print axioms MA.Labor55.Injury.fireReferral
#print axioms MA.Labor55.Injury.procurementRules
#print axioms MA.Labor55.Injury.procurementReference
#print axioms MA.Labor55.Injury.oversightBoundary
#print axioms MA.Labor55.Injury.bidMethod
#print axioms MA.Labor55.Injury.certificationPartition
#print axioms MA.Labor55.Injury.tcr2612010
#print axioms MA.Labor55.Injury.disjointWitnesses
#print axioms MA.Labor55.Injury.recognizedGroups
#print axioms MA.Labor55.Injury.stopDuringContest

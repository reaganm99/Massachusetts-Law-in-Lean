import Std
namespace MA.Town64.Town
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter36/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter37/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section23D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40O/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40T/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40V/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40V/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40V/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40V/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40X/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter42/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter47/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section28B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section28C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter48/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter49/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section3E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter72/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section7G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter80A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section16G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section1H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter83/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter87/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter88/Section9

-- Fence division, civil relief and livestock.
def viewerTeams (a b : Nat) (aQualified bQualified : Bool) :=
  a ≥ 2 ∧ b ≥ 2 ∧ aQualified ∧ bQualified

--@ 25946 25953 | 年度任命两镇共四名且跨界个案各取一名，在两边各有适格者时仍须恰为二加二才合任命下限 | 仅两镇，已由各镇行政委员任命，不以当年任命数代实际到任，任期一年且继任须合格
theorem pairedViewers (a b : Nat) (left right : Bool) (h : a+b=4) :
    viewerTeams a b left right ↔ a=2 ∧ b=2 ∧ left ∧ right := by
  unfold viewerTeams;grind

--@ 25968 25954 25948 25949 | 相邻围地同为水中篱且无另约，等份基准一致；按已登记分界停用一侧并通知六个月后可免维持但不得拆走邻人已付合理价的部分 | 前期双方均改良，后期一方整段停用并开放，其他人已收通知，估价书面，费用按可等分单位
theorem fenceExit (a b total notice : Nat) (paid : Bool) (h : a+b=total) :
    (a=b ∧ 2*a=total ∧ notice≥6 ∧ paid) ↔
    total=2*b ∧ notice>5 ∧ paid := by grind

def riverDecision (insufficient impractical required : Bool) :=
  insufficient ∧ impractical ∧ required

--@ 25957 25987 25955 | 河流列名若被一律处理为充分，则水界特殊选址分支不可达；以实地不足作为独立认定时两读法差异还须原线费用不合理且确需分隔 | 文字可达性比较，不判法条冲突，已发生争议且申请勘验、分支决定前双方通知齐
theorem brookReading (inadequate unreasonable needed : Bool) :
    ¬riverDecision false unreasonable needed ∧
    ((riverDecision inadequate unreasonable needed ↔ riverDecision false unreasonable needed) ↔
      ¬inadequate ∨ ¬unreasonable ∨ ¬needed) := by
  unfold riverDecision;grind

--@ 25979 25983 | 书面限改已过、自己一侧修妥且代修经复验发证后，满月仍未付可诉，双倍基数与仅加一次评审费的差恰等于一次费 | 固定双通知、需隔离且不足、已代修、催付及拒付；不算每月百分之一的利息
theorem certifiedRepair (ownDone pastDeadline certified : Bool) (value fees months : Nat) :
    (ownDone ∧ pastDeadline ∧ certified ∧ months≥1 ∧
      2*(value+fees) > 2*value+fees) ↔
    ownDone ∧ pastDeadline ∧ certified ∧ months≠0 ∧ fees≠0 := by grind

--@ 25984 25985 25986 | 诉前自愿超份修与按评审分派后邻人拒修有不同救济，已登记分派拘束后手，代修判合格才进入第七条双值路径 | 分开诉前自愿建造的原始当事人与分派后的继受占有人；分派经通知听证、付费书面登记，无其他既有产权
theorem stagedFence (built fair : Nat) (assigned refused sufficient : Bool) :
    (built>fair ∧ assigned ∧ ¬(assigned ∧ refused ∧ sufficient)) ↔
    built≥fair+1 ∧ assigned ∧ (¬refused ∨ ¬sufficient) := by grind

--@ 25947 25983 | 无界共用转为分别占有，双方有可拦牲畜时经分派催告仍不做，先做好己侧后代建，对费用及评审费总和的双倍请求达标条件 | 原线已分且已拒，评审书限合理，复验通知及书证齐，测请求额非胜诉
theorem commonStock (both own ready : Bool) (expense fees floor : Nat) :
    (both ∧ own ∧ ready ∧ 2*(expense+fees) ≥ 2*floor) ↔
    both ∧ own ∧ ready ∧ floor-expense ≤ fees := by grind

--@ 25950 | 原未围地后作放牧，楠塔基特仅放牧例外排除；其他情形催付三十日不付可诉半价与核定费用 | 只测持续未付、全价为偶数，一段现存分隔已书面估值
theorem nantucket (island onlyGrazing : Bool) (days half costs budget : Nat) :
    (¬(island ∧ onlyGrazing) ∧ days≥30 ∧ half+costs ≤ budget) ↔
    (¬island ∨ ¬onlyGrazing) ∧ days>29 ∧ half ≤ budget ∧ costs ≤ budget-half := by grind

--@ 25951 25952 | 临时线仅约束围栏，真界另定时义务变为移重建，邻人代移尚须通知限期已过且对方未移 | 初始界址有争议且评审已指定，真界另定后已拒、申请及勘验，未推地权
theorem provisionalLine (changed notified : Bool) (deadline today : Nat) :
    ¬(¬changed ∧ (changed ∧ notified ∧ deadline<today)) ∧
    ((changed ∧ ¬(changed ∧ notified ∧ deadline<today)) ↔
      changed ∧ (¬notified ∨ today≤deadline)) := by grind

--@ 25956 25958 | 评审员受请无理怠职的五元与实际损失并存，另一已提供服务案欠费逾三十日的双额不能按这一固定罚额算 | 两案独立，同人任评审，以整日、有证、已送达且持续欠，零整日仅指达到一元最低费的短服务
theorem viewerCharges (days elapsed damages : Nat) (h : elapsed > 30) :
    let fee := max 1 (5*days)
    ((2*fee > 5 ↔ days>0) ∧
      (elapsed>30 ∧ 2*fee > 5+damages ↔ days>0 ∧ damages+6 ≤ 10*days)) := by
  omega

--@ 25959 | 恶意滋扰目的且非必需的高度超过六英尺才入本条私扰，邻居可诉另需安宁或享受受损 | 固定围栏性质、恶意为决定动机、相邻所有人，英寸，排除其他救济
theorem spiteFence (inches : Nat) (unneeded spite harm : Bool) :
    let nuisance := inches>6*12 ∧ unneeded ∧ spite
    (nuisance ∧ ¬(nuisance ∧ harm)) ↔ inches≥73 ∧ unneeded ∧ spite ∧ ¬harm := by grind


--@ 25960 25962 25963 25966 | 只有镇上已任命的赶畜人方可走自宅作镇栏路线；星期日本镇居民亦可收畜，但也须立即入栏与给养 | 仅本章明列动物、本镇公路无看管，排除另行指定场所，居民无其他公职
theorem sundayDriver (driver sunday adopted prompt care : Bool) :
    ((driver ∨ sunday) ∧ ¬(driver ∧ adopted) ∧ prompt ∧ care) ↔
    ((driver ∧ ¬adopted) ∨ (¬driver ∧ sunday)) ∧ prompt ∧ care := by grind

--@ 25964 25965 25966 | 镇采用自宅分支时一人兼任两职，镇令有效费表下只交栏费与饲养成本仍不足放还，缺口正是赶畜费 | 对单只动物，表已由镇会议通过，实付按指定项目，未豁免其他项目
theorem mergedRoles (driver keeper upkeep paid : Nat) (h : paid=keeper+upkeep) :
    ((keeper+upkeep+driver ≤ paid ↔ driver=0) ∧
     keeper+upkeep+driver-paid=driver) := by omega

--@ 25967 25969 25970 25971 | 土地受损选择扣畜而非仅起诉，镇栏与合适私处均需食水，但备忘一律交与仅应索交的义务仅在无人索取时不同 | 已扣押肇害牲畜且私处由扣押人直接照管，备忘内容合格，镇栏放还另须缴足赔偿、保管、广告及其他费
theorem impoundRoutes (inPound demand cared memo paid : Bool) :
    ((cared ∧ ((inPound ∨ demand) → memo) ∧ (inPound → paid)) ∧ ¬memo) ↔
    cared ∧ ¬inPound ∧ ¬demand ∧ ¬memo := by grind

--@ 25972 25973 | 唯一饲主住址已知且在六英里内须24小时书面送达，只有无人有权收时改48小时张贴；同一小时数落在不同时间门差集 | 固定本镇及四英里内两邻镇均贴、私送地点合适，比较已确定分流的两个案件，以小时计
theorem animalNotices (hours miles : Nat) (known : Bool) :
    let direct := known ∧ miles≤6
    ((direct ∧ hours≤24) ∨ (¬direct ∧ hours≤48)) ↔
       hours≤24 ∨ ((¬known ∨ miles>6) ∧ 25≤hours ∧ hours≤48) := by grind

--@ 25973 25975 | 无应受送达人、七天无人领、价值逾三十且有合格报纸，假设每七天一刊共三次，从末刊至十四日届满最迟为第43日 | 次日起日序，首刊不迟第15日，二十英里内报纸，未付才须申请令状，不把每周同日当成法定
theorem threeWeeks (value first second third : Nat) (h₁ : first≤15) (h₂ : second=first+7)
    (h₃ : third=second+7) :
    (value>30 ∧ third+14≥43) ↔ value≥31 ∧ first=15 := by omega

--@ 25974 25975 25976 | 不服索额的两人裁额与欠款十四日届满后申请的两人令状程序不同，后者定额后不立即付才走拍卖且至少先贴24小时 | 已合法通知且持续欠，已缴令状费，裁额者无利害关系并宣誓，期限为完整期间，拍卖在扣地
theorem disputedAnimals (objects rateOrdered unpaid : Bool) (days hours : Nat) :
    ((objects ∧ days≥14 ∧ rateOrdered) ∧ ¬(unpaid ∧ hours≥24)) ↔
    objects ∧ days>13 ∧ rateOrdered ∧ (¬unpaid ∨ hours<24) := by grind

--@ 25976 25977 | 依法先贴二十四小时并拍卖，售价高于损害与全部费用才有正余额存镇，售后两年内证明归属 | 计完整月周年界内，不裁定逾期余额归属
theorem auctionResidual (hours price loss costs months : Nat) :
    (hours≥24 ∧ price-(loss+costs)>0 ∧ months≤2*12) ↔
    hours>23 ∧ price>loss+costs ∧ months≤24 := by omega

--@ 25978 25980 25981 | 合法扣畜遭夺，第七日内可追回与夺畜方的民责和罚金并存；夺畜被告不得以围栏不足抗辩，另案返还保留 | 单次抢夺，非逃逸，夺前收费及所致损害已定，仅计算罚金区间和民责合计，不预判另案结果
theorem rescueBand (days fine damages charges : Nat) (raisesInRescue : Bool) :
    (days≤7 ∧ 5≤fine ∧ fine≤20 ∧ ¬raisesInRescue) ↔
    days<8 ∧ damages+charges+5 ≤ damages+charges+fine ∧
      damages+charges+fine ≤ damages+charges+20 ∧ ¬raisesInRescue := by grind

-- Territorial boundaries.
--@ 25339 25342 | 潮界随海岸线自然变化更新不以申请为条件，地院确定具体地点仍要有疑争、相邻主体申请和依命通知 | 既有合法潮界且自然变化已发生，排除新立法，申请主体为两个相邻镇中之一
theorem coastDispute (change doubt contest left right notice : Bool) :
    (change ∧ ¬((doubt ∨ contest) ∧ (left ∨ right) ∧ notice)) ↔
    change ∧ ((¬doubt ∧ ¬contest) ∨ (¬left ∧ ¬right) ∨ ¬notice) := by grind

--@ 25343 25346 25340 | 毗邻外州且州界已定，五年重标与告知并行；县准普通界标移除的路径不及两州所立界标 | 仅行政委员本人操作、书面记录等已齐，共立州界标，不适用纯镇际县许可
theorem borderMarkers (term officers : Nat) (state approval outNotice : Bool) :
    (term=5 ∧ officers≥2 ∧ state ∧ outNotice ∧ ¬(approval ∧ ¬state)) ↔
    term=5 ∧ officers>1 ∧ state ∧ outNotice := by grind

--@ 25340 25341 | 普通镇界标书面申请、保存原位置并获许可时移除不犯第十条，故意损害另能触发，刑罚可择五十元或六个月上限 | 固定镇标不兼州标，未授权损伤与获准移除分开，罚金与监禁只取一项
theorem markerRemoval (petition preserved grant harm : Bool) (fine jail : Nat) :
    let permitted := petition ∧ preserved ∧ grant
    (permitted ∧ (¬permitted ∨ harm) ∧ ((fine≤50 ∧ jail=0) ∨ (jail≤6 ∧ fine=0))) ↔
    permitted ∧ harm ∧ fine≤50 ∧ jail≤6 ∧ (fine=0 ∨ jail=0) := by grind

--@ 25345 25348 | 两镇通过且议会批准的改界，新角点须六个月内立合格石碑；两英尺既存例外不能代新立四英尺标准 | 固定经公路部门技术审查、测量批准，无海或常流水界，旧例为正好两英尺，新点无碑
theorem newAngle (months inches : Nat) (a b ratified : Bool) :
    ((a ∧ b ∧ ratified) ∧ months≤6 ∧ inches≥2*12 ∧ ¬(inches≥4*12)) ↔
    a ∧ b ∧ ratified ∧ months<7 ∧ 24≤inches ∧ inches≤47 := by grind

--@ 25349 25350 25345 | 流水为界需要测图并存，常流水免立碑但三角点仍属证据且须入巡界记录 | 固定在界线转角、本镇已有三角点，书面通知合格，非海界，无既碑
theorem permanentStream (stream plan evidence record monument : Bool) :
    (stream ∧ (stream → plan) ∧ evidence ∧ record ∧ (¬stream → monument) ∧ ¬monument) ↔
    stream ∧ plan ∧ evidence ∧ record ∧ ¬monument := by grind

-- Infirmaries.
--@ 25823 25829 25830 25831 | 两镇合办院部分位于第三镇须同意，合办双方默认各选三人，另一方怠选仍由已选三人管理 | 固定共同费用、共同用途，未约其他人数，忽略后续死亡搬迁，第三镇未参与
theorem thirdTown (consent : Bool) (a b : Nat) (h : a=3) (k : b=0 ∨ b=3) :
    (consent ∧ a+b<6) ↔ consent ∧ b=0 ∧ a+b=3 := by grind

--@ 25827 25828 25834 | 单镇不另选董事时由行政委员履职，暂行院规到下次镇会后继续生效须获批未撤且院未停 | 已按月至少开会且制定并提交，镇会决定停办视为不再运营，非联办
theorem infirmaryOrder (elected voted revoked closed : Bool) :
    (¬elected ∧ ¬(voted ∧ ¬revoked ∧ ¬closed)) ↔
    ¬elected ∧ (¬voted ∨ revoked ∨ closed) := by grind

--@ 25824 25833 25832 | 能付费者按董事会定率收治仍入记录，联办两镇维持费按发生时州税二比三分担，不因入院者付款能力均摊 | 已依法接收，维持费为既定需分摊数、未另约，比例为示例，不推收费收入归属
theorem payingResident (a b amount : Nat) (rated recorded : Bool) (h : a+b=amount) :
    (rated ∧ recorded ∧ 3*a=2*b ∧ a=b) ↔ rated ∧ recorded ∧ amount=0 := by grind


-- Registries. Distinguish assignment of a recording number, an instrument's
-- substantive validity, and what the register must enter in an index.

--@ 24421 24424 24426 | 同在埃塞克斯县不等于可互录；仅在安多弗的不动产属北区，已在他处登记的认证副本仍须选原件可合法登记地 | 限普通契据，已在别处入录且副本已适当认证，无异地第二地块；不决定产权优先顺序
theorem essexDistrict (andover north south : Bool) (h : andover) :
    let valid := (andover ∧ north) ∨ (¬andover ∧ south)
    ((north ∨ south) ∧ ¬valid) ↔ south ∧ ¬north := by grind

--@ 24423 | 登记处星期六因闭门按法定假日处理，普通法定末日得顺延；实际开门使这一特设入口消失 | 固定非节日周六及其后周一营业，未特别指定周六履行；c.4 §9 另无规定
theorem closedSaturday (convenience opened : Bool) (days : Nat)
    (allowed : opened → convenience) :
    (days>0 ∧ (days=0 ∨ (¬opened ∧ days=2))) ↔
    days=2 ∧ (¬convenience ∨ ¬opened) := by grind

--@ 24425 24427 | 普通图纸复制和制录均可，仍可能因经多数制定获批准张贴逾三十日后的不符规则而须拒收 | 无13B例外，经过日取期限届满后的整日，12A为裁量拒收
theorem planRefusal (duplicate proper majority approved conforms : Bool) (days : Nat) :
    (¬(¬duplicate ∨ ¬proper) ∧ majority ∧ approved ∧ days>30 ∧ ¬conforms) ↔
    duplicate ∧ proper ∧ majority ∧ approved ∧ days≥31 ∧ ¬conforms := by grind

def legacyPlan (prepared dated : Nat) (dead missing referenced : Bool) :=
  prepared<1916 ∨ dated<1916 ∨ ((dead ∨ missing) ∧ referenced)

--@ 24427 24428 | 普通规则已生效且原图不符，合格描本随交且无另需宣誓时，若只看制作年恰漏早署年或原制图人死亡或下落不明且先有引录的两路 | 制作年已知，未署日期以1916作非早年哨兵值，征费另计，死亡或失联分支均限列明制图者
theorem specialPlan (prepared dated : Nat) (dead missing referenced copy : Bool) :
    (legacyPlan prepared dated dead missing referenced ∧ copy ∧ ¬(prepared<1916 ∧ copy)) ↔
    prepared≥1916 ∧ copy ∧ (dated≤1915 ∨ (referenced ∧ (dead ∨ missing))) := by
  unfold legacyPlan;grind

--@ 24429 24441 24445 24446 | 普通编册路径收件与卷页编号时刻可异；Suffolk可省末栏但当事人索引仍自收件起24小时内，错从编号时算才放行的区间 | 固定可登记契据、接收与编号均批注，姓名正确，卷页号另在合理时间补，整小时，无节假日问题
theorem entryTime (received numbered indexed : Nat) (suffix suffolk : Bool) :
    ((suffolk ∨ suffix) ∧ ¬(indexed≤received+24) ∧ indexed≤numbered+24) ↔
      (suffix ∨ suffolk) ∧ received+25≤indexed ∧ numbered≥indexed-24 ∧ received<numbered := by grind

--@ 24429 24441 | 给出收件回执仍未编号时未被视为登记，事后改记须开放查阅且说明性质和日期 | 原始收件时间有效，两种编号方式，后续改记是独立合规变量，非判登记何时排斥第三人
theorem receiptOnly (received noBook instrument corrected inspect dated : Bool) :
    (received ∧ ¬(instrument ∨ ¬noBook) ∧ (corrected → inspect ∧ dated) ∧ ¬inspect) ↔
    received ∧ noBook ∧ ¬instrument ∧ ¬corrected ∧ ¬inspect := by grind

--@ 24447 24448 24455 | 法定处分他人地产名义让与人已知、真实当事人未载时入U，年度另作姓氏索引；已知夫妻的对外文书不得用惯用语代任一姓名 | 分作同登记处内外两份文件，年度复制已到期，未依性别推定其他家庭无权
theorem namesInUse (unknownU surname one two : Bool) :
    (unknownU ∧ surname ∧ (one ∨ two) ∧ ¬(one ∧ two)) ↔
    unknownU ∧ surname ∧ (one≠two) := by grind

--@ 24451 24459 24460 | 常规县登记处前一月费用须月首宣誓解缴，获准的年度索引及文员经费不能直接从上缴额抵扣 | 非Suffolk、未移转县，经费两项独立已核准，固定均为应缴费，无另行法定划转；按月序取首日
theorem noNetting (gross indexing clerical day : Nat) (sworn : Bool)
    (h : indexing+clerical≤gross) :
    (day=1 ∧ sworn ∧ gross-(indexing+clerical)=gross) ↔
      sworn ∧ day=1 ∧ indexing=0 ∧ clerical=0 := by grind

--@ 24438 24439 24440 | 同处登记有卷页转引的抵押变更须注边，异处原押处则需出示；税售产权解除的同处引用门与此不同 | 固定影响原权利且已登记，税售案同为异处时仅测试本登记员义务，排除其他通知
theorem marginalNotes (same shown cites : Bool) :
    let mortgage := (¬same ∧ shown) ∨ (same ∧ cites)
    let taxSale := same ∧ cites
    (mortgage ∧ ¬taxSale) ↔ ¬same ∧ shown := by grind

--@ 24430 24442 | 一对联邦税留置通知与解除同处办理各五美元，不因土地已注册改变，历史认证和撤回法定登记不加费 | 联邦文书均经所列官员认证，c.9 §27要求的历史通知，文件项数各二，排除其他服务
theorem federalNotices (registered same certified : Bool) (historic budget : Nat) :
    let charge := (if registered then 5 else 5) + 5 + historic*0
    (same ∧ certified ∧ charge≤budget) ↔ certified ∧ same ∧ 10≤budget := by
  cases registered <;> simp <;> grind

--@ 24432 24442 | 联邦继承税缴款证据走申请者先行宣誓，已认证联邦留置通知无需追加宣誓，两者的差异并非有无官方来源 | 两份文书由同申请人递交，前者凭证真实且宣誓若有即适格，后者依法认证，不排除其他准入途径
theorem differentAttestation (sworn certified extra : Bool) :
    ((certified ∧ ¬extra) ∧ ¬sworn) ↔
    certified ∧ ¬(sworn ∨ extra) := by grind

--@ 24443 | 1898年破产法及修正法旧制的申请书认证本可省附表，但须先有申请且所在区有土地利益；不能仅凭现行破产案编号套用 | 仅历史路径，列明主体，未判过渡适用及当前联邦效力
theorem oldBankruptcy (old filed owns interest cert : Bool) :
    ((filed ∧ cert) ∧ ¬(old ∧ filed ∧ cert ∧ (owns ∨ interest))) ↔
    filed ∧ cert ∧ (¬old ∨ (¬owns ∧ ¬interest)) := by grind

--@ 24444 | 评税委员会书面调件排除两县，可选完整摘录卡替代，故未给副本并不推出违反本项供件义务 | 固定当地登记、产权有关、税务记录必需，非个人另交信息表
theorem assessorException (dukes nantucket written copies card : Bool) :
    (((¬dukes ∧ ¬nantucket ∧ written) → copies ∨ card) ∧ ¬copies) ↔
    ¬copies ∧ (dukes ∨ nantucket ∨ ¬written ∨ card) := by grind

--@ 24453 24454 | 同份慈善信托契据收录后，六十日内邮告税务并不能补足备案时立即向福利部门报告 | 当日收录，限登记员职责，非个人医疗援助转让义务；即时报告以独立事实表示
theorem charityTrust (mailed : Bool) (elapsed : Nat) (prompt : Bool) :
    ((mailed ∧ elapsed≤60) ∧ ¬((mailed ∧ elapsed≤60) ∧ prompt)) ↔
    mailed ∧ elapsed<61 ∧ ¬prompt := by grind

--@ 24454 | 医疗援助受助人为不动产转让人的情形，现行118E第13A只涉非急性医院费率，第29另有转让通知；只按号码寻找该义务会漏报 | 仅给出13A现文无该条款时的查找差异，固定实际转让者、无其他抗辩，未自动纠正36章32条或推广至单纯受让人
theorem mismatchedReference (recipient grantor notice : Bool) :
    let crossReferenceOnly := False
    let independent := recipient ∧ grantor
    ((crossReferenceOnly → notice) ∧ ¬(independent → notice)) ↔
    recipient ∧ grantor ∧ ¬notice := by grind


--@ 24422 24431 24434 24469 | Suffolk登记员因经大陪审团提呈并定罪的失职或身心不能，经合理通知由高院免职，已录缺证仍由继任补，整卷签署前仍应注明涂改 | 免职已执行且继任就职，固定有涂改、仅整卷认证、其他事项齐，卷上签名合法性独立
theorem successorRecord (guilty unable notice signed noted : Bool) :
    ((guilty ∨ unable) ∧ notice ∧ signed ∧ ¬(signed ∧ noted)) ↔
    (guilty ∨ unable) ∧ notice ∧ signed ∧ ¬noted := by grind

--@ 24433 24435 24436 | 已模糊的旧记录经有权人要求须制认证副本，难辨签名下补打姓名不代替由有权人员印盖签样 | 仅第三类办公室助手印盖、无手签，补名由登记员操作，原副相注和认证内容齐
theorem authorizedCopy (direction interested illegible named designated : Bool) :
    ((direction ∨ interested) ∧ (illegible ∧ named) ∧ ¬(named ∧ designated)) ↔
    (interested ∨ direction) ∧ illegible ∧ named ∧ ¬designated := by grind

--@ 24437 24470 | 登记员和警长同为次年一月首个周三开始六年并延至继任合格，任期届满后可只一方续任 | 同期首日为0，按周年月序，两人均就职且未提前离任，继任资格各自独立
theorem pairedTerms (month : Nat) (regSuccess sheriffSuccess : Bool) :
    ((month<6*12 ∨ ¬regSuccess) ∧ ¬(month<6*12 ∨ ¬sheriffSuccess)) ↔
    month≥72 ∧ ¬regSuccess ∧ sheriffSuccess := by grind

--@ 24456 24458 | Suffolk登记员薪按高院助理法官四分之三全包，不能另收其指导的本处产权工作费，合计数相等不能代替禁收 | 仅条文所列基额，无其他调整，法官薪为四倍单位，未另索费
theorem titleCompensation (units salary titleFee : Nat)
    (h : 4*(salary+titleFee)=3*(4*units)) :
    (titleFee=0 ↔ salary=3*units) ∧ salary≤3*units := by omega

--@ 24462 24463 | 县管登记处科技附加费五美元自2030年7月起改归普通基金，技术采购兼容性规制不随资金去向消失 | 限2003年3月15日后确属收费项目，两个候选基金，日序YYYYMMDD，未涵盖州管处的独立条款
theorem countyTechnology (date instruments : Nat) (compatible : Bool) (h : instruments>0) :
    let ordinary := if date≥20300701 then 5*instruments else 0
    let dedicated := if date<20300701 then 5*instruments else 0
    (ordinary>0 ∧ dedicated=0 ∧ ¬compatible) ↔ date≥20300701 ∧ ¬compatible := by
  split <;> split <;> grind

--@ 24464 24465 | 同为书面登记的第二副职，Suffolk连续十年才需事由，Norfolk仍可随意免且其行政助理同薪 | 各县各一人，仅本章限制，排除劳动合同等外部保障
theorem secondAssistant (years second admin : Nat) (cause : Bool) :
    (second=admin ∧ ¬(years<10 ∨ cause)) ↔
    admin=second ∧ years≥10 ∧ ¬cause := by grind

--@ 24466 24467 | Worcester第二副职任用批准与首席书记认证授权的书面登记互不替代；同样可随时撤但后者须同式 | 仅36章6、7条文本路径，涉及已撤县先外部确定继受机关，不认定现在须找原县委员
theorem worcesterAttest (approved written revoked : Bool) :
    ((approved ∨ (written ∧ ¬revoked)) ∧ ¬approved) ↔
      written ∧ ¬revoked ∧ ¬approved := by grind

-- Sheriffs.
--@ 24471 24492 | 未履行民事判决通知后三十日全额含合理成本，与保证不足证书后二十日有合理事由并补保是独立免职判断 | 设两种程序均已依法触发，行为于同一相对日完成；另区分30章18条补新保三十日，不评价人身执行
theorem removalWindows (day debt costs paid : Nat) (cause security : Bool) :
    ((day≤30 ∧ debt+costs≤paid) ∧ ¬(cause ∧ security ∧ day≤20)) ↔
     day≤30 ∧ debt≤paid ∧ costs≤paid-debt ∧ (¬cause ∨ ¬security ∨ 21≤day) := by grind

--@ 24492 | 补保及时有由可避所列免职条件不当然免每整月150美元罚没 | 假设确有怠于提供的完整月数，罚没须检察长诉，二十日自收证另起，不推迟延的计算起点
theorem cureAndForfeit (months day : Nat) (cause security : Bool) :
    (cause ∧ security ∧ day≤20 ∧ 150*months≥450) ↔
    cause ∧ security ∧ day<21 ∧ months≥3 := by grind

--@ 24493 24494 | 付费申请即可获可作证据的认证保函副本，未必已有以州财长名义起诉的判决或破产遗产获准请求，争执签立可另索正本 | 限因公保条件违反的债权，以自费诉；争执仅触发法院裁量
theorem bondCopy (paid judgment insolvent allowed dispute : Bool) :
    (paid ∧ ¬(judgment ∨ (insolvent ∧ allowed)) ∧ dispute) ↔
    dispute ∧ paid ∧ ¬judgment ∧ (¬insolvent ∨ ¬allowed) := by grind

--@ 24472 24473 24476 | 仅为当事镇居民不排斥本县送达，警长本人为当事人时必由警长执行的文书改邻县；无须官送且已认证副本的通知另有初证效 | 限三种送达文字路径，案件均有当事镇，适格人员，非职务人员可替代的送达不套邻县规则
theorem neighboringService (party compulsory attested : Bool) :
    let adjacent := party ∧ compulsory
    let residentRoute := ¬party ∧ compulsory
    let primaFacie := ¬compulsory ∧ attested
    ((adjacent ∨ residentRoute ∨ primaFacie) ∧ ¬adjacent) ↔
    (compulsory ∧ ¬party) ∨ (¬compulsory ∧ attested) := by grind

--@ 24474 24477 | 仅受邀出席本县高院开庭不生法庭监督义务，若同时维护治安或发生民事在押逃脱另可求适当协助 | 其他刑事、破坏治安拘捕及抢夺分支皆无，只论37章的权限
theorem courtAttendance (requested peace escaped supervised : Bool) :
    (requested ∧ ¬supervised ∧ ¬(peace ∨ escaped)) ↔
    requested ∧ ¬(supervised ∨ peace ∨ escaped) := by grind

--@ 24475 24489 24490 | 已宣誓合格的特别警长因原警长暂不能履职可代行，空缺时仍须先按警长要求给保；原副手在手令状不随之失效 | 特别职初始所需保函已给，主管已书面通报，原副手在任，令状原有效
theorem specialVacancy (vacant unable specialQualified bond held : Bool) :
    ((vacant ∧ held) ∧ ¬(specialQualified ∧ ((¬vacant ∧ unable) ∨ (vacant ∧ bond)))) ↔
    vacant ∧ held ∧ (¬specialQualified ∨ ¬bond) := by grind

--@ 24487 24488 | 受雇全职副手须发照片证件，宣誓前不得执行公务，发证与执行一项合规不保证另一项合规 | 已任命且实际拟执行，兼职仅不触本节强制证件，不推免其他要求
theorem deputyCard (fullTime photo oath : Bool) :
    ((fullTime → photo) ∧ ¬oath) ↔ (¬fullTime ∨ photo) ∧ ¬oath := by grind

--@ 24478 24481 24482 | 同为州雇员且有凭证，楠塔基特警长仅囚犯运输实际旅费补偿后达到杜克斯无旅费基薪须29681美元 | 两项基薪按条文数，不计居住福利，运输限往返拘押场所，州报销另须凭证
theorem islandPay (prison other : Nat) (verified : Bool) :
    (120846 + (if verified then prison else 0) ≥ 150527 ∧ prison+other<40000) ↔
    verified ∧ prison≥29681 ∧ prison+other≤39999 := by
  cases verified <;> simp <;> omega

--@ 24483 24486 | 收取24条运输款的县财长上年支出报告三月一日截止，警长费用宣誓账六月十五截止，三月二日至六月十五可能仅第一项迟 | 同日递交，两类义务均适用，无特殊会计例外，月日有效且不顺延；账户利息只可用于24条
theorem twoAccounts (date principal interest spent : Nat) (onlyTransport : Bool) :
    (¬(date≤301) ∧ date≤615 ∧ onlyTransport ∧ spent≤principal+interest) ↔
    302≤date ∧ date≤615 ∧ onlyTransport ∧ spent-principal≤interest := by grind


-- County duties. All powers depend on a continuing office or qualified successor.
--@ 24255 25339 24268 | 跨县潮界随邻镇岸线变化，县图更新仍须把州务卿所交原图两个月内退回；县界位置与隔水并行管辖可并存 | 固定州属海水、两滨海镇各在一县，变化应当入图且原图已收到，合格工程师操作
theorem coastalMaps (county town months : Nat) (separated concurrent : Bool) :
    (county=town ∧ (separated → concurrent) ∧ separated ∧ ¬(months≤2)) ↔
    town=county ∧ separated ∧ concurrent ∧ months≥3 := by grind

--@ 24256 24257 24284 24283 | 县内续会原到场人仍须到，临时书记宣誓交卷并非年度呈送替代，非全票时还须逐人记票 | 书记及代理均缺席、正式续会，选择临时书记，完整记录与次年一月十五日前核证转交分别测试
theorem temporaryRecord (appears sworn handed unanimous votes : Bool) (jan : Nat) :
    (appears ∧ sworn ∧ handed ∧ ¬((¬unanimous → votes) ∧ jan≤15)) ↔
    appears ∧ sworn ∧ handed ∧ ((¬unanimous ∧ ¬votes) ∨ jan≥16) := by grind

--@ 24285 24286 24288 24287 | 县案摘要沿用案号，案内文书另行连续编号；终局涉地产裁判须全录，付款命令还应按拨款列受领人和金额 | 一个案件有裁判和付款命令，受领人金额已列，案卷前两份顺序，非无令合同副本
theorem docketAndFile (caseNo abstractNo first next : Nat) (full appropriation : Bool) :
    (caseNo=abstractNo ∧ next=first+1 ∧ full ∧ appropriation) ↔
    abstractNo=caseNo ∧ next>first ∧ next≤first+1 ∧ full ∧ appropriation := by grind

--@ 24259 | 扰乱会议造成中断或公然直接蔑视均可处罚，五元罚款与十二小时拘束择一，逐项上限会误放两项并罚 | 固定开会期间真实扰乱，有权行使裁量，不把冒犯性观点等同扰乱，零表示未选
theorem meetingPenalty (fine hours : Nat) (interrupt contempt : Bool) :
    ((interrupt ∨ contempt) ∧ fine≤5 ∧ hours≤12 ∧
      ¬((fine≤5 ∧ hours=0) ∨ (hours≤12 ∧ fine=0))) ↔
    (interrupt ∨ contempt) ∧ 1≤fine ∧ fine≤5 ∧ 1≤hours ∧ hours≤12 := by grind

def countySale (written publication hearing contract : Nat) :=
  written+90≤contract ∧ publication+14≤hearing ∧
  hearing+45≤contract ∧ contract≤hearing+60

--@ 24260 | 县有地出售书面告知至少九十日，听证在签前45至60日且最晚公告至少提前14日；存在可用听证日充要为通知合格及最晚公告距签约至少59日 | 州优先及市镇次优先均已拒，独立估价与两报两次合规，天为可用日，非羁押用地
theorem saleWindow (written publication contract : Nat) :
    (∃ hearing, countySale written publication hearing contract) ↔
      written+90≤contract ∧ publication+59≤contract := by
  constructor
  · rintro ⟨h, e⟩;unfold countySale at e;omega
  · intro h;exact ⟨contract-45, by unfold countySale;omega⟩

--@ 24260 | 违反该程序使合同可撤销，交付契据日之后方受本款起诉阻却，不推出自动无效 | 固定已交付且无其他诉障，限就本条程序违法起诉
theorem deedBar (w p h contract delivery filed : Nat) (seq : contract≤delivery) :
    (¬countySale w p h contract ∧ contract≤filed ∧ ¬(filed>delivery)) ↔
    (contract≤filed ∧ filed≤delivery) ∧
    (w+90>contract ∨ p+14>h ∨ h+45>contract ∨ contract>h+60) ∧ contract≤delivery := by
  unfold countySale;omega

--@ 24261 24262 24277 24282 | 三名普通县委员中开支单须多数核准，另聘长者与残障事务顾问即使均同意也不能把一票补成两票 | 两条均已接纳、会期内、月首列项核签，顾问不兼实职；残障事务顾问无薪，两者均无政府表决权
theorem nonVotingAdvisers (formal advisers : Nat) (h : formal≤3) (k : advisers≤2) :
    (2*(formal+advisers)>3 ∧ ¬(2*formal>3)) ↔
    (formal=1 ∧ advisers≥1) ∨ (formal=0 ∧ advisers=2) := by omega

--@ 24263 24269 24271 | 代行县委员权力的公职人员无另规时也负宣誓后立即回报，故意违责可触发50至1000美元没收 | 固定依法须在其面前宣誓的官员，实际违责且已由检察长提诉，未判非故意疏忽
theorem countyReturn (exercising override reported wilful : Bool) (penalty : Nat) :
    (¬((exercising ∧ ¬override) → reported) ∧ wilful ∧ 50≤penalty ∧ penalty≤1000) ↔
    exercising ∧ ¬override ∧ ¬reported ∧ wilful ∧ 50≤penalty ∧ penalty-50≤950 := by grind

--@ 24264 24423 | 在含法定假日的比较中，仅非假日周六实际开放的常规县机关与登记处出现差异，前者文字不要求关门才顺延，后者特设准假日规则要求关门 | 比较两项特设规则触发，不裁定同一登记处叠受两条时的优先；固定均系合法开放选项，普通末日，下一营业日周一
theorem saturdayReadings (saturday closed holiday : Bool) (delay : Nat) :
    ((saturday ∨ holiday) ∧ delay=2 ∧ ¬(holiday ∨ (saturday ∧ closed))) ↔
    saturday ∧ ¬holiday ∧ ¬closed ∧ delay=2 := by grind

--@ 24266 24267 | 与县无利害的申请会外收件可具结，驳回且应付费时按每委员日3美元及往返每英里5美分，催告后令状再加通知令费 | 整委员日及合计英里，已有拒付且无充分反因，均按美分；特别会另分摊
theorem countyCosts (days miles surcharge budget : Nat) (security returns : Bool) :
    (security ∧ returns ∧ 300*days+5*miles+surcharge≤budget) ↔
    security ∧ returns ∧ surcharge≤budget ∧ 5*(60*days+miles)≤budget-surcharge := by grind

--@ 24272 24273 | 县受赠款受捐者另定例外，不能据此免获批的联邦补助专户及限用途 | 同一县财长，礼赠属县公益，用款指令已齐，补助已获批，分别查资金管理
theorem grantFunds (donor listed separate purpose : Bool) :
    ((donor ∨ listed) ∧ ¬(separate ∧ purpose) ∧ ¬listed) ↔
    donor ∧ ¬listed ∧ (¬separate ∨ ¬purpose) := by grind

--@ 24274 | 开敞地收购与征收同有拨款及部门批准门，无保护委员会的三席镇行政委员会最少两票，惟农地不得走本条征收 | 已获拨款、部门批准、必要性且在县内；固定全体三名行政委员投票，农业按128章1A判定
theorem agriculturalTaking (yes : Nat) (farm : Bool) :
    (3*yes≥2*3 ∧ ¬(3*yes≥2*3 ∧ ¬farm)) ↔ 2≤yes ∧ farm := by grind

--@ 24275 24260 | 法院责令新建矫正设施后，州拨款且附款条件满足才转建筑责任，移交前由县扩建另须计划获批 | 非Dukes、Suffolk，未由州直接新建，原县制下具备专项额度，另有移转法者不据此判现责
theorem constructionShift (appropriated conditions approved : Bool) :
    (¬(appropriated ∧ conditions) ∧ ¬approved) ↔
    (¬appropriated ∨ ¬conditions) ∧ ¬approved := by grind

--@ 24278 24279 | 诺福克县仅接受后才走1976年7月、1977年1月与4月阶梯，较旧基数提高至少550美元的首期为1977年1月 | 仅比较表列历史年薪，按美分及有效年月，不作当前实发
theorem historicPay (date : Nat) (accepted : Bool) :
    let base := 879973
    let pay := if ¬accepted ∨ date<197607 then base else
      if date<197701 then 909973 else if date<197704 then 934973 else 964973
    (pay≥base+55000) ↔ accepted ∧ date≥197701 := by
  dsimp;split <;> simp <;> grind


-- Town meeting. Signatures have already passed the stipulated documentary
-- checks. An agenda item and compulsory convocation are distinct outcomes.
def insertSpecial (electors names : Nat) := names≥100 ∨ 10*names≥electors
def callSpecial (electors names : Nat) := names≥200 ∨ 5*names≥electors

--@ 24516 24519 | 有效书请足以强制召集特别镇会必够列题及达到拒召时治安法官途径人数门，反之不足的区间严格落在两门之间 | 无理拒绝是另行事实，适格书请、住址和核名齐，治安法官仅可召集；百分比用整数交叉乘
theorem voterThreshold (electors names : Nat) (refused : Bool) :
    (callSpecial electors names → insertSpecial electors names) ∧
    ((refused ∧ insertSpecial electors names ∧ ¬callSpecial electors names) ↔
      refused ∧ names<200 ∧ 5*names<electors ∧ (names≥100 ∨ electors≤10*names)) := by
  unfold callSpecial insertSpecial;grind

--@ 24516 | 大镇把两路题数门误合取时恰漏签名达百但不足十分一，小镇反向漏满十分一未满百，恰在总数991到1000时合取不影响任何签名输入 | 正数镇，登记并核证人数不超总数，比较假想编码与特别镇会列题条款
theorem signaturesInvariant (electors : Nat) (positive : 0<electors) :
    (∀ names : Nat, names≤electors →
      (insertSpecial electors names ↔ names≥100 ∧ 10*names≥electors)) ↔ electors=1000 ∨
       (990<electors ∧ electors<1000) := by
  unfold insertSpecial
  constructor
  · intro h
    have a := h 99
    have b := h 100
    have c := h electors
    omega
  · intro h names hn; omega

--@ 24516 | 法定签名请求后45日内举行特别镇会与提前14天通知共同要求最迟第31日公告，第32日再通知已无法按原期举行 | 无紧急中止、不可抗力或特别法，日序从收件0起，普通会议和特别选举七日规则不得套用
theorem warrantDay (posted : Nat) :
    (∃ held : Nat, held≤45 ∧ posted+14≤held) ↔ posted≤31 := by
  constructor
  · rintro ⟨held,h⟩;omega
  · intro h;exact ⟨45,by omega⟩

--@ 24516 24521 24524 | 分会场音响互通及获任助理主持均不能替代主主持人准许发言，缺空间排除选民时同日休会或磋商后十四日内另期 | 已有被排除选民且主持人认定，另期设施足，含分会场申请发言，只测次日后续会
theorem parallelSites (linked appointed leave consulted : Bool) (delay : Nat) :
    (linked ∧ appointed ∧ ¬(appointed ∧ leave) ∧ consulted ∧ delay>0 ∧ delay≤14) ↔
    linked ∧ appointed ∧ ¬leave ∧ consulted ∧ 1≤delay ∧ delay<15 := by grind

--@ 24517 | 紧急情形结束后五天内首度续会声明，地点未定时选址和补告均三天内且初报十天，若在最后一天宣布则对应总界为八日与十五日 | 当日宣布且宣告，合规协商、单次不超30天，无续期，其他通知齐，日序从紧急结束起
theorem emergencyLocation (declare choose amend report duration : Nat) (h : declare=5)
    (seq : declare≤choose ∧ choose≤amend ∧ declare≤report) :
    (declare≤5 ∧ choose≤declare+3 ∧ amend≤declare+3 ∧ report≤declare+10 ∧ duration≤30) ↔
    choose≤8 ∧ amend≤8 ∧ report≤15 ∧ duration≤30 := by omega

--@ 24518 24519 24521 | 全无行政委员又无书记的空缺路径与无理拒召不同，治安法官依后条方式实际召集且无其他优先主持者时可先主持 | 一百人书请已齐且无在任主持人，空缺案不假设拒绝，法官先主持到主持人选出
theorem callingJustice (noSelectmen clerk refused called : Bool) :
    (((noSelectmen ∧ ¬clerk) ∨ refused) ∧ called ∧ ¬refused) ↔
    noSelectmen ∧ ¬clerk ∧ called ∧ ¬refused := by grind

--@ 24525 | 名在投票册或持合格注册官证明均须收票，错误合取恰漏只持证者及仅名在册者 | 限依法可在本次镇会投票者，无其他资格争议，不称行政系统实际误码
theorem voterAccess (listed certificate : Bool) :
    ((listed ∨ certificate) ∧ ¬(listed ∧ certificate)) ↔
      (listed ∧ ¬certificate) ∨ (¬listed ∧ certificate) := by grind

--@ 24522 24525 | 已合格列册的六名立即质疑，再加一名仅持注册官证明的适格者时，漏算该人恰能抹掉默认核票门；收票与质疑人数分别验证 | 无其他核验办法，七人为不同的适格投票者且立即质疑，未从收票条文本身推定额外资格
theorem sevenChallenges (listed : Nat) (certificate objects : Bool) :
    (certificate ∧ objects ∧ listed<7 ∧ listed+1≥7) ↔
    certificate ∧ objects ∧ listed=6 := by grind

--@ 24522 | 代表制镇会同意秘密票所需三分之二，分母为出席且投票者，缺席或弃权误计入时的差异精确由余量给出 | 正数有效票，非计票豁免条款，弃权不得为负
theorem secretMargin (yes no abstain : Nat) :
    (3*yes≥2*(yes+no) ∧ ¬(3*yes≥2*(yes+no+abstain))) ↔
    2*no≤yes ∧ yes-2*no<2*abstain := by omega

--@ 24523 | 州税分配估值严格超百万才强制订委员会章程，未设委员会时提交预算仍由行政委员承担 | 固定未设，年度镇会，按美元，未判其他预算义务
theorem committeeBudget (value : Nat) (bylaw submitted : Bool) :
    ((value>1000000 → bylaw) ∧ submitted ∧ ¬bylaw) ↔
    value≤1000000 ∧ ¬bylaw ∧ submitted := by grind

--@ 24524 | 主持人警告后实际持续扰乱才进入退场指令路径，拒不退出又是命移离前提，只有冒犯性批评不足 | 只算程序门，不判拘束合法或用力，持续扰乱独立于批评内容；参照Barron，区分镇会与行政会议
theorem warningStages (warned persists ordered refused criticism : Bool) :
    let direct := warned ∧ persists
    let remove := direct ∧ ordered ∧ refused
    ((direct ∧ ¬remove) ↔ warned ∧ persists ∧ (¬ordered ∨ ¬refused)) ∧
    (criticism ∧ ¬persists → ¬remove) := by grind

--@ 24528 24529 24521 | 投票区制度年选提前七十日与官方选票一年任主持人选择提前三十日不同，分区回报齐即须计票宣告 | 镇已划区，分区按既有法有效；比较另作年选制度决定的同日提前量，不延伸特殊选举
theorem precinctVote (before : Nat) (returns canvassed declared : Bool) :
    ((before≥30 ∧ ¬(before≥70)) ∧ ¬(returns → canvassed ∧ declared)) ↔
    30≤before ∧ before≤69 ∧ returns ∧ (¬canvassed ∨ ¬declared) := by grind

def absenceException (adopted certified audio video transcript : Bool) (missed : Nat) :=
  adopted ∧ certified ∧ (audio ∨ video ∨ transcript) ∧ missed≤1

--@ 24532 | 已采纳地区的一次缺席补阅须书证且音频、视频、笔录至少一项，个人可免仅因缺席失格仍不能修复听证法定人数 | 有证据场次，确已读全部证据并于表决前签证归档，无地方加严，无其他失格，法定人数为外给
theorem absentMember (missed present quorum : Nat) (audio video transcript : Bool)
    (h : missed>0) :
    (absenceException true true audio video transcript missed ∧ ¬(present≥quorum)) ↔
      missed=1 ∧ (audio ∨ video ∨ transcript) ∧ present<quorum := by
  unfold absenceException;grind

--@ 24515 24527 24536 24533 | 适用默认市制且无冲突规定，市长主持上院不得投票；任命被拒须一个月内重提，代理即使急迫仍不得永久任命 | 比较原市长被拒与之后依法代理的角色，排除特许状改制，仅任命门
theorem mayoralLimits (vote urgent permanent acting : Bool) (months : Nat) :
    (¬vote ∧ months≤1 ∧ acting ∧ ¬(¬acting ∨ (urgent ∧ ¬permanent))) ↔
      ¬vote ∧ months<2 ∧ acting ∧ (¬urgent ∨ permanent) := by grind

--@ 24534 24535 | 两院选官排除送市长规则但仍须唱名口头并逐人答复及记录，普通两院决议遭否决须分院各过三分之二 | 选官答复可声明不投，决议两院各三人全投，否决及时，非预算拨款，累计四赞成不能替代分院门
theorem chamberVeto (a b : Nat) (voice roll record : Bool) (h : a+b=4) :
    (voice ∧ roll ∧ record ∧ 3*a≥2*3 ∧ 3*b≥2*3) ↔
    voice ∧ roll ∧ record ∧ a=2 ∧ b=2 := by grind

--@ 24537 24536 | 已采纳第六条且市长未选出，已有当选上院成员须发选举令，临任职责至选出且宣誓；未宣誓不等于能作永久任命 | 上院主席有效在任，按第五条限制适用的假设，不从特别章程外推
theorem interimElection (members : Nat) (chosen sworn permanent : Bool) :
    (members>0 ∧ chosen ∧ ¬(chosen ∧ sworn) ∧ ¬permanent) ↔
    members≥1 ∧ chosen ∧ ¬sworn ∧ ¬permanent := by grind

--@ 24538 24539 24540 | 议员同任无酬职须有采纳基础，议会任命的本市有薪职位任期内不可借薪酬选择规避；改薪不得当年生效 | 无酬与有薪两职位分开，排除其他专法，处于同届且改薪在允许时段，任职与领取分开
theorem dualOffices (accepted emolument byCouncil salaried : Bool) (voteYear effective : Nat) :
    ((accepted ∧ ¬emolument) ∧ ¬(byCouncil ∧ salaried) ∧ voteYear<effective) ↔
    accepted ∧ ¬emolument ∧ (¬byCouncil ∨ ¬salaried) ∧ effective≥voteYear+1 := by grind

--@ 24541 | 市议会任命者如属公务员法即排除普通有因免职路径；否则公开听证前书面通知刚满十四日可达程序门 | 固定仅本条，无其他特别规定，非当然免职
theorem causeHearing (service cause openHearing : Bool) (sent heard : Nat) (seq : sent≤heard) :
    (¬service ∧ cause ∧ openHearing ∧ sent+14≤heard) ↔
      ¬service ∧ cause ∧ openHearing ∧ heard-sent>13 ∧ sent≤heard := by grind

--@ 24542 24543 | 法定通常二至六月间年会与投票日可前可后，合用通告最多相差35日，投票地点即使另有地方章程也须镇内 | 两日期为同年日序，地方章程已准普通事务镇外，非灾情延期和特别法
theorem commonWarrant (ballot meeting : Nat) (inside : Bool) :
    (inside ∧ ballot≤meeting+35 ∧ meeting≤ballot+35) ↔
     inside ∧ ballot-meeting+ (meeting-ballot) ≤ 35 := by grind


-- Eminent domain. Objections to validity, amount, payment and physical
-- possession are four different questions.

--@ 27423 27429 | 征收令不含树木与建筑物须给合理移走期限，逾期树木放弃，建筑物估值不低于拍费仍须先五日公告拍卖 | 均在征收地上且所有人逾期未移，未推树木与建筑物同时丧失权利，低值时可免拍
theorem removableAssets (value costs prior : Nat) (expired excludes : Bool) :
    (expired ∧ excludes ∧ ¬(value<costs) ∧ ¬(prior≥5)) ↔
    expired ∧ excludes ∧ costs≤value ∧ prior≤4 := by grind

--@ 27436 27447 27460 | 镇通常由行政委员征收，决定后30日内应在每一所属区录入，已注册部分土地完全产权被征还须给余地新证 | 固定两登记区、无权力替代、各已核证，部分fee simple，不断定逾期当然无效
theorem twoRegistries (a b : Nat) (selectmen memo newTitle : Bool) :
    (selectmen ∧ a≤30 ∧ b≤30 ∧ memo ∧ newTitle) ↔
    selectmen ∧ max a b≤30 ∧ memo ∧ newTitle := by grind

--@ 27447 27477 27485 | 已占用住宅收到七C通知后四个月内仍受八B腾退保护，即使另给三十日挂号入场通知且遭拒 | 固定征收时已作住宅的有权受通知者，计已满周年月与另行完整日，不以月作30日，未推两种令互相抵销
theorem homeEntry (noticeDays elapsedMonths : Nat) (refused serves : Bool) :
    ((noticeDays≥30 ∧ refused) ∧ ¬(serves ∧ elapsedMonths≥4)) ↔
    noticeDays>29 ∧ refused ∧ (¬serves ∨ elapsedMonths≤3) := by grind

--@ 27468 | 非专门奉献公园连续公用达二十年用于拓路，公告三十日内十人书请改变同意推定，城市表决另须提前十四日公告 | 假设符合本条公共公园分支，既非45章镇立公园亦无独立否决，未判州宪法97条或另法
theorem parkPetition (years names filed prior : Nat) :
    let demanded := years≥20 ∧ names≥10 ∧ filed≤30
    (demanded ∧ ¬(prior≥14)) ↔
     years≥20 ∧ names>9 ∧ filed<31 ∧ prior≤13 := by grind

--@ 27469 27470 27471 | 私营公司无主同意欲取历史认证农地地役权，三十日预告不替代专门立法许可或农地主听证；替代证据获采须豁免 | 三门均适用，排除公路等例外及原电信能源部门授权，替代地为非农无已占建筑可用地
theorem farmLandmark (days : Nat) (leave hearing introduced accepted : Bool) :
    let cleared := days≥30 ∧ leave ∧ hearing ∧ ¬(introduced ∧ accepted)
    (days≥30 ∧ ¬cleared) ↔
    days≥30 ∧ (¬leave ∨ ¬hearing ∨ (introduced ∧ accepted)) := by grind

--@ 27470 27471 24274 | 县为开敞地征农地不受5C一般预告，亦不能因经5B听证且没接受替代证据反获34章25条权限 | 固定本州内非公路、非电信能源授权，无主同意，实际农业用途，必要性审批拨款齐，未论买卖
theorem specificCountyBar (county farm hearing alternative : Bool) (notice : Nat) :
    ((county ∨ notice≥30) ∧ hearing ∧ ¬alternative ∧ county ∧ ¬(county ∧ ¬farm)) ↔
      county ∧ farm ∧ hearing ∧ ¬alternative := by grind

def authorityAward (months : Nat) (grade filedCourt : Bool) :=
  months≤12 ∧ ¬grade ∧ ¬filedCourt

--@ 27426 27430 27474 | 铁路跨县同地块先向A县依7及11条有效请奖锁定后续高院县别；先行高院申请则排除第7条另行受理 | 一年内以周年月计，非159章平交道改废，适格主体，两县择一，无平行同日，A为首次行政申请地
theorem forumLock (months : Nat) (grade courtFirst chosenA : Bool) :
    let firstA := authorityAward months grade courtFirst
    (firstA ∧ ¬(firstA → chosenA)) ↔
    months≤12 ∧ ¬grade ∧ ¬courtFirst ∧ ¬chosenA := by
  unfold authorityAward;grind

--@ 27472 27475 | 政府征收原应同日定损，全体书请免等估价只许名义额，四个月内经估价修改；该特例利息起点在逾期时仍封顶四月 | 非7条公司，全员未放弃赔偿，估价已制并提交，按周年月计，非一般善因修改
theorem deferredAward (amended : Nat) (request nominal : Bool) :
    (request ∧ nominal ∧ min amended 4=4 ∧ amended≤4) ↔
    request ∧ nominal ∧ amended=4 := by grind

--@ 27475 | 全体书面放弃赔偿的不得估价与只请求先征的暂缓估价不同，不能从后一书请推出永免 | 两名适格者，另有双方先征请求，分别查明放弃
theorem valuationWaiver (early a b : Bool) :
    (early ∧ ¬(a ∧ b)) ↔ (early ∧ ¬a) ∨ (early ∧ ¬b) := by grind

def lastCheck (fromDemand : Bool) (request : Nat) :=
  if fromDemand then request+15 else 60

--@ 27476 27484 27447 | 通常录入即归属时，支票可择自归属六十日或自请求十五日，二者同终点恰在第45日请求，后一路可越过书面要约六十日界 | 请求自归属日起，普通已定额，无存款障碍，比较外部上界，并不免及时付款和另给书面要约
theorem checkWindow (request offer : Nat) :
    (lastCheck true request=lastCheck false request ↔ request=45) ∧
    ((offer<60 ∧ lastCheck true request>60) ↔ offer<60 ∧ request≥46) := by
  unfold lastCheck;simp <;> omega

--@ 27477 27478 27479 27480 | 名不明或无领款能力直接存财长，已给七C通知未领六十日者另须等额换票存入，两种存款均须另告征税员 | 仅6条款额，合理查明已作，无多人分摊障碍，第二路径已发7B票且无人领，第一路径不以可通知为条件
theorem depositNotice (unknown incapable unclaimed copied : Bool) (days : Nat) :
    let direct := unknown ∨ incapable
    let replacement := ¬direct ∧ unclaimed ∧ days≥60
    ((direct ∨ replacement) ∧ ¬copied) ↔
    (unknown ∨ incapable ∨ (unclaimed ∧ days>59)) ∧ ¬copied := by grind

--@ 27425 27456 27476 | 7B与36A均列在履行令入口，后者没有列入该款不影响效力清单；缺席于清单本身不能推导无效 | 只比较两处列举，36A判决上诉权已尽逾30日未付，依法受损且应共同列征收者，未判其他法源
theorem writLists (missedCheck unpaid : Bool) (days : Nat) :
    let overdue := unpaid ∧ days>30
    let enforcement := missedCheck ∨ overdue
    let savedByList := missedCheck
    (enforcement ∧ ¬savedByList) ↔ unpaid ∧ days≥31 ∧ ¬missedCheck := by grind


--@ 27484 27459 27434 | 收受部分款与挑战征收效力可并存，最终书面全面和解另论；及时有效挑战终结后六个月内仍可提赔偿申请 | Abuzahra案读法，已收部分款、第一诉及时、无另行弃权，限延展入口，未推挑战必胜
theorem partialPayment (accepted challenge timely finalSettlement : Bool) (months : Nat) :
    let extension := timely ∧ challenge ∧ months≤6
    (accepted ∧ ¬finalSettlement ∧ extension ∧ ¬(extension ∧ ¬accepted)) ↔
      accepted ∧ challenge ∧ timely ∧ ¬finalSettlement ∧ months<7 := by grind

def refundDue (paid award : Nat) := paid-award
def spreadBase (paid award : Nat) := award-paid

--@ 27481 27484 | 已收的部分款若低于终额，差额是余下利息本金且可收后续应税费；若高则须返差额，二者无共同正本金 | 同一申请人、同笔款，非未受领要约，费用及利率另算；相等时无正差额
theorem refundOrFurther (paid award : Nat) :
    min (refundDue paid award) (spreadBase paid award)=0 ∧
    (spreadBase paid award>0 ↔ paid<award) ∧
    (refundDue paid award>0 ↔ paid>award) ∧
    paid + spreadBase paid award = award + refundDue paid award := by
  unfold spreadBase refundDue;omega

--@ 27476 27481 27484 27457 | 若同一7B支票也是8A部分款，退款按7G年率百分之六与8A转37条周均年率，两套标价差异恰在确有超付且周均不等于600基点 | 条件性文义测试，计一整年且同一起点，非负基点整数，以万分之一美元作单位，固定均无其他优先法，不选择正确利率
theorem refundRates (paid award basis : Nat) (checkPaid proTanto : Bool) :
    (checkPaid ∧ proTanto ∧ 600 * refundDue paid award ≠ basis * refundDue paid award) ↔
    checkPaid ∧ proTanto ∧ paid>award ∧ basis≠600 := by
  unfold refundDue
  constructor
  · rintro ⟨hc,hp,hd⟩
    refine ⟨hc,hp,?_,?_⟩
    · by_cases h : paid>award
      · exact h
      · have hz : paid-award=0 := by omega
        simp [hz] at hd
    · intro he;apply hd;rw [he]
  · rintro ⟨hc,hp,hg,hb⟩
    exact ⟨hc,hp,fun e => hb (Nat.eq_of_mul_eq_mul_right (by omega : 0<paid-award) e.symm)⟩

--@ 27481 27484 27457 | 采用联储周截至2010年12月24日一年期恒定到期周均30基点为已知输入，返差一万美元的一年利息两读法相差570美元 | 算例非实际案件，沿用上题同笔双适用假设，仅比较给定利率，不作当年法适用判决
theorem historicalYield :
    600 * refundDue 110000 100000 = 600 * 10000 ∧
    30 * refundDue 110000 100000 = 30 * 10000 ∧
    600 * refundDue 110000 100000 - 30 * refundDue 110000 100000 = 570 * 10000 := by
  unfold refundDue;decide


-- Award and assessment periods.
--@ 27424 27486 27427 | 无直接取地的持续工程损害，有正式命令按命令日估价，无正式命令且非特定行为按初损日；通常均至完工归属 | 依法可赔的特殊独有损害，非水权、停用或撤令，排除受益扣减，初损晚于命令
theorem injuryDate (ordered injured complete today : Nat)
    (seq : ordered<injured ∧ injured≤complete) :
    ((ordered≤today ∧ ¬(injured≤today)) ↔
      ordered≤today ∧ today<injured ∧ today<complete) ∧
    (complete≤today → injured≤today ∧ ordered≤today) := by omega

--@ 27427 27454 | 免税用途征收在一月一日至六月三十日还计下一财年税，陪审裁决后当年税由法官另定 | 当财年税已按余日准确分摊，月日有效，无另行联邦加给，下一财年税非负
theorem taxOnTaking (date prorated following : Nat) (h : date≥101) :
    let gross := prorated + (if 101≤date ∧ date≤630 then following else 0)
    (gross>prorated ↔ date≤630 ∧ following≠0) := by
  split <;> omega

--@ 27428 27427 | 已知即将征收之房地在录令后两年内遭认定灾害，按灾前价与只取录令前价两口径何时有差额 | 文字模型，明确以旧联邦法总统认定为外给输入，已减损且无保险或其他补偿，不断言现行联邦认定自动匹配
theorem disasterBasis (months beforeOrder beforeLoss : Nat) (eligible : Bool) :
    let statutory := if eligible ∧ months≤24 then beforeLoss else beforeOrder
    (statutory≠beforeOrder ↔ eligible ∧ months<25 ∧ beforeLoss≠beforeOrder) := by
  split <;> grind

--@ 27432 27477 | 已征地者三年届满前至少六十日未收法定或其他通知时，延展支路取占有与实际通知两事件中较早者后六月 | 仅已逾一般期限、确已发生两事件、按同一日历周年月格点；事件的相对通知天数独立给定，无其他救济
theorem lateNotice (lead possession knowledge filed : Nat) (h : filed>36) :
    (filed≤36 ∨ (lead<60 ∧ filed≤min possession knowledge + 6)) ↔
    lead≤59 ∧ filed≤possession+6 ∧ filed≤knowledge+6 := by omega

--@ 27432 27449 27443 | 第31条首六月及余六月按一年文字合计12个月，若改读16条现期限最后六个月则受托人两候选窗口无交集 | 仅有或有余留权的占有人始终未诉、已妥任受托人，比较假定读法不选法律答案，按月0起的半开期间
theorem contingentRemainder (month : Nat) (trustee opted : Bool) :
    let oneYear := trustee ∧ ¬opted ∧ 6≤month ∧ month<12
    let endOfThree := trustee ∧ ¬opted ∧ 30≤month ∧ month<36
    ¬(oneYear ∧ endOfThree) ∧
    ((oneYear ∨ endOfThree) → month<36 ∧ ¬(12≤month ∧ month<30)) := by grind

--@ 27433 27434 27435 | 形式败诉重启与私人公司法定展期复活各一年，及时挑战权力终结后一般为六个月，不因三案同日而统一 | 三个独立案件共同周年月刻度，前案原及时，展期是未结非原址瑕疵改址，不将实体败诉当形式
theorem revivedClaims (months : Nat) (form statutory relocated : Bool) :
    ((form ∧ months≤12) ∧ (statutory ∧ ¬relocated ∧ months≤12) ∧ ¬(months≤6)) ↔
    form ∧ statutory ∧ ¬relocated ∧ 7≤months ∧ months≤12 := by grind

--@ 27437 27438 27440 | 共同权利可分诉，依法监护财产由监护人申请与另一权利人死亡未诉的遗产管理人任后一年不同 | 两份可分请求，无24至33条特殊分配，监护人仍在本身原期限内，死者原有资格，任期从任命日起
theorem coOwnerActions (guardian executor : Bool) (months : Nat) :
    (guardian ∧ ¬(executor ∧ months≤12)) ↔
    guardian ∧ (¬executor ∨ months≥13) := by grind

--@ 27439 27452 27455 | 州为被告，任何一方可请求加速；两方放弃陪审还须提交书面协议，撤回另可凭法院许可 | 均为14条案，仅看两人的独立同意，弃审同意不作撤诉同意；撤回路径另固定缺一人同意
theorem litigationChoices (asked waivedA waivedB writing leave : Bool) :
    (asked ∧ ¬(waivedA ∧ waivedB ∧ writing) ∧ (leave ∨ False)) ↔
    asked ∧ leave ∧ (¬waivedA ∨ ¬waivedB ∨ ¬writing) := by grind

--@ 27439 27456 27457 | 州败诉上诉权终结后30日付款门与从判决录入30日免判后利息门不同，书记七日送证仍可能跨过后一门 | 14条终局州判决，按天，测试免息例外而非有实际正利息，终结不早于录判，付款在终结后
theorem satisfactionClock (appeal dispatch paid : Nat) (h : appeal≤dispatch ∧ dispatch≤paid) :
    (dispatch≤appeal+7 ∧ paid≤appeal+30 ∧ ¬(paid≤30)) ↔
    dispatch-appeal≤7 ∧ paid-appeal≤30 ∧ paid≥31 ∧ appeal>0 := by omega

--@ 27441 27442 | 有期租户与返还权人整额损害入信托，独有损失与移收前利息分列，年收益先付原年租等余额归租户 | 收益足够且未届期，无其他年付款，双方已定受托人
theorem rentsAndIncome (whole separate accrued income rent : Nat) (h : rent≤income) :
    (whole+separate+accrued=whole ↔ separate=0 ∧ accrued=0) ∧
    rent+(income-rent)=income ∧ (income-rent>0 ↔ income>rent) := by omega

--@ 27443 27448 | 选受托人意见不合足以经申请触发遗嘱法院任命，不当然等于有未代表利益；如确属未代表，由法院准的代理费用从其分得款项扣 | 无其他不能选任原因，已提出适格申请，费用已批准且不足额问题排除，30条任命为裁量
theorem trustCosts (disagree unrepresented : Bool) (share costs : Nat) (h : costs≤share) :
    (disagree ∧ (if unrepresented then share-costs else share)=share) ↔
    disagree ∧ (¬unrepresented ∨ costs=0) := by
  cases unrepresented <;> simp <;> grind

--@ 27444 27445 27446 | 非24条同时不同权益，依命在下次回期前十四日送达两人合审，先定整额再按已认二比一分配，无损第三人列零 | 已认定前两人有权且比例可整分，另列第三人，法院已下令通知，未判未参加者受约束
theorem apportionment (days first second third gross : Nat) (h : first+second+third=gross) :
    (days=14 ∧ first=2*second ∧ third=0) ↔
    days=14 ∧ gross=3*second ∧ first+second=gross := by omega

--@ 27450 27451 | 抵押当事人提起须在听证至少十四日前通知其余抵押人，终判损害按抵押顺位清偿，次位足额且抵押人有余额须超过两债合计 | 恰两顺位均参诉且抵押已披露，第一债足额，未发生庭外偿还
theorem mortgageOrder (lead award senior junior : Nat) (h : senior≤award) :
    (lead≥14 ∧ min (award-senior) junior=junior ∧ award-senior-junior>0) ↔
      lead>13 ∧ award>senior+junior := by omega

--@ 27453 | 税值证据须三年全交且均在五年内全面重估后，按周年格点仅重估在四至五年前符合 | 政府主体，前三年度估值各落在一二三周年，重估与同龄年度估值同日视为非其后，五周年按含界
theorem assessedYears (age : Nat) (one two three : Bool) :
    (age≤5 ∧ one ∧ 1<age ∧ two ∧ 2<age ∧ three ∧ 3<age) ↔
    one ∧ two ∧ three ∧ (age=4 ∨ age=5) := by grind

--@ 27458 27484 | 已有裁额后诉求增加获准却未超另给的较高书面部分款要约时，通常诉费门与后续诉费门分流 | 仅比较38条与8A后续应税费用文字，非主张同一费用重复判；假设两基数可不同且要约未接受
theorem costBases (initial offer result : Nat) :
    ((result>initial) ∧ ¬(result>offer)) ↔
    initial<offer ∧ initial<result ∧ result≤offer := by omega

--@ 27461 27425 | 私人公司不履行担保义务有权人可按无效处理，10A所列7条等瑕疵不影响效力的文字未列40条 | 只谈该项可选择权，初始担保或经申请通知后须补担保未作，非自动宣告无效
theorem companySecurity (initial deficient further listed : Bool) :
    (listed ∧ ¬(initial ∧ (deficient → further))) ↔
    listed ∧ (¬initial ∨ (deficient ∧ ¬further)) := by grind

--@ 27462 27463 | 无及时高院申请使既裁额终定，催付后可诉；私人公司公路设施另逾三十日且经业主请求与至少48小时先告才可移 | 固定未付款、临街适格人、设施区段与公司通知地点合规，不妨碍继续收赔偿
theorem structuresAfterAward (court timelyRequest : Bool) (days hours : Nat) :
    (¬court ∧ ¬(¬court ∧ days>30 ∧ timelyRequest ∧ hours≥48)) ↔
    ¬court ∧ (days≤30 ∨ ¬timelyRequest ∨ hours<48) := by grind

--@ 27464 27461 | 私营公司合法放弃已征地役权，只有在最终定损前才可据此酌减，并不倒推初始担保已给 | 权利人未按无效处理，非完整产权，定损时刻独立，放弃不自动减额
theorem abandonedEasement (full secured : Bool) (abandon finalDate : Nat) :
    ((¬full ∧ abandon<finalDate) ∧ ¬secured) ↔
    ¬secured ∧ ¬full ∧ abandon+1≤finalDate := by grind

--@ 27465 27447 | 联邦价格谈不拢的第44条程序，终定后三十日内支付价值及费并录令才得产权，不能直接挪用第3条通常征收决定后三十日 | 限州法列示路径，适格目的和全通知已认定，接受付款非拒收提存，单一登记区
theorem federalDecree (order finalDate payment recorded : Nat)
    (h : order≤finalDate ∧ finalDate≤payment ∧ payment≤recorded) :
    (payment≤finalDate+30 ∧ recorded>order+30) ↔
    payment-finalDate≤30 ∧ recorded-order>30 := by omega

--@ 27466 | 取地消灭税留置且征收员在付裁额前书请才优先扣，余额正好少一笔；同日不按当然在先 | 固定无判决的裁额路径，时刻已细分，留置额不超总额，声请送达有效
theorem taxPriority (notice pay amount lien : Nat) (h : lien≤amount) :
    let owner := if notice<pay then amount-lien else amount
    (owner<amount ↔ notice<pay ∧ lien>0) ∧ (notice<pay → owner+lien=amount) := by
  split <;> omega


-- Displacement and relocation protections.
--@ 27473 27495 27496 27498 27499 | 公机关为项目征收使合法住户迁往州内，五户免交方案不免援助和移费，六户起申请资助时须交，搬迁给付不得另扣执行 | 无平行替代给付，户即受影响住宅单元，已适当申请，实际合理必要且有凭证，金额受79A限，未论联邦提高
theorem smallProject (units : Nat) (plan help paid attached : Bool) (h : units>0) :
    (((units>5 → plan) ∧ help ∧ paid ∧ ¬attached) ∧ ¬plan) ↔
    1≤units ∧ units<6 ∧ help ∧ paid ∧ ¬attached ∧ ¬plan := by grind

--@ 27497 27490 27498 | 联邦可报销且须联审时，联邦已批仍须合州增补要求，能阻报销的具体规定须实际获准豁免才在模型中移除 | 固定唯一未合项目属可豁免项，州审后依第5条批准才走第6条，非自动获豁免
theorem federalReview (federal extra barrier waived : Bool) :
    ((federal ∧ (extra ∨ (barrier ∧ waived))) ∧ ¬extra) ↔
    federal ∧ ¬extra ∧ barrier ∧ waived := by grind

--@ 27501 27488 | 因安置房不足而被暂停且挂号通知收讫后不得续迁，机关自证紧急不足以替代局方判断，也未等同书面撤停 | 已无视方案且援助不足，其他条件齐备，只测紧急审批裁量入口和第9条未撤状态，不决定两条优先
theorem emergencyRelocation (certificate bureau interest withdrawn : Bool) :
    (certificate ∧ ¬withdrawn ∧ ¬(certificate ∧ bureau ∧ interest)) ↔
      certificate ∧ ¬withdrawn ∧ (¬bureau ∨ ¬interest) := by grind

--@ 27489 27491 27490 | 市镇普通项目安置费可按同项目比例获助，卫生令逐客独立分支须实际服务给付且按规留报才获一半补偿 | 比较相等正数成本两例，普通项目示例州助3比5，卫生令例无其他安置义务及付款，费用可整除
theorem sanitaryShare (unit : Nat) (provided reported : Bool) (positive : unit>0) :
    let ordinary := 6*unit
    let sanitary := if provided ∧ reported then 5*unit else 0
    (ordinary>sanitary ∧ (ordinary-sanitary=unit ↔ provided ∧ reported)) := by
  split <;> grind

--@ 27492 27495 | 无征收权的私人项目也可能因公机构签发、担保或补贴抵押融资而须给搬迁援助费 | 固定实际移置与合格搬家费用，非公共机关，仅比较3与14两入口，含联邦机构
theorem mortgageRelocation (power issued insured subsidized : Bool) :
    ((power ∨ issued ∨ insured ∨ subsidized) ∧ ¬power) ↔
    ¬power ∧ (issued ∨ insured ∨ subsidized) := by grind

--@ 27499 | 被迁企业固定替代款须客源重大损失且无同业未征分店，核定年均净利低于2500抬到下限，达到万额封顶 | 按I(C)仅企业已选择替代，利得含指定亲属报酬，非农场，分店限同商业体，无另行联邦标准
theorem clientLoss (earnings : Nat) (patrons branch : Bool) :
    let paid := if patrons ∧ ¬branch then min 10000 (max earnings 2500) else 0
    (paid=10000 ↔ patrons ∧ ¬branch ∧ earnings≥10000) ∧
    (paid=2500 ↔ patrons ∧ ¬branch ∧ earnings≤2500) := by
  split <;> grind

--@ 27499 | 业主实际持居足180日且一年内买住合格替房，可进入第二款；晚于先发生事件满一年不必排除，应从最后给付与搬出较晚日算 | 协商前连续日数，购买与入住同日，时序按周年月，另查资格、费用与15000美元上限
theorem laterHousingClock (days paid left occupy : Nat) :
    (days≥180 ∧ occupy≤max paid left+12 ∧ ¬(occupy≤min paid left+12)) ↔
    days≥180 ∧ ((paid+12<occupy ∧ occupy≤left+12) ∨
                (left+12<occupy ∧ occupy≤paid+12)) := by omega

--@ 27499 | 不符第二款的九十日合法住户，四年每月定额增加按整美元83未封顶84已封顶，给付不计公共援助项目收入 | 仅III(A)合格租房，固定替代住宅已评估，使用假想统一收入线测试误计差额，不代表实际福利算法
theorem rentCeiling (days increase earnings ceiling : Nat) (h : days≥90) :
    let relief := min 4000 (48*increase)
    (relief=4000 ↔ days≥90 ∧ increase≥84) ∧
    ((earnings≤ceiling ∧ earnings+relief>ceiling) ↔
      earnings≤ceiling ∧ ceiling-earnings<relief) := by omega

-- Alternative condemnation route.
--@ 27467 27522 27529 27530 | 正式征收通常可在79与80A选择；有权公主体另选80A时受益分摊分支须投票并在意向令明示，免征也要写明 | 法定有权、前置条件齐、无强制使用某路径、未涉253章，意向令两种表述互斥
theorem alternativeOrder (chosen voted affirmative negative : Bool) (ex : ¬(affirmative ∧ negative)) :
    (chosen ∧ (if voted then affirmative else negative)) ↔
    chosen ∧ (voted=affirmative) ∧ (affirmative ∨ negative) := by
  cases voted <;> grind

--@ 27531 27532 | 80A意向令后十日内录档、录后十日内高院递状，恰在总第20日递状时两段各须用足 | 单一区，含损失预算和计划，公告、挂号、送达均另核，不以总期限代替双段
theorem dualTen (record file : Nat) (h : record≤file) :
    (record≤10 ∧ file≤record+10 ∧ file≥20) ↔ record=10 ∧ file=20 := by omega

--@ 27532 27533 27534 | 外州已知住所当事人，最早第30日回期须至迟第10日送，普通答辩到第60日；特别监护人另从任命30日 | 递状日0，无法州内找到，张贴与挂号同日并依法送达，未被代表另案，忽略法定顺延
theorem returnDay (served answer appointment response : Nat) (h : appointment≤response) :
    (served+20≤30 ∧ answer≤30+30 ∧ response≤appointment+30) ↔
    served≤10 ∧ answer≤60 ∧ response-appointment≤30 := by omega

--@ 27535 27523 | 第7条未驳回的征收权上诉原则不停止，法官另命则停止；第10条最终确认命令的上诉原则停止该命令效力 | 两个不同阶段合法未决上诉，不把前段继续审理与后段命令效力混为一事
theorem appealDifference (firstAppeal finalAppeal directed : Bool) :
    ((firstAppeal ∧ ¬directed) ∧ finalAppeal ∧ ¬(firstAppeal ∧ directed)) ↔
    firstAppeal ∧ finalAppeal ∧ ¬directed := by grind

--@ 27533 27536 27537 27523 | 答辩主张额不低于原估，最多三名委员与陪审团均受同一上下限，二者数额不同才须随最终陪审裁决更正 | 已确认权、答辩合格、草稿通知寄出后二十日内申请、陪审裁决已定，不扩至受益额
theorem juryRange (low high members days : Nat) (h : low≤high) :
    (∃ award verdict : Nat, 1≤members ∧ members≤3 ∧ days≤20 ∧
      low≤award ∧ award≤high ∧ low≤verdict ∧ verdict≤high ∧ award≠verdict) ↔
      1≤members ∧ members≤3 ∧ days≤20 ∧ low<high := by
  constructor
  · rintro ⟨a,b,q⟩;omega
  · intro q; exact ⟨low,high,by omega⟩

--@ 27523 27524 27525 | 确认报告后通常须过三十日才终判，六个月未判应申请可驳；先有中间征收判决即归属且不得撤回 | 未上诉，拨款齐、仅看门槛，六个月到期独立输入；中间判决后定额继续，排除其他放弃原因
theorem interlocutoryVesting (days : Nat) (interim finalOrder sixExpired : Bool) :
    let canStop := ¬interim ∧ ¬finalOrder
    (((interim ∨ finalOrder) ∧ ¬finalOrder ∧ ¬canStop) ∧ days≤30 ∧ ¬sixExpired) ↔
      interim ∧ ¬finalOrder ∧ days≤30 ∧ ¬sixExpired := by grind

--@ 27525 27526 27531 | 高于赔偿预估或低于受益预估任一足以令被申请人得诉费，赔偿未提高并不充分判其负费 | 已入终判且有分摊，两类各同一当事人，赔偿不低于估值，受益不高于估值
theorem bettermentCosts (estimate actual expected levy : Nat)
    (h : estimate≤actual ∧ levy≤expected) :
    (¬(actual>estimate ∨ levy<expected) ↔ actual=estimate ∧ levy=expected) ∧
    ((actual>estimate ∨ levy<expected) ∧ actual=estimate ↔ actual=estimate ∧ levy<expected) := by omega

--@ 27528 27532 | 遗漏有利益者不因此使程序无效亦不拘束其金额，但登记所有人已列时第15条另有限制独立请赔 | 仅测试明文两门，遗漏人非登记所有人；不判未受通知者正当程序救济
theorem missingRespondent (joined owners : Bool) :
    let bound := joined
    let barred := joined ∨ owners
    (¬bound ∧ barred) ↔ ¬joined ∧ owners := by grind


-- Betterments and sewer charges.
--@ 27502 27514 27513 27522 | 选80章的一般受益分摊须在录令90日及完工后6月定额门内，既不超实际特别受益也不超原估；不能套用80A的十日录令 | 正式令明征，区内一地块，计划和金额估计齐、无需镇另批准道路，已含79章赔偿按比例计成本，非一般社会受益
theorem doubleCap (record elapsed cost benefit estimate : Nat) (specialRoute : Bool) :
    (¬specialRoute ∧ record≤90 ∧ elapsed≤6 ∧ cost≤benefit ∧ cost≤estimate) ↔
    ¬specialRoute ∧ record<91 ∧ elapsed<7 ∧ cost≤min benefit estimate := by grind

--@ 27515 27502 | 应缴分摊的临街人赔偿裁定起三月内选择让地，还须机关认定必要且决定全取，整体地价不含工程利益 | 书面选择、具备合法全取权限，估值增幅等于利益且非负，卖余地另论
theorem surrenderValuation (months enhanced benefit : Nat) (necessary chosen : Bool)
    (h : benefit≤enhanced) :
    (months≤3 ∧ necessary ∧ chosen ∧ enhanced-benefit<enhanced) ↔
    months≤3 ∧ necessary ∧ chosen ∧ benefit>0 := by grind

--@ 27516 27506 | 普通分摊催付对象仍是指定业主但本身不负个人责任；选择先告金额且已付时不另登记留置，下张税单只注已付 | 仅分摊债务，不判断其他责任或不动产负担已被注销，记录门和人身追索分开
theorem inRemPayment (elected paid noted more personal : Bool) :
    ((elected ∧ paid) ∧ ¬(noted ∧ ¬more ∧ ¬personal)) ↔
     elected ∧ paid ∧ (¬noted ∨ more ∨ personal) := by grind

--@ 27517 27504 27503 | 在法定六个月内提减额，委员会四个月不理视拒，余60日仍受付款后十月上界；转县机关还要十日内书告 | 该市镇有适格县机关，按日历给截止日，申诉和通知及十月上界从四个月届满同计，限视拒路径，已付款，起诉与书告为不同事件
theorem silentDenial (file bySix appeal byTen notice : Nat) (quiet : Bool)
    (h : appeal≤notice) :
    (file≤bySix ∧ quiet ∧ appeal≤60 ∧ appeal≤byTen ∧ notice≤appeal+10) ↔
     file≤bySix ∧ quiet ∧ appeal≤min 60 byTen ∧ notice-appeal≤10 := by grind

--@ 27518 27520 | 权力异议诉及时提起后终结六个月与申请人期内死亡未请时继受利益归属后一年不是一条期限 | 同日两事分属不同案件，前案确为质疑分摊效力，后案继受人为有利害关系继承人，按周年月
theorem inheritedAbatement (months : Nat) (timely heirs filed : Bool) :
    (heirs ∧ ¬filed ∧ months≤12 ∧ ¬(timely ∧ months≤6)) ↔
    heirs ∧ ¬filed ∧ months≤12 ∧ (¬timely ∨ months≥7) := by grind

--@ 27517 27521 | 已付后同额减免，行政准减年息百分之六与法院准减百分之四取决于路径，同额本金满一年差二个百分点 | 利息以百分之一货币单位算，两种结局互为比较，非累计
theorem abatementForum (principal : Nat) :
    (6*principal-4*principal=2*principal) ∧
    (6*principal=4*principal ↔ principal=0) := by omega

--@ 27521 27439 | 同地同工程赔偿与受益减额同审前，两条非金额抗辩30日分别从送达和回期计算，同日提出可能仅一项逾期 | 同一当事人不同请求，假设送达在回期前，不裁判并案后特别指令，金额专答各受禁
theorem pleadingDates (service returnDay lodged : Nat) (h : service≤returnDay) :
    (¬(lodged≤service+30) ∧ lodged≤returnDay+30) ↔
     service<returnDay ∧ service+31≤lodged ∧ lodged-returnDay≤30 := by omega

--@ 27505 27516 | 租赁地业主支付分摊后按租值半份加租，先扣赔款超必要支出净额，六个月内承租人申请获降比例才得费用 | 假定半份与10%年率可精分，年度费用用原币的二十分之一单位，未推业主须个人偿债
theorem leaseBurden (assessment damages spent months : Nat) (reduced : Bool)
    (h : damages-spent≤assessment) :
    let annual20 := assessment-(damages-spent)
    (months≤6 ∧ reduced ∧ annual20<assessment) ↔
    months<7 ∧ reduced ∧ spent<damages ∧ damages-spent≤assessment := by grind

--@ 27507 27656 27685 | 普通及时等额二十份每份至少5与迟请整二十份原额须超100不同，恰100可前不可后；已接受排水30年条款另有入口 | 普通非州资未选债期替代，迟请指未曾分期且已上税单、其他补欠齐；排水为另案未来费，许可非必准
theorem installmentBoundary (amount years : Nat) (sewer : Bool) :
    (amount≥20*5 ∧ ¬(amount>100) ∧ sewer ∧ years≤30 ∧ ¬(years≤20)) ↔
    amount=100 ∧ sewer ∧ years≥21 ∧ years≤30 := by grind

--@ 27508 27667 27685 | 空地普通受益与排水两条延至建成分支都须每年付4%并于建成后三个月内付本金，不计复利 | 已批准且未选固定日期，整百本金，比较两年利息和三个月付期
theorem vacantLot (hundreds budget months : Nat) :
    (2*(4*hundreds)≤budget ∧ months≤3) ↔ 8*hundreds≤budget ∧ months<4 := by omega

--@ 27509 27664 | 房产税41A仅具资格与已实享两层不同：一般分摊延期可达而排水使用费延期门未达，获准者后年通常免重请 | 两条地方均采纳，地方机关、首次及时申请、共有人及抵押权人事先书准，未援引13B的sixth months作精确期限，后续资格保持
theorem deferralDifference (eligible receiving prior approved : Bool) (h : receiving → eligible) :
    ((eligible ∧ approved ∧ ¬(receiving ∧ (prior ∨ approved))) ↔
     eligible ∧ approved ∧ ¬receiving) ∧
    ((receiving ∧ prior ∧ ¬approved) → eligible ∧ (receiving ∧ (prior ∨ approved))) := by grind

--@ 27509 | 业主死亡时遗属优先以付清为通常条件，生存配偶须另入延期协议方可在生前免立即给付；未记录的留置不对抗无实知善意买方 | 只比较死亡分支和其后独立交易上的公示效力，不自动批准交易
theorem spouseRecovery (spouse renewed paid recorded knows : Bool) :
    ((paid ∨ (spouse ∧ renewed)) ∧ ¬paid ∧ ¬(recorded ∨ knows)) ↔
     spouse ∧ renewed ∧ ¬paid ∧ ¬recorded ∧ ¬knows := by grind

--@ 27511 27512 | 已登记分割且适格书请附图时分摊须提前七日挂号告知或放弃，另案无效重评留置仅及冲抵后余额 | 比较原评有效分割与另笔无效重评，前者尚未公告出售，后者合法及时未全付
theorem divisionAndReassessment (days reassessed credit : Nat) (waived : Bool) :
    ((waived ∨ days≥7) ∧ reassessed-credit=0) ↔
    (days>6 ∨ waived) ∧ reassessed≤credit := by grind

--@ 27651 27652 27653 27678 | 直接入管或间接受益下，固定临街算法遇不能排水暂不得征；两面临街只免第二面公允部分，重定统一率不及MWRA | 已合法采用固定法、两路有干管、无其他豁免，重定在合法会议，MWRA单作15A排除
theorem cornerLot (front other exempt : Nat) (direct indirect drains mwra : Bool)
    (h : exempt≤other) :
    ((direct ∨ indirect) ∧ drains ∧ ¬mwra ∧ front+(other-exempt)=front) ↔
    (direct ∨ indirect) ∧ drains ∧ ¬mwra ∧ exempt=other := by grind

--@ 27654 27671 27685 | 采用1A的市镇通常须实际接管才作临街课征，仍可预征但总额至多相关合同责任一半且不走80章普通减额 | 固定同一污染防治工程全部合同两项，分配法与终征相同，未接管，未判其他救济
theorem estimatedSewer (contractA contractB estimate : Nat) (connected asks80 : Bool) :
    (¬connected ∧ 2*estimate≤contractA+contractB ∧ ¬asks80) ↔
    ¬connected ∧ 2*estimate-contractA≤contractB ∧ ¬asks80 := by grind

--@ 27657 27671 | 雨洪收费在经认可且正常运行的现场滞蓄设施可酌给抵扣，1A接管后的年费公平调整不能替代此门 | 两种收费均合法设定，无其他过滤设施，未断定必须给付
theorem stormCredit (works authorized connected : Bool) :
    (connected ∧ ¬(works ∧ authorized)) ↔
    (connected ∧ ¬works) ∨ (connected ∧ ¬authorized) := by grind

--@ 27658 27659 27684 | 已采纳并双重备案的迟付连接费，16B起于到期翌日，27条一般16条收费文字从评定时；若同笔适用则两字面起点间有差 | 限评定早于到期、未付未减、已连接且业主请求，比较在到期后回看的日期，不认定留置实际优先或并行
theorem sewerDates (assessment due day : Nat) (accepted recorded : Bool) (h : assessment<due) :
    (accepted ∧ recorded ∧ assessment≤day ∧ ¬(due+1≤day)) ↔
    accepted ∧ recorded ∧ assessment≤day ∧ day≤due ∧ assessment<due := by grind

--@ 27660 27661 27662 | 免税地也可将未付仍有留置的排水费独立交征，按假如应税的时限申请，过收应合理减免 | 尚未列为税、正在制表，业主申请，金额已经机关查明，另行救济不排除
theorem exemptCommitment (committed live unpaid : Bool) (file limit charged proper : Nat) :
    (¬committed ∧ live ∧ unpaid ∧ file≤limit ∧ charged>proper) ↔
    live ∧ unpaid ∧ ¬committed ∧ file≤limit ∧ charged-proper>0 := by grind

--@ 27663 27659 | 房东为免留置代应付租客缴费，可合约诉追附带成本；留置终止后不得断接追无责继受人 | 两个不同时间事件，欠费本为租客所负，房东已全额支付，后例为另一未清旧费
theorem tenantCharges (charge costs recovered : Nat) (terminated successor liable : Bool) :
    (recovered≥charge+costs ∧ terminated ∧ successor ∧ ¬liable) ↔
    recovered≥charge ∧ costs≤recovered-charge ∧ terminated ∧ successor ∧ ¬liable := by grind

--@ 27665 27666 27680 | 非波士顿市可选择永久使用费代14条并混用两法，市议决承担部分时其余两法分配合计不得重复 | 假定两法恰覆盖剩余且无旁项，未主张所有方式都获授权
theorem sharedSewer (city shareA shareB total : Nat) (boston : Bool) :
    (¬boston ∧ city<total ∧ city+shareA+shareB=total) ↔
    ¬boston ∧ city<total ∧ shareA+shareB=total-city := by grind

--@ 27674 27675 | CWMP在审或获批且列优先的差额专户与采用1A时五十年和核定寿命取短、短借五年并立 | 同一市镇工程，专户限降氮差额并抵本地块连接费或受益额，长期短期分别测试
theorem nitrogenWorks (underReview approved priority adopted : Bool) (term life short : Nat) :
    ((underReview ∨ approved) ∧ priority ∧ adopted ∧ term≤min 50 life ∧ short≤5) ↔
     (underReview ∨ approved) ∧ priority ∧ adopted ∧ term≤50 ∧ term≤life ∧ short<6 := by grind

--@ 27677 27679 27681 | 私人自费铺为公用获豁免不含连接费，未课地使用仍须合理支付；连接费预收估额超实额应退 | 已有合规条例及道路用途，实际已申请接管；不叠加重复收费
theorem connectionCredit (assessed usagePaid : Bool) (deposit actual : Nat) :
    (¬assessed ∧ usagePaid ∧ deposit-actual>0) ↔
    ¬assessed ∧ usagePaid ∧ actual+1≤deposit := by grind

--@ 27683 | 两宗临街地均过单宗百分之一门仍可能超过人行道工程总成本一半；两项检查不能互代 | 新人行道、地方条例启用1%门，前次税值分别为一万和两万单位，金额外部另验合理
theorem sidewalkAllocation (a b cost : Nat) :
    ((100*a≤10000 ∧ 100*b≤20000) ∧ ¬(2*(a+b)≤cost)) ↔
    a≤100 ∧ b≤200 ∧ cost<2*a+2*b := by omega

--@ 27686 27506 | 特别法留置最低至转让已登记，不能把一般已登记转让后的两年期机械套用；更长特别期仍保留 | 只测一般与特别的时间门，普通从依法选定的十月一日起按月，排除解付、消除、诉讼、税收法展延
theorem alienationTail (months long : Nat) (recorded : Bool) :
    ((recorded ∧ months≥24) ∧ ¬(recorded ∧ months≥long)) ↔
    recorded ∧ 24≤months ∧ months<long := by grind


def sidewalk (a b : Nat) := 100*a≤10000 ∧ 100*b≤20000 ∧ 2*(a+b)≤400

--@ 27683 | 成本400，两宗税值一万与两万，漏半成本总门保留每宗可能额全集却新增共同超额组合 | 已启用1%门，只测整数美元法定上界交集，未判断逐项合理性、其他法规或真实征收方案
theorem sidewalkProjections :
    (∀ a, (∃ b, sidewalk a b) ↔ a≤100) ∧
    (∀ b, (∃ a, sidewalk a b) ↔ b≤200) ∧
    ¬sidewalk 100 200 ∧ sidewalk 100 100 ∧ sidewalk 0 200 := by
  refine ⟨?_,?_,?_⟩
  · intro a;constructor
    · rintro ⟨b,h⟩;unfold sidewalk at h;omega
    · intro h;exact ⟨0,by unfold sidewalk;omega⟩
  · intro b;constructor
    · rintro ⟨a,h⟩;unfold sidewalk at h;omega
    · intro h;exact ⟨0,by unfold sidewalk;omega⟩
  · unfold sidewalk;decide

--@ 27683 | 两宗一维上限分别100和200时，对任意工程整数成本，仅当成本至少600时总门对所有可能组合冗余 | 固定地方条例及税值，口径同上，弱不等式含600
theorem sidewalkRedundancy (cost : Nat) :
    (∀ a b : Nat, a≤100 → b≤200 → 2*(a+b)≤cost) ↔ 600≤cost := by
  constructor
  · intro h; exact h 100 200 (by decide) (by decide)
  · intro h a b ha hb;omega

-- Public shade trees.
--@ 27792 27803 27798 | 依法获书面同意的私人组织可在毗邻私人土地距路界20英尺内栽树，虽在界外仍属第七条种植的公共遮荫树 | 路树主管已认可有益且书面准许，业主是否先书面同意另列，排除州道和公园管辖，无边界不明
theorem adjoiningTree (outside prudent warden owner : Bool) (feet : Nat) :
    let planted := prudent ∧ warden ∧ owner ∧ feet≤20
    ((¬outside ∨ planted) ∧ outside) ↔
    outside ∧ prudent ∧ warden ∧ owner ∧ feet<21 := by grind

--@ 27798 27796 27804 27793 | 城市路树职责移给主管官员不覆盖州道，非部门人员持市准未获州书准修剪仍可能触犯州道无权分支 | 固定州道、非雇员代理、非紧急、无其他授权，择罚上限六个月或500美元，不推重叠处罚
theorem highwayTrees (city state : Bool) (fine months : Nat) :
    (city ∧ ¬state ∧ ((fine≤500 ∧ months=0) ∨ (fine=0 ∧ months≤6))) ↔
    city ∧ ¬state ∧ fine≤500 ∧ months≤6 ∧ (fine=0 ∨ months=0) := by grind

--@ 27799 27800 27801 | 路树主管本人移除直径严格小于1.5英寸者可免听证；达界且已听证时一份及时书面异议即另须市长或镇行政委员批准 | 离地一英尺测千分英寸，移除非修枝、非危急、非拓宽、非病害，不含公用事业方案
theorem diameterObjection (diameter objections : Nat) (hearing approved : Bool) :
    ((diameter<1500 ∨ (hearing ∧ (objections>0 → approved))) ∧ ¬approved ∧ objections≥1) ↔
    diameter≤1499 ∧ ¬approved ∧ objections>0 := by grind

--@ 27799 | 普通路树听证须至少两公共地点并在树上前七日张贴，另报纸连续两周且首刊前七日，树上单点不够 | 有当地报纸，法定信息无误，在树上位置不另算两个公共点，非景观路并会
theorem treeNotice (sites posted first : Nat) (tree consecutive : Bool) :
    (sites≥2 ∧ tree ∧ posted≥7 ∧ consecutive ∧ first≥7) ↔
    sites>1 ∧ tree ∧ consecutive ∧ min first posted≥7 := by grind

--@ 27797 27799 27801 | 合格电力企业按期送审满六十日无通知只可另请决定，不当然获3、5条豁免；书面已批工作仍须至少14日及更长地方通知 | 适格配电企业非1986年前例外，送件即收件，工作限方案内，修改已合意，书面通知内容齐
theorem utilityTrees (lead elapsed notice ordinance : Nat) (approved : Bool) :
    ((lead≥90 ∧ elapsed>60 ∧ ¬approved) → ¬(approved ∧ notice≥14)) ∧
    ((lead≥90 ∧ approved ∧ notice≥14 ∧ notice≥ordinance) ↔
      lead≥90 ∧ approved ∧ max 14 ordinance≤notice) := by grind

--@ 27797 | 从送收到开工恰90日、主管第60日书批且计划批后才预告，地方提前要求超过30天才使原定开工无可用通知日 | 额外假定收批后方通知，非本条强制顺序，实际书批即达，日序不顺延
theorem utilityCalendar (ordinance : Nat) :
    (∃ day : Nat, 60≤day ∧ day+14≤90 ∧ day+ordinance≤90) ↔ ordinance≤30 := by
  constructor
  · rintro ⟨day,h⟩;omega
  · intro h;exact ⟨60,by omega⟩

--@ 27805 | 公共树挂牌保护目的与书准缺一即不满足例外，州道主管在书面投诉逾三十日未处理可转执法，罚金至多五十 | 只论州道，由部门书请树务官、部门发书准，逾期未处理
theorem signEnforcement (protect permission : Bool) (days fine : Nat) :
    (¬(protect ∧ permission) ∧ days>30 ∧ fine≤50) ↔
    (¬protect ∨ ¬permission) ∧ days≥31 ∧ fine<51 := by grind

--@ 27794 27795 | 有用他人树在公共场所，仅一般过失且非纵畜时仍有损害赔偿，不能仅据该过失推11条故意恶意恣意或12条罚金 | 直接行为，无州道、动物等其他罚因，同一实际损害
theorem publicTreeDamage (negligent wilful malicious wanton animal : Bool) :
    ((negligent ∨ wilful) ∧ ¬(wilful ∨ malicious ∨ wanton) ∧
       ¬(wanton ∨ (animal ∧ (negligent ∨ wilful)))) ↔
    negligent ∧ ¬wilful ∧ ¬malicious ∧ ¬wanton ∧ ¬animal := by grind

-- Ferries, canals and common landing places.
--@ 27806 27817 27818 27819 | 1836年4月30日前依法设立渡口排除前两条许可保证与定价规则，不当然免第3条安全责任，担保之诉还需有保函 | 固定怠于适当服务或安全船只且造成损害，日期为依法设立，其他保证另核
theorem priorFerry (established : Nat) (defaulted loss bond : Bool) :
    (established<18360430 ∧ defaulted ∧ loss ∧ ¬(bond ∧ defaulted ∧ loss)) ↔
      established≤18360429 ∧ defaulted ∧ loss ∧ ¬bond := by grind

--@ 27820 27823 | 无牌索费渡口每日五元与镇怠维持每月百元两个上限比较，跨越点为经营日超过怠职月数二十倍 | 两案独立，索费或受费且无豁免，镇已有合法维持义务，损害另算
theorem ferryPenalties (days months : Nat) (asks received : Bool) :
    ((asks ∨ received) ∧ 5*days>100*months) ↔
    (received ∨ asks) ∧ days>20*months := by grind

--@ 27821 27822 | 必要且无人营利经营时镇负超出票款的成本，跨镇共管须任一镇十人申请、两镇通知听证，合并十人不必然够 | 两镇各有选民、须新下命令，费用分担比例另由机关定，单镇缺口为正
theorem ferryVoters (left right cost fares : Nat) (notice hearing : Bool) :
    (cost-fares>0 ∧ notice ∧ hearing ∧ left+right≥10 ∧ ¬(left≥10 ∨ right≥10)) ↔
    cost>fares ∧ notice ∧ hearing ∧ left≤9 ∧ right≤9 ∧ left+right≥10 := by grind

--@ 27824 27807 27808 | 船长已交证，查货超报列数即转装卸称量费，未明知或无欺诈意图则不因此触虚假百元 | 同一实载数量差异，不因相同金额推可重复处罚，未讨论货质
theorem canalLoading (actual declared : Nat) (knows intent : Bool) :
    (actual>declared ∧ ¬(actual≠declared ∧ knows ∧ intent)) ↔
      actual≥declared+1 ∧ (¬knows ∨ ¬intent) := by grind

--@ 27809 | 水道围栏听证后认定危险即命立栏，三十日上诉从书面命令通知而非听证计算 | 已事先书面通知且举行公开听证，送达晚于听证，未判逾期救济
theorem canalFence (hearing served filed : Nat) (danger : Bool)
    (h : hearing<served ∧ served≤filed) :
    (danger ∧ filed≤served+30 ∧ ¬(filed≤hearing+30)) ↔
      danger ∧ filed-served≤30 ∧ filed-hearing>30 := by grind

--@ 27811 27813 | 潮汐市镇无公用登陆点须设一个，增设十名本镇选民申请与原址不明十名县居民指陈并不相同 | 已有一处但定位困难，增设不越低潮线，州水域结构另守91章，申请人为同县居民
theorem landings (townVoters countyResidents : Nat) (h : townVoters≤countyResidents) :
    (countyResidents≥10 ∧ ¬(townVoters≥10)) ↔
    townVoters≤9 ∧ countyResidents≥10 ∧ countyResidents>townVoters := by omega

--@ 27812 27814 27815 | 邻镇受损居民就不设或废止上诉均以六月为限且须先具结；废止听证另须给书记提前三十日，末刊与张贴提前十四日 | 分别从申请、镇拒绝接受或废止日起算，已书面、各镇两处张贴三周刊登，听证为首项活动
theorem landingAppeal (elapsed clerk posted finalAd : Nat) (resident security : Bool) :
    (elapsed≤6 ∧ resident ∧ security ∧ clerk≥30 ∧ posted≥14 ∧ finalAd≥14) ↔
    resident ∧ security ∧ elapsed<7 ∧ clerk>29 ∧ min posted finalAd≥14 := by grind

--@ 27816 | 登陆点使用规则仅在无镇内发行报纸时可改县内报纸公布生效，处罚每次至多二十 | 已依法制定，其他生效条件满足，非未定罪即可罚
theorem landingPublication (existsLocal townPaper countyPaper : Bool) (fine : Nat) :
    ((if existsLocal then townPaper else countyPaper) ∧ ¬townPaper ∧ fine≤20) ↔
    ¬existsLocal ∧ countyPaper ∧ ¬townPaper ∧ fine<21 := by
  cases existsLocal <;> simp <;> grind


-- Local duties under the forest-fire chapter.
--@ 25935 25854 | 镇林务官空缺三十日未补应上报处理，主管通知后又满十四日仍未补可任当地居民；通常现场指挥另受24条接管限制 | 非43条、地方消防部门未投票承接，主管最早在首期满送达，额外时滞独立
theorem vacancySequence (delay decision : Nat) (resident takeover : Bool) :
    (30+delay+14≤decision ∧ resident ∧ ¬takeover) ↔
    decision≥44 ∧ delay≤decision-44 ∧ resident ∧ ¬takeover := by grind

--@ 25836 25837 25838 25841 | 依法要求协助无正当理由故意拒绝与实际协助后结算不同；后者有工作记录也须逐项核准报账 | 确有火情且在场适格25岁者，无年龄端点争议，固定列明机关已立即要求并通知；刑罚门非必判监禁
theorem aidOrRefusal (assisted intentional goodCause itemized approval filed : Bool) :
    let offense := ¬assisted ∧ intentional ∧ ¬goodCause
    let payment := assisted ∧ itemized ∧ approval ∧ filed
    ¬(offense ∧ payment) ∧
    ((assisted ∧ ¬payment) ↔ assisted ∧ (¬itemized ∨ ¬approval ∨ ¬filed)) := by grind

--@ 25842 25843 25844 | 在一般公路边界外、距中心不足一百英尺且距路界不足四十英尺，高度不超两英尺的硬木剩料，132章内外距离规则可不同；路内另禁 | 固定非公用公司、地面有剩材、路半宽20英尺、非多路非水边、无例外，避开40和100边界，仅测距离高度
theorem cuttingScope (edge height : Nat) (insideRoad : Bool) (h : edge<40) :
    let regulated := ¬insideRoad ∧ height≤24
    let outside := ¬insideRoad ∧ ¬(edge+20<100)
    (regulated ∧ ¬outside) ↔ ¬insideRoad ∧ height<25 := by grind

--@ 25845 25846 25848 | 输电权带受检查，初设距邻林四十英尺内地面不得残留，后续再剪须主管认威胁且请求限期，违反罚250至2500 | 非路内，残留属所列材料，后续生长、时限已到，单次确定违反，未推初设规则适用于每次维护
theorem lineInspection (initial threat request : Bool) (feet fine : Nat) (h : feet<40) :
    ((if initial then feet<40 else threat ∧ request) ∧ fine≥250 ∧ fine≤2500) ↔
    (initial ∨ (threat ∧ request)) ∧ 250≤fine ∧ fine-250≤2250 := by
  cases initial <;> simp <;> grind

--@ 25850 25851 | 火星设备可检查，触发消防响应且无合格批准阻火器时罚款区间外另加灭火费，装置存在不代批准 | 固定受查地域和燃料、确已响应，灭火费已核，不判断无响应时罚款
theorem sparkResponse (present approved : Bool) (fine suppression : Nat) :
    (¬(present ∧ approved) ∧ 50≤fine ∧ fine≤100 ∧ fine+suppression>100) ↔
    (¬present ∨ ¬approved) ∧ 50≤fine ∧ fine≤100 ∧ suppression>100-fine := by grind

--@ 25853 25854 | 地方失控后接管，本镇接管后费用州先付再经州税回收半数，把接管前费用一并算入，仅在该笔为零时总额相符 | 固定事发镇、接管前后各有工单、已核准，单位可等分，援助不等于接管
theorem shiftedExpense (before half : Nat) (loss takeover : Bool) :
    (loss ∧ takeover ∧ before+2*half=2*half) ↔
    loss ∧ takeover ∧ before=0 := by grind

--@ 25855 25854 25853 | 故意且恶意毁已张贴法定警示每次100美元，收得罚金进入特定防火用途，不是普遍罚款均可入 | 分别成立的单次裁罚笔数，固定依法收缴、无上缴抵扣，额外投入口径另核
theorem noticeFunds (offenses proceeds : Nat) (wilful malice : Bool) :
    (wilful ∧ malice ∧ proceeds=100*offenses ∧ proceeds>250) ↔
    wilful ∧ malice ∧ proceeds=100*offenses ∧ offenses≥3 := by grind

--@ 25944 25856 | 邻镇林地受威胁时该镇林务官也在授权主体内；列名履职排除侵入责任不自动豁免一切受托人 | 固定即时危险和本章履职，考察文字列名，不对具体行动、侵权抗辩或技术作判断
theorem neighboringWarden (origin threatened designated listed : Bool) :
    (((origin ∨ threatened ∨ designated) ∧ ¬listed) ∧ ¬origin ∧ ¬threatened) ↔
    designated ∧ ¬listed ∧ ¬origin ∧ ¬threatened := by grind

--@ 25859 25853 25860 | 危险指数50起、有经费且主管下令巡护，镇估值不超125万才入所列报销；封林尚需主管判断且保留业主租客等类别 | 官方指数已确定，令与封闭判断分开，仅测非例外访客，未推自动逮捕
theorem patrolAndAccess (index value : Nat) (funded ordered closure exempt : Bool) :
    ((index≥50 ∧ funded ∧ ordered ∧ value≤1250000) ∧ ¬(closure ∧ ¬exempt)) ↔
    index>49 ∧ funded ∧ ordered ∧ value<1250001 ∧ (¬closure ∨ exempt) := by grind

--@ 25852 | 镇际或州镇合作足其一，但主管仅指挥选址而未指挥建造仍不合两项要求 | 限森林防火观察塔，场地与建造分别核
theorem towerLocation (town state location construction : Bool) :
    ((town ∨ state) ∧ location ∧ ¬(location ∧ construction)) ↔
    (state ∨ town) ∧ location ∧ ¬construction := by grind

--@ 25857 | 两批指定州防火官助手合计不逾十五才符合上限，不能分别以十五为限 | 两批无重合且都是主管指定协助同一州官，非所有观察人员
theorem sharedAssistants (first second : Nat) :
    (first≤15 ∧ second≤15 ∧ ¬(first+second≤15)) ↔
    first≤15 ∧ second≤15 ∧ second>15-first := by omega

-- Education reporting and funding.
--@ 27134 27135 | 学监表格七月五日未收须立即报告；私校义务教育年龄儿童入学三十日、退学十日，两生同样延时十一到三十日只迟退学 | 三项独立程序，表格同月收到，入学退学分别从各事件计，不含其他教育年龄争议
theorem enrollmentTurnover (july lag : Nat) :
    (¬(july≤5) ∧ lag≤30 ∧ ¬(lag≤10)) ↔ july≥6 ∧ 11≤lag ∧ lag≤30 := by omega

--@ 27135 27136 | 家长本镇的全日制公校学生在十二月学年例外中可计入一月一日快照，不能将迟入学例外一并套给私校 | 固定K至12、年度核报、家长在籍且确已后续就读，十二个月学年已采纳，数据可在收集期内核定
theorem januaryRoll (resident jan yearRound government : Bool) :
    (resident ∧ (jan ∨ (yearRound ∧ government)) ∧ ¬(resident ∧ jan)) ↔
    resident ∧ ¬jan ∧ yearRound ∧ government := by grind

--@ 27142 27137 | 不足半节按缺席，不等于可在返报日均学籍中删名，后者须知其已退出且不拟返回 | 计分钟、课长正且出席不超课长，九月十五日有宣誓报表，未判180日学校合规
theorem absenceVsMembership (present length returned : Nat) (withdrawn intends : Bool) :
    (2*present<length ∧ ¬(withdrawn ∧ ¬intends) ∧ returned≤915) ↔
    2*present+1≤length ∧ (¬withdrawn ∨ intends) ∧ returned≤915 := by grind

--@ 27138 27143 | 区域学校两成员分别同步副送，原第4条向教育主管两份及镇书记一份的去向不由总数替代 | 条文并行示例，总五份，独立收件人，仅假设第4条适用并存本地一处，四月三十日前同送，不断言区域学区只需一位镇书记
theorem schoolCopies (state clerk a b : Nat) (h : state+clerk+a+b=5) :
    (state≥2 ∧ clerk≥1 ∧ a≥1 ∧ b≥1) ↔ state=2 ∧ clerk=1 ∧ a=1 ∧ b=1 := by omega

--@ 27137 27138 27139 27140 | 年报和返报都迟至九月十六至三十日才同送时，分别超原期仍可避开月底未收处罚门，但须通知补交 | 未获延期且当日收齐，无不准确另退补，处罚为可能，不预设款额
theorem lateButReceived (date : Nat) :
    (date>430 ∧ date>915 ∧ ¬(date>930)) ↔ 916≤date ∧ date≤930 := by omega

--@ 26811 26816 26824 | 一般学区地方净教育支出不因州未拨款自动取消，州援须拨款且扣两类学费，交通费用不能计入补足净额 | 第14条豁免之外，年度拨款法未调整，支出仅例示净额和另列交通，扣款不超援额
theorem aidAndLocal (net transport required gross tuition : Nat) (appropriated : Bool)
    (h : tuition≤gross) :
    (net+transport≥required ∧ net<required ∧ (if appropriated then gross-tuition else 0)=0) ↔
    net<required ∧ required-net≤transport ∧ (¬appropriated ∨ gross=tuition) := by
  cases appropriated <;> simp <;> grind

--@ 26812 26824 | 首次少支，次年补支以5%封顶且超额扣次年援，两部分合计恰为缺额 | 未有前期结转义务，法定基数为整二十的倍数，援款足扣，不判断结转再次不足分支
theorem carryAndAid (units spent : Nat) :
    let gap := 20*units-spent
    let carry := min gap units
    let reduction := gap-units
    (carry+reduction=gap) ∧ (reduction>0 ↔ spent<19*units) := by omega

--@ 26815 26816 | 两镇区域区须各采纳且低于州均者严格不足20%才能援用豁免，既豁免后失格不再恢复，豁免时仅1993基援 | 已由法定评估给出人数、未发生其他变动，上年度是否失格为历史状态
theorem lostExemption (below students : Nat) (left right lost : Bool) :
    ((left ∧ right ∧ 5*below<students ∧ ¬lost) ∧ ¬(below=0)) ↔
    left ∧ right ∧ ¬lost ∧ below≥1 ∧ students≥5*below+1 := by grind

--@ 26817 26820 | 教育创新规章豁免须认必要并提前三十日告知董事会，基础额实施规章另须提前六十日报议会委员会 | 同日发通知，分别独立行为，均已走规定其他流程，前者仍属裁量
theorem regulationsAndWaiver (days : Nat) (needed : Bool) :
    ((needed ∧ days≥30) ∧ ¬(days≥60)) ↔ needed ∧ days≥30 ∧ days≤59 := by grind

--@ 26828 26827 | 学区通常可跨基础类别配置，不免分类报告公开；已认定表现不佳者不得挪公校支持款支付挑战认定费用 | 1997年7月1日起，人员和支出均需报，实支另列
theorem allocationAndData (challenged struggling staffing spending published : Bool) :
    ((¬(struggling ∧ challenged)) ∧ ¬(staffing ∧ spending ∧ published)) ↔
    (¬struggling ∨ ¬challenged) ∧ (¬staffing ∨ ¬spending ∨ ¬published) := by grind

--@ 26818 | 数据委员会由主管任四人，特定教师所在区至少15000学生，即使满足任命总数仍可能缺席位资格 | 仅一名有指定经验且其他要求合格的教师，非全委员会总数
theorem teacherRepresentation (pupils others : Nat) :
    (others+1=4 ∧ ¬(pupils≥15000)) ↔ others=3 ∧ pupils≤14999 := by omega

--@ 26825 26824 | 经核证的市镇增长因子恰为州均1.5倍可过调整上诉因子门，须十月一日前含当日；估计重报另从综合拨款后30日算 | 固定增长过高且其余两项替代理由均无，市镇本身上诉，正数统一刻度，不确保减免
theorem excessiveGrowth (town state filed revised : Nat) :
    (2*town≥3*state ∧ filed≤1001 ∧ ¬(revised≤30)) ↔
     3*state≤town+town ∧ filed<1002 ∧ revised≥31 := by omega

--@ 26821 26822 | 重审委员会设立间隔至多十年不代替向两院提供电子化最低贡献与援助计算数据 | 固定两个委员会均需，公式与基础数据按同一格式同时提供，不以已公开报告代替
theorem formulaDisclosure (gap : Nat) (house senate equations data : Bool) :
    (gap≤10 ∧ ¬(house ∧ senate ∧ equations ∧ data)) ↔
     gap<11 ∧ (¬house ∨ ¬senate ∨ ¬equations ∨ ¬data) := by grind


-- Filing and repeal.
--@ 25941 | 公共消防接口标准的规章即使批准且指定生效日，依30章37条仍须完成30A章5条备案 | 固定普通非紧急规章，所指机关均有效，日期为相对日，未处理后续公示要求
theorem effectiveRules (commissioner council filed : Bool) (fixed today : Nat) :
    ((commissioner ∧ council ∧ fixed≤today) ∧ ¬(commissioner ∧ council ∧ filed ∧ fixed≤today)) ↔
      commissioner ∧ council ∧ ¬filed ∧ fixed≤today := by grind

--@ 25883 | 第51条仅引用前条，第50条废止后无从现行同号条本身产生新违规，不能因罚额在50至500间便视为触发 | 1997年51章17条后行为，只测未补入其他承继规范的文字模型，不裁旧责或历史罚没
theorem missingPredicate (operative conduct : Bool) (amount : Nat) (h : ¬operative) :
    ¬(operative ∧ conduct ∧ amount≥50 ∧ amount≤500) ∧
    (conduct → ¬(operative ∧ conduct)) := by grind

-- Historic districts.
--@ 24810 24811 24806 | 初设研究小组三至七人，转交后至少60日才听证且通知提前14日；本地备案和地契录图与送州史委分别要求 | 固定普通初设且其他程序齐，未把送州史委当作生效明文前提
theorem districtMaps (members elapsed notice : Nat) (clerk registry stateFiled : Bool) :
    (3≤members ∧ members≤7 ∧ elapsed≥60 ∧ notice≥14 ∧ clerk ∧ registry ∧
      ¬(clerk ∧ registry ∧ stateFiled)) ↔
    members≥3 ∧ members<8 ∧ elapsed≥60 ∧ notice>13 ∧ clerk ∧ registry ∧ ¬stateFiled := by grind

--@ 24807 24810 24805 | 适用特别法的既有区转用本章须先有推荐和三分之二；普通修章等六十日可补无推荐，兼任史委另须表决 | 三个不同程序，九人全投，兼任表决结果外给，历史区不因未转制而失效
theorem recommendationDelay (yes days : Nat) (recommend historicalVote : Bool) :
    (3*yes≥2*9 ∧ (recommend ∨ days≥60) ∧ ¬(recommend ∧ 3*yes≥2*9) ∧ ¬historicalVote) ↔
    yes≥6 ∧ days≥60 ∧ ¬recommend ∧ ¬historicalVote := by grind

--@ 24812 24813 24815 24816 24800 | 外墙改色属改建且不属无变普通维修，公众可见仍可能地方条款排除审色而转不适用证 | 区内既有建筑，唯一变更漆色，无其他豁免，已申请且委员会认定相关事实；不把免审同一于所有证件免除
theorem paintReview (visible change exclusion : Bool) :
    let ordinary := ¬change
    let reviewed := visible ∧ change ∧ ¬exclusion
    (visible ∧ ¬ordinary ∧ ¬reviewed) ↔ visible ∧ change ∧ exclusion := by grind

--@ 24814 24800 | 太阳能申请须重视气候和排放限额，拟驳时依建议十四日内书面修改合规才触发该特定发证义务 | 已有建议，未从气候权重推出必批，无内部布局考虑
theorem solarChanges (climate limits written conforms : Bool) (days : Nat) :
    (climate ∧ limits ∧ ¬(written ∧ conforms ∧ days≤14)) ↔
    climate ∧ limits ∧ (¬written ∨ ¬conforms ∨ days>14) := by grind

--@ 24802 24803 | 有地方复核时申请二十日、复核结果四十五日内存档、向高院再诉二十日，合计85日只在三段均最长可达 | 不含直接上诉路径，起点为通知存档，按当日收到及无顺延
theorem historicReview (ask finding appeal : Nat)
    (h : ask≤20 ∧ finding≤ask+45 ∧ appeal≤finding+20) :
    appeal≤85 ∧ (appeal=85 ↔ ask=20 ∧ finding=65 ∧ appeal=finding+20) := by omega

--@ 24804 | 违规持续部分日也分别计日，单日10至500，三日罚金合计上下界 | 三日均部分时段违法且分别处罚，不含恢复费用和上诉费用
theorem dailyPreservation (a b c : Nat)
    (h : 10≤a ∧ a≤500 ∧ 10≤b ∧ b≤500 ∧ 10≤c ∧ c≤500) :
    30≤a+b+c ∧ a+b+c≤1500 ∧ (a+b+c=1500 ↔ a=500 ∧ b=500 ∧ c=500) := by omega

-- Agricultural incentive areas.
--@ 24900 24899 24902 | A、B、F市多数另须市长批准，C、D、E市只看多数，符合61A条件即使未正式分类亦应入农用地图 | 固定在市内且已符合农用条件，多数按全员九票测，是否正式分类不左右定义
theorem agriculturalMap (family approved meets classified : Bool) (yes : Nat) :
    ((2*yes>9 ∧ (family → approved)) ∧ meets ∧ ¬classified) ↔
    yes≥5 ∧ (¬family ∨ approved) ∧ meets ∧ ¬classified := by grind

--@ 24904 | 激励区非豁免转商业用途，六十日期满前仅一方放弃不足，两方均书面方可提前解除等待 | 挂号通知齐、不涉及出售或家庭居所、不存在已行使的选择权，按已满期日
theorem agriculturalWait (days : Nat) (town state : Bool) :
    (days<60 ∧ (town ∨ state) ∧ ¬(days≥60 ∨ (town ∧ state))) ↔
    days≤59 ∧ town≠state := by grind

--@ 24904 24905 24906 24907 | 停止耕作不按本条转用，不必然保留依积极农用认定的地产税及特别评估路径，区内保存限制购买优先仅及资格审查 | 固定仍在区内且已有特别评估，单纯停止，积极农用以评税人认定为准，第三方购买无保证
theorem ceasedFarming (inside active ceased : Bool) (value cap : Nat) :
    let propertyRule := inside ∧ active ∧ value≤cap
    let specialRule := inside ∧ active
    (inside ∧ ceased ∧ ¬propertyRule ∧ ¬specialRule) ↔
      inside ∧ ceased ∧ ¬active := by grind

-- Municipal property and casualty pooling.
--@ 24909 24918 24919 24923 | 至少五个公共雇主与至少三名适格受托人是两道门，获批且不属市电信托才入组运营 | 固定非营利协议财产与责任共保，所有受托人均为州内公共单位当选人或雇员，不推一般保险豁免及其他条件
theorem pooledBoards (employers trustees : Nat) (certificate electric : Bool) (h : employers+trustees=8) :
    (employers≥5 ∧ trustees≥3 ∧ certificate ∧ ¬electric) ↔
    employers=5 ∧ trustees=3 ∧ certificate ∧ ¬electric := by grind

--@ 24920 | 完整申请90日内处理，拒后十日内求听证，听证须从拒日起三十日内而非从请求日，最迟合计120日 | 已缴不退百元、其他申请条件齐，确遭拒，日序连续
theorem certificateDenial (deny ask hearing : Nat)
    (seq : deny≤ask ∧ ask≤hearing) :
    (deny≤90 ∧ ask≤deny+10 ∧ hearing≤deny+30 ∧ hearing≥120) ↔
    deny=90 ∧ ask≤100 ∧ hearing=120 := by omega

--@ 24920 24913 | 每成员估计年净费首日至少33%而非三分一，余额九月内，两个成员合计达线不保证个别合规 | 初保日即基金年首日，固定各年费100整美元、余额等额月或季，支付义务门
theorem initialPremium (a b lastMonth : Nat) (h : a+b=66) :
    (100*a≥33*100 ∧ 100*b≥33*100 ∧ lastMonth≤9) ↔
    a=33 ∧ b=33 ∧ lastMonth<10 := by omega

--@ 24910 24913 24921 | 已发生未报损失既入保单年终前30日报告及准备，也入申请终止时须全部保险或再保的范围 | 固定有该类损失、其他已知均足、已在财年后六月末前交审计、协议已书准，终止非当然
theorem unreportedClaims (estimate reserve reinsured : Bool) (lead : Nat) :
    (lead=30 ∧ estimate ∧ reserve ∧ ¬(estimate ∧ reserve ∧ reinsured)) ↔
      estimate ∧ reserve ∧ ¬reinsured ∧ lead=30 := by grind

--@ 24911 24912 24924 | 错误评级应退的多缴与基金年盈余退款分开，年中加入者即使年度后满六月也不能按全年度成员受退 | 成员获准后生效，已核错收且主管认定，其他盈余条件具备，年度起点日0
theorem ratingRefund (approval joinDay excess months : Nat) (h : approval≤joinDay) :
    (approval>0 ∧ excess>0 ∧ months≥6 ∧ ¬(joinDay=0 ∧ months≥6)) ↔
    approval>0 ∧ joinDay>0 ∧ excess>0 ∧ months≥6 := by omega

--@ 24914 24916 24915 | 命令后90日才作摊派，之后120日内仍未补足则视为无偿付能力，可经通知听证撤证，与违规禁令另门 | 未获延期，确未补，百二十日期满后测试，不推自动撤证
theorem deemedInsolvent (assessed today : Nat) (hearing violation : Bool)
    (h : assessed=90) :
    (today>assessed+120 ∧ hearing ∧ ¬(violation ∧ hearing)) ↔
    today≥211 ∧ hearing ∧ ¬violation := by grind

--@ 24922 | 审查工作材料在私人诉讼不可凭普通披露请求取得，同时主管官方监管或法律行动可使用 | 只论主管调查材料，非协会转交，第三方权限另查
theorem privilegedUse (exam regulator officialAction civil : Bool) :
    (exam ∧ (regulator ∧ officialAction) ∧ ¬(civil ∧ ¬exam)) ↔
    exam ∧ regulator ∧ officialAction := by grind

--@ 24924 | 成员退出十日内报，通知后三十日续保，若更早收到替代保险通知则截短，原期已生债不自动免除 | 固定终止有效，替代通知自终止计，未清偿债务仍存
theorem tailCoverage (reported replacement incurred paid : Nat) (h : reported≤10) :
    min (reported+30) replacement≤40 ∧
    ((min (reported+30) replacement=40 ∧ paid<incurred) ↔
       reported=10 ∧ replacement≥40 ∧ incurred-paid>0) := by omega


def bidCreate (area value support : Nat) : Prop := 4*area≥300 ∧ value≥51 ∧ support≥60
def bidRevise (value support : Nat) : Prop := value≥51 ∧ support≥51
def bidDissolve (value support : Nat) : Prop := value≥51 ∨ support≥51

--@ 24953 24956 24962 24954 | 同一支持联盟可过解散、修订但过不了创设三道比例门的精确条件 | 连片清界，均为参与成员，面积用途、评值、业主均以整百分点计，材料齐、董事会建议已具，只比比例不推批准
theorem districtCoalition (area value support : Nat) :
    (bidDissolve value support ∧ bidRevise value support ∧ ¬bidCreate area value support) ↔
    value≥51 ∧ support≥51 ∧ (area≤74 ∨ support≤59) := by
  unfold bidDissolve bidRevise bidCreate
  omega

--@ 24956 24957 | 若收件当日寄通知、连续两周刊登且均在听证前十四日以上，听证后四十五日内宣告，最迟第105日 | 州经济发展秘书收副本三十日内，适格申请，经审查通过，假设必行使裁量
theorem bidDeclaration (copyDay hearing declared : Nat) (h : hearing≤declared) :
    (copyDay≤30 ∧ 30≤hearing ∧ hearing≤60 ∧ declared≤hearing+45 ∧ declared≥105) ↔
    copyDay≤30 ∧ hearing=60 ∧ declared=105 := by omega

--@ 24953 24958 24957 | 五名业主各有一票，二人拖欠31日，余三到会中二票赞成可续期但同票不足选五人所投的董事会 | 均为参与业主，全部本人在场投票，无代理，对董事会票无另限，续期会议通知等前提齐
theorem renewalQuorum (yes overdue : Nat) (h : yes≤3) :
    (overdue>30 ∧ 2*yes>5-2 ∧ ¬(2*yes>5)) ↔ overdue≥31 ∧ yes=2 := by omega

--@ 24955 24954 | 解散时一般举债权不能抵消新增义务禁令，旧债未清时备足资金或获批偿付表即可过清债门 | 已听证且地方同意解散，非未续期收尾例外，旧债确定存在，不把偿付表当清偿
theorem districtDebt (deposit due extraDebt : Nat) (scheduled approved : Bool)
    (h : due>0) :
    ((due=0 ∨ deposit≥due ∨ (scheduled ∧ approved)) ∧ extraDebt=0 ∧ deposit<due) ↔
    scheduled ∧ approved ∧ deposit<due ∧ extraDebt=0 := by grind

--@ 24960 24961 | 全年总费不超参与不动产评值千分之五，但收后30日内应交管理方的本息可以超过该线 | 全部同日收齐，无计划加限，只有已准项目，单位相同，非留置顺位
theorem feeAndInterest (value fee interest elapsed : Nat) (h : value=200*fee) :
    (200*fee≤value ∧ elapsed≤30 ∧ 200*(fee+interest)>value) ↔
    elapsed≤30 ∧ interest>0 := by omega

--@ 24962 24954 | 同日刊登修订通知和收齐解散申请，若两案同日听证，唯一兼容日为第三十日 | 修改新增服务影响预算超过四分一，无其他须审事项，公告完备，分别审议不推同准
theorem districtHearing (impact budget day : Nat) :
    (4*impact>budget ∧ 30≤day ∧ day≤30) ↔ impact>budget/4 ∧ day=30 := by omega


--@ 25704 25707 25709 | 开工早于法生效也能申请，调查费不低于250元，实质满意而60日内无授权决议仍触发拒绝 | 镇已合法表决借款、镇务委员会批准、司库已交认证副本，逾期授权仅测法定不作为效果
theorem earlyConstruction (began effective cost resolution : Nat) (satisfied : Bool) :
    (began<effective ∧ cost≥250 ∧ satisfied ∧ ¬(resolution≤60)) ↔
    resolution≥61 ∧ satisfied ∧ cost>249 ∧ effective>began := by grind

--@ 25705 25708 | 对未来发债的董事会限制满足解除条件且获释，也不当然解除债券人独立保护约款 | 市已申请，复查符合市最佳利益，约款有效且含独立禁发，不断言实际行使裁量
theorem releaseOfLimits (harms boardRelease covenant : Bool) :
    ((¬harms ∧ boardRelease) ∧ ¬(¬harms ∧ boardRelease ∧ ¬covenant)) ↔
    ¬harms ∧ boardRelease ∧ covenant := by grind

--@ 25709 25711 | 提交后60日内获正式授权才进入预期短票分支，纵有授权仍不得越过委员会限定的当期需求 | c.44 §§17及17A其他条件满足，委员会确以现需定上限，无其他授权
theorem interimNotes (authorized need request : Nat) (within44 : Bool) :
    (authorized≤60 ∧ within44 ∧ ¬(authorized≤60 ∧ within44 ∧ request≤need)) ↔
    authorized<61 ∧ within44 ∧ request>need := by grind

--@ 25702 25712 25703 | 年本金利息合并，分配补助不足时须扣其他应付款，足额转交后同年抵列拨款，非只扣本金 | 已支付并认证，其他州款够补缺，排除发行成本，不减地方编列义务
theorem aidIntercept (principal interest aid other : Nat)
    (h : aid+other≥principal+interest) :
    min aid (principal+interest) + min other (principal+interest-aid)=principal+interest ∧
    ((min other (principal+interest-aid)>0 ∧ aid≥principal) ↔
      principal≤aid ∧ aid<principal+interest) := by omega

--@ 25706 25713 25703 | 无州拨款时，禁止创设在先挪用与不保证继续拨款并存，不能据此抹去地方本息缺口 | 只比较本章信用担保与地方拨款，假设无其他州款，已有合格债，非违约赔偿
theorem localExposure (service appropriation : Nat) (priorityDiversion : Bool) :
    (¬priorityDiversion ∧ ¬(appropriation+0≥service)) ↔
    service-appropriation>0 ∧ ¬priorityDiversion := by grind

--@ 25712 25714 | 发行后认证迟过十日，载明本法权益的债券仍可使已认证数额具有终局性 | 仅认证迟延瑕疵，确已发行、确已认证，非免除按时报告
theorem bondRecital (days : Nat) (recital certified : Bool) :
    (¬(certified ∧ days≤10) ∧ certified ∧ recital) ↔
    days>10 ∧ recital ∧ certified := by grind


def housingRelief (age income medianIncome : Nat) : Prop :=
  5*income<4*medianIncome ∨ (age≥60 ∧ income<medianIncome)

--@ 24857 25724 25725 | 同等调整收入和地区中位标准下，未满六十岁且收入恰八成者满足可负担租户收入定义，若改为自有自住则不合当地采纳的低收入附加税豁免 | 两个备选居住事实，家庭、HUD地区及扣除恰相同，中位数正，§3(e)(1)已采纳，无其他免征
theorem housingCutoff (income medianIncome age : Nat)
    (h : 0<medianIncome) :
    (5*income≤4*medianIncome ∧ ¬housingRelief age income medianIncome) ↔
    5*income=4*medianIncome ∧ age<60 := by unfold housingRelief; omega

--@ 25724 25725 | 年满六十新增符合本地自住附加税收入豁免的区间包含八成而排除一倍中位收入 | 只比59岁与60岁同一申请人，同一HUD中位数、核定扣除和当地采纳
theorem birthdayWindow (income medianIncome : Nat) :
    (housingRelief 60 income medianIncome ∧ ¬housingRelief 59 income medianIncome) ↔
    4*medianIncome≤5*income ∧ income<medianIncome := by unfold housingRelief; omega

--@ 24860 24861 24857 | 针对单一机构仅一户租赁项目，恰八成收入可过住房分支，但求过替代援助且仍不足或不可得的结论还须入纪要 | 已有资金规章和合格机构，住房路径、无经济发展替代，其他认定齐，不推批准；一般出版非本案
theorem cedacMinute (sought insufficient unavailable recorded : Bool) (income medianIncome : Nat)
    (h : 5*income=4*medianIncome) :
    (5*income≤4*medianIncome ∧ recorded ∧ sought ∧ (insufficient ∨ unavailable)) ↔
    (recorded ∧ sought ∧ insufficient) ∨ (recorded ∧ sought ∧ unavailable) := by grind

--@ 24862 24863 | 两院书记员分别在财年末九十日内收到年度报告仍可能漏掉审计长认定必要的审计 | 假设提交即收件，已知必要审计次数，完整年度报告不替代审计
theorem auditBurden (house senate required done : Nat) :
    (max house senate≤90 ∧ ¬(done≥required)) ↔
    house≤90 ∧ senate≤90 ∧ required-done>0 := by omega

--@ 25725 25716 | 附加税加额外地方收入方案下，满足三点总额的进一步分配比例门时，税率决定另一项且须至少一点 | 百分之一百分点为单位，净基数一致，无豁免，额外地方收入为正且无州联邦资金，已通知并认证，按采纳承诺非实际拨付
theorem equityMatch (tax companion : Nat) (h : companion>0) :
    (tax≥100 ∧ companion≤200 ∧ tax+companion≤300 ∧ tax+companion=300) ↔
    (100≤tax ∧ tax<300 ∧ companion=300-tax) := by omega

--@ 25717 25726 25729 | 地方保护账户兼收税票后已征附加费与预期收入地方债款，两者合计可能高于任一单源且不得仅凭司库批准支出 | 已采纳、税单已发且如期缴库，债券合法发行，只有这两项，当期无别的支付
theorem localLedger (tax proceeds : Nat) (treasurer legislative : Bool) :
    (tax+proceeds>max tax proceeds ∧ treasurer ∧ ¬legislative) ↔
    0<tax ∧ 0<proceeds ∧ treasurer ∧ ¬legislative := by grind

--@ 25718 25719 25720 | 匹配拨款可用的地方份额购置地产后，单独登记永久限制与委员会记载交易均不可省 | 按建议买入，委员会和立法机构推荐且一致，转让双方与对价资料齐才计记载
theorem matchingPurchase (recommend consistent restriction ledger : Bool) :
    (recommend ∧ consistent ∧ ¬(recommend ∧ consistent ∧ restriction ∧ ledger)) ↔
    recommend ∧ consistent ∧ (¬restriction ∨ ¬ledger) := by grind

--@ 25730 25731 | 登记处一份普通文件和一份市留置证明的附加费入州信托，外加自住房声明不增，管理费仍受独立百分之五门 | 无多项转引，非助理登记，仅算这组缴费，年度§10分母另给
theorem trustSurcharge (annual admin : Nat) :
    (50+25+0≤annual ∧ 100*admin≤5*annual ∧ annual<100) ↔
    annual≥75 ∧ annual<100 ∧ admin≤annual/20 := by omega

--@ 25721 25731 | §15款必入当地账户，州若也作为本级收入收到同款，禁止转拨且要求同款最终独占时才出现正额双计难题 | 反事实同时终局归属检验，州检察长代诉本身不等于州收入，不认定禁转拨或现实冲突
theorem recoveryDestination (amount : Nat) (stateReceipt : Bool) :
    (¬∃ state town : Nat, state+town=amount ∧ town=amount ∧ (stateReceipt → state=amount)) ↔
    amount>0 ∧ stateReceipt := by
  constructor
  · intro h
    by_cases hs : stateReceipt
    · exact ⟨Nat.pos_of_ne_zero (fun hz => h ⟨0, amount, by omega, rfl, fun _ => hz.symm⟩), hs⟩
    · exact False.elim (h ⟨0, amount, by omega, rfl, fun q => (hs q).elim⟩)
  · rintro ⟨hp,hs⟩ ⟨s,q,h,hq,hc⟩
    have := hc hs
    omega


-- Water and sewer transition.

--@ 24927 24932 | 受托保管短票收入不扩大用途，日常开支授权至一年，拨存条款却写三年，两个时间筛相异区间 | 从采纳起算整月，不含建设成本、已有收入或其他资金，不把可拨存当成可新发票据
theorem waterWindows (month expense revenue : Nat) (trust : Bool) :
    (trust ∧ month≤36 ∧ expense>revenue ∧ ¬(month≤12 ∧ expense>revenue)) ↔
    13≤month ∧ month≤36 ∧ trust ∧ expense-revenue>0 := by grind

def dismantle (covered : Bool) (month due paid : Nat) := covered=true ∧ month≥36 ∧ paid<due

--@ 24927 24952 24931 24939 | §10依申请担保的票据按§9转引严格编号未命中，与功能上按担保票据读在三年未足额处影响§14例外和§21解散触发 | 假设只发一种§10票，§9费率程序本身未给担保，三周年观察，已付包括再融资备款，本息到期，检验两读非裁定条号
theorem waterReference (applied : Bool) (due paid : Nat) :
    (dismantle applied 36 due paid ∧ ¬dismantle false 36 due paid ∧
      (applied=true) ≠ (false=true)) ↔ applied ∧ paid<due := by
  cases applied <;> simp [dismantle]

--@ 24927 24946 24948 | 短票亦入债券定义，贴现减记数额不减少发行前两责任人各十万的履约担保要求 | 只有执行主任和另一责任人，各自备保或合规统保；贴现合法；不处理发行额度核定
theorem positionBonds (face discount director officer : Nat) (blanket : Bool)
    (h : face>discount ∧ director+officer=200000) :
    (face-discount>0 ∧ (blanket ∨ (director=100000 ∧ officer=100000))) ↔
    blanket ∨ director=100000 := by grind

--@ 24928 24929 24930 | 指定收入专项债再融资，光有本金而欠赎回溢价或利息时，指定收入不足以覆盖这三项合计 | 委员会决议并认定提早偿付符合公益，其他费用准备金另足，非改作一般市债
theorem refinancing (funds principal premium interest : Nat) (h : funds=principal) :
    (funds<principal+premium+interest) ↔ premium>0 ∨ interest>0 := by omega

--@ 24933 24934 24931 | 受托人投资资格和第106章投资证券属性不因票面否认市偿债而丧失 | 正式债券无市担保例外，受托人控制款，票面声明已具，不判断投资审慎
theorem waterInvestment (issued fiduciary disclaimer : Bool) :
    ((issued ∧ fiduciary) ∧ issued ∧ disclaimer ∧ ¬(issued ∧ ¬disclaimer)) ↔
    issued ∧ fiduciary ∧ disclaimer := by grind

--@ 24935 24941 24944 | 可免一般外部同意与地方公投不免宪法所必需的额外步骤，误加两道外门的误拒区域 | 仅本章委员会发行债券，其他本章手续全，宪法合规独立输入
theorem charterOverride (agency referendum constitution : Bool) :
    (constitution ∧ ¬(constitution ∧ agency ∧ referendum)) ↔
    (¬agency ∨ ¬referendum) ∧ constitution := by grind

--@ 24938 24948 | 默认七月财年，满一年年度报告须有独立审计财表，立法机关单独按期收件不够 | 从财年结束分别计日，审计按适用原则，排除改财年；提交即收
theorem waterAccounts (legislative executiveDay : Nat) (audited : Bool) :
    (legislative≤120 ∧ ¬(max legislative executiveDay≤120 ∧ audited)) ↔
    legislative≤120 ∧ (executiveDay>120 ∨ ¬audited) := by grind

--@ 24949 24940 | 系统产权已移转时，混用车辆无双重指定批准仍不随转，抵触本章的地方规则也不再保留 | 以产权确已移转为输入；§22引§5、§6引§9另核；无明文例外，非合同
theorem mixedVehicle (vested designated approved inconsistent : Bool) :
    (vested ∧ inconsistent ∧ ¬(vested ∧ designated ∧ approved)) ↔
    (¬designated ∨ ¬approved) ∧ vested ∧ inconsistent := by grind

--@ 24946 24943 | D或E市筹委会创设须议会投票及市经理批准，三人由经理任命，市长同意不能代替后两步 | 单一城市，市长同意为真，经理批准与任命分计，成员无薪，未到多地联合阶段
theorem planningManager (seats : Nat) (council manager appointed : Bool) :
    (council ∧ seats=3 ∧ ¬(council ∧ manager ∧ appointed ∧ seats=3)) ↔
    council ∧ seats=3 ∧ (¬manager ∨ ¬appointed) := by grind

--@ 24945 24950 24948 | 特别法独立委员会董事会采纳后，原市雇员调入，养老延续与居住豁免不以新职位仍可比为条件，原文职保护则有此门 | 六至十二整月合法选定调入日，原养老会员、原不受居住限制且原有文职保护，工作主要相关，非另聘
theorem transferredRights (accepted comparable priorMember exemptBefore : Bool) (month : Nat) :
    ((accepted ∧ month≥6 ∧ month≤12) ∧ priorMember ∧ exemptBefore ∧
      ¬(accepted ∧ month≥6 ∧ month≤12 ∧ comparable)) ↔
    month≥6 ∧ month<13 ∧ accepted ∧ priorMember ∧ exemptBefore ∧ ¬comparable := by grind

--@ 24950 | 岗位空缺可偏好本市雇员或因缺款裁撤的前雇员，前雇员单有资历不够 | 与非委员会人员竞争，已申请，委员会未判断不合格，不推出录用
theorem hiringPreference (current former funds disqualified : Bool) :
    ((current ∨ former) ∧ ¬disqualified ∧ ¬((current ∨ (former ∧ funds)) ∧ ¬disqualified)) ↔
    ¬current ∧ former ∧ ¬funds ∧ ¬disqualified := by grind

--@ 24951 | 授权钻探实际地损已补偿，仍应在可能范围复原，不可将二者并为任选其一 | 无征收，既定损失和补偿同单位，复原可行性独立输入
theorem boringLoss (damage paid : Nat) (possible restored : Bool) :
    (paid≥damage ∧ ¬(paid≥damage ∧ (possible → restored))) ↔
    paid≥damage ∧ possible ∧ ¬restored := by grind

--@ 24952 | 逾期超过六月可走需求令路径，纵市镇留置更晚也不得干预市镇税收执行 | 以第一个完整月界观察，已依法设留置且市镇正行使救济，不排除其他路径
theorem utilityPriority (arrears noticeDay cityLien : Nat) :
    (arrears>6 ∧ ¬(cityLien≤noticeDay)) ↔ arrears≥7 ∧ noticeDay<cityLien := by omega


-- Assisted housing.

def protectedTenant (income mid : Nat) (inUnit restricted : Bool) :=
  5*income≤4*mid ∧ inUnit=true ∧ restricted=true

--@ 24990 24997 | 受保护低收入承租人即使领强化第8节券排除涨租限制，三年内仍有免遭无本人过错正当理由驱逐的保障 | 终止日居住且当时租金受项目限制，HUD家庭调整口径，前36整月，未计其他驱逐保护
theorem tenantProtections (income mid month : Nat) (resident restricted fault voucher : Bool)
    (hv : voucher) :
    (protectedTenant income mid resident restricted ∧ month<36 ∧ ¬fault ∧
      ¬(month<36 ∧ ¬voucher)) ↔
    5*income≤4*mid ∧ resident ∧ restricted ∧ month≤35 ∧ ¬fault := by
  unfold protectedTenant
  grind

--@ 24997 | 上一年度当地CPI升二点，一年两次合计涨幅不超五点也不合单次要求 | 两次均以上次租金为基数，整数百分点，首三年受保护、无强化券且排除两例外
theorem rentFrequency (a b : Nat) (h : a>0 ∧ b>0) :
    ((100+a)*(100+b)≤10500 ∧ ¬(2≤1)) ↔ a+b≤4 := by
  have : (100+a)*(100+b)=10000+100*a+100*b+a*b := by
    simp [Nat.mul_add,Nat.mul_comm,Nat.add_comm,Nat.add_left_comm,Nat.add_assoc]
  constructor
  · intro hp
    have hx := Nat.mul_pos h.1 h.2
    omega
  · intro hs
    have hx := Nat.mul_le_mul (show a≤4 by omega) (show b≤4 by omega)
    omega

--@ 24992 | 成年家庭成员当面收件与平信加留门缝是两条独立租客送达路径，普通挂号规则不能单用 | 已排除本人收件与其他当面收件，非租客按挂号带回执条件另测
theorem tenantService (adult first door certified : Bool) :
    (certified ∧ ¬(adult ∨ (first ∧ door))) ↔
    certified ∧ ¬adult ∧ (¬first ∨ ¬door) := by grind

--@ 24992 24993 24994 24996 | 距首次终止恰十五年仍须给购买机会，九十日内不报价仅放弃第3条，第三人合同仍须七日内交副本和拟约 | 非其他七例外，出售意向已书告且给付日即收，期满后次日起、两周年内签约，无延展
theorem unofferedSale (years contractDay anniversary delivered : Nat)
    (h : years=15 ∧ delivered≥contractDay) :
    (¬(years>15) ∧ contractDay>90 ∧ contractDay≤anniversary ∧ delivered≤contractDay+7) ↔
    91≤contractDay ∧ contractDay≤anniversary ∧ delivered-contractDay≤7 := by omega

--@ 24994 | 当第三人定金足二十五万，购价首次达到一千二百五十万美元时二个百分点上界才不再压低固定上限 | 托管条款合格，未协商改限，按整美元上限
theorem earnestMoney (price deposit : Nat) (h : 250000≤deposit) :
    min deposit (min (price/50) 250000)=250000 ↔ 12500000≤price := by omega

--@ 24990 24993 24995 24998 | 住房所在地书请且可行须获指定，签保价协议后购买仍需监管协议，市镇采购法第16条豁免不免此条件 | 未撤销指定，监管协议含联邦Mark Up权益保护，限定本章采购
theorem municipalBuyer (site request infeasible written regulatory : Bool) :
    ((site ∧ request ∧ ¬infeasible ∧ written) ∧ ¬(site ∧ regulatory)) ↔
    site ∧ request ∧ written ∧ ¬infeasible ∧ ¬regulatory := by grind

--@ 24999 | 第4条出售下证书申请需依租客请求给副本，主管确认合规三十日内发，发后一年内登记可落在收件后第395日 | 无闰日且整一年365日，申请其他材料和政府副送已齐，登记完成晚于发证
theorem saleCertificate (issued filed : Nat) (request copySent : Bool) :
    (issued≤30 ∧ issued≤filed ∧ filed≤issued+365 ∧ filed≥395 ∧ (request → copySent)) ↔
    issued=30 ∧ filed=395 ∧ (¬request ∨ copySent) := by grind

-- Development incentive programs.

--@ 25018 25019 25021 | 门户市镇仅拟设区时可过项目初步区位门，至少一套非市价住宅的八成市价项目须至少五套，正式认证仍要指定 | 2021起税年，实质翻修，独立调查确认需求并依计划申请，其他市税豁免等齐，市价按主管标准，无混合用途争点
theorem hdipRatio (market other : Nat) (proposed designated : Bool) (h : other≥1) :
    ((proposed ∨ designated) ∧ 2≤market+other ∧ 5*market≥4*(market+other) ∧ ¬designated) ↔
    proposed ∧ ¬designated ∧ market≥4*other ∧ market+other≥5 := by grind

--@ 25018 25021 25022 | 已认证五户四市价项目不能据总成本直接给四分一抵免；各套等额合格开支时上限只达总数五分一 | 2021起税年，主管确按户归属，其他额度、裁量和结转另核
theorem hdipCredit (perUnit credit : Nat) :
    (5*4≥4*5 ∧ 4*credit≤4*perUnit) ↔ 5*credit≤5*perUnit := by omega

-- Tourism destination marketing.

--@ 25023 25027 25024 | 一百个符合条件旅宿成员各一票且全数为选举人，过半可请解散但不足设立比例的签名区间 | 周年起三十日窗口内，62%按下限读，解散只测比例和窗口，未推市镇批准
theorem tourismCoalition (signatures offset : Nat) :
    (offset<30 ∧ 2*signatures>100 ∧ ¬(100*signatures≥62*100)) ↔
    offset≤29 ∧ signatures≥51 ∧ signatures≤61 := by omega

--@ 25023 25027 25030 | 辖内在册且应税旅馆须计入方法考量，但未合计划条件不因被列名即承担特别征收 | c.64G合格酒店，运营中，非新加入，只测试必要条件
theorem tourismList (taxable inside listed criteria : Bool) :
    (taxable ∧ inside ∧ listed ∧ ¬(taxable ∧ inside ∧ criteria)) ↔
    inside ∧ listed ∧ taxable ∧ ¬criteria := by grind

--@ 25026 25033 25028 | 管理实体一般举债权不省举债修订听证；与初设同日听证且同日提前通知，修订决定窗口先到期 | 委员会已建议，公告首日与初设书面通知同日，初设60日收件门另足，听证当日结束，非推定批准
theorem tourismAmendment (lead delay : Nat) :
    (lead≥30 ∧ lead≥14 ∧ delay≤45 ∧ ¬(delay≤30)) ↔
    lead≥30 ∧ 31≤delay ∧ delay≤45 := by omega

--@ 25032 | 及时在批准48小时内送达则季度前28日门必满足；逾时仍可能赶上，不满足该季度通知门的精确窗口 | 整小时模型，首个符合超过三十日间隔的季度起点给定，一日按24小时，未计历法特殊调整
theorem quarterDelay (received start : Nat) (h : start>30*24) :
    (received≤48 → received+28*24≤start) ∧
    ((received>48 ∧ received+28*24≤start) ↔ 49≤received ∧ received≤start-672) := by omega


-- School building aid.

--@ 26840 26833 26853 | 替代方案须纳入可选项考量，但租金、学费与交通合计较同效建设更贵即不得报销 | 只含三项认可成本，不含重大改造新建，主管已作比较认定，其他项目条件另核
theorem alternativeReview (rent tuition transit buildCost : Nat) :
    (rent+tuition≤buildCost ∧ rent+tuition+transit>buildCost) ↔
    rent+tuition≤buildCost ∧ transit>buildCost-(rent+tuition) := by omega

--@ 26830 26831 26842 26838 | 再融资前14日足期通知且按实际利率计并未解除原有付款表被暂停的效果，核定比例也不得过八成 | 固定确已暂停、无替表，适用本章，比例按百分点，利率同口径，排除其他补助
theorem refinancingSchedule (lead rate applied percent : Nat) (paused : Bool)
    (h : paused) :
    (lead≥14 ∧ rate=applied ∧ percent≤80 ∧ ¬(percent≤80 ∧ ¬paused)) ↔
    13<lead ∧ rate=applied ∧ percent<81 := by grind

--@ 26834 26850 | 十年内同校获批项目关联门与近十年处置校舍后申请替代工程门不同，不可用无法预见替代不相关 | 仅一个前项目且十年内，曾处置、是否替代及委员会认定为输入，排除非营利裁量豁免
theorem schoolHistory (related replacing unforeseeable : Bool) :
    ((¬replacing ∨ unforeseeable) ∧ ¬(¬related ∧ (¬replacing ∨ unforeseeable))) ↔
    related ∧ (¬replacing ∨ unforeseeable) := by grind

--@ 26834 | 2004年7月1日后批准项目，即便不再领款，二十年内收过款的部分出租低于独立估价须预获书面同意，获准仍需报告 | 排除非营利例外及特许学校剩余容量，使用规划和收益分担另核
theorem facilityLease (recent written report : Bool) (rent value : Nat) :
    (recent ∧ rent<value ∧ (rent≥value ∨ written) ∧ ¬report) ↔
    recent ∧ written ∧ ¬report ∧ value-rent>0 := by grind

--@ 26835 26836 26846 | 六月底逐校含维护状况的清单与财年审计报表不能互代，维护评价另须覆盖构件、记录、人员和供应商合同 | 两份年报各自收件人齐，6月内提交逐校年报，四类完整性分别核，财务表需独立注册会计师事务所审计
theorem separateReturns (june classes : Nat) (inventory audit : Bool)
    (h : classes≤4) :
    (june≤30 ∧ inventory ∧ audit ∧ ¬(june≤30 ∧ inventory ∧ audit ∧ classes=4)) ↔
    june≤30 ∧ inventory ∧ audit ∧ classes≤3 := by grind

--@ 26841 26846 | 州授权代理的财务查账权不将安全图纸变成公共记录，完工后补送竣工图另有拨款前提 | 已批准建设且完工，四类收件机关均在，初始图纸已经提交，限第20条机密性和竣工后义务
theorem confidentialPlans (agent appropriated supplied : Bool) :
    (agent ∧ ¬supplied ∧ (appropriated → supplied)) ↔
    agent ∧ ¬appropriated ∧ ¬supplied := by grind

--@ 26843 | 咨询会五官员代表加十七外部成员另有不表决秘书；年度开四次会且每季至少一次只能每季一次 | 席位齐、无重复，仅按本条列明不投票者计算
theorem advisoryMeetings (q1 q2 q3 q4 voting : Nat)
    (h : q1+q2+q3+q4=4 ∧ voting+1=5+1+17) :
    (q1≥1 ∧ q2≥1 ∧ q3≥1 ∧ q4≥1) ↔ q1=1 ∧ q2=1 ∧ q3=1 ∧ q4=1 ∧ voting=22 := by omega

--@ 26844 26845 | 已发行再融资债替代的本金不计百亿余额门，但仍有余额且未充分安排清偿不得使终止法生效 | 金额单位百万，排除本金小于总额，剩余债仍未清，不将发新债当然视为所有债务已充分保障
theorem schoolDebtLimit (total retiredBase : Nat) (provided : Bool) (h : retiredBase<total) :
    (total-retiredBase≤10000 ∧ total>10000 ∧ ¬(total=0 ∨ provided)) ↔
    total≤10000+retiredBase ∧ 10000<total ∧ ¬provided := by grind

--@ 26847 | 两期州应拨款连续扣抵已认证欠款，恰在第二期清零的充要界 | 同一地方无新欠项、诉讼或其他扣抵，机关持续收款，另行损害赔偿排除
theorem schoolOffset (due first second : Nat) :
    (due-min due first>0 ∧ due-min due first-min (due-min due first) second=0) ↔
    first<due ∧ due≤first+second := by omega

--@ 26848 26849 | 获准合同的校舍需求调查可申报销，而未达标准的设施意向书须获告知且不当然取得拨款 | 适格申请，调查附件已齐、意向获当地表决，主管确定不合，通知义务单计
theorem surveyRequest (approved docs voted fails notified : Bool) :
    ((approved ∧ docs) ∧ voted ∧ ¬(fails → notified)) ↔
    approved ∧ voted ∧ docs ∧ fails ∧ ¬notified := by grind

--@ 26851 | 2023财年十二亿限额排除加速维修，若下一年销售税增长高于6.5%，限额按6.5%增长而非沿用实批数 | 百万美元，增长按基点，假设增长非负，非实际收入记录
theorem schoolGrowth (ordinary repair growth : Nat) (h : growth>650) :
    (ordinary≤1200 ∧ ordinary+repair>1200 ∧ 1200*(10000+min growth 650)=1278*10000) ↔
    ordinary≤1200 ∧ repair>1200-ordinary := by omega

--@ 26852 26850 | 两财年支出合计足半不必逐年达半，前项目不相关也无法补足逐年缺额 | 两年各法定基础和100，其他适用年份足，非2000年7月前首领且无豁免，前次十年内同校
theorem maintenanceYears (one two : Nat) (related : Bool) (h : one+two=100) :
    (¬related ∧ ¬(2*one≥100 ∧ 2*two≥100)) ↔ ¬related ∧ one≠two := by grind


-- County charter procedures.

--@ 24301 24303 24296 24297 | 除巴恩斯特布尔县，已经采纳本章备选章程可依章立法，采纳前公投本身不封锁 | 保留一般法、州宪法，使用本章权限而非否定其他合法路径，存续县，采纳为选民通过
theorem charterPower (barnstable adopted general constitutional prior : Bool) :
    ((¬barnstable ∧ adopted ∧ general ∧ constitutional) ∧
      ¬(¬barnstable ∧ adopted ∧ general ∧ constitutional ∧ ¬prior)) ↔
    prior ∧ ¬barnstable ∧ adopted ∧ general ∧ constitutional := by grind

--@ 24290 24304 24295 | 章程修订提案无政党标识且同职异名登记机关认证可计，前次选举登记人数20001时至少1001签名 | 仅请愿路径，效力资格和逐页格式齐，二月最后周二前已交，无其他决议
theorem revisionSignatures (sigs : Nat) (regular equivalent partisan : Bool) :
    ((regular ∨ equivalent) ∧ ¬partisan ∧ 20*sigs≥20001) ↔
    ¬partisan ∧ sigs≥1001 ∧ (regular ∨ equivalent) := by grind

--@ 24305 24307 24306 | 十五民选席兼有全县与分区两类，恰对应人口五万至不足二十万；同一区选民签名150至299只够分区 | 最新联邦普查，同地签名均合格，候选人本区登记，无党派标志且按时，非成员遴选
theorem dualNomination (pop signatures : Nat) :
    ((if pop<50000 then 15 else if pop<200000 then 5 else 0)=5 ∧
      signatures≥150 ∧ ¬(signatures≥300)) ↔
    50000≤pop ∧ pop<200000 ∧ signatures≥150 ∧ signatures≤299 := by
  split <;> grind

--@ 24291 24305 24307 | 非主席县开支咨询员不能仅以该身份投推荐票，公投通过且当选委员才另具委员身份；选举委员资格不以本人支持公投为条件 | 非当然委员或代理，已合法参选；仅比较委员会通过后任职身份与本人反对公投
theorem advisoryCapacity (approved elected votedYes : Bool) :
    ((approved ∧ elected) ∧ ¬(approved ∧ elected ∧ votedYes)) ↔
    ¬votedYes ∧ approved ∧ elected := by grind

--@ 24307 24308 | 分区委员丧失本区登记产生空缺，全县但区外选民不能递补；空缺本身不停止工作 | 委员会仍存续，原委员无其他缺位原因，递补按相应选区
theorem districtVacancy (district lost county liveInDistrict : Bool) :
    (lost ∧ county ∧ ¬(if district then liveInDistrict=true else county=true)) ↔
    lost ∧ district ∧ county ∧ ¬liveInDistrict := by cases district <;> simp <;> grind

--@ 24292 24308 24310 | 不建议新章程时向州交最终报告后三十日同时是委员会存续终点与决算时限；组织首会另从选举认证起十五日 | 同日向两地交最终报告、十八个月内，无另交选民提案，按日差，不判终日办公时刻
theorem charterAccounts (certified meeting report byEighteen ledger : Nat)
    (h : certified≤meeting ∧ meeting≤report ∧ report≤ledger) :
    (meeting≤certified+15 ∧ report≤byEighteen ∧ ledger≤report+30 ∧ ledger≥report+30) ↔
    meeting-certified≤15 ∧ report≤byEighteen ∧ ledger-report=30 := by omega

--@ 24292 24304 | 同一登记基数下请愿至少百分之五，最终报告向公众备印至少千分之一，前一最低数不会大于后一最低数的五十倍 | 假设两期登记数不变，至少提前90日，按精确向上取整，非实际签名比
theorem printedReports (voters : Nat) :
    (voters+19)/20 ≤ 50*((voters+999)/1000) ∧
    (50*((voters+999)/1000) - (voters+19)/20) ≤49 := by omega

--@ 24310 | 无咨询会批准时整笔35000入账同千分之一预算上限相容的必要充分条件；即使批准，按此初额累计不得过175000 | 比较首笔足额和预算限额的文字输入，未决定预算较低时的应付数额，二十日时限另足
theorem commissionBudget (budget extraAmount : Nat) (approval : Bool) :
    ((approval ∨ 1000*35000≤budget) ∧ 35000+extraAmount≤5*35000) ↔
    (approval ∨ budget≥35000000) ∧ extraAmount≤140000 := by grind

--@ 24293 24294 24295 | 特别章程和改制立法均已制定送投票时，可受分别多数与多个相冲突非备选提案最高票优先的联合检验 | 假设二者均构成本条章程修订，票数不同，同101张有效票，甲票多，效力次序见后题
theorem twoMajorities (first second : Nat) (h : first>second) :
    (2*first>101 ∧ 2*second>101 ∧ ¬(second>first)) ↔
    second≥51 ∧ first≥52 := by omega

def lowerProvision (alternative conflicts : Bool) (votes ballots : Nat) :=
  2*votes>ballots ∧ ¬alternative ∧ ¬conflicts

--@ 24295 | 最高赞成票提案已通过，较少票的另一已通过提案，纯备选全失效，非备选仅抵触条款被阻；二者对该条款结果何时相同 | 只有两案，最高者唯一，同日施行，不讨论平票与解释性协调
theorem amendmentChoice (conflicts : Bool) (votes ballots : Nat)
    (h : 2*votes>ballots) :
    (lowerProvision true conflicts votes ballots ↔ lowerProvision false conflicts votes ballots) ↔
    conflicts := by cases conflicts <;> simp [lowerProvision,h]

--@ 24298 24302 | 九席全体票下，条例十日内退回的否决复议与一般雇员处分三十五日内否决均需六票，错用出席七人基数会多放五票 | 两独立事件均由同一届委员会处理，非犯罪指控，未排除雇员其他保护
theorem fullBoardVote (votes vetoDay reviewDay : Nat) :
    (vetoDay≤10 ∧ reviewDay≤35 ∧ 3*votes≥2*7 ∧ ¬(3*votes≥2*9)) ↔
    vetoDay≤10 ∧ reviewDay≤35 ∧ votes=5 := by omega

--@ 24299 24302 | 同日送达，经理免职听证与一般雇员应请处分听证同在第30日，后五日内同票数通过经理免职且足以否决雇员处分 | 九席全体，经理普通多数；非公信犯罪，已请求听证，副本即时送，雇员程序否决及工资地位效果另核
theorem hearingReview (day review yes : Nat)
    (h : day=30 ∧ day<review) :
    (15≤day ∧ day≤30 ∧ review≤35 ∧ 2*yes>9 ∧ 3*yes≥18) ↔
    review-day≤5 ∧ yes≥6 := by omega

--@ 24299 24300 | 两种县制固定任期的主法律顾问上限相差一年，助理均不得超三年 | 非随时免职方案，分别依行政法典或法定指定，整年，仅比较年限，不解禁止制定期间双重否定
theorem counselTerms (lead assistant : Nat) :
    (lead≤4 ∧ assistant≤3 ∧ ¬(lead≤3 ∧ assistant≤3)) ↔
    lead=4 ∧ assistant<4 := by omega


-- Zoning.

--@ 24741 24747 | 邻居之邻在三百英尺内可获通知，但共同起诉每人都要单独具体证明损害，且市镇收诉状也受二十日门 | 现行第三人原告两名，各非原申请人，税册齐，排除其他通知身份；损害参数含可信证据、可能因果和特有可测私益
theorem neighborStanding (dist filed delivered : Nat) (one two : Bool)
    (_h : filed≤delivered) :
    (dist≤300 ∧ filed≤20 ∧ (one ∨ two) ∧ ¬(delivered≤20 ∧ one ∧ two)) ↔
    dist≤300 ∧ filed≤20 ∧ (one ∨ two) ∧ (delivered>20 ∨ one≠two) := by grind

--@ 24740 24741 24744 | 变更豁免申请需法定听证公告和张贴，特殊地形重大困难仍不能单独授权本区禁止用途 | 上诉委员会受理，首次登报及张贴均至少14日且连续两周登报、邮寄另齐，非1976前延续，公共利益等条件足
theorem variancePower (printed posted : Nat) (hardship authorizes : Bool) :
    (printed≥14 ∧ posted≥14 ∧ hardship ∧ ¬(hardship ∧ authorizes)) ↔
    min printed posted≥14 ∧ hardship ∧ ¬authorizes := by grind

--@ 24742 24746 | 三人或五人上诉委员会两年内重审，少一票支持的情形仅五人会可过重大变化表决门，另需规划委员会同意 | 其他通知、记载、实质变化齐，既有终局不利，地方规划委员会五人无更多门
theorem rehearingBoard (size planning : Nat) (h : size=3 ∨ size=5) :
    (((size=3 ∧ size-1≥3) ∨ (size≠3 ∧ size-1≥4)) ∧ planning≥4) ↔
    size=5 ∧ planning≥4 := by omega

--@ 24757 24758 24745 | 书面执法请求后十四日内具理由拒绝，受害人决定后三十日内申诉，自请求第四十四日尚能及时的精确条件 | 当日送达符合资格的正式拒绝决定，申请与书记员收件同日，无另行起算
theorem refusalAppeal (refusal day : Nat) (h : refusal≤day) :
    (refusal≤14 ∧ day≤refusal+30 ∧ day≥44) ↔ refusal=14 ∧ day=44 := by omega

--@ 24745 24759 | 上诉委员会普通程序百日与特别许可听证后九十日有不同后果；同在第101日决定，普通已越线但特许仍及时的听证窗口 | 双案提交即收，听证日即结束，无书面展期，未推已履行默许通知登记
theorem pairedDecisions (hearing : Nat) :
    (hearing≤65 ∧ ¬(101≤100) ∧ 101≤hearing+90) ↔
    11≤hearing ∧ hearing≤65 := by omega

--@ 24753 24741 | 合格室外餐桌扩展获准后向市镇书记员存通知即可立即实施，不受普通第11条十四日公告门 | 现场制餐、许可及户外就座均符合，首长已建程序，不含酒牌，未另设公告
theorem outdoorService (noticeDays : Nat) (allowed onFile : Bool) :
    (allowed ∧ onFile ∧ ¬(allowed ∧ onFile ∧ noticeDays≥14)) ↔
    allowed ∧ onFile ∧ noticeDays≤13 := by grind

--@ 24754 24755 24761 | 太阳能叠加区本可与原区重叠；若五张图无索引即使14日转送、65日办听证也仍漏地图门 | §5普通提案，地区内同类一致，图纸指分区图，非另设的太阳通行权地图，只测指定要求
theorem solarOverlay (transfer hearing sheets : Nat) (indexMap : Bool)
    (_h : transfer≤hearing) :
    (transfer≤14 ∧ hearing≤transfer+65 ∧ hearing≥79 ∧ ¬(sheets>4 → indexMap)) ↔
    transfer=14 ∧ hearing=79 ∧ sheets≥5 ∧ ¬indexMap := by grind

--@ 24756 24760 | 法定书店类别受9A约束即不入第6条既存保护，特别许可还要排除两种前科，其他资格不当然补救 | 地方已采纳，既有合法经营，前科为c119§63或c272§28，未评估地方规定合宪性
theorem useException (category convictionA convictionB : Bool) :
    (category ∧ ¬(category ∧ ¬(convictionA ∨ convictionB)) ∧ ¬(¬category)) ↔
    category ∧ (convictionA ∨ convictionB) := by grind

--@ 24762 | 增面积附属托儿所九名儿童至少半数的努力目标，四名已合格时第五名恰110%仍能达到该人数目标 | 其余四名收入超标，以州家庭收入中位数为基准，不把尽力义务转成保障结果
theorem childcareTarget (income mid : Nat) :
    2*(4+(if 100*income≤110*mid then 1 else 0))≥9 ↔
    10*income≤11*mid := by split <;> omega

end MA.Town64.Town
#print axioms MA.Town64.Town.pairedViewers
#print axioms MA.Town64.Town.fenceExit
#print axioms MA.Town64.Town.brookReading
#print axioms MA.Town64.Town.certifiedRepair
#print axioms MA.Town64.Town.stagedFence
#print axioms MA.Town64.Town.commonStock
#print axioms MA.Town64.Town.nantucket
#print axioms MA.Town64.Town.provisionalLine
#print axioms MA.Town64.Town.viewerCharges
#print axioms MA.Town64.Town.spiteFence
#print axioms MA.Town64.Town.sundayDriver
#print axioms MA.Town64.Town.mergedRoles
#print axioms MA.Town64.Town.impoundRoutes
#print axioms MA.Town64.Town.animalNotices
#print axioms MA.Town64.Town.threeWeeks
#print axioms MA.Town64.Town.disputedAnimals
#print axioms MA.Town64.Town.auctionResidual
#print axioms MA.Town64.Town.rescueBand
#print axioms MA.Town64.Town.coastDispute
#print axioms MA.Town64.Town.borderMarkers
#print axioms MA.Town64.Town.markerRemoval
#print axioms MA.Town64.Town.newAngle
#print axioms MA.Town64.Town.permanentStream
#print axioms MA.Town64.Town.thirdTown
#print axioms MA.Town64.Town.infirmaryOrder
#print axioms MA.Town64.Town.payingResident
#print axioms MA.Town64.Town.essexDistrict
#print axioms MA.Town64.Town.closedSaturday
#print axioms MA.Town64.Town.planRefusal
#print axioms MA.Town64.Town.specialPlan
#print axioms MA.Town64.Town.entryTime
#print axioms MA.Town64.Town.receiptOnly
#print axioms MA.Town64.Town.namesInUse
#print axioms MA.Town64.Town.noNetting
#print axioms MA.Town64.Town.marginalNotes
#print axioms MA.Town64.Town.federalNotices
#print axioms MA.Town64.Town.differentAttestation
#print axioms MA.Town64.Town.oldBankruptcy
#print axioms MA.Town64.Town.assessorException
#print axioms MA.Town64.Town.charityTrust
#print axioms MA.Town64.Town.mismatchedReference
#print axioms MA.Town64.Town.successorRecord
#print axioms MA.Town64.Town.authorizedCopy
#print axioms MA.Town64.Town.pairedTerms
#print axioms MA.Town64.Town.titleCompensation
#print axioms MA.Town64.Town.countyTechnology
#print axioms MA.Town64.Town.secondAssistant
#print axioms MA.Town64.Town.worcesterAttest
#print axioms MA.Town64.Town.removalWindows
#print axioms MA.Town64.Town.cureAndForfeit
#print axioms MA.Town64.Town.bondCopy
#print axioms MA.Town64.Town.neighboringService
#print axioms MA.Town64.Town.courtAttendance
#print axioms MA.Town64.Town.specialVacancy
#print axioms MA.Town64.Town.deputyCard
#print axioms MA.Town64.Town.islandPay
#print axioms MA.Town64.Town.twoAccounts
#print axioms MA.Town64.Town.coastalMaps
#print axioms MA.Town64.Town.temporaryRecord
#print axioms MA.Town64.Town.docketAndFile
#print axioms MA.Town64.Town.meetingPenalty
#print axioms MA.Town64.Town.saleWindow
#print axioms MA.Town64.Town.deedBar
#print axioms MA.Town64.Town.nonVotingAdvisers
#print axioms MA.Town64.Town.countyReturn
#print axioms MA.Town64.Town.saturdayReadings
#print axioms MA.Town64.Town.countyCosts
#print axioms MA.Town64.Town.grantFunds
#print axioms MA.Town64.Town.agriculturalTaking
#print axioms MA.Town64.Town.constructionShift
#print axioms MA.Town64.Town.historicPay
#print axioms MA.Town64.Town.voterThreshold
#print axioms MA.Town64.Town.signaturesInvariant
#print axioms MA.Town64.Town.warrantDay
#print axioms MA.Town64.Town.parallelSites
#print axioms MA.Town64.Town.emergencyLocation
#print axioms MA.Town64.Town.callingJustice
#print axioms MA.Town64.Town.voterAccess
#print axioms MA.Town64.Town.sevenChallenges
#print axioms MA.Town64.Town.secretMargin
#print axioms MA.Town64.Town.committeeBudget
#print axioms MA.Town64.Town.warningStages
#print axioms MA.Town64.Town.precinctVote
#print axioms MA.Town64.Town.absentMember
#print axioms MA.Town64.Town.mayoralLimits
#print axioms MA.Town64.Town.chamberVeto
#print axioms MA.Town64.Town.interimElection
#print axioms MA.Town64.Town.dualOffices
#print axioms MA.Town64.Town.causeHearing
#print axioms MA.Town64.Town.commonWarrant
#print axioms MA.Town64.Town.removableAssets
#print axioms MA.Town64.Town.twoRegistries
#print axioms MA.Town64.Town.homeEntry
#print axioms MA.Town64.Town.parkPetition
#print axioms MA.Town64.Town.farmLandmark
#print axioms MA.Town64.Town.specificCountyBar
#print axioms MA.Town64.Town.forumLock
#print axioms MA.Town64.Town.deferredAward
#print axioms MA.Town64.Town.valuationWaiver
#print axioms MA.Town64.Town.checkWindow
#print axioms MA.Town64.Town.depositNotice
#print axioms MA.Town64.Town.writLists
#print axioms MA.Town64.Town.partialPayment
#print axioms MA.Town64.Town.refundOrFurther
#print axioms MA.Town64.Town.refundRates
#print axioms MA.Town64.Town.historicalYield
#print axioms MA.Town64.Town.injuryDate
#print axioms MA.Town64.Town.taxOnTaking
#print axioms MA.Town64.Town.disasterBasis
#print axioms MA.Town64.Town.lateNotice
#print axioms MA.Town64.Town.contingentRemainder
#print axioms MA.Town64.Town.revivedClaims
#print axioms MA.Town64.Town.coOwnerActions
#print axioms MA.Town64.Town.litigationChoices
#print axioms MA.Town64.Town.satisfactionClock
#print axioms MA.Town64.Town.rentsAndIncome
#print axioms MA.Town64.Town.trustCosts
#print axioms MA.Town64.Town.apportionment
#print axioms MA.Town64.Town.mortgageOrder
#print axioms MA.Town64.Town.assessedYears
#print axioms MA.Town64.Town.costBases
#print axioms MA.Town64.Town.companySecurity
#print axioms MA.Town64.Town.structuresAfterAward
#print axioms MA.Town64.Town.abandonedEasement
#print axioms MA.Town64.Town.federalDecree
#print axioms MA.Town64.Town.taxPriority
#print axioms MA.Town64.Town.smallProject
#print axioms MA.Town64.Town.federalReview
#print axioms MA.Town64.Town.emergencyRelocation
#print axioms MA.Town64.Town.sanitaryShare
#print axioms MA.Town64.Town.mortgageRelocation
#print axioms MA.Town64.Town.clientLoss
#print axioms MA.Town64.Town.laterHousingClock
#print axioms MA.Town64.Town.rentCeiling
#print axioms MA.Town64.Town.alternativeOrder
#print axioms MA.Town64.Town.dualTen
#print axioms MA.Town64.Town.returnDay
#print axioms MA.Town64.Town.appealDifference
#print axioms MA.Town64.Town.juryRange
#print axioms MA.Town64.Town.interlocutoryVesting
#print axioms MA.Town64.Town.bettermentCosts
#print axioms MA.Town64.Town.missingRespondent
#print axioms MA.Town64.Town.doubleCap
#print axioms MA.Town64.Town.surrenderValuation
#print axioms MA.Town64.Town.inRemPayment
#print axioms MA.Town64.Town.silentDenial
#print axioms MA.Town64.Town.inheritedAbatement
#print axioms MA.Town64.Town.abatementForum
#print axioms MA.Town64.Town.pleadingDates
#print axioms MA.Town64.Town.leaseBurden
#print axioms MA.Town64.Town.installmentBoundary
#print axioms MA.Town64.Town.vacantLot
#print axioms MA.Town64.Town.deferralDifference
#print axioms MA.Town64.Town.spouseRecovery
#print axioms MA.Town64.Town.divisionAndReassessment
#print axioms MA.Town64.Town.cornerLot
#print axioms MA.Town64.Town.estimatedSewer
#print axioms MA.Town64.Town.stormCredit
#print axioms MA.Town64.Town.sewerDates
#print axioms MA.Town64.Town.exemptCommitment
#print axioms MA.Town64.Town.tenantCharges
#print axioms MA.Town64.Town.sharedSewer
#print axioms MA.Town64.Town.nitrogenWorks
#print axioms MA.Town64.Town.connectionCredit
#print axioms MA.Town64.Town.sidewalkAllocation
#print axioms MA.Town64.Town.alienationTail
#print axioms MA.Town64.Town.sidewalkProjections
#print axioms MA.Town64.Town.sidewalkRedundancy
#print axioms MA.Town64.Town.adjoiningTree
#print axioms MA.Town64.Town.highwayTrees
#print axioms MA.Town64.Town.diameterObjection
#print axioms MA.Town64.Town.treeNotice
#print axioms MA.Town64.Town.utilityTrees
#print axioms MA.Town64.Town.utilityCalendar
#print axioms MA.Town64.Town.signEnforcement
#print axioms MA.Town64.Town.publicTreeDamage
#print axioms MA.Town64.Town.priorFerry
#print axioms MA.Town64.Town.ferryPenalties
#print axioms MA.Town64.Town.ferryVoters
#print axioms MA.Town64.Town.canalLoading
#print axioms MA.Town64.Town.canalFence
#print axioms MA.Town64.Town.landings
#print axioms MA.Town64.Town.landingAppeal
#print axioms MA.Town64.Town.landingPublication
#print axioms MA.Town64.Town.vacancySequence
#print axioms MA.Town64.Town.aidOrRefusal
#print axioms MA.Town64.Town.cuttingScope
#print axioms MA.Town64.Town.lineInspection
#print axioms MA.Town64.Town.sparkResponse
#print axioms MA.Town64.Town.shiftedExpense
#print axioms MA.Town64.Town.noticeFunds
#print axioms MA.Town64.Town.neighboringWarden
#print axioms MA.Town64.Town.patrolAndAccess
#print axioms MA.Town64.Town.towerLocation
#print axioms MA.Town64.Town.sharedAssistants
#print axioms MA.Town64.Town.enrollmentTurnover
#print axioms MA.Town64.Town.januaryRoll
#print axioms MA.Town64.Town.absenceVsMembership
#print axioms MA.Town64.Town.schoolCopies
#print axioms MA.Town64.Town.lateButReceived
#print axioms MA.Town64.Town.aidAndLocal
#print axioms MA.Town64.Town.carryAndAid
#print axioms MA.Town64.Town.lostExemption
#print axioms MA.Town64.Town.regulationsAndWaiver
#print axioms MA.Town64.Town.allocationAndData
#print axioms MA.Town64.Town.teacherRepresentation
#print axioms MA.Town64.Town.excessiveGrowth
#print axioms MA.Town64.Town.formulaDisclosure
#print axioms MA.Town64.Town.effectiveRules
#print axioms MA.Town64.Town.missingPredicate
#print axioms MA.Town64.Town.districtMaps
#print axioms MA.Town64.Town.recommendationDelay
#print axioms MA.Town64.Town.paintReview
#print axioms MA.Town64.Town.solarChanges
#print axioms MA.Town64.Town.historicReview
#print axioms MA.Town64.Town.dailyPreservation
#print axioms MA.Town64.Town.agriculturalMap
#print axioms MA.Town64.Town.agriculturalWait
#print axioms MA.Town64.Town.ceasedFarming
#print axioms MA.Town64.Town.pooledBoards
#print axioms MA.Town64.Town.certificateDenial
#print axioms MA.Town64.Town.initialPremium
#print axioms MA.Town64.Town.unreportedClaims
#print axioms MA.Town64.Town.ratingRefund
#print axioms MA.Town64.Town.deemedInsolvent
#print axioms MA.Town64.Town.privilegedUse
#print axioms MA.Town64.Town.tailCoverage
#print axioms MA.Town64.Town.districtCoalition
#print axioms MA.Town64.Town.bidDeclaration
#print axioms MA.Town64.Town.renewalQuorum
#print axioms MA.Town64.Town.districtDebt
#print axioms MA.Town64.Town.feeAndInterest
#print axioms MA.Town64.Town.districtHearing
#print axioms MA.Town64.Town.earlyConstruction
#print axioms MA.Town64.Town.releaseOfLimits
#print axioms MA.Town64.Town.interimNotes
#print axioms MA.Town64.Town.aidIntercept
#print axioms MA.Town64.Town.localExposure
#print axioms MA.Town64.Town.bondRecital
#print axioms MA.Town64.Town.housingCutoff
#print axioms MA.Town64.Town.birthdayWindow
#print axioms MA.Town64.Town.cedacMinute
#print axioms MA.Town64.Town.auditBurden
#print axioms MA.Town64.Town.equityMatch
#print axioms MA.Town64.Town.localLedger
#print axioms MA.Town64.Town.matchingPurchase
#print axioms MA.Town64.Town.trustSurcharge
#print axioms MA.Town64.Town.recoveryDestination
#print axioms MA.Town64.Town.waterWindows
#print axioms MA.Town64.Town.waterReference
#print axioms MA.Town64.Town.positionBonds
#print axioms MA.Town64.Town.refinancing
#print axioms MA.Town64.Town.waterInvestment
#print axioms MA.Town64.Town.charterOverride
#print axioms MA.Town64.Town.waterAccounts
#print axioms MA.Town64.Town.mixedVehicle
#print axioms MA.Town64.Town.planningManager
#print axioms MA.Town64.Town.transferredRights
#print axioms MA.Town64.Town.hiringPreference
#print axioms MA.Town64.Town.boringLoss
#print axioms MA.Town64.Town.utilityPriority
#print axioms MA.Town64.Town.tenantProtections
#print axioms MA.Town64.Town.rentFrequency
#print axioms MA.Town64.Town.tenantService
#print axioms MA.Town64.Town.unofferedSale
#print axioms MA.Town64.Town.earnestMoney
#print axioms MA.Town64.Town.municipalBuyer
#print axioms MA.Town64.Town.saleCertificate
#print axioms MA.Town64.Town.hdipRatio
#print axioms MA.Town64.Town.hdipCredit
#print axioms MA.Town64.Town.tourismCoalition
#print axioms MA.Town64.Town.tourismList
#print axioms MA.Town64.Town.tourismAmendment
#print axioms MA.Town64.Town.quarterDelay
#print axioms MA.Town64.Town.alternativeReview
#print axioms MA.Town64.Town.refinancingSchedule
#print axioms MA.Town64.Town.schoolHistory
#print axioms MA.Town64.Town.facilityLease
#print axioms MA.Town64.Town.separateReturns
#print axioms MA.Town64.Town.confidentialPlans
#print axioms MA.Town64.Town.advisoryMeetings
#print axioms MA.Town64.Town.schoolDebtLimit
#print axioms MA.Town64.Town.schoolOffset
#print axioms MA.Town64.Town.surveyRequest
#print axioms MA.Town64.Town.schoolGrowth
#print axioms MA.Town64.Town.maintenanceYears
#print axioms MA.Town64.Town.charterPower
#print axioms MA.Town64.Town.revisionSignatures
#print axioms MA.Town64.Town.dualNomination
#print axioms MA.Town64.Town.advisoryCapacity
#print axioms MA.Town64.Town.districtVacancy
#print axioms MA.Town64.Town.charterAccounts
#print axioms MA.Town64.Town.printedReports
#print axioms MA.Town64.Town.commissionBudget
#print axioms MA.Town64.Town.twoMajorities
#print axioms MA.Town64.Town.amendmentChoice
#print axioms MA.Town64.Town.fullBoardVote
#print axioms MA.Town64.Town.hearingReview
#print axioms MA.Town64.Town.counselTerms
#print axioms MA.Town64.Town.neighborStanding
#print axioms MA.Town64.Town.variancePower
#print axioms MA.Town64.Town.rehearingBoard
#print axioms MA.Town64.Town.refusalAppeal
#print axioms MA.Town64.Town.pairedDecisions
#print axioms MA.Town64.Town.outdoorService
#print axioms MA.Town64.Town.solarOverlay
#print axioms MA.Town64.Town.useException
#print axioms MA.Town64.Town.childcareTarget

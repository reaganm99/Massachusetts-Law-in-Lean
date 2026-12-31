import Std
namespace MA.Service65.Service
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11F1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11F3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section11I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section6K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVIII/Chapter55C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter82A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter86/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92A1~2/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111O/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111O/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111O/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10H%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10H.5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section18C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section18D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter122/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123A/Section9

-- Child support proceedings and accounts.

def supportBar (survives originallyFair stillFair best : Bool) :=
  survives=true ∧ originallyFair=true ∧ stillFair=true ∧ best=true

--@ 33226 33231 | 父母旧约独立存续、原先公平无胁迫并不足以拦截调整，今天仍公平与儿童最佳利益缺一仍过不了执行门 | 已有208、209或209C判决，现时应调整的反公共政策另以儿童需要固定，不推法院必须准调
theorem survivingSupport (survives first current best : Bool) :
    ((survives ∧ first) ∧ ¬supportBar survives first current best) ↔
    survives ∧ first ∧ (¬current ∨ ¬best) := by unfold supportBar; grind

--@ 33231 | 变更可追溯区间不早于起诉和通知两者较晚者，也不覆盖结案后 | 变更案存续期为起诉至终止前，已向法定对方有效通知，仅测例外时间窗
theorem supportNotice (filed notified endDay due : Nat) :
    (filed≤due ∧ due<endDay ∧ notified≤due) ↔
    max filed notified≤due ∧ due<endDay := by omega

--@ 33236 33237 33239 | 未领公共援助者可申请执行临时儿童医疗保障令，要求机关以个人名义起诉的门槛不改变代理律师的客户 | 有管辖权，新案无代位，只有儿童医疗或金钱给付令；以真代表客户为机关，假代表个人，不消灭保密义务
theorem serviceClient (medical money requests agencyClient : Bool) :
    let covered := medical ∨ money
    let personalSuit := covered ∧ requests
    let accurate := covered → agencyClient=true
    (personalSuit ∧ accurate ∧ ¬money ↔ medical ∧ requests ∧ agencyClient ∧ ¬money) := by grind

--@ 33240 33249 | 已有另一男性被推定为父时，本州机关依宣誓书直接命检测的条件不足，不等于拒绝承认有管辖权外地法院已下的检测令 | 确需认定父亲，宣誓书含可能受孕期事实，只测权限与承认，不判亲子事实
theorem testingRoutes (mother putative presumed externalOrder : Bool) :
    (((mother ∨ putative) ∧ externalOrder) ∧ ¬((mother ∨ putative) ∧ ¬presumed)) ↔
    externalOrder ∧ presumed ∧ (mother ∨ putative) := by grind

--@ 33240 | 未自愿承认通常可诉，违反检测令或抗辩机关管辖等则进入须诉分支 | 命令已合法送达，未承认，无其他在审案
theorem paternityProcedure (attends tests contests : Bool) :
    (¬attends ∨ ¬tests ∨ contests) ↔ ¬(attends ∧ tests ∧ ¬contests) := by grind

--@ 33241 33242 | 拟约寄往登记地址，双方均三十日内签回须提变更诉，任一逾期则本款只授权；漏验较晚一方的错误范围 | IV–D既有案，无异议，皆已签，起算取寄发日；不决定法院准否
theorem stipulation (first second : Nat) :
    (min first second≤30 ∧ ¬(first≤30 ∧ second≤30)) ↔
    (first≤30 ∧ second≥31) ∨ (second≤30 ∧ first≥31) := by omega

--@ 33241 | 三年审查日一方家长请求即够，若仅机关请求还要有指定权利转让 | 案件正受服务，未缩短周期，三种审查手段择适当者，不推必有差额或门槛
theorem reviewRequest (parent1 parent2 assigned agency : Bool) :
    ((parent1 ∨ parent2 ∨ (assigned ∧ agency)) ∧ ¬(parent1 ∨ parent2)) ↔
    assigned ∧ agency ∧ ¬parent1 ∧ ¬parent2 := by grind

--@ 33236 33242 33243 | 收齐扣缴通知及来源后二工作日内转达，收到可识别定期款后另二工作日分付，两段合计仅在同日收款假设下四日足够 | 州机关正常办公日序，非欠款及时申诉例外；收入方收通知与机关当日发出同日
theorem businessIntervals (outbound gap distribute : Nat)
    (h : outbound≤2 ∧ distribute≤2) :
    (outbound+gap+distribute>4) ↔ gap>4-outbound-distribute := by omega

--@ 33248 33236 | 跨区收入扣缴可通知收入所在地机关或直接通知控制报酬的付款人，两者皆要机关认证，独立承包不当然排除 | 非外籍特例，用工人与付款人不同，付款人唯一控制工资；非原令修改后续通知
theorem payingEmployer (agency payer user evidence : Bool) :
    ((agency ∨ payer ∨ user) ∧ evidence ∧ ¬((agency ∨ payer) ∧ evidence)) ↔
    user ∧ evidence ∧ ¬agency ∧ ¬payer := by grind

--@ 33244 33245 | 风险封存超过两年需持续风险证据，因风险本来不得披露时可请法院审查，书面提出理由不必亲自出席 | 既有合格风险证据，首个续期届满，其他披露条件具备，法院仍须评估危害并通知父母
theorem dataHearing (renewed written timely appears : Bool) :
    (renewed ∧ written ∧ timely ∧ ¬(written ∧ timely ∧ appears)) ↔
    renewed ∧ ¬appears ∧ timely ∧ written := by grind

--@ 33250 33227 33229 | 信托资金虽汇集，向权利人请款只过总额门不够，精确误放区落在支付专户与总余额之间 | 三账户分别支付、服务、罚金，净额非负，已扣应转州份额，联邦激励不得挪用
theorem pooledSupport (pay services penalties ask : Nat) :
    (ask≤pay+services+penalties ∧ ¬(ask≤pay)) ↔
    ask-pay>0 ∧ ask-pay≤services+penalties := by omega

--@ 33228 33227 | 两个独立可结案情形，十元以内多付与应付均须发票，开票180日内未兑现入罚金户，误用同时满足会漏掉恰一类 | 仅两种备选身份，无余额以零表示，正整美元，均已出票且满180日未兑现
theorem uncashedSupport (over due : Nat) :
    (((0<over ∧ over≤10) ∨ (0<due ∧ due≤10)) ∧
      ¬((0<over ∧ over≤10) ∧ (0<due ∧ due≤10))) ↔
    ((1≤over ∧ over≤10) ∧ (due=0 ∨ 11≤due)) ∨
    ((1≤due ∧ due≤10) ∧ (over=0 ∨ 11≤over)) := by omega

--@ 33232 33233 | 一般资料请求无故十四日不答每次一百，传票无故违抗按次累进；相同次数下第二次起累计额不同 | 两组独立违规，忽略额外合理律师费，非故意虚假答复
theorem subpoenaSchedule (count : Nat) :
    (100*count < 100*min 1 count + 200*min 1 (count-1) + 300*(count-2)) ↔
    count≥2 := by omega

--@ 33238 | 定罪仅涉威胁公务人员或亲属身体时，罚金与监禁较低上界同用，不能挑选一般监禁上界 | 两项并处，按整美元和整月，仅核上界，非任何威胁都入本条
theorem threatOnly (fine months : Nat) :
    (fine≤3000 ∧ months≤36 ∧ ¬(fine≤3000 ∧ months≤12)) ↔
    fine≤3000 ∧ 13≤months ∧ months≤36 := by omega

--@ 33234 33233 | 传票处罚行政裁定通知和许可机关动作通知分别起算45日，同日申请可能只及后者 | 两项程序均有，许可听证及救济资格另齐，未把30日申请部门听证当司法期限
theorem licenseReview (sanction license action : Nat)
    (h : sanction≤license ∧ license≤action) :
    (action-sanction>45 ∧ action-license≤45) ↔
    sanction+45<action ∧ action≤license+45 := by omega

--@ 33246 33235 | 行政请求30日、机关审理30日和穷尽后司法复审45日串接最迟第105日，法院开庭另须提前14日通知机关 | 通知日第0日，材料齐，决定即完成且同日送达，法院也于申请日通知，日差无延展
theorem reviewSequence (request decision appeal hearing : Nat)
    (h : request≤decision ∧ decision≤appeal) :
    (request≤30 ∧ decision≤request+30 ∧ appeal≤decision+45 ∧
     appeal≥105 ∧ appeal+14≤hearing) ↔
    request=30 ∧ decision=60 ∧ appeal=105 ∧ hearing≥119 := by omega

--@ 33247 | 退休累计扣款遭执行后未被解除，六十日内缴交上限为欠付额，余额不足时不能推已全清 | 已依法收到扣押令，指定退休委员会和适用扣款，未列优先抗辩
theorem pensionLevy (arrears available day : Nat) :
    (day≤60 ∧ arrears-min arrears available>0) ↔
    day≤60 ∧ available<arrears := by omega


-- Youth services. Historical facilities are inputs, not assertions of operation.

--@ 33251 33265 33271 33283 | 为兰开斯特学校的指定建筑赠款须先批图，不能把另项Rogers赠与书款收益混作该款 | 依旧校条款的条件演示，州土地，合规持有、假设捐赠和学校均存，非现运营断言
theorem giftSeparation (building books spent : Nat) (plans : Bool) :
    (plans ∧ spent≤building+books ∧ ¬(plans ∧ spent≤building)) ↔
    plans ∧ spent-building>0 ∧ spent-building≤books := by grind

--@ 33275 33281 33282 | 主管任命校长，履职前应已提供合准担保，单在校常住不替代先后门 | 担保人及金额合规，另须财政官存档，履职起始日与完成担保日相异
theorem superintendentBond (appointed resident : Bool) (start bond : Nat)
    (h : start≠bond) :
    (appointed ∧ resident ∧ ¬(bond<start)) ↔
    appointed ∧ resident ∧ start<bond := by grind

--@ 33252 33265 33258 | 部门使用并检查的外部设施不一定归它管理，逃离该类设施致损不因一年内书告当然入特定赔付 | 非列名校所，确在逃离时致损，其他权利认定、部门书请、经费与审批就绪，法定周年另给
theorem placementClaim (uses supervised : Bool) (filed yearEnd : Nat) :
    (uses ∧ filed≤yearEnd ∧ ¬(supervised ∧ filed≤yearEnd)) ↔
    uses ∧ ¬supervised ∧ filed≤yearEnd := by grind

--@ 33252 33255 | 有经费可自设训练设施不等于可付私方；即使私方同意，公立愿意且有能力时代付权限仍受阻 | 州内训练确有需要，无特殊授权，公立独立履职合法，非紧急外州
theorem privateTraining (funds consent willing capable : Bool) :
    (funds ∧ consent ∧ ¬(funds ∧ consent ∧ ¬(willing ∧ capable))) ↔
    funds ∧ consent ∧ willing ∧ capable := by grind

--@ 33252 33260 | 旧惩教所判刑未满十八转少年服务，和特定杀人裁处满十八转矫正，年龄门互不兼容 | 两条不同事实分支，固定相应机构及裁处，人事同意分开，不推任一路必转
theorem transferAges (age : Nat) (correction youth : Bool) :
    ((age<18 ∧ youth) ∨ (age≥18 ∧ correction)) ↔
    (if age≤17 then youth=true else correction=true) := by split <;> grind

--@ 33272 33280 33259 | 联邦法院交付者可在确有需要时治疗，并不因有治疗需要就可据第14条申请转交其他机关 | 治疗属矫正目的，四种法定判断由部门核定；即使可申请仍须法院新裁
theorem treatmentOrTransfer (federal needed mental disability dangerous potential : Bool) :
    (federal ∧ needed ∧ ¬(mental ∨ disability ∨ dangerous ∨ potential)) ↔
    federal ∧ needed ∧ ¬mental ∧ ¬disability ∧ ¬dangerous ∧ ¬potential := by grind

--@ 33276 33268 | 活动复康目的与年度报告公开成效研究不同，只有收容人数和设施资料尚缺出院后研究 | 其他报告项目齐，公开仅及结果，非个别法院记录
theorem treatmentReview (goal numbers facilities followUp : Bool) :
    (goal ∧ numbers ∧ facilities ∧ ¬(numbers ∧ facilities ∧ followUp)) ↔
    numbers ∧ facilities ∧ goal ∧ ¬followUp := by grind

-- Interstate compact. Keep immunity, defense and indemnification distinct.

def occupationalNexus (actual reasonable : Bool) := actual=true ∨ reasonable=true
def defenseTrigger (actual reasonable misconduct : Bool) :=
  occupationalNexus actual reasonable ∧ ¬(misconduct≠true)
def indemnityTrigger (actual reasonable misconduct : Bool) :=
  occupationalNexus actual reasonable ∧ misconduct≠true

--@ 33301 | 同一雇员在职务内或有合理相信时，按第7(c)双否定最低义务与(d)无故意等过错门，恰一个触发 | 固定民事责任案及和解，行为过错归因一致；不把例外写成禁止辩护，也不把责任豁免等同赔偿
theorem juvenileDefense (actual reasonable misconduct : Bool) :
    ((defenseTrigger actual reasonable misconduct ∨ indemnityTrigger actual reasonable misconduct) ∧
      ¬(defenseTrigger actual reasonable misconduct ∧ indemnityTrigger actual reasonable misconduct)) ↔
    actual ∨ reasonable := by
  unfold defenseTrigger indemnityTrigger occupationalNexus
  grind

--@ 33301 | 两种读法合并测试，若改用无故意等过错作为强制辩护条件，它和文本读法仅在无职务联系时一致 | 仅委员会雇员；固定有民事请求；第二读取州际委员会网站发布的协约文本，不主张麻州已修法
theorem correctedDefense (actual reasonable misconduct : Bool) :
    (defenseTrigger actual reasonable misconduct ↔
      (occupationalNexus actual reasonable ∧ ¬misconduct)) ↔
    ¬actual ∧ ¬reasonable := by
  unfold defenseTrigger occupationalNexus
  grind

--@ 33301 | 假定过错及行为范围归因相同，雇员免责门与字面强制辩护门不能同时满足 | 非州委员及其职员，限同一已判定事实不覆盖单纯指控不同情形
theorem immunityScope (actual reasonable intentional wanton : Bool) :
    ¬((occupationalNexus actual reasonable ∧ ¬(intentional ∨ wanton)) ∧
      defenseTrigger actual reasonable (intentional || wanton)) := by
  simp [defenseTrigger] <;> grind

--@ 33295 33288 33287 | 入约第35个辖区的立法生效和2004年7月1日取较晚者；此后新成员从自身立法生效起负设州委员会职责 | 仅符合定义的后来辖区，不宣称已有委员会的实际日期，按日序计
theorem compactAccession (july enact35 joinDay today : Nat)
    (h : max july enact35≤joinDay) :
    ((july≤today ∧ enact35≤today ∧ joinDay≤today) ↔ joinDay≤today) := by omega

--@ 33287 33295 | 州委员会五类代表若恰五席且不兼任，前三权各一和受害人团体一人后只余一名管理员或指定人 | 州另定资历，管理员含副职或指定代表，非州际委员当然替代
theorem councilSeats (government victims administrator : Nat)
    (h : government+victims+administrator=5) :
    (government≥3 ∧ victims≥1 ∧ administrator≥1) ↔
    government=3 ∧ victims=1 ∧ administrator=1 := by omega

--@ 33285 33298 33296 | 成员州请求解决州际争端须尝试；要求解释委员会行为的咨询意见另须州多数方有裁量 | 成员州为争议方，两种请求都已提出，且有管辖；不把咨询意见当约束仲裁
theorem conflictAdvice (request : Bool) (states yes : Nat) :
    (request ∧ ¬(request ∧ 2*yes>states)) ↔ request ∧ yes≤states/2 := by
  cases request <;> simp <;> omega

--@ 33299 33300 33291 | 成员总35人，仅25人在场投票，首十二月规程可过而年度主席和对违约州联邦诉讼未过的赞成票区间 | 三项独立票，投票人数和赞成数恰同，法定人数另足，未代理，无弃权
theorem compactVoting (yes elapsed : Nat) :
    (elapsed≤12 ∧ 2*yes>25 ∧ ¬(2*yes>35)) ↔
    elapsed≤12 ∧ 13≤yes ∧ yes≤17 := by omega

--@ 33290 33292 33286 | 违约经穷尽补救、限期未纠并过州多数而终止一州，若原仅两州则解散，生效日前已负年费仍入义务 | 非实际成员数；生效当日计入，解散清理非直接免债
theorem finalMembers (members votes accrued termination : Nat) (exhausted uncured : Bool)
    (h : votes≤members) :
    (members-1=1 ∧ exhausted ∧ uncured ∧ 2*votes>members ∧ accrued≤termination) ↔
    members=2 ∧ votes=2 ∧ exhausted ∧ uncured ∧ accrued≤termination := by grind

--@ 33293 33294 33296 | 越权的具体条款义务留州且其余条款可分，存续条款仅就抵触部分优先于普通州法，不覆盖州宪和其他契约 | 明确分开越权条款与独立有效条款，非真实优先权裁判
theorem compactSeverance (exceeds remainingClash constitution otherCompact : Bool) :
    (exceeds ∧ remainingClash ∧ ¬(remainingClash ∧ ¬constitution ∧ ¬otherCompact)) ↔
    exceeds ∧ remainingClash ∧ (constitution ∨ otherCompact) := by grind

--@ 33298 33302 33303 | 紧急规则通过即生效，补程序最长90日；第61至90日仍可能在补程序期内而已过通常司法审查60日窗 | 通过、公布、生效同日且确有紧急认定，州法院须司法认知，尽早义务另审，不推免受一切审查
theorem emergencyCompact (day : Nat) (emergency live : Bool) :
    (emergency ∧ live ∧ day≤90 ∧ ¬(day≤60)) ↔
    emergency ∧ live ∧ 61≤day ∧ day≤90 := by grind

--@ 33284 33295 33303 | 离家跨州未成年人若由任一成员州或规则界定，监督范围在非成员州另以可能重大影响为门 | 限离家脱离居住州，比较监督与监测而非自动送返；安全返还为目的
theorem compactOversight (byState byRule member significant left : Bool) :
    ((byState ∨ byRule) ∧ left ∧ ¬(member ∨ (¬member ∧ significant))) ↔
    left ∧ (byRule ∨ byState) ∧ ¬member ∧ ¬significant := by grind


--@ 33301 | 换用州际委员会对照文本的provided that，同一职务内案件中辩护与赔偿的联合触发从互斥改为同步，各自边际真假仍都可能 | 州际委员会一般雇员，固定职务内且已和解，责任事实与指控同一；两种过错状态都作为可行输入，无意断定哪一版优先
theorem commissionProjection :
    (∀ v : Bool, ∃ fault : Bool, defenseTrigger true false fault ↔ v=true) ∧
    (∀ v : Bool, ∃ fault : Bool, indemnityTrigger true false fault ↔ v=true) ∧
    (¬∃ fault : Bool, defenseTrigger true false fault ∧ indemnityTrigger true false fault) ∧
    (∃ fault : Bool, (¬fault) ∧ indemnityTrigger true false fault) := by
  simp [defenseTrigger,indemnityTrigger,occupationalNexus]
  <;> decide

-- Tewksbury Hospital.

--@ 33462 33475 33476 | 设住院服务的院长及受托人双批准不替代管理规则所需卫生部门批准，受托人不得兼医院雇员 | 已有拨款、c.111其他准入满足；院长经法定程序任命，实际在院受雇，规则另由受托人制定
theorem serviceAndRules (superintendent trustees health employedTrustee : Bool) :
    ((superintendent ∧ trustees ∧ ¬employedTrustee) ∧ ¬(trustees ∧ health)) ↔
    ¬health ∧ superintendent ∧ trustees ∧ ¬employedTrustee := by grind

--@ 33464 33465 33463 | 证明文件合格者请求移至愿意照料的友人住处，须本人和州双方利益而非其一；受托人原籍送返权另列 | 非返原地，依规则已接收，卫生部门已给意见，仅临时援助部门裁量
theorem returnToFriends (certificate willing personal common : Bool) :
    (certificate ∧ willing ∧ (personal ∨ common) ∧ ¬(personal ∧ common)) ↔
    certificate ∧ willing ∧ personal≠common := by grind

--@ 33466 33467 | 州应供养的危险疾病感染者若非居民，仍可入卫生部门移送路径而不能只依居民自愿接收路径 | 确认为适宜，院长受托人批准、设施合适，其他转引限制另足，不断言实际应送此院
theorem infectiousTransfer (resident maintained liable infected : Bool) :
    ((maintained ∨ liable) ∧ infected ∧ ¬(resident ∧ infected)) ↔
    ¬resident ∧ infected ∧ (maintained ∨ liable) := by grind

--@ 33467 33469 | 无公共援助资格的贫困病人法定扶养亲属按定额负担，不能只按亲属身份追收州支出 | 法定对镇责任同样成立，州已支出且存在未清定额，本式仅筛追收对象
theorem familySupport (liable aid : Bool) (assessed paid : Nat) :
    (liable ∧ ¬aid ∧ assessed-paid>0) ↔
    liable ∧ assessed>paid ∧ ¬aid := by grind

--@ 33468 | 经受托人同意作成合法工作合同触发出院，只有拒绝接受时才另外触发丧失扶养请求 | 限第15条文字，法定工资条件和双方批准已具，未决其他反歧视和后法影响
theorem laborDischarge (contract refused : Bool) :
    (contract ∧ ¬(contract ∧ refused)) ↔ contract ∧ ¬refused := by grind

--@ 33473 33469 | 银行司库收到合格调查书后无理拒答或故意虚报即罚五十，无需先认定亲属负担 | 调查州供养者存款，卫生部门人员签署，同一次备选违规，不叠加处罚
theorem depositReply (request unreasonable falsehood kin : Bool) :
    (request ∧ (unreasonable ∨ falsehood) ∧ ¬(kin ∧ request ∧ (unreasonable ∨ falsehood))) ↔
    request ∧ ¬kin ∧ (falsehood ∨ unreasonable) := by grind

--@ 33474 | 病院外持有供自己或他人饮用的致醉品也可入条，合法医嘱例外同时阻断两支 | 限本院病人，持有与特定意图已给定，非一般酒类监管
theorem medicalDirections (self supply lawful outside : Bool) :
    ((self ∨ supply) ∧ ¬lawful ∧ outside ∧ ¬(¬outside ∧ (self ∨ supply))) ↔
    ¬lawful ∧ outside ∧ (supply ∨ self) := by grind

--@ 33477 33478 33479 | 受托人按捐赠条款管理的赠款与院长合账患者资金分开，超七年转州的测试基数不含另项医院赠款 | 仅一名已离院患者，无扶养抵扣，院长仅持患者专户而非另立信托，整月计
theorem patientBalances (months patient gift : Nat) :
    (months>84 ∧ patient+gift>patient) ↔
    months≥85 ∧ gift>0 := by omega

--@ 33480 33481 33479 | 同日开始无人认领，贵重物满一年后、存折逾二年、专户款逾七年的三门，前两者开而第三未开恰为25至84月 | 原患者，通知所有已知近亲，存折与专户、实物分属不同资产，未用实物变价日重算
theorem patientProperty (months : Nat) :
    (months>12 ∧ months>24 ∧ ¬(months>84)) ↔ 25≤months ∧ months≤84 := by omega

--@ 33480 33479 | 有价物至少询三家，但不要求三家均报价，两报价择高所得转专户；低于五十元才有审计官简易申领路径 | 三家信誉合格，恰两家正额应价且不同价，后续专户法定期另满，申领额固定等于售价
theorem patientAuction (solicited one two : Nat) :
    (solicited≥3 ∧ max one two<50) ↔
    solicited≥3 ∧ one≤49 ∧ two≤49 := by omega

--@ 33479 33481 | 存折偿付不得超过扶养欠款，足额补后另一专户转财政六年仍可主张，假设单利年率百分之三 | 各自满足专门期限，专户100美元无余欠，整七年后领，无复利假设，未推财政必须转普通收入
theorem lateClaim (balance support amount : Nat) :
    (min balance support=support ∧ amount=100+7*3) ↔
    support≤balance ∧ amount=121 := by omega

-- Civil commitment safeguards.

--@ 33528 33526 | 曾涉列举定罪者即使本次因他罪羁押也有书告门，因假释撤回而回监不逾六个月切换为尽快通知 | 只看该类且无其他短期交付例外，单位整月，不设尽快固定天数
theorem releaseReferral (prior parole : Bool) (months : Nat) :
    (prior ∧ ¬(parole ∧ months≤6)) ↔
    prior ∧ (¬parole ∨ months≥7) := by grind

--@ 33526 33529 33530 | 两名合格鉴定人最晚于60日检查届满前15日交报告，检方申请审判14日内，最迟第59日 | 可能原因已裁，二人各已获指定、执照及经验合格，报告同时入档，普通无延期
theorem trialApplication (duration report petition : Nat) (h : report≤petition) :
    (duration≤60 ∧ report+15≤duration ∧ petition≤report+14 ∧ petition≥59) ↔
    duration=60 ∧ report=45 ∧ petition=59 := by omega

--@ 33530 33531 | 一方书面求陪审在通常审判进入强制门，在无受审能力者先审有无行为的程序则排除 | 后者已被指控并有可能原因，固定仅§15前置事实听证，不外推终局程序
theorem factHearing (person prosecutor threshold : Bool) :
    ((person ∨ prosecutor) ∧ ¬((person ∨ prosecutor) ∧ ¬threshold)) ↔
    threshold ∧ (person ∨ prosecutor) := by grind

--@ 33532 33533 33536 | 矫正机构治疗中心维持项目并将少年与成年人隔开，年度匿名报告不因隔离而可省 | 设少年和成人均在，2000年后每年11月1日期限，两院书记员各收，未兼计1999计划
theorem treatmentAnonymity (segregated named house senate : Bool) :
    (segregated ∧ ¬(house ∧ senate ∧ ¬named)) ↔
    segregated ∧ (named ∨ ¬house ∨ ¬senate) := by grind

--@ 33536 33539 | 同满十二月的检查释放申请与社区项目申请，刑期仍在时前者可提而后者不具资格 | 同一治疗中心被交付者本人，距两次既往申请同长，非矫正部门不限时申请，不决定准予
theorem annualPetitions (months : Nat) (imposed served : Bool) :
    (months≥12 ∧ ¬(months≥12 ∧ (¬imposed ∨ served))) ↔
    months≥12 ∧ imposed ∧ ¬served := by grind


-- Urban redevelopment.
def stageTax20 (gross : Nat) := max (gross+20000) 40000

--@ 33305 | 分期建设未完末期，两个项目的税额下限不可总算；合并与独算相同当且仅当毛收入同侧或有人在界 | 各期当年估值与法定前三次净值均值各十万，当年税率2%，无其他调整，收入整美元，输出二十分之一美元
theorem stageAggregation (a b : Nat) :
    stageTax20 a+stageTax20 b=max (a+b+40000) 80000 ↔
    (a≤20000 ∧ b≤20000) ∨ (a≥20000 ∧ b≥20000) := by
  unfold stageTax20
  omega

--@ 33305 | 各期毛收入一万和三万，分算4500而先合后算4000，相差五百 | 两期归属已定，当年末尚未完成最后一期，估值、税率同前；非真实申报
theorem separateStages :
    stageTax20 10000+stageTax20 30000=4500*20 ∧
    max (10000+30000+40000) 80000=4000*20 := by decide

--@ 33305 33310 | 项目扣除八类支出后的余额先补普通税与已交且已分配消费税之差，只有超差才余可批准其他用途的款 | 非分期；普通税高于消费税，后者已足额分给本地，定额同口径
theorem taxShortfall (net tax excise : Nat) (h : excise≤tax) :
    net-min net (tax-excise)>0 ↔ net+excise>tax := by omega

--@ 33304 33324 33326 | D及E市经理转送方案后45日内联席听证，跨界隔街业主亦须提前14日寄通知，最迟第31日 | 排除波士顿和斯普林菲尔德，首次登报、连续张贴另合规，获补救的通知瑕疵另查
theorem cityManagerNotice (send hearing : Nat) :
    (hearing≤45 ∧ send+14≤hearing ∧ send≥31) ↔ send=31 ∧ hearing=45 := by omega

--@ 33324 33327 | 联席听证后规划局45日、议会90日共用起点，议会末日否决报告起诉60日与逾期不作为30日窗相差三十日 | 两备选情形，受害人，起点听证日，报告末日转送，诉状送达等另核
theorem cityInaction (planning action : Nat) :
    (planning≤45 ∧ action≤90+60 ∧ ¬(action≤90+30)) ↔
    planning≤45 ∧ 121≤action ∧ action≤150 := by omega

--@ 33308 33323 33324 33306 | 根本变更重走地方审批，若拟征收还须迁置计划；非根本变更的直接获准不代替独立征收许可 | 普通市镇，限c.79征收，无其他排除，前项公益与用途认定、证书齐否分别输入
theorem fundamentalTaking (fundamental taking renewed plan authority : Bool) :
    ((fundamental → renewed) ∧ (taking → plan ∧ authority) ∧ taking ∧ ¬renewed) ↔
    ¬fundamental ∧ ¬renewed ∧ taking ∧ plan ∧ authority := by grind

--@ 33309 33325 33324 | 地方批准后公司决定实施即须立项目合同，不等于必须签道路合同，后者尚需公共需要认定 | §6普通地方程序，拟修相邻公共道路；非取代强制基础设施条件
theorem streetContract (authorized proceed necessity : Bool) :
    (authorized ∧ proceed ∧ ¬(authorized ∧ necessity)) ↔
    authorized ∧ proceed ∧ ¬necessity := by grind

--@ 33322 33330 | 建设按核准申请受检查，符合较宽普通分区限度仍可能不合已纳入核准方案的较严标准 | 主管依法制定且适用，未允许变通，数值为同单位高度上限
theorem planInspection (height approved zoning : Nat) :
    (height≤zoning ∧ ¬(height≤approved)) ↔
    height-approved>0 ∧ zoning≥height := by omega

--@ 33321 33328 33307 | 三人普通单项目公司，九成一般借款门与联邦担保特别授权在联邦准许更高额度时才有差异 | 普通住房机关准满九成，联邦担保覆盖整笔，成本100单位，其他资本和出资已落实
theorem mortgageLimit (people projects debt federal : Nat) :
    (people≥3 ∧ projects=1 ∧ debt≤federal ∧ ¬(100*debt≤90*100)) ↔
    people≥3 ∧ projects=1 ∧ 91≤debt ∧ debt≤federal := by omega

--@ 33315 33321 | 本州储蓄银行可多个项目但累计投资不超存款3%，第三个项目不能只看该项目额度 | 固定已有两个，非普通单项目公司，非有担保贷款通道，银行主管规则另齐
theorem savingsCeiling (old fresh deposits : Nat)
    (h : 100*old≤3*deposits) :
    (100*fresh≤3*deposits ∧ ¬(100*(old+fresh)≤3*deposits)) ↔
    fresh≤3*deposits/100 ∧ 100*fresh>3*deposits-100*old := by omega

--@ 33314 33317 | 获准保险机构与本州合资格合伙的年8%收益门均许无息补过去不足，首年未足时两年净收益上界16% | 各自固定投资100单位，非资本出售，第二年只补第一年缺额，监管账户另核
theorem incomeCarry (first second : Nat) (h : first≤8) :
    (second≤8+(8-first) ∧ second>8) ↔
    first+second≤16 ∧ first<8 ∧ second≥9 := by omega

--@ 33331 33328 33311 | 未脱离特别限制的无面值股，以获批对价而非面值零计单年累计上界 | 发行获准，首年无旧欠，非慈善例外及非返本，整单位向下取整
theorem noParDividend (consideration dividend : Nat) (released : Bool) :
    (¬released ∧ 100*dividend≤8*consideration ∧ dividend>0) ↔
    ¬released ∧ 1≤dividend ∧ dividend≤(2*consideration)/25 := by grind

--@ 33312 33316 33305 33311 | 保留本章限制的继受或收购公司不从交割重启十五年及延期，履行完毕并获证明时重计会延后 | 原公司组织为0年，原期延长合计不逾四十年，收购证件齐、不走经准退出分支
theorem originalInception (year acquired extension : Nat) (certified : Bool)
    (h : year≥acquired ∧ extension≤25) :
    ((year≥15+extension ∧ certified) ∧ ¬(year-acquired≥15+extension ∧ certified)) ↔
    certified ∧ 15+extension≤year ∧ year<acquired+15+extension := by grind

--@ 33318 33306 | 建成分层出售的住宅业主组织即使承接项目利益也不得据此征收，不能复制开发公司征收能力 | 限第18D条授权，原开发公司具§6批准及征收许可，无另法独立权力，非例外城市
theorem ownersAssociation (project authorization association : Bool) :
    ((project ∧ authorization) ∧ ¬(project ∧ authorization ∧ ¬association)) ↔
    project ∧ authorization ∧ association := by grind

--@ 33318 | 住宅仅出租和分层产权两类时，逐套一比一配建使产权半数门冗余，改按卧室相等则不保证 | 只测数量，不得转现有租赁；六套产权各一卧、三套出租各两卧为反例，非准入断言
theorem condominiumRatio (sale rental : Nat) (h : sale=rental) :
    2*sale≤sale+rental ∧ (6*1=3*2 ∧ ¬(2*6≤6+3)) := by omega

--@ 33318 | 24套产权配24套租赁，六套低收入要求最多三套计老年项目，不能只看总数 | 逐套口径，无替抵或减免，其他条件齐，恰报六套
theorem seniorCount (senior other : Nat) :
    (4*(senior+other)=24 ∧ 2*senior≤senior+other) ↔ senior+other=6 ∧ other≥3 := by omega

--@ 33318 | 地区需要合理、设施条件均具，住房占比恰20%仍须地块占比严格超过1.5%方达减免比例门 | 住房及法定分区土地占比按基点，非自动豁免，合理认定两支均要求
theorem condominiumWaiver (land housing : Nat) (facilities reasonable : Bool) (h : housing=2000) :
    (reasonable ∧ (housing>2000 ∨ land>150) ∧ facilities) ↔
    facilities ∧ reasonable ∧ land≥151 := by grind

--@ 33318 33331 | 租赁股息缺额可从保证金本金补足的上限取缺额和初始利润10%之小者，未竣工不得先取 | 公司计股本100首年，普通8%且无欠，法定低收入单元需建成，未届40年，净收益另计且余额足
theorem guaranteePrincipal (profit dividend : Nat) (completed : Bool)
    (h : dividend≤8) :
    (if completed then min (8-dividend) (profit/10) else 0)=8-dividend ↔
    dividend=8 ∨ (completed ∧ 10*(8-dividend)≤profit) := by cases completed <;> simp <;> omega


-- Industrial redevelopment.

--@ 33418 33421 | 收益债可偿项目成本，完工后利息只有头两年入列，不能拿债券四十年到期上限作入账期 | 发行和实际、预计完工均同日，年末单笔成本，不涉提前赎回
theorem projectInterest (interestYear term : Nat) (h : interestYear≤term) :
    (term≤40 ∧ ¬(interestYear≤2)) ↔
    3≤interestYear ∧ term≤40 ∧ term≥3 := by omega

--@ 33419 33431 | 同一公司已发四百万，拟再发超百万一般信用债，享市镇应请信用支持也不能替代MOBD与主任双批准 | 金额单位万，市镇已同意，非收益债，单测余额上限
theorem generalCredit (newDebt : Nat) (mobd director pledged : Bool) (h : newDebt>100) :
    (pledged ∧ ¬(400+newDebt≤500 ∨ (mobd ∧ director))) ↔
    pledged ∧ (¬mobd ∨ ¬director) := by grind

--@ 33430 33419 | 年末向MOBD与主任报告不能代替发债特批，每财年独立会计师审计仍另计 | 超额无特别批准，报告三方齐全，十二月内，财年已结束
theorem yearEndAudit (reports audits : Nat) (approval : Bool) :
    (reports=3 ∧ audits≥1 ∧ ¬(reports=3 ∧ approval)) ↔
    reports=3 ∧ audits>0 ∧ ¬approval := by grind

--@ 33432 | 镇会九票六赞成，计划下项目七年内启动才过失效门，四十年居民就业尽力优先仍从批准起算 | 批准月为零，适用计划明确，按月满计；非保证录用或无条件歧视许可
theorem localHiring (yes start hiring : Nat) (h : start≤hiring) :
    (3*yes≥2*9 ∧ start≤84 ∧ hiring<start+480 ∧ ¬(hiring<480)) ↔
    yes≥6 ∧ start≤84 ∧ hiring≥480 ∧ hiring-start<480 := by omega

--@ 33433 33422 | 运营保留额扣后，出售项目土地收入仍算入偿债基金，质押获款无须再交付才受拘束 | 相关收益债及质押合法有效且明及基金，保留额不超租金，未涉优先顺位
theorem sinkingRevenue (rent reserve sale owed : Nat) (h : reserve≤rent) :
    (rent-reserve<owed ∧ rent-reserve+sale≥owed) ↔
    rent<owed+reserve ∧ rent+sale≥owed+reserve := by omega

--@ 33423 33424 33434 | 合资格受托人持收益债，信托协议未限权可强制履行，拒付判决时可求令状，不可直接扣押公司款 | 非自行强执，债权与判决均确立，裁量救济非保证
theorem bondRemedies (authorized limited unpaid : Bool) :
    (authorized ∧ ¬limited ∧ ¬(unpaid → limited)) ↔
    unpaid ∧ authorized ∧ ¬limited := by grind

--@ 33425 33426 | 无效单条不殃及其余有效条文，后者与别法抵触时仍须排除州或市建筑及市分区法典 | 已判不合宪的是不同条文，止于本章优先门，不定其他法间效力
theorem severedCodes (clash stateCode cityCode zoning : Bool) :
    (clash ∧ ¬(clash ∧ ¬stateCode ∧ ¬cityCode ∧ ¬zoning)) ↔
    clash ∧ (stateCode ∨ cityCode ∨ zoning) := by grind

--@ 33435 | 代税额由地方单定时按前三年减免后均值上限，协商或自愿给付且接受时不受此限 | 税率2%，三年净值各十万，限本条非一般合同效力
theorem negotiatedPayment (amount : Nat) (agreed offered accepted : Bool) :
    (amount>2000 ∧ (50*amount≤100000 ∨ agreed ∨ (offered ∧ accepted))) ↔
    2001≤amount ∧ (agreed ∨ (offered ∧ accepted)) := by grind

-- Housing fund allocations.

--@ 33436 33437 33439 | 可负担住房基金HUD中位110%家庭门含等号，受托管理机构咨询的十五人委员会中两个地方席须一市一镇，不能都来自城镇同类 | 家庭收入同一口径、项目既有按揭均正常，委员会其他十三人合格，政策建议非逐案批准
theorem affordableGovernance (income medianIncome city town : Nat)
    (h : city+town+13=15 ∧ 10*income=11*medianIncome) :
    (10*income≤11*medianIncome ∧ city≥1 ∧ town≥1) ↔
    city=1 ∧ town=1 := by omega

--@ 33441 33442 | 创新基金四十人，三成以下十人已计入八成以下群体，按文本精确占比读只须再十人处在两界间 | 含两个等号，HUD同一地区，单人单计，合格公共受领机构及替代住房；并测下限读法见下
theorem nestedShares (low middle high : Nat) (h : low+middle+high=40) :
    (4*low=40 ∧ 2*(low+middle)=40) ↔
    low=10 ∧ middle=10 ∧ high=20 := by omega

--@ 33442 | 比例按最低额读，误将两组互斥会排除低收入人数已足、八成内总数亦足、但中间层不足二十的组合 | 四十名仅两档界限，另行的无家及残障项目优先并不改数字示例
theorem mutuallyExclusive (low middle : Nat) (h : low+middle≤40) :
    (4*low≥40 ∧ 2*(low+middle)≥40 ∧ ¬(4*low≥40 ∧ 2*middle≥40)) ↔
    low≥10 ∧ low+middle≥20 ∧ middle<20 := by omega

--@ 33444 33450 | 两基金限制届满各起120日购买权；指定估价专业人员30日、双估价60日、行权签发寄出及登记各门不能串加 | E章和F条均受援为不同住宅，届满同日，F的本条适用作为输入，资格与保住可负担目的均足，无提前放弃
theorem housingOptions (nominate appraise sent recorded : Nat)
    (h : nominate≤appraise ∧ appraise≤sent ∧ sent≤recorded) :
    (nominate≤30 ∧ appraise≤60 ∧ sent≤120 ∧ recorded≤120) ↔
    nominate≤30 ∧ appraise≤60 ∧ recorded≤120 := by omega

--@ 33444 33450 | 估价不同取平均再减期满债务；买价加回债务严格落在两估价之间 | 估价和偶数、债务不超均值，固定恰两位公正估价人
theorem housingPrice (low high due mean : Nat) (h : low<high ∧ low+high=2*mean ∧ due≤mean) :
    low<(mean-due)+due ∧ (mean-due)+due<high := by omega

--@ 33437 33447 33448 33453 33454 | 同一发起人一笔欠州或政治分区按揭即过不了D可负担、F稳定、G资本保护三基金共同前提，非营利优先不抵消 | 同时向两个部门基金与D基金申报，均属条款所限项目，各专门用途另足；政治分区亦属D所称分区
theorem arrearsAndPreference (stateLate townLate preferred : Bool) :
    (preferred ∧ ¬(¬stateLate ∧ ¬townLate)) ↔
    (stateLate ∧ preferred) ∨ (townLate ∧ preferred) := by grind

--@ 33454 | 因项目租补期满原已合格的楼房为保留而收购，续约本身不能使其失格；购房优先不只给非营利机构 | 无其他失格，比较续约前后资格，不推出获批
theorem preservationPurchase (eligible renewed nonprofit authority : Bool) :
    (eligible ∧ renewed ∧ (nonprofit ∨ authority) ∧ ¬nonprofit) ↔
    eligible ∧ renewed ∧ authority ∧ ¬nonprofit := by grind

--@ 33445 33451 33456 33461 | E、F、G三项均有制定实施规则义务，H仅授权；若只漏一套规则，未漏强制门只可能漏H | 比较各章规章条文，履行包括修订现有规则，不要求四份不同文件；未计时机或另行指南
theorem housingRulemaking (innovation stability capital supportive : Bool) :
    ((innovation ∧ stability ∧ capital) ∧ ¬(innovation ∧ stability ∧ capital ∧ supportive)) ↔
    innovation ∧ stability ∧ capital ∧ ¬supportive := by grind

--@ 33440 33446 33452 33457 | D管理机构年度开支报告不能替代E、F、G主管部门分基金向两院预算和两个联合委员会报告，漏一基金仍不齐 | 按传送信息计四类收件人各三项，可合并文件，D已独立填齐，非必须十二份纸本
theorem programReports (a b c : Nat) (h : a≤4 ∧ b≤4 ∧ c≤4) :
    (1+a+b+c=13) ↔ a=4 ∧ b=4 ∧ c=4 := by omega

--@ 33458 | 反复无家者不必连续一年；支持性租赁还限纳入服务，单靠年限不够 | 测定义中长期无家一支，反复事实另给，不排除其他服务对象
theorem supportiveRent (repeated service : Bool) (months : Nat) :
    ((months≥12 ∨ repeated) ∧ service ∧ ¬(months≥12 ∧ service)) ↔
    repeated ∧ service ∧ months≤11 := by grind


-- Social insurance for instrumentalities.

--@ 32944 32946 32947 | 扩面政策以联邦可纳入为限，具资格独立机构雇员中已当然涵盖的服务不由本章协议再覆盖 | 仅本章授权，州退休委员会经州长同意，服务已列协议，独立机构主管也算雇员，联邦条件外给
theorem federalAgreement (governor already barred : Bool) :
    (governor ∧ ¬barred ∧ ¬(governor ∧ ¬already ∧ ¬barred)) ↔
    governor ∧ already ∧ ¬barred := by grind

--@ 32946 32945 32953 | 非现金报酬计现金价值后剔除联邦非工资部分；某个人适用无效不消灭其他人既有第32章权益 | 分别是两人，后一人属第1至28条会员。只测后者未受无效裁判影响的金额，不把工资当养老金
theorem coveredRemuneration (cash noncash excluded : Nat) (member : Bool) (h : excluded≤noncash) :
    (member ∧ cash+noncash-excluded>cash) ↔
    member ∧ excluded<noncash := by grind

--@ 32949 32950 32947 | 1952年度管理费有拨款方可依该项开支，缴费专户虽汇集仍限协议缴款和不能另调的多缴退款 | 历史用途界限，三种付款互不重合，对筹备协议不推限于该年度
theorem contributionUses (treasury overpaid adjustable : Bool) (expenses voted : Nat) :
    (expenses≤voted ∧ ¬(treasury ∨ (overpaid ∧ ¬adjustable))) ↔
    expenses≤voted ∧ ¬treasury ∧ (¬overpaid ∨ adjustable) := by grind

--@ 32951 32952 | 行政规则需与本章相容，常会期初报告上一日历年可建议修法却不能用建议绕过现有限制 | 固定规则已认定必要，报告有修法建议，非实际立法
theorem ruleAndStudy (session report : Nat) (consistent suggested : Bool) :
    (report+1=session ∧ suggested ∧ ¬(consistent ∨ ¬suggested)) ↔
    session=report+1 ∧ ¬consistent ∧ suggested := by grind

-- Identical section number in two collection paths. Use YYYYMMDD chronological keys.
def proposedDown (date : Nat) (eligible : Bool) := date≥20260101 ∧ eligible=true
def scheduledDown (date age : Nat) (eligible aba : Bool) :=
  proposedDown date eligible ∧ (aba=true → age<21)

--@ 32965 32966 | 原定生效日比替换第二段更晚，先前无年龄明限的文字在双日期门下没有单独适用日 | 同一条的两条文本记录，2024 c388 §§2、7与2025 c14 §43相接；后者并非编纂注所标§4，未按两个实体规则累计
theorem emptyOldWindow (date : Nat) :
    ¬(date≥20260101 ∧ date<20250805) := by omega

--@ 32965 32966 | 若直接使用原定宽版代替修订文字，差异恰在2026年起适格且年满21的应用行为分析项目 | 限法定主体、确诊及四类治疗，均已满足医疗必要性和其他条件；只谈本条给付义务计入，不推出禁止报销
theorem ageAmendment (date age : Nat) (eligible aba : Bool) :
    (proposedDown date eligible ∧ ¬scheduledDown date age eligible aba) ↔
    date≥20260101 ∧ eligible ∧ aba ∧ age≥21 := by
  unfold scheduledDown proposedDown
  grind

--@ 32966 | 21岁生日当天，给四种治疗全加年龄门会额外漏掉医疗必要的语言、作业及物理治疗 | 2026年起、同一适格受益人，以非ABA表示其余三种之一，服务日按整岁，不推其他计划
theorem misplacedAgeGate (date : Nat) (aba : Bool) (h : date≥20260101) :
    (scheduledDown date 21 true aba ∧ ¬(21<21)) ↔ ¬aba := by
  unfold scheduledDown proposedDown
  grind

--@ 33079 33081 33082 | 合格照护员书面退出转介不影响消费者或合格代理自行选择，该人若已由MassHealth给薪仍在州给委员会的清单 | 限本计划，其他资质和雇用条件齐，非公开披露；服务者自选与政府清单分开
theorem caregiverChoice (consumer proxy paid declined : Bool) :
    ((consumer ∨ proxy) ∧ paid ∧ ¬(paid ∧ ¬declined)) ↔
    (consumer ∨ proxy) ∧ declined ∧ paid := by grind

--@ 33079 33081 33083 | 长期居家服务的收费培训例外不能与已付名单的必须列入同时成立；即使全员已列，也须半年更新 | 由消费者选定，只分MassHealth主计划、合约项目、纯私人三类；仅前者可有主计划已付款，固定全员在册
theorem paidTraining (main contractProgram paid : Bool) (ageMonths : Nat) :
    let outsider := ¬(main ∨ contractProgram)
    let mustList := main ∧ paid
    (¬ (outsider ∧ mustList) ∧
      ((mustList ∧ ¬(ageMonths≤6)) ↔ main ∧ paid ∧ ageMonths≥7)) := by grind

--@ 33082 | 全州唯一谈判单位有101人时申请选举和干预登票都至少十一人；两方各自不足不能合并 | 同一全州分母，无重叠的两组签名，其他资格满足，仅比例
theorem caregiverElection (first second : Nat) :
    (10*(first+second)≥101 ∧ 10*first<101 ∧ 10*second<101) ↔
    first+second≥11 ∧ first≤10 ∧ second≤10 := by omega

--@ 33081 33084 | 两次相隔二年绩效评估间若恰有四个名册更新间隔，则每段至多六个月只能全为六个月 | 两端均有更新，依法报告提交即公开，名册更新和绩效评估非同一任务
theorem directoryIntervals (a b c d : Nat)
    (h : a+b+c+d=24) :
    (a≤6 ∧ b≤6 ∧ c≤6 ∧ d≤6) ↔ a=6 ∧ b=6 ∧ c=6 ∧ d=6 := by omega

--@ 33087 33102 | 在州经营、雇员数同口径时，符合第9C条人数上界又触发第78条申报为六至五十人；年报不能用于取消另合格者资格 | 非政府公司，雇佣居民，人数据主管规则，受保机会非残障人员；不假定旧补贴项目开放
theorem employerThreshold (count : Nat) (operates : Bool) :
    (operates ∧ count≤50 ∧ count≥6) ↔
    operates ∧ count≥6 ∧ count-6≤44 := by grind

--@ 33102 | 第9C条已婚自雇定义只需一人有收入但两人均须未满65，把年龄也改为一人即可的错误范围 | 两人均州内居住，家庭收入和其他规章标准均合，不宣称实际给付或现行资格
theorem familyAge (p q : Nat) (incomeP incomeQ : Bool) :
    ((incomeP ∨ incomeQ) ∧ min p q<65 ∧ ¬(p<65 ∧ q<65)) ↔
    (incomeP ∨ incomeQ) ∧ min p q≤64 ∧ max p q≥65 := by grind

-- Health information exchange.

--@ 33108 33110 | 病人起初加入后又退出，凭初始选择放行全部或部分电子病历传输会多放 | 限本章交换渠道，未再加入；其他授权另查
theorem exchangeExit (initial exited : Bool) (parts : Nat) :
    (parts>0 ∧ initial ∧ ¬(initial ∧ ¬exited)) ↔
    initial ∧ exited ∧ parts>0 := by grind

--@ 33109 33113 | 未授权访问或披露任一即有受影响人通知与处罚风险；十工作日内通知不能倒消违规，也可能晚于尽早可行日 | 州交换平台可识别信息，已知风险，通知方式与主管报告另足，未定罚额
theorem exchangeNotice (access disclosure : Bool) (possible sent : Nat) :
    ((access ∨ disclosure) ∧ sent≤10 ∧ sent>possible) ↔
    max sent possible≤10 ∧ sent-possible>0 ∧ (disclosure ∨ access) := by grind

--@ 33120 33113 | 无宽带等正当理由可获豁免的提供者不合规罚，与未经授权访问罚不是同一门 | 两项行为均成立，仅有第8条豁免，罚金作为已核给定输入；只前者入预防基金
theorem independentSanctions (provider dataFine : Nat) (waived : Bool) :
    ((if waived then 0 else provider)+dataFine>0 ∧ waived) ↔
    dataFine>0 ∧ waived := by cases waived <;> simp

--@ 33106 33107 33117 | 执行办公室管理专户无需再拨款不免由信息技术委员会批准每项支出，两笔预算内支出仅批一项仍不足 | 预算及合理用途已足，共用年度计划；卫生政策委员会不作同名替代
theorem exchangeFund (first second policy : Bool) :
    (policy ∧ (first ∨ second) ∧ ¬(first ∧ second)) ↔
    first≠second ∧ policy := by grind

--@ 33115 33116 33111 | 采购属办公室职责，委员会向地区支付方和提供者咨询不能替代为其他联邦参与向Medicaid征询 | 采购已完成，年度计划更新，非裁量技术监督
theorem exchangeConsultation (buy payer provider medicaid : Bool) :
    (buy ∧ payer ∧ provider ∧ ¬(payer ∧ provider ∧ medicaid)) ↔
    ¬medicaid ∧ buy ∧ payer ∧ provider := by grind

--@ 33114 33112 | 二十一席委员会由州长任十四席，向六类收件人分别于一月三十日内交年度报告，委员会与书记员均不可缺 | 固定其他七席齐，四个委员会且两书记员互异，每人按最后收到日
theorem councilDelivery (appointed committees clerks last : Nat)
    (h : appointed+7=21 ∧ committees≤4 ∧ clerks≤2) :
    (committees+clerks=6 ∧ last≤30) ↔
    appointed=14 ∧ committees=4 ∧ clerks=2 ∧ last≤30 := by omega


-- Repealed body-disposition rules and the distinct anatomical gift act.
--@ 32735 32737 32739 32740 | 旧章下公费殡葬三日内获交付且主任可在交付前验尸的交集须排除退伍者、亲友已领或死因可另定，且院方提交保证 | 仅2025-11-25前，非州退伍军人之家，有法定书面申请、无猝亡旅客或末病遗愿，其他前置满足；d为死亡后日数
theorem historicalAutopsy (oldLaw veteran bond claimed alternate : Bool) (d : Nat) :
    let permission := oldLaw ∧ d≤3 ∧ ¬veteran
    let receipt := permission ∧ bond
    let examination := oldLaw ∧ ¬claimed ∧ ¬alternate
    (receipt ∧ examination ↔ oldLaw ∧ bond ∧ d<4 ∧ ¬(veteran ∨ claimed ∨ alternate)) := by grind

--@ 32761 32762 32765 32747 | 未独立的未成年捐赠人可凭申请证照资格亲自作成赠与，但其死后可联系的父母仍可撤回；机构须寻亲 | 以本人签字卡、父母合理可联系且机构无已独立认知，成年人及已独立者另计
theorem minorDecision (adult independent qualifies : Bool) :
    let donor := adult ∨ independent ∨ qualifies
    let parentCanUndo := ¬adult ∧ ¬independent
    let mustSearch := donor ∧ ¬adult ∧ ¬independent
    (donor ∧ parentCanUndo ∧ mustSearch ↔ qualifies ∧ ¬adult ∧ ¬independent) := by grind

--@ 32760 32762 32763 32764 | 同一临终交流满足作成与拒绝的两名成年人条件，仍可能不满足以此方式撤回的条件，恰为原赠与载于遗嘱 | 三种独立场景，适用不分作成日期，成年人本人，至少一名无利害关系，交流本身不构成另张签字记录或遗嘱
theorem terminalWords (interested disinterested : Nat) (will : Bool) :
    let communication := interested+disinterested≥2 ∧ disinterested≥1
    (communication ∧ ¬(communication ∧ ¬will) ↔
      will ∧ disinterested≥1 ∧ (interested≥1 ∨ disinterested≥2)) := by grind

--@ 32763 32764 32765 32757 | 成年捐赠人同一器官用途的有效决定毋须他人同意；有意销毁赠与卡后不再依原卡执行，但这本身不阻却他人再赠 | 不允许他人改动、无其他修改或父母特例，有独立的有效拒绝时只分析原卡已撤回的情形
theorem revocationIsNotRefusal (destroyed intentToRevoke refusal : Bool) :
    let revoked := destroyed ∧ intentToRevoke
    let mustHonor := ¬revoked
    let blocked := mustHonor ∨ refusal
    ((¬mustHonor ∧ ¬blocked) ↔ destroyed ∧ intentToRevoke ∧ ¬refusal) := by grind

def childMandate (prior knownObjection : Bool) (agree total : Nat) :=
  ¬prior ∧ agree≥1 ∧ (¬knownObjection ∨ total<2*agree)

--@ 32766 32743 | 成年子女同级反对已知时，作出赠与与作为新到的上位组修改赠与都需过半，而上位组平票即可撤回 | 两案均仅成年子女组可决，均合理可联系，全员二选一，至少二人；后案在原低位赠与后才出现且摘取和准备前已有效通知
theorem higherClassTie (yes total : Nat) (many : 2≤total) :
    (yes≥1 ∧ 2*yes≥total ∧ ¬childMandate false true yes total ∧ ¬(2*yes>total)) ↔
    total=2*yes := by simp [childMandate] <;> omega

--@ 32766 32761 32751 | 配偶顺位因既存代理人丧失与因知假不得信赖其陈述分属两道门 | 固定确为死亡时代理人，关系陈述可能含虚假细节，唯一更高顺位，配偶在场且无拒绝，代理权唯一例外为书面禁止
theorem spousePriority (available prohibition knownFalse : Bool) :
    (¬(available ∧ ¬prohibition) ∧ ¬(¬knownFalse)) ↔
    knownFalse ∧ (prohibition ∨ ¬available) := by grind

--@ 32743 32744 32764 | 受赠者知属口授记录且知道形式事实时，即时记录缺签名不能替代电子录音；同文未撤拒绝可独立禁止接受 | 适格遗属口授，受赠方知道赠与文书，拒绝按同文视为知悉；无其他形式
theorem oralAcceptance (electronic contemporaneous signed sameRefusal : Bool) :
    let formal := electronic ∨ contemporaneous ∧ signed
    (¬(¬formal ∨ sameRefusal) ∧ ¬signed ↔ electronic ∧ ¬sameRefusal ∧ ¬signed) := by grind

--@ 32744 32746 32757 | 仅载一般捐赠意思的成年供体未生前交付卡，死后适当眼库和有异议权人仍可查验复制；仅治疗用途不适合时才进入研究备选 | 以眼部为例，合法未撤，无指定、另示目的或优先级；适合指移植或治疗，持卡者面对二类申请，研究非强制
theorem defaultGift (eyeBank objector transplant therapy : Bool) :
    let access := objector ∨ eyeBank
    let primary := transplant ∨ therapy
    ((access ∧ ¬primary ∧ ¬objector) ↔ eyeBank ∧ ¬objector ∧ ¬transplant ∧ ¬therapy) := by grind

--@ 32745 32747 32748 32754 | 急救人员查到并送交文件使医院免于重复搜身，不解除医院协调协议及转介后获取组织的登记检索；登记库全天候可用 | 合理相信濒死且到院立即可得资料的唯一来源为送交文件，已转介；仅核一周连续可用整小时数，不假定披露授权
theorem linkedReferral (delivered agreement searched : Bool) (hours : Nat) (bound : hours≤168) :
    let hospitalSearch := ¬delivered
    (¬hospitalSearch ∧ agreement ∧ searched ∧ 7*24≤hours ↔
     delivered ∧ agreement ∧ searched ∧ hours=168) := by grind

--@ 32747 32754 | 受转介时查捐赠状态的合理使用不扩张到无明确同意的其他用途；撤回维持适用性措施的禁止仅在知反意时解除 | 仅检索与非核实用途两类；限检查期必要措施，非临床建议
theorem restrictedRegistry (status consent hospitalKnows orgKnows : Bool) :
    (¬(status ∨ consent) ∧ ¬(¬(hospitalKnows ∨ orgKnows))) ↔
    ¬consent ∧ ¬status ∧ (hospitalKnows ∨ orgKnows) := by grind

--@ 32749 32750 | 仅合理运输费不构成死后移植买卖罪，故意图利伪造仍可单独成立；两个条款州监上限均为60个月 | 无其他价款、同一文件，监禁仅论抽象上限，不推数罪并罚
theorem consideration (trade transportOnly financial intentionalForgery : Bool) (mo : Nat) :
    (¬(trade ∧ ¬transportOnly) ∧ transportOnly ∧ financial ∧ intentionalForgery ∧ mo≤5*12) ↔
    transportOnly ∧ financial ∧ intentionalForgery ∧ mo<61 := by grind

--@ 32755 32756 | 检察官不反对送往摘取地并不等于已告知可给验尸报告 | 可疑死亡且检察官掌控调查，器官适用、已通知且摘取核准；后续披露还须移植或治疗必要
theorem examinerRelease (objected told necessary : Bool) :
    (¬objected ∧ ¬(told ∧ necessary)) ↔
    ¬objected ∧ (¬told ∨ (told ∧ ¬necessary)) := by grind

--@ 32759 | 联邦准许且本法要求两者齐备才进入电子签名法取代分支，但7001(a)仍排除 | 仅州法的取代声明，不由此授权7003(b)通知电子送达
theorem signatureBoundary (federal required withinException : Bool) :
    let overrideRule := federal ∧ required ∧ ¬withinException
    ((federal ∧ ¬overrideRule) ↔ federal ∧ (¬required ∨ withinException)) := by grind


-- Employment safeguards, agency review and the reporting architecture.
--@ 32070 | 向主管报告合理怀疑的违规与真诚信仰冲突的拒做分别受保护；仅具后一情形不当然触发本条反报复条款 | 确属(a)规定工作，只有向主管报告与信仰拒做；无机密公开或其他合理违法信念
theorem conscienceAndRetaliation (faith reports reasonable : Bool) :
    let protectedReport := reports ∧ reasonable
    ((faith ∧ ¬protectedReport) ↔ faith ∧ (¬reports ∨ ¬reasonable)) := by grind

--@ 32070 | 向总检察长投诉并被拒不足以放弃同事实的其他州法救济；实际依法提起私人诉讼才触发，及时请求撤案另挡无根据案的律师费 | 投诉不逾两年、拒诉后不逾一年为输入，固定法院认定无根据，非联邦请求，诉费另计
theorem distinctWaivers (onTime declined suit promptDismissal : Bool) :
    let privateCase := onTime ∧ declined ∧ suit
    let defenseFees := privateCase ∧ ¬promptDismissal
    (privateCase ∧ ¬defenseFees ↔ onTime ∧ declined ∧ suit ∧ promptDismissal) := by grind

--@ 32064 | 规章听证不得按紧急豁免，预告提前90日与委员会问题及档案请求分别10日不可跨项借时 | 同日报告两种请求，机关已听证，未采纳建议另有解释期
theorem committeeAnswers (notice questions records : Nat) :
    (90≤notice ∧ questions≤10 ∧ records≤10) ↔
    90≤notice ∧ max questions records≤10 := by omega

--@ 32087 32088 | 仅具急救证书和教育经历虽达社区急救员定义，调派仍须适当训练并展现能力，方案还要有安全有效通信 | 单人且不走其他提供者路径，方案其余批准项固定
theorem dispatchReview (certified education trained competent communications : Bool) :
    let community := certified ∧ education
    (community ∧ ¬(community ∧ trained ∧ competent ∧ communications) ↔
      certified ∧ education ∧ (¬trained ∨ ¬competent ∨ ¬communications)) := by grind

--@ 32090 | 18名受任成员内三席付费方须含一指定组织代表，另有无票主席；满员计19，与另加代表的算法不同 | 其余15席各有人，无兼任，指定代表一名
theorem payerSeats (otherPayors total : Nat) :
    ((1+otherPayors=3) ∧ 15+(1+otherPayors)=18 ∧ total=15+(1+otherPayors)+1) ↔
    otherPayors=2 ∧ total=19 := by omega

--@ 19016 19011 | 中心主任与其下Lehman中心主任在各自只差一票时，前者仍获法定多数，后者欠全票 | 初任前者5年，三人投票，后者四人投票已咨询，无空缺、弃权，资历合格
theorem differentDirectors (first second : Nat)
    (a : first+1=3) (b : second+1=4) :
    3<2*first ∧ ¬(second=4) := by omega

--@ 19025 | 若把职位分类、法定核薪和相应条文对主任一般适用压成同两个开关，则第一句和第三句不能同时满足 | 仅检验同一主体同一含义的翻译，不断定参照规则与一般适用法律上同义
theorem conflatedClassification (class45 salary46C : Bool) :
    ¬(class45 ∧ salary46C ∧ ¬class45 ∧ ¬salary46C) := by grind

--@ 19025 | 职位参照两程序、主任一般不适用两条可以并存，若假设任一参照必然一般适用便失去该解 | 固定第一句两项均履行，桥接假设分别输入，预算上限不变；非司法解释
theorem limitedIncorporation (bridge45 bridge46C : Bool) :
    let fit := fun (applies45 applies46C : Bool) =>
      (bridge45 → applies45=true) ∧ (bridge46C → applies46C=true) ∧
      ¬applies45 ∧ ¬applies46C
    ((∃ a b : Bool, fit a b) ↔ ¬bridge45 ∧ ¬bridge46C) := by
  dsimp
  constructor
  · rintro ⟨_,_,_⟩
    grind
  · intro h
    exact ⟨false,false,by grind⟩

--@ 19024 19025 | 两名主管拟聘薪酬逐项均在拨款余额内，却可合计超额，且同额薪酬的精确上界为余额一半向下取整 | 执行主任认为必要的两名下属，无其他追加预算或扣项
theorem personnelAppropriation (balance wage : Nat) :
    (wage≤balance ∧ ¬(wage+wage≤balance)) ↔
    balance/2<wage ∧ wage≤balance := by omega

--@ 19027 19008 | 中心与外部主体订约的一般权限不能推出数据库运营可外包；机关间数据使用协议须不转运营且符合隐私规则 | 只测机关间服务协议，不判断具体资料许可，固定属履职所需
theorem repositoryContract (agency operational useData allowedPrivacy : Bool) :
    (agency ∧ useData ∧ ¬(agency ∧ useData ∧ ¬operational ∧ allowedPrivacy)) ↔
    (operational ∨ ¬allowedPrivacy) ∧ agency ∧ useData := by grind

def shield (nonState protectedCare federalLaw : Bool) :=
  nonState=true ∧ protectedCare=true ∧ federalLaw=false

--@ 19008 | 修法后域外或联邦就受保护医疗活动调查，去标识资料仍受禁令，联邦法强制才移除本项阻断，受领人仍不得据此调查个人患者 | 2025-11-05起，未设联邦法强令患者调查等先占争议；只测(b)(f)，不把通过理解为准给
theorem shieldAndUse (inquiry care compelled targetPatient : Bool) :
    ((inquiry ∧ care ∧ ¬shield inquiry care compelled) ∧ ¬(¬targetPatient)) ↔
    inquiry ∧ care ∧ compelled ∧ targetPatient := by unfold shield; grind

--@ 19008 | 排除其他特别阻断后，只有支付目的时提供者可接触可识别资料的列举范围扩大；研究披露授权和两种豁免可独立成立 | 新旧(b)与新(c)(d)，旧法范围按治疗或协调至少一项筛查，给付权限与研究裁量分开
theorem privacyRevision (treatment coordination payment operations authorized irb privacy : Bool) :
    let newly := (treatment ∨ payment ∨ operations) ∧ ¬(treatment ∨ coordination)
    let researchOnlyWaiver := (authorized ∨ irb ∨ privacy) ∧ ¬authorized
    (newly ∧ researchOnlyWaiver ↔ ¬treatment ∧ ¬coordination ∧
      (payment ∨ operations) ∧ ¬authorized ∧ (irb ∨ privacy)) := by grind

--@ 19011 | 请求安全信息可使传送成为义务，但协议及隐私保障和联邦一致性必须齐备；传给Lehman中心不使其成为公开记录 | 受本款拘束且持有资料，无另法明定，非公开分类固定
theorem safetyDisclosure (request agreement safeguards federal : Bool) :
    let transfer := agreement ∧ safeguards ∧ federal
    (request ∧ ¬(request ∧ transfer) ↔ request ∧
      (¬agreement ∨ ¬safeguards ∨ ¬federal)) := by grind

--@ 19026 19006 | 报价用途使§5的保密保证不可给，不因此解除§10A药品价格识别风险的披露限制 | 报送药品福利管理人资料，无其他特别公开依据，风险输入为可识别特定价格，无其他风险
theorem rateConfidentiality (rates priceRisk discretionary : Bool) :
    ((¬(¬rates ∧ discretionary) ∧ priceRisk) ↔
     priceRisk ∧ (rates ∨ ¬discretionary)) := by grind

--@ 19007 19006 | 药品福利管理人违反已规定报送期限，书面通知后按完整周计，首两周无罚，此后可罚逾五万须至少第五周且无正当原因 | 未交资料，按每周上限，仅§11行政裁量，不推自动处罚
theorem pbmPenalty (weeks : Nat) (justCause : Bool) :
    (¬justCause ∧ 50000 < (weeks-2)*25000) ↔
    weeks≥5 ∧ ¬justCause := by cases justCause <;> simp <;> omega

--@ 19020 | 即使为医院，工伤给付仍独立触发查账与资料条件；一般政府给付的医院排除不阻却明知不报的罚款区间 | 仅两种给付，固定明知不报且无独立规章义务，罚款整美元，停款另须法院裁判
theorem hospitalBooks (injured government hospital : Bool) (fine : Nat) :
    ((injured ∨ (government ∧ ¬hospital)) ∧ hospital ∧ fine≥100 ∧ fine≤500) ↔
    hospital ∧ injured ∧ 99<fine ∧ fine<501 := by grind

--@ 19012 21504 19030 | 同场年度听证既有60日公告又有30日报告，若同时公布提供者费用资料须留10日预览，最迟同日启动两路仍由公告控制 | 第0日起公告并供预览，第10日发报告，10月1日最迟听证日为cap；发布含§8适用的费用类资料
theorem hearingCalendar (cap : Nat) :
    (∃ h : Nat, 60≤h ∧ 10+30≤h ∧ h≤cap) ↔ 60≤cap := by
  constructor
  · rintro ⟨_,_,_,_⟩; omega
  · intro c; exact ⟨60,by omega⟩

--@ 19005 19012 | 支付方比较的10、15、20三层高价标记中，恰只中第一层并进入年度报告高价类的是高于10%而至多15% | 同期同组正均价，定比整数刻度，只测价格高端
theorem relativePrice (p avg : Nat) :
    (110*avg<100*p ∧ ¬(115*avg<100*p) ∧ ¬(120*avg<100*p)) ↔
    22*avg<20*p ∧ 20*p≤23*avg := by omega

def substantialStake (venture peInterest : Bool) (pct : Nat) :=
  ¬venture ∧ (peInterest=true ∨ 10<pct)

--@ 19004 19031 21481 21485 | 两章共同的大额投资者定义在精确10%时仍可能触发资料请求和重大变更通知，临界只靠私募财务权益分支 | 已登记，交易导致控制变动，排除其他重大变更，纯早期风投剔除；请求为权限，通知为义务
theorem ownershipAtTen (early financial change : Bool) (share : Nat) (edge : share≤10) :
    (substantialStake early financial share ∧ change) ↔
    ¬early ∧ financial ∧ change := by unfold substantialStake; grind

--@ 21485 | 已进入审查时，事前通知60日不能替代终报后30日与相关诉讼等待中的更晚者 | 完整通知第0日，固定已诉，judgment为终判已生效首日，其他禁止另计
theorem mergerStay (closing report judgment : Nat) :
    (60≤closing ∧ report+30≤closing ∧ judgment≤closing) ↔
    max 60 (max (report+30) judgment)≤closing := by omega

--@ 21483 19031 | 注册两年与每年报送不同，第二年届满前的年度申报不排除中心随时另索必要资料 | 已登记组织，按整月且假定第12月有年度要求；无减免或季度令，额外索取需书面且合理必要
theorem reportsInsideTerm (mo : Nat) (written needed : Bool) :
    (mo<2*12 ∧ mo=12 ∧ ¬(written ∧ needed)) ↔
    mo=12 ∧ (¬written ∨ ¬needed) := by grind

--@ 19028 21502 | 两机关分别分摊时非医院医生机构的5亿门槛相同，不约束实验室、影像或关联急诊网络分支 | 已满足§11登记要求与否显式给出，非州立机构，收入以整美元计，仅这四类
theorem doubleAssessment (registered practice otherKind : Bool) (revenue : Nat) :
    (registered ∧ ((practice ∧ 500000000≤revenue) ∨ otherKind) ∧ revenue<500000000) ↔
    registered ∧ otherKind ∧ revenue≤499999999 := by grind

--@ 19028 21502 | 两项分摊的两层比例各自满足时，非医院组织合计占两机关净基数至少0.9%且至多3.2% | 联邦允许全部比例，按(c)两层总额约束，未解决个体比例分摊若不兼容时的处理，零舍入
theorem nestedAssessments (base1 base2 pool1 pool2 part1 part2 : Nat)
    (a : 30*base1≤100*pool1 ∧ 100*pool1≤40*base1)
    (b : 30*base2≤100*pool2 ∧ 100*pool2≤40*base2)
    (c : 3*pool1≤100*part1 ∧ 100*part1≤8*pool1)
    (d : 3*pool2≤100*part2 ∧ 100*part2≤8*pool2) :
    9*(base1+base2)≤1000*(part1+part2) ∧ 1000*(part1+part2)≤32*(base1+base2) := by omega

--@ 19028 | 分摊池为10万时若非医院提供组织仅占纳入收入2%，按全池统一收入比例分摊与3%底线不能同满足 | 联邦全准，池规模已固定，收入占比仅为假设，不判实际机构或解释优先
theorem revenueTension (nonHospital : Nat) :
    ¬(100*nonHospital=2*100000 ∧ 100*nonHospital≥3*100000) := by omega

--@ 19014 21482 | 支出增长过高且威胁基准的保密名单不直接等同通知对象，医生缔约单位通过人数和净收入两道排除后方能进入 | 已被识别为越基准的单位候选，收入整美元按承运人来源，§10(a)(b)，不自动要求改进
theorem expenseList (excessive threat : Bool) (patients revenue : Nat) :
    (excessive ∧ threat ∧ ¬(patients≤15000 ∨ revenue<25000000)) ↔
    excessive ∧ threat ∧ patients≥15001 ∧ revenue≥25000000 := by grind

--@ 21506 19024 | 固定潜在州产增长率时，2018至2022默认基准比2023以后低50基点，恰在此区间比较结果改变 | 不含调整，基点非负且潜在增长至少50，观察指标与基准同口径，仅判高于
theorem benchmarkChange (potential observed : Nat) (valid : 50≤potential) :
    ((potential-50<observed) ∧ ¬(potential<observed)) ↔
    potential<observed+50 ∧ observed≤potential := by omega

--@ 19009 19015 | 执照统一申报须可供卫生部查用，不等于任一设施项目都要求中心到场；资本项目须审评后再看是否强制公听 | 仅同一提供者，固定已纳入系统，项目若须需方认定且须公开听证才测评论到场
theorem projectAccess (need hearing agencyAccess appeared : Bool) :
    (agencyAccess ∧ ((need ∧ hearing) → appeared=true) ∧ ¬appeared) ↔
    agencyAccess ∧ ¬appeared ∧ (¬need ∨ ¬hearing) := by grind

--@ 19022 19010 19017 | 偶数年1月1日护理报告与3月1日标准质量指标两限不能用同一年度网页更新日替代 | 固定非闰偶数年，1月1日为序日1，网页按历年一次举例，不排除持续更新
theorem publicReporting (r q web : Nat) :
    (r=1 ∧ q=31+28+1 ∧ web=q) → r<web ∧ q≤60 ∧ ¬(web≤1) := by omega

--@ 19019 19004 | 行为健康服务分类需分别含儿童和成人；用未满19替代本章未满18恰把18岁者误纳儿童 | 年龄按周岁、无特定语境另解，仅检儿童子类
theorem ageBandError (yrs : Nat) :
    (yrs<19 ∧ ¬(yrs<18)) ↔ yrs=18 := by omega

--@ 19013 21504 | 年度听证证人应宣誓并接受询问，总检察长在自提案件中的无同意披露不能仅以曾作证为由 | 仅非公开文件，按(iii)要求同时认定控费和经隐私等权衡的公益，非听证现场
theorem disclosureInCase (sworn examined cost publicInterest : Bool) :
    (sworn ∧ examined ∧ ¬(cost ∧ publicInterest)) ↔
    sworn ∧ examined ∧ (¬cost ∨ ¬publicInterest) := by grind


--@ 33301 | 固定公职范围，麻州文字所容强制辩护、强制赔偿对恰为一真一假，委员会文本恰为同值对 | 两个结果按强制触发编码，false仅表示不由该条所强制；两种过错取值，职务内和解，指控与事实相符
theorem commissionPairs (d i : Bool) :
    ((∃ fault : Bool, (defenseTrigger true false fault ↔ d=true) ∧
      (indemnityTrigger true false fault ↔ i=true)) ↔ d≠i) ∧
    ((∃ fault : Bool, (¬(fault=true) ↔ d=true) ∧
      (indemnityTrigger true false fault ↔ i=true)) ↔ d=i) := by
  cases d <;> cases i <;> simp [defenseTrigger,indemnityTrigger,occupationalNexus]

--@ 21486 21487 21483 | 两年登记本身不要求变为ACO；若另获两种两年认证，错开一整年起算则永无三项同时续期日 | 同一组织满足三种独立身份，登记和医疗之家起点同年，ACO滞后一年、持续按原期续，按年序号
theorem renewalOffset (r h a : Nat) :
    ¬(2*r=2*h ∧ 2*h=1+2*a) := by omega

--@ 21488 | ACO拒绝服务的消费者上诉有终局决定仍须检验支付方或服务方是否已妥善受理 | 固定消费者不服拒绝，区分本款听审与其他外部复核
theorem consumerRoute (finalAction payer provider : Bool) :
    (finalAction ∧ ¬(finalAction ∧ ¬payer ∧ ¬provider)) ↔
    finalAction ∧ (payer ∨ provider) := by grind

--@ 21494 21490 | 一般可制规权限下，保密信息标准授权表仍被专项要求制规，只有电子版不够 | 固定共同医疗使用者，州与联邦个资要求均适用，不以有表推出可披露
theorem formRequirement (ordinary ruleMade electronic paper : Bool) :
    ((ordinary → ruleMade=true) ∧ ruleMade ∧ electronic ∧ ¬(ruleMade ∧ electronic ∧ paper)) ↔
    ruleMade ∧ electronic ∧ ¬paper := by grind

--@ 21493 21496 | 儿童行为健康规划与自付额封顶影响含公平性评估分别三年和两年一次，同起算时重合周期恰六年 | 以共同基年为第0年，非断言实际首年，后者另有11月30日报送时限
theorem policyCycles (y : Nat) :
    (y%3=0 ∧ y%2=0) ↔ y%6=0 := by omega

--@ 21489 | 年报不能替代三年审计，审计员认为须提前时，尚未跨三年也可能应审 | 同一年度结束，三年期规则按审计员只能加密的读法
theorem reportVsAudit (annual required : Bool) (elapsed : Nat) :
    (annual ∧ (3≤elapsed ∨ required) ∧ elapsed<3) ↔
    annual ∧ required ∧ elapsed≤2 := by grind

--@ 21499 21505 | 进入§8A价格审查后，罕见病或首创药任一即要求咨询；对已按(e)取回资料，制造商告知提前30日、认定在收件后60日内 | 适用特定补充返利程序，已发进一步请求，未推从预告到认定有90日上限
theorem rareDrugReview (rare first : Bool) (notice response decision : Nat) :
    let consult := rare ∨ first
    (consult ∧ ¬rare ∧ 30≤notice ∧ decision≤60 ∧ 90<notice+response+decision) ↔
    first ∧ ¬rare ∧ 30≤notice ∧ decision≤60 ∧ 91≤notice+response+decision := by grind

--@ 21500 21503 | 成员组成与咨询是两步，含劳工和两类支付方的咨询委员会已获咨询，公平目标足以列入考虑，核准资助仍须成本和质量可度量 | 固定其余组成齐备、以公平为唯一目标、确有咨询且支持基准，未判必须资助
theorem measurableEquity (labor payers equity cost quality : Bool) :
    ((labor ∧ payers) ∧ equity ∧ ¬(equity ∧ cost ∧ quality)) ↔
    equity ∧ labor ∧ payers ∧ (¬cost ∨ ¬quality) := by grind

--@ 21501 21495 19018 | 只按地域配置覆盖农村和孤立地区的调查与规划，不足以满足减少种族、族裔、残障群体差异目标 | 仅测机构职责清单，假定地域及其他要求均满足，区分设目标与实际消除差异
theorem equityDimensions (rural isolated geographic racial ethnic disability : Bool) :
    let studyAndPlan := (rural ∧ isolated) ∧ geographic
    (studyAndPlan ∧ ¬(racial ∧ ethnic ∧ disability)) ↔
    rural ∧ isolated ∧ geographic ∧ (¬racial ∨ ¬ethnic ∨ ¬disability) := by grind

--@ 21498 | 经营计划含操作程序仍须有主任沟通程序；另设收付款账户须至少一个且不越联邦限制 | 限已选择同时运用两项权限，ERISA适用程度固定为完全阻断或无阻断
theorem operatingPlan (procedures communications limited : Bool) (accounts : Nat) :
    (procedures ∧ communications ∧ ¬limited ∧ 1≤accounts) ↔
    ¬(accounts=0 ∨ limited ∨ ¬procedures ∨ ¬communications) := by grind


-- Energy programs and distributional thresholds.
--@ 20718 20741 | 仅因失能指定代主任与代分处长，须分别由秘书与主任认定；上级认定不能直接代替另一个认定 | 无缺位缺勤，人选相应合格，核委任权限，不设必须指定
theorem actingAuthority (secretary commissioner : Bool) :
    let both := secretary ∧ commissioner
    ((secretary ∨ commissioner) ∧ ¬both ↔ secretary≠commissioner) := by grind

--@ 20745 20746 | 有第9A保障但非分类岗调任时仍应列报且可触发终职复位，不能只依该身份推出分类人员专属考试资格 | 有拨款、州长批准和适职能力，任职与终止两个时点，任期已核，原分类岗者其他考试条件满足
theorem tenureReturn (classified tenure employee : Bool) :
    let restore := employee ∧ (classified ∨ tenure)
    let exam := employee ∧ classified
    (employee ∧ restore ∧ ¬exam ↔ employee ∧ tenure ∧ ¬classified) := by grind

--@ 20747 20750 | 州机关开发与节能赠款同日申请，部门曾协助拟申请不取代各自二十日内副本备案 | 两份已交，按经过日数，协助非时限起点
theorem assistanceCopies (development conserved : Nat) :
    (development≤20 ∧ conserved≤20) ↔
    development+conserved≤40 ∧ max development conserved<21 := by omega

--@ 20719 20720 | 绿色社区五年节能设计目标可以另行豁免，但已走竞价途径的报价仍须含最低五年费率不变选项 | 固定其他资格满足，不走替代入会，豁免已按书面特殊事实和等效承诺作出时计，节能为目标非事后绩效
theorem greenBid (saved base term : Nat) (waiver : Bool) :
    ((100*saved≥20*base ∨ waiver) ∧ 5≤term ∧ 5*saved<base) ↔
    waiver ∧ term≥5 ∧ 5*saved<base := by grind

--@ 20721 | 租约总期限条件与剩余回收期条件须并过，整年下回收最多剩余年限一半 | 地方公共服务设施，30年指总约期，另门限固定
theorem usefulLease (lease elapsed payback : Nat) (active : elapsed≤lease) :
    (30≤lease ∧ 2*payback≤lease-elapsed) ↔
    max 30 (elapsed+2*payback)≤lease := by omega

--@ 20721 | 1984年元旦后法定地方拨款至少返还三成，10年内等额整元年款时每年最低款为拨款乘3%向上取整 | 固定满10年等额方案，无利息假设
theorem grantRecovery (grant installment : Nat) :
    (30*grant≤100*(10*installment)) ↔
    (3*grant+99)/100≤installment := by omega

--@ 20722 20733 | 商业公寓节能计划制规权限不跳过一般送议会程序，§8行动或紧急规章例外各自足够 | §11A规章不是§8行动，已具其他权限，无另法特别规定
theorem conservationRules (program emergency action8 : Bool) :
    ((program ∧ ¬action8) ∧ ¬(¬emergency ∧ ¬action8)) ↔
    program ∧ emergency ∧ ¬action8 := by grind

--@ 20749 20733 | 能源紧急声明超过九十日须另获延长授权，§8行动不适用普通送议会规则不能代替延长 | 仅原声明有期限、州长已提出法案的情形，延长法须实际覆盖考察日
theorem emergencyExpiration (elapsed : Nat) (filed enacted : Bool) :
    (filed ∧ ¬(elapsed<90 ∨ enacted)) ↔
    filed ∧ 90≤elapsed ∧ ¬enacted := by grind

--@ 20724 20732 | §11C和§11I两种能源管理采购均须至少一周前通知，后者不足三家响应时不要求排列三家 | 适格州机关，20年以内假定，报价与资格不同路径，无取消，选择合格响应人
theorem qualificationChoice (days bidders chosen : Nat) (few : bidders<3) :
    ((days≥7 ∨ (days≥7 ∧ chosen=min 3 bidders)) ∧
     ¬(days≥7 ∧ chosen=min 3 bidders)) ↔
    days≥7 ∧ chosen≠bidders := by omega

--@ 20735 20736 | 州机关同一合格自用光伏项目，§14直接路径可而§15目录路径不及的整美元区间正是十万至三十万 | 非资本管理维护局，符合§11F且合格供应方与目录均可得，设备和安装为全部有偿施工，免费附带服务不计
theorem solarRoutes (equipment installation : Nat) :
    let cost := equipment+installation
    ((cost≤300000 ∧ ¬(cost<100000)) ↔
     100000≤cost ∧ cost<300001) := by dsimp; omega

--@ 20735 | 资本资产管理维护局追加免征集窗口仅覆盖逾三十万至五十万，承包商资格仍需满足 | 整美元总成本，普通和特殊直接路径比较
theorem divisionIncrease (authorized : Bool) (price : Nat) :
    (authorized ∧ price≤500000 ∧ ¬(authorized ∧ price≤300000)) ↔
    authorized ∧ 300001≤price ∧ price≤500000 := by grind

--@ 20728 20738 | 合同自2009年起签订或延展进入替代能源比例，清洁峰值后加门槛为2019年起，两者差集十个年份 | 冻结2026法源，仅本州终端非市营零售商，单一最后触发年不晚于2026，§17注明2051废止
theorem cleanPeakVintage (year : Nat) :
    (2009≤year ∧ ¬(2018<year)) ↔ 2009≤year ∧ year<2019 := by omega

--@ 20729 20738 | 市营照明厂虽排除于清洁峰值比例，2030年半数非碳目标不能保证达到2040年四分之三 | 比较两个法定目标，不折返计算2026合格来源或2050净零，固定同一销售口径及份额
theorem municipalStandard (total clean : Nat) (municipal : Bool) :
    (municipal ∧ 50*total≤100*clean ∧ ¬(75*total≤100*clean)) ↔
    municipal ∧ total≤2*clean ∧ 4*clean<3*total := by grind

--@ 20744 20738 | 合格峰段每兆瓦时一证，按每年增加最低25基点计，40000兆瓦时基数每年恰再需100证 | 2019年后固定销量，基准另计，未选替代缴款或额外要求，期间在废止前
theorem peakCertificates (years certificates : Nat) :
    (25*years*40000≤10000*certificates) ↔ 100*years≤certificates := by omega

--@ 20739 20738 | 清洁峰值替代金首次不合规通知可使债务先于留置，整日模型前三十日有债未有该留置 | 适用期内该项付款已欠，未清偿、判决清偿、豁免或期满，无破产，未满十年
theorem earlyDebt (due notified : Bool) (days : Nat) :
    let debt := due ∧ notified
    (debt ∧ ¬(debt ∧ 30≤days) ↔ due ∧ notified ∧ days≤29) := by grind

--@ 20730 20731 | 电气两业分摊分别按收费和预算取3.75%上限，合并合格不能救单项超限 | 非市营、用于费率缴纳人节能项目监管，电基数八万、气基数四万，整美元
theorem separateUtilityLimits (electric gas : Nat) :
    (10000*(electric+gas)≤375*120000 ∧ ¬(10000*electric≤375*80000 ∧ 10000*gas≤375*40000)) ↔
    electric+gas≤4500 ∧ (3000<electric ∨ 1500<gas) := by omega

--@ 20734 20740 | 信用信托和电车激励信托各自不得年末赤字，合计未透支不能跨基金抵消单一缺口 | 各自合法支出，各余额含上年结转，无合法划拨
theorem sealedFunds (credit incentive cost rebate : Nat) (solvent : cost+rebate≤credit+incentive) :
    (¬(cost≤credit ∧ rebate≤incentive)) ↔
    (cost>credit ∧ rebate<incentive) ∨ (rebate>incentive ∧ cost<credit) := by omega

--@ 20737 20740 | 本州个人购买新零排放乘用车，九十日举证和55000美元销售价都取等；低收入叠加后法定区间5000至6500 | 法定文本测算，非租赁、非二手、无旧换新，登记、住所及低收入项目其他条件均满足，不预测实际给付
theorem lowIncomePurchase (day price award : Nat) :
    (day≤90 ∧ price≤55000 ∧ ∃ base : Nat, 3500≤base ∧ base≤5000 ∧ award=base+1500) ↔
    day<91 ∧ price<55001 ∧ 5000≤award ∧ award≤6500 := by
  constructor
  · rintro ⟨_,_,_,_,_,_⟩; omega
  · intro h
    exact ⟨by omega, by omega, award-1500, by omega⟩

--@ 20737 20740 | 旧车为可外接充电兼燃油混动时，即使有内燃机且连续两年本州家属名下登记也不满足换购非电车条件 | 本州个人交易且有旧车市值，只分纯燃油与本条定义插混；不把普通混动车一概排除
theorem tradeInHybrid (plugIn family : Bool) (months : Nat) :
    ((family ∧ months≥24) ∧ ¬(family ∧ months≥24 ∧ ¬plugIn)) ↔
    family ∧ months≥24 ∧ plugIn := by grind

--@ 20737 | 开放充电站可按会员差别定价但仍须有公众支付路径且不得强制入会或订阅 | 非住宅、非专用停车位，固定差别收费，不推价格合理性
theorem tieredAccess (mandatory membership generalPayment : Bool) :
    ¬(¬mandatory ∧ ¬membership ∧ generalPayment) ↔
    (mandatory ∨ membership) ∨ ¬generalPayment := by grind

--@ 20742 | 合并指定申报单元触及两万平方英尺时，小于5%承租单元受罚款转嫁保护，恰5%不在内 | 未另降大型门槛，两个建筑合为一个申报单元，整数面积，非其他转嫁规则
theorem smallTenant (a b unitArea : Nat) (sum : a+b=20000) :
    (20000≤a+b ∧ 100*unitArea<5*(a+b)) ↔ unitArea≤999 := by omega

--@ 20742 | 2023修法将业主补报交叉引用从(b)改(c)，当配电公司已包且租客豁免不成立时两读法恰分开 | 2024年7月起，旧字样(b)只列名册不报能耗，作为对照；独立直收租客、无(e)另案
theorem correctedBuilding (utility asked noReply proofSent : Bool) :
    let exc := asked ∧ noReply ∧ proofSent
    let oldLiteral := ¬exc
    let current := ¬utility ∧ ¬exc
    (oldLiteral ∧ ¬current ↔ utility ∧ (¬asked ∨ ¬noReply ∨ ¬proofSent)) := by grind

--@ 20742 | 租客直收能源例外须最迟4月30日索取、截至6月25日未答及举证三项；仅逾期回复不消灭该例外 | (c)不含该项，request为4月日号，reply为6月首次答复日，确有答复
theorem tenantReply (request reply : Nat) (evidence : Bool) :
    (request≤30 ∧ ¬(reply≤25) ∧ evidence) ↔
    reply≥26 ∧ evidence ∧ request<31 := by grind

--@ 20725 20726 20748 | 消费教育和市场监测发布任务不自动把§7商业原始信息变为公开记录，汇总发布与对等保密州间共享须区分 | 同源电价信息，用于消费者项目，已拨款并咨询；原件另州须同等保护，不就其他披露例外作结论
theorem sharedNotPublished (consumerProgram aggregate safeguards : Bool) :
    let publish := consumerProgram ∧ aggregate
    let share := aggregate ∨ safeguards
    (consumerProgram ∧ share ∧ ¬publish ↔ consumerProgram ∧ safeguards ∧ ¬aggregate) := by grind

--@ 20752 20756 | 节能且对使用群体有成本效益时有上调建议义务，但建议不会缩短后续修订规章的至少一年等待 | 确属可修订产品，已采纳，按周年前完整月数；不主张必须采纳
theorem applianceReview (conserve groupSavings : Bool) (mo : Nat) :
    (conserve ∧ groupSavings ∧ ¬(12≤mo)) ↔
    mo≤11 ∧ groupSavings ∧ conserve := by grind

--@ 20753 20756 20758 | 对应金卤灯具在150至500瓦两端均受探针启动镇流器禁止，标识段豁免不消除未认证与镇流器违规并存 | 新品属第3条且州标准可执行，无联邦先占假定；灯具系与镇流器配套设计
theorem fixtureLabel (watts : Nat) (definedFixture probe certified : Bool) :
    ((definedFixture ∧ 150≤watts ∧ watts≤500 ∧ probe) ∧ ¬certified) ↔
    definedFixture ∧ probe ∧ ¬certified ∧ 149<watts ∧ watts<501 := by grind

--@ 20757 20758 20759 | 制造商依测试自证不阻却投诉必查；若无机关另测不达标，仍可因另项持续违法五日使250元分支累计上限逾千 | 单件覆盖且非豁免新品，认证程序完整，每天仅一次另项违法，93A较高额另计
theorem independentTesting (certified complaint tested fails : Bool) (violationDays : Nat) :
    ((certified ∧ complaint) ∧ ¬(tested ∧ fails) ∧ 250*violationDays>1000) ↔
    certified ∧ complaint ∧ (¬tested ∨ ¬fails) ∧ violationDays≥5 := by grind


-- Public participation, adjudication and municipal finance, chapter 111H.
--@ 31988 31989 32032 | 有拨款的首次决策须提前四个月出稿，公开遴选并获表决的协调员与机关合办至少六会，首末会相距不可能逾六十日 | 初次合并草案，所有计数会议均须落在公布后30至90日间，整月按周年，无折算
theorem publicDrafts (months count first last : Nat) (appointed funded : Bool)
    (ready : funded ∧ appointed ∧ 4≤months ∧ 6≤count ∧ 30≤first ∧ last≤90) :
    last-first≤60 ∧ 4≤months ∧ 6≤count ∧ funded ∧ appointed := by grind

--@ 31990 31991 31992 31995 | 既有年度复核仍不替代本期或未来十年需求认定；计划、卫生和环保前提合格后全体三分之二与提前21日须同时过 | 管理计划和另两套规章已经采纳，其余公开步骤完备，以9名全体例，卫生规章与环保标准输入均含各自完整程序
theorem initiationVotes (reviewed need health environmental : Bool) (votes notice : Nat) :
    (reviewed ∧ need ∧ health ∧ environmental ∧ 3*votes≥2*9 ∧ notice≥21) ↔
    reviewed ∧ need ∧ health ∧ environmental ∧ votes≥6 ∧ notice>20 := by grind

--@ 31993 31994 31995 | 即使表决全票也不能填补任一法规前提，缺经营遴选三类标准之一或许可程序不合规则此门不全 | 固定其他采纳及兼容性要求均满足，只比较表决前所需规章，不判任何实际许可
theorem ruleCompleteness (financial technical management procedure : Bool) :
    let operatorRules := financial ∧ technical ∧ management
    let licenseRules := procedure=true
    (¬(operatorRules ∧ licenseRules) ↔
     ¬financial ∨ ¬technical ∨ ¬management ∨ ¬procedure) := by grind

--@ 31996 31997 31999 | 公开公平选址须在可行范围落实参与建议，初筛报告单一地点45日内开会义务不随另项建议不可行消失 | 仅一处且仅一次会议，可行建议另定，非全部正当程序
theorem publicInput (feasible followed : Bool) (days : Nat) :
    ((feasible → followed=true) ∧ days≤45 ∧ ¬followed) ↔
    ¬feasible ∧ ¬followed ∧ days<46 := by grind

--@ 32000 32002 | 候选报告草案后45日地方仍未行动须另指定临时委员会，报告获接受后30日联合会议不从临委成立重算 | 原委仍未成立，获接受与草案同一日轴，非同日起算假设，比较两个法定触发
theorem localCommittee (now accepted : Nat) (afterAcceptance : accepted≤now) :
    (45<now ∧ now-accepted≤30) ↔
    46≤now ∧ now≤accepted+30 := by omega

--@ 32001 32019 | 发起后六十日内征案、再一百二十日回复兼至少一万费，能满足两时钟的提交日恰不晚于一百八十日 | 合法咨询，认证标准是否全过独立输入，征案日期可选，第0日起，回复同日原则上可，费用整美元
theorem requestFeasibility (fee responseDay : Nat) (criteria : Bool) :
    (∃ issue : Nat, issue≤60 ∧ issue≤responseDay ∧ responseDay≤issue+120 ∧ 10000≤fee ∧ criteria=true) ↔
    responseDay≤180 ∧ 10000≤fee ∧ criteria=true := by
  constructor
  · rintro ⟨_,_,_,_,_,_⟩; grind
  · intro h; exact ⟨min 60 responseDay, by grind⟩

--@ 32003 32005 32000 | 及时异议改挂最终批准日，同时改变非入选地委员会经费终止与现场办公室期限；办公室新限仅在批准逾第30日才后移 | 有适格申请及批准，无申请原期限为选址后60日，原停资触发为30日满
theorem decisionReset (approval : Nat) :
    ((30<approval ∧ 60<approval+30) ↔ 30<approval) ∧
    (approval=30 ↔ approval+30=60) := by omega

--@ 32003 | 受影响人异议与启动期限相加最多九十日，但结论的三十日从审结起，不给选址后第一百二十日硬上限 | 仅适格程序，示例申请第30日、启动第90日、审结第110日，实际审理时长不由本款固定
theorem adjudicationLength (decision : Nat) :
    (30≤30 ∧ 90≤30+60 ∧ 110≤decision ∧ decision≤110+30 ∧ decision>120) ↔
    121≤decision ∧ decision≤140 := by omega

--@ 32000 32005 32006 | 两个所在地委员会合并表决，不要求分别过半；各七席时一地七加另一地一已过，若各增一邻地席且均反对则失去多数 | 仅比较无邻地和同一邻地各派一席，两位均为成员并计票，合并全体无空缺
theorem combinedVote (yesA yesB : Nat) :
    (2*(yesA+yesB)>2*(4+3) ∧ ¬(2*(yesA+yesB)>2*(4+3+1))) ↔
    yesA+yesB=8 := by omega

--@ 32004 32006 32007 | 地方首轮选定在第60至90日，若到签约期满仍无合同须重选，通常最迟第180日 | 选择与指定同日、担保无单独迟延，不含委员会失选改由理事会或复审中止，从所在地选定起算
theorem replacementWindow (choice replacement : Nat)
    (c : 60≤choice ∧ choice≤90) (r : replacement≤choice+60+30) :
    replacement≤180 ∧ (replacement=180 → choice=90) ∧ 120≤choice+60 := by omega

--@ 32007 | 六十日内签约不能代替担保；把失选触发两原因误作并且，恰漏掉单一失败 | 首选经营者已到适用履行判断时点，无补救
theorem bondDisjunction (signedDay : Nat) (bond : Bool) :
    ((signedDay>60 ∨ ¬bond) ∧ ¬(signedDay>60 ∧ ¬bond)) ↔
    (signedDay≤60 ∧ ¬bond) ∨ (signedDay≥61 ∧ bond) := by grind

--@ 32028 32033 32006 | 项目开发即使不属选择经营者的特别排除仍可落入更广竞标排除和监察长管辖 | §27(e)只论选择，§48还及开发，监察权限本章采购或合同付款
theorem procurementOversight (selection development procurement payment : Bool) :
    let generalExclusion := selection ∨ development
    let specificExclusion := selection=true
    let inspector := procurement ∨ payment
    ((generalExclusion ∧ ¬specificExclusion ∧ inspector) ↔
     development ∧ ¬selection ∧ (procurement ∨ payment)) := by grind

--@ 32008 32009 | 初期十至二十八条行动不因选定而成为环境审查项目，转入审批的草、终稿各有独立六十日评议期 | 仅§30(e)两项30日延长，无重叠时合计120日；不把全部项目期定为120日
theorem environmentalWindows (clauseNumber draft finalDays : Nat) :
    (10≤clauseNumber ∧ clauseNumber≤28 ∧ draft=30+30 ∧ finalDays=30+30) ↔
    9<clauseNumber ∧ clauseNumber<29 ∧ draft+finalDays=120 ∧ draft=finalDays := by omega

--@ 32010 31994 | 许可决定表须依规制定，延期必须确为公共卫生或环境必要且至多90日 | 正延期，延期后新期限亦须遵守，未主张必须延长
theorem licenseDecision (health environment : Bool) (extension : Nat) :
    (0<extension ∧ (health ∨ environment) ∧ extension≤90 ∧ ¬health) ↔
    environment ∧ ¬health ∧ 1≤extension ∧ extension<91 := by grind

def neighbor (site : Bool) (near census : Nat) :=
  ¬site ∧ census≤near*5

--@ 31987 32003 | 非所在地居民三英里内达到20%取得邻地身份并成为异议程序当然当事人，所在地不会兼占邻地席 | 限适格异议程序，最新联邦人口、正分母，忽略其他申请或介入资格
theorem neighborsStanding (site : Bool) (near census : Nat) :
    ((site ∨ neighbor site near census) ↔ site ∨ (census+4)/5≤near) ∧
    ¬(site ∧ neighbor site near census) := by
  cases site <;> simp [neighbor] <;> omega

--@ 31987 32012 32013 | 唯一外地一千人中三英里内人数由199至200，邻地补偿6万接收方从所在地改至邻地，社区合计不变 | 过开业首年且已过额外五年支付期，低档年、年毛收入400万美元，只有一个所在地和一个邻地候选，范围内人数定义对齐
theorem compensationCliff (near : Nat) :
    let localBase := max (4*4000000/100) 240000
    let pool := max (4000000/100) 60000
    let share := if decide (1000≤near*5) then pool else 0
    let retained := if decide (1000≤near*5) then 0 else pool
    ((localBase+retained)+share=300000 ∧ (share=60000 ↔ near≥200)) := by
  by_cases h : 1000≤near*5 <;> simp [h] <;> omega

def areaFloor (volume : Nat) :=
  if volume<100000 then 60000 else if volume<200000 then 80000 else 100000

--@ 32012 32013 | 非首年且额外年款已止，三档最低额与毛收入分成都使所在地、邻地两池之比固定为四比一；无邻地则转归 | 毛收入取百元单位，至少一个邻地时两池按各自三英里人口内部再分，首年议定表不在内
theorem floorRatio (volume hundreds : Nat) :
    let n := areaFloor volume
    max (4*hundreds) (4*n) = 4*max hundreds n ∧
      (n=80000 ↔ 100000≤volume ∧ volume<200000) := by
  simp [areaFloor]
  split <;> try split
  all_goals omega

--@ 32015 32020 32027 31987 | 受影响但非邻地请求监测报告会议能触发，重开及制度管理年度报告的相应请求义务却不因此触发 | 非所在地，确有显著影响且报告列明与否为输入，仅论明列的地区会议；不排除主动增会
theorem reportingGeography (requested affected nearby : Bool) :
    let monitoring := requested ∧ (affected ∨ nearby)
    let reopening := requested ∧ nearby
    let yearly := requested ∧ nearby
    (monitoring ∧ ¬reopening ∧ ¬yearly ↔ requested ∧ affected ∧ ¬nearby) := by grind

--@ 32014 32018 32012 | 持证后启动还须两份书面通知及理事会认定遵守综合合同，事后七日内另通知全体产生者 | 固定已许可、同日作决定，考察应通知全体产生者的最迟履行日；不推通知缺失追溯失证
theorem openingNotices (ready compliance contractOK : Bool) (d : Nat) :
    let openDoor := ready ∧ compliance ∧ contractOK
    (openDoor ∧ ¬(openDoor ∧ d≤7) ↔ ready ∧ compliance ∧ contractOK ∧ d≥8) := by grind

--@ 32017 32015 | 已按监测条款获补偿部分不得在下财年部门预计费用中再次计入，既有盈余另调 | 假定盈余逐元冲减，无其他调整且不超过合格预算，以整数表示
theorem excludeReimbursed (gross prior surplus : Nat) (h : prior+surplus≤gross) :
    gross-prior-surplus + (prior+surplus)=gross ∧
    (gross-prior-surplus=gross-surplus ↔ prior=0) := by omega

--@ 32021 32022 | 账间禁止转款，理事会书面付款令不能靠另一账户余额补指定账户缺额 | 同一信托两账户，固定用途合法、列明支付明细且仅从指定账户扣
theorem accountWarrant (warrant : Bool) (due designated other : Nat) :
    (warrant ∧ due≤designated+other ∧ ¬(warrant ∧ due≤designated)) ↔
    warrant ∧ due>designated ∧ due-designated≤other := by grind

--@ 32023 32026 | 关闭计划至少提前一年送交；移交表决计划提前九十日，若同时公告则45日书面意见截止距离表决至少45日 | 以公告经过日计，关闭计划及移交计划各自独立45日期限，关闭提前期以整月计
theorem transferComment (leadMonths draft vote : Nat) (h : draft+90≤vote) :
    (12≤leadMonths ∧ draft+45+45≤vote) ↔ 1*12≤leadMonths := by omega

--@ 32025 32026 32035 | 关闭实施五年不自动消除经营者责任，实际移交后故意错述或欺诈隐瞒任一均可移除索赔阻断 | 已拨款，条件满足时确实移交，其他程序完成，不推赔偿成立，固定仅§9(b)
theorem transferClaim (years : Nat) (fulfilled misstates conceals : Bool) :
    let transfer := 5≤years ∧ fulfilled
    let bar := transfer ∧ ¬(misstates ∨ conceals)
    (5≤years ∧ ¬bar ↔ 5≤years ∧ (¬fulfilled ∨ misstates ∨ conceals)) := by grind

--@ 32029 32030 | 九十日最早到期日后无正当原因未缴，处罚仍须通知与听证机会，非故意本身不排除 | 合法评估且未付，实际到期定第90日、排除当日，理事会已有认定，故意仅是定量因素
theorem assessmentDefault (day : Nat) (cause notice hearing willful : Bool) :
    (¬willful ∧ 90<day ∧ ¬cause ∧ notice ∧ hearing) ↔
    day≥91 ∧ ¬(cause ∨ willful) ∧ notice ∧ hearing := by grind

--@ 32034 | 延误威胁公众等时可先发命令及时补听证，另罚并不沿用同一例外 | 仅§8两条程序路径，命令前无机会，每项罚款仍须事先通知与机会并受十万美元上限
theorem penaltyHearing (danger prompt penaltyNotice penaltyOpportunity : Bool) (fine : Nat) :
    ((danger ∧ prompt) ∧ ¬(penaltyNotice ∧ penaltyOpportunity ∧ fine≤100000)) ↔
    danger ∧ prompt ∧ (¬penaltyNotice ∨ ¬penaltyOpportunity ∨ fine≥100001) := by grind


-- Matching funds and elections.
def qualifiedDonor (previous current : Nat) := min 250 (previous+current)

--@ 26536 26542 | 同一人两年累计资料必须保留，分年各封顶的误码恰在两年均正且合计逾250时虚增 | 限同一候选人同届，个人可识别合法入账且均有记录，整美元，无退回或贷款
theorem rollingLimit (previous current : Nat) :
    (qualifiedDonor previous current < min 250 previous + min 250 current) ↔
    previous>0 ∧ current>0 ∧ previous+current>250 := by unfold qualifiedDonor; omega

--@ 26536 26543 26545 | 审计长候选人每位不同捐者均顶额时，恰60至99名能过初选筹款线却不能过大选线 | 同一笔可两次用于资格，未加其他捐款，其他条件均满足
theorem auditorThresholds (contributors : Nat) :
    (15000≤250*contributors ∧ ¬(25000≤250*contributors)) ↔
    60≤contributors ∧ contributors≤99 := by omega

--@ 26540 26537 26541 26543 | 初选唯一对手不领公费仍在票上时不排除经费；未及时报是否接受支出限额与依法及时退选均可破坏本例竞争条件 | 对手是否领公费与是否接受支出限额分开，对手无其他漏件，初选同票、无其他撤资格原因，本人条件全过
theorem opposedPrimary (statement withdrew takesFunds : Bool) :
    let onBallot := statement ∧ ¬withdrew
    let opposition := onBallot
    ((opposition ∧ ¬(onBallot ∧ takesFunds)) ↔ statement ∧ ¬withdrew ∧ ¬takesFunds) := by grind

--@ 26538 26540 | 审计长初选两名拒约对手的最高申报可抬高守约者限额，无超额罚时仍可调查其申报 | 两名申报均不低于375000，已有声明，调查权按§11，仅(e)倍数上限，其他罚则另计
theorem raisedLimit (a b spent : Nat) (requiredReport : Bool) (highA : 375000≤a) (highB : 375000≤b) :
    let limit := max a b
    let mayInvestigate := requiredReport=true
    ((mayInvestigate ∧ spent≥375000 ∧ 2*(spent-limit)=0) ↔
      requiredReport ∧ 375000≤spent ∧ (spent≤a ∨ spent≤b)) ∧
      375000≤limit ∧ 375000≤min a b := by dsimp; grind

--@ 26543 26547 | 仅存与最低筹款线等额的保证不必满足要求，初选保证额取决于实际记入候选人账户的数额 | 审计长，已达1.5万且其余请求、证明、期间和签章合格，固定保证1.5万
theorem accountBond (credited funds : Nat) :
    ((funds≥15000 ∧ 15000≠credited) ↔
      funds≥15000 ∧ (credited≤14999 ∨ 15001≤credited)) := by omega

def auditorMatch (reported balance : Nat) := min reported (min balance 187500)

--@ 26536 26544 26545 26546 | 同届审计长两轮都用同批合格捐款，账户足额且无结余时合计可配至两倍申报额，最高375000 | 已获两个认证；每轮单次确定金额，余额输入分别足额，未重复计同轮拨付
theorem jointMatch (reported p g : Nat)
    (ap : 187500≤p) (ag : 187500≤g) (minimum : 25000≤reported) :
    auditorMatch reported p + auditorMatch reported g = min (2*reported) 375000 ∧
    50000≤auditorMatch reported p + auditorMatch reported g := by
  unfold auditorMatch; omega

--@ 26546 26548 | 初选结余在21日内获两项认证可免当下缴还但须冲减大选配给；给付足够时两路径净流入相同 | 结余按公款占全部款源比例得出应缴额，固定全额收回或全额冲减，无拖欠，未假设免报结余
theorem carriedSurplus (surplus required gross day : Nat)
    (equalShares : 2*required=surplus) (enough : required≤gross) :
    let refund := if day≤21 then 0 else required
    let general := if day≤21 then gross-required else gross
    ((general-refund)*2+surplus=2*gross ∧
      (0<refund ↔ 21<day ∧ 0<surplus)) := by
  by_cases h : day≤21 <;> simp [h] <;> omega

--@ 26542 26547 26548 | 逾通知十日不付触发每日罚，单走保证追索不足时差额仍须计，其他途径不排除 | 确已通知，机关选择追索，保证余额可全用，不估逾期首日或是否追溯
theorem unpaidCampaign (due bond elapsed : Nat) :
    (elapsed>10 ∧ min bond due<due) ↔
    elapsed≥11 ∧ due-bond>0 := by omega

-- Industrial development finance.
--@ 24828 24833 | 两地合并须连续且均表决；席位不是共享五席，合规任满共十席须各五名本地居民 | 两个已合法成立的机关，其他资格与核准满足，比较总数恰十的方案
theorem consolidatedDirectors (adjacent voteA voteB : Bool) (a b : Nat) (total : a+b=10) :
    ((adjacent ∧ voteA ∧ voteB) ∧ a=5 ∧ b=5) ↔
    adjacent ∧ voteA ∧ voteB ∧ a=b := by grind

--@ 24833 24834 | 董事迁出原委任地即使仍住合并机关另一地也依法去职，不受十四日书面指控期限制 | 非前述迁居时只测书面提前量、听审辩护机会及任一实体事由；不推必须处分
theorem residentLoss (moved cause heard : Bool) (notice : Nat) :
    ((moved ∨ (cause ∧ heard ∧ 14≤notice)) ∧ notice<14) ↔
    moved ∧ notice≤13 := by grind

--@ 24834 | 有利益董事事先披露并记入会议录仍不能参与决策，单纯市镇任职不构成本款利益 | 仅测本款与交易相连的例外，不免除其他义务
theorem recordedInterest (interest disclosed recorded participated : Bool) :
    (interest ∧ disclosed ∧ recorded ∧ ¬(¬interest ∨ disclosed ∧ recorded ∧ ¬participated)) ↔
    interest ∧ disclosed ∧ recorded ∧ participated := by grind

--@ 24836 24838 | 董事无薪但必要差旅进入当期项目费用，恰付债券本息不足以满足有差旅的融资文件 | 全部费用均归此项目，仅债券和当期差旅，无其他费用
theorem uncompensatedTravel (rent debt travel : Nat) :
    (debt≤rent ∧ ¬(debt+travel≤rent)) ↔
    debt≤rent ∧ rent-debt<travel := by omega

--@ 24838 24818 | 融资文件九十九年上限不能替代债券五十年及项目寿命加建设期上限 | 同一期限、单项目，未另批延长，按整年
theorem documentMaturity (term life build : Nat) :
    (term≤99 ∧ ¬(term≤50 ∧ term≤life+build)) ↔
    min 50 (life+build)<term ∧ term≤99 := by omega

--@ 24820 24830 24831 | 非附带改造现有设施的适用性认定，固废仍需而污染防治豁免，后者另有目的认定 | 分别核两类假设方案，§11债券除外，两案公共利益等其余条件已过，污染案限水污染
theorem pollutionFindings (existing incidental suitable waterApproval : Bool) :
    let standard := (existing ∧ ¬incidental) → suitable=true
    let solid := standard
    let pollution := waterApproval=true
    (pollution ∧ ¬solid ↔ waterApproval ∧ existing ∧ ¬incidental ∧ ¬suitable) := by grind

--@ 24830 24831 | 已有工业发展权即附带污染防治权；无另表决时，独立固废融资与工业附属固废不同 | 无合并且确有工业权，尚未取得专项固废权，仅授权类别
theorem incidentPowers (declaration ancillary industrial : Bool) :
    let waste := declaration ∨ (industrial ∧ ancillary)
    let pollution := declaration ∨ industrial
    (pollution ∧ ¬waste ↔ industrial ∧ ¬declaration ∧ ¬ancillary) := by grind

--@ 24837 24832 | 燃气电力设施限制的五类例外中，仅凭备用或固废例外不当然进入§23特定赠贷路径 | 仅拟依本章融资，备用指给本章工业项目占用者供用；三类可申请不等于获批
theorem energyFinancing (backup pollution solid smallPower cogeneration : Bool) :
    let lifted := backup ∨ pollution ∨ solid ∨ smallPower ∨ cogeneration
    let grants := pollution ∨ smallPower ∨ cogeneration
    (lifted ∧ ¬grants ↔ (backup ∨ solid) ∧ ¬pollution ∧ ¬smallPower ∧ ¬cogeneration) := by grind

--@ 24839 24824 | 持券人的个别诉权可被信托协议限制，仅限个人的限制不消灭受托人程序权 | 受托机构在州内且种类合格；固定已持券、同一受保护权利，分别输入限制
theorem investorRemedies (inState eligible individualBar trusteeBar : Bool) :
    ((inState ∧ eligible) ∧ ¬(¬individualBar) ∧ ¬trusteeBar) ↔
    inState ∧ eligible ∧ individualBar ∧ ¬trusteeBar := by grind

--@ 24821 24827 24823 | 市镇为特定项目垫付前期费须全偿，债款偿付市镇的明确例外不解除专款信托，余款不足时不能又足额支付施工费 | 只列垫付和不重复计算的施工费，发债及拨付条件均已满足
theorem projectAdvances (proceeds advance build : Nat) :
    (advance≤proceeds ∧ proceeds-advance<build) ↔
    proceeds≥advance ∧ proceeds<advance+build := by omega

--@ 24822 24826 | 融资文件下已质押租金直接走信托协议，质押成立后收到款项无需另行交付或债权人知悉 | 已在管理机关记录，仍为担保债券期，按本章不推联邦法
theorem trustRent (pledged received delivered aware : Bool) :
    let lien := pledged ∧ received
    (lien ∧ ¬(lien ∧ (delivered ∨ aware)) ↔ pledged ∧ received ∧ ¬delivered ∧ ¬aware) := by grind

--@ 24818 24825 | 置换未偿债券可计赎回溢价和赎回日利息，但按面值再扣发行折价与成本将短缺 | 只置换原债无额外建设、无外部出资，假设适用普通足额要求，面值大于费用
theorem refundingGap (face premium interest fees : Nat) (expense : fees≤face) :
    (face-fees<face+premium+interest) ↔
    0<premium ∨ 0<interest ∨ 0<fees := by omega

--@ 24829 | 营利承租有形动产的消费税估值在联邦按自有处理时改调整后基础，仅基础等于八倍年租时不改变数值 | 限§20指定c.63纳税人，整件归属，无房地产例外或部分划分
theorem lesseeBasis (rental basis : Nat) (owned : Bool) :
    ((if owned then basis else 8*rental)=8*rental) ↔
    ¬owned ∨ basis=8*rental := by cases owned <;> simp

--@ 24840 24846 | 一般投资基金无专业种子投资者即直接投资，除前八项外须合理寻求合作未果 | 非担保，其他申请条件满足，比较有显著专业投入和完全无投入
theorem directEffort (professional firstEight tried failed : Bool) :
    let direct := ¬professional
    let qualifies := firstEight ∧ (direct → tried ∧ failed)
    (firstEight ∧ ¬qualifies ↔ firstEight ∧ ¬professional ∧ (¬tried ∨ ¬failed)) := by grind

--@ 24846 24848 | 一般种子投资需传统融资不能或显著阻碍等认定；专项共同基金对此免认但要事先书面通知两院委员会 | 仅考察上述差异，其他回报和用途等各自满足，资金需求按完整认定，非一般资金可投性
theorem ventureOverride (unavailable hindering house senate : Bool) :
    (house ∧ senate ∧ ¬(unavailable ∨ hindering)) ↔
    ¬unavailable ∧ ¬hindering ∧ house ∧ senate := by grind

--@ 24848 | 1993财年后按上年资产40%转入限制，超过原始百万限额的首个整美元方案至少需要2500003资产 | 仅两时期转入额，不把投资额或联投款计入限额，整美元，无额外董事会限制
theorem investmentSwitch (assets : Nat) :
    (∃ transfer : Nat, 1000000<transfer ∧ 100*transfer≤40*assets) ↔
    2500003≤assets := by
  constructor
  · rintro ⟨_,_,_⟩; omega
  · intro h; exact ⟨1000001, by omega⟩

--@ 24845 24840 | MTDC担保专业投资者提供的合格证券归合作投资，金额正时，但不得改以州一般资金偿付 | 限此类有效担保，全部债务责任只由自身资源清偿，非判断备付能力
theorem guaranteeSource (guarantee qualified externalRecourse : Bool) (obligation : Nat) :
    let coVenture := guarantee ∧ qualified
    (coVenture ∧ ¬(coVenture ∧ (0<obligation → ¬externalRecourse)) ↔
     guarantee ∧ qualified ∧ externalRecourse ∧ obligation≥1) := by grind

--@ 24850 24851 | 联邦小企投资公司直接经营资格与创新开发活动另设子公司的运营判断互不替代 | 仅比较两种法定路径，联邦前提满足与否以小企资格输入，其他门固定
theorem subsidiaryChoice (licensed useful separation : Bool) :
    let direct := licensed ∧ useful
    let distinct := separation=true
    ((direct ∧ ¬distinct) ∨ (distinct ∧ ¬direct)) ↔
    ((licensed ∧ useful) ↔ ¬separation) := by grind

--@ 24843 24849 | 技术转移中心既管理种子基金又须为公私研究机构提供技术转移建议，管理基金不能替代向私立者供给 | 固定中心履职审查，非每个机构均可获资助
theorem centerFunctions (fund publicAdvice privateAdvice : Bool) :
    (fund ∧ publicAdvice ∧ ¬(fund ∧ publicAdvice ∧ privateAdvice)) ↔
    fund ∧ publicAdvice ∧ ¬privateAdvice := by grind

--@ 24852 24853 | 每年独立审计及每三年州审计并存，均不取代90日报送；三年内至少四项审计义务 | 完整三年周期，按不同主体分项，未另加审计，双院同日送件
theorem independentAudit (day privateCount : Nat) (h : privateCount=3) :
    ((privateCount+1=4 ∧ day>90) ↔ day≥91) := by omega

-- Trenches, right of way and compensation.
--@ 27644 27642 27641 | 紧急情形免预先取得许可不解除无人值守前合理消险义务 | 狭长开挖，深大于宽按通常情形，底宽至多15英尺、深超3英尺；固定露天且将无人看守
theorem trenchEmergency (depth width : Nat) (emergency effort : Bool) :
    let trench := 3<depth ∧ width≤15 ∧ width<depth
    let permitGate := trench ∧ ¬emergency
    (trench ∧ ¬permitGate ∧ ¬effort ↔
      depth>max 3 width ∧ width≤15 ∧ emergency ∧ ¬effort) := by grind

--@ 27642 27643 | 已缴同次道路开挖费的合格公用事业公司免重收费，仍须等额保险或自保，且无有效开挖号不能依证施工 | 非紧急，前次费用确为该城市公共道路开挖许可；仅考察费、险及编号，其他要求满足
theorem duplicateCharge (paid coverage selfCoverage number : Bool) :
    let feeAllowed := ¬paid
    (¬feeAllowed ∧ (coverage ∨ selfCoverage) ∧ ¬((coverage ∨ selfCoverage) ∧ number)) ↔
    paid ∧ (coverage ∨ selfCoverage) ∧ ¬number := by grind

--@ 27785 27786 27787 | 法定永久界标或记录可确定公共道路边界时，二十年以上旧围栏不依该规则改界，长期占有也不自行取得产权 | 固定公共路、相邻占有人、前缘围栏连续逾二十年，无1917年5月26日前取得的产权；只计实际能确定的界标
theorem recordOrMonument (known record monument : Bool) :
    let fenceBoundary := ¬known ∧ ¬record ∧ ¬monument
    let noTitle := known ∨ record ∨ monument
    (fenceBoundary ↔ ¬noTitle) ∧ ¬(fenceBoundary ∧ noTitle) := by grind

--@ 27787 27788 | 道路侵占书面通知未拆，可被移走；追缴差额还须妨害裁决与消除命令，拍卖不足才有余额 | 固定边界可定，已通知拒拆且已拍卖，法院裁量，含诉追与清拆费
theorem abatementBalance (ordered : Bool) (sale prosecution removal : Nat) :
    (ordered ∧ 0<prosecution+removal-sale) ↔
    ordered ∧ sale<prosecution+removal := by grind

--@ 27789 27791 | 一般人可拆横挡路栅栏的许可和防疫例外不宜套作普通人拆废电杆权限 | 公共路，栅栏与闲置电杆分别审查，后者只问市镇法定人员授权
theorem wayActor (licensed health officials unused : Bool) :
    ((¬licensed ∧ ¬health) ∧ ¬(officials ∧ unused) ∧ unused) ↔
    unused ∧ ¬licensed ∧ ¬health ∧ ¬officials := by grind


-- Watershed participation, funding, and review.
--@ 28498 28513 | 固定同时跨越支流和相连湿草甸，非放牧且达一半湿地种才进入本例特定穿越强制变通，公共利益与水质条件缺一不可 | 仅此湿地类型，采用两对象同时跨越的保守充分场景，已申请、通知听证且有特定地形事实，按整百分比，不排除其他酌准
theorem crossingVariance (grazing publicGood quality : Bool) (pct : Nat) :
    let covered := ¬grazing ∧ 50≤pct
    (covered ∧ ¬(covered ∧ publicGood ∧ quality) ↔
      ¬grazing ∧ pct>49 ∧ (¬publicGood ∨ ¬quality)) := by grind

--@ 28513 28514 | 规章须备案满六十日才可能生效，区域纳入上诉由上诉方证明，胜诉则法院应判合理费用 | §5(k)独立于变通请求，固定已依规申诉且法院有管辖，未判明胜诉的实体充分条件
theorem inclusionCosts (elapsed : Nat) (proven successful awarded : Bool)
    (merits : successful → proven=true) :
    (60≤elapsed ∧ successful ∧ ¬awarded) ↔
    elapsed>59 ∧ proven ∧ successful ∧ ¬awarded := by grind

--@ 28499 28516 28515 28517 | 未授权取水的同一行为既属部门执法范围也在法院依申请制止范围；持续每日万元罚款上限超过单次五万需六日 | 仅法定上限，固定取水行为、申请人有利害、未另有合法授权；不累加两类上限，不宣告有罪
theorem diversionRemedy (taken diverted petition : Bool) (days : Nat) :
    let violation := taken ∨ diverted
    let agencyScope := violation
    let judicial := petition ∧ violation
    (agencyScope ∧ judicial ∧ 50000<10000*days) ↔
    (taken ∨ diverted) ∧ petition ∧ days≥6 := by grind

--@ 28500 28501 | 运营评估含足额代税款扣收入，指定债务还本付息另计，不得再次以同一收入抵消 | 本年可抵收入非负且不超运营与代税，债务另交普通基金；检验错误双扣恰好无影响的条件
theorem separateDebt (base taxes revenue debt : Nat) (h : revenue≤base+taxes) :
    let assessment := base+taxes-revenue
    ((assessment+debt = assessment+(debt-revenue)) ↔ revenue=0 ∨ debt=0) := by
  dsimp; omega

--@ 28500 | 六月三十日账单跨财年在收件后三十日内付款仍按本财年列入 | 固定同日收件，次日首个经过日
theorem juneBill (delay : Nat) :
    (0<delay ∧ delay≤30) ↔ 1≤delay ∧ delay<31 := by omega

--@ 28502 28503 28504 | 三个咨询委员会年度会议最低数须逐会满足，共开六次时恰好各二，不能让一般委员会替代两个专门委员会 | 各自设立，按同一历年独立计次，非共同会议
theorem committeeTotals (quabbin ware system : Nat) (six : quabbin+ware+system=6) :
    (2≤quabbin ∧ 2≤ware ∧ 2≤system) ↔
    quabbin=2 ∧ ware=2 ∧ system=2 := by omega

--@ 28506 28508 28511 | 可征购土地或权利所需的必要或适宜判断，不自动允许行使与水源目的不一致的一般公园管理权 | 财产已归入系统，部门有专属控制权，只测一般保留地权限，征收另循79章
theorem watershedUse (necessary desirable consistentPurpose : Bool) :
    ((necessary ∨ desirable) ∧ ¬((necessary ∨ desirable) ∧ consistentPurpose)) ↔
    (necessary ∨ desirable) ∧ ¬consistentPurpose := by grind

--@ 28507 28509 28510 | 供水保护部门可有公共补助资格，访客中心的日常职责不能仅因资金来自补助而一并外包 | 非林业或机关协议，仅普通服务或顾问，顾问例外要求全部服务均非雇员所能
theorem mixedConsulting (grants consultant firstSpecial secondSpecial : Bool) :
    (grants ∧ consultant ∧ (firstSpecial ∨ secondSpecial) ∧
      ¬(consultant ∧ firstSpecial ∧ secondSpecial)) ↔
    grants ∧ consultant ∧ firstSpecial≠secondSpecial := by grind

--@ 28510 28512 | 水电活动专项合同文字若一并按一般部门职责服务处理，合格合理合同仍可能两门相反 | 仅比较权限筛查，排除林业，保留顾问仅承接雇员不能做事项的例外，是否属一般职责为参数；不判优先
theorem powerContract (qualified reasonable ordinaryDuty consultant onlySpecial : Bool) :
    let specific := qualified ∧ reasonable
    let serviceBar := ordinaryDuty ∧ ¬(consultant ∧ onlySpecial)
    ((specific ∧ ¬(specific ∧ ¬serviceBar)) ↔ qualified ∧ reasonable ∧ ordinaryDuty ∧ (¬consultant ∨ ¬onlySpecial)) := by grind

--@ 28512 | 电力与通信传输租约满40年仍可过期限门，但不得干扰系统，不把期限套给水电一般服务协议 | 仅设施租赁，年为单位，另有法律和合同义务分别审查
theorem transmissionLease (years : Nat) (interferes : Bool) :
    (years≤40 ∧ ¬interferes ∧ ¬(years+1≤40 ∧ ¬interferes)) ↔
    years=40 ∧ ¬interferes := by grind

-- Technology finance and institutions.
--@ 24869 24877 | 专有材料经§4C转引时，属于受助企业商业、财务或商业秘密信息的部分排除公开，不据此整份混合卷宗免公开 | 两件已接收材料，第一件确定属于该类，第二件仅测同款而无其他排除
theorem mixedRecord (secret commercial financial : Bool) :
    let excludedSecond := secret ∨ commercial ∨ financial
    ((1 + (if excludedSecond then 1 else 0) : Nat)=1 ↔
      ¬secret ∧ ¬commercial ∧ ¬financial) := by
  dsimp
  split <;> grind

--@ 24877 | 事先不可预见的关联利益可在知悉后尽快披露，但还要记入会议记录及转伦理机关，不覆盖直接交易 | 限具有一般效力事项，无本人家属合伙人利益，班组利益基本相同，未提前披露，非其他例外
theorem disclosureCure (foreseen prompt minutes forwarded transaction : Bool) :
    let cured := ¬foreseen ∧ prompt ∧ minutes ∧ forwarded
    (cured ∧ ¬(cured ∧ ¬transaction) ↔
      ¬foreseen ∧ prompt ∧ minutes ∧ forwarded ∧ transaction) := by grind

--@ 24872 24896 24878 | 教学任务不把每所授课高校都自动纳入参与机构平等使用资源的对象，须有董事会认可的支持参与承诺 | 本州非营利符合学校类别，只走半导体与微电子教学分支；不据此许可差别待遇
theorem accessCommitment (teaching promised approved : Bool) :
    (teaching ∧ ¬(teaching ∧ promised ∧ approved)) ↔
    teaching ∧ (¬promised ∨ ¬approved) := by grind

--@ 24874 24875 | 一般合同权不能替代对私人出租与许可的三十年特别限制，届满续谈须另审 | 固定属§4A路径，私人交易、合格遴选和良好经营惯例，无独立授权，整年
theorem privateLicense (necessary convenient : Bool) (years : Nat) :
    ((necessary ∨ convenient) ∧ ¬((necessary ∨ convenient) ∧ years≤30)) ↔
    (necessary ∨ convenient) ∧ 31≤years := by grind

--@ 24876 | 仅比较明列两类服务，联邦政府在制造服务中列出，不因该列举自动出现在设计服务列举 | 只问法条明列的政府职能用途，非排他穷尽或联邦免税结论
theorem listedFederalUse (industry university government : Bool) :
    ((industry ∨ university ∨ government) ∧ ¬(industry ∨ university)) ↔
    government ∧ ¬industry ∧ ¬university := by grind

--@ 24880 24881 24893 | 同一假设资金组合下，普通平台资助的一比一、不计机关款的匹配、MassCAN只计私人款可分层 | 分别适格、授额与州内支出同额，其余非机关款为非私人，普通平台假定两类都可杠杆，非麻大及指定债券
theorem matchingSources (amount privateFunds outside agency : Nat) :
    let general := amount≤privateFunds+outside+agency
    let restricted := amount≤privateFunds+outside
    let school := amount≤privateFunds
    (general ∧ restricted ∧ ¬school ↔
     privateFunds<amount ∧ amount-privateFunds≤outside) := by dsimp; omega

--@ 24881 | 麻大特例只改变非机关款不足且合格机关款足以补齐的组合；特定2008债券仍不算 | 在活动期间聚合，均已达成绩效协议等，excluded整笔均为被排除的指定款
theorem universityException (grant outside agency excluded : Nat) :
    ((outside<grant ∧ grant≤outside+agency+excluded-excluded) ↔
      outside<grant ∧ grant-outside≤agency) := by omega

--@ 24882 24894 | 创新基金支持培训须注意包括妇女、少数群体、退役者及待业或就业不足者的机会，中心召集公私代表不当然履行培训目标 | 将列举群体按计划覆盖单独核对，不把资金宗旨当作每笔资助的法定配额
theorem workforceGoals (meetings women minority veteran jobless underemployed : Bool) :
    (meetings ∧ women ∧ minority ∧ veteran ∧ ¬(jobless ∧ underemployed)) ↔
    meetings ∧ women ∧ minority ∧ veteran ∧ (¬jobless ∨ ¬underemployed) := by grind

--@ 24883 24884 | 已在独立账户获得建中心专项款仍须先有可独立核查的方案和董事会决定，两项有一缺失便不足 | 其他必要认定齐全，限新中心，非单凭专项资金用途获准
theorem designatedBudget (funds plan voted : Bool) :
    (funds ∧ (plan ∨ voted) ∧ ¬(funds ∧ plan ∧ voted)) ↔
    funds ∧ plan≠voted := by grind

--@ 24885 24886 | 创新研究所至少七位受任另三位当然，宽带研究所仅九席；前者主席参与后者不增加其法定席数 | 受任与当然席独立、满员，后者五个职务席含前者主席或指定人
theorem boardsCompared (appointed : Nat) (h : 7≤appointed) :
    appointed+3>5+4 ∧ (appointed+3=5+4+1 ↔ appointed=7) := by omega

--@ 24886 | 九人会有五人或更多实际出席时，两票足够当且仅当可投人数为二或三；出席人数门仍独立 | 依文本分别取出席人数及可投分母，未扣席位总数，非其他利益冲突法结论
theorem broadbandVote (present eligible : Nat) (bound : eligible≤present) :
    (5≤present ∧ 2≤eligible ∧ 2*2>eligible) ↔
    present≥5 ∧ (eligible=2 ∨ eligible=3) ∧ present-eligible≥2 := by omega

--@ 24887 24892 | 宽带基金其他合法款入账须法人董事会决定，大数据基金另有执行主任核准及创新研究所主任咨询，两基金须分账 | 仅比较两个动作，已指定拨款除外，支出用途合格，资金不可混同
theorem approvalAuthorities (board executive consult separate : Bool) :
    ((separate ∧ board) ∧ ¬(separate ∧ executive ∧ consult)) ↔
    board ∧ separate ∧ (¬executive ∨ ¬consult) := by grind

--@ 24888 24890 | 电子病历计划经委员会审查并获董事会核准，不取代贷款须经认可银行且零息的要求；合理手续费可为正 | 合格服务者，协议、资本、互通及其他条件均满足；只看特定贷款路径，不判断费归属
theorem feeNotInterest (review approval bank : Bool) (interest fee : Nat) :
    (review ∧ approval ∧ bank ∧ interest=0 ∧ interest+fee>0) ↔
    review ∧ approval ∧ bank ∧ interest=0 ∧ fee≥1 := by grind

--@ 24895 | 制造业中心既须考虑各地区又须支持全州增长，设计实施须同时咨询秘书与协作组织 | 固定两地区作为全州划分，考察两者均纳入考虑时的咨询缺漏
theorem regionalPlanning (east west secretary collaborative statewideGrowth : Bool) :
    (east ∧ west ∧ statewideGrowth ∧ (secretary ∨ collaborative) ∧ ¬(secretary ∧ collaborative)) ↔
    statewideGrowth ∧ east ∧ west ∧ secretary≠collaborative := by grind

--@ 24897 24898 | 九十日内向两院书记员年报与审计员认为必要时审计是独立要求，及时报一院也不足 | 同财年，审计必要性取外部认定
theorem centerAudit (house senate : Nat) (needed audited : Bool) :
    ((house≤90 ∧ senate≤90 ∧ (needed → audited=true)) ∧ ¬audited) ↔
    max house senate≤90 ∧ ¬needed ∧ ¬audited := by grind

end MA.Service65.Service
#print axioms MA.Service65.Service.survivingSupport
#print axioms MA.Service65.Service.supportNotice
#print axioms MA.Service65.Service.serviceClient
#print axioms MA.Service65.Service.testingRoutes
#print axioms MA.Service65.Service.paternityProcedure
#print axioms MA.Service65.Service.stipulation
#print axioms MA.Service65.Service.reviewRequest
#print axioms MA.Service65.Service.businessIntervals
#print axioms MA.Service65.Service.payingEmployer
#print axioms MA.Service65.Service.dataHearing
#print axioms MA.Service65.Service.pooledSupport
#print axioms MA.Service65.Service.uncashedSupport
#print axioms MA.Service65.Service.subpoenaSchedule
#print axioms MA.Service65.Service.threatOnly
#print axioms MA.Service65.Service.licenseReview
#print axioms MA.Service65.Service.reviewSequence
#print axioms MA.Service65.Service.pensionLevy
#print axioms MA.Service65.Service.giftSeparation
#print axioms MA.Service65.Service.superintendentBond
#print axioms MA.Service65.Service.placementClaim
#print axioms MA.Service65.Service.privateTraining
#print axioms MA.Service65.Service.transferAges
#print axioms MA.Service65.Service.treatmentOrTransfer
#print axioms MA.Service65.Service.treatmentReview
#print axioms MA.Service65.Service.juvenileDefense
#print axioms MA.Service65.Service.correctedDefense
#print axioms MA.Service65.Service.immunityScope
#print axioms MA.Service65.Service.compactAccession
#print axioms MA.Service65.Service.councilSeats
#print axioms MA.Service65.Service.conflictAdvice
#print axioms MA.Service65.Service.compactVoting
#print axioms MA.Service65.Service.finalMembers
#print axioms MA.Service65.Service.compactSeverance
#print axioms MA.Service65.Service.emergencyCompact
#print axioms MA.Service65.Service.compactOversight
#print axioms MA.Service65.Service.commissionProjection
#print axioms MA.Service65.Service.serviceAndRules
#print axioms MA.Service65.Service.returnToFriends
#print axioms MA.Service65.Service.infectiousTransfer
#print axioms MA.Service65.Service.familySupport
#print axioms MA.Service65.Service.laborDischarge
#print axioms MA.Service65.Service.depositReply
#print axioms MA.Service65.Service.medicalDirections
#print axioms MA.Service65.Service.patientBalances
#print axioms MA.Service65.Service.patientProperty
#print axioms MA.Service65.Service.patientAuction
#print axioms MA.Service65.Service.lateClaim
#print axioms MA.Service65.Service.releaseReferral
#print axioms MA.Service65.Service.trialApplication
#print axioms MA.Service65.Service.factHearing
#print axioms MA.Service65.Service.treatmentAnonymity
#print axioms MA.Service65.Service.annualPetitions
#print axioms MA.Service65.Service.stageAggregation
#print axioms MA.Service65.Service.separateStages
#print axioms MA.Service65.Service.taxShortfall
#print axioms MA.Service65.Service.cityManagerNotice
#print axioms MA.Service65.Service.cityInaction
#print axioms MA.Service65.Service.fundamentalTaking
#print axioms MA.Service65.Service.streetContract
#print axioms MA.Service65.Service.planInspection
#print axioms MA.Service65.Service.mortgageLimit
#print axioms MA.Service65.Service.savingsCeiling
#print axioms MA.Service65.Service.incomeCarry
#print axioms MA.Service65.Service.noParDividend
#print axioms MA.Service65.Service.originalInception
#print axioms MA.Service65.Service.ownersAssociation
#print axioms MA.Service65.Service.condominiumRatio
#print axioms MA.Service65.Service.seniorCount
#print axioms MA.Service65.Service.condominiumWaiver
#print axioms MA.Service65.Service.guaranteePrincipal
#print axioms MA.Service65.Service.projectInterest
#print axioms MA.Service65.Service.generalCredit
#print axioms MA.Service65.Service.yearEndAudit
#print axioms MA.Service65.Service.localHiring
#print axioms MA.Service65.Service.sinkingRevenue
#print axioms MA.Service65.Service.bondRemedies
#print axioms MA.Service65.Service.severedCodes
#print axioms MA.Service65.Service.negotiatedPayment
#print axioms MA.Service65.Service.affordableGovernance
#print axioms MA.Service65.Service.nestedShares
#print axioms MA.Service65.Service.mutuallyExclusive
#print axioms MA.Service65.Service.housingOptions
#print axioms MA.Service65.Service.housingPrice
#print axioms MA.Service65.Service.arrearsAndPreference
#print axioms MA.Service65.Service.preservationPurchase
#print axioms MA.Service65.Service.housingRulemaking
#print axioms MA.Service65.Service.programReports
#print axioms MA.Service65.Service.supportiveRent
#print axioms MA.Service65.Service.federalAgreement
#print axioms MA.Service65.Service.coveredRemuneration
#print axioms MA.Service65.Service.contributionUses
#print axioms MA.Service65.Service.ruleAndStudy
#print axioms MA.Service65.Service.emptyOldWindow
#print axioms MA.Service65.Service.ageAmendment
#print axioms MA.Service65.Service.misplacedAgeGate
#print axioms MA.Service65.Service.caregiverChoice
#print axioms MA.Service65.Service.paidTraining
#print axioms MA.Service65.Service.caregiverElection
#print axioms MA.Service65.Service.directoryIntervals
#print axioms MA.Service65.Service.employerThreshold
#print axioms MA.Service65.Service.familyAge
#print axioms MA.Service65.Service.exchangeExit
#print axioms MA.Service65.Service.exchangeNotice
#print axioms MA.Service65.Service.independentSanctions
#print axioms MA.Service65.Service.exchangeFund
#print axioms MA.Service65.Service.exchangeConsultation
#print axioms MA.Service65.Service.councilDelivery
#print axioms MA.Service65.Service.historicalAutopsy
#print axioms MA.Service65.Service.minorDecision
#print axioms MA.Service65.Service.terminalWords
#print axioms MA.Service65.Service.revocationIsNotRefusal
#print axioms MA.Service65.Service.higherClassTie
#print axioms MA.Service65.Service.spousePriority
#print axioms MA.Service65.Service.oralAcceptance
#print axioms MA.Service65.Service.defaultGift
#print axioms MA.Service65.Service.linkedReferral
#print axioms MA.Service65.Service.restrictedRegistry
#print axioms MA.Service65.Service.consideration
#print axioms MA.Service65.Service.examinerRelease
#print axioms MA.Service65.Service.signatureBoundary
#print axioms MA.Service65.Service.conscienceAndRetaliation
#print axioms MA.Service65.Service.distinctWaivers
#print axioms MA.Service65.Service.committeeAnswers
#print axioms MA.Service65.Service.dispatchReview
#print axioms MA.Service65.Service.payerSeats
#print axioms MA.Service65.Service.differentDirectors
#print axioms MA.Service65.Service.conflatedClassification
#print axioms MA.Service65.Service.limitedIncorporation
#print axioms MA.Service65.Service.personnelAppropriation
#print axioms MA.Service65.Service.repositoryContract
#print axioms MA.Service65.Service.shieldAndUse
#print axioms MA.Service65.Service.privacyRevision
#print axioms MA.Service65.Service.safetyDisclosure
#print axioms MA.Service65.Service.rateConfidentiality
#print axioms MA.Service65.Service.pbmPenalty
#print axioms MA.Service65.Service.hospitalBooks
#print axioms MA.Service65.Service.hearingCalendar
#print axioms MA.Service65.Service.relativePrice
#print axioms MA.Service65.Service.ownershipAtTen
#print axioms MA.Service65.Service.mergerStay
#print axioms MA.Service65.Service.reportsInsideTerm
#print axioms MA.Service65.Service.doubleAssessment
#print axioms MA.Service65.Service.nestedAssessments
#print axioms MA.Service65.Service.revenueTension
#print axioms MA.Service65.Service.expenseList
#print axioms MA.Service65.Service.benchmarkChange
#print axioms MA.Service65.Service.projectAccess
#print axioms MA.Service65.Service.publicReporting
#print axioms MA.Service65.Service.ageBandError
#print axioms MA.Service65.Service.disclosureInCase
#print axioms MA.Service65.Service.commissionPairs
#print axioms MA.Service65.Service.renewalOffset
#print axioms MA.Service65.Service.consumerRoute
#print axioms MA.Service65.Service.formRequirement
#print axioms MA.Service65.Service.policyCycles
#print axioms MA.Service65.Service.reportVsAudit
#print axioms MA.Service65.Service.rareDrugReview
#print axioms MA.Service65.Service.measurableEquity
#print axioms MA.Service65.Service.equityDimensions
#print axioms MA.Service65.Service.operatingPlan
#print axioms MA.Service65.Service.actingAuthority
#print axioms MA.Service65.Service.tenureReturn
#print axioms MA.Service65.Service.assistanceCopies
#print axioms MA.Service65.Service.greenBid
#print axioms MA.Service65.Service.usefulLease
#print axioms MA.Service65.Service.grantRecovery
#print axioms MA.Service65.Service.conservationRules
#print axioms MA.Service65.Service.emergencyExpiration
#print axioms MA.Service65.Service.qualificationChoice
#print axioms MA.Service65.Service.solarRoutes
#print axioms MA.Service65.Service.divisionIncrease
#print axioms MA.Service65.Service.cleanPeakVintage
#print axioms MA.Service65.Service.municipalStandard
#print axioms MA.Service65.Service.peakCertificates
#print axioms MA.Service65.Service.earlyDebt
#print axioms MA.Service65.Service.separateUtilityLimits
#print axioms MA.Service65.Service.sealedFunds
#print axioms MA.Service65.Service.lowIncomePurchase
#print axioms MA.Service65.Service.tradeInHybrid
#print axioms MA.Service65.Service.tieredAccess
#print axioms MA.Service65.Service.smallTenant
#print axioms MA.Service65.Service.correctedBuilding
#print axioms MA.Service65.Service.tenantReply
#print axioms MA.Service65.Service.sharedNotPublished
#print axioms MA.Service65.Service.applianceReview
#print axioms MA.Service65.Service.fixtureLabel
#print axioms MA.Service65.Service.independentTesting
#print axioms MA.Service65.Service.publicDrafts
#print axioms MA.Service65.Service.initiationVotes
#print axioms MA.Service65.Service.ruleCompleteness
#print axioms MA.Service65.Service.publicInput
#print axioms MA.Service65.Service.localCommittee
#print axioms MA.Service65.Service.requestFeasibility
#print axioms MA.Service65.Service.decisionReset
#print axioms MA.Service65.Service.adjudicationLength
#print axioms MA.Service65.Service.combinedVote
#print axioms MA.Service65.Service.replacementWindow
#print axioms MA.Service65.Service.bondDisjunction
#print axioms MA.Service65.Service.procurementOversight
#print axioms MA.Service65.Service.environmentalWindows
#print axioms MA.Service65.Service.licenseDecision
#print axioms MA.Service65.Service.neighborsStanding
#print axioms MA.Service65.Service.compensationCliff
#print axioms MA.Service65.Service.floorRatio
#print axioms MA.Service65.Service.reportingGeography
#print axioms MA.Service65.Service.openingNotices
#print axioms MA.Service65.Service.excludeReimbursed
#print axioms MA.Service65.Service.accountWarrant
#print axioms MA.Service65.Service.transferComment
#print axioms MA.Service65.Service.transferClaim
#print axioms MA.Service65.Service.assessmentDefault
#print axioms MA.Service65.Service.penaltyHearing
#print axioms MA.Service65.Service.rollingLimit
#print axioms MA.Service65.Service.auditorThresholds
#print axioms MA.Service65.Service.opposedPrimary
#print axioms MA.Service65.Service.raisedLimit
#print axioms MA.Service65.Service.accountBond
#print axioms MA.Service65.Service.jointMatch
#print axioms MA.Service65.Service.carriedSurplus
#print axioms MA.Service65.Service.unpaidCampaign
#print axioms MA.Service65.Service.consolidatedDirectors
#print axioms MA.Service65.Service.residentLoss
#print axioms MA.Service65.Service.recordedInterest
#print axioms MA.Service65.Service.uncompensatedTravel
#print axioms MA.Service65.Service.documentMaturity
#print axioms MA.Service65.Service.pollutionFindings
#print axioms MA.Service65.Service.incidentPowers
#print axioms MA.Service65.Service.energyFinancing
#print axioms MA.Service65.Service.investorRemedies
#print axioms MA.Service65.Service.projectAdvances
#print axioms MA.Service65.Service.trustRent
#print axioms MA.Service65.Service.refundingGap
#print axioms MA.Service65.Service.lesseeBasis
#print axioms MA.Service65.Service.directEffort
#print axioms MA.Service65.Service.ventureOverride
#print axioms MA.Service65.Service.investmentSwitch
#print axioms MA.Service65.Service.guaranteeSource
#print axioms MA.Service65.Service.subsidiaryChoice
#print axioms MA.Service65.Service.centerFunctions
#print axioms MA.Service65.Service.independentAudit
#print axioms MA.Service65.Service.trenchEmergency
#print axioms MA.Service65.Service.duplicateCharge
#print axioms MA.Service65.Service.recordOrMonument
#print axioms MA.Service65.Service.abatementBalance
#print axioms MA.Service65.Service.wayActor
#print axioms MA.Service65.Service.crossingVariance
#print axioms MA.Service65.Service.inclusionCosts
#print axioms MA.Service65.Service.diversionRemedy
#print axioms MA.Service65.Service.separateDebt
#print axioms MA.Service65.Service.juneBill
#print axioms MA.Service65.Service.committeeTotals
#print axioms MA.Service65.Service.watershedUse
#print axioms MA.Service65.Service.mixedConsulting
#print axioms MA.Service65.Service.powerContract
#print axioms MA.Service65.Service.transmissionLease
#print axioms MA.Service65.Service.mixedRecord
#print axioms MA.Service65.Service.disclosureCure
#print axioms MA.Service65.Service.accessCommitment
#print axioms MA.Service65.Service.privateLicense
#print axioms MA.Service65.Service.listedFederalUse
#print axioms MA.Service65.Service.matchingSources
#print axioms MA.Service65.Service.universityException
#print axioms MA.Service65.Service.workforceGoals
#print axioms MA.Service65.Service.designatedBudget
#print axioms MA.Service65.Service.boardsCompared
#print axioms MA.Service65.Service.broadbandVote
#print axioms MA.Service65.Service.approvalAuthorities
#print axioms MA.Service65.Service.feeNotInterest
#print axioms MA.Service65.Service.regionalPlanning
#print axioms MA.Service65.Service.centerAudit

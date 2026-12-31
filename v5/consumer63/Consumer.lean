import Std
namespace MA.Consumer63.Consumer
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section76B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section76C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section76D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section76E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section95A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249H1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section270
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section271
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section271A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section272
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section273
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section274
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section275
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section276
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section277
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section277A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section277B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section277C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section289
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section290
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section291
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section292
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section293
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section294
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295G1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section56A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section56B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section56C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section56D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111K/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12V%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section196
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section197
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section197A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section198
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section199
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section200
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section207
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section208
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section209
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section210
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section211
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section212
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section213
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section214
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section215
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section215A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section216
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section217
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section218
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section219
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section220
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section231
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24B%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24B%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section266
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section267
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section268
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section269
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section270
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section271
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section272
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section273
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section274
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section275
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87CCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87DDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section91A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section94A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131Y
-- https://www.mass.gov/regulations/540-CMR-1700-issuance-of-disability-plates-and-placards

-- First wrongful display by a driver, with a separate first permit suspension. Times are completed legal days on a
-- common axis. No day of driving suspension is added to the permit sanction.
def drivingEnd (conduct start : Nat) :=
  start + if conduct < 20180701 then 30 else 60

def bothEnd (driveEnd privilegeStart surrender : Nat) :=
  max driveEnd (max privilegeStart surrender + 60)

--@ 14745 27897 | 首次误用停驾修法多三十日，但驾驶人停驾与持证人停车待遇同日起，最早两项皆期满时点完全不变 | 2018年7月1日前后分别适用当时法，驾驶人与持证人可以不同，普通情节、听证机会及认定齐，按通知日交还或更迟，无特别复权障碍
theorem laterClock (base returned : Nat) (onOrAfter : base ≤ returned) :
    bothEnd (drivingEnd 20180629 base) base returned =
      bothEnd (drivingEnd 20180702 base) base returned ∧
    bothEnd (drivingEnd 20180702 base) base returned = returned + 60 ∧
    drivingEnd 20180629 base < drivingEnd 20180702 base := by
  simp [drivingEnd, bothEnd]
  omega

--@ 14745 27897 | 异日起算时，联合期限全不变恰在驾权起算不晚于停车待遇生效与交回的较晚者 | 两停都已经开始后，独立改动驾驶期限，其他条件相同，未推法律允许任意错峰
theorem noJointChange (drive privilege returned : Nat) :
    bothEnd (drivingEnd 20180629 drive) privilege returned =
      bothEnd (drivingEnd 20180702 drive) privilege returned ↔
    drive ≤ max privilege returned := by
  simp [drivingEnd, bothEnd]
  omega

--@ 14745 27897 | 同日停并交还，第45日仅驾权窗口变化；假定驾驶迟二十日开始则第65日联合期限比较不同 | 以两种法下的期限分别计算，排除复权手续等其他独立阻却，非现实个案
theorem fortyFive :
    drivingEnd 20180629 0 ≤ 45 ∧ 45 < drivingEnd 20180702 0 ∧
    45 < bothEnd (drivingEnd 20180629 0) 0 0 ∧
    45 < bothEnd (drivingEnd 20180702 0) 0 0 ∧
    bothEnd (drivingEnd 20180629 20) 0 0 ≤ 65 ∧
    65 < bothEnd (drivingEnd 20180702 20) 0 0 := by decide

--@ 14745 27897 | 误用一二犯旧规停驾天数较修后法各少三十日，三犯及以后均按一年；罚款五百再犯一千 | 用天与年二元组保留周年，不合并停车特权停用及其他刑罚，首犯自一计，新法按行为时
theorem schedule :
  let penalties := fun (date count : Nat) =>
    let later := decide (20180701 ≤ date)
    let duration := if count = 1 then (if later then 60 else 30,0) else
      if count = 2 then (if later then 120 else 90,0) else (0,1)
    (duration,if count = 1 then 500 else 1000)
  penalties 20180630 1 = ((30,0),500) ∧ penalties 20180701 1 = ((60,0),500) ∧
  penalties 20180630 2 = ((90,0),1000) ∧ penalties 20180701 2 = ((120,0),1000) ∧
  penalties 20180630 3 = penalties 20180701 3 ∧ penalties 20180701 4 = ((0,1),1000) := by decide

--@ 14745 27897 | 两个来源的天数误作可选则旧短期限可能漏判，误作累加则多算 | 同一驾驶权制裁，2018年7月1日后的一二犯；旧规与法条并非两项驾驶制裁
theorem duplicateDays (oldTerm elapsed : Nat) (terms : oldTerm = 30 ∨ oldTerm = 90) :
    let current := oldTerm + 30
    (oldTerm ≤ elapsed ∧ elapsed < current ↔
      oldTerm ≤ elapsed ∧ elapsed - oldTerm < 30) ∧
    (current ≤ elapsed ∧ elapsed < current + oldTerm ↔
      current ≤ elapsed ∧ elapsed - current < oldTerm) ∧
    current < current + oldTerm := by dsimp; omega

--@ 14741 14742 14743 | 短距离或辅助移位有其一且其余资格足，非登记车主可选悬牌但不能领该车的号牌 | 持证本人，第二项限普通私用乘用车定义分支，排除组织、皮卡和接送专车等，未断言两者绝不可并发
theorem credentials :
  let paths := fun (distance transfer owner personal : Bool) (weight : Nat) =>
    let need := distance || transfer
    (need && owner,need && personal && decide (weight ≤ 10000))
  paths true false false true 10000 = (false,true) ∧
  paths false true true true 9000 = (true,true) ∧ paths false false true true 8500 = (false,false) ∧
  paths true false false true 10001 = (false,false) := by decide

--@ 14742 14745 27897 | 即时接送十分钟含界，暂牌过期或非本人的使用不能靠时间短补救 | 指定车位、授权者正在上下车，仅这一即时接送路径；有效展示、合格车辆与其他条件另足
theorem immediatePickup :
  let ok := fun (holder temporaryExpired : Bool) (minutes : Nat) =>
    holder && !temporaryExpired && decide (minutes ≤ 10)
  ok true false 10 = true ∧ ok true false 11 = false ∧ ok false false 2 = false ∧ ok true true 1 = false := by decide

def appealBy (decisionDate : Nat) := if decisionDate < 20250701 then 10 else 30
def overlapDays (age limit : Nat) := min limit (90 - age)

--@ 14744 14746 27951 | 拒发后两路限同一日办理，申请再考虑沿用原医疗证明且向上诉委申诉，修法延长申诉期限不改变双轨共同窗口恰在拒绝当日原医疗证明已满八十天 | 固定书面拒绝、具资格并有回应拒因的材料，期限从拒绝次日算，无过渡，非必须同时走两路
theorem certificateAge (age : Nat) :
    overlapDays age (appealBy 20250303) = overlapDays age (appealBy 20260303) ↔
      80 ≤ age := by
  simp [overlapDays,appealBy]
  omega

--@ 14744 14746 27951 | 同步提交的新增可行日精确为拒绝后第十一至三十日且原认证至今至多九十日 | 旧规十日为对照，法条三十日为新窗，旧证便利非再申请绝对截止，排中止及程序互斥
theorem jointDays (certificateAgeAtDenial day : Nat) :
    let possible := fun date => 0 < day ∧ day ≤ appealBy date ∧ certificateAgeAtDenial + day ≤ 90
    (possible 20260303 ∧ ¬ possible 20250303) ↔
     11 ≤ day ∧ day ≤ 30 ∧ certificateAgeAtDenial + day ≤ 90 := by
  simp [appealBy]
  omega

--@ 14744 14746 27951 | 拒绝日原证七十、八十日时，新窗分别增加十、零天；迟于三十日未作处理不等于拒绝 | 申请无决定时不启动第17.06(1)所指拒绝异议时钟，三十日系合理努力，另核初申收件时效
theorem reviewDates :
    let clocks := fun (received processing : Nat) (decided : Bool) =>
      (decide (received ≤ 30),decide (processing > 30),decided)
    overlapDays 70 (appealBy 20260303) - overlapDays 70 (appealBy 20250303) = 10 ∧
    overlapDays 80 (appealBy 20260303) = overlapDays 80 (appealBy 20250303) ∧
    clocks 30 50 false = (true,true,false) ∧ clocks 31 10 true = (false,false,true) := by decide

--@ 14746 27951 | 修后按新上位法审及时性及书面提交决定，旧规十日作筛查会遗漏十五日申诉 | 申诉本身不自动停止原决定，决定及申诉均在相应期间，既非过渡日也非特殊司法救济；书面只是可用方式
theorem boardReview :
  let procedure := fun (date elapsed : Nat) (hearing written : Bool) =>
    (decide (elapsed ≤ 10),decide (elapsed ≤ appealBy date) &&
      (hearing || (decide (date ≥ 20250701) && written)))
  procedure 20250303 9 false true = (true,false) ∧
  procedure 20260303 15 false true = (false,true) ∧ procedure 20260303 31 true true = (false,false) ∧
  procedure 20250303 10 true false = (true,true) := by decide

def stationRule (sameSiteBoth owner plate : Bool) := sameSiteBoth && owner && plate
def broader (sameSiteBoth owner plate placard : Bool) :=
  stationRule sameSiteBoth owner (plate || placard)

--@ 30812 14742 14743 27897 | 同址双制站，若将牌证权利等同延及加油，增加的仅是持有效悬牌但无专门号牌的车主驾驶者 | 固定持照经营者及有请求，本例仅残障号牌；同权解释待核，不将悬牌说成注册号牌
theorem placardExtension (both owner plate placard : Bool) :
    (broader both owner plate placard = true ∧ stationRule both owner plate = false) ↔
      both = true ∧ owner = true ∧ plate = false ∧ placard = true := by
  cases both <;> cases owner <;> cases plate <;> cases placard <;> decide

--@ 30812 14743 | 若其他有效权源已独立要求协助，则扩张号牌读法不再改变合并结论 | other是独立义务，非推定ADA恒适用，限加油协助，不含告示或其他合理便利
theorem federalOverlay (both owner plate placard other : Bool) :
    (stationRule both owner plate || other) = (broader both owner plate placard || other) ↔
      (both = true → owner = true → plate = false → placard = true → other = true) := by
  cases both <;> cases owner <;> cases plate <;> cases placard <;> cases other <;> decide

--@ 30812 | 混合站公告与有资格车主驾驶人取自助油义务分开，单自助站不凭此窄文肯定免协助 | 持照，站点按实际售油类别，同址，车号牌属所列两类，其他权源未算
theorem pumpNotice :
  let obligations := fun (full self owner hp dv : Bool) =>
    (full && self,stationRule (full && self) owner (hp || dv))
  obligations true true false true false = (true,false) ∧
  obligations false true true true false = (false,false) ∧
  obligations true true true false true = (true,true) ∧
  obligations true true true true false = (true,true) := by decide

--@ 14745 27897 | 车主准许不当使用可以撤销但非当然，本人车牌停车待遇与驾驶人驾权可由不同人承担 | 设自愿许可且本人不在场，驾驶者误用已认定，停车项已给听证机会；特别情形不套普通初次停期
theorem twoParties :
  let status := fun (improper first ordinary consent revoked : Bool) =>
    (improper,improper && consent,improper && first && ordinary && !revoked)
  status true true true true false = (true,true,true) ∧
  status true true false true true = (true,true,false) ∧
  status true true true false false = (true,false,true) ∧
  status false true true true false = (false,false,false) := by decide

--@ 14745 27897 | 任给一批待比较的停车与驾权案件，新旧合并完成时点全部相同恰在没有停驾较晚启动的案件 | 只量化已确定各处罚的普通首次案，计时同前，各案内部日期可不同
theorem allPairs (pool : Nat → Nat → Nat → Prop) :
    (∀ d p s, pool d p s → bothEnd (drivingEnd 20180629 d) p s =
        bothEnd (drivingEnd 20180702 d) p s) ↔
    ¬ ∃ d p s, pool d p s ∧ max p s < d := by
  constructor
  · rintro h ⟨d,p,s,inside,late⟩
    exact Nat.not_lt_of_le ((noJointChange d p s).mp (h d p s inside)) late
  · intro h d p s inside
    apply (noJointChange d p s).mpr
    exact Nat.le_of_not_gt (fun late => h ⟨d,p,s,inside,late⟩)

--@ 30774 30776 30781 | 寝具制造年证按七月到六月未尽期间计，每证申请及续证均交费，已有制造证免另领批发证 | 州内同一商号兼营批发，未涉法院命令，年内连续经营，按合法月日码
theorem beddingYear :
  let gate := fun (start now : Nat) (producer : Bool) =>
    let annual := decide (start < 701 ∧ now ≥ 701)
    (annual,!producer,if annual then 2 else 1)
  gate 630 701 true = (true,false,2) ∧ gate 701 1231 true = (false,false,1) ∧
  gate 615 630 false = (false,true,1) := by decide

--@ 30776 30780 | 州内证照两次违规须同十二月内相隔至少三十天，七席多数同意并经听证才可停或拒续至多六月 | 州外来货另可单次暂停或撤销；输入月限按日历另核，满编不缺席，权限并非处分必然
theorem beddingBoard :
  let authority := fun (outOfState hearing withinYear : Bool) (votes offenses gap : Nat) =>
    let common := hearing && decide (4 ≤ votes ∧ 1 ≤ offenses)
    (common && outOfState,common && !outOfState && withinYear && decide (2 ≤ offenses ∧ 30 ≤ gap))
  authority false true true 4 2 30 = (false,true) ∧ authority false true true 4 2 29 = (false,false) ∧
  authority true true false 4 1 0 = (true,false) ∧ authority false true true 3 2 90 = (false,false) ∧
  authority false true false 6 2 90 = (false,false) := by decide

--@ 30774 30777 30778 | 已交付、使用后退回的床垫再售须另有醒目标记与广告，原隐藏填充标签不代替返售告知 | 限卖方本人拟再售的普通床垫，返售项要求法定原文，原厂标签和其他卫生条件另核
theorem mattressReturn :
  let ok := fun (delivered used returned tag notice advertisement : Bool) =>
    tag && (!(delivered && used && returned) || (notice && advertisement))
  ok true true true true true false = false ∧ ok true true true true false true = false ∧
  ok true false true true false false = true ∧ ok true true true false true true = false ∧
  ok true true true true true true = true := by decide

--@ 30779 30782 | 购买二手填料不得来自无证消毒商；物品受污染且认定不能安全处理才有本款处置权，古董家具除外 | 限适用寝具或家具，证照不等于安全，后果为可扣押销毁停售而非必然
theorem usedFilling :
  let tests := fun (licensed antique contaminated salvageable : Bool) =>
    (!licensed,!antique && contaminated && !salvageable)
  tests true false true false = (false,true) ∧ tests false false true true = (true,false) ∧
  tests false true true false = (true,false) ∧ tests true false false false = (false,false) := by decide

--@ 30780 30783 | 检查法直接违法二十五至五百可并监，单独违反授权规则处规则所定百元以内 | 比较纯罚金的可处区间，规章设给定数额，一罪定罪，未加附加费
theorem furnishingFines :
  let award := fun (ruleOnly : Bool) (amount : Nat) =>
    if ruleOnly then decide (0 < amount ∧ amount ≤ 100) else decide (25 ≤ amount ∧ amount ≤ 500)
  award true 20 = true ∧ award false 20 = false ∧ award false 500 = true ∧
  award true 101 = false ∧ award false 501 = false := by decide

--@ 30784 | 零售皮毛用商名还须真名，染色及碎皮事实分别披露 | 固定真皮、卖家名称地址和永久材料标签合规
theorem furDisclosure :
  let compliant := fun (trade name dyed color pieces piecesNotice : Bool) =>
    (!trade || name) && (!dyed || color) && (!pieces || piecesNotice)
  compliant true false true true false false = false ∧ compliant false false false false true true = true ∧
  compliant false false true false true true = false ∧ compliant true true false false true false = false := by decide

--@ 30785 30786 | 一般进口货广告与非原创绘画广告对单纯媒介均排除，广告主另须法定字样，进口货逐项价签还须来源 | 固定列举进口鞋及专业画商各自广告，非原创包括未签名作品；不含邮轮
theorem dealerAds :
  let ads := fun (medium imported individual mark signed independent : Bool) =>
    (!medium && imported,!medium && imported && individual && !mark,!medium && !(signed && independent))
  ads true true false false false true = (false,false,false) ∧
  ads false true true false true true = (true,true,false) ∧
  ads false true true true false true = (true,false,true) ∧
  ads false false false false true false = (false,false,true) := by decide

--@ 30785 30786 | 非原创每画罚款上限与进口商品一次销售初再犯罚额不同 | 仅纯罚上限，进口商品一个违法行为；不合并他项
theorem advertisingLimits :
  let limits := fun (paintings : Nat) (repeatSale : Bool) => (100 * paintings,if repeatSale then 500 else 100)
  limits 2 false = (200,100) ∧ limits 2 true = (200,500) ∧ limits 5 true = (500,500) := by decide

--@ 30800 30803 30804 30805 | 松节油须标示并在销售时告知，油漆欺骗标签另禁，违法标示由经销者持有才触发初步证据 | 首项系混合品，标示满足法定尺寸；州警与地方警共同执法条只转引289，未排其他法
theorem paintEvidence :
  let review := fun (turpentine marked informed dealer : Bool) =>
    (if turpentine then !(marked && informed) else !marked,dealer && !marked,turpentine)
  review true true false true = (true,false,true) ∧ review true false true true = (true,true,true) ∧
  review false false true false = (true,false,false) ∧ review false true false true = (false,false,false) := by decide

--@ 30804 30806 30807 30808 | 涉误导油漆标签受害者书面投诉后有检查权，妨碍检查初犯上限五十、再犯百元，标签罪本身罚额另计 | 固定营业处、合法执行公务，金额为美元上限，不推无令状搜查当然合宪
theorem businessInspection :
  let fine := fun (aggrieved written blocked prior deceptive : Bool) =>
    (if aggrieved && written && blocked then (if prior then 100 else 50) else 0,
     if deceptive then 100 else 0)
  fine true true true false true = (50,100) ∧ fine true false true true true = (0,100) ∧
  fine true true true true false = (100,0) ∧ fine false true true false true = (0,100) := by decide

--@ 30809 30810 | 燃油零售营业人须各点领证且为业务所有人兼场地业主或承租者，自用车辆加油不单独触发 | 固定无其他零售，自用只看向车辆供油路径；书面申请缴费、张贴和年度更新另足
theorem serviceLicence :
  let gate := fun (ownFleet business land lease : Bool) (places licensed : Nat) =>
    let retail := !ownFleet
    (retail,!retail || (business && (land || lease) && decide (licensed = places)))
  gate true false false false 1 0 = (false,true) ∧ gate false true false true 2 1 = (true,false) ∧
  gate false true false true 2 2 = (true,true) ∧ gate false false true false 2 2 = (true,false) := by decide

--@ 30811 30813 30814 | 机上含税价须陈述含税并不得遮挡，其他广告亦须含税，普通油价维持至少二十四小时 | 单一标价普通销售，按牌价成交，无现金折扣等扩展问题，自助段落例外不移至第一段
theorem postedPrice :
  let ok := fun (included explains visible adTax : Bool) (hours : Nat) =>
    included && explains && visible && adTax && decide (24 ≤ hours)
  ok true true true true 24 = true ∧ ok true true true true 23 = false ∧ ok true true true false 24 = false ∧
  ok true false true true 24 = false ∧ ok true true false true 25 = false := by decide

--@ 30812 30814 | 自助设备由顾客操作才免归零，依法协助时若实际改由店员操作，按设备一律豁免的编码会漏判 | 固定非混合操作且店员实际完成全部供油；有请求不等于客观操作发生，机面单价上限另行适用
theorem assistedPump (selfPump customer reset : Bool) :
    let correct := (selfPump && customer) || reset
    let shortcut := selfPump || reset
    (shortcut = true ∧ correct = false) ↔
      selfPump = true ∧ customer = false ∧ reset = false := by
  cases selfPump <;> cases customer <;> cases reset <;> decide

--@ 30812 30814 30821 | 有号牌车主在混合站获店员自助机供油且未归零，首违五十；顾客自操免该项但不免高置单价 | 假定店员唯在295CC义务触发时应请求操作；一般站自助，单一机表违法，按295E末段特别罚不套295K普通罚
theorem employeeFuels :
  let fine := fun (both plate reset high prior : Bool) =>
    let customer := !(stationRule both true plate)
    if high || (!customer && !reset) then (if prior then 100 else 50) else 0
  fine true true false false false = 50 ∧ fine true false false false false = 0 ∧
  fine false true false true true = 100 ∧ fine true true true false true = 0 := by decide

--@ 30815 30816 30821 | 地上润滑油容器未显品牌或无品牌说明属通常违规，品牌下替换属G特别处罚 | 分案只比许可罚金下界和禁锢授权，违反G未设同一五十下界，排民事传票替代
theorem substitutedOil :
  let sanctions := fun (branded mark noBrand substitution : Bool) =>
    let ordinary := if branded then !mark else !noBrand
    (ordinary,branded && substitution)
  sanctions true true false true = (false,true) ∧ sanctions false false false false = (true,false) ∧
  sanctions true false true false = (true,false) ∧ sanctions false false true false = (false,false) := by decide

--@ 30818 30819 30820 | 法定授权可执行，监管机关口头要求同书面，规定记录保存一年 | 固定适用零售商和规定记录，按已满月对照保存与出示，满期仍持有不得拒绝
theorem fuelRecords :
  let required := fun (authorized oral written held : Bool) (age : Nat) =>
    (decide (age < 12),authorized && (oral || written) && held)
  required true true false true 11 = (true,true) ∧ required true false true true 13 = (false,true) ∧
  required false true true true 10 = (true,false) ∧ required true false false true 11 = (true,false) := by decide

--@ 30821 30822 | 持证者第二次定罪可停零售至三月，第三起十二月；持续违规的受害者禁令申请不以第二次定罪为门槛 | 限一般A至J范围，次数为定罪数，另判习惯、持续或重复事实，不算机面特别罚
theorem injunction :
  let response := fun (count : Nat) (continuing injured : Bool) =>
    (if count < 2 then 0 else if count = 2 then 3 else 12,continuing && injured)
  response 1 true true = (0,true) ∧ response 2 false true = (3,false) ∧
  response 3 true false = (12,false) ∧ response 4 true true = (12,true) := by decide

--@ 30809 30826 30828 30829 | 购入成本加归属营业成本后才判低价，竞争损害意图另需，清盘、善意跟价或法院指令有任一则排除 | 比较单次零售及美元罚款上限，成本及价同单位，排除法按相应销售类型
theorem belowCost :
  let ceiling := fun (fuel overhead price : Nat) (intent liquidation matching ordered : Bool) =>
    if price < fuel + overhead ∧ intent ∧ ¬ (liquidation ∨ matching ∨ ordered) then 1000 else 0
  ceiling 80 10 85 true false false false = 1000 ∧ ceiling 80 10 90 true false false false = 0 ∧
  ceiling 80 10 85 false false false false = 0 ∧ ceiling 80 10 85 true false true false = 0 ∧
  ceiling 80 10 85 true true false false = 0 ∧ ceiling 80 10 85 true false false true = 0 := by decide

--@ 30827 30826 30830 | 成本调查须独立及全体有提供与书面表态机会，不必每人同意；发现违法和零售商投诉才有本诉禁令路径 | 设一般公认会计法，调查证据资格与实际证明违法分开，非限受害者本人
theorem costSurvey :
  let paths := fun (independent allInvited opportunity _unanimity illegal retail : Bool) =>
    (independent && allInvited && opportunity,illegal && retail)
  paths true true true false true false = (true,false) ∧ paths true false true true true true = (false,true) ∧
  paths false true true true false true = (false,false) ∧ paths true true false false true true = (false,true) := by decide

--@ 30823 30824 30831 30832 | 两组优先条款均以适用冲突为前提，仅就他人适用被判无效不消灭本案；两组彼此真冲突不靠重复优先语解决 | 限A至O与P至W分别对州法的主张，设另一法可纳入对方且无本案无效，假想冲突非已发现
theorem priority :
  let invoke := fun (inScope conflict thisInvalid _otherInvalid : Bool) =>
    inScope && conflict && !thisInvalid
  let two := fun (a b conflict : Bool) => (invoke a conflict false true,invoke b conflict false true)
  two true true true = (true,true) ∧ two true false true = (true,false) ∧
  two true true false = (false,false) ∧ invoke true true true false = false := by decide

--@ 30760 30817 | 两种替代燃料资质均须两年续示，另订认证要求分别以可行且可取为条件 | 限各(6)到(7)，未借柴油标题改写(9)取暖字样，未推混合比例当前强制
theorem twoFuels :
  let rules := fun (heat diesel : Nat) (viableH desiredH viableD desiredD : Bool) =>
    (decide (heat ≤ 24 ∧ diesel ≤ 24),viableH && desiredH,viableD && desiredD)
  rules 24 24 true false true true = (true,false,true) ∧ rules 25 23 true true false true = (false,true,false) ∧
  rules 23 25 true true true false = (false,true,false) := by decide

--@ 30815 30816 30821 | 地上品牌信息遗漏走一般罚金，品牌下换油可走G禁锢，不能把普通罚金最低五十移植 | 仅各自纯罚金路径和禁锢可选性，普通路径另可能民事传票，无累犯
theorem typeSanctions :
  let allowed := fun (replacement : Bool) (dollars months : Nat) =>
    if replacement then decide ((1 ≤ dollars ∧ dollars ≤ 500 ∧ months = 0) ∨
      (dollars = 0 ∧ 1 ≤ months ∧ months ≤ 12))
    else decide (50 ≤ dollars ∧ dollars ≤ 500 ∧ months = 0)
  allowed true 25 0 = true ∧ allowed false 25 0 = false ∧
  allowed true 0 12 = true ∧ allowed true 500 12 = false ∧ allowed false 50 0 = true := by decide

--@ 30848 30849 30851 | 特定工商业非饮用制剂超百分之三才入许可路径，镇证限本镇，州证全州，许可人售予未满十六或不作合理调查仍违规 | 固定非注册药剂师，排除四类例外用品和单质，证在十二个月内有效，浓度为整数百分点
theorem dealerSale :
  let unlawful := fun (pct age : Nat) (town localSale state inquiry : Bool) =>
    decide (pct > 3) && (!(state || (town && localSale)) || decide (age < 16) || !inquiry)
  unlawful 3 15 false true false false = false ∧ unlawful 4 16 true true false true = false ∧
  unlawful 4 16 true false false true = true ∧ unlawful 4 15 false false true true = true ∧
  unlawful 4 17 true true false false = true := by decide

--@ 30850 30852 | 专门容器警示不合规罚金五十至二百，普通同组罪纯罚上限一百，普通刑条明示保留专门条 | 固定各一项，警示为规定大写字样或符合法规的替代标签，尺寸为八分之一英寸
theorem specialWarning :
  let punish := fun (wording alternate : Bool) (height : Nat) =>
    if alternate || (wording && decide (3 ≤ height ∧ height ≤ 12)) then (0,0) else (50,200)
  punish true false 3 = (0,0) ∧ punish true false 13 = (50,200) ∧
  punish false true 4 = (0,0) ∧ punish true false 2 = (50,200) ∧
  (100 : Nat) < (punish false false 8).2 := by decide

--@ 30853 | 供暖或烹饪油气二十加仑起须票，电子替代须设备能力与购者书面同意，卖方保留两月 | 限一般向购买者交付，无批量等替代，书面可电子，不推两月后允许销毁
theorem ticket :
  let ok := fun (gallons months : Nat) (paper capable consent : Bool) =>
    decide (gallons < 20) || ((paper || (capable && consent)) && decide (months ≥ 2))
  ok 19 0 false false false = true ∧ ok 20 2 false true false = false ∧ ok 20 2 false true true = true ∧
  ok 21 1 true false false = false ∧ ok 21 2 true false false = true := by decide

--@ 30854 30855 30856 30857 30860 | 所定义防冻品掺假与误标独立阻却初发书面许可，无检验或许可即售的纯罚每项一百至五百 | 固定成品用途、申请缴费；两组各取一项不合规，其他合规。罚针对J而非推定错误标签独立受M罚
theorem coolingPermit :
  let process := fun (purpose substandard misleading tested permit : Bool) (offers : Nat) =>
    let initial := purpose && tested && !substandard && !misleading
    let count := if purpose && !(tested && permit) then offers else 0
    (initial,100 * count,500 * count)
  process true true false true false 2 = (false,200,1000) ∧
  process true false true true false 1 = (false,100,500) ∧
  process true false false true true 3 = (true,0,0) ∧
  process false true true false false 4 = (false,0,0) := by decide

--@ 30857 30858 30859 | 防冻品改品牌查明即通知并取消许可，机关样品来源限州内库存或拟在本州销售，规则权及于K执法 | 仅分权限范围，不涉及检测流程，取消限拟售品；新规授权不等于已颁布
theorem licensedBrand :
  let review := fun (stock destined changed needed : Bool) =>
    (stock || destined,destined && changed,needed && (stock || destined))
  review true false true true = (true,false,true) ∧ review false true true false = (true,true,false) ∧
  review false false true true = (false,false,false) ∧ review false true false true = (true,false,true) := by decide

--@ 30863 | 按重量销售掺入外物还须欺诈或加害意图，第三次起改定额五十并监一至三月 | 前两次返回罚款上限，第三次起返回固定额及最低、最高月数，仅主刑
theorem foreignPacking :
  let penalty := fun (weight fraud harm : Bool) (prior : Nat) =>
    if weight && (fraud || harm) then if prior = 0 then (100,0,0) else
      if prior = 1 then (200,0,0) else (50,1,3) else (0,0,0)
  penalty true false true 0 = (100,0,0) ∧ penalty true true false 1 = (200,0,0) ∧
  penalty true true true 2 = (50,1,3) ∧ penalty true false false 3 = (0,0,0) := by decide

--@ 31249 31250 31251 31316 | 临床温度计办公标准收到及至少每六月对照州标准；受检物还须规格和容差符合才发正确证明 | 固定法定州基准备妥、受检在州经销商持有；不合格者有不得售用保证可退还，非确定退还
theorem comparisonStandard :
  let review := fun (receipt : Bool) (months : Nat) (standard specification guarantee : Bool) =>
    let correct := standard && specification
    (receipt || decide (months ≥ 6),correct,!correct && guarantee)
  review true 0 true false true = (true,false,true) ∧ review false 6 false true false = (true,false,false) ∧
  review false 5 true true true = (false,true,false) := by decide

--@ 31252 31253 | 温度计须厂名、首字母或商标，未正确封检的按个罚上限与违反规章上限分列 | 固定均已出售，第一输出身份合规，第二为未获任何法定证明的个数所定上限，第三为另项规则单违
theorem thermometerMark :
  let review := fun (name initials trademark breach : Bool) (uncertified : Nat) =>
    (name || initials || trademark,10 * uncertified,if breach then 50 else 0)
  review false true false true 0 = (true,0,50) ∧ review false false true false 6 = (true,60,0) ∧
  review false false false true 2 = (false,20,50) := by decide

--@ 31254 31255 | 润滑油玻璃容器限四种容量，与按二进制分量或整加仑倍数的奶瓶不同 | 盎司为液量，奶瓶仅取整数液盎司；一加仑128液盎司，非重量常衡盎司
theorem liquidGlass :
  let sizes := fun (oz : Nat) =>
    (decide (oz = 128 ∨ oz = 64 ∨ oz = 32 ∨ oz = 16),
      decide (0 < oz ∧ (oz % 128 = 0 ∨ oz = 64 ∨ oz = 32 ∨ oz = 16 ∨ oz = 8 ∨ oz = 4 ∨ oz = 2 ∨ oz = 1)))
  sizes 8 = (false,true) ∧ sizes 48 = (false,false) ∧ sizes 256 = (false,true) ∧ sizes 16 = (true,true) := by decide

--@ 31255 31256 31257 31300 | 六罗未封奶玻璃瓶通知即须到指定适地封印，原封玻璃瓶通常可续用，纸纤维瓶复用罚款上限二十五 | 每罗按144只，仅第51条批量路径；纸瓶固定列表容量、已盖章且再装食品
theorem disposableBottle :
  let service := fun (glass notified onceUsed : Bool) (unsealed : Nat) =>
    (glass && notified && decide (6 * 144 ≤ unsealed),if !glass && onceUsed then 25 else 0)
  service true true true 863 = (false,0) ∧ service true true false 864 = (true,0) ∧
  service true false true 865 = (false,0) ∧ service false true true 864 = (false,25) := by decide

--@ 31258 31259 | 批发奶罐须液夸脱容量标记并封印，销售按罐与使用按行为分列罚额 | 美元上限，排民事传票替代，使用行为和所售均为同类瑕疵
theorem wholesaleJars :
  let exposure := fun (marked stamped : Bool) (sold uses : Nat) =>
    if marked && stamped then (0,0) else (10 * sold,10 * uses)
  exposure true false 5 2 = (50,20) ∧ exposure false true 1 4 = (10,40) ∧
  exposure true true 3 2 = (0,0) := by decide

--@ 31260 | 一吨为二十英担即二千常衡磅，与金衡磅比保持7000比5760 | 比较同重所需金衡磅数，交叉相乘，无四舍五入
theorem scaleWeights (tons troy : Nat) :
    20 * 100 * tons * 7000 = troy * 5760 ↔
      tons * 21875 = troy * 9 := by omega

--@ 31261 31262 31264 | 冷冻甜品量器原封状态不变免重封但至少半年检查并留档，投诉另引强制测试 | 固定继续原用途且原合法封印，检查间隔按整月，投诉并非唯一权限
theorem dessertMeasures :
  let review := fun (same : Bool) (months : Nat) (complaint : Bool) =>
    (same,decide (months ≥ 6),complaint)
  review true 6 false = (true,true,false) ∧ review true 3 true = (true,false,true) ∧
  review false 7 true = (false,true,true) := by decide

--@ 31263 31264 31265 | 黏稠商品纸盒允许二点五及三点五加仑但非一点五；投诉测试后违法须扣押立案，非法容量标记另可罚 | 仅至少一加仑，按半加仑整数，实际与声称量相同。形状及指定商品另合规，罚额美元上限排传票
theorem carton :
  let review := fun (halfGallons : Nat) (complaint authorized : Bool) =>
    let allowed := decide (halfGallons % 2 = 0 ∨ halfGallons = 5 ∨ halfGallons = 7)
    (allowed,complaint && (!allowed || !authorized),if allowed && authorized then 0 else 50)
  review 3 true true = (false,true,50) ∧ review 5 true true = (true,false,0) ∧
  review 7 true false = (true,true,50) ∧ review 8 false true = (true,false,0) := by decide

--@ 31266 31267 31304 | 报废或虚假量器违法使用意图的持有与一般不合规量器持有可同时触及两段，持有的初步证据不作不可反驳推定 | 已证报废且不合规、或仅未封印，两款分别的罚金上限，排传票，非罚额相加
theorem condemned :
  let rules := fun (bad unsealed intent : Bool) =>
    (bad || unsealed,if bad && intent then 50 else 0,if (bad || unsealed) && intent then 500 else 0)
  rules true false true = (true,50,500) ∧ rules false true true = (true,0,500) ∧
  rules true true false = (true,0,0) ∧ rules false false true = (false,0,0) := by decide

--@ 31268 31269 | 未封印可招致至多二十没收不当然排除诚信且买方无害时追讨市价 | 固定卖方提供且售出，未宣誓或未获授权另一路不计，金额非判决结果
theorem recovery :
  let remedies := fun (unsealed good harmed : Bool) =>
    (if unsealed then 20 else 0,unsealed && good && !harmed)
  remedies true true false = (20,true) ∧ remedies true false false = (20,false) ∧
  remedies true true true = (20,false) ∧ remedies false true false = (0,false) := by decide

--@ 31270 31271 | 气态销售表计制造商书面承诺并获授权者可封，液态销售由副主任或辖下检查员处置，申请构造审查另计 | 气态与液态为两类专用计量表，非家用液体表，另有当地封印路径
theorem gasMeters :
  let paths := fun (vapor written approved request : Bool) =>
    (vapor && written && approved,!vapor,request)
  paths true true true false = (true,false,false) ∧ paths true false true true = (false,false,true) ∧
  paths false true true true = (false,true,true) := by decide

--@ 31278 31279 31280 | 小镇州查、过五千未达两万三选一、过两万镇必任三条具体门槛的唯一漏点是两万 | 限镇，统一使用上次联邦普查整数人口，不测市长限定语作用域，不排其他权限
theorem townBoundary (population : Nat) :
    (¬ (population ≤ 5000 ∨ (5000 < population ∧ population < 20000) ∨
      20000 < population)) ↔ population = 20000 := by omega

--@ 31278 31280 | 若系统误将小镇年度检验与中镇选择合同的转引码交换，逐镇只看有一种路径会漏掉对象错误 | 固定人口小于二万，比较来源门槛而非服务是否实际可得
theorem wrongReference (population : Nat) (bound : population < 20000) :
    let small := decide (population ≤ 5000)
    let middle := decide (5000 < population ∧ population < 20000)
    (small || middle) = (middle || small) ∧
      (small,middle) ≠ (middle,small) := by
  by_cases h : population ≤ 5000
  · have z : ¬ 5000 < population := by omega
    simp [h,z]
  · have z : 5000 < population := by omega
    simp [h,z,bound]

--@ 31280 31281 31282 | 两镇可合区一员一套标准，合区并不免投诉调查认定不足和通知六十日未改善后的接管 | 同意且各属可选择中镇，不足三支任一；改善须主管满意，接管后另可收费
theorem takeOver :
  let order := fun (towns : Nat) (agreed complaint investigated unnamed missing gross found improved : Bool) (days : Nat) =>
    let district := agreed && decide (towns ≥ 2)
    let notify := district && complaint && investigated && (unnamed || missing || gross) && found
    (district,notify,notify && !improved && decide (days > 60))
  order 2 true true true false true false true false 61 = (true,true,true) ∧
  order 2 true true true false false true true true 61 = (true,true,false) ∧
  order 3 true true true true false false true false 59 = (true,true,false) ∧
  order 1 true true true true false false true false 90 = (false,false,false) := by decide

--@ 31279 31280 31281 | 大镇、中镇委任与合区人员考试豁免不及继续教育，普通一年与生效日在岗过渡两年分开 | 以届期已过检查，未取证可构成解职原因，不推自动离职；合区发证者为主任
theorem certification :
  let fail := fun (exam incumbent certificate education : Bool) (months : Nat) =>
    (!exam && !certificate && decide (months > if incumbent then 24 else 12),!education)
  fail true false false false 25 = (false,true) ∧ fail false true false true 13 = (false,false) ∧
  fail false false false true 13 = (true,false) ∧ fail false true false false 25 = (true,true) := by decide

--@ 31283 31309 31310 | 本地与州年度报告均列扫描检验结果，本地漏报还丧失保留罚单收入资格 | 固定存在结果，本地期限按一月通常窗口，州级收件人均齐，其他必载项另足
theorem municipalReturns :
  let report := fun (localFiled january scanners divisionStats : Bool) =>
    (localFiled && january && scanners,divisionStats)
  report true true false true = (false,true) ∧ report true false true true = (false,true) ∧
  report true true true false = (true,false) := by decide

--@ 31273 31286 31298 31313 31314 | 州标准五年内对照、替代物同形同尺寸须标面额；镇标准失毁须补，疏失另没收五百 | 固定新设镇由州配整套，镇内保管，非故意损坏，检查时间按整年
theorem stateCustody :
  let audit := fun (years : Nat) (same marked lost negligent completeSet : Bool) =>
    (decide (years ≤ 5) && same && marked,completeSet && !lost,if lost && negligent then 500 else 0)
  audit 5 true true true false true = (true,false,0) ∧ audit 6 true true true true true = (false,false,500) ∧
  audit 3 false true false false true = (false,true,0) ∧ audit 5 true false false false false = (false,false,0) := by decide

--@ 31275 31276 31284 31285 31287 | 非合区镇取标准及章要具领，药衡副套申请后配给并应检验，符合标准的副本可用于营业处检定 | 实为同一镇的年度履行，章须获准，申请人系检定员，非申请亦有维护义务
theorem duplicates :
  let status := fun (sealOk receipt request supplied tested conforms : Bool) =>
    (sealOk && receipt,!request || (supplied && tested),supplied && conforms)
  status true true true true false true = (true,false,true) ∧ status false true false false false false = (false,true,false) ∧
  status true false true true true false = (false,true,false) := by decide

--@ 31277 31278 | 州机构物资收支设备年度检测不看人口，请求须书面委任在职特别副手，小镇交易设备另有州检 | 非同台，州机构测定后书面报告另足，人口上次联邦普查
theorem stateChecks :
  let duties := fun (supplies sales requested : Bool) (population : Nat) =>
    (supplies,supplies && requested,sales && decide (population ≤ 5000))
  duties true true true 5001 = (true,true,false) ∧ duties false true false 5000 = (false,false,true) ∧
  duties true false false 4999 = (true,false,false) := by decide

--@ 31248 31288 31289 31291 31297 | 量器一般年告后未依告送检须营业时到场，皮革交易设备须当地半年查，不便移动另有年度上门 | 属商业量器，排织机时钟特殊途径；半年仅最小频率，不合并两类来访计次
theorem townVisit :
  let program := fun (notified ignored leather fixedDevice : Bool) =>
    (notified && ignored,if leather then 2 else 1,fixedDevice)
  program true true true false = (true,2,false) ∧ program true false false true = (false,1,true) ∧
  program false true true true = (false,2,true) := by decide

--@ 31248 31290 31292 | 计价秤和运输计价设备都要同时验证量值与价格，出租车经营者不遵规另罚 | 固定属于定义且有适用规则，金额美元，民事传票为替代
theorem meteredFare :
  let outcome := fun (measure price taxi violation : Bool) =>
    (measure && price,if taxi && violation then 100 else 0)
  outcome true false true true = (false,100) ∧ outcome false true false true = (false,0) ∧
  outcome true true true false = (true,0) := by decide

--@ 31293 31294 | 旧散装奶罐重装须新主且异址才按初装；请求重新校准另须办理收费上限十五 | 初装性质和第46条一般申请测试权分开，仅取罐体积校验用途，每加仑八点六磅供制表
theorem milkTank :
  let rules := fun (newOwner newSite request : Bool) (gallons : Nat) =>
    (newOwner && newSite,request,if request then 15 else 0,86*gallons)
  rules true false true 10 = (false,true,15,860) ∧ rules false true false 5 = (false,false,0,430) ∧
  rules true true false 20 = (true,false,0,1720) := by decide

--@ 31295 31296 | 药衡通常每年试封，原封刻度玻璃量器状态不变免重封但未当然免测试，未测试者纯罚五至五十 | 固定经营时使用且属销售分配，检测和重封分开，不推判处
theorem pharmacyMeasure :
  let duties := fun (glass sealed same tested : Bool) =>
    (!(glass && sealed && same),if tested then (0,0) else (5,50))
  duties true true true false = (false,(5,50)) ∧ duties true true false true = (true,(0,0)) ∧
  duties false true true false = (true,(5,50)) := by decide

--@ 31299 31301 31302 | 使用人请求可随时测试，另有合理原因即须现场测试，失准且不易调须禁用，过小可给证明不替代合格 | 固定商售器具，证明分支只取合格且无法通常盖章
theorem outOfTolerance :
  let inspect := fun (request belief good adjustable tiny : Bool) =>
    let tested := request || belief
    (belief,tested && !good && !adjustable,tested && tiny && good)
  inspect true false false false true = (false,true,false) ∧ inspect false true true false true = (true,false,true) ∧
  inspect false true false true false = (true,false,false) := by decide

--@ 31303 31304 | 封印案件必要证物与未依法封检的扣押依据不同，销毁仍要法院命令 | 独立依据比较，不裁令状合宪或最终没收
theorem evidenceReturn :
  let orders := fun (evidence defective unsealed court : Bool) =>
    (evidence,defective || unsealed,(defective || unsealed) && court)
  orders true false false true = (true,false,false) ∧ orders false true false false = (false,true,false) ∧
  orders true false true true = (true,true,true) := by decide

--@ 31305 | 秤检费三段的to两头均含时恰在一千和五千两处重叠 | 无地方另订，仅100至10000磅及第b到d项，假设闭区间，不据以收两份
theorem scaleOverlap (pounds : Nat) :
  let high := 5000 ≤ pounds ∧ pounds ≤ 10000
  let middle := 1000 ≤ pounds ∧ pounds ≤ 5000
  let low := 100 ≤ pounds ∧ pounds ≤ 1000
  ((high ∧ middle) ∨ (middle ∧ low) ∨ (high ∧ low)) ↔ pounds = 1000 ∨ pounds = 5000 := by
  dsimp
  omega

--@ 31306 31307 31308 | 现场食品称量和收银总数须可见；预包装禽鱼缺计价秤或拒绝应请求复称另触发 | 固定三项零售活动，非罐头，禽鱼场外包装且标净量才排除；前两项各定50，复称或设备项最低100，另可传票
theorem shoppers :
  let liability := fun (concealed till offSite net scale asked refused : Bool) =>
    (if concealed then 50 else 0,if till then 50 else 0,
    if !(offSite && net) && (!scale || (asked && refused)) then 100 else 0)
  liability true false true true false true true = (50,0,0) ∧
  liability false true true false false false false = (0,50,100) ∧
  liability false false false true true true true = (0,0,100) ∧
  liability true true false false true false true = (50,50,0) := by decide

--@ 31309 | 自动结账二十四个月周期门槛三台，投诉不问台数；扫描器停机两项免责各自成立且不替其他误价免责 | 仅设备停机或商品误价，书面维修请求须在检查前且向获授权者、能向检查员证明；数字为第几次失败检查
theorem scanner :
  let audit := fun (registers failure : Nat) (complaint exemptPurpose repair wrong : Bool) =>
    let penalized := wrong || (exemptPurpose && !repair)
    (decide (3 ≤ registers),complaint,
      if !penalized then 0 else if failure = 1 then 200 else if failure = 2 then 500 else 1000)
  audit 2 1 true false false false = (false,true,0) ∧ audit 3 2 false true true false = (true,false,0) ∧
  audit 2 3 true false true true = (false,true,1000) ∧ audit 3 1 false true false false = (true,false,200) ∧
  audit 4 2 true true false false = (true,true,500) := by decide

--@ 31309 | 另按每误扫商品二百的可发传票总额第十三件起达二千五封顶 | 元，限每次检验，未断言与按次失败罚款必然相加
theorem scannerCap (errors : Nat) :
  min 2500 (200 * errors) = 2500 ↔ 13 ≤ errors := by omega

--@ 31315 31248 | 振动杆秤所有秤梁和游砣均须年度试验、验证及封印，遗漏一件即不满足 | 商用，统计已满足全三项的部件数，无重复
theorem beamSets (beams poises validB validP : Nat) (hb : validB ≤ beams) (hp : validP ≤ poises) :
    validB + validP = beams + poises ↔ validB = beams ∧ validP = poises := by omega

--@ 31041 31065 31066 31070 | 乳品店如未获豁免，特别证期三十六月与一般十二月不同，续期到届满尚有十五日即享待决持续营业 | 固定须领证、已缴年度费用、各营业处展示，续期未决；豁免由机关另作，不由采购来源自动产生
theorem milkExpiry :
  let renewal := fun (store licensedOnly safe ordered : Bool) (lead : Nat) =>
    let exempt := store && licensedOnly && safe && ordered
    (exempt,if exempt then 0 else if store then 36 else 12,!exempt && decide (15 ≤ lead))
  renewal true true true false 15 = (false,36,true) ∧ renewal true true true true 15 = (true,0,false) ∧
  renewal false true true false 14 = (false,12,false) ∧ renewal true false true false 14 = (false,36,false) := by decide

--@ 31041 31065 31048 | 餐馆仅店内饮用且不收生产者奶可排出经销商；公助机构招标公告即报且十日内报决标，专门申请另要全公费及二十夸脱 | 分别核餐馆和学校；固定学校从生产者收每罐容量并在校处理供校内食用，同日发邀和申报，无别项例外
theorem institution :
  let casesOf := fun (onSite direct supported full : Bool) (quarts days : Nat) =>
    (onSite && !direct,supported && full && decide (quarts ≥ 20),supported && decide (days > 10))
  casesOf true false true false 20 11 = (true,false,true) ∧ casesOf true true true true 19 10 = (false,false,false) ∧
  casesOf false false true true 20 10 = (false,true,false) := by decide

--@ 31042 31043 31044 | 奶价一般调查听证并考虑双方合理回报，特别批零定价请愿的四分之一签名须经初始及听证后复核 | 初始前许可年四月，第二阶段可改更具代表月份；其余主张核准，程序通过不等于特定价格合法
theorem producerPetition :
  let enough := fun (apr total next revised : Nat) (hearing returns : Bool) =>
    let ordinary := hearing && returns
    (ordinary,ordinary && decide (total ≤ 4 * apr ∧ revised ≤ 4 * next))
  enough 10 40 10 41 true true = (true,false) ∧ enough 10 41 11 41 true true = (true,false) ∧
  enough 10 40 11 41 true true = (true,true) ∧ enough 10 40 11 41 true false = (false,false) := by decide

--@ 31043 31045 31047 31059 | 本地有效定价令下少付差额可诉，低价合约并非抗辩；联邦令抵触范围内不能直接援用本章 | 单一州内收购转售，数字为该批总额，同地同类，律师费诉费不计，排除其他请求权
theorem shortMilk :
  let claim := fun (floor paid : Nat) (applies conflict _agreed written : Bool) =>
    let breach := applies && !conflict && decide (paid < floor)
    (breach,if breach then floor-paid else 0,breach && written)
  claim 120 100 true false true true = (true,20,true) ∧ claim 120 100 true true true true = (false,0,false) ∧
  claim 120 120 true false false true = (false,0,false) ∧ claim 120 100 true false false false = (true,20,false) := by decide

--@ 31046 31052 31064 | 主管监督下局长执法不当然等于传唤权，指定核账限合理时间，主持宣誓另有局长资格 | 局长本人，主管指手握传唤权的委员，州内营业相关账簿、证人与听证已满足
theorem dairyOversight :
  let powers := fun (chief commissioner designated reasonable : Bool) =>
    (chief || commissioner,commissioner,(commissioner || designated) && reasonable)
  powers true false true true = (true,false,true) ∧ powers true false false true = (true,false,false) ∧
  powers false true true false = (true,true,false) := by decide

--@ 31050 31051 31053 31054 | 一般命令先七日听证通知，公布至生效三日，依法公告备案亦不授予公共卫生规则权 | 期间净日数已排周日节日，固定听证调查完成、所有指定邮寄张贴和新闻手续另核
theorem generalMilk :
  let ok := fun (prior effect : Nat) (advert filed health : Bool) =>
    decide (7 ≤ prior ∧ 3 ≤ effect) && advert && filed && !health
  ok 7 3 true true false = true ∧ ok 6 4 true true false = false ∧ ok 7 2 true true false = false ∧
  ok 8 4 true true true = false ∧ ok 8 4 true false false = false ∧ ok 8 4 false true false = false := by decide

--@ 31050 31051 31067 31068 | 一般撤证的个别听证提前三日，违反条件的取消可经通知不听证，两者收到处分通知均应即交证 | 个别例外优先的读法，不涉及既往拒证例外；实体事由成立，处分生效送达另足
theorem revocation :
  let process := fun (conditionalBreach notice hearing : Bool) (lead : Nat) =>
    notice && (conditionalBreach || (hearing && decide (lead ≥ 3)))
  process true true false 0 = true ∧ process false true false 4 = false ∧
  process false true true 2 = false ∧ process false true true 3 = true ∧ process true false true 5 = false := by decide

--@ 31056 31068 | 撤证听证令送达后二十日申请司法审查，机关前未提出的异议另不审 | 固定当事人受损，全文记录与副本送达另足，未推停止执行
theorem reviewObjection :
  let review := fun (afterService : Nat) (raised : Bool) =>
    (decide (afterService ≤ 20),raised && decide (afterService ≤ 20))
  review 20 false = (true,false) ∧ review 20 true = (true,true) ∧ review 21 true = (false,false) := by decide

--@ 31057 31058 | 职务范围内代理违反有效奶令并归于本人及雇主，持续逐日可罚，投诉后调查与诉讼裁量分开 | 固定确有一般违规，罚款为雇主单项美元总上限，非自动累计
theorem dealerLiability :
  let paths := fun (scope complaint : Bool) (days : Nat) =>
    (scope,if scope then 100 * days else 0,complaint)
  paths true true 3 = (true,300,true) ∧ paths true false 1 = (true,100,false) ∧
  paths false true 3 = (false,0,true) := by decide

--@ 31059 31060 31062 | 跨州共同奶令权限要求混合来源和公益及章旨，其他情形被判无效不波及，联邦抵触另排 | 固定已调查听证及法定同意，非对跨州征费合宪性的判断
theorem sharedMilkMarket :
  let rule := fun (inside outside benefit purpose federal _elsewhere : Bool) =>
    inside && outside && benefit && purpose && !federal
  rule true true true true false true = true ∧ rule false true true true false false = false ∧
  rule true true false true false true = false ∧ rule true true true true true false = false := by decide

--@ 31071 31074 31075 | 儿童用品禁售与额外标签导致的误标为两条路径，功能性法定豁免另核不当然豁免标签 | 固定属儿童用危险物，功能性项表示已获符合全部条件的豁免，额外规则有效并适用，排除其他例外
theorem childrenGoods :
  let barred := fun (intrinsic exempt added conforms : Bool) =>
    (intrinsic && !exempt) || (added && !conforms)
  barred true true true false = true ∧ barred true false false true = true ∧
  barred true true true true = false ∧ barred false false true false = true := by decide

--@ 31077 31081 | 有相当原因即须作扣留标记，移离陈列不等于可离场，监督销毁与公开危险信息分开 | 固定已扣留、无另准，后者为可能健康风险下的裁量
theorem embargo :
  let powers := fun (offSite destroy supervised danger : Bool) =>
    (!offSite && (!destroy || supervised),danger)
  powers true false false true = (false,true) ∧ powers false true false false = (false,false) ∧
  powers false true true false = (true,false) ∧ powers false false false true = (true,true) := by decide

--@ 31078 31079 | 营业处检查和向承运人查阅复制记录均需法定令状与合理时间，后者还要指定人员请求，刑事证据另有程序 | 仅该章两项授权门槛，抽样分析程序按第94章188及189条是否满足作为外部事实
theorem inspectionPowers :
  let paths := fun (warrant reasonable request protocol : Bool) =>
    let access := warrant && reasonable
    (access,access && request,access && protocol)
  paths true true false true = (true,false,true) ∧ paths true true true false = (true,true,false) ∧
  paths false true true true = (false,false,false) := by decide

--@ 31075 31080 | 后来列禁也触发零售退货退款及合理必要运费，不能倒推销售时已禁 | 单一零售退还、现行禁物，原售未误标且无其他瑕疵；不计批发链
theorem laterBan :
  let retail := fun (bannedThen returned : Bool) (price charge : Nat) =>
    (bannedThen,if returned then price + charge else 0)
  retail false true 35 4 = (false,39) ∧ retail true true 35 4 = (true,39) ∧
  retail false false 35 4 = (false,0) := by decide

--@ 31176 31177 | 同商标仅规格描述不同不一定新品牌族，参与厂商全年声明四月底并在族增改前三十日补报 | 已按定义同族，是否变更为另核事实，收件人双送、声明齐全
theorem familyFiling :
  let valid := fun (date lead : Nat) (supplemented modified : Bool) =>
    decide (date ≤ 430) && (!modified || (supplemented && decide (lead ≥ 30)))
  valid 430 0 false false = true ∧ valid 501 35 true true = false ∧
  valid 430 29 true true = false ∧ valid 420 30 true true = true := by decide

--@ 31177 31178 | 未本地登记的州外非参与厂商失去州内代理后推定州务卿代收不补目录资格，主动终止须提前三十和五日 | 州内有售，现有代理由厂商终止，持续服务和双时限均测
theorem processAgent :
  let gate := fun (notice proof : Nat) (continuous : Bool) =>
    (!continuous,continuous && decide (notice ≥ 30 ∧ proof ≥ 5))
  gate 30 5 true = (false,true) ∧ gate 30 4 true = (false,false) ∧ gate 29 5 true = (false,false) ∧
  gate 35 7 false = (true,false) := by decide

--@ 31177 31179 31180 | 印花人季后20日与非参与记录五年，目录外贴印另按件；单案可罚较高者为五倍或五千 | 无额外报告要求，单次违反零售价值给定，不将贴印和销售自动叠加
theorem stamps :
  let review := fun (day years price : Nat) (company family : Bool) =>
    (decide (day ≤ 20 ∧ 5 ≤ years),if company && family then 0 else max (5*price) 5000)
  review 20 5 999 true false = (true,5000) ∧ review 21 6 1100 false true = (false,5500) ∧
  review 15 4 999 true true = (false,0) := by decide

--@ 32133 | 患者为社保或按需福利申请、上诉索病历有文件时免收费且三十日内给，心理治疗摘要不排指定人获全文 | 固定本人索全部且合理认定全文有害，第二位治疗者已指定或律师获同意；缺文件不反推收费权
theorem patientFiles :
  let requests := fun (social means documented counsel consent therapist : Bool) (days : Nat) =>
    let benefits := social || means
    (benefits && documented,benefits && decide (30 < days),(counsel && consent) || therapist)
  requests true false true true false false 30 = (true,false,false) ∧
  requests false true true false false true 31 = (true,true,true) ∧
  requests false false false true true false 45 = (false,false,true) := by decide

--@ 32134 32138 32143 | 医院调剂例外不消灭门诊处方表格要求，零售不免，互换记录从最后一笔至少一年 | 限不同适用处方的法律事务；同一地点非医院零售混合体，不涉及用药选择
theorem pharmacyScope :
  let rules := fun (hospital outpatient retail : Bool) (months : Nat) =>
    (retail || !hospital || outpatient,retail || !hospital,decide (months < 12))
  rules true true false 11 = (true,false,true) ∧ rules true false false 12 = (false,false,false) ∧
  rules false false true 13 = (true,true,false) := by decide

--@ 32159 | 公共急救计划善意参与的免责排重大过失及故意或恣意，服务者另须在培训范围且有表面必要 | 对比服务者与机构，已具定义资格且责任与参与有因果关系，免责失败不推过失
theorem aidProtection :
  let immune := fun (good gross willful trained apparent : Bool) =>
    let core := good && !gross && !willful
    (core && trained && apparent,core)
  immune true false false true true = (true,true) ∧ immune true false false false true = (false,true) ∧
  immune true true false true true = (false,false) ∧ immune true false true true true = (false,false) := by decide

--@ 32250 32251 32253 | 助听器租赁亦属销售，捐赠银行及批发排除；执业资格可本州听力师或有监督注册学徒，维修另排 | 2000年7月1日后，销售定义与执业活动分别测试，维修者不自称专家
theorem hearingScope :
  let check := fun (bank wholesale repair specialist audiologist trainee supervision : Bool) =>
    (!bank && !wholesale,!repair && !(specialist || audiologist || (trainee && supervision)))
  check false false false false false true true = (true,false) ∧
  check true false false false true false false = (false,false) ∧
  check false true true false false false false = (false,false) ∧
  check false false false false false true false = (true,true) := by decide

--@ 32251 32252 | 外地同等执照可仅免197(f)(4)即满十二月学徒及证书或考试，不免年龄学历品格缴费 | 区分可免与已准免，外国省也可纳入，教育品格费用已足，非过渡群体
theorem crossBorder :
  let ready := fun (age months : Nat) (waived cert exam : Bool) =>
    decide (age ≥ 18) && (waived || (decide (months ≥ 12) && (cert || exam)))
  ready 17 0 true false false = false ∧ ready 18 0 true false false = true ∧
  ready 18 12 false false true = true ∧ ready 18 11 false true true = false := by decide

--@ 32253 32254 32259 | 学徒三试不过后再考由委员会裁量，虚假续证处分须分清全体过半及听证的单项五千上限 | 已认定每项违反，处分仅取第200(a)路径，学徒考试与专家续证分案
theorem hearingBoard :
  let process := fun (fails votes seats counts : Nat) (fraud hearing : Bool) =>
    (decide (fails ≥ 3),if fraud && hearing && decide (2 * votes > seats) then 5000 * counts else 0)
  process 3 4 7 2 true true = (true,10000) ∧ process 2 3 7 1 true true = (false,0) ∧
  process 4 4 7 1 true false = (true,0) := by decide

--@ 32260 32261 32262 32263 | 营养师考试资格的实习九百小时或学位后有偿经历等可替代，过考后须两年内申请 | 限专业学士，非其他认可同等路径，品格年龄及委员会审查认可齐备，满期按月
theorem dietExam :
  let route := fun (hours years months : Nat) (approved : Bool) =>
    let experience := decide (900 ≤ hours ∨ 3 ≤ years)
    (experience && approved,experience && approved && decide (months ≤ 24))
  route 899 2 12 true = (false,false) ∧ route 900 0 25 true = (true,false) ∧
  route 0 3 24 true = (true,true) ∧ route 920 3 12 false = (false,false) := by decide

--@ 32264 32265 32268 | 受监督且标明学生可学习，不得冒称持证；欺骗尝试另有纪律权，服务邀约时无照不能事后取照补追酬 | 在认可学校符合规范，冒称路径与许可申请分列，仅本条民事追酬障碍
theorem studentTitle :
  let checks := fun (student supervised claimed validAtOffer _licensedNow fraud : Bool) =>
    (student && supervised && !claimed,claimed && !validAtOffer,fraud)
  checks true true false false false false = (true,false,false) ∧
  checks true true true false true true = (false,true,true) ∧ checks false false true true true false = (false,false,false) := by decide

--@ 32266 32251 | 营养师首续取严格超过两年后的生日；助听器专家首证取严格超过两年的下一奇数年四月一日 | 2025年4月1日发证且同日生日，整日码，二者均排恰满24月
theorem anniversary :
    let issuePlus := 20270401
    let next := fun (date : Nat) => decide (date > issuePlus)
    (next 20270401,next 20280401,next 20290401) = (false,true,true) ∧
    (List.filter next [20270401,20280401,20290401]).head? = some 20280401 ∧
    (List.filter next [20270401,20290401]).head? = some 20290401 := by decide

--@ 32253 32254 32262 32263 32267 | 营养师互认所印198及199指向助听器学徒、专业纪律；改取203及204的假想标准与原指向相异条件 | 两套合理同等性的判断外给，不替立法改号；证明仅指许可权限门槛
theorem reciprocalReference (credentialed apprentice conduct training exam : Bool) :
    let printed := credentialed && apprentice && conduct
    let proposed := credentialed && training && exam
    (printed ≠ proposed) ↔
      credentialed = true ∧ (apprentice && conduct) ≠ (training && exam) := by
  cases credentialed <;> simp

--@ 32268 | 违规获酬另科一至三倍罚，初犯和再犯无照主罚金上限不同 | 只比较两桶不推并科金额，已定罪且获酬
theorem extraFee :
  let ranges := fun (received : Nat) (subsequent : Bool) =>
    (if subsequent then 10000 else 5000,received,3 * received)
  ranges 2000 false = (5000,2000,6000) ∧ ranges 4000 true = (10000,4000,12000) := by decide

--@ 32270 32283 32354 | 三类迁址均即书面并申改证，居住地址与通信地址报告对象有别 | 营养师、灌注师与药房技术员；固定营业处等已告知，通信与居住处不同
theorem addresses :
  let paths := fun (notice amendment home mailing : Bool) =>
    let common := notice && amendment
    (common && home,common && mailing)
  paths true true false true = (false,true) ∧ paths true true true false = (true,false) ∧
  paths true false true true = (false,false) ∧ paths false true true true = (false,false) := by decide

--@ 32271 32272 32273 32274 32278 | 灌注师常规成年笔试，外州持照且实质符合或持现行全国证明可获免考许可；两年申请窗须有规则 | 限符合一般教育品格等，外州按列美国辖区，外州凭证贯穿两分支，不保证获证，考试与过考同日
theorem perfusionExam :
  let route := fun (age months : Nat) (pass rule foreign equivalent national : Bool) =>
    (decide (age ≥ 18) && pass && (!rule || decide (months ≤ 24)),foreign && (equivalent || national))
  route 18 25 true false false true true = (true,false) ∧ route 19 25 true true true false true = (false,true) ∧
  route 18 24 true true true true false = (true,true) ∧ route 17 21 true false false false false = (false,false) := by decide

--@ 32271 32274 32277 32279 32280 | 临时灌注师受监管可用临时称号且须入册，首年后须获续期，不要求监管人实际在场，不授权行医 | 固定临时证且尚未通过全部考试，延期另已签署，按未经续证到期和延期期满比较
theorem provisional :
  let duties := fun (months : Nat) (renewed supervised _onsite otherMedicine : Bool) =>
    let credential := decide (months < 12) || (renewed && decide (months < 24))
    (credential,credential && supervised && !otherMedicine)
  duties 11 false true false false = (true,true) ∧ duties 12 false true true false = (false,false) ∧
  duties 22 true false true false = (true,false) ∧ duties 24 true true true false = (false,false) ∧
  duties 12 true true true true = (true,false) := by decide

--@ 32275 32276 | 欺骗取得许可或尝试即可为撤照事由，过半认定及听证；受不利者三十日在最高司法法院，机关高院禁令另案 | 处分已作成时才核后续，其他事由排除，不将禁令申请视为复核
theorem enforcement :
  let review := fun (attempt hearing majority ordered adverse : Bool) (days : Nat) =>
    (attempt && hearing && majority,ordered && adverse && decide (days ≤ 30),ordered)
  review true true true true true 30 = (true,true,true) ∧ review true true true true true 31 = (true,false,true) ∧
  review true false true false true 1 = (false,false,false) := by decide

--@ 32349 32350 | 协作项目医生可聘药师，零售药房不得为建立协议聘医生，单独质量复核可聘；两委员会均须出规 | 患者及其他条件另足，混合目的含建立协议，不由复核规避
theorem employmentDirection :
  let review := fun (retailer contract quality medicine pharmacy : Bool) =>
    ((!retailer && contract) || (retailer && quality && !contract),medicine && pharmacy)
  review false true false true false = (true,false) ∧ review true true true false true = (false,false) ∧
  review true false true true true = (true,true) := by decide

--@ 32717 32721 32722 32727 32729 | 假定协议已在两州运行，本州可处分跨州执业特权，原发证州专有执照处分权；调查费用须已发生纪律不利处分 | 麻州分别作为原发州及非原发州，outOfState 表示由他州发照，实际不利处分含停证或限制，不把原州处分当必然本州处分
theorem nursingPrivilege :
  let powers := fun (live outOfState adverse : Bool) =>
    (live && outOfState,live && !outOfState,live && adverse)
  powers true true false = (true,false,false) ∧ powers true false true = (false,true,true) ∧
  powers true true true = (true,false,true) ∧ powers false true false = (false,false,false) := by decide

--@ 32719 32731 32732 32720 | 执行长或代理只占一席一票，普通规则表决须提前六十天双处预告，州额外规则另须必要 | 协议实施后，非紧急，委员会网站和各成员州指定渠道，规则听证等已足
theorem compactNotice :
  let ok := fun (executive delegate website stateChannel extra necessary : Bool) (days : Nat) =>
    (decide (executive ≠ delegate),website && stateChannel && decide (days ≥ 60),!extra || necessary)
  ok true false true true false false 60 = (true,true,true) ∧
  ok false true true false true true 60 = (true,false,true) ∧
  ok true true true true true false 59 = (false,false,false) := by decide

--@ 32726 32727 | 协议一般身份核查允许其他生物信息不取代本州两级指纹核查；无结果或不完整可请求补件 | 假定本州发多州证，未将资料不全当当然拒发，州和全国均为指纹记录
theorem stateRequirement :
  let check := fun (other state federal absent incomplete : Bool) =>
    (other || (state && federal),state && federal,absent || incomplete)
  check true false false false true = (true,false,true) ∧ check false true true false false = (true,true,false) ∧
  check false true false true false = (false,false,true) := by decide

--@ 32723 32730 | 协调系统报告重大调查有强制性，不公开替代项目只限成员州委员会收取，识别信息另有披露权限 | 限协议运行，§15印作第8条而系统正文在第5条，此处假定同一系统，并未授权公开
theorem compactPrivacy :
  let report := fun (investigation alternative party board authorized : Bool) =>
    let required := investigation || alternative
    (required,required && party && board,authorized && party && board)
  report true false true false true = (true,false,false) ∧ report false true true true false = (true,true,false) ∧
  report true true false true true = (true,false,false) := by decide

--@ 32718 32724 32734 | 成员州立法退出六个月才生效，先前重大调查报告继续，别州部分违宪不当然失效，既有劳动法不被取代 | 指已参加州，非麻州当前运行结论，未设置自定实施日
theorem withdrawal :
  let duties := fun (months : Nat) (earlier _otherInvalid labor : Bool) =>
    let active := decide (months < 6)
    (active,active || earlier,labor)
  duties 5 true true true = (true,true,true) ∧ duties 6 true false true = (false,true,true) ∧
  duties 7 false true false = (false,false,false) := by decide

--@ 32725 32733 | 影响委员会权能案件漏送时判决不及委员会，公务善意免责另排故意、重大过失或鲁莽 | 假设协议运行，另案为麻州依法履职，前项仅核送达障碍，非判决全部无效
theorem compactProceeding :
  let shield := fun (served good willful gross reckless : Bool) =>
    (!served,good && !(willful || gross || reckless))
  shield false true false false false = (true,true) ∧ shield true true false false true = (false,false) ∧
  shield false true true false false = (true,false) ∧ shield true true false true false = (false,false) := by decide

--@ 32295 | 按摩许可五百小时有偿经验、两年内市镇授权或指定考试三择一，仍需职业责任保障 | 仅§231印本许可权限，合格申请品格与缴费已足，未裁其他条款过渡期或现实受理
theorem massage :
  let eligible := fun (hours : Nat) (municipal exam coverage : Bool) =>
    (decide (500 ≤ hours) || municipal || exam) && coverage
  eligible 499 false false true = false ∧ eligible 500 false false true = true ∧ eligible 0 true false true = true ∧
  eligible 0 false true true = true ∧ eligible 800 true true false = false := by decide

--@ 32376 32377 32379 32384 | 自然疗法持证者也不得自称医师，公共卫生权限仅及自身范围 | 固定个人、认可博士及学士等，品格费用另足，不含海外路径
theorem protectedNames :
  let answers := fun (age hours : Nat) (test issued withinScope physician : Bool) =>
    (decide (18 ≤ age ∧ 1200 ≤ hours) && test,issued && withinScope,issued && physician)
  answers 18 1200 true true true true = (true,true,true) ∧
  answers 18 1199 true false false false = (false,false,false) ∧
  answers 22 1400 true true false false = (true,false,false) := by decide

--@ 32378 32381 32382 32383 | 本地续期和异地互认各看课程与同等性，营业地址立即书面更报和住宅变更告知并存 | 执照未受处分，常规续证期限含当日，课程或替代已认可为输入，不含迟续
theorem practiceReport :
  let status := fun (equiv hours alternate onTime business home : Bool) =>
    (equiv,(hours || alternate) && onTime,business && home)
  status true false false true true false = (true,false,false) ∧
  status false false true true true true = (false,true,true) ∧
  status true true false false false true = (true,false,false) := by decide

--@ 32384 32385 | 个人无证冒称初再犯主罚上限五千与一万，许可申请费与行政民罚走专户 | 金额按美元，刑罚不并入这两类收入
theorem trustFees :
  let separate := fun (fees administrative : Nat) (prior : Bool) =>
    (fees + administrative,if prior then 10000 else 5000)
  separate 100 300 false = (400,5000) ∧ separate 100 300 true = (400,10000) := by decide

--@ 32386 | 对未满十八实际服务，支持等明示排除仍需无试图亦无宣称强加转变 | 本章持证者，只测印本定义及年龄，不推宪法审查后可执行，不含广告
theorem supportClause :
  let screen := fun (age : Nat) (support coping neutral attempts purports : Bool) =>
    let intent := attempts || purports
    ((support || coping || neutral) && !intent,decide (age < 18) && intent)
  screen 17 true false false false false = (true,false) ∧
  screen 17 false true false true false = (false,true) ∧ screen 17 false false true false true = (false,true) ∧
  screen 18 false false false true true = (false,false) ∧ screen 17 false false false false false = (false,false) := by decide

--@ 32647 32653 | 饮水设施收费供公众须持证监督或紧急证，临证至多六月 | 紧急证已具正当理由且颁发，普通证当年有效或已续，罚按已违规日最高二十
theorem waterSupervisor :
  let gate := fun (charge current emergency : Bool) (term days : Nat) =>
    let ok := !charge || current || (emergency && decide (term ≤ 6))
    if ok then 0 else days * 20
  gate true false true 6 5 = 0 ∧ gate true false true 7 5 = 100 ∧
  gate true true false 0 3 = 0 ∧ gate false false false 0 9 = 0 := by decide

--@ 32690 | 注册副证因原件遗失毁损须证据，指定职业因列明灾害可免未届满期间补证费 | 排除第90章例外，灾害只指火灾洪水飓风，不推自动免
theorem duplicateDocument :
  let paths := fun (evidence group damage valid : Bool) =>
    (evidence,evidence && group && damage && valid)
  paths true true true true = (true,true) ∧ paths true false true true = (true,false) ∧
  paths true true true false = (true,false) ∧ paths false true true true = (false,false) := by decide

--@ 32691 32694 32695 32699 | 整脊普通应试要十八岁且提前三十日，受考者或登记者姓名公开，证书与第89条同大同展 | 收费资格品格教育齐备，实际考试与注册分别输入，不推考试记录全文公开
theorem examinationFile :
  let roles := fun (age lead : Nat) (sat registered copy displayed : Bool) =>
    (decide (18 ≤ age ∧ 30 ≤ lead),sat || registered,!registered || (copy && displayed))
  roles 18 30 true false false false = (true,true,true) ∧ roles 18 29 false false false false = (false,false,true) ∧
  roles 20 45 true true true false = (true,true,false) ∧ roles 20 45 true true false true = (true,true,false) := by decide

--@ 32696 32700 | 末年实习至少过四级中三级且四至十六周，须直接监督、持照设施，不签通常法律文件 | 课程已修完，场所另看责任人备案，按实习特别条款理解
theorem externship :
  let gate := fun (levels weeks : Nat) (direct site papers : Bool) =>
    decide (levels ≥ 3 ∧ 4 ≤ weeks ∧ weeks ≤ 16) && direct && site && !papers
  gate 3 4 true true false = true ∧ gate 4 17 true true false = false ∧ gate 3 16 false true false = false ∧
  gate 4 8 true true true = false ∧ gate 3 9 true false false = false := by decide

--@ 32697 32699 | 外州执照互惠要求原时同等、互相待遇、三年执业，全国认证另路 | 固定缴费文凭品格等，非当然免考
theorem nationalRoute :
  let can := fun (equal reciprocal national : Bool) (years : Nat) =>
    national || (equal && reciprocal && decide (3 ≤ years))
  can true true false 2 = false ∧ can true true false 3 = true ∧
  can false true true 0 = true ∧ can true false false 6 = false := by decide

--@ 32698 32700 32701 32703 | 非专业行为撤证需通知听证，机构有照不补个人无照，冒称和误导广告分别触发 | 普通私人执业且对外称执业者，非学生，处分事由已另认定
theorem licensedFacility :
  let checks := fun (license site record notice hearing misleading : Bool) =>
    (license && site && record,license && notice && hearing,!license,misleading)
  checks true true false true true false = (false,true,false,false) ∧
  checks false true true true true true = (false,false,true,true) ∧
  checks true true true true false true = (true,false,false,true) := by decide

--@ 32702 | 续期缴费在四月一日前，课程十二小时或等效或已豁免 | 执业者前十二月，地址已申报
theorem marchDeadline :
  let ok := fun (date hours : Nat) (equivalent waiver : Bool) => decide (date < 401) &&
    (decide (hours ≥ 12) || equivalent || waiver)
  ok 331 12 false false = true ∧ ok 401 15 false false = false ∧
  ok 330 11 true false = true ∧ ok 331 0 false true = true := by decide

--@ 32704 32705 | 景观建筑师须证用称号，附带工程测量限持证业务范围，持证另须展示 | 不含正式录档地籍图，无其他执照
theorem landscape :
  let practice := fun (licensed incidental title posted : Bool) =>
    (licensed && incidental,title && !licensed,licensed && !posted)
  practice true true true false = (true,false,true) ∧ practice false true true false = (false,true,false) ∧
  practice true false true true = (false,false,false) := by decide

--@ 34087 34090 34091 | 采纳镇新固定动力机邻近住宅要先许可登记，115条特列机即远也可触发，任一违例进入公害路径 | 固定均已地方采纳，排除恰五百英尺两端歧义，已另核分类，非自动移除
theorem localNuisance :
  let trigger := fun (special licensed recorded : Bool) (distance : Nat) =>
    (special || decide (distance < 500)) && !(licensed && recorded)
  trigger false true false 499 = true ∧ trigger false false false 501 = false ∧
  trigger true false false 501 = true ∧ trigger true true true 480 = false := by decide

--@ 34087 34088 34089 | 新许可公示至少十四日费至多二十五；采纳前已设的玻璃炉排除旧炉命令，受损者获准陪审申请后方可临时禁用 | 程序对比，旧炉另须书面通知听证及危险认定，未称法院必须颁禁
theorem olderFurnace :
  let compareRules := fun (notice fee : Nat) (glass older validOrder jury : Bool) =>
    (decide (notice ≥ 14 ∧ fee ≤ 25),older && !glass && validOrder && jury)
  compareRules 14 25 true true false true = (true,false) ∧ compareRules 13 20 false true true true = (false,true) ∧
  compareRules 15 26 false true true false = (false,false) := by decide

--@ 34150 | 保护令通常听证十日内，提前七日送达时日程可行恰须最迟第三日完成送达 | 合格申请、无职业加急宣誓、同一日轴，不计节假日顺延
theorem serviceWindow (service : Nat) :
    (∃ hearing : Nat, hearing ≤ 10 ∧ service + 7 ≤ hearing) ↔ service ≤ 3 := by
  constructor
  · rintro ⟨h,h1,h2⟩
    omega
  · intro h
    exact ⟨10,by omega⟩

--@ 34150 | 职务必要宣誓的两日听证无法同时保留七日提前送达，明示优先语排除机械合取 | 申请当日具结且送达最早同日，不免除正当程序，不推迟交具结如何处理
theorem expedited (service hearing : Nat) (early : hearing ≤ 2) :
    ¬ service + 7 ≤ hearing := by omega

--@ 34149 34150 34151 34152 | 紧急权限合理原因与正式令优势证据分层，缺席不代替证明，两类一旦签发同日转送 | 适格申请且两阶段证据时点不同，法官行使紧急裁量为输入，未据申请推定成立
theorem separateOrders :
  let process := fun (cause exercised _absent proof : Bool) (delay : Nat) =>
    let interim := cause && exercised
    (interim,proof,(interim || proof) && decide (0 < delay))
  process true true true false 1 = (true,false,true) ∧ process true false true true 0 = (false,true,false) ∧
  process false false true false 5 = (false,false,false) := by decide

--@ 34149 34153 34154 34155 | 自助表格无收费，亲属不申请不担责，提交明知实质虚假或意在骚扰为不同处罚触发 | 仅申请费与送达费，适格家属，不含医疗人信息披露，印本罚金区间二千五至五千
theorem petitionChoice :
  let review := fun (filed falsehood harass accessible : Bool) (fee : Nat) =>
    (accessible && (!filed || decide (fee = 0)),filed && (falsehood || harass))
  review false false false true 0 = (true,false) ∧ review true false true true 0 = (true,true) ∧
  review true true false true 1 = (false,true) ∧ review true false false false 0 = (false,false) := by decide

--@ 34155 34156 | 医疗申请临床记录须封存不排年度令使用统计，披露仍限必要，年度报告含提前变更等项目 | 固定合格提交者、记录已提供，法院年度发行至十二月三十一，未推可披露个人全文
theorem sealedAndCounted :
  let duties := fun (necessary sealed annual earlyChanges : Bool) =>
    (necessary && sealed,annual && earlyChanges)
  duties true true true false = (true,false) ∧ duties false true true true = (false,true) ∧
  duties true false false true = (false,false) := by decide

--@ 32036 32038 | WIC年度计划听证须在草案公开后至少二十一日且距最终提交至少三十日，两者可兼容恰要五十一日 | 固定联邦法无抵触，与联邦抵触则适用联邦规定，其他通知另计
theorem annualHearing (gap : Nat) :
    (∃ day : Nat, 21 ≤ day ∧ day + 30 ≤ gap) ↔ 51 ≤ gap := by
  constructor
  · rintro ⟨t,h,k⟩
    omega
  · intro h
    exact ⟨21, by omega⟩

--@ 32036 32038 32039 | 州规则未被联邦抵触排除时，有关人士和已请求者通知须另加全州登报，顾问会至少十六 | 固定现有及曾有受益人四席、供应方六席、其他六席分别核验，不裁多身份或不足名额后果
theorem outreachBoard :
  let requirements := fun (conflict request interest paper : Bool) (size : Nat) =>
    (!conflict && request && interest && paper,!conflict && decide (size ≥ 16))
  requirements false true false true 16 = (false,true) ∧ requirements false true true true 15 = (true,false) ∧
  requirements true true true true 18 = (false,false) ∧ requirements false true true false 17 = (false,true) := by decide

--@ 32040 | WIC仅计可用于扶养收入，不可用收入全计造成的资格假阴性有精确区间 | 仅测州收入基数对外给含等上界的影响，其他联邦条件固定，非现实额度
theorem availableIncome (available blocked limit : Nat) :
    (available ≤ limit ∧ ¬ (available + blocked ≤ limit)) ↔
      available ≤ limit ∧ limit - available < blocked := by omega

--@ 32040 32041 32042 | 年度经费不自动满足各地外展需要，参加者认证时还须书面权义，领取困难另有交付要求 | 单一地方机构、依计划指南已确定困难，固定本人及代理均困难
theorem wicDistribution :
  let compliance := fun (budget outreach statement mail delivered : Bool) =>
    (budget && outreach,statement && (mail || delivered))
  compliance true false true false true = (false,true) ∧ compliance false true true true false = (false,true) ∧
  compliance true true false true true = (true,false) ∧ compliance true true true false false = (true,false) := by decide

--@ 32055 32056 | 儿童重病救助七名公众委员与四名当然委员，书面代理不加席，中途补缺仅余期且须宣誓 | 首任交错期另计，正常五年期，书面代理已交付备案
theorem reliefSeats :
  let terms := fun (delegated remainder : Nat) (vacancy sworn : Bool) =>
    (4 - delegated + delegated + 7,if vacancy then remainder else 5,sworn)
  terms 4 2 true true = (11,2,true) ∧ terms 1 1 false false = (11,5,false) ∧
  terms 0 4 true false = (11,4,false) := by decide

--@ 32060 32061 32053 | 居民儿童经监护申请须筛查，潜在政府资格引申请协助，基金给付仍取决于重病、资格和资金 | 联邦参与协调按已发生可计的医疗援助开支，不取决于本次是否仍有余额，给付为可以，其他规章另足
theorem childRelief :
  let route := fun (resident likely catastrophic eligible balance federal : Bool) =>
    (resident && likely,resident && catastrophic && eligible && balance,federal)
  route true true true true false true = (true,false,true) ∧
  route true false true true true false = (false,true,false) ∧
  route true true true true true true = (true,true,true) := by decide

--@ 32059 32062 | 基金收回家庭诉偿须扣追索成本并入基金，每年另按工资计入缴费的每员工一美元归集 | 已有医疗费用赔偿且达成追偿，追偿数为扣费前，按费用不大于原额，无重复员工
theorem replenishment (gross costs workers : Nat) (enough : costs ≤ gross) :
    (gross - costs + workers ≥ gross) ↔ costs ≤ workers := by omega

--@ 32054 | 儿童重病委员会新任重选不免每年向州长和两院筹款委报告并建议修法 | 已成立委员会，仅核三收件人与建议，必列数据另齐；重选不改变角色
theorem reliefReporting :
  let filed := fun (_reappointed governor senate house recommendation : Bool) =>
    governor && senate && house && recommendation
  filed true true true false true = false ∧ filed false true true true false = false ∧
  filed true true true true true = true := by decide

--@ 32080 32082 32083 | 非继续教育展示供餐引逐季报告，培训、年度审计与合规证明分开 | 固定处方药械本州营销、展示其他条件合格，年度报告其他项目已齐
theorem presentation :
  let obligations := fun (meals quarterly training audited certificate : Bool) =>
    (!meals || quarterly,training && audited,certificate && audited)
  obligations true false true true true = (false,true,true) ∧ obligations false false true false true = (true,false,false) ∧
  obligations true true false true false = (true,false,false) := by decide

--@ 32084 | 五十美元起经济利益七月一日前含当日披露；联邦已报且州可取得才免重复 | 指定收款人与受雇本州人员，按单笔给付，其他联邦先占问题外置
theorem reportable :
  let lateFiling := fun (amount date : Nat) (reported obtainable : Bool) =>
    decide (50 ≤ amount ∧ 701 < date) && !(reported && obtainable)
  lateFiling 50 702 true false = true ∧ lateFiling 49 710 false false = false ∧
  lateFiling 55 701 false false = false ∧ lateFiling 80 707 true true = false := by decide

--@ 32081 32085 | 行为准则违反须明知且故意才入第3条，第7条每次最高五千 | 仅第三条行为，计数已去重，其他独立违规不计
theorem manufacturer :
  let maxFine := fun (known deliberate : Bool) (events : Nat) =>
    if known && deliberate then events * 5000 else 0
  maxFine true false 2 = 0 ∧ maxFine false true 2 = 0 ∧ maxFine true true 3 = 15000 := by decide

--@ 31931 31932 | 追加行政标准要咨询十二人委员会，其中主任资格四人两医两非医及五名非服务提供者，连续任期至多两次 | 固定分组互不重计，其他委员和资格均足，检查咨询程序
theorem advisoryRole :
  let valid := fun (medical other outsiders terms : Nat) (asked : Bool) =>
    decide (medical = 2 ∧ other = 2 ∧ outsiders = 5 ∧ terms ≤ 2) && asked
  valid 2 2 5 2 true = true ∧ valid 3 1 5 2 true = false ∧ valid 2 2 5 3 true = false ∧
  valid 2 2 5 1 false = false := by decide

--@ 31933 31934 31936 | 独立持证机构临时证仅续证时可发，六个月整改且连续不超两证；主任超过三月须及时获认证 | 仅法律资格，固定无§4豁免，续办尚缺一条件、善意与可靠性已确认，不推实际发证
theorem provisionalRenewal :
  let gate := fun (renew certified : Bool) (months previous service : Nat) =>
    (renew && decide (months ≤ 6 ∧ previous < 2),certified || decide (service ≤ 3))
  gate true false 6 1 4 = (true,false) ∧ gate true true 6 2 5 = (false,true) ∧
  gate false false 5 0 3 = (false,true) ∧ gate true true 7 0 2 = (false,true) := by decide

--@ 31926 31927 31939 | 整改与许可修改命令一般均至少收件后三十日，整改书面复议十日、再十日无处理视拒，处分性修改不重复听证 | 法定紧急已宣告才免三十日下界，仍须合理；两类命令分案，十日已完整经过
theorem agencyOrders :
  let check := fun (emergency earlierHearing silent : Bool) (cure file elapsed : Nat) =>
    (emergency || decide (cure ≥ 30),decide (file ≤ 10 ∧ elapsed ≥ 10) && silent,!earlierHearing)
  check false true true 29 10 10 = (false,true,false) ∧ check true false true 10 11 12 = (true,false,true) ∧
  check false false true 30 9 9 = (true,false,true) := by decide

--@ 31937 31927 31928 | 申请虚陈或重大遗漏均可触发许可制裁，迫近行为亦可走法院执行但不视同已实施 | 固定有主管权与可归责者，处分需先告知并给听证机会，可轻于建议
theorem administrativeCause :
  let powers := fun (falseStatement omission imminent notice chance : Bool) =>
    let violation := falseStatement || omission
    (violation && notice && chance,violation || imminent)
  powers true false false true false = (false,true) ∧ powers false false true false false = (false,true) ∧
  powers false true false true true = (true,true) ∧ powers false false false true true = (false,false) := by decide

--@ 31938 31929 | 明知利益转介须排各法定豁免，民事罚金逐项五千至一万另加三倍损失，超过六年不走该款 | 固定受管主体，持有含间接及列举关系，豁免含州和联邦许可，诉费另算，非当然判赔
theorem financialInterest :
  let exposure := fun (aware owner exempt : Bool) (age count damages : Nat) =>
    if aware && owner && !exempt && decide (age ≤ 6)
      then (5000 * count + 3 * damages,10000 * count + 3 * damages) else (0,0)
  exposure true true false 6 2 300 = (10900,20900) ∧ exposure true true true 2 1 200 = (0,0) ∧
  exposure true true false 7 1 200 = (0,0) ∧ exposure false true false 3 2 0 = (0,0) := by decide

--@ 31961 31979 31980 | 生产者初次向直购人提供资料与可合并报告分开，已供最新版有记录者豁免再供 | 固定覆盖产品，无其他标签零售例外；已有直接检测，全部成分列明或有效秘密且注明理由，排除不可行路径
theorem combinedSheet :
  let f := fun (record protection listed secret stated : Bool) =>
    (!record,protection && (listed || (secret && stated)))
  f false true false true false = (true,false) ∧ f false true false true true = (true,true) ∧
  f true true true false false = (false,true) ∧ f false false true true true = (true,false) := by decide

--@ 31962 31967 | 地方经要求备案后最低五年、州区四十年，员工书面申请四工作日内取得，不受较短留存期替代 | 已列名在场产品、地方要求在场时提出，均已备案，当期在职受暴露者，排除第九条例外；年数为完整保有年
theorem recordChannels :
  let f := fun (localY stateY elapsed : Nat) => (decide (localY ≥ 5),decide (stateY ≥ 40),decide (elapsed ≤ 4))
  f 5 39 4 = (true,false,true) ∧ f 4 40 4 = (false,true,true) ∧ f 6 40 5 = (true,true,false) := by decide

--@ 31963 31972 | 员工主治医生书面述职业致病可能即取含秘密资料，居民主治医生同等普通请求仅取删减版，书面医疗急迫才另取秘密 | 即时保密提供；异地补签二十四小时仅比较员工与居民紧急秘密途径，居民一般途径同时签
theorem clinicalDisclosure :
  let f := fun (employee emergency remote : Bool) (hours : Nat) =>
    (employee || emergency,decide (hours = 0) || ((employee || emergency) && remote && decide (hours ≤ 24)))
  f true false true 24 = (true,true) ∧ f false false true 24 = (false,false) ∧
  f false true true 25 = (true,false) ∧ f false true false 0 = (true,true) := by decide

--@ 31976 31978 31966 | 覆盖容器中已依法保密名称可从标签及培训省略，培训本身仍须首月并每年，表中须指明扣留类别 | 第七条标签无其他豁免；法定秘密已在表中扣留且标签名称同一，培训其他内容另足，生效后新雇
theorem namesOmitted :
  let ok := fun (secret marked label taught first annual : Bool) =>
    (if secret then marked else label && taught) && first && annual
  ok true true false false true true = true ∧ ok true false false false true true = false ∧
  ok true true false false true false = false ∧ ok false false true false true true = false ∧
  ok false false true true false true = false := by decide

--@ 31968 31970 | 迫切威胁免其他州机关书面论证，地方转发还需对本地官员履责即时关键，不因机关间转发免通知 | 固定非劳卫部门、有实际请求和本地第十六条来源；得转发非必须，通知看实际转发
theorem officialTransfer :
  let f := fun (urgent justified critical shared : Bool) =>
    (urgent || justified,urgent && critical,shared)
  f true false false true = (true,false,true) ∧ f true false true false = (true,true,false) ∧
  f false true true true = (true,false,true) ∧ f false false true false = (false,false,false) := by decide

--@ 31969 | 居民请愿五日通知雇主与十五日审查分别计算，必要保护时即使未展开可选调查也要通知环保主管 | 已具理由、工地同镇、通知已给意见机会；仅核是否须报告，非实际调查期限
theorem petitionReview :
  let f := fun (notice review : Nat) (_investigated needed : Bool) =>
    (decide (notice ≤ 5),decide (review ≤ 15),needed)
  f 6 15 false true = (false,true,true) ∧ f 5 16 true false = (true,false,false) ∧
  f 5 15 true true = (true,true,true) := by decide

--@ 31971 31974 | 卫生主管负责第十二及二十条而非十一条，调查授权有违法或知悉起一百二十日两路，答复另限二十日 | 有因相信不当违反，答复按已收到的法定通知单独测算，非必须回应；固定十一十二二十条
theorem complaintAgency :
  let f := fun (sectionNo event knowledge reply : Nat) =>
    (decide (sectionNo = 12 ∨ sectionNo = 20) && decide (event ≤ 120 ∨ knowledge ≤ 120),decide (reply ≤ 20))
  f 12 200 120 21 = (true,false) ∧ f 20 121 121 20 = (false,true) ∧
  f 11 90 40 16 = (false,true) ∧ f 20 120 30 20 = (true,true) := by decide

--@ 31973 | 无其他授权时向配偶或受同种暴露同事披露例外，不能推广至所有同事 | 当事人为员工，限本章第二十一条，家庭外其他特别义务另核
theorem coworkerLimit (spouse coworker same : Bool) :
    ((spouse || coworker) = true ∧ (spouse || (coworker && same)) = false) ↔
    spouse = false ∧ coworker = true ∧ same = false := by
  cases spouse <;> cases coworker <;> cases same <;> decide

--@ 31977 | 实验室豁免材料不足或有资格与安全疑虑之一即须书面通知并给听证机会，撤销另看不能证明资格兼安全 | 依法主张豁免后前后两阶段，撤销得为部分且可上诉，非有疑虑即撤
theorem disputedExemption :
  let f := fun (missing doubt risk provesClass provesSafety : Bool) =>
    (missing || doubt || risk,!(provesClass && provesSafety))
  f false true false true true = (true,false) ∧ f true false false false true = (true,true) ∧
  f false false true true false = (true,true) ∧ f false false false true true = (false,false) := by decide

--@ 28433 28435 | 全禁且含责任告示的有效停车禁令与妨碍除雪是两路移车条件，二〇二一年后停车收费另须新批准 | 限辖路划定范围内，排除法定标记车，禁令有效及执行人合格；收费由本地法定机关事前批准，零为无
theorem snowRoutes :
  let scope := fun (snow allBan terms : Bool) (approval : Nat) =>
    (snow || (allBan && terms),decide (approval ≥ 20210101))
  scope true false false 20201231 = (true,false) ∧ scope false true true 0 = (true,false) ∧
  scope false true false 20210101 = (false,true) ∧ scope true true true 20220101 = (true,true) := by decide

--@ 28434 28485 | 地方移交养护土地内公路并入林荫路缺陷责任，但不含缺护栏、人行道和施工损害 | 移交按第八十七条给部门，非移交者亦非独立林荫路；已足第八十四章限制等其他条件，负值仅排本路径
theorem transferredRoad :
  let liability := fun (transferred defect railing sidewalk works : Bool) =>
    transferred && defect && !(railing || sidewalk || works)
  liability true true false false false = true ∧ liability true true false true false = false ∧
  liability true true false false true = false ∧ liability false true false false false = false ∧
  liability true true true false false = false := by decide

--@ 28435 28436 | 河盆特别规则不得损货运，波士顿报纸一次即足通知，通常规则另有限商登小客车禁行的严格重量边界 | 区分两权源；普通客车可行地段，仅测本款禁止；河盆规则合理、罚金每次
theorem basinScope :
  let check := fun (pounds prints fine : Nat) (freightHarm : Bool) =>
    (decide (pounds < 5000),!freightHarm && decide (prints ≥ 1 ∧ fine ≤ 50))
  check 4999 1 50 false = (true,true) ∧ check 5000 1 50 true = (false,false) ∧
  check 5000 0 40 false = (false,false) ∧ check 4950 2 51 false = (true,false) := by decide

--@ 28438 14743 | 仅残障非退伍者，船浴设施依号牌免收与悬牌同权扩张读法的收费差精确取决于正价、仅悬牌 | 固定本人及本车；仅比较解释，非日常停车费，不断言实际收费
theorem bathingCharge (price : Nat) (plate placard : Bool) :
    ((if plate then 0 else price) ≠ (if plate || placard then 0 else price)) ↔
    0 < price ∧ plate = false ∧ placard = true := by
  cases plate <;> cases placard <;> simp <;> omega

--@ 28439 28440 28441 | 地下燃气管与市镇污水管不同，前者须咨询及听证必要性并及时书面接受，后者铺设后不得向州地征摊 | 新管、依法申请、公告及授权人合格，其余条件足；后者既已准铺，仅测同普通路有权征摊情形
theorem utilityRights :
  let gates := fun (consult required : Bool) (days : Nat) (stateLand : Bool) =>
    (consult && required && decide (days ≤ 60),!stateLand)
  gates true true 61 false = (false,true) ∧ gates true true 60 true = (true,false) ∧
  gates false true 11 true = (false,false) ∧ gates true false 25 false = (false,true) := by decide

--@ 28441 28443 28444 | 新设位置听证前公示至少十四日、命令后交存至多十四日，其他相容法定义务继续 | 已获位置的公司，按当地报章优先且费用足额，独立检查每一步，未推迟交即命令无效
theorem orderCopies :
  let obligations := fun (lead filed : Nat) (consistent : Bool) =>
    (decide (lead ≥ 14),decide (filed ≤ 14),consistent)
  obligations 13 14 true = (false,true,true) ∧ obligations 14 15 true = (true,false,true) ∧
  obligations 15 14 false = (true,true,false) := by decide

--@ 28446 28447 28448 28449 | 铁路跨越可约定，协商不成走裁定，提前三十日附图书面通知且无平交妨碍；改分费用须另有约定 | 听审后已准裁定且按裁定施工，赔偿协议并不当然改变建养费用，否值为本路径未过
theorem railwayCosts :
  let crossing := fun (notice : Nat) (agreement decree level damage shift : Bool) =>
    (decide (notice ≥ 30) && (agreement || decree) && !(level || damage),!shift)
  crossing 30 false true false false false = (true,true) ∧
  crossing 29 true false false false true = (false,false) ∧
  crossing 32 true false true false false = (false,true) ∧
  crossing 31 false false false false false = (false,true) ∧
  crossing 32 true false false false true = (true,false) := by decide

--@ 28461 | 取消救生员低龄例外仅影响十六至十七岁、无适当候选名单且其他资格全足者 | 现有空缺，第三十一章非年龄资格均独立，任用可行非必然，假想删除
theorem lifeguard (age : Nat) (noList qualified : Bool) :
    ((qualified = true ∧ (age ≥ 18 ∨ (noList = true ∧ age ≥ 16))) ∧
      ¬(qualified = true ∧ age ≥ 18)) ↔
    16 ≤ age ∧ age < 18 ∧ noList = true ∧ qualified = true := by
  cases noList <;> cases qualified <;> simp <;> omega

--@ 28462 28463 | 照明原约至多十年，期满未另订仍可循原价，服务争议双方任一提出即享裁断权 | 合法供应持续，另有依法费表路径，首项拟订年限与后两项既存情形各算
theorem lighting :
  let f := fun (term : Nat) (expired renewed complaint application : Bool) =>
    (decide (term ≤ 10),expired && !renewed,complaint || application)
  f 11 true false true false = (false,true,true) ∧ f 10 true true false true = (true,false,true) ∧
  f 8 false false false false = (true,false,false) := by decide

--@ 28464 | 有赠款的河盆桥梁重建仍须所有涉地地方同意且主航道净空十二英尺，建毕养护适用开工时法 | 按通常水位，联邦批准、建筑及其他条件齐备；以开工前后两版假定年界
theorem bridgeTime :
  let f := fun (allTowns : Bool) (feet startYr changeYr : Nat) =>
    (allTowns && decide (feet ≥ 12),decide (startYr ≥ changeYr))
  f true 12 2024 2025 = (true,false) ∧ f false 13 2026 2025 = (false,true) ∧
  f true 11 2025 2025 = (false,true) := by decide

--@ 28465 28466 | 系泊同意不消灭允许触闸的独立罚则，两款最高分列 | 查尔斯河坝，实际系泊，另一事实为允许船触任一闸门；不加总
theorem gateContact :
  let caps := fun (consent contact : Bool) => (if consent then 0 else 20,if contact then 50 else 0)
  caps true true = (0,50) ∧ caps false true = (20,50) ∧ caps false false = (20,0) := by decide

--@ 28468 28493 28494 | 历史堤岸占入许可五年可撤，建筑檐口三英尺与三十英尺并用，招牌六英寸起非短距豁免且要保证 | 分测一九一〇年七月一日既有堤岸物、州路用地檐口及非公用事业招牌；均非当然准许
theorem overhang :
  let rules := fun (years depth height signIn : Nat) (revoked bond : Bool) =>
    (decide (years ≤ 5) && !revoked,decide (depth ≤ 3 ∧ height ≥ 30),decide (signIn ≥ 6) && !bond)
  rules 5 3 30 6 false false = (true,true,true) ∧ rules 6 4 32 5 false false = (false,false,false) ∧
  rules 3 2 29 6 true true = (false,false,false) := by decide

--@ 28472 28473 28474 28475 28476 | 制冷工业供水另需闭管与市政备接，水位显著受损不可授权；持证城镇管线借款另看法定债限 | 所有通知、采纳及环保部门审批齐，排除消防，末项仅指工程可借，第四十四章第八条另足
theorem waterUses :
  let f := fun (permit closed backup levelDamage borrowingOk : Bool) =>
    (permit && closed && backup && !levelDamage,permit && borrowingOk)
  f true true false false true = (false,true) ∧ f true true true true false = (false,false) ∧
  f true false true false false = (false,false) ∧ f false true true false true = (false,false) ∧
  f true true true false false = (true,false) := by decide

--@ 28473 | 水质或违规独立引撤证，消防排除仅及减量；重发的两项认定按或而非且 | 水质和水量均为主管意见；重发项仅核否定门槛，非强制重发
theorem revocationSplit :
  let f := fun (breach quality quantity fire noDanger safe : Bool) =>
    (breach || quality || (quantity && !fire),noDanger || safe)
  f false false true true true false = (false,true) ∧ f false true false true false true = (true,true) ∧
  f false false true false false false = (true,false) ∧ f true false false true false false = (true,false) := by decide

--@ 28518 28526 28520 | 逐园总体计划须两园齐，赞助冠名仅加名，解散后运营回归 | 两处 Stone 拼写差异按同园解释；合理期限届至；末项指运营回归，不动产始终属州
theorem zooPlans :
  let g := fun (franklin stone retain dissolved : Bool) =>
    (franklin && stone,retain,dissolved)
  g true false true false = (false,true,false) ∧ g false true true false = (false,true,false) ∧
  g true true false false = (true,false,false) ∧ g true true true true = (true,true,true) := by decide

--@ 28519 28524 28525 | 员工代募须合利益冲突法、公司运用有条件赠款须合章旨及条件；原协议冲突条款仅法律允许时被取代 | 已有普通捐赠，非专项信托；协议为委员会与第三人既存协议；三层分别测试
theorem donorTerms :
  let g := fun (ethics purpose terms conflict lawful : Bool) =>
    (ethics,purpose && terms,conflict && lawful)
  g true true false true false = (true,false,false) ∧ g false true true true true = (false,true,true) ∧
  g true false true false true = (true,false,false) := by decide

--@ 28523 28527 28528 | 年度预算、人事与运营计划均要交董事会，年终报告九十日，双年独审另可随时加审 | 报告送达全体法定机构，审计为独立且由委员会选择，另项请求不取代双年要求
theorem zooCycle :
  let g := fun (budget staff operations : Bool) (days : Nat) (due extraRequest : Bool) =>
    (budget && staff && operations,decide (days ≤ 90),due,extraRequest)
  g true false true 90 true false = (false,true,true,false) ∧
  g true true true 91 false true = (true,false,false,true) ∧
  g false true true 90 true true = (false,true,true,true) := by decide

--@ 28521 28527 | 年度与一次性报告均送两院书记及筹款委员会，后者另送州长、前者另送委员会 | 一九九六年一月一日及以前专项报告与年度报告各自及时，报告内容合格，不互相替代
theorem zooRecipients :
  let pass := fun (common governor commission : Bool) => (common && governor,common && commission)
  pass true true false = (true,false) ∧ pass true false true = (false,true) ∧
  pass false true true = (false,false) ∧ pass true true true = (true,true) := by decide

--@ 28529 | 重大改造金额超二万五才通知，非州资金例外不免该通知 | 工程排除日常小修，纯非州资金仅免列举条款
theorem zooNotices :
  let g := fun (dollars : Nat) (nonstate : Bool) =>
    (decide (dollars > 25000),nonstate)
  g 25000 false = (false,false) ∧ g 25001 true = (true,true) ∧
  g 25001 false = (true,false) := by decide
end MA.Consumer63.Consumer
#print axioms MA.Consumer63.Consumer.laterClock
#print axioms MA.Consumer63.Consumer.noJointChange
#print axioms MA.Consumer63.Consumer.fortyFive
#print axioms MA.Consumer63.Consumer.schedule
#print axioms MA.Consumer63.Consumer.duplicateDays
#print axioms MA.Consumer63.Consumer.credentials
#print axioms MA.Consumer63.Consumer.immediatePickup
#print axioms MA.Consumer63.Consumer.certificateAge
#print axioms MA.Consumer63.Consumer.jointDays
#print axioms MA.Consumer63.Consumer.reviewDates
#print axioms MA.Consumer63.Consumer.boardReview
#print axioms MA.Consumer63.Consumer.placardExtension
#print axioms MA.Consumer63.Consumer.federalOverlay
#print axioms MA.Consumer63.Consumer.pumpNotice
#print axioms MA.Consumer63.Consumer.twoParties
#print axioms MA.Consumer63.Consumer.allPairs
#print axioms MA.Consumer63.Consumer.beddingYear
#print axioms MA.Consumer63.Consumer.beddingBoard
#print axioms MA.Consumer63.Consumer.mattressReturn
#print axioms MA.Consumer63.Consumer.usedFilling
#print axioms MA.Consumer63.Consumer.furnishingFines
#print axioms MA.Consumer63.Consumer.furDisclosure
#print axioms MA.Consumer63.Consumer.dealerAds
#print axioms MA.Consumer63.Consumer.advertisingLimits
#print axioms MA.Consumer63.Consumer.paintEvidence
#print axioms MA.Consumer63.Consumer.businessInspection
#print axioms MA.Consumer63.Consumer.serviceLicence
#print axioms MA.Consumer63.Consumer.postedPrice
#print axioms MA.Consumer63.Consumer.assistedPump
#print axioms MA.Consumer63.Consumer.employeeFuels
#print axioms MA.Consumer63.Consumer.substitutedOil
#print axioms MA.Consumer63.Consumer.fuelRecords
#print axioms MA.Consumer63.Consumer.injunction
#print axioms MA.Consumer63.Consumer.belowCost
#print axioms MA.Consumer63.Consumer.costSurvey
#print axioms MA.Consumer63.Consumer.priority
#print axioms MA.Consumer63.Consumer.twoFuels
#print axioms MA.Consumer63.Consumer.typeSanctions
#print axioms MA.Consumer63.Consumer.dealerSale
#print axioms MA.Consumer63.Consumer.specialWarning
#print axioms MA.Consumer63.Consumer.ticket
#print axioms MA.Consumer63.Consumer.coolingPermit
#print axioms MA.Consumer63.Consumer.licensedBrand
#print axioms MA.Consumer63.Consumer.foreignPacking
#print axioms MA.Consumer63.Consumer.comparisonStandard
#print axioms MA.Consumer63.Consumer.thermometerMark
#print axioms MA.Consumer63.Consumer.liquidGlass
#print axioms MA.Consumer63.Consumer.disposableBottle
#print axioms MA.Consumer63.Consumer.wholesaleJars
#print axioms MA.Consumer63.Consumer.scaleWeights
#print axioms MA.Consumer63.Consumer.dessertMeasures
#print axioms MA.Consumer63.Consumer.carton
#print axioms MA.Consumer63.Consumer.condemned
#print axioms MA.Consumer63.Consumer.recovery
#print axioms MA.Consumer63.Consumer.gasMeters
#print axioms MA.Consumer63.Consumer.townBoundary
#print axioms MA.Consumer63.Consumer.wrongReference
#print axioms MA.Consumer63.Consumer.takeOver
#print axioms MA.Consumer63.Consumer.certification
#print axioms MA.Consumer63.Consumer.municipalReturns
#print axioms MA.Consumer63.Consumer.stateCustody
#print axioms MA.Consumer63.Consumer.duplicates
#print axioms MA.Consumer63.Consumer.stateChecks
#print axioms MA.Consumer63.Consumer.townVisit
#print axioms MA.Consumer63.Consumer.meteredFare
#print axioms MA.Consumer63.Consumer.milkTank
#print axioms MA.Consumer63.Consumer.pharmacyMeasure
#print axioms MA.Consumer63.Consumer.outOfTolerance
#print axioms MA.Consumer63.Consumer.evidenceReturn
#print axioms MA.Consumer63.Consumer.scaleOverlap
#print axioms MA.Consumer63.Consumer.shoppers
#print axioms MA.Consumer63.Consumer.scanner
#print axioms MA.Consumer63.Consumer.scannerCap
#print axioms MA.Consumer63.Consumer.beamSets
#print axioms MA.Consumer63.Consumer.milkExpiry
#print axioms MA.Consumer63.Consumer.institution
#print axioms MA.Consumer63.Consumer.producerPetition
#print axioms MA.Consumer63.Consumer.shortMilk
#print axioms MA.Consumer63.Consumer.dairyOversight
#print axioms MA.Consumer63.Consumer.generalMilk
#print axioms MA.Consumer63.Consumer.revocation
#print axioms MA.Consumer63.Consumer.reviewObjection
#print axioms MA.Consumer63.Consumer.dealerLiability
#print axioms MA.Consumer63.Consumer.sharedMilkMarket
#print axioms MA.Consumer63.Consumer.childrenGoods
#print axioms MA.Consumer63.Consumer.embargo
#print axioms MA.Consumer63.Consumer.inspectionPowers
#print axioms MA.Consumer63.Consumer.laterBan
#print axioms MA.Consumer63.Consumer.familyFiling
#print axioms MA.Consumer63.Consumer.processAgent
#print axioms MA.Consumer63.Consumer.stamps
#print axioms MA.Consumer63.Consumer.patientFiles
#print axioms MA.Consumer63.Consumer.pharmacyScope
#print axioms MA.Consumer63.Consumer.aidProtection
#print axioms MA.Consumer63.Consumer.hearingScope
#print axioms MA.Consumer63.Consumer.crossBorder
#print axioms MA.Consumer63.Consumer.hearingBoard
#print axioms MA.Consumer63.Consumer.dietExam
#print axioms MA.Consumer63.Consumer.studentTitle
#print axioms MA.Consumer63.Consumer.anniversary
#print axioms MA.Consumer63.Consumer.reciprocalReference
#print axioms MA.Consumer63.Consumer.extraFee
#print axioms MA.Consumer63.Consumer.addresses
#print axioms MA.Consumer63.Consumer.perfusionExam
#print axioms MA.Consumer63.Consumer.provisional
#print axioms MA.Consumer63.Consumer.enforcement
#print axioms MA.Consumer63.Consumer.employmentDirection
#print axioms MA.Consumer63.Consumer.nursingPrivilege
#print axioms MA.Consumer63.Consumer.compactNotice
#print axioms MA.Consumer63.Consumer.stateRequirement
#print axioms MA.Consumer63.Consumer.compactPrivacy
#print axioms MA.Consumer63.Consumer.withdrawal
#print axioms MA.Consumer63.Consumer.compactProceeding
#print axioms MA.Consumer63.Consumer.massage
#print axioms MA.Consumer63.Consumer.protectedNames
#print axioms MA.Consumer63.Consumer.practiceReport
#print axioms MA.Consumer63.Consumer.trustFees
#print axioms MA.Consumer63.Consumer.supportClause
#print axioms MA.Consumer63.Consumer.waterSupervisor
#print axioms MA.Consumer63.Consumer.duplicateDocument
#print axioms MA.Consumer63.Consumer.examinationFile
#print axioms MA.Consumer63.Consumer.externship
#print axioms MA.Consumer63.Consumer.nationalRoute
#print axioms MA.Consumer63.Consumer.licensedFacility
#print axioms MA.Consumer63.Consumer.marchDeadline
#print axioms MA.Consumer63.Consumer.landscape
#print axioms MA.Consumer63.Consumer.localNuisance
#print axioms MA.Consumer63.Consumer.olderFurnace
#print axioms MA.Consumer63.Consumer.serviceWindow
#print axioms MA.Consumer63.Consumer.expedited
#print axioms MA.Consumer63.Consumer.separateOrders
#print axioms MA.Consumer63.Consumer.petitionChoice
#print axioms MA.Consumer63.Consumer.sealedAndCounted
#print axioms MA.Consumer63.Consumer.annualHearing
#print axioms MA.Consumer63.Consumer.outreachBoard
#print axioms MA.Consumer63.Consumer.availableIncome
#print axioms MA.Consumer63.Consumer.wicDistribution
#print axioms MA.Consumer63.Consumer.reliefSeats
#print axioms MA.Consumer63.Consumer.childRelief
#print axioms MA.Consumer63.Consumer.replenishment
#print axioms MA.Consumer63.Consumer.reliefReporting
#print axioms MA.Consumer63.Consumer.presentation
#print axioms MA.Consumer63.Consumer.reportable
#print axioms MA.Consumer63.Consumer.manufacturer
#print axioms MA.Consumer63.Consumer.advisoryRole
#print axioms MA.Consumer63.Consumer.provisionalRenewal
#print axioms MA.Consumer63.Consumer.agencyOrders
#print axioms MA.Consumer63.Consumer.administrativeCause
#print axioms MA.Consumer63.Consumer.financialInterest
#print axioms MA.Consumer63.Consumer.combinedSheet
#print axioms MA.Consumer63.Consumer.recordChannels
#print axioms MA.Consumer63.Consumer.clinicalDisclosure
#print axioms MA.Consumer63.Consumer.namesOmitted
#print axioms MA.Consumer63.Consumer.officialTransfer
#print axioms MA.Consumer63.Consumer.petitionReview
#print axioms MA.Consumer63.Consumer.complaintAgency
#print axioms MA.Consumer63.Consumer.coworkerLimit
#print axioms MA.Consumer63.Consumer.disputedExemption
#print axioms MA.Consumer63.Consumer.snowRoutes
#print axioms MA.Consumer63.Consumer.transferredRoad
#print axioms MA.Consumer63.Consumer.basinScope
#print axioms MA.Consumer63.Consumer.bathingCharge
#print axioms MA.Consumer63.Consumer.utilityRights
#print axioms MA.Consumer63.Consumer.orderCopies
#print axioms MA.Consumer63.Consumer.railwayCosts
#print axioms MA.Consumer63.Consumer.lifeguard
#print axioms MA.Consumer63.Consumer.lighting
#print axioms MA.Consumer63.Consumer.bridgeTime
#print axioms MA.Consumer63.Consumer.gateContact
#print axioms MA.Consumer63.Consumer.overhang
#print axioms MA.Consumer63.Consumer.waterUses
#print axioms MA.Consumer63.Consumer.revocationSplit
#print axioms MA.Consumer63.Consumer.zooPlans
#print axioms MA.Consumer63.Consumer.donorTerms
#print axioms MA.Consumer63.Consumer.zooCycle
#print axioms MA.Consumer63.Consumer.zooRecipients
#print axioms MA.Consumer63.Consumer.zooNotices

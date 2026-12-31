import Std
namespace MA.Offices69.Offices
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter2/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter2/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter2/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter2/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter22C/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12ZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AAAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AAAAAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BBBBBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CCCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15CCCCCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DDDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DDDDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15DDDDDDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EEEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EEEEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15EEEEEEE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15FFFFFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15GGGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15HHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15HHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15HHHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15HHHHHH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15III
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15IIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15IIIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15IIIIII
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15JJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15JJJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15JJJJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15JJJJJJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15KKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15KKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15KKKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15KKKKKK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15LLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15LLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15LLLLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15MMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15MMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15MMMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15MMMMMM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15NNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15NNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15NNNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15NNNNNN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15OOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15OOOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15OOOOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15PPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15PPPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15PPPPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15PPPPPP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15QQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15QQQQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15QQQQQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15RRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15RRRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15RRRRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15RRRRRR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15SSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15SSSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15SSSSSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15TTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15TTTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15TTTTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15TTTTTT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15UUU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15UUUU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15UUUUU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15VVV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15VVVV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15VVVVV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15WWWWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15XXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15XXXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15XXXXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15XXXXXX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15YYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15YYYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15YYYYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15YYYYYY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15ZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15ZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15ZZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15ZZZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15ZZZZZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section168B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter8/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter9/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIV/Chapter32B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter61A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64C/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40L/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIII/Chapter79A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section43D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter91/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter92/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128A/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section417
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter93L/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94C/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94G/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94G/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111M/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section162A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter139/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter139/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175F/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175K/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183C/Section19


/- Dates below index required subjects of the governor's annual action.
   They are not deadlines for issuance or obligations to participate. -/
def civilSpan (d : Nat) := 8 ≤ d ∧ d ≤ 15
def cappedWeek (d : Nat) := 8 ≤ d ∧ d < 8 + 7

--@ 20875 20872 20954 20892 | 民权周按十二月八日至十五日含端点解释，含人权日、权利法案日和第二周一。强制截为七天仅删权利法案日的重合 | 州长年度公告的指定范围，首周一日期为一至七，不是发文日或民众必须参加
theorem civilEndpoints (first d : Nat) (h : 1 ≤ first) (k : first ≤ 7) :
    (civilSpan d ∧ ¬ cappedWeek d ↔ d = 15) ∧
    (d = 10 ∨ d = 15 ∨ d = first + 7 → civilSpan d) ∧
    (d = 10 ∨ d = first + 7 → cappedWeek d) := by
  unfold civilSpan cappedWeek
  omega

--@ 21001 20963 21048 21100 20975 | 凶案遗属关注期跨月含十二月二十日，末日须兼顾太空军日与斯莱特日，二十四日纪念及次日起巴顿周均在期外 | 十一月一日起算为一，连续自然日。太空军款规定年度指定，未另明令发公告
theorem crossMonth (i : Nat) :
    ((20 ≤ i ∧ i ≤ 30 + 20) ∧ (i = 30 + 20 ∨ i = 30 + 24 ∨
      (30 + 25 ≤ i ∧ i < 30 + 25 + 7)) ↔ i = 50) ∧
    (30 + 20 + 1 - 20 : Nat) = 31 := by omega

--@ 20964 20966 21075 21070 20878 | 二月历史月内，末七日口径的无家可归关注周不含团结日。罕病日与卡勒瓦拉日仅平年同日，后者两年型都在该周 | 仅取同号三个2022立法中的328章，末七日是明示建模选择
theorem february (length : Nat) (h : length = 28 ∨ length = 29) :
    (length = 28 ↔ length ≠ 29) ∧
    20 < length - 6 ∧ length - 6 ≤ 28 ∧ 28 ≤ length ∧
    1 ≤ length - 6 := by omega

--@ 21075 | 同一节号下三项新增分别要求二月末、五月六日、十月第二周二。按节号只保留最后一项恰丢两个月的指定 | 按州议会并列展示，假定三项均适用。只刻画指定日期，不裁定同号效力
theorem sameNumber (len tue month day : Nat)
    (e : len = 28 ∨ len = 29) (h : 1 ≤ tue) (k : tue ≤ 7) :
    (((month = 2 ∧ day = len) ∨ (month = 5 ∧ day = 6) ∨ (month = 10 ∧ day = tue + 7)) ∧
     ¬ (month = 10 ∧ day = tue + 7) ↔
     (month = 2 ∧ day = len) ∨ (month = 5 ∧ day = 6)) ∧ 8 ≤ tue + 7 ∧ tue + 7 ≤ 14 ∧ 14 < len := by omega

def fullFri (sun : Nat) := sun + 14 + 5
def thirdFri (sun : Nat) := if sun + 5 > 7 then sun + 5 + 7 else sun + 5 + 14

--@ 20996 21016 20888 20959 | 九月线粒体病周与囊性纤维化周按第三完整周重合，其周五的诺亚纪念日只在首周日为一日或二日时落于原住民与战俘失踪人员纪念日 | 统一周日起算，第三个周五与第三完整周的周五分算
theorem septemberShift (sun : Nat) (h : 1 ≤ sun) (k : sun ≤ 7) :
    sun + 14 ≤ fullFri sun ∧ fullFri sun < sun + 21 ∧
    (fullFri sun = thirdFri sun ↔ sun ≤ 2) ∧
    (2 < sun → fullFri sun = thirdFri sun + 7) := by
  unfold fullFri thirdFri
  split <;> omega

--@ 20996 20991 21073 20888 | 九月二十二日新纪念日从2026年九月起可与诺亚纪念日重合但绝不在第三个周五，二十一日则可恰落在第三个周五 | St. 2025 c.66 自十一月十九日起；固定九月，首周日决定周序，日期可能性不假定任意年份任意历法
theorem newSeptemberDay (sun year : Nat) (h : 1 ≤ sun) (k : sun ≤ 7) :
    (2026 ≤ year ∧ fullFri sun = 22 ↔ 2025 < year ∧ sun = 3) ∧
    thirdFri sun ≠ 22 ∧ (thirdFri sun = 21 ↔ sun = 2) := by
  unfold fullFri thirdFri
  split <;> omega

--@ 21036 20889 20968 | 九月识字月须推荐以设立宣传项目来纪念。仅有护眼特别关注、脑动脉瘤月适当纪念和泛化的识字倡议仍缺该项 | 比较三公告要求的内容，固定各年度指定和其他文字齐全，不要求社会实际举办
theorem literacyContent (sight brain general programs : Bool) :
    ((sight ∧ brain ∧ general) ∧ ¬ (sight ∧ brain ∧ general ∧ programs) ↔
      sight ∧ brain ∧ general ∧ ¬ programs) := by grind


def garden (firstSun day : Nat) := firstSun ≤ day ∧ day < firstSun + 7

--@ 20890 20891 20885 21011 21035 21102 | 六月园艺周首日是教师日，下一日界以第二个周日为开区间上界。儿童、消防追思、步行和种族友谊四项必须同日，不能给每日期只留一个主题 | 时间覆盖模型，主题栏容量假设非法定，四项每项要求年度指定同一个周日
theorem juneCapacity (s children fire walk amity : Nat)
    (h : children = s + 7) (j : fire = s + 7) (k : walk = s + 7)
    (r : amity = s + 7) :
    garden s s ∧ ¬ garden s children ∧
    (children = fire ∧ fire = walk ∧ walk = amity) := by
  unfold garden
  omega

def firstMon (s : Nat) := if s = 7 then 1 else s + 1
def firstWed (s : Nat) := if 4 < s then s - 4 else s + 3

--@ 20890 20965 21020 21071 | 园艺周内退役军人日与非营利组织日恰有其一，公务员表彰日是否同在取决于首周日是否晚于四号 | 分别是第一、第二周一及第一周三，周日起算
theorem mondaySwap (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    (garden s (firstMon s) ↔ ¬ garden s (firstMon s + 7)) ∧
    (garden s (firstWed s) ↔ s ≤ 4) ∧
    (garden s (firstMon s + 7) ↔ s = 7) := by
  unfold garden firstMon firstWed
  split <;> split <;> omega

--@ 20890 20977 21074 | 六月七日新增公告每年都在园艺周，九日塞耶纪念日仅在首周日晚于二号时同处该周 | 2025 c.5 六月六日生效，按2025及以后各六月，不倒推既往义务
theorem juneChange (y s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    ((2025 ≤ y ∧ garden s 7) ↔ 2025 ≤ y) ∧
    (garden s 9 ↔ 2 < s) := by
  unfold garden
  omega

def schoolFlag (month day : Nat) :=
  (month = 3 ∧ day = 27) ∨ (month = 11 ∧ day = 10)
def publicFlag (month day : Nat) :=
  (month = 8 ∧ day = 4) ∨ (month = 9 ∧ day = 18) ∨ (month = 12 ∧ day = 13)

--@ 21010 21052 21063 21051 21057 | 五件旗帜建议中，意裔退伍军人周年和陆战队日须明提公校等地活动，另三件只就公众活动建模。统用仅提公众活动的稿件恰漏前两项学校表述 | 只审文字，均已推荐展示国旗；海岸警卫队、空军、国民警卫队三事项完整，未把建议变成悬旗义务
theorem flagCopy (m d : Nat) :
    (((schoolFlag m d ∨ publicFlag m d) ∧ ¬ publicFlag m d) ↔
      (m = 3 ∧ d = 27) ∨ (m = 11 ∧ d = 10)) := by
  unfold schoolFlag publicFlag
  omega

--@ 21060 21066 21093 21012 | 五月第二周日纪念紧急响应人员，次日起七天的合理努力期含第三周日且含警察纪念日，但不含前一纪念日 | 对 following 采用紧接翌日起算。警察纪念日固定十五日，比较三个指定日；仅救援等三类人员合理努力，不保证办成
theorem responseWindow (s d : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    ((s + 8 ≤ d ∧ d ≤ s + 14) ∧
        (d = s + 7 ∨ d = s + 14 ∨ d = 15) ↔ d = s + 14 ∨ d = 15) := by omega

def withinPolice (s day : Nat) :=
  let start := if s = 1 then 15 else s + 7
  start ≤ day ∧ day < start + 7

--@ 21034 21012 21017 20864 21072 | 五月执法纪念月中，含警察纪念日的警察周只在首周日为一号时等于按完整周排定的家庭周及访视护士周，其他年二者不交 | 其中第三周采用周日起算的第三完整周；写明解释，不强定法规未指定的周界
theorem policePlacement (s d : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    withinPolice s 15 ∧
    (withinPolice s d → 1 ≤ d ∧ d ≤ 31) ∧
    ((withinPolice s d ∧ s + 14 ≤ d ∧ d < s + 21) ↔ s = 1 ∧ 15 ≤ d ∧ d ≤ 21) := by
  unfold withinPolice
  dsimp
  split <;> omega


--@ 20985 21000 21106 21006 21078 | 十月残障就业指定为首个完整周，与按一日至七日解释的员工参与周和安全周同起仅在周日开月。独立生活中心日在交集，跨进第二周堆肥宣传期的天数随首周日变化 | 周日开完整周，另三周按七日块，不对未定义的周作强制解释
theorem fullOctober (s d : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    ((garden s d ∧ 8 ≤ d ∧ d ≤ 14) ↔ 8 ≤ d ∧ d ≤ s + 6) ∧
    (s = 1 ↔ s + 6 ≤ 7) ∧ (garden s s ∧ 1 ≤ s ∧ s ≤ 7) := by
  unfold garden
  omega

--@ 20985 21076 21097 21006 | 十月首周六和首周日分别有独立指定，均可落在校工日，唯首周六落在该日时校工日必在完整就业周外 | 首周日起一个完整周，校工日为二日
theorem custodian (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    let sat := if s = 1 then 7 else s - 1
    (sat = 2 ↔ s = 3) ∧ (sat = 2 → ¬ garden s 2) ∧
    (s = 2 → garden s 2 ∧ sat ≠ 2) := by
  unfold garden
  dsimp
  split <;> omega

--@ 20992 20986 21084 | 十月末日同时在两个整月倡议内。月底漏向学校建议活动或漏全生命周期特别关注时，泛化的适当纪念不能补齐三条 | 模拟按日查公告内容。已具备头伤月等适当纪念建议。日期为当月第几日，不要求公众服从
theorem octoberText (d : Nat) (school stages general : Bool) (k : d ≤ 31) :
    ((general ∧ ¬ (general ∧ stages ∧ (31 ≤ d → school))) ↔
      general ∧ (¬ stages ∨ d = 31 ∧ ¬ school)) := by grind

--@ 21037 21077 21023 21050 | 三月末至四月末摩托车安全期采用首尾末七日时，三月最后完整护理教育周仅在三月三十一日是周六时全落入。四月倒数第二完整护士周与嗓音周均落入 | 连续计日。三月三十一日记31，四月底61。末个周六取合法区间。两个指定月按自然日衔接
theorem nursingWindows (lastMarch lastApril : Nat)
    (h : 25 ≤ lastMarch) (k : lastMarch ≤ 31)
    (a : 55 ≤ lastApril) (b : lastApril ≤ 61) :
    (25 ≤ lastMarch - 6 ∧ lastMarch ≤ 61 ↔ lastMarch = 31) ∧
    (25 ≤ lastApril - 13 ∧ lastApril - 7 ≤ 61) ∧
    (25 ≤ 31 + 16 ∧ 31 + 22 ≤ 61) := by omega

--@ 21108 21050 21095 | 四月第三周一前的响应人员日落入十六日起七日的嗓音周当且仅当首周一在三日以后或正逢三日。第四周日落入则仅能是二十二日 | 采用2016年第79章指定，不与同号83章五月倡议合并
theorem aprilSundays (mon : Nat) (h : 1 ≤ mon) (k : mon ≤ 7) :
    let responder := mon + 14 - 1
    let fourth := if mon = 1 then 28 else mon - 1 + 21
    (garden 16 responder ↔ 3 ≤ mon) ∧
    (garden 16 fourth ↔ mon = 2) ∧ (garden 16 fourth → fourth = 22) := by
  unfold garden
  dsimp
  split <;> omega

--@ 21018 21095 21005 21109 | 四月二十四日两项固定纪念，加上第四个周五或周日时可三重，不能四重 | 按公告主题独立占位，不假设多主题互斥
theorem fourthFridayOrSunday (fri : Nat) (h : 1 ≤ fri) (k : fri ≤ 7) :
    let sun := if fri ≤ 5 then fri + 2 else fri - 5
    (fri + 21 = 24 ↔ fri = 3) ∧
    (sun + 21 = 24 ↔ fri = 1) ∧
    ¬ (fri + 21 = 24 ∧ sun + 21 = 24) := by
  dsimp
  split <;> omega

--@ 21007 20952 21025 21053 | 四月公共卫生、学校图书媒体、自闭症和议事法四个月度公告都要求推荐适当纪念。只核任一文字不检四主题会恰好放过具备一至三项的草案 | 按各主题连同推荐均完备计一项，限定这四项；数量不等于法定文件份数
theorem aprilQuorum (health media autism procedure : Bool) :
    let n := health.toNat + media.toNat + autism.toNat + procedure.toNat
    (0 < n ∧ ¬ (health ∧ media ∧ autism ∧ procedure) ↔ 1 ≤ n ∧ n ≤ 3) := by
  cases health <;> cases media <;> cases autism <;> cases procedure <;> decide

--@ 20957 21040 21108 20976 20983 21024 21080 | 五月敬老、美化和善举三种特别推荐不能由安全带和囊性纤维化等月的一般纪念建议替代。即使其余六项完整，仍可能独缺同号的善举项 | 固定月份和其他用语合格。2016年第83章的有关帮助他人自立的倡议，与79章四月日期独立
theorem kindnessCopy (senior beautify help belt fibrosis lupus mothers : Bool) :
    let general := belt ∧ fibrosis ∧ lupus ∧ mothers
    let complete := general ∧ senior ∧ beautify ∧ help
    (general ∧ ¬ complete ↔ general ∧ (¬ senior ∨ ¬ beautify ∨ ¬ help)) ∧
    (general ∧ senior ∧ beautify → (¬ complete ↔ ¬ help)) := by grind

--@ 20856 20960 20989 21061 21096 20971 | 五月末四项指定中，二十三日两项及二十四日均早于最后周二，二十五日失踪儿童日可相交。末周二必属按末七日解释的艺术周 | 每一固定主题均要求年度指定。艺术周另要求倡议展出等，非强制展出
theorem mayTuesday (tue d : Nat) (h : 25 ≤ tue) (k : tue ≤ 31) :
    (d = tue ∧ (d = 23 ∨ d = 24 ∨ d = 25) ↔ tue = 25 ∧ d = 25) ∧
    (d = tue → garden 25 d) := by
  unfold garden
  omega


--@ 20938 21050 | 四月地球周的日期可以选择。固定为四月十六日起的嗓音周会排除其他排期，两周无法相交恰在首日不晚于九日或不早于二十三日 | 假设月内任意连续七天，固定其他公告内容，未称地球周已有指定起日
theorem earthChoice (s : Nat) (h : 1 ≤ s) (k : s + 6 ≤ 30) :
    ((∃ d, garden s d ∧ garden 16 d) ↔ 10 ≤ s ∧ s ≤ 22) ∧
    (s ≠ 16 → ∃ d, garden s d ∧ ¬ garden 16 d ∧ 1 ≤ d ∧ d ≤ 30) := by
  unfold garden
  constructor
  · constructor
    · rintro ⟨d,h1,h2⟩
      omega
    · intro hr
      by_cases p : s ≤ 16
      · exact ⟨16, by omega⟩
      · exact ⟨s, by omega⟩
  · intro ne
    by_cases p : s < 16
    · exact ⟨s, by omega⟩
    · exact ⟨s + 6, by omega⟩

--@ 20973 21002 | 银发议会的第三个周三、四、五按各自序数解释不一定连续。仅当十一月首周三在前五日内连续，慈善日命中其中一天当且仅当首周三为一、六或七日 | 原文还可能按第三个周三及其后两日理解，检验两法差异，不决定正确解释
theorem threeDays (wed : Nat) (h : 1 ≤ wed) (k : wed ≤ 7) :
    let thu := if wed = 7 then 1 else wed + 1
    let fri := if 5 < wed then wed - 5 else wed + 2
    (thu + 14 = wed + 15 ∧ fri + 14 = wed + 16 ↔ wed ≤ 5) ∧
    (wed + 14 = 15 ∨ thu + 14 = 15 ∨ fri + 14 = 15 ↔ wed = 1 ∨ 6 ≤ wed) := by
  dsimp
  split <;> split <;> omega

--@ 20857 21030 21065 20982 21014 | 教育周可排十月或十一月。要求避开十一月两项月度指定会强制选择十月，只避开地理和临终关怀两项同排的第二周则仍可排十一月 | 任取整月内七日，第二周按八至十四日。回避为假设的行政目标，条文并无排斥
theorem educationPlan (m start : Nat)
    (h : (m = 10 ∧ start + 6 ≤ 31) ∨ (m = 11 ∧ start + 6 ≤ 30)) (k : 1 ≤ start) :
    (¬(m = 11 ∧ start ≤ 30) ↔ m = 10) ∧
    (¬(m = 11 ∧ start ≤ 14 ∧ 8 ≤ start + 6) ↔ m = 10 ∨ start = 1 ∨ 15 ≤ start) := by omega


--@ 21098 21038 21092 21049 21107 | 一月跟踪骚扰关注月内，第三周的周三与第四个周三相隔七日，后者进入儿童营养周仅在首周三为四至七日。潘恩日总属营养周但不与第四周三重合 | 第三周按十五至二十一日、末周按二十五至三十一日。第四周三的反言语欺凌倡议不设学生强制誓约
theorem january (wed : Nat) (h : 1 ≤ wed) (k : wed ≤ 7) :
    let j := wed + 14
    let n := wed + 21
    (15 ≤ j ∧ j ≤ 21 ∧ n = j + 7) ∧
    (garden 25 n ↔ 4 ≤ wed) ∧ (garden 25 29 ∧ n ≠ 29) ∧
    (1 ≤ j ∧ n ≤ 31) := by
  unfold garden
  dsimp
  omega

--@ 21094 21039 21085 21042 | 七月第三周六的选举纪念日进入第三周日起的预防周仅在月首为周日。十八日纪念日也可落入该周，两项同在周内时不同日 | 七月整月疼痛综合征倡议照常，限年度公告的月内日期组合
theorem july (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    let sat := if s = 1 then 21 else s + 13
    (garden (s + 14) sat ↔ s = 1) ∧
    (garden (s + 14) 18 ↔ s ≤ 4) ∧
    (garden (s + 14) sat → sat ≠ 18) ∧
    1 ≤ s + 14 ∧ s + 20 ≤ 31 := by
  unfold garden
  dsimp
  split <;> omega

--@ 20850 20969 21088 21054 21033 | 八月首七日两周公告及首个周五青年主题俱全仍可能缺公务员成就纪念。把纪念只排到月底加勒比周内的过量用药关注日不能补正 | 首末周暂用首末七日。固定一次适当纪念，12CC另称应纪念但未指明负责主体
theorem augustProgram (fri event : Nat) (h : 1 ≤ fri) (k : fri ≤ 7) :
    (garden 1 fri ∧ garden 25 31) ∧
    (garden 25 event → ¬ garden 1 event) ∧
    (event = fri → garden 1 event) := by
  unfold garden
  omega

--@ 20868 21004 | 八月十四日同日指定，社保日附推荐适当纪念条款，自由树款未列同一推荐。要求两项都推荐会额外排除仅缺后者推荐的方案 | 以两项指定及自由树纪念文字已备为前提；仅比较明文推荐，不推禁止附加
theorem libertyCopy (social tree : Bool) :
    ((social ↔ (social ∧ tree)) ↔ (social → tree)) ∧
    (¬ (social ∧ tree) ∧ social ↔ social ∧ ¬ tree) := by grind


--@ 20855 21064 20897 | 新奥尔良日的公告须十二月发布。若安排在相邻次年一月八日纪念，则一月十五日金博士公告对象与该日相距一周，二月十二日林肯日与前者相距四周；把三者均在当日发布会错过明文月份 | 十二月指前一自然月，另两条未在本款写明同样发文月。不涉及法定假日或工资
theorem decemberIssue (year issue januaryBase : Nat) (h : year = issue + 1) :
    issue * 12 + 12 + 1 = year * 12 + 1 ∧ issue * 12 + 12 ≠ year * 12 + 1 ∧
    (januaryBase + 8 + 7 = januaryBase + 15) ∧
    januaryBase + 15 + 28 = januaryBase + 31 + 12 := by omega

--@ 20950 20937 20897 20855 | 四项学校倡议中，联邦宪法日、州宪法日要求学校等地，林肯日与新奥尔良日明确公校等地。仅使用泛称学校的统一文案在后两项缺少明指 | 取文字核查，不裁定一般学校表述能否实质满足；后两款保留州长酌情内容
theorem schoolWording (month day : Nat) :
    let publicSchools := (month = 1 ∧ day = 8) ∨ (month = 2 ∧ day = 12)
    let schools := (month = 9 ∧ day = 17) ∨ (month = 10 ∧ day = 25)
    ((publicSchools ∨ schools) ∧ month ≤ 6 ↔ publicSchools) ∧
    ((publicSchools ∨ schools) ∧ 6 < month ↔ schools) := by
  dsimp
  omega

--@ 20884 21028 20999 21041 21079 | 六月第三周六护航舰日早于末周六战列舰追思日。六月二十七日步兵团纪念可与末周六或同日指定的两个第四周日重合，但三类不能齐重合 | 六月三十天，给定首个周六日期；按年度公告义务的日期对象
theorem navalWeekend (sat : Nat) (h : 1 ≤ sat) (k : sat ≤ 7) :
    let last := if sat ≤ 2 then sat + 28 else sat + 21
    let fourth := if sat = 7 then 22 else sat + 22
    sat + 14 < last ∧ (last = 27 ↔ sat = 6) ∧
    (fourth = 27 ↔ sat = 5) ∧ last ≠ fourth := by
  dsimp
  split <;> split <;> omega

--@ 21044 21087 20979 21091 21067 21009 | 九月十一日团结日遇第二周六，当且仅当二十五日共济失调倡议也遇第四周六两主题。此时紧随的是金星母亲与家庭日 | 月底最后周日，金星旗属推荐内容。只核两日期联动
theorem pairedSaturdays (sat : Nat) (h : 1 ≤ sat) (k : sat ≤ 7) :
    let firstSun := if sat = 7 then 1 else sat + 1
    let lastSun := if firstSun ≤ 2 then firstSun + 28 else firstSun + 21
    (sat + 7 = 11 ↔ sat + 21 = 25) ∧
    (sat + 21 = 25 → lastSun = 26) ∧ 24 ≤ lastSun ∧ lastSun ≤ 30 := by
  dsimp
  split <;> split <;> omega

--@ 21003 21009 20876 21104 | 四月五日和九月末周日明列州议会大厦显著展示金星旗的建议。四月九日两项追思的适当纪念没有相同明文，不能作为前两项的日期替代 | 以两月所列四主题为域，仅比较推荐语，没有推断实际悬挂义务
theorem goldStar (d m lastSun : Nat) (a : 24 ≤ lastSun) (b : lastSun ≤ 30) :
    let flag := (m = 4 ∧ d = 5) ∨ (m = 9 ∧ d = lastSun)
    let other := m = 4 ∧ d = 9
    ((flag ∨ other) ∧ ¬ flag ↔ other) ∧ (flag → d < 9 ∨ 23 < d) ∧
    (flag ∧ m = 9 → d ≤ 30) := by
  dsimp
  omega

--@ 21062 21019 21082 20896 20967 20937 | 十月按十五至二十一日解第三周时，白杖日和生物医学日是端点。第三周日落在端点时，第四周六绝非州宪法日 | 分离月内固定日期和星期排名，第三周解释为假设
theorem octoberDependence (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    let sat := if s = 1 then 28 else s + 20
    garden 15 (s + 14) ∧
    ((s + 14 = 15 ∨ s + 14 = 21) → sat ≠ 25) ∧
    (sat = 25 ↔ s + 14 = 19) := by
  unfold garden
  dsimp
  split <;> omega


/- The two variables below encode textual targets of non-extension,
   never an order to disregard a judgment. -/

def namedTarget (judged other : Nat) := other = judged
def distinctTarget (judged other : Nat) := other ≠ judged

--@ 30222 33319 | 收购法第13节的said指回被裁对象；开发法第19节明列其他人或情形。同一关系表上两个目标谓词互补，若把前者机械译成恢复同一适用，会在已否定的点要求恢复 | 同一无效裁判事实作措辞实验，不假定两章管同一交易，不把不影响等同法定恢复
theorem targetIndex (judged candidate : Nat) :
    (namedTarget judged candidate ↔ ¬ distinctTarget judged candidate) ∧
    ¬ (distinctTarget judged candidate ∧ namedTarget judged candidate) ∧
    (¬ ∃ remains : Bool, remains = false ∧ (namedTarget judged judged → remains = true)) := by
  unfold namedTarget distinctTarget
  grind

--@ 30222 30217 | 同一编号裁判若改用非扩散解释则存在保留首点无效的结果，而证券法的其他适用另受可独立实施条件约束 | 不扩散按原已无效点维持假表示，另一点为独立可实施时才触发后章明文，不宣告有效
theorem propagation (oldOther independent : Bool) :
    (∃ first second : Bool, first = false ∧ second = oldOther ∧
      (independent → second = oldOther)) ∧
    ((oldOther ∧ ¬ (oldOther ∧ independent)) ↔ oldOther ∧ ¬ independent) := by
  exact ⟨⟨false, oldOther, rfl, rfl, fun _ => rfl⟩, by grind⟩

--@ 27493 30217 31162 38942 | 搬迁补偿、证券、管制物及外州保险人四章均限其余可独立实施的适用。若逐章删去该限定，额外纳入的数量恰为不能独立实施的章数 | 四个独立裁判请求，每章固定一项已被否定及一项其他适用，比较明文保护触发，不断言不受保护即无效
theorem workableRemainder (relocate securities controlled foreignCo : Bool) :
    let count := relocate.toNat + securities.toNat + controlled.toNat + foreignCo.toNat
    let over := (!relocate).toNat + (!securities).toNat + (!controlled).toNat + (!foreignCo).toNat
    count + over = 4 ∧ (over = 0 ↔ relocate ∧ securities ∧ controlled ∧ foreignCo) := by
  cases relocate <;> cases securities <;> cases controlled <;> cases foreignCo <;> decide

--@ 28175 30614 28228 | 船舶法仅及一至十八节，食品相关条款仅及一百一十八至一百三十一节且提及据此颁定规定。交通执法章无相同节号截断 | 分章各有一项适用已判无效，给定本章实际存在的节号，比较其他对象保护明文；不推定章外效果
theorem citedRanges (boat food traffic : Nat)
    (a : 1 ≤ boat) (b : 1 ≤ food) (c : 1 ≤ traffic) :
    ((¬ (1 ≤ boat ∧ boat ≤ 18) ∨ ¬ (118 ≤ food ∧ food ≤ 131)) ∧ 1 ≤ traffic ↔
     18 < boat ∨ food < 118 ∨ 131 < food) ∧
    (118 ≤ food ∧ food ≤ 131 → food > 18) ∧ food ≠ 0 := by omega

--@ 19323 23741 24808 23240 | 不同可分条款触发有别。假定有管辖权法院已判条款违宪，教育贷款、历史区和农地三款的法院条件均可到达，卷烟税章另限美最高院或州最高司法法院的终局文书 | 建模四宗各自诉讼的法院门槛，不套用到全部可分性。只比较同为违宪裁判的子域
theorem forumGate (competent finalOrder federalTop stateTop : Bool) (hq : competent) :
    (competent ∧ ¬ (finalOrder ∧ (federalTop ∨ stateTop)) ↔
     ¬ finalOrder ∨ (¬ federalTop ∧ ¬ stateTop)) := by grind

--@ 23524 38926 39041 | 税收上限明列适用无效，费率章列条文单位，保险协定列不可执行。仅适用判废且条文未废的实例只能触发第一种明文列举 | 固定有管辖法院，三章分别取同类事实。逐项布尔输入代表条文本身无效、特定适用无效、协定语句不可执行
theorem threeTriggers (clause application enforcement : Bool) :
    (((clause ∨ application) ∧ ¬ clause ∧ ¬ enforcement) ↔
       application ∧ ¬ clause ∧ ¬ enforcement) ∧
    (clause → (clause ∨ application)) := by grind

--@ 35362 35386 35425 29069 | 私营劳动关系、劳动争议两章明示其他人或情形，网络司机章另点名实体。野生动物章列无效、违宪、不能运作，且指其他人和条件。按严格连接词比较时，单轴变更会改变选中范围 | 劳动条款与野生动物条款各自独立。把实体当人的一类，实体口径是否由总则覆盖留白，末条and按严格合取作敏感性实验
theorem severedDimensions (person entity situation : Bool) (hh : entity → person) :
    ((person ∨ entity ∨ situation) ↔ person ∨ situation) ∧
    (((person ∨ situation) ∧ ¬ (person ∧ situation)) ↔
       (person ∧ ¬ situation) ∨ (situation ∧ ¬ person)) := by grind


-- Accompanying session law for the next tests:
-- https://malegislature.gov/Laws/SessionLaws/Acts/2025/Chapter9 §§ 45–47, 135.
def seniorOld (res vol ma medicare : Bool) (now birthday : Nat) : Prop :=
  res ∧ vol ∧ birthday ≤ now ∧ ((ma ∧ medicare) ∨ (ma ∧ ¬ medicare))
def seniorNew (res vol ma medicare : Bool) (now birthday : Nat) : Prop :=
  res ∧ vol ∧ birthday ≤ now ∧ ma ∧ medicare
def seniorDated (res vol ma medicare : Bool) (now birthday : Nat) : Prop :=
  if now < 2026 * 12 then seniorOld res vol ma medicare now birthday
  else seniorNew res vol ma medicare now birthday

--@ 33103 | 2025年第9章第45、47、135节修订后，沿用修订前资格筛选多选者恰是2026年元旦起已到六十五岁生日月且仅享MassHealth的本州自愿者 | 118E第9D节旧版与单行法合读，月编号为十二乘年加零基月。ma为完整XIX福利资格，medicare为完整所需A和B资格，单一部分不够；保留资金、联邦参与和协议等条件，维持参保另核实际加入
theorem scoTransition (res vol ma medicare : Bool) (now birthday : Nat) :
    (seniorOld res vol ma medicare now birthday ∧ ¬ seniorDated res vol ma medicare now birthday ↔
     2026 * 12 ≤ now ∧ birthday ≤ now ∧ res ∧ vol ∧ ma ∧ ¬ medicare) ∧
    (seniorDated res vol ma medicare now birthday → seniorOld res vol ma medicare now birthday) := by
  unfold seniorDated seniorNew seniorOld
  split <;> grind

--@ 33103 | 即便生日月首日已满足年龄，服务计划定义的十九或十八改为且与个人资格双重门仍不同。两种计划口径恰在只有一类覆盖时有差别 | 2025年第9章第46、135节。计划层面的两类覆盖不等于逐笔服务均须双重付款，个人ma为完整XIX、medicare须完整A和B资格，维持参保另核实际加入
theorem scoTwoLevels (nineteen eighteen bothPerson : Bool) (birthday : Nat) :
    (((nineteen ∨ eighteen) ∧ ¬ (nineteen ∧ eighteen)) ↔ nineteen ≠ eighteen) ∧
    (seniorNew true true true bothPerson birthday birthday ↔ bothPerson) ∧
    (nineteen ∧ eighteen ∧ ¬ bothPerson → ¬ seniorNew true true true bothPerson birthday birthday) := by
  unfold seniorNew
  grind

--@ 18696 30222 | 总则第十一款只保其他有效部分，若立法明旨或上下文不容则不强套。不能以总则反推收购法已被判废的适用本身必有效 | 固定裁判及范围；给定一件其他条文，区分其本来有效性，未决解释不在此裁断
theorem defaultSavings (intentConflict contextConflict otherValid : Bool) :
    let useDefault := ¬ intentConflict ∧ ¬ contextConflict
    (useDefault ∧ otherValid ↔ otherValid ∧ ¬ (intentConflict ∨ contextConflict)) ∧
    (useDefault → ∃ first second : Bool, ¬ first ∧ second = otherValid ∧
      (otherValid → second) ∧ ¬ (namedTarget 1 1 → first)) := by
  unfold namedTarget
  constructor
  · grind
  · intro _
    exact ⟨false, otherValid, by grind⟩

--@ 18531 18542 18553 18564 | 州徽银星与州旗白星规则有专门变更，州长旗沿用白星但为三角；合格州印的无色印文仍可有效 | 州旗不含海事旗。其他图纹、两面及印章制作均合规，银与白作文本字段区别，不判断颜料效果
theorem insignia (silver white rectangle triangle color engraved : Bool)
    (s : ¬ (silver ∧ white)) (f : ¬ (rectangle ∧ triangle)) :
    let stateFlag := white ∧ rectangle
    let governorFlag := white ∧ triangle
    (stateFlag → ¬ silver ∧ ¬ governorFlag) ∧
    (governorFlag → ¬ stateFlag ∧ ¬ silver) ∧
    (engraved ∧ ¬ (engraved ∧ color) ↔ engraved ∧ ¬ color) := by grind

--@ 20224 | 州警技能标准规章的授权在第56至68节含两端且须由该上校发执照。仅匹配编号不够 | 只取特别州警、技能目的及必要性已具备的裁量范围
theorem specialPolice (sectionNo : Nat) (commissioned : Bool) :
    ((commissioned ∧ 56 ≤ sectionNo ∧ sectionNo ≤ 68) ∧
      ¬ (commissioned ∧ 56 < sectionNo ∧ sectionNo < 68) ↔
      commissioned ∧ (sectionNo = 56 ∨ sectionNo = 68)) := by grind

--@ 21775 | 州议会多立克大厅划设并维护区域，不替代历史委员会管理及主编指导展品的双重安排 | 排除其他用途，仅查指定作品和法定分工，假设区域适当
theorem exhibit (setAside maintain commission chief display : Bool) :
    (setAside ∧ maintain ∧ display ∧ ¬ (setAside ∧ maintain ∧ commission ∧ chief ∧ display) ↔
      (setAside ∧ maintain ∧ display) ∧ (¬ commission ∨ ¬ chief)) := by grind

--@ 21827 | 选票法委员会及记录保存委员会纳入州务卿部门后，权限或职责总量不减不足以满足各机关原有权责不减 | 只看同类可计权责项目数的必要条件，假设无其他法令，给一项从首机关移至另一机关
theorem placement (first second : Nat) (h : 0 < first) :
    (first - 1) + (second + 1) = first + second ∧ ¬ (first ≤ first - 1 ∧ second ≤ second + 1) := by omega

--@ 22691 22767 | 团体健康险立法目的所列公职范围，伍斯特县例外不等于排除同地市镇或州职员 | 仅比较两个目的条款的雇主分类，不推资格、地方采纳或当前县政府状态
theorem countyOnly (state county municipal district worcester : Bool) :
    ((state ∨ county ∨ municipal ∨ district) ∧ ¬ (state ∨ (county ∧ ¬ worcester) ∨ municipal ∨ district)
      ↔ county ∧ worcester ∧ ¬ state ∧ ¬ municipal ∧ ¬ district) := by grind


--@ 24855 24844 | MTDC初次任命须从生效日在基金会董事会的合格人中选。原董事虽有八人但一人资格欠缺即不够配置三个一年、三个三年及两个五年席位 | 八席兼容性另假定已满足，仅作必要人数检验。第9节指第3节，现第2节有人员条件，未擅改旧转引或重启初选
theorem foundingPool (incumbents unqualified : Nat) (h : unqualified ≤ incumbents) :
    (3 + 3 + 2 ≤ incumbents - unqualified ↔ 8 + unqualified ≤ incumbents) ∧
    (incumbents = 8 ∧ 0 < unqualified → incumbents - unqualified < 8) := by omega

def permitTime (comments : Bool) : Nat := if comments then 210 else 180

--@ 25568 25569 25570 25574 | 逾期许可不能凭空扩张主管权。无州法豁免请求等排除情形时，同一第181至210日区间只有不需公众评论的分支逾期 | 固定既有州权限、合格地点及环评、无禁区、无第4节例外且无延期。完整通知次日第1日，比较未作终局处理至日终后的首个逾期日号
theorem permitWindow (jurisdiction waiver : Bool) (day : Nat) :
    ((jurisdiction ∧ ¬ waiver ∧ permitTime false < day) ∧
      ¬ (jurisdiction ∧ ¬ waiver ∧ permitTime true < day) ↔
      jurisdiction ∧ ¬ waiver ∧ 181 ≤ day ∧ day ≤ 210) := by
  simp [permitTime]
  grind

--@ 25571 25572 25574 | 上级机关前置行动经认定必要时须延期，申请人不及时补件等另可阻断默示核准。联邦授权必需的法律条件不因这两类时钟处理改变 | 假定本案属于第2节、无其他延期。机关已及时认定不全且妥善通知时才置incomplete，misleading和change均含完整机关认定，独立实体条件需另外满足
theorem retainedCondition (prior incomplete reply misleading change federal : Bool) :
    let barred := (incomplete ∧ ¬ reply) ∨ misleading ∨ change
    let temporal := ¬ prior ∧ ¬ barred
    (temporal ∧ ¬ (temporal ∧ federal) ↔
      ¬ prior ∧ (¬ incomplete ∨ reply) ∧ ¬ misleading ∧ ¬ change ∧ ¬ federal) := by
  grind

--@ 25570 25573 | 获准后三日内按要求申报，申报日启动救济期，不能一律用原许可期限届满日替代 | 固定有效默示许可、正常通知、手续及邮寄完备。取届满次日起三日，行政复审不套原许可时限
theorem permitAppeal (endDay filed : Nat)
    (a : endDay < filed) (b : filed ≤ endDay + 3) :
    1 ≤ filed - endDay ∧ filed - endDay ≤ 3 ∧ filed ≠ endDay := by omega

--@ 28385 28383 | 按现有节序倒数七节与按38至44整数区间连同插节读取，联邦报偿申请规则恰在38至41节的合格开支分歧。43D本身要求咨询制规覆盖38至43C，两种报偿读法均含该制规节 | 仅比较文本窗口。将43A至43D分列序号44至47，44节记48。不裁定历史立法意旨或实际开支
theorem properClaim (pos : Nat) (eligible : Bool) :
    let count := eligible ∧ 42 ≤ pos ∧ pos ≤ 48
    let number := eligible ∧ 38 ≤ pos ∧ pos ≤ 48
    ((number ∧ ¬ count) ↔ eligible ∧ 38 ≤ pos ∧ pos ≤ 41) ∧
    (pos = 47 ∧ eligible → count ∧ number) ∧
    ((38 ≤ pos ∧ pos ≤ 46) ∧ ¬ (42 ≤ pos ∧ pos ≤ 48) ↔ 38 ≤ pos ∧ pos ≤ 41) := by grind

--@ 28450 | 举办音乐会属裁量，若已建议拨款仍须在年度预算估算中列入，完全未列仅在建议额为零时金额相符 | 仅比较该用途估算项目，不强制演出或批准拨款
theorem concertEstimate (recommended listed : Nat) (performed : Bool) :
    ((listed = 0 ∧ listed = recommended) ↔ listed = 0 ∧ recommended = 0) ∧
    (0 < recommended ∧ ¬ performed ∧ listed = 0 → listed ≠ recommended) := by omega

--@ 28470 | 查尔斯河盆地港务人员增加职责须兼容法律且经委员会认为适宜，职级报酬不因附加职责有无自动改变 | 固定来自环境执法机构且任命有效，工资按该职级已定额；仅论本条裁量与薪额
theorem harborAssignment (legal expedient : Bool) (rankPay supplement : Nat) :
    ((legal ∧ expedient) ∧ rankPay + supplement = rankPay ↔
      legal ∧ expedient ∧ supplement = 0) := by grind

--@ 29089 29127 | 全部林地的公共利益目标覆盖私有地。只管公地漏掉私地管理推广义务；课程安排与州长另派任务各有触发 | 限林务主管职责，管理推广与政策宣示分开，不给所有者新增强制课程
theorem forestry (publicLand privateLand courseAgreed taught assignment done : Bool) :
    (publicLand ∧ ¬ (publicLand ∧ privateLand ∧ (courseAgreed → taught) ∧ (assignment → done)) ↔
      publicLand ∧ (¬ privateLand ∨ courseAgreed ∧ ¬ taught ∨ assignment ∧ ¬ done)) := by grind

--@ 28317 28318 | 明知且故意销售替换件时，假标和失效是独立触发。先前损坏而无假标也可命中，双要件误译恰漏单支 | 固定其他非功能分支均否，真品牌与无授权仿冒条件已按定义判断，仅取销售行为，不判量刑
theorem restraintFraud (knowledge intent counterfeit damaged : Bool) :
    ((knowledge ∧ intent ∧ (counterfeit ∨ damaged)) ∧
     ¬(knowledge ∧ intent ∧ counterfeit ∧ damaged) ↔
      knowledge ∧ intent ∧ counterfeit ≠ damaged) := by grind


--@ 28383 28380 28385 | 已确认妨碍航行的潮水遗弃船舶清除属38至43C制规范围，按两种七节窗口都命中。联邦支付判断否定时，清除义务仍在，申请义务不随之成立 | 已确认对象和地点，制规另须必要性与咨询；清除后申请产权属裁量，申请报偿要求已支出
theorem harborDuty (obstruction spent proper consulted necessary : Bool) :
    let remove := obstruction
    let apply := spent ∧ proper
    let ruleReady := necessary ∧ consulted
    (remove ∧ ¬ apply ↔ obstruction ∧ (¬ spent ∨ ¬ proper)) ∧
    (necessary ∧ ¬ ruleReady ↔ necessary ∧ ¬ consulted) := by grind

--@ 34056 34042 31361 31363 | 转用卫生机关排妨权时，原先听证、通知和登记成立不等于排妨费用债务已成。仍需不履行、清除完毕并交账 | 仅取同属私人危险建筑之妨害，固定卫生命令有效、已届指定合理期限且有费用，排除上诉影响及留置问题
theorem nuisanceAccount (notice hearing recorded defaulted removed billed : Bool) :
    let base := notice ∧ hearing ∧ recorded
    let debt := base ∧ defaulted ∧ removed ∧ billed
    (base ∧ ¬ debt ↔ base ∧ (¬ defaulted ∨ ¬ removed ∨ ¬ billed)) ∧
    (debt → removed ∧ billed) := by grind

--@ 31183 31184 | 合同与职业纪律的单一理由屏障不同。仅为潜在机构提供州法不处罚的相关专业服务，可有纪律保护而无持照活动合同屏障 | 仅取第10节有效执照许可的合同及第11节持证专业人员，固定仅联邦禁止和仅该服务两理由，未判断合同最终效力
theorem professionalShield (prospective licensed permitted noStatePenalty : Bool) :
    let contract := licensed ∧ permitted
    let discipline := (prospective ∨ licensed) ∧ noStatePenalty
    (discipline ∧ ¬ contract ↔ (prospective ∨ licensed) ∧ noStatePenalty ∧
      (¬ licensed ∨ ¬ permitted)) ∧
    (prospective ∧ ¬ licensed ∧ noStatePenalty → discipline ∧ ¬ contract) := by grind

--@ 32016 | 主管部门认定两路资料任一提供代表性基线即可满足本条开工资料门，错误合取恰漏一路。施工期间日常驻场义务不被定期巡检替代 | 只核行政认定与监督频率，其他许可、专业资质与地方合作满足，不推完整许可
theorem projectReview (monitor study construction periodic resident : Bool) :
    ((monitor ∨ study) ∧ ¬ (monitor ∧ study) ↔ monitor ≠ study) ∧
    ((construction ∧ periodic ∧ ¬ (periodic ∧ resident)) ↔
      construction ∧ periodic ∧ ¬ resident) := by grind

--@ 38979 38971 | 两家以上合格医疗机构自保信托属于本章基金，以联邦要求拟规时只考虑政府机关漏掉准政府要求 | 固定机构资格及信托其他要求、两类相关要求均存在，考虑不等于保证通过
theorem fundRule (providers : Nat) (agencies quasi : Bool) :
    ((2 ≤ providers ∧ agencies) ∧ ¬ (2 ≤ providers ∧ agencies ∧ quasi) ↔
     1 < providers ∧ agencies ∧ ¬ quasi) := by grind

--@ 39873 | 机构基金法冲突优先仅及妨害本章目的的部分；笼统按存在冲突即全压倒会多及非妨害部分 | 按 specifically 所限口径，已尽可能选择不损害合同的解释；不延及联邦法
theorem limitedPriority (conflicts harmful : Nat) (h : harmful ≤ conflicts) :
    (conflicts - harmful = 0 ↔ conflicts = harmful) ∧
    (0 < harmful ∧ harmful < conflicts →
      0 < conflicts - harmful ∧ conflicts - harmful < conflicts) := by omega


--@ 34056 31361 31363 | 适用排妨命令的二十四小时是可另定合理时间的默认值，若指定更长，原截止到新截止之间尚不能仅因原时限过后而认定逾期清除成本前提成立 | 同一合格私宅妨害与有效命令，已通知，尚未履行，取整数小时，费用债务还待完工及交账
theorem reasonableTime (elapsed extension : Nat) (k : 24 < extension) (complete bill : Bool) :
    ((24 < elapsed ∧ ¬ (extension < elapsed)) ↔ 25 ≤ elapsed ∧ elapsed ≤ extension) ∧
    (elapsed ≤ 24 → ¬(extension < elapsed ∧ complete ∧ bill)) := by omega

--@ 21126 32077 24908 33739 | 档案及时流转要求制规；税务执行医保章在必要时须咨询后制规。农业部门表格与惩教锻炼规则则属授权。把四项一律列强制会误拒合法选择 | 四份行政行动分别考核，必要性独立给定，惩教项目若设仍须主管指导，不接触档案内容
theorem agencyChoice (records necessary consulted health forms sport : Bool) :
    let duty := records ∧ (necessary → consulted ∧ health)
    (duty ∧ ¬ (duty ∧ forms ∧ sport) ↔
       records ∧ (¬ necessary ∨ (consulted ∧ health)) ∧ (¬ forms ∨ ¬ sport)) := by grind

--@ 31753 | 卫生部门为自身或主管医院接受信托馈赠的授权与继受原受托人权责并行。非主管医院且非部门自用时不能仅凭该受赠分支推授权 | 限第67节受益对象及继受条款，不断定外部授权
theorem trustBeneficiary (own hospital inCharge retained : Bool) :
    ((own ∨ (hospital ∧ inCharge)) ∧ ¬ retained ↔
      (own ∧ ¬ retained) ∨ (hospital ∧ inCharge ∧ ¬ retained)) ∧
    (¬ own ∧ ¬ inCharge → ¬ (own ∨ (hospital ∧ inCharge))) := by grind

--@ 28584 | 牵引赛检出后在调查认定命令待定时，失格范围不只受检动物，业主、代表及其拥有或承租的动物均涉及 | 已确定受检和检出，针对参加或领奖两种。仅暂时失格，不据初步证据直接推目的违法
theorem interimEligibility (pending owner representative owned leased prize entry : Bool) :
    (pending ∧ (owner ∨ representative ∨ owned ∨ leased) ∧ (entry ∨ prize) ∧
      ¬(pending ∧ owned ∧ entry) ↔
      pending ∧ (owner ∨ representative ∨ owned ∨ leased) ∧ (entry ∨ prize) ∧
      (¬ owned ∨ ¬ entry)) := by grind

--@ 28669 | 最短圈养世代达二代时两只均满足法定家养定义。按平均代次会具体多纳一只未达标的场景；场所登记二月一日含当日 | 两只均须证明，经营者负担，登记日一月一日为1，其他登记、年度25元和显著张贴另计
theorem ranchListing (g h listed : Nat) :
    ((4 ≤ g + h ∧ ¬(2 ≤ g ∧ 2 ≤ h)) ↔
     (g ≤ 1 ∧ 4 ≤ g + h) ∨ (h ≤ 1 ∧ 4 ≤ g + h)) ∧
    (2 ≤ g ∧ 2 ≤ h ∧ 1 ≤ listed ∧ listed ≤ 32 ∧ ¬(listed ≤ 31) ↔
     2 ≤ g ∧ 2 ≤ h ∧ listed = 32) := by omega

--@ 28692 28716 | 赛章仍适用时，接触投注款或动物的其他人员均在合理统一费率执照范围；触犯竞速禁令者的法定处罚分支有罚款、监禁或并处，执照身份不是处罚前提 | 两节取截至2027年12月15日前的共同版本，不启用明示不生效的替代首段；仅取其他人员非列名子集，违法目的另证
theorem racingActs (before accessAnimal accessMoney violation fined jailed : Bool) :
    let license := before ∧ (accessAnimal ∨ accessMoney)
    let sanction := before ∧ violation ∧ (fined ∨ jailed)
    (license ∧ ¬ (before ∧ accessAnimal) ↔ before ∧ accessMoney ∧ ¬ accessAnimal) ∧
    (sanction ∧ ¬ license ↔ before ∧ violation ∧ (fined ∨ jailed) ∧ ¬ accessAnimal ∧ ¬ accessMoney) := by grind

--@ 32693 | 国际培训医师特别有限执照一年且至多续一次，累计三份连续一年期不属于该途径 | 已满足境外执业及第c款申请条件，仅同一执照连续整年期计数，申请资格不保证审批或无限制执照
theorem limitedRenewals (start renewed endYear : Nat) (k : renewed ≤ 1)
    (h : endYear = start + 1 + renewed) :
    endYear ≤ start + 2 ∧ (endYear = start + 2 ↔ renewed = 1) ∧ endYear < start + 3 := by omega

--@ 32206 | 非持照针灸师的专门称号限制，州内登记或经认定的外州同等证件仍与训练条件合用。把外州证件当全免会恰好多纳缺训练者 | 只审第b款第1项身份宣称，固定非医师；不扩展到e或f所护实际服务，不称获准使用针灸师头衔
theorem specialistTitle (localReg otherState equivalent trained : Bool) :
    let credential := otherState ∧ equivalent
    (((localReg ∧ trained) ∨ credential) ∧ ¬((localReg ∨ credential) ∧ trained) ↔
      otherState ∧ equivalent ∧ ¬ trained) := by grind


--@ 20851 21103 21031 20974 | 三月五日同有波士顿惨案公告和海蜂日指定，七日及八日又各有一项。任何七日窗只要覆盖五日和八日，便至少有四项、三个不同日期 | 只数这四项年度内容，窗口以月内某日起算。重合不使义务相互替代
theorem marchSlots (start : Nat) (a : garden start 5) (b : garden start 8) :
    garden start 7 ∧ 2 ≤ start ∧ start ≤ 5 ∧
    (if start ≤ 5 ∧ 5 < start + 7 then 2 else 0) + (if start ≤ 7 ∧ 7 < start + 7 then 1 else 0) +
      (if start ≤ 8 ∧ 8 < start + 7 then 1 else 0) = (4 : Nat) := by
  have c : garden start 7 := by unfold garden at *; omega
  exact ⟨c, by unfold garden at *; omega, by unfold garden at *; omega, by unfold garden at *; grind⟩

--@ 21008 20862 20953 20993 | 三月十二、十四、十六三指定日中，年长劳动者周按十五日起七天只含十六日；按第三完整周解释含十六日的充要条件为首周日不晚于二号 | 周日起算完整周。仅解释敏感性，未推定其他劳动权利
theorem marchBlock (s d : Nat) (a : 1 ≤ s) (h : d = 12 ∨ d = 14 ∨ d = 16) :
    (garden 15 d ↔ d = 16) ∧ (garden (s + 14) d ↔ d = 16 ∧ s ≤ 2) := by
  unfold garden
  omega

--@ 21059 21029 21043 21077 | 三月末完整护理教育周中，希腊独立日必在，越战纪念日有时在，民间保育团日只在末日为周六时在 | 三月最后一个周六为末日。用三天的共同入周条件区分全年固定日期和移动周
theorem lastNursingWeek (sat : Nat) (a : 25 ≤ sat) (b : sat ≤ 31) :
    garden (sat - 6) 25 ∧ (garden (sat - 6) 29 ↔ 29 ≤ sat) ∧
    (garden (sat - 6) 31 ↔ sat = 31) := by
  unfold garden
  omega

--@ 21101 20853 20950 21009 | 九月二日另要求建议上午九时零四分鸣教堂钟。十三日公校、十七日学校和末周日金星旗推荐俱全，仍不能弥补鸣钟时间错误 | 三项分别为巴里、宪法、金星家庭纪念。分钟自当日零时取，固定包含鸣钟建议且其他用语齐，不强使教堂鸣钟
theorem bellMinute (minute : Nat) (publicSchool schools gold : Bool) :
    let rest := publicSchool ∧ schools ∧ gold
    ((rest ∧ 540 ≤ minute ∧ minute < 600) ∧ ¬(rest ∧ minute = 9 * 60 + 4) ↔
      rest ∧ 540 ≤ minute ∧ minute ≤ 599 ∧ minute ≠ 544) := by grind

--@ 20848 20880 20897 21013 21015 | 二月首周日与四日USO可同日，二者必早于十二日林肯日和十四日双主题。按日期分桶存放五项，需三个桶仅在四日为首周日 | 日期键只能算桶，不能省去道格拉斯与先心病任一公告
theorem februaryKeys (s : Nat) (a : 1 ≤ s) (b : s ≤ 7) :
    s < 12 ∧ s < 14 ∧
    ((if s = 4 ∨ s = 12 ∨ s = 14 then 3 else 4 : Nat) = 3 ↔ s = 4) ∧
    (s = 4 → s + 8 = 12 ∧ s + 10 = 14) := by
  split <;> omega

--@ 20858 20846 20878 20966 | 二月十六、十九、二十的三项纪念不会落在二月末七日。误将末周固定为二十日至二十六日恰多纳团结日 | 末周指当月最后七日。对比假想固定周，三项日期分别是十六、十九和二十
theorem februaryEarly (len d : Nat) (h : len = 28 ∨ len = 29)
    (k : d = 16 ∨ d = 19 ∨ d = 20) :
    ¬ garden (len - 6) d ∧ (garden 20 d ↔ d = 20) := by unfold garden; omega

--@ 20874 20886 21018 21095 | 四月二十七校长日及二十八演习纪念若遇第四周五或第四周日，另一日必不遇另外一个，故两固定日期不能分别同时触发这两个周序指定 | 按一至七为首周五日期，周日同一历法。不压缩同日公告
theorem aprilPair (f : Nat) (a : 1 ≤ f) (b : f ≤ 7) :
    let sun := if f ≤ 5 then f + 2 else f - 5
    ¬ ((f + 21 = 27 ∨ sun + 21 = 27) ∧ (f + 21 = 28 ∨ sun + 21 = 28)) ∧
    ((f + 21 = 27 ∨ sun + 21 = 27) ↔ f = 6 ∨ f = 4) := by
  dsimp
  split <;> omega

--@ 20873 20879 21105 21075 | 五月首个周四的鲸鱼意识日可遇一日忠诚日、三日波兰宪法日或六日疾病日。重合时只有第一种另明提学校活动 | 按该四项明列建议比较，不从无建议推禁止，不改变三个固定日。五月六日取2022年第339章
theorem whaleText (thu : Nat) (h : 1 ≤ thu) (k : thu ≤ 7) :
    ((thu = 1 ∨ thu = 3 ∨ thu = 6) ∧ thu ≠ 1 ↔ thu = 3 ∨ thu = 6) ∧
    (thu + 6 ≤ 7 ↔ thu = 1) ∧ (thu = 3 → thu + 3 = 6) := by omega


--@ 20984 21027 20972 21069 | 按生效时间，七月二日新增主题自2026年七月首次落入，按日期检查会发现增加；按是否早于八日与是否在八日两格汇总，新旧结果则相同 | 比较一日军护、四日独立、八日解放三项加新项，保持旧三项不变。按2025年第32章十二月十七日生效
theorem julyInvariance (y d : Nat) :
    let old (day : Nat) := day = 1 ∨ day = 4 ∨ day = 8
    let changed (day : Nat) := old day ∨ (2026 ≤ y ∧ day = 2)
    ((changed d ∧ ¬ old d) ↔ 2026 ≤ y ∧ d = 2) ∧
    ((∃ i, old i ∧ i < 8) ↔ (∃ i, changed i ∧ i < 8)) ∧
    (changed 8 ↔ old 8) := by
  dsimp
  refine ⟨by omega, ⟨fun _ => ⟨1, by omega⟩, fun _ => ⟨1, by omega⟩⟩, by omega⟩

--@ 20882 21056 21094 | 七月二十二日肯尼迪与脆性X倡议同时落入第三周日起的预防周，除非月首本身为周日。只按日期去重会把该日两个固定义务压成一个 | 固定七日周；计这两项每日主题和一项周主题，未要求按主题分别印发文件
theorem julyPair (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    (garden (s + 14) 22 ↔ 2 ≤ s) ∧
    (2 + (if s + 14 ≤ 22 ∧ 22 < s + 21 then 1 else 0) =
       if s = 1 then 2 else 3) := by
  unfold garden
  split <;> split <;> omega

--@ 20867 20998 21011 | 退役消防集会日和童子军周均要求年度公告，但各自条款没有给月日。强制填日期才进入待办会漏掉两项，六月第二周日消防追思的日期不填补前者 | 将未内定日期编码为none，并不排除其他来源确定日期。按年度义务待办表检验
theorem undated (s : Nat) :
    let items : List (Option Nat) := [none,none,some (s + 7)]
    items.length = 3 ∧ (items.filterMap id).length = 1 ∧
    (items.filterMap id).head? = some (s + 7) := by simp

--@ 20980 20955 20870 20884 20999 | 六月预防周按第二个七日块不含二十日及二十五日。二十日遇第三周六与二十五日遇第四周日不可能同年发生 | 前两日分别为肌病及韩战纪念，移动日为护航舰、卡弗日。不据此增减主题
theorem juneCorrelations (s : Nat) (a : 1 ≤ s) (b : s ≤ 7) :
    let sat := if s = 1 then 21 else s + 13
    22 ≤ s + 21 ∧ s + 21 ≤ 28 ∧ ¬ garden 8 20 ∧ ¬ garden 8 25 ∧
    (sat = 20 ↔ s = 7) ∧ (s + 21 = 25 ↔ s = 4) ∧
    ¬ (sat = 20 ∧ s + 21 = 25) := by
  unfold garden
  dsimp
  split <;> omega

--@ 20895 20978 20850 21054 | 八月首周一和二十六日妇女参政纪念分别落入首尾七天。若将两周改成首末完整周，首周一不变但二十六日可能滑出或仍在末周 | 此处完整周以周一开，最后完整周起日须落在十九至二十五日，比较明确列示的两个日主题
theorem augustWindows (mon last : Nat) (a : 1 ≤ mon) (b : mon ≤ 7)
    (c : 19 ≤ last) (d : last ≤ 25) :
    garden 1 mon ∧ garden mon mon ∧ garden 25 26 ∧
    (garden last 26 ↔ 20 ≤ last) := by
  unfold garden
  omega

--@ 20893 21066 21034 21012 | 五月二十二日海事主题仍在最迟的应急努力期和警察周之外，若将第二周日之后的观察期改为八天时可能让海事日进入应急窗口 | 应急期从次日起七日，警察周用周日起算且含十五日，限按月比较
theorem maritime (s : Nat) (a : 1 ≤ s) (b : s ≤ 7) :
    ¬ garden (s + 8) 22 ∧ ¬ withinPolice s 22 ∧
    (s + 8 ≤ 22 ∧ 22 ≤ s + 15 ↔ s = 7) := by
  unfold garden withinPolice
  dsimp
  split <;> omega


--@ 21047 21086 21099 20847 21021 21078 | 十月第二周若作八至十四日，八、九、十一、十三日共五项另定日主题均落入。改为第二完整周时少掉的主题数只能是零、一、三、四或五 | 周日开始，九日两项分别算。十一日为号召纪念，十三日仅周年指定；不与周公告抵销
theorem octoberDrop (s : Nat) (h : 1 ≤ s) (k : s ≤ 7) :
    let loss := (if 8 < s + 7 then 1 else 0) + (if 9 < s + 7 then 2 else 0) +
                (if 11 < s + 7 then 1 else 0) + (if 13 < s + 7 then 1 else 0)
    13 < s + 14 ∧
    (loss = 0 ↔ s = 1) ∧ (loss = 1 ↔ s = 2) ∧ (loss = 3 ↔ s = 3 ∨ s = 4) ∧
    (loss = 4 ↔ s = 5 ∨ s = 6) ∧ (loss = 5 ↔ s = 7) ∧ loss ≠ 2 := by
  dsimp
  split <;> split <;> split <;> split <;> omega

--@ 21032 20992 20857 | 十月内指定美国教育周若希望覆盖三十一日青年校内倡议，则必同时覆盖三十日波兰裔国会纪念。仅覆盖三十日时首日恰为二十四日 | 限十月内连续七日的教育周备选安排，不宣称法律要求合并
theorem lateEducation (start : Nat) (k : start + 6 ≤ 31) :
    (garden start 31 → garden start 30) ∧
    (garden start 30 ∧ ¬ garden start 31 ↔ start = 24) := by
  unfold garden
  omega

--@ 20852 20875 20872 20954 | 十二月七日珍珠港日与八日至十五日民权倡议期相邻。假定排入同一七日窗，则无法兼及十五日的权利法案日，可涵盖十日人权日 | 检验排程能力。民权周按含端点解释，不以七日窗缩短原公告
theorem pearlAndRights (s : Nat) (h : garden s 7) :
    ¬ garden s 15 ∧ (garden s 10 ↔ 4 ≤ s) ∧
    (∀ d, civilSpan d → d ≠ 7) := by
  unfold garden at *
  unfold civilSpan
  constructor
  · omega
  constructor
  · omega
  · intro d
    omega


-- 11 U.S.C. §§ 523(a)(8), 524(a)(1)–(2), 727(b). Receipt/agreement
-- below are each on behalf of a student. Hardship is judicially determined.
--@ 19320 19325 | 教育融资章借款人可含代学生约定还款者。州条文字面无破产免除，固定适格第七章学贷后，与联邦保留例外之差仅在已认定过度困难 | 假定破产申请前个人债务、已有第727条免除、属523(a)(8)且无别项阻却。仅比失效条件，非判定州法无效或自然免除
theorem studentDischarge (student received promised hardship : Bool) :
    let borrower := student ∨ received ∨ promised
    let stateBar := borrower
    let federalBar := borrower ∧ ¬ hardship
    ((stateBar ∧ ¬ federalBar) ↔ borrower ∧ hardship) ∧
    (¬ student ∧ promised ∧ ¬ hardship → federalBar) ∧
    ¬ (federalBar ∧ ¬ stateBar) := by grind

--@ 23307 38216 38926 18696 | 个人税条的违宪条件窄于两费率章的无效或违宪条件，加入可适用的总则后，对其他有效条文的明文保护在相同输入下不再因此分歧 | 只取其他本已有效部分及法院判断；总则在立法明旨、上下文允许时才补充
theorem survivingParts (unconstitutional invalid defaultAllowed : Bool) :
    let rate := unconstitutional ∨ invalid
    let tax := unconstitutional ∨ (defaultAllowed ∧ (invalid ∨ unconstitutional))
    ((rate ∧ ¬ tax) ↔ invalid ∧ ¬ unconstitutional ∧ ¬ defaultAllowed) ∧
    (defaultAllowed → (rate ↔ tax)) := by grind

--@ 25173 34056 | 城市官员无另定时才承受对应镇官的权责。妨害排除权已有特别授予，即使不走镇官一般转接，市议员对应权限仍可直接来自特别条 | 固定符合139章建筑妨害与两类法定机关；不从权力转接推论免责
theorem cityTransfer (corresponding otherLaw directGrant : Bool) :
    let throughTown := corresponding ∧ ¬ otherLaw
    ((throughTown ∨ directGrant) ∧ ¬ throughTown ↔
      directGrant ∧ (¬ corresponding ∨ otherLaw)) ∧
    (otherLaw ∧ directGrant → ¬ throughTown ∧ directGrant) := by grind

--@ 25557 25558 25574 | 州与地方加速许可均不扩实体权限。即便履行第43D章制规，只核两机关均收案不能替代分别核权限 | 假定项目确需两个不同原有权限内的决定，接件和制规均无法单独改变权限，不推定机关必批准
theorem pairedAuthorities (rule city state : Bool) :
    ((rule ∧ (city ∨ state)) ∧ ¬ (rule ∧ city ∧ state) ↔
       rule ∧ city ≠ state) ∧ (¬ city → ¬(rule ∧ city ∧ state)) := by grind

--@ 28785 | 第36H节听证后适案可豁免B、D、E、F，误用连续B至F会额外包含C | 字母依次用2至6，不因可豁免就自动豁免。只比主任权限，不论动物处理细节
theorem waiverIndex (heard suitable : Bool) (index : Nat) :
    (heard ∧ suitable ∧ 2 ≤ index ∧ index ≤ 6 ∧
      ¬(index = 2 ∨ index = 4 ∨ index = 5 ∨ index = 6) ↔
     heard ∧ suitable ∧ index = 3) := by grind

--@ 35348 35349 | 调解仲裁委员会履行本章及其他法律职责，不替代主席逐年报告。跨两年只总计两份会漏报某年 | 用法定主体现实区分。以各年是否至少有一份合格报告为合规基准，未规定报告总页数
theorem boardAnnual (core other : Bool) (yearA yearB : Nat) :
    ((core ∧ other ∧ yearA + yearB = 2) ∧ ¬ (0 < yearA ∧ 0 < yearB) ↔
      core ∧ other ∧ ((yearA = 2 ∧ yearB = 0) ∨ (yearA = 0 ∧ yearB = 2))) := by grind

--@ 39870 39873 | 机构基金法冲突分析取决定时事实，事后才出现的目的妨害不能倒填原决定。若事后标准倒灌则差异恰在冲突且妨害状态改变 | 假定冲突本身不变且只核该优先规范的目的门槛，不排除事后证据证明既往事实
theorem noHindsight (conflict thenHarm laterHarm : Bool) :
    (¬ ((conflict ∧ thenHarm) ↔ (conflict ∧ laterHarm)) ↔ conflict ∧ thenHarm ≠ laterHarm) := by grind

--@ 20117 30554 40072 39035 | 三项明令制定规则与按30A程序可制规不同。固定93L章和183C章确有必要，仅执行强制三项可满足本组门槛，若自选第四项须符合程序与合理性 | 公共安全检查办公室及三个专员制规条款分开处理，第四章另假定实施必要
theorem threeMandatory (safety consumer mortgage insurance procedure reasonable : Bool) :
    let mandated := safety ∧ consumer ∧ mortgage
    let proper := mandated ∧ (insurance → procedure ∧ reasonable)
    (proper ∧ ¬ insurance ↔ mandated ∧ ¬ insurance) ∧
    (mandated ∧ ¬ proper ↔ mandated ∧ insurance ∧ (¬ procedure ∨ ¬ reasonable)) := by grind

end MA.Offices69.Offices
#print axioms MA.Offices69.Offices.civilEndpoints
#print axioms MA.Offices69.Offices.crossMonth
#print axioms MA.Offices69.Offices.february
#print axioms MA.Offices69.Offices.sameNumber
#print axioms MA.Offices69.Offices.septemberShift
#print axioms MA.Offices69.Offices.newSeptemberDay
#print axioms MA.Offices69.Offices.literacyContent
#print axioms MA.Offices69.Offices.juneCapacity
#print axioms MA.Offices69.Offices.mondaySwap
#print axioms MA.Offices69.Offices.juneChange
#print axioms MA.Offices69.Offices.flagCopy
#print axioms MA.Offices69.Offices.responseWindow
#print axioms MA.Offices69.Offices.policePlacement
#print axioms MA.Offices69.Offices.fullOctober
#print axioms MA.Offices69.Offices.custodian
#print axioms MA.Offices69.Offices.octoberText
#print axioms MA.Offices69.Offices.nursingWindows
#print axioms MA.Offices69.Offices.aprilSundays
#print axioms MA.Offices69.Offices.fourthFridayOrSunday
#print axioms MA.Offices69.Offices.aprilQuorum
#print axioms MA.Offices69.Offices.kindnessCopy
#print axioms MA.Offices69.Offices.mayTuesday
#print axioms MA.Offices69.Offices.earthChoice
#print axioms MA.Offices69.Offices.threeDays
#print axioms MA.Offices69.Offices.educationPlan
#print axioms MA.Offices69.Offices.january
#print axioms MA.Offices69.Offices.july
#print axioms MA.Offices69.Offices.augustProgram
#print axioms MA.Offices69.Offices.libertyCopy
#print axioms MA.Offices69.Offices.decemberIssue
#print axioms MA.Offices69.Offices.schoolWording
#print axioms MA.Offices69.Offices.navalWeekend
#print axioms MA.Offices69.Offices.pairedSaturdays
#print axioms MA.Offices69.Offices.goldStar
#print axioms MA.Offices69.Offices.octoberDependence
#print axioms MA.Offices69.Offices.targetIndex
#print axioms MA.Offices69.Offices.propagation
#print axioms MA.Offices69.Offices.workableRemainder
#print axioms MA.Offices69.Offices.citedRanges
#print axioms MA.Offices69.Offices.forumGate
#print axioms MA.Offices69.Offices.threeTriggers
#print axioms MA.Offices69.Offices.severedDimensions
#print axioms MA.Offices69.Offices.scoTransition
#print axioms MA.Offices69.Offices.scoTwoLevels
#print axioms MA.Offices69.Offices.defaultSavings
#print axioms MA.Offices69.Offices.insignia
#print axioms MA.Offices69.Offices.specialPolice
#print axioms MA.Offices69.Offices.exhibit
#print axioms MA.Offices69.Offices.placement
#print axioms MA.Offices69.Offices.countyOnly
#print axioms MA.Offices69.Offices.foundingPool
#print axioms MA.Offices69.Offices.permitWindow
#print axioms MA.Offices69.Offices.retainedCondition
#print axioms MA.Offices69.Offices.permitAppeal
#print axioms MA.Offices69.Offices.properClaim
#print axioms MA.Offices69.Offices.concertEstimate
#print axioms MA.Offices69.Offices.harborAssignment
#print axioms MA.Offices69.Offices.forestry
#print axioms MA.Offices69.Offices.restraintFraud
#print axioms MA.Offices69.Offices.harborDuty
#print axioms MA.Offices69.Offices.nuisanceAccount
#print axioms MA.Offices69.Offices.professionalShield
#print axioms MA.Offices69.Offices.projectReview
#print axioms MA.Offices69.Offices.fundRule
#print axioms MA.Offices69.Offices.limitedPriority
#print axioms MA.Offices69.Offices.reasonableTime
#print axioms MA.Offices69.Offices.agencyChoice
#print axioms MA.Offices69.Offices.trustBeneficiary
#print axioms MA.Offices69.Offices.interimEligibility
#print axioms MA.Offices69.Offices.ranchListing
#print axioms MA.Offices69.Offices.racingActs
#print axioms MA.Offices69.Offices.limitedRenewals
#print axioms MA.Offices69.Offices.specialistTitle
#print axioms MA.Offices69.Offices.marchSlots
#print axioms MA.Offices69.Offices.marchBlock
#print axioms MA.Offices69.Offices.lastNursingWeek
#print axioms MA.Offices69.Offices.bellMinute
#print axioms MA.Offices69.Offices.februaryKeys
#print axioms MA.Offices69.Offices.februaryEarly
#print axioms MA.Offices69.Offices.aprilPair
#print axioms MA.Offices69.Offices.whaleText
#print axioms MA.Offices69.Offices.julyInvariance
#print axioms MA.Offices69.Offices.julyPair
#print axioms MA.Offices69.Offices.undated
#print axioms MA.Offices69.Offices.juneCorrelations
#print axioms MA.Offices69.Offices.augustWindows
#print axioms MA.Offices69.Offices.maritime
#print axioms MA.Offices69.Offices.octoberDrop
#print axioms MA.Offices69.Offices.lateEducation
#print axioms MA.Offices69.Offices.pearlAndRights
#print axioms MA.Offices69.Offices.studentDischarge
#print axioms MA.Offices69.Offices.survivingParts
#print axioms MA.Offices69.Offices.cityTransfer
#print axioms MA.Offices69.Offices.pairedAuthorities
#print axioms MA.Offices69.Offices.waiverIndex
#print axioms MA.Offices69.Offices.boardAnnual
#print axioms MA.Offices69.Offices.noHindsight
#print axioms MA.Offices69.Offices.threeMandatory

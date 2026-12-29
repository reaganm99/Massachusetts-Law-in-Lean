import Std
namespace MA.Carriers57.Carriers
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section81~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8A3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8BBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8CCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8DD1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8DDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176A/Section8ZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4BBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4CCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4DD1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4DDD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section4ZZ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section7B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section7C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section7D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176F/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4LL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4MM
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4NN
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4OO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4V1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section4Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176G/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176I/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176K/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176L/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176M/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176N/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176N/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176N/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176O/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section38B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section46B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section46C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section46D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section49A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176P/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Q/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176R/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176R/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176S/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176S/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176S/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176T/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176U/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Y/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Y/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176Y/Section3


/- The rule is about reasons actually relied on. Having a characteristic
   and using it as a reason are different factual inputs. -/
abbrev sensoryRefusal (individual rejected blindReason deafReason : Bool) : Prop :=
  individual ∧ rejected ∧ (blindReason ∨ deafReason)
abbrev narrowRefusal (individual rejected blindReason deafReason : Bool) : Prop :=
  individual ∧ rejected ∧ blindReason ∧ deafReason

--@ 39185 39270 | 个人医院及医疗服务计划拒签中，若误把因盲或因聋写成两者兼备，所漏恰是实际拒签且两项理由之一成立 | 分别适用§8C和§4D，仅因果输入，不能由残障身份推定拒签动机，未主张真实错误
theorem sensoryXor (single denied blind deaf : Bool) :
    (sensoryRefusal single denied blind deaf ∧ ¬narrowRefusal single denied blind deaf ↔
      single ∧ denied ∧ blind ≠ deaf) ∧
    sensoryRefusal true true true false ∧ sensoryRefusal true true false true ∧
    ¬sensoryRefusal false true true true := by
  cases single <;> cases denied <;> cases blind <;> cases deaf <;> decide

abbrev abuseUse (based adverse disguised : Bool) : Prop := based ∧ (adverse ∨ disguised)
abbrev abuseBreach (seek based adverse disguised : Bool) : Prop :=
  seek ∨ abuseUse based adverse disguised
abbrev refusalOnly (based adverse : Bool) : Prop := based ∧ adverse

--@ 39169 39319 39421 | 三类计划均独立禁止探询受虐信息；仅查明示不利待遇会漏探询及表面中立实质歧视 | 176A医院、176B医疗、176G健康维护，受虐按209A，disguised已满足歧视认定，违反各引93A和176D
theorem inquiryIsSeparate (seek based adverse disguised : Bool) :
    (abuseBreach seek based adverse disguised ∧ ¬refusalOnly based adverse ↔
      (seek ∧ ¬based) ∨ (based ∧ ¬adverse ∧ (seek ∨ disguised))) ∧
    abuseBreach true false false false ∧ ¬abuseBreach false false false true := by
  cases seek <;> cases based <;> cases adverse <;> cases disguised <;> decide

abbrev exposure (suspected alleged confirmed primary : Bool) : Prop :=
  primary ∧ (suspected ∨ alleged ∨ confirmed)
abbrev hospitalReach (delivered issued : Bool) : Prop := delivered ∨ issued
abbrev medicalReach (delivered issued renewed : Bool) : Prop := delivered ∨ issued ∨ renewed

--@ 39192 39274 | DES接触不要求确证；两条本州地域连接词仅在单续订且无交付签发时呈文字差异 | 假设已构成主要基于DES接触的歧视，续订未同时发生本州交付或签发只作反事实，不断言现实续订不构成签发
theorem exposureRenewal (d i r : Bool) :
    (medicalReach d i r ∧ ¬hospitalReach d i ↔ ¬d ∧ ¬i ∧ r) ∧
    exposure true false false true ∧ exposure false true false true ∧
    ¬ exposure false false true false := by
  cases d <;> cases i <;> cases r <;> decide

abbrev geneticDefinition (recorded individual result explanation : Bool) : Prop :=
  recorded ∧ individual ∧ (result ∨ explanation)
abbrev geneticCondition (issuance renewal test privateInfo : Bool) : Prop :=
  (issuance ∨ renewal) ∧ (test ∨ privateInfo)
abbrev preexistingEligible (genetic diagnosed : Bool) : Prop :=
  ¬(genetic ∧ ¬diagnosed)

--@ 39170 39320 39428 39527 | 四类保险签发或续保要求检测本身即可入禁，不以已有书面可识别结果为前提，结果说明也入信息定义 | 在各条列举主体与产品范围内，要求作为承保条件，限定法定检测；176A只用第二项医院计划禁令，首项medical称谓另核
theorem testBeforeResult (written identified renew : Bool) :
    geneticCondition false true true false ∧
    (geneticCondition false renew true false ∧ ¬geneticDefinition written identified true false ↔
      renew ∧ (¬written ∨ ¬identified)) ∧
    geneticDefinition true true false true ∧ ¬geneticCondition false false true true := by
  cases written <;> cases identified <;> cases renew <;> decide

--@ 39574 39320 | 无相关诊断时遗传信息不能当作既有病症；即使有诊断也不能据此将私密遗传信息列作医疗计划续约条件 | 仅176M定义与176B独立禁令，不主张有诊断当然符合完整既病定义或允许区别待遇
theorem diagnosisIsNotPermission (diagnosis : Bool) :
    (preexistingEligible true diagnosis ↔ diagnosis) ∧ geneticCondition false true false true := by
  cases diagnosis <;> decide

abbrev offerGate (full resident offered : Bool) : Prop := full ∧ resident → offered
abbrev contributionPair (lower higher : Nat) (tied : Bool) : Prop :=
  higher ≤ lower ∧ (tied → lower ≤ higher)
abbrev adjacent (a b c : Nat) (firstTie secondTie : Bool) : Prop :=
  contributionPair a b firstTie ∧ contributionPair b c secondTie

--@ 39176 39258 39492 | 三位按总薪酬排序的雇员，逐相邻对审查即可推出首尾逆序缴费比例约束；三人同薪时只能同率 | 各产品同一保单同一比较口径，本州全职雇员、无集约分别定率等例外，比例离散化且同单位
theorem adjacentSuffices (a b c : Nat) (ab bc : Bool) :
    (adjacent a b c ab bc → contributionPair a c (ab && bc)) ∧
    (adjacent a b c true true ↔ a = b ∧ b = c) := by
  cases ab <;> cases bc <;> simp [adjacent, contributionPair] <;> omega

--@ 39176 39258 39492 | 三人严格薪序中只合并前二人的薪级，不改变任意单人可达缴费百分比，恰排除前两人缴费率严格递减的原组合 | 反事实只变薪序，非修法，固定0至100整数比例，三类产品分别适用，假定全部适格者已获要约，无集约差异
theorem firstPairMerger (a b c t : Nat) (ht : t ≤ 100) :
    (adjacent a b c false false ∧ ¬adjacent a b c true false ↔ c ≤ b ∧ b < a) ∧
    (∃ x y z : Nat, x ≤ 100 ∧ y ≤ 100 ∧ z ≤ 100 ∧
      adjacent x y z false false ∧ adjacent x y z true false ∧ x=t ∧ y=t ∧ z=t) := by
  constructor
  · simp [adjacent, contributionPair]
    omega
  · exact ⟨t,t,t,ht,ht,ht,by simp [adjacent, contributionPair]⟩

--@ 39176 39258 39492 | 即使同薪同率，未向一名本州全职雇员要约仍会独立违反全员提供前提 | 普通团体销售，未获邀者既不属集约另定也无其余例外；只比明文全职居住交集，不推定其他人可被排除
theorem offerAndPayment (full resident : Bool) (rate : Nat) :
    contributionPair rate rate true ∧
    (¬offerGate full resident false ↔ full ∧ resident) := by
  cases full <;> cases resident <;> simp [contributionPair, offerGate]


abbrev scanFloor (event before after : Nat) (hsa needed preventive : Bool) : Prop :=
  20260101 ≤ event → (¬(hsa ∧ needed) ∨ preventive) → after ≤ before

--@ 39181 39263 39477 | 已承保筛查乳片的三类产品中，因保住HSA资格所需的豁免仅在非预防项目上可使增负担不触发本测试 | 2024 c231 §7，适格订立续约修订日，限所列检查，对必要性和联邦预防认定给定，不将不得增加读成一律零
theorem diagnosticFloor (date base newCost : Nat) (preventive : Bool) :
    (scanFloor date base newCost true true preventive ∧
      ¬scanFloor date base newCost false true preventive ↔
      20260101 ≤ date ∧ base < newCost ∧ ¬preventive) ∧
    scanFloor 20260101 5 5 false false true := by
  cases preventive <;> simp [scanFloor] <;> omega

abbrev rescue (event : Nat) (rx order dispensed : Bool) : Prop :=
  20250701 ≤ event ∧ (rx ∨ order ∨ dispensed)
abbrev institutional (reimb network balance : Nat) : Prop :=
  reimb ≤ network ∧ balance = 0

--@ 39184 39266 39479 | 2025年7月起订立等合同，阿片过量逆转拮抗剂已有调配可不凭个人处方，原开立机构调配的医疗给付不得以少收保险人换病人补差 | 适格合同日期及94C §19B定义给定，原机构医嘱情形另验；网络药房平均价为上限，无预授权，税务分担另判
theorem antagonist (event billed avg patient : Nat) :
    (rescue event false false true ↔ 20250701 ≤ event) ∧
    rescue 20250701 false true true ∧
    (billed + patient = avg → (institutional billed avg patient ↔ billed = avg)) := by
  simp [rescue, institutional]
  omega

abbrev coach (event rate mass : Nat) (authorized scope : Bool) : Prop :=
  20260101 ≤ event ∧ authorized ∧ scope ∧ rate < mass
abbrev shareRequired (code loss : Bool) (share : Nat) : Prop :=
  (0 < share ↔ code ∧ loss)

--@ 39187 39269 39481 39184 39266 39479 | 同一续约日在半年窗口内只达到拮抗剂新规门槛；此后适格康复教练按MassHealth底价，二项的联邦失免税例外把零分担改为须分担 | 合同事件日期YYYYMMDD，2024 c285 §§45–46，111J授权且范围内，场所不限，失格须因本禁令，未定分担额
theorem coachStart (event floor : Nat) (tax loss : Bool) :
    (rescue event true false false ∧ ¬coach event floor (floor+1) true true ↔
      20250701 ≤ event ∧ event < 20260101) ∧
    ¬coach 20260101 floor floor true true ∧
    ¬coach 20260101 floor (floor+1) true false ∧
    (shareRequired tax loss 0 ↔ ¬(tax ∧ loss)) := by
  simp [rescue, coach, shareRequired] <;> omega

abbrev trisomy (date : Nat) (error whole partialCopy : Bool) : Prop :=
  20260101 ≤ date ∧ error ∧ (whole ∨ partialCopy)

--@ 39190 39272 39483 | 唐氏综合征四类疗法保障若只识别整份额外21号染色体，会漏失生效后由细胞分裂错误所致仅多部分拷贝者 | 2024 c388 §7条文生效，固定新订合格合同及所列疗法之一，不推断既有合同追溯
theorem partialCopy (date : Nat) (error whole fragment : Bool) :
    (trisomy date error whole fragment ∧ ¬trisomy date error whole false ↔
      20260101 ≤ date ∧ error ∧ ¬whole ∧ fragment) := by
  simp [trisomy]
  grind

abbrev rxCost (brand taxLoss : Bool) (ded coin copay : Nat) : Prop :=
  if brand then ded = 0 ∧ coin = 0 ∧ copay ≤ 25 else
    if taxLoss then 0 < ded + coin + copay else ded + coin + copay = 0

--@ 39191 39273 39484 | 指定慢病用药30日份，通常同时满足品牌及仿制限额仅零负担；仿制药失税例外下两套测试交集恰为纯共付1至25 | 2024 c342 §39 自2025年7月1日适格订立等，整数美元，分别比较指定药，不将同一药物认成两类；胰岛素按剂型品种
theorem separateDrugCaps (d i c : Nat) :
    (rxCost true false d i c ∧ rxCost false false d i c ↔ d+i+c = 0) ∧
    (rxCost true true d i c ∧ rxCost false true d i c ↔
      d=0 ∧ i=0 ∧ 1 ≤ c ∧ c ≤ 25) := by
  simp [rxCost]
  omega



abbrev residualDSM (days visits : Nat) : Prop := 60 ≤ days ∧ 24 ≤ visits

--@ 39177 39260 39464 | 其他DSM障碍每12月住院与门诊最低保障不可互抵，若服务数之和恰84则唯一合格分配为60和24 | 仅各款(e)其余诊疗且属医疗必要，单位分别为日和次，相加只作反例，不代表相同成本或真实换算
theorem separateUnits (d v : Nat) (fixed : d+v=84) :
    (residualDSM d v ↔ d=60 ∧ v=24) ∧ ¬residualDSM 59 25 := by
  unfold residualDSM
  omega

abbrev recoup (elapsed cure : Nat) (reason correction : Bool) : Prop :=
  elapsed < 12 ∧ reason ∧ (correction → 30 ≤ cure)
abbrev secondary (elapsed cure lead : Nat) (reason correction : Bool) : Prop :=
  recoup elapsed cure reason correction ∧ 15 ≤ lead

--@ 39179 39328 39493 | 行为健康追拒，预计他付款人支付时提前15日通知与给30日补正互不替代，通常程序至满12月即不合 | 无欺诈、诉讼、重复付款或未服务特例，提交后整月，理由含适用时补正说明，另行12月查明次位保险从拒绝日起
theorem recoupClocks (elapsed cure lead : Nat) :
    (secondary elapsed cure lead true true ∧ cure+lead=45 ↔
      elapsed < 12 ∧ cure = 30 ∧ lead = 15) ∧
    secondary 11 0 15 true false ∧ ¬secondary 12 30 15 true true ∧
    ¬secondary 10 45 0 true true := by
  simp [secondary, recoup]
  omega

abbrev prosthetic (outNetwork allHigher : Bool) (cost paid : Nat) : Prop :=
  allHigher ∨ 100*paid ≤ (if outNetwork then 40 else 20)*cost

--@ 39180 39262 39476 | 同一核准义肢或维修费用，仅网络外通过百分比上限的区间是大于五分之一至五分之二；全体共保项目皆更高时上限不适用 | 三类保障各取适用本州被保人，非政府补充险，合同有网络外给付，合理性与适当必要性另审
theorem repairWindow (cost paid : Nat) :
    (prosthetic true false cost paid ∧ ¬prosthetic false false cost paid ↔
      cost < 5*paid ∧ 5*paid ≤ 2*cost) ∧ prosthetic false true cost paid := by
  simp [prosthetic]
  omega

abbrev placementTrigger (paidFoster : Bool) (petition placement : Nat) : Nat :=
  if paidFoster then petition else placement

--@ 39182 39267 | 已住家且收取寄养费的收养案，如正式递状在安置之后，错误统一用安置日会多计且只多计中间区间 | 两计划有眷属保障，寄养路径以法定呈请日，其他路径以持证机构收养安置日；日期可比仅供反事实，缴费通知已满足
theorem adoptionInterval (file placed day : Nat) :
    (placementTrigger false file placed ≤ day ∧ ¬placementTrigger true file placed ≤ day ↔
      placed ≤ day ∧ day < file) := by simp [placementTrigger]

abbrev earlyCare (age : Nat) (specialist program : Bool) : Prop :=
  age < 3 ∧ specialist ∧ program
abbrev hearingTime (exam discharge : Nat) := exam < discharge

--@ 39182 39267 39439 39460 | 新生儿出院前听筛时间与三岁前双认证早期干预分开判定，出院同刻不符合严格先于条件，干预项目须与人员同时认证 | 年龄按周岁，时间严格有序，眷属医疗必要，两种合同及HMO，排除另规听筛时间路径，其他保障保留
theorem separateInfantCare (age exitAt : Nat) (staff program : Bool) :
    (earlyCare age staff program ∧ ¬hearingTime exitAt exitAt ↔
      age < 3 ∧ staff ∧ program) ∧ hearingTime exitAt (exitAt+1) ∧
    ¬earlyCare 3 true true := by simp [earlyCare, hearingTime]

abbrev dependent (age : Nat) (family disabledEarning : Bool) : Prop :=
  age < 26 ∨ (family ∧ disabledEarning)

--@ 39183 39478 | 年满26岁仍可由父母家庭组内因残障不能谋生分支承保，恰在这两条件齐备时年龄递增永不脱离 | 适格眷属、合同及地域均满足，排除单独牙科和政府补充险，不判断其他法律资格
theorem ageIndependence (family unable : Bool) :
    ((∀ age, dependent age family unable) ↔ family ∧ unable) ∧
    dependent 25 false false ∧ ¬dependent 26 true false := by
  refine ⟨⟨fun h => ?_,fun h _ => Or.inr h⟩, by decide⟩
  simpa [dependent] using h 26

abbrev supplyRestriction (necessary restrict discontinue : Bool) : Prop :=
  necessary ∧ (restrict ∨ discontinue)

--@ 39186 39268 39480 | 必要针筒针头仅受限制未停保同样入禁，误只查停保所漏的精确条件 | 本州联系满足，必要性依176O标准给定，不因94C §27解除禁令，仅此专项
theorem needleRestriction (needed limited ended : Bool) :
    (supplyRestriction needed limited ended ∧ ¬ended ↔ needed ∧ limited ∧ ¬ended) := by
  cases needed <;> cases limited <;> cases ended <;> decide

abbrev autismCost (cost premium increaseBps : Nat) : Prop :=
  premium < 100*cost ∧ 100 < increaseBps

--@ 39189 39271 39482 | 孤独症三年康复豁免的两重费用门槛严格超过1%，两处若均改成含等号会多收的恰是另一项达标时的边界 | 仅2010年底未保的新增康复，经验期至少一年，保费正、平均涨幅基点且仅因本费，书面精算及主管复核另审，非整项豁免
theorem autismExemption (cost premium inc : Nat) :
    (premium ≤ 100*cost ∧ 100 ≤ inc ∧ ¬autismCost cost premium inc ↔
      (premium=100*cost ∧ 100 ≤ inc) ∨ (premium ≤ 100*cost ∧ inc=100)) := by
  unfold autismCost
  omega

abbrev cleftDental (age : Nat) (ordered necessary related : Bool) : Prop :=
  age < 18 ∧ ordered ∧ necessary ∧ related

--@ 39193 39275 39485 | 未满18岁唇腭裂牙科矫治即使开具并证实必要，亦不能省略与先天病处置的关联 | 儿童已在保，合格医生或外科医师确认，限列明治疗，其他条款照用，不影响其他牙科权源
theorem dentalConnection (years : Nat) (rx cert relate : Bool) :
    (cleftDental years rx cert true ∧ ¬cleftDental years rx cert relate ↔
      years < 18 ∧ rx ∧ cert ∧ ¬relate) := by
  simp [cleftDental]
  grind

abbrev parityCost (target other nextTarget nextOther : Nat) : Prop :=
  nextTarget ≤ nextOther ∧ nextOther ≤ other ∧ nextTarget ≤ target

--@ 39195 39277 39486 39197 39279 39487 | 口服抗癌药对注射药、目录防滥用阿片对普通阿片，在只改共付并为达标而改时，可行新目标自付上界均为原两者较低者 | 各章各自适格药物与参照药已覆盖，其他维度相同，相同单次费用单位，不许用提高自付实现同等
theorem parityEnvelope (old comparator offered : Nat) :
    ((∃ next, parityCost old comparator offered next) ↔ offered ≤ min old comparator) ∧
    ¬parityCost 50 10 50 50 := by
  constructor
  · constructor
    · rintro ⟨k,h⟩
      unfold parityCost at h
      omega
    · intro h
      exact ⟨comparator,by unfold parityCost;omega⟩
  · decide

abbrev cardiacTime (day : Nat) : Prop := day ≤ 26*7

--@ 39196 39276 | 诊断后按日比较，门诊心脏康复须纳标准的启动时限落在第182日和第183日之间 | 仅核标准须包括的26周内启动治疗，既有记录且多学科必要，排除政府补充险，不将越线等同当然拒保
theorem cardiacDeadline (weeks rest : Nat) (h : rest < 7) :
    (cardiacTime (7*weeks + rest) ↔ weeks < 26 ∨ (weeks=26 ∧ rest=0)) := by
  unfold cardiacTime
  omega

abbrev maternity (caesarean early : Bool) (hours : Nat) : Prop :=
  early ∨ (if caesarean then 96 else 48) ≤ hours

--@ 39198 39280 39456 | 顺产足额而剖宫产不足的住院时长正是48至未满96小时且无合法缩短决定；合法决定消除该差异 | 产妇与新生儿，缩短须主诊依规与母亲协商；指标是保障小时数，不强制留院，不推至另有过渡的流产条款
theorem inpatientInterval (hours : Nat) (early : Bool) :
    (maternity false early hours ∧ ¬maternity true early hours ↔
      ¬early ∧ 48 ≤ hours ∧ hours < 96) := by
  cases early <;> simp [maternity] <;> omega

abbrev treatmentNoAuth (certificate license : Bool) := certificate ∨ license
abbrev stabilization (acute clinical notify plan : Nat) :=
  acute+clinical ≤ 14 ∧ notify ≤ 48 ∧ plan ≤ 48

--@ 39199 39281 39488 39201 39283 39441 | 普通药物滥用治疗认证或执照任一即免预授权；另条急性与稳定治疗合计14日且两件48小时内，仍可在第7日启动审核 | 普通分支限法定清单，排除另条急性等；另条必要性由治疗者协商记载，住院通知和初步方案均须，审核不等同预授权或终止
theorem reviewMidCourse (a c n p : Nat) :
    treatmentNoAuth true false ∧ treatmentNoAuth false true ∧
    (stabilization a c n p ∧ 7 ≤ a+c ↔
      7 ≤ a+c ∧ a+c ≤ 14 ∧ max n p ≤ 48) ∧
    stabilization 6 8 48 48 ∧ ¬stabilization 7 8 48 48 := by
  simp [treatmentNoAuth,stabilization] <;> omega

abbrev annualScreen (age : Nat) := (18 ≤ age,40 ≤ age)

--@ 39202 39282 | 细胞学年筛与乳片年筛有且仅有18至39周岁时一真一假 | 女性、本州适格非补充险，只比年度最低保障，35至40之间基线乳片另算
theorem annualScreenGap (age : Nat) :
    (¬((annualScreen age).1 ↔ (annualScreen age).2) ↔ 18 ≤ age ∧ age < 40) := by
  change (¬(18 ≤ age ↔ 40 ≤ age) ↔ 18 ≤ age ∧ age < 40)
  omega

abbrev infertility (age before current : Nat) (noLiveBirth : Bool) : Prop :=
  (if 35 < age then 6 else 12) ≤ current + (if noLiveBirth then before else 0)

--@ 39204 39284 | 先受孕未活产时原尝试期应计入，固定合计月数从35岁改36岁恰在6至11个月改变资格 | 妇女周岁，整月连续失败，合格妊娠保障且医疗必要，既有尝试期仅在本款条件下累计，其他证书条件保留
theorem infertilityCarry (prior now : Nat) :
    (infertility 36 prior now true ∧ ¬infertility 35 prior now true ↔
      6 ≤ prior+now ∧ prior+now < 12) ∧
    infertility 35 9 3 true ∧ ¬infertility 35 9 3 false := by
  simp [infertility] <;> omega


abbrev homeService (residence hospital skilled adjunct requisite : Bool) :=
  residence ∧ ¬hospital ∧ ¬skilled ∧ (adjunct → requisite)

--@ 39200 39444 | 住所内服务排除医院与主要经营专业护理或康复的机构；合格住所的附加服务还须为护理和物理治疗必要组成 | 团体医院合同排除政府补充及32B，限参与机构，HMO经175 §110(K)要求合标准机构及医师批准方案，基础必要性均已定
theorem homeComponent (h s linked : Bool) :
    (homeService true h s false linked ∧ ¬homeService true h s true linked ↔
      ¬h ∧ ¬s ∧ ¬linked) ∧ ¬homeService false false false false true := by
  cases h <;> cases s <;> cases linked <;> decide

abbrev HIVrepair (statement : Bool) (charge other₁ other₂ : Nat) :=
  statement ∧ charge ≤ other₁ ∧ charge ≤ other₂

--@ 39205 39287 39445 | HIV脂肪代谢障碍修复的自付上限须逐项比较，若只取两个其他给付共付额中较高者则漏差额区间 | 已由治疗者声明必要，固定两个参照项目同单位，其他费用维度符合，非把示例手术作封闭清单
theorem HIVreference (low high due : Nat) (h : low ≤ high) :
    (due ≤ max low high ∧ ¬HIVrepair true due low high ↔ low < due ∧ due ≤ high) ∧
    ¬ HIVrepair false 0 low high := by
  simp [HIVrepair] <;> omega

def annualFood (claimed : Nat) := min claimed 5000

--@ 39206 39286 39446 | 两次低蛋白改制食品费用按同一人合并，若逐次各套5000年额，在两笔均未越线时多算恰为合计超额 | 限指定遗传氨基酸或有机酸病，书面医嘱及必要性已定，HMO团体；整数美元，仅比较上限处理，不外推一般肠内制剂
theorem foodAggregation (a b : Nat) (x : a ≤ 5000) (y : b ≤ 5000) :
    annualFood a + annualFood b - annualFood (a+b) = a+b-5000 := by
  unfold annualFood
  omega

abbrev splitFill (initial total extra : Nat) : Prop :=
  0 < initial ∧ initial < total → extra = 0

--@ 39207 39447 | 第二类麻醉药依法少量先配后补足，若按每次等额收费，则重复收费通过本项测试恰在每次费用为零 | 已承保且原属分担，依94C §18同一处方补余量，后笔只因补配，未作第三次以上推断
theorem completionFee (first total fee : Nat) (hf : 0 < first) (ht : first < total) :
    (splitFill first total fee ↔ fee + fee = fee) := by
  unfold splitFill
  omega

--@ 39208 39290 | 两章标准索赔表共同截止1993年7月1日，制作及时但提供逾期仍不满足 | 历史单次义务，日期按有效YYYYMMDD，制作至提供依序，不当作年度表
theorem claimForm (made released : Nat) (order : made ≤ released) :
    ((made ≤ 19930701 ∧ released ≤ 19930701) ↔ released ≤ 19930701) ∧
    (19930630 ≤ (19930701:Nat) ∧ ¬19930702 ≤ (19930701:Nat)) := by omega

abbrev painControls (nonOp first second : Nat) := nonOp ≤ min first second

--@ 39209 39291 39449 | 合适非阿片镇痛药利用控制以最宽松的阿片措施为限，增加更宽松参照只收紧非阿片可行域 | 适格FDA批准药，假设控制规则嵌套并可按严格度线性排列，非药物疗法另受免授权保护
theorem leastRestrictive (n a b c : Nat) (h : c < min a b) :
    (painControls n a b ∧ ¬painControls n (min a b) c ↔ c < n ∧ n ≤ min a b) := by
  unfold painControls
  omega

abbrev spinal (ma principal group : Bool) := (¬group ∧ ma) ∨ (group ∧ principal)
abbrev painModality (identified drug surgery : Bool) := identified ∧ ¬drug ∧ ¬surgery

--@ 39288 39291 | 医疗计划内合格脊椎指压服务有费用保障，与列入疼痛计划后不得要求预授权两层不同 | 以本州个人或主要工作地在州内的团体成员为适用切片，限非药物非手术；未列入不推定可要求授权
theorem chiropractic (listed : Bool) :
    spinal false true true ∧
    (¬painModality listed false false ↔ ¬listed) ∧
    ¬painModality true true false := by cases listed <;> decide

abbrev recognized (compendium paper ruling contraindicated : Bool) :=
  (compendium ∨ paper ∨ ruling) ∧ ¬contraindicated

--@ 39210 39292 39448 39216 39296 39452 | 癌症与HIV各自超说明书适应症规则中，承认途径若略监管者认定，仅漏无典籍与文献支持、监管已认且无禁忌者 | 分别转引175 §§47K–L和47O–P，药已获其他适应症批准、处方保障且非试验，HMO癌症限团体；不得只以该适应症未批排除
theorem offLabelDecision (book journal agency ban : Bool) :
    (recognized book journal agency ban ∧ ¬recognized book journal false ban ↔
      ¬book ∧ ¬journal ∧ agency ∧ ¬ban) := by
  cases book <;> cases journal <;> cases agency <;> cases ban <;> decide

abbrev tobacco (payA payB : Nat) (authA authB : Bool) :=
  payA=0 ∧ payB=0 ∧ (¬authA ∨ ¬authB)

--@ 39211 39293 39451 | 两种处方戒烟仿制药均免分担而仅一种免预授权可达该下限；把两个量词都换成存在会放行收费药 | 2020年1月后适用合同，仅有两种产品且均FDA批准经处方，合理管理与咨询给付另验
theorem tobaccoQuantifiers (p : Nat) :
    tobacco 0 0 true false ∧ ¬tobacco 0 0 true true ∧
    (¬tobacco p 0 true false ↔ 0 < p) := by
  simp [tobacco] <;> omega

abbrev transplant (metastatic criteria : Bool) := metastatic ∧ criteria
abbrev antigen (necessary A B DR : Bool) := necessary ∧ (A ∨ B ∨ DR)

--@ 39212 39294 39450 39226 39308 39472 | 转移性乳癌受者的移植与供者组织配型测试门槛独立，仅需DR等单项也可入测试，不能以受者不符乳癌条代否供者 | 两名不同成员，适格团体非政府补充计划，供者测试确为适合性判断且符州标准，受者另须公卫标准；不判断其他适应症
theorem donorIsSeparate (recipient criteria need : Bool) :
    (antigen need false false true ∧ ¬transplant recipient criteria ↔
      need ∧ (¬recipient ∨ ¬criteria)) ∧
    transplant true true ∧ ¬antigen false true true true := by
  cases recipient <;> cases criteria <;> cases need <;> decide

abbrev pediatricImmune (date : Nat) (pandas pans : Bool) :=
  20220101 ≤ date ∧ (pandas ∨ pans)

--@ 39213 39295 39453 | 2022年起生效或续订合同，IVIG被点名不排斥其他治疗，单有儿童急起综合征已可触发该病种保障 | 2020 c260 §74，固定所请求确属相应治疗，非对所有IVIG作保证
theorem immuneDate (date : Nat) (streptococcal acute : Bool) :
    (pediatricImmune date streptococcal acute ∧
      ¬pediatricImmune date streptococcal false ↔
      20220101 ≤ date ∧ ¬streptococcal ∧ acute) := by
  simp [pediatricImmune]
  grind

abbrev diabetesTraining (category prescribed necessary certified participating affiliate : Bool) :=
  category ∧ prescribed ∧ necessary ∧ certified ∧ (participating ∨ affiliate)

--@ 39214 39302 39454 | 糖尿病门诊自管教育允许认证者关联参与机构，仍须既有类别、合法处方与必要性；无直接合同不等于失格 | 适格非政府补充险，认证与关联事实给定，仅专项门诊教育，不能推出强制新签
theorem diabetesAffiliate (category rx necessary certified : Bool) :
    (diabetesTraining category rx necessary certified false true ↔
      category ∧ rx ∧ necessary ∧ certified) ∧
    ¬diabetesTraining category rx necessary certified false false := by
  simp [diabetesTraining]

abbrev eyeRefill (indicated covered : Bool) (quantity extra : Nat) :=
  indicated ∧ covered ∧ quantity ≤ extra

--@ 39217 39299 39457 | 处方眼药提前补充允许达到原注明增量，越一单位则不符；数量相等不能补救未注明 | Medicare Part D提前补配规则其余条件满足，已承保处方眼药，单笔申请
theorem eyeBoundary (extra : Nat) :
    eyeRefill true true extra extra ∧
    ¬eyeRefill true true (extra+1) extra ∧ ¬eyeRefill false true extra extra := by
  simp [eyeRefill]

abbrev hospice (months : Nat) (terminal physician : Bool) :=
  months ≤ 6 ∧ terminal ∧ physician

--@ 39218 39298 | 临终关怀预期寿命上限含六个月，严格小于模型只漏边界且须终末期和有医师授权 | 持牌机构与法定患者地域满足，预期按整月输入，不作为服务时长上限
theorem hospiceBoundary (life : Nat) (terminal physician : Bool) :
    (hospice life terminal physician ∧ ¬life < 6 ↔
      life=6 ∧ terminal ∧ physician) := by
  cases terminal <;> cases physician <;> simp [hospice] <;> omega

abbrev collaborative (primary manager regular mental substance : Bool) :=
  primary ∧ manager ∧ regular ∧ (mental ∨ substance)

--@ 39219 39301 39459 | 初级照护团队及定期精神专科咨询共同必要，只有物质使用障碍也可进入协作照护 | 结构化管理和病例复核建议给定，合格主体，不排除其他方式保障
theorem teamModel (p m r : Bool) :
    (collaborative p m r false true ↔ p ∧ m ∧ r) ∧
    ¬collaborative true true false true true := by simp [collaborative]

abbrev nursing (designated scope identical : Bool) := designated ∧ scope ∧ identical

--@ 39220 39304 39278 | 麻醉护士、执业护士及医疗计划助产士的范围与他人同服务给付须同时成立，职业认证不能单独替代 | 各章认可执照和服务标准分别判断，助产士以其他合法执业者提供时有支付为准
theorem sameService (scope matched : Bool) :
    (¬nursing true scope matched ↔ ¬scope ∨ ¬matched) ∧
    ¬nursing false true true := by cases scope <;> cases matched <;> decide

abbrev mentalNotice (n p : Nat) := n ≤ 72 ∧ p ≤ 72

--@ 39221 39303 39461 39201 39283 39441 | 住院和初始方案通知，精神急性治疗符合而戒断急性治疗超时的区间取决于较晚一项，恰在48至72小时之间左开右闭 | 固定各自必要性且成对比较同一相对通知时刻，不把通知迟延直接解释成拒赔，也不把72小时作为预授权
theorem acuteClocks (n p : Nat) :
    (mentalNotice n p ∧ ¬stabilization 1 0 n p ↔
      48 < max n p ∧ max n p ≤ 72) := by
  unfold mentalNotice stabilization
  omega

abbrev scalp (other cancerLoss written : Bool) (yearTotal : Nat) :=
  other ∧ cancerLoss ∧ written ∧ yearTotal ≤ 350

--@ 39222 39300 39458 | 癌症治疗致脱发假发本项年额，单次各未越350仍可合并越额；缺其他假体保障则本条触发不足 | 书面必要性及适用人群满足，美元为已用及拟计入金额，其他假体限制仍用，仅算本项上界
theorem scalpAggregate (used now : Nat) (hu : used ≤ 350) :
    (scalp true true true (used+now) ↔ now ≤ 350-used) ∧
    ¬scalp false true true 1 ∧ ¬scalp true true true (180+180) := by
  simp [scalp] <;> omega


abbrev emergencyProgram (necessary definedProgram equalTerms : Bool) : Prop :=
  necessary ∧ definedProgram → equalTerms
abbrev deemApproved (callAt responseAt : Nat) : Prop := callAt+30 < responseAt

--@ 39223 39305 39463 39224 39306 39489 | 必要急救项目有独立无歧视要求，稳定后联系与答复各30分钟；在及时联系下总计60分钟才答仍可能触发视为授权 | 对照175 §1专项与急诊科稳定后授权，二者不预设重合。第0分稳定，单次电话已打通，整数分钟，未另行授权，无医师分歧
theorem emergencySequence (callAt reply : Nat) (timely : callAt ≤ 30) :
    (60 < reply → deemApproved callAt reply) ∧
    (deemApproved callAt 60 ↔ callAt < 30) ∧
    ¬emergencyProgram true true false ∧ emergencyProgram true true true := by
  simp [emergencyProgram, deemApproved]
  omega

--@ 39224 39306 39489 | 主诊已按时向承担方通知即代履行会员48小时联系要求，不能一概追加本人通知 | 合约选用通知条款，按服务收到后经过小时，主诊与会员各有一次向同一法定接收人通知
theorem noticeSubstitution (doctor member : Nat) :
    (min doctor member ≤ 48 ∧ ¬member ≤ 48 ↔ doctor ≤ 48 ∧ 48 < member) := by omega

abbrev mentalVisit (professional primary : Bool) := professional ∨ primary
abbrev wellness (professional primary code loss : Bool) (paid : Nat) :=
  mentalVisit professional primary ∧ shareRequired code loss paid

--@ 39225 39307 39465 | 初级保健员可单独作年度心理健康检查，联邦税务条件双满足时零自付不符；反之本项不得收费 | 限合格检查和合格提供者，自付为总分担，失免税须由免分担导致，可合并预防访问
theorem primaryMental (code loss : Bool) :
    (wellness false true code loss 0 ↔ ¬(code ∧ loss)) ∧
    (wellness false true code loss 1 ↔ code ∧ loss) ∧
    ¬wellness false false code loss 0 := by
  cases code <;> cases loss <;> decide

abbrev preventive (baseline otherFederal : Bool) (guidanceDate : Nat) :=
  baseline ∨ (otherFederal ∧ guidanceDate ≤ 20230701)

--@ 39227 39309 39467 | 预防项目定义四类外的联邦免分担兜底含2023年7月1日当天；逾期文件不消灭独立四类入口 | 年初判定，baseline表示四列任一，当年推荐变动不要求即时更改，未以本定义决定其他款可否拒保
theorem frozenGuidance (date : Nat) (other : Bool) :
    (preventive false other date ∧ ¬date < 20230701 ↔
      other ∧ date=20230701) ∧ preventive true other date := by
  cases other <;> simp [preventive] <;> omega

abbrev dispensing (initial : Bool) (months : Nat) :=
  months ≤ if initial then 3 else 12

--@ 39228 39310 39468 | 同一处方初次配药与后次相差4至12月的供给区间；以换保重置首次会缩短保障 | 适格(d)门诊避孕药，非豁免，同一人首次配药不要求当时已入本计划，本计划年尚无单次12月配给，非绝对配药禁令
theorem changeOfPlan (months : Nat) :
    (dispensing false months ∧ ¬dispensing true months ↔
      4 ≤ months ∧ months ≤ 12) := by simp [dispensing] <;> omega

abbrev requestExemption (qualified request : Bool) := qualified ∧ request
abbrev exemptionNotice (qualified request listed : Bool) (notice enrollment : Nat) :=
  requestExemption qualified request → listed ∧ notice < enrollment

--@ 39228 39310 39468 39198 39280 39456 | 避孕(d)款和流产相关保障的雇主申请豁免路径都附列明项目的提前书面告知义务，入保当日才告知太迟 | 只判各专款申请及独立通知，不外推避孕(c)或推断迟告当然丧失豁免；适格雇主按各自定义，流产取2022 c127 §44过渡后
theorem employerNotice (church requested listed : Bool) (day : Nat) :
    (¬exemptionNotice church requested listed day day ↔ church ∧ requested) ∧
    (exemptionNotice true true listed day (day+1) ↔ listed) := by
  simp [exemptionNotice, requestExemption]

abbrev preserve (diagnosis disease treatment recommended : Bool) :=
  diagnosis ∧ (disease ∨ treatment) ∧ recommended

--@ 39229 39311 39469 | 只因必要治疗间接导致很可能不育的保存生育力入口无需疾病本身亦致不育 | 已诊医疗或遗传病，风险为专业机构认可且作用于生殖器官或过程，医生按规范推荐，按其他妊娠程序程度保障
theorem indirectFertility (diagnosed disease therapy advice : Bool) :
    (preserve diagnosed disease therapy advice ∧ ¬preserve diagnosed disease false advice ↔
      diagnosed ∧ ¬disease ∧ therapy ∧ advice) := by
  cases diagnosed <;> cases disease <;> cases therapy <;> cases advice <;> decide

abbrev routineTrial (ordinary protocol outsideCovered sponsorPaid : Bool) :=
  ordinary ∧ protocol ∧ outsideCovered ∧ ¬sponsorPaid

--@ 39230 39312 39470 | 合格试验常规照护若依协议且符合通常标准，仍须试验外可保且非发起方支付或提供 | 三章共转175 §110L(a)，固定其他适格条件及排除均已审，非研究药械特例，不判研究经费
theorem trialSponsor (ordinary protocol outside : Bool) :
    (routineTrial ordinary protocol outside false ∧ ¬routineTrial ordinary protocol outside true ↔
      ordinary ∧ protocol ∧ outside) ∧ ¬routineTrial true true false false := by
  simp [routineTrial]

abbrev screenAB (inState creditable screen : Bool) := inState ∧ creditable ∧ screen
abbrev screenG (issued renewed screen : Bool) := (issued ∨ renewed) ∧ screen

--@ 39231 39313 39471 | 产后及重度抑郁筛查，同为已签发产品时，医院和医疗条款另列本州和可信保障门槛而HMO明及州外 | 比较各专项文本，inState含本州交付签发续订任一，筛查按111 §247，未说现实某HMO必非可信保障
theorem moodScreen (inside credit valid : Bool) :
    (screenG true false valid ∧ ¬screenAB inside credit valid ↔
      valid ∧ (¬inside ∨ ¬credit)) := by
  cases inside <;> cases credit <;> cases valid <;> decide

abbrev speech (scope school : Bool) := scope ∧ ¬school

--@ 39232 39314 39466 | 听言障碍诊疗在学校环境排除不因提供者执照合格消失，其他医院诊所私人门诊间不作差异 | 诊疗必要，持证人员、医院外科保障与本州联系满足，仅专项适用，学校环境按实际给定
theorem schoolException (scope : Bool) :
    (speech scope false ∧ ¬speech scope true ↔ scope) := by simp [speech]

def aids (age elapsed left right : Nat) :=
  if age ≤ 21 ∧ 36 ≤ elapsed then min left 2000 + min right 2000 else 0

--@ 39232 39275 39466 | 双耳符合时助听器2000按耳非按人，恰满36月且21岁仍可达4000，单耳超额不挤占另一耳 | 仅重配及两耳必要性书面声明，单耳各一台，年龄重配日计算，美元为单纯设备专项上限，额外给付及相关服务另计
theorem aidPerEar (age months a b : Nat) :
    (aids age months a b = 4000 ↔
      age ≤ 21 ∧ 36 ≤ months ∧ 2000 ≤ a ∧ 2000 ≤ b) ∧
    aids 21 36 2800 1200 = 3200 := by
  constructor
  · unfold aids
    split <;> omega
  · decide

abbrev donorMilk (months : Nat) (inpatient infant maternal support : Bool) :=
  months < 6 ∧ inpatient ∧ (infant ∨ (maternal ∧ support))

--@ 39233 39315 39473 | 合格捐赠人乳，若把哺乳支持要求套到婴儿自身不能摄取支路，误排恰为未满六月住院且婴儿自身不能而缺支持者 | 必要性、质量合格乳库、书面医嘱、住院病种风险或获益条件给定，母方不能须经支持仍不足，打包费率另判
theorem milkGrouping (age : Nat) (hospital baby mother help : Bool) :
    (donorMilk age hospital baby mother help ∧
      ¬(age < 6 ∧ hospital ∧ (baby ∨ mother) ∧ help) ↔
      age < 6 ∧ hospital ∧ baby ∧ ¬help) := by
  unfold donorMilk
  grind

abbrev postpartum (standards code loss : Bool) (cost : Nat) :=
  standards ∧ shareRequired code loss cost

--@ 39235 39317 39475 | 合标准普惠产后家访的分担须随联邦免税资格风险切换，固定零收费与固定正额都不能同时适应两情形 | 依111 §248，假设受税法管辖，风险为禁分担本身致失格，金额总和只判零与正，非规定具体费用
theorem visitNoFlatFee (cost : Nat) :
    ¬(postpartum true true false cost ∧ postpartum true true true cost) ∧
    postpartum true true false 0 ∧ postpartum true true true 1 := by
  simp [postpartum,shareRequired]

def layoffDays (prior alternate : Nat) := min (39*7) (min prior alternate)
def shutdownDays (alternate : Nat) := min 90 alternate

--@ 39188 39322 39440 | 普通非自愿离团39周又受最近受保期限制；另比关闭工厂90日，后者更长恰在最近保障短于90日及替代等待期 | 176A与176B首段普通裁员非32A/B；关闭分支仅176A次段与HMO转175 §§110D、110G，法定关闭、无优先集约，书面选择缴费完成，另保相同，非叠加
theorem shutdownGap (prior alternate : Nat) :
    (layoffDays prior alternate < shutdownDays alternate ↔
      prior < 90 ∧ prior < alternate) ∧
    (shutdownDays alternate < layoffDays prior alternate ↔
      90 < prior ∧ 90 < alternate) := by
  unfold layoffDays shutdownDays
  omega

abbrev spouseBase (day first second decree : Nat) :=
  day < first ∧ day < second ∧ day < decree
abbrev rider (day first : Nat) (ordered : Bool) := first ≤ day ∧ ordered

--@ 39194 39323 39490 | 本人先再婚，基础前配偶资格与判决指定附加险以再婚为分界，当天无重叠；无判决指定时分界后后者不触发 | 团体会员持续参保、原判未排除，先于前配偶再婚及另定截止，限其余未届期时段；附加或个人合同可另收合理费
theorem formerSpouse (day first second expiry : Nat) (ordered : Bool)
    (a : day < second) (b : day < expiry) :
    (spouseBase day first second expiry ∨ rider day first ordered ↔
      day < first ∨ ordered) ∧
    ¬(spouseBase day first second expiry ∧ rider day first ordered) := by
  cases ordered <;> simp [spouseBase, rider, a, b] <;> omega


/- Group size is fixed independently of assents. In the percentage
   computation each qualifying HMO enrollee is counted exactly once.
   Effective positions are represented in any fixed order, so that
   arbitrary subsets can be inspected by putting those positions first. -/
abbrev groupQuota (size effective : Nat) : Prop :=
  2 ≤ size ∧ effective ≤ size ∧ (if size < 50 then size*3 else size) ≤ 4*effective

abbrev possibleQuota (size yes no : Nat) : Prop :=
  ∃ extra, yes+no+extra ≤ size ∧ groupQuota size (yes+extra)

--@ 39129 | 医院服务团体在全员适格下，49人至少37计入，50人至少13；只增一名不参加者仍可使原有同一参加总数过线 | 仅176A §10普通团体身份人数门槛，招募排除个别选择，给付路径合格，HMO视同已去重计入；非自动承保或合同取消
theorem groupDiscontinuity (effective : Nat) :
    (groupQuota 49 effective ↔ 37 ≤ effective ∧ effective ≤ 49) ∧
    (groupQuota 50 effective ↔ 13 ≤ effective ∧ effective ≤ 50) ∧
    (effective ≤ 49 ∧ groupQuota 50 effective ∧ ¬groupQuota 49 effective ↔
      13 ≤ effective ∧ effective < 37) := by
  simp [groupQuota] <;> omega

--@ 39129 | 对固定报名与不报名人数，存在合格补全当且仅当全余者算报名即可；50人以下和以上可容不计入者分别满足四倍不超总数或三倍总数 | 允许余者独立选择，无其他约束，计入含法定视同，结论只及团体比例
theorem completionCriterion (size yes no : Nat) :
    (possibleQuota size yes no ↔
      2 ≤ size ∧ yes+no ≤ size ∧ 4*no ≤ (if size < 50 then size else 3*size)) := by
  constructor
  · rintro ⟨extra,a,b⟩
    unfold groupQuota at b
    split at b <;> split <;> omega
  · intro h
    refine ⟨size-yes-no, ?_⟩
    unfold groupQuota
    split at h <;> split <;> omega

abbrev vectorExtension (size : Nat) (fixed : List Bool) :=
  ∃ tail : List Bool, (fixed ++ tail).length = size ∧
    groupQuota size ((fixed ++ tail).count true)

--@ 39129 | 任意给定参加向量均能从计数判据回构真实补全向量，得到前缀选择与存在性测试的等价 | 固定者可任意重排为前缀，布尔真为同意，排除额外HMO视同与外加关联，后缀构造全部同意，不作概率推断
theorem vectorCriterion (size : Nat) (xs : List Bool) :
    (vectorExtension size xs ↔
      2 ≤ size ∧ xs.length ≤ size ∧
      4*(xs.length-xs.count true) ≤ (if size < 50 then size else 3*size)) := by
  have h : xs.count true ≤ xs.length := List.count_le_length
  constructor
  · rintro ⟨tail,e,g⟩
    have k : tail.count true ≤ tail.length := List.count_le_length
    rw [List.length_append] at e
    rw [List.count_append] at g
    unfold groupQuota at g
    split at g <;> split <;> omega
  · intro a
    refine ⟨List.replicate (size-xs.length) true, ?_, ?_⟩
    · simp only [List.length_append,List.length_replicate]
      omega
    · rw [List.count_append]
      have r : (List.replicate (size-xs.length) true).count true = size-xs.length := by simp
      rw [r]
      unfold groupQuota
      split at a <;> split <;> omega

--@ 39129 | 含全部适格者的49人团体新增一人后，原任意至多12人所有联合向量在新旧均可补齐；13名全否是首个区分见证，即使第50人也不参加 | 仅比较团体比例的可能性，非修法或固定选择结果；无HMO视同、无外加选择约束，末项以36同意加14否实现
theorem smallestProjection (xs : List Bool) (h : xs.length ≤ 12) :
    (vectorExtension 49 xs ∧ vectorExtension 50 xs) ∧
    ¬vectorExtension 49 (List.replicate 13 false) ∧
    vectorExtension 50 (List.replicate 13 false) ∧ groupQuota 50 36 := by
  constructor
  · rw [vectorCriterion,vectorCriterion]
    simp only [show (49:Nat) < 50 by decide, if_true, Nat.lt_irrefl, if_false]
    omega
  · rw [vectorCriterion,vectorCriterion]
    decide

--@ 39129 | 两档团体分隔见证在固定13名均未直接报名且其余可选时，会被其中一名的合格HMO身份消去 | 其余36名都可选择；仅在分母保持49不变时比较，不重复计算已有报名者
theorem deemedEnrollment (hmo : Nat) (fit : hmo ≤ 13) :
    (possibleQuota 49 hmo (13-hmo) ↔ 1 ≤ hmo) ∧
    possibleQuota 50 hmo (13-hmo) := by
  rw [completionCriterion,completionCriterion]
  simp <;> omega

--@ 39129 39259 39379 39399 | 排除个别选择且全员同意时，医院与医疗服务团体人数起点二，牙科五，验光十，仅牙科已达而验光未达的规模为五至九 | 四种本章团体定义，人全适格，不含Medicare与HMO视同；不以定义推定费率获批或其他团险法分类
theorem groupDefinitions (size : Nat) :
    (groupQuota size size ↔ 2 ≤ size) ∧
    (groupQuota size size ∧ 2 ≤ size ∧ 5 ≤ size ∧ ¬10 ≤ size ↔
      5 ≤ size ∧ size ≤ 9) := by
  unfold groupQuota
  split <;> omega


abbrev directHospital (written inState conforms : Bool) :=
  written ∧ (inState → conforms)

--@ 39128 | 非参与医院直接收款与订户获偿不同，本州医院另须按原合同终止时标准 | 事故疾病或生育，书面指示为直接路径；conforms含支付保证方法及历史收费。只判本条不妨碍，不主张强制赔付
theorem hospitalDirection (written here legacy : Bool) :
    (directHospital written false legacy ∧ ¬directHospital written here legacy ↔
      written ∧ here ∧ ¬legacy) := by
  cases written <;> cases here <;> cases legacy <;> decide

abbrev hospitalPPO (approved tiedOtherPatients : Bool) := approved ∧ ¬tiedOtherPatients
abbrev medicalPPO (approved tiedUnrelated : Bool) := approved ∧ ¬tiedUnrelated

--@ 39130 39256 | 优选安排批准不能治愈捆绑，选择产品价款系于其他病人合同与准入系于无关协议是两个独立禁令 | 医院与医疗公司分别适用，批准按176I，独立布尔事实，不将所有相关合同一并禁止
theorem unrelatedContracts (approved tiePrice tieEntry : Bool) :
    (hospitalPPO approved tiePrice ∧ ¬medicalPPO approved tieEntry ↔
      approved ∧ ¬tiePrice ∧ tieEntry) ∧
    ¬hospitalPPO true true ∧ medicalPPO true false := by
  cases approved <;> cases tiePrice <;> cases tieEntry <;> decide

abbrev secretaryBond (posted firstDay : Nat) (ended replaced : Bool) :=
  posted < firstDay ∧ (ended → replaced)

--@ 39131 | 秘书上任前具保不替代担保公司丧失权限时立即换保 | 合格形式和金额，replaced表示立即依规更换，顺序按严格事件点
theorem bondRenewal (bond start : Nat) (loss : Bool) :
    (secretaryBond bond start loss true ∧ ¬secretaryBond bond start loss false ↔
      bond < start ∧ loss) := by cases loss <;> simp [secretaryBond]

abbrev financialPublicity (assets samePlace sameWeight bothAnnualBasis : Bool) :=
  assets → samePlace ∧ sameWeight ∧ bothAnnualBasis

--@ 39132 39134 39149 | 资产广告真实、负债披露和依令送审独立，已满足后者不能补救给付误述或显著性欠缺 | 州内公司资产广告，已在同处列负债且年报口径正确，要求送交才触发，失实指歪曲合同或给付
theorem advertisement (requested submitted weight misstates : Bool) :
    ((requested → submitted) ∧ ¬(financialPublicity true true weight true ∧ ¬misstates) ↔
      (¬requested ∨ submitted) ∧ (¬weight ∨ misstates)) ∧
    ¬financialPublicity true true false true := by
  cases requested <;> cases submitted <;> cases weight <;> cases misstates <;> decide

abbrev commissionLicense (officer subscriberNegotiation earnsCommission : Bool) :=
  earnsCommission ∧ ¬(officer ∧ subscriberNegotiation)
abbrev benefitClass (ordinary officer : Bool) := ordinary ∨ officer

--@ 39133 39153 | 高管列入可获员工保障群，同时在代表公司合法洽办订户合同时可落佣金代理许可条排除 | 假定确由该公司委派、报酬含佣金，限定洽谈延续续订之一；许可排除只及§25，不强制发保
theorem officerRoles (officer talks : Bool) :
    (benefitClass false officer ∧ ¬commissionLicense officer talks true ↔
      officer ∧ talks) ∧ commissionLicense false true true := by
  cases officer <;> cases talks <;> decide

abbrev disclosureException (anonymous belief patientFraud providerWrong : Bool) :=
  anonymous ∨ (belief ∧ (patientFraud ∨ providerWrong))

--@ 39136 39250 39442 | 精神健康资料，匿名汇总例外与有理由怀疑欺诈或专业不当向指定机关披露利用数据不同，均不许可强制书面同意换给付 | 仅各自(c)(d)及(a)，匿名指不识别任何相关人，怀疑主体和接收方适格，专业不当关联服务，保密法和其他例外另审
theorem mentalDisclosure (anonymous belief provider : Bool) :
    (disclosureException anonymous belief false provider ∧ ¬anonymous ↔
      ¬anonymous ∧ belief ∧ provider) ∧
    (let writtenAsPrice := true; ¬(disclosureException true false false false ∧ ¬writtenAsPrice)) := by
  cases anonymous <;> cases belief <;> cases provider <;> decide

abbrev acquisitionCost (year fees approval amount : Nat) :=
  amount ≤ approval ∧ 100*amount ≤ (if year ≤ 5 then 20 else 10)*fees

--@ 39137 | 合规证后第五与第六年招徕费容量缩减，若核准额本低则上限改变无实际影响 | 年份从1数，同一单位年度已赚订费与核准费，管理费另算
theorem salesCost (fees cap amount : Nat) :
    (acquisitionCost 5 fees cap amount ∧ ¬acquisitionCost 6 fees cap amount ↔
      amount ≤ cap ∧ 5*amount ≤ fees ∧ fees < 10*amount) ∧
    (10*cap ≤ fees → (acquisitionCost 5 fees cap amount ↔ acquisitionCost 6 fees cap amount)) := by
  simp [acquisitionCost]
  omega

abbrev propertyTaxFree (leased ownPurpose charity exemptHealth : Bool) :=
  ¬leased ∨ (ownPurpose ∧ (charity ∨ exemptHealth))

--@ 39138 39142 39238 39242 | 两章慈善公司一般免税中，出租部分即便承租者为公益主体也须自己按宗旨占用，未租部分不受这项限制 | 本条批准取得房产，符合59 §5慈善或本州合格免税非营利卫生主体，不排其他税法限制
theorem leaseLimit (charity health use : Bool) :
    propertyTaxFree false false false false ∧
    (propertyTaxFree true true charity health ∧ ¬propertyTaxFree true use charity health ↔
      (charity ∨ health) ∧ ¬use) := by
  cases charity <;> cases health <;> cases use <;> decide

abbrev investProvider (board committee commissioner efficiency costs benefits : Bool) :=
  (board ∨ committee) ∧ commissioner ∧ (efficiency ∨ costs ∨ benefits)

--@ 39161 39247 | 医院或服务机构贷款投资同时需主管批准及董事会或授权委员会先行决议；仅提高效率也能过目的审查 | 限各章医卫提供者投资专条，已考虑订户协议费率效果，非一般行政外包，其他投资限制不排除
theorem providerLoan (board panel approval : Bool) :
    (investProvider board panel approval true false false ↔
      approval ∧ (board ∨ panel)) ∧ ¬investProvider true true true false false false := by
  cases board <;> cases panel <;> cases approval <;> decide

abbrev byConsent (one two : Bool) := one ∧ two
abbrev reviewPath (days : Nat) (injured : Bool) := injured ∧ days ≤ 30

--@ 39139 39240 39371 | 医院订户交保险主管须双方同意；医疗与牙科受不利者可在争议30日内单方提请委员会 | 订户纠纷，比较移送入口，非把医疗另有10日司法审查期套用牙科，医疗机构间争议路径不在此例
theorem disputeConsent (other : Bool) (days : Nat) :
    (reviewPath days true ∧ ¬byConsent true other ↔ days ≤ 30 ∧ ¬other) ∧
    byConsent true true ∧ ¬reviewPath 31 true := by
  cases other <;> simp [reviewPath, byConsent]

abbrev reviewC (submitted decided proper : Bool) := submitted ∧ decided ∧ proper

--@ 39337 39139 | 机构间争议两条不同效力，176C公卫决定可循适当程序复核，176A双方同意交中心后作出决定就事实终局 | 只比文示路径，终局不推及法律问题，不将可复核解为必改判
theorem organizationReview (submitted decided proper : Bool) :
    (reviewC submitted decided proper ∧ ¬(submitted ∧ decided) ↔ False) ∧
    (byConsent true true ∧ submitted ∧ decided ∧ ¬reviewC submitted decided proper ↔
      submitted ∧ decided ∧ ¬proper) := by
  cases submitted <;> cases decided <;> cases proper <;> decide

abbrev annualStatement (monthDay verified : Nat) := monthDay ≤ 301 ∧ 2 ≤ verified

--@ 39140 39329 39351 39383 39401 | 五类服务公司上年底财务申报，3月1日含当日且至少两名主要职员核实；人数与日期不可互补 | 各自保险主管办公室，月日编码，有效日期且无顺延，必要内容齐备，176C另有税表
theorem reportBounds (date count : Nat) :
    (annualStatement date count ∧ ¬annualStatement (date+1) count ↔
      date=301 ∧ 2 ≤ count) ∧ ¬annualStatement 228 1 ∧ annualStatement 301 2 := by
  unfold annualStatement
  omega

abbrev annualExcise (dueHundreds days : Nat) := dueHundreds + 50*days

--@ 39339 39340 39351 | 176C财产免税不消灭全年订费1%消费税及逾报每日50；保险报表的两主要职员不足替代多数董事宣誓 | 模型取订费为百美元整倍，美元计合计，确已怠报；税表亦3月1日，九人董事会且仅二董事签不足
theorem exciseDelay (hundreds days : Nat) :
    annualExcise hundreds (days+1) = annualExcise hundreds days + 50 ∧
    annualStatement 301 2 ∧ ¬(9 < 2*(2:Nat)) ∧ annualExcise 100 0 = 100 := by
  unfold annualExcise annualStatement
  omega

abbrev fraudCancel (fraud notice : Bool) := fraud ∧ notice

--@ 39143 39318 39380 39398 | 适格居民已有欺诈理由时，拒发和取消都是裁量，但取消另需适当通知 | 一般居民及章程资格，限对公司欺诈，其他拒绝原因假定无，不解读成必须拒保
theorem cancellationNotice (fraud notice : Bool) :
    (fraud ∧ ¬fraudCancel fraud notice ↔ fraud ∧ ¬notice) ∧
    fraudCancel true true ∧ ¬fraudCancel false true := by
  cases fraud <;> cases notice <;> decide

abbrev supplement (hospital doctor renalOnly : Bool) (distance : Nat) :=
  hospital ∧ doctor ∧ ¬renalOnly ∧ distance ≤ 90

--@ 39143 39325 | Medicare双资格因年龄残障者可在触发月前后各90日进入补充保障，但生效不得早于Medicare | 距离按月边缘外整日计算，触发为生效或退休失保月，排除仅终末肾病，假定同一时间轴无其他限制
theorem supplementStart (distance desired medicare : Nat) :
    (supplement true true false distance ∧ desired < max desired medicare ↔
      distance ≤ 90 ∧ desired < medicare) ∧ ¬supplement true true true 0 := by
  simp [supplement] <;> omega

abbrev assistanceRate (designated offered projected : Bool) :=
  designated → offered ∧ projected

--@ 39144 39326 | 医疗援助指定群体既须获Medicare团体补充要约也须按群体预测经验定价 | 主管指定事实给定，仅此条强制要约及费率依据，不设统一价格
theorem assistanceOffer (named offered projected : Bool) :
    (¬assistanceRate named offered projected ∧ offered ↔ named ∧ offered ∧ ¬projected) := by
  cases named <;> cases offered <;> cases projected <;> decide

abbrev premiumRecovery (increase first second finance : Nat) :=
  first+second=increase ∧ finance=0

--@ 39145 39327 | 已按估算缴费后获批追增额分至剩余两期，若首期增量已定且不越额则次期唯一，附加筹资费为零 | Medicare个人或团体补充合同，整数同单位，无其他增费，不自行强加两期等额
theorem allocatedPremium (total first second charge : Nat) (fit : first ≤ total) :
    (premiumRecovery total first second charge ↔ second=total-first ∧ charge=0) := by
  unfold premiumRecovery
  omega

abbrev reinsuranceBar (supplemental nongroupM : Bool) (old newPremium : Nat) :=
  supplemental ∨ nongroupM → newPremium=old

--@ 39146 39257 39173 | 再保险虽可订立，176K补充与176M非团体保费均不得因该成本改变，不能将医院非团体章排除的K产品误删 | 其他费率因素固定，K及M归属为法定产品，不判团体其他费率自由
theorem protectedProducts (k : Bool) (before after : Nat) :
    (reinsuranceBar k (!k) before after ↔ before=after) ∧
    (reinsuranceBar false false before after) := by
  cases k <;> simp [reinsuranceBar,eq_comm]

abbrev hospitalBoard (old : Bool) (date annual count employers workers : Nat) :=
  19510101 ≤ date ∧ (old → annual ≤ date) → count=31 ∧ employers=3 ∧ workers=2

--@ 39147 39158 | 1951年适用时既存医院服务公司董事构成过渡至下次年会，同为30人结构，相较新公司差异只在过渡窗口 | 历史条文时点切片，年会在1951起始日后，三名合格出资雇主代表及二名劳方符合，不涉任期
theorem boardTransition (date meeting : Nat) :
    (hospitalBoard true date meeting 30 3 2 ∧ ¬hospitalBoard false date meeting 30 3 2 ↔
      19510101 ≤ date ∧ date < meeting) ∧ hospitalBoard false date meeting 31 3 2 := by
  simp [hospitalBoard] <;> omega

--@ 39148 39256 | 医院章程修订采纳后30日内报批，医疗公司规则变更生效前30日备案；若同日备案最晚交集取两个界限较早者 | 两独立文件共用相对日轴，采纳后生效，提前30日按最少提前计算，核准与事后否决另判
theorem filingDirections (filing effective : Nat) (lead : 30 ≤ effective) :
    (filing ≤ 30 ∧ filing+30 ≤ effective ↔ filing ≤ min 30 (effective-30)) ∧
    ((30:Nat)+30 ≤ effective ↔ 60 ≤ effective) := by omega

abbrev requiredStaff (proper accounting claims underwriting actuarial : Bool) :=
  proper ∧ accounting ∧ claims ∧ underwriting ∧ actuarial
abbrev ableToCertify (staff debtsOK directorsOK : Bool) := staff ∧ debtsOK ∧ directorsOK

--@ 39159 39171 | 适当会计体系和四项胜任岗位是持续要求；即使满足也不能替代开业证明前的负债与董监资质审查 | 可用全职或顾问，精算和承保含经验，负债仅容核准合理设立费，主管其他满意及宣誓条件另审
theorem certificationGate (actuary debt people : Bool) :
    ((requiredStaff true true true true actuary ∧
      ¬ableToCertify actuary debt people) ↔ actuary ∧ (¬debt ∨ ¬people)) := by
  cases actuary <;> cases debt <;> cases people <;> decide

abbrev contingentFirst (surplus premium losses : Nat) :=
  min (40*losses) (50*surplus + min (3*premium) (15*losses))

--@ 39152 | 首年特别准备金在保费至少损失五倍后保费项饱和，此时总额触40%上限恰在盈余不少于损失一半 | 以百分之一货币单位算式，正盈余且资金足，无准予减额，仅首年公式，不假设可突破可用盈余
theorem reserveSaturation (surplus premium losses : Nat) (h : 5*losses ≤ premium) :
    (contingentFirst surplus premium losses = 40*losses ↔ losses ≤ 2*surplus) ∧
    contingentFirst surplus premium losses = contingentFirst surplus (premium+1) losses := by
  unfold contingentFirst
  omega



abbrev contractSteps (formDay complete decision : Nat) : Prop :=
  formDay ≤ 15 ∧ decision ≤ complete+45
abbrev interestRoute (late investigating : Bool) (day : Nat) :=
  late ∧ ¬investigating ∧ 45 ≤ day

--@ 39175 39321 | 直接支付条款中15日给表与收齐后45日处理，不能合写自原通知60日完成 | 首次服务通知为0，给表即收，患者可延后交回，处理含付款或书面拒付理由或补件通知，非K/M冲突条款
theorem claimSteps (forms complete action : Nat) (h : forms ≤ complete) :
    (contractSteps forms complete action ∧ 60 < action →
      forms ≤ 15 ∧ forms ≤ complete ∧ 15 < complete ∧ action ≤ complete+45) ∧
    contractSteps 15 16 61 ∧ ¬contractSteps 16 16 60 := by
  unfold contractSteps
  omega

--@ 39175 | 医院公司不遵从处理段时利息起算看索赔通知后45日，未必是收齐表后45日，涉嫌欺诈调查排除利息 | 已认定未遵从且存在应付给付，计算追溯起点；月1.5%年18%上限另核，未推定医疗公司同责
theorem interestOrigin (returned day : Nat) :
    (interestRoute true false day ∧ day < returned+45 ↔
      45 ≤ day ∧ day < returned+45) ∧ ¬interestRoute true true 100 := by simp [interestRoute]

abbrev contractFiling (attachment filed approved : Bool) :=
  attachment → filed ∧ approved

--@ 39150 39175 39381 39399 | 医院、牙科与验光缴款宽限最低十日，医院合同拟附属的批单也受主合同表式备案审批要求拘束 | 假设医院主表适用两项程序且批单拟成为合同一部分，宽限判各自合同文本，剔除另有冲突的产品
theorem graceAndRider (days : Nat) (filed : Bool) :
    (10 ≤ days ∧ ¬(10 ≤ days ∧ contractFiling true filed false) ↔ 10 ≤ days) ∧
    (10 ≤ (10:Nat) ∧ ¬10 ≤ (9:Nat)) := by simp [contractFiling]

abbrev mayPetition (profit fraud : Bool) := profit ∨ fraud
abbrev permanentStage (applied hearing : Bool) := applied ∧ hearing

--@ 39151 39241 39338 39372 39392 | 五种非营利服务法人营利运营与欺诈任一可成申请依据，临时禁令不以终局听证为先，转永久须充分听证 | 主管已确认事实，176C为公卫部门其余保险主管，限两项理由及已提申请，法院仍裁量，其他事由另论
theorem interimOnly (profit fraud hearing : Bool) :
    (mayPetition profit fraud ∧ ¬permanentStage (profit || fraud) hearing ↔
      (profit ∨ fraud) ∧ ¬hearing) ∧ mayPetition true false ∧ mayPetition false true := by
  cases profit <;> cases fraud <;> cases hearing <;> decide

abbrev voteRequired (office : Bool) (amount threshold : Nat) := office ∨ threshold < amount

--@ 39154 39239 39370 | 普通人员年酬仅牙科需预先表决的区间为5000以上至医院医疗调整后界，高管任额都须 | 美元，医院医疗假定相同适用界，未调时20000，可按1969年基准CPI调整，普通人员非董事或受托人
theorem payVotes (officer : Bool) (money level : Nat) :
    (voteRequired officer money 5000 ∧ ¬voteRequired officer money level ↔
      ¬officer ∧ 5000 < money ∧ money ≤ level) ∧
    voteRequired true 1 level ∧ ¬voteRequired false 20000 20000 := by
  cases officer <;> simp [voteRequired] <;> omega

--@ 39154 39239 | 三年后延期支付一般不得逾年酬八分之一，越界才依赖主管批准较大比例 | 延付而非约定超过三年的服务报酬，主管已核准额外百分比足够
theorem deferredPay (salary delayed : Nat) (approved : Bool) :
    ((1000*delayed ≤ 125*salary ∨ approved) ∧ ¬1000*delayed ≤ 125*salary ↔
      salary < 8*delayed ∧ approved) := by
  cases approved <;> simp <;> omega

abbrev deduction (written : Bool) (notice : Nat) := written ∧ 60 ≤ notice

--@ 39155 39245 39342 | 适用公职薪扣转引下，撤销书面授权通知须提前60日，59日或纯口头不足 | 依175 §138A相关规定，仅本州州县市雇员本人应付之订费，指定收件人已收到，不移入人寿团体资格
theorem payrollWithdrawal (earlier now : Nat) (before : earlier ≤ now) :
    (deduction true (now-earlier) ↔ earlier+60 ≤ now) ∧
    ¬deduction false 60 ∧ ¬deduction true 59 := by
  simp [deduction]
  omega

abbrev residualFine (separate valid : Bool) (fine : Nat) :=
  valid ∧ ¬separate ∧ fine ≤ 500

--@ 39157 39160 | 他条部分无效不传至独立有效违例，只有无法律另罚时本章补充罚金上限500 | 已有独立有效条款违反，separate指该违例另有法定惩罚，不判断罚多少或追诉
theorem severableFine (otherPenalty invalidOther : Bool) (amount : Nat) :
    (residualFine otherPenalty true amount ∧ invalidOther ↔
      invalidOther ∧ ¬otherPenalty ∧ amount ≤ 500) ∧
    ¬residualFine true true 100 ∧ ¬residualFine false false 10 := by
  cases invalidOther <;> cases otherPenalty <;> simp [residualFine]

abbrev estatePayment (sum elapsed : Nat) (written goodFaith : Bool) :=
  sum ≤ 2000 ∧ 60 ≤ elapsed ∧ ¬written ∧ goodFaith

--@ 39162 39248 39375 | 订户死亡小额遗产支付须总额不超2000及已过60日；分拆两笔不能规避，付款前收到遗产代理书面请求亦阻断 | 同一公司同一合同，法定近亲、善意，美元，支付获免责仅及所付额，日数自死亡
theorem estateAggregation (a b : Nat) (ha : a ≤ 2000) (hb : b ≤ 2000) :
    (estatePayment a 60 false true ∧ estatePayment b 60 false true ∧
      ¬estatePayment (a+b) 60 false true ↔ 2000 < a+b) ∧
    ¬estatePayment 2000 59 false true ∧ ¬estatePayment 2000 60 true true := by
  simp [estatePayment,ha,hb]

abbrev replacement (days : Nat) (prior eligible : Bool) :=
  days ≤ 60 ∧ prior ∧ eligible
abbrev enrollPeriod (order participated : Bool) (window : Nat) :=
  order ∧ participated → window=30

--@ 39163 39251 39427 | HMO破产后受命的上一轮参与方须自破产日给30日窗口，团体合同中止后60日内替保须立即覆盖合格原成员 | 上轮费率保障不变，原有效且继约其他资格已满足，不按在职住院妊娠排，计时起点不同，非个人退出
theorem insolvencyDates (discontinue replacementAt : Nat) (h : discontinue ≤ replacementAt) :
    (replacement (replacementAt-discontinue) true true ↔ replacementAt ≤ discontinue+60) ∧
    enrollPeriod true true 30 ∧ ¬enrollPeriod true true 29 ∧
    replacement 60 true true ∧ ¬replacement 1 false true := by
  simp [replacement, enrollPeriod]
  omega

abbrev taxStatements (resident creditable written verified : Bool) :=
  resident ∧ creditable → written ∧ verified

--@ 39164 39252 39435 | 州居民获可信保障，书面说明与另报税务机关核实不可相互替代 | 依62C §8B，报告为另行核实说明，176G限其文中carrier，不定期限格式
theorem separateFilings (r c : Bool) :
    (¬taxStatements r c true false ↔ r ∧ c) ∧
    (¬taxStatements r c false true ↔ r ∧ c) := by simp [taxStatements]

abbrev attribution (possible allocated changed notice : Bool) :=
  (possible → allocated) ∧ (changed → notice)

--@ 39166 39253 39436 39541 | 尽可能归属初级保健人员与会员更换须告知为独立条件，无法预先归属不能免除实际更换通知 | 可行性给定，通知向承保方，不推定未经通知的其他法律后果
theorem primaryChange (possible changed : Bool) :
    (attribution possible false changed false ↔ ¬possible ∧ ¬changed) ∧
    attribution true true true true := by
  cases possible <;> cases changed <;> decide

abbrev patientRelease (legal network purpose treated : Bool) :=
  legal ∧ network ∧ purpose ∧ treated

--@ 39167 39254 39437 39542 | 个人网络提供者只能获得其治疗过的病人逐人资料，合同内且治疗目的仍不替代隐私法限制 | 限个体提供者及治疗协作等目的，其他合同转诊价目和聚合数据分开
theorem patientBoundary (legal treated : Bool) :
    (¬patientRelease legal true true treated ↔ ¬legal ∨ ¬treated) ∧
    ¬patientRelease true false true true := by
  cases legal <;> cases treated <;> decide

abbrev remoteRate (face video audio : Nat) := face ≤ video ∧ face ≤ audio

--@ 39168 39255 39438 | 指定网络内行为健康服务的音频与视频支付下限各按面诊，合并平均等于面诊仍可能不足，双合格只能同额 | 同一服务，176O列举提供者，非总额支付，视频可较高不意味电话可低
theorem telehealthMean (face video audio : Nat) (mean : video + audio = 2*face) :
    (remoteRate face video audio ↔ video=audio) ∧ ¬remoteRate 100 110 90 := by
  unfold remoteRate
  omega

abbrev examWindow (elapsed : Nat) (prudent erisa : Bool) :=
  ¬erisa ∧ (3 ≤ elapsed ∨ prudent)

--@ 39173 39333 39335 39387 39404 39501 | 五类服务法人和合格法律计划主办人至少三年一次检查，认为适宜时可提前，ERISA排除只在法律计划该项适用 | 自上次检查整年，假定无中间检查，ERISA为受该法雇主或员工组织主办者，不推至其他主体
theorem prudentVisit (years : Nat) (early : Bool) :
    (examWindow years early false ∧ ¬examWindow years false false ↔
      years < 3 ∧ early) ∧ ¬examWindow years early true := by
  cases early <;> simp [examWindow] <;> omega

abbrev examiner (chief delegated : Bool) := chief ∨ delegated

--@ 39174 39333 39335 39387 39404 | 检查账册访问权包括合格授权检查者，只认保险主管本人会错挡代理 | 限各章检查自由阅账权限，delegated含各章指定代理人，不扩至公众阅卷
theorem examinerAccess (chief agent : Bool) :
    (examiner chief agent ∧ ¬chief ↔ ¬chief ∧ agent) := by
  cases chief <;> cases agent <;> decide

abbrev adultFamily (base adult support covered : Bool) :=
  (base ∨ (adult ∧ support)) ∧ covered

--@ 39237 39368 39388 39396 | 医疗与验光定义另收受供养成年亲属，相对牙科只列配偶子女寄养儿童；定义合格还须有证书给付 | base为三种共同亲属，非base成年亲属无其他身份，验光合同已指名时才置covered为真，其他法定扩大另查
theorem adultRelative (base related supported named : Bool) :
    (adultFamily base related supported named ∧ ¬(base ∧ named) ↔
      ¬base ∧ related ∧ supported ∧ named) := by
  cases base <;> cases related <;> cases supported <;> cases named <;> decide

abbrev outsideOperator (correct exempt : Bool) := ¬correct ∧ ¬exempt

--@ 39244 39374 | 医疗或牙科非营利计划若只查本章公司资格会漏看各自例外，176C法定合法既有活动即是见证 | exempt仅本条列举且活动独立合法，非单凭公益或章号足够，不替代其他牌照
theorem planExclusion (rightClass exception : Bool) :
    (¬rightClass ∧ ¬outsideOperator rightClass exception ↔ ¬rightClass ∧ exception) ∧
    ¬outsideOperator false true ∧ outsideOperator false false := by
  cases rightClass <;> cases exception <;> decide

abbrev equityB (publicOfficial aggrieved : Bool) := publicOfficial ∨ aggrieved

--@ 39246 39376 | 医疗计划衡平执行枚举另含受不利当事人，牙科同类公职起诉条未列这种私人身份 | 公职者为主管、总检察长或地区检察官，均限SJC明文路径，不推断牙科无其他救济
theorem equityStanding (official hurt : Bool) :
    (equityB official hurt ∧ ¬official ↔ hurt ∧ ¬official) := by
  cases official <;> cases hurt <;> decide

abbrev organizers (total outside : Nat) := 7 ≤ total ∧ total < 2*outside

--@ 39249 39377 39394 39256 39378 | 医疗牙科验光均至少七名设立人；医疗牙科成员规则取设立人为基准时七人至少四名非本州执照提供者 | 验光只共用人数起点，不套用非提供者多数，伦理与批准另审
theorem foundingMajority (n : Nat) :
    (organizers 7 n ↔ 4 ≤ n) ∧ ¬organizers 6 6 ∧ (7 ≤ (7:Nat)) := by
  unfold organizers
  omega

--@ 39256 39378 | 医疗和牙科董事的两组多数必须重合，偶数董事会至少二名同时非服务者且认购或承诺认购 | 四格为两条件均具、仅具其一和皆无，偶数总数；非仅分别核人数而忽略相容性
theorem dualMajorities (both left right neither half : Nat)
    (total : both+left+right+neither = 2*half)
    (h1 : half < both+left) (h2 : half < both+right) :
    2+neither ≤ both := by omega

abbrev physicianEntry (resides works follows : Bool) := (resides ∨ works) ∧ follows

--@ 39324 39348 39382 39400 | 各章合格注册从业者可凭居住或执业地取得签约或参加权，只认居住会漏异地执业者 | 公司或医疗组织已在所在地运营，按章分别为通常业务地或行医地，资格与规则满足，不推定任意价格
theorem professionalEntry (resident works follows : Bool) :
    (physicianEntry resident works follows ∧ ¬resident ↔
      ¬resident ∧ works ∧ follows) := by
  cases resident <;> cases works <;> cases follows <;> decide

abbrev electronicAsset (cost years : Nat) := 100000 ≤ cost ∧ years ≤ 10

--@ 39330 | 数据设备购入价而非现值达十万且十年内全摊销才入可用资产窗口 | 医疗公司可计非必须，整年且确为全摊销
theorem equipmentCost (cost value years : Nat) (h : value ≤ cost) :
    (electronicAsset cost years ∧ ¬electronicAsset value years ↔
      100000 ≤ cost ∧ value < 100000 ∧ years ≤ 10) ∧
    (electronicAsset value years → electronicAsset cost years) := by
  unfold electronicAsset
  omega


abbrev riskExemption (single group : Nat) :=
  single < 500000000 ∧ group < 1000000000
abbrev governance (monthDay : Nat) (executive secretary boardCopy : Bool) :=
  monthDay ≤ 601 ∧ (executive ∨ secretary) ∧ boardCopy

--@ 39331 39385 39402 39407 39502 39080 39660 | 医疗、牙科、验光、HMO、保险型法律服务计划、互助及有限社团引入176V，§5(a)双低门槛，实体与集团同比增加时先触及者决定何时脱离 | 仅非政府保险人且有集团，美元计法定保费基，已剔联邦项目，排除过渡、个别减免与主管要求，不把失(a)等同全项申报
theorem riskThreshold (own group delta : Nat)
    (small : own < 500000000) (smallGroup : group < 1000000000) :
    (¬riskExemption (own+delta) (group+delta) ↔
      min (500000000-own) (1000000000-group) ≤ delta) := by
  unfold riskExemption
  omega

--@ 39332 39386 39403 39408 39503 39081 39661 | 七类专章176W治理披露普通路径截至6月1日，执行长或公司秘书签署均可，签署不能替代董事会或适格委员会副本 | 依176W §§1–2限医疗牙科验光HMO、互助及有限社团与保险型法律服务计划，非政府、州内主管、无等效文件替代，签字含法定证明
theorem governanceSignatures (ceo secretary furnished : Bool) :
    (governance 601 ceo secretary furnished ↔ (ceo ∨ secretary) ∧ furnished) ∧
    ¬governance 602 true true true ∧ ¬governance 601 true true false := by
  cases ceo <;> cases secretary <;> cases furnished <;> decide

abbrev medicalPlanC (regular entitlement : Bool) := regular ∧ entitlement
abbrev normalCarve (connected preserved : Bool) := connected ∧ ¬preserved

--@ 39334 39344 39343 | 定期交费换医疗权益且在本州法下经营的计划落176C一般规则，雇主自为雇员供医不可仅据该章禁止 | 只判服务计划定义与通常保险法排除，保留本章另定、雇主供医不禁止及独立法律，不推定免所有监管
theorem medicalCarve (regular entitled other : Bool) :
    (normalCarve (regular && entitled) other ↔ medicalPlanC regular entitled ∧ ¬other) ∧
    ¬normalCarve true true := by
  cases regular <;> cases entitled <;> cases other <;> decide

abbrev bankC (authorized cooperative federal inState permitted : Bool) :=
  authorized ∨ cooperative ∨ (federal ∧ inState ∧ permitted)

--@ 39336 39238 | 176C联邦储贷份额路径要求本州且符合176B §10授权限制，即便记录完备也不能补足地域 | 不属州库许可银行或合作银行另路，固定合格联邦储贷，permitted含董事会或获权委员会先批与记录
theorem depositPlace (here board committee recorded : Bool) :
    (bankC false false true here ((board || committee) && recorded) ↔
      here ∧ (board ∨ committee) ∧ recorded) := by
  simp [bankC]

abbrev boardC (size seats : Nat) := 9 ≤ size ∧ 3 ≤ seats ∧ 3*seats ≤ size

--@ 39345 | 176C两类董事各至少三名又不超三分之一，九至十一人会两类各锁为三，十二人首次容四 | 一类订户、一类合格非关联医师，独立计类不假设二者互斥
theorem boardRange (n a b : Nat) (lo : 9 ≤ n) (hi : n < 12) :
    (boardC n a ∧ boardC n b ↔ a=3 ∧ b=3) ∧ boardC 12 4 := by
  unfold boardC
  omega

abbrev organizationC (doctors : Nat) (direct fixedFirst fixedSecond : Bool) :=
  5 ≤ doctors ∧ ¬direct ∧ ¬fixedFirst ∧ ¬fixedSecond

--@ 39346 39347 | 五名合格医师已足组织下限，不能由公司直接雇员诊治或把任一层约成固定金额 | 适格176C服务公司和医疗组织协议，公卫审批且比例和资金单位方式满足；direct指公司自供医疗，不指组织雇管理人员
theorem twoContracts (n : Nat) (outer inner : Bool) :
    (organizationC n false false false ∧ ¬organizationC n false outer inner ↔
      5 ≤ n ∧ (outer ∨ inner)) ∧ ¬organizationC 5 true false false := by
  cases outer <;> cases inner <;> simp [organizationC]

abbrev subscriptionC (incorporates available : Bool) := incorporates → available
abbrev duesDenial (unpaid graceElapsed : Bool) := unpaid ∧ graceElapsed

--@ 39349 39350 | 通过援引纳入章程须有完整副本可取，欠费拒绝会员权另须合理宽限已过 | 176C已认可适格居民，只有欠费事由，规则取到不替代宽限，假定章程援引和协议经批准
theorem memberRules (copy elapsed : Bool) :
    (subscriptionC true copy ∧ ¬duesDenial true elapsed ↔ copy ∧ ¬elapsed) ∧
    ¬subscriptionC true false ∧ duesDenial true true := by
  cases copy <;> cases elapsed <;> decide

abbrev contingentPower (completed ordered : Bool) := completed ∧ ordered

--@ 39369 39389 39238 | 牙科与验光的特别或有盈余均在首个完整日历年后才可命令，医疗用首个完整营业年；若只有营业年届满则只医疗可达 | 两类时间均作为事实给定，不断定实际各公司会计起止，须主管决定，不能自动计提
theorem surplusOrder (calendar operating ordered : Bool) :
    (contingentPower operating ordered ∧ ¬contingentPower calendar ordered ↔
      operating ∧ ¬calendar ∧ ordered) ∧ ¬contingentPower true false := by
  cases calendar <;> cases operating <;> cases ordered <;> decide

abbrev workCostBar (covered entitlement152 : Bool) := covered ∧ entitlement152

--@ 39242 39373 39393 | 医疗牙科验光均对本可依工伤章享有的服务费排责，不能仅凭工作中发生就套用 | 限订户或获保障亲属，entitlement为152章具体权利，非人员过失侵权
theorem compensationEntitlement (covered injury eligible : Bool) :
    (covered ∧ injury ∧ ¬workCostBar covered eligible ↔
      covered ∧ injury ∧ ¬eligible) := by
  cases covered <;> cases injury <;> cases eligible <;> decide

abbrev discretionaryVision (emergency outside : Bool) := emergency ∨ outside

--@ 39382 39400 | 非参与者提供服务，本州内牙科有权路径；验光仅紧急或州外出现裁量路径，故本州紧急也不等同当然给付 | 遵守章程及合同限制，本州外牙科为裁量；仅比较专项触发，不推到其他强制保障
theorem outOfNetwork (emergency outside : Bool) :
    (¬outside ∧ ¬discretionaryVision emergency outside ↔ ¬outside ∧ ¬emergency) ∧
    discretionaryVision true false ∧ discretionaryVision false true := by
  cases emergency <;> cases outside <;> decide

abbrev opticalBoard (size approved subs age members : Nat) :=
  5 ≤ age ∧ 400 ≤ members ∧ size < 2*approved ∧ size ≤ 3*subs

--@ 39395 | 验光董事会十二席，满五年四百名注册者的本州专业团体书面批准至少七席，另需认购或承诺四席 | 两组可重合，age按成立整年，非要求四百名董事
theorem opticalSeats (confirmed subs : Nat) :
    (opticalBoard 12 confirmed subs 5 400 ↔ 7 ≤ confirmed ∧ 4 ≤ subs) ∧
    ¬opticalBoard 12 12 12 4 400 ∧ ¬opticalBoard 12 12 12 5 399 := by
  unfold opticalBoard
  omega

abbrev opticalArrangement (carrierAB licensed175 participating prior : Bool) :=
  (carrierAB ∨ licensed175) ∧ participating ∧ prior

--@ 39397 39400 | 验光跨公司合作中，对方适格及已有参与验光师仍不能免另行书面事先批准 | 适格176A/B或175 §§108–111公司，限州内订户，协议并符175 §108，参与按176F §7书面签约
theorem opticalApproval (carrier authority signed : Bool) :
    (opticalArrangement carrier authority signed true ∧
      ¬opticalArrangement carrier authority signed false ↔
      (carrier ∨ authority) ∧ signed) := by simp [opticalArrangement]


abbrev hmoQuota (size effective : Nat) := 5 ≤ size ∧ groupQuota size effective
abbrev coupled (n a g : Nat) (hospital hmo : Bool) : Prop :=
  (hospital = true ↔ groupQuota n (a + if hmo then g else 0)) ∧
  (hmo = true ↔ hmoQuota n (g + if hospital then a else 0))

--@ 39129 39405 | 若把两类团体合同相互视同都写成同期资格方程，49人中各20人互斥报名会产生两个且仅两个布尔解 | 反事实编码审计。给定无其他视同、均适格、无个人筛选；文本提及已登记参保或已发行，不能据方程推定法律认可循环自证
theorem syntheticCycle (hospital hmo : Bool) :
    (coupled 49 20 20 hospital hmo ↔ hospital=hmo) ∧
    ¬groupQuota 49 20 ∧ ¬hmoQuota 49 20 ∧ groupQuota 49 40 ∧ hmoQuota 49 40 := by
  cases hospital <;> cases hmo <;> decide

--@ 39129 39405 | 一方本身已足比例时上述假想方程不再多解，且另一方也足比例 | 至少五人，全员适格，报名互斥；此为数学性质，不替代已生效合同证据
theorem anchoredCycle (n a g : Nat) (size : 5 ≤ n) (fit : a+g ≤ n)
    (base : groupQuota n a) (hospital hmo : Bool) :
    (coupled n a g hospital hmo ↔ hospital ∧ hmo) := by
  have h1 : groupQuota n (a+g) := by
    unfold groupQuota at *
    omega
  have h2 : hmoQuota n (g+a) := ⟨size,by rw [Nat.add_comm];exact h1⟩
  constructor
  · intro h
    have aYes : hospital = true := h.1.mpr (by
      by_cases e : hmo = true
      · rw [if_pos e]; exact h1
      · rw [if_neg e, Nat.add_zero]; exact base)
    exact ⟨aYes,h.2.mpr (by rw [if_pos aYes]; exact h2)⟩
  · rintro ⟨ha,hg⟩
    unfold coupled
    rw [if_pos ha, if_pos hg]
    exact ⟨⟨fun _ => h1,fun _ => ha⟩,⟨fun _ => h2, fun _ => hg⟩⟩

abbrev controls (voting bRights : Nat) :=
  (10 ≤ voting,10 < bRights)

--@ 39405 | 一般表决证券与180章法人单类会员权控制推定在整百分比恰为10时分离 | 按相同百分数比较两条独立推定，180章董事任免权未触发，均可反驳，非认定实际控制
theorem controlEquality (percent : Nat) :
    ((controls percent percent).1 ∧ ¬(controls percent percent).2 ↔ percent=10) := by
  change (10 ≤ percent ∧ ¬10 < percent ↔ percent=10)
  omega

abbrev fiscalReport (days signed : Nat) (threat ordered : Bool) (earlier : Nat) :=
  2 ≤ signed ∧ days ≤ 60 ∧ (threat ∧ ordered → days ≤ earlier)

--@ 39406 | HMO财年报告两名主要职员核实并在60日内，破产风险经提前要求才缩短该期 | 主管已认风险时仍需提前命令，提前日早于60，报告覆盖上财年
theorem acceleratedStatement (day earlier : Nat) (threat order : Bool) :
    (fiscalReport day 2 false false earlier ∧ ¬fiscalReport day 2 threat order earlier ↔
      earlier < day ∧ day ≤ 60 ∧ threat ∧ order) := by
  cases threat <;> cases order <;> simp [fiscalReport] <;> omega

abbrev segregatedHMO (separate allocated diverted : Bool) := separate ∧ allocated ∧ ¬diverted
abbrev directPremium (direct elected : Bool) := direct ∧ elected

--@ 39409 39434 | 公共雇主月费经选择直付HMO不消除作为承保人业务部门单列核算、按规分摊和不得挪用要求 | 32A/B合格公约、拟直接签约，部门由适格主体设，收入挪为无关活动另判
theorem lineOfBusiness (elect diverted : Bool) :
    (directPremium true elect ∧ ¬segregatedHMO true true diverted ↔
      elect ∧ diverted) ∧ ¬segregatedHMO false true false := by
  cases elect <;> cases diverted <;> decide

abbrev dentalChoice (workers : Nat) (restricted represented accepted trust : Bool) :=
  25 ≤ workers ∧ restricted ∧ ¬trust ∧ (represented → accepted)

--@ 39410 | 受限综合牙科在上完整年25人门槛，集体代表先获要约并拒绝可免逐人要约；劳资信托另有考虑义务 | 已签约且出资，代表有明确答复，非成员人数平均，替代方案可选任一执照牙医，雇主无须多负担
theorem alternativeDentist (workers : Nat) (limited unionized : Bool) :
    (dentalChoice workers limited unionized true false ∧
      ¬dentalChoice workers limited unionized false false ↔
      25 ≤ workers ∧ limited ∧ unionized) ∧ ¬dentalChoice 25 true false true true := by
  cases unionized <;> cases limited <;> simp [dentalChoice]

abbrev otherInsurance (hmoActivity explicit : Bool) := ¬hmoActivity ∨ explicit

--@ 39411 39422 | 同一多业公司的一般保险章排除仅及HMO活动且让位本章明定；卫生和职业许可适用时始终保留 | 固定本已受列明保险章及111或112要求约束的公司，本项仅刻画排除范围，未认定具体执业资格
theorem dualCapacity (activity exception : Bool) :
    (¬otherInsurance activity exception ↔ activity ∧ ¬exception) ∧
    otherInsurance false false ∧ otherInsurance true true := by
  cases activity <;> cases exception <;> decide

abbrev hmoDefinition (company prepaid protection : Bool) := company ∧ prepaid ∧ protection
abbrev hmoName (qualified term initials : Bool) := (term ∨ initials) → qualified

--@ 39412 39405 | 本州合格公司即使以固定预付为主，未证明破产保障即不得以HMO缩写规避全称限制 | 固定自愿入会及服务条件，protection为已使主管满意，限名称合同或宣传，不推定定义即执照
theorem forbiddenInitials (protectedFromLoss : Bool) :
    (hmoName protectedFromLoss false true ↔ hmoDefinition true true protectedFromLoss) ∧
    ¬hmoName false true false := by cases protectedFromLoss <;> decide

abbrev bondAlternative (bond deposit reinsured waived : Bool) :=
  bond ∨ deposit ∨ (reinsured ∧ waived)

--@ 39413 39414 | HMO初次材料须有担保合规方案，只有法定承保方再保且获裁量豁免才可在无保证书或等额存放时走豁免 | §15履约担保与§26最低存放分开，方案已含所需再保合同副本，不将获豁免等同免申请
theorem guaranteeWaiver (reinsurance waiver plan : Bool) :
    (plan ∧ bondAlternative false false reinsurance waiver ↔
      plan ∧ reinsurance ∧ waiver) ∧ ¬bondAlternative false false true false := by
  simp [bondAlternative]

--@ 39413 | 两年续证与年度重大变更通知周期不重合，最低续证费1000不得替代年度通知 | 以首次许可后整年末为轴，每年有重大变更，忽略主管具体当年日期，只核届期和费用下限
theorem renewalCadence (k fee : Nat) :
    ((2*k+1)%2 ≠ 0) ∧ (2*k+2)%2=0 ∧
    ((1000 ≤ fee ∧ fee < 1001) ↔ fee=1000) := by omega

abbrev rateBar (unreasonable excessive inadequate discriminatory : Bool) :=
  unreasonable ∨ excessive ∨ inadequate ∨ discriminatory
abbrev productSpecial (supplement conflictK guaranteed conflictM : Bool) :=
  (supplement ∧ conflictK) ∨ (guaranteed ∧ conflictM)

--@ 39415 39173 39129 | 医院团体和普通个人及HMO给付合理性与费率并审，费率不过高仍可能因不足或不公平歧视不得批准 | 无冲突专章优先，过高含可负担性且守偿付精算约束，给付相对价格合理，非取得批准充分条件
theorem rateAdequacy (low unfair : Bool) :
    (rateBar false false low unfair ↔ low ∨ unfair) ∧
    rateBar true false false false := by simp [rateBar]

abbrev deductibleBasis (ded limit : Nat) (account : Bool) :=
  ded ≤ limit ∧ (ded=limit → account)

--@ 39416 | 高免赔额拒批理由保护以HSA年度最高供款为上界，恰同额另须产品内含账户 | §16A(ii)符合联邦高免赔定义且不依赖(i)，金额同单位，仅特定理由，不推得自动批准
theorem highDeduction (ded limit : Nat) :
    (deductibleBasis ded limit true ∧ ¬deductibleBasis ded limit false ↔ ded=limit) ∧
    (deductibleBasis ded limit false ↔ ded < limit) := by
  simp [deductibleBasis] <;> omega

abbrev youngAdult (age count : Nat) (subsidy exchange : Bool) :=
  18 ≤ age ∧ age ≤ 26 ∧ ¬subsidy ∧ 5000 ≤ count ∧ exchange

--@ 39417 39534 | 青年产品拒批保护所转最低标准中，26岁含在内，提供者既往年末5000人且经Connector不能替代个人无雇主补助可及性 | 176J §10既往任一年度合计适格者，假定其他产品和服务标准满足；只判个人和销售门槛，不以不合格个人反推整个产品应拒
theorem youthProduct (n : Nat) (subsidized : Bool) :
    (youngAdult 26 n subsidized true ↔ ¬subsidized ∧ 5000 ≤ n) ∧
    ¬youngAdult 27 n false true ∧ ¬youngAdult 18 n false false := by
  simp [youngAdult]

abbrev regulatoryRequirement (regulation abortion required savesLife : Bool) :=
  regulation ∧ abortion ∧ required ∧ ¬savesLife
abbrev statutoryCare (covered exempt : Bool) := covered ∧ ¬exempt

--@ 39418 39456 | HMO流产相关的规章设定义务限制与制定法直接保障分层，不能把§17的规则制定限制改成排除§4I全部给付 | 2022 c127过渡后合格合同，非保母命，未获宗教豁免；仅按文本规范来源分层，未认定判例优先或未解冲突
theorem statuteAndRule (required exempt : Bool) :
    (regulatoryRequirement true true required false ∧ statutoryCare true exempt ↔
      required ∧ ¬exempt) ∧ ¬regulatoryRequirement false true true false ∧
    statutoryCare true false := by
  cases required <;> cases exempt <;> decide

abbrev enrollmentG (md lag : Nat) := 201 ≤ md ∧ md ≤ 331 ∧ lag ≤ 90

--@ 39419 39143 | Medicare非团体二至三月共同开放，若把医院补充统一6月1日移给HMO，距登记超过90日时不符其生效期限 | 有效月日，额外开放期另许，固定非闰年2月1日至6月1日120日与3月31日至6月1日62日
theorem juneEffective (lag : Nat) :
    (¬enrollmentG 201 lag ↔ 90 < lag) ∧
    ¬enrollmentG 201 120 ∧ enrollmentG 331 62 := by
  simp [enrollmentG]

abbrev memberShield (participating covered costShare : Bool) :=
  participating ∧ covered ∧ ¬costShare
abbrev collapseShield (insolvent provider covered share : Bool) :=
  insolvent ∧ provider ∧ covered ∧ ¬share

--@ 39425 39426 | 参与者未书面订约或漏保护条款依法视为纳入，破产后保护扩及仅有合格付款预期的其他提供者，个人分担例外 | 已提供承保服务，主张HMO欠款，额外费用只核明列三项，破产时其他提供者亦符§22(a)，不授权追收其他受限费用
theorem insolvencyShield (participant covered share : Bool) :
    (collapseShield true true covered share ∧ ¬memberShield participant covered share ↔
      ¬participant ∧ covered ∧ ¬share) ∧
    memberShield true true false ∧ ¬collapseShield true true true true := by
  cases participant <;> cases covered <;> cases share <;> decide

abbrev nextPriority (member : Nat) (participating written clause : Bool) : Option Nat :=
  if written ∧ clause then some (member+1) else
    if participating then some (member+1) else none

--@ 39423 39425 | 受保服务的参与者不得因欠付追人，法定视同纳入保护条款也排在成员紧后一顺位 | 一般资产分配，连续编号，限依法或约定免责提供者，非成员自负分担，本条不算回收金额
theorem priorityAfter (member : Nat) (written clause : Bool) :
    nextPriority member true written clause = some (member+1) ∧
    (nextPriority member false written clause = some (member+1) ↔ written ∧ clause) ∧
    member < member+1 := by
  cases written <;> cases clause <;> simp [nextPriority]

def premiumWorth (p : Nat) := 2*min p 150000000 + (p-150000000)
def neededWorth (p uncovered noncap managed : Nat) :=
  max 100000000 (max (premiumWorth p) (max (100*uncovered) (8*noncap + 4*managed)))

--@ 39429 39430 | HMO续期调整净值四项取大，保费超1.5亿边际率从2%变1%；百万托管款计入净值资产不能再当外加百万 | 单位美分、输入均美元，uncovered为三月合计，noncap剔除按人头与管理支付，托管全额足标、无调整减免和过渡，其他项为净值贡献
theorem worthAndDeposit (p extra : Nat) (h : 150000000 ≤ p) :
    premiumWorth (p+1) = premiumWorth p + 1 ∧
    (neededWorth p 0 0 0 ≤ 100*(1000000+extra) ↔
      p+150000000 ≤ 100*(1000000+extra)) ∧
    neededWorth 0 0 12500000 10000000 = 140000000 := by
  unfold neededWorth premiumWorth
  omega

abbrev controlHearing (notice sent hearing : Nat) :=
  hearing ≤ 30 ∧ notice+20 ≤ hearing ∧ sent+7 ≤ hearing

--@ 39431 | 控制交易申报后30日内听证，主管提前20日通知申报者，申报者提前7日转告；两通知时点确定后有解的最晚各为10和23日 | 自申报起整日，先接后转为场景条件，听证当日终结假设不必，决定另从终结起30日
theorem controlWindow (notice sent : Nat) :
    ((∃ day, controlHearing notice sent day) ↔ notice ≤ 10 ∧ sent ≤ 23) := by
  constructor
  · rintro ⟨day,h⟩
    unfold controlHearing at h
    omega
  · intro h
    exact ⟨30,by unfold controlHearing; omega⟩

def registrationDay (subject : Nat) := max (subject+15) 180
def latePenalty (subject filed : Nat) := min 10000 (500*(filed-registrationDay subject))

--@ 39432 39433 | HMO集团登记初期取受管后15日与法生效后180日较晚者，逾期20日起按日500已达一万上限 | 受管日从条文生效起算，须登记且未展延、无正当理由，已通知听证，裁量全额且不减困难款
theorem registrationPenalty (subject filed : Nat) :
    (latePenalty subject filed=10000 ↔ subject+35 ≤ filed ∧ 200 ≤ filed) ∧
    latePenalty 165 199=9500 := by
  unfold latePenalty registrationDay
  omega

abbrev affiliatedNotice (assets worth value : Nat) :=
  min (3*assets) (25*worth) ≤ 100*value

--@ 39432 | 控股系统指定交易采用资产3%或净值25%较低者，若误须两项均达，漏数额区间为两界间左闭右开 | 前12月31日基数，限明列销售等，无免除，按整美元交叉乘，通知通常提前30日且未被否决才履行
theorem affiliateGap (a w v : Nat) :
    (affiliatedNotice a w v ∧ ¬(3*a ≤ 100*v ∧ 25*w ≤ 100*v) ↔
      min (3*a) (25*w) ≤ 100*v ∧ 100*v < max (3*a) (25*w)) := by
  unfold affiliatedNotice
  omega

abbrev speechRetaliation (otherwise refused goodFaith sole : Bool) :=
  otherwise ∧ refused ∧ goodFaith ∧ sole

--@ 39491 39324 | 医疗服务公司和HMO不得仅因适格提供者善意向病人说明产品要求而拒约或拒付，去掉solely会改变命中集合 | 沟通与病人需求相关，含以往或潜在病人，sole按事实给定，多因不触此窄条不等同合法
theorem providerSpeech (eligible denial faith sole : Bool) :
    (speechRetaliation eligible denial faith true ∧
      ¬speechRetaliation eligible denial faith sole ↔
      eligible ∧ denial ∧ faith ∧ ¬sole) := by
  cases eligible <;> cases denial <;> cases faith <;> cases sole <;> decide

abbrev deceptive (published untrue trick misleading : Bool) :=
  published ∧ (untrue ∨ trick ∨ misleading)

--@ 39495 39496 | HMO业务受93A，公开宣传即使字面非假，只要误导也可属明定不公平欺骗行为 | §8指定宣传、合同或陈述，另有主管禁止使用权限和留档责任，不推断私人损害赔偿成立
theorem misleadingTruth (released trick mislead : Bool) :
    (deceptive released false trick mislead ∧ ¬trick ↔
      released ∧ ¬trick ∧ mislead) := by
  cases released <;> cases trick <;> cases mislead <;> decide


abbrev attorneyParticipation (stateBar written : Bool) := stateBar ∧ written
abbrev nonPrimarySponsor (qualified member family electedOut : Bool) :=
  qualified ∧ (member ∨ family) ∧ ¬electedOut

--@ 39497 39515 39506 | 其他主业法人会员计划只面向真会员及眷属，已退出者不得强纳；州外律师有资格仍需书面约定才能算参与者 | 适格法人，家属关联会员未另退出，排除工会为自己会员供给、法援和附带公益维权等特殊路径
theorem memberCounsel (member family opted : Bool) :
    (nonPrimarySponsor true member family opted ↔ (member ∨ family) ∧ ¬opted) ∧
    attorneyParticipation true true ∧ ¬attorneyParticipation true false := by
  simp [nonPrimarySponsor, attorneyParticipation]

abbrev legalExclusion (unionForMembers motorClub publicPurpose ancillary related : Bool) :=
  unionForMembers ∨ motorClub ∨ (publicPurpose ∧ ancillary ∧ related)

--@ 39506 39515 | 反歧视公益团体提供法律服务并非一律划出会员计划，附带且合理相关才入该定义排除；工会为会员或合规车会报销另有章排除 | 固定其他非营利组织及公益主目的，非法援机关等，三路径效果范围有别，失败不自行确立受管资格
theorem incidentalRights (incidental relevant : Bool) :
    (legalExclusion false false true incidental relevant ↔ incidental ∧ relevant) ∧
    legalExclusion true false false false false ∧ legalExclusion false true false false false := by
  simp [legalExclusion]

abbrev legalCertificate (member complaintRoute : Bool) (grace : Nat) :=
  30 ≤ grace ∧ (member → complaintRoute)

--@ 39512 39516 | 两类法务计划宽限均至少30日，会员证书另要写投诉机制 | 固定给付支付与期间条款俱全，只比较本两节必载内容
theorem remedyClause (route : Bool) (grace : Nat) :
    (legalCertificate false route grace ∧ ¬legalCertificate true route grace ↔
      30 ≤ grace ∧ ¬route) := by
  cases route <;> simp [legalCertificate]

abbrev legalReview (fileToHearing prior : Nat) :=
  fileToHearing ≤ 30 ∧ prior+15 ≤ fileToHearing
abbrev insuredSilence (age : Nat) (written heard : Bool) :=
  30 < age ∧ ¬written ∧ ¬heard

--@ 39513 39517 | 保险型法务与会员计划若在30日内开听证，统一须至少提前15日通知；逾期沉默的视同批准只写在保险路径 | 限契约证书等，顾问委员会已收件，prior为收到书面通知距申请日；无视同文字不推断法律上必拒绝
theorem silentPlan (notice : Nat) :
    ((∃ hearing, legalReview hearing notice) ↔ notice ≤ 15) ∧
    insuredSilence 31 false false ∧ ¬insuredSilence 30 false false ∧
    ¬insuredSilence 31 false true := by
  constructor
  · constructor
    · rintro ⟨d,h⟩; unfold legalReview at h; omega
    · intro h; exact ⟨30, by unfold legalReview; omega⟩
  · decide

abbrev rateFilingH (insuredGroup : Bool) (minimumSurplus : Nat) :=
  ¬(insuredGroup ∧ 20000000 ≤ minimumSurplus)

--@ 39498 39514 39511 | 一般保险法让位本章冲突专款，保险型团体费率流程有持续无分配盈余两千万例外，会员计划本款无此项 | 限175A引入手续，不推至其他证书；最低余额为全程下界，非年末单一余额
theorem legalSurplus (low high : Nat) :
    (rateFilingH false low ∧ ¬rateFilingH true high ∧ rateFilingH true low ↔
      low < 20000000 ∧ 20000000 ≤ high) := by
  simp [rateFilingH]
  omega

abbrev legalReopen (completedYears lead : Nat) := 3 ≤ completedYears ∧ 15 ≤ lead
abbrev legalEnforce (commission advisory : Bool) := commission ∨ advisory

--@ 39499 39507 | 已批法务计划复查受三年和提前十五日书面通知限制；制定执行规则也要公开听证，不从复查移入等待期 | 取适格起点满三年后且无其后决定，规则制定限定本章明文，未审30A程序
theorem reopenPlan (years lead : Nat) (publicHearing : Bool) :
    (publicHearing ∧ ¬legalReopen years lead ↔
      publicHearing ∧ (years < 3 ∨ lead < 15)) ∧ legalReopen 3 15 := by
  cases publicHearing <;> simp [legalReopen] <;> omega

--@ 39505 39509 | 咨询委员会可提一般执行之诉但特别禁令申请文字指主管；主办人欺诈或无力全额偿付均可启动 | 均在高院，申请不等于获准，仅比较列名主体与两个理由
theorem legalRelief (commission advisory fraud inability : Bool) :
    (legalEnforce commission advisory ∧ (fraud ∨ inability) ∧
      ¬(commission ∧ (fraud ∨ inability)) ↔
      ¬commission ∧ advisory ∧ (fraud ∨ inability)) := by
  cases commission <;> cases advisory <;> cases fraud <;> cases inability <;> decide

abbrev transitionI (filed : Nat) (denied : Bool) := filed ≤ 90 ∧ ¬denied
abbrev reportI (days : Nat) (separable list : Bool) :=
  days ≤ 120 ∧ separable ∧ list

--@ 39519 39528 39530 | 优选安排施行前已运营者90日内申请可在未被拒时继续，财年报告120日及财务利用数据可分开另判 | 两日期各自独立起点，相同相对延迟只为比较，名单为必要报告内容之一，过渡仅历史
theorem preferenceClocks (days : Nat) :
    (reportI days true true ∧ ¬transitionI days false ↔
      90 < days ∧ days ≤ 120) ∧ ¬reportI 1 false true ∧ ¬transitionI 1 true := by
  simp [reportI,transitionI]
  omega

abbrev preferredFloor (workers emergency inaccessible : Bool) (standard paid : Nat) :=
  (¬workers → 4*standard ≤ 5*paid) ∧ (emergency ∧ inaccessible → paid=standard)

--@ 39518 39524 39525 | 非优选机构通常至少80%，紧急又不能合理到优选机构须等额；工伤安排只转(b)至(d)，急症规则仍在 | 症状按一般谨慎人严重危险等已评，在医院急诊；同一方式、同币种，不用(a)沉默推工伤可低付
theorem emergencyParity (standard outside : Nat) :
    (preferredFloor false false true standard outside ∧
      ¬preferredFloor false true true standard outside ↔
      4*standard ≤ 5*outside ∧ outside ≠ standard) ∧
    (preferredFloor true true true standard outside ↔ outside=standard) := by
  simp [preferredFloor]
  omega

--@ 39520 39525 | 工伤保险人免优选安排年度征费但急症规则仍适用；其他组织非Medicare补充保费依净额2.28% | 1988年底后本州居民保费，百美元整数净基数，分为美分，扣项认定另审，不把免征等同无需申报
theorem workerAssessment (net : Nat) (h : 0 < net) :
    (let charge := fun workers : Bool => if workers then 0 else 228*net
     charge true = 0 ∧ 0 < charge false ∧ ¬preferredFloor true true true 100 80) := by
  simp [preferredFloor]
  omega

abbrev preferredRight (religion origin orientation affiliation : Bool) :=
  religion ∨ origin ∨ orientation ∨ affiliation

--@ 39523 39526 | 以与另一组织关系为由拒绝优选签约也是禁因，与要求无关捆绑交易可独立发生 | 固定实际拒绝及因果，其他禁因无；另项unrelated为以签无关合同为准入条件，不能反推应自动签约
theorem independentPPO (relationship unrelated : Bool) :
    ((preferredRight false false false relationship ∨ unrelated) ∧ ¬unrelated ↔
      relationship ∧ ¬unrelated) ∧ preferredRight false false true false := by
  cases relationship <;> cases unrelated <;> decide

abbrev resourcesI (surety reinsurance other adequate : Bool) :=
  (surety ∨ reinsurance ∨ other) ∧ adequate

--@ 39529 39414 | 主管认金额满意的再保险证据可直接走优选安排担保路径；HMO另需实际豁免才能省略§15两种担保 | 比较分别适用制度，HMO有合格承保人再保，无保证书或存放，未判断§26
theorem reinsuranceOption (adequate waiver : Bool) :
    (resourcesI false true false adequate ∧ ¬bondAlternative false false true waiver ↔
      adequate ∧ ¬waiver) := by simp [resourcesI,bondAlternative]

--@ 39531 | 优选安排违规没收每项最高一万，合计未超两万不保证各项合法 | 主管听证后确认两独立违例，取最重总和边界，金额为美元
theorem forfeitureEach (x y : Nat) (h : x+y=20000) :
    (x ≤ 10000 ∧ y ≤ 10000 ↔ x=10000 ∧ y=10000) := by omega

abbrev networkReach (inPerson timely heavy : Bool) := inPerson ∧ timely ∧ ¬heavy

--@ 39522 39532 | 优选合同承保适宜远程服务不使过度依赖远程、无法及时面诊的网络达标；176O等一般义务保留 | 固定原可面诊给付且提供者签约，inPerson指实际可及，§9强制给付和非团体冲突优先另核
theorem networkFailure (timely remote : Bool) :
    (¬networkReach true timely remote ↔ ¬timely ∨ remote) ∧
    ¬networkReach false true false := by
  cases timely <;> cases remote <;> decide


abbrev networkOffer (n : Nat) (closed : Bool) := closed ∧ 5000 ≤ n
abbrev cooperativeFiling (n : Nat) (request : Bool) := request ∧ 5000 ≤ n
abbrev planDiscount (base offered : Nat) := 100*offered ≤ 86*base

--@ 39535 39538 | 闭网减网分层方案与合作社应请求提案同以5000为起点，但一项另看闭网、一项看请求；无豁免最低折扣14% | 同一既往年末合计，继续小团体业务，基准为精算最相近非分层计划，主管可能要求更高折扣
theorem groupOffer (count : Nat) (closed request : Bool) :
    (¬(networkOffer count closed ↔ cooperativeFiling count request) ↔
      5000 ≤ count ∧ closed ≠ request) ∧
    planDiscount 100 86 ∧ ¬planDiscount 100 87 := by
  cases closed <;> cases request <;> simp [networkOffer,cooperativeFiling,planDiscount]

def activeShare (outside : Bool) (low secondHigh : Nat) := if outside then low else secondHigh

--@ 39536 | 持续重病治疗特殊保护在网外取最低档，网内最高档改次高档；两档时两路同负担，网内无替代时另有一般网外规则 | 入保前在治，重大中断困难、雇主只供法定窄网或高档、特别机构且无其他提供者，计划年内必要且承保，不把一般网外给付一概读为最低价
theorem tiersCollapse (low runnerUp : Nat) (unavailable : Bool) :
    (activeShare true low runnerUp = activeShare false low runnerUp ↔ low=runnerUp) ∧
    activeShare true low low = activeShare false low low ∧
    ((unavailable ∧ (true:Bool) ∧ (true:Bool)) ↔ unavailable) := by
  simp [activeShare]

abbrev cooperativeCost (own peer : Nat) (denied reason : Bool) :=
  own ≤ peer ∧ ¬(denied ∧ reason)

--@ 39537 | 小企业合作社平价约束与禁止基于健康、年龄、种族或性别拒保彼此独立，降价不治愈禁因拒保 | 按应颁规章的必要内容建模，对照同类非成员，denied和费率可分别为合资格员工及所属企业层事实
theorem memberEquality (own peer : Nat) (denied reason : Bool) :
    (own ≤ peer ∧ ¬cooperativeCost own peer denied reason ↔
      own ≤ peer ∧ denied ∧ reason) ∧ ¬cooperativeCost 101 100 false false := by
  cases denied <;> cases reason <;> simp [cooperativeCost]

abbrev tierDisclosure (ads agreement : Bool) := ads ∧ agreement
abbrev planQuotes (request pricedOne pricedTwo : Bool) :=
  request → pricedOne ∧ pricedTwo

--@ 39540 39545 39548 | 两款供给时应请求报齐价格，分层计划须在宣传及协议显明自付差异，并另向小企业说明参与要求 | 普通适格小企业、无拒绝例外，给定已请求，两项均有分层，participation表示各款均作合理披露
theorem offerDocuments (ads agreement second participation : Bool) :
    (tierDisclosure ads agreement ∧ planQuotes true true second ∧ participation ↔
      ads ∧ agreement ∧ second ∧ participation) ∧
    tierDisclosure true true ∧ ¬planQuotes true true false := by
  simp [tierDisclosure,planQuotes,and_assoc]

abbrev smallStart (date : Nat) := 19920401 < date
abbrev individualStart (date : Nat) := 20070701 ≤ date
abbrev omitMandates (insuredThen : Bool) (years : Nat) := ¬insuredThen ∧ years ≤ 5

--@ 39543 39547 | 1992年4月1日小企业定义适用用严格之后，部分强制项目豁免资格却看当日未供保且不超五年；个人入口含2007年7月1日 | 区分合同事件与当日历史投保事实，豁免仅主管许可拟订标准，非一般免除
theorem twoBenchmarks (date : Nat) (insuredThen : Bool) :
    (smallStart date ∧ ¬individualStart date ↔ 19920401 < date ∧ date < 20070701) ∧
    ¬smallStart 19920401 ∧ individualStart 20070701 ∧
    (omitMandates insuredThen 5 ↔ ¬insuredThen) ∧ ¬omitMandates false 6 := by
  simp [smallStart,individualStart,omitMandates]

--@ 39544 | 成人年龄调整因子最高最低二比一，按序仅验相邻二比一会漏首尾，三档1、2、4为反例 | 20岁以上，同基数缩放，固定正因子且实际取同一标准表，仅此比率
theorem factorChain (a b c : Nat) (h : a ≤ b) (k : b ≤ c) :
    (c ≤ 2*a → b ≤ 2*a ∧ c ≤ 2*b) ∧
    ((2:Nat) ≤ 2*1 ∧ (4:Nat) ≤ 2*2 ∧ ¬(4:Nat) ≤ 2*1) := by omega

abbrev transitionalReport (implement waive : Bool) (report act : Nat) :=
  implement ∨ waive → report < act

--@ 39549 | 过渡再保无论实施或求豁免均须先报告，仅研究不触本条前置 | 历史联邦§1341相关路径，假设收件和细节齐全，不认定今日仍开放
theorem reinsuranceDecision (doIt ask : Bool) (day : Nat) :
    (¬transitionalReport doIt ask day day ↔ doIt ∨ ask) ∧
    transitionalReport doIt ask day (day+1) := by
  cases doIt <;> cases ask <;> simp [transitionalReport]

abbrev miniContinuation (employees endDay loss notice : Nat) :=
  2 ≤ employees ∧ employees ≤ 19 ∧ max loss notice + 60 ≤ endDay

--@ 39550 | 小团体2至19名适格员工路径，事件致失保与法定通知孰晚再保留60日，只从失保计会短少通知滞后天数 | §9(h)、(k)，合格受益人收到(j)(3)通知，书面选择及其他起点与期间要求满足，较长规则另审
theorem delayedElection (count loss notice : Nat) (h : loss < notice) :
    (miniContinuation count (notice+60) loss notice ↔ 2 ≤ count ∧ count ≤ 19) ∧
    ¬miniContinuation count (loss+60) loss notice ∧
    (notice+60)-(loss+60)=notice-loss := by
  unfold miniContinuation
  omega

abbrev medigap (months : Nat) (dual employer : Bool) :=
  6 ≤ months ∧ dual ∧ ¬employer
abbrev initialWindow (elapsed : Nat) := elapsed < 6

--@ 39551 39553 39555 | Medicare补充资格每年在州连续居住至少六月与初次合格后六个月申请窗口方向相反，过初窗不解除年龄健康等歧视禁令 | 个人，双重医院医师资格按年龄或残障且非仅终末肾病，无雇主资格，适格产品和监管起期满足，非HMO容量例外
theorem medicareMonths (residence elapsed : Nat) :
    (medigap residence true false ∧ ¬initialWindow elapsed ↔
      6 ≤ residence ∧ 6 ≤ elapsed) ∧
    ¬medigap 12 true true ∧ initialWindow 5 := by
  simp [medigap,initialWindow]

abbrev marketK (filed approved design : Bool) := filed ∧ approved ∧ design
abbrev savedContract (employer bindingOld : Bool) := employer ∨ bindingOld

--@ 39554 39556 39558 39559 | Medicare现行新售路径的表式申报核准与合规给付设计须并具，法生效前有效合同保留与雇主劳工计划排除分开 | 主管已定实施日，不涉175 §205强制纳入之承保者，saved仅表示本模型不对既有约定强加新售条件
theorem newMarket (employer old design : Bool) :
    (¬savedContract employer old ∧ ¬marketK true true design ↔
      ¬employer ∧ ¬old ∧ ¬design) ∧ ¬marketK true false true := by
  cases employer <;> cases old <;> cases design <;> decide

abbrev medigapChange (years rate : Nat) := years ≤ 3 ∧ rate ≤ 15

--@ 39557 | Medicare升级迟入加费与初入折扣各有15%及三年上限，不能以较低比率换长期 | 限规定时期后的列举产品，前者自首次征费后者自首次获保，整年与整数百分数，是否调整另行裁量
theorem medigapDuration (y rate : Nat) :
    (medigapChange y rate → y*rate ≤ 45) ∧
    ¬medigapChange 4 10 ∧ 4*(10:Nat) < 45 := by
  refine ⟨fun h => ?_,by decide⟩
  exact Nat.mul_le_mul h.1 h.2

abbrev riskDistress (impaired unlikelyClaims ordinaryDebts : Bool) :=
  ¬impaired ∧ (unlikelyClaims ∨ ordinaryDebts)

--@ 39560 39564 | 风险自留集团即未财务受损，也可能因通常债务支付无望达危险状态，联邦地区法院相关禁令可州内执行 | 未资不抵债，既有或合理预期，固定法定禁止招揽等联邦命令与相应认定，非自动禁令
theorem riskOrder (impaired claims debt : Bool) :
    ((impaired ∨ riskDistress impaired claims debt) ∧ ¬impaired ↔
      ¬impaired ∧ (claims ∨ debt)) ∧ riskDistress false false true := by
  cases impaired <;> cases claims <;> cases debt <;> decide

abbrev liabilityExemption (minimumSize participation : Bool) := minimumSize ∨ participation

--@ 39561 39570 39562 | 采购团责任险最少人数和参加比例限制可排除，本章不免机动车无过错或财责的表式保障要求，未被联邦排除者仍可执行 | 限责任险采购集团，联邦优先作为独立事实，不推论实际适用联邦法范围
theorem retainedMotor (size quota preempt : Bool) :
    (liabilityExemption size quota ∧ ¬preempt ↔
      (size ∧ ¬preempt) ∨ (quota ∧ ¬preempt)) ∧
    ¬liabilityExemption false false := by
  cases size <;> cases quota <;> cases preempt <;> decide

abbrev riskChanges (material : Bool) (days : Nat) := material → 10 ≤ days

--@ 39566 39571 | 本州自留集团运营方案实质修改须提前十工作日送批，采购团登记信息任何变化均须提前十营业日通知 | 以相同工作日历作比较，适格登记与材料类型给定，初次设立另论
theorem changeTiming (material : Bool) (days : Nat) :
    (riskChanges material days ∧ ¬riskChanges true days ↔
      ¬material ∧ days < 10) := by
  cases material <;> simp [riskChanges]

abbrev guarantyGate (rrg mandatory domestic : Bool) :=
  ¬rrg ∧ mandatory ∧ domestic

--@ 39568 39572 39567 | 风险自留集团保单即使本州风险也不享本州保证基金，采购团须告知本州居民或风险在州内者，外州自留集团另有显著保单通知 | 仅购买人风险，普通持照且有参加义务的本州风险仍须审其他条件，外州集团文件正面及声明页十点字
theorem guaranteeWarning (resident here : Bool) :
    ¬guarantyGate true true here ∧
    ((resident ∨ here) ∧ ¬resident ↔ ¬resident ∧ here) ∧
    ¬guarantyGate false false true := by
  cases resident <;> cases here <;> decide

abbrev surplusBroker (licensed surplusCompliance : Bool) :=
  licensed ∧ surplusCompliance

--@ 39563 39572 | 采购团经纪须相应执照，异地未获准保险人路径还须合所在州剩余险规则 | 选择在本州购买且本州属于团体所在州的情形，未断言其他州适格本州当然许可
theorem brokerGate (licensed surplus : Bool) :
    (licensed ∧ ¬surplusBroker licensed surplus ↔ licensed ∧ ¬surplus) := by
  cases licensed <;> cases surplus <;> decide

abbrev nongroupDuty (count : Nat) := 5000 < count
abbrev participationCondition (localCount : Nat) := 5000 ≤ localCount

--@ 39575 | 非团体市场参与义务的豁免含5000，HMO参与认定的产品条件却从5000起；不同口径同时命中恰为总人数与本州人数同为5000 | §2(b)，仅单一执照、适格小企业投保雇员和眷属，前年度末，本州为子集；参与认定非强制参与，后续并市法规另判
theorem exactlyFiveThousand (total residents : Nat) (sub : residents ≤ total) :
    (¬nongroupDuty total ∧ participationCondition residents ↔
      total=5000 ∧ residents=5000) := by
  unfold nongroupDuty participationCondition
  omega

abbrev barredTrade (trade waiting exclusion : Bool) := trade ∧ (waiting ∨ exclusion)
abbrev shortWaiting (months : Nat) := months ≤ 6

--@ 39576 39543 | 2007并市切换前，特殊Trade Act资格下不得设等待或既病排除，不能沿用普通六个月限度 | 固定适格历史合同，普通切片非HIPAA特殊资格且无其他抵扣，2007年7月起个人计划另入176J，不作现行允许排除判断
theorem protectedTrade (months : Nat) :
    (shortWaiting months ∧ barredTrade true (decide (0 < months)) false ↔
      1 ≤ months ∧ months ≤ 6) ∧ barredTrade true false true ∧
    individualStart 20070701 ∧ ¬individualStart 20070630 := by
  simp [shortWaiting,barredTrade,individualStart]
  omega

abbrev rateM (first : Bool) (elapsed md : Nat) :=
  if first then elapsed ≤ 75 else md ≤ 501

--@ 39578 39579 | 非团体首次费率自标准计划获准75日、以后每年5月1日前含当天；平衡计划修正书面否决30日规则不能套用费率 | 限各自历史程序，假设后者已过30日且主管无其他及时书面否决，初始计划另行听证
theorem independentM (days : Nat) :
    (rateM true days 0 ∧ 30 < days ↔ 30 < days ∧ days ≤ 75) ∧
    rateM false 90 501 ∧ ¬rateM false 1 502 := by
  simp [rateM] <;> omega

abbrev outPlan (outside resident eligible : Bool) := outside ∧ resident ∧ eligible

--@ 39581 39583 | 州外交付的适格优选计划仍须对本州合格被保人应用第二条，不能仅因州外签发排除 | 限合格持照优选计划且州外签发交付、确覆盖州居民，仅证明转引入口，不展开§2
theorem outsideDelivery (resident eligible : Bool) :
    (outPlan true resident eligible ↔ resident ∧ eligible) ∧
    ¬outPlan true true false := by simp [outPlan]

abbrev rulemaking (compulsory authorized done : Bool) := compulsory ∧ authorized → done

--@ 39565 39580 39584 | 176N执行规章用须，176L及176M一般授权用可，各自条件满足时仅强制条能从未制定推出未履行 | 比较立法用语，176L已通知听证，176N依30A，未认定实际机关怠于履行或排除其他规则制定义务
theorem rulemakingModes (done : Bool) :
    (rulemaking false true done ∧ ¬rulemaking true true done ↔ ¬done) := by
  cases done <;> decide


abbrev bureauComplaint (subject employer allegation : Bool) := subject ∧ ¬employer ∧ allegation
abbrev accreditationHearing (pattern : Bool) (since : Nat) := pattern → since ≤ 21

--@ 39585 39598 39609 | 管理照护认可投诉须查，只有主管认为呈现特定不合规模式才转通知后21日听证；单纯代员工购买者排出承保人定义 | 针对承保者本身、最低认可范围内如疼痛管理，无其他受托身份，pattern是机关判断，处分另审
theorem complaintStages (p : Bool) :
    bureauComplaint true false true ∧ ¬bureauComplaint true true true ∧
    accreditationHearing p 21 ∧ (¬accreditationHearing p 22 ↔ p) := by
  cases p <;> decide

abbrev riskTerms (specific stopLoss panel definedRisk : Bool) :=
  ¬specific ∧ stopLoss ∧ panel ∧ definedRisk
abbrev indemnity (mustCover carrierDecision : Bool) := mustCover ∧ carrierDecision

--@ 39586 39612 | 新约转移其他提供者成本风险须止损、最低人群及风险明细齐备，仍不能用特定款诱导减必要服务或强令赔偿承保人决策责任 | 一般人头支付不等于特定诱导，限服务合同，indemnity仅针对向承保人索赔的管理等决定
theorem unrelatedLiability (inducement shift : Bool) :
    (riskTerms inducement true true true ∧ ¬indemnity shift true ↔
      ¬inducement ∧ ¬shift) ∧ ¬riskTerms false true false true := by
  cases inducement <;> cases shift <;> decide

abbrev compelledExclusion (religious inconsistent omitted : Bool) :=
  religious ∧ inconsistent ∧ omitted

--@ 39587 | 宗教非医疗照护与资料要求不相容时不得把本章读成因缺资料必须排除；不推出必须纳入 | 只算不强制排除这项保留，非针对通常医疗提供者
theorem religiousData (incompatible : Bool) :
    (compelledExclusion true incompatible true ↔ incompatible) ∧
    ¬compelledExclusion true true false ∧ ¬compelledExclusion false true true := by
  simp [compelledExclusion]

abbrev annualAdministration (groups delay fine : Nat) :=
  1 ≤ groups ∧ 0 < delay ∧ fine ≤ 100*delay

--@ 39600 39620 | 管理自保团体的承保方4月1日后迟报逐日最高100，已作年度利用审核保密合规声明不能抵销 | §21特定carrier范围，有至少一自保组且兼受§9，迟延为截止后日数，金额为上界非必科最高
theorem selfInsurance (groups late : Nat) (attested : Bool) :
    (annualAdministration groups late 301 ∧ attested ↔
      1 ≤ groups ∧ 4 ≤ late ∧ attested) := by
  cases attested <;> simp [annualAdministration] <;> omega

abbrev eligibilitySystem (selected automated exchange : Bool) :=
  exchange ∧ (selected → automated)
abbrev claimsCode (customized : Bool) (implemented national : Nat) :=
  ¬customized ∧ implemented=national

--@ 39605 39613 | 选定服务要用自动化替代电话审批、普遍建电子交换；理赔编码另禁本地定制且与全国实施同日 | 前者系主管须要求事项，后者承保人和分包商义务，编码一致并不决定实体给付
theorem codeDate (date national : Nat) :
    eligibilitySystem false false true ∧ ¬eligibilitySystem true false true ∧
    (claimsCode false date national ↔ date=national) ∧ ¬claimsCode true date date := by
  simp [eligibilitySystem,claimsCode]

abbrev suppressSummary (due : Nat) (canConsent oral written : Bool) :=
  due=0 ∧ canConsent ∧ (oral ∨ written)

--@ 39606 | 支付摘要的特定服务零个人责任且有同意权限时，强制只准书面会漏口头明确请求 | 2018 c63 §2适用后，承保人可要求口头后书面确认；法律或法院另有说明要求除外，敏感项隐藏另判
theorem oralRequest (due : Nat) (competent spoken signed : Bool) :
    (suppressSummary due competent spoken signed ∧ ¬suppressSummary due competent false signed ↔
      due=0 ∧ competent ∧ spoken ∧ ¬signed) := by
  unfold suppressSummary
  grind

abbrev directoryDates (investigate correction : Nat) := investigate ≤ 30 ∧ correction ≤ 30

--@ 39607 39718 | 名录纠错调查从通知、修改从发现各30日，合计60不代替双限；公开参与者名册还须纳入所有参与医师助理 | 假设调查完成即作发现，目录为公开名单，allPA表示各榜均完整，更新时限不授权先漏列
theorem directoryDuty (a b : Nat) (allPA : Bool) (h : a+b=60) :
    (directoryDates a b ∧ allPA ↔ a=30 ∧ b=30 ∧ allPA) ∧
    ¬directoryDates 31 29 := by
  cases allPA <;> simp [directoryDates] <;> omega

abbrev selectionReport (reported reviewed posted : Bool) := reported ∧ reviewed ∧ posted

--@ 39610 39191 39273 39484 | 各计划指定药共付即使符合30日25美元上限也不能替代年度报告、主管审查、网上公开 | 同一合格指定品牌药，无免赔和共保，三步骤跨主体；药不达选药标准时主管可要求改选，非自动撤销
theorem selectedDrugReview (amount : Nat) (file check listed : Bool) :
    (rxCost true false 0 0 amount ∧ ¬selectionReport file check listed ↔
      amount ≤ 25 ∧ (¬file ∨ ¬check ∨ ¬listed)) := by
  cases file <;> cases check <;> cases listed <;> simp [rxCost, selectionReport]

abbrev deliveryO (a b : Nat) (requested supplied : Bool) :=
  1 ≤ a ∧ 1 ≤ b ∧ (requested → supplied)

--@ 39617 39618 | 州内每户至少一名成年被保人收保障凭证、至少一名收目录信息；潜在参保人依请求另给后者 | 两类收件人可同可异，按不同户逐户验，其他内容合格
theorem householdDelivery (a b : Nat) (h : a+b=2) :
    (deliveryO a b false false ↔ a=1 ∧ b=1) ∧ ¬deliveryO 1 1 true false := by
  simp [deliveryO] <;> omega

abbrev planOptOut (mandatory : Bool) (lead : Nat) :=
  mandatory ∧ lead < 60
abbrev forcedTier (sameTier allMembers : Bool) := sameTier ∨ allMembers

--@ 39621 | 强制参与新计划须保留报批前至少60日退出权；合组同档及全进全退的禁令不能以退出权补救 | 仅(a)列举条款，lead为退出机会相对送交主管日，非计划生效日，其他款连接另核
theorem networkTying (same all : Bool) :
    (planOptOut true 60 ∨ forcedTier same all ↔ same ∨ all) ∧
    planOptOut true 59 ∧ ¬planOptOut false 1 := by simp [planOptOut,forcedTier]

abbrev throughConnector (eligible authorized underwritten exclusion : Bool) :=
  eligible ∧ authorized ∧ underwritten ∧ ¬exclusion
abbrev sealQ (standard value quality offered : Bool) := standard ∧ value ∧ quality ∧ offered

--@ 39701 39702 39689 | 交易所限定适格人和经批准承保的产品，不能以收入来源等拒保；通过准入也不等于取得价值质量认可标志 | 固定披露及其他条件，exclusion指明列禁因，§5(d)标准另给，董事会已认定相应事实
theorem planSeal (excluded quality : Bool) :
    (throughConnector true true true excluded ∧ ¬sealQ true true quality true ↔
      ¬excluded ∧ ¬quality) ∧ ¬throughConnector false true true false := by
  cases excluded <;> cases quality <;> decide

abbrev producerPay (eligible enrolled licensed : Bool) := eligible ∧ enrolled ∧ licensed
abbrev authorityBudget (fund committed amount : Nat) := committed+amount ≤ fund

--@ 39690 39692 | 持证经纪促成适格参保时佣金由获选计划依董事会定额支付，不能混作交易所可用款额 | 仅§11启动事实及§13(a)交易所资金权限对比，未主张真实记账错误，固定假设误由交易所新增负担
theorem payerDifference (fund billed fee : Nat) (h : billed ≤ fund) :
    producerPay true true true ∧
    (¬authorityBudget fund billed fee ↔ fund-billed < fee) ∧
    ¬producerPay true true false := by
  simp [producerPay,authorityBudget]
  omega

abbrev annualStudy (year : Nat) := 2 ≤ year
abbrev accountAudit (since : Nat) (extra : Bool) := 3 ≤ since ∨ extra

--@ 39693 39694 39695 | 按最迟第二年启动年度研究，特别委员会至少年度报告与财年报告也可同年须交，而三年审计未必同年到期 | 所有主体仍在任，固定共同年界和无提前审计，审计可按需加做，三类报告各自不能抵销
theorem connectorReports (year : Nat) :
    (annualStudy year ∧ ¬accountAudit year false ↔ year=2) ∧
    accountAudit 1 true ∧ (4+1+1=(6:Nat)) := by
  simp [annualStudy,accountAudit]
  omega

abbrev connectorAction (present yes : Nat) := 6 ≤ present ∧ 6 ≤ yes ∧ yes ≤ present

--@ 39699 39700 39696 | 交易所董事会就可信保障最低标准制定规则，六人到会刚达法定数时须全票，空缺不降六赞成线 | 运用章内制定规则权限，仅人数与表决，不替代其他行政程序
theorem connectorVote (attending yes : Nat) (h : yes ≤ attending) :
    (connectorAction attending yes ↔ 6 ≤ yes) ∧
    (connectorAction 6 yes ↔ yes=6) ∧ ¬connectorAction 7 5 := by
  unfold connectorAction
  omega

abbrev inquiryBan (date : Nat) (outside federal protectedActivity compelled : Bool) :=
  20251105 ≤ date ∧ (outside ∨ federal) ∧ protectedActivity ∧ ¬compelled
abbrev abuseData (investigate penalize : Bool) := investigate ∨ penalize

--@ 39698 | 州外或联邦调查受保护照护即使索取去标识资料也触及禁令；联邦法要求只排除(a)禁令，不等于接收者可调查或追究病人 | 2025 c16 §19，日期按行为日，活动属12 §11I½，接收用途另按(d)，不推断其他联邦法冲突
theorem deidentifiedInquiry (date : Nat) (outside federal required : Bool) :
    (inquiryBan date outside federal true required ∧ ¬inquiryBan date false federal true required ↔
      20251105 ≤ date ∧ outside ∧ ¬federal ∧ ¬required) ∧
    ¬inquiryBan 20251105 false true true true ∧ abuseData true false := by
  cases outside <;> cases federal <;> cases required <;> simp [inquiryBan,abuseData]

abbrev agencyInput (agreement necessary : Bool) := agreement ∧ necessary

--@ 39706 39698 | 跨机关为交易所资格判定提供必要个人资料的入口可以成立，同时仍禁止交易所应州外调查转出 | 已有法定协议和必要性，2025年11月5日起假定同一资料涉及受保护服务，无联邦强制，不把接收权作再披露权
theorem dataDirection (agreement relevant : Bool) :
    (agencyInput agreement relevant ∧ inquiryBan 20251105 true false true false ↔
      agreement ∧ relevant) ∧ ¬agencyInput true false := by
  simp [agencyInput,inquiryBan]

abbrev participatingQ (competes change window payroll : Bool) :=
  ¬competes ∧ (change → window) ∧ payroll
abbrev pilot (connector wellness criteria participation : Bool) :=
  connector ∧ wellness ∧ criteria ∧ participation

--@ 39703 39705 | 小团体在指定窗口可改缴费，仍不能提供实质相同竞品；健康试点还要求项目及最低参与，年补贴最多15% | 已签合格协议且同意核查资料，参与期内，董事会认定成本按美元，例示2000成本，名额上限另审
theorem wellnessPilot (window joins : Bool) :
    (participatingQ false true window true ∧ pilot true true true joins ↔ window ∧ joins) ∧
    ¬participatingQ true true true true ∧ ((15:Nat)*2000=100*300) := by
  simp [participatingQ,pilot]

abbrev equivalentCaps (professional ref₁ ref₂ : Nat) :=
  ref₁ ≤ professional ∧ ref₂ ≤ professional

--@ 39708 39714 | 护理执业者及医师助理同服务限额不得低于任一其他参与者，若二者相互为对照则共同限额必须相等 | 两人均合格参与且另有第三对照，相同年度或终身、同单位，分别应用定义，未将定义单作诉权
theorem mutualComparator (nurse assistant other : Nat) :
    (equivalentCaps nurse assistant other ∧ equivalentCaps assistant nurse other ↔
      nurse=assistant ∧ other ≤ nurse) := by
  unfold equivalentCaps
  omega

abbrev complaintRoute (gic filedGic investigatedGic : Bool) :=
  gic= filedGic ∧ gic=investigatedGic

--@ 39713 39719 | 两职业不合规投诉均按承保者监管权选择保险主管或团体保险委员会，受理和调查不能分投 | 给定唯一监管方，false为保险主管，不处理并管或转送
theorem regulatorRoute (gic filed investigated : Bool) :
    (complaintRoute gic filed investigated ↔ filed=gic ∧ investigated=filed) := by
  cases gic <;> cases filed <;> cases investigated <;> decide

abbrev riskFiling (costRisk integrated certified : Bool) :=
  costRisk ∧ ¬(integrated ∧ certified)

--@ 39720 39722 | 替代支付只承担部分超预算风险亦属下行，法定整合或长者机构已过偿付认证视为满足，不能只凭机构名称免申 | 注册机构已签或续签，风险证书常规路径，另行低风险豁免未获，不把可申请豁免当成功
theorem riskCertificate (qualifying certified : Bool) :
    (riskFiling true qualifying certified ↔ ¬qualifying ∨ ¬certified) ∧
    ¬riskFiling false false false ∧ riskFiling true true false := by
  cases qualifying <;> cases certified <;> decide

abbrev examStages (report reply review : Nat) := report ≤ 60 ∧ reply ≤ 30 ∧ review ≤ 30

--@ 39723 39761 | 风险承担组织与药品福利管理人检查，报告60日、书面反驳机会至多30日、期满审查30日；若总用120日只能三段都用满 | 自检查结束，假定报告同日收转，机会合理且无其他时间，未含送达延迟
theorem examinationTotal (report reply review : Nat) (h : report+reply+review=120) :
    (examStages report reply review ↔ report=60 ∧ reply=30 ∧ review=30) ∧
    ¬examStages 61 29 30 := by
  unfold examStages
  omega

abbrev suspension (uncured incomplete opportunity : Bool) :=
  (uncured ∨ incomplete) ∧ opportunity

--@ 39724 | 风险证书暂停即使威胁未除也须先给听证机会 | 限未补救或申请不全两理由，暂停仍裁量，书面通知另判
theorem riskHearings (uncured incomplete : Bool) :
    (suspension uncured incomplete true ∧ ¬suspension uncured incomplete false ↔
      uncured ∨ incomplete) ∧ ¬suspension true true false := by
  simp [suspension]

abbrev bothOffices (center commission : Bool) := center ∧ commission

--@ 39726 39728 | 风险组织向部门所供信息须两机构可得，制定替代支付标准须同时咨询两机构，二者不能互代 | 仅中心及委员会两条件，另须考虑既有规则，证书不免111与112许可
theorem consultation (center commission : Bool) :
    (bothOffices true true ∧ ¬bothOffices center commission ↔ ¬center ∨ ¬commission) ∧
    ¬bothOffices false true := by cases center <;> cases commission <;> decide

abbrev longCare (term : Nat) := 12 ≤ term
abbrev existingCare (before after : Nat) :=
  before ≤ 6 ∧ after ≤ 6

--@ 39729 39731 | 长护险产品至少覆盖连续12月与既病前后各六月不同，前后合计十二不保证均入界 | 适格个人非团体产品，固定前有医嘱或治疗、后有相关损失或收治，按月内区间，不判边界日与拒赔充分性
theorem careIntervals (prior post : Nat) (h : prior+post=12) :
    longCare (prior+post) ∧ (existingCare prior post ↔ prior=6 ∧ post=6) ∧
    ¬existingCare 7 5 := by
  unfold longCare existingCare
  omega

abbrev challenge (months : Nat) (material related knowingIntent : Bool) : Prop :=
  if months < 6 then material else
    if months < 24 then material ∧ related else knowingIntent

--@ 39732 | 长护险如实告知争辩三阶段，满六月后未满两年另须关联，已过两年则须故意明知健康事实失实 | 适格保单，六个月以下对照，末段为可争辩门槛非必然撤销，既付福利不可追回，死亡余款例外另审
theorem contestability (m : Nat) (relevant : Bool) :
    (challenge m true false false ↔ m < 6) ∧
    (challenge m true relevant false ∧ 6 ≤ m ↔ 6 ≤ m ∧ m < 24 ∧ relevant) ∧
    challenge 25 false false true := by
  cases relevant <;> simp [challenge] <;> omega

abbrev careTraining (first continuing : Nat) := 8 ≤ first ∧ 4 ≤ continuing

--@ 39734 39735 | 长护险销售首次八小时与每24月四小时专项继续培训，合计12小时只有8加4合格，教育标准属应制定事项 | 已持保险生产者执照，固定首个完整继续教育周期，不把同一学时双算初训和续训，未核课程内容
theorem trainingTotal (first ongoing : Nat) (h : first+ongoing=12) :
    (careTraining first ongoing ↔ first=8 ∧ ongoing=4) := by
  unfold careTraining
  omega

def longCareFine (commissions : Nat) := max 10000 (3*commissions)

--@ 39736 39737 | 单张长护单处罚上限为一万或佣金三倍较高者，自3334美元整起由三倍主导；不得将176K补充险规则搬入 | 单张涉案，整数美元，除175及176D另罚，本项为最高而非应罚实数
theorem salesFine (paid : Nat) :
    (10000 < longCareFine paid ↔ 3334 ≤ paid) ∧
    longCareFine 3333=10000 ∧ longCareFine 3334=10002 := by
  unfold longCareFine
  omega

abbrev pbm (direct subsidiary sponsor overrideSponsor : Bool) :=
  (direct ∨ subsidiary) ∧ (¬sponsor ∨ overrideSponsor)

--@ 39759 39760 | 仅通过子公司经营也可落药品福利牌照门槛，计划主办人通常排除但主管另定例外；三年牌不可转让 | 为计划主办人提供法定管理服务，直接和子公司均按定义，未视子公司牌照可移转给母公司
theorem pharmacySubsidiary (sponsor overrideSponsor : Bool) :
    (pbm false true sponsor overrideSponsor ↔ ¬sponsor ∨ overrideSponsor) ∧
    ¬pbm false false true true := by simp [pbm]

--@ 39760 | 药品福利牌照首次加两次续期共九年申请续费75000，重大变化30日内另需主管人员认证报告 | 各期连续获准，未发生中断，未含其他费用；变更日单独起算
theorem pharmacyRenewal (renewals days : Nat) :
    (3*(renewals+1)=9 ↔ 25000*(renewals+1)=75000) ∧
    (days ≤ 30 ∧ ¬days+1 ≤ 30 ↔ days=30) := by omega



abbrev missingNetwork (needed covered : Bool) (restored day : Nat) :=
  needed ∧ covered ∧ day < restored
--@ 39539 | 持续缺项至首次恢复前网外给付持续，给付日数随首次恢复推迟逐日延长 | 假定从第零日起连续缺项，恢复后未再次中断，限必要且承保
theorem missingDuration (r d : Nat) :
    (missingNetwork true true (r+1) d ∧ ¬missingNetwork true true r d ↔ d = r) ∧
    ¬missingNetwork false true (r+1) r := by simp [missingNetwork]; omega

abbrev residualPermit (certificate need license registered : Bool) :=
  certificate ∧ need ∧ license ∧ registered
--@ 39727 | 风险证书齐备而缺独立登记、许可或需求认定任一项时仍未过综合条件 | 三项均另依适用法要求，未判定何人须申请
theorem separatePermit (a b c : Bool) :
    (¬residualPermit true a b c ↔ ¬a ∨ ¬b ∨ ¬c) := by
  cases a <;> cases b <;> cases c <;> decide

abbrev classic (body ritual representative : Bool) := body ∧ ritual ∧ representative
abbrev restrictedBody (eligible body ritual representative : Bool) :=
  eligible ∧ ¬classic body ritual representative
--@ 39069 39623 | 即使满足旧法资格，完整的互助社定义排除有限社团，欠缺仪式等也不能替代旧法资格 | body含法人成员受益、无股本非营利和给付等其他要件，仪式含分会制，eligible限本州及1958年8月15日前旧§45或46
theorem twoChapters (e b r g : Bool) :
    ¬(restrictedBody e b r g ∧ classic b r g) ∧
    (restrictedBody e b false g ↔ e) ∧
    (restrictedBody true true true g ↔ ¬g) := by
  cases e <;> cases b <;> cases r <;> cases g <;> decide

abbrev directOrLodge (limited lodge direct reps : Bool) :=
  if limited then lodge ∨ direct else lodge ∧ reps
abbrev lodgeTest (jan feb : Nat) := 1 ≤ jan ∧ 1 ≤ feb
--@ 39082 39636 39664 | 章程把一月会议移至二月即使总数不变也失两章逐月条件，限定成员的有限社团仍可走无分会直接表决 | 其余十月与入会组织条件满足，无其他会议要求，§4限定成员按列举职业等认定，非限定还需代表制
theorem lodgeMonths (m : Nat) :
    (lodgeTest 1 m ↔ m ≥ 1) ∧ ¬lodgeTest 0 (m+1) ∧
    directOrLodge true false true false ∧ ¬directOrLodge false false true true := by
  simp [lodgeTest,directOrLodge]

abbrev votesFloor (e n amend : Nat) := 3*e ≥ 2*n ∧ e ≥ amend
--@ 39094 39648 | 两类代表大会在一人一票且总数非零时三分之二票已蕴含人数过半，但修章门槛仍可能更高 | 互助社限大会路径，均无代理，每四年选举会议等均满足，有限社团相关速记记录30日送存另查
theorem amendmentMajority (e n a : Nat) (h : n>0) :
    (votesFloor e n a → 2*e>n) ∧ ¬votesFloor 2 3 3 ∧ votesFloor 2 3 2 := by
  unfold votesFloor; omega

abbrev noExam (age amount : Nat) (declaration : Bool) :=
  (age < 40 ∧ amount ≤ 500) ∨ (age ≤ 45 ∧ amount ≤ 3000 ∧ declaration)
--@ 39650 | 有限社团普通死亡保障证书免检的声明增量精确划界 | 已属普通会员，年龄16至60，非仅意外，单一生命累计美元，排儿童，免检是可选择
theorem declarationBoundary (a p : Nat) :
    (noExam a p true ∧ ¬noExam a p false ↔
      a ≤ 45 ∧ p ≤ 3000 ∧ (a ≥ 40 ∨ p > 500)) := by simp [noExam]; omega

abbrev memberCheck (age months : Nat) (sufficient addition : Bool) :=
  age ≥ 15 ∧ sufficient ∧ (months > 6 → addition)
--@ 39127 | 互助社追加保障满六个月与超过六个月差异恰为缺额外体检或声明，盲人不得仅因失明被拒 | 初始可保性已认可，按最近生日，additional证明满足所要求路径，不自动核发
theorem additionalCheck (a : Nat) (added : Bool) :
    (memberCheck a 6 true added ∧ ¬memberCheck a 7 true added ↔ a ≥ 15 ∧ ¬added) := by
  cases added <;> simp [memberCheck]

abbrev childCover (age minimum : Nat) := age < minimum ∧ age ≤ 18
abbrev childLodge (age : Nat) (lodged : Bool) := lodged ∧ age < 18
--@ 39078 39641 | 成人最低年龄若高于18，两种儿童死亡给付年龄门槛差恰在18岁 | 限申请时、成年人代申、章程授权且有限社团分会制；两类儿童均无管理发言权
theorem childEndpoints (a m : Nat) (h : m>18) :
    (childCover a m ∧ ¬childLodge a true ↔ a=18) := by
  simp [childCover,childLodge]; omega

abbrev noReceipt (cents : Nat) (prepaid unavailable sworn : Bool) :=
  cents < 1500 ∨ prepaid ∨ (unavailable ∧ sworn)
--@ 39073 39658 | 两章无签收凭单，恰15美元时预缴退还或确实无法取得且具详尽宣誓书方过 | 非退款且能取得凭单时仅宣誓不够，含对价、服务、政府事项法定明细
theorem voucherEdge (r u a : Bool) :
    (noReceipt 1499 r u a ∧ ¬noReceipt 1500 r u a ↔ ¬r ∧ (¬u ∨ ¬a)) := by
  cases r <;> cases u <;> cases a <;> decide

abbrev setAside (event proofs : Bool) (pv : Nat) :=
  (if event then pv else 0, if event && proofs then pv else 0)
--@ 39079 39630 | 分期给付事故即定现值负债，提交适当证明才触发即时信托拨备，预收设想不可冲减 | 已具足额准备或纯事故且资产足额，现值依规定利率死亡率给定
theorem reserveLag (p next : Nat) (h : next>0) (h' : p>0) :
    setAside true false p = (p,0) ∧ setAside true true p = (p,p) ∧
    (setAside true true p).2 > p-next := by simp [setAside]; omega

abbrev directedFuneral (imposed respects : Bool) := ¬imposed ∧ respects
--@ 39086 39640 | 即使按指示付给同一殡葬商，章程预指定限制仍不合要求；有限社团相反特别法也无碍 | 本州签发死亡权益，有合法明确指示，未剥夺家庭其他选择
theorem freeChoice (i r : Bool) :
    (¬directedFuneral i r ↔ i ∨ ¬r) ∧ ¬directedFuneral true true := by
  cases i <;> cases r <;> decide

abbrev shieldedDebt (limited charge after : Bool) :=
  (after ∨ ¬after) ∧ ¬(limited ∧ charge)
--@ 39085 39649 | 一般债务支付前后均有保护，有限社团依§16记于证书的债务例外 | 仅两章扣押豁免，失豁免不表示当然可执行
theorem processException (c : Bool) :
    (shieldedDebt false c true ∧ ¬shieldedDebt true c false ↔ c) ∧
    (shieldedDebt true c true ↔ shieldedDebt true c false) := by cases c <;> decide


abbrev solicFine (cap f : Nat) := 50 ≤ f ∧ f ≤ cap
--@ 39119 39122 | 同一无许可且未获授权社团直接招募案，§52与§55文本罚款区间相交50至200，单依后者多出201至500 | 只求两个授权域的数值比较，不决定竞合、择条、能否并罚或刑事裁判，排除仅自称代表
theorem overlapOfFines (f : Nat) :
    ((solicFine 200 f ∧ solicFine 500 f) ↔ 50 ≤ f ∧ f ≤ 200) ∧
    ((solicFine 500 f ∧ ¬solicFine 200 f) ↔ 201 ≤ f ∧ f ≤ 500) := by
  unfold solicFine; omega

abbrev holdingOut (f cap : Nat) := 20 ≤ f ∧ f ≤ cap
abbrev limitedResidual (specific : Bool) (f : Nat) := ¬specific ∧ f ≤ 200
--@ 39122 39680 39683 | 仅向公众自称无权营业社团代表时，有限社团专罚比互助社专罚多101至500，不受200兜底限额取代 | 已满足公开表示身份要件，未有实际招募，个别处罚另定
theorem specificBeforeResidual (f : Nat) :
    ((holdingOut f 500 ∧ ¬holdingOut f 100) ↔ 100 < f ∧ f ≤ 500) ∧
    ¬limitedResidual true f ∧ holdingOut 201 500 := by simp [limitedResidual,holdingOut]; omega

abbrev altered (fraud secretaryMade secretaryHolds : Bool) :=
  fraud ∧ (secretaryMade ∨ secretaryHolds)
--@ 39071 39652 | 欺诈篡改秘书制作或保管记录，误用合取会遗漏仅制作或仅保管的两类 | 仅比较相同行为文字，176P §32A明称fraternal，未判定其能否用于有限社团
theorem secretaryXor (m h : Bool) :
    (altered true m h ∧ ¬(m ∧ h) ↔ m ≠ h) ∧ ¬altered false m h := by
  cases m <;> cases h <;> decide

abbrev falseMembership (limited knowledge wilful : Bool) := wilful ∨ (limited ∧ knowledge)
--@ 39119 39679 | 入会虚假陈述条文有意或明知和仅有意的词面差异只在明知且未证有意时出现 | 固定行为主体，认识与故意作为可分证据标志，不主张刑法概念实际相斥，非宣誓死亡证明
theorem mentalEvidence (k w : Bool) :
    (falseMembership true k w ∧ ¬falseMembership false k w ↔ k ∧ ¬w) := by
  cases k <;> cases w <;> decide

abbrev distortedPitch (incomplete inducement unlisted : Bool) :=
  (incomplete ∧ inducement) ∨ unlisted
--@ 39113 39114 | 比较遗漏保单利益且旨在诱退与另给未列利益的禁止独立，修正比较不必然排除诱因禁令 | 本州授权风险，比较本身无其他虚假，另给有价诱因符合§48，未判处罚
theorem twoMarketingBars (i s : Bool) :
    (distortedPitch true i s ∧ ¬distortedPitch false i s ↔ i ∧ ¬s) ∧
    distortedPitch false false true := by cases i <;> cases s <;> decide

abbrev countedReferendum (allVoters yes months : Nat) := months ≤ 6 ∧ allVoters < 2*yes
abbrev absenteeTerm (necessary secret proxy : Bool) (days : Nat) :=
  necessary ∧ secret ∧ ¬proxy ∧ 30 ≤ days
--@ 39070 | 互助社公决修章须全体有权者过半且在六个月内，投票过半可能仍不够 | 限获章程授权公决，票数按已表达同意的表决会员，未含主管批准
theorem votersNotVotes (v y turnout : Nat) (h : turnout<2*y) (q : 2*y≤v) :
    countedReferendum turnout y 6 ∧ ¬countedReferendum v y 6 ∧
    ¬countedReferendum turnout y 7 := by unfold countedReferendum; omega

--@ 39651 | 有限社团缺席投票提前通知29日改30日只有必要性、保密和非代理均满足才越过门槛 | 每名成员已附修正案副本，主管满意必要性和中央点票前保密，仍须实际批准
theorem guardedBallots (n s p : Bool) :
    (¬absenteeTerm n s p 29 ∧ absenteeTerm n s p 30 ↔ n ∧ s ∧ ¬p) := by
  cases n <;> cases s <;> cases p <;> decide

abbrev sentWithin (start day : Nat) := start ≤ day ∧ day ≤ start + 90
--@ 39070 39655 | 同日通过备案，本州互助社满60日默示批准后90日会员通知与有限社团通过后90日向主管报备，晚段相差60日 | 假定默示时点记作第60日且无先行批准或否决，限不早于批准的送达日，有限社团用英文认证副本
theorem sameVoteTwoClocks (d : Nat) (h : 60 ≤ d) :
    (sentWithin 60 d ∧ ¬sentWithin 0 d ↔ 90<d ∧ d≤150) := by
  unfold sentWithin; omega

abbrev funeralLimit (limited historic : Bool) (dollars : Nat) :=
  if limited then historic ∧ dollars ≤ 100 else dollars ≤ 300
--@ 39077 39634 | 有限社团1912年元旦已有墓碑给付的延续与普通互助社墓碑额度比较，差集101至300 | 按每名故会员，互助社获州内授权，未处理其他特别条款
theorem monumentMargin (d : Nat) :
    (funeralLimit false true d ∧ ¬funeralLimit true true d ↔ d>100 ∧ d≤300) ∧
    ¬funeralLimit true false d := by simp [funeralLimit]; omega

abbrev reliefBudget (akin charged guaranteed reported : Bool) :=
  reported ∧ (akin → ¬charged ∧ ¬guaranteed)
--@ 39074 39075 | 公益机构适当收费可行不推出类保险非保险给付可另收费，分别记账申报亦不消除该限制 | 限非盈利合格机构合理收费与专项基金给付，均已独立记账，未发承诺文件亦无类保险广告
theorem separateCharging (fee : Bool) :
    (reliefBudget false fee false true ∧ ¬reliefBudget true fee false true ↔ fee) ∧
    ¬reliefBudget true false true true ∧ ¬reliefBudget false false false false := by
  cases fee <;> decide

abbrev indemnityException (good proper criminal suspicion : Bool) :=
  good ∧ proper ∧ (criminal → ¬suspicion)
--@ 39076 | 已裁违责或和解时，刑事案件较民事案件多出的排除条件为有合理违法认知根据 | 限合理费用、善意且目的合理和适格机关认定路径，不把定罪认作自动否定善意
theorem criminalIndemnity (g p s : Bool) :
    (indemnityException g p false s ∧ ¬indemnityException g p true s ↔ g ∧ p ∧ s) := by
  cases g <;> cases p <;> cases s <;> decide

abbrev paidUpRequired (term expiry : Nat) := ¬(term ≤ 15 ∧ expiry < 66)
--@ 39083 | 等额定期险到期年龄65至66使不失权给付义务新触发当且仅当期限不超过15年 | 非递减险、纯生存或年金，未算具体给付额
theorem nonforfeitureEdge (k : Nat) :
    (¬paidUpRequired k 65 ∧ paidUpRequired k 66 ↔ k≤15) := by simp [paidUpRequired]

abbrev individualRoute (specific contract : Bool) := specific ∧ contract
abbrev limitedEquity (eligible fair : Bool) (derived grant : Nat) :=
  eligible ∧ fair ∧ grant ≤ derived
--@ 39072 39104 39627 39631 | 独立基金本身不足以请求个人分配，普通互助社取法定例外与合约交集，有限社团§16提取还受个人缴款所生准备额约束 | 前者保守同时适用§12和39，后者只走§13列举§16，资格含精算路径，非推导法定主观请求权
theorem individualReserve (d f : Nat) (fair : Bool) :
    ¬individualRoute false true ∧ ¬individualRoute true false ∧
    (¬limitedEquity true fair d f ↔ ¬fair ∨ d < f) := by
  cases fair <;> simp [individualRoute,limitedEquity]

abbrev waive (surplus reserve other : Nat) := 20*surplus ≥ reserve + 20*other
abbrev refundSurplus (surplus reserve other : Nat) := 20*surplus > reserve + 20*other
--@ 39089 39632 | 两章免缴和盈余返还的金额门槛只在刚足准备额5%加其他死亡债务时分离 | 净额已扣含表定准备的负债，以最低额满足免缴作解释，持续达标、精算认证及董事权职员表决另定
theorem surplusEquality (s r o : Nat) :
    (waive s r o ∧ ¬refundSurplus s r o ↔ 20*s = r+20*o) := by
  unfold waive refundSurplus; omega

abbrev annualMove (amount savings net expense : Nat) :=
  4*amount ≤ 3*savings ∧ 10*amount ≤ net ∧ amount ≤ expense
--@ 39629 | 有限社团死亡基金转费年度额须同时满足上年死亡节余75%、净征款10%和列举已发生费用 | 已超105%且转后仍满足精算底线，合规章程及储备，非直接挪用
theorem annualCap (x a b c : Nat) :
    (annualMove x a b c ↔ x ≤ min (min (3*a/4) (b/10)) c) := by
  unfold annualMove; omega

abbrev illnessPlan (special : Bool) (fund minimum months : Nat) :=
  ¬special ∧ minimum ≤ fund ∧ months ≤ 12
--@ 39628 | 非§46医疗专项基金达到三次月缴或一次季缴等值仍不能支付超一年期间 | 假定核准、独立基金及负债准备，12个月为一周年，不决定短缺后的追补实际时间
theorem illnessYear (f threshold : Nat) :
    (illnessPlan false f threshold 12 ↔ threshold ≤ f) ∧ ¬illnessPlan false f threshold 13 ∧
    ¬illnessPlan true f threshold 1 := by simp [illnessPlan]

abbrev deathStream (bp face recipient estate : Nat) := bp ≤ 400 ∧ face ≤ recipient + estate
--@ 39635 | 死亡给付改年金，在利率4%时遗产所得至少应补足受益人所得低于证书金额之差 | 限分会制，缴费死亡表及4%与年金死亡表均满足，按累计支付核额
theorem deathBalance (f r e : Nat) :
    (deathStream 400 f r e ↔ f-r ≤ e) ∧ ¬deathStream 401 f r e := by
  unfold deathStream; omega


abbrev beneficiaryRule (limited writtenWaiver permitted : Bool) :=
  permitted ∧ (limited ∨ ¬writtenWaiver)
abbrev toOwner (ownedElsewhere : Bool) (face funeral : Nat) :=
  if ownedElsewhere then face-funeral else 0
--@ 39084 39638 | 成员自己持有时两章按章程通常可改受益人，互助社书面特别请求不可撤销构成例外 | 有限社团只核明文正常更换路径，未判其接受特别约定的效力
theorem revocationDifference (waiver allowed : Bool) :
    (beneficiaryRule true waiver allowed ∧ ¬beneficiaryRule false waiver allowed ↔
      allowed ∧ waiver) := by cases waiver <;> cases allowed <;> decide

--@ 39084 | 互助社无合法受益人时扣合法丧葬给付，所有人与被保险人不同则由所有人取得余额 | 按已实际支付的合理丧葬额，其他情形余额给遗产代表
theorem burialOffset (p f : Nat) (h : f ≤ p) :
    toOwner true p f + f = p ∧ toOwner false p f = 0 := by simp [toOwner]; omega

abbrev amendmentText (limited valid : Bool) (old new : Nat) :=
  valid ∧ (limited ∨ new ≥ old)
--@ 39087 39637 | 合法事后修章约束成员的两句文字，只有互助社该句另明保签发时给付，恰在给付缩水时触发 | 限普通定额证书，有限社团§20未列同一但书不代表可减损，未处理其他合同法
theorem amendmentFloor (o n : Nat) (v : Bool) :
    (amendmentText true v o n ∧ ¬amendmentText false v o n ↔ v ∧ n<o) := by
  cases v <;> simp [amendmentText]

abbrev stdFormGate (year : Nat) (filed conforms : Bool) :=
  filed ∧ (year ≥ 2001 → conforms)
--@ 39088 | 2001年初起新签证书标准条款门槛与在州交付前格式备案并存 | 属列举证书且同类寿险条款相容，已计整月宽限特例，限比较本条两条件
theorem formTransition (f c : Bool) :
    (stdFormGate 2000 f c ∧ ¬stdFormGate 2001 f c ↔ f ∧ ¬c) ∧
    ¬stdFormGate 2000 false true := by cases f <;> cases c <;> decide

abbrev waiverClause (limited providesBlock : Bool) := limited → providesBlock
--@ 39091 39654 | 章程禁止下级豁免在互助社是选项、在有限社团为必设 | 只论章程条款，未设不推出有实际豁免权，后者另有最高机构明确许可限制
theorem bylawConstraint (p : Bool) :
    (waiverClause false p ∧ ¬waiverClause true p ↔ ¬p) := by cases p <;> decide

abbrev creditGate (allRisk written full : Bool) (claimed ceded : Nat) :=
  (allRisk → written) ∧ full ∧ claimed ≤ ceded
--@ 39092 | 实质全部再保险有书面许可仍须破产不减给付，抵扣上限为分出部分 | 本州普通交易，合格非互助社承接人，金额指相应准备，排除核准并购
theorem reinsuranceLimit (p : Bool) (a b : Nat) :
    (¬creditGate true true p a b ↔ ¬p ∨ a>b) ∧ ¬creditGate true false true a b := by
  cases p <;> simp [creditGate]

abbrev rollover (renewed denied : Bool) := renewed ∨ ¬denied
abbrev newForeign (charter appointment financial : Bool) := charter ∧ appointment ∧ financial
--@ 39093 39095 39666 | 两章外来社团申请文件齐备不能替代许可，原证到期仍续力至新发或依法拒绝 | 原已获许可且无暂停，次年7月1日后，有限社团拒绝含通知听证，互助社明确拒绝
theorem pendingRenewal (issued refused : Bool) :
    newForeign true true true ∧ (¬rollover issued refused ↔ ¬issued ∧ refused) ∧
    rollover false false := by cases issued <;> cases refused <;> decide

abbrev foreignService (appointed : Bool) (served due : Nat) := appointed ∧ served+30 ≤ due
--@ 39101 39667 39095 39666 | 申请时对主管的送达授权和实际提前30日送达不可替代，差一天即不满足 | 按两章外来社团路径，令状有返期，互助社双份缴费和有限社团175章送达细节给定
theorem returnDay (s : Nat) (p : Bool) :
    (foreignService p s (s+30) ↔ p) ∧ ¬foreignService true s (s+29) := by
  simp [foreignService]

abbrev limitedForeignCash (fund claims quarter : Nat) := claims+quarter ≤ fund
--@ 39666 | 外来有限社团医疗等专款扣除已发生请求后仍须至少一季或三月缴款 | 季缴制，准入和持续阶段相同，独立专用且季度缴款正值
theorem continuingCash (c q : Nat) (hq : 0<q) :
    limitedForeignCash (c+q) c q ∧ ¬limitedForeignCash (c+q) (c+1) q ∧
    ¬limitedForeignCash c c q := by unfold limitedForeignCash; omega

abbrev excessReturn (written safe : Bool) (deposit reserves release : Nat) :=
  written ∧ safe ∧ release + reserves ≤ deposit
--@ 39097 39668 | 境外成立社团未停业取回超额存款，不损利益且有书面授权时仍须保留所有美国居民证书准备额 | 两章各已认定存款适用，非全额返还，美元正额，不推导主管必须授权
theorem depositBound (d r a : Nat) (h : r ≤ d) :
    (excessReturn true true d r a ↔ a ≤ d-r) ∧ ¬excessReturn true false d r a := by
  simp [excessReturn]; omega

abbrev showCause (domestic common : Bool) (years people : Nat) :=
  common ∨ (domestic ∧ 1 ≤ years ∧ people < 400)
--@ 39098 39099 | 调查后本州社团满一年不足400人与外来社团说明理由门槛差异，仅在无共同事由时显现 | 共同项包括越权违法违信欺诈等，排除仅危害业务及自愿终止，通知义务不等于直接吊照
theorem causeSplit (c : Bool) (y n : Nat) :
    (showCause true c y n ∧ ¬showCause false c y n ↔ ¬c ∧ y≥1 ∧ n≤399) := by
  cases c <;> simp [showCause] <;> omega

abbrev presumedHalf (life permanent temporary other : Nat) (variablePolicy : Bool) :=
  life > 200000 ∨ permanent > 10000 ∨ temporary > 50000 ∨ other > 25 ∨ variablePolicy
--@ 39100 | 四个数额人数上界刚好不触发前一年招揽时间一半的推定，变额险独立触发 | 限§35(1)(b)，金额美元，人寿合计及单生命最高，非寿人数，推定不当作终局认定
theorem agentPresumption (v : Bool) :
    (presumedHalf 200000 10000 50000 25 v ↔ v) ∧
    presumedHalf 200001 10000 50000 25 false ∧ presumedHalf 200000 10001 50000 25 false ∧
    presumedHalf 200000 10000 50001 25 false ∧ presumedHalf 200000 10000 50000 26 false := by
  cases v <;> decide

abbrev standingRoute (beneficiary injunction ag asked : Bool) :=
  if injunction then ag ∧ asked else beneficiary = true
--@ 39096 39647 39102 | 两章受益人可本人起诉证书，不等于可请求互助社禁令，后者需总检察长应主管请求 | 对比私法履约和互助社禁令两条路径，不推论有限社团同受§37限制
theorem remedyChoice (ag req : Bool) :
    (standingRoute true false false false ∧ ¬standingRoute true true ag req ↔
      ¬ag ∨ ¬req) := by cases ag <;> cases req <;> decide

abbrev equityRelief (ag req superior : Bool) := ag ∧ req ∧ superior
abbrev agencyReview (proper court : Bool) := proper ∧ court
--@ 39120 39677 39103 | 两章高等法院衡平执行额外途径未开不排除互助社在适格法院依程序复核主管决定 | 主管提请与检察长呈报分列，复核限第176章且有决定和程序资格，不裁定结果
theorem collateralReview (a r : Bool) :
    (¬equityRelief a r true ∧ agencyReview true true ↔ ¬a ∨ ¬r) ∧
    ¬equityRelief true true false := by cases a <;> cases r <;> decide

abbrev certificateEffect (ordinary validExceptIssuance issuanceViolation : Bool) :=
  ordinary ∨ (validExceptIssuance ∧ issuanceViolation)
--@ 39121 39678 | 仅因违反本章或组织规则签发即判无效会漏掉两章明示维持拘束力情形 | 仅社团及会员之间，普通有效路径关闭，权利义务仍依章法而非照单执行
theorem bindingDespite (v : Bool) :
    (certificateEffect false true v ↔ v) ∧ certificateEffect false true true := by
  cases v <;> decide

abbrev organizers176 (us ma : Nat) := us ≥ 7 ∧ 2*ma > us
abbrev organizersP (total residents : Nat) := total ≥ 7 ∧ residents = total
--@ 39105 39684 | 七名美国公民中州籍与居住者同组时四至六人足互助社但不足有限社团 | 假定其余均州外公民且不居州内，不将居所一般等同公民资格，其他设立条件另查
theorem foundersCompared (n : Nat) (h : n≤7) :
    (organizers176 7 n ∧ ¬organizersP 7 n ↔ 4 ≤ n ∧ n ≤ 6) := by
  unfold organizers176 organizersP; omega

abbrev branchVenue (limited home : Bool) (branches : Nat) :=
  home ∧ branches ≥ (if limited then 1 else 5)
--@ 39116 39653 | 总部仍须在州，外州开会有二至四分会够有限社团分会要求而不够互助社 | 限州或省且有限社团已依章程规定，正数分会解释为存在，取至少二避开复数边界
theorem multipleBranches (b : Nat) (h : b ≥ 2) :
    (branchVenue true true b ∧ ¬branchVenue false true b ↔ b ≤ 4) ∧
    ¬branchVenue true false b := by simp [branchVenue]; omega

abbrev moveVote (approved named : Bool) (others signed : Nat) :=
  approved ∧ named ∧ others < 2*signed
--@ 39124 39625 | 州内迁址经批准仍需指定职员及其他董事职权职员过半，恰半不足 | 核报送州务卿证书，批准背书已备，有限社团5美元与普通社团另定费分开
theorem moveSignatures (p n : Bool) (k : Nat) :
    (moveVote p n (2*k) (k+1) ↔ p ∧ n) ∧ ¬moveVote true true (2*k) k := by
  simp [moveVote]

abbrev mergerNotice (limited : Bool) (members agency : Nat) :=
  if limited then agency ≥ 90 else members ≥ 60
--@ 39125 39626 | 同州社团合并，两章所要求通知对象不同，向会员提前60日提供全文不能抵向主管90日预告，反之亦然 | 前者距各方决定，后者距拟并，均满足各自三分之二表决、认证与最终批准，排跨州
theorem mergerRecipients (m a : Nat) :
    (mergerNotice false m a ∧ ¬mergerNotice true m a ↔ m ≥ 60 ∧ a<90) ∧
    mergerNotice true 59 90 ∧ ¬mergerNotice false 59 90 := by simp [mergerNotice]

abbrev conversionGate (approved solvent : Bool) (v n : Nat) :=
  approved ∧ solvent ∧ 3*v ≥ 2*n
--@ 39126 | 转相互寿险须全体机关成员三分之二，出席者全赞成仍可能不足；财务达标与主管批准独立 | 限本州，书面计划及随通知送达完成，财务按175章另核
theorem conversionVotes (v n : Nat) (a s : Bool) :
    (conversionGate a s v v ∧ ¬conversionGate a s v n ↔ a ∧ s ∧ 3*v<2*n) := by
  cases a <;> cases s <;> simp [conversionGate] <;> omega

abbrev fundTax (realty equipment : Bool) := ¬realty ∧ ¬equipment
--@ 39115 | 慈善地位下不动产和办公设备任一项足以脱离资金税豁免 | 限本章组织或获许可社团及列举地方和州税，排除豁免不推出税额
theorem taxExcept (r e : Bool) : (¬fundTax r e ↔ r ∨ e) := by cases r <;> cases e <;> decide

abbrev externalLaw (commonList domestic limited extraList : Bool) :=
  commonList ∨ (domestic ∧ ¬limited ∧ extraList)
--@ 39117 39682 | 175章两章共列例外之外，180M到Q另明确适用于本州互助社 | 仅比较两条例外清单，排除后法明示纳入与专门转引，未决定有限社团最终适用
theorem specialDesignation (common d ext : Bool) :
    (externalLaw common d false ext ∧ ¬externalLaw common d true ext ↔
      ¬common ∧ d ∧ ext) := by cases common <;> cases d <;> cases ext <;> decide

abbrev recruitingBar (historical craft : Bool) := historical ∧ ¬craft
abbrev accidentExclusion (sole natural sick : Bool) := sole ∧ ¬natural ∧ ¬sick
--@ 39118 | 旧分会排除仍禁有偿招募，行业类例外另计；仅事故社团如负自然死亡或疾病给付即不满足特定豁免 | 前者限1958年末当地分会独付，行业类按(b)全部条件，后者仅体检估值及不可争议
theorem exemptionLevels (c n s : Bool) :
    (recruitingBar true c ↔ ¬c) ∧ (¬accidentExclusion true n s ↔ n ∨ s) := by
  cases c <;> cases n <;> cases s <;> decide


abbrev canadian (branches : Bool) (p1 p2 p3 p4 amount : Nat) :=
  branches ∧ amount ≤ p1+p2+p3+p4
--@ 39106 39633 | 加拿大分会社团死亡基金投当地公共基金的四月累计上限，滚动一个月后失格恰在移出额大于移入额且超过原余量 | 限合格公债，持仓总额固定、无其他变动，已收保费计
theorem rollingWindow (old rest latest held : Nat)
    (eligible : canadian true old rest 0 0 held) :
    (¬canadian true rest 0 0 latest held ↔ latest + (old+rest-held) < old) := by
  simp [canadian] at *; omega

abbrev reportDeadlines (limited natural lodged : Bool) (statement valuation : Nat) :=
  statement ≤ 301 ∧
    (if limited then (natural ∧ lodged → valuation ≤ 430) else valuation ≤ 301)
--@ 39107 39659 39662 | 年报均3月1日，死亡估值另报的有限社团最迟4月30日，未延期互助社估值随年报，差在3月2日至4月30日 | 日期为同年有效月日编码，上一年底在保，分会制含自然死亡且已获授权，前者估值在年报后，不用估值决定偿付能力
theorem valuationDates (s v : Nat) :
    (reportDeadlines true true true s v ∧ ¬reportDeadlines false true true s v ↔
      s ≤ 301 ∧ 302 ≤ v ∧ v ≤ 430) ∧
    (reportDeadlines true false true s v ↔ s ≤ 301) := by
  simp [reportDeadlines]; omega

abbrev bondTotal (v w calcV calcW : Nat) := v+w ≤ calcV+calcW
--@ 39108 39663 | 两债券各取可选市价或账面值，单项超计算额可由另一项相对差额覆盖，按项全限比合计限更严 | 合格固定期限利率、有足担保、无违约，购价上限和主管计值已落实，只核总额上界
theorem aggregateNotItem (v w a b : Nat) (h : a<v) :
    (bondTotal v w a b ↔ v-a+w ≤ b) ∧ bondTotal 105 95 100 100 := by
  unfold bondTotal; omega

abbrev deficit (need receipts : Nat) := need-receipts
--@ 39109 39665 | 一般不足须补缴，有限社团合法设独立高费率类后分别补缺，另一类盈余与缺额相抵会少算 | 限§41和§39适用社团，需求合计报告请求和法定基金，独立类条件已满足且未结束，不确定个人摊额
theorem segregatedShortfalls (a b c d : Nat) (h : b<a) (k : c<d) :
    deficit a b + deficit c d - deficit (a+c) (b+d) = min (a-b) (d-c) ∧
    deficit (a+c) (b+d) < deficit a b + deficit c d := by
  unfold deficit; omega

abbrev chargeDeficit (bylaw written : Bool) (bp : Nat) := bylaw ∧ written ∧ bp ≤ 500
--@ 39109 39665 | 估值缺口记入会员证书按比例且利率不超5%，书面申请与同意满足一项即可 | 按章程自选路径，采用书面形式涵盖两种表意，年化基点，非强制选择
theorem chargeProportion (request consent : Bool) :
    (chargeDeficit true (request || consent) 500 ↔ request ∨ consent) ∧
    ¬chargeDeficit true true 501 := by cases request <;> cases consent <;> decide

abbrev sharingExam (agency accepts : Bool) := agency ∧ accepts
abbrev releaseTest (served chance privilege : Bool) := served ∧ chance ∧ ¬privilege
--@ 39110 39111 39656 39112 39657 | 主管向合格机关保密分享检查材料不等于公开；送达和答辩机会本身不解除保密 | 限两章本州与176外来社团正式检查后属保密材料，排除有限社团特定诉讼证据裁量，解除程序门槛亦未推出公开权
theorem confidentiality (recipient agrees : Bool) :
    (sharingExam recipient agrees ∧ ¬releaseTest true true true ↔ recipient ∧ agrees) ∧
    ¬releaseTest true false false ∧ ¬releaseTest false true false := by
  cases recipient <;> cases agrees <;> decide

abbrev inspectionBill (substitute statement : Bool) (expenses : Nat) :=
  if !substitute && statement then expenses else 0
--@ 39111 39670 | 外来社团州内检查有清单承担实际费用，采纳注册地检查完全替代本次检查时无此次实费 | 主管可选择替代，假定替代无本州检查支出，排除报酬和特别估值
theorem replacementBill (s : Bool) (e : Nat) :
    (inspectionBill false s e > inspectionBill true s e ↔ s ∧ e>0) := by
  cases s <;> simp [inspectionBill]

abbrev quoGate (exempt other : Bool) (years members : Nat) :=
  other ∨ (¬exempt ∧ years ≥ 1 ∧ members < 400)
--@ 39656 39672 | §46虽保留§36，却两次排除人数不足400的起诉理由，例外仅在满一年且无其他事由时改变可援理由 | 本州有限社团，主管可呈报，另需通知、陈述机会及总检察长判断，不消除欺诈等事由
theorem retainedButLimited (y n : Nat) (o : Bool) :
    (quoGate false o y n ∧ ¬quoGate true o y n ↔ y ≥ 1 ∧ n < 400 ∧ ¬o) ∧
    quoGate true true 1 399 := by cases o <;> simp [quoGate]

abbrev childIssue (initial atLeastYear : Bool) (inForce belowDays : Nat) :=
  initial ∧ (500 ≤ inForce ∨ (¬atLeastYear ∧ belowDays ≤ 90))
--@ 39642 | 500份同时生效各缴一份后首年内撤回跌至499，90与91日区分，初次不足不能借例外 | 每人一证、连续不足、只因撤回，核连续期完整事实，不判后来超过是否溯及
theorem firstYearDrop (days : Nat) :
    (childIssue true false 499 days ↔ days ≤ 90) ∧ ¬childIssue false false 499 days ∧
    ¬childIssue true true 499 days := by simp [childIssue]

abbrev child'sFunds (expense bylaws certificate : Bool) (active : Nat) :=
  (expense ∧ bylaws ∧ certificate) ∨ (¬expense ∧ active = 0)
--@ 39643 39644 39645 | 儿童证书未清零时，即使合并清算也须隔离给付资金，只有特别指定费用、章程与证书均载才走混同例外 | 限核两种资金能否通过当前隔离门槛，组织章程允许该费用，清零不推论可处分其他资金
theorem juvenileFunds (n : Nat) (h : n>0) (e b c : Bool) :
    (child'sFunds e b c n ↔ e ∧ b ∧ c) ∧ ¬child'sFunds false true true n := by
  simp [child'sFunds,Nat.ne_of_gt h]

abbrev childContinue (payments estate otherSupport : Bool) := payments ∧ (estate ∨ otherSupport)
--@ 39646 | 供养人会员资格终止后，继续缴费仍须受益人为儿童遗产或另一供养者 | 针对两条延续选项，不是当然生效，后一主体还负维持责任
theorem postSupport (p e s : Bool) :
    (¬childContinue p e s ↔ ¬p ∨ (¬e ∧ ¬s)) := by
  cases p <;> cases e <;> cases s <;> decide

abbrev medicalFund45 (family annual add : Nat) := family+add ≤ 100 ∧ annual+add ≤ 5000
--@ 39671 | §45医生护士费用新增额上界取家庭100与年度合计5000两项剩余额度之小 | 单年度美元，会员和家庭合并，既支均合限
theorem familyBudget (f a x : Nat) (h : f≤100) (j : a≤5000) :
    (medicalFund45 f a x ↔ x ≤ min (100-f) (5000-a)) := by
  unfold medicalFund45; omega

abbrev subordinatePay (valid : Bool) (weekly : Nat) := valid ∧ weekly ≤ 10
abbrev combinedPay (legacy : Bool) (weekly death : Nat) := legacy ∧ weekly ≤ 20 ∧ death ≤ 400
--@ 39673 39672 | 下级分会独立伤残路径每周10美元与移转双重会员20美元上限不同，双重类另限死亡400 | §46A仪式代表制已授权，§46(d)两社合规移转前双重会员且不扩充，非同一主体任选
theorem disabilityPaths (d w : Nat) :
    (combinedPay true w d ∧ ¬subordinatePay true w ↔ 10<w ∧ w≤20 ∧ d≤400) ∧
    ¬combinedPay false w d := by simp [combinedPay,subordinatePay]; omega

abbrev realty46 (a b same approval : Bool) := (a ∨ b) ∧ same ∧ approval
abbrev insure46 (a b writing : Bool) := a ∧ b ∧ writing
--@ 39674 39675 | 不动产权条文字面45或46和保险给付协议条文字面45且46，若逐字布尔化，仅满足一条时主体筛选不同 | 仅文义审计，不断言且的法律解释或实际可并属，房产限本州法人总部市镇核准额内章程用途，保险公司书面协议
theorem andOrCrossRef (a b : Bool) :
    (realty46 a b true true ∧ ¬insure46 a b true ↔ a ≠ b) ∧
    ¬realty46 a b false true ∧ ¬insure46 a b false := by cases a <;> cases b <;> decide

abbrev districtDeath (parent lower assessed : Bool) (amount : Nat) :=
  amount ≤ 2000 ∧ ¬parent ∧ ¬lower ∧ ¬assessed
--@ 39676 | 总区或地区分会给付2000上限时，母体未给付仍须排除其课征或征收以及下属给付 | 按§46营业的秘密代表分会组织，死亡或丧葬专门路径
theorem districtNoDouble (l a : Bool) :
    (¬districtDeath false l a 2000 ↔ l ∨ a) ∧ ¬districtDeath false false false 2001 := by
  cases l <;> cases a <;> decide

abbrev workerPension (under46 disabled agePath : Bool) (years : Nat) :=
  ¬under46 ∧ ((disabled ∧ 10 ≤ years) ∨ (agePath ∧ 15 ≤ years))
--@ 39681 | 员工连续服务10至14年期间只有失能路径，15年始年龄路径可用，§46成立者两路都排除 | 按章程由费用基金出，已满足组织资格，失能须不能继续服务，年龄路径取因衰老退休或已达65并适用15年读法
theorem pensionInterval (y : Nat) :
    (workerPension false true false y ∧ ¬workerPension false false true y ↔
      y≥10 ∧ y<15) ∧ ¬workerPension true true true y := by simp [workerPension]

abbrev formation (notice signers directors : Nat) (lodge added : Bool) :=
  notice ≥ 7 ∧ directors < 2*signers ∧ (lodge → added)
--@ 39685 39687 | 首次会议七日前通知、董事过半签署与分会制附加证书互不替代 | 已按法定方式通知全体，其他指定签字、宣誓双份、主管背书和州务卿5美元等满足，排除特别豁免
theorem lodgeDocuments (s n : Nat) (a : Bool) :
    (formation 7 s n false a ∧ ¬formation 7 s n true a ↔ n<2*s ∧ ¬a) ∧
    ¬formation 6 s n true true := by cases a <;> simp [formation]

abbrev launchDeath (limited : Bool) (applicants branches premiums : Nat) :=
  applicants ≥ 500 ∧ branches ≥ 10 ∧ premiums ≥ (if limited then 25000 else 150000)
--@ 39105 39686 | 死亡给付筹建期两章500申请与10分会相同，预付现金差异为25000至不足150000 | 本州分会制各自通常设立路径，500人各一笔对应月缴、互助社保额至少50万、体检宣誓及其余条件齐备，无特殊排除
theorem launchPremium (n b p : Nat) :
    (launchDeath true n b p ∧ ¬launchDeath false n b p ↔
      n≥500 ∧ b≥10 ∧ 25000≤p ∧ p<150000) := by
  simp [launchDeath]; omega

abbrev incorporationFailure (certificate business : Bool) := ¬certificate ∧ ¬business
abbrev trustReturn (finished : Bool) := ¬finished
--@ 39624 39686 | 一年内既未领成立证又未开业且筹建未成时，组织文件失效和预缴退还同时出现 | 限两起点重合假设，以§7主管证明日计组织期限，双失败充分条件，单项失败未决，另有停业一年失效
theorem startupFailure (cert openForTrade : Bool) :
    (incorporationFailure cert openForTrade → trustReturn (cert || openForTrade)) ∧
    incorporationFailure false false ∧ trustReturn false := by
  cases cert <;> cases openForTrade <;> decide


--@ 39129 | 49人既有任意固定直接选择前缀，新增者固定拒绝时，原不可补而新可补恰在固定拒绝13至36人 | 全员适格、无个别筛选和HMO视同，其余原会员仍可任选，比较比例定义，非真实改法
theorem fixedNewcomer (xs : List Bool) (h : xs.length ≤ 49) :
    (¬vectorExtension 49 xs ∧ vectorExtension 50 (false :: xs) ↔
      13 ≤ xs.length - xs.count true ∧ xs.length - xs.count true ≤ 36) := by
  rw [vectorCriterion, vectorCriterion]
  have hs : xs.count true ≤ xs.length := List.count_le_length
  simp
  omega

--@ 39129 | 去掉分档只用同一个参加率时，新增拒绝者绝不会把既定未通过者变成通过者 | 抽象固定百分比阈值，分母全员，分子未变，作为分档机制的反事实对照
theorem noReversalAtFixedRate (size effective percent : Nat)
    (rejected : 100 * effective < percent * size) :
    100 * effective < percent * (size+1) := by rw [Nat.mul_add]; omega

abbrev fineComparison (licensed authorized solicits : Bool) (cap fine : Nat) :=
  solicits ∧ (if cap = 200 then ¬licensed else ¬authorized) ∧ solicFine cap fine
--@ 39119 39122 | 直接招募且二项执业根据均无时罚款201只落§55文本，若仅欠许可则两条都不支持该金额 | 固定社团适用，cap仅标识条款，许可和依法授权作为独立事实输入，不判实际可分性或选择裁量
theorem solicitationScope (l a s : Bool) :
    (fineComparison l a s 200 200 ∧ fineComparison l a s 500 200 ↔ s ∧ ¬l ∧ ¬a) ∧
    ¬fineComparison l a s 200 201 ∧ (fineComparison l a s 500 201 ↔ s ∧ ¬a) := by
  cases l <;> cases a <;> cases s <;> decide

abbrev amendmentFiling (special : Bool) (days : Nat) :=
  days ≤ if special then 30 else 90
--@ 39671 39655 | §45列举适用条文并自定30日报章程修订，误套普通90日窗口将多纳31至90日 | 只核本州§45明确主体、英文细则修订且无主管另行索要，普通§35认证副本路径另比
theorem specialFiling (d : Nat) :
    (amendmentFiling false d ∧ ¬amendmentFiling true d ↔ 31≤d ∧ d≤90) := by
  simp [amendmentFiling]; omega

abbrev riskDemand (written : Bool) (days : Nat) := written ∧ days ≤ 30
--@ 39724 | 不发或不续风险证收通知后30日内书面要求听证，副本漏转不替代申请 | 限按时收件，申请权时限与主管的中心和委员会副本义务独立
theorem riskDemandDay (w c m : Bool) :
    (riskDemand w 30 ∧ ¬bothOffices c m ↔ w ∧ (¬c ∨ ¬m)) ∧ ¬riskDemand true 31 := by
  cases w <;> cases c <;> cases m <;> decide


end MA.Carriers57.Carriers
#print axioms MA.Carriers57.Carriers.sensoryXor
#print axioms MA.Carriers57.Carriers.inquiryIsSeparate
#print axioms MA.Carriers57.Carriers.exposureRenewal
#print axioms MA.Carriers57.Carriers.testBeforeResult
#print axioms MA.Carriers57.Carriers.diagnosisIsNotPermission
#print axioms MA.Carriers57.Carriers.adjacentSuffices
#print axioms MA.Carriers57.Carriers.firstPairMerger
#print axioms MA.Carriers57.Carriers.offerAndPayment
#print axioms MA.Carriers57.Carriers.diagnosticFloor
#print axioms MA.Carriers57.Carriers.antagonist
#print axioms MA.Carriers57.Carriers.coachStart
#print axioms MA.Carriers57.Carriers.partialCopy
#print axioms MA.Carriers57.Carriers.separateDrugCaps
#print axioms MA.Carriers57.Carriers.separateUnits
#print axioms MA.Carriers57.Carriers.recoupClocks
#print axioms MA.Carriers57.Carriers.repairWindow
#print axioms MA.Carriers57.Carriers.adoptionInterval
#print axioms MA.Carriers57.Carriers.separateInfantCare
#print axioms MA.Carriers57.Carriers.ageIndependence
#print axioms MA.Carriers57.Carriers.needleRestriction
#print axioms MA.Carriers57.Carriers.autismExemption
#print axioms MA.Carriers57.Carriers.dentalConnection
#print axioms MA.Carriers57.Carriers.parityEnvelope
#print axioms MA.Carriers57.Carriers.cardiacDeadline
#print axioms MA.Carriers57.Carriers.inpatientInterval
#print axioms MA.Carriers57.Carriers.reviewMidCourse
#print axioms MA.Carriers57.Carriers.annualScreenGap
#print axioms MA.Carriers57.Carriers.infertilityCarry
#print axioms MA.Carriers57.Carriers.homeComponent
#print axioms MA.Carriers57.Carriers.HIVreference
#print axioms MA.Carriers57.Carriers.foodAggregation
#print axioms MA.Carriers57.Carriers.completionFee
#print axioms MA.Carriers57.Carriers.claimForm
#print axioms MA.Carriers57.Carriers.leastRestrictive
#print axioms MA.Carriers57.Carriers.chiropractic
#print axioms MA.Carriers57.Carriers.offLabelDecision
#print axioms MA.Carriers57.Carriers.tobaccoQuantifiers
#print axioms MA.Carriers57.Carriers.donorIsSeparate
#print axioms MA.Carriers57.Carriers.immuneDate
#print axioms MA.Carriers57.Carriers.diabetesAffiliate
#print axioms MA.Carriers57.Carriers.eyeBoundary
#print axioms MA.Carriers57.Carriers.hospiceBoundary
#print axioms MA.Carriers57.Carriers.teamModel
#print axioms MA.Carriers57.Carriers.sameService
#print axioms MA.Carriers57.Carriers.acuteClocks
#print axioms MA.Carriers57.Carriers.scalpAggregate
#print axioms MA.Carriers57.Carriers.emergencySequence
#print axioms MA.Carriers57.Carriers.noticeSubstitution
#print axioms MA.Carriers57.Carriers.primaryMental
#print axioms MA.Carriers57.Carriers.frozenGuidance
#print axioms MA.Carriers57.Carriers.changeOfPlan
#print axioms MA.Carriers57.Carriers.employerNotice
#print axioms MA.Carriers57.Carriers.indirectFertility
#print axioms MA.Carriers57.Carriers.trialSponsor
#print axioms MA.Carriers57.Carriers.moodScreen
#print axioms MA.Carriers57.Carriers.schoolException
#print axioms MA.Carriers57.Carriers.aidPerEar
#print axioms MA.Carriers57.Carriers.milkGrouping
#print axioms MA.Carriers57.Carriers.visitNoFlatFee
#print axioms MA.Carriers57.Carriers.shutdownGap
#print axioms MA.Carriers57.Carriers.formerSpouse
#print axioms MA.Carriers57.Carriers.groupDiscontinuity
#print axioms MA.Carriers57.Carriers.completionCriterion
#print axioms MA.Carriers57.Carriers.vectorCriterion
#print axioms MA.Carriers57.Carriers.smallestProjection
#print axioms MA.Carriers57.Carriers.deemedEnrollment
#print axioms MA.Carriers57.Carriers.groupDefinitions
#print axioms MA.Carriers57.Carriers.hospitalDirection
#print axioms MA.Carriers57.Carriers.unrelatedContracts
#print axioms MA.Carriers57.Carriers.bondRenewal
#print axioms MA.Carriers57.Carriers.advertisement
#print axioms MA.Carriers57.Carriers.officerRoles
#print axioms MA.Carriers57.Carriers.mentalDisclosure
#print axioms MA.Carriers57.Carriers.salesCost
#print axioms MA.Carriers57.Carriers.leaseLimit
#print axioms MA.Carriers57.Carriers.providerLoan
#print axioms MA.Carriers57.Carriers.disputeConsent
#print axioms MA.Carriers57.Carriers.organizationReview
#print axioms MA.Carriers57.Carriers.reportBounds
#print axioms MA.Carriers57.Carriers.exciseDelay
#print axioms MA.Carriers57.Carriers.cancellationNotice
#print axioms MA.Carriers57.Carriers.supplementStart
#print axioms MA.Carriers57.Carriers.assistanceOffer
#print axioms MA.Carriers57.Carriers.allocatedPremium
#print axioms MA.Carriers57.Carriers.protectedProducts
#print axioms MA.Carriers57.Carriers.boardTransition
#print axioms MA.Carriers57.Carriers.filingDirections
#print axioms MA.Carriers57.Carriers.certificationGate
#print axioms MA.Carriers57.Carriers.reserveSaturation
#print axioms MA.Carriers57.Carriers.claimSteps
#print axioms MA.Carriers57.Carriers.interestOrigin
#print axioms MA.Carriers57.Carriers.graceAndRider
#print axioms MA.Carriers57.Carriers.interimOnly
#print axioms MA.Carriers57.Carriers.payVotes
#print axioms MA.Carriers57.Carriers.deferredPay
#print axioms MA.Carriers57.Carriers.payrollWithdrawal
#print axioms MA.Carriers57.Carriers.severableFine
#print axioms MA.Carriers57.Carriers.estateAggregation
#print axioms MA.Carriers57.Carriers.insolvencyDates
#print axioms MA.Carriers57.Carriers.separateFilings
#print axioms MA.Carriers57.Carriers.primaryChange
#print axioms MA.Carriers57.Carriers.patientBoundary
#print axioms MA.Carriers57.Carriers.telehealthMean
#print axioms MA.Carriers57.Carriers.prudentVisit
#print axioms MA.Carriers57.Carriers.examinerAccess
#print axioms MA.Carriers57.Carriers.adultRelative
#print axioms MA.Carriers57.Carriers.planExclusion
#print axioms MA.Carriers57.Carriers.equityStanding
#print axioms MA.Carriers57.Carriers.foundingMajority
#print axioms MA.Carriers57.Carriers.dualMajorities
#print axioms MA.Carriers57.Carriers.professionalEntry
#print axioms MA.Carriers57.Carriers.equipmentCost
#print axioms MA.Carriers57.Carriers.riskThreshold
#print axioms MA.Carriers57.Carriers.governanceSignatures
#print axioms MA.Carriers57.Carriers.medicalCarve
#print axioms MA.Carriers57.Carriers.depositPlace
#print axioms MA.Carriers57.Carriers.boardRange
#print axioms MA.Carriers57.Carriers.twoContracts
#print axioms MA.Carriers57.Carriers.memberRules
#print axioms MA.Carriers57.Carriers.surplusOrder
#print axioms MA.Carriers57.Carriers.compensationEntitlement
#print axioms MA.Carriers57.Carriers.outOfNetwork
#print axioms MA.Carriers57.Carriers.opticalSeats
#print axioms MA.Carriers57.Carriers.opticalApproval
#print axioms MA.Carriers57.Carriers.syntheticCycle
#print axioms MA.Carriers57.Carriers.anchoredCycle
#print axioms MA.Carriers57.Carriers.controlEquality
#print axioms MA.Carriers57.Carriers.acceleratedStatement
#print axioms MA.Carriers57.Carriers.lineOfBusiness
#print axioms MA.Carriers57.Carriers.alternativeDentist
#print axioms MA.Carriers57.Carriers.dualCapacity
#print axioms MA.Carriers57.Carriers.forbiddenInitials
#print axioms MA.Carriers57.Carriers.guaranteeWaiver
#print axioms MA.Carriers57.Carriers.renewalCadence
#print axioms MA.Carriers57.Carriers.rateAdequacy
#print axioms MA.Carriers57.Carriers.highDeduction
#print axioms MA.Carriers57.Carriers.youthProduct
#print axioms MA.Carriers57.Carriers.statuteAndRule
#print axioms MA.Carriers57.Carriers.juneEffective
#print axioms MA.Carriers57.Carriers.insolvencyShield
#print axioms MA.Carriers57.Carriers.priorityAfter
#print axioms MA.Carriers57.Carriers.worthAndDeposit
#print axioms MA.Carriers57.Carriers.controlWindow
#print axioms MA.Carriers57.Carriers.registrationPenalty
#print axioms MA.Carriers57.Carriers.affiliateGap
#print axioms MA.Carriers57.Carriers.providerSpeech
#print axioms MA.Carriers57.Carriers.misleadingTruth
#print axioms MA.Carriers57.Carriers.memberCounsel
#print axioms MA.Carriers57.Carriers.incidentalRights
#print axioms MA.Carriers57.Carriers.remedyClause
#print axioms MA.Carriers57.Carriers.silentPlan
#print axioms MA.Carriers57.Carriers.legalSurplus
#print axioms MA.Carriers57.Carriers.reopenPlan
#print axioms MA.Carriers57.Carriers.legalRelief
#print axioms MA.Carriers57.Carriers.preferenceClocks
#print axioms MA.Carriers57.Carriers.emergencyParity
#print axioms MA.Carriers57.Carriers.workerAssessment
#print axioms MA.Carriers57.Carriers.independentPPO
#print axioms MA.Carriers57.Carriers.reinsuranceOption
#print axioms MA.Carriers57.Carriers.forfeitureEach
#print axioms MA.Carriers57.Carriers.networkFailure
#print axioms MA.Carriers57.Carriers.groupOffer
#print axioms MA.Carriers57.Carriers.tiersCollapse
#print axioms MA.Carriers57.Carriers.memberEquality
#print axioms MA.Carriers57.Carriers.offerDocuments
#print axioms MA.Carriers57.Carriers.twoBenchmarks
#print axioms MA.Carriers57.Carriers.factorChain
#print axioms MA.Carriers57.Carriers.reinsuranceDecision
#print axioms MA.Carriers57.Carriers.delayedElection
#print axioms MA.Carriers57.Carriers.medicareMonths
#print axioms MA.Carriers57.Carriers.newMarket
#print axioms MA.Carriers57.Carriers.medigapDuration
#print axioms MA.Carriers57.Carriers.riskOrder
#print axioms MA.Carriers57.Carriers.retainedMotor
#print axioms MA.Carriers57.Carriers.changeTiming
#print axioms MA.Carriers57.Carriers.guaranteeWarning
#print axioms MA.Carriers57.Carriers.brokerGate
#print axioms MA.Carriers57.Carriers.exactlyFiveThousand
#print axioms MA.Carriers57.Carriers.protectedTrade
#print axioms MA.Carriers57.Carriers.independentM
#print axioms MA.Carriers57.Carriers.outsideDelivery
#print axioms MA.Carriers57.Carriers.rulemakingModes
#print axioms MA.Carriers57.Carriers.complaintStages
#print axioms MA.Carriers57.Carriers.unrelatedLiability
#print axioms MA.Carriers57.Carriers.religiousData
#print axioms MA.Carriers57.Carriers.selfInsurance
#print axioms MA.Carriers57.Carriers.codeDate
#print axioms MA.Carriers57.Carriers.oralRequest
#print axioms MA.Carriers57.Carriers.directoryDuty
#print axioms MA.Carriers57.Carriers.selectedDrugReview
#print axioms MA.Carriers57.Carriers.householdDelivery
#print axioms MA.Carriers57.Carriers.networkTying
#print axioms MA.Carriers57.Carriers.planSeal
#print axioms MA.Carriers57.Carriers.payerDifference
#print axioms MA.Carriers57.Carriers.connectorReports
#print axioms MA.Carriers57.Carriers.connectorVote
#print axioms MA.Carriers57.Carriers.deidentifiedInquiry
#print axioms MA.Carriers57.Carriers.dataDirection
#print axioms MA.Carriers57.Carriers.wellnessPilot
#print axioms MA.Carriers57.Carriers.mutualComparator
#print axioms MA.Carriers57.Carriers.regulatorRoute
#print axioms MA.Carriers57.Carriers.riskCertificate
#print axioms MA.Carriers57.Carriers.examinationTotal
#print axioms MA.Carriers57.Carriers.riskHearings
#print axioms MA.Carriers57.Carriers.consultation
#print axioms MA.Carriers57.Carriers.careIntervals
#print axioms MA.Carriers57.Carriers.contestability
#print axioms MA.Carriers57.Carriers.trainingTotal
#print axioms MA.Carriers57.Carriers.salesFine
#print axioms MA.Carriers57.Carriers.pharmacySubsidiary
#print axioms MA.Carriers57.Carriers.pharmacyRenewal
#print axioms MA.Carriers57.Carriers.missingDuration
#print axioms MA.Carriers57.Carriers.separatePermit
#print axioms MA.Carriers57.Carriers.twoChapters
#print axioms MA.Carriers57.Carriers.lodgeMonths
#print axioms MA.Carriers57.Carriers.amendmentMajority
#print axioms MA.Carriers57.Carriers.declarationBoundary
#print axioms MA.Carriers57.Carriers.additionalCheck
#print axioms MA.Carriers57.Carriers.childEndpoints
#print axioms MA.Carriers57.Carriers.voucherEdge
#print axioms MA.Carriers57.Carriers.reserveLag
#print axioms MA.Carriers57.Carriers.freeChoice
#print axioms MA.Carriers57.Carriers.processException
#print axioms MA.Carriers57.Carriers.overlapOfFines
#print axioms MA.Carriers57.Carriers.specificBeforeResidual
#print axioms MA.Carriers57.Carriers.secretaryXor
#print axioms MA.Carriers57.Carriers.mentalEvidence
#print axioms MA.Carriers57.Carriers.twoMarketingBars
#print axioms MA.Carriers57.Carriers.votersNotVotes
#print axioms MA.Carriers57.Carriers.guardedBallots
#print axioms MA.Carriers57.Carriers.sameVoteTwoClocks
#print axioms MA.Carriers57.Carriers.monumentMargin
#print axioms MA.Carriers57.Carriers.separateCharging
#print axioms MA.Carriers57.Carriers.criminalIndemnity
#print axioms MA.Carriers57.Carriers.nonforfeitureEdge
#print axioms MA.Carriers57.Carriers.individualReserve
#print axioms MA.Carriers57.Carriers.surplusEquality
#print axioms MA.Carriers57.Carriers.annualCap
#print axioms MA.Carriers57.Carriers.illnessYear
#print axioms MA.Carriers57.Carriers.deathBalance
#print axioms MA.Carriers57.Carriers.revocationDifference
#print axioms MA.Carriers57.Carriers.burialOffset
#print axioms MA.Carriers57.Carriers.amendmentFloor
#print axioms MA.Carriers57.Carriers.formTransition
#print axioms MA.Carriers57.Carriers.bylawConstraint
#print axioms MA.Carriers57.Carriers.reinsuranceLimit
#print axioms MA.Carriers57.Carriers.pendingRenewal
#print axioms MA.Carriers57.Carriers.returnDay
#print axioms MA.Carriers57.Carriers.continuingCash
#print axioms MA.Carriers57.Carriers.depositBound
#print axioms MA.Carriers57.Carriers.causeSplit
#print axioms MA.Carriers57.Carriers.agentPresumption
#print axioms MA.Carriers57.Carriers.remedyChoice
#print axioms MA.Carriers57.Carriers.collateralReview
#print axioms MA.Carriers57.Carriers.bindingDespite
#print axioms MA.Carriers57.Carriers.foundersCompared
#print axioms MA.Carriers57.Carriers.multipleBranches
#print axioms MA.Carriers57.Carriers.moveSignatures
#print axioms MA.Carriers57.Carriers.mergerRecipients
#print axioms MA.Carriers57.Carriers.conversionVotes
#print axioms MA.Carriers57.Carriers.taxExcept
#print axioms MA.Carriers57.Carriers.specialDesignation
#print axioms MA.Carriers57.Carriers.exemptionLevels
#print axioms MA.Carriers57.Carriers.rollingWindow
#print axioms MA.Carriers57.Carriers.valuationDates
#print axioms MA.Carriers57.Carriers.aggregateNotItem
#print axioms MA.Carriers57.Carriers.segregatedShortfalls
#print axioms MA.Carriers57.Carriers.chargeProportion
#print axioms MA.Carriers57.Carriers.confidentiality
#print axioms MA.Carriers57.Carriers.replacementBill
#print axioms MA.Carriers57.Carriers.retainedButLimited
#print axioms MA.Carriers57.Carriers.firstYearDrop
#print axioms MA.Carriers57.Carriers.juvenileFunds
#print axioms MA.Carriers57.Carriers.postSupport
#print axioms MA.Carriers57.Carriers.familyBudget
#print axioms MA.Carriers57.Carriers.disabilityPaths
#print axioms MA.Carriers57.Carriers.andOrCrossRef
#print axioms MA.Carriers57.Carriers.districtNoDouble
#print axioms MA.Carriers57.Carriers.pensionInterval
#print axioms MA.Carriers57.Carriers.lodgeDocuments
#print axioms MA.Carriers57.Carriers.launchPremium
#print axioms MA.Carriers57.Carriers.startupFailure
#print axioms MA.Carriers57.Carriers.fixedNewcomer
#print axioms MA.Carriers57.Carriers.noReversalAtFixedRate
#print axioms MA.Carriers57.Carriers.solicitationScope
#print axioms MA.Carriers57.Carriers.specialFiling
#print axioms MA.Carriers57.Carriers.riskDemandDay

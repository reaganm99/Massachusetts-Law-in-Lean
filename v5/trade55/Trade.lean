import Std
namespace MA.Trade55.Trade
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section11D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section11E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section44C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section44D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section97A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section173
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section174
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section175
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section176
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section177
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section178
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section179
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section180
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section183
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section184
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section185
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section186
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section187
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section188
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section190
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section191
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section221
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section222
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section223
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section224
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section225
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section226
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section227
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section228
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section229
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section230
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section232
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section233
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section234
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section235
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section237
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section238
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section239
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section240
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section241
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section242
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section243
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section244
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section245
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section246
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section247
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section248
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section249
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section250
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section251
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section276
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section277
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section278
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section279
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section280
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section281
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section282
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section283
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section284
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section285
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section286
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section287
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section288
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section289
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section61A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section65G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section84A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section84B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section84C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section84D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87A%20%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87AAA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87AAA%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87B%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87BBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87C%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87CCC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87D%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87DDD%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87E%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87PP
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87RR
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87SS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87TT
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87UU
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87WW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87XX
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87XX%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87YY
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87YY%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section87ZZ
-- https://www.mass.gov/regulations/231-CMR-200-general-provisions
-- https://www.mass.gov/regulations/231-CMR-300-procedures-for-application-examination-registration-and-renewal
-- https://www.mass.gov/regulations/231-CMR-400-rules-of-professional-conduct
-- https://www.mass.gov/regulations/237-CMR-1300-eligibility-criteria-for-initial-licensure
-- https://www.mass.gov/regulations/237-CMR-1400-examinations-for-licensure
-- https://www.mass.gov/regulations/237-CMR-1500-licensure-without-examination
-- https://www.mass.gov/regulations/237-CMR-1600-business-and-other-license-procedures
-- https://www.mass.gov/regulations/237-CMR-1800-rules-governing-practice
-- https://www.mass.gov/regulations/237-CMR-2200-required-electrical-education
-- https://www.mass.gov/regulations/237-CMR-2300-insurance-requirements-for-limited-liability-corporations-and-limited-liability-partnerships
-- https://www.mass.gov/regulations/239-CMR-300-registration-requirements-standards-of-business-and-professional-practice
-- https://www.mass.gov/regulations/239-CMR-400-pre-need-funeral-contracts-and-arrangements
-- https://www.mass.gov/regulations/239-CMR-500-continuing-education
-- https://www.mass.gov/regulations/240-CMR-1000-licensure-of-electrolysis-schools
-- https://www.mass.gov/regulations/240-CMR-1100-continuing-education-for-electrolysis
-- https://www.mass.gov/regulations/240-CMR-200-licensure-of-cosmetologists-manicurists-aestheticians-demonstrators-and-instructors
-- https://www.mass.gov/regulations/240-CMR-300-cosmetology-salons
-- https://www.mass.gov/regulations/240-CMR-400-operation-of-cosmetology-schools-and-post-secondary-institutions
-- https://www.mass.gov/regulations/240-CMR-500-operation-of-aesthetic-schools-and-post-secondary-institutions
-- https://www.mass.gov/regulations/240-CMR-600-advanced-seminars
-- https://www.mass.gov/regulations/240-CMR-700-operation-of-manicuring-schools
-- https://www.mass.gov/regulations/240-CMR-800-barber-regulations
-- https://www.mass.gov/regulations/240-CMR-900-administrative-practices-for-electrolysis
-- https://www.mass.gov/regulations/250-CMR-200-general-provisions-board-procedures-and-definitions
-- https://www.mass.gov/regulations/250-CMR-300-the-registration-process
-- https://www.mass.gov/regulations/250-CMR-500-professional-practice
-- https://www.mass.gov/regulations/250-CMR-600-land-surveying-procedures-and-standards
-- https://www.mass.gov/regulations/250-CMR-700-enforcement-and-discipline
-- https://www.mass.gov/regulations/252-CMR-200-requirements-for-certification
-- https://www.mass.gov/regulations/252-CMR-300-code-of-ethics-and-rules-of-professional-conduct
-- https://www.mass.gov/regulations/252-CMR-400-limited-liability-partnerships-business-corporations-and-limited-liability-companies
-- https://www.mass.gov/regulations/266-CMR-1000-procedures-for-hearings-and-appeals
-- https://www.mass.gov/regulations/266-CMR-1100-insurance-requirements-for-limited-liability-corporations-and-limited-liability-partnerships
-- https://www.mass.gov/regulations/266-CMR-300-procedure-for-registration
-- https://www.mass.gov/regulations/266-CMR-400-associate-home-inspector-training-program-requirements
-- https://www.mass.gov/regulations/266-CMR-500-continuing-education
-- https://www.mass.gov/regulations/266-CMR-600-standards-of-practice
-- https://www.mass.gov/regulations/266-CMR-800-professional-competence-and-conduct
-- https://www.mass.gov/regulations/266-CMR-900-complaint-process
-- https://www.mass.gov/regulations/271-CMR-300-individual-licensure
-- https://www.mass.gov/regulations/271-CMR-500-code-of-professional-ethics-and-standards-of-professional-practice
-- https://www.mass.gov/regulations/271-CMR-600-uniform-sheet-metal-installation-rules
-- https://www.mass.gov/regulations/271-CMR-700-business-licensure
-- https://www.mass.gov/regulations/271-CMR-900-permits-and-inspections


/- General licensing procedure. Separate entry conditions, subsisting
   authority, disciplinary power, and the choice of remedies. -/
abbrev boardMajority (yes allSeats : Nat) (hearing grounds : Bool) :=
  hearing ∧ grounds ∧ allSeats < 2*yes
abbrev waiveNotice (left unlocated : Bool) := left ∨ unlocated

--@ 32531 32533 | 仅举手者过半不等于全会过半，离州或合理搜寻无果可免通知但不能因此免听证 | §61首段按全体席位已满，成立事由，排除特别程序；无自动处分
theorem disciplineVotes (yes present seats : Nat) :
    ((boardMajority yes present true true ∧ ¬boardMajority yes seats true true) ↔
      present < 2*yes ∧ 2*yes ≤ seats) ∧
    waiveNotice true false ∧ waiveNotice false true ∧ ¬boardMajority 5 5 false true := by
  simp [boardMajority,waiveNotice]

abbrev blockedReason (agencyWait convictionWait : Bool) :=
  agencyWait ∨ convictionWait
abbrev effectiveDespitePetition (suspended reversed : Bool) := suspended ∧ reversed = false
abbrev referralAG (action practices suspended : Bool) := action ∧ practices ∧ suspended

--@ 32534 32535 32541 | 纪律程序不得以待刑事定罪拖延，反之亦然；向最高司法法院请审不当然停处分，停证期执业受到委员会措施须报检察长 | §64普通最高司法法院路径，未作改判，停证出自发证机关，检察长复核不等于起诉
theorem distinctProceedings :
    blockedReason true false ∧ blockedReason false true ∧
    effectiveDespitePetition true false ∧ ¬effectiveDespitePetition true true ∧
    referralAG true true true ∧ ¬referralAG false true true := by decide

abbrev expires (passed timely sufficient pending : Bool) :=
  passed ∧ ¬(timely ∧ sufficient ∧ pending)
abbrev civilExpired (expired : Prop) (knew : Bool) (days window : Nat) :=
  expired ∧ knew ∧ window < days
abbrev generalCivil (prior : Bool) := if prior then 2500 else 1000
abbrev differentSanction (same civilFirst criminalFirst : Bool) :=
  same ∧ (civilFirst ∨ criminalFirst)

--@ 32536 | 续证及时且充分待决阻却过期；已过期后至少九十日内免本款罚与许可继续有效不同；同一违规两种处罚不能后继叠加 | 限已通知窗口并实际继续执业，知情是民事过期处罚要件，先处罚仅计§65，未扩张宽限为准许执业
theorem waiverNotAuthority (days window : Nat) (h : 90 ≤ window) :
    ¬expires true true true true ∧ expires true true false true ∧
    (¬civilExpired (expires true false false false) true days window ↔ days ≤ window) ∧
    ¬civilExpired (expires true false false false) true 90 window ∧
    differentSanction true true false ∧ differentSanction true false true ∧
    ¬differentSanction false true false := by
  simp [civilExpired,expires,differentSanction,h]

abbrev occupationalFund (occupational : Bool) (amount : Nat) :=
  if occupational then amount / 5 else 0
abbrev qualityFund (occupational : Bool) (amount : Nat) :=
  if occupational then 0 else amount / 5
abbrev generalBalance (amount : Nat) := amount * 4 / 5
abbrev firstUnlicensed (consent opportunity : Bool) (amount : Nat) :=
  (consent ∨ opportunity) ∧ amount ≤ generalCivil false

--@ 32091 32536 32537 32540 | 无证执业与停证期执业民事罚的首犯上限相同，职业与公卫委员会所收款项的专项去向不同 | 只算§65及65A已评定金额，示例职业许可系统与公卫主管的药房委员会，金额恰可五等分，不定处罚先后
theorem trustRouting (k : Nat) :
    firstUnlicensed true false 1000 ∧ ¬firstUnlicensed false true 1001 ∧
    ¬firstUnlicensed false false 1000 ∧ generalCivil true = 2500 ∧
    occupationalFund true (5*k) = k ∧ qualityFund true (5*k) = 0 ∧
    qualityFund false (5*k) = k ∧ generalBalance (5*k) = 4*k := by
  simp [firstUnlicensed,generalCivil,occupationalFund,qualityFund,generalBalance]
  omega

abbrev temporaryDeadline (requested agreed : Bool) (replacement : Nat) :=
  if requested ∧ agreed then replacement else 10
abbrev reinstated (days : Nat) (requested agreed : Bool) (replacement : Nat) :=
  temporaryDeadline requested agreed replacement < days
abbrev notPublic (investigation beforeOrder negotiation : Bool) :=
  (investigation ∧ beforeOrder) ∨ negotiation
abbrev licenseeRecords (concerns necessary : Bool) := concerns ∧ necessary

--@ 32538 32539 | 原定十日必要性听证经持证人请求双方改期才推移，改期本身不停令；非公开调查会议不排除防御所需记录 | 职业许可系统、已下令且仍未举行必要性听证，另案调查会议在说明令前，不把实体听证视为闭门
theorem emergencyHearing (d extension : Nat) :
    ((reinstated d false false extension ∧ ¬reinstated d true true extension) ↔
      10 < d ∧ d ≤ extension) ∧
    (reinstated d true false extension ↔ 10 < d) ∧
    notPublic true true false ∧ ¬notPublic true false false ∧ licenseeRecords true true := by
  simp [reinstated,temporaryDeadline,notPublic,licenseeRecords]

abbrev restorationCeiling (current late : Nat) := 2*current + late
abbrev healthRetail (pharmacy located optical : Bool) :=
  pharmacy ∨ (located ∧ optical = false)
abbrev rehabRequest (licensed believes complete signed : Bool) :=
  licensed ∧ believes ∧ complete ∧ signed
abbrev promptEvaluation (eligibleRequest : Prop) (working : Nat) := eligibleRequest ∧ working ≤ 5

--@ 32542 | 两个续证周期的恢复费上限另加迟交费，误把迟交费包入总限额造成的拒付区间精确等于超出部分 | 职业许可系统，失效或届期的恢复，正当迟交费另计，只看总上界，不认定具体实收
theorem restorationFee (renewal late total : Nat) :
    (total ≤ restorationCeiling renewal late ∧ 2*renewal < total) ↔
      2*renewal < total ∧ total - 2*renewal ≤ late := by
  unfold restorationCeiling
  omega

--@ 32532 | 场内设医疗机构的零售店与非药事监管的验光店例外，药事监管药房不因也提供验光而被排除 | 限向公众出售商品的零售分支，药房兼售药品服务，后果仅为本条场所禁售烟草范围
theorem retailCarveout (pharmacy : Bool) :
    (healthRetail pharmacy true false ∧ ¬healthRetail pharmacy true true) ↔
      pharmacy = false := by cases pharmacy <;> decide

--@ 32543 | 合格医护人员完整签署求助申请后委员会五营业日内评估，推荐决定与实际接收分开 | 固定指定委员会覆盖，申请人自认状况影响安全执业，非转介路径，不作任何临床判断
theorem helpRequest (d : Nat) :
    (promptEvaluation (rehabRequest true true true true) d ↔ d ≤ 5) ∧
    ¬promptEvaluation (rehabRequest true true true false) 1 := by simp [promptEvaluation,rehabRequest]

abbrev priorCharacterEvidence (felony unlicensed : Bool) := felony ∨ unlicensed
abbrev archFile (age : Nat) (good highSchool photo fee : Bool) :=
  21 ≤ age ∧ good ∧ highSchool ∧ photo ∧ fee
abbrev education (accredited equivalent review combination : Bool) :=
  accredited ∨ equivalent ∨ review ∨ combination
abbrev examTrack (edu : Prop) (experience passed : Bool) := edu ∧ experience ∧ passed

--@ 32514 32515 32516 9367 9368 | 年龄、品行和申请材料不代替专业资格；教育可走四种证据路径，非认证课程获认等效后仍须通过经验及考试要求 | 2025年11月7日版，直接考试途径，非豁免，其他材料齐，重罪或外州非法执业仅是品行不利证据，可考虑改过
theorem educationRoutes :
    priorCharacterEvidence false true ∧ archFile 21 true true true true ∧
    ¬archFile 20 true true true true ∧ ¬archFile 21 true true false true ∧
    examTrack (education false true false false) true true ∧
    examTrack (education false false false true) true true ∧
    ¬examTrack (education false true false false) false true ∧
    ¬examTrack (education false false true false) true false := by decide

abbrev qualifiedByBoard (verified passed approvedScoring : Bool) :=
  verified ∧ passed ∧ approvedScoring
abbrev mayPractice (card number revoked : Bool) := card ∧ number ∧ revoked = false
abbrev proofCertificate (issued inForce : Bool) := issued ∧ inForce
abbrev renewedPending (beforeExpiry paid pending : Bool) :=
  beforeExpiry ∧ paid ∧ pending

--@ 9364 9369 9370 32522 | 委员会按获准评分核验考试与资格后发证，初次执业须登记卡和编号，生效证书构成初步证据 | 普通考试路线，已核其余资格，无停证，证据非终局，未处理异地转考
theorem practiceStart :
    qualifiedByBoard true true true ∧ ¬qualifiedByBoard true true false ∧
    proofCertificate true true ∧ ¬proofCertificate true false ∧
    ¬mayPractice false true false ∧ mayPractice true true false ∧
    ¬mayPractice true true true := by decide

abbrev overdueReturn (augustDay : Nat) := 1 < augustDay
abbrev reapplyNeeded (afterNotice : Nat) := 60 < afterNotice
abbrev displayDuty (certificate conspicuous : Bool) := certificate → conspicuous = true
abbrev directory (january posted : Bool) := january ∧ posted

--@ 32517 9370 32518 32523 | 八月一日前后续表时点与八月底到期不同，及时缴费申请待发可延续；证书公示义务不能由一月名录替代 | 八月一日含当天，未推断逾提交日而未届满者的续期后果；过期通知后六十日未续须重新注册
theorem renewalMilestones :
    ¬overdueReturn 1 ∧ overdueReturn 2 ∧ renewedPending true true true ∧
    ¬renewedPending true false true ∧ ¬reapplyNeeded 60 ∧ reapplyNeeded 61 ∧
    directory true true ∧ ¬displayDuty true false := by decide

abbrev sealPrerequisites (active author responsible : Bool) := active ∧ (author ∨ responsible)
abbrev improperSeal (allowed author controlled : Bool) := allowed ∧ ¬(author ∨ controlled)
abbrev disciplineNotice (written registered : Bool) (prior : Nat) :=
  written ∧ registered ∧ 10 ≤ prior

--@ 32519 32520 32521 9373 9374 | 建筑师不得转让印章，允许未由本人或负责监督完成的图纸盖章可触发纪律程序，书面指控及挂号通知要提前十日 | 无4.01(5)例外，负责控制含亲自监督常雇下属，听证已安排，未断言自动撤证
theorem sealCharges (n : Nat) :
    sealPrerequisites true false true ∧ ¬sealPrerequisites false true true ∧
    improperSeal true false false ∧ ¬improperSeal true false true ∧
    (disciplineNotice true true n ↔ 10 ≤ n) ∧ ¬disciplineNotice true false 10 := by
  simp [sealPrerequisites,improperSeal,disciplineNotice]

abbrev buildingException (volume : Nat) (oneOrTwo farm : Bool) :=
  volume < 35000 ∨ oneOrTwo ∨ farm
abbrev practiceBar (registered : Bool) (exceptionAllowed : Prop) :=
  registered = false ∧ ¬exceptionAllowed
abbrev misleadingTitle (impliesRegistration registered : Bool) :=
  impliesRegistration ∧ registered = false

--@ 32524 32525 9375 | 新建房屋图纸豁免不要求同时小于三万五千立方英尺且为一两户住宅，职业称谓的误导性另查 | 排除其他例外，按委员会体积法，非实习称谓，单独审查设计行为和暗示个人获注册的标识
theorem buildingVolume (vol : Nat) :
    (practiceBar false (buildingException vol false false) ↔ 35000 ≤ vol) ∧
    ¬practiceBar false (buildingException vol true false) ∧
    ¬practiceBar false (buildingException vol false true) ∧ misleadingTitle true false := by
  simp [practiceBar,buildingException,misleadingTitle]

abbrev finalClassification (badFaith fraud capricious arbitrary : Bool) :=
  ¬(badFaith ∨ fraud ∨ capricious ∨ arbitrary)
abbrev emeritusCandidate (age years : Nat) (retired good relinquished : Bool) :=
  65 ≤ age ∧ 10 ≤ years ∧ retired ∧ good ∧ relinquished
abbrev educationMet (hours : Nat) (emeritus otherWaiver : Bool) :=
  12 ≤ hours ∨ emeritus ∨ otherWaiver
abbrev reinstatementFile (application fee training : Bool) := application ∧ fee ∧ training

--@ 32514 32527 9372 | 退休荣誉证须至少六十五岁、州内十年、原执照已交回等，获证免年度十二学时，复执仍查另定教育要求 | 已书面申领并缴费且其他条件齐，委员会有授予裁量；荣誉持有人不得执业或自称正在执业
theorem retiredArchitect :
    emeritusCandidate 65 10 true true true ∧ ¬emeritusCandidate 64 10 true true true ∧
    ¬emeritusCandidate 70 15 true true false ∧ educationMet 0 true false ∧
    ¬educationMet 11 false false ∧ ¬reinstatementFile true true false ∧
    reinstatementFile true true true := by decide

abbrev enforcePetition (refused boardAsked : Bool) (venue : Prop) :=
  refused ∧ boardAsked ∧ venue
abbrev courtVenue (suffolk resides business : Bool) := suffolk ∨ resides ∨ business
abbrev architectureMax (fine months : Nat) := fine ≤ 500 ∧ months ≤ 3

--@ 32526 32528 32529 | 缔约人认定主要服务属建筑执业的终局性有恶意等例外；拒服委员会决定经请求检察长须在适格县申请，罚金监禁各有上限 | 三个阶段分别核，主管决定合法适当，非终局不推出免罚，处罚限60A至N违规
theorem enforcementRoutes :
    finalClassification false false false false ∧ ¬finalClassification false false true false ∧
    enforcePetition true true (courtVenue false false true) ∧
    ¬enforcePetition true false (courtVenue true true false) ∧
    architectureMax 500 3 ∧ ¬architectureMax 500 4 := by decide

abbrev reliefImmunity (requested approved noFee good excludedFault extended : Bool) (elapsed : Nat) :=
  (requested ∨ approved) ∧ noFee ∧ good ∧ excludedFault = false ∧ (elapsed ≤ 90 ∨ extended)

--@ 32530 | 灾后自愿专业服务仅获批准也可满足公权联系，未延长时九十日届界，重大过失等阻断保护 | 适格主体项目及相信官员履职，灾后日期，州长延长有效性为输入，不改变请求方政府责任
theorem disasterAssistance (d : Nat) :
    (reliefImmunity false true true true false false d ↔ d ≤ 90) ∧
    reliefImmunity true false true true false true 91 ∧
    ¬reliefImmunity true true true true true true 1 := by simp [reliefImmunity]

abbrev landscapeEducation (graduated : Bool) (experience publicYears : Nat) :=
  (graduated ∧ (2 ≤ experience ∨ 2 ≤ publicYears)) ∨ 6 ≤ experience
abbrev examinationYear (applications : Bool) (tests : Nat) :=
  applications → 1 ≤ tests
abbrev landscapeWaiver (registered equivalent reciprocal : Bool) :=
  registered ∧ equivalent ∧ reciprocal

--@ 32094 32095 32097 | 景观建筑申请教育项的六年替代路线不须毕业，指定州职两年加毕业另可满足；互惠免考仍须实质相当 | 其他条件已满足，不以国籍条款判资格；公职限本州指定职称，经验已获认可，无学分抵扣，免考属裁量
theorem landscapeRoutes (y : Nat) :
    (landscapeEducation false y 2 ↔ 6 ≤ y) ∧ landscapeEducation true 0 2 ∧
    ¬examinationYear true 0 ∧ examinationYear true 1 ∧
    landscapeWaiver true true true ∧ ¬landscapeWaiver true true false := by
  simp [landscapeEducation,examinationYear,landscapeWaiver]

abbrev landscapeFine (amount : Nat) := 100 ≤ amount ∧ amount ≤ 500
abbrev titleBar (registered revokedUse : Bool) := registered = false ∨ revokedUse
abbrev sealDiscipline (noticed heard : Bool) (ground : Prop) := noticed ∧ heard ∧ ground

--@ 32093 32096 32099 32100 | 景观证过期通知后逾六十日须重新注册才能再用称谓，使用已撤证书另禁；印章违规处分须通知听证，罚金单独有下限 | 仅标识和印章相关路径，监督限本人对常雇下属负责，刑事罚金为选罚一项
theorem landscapeTitle :
    reapplyNeeded 61 ∧ titleBar false false ∧ titleBar true true ∧
    ¬sealPrerequisites false true false ∧
    sealDiscipline true true (improperSeal true false false) ∧
    ¬sealDiscipline true false (improperSeal true false false) ∧
    landscapeFine 100 ∧ ¬landscapeFine 99 := by decide


/- Individual appraisers and appraisal management companies. -/
abbrev appraisalAssignment (engagedNeutral perceivedNeutral : Bool) :=
  engagedNeutral ∨ perceivedNeutral
abbrev contingentPermitted (assignment : Prop) (resultsBased : Bool) :=
  ¬(assignment ∧ resultsBased)
abbrev contingentDisclosure (report letter certification : Bool) :=
  report ∧ letter ∧ certification

--@ 32223 32245 32246 | 客户要求专项服务却被合理视作独立估价时，按客户意图放行结果酬金恰在第三人观感改变分类时出错，书面披露不治愈 | 受证人有效约定两类工作，合格专项或有费用应在报告显著位置、随函和认证声明均明示，仅讨论本章
theorem perceivedIndependence (engaged perceived : Bool) :
    ((contingentPermitted (appraisalAssignment engaged false) true ∧
      ¬contingentPermitted (appraisalAssignment engaged perceived) true) ↔
      engaged = false ∧ perceived) ∧
    contingentDisclosure true true true ∧ ¬contingentDisclosure true true false := by
  cases engaged <;> cases perceived <;> decide

abbrev ordinaryPrice (broker usual qualifying calledAppraisal : Bool) :=
  broker ∧ usual ∧ qualifying ∧ calledAppraisal = false
abbrev brokerManagementExemption (scope : Prop) (compensatedReferral : Bool) :=
  scope ∧ compensatedReferral = false
abbrev compensationSuit (exempt heldAtOffer : Bool) := exempt = false ∧ heldAtOffer = false

--@ 32224 32388 32249 | 持照经纪人通常挂牌价意见若未称估价可走例外，管理业务转介另收费则失去该豁免；不豁免的估价报酬诉讼要查提出服务时资格 | 固定经纪人身份，首二项仅检查例外；末项另设应取证交易且仅有提出服务这一事实，豁免不推出可胜诉
theorem brokerContexts :
    ordinaryPrice true true true false ∧ ¬ordinaryPrice true true true true ∧
    brokerManagementExemption (ordinaryPrice true true true false) false ∧
    ¬brokerManagementExemption (ordinaryPrice true true true false) true ∧
    compensationSuit false false ∧ ¬compensationSuit true false := by decide

abbrev appraisalFile (approved written fee requested prior : Bool) :=
  approved ∧ written ∧ fee ∧ requested ∧ prior
abbrev federalRoster (roster collected sent : Bool) := roster ∧ collected ∧ sent
abbrev examPrerequisites (education experience : Bool) := education ∧ experience
abbrev appraiserAward (prereqs : Prop) (passedWritten : Bool) := prereqs ∧ passedWritten

--@ 32225 32226 32227 32228 | 规定表格及费用齐全仍须说明申请和曾获类别，联邦名册与附加费的传送不能只做一项 | 有前次执照，普通初办或续办，确有联邦附加费且按年频率，无更频繁要求
theorem appraisalIntake :
    appraisalFile true true true true true ∧ ¬appraisalFile true true true true false ∧
    ¬appraisalFile true true false true true ∧ federalRoster true true true ∧
    ¬federalRoster true true false ∧ ¬federalRoster false true true := by decide

abbrev traineeWork (licensed assistanceOnly : Bool) := licensed ∧ assistanceOnly
abbrev traineeRenew (period : Nat) := 1 ≤ period ∧ period ≤ 4

--@ 32228 32229 32233 32234 | 普通估价师考试前教育与经验均须满足，实习证只可协助且原期后至多四次两年续期 | 原始州证及执照普通路线，1993年前过渡途径排除，无临时认可
theorem apprenticeAppraiser :
    appraiserAward (examPrerequisites true true) true ∧
    ¬appraiserAward (examPrerequisites true false) true ∧
    ¬appraiserAward (examPrerequisites true true) false ∧
    traineeWork true true ∧ ¬traineeWork true false ∧ traineeRenew 4 ∧ ¬traineeRenew 5 := by decide

abbrev nonresidentProcess (consent diligentFailed : Bool) := consent ∧ diligentFailed
abbrev temporaryRecognition (federal temporary registered fee : Bool) :=
  federal ∧ temporary ∧ registered ∧ fee
abbrev normalRecognition (equivalent : Bool) := equivalent = true
abbrev addressPrivate (mailing : Bool) := mailing = false

--@ 32235 32236 32238 | 外州相当资格普通承认与联邦关联临时承认条件有别；非居民送达同意不替代合理寻找，住所兼邮址不享本款不公开 | 外州证有效，临时承认只判183B列项，普通途径仍可另设条件，诉讼在麻州且源自估价活动
theorem nonresident :
    normalRecognition true ∧ ¬temporaryRecognition true true true false ∧
    temporaryRecognition true true true true ∧ ¬temporaryRecognition false true true true ∧
    ¬nonresidentProcess true false ∧ nonresidentProcess true true ∧
    addressPrivate false ∧ ¬addressPrivate true := by decide

abbrev creditRetained (before qualifiedThen : Bool) := before ∧ qualifiedThen
abbrev ordinaryRenewal (priorDays : Nat) (educationSatisfied : Prop) :=
  30 ≤ priorDays ∧ priorDays ≤ 120 ∧ educationSatisfied
abbrev extensionTerm (months : Nat) (granted : Bool) := granted ∧ months ≤ 6

--@ 32237 32241 | 变更前已完成原可计分课程不得因修改丧失学分，普通续证窗口含到期前三十和一百二十日 | 固定旧学分足额且已举证，已缴费，委员会有权给不超过六月展期，展期内满足条件另按原届期次日起
theorem existingCredit (d : Nat) :
    (ordinaryRenewal d (creditRetained true true) ↔ 30 ≤ d ∧ d ≤ 120) ∧
    ¬ordinaryRenewal 30 (creditRetained true false) ∧
    extensionTerm 6 true ∧ ¬extensionTerm 7 true := by
  simp [ordinaryRenewal,creditRetained,extensionTerm]

abbrev individualReport (individual adjacent below firmTitle : Bool) :=
  individual ∧ (adjacent ∨ below) ∧ firmTitle = false
abbrev individualPenalty (repeatOffense : Bool) (fine months : Nat) :=
  fine ≤ 1000 ∧ months ≤ if repeatOffense then 12 else 6

--@ 32239 32240 32248 | 个人可代表公司签署但称谓不得使人误认公司持证，证号可相邻或紧下；无证冒充再犯只提高监禁上限 | 分别核署名和无证犯罪，监禁按整月上限，未把署名瑕疵直接等同犯罪
theorem individualCapacity (months : Nat) :
    individualReport true false true false ∧ ¬individualReport true true false true ∧
    ¬individualReport false true false false ∧
    ((individualPenalty true 1000 months ∧ ¬individualPenalty false 1000 months) ↔
      7 ≤ months ∧ months ≤ 12) := by
  simp [individualReport,individualPenalty]
  omega

abbrev mandatoryInvestigation (written sworn : Bool) := written ∧ sworn
abbrev legalReview (days : Nat) (finalOrder law : Bool) := finalOrder ∧ law ∧ days ≤ 30
abbrev individualRetention (submitted resolution : Nat) (timelyLitigation : Bool) :=
  (if timelyLitigation then resolution else submitted) + 5
abbrev companyRetention (standard extraRequired extraMet : Bool) :=
  standard ∧ (extraRequired → extraMet = true)

--@ 32242 32244 | 宣誓书面投诉触发调查，最终裁定的高院复核限法律问题且三十日内 | 有利害关系者，委员会自发调查和起诉路径另查，复核不重做事实认定
theorem appraisalReview :
    mandatoryInvestigation true true ∧ ¬mandatoryInvestigation true false ∧
    legalReview 30 true true ∧ ¬legalReview 31 true true ∧ ¬legalReview 30 true false := by decide

--@ 32247 32399 | 个人估价记录五年内收到涉诉通知时起点移到终结日，管理公司另按专业标准及额外规章保留 | 假设提交和终结同月日，数字为年份，已核通知及时；未推定公司也只存五年
theorem appraisalRecords (submitted resolution : Nat) :
    individualRetention submitted resolution true - individualRetention submitted resolution false =
      resolution - submitted ∧
    companyRetention true false false ∧ ¬companyRetention true true false := by
  simp [individualRetention,companyRetention] <;> omega

abbrev panelThreshold (ma nationwide states : Nat) :=
  16 ≤ ma ∨ (25 ≤ nationwide ∧ 2 ≤ states)
abbrev managementCompany (servesCreditors home internalOnly : Bool) (panel : Prop) :=
  servesCreditors ∧ home ∧ internalOnly = false ∧ panel
abbrev assuranceDefense (relied written : Bool) := relied ∧ written

--@ 32387 32389 32388 | 十二个月窗口内单州十六人或多州至少二十五人且跨两州即可满足规模支，内部专属部门除外，估价师信赖书面登记保证有独立纪律抗辩 | 合格名册按主管依联邦规则计，服务对象及主要住宅担保事项固定，无其他例外；信赖不使管理公司自动获证
theorem managementPanel (ma total states : Nat) :
    ((managementCompany true true false (panelThreshold ma total states) ∧ ma < 16) ↔
      25 ≤ total ∧ 2 ≤ states ∧ ma < 16) ∧
    managementCompany true true false (panelThreshold 16 16 1) ∧
    ¬managementCompany true true true (panelThreshold 16 16 1) ∧
    assuranceDefense true true ∧ ¬assuranceDefense true false := by
  simp [managementCompany,panelThreshold,assuranceDefense]
  omega

abbrev backgroundOwner (pct : Nat) (officer : Bool) := 10 < pct ∨ officer
abbrev ownershipBar (pct : Nat) (badLicense : Bool) := 0 < pct ∧ badLicense
abbrev noAutomaticBar (unrelated : Bool) := unrelated = true
abbrev permissibleDiscipline (felony recentTransferMisdemeanor : Bool) :=
  felony ∨ recentTransferMisdemeanor

--@ 32390 32398 32401 | 有法定执照瑕疵的股东持股百分之一至十仍可阻断登记，但非高管未触发超一成背景线；无关重罪的裁量处分不等于自动拒登 | 持股按整数百分数，直接或间接，坏证限所列拒销等，重罪为另一个无坏证案例，另查六项因素
theorem ownershipGap (pct : Nat) :
    ((ownershipBar pct true ∧ ¬backgroundOwner pct false) ↔ 1 ≤ pct ∧ pct ≤ 10) ∧
    backgroundOwner 0 true ∧ noAutomaticBar true ∧ permissibleDiscipline true false := by
  simp [ownershipBar,backgroundOwner,noAutomaticBar,permissibleDiscipline]
  omega

abbrev singleContact (count : Nat) := count = 1
abbrev employeeInCharge (license pastRefusal character investigation : Bool) :=
  license ∧ pastRefusal = false ∧ character ∧ investigation
abbrev designations (controllerSigned employeeSigned accepted : Bool) :=
  (controllerSigned ∨ employeeSigned) ∧ accepted
abbrev noRenewal (claim restored : Bool) := claim ∧ restored = false
abbrev newSecurity (bond substituteAccepted : Bool) := bond ∨ substituteAccepted
abbrev changeFee (controller employee : Bool) := controller ∨ employee

--@ 32392 32393 32394 32395 | 一名控制联系人可兼负责人但仍须其独立资格，二者一方签署指定表加接受责任即可满足签署项，变更任一类有费用 | 负责人承担法定管理职责，固定其他表格要求，未计费额或双重收费，违规指定另有停证
theorem sharedOfficer :
    singleContact 1 ∧ ¬singleContact 2 ∧ employeeInCharge true false true true ∧
    ¬employeeInCharge true true true true ∧ designations false true true ∧
    ¬designations true true false ∧ changeFee false true ∧ changeFee true false := by decide

abbrev withheldInfluence (pressure breach deficient : Bool) :=
  pressure ∧ ¬(breach ∨ deficient)
abbrev judicialRelief (application violation : Bool) := application ∧ violation

--@ 32396 32397 32400 | 借扣付酬金施压受违约或履行不合格例外限制，委员会可另请禁令；保证金索赔后未恢复全额不能续登 | 仅285(a)(i)一种方式，禁令假定法院认定违规，刑事程序并存不排除；索赔和续期为独立后续条件
theorem managementRemedies :
    withheldInfluence true false false ∧ ¬withheldInfluence true true false ∧
    ¬withheldInfluence true false true ∧ judicialRelief true true ∧
    newSecurity false true ∧ noRenewal true false ∧ ¬noRenewal true true := by decide


/- Home inspection. Distinguish a trainee from the holder of an
   associate licence and a qualified external applicant. -/
abbrev inspectorScope (units : Nat) (sale paid otherScope trainingHere : Bool) :=
  1 ≤ units ∧ units ≤ 4 ∧ sale ∧ paid ∧ ¬(otherScope ∨ trainingHere)
abbrev associateStage (training direct : Nat) (evidence examEvidence supervisor : Bool) :=
  75 ≤ training ∧ 25 ≤ direct ∧ evidence ∧ examEvidence ∧ supervisor
abbrev inspectorStage (months direct indirect : Nat) :=
  12 ≤ months ∧ 100 ≤ direct + indirect
abbrev crossInspector (valid equal written paid : Bool) :=
  valid ∧ equal ∧ written ∧ paid

--@ 32284 32285 32287 | 有偿售房验屋以一至四户为界；他业本职与现场资格实训不被该款阻却；外州相当资质仍需书面申请与缴费 | 其余列举例外均无，已认定外州标准不低；域外分支不套用本州完整培训路线
theorem inspectorRoutes (n : Nat) :
    (inspectorScope n true true false false ↔ 1 ≤ n ∧ n ≤ 4) ∧
    ¬inspectorScope 4 true true true false ∧ ¬inspectorScope 4 true true false true ∧
    crossInspector true true true true ∧ ¬crossInspector true true false true ∧
    ¬crossInspector true false true true := by simp [inspectorScope,crossInspector]

--@ 32286 32285 10462 10463 10465 10466 | 培训七十五小时与直接在场二十五次先于助理执照，之后满一年且另百次可合并直接和间接监督 | 学历品行费用分科与考试已过；申请签署宣誓、能举证课时及通过考试另计；二十五次不抵后百次
theorem distinctInspections (d i : Nat) :
    associateStage 75 25 true true true ∧ ¬associateStage 74 25 true true true ∧
    ¬associateStage 75 24 true true true ∧ ¬associateStage 75 25 false true true ∧
    ¬associateStage 75 25 true false true ∧ ¬associateStage 75 25 true true false ∧
    ((100 ≤ 25 + d + i ∧ ¬inspectorStage 12 d i) ↔ 75 ≤ d+i ∧ d+i < 100) ∧
    inspectorStage 12 20 80 ∧ ¬inspectorStage 11 20 80 := by
  simp [associateStage,inspectorStage] <;> omega

abbrev traineeCap (mock : Bool) := if mock then 3 else 1
abbrev inspectorBusiness (staff compliance : Bool) := staff ∧ compliance
abbrev inspectorAd (traineeOrAssociate : Bool) (firm : Prop) :=
  firm ∧ traineeOrAssociate = false

--@ 10467 10468 10483 | 一名督导模拟实训可同时带三名，通常仅一名；机构满足负责人和合规条件不足以解除助理本人广告禁令 | 只考察人员数量及这些营业、广告限制，督导为良好有效本州执照持有人，不限定其为雇主
theorem trainingBusiness (n : Nat) :
    (n ≤ traineeCap true ∧ traineeCap false < n ↔ n = 2 ∨ n = 3) ∧
    inspectorBusiness true true ∧ ¬inspectorAd true (inspectorBusiness true true) ∧
    ¬inspectorAd false (inspectorBusiness false true) := by
  simp [traineeCap,inspectorAd,inspectorBusiness] <;> omega

abbrev inspectorEO (coverage notice : Nat) (specific certifiedReturn : Bool) :=
  250000 ≤ coverage ∧ specific ∧ certifiedReturn ∧ 10 ≤ notice
abbrev inspectorFirm (count each total : Nat) (partnership escrow : Bool) :=
  250000 * count ≤ each ∨ 1000000 * count ≤ total ∨ (partnership ∧ escrow)
abbrev entityProofDue (acceptable request : Bool) := acceptable ∧ request

--@ 32288 10456 10449 10451 | 个别受保与机构按人数投保分开，LLP足额指定隔离担保替代不消灭个人保单要求；取消须留十日并按规章寄送，董事会可另索机构证明 | 假定受保人为合同雇员，通知自委员会收到起；机构假定同一三人，LLP用合格托管，未把可要求证明写成自动要求
theorem homeCoverage :
    inspectorEO 250000 10 true true ∧ ¬inspectorEO 250000 9 true true ∧
    ¬inspectorEO 250000 10 true false ∧ ¬inspectorEO 250000 10 false true ∧
    ¬inspectorFirm 3 250000 250000 false false ∧ inspectorFirm 3 750000 0 false false ∧
    inspectorFirm 3 0 3000000 false false ∧ inspectorFirm 3 0 0 true true ∧
    ¬inspectorFirm 3 0 0 false true ∧ entityProofDue true true ∧ ¬entityProofDue true false := by decide

abbrev inspectorFees (newApps fee full late : Nat) (postLate : Bool) :=
  newApps*fee + full + if postLate then late else 0
abbrev refundAllowed (licenseOrApp : Bool) := licenseOrApp = false
abbrev writtenChanges (d : Nat) (written : Bool) := written ∧ d ≤ 30

--@ 10457 10458 10459 10460 10461 | 两次新申请各收费，期间内许可费不折算，逾期邮戳另加滞纳费；申请与许可不退款，地址变更三十日书面通知独立 | 示例汇总两申请、一笔全额许可、一次续展的迟付附加额，未含续展底费；未论其他退款项目
theorem inspectorFeeLedger (fee full late : Nat) :
    inspectorFees 2 fee full late true - inspectorFees 1 fee full late false = fee + late ∧
    ¬refundAllowed true ∧ writtenChanges 30 true ∧ ¬writtenChanges 31 true ∧
    ¬writtenChanges 30 false := by
  simp [inspectorFees,refundAllowed,writtenChanges] <;> omega

abbrev lateInspector (years : Nat) (currentFee late ceStatement proof : Bool) :=
  years ≤ 2 ∧ currentFee ∧ late ∧ ceStatement ∧ proof
abbrev reinstatementTerms (discipline consent order : Bool) :=
  discipline ∧ (consent ∨ order)
abbrev ceWaiver (hardship form approved : Bool) (applications years : Nat) :=
  hardship ∧ form ∧ approved ∧ applications ≤ 3 ∧ years ≤ 1
abbrev ceInterim (days : Nat) (request permission : Bool) := days ≤ 21 ∧ request ∧ permission

--@ 10454 10455 10470 10471 10472 | 两年内补期须费用、教育证明与保险，纪律恢复可按特定同意或决定；困难豁免至多一年可连续申请三次，教育上诉不自动准许执业 | 整周年，超过两年另走裁量，已过期者不因申请复权；教育证明含续期宣誓，上诉信自收决定起，未推定连续第四次权利
theorem inspectorRelicensing :
    lateInspector 2 true true true true ∧ ¬lateInspector 3 true true true true ∧
    ¬lateInspector 2 true true false true ∧ ¬lateInspector 2 true true true false ∧
    reinstatementTerms true true false ∧ ¬reinstatementTerms false true true ∧
    ceWaiver true true true 3 1 ∧ ¬ceWaiver true true true 3 2 ∧
    ceInterim 21 true true ∧ ¬ceInterim 22 true true ∧ ¬ceInterim 20 true false := by decide

abbrev schoolRecognition (approved relates : Bool) := approved ∧ relates
abbrev divisibleCourse (first second : Nat) :=
  6 < first + second ∧ first < 6 ∧ second < 6

--@ 10473 10474 | 认可学校相关课程免另申提供者身份，单段超六小时受限，分成两段各不足六小时才入此项裁量 | 整小时，比较七至十小时范围，不把可批准视为实际批准
theorem providerLimits (first second : Nat) (h : divisibleCourse first second) :
    first + second ≤ 10 ∧ divisibleCourse 5 5 ∧ ¬divisibleCourse 6 4 ∧
    schoolRecognition true true ∧ ¬schoolRecognition true false := by
  simp [divisibleCourse,schoolRecognition] at *
  omega

abbrev accessProvided (safe light : Bool) := safe ∧ light
abbrev roofReport (visible drainage methods hazards leaks : Bool) :=
  visible → drainage ∧ methods ∧ hazards ∧ leaks
abbrev reportDistribution (contractOther written clientOnly : Bool) :=
  (contractOther → written = true) ∧ clientOnly
abbrev minimumInspection (drainage lifeGiven lifeRequired : Bool) :=
  drainage ∧ (lifeRequired → lifeGiven = true)
abbrev estimateStatus (market repairs : Bool) := ¬(market ∨ repairs)

--@ 10475 10476 10477 10478 10479 10480 | 委托人供安全通道与照明，可见屋面报告须涵盖外露排水、观察方法、危险及漏水迹象；合同授权不等于报告转送，预期寿命免报与估价禁报有别 | 固定有漏水与危险，不作全面技术检查；寿命是否列入不改变此最低项目测试，市场值及此项维修价均不得给出
theorem roofContents (lifeGiven : Bool) :
    accessProvided true true ∧ ¬accessProvided true false ∧
    roofReport true true true true true ∧ ¬roofReport true true false true true ∧
    reportDistribution true true true ∧ ¬reportDistribution true true false ∧
    minimumInspection true lifeGiven false ∧ ¬minimumInspection false lifeGiven false ∧
    estimateStatus false false ∧
    ¬estimateStatus false true ∧ ¬estimateStatus true false := by cases lifeGiven <;> decide

abbrev mayShowCause (merit request response sufficientGround : Bool) :=
  (merit ∧ request ∧ response = false) ∨ sufficientGround
abbrev adequateReply (written timely substance : Bool) := written ∧ timely ∧ substance
abbrev homeInquiry (anonymous elect deemedNecessary : Bool) :=
  (anonymous = false ∨ elect) ∧ deemedNecessary
abbrev conferenceOption (started : Bool) := started = false

--@ 10486 10487 10488 10489 10490 | 匿名调查可选择，审阅书面投诉后实施必要查询；经请求未答与有理由确信可处分违法是两条独立处理路径，调查会议止于正式听证前 | 仅书面、及时、针对实质方算合规答复；脱漏不当然等同完全不答，启动选项含说明理由或和解，非直接处分
theorem homeInvestigation :
    homeInquiry false false true ∧ ¬homeInquiry true false true ∧ homeInquiry true true true ∧
    adequateReply true true true ∧ ¬adequateReply true false true ∧
    mayShowCause true true false false ∧ mayShowCause false false true true ∧
    ¬mayShowCause true false false false ∧ conferenceOption false ∧ ¬conferenceOption true := by decide

abbrev insurerNotification (claim excess : Nat) := excess < claim
abbrev homePenalty (duty : Prop) (notified hearing majority : Bool) (dollars : Nat) :=
  duty ∧ notified = false ∧ hearing ∧ majority ∧ dollars ≤ 1000
abbrev reviewFile (rules801 final route recordOnly : Bool) :=
  rules801 ∧ final ∧ route ∧ recordOnly

--@ 32288 32289 10482 10446 10448 | 诉请严格高于免赔额才触发及时通知，漏报在听证及多数认定后可入每项一千美元行政罚；正式终局复核看行政记录 | 具管辖权法院起诉，固定未报，仅单项§225违规；801 CMR 1裁判程序，保留10.03的30A或§64转引，不裁断§226特别法庭与§64的关系
theorem homeEnforcement (q ded : Nat) :
    (homePenalty (insurerNotification q ded) false true true 1000 ↔ ded < q) ∧
    ¬homePenalty (insurerNotification q ded) false true true 1001 ∧
    ¬homePenalty (insurerNotification q ded) false false true 500 ∧
    reviewFile true true true true ∧ ¬reviewFile true false true true ∧
    ¬reviewFile false true true true ∧ ¬reviewFile true true true false := by
  simp [homePenalty,insurerNotification,reviewFile]


/- Sheet metal. Employer counts and simultaneous supervision differ. -/
abbrev apprentice (age : Nat) (filed paid licensed supervised : Bool) :=
  16 ≤ age ∧ filed ∧ paid ∧ licensed ∧ supervised
abbrev fullSupervision (a b : Nat) := a ≤ 1 ∧ b ≤ 1
abbrev schoolTraining (recognized instructor approved coordinated : Bool) :=
  recognized ∧ instructor ∧ approved ∧ coordinated
abbrev workerAd (license designation number : Bool) := license ∧ designation ∧ number

--@ 32301 32302 32338 | 普通钣金学徒至少十六岁且开工前申报缴费持证，每位直接督导一人，雇两人可分配给两督导；职校合作另有批准通道 | 两督导分别为师傅和其所雇熟练工，列明执业广告称谓与号码，学校训练抵扣仍属裁量
theorem apprenticeSlots (a b : Nat) (h : a + b = 2) :
    (fullSupervision a b ↔ a = 1 ∧ b = 1) ∧
    apprentice 16 true true true true ∧ ¬apprentice 15 true true true true ∧
    ¬apprentice 16 true true false true ∧ schoolTraining true true true true ∧
    ¬schoolTraining true true false true ∧ ¬workerAd true true false := by
  simp [fullSupervision,apprentice,schoolTraining,workerAd] <;> omega

abbrev nonExamSheet (licensed equivalent reciprocal granted : Bool) :=
  licensed ∧ equivalent ∧ reciprocal ∧ granted
abbrev examTrackSheet (journey master : Bool) (outside : Prop) := (journey ∨ master) ∧ ¬outside
abbrev convictionInquiry (noContest routine : Bool) := noContest ∧ routine = false
abbrev ceaseOption (notice opportunity finding : Bool) := notice ∧ opportunity ∧ finding

--@ 32337 32339 10579 32342 | 他辖区等值登记不充分，还要互惠且获准才能绕过实务考试；非普通交通案件不抗辩可引起品行审查，停止令须另有程序与认定 | 已缴费申请，非军人，无补课；仅选不抗辩一项，未直接推断不适任，停止令仅限执照人不当执业
theorem sheetAdmission :
    examTrackSheet true false (nonExamSheet true true false true) ∧
    examTrackSheet false true (nonExamSheet true true true false) ∧
    ¬examTrackSheet true false (nonExamSheet true true true true) ∧
    convictionInquiry true false ∧ ¬convictionInquiry true true ∧
    ¬ceaseOption true false true ∧ ceaseOption true true true := by decide

abbrev entityMaster (llc partnership officer manager allPartners : Bool) :=
  if llc then manager else if partnership then allPartners else officer
abbrev responsibleSheet (entity workers competent designated : Bool) :=
  entity ∧ workers ∧ competent ∧ designated
abbrev tradeName (onFile changed approved : Bool) := onFile ∧ (changed → approved = true)

--@ 32303 10593 10585 10594 | 公司、LLC与合伙的师傅身份条件不同，责任师傅须确保工人有证且胜任；商号须已备案，改名要批准 | 仅州内公司、LLC和合伙三型，已核发企业执照，不处理法律结构变更，选择超胜任范围的合同
theorem firmTypes :
    entityMaster false false true false false ∧ ¬entityMaster true false true false false ∧
    entityMaster true false false true false ∧ ¬entityMaster false true true true false ∧
    ¬responsibleSheet true true false true ∧ ¬responsibleSheet true false true true ∧
    tradeName true true true ∧ ¬tradeName true true false ∧ ¬tradeName false false true := by decide

abbrev reissueSheet (business : Bool) (months : Nat) :=
  (if business then 48 else 24) < months
abbrev renewIndividual (prior fee education : Bool) := prior ∧ fee ∧ education
abbrev educationRule (adopted completed : Bool) := adopted → completed = true
abbrev petitionSheet (contrary business byCraftsman inWriting : Bool) :=
  contrary = false ∧ inWriting ∧ business = byCraftsman

--@ 32341 10577 10591 10578 10592 | 实施继续教育规则后个人续期须满足；逾两年至四年间个人须重新申领，企业仍有补费路径；纪律恢复默认书面申请主体不同 | 月数为同日整月，无酌免、域外替代；企业中段补历次、当期及一次迟费，纪律另依文件，申请人限个人本人或责任师傅
theorem sheetRenewalSplit (m : Nat) :
    ((reissueSheet false m ∧ ¬reissueSheet true m) ↔ 25 ≤ m ∧ m ≤ 48) ∧
    educationRule false false ∧ ¬educationRule true false ∧ ¬renewIndividual true true false ∧
    petitionSheet false true true true ∧ petitionSheet false false false true ∧
    ¬petitionSheet false true false true ∧ ¬petitionSheet false false false false := by
  simp [reissueSheet,educationRule,renewIndividual,petitionSheet] <;> omega

abbrev sheetTrust (application biennial civil : Nat) := application + biennial + civil
abbrev sheetLate (received due : Nat) := due < received
abbrev sheetRefundable (licenseOrApplication : Bool) := licenseOrApplication = false
abbrev communicationSheet (d : Nat) (special : Option Nat) := d ≤ special.getD 30

--@ 32340 32358 10581 10582 10583 10580 | 两年续期费按秘书逐年定额，申请、许可与本组民事行政罚转专项；迟费看收讫日期，通信三十日默认可另定 | 使用当年§3B的续费值，不退申请与许可费，不归类迟费去向；比较按时寄出但逾期收讫，变更通知另按三十日
theorem sheetReceipts (posted due received app fee fine : Nat) (h : posted ≤ due) :
    (sheetLate received due ∧ ¬sheetLate posted due ↔ due < received) ∧
    sheetTrust app fee fine - (app+fee) = fine ∧ ¬sheetRefundable true ∧
    communicationSheet 30 none ∧ ¬communicationSheet 31 none ∧
    communicationSheet 31 (some 45) := by
  simp [sheetLate,sheetTrust,sheetRefundable,communicationSheet] <;> omega

abbrev sheetPermitProof (operations equiv bond : Bool) := operations ∨ equiv ∨ bond
abbrev sheetNotice (violation resolved : Bool) := violation ∧ resolved = false
abbrev sheetFine (n : Nat) := 100 ≤ n ∧ n ≤ 1000
abbrev permitOffence (installed permitFirst : Bool) := installed ∧ permitFirst = false
abbrev challengeSheet (d : Nat) (written : Bool) := written ∧ d ≤ 10

--@ 32343 32344 32345 32346 | 冒名执业与未先办施工证分属不同罚则，保单、相当赔偿或担保可择一，未纠正的违规须通报；解释裁定十日书面申诉 | 一般地方工程，保险含完工责任，§249罚额另定，未套用§246数额；地方执法不阻却委员会权限
theorem sheetPermits :
    sheetPermitProof false false true ∧ sheetPermitProof false true false ∧
    ¬sheetPermitProof false false false ∧ permitOffence true false ∧
    sheetNotice true false ∧ ¬sheetNotice true true ∧ challengeSheet 10 true ∧
    ¬challengeSheet 11 true ∧ sheetFine 100 ∧ ¬sheetFine 99 ∧ sheetFine 1000 ∧ ¬sheetFine 1001 := by decide

abbrev statePlans (owned independentAuthority : Bool) := owned ∨ independentAuthority
abbrev localRouting (federal stateOwnedUsedConstructed : Bool) :=
  federal = false ∧ stateOwnedUsedConstructed = false
abbrev sheetStandards (repair removal installed : Bool) := repair ∨ removal ∨ installed
abbrev mechanicalSource (adoptedEdition namedEdition : Nat) := adoptedEdition = namedEdition

--@ 32359 10596 10587 10588 | 州有和法定独立公营机构工程图需报批，州有建筑不走普通地方许可；拆除、修理同受安装规章约束，机械规范按州采用版 | 仅州有、普通私有、联邦所有三个无重叠例；不推独立机构必属某许可机关；版本号为符号参数，未采用最新版推定
theorem publicProjects (adopted : Nat) :
    statePlans false true ∧ statePlans true false ∧ ¬statePlans false false ∧
    ¬localRouting false true ∧ ¬localRouting true false ∧ localRouting false false ∧
    sheetStandards true false false ∧ sheetStandards false true false ∧
    mechanicalSource adopted adopted ∧ ¬mechanicalSource adopted (adopted+1) := by
  simp [statePlans,localRouting,sheetStandards,mechanicalSource]


/- Electricians. Examination paths, credit and proof of experience. -/
abbrev examB (years work systems hours : Nat) :=
  4 ≤ years ∧ 8000 ≤ work + min 4000 systems ∧ 600 ≤ hours
abbrev examD (years work electrical modules : Nat) :=
  2 ≤ years ∧ 4000 ≤ work + min 2000 electrical ∧ 300 ≤ modules * 75
abbrev classC (licensedMonths classHours : Nat) (law objectives : Bool) :=
  12 ≤ licensedMonths ∧ 75 ≤ classHours ∧ law ∧ objectives
abbrev classA (classHours : Nat) (law objectives : Bool) := 150 ≤ classHours ∧ law ∧ objectives

--@ 9542 9543 9572 | 互抵工时有向且有上限，B类四年八千工时、D类两年四千工时，D类四个七十五课时模块不能以额外工时替代 | 假定认可到上限，跨项经验分满两年或一年，本业与总年限满足，直接监督、学历、课程与时效另核
theorem electricCredit (s e : Nat) (hs : 4000 ≤ s) (he : 2000 ≤ e) :
    examB 4 4000 s 600 ∧ ¬examB 4 3999 s 600 ∧ ¬examB 3 4000 s 600 ∧
    examD 2 2000 e 4 ∧ ¬examD 2 1999 e 4 ∧ ¬examD 2 5000 e 3 := by
  simp [examB,examD,Nat.min_eq_left hs,Nat.min_eq_left he]

--@ 9541 9571 9573 | C类承包人须具本州系统技师实务满一年，七十五课时并包括许可法等目标；同等课时尚不足A类教育门槛 | 持证期间实际从业、有证明、未重大中断；只比较A类基础教育，无额外要求，不推断其他准考条件
theorem contractorEducation (h : Nat) :
    (classC 12 h true true ∧ ¬classA h true true ↔ 75 ≤ h ∧ h < 150) ∧
    ¬classC 11 150 true true ∧ ¬classC 12 75 false true ∧ ¬classA 150 true false := by
  simp [classC,classA]

abbrev agedEducation (programAge mce : Nat) (currentCode : Bool) :=
  programAge < 20 ∧ 15 ≤ mce ∧ currentCode
abbrev duplicateObjective (repeatUnit writtenBefore hardship waived : Bool) :=
  repeatUnit = false ∨ (writtenBefore ∧ hardship ∧ waived)
abbrev initialProvider (submitted advertised : Nat) := submitted < advertised

--@ 9544 9545 9569 | 从开课算二十年即失效，另需现行规范继续教育十五小时；重复目标须预先申请困难豁免，提供者应在首发广告前送审 | 假定获准才重复计分，申请书和提供者材料其余齐，未论批准时间；不把开课日改成结课日
theorem electricalStartClock (startAge finishAge : Nat) :
    ((agedEducation finishAge 15 true ∧ ¬agedEducation startAge 15 true) ↔
      finishAge < 20 ∧ 20 ≤ startAge) ∧
    ¬agedEducation 10 14 true ∧ ¬agedEducation 10 15 false ∧
    duplicateObjective true true true true ∧ ¬duplicateObjective true false true true ∧
    initialProvider 7 8 ∧ ¬initialProvider 8 8 := by simp [agedEducation,duplicateObjective,initialProvider]

abbrev electricOverseas (englishCertificate employerCertified petitionEd petitionWork : Bool) :=
  englishCertificate ∧ employerCertified ∧ petitionEd ∧ petitionWork
abbrev nonReciprocalExam (months : Nat) (examLicense active equivalent : Bool) :=
  12 ≤ months ∧ examLicense ∧ active ∧ equivalent
abbrev noExamFile (notarized paid sealed priorExam priorGrant : Bool) :=
  notarized ∧ paid ∧ sealed ∧ ¬(priorExam ∧ priorGrant)

--@ 9546 9547 9548 9559 | 境外教育与工时分别请求审核，非互惠州考试执照满一年走考试申请；免试另须公证、缴费及盖章证明，曾经本会考取且获证者排除 | 13.09完整标题据PDF第5页；境外申请限定两者均在国外取得；15.02入口另行成立，未将普通外州认定为免试
theorem electricalRecognition :
    electricOverseas true true true true ∧ ¬electricOverseas true false true true ∧
    ¬electricOverseas true true false true ∧ nonReciprocalExam 12 true true true ∧
    ¬nonReciprocalExam 11 true true true ∧ ¬nonReciprocalExam 12 true false true ∧
    noExamFile true true true true false ∧ ¬noExamFile true true true true true ∧
    ¬noExamFile true true false false false := by decide

abbrev militaryPacket (discharge detailedLetter : Bool) := discharge ∧ detailedLetter
abbrev shipCeiling (work education : Nat) := work ≤ 2000 ∧ education ≤ 150
abbrev baseCeiling (required work education : Nat) :=
  2 * work ≤ required ∧ work ≤ 4000 ∧ education ≤ 300

--@ 9549 9550 9551 | 军中经历要退役分项及军方说明；船上电工与基地受督工时可抵上限不同，后者仍受一半与四千双限 | 退伍军人且两种材料其余齐，基地实际抵扣不逾两年，假定可抵上限，非自动授予
theorem militaryCredits (hours : Nat) :
    ((baseCeiling 8000 hours 150 ∧ ¬shipCeiling hours 150) ↔ 2001 ≤ hours ∧ hours ≤ 4000) ∧
    ¬baseCeiling 4000 2001 300 ∧ ¬shipCeiling 2000 151 ∧
    militaryPacket true true ∧ ¬militaryPacket true false := by
  simp [baseCeiling,shipCeiling,militaryPacket] <;> omega

abbrev testApplication (complete legible paid : Bool) (ageMonths : Nat) :=
  complete ∧ legible ∧ paid ∧ ageMonths ≤ 12
abbrev reviewPhase (score request reviewed challenge : Nat) :=
  score ≤ request ∧ request ≤ score+30 ∧ request ≤ reviewed ∧ reviewed ≤ challenge ∧ challenge ≤ reviewed+30

--@ 9555 9557 | 考试申请获批后有效期至多一年；查卷请求和题目申诉各三十日，第二段从实际查卷而非成绩报告起算 | 按整月检查上限，超期重新提交申请、教育与工时材料；考生不及格，按公告书面申请、付费、获准独自查卷；未设查卷必须发生在第一段内
theorem twoExamPeriods (s lag : Nat) :
    reviewPhase s (s+30) (s+30+lag) (s+60+lag) ∧
    ¬reviewPhase s (s+31) (s+31) (s+31) ∧ ¬reviewPhase s s (s+lag) (s+lag+31) ∧
    s+30 < s+60+lag ∧ ¬testApplication true true true 13 ∧
    ¬testApplication true false true 6 := by simp [reviewPhase,testApplication] <;> omega

abbrev entityNeedsLicence (realName certificateCompliant : Bool) :=
  ¬(realName ∨ certificateCompliant)
abbrev corporateFile (qualifying certified articles bylaws : Bool) :=
  qualifying ∧ certified ∧ articles ∧ bylaws
abbrev noncorporateFile (limited qualifying agreement allSign : Bool) :=
  qualifying ∧ agreement ∧ (limited ∨ allSign)

--@ 9552 9553 9554 9562 | 符合条件的实名和商号经营排除在实体定义外；公司需认证人员名单及组织文件，普通合伙协议要求全员签署，LLC与LLP按专用表 | 2017过渡后，假定有A或C类负责人的申请信、缴费及其余资料；有限责任形式只比较13.15列项，不推免除其他签名
theorem electricalEntity :
    entityNeedsLicence false false ∧ ¬entityNeedsLicence true false ∧ ¬entityNeedsLicence false true ∧
    corporateFile true true true true ∧ ¬corporateFile true false true true ∧
    ¬noncorporateFile false true true false ∧ noncorporateFile true true true false ∧
    ¬noncorporateFile true true false true := by decide

abbrev electricianFirm (count perClaim total : Nat) :=
  50000 * count ≤ perClaim ∨ 150000 * count ≤ total
abbrev officerCheck (officer partner request : Bool) := (officer ∨ partner) ∧ request

--@ 9574 9576 | 电工资质实体保险有每人五万单赔或十五万累计两途；初次、续期之外也可要求负责人核实 | 正人数，普通LLC或未另行担保LLP，仅保额，不把23.03自指自行校订为23.01；核实主体仅LLC高管或LLP合伙人
theorem electricalMultiplier (count : Nat) (h : count > 0) :
    electricianFirm count (50000*count) 0 ∧ electricianFirm count 0 (150000*count) ∧
    ¬electricianFirm count (50000*count-1) (150000*count-1) ∧
    officerCheck false true true ∧ ¬officerCheck false false true ∧ ¬officerCheck true false false := by
  simp [electricianFirm,officerCheck] <;> omega

abbrev individualRenew (ce signed fee : Bool) := ce ∧ signed ∧ fee
abbrev duplicateCard (lost destroyed proof form fee : Bool) := (lost ∨ destroyed) ∧ proof ∧ form ∧ fee
abbrev standingRecord (requested fee : Bool) := requested ∧ fee
abbrev returnCard (suspended revoked currentLooking exceptionOrder : Bool) :=
  (suspended ∨ revoked) ∧ currentLooking ∧ exceptionOrder = false

--@ 9560 9563 9564 9565 | 个人正常续期、补卡和出具状态记录要件不同；证件未显示到期但已吊销或停证者一般须交回 | 非现役，正常续展材料与期限其余齐；交回受同意协议或终局命令例外限制，不可转让
theorem cardAndStatus :
    ¬individualRenew false true true ∧ standingRecord true true ∧
    ¬duplicateCard false false true true true ∧ duplicateCard false true true true true ∧
    returnCard false true true false ∧ returnCard true false true false ∧
    ¬returnCard true false true true ∧ ¬returnCard true false false false := by decide


/- Professional engineering and surveying. -/
abbrev enforceOrder (disobeyed boardAsks : Bool) := disobeyed ∧ boardAsks
abbrev enforceablePart (afterHearing legal proper : Bool) := afterHearing ∧ legal ∧ proper
abbrev ruleEmergency (necessity contrary : Bool) := necessity ∧ contrary
abbrev outsideModification (applies authority : Bool) := applies ∧ authority = false
abbrev stillApplies (invalidItself otherInvalid separable onlyPolicy : Bool) :=
  invalidItself = false ∧ (otherInvalid → separable = true) ∧ onlyPolicy = false

--@ 32604 10072 10075 10077 10079 | 他机关无授权不得变更，有急迫必要且通常程序违反公共利益方有紧急程序；一项失效不当然及余项；请求强制执行须区分有效部分 | 假设可分，政策本身无完整法效；§81E项下合法适当作成命令受拒方应委员会请求提起，法院听审后只执行合法部分
theorem rulesAndOrders (invalidOther : Bool) :
    stillApplies false invalidOther true false ∧ ¬stillApplies true invalidOther true false ∧
    ¬stillApplies false invalidOther true true ∧
    outsideModification true false ∧ ¬outsideModification true true ∧
    ruleEmergency true true ∧ ¬ruleEmergency true false ∧
    enforceOrder true true ∧ ¬enforceOrder true false ∧
    enforceablePart true true true ∧ ¬enforceablePart true false true := by
  cases invalidOther <;> decide

abbrev petitionRoute (signed address textProvided : Bool) := signed ∧ address ∧ textProvided
abbrev adviceRoute (signed address issue : Bool) := signed ∧ address ∧ issue
abbrev mandatoryConsideration (petition : Prop) (writtenMember : Bool) := petition ∨ writtenMember
abbrev rosterPublication (registered : Bool) (month : Nat) (website : Bool) :=
  registered ∧ month = 7 ∧ website
abbrev applicationRecord (applied : Bool) (examField resultField : Bool) :=
  applied ∧ examField ∧ resultField

--@ 10074 10076 32607 32608 | 咨询说明适用问题即可，修规请愿须给拟议文本；委员书面建议也须考虑，注册申请簿含被拒者而七月网站名册仅登已注册者 | 咨询和请愿均书面签名有地址、交付正确，不要求附证；名册七月指编制月，无另设上线日
theorem boardDocuments :
    adviceRoute true true true ∧ ¬petitionRoute true true false ∧
    mandatoryConsideration (petitionRoute true true false) true ∧
    applicationRecord true true true ∧ ¬rosterPublication false 7 true ∧
    rosterPublication true 7 true ∧ ¬rosterPublication true 8 true := by decide

abbrev receiptDuty (amount remitted : Nat) (bond : Bool) := amount = remitted ∧ bond
abbrev necessaryAssistance (necessary : Bool) := necessary = true
abbrev paidEligible (fee judgment : Bool) := fee ∧ judgment

--@ 32605 32606 32612 | 聘用必要文员的裁量不准秘书抵销所收款，秘书另需担保；委员会认定合格仍以缴费为发证条件 | 款项已收且正数抵扣，担保按要求足额；不裁断支出预算
theorem boardReceipts (amount offset : Nat) (h : 0 < offset) (ha : offset ≤ amount) :
    necessaryAssistance true ∧ ¬receiptDuty amount (amount-offset) true ∧
    receiptDuty amount amount true ∧ ¬receiptDuty amount amount false ∧
    paidEligible true true ∧ ¬paidEligible false true := by
  simp [necessaryAssistance,receiptDuty,paidEligible] <;> omega

abbrev referencesPE (all personal : Nat) (oath : Bool) := 5 ≤ all ∧ 3 ≤ personal ∧ oath
abbrev formsPE (fields paid evidence : Bool) := fields ∧ paid ∧ evidence
abbrev meritsDenial (file : Prop) (unqualified votes : Bool) := file ∧ unqualified ∧ votes
abbrev questionnaireNotice (m : Nat) := 3 < m
abbrev questionnaireReject (m : Nat) := 6 < m

--@ 32610 10082 10086 | 五名推荐人中至少三名同业知情，缺件退回不等于资格否决；问卷满三个月仍无要通知，六个月仍无须拒收 | m为未收到持续至该整月日，取超过门槛的无争议区间，问卷迟交与实体否决分开；无其他缺件，否决须多数
theorem engineeringFile (m : Nat) :
    ((questionnaireNotice m ∧ ¬questionnaireReject m) ↔ 4 ≤ m ∧ m ≤ 6) ∧
    referencesPE 5 3 true ∧ ¬referencesPE 8 2 true ∧ ¬referencesPE 4 4 true ∧
    ¬meritsDenial (formsPE false true true) true true ∧
    meritsDenial (formsPE true true true) true true := by
  simp [questionnaireNotice,questionnaireReject,referencesPE,meritsDenial,formsPE] <;> omega

abbrev classBYears (postgraduates : Nat) := max 3 (4-postgraduates)
abbrev peYears (atFiling postgraduates : Nat) (approvedGrade : Bool) :=
  approvedGrade ∧ classBYears postgraduates ≤ atFiling
abbrev fundamentals (passed exceptionE : Bool) := passed ∨ exceptionE
abbrev advancedExam (knowledge : Prop) (other : Bool) := knowledge ∧ other

--@ 32609 10083 10084 10080 10085 | 获认可四年制工程路线通常再四年合格经验，研究生折抵即便多项也不得低于三年，按申请时认定；基础考试先行另有(e)例外 | 仅(b)路径获准使用符合条件的毕业项目，无其他抵扣；(e)仅作独立先考例外；未将申请后工作计入
theorem engineeringCredit (n : Nat) (h : 0 < n) :
    classBYears n = 3 ∧ ¬peYears 2 n true ∧ peYears 3 n true ∧
    ¬peYears 3 0 true ∧ ¬peYears 4 0 false ∧
    ¬advancedExam (fundamentals false false) true ∧ advancedExam (fundamentals false true) true := by
  simp [classBYears,peYears,fundamentals,advancedExam] <;> omega

abbrev retestFirst (m : Nat) (application paid : Bool) := 6 ≤ m ∧ application ∧ paid
abbrev engineerTraining (fe approvedB unapprovedC : Bool) (years : Nat) :=
  fe ∧ (approvedB ∨ (unapprovedC ∧ 4 ≤ years))
abbrev surveyTrainingB (fs : Bool) (combined responsible : Nat) :=
  fs ∧ 2 ≤ combined ∧ 1 ≤ responsible
abbrev newBranch (application current exam : Bool) := application ∧ current ∧ exam

--@ 32611 10089 10087 | 初次失利满六个月申请缴费可复考；基础考试通过后的培训证依学历路径区分，测量(b)另需两年含一年负责，增注分支仍要申请和考试 | 分开比较三种程序，培训证不是注册前提；测量为直接监督的办公室及现场经验，无豁免
theorem trainingCertificates :
    retestFirst 6 true true ∧ ¬retestFirst 5 true true ∧
    engineerTraining true true false 0 ∧ ¬engineerTraining true false true 3 ∧
    engineerTraining true false true 4 ∧ surveyTrainingB true 2 1 ∧ ¬surveyTrainingB true 3 0 ∧
    ¬newBranch true true false ∧ newBranch true true true := by decide

abbrev statuteShort (total : Nat) (nonresident noOffice qualified : Bool) :=
  nonresident ∧ noOffice ∧ qualified ∧ total ≤ 30
abbrev statuteLong (total : Nat) (outsider applied paid pending : Bool) :=
  30 < total ∧ outsider ∧ applied ∧ paid ∧ pending
abbrev permitSpan (continuous : Nat) (completePending : Bool) :=
  continuous ≤ 30 ∨ completePending
abbrev surveyPermitFile (everHere passed surveyor oral jurisprudence : Bool) :=
  everHere = false ∧ passed ∧ (surveyor → oral ∧ jurisprudence)

--@ 32617 10088 | 同年两段各不足三十日仍可能越过§81R(b)累计线；(c)另要求申请、缴费且审查中；临时许可连续期间与申请条件分开 | 非居民无本州营业所，原辖区合格标准不低，其余互认条件齐；只比较时间测试，不断言分段可重复获证或新居民当然获准
theorem temporarySpans (first second : Nat) (hf : first ≤ 30) (hs : second ≤ 30) :
    permitSpan first false ∧ permitSpan second false ∧
    (¬statuteShort (first+second) true true true ↔ 30 < first+second) ∧
    statuteLong 31 true true true true ∧ ¬statuteLong 31 true true false true ∧
    ¬permitSpan 31 false ∧ permitSpan 31 true ∧
    surveyPermitFile false true false false false ∧ ¬surveyPermitFile false true true true false ∧
    ¬surveyPermitFile true true true true true := by
  simp [permitSpan,statuteShort,statuteLong,surveyPermitFile,hf,hs]

abbrev civilSurvey (civil incidental fixed boundaryOrRelative : Bool) :=
  civil ∧ incidental ∧ fixed ∧ boundaryOrRelative = false
abbrev surveyingUnits (metre surveyFoot : Bool) := metre ∨ surveyFoot
abbrev otherStandardDue (applicable conflicts : Bool) := applicable ∧ conflicts = false

--@ 32603 10090 10099 | 土木工程师可附带定位固定工程，若相对产权线描绘则需确定界线，不再入例外；测量成果单位及补充标准另受限制 | 未另持测量资格；单位为米或US Survey Foot，补充标准仅在不抵触范围适用
theorem lineDetermination :
    civilSurvey true true true false ∧ ¬civilSurvey true true true true ∧
    ¬civilSurvey false true true false ∧ surveyingUnits true false ∧ surveyingUnits false true ∧
    ¬surveyingUnits false false ∧ otherStandardDue true false ∧ ¬otherStandardDue true true := by decide

abbrev directCharge (decision directReport record finalByUnlicensed access : Bool) :=
  decision ∧ directReport ∧ record ∧ finalByUnlicensed = false ∧ access
abbrev engineeringFirm (management active : Bool) (supervision : Prop) :=
  management ∧ active ∧ supervision
abbrev adoptWork (previouslySupervised reviewed assumes : Bool) :=
  previouslySupervised ∧ reviewed ∧ assumes
abbrev publicSeal (live stamped dated handwritten digital : Bool) :=
  live ∧ stamped ∧ dated ∧ (handwritten ∨ digital)

--@ 32617 10078 10093 10094 | §81R(d)直接监督与规章术语同义，助手不得作最终决定，需留监督书证；企业仅有挂名负责人仍不足 | 全程直接指导、调配权及其余要件固定，所选监督对象为无证雇员；负责注册人或其下注册人监督
theorem supervisionChain :
    engineeringFirm true true (directCharge true true true false true) ∧
    ¬engineeringFirm true false (directCharge true true true false true) ∧
    ¬engineeringFirm true true (directCharge true true false false true) ∧
    ¬engineeringFirm true true (directCharge true true true true true) := by decide

--@ 32612 10092 | 接收他人工作须先有注册人督导、详细复审且承担责任；有效证书公共备案图盖章仍须日期与合规签名 | 前人工作出自受督无证者，无督导不得补救；数字签名按规章，普通签名印章不算，纸本或电子其余要件齐
theorem adoptedPlans :
    adoptWork true true true ∧ ¬adoptWork false true true ∧ ¬adoptWork true true false ∧
    publicSeal true true true false true ∧ publicSeal true true true true false ∧
    ¬publicSeal true true true false false ∧ ¬publicSeal false true true true false := by decide


abbrev ordinarySlot (days : Nat) := days ≤ 31
abbrev julyLapse (days : Nat) (actuallyRenewed : Bool) := 0 < days ∧ actuallyRenewed = false
abbrev restorePE (months : Nat) (noGround current fees : Bool) :=
  24 < months ∧ noGround ∧ current ∧ fees
abbrev qualifiedTitle (currentMA outside onlyElsewhere : Bool) :=
  currentMA ∨ (outside ∧ onlyElsewhere)

--@ 32613 10095 10096 10097 10108 | 偶数年六月末届满后七月仍有法定续费路径，未实际续证不得执业或要约；逾两年走恢复，域外限定头衔有窄例外 | 无及时充分待决申请，日零为六月三十，未裁定七月迟费是否应付；恢复材料含现资格、无撤销事由与补费，域外头衔不得暗示本州资格
theorem julyIsNotAuthority (days : Nat) :
    (ordinarySlot days ∧ julyLapse days false ↔ 1 ≤ days ∧ days ≤ 31) ∧
    ¬restorePE 24 true true true ∧ restorePE 25 true true true ∧ ¬restorePE 25 true false true ∧
    qualifiedTitle false true true ∧ ¬qualifiedTitle false true false := by
  simp [ordinarySlot,julyLapse,restorePE,qualifiedTitle] <;> omega

abbrev summaryPE (registrant immediate serious : Bool) := registrant ∧ immediate ∧ serious
abbrev initiationPE (improper own written : Bool) := improper ∧ (own ∨ written)
abbrev convictionReport (noContest routine restriction : Bool) :=
  (noContest ∧ routine = false) ∨ restriction
abbrev reportDefaultPE (trigger : Prop) (received : Nat) := trigger ∧ 30 < received

--@ 10098 10101 10102 10103 10104 | 非例行交通的不抗辩和他处限制各自触发三十日书面报到，纪律权限及于未持证者，简易停证另需即时且严重威胁 | 日期以收到为准，从处分生效或相应定罪起；未持证人的违规要约可依职权调查，简易处分仍须§65B程序
theorem summaryNotAutomatic (immediate serious : Bool) :
    initiationPE true true false ∧ initiationPE true false true ∧
    ¬summaryPE false immediate serious ∧ ¬summaryPE true true false ∧ summaryPE true true true ∧
    reportDefaultPE (convictionReport true false false) 31 ∧
    ¬reportDefaultPE (convictionReport true true false) 31 ∧
    reportDefaultPE (convictionReport false false true) 31 ∧
    ¬reportDefaultPE (convictionReport true false true) 30 := by
  simp [initiationPE,summaryPE,reportDefaultPE,convictionReport]

abbrev afterRevocationPE (sufficient ordered fulfilled : Bool) :=
  sufficient ∧ (ordered → fulfilled = true)
abbrev replacingPE (lost revoked : Bool) := lost ∨ revoked
abbrev appeal81S (days : Nat) (adverse residentCounty : Bool) :=
  adverse ∧ residentCounty ∧ days ≤ 15
abbrev offencePE (fine months : Nat) :=
  (fine = 0 ∨ (100 ≤ fine ∧ fine ≤ 500)) ∧ months ≤ 3 ∧ (0 < fine ∨ 0 < months)

--@ 32616 10107 32618 10106 32619 | 撤证重新签发有裁量，单纯遗失与复权分开；§81S通知后十五日为本路径期限，冒用注册印章罚金和监禁可选或并用 | 有住所县高院路径，不排除规章另引30A与§64；仅整月刑期，零表示未选，恢复另假定已按要求面谈缴费
theorem restorationAndReview :
    replacingPE true false ∧ replacingPE false true ∧ afterRevocationPE true true true ∧
    ¬afterRevocationPE true true false ∧ appeal81S 15 true true ∧ ¬appeal81S 16 true true ∧
    ¬appeal81S 15 true false ∧ offencePE 100 0 ∧ offencePE 0 3 ∧ offencePE 500 3 ∧
    ¬offencePE 99 3 ∧ ¬offencePE 0 0 ∧ ¬offencePE 500 4 := by decide


abbrev engineerSeats : Nat := 6+3+1
abbrev specialFinding (votes : Nat) (hearing : Bool) := hearing ∧ 3 ≤ votes
abbrev sanctionVote (votes : Nat) (consent hearing : Bool) :=
  (consent ∨ hearing) ∧ engineerSeats < 2*votes
abbrev boardTimingPE (months notice : Nat) := months ≤ 3 ∧ 30 ≤ notice

--@ 19098 32615 10105 | 满编六加三加一时，三至五票达到§81P特定听证后有罪认定门槛，尚非7.05多数处罚票 | 比较两种表决对象的字面阈值，§81P末句为认定后须撤证，规章为可处罚；仅未驳回具体指控，已另核法定人数与程序，不假定两次投票相同或宣称规范矛盾
theorem differentBoardActs (votes : Nat) :
    ((specialFinding votes true ∧ ¬sanctionVote votes false true) ↔
      3 ≤ votes ∧ votes ≤ 5) ∧ boardTimingPE 3 30 ∧ ¬boardTimingPE 3 29 ∧
    ¬boardTimingPE 4 30 ∧ ¬specialFinding 6 false ∧ sanctionVote 6 true false := by
  simp [specialFinding,sanctionVote,engineerSeats,boardTimingPE] <;> omega

abbrev mandatoryMeetingPE (regular : Nat) (firstElection : Bool) := 2 ≤ regular ∧ firstElection
abbrev expensePE (receipts expenses pay : Nat) := pay = 0 ∧ expenses + pay ≤ receipts
abbrev layDisqual (contractPct : Nat) (withinFive : Bool) := withinFive ∧ contractPct > 2
abbrev singleLayBan (sole inspection examWork : Bool) := sole ∧ (inspection ∨ examWork)

--@ 19099 19100 19152 | 工程委员会每年至少两次例会且首会选举，必要费用上限为当年缴款，不发薪酬；公众席近五年合同占比须注意严格超过2%，不得单独验查或命题 | 公众成员仅考察无其他关系的合同支、比例为整数百分数；多成员小组参与不受该单独委派禁令
theorem meetingAndLayMember (paid : Nat) :
    mandatoryMeetingPE 2 true ∧ ¬mandatoryMeetingPE 1 true ∧
    expensePE paid paid 0 ∧ ¬expensePE paid (paid+1) 0 ∧ ¬expensePE paid 0 1 ∧
    ¬layDisqual 2 true ∧ layDisqual 3 true ∧ ¬layDisqual 3 false ∧
    singleLayBan true true false ∧ ¬singleLayBan false true true := by
  simp [mandatoryMeetingPE,expensePE,layDisqual,singleLayBan]


/- Funeral directing. Review paths compare the first filing, not
   extraordinary transfers or the ultimate power of the full court.
   Hamel, 449 Mass. 1008, 1009 & n.1 (2007).
   Thomann, 481 Mass. 1006, 1007–09 & n.4 (2018). -/
inductive ReviewPlace where
  | district | county | superior
  deriving DecidableEq
abbrev funeralReview (actionDays noticeDays : Nat) (venue : ReviewPlace) : Prop :=
  (venue = .district ∧ actionDays ≤ 10) ∨ (venue = .county ∧ noticeDays ≤ 30)
abbrev continuesPending (actionDays : Nat) (venue : ReviewPlace) (pending : Bool) :=
  venue = .district ∧ actionDays ≤ 10 ∧ pending
abbrev brokerReview (noticeDays : Nat) (venue : ReviewPlace) :=
  venue = .superior ∧ noticeDays ≤ 20
abbrev suspensionStillEffective (funeral : Bool) (days : Nat) (venue : ReviewPlace) (pending reversed : Bool) :=
  reversed = false ∧ ¬(funeral ∧ continuesPending days venue pending)
abbrev noticeModel (d : Nat) (v : ReviewPlace) :=
  brokerReview d v ∨ (v = .county ∧ d ≤ 30)

--@ 32623 32535 32642 | 同日停证及收通知第十日，殡仪两路径均开放但只有地区法院申请维持效力；经纪法条专属高院，申请本身不停止，误列县法院路线会多放三十日内申请 | 住所等均满足，排除延期；§64三十日据Hamel、Thomann，县法院指SJC单一法官；法定首选路径比较，不断言Thomann拒审，未裁断特别移送
theorem choseReview (d : Nat) :
    funeralReview 10 10 .district ∧ funeralReview 10 10 .county ∧
    continuesPending 10 .district true ∧ ¬continuesPending 10 .county true ∧
    ¬funeralReview 11 9 .district ∧ funeralReview 11 9 .county ∧
    ¬funeralReview 9 9 .superior ∧ brokerReview 20 .superior ∧ ¬brokerReview 21 .superior ∧
    suspensionStillEffective false 10 .superior true false ∧
    ¬suspensionStillEffective true 10 .district true false ∧
    suspensionStillEffective true 10 .county true false ∧
    ((noticeModel d .county ∧ ¬brokerReview d .county) ↔ d ≤ 30) := by
  simp [funeralReview,continuesPending,brokerReview,suspensionStillEffective,noticeModel]

abbrev funeralHearing (belief written grounds : Bool) := (belief ∨ written) ∧ grounds
abbrev suspensionPrereqs (notice : Nat) (hearing found : Bool) := 15 ≤ notice ∧ hearing ∧ found
abbrev preNeedDiscipline (breach : Bool) := breach = true
abbrev possibleGross (breach soFound : Bool) := breach ∧ soFound

--@ 32623 32622 9609 | 有理由相信或书面投诉均启动调查，查有合理根据须开听证，处分通知至少十五日；预付违规为纪律事由，未必认定重大失当 | 规章4.13原印§84A(j)，固定法库§84A无(j)，另核§84(j)一般违反规则，未把疑似错引当作已更正
theorem preNeedProcedure :
    funeralHearing true false true ∧ funeralHearing false true true ∧ ¬funeralHearing true true false ∧
    suspensionPrereqs 15 true true ∧ ¬suspensionPrereqs 14 true true ∧
    preNeedDiscipline true ∧ ¬possibleGross true false ∧ possibleGross true true := by decide

abbrev funeralBoard (experienced lay maxParty : Nat) := experienced = 4 ∧ lay = 1 ∧ maxParty ≤ 3
abbrev boardCompact (yes : Nat) (effective : Bool) := 4 + 1 < 2*yes ∧ effective
abbrev crossFuneral (active : Prop) (office ad agent : Bool) := active ∧ ¬(office ∨ ad ∨ agent)
abbrev funeralMeeting (month : Nat) (regular firstTuesday election : Bool) :=
  regular ∧ firstTuesday ∧ (month = 10 → election = true)
abbrev funeralExpenses (pay : Nat) (actual necessary : Bool) := pay = 0 ∧ actual ∧ necessary

--@ 19080 32628 19081 19082 | 五席委员会三票可订互认协议，同党上限三，跨州执业不含当地广告、设店或设代理；十月例会选举不生薪酬 | 居住、五年实务与公众资格已核，约定按示范文本且有效，会议只考核通常每月首周二与该次改选，开支须合理
theorem funeralCompact :
    funeralBoard 4 1 3 ∧ ¬funeralBoard 4 1 4 ∧
    crossFuneral (boardCompact 3 true) false false false ∧
    ¬crossFuneral (boardCompact 2 true) false false false ∧
    ¬crossFuneral (boardCompact 3 true) false true false ∧
    ¬funeralMeeting 10 true true false ∧ funeralMeeting 10 true true true ∧
    funeralExpenses 0 true true ∧ ¬funeralExpenses 1 true true := by decide

abbrev funeralPerson (individual holdsOut directs : Bool) := individual ∧ (holdsOut ∨ directs)
abbrev funeralExam (age years cases months : Nat) :=
  18 ≤ age ∧ 2 ≤ years ∧ 50 ≤ cases ∧ 9 ≤ months
abbrev typeSixProof (cases conferences : Nat) := 50 ≤ cases ∧ 25 ≤ conferences
abbrev apprenticesAllowed (cases : Nat) := (cases + 49)/50
abbrev assistantReturn (termination reRegistered : Bool) := termination ∧ reRegistered = false

--@ 32620 32621 9578 9579 9594 | 对外自称亦纳个人定义；考试经历五十例和Type 6另二十五场会议不同，企业过去两历年每五十例及余数可配一学徒，助手离职再雇要新登记 | 所有个人其余要件另核，不裁断公民资格文字适用；不以助手工作抵学徒经历，案例为两年汇总
theorem personnel (cases n : Nat) :
    (n < apprenticesAllowed cases ↔ 50*n < cases) ∧
    funeralPerson true true false ∧ ¬funeralPerson false true true ∧
    funeralExam 18 2 50 9 ∧ ¬funeralExam 18 2 49 9 ∧
    ¬typeSixProof 50 24 ∧ typeSixProof 50 25 ∧
    assistantReturn true false ∧ ¬assistantReturn true true := by
  simp [apprenticesAllowed,funeralPerson,funeralExam,typeSixProof,assistantReturn] <;> omega

abbrev funeralCompany (total held : Nat) (direction insured unrelated : Bool) :=
  total < 2*held ∧ direction ∧ insured ∧ unrelated = false
abbrev funeralAd (leadVisible namedLicensed juniorListed : Bool) :=
  leadVisible ∧ namedLicensed ∧ juniorListed = false
abbrev otherDispositionBan (inactive otherBusiness : Bool) := inactive = false ∧ otherBusiness
abbrev nameSign (pct : Nat) := 10 ≤ pct
abbrev funeralLimit (n : Nat) := min 500000 (50000 + 15000*n)

--@ 9580 9592 9593 32630 9589 9595 | Type 3控股严格过半，个人持股达一成列入口标牌；公司一般广告负责人显名且不能列助手服务；责任保险基础式三十人封顶 | 普通股份公司仅从事本业，个人另营相关业务禁令比较非活动例外；保额仅3.17(1)(b)路径，人数为Type 3业主雇员去重，不涉及替代担保
theorem funeralOwnership (n : Nat) :
    (funeralLimit n = 500000 ↔ 30 ≤ n) ∧
    funeralCompany 100 51 true true false ∧ ¬funeralCompany 100 50 true true false ∧
    ¬funeralCompany 100 51 true true true ∧ nameSign 10 ∧ ¬nameSign 9 ∧
    funeralAd true true false ∧ ¬funeralAd true true true ∧
    otherDispositionBan false true ∧ ¬otherDispositionBan true true := by
  simp [funeralLimit,funeralCompany,nameSign,funeralAd,otherDispositionBan] <;> omega

abbrev plainRevival (elapsed : Nat) (fee extra : Bool) := 0 < elapsed ∧ elapsed ≤ 20 ∧ fee ∧ extra
abbrev weeklyPenalty (elapsed : Nat) := (elapsed-20)/7
abbrev funeralDisplay (personal establishment : Bool) := personal ∧ establishment
abbrev inspectPower (licensed necessary independent : Bool) := licensed ∧ necessary ∧ independent
abbrev advisoryRequest (certified hand signed : Bool) := (certified ∨ hand) ∧ signed

--@ 32622 32629 32627 9581 9591 | 殡仪师过期二十日内双费恢复，之后一年内超过恢复期每整周一元；双重持证须分别公示，独立检查与咨询申请各有要求 | 仅周年内恰满整周，不计算零头；持个人及机构证书，检查针对持证场所必要合规记录，咨询地址与内容齐，允许送达或挂号
theorem funeralRevival (weeks : Nat) (h : weeks ≤ 48) :
    weeklyPenalty (20+7*weeks) = weeks ∧ 20 + 7*weeks < 365 ∧
    plainRevival 20 true true ∧ ¬plainRevival 21 true true ∧ ¬funeralDisplay true false ∧
    inspectPower true true true ∧ ¬inspectPower true true false ∧
    advisoryRequest true false true ∧ ¬advisoryRequest false false true := by
  simp [weeklyPenalty,plainRevival,funeralDisplay,inspectPower,advisoryRequest] <;> omega

abbrev funeralPremises (chapel width length : Nat) (newBuild accessible : Bool) :=
  300 ≤ chapel ∧ accessible ∧ (newBuild → 12 ≤ width ∧ 14 ≤ length)
abbrev removalGate (doubt consulted signed verbal prohibited : Bool) :=
  (doubt → consulted = true) ∧ (signed ∨ (verbal ∧ prohibited = false))
abbrev serviceSupervision (type3 type6 : Bool) := type3 ∨ type6

--@ 9582 9583 9584 9586 9587 | 礼堂至少三百平方英尺与新建准备间尺寸、无障碍条件分别核，移送遇疑须先咨询，缺书面证明的口头授权例外受上位禁令限制，主持须有监督 | 新建指2008年元旦后，给定长宽方向；有权机关与其他法定许可已核，仅核法律授权，不推断具体处置方式
theorem funeralPremisesAndAuthority :
    funeralPremises 300 12 14 true true ∧ ¬funeralPremises 300 11 16 true true ∧
    ¬funeralPremises 299 12 14 false true ∧ ¬funeralPremises 300 12 14 true false ∧
    removalGate true true false true false ∧ ¬removalGate true false true false false ∧
    ¬removalGate false false false true true ∧ serviceSupervision false true ∧
    ¬serviceSupervision false false := by decide

abbrev beforePricing (information signed agreement : Nat) (both : Bool) :=
  information < agreement ∧ signed < agreement ∧ both
abbrev funeralStatement (atCompletion beforeService itemized both : Bool) :=
  (atCompletion ∨ beforeService) ∧ itemized ∧ both
abbrev chargePassThrough (netPaid supplier client : Nat) := netPaid = supplier ∧ client = supplier
abbrev donorEducation (preplan provided : Bool) := preplan → provided = true

--@ 32624 32625 32626 9590 | 预先规划提供捐赠信息，退伍军人福利说明与双方签字要早于定价，项目清单可在安排完成或服务前提供，代垫不得加价 | 已选项目和补充项目、估计代垫额均列入书面清单，分别对照法条实付与规章客户账单
theorem pricingOrder (cost : Nat) :
    donorEducation true true ∧ ¬donorEducation true false ∧
    beforePricing 1 2 3 true ∧ ¬beforePricing 1 3 3 true ∧
    funeralStatement false true true true ∧ ¬funeralStatement true true true false ∧
    chargePassThrough cost cost cost ∧ ¬chargePassThrough cost cost (cost+1) := by
  simp [donorEducation,beforePricing,funeralStatement,chargePassThrough]


abbrev irrevocableRelease (days : Nat) (benefits signed court : Bool) :=
  (days ≤ 10 ∧ ¬(benefits ∧ signed)) ∨ court
abbrev transferPreNeed (authorization acceptance unchanged : Bool) :=
  authorization ∧ acceptance ∧ unchanged
abbrev effectiveAmendment (notice : Nat) (signed repealProtection converts harms : Bool) :=
  10 ≤ notice ∧ signed ∧ repealProtection = false ∧ ¬(converts ∧ harms)
abbrev familyOverrideBar (specific active illegal court : Bool) :=
  specific ∧ active ∧ ¬(illegal ∨ court)

--@ 9597 9603 9602 | 原不可撤合同冷静期十天内可取消，福利申请中并签署放弃才排除此权，不影响书面转让，冷静期后保留法院命令例外 | 固定整份不可撤，无部分指定，转让受让方书面同意且当时条款不改，定义与4.07分阶段合读
theorem transferNotCancellation (benefits signed : Bool) :
    (¬irrevocableRelease 10 benefits signed false ↔ benefits ∧ signed) ∧
    ¬irrevocableRelease 11 false false false ∧ irrevocableRelease 11 false false true ∧
    transferPreNeed true true true ∧ ¬transferPreNeed true true false ∧
    ¬transferPreNeed true false true := by simp [irrevocableRelease,transferPreNeed]

--@ 9585 9600 9602 | 生前转让完成后才可另行书面变更，十日通知双签不克服价格保护禁改，福利不利与不可撤转可撤须并存；身后家属要求不能推翻生效明项 | 生前无司法命令，身后排除守约违法或法院命令；不决定未约事项的亲属顺序
theorem protectedAmendments (converts harms : Bool) :
    (¬effectiveAmendment 10 true false converts harms ↔ converts ∧ harms) ∧
    ¬effectiveAmendment 10 true true false false ∧ ¬effectiveAmendment 9 true false false false ∧
    ¬transferPreNeed true true false ∧ familyOverrideBar true true false false ∧
    ¬familyOverrideBar true true true false ∧ ¬familyOverrideBar true true false true := by
  simp [effectiveAmendment,transferPreNeed,familyOverrideBar]

abbrev costProtected (specified funded fullPayment : Bool) := specified ∧ funded ∧ fullPayment
abbrev noChargeReplacement (old new extra : Nat) (buyerAvailable pickedByBuyer pickedByKin : Bool) :=
  old ≤ new ∧ extra = 0 ∧ (if buyerAvailable then pickedByBuyer else pickedByKin)
abbrev cessation (daysBefore : Nat) (buyer different beneficiary : Bool) :=
  10 ≤ daysBefore ∧ buyer ∧ (different → beneficiary = true)
abbrev transferPresumed (days : Nat) (response : Bool) := 30 < days ∧ response = false

--@ 9597 9601 9599 | 特定且按约足额筹资并约定全额受偿的合同，替代品须等值以上不加价，买方不可得才由近亲选；拟停业前十日通知，三十日无答出现可反驳推定 | 固定货品死亡时不可得；停业为另一情形，书面挂号告知受让人、权利及不同受益人，沉默从发送算
theorem substitution :
    costProtected true true true ∧ ¬costProtected true true false ∧
    noChargeReplacement 100 120 0 false false true ∧ ¬noChargeReplacement 100 99 0 false false true ∧
    ¬noChargeReplacement 100 120 1 false false true ∧ ¬noChargeReplacement 100 120 0 true false true ∧
    cessation 10 true false false ∧ ¬cessation 10 true true false ∧
    ¬transferPresumed 30 false ∧ transferPresumed 31 false := by decide

abbrev patientSalesBar (solicit priorAuthority : Bool) := solicit ∧ priorAuthority = false
abbrev refundPolicy (delivered surrendered : Nat) (licensed : Bool) :=
  licensed ∧ delivered ≤ surrendered ∧ surrendered ≤ delivered + 10
abbrev trustTiming (bankDays confirmationDays : Nat) (signed : Bool) :=
  bankDays ≤ 5 ∧ confirmationDays ≤ 14 ∧ signed
abbrev sharedTrust (accounts beneficiaries : Nat) (compliant : Bool) :=
  compliant ∧ beneficiaries ≤ accounts

--@ 9606 9607 9603 | 向住院患者上门招揽需事前授权，十日保险撤回从交付算而预付合同从签字算，两个窗口可分离 | 保险由合格代理出售并向规定对象交回，日零签不可撤预付合同，未放弃，保险同日买而后交付，无司法命令
theorem separateCooling (delivery : Nat) (h : delivery > 0) :
    refundPolicy delivery (delivery + 10) true ∧
    ¬irrevocableRelease (delivery+10) false false false ∧
    patientSalesBar true false ∧ ¬patientSalesBar true true := by
  simp [refundPolicy,irrevocableRelease,patientSalesBar] <;> omega

abbrev oldRecords (existingFrom recordReady : Nat) :=
  existingFrom < 20170727 ∧ recordReady ≤ 20170727

--@ 9604 9605 9608 9610 | 冷静期满五工作日内入信托，入账后十四日内书面确认，共同信托仍逐人留记录；旧合同记录管理有过渡日期 | 2017年7月27日起旧约履行管理也适用，旧记录须当日达标；2017年年报特别延期至六月三十，后续普通一月三十一，账户参数按独立合格记录数
theorem trustDeadlines (year : Nat) :
    ((if year = 2017 then (630 : Nat) else 131) = 630 ↔ year = 2017) ∧
    oldRecords 20161231 20170727 ∧ ¬oldRecords 20161231 20170728 ∧
    trustTiming 5 14 true ∧ ¬trustTiming 6 13 true ∧ ¬trustTiming 4 15 true ∧
    sharedTrust 3 3 true ∧ ¬sharedTrust 1 3 true := by
  by_cases h : year = 2017 <;> simp [h,oldRecords,trustTiming,sharedTrust]

abbrev funeralUnit (minutes : Nat) (organized instructional relevant : Bool) :=
  50 ≤ minutes ∧ organized ∧ instructional ∧ relevant
abbrev courseAttendance (completed whole : Bool) (sponsorKept : Nat) :=
  completed ∧ whole ∧ 4 ≤ sponsorKept
abbrev keepEducation (completedPeriod reviewPeriod : Nat) :=
  completedPeriod ≤ reviewPeriod ∧ reviewPeriod < completedPeriod + 4
abbrev educationRenewal (attestation verified system deadlines : Bool) :=
  attestation ∧ verified ∧ system ∧ deadlines
abbrev reinstatementHours (full proration credited : Nat) := full+proration ≤ credited

--@ 9611 9612 9614 9615 9616 | 续期教育连续五十分钟才达一接触小时，课程正规教学且直接相关，主办方留存四年，学员四登记期含当期 | 连续单段只检一单位；主办方全程出席且结束才发证，登记期十一月至次年十月，后续留存不禁止
theorem educationRetention (p : Nat) :
    funeralUnit 50 true true true ∧ ¬funeralUnit 49 true true true ∧
    ¬funeralUnit 50 true false true ∧ courseAttendance true true 4 ∧ ¬courseAttendance false true 4 ∧
    keepEducation p (p+3) ∧ ¬keepEducation p (p+4) := by
  simp [funeralUnit,courseAttendance,keepEducation]

--@ 9616 9617 9618 | 续期宣誓及按书面请求核实与主管的系统和截止日职责并行；期中申请复权须补以前完整期及当期折算 | 折算值为外给，未创设取整法；审查系统为行政责任，不是个人申报门槛
theorem partialEducation (past full part : Nat) (h : part < full) :
    reinstatementHours past part (past+part) ∧ ¬reinstatementHours past full (past+part) ∧
    educationRenewal true true true true ∧ ¬educationRenewal true true false true ∧
    ¬educationRenewal true false true true := by
  simp [reinstatementHours,educationRenewal,h]


/- Housing and brokerage. Variables are actors in one compensated
   engagement. A projection is existential over the *other* actor,
   not a claim about frequencies, recovery or all applicable law. -/
abbrev finderTest (amended licensed sole engagesTenant paysTenant : Bool) :=
  licensed ∧ (amended → sole ∧ engagesTenant = paysTenant)
abbrev eitherPayer (amended engager : Bool) :=
  finderTest amended true true engager false ∨ finderTest amended true true engager true
abbrev eitherEngager (amended payer : Bool) :=
  finderTest amended true true false payer ∨ finderTest amended true true true payer
abbrev priorGuidance (service lease : Nat) := service < 20250801 ∧ lease < 20250801

--@ 32652 | 持证且单方订约时，2025年8月1日新增付款人条件恰排除委托人与付款人错位；两列各自的可取值不变 | 仅§87DDD½局部通过集，真为承租方假为出租方，委托指最初聘用且订约的一方，确有一笔费用；旧版沉默不代表其他法准许任一收费
theorem brokerProjections (engager payer : Bool) :
    (eitherPayer false engager ↔ eitherPayer true engager) ∧
    (eitherEngager false payer ↔ eitherEngager true payer) ∧
    eitherPayer true engager ∧ eitherEngager true payer ∧
    ((finderTest false true true engager payer ∧ ¬finderTest true true true engager payer) ↔
      engager ≠ payer) ∧
    ¬finderTest true true false engager payer ∧ ¬finderTest false false true engager payer := by
  cases engager <;> cases payer <;> simp [finderTest,eitherPayer,eitherEngager]

--@ 32652 | 在候选交易中把旧检查替成新检查而结果全不变，当且仅当每笔已持证交易都满足单方委托与付款一致 | 允许集合任意，限一次收费两方模型；一方聘用且签约、另一方付款视为不一致，未对跨期交易作反推
theorem brokerChangeInvisible (transactions : Bool → Bool → Bool → Bool → Prop) :
    (∀ l s e p, transactions l s e p →
      (finderTest false l s e p ↔ finderTest true l s e p)) ↔
    (∀ l s e p, transactions l s e p → l = true → s = true ∧ e = p) := by
  constructor
  · intro h l s e p ht hl
    exact ((h l s e p ht).mp ⟨hl, by simp⟩).2 rfl
  · intro h l s e p ht
    exact ⟨fun f => ⟨f.1,fun _ => h l s e p ht f.1⟩, fun f => ⟨f.1,by simp⟩⟩

--@ 32652 | 同事务所不同经纪人各自单方订约，与同一经纪人跨方收款有别；旧交易指引同时检查服务与签约日 | 两人均持证，协商费用、独立代理并各自收取，不以同所推为同人；指引条件只作正向筛选，不推断边界交易最终合法性
theorem individualEngagement :
    finderTest true true true true true ∧ finderTest true true true false false ∧
    ¬finderTest true true true false true ∧
    priorGuidance 20250730 20250731 ∧ ¬priorGuidance 20250730 20250801 := by decide

abbrev brokerActs (forAnother expected negotiates : Bool) := forAnother ∧ expected ∧ negotiates
abbrev carveoutBroker (selfOwner regular management : Bool) := selfOwner ∨ (regular ∧ management)
abbrev unlicensedCase (licensed : Bool) (exception acts : Prop) (advertises : Bool) :=
  licensed = false ∧ ¬exception ∧ (acts ∨ advertises)
abbrev salesAgency (count : Nat) (ownBusiness supervised paysByBroker : Bool) :=
  count = 1 ∧ ownBusiness = false ∧ supervised ∧ paysByBroker

abbrev unlicensedBrokerCap (fine : Nat) := fine ≤ 500

--@ 32666 32669 32671 32646 32678 | 为他人预期报酬谈租与自管、常雇人员管理例外有别，无照广告单独触罚，上限五百；销售人员从一经纪受督受酬 | 只按§§87RR–DDD适用范围，固定非其他例外；不把§87QQ概括外推至DDD½；雇佣或独立承包均须检查
theorem brokerageReach :
    unlicensedCase false (carveoutBroker false false false) (brokerActs true true true) false ∧
    ¬unlicensedCase false (carveoutBroker false true true) (brokerActs true true true) false ∧
    unlicensedCase false (carveoutBroker false false false) (brokerActs false false false) true ∧
    unlicensedBrokerCap 500 ∧ ¬unlicensedBrokerCap 501 ∧
    salesAgency 1 false true true ∧ ¬salesAgency 2 false true true ∧
    ¬salesAgency 1 false true false ∧ ¬salesAgency 1 true true true := by decide

abbrev brokerResident (attorney : Bool) (abode prior yearsHours : Nat) (passed : Bool) :=
  attorney ∨ (12 ≤ abode ∧ 3 ≤ prior ∧ 40 ≤ yearsHours ∧ passed)
abbrev individualBroker (days age bond : Nat) (good : Bool) :=
  10 ≤ days ∧ 18 ≤ age ∧ bond = 5000 ∧ good
abbrev examFeeFree (blind honorable : Bool) := blind ∨ honorable
abbrev licenceFeeFree (blind veteranParaplegia : Bool) := blind ∨ veteranParaplegia

--@ 32672 32674 32689 | 本州律师免考试及居住时长，未免十日备案、十八岁和五千保证；荣誉退伍免考费不当然免发证费 | 本州个人经纪，居住月、三年活跃销售关联和附加四十课时，其他个人条件另核；不含独立考试商实际成本
theorem brokerExceptions :
    brokerResident true 1 0 0 false ∧ ¬brokerResident false 12 2 40 true ∧
    brokerResident false 12 3 40 true ∧ individualBroker 10 18 5000 true ∧
    ¬individualBroker 9 18 5000 true ∧ ¬individualBroker 10 18 4999 true ∧
    examFeeFree false true ∧ ¬licenceFeeFree false false ∧ licenceFeeFree false true := by decide

abbrev bodyRenewal (licensedRenewing : Nat) (good : Bool) := 1 ≤ licensedRenewing ∧ good
abbrev transitionBroker (months : Nat) (soleLost diligent bond notSuspended : Bool) :=
  months ≤ 12 ∧ soleLost ∧ diligent ∧ bond ∧ notSuspended
abbrev personalBroker (designated writtenFiled : Bool) := designated = false ∨ writtenFiled

--@ 32676 32683 | 法人正常续证须至少一名指定代表续证；唯一代表死亡等情形有限过渡，未当然使其他个人可执业；指定代表自行执业须备案书面同意 | 已有公司证且其他续期条件齐，过渡由另一负责人依规继续，具备勤勉和持续担保，周年边界只算上限，非个人展期
theorem corporateTransition (m : Nat) :
    ((transitionBroker m true true true true ∧ ¬bodyRenewal 0 true) ↔ m ≤ 12) ∧
    bodyRenewal 1 true ∧ ¬transitionBroker 4 true false true true ∧
    ¬transitionBroker 4 true true false true ∧ ¬personalBroker true false ∧
    personalBroker true true := by simp [transitionBroker,bodyRenewal,personalBroker]

abbrev nonresidentFiling (otherOffice appointment licensed reciprocal waive passed : Bool) :=
  otherOffice ∧ appointment ∧ (passed ∨ (licensed ∧ reciprocal ∧ waive))
abbrev residentOffice (office display moved notified : Bool) :=
  office ∧ display ∧ (moved → notified = true)
abbrev ceBroker (target total legal : Nat) (proof : Bool) :=
  6 ≤ target ∧ target ≤ 12 ∧ target ≤ total ∧ 6 ≤ legal ∧ proof
abbrev inactiveBroker (referralOnly practice : Bool) := referralOnly ∧ practice = false

--@ 32680 32686 32684 | 外州经纪可互惠免考仍须原州办公和送达授权，本州迁址须速报；一般续期教育另有六小时法律内容，非活动状态只留引荐取酬例外 | 外州互惠另证原属州继续教育；2001年后普通执照过去24个月的规定课时与实际时数分开，非活动仍应续期
theorem reciprocalBroker :
    nonresidentFiling true true true true true false ∧ ¬nonresidentFiling true false true true true false ∧
    ¬residentOffice true true true false ∧ residentOffice true true true true ∧
    ceBroker 12 12 6 true ∧ ¬ceBroker 12 13 5 true ∧ ¬ceBroker 12 12 6 false ∧
    inactiveBroker true false ∧ ¬inactiveBroker true true := by decide

abbrev dualResidential (future : Bool) (units : Nat) :=
  1 ≤ units ∧ units ≤ (if future then 2 else 4)
abbrev applicationConsent (written signed informed : Bool) := written ∧ signed ∧ informed
abbrev agencyPresumption (signature offer agreement : Nat) := signature ≤ min offer agreement
abbrev mustInvestigate (injured verified written : Bool) := injured ∧ verified ∧ written
abbrev recommendBar (contract disclosure onlyBuyer : Bool) := ¬((contract ∨ disclosure) ∧ onlyBuyer)

--@ 32635 32637 32687 | 三至四户已有楼与拟建楼的双重代理适用范围不同，指定代理同意推定看出价和买卖协议较早日，专属买方书面证明为直接推荐验屋员禁令的例外 | 销售而非出租；双重代理双方知情书面签日，指定代理合格披露另计；投诉人为受损人且经核实书面投诉才在此支强制调查
theorem dualAgencyBoundary (u s a b : Nat) :
    ((dualResidential false u ∧ ¬dualResidential true u) ↔ 3 ≤ u ∧ u ≤ 4) ∧
    (agencyPresumption s a b ↔ s ≤ a ∧ s ≤ b) ∧
    ¬applicationConsent false true true ∧ mustInvestigate true true true ∧
    ¬mustInvestigate true false true ∧ recommendBar true true false ∧
    ¬recommendBar false true true := by
  simp [dualResidential,agencyPresumption,applicationConsent,mustInvestigate,recommendBar] <;> omega

abbrev brokerPanel (qualified publicMembers present : Nat) :=
  qualified = 3 ∧ publicMembers = 2 ∧ 3 ≤ present
abbrev brokerGovernance (regular pay : Nat) (publicRecords itemized : Bool) :=
  4 ≤ regular ∧ pay = 0 ∧ publicRecords ∧ itemized

--@ 19105 19106 19107 19108 | 三经纪二公众组成、三人开会门槛使公众成员不能单独开会，年四例会、公示记录、收支分项年报与不领报酬分列 | 经纪成员具七年全职经历等资格，计实际到场，必要开支报销与薪酬分开
theorem brokerQuorum (p : Nat) (h : p ≤ 2) :
    ¬brokerPanel 3 2 p ∧ brokerPanel 3 2 3 ∧ brokerGovernance 4 0 true true ∧
    ¬brokerGovernance 3 0 true true ∧ ¬brokerGovernance 4 1 true true ∧
    ¬brokerGovernance 4 0 true false := by
  simp [brokerPanel,brokerGovernance] <;> omega


/- Public accountancy. Keep a certificate, a licence, an examination
   application, and peer review distinct. -/
abbrev cpaCertificate (localCert another byExam : Bool) := localCert ∨ (another ∧ byExam)
abbrev cpaBoardSeat (certificate : Prop) (ownerYears : Nat) := certificate ∧ 7 ≤ ownerYears
abbrev cpaQuorum (present : Nat) := 4+1 < 2*present
abbrev cpaRuleSchedule (publish hearing effective : Nat) :=
  publish+60 ≤ effective ∧ hearing ≤ effective ∧ effective ≤ hearing+30
abbrev accountingExpense (salary : Nat) (real necessary : Bool) := salary = 0 ∧ real ∧ necessary

--@ 32631 19085 19086 19087 32632 | 四名专业、一名公众的会计委员会三人法定人数，专业成员资格可基于他州考试证书，任业主七年，规则公告与听证相距至少三十日 | 均为已合格本州公民；公告至少提前六十日，听证至多提前三十日，不支付薪酬，合理必要支出另计
theorem accountingBoard (p h e : Nat) (hs : cpaRuleSchedule p h e) :
    p + 30 ≤ h ∧ cpaQuorum 3 ∧ ¬cpaQuorum 2 ∧
    cpaBoardSeat (cpaCertificate false true true) 7 ∧
    ¬cpaBoardSeat (cpaCertificate false true false) 7 ∧
    ¬cpaBoardSeat (cpaCertificate true false false) 6 ∧
    accountingExpense 0 true true ∧ ¬accountingExpense 1 true true := by
  simp [cpaRuleSchedule,cpaQuorum,cpaBoardSeat,cpaCertificate,accountingExpense] at *
  omega

abbrev examProofCPA (age hours accounting business days : Nat) :=
  18 ≤ age ∧ 120 ≤ hours ∧ 21 ≤ accounting ∧ 9 ≤ business ∧ days ≤ 90
abbrev certifyCPA (hours letters : Nat) (experience : Bool) :=
  150 ≤ hours ∧ 3 ≤ letters ∧ experience
abbrev characterGround (history related clear : Bool) := history ∧ related ∧ clear

--@ 10137 10143 32632 | 提前应试者九十日内补足学位及120学分可保住先前成绩，120至149仍不足发证，品行拒绝另须重大关联及清楚有力证据 | 学期制合格学位，21会计9商科领域已齐，核正式成绩、三封证明及合格经验，未认定其余发证要求
theorem examNotCertificate (hours : Nat) :
    ((examProofCPA 18 hours 21 9 90 ∧ ¬certifyCPA hours 3 true) ↔
      120 ≤ hours ∧ hours < 150) ∧ ¬examProofCPA 18 150 21 9 91 ∧
    ¬examProofCPA 18 150 20 10 90 ∧ ¬characterGround true false true ∧
    ¬characterGround true true false := by simp [examProofCPA,certifyCPA,characterGround]

abbrev outOfStateSitting (ma fee granted : Bool) := ma ∧ fee ∧ granted
abbrev subjectCredit (uniform aicpaPassed localCredit : Bool) := uniform ∧ aicpaPassed ∧ localCredit
abbrev paperDestruction (months : Nat) (approved boardElects : Bool) :=
  6 ≤ months ∧ approved ∧ boardElects
abbrev reciprocityCPA (test valid equivalent : Bool) (years : Nat) :=
  test ∧ valid ∧ (equivalent ∨ 4 ≤ years)

--@ 10138 10139 10141 10144 10145 | 本州居民获准异地赴考与承认外州科目不同，后者还须本地可给条件学分；互认证书非等值州另查十年中四年全职，考卷六个月后销毁仍需批准 | 仅美国州或属地，已缴费申请，AICPA统一考试及试卷保存；本地条件学分规则作为输入，未把该版本科目名当作现行考试公告
theorem crossStateCPA :
    outOfStateSitting true true true ∧ ¬outOfStateSitting true true false ∧
    subjectCredit true true true ∧ ¬subjectCredit true true false ∧
    reciprocityCPA true true false 4 ∧ ¬reciprocityCPA true true false 3 ∧
    reciprocityCPA true true true 0 ∧ paperDestruction 6 true true ∧ ¬paperDestruction 6 false true := by decide

abbrev provisionalCPA (firm disputedRenewal disputedInitial cannotDecide : Bool) :=
  disputedRenewal ∨ (firm ∧ disputedInitial) ∨ cannotDecide
abbrev expiresCPA (decision : Nat) := min 90 decision
abbrev accountantFirm (pctMoney pctVote : Nat) (localLicences : Bool) :=
  50 < pctMoney ∧ 50 < pctVote ∧ localLicences
abbrev accountingLLC (legalForm boardLicence : Bool) := legalForm ∧ boardLicence

--@ 32639 32640 10159 | 临时执照于裁定与发证后九十日孰早失效；误拒首次发证争议在事务所条款另有文字，合格持有人须同时占财益和投票过半，法定LLC定义还看执照 | 比较§87B(a)与§87B½(a)特定文字，不排除其他路径；百分比为整数，已核本州主营合伙人资格，未以组织形式代替执照
theorem provisionalFirm (d : Nat) :
    expiresCPA d ≤ 90 ∧ expiresCPA d ≤ d ∧
    provisionalCPA true false true false ∧ ¬provisionalCPA false false true false ∧
    provisionalCPA false false false true ∧ accountantFirm 51 51 true ∧
    ¬accountantFirm 90 50 true ∧ ¬accountantFirm 50 90 true ∧ ¬accountingLLC true false := by
  simp [expiresCPA,provisionalCPA,accountantFirm,accountingLLC] <;> omega

abbrev faultCap (raised found related deliberate knowing : Bool) :=
  raised ∧ found ∧ related ∧ ¬(deliberate ∧ knowing)
abbrev stayFraud (raised parallel same : Bool) := raised ∧ parallel ∧ same
abbrev aboveShare (award faultAmount : Nat) := faultAmount < award

--@ 32633 | 涉相关欺诈主张的会计损害案，另案待决可暂缓但尚未认定则无比例上限；故意且明知排除，百分之三十归责只限总损失三成 | 其他责任事实及法定相似另案要件满足，损失为百元倍数，已由事实裁判者分配，非自动减免裁判
theorem proportionalDamages (k award : Nat) :
    (aboveShare award (30*k) ↔ 100*award > 30*(100*k)) ∧
    stayFraud true true true ∧ ¬faultCap true false true false false ∧
    faultCap true true true true false ∧ ¬faultCap true true true true true := by
  simp [aboveShare,stayFraud,faultCap] <;> omega

abbrev cpaDisclosure (registration renewal mcad court : Bool) :=
  (registration ∨ renewal) ∧ (mcad ∨ court)
abbrev cpaMustConsider (finding hearing : Bool) := finding ∧ hearing
abbrev adverseCPA (notice hearing grounds : Bool) (fine : Nat) :=
  notice ∧ hearing ∧ grounds ∧ fine ≤ 1000
abbrev cpaResponse (d : Nat) (requested : Bool) := requested ∧ 30 < d

--@ 10147 32644 10148 | 注册或续期须披露MCAD或法院反歧视认定，认定后可听证，听证后须考虑但并非必须处分；法定行政罚上限一千 | 固定c.151B §§5、9违法认定，不含未决指控；行政罚另假定独立法定事由，答复逾期从寄发算
theorem cpaCivilRights (m c : Bool) :
    (cpaDisclosure true false m c ↔ m ∨ c) ∧ (cpaDisclosure false true m c ↔ m ∨ c) ∧
    ¬cpaMustConsider true false ∧ cpaMustConsider true true ∧
    ¬adverseCPA true true false 1000 ∧ adverseCPA true true true 1000 ∧
    ¬adverseCPA true true true 1001 ∧ cpaResponse 31 true ∧ ¬cpaResponse 30 true := by
  simp [cpaDisclosure,cpaMustConsider,adverseCPA,cpaResponse]

abbrev prohibitedReport (licensed report ownWithTitle official privilege : Bool) :=
  report ∧ ¬(licensed ∨ ownWithTitle ∨ official ∨ privilege)
abbrev injunctive (shown completed imminent : Bool) := shown ∧ (completed ∨ imminent)
abbrev criminalReferral (investigated completed knowing : Bool) := investigated ∧ completed ∧ knowing

--@ 32648 10149 32649 | 无照对外出报告与仅编制报表有别，署职衔为本单位签署、公务与合格跨州特权分别排除；即将违法可申请禁令，刑事转送还查明知既遂 | 审计、审阅或编报报告；跨州已核受限服务与实体执照，法院命令以证明为前提，非必诉
theorem cpaReports :
    prohibitedReport false true false false false ∧ ¬prohibitedReport false false false false false ∧
    ¬prohibitedReport false true true false false ∧ ¬prohibitedReport false true false false true ∧
    injunctive true false true ∧ ¬criminalReferral true false true ∧
    ¬criminalReferral true true false ∧ criminalReferral true true true := by decide

abbrev cpaWorkCopy (request reasonable ordinarily unavailable : Bool) :=
  request ∧ reasonable ∧ ordinarily ∧ unavailable
abbrev cpaConfidentiality (consent subpoena properInquiry quality : Bool) :=
  ¬(consent ∨ subpoena ∨ properInquiry ∨ quality)
abbrev boardQuality (voluntary mandatory requested : Bool) :=
  voluntary ∨ (mandatory ∧ requested)
abbrev sealedUse (challenge relied otherwise : Bool) := challenge ∧ relied ∧ otherwise

--@ 32654 10156 32655 | 底稿默认归属与应交副本义务可并存，合规传票等不受保密阻却；质量审查向委员会提供不当然公开，依赖该审查的挑战程序可密封使用 | 底稿只含通常属客户且无法另得的记录；无相反约定，传票可执行；自愿仅指被审方递交报告，密封使用另须证据本可采
theorem reviewDisclosure :
    cpaWorkCopy true true true true ∧ ¬cpaWorkCopy true true true false ∧
    cpaConfidentiality false false false false ∧ ¬cpaConfidentiality false true false false ∧
    boardQuality true false false ∧ boardQuality false true true ∧ ¬boardQuality false true false ∧
    sealedUse true true true ∧ ¬sealedUse true false true := by decide

abbrev cpaContinuing (a b ethics : Nat) := 80 ≤ a + b ∧ 4 ≤ ethics
abbrev cpaReturnEducation (total attest : Nat) := 160 ≤ total ∧ 80 ≤ attest
abbrev cpaReturnFile (ma other backFees affidavit good : Bool) :=
  if ma then backFees else if other then good else affidavit
abbrev qualityCommitment (noWork notify : Bool) (months : Nat) := noWork ∧ notify ∧ months ≤ 18

--@ 32639 10150 10152 10151 | 两年通常八十含伦理四，可集中一年；断两轮恢复看一百六十含鉴证八十，另按执业地分补费、宣誓与良好证明；质量审查承诺另有十八月 | 无减免，过去24月内课时，不结转；各路径当期及迟费均付，非跨州混合；审查支限前三年无鉴证或编报，重接后通知及安排审查
theorem inactiveAccountant :
    cpaContinuing 0 80 4 ∧ ¬cpaContinuing 50 50 3 ∧
    cpaReturnEducation 160 80 ∧ ¬cpaReturnEducation 170 79 ∧
    cpaReturnFile false false false true false ∧ ¬cpaReturnFile true false false true false ∧
    cpaReturnFile false true false false true ∧ qualityCommitment true true 18 ∧
    ¬qualityCommitment true true 19 := by decide

abbrev cpaEthics (conflicting : Bool) := conflicting = false
abbrev referredOpinion (independent competent extending alerted : Bool) :=
  independent ∧ competent ∧ (extending → alerted = true)
abbrev convertPA (current firm review past : Bool) := current ∧ firm ∧ review ∧ past
abbrev keepPA (converted usesPA : Bool) := converted ∧ usesPA

--@ 10146 10154 10155 10157 10153 | 2014年版职业守则仅无冲突部分纳入；转介业务扩展须先通知，鉴证仍需胜任和独立；PA转换经批准后不可沿用PA称谓 | 审计意见，独立性无其他例外；PA转换须符合1998年7月前指定历史期教育持续持证、关联事务所许可及质量审查，非只靠通知即可承接
theorem professionalStatus :
    cpaEthics false ∧ ¬cpaEthics true ∧ referredOpinion true true true true ∧
    ¬referredOpinion true true true false ∧ ¬referredOpinion false true true true ∧
    ¬referredOpinion true false true true ∧ convertPA true true true true ∧
    ¬convertPA true true false true ∧ keepPA true true ∧ ¬keepPA true false := by decide


/- Additional cross-reference checks on annual determinations and
   the federal counting period. -/
abbrev annualSheetFee (secretary under3B : Bool) (annual tendered : Nat) :=
  secretary ∧ under3B ∧ annual = tendered
abbrev sheetAnniversary (last due : Nat) := last + 2 = due
abbrev changedSheet (d : Nat) (written electronic : Bool) := (written ∨ electronic) ∧ d ≤ 30

--@ 32340 32358 10577 10581 10580 | 两年续期不冻结费率；秘书依§3B年度定额若变，仍付上期金额不满足当期。通信另定期限不延长改名或迁址通知 | 个人正常续期，同到期周年，费率金额为外部输入，不主张曾经实际涨价；合法主管和授权依据均需核，改名地址为三十日历日
theorem sheetAnnualRate (year previous current : Nat) :
    sheetAnniversary year (year+2) ∧
    (annualSheetFee true true current previous ↔ current = previous) ∧
    ¬annualSheetFee false true current current ∧ ¬annualSheetFee true false current current ∧
    communicationSheet 35 (some 40) ∧ ¬changedSheet 35 false true ∧
    changedSheet 30 true false ∧ changedSheet 30 false true := by
  simp [sheetAnniversary,annualSheetFee,communicationSheet,changedSheet]

abbrev countedPanel (months approved : Nat) (underFederalRules : Bool) :=
  months = 12 ∧ underFederalRules ∧ panelThreshold approved approved 1

--@ 32387 32389 | 委员会须依法制定联邦一致的十二个月名册计入规则，单州十五人不能与窗外一人合并过线 | 输入已按适用联邦计数规则去重，只比较同一窗口和错误扩至十三月的计算，不裁定起点或跨州路线
theorem panelWindow :
    ¬countedPanel 12 15 true ∧ ¬countedPanel 13 16 true ∧
    countedPanel 12 16 true ∧ ¬countedPanel 12 16 false := by decide

inductive Registry where
  | landscape | nurse | dental | pharmacy
  deriving DecidableEq
abbrev isOccupational : Registry → Bool
  | .landscape => true
  | .nurse | .dental | .pharmacy => false
abbrev nominalAnnual : Registry → Nat
  | .nurse => 17 * 500
  | .dental => 1250 + 1875 + (11-2)*1000
  | .pharmacy => 2250 + (13-1)*1050
  | .landscape => 500
abbrev memberOnlyPay (b : Registry) (member override9c : Bool) :=
  if member && override9c then 0 else nominalAnnual b
abbrev nursingBudget (receipts expenses : Nat) (override9c : Bool) :=
  memberOnlyPay .nurse true override9c + expenses ≤ receipts

--@ 19139 19057 19060 19064 19068 19071 19072 19074 | 护理、牙科、药房满编逐项读得成员年薪总数8500、12125、14850，若按§9(c)覆盖则成员报酬归零，护理费用仍受收入上限 | 仅条文优先模型，主席与秘书不同人，无空缺，非实际薪资调查；明确保留费用报销，未把原文差异宣称为现行未决冲突
theorem noCompensationOverride (receipts expenses : Nat) :
    nominalAnnual .nurse = 8500 ∧ nominalAnnual .dental = 12125 ∧ nominalAnnual .pharmacy = 14850 ∧
    memberOnlyPay .dental true true = 0 ∧ memberOnlyPay .pharmacy true true = 0 ∧
    ((nursingBudget receipts expenses true ∧ ¬nursingBudget receipts expenses false) ↔
      expenses ≤ receipts ∧ receipts < expenses + 8500) := by
  simp [nursingBudget,memberOnlyPay,nominalAnnual] <;> omega

abbrev landscapeChair (experienced lay regular : Nat) (member first : Bool) :=
  experienced = 4 ∧ lay = 1 ∧ 2 ≤ regular ∧ member ∧ first
abbrev publicEmployee258 (member duties : Bool) := member ∧ duties

--@ 19116 19117 19118 19139 19153 32091 32540 | 景观建筑四名十年资格者及一公众席，首例会主席须为成员；非成员秘书区别于成员，职务行为身份和监管资金路线各自判断 | §69假定收入足额，秘书五百为法条标称，若兼委员按§9(c)模型；§9C仅为c.258身份，职业与药房各举合规可分罚款
theorem boardRouting (k : Nat) :
    landscapeChair 4 1 2 true true ∧ ¬landscapeChair 4 1 2 false true ∧
    memberOnlyPay .landscape false true = 500 ∧ memberOnlyPay .landscape true true = 0 ∧
    publicEmployee258 true true ∧ ¬publicEmployee258 true false ∧
    occupationalFund (isOccupational .landscape) (5*k) = k ∧
    qualityFund (isOccupational .pharmacy) (5*k) = k := by
  simp [landscapeChair,memberOnlyPay,nominalAnnual,publicEmployee258,occupationalFund,qualityFund,isOccupational]


/- Cosmetology and barbering. Payments by clients, charges for supplies
   and compensation of students are separate transactions. -/
abbrev candidateSchool (diploma equivalent beyondAge : Bool) := diploma ∨ equivalent ∨ beyondAge
abbrev academy (privateSchool postSecondary : Bool) := privateSchool ∨ postSecondary
abbrev schoolPayments (service customer student amount cap : Nat) :=
  service = 0 ∧ customer = 0 ∧ student = 0 ∧ amount ≤ cap
abbrev costSign (inches : Nat) (conspicuous : Bool) := 2 ≤ inches ∧ conspicuous

--@ 32673 9634 9648 9667 32663 32675 9657 9676 | 合格中学后项目也入学校规制；不得向学生付服务报酬、向顾客收实训服务费，合理材料及门诊运作成本另列并公告 | 以美容护理和美甲两类对应学校为限，非单凭年龄取得办学资格，项目已获批、其他要件齐；成本上限为合理性外给，未推无限收费权
theorem practiceCharges (cap : Nat) :
    candidateSchool false false true ∧ ¬candidateSchool false false false ∧ academy false true ∧
    schoolPayments 0 0 0 cap cap ∧ ¬schoolPayments 0 0 0 (cap+1) cap ∧
    ¬schoolPayments 1 0 0 0 cap ∧ ¬schoolPayments 0 1 0 0 cap ∧
    ¬schoolPayments 0 0 1 0 cap ∧ costSign 2 true ∧ ¬costSign 1 true := by
  simp [candidateSchool,academy,schoolPayments,costSign]

abbrev authorizedService (licensed current withinScope : Bool) := licensed ∧ current ∧ withinScope
abbrev salonLocation (same movedNew transferred : Bool) :=
  (same ∨ movedNew) ∧ transferred = false
abbrev braidingExempt (onlyNatural : Bool) := onlyNatural = true
abbrev otherJurisdiction (licensed equivalent inconsistent supplement : Bool) :=
  licensed ∧ equivalent ∧ (inconsistent → supplement = true)
abbrev electroPermission (licensed physician : Bool) := licensed ∨ physician

--@ 32634 32664 32677 32688 32662 9634 | 迁店不能移用旧证，州雇员同样受本业范围限制；自然编发免规章，外辖区等值证可审查，合格本州医生有电解除毛特别例外 | 只检现行服务资格；外辖含外国，假定标准有不一致时实际要求补课，获准免试另定，编发仅限§87T所定义活动
theorem boundaryServices :
    salonLocation true false false ∧ ¬salonLocation false false false ∧ ¬salonLocation true false true ∧
    ¬authorizedService true true false ∧ ¬authorizedService true false true ∧ braidingExempt true ∧
    otherJurisdiction true true true true ∧ ¬otherJurisdiction true true true false ∧
    electroPermission false true ∧ ¬electroPermission false false := by decide

abbrev salonRenewal (filed due : Nat) (fee : Bool) := filed ≤ due ∧ fee
abbrev resumeSalon (paid issued : Bool) := paid ∧ issued
abbrev lateSalonQualification (years : Nat) (exam dual otherCurrent : Bool) :=
  3 < years ∧ (exam ∨ (dual ∧ otherCurrent))
abbrev demonstrator (months photos : Nat) (affidavits listed fee : Bool) :=
  fee ∧ (listed ∨ (3 ≤ months ∧ photos = 2 ∧ affidavits))

--@ 32645 32660 32679 | 届满当日缴费申请与恢复执业须获发新证分开；超过三年通常须实操考试，指定双证每两年续其一有例外；示范员另有已有资质路径 | 非先行纪律撤销，续期表合规；示范员普通路径含每家雇主公证声明，限获许前资格，未扩展可示范地点
theorem salonRenewalAndEntry (d : Nat) :
    salonRenewal d d true ∧ ¬resumeSalon true false ∧
    lateSalonQualification 4 false true true ∧ ¬lateSalonQualification 4 false true false ∧
    lateSalonQualification 4 true false false ∧ demonstrator 3 2 true false true ∧
    ¬demonstrator 2 2 true false true ∧ demonstrator 0 0 false true true := by
  simp [salonRenewal,resumeSalon,lateSalonQualification,demonstrator]

abbrev inspectionRequired (complaint injury hazard unsanitary : Bool) :=
  complaint ∧ (injury ∨ hazard ∨ unsanitary)
abbrev advertisingGround (licensed misleading : Bool) := licensed ∧ misleading
abbrev restoreShop (votes : Nat) (consistent : Bool) := 9 < 2*votes ∧ consistent
abbrev nonRenewalCause (paid appealed : Bool) := ¬(paid ∨ appealed)
abbrev shopReview (aggrieved refusal suspension cancellation : Bool) :=
  aggrieved ∧ (refusal ∨ suspension ∨ cancellation)

--@ 32650 32656 32682 19092 32659 32661 | 伤害或危险投诉触发必查，误导广告可成纪律事由，九席满会五票且合公共利益才入复权裁量，拒绝重发可求复核 | 仅所列投诉支，排除利益冲突，无缺席；已罚不缴亦不上诉构成拒续事由，非自动拒续，复核走30A §14
theorem complaintAndRestoration :
    inspectionRequired true true false false ∧ inspectionRequired true false true false ∧
    ¬inspectionRequired false false false true ∧ advertisingGround true true ∧
    restoreShop 5 true ∧ ¬restoreShop 4 true ∧ ¬restoreShop 5 false ∧
    nonRenewalCause false false ∧ ¬nonRenewalCause false true ∧ shopReview true true false false := by decide

abbrev barberMark (shop worker : Bool) := shop ∧ worker
abbrev salonPricing (core necessary advertised : Nat) (gender displayPrice : Bool) :=
  advertised = core + necessary ∧ gender = false ∧ displayPrice
abbrev animalBar (animal authorizedServiceAnimal : Bool) :=
  animal ∧ authorizedServiceAnimal = false

--@ 9639 9678 9637 9683 | 美容店示理发柱与理发店称美容院均需对应店证及人员，广告价含必要操作且不得依性别计价；服务动物排除于一般动物禁令 | 固定相同长度、难度、服务，不否定客观服务差异；仅检本规章，动物已另行确认依法可进入，场所为美容店、理发店校及电解办公室等
theorem priceAndAccess (basePrice required : Nat) (h : 0 < required) :
    ¬barberMark true false ∧ ¬barberMark false true ∧ barberMark true true ∧
    salonPricing basePrice required (basePrice+required) false true ∧
    ¬salonPricing basePrice required basePrice false true ∧
    ¬salonPricing basePrice required (basePrice+required) true true ∧
    animalBar true false ∧ ¬animalBar true true := by
  simp [barberMark,salonPricing,animalBar] <;> omega

abbrev trainingThreshold (hours months need minMonths : Nat) :=
  need ≤ hours ∧ minMonths ≤ months
abbrev additionalBarrier (required minimum attended : Nat) := minimum ≤ attended ∧ attended < required
abbrev brushTraining (licensedMonths cos aesthetics nail : Nat) :=
  6 ≤ licensedMonths ∧ (1000 ≤ cos ∨ 600 ≤ aesthetics ∨ 100 ≤ nail)

--@ 9643 9647 9654 9658 9673 9644 | 美容一千小时六个月、皮肤护理六百小时四个月、美甲百小时；前两类不得以额外课时挡考试，复习班门槛三选一 | 只测小时与最低期间，固定其他科目达标；学校持证满六个月且已按要求申报，复习与高级研修不同
theorem courseThresholds :
    trainingThreshold 1000 6 1000 6 ∧ ¬trainingThreshold 1100 5 1000 6 ∧
    trainingThreshold 600 4 600 4 ∧ ¬trainingThreshold 599 6 600 4 ∧
    additionalBarrier 1100 1000 1000 ∧ additionalBarrier 650 600 610 ∧
    brushTraining 6 0 0 100 ∧ ¬brushTraining 5 1000 0 0 ∧ ¬brushTraining 6 900 590 99 := by decide

abbrev minimumGroups (count size : Nat) := (count+size-1)/size
abbrev faculty (n instructors assistants : Nat) :=
  0 < instructors ∧ minimumGroups n 15 ≤ instructors + assistants
abbrev practiceRoom (n : Nat) := max 100 (n*20)
abbrev lectureSeats (n : Nat) := max 5 n
abbrev treatmentChairs (n : Nat) := 2*minimumGroups n 10
abbrev manicuringTables (n : Nat) := 5*minimumGroups n 10

--@ 9651 9670 9652 9671 9653 9672 | 两类学校诊室最低一百且每人二十平方英尺、座位最低五；师资按十五人进位，护理椅与美甲台每十人分别二、五件 | 假设注册和到课人数相等且正，首名合格教师不可由助教替代，其他讲员不折抵；仅选两项设备，不推完整设施合规
theorem teachingCapacity (n : Nat) :
    practiceRoom n = 20 * lectureSeats n ∧
    faculty 15 1 0 ∧ ¬faculty 16 1 0 ∧ faculty 16 1 1 ∧ ¬faculty 16 0 2 ∧
    treatmentChairs 11 = 4 ∧ manicuringTables 11 = 10 ∧ manicuringTables 10 = 5 := by
  constructor
  · unfold practiceRoom lectureSeats
    omega
  · decide

abbrev attendanceFile (daily progress exam : Bool) := daily ∧ progress ∧ exam
abbrev vocationalHours (program supervised onsite : Bool) := program ∧ supervised ∧ onsite
abbrev individualStorage (persons lockers : Nat) (properAttire : Bool) :=
  persons ≤ lockers ∧ properAttire
abbrev hoursSent (daily monthly progress : Bool) := daily ∧ monthly ∧ progress

abbrev salonDress (notTransparent washable chemical footwear : Bool) :=
  notTransparent ∧ (washable ∨ chemical) ∧ footwear

--@ 9642 9646 9655 9674 9656 9675 9638 | 美容护理颁证前逐日出勤、进度及考试，美甲逐日课时须逐月报；公立职校先核受督学时及场外执业限制，学生储物与着装另核 | 公立示例为尚未获证的在校生，场内和受督各为合规条件；两类学校须个人安全储物，服饰仅检规章所列标准，不推学校可放松
theorem studentRecords (n : Nat) :
    attendanceFile true true true ∧ ¬attendanceFile true true false ∧
    salonDress true false true true ∧ ¬salonDress false true true true ∧
    hoursSent true true true ∧ ¬hoursSent true false true ∧
    vocationalHours true true true ∧ ¬vocationalHours true true false ∧
    ¬vocationalHours true false true ∧ ¬individualStorage (n+1) n true ∧
    ¬individualStorage n n false := by
  simp [attendanceFile,hoursSent,vocationalHours,individualStorage,salonDress]

abbrev electroBond (enrolled : Nat) := if enrolled ≤ 24 then 10000 else 20000
abbrev schoolBond (manicure : Bool) := if manicure then 10000 else 20000
abbrev schoolEntry (city beforeInspection approved : Bool) := city ∧ beforeInspection ∧ approved
abbrev writtenPractice (blankForm actualBefore : Bool) := blankForm ∧ actualBefore

--@ 9623 9622 9640 9668 9679 | 电解学校第25名学生令保证额从一万升为二万，分别对应美甲及美容、理发学校所列金额；实训同意空表不能代替事先书面同意 | 美容及理发按各校指定数额，美甲经批准；另核市镇场地许可先于终检，非据保证额推断办学资格
theorem bondJump (n : Nat) :
    (electroBond n = schoolBond true ↔ n ≤ 24) ∧
    (electroBond n = schoolBond false ↔ 25 ≤ n) ∧
    ¬schoolEntry true false true ∧ writtenPractice true true ∧ ¬writtenPractice true false := by
  by_cases h : n ≤ 24 <;> simp [electroBond,schoolBond,h,schoolEntry,writtenPractice] <;> omega

abbrev relocation (lead : Nat) (newApplication : Bool) := 30 ≤ lead ∧ newApplication
abbrev electroInspection (done compliant : Bool) := done ∧ compliant
abbrev recordsDue (request protectedByLaw : Bool) := request ∧ protectedByLaw = false
abbrev separateAesthetics (alreadyCos newLicence : Bool) := alreadyCos ∧ newLicence

--@ 9621 9625 9650 | 电解学校及护理学校迁址至少提前三十日新申请，现有美容教学许可不免护理单独发证；电解校须先验，检查调阅不及依法保护材料 | 只比较地址改变，所有权改变及关闭的时间规则分别处理；固定已持美容许可增办护理，首验不等于发证
theorem movingSchools :
    relocation 30 true ∧ ¬relocation 29 true ∧ ¬relocation 40 false ∧
    separateAesthetics true true ∧ ¬separateAesthetics true false ∧
    ¬electroInspection false true ∧ recordsDue true false ∧ ¬recordsDue true true := by decide

abbrev advancedSeminar (privateEntity paid existingSchool association : Bool) :=
  privateEntity ∧ paid ∧ ¬(existingSchool ∨ association)
abbrev seminarInstructor (registered practitioner approved : Bool) :=
  registered ∨ (practitioner ∧ approved)
abbrev seminarDocs (current names copies licensedOnly callsSchool : Bool) :=
  current ∧ names ∧ copies ∧ licensedOnly ∧ callsSchool = false

--@ 9659 9660 9663 9664 9665 9666 | 私营收费高级研修区别于已有学校及非营利专业协会；获认定执业者也可任教，学员持证须存姓名与证件副本，广告限持证且不得称学校 | 既有有效外州证可纳入，课程另获许可；费用标牌两英寸以上且显著，不扩张实操服务收费
theorem advancedSeminars :
    advancedSeminar true true false false ∧ ¬advancedSeminar true true false true ∧
    ¬advancedSeminar true true true false ∧ seminarInstructor false true true ∧
    ¬seminarInstructor false true false ∧ seminarDocs true true true true false ∧
    ¬seminarDocs true true false true false ∧ ¬seminarDocs true true true true true ∧
    costSign 2 true ∧ ¬costSign 1 true := by decide

abbrev instructorElectro (schooling stateLicense exam : Bool) (recentYears : Nat) :=
  schooling ∧ stateLicense ∧ exam ∧ 2 ≤ recentYears
abbrev beginnerLaser (licensed : Bool) (practical theory : Nat) :=
  licensed ∧ 20 ≤ practical ∧ 10 ≤ theory
abbrev changeNameElectro (days : Nat) (proof written : Bool) := days ≤ 30 ∧ proof ∧ written

--@ 32641 9624 9681 9685 9684 | 电解含激光，普通教师需高中同等、本州有效证、连续两年实务及考试；从未从事激光者申请另要实作二十与理论十小时，改名通知三十日 | 仅资格材料与申报，课程已获准，未把课时当作批准或实作指南；可用婚前姓不免法定改名书面举证
theorem electroTraining :
    instructorElectro true true true 2 ∧ ¬instructorElectro false true true 2 ∧
    ¬instructorElectro true true true 1 ∧ beginnerLaser true 20 10 ∧
    ¬beginnerLaser true 29 9 ∧ ¬beginnerLaser false 20 10 ∧
    changeNameElectro 30 true true ∧ ¬changeNameElectro 31 true true := by decide

abbrev electroCE (years hours clinical : Nat) (exam : Bool) :=
  (years = 1 → 6 ≤ hours ∧ 3 ≤ clinical) ∧
  (years = 2 → 10 ≤ hours ∧ 6 ≤ clinical) ∧
  (years = 3 → 15 ≤ hours ∧ 8 ≤ clinical) ∧
  (4 ≤ years → 20 ≤ hours ∧ 10 ≤ clinical) ∧ (5 ≤ years → exam = true)
abbrev courseSponsor (relevant sponsored : Bool) := relevant ∧ sponsored
abbrev courseReconsider (denied written : Bool) (days : Nat) := denied ∧ written ∧ days ≤ 14
abbrev educationException (hardship written approved : Bool) := hardship ∧ written ∧ approved
abbrev evidenceRequest (written reasonable : Bool) := written ∧ reasonable

--@ 9631 9628 9630 9632 9629 9627 | 电解过期一至四年总课时及临床各有下限，五年以上另考；合格资助课程视为认可，拒绝审批后十四日书面复议，困难豁免和举证分开 | 整年，五年按四年以上文字累加，不裁断外州替代；临床指参与式，复议限课程或主办方，豁免需申请且批准
theorem returnElectro :
    electroCE 1 6 3 false ∧ electroCE 2 10 6 false ∧ ¬electroCE 3 15 7 false ∧
    electroCE 4 20 10 false ∧ ¬electroCE 5 20 10 false ∧ electroCE 5 20 10 true ∧
    courseSponsor true true ∧ ¬courseSponsor false true ∧
    courseReconsider true true 14 ∧ ¬courseReconsider true true 15 ∧
    ¬educationException true true false ∧ evidenceRequest true true ∧ ¬evidenceRequest false true := by
  simp [electroCE,courseSponsor,courseReconsider,educationException,evidenceRequest]


/- Board-specific powers and staffing. Do not round an annual count
   into a quarterly schedule or conflate assistance with membership. -/
abbrev sheetComposition (designees wage masters lay : Nat) :=
  designees = 2 ∧ wage = 2 ∧ masters = 2 ∧ lay = 1
abbrev termLimit (priorFull : Nat) := priorFull < 2
abbrev sheetOversight (division national : Bool) := division ∧ national
abbrev appraiserComposition (broker bank manager publicSeats professionals : Nat) :=
  broker = 1 ∧ bank = 1 ∧ manager = 1 ∧ publicSeats = 1 ∧ professionals = 5

--@ 19035 19036 19142 | 钣金七票含两名部门代表，估价九席五名估价师；同为两届限制，年度四会与六会底线不同，钣金监管还要求协作与教育标准 | 钣金只数连续完整任期，估价比较连续完整任期，无补任；钣金协作针对调查检查，教育须反映可接受全国标准
theorem boardThresholds (meetings : Nat) :
    (4 ≤ meetings ∧ ¬6 ≤ meetings ↔ meetings = 4 ∨ meetings = 5) ∧
    sheetComposition 2 2 2 1 ∧ ¬sheetComposition 1 2 2 2 ∧
    appraiserComposition 1 1 1 1 5 ∧ ¬appraiserComposition 2 1 0 1 5 ∧
    termLimit 1 ∧ ¬termLimit 2 ∧ ¬sheetOversight true false ∧ ¬sheetOversight false true := by
  simp [sheetComposition,appraiserComposition,termLimit,sheetOversight] <;> omega

abbrev electricityBusiness (n : Nat) := 2+9 < 2*n
abbrev actsOnAppeal (immediateInterest : Bool) := immediateInterest = false
abbrev verifiedExamRule (governor council specific conflict : Bool) :=
  governor ∧ council ∧ (specific → conflict = false)
abbrev plumbingAppointments (offices appointed : Nat) (governorChair : Bool) :=
  offices = 2 ∧ appointed = 7 ∧ governorChair
abbrev plumbingMeeting (designated actual necessary : Bool) (compensation : Nat) :=
  designated ∧ actual ∧ necessary ∧ compensation = 0

--@ 19083 19084 19151 | 电工上诉委员会沿用两名当然及九名任命成员，六人方可办事务，更少仅可休会；直接私益不得投票，考试特别规章须不冲突 | 满编，未将回避转化为法定人数减员，统一考试规则另需州长与参事会批准
theorem electricalAppeals (n : Nat) :
    (electricityBusiness n ↔ 6 ≤ n) ∧ ¬actsOnAppeal true ∧
    verifiedExamRule true true true false ∧ ¬verifiedExamRule true false false false ∧
    ¬verifiedExamRule true true true true := by
  simp [electricityBusiness,actsOnAppeal,verifiedExamRule] <;> omega

abbrev architectsPanel (experienced years publicSeats : Nat) (governorReport receipts expenses : Bool) :=
  experienced = 4 ∧ 10 ≤ years ∧ publicSeats = 1 ∧ governorReport ∧ receipts ∧ expenses

--@ 19088 19089 19090 19094 19096 19097 | 管工九席主席由州长指定而会期由委员定，建筑五席四名十年注册者须分列报告收支，两会均只报合理实际必要开支 | 建筑申报为年度对州长，管工含两名主管或其代表；会议及开支各项分别检验
theorem twoTradeBoards :
    plumbingAppointments 2 7 true ∧ ¬plumbingAppointments 2 7 false ∧
    plumbingMeeting true true true 0 ∧ ¬plumbingMeeting false true true 0 ∧
    ¬plumbingMeeting true true true 1 ∧
    architectsPanel 4 10 1 true true true ∧ ¬architectsPanel 4 9 1 true true true ∧
    ¬architectsPanel 4 10 1 true false true ∧ ¬architectsPanel 4 10 1 false true true ∧
    accountingExpense 0 true true ∧
    ¬accountingExpense 0 true false := by decide

abbrev homeSeats (a b c d : Nat) (owner : Bool) :=
  1000 ≤ a ∧ 1000 ≤ b ∧ 1000 ≤ c ∧ 150 ≤ d ∧ owner
abbrev auditPapers (single : Bool) (multiUnits : Nat) (condo : Bool) :=
  single ∨ (2 ≤ multiUnits ∧ multiUnits < 5) ∨ condo
abbrev brochureBySeller (firstWritten broker : Bool) := firstWritten ∧ broker = false
abbrev disclosureProcess (advance fees : Nat) := advance = 60 ∧ fees = 0

--@ 19146 19147 19148 32687 | 验屋委员会四名业者检查经历不能合计替代每席门槛；首次书面买约手册在无经纪时由卖方给，另有交割能源审计文件规章要求 | 四名均本州持证并满五年，业主常住资格另核；手册送印前六十日征询，能源文件不得另收费，§97A为制定规章指令
theorem inspectionBoardAndForms :
    homeSeats 1000 1000 1000 150 true ∧ ¬homeSeats 999 1001 1000 150 true ∧
    auditPapers false 4 false ∧ ¬auditPapers false 5 false ∧ auditPapers false 5 true ∧
    brochureBySeller true false ∧ ¬brochureBySeller true true ∧
    disclosureProcess 60 0 ∧ ¬disclosureProcess 60 1 := by decide

abbrev healthSeat (experience : Nat) (schoolConflict commercialInterest : Bool) :=
  7 ≤ experience ∧ ¬(schoolConflict ∨ commercialInterest)
abbrev footMeetings (month additional present : Nat) := month = 10 ∧ 6 ≤ additional ∧ 3 ≤ present
abbrev visionEligibility (years : Nat) (dispensing certified conflict : Bool) :=
  (if dispensing then 10 ≤ years else 5 ≤ years ∧ certified) ∧ conflict = false
abbrev visionCalendar (dispensing : Bool) (appoint organize : Nat) (bond : Bool) :=
  appoint = (if dispensing then 1 else 9) ∧ organize = 10 ∧ bond
abbrev vetBoard (years : Nat) (faculty selfSuccessor : Bool) :=
  5 ≤ years ∧ ¬(faculty ∨ selfSuccessor)
abbrev vetCalendar (appointed organized : Nat) (records : Bool) :=
  appointed < 12 ∧ organized = 2 ∧ records

--@ 19054 19055 19056 19077 19078 19079 | 足病专业席七年且禁学校与相关商业利益，十月组织会外再六会、三人法定；兽医五年但完整任期不可自继，次年二月组织 | 专业席其他条件具备，兽医十二月前任命、次年一月起任；两者仅报合理实际必要费用
theorem veterinaryAndFoot :
    healthSeat 7 false false ∧ ¬healthSeat 12 true false ∧
    footMeetings 10 6 3 ∧ ¬footMeetings 10 5 5 ∧ ¬footMeetings 10 8 2 ∧
    vetBoard 5 false false ∧ ¬vetBoard 5 false true ∧ vetCalendar 11 2 true ∧
    ¬vetCalendar 12 2 true ∧ accountingExpense 0 true true ∧ ¬accountingExpense 0 false true := by decide

--@ 19065 19066 19067 19101 19102 19103 | 验光师最近五年且须相应资格，配镜专业成员十年；一月和九月任命不同，十月组织及秘书保证相同 | 选定专业席，学校利益冲突依各自规定输入，两委员会实报合理必要费用，无薪酬
theorem visionBoards :
    visionEligibility 5 false true false ∧ ¬visionEligibility 5 true true false ∧
    ¬visionEligibility 5 false false false ∧ visionEligibility 10 true false false ∧
    visionCalendar true 1 10 true ∧ visionCalendar false 9 10 true ∧
    ¬visionCalendar true 9 10 true ∧ ¬visionCalendar false 9 10 false ∧
    ¬accountingExpense 1 true true ∧ accountingExpense 0 true true := by decide

abbrev medicineRule (elapsed : Nat) (approvedByThen : Bool) := elapsed ≤ 30 ∧ approvedByThen
abbrev medicineMeeting (m tue : Nat) := (m = 3 ∨ m = 7 ∨ m = 11) ∧ tue = 2
abbrev pharmacyMeeting (m tue : Nat) := (m = 1 ∨ m = 5 ∨ m = 10 ∨ m = 12) ∧ tue = 1
abbrev pharmacyComplaint (violation directed : Bool) := violation ∧ directed
abbrev pharmacyTraining (bothStandards extra : Bool) := bothStandards ∧ extra
abbrev nurseAssistant (years : Nat) (director approval : Bool) := 5 ≤ years ∧ director ∧ approval
abbrev boardCalendar (nursing : Bool) (n : Nat) (boston officers : Bool) :=
  officers ∧ (if nursing then 4 ≤ n else 2 ≤ n ∧ boston)

--@ 19044 19046 19073 19075 19076 | 医师委员会规则须提交后三十日内获批，例会在三七十一月第二周二；药房为一五十十二月第一周二，报告与受命投诉、培训另核 | 仅例会与审批窗口，未把逾期申请视为自动批准；药房代理培训两章与额外课程均要，投诉以委员会指示为条件
theorem healthBoardCalendar :
    medicineRule 30 true ∧ ¬medicineRule 31 true ∧ ¬medicineRule 30 false ∧
    medicineMeeting 7 2 ∧ ¬medicineMeeting 7 1 ∧ pharmacyMeeting 12 1 ∧ ¬pharmacyMeeting 12 2 ∧
    ¬pharmacyComplaint true false ∧ pharmacyComplaint true true ∧ ¬pharmacyTraining true false := by decide

abbrev nurseMember (yearsInDecade : Nat) (licensed working : Bool) :=
  8 ≤ yearsInDecade ∧ licensed ∧ working
abbrev nurseRules (curriculum teacherQualifications : Bool) := curriculum ∧ teacherQualifications

--@ 19057 19058 19059 19070 32602 | 护理年度四会与牙科波士顿二会均年度选举，护理执行助理任前注册五年须董事会批准；获批学校管理规则与程序规则分开 | 护理成员资格为最近十年八年经历，区别于执行助理；§81C课程与教师资格属必备事项
theorem nursingManagement :
    boardCalendar true 4 false true ∧ ¬boardCalendar true 3 true true ∧
    boardCalendar false 2 true true ∧ ¬boardCalendar false 2 false true ∧
    nurseAssistant 5 true true ∧ ¬nurseAssistant 5 true false ∧
    ¬nurseMember 5 true true ∧ nurseMember 8 true true ∧
    nurseRules true true ∧ ¬nurseRules true false ∧ ¬nurseRules false true := by decide

abbrev specialCall (midwife : Bool) (requests : Nat) (chair : Bool) :=
  chair ∨ (if midwife then 5 else 4) ≤ requests
abbrev healthQuorum (appointed present : Nat) := appointed < 2*present
abbrev disciplineShield (reproductive gender lawful standard : Bool) :=
  (reproductive ∨ gender) ∧ lawful ∧ standard
abbrev geneticReturn (terms gapMonths : Nat) := terms < 2 ∨ 12 ≤ gapMonths
abbrev geneticSchedule (n : Nat) (membersOfficers : Bool) := 2 ≤ n ∧ membersOfficers
abbrev geneticHearing (days : Nat) (danger : Bool) := danger ∧ days ≤ 7

--@ 19043 19047 | 满编五人自然疗法委员会三人有法定人数但成员提额外会需四，九人助产委员会两数均五；主席另可召开 | 额外会只论触发裁量，法定人数按任命数，未假设空缺仍用固定分母
theorem quorumNotCall (n : Nat) :
    ((healthQuorum 5 n ∧ ¬specialCall false n false) ↔ n = 3) ∧
    (healthQuorum 9 n ↔ specialCall true n false) ∧ specialCall true 0 true := by
  simp [healthQuorum,specialCall] <;> omega

--@ 19037 19038 19039 | 遗传咨询委员会两届后离任一年再具资格，每年至少两会不能替代危急简易停证七日听证；两类受保护服务均要本州合法与符合标准 | 合格执照人，固定无独立处分事由，§105仅限本州机关，服务分类据c.12 §11I½另核，不推域外执业权
theorem protectedCounselling (reproductive gender : Bool) :
    (disciplineShield reproductive gender true true ↔ reproductive ∨ gender) ∧
    ¬disciplineShield true true false true ∧ ¬disciplineShield true true true false ∧
    geneticSchedule 2 true ∧ ¬geneticSchedule 1 true ∧ ¬geneticSchedule 3 false ∧
    geneticReturn 2 12 ∧ ¬geneticReturn 2 11 ∧ geneticHearing 7 true ∧ ¬geneticHearing 8 true := by
  simp [disciplineShield,geneticSchedule,geneticReturn,geneticHearing]

abbrev regionalBoard (shared : Nat) := 6+6 = 10 + shared
abbrev initialTerms (unassigned : Nat) := 3+3+3+unassigned = 10
abbrev workerApply (approved accepted completed : Bool) := (approved ∨ accepted) ∧ completed

--@ 19040 19041 19042 | 社区健康工作者十任命席，若六个区域与另六个代表角色各组内互异并共同覆盖十席，须跨组重合二人；初始三组三年级差只列九席，满会法定六 | 明示集合假设，非认定法规冲突或实际兼任；批准或接受课程完成只入可申请，未推自动认证
theorem communitySeats (s r : Nat) :
    (regionalBoard s ↔ s = 2) ∧ (initialTerms r ↔ r = 1) ∧
    healthQuorum 11 6 ∧ ¬healthQuorum 11 5 ∧
    workerApply false true true ∧ workerApply true false true ∧ ¬workerApply true true false := by
  simp [regionalBoard,initialTerms,healthQuorum,workerApply] <;> omega

abbrev massageSchool (curriculum licensed : Bool) := curriculum ∧ licensed
abbrev studentScope (school : Prop) (required title paid : Bool) := school ∧ required ∧ ¬(title ∨ paid)
abbrev teaching (school : Prop) (registered : Bool) := school ∧ registered
abbrev regularMassage (age hours letters relevant : Nat) :=
  18 ≤ age ∧ 500 ≤ hours ∧ 2 ≤ letters ∧ 1 ≤ relevant
abbrev outsideMassage (equivalent approved : Bool) := equivalent ∧ approved
abbrev massageRegister (displayed employee trained recognized : Bool) :=
  displayed ∧ employee ∧ trained ∧ recognized

--@ 32290 32291 32297 | 持证合规学校的必修实践不领报酬且不自称持证方入学生例外，授课者仍须独立持证 | 只检§228(b)(3)，无其他例外；学校经审查达到标准不等于已获发许可
theorem studentOrInstructor :
    studentScope (massageSchool true true) true false false ∧
    ¬studentScope (massageSchool true false) true false false ∧
    ¬studentScope (massageSchool true true) true false true ∧
    ¬teaching (massageSchool true true) false ∧ teaching (massageSchool true true) true := by decide

--@ 32292 32294 32298 32299 | 一般申请五百课时和推荐信资格分别核，实质等同的外州资质仍待裁量；营业地明示证书不替代广告培训与认可要求 | 个人资质及其余学历、品行、保险和考试条件另核；只检机构广告所选要件，未将§231历史路径当作一般许可
theorem massageAdvertising :
    regularMassage 18 500 2 1 ∧ ¬regularMassage 18 499 2 2 ∧ ¬regularMassage 18 500 2 0 ∧
    outsideMassage true true ∧ ¬outsideMassage true false ∧ massageRegister true true true true ∧
    ¬massageRegister true true false true ∧ ¬massageRegister false true true true := by decide

abbrev therapyRestrictions (months : Nat) (second reinstatedFlag : Bool) :=
  second ∨ (12 < months ∧ reinstatedFlag = false)
abbrev therapyBoard (therapy health operator customers : Nat) :=
  therapy = 3 ∧ health = 1 ∧ operator = 1 ∧ customers = 2
abbrev therapyAuthority (complaint investigated list code : Bool) :=
  (complaint → investigated = true) ∧ list ∧ code

--@ 19149 19150 32296 | 按摩七席含三名治疗师和两消费者，投诉必查并公开名单和制定伦理规则；保险索赔违规停证超过一年有就业限制，第二次另触永久撤证 | 固定保险索赔违规停证且从事列明单位工作，合并谓词只检查就业禁止，不概括其他行业，不消除短期无证执业禁令
theorem claimsRestriction (months : Nat) :
    (therapyRestrictions months false false ↔ 12 < months) ∧
    therapyRestrictions 6 true false ∧ ¬therapyRestrictions 12 false false ∧
    therapyBoard 3 1 1 2 ∧ ¬therapyBoard 4 1 1 1 ∧
    therapyAuthority true true true true ∧ ¬therapyAuthority true false true true ∧
    ¬therapyAuthority false false false true := by
  simp [therapyRestrictions,therapyBoard,therapyAuthority]


/- Composition and procedural rights across specialist boards. -/
abbrev meetRequest (support : Nat) (chair : Bool) (needed : Nat) := chair ∨ needed ≤ support
abbrev chairVote (tie : Bool) := tie = true
abbrev specialistMeet (attending quorum : Nat) := quorum ≤ attending
abbrev substituteTerms (priorFull monthsAway : Nat) := priorFull < 2 ∨ monthsAway ≥ 12
abbrev allMonths (months : Nat) := months = 12

--@ 19048 19050 19051 19052 | 四名委员请会足以达到营养及灌注要求，但四人到会仅满足后者法定人数；医助请会两人足够、到会五人，营养主席仅平票可投 | 区分召集与办理事务，四会补任后两完整任期规则按完整任期计，联合健康职业会每月开会，月份为有会议的不同月份数
theorem calledButShort :
    meetRequest 4 false 4 ∧ ¬specialistMeet 4 5 ∧ specialistMeet 4 4 ∧
    meetRequest 2 false 2 ∧ ¬meetRequest 2 false 4 ∧ ¬specialistMeet 2 5 ∧
    chairVote true ∧ ¬chairVote false ∧ substituteTerms 2 12 ∧ ¬substituteTerms 2 11 ∧
    allMonths 12 ∧ ¬allMonths 11 := by decide

abbrev psychologistSeats (licensed service publicMembers : Nat) :=
  licensed = 7 ∧ 4 ≤ service ∧ publicMembers = 2
abbrev psychologyAct (present assent : Nat) :=
  5 ≤ present ∧ assent ≤ present ∧ 5 ≤ assent
abbrev psychologyRemoval (cause written rights : Bool) (lead : Nat) :=
  cause ∧ written ∧ rights ∧ 30 ≤ lead
abbrev psychologySuccessor (fullTerm samePerson : Bool) := ¬(fullTerm ∧ samePerson)

--@ 19123 19124 19125 19126 | 心理学委员会七专业二公众且至少四卫生服务资格，五人到会足法定人数而发证、停证、撤证须全五人同意；完整任期禁接续，解职书面告知三十日 | 假定五名投票均有资格；听证权包括公开或不公开及律师，未推定须本人实际出席
theorem psychologyQuorum (assent : Nat) :
    (psychologyAct 5 assent ↔ assent = 5) ∧
    psychologistSeats 7 4 2 ∧ ¬psychologistSeats 7 3 2 ∧
    ¬psychologySuccessor true true ∧ psychologySuccessor false true ∧
    psychologyRemoval true true true 30 ∧ ¬psychologyRemoval true true false 30 ∧
    ¬psychologyRemoval true true true 29 := by
  simp [psychologyAct,psychologistSeats,psychologySuccessor,psychologyRemoval] <;> omega

abbrev socialSeats (underservedProfessional underservedLay : Nat) :=
  1 ≤ underservedProfessional ∧ 1 ≤ underservedLay
abbrev socialHearing (requested professionalNotice publication : Bool) :=
  requested → professionalNotice ∧ publication
abbrev socialMeeting (serving present months : Nat) := serving < 2*present ∧ months ≤ 6
abbrev socialProtection (requestedAssistance goodFaith : Bool) := requestedAssistance ∧ goodFaith

--@ 19128 19129 19130 19131 19132 | 社工会专业与公众各至少一人代表服务不足人口；补任不占两完整届，罢免听证请求触发双渠道公告；按在任过半，受请协助须善意才受保护 | 仅受请协助所生诉因，无其他豁免，七人在任与九人在任分别比较；费用限合理实际所需
theorem socialReview :
    socialSeats 1 1 ∧ ¬socialSeats 2 0 ∧ ¬socialSeats 0 2 ∧ termLimit 1 ∧ ¬termLimit 2 ∧
    socialHearing true true true ∧ ¬socialHearing true true false ∧
    socialMeeting 7 4 6 ∧ ¬socialMeeting 9 4 6 ∧ ¬socialMeeting 7 4 7 ∧
    socialProtection true true ∧ ¬socialProtection true false ∧
    accountingExpense 0 true true ∧ ¬accountingExpense 1 true true := by decide

abbrev audiologyPanel (s a publicMembers : Nat) := s = 2 ∧ a = 2 ∧ publicMembers = 1
abbrev hearingPanel (voters advisors : Nat) := voters = 5 ∧ advisors = 1
abbrev speechGrant (assistant qualified passed : Bool) := qualified ∧ (assistant ∨ passed)
abbrev rulesForProfession (necessary consistent : Bool) := necessary ∧ consistent
abbrev annualList (request practitioners apprentices : Bool) := request → practitioners ∧ apprentices

--@ 19133 19134 19135 19143 19144 | 言语听力委员会为二加二加一，助听器会另有一名无表决权顾问；专业执照须通过考试，助手证书只在本款考察资格；助听器年度名册含学徒 | 发证资格由主管认定，不推助手免除其他考试；规则限必要且合法，名册依请求提供，不等同自动公开
theorem hearingPanels :
    audiologyPanel 2 2 1 ∧ hearingPanel 5 1 ∧ ¬hearingPanel 6 0 ∧
    speechGrant true true false ∧ ¬speechGrant false true false ∧
    rulesForProfession true true ∧ ¬rulesForProfession true false ∧
    annualList true true true ∧ ¬annualList true true false := by decide

abbrev mentalSeats (professional publicCount : Nat) :=
  professional = 12 ∧ publicCount = 3 ∧ professional+publicCount = 15
abbrev mentalQuorum (professionals lay : Nat) := 15 < 2*(professionals+lay) ∧ 1 ≤ lay
abbrev committeeEffective (yes : Nat) (board : Bool) := 3 < 2*yes ∧ board
abbrev mentalApproved (reasoned written : Bool) (rejectDay : Option Nat) :=
  ¬(reasoned ∧ written ∧ rejectDay.getD 16 ≤ 15)
abbrev annualEducationMaximum (publicEmployee : Bool) (years : Nat) :=
  years * (if publicEmployee then 15 else 30)

--@ 19136 19137 19140 | 心理健康联合会满席十二业者三公众，八人多数仍须公众在场；初始错届文字五三三与满编差四；专业标准须委员会及总会双批准 | 固定全员已任命，无回避，不认定新席如何错届；委员会三人，赞成数为有资格者，不消灭总会自行发起权
theorem publicQuorum (p : Nat) :
    mentalSeats 12 3 ∧ (5+3+3+4 : Nat) = 15 ∧
    ¬mentalQuorum 8 0 ∧ (mentalQuorum p 1 ↔ 7 ≤ p) ∧
    committeeEffective 2 true ∧ ¬committeeEffective 3 false ∧ ¬committeeEffective 1 true := by
  simp [mentalSeats,mentalQuorum,committeeEffective] <;> omega

--@ 19140 19044 | 同样审查机关沉默，心理健康规则十五日未书面说明驳回即视批准，医学规则三十日内未批准则视否；前者继续教育政府雇员平均上限减半 | 分别完成各自提交，未解决§90中director称呼指涉；整个许可期间均为同一就业状态，课时为监管上限而非必修量
theorem oppositeDefaults (n : Nat) :
    mentalApproved false false none ∧ ¬medicineRule 30 false ∧
    ¬mentalApproved true true (some 15) ∧ mentalApproved true true (some 16) ∧
    annualEducationMaximum false n = 2 * annualEducationMaximum true n := by
  simp [mentalApproved,medicineRule,annualEducationMaximum] <;> omega

abbrev homeAdministratorBoard (professionals other nonproprietary : Nat) :=
  professionals = 5 ∧ 1 ≤ nonproprietary ∧ professionals + other ≤ 5
abbrev adminCalendar (regular : Nat) (membersChosen : Bool) := 2 ≤ regular ∧ membersChosen
abbrev feesRemitted (gross returned sent : Nat) := returned + sent = gross
abbrev appointmentCompensation (overrideSalary : Bool) (units : Nat) := if overrideSalary then 0 else 25*units
abbrev nominalExpenses (fraction full actual receipts : Nat) :=
  25*(fraction+full)+actual ≤ receipts

--@ 19120 19121 19122 19139 | 护理机构管理委员会五专席含非营利性质机构管理者，全会不得另增同职成员；首例会选举，未退费按月上缴 | 比较§75按日或不足一日均25元且受收入约束的标称公式，§9(c)优先模型排除委员薪酬，不推实付
theorem administratorBoard (full remainder : Nat) :
    homeAdministratorBoard 5 0 1 ∧ ¬homeAdministratorBoard 5 1 1 ∧
    adminCalendar 2 true ∧ ¬adminCalendar 1 true ∧
    feesRemitted (full+remainder) full remainder ∧
    (nominalExpenses 1 full 0 (25*full+remainder) ↔ 25 ≤ remainder) ∧
    appointmentCompensation true (full + 1) = 0 := by
  simp [homeAdministratorBoard,adminCalendar,feesRemitted,nominalExpenses,appointmentCompensation] <;> omega

abbrev adminExposure (manages title licensed : Bool) (assistant : Prop) :=
  (title ∨ (manages ∧ ¬assistant)) ∧ licensed = false
abbrev protectedWork (employee direct supervisorLicensed : Bool) :=
  employee ∧ direct ∧ supervisorLicensed
abbrev facilitySupervision (held licensed : Bool) := held ∧ licensed
abbrev adminPenalty (fine months : Nat) :=
  (fine = 0 ∨ 500 ≤ fine) ∧ months ≤ 6 ∧ (0 < fine ∨ 0 < months)

--@ 32101 32102 32110 32111 | 共享管理仍可入定义，合规直接受督雇员工作例外与冒称持证不同；设施须有持证监管人，罚金至少五百或监禁至多半年可并用 | 只考虑§116限制，固定公卫许可护理设施，无其他抗辩，金额零表示未选，未将工作例外扩大至自称持证
theorem supervisedManagement :
    facilitySupervision true true ∧ ¬facilitySupervision true false ∧
    ¬adminExposure true false false (protectedWork true true true) ∧
    adminExposure true true false (protectedWork true true true) ∧
    adminExposure true false false (protectedWork true false true) ∧
    adminPenalty 500 0 ∧ adminPenalty 0 6 ∧ adminPenalty 500 6 ∧ ¬adminPenalty 499 0 := by decide

abbrev adminIntern (months leadWeeks beds : Nat) (licensed suitable : Bool) :=
  months ≥ 3 ∧ leadWeeks ≥ 2 ∧ beds ≥ 50 ∧ licensed ∧ suitable
abbrev adminApp (sworn fee grade passed : Bool) := sworn ∧ fee ∧ grade ∧ passed
abbrev noTestAdmin (valid equivalent otherwiseQualified : Bool) := valid ∧ equivalent ∧ otherwiseQualified
abbrev adminOrdinary (notice hearing finding : Bool) := ¬(notice ∧ hearing ∧ finding)
abbrev adminReview (adverse timely : Bool) := adverse ∧ timely
abbrev adminRegister (applicant exam rejected : Bool) := applicant ∧ exam ∧ rejected
abbrev adminRevoke (cause notice hearing necessary : Bool) := cause ∧ notice ∧ hearing ∧ necessary

--@ 32104 32105 32107 | 护理机构管理人初领须三个月、提前两周举证、五十核准床位与监督，通常宣誓缴费合格通过考试，外辖等值仍须其他资格 | 只检列明门槛，外辖免试为裁量，未免其他条件；床位看授权容量而非入住
theorem administratorEntry :
    adminIntern 3 2 50 true true ∧ ¬adminIntern 3 1 60 true true ∧
    ¬adminIntern 4 2 49 true true ∧ adminApp true true true true ∧ ¬adminApp true true true false ∧
    noTestAdmin true true true ∧ ¬noTestAdmin true true false := by decide

--@ 32105 32106 32108 32109 | 一般年度续证例外要通知听证及法定事由，决定复核要及时请求；登记册须记考试和拒绝字段，投诉撤证另需必要性 | 区别证书七月一日续期与不可转让执照，未补写规章期限；登记册变量表示字段齐，不表示申请被拒
theorem administratorRecord :
    adminOrdinary true false true ∧ ¬adminOrdinary true true true ∧
    adminReview true true ∧ ¬adminReview true false ∧ adminRegister true true true ∧
    ¬adminRegister true true false ∧ adminRevoke true true true true ∧
    ¬adminRevoke true true true false := by decide


end MA.Trade55.Trade
#print axioms MA.Trade55.Trade.disciplineVotes
#print axioms MA.Trade55.Trade.distinctProceedings
#print axioms MA.Trade55.Trade.waiverNotAuthority
#print axioms MA.Trade55.Trade.trustRouting
#print axioms MA.Trade55.Trade.emergencyHearing
#print axioms MA.Trade55.Trade.restorationFee
#print axioms MA.Trade55.Trade.retailCarveout
#print axioms MA.Trade55.Trade.helpRequest
#print axioms MA.Trade55.Trade.educationRoutes
#print axioms MA.Trade55.Trade.practiceStart
#print axioms MA.Trade55.Trade.renewalMilestones
#print axioms MA.Trade55.Trade.sealCharges
#print axioms MA.Trade55.Trade.buildingVolume
#print axioms MA.Trade55.Trade.retiredArchitect
#print axioms MA.Trade55.Trade.enforcementRoutes
#print axioms MA.Trade55.Trade.disasterAssistance
#print axioms MA.Trade55.Trade.landscapeRoutes
#print axioms MA.Trade55.Trade.landscapeTitle
#print axioms MA.Trade55.Trade.perceivedIndependence
#print axioms MA.Trade55.Trade.brokerContexts
#print axioms MA.Trade55.Trade.appraisalIntake
#print axioms MA.Trade55.Trade.apprenticeAppraiser
#print axioms MA.Trade55.Trade.nonresident
#print axioms MA.Trade55.Trade.existingCredit
#print axioms MA.Trade55.Trade.individualCapacity
#print axioms MA.Trade55.Trade.appraisalReview
#print axioms MA.Trade55.Trade.appraisalRecords
#print axioms MA.Trade55.Trade.managementPanel
#print axioms MA.Trade55.Trade.ownershipGap
#print axioms MA.Trade55.Trade.sharedOfficer
#print axioms MA.Trade55.Trade.managementRemedies
#print axioms MA.Trade55.Trade.inspectorRoutes
#print axioms MA.Trade55.Trade.distinctInspections
#print axioms MA.Trade55.Trade.trainingBusiness
#print axioms MA.Trade55.Trade.homeCoverage
#print axioms MA.Trade55.Trade.inspectorFeeLedger
#print axioms MA.Trade55.Trade.inspectorRelicensing
#print axioms MA.Trade55.Trade.providerLimits
#print axioms MA.Trade55.Trade.roofContents
#print axioms MA.Trade55.Trade.homeInvestigation
#print axioms MA.Trade55.Trade.homeEnforcement
#print axioms MA.Trade55.Trade.apprenticeSlots
#print axioms MA.Trade55.Trade.sheetAdmission
#print axioms MA.Trade55.Trade.firmTypes
#print axioms MA.Trade55.Trade.sheetRenewalSplit
#print axioms MA.Trade55.Trade.sheetReceipts
#print axioms MA.Trade55.Trade.sheetPermits
#print axioms MA.Trade55.Trade.publicProjects
#print axioms MA.Trade55.Trade.electricCredit
#print axioms MA.Trade55.Trade.contractorEducation
#print axioms MA.Trade55.Trade.electricalStartClock
#print axioms MA.Trade55.Trade.electricalRecognition
#print axioms MA.Trade55.Trade.militaryCredits
#print axioms MA.Trade55.Trade.twoExamPeriods
#print axioms MA.Trade55.Trade.electricalEntity
#print axioms MA.Trade55.Trade.electricalMultiplier
#print axioms MA.Trade55.Trade.cardAndStatus
#print axioms MA.Trade55.Trade.rulesAndOrders
#print axioms MA.Trade55.Trade.boardDocuments
#print axioms MA.Trade55.Trade.boardReceipts
#print axioms MA.Trade55.Trade.engineeringFile
#print axioms MA.Trade55.Trade.engineeringCredit
#print axioms MA.Trade55.Trade.trainingCertificates
#print axioms MA.Trade55.Trade.temporarySpans
#print axioms MA.Trade55.Trade.lineDetermination
#print axioms MA.Trade55.Trade.supervisionChain
#print axioms MA.Trade55.Trade.adoptedPlans
#print axioms MA.Trade55.Trade.julyIsNotAuthority
#print axioms MA.Trade55.Trade.summaryNotAutomatic
#print axioms MA.Trade55.Trade.restorationAndReview
#print axioms MA.Trade55.Trade.differentBoardActs
#print axioms MA.Trade55.Trade.meetingAndLayMember
#print axioms MA.Trade55.Trade.choseReview
#print axioms MA.Trade55.Trade.preNeedProcedure
#print axioms MA.Trade55.Trade.funeralCompact
#print axioms MA.Trade55.Trade.personnel
#print axioms MA.Trade55.Trade.funeralOwnership
#print axioms MA.Trade55.Trade.funeralRevival
#print axioms MA.Trade55.Trade.funeralPremisesAndAuthority
#print axioms MA.Trade55.Trade.pricingOrder
#print axioms MA.Trade55.Trade.transferNotCancellation
#print axioms MA.Trade55.Trade.protectedAmendments
#print axioms MA.Trade55.Trade.substitution
#print axioms MA.Trade55.Trade.separateCooling
#print axioms MA.Trade55.Trade.trustDeadlines
#print axioms MA.Trade55.Trade.educationRetention
#print axioms MA.Trade55.Trade.partialEducation
#print axioms MA.Trade55.Trade.brokerProjections
#print axioms MA.Trade55.Trade.brokerChangeInvisible
#print axioms MA.Trade55.Trade.individualEngagement
#print axioms MA.Trade55.Trade.brokerageReach
#print axioms MA.Trade55.Trade.brokerExceptions
#print axioms MA.Trade55.Trade.corporateTransition
#print axioms MA.Trade55.Trade.reciprocalBroker
#print axioms MA.Trade55.Trade.dualAgencyBoundary
#print axioms MA.Trade55.Trade.brokerQuorum
#print axioms MA.Trade55.Trade.accountingBoard
#print axioms MA.Trade55.Trade.examNotCertificate
#print axioms MA.Trade55.Trade.crossStateCPA
#print axioms MA.Trade55.Trade.provisionalFirm
#print axioms MA.Trade55.Trade.proportionalDamages
#print axioms MA.Trade55.Trade.cpaCivilRights
#print axioms MA.Trade55.Trade.cpaReports
#print axioms MA.Trade55.Trade.reviewDisclosure
#print axioms MA.Trade55.Trade.inactiveAccountant
#print axioms MA.Trade55.Trade.professionalStatus
#print axioms MA.Trade55.Trade.sheetAnnualRate
#print axioms MA.Trade55.Trade.panelWindow
#print axioms MA.Trade55.Trade.noCompensationOverride
#print axioms MA.Trade55.Trade.boardRouting
#print axioms MA.Trade55.Trade.practiceCharges
#print axioms MA.Trade55.Trade.boundaryServices
#print axioms MA.Trade55.Trade.salonRenewalAndEntry
#print axioms MA.Trade55.Trade.complaintAndRestoration
#print axioms MA.Trade55.Trade.priceAndAccess
#print axioms MA.Trade55.Trade.courseThresholds
#print axioms MA.Trade55.Trade.teachingCapacity
#print axioms MA.Trade55.Trade.studentRecords
#print axioms MA.Trade55.Trade.bondJump
#print axioms MA.Trade55.Trade.movingSchools
#print axioms MA.Trade55.Trade.advancedSeminars
#print axioms MA.Trade55.Trade.electroTraining
#print axioms MA.Trade55.Trade.returnElectro
#print axioms MA.Trade55.Trade.boardThresholds
#print axioms MA.Trade55.Trade.electricalAppeals
#print axioms MA.Trade55.Trade.twoTradeBoards
#print axioms MA.Trade55.Trade.inspectionBoardAndForms
#print axioms MA.Trade55.Trade.veterinaryAndFoot
#print axioms MA.Trade55.Trade.visionBoards
#print axioms MA.Trade55.Trade.healthBoardCalendar
#print axioms MA.Trade55.Trade.nursingManagement
#print axioms MA.Trade55.Trade.quorumNotCall
#print axioms MA.Trade55.Trade.protectedCounselling
#print axioms MA.Trade55.Trade.communitySeats
#print axioms MA.Trade55.Trade.studentOrInstructor
#print axioms MA.Trade55.Trade.massageAdvertising
#print axioms MA.Trade55.Trade.claimsRestriction
#print axioms MA.Trade55.Trade.calledButShort
#print axioms MA.Trade55.Trade.psychologyQuorum
#print axioms MA.Trade55.Trade.socialReview
#print axioms MA.Trade55.Trade.hearingPanels
#print axioms MA.Trade55.Trade.publicQuorum
#print axioms MA.Trade55.Trade.oppositeDefaults
#print axioms MA.Trade55.Trade.administratorBoard
#print axioms MA.Trade55.Trade.supervisedManagement
#print axioms MA.Trade55.Trade.administratorEntry
#print axioms MA.Trade55.Trade.administratorRecord

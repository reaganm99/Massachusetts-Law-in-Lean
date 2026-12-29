import Std
namespace MA.HealthTrade56.HealthTrade
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section66B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter13/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section129A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section129B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12E%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12G%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12N%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12Q%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section135A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section135B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section135C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section144A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section144B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section153
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section154
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section162
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section163
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section164
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section164A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section165
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section166
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section167
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section168
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section169
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section170
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section171
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section172
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section172A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23J%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23M%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23P%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23P%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section23Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section24H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section252
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section253
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section254
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section255
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section256
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section257
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section258
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section259
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section260
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section261
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section262
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section263
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section264
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section290
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section291
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section292
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section293
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section294
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section295
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section296
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section297
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section36E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section39J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section42C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section42D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section45A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section45B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section45C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section51%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section52H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section55A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section56E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section58A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section58B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section59A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5F%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section5O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section66B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section66C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section68A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section68B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section68C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section72A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section73M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section74A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section74C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section74D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section74E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section76A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section76B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section80K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section81B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section9K
-- https://www.mass.gov/regulations/243-CMR-200-licensing-and-the-practice-of-medicine
-- https://www.mass.gov/regulations/247-CMR-1000-disciplinary-proceedings
-- https://www.mass.gov/regulations/247-CMR-1100-registration-under-the-controlled-substances-act-mgl-c94c
-- https://www.mass.gov/regulations/247-CMR-1300-registration-requirements-and-minimal-professional-standards-for-nuclear-pharmacies
-- https://www.mass.gov/regulations/247-CMR-400-personal-registration-renewal-continuing-education-requirement
-- https://www.mass.gov/regulations/247-CMR-600-licensure-of-pharmacies
-- https://www.mass.gov/regulations/259-CMR-200-general-provisions
-- https://www.mass.gov/regulations/259-CMR-300-occupational-therapists
-- https://www.mass.gov/regulations/259-CMR-400-athletic-trainers
-- https://www.mass.gov/regulations/259-CMR-500-physical-therapists
-- https://www.mass.gov/regulations/259-CMR-600-physical-therapy-facilities
-- https://www.mass.gov/regulations/259-CMR-700-continuing-competence
-- https://www.mass.gov/regulations/263-CMR-300-licensure-of-individual-physician-assistants
-- https://www.mass.gov/regulations/263-CMR-500-scope-of-practice-employment-of-physician-assistants-and-standards-of-conduct
-- https://www.mass.gov/regulations/274-CMR-300-licensed-certified-professional-midwife-licensure-requirements

/- Consent, disclosure and access.  Ages in completed years. -/
abbrev independentCare (apart manages : Bool) := apart ∧ manages
abbrev generalMinor (pregnantBelief independent : Bool) (termination sterilization : Bool) :=
  (pregnantBelief ∨ independent) ∧ termination = false ∧ sterilization = false
abbrev extraSignature (age : Nat) (everMarried parent judge : Bool) :=
  16 ≤ age ∨ everMarried ∨ parent ∨ judge
abbrev abortionPath (age : Nat) (patient parent judge : Bool) :=
  patient ∧ extraSignature age false parent judge
abbrev isolatedF (age : Nat) (patient parent judge : Bool) :=
  abortionPath age patient parent judge ∧ (generalMinor true false true false ∨ parent ∨ judge)

--@ 32139 32156 | 非紧急、未婚且怀孕的未成年人中，错把§12F单独同意限制继续叠加于§12R时，恰漏掉已满十六岁并本人同意且无额外签名或裁定者；绝育无此优先例外 | 只比书面知情同意与附加同意门槛，父母一方或监护人一人即足，已判断能力与适应性；绝育另核本人知情书面同意
theorem priorityLoss (age : Nat) (patient parent judge : Bool) (minor : age < 18) :
    ((abortionPath age patient parent judge ∧ ¬isolatedF age patient parent judge) ↔
      (age = 16 ∨ age = 17) ∧ patient ∧ parent = false ∧ judge = false) ∧
    ¬generalMinor true false false true ∧
    ¬abortionPath 16 false true false ∧ abortionPath 15 true true false := by
  cases patient <;> cases parent <;> cases judge <;>
    simp [isolatedF,abortionPath,extraSignature,generalMinor] <;> omega

abbrev bypass (unable elect incest mature capable best : Bool) :=
  (unable ∨ elect ∨ incest) ∧ ((mature ∧ capable) ∨ (mature = false ∧ best))

--@ 32156 | 选择不求父母同意可单独启动司法替代，未成熟者按最佳利益，成熟者须能知情同意 | 未满十六且从未结婚，已向Superior Court提出申请并完成适当听证；最佳利益指施行手术，未判定谁成熟
theorem bypassBranches (mature capable best : Bool) :
    (bypass false true false mature capable best ↔ if mature then capable = true else best = true) ∧
    bypass false false true false false true ∧ ¬bypass false false false true true true ∧
    abortionPath 15 true false true := by
  cases mature <;> simp [bypass,abortionPath,extraSignature]

abbrev diseaseOnly (risk related : Bool) := risk ∧ related
abbrev mayRelease (written order : Bool) := written ∨ order
abbrev notifyRisk (life limb : Bool) := life ∨ limb
abbrev emergencyProtection (life limb mental : Bool) := life ∨ limb ∨ mental
abbrev sterilizationViolation (emergency knowledgeableWritten : Bool) := emergency = false ∧ knowledgeableWritten = false

--@ 32139 32160 | 分居与自理财务须并具；暴露风险通道限关联诊疗；精神安危触发紧急免赔未必触发生命肢体通知，通知不开放全档；非紧急绝育另查书面 | 仅§12F各自独立事由，危险传染病合理认知，医师医院合格，不以通知代替公开许可，§12W固定医师目的行为
theorem separateDuties (life limb mental : Bool) :
    ¬ independentCare true false ∧ independentCare true true ∧
    ¬ diseaseOnly true false ∧ diseaseOnly true true ∧
    ((emergencyProtection life limb mental ∧ ¬notifyRisk life limb) ↔
      life = false ∧ limb = false ∧ mental) ∧
    notifyRisk false true ∧ ¬mayRelease false false ∧ mayRelease false true ∧
    sterilizationViolation false false ∧ ¬ sterilizationViolation true false := by
  cases life <;> cases limb <;> cases mental <;> decide

abbrev dependency (age physicians : Nat) (maintenance : Bool) :=
  12 ≤ age ∧ age < 18 ∧ 2 ≤ physicians ∧ maintenance = false
abbrev discharge (age : Nat) (overdose : Bool) := age < 18 ∧ overdose
abbrev completeDischarge (notice minorCopy adultCopy available access : Bool) :=
  notice ∧ minorCopy ∧ adultCopy ∧ (available → access)

--@ 32136 32137 | 两医师认定且非美沙酮维持时，成瘾诊疗自行同意与过量出院通知并存的年龄为十二至十七；社工不可得只影响转介义务 | 固定两种事实皆有、合格出院主体与合规通知途径，不把同意当作披露授权；不判断联邦保密限制
theorem dischargeOverlap (age : Nat) :
    ((dependency age 2 false ∧ discharge age true) ↔ 12 ≤ age ∧ age ≤ 17) ∧
    ¬dependency 12 1 false ∧ ¬dependency 12 2 true ∧ discharge 11 true ∧
    completeDischarge true true true false false ∧ ¬completeDischarge true true true true false ∧
    ¬completeDischarge true false true false false := by
  simp [dependency,discharge,completeDischarge] <;> omega

abbrev protectedRescue (opioid paid : Bool) (gross willful wanton : Bool) :=
  (opioid ∨ paid = false) ∧ gross = false ∧ willful = false ∧ wanton = false

--@ 32140 32158 | 同为善意急救，针对合理相信的阿片过量用拮抗剂时，专条未列无偿条件；两路均排重大过失及故意或恣意失当 | 仅两条明列门槛，行为后果源自救助，不推有偿专业人员最终免责
theorem paidRescue (paid gross willful wanton : Bool) :
    (protectedRescue true paid gross willful wanton ∧ ¬protectedRescue false paid gross willful wanton) ↔
    paid ∧ gross = false ∧ willful = false ∧ wanton = false := by
  cases paid <;> cases gross <;> cases willful <;> cases wanton <;> decide

abbrev coveredTermination (intent liveBirth miscarriage : Bool) := intent ∧ liveBirth = false ∧ miscarriage = false
abbrev laterGround (life health lethal grave : Bool) := life ∨ health ∨ lethal ∨ grave
abbrev authority (week : Nat) (physician qualifiedOther : Bool) (ground : Prop) :=
  (week < 24 ∧ (physician ∨ qualifiedOther)) ∨ (24 ≤ week ∧ physician ∧ ground)
abbrev reviewBar (consistent agreed reviewOverride : Bool) := consistent ∧ agreed ∧ reviewOverride
abbrev interference (gov own consistent : Bool) := gov ∧ own ∧ consistent

--@ 32147 32148 32149 32150 32151 | 不含流产照护及活产目的；精神健康必要性独立足够，二十四周起仍须医师，替代职业只在此前，合规共同决定不得由医疗复核推翻，政府不得干预本人合规决定 | 固定可临床诊断、宫内着床，最佳专业判断与许可范围均满足；重症项已满足完整定义，患者或代理人同意，非完整施行许可
theorem clinicalBoundary (week : Nat) :
    ¬coveredTermination true true false ∧ ¬coveredTermination true false true ∧
    authority week true false (laterGround false true false false) ∧
    (authority week false true (laterGround false true false false) ↔ week < 24) ∧
    ¬authority 24 true false (laterGround false false false false) ∧
    reviewBar true true true ∧ ¬reviewBar false true true ∧
    interference true true true ∧ ¬interference false true true := by
  simp [coveredTermination,authority,laterGround,reviewBar,interference] <;> omega

abbrev procedureGate (week : Nat) (immediate consent obstetric : Bool) :=
  immediate ∨ (consent ∧ (24 ≤ week → obstetric = true))
abbrev equipmentRequired (week : Nat) (performed : Bool) := 24 ≤ week ∧ performed
abbrev timelyFacility (month day : Nat) := month < 9 ∨ (month = 9 ∧ day ≤ 1)

--@ 32151 32152 32153 | 即时紧急情形可排除§12P的书面及产科医院门槛，已按§12N施行仍须设施有生命支持设备；获准设施年报九月一日截止 | 仅§12P两门槛，不主张全面排除§12R；年报不以当年实际施行为前提，日期有效
theorem facilityAfterEmergency (week : Nat) :
    procedureGate week true false false ∧
    (procedureGate week false true false ↔ ¬equipmentRequired week true) ∧
    ¬procedureGate 24 false false true ∧ equipmentRequired 24 true ∧
    timelyFacility 9 1 ∧ ¬timelyFacility 9 2 := by
  simp [procedureGate,equipmentRequired,timelyFacility] <;> omega

abbrev surveillanceBan (date : Nat) (gender collect authorized separated identified : Bool) :=
  20251105 ≤ date ∧ (if gender && collect then identified ∧ authorized = false else separated ∨ identified)
abbrev aggregateDuty (aggregate fields : Bool) := aggregate ∧ fields

--@ 32154 32155 | 2025年11月5日起，依法授权例外只进入性别肯认照护的可识别资料收集分支，未解除传播禁令；终止妊娠汇总义务与个体监测禁令可并存 | 限州内、公共卫生专员、该两款同一可识别监测资料，旧日无此新增禁令不等于许可；未处理其他授权及私人资料
theorem shieldAmendment (date : Nat) :
    ((surveillanceBan date false true true false true ∧
      ¬surveillanceBan date true true true false true) ↔ 20251105 ≤ date) ∧
    surveillanceBan 20251105 true false true true false ∧
    ¬surveillanceBan 20251104 false true false true true ∧ aggregateDuty true true ∧
    ¬ surveillanceBan date false true false false false := by
  simp [surveillanceBan,aggregateDuty]


/- Professional relationships and reporting -/
inductive Discipline where
  | physician | nurse | practical | psychologist | socialWorker | other
  deriving DecidableEq
abbrev invalidRestraint (role : Discipline) (geo after : Bool) (months : Nat) :=
  role ≠ .other ∧ geo ∧ after ∧ months > 0
abbrev barredTestimonyClause (role : Discipline) (administrative judicial : Bool) :=
  role = .physician ∧ (administrative ∨ judicial)

--@ 32161 32126 32173 32577 32414 | 五类合格职业终止关系后地域执业限制即使一月也局部无效；医师签约禁止作证另有独立禁令 | 固定相应注册及职业关系，本模型只剔除限制条款，不裁断余款效力；other表示未在本组覆盖，非反向许可
theorem contractSeparation (r : Discipline) (months : Nat) (h : r ≠ .other) :
    (invalidRestraint r true true months ↔ 1 ≤ months) ∧
    ¬invalidRestraint r true false 1 ∧ ¬invalidRestraint r false true 1 ∧
    barredTestimonyClause .physician false true ∧ barredTestimonyClause .physician true false ∧
    ¬barredTestimonyClause .physician false false := by
  simp [invalidRestraint,barredTestimonyClause,h] <;> omega

abbrev protectedRefusal (employee scheduled written moral : Bool) :=
  employee ∧ scheduled ∧ written ∧ moral
abbrev applicantBar (listed applicantRefuses moral : Bool) := listed ∧ applicantRefuses ∧ moral
abbrev ultrasoundGate (possible actual supervision scopedCare : Bool) :=
  (possible ∨ actual) → supervision ∧ scopedCare

--@ 32145 | 所列专业申请人拒绝违背信念的协助受保护，不把员工拒绝参与手术的书面条件移给申请人 | 员工限安排该手术之机构，另有州资助机构等特别保障
theorem roleSpecific (written : Bool) :
    (applicantBar true true true ∧ ¬protectedRefusal true true written true ↔ written = false) := by
  cases written <;> decide

--@ 32415 | 怀孕仅属可能时已须同时有监督及法定范围内照护，落实妊娠并不改变这两项 | 仅妊娠相关超声，监督人员资格另已核实
theorem ultrasoundCondition (s c : Bool) :
    (ultrasoundGate true false s c ↔ ultrasoundGate false true s c) ∧
    (¬ultrasoundGate true false s c ↔ s = false ∨ c = false) := by
  cases s <;> cases c <;> decide

abbrev familyDx (consent incapacitated consistent : Bool) :=
  consent ∨ (incapacitated ∧ consistent)
abbrev agencyDisclosure (eligibility reporting recipient : Bool) :=
  (eligibility ∨ reporting) ∧ recipient
abbrev promiseDisclosure (promisor guardian minor good : Bool) :=
  (promisor ∨ (guardian ∧ minor)) ∧ good

--@ 32114 32141 32142 | 首诊认知症无同意时还须合理认定无能力且合法，法定报告免责任仍看受领机关；婚约告知家长须相对人为未成年且善意方有诽谤保护 | 限阿尔茨海默病家属告知含资源、§12G列举途径、§12法定病种，分别比较而不作互相授权
theorem disclosurePaths (inc lawful : Bool) :
    (familyDx false inc lawful ↔ inc ∧ lawful) ∧
    familyDx true false false ∧ agencyDisclosure false true true ∧
    ¬agencyDisclosure true false false ∧ promiseDisclosure true false false true ∧
    promiseDisclosure false true true true ∧ ¬promiseDisclosure false true false true := by
  simp [familyDx,agencyDisclosure,promiseDisclosure]

abbrev dogReport (hours : Nat) (inspectorExists toInspector : Bool) :=
  hours ≤ 24 ∧ inspectorExists = toInspector
abbrev medicarePolicy (posted prior : Bool) := posted ∧ prior
abbrev leadFacility (youngest : Nat) (authorized : Bool) := youngest < 6 ∧ authorized
abbrev mandatoryLicense (issuance renewal covered : Bool) := (issuance ∨ renewal) ∧ covered

--@ 32163 | 犬咬报告在二十四小时内交犬务官恰以事发地无动物监察员为条件 | 固定非机构接诊医师，交事发地二人之一，不分析多头报告
theorem practiceNotices (h : Nat) (hasInspector : Bool) :
    (dogReport h hasInspector false ↔ h ≤ 24 ∧ hasInspector = false) ∧
    dogReport 24 true true ∧ ¬dogReport 25 true true := by
  simp [dogReport]

--@ 32162 | 对适格病人诊前说明并不替代显著公示，任缺一项即少一项行为 | §2注册医师，Medicare assignment 政策，非对病人保险给付权的判断
theorem separateAssignment (posted prior : Bool) :
    (¬medicarePolicy posted prior ↔ posted = false ∨ prior = false) := by
  cases posted <;> cases prior <;> decide

--@ 32131 | 机构授权状态不变，最小就诊年龄逐年增大，恰过五岁时脱离该项铅筛查保障 | 取整数周岁，执业医师个人义务另查，未判铅筛查频次
theorem facilityCutoff (age : Nat) :
    (leadFacility age true ∧ ¬leadFacility (age+1) true ↔ age = 5) := by
  simp [leadFacility] <;> omega

--@ 32255 | 强制报告人续证仍须获告知，签署自己知悉义务及罚则的声明且交回，缺一仍欠步骤 | 固定119章§51A覆盖，已按要求告知，申请表载明是可选方式
theorem renewedObligation (renewed signed sentBack : Bool) :
    ((mandatoryLicense false renewed true → signed ∧ sentBack) ↔
        renewed = false ∨ (signed ∧ sentBack)) ∧ ¬mandatoryLicense false true false := by
  cases renewed <;> simp [mandatoryLicense]

abbrev facilityBlank (physician podiatrist dentist vet blank : Bool) :=
  (physician ∨ podiatrist ∨ dentist ∨ vet) ∧ blank
abbrev signatureOK (printed typed below : Bool) := (printed ∨ typed) ∧ below

--@ 32144 32281 32465 32485 | 医师、足医、牙医和兽医在医院诊所处方笺签名下方须印写或打字列名，仅有签名或位置错误均不足 | 固定各业注册、合法开具，below指紧接下方，未对私人笺及电子处方作判断
theorem printedNames (printed typed below : Bool) :
    facilityBlank true false false false true ∧ facilityBlank false true false false true ∧
    facilityBlank false false true false true ∧ facilityBlank false false false true true ∧
    ((signatureOK printed typed below ∧ ¬signatureOK printed false below) ↔
      printed = false ∧ typed ∧ below) := by
  cases printed <;> cases typed <;> cases below <;> decide

abbrev vaccineOld (doctorOrNurse program : Bool) := doctorOrNurse ∧ program
abbrev vaccineNew (qualified mandatory guidance program : Bool) :=
  qualified ∧ (mandatory ∨ guidance ∨ program)
abbrev vaccineByDate (date : Nat) (doctor qualified required guidance program : Bool) :=
  if date < 20251125 then vaccineOld doctor program else vaccineNew qualified required guidance program

--@ 32132 | 2025年11月25日起合格其他职业按卫生厅指引接种，虽不属公共项目亦进入新免责分支；未获资格不因指引补正 | 只对接种所致损害、无故意失当及重大过失，两版限同种行为，未裁断尾句修饰范围
theorem vaccineExpansion (date : Nat) :
    (vaccineByDate date false true false true false ↔ 20251125 ≤ date) ∧
    ¬vaccineByDate 20251125 false false false true false ∧
    vaccineByDate 20251124 true true false false true ∧
    vaccineByDate 20251125 false true true false false := by
  simp [vaccineByDate,vaccineOld,vaccineNew]

abbrev expenseDefense (licensed volunteer ordinary caused : Bool) :=
  licensed ∧ volunteer ∧ ordinary = false ∧ caused

--@ 32130 32307 | 合格医护与呼吸治疗师善意义务急救，通常业务外造成收治时另有医院费用保护，单纯在场不足 | 两职业授权范围分别按所引条款固定，志愿无偿，不处理独立过失限制
theorem expenseTrigger (ordinary caused : Bool) :
    (expenseDefense true true ordinary caused ↔ ordinary = false ∧ caused) ∧
    ¬expenseDefense true false false true ∧ ¬expenseDefense false true false true := by
  simp [expenseDefense]

/- Registration routes. -/
abbrev yearsTraining (years weeks : Nat) (equivalent : Bool) := (4 ≤ years ∧ 32 ≤ weeks) ∨ equivalent
abbrev educationGate (age pre years weeks : Nat) (equiv : Bool) :=
  18 ≤ age ∧ 2 ≤ pre ∧ yearsTraining years weeks equiv
abbrev examination (english written scientific national elected : Bool) :=
  (english ∧ written ∧ scientific) ∨ (national ∧ elected)
abbrev register (education exam : Prop) (fee : Bool) := education ∧ exam ∧ fee

--@ 32257 32411 32416 | 各学年周数取最短年度，三十一周须另有等同认定；全国证明替代本会考试属裁量，获准也不免缴费 | 普通北美学位路径，学科、实践、其他资格与最终认定均满足，全国证明限所列两类，written含部分笔试
theorem examReplacement (weeks : Nat) :
    (educationGate 18 2 4 weeks false ↔ 32 ≤ weeks) ∧ educationGate 18 2 4 31 true ∧
    ¬educationGate 17 2 4 32 true ∧ ¬examination true false true true false ∧
    register (educationGate 18 2 4 32 false) (examination false false false true true) true ∧
    ¬register (educationGate 18 2 4 32 false) (examination false false false true true) false := by
  simp [educationGate,yearsTraining,examination,register]

abbrev schoolViolation (lab : Bool) (students : Nat) (college approved written : Bool) :=
  2 ≤ students ∧ ¬(lab ∧ college) ∧ ¬(approved ∧ (lab → written = true))
abbrev directorSubject (lab director operator : Bool) := if lab then director else operator

--@ 32412 32413 | 实验室与放射培训均从二人起，所列合格大学课程在前者排除；实验室还明定书面批准，罚则对象分别为指定主任与经营人 | 课程符合对应专业，非书面仅比较明列要件，不推放射口头批准有效
theorem schoolDistinction (students : Nat) :
    ((schoolViolation true students false true false ∧ ¬schoolViolation false students false true false) ↔
      2 ≤ students) ∧ ¬schoolViolation true 2 true false false ∧ schoolViolation false 2 true false false ∧
    directorSubject true false true = false ∧ directorSubject false false true = true := by
  simp [schoolViolation,directorSubject]

abbrev municipalFile (cert lost substitute fee : Bool) := (cert ∨ (lost ∧ substitute)) ∧ fee
abbrev clerkFine (n : Nat) := 5 ≤ n ∧ n ≤ 10
abbrev practitionerFine (n : Nat) := 5 ≤ n ∧ n ≤ 100
abbrev clinicalStudent (years beds : Nat) (supervisor : Bool) := 2 ≤ years ∧ 25 ≤ beds ∧ supervisor
abbrev localGate (student : Prop) (filing : Prop) := ¬student → filing

--@ 32554 32586 32706 | 指定医院两年医学生二十五床起受合格监督可走§9A并豁免§8；普通执业遗失证件仍须认证替本与缴费，书记官罚额更低 | 未另指定场所，不含麻醉药及生死证明；学生不合格不反推可凭备案执业，罚金额单位美元
theorem studentAssignment (beds fine : Nat) :
    (localGate (clinicalStudent 2 beds true) (municipalFile false true true false) ↔ 25 ≤ beds) ∧
    municipalFile false true true true ∧ ¬municipalFile false false true true ∧
    ¬clinicalStudent 1 25 true ∧ ¬clinicalStudent 2 25 false ∧
    ((practitionerFine fine ∧ ¬clerkFine fine) ↔ 11 ≤ fine ∧ fine ≤ 100) := by
  simp [clinicalStudent,municipalFile,localGate,practitionerFine,clerkFine] <;> omega

abbrev tempDuration (appointment : Nat) (faculty : Bool) := min appointment (if faculty then 36 else 3)
abbrev subQual (domestic specialty written : Bool) (months : Nat) :=
  (domestic ∨ specialty) ∧ written ∧ months ≤ 3

--@ 32707 | 访学与继续教育遇同月终止仅超过三个月时前者期限更长；替代医师另须书面请求且最多三个月 | 以月整数，认证任职或合格课程，替代医师限列举国内执照或合格专科范围，非自动发证
theorem appointmentClock (n : Nat) :
    ((tempDuration n false < tempDuration n true) ↔ 3 < n) ∧
    subQual true false true 3 ∧ subQual false true true 3 ∧ ¬subQual true true true 4 ∧
    ¬subQual true false false 1 := by
  simp [tempDuration,subQual] <;> omega

abbrev oldLimit (old internal major obstetrics : Bool) := old ∧ (internal ∨ major ∨ obstetrics)
abbrev medicalRule (inconsistent : Bool) := inconsistent = false
abbrev osteoFine (n : Nat) := 100 ≤ n ∧ n ≤ 1000
abbrev physicianTitle (registered licensedSpecific usingExact : Bool) :=
  registered ∨ (licensedSpecific ∧ usingExact)

--@ 32092 32103 32512 32692 | 1909旧登记整骨医受§11特限，§10不引入不相容的一般权限，转§6罚金一百至一千；足医等称谓例外须用限定称谓 | 仅凭旧登记，排除另行授权及§65等例外；只核罚金选项，称谓限定指从业合格的三类专名
theorem historicLimit (amount : Nat) :
    oldLimit true false true false ∧ ¬medicalRule true ∧ medicalRule false ∧
    (osteoFine amount ↔ 99 < amount ∧ amount < 1001) ∧ physicianTitle false true true ∧
    ¬physicianTitle false true false ∧ ¬physicianTitle false false true := by
  simp [oldLimit,medicalRule,osteoFine,physicianTitle] <;> omega


/- The same record at four stages.  A paid domestic settlement, outside
   the disclosure/apology/early-offer exception.  No other basis to act. -/
abbrev protectedService (reproductive gender lawful standard : Bool) :=
  (reproductive ∨ gender) ∧ lawful ∧ standard
abbrev insurerReport (judgment settlement unpaidFinal : Bool) := judgment ∨ settlement ∨ unpaidFinal
abbrev receiptToRecord (filed qualityOnly : Bool) := filed ∧ qualityOnly = false
abbrev referralRequired (record protection : Prop) := record ∧ ¬protection
abbrev profileSettlement (paid : Bool) (protection : Prop) := paid ∧ ¬protection
abbrev initialHoldAllowed (days : Nat) (pending : Bool) := days ≤ 14 ∧ pending

--@ 32463 32498 32502 9726 9727 9728 | 同一已报普通有偿和解，应记录收件，若属州内合法且合专业标准的生殖或性别肯认服务则不进入立即转执法与公开档案两项要求；无支付终局亦需保险人报送 | 在麻州发生、合格医师有效全照、已依法报送且非质量专案或道歉早赔，排除其他保密限制；转交例外不推禁止所有调查
theorem reportIsNotPublication (r g lawful standard : Bool) :
    let shield := protectedService r g lawful standard
    let record := receiptToRecord true false
    insurerReport false true false ∧ insurerReport false false true ∧
    ¬insurerReport false false false ∧ ¬receiptToRecord true true ∧
    ((record ∧ ¬referralRequired record shield ∧ ¬profileSettlement true shield) ↔
      (r ∨ g) ∧ lawful ∧ standard) ∧ ¬profileSettlement false shield ∧
    initialHoldAllowed 14 true ∧ ¬initialHoldAllowed 15 true ∧ ¬initialHoldAllowed 12 false := by
  simp [protectedService,insurerReport,receiptToRecord,referralRequired,profileSettlement,initialHoldAllowed]

abbrev publicRecordRule (finalOtherBoard : Bool) (shield : Prop) := finalOtherBoard ∧ ¬shield
abbrev automaticSpread (data : Bool → Bool → Bool → Bool → Prop) :=
  ∀ f service lawful standard, data f service lawful standard →
    ((f = true) ↔ publicRecordRule f (protectedService service false lawful standard))

--@ 32463 32502 9728 | 若遗漏特别例外，所有记录对外州最终处分的公布结论仍不变，当且仅当库内无同时满足终局、受保护服务、州内合法及合标准的记录 | 每行是同一医师外州执照机构处分，service合并两类，普通公开分支为§5(d)，不计公开前更正暂缓；§5F½与2.15(2)共同限定
theorem invisibleShield (data : Bool → Bool → Bool → Bool → Prop) :
    automaticSpread data ↔ ¬data true true true true := by
  constructor
  · intro h row
    have q := (h _ _ _ _ row).mp rfl
    simp [publicRecordRule,protectedService] at q
  · intro absent f s l p row
    refine ⟨fun yes => ⟨yes, ?_⟩, fun hp => hp.1⟩
    rintro ⟨srv,lawful,standard⟩
    have service : s = true := by simpa using srv
    subst f s l p
    exact absent row

inductive CareRole where
  | psychology | social | pharmacy | assistant | nursing
  deriving DecidableEq
def conduct (r : CareRole) (psych soc pharm pa rn : Bool) :=
  match r with
  | .psychology => psych
  | .social => soc
  | .pharmacy => pharm
  | .assistant => pa
  | .nursing => rn
abbrev conductBar (r : CareRole) (lawful psych soc pharm pa rn : Bool) :=
  lawful ∧ conduct r psych soc pharm pa rn
abbrev nursingProfileBar (advanced lawful apStandard : Bool) := advanced ∧ lawful ∧ apStandard

--@ 32123 32175 32419 32713 32583 | 同为受保护服务，处分例外分别查心理、社工、药师含配药、医师助理与护士各自标准；护士档案另要求高级执业范围及标准 | 比较五个执业身份下的独立反事实，固定因果与全在麻州假设，非普通护士档案的公开授权
theorem professionStandards (lawful rn adv : Bool) :
    conductBar .psychology true true false false false false ∧
    conductBar .social true false true false false false ∧
    conductBar .pharmacy true false false true false false ∧
    conductBar .assistant true false false false true false ∧
    ¬conductBar .assistant true false false true false false ∧
    ((conductBar .nursing lawful false false false false rn ∧
      ¬nursingProfileBar true lawful adv) ↔ lawful ∧ rn ∧ adv = false) ∧
    ¬nursingProfileBar false true true := by
  cases lawful <;> cases rn <;> cases adv <;> decide

abbrev peerExemption (reasonable violation harm work onCall approved compliant direct : Bool) (days : Nat) :=
  reasonable ∧ violation = false ∧ harm = false ∧ work = false ∧ onCall = false ∧
  approved ∧ compliant ∧ direct ∧ days ≤ 30
abbrev dutyToReport (reasonable otherwiseProhibited : Bool) (exemption : Prop) :=
  reasonable ∧ otherwiseProhibited = false ∧ ¬exemption

--@ 32499 32501 9720 9727 | 同一合理怀疑下，合格项目直接确认三十日内且持续依从，才可能豁免医护报告；独立的公职报告无此当然豁免，任何一次值班受损即失去该例外 | 分别代入两名适格报告人；固定真实未违法、无病患损害指控及工作地点受损，不把合理怀疑等同已查明；不含其他禁报法律
theorem complianceClock (days : Nat) (direct compliant onCall : Bool) :
    let exc := peerExemption true false false false onCall true compliant direct days
    ((dutyToReport true false False ∧ ¬dutyToReport true false exc) ↔
      30 ≥ days ∧ direct ∧ compliant ∧ onCall = false) ∧
    ¬peerExemption true false true false false true true true 1 ∧
    ¬peerExemption true true false false false true true true 1 ∧
    ¬dutyToReport true true False := by
  simp [peerExemption,dutyToReport]
  grind

abbrev retaliationBar (reported helped fraud : Bool) := (reported ∨ helped) ∧ fraud = false
abbrev reportDefense (required good belief : Bool) := required ∧ good ∧ belief
abbrev costsPossible (minor frivolous noFaith : Bool) := minor ∧ frivolous ∧ noFaith

--@ 32501 32503 | 雇员仅协助调查也可受反报复保护，明知参与欺诈例外；实际报告人免责与可能判费使用不同条件 | 固定因果、法定强制报告和适格诉讼，费用还须法院三项认定，无反向责任推定
theorem cooperation (fraud : Bool) :
    (retaliationBar false true fraud ↔ fraud = false) ∧ retaliationBar true false false ∧
    reportDefense true true true ∧ ¬reportDefense true true false ∧
    ¬costsPossible true true false ∧ costsPossible true true true := by
  simp [retaliationBar,reportDefense,costsPossible]

abbrev resignation (competence allegation : Bool) := competence ∨ allegation
abbrev associationFiling (written certified registered : Bool) (days : Nat) :=
  written ∧ (certified ∨ registered) ∧ days ≤ 30
abbrev uninsuredDuty (settled arbitration : Bool) (days : Nat) := (settled ∨ arbitration) ∧ 30 < days
abbrev omissionFine (intentional : Bool) (amount : Nat) :=
  if intentional then 5000 ≤ amount ∧ amount ≤ 50000 else amount ≤ 500

--@ 32497 32498 32500 9727 | 专业组织相关辞职、保险人终局与无保险医师书面和解各有三十日起点；保险终局不要求支付，后者无和解裁决不进该路，故意漏报罚金区间与普通不交 | 比较独立事由，分别从辞职、保险终局、已书面签结算起，不推无保险仲裁签署歧义，普通额限上限
theorem reportingParties (amount days : Nat) :
    resignation false true ∧ ¬resignation false false ∧
    associationFiling true true false 30 ∧ ¬associationFiling true false false 30 ∧
    (associationFiling true false true days ↔ ¬uninsuredDuty true false days) ∧
    insurerReport false false true ∧ ¬uninsuredDuty false false 31 ∧
    ¬(omissionFine false amount ∧ omissionFine true amount) ∧
    omissionFine true 5000 ∧ ¬omissionFine true 50001 := by
  simp [resignation,associationFiling,uninsuredDuty,insurerReport,omissionFine] <;> omega

abbrev courtRequest (refusal notice : Bool) := refusal ∧ notice
abbrev examinationCosts (granted opportunity unjust : Bool) := granted ∧ opportunity ∧ unjust = false
abbrev procedureRestriction (hearing ground : Bool) := hearing ∧ ground

--@ 32496 32504 | 委员会指定检查被拒经合理通知可求司法命令，追偿另看裁准、听证机会及不公认定；拒法院令成为处分事由但限制手术仍须听证 | 固定能力风险与合格人员，均为权限或事由非必然结果
theorem compelledExam (unjust : Bool) :
    courtRequest true true ∧ ¬courtRequest true false ∧
    (examinationCosts true true unjust ↔ unjust = false) ∧
    ¬examinationCosts true false false ∧ ¬procedureRestriction false true ∧
    procedureRestriction true true := by
  simp [courtRequest,examinationCosts,procedureRestriction]

abbrev profileDataPrivate (specific byDoctor requiredRelease : Bool) := specific ∧ byDoctor ∧ requiredRelease = false
abbrev referralYear (sectionIndex month day : Nat) :=
  sectionIndex ≤ 8 ∧ (month < 3 ∨ (month = 3 ∧ day ≤ 1))
abbrev publicDuplicate (names financial : Bool) := names ∨ financial

--@ 32442 32505 | 医师手术结果受保密规则，登记或收支资料可查；仅有结果资料不触发该副本规则 | 逐件核对所列记录种类，其他公开法源另查
theorem procedureRecords (names financial : Bool) :
    profileDataPrivate true true false ∧ ¬profileDataPrivate true true true ∧
    (¬publicDuplicate names financial ↔ names = false ∧ financial = false) := by
  cases names <;> cases financial <;> decide

--@ 32506 | §5至§5H转介年报次年三月一日届满，§5I不能单凭序号计入 | 序号0、1至9指5、5A至5I，限已转介，1/2条另判，报告期限输入次年有效月日
theorem annualReferral (day : Nat) :
    (referralYear 8 3 day ↔ day ≤ 1) ∧ ¬referralYear 9 1 1 := by
  simp [referralYear]

abbrev priorityFactors (frequency severity risk difficulty : Bool) := frequency ∧ severity ∧ risk ∧ difficulty
abbrev imagingFloor (localGrade currentGrade : Nat) := currentGrade ≤ localGrade
abbrev ownershipInit (percent : Bool) (delay : Nat) := percent ∧ delay ≤ 30
abbrev ownershipUpdate (material ceased : Bool) (delay : Nat) := (material ∨ ceased) → delay ≤ 30

--@ 32507 | 选择制订投诉优先次序规则时，频率和严重性齐备仍须兼顾公共风险和调查难度 | 只查制规时考虑的要素，不推个案排序
theorem priorityBalance (risk difficulty : Bool) :
    (¬priorityFactors true true risk difficulty ↔ risk = false ∨ difficulty = false) := by
  cases risk <;> cases difficulty <;> decide

--@ 32508 | 阅片标准原达到放射学会现行门槛，若基准提升一级，恰好原等于基准者降到门槛以下 | 严格度以同维可比整数序数输入，限乳房摄影阅片
theorem risingBenchmark (localScore benchmark : Nat) :
    (imagingFloor localScore benchmark ∧ ¬imagingFloor localScore (benchmark+1) ↔
     localScore = benchmark) := by
  unfold imagingFloor
  omega

--@ 32509 9724 | 营利急症医院或营利HMO持股须报比例，首次、重大变更和终止均以三十日为界；非重大变更本身未触发即时更新 | 固定持股属定义内，排除参与提供者财务安排和已获准延期，双年续报另查
theorem regulatoryFloors (delay : Nat) :
    ¬ownershipInit false 30 ∧ (ownershipInit true delay ↔ ownershipUpdate true false delay) ∧
    ownershipUpdate false false 31 ∧ ¬ownershipUpdate false true 31 := by
  simp [ownershipInit,ownershipUpdate]

abbrev moduleCredit (requested : Nat) := min 2 requested
abbrev proxyAccess (audioOnly remote lic compliantFacility : Bool) := (audioOnly ∨ remote) ∧ lic ∧ compliantFacility

--@ 32510 | 自愿预防自杀培训最多计二学分，超过上限的请求按二封顶 | 计算可接受上限，实授另查，§5N所引5B与组建条文不符
theorem licensureOptions (n : Nat) :
    (moduleCredit n < n ↔ 2 < n) := by
  unfold moduleCredit
  omega

--@ 32511 | 纯音频与仅远程监测均可走机构远程授权认证路径，仍需本州执照及联邦参与条件 | 限法定诊疗目的、机构路径和这两类媒介，其他技术与提供者路径另查
theorem proxyCredential (lic facility : Bool) :
    (proxyAccess true false lic facility ↔ proxyAccess false true lic facility) ∧
    ¬proxyAccess true false true false ∧ proxyAccess true false true true := by
  simp [proxyAccess]


/- Boards and organizational authority -/
abbrev boardMedical (md publicSeats meetings : Nat) :=
  md = 5 ∧ publicSeats = 2 ∧ 1 ≤ meetings
abbrev medicalRenew (full breakYears : Nat) := full < 2 ∨ 1 ≤ breakYears
abbrev chiropracticBoard (clinicians publicSeats sameCollege : Nat) :=
  clinicians = 6 ∧ publicSeats = 1 ∧ sameCollege ≤ (clinicians+publicSeats)/2 + 1
abbrev chiropracticBusiness (meetings : Nat) (firstElection salary : Bool) :=
  2 ≤ meetings ∧ firstElection ∧ salary = false

--@ 19033 19111 19112 19113 | 同为七人委员会，医学与脊医的公众席不同，脊医同校不得超过多数；医学两完整任后隔一年可再任，脊医首次例会选举并无薪 | meetings分别取各月最少与年总数，医学未满任不计完整，脊医限同校最多人数，费用报销另计
theorem boardDifferences (years same : Nat) :
    boardMedical 5 2 1 ∧ ¬boardMedical 6 1 1 ∧ ¬chiropracticBoard 5 2 4 ∧
    (chiropracticBoard 6 1 same ↔ same ≤ 4) ∧ (medicalRenew 2 years ↔ 1 ≤ years) ∧
    chiropracticBusiness 2 true false ∧ ¬chiropracticBusiness 1 true false ∧
    ¬chiropracticBusiness 2 true true := by
  simp [boardMedical,chiropracticBoard,medicalRenew,chiropracticBusiness]

abbrev waterBudget (receipts other travel : Nat) := other + travel ≤ receipts
abbrev waterRevoke (heard cause : Bool) := heard ∧ cause

--@ 19115 | 饮用水操作员委员会必要差旅在其他费用已占用预算下，恰受全年收入余额限制；撤证须听证并有因 | 固定任命委员实支，其他费用未超额，只核预算可行性与处分授权
theorem operatorBudget (receipts other travel : Nat) (h : other ≤ receipts) :
    (waterBudget receipts other travel ↔ travel ≤ receipts - other) ∧
    waterRevoke true true ∧ ¬waterRevoke false true ∧ ¬waterRevoke true false := by
  simp [waterBudget,waterRevoke] <;> omega

abbrev divisionAuthority (commissioner delegatedOffice isBoard : Bool) :=
  commissioner ∧ delegatedOffice ∧ isBoard = false
abbrev occupationalSchool (localUnit solicits vocational profit tuition employeeOnly distance : Bool) :=
  (localUnit ∨ solicits) ∧ vocational ∧ (profit ∨ tuition) ∧
  ¬(employeeOnly ∧ tuition = false) ∧ ¬(distance ∧ localUnit = false)

--@ 19127 19138 32373 | 职业许可专员监管，学校教育办公室协助且非委员会；州内招揽可满足组织联系，纯远程无营业地点及本单位免费内训另排除 | 仅§263(a)与(c)两项排除和职责关系，私人职业教育，tuition含向学员收费，无其他排除
theorem distanceSchool (localSite solicit : Bool) :
    divisionAuthority true true false ∧ ¬divisionAuthority true true true ∧
    (occupationalSchool localSite solicit true false true false true ↔ localSite) ∧
    ¬occupationalSchool true false true true false true false ∧
    occupationalSchool true false true false true true false := by
  cases localSite <;> cases solicit <;> decide

/- Podiatry -/
abbrev inFootScope (systemic amputation nonlocal : Bool) :=
  systemic = false ∧ amputation = false ∧ nonlocal = false
abbrev holdFoot (exempt registered claims attempts : Bool) :=
  exempt = false ∧ registered = false ∧ (claims ∨ attempts)
abbrev footFine (amount : Nat) := 100 ≤ amount ∧ amount ≤ 500
abbrev clerkFiledFoot (cert identity fee : Bool) (copyDays : Nat) :=
  cert ∧ identity ∧ fee ∧ copyDays ≤ 7

--@ 32164 32178 32269 32282 | 人足局部治疗不及系统病、非局麻及截趾；无照表称或尝试即入§14，罚金上限五百；执业前另有本人确认、缴费及书记官一周送副本 | 排除军医、已注册医师和§65等，对§22末句所指前条不作扩张
theorem footScope (amount : Nat) :
    inFootScope false false false ∧ ¬inFootScope false true false ∧ ¬inFootScope false false true ∧
    ¬inFootScope true false false ∧ holdFoot false false false true ∧ holdFoot false false true false ∧
    ¬holdFoot true false true true ∧ (footFine amount ↔ 99 < amount ∧ amount ≤ 500) ∧
    footFine 500 ∧ ¬footFine 501 ∧ clerkFiledFoot true true true 7 ∧
    ¬clerkFiledFoot true false true 7 ∧ ¬clerkFiledFoot true true true 8 := by
  simp [inFootScope,holdFoot,footFine,clerkFiledFoot] <;> omega

abbrev advertiseFoot (exams first second third : Nat) :=
  2 ≤ exams ∧ 2 ≤ first ∧ 2 ≤ second ∧ 2 ≤ third
abbrev footTraining (fourYears : Bool) (weeks : Nat) := fourYears ∨ 144 ≤ weeks
abbrev testTopics (english recognized : Bool) := english ∧ recognized

--@ 32191 32202 32218 | 足医年考至少两场，三周合计六次公告不足保证逐周两次；非四年课程的加速路径至少144周，考试限认可课程且使用英语 | 报纸地域和连续周固定，具博士学位等其余条件，非外州换证
theorem footTrainingClock (a b c weeks : Nat) (h : a+b+c=6) :
    (advertiseFoot 2 a b c ↔ a = 2 ∧ b = 2 ∧ c = 2) ∧
    ¬advertiseFoot 1 2 2 2 ∧ (footTraining false weeks ↔ 144 ≤ weeks) ∧
    testTopics true true ∧ ¬testTopics true false ∧ ¬testTopics false true := by
  simp [advertiseFoot,footTraining,testTopics] <;> omega

abbrev affiliatedCare (listed approved supervised accepted : Bool) := listed ∧ approved ∧ supervised ∧ accepted
abbrev footStudent (years : Nat) (fieldFaculty narcotic : Bool) := 2 ≤ years ∧ fieldFaculty ∧ narcotic = false
abbrev visitingFoot (term : Nat) := min term 8

--@ 32215 32216 32217 32707 | 足医有限登记院外轮训须列名、批准、监督及收治；学生满两年仍不得开麻醉性药；访学期限与普通医师从任职超过八个月起不同 | 仅比较访学任期对两类临时登记终止时间，已批准且起日相同；有限登记与学生另按各自场景
theorem specialtyVisiting (term : Nat) :
    (visitingFoot term < tempDuration term true ↔ 8 < term) ∧
    affiliatedCare true true true true ∧ ¬affiliatedCare true false true true ∧
    ¬affiliatedCare true true false true ∧ footStudent 2 true false ∧ ¬footStudent 2 true true := by
  simp [visitingFoot,tempDuration,affiliatedCare,footStudent] <;> omega

abbrev complaintInvestigation (sectionNo : Nat) (related65 : Bool) :=
  (13 ≤ sectionNo ∧ sectionNo ≤ 22) ∨ (sectionNo = 65 ∧ related65)
abbrev complainantDefense (good malice : Bool) := good ∧ malice = false
abbrev unprofessional (superior deceptive : Bool) := superior ∨ deceptive
abbrev footRevocation (opinion requested heard : Bool) := opinion ∧ (requested → heard = true)
abbrev lesserFoot (justifiesRevocation : Bool) (months : Nat) := justifiesRevocation = false ∧ months ≤ 6

--@ 32230 32231 32232 32243 32258 | 接报调查与投诉人善意无恶意保护互不替代；书面自夸与误导任一可构成失德，拒发与撤销有别，请求听证后须满足听证，轻处最多六月 | 机关已形成适用意见，撤销为裁量，轻处固定应给听证已给，条号只取整号
theorem complaintOutcomes (months : Nat) :
    complaintInvestigation 22 false ∧ ¬complaintInvestigation 65 false ∧
    complaintInvestigation 65 true ∧ ¬complainantDefense true true ∧ complainantDefense true false ∧
    unprofessional true false ∧ unprofessional false true ∧
    ¬footRevocation true true false ∧ footRevocation true false false ∧
    (lesserFoot false months ↔ months ≤ 6) ∧ ¬lesserFoot true 1 := by
  simp [complaintInvestigation,complainantDefense,unprofessional,footRevocation,lesserFoot]

/- Physician assistants -/
abbrev approval (criteria national acceptance : Bool) := criteria ∨ (national ∧ acceptance)
abbrev trainee (approved enrollment withinProgram : Bool) := approved ∧ enrollment ∧ withinProgram
abbrev programRecords (listed duplicate : Bool) := listed ∧ duplicate
abbrev visionExclusion (fitting screeningOnly : Bool) := fitting ∧ screeningOnly = false

--@ 32708 32709 32710 32711 32712 32716 | 认可机构认证须另经接纳，获批项目列册供查，学员须在读且限项目内，配镜排除不及纯例行视筛 | 获批建模限满足本会标准或裁量采纳全国认证两路，例行视筛由合格医师助理实施，无眼科特别路径
theorem assistantProgram (accepted : Bool) :
    (trainee (decide (approval false true accepted)) true true ↔ accepted) ∧
    ¬trainee true true false ∧ ¬trainee true false true ∧
    programRecords true true ∧ ¬programRecords true false ∧
    visionExclusion true false ∧ ¬visionExclusion false true := by
  cases accepted <;> decide

abbrev paDegree (accredited approvedEquivalent practicing1990 : Bool) :=
  accredited ∨ approvedEquivalent ∨ practicing1990
abbrev paEntry (age : Nat) (qualified programAtGraduation exam training : Bool) :=
  18 ≤ age ∧ qualified ∧ programAtGraduation ∧ exam ∧ training
abbrev paFile (release transcript paid waived : Bool) := release ∧ transcript ∧ (paid ∨ waived)
abbrev practiceWithoutPassing (awaitFirst failed eligibleRetest notified : Bool) :=
  awaitFirst ∨ (failed ∧ eligibleRetest ∧ notified = false)

--@ 32714 10381 10382 | 1990年元旦在业有学位例外，普通全照要求毕业时项目获批和考试通过，文件独立查授权、证明及费用；合格补考等结果不等同取得全照 | 补考限毕业两年内，暂时执业路径另受规章约束，仅比较§9I与3.02普通资格，不裁定临时证件手续
theorem assistantEntry (age : Nat) :
    paDegree false false true ∧ ¬paDegree false false false ∧
    (paEntry age true true true true ↔ 18 ≤ age) ∧ ¬paEntry 18 true false true true ∧
    paFile true true false true ∧ ¬paFile false true true false ∧
    practiceWithoutPassing false true true false ∧ ¬practiceWithoutPassing false true true true ∧
    ¬paEntry 18 true true false true := by
  simp [paDegree,paEntry,paFile,practiceWithoutPassing]

abbrev lapseBar (expired renewed : Bool) (onDuty : Bool) (elapsed minimum : Nat) :=
  expired ∧ renewed = false ∧ onDuty = false ∧ minimum < elapsed
abbrev activeFloor (d : Nat) := d ≤ 90
abbrev paHours (total pharmacology categoryOne : Nat) :=
  100 ≤ total ∧ 4 ≤ pharmacology ∧ 40 ≤ categoryOne
abbrev paAdultRequirements (adult done limitedRules applied : Bool) :=
  (adult → done = true) ∧ (limitedRules → applied = true)

--@ 32256 32711 10384 | 军事服役保护优先于普通未续期失权，退役九十日内均在最短保护期内；继续教育总数不替代药理与一类学时，成人认知课程及医保申请各有条件 | 持有效证进入现役，minimum是实际延保总日数且不少于九十，不由第九十一日推定失效；课程为一次，申请限所引法规已制订
theorem militaryFloor (d minimum : Nat) (h : 90 ≤ minimum) :
    (activeFloor d → ¬lapseBar true false false d minimum) ∧
    ¬lapseBar true false true d minimum ∧ ¬paHours 100 3 40 ∧ ¬paHours 100 4 39 ∧
    paHours 100 4 40 ∧ paAdultRequirements false false false false ∧
    ¬paAdultRequirements true false false false ∧ ¬paAdultRequirements false false true false := by
  simp [activeFloor,lapseBar,paHours,paAdultRequirements] <;> omega

abbrev recentProof (months : Nat) (verification allInitial : Bool) :=
  if months ≤ 24 then verification else allInitial
abbrev violenceCourse (prior repeatOrdered newDone : Bool) := (prior ∧ repeatOrdered = false) ∨ newDone
abbrev paRetire (clean allJurisdictions : Bool) := clean ∧ allJurisdictions
abbrev paDenialBar (renewal initial complaint protectedCare : Bool) :=
  (renewal ∨ initial) ∧ complaint ∧ protectedCare

--@ 10385 10386 10387 10389 32374 | 医师助理过期两年内与超过两年所需证明分流；家暴性暴力课程已修仍可被要求重修；退休意向须全辖区，受保护服务引发的申诉不得单独拒绝续证 | 按月周年边界，逾两年者此前未申请，其他续费条件满足；受保护指在麻州合法合专业，3.10据PDF施行标记2025年1月9日
theorem proofAfterLapse (months : Nat) :
    (recentProof months true false = true ↔ months ≤ 24) ∧
    (recentProof months false true = true ↔ 24 < months) ∧
    violenceCourse true false false ∧ ¬violenceCourse true true false ∧
    ¬paRetire true false ∧ paDenialBar true false true true ∧
    ¬paDenialBar true false true false := by
  cases Nat.le_total months 24 with
  | inl h => simp [recentProof,violenceCourse,paRetire,paDenialBar,h] <;> omega
  | inr h =>
    by_cases eq : months = 24
    · subst months; decide
    · have ht : ¬ months ≤ 24 := by omega
      simp [recentProof,violenceCourse,paRetire,paDenialBar,ht] <;> omega

abbrev alternativeSupervisor (primaryUnavailable backup : Bool) := primaryUnavailable → backup = true
abbrev assistantScope (competent adequate anesthesia : Bool) := competent ∧ adequate ∧ anesthesia = false
abbrev facilityService (sole regularlyAvailable : Bool) := ¬(sole ∧ regularlyAvailable = false)
abbrev validAssignment (home hospital physicianPatient : Bool) := (home ∨ hospital) ∧ physicianPatient
abbrev paymentAndRisk (facilityEmployer facilityResponsible separateBill doctorBilled : Bool) :=
  facilityEmployer = facilityResponsible ∧ separateBill = false ∧ doctorBilled
abbrev assistantNotice (days : Nat) (written : Bool) := written ∧ days ≤ 30
abbrev titlePenalty (registered claimed : Bool) (fine : Nat) := registered = false ∧ claimed ∧ 200 ≤ fine

--@ 32710 10391 10392 10393 10394 10397 | 主医不能决策须备援，不得全麻。雇主而非服务地点决定设施责任，非定期可得医师时不得让设施雇员单独负责急诊，账单仍归监督医师 | 固定合格全照监督、持续联系、已获授权和既有患者，非急救特别路径，限列明服务地点；仅列助理姓名或编号不当然是单独开账，见机关问答与PDF第2页5.05
theorem supervisionAndBilling (facilityEmployer facilityResponsible : Bool) :
    (paymentAndRisk facilityEmployer facilityResponsible false true ↔ facilityEmployer = facilityResponsible) ∧
    validAssignment true false true ∧ validAssignment false true true ∧
    ¬paymentAndRisk true true true false ∧ ¬paymentAndRisk false true false true ∧
    alternativeSupervisor false false ∧ ¬alternativeSupervisor true false ∧
    assistantScope true true false ∧ ¬assistantScope true true true ∧
    ¬facilityService true false ∧ facilityService false false := by
  simp [paymentAndRisk,validAssignment,alternativeSupervisor,assistantScope,facilityService]

--@ 32714 10388 32715 | 替换监督人仍须及时告知并满足三十日书面条件；未登记者冒用称号罚金从两百起，禁令为另一救济 | 前者限合格从业者，后者为独立违法，未用三十日反定所有通知皆及时
theorem assistantStatus (d fine : Nat) :
    (assistantNotice d true ↔ d ≤ 30) ∧ ¬assistantNotice 10 false ∧
    (titlePenalty false true fine ↔ 199 < fine) ∧ ¬titlePenalty true true fine := by
  simp [assistantNotice,titlePenalty] <;> omega


/- Allied health. Percentages below use integer basis points. -/
abbrev ownerDossier (bps : Nat) := 1000 ≤ bps
abbrev ownerNotice (bps : Nat) (employee : Bool) := 1000 < bps ∨ employee
abbrev ownerGround (bps : Nat) (employee obstruction : Bool) := (1000 < bps ∨ employee) ∧ obstruction
abbrev noticeInTime (businessDays : Nat) := businessDays ≤ 5

--@ 10294 10295 10298 | 申请档案可查股权门槛含10%，已知纪律处分五工作日通知和阻挠检查处分事由的纯股权门槛不含10%；若兼雇员差异消失 | 单位基点，独立假定已知处分及阻挠；不兼主管、负责人等职，不向机构提供服务，非新雇员，仅三项特定路径
theorem ownershipBoundary (bps : Nat) (employee : Bool) :
    ((ownerDossier bps ∧ ¬ownerNotice bps employee ∧ ¬ownerGround bps employee true) ↔
      bps = 1000 ∧ employee = false) ∧ ownerGround 1000 true true ∧
    ¬ownerGround 1001 false false ∧ noticeInTime 5 ∧ ¬noticeInTime 6 := by
  cases employee <;> simp [ownerDossier,ownerNotice,ownerGround,noticeInTime] <;> omega

abbrev locationOption (ownsOperates employsPT partnerPT dph : Bool) :=
  ¬(ownsOperates ∧ employsPT = false ∧ partnerPT = false) ∧ dph = false
abbrev facilityFiling (years : Nat) (waived complete : Bool) := (4 ≤ years ∨ waived) ∧ complete
abbrev ordinaryInspection (openHours : Bool) := openHours = true

--@ 32320 10295 10297 | 自营且既不雇用也不与其他物理治疗师合伙的独立者排除；雇用一人使豁免失去但卫生部门已监管仍限制另行发证。主管经验四年可豁免，不完整申请仍不得发；营业时可无预告检查 | 自营指兼所有与经营，合伙及雇员限其他PT；经验已含护理记录计费职责，检查固定为适用设施
theorem practiceLocation (employs partner : Bool) :
    (locationOption true employs partner false ↔ employs ∨ partner) ∧
    ¬locationOption true true true true ∧ ¬facilityFiling 3 false true ∧
    facilityFiling 3 true true ∧ ¬facilityFiling 4 true false ∧ ordinaryInspection true := by
  cases employs <;> cases partner <;> decide

abbrev personalAnchor (previous renewal : Nat) := previous + 2 = renewal
abbrev personalRenew (delivered expiration : Nat) (complete paid : Bool) :=
  delivered < expiration ∧ complete ∧ paid
abbrev premisesRenew (delivered anniversary : Nat) (complete paid : Bool) :=
  delivered ≤ anniversary ∧ complete ∧ paid
abbrev resumedPractice (expired elsewhere standingRequired standing : Bool) :=
  expired ∧ elsewhere ∧ (standingRequired → standing = true)
abbrev onPremisesGround (expired inactive surrendered : Bool) := expired ∨ inactive ∨ surrendered

--@ 32306 10272 10273 10296 10298 | 双年生日个人续证须先于届满，年度设施续证可在周年当天；同日到期两种提交门槛仅当日不同，设施证不能治愈个人失权 | 相同日期序号，正常周期排除2006过渡，表费齐备；过期后仅在外州执业且要求执照时另须良好状态证明
theorem anniversaryDifference (submitted due : Nat) :
    ((premisesRenew submitted due true true ∧ ¬personalRenew submitted due true true) ↔ submitted = due) ∧
    personalAnchor due (due+2) ∧ ¬personalAnchor due (due+1) ∧
    ¬resumedPractice true true true false ∧ resumedPractice true true false false ∧
    onPremisesGround false true false ∧ onPremisesGround false false true := by
  simp [premisesRenew,personalRenew,personalAnchor,resumedPractice,onPremisesGround] <;> omega

abbrev ptDisclosure (direct indirect managed : Bool) := (direct ∨ indirect) ∧ managed = false
abbrev renewalReferral (months : Nat) (copy report : Bool) := months = 24 ∧ copy ∧ report
abbrev insurancePracticeBar (months : Nat) (reinstated second : Bool) :=
  (12 < months ∧ reinstated = false) ∨ second

--@ 32324 10291 | 章内转诊者间接受益也触发患者披露，特定管理式安排另排；私营续证另报产权公告及24个月转诊量；保险再犯停证引致永久撤销不要求超过一年 | 资料列报按无例外业主转诊，managed仅所引HMO或PPA；保险分支固定已因所列事由停证、再犯后撤证，按整月
theorem ownershipAndClaims (months : Nat) :
    ptDisclosure false true false ∧ ¬ptDisclosure true false true ∧
    renewalReferral 24 true true ∧ ¬renewalReferral 12 true true ∧ ¬renewalReferral 24 false true ∧
    ((insurancePracticeBar months false true ∧ ¬insurancePracticeBar months false false) ↔
      months ≤ 12) ∧ ¬insurancePracticeBar 13 true false := by
  simp [ptDisclosure,renewalReferral,insurancePracticeBar] <;> omega

abbrev temporaryWindow (attempt : Nat) (filed grant failedNotified : Bool) :=
  filed ∧ (attempt = 1 ∨ attempt = 2 ∨ (attempt = 3 ∧ grant)) ∧ failedNotified = false
abbrev rollingExam (days : Nat) (passed : Bool) := days ≤ 120 ∧ passed
abbrev cosign (student temporary aide : Bool) := student ∨ temporary ∨ aide

--@ 32308 10270 10278 | 第二次应试重新申请与第三次获准有别，第三次后不再延伸；连续开放考试暂照120天内须通过，临时作业治疗助理也须共同签署 | 已满足应试条件，第二次已报考，第三次固定机关已恢复特权；两套检查分别限法定窗口与OT暂照，无延期，不据其中之一宣称当然可执业
theorem examWindows (grant : Bool) :
    temporaryWindow 2 true false false ∧
    (temporaryWindow 3 true grant false ↔ grant) ∧ ¬temporaryWindow 3 true true true ∧
    ¬temporaryWindow 4 true true false ∧ rollingExam 120 true ∧ ¬rollingExam 121 true ∧
    cosign false true false ∧ ¬cosign false false false := by
  cases grant <;> decide

abbrev otherJurisdiction (days : Nat) (associated strictLicense : Bool) :=
  days ≤ 2 ∧ associated ∧ strictLicense
abbrev respiratoryVisit (days : Nat) (associated : Bool) := days ≤ 2 ∧ associated
abbrev papWorker (hours : Nat) (clinical : Bool) := 500 ≤ hours ∧ clinical = false
abbrev courseVisit (treatment ownLicense : Bool) := treatment → ownLicense = true

--@ 32310 32331 10271 | 两日短期协作例外中，辅助健康§23E另查外州执照严格度，呼吸照护§23V(d)未列；设备人员五百小时不覆盖临床评估，本州继续教育治疗病人亦查原辖区执照 | 各场景独立，按同一日历年，设备限合格企业受监督培训及指定居家场景，进修者无麻州照
theorem visitingServices (days hours : Nat) (strictLicense : Bool) :
    ((respiratoryVisit days true ∧ ¬otherJurisdiction days true strictLicense) ↔
      days ≤ 2 ∧ strictLicense = false) ∧
    (papWorker hours false ↔ 500 ≤ hours) ∧ ¬papWorker 500 true ∧ ¬courseVisit true false := by
  simp [respiratoryVisit,otherJurisdiction,papWorker,courseVisit] <;> grind

abbrev generalEndorse (outOfState fee : Bool) := outOfState ∧ fee
abbrev respiratoryEndorse (outOfState equivalent qualifiedNBRC fee : Bool) :=
  (outOfState ∨ equivalent ∨ qualifiedNBRC) ∧ fee
abbrev initialResp (exams : Nat) (boardApproved accredited writtenPass : Bool) :=
  2 ≤ exams ∧ boardApproved ∧ accredited ∧ writtenPass
abbrev respiratoryPending (filed supervised failNotice : Bool) := filed ∧ supervised ∧ failNotice = false

--@ 32309 32328 32329 32330 32332 | 呼吸照护免考多出同等认定或认证入口，仍要缴费；普通考试年两次且教育和笔试均要件，候考执业须监督并于失败通知终止 | 只比较列举免考裁量，非§23D禁止其他路径；普通申请人品行等满足，考次为机关义务
theorem additionalRoute (other equivalent credential fee : Bool) :
    ((respiratoryEndorse other equivalent credential fee ∧ ¬generalEndorse other fee) ↔
      other = false ∧ (equivalent ∨ credential) ∧ fee) ∧
    initialResp 2 true true true ∧ ¬initialResp 1 true true true ∧
    ¬initialResp 2 false true true ∧ respiratoryPending true true false ∧
    ¬respiratoryPending true false false ∧ ¬respiratoryPending true true true := by
  simp [respiratoryEndorse,generalEndorse,initialResp,respiratoryPending] <;> grind

abbrev gasOrder (ordered medicalPractice : Bool) := ordered ∧ medicalPractice = false
abbrev protectedTitle (licensed claims : Bool) := claims → licensed = true
abbrev rosterData (business home number date : Bool) := business ∧ home ∧ number ∧ date
abbrev hearingVote (size votes : Nat) (hearing gross : Bool) := hearing ∧ gross ∧ size < 2*votes

--@ 32327 32334 32305 | 呼吸治疗有医嘱可涉医用气体但非行医授权，称号另需证 | 已具相应专业资格，仅核本组专项授权与称号
theorem respiratoryScope :
    gasOrder true false ∧ ¬gasOrder false false ∧ ¬gasOrder true true ∧
    ¬protectedTitle false true := by decide

--@ 32317 32333 | 辅助及呼吸两专业条款对重大过失均要求听证与多数证成，半数不足 | 不将§23K原印chapter thirty与§23X的30A合并为同一程序，分别假定合格；只核处分裁量
theorem alliedVotes (size : Nat) :
    ¬hearingVote (2*size) size true true ∧
    hearingVote (2*size+1) (size+1) true true ∧ ¬hearingVote 5 4 false true := by
  simp [hearingVote] <;> omega

abbrev responsePeriod (transit afterReceipt : Nat) := transit + afterReceipt ≤ 30

--@ 32319 32335 10274 | 两种名册均须营业及住宅地址、发证日及号码；一般辅助健康组使用最后已知地址，三十日自发出计，误从收悉起算延长恰为在途日 | 259 CMR 2.06限该会适用职业，未推呼吸委员会同期限；书面件及未更新地址，日期已折算
theorem mailTransit (transit afterReceipt : Nat) :
    rosterData true true true true ∧ ¬rosterData false true true true ∧
    ¬rosterData true false true true ∧
    ((afterReceipt ≤ 30 ∧ ¬responsePeriod transit afterReceipt) ↔
      afterReceipt ≤ 30 ∧ 30 < transit + afterReceipt) := by
  simp [rosterData,responsePeriod]

abbrev affiliated (contract employed partner recognized : Bool) := contract ∨ employed ∨ partner ∨ recognized
abbrev atPractice (associated physician dentist : Bool) := associated ∧ (physician ∨ dentist)
abbrev atQualification (training written : Bool) (n : Nat) := training ∧ written ∧ 2 ≤ n
abbrev atCredential (current domestic foreignBOC deemed : Bool) := current ∧ (domestic ∨ foreignBOC ∨ deemed)
abbrev atRenewal (eccAll bocAll : Bool) := eccAll ∧ bocAll

--@ 32304 32311 10282 10283 10284 | 团队聘用属关联，牙医亦可指导，医师无需现场；年考至少两次，实践与笔试不可替代；外校获BOC同等认定仍需有效认证，续证两认证须覆盖全期 | 固定本州合格指导者、服务范围及协议，国内项目指CAATE认可，实践培训已获接受
theorem trainerQualifications (boc : Bool) :
    affiliated false true false false ∧ ¬affiliated false false false false ∧
    atPractice true false true ∧ ¬atPractice false true false ∧ atQualification true true 2 ∧
    ¬atQualification false true 2 ∧ ¬atQualification true false 2 ∧
    (atCredential boc false true false ↔ boc) ∧ atCredential true false false true ∧
    atRenewal true true ∧ ¬atRenewal false true := by
  simp [affiliated,atPractice,atQualification,atCredential,atRenewal]

inductive TitleUse where
  | trainer | ot | pt | supervisedPT | studentPT
  deriving DecidableEq
def initials : TitleUse → String
  | .trainer => "A.T.C."
  | .ot => "O.T.R."
  | .pt => "PT"
  | .supervisedPT => "PT/c"
  | .studentPT => "PT/s"
abbrev bareTitleForbidden (r : TitleUse) (licensed : Bool) :=
  licensed = false ∧ (r = .trainer ∨ r = .ot ∨ r = .pt)

--@ 32321 32322 32323 10285 10290 | 无照不得用运动训练ATC、作业治疗OTR及物理治疗师称号；申请人有监督执业须用PT/c，区别学生PT/s与正式PT | 限所列含义和规定场景，运动训练及作业治疗缩写仅示例，不主张唯一规范
theorem titleMarkers :
    bareTitleForbidden .trainer false ∧ bareTitleForbidden .ot false ∧
    bareTitleForbidden .pt false ∧ initials .trainer = "A.T.C." ∧ initials .ot = "O.T.R." ∧
    initials .supervisedPT ≠ initials .pt ∧ initials .studentPT ≠ initials .supervisedPT := by decide

abbrev usAccredited (ot acote capte : Bool) := if ot then acote else capte
abbrev otExam (accredited fieldwork test : Bool) := accredited ∧ fieldwork ∧ test
abbrev otaField (months : Nat) (supervised : Bool) := 2 ≤ months ∧ supervised
abbrev physicalDegree (approved foreignEquivalent english : Bool) :=
  approved ∨ (foreignEquivalent ∧ english)
abbrev physicalAssistant (secondary ged approved : Bool) := (secondary ∨ ged) ∧ approved

--@ 32312 32313 32314 32315 10275 10287 | 作业治疗师需规定层级实习，助理至少两个月受监督；物理治疗境外路径等同及英语并查，助理中学同等不代替认可专业毕业 | OT认可按ACOTE，PT按CAPTE，已满足其他许可条件，专核§23I境外支路而未移用给助理
theorem fieldTraining (months : Nat) :
    usAccredited true true false = true ∧ usAccredited false true false = false ∧
    usAccredited false false true = true ∧ otExam true true true ∧ ¬otExam true false true ∧
    (otaField months true ↔ 2 ≤ months) ∧ ¬otaField 2 false ∧
    physicalDegree false true true ∧ ¬physicalDegree false true false ∧
    physicalAssistant false true true ∧ ¬physicalAssistant true false false := by
  simp [usAccredited,otExam,otaField,physicalDegree,physicalAssistant]

abbrev caseRecord (name designation number : Bool) := name ∧ designation ∧ number
abbrev aideDelegation (trained competent specific warnings : Bool) :=
  trained ∧ competent ∧ specific ∧ warnings
abbrev therapyResponsibility (otDirectsInitial ptObtainsConsent ptAvailable : Bool) :=
  otDirectsInitial ∧ ptObtainsConsent ∧ ptAvailable
abbrev investigation (nbcot aota : Bool) := nbcot ∨ aota

--@ 10276 10277 10278 10279 10281 10288 | OT首次接触由治疗师主导，助手任务须个案指示及求助征象知识，记录另需执照号与会签；两专业组织任一处分可调查。PT同意及助理服务时待命另核 | 两个独立病历的联合要求，aide非持证助理，PT待命可由合格替代者，调查非强制
theorem assistantDocumentation (specific warnings : Bool) :
    (aideDelegation true true specific warnings ↔ specific ∧ warnings) ∧
    ¬caseRecord true true false ∧ cosign false false true ∧
    ¬therapyResponsibility false true true ∧ ¬therapyResponsibility true false true ∧
    ¬therapyResponsibility true true false ∧ investigation false true ∧ investigation true false := by
  simp [aideDelegation,caseRecord,cosign,therapyResponsibility,investigation]

abbrev lactationEntry (age : Nat) (clinical exam : Bool) := 18 ≤ age ∧ clinical ∧ exam
abbrev perinatalEducation (worker standards : Bool) := worker ∧ standards

--@ 32316 32325 | 围产工作人员在规范内做哺乳教育与使用持证称号不同；仅满十八仍须满足专业教育临床与考试 | 固定无§23C、E其他路径，照章提交费用和申请，考试含委员会采纳的全国考
theorem lactationEducation (age : Nat) :
    perinatalEducation true true ∧ ¬protectedTitle false true ∧
    (lactationEntry age true true ↔ 18 ≤ age) ∧ ¬lactationEntry 18 true false := by
  simp [perinatalEducation,protectedTitle,lactationEntry]

abbrev priorAudit (cycle : Nat) := 1 ≤ cycle ∧ cycle ≤ 2
abbrev otherCourse (related advanced audit : Bool) (leadDays : Nat) :=
  related ∧ advanced ∧ (90 ≤ leadDays ∨ audit)
abbrev waiverPetition (lead cycles : Nat) (unable : Bool) := 45 ≤ lead ∧ cycles ≤ 1 ∧ unable
abbrev appealAndPractice (elapsed : Nat) (requested permission : Bool) :=
  elapsed ≤ 21 ∧ requested ∧ permission

--@ 10300 10301 10302 10303 | 抽查可追两期，其他课程提前九十日申请或审计时提交；困难豁免提前四十五日一次限一期，收决定二十一日内申诉并不自动继续执业 | 限PT与OT、足额资料、法定健康等原因不能完成，审批及申诉期执业均属裁量
theorem competenceReview (days : Nat) :
    ((otherCourse true true true days ∧ ¬otherCourse true true false days) ↔ days < 90) ∧
    priorAudit 2 ∧ ¬priorAudit 3 ∧ ¬otherCourse false true true 99 ∧ waiverPetition 45 1 true ∧
    ¬waiverPetition 44 1 true ∧ ¬waiverPetition 46 2 true ∧
    appealAndPractice 21 true true ∧ ¬appealAndPractice 21 true false ∧
    ¬appealAndPractice 22 true true := by
  simp [priorAudit,otherCourse,waiverPetition,appealAndPractice]


/- Professional privilege, personal safety and hearing process -/
abbrev clinicalSupervision (hours supervised staff direct : Nat) :=
  hours ≤ 16*supervised ∧ supervised ≤ 2*staff ∧ hours ≤ 4*direct
abbrev psychExperience (months predoctoral : Nat) := 24 ≤ months ∧ 12 ≤ predoctoral
abbrev hsp (months predoctoral program : Nat) :=
  psychExperience months predoctoral ∧ 12 ≤ program

--@ 32112 32113 32115 | 初照的心理工作经历不推独立公众健康服务认证；即使均属合格监督，训练项目时间不足十二个月仍未达到；每十六小时一次监督、至少半数指定职员、直接接触四分之一并查 | 时间以全时等值月及训练小时计，监督一次指一小时，给定训练地点和机构认可；各维可重叠
theorem healthServiceTrack (block program : Nat) :
    (clinicalSupervision (32*block) (2*block) block (8*block)) ∧
    ¬clinicalSupervision 32 2 0 8 ∧ ¬clinicalSupervision 32 2 1 7 ∧
    ((psychExperience 24 12 ∧ ¬hsp 24 12 program) ↔ program < 12) := by
  simp [clinicalSupervision,hsp,psychExperience] <;> omega

abbrev psychVote (yes : Nat) := 5 ≤ yes
abbrev socialVote (yes : Nat) := 4 ≤ yes
abbrev mentalRetest (months : Nat) := 6 ≤ months
abbrev psychWaiver (comparable diploma : Bool) := comparable ∨ diploma
abbrev socialWaiver (equivalent passed suspended revoked : Bool) :=
  equivalent ∧ passed ∧ suspended = false ∧ revoked = false
abbrev mentalWaiver (equivalent civil qualified : Bool) (months : Nat) :=
  equivalent ∨ (civil ∧ qualified ∧ 6 ≤ months)

--@ 32115 32116 32167 32211 | 四票仅够社工，心理及联合心理专业均五票，后两重考至少六月；异地等同等免试在前两为裁量，联合心理合格路径为应发 | 非同一委员会，门槛比较，社工免试须外地相当资格与考试等，各路费用与其他条件已足
theorem boardThresholds (yes : Nat) :
    ((socialVote yes ∧ ¬psychVote yes) ↔ yes = 4) ∧ ¬mentalRetest 5 ∧ mentalRetest 6 ∧
    psychWaiver false true ∧ socialWaiver true true false false ∧ ¬socialWaiver true true true false ∧
    mentalWaiver true false false 0 ∧ mentalWaiver false true true 6 ∧ ¬mentalWaiver false true true 5 := by
  simp [socialVote,psychVote,mentalRetest,psychWaiver,socialWaiver,mentalWaiver] <;> omega

abbrev psychologyPenalty (unlicensed acts eligible : Bool) (days : Nat) (supervised traineeTitle : Bool) :=
  unlicensed ∧ acts ∧ ¬(eligible ∧ days ≤ 1) ∧ ¬(supervised ∧ traineeTitle)
abbrev outsider (withinStandard claims : Bool) := withinStandard ∧ claims = false
abbrev temporaryPsych (months : Nat) (residentElsewhere registered oversight : Bool) :=
  months ≤ 12 ∧ residentElsewhere ∧ registered ∧ oversight
abbrev temporaryCounsel (months : Nat) (processing waitingWritten : Bool) :=
  months ≤ 12 ∧ (processing ∨ waitingWritten)

--@ 32117 32118 32119 32120 32212 | 适格有偿心理咨询每月一日内免§122处罚，学生身份需明确；他业合规不得冒称，外地临照与联合心理候考临证均最多一年但前提不同 | 只比指定例外，临时心理限已登记受监督而非其他认可资历路径，咨询与训练作为不同情形，未推免罚等于持照
theorem monthlyConsult (days months : Nat) :
    (psychologyPenalty true true true days false false ↔ 1 < days) ∧
    psychologyPenalty true true false 1 true false ∧ ¬psychologyPenalty true true false 2 true true ∧
    outsider true false ∧ ¬outsider true true ∧
    (temporaryPsych months true true true ↔ temporaryCounsel months false true) ∧
    ¬temporaryPsych 12 false true true ∧ temporaryCounsel 12 true false := by
  simp [psychologyPenalty,outsider,temporaryPsych,temporaryCounsel]

abbrev psychRenew (sent received hours : Nat) (fee : Bool) :=
  sent ≤ 415 ∧ received ≤ 601 ∧ 20 ≤ hours ∧ fee
abbrev mentalRenew (sent received : Nat) (fee : Bool) :=
  sent ≤ 930 ∧ received ≤ 1130 ∧ fee
abbrev renewalRate (expired : Bool) (biennial application paid : Nat) :=
  (if expired then application else biennial) = paid

--@ 32121 32122 32213 | 心理续期表四月十五日前含本日寄发、六月一日内收件并核前期二十小时，过期另查新申请费；联合心理上年九月底及十一月底两节点 | 月日数为有效日期序，按正常双年周期及各自当年定额，逾期仅核新增申请费项目，不断定总费用
theorem renewalDates (fee renewal : Nat) :
    psychRenew 415 601 20 true ∧ ¬psychRenew 415 602 20 true ∧ ¬psychRenew 415 601 19 true ∧
    (renewalRate true renewal fee renewal ↔ fee = renewal) ∧
    mentalRenew 930 1130 true ∧ ¬mentalRenew 930 1201 true := by
  simp [psychRenew,mentalRenew,renewalRate]

abbrev licenseHearing (registered certified : Bool) (lead : Nat) := (registered ∨ certified) ∧ 15 ≤ lead
abbrev restorationVote (elapsed votes : Nat) := 36 < elapsed ∧ 5 ≤ votes
abbrev socialRestoration (elapsed : Nat) (ceased : Bool) := 36 ≤ elapsed ∧ ceased

--@ 32123 32124 32175 | 两业听证均提前十五天用挂号或认证邮件；过三年后心理恢复须至少五票，社工另核撤销原因消失 | 仅整月超过三周年样本，不判断心理条文周年当日，均为裁量权限
theorem restorePsychology (elapsed votes : Nat) (h : 36 < elapsed) :
    licenseHearing true false 15 ∧ licenseHearing false true 15 ∧ ¬licenseHearing true true 14 ∧
    ((socialRestoration elapsed true ∧ ¬restorationVote elapsed votes) ↔ votes < 5) ∧
    ¬socialRestoration elapsed false := by
  simp [licenseHearing,restorationVote,socialRestoration] <;> omega

abbrev selfRisk (psych clear explicitRefusal conductRefusal : Bool) :=
  clear ∧ (explicitRefusal ∨ (psych ∧ conductRefusal))
abbrev reasonableStep (warn police voluntary initiate : Bool) := warn ∨ police ∨ voluntary ∨ initiate
abbrev threatTrigger (threat intent capability knownHistory clearDanger : Bool) :=
  (threat ∧ intent ∧ capability) ∨ (knownHistory ∧ clearDanger)

--@ 32125 32170 32171 | 只按自危条款明文，心理师拒绝治疗含行为表示，社工写明示拒绝，差异恰在明确现实危险、仅行为拒绝；对他危害另分明确威胁与已知暴力史支路 | 已假定必要性，拒绝是否也构成明示外定；合理防护限专业审慎、对象可识别且不增加危险，警示等取其一，不推法外全面披露
theorem textualRefusal (clear explicitRefusal conductRefusal : Bool) :
    ((selfRisk true clear explicitRefusal conductRefusal ∧ ¬selfRisk false clear explicitRefusal conductRefusal) ↔
      clear ∧ explicitRefusal = false ∧ conductRefusal) ∧
    reasonableStep false false true false ∧ reasonableStep false true false false ∧
    threatTrigger false false false true true ∧ ¬threatTrigger true true false false true := by
  cases clear <;> cases explicitRefusal <;> cases conductRefusal <;> decide

abbrev familyWaiver (one two : Bool) := one ∧ two
abbrev examException (warned court judge condition confession : Bool) :=
  warned ∧ court ∧ judge ∧ condition ∧ confession = false
abbrev trialPrivilege (licensed publicAgency diagnosis : Bool) :=
  (licensed ∨ publicAgency) ∧ diagnosis

--@ 32172 32221 32222 | 社工与心理咨询诉讼特权均及政府受雇通道；经告知的法院检查例外仍限精神状态议题，不能借此作认罪供述；家庭治疗同意豁免须两名参与者都同意 | 仅两个受疗家人，无其他§172豁免，分开检查§135B与§172A法庭路径；不消解§135B所引132编号
theorem confessionLimit (warned condition : Bool) :
    trialPrivilege false true true ∧ ¬trialPrivilege true false false ∧
    (examException warned true true condition false ↔ warned ∧ condition) ∧
    ¬examException true true true true true ∧ familyWaiver true true ∧ ¬familyWaiver true false := by
  simp [trialPrivilege,examException,familyWaiver]

abbrev socialClinical (certified specialized : Bool) (allMonths postMaster : Nat) :=
  certified ∧ specialized ∧ 36 ≤ allMonths ∧ 24 ≤ postMaster
abbrev independentBar (holdsIndependent independent : Bool) := independent ∧ holdsIndependent = false
abbrev publicPractice (duties solelyAgency : Bool) := duties ∨ solelyAgency
abbrev socialRenewal (publicEmployee continued ce sworn paid : Bool) :=
  (ce ∨ (publicEmployee ∧ continued)) ∧ sworn ∧ paid

--@ 32165 32166 32168 32169 32174 | 独立临床须先认证及专考，三年经验含硕后两年，普通社工资格不足；政府职务例外不自动免续期教育，另须持续在业 | 固定适格经验、资质、医保条件与法定誓书；公共机关限州县市，未把官方一般头衔扩为独立临床
theorem socialExperience (pre post : Nat) :
    (socialClinical true true (pre+post) post ↔ 24 ≤ post ∧ 36 ≤ pre+post) ∧
    ¬socialClinical true false 36 28 ∧ independentBar false true ∧ publicPractice false true ∧
    socialRenewal true true false true true ∧ ¬socialRenewal true false false true true ∧
    ¬socialRenewal true true false false true := by
  simp [socialClinical,independentBar,publicPractice,socialRenewal] <;> grind

abbrev behaviorPlan (education service supervised claims : Bool) :=
  (education ∨ service) ∧ supervised ∧ claims = false
abbrev peerWork (selfHelp claims : Bool) := selfHelp ∧ claims = false
abbrev prohibitedAd (date : Nat) (licensed exempt claimed : Bool) :=
  19890301 ≤ date ∧ licensed = false ∧ exempt = false ∧ claimed
abbrev literalPenalty (date : Nat) (offending : Bool) := date = 19890301 ∧ offending

--@ 32207 32208 32209 32220 | 互助及监督下教育或服务计划均非冒称执照许可；§164的自该日起与§171原印在该日对日期比较不同 | 仅逐字日期过滤，1989年3月1日后不反推无罚，更不否定申请禁令；claimed含向公众暗示身份，固定未获豁免的婚家治疗称号
theorem dateWords (date : Nat) :
    ((prohibitedAd date false false true ∧ ¬literalPenalty date true) ↔ 19890301 < date) ∧
    behaviorPlan true false true false ∧ ¬behaviorPlan false true true true ∧
    peerWork true false ∧ ¬peerWork true true := by
  simp [prohibitedAd,literalPenalty,behaviorPlan,peerWork] <;> omega

abbrev mentalHours (years total individual : Nat) :=
  2 ≤ years ∧ 200 ≤ total ∧ 100 ≤ individual
abbrev denyMental (size votes : Nat) (unfit : Bool) := unfit ∧ size < 2*votes
abbrev issueSubpoena (party relevant reasonable : Bool) := party ∧ relevant ∧ reasonable

--@ 32210 32214 32219 | 婚姻家庭治疗硕后两年二百小时内至少一百个别督导；不适任拒发另须多数，听证当事人传票须一般关联及合理范围 | 固定合格导师与机构、伦理失范等既定事由，非票决传票
theorem clinicalHours (individual other : Nat) :
    (mentalHours 2 (individual+other) individual ↔
      100 ≤ individual ∧ 200 ≤ individual+other) ∧ ¬denyMental 6 3 true ∧
    denyMental 6 4 true ∧ issueSubpoena true true true ∧ ¬issueSubpoena true true false := by
  simp [mentalHours,denyMental,issueSubpoena] <;> grind


/- Personal registrations, premises and distinct decision clocks -/
abbrev pharmacyExam (graduate approved paid : Bool) := graduate ∧ approved ∧ paid
abbrev retractSchool (lowered notice hearing : Bool) := lowered ∧ notice ∧ hearing
abbrev assistantCoverage (hours grantedExtra : Nat) (own manager : Bool) :=
  hours ≤ 6 + grantedExtra ∧ own = false ∧ manager = false
abbrev conspicuousCertificate (holder business visible : Bool) := holder ∧ business ∧ visible
abbrev continuingStore (successor inCharge present : Bool) := successor ∧ inCharge ∧ present

--@ 32336 32348 32369 32423 | 药学院批准与毕业缴费为普通考试条件，降标后撤批须通知听证；助药师每二十四小时六小时替岗即使延长不准自营管理；遗属续业仍需在场主管和显证 | 限助药师证书非技术员，延时已获批准；续业固定合格遗属和注册药剂师
theorem pharmacistCoverage (hours extra : Nat) :
    pharmacyExam true true true ∧ ¬pharmacyExam true false true ∧ ¬retractSchool true true false ∧
    ((assistantCoverage hours extra false false ∧ ¬assistantCoverage hours 0 false false) ↔
      6 < hours ∧ hours ≤ 6+extra) ∧ ¬assistantCoverage 2 8 false true ∧
    ¬continuingStore true true false ∧ continuingStore true true true ∧
    ¬conspicuousCertificate true true false := by
  simp [pharmacyExam,retractSchool,assistantCoverage,continuingStore,conspicuousCertificate] <;> grind

abbrev personalCE (first second : Nat) := 20 ≤ first ∧ 20 ≤ second
abbrev auditBreach (short : Bool) (days : Nat) := short ∨ 7 < days
abbrev contactRecord (months : Nat) (participant completion credit : Bool) :=
  24 ≤ months ∧ participant ∧ completion ∧ credit
abbrev instructorTimes (taught : Nat) := min 1 taught

--@ 32347 9917 9918 | 两年总四十学时，逐年合规仅二十加二十；即使学时足够，抽查收件七日内未举证亦触发罚则，记录至少两年；同课教师年度仅计一次 | 无现役等豁免，记录另有提供者课程名号，培训期间按日历年，记录期从完成算
theorem annualEducation (first second : Nat) (h : first+second=40) :
    (personalCE first second ↔ first = 20 ∧ second = 20) ∧
    auditBreach false 8 ∧ ¬auditBreach false 7 ∧ auditBreach true 1 ∧
    contactRecord 24 true true true ∧ ¬contactRecord 23 true true true ∧
    instructorTimes 3 = 1 := by
  simp [personalCE,auditBreach,contactRecord,instructorTimes] <;> omega

abbrev ceApplication (lead : Nat) (complete statedHours : Bool) :=
  30 ≤ lead ∧ complete ∧ statedHours
abbrev deniedReview (days : Nat) (written : Bool) := days ≤ 30 ∧ written
abbrev postgraduate (authorized acpe topic passed : Bool) :=
  (authorized ∨ acpe) ∧ topic ∧ passed

--@ 9915 9916 9919 | 项目申请提前至少三十天与拒绝后书面复查三十天内方向相反；研究生课程另须合格主办、指定学科与合格完成 | 相同天数作不同起点的比较，申请限定授权提供者普通审批，复查限执行主任或代理决定，不把学时说明当实际学分
theorem approvalWindows (d : Nat) :
    ((ceApplication d true true ∧ deniedReview d true) ↔ d = 30) ∧
    ¬ceApplication 30 true false ∧ ¬deniedReview 30 false ∧
    postgraduate false true true true ∧ ¬postgraduate false false true true ∧
    ¬postgraduate true false false true := by
  simp [ceApplication,deniedReview,postgraduate] <;> omega

abbrev evenPersonal (year : Nat) := year % 2 = 0
abbrev oddPremises (year : Nat) := year % 2 = 1
abbrev lateLawExam (months : Nat) := 24 < months
abbrev serviceWaiver (lastActiveMD : Nat) := 1001 < lastActiveMD

--@ 32347 9913 32431 9924 9875 | 正常在册个人药师与药店、核药房许可十二月三十一日到期年份相反，个人无处分逾两年另考；现役延至双年届满年度十月一日之后才触发本轮继续教育豁免 | 仅完整周期，忽略首次短期及个别特别令，按年内最后服役月日比较，服役效力延长另判
theorem yearParity (year : Nat) :
    (evenPersonal year ↔ ¬oddPremises year) ∧ ¬lateLawExam 24 ∧ lateLawExam 25 ∧
    ¬serviceWaiver 1001 ∧ serviceWaiver 1002 := by
  simp [evenPersonal,oddPremises,lateLawExam,serviceWaiver] <;> omega

abbrev techNoExam (external equivalent : Bool) := external ∧ equivalent
abbrev techViolation (licensed acts claims : Bool) := licensed = false ∧ (acts ∨ claims)
abbrev techFine (repeatOffense : Bool) := if repeatOffense then 10000 else 5000
abbrev investigatePharmacy (practiceComplaint tech : Bool) (sectionNo : Nat) :=
  practiceComplaint ∧ (tech ∨ (24 ≤ sectionNo ∧ sectionNo ≤ 42))

--@ 32351 32352 32353 32419 | 技术员外州证须同等认定才入免试裁量；无证实际或冒称均入，累犯罚金上限翻倍，执业投诉调查与一般法条违反调查不互相排除 | 无照行为限以已登记身份，罚金按定罪后，§32条号只采主整号，未把强制调查当作强制处分
theorem technicianOffense (n : Nat) :
    techNoExam true true ∧ ¬techNoExam true false ∧
    techViolation false true false ∧ techViolation false false true ∧
    techFine true = 2 * techFine false ∧ investigatePharmacy true true n ∧
    investigatePharmacy true false 42 ∧ ¬investigatePharmacy true false 43 := by
  simp [techNoExam,techViolation,techFine,investigatePharmacy]

abbrev internRole (years : Nat) (higher registered direct : Bool) :=
  (2 ≤ years ∨ higher) ∧ registered ∧ direct
abbrev internVaccine (qualified training : Bool) := qualified ∧ training
abbrev ministerial (supervised judgment : Bool) := supervised ∧ judgment = false
abbrev rehabSeal (successful : Bool) (months : Nat) := successful ∧ 60 ≤ months

--@ 32355 32417 32356 | 实习登记、学业及直接监督均要核；接种还要培训与合格监督，单纯辅助例外不容专业判断；顺利完成康复也不得早于加入后五年封存 | 实习资格与支持人员分开，接种限指定品种与认可课程，封存限正式项目参与记录
theorem internConstraints (months : Nat) :
    internRole 2 false true true ∧ internRole 1 true true true ∧ ¬internRole 2 true false true ∧
    ¬internVaccine true false ∧ ¬internVaccine false true ∧
    ministerial true false ∧ ¬ministerial true true ∧
    (rehabSeal true months ↔ 60 ≤ months) ∧ ¬rehabSeal false 72 := by
  simp [internRole,internVaccine,ministerial,rehabSeal]

abbrev boardAccess (pending counsel named : Bool) := pending ∧ (counsel ∨ named)
abbrev verdictReport (section30 embossed instant cause place : Bool) := section30 ∧ embossed ∧ instant ∧ cause ∧ place
abbrev convictionTiming (knownAt fileAt : Nat) := knownAt ≤ fileAt ∧ fileAt ≤ knownAt + 12
abbrev hearingQuorum (present : Nat) := 3 ≤ present
abbrev fullFinding (present size : Nat) (guilty : Bool) := present = size ∧ guilty
abbrev menaceVote (votes size : Nat) (hearing danger : Bool) := hearing ∧ danger ∧ size < 2*votes

--@ 32380 32391 32402 32420 32421 | §30定罪须出具盖印时间事由地点，投诉十二月从委员会知悉算；待决律师可查。三人听证足数不等于全会有罪认定或对用药危害的全员多数票 | 全会出席按字面固定，纯票数假设七席非实际员额；三种权限分开，未裁断司法凭证送达与实际知悉同日
theorem hearingPaths (known elapsed : Nat) :
    verdictReport true true true true true ∧ ¬verdictReport true false true true true ∧
    (convictionTiming known (known+elapsed) ↔ elapsed ≤ 12) ∧ boardAccess true true false ∧
    hearingQuorum 3 ∧ ¬fullFinding 3 7 true ∧ ¬menaceVote 3 7 true true ∧ menaceVote 4 7 true true := by
  simp [verdictReport,convictionTiming,boardAccess,hearingQuorum,fullFinding,menaceVote]

abbrev publicRegister (examPermit monies copy : Bool) := examPermit ∧ monies ∧ copy
abbrev annualComplaints (external internal published summary39D : Bool) :=
  external ∧ internal ∧ published ∧ summary39D
abbrev website (years lag : Nat) := 10 ≤ years ∧ lag ≤ 30
abbrev addedMember (years : Nat) (requested : Bool) := requested ∧ years ≤ 3

--@ 32357 32368 | 登记收支副本已公开仍可能缺年报数据；自发调查和§39D汇总两项少一不可 | 年报固定十二月三十一日前含本日送齐机关，固定全部适用、外部投诉和公开均完备
theorem pharmacyAccountability (selfStarted summary : Bool) :
    (publicRegister true true true ∧ ¬annualComplaints true selfStarted true summary ↔
      selfStarted = false ∨ summary = false) ∧ ¬publicRegister true true false := by
  cases selfStarted <;> cases summary <;> decide

--@ 32448 | 网站至少保留十年与数据源提交最多三十天分别成立，延迟一日足以错过提交期限 | 三十日起于数据可用，非官网统一刊登期限，固定资料属两款范围
theorem pharmacySource (retained lag : Nat) :
    (website retained lag ∧ ¬website retained (lag+1) ↔ 10 ≤ retained ∧ lag = 30) := by
  unfold website
  omega

--@ 32449 | 顾问正式增补须委员会请求方可任命且不得逾三年，正常指定成员三年，补缺仅原余任 | 限具备专长、委员任命权限及任期，时长均以整年，非任命命令
theorem advisoryTerms (elapsed : Nat) (h : 0 < elapsed) (h₁ : elapsed < 3) :
    addedMember 3 true ∧ ¬addedMember 4 true ∧ ¬addedMember 1 false ∧
    (3 - elapsed < 3 ∧ 0 < 3 - elapsed) := by
  simp [addedMember] <;> omega

abbrev wholesaleCovered (controlled proprietary : Bool) := controlled ∧ proprietary = false
abbrev wholesaleOffense (licensed sale title retail : Bool) :=
  (licensed = false ∧ (sale ∨ title)) ∨ (retail ∧ title)
abbrev locationLicenses (sites licensed : Nat) := sites ≤ licensed
abbrev inHoursInspect (hours : Bool) := hours = true

--@ 32424 32425 32426 32427 32445 9863 | 受管制且非专利专有药品销售场景，批发按地点取证，主要营业处还须单独管制登记；无照称号与零售冒称分别触发，营业时间可查 | 排除§35等，计数按不同已覆盖地点，均假定主要营业场所，§41A仅用制造销售排除，未推全部储运
theorem wholesaleSites (sites : Nat) :
    wholesaleCovered true false ∧ ¬wholesaleCovered false false ∧ ¬wholesaleCovered true true ∧
    wholesaleOffense false false true false ∧ wholesaleOffense false true false false ∧
    wholesaleOffense true false true true ∧ ¬wholesaleOffense true true true false ∧
    (locationLicenses sites 1 ↔ sites ≤ 1) ∧ ¬locationLicenses 2 1 ∧ inHoursInspect true := by
  simp [wholesaleCovered,wholesaleOffense,locationLicenses,inHoursInspect]

abbrev wholesaleRenewal (md : Nat) := md ≤ 1201
abbrev wholesaleSubstanceRenewal (md : Nat) := md < 1130
abbrev registrationLength (wholesale : Bool) := if wholesale then 12 else 24

--@ 32425 9864 9865 | 批发营业证续期至十二月一日含当日，管制登记要求十一月三十日前；恰十一月三十和十二月一日有差 | 有效月日序，登记十二月一日开始一年，药房及外包管制登记偶数年一月一日开始两年，不含迟延费
theorem wholesaleCalendar (month day : Nat)
    (novDec : month = 11 ∨ month = 12) (pos : 1 ≤ day) (nov : month = 11 → day ≤ 30) :
    ((wholesaleRenewal (100*month+day) ∧ ¬wholesaleSubstanceRenewal (100*month+day)) ↔
      (month = 11 ∧ day = 30) ∨ (month = 12 ∧ day = 1)) ∧
    registrationLength false = 2 * registrationLength true := by
  simp [wholesaleRenewal,wholesaleSubstanceRenewal,registrationLength] <;> omega

abbrev registrationIssue (qualified publicConflict completed checkOrOrder : Bool) :=
  qualified ∧ publicConflict = false ∧ completed ∧ checkOrOrder
abbrev wholesaleClass (issued transferred listed : Bool) := issued ∧ transferred = false ∧ listed
abbrev inspectStage (applicant registrant : Bool) := applicant ∨ registrant

--@ 9859 9860 9861 9862 9867 9868 9869 | 先核营业许可资格、公共利益判断和完整缴费申请，再核实际颁发、不可转让及授权类别；申请人也在可检查范围 | 固定批发管制物，公共利益不相容是机关认定，支票汇票已足额有效，检查需另符合规章
theorem registrationStages (conflict : Bool) :
    (registrationIssue true conflict true true ↔ conflict = false) ∧
    ¬registrationIssue false false true true ∧ ¬registrationIssue true false true false ∧
    ¬wholesaleClass false false true ∧ ¬wholesaleClass true true true ∧ ¬wholesaleClass true false false ∧
    wholesaleClass true false true ∧ inspectStage true false := by
  simp [registrationIssue,wholesaleClass,inspectStage]

abbrev drugRetail (sale exposed compoundDispense : Bool) := sale ∨ exposed ∨ compoundDispense
abbrev wordsOnly (city localPermit written : Bool) := city = false ∧ localPermit = false ∧ written
abbrev openPharmacy (registered permit : Bool) := registered ∧ permit
abbrev restrictedFill (beneficiary newEngland mailed verified : Bool) :=
  beneficiary ∧ newEngland ∧ (mailed → verified = true)

--@ 32429 32430 32431 32432 32445 | 展售也可构成药品业务；非城市无持证店时书面用词例外不代替营业登记与许可。限制药房只供计划受益人且须居新英格兰，邮购另核医师 | 受管制非专有药，符合地域口径，计划与邮寄均已获其他必要批准，verified为核验新英格兰执业
theorem permitNotWording :
    drugRetail false true false ∧ wordsOnly false false true ∧ ¬wordsOnly true false true ∧
    ¬openPharmacy false false ∧ ¬openPharmacy true false ∧
    restrictedFill true true false false ∧ ¬restrictedFill true false false true ∧
    ¬restrictedFill true true true false := by decide

inductive Permit where
  | ordinary | nuclear | infusion
  deriving DecidableEq
abbrev decisionLate (days : Nat) (decided : Bool) := 150 < days ∧ decided = false
abbrev expressApproval (p : Permit) (days : Nat) (decided applicantDelay : Bool) :=
  p ≠ .ordinary ∧ decisionLate days decided ∧ applicantDelay = false

--@ 32431 32433 32434 | 三类均有150日决定期限；核药房与居家输注药房另明定逾期视准且排除申请人致迟，普通§39没有这一句 | 申请后整日序，届满仍无决定，迟延原因独立输入。仅比较三条明文，不主张一般许可被拒或外法无补充
theorem noImportedApproval (days : Nat) (decided delay : Bool) :
    ((expressApproval .nuclear days decided delay ∧ expressApproval .infusion days decided delay ∧
      ¬expressApproval .ordinary days decided delay) ↔ 150 < days ∧ decided = false ∧ delay = false) ∧
    decisionLate 151 false ∧ ¬expressApproval .nuclear 151 false true ∧
    ¬expressApproval .infusion 150 false false := by
  simp [expressApproval,decisionLate,and_assoc]

abbrev nuclearTraining (lab total months practical : Nat) :=
  200 ≤ total ∧ lab ≤ 60 ∧ (3 ≤ months ∨ 500 ≤ practical)
abbrev nuclearOpen (qualified : Nat) (nameHours retention : Nat) :=
  1 ≤ qualified ∧ nameHours ≤ 72 ∧ 3 ≤ retention

--@ 32433 9876 9877 | 核药师二百学时内实验至多六十，实践全职三月或五百小时；在岗合格者不得少于一，病人姓名记录至多72小时与进销记录至少三年独立 | 固定已注册并有合格带教、经验宣誓书等；实验仅指计入的二百学时，姓名记录从调剂起
theorem nuclearTrainingRoutes (hours : Nat) :
    (nuclearTraining 60 200 2 hours ↔ 500 ≤ hours) ∧ nuclearTraining 60 200 3 450 ∧
    ¬nuclearTraining 61 200 3 500 ∧ nuclearOpen 1 72 3 ∧ ¬nuclearOpen 0 50 4 ∧
    ¬nuclearOpen 1 73 3 ∧ ¬nuclearOpen 1 72 2 := by
  simp [nuclearTraining,nuclearOpen]

abbrev permitSuspension (present votes : Nat) (notice hearing : Bool) :=
  3 ≤ present ∧ 3 ≤ votes ∧ notice ∧ hearing
abbrev summaryOffer (days : Nat) := days ≤ 7
abbrev noticeHearing (businessDays : Nat) := businessDays ≤ 15
abbrev noticeStill (rescinded finalAction finalDecision : Bool) := rescinded = false ∧ ¬(finalAction ∧ finalDecision)
abbrev controlledHearing (days : Nat) := days ≤ 7
abbrev effectiveSummary (concluded dissolved withdrawn : Bool) :=
  concluded = false ∧ dissolved = false ∧ withdrawn = false

--@ 32443 32447 9856 9858 9871 | 普通停证听证三人及三赞成；紧急停药房证七日给听证机会，管制登记停权后七日开必要性听证，非惩戒停止或隔离通知另为十五工作日 | 同一机构不同措施，机会、召开及起算点不合并；给定各自紧急事实和权限，司法提前解除单列，未将11.13所引11.15改号
theorem measuresDiffer (days businessDays : Nat) (h : businessDays ≤ days) :
    permitSuspension 3 3 true true ∧ ¬permitSuspension 3 2 true true ∧
    ((noticeHearing businessDays ∧ ¬summaryOffer days) ↔ 7 < days ∧ businessDays ≤ 15) ∧
    (controlledHearing days → noticeHearing businessDays) ∧
    noticeStill false true false ∧ ¬noticeStill true false false ∧
    effectiveSummary false false false ∧ ¬effectiveSummary false true false := by
  simp [permitSuspension,noticeHearing,summaryOffer,controlledHearing,noticeStill,effectiveSummary] <;> omega

abbrev compoundingPath (sterile g h i j : Bool) := if sterile then g ∨ i ∨ j else h ∨ j
abbrev staffScope (institution activeSterile : Bool) := institution = false ∨ activeSterile
abbrev changeReport (elapsed : Nat) (annual nonresident goodStanding : Bool) :=
  annual ∧ elapsed ≤ 30 ∧ (nonresident → goodStanding = true)
abbrev specialHours (g h i : Bool) (sterile complex : Nat) :=
  ((g ∨ i) → 5 ≤ sterile) ∧ (h → 3 ≤ complex)

--@ 32437 32438 32439 32440 32441 32347 | 无菌配制G/I与复杂非无菌H类别不可错置，J限相应外州许可；G/H员工名单全员、I限相关人员，年报外变更30日，J另核良好证明，个人学时五与三分流 | 固定受管制品、在许可场所执业、年度20总量满足且未另跨类直接从事或监督；只核各类必要许可，J按对应项目
theorem compoundingTracks (s c : Nat) :
    compoundingPath true false false true false ∧ ¬compoundingPath false false false true false ∧
    compoundingPath false false true false false ∧ ¬compoundingPath true false true false false ∧
    compoundingPath true false false false true ∧ staffScope false false ∧ ¬staffScope true false ∧
    changeReport 30 true false false ∧ ¬changeReport 31 true false false ∧
    ¬changeReport 30 true true false ∧
    (specialHours true true false s c ↔ 5 ≤ s ∧ 3 ≤ c) := by
  simp [compoundingPath,staffScope,changeReport,specialHours]

abbrev specialProduction (irregular missing : Bool) := irregular ∨ missing
abbrev registeredProduction (producer federal state : Bool) := producer ∨ (federal ∧ state)
abbrev provisionalGate (recentInspection approvedOther : Bool) := recentInspection = false ∧ approvedOther
abbrev distributionGate (inspected : Bool) := inspected = true

--@ 32428 32437 | 异常数量或缺少可追责文档择一即触发特别路径，生产者或联邦州双重外包登记；州内缺前两年检查可临时配制，不当然准分发 | 其余cGMP与资格前提已具，外包限州内临时获批无菌制剂，实际检查前只核分发禁令
theorem outsourcing (federal state : Bool) :
    specialProduction true false ∧ specialProduction false true ∧
    (registeredProduction false federal state ↔ federal ∧ state) ∧ registeredProduction true false false ∧
    provisionalGate false true ∧ ¬provisionalGate true true ∧ ¬distributionGate false := by
  simp [specialProduction,registeredProduction,provisionalGate,distributionGate]

abbrev adverseCeiling (businessDays : Nat) := businessDays ≤ 7
abbrev recallLog (days years : Nat) := days ≤ 7 ∧ 10 ≤ years
abbrev penaltyDaily (late : Nat) := 1000 * late
abbrev hearingRequest (businessDays : Nat) (written : Bool) := businessDays ≤ 15 ∧ written
abbrev penaltyDue (notification resolved : Nat) (appeal : Bool) :=
  if appeal then resolved+15 else notification+30

--@ 32435 32450 | 严重事件报告七工作日与召回日志七日提供十年保留有别；单项持续逾纠正期第26日累计日罚上界才超过一般单项上界，听证请求与付款起点不同 | 严重不良事件从任何雇员知悉，报告仅最迟界限。罚款另假定已下纠正令未遵，两个独立上界不相加，未裁断实际裁量
theorem penaltyClocks (days notice resolved : Nat) :
    adverseCeiling 7 ∧ ¬recallLog 8 10 ∧ ¬recallLog 7 9 ∧
    (25000 < penaltyDaily days ↔ 26 ≤ days) ∧ hearingRequest 15 true ∧
    ¬hearingRequest 16 true ∧ ¬hearingRequest 13 false ∧
    (penaltyDue notice resolved true < penaltyDue notice resolved false ↔ resolved < notice+15) := by
  simp [adverseCeiling,recallLog,penaltyDaily,hearingRequest,penaltyDue] <;> omega


abbrev adequatePA (continuous full openLicense paPrincipal : Bool) :=
  continuous ∧ full ∧ openLicense ∧ paPrincipal = false
abbrev physicalOverlay (eligible : Prop) (onSite : Bool) := eligible ∧ onSite = true
abbrev professionalLimit (otMedicine respiratoryMedicine : Bool) :=
  otMedicine = false ∧ respiratoryMedicine = false

--@ 32710 9721 10393 | 连续监督与现场在场不同；把在场作硬条件恰漏掉合格非现场监督，身在现场也不能弥补执照受限或助理替代主决策 | 非紧急服务，助理及机构授权、沟通与替代安排均满足，openLicense表示执照无限制
theorem presenceOverlay (continuous full unrestricted principal onSite : Bool) :
    let eligible := adequatePA continuous full unrestricted principal
    ((eligible ∧ ¬physicalOverlay eligible onSite) ↔
      continuous ∧ full ∧ unrestricted ∧ principal = false ∧ onSite = false) ∧
    ¬physicalOverlay (adequatePA true true false false) true ∧
    ¬physicalOverlay (adequatePA true true true true) true ∧
    ¬adequatePA false true true false := by
  simp [adequatePA,physicalOverlay] <;> grind

--@ 32318 32334 | 两组授权均未授一般行医权，具有两证仍不能仅凭其一或两者实施超范围的一般医疗 | 仅指超范围行医，不排其他身份授权
theorem noGeneralMedicine (ot rt : Bool) :
    ¬professionalLimit ot rt ↔ ot ∨ rt := by
  cases ot <;> cases rt <;> decide


/- Dentistry -/
abbrev dentalCollege (preDental : Bool) (years shortest : Nat) :=
  32 ≤ shortest ∧ (4 ≤ years ∨ (preDental ∧ 3 ≤ years))
abbrev retryDentist (months attempts : Nat) := months ≤ 36 ∧ attempts ≤ 2
abbrev dentalExamForm (oral written : Bool) := oral ∨ written

--@ 32454 32458 32460 | 两年合格预科允许三学年课程但不降低单学年三十二周；考试可口试，三年内仅两次重考权 | 其余学校条件和学历门槛已核，考试形式由机关选择，按整月同日，重考已付费
theorem dentistryCalendar (years weeks : Nat) :
    ((dentalCollege true years weeks ∧ ¬dentalCollege false years weeks) ↔ years = 3 ∧ 32 ≤ weeks) ∧
    retryDentist 36 2 ∧ ¬retryDentist 35 3 ∧ ¬retryDentist 37 1 ∧
    dentalExamForm true false ∧ dentalExamForm false true := by
  simp [dentalCollege,retryDentist,dentalExamForm] <;> omega

abbrev limitedExtension (years daysPerWeek : Nat) (clinicalExam : Bool) :=
  years ≤ 5 ∨ clinicalExam ∨ 4 ≤ daysPerWeek
abbrev temporaryPlace (months : Nat) (designated direction : Bool) :=
  months ≤ 24 ∧ designated ∧ direction
abbrev freeProgram (qualified nonprofit volunteerOnly : Bool) := qualified ∧ nonprofit ∧ volunteerOnly

--@ 32452 32455 32456 32457 | 五年有限登记实践限制对全职教师或通过临床考者有例外，临时登记两年限地点及指导；志愿免费项目免收费不能替代资格 | 以完整年、合格教学工作日、月计，固定每次续发获准、继续教育场所及指定非营利项目
theorem dentalRoutes (years days : Nat) (h : 5 < years) :
    (limitedExtension years days false ↔ 4 ≤ days) ∧ limitedExtension 6 2 true ∧
    temporaryPlace 24 true true ∧ ¬temporaryPlace 24 false true ∧ ¬temporaryPlace 25 true true ∧
    freeProgram true true true ∧ ¬freeProgram false true true := by
  simp [limitedExtension,temporaryPlace,freeProgram] <;> omega

abbrev waivedDentalExam (years : Nat) (cert equivalent : Bool) := 5 ≤ years ∧ cert ∧ equivalent
abbrev recheckDental (practicedFirstFive : Bool) (lapse : Nat) := practicedFirstFive = false ∨ 5 ≤ lapse
abbrev feeDefault (paidMD : Nat) (byHearing extra : Bool) := 401 ≤ paidMD ∧ ¬(byHearing ∧ extra)

--@ 32453 32459 32461 | 外州合法执业五年可免考不挡日后连续五年断证复查；四月一日缴双年费已迟，但最迟听证时连加收额缴清可补正 | 已有等同审查和证明，复查为许可非自动停证，开始五年未在州内执业单列
theorem laterReview (lapse : Nat) :
    waivedDentalExam 5 true true ∧ ¬waivedDentalExam 5 true false ∧
    (recheckDental true lapse ↔ 5 ≤ lapse) ∧ recheckDental false 0 ∧
    feeDefault 401 true false ∧ ¬feeDefault 401 true true ∧ ¬feeDefault 331 false false := by
  simp [waivedDentalExam,recheckDental,feeDefault]

abbrev hygienistStudent (age semesters : Nat) (fullTime : Bool) := 19 ≤ age ∧ 4 ≤ semesters ∧ fullTime
abbrev publicHygiene (years : Nat) (training setting : Bool) := 3 ≤ years ∧ training ∧ setting
abbrev hygieneForm (described disclaimer : Bool) (recommended : Nat) :=
  described ∧ disclaimer ∧ recommended = 90
abbrev assistantTraining (age months : Nat) (prior notice certification enrolled extra : Bool) :=
  18 ≤ age ∧ prior = false ∧ notice ∧ certification ∧
  (months ≤ 6 ∨ (enrolled ∧ extra ∧ months ≤ 12))
abbrev annualDentalCE (assistant adopted : Bool) := assistant = false ∨ adopted

--@ 32452 32466 32467 32468 | 卫生员全日制学生考试十九岁四学期，公共卫生另三年临床，表格提示九十日内另行检查；助理十八岁一次六个月训练获批可加六个月，§51A仅采纳后及助理 | notice和certification均在开训前；助理无三职经历且合规受监督，额外期限特定课程，表格只核提示语非病人就诊义务
theorem assistantExtension (months : Nat) :
    hygienistStudent 19 4 true ∧ ¬hygienistStudent 18 4 true ∧ publicHygiene 3 true true ∧
    ¬publicHygiene 2 true true ∧ hygieneForm true true 90 ∧ ¬hygieneForm true false 90 ∧
    ((assistantTraining 18 months false true true true true ∧
      ¬assistantTraining 18 months false true true true false) ↔ 6 < months ∧ months ≤ 12) ∧
    ¬assistantTraining 18 5 true true true true true ∧ ¬annualDentalCE true false ∧ annualDentalCE false false := by
  simp [hygienistStudent,publicHygiene,hygieneForm,assistantTraining,annualDentalCE] <;> omega

abbrev businessProhibition (corp professional ownsName : Bool) := professional = false ∧ (corp ∨ ownsName = false)
abbrev businessContinuation (years : Nat) (successor dentist : Bool) := years ≤ 3 ∧ successor ∧ dentist
abbrev prostheticPractice (written impression : Bool) := ¬(written ∧ impression)
abbrev labAdvertising (generalMedia tradeOrDirectory direct : Bool) :=
  (generalMedia ∧ tradeOrDirectory = false) ∨ direct

--@ 32462 32478 32464 32472 | 专业法人例外与遗属三年续业分开；义齿制造适用书面处方与牙医印模双前提，行业刊物例外不能放行直接揽客 | §49固定新法人，§53遗属受注册牙医管理，广告仅核明文类型，未判言论自由诉讼或其他例外
theorem dentalOffice (years : Nat) :
    businessProhibition true false true ∧ ¬businessProhibition true true false ∧
    (businessContinuation years true true ↔ years ≤ 3) ∧
    prostheticPractice true false ∧ ¬prostheticPractice true true ∧
    ¬labAdvertising true true false ∧ labAdvertising true true true := by
  simp [businessProhibition,businessContinuation,prostheticPractice,labAdvertising]

abbrev investigationAG (reasonable filed : Bool) (months : Nat) := reasonable ∧ filed ∧ months ≤ 3
abbrev deceptiveAd (spoken written deceit : Bool) := (spoken ∨ written) ∧ deceit
abbrev disciplinaryConviction (convicted hearing : Bool) := convicted ∧ hearing
abbrev fineFloor (later : Bool) (fine : Nat) := (if later then 2000 else 1000) ≤ fine

--@ 32451 32469 32470 32471 | 误导口头广告与书面均在列，查有合理根据即报总检察长后三个月内书面反馈；广告罪经听证可停撤，另就虚报证书罚金下限初千再二千 | 分别计算§52虚报、§52A误导及§52B听证，不对所有广告套用同一罚则，§65除外
theorem deceptionProcess (fine : Nat) :
    deceptiveAd true false true ∧ ¬deceptiveAd false true false ∧
    investigationAG true true 3 ∧ ¬investigationAG true true 4 ∧
    ¬disciplinaryConviction true false ∧ disciplinaryConviction true true ∧
    ((fineFloor false fine ∧ ¬fineFloor true fine) ↔ 1000 ≤ fine ∧ fine < 2000) := by
  simp [deceptiveAd,investigationAG,disciplinaryConviction,fineFloor]

abbrev regularDental (relatedFelony repeatedBilling heard : Bool) :=
  (relatedFelony ∨ repeatedBilling) ∧ heard
abbrev immediateDental (publicRisk : Bool) (opportunity : Nat) := publicRisk ∧ opportunity ≤ 7
abbrev dentalCosts (unsubstantiated frivolous badFaith : Bool) :=
  unsubstantiated ∨ frivolous ∨ badFaith
abbrev dentalSeal (completed safe : Bool) := completed ∧ safe
abbrev destroyDental (finished : Nat) := finished + 36

--@ 32473 32474 32475 | 执业重罪与反复不当账单各自可触发听证处分，紧急处分不适用同一前置听证要求，七日内须给听证机会 | 固定适格事实、危急已认定，非必然处分；听证机会不等于听证完成
theorem dentalMeasures (days : Nat) :
    regularDental true false true ∧ regularDental false true true ∧ ¬regularDental true true false ∧
    (immediateDental true days ∧ ¬immediateDental true (days+1) ↔ days = 7) := by
  simp [regularDental,immediateDental] <;> omega

--@ 32476 32503 | 牙科诉讼法院认定滥诉一项已应给费，医师法定报告诉讼仅此一项未够三项并具的可给费条件 | 两案假定善意报告、诉讼适格且法院认定已给定；两条的首项和善意标准分别输入，不作等同
theorem defensiveCosts (unsubstantiated insubstantial bad lackingFaith : Bool) :
    dentalCosts unsubstantiated true bad ∧
    (¬costsPossible insubstantial true lackingFaith ↔ insubstantial = false ∨ lackingFaith = false) ∧
    dentalCosts false true false ∧ ¬costsPossible false true false := by
  cases insubstantial <;> cases lackingFaith <;> simp [dentalCosts,costsPossible]

--@ 32477 | 成功完成牙科康复且无损害方适用封存；三年销毁时点以完成为起点 | 固定符合计划资格，其余复发等情形另判，时间以整月表示
theorem dentalDisposal (completion now : Nat) :
    ¬dentalSeal true false ∧ dentalSeal true true ∧
    (completion ≤ now ∧ now < destroyDental completion ↔
      completion ≤ now ∧ now - completion < 36) := by
  simp [dentalSeal,destroyDental] <;> omega

/- Veterinary practice -/
abbrev vetAccreditation (degree avma board authorityStandard : Bool) := degree ∧ (avma ∨ board ∨ authorityStandard)
abbrev vetExam (approved waiver written english : Bool) := (approved ∨ waiver) ∧ written ∧ english
abbrev deferredVet (graduateDay : Nat) (proof : Bool) := 210 < graduateDay ∧ proof = false

--@ 32480 32481 32482 32483 | 学校学位及任一认可标准，非认可毕业生可按同等认定获豁免，考试仍含英语和书写；已凭院长函考试者毕业迟于210日须等证明 | 非认可豁免固定机关已授；院长函限认可校，延期只限制发证，未宣告考试失效
theorem veterinaryGraduate (d : Nat) :
    vetAccreditation true false false true ∧ ¬vetAccreditation false true true true ∧
    vetExam false true true true ∧ ¬vetExam false true false true ∧
    (deferredVet d false ↔ 211 ≤ d) ∧ ¬deferredVet 225 true := by
  simp [vetAccreditation,vetExam,deferredVet] <;> omega

abbrev veterinaryTemp (approved nextExam examTaken direct : Bool) (cycles : Nat) :=
  direct ∧ cycles ≤ 2 ∧ (if approved then nextExam else examTaken) = true
abbrev veterinaryReciprocity (years : Nat) (moving reciprocal : Bool) := 5 ≤ years ∧ moving ∧ reciprocal
abbrev teachingVet (full board listed : Bool) := full ∧ board ∧ listed
abbrev exemptTrainee (institutional ordinary extern direct : Bool) :=
  direct ∧ (institutional ∨ (ordinary ∧ extern))

--@ 32484 32486 32487 32488 | 兽医临时许可每期六月只续一次，普通认可毕业生须下场应考；外州免理论还须五年连续执业、迁居及互惠。学校许可全职与学生临床两种入口 | 监督为受雇直接监督，外州仍核实考和同等证明，学生在认可校受直接监督，学校登记名单与人员认可均足
theorem clinicalPlacement (cycles : Nat) :
    (veterinaryTemp true true false true cycles ↔ cycles ≤ 2) ∧
    ¬veterinaryTemp false true false true 1 ∧ veterinaryTemp false false true true 2 ∧
    veterinaryReciprocity 5 true true ∧ ¬veterinaryReciprocity 5 false true ∧
    ¬teachingVet false true true ∧ exemptTrainee true false false true ∧
    ¬exemptTrainee false true false true ∧ exemptTrainee false true true true := by
  simp [veterinaryTemp,veterinaryReciprocity,teachingVet,exemptTrainee]

abbrev veterinaryActs (diagnosis treatment policeEMS : Bool) := (diagnosis ∨ treatment) ∧ policeEMS = false
abbrev vetExclusion (emergency farmerNeighbor claims : Bool) :=
  emergency ∨ (farmerNeighbor ∧ claims = false)
abbrev investigationVet (chapterSection : Nat) (related : Bool) :=
  chapterSection = 59 ∨ (chapterSection = 65 ∧ related)
abbrev veterinaryRange (later : Bool) (fine : Nat) := fine ≤ if later then 500 else 200

--@ 32489 32490 32494 32513 | 诊断本可构成执业，指定警犬急救另排除，农户助邻不得冒称；涉及§59投诉须查，未获授权执业再犯罚金额上限提高 | 固定§111C案型或单独的农户邻里帮助，不将免许可视为免民责。刑罚只取罚金选项
theorem veterinaryPenalty (fine : Nat) :
    veterinaryActs true false false ∧ ¬veterinaryActs false true true ∧
    vetExclusion false true false ∧ ¬vetExclusion false true true ∧ investigationVet 59 false ∧
    ¬investigationVet 65 false ∧
    ((veterinaryRange true fine ∧ ¬veterinaryRange false fine) ↔ 200 < fine ∧ fine ≤ 500) := by
  simp [veterinaryActs,vetExclusion,investigationVet,veterinaryRange] <;> omega

abbrev companion (domesticated food productFood : Bool) :=
  domesticated ∧ food = false ∧ productFood = false
abbrev companionDispense (hours : Nat) (relationship emergency timelySupply : Bool) :=
  hours ≤ 120 ∧ relationship ∧ emergency ∧ timelySupply = false
abbrev crueltyReport (ordinary knows suspects : Bool) := ordinary ∧ (knows ∨ suspects)
abbrev lawfulDisposal (elapsed : Nat) (registered certified returnRequested : Bool) :=
  (registered ∨ certified) ∧ returnRequested ∧ 10 ≤ elapsed

--@ 32491 32492 32493 32495 | 通常业务外无偿急救住院费用与通常业务内合理疑虐待报告分开；伴侣动物不含食用产品用途，急需且无法及时获得才核120小时供给上限；遗弃处置另查回执后十天 | 兽医资格、善意、无偿、合格药品、必要通知和回执已返回各自固定，未推无回执结果或具体诊疗方案
theorem veterinaryDuties (ordinary : Bool) (hours : Nat) :
    (expenseDefense true true ordinary true ↔ ¬crueltyReport ordinary false true) ∧
    ¬companion true false true ∧ companion true false false ∧
    (companionDispense hours true true false ↔ hours ≤ 120) ∧ ¬companionDispense 1 true true true ∧
    lawfulDisposal 10 false true true ∧ ¬lawfulDisposal 9 true false true := by
  cases ordinary <;> simp [expenseDefense,crueltyReport,companion,companionDispense,lawfulDisposal]


/- Optometry and dispensing opticians -/
abbrev opticalLicense (exam instrument certificate : Bool) := exam ∧ instrument ∧ certificate
abbrev opticalActivity (diagnosis contactLens superficialBody : Bool) :=
  diagnosis ∨ contactLens ∨ superficialBody
abbrev spectacleSale (professes rx permanent corrective : Bool) :=
  professes = false ∧ (rx ∨ (permanent ∧ corrective = false))

--@ 32544 32549 32559 | 接触镜和表层异物列属验光，普通登记须考试、器械能力与证书；不自称也不执业的商家走处方或固定非矫正商品例外 | 仅§§66至72A适用性，药事另受特条，销售主体不当然免配镜执照
theorem opticalMerchandise (rx correction : Bool) :
    opticalActivity false true false ∧ opticalActivity false false true ∧
    ¬opticalLicense true false true ∧ ¬opticalLicense true true false ∧
    (spectacleSale false rx true correction ↔ rx ∨ correction = false) ∧
    ¬spectacleSale true true true false := by
  simp [opticalActivity,opticalLicense,spectacleSale]

abbrev referral (pressure : Nat) (field vision disease previous written reasons : Bool) :=
  (24 < pressure ∨ field ∨ vision ∨ disease) ∧ ¬(previous ∨ (written ∧ reasons))
abbrev diagnosticAdmission (hours : Nat) (requiredAreas : Bool) := 95 ≤ hours ∧ requiredAreas

--@ 32545 32550 | 诊断药资格课程至少95小时且有分项；眼压大于24与其他异常各自足够启动转诊，以往医师已评估或书面不需并记理由例外 | 整数读数仅比较条文门槛，固定合格验光师与相应检查，未替代其他诊疗义务
theorem referralException (pressure : Nat) (reason : Bool) :
    diagnosticAdmission 95 true ∧ ¬diagnosticAdmission 95 false ∧
    (referral pressure false false false false true reason ↔ 24 < pressure ∧ reason = false) ∧
    referral 24 true false false false false true ∧ ¬referral 25 false false true true false false := by
  simp [diagnosticAdmission,referral]

abbrev bHours (academic clinical : Nat) := 90 ≤ academic ∧ 30 ≤ clinical
abbrev cHours (academic clinical : Nat) := 40 ≤ academic ∧ 20 ≤ clinical
abbrev therapyB (examDate : Nat) (certificate rx : Bool) :=
  19940101 < examDate ∧ certificate ∧ rx
abbrev therapyC (certificate rx opioid : Bool) := certificate ∧ rx ∧ opioid = false
abbrev cRenewal (glaucomaHours : Nat) := 3 ≤ glaucomaHours

--@ 32546 32547 32551 32552 | B与C的课堂和监督临床门槛不同，B路径另有考试日期，C独立证书不支持阿片授权，续证另核三小时 | 同一学时数分别代入两套已满足内容要求的路径，非学分互认；C限§68C指定已注册人员培训路径，不把§73概括语句作药事结论
theorem opticalTracks (academic clinical : Nat) :
    (bHours academic clinical → cHours academic clinical) ∧
    cHours 40 20 ∧ ¬bHours 40 20 ∧ ¬therapyB 19940101 true true ∧
    therapyB 19940102 true true ∧ ¬therapyC true true true ∧ ¬therapyC false true false ∧
    cRenewal 3 ∧ ¬cRenewal 2 := by
  simp [bHours,cHours,therapyB,therapyC,cRenewal] <;> omega

abbrev optFee (md : Nat) := md < 201
abbrev optEducation (md : Nat) := md ≤ 201
abbrev opticianFee (md birthday : Nat) := md ≤ birthday
abbrev optReturn (years : Nat) (notice paid affidavit : Bool) :=
  years ≤ 5 ∧ notice ∧ paid ∧ affidavit

--@ 32553 32566 | 二月一日是验光教育证明可交但年费迟交的唯一边界；配镜双年缴费可含生日。两种临时离开不超五年复登还需通知、补费和宣誓 | 正常已执业，日期按当年月日序，复登限未撤照，未把逾期直接等同失权
theorem februaryBoundary (md : Nat) :
    ((optEducation md ∧ ¬optFee md) ↔ md = 201) ∧ opticianFee 201 201 ∧
    optReturn 5 true true true ∧ ¬optReturn 6 true true true ∧ ¬optReturn 3 false true true := by
  simp [optFee,optEducation,opticianFee,optReturn] <;> omega

abbrev publicLedgers (names amounts duplicate : Bool) := names ∧ amounts ∧ duplicate
abbrev officeMove (written certified filedBefore : Bool) := written ∧ certified ∧ filedBefore
abbrev eyeNotice (days present : Nat) (dispenses : Bool) :=
  3 ≤ present ∧ (if dispenses then 10 else 5) ≤ days
abbrev liftOptician (applied heard interest : Bool) := applied ∧ heard ∧ interest

--@ 32548 32565 32555 32556 32567 32571 | 两会登记收支副本可查，验光师跨镇迁址还要事先通知及认证副本；两种处分听证须三人，通知期五至九天只满足验光一侧，配镜解除另需申请听证及公共利益 | 仅各自所列程序，均从已送达书面通知算，不比较实质处分结果
theorem differentEyeBoards (days : Nat) :
    publicLedgers true true true ∧ ¬publicLedgers true false true ∧
    officeMove true true true ∧ ¬officeMove true false true ∧
    ((eyeNotice days 3 false ∧ ¬eyeNotice days 3 true) ↔ 5 ≤ days ∧ days ≤ 9) ∧
    ¬eyeNotice 12 2 true ∧ ¬liftOptician true true false ∧ liftOptician true true true := by
  simp [publicLedgers,officeMove,eyeNotice,liftOptician] <;> omega

abbrev tradeAdvertising (names examRoom typeMatches prescription : Bool) :=
  names ∧ examRoom ∧ typeMatches ∧ prescription
abbrev opticalFixedPrice (freeClaim excludesServices includesLens details : Bool) :=
  freeClaim = false ∧ excludesServices ∧ (includesLens → details = true)
abbrev opticalFine (later : Bool) (fine : Nat) :=
  if later then 200 ≤ fine ∧ fine ≤ 500 else 50 ≤ fine ∧ fine ≤ 200
abbrev eyeSpacing (entrance distinct signs notice feeSharing : Bool) :=
  (entrance ∨ (distinct ∧ signs ∧ notice)) ∧ feeSharing = false

--@ 32557 32558 32560 32561 | 商号展示姓名、固定价广告标明不含服务和镜片参数，独立直达入口可替代内部分隔组合但不救非法分成。无照与违定价广告两档罚金额仅200重合 | 固定适用商号印刷广告，非商号用语全面合规结论，notice为符合独立性及位置披露的通知，罚金只比§72A和73A
theorem opticalIndependence (fine : Nat) :
    ¬tradeAdvertising true true false true ∧ opticalFixedPrice false true false false ∧
    ¬opticalFixedPrice false true true false ∧ ¬opticalFixedPrice true true true true ∧
    eyeSpacing true false false false false ∧ eyeSpacing false true true true false ∧
    ¬eyeSpacing true true true true true ∧
    ((opticalFine false fine ∧ opticalFine true fine) ↔ fine = 200) := by
  simp [tradeAdvertising,opticalFixedPrice,eyeSpacing,opticalFine] <;> omega

abbrev retailLens (duplicate rx verified : Bool) := duplicate ∨ (rx ∧ verified)
abbrev opticianGate (licensed physician optometrist : Bool) := licensed ∨ physician ∨ optometrist
abbrev duplicateOffense (licensed physician optometrist duplicate : Bool) :=
  duplicate ∧ ¬opticianGate licensed physician optometrist
abbrev readerNotice (display atTop saleArea : Bool) := if display then atTop else saleArea

--@ 32562 32563 32568 32569 32572 | 零售复制无需重新取得处方但仍是配镜执业，普通无照复制入罚，医师验光师排除。简单成品放大眼镜另有陈列顶部或销售区告示 | 只核复制或补换与新发两支，非定制放大镜须完整永久显著告示，未断其他商品规则
theorem duplicateStillLicensed (licensed : Bool) :
    retailLens true false false ∧ ¬retailLens false true false ∧
    (duplicateOffense licensed false false true ↔ licensed = false) ∧
    ¬duplicateOffense false true false true ∧ ¬duplicateOffense false false true true ∧
    readerNotice true false true = false ∧ readerNotice false false true = true := by
  simp [retailLens,duplicateOffense,opticianGate,readerNotice]

abbrev opticalTraining (night : Bool) (months hours : Nat) := (if night then 18 else 12) ≤ months ∧ 600 ≤ hours
abbrev apprentice (elapsed prior : Nat) (approved oldProven : Bool) :=
  approved ∧ 36 ≤ elapsed + (if oldProven then prior else 0)
abbrev issueOptician (exam : Bool) (age : Nat) := exam ∧ 18 ≤ age

--@ 32564 32570 | 日校与夜校都须六百小时，学制差正好十二至十七个月；现代学徒从认证起算满三年，考试通过仍等十八岁 | 本州普通受督学徒，未计外州，oldProven限1956年前法定可折抵先例，固定申请文件和其他要件
theorem trainingDuration (months hours : Nat) :
    ((opticalTraining false months hours ∧ ¬opticalTraining true months hours) ↔
      12 ≤ months ∧ months ≤ 17 ∧ 600 ≤ hours) ∧
    ¬apprentice 35 1 true false ∧ apprentice 35 1 true true ∧
    ¬issueOptician true 17 ∧ issueOptician true 18 := by
  simp [opticalTraining,apprentice,issueOptician] <;> omega

/- Nursing -/
abbrev nurseRenewYear (rn : Bool) (year : Nat) :=
  year % 2 = if rn then 0 else 1
abbrev earlyBirthday (months : Nat) := months ≤ 3
abbrev nurseBirthday (md : Nat) := if md = 229 then 228 else md
abbrev nurseHours (minimum : Nat) := 15 ≤ minimum
abbrev council (yearOne yearTwo yearThree : Nat) := yearOne = 6 ∧ yearTwo = 6 ∧ yearThree = 5

--@ 32573 32574 32576 | 注册护士偶年与实务护士奇年生日续期互斥，闰日作二十八，初证后三月内生日另延，继续教育最低标准不少于十五小时；咨询会首届六六五分期 | 默认续期年仅正常周期，初次以同月周年计算，学时是授权下限，咨询会后继任期另定
theorem nursingCycle (year : Nat) :
    (nurseRenewYear true year ↔ ¬nurseRenewYear false year) ∧
    earlyBirthday 3 ∧ ¬earlyBirthday 4 ∧ nurseBirthday 229 = 228 ∧
    ¬nurseHours 14 ∧ nurseHours 15 ∧ council 6 6 5 ∧ ¬council 6 5 6 := by
  simp [nurseRenewYear,earlyBirthday,nurseBirthday,nurseHours,council] <;> omega

abbrev ordinaryNurseExam (written english curriculum : Bool) := written ∧ english ∧ curriculum
abbrev otherStateRoute (licensed equivalent : Bool) := licensed ∧ equivalent
abbrev canadianComponent (after1970 : Bool) (minimumScore : Nat) := after1970 ∧ 400 < minimumScore
abbrev canadianComposite (ym score : Nat) := 198008 ≤ ym ∧ 400 < score
abbrev foreignSchool (domestic standards localApproval : Bool) :=
  standards ∧ (domestic → localApproval = true)
abbrev withdrawSchool (inspection : Bool) := inspection = true
abbrev schoolPetition (adverse petition : Bool) := adverse ∧ petition

--@ 32579 32580 32582 32600 32601 | 普通考试含英文笔试；外州同等免考属裁量。加拿大英语分项须每项严格超400，1980年8月起综合另比；他州学校须当地批准，撤批先查，异议申请获听证 | 固定1970年8月1日后相应考试且省登记、品德学业均满足，分数取最小值与综合分分属不同考试，国外学校裁量另计
theorem canadianCutoff (minimum score : Nat) :
    ¬ordinaryNurseExam false true true ∧ otherStateRoute true true ∧
    ((canadianComposite 198008 score ∧ ¬canadianComponent true minimum) ↔
      400 < score ∧ minimum ≤ 400) ∧ ¬canadianComposite 198007 401 ∧
    foreignSchool false true false ∧ ¬foreignSchool true true false ∧
    ¬withdrawSchool false ∧ schoolPetition true true := by
  simp [ordinaryNurseExam,otherStateRoute,canadianComponent,canadianComposite,foreignSchool,
    withdrawSchool,schoolPetition]

abbrev fingerprintSubmission (date : Nat) (seeks provides : Bool) := 20251125 ≤ date ∧ seeks ∧ provides
abbrev checkObtained (date : Nat) (discretion : Bool) := 20251125 ≤ date ∧ discretion
abbrev nursePublicCopy (names finances : Bool) := names ∧ finances
abbrev practicePenaltyLimit (count dollars : Nat) := dollars ≤ 2000 * count

--@ 32578 32584 32585 | 2025年11月25日起对明确在范围的申请人提交指纹与委员会裁量获取分开；公开副本登记款项不推指纹公开，持证违规单项上限两千 | 在州内提供服务且申领相应证书，责任条件均已核，指纹使用与保密另定，罚金只算多项独立违规理论总上界
theorem nursingAdministration (date count : Nat) :
    ((fingerprintSubmission date true true ∧ ¬checkObtained date false) ↔ 20251125 ≤ date) ∧
    nursePublicCopy true true ∧ ¬nursePublicCopy true false ∧
    practicePenaltyLimit count (2000*count) ∧ ¬practicePenaltyLimit count (2000*count+1) := by
  simp [fingerprintSubmission,checkObtained,nursePublicCopy,practicePenaltyLimit]

abbrev federalDuty (external federal : Bool) := external ∧ federal
abbrev visitingRN (nonresident temporaryPatient : Bool) := nonresident ∧ temporaryPatient
abbrev practicalVisit (nonresident : Bool) (months patientMonths : Nat) :=
  nonresident ∧ months - patientMonths ≤ 6
abbrev institutionalNurse (years : Nat) (supervised eligibleSetting : Bool) :=
  years ≤ 2 ∧ supervised ∧ eligibleSetting

--@ 32581 32587 32588 32599 | 合格外辖区非居民照顾暂居非居民时，实务护士累计六月扣除照顾时段；注册护士有针对该病人的例外，联邦履职另排，§76A机构监督证最多连续两年 | 均有相应外地照，按可比整月，机构证一次续发已获准；不把未达特定处罚门槛当全部执业权
theorem attendanceExclusion (months cared : Nat) (h : cared ≤ months) :
    ((practicalVisit true months cared ∧ ¬practicalVisit true months 0) ↔
      6 < months ∧ months ≤ cared+6) ∧ visitingRN true true ∧ ¬visitingRN true false ∧
    federalDuty true true ∧ ¬federalDuty true false ∧
    institutionalNurse 2 true true ∧ ¬institutionalNurse 3 true true ∧ ¬institutionalNurse 1 false true := by
  simp [practicalVisit,visitingRN,federalDuty,institutionalNurse] <;> omega

abbrev practiceAlternate (npOrPsych : Bool) (months : Nat) (demonstrated safe approved : Bool) :=
  demonstrated ∧ safe ∧ approved ∧ (npOrPsych → 24 ≤ months)
abbrev ordinaryAdvanced (postMonths : Nat) (qualifiedSupervision : Bool) :=
  24 ≤ postMonths ∧ qualifiedSupervision
abbrev signatureProxy (np psych related : Bool) := (np ∨ psych) ∧ related
abbrev comparableRule (np psych anesthetist commissioner : Bool) :=
  (np ∨ psych ∨ anesthetist) ∧ commissioner
abbrev psychiatricOrder (designated compliant : Bool) := designated ∧ compliant

--@ 32592 32595 32596 32597 32598 | 常规独立处方两年合格监督，替代经验在§80E有明文两年而§80H未写同数；麻醉护理纳入同等监管要求不自动取得§80I签章路径 | 仅逐字比较替代经验，已满足机关对经验、良好记录及行为的裁量，不推不足两年依法必可独立；遵守实施规章另核
theorem advancedRoles (months : Nat) :
    ((practiceAlternate false months true true true ∧ ¬practiceAlternate true months true true true) ↔
      months < 24) ∧ ¬ordinaryAdvanced 23 true ∧ ordinaryAdvanced 24 true ∧
    comparableRule false false true true ∧ ¬signatureProxy false false true ∧
    signatureProxy false true true ∧ psychiatricOrder true true ∧ ¬psychiatricOrder true false := by
  simp [practiceAlternate,ordinaryAdvanced,comparableRule,signatureProxy,psychiatricOrder]

abbrev midwifeCare (authorized system consultation management referralOption : Bool) :=
  authorized ∧ system ∧ (consultation ∨ management ∨ referralOption)
abbrev midwifeAdvisory (members term : Nat) (consulted reported : Bool) :=
  members = 5 ∧ term = 2 ∧ consulted ∧ reported
abbrev safeReturnSeal (finished : Bool) (months : Nat) := finished ∧ 60 ≤ months

--@ 32589 32590 32591 32594 | 高级角色中助产须委员会指定、系统内及妇产协作关系，依需要会诊、共管或转诊；五人顾问组两年任期并年报 | 固定各协作方式均适应个案，非任意替代临床判断，authorized含法定角色及指定
theorem maternityRole (c m r : Bool) :
    (midwifeCare true true c m r ↔ c ∨ m ∨ r) ∧ ¬midwifeCare false true true true true ∧
    ¬midwifeCare true false true true true ∧ midwifeAdvisory 5 2 true true ∧
    ¬midwifeAdvisory 5 2 false true ∧ ¬midwifeAdvisory 5 3 true true := by
  simp [midwifeCare,midwifeAdvisory]

--@ 32593 32356 32477 | 护理与药事均以入康复项目五年为封存最早界，牙科成功完成且无损害才封存，销毁从完成后三年算；两钟相等恰完成于第二年末 | 假定均已成功完成且适用，比较时间下限和销毁时间，不推销毁前允许公开
theorem differentOrigins (completion : Nat) :
    (safeReturnSeal true completion ↔ rehabSeal true completion) ∧
    ¬safeReturnSeal true 59 ∧ safeReturnSeal true 60 ∧
    (destroyDental completion = 60 ↔ completion = 24) ∧
    (destroyDental completion < 60 ↔ completion < 24) := by
  simp [safeReturnSeal,rehabSeal,destroyDental] <;> omega


/- Speech and hearing: representations, credential paths and authorized exceptions. -/
abbrev fittingOutsideExemption (feeTest feeReading represented : Bool) :=
  feeTest ∨ feeReading ∨ represented
abbrev fittingViolation (publicService licensed elsewhereExempt test reading title : Bool) :=
  (publicService ∨ title) ∧ licensed = false ∧ elsewhereExempt = false ∧
    fittingOutsideExemption test reading title
abbrev speechFine (usd : Nat) := 500 ≤ usd ∧ usd ≤ 1000

--@ 32176 32186 32187 32188 | 仅做助听器验配销售的无证者公开说明听力评估服务，额外收取测试费或解读费或自称听力师任一项使特定豁免失效 | 无其他许可或豁免，固定公开描述属听力业务，非单纯附随维护报酬；只核§147罚金范围，不认定刑责
theorem fittingFees (test reading title : Bool) :
    (¬fittingViolation true false false test reading title ↔
      test = false ∧ reading = false ∧ title = false) ∧
    speechFine 500 ∧ speechFine 1000 ∧ ¬speechFine 499 ∧ ¬speechFine 1001 := by
  cases test <;> cases reading <;> cases title <;> decide

abbrev speechFiled (form paid : Bool) := form ∧ paid
abbrev assistantEligible (associatePath degreePath equivalent criteria : Bool) :=
  (associatePath ∨ degreePath ∨ equivalent) ∧ criteria
abbrev issueAssistant (form paid assoc degree equiv criteria : Bool) :=
  speechFiled form paid ∧ assistantEligible assoc degree equiv criteria
abbrev interstateAssistant (foreignRegistration meets paid : Bool) :=
  foreignRegistration ∧ meets ∧ paid

--@ 32179 32180 32181 32184 | 州外注册不替代本州助理资质；等同课程可独立满足学历项，但国家标准或缴费缺一仍不能走本案路径 | 假定品德良好、表格合格且州外登记有效；§141免试为裁量，§142适格发证为义务，不推助理本有考试
theorem assistantRoutes (criteria paid : Bool) :
    (issueAssistant true paid false false true criteria ↔
       interstateAssistant true (assistantEligible false false true criteria) paid) ∧
    (¬issueAssistant true paid false false true criteria ↔
       paid = false ∨ criteria = false) := by
  cases criteria <;> cases paid <;> decide

abbrev fullSpeech (practice passed clinical waived : Bool) :=
  practice ∧ (passed ∨ (clinical ∧ waived))
abbrev speechProvisional (field : Bool) (months required : Nat) := field ∧ months ≤ required
abbrev speechBiennial (cycleYears : Nat) (fee : Bool) := cycleYears = 2 ∧ fee

--@ 32183 32185 32181 | 临时证可覆盖同领域规定督导期，未完成实习仍不应发正式证；已具临床合格证仍须通过考试或获准豁免 | 固定言语病理方向、品德学历和两项申请缴费已满足；临时证为可发且查最长期限，非自动领证；不扩至听力学
theorem provisionalLimit (months : Nat) (waive : Bool) :
    speechProvisional true months months ∧ ¬speechProvisional true (months+1) months ∧
    ¬fullSpeech false true true true ∧ (fullSpeech true false true waive ↔ waive = true) := by
  simp [speechProvisional,fullSpeech]

abbrev speechRetakeRight (failed : Nat) := 1 ≤ failed ∧ failed ≤ 2
abbrev speechRetakeMay (failed : Nat) := 3 ≤ failed
abbrev annualExaminations (speech hearing : Nat) := 2 ≤ speech ∧ 2 ≤ hearing

--@ 32177 | 每学科每年不少于两场，失败两次后第三次仍属权利，第四次起为裁量；两学科场次之和够四不能替代逐科核查 | 只比较考试场次及复试权限，非安排在指定年度的请求权
theorem trials (failed : Nat) (h : 0 < failed) :
    (speechRetakeRight failed ↔ ¬speechRetakeMay failed) ∧
    speechRetakeRight 2 ∧ speechRetakeMay 3 ∧
    annualExaminations 2 2 ∧ ¬annualExaminations 3 1 := by
  unfold speechRetakeRight speechRetakeMay annualExaminations
  omega

abbrev acupunctureCycle (years day : Nat) (filed fee : Bool) :=
  years = 2 ∧ day ≤ 28 ∧ filed ∧ fee

--@ 32182 32198 | 两职业同为双年续证且需缴费；针灸师生于二月二十九日者即使闰年也按二十八日，二十九日交已不在期限内 | 固定续期年份、二月有效日，两项表格完备；言语听力证仅比较周期和费用，具体日期机关另定
theorem leapRenewal (day : Nat) (fee : Bool) :
    (speechBiennial 2 fee ∧ ¬acupunctureCycle 2 day true fee ↔ fee ∧ 28 < day) ∧
    ¬acupunctureCycle 2 29 true true ∧ acupunctureCycle 2 28 true true ∧
    ¬acupunctureCycle 2 28 false true := by
  cases fee <;> simp [speechBiennial,acupunctureCycle]

abbrev electricNeedles (surface inserted : Bool) := surface ∨ inserted
abbrev federalAcupuncture (hired duty : Bool) := hired ∧ duty
abbrev electricUnlicensed (surface inserted hired duty md : Bool) :=
  electricNeedles surface inserted ∧ ¬federalAcupuncture hired duty ∧ md = false
abbrev prison159 (months : Nat) := 1 ≤ months ∧ months ≤ 3
abbrev prison160 (months : Nat) := 1 ≤ months ∧ months ≤ 12

--@ 32189 32205 32201 32203 | 体表电针也属针灸；联邦所雇针灸师脱离公务且无医师资格、无本州登记时仍落入无照门槛；§159与§160单看监禁跨度在四至十二个月分离 | 同一无证实际提供服务，非物理治疗师常规项目或实习；限整月正刑期；未合并罚则或判优先，§160服务禁酬另核
theorem surfaceAndSentence (onDuty physician : Bool) (months : Nat) :
    (electricUnlicensed true false true onDuty physician ↔
      onDuty = false ∧ physician = false) ∧
    (prison160 months ∧ ¬prison159 months ↔ 4 ≤ months ∧ months ≤ 12) := by
  cases onDuty <;> cases physician <;>
    simp [electricUnlicensed,electricNeedles,federalAcupuncture,prison159,prison160] <;> omega

abbrev committeePractitioner (initial licensed : Bool) := initial ∨ licensed
abbrev committeeValid (practitionerYears practitioners meetings : Nat) :=
  2 ≤ practitionerYears ∧ practitioners = 4 ∧ 4 ≤ meetings

--@ 32190 32192 | 医师具两年针灸实践、四名从业席和至少四次年会分别核；仅首届从业席可免针灸执照 | 从业席与年会不可互抵，固定另两席及名单、任命机关满足；首届考察执照条件
theorem initialList (meetings : Nat) (licensed : Bool) :
    (committeeValid 2 4 meetings ↔ 4 ≤ meetings) ∧
    ¬committeeValid 1 4 5 ∧ ¬committeeValid 2 3 5 ∧
    (committeePractitioner true licensed ∧ ¬committeePractitioner false licensed ↔
      licensed = false) := by
  simp [committeeValid,committeePractitioner]

abbrev acupunctureFiling (oath paid : Bool) := oath ∧ paid
abbrev acupunctureEligible (age : Nat) (english interpreter : Bool) (course intern : Nat) :=
  18 ≤ age ∧ (english ∨ interpreter) ∧ 2 ≤ course ∧ 1 ≤ intern
abbrev reciprocalAcupuncture (domestic standards validWritten oath fee : Bool) :=
  domestic ∧ standards ∧ validWritten ∧ acupunctureFiling oath fee

--@ 32193 32194 32195 | 英语不足可由翻译补足，针灸两年训练可含一年实习；外国证件不进§153互认，列明美国辖区笔试证仍需申请宣誓及缴费 | §152(d)(1)固定品行、预修课、课程认可及通过考试；排除历史过渡，外国证按(d)(2)另查，互认固定协议及同等以上标准
theorem acupunctureEntry (age : Nat) (translator fee : Bool) :
    (acupunctureEligible age false translator 2 1 ↔ 18 ≤ age ∧ translator) ∧
    ¬acupunctureEligible 18 true true 1 2 ∧
    ¬reciprocalAcupuncture false true true true true ∧
    (reciprocalAcupuncture true true true true fee ↔ fee = true) ∧
    ¬reciprocalAcupuncture true true true false true := by
  simp [acupunctureEligible,reciprocalAcupuncture,acupunctureFiling]

abbrev secondTry (fee next : Bool) := fee ∧ next
abbrev afterTwo (coursesOrdered proved : Bool) := coursesOrdered → proved
abbrev entitledAcupuncture (fitnessShown : Bool) := fitnessShown = true

--@ 32196 32197 | 首次失败重考须另缴费并在下一场；两败后若指定补课，须先举证；重考合格门槛未替代最终适格证明 | 未采用1980年代过渡；后次只查补课门槛，费用另缴，最终适格获认才应发证
theorem newCourse (ordered proof : Bool) :
    secondTry true true ∧ ¬secondTry true false ∧ ¬secondTry false true ∧
    (¬afterTwo ordered proof ↔ ordered ∧ proof = false) ∧
    afterTwo false false ∧ ¬entitledAcupuncture false ∧ entitledAcupuncture true := by
  cases ordered <;> cases proof <;> decide

abbrev clinicalIntern (years : Nat) (program licensed faculty identified : Bool) :=
  1 ≤ years ∧ program ∧ licensed ∧ faculty ∧ identified
abbrev acupunctureDiscipline (hearing gross : Bool) (ordinary : Nat) :=
  hearing ∧ (gross ∨ 2 ≤ ordinary)

--@ 32199 32189 | 针灸学生至少读满一年，获准实习的临床带教须有照且是指定实习教员，学生还须表明身份 | 固定学校合格且学生通过，在人体进针训练，不涉及独立执业
theorem clinicalTraining (years : Nat) (faculty : Bool) :
    (clinicalIntern years true true faculty true ↔ 1 ≤ years ∧ faculty) ∧
    ¬clinicalIntern 1 true true true false ∧ ¬clinicalIntern 2 true false true true := by
  simp [clinicalIntern]

--@ 32200 | 针灸执业单次普通过失与重大过失的处分门槛不同，若普通过失已重复，两者在本项权限上收敛 | 只取§158(c)过失支，事实证明满意且完成听证，重复按至少两次输入，非强制处分
theorem negligenceDelta (times : Nat) :
    (acupunctureDiscipline true true times ∧ ¬acupunctureDiscipline true false times ↔
      times < 2) ∧ ¬acupunctureDiscipline false true times := by
  simp [acupunctureDiscipline]


/- Midwifery. Compare the educational screens on either side of the transition,
   never two simultaneously open routes. -/
abbrev standardStudy (meac bridge recent otherState : Bool) :=
  meac ∨ (bridge ∧ (recent ∨ otherState))
abbrev temporaryStudy (meac bridge recent : Bool) := meac ∨ (bridge ∧ recent)
abbrev temporaryOpen (ready renew : Bool) := ready = false ∧ renew = false

--@ 32406 10663 | 正式初证教育项比临时证多出的情形恰为无认可学历、持桥接证、不符日期加非认可课程组合而有合格外州执照；临时证不得续 | 分别在两时段比较，仅限教育证明；recent为2019年9月1日起取得桥接证且完成非MEAC课程，otherState为不要求该认可教育的州所发执照；非互认路径
theorem bridgeDifference (meac bridge recent otherState : Bool) :
    (standardStudy meac bridge recent otherState ∧ ¬temporaryStudy meac bridge recent ↔
      meac = false ∧ bridge ∧ recent = false ∧ otherState) ∧
    temporaryOpen false false ∧ ¬temporaryOpen false true ∧ ¬temporaryOpen true false := by
  cases meac <;> cases bridge <;> cases recent <;> cases otherState <;> decide

abbrev traditionalBirth (groupOnly expected charged received : Bool) :=
  groupOnly ∧ expected = false ∧ charged = false ∧ received = false
abbrev practiceException (licensed : Bool) (exempt : Prop) := licensed ∨ exempt
abbrev regulatedTitle (licensed claims : Bool) := claims → licensed

--@ 32404 10662 | 本群体传统接生无证者即使未收款，预期收费也足以失去特定豁免；豁免服务不准冒称持照 | 固定顾客传统习俗及群体限定，排除原住民社区、紧急救助和其他独立豁免
theorem anticipatedFee (expected : Bool) :
    (practiceException false (traditionalBirth true expected false false) ↔ expected = false) ∧
    ¬regulatedTitle false true ∧ regulatedTitle false false := by
  simp [practiceException,traditionalBirth,regulatedTitle]

abbrev lowRiskCare (maternal fetal : Bool) := maternal = false ∧ fetal = false
abbrev writtenBirth (client practitioner filed disclosure : Bool) :=
  client ∧ practitioner ∧ filed ∧ disclosure
abbrev resumeBirth (maternal fetal doctorCleared : Bool) :=
  lowRiskCare maternal fetal ∧ doctorCleared
abbrev supportiveOnly (wish : Bool) (ordinaryCare : Prop) := wish ∧ ¬ordinaryCare

--@ 32403 32404 32409 32410 | 双方签字且同意书归档并披露转诊也不能替代低危条件；偏离正常后已即时转诊者，恢复需风险解除及医生认定，仍有显著风险可按意愿仅陪伴 | 仅母体在孕期异常，风险按机关标准输入，其他知情同意事项齐备；不推新生儿异常段转诊对象
theorem consentAndRisk (maternal fetal cleared : Bool) :
    (writtenBirth true true true true ∧ ¬resumeBirth maternal fetal cleared ↔
      maternal ∨ fetal ∨ cleared = false) ∧ ¬writtenBirth true false true true ∧
    supportiveOnly true (lowRiskCare true false) ∧ ¬supportiveOnly false (lowRiskCare true false) := by
  cases maternal <;> cases fetal <;> cases cleared <;> decide

abbrev boardStandards (consent transport : Bool) := consent ∧ transport
abbrev emergencyPlan (consult transfer intensive obstetricOrOther : Bool) :=
  consult ∧ transfer ∧ intensive ∧ obstetricOrOther

--@ 32405 32410 | 机关制订标准须含同意书和转运计划表；个人应急计划即使备妥转院仍须含会诊等内容，不能据此推全程强制协作 | 固定主管机关制规其他事项齐备，仅比较所列内容；§292(b)不授权据该条增设全程监督
theorem emergencyStandards (consult nicu : Bool) :
    boardStandards true true ∧ ¬boardStandards true false ∧
    (¬emergencyPlan consult true nicu true ↔ consult = false ∨ nicu = false) := by
  cases consult <;> cases nicu <;> decide

abbrev agentInScope (registered designated controlled six : Bool) :=
  registered ∧ designated ∧ (controlled → six)

--@ 32408 10667 | 助产授权用药须取得麻州管制物登记、药物符合委员会范围；管制物中第六表仅解除表别限制 | 固定助产证有效、行为在执业范围内，依§295和3.07作必要项测试，其他处方限制另核
theorem scheduleException (registered designated six : Bool) :
    (agentInScope registered designated false false ∧
      ¬agentInScope registered designated true six ↔ registered ∧ designated ∧ six = false) ∧
    ¬agentInScope false true true true ∧ ¬agentInScope true false true true := by
  cases registered <;> cases designated <;> cases six <;> decide

abbrev licenseEvent (discipline charged : Bool) := discipline ∨ charged
abbrev reportInTime (written : Bool) (days : Nat) := written ∧ days ≤ 20

--@ 10666 10668 | 外州执照处分即使源于受保护照护，仍须自发生二十日内书面通知，不能仅据该处分拒绝初证或续证 | 处分或刑事被诉均适用告知；保护以因果、州内合法及专业合规为前提，不推出其他拒绝事由或处分权限
theorem notifyDespiteProtection (lawful standard : Bool) (days : Nat) :
    (licenseEvent true false ∧ protectedService false true lawful standard ∧
       ¬reportInTime true days ↔ lawful ∧ standard ∧ days > 20) ∧
    licenseEvent false true ∧ ¬reportInTime false 1 ∧ reportInTime true 20 := by
  simp [licenseEvent,protectedService,reportInTime,and_assoc]

abbrev retirementPetition (good permanent : Bool) := good ∧ permanent
abbrev retirementCase (interest hearing ground : Bool) := interest ∧ hearing ∧ ground

--@ 10665 32407 | 无处分限制而获退休后仍可因公共利益追究，§294(a)处分须另有事由和听证 | 给定3.03资格和永久退休，复职非权利；仅核退休状态不阻却的事由，§61已认定
theorem retiredProceedings (interest hearing : Bool) :
    retirementPetition true true ∧ ¬retirementPetition false true ∧
    (retirementCase interest hearing true ↔ interest ∧ hearing) ∧
    ¬retirementCase true true false := by
  simp [retirementPetition,retirementCase]


/- Genetic counseling and community health. -/
abbrev geneticTraining (masters doctorate experience : Bool) := (masters ∨ doctorate) ∧ experience
abbrev geneticOriginal (age : Nat) (sworn fee : Bool) := 18 ≤ age ∧ sworn ∧ fee
abbrev geneticExam (doctoralTrack abgc abmg : Bool) :=
  if doctoralTrack then abmg else abgc

--@ 32360 32361 32362 32364 | 合格医学遗传博士可满足学位支，仍需十八岁、宣誓及缴费；博士遗传学家与遗传咨询师的考试标准分属ABMG与ABGC | 假定课程另获批、品行及表格满足，按考试类别而非按学位径行分流；非证明通过考试
theorem geneticGate (age : Nat) (experience fee : Bool) :
    (geneticTraining false true experience ∧ geneticOriginal age true fee ↔
       experience ∧ 18 ≤ age ∧ fee) ∧ ¬geneticOriginal 18 false true ∧
    geneticExam true false true ∧ ¬geneticExam false false true := by
  simp [geneticTraining,geneticOriginal,geneticExam]

abbrev geneticOversight (meetings charts contract : Bool) := meetings ∧ charts ∧ contract
abbrev traineeOversight (direct onDuty available : Bool) := direct ∧ onDuty ∧ available
abbrev provisionalEnd (full failed printed : Nat) := min full (min (failed+30) printed)

--@ 32360 32363 32365 | 临时遗传咨询师的一般监督要求定期会面、查阅病历及年度双签存档，不能强制即时在场；学生路径另须指定监督者当班、在指定区域可用 | 固定临时证在有效期、具照咨询师监督；学生课程、项目及身份标示已核，比较两类监督要求
theorem supervisionModes (available contract : Bool) :
    (geneticOversight true true contract ∧ ¬traineeOversight true true available ↔
      contract ∧ available = false) ∧ ¬geneticOversight true false true := by
  simp [geneticOversight,traineeOversight]

--@ 32363 | 未过完整考试后三十日恰在另两项均未提前时成为临时证终止日，包括同日并列 | 以同一起算日输入全部三日期，原证未另续或变更，排除考试范围争议，不判后续换发
theorem earliestGenetic (full failed printed : Nat) :
    (provisionalEnd full failed printed = failed + 30 ↔
      failed+30 ≤ full ∧ failed+30 ≤ printed) := by
  unfold provisionalEnd
  omega

abbrev geneticRevocation (yes total : Nat) (hearing refused disciplined : Bool) :=
  total < 2 * yes ∧ hearing ∧ (refused ∨ disciplined)

--@ 32366 | 外州曾拒发照本身也是事由，撤证仍须听证及多数认可，偶数全体恰半不够 | 固定全员参与，核§258(g)裁量权限，不涵法律另保护的处分或其他事由
theorem geneticMajority (half : Nat) :
    ¬geneticRevocation half (2*half) true true false ∧
    geneticRevocation (half+1) (2*half+2) true false true = False ∧
    geneticRevocation (half+1) (2*half+1) true true false ∧
    ¬geneticRevocation (half+1) (2*half+1) false true false := by
  simp [geneticRevocation] <;> omega

abbrev workerTitle (issued : Bool) (years : Nat) (renewed : Bool) :=
  issued ∧ (years < 2 ∨ renewed)
abbrev impliedCredential (current : Prop) (claims : Bool) := claims ∧ ¬current

--@ 32367 32370 32371 | 社区卫生员认证自愿；满两年未续而仍暗示持证可被制止，不暗示则不触发这一称谓条 | 假定已获颁证书，整年按周年，renewed表依法续至当日；不判其他受许可专业服务和报销
theorem voluntaryCredential (years : Nat) (renewed claims : Bool) :
    (impliedCredential (workerTitle true years renewed) claims ↔
      claims ∧ 2 ≤ years ∧ renewed = false) ∧
    ¬impliedCredential (workerTitle false years renewed) false := by
  simp [workerTitle,impliedCredential]

abbrev workerShield (requested good malice : Bool) := requested ∧ good ∧ malice = false
abbrev birthReporting (requested good : Bool) := requested ∧ good

--@ 32372 32407 | 依请求协助调查时社区卫生员条另明列无恶意；在善意蕴含无恶意的事实假设下，两套文字给出同一保护判断 | 仅比较协助支，固定两类因果均满足，不宣称善意和恶意实际可并存，其他保护另核
theorem commonShield (requested good malice : Bool) (h : good → malice = false) :
    (workerShield requested good malice ↔ birthReporting requested good) := by
  unfold workerShield birthReporting
  grind


end MA.HealthTrade56.HealthTrade
#print axioms MA.HealthTrade56.HealthTrade.priorityLoss
#print axioms MA.HealthTrade56.HealthTrade.bypassBranches
#print axioms MA.HealthTrade56.HealthTrade.separateDuties
#print axioms MA.HealthTrade56.HealthTrade.dischargeOverlap
#print axioms MA.HealthTrade56.HealthTrade.paidRescue
#print axioms MA.HealthTrade56.HealthTrade.clinicalBoundary
#print axioms MA.HealthTrade56.HealthTrade.facilityAfterEmergency
#print axioms MA.HealthTrade56.HealthTrade.shieldAmendment
#print axioms MA.HealthTrade56.HealthTrade.contractSeparation
#print axioms MA.HealthTrade56.HealthTrade.roleSpecific
#print axioms MA.HealthTrade56.HealthTrade.ultrasoundCondition
#print axioms MA.HealthTrade56.HealthTrade.disclosurePaths
#print axioms MA.HealthTrade56.HealthTrade.practiceNotices
#print axioms MA.HealthTrade56.HealthTrade.separateAssignment
#print axioms MA.HealthTrade56.HealthTrade.facilityCutoff
#print axioms MA.HealthTrade56.HealthTrade.renewedObligation
#print axioms MA.HealthTrade56.HealthTrade.printedNames
#print axioms MA.HealthTrade56.HealthTrade.vaccineExpansion
#print axioms MA.HealthTrade56.HealthTrade.expenseTrigger
#print axioms MA.HealthTrade56.HealthTrade.examReplacement
#print axioms MA.HealthTrade56.HealthTrade.schoolDistinction
#print axioms MA.HealthTrade56.HealthTrade.studentAssignment
#print axioms MA.HealthTrade56.HealthTrade.appointmentClock
#print axioms MA.HealthTrade56.HealthTrade.historicLimit
#print axioms MA.HealthTrade56.HealthTrade.reportIsNotPublication
#print axioms MA.HealthTrade56.HealthTrade.invisibleShield
#print axioms MA.HealthTrade56.HealthTrade.professionStandards
#print axioms MA.HealthTrade56.HealthTrade.complianceClock
#print axioms MA.HealthTrade56.HealthTrade.cooperation
#print axioms MA.HealthTrade56.HealthTrade.reportingParties
#print axioms MA.HealthTrade56.HealthTrade.compelledExam
#print axioms MA.HealthTrade56.HealthTrade.procedureRecords
#print axioms MA.HealthTrade56.HealthTrade.annualReferral
#print axioms MA.HealthTrade56.HealthTrade.priorityBalance
#print axioms MA.HealthTrade56.HealthTrade.risingBenchmark
#print axioms MA.HealthTrade56.HealthTrade.regulatoryFloors
#print axioms MA.HealthTrade56.HealthTrade.licensureOptions
#print axioms MA.HealthTrade56.HealthTrade.proxyCredential
#print axioms MA.HealthTrade56.HealthTrade.boardDifferences
#print axioms MA.HealthTrade56.HealthTrade.operatorBudget
#print axioms MA.HealthTrade56.HealthTrade.distanceSchool
#print axioms MA.HealthTrade56.HealthTrade.footScope
#print axioms MA.HealthTrade56.HealthTrade.footTrainingClock
#print axioms MA.HealthTrade56.HealthTrade.specialtyVisiting
#print axioms MA.HealthTrade56.HealthTrade.complaintOutcomes
#print axioms MA.HealthTrade56.HealthTrade.assistantProgram
#print axioms MA.HealthTrade56.HealthTrade.assistantEntry
#print axioms MA.HealthTrade56.HealthTrade.militaryFloor
#print axioms MA.HealthTrade56.HealthTrade.proofAfterLapse
#print axioms MA.HealthTrade56.HealthTrade.supervisionAndBilling
#print axioms MA.HealthTrade56.HealthTrade.assistantStatus
#print axioms MA.HealthTrade56.HealthTrade.ownershipBoundary
#print axioms MA.HealthTrade56.HealthTrade.practiceLocation
#print axioms MA.HealthTrade56.HealthTrade.anniversaryDifference
#print axioms MA.HealthTrade56.HealthTrade.ownershipAndClaims
#print axioms MA.HealthTrade56.HealthTrade.examWindows
#print axioms MA.HealthTrade56.HealthTrade.visitingServices
#print axioms MA.HealthTrade56.HealthTrade.additionalRoute
#print axioms MA.HealthTrade56.HealthTrade.respiratoryScope
#print axioms MA.HealthTrade56.HealthTrade.alliedVotes
#print axioms MA.HealthTrade56.HealthTrade.mailTransit
#print axioms MA.HealthTrade56.HealthTrade.trainerQualifications
#print axioms MA.HealthTrade56.HealthTrade.titleMarkers
#print axioms MA.HealthTrade56.HealthTrade.fieldTraining
#print axioms MA.HealthTrade56.HealthTrade.assistantDocumentation
#print axioms MA.HealthTrade56.HealthTrade.lactationEducation
#print axioms MA.HealthTrade56.HealthTrade.competenceReview
#print axioms MA.HealthTrade56.HealthTrade.healthServiceTrack
#print axioms MA.HealthTrade56.HealthTrade.boardThresholds
#print axioms MA.HealthTrade56.HealthTrade.monthlyConsult
#print axioms MA.HealthTrade56.HealthTrade.renewalDates
#print axioms MA.HealthTrade56.HealthTrade.restorePsychology
#print axioms MA.HealthTrade56.HealthTrade.textualRefusal
#print axioms MA.HealthTrade56.HealthTrade.confessionLimit
#print axioms MA.HealthTrade56.HealthTrade.socialExperience
#print axioms MA.HealthTrade56.HealthTrade.dateWords
#print axioms MA.HealthTrade56.HealthTrade.clinicalHours
#print axioms MA.HealthTrade56.HealthTrade.pharmacistCoverage
#print axioms MA.HealthTrade56.HealthTrade.annualEducation
#print axioms MA.HealthTrade56.HealthTrade.approvalWindows
#print axioms MA.HealthTrade56.HealthTrade.yearParity
#print axioms MA.HealthTrade56.HealthTrade.technicianOffense
#print axioms MA.HealthTrade56.HealthTrade.internConstraints
#print axioms MA.HealthTrade56.HealthTrade.hearingPaths
#print axioms MA.HealthTrade56.HealthTrade.pharmacyAccountability
#print axioms MA.HealthTrade56.HealthTrade.pharmacySource
#print axioms MA.HealthTrade56.HealthTrade.advisoryTerms
#print axioms MA.HealthTrade56.HealthTrade.wholesaleSites
#print axioms MA.HealthTrade56.HealthTrade.wholesaleCalendar
#print axioms MA.HealthTrade56.HealthTrade.registrationStages
#print axioms MA.HealthTrade56.HealthTrade.permitNotWording
#print axioms MA.HealthTrade56.HealthTrade.noImportedApproval
#print axioms MA.HealthTrade56.HealthTrade.nuclearTrainingRoutes
#print axioms MA.HealthTrade56.HealthTrade.measuresDiffer
#print axioms MA.HealthTrade56.HealthTrade.compoundingTracks
#print axioms MA.HealthTrade56.HealthTrade.outsourcing
#print axioms MA.HealthTrade56.HealthTrade.penaltyClocks
#print axioms MA.HealthTrade56.HealthTrade.presenceOverlay
#print axioms MA.HealthTrade56.HealthTrade.noGeneralMedicine
#print axioms MA.HealthTrade56.HealthTrade.dentistryCalendar
#print axioms MA.HealthTrade56.HealthTrade.dentalRoutes
#print axioms MA.HealthTrade56.HealthTrade.laterReview
#print axioms MA.HealthTrade56.HealthTrade.assistantExtension
#print axioms MA.HealthTrade56.HealthTrade.dentalOffice
#print axioms MA.HealthTrade56.HealthTrade.deceptionProcess
#print axioms MA.HealthTrade56.HealthTrade.dentalMeasures
#print axioms MA.HealthTrade56.HealthTrade.defensiveCosts
#print axioms MA.HealthTrade56.HealthTrade.dentalDisposal
#print axioms MA.HealthTrade56.HealthTrade.veterinaryGraduate
#print axioms MA.HealthTrade56.HealthTrade.clinicalPlacement
#print axioms MA.HealthTrade56.HealthTrade.veterinaryPenalty
#print axioms MA.HealthTrade56.HealthTrade.veterinaryDuties
#print axioms MA.HealthTrade56.HealthTrade.opticalMerchandise
#print axioms MA.HealthTrade56.HealthTrade.referralException
#print axioms MA.HealthTrade56.HealthTrade.opticalTracks
#print axioms MA.HealthTrade56.HealthTrade.februaryBoundary
#print axioms MA.HealthTrade56.HealthTrade.differentEyeBoards
#print axioms MA.HealthTrade56.HealthTrade.opticalIndependence
#print axioms MA.HealthTrade56.HealthTrade.duplicateStillLicensed
#print axioms MA.HealthTrade56.HealthTrade.trainingDuration
#print axioms MA.HealthTrade56.HealthTrade.nursingCycle
#print axioms MA.HealthTrade56.HealthTrade.canadianCutoff
#print axioms MA.HealthTrade56.HealthTrade.nursingAdministration
#print axioms MA.HealthTrade56.HealthTrade.attendanceExclusion
#print axioms MA.HealthTrade56.HealthTrade.advancedRoles
#print axioms MA.HealthTrade56.HealthTrade.maternityRole
#print axioms MA.HealthTrade56.HealthTrade.differentOrigins
#print axioms MA.HealthTrade56.HealthTrade.fittingFees
#print axioms MA.HealthTrade56.HealthTrade.assistantRoutes
#print axioms MA.HealthTrade56.HealthTrade.provisionalLimit
#print axioms MA.HealthTrade56.HealthTrade.trials
#print axioms MA.HealthTrade56.HealthTrade.leapRenewal
#print axioms MA.HealthTrade56.HealthTrade.surfaceAndSentence
#print axioms MA.HealthTrade56.HealthTrade.initialList
#print axioms MA.HealthTrade56.HealthTrade.acupunctureEntry
#print axioms MA.HealthTrade56.HealthTrade.newCourse
#print axioms MA.HealthTrade56.HealthTrade.clinicalTraining
#print axioms MA.HealthTrade56.HealthTrade.negligenceDelta
#print axioms MA.HealthTrade56.HealthTrade.bridgeDifference
#print axioms MA.HealthTrade56.HealthTrade.anticipatedFee
#print axioms MA.HealthTrade56.HealthTrade.consentAndRisk
#print axioms MA.HealthTrade56.HealthTrade.emergencyStandards
#print axioms MA.HealthTrade56.HealthTrade.scheduleException
#print axioms MA.HealthTrade56.HealthTrade.notifyDespiteProtection
#print axioms MA.HealthTrade56.HealthTrade.retiredProceedings
#print axioms MA.HealthTrade56.HealthTrade.geneticGate
#print axioms MA.HealthTrade56.HealthTrade.supervisionModes
#print axioms MA.HealthTrade56.HealthTrade.earliestGenetic
#print axioms MA.HealthTrade56.HealthTrade.geneticMajority
#print axioms MA.HealthTrade56.HealthTrade.voluntaryCredential
#print axioms MA.HealthTrade56.HealthTrade.commonShield

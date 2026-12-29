import Std
namespace MA.Foods58.Foods
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section10K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section117L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section139G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section13E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section143A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section147A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section150A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section151A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section152A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section152B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section152C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section153A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section161
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section162
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section163
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section164
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section165
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section166
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section167
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section168
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section169
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section16L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section170
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section171
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section172
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section174
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section174A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section176
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section177
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section178
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section180
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section183
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section184E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section186
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section187
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section187D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section188
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section189A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section190
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section192A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section194A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section194B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section219
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section221
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section222
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section224
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section236
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section237
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section238
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section239A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section240
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section241
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section242
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section243
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section244
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section245
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section246
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section247
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section248
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section262
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section263
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section264
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section265
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section266
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section267
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section268
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section278
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section279
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section280
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section281
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section282
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section283
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section284
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section285
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section286
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section287
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section288
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section296
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section297
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section298
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section299
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section300
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section301
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section302
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section303
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section304
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section305E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section306
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section307
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section307A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section307B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section307C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section308
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section309
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section310
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section311
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section312
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section313
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section314
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section315
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section316
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section317
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section318
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section319
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section320
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section321
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section322
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section323E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section324
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section325
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section326
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section327
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section328
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section328A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section329
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section42J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section48A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section48B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section48D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section61A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section65U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section73A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section77I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section88B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section88C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section88D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section90E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section92A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section92B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section99A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section99B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section9M
-- https://www.mass.gov/regulations/105-CMR-50000-good-manufacturing-practices-for-food
-- https://www.mass.gov/regulations/105-CMR-59000-state-sanitary-code-chapter-x-minimum-sanitation-standards-for-food-establishments
-- https://www.mass.gov/regulations/105-CMR-60500-approved-manual-choke-saving-procedures
-- https://www.mass.gov/regulations/202-CMR-500-unit-pricing-and-automated-retail-checkout-systems
-- https://www.mass.gov/regulations/202-CMR-700-price-disclosure

/- G.L. c.94. Grade proceedings, sales and evidence. -/
def applesRequest (growers bushels : Nat) (written : Bool) :=
  written && decide (25 ≤ growers ∧ 100000 ≤ bushels)
def potatoesRequest (growers : Nat) (written : Bool) :=
  written && decide (50 ≤ growers)
--@ 30558 30593 | 苹果书请须至少25种植者年合十万蒲式耳，马铃薯须50商业种植者；同人数对照两种单边触发都可能 | 两个独立州内包装定级程序，对照书面请求强制听证条件，不将否定当禁止自愿听证，两类人数均已核合格
theorem gradePetitions (n volume : Nat) :
    (applesRequest n volume true = true ∧ potatoesRequest n true = false ↔
       25 ≤ n ∧ n < 50 ∧ 100000 ≤ volume) ∧
    (potatoesRequest n true = true ∧ applesRequest n volume true = false ↔
       50 ≤ n ∧ volume < 100000) ∧
    applesRequest 25 100000 false = false ∧ potatoesRequest 50 false = false := by
  simp [applesRequest,potatoesRequest]
  omega
--@ 30558 | 两组书请者合并前各自不足而联署成功，充要条件包含人数和年量两个独立缺口，可互补 | 两组不交叠，年度产量可相加，共同重新签署同一书面申请，不自动合并独立案件
theorem jointPetition (a av b bv : Nat) :
    (applesRequest a av true = false ∧ applesRequest b bv true = false ∧
      applesRequest (a+b) (av+bv) true = true ↔
      (a < 25 ∨ av < 100000) ∧ (b < 25 ∨ bv < 100000) ∧ 25 ≤ a+b ∧ 100000 ≤ av+bv) ∧
    applesRequest 24 99999 true = false ∧ applesRequest 1 1 true = false ∧
    applesRequest (24+1) (99999+1) true = true := by
  simp [applesRequest]
  omega

def applePackage (transit destination quantity ownership address variety grade size count : Bool) :=
  (transit && destination && quantity && ownership) || (address && variety && grade && (size || count))
def appleRetail (variety grade size : Bool) := variety && grade && size
def appleAd (price variety grade size : Bool) := !price || appleRetail variety grade size
def falseBrand (required misleading gradeMismatch unofficial : Bool) :=
  !required || misleading || gradeMismatch || unofficial
--@ 30559 30560 30562 | 州内商品包装可数量代最小尺寸，零售标识仍须尺寸，标价广告亦然；运往指定处有完整随货发票时豁免，另有误导或非官等描述仍构成错标 | 包装项固定授权人姓名及法址合并、品种名或不详字样，transit仅种植者至列举去向，其他测试固定有牌号包装，required为102诸项全足
theorem countVersusSize (v g s c : Bool) :
    (applePackage false false false false true v g s c = true ∧ appleRetail v g s = false ↔
      v = true ∧ g = true ∧ s = false ∧ c = true) ∧
    applePackage true true true true false false false false false = true ∧
    applePackage true true false true false false false false false = false ∧
    appleAd true true true false = false ∧ appleAd false true true false = true ∧
    falseBrand false false false false = true ∧ falseBrand true false false true = true ∧
    falseBrand true false true false = true ∧ falseBrand true true false false = true := by decide +revert

def appleAtmosphere (oxygen days yearsKept : Nat) (official adjacent : Bool) :=
  (decide (oxygen ≤ 5 ∧ 60 ≤ days),official && adjacent && decide (1 ≤ yearsKept))
def presentation (average falseFace packageLabel ad : Bool) :=
  (!average,falseFace || !packageLabel || !ad)
def fruitSanction (first obstruction : Bool) (fine : Nat) :=
  if obstruction then decide (10 ≤ fine ∧ fine ≤ 100)
  else decide (fine ≤ if first then 50 else 200)
--@ 30561 30565 30566 | 正面非平均与虚示品相分测，气调声称需氧至多百分之五且六十日起，启封后留表至少一年；初再犯与阻挠罚额口径不同 | 州内已售包装，氧为全期整数百分比最高值，仅法律标示要件；表自封至启用批准格式就近保存。第二输出仅108前三类，非全部违法
theorem fruitRepresentations :
    presentation false true true true = (true,true) ∧ presentation true false true false = (false,true) ∧
    appleAtmosphere 5 60 0 true true = (true,false) ∧ appleAtmosphere 6 60 1 true true = (false,true) ∧
    appleAtmosphere 5 59 1 true true = (false,true) ∧ appleAtmosphere 5 60 1 true true = (true,true) ∧
    fruitSanction true false 51 = false ∧ fruitSanction false false 200 = true ∧
    fruitSanction false true 9 = false ∧ fruitSanction true true 100 = true := by decide

def authorityFruit (apple reasonable business market : Bool) :=
  (if apple then reasonable else business,market)
def prosecution (apple findings notified informal details opportunity : Bool) :=
  if apple then details && opportunity else findings && notified && informal && details
--@ 30563 30564 30594 30595 | 苹果检查按合理时段、马铃薯按营业时段，取样均须付市价要约；苹果检控前须合理通知给陈述机会，薯类可附认定通知并酌给听证 | 已授权人员、列举销售场所。第二输出单测进入后取样条件。prosecution假分支只查已选薯类通知及听证程序完整，不当作起诉前置
theorem producerHearing :
    authorityFruit true true false false = (true,false) ∧ authorityFruit false true false true = (false,true) ∧
    prosecution true false false false true false = false ∧ prosecution true false false false true true = true ∧
    prosecution false true true true true false = true ∧ prosecution false false true true true false = false := by decide

def spuds (seed directFarm roadside bulk priceAd : Bool) :=
  (!seed && (!directFarm || roadside || priceAd),!seed && !directFarm && !bulk)
def clearSpuds (height : Nat) (legible : Bool) := legible && decide (3 ≤ height)
def attributed (withinRole omission : Bool) (first : Bool) (amount : Nat) :=
  withinRole && omission && decide (amount ≤ if first then 50 else 200)
--@ 30591 30592 30596 | 薯袋戳记至少八分之三英寸还须可辨，认证种薯除外，产地路边仍标等级、零售散装免人址，职内漏标归单位再犯上限二百 | height以八分之一英寸计。普通食用薯、非冷冻商业用，directFarm仅农户自有场所，路边只测散装，priceAd为报刊展示标价，第二输出仅容器人址。漏标为已成立法定违反
theorem potatoLabel :
    spuds true false false false true = (false,false) ∧ spuds false true false true false = (false,false) ∧
    spuds false true true true false = (true,false) ∧ spuds false true false true true = (true,false) ∧
    spuds false false false false false = (true,true) ∧
    clearSpuds 3 true = true ∧ clearSpuds 2 true = false ∧ clearSpuds 3 false = false ∧
    attributed true true false 200 = true ∧ attributed true true true 51 = false ∧
    attributed false true true 50 = false := by decide

def crateGate (volume quarters : Nat) (stamp : Bool) :=
  stamp && ((quarters == 1 && volume == 495) || (quarters == 2 && volume == 990) ||
    (quarters == 4 && decide (1980 ≤ volume)))
def weightPack (pounds : Nat) (top side : Bool) :=
  (pounds == 1 || pounds == 2 || pounds == 4) && (top || side)
--@ 30582 30583 30584 | 蔓越莓方长箱整箱等容或更大，半四分箱明示容积990与495且标标准，净重另许一二四磅顶或侧印 | 扣隔板支撑后立方英寸，整箱为不同形制，半四分项只判明示等容许可，不断定更大即违法。非联邦分桶例外，净重路径独立
theorem cranberryMeasures :
    crateGate 1981 4 true = true ∧ crateGate 1979 4 true = false ∧
    crateGate 990 2 true = true ∧ crateGate 495 1 true = true ∧ crateGate 495 1 false = false ∧
    weightPack 1 true false = true ∧ weightPack 2 false true = true ∧
    weightPack 3 true true = false ∧ weightPack 4 false false = false := by decide

def farmNotices (excluded : Bool) (before after papers : Nat) :=
  (!excluded && decide (3 ≤ before),!excluded && decide (3 ≤ after ∧ 3 ≤ papers))
def farmGrade (claimed marked applied authorized halted trueGrade : Bool) :=
  (!claimed || marked) && (!marked || (applied && authorized && !halted && trueGrade))
--@ 30585 30586 30587 | 普通本地农产品听证前县内报刊连续三周与定级定标后连续三周三报不同，称官方等级须标，标须书请书准且未停撤且货符 | 排苹果马铃薯奶，公告内容另足，按至少连续三周计；两时点分别测，后者销售限公告后
theorem generalGrades :
    farmNotices false 3 3 2 = (true,false) ∧ farmNotices false 2 3 3 = (false,true) ∧
    farmNotices true 3 3 3 = (false,false) ∧
    farmGrade true false true true false true = false ∧ farmGrade true true true true true true = false ∧
    farmGrade false true true true false false = false ∧ farmGrade true true true true false true = true := by decide

def inspectionProof (reasonable belief dulySigned allFields federalRelevant : Bool) :=
  (reasonable && belief,(dulySigned && allFields) || federalRelevant)
def priceRules (inspection authorizedFee demand obstruction : Bool) (amount : Nat) :=
  (inspection && authorizedFee && demand,obstruction && decide (10 ≤ amount ∧ amount ≤ 100))
--@ 30588 30589 30590 30587 | 有合理相信标级货正为商业持售才测合理时进入，签发资料全证与相关联邦证有初证力；检查费可规设，阻挠另罚十至百 | 证据限规定事实，非终局；authorizedFee为已按权规设，demand为按规征，罚额仅阻挠，非收费额
theorem farmEvidence :
    inspectionProof true false true true false = (false,true) ∧ inspectionProof true true true false false = (true,false) ∧
    inspectionProof false true false false true = (false,true) ∧
    priceRules true false true true 10 = (false,true) ∧ priceRules true true true true 101 = (true,false) := by decide

/- Licensed bottled-water plant, manufacturer and bottler are a single firm. -/
def plantAuthority (inside board state named active : Bool) :=
  (if inside then board else state && named) && active
def outsideGate (registered active matching : Bool) := registered || (active && matching)
def licensingFee (cents : Nat) := cents / 2
--@ 30567 30568 30575 4341 | 州内瓶装饮用水看所在地许可，外州在本州卖须州许可且一厂一证。十G例外只测法条，本地证费半数转州 | 内外两例都销本州，证照均由该厂持有，未例外。active为一年期内仍有效，另案registered指112章37至40登记，不判断现有登记可用或延伸到规章。费用美分取偶数
theorem bottledLicense (cents : Nat) :
    licensingFee (2*cents) = cents ∧
    plantAuthority true false true true true = false ∧
    plantAuthority false true true false true = false ∧
    plantAuthority false false true true true = true ∧
    plantAuthority true true false true false = false ∧
    outsideGate true false false = true ∧ outsideGate false false true = false := by
  refine ⟨?_,by decide⟩
  unfold licensingFee
  omega

def drinkAction (sanitary violatedRule hearing written : Bool) (lead : Nat) :=
  (!sanitary || violatedRule) && hearing && written && decide (10 ≤ lead)
def drinkFine (violated first : Bool) (dollars : Nat) :=
  violated && decide (dollars ≤ if first then 100 else 500)
def localScope (localBoard stateDept implementing : Bool) :=
  ((localBoard || stateDept) && implementing,stateDept)
--@ 30569 30572 30573 30574 | 州与地方有执行规章权限但成品水强制立标另归州，场地不卫生或违反十E规则经十日前书告及听证可撤，初犯至百再犯至五百 | 只计10A至10E½范围内违反，非10G身份。场地检查与有权撤证者另足，撤证非必然。强制立标为最低联邦要求及钠规则
theorem drinkRules :
    localScope true false true = (true,false) ∧ localScope false true true = (true,true) ∧
    drinkAction false false true true 10 = true ∧ drinkAction true true true true 10 = true ∧
    drinkAction true true true true 9 = false ∧ drinkAction false true false true 10 = false ∧
    drinkFine true true 101 = false ∧ drinkFine true false 500 = true ∧ drinkFine false true 20 = false := by decide

def waterSale (ingredientUnsafe treatedCurrent sourceCurrent written quality : Bool) :=
  !ingredientUnsafe && treatedCurrent && sourceCurrent && written && quality
def responseWater (inside confirmed : Bool) (lag years : Nat) :=
  (inside && confirmed, !confirmed || decide (lag ≤ 24),decide (5 ≤ years))
--@ 30570 4341 4342 4343 4344 | 原料不合、州内新水源或处理欠批、成品不达标分别阻本州销售；成品确认不合州内即停，州外亦受24小时告知，记录五年 | 致不宜用等已认定。州内新源使用及销售另需书准，外州仅测通知，首项只指.093(C)立即停业分支，留档另问。未涉工艺
theorem waterStop :
    waterSale true true true true true = false ∧ waterSale false false true true true = false ∧
    waterSale false true true false true = false ∧ waterSale false true true true false = false ∧
    waterSale false true true true true = true ∧
    responseWater true true 24 4 = (true,true,false) ∧ responseWater false true 25 5 = (false,false,true) ∧
    responseWater false true 24 5 = (false,true,true) := by decide

def labChoice (inState dep certifiedInLabState : Bool) := if inState then dep else certifiedInLabState
def waterFile (reportDay : Nat) (asked paid : Bool) := (decide (reportDay ≤ 1101),asked && paid)
def labelPlant (qualityFloor labelFloor selected sodium community treated named notice : Bool) :=
  qualityFloor && labelFloor && (!selected || sodium) && (!community || (treated && named) || notice)
--@ 30571 30573 4341 4322 | 成品水检验机构资格依水源地分，外州看实验室所在地，须检年十一月一日前含当日报送，付费申请可查。社区水源声明需合格处理且标名才免，另受联邦及州额外标示 | 独立测试。reportDay为同一应报年有效月日编码，申请合理费已定。treated为已达净化或无菌定义，named为相应命名，州钠项以已另指定为条件
theorem disclosureWater :
    labChoice true false true = false ∧ labChoice false false true = true ∧
    waterFile 1101 true true = (true,true) ∧ waterFile 1102 true false = (false,false) ∧
    labelPlant true true false false true true false false = false ∧
    labelPlant true true false false true true true false = true ∧
    labelPlant true true true false true true true false = false ∧
    labelPlant true false true true true false false true = false := by decide
def shipDocs (contractor verified plan employee copied : Bool) (retained : Nat) :=
  (plan && (!contractor || verified),employee || (copied && decide (6 ≤ retained)))
--@ 4323 4345 | 外包散装水运输仍须书面计划并核承运与仓储保障，非持照人雇员形成的指定记录另交副本并在厂留足六月 | 合同承运与制作记录的第三方分别取值，两者不强制相同，随设备原记录另备。仅查文档
theorem bulkRecords :
    shipDocs true false true false true 6 = (false,true) ∧ shipDocs true true true false true 5 = (true,false) ∧
    shipDocs false false false true false 0 = (false,true) ∧ shipDocs false false true false false 6 = (true,false) := by decide

def breadNutrients (thiamine riboflavin niacin niacinamide iron calcium : Bool) :=
  thiamine && riboflavin && (niacin || niacinamide) && iron && calcium
def flourSale (enriched wholesale qualifiedSeller written compliance : Bool) :=
  enriched || wholesale || (qualifiedSeller && written && compliance)
def breadSale (enriched direct marked : Bool) := enriched && (direct || marked)
--@ 30555 30576 30577 30578 | 白面包强化的烟酸与烟酰胺为择一，量按厅规及联邦容差；普通面粉书请例外不免成品，制造者直销免该标签不免强化 | 取法定白面包包装销售，不涉专用粉。wholesale为买方批发经销，书请者固定商用制造者或面包师，qualifiedSeller为制造或批发方，购后资料另报
theorem enrichedLoaf (t r n m i c : Bool) :
    (breadNutrients t r n m i c = true ∧ (t && r && n && m && i && c) = false ↔
      t = true ∧ r = true ∧ n ≠ m ∧ i = true ∧ c = true) ∧
    flourSale false false true true true = true ∧ flourSale false false true false true = false ∧
    flourSale false true false false false = true ∧
    breadSale false true false = false ∧ breadSale true true false = true ∧ breadSale true false false = false := by
  decide +revert

def breadPenalty (first : Bool) (fine custody : Nat) :=
  if first then decide (0 < fine ∧ fine ≤ 100 ∧ custody = 0)
  else decide ((fine = 0 ∨ (100 ≤ fine ∧ fine ≤ 500)) ∧ custody ≤ 3 ∧ (fine ≠ 0 ∨ custody ≠ 0))
def powderLabel (outside english manufacturer address ingredients : Bool) :=
  outside && english && manufacturer && address && ingredients
def powderFine (dollars : Nat) := decide (10 ≤ dollars ∧ dollars ≤ 100)
--@ 30579 30580 | 强化组归责代理员工，初犯仅百元内罚金，再犯百至五百或至多三月或兼，发粉外附英文字体与成分等另罚十至百 | 两独立违法，金额美元刑期整月，零表示未选该刑，不判缓刑或最低天数。english含规定字体大写，address为制造者住所
theorem bakingOffences :
    breadPenalty true 100 0 = true ∧ breadPenalty true 100 1 = false ∧ breadPenalty false 99 0 = false ∧
    breadPenalty false 100 3 = true ∧ breadPenalty false 0 3 = true ∧ breadPenalty false 0 4 = false ∧
    powderLabel true true true true false = false ∧ powderLabel true true true true true = true ∧
    powderFine 9 = false ∧ powderFine 10 = true ∧ powderFine 101 = false := by decide

/- 184B–E. Separate the scanner count from the printing-capability subcount.
   "none" means neither of the two express thresholds supplies a number. -/
def foodDept (types : Nat) (warehouse groceryDisplay offsite household reclassified : Bool) :=
  !warehouse && groceryDisplay && offsite && household && !reclassified && decide (100 ≤ types)
def scannerFee (sqft : Nat) := if sqft < 15000 then 250 else if sqft < 30000 then 500 else 1000
def converter (sqft paid : Nat) (unpaid filed affidavit plan : Bool) :=
  (paid == scannerFee sqft) && !unpaid && filed && affidavit && plan
def laborLoss (caused seasonal economic : Bool) := caused && !seasonal && !economic
--@ 30699 30702 8116 | 非食品主业商店食品部以百种食品起，仓储俱乐部除外。改扫码制年费在一万五和三万换档，欠罚、就业誓书及地图独立，因转换失业回退排季节和可证经济因素 | 人数与投诉方案均在誓书内，面积口径一致，其他申件齐，unpaid限指定罚款，caused为主管已确认。回退为一年恢复单件标价，不计裁量罚额
theorem checkoutTransition :
    foodDept 99 false true true true false = false ∧ foodDept 100 false true true true false = true ∧
    foodDept 100 true true true true false = false ∧
    converter 14999 250 false true true true = true ∧ converter 15000 250 false true true true = false ∧
    converter 15000 500 false true true true = true ∧ converter 30000 1000 false true true true = true ∧
    converter 30000 1000 true true true true = false ∧ converter 30000 1000 false true true false = false ∧
    laborLoss true true false = false ∧ laborLoss true false false = true := by decide

def scannerCount (sqft : Nat) := if 5000 < sqft then (sqft + 4999) / 5000 else 0
def printClause (sqft : Nat) : Option Nat :=
  if 5000 < sqft ∧ sqft < 20000 then some 1 else if 20000 < sqft then some 2 else none
--@ 30702 8117 | 超五千平方英尺才取每五千或零头一台的总量门槛，恰二万仍需四台但两条打印台数专句均不触发，这是大于五千时唯一漏点 | §184E(d)与7.05(1)(7)(8)同读，固定单一食品商店所有面积口径重合，整平方英尺，无批准替代技术。none只指无明示数，未推真实免装
theorem printingGap (area : Nat) (large : 5000 < area) :
    (printClause area = none ↔ area = 20000) ∧
    (scannerCount area = 4 ↔ 15000 < area ∧ area ≤ 20000) ∧
    scannerCount 20000 = 4 ∧ printClause 19999 = some 1 ∧ printClause 20000 = none ∧
    printClause 20001 = some 2 ∧ scannerCount 20001 = 5 := by
  refine ⟨?_,?_,rfl,rfl,rfl,rfl,rfl⟩
  · unfold printClause
    split <;> simp_all <;> omega
  · simp [scannerCount,large]
    omega

def printerGate (floor : Option Nat) (front : Bool) (printers : Nat) :=
  match floor with
  | none => true
  | some count => front && decide (count ≤ printers)
def extendLower (area : Nat) := if area = 20000 then some 1 else printClause area
def extendUpper (area : Nat) := if area = 20000 then some 2 else printClause area
--@ 30702 8117 | 只对二万漏点分别采用邻接两种假设补全，在既有四台以上且其他合规时分歧恰为前端唯一打印台 | 解释敏感性实验，非立法建议或已采口径；front表示至少一台打印在前端，按最低数读，所有设备运行、贴签及无障碍另合规
theorem boundaryAlternatives (area n : Nat) (front : Bool) :
    (printerGate (extendLower area) front n ≠ printerGate (extendUpper area) front n ↔
      area = 20000 ∧ front = true ∧ n = 1) := by
  by_cases h : area = 20000
  · subst area
    rw [ne_eq,Bool.eq_iff_iff]
    cases front <;> simp [printerGate,extendUpper,extendLower] <;> omega
  · simp [extendUpper,extendLower,h]

def scannerService (staff updatedHours outageHours : Nat) (prompt : Bool) :=
  (decide (2 ≤ staff),decide (updatedHours ≤ 72),prompt && decide (outageHours ≤ 72))
--@ 8116 8117 30702 | 转换届满三月至少两维护人员，维修的获通知与实际停机两种七十二小时门槛并列，通知滞后时前者单过的确切情形 | 各面积超过五千且无新技术代替。用小时取时，delayed为故障至告知，repair为故障至修复，prompt尽快另假定为真，不认为通知重置硬截止
theorem scannerServiceLag (delayed repair : Nat) (h : delayed ≤ repair) :
    ((scannerService 2 (repair-delayed) repair true).2 = (true,false) ↔
      72 < repair ∧ repair ≤ delayed + 72) ∧
    scannerService 1 72 73 true = (false,true,false) ∧ scannerService 2 72 72 true = (true,true,true) := by
  simp [scannerService]
  omega

def overCharge (lowest checkout : Nat) (intended tampered : Bool) :=
  decide (lowest < checkout) && !tampered && !(decide (2*lowest < checkout) && !intended)
def firstUnit (lowest : Nat) (special : Bool) := if special then lowest - 1000 else lowest
def regulationBenefit (scanner repeats allowed : Bool) := scanner && !repeats && allowed
--@ 30700 8119 | 结账偏高，售价恰半不算重大错误，低于一半仍要看此前三十日意图；十元以内首件免，以上首件减十。规章另写扫码制及24小时重复请求 | 正整数美分，适格杂货，单品仅结价偏高无其他折扣。法条按字面不加系统限制的读法对照规章第2至3款；比较特别减免，非判个案应收
theorem firstItem (low checkout : Nat) (intent tamper scanner repeated : Bool) :
    let special := overCharge low checkout intent tamper
    (firstUnit low special ≠ firstUnit low (regulationBenefit scanner repeated special) ↔
      0 < low ∧ low < checkout ∧ tamper = false ∧ (checkout ≤ 2*low ∨ intent = true) ∧
        (scanner = false ∨ repeated = true)) ∧
    overCharge 500 1000 false false = true ∧ overCharge 500 1001 false false = false ∧
    firstUnit 1000 true = 0 ∧ firstUnit 1001 true = 1 := by
  dsimp only
  refine ⟨?_,rfl,rfl,rfl,rfl⟩
  unfold firstUnit regulationBenefit overCharge
  cases intent <;> cases tamper <;> cases scanner <;> cases repeated <;> simp <;> omega

def rebate (sale discounted loyal receipt savedAtTill savedOnReceipt : Bool) :=
  (receipt && (!(sale || discounted || loyal) || (savedAtTill && savedOnReceipt)),
   receipt && (!(sale || discounted || loyal) || savedAtTill) && (!loyal || savedOnReceipt))
def signCost (missing : Nat) := min 500 (200*missing)
def postRights (registers scanners rights approved : Bool) := registers && scanners && rights && approved
--@ 30700 8120 8121 8119 | 节省额在普通促销收据上是否须打印对照两文本，会员折扣两者均须；扫码店登记台权利牌逐台二百全检五百封顶 | 本例savedOnReceipt同时满足打印与独列或完全没有，规章取.08明列最低项，不削减州法。另测扫码器旁联络牌、一般权利和偏离审批，不把两类牌罚混算
theorem receiptsAndSigns :
    rebate true false false true true false = (false,true) ∧
    rebate false false true true true false = (false,false) ∧
    rebate false false true true true true = (true,true) ∧
    signCost 2 = 400 ∧ signCost 3 = 500 ∧ postRights true false true true = false ∧
    postRights true true true true = true := by decide

def registerCap (registers : Nat) :=
  if registers == 1 then 20 else if registers == 2 then 50 else if registers ≤ 4 then 100
  else if registers ≤ 6 then 200 else 400
def exemptions (registers lines : Nat) (dept : Bool) :=
  min (if dept then registerCap registers / 4 else registerCap registers) (45*lines / 1000)
--@ 30700 8115 | 逐件标价附加豁免由六台增七台完全无效恰在包装杂货种数≤4466，食品部四分之一另在≤1133 | 主结账台可用，普通食品商店取杂货区，食品部只取本款计数，其他条件齐，清单有足够可选货品，直接按百分比上限向下取整，不叠加同类豁免
theorem registerThreshold (lines : Nat) :
    (exemptions 6 lines false = exemptions 7 lines false ↔ lines ≤ 4466) ∧
    (exemptions 6 lines true = exemptions 7 lines true ↔ lines ≤ 1133) ∧
    exemptions 2 2000 true = 12 ∧ exemptions 1 2000 false = 20 ∧ exemptions 4 3000 false = 100 := by
  simp [exemptions,registerCap]
  omega

def systemList (everyTill serviceDesk signs eligible approved : Bool) :=
  (eligible && approved && everyTill,eligible && approved && (everyTill || (serviceDesk && signs)))
def tagText (full limited understandable permission : Bool) :=
  (full,full || (limited && understandable && permission))
--@ 30700 8118 | 扫码免显价名单分逐台备与服务台加标识两读，法条要求全称而有限货位易懂获准缩写可过规章筛 | §184C(c)(d)(f)与7.06，限已具共同条件的散售带SKU蔬果及另一个普通小货架商品。获准仅指标准局选择，不断言能排除法定要求
theorem priceListDifference :
    systemList false true true true true = (false,true) ∧
    systemList false true false true true = (false,false) ∧ systemList true false false true true = (true,true) ∧
    tagText false true true true = (false,true) ∧ tagText false true true false = (false,false) := by decide

def generalCitation (scan loyalty : Bool) (n : Nat) :=
  if scan then min 5000 (n * (if loyalty then 300 else 200)) else min 2500 (100*n)
def scannerFailures (failed : Nat) (short : Bool) :=
  min 2500 (200*failed) + if short then 1000 else 0
def priceSample (size errors : Nat) := decide (50 ≤ size ∧ size ≤ 200 ∧ size < 50*errors)
--@ 30701 30702 8122 | 逐次定价违规与单机失败分轨，扫码特价高收每次三百；台数不足一千不入单机封顶，抽样50至200且低于98%才过该阈 | 单种违规同次检查，假设裁量已选罚单且未减、无投诉合并或同一违章重罚，抽样只看累计比率，不定位哪次错误。台数罚与单机算不同事实
theorem scannerInspection :
    generalCitation true true 17 = 5000 ∧ generalCitation true false 17 = 3400 ∧
    generalCitation false false 26 = 2500 ∧ scannerFailures 13 true = 3500 ∧
    priceSample 50 1 = false ∧ priceSample 50 2 = true ∧ priceSample 49 3 = false ∧
    priceSample 200 4 = false ∧ priceSample 200 5 = true := by decide
def separateAgency (count months : Nat) (complaint recentEdition sameAlready : Bool) :=
  ((decide (3 ≤ count ∧ 24 ≤ months) || complaint),recentEdition,!sameAlready)
--@ 8100 8123 30701 | 98章自动结账检查三台起二十四月期间，投诉独立触发，按最新手册程序，同一违反不得双罚 | months指全无检查已满的连续月份，第一项为该周期已须查或另有投诉，不反推不得提前查。recentEdition指已采用NIST 130第V节，末项仅94章重复罚排除
theorem priceInspectionChannels :
    separateAgency 3 24 false true true = (true,true,false) ∧
    separateAgency 2 24 false true false = (false,true,true) ∧
    separateAgency 2 1 true false false = (true,false,true) := by decide

/- 202 CMR 5.02(4). Minute of one day. The same schedule repeats.
   One 19 h store closes for 19:00–00:00 daily. 01:00–03:00 endpoints not tested. -/
def oldOK (days : Nat) (current previous timelyGrant : Bool) :=
  current || (previous && decide (1 ≤ days ∧ days ≤ 120)) || timelyGrant
def autoTag (hours : Nat) (closedFive midWindow : Bool) :=
  let longDay := decide (19 ≤ hours ∧ hours ≤ 24)
  (closedFive && (!longDay || midWindow),if longDay then midWindow else closedFive)
--@ 8095 8098 | 电子价签自动更改在新规适用且无个案豁免时，累积读与长时营业专门读分歧充要条件，19小时同一店凌晨可分；旧制合规缓冲第120与121日 | 逐日固定营业0–24小时，closedFive为该时刻落入连续关门≥5小时段，midWindow取凌晨一至三点内。无人工改价。时段读法待释。旧制单过为给定事实，不从提交申请推批准
theorem shelfHours (hrs : Nat) (closed mid : Bool) (valid : hrs ≤ 24) :
    ((autoTag hrs closed mid).1 ≠ (autoTag hrs closed mid).2 ↔
      19 ≤ hrs ∧ closed = false ∧ mid = true) ∧
    autoTag 19 false true = (false,true) ∧ autoTag 18 true false = (true,true) ∧
    oldOK 120 false true false = true ∧ oldOK 121 false true false = false ∧
    oldOK 121 false false true = true := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl⟩
  by_cases h : 19 ≤ hrs <;> cases closed <;> cases mid <;> simp [autoTag,valid,h]
def fontOK (item unit : Nat) (approval : Bool) :=
  decide (item ≤ 2*unit) && (decide (60 ≤ unit) || approval)
def unitScreen (singleBrand singleSize same : Bool) (grams cents : Nat) :=
  singleBrand && singleSize || decide (grams < 28 ∨ cents ≤ 50) || same
--@ 8095 8096 8097 | 网购同屏双价门槛豁免中单品牌仍需单规格，28克与50美分边界不同；实体标签不足六毫米获准仍须过半字号 | 同屏的两价均突出，固定普通包装干货，无现价上包等其他排除。标签按十分之一毫米，位置、最大可用字和对比等已满足。二维码为鼓励项
theorem labelSize (item unit : Nat) :
    (fontOK item unit true ≠ fontOK item unit false ↔ item ≤ 2*unit ∧ unit < 60) ∧
    fontOK 121 60 true = false ∧ unitScreen true false false 28 51 = false ∧
    unitScreen true true false 28 51 = true ∧ unitScreen false false false 27 51 = true ∧
    unitScreen false false false 28 50 = true ∧ unitScreen false false true 28 51 = true := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl,rfl⟩
  rw [ne_eq,Bool.eq_iff_iff]
  simp [fontOK]
def packageGates (excluded factory pair unitOK : Bool) :=
  let required := !excluded && !factory
  ((!required || pair),required || unitOK)
--@ 30694 8096 | 预包装零售食用鱼每磅和总价义务本身触发单位定价规章豁免，无标示仍违法条；指定贝类或异地工厂定重定价则另测规章 | 仅§181第二三句与.03(3)，excluded限软壳蛤和牡蛎，factory须全条件，排其他豁免。unitOK为规章全满足，不推其他净量无须
theorem fishPack :
    packageGates false false false false = (false,true) ∧
    packageGates false false true false = (true,true) ∧
    packageGates true false false false = (true,false) ∧
    packageGates false true false false = (true,false) := by decide
def quantityException (fed additional delegated : Bool) :=
  fed || (!fed && additional && delegated)
def guaranty (notice chance guarantee inside : Bool) :=
  (notice && chance && !guarantee,notice && chance && guarantee && inside,guarantee && !inside)
def range183 (first : Bool) (n : Nat) := if first then decide (10 ≤ n ∧ n ≤ 50) else decide (25 ≤ n ∧ n ≤ 100)
--@ 30694 30695 30696 30697 | 外包净量适用联邦及合法补充容差，违法后检控须通知及听取机会，完整美国保证书区分经销商、州内保证人和州外移报，另计初后犯 | 先检§181第一句，散称奶罐等排除，additional限未覆盖且合理，delegated指实际发布。固定另一已认定违反，无民罚。机会针对各对象而非已开听证
theorem netContentsCharge :
    quantityException true false false = true ∧ quantityException false true false = false ∧
    quantityException false true true = true ∧
    guaranty true false false true = (false,false,false) ∧ guaranty true true false false = (true,false,false) ∧
    guaranty true true true false = (false,false,true) ∧ guaranty true true true true = (false,true,false) ∧
    range183 true 50 = true ∧ range183 true 51 = false ∧ range183 false 100 = true := by decide
def patentLabel (pt : Nat) (small proportional : Bool) :=
  decide (8 ≤ pt) || (small && proportional)
--@ 30698 30697 | 专有食品含酒精量标签7点仅小包装比例缩小可过，州外美国保证可挡净量经销商检控却不足本条保护 | 同一商品分测两种既成违反，足量且原标未改、美国卖方为制造商，两书各自载明本条、姓名地址和签字。§184A不依§181末句执法转引
theorem differentGuarantors (inside : Bool) :
    patentLabel 7 false true = false ∧ patentLabel 7 true true = true ∧
    patentLabel 8 false false = true ∧
    ((guaranty true true true inside).1 ≠ !(inside && true) ↔ inside = false) := by decide +revert

def maltOK (hundredths : Nat) := decide (31*97 ≤ hundredths ∧ hundredths ≤ 31*103)
def flourPack (lbs : Nat) (bulk bakerExport mill : Bool) :=
  bulk || (bakerExport && decide (100 < lbs)) || mill ||
    decide (lbs < 3 ∨ lbs = 5 ∨ lbs = 10 ∨ lbs = 25 ∨ lbs = 50 ∨ lbs % 100 = 0)
--@ 30682 | 麦芽酒31加仑桶容量上下百分之三闭界 | 只取整桶，用百分之一加仑，不外推普通桶
theorem maltBarrels :
    maltOK 3006 = false ∧ maltOK 3007 = true ∧ maltOK 3193 = true ∧ maltOK 3194 = false := by decide
--@ 30685 | 面粉小包装与商业烘焙等超百磅开界，超百须整数百的通常门槛另测 | 小麦粉正整数净磅。bulk消费者直购，mill付费磨坊换麦
theorem flourLots :
    flourPack 2 false false false = true ∧ flourPack 3 false false false = false ∧
    flourPack 101 false true false = true ∧ flourPack 101 false false false = false ∧
    flourPack 200 false false false = true ∧ flourPack 3 true false false = true := by decide
def measureSale (food fuel net custom : Bool) :=
  net || (!food && !fuel && custom)
def certification (town hired compliant cert : Bool) :=
  (town || hired) && !(compliant && cert)
--@ 30687 30689 | 公秤员含受聘者，食品或燃料不得借行业合理容差以毛代净，有证书也可能失责 | 只取确有合理行业惯例的其他商品偏差，未涉即食份计和各次没收额
theorem trueNet (food fuel : Bool) :
    (certification false true (measureSale food fuel false true) true = true ↔
      food = true ∨ fuel = true) ∧ certification false false false false = false ∧
    certification true false true false = true := by decide +revert
def saleWrong (attempt uncertain provided buyerAttempt : Bool) (quoted advertised : Nat) :=
  attempt || (uncertain && decide (advertised < quoted)) || (provided && buyerAttempt)
def shortage (prior : Nat) := if prior = 0 then 100 else if prior = 1 then 250 else 500
--@ 30688 30693 | 企图短秤、报价不述量高于广告和买方自备器具企图多取分支，罚额随前科变，实际短秤货运达地法院有管辖 | 排§248等、无其他价格欺骗，同定量广告价，非民罚，末项限实际短秤且有目的地管辖，不称唯一地
theorem shortageVenue :
    saleWrong true false false false 10 10 = true ∧ saleWrong false true false false 11 10 = true ∧
    saleWrong false false false true 10 10 = false ∧ saleWrong false false true true 10 10 = true ∧
    shortage 0 = 100 ∧ shortage 1 = 250 ∧ shortage 2 = 500 ∧
    (fun (short delivered forum : Bool) => short && delivered && forum) true true true = true ∧
    (fun (short delivered forum : Bool) => short && delivered && forum) true true false = false := by decide
def grainDeputy (sworn authorized : Bool) (appointed fee : Nat) :=
  (sworn && authorized && decide (appointed = 1),fee/2,fee/2)
def wheatLots (a b : Nat) (weighed : Bool) :=
  if 100 < a+b ∧ weighed = false then (if a < 100 then 10 else 0) + (if b < 100 then 10 else 0) else 0
--@ 30729 30731 30732 30684 | 宣誓粮秤员独任才可获授权置副手，收费平分；两批各称一百磅的未公秤交付总量超百后逐批十元，合计足量不抵消短批 | 当年任命，费偶数美分，固定小麦买卖按cental且已交付，按实重判断总量，公称总量亦超。另有一方请求就应出证
theorem wheatDelivery :
    grainDeputy true true 1 42 = (true,21,21) ∧ grainDeputy true true 2 42 = (false,21,21) ∧
    wheatLots 99 101 false = 10 ∧ wheatLots 99 99 false = 20 ∧ wheatLots 99 99 true = 0 ∧
    wheatLots 100 100 false = 0 := by decide
def scaleWrong (used holds intent colludes deceive falseCert : Bool) :=
  used || (holds && intent) || (colludes && deceive) || falseCert
--@ 30734 30732 | 粮食秤虚假器具持有须意图使用，串通须欺诈目的，交付欺诈证明可独立触发免职权，须出证由任一方请求触发 | 限§219至222职务，免职裁量，定罪罚另议，falseCert含制作交付及欺诈
theorem grainOffice :
    scaleWrong false true false false false false = false ∧ scaleWrong false true true false false false = true ∧
    scaleWrong false false false true false false = false ∧ scaleWrong false false false false false true = true ∧
    (fun (buyer seller : Bool) => buyer || seller) true false = true ∧
    (fun (buyer seller : Bool) => buyer || seller) false true = true := by decide

/- c.94 dairy. Percentages below in hundredths of a percent. -/
def beverage (goat : Bool) (solid fat : Nat) :=
  if goat then decide (750 ≤ solid ∧ 250 ≤ fat) else decide (825 ≤ solid ∧ 325 ≤ fat)
def farmGate (cows fat : Nat) (sold cream : Bool) :=
  decide (2 < cows) && sold && !(cream && decide (1800 ≤ fat))
--@ 30599 30656 | 奶山羊成分门槛可单过，三牛外售场所才进注册定义，奶油十八整排16至16K | 限终包装饮用原奶成分数值，取百分之一百分点。sold为销售或交售牛奶。排除奶油只测§16末句，不从不合格推出可售
theorem milkAndFarm :
    beverage true 750 250 = true ∧ beverage false 750 250 = false ∧
    beverage false 825 324 = false ∧ beverage false 825 325 = true ∧
    farmGate 2 1700 true false = false ∧ farmGate 3 1799 true true = true ∧
    farmGate 3 1800 true true = false ∧ farmGate 3 1800 false false = false := by decide
def gradeSale (official imitation violates townBreach : Bool) :=
  let specific := violates || townBreach
  ((!official || imitation) && !specific, specific)
def stricterLocal (state municipal : Nat) (consistent : Bool) := decide (municipal < state) && consistent
def repeatGrade (withinYear : Bool) (fine : Nat) :=
  if withinYear then decide (100 ≤ fine ∧ fine ≤ 200) else decide (0 < fine ∧ fine ≤ 50)
--@ 30623 30624 30625 30626 30676 30692 | 已定级单州奶可加实际州名，标麻州却非全州产与脂肪不足各自触发；仿级遇地方违标分流13D，严于州标的地方规则仍受一致性限制 | 三条标签支路均取销售。首项实产州，末项指另作麻州宣称。地方上限数值更小已依法确立，按13C开头保留13D；不处理§12罚额竞合和周年端点
theorem gradePriority :
    (fun (graded single allMA declaredMA : Bool) (actual claim : Nat) =>
      (graded && single,(declaredMA && !allMA) || decide (actual < claim))) true true false true 325 325 = (true,true) ∧
    (fun (graded single allMA declaredMA : Bool) (actual claim : Nat) =>
      (graded && single,(declaredMA && !allMA) || decide (actual < claim))) true false false false 325 326 = (false,true) ∧
    gradeSale false true false true = (false,true) ∧ gradeSale false true false false = (true,false) ∧
    stricterLocal 100 99 false = false ∧ stricterLocal 100 99 true = true ∧ stricterLocal 100 101 true = false ∧
    repeatGrade true 50 = false ∧ repeatGrade true 100 = true ∧ repeatGrade false 50 = true := by decide
def rawStandards (intrastate otherModification stricterOnly : Bool) :=
  ((!otherModification || intrastate),!otherModification, stricterOnly && !otherModification)
--@ 30599 30611 | 州内终包装可有特定联邦规则调整，州内待巴氏处理原奶无相同明示一般调整权；两条均保留两类从严权 | otherModification为超出细菌与温度的另项冲突调整且§12长官作适当认定，第三值测只涉从严。单看本条文本，不判断联邦先占
theorem rawAndFinished :
    rawStandards true true false = (true,false,false) ∧ rawStandards false true false = (false,false,false) ∧
    rawStandards false false true = (true,true,true) := by decide
def blend (otherFat imitation purpose milkFat pureSale : Bool) :=
  (otherFat && imitation && purpose, milkFat && pureSale)
--@ 30599 30691 | 允许加奶油调整乳脂不消除后续以纯奶名义销售的限制，异脂仿制另取销售或交换目的 | 调整方式与标售行为分开，第一值仅制备支，限确有加入乳脂的事实，排其他标示与§24罚则
theorem pureLabel :
    blend false false true true true = (false,true) ∧ blend false false true true false = (false,false) ∧
    blend true true false false false = (false,false) ∧ blend true true true false false = (true,false) := by decide
def farmReport (requested accepted oath written : Bool) (month : Nat) :=
  (requested,accepted && (oath || written),decide (24 < month),decide (month < 24))
--@ 30668 30671 | 已注册场按要求另报指定月仍须宣誓或伪证声明；整满两岁在两种严格年龄词中均未落入 | accepted含指定月全部法定资料。后两值分别指奶牛及小母牛的年龄谓词，取精确整月，非申报可略其他信息；首申请用前一日历月
theorem reportAge (age : Nat) :
    ((farmReport true true false true age).2.2 = (false,false) ↔ age = 24) ∧
    farmReport true true false false 25 = (true,false,true,false) ∧
    farmReport true true false true 23 = (true,true,false,true) := by
  simp [farmReport]
  omega
def registerFarm (prior : Nat) (compliant : Bool) := compliant && decide (1 ≤ prior ∧ prior ≤ 30)
def reportState (outside renewal certified compliant correction : Bool) :=
  outside && renewal && certified && compliant && correction
def regularFarm (inMA : Bool) := if inMA then (531,630) else (1130,1231)
--@ 30669 30611 | 局长亲查普通新证取签发前30日合规；州外机构报告仅续期且三项条件齐，内外年审到期与申请截止相异 | 日期月日编码，排同日查，§13要求含外地场。另有本州奶检报告路线不用。只判可作为依据
theorem farmIssue :
    registerFarm 30 true = true ∧ registerFarm 31 true = false ∧ registerFarm 2 false = false ∧
    reportState true false true true true = false ∧ reportState true true true true false = false ∧
    reportState true true true true true = true ∧ regularFarm true = (531,630) ∧ regularFarm false = (1130,1231) := by decide
def suspension (grant inspection : Nat) (registered cured priorNotice heard : Bool) :=
  (decide (grant ≤ 30),registered && decide (inspection ≤ 90),!cured && priorNotice && heard)
def reviewFarm (revoked endSuspension yearPassed written : Bool) :=
  written && if revoked then yearPassed else endSuspension
--@ 30670 30673 | 旧场待续临证90日检查和违规宽限至多30日相异，临证普通终局停证仍须未改、通知听证，复查申请区分撤销满年与暂停届满 | 固定已选择给期并使用临证，含事先合理详告，未放弃听证。排直接紧急公共威胁，复查限书面申请资格
theorem farmReview :
    suspension 31 90 true false true true = (false,true,true) ∧
    suspension 30 91 true false true false = (true,false,false) ∧
    suspension 30 90 false true true true = (true,false,false) ∧
    reviewFarm true true false true = false ∧ reviewFarm false true false true = true ∧ reviewFarm true false true true = true := by decide

def tight (supply disposed : Nat) := decide (10*supply < 13*disposed)
def supplyRoute (a b c : Nat) (health : Bool) :=
  (tight a 100 && tight b 100 && tight c 100) || health
def farmOffence (cert temporary fromDealer knows reason : Bool) :=
  !cert && !temporary && (!fromDealer || knows || reason)
--@ 30667 30672 30674 | 三月各销量100时总供不足390误放临收权恰有单月达到130，公共健康独立权使误差消失。无证且无临收时转售保护限向已登记者购入且无知情依据 | 固定连续三个月、合格申请人及地区，§13另合规。supplyRoute仅权限，temporary已实际获批且适用，fromDealer满足16F全部注册，cert限从未领证或有效
theorem monthlyShortage (a b c : Nat) (health : Bool) :
    ((decide (a+b+c < 390) || health) ≠ supplyRoute a b c health ↔
      health = false ∧ a+b+c < 390 ∧ (130 ≤ a ∨ 130 ≤ b ∨ 130 ≤ c)) ∧
    supplyRoute 130 129 129 false = false ∧ supplyRoute 130 129 129 true = true ∧
    farmOffence false false true false false = false ∧ farmOffence false false true false true = true ∧
    farmOffence false true false true true = false := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl⟩
  rw [ne_eq,Bool.eq_iff_iff]
  cases health <;> simp [supplyRoute,tight] <;> omega
def dairyBroker (producer principal licensed access sworn : Bool) (dealerMonths brokerMonths : Nat) :=
  (!producer && principal,licensed && access && sworn && decide (dealerMonths = 1 ∧ brokerMonths = 12))
def repeat16 (prior : Bool) (money jail : Nat) :=
  if prior then decide ((money = 0 ∨ (100 ≤ money ∧ money ≤ 500)) ∧ jail ≤ 3 ∧ (0 < money ∨ 0 < jail))
  else decide (0 < money ∧ money ≤ 100 ∧ jail = 0)
--@ 30672 30675 | 非生产主业商注册，向中介采购时前月与十二月资料及开放账簿，16F违规初后犯罚监组合 | 固定年度六月及时申请，licensed含中介登记、经销商已登记，月数为整份资料覆盖长度不收多余月，sworn含伪证声明。16I只及16至16F，月为整月
theorem brokerLiability :
    dairyBroker false true true true true 1 12 = (true,true) ∧
    dairyBroker false true true true true 1 1 = (true,false) ∧
    dairyBroker false true true false true 1 12 = (true,false) ∧
    repeat16 false 100 1 = false ∧ repeat16 true 100 3 = true ∧ repeat16 true 0 3 = true ∧
    repeat16 true 99 0 = false := by decide
def station (pasteurizer outside applies delegated enforces : Bool) :=
  ((!pasteurizer || outside),pasteurizer && outside,applies && delegated && enforces)
def inbound (inspected approved permit temporary : Bool) := !(inspected && approved && permit) && !temporary
def inboundSentence (prior dollars months : Nat) :=
  if prior = 0 then decide (500 ≤ dollars ∧ dollars ≤ 1000 ∧ months = 0)
  else if prior = 1 then decide (1000 ≤ dollars ∧ dollars ≤ 5000 ∧ months = 0)
  else decide (dollars = 5000 ∧ 6 ≤ months)
--@ 30677 30678 30674 | §16K巴氏厂地理、费用和受托失效，进口销售查验批准与证均必要，§16H实际临证排除，第三犯起五千并监至少六月 | 厂类型互斥，均发货至申请城市，第三值限委托已授该市仍执法。只取销售不推持有，同一临证须确及入州，两次前科以上不推监禁上界
theorem importGate :
    station true false false false true = (false,false,false) ∧
    station true true true true false = (true,true,false) ∧ station false true true true true = (true,false,true) ∧
    inbound true true false false = true ∧ inbound false false false true = false ∧
    inboundSentence 1 5000 0 = true ∧ inboundSentence 2 5000 5 = false ∧ inboundSentence 2 5000 6 = true := by decide
def qualityDefence (natural own registered dealer toDealer blending : Bool) :=
  natural && own && registered && dealer && (toDealer || blending)
--@ 30726 30669 30672 | 低于州标准天然牛奶仅生产者到登记商或该登记商为达标混奶而持有可走例外，两个登记不可互代 | 固定本法§16C有效场与§16F登记情形，own指有效来源链，toDealer是生产者销售交付或持有相应意图，另一支限经销商持有，不推转售
theorem nonstandard :
    qualityDefence true true true true true false = true ∧ qualityDefence true true true true false true = true ∧
    qualityDefence true true true true false false = false ∧ qualityDefence true true false true true false = false ∧
    qualityDefence true true true false false true = false ∧ qualityDefence false true true true true false = false := by decide

def testDevice (pre annual sealedOK condemned fixed approved marked : Bool) :=
  marked && pre && annual && sealedOK && (!condemned || (fixed && approved))
def chargeCost (initial annual additional cost : Nat) :=
  decide (initial ≤ cost ∧ annual ≤ cost ∧ additional = cost)
--@ 30761 30763 | 交易检测器具准确永久标记及设备初年检并存，判停设备整改须再准，附加检查按实不沿用不超过 | 固定有器具及机械两件，marked含提交核准，sealedOK为带日戳，整改后检查确定必要。假设每次成本相同
theorem equipmentFees :
    testDevice true true true true true false true = false ∧ testDevice true true true true true true true = true ∧
    testDevice true true true false true true false = false ∧ chargeCost 10 9 9 10 = false ∧ chargeCost 10 9 10 10 = true := by decide
def ordinaryOperator (age : Nat) (joint regulated notice hearing certificate : Bool) :=
  (joint && regulated && notice && hearing,certificate && decide (age ≤ 30))
def farmLicense (days : Nat) (applied emergency extension certified : Bool) :=
  applied && emergency && decide (days ≤ 30) && (!extension || certified)
--@ 30773 30790 30841 30789 30801 | 交易用检测法须双批准及听证规制，机械操作与农场收奶普通发证均取能力证30日内。农场紧急可电话申请免先证但续展不行 | 前二值分测方法与普通发证，均正式申请且已缴费，方法无旧规。紧急为保障不断收的裁量且非自动续，续展只看能力证必要门槛，非检测操作豁免
theorem farmCompetence :
    ordinaryOperator 30 true true true true true = (true,true) ∧
    ordinaryOperator 31 true true true true true = (true,false) ∧
    ordinaryOperator 20 true true true false true = (false,true) ∧
    farmLicense 30 true true false false = true ∧ farmLicense 31 true true false false = false ∧
    farmLicense 15 true true true false = false ∧ farmLicense 15 true true true true = true := by decide
def milkOffice (sample trade observed ruleViolation knowing blocks : Bool) :=
  (sample,sample && trade,observed || ruleViolation,blocks || observed || (ruleViolation && knowing))
def trainingOnly (onlyEducation : Bool) := (!onlyEducation,true,true)
--@ 30802 30843 30876 | 处长可入与乳市局为交易检查应入不同，见规章违反即报告而罚规章须明知。纯农户教学还保留器具与能力证责任 | sample为法定取存测场所含车，trade含检验，observed为§25至28A法条违反，ruleViolation为目睹§29A规则违反。第三四项仅该执法情境，不把纯教学带入处罚
theorem competenceOffice :
    milkOffice true true false true false false = (true,true,true,false) ∧
    milkOffice true true false true true false = (true,true,true,true) ∧
    milkOffice true false false false false false = (true,false,false,false) ∧
    milkOffice true true false false false true = (true,true,false,true) ∧
    trainingOnly true = (false,true,true) := by decide
def municipal (city necessity business : Bool) (population : Nat) :=
  ((city || decide (10000 ≤ population)) && necessity && !business,city)
def appointment (trader member press : Bool) (weeks places : Nat) :=
  (!trader,member,if press then decide (2 ≤ weeks) else decide (2 ≤ places))
--@ 30887 30905 30906 | 小市可设必要免费站且必须聘任，镇到万才可设且聘任非强制。委员可采样，售奶利益阻检员；无报张贴两地 | 已认定卫生适宜，排一般经营，member只问委员明确可指定，trader含部分买卖及受雇，周为连续且任前宣誓另满足
theorem milkTown :
    municipal true true false 9999 = (true,true) ∧ municipal false true false 9999 = (false,false) ∧
    municipal false true false 10000 = (true,false) ∧ municipal true true true 15000 = (false,true) ∧
    appointment true true true 1 2 = (false,true,false) ∧ appointment false true false 0 2 = (true,true,true) := by decide
def milkCase (interstate timelyDemand sealedGiven eligible initialLow failed secondLow : Bool) (report repeatDay : Nat) :=
  let denial := timelyDemand && !sealedGiven
  (!interstate && denial,decide (report ≤ 10),eligible && !denial && initialLow && failed && secondLow && decide (20 < repeatDay))
--@ 30907 30908 30909 | 采样时请求未给封样的证据排除、结果十日发送、生产者书面通知二十日后再不达标的检控路径，三结论独立 | 同一生产者现场，合格人员，第二次取样另完全合规。eligible为法定处所控制，report自获结果，repeatDay自寄出书面通知，failed含未及时改。州际排除只限§35
theorem producerClocks :
    milkCase false true false true true true true 10 21 = (true,true,false) ∧
    milkCase false true true true true true true 11 21 = (false,false,true) ∧
    milkCase false true true true true true true 10 20 = (false,true,false) ∧
    milkCase true true false true true true true 10 21 = (false,true,false) := by decide
def obstruct (wilful assists blocks fake tampers : Bool) :=
  ((wilful && assists) || blocks,fake || tampers)
def dairyTerm (fine months : Nat) :=
  (decide ((100 ≤ fine ∧ fine ≤ 300 ∧ months = 0) ∨ (fine = 0 ∧ 1 ≤ months ∧ months ≤ 2)),
   decide (fine = 100 ∧ 3 ≤ months ∧ months ≤ 6))
--@ 30910 30911 30907 | 奶检员故意协助§39与任意人妨碍分开，冒印持有或动§35样品独立，妨碍择罚与样品并罚 | §60排除，assists特指该枚举罪，妨碍须在履职，假印属法定检查章，罚额整美元监月，不合并定罪
theorem samplesOffences :
    obstruct false true false true false = (false,true) ∧ obstruct true true false false true = (true,true) ∧
    obstruct false false true false false = (true,false) ∧ dairyTerm 100 3 = (false,true) ∧
    dairyTerm 0 2 = (true,false) ∧ dairyTerm 100 0 = (true,false) := by decide

/- Local milk sales v. producer-payment bond -/
def townLicenses (inspector retail already : Bool) (quarts : Nat) :=
  (inspector && retail && decide (20 < quarts),inspector && !retail && !already)
def saleFees (ordinance : Bool) (fee : Nat) :=
  (if ordinance then decide (fee ≤ 10) else fee == 2,fee == 2)
def section42 (prior dollars months : Nat) :=
  if prior = 0 then decide (10 ≤ dollars ∧ dollars ≤ 100 ∧ months = 0)
  else if prior = 1 then decide (50 ≤ dollars ∧ dollars ≤ 300 ∧ months = 0)
  else decide (dollars = 50 ∧ 1 ≤ months ∧ months ≤ 2)
--@ 30913 30914 30915 30916 | 只售消费者的奶商日售20夸脱豁免而21不免；仅售非消费者转41A，有普通证可免另办。一般证地方改费封十，41A二元。42并罚只测40 | 城镇有检查员，纯奶且非生产商，无混合销售。只问所需证类，41A整期五年与余额不并计，未解该条may与shall
theorem localDealer :
    townLicenses true true false 20 = (false,false) ∧ townLicenses true true false 21 = (true,false) ∧
    townLicenses true false false 20 = (false,true) ∧ townLicenses true false true 21 = (false,false) ∧
    saleFees true 10 = (true,false) ∧ saleFees false 2 = (true,true) ∧ saleFees true 11 = (false,false) ∧
    section42 1 300 0 = true ∧ section42 2 50 1 = true ∧ section42 2 50 0 = false := by decide
def security (own solvent order memberCoop : Bool) (quarts : Nat) :=
  memberCoop || (own && solvent && order && decide (quarts ≤ 100))
def receiptApplicant (waitMonths : Nat) (bond relief : Bool) :=
  decide (2 ≤ waitMonths) && (bond || relief)
--@ 30917 30921 | 受94A规管的首次收奶人迟申余额证满两月要求与担保独立，生产者收他人百夸脱须另经审查命令，限定社员合作社直接免担保 | 迟于三月一日，整月，其他条件满足。秉条文不虚设百夸脱的日或月分母，合作社经认定且本案只收有效约定成员奶，免担保不作普遍免证
theorem bondScreen :
    security true true false false 100 = false ∧ security true true true false 100 = true ∧
    security true true true false 101 = false ∧ security false false false true 200 = true ∧
    receiptApplicant 1 false true = false ∧ receiptApplicant 2 false true = true ∧
    receiptApplicant 2 false false = false := by decide
def bondBand (avg filed : Nat) := (10*filed == 11*avg,decide (4*filed ≤ 5*avg))
def reportExcess (first second bond : Nat) := decide (bond < first ∨ bond < second)
--@ 30917 30918 30920 | 担保基准取六个半月期的均值加一成，超保通知按半月而非整月。错误整月判与分期判差别充要条件，追加总额另受125%限 | 此处半月段为每月1至15及16至月末，前三整月每期值相同。基准比较只测试精确靶值不穷尽实质相当，已在收奶且同一担保额；通知为期末30日内书面
theorem payPeriods (v1 v2 bond : Nat) :
    (decide (bond < v1+v2) ≠ reportExcess v1 v2 bond ↔
      v1 ≤ bond ∧ v2 ≤ bond ∧ bond < v1+v2) ∧
    bondBand 100 110 = (true,true) ∧ bondBand 100 125 = (false,true) ∧
    bondBand 100 126 = (false,false) ∧ reportExcess 100 100 110 = false ∧ reportExcess 111 0 110 = true := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl⟩
  rw [ne_eq,Bool.eq_iff_iff]
  simp [reportExcess]
  omega
def arrears (days notice : Nat) (defaulted reason : Bool) :=
  (decide (days ≤ 90),decide (notice ≤ 30),defaulted && reason)
def releaseSum (recovered certified expenses : Nat) :=
  (min recovered certified,recovered - certified - expenses)
--@ 30919 30920 30918 | 逾期生产者自到期90日、超保经营者自期末30日书面告知；担保违约兼疑欠款须通知受影响者，回收款优先付认证请求后扣费退余 | 已分别触发两类报告，days及notice取各自钟。州库担保现金同计，仅总额，不推迟报失权、费先扣或不足按比例
theorem bondDistribution :
    arrears 90 31 true true = (true,false,true) ∧ arrears 91 30 true false = (false,true,false) ∧
    releaseSum 100 100 5 = (100,0) ∧ releaseSum 110 100 5 = (100,5) ∧ releaseSum 90 100 5 = (90,0) := by decide
def receiverAction (statement repeated missingSecurity heard oath : Bool) (days : Nat) :=
  (statement || repeated || missingSecurity) && heard && oath && decide (10 ≤ days)
def recordsPrivacy (licensee scope general relevant : Bool) :=
  (licensee && scope,general && !relevant)
--@ 30922 30923 30924 30925 | 一次不向生产者发数量单可成撤证依据，保存资料支要求持续，额外担保未交亦独立。撤证十日告知且宣誓听证。调查内一般业务不相关信息保密 | statement=漏发，repeated=持续不记，固定42F要求。其余理由均无，通知另足方式、时地，heard为给予机会。只问可进入撤证决定，另可驳回
theorem receiverRecords :
    receiverAction true false false true true 10 = true ∧ receiverAction false false false true true 10 = false ∧
    receiverAction false true false true true 9 = false ∧ receiverAction false false true true true 10 = true ∧
    recordsPrivacy true true true false = (true,true) ∧ recordsPrivacy false true true true = (false,false) := by decide
def violation42J (hours : Nat) (licensed excepted : Bool) :=
  if licensed || excepted then 0 else (hours/24)*50
--@ 30926 30917 30921 | 42A无证收奶连续每完整24小时最高五十，42E转引范围改变时比较效果 | 固定完整期、无零头，excepted为已决定本案落入42J转引，另测有免担保命令是否当然除罚两读，不将其当免证
theorem receiverFine :
    violation42J 48 false false = 100 ∧ violation42J 48 false true = 0 ∧
    violation42J 24 false false = 50 ∧ violation42J 24 true false = 0 := by decide
def feeBan (inspection supply asks takes : Bool) := inspection && supply && (asks || takes)
--@ 30929 30761 | 保护镇奶源的法定牲畜检查连索费也禁，不把交易器具最高成本收费类推过去 | 同人不同事项，保源限法定牲畜或场舍范围，第二支限交易检测器具核验
theorem scopeOfFees :
    feeBan true true true false = true ∧ feeBan false true true true = false ∧
    (fun (cost fee : Nat) => decide (fee ≤ cost)) 6 6 = true ∧
    (fun (cost fee : Nat) => decide (fee ≤ cost)) 6 7 = false := by decide
def bottleLabel (clean ownOnly priorWriting inspector registeredOffice clerkFee : Bool) :=
  clean && (ownOnly || (priorWriting && (if inspector then registeredOffice else clerkFee)))
def foreignUse (approved cleaning badReturned : Bool) := (!approved && !cleaning) || badReturned
--@ 30930 30932 | 其他人具名洁净奶器须事先书面许可并按当地有无检员分流登记，盛装与退还污器另审 | ownOnly含商号，clerkFee含登记缴费。另测非列举奶品物质是否获准或作清洁剂，退还仅限给生产者且有法定冒犯物
theorem dairyVessels :
    bottleLabel true false true true false true = false ∧ bottleLabel true false true false false true = true ∧
    bottleLabel false true true true true true = false ∧ foreignUse false true false = false ∧
    foreignUse false true true = true ∧ foreignUse false false false = true := by decide
def plantIssue (ready ordinance : Bool) (fee : Nat) :=
  ready && (if ordinance then decide (fee ≤ 40) else fee == 10)
def plantWork (construction plan preOpening licensed complied lapse : Bool) :=
  ((!construction || plan),(!construction || (plan && preOpening)) && licensed && complied,
   licensed && !complied,licensed && !complied && lapse)
--@ 30933 4331 4335 | 本州巴氏厂十元默认、地方改费至多四十，重大改造开工前批准和开业前检查不可互换；不合规须关，合理期未改才可另停证 | ready含申请现场检查及全部条件，固定一年许可。construction包括转建。complied以法定机关已认定的双重违规为反值。末两项分别义务和裁量
theorem plantWorkflow :
    plantIssue true false 10 = true ∧ plantIssue true true 40 = true ∧ plantIssue true true 41 = false ∧
    plantWork true true false true true false = (true,false,false,false) ∧
    plantWork true false true true true false = (false,false,false,false) ∧
    plantWork false false false true false false = (true,false,true,false) ∧
    plantWork false false false true false true = (true,false,true,true) := by decide
def mixAllowed (plant localLicense importedPermit : Bool) := plant && (localLicense || importedPermit)
def gradeA (pmo inspected approval permitted temp : Bool) := pmo && !inbound inspected approval permitted temp
--@ 30936 30933 30677 4334 30678 | 乳和奶油混售须在许可巴氏厂，州内48A与州外16K替代；州外A级成品只过PMO不能代进口许可 | 分开两项产品，本例仅普通入州销售，未用临证，不推§16H可免混配厂牌
theorem mixtureAndImport :
    mixAllowed true true false = true ∧ mixAllowed true false true = true ∧ mixAllowed false true true = false ∧
    gradeA true true true false false = false ∧ gradeA false true true true false = false ∧
    gradeA true true true true false = true := by decide
def institutionUse (certified cream reciprocal : Bool) (missing used : Nat) :=
  (certified || cream || reciprocal,certified || cream || decide (used ≤ missing))
--@ 30934 | 受州资助机构外州奶互惠采购与短缺使用分别限量，奶油及特证奶排除 | 首值限互惠采购专句或排除，次值仅短缺使用专句或排除。missing含同一期间标准不足量。不推互惠采购后当然禁止或允许使用
theorem reciprocalPurchase :
    institutionUse false false true 2 3 = (true,false) ∧ institutionUse false false false 2 2 = (false,true) ∧
    institutionUse true false false 0 3 = (true,true) := by decide
def assayAdmin (lab analyst : Bool) (annual submit forward : Nat) :=
  (lab && analyst,decide (2 ≤ annual),decide (submit ≤ 30),decide (forward ≤ 10))
--@ 4332 4333 | 强化奶行政验证分别查机构与个人核准、年度至少两次、异常获告三十日内重送及实验室自结果十日内呈报 | 固定已需补正，约半年间隔等另满足。只核手续，不评技术方法、实测结果及停证裁量
theorem certificationCycle :
    assayAdmin true false 2 30 10 = (false,true,true,true) ∧
    assayAdmin true true 1 31 10 = (true,false,false,true) ∧ assayAdmin true true 2 30 11 = (true,true,true,false) := by decide
def ims (requested standards listed removed : Bool) := (requested && standards && listed && !removed,removed)
--@ 4336 | 跨州A级发运的IMS自请、合标准、认证不可互代，主动退出也须及时书面告客户 | removed含主动和非主动，listed为原已认证，货品及其他条件足，非两年评级自动续证
theorem interstateList :
    ims true true true true = (false,true) ∧ ims true true false false = (false,false) ∧
    ims true true true false = (true,false) ∧ ims false true false false = (false,false) := by decide

def margLabel (meal pack english menu : Bool) (points : Nat) :=
  (meal || (pack && decide (20 ≤ points)),!meal || (english && menu && decide (24 ≤ points)))
def opened (label board asksButter : Bool) := !label || !board || asksButter
def stateFines (law fine : Nat) := if 55 ≤ law ∧ law ≤ 58 then fine else 0
--@ 30938 30945 30947 30954 | 随餐人造黄油免包装要求却须另作英文告知，二十点与二十四点分开；开盒陈列另要牌，索黄油即使标对仍不得替售。55与58罚金归州 | 两场景无交叠，meal指餐馆替代，menu含牌，pack为合法字样及位置，board是一英寸法定牌，末项为已收罚款归属，不含§51没收
theorem margarineSale :
    margLabel true false true true 20 = (true,false) ∧ margLabel true false true true 24 = (true,true) ∧
    margLabel false true false false 20 = (true,true) ∧ opened true true true = true ∧ opened true false false = true ∧
    stateFines 55 100 + stateFines 58 10 = 110 ∧ stateFines 51 100 = 0 := by decide
def cheeseMark (sub coag foreignFat : Bool) := sub && (!coag || foreignFat)
def packageForfeit (deface intent dairyWord animal butterWord : Bool) :=
  (deface && intent) || dairyWord || animal || (butterWord && intent)
def yellowBan (foreignFat yellow margarine : Bool) := foreignFat && yellow && !margarine
--@ 30940 30941 30944 | 仿乳酪非凝制或外脂任一触发，蓄意涂毁与人造黄油奶牛画、包装dairy及欺骗性文字广告门槛区分，黄仿黄油禁制造销售另排人造黄油 | 脂源排牛羊奶，行为人事实已定；分别固定仿乳酪、人造黄油、非奶脂黄色仿黄油州内销售。只作法条字面，广告争议和上位法另审
theorem imitationSales :
    cheeseMark true false false = true ∧ cheeseMark true true true = true ∧ cheeseMark false false true = false ∧
    packageForfeit true false false false true = false ∧ packageForfeit false false false true false = true ∧
    packageForfeit true true false false false = true ∧ yellowBan true true true = false ∧ yellowBan true true false = true := by decide
def wrapper (renewed words outside : Bool) (halfInches : Nat) :=
  words && outside && decide (1 ≤ halfInches) && renewed
def butter59 (prior fine jail : Nat) :=
  if prior = 0 then decide (25 ≤ fine ∧ fine ≤ 100 ∧ jail = 0)
  else if prior = 1 then decide (100 ≤ fine ∧ fine ≤ 300 ∧ jail = 0)
  else decide ((fine = 500 ∧ jail = 0) ∨ (fine = 0 ∧ 2 ≤ jail ∧ jail ≤ 3))
--@ 30948 | 翻新黄油分包零售须随交外标半英寸起，二犯至三百，三犯五百或监二至三月 | 已为翻新黄油，文字字体位置另足，整半英寸及美元整月，不合罚
theorem renewedButter :
    wrapper true true true 1 = true ∧ wrapper true true false 1 = false ∧
    butter59 1 300 0 = true ∧ butter59 2 500 0 = true ∧ butter59 2 500 2 = false ∧ butter59 2 0 2 = true := by decide
def complaints (evidence cause isPignored dessert section49 section55 : Bool) :=
  (evidence && cause && ((dessert && !isPignored) || section49 || section55),dessert || section49)
def obstruct60 (special prior : Bool) := if special then (if prior then 100 else 50) else 0
--@ 30950 30953 30910 | §60对65P(c)至(e)除外仅在投诉句，分析前留样覆盖更宽，55入投诉不入留样；妨碍该职责首犯50后100不落38 | 只取49、55及65G至S范围，留样限实际分析程序，举报证据及合理理由另查。0表示未走62，不排其他处罚
theorem complaintVsSeal :
    complaints true true true true false false = (false,true) ∧
    complaints true true false false false true = (true,false) ∧ complaints true false false false true false = (false,true) ∧
    obstruct60 true false = 50 ∧ obstruct60 true true = 100 ∧ obstruct60 false true = 0 := by decide
def compoundLard (pure family refined name : Bool) (height : Nat) :=
  !(pure || family || refined) && name && decide (5 ≤ height)
--@ 30951 | 混合猪油正面法定字样达半英寸仍不消解family等禁词 | 非纯猪脂，顶部或外侧清晰可见，十分之一英寸，禁词包括与其他词组合
theorem lardText :
    compoundLard false true false true 5 = false ∧ compoundLard false false false true 4 = false ∧
    compoundLard false false false true 5 = true := by decide
def cheeseOrigin (otherMilk commonwealth federal : Bool) :=
  otherMilk && !commonwealth && !federal
--@ 30952 | 羊奶酪标明奶源要求在无州命名字且无联邦标准指定名时保留 | 固定羊或山羊奶酪，联邦名称只作无州名的递补，非一般商品名足够
theorem namedCheese :
    cheeseOrigin true false true = false ∧ cheeseOrigin true true false = false ∧
    cheeseOrigin true false false = true := by decide

/- Frozen products and cold storage -/
def dessert (resembles usual alreadyNamed : Bool) := (resembles || usual) && !alreadyNamed
def iceMachine (onlyWater existing590 : Bool) := (onlyWater && !existing590,onlyWater && existing590)
def frozenLicense (inside privateOnly farmer own : Bool) :=
  let needed := !privateOnly && !(farmer && own)
  (needed && inside,needed && !inside)
--@ 30958 30959 4337 4338 | 仿冻品不依商品名，通常制冻方式亦可触发；州内制造走本地，外州在麻销售走州，农户自产奶及家庭专用例外。仅非乳零售机已有590证免另证 | 私用限明列主体用途，农户限定自制出售奶品全自有牛。机器为单测500.080替代路径，非自动排除法定其他要求
theorem dessertRoutes :
    dessert false true false = true ∧ dessert true true true = false ∧
    frozenLicense true false true false = (true,false) ∧ frozenLicense true false true true = (false,false) ∧
    frozenLicense false false false false = (false,true) ∧ frozenLicense true true false false = (false,false) ∧
    iceMachine true true = (false,true) ∧ iceMachine true false = (true,false) := by decide
def inspectDessert (requested sanitary trueForm trueBrand : Bool) :=
  (requested,requested && sanitary && trueForm && trueBrand)
def outPlant (ownPermit record otherPlant : Bool) := ownPermit && record && !otherPlant
--@ 30959 30960 30970 4338 | 外州设施许可仅及一厂，申请附外州凭证，州请当地查则须查；检查合格仍不能越虚假广告核发 | 首值法定查验请求，次值只问转报后是否通过核发门槛，非本地核发外州许可。record为州外证明已提交，拒发亦不退费
theorem dessertInspection :
    inspectDessert true true true false = (true,false) ∧ inspectDessert true true true true = (true,true) ∧
    outPlant true true true = false ∧ outPlant true false false = false ∧ outPlant true true false = true := by decide
def frozenAction (state permit grounds heard : Bool) :=
  (grounds && heard && (state == permit),grounds && heard && (state || !permit))
def petition (days : Nat) (gross bad : Bool) := (decide (days ≤ 15),gross || bad)
--@ 30961 30962 | 州可暂停本地冻品证但普通撤销归发证地；外州许可停撤归州。决定录入后十五日复审，费用例外须严重过失或恶意 | 发证地或州普通程序，heard含告知听证，grounds限依赖假陈述等，排紧急。只看§65K自己的法律错误申请期限，不以c.249一般期限替代。费用仅去障
theorem dessertReview :
    frozenAction true false true true = (false,true) ∧ frozenAction false false true true = (true,true) ∧
    frozenAction false true true true = (false,false) ∧ frozenAction true true true false = (false,false) ∧
    petition 15 false false = (true,false) ∧ petition 16 true false = (false,true) ∧ petition 14 false true = (true,true) := by decide
def iceMilk (requestedCream : Bool) (font next : Nat) := !requestedCream && decide (8 ≤ font ∧ next < font)
def sale65 (cross badThen badNow harmful unfit identity : Bool) :=
  let unhygienic := badThen || badNow
  (!cross && unhygienic,!cross && (unhygienic || harmful || unfit || !identity))
--@ 30963 30965 30966 30972 | Ice Milk八点且严格最大仍不能替售，制造或销售阶段任一不洁可同时落N与O，纯不符U身份规章独落O。州际行进排L至S | 本地售Ice Milk既有合法醒目英文包裹。其余为独立售卖事实，harmful已判有害，不含无害非欺诈色剂。cross是正在州际贸易，非仅外州生产
theorem frozenLabels :
    iceMilk false 8 8 = false ∧ iceMilk false 8 7 = true ∧ iceMilk true 9 8 = false ∧
    sale65 false true false false false true = (true,true) ∧
    sale65 false false false false false false = (false,true) ∧
    sale65 true false true true true false = (false,false) := by decide
def pasteur (ingredients mix : Bool) := (ingredients || mix,ingredients)
def compliance65 (own madeOther writing markAuthority : Bool) :=
  (own || writing,!madeOther,own || markAuthority)
--@ 30964 4338 | 冻甜品全混合审查与每种乳基原料审查分歧恰为仅混合达标 | 州内非州际，§65M按两个选择读，500.081(C)(2)取进入配方原料独立合规读；不推技术可行、冲突或执法结论
theorem dessertReading (inputs mix : Bool) :
    ((pasteur inputs mix).1 ≠ (pasteur inputs mix).2 ↔ mix = true ∧ inputs = false) := by decide +revert
--@ 30967 30950 | 冻柜所有人书面同意可过(c)不解(d)异厂占用，去标另需授权；(c)至(e)不在§60强制投诉句 | 非州际、单一权属，固定使用、放入及去标三行为，另测纯(c)至(e)投诉，其他执法不排
theorem cabinetConsent :
    compliance65 false true true false = (true,false,false) ∧ compliance65 false false true true = (true,true,true) ∧
    complaints true true true true false false = (false,true) := by decide
def frozenRules (inquiry heard stateConsistent legal federal : Bool) :=
  (inquiry && heard,stateConsistent && legal,federal)
def dietRules (diet : Bool) := (true,!diet)
--@ 30968 30971 30972 | 补充冻品规章须调查公听，地方不得冲突，身份标签联邦约束。饮食型专句身份强制而制造销售另为裁量，对照一般条 | 三值限§65Q程序及地方相容、§65U身份标签约束。dietRules第二值只看各专句是否明确要求另立制造销售规则，不认定一般义务被排除
theorem productStandards :
    frozenRules true false true true true = (false,true,true) ∧ frozenRules true true false true false = (true,false,false) ∧
    dietRules true = (true,false) ∧ dietRules false = (true,true) := by decide
def frozenPenalty (again : Bool) (fine months : Nat) :=
  let ok := if again then decide (50 ≤ fine ∧ fine ≤ 1000) else decide (15 ≤ fine ∧ fine ≤ 500)
  (ok && months == 0) || (decide (1 ≤ months ∧ months ≤ 6) && (fine == 0 || (again && ok)))
--@ 30969 30963 | 非州际违反G至Q所及条款初犯择罚，后犯可并罚但罚金起点升至50 | 固定州内销售违反L，整月，不把R扩大到所有U单独规定
theorem frozenSanctions :
    frozenPenalty false 15 0 = true ∧ frozenPenalty true 15 0 = false ∧
    frozenPenalty false 500 1 = false ∧ frozenPenalty true 1000 6 = true ∧ frozenPenalty true 0 7 = false := by decide
def exemptionPlan (needs explains injustice purpose : Bool) :=
  (needs,needs && explains,injustice && purpose)
def recording (date days : Nat) := decide (date ≤ 20030926 ∨ 7 ≤ days)
--@ 4338 4358 | 超一生产日申请须说明防护，显失公正与宗旨相符才具裁量变更条件；罐启用2003年9月26日之后须七日记录器 | .081(F)两独立场景。无既准例外，公正由部门认定，日期合法YYYYMMDD，不推已批准或全豁免
theorem plantVariance :
    exemptionPlan true true false true = (true,true,false) ∧ exemptionPlan true false true true = (true,false,true) ∧
    recording 20030926 0 = true ∧ recording 20030927 6 = false ∧ recording 20030927 7 = true := by decide
def noticeThreshold (old : Bool) (recent : Nat) :=
  (decide (2 ≤ recent),decide (3 ≤ recent + (if old then 1 else 0)))
def orderSummary (danger written posted : Bool) := (danger,danger && written && posted)
--@ 4339 4353 | 同标准最近四次至少两项超限触发书面通知，五中三暂停强于前者，恰通知单过为最早合规且后四二次。紧急权限与张贴生效分列 | .082(D)仅处理已定违法的不同生产日、排无菌特项；只问阈，不当作自动生效，.207(B)另测机关已认定危险、即时书面及授权张贴，不解决与§65J的位阶
theorem rollingDecision (old : Bool) (recent : Nat) (bounded : recent ≤ 4) :
    (((noticeThreshold old recent).2 = true → (noticeThreshold old recent).1 = true) ∧
      (noticeThreshold old recent = (true,false) ↔ old = false ∧ recent = 2)) ∧
    orderSummary true true false = (true,false) ∧ orderSummary true true true = (true,true) := by
  cases old <;> simp [noticeThreshold,orderSummary] <;> omega
def butterFat (pct : Nat) := decide (80 ≤ pct)
--@ 4340 | 表一C黄油与打发黄油脂肪门槛八十整可过 | 仅已核C第一行百分数，不重构其余折行错位表格，不推全项合格
theorem butterMinimum : butterFat 79 = false ∧ butterFat 80 = true := by decide

def locker (feet : Nat) (individual owned familyUse : Bool) :=
  decide (feet ≤ 25) && individual && owned && familyUse
def storageGates (limited : Bool) (day months : Nat) (extension marked : Bool) :=
  (limited || decide (day ≤ 15),limited || decide (months ≤ 12) || extension,limited || marked)
--@ 30973 30974 30979 30980 | 单独自有家庭食品柜至25立方英尺免报告及70、71。本月十五日、十二日历月、原入库日标示三门槛不同，获准延长只解第二项 | 非鱼、曾外地贮存，day是提交当月填足两量的日期，extension专批有效，不免仓库牌照。柜专供个人使用，家庭含本人
theorem lockers (size : Nat) :
    (storageGates (locker size true true true) 16 13 false false = (true,true,true) ↔ size ≤ 25) ∧
    storageGates false 15 12 false true = (true,true,true) ∧
    storageGates false 16 13 true false = (false,true,false) ∧ locker 25 true false true = false := by
  simp [storageGates,locker]
def coldReview (state reasonable inspection offending delayed : Bool) :=
  (true,state,reasonable && inspection,offending,offending && delayed)
--@ 30973 30975 30976 30974 | 例外柜不切断仓检。本地与州均有检查职责，州监督，合理时间法定目的须准入；发现不洁部位须闭，合理期未改才可停牌 | 首三值对属地检查机关；末两值始终由州依法认定，闭仅至恢复，非当然全仓
theorem warehousePowers :
    coldReview false true true true false = (true,false,true,true,false) ∧
    coldReview true false true true true = (true,true,false,true,true) ∧
    coldReview true true false false false = (true,true,false,false,false) := by decide
def warehouseTransfer (released transfer evasion sale original : Bool) :=
  ((!released || (transfer && !evasion)),!sale || original)
--@ 30977 | 上市释放后回库与非规避仓间转库区分，另有转让即使未上市也须事先告知原始日期 | 固定卫生合格，首值仅回库句，第二值限另行库内易主且不适用转库例外，不假设卸货即上市
theorem warehouseTransfers :
    warehouseTransfer true false false false false = (false,true) ∧
    warehouseTransfer false false false true false = (true,false) ∧
    warehouseTransfer true true false false false = (true,true) ∧ warehouseTransfer true true true false false = (false,true) := by decide
def coldEgg (delivery gothic : Bool) (tenths : Nat) :=
  decide (10 ≤ tenths) || (delivery && gothic && decide (5 ≤ tenths))
def storageEggs (eggNotice fresh : Bool) := eggNotice && !fresh
--@ 30981 31017 | 冷藏蛋专牌优先一般告示，但不得冒鲜；零售交付容器紧缩例外仅不限缩黑体半英寸起 | 普通销售展示限一英寸，十分之一英寸，专用文字和核定方式、位置已足，排§78情形，fresh指虚称鲜品
theorem storageSigns :
    coldEgg true true 5 = true ∧ coldEgg true false 5 = false ∧ coldEgg false true 5 = false ∧
    coldEgg false false 10 = true ∧ storageEggs true true = false ∧ storageEggs true false = true := by decide
def coldPenalty (transport : Bool) (amount jail : Nat) :=
  if transport then decide (100 ≤ amount ∧ amount ≤ 500 ∧ jail = 0)
  else decide (amount ≤ 500 ∧ jail ≤ 1 ∧ 0 < amount+jail)
def nonfoodEgg (denatured marked : Bool) := denatured && marked
--@ 31018 30982 30983 | 非食用罐装破蛋入冷库变性与标示并要，§92后犯与商业冻运后犯虽同顶五百却有最低额及监禁区别，零售商直送排73A | 已分别定违反，按美元整月，冻运指州内经营且非直送，§73仅及66至72和92
theorem coldEnforcement :
    nonfoodEgg true false = false ∧ nonfoodEgg true true = true ∧
    coldPenalty false 50 1 = true ∧ coldPenalty true 50 0 = false ∧ coldPenalty true 500 0 = true ∧
    (fun (trade retailDelivery : Bool) => trade && !retailDelivery) true true = false := by decide

def fishDuties (fin frozen wasFrozen importSword iced : Bool) :=
  (fin,!wasFrozen || frozen,!importSword || iced)
--@ 30987 30989 30990 30995 | 广义鱼中鲜鱼分级仅鳍鱼；曾冻销售须按冻品，鲜剑鱼进口另有冰装条件 | 第一值限鲜品待售分级范围，二三值分别看§77C与D。鲜剑鱼限进口销售且冰装符合目的，不由77A窄义限缩77C
theorem nameAndGrade :
    fishDuties false false true false false = (false,false,true) ∧
    fishDuties true false false true false = (true,true,false) ∧ fishDuties true false false true true = (true,true,true) := by decide
def fishDate (bulk originallyStored fromAbroad : Bool) (months : Nat) :=
  (!bulk,bulk,originallyStored && fromAbroad && decide (6 < months))
--@ 30988 30991 30980 | 非私营专用冻厂鱼入库按容器标日、散存出库标收货年月，外来曾冻超六月另入库标原日 | fromAbroad含外州，固定先前在麻州冷藏、外运再接收，§71首句非鱼门槛不代鱼专条，不解§71第二句跨境曾存情形
theorem fishDating :
    fishDate true true true 6 = (false,true,false) ∧ fishDate true true true 7 = (false,true,true) ∧
    fishDate false false true 8 = (true,false,false) := by decide
def saleWeight (soft oyster wholesale shellHard packageOK : Bool) :=
  (!(wholesale && (soft || oyster)),!wholesale && !(soft || oyster) && !packageOK,shellHard)
--@ 30992 30995 31006 31020 30694 | 批发软壳蛤牡蛎不受77F，零售仍须按重；§92B不另要求该两种当场称。带壳硬蛤另受88B，包装只改称重时点 | 取互斥品类，shellHard也可用去壳扇贝。packageOK含§181数量标明，不从免现场称推出免按重量
theorem fishSale :
    saleWeight true false true false false = (false,false,false) ∧ saleWeight false true false false false = (true,false,false) ∧
    saleWeight false false false true true = (true,false,true) ∧ saleWeight false false false true false = (true,true,true) := by decide
def deadLobster (dead certified number name date : Bool) :=
  (dead && !certified,!certified || ((number || name) && date))
def canned (preserved impermeable irreversible health : Bool) := preserved && impermeable && irreversible && health
def unbroken (original proper : Bool) := original && proper
--@ 30993 30994 30995 | 食用死亡龙虾特许加工例外与容器编号或名称加日期分开，去壳罐品例外须定义并经认证，转售免许可另限原封和许可号 | 仅美洲龙虾，dead取生死或死后煮，certified含合法加工。preserved限列举方式，health含当地证明及州长官满意，销售与转售分开，排餐馆等其他例外
theorem lobsterLabels :
    deadLobster true true false true true = (false,true) ∧ deadLobster true true true true false = (false,false) ∧
    deadLobster true false false false false = (true,true) ∧ canned true true false true = false ∧
    canned true true true true = true ∧ unbroken true false = false ∧ unbroken true true = true := by decide
def bait (barrel clams brine : Nat) :=
  (decide (28 ≤ barrel ∧ barrel ≤ 29 ∧ clams = 26 ∧ brine ≤ 3),decide (clams ≠ 26))
--@ 31001 30682 | 蛤饵桶按28至29加仑专项不套一般31.5；量争议测量费由卖方负担只看蛤量，桶本身不符不等于蛤量不足 | 固定已依请求测量，第二值包含重装桶费，按正文非26处理，给例仅短或足
theorem baitQuantity :
    bait 29 26 3 = (true,false) ∧ bait 29 25 3 = (false,true) ∧ bait 30 26 2 = (false,false) ∧
    (decide (29*2 = 63)) = false := by decide
def landing (signed crew : Nat) (other : Bool) := other || decide (crew < signed*2)
def seafoodFees (quintals : Nat) := (max 100 (20*(quintals/10)),2*(quintals/10))
def deputyRecord (reports day boat client : Bool) := reports && day && boat && client
--@ 31000 31002 31003 31004 | 落岸船员严格多数或其他列举者单请即须公秤，副秤报重及日期船名对象，百磅公担换千磅主费一美元下限不及副秤上缴 | 仅整十公担，单位美分，申请人负担主费，副秤实秤，其他请求限买卖方船长代理
theorem landingFees :
    landing 5 10 false = false ∧ landing 6 10 false = true ∧ landing 0 10 true = true ∧
    seafoodFees 10 = (100,2) ∧ seafoodFees 50 = (100,10) ∧ seafoodFees 60 = (120,12) ∧
    deputyRecord true true false true = false ∧ deputyRecord true true true true = true := by decide
def fishEnforce (federal otherState unfit : Bool) (proceeds costs : Nat) :=
  (federal && otherState,unfit,if unfit then proceeds-costs else 0)
--@ 31007 31008 | 商业鱼品卫生规章联邦与外州标准同时满足，检查认定不可食后须扣押销毁或非食处置，净款归主 | 前项只核两项相容条件，后两项限实际检查且非食处置有款，不推每案有款，不叠加他条处罚
theorem catchInspection :
    fishEnforce true false true 60 10 = (false,true,50) ∧ fishEnforce true true true 50 50 = (true,true,0) ∧
    fishEnforce true true false 0 0 = (true,false,0) := by decide

/- §99A. Exact rectangular interior hypothesis, no inserts and zero rounding.
   Sides in sixteenths of an inch, volume in 1/(100·16³) in³.
   The statute supplies dimensions, not a geometrical assumption. -/
inductive Produce where | full | half | tomato deriving DecidableEq
open Produce
def measureBox : Produce → Nat × Nat × Nat
  | full => (280,280,113)
  | half => (198,198,113)
  | tomato => (280,136,116)
def stated : Produce → Nat
  | full => 215042 * 4096
  | half => 107521 * 4096
  | tomato => 107843 * 4096
def rectangular (size : Nat × Nat × Nat) := size.1 * size.2.1 * size.2.2 * 100
def surplus : Produce → Nat
  | full => 5107968
  | half => 2599184
  | tomato => 3072
--@ 31026 | 整箱、半箱、番茄箱三组标称内尺寸按无阻挡长方体计算均严格大于所列容积，等值读无解，下限读三者有解 | 只对指定三种标准物件及两项规格，假设精确等值、无舍入及其他特规。非长方内腔、容量下限、名义尺寸、容差均可改结论，不推现行法冲突
theorem rectangularTension (k : Produce) :
    (¬ ∃ size, size = measureBox k ∧ rectangular size = stated k) ∧
    (∃ size, size = measureBox k ∧ stated k ≤ rectangular size) ∧
    rectangular (measureBox k) = stated k + surplus k ∧ 0 < surplus k := by
  have h : rectangular (measureBox k) = stated k + surplus k ∧ 0 < surplus k := by cases k <;> decide
  refine ⟨?_,⟨measureBox k,rfl,by omega⟩,h⟩
  rintro ⟨_,rfl,he⟩
  omega
def nearVolume (kind : Produce) (interior allowance : Nat) :=
  interior ≤ stated kind + allowance ∧ stated kind ≤ interior + allowance
--@ 31026 | 给定足尺寸时任意内凸占积及对称容差能恢复可满足性恰在占积落在差量的容差带；零占积三型号共同最小容差取整箱差 | 单位1/409600立方英寸，凸起只作有效容积扣除的抽象参数，不推制造可行或法规认可，容差系假设
theorem reliefBand (kind : Produce) (lost tol : Nat) (valid : lost ≤ rectangular (measureBox kind)) :
    (nearVolume kind (rectangular (measureBox kind)-lost) tol ↔
        lost ≤ surplus kind + tol ∧ surplus kind ≤ lost + tol) ∧
    ((∀ k, nearVolume k (rectangular (measureBox k)) tol) ↔ 5107968 ≤ tol) := by
  constructor
  · have h := (rectangularTension kind).2.2.1
    unfold nearVolume
    omega
  · constructor
    · intro h
      have j := (h full).1
      change 885920000 ≤ 880812032 + tol at j
      omega
    · intro h k
      cases k <;> simp [nearVolume,rectangular,stated,measureBox] <;> omega
def hundredth (raw : Nat) := raw / 4096
def nearestHundredth (raw : Nat) := (raw+2048)/4096
def standardMark (kind : Produce) (represented allSpecs : Bool) :=
  (kind != tomato) && represented && !allSpecs
--@ 31026 | 番茄箱仅截尾到百分位吻合，四舍五入仍相差百分之一；整半箱两取整均过大，明示罚则须整半箱标称且不合一项 | 只测假设数值规则，不声称有法定舍入方式。allSpecs含相应木板厚度及标记，罚则仅本句，批发农品明确自称标准，番茄仅称lug
theorem roundingPolicy :
    hundredth (rectangular (measureBox tomato)) = 107843 ∧
    nearestHundredth (rectangular (measureBox tomato)) = 107844 ∧
    hundredth (rectangular (measureBox full)) = 216289 ∧
    nearestHundredth (rectangular (measureBox full)) = 216289 ∧
    hundredth (rectangular (measureBox half)) = 108155 ∧
    nearestHundredth (rectangular (measureBox half)) = 108156 ∧
    standardMark tomato true false = false ∧ standardMark full false false = false ∧
    standardMark half true false = true := by decide
def produceRetail (law original net byBunch apple weight count : Bool) :=
  (law && original && net) || byBunch || apple || weight || count
def nativeWord (used stateAfter : Bool) := !used || stateAfter
--@ 31022 31027 | 州标容器须未重包且净量明示才可不按重量或个数售，另有惯例成束与依法重包苹果。容器印native还须紧随生长州 | 零售果蔬，不属98、99、c.99，law限州或联邦规定尺寸或容量容器。native独立审，排广告其他内容
theorem produceContainer :
    produceRetail true false true false false false false = false ∧ produceRetail true true true false false false false = true ∧
    produceRetail true false false false true false false = true ∧ nativeWord true false = false ∧ nativeWord true true = true := by decide
def berries (halfPints : Nat) (level complaint shortage : Bool) :=
  ((decide (4 < halfPints ∨ halfPints = 4 ∨ halfPints = 2 ∨ halfPints = 1) && level),complaint,shortage)
--@ 31024 31025 | 草莓一夸脱内干量三规格加平量，超出只移去本条容量限制。投诉必测，实测短量须扣告 | 半品脱为单位，非蔓越莓，后两值限该条适格小篮查验及结果，超规格例不推免其他秤检
theorem berryQuantities :
    berries 3 true true true = (false,true,true) ∧ berries 2 false false false = (false,false,false) ∧
    berries 4 true false false = (true,false,false) ∧ (berries 5 true false false).1 = true := by decide

def eggBusiness (people : Nat) (filed heard violation : Bool) :=
  (filed && decide (5000 < people),heard && violation)
def canningSentence (dollars months : Nat) :=
  decide ((dollars = 0 ∨ (10 ≤ dollars ∧ dollars ≤ 100)) ∧ months ≤ 3 ∧ 0 < dollars + months)
--@ 31009 31011 | 蛋品破罐兼营场镇人口须超五千才有卫生局办证路径，违规撤销须通知听证，无牌罚监可并用 | 限卫生局渠道，filed为全套宣誓申请，另有市议员等路径，heard含告知，不把89的and与90的or视同
theorem eggsPermit :
    eggBusiness 5000 true true true = (false,true) ∧ eggBusiness 5001 true false true = (true,false) ∧
    canningSentence 10 3 = true ∧ canningSentence 9 1 = false ∧ canningSentence 0 3 = true := by decide
def eggFresh (first second : Nat) := decide (first ≤ 2 ∧ second ≤ 2)
def eggGradeAd (priced grade sizeNotice sorted : Bool) :=
  !priced || (grade && (sizeNotice || sorted))
def standardGrade (notified heard : Bool) := notified && heard
--@ 31012 31013 31014 31015 | 两打零售鲜蛋每打最多两枚合许可偏差，按总四枚审核误放的全部情形。报价格须等级兼规格或适格未分装提示，改等级另须公开听证 | 固定两整打非冷藏，有差异枚仍在允许类别内；非批发10%及附加容差。sorted为普通分级且已列尺寸，sizeNotice指未按大小分拣并在包装及广告均明列。通知足要素
theorem twoDozen (a b : Nat) :
    (decide (a+b ≤ 4) ≠ eggFresh a b ↔ a+b ≤ 4 ∧ (2 < a ∨ 2 < b)) ∧
    eggFresh 3 1 = false ∧ eggFresh 2 2 = true ∧
    eggGradeAd true false true false = false ∧ eggGradeAd true true true false = true ∧
    standardGrade true false = false ∧ standardGrade true true = true := by
  refine ⟨?_,rfl,rfl,rfl,rfl,rfl,rfl⟩
  rw [ne_eq,Bool.eq_iff_iff]
  simp [eggFresh]
  omega
def eggOffence (misbrand transferred sizeBlocked gradeBlocked : Bool) (amount : Nat) :=
  (misbrand && transferred,sizeBlocked && decide (0 < amount ∧ amount ≤ 50),gradeBlocked && decide (10 ≤ amount ∧ amount ≤ 100))
--@ 31013 31015 31016 | 误标加流转与阻碍独立，干扰尺寸执法最高50，干扰等级执法10至100 | 限相同假设金额的两种不同履职内容，不叠加定罚
theorem eggEnforcement :
    eggOffence true false true true 9 = (false,true,false) ∧ eggOffence true true true true 51 = (true,false,true) ∧
    eggOffence false true true true 50 = (false,true,true) := by decide
def decay (parts food : Bool) (fine months : Nat) :=
  (parts && food,decide ((fine = 0 ∨ (10 ≤ fine ∧ fine ≤ 1000)) ∧ (months = 0 ∨ 3 ≤ months) ∧ 0 < fine+months))
--@ 31019 31018 | 混坏蛋部分的冻块食用销售与非食持有分流，罚监可以兼用且监禁为至少三月；非食入库仍可能另须破蛋处置 | 仅销售持有支，排食品厂交付等，处罚门槛不推无监禁上限，非食另限破蛋罐装
theorem brokenEggs :
    decay true true 10 3 = (true,true) ∧ decay true true 10 2 = (true,false) ∧
    (decay true false 0 0).1 = false ∧ nonfoodEgg false true = false := by decide

/- Bakeries -/
def shippingBox (owned extraShared dealerEmployee : Bool) :=
  (!(owned && extraShared),!extraShared && dealerEmployee)
def staleReturn (waste packageSealed wrapper exception : Bool) :=
  exception || (packageSealed && !wrapper && !waste)
--@ 30725 30842 | 面包运输筐归经营者时禁运其他品，永久收存箱不因非经营者所有解除禁混和限人取放 | 固定洁净卫生，extraShared为另装其他物，第二种限实际取放，dealerEmployee含面包师或经销人员，不从其身份免混装
theorem bakeryBoxes :
    shippingBox false true true = (true,false) ∧ shippingBox true true true = (false,false) ∧
    shippingBox true false false = (true,false) ∧ shippingBox true false true = (true,true) := by decide
--@ 30939 30949 | 原厂完好长期包装与面包纸包退换不同，防浪费必要范围保留，未售积存须规则豁免才走独立路径 | 原厂密封满足全部防护；仅§5退换禁令，exception限§6已颁适用规则，不等同经营者认为应豁免
theorem bakeryReturns :
    staleReturn false true false false = true ∧ staleReturn false true true false = false ∧
    staleReturn true true false false = false ∧ staleReturn false false false true = true := by decide
def printedLoaf (quarterInches : Nat) (identity : Bool) :=
  identity && decide (6 ≤ quarterInches ∧ quarterInches ≤ 7)
def ingredient (spoiled reduced discloses onLabel : Bool) :=
  !spoiled && (!reduced || (discloses && onLabel))
def unitSize (ounces : Nat) (fancy stated : Bool) :=
  stated || (fancy && decide (ounces < 4)) || decide (ounces = 24 ∨ ounces % 16 = 0)
--@ 30912 30978 30998 | 减营养成分的散售整条面包须在法定尺寸标签披露，不能挽救变质。重量规格一磅倍数或一磅半，合标与不足四盎司花式另免 | 标签一边1英寸，另边四分之一英寸单位，identity含制造商姓名地址、净重及其他有效要件。取正整数标称重，不涉面包卷与平均容差
theorem unwrapped :
    printedLoaf 6 true = true ∧ printedLoaf 8 true = false ∧
    ingredient true true true true = false ∧ ingredient false true true false = false ∧
    unitSize 3 true false = true ∧ unitSize 4 true false = false ∧ unitSize 24 false false = true ∧
    unitSize 18 false (printedLoaf 7 true) = true := by decide
def loafTest (available samples lbs missing : Nat) :=
  (decide (samples ≤ available ∧ 6 ≤ samples ∧ (12 ≤ available → 12 ≤ samples)),decide (missing ≤ lbs))
def bakerAppeal (notice filed reviewed : Bool) (days : Nat) :=
  notice && (!(filed && decide (days ≤ 5)) || reviewed)
--@ 30978 31010 | 有十二条即至少测十二，少时至少六，容差上限每磅一盎司；地方听取后五日内书面上诉阻起诉至审查 | 计时取法定窗口内，missing为平均亏盎司，lbs为标称磅，未超容差上限不等于实际合格。起诉只看地方官程序障碍，未讨论期满前抢诉
theorem breadSamples :
    loafTest 11 6 2 2 = (true,true) ∧ loafTest 12 6 2 1 = (false,true) ∧ loafTest 12 12 2 3 = (true,false) ∧
    bakerAppeal true true false 5 = false ∧ bakerAppeal true true true 5 = true ∧ bakerAppeal true true false 6 = true := by decide
def flourRooms (required floors whitewash sleepSeparate : Bool) (gap days : Nat) :=
  ((!required || (floors && whitewash && decide (gap ≤ 3))),sleepSeparate,decide (days ≤ 60))
def posting9 (rules sections : Bool) := rules && sections
def bakerySecond (fine jailDays : Nat) :=
  decide ((50 ≤ fine ∧ fine ≤ 100 ∧ jailDays = 0) ∨ (fine = 0 ∧ 1 ≤ jailDays ∧ jailDays ≤ 10))
--@ 31028 31029 31030 31031 31032 | 受命厂房须两类地板及三月内粉刷，员工寝处分开。改造书面送达六十日另计，追加规则与9A至E同贴，二犯择罚 | 固定卫生局已同时提出要求，地板含两层，另足墙家具标准。有效送达，规则已合法出台，未履行落9E范围，张贴不贴本身不直接定经营者罪
theorem bakeryRoom :
    flourRooms true true true false 3 60 = (true,false,true) ∧ flourRooms true true true true 4 61 = (false,true,false) ∧
    posting9 true false = false ∧ posting9 true true = true ∧ bakerySecond 50 1 = false ∧ bakerySecond 0 10 = true := by decide
def sanitaryStore (salesOnly direct separate washed lounge : Bool) :=
  ((salesOnly || (!direct && separate && washed)),!lounge)
def inspection (found written reasonable hears : Bool) := !found || (written && reasonable && hears)
def newBakery (salesOnly plans equipment pass : Bool) :=
  (salesOnly || (plans && equipment && pass),!salesOnly && !pass)
--@ 31033 31034 31035 31036 31037 31038 31040 | 纯零售排G H J M不排I禁坐设备。制售店厕不得直通、更衣隔离与手臂清洗并需，查得后书面合理整改听取；新店图纸设备先批仍须合规 | direct指厕直通作业间，washed含厕后冲洗，found限依法检查所列违反。新店第二值为确定不符故须拒证，复审可走部门或法院，不把售卖排除当全证照豁免
theorem bakeShop :
    sanitaryStore true true false false true = (true,false) ∧ sanitaryStore false true true true false = (false,true) ∧
    sanitaryStore false false true true false = (true,true) ∧ inspection true true true false = false ∧
    inspection true true true true = true ∧ newBakery true false false false = (true,false) ∧
    newBakery false true true false = (false,true) ∧ newBakery false true true true = (true,false) := by decide

/- Meat, ice, vinegar, food remedies -/
def poultry (outside usda : Bool) := outside && !usda
def humaneScope (business bird ritual pain humane excluded : Bool) :=
  business && !bird && !ritual && (pain || !humane || excluded)
def animalFine (money days : Nat) := decide (money ≤ 500 ∧ days ≤ 60 ∧ 0 < money + days)
--@ 30616 30617 30618 30619 30620 30621 | 家禽不进139C牲畜定义但州外成禽另受美农部检查门槛，合格宗教仪式及准备排C至E，非豁免者仍分疼痛及法定排除，D或E违规可并罚 | 仅经认定法定主体和仪式，excluded为139E明排，不模拟操作。首值为拟售州外宰后家禽视为不可食事由，罚监整美元天
theorem animalScope :
    poultry true false = true ∧ poultry true true = false ∧
    humaneScope true true false true false true = false ∧ humaneScope true false true true false true = false ∧
    humaneScope true false false false true true = true ∧ humaneScope true false false true true false = true ∧
    animalFine 500 60 = true ∧ animalFine 500 61 = false := by decide
def cattleFee (n certs : Nat) :=
  40*min n 5 + 30*min (n-5) 5 + 20*min (n-10) 10 + 10*(n-20) + 25*certs
def cattlePost (convenient dealer sworn : Bool) := convenient && !dealer && sworn
--@ 30628 30629 | 牛秤员方便且非商并宣誓，默认20头后边际五美分，分证每多一张加十二点五美分 | 指定销售镇，未地方改费，卖方请求分证且负担，计算单位半美分
theorem beefWeights (n j : Nat) (many : 20 ≤ n) :
    cattleFee (n+1) (j+1) = cattleFee n j + 35 ∧
    cattleFee 5 1 = 225 ∧ cattleFee 10 1 = 375 ∧ cattleFee 20 1 = 575 ∧
    cattlePost true true true = false ∧ cattlePost true false true = true := by
  simp [cattleFee,cattlePost]
  omega
def sausageBan (flour veg : Nat) (asVeg distinctName other : Bool) :=
  other || (decide (2 < flour) && !(asVeg && distinctName && decide (20 ≤ veg)))
def separateLabel (fresh casing label : Bool) (thousandths pt : Nat) :=
  fresh && casing && label && decide (thousandths ≤ 1 ∧ 8 ≤ pt)
--@ 30630 30631 30632 30649 | 售香肠粉超2%与具独名蔬菜制品至少20%交叉，其他掺假不获救。鲜牛肉肠另有0.1%及八点外标签门槛 | 前例粉与蔬菜量按整百分比，分开测试有规定添加物的后例，按千分比法定折算，特例仅相应处罚条，不推全项合格
theorem sausageLabels :
    sausageBan 2 0 false false false = false ∧ sausageBan 3 19 true true false = true ∧
    sausageBan 3 20 true true false = false ∧ sausageBan 3 20 true false false = true ∧
    sausageBan 3 20 true true true = true ∧ separateLabel true true true 1 8 = true ∧
    separateLabel true true true 1 7 = false ∧ separateLabel true true true 2 8 = false := by decide
def localRule (weeks gap : Nat) (hearing appealed further approved : Bool) :=
  decide (2 ≤ weeks ∧ 14 ≤ gap) && hearing && (!appealed || further) && approved
def saleOffences (broken approved noticeDue notified interference hid purpose : Bool) :=
  (broken && approved,noticeDue && !notified,interference || (hid && purpose))
--@ 30635 30638 30639 | 地方售食规则首次公告距听证至少14天、连两周，有异议另须州公听。违反获批规则与漏动物主管通报、妨碍及目的性藏匿分轨 | 公告均具要件，异议限适格者实际提出，further含同样公告。noticeDue限传染原因扣判，漏报转129章，不推本条百元。藏匿限§146及所列检查
theorem inspectionAuthority :
    localRule 2 14 true true false true = false ∧ localRule 2 13 true false false true = false ∧
    localRule 2 14 true true true true = true ∧
    saleOffences true false true false false true false = (false,true,false) ∧
    saleOffences true true false false false true true = (true,false,true) := by decide
def meatRule (meat federal cattleSheepSwine foodExchange : Bool) :=
  (meat && federal,foodExchange && !cattleSheepSwine)
--@ 30636 30637 | 普通肉检规须符合联邦转引，另项食用交易授权排牛羊猪，不从排除推出无一般规章 | 取一般肉类或野禽等，首值只看一般制定门槛，第二值看147A范围，均为可制定
theorem meatRegulations :
    meatRule true true true true = (true,false) ∧ meatRule true false false true = (false,true) ∧
    meatRule true true false false = (true,false) := by decide
def badFruit (hidden shared knows wholesale original intends : Bool) :=
  (!hidden && !shared,knows && !(wholesale && original && intends))
--@ 30640 30641 | 部分腐坏果蔬交易披露与批发持有披露意图分开，原包是150A特例必要项 | 首值已售且应检可知，hidden指容器妨合理检查，第二值限持有拟卖且可见，不代替实际出售时披露，不判其他食安责任
theorem spoiledSale (w o s : Bool) :
    (badFruit false false true w o s = (true,false) ↔ w = true ∧ o = true ∧ s = true) ∧
    badFruit false true true true false true = (false,true) := by decide +revert
def veal (age : Nat) (otherUnfit deliberate : Bool) :=
  (decide (age < 14) || otherUnfit,decide (age < 14) && deliberate)
def horse (height : Nat) (mealNotice : Bool) := (decide (10 ≤ height),mealNotice)
def publication (condemned convicted : Bool) (papers : Nat) := condemned && convicted && decide (papers = 2)
--@ 30635 30642 30643 30644 | 小牛不足两周须扣与明知销售处罚分开，马肉零售一英寸牌不替代餐饮告知，有扣判时可在郡内两报公布法定被定罪人 | 小牛天数为宰时且认定相同，马牌十分之一英寸，另测§151明知售已定罪及§146扣判后公布该定罪人，不断言§152其他名单范围
theorem localSeizure :
    veal 13 false false = (true,false) ∧ veal 13 false true = (true,true) ∧ veal 14 false true = (false,false) ∧
    horse 10 false = (true,false) ∧ horse 9 true = (false,true) ∧
    publication true false 2 = false ∧ publication true true 2 = true := by decide
def liveTransport (trade across preLicense entryPermit wood hearing : Bool) :=
  ((!trade || preLicense),(!across || entryPermit),wood,preLicense && wood && hearing)
def poultryRepeat (fine : Nat) (jailValid : Bool) := decide (fine ≤ 500) && (decide (0 < fine) || jailValid)
--@ 30645 30646 30647 | 活禽营业证与入境事先许可独立，运至农场木箱即使两证齐仍可听证后撤证，再犯可罚至五百或监或并 | 同时具业务和入州事实，hearing含30A通知，jailValid为30日至6月且无超期组合，未标准化初犯not not双否定。罚判仅无监或合法监期
theorem livePermits :
    liveTransport true true true false false false = (true,false,false,false) ∧
    liveTransport true true true true true false = (true,true,true,false) ∧
    liveTransport true true true true true true = (true,true,true,true) ∧
    poultryRepeat 500 true = true ∧ poultryRepeat 501 false = false ∧ poultryRepeat 0 true = true := by decide
def soaked (dried prior label : Bool) := !(dried && prior) || label
def syrup (english producer quality : Bool) := english && producer && quality
--@ 30651 | 干制品罐装前浸泡才有指定胶标，糖蜜另要求英文与制备者地址及成分质量 | 标签已含正面法定用词和两行pica，糖蜜成分含名称，不推其他通用标示义务
theorem tins :
    soaked true false false = true ∧ soaked true true false = false ∧ syrup true true false = false ∧ syrup true true true = true := by decide
def iceRetail (contract dealer : Bool) (cents : Nat) :=
  !contract && !dealer && decide (5 ≤ cents ∧ cents ≤ 50 ∧ cents%5=0)
def iceVan (both byWeight asked weighs : Bool) :=
  both && byWeight && (!asked || weighs)
--@ 30653 30655 | 通常零售拒冰五美分倍数至五十触发，合同配送排除不代车辆双面价与应邀秤重 | 现款合法等价且已拒，买家非冰商，第二项普通车辆不套合同例外，未用定位不足§158
theorem icePrices :
    iceRetail false false 50 = true ∧ iceRetail false false 51 = false ∧ iceRetail false false 49 = false ∧
    iceRetail true false 10 = false ∧ iceVan false true false false = false ∧ iceVan true true true false = false ∧
    iceVan true true true true = true := by decide
def iceReview (n : Nat) (signed noticed heard issued seller harmed : Bool) :=
  (decide (25 ≤ n) && signed && noticed && heard,issued && seller,issued && harmed)
--@ 30657 30658 30659 | 池河冰书诉满25消费者且告听后有命令权；实际命令须向不洁冰卖方送达，受损者另可走转引救济 | 投诉具不洁及有害指称，signed为书面，已发命令独立取值，主管可经SJC或高院执行，未把c.111 §§147至149另作本条固定期限
theorem iceProceedings :
    iceReview 24 true true true false true true = (false,false,false) ∧
    iceReview 25 true true false false true true = (false,false,false) ∧
    iceReview 25 true true true true true false = (true,true,false) ∧
    iceReview 25 true true true true false true = (true,false,true) := by decide
def vinegar (source color addedDanger sellsAsApple fresh : Bool) (acid : Nat) :=
  (addedDanger,!source || color || decide (acid < 4) || (sellsAsApple && !fresh))
def vinegarFines (n : Nat) := (decide (100 ≤ n),decide (1 ≤ n ∧ n ≤ 100))
--@ 30660 30680 30681 | 醋含法定有害成分最低100，掺假或错误苹果醋名最高100，交叠数额唯一，酸含量4整不单独触发 | 只取同时要约销售，source及fresh为法定来源事实，酸量克每百立方厘米，危害经合法认定。不假定独立缺陷互斥或罚额叠加
theorem vinegarAmounts (n : Nat) :
    (vinegarFines n = (true,true) ↔ n = 100) ∧
    vinegar true false false true false 4 = (false,true) ∧
    vinegar true false true false true 3 = (true,true) ∧ vinegar true false false true true 4 = (false,false) := by
  simp [vinegarFines,vinegar]
  omega
def woodCask (straight undiluted name dilutedStatement : Bool) (height gap : Nat) :=
  undiluted || (straight && name && dilutedStatement && decide (1 ≤ height ∧ gap ≤ 2))
--@ 30662 | 木桶苹果醋稀释至合法浓度另须标示，主要标字一英寸起行距至多二，未稀苹果醋排本条 | 经营者法定身份，非混合品，name含来源及种类，straight含罗马字体，非木桶转引另议
theorem vinegarContainer :
    woodCask true false true true 1 2 = true ∧ woodCask true false true true 1 3 = false ∧
    woodCask true false true false 1 2 = false ∧ woodCask false true false false 0 0 = true := by decide
def fallbackTest (listed approved published : Bool) := !listed && approved && published
def sampleRequest (foodOfficer applied tender : Bool) := foodOfficer && applied && tender
def vinegarSample (delivered sealPresent receipt fake tamper : Bool) :=
  (delivered && sealPresent && receipt, fake || tamper)
--@ 30661 30663 30665 30666 30862 | 醋适用食品执法，州员请求并出价才触发交样，补充方法限无可用且获准公布，给份封据与造假封捣样分开 | 法定州食品执法人员，实物持有，已满足等分及识别等，样品依法取，另有地方机关权限，不作技术程序指引
theorem vinegarProcess :
    sampleRequest true true false = false ∧ sampleRequest true true true = true ∧
    fallbackTest true true true = false ∧ fallbackTest false true false = false ∧ fallbackTest false true true = true ∧
    vinegarSample true true false false false = (false,false) ∧ vinegarSample true true true true false = (true,true) ∧
    vinegarSample true true true false true = (true,true) := by decide
def sampleHearing (vinegarFlag brand adulteration choseNotice : Bool) :=
  (brand,brand || (adulteration && (vinegarFlag || choseNotice)))
def sampleProof (possible guarantor given sent sealedOK : Bool) :=
  !possible || ((if guarantor then sent else given) && sealedOK)
--@ 30664 30710 30711 | 醋掺假听取机会为必要，普通掺假通知裁量且已通知必给机会；错标通知非任意。可分样时有保证人转交对象，漏封送有分析结果证据后果 | 听取按拟正式控诉，首值为一般189明文通知义务，次值为机关应提供机会。证据另取普通§188，无法分时已送实验室。无排除不推可采
theorem hearingVinegar (v b a c : Bool) :
    ((sampleHearing v b a c).2 ≠ (sampleHearing false b a c).2 ↔
      v = true ∧ b = false ∧ a = true ∧ c = false) ∧
    sampleProof true true true false true = false ∧ sampleProof true true false true true = true ∧
    sampleProof true false true false false = false ∧ sampleProof false false false false false = true := by decide +revert
def guarantor193 (intact inState ma fed deteriorated : Bool) :=
  intact && (fed || (inState && ma)) && !deteriorated
def renewed194 (outside referred told warned resale : Bool) :=
  outside && referred && told && warned && resale
--@ 30718 30719 | 原封保证的州内外差异，法院认定交付后因经销过失变质排除；州外保证后的转报、告知、说明警告与继续销售才走194首段 | 已有足地址姓名的保证，两种法域承诺分测，deteriorated限易变质且全因果认定。只问保护例外，不用公告支及191罚则
theorem guarantyScope (ma fed : Bool) :
    (guarantor193 true true ma fed false ≠ guarantor193 true false ma fed false ↔ ma = true ∧ fed = false) ∧
    guarantor193 true false false true true = false ∧
    renewed194 true true false true true = false ∧ renewed194 true true true true true = true := by decide +revert
def seizeFood (food persons reason written posted : Bool) :=
  (if food then 10 else 15,reason && ((persons && written) || (!persons && posted)))
def correctCase (days : Nat) (canFix bond judge : Bool) :=
  (decide (days ≤ 5),canFix && bond && judge)
--@ 30712 4355 | 食品十日与其他三类十五日不混；食品令书面有人交付无人张贴，认定后五日内请裁与令后可改、担保及法院命令分开 | §189A标签shall与.209下令may分别保留；给定机关基于法定调查有据，书面含理由。第二值程序只用食品，排迫切危险立即隔离，改正须监督
theorem detainedFood :
    seizeFood true true true false true = (10,false) ∧ seizeFood true false true false true = (10,true) ∧
    (seizeFood false true true true false).1 = 15 ∧ correctCase 5 true false true = (true,false) ∧
    correctCase 6 true true true = (false,true) := by decide
def adulteration (added ordinarily mayHarm : Bool) := mayHarm && (added || ordinarily)
def dealerDelivery (adulterated misleading falseOrigin delivers workplace warning : Bool) :=
  (delivers && (adulterated || misleading || falseOrigin),adulterated && workplace && !warning)
def imputation (breach role : Bool) := (breach,breach && role)
--@ 30705 30706 30714 30722 | 食品第一项非添加且通常无害例外，错误产地独立触发交付违法，营业处持有掺假品的不可食警示不解交付；职内行为双归责 | 第一项另有添加物等未审。持有取警示及额外标示均足或均无，归责限受雇为公司行动，不推个人责任自动消失
theorem deliveryAndPlace :
    adulteration false false true = false ∧ adulteration false true true = true ∧
    dealerDelivery false false true true true false = (true,false) ∧
    dealerDelivery true false false true true true = (true,false) ∧
    dealerDelivery true false false false true false = (false,true) ∧ imputation true true = (true,true) ∧ imputation true false = (true,false) := by decide
def shellDefence (area plant knew shouldKnow caused part : Bool) :=
  (area || plant) && !(knew || shouldKnow || caused || part)
def clauseSix (container hazard : Bool) := container && hazard
--@ 30720 30705 | §194A两项抗辩事实是或，任何实知、应知、自致、参与均阻，AND误码漏域。现§186食品第六项指危险容器，不能把产区指定当该项 | 固定诉称交付确落第六项，area=取自未列污染区，plant=已通过获准厂。其他描述措辞范围和沿革不决，未把抗辩当否定掺假
theorem shellfishAnswer (a p k s c h : Bool) :
    (shellDefence a p k s c h ≠ ((a && p) && !(k || s || c || h)) ↔
      a ≠ p ∧ k = false ∧ s = false ∧ c = false ∧ h = false) ∧
    clauseSix false true = false ∧ clauseSix true true = true := by decide +revert
def foodBoard (food fixed fed heard : Bool) := (food,!fixed && fed && heard)
def kitBrochure (early nutrition : Bool) := early && nutrition
--@ 30716 30717 | 地方执法限食品，非固定标准的一般制定取程序与联邦相容，另有自测妊娠盒两项说明规则强制 | 前二值取186至195执法及食品标准，第三独立取药企在州内销售交付每盒需规章要求的内容，不推地方可执法或技术结论
theorem boardScope :
    foodBoard true true true true = (true,false) ∧ foodBoard false false false true = (false,false) ∧
    foodBoard true false true true = (true,true) ∧ kitBrochure true false = false ∧ kitBrochure true true = true := by decide
def falseRole (listed conceal : Bool) (fine months : Nat) :=
  listed && conceal && decide (fine ≤ 1000 ∧ months ≤ 24 ∧ 0 < fine+months)
--@ 30708 | 为逃避或助逃所列规范假称指定身份，千元与两年可并罚，缺目的不走此条 | listed为已虚称法定角色，含实际药剂师执业等完整称谓，刑期整月
theorem rolePurpose :
    falseRole true false 1000 24 = false ∧ falseRole true true 1000 24 = true ∧ falseRole true true 0 25 = false := by decide
def fishWord (designated speciesA speciesB : Bool) := designated && !(speciesA || speciesB)
--@ 30721 | 比目鱼英文特定名称附加描述仍只能是列举两物种之一 | 固定食用鱼贴标或要约，designated为halibut含附词，按法定拼写枚举，不作分类学更改
theorem halibutName :
    fishWord true false false = true ∧ fishWord true false true = false ∧ fishWord true true false = false := by decide

/- Sale, employee safeguards and administrative review. -/
def handled (sale improper milk other contact reason : Bool) :=
  (sale && improper && !milk && !other,contact && reason)
def workBan (know contact found refused required : Bool) :=
  know && contact && (found || (refused && required))
--@ 30864 30865 | 不洁销售一般罚排奶与另罚，接触食品者健康检查仍可及奶；知情雇主实际接触岗位在查实或拒必要检查时禁继续 | 经营场所且有公共健康必要理由，contact是实际处理，milk含奶油，查实由合格机关判断。另检结果未出不推停用既有规则
theorem workerContact :
    handled true true true false true true = (false,true) ∧ handled true true false true false true = (false,false) ∧
    handled true true false false true false = (true,false) ∧ workBan true true false true false = false ∧
    workBan true true false true true = true ∧ workBan true true true false false = true := by decide
def restaurant (capacity : Nat) (device employee : Bool) :=
  decide (capacity < 25) || device || employee
def aidShield (emergency volunteers honest : Bool) := emergency && volunteers && honest
--@ 30867 | 二十五席以上供餐时设备或受训在场任一满足，误写同时须有会排除恰具其一；自愿善意紧急协助民责保护另判 | 固定经批准路径，不免受训人员保险。民责只取该次协助行为或不作为所致，不推临床建议
theorem mealAssistance (n : Nat) (machine trained : Bool) :
    (restaurant n machine trained ≠ (decide (n < 25) || (machine && trained)) ↔
     25 ≤ n ∧ machine ≠ trained) ∧ aidShield true true false = false ∧ aidShield true true true = true := by
  cases machine <;> cases trained <;> simp [restaurant,aidShield] <;> omega
def bakeryInbound (sale carrier site current : Bool) :=
  (sale && !carrier,sale && !carrier && !(site && current))
--@ 30868 4318 4347 4346 | 售卖面包制品入州运输一般落500范围，.201转305E的一址一证，法定公共承运人排除优先 | carrier含其代理雇员，固定法定运输者，current签发日起一年有效，其他独立制造活动另审。规章license名与法条permit指同一转引
theorem transportedBaking :
    bakeryInbound true true false false = (false,false) ∧ bakeryInbound true false false true = (true,true) ∧
    bakeryInbound true false true true = (true,false) ∧ bakeryInbound false false false false = (false,false) := by decide
def wholesaleOnly (retail wholesale separateKitchen : Bool) :=
  (retail,wholesale,wholesale && separateKitchen)
def generalStandards (federal lead allHours writtenPlan protocol : Bool) :=
  federal && lead && allHours && writtenPlan && protocol
--@ 4318 4325 4320 4321 4324 4347 30866 | 住宅厨房零售活动走590，批发落500另需州批发证；负责人全程在场、人员书面卫生计划与仍适用联邦要求分别独立 | separateKitchen为独立经营场所且无305C豁免，retail及wholesale按活动分开，不推混营合法。联邦项只取仍适用要求，排.015(C)例外，不自行恢复旧联邦条号
theorem homeKitchen :
    wholesaleOnly true false true = (true,false,false) ∧ wholesaleOnly false true true = (false,true,true) ∧
    generalStandards true true false true true = false ∧ generalStandards true true true false true = false ∧
    generalStandards true true true true true = true := by decide
def juiceLot (wholesale licensed juice compliant cider sourceLog : Bool) :=
  !wholesale || (licensed && (!juice || compliant) && (!cider || sourceLog))
def inspections (seafood retail : Bool) := (true,seafood && retail)
--@ 4326 4347 4349 30866 | 州内果汁批发须州证并核适用联邦要求，苹果汁批次来源日志另需。例行检查主体与零售海产区别 | 固定§305C非豁免加工者，juice为明确落规章果汁，cider为苹果cider，日志每批所有来源。检查值比较州与地方可例检，非是否能联合发证
theorem wholesaleJuice :
    juiceLot true true true true true false = false ∧ juiceLot true true true true true true = true ∧
    juiceLot true false true true false false = false ∧ inspections false false = (true,false) ∧
    inspections true true = (true,true) := by decide
def orders (statuteOverrides absent past moneyAuthorized dangerous posted : Bool) :=
  (!statuteOverrides && absent, past, absent && moneyAuthorized, dangerous && posted)
--@ 4346 4348 4353 30866 | 法律另定程序则一般程序退让；现无牌可令停、既往无牌可拒，金钱罚须法源。批发紧急停牌认定危险与张贴生效另测 | 首值仅一般令程序让位，后三值固定各自无另程序，前后无牌案和另有牌危险案分开。危险停牌另已书面即交，须迅速给后续听证
theorem administrativePowers :
    orders true true false false true false = (false,false,false,false) ∧
    orders false true true true false true = (true,true,true,false) ∧
    orders false false true false true true = (false,true,false,true) := by decide
def curePlan (deadline filed : Nat) (complete cause granted critical persists : Bool) :=
  (decide (filed < deadline) || cause,granted && complete,critical || persists)
def planDue (due day : Nat) (sworn schedule : Bool) := decide (day ≤ due) && sworn && schedule
--@ 4350 4351 | 未完成纠正申请延期应早于指定日，恰当日与按期提交纠正计划不同，正当理由最多移除不受理。重大或复查未改得下具体令 | 期限由机关依性质严重度定，申请含理由证据确日，complete指手续足，granted实际获准，schedule含逐项时间表或完成日，原计划仍须签誓
theorem curePetition (due filed : Nat) :
    (planDue due filed true true ≠ (curePlan due filed true false false false false).1 ↔ filed = due) ∧
    curePlan 10 10 true true false false true = (true,false,true) ∧
    curePlan 10 9 true false true true false = (true,true,true) := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [planDue,curePlan]
  omega
def servedOrder (hand posting first certified officer actual : Bool) :=
  hand || posting || (first && certified) || officer || actual
def hearingClock (limit receipt hours : Nat) (later holiday extension : Bool) :=
  (decide (limit < receipt),decide (hours ≤ 96) || (holiday && later) || extension,false)
--@ 4352 4354 | 停令双邮须同步，实际知悉独立视为送达。听证请求逾期视放弃，及时请求后紧急96小时为should且程序迟延本身不致失效 | posting为有牌场所醒目张贴，certified含回执。limit按命令收件期限。hours自请求收到，later为下工作日，extension为双方另定且满足，排不同法定期限
theorem emergencyHearing :
    servedOrder false false true false false false = false ∧ servedOrder false false true true false false = true ∧
    servedOrder false false false false false true = true ∧
    hearingClock 5 5 97 false false false = (false,false,false) ∧
    hearingClock 5 5 110 true true false = (false,true,false) ∧ (hearingClock 5 6 0 false false false).1 = true := by decide
def fakeBrand (other unauthorised counterfeit milkChanged : Bool) :=
  (!other && (unauthorised || counterfeit),!other && milkChanged)
--@ 30869 30911 | 一般伪造印记及涂改奶检标记罚则让位另罚，检员封印仿造另有39 | 分测306两档，不假定所有品牌均为封印，other为同一行为已有另罚。§39支限确属法定奶检封印
theorem substitutedCharge :
    fakeBrand false true false false = (true,false) ∧ fakeBrand false false false true = (false,true) ∧
    fakeBrand true false true false = (false,false) ∧ (obstruct false false false true false).2 = true := by decide

def tobaccoSale (damaged authorized single unwrapped : Bool) :=
  (damaged && !authorized,single && unwrapped)
def prevention (revenue attorney : Bool) (age : Nat) := revenue && attorney && decide (age < 21)
--@ 30870 30871 30873 | 灾损烟品获准不解除单支散售禁令，防未满二十一交付规章授权另需两机关会商 | 固定卷烟销售，damaged为指定火洪污染；末值仅规章目的授权支路，含c.270§6对应品，不推年满即可售
theorem cigaretteRules :
    tobaccoSale true true true true = (false,true) ∧ tobaccoSale true false false true = (true,false) ∧
    prevention true true 20 = true ∧ prevention true true 21 = false ∧ prevention true false 19 = false := by decide
def brandRelease (rating basis consulted favorable injunction : Bool) :=
  let textual := (rating || basis) && consulted && favorable
  (textual,textual && !injunction)
--@ 30872 | 品牌添加成分公开即使满足文本科学基础与总检察长有利意见，在适用联邦禁令时仍受阻。尼古丁评级区别对待 | 只就文本与Philip Morris v Reilly当事人及所争商业秘密的禁令效果比较，rating路径非该案挑战，公开门槛不等同年报义务，不假设禁令及于全部制造商
theorem disclosureBarrier :
    brandRelease false true true true true = (true,false) ∧ brandRelease false true true false true = (false,false) ∧
    brandRelease true false true true false = (true,true) ∧ brandRelease true false false false false = (false,false) := by decide

def vending (selfService offered serves operator licensed foreignComplies : Bool) :=
  (selfService && offered && serves && operator,licensed && foreignComplies)
def accessMachine (reason identified requested : Bool) := (reason && identified,requested)
--@ 30874 30875 30877 30879 | 面向公众的自助食饮机经营者须牌，外州备餐合规与本州经营证并需，入场身份时间与机内准入请求分开 | operator含合同负责者，serves含非硬币取餐，第二值限外州供本州，reason含合理检查，requested为长官另请求，不自动承认外州报告
theorem vendingLicense :
    vending true true true true true false = (true,false) ∧ vending true true true true false true = (true,false) ∧
    vending true true true true true true = (true,true) ∧ accessMachine true true false = (true,false) ∧
    accessMachine false true true = (false,true) := by decide
def vendingLaw (violation serious repeated running : Bool) (request inspect : Nat) :=
  (violation,violation && (serious || repeated),decide (request ≤ 10),decide (inspect ≤ 10),running)
--@ 30878 30880 | 自动售货一般违规可停，重大或反复才可撤，收到通知十日书请与收复证申请十日复检两钟，停撤后继续经营独立受罚 | 严重重复均指同类违规，另已过合理纠正程序。复证申请含签署整改声明，running只在已有停撤案取真，十日要求不等同复证批准
theorem machineAppeal :
    vendingLaw true false false false 10 11 = (true,false,true,false,false) ∧
    vendingLaw true false true true 11 10 = (true,true,false,true,true) ∧
    vendingLaw true true false false 10 10 = (true,true,true,true,false) := by decide

def display (used resale labelled displayNow sale suspended : Bool) :=
  (!used && !resale && !labelled && displayNow,!used && sale && suspended)
def labelRule (total known : Nat) (uniform outside : Bool) :=
  (decide (4*total ≤ 5*known),uniform && !outside)
def applianceDates (hold hearing newReport : Nat) := (decide (5 ≤ hold),decide (hearing ≤ 45),decide (newReport ≤ 14))
def falseResults (knows : Bool) (fine jail : Nat) :=
  knows && decide ((fine = 0 ∨ (1000 ≤ fine ∧ fine ≤ 10000)) ∧ jail ≤ 12 ∧ 0 < fine+jail)
--@ 30881 30882 30883 30884 30885 | 新冰箱面客展示标签与禁售各判；同子类统一、不得强制州外贴，近期资料至少八成。暂停售期、听证及新报告解除分钟，明知假报可并罚 | 法定子类且已合法要求标签，非促销，resale为拟按新品转售。hold按至少五日文字，听证自请求，新报自收妥确准报告。初报实为真须立即撤另论，未判联邦先占
theorem applianceLabels :
    display false false false true true false = (true,false) ∧ display true false false true true false = (false,false) ∧
    display false true true false true true = (false,true) ∧ labelRule 10 8 true true = (true,false) ∧
    labelRule 10 7 true false = (false,true) ∧ applianceDates 5 45 14 = (true,true,true) ∧
    applianceDates 4 46 15 = (false,false,false) ∧ falseResults true 1000 12 = true ∧ falseResults false 1000 1 = false := by decide
def molder (otherContract owns notice missed noArrangement : Bool) (years : Nat) :=
  let active := !otherContract && !owns && notice && decide (3 ≤ years)
  (active && (missed || noArrangement),active && missed && noArrangement)
--@ 30888 | 模具三年未取、双址挂号通知后，回执后一百二十日仍未取与未另约的字面或、双重未履行读在仅有仓储约定时分歧 | 州内模具，molder未保留所有及占有，已选择销毁程序，三年期已届，missed为回执后期满仍未取。保留知识产权，不从字面读法认定实际转移
theorem moldStorage :
    molder false false true true false 3 = (true,false) ∧ molder false false true true true 3 = (true,true) ∧
    molder false false true true true 2 = (false,false) ∧ molder true false true true true 3 = (false,false) := by decide

def containerGate (beverage biodegradable carrier : Bool) (cents : Nat) :=
  !beverage || biodegradable || carrier || decide (5 ≤ cents)
def canSale (design looseRings : Bool) := (!design,!looseRings)
--@ 30886 30889 30890 30898 | 碳酸饮料金属罐可脱环设计、另行不可降解连接器与至少五分退值相互独立。客运承运人例外只转322 | 固定本州经销商零售和另案批发给跨州客运，design为开启件设计不保留，looseRings限不可分解材质。beverage含列举饮品与容器必要条件
theorem beveragePack :
    canSale true false = (false,true) ∧ canSale false true = (true,false) ∧
    containerGate true false false 4 = false ∧ containerGate true false false 5 = true ∧
    containerGate true false true 4 = true ∧ containerGate true true false 4 = true := by decide
def refuseReturn (localOrigin identical foreignMatter proper openNow : Bool) (days : Nat) :=
  localOrigin && identical && !foreignMatter && proper && openNow && decide (days ≤ 60)
def glassNotice (glass value returned bottom : Bool) (pt : Nat) :=
  !bottom && decide (8 ≤ pt) && (if glass then returned else value)
--@ 30891 30899 30889 | 零售商退瓶义务限州内原售同型规格品牌六十日及营业时段，异物与缺标可拒；永久复用玻璃要求可退字样 | refuseReturn真为不具所列拒收事由且应收，非实际拒收。永久标玻璃限生效后首次进口或要约，复用须可再装售至少十次，区分未标与字体缺陷
theorem glassRefund :
    refuseReturn true true false true true 60 = true ∧ refuseReturn true true false true true 61 = false ∧
    refuseReturn true true true true true 1 = false ∧ glassNotice true false true false 8 = true ∧
    glassNotice false false true false 8 = false ∧ glassNotice true false true true 8 = false := by decide
def tenderFine (cases24 : Nat) (knows returnIntent : Bool) :=
  if knows && returnIntent && decide (10 < cases24) then max 25000 (100*24*cases24) else 0
--@ 30891 30901 | 州外原售且明知或应知为得退款交付，超过十整箱才触发；单次全为24件整箱时每件一百在所有触发点已高于二万五 | 一次接收方投递，合格各箱均24容器，不处理散件阈值或跨次合并，特殊民罚不叠一般罚
theorem tenderMaximum (k : Nat) :
    tenderFine k true true = (if 10 < k then 2400*k else 0) ∧
    tenderFine 10 true true = 0 ∧ tenderFine 11 true true = 26400 ∧ tenderFine 11 false true = 0 := by
  simp [tenderFine]
  split <;> omega
def resin (bottle exempt basic : Bool) (ounces : Nat) :=
  (if bottle then decide (16 ≤ ounces) else decide (8 ≤ ounces)) && decide (ounces < 640) && !exempt && !basic
--@ 30889 30892 30900 | 塑瓶与一次硬塑容器下限16和8盎司，五加仑上限均开；异材标签仍按基材，须真实规章豁免 | 假定容积盎司口径，其他形态要件均足，basic为数字字母几何等全符，真为漏标。易识别仅候选不当自动豁免
theorem plasticCode :
    resin true false false 15 = false ∧ resin false false false 8 = true ∧ resin true false false 16 = true ∧
    resin true false false 640 = false ∧ resin false true false 16 = false ∧ resin true false true 16 = false := by decide
def relinquish (balance income month prior older : Nat) := balance-(income+month+prior+older)
def remitAction (report remit : Nat) (threeMonths : Bool) :=
  (threeMonths && decide (report ≤ 10),decide (remit ≤ 10))
def compensate (due fund sent prior : Nat) := min (due-fund) (sent-prior)
--@ 30891 30893 30894 30895 30896 30900 | 非复用押金基金月末超过当月收益及最近三月退值收入之数为弃款，次月十号申报缴款分测；补偿限缺口及过去24月净缴额较小者 | 余额按应有数，due只计合法非复用退款不含手续费。收入专员管B至E，申报其余信息足，不推实际专款去向
theorem depositAccounting :
    relinquish 500 10 200 100 150 = 40 ∧ relinquish 450 10 200 100 150 = 0 ∧
    remitAction 10 11 true = (true,false) ∧ remitAction 10 10 false = (false,true) ∧
    compensate 700 400 200 50 = 150 ∧ compensate 700 650 200 50 = 50 ∧ compensate 700 400 200 230 = 0 := by decide
def donation (costOnly notReckless labelClean contentsClean proper : Bool) :=
  let common := costOnly && notReckless
  (common && labelClean && contentsClean && proper,common && ((labelClean && contentsClean) || proper))
--@ 30902 | 赠食者与非营利分发者清洁条件文义对照，严格并取与末项析取的差别恰为物品合规与制备合规仅一成立 | 固定赠与和分发时事实相同，已检查办证且伤害源于状态，排重大过失鲁莽故意含受控者。分发句or为假设括号，不据此确认免赔或排其他法律
theorem charityReading (c g l a p : Bool) :
    ((donation c g l a p).1 ≠ (donation c g l a p).2 ↔ c = true ∧ g = true ∧ (l && a) ≠ p) := by decide +revert
def potluck (shared paid business warned sponsor inKitchen : Bool) :=
  (shared && !paid && !business && warned && sponsor,!inKitchen)
--@ 30903 | 聚餐四条件须全有，适格赞助时参与者自带同场食用免管制，商业食品厨房禁入独立，非会员可参加 | paid为自带获酬，warned为两未检事实均已告，sponsor限合法列举者不含售食经营者
theorem sharedMeals :
    potluck true false false true true true = (true,false) ∧ potluck true false false false true false = (false,true) ∧
    potluck true true false true true false = (false,true) := by decide
def floorProhibition (profit specified purpose dealerUse : Bool) (flash : Nat) :=
  (profit && specified && purpose && decide (flash < 100),profit && specified && dealerUse && decide (flash < 100))
--@ 30904 | 商业地板业务法定封闭剂闪点100°F为开界，销售控制目的与经营施用分支各立 | specified含全部其他定义，purpose为持有用于该用途，dealerUse为列举涂饰业务实际用，非安全操作判断
theorem finishingScope :
    floorProhibition true true true false 99 = (true,false) ∧ floorProhibition true true true true 100 = (false,false) ∧
    floorProhibition false true true true 99 = (false,false) := by decide

/- Food establishment limits and neighborhood weights. -/
def federalInspection (official usual : Bool) :=
  if official then (false,false) else (usual,false)
def farmExemption (own household only approved : Bool) := own && household && only && approved
def stateMeat (licensed inadequate failed : Bool) := (licensed && inadequate,licensed && inadequate && failed)
--@ 30598 30600 30612 30613 | 非豁免肉禽加工场年度许可与监督，自己养仅家用须实获豁免，联邦官检设施不从州条推出必须或禁止再检。不符须关，逾期未改可停 | 固定§120经营者，家庭含列举不付费人等，排其他另批。外州检查制度不建模，停证仅§119补救期限一路
theorem establishmentScope :
    federalInspection true true = (false,false) ∧ federalInspection false true = (true,false) ∧
    farmExemption true true true false = false ∧ farmExemption true true true true = true ∧
    stateMeat true true false = (true,false) ∧ stateMeat true true true = (true,true) := by decide
def hearingMeat (revoked prior restored : Bool) (elapsed : Nat) :=
  if revoked then prior else restored || decide (elapsed ≤ 7)
--@ 30601 30600 4346 | 120证吊销须先听，暂停七日内听除非期满前恢复，法规通用程序不得替换法定程序 | 已有停撤原因，prior指事前，elapsed为停后实际举行听证日，排撤销与恢复竞合。§122听证机关另假定
theorem sevenDays :
    hearingMeat true false false 1 = false ∧ hearingMeat true true false 1 = true ∧
    hearingMeat false false false 7 = true ∧ hearingMeat false false false 8 = false ∧ hearingMeat false false true 8 = true := by decide
def meatRecords (bad brand condemned destruction reporting : Bool) :=
  (bad || brand,bad,condemned && !destruction,reporting && (bad || brand))
def reports124 (copies : Nat) (caseNumber : Bool) := copies == 4 && caseNumber
--@ 30604 30605 30606 | 错标单因可触发强制扣押及即时报告，检验判弃另依掺假，拒毁判弃品须撤员，检查报告四联有案号 | 适格受检品，bad为掺假，错标样例排其他不洁，condemned为已依法判弃须毁，reporting指已实施扣押且无别的独立判弃，另足报告对象
theorem meatDecisions :
    meatRecords false true false false true = (true,false,false,true) ∧
    meatRecords true false true false true = (true,true,true,true) ∧
    reports124 4 false = false ∧ reports124 3 true = false ∧ reports124 4 true = true := by decide
def useable (denatured marked inedible : Bool) := !(denatured || marked || inedible)
def intrastate (capable bad brand requiresInspection passed : Bool) :=
  (capable && (bad || brand)) || (requiresInspection && !passed)
def aggravated (knowing uninspected exempted adulterated fraud : Bool) :=
  fraud || (knowing && (adulterated || (uninspected && !exempted)))
--@ 30597 30607 30609 | 州内肉品交易可食定义与必检未过并列；明知企图分销时未检须非豁免、掺假单独足，欺诈目的另支 | 标识限法规阻止食用指定形式，最后值仅129加重分支，欺诈须已有违反。未合并128等特罚
theorem meatCommerce :
    useable false true false = false ∧ useable false false false = true ∧
    intrastate false true false true false = true ∧ intrastate true false true false false = true ∧
    aggravated true true true false false = false ∧ aggravated true true true true false = true ∧
    aggravated false false false false true = true := by decide
def subpoena (lawful able refuse falseEntry : Bool) := (lawful && able && refuse,falseEntry)
def recordTerm (fine months : Nat) (falseEntry : Bool) :=
  decide ((fine = 0 ∨ (1000 ≤ fine ∧ fine ≤ 5000)) ∧ months ≤ (if falseEntry then 36 else 12) ∧ 0 < fine+months)
--@ 30608 30606 | 法定资料要求力所能及拒交与法定报告假项分别适用，罚金同档而最高监期一年对三年 | 仅(a)文证拒交及(b)虚假记载，不外推其他语法分支或并罚
theorem reportingCases :
    subpoena true false true false = (false,false) ∧ subpoena true true true false = (true,false) ∧
    subpoena true true false true = (false,true) ∧ recordTerm 1000 13 false = false ∧ recordTerm 1000 13 true = true := by decide
def gameOwner (notice owner species noSale simultaneous : Bool) :=
  notice && owner && species && noSale && !simultaneous
--@ 4329 4330 | 野获品定制加工须告知，所有人委托、种属及非卖品标示和时间不混独立，商业饲养不直接走野获例 | 合法猎获且适格，其他卫生记录分离另足，.030(A)(2)转.031(K)(9)，仪式例外不当全面免监管
theorem gameRoute :
    gameOwner true true true true false = true ∧ gameOwner false true true true false = false ∧
    gameOwner true true true false false = false ∧ gameOwner true true true true true = false := by decide
def directShell (endorsement card known photo : Bool) (days : Nat) :=
  (endorsement && card && (known || photo),decide (90 ≤ days))
def retailSea (shell direct permitted sealed : Bool) := (!shell && direct) || (permitted && sealed)
--@ 4327 4328 | 零售可直接向渔民买非贝，贝类采捕者须售给背书批发商；采购核卡兼熟识或照证，票据至少九十日 | 固定本州采捕与经许可交易，零售替代来源限适格批发且标签另合规，另有外州认证路线未测。days限交易单
theorem seafoodChain :
    retailSea true true false false = false ∧ retailSea false true false false = true ∧
    directShell true true false true 90 = (true,true) ∧ directShell true false true true 89 = (false,false) ∧
    directShell true true true false 89 = (true,false) ∧ directShell false true true true 90 = (false,true) := by decide
def labelPenalty (reliance distinct locale : Bool) (amount : Nat) :=
  (!reliance && decide (500 ≤ amount ∧ amount ≤ 2000),distinct || locale)
--@ 30652 30651 | §156(h)对155罚额500至2000，156同址同项不重复；善意依赖抗辩另限156内特定来源 | 数额门槛与抗辩合值只测156本条，155单测共用上下限不延伸抗辩或单项上限。distinct按有编码商品异码，locale为不同地点，仅排除上限障碍，不作宗教真伪判断
theorem labelingCount :
    labelPenalty true false false 500 = (false,false) ∧ labelPenalty false false false 500 = (true,false) ∧
    labelPenalty false true false 2000 = (true,true) ∧ labelPenalty false false true 2001 = (false,true) ∧
    (soaked true true false = false ∧ (labelPenalty false false false 499).1 = false) := by decide

def hayScale (accepted appointed sworn : Bool) (months unauthorized : Nat) :=
  (accepted && appointed && sworn && decide (months ≤ 12),20*unauthorized)
def byWeight (other pounds : Bool) := other || pounds
--@ 30736 | 采纳干草秤制度后任期至多一年，未经委任设秤持续每月20归地方 | 固定已接受或早法对应接受，宣誓另需，未任设秤为另一经营人，整月
theorem hayOffice :
    hayScale true true true 12 3 = (true,60) ∧ hayScale true true true 13 1 = (false,20) ∧
    hayScale true true false 12 2 = (false,40) := by decide
--@ 30737 30687 | 两类草种销售交付按常衡净重，99章例外及非食非燃合理行业偏差分层 | 第一值仅检237门槛，固定不供食用燃用、无其他标准，other已确定99章例外
theorem seedWeights :
    byWeight false false = false ∧ byWeight true false = true ∧
    measureSale false false false true = true ∧ measureSale false false false false = false := by decide
def coalPost (appointments sellers : Nat) (sworn : Bool) := sworn && decide (sellers < appointments)
def coalGrades (mass deviation lbs : Nat) (cargo : Bool) :=
  (decide (20*deviation ≤ mass),cargo || lbs == 2000)
--@ 30738 30740 30741 | 煤秤员至少一非煤商，非本地与女性不排。无烟煤规格容差按重量至多5%，非整船吨两千磅 | 按年宣誓，人数有效；容差只看制定权上限，cargo只解吨单位不解重量销售
theorem coalMeasures :
    coalPost 2 2 true = false ∧ coalPost 2 1 true = true ∧ coalGrades 100 5 2000 false = (true,true) ∧
    coalGrades 100 6 1999 false = (false,false) ∧ coalGrades 100 5 1999 true = (true,true) := by decide
def coalTerms (lbs : Nat) (basket original cert : Bool) :=
  let small := decide (lbs ≤ 100)
  (!small || (basket && original),(small && basket && original) || cert)
def bitumen (pct : Nat) := (decide (pct < 23),decide (23 < pct))
--@ 30742 30745 | 煤100磅以内同袋篮交付才用244例外，一百零一需免费公秤证明。包装烟煤23%恰无高低类别 | 固定称重零售，basket含法定容器字样，cert含宣誓秤员和交接。只指两种烟煤专称漏点，不推出可不标
theorem coalReceipt (pct : Nat) :
    (bitumen pct = (false,false) ↔ pct = 23) ∧
    coalTerms 100 true true false = (true,true) ∧ coalTerms 101 true true false = (true,false) ∧
    coalTerms 100 true false false = (false,false) := by
  simp [bitumen,coalTerms]
  omega
def basket (halfUnits : Nat) (level stamped : Bool) :=
  decide (0 < halfUnits ∧ halfUnits % 2 = 0) && level && stamped
def paper (height width bottom gap halfUnits : Nat) :=
  decide (100 ≤ height ∧ 54 ≤ width ∧ 19 ≤ bottom ∧ gap ≤ 24 ∧ halfUnits = 1)
def kindling (loose measured inBag tight : Bool) (len circ : Nat) :=
  if loose then measured && (!inBag || decide (len ≤ 6)) else tight && decide (27 ≤ circ)
--@ 30743 30744 30748 | 松引火木按量篮须整蒲式耳而纸袋半蒲式耳，袋尺寸及留空不同，长超六寸不能袋，捆装须紧且周至少27 | 袋长宽底与空隙四分之一英寸，容量半蒲式耳，篮摇平且封印，袋另足文字，木长捆周整英寸。loose为未包而非整车
theorem measurePacks :
    basket 1 true true = false ∧ basket 2 true true = true ∧ paper 100 54 19 24 1 = true ∧
    paper 100 54 19 25 1 = false ∧ kindling true true true false 7 0 = false ∧
    kindling true true true false 6 0 = true ∧ kindling false false false true 0 26 = false := by decide
def reweigh (small ordered now recorded first second : Bool) :=
  (ordered,ordered && !small,now && recorded && (small || (first && second)))
--@ 30746 30747 30742 | 依令复秤仍核数量，241小袋篮排毛重支；普通复秤须即时专簿记录证重和复重 | 固定主管已指定合法秤，small仅合规小袋篮测数量，非普通复秤，不解回秤条歧义，法定其他记录齐
theorem dualWeight :
    reweigh true true true true false false = (true,false,true) ∧
    reweigh false true true true false true = (true,true,false) ∧
    reweigh false true true true true true = (true,true,true) := by decide
def defective (bad sale intent : Bool) :=
  (bad && sale,bad && intent)
def residual248 (specific missing required : Bool) := !specific && missing || required
--@ 30744 30749 30750 | 不合规纸袋出售有专罚，持有拟计量另有20及毁具，248剩余罚不覆盖已有专罚，合法资料令不从此限 | 拟计量者为列举经营商，missing仅240至247违反，required为不服指定合法资料请求，不与欺诈支合并
theorem defectiveBag :
    defective true false true = (false,true) ∧ defective true true false = (true,false) ∧
    residual248 true true false = false ∧ residual248 false true false = true ∧ residual248 true false true = true := by decide
def condemnCoal (state approved unfit : Bool) (gross costs : Nat) :=
  ((state || approved) && unfit,gross-costs)
def penalty249 (condemned bad obstructs : Bool) (fine : Nat) :=
  ((condemned || obstructs) && decide (100 ≤ fine ∧ fine ≤ 1000),bad && decide (1 ≤ fine ∧ fine ≤ 1000))
--@ 30751 30752 30753 30754 30757 | 卫生机关判煤不适通常用途地方须州准，净款归主。妨碍与售已判弃煤单罚金支起100，未判弃普通不适另测 | 固定249F列举执法者，裁量判弃与已实际处置净款分案。妨碍限249A，罚金支不含监禁与并罚，不推不同事实双罚
theorem condemnedCoal :
    condemnCoal false false true 0 0 = (false,0) ∧ condemnCoal false true true 100 15 = (true,85) ∧
    penalty249 false true false 50 = (false,true) ∧ penalty249 true true false 50 = (false,true) ∧
    penalty249 false false true 100 = (true,false) := by decide
def foreignCoal (placed packaged sold unreasonable excessive : Bool) :=
  (placed,packaged && sold && (unreasonable || excessive),sold && (unreasonable || excessive))
--@ 30755 30749 | 装煤时置任何异物与销售时不合理量或灰渣过量分开，248相应销售支不限包装 | placed限装袋行为，sold为完成销售。不依249E½缺失表定量，两个事实独立给定
theorem packedCoal :
    foreignCoal true true true false false = (true,false,false) ∧
    foreignCoal false false true true false = (false,false,true) ∧
    foreignCoal false true true false true = (false,true,true) := by decide
def heatRule (standards samples entry : Bool) (fine months : Nat) :=
  (standards && samples && entry,decide (0 < fine+months ∧ fine ≤ 500 ∧ months ≤ 6))
--@ 30759 | 取暖油定级规则还须送样和准入检查，违反可五百与六月并处 | 制定内容与已违反规则分案，不推具体技术阈值
theorem furnaceEnforcement :
    heatRule true false true 500 6 = (false,true) ∧ heatRule true true true 501 0 = (true,false) := by decide

/- Ancillary c.94 weights and sale safeguards -/
def limeInspector (made imported sworn : Bool) (casks : Nat) :=
  ((made || imported) && sworn,if made then 4*casks else 0,if imported then 4*casks else 0)
def brandedLime (word inspector town : Bool) := word && inspector && town
--@ 30765 30766 30767 | 当地制造或输入方有任命路径，验桶三项戳记，制造地与进口地同每桶四分而付者不同 | 各例分开，已年任须宣誓，制造检费用归制造者或所有人，输入检由买方，另有当地售出情形
theorem limeMarking :
    limeInspector true false true 3 = (true,12,0) ∧ limeInspector false true true 3 = (true,0,12) ∧
    limeInspector false false true 3 = (false,0,0) ∧ brandedLime true true false = false ∧ brandedLime true true true = true := by decide
def lawfulLime (newCask marked : Bool) (weight hoops : Nat) :=
  newCask && marked && decide ((weight = 180 ∨ weight = 280) ∧ hoops = 10)
def caskCharge (bad sold changed intend : Bool) (k : Nat) :=
  (if bad && sold then 150*k else 0,if changed && intend then 150*k else 0,bad && sold)
--@ 30768 30769 30770 30771 | 州内石灰桶须180或280磅、十箍及品牌，售不合规桶与换装拟售各每桶150分；单换未售不触发所测出售没收 | 新桶材质及品质另足，changed为已烙记后换另一石灰，取纯销售无上船或陈列。仅处分支，不叠加，非桶零售不入
theorem limeTransfer :
    lawfulLime true true 180 10 = true ∧ lawfulLime true false 280 10 = false ∧
    lawfulLime true true 200 10 = false ∧ lawfulLime true true 280 9 = false ∧
    caskCharge true true false false 2 = (300,0,true) ∧ caskCharge false false true true 2 = (0,300,false) := by decide
def nails (inState refuse waste fraud : Bool) (pounds : Nat) :=
  !inState || ((refuse || !waste) && !fraud && decide (pounds ≤ 300))
def marking279 (name weight english abroad : Bool) :=
  !(name && weight && english) && !abroad
def nailDivision (shift benefit : Bool) :=
  if shift && benefit then (10,10) else (0,0)
--@ 30787 30788 30791 30792 30793 | 本州钉桶300磅封顶，废钉只免废铁支，标净重等要求在州外制运入同测，借他牌换桶20没收所得均分 | 首项另足材质质量，第二项均实际装车且明晰桶头，abroad专运出，换桶另案假定全额收回，一半告发者一半州
theorem nailsAndMarks :
    nails true true true false 300 = true ∧ nails true true true true 300 = false ∧ nails true false false false 301 = false ∧
    marking279 true false true false = true ∧ marking279 true false true true = false ∧
    nailDivision true false = (0,0) ∧ nailDivision true true = (10,10) := by decide
def coinDevice (excluded approved chance failed : Bool) :=
  (!excluded && !approved,!excluded && !approved && failed,!excluded && approved && chance)
--@ 30794 30795 30875 | 投币食饮机经营证不替代型式批准。未准兼失灵才走284，获准含机会因素不因此免诉 | 限经营维护，excluded为法定表具电话，末值是不能援引批准作免诉，不推机会因素本身违法，已另审309
theorem coinOperation :
    coinDevice false false false false = (true,false,false) ∧ coinDevice false false false true = (true,true,false) ∧
    coinDevice false true true true = (false,false,true) ∧ coinDevice true false false true = (false,false,false) := by decide
def threadMark (ounces : Nat) (yards net address filed : Bool) :=
  (yards || (decide (2 ≤ ounces) && net)) && (address || filed)
def threadPenalty (count avg marked : Nat) (label : Bool) :=
  !label || decide (10 ≤ count ∧ 100*avg < 97*marked)
--@ 30796 30797 30798 30799 | 单售线卷不足二盎司须码数，另附厂商信息或已备案标识；同类随机至少十均值短超3%或漏标触发288 | 不含预绕梭芯及组合包，足样平均取整码精确值。少样仅无该项充分数据，不推合格，售价场景合主体
theorem threadAverage (k : Nat) :
    (threadPenalty 10 k 100 true = true ↔ k < 97) ∧
    threadMark 1 false true true false = false ∧ threadMark 2 false true false true = true ∧
    threadPenalty 9 96 100 true = false ∧ threadPenalty 10 97 100 true = false ∧ threadPenalty 10 97 100 false = true := by
  simp [threadPenalty,threadMark]
  omega

def woodRole (selected sworn year successor adjacent licensed : Bool) :=
  let current := selected && sworn && (year || !successor)
  (current,current && adjacent && licensed)
def woodPay (water : Bool) (fee : Nat) := (if water then 0 else fee,fee)
--@ 30837 30838 30844 30845 | 木材计量员任期跨年至继任选定且合格，邻镇须另证，普通司机垫费买方偿，水运登陆薪柴专句由买方付 | 合法年任选，邻镇执照依96章。woodPay首值限通常垫付，水运买方直接付为特殊句读法，不裁两项重合
theorem lumberOfficer :
    woodRole true true false false true true = (true,true) ∧ woodRole true true false true true true = (false,false) ∧
    woodRole true true true false true false = (true,false) ∧ woodPay false 3 = (3,3) ∧ woodPay true 3 = (0,3) := by decide
def lumberType (inches : Nat) := (decide (8 < inches ∧ inches < 48),inches == 48)
def woodSale (cubic load ticket selfUse : Bool) (prior : Nat) :=
  if selfUse || (cubic && !load && ticket) then 0 else if prior = 0 then 50 else if prior = 1 then 200 else 500
--@ 30839 30840 30846 | 薪柴长度八与四十八英寸均不入firewood，四十八另为cordwood；体积售禁车计且交票，码头自用排除可移除§299罚 | 交货给一般买方，selfUse只限码头自购或自卸的cord wood运至本人住处店铺，罚取单次一般违反，无改票欺诈
theorem woodUnits :
    lumberType 8 = (false,false) ∧ lumberType 9 = (true,false) ∧ lumberType 48 = (false,true) ∧
    woodSale true true true false 0 = 50 ∧ woodSale true false false false 1 = 200 ∧
    woodSale false true false true 2 = 0 ∧ woodSale false true false false 2 = 500 := by decide
def wharfTickets (excluded ticket refuses overstates : Bool) (loads : Nat) :=
  let fee := if !excluded && (!ticket || refuses || overstates) then 5*loads else 0
  (fee,fee)
def cityOrdinance (covered : Bool) (fine : Nat) := covered && decide (fine ≤ 5)
--@ 30846 30847 | 树皮码头逐车缺票、拒查或多载票司机与主各五美元，不与市售树皮条例每违最高五美元混同 | 依法磅员要求，overstates以其实测意见为准，排码头自用。另案城市条例限入市为出售燃用或制造用树皮
theorem loadsAndLaw :
    wharfTickets false false true true 2 = (10,10) ∧ wharfTickets true false true true 2 = (0,0) ∧
    wharfTickets false true false true 1 = (5,5) ∧ cityOrdinance true 5 = true ∧ cityOrdinance true 6 = false := by decide

/- Food establishment regulation. Distinguish textual availability from actual approval. -/
def manualTrained (present trainedA trainedB : Bool) := present && (trainedA || trainedB)
def jointRestaurant (n : Nat) (approvedDevice employee : Bool) :=
  restaurant n approvedDevice employee && (decide (n < 25) || employee)
--@ 30867 4370 4380 | §305D设备或人，与590.011(A)供餐时受训员工在场并读。差异当且仅至少25席、确有批准设备而无合格人在场，605.003两类均可作为训练内容 | 固定餐厅供餐、保险另足，培训特指两项明列且资质有效，不声称现实有获批设备。仅静态共同读法对照，未推位阶结论
theorem trainedOnSite (n : Nat) (approved present a b : Bool) :
    (restaurant n approved (manualTrained present a b) ≠ jointRestaurant n approved (manualTrained present a b) ↔
      25 ≤ n ∧ approved = true ∧ (present = false ∨ (a = false ∧ b = false))) ∧
    jointRestaurant 25 false (manualTrained true true false) = true ∧
    jointRestaurant 25 false (manualTrained true false true) = true := by
  refine ⟨?_,rfl,rfl⟩
  cases approved <;> cases present <;> cases a <;> cases b <;> simp [restaurant,jointRestaurant,manualTrained]
--@ 30867 4370 | 任意候选餐厅群体全体结果不变的充要条件是群体中不存在达到席数且仅设备过关者 | 结果只比较上一题两重在场门槛，若事实上根本无获批设备则自然满足，不以搜索未见公告证明不存在
theorem noAdditionalBurden (cohort : Nat → Bool → Bool → Prop) :
    (∀ n a b, cohort n a b → restaurant n a b = jointRestaurant n a b) ↔
      ¬ ∃ n, 25 ≤ n ∧ cohort n true false := by
  constructor
  · rintro same ⟨n,h,g⟩
    have e := same n true false g
    simp [jointRestaurant,restaurant,Nat.not_lt.mpr h] at e
  · intro no n a b g
    cases a <;> cases b <;> simp [jointRestaurant,restaurant]
    exact Nat.lt_of_not_ge (fun h => no ⟨n,h,g⟩)
def substitution (annex overridden approved : Bool) :=
  (!annex && !overridden,overridden && approved)
def catering (home foodException own requested copy : Bool) (delay : Nat) :=
  (!home,foodException,own || decide (delay ≤ 72),!requested || copy)
--@ 4360 4362 4369 4368 | 2013加补充不引附件，明确替代从州文，家庭制食品须590例外；住宅厨房证不能作外烩基地，跨镇先交被要求的证件副本与事后72小时通知分开 | 固定另一辖区有合格食品场所，有证非免检。foodException只针对另测家制品，own为自家餐饮场所，例均异地且正小时，通知书面
theorem cateringRules :
    substitution true false true = (false,false) ∧ substitution false true true = (false,true) ∧
    catering true false false true false 72 = (false,false,true,false) ∧
    catering false true false true true 73 = (true,true,false,true) := by decide
def certifiedManager (age failures : Nat) (cert documentation complies : Bool) :=
  (cert && decide (18 ≤ age),!cert && documentation && complies && decide (2 ≤ failures))
def successorDue (gap granted : Nat) (notified : Bool) := notified && decide (granted ≤ 60 ∧ gap ≤ 60+granted)
--@ 4361 | 现场经理成年与认证并要，两次未过含培训证明和场所合规仅可求变通；离职书面报，替补60日延不再超60 | 非FC例外，failures均培训后，另具交接条件，granted为实际准延日数，申请不等于已获准
theorem foodManager :
    certifiedManager 17 0 true true true = (false,false) ∧ certifiedManager 19 2 false true true = (false,true) ∧
    certifiedManager 19 2 false false true = (false,false) ∧ successorDue 120 60 true = true ∧
    successorDue 121 60 true = false ∧ successorDue 61 0 true = false := by decide
def drinkSource (bottled lawful system fc state : Bool) :=
  ((!bottled || lawful),!system || (fc && state))
--@ 4364 4341 4342 | 食品场所使用或出售瓶水另核500.090至094合法来源，公共供水需FC与310要求累积 | lawful含许可审批及全部转引，分测独立来源，不把瓶装与公共来源互斥
theorem twoWaterRules :
    drinkSource true false false false false = (false,true) ∧ drinkSource false false true true false = (true,false) ∧
    drinkSource true true true true true = (true,true) := by decide
def storageOrder (retail risk imminent : Bool) :=
  (if retail then !risk else !imminent,retail && risk,!retail && imminent)
--@ 4371 4355 | 地方零售封存不可能无风险保存时立即销毁，州500程序另用迫近威胁及选择；风险未达迫近时文字输出不同 | 两案各自足适用、通知和十日标签，只测已查明储存风险，三值为须准储、须销毁、可立即销毁或隔离，不作操作建议
theorem embargoAuthority :
    storageOrder true true false = (false,true,false) ∧ storageOrder false true false = (true,false,false) ∧
    storageOrder false true true = (false,false,true) ∧ storageOrder true false false = (true,false,false) := by decide
def machinePost (number company phone : Bool) (lead : Nat) :=
  (number,number && company && phone,decide (30 ≤ lead))
--@ 4372 30875 | 售货机法条要求号码标签，规章另需公司及服务电话，续牌至少提前三十日 | 各点醒目、字号样式另合规，期限自实际届期倒推，未假定所有牌满一年或自动续
theorem vendorPost :
    machinePost true true false 30 = (true,false,true) ∧ machinePost true true true 29 = (true,true,false) ∧
    machinePost true true true 30 = (true,true,true) := by decide
def suspension590 (danger posted hand mail : Bool) :=
  (danger && posted,posted && (hand || mail))
def retailHearing (urgent : Bool) (file elapsed : Nat) :=
  (decide (file ≤ 10),decide (elapsed ≤ if urgent then 3 else 10))
--@ 4373 4374 4368 | 餐饮紧急停证按授权张贴生效与送达须再手交或挂号不同，收到令十日书请，紧急三工作日、通常十日听证 | 590排400一般程序，入口张贴完整书令，mail含回执，听证申请同日收件，通常天与紧急工作日分别给值，排合意或准延，不判送达瑕疵最终效力
theorem postingEffect (p h m : Bool) :
    (suspension590 true p h m = (true,false) ↔ p = true ∧ h = false ∧ m = false) ∧
    retailHearing true 10 4 = (true,false) ∧ retailHearing true 10 3 = (true,true) ∧
    retailHearing false 10 10 = (true,true) ∧ (retailHearing false 11 4).1 = false := by decide +revert
def orders590 (other prior : Bool) (days : Nat) :=
  (!other,days,if prior then 500 else 100)
--@ 4375 30556 30998 | 餐饮规章一般定罪罚另有法定额则让位，违反命令逐日独立。§8应要求告知面包单位重的拒绝另有法条罚 | 非命令支固定另罚成立时仅不套.016(A)，后两值另案(B)日数及单次定罪上限。§10拒绝提供信息以合法请求为前提，不自动套到所有590案
theorem foodSentences :
    orders590 true false 2 = (false,2,100) ∧ orders590 false true 3 = (true,3,500) ∧
    (fun (request refused amount : Nat) => decide (0 < request ∧ 0 < refused ∧ 0 < amount ∧ amount ≤ 100)) 1 1 101 = false ∧
    (fun (request refused amount : Nat) => decide (0 < request ∧ 0 < refused ∧ 0 < amount ∧ amount ≤ 100)) 1 1 100 = true := by decide
end MA.Foods58.Foods
#print axioms MA.Foods58.Foods.gradePetitions
#print axioms MA.Foods58.Foods.jointPetition
#print axioms MA.Foods58.Foods.countVersusSize
#print axioms MA.Foods58.Foods.fruitRepresentations
#print axioms MA.Foods58.Foods.producerHearing
#print axioms MA.Foods58.Foods.potatoLabel
#print axioms MA.Foods58.Foods.cranberryMeasures
#print axioms MA.Foods58.Foods.generalGrades
#print axioms MA.Foods58.Foods.farmEvidence
#print axioms MA.Foods58.Foods.bottledLicense
#print axioms MA.Foods58.Foods.drinkRules
#print axioms MA.Foods58.Foods.waterStop
#print axioms MA.Foods58.Foods.disclosureWater
#print axioms MA.Foods58.Foods.bulkRecords
#print axioms MA.Foods58.Foods.enrichedLoaf
#print axioms MA.Foods58.Foods.bakingOffences
#print axioms MA.Foods58.Foods.checkoutTransition
#print axioms MA.Foods58.Foods.printingGap
#print axioms MA.Foods58.Foods.boundaryAlternatives
#print axioms MA.Foods58.Foods.scannerServiceLag
#print axioms MA.Foods58.Foods.firstItem
#print axioms MA.Foods58.Foods.receiptsAndSigns
#print axioms MA.Foods58.Foods.registerThreshold
#print axioms MA.Foods58.Foods.priceListDifference
#print axioms MA.Foods58.Foods.scannerInspection
#print axioms MA.Foods58.Foods.priceInspectionChannels
#print axioms MA.Foods58.Foods.shelfHours
#print axioms MA.Foods58.Foods.labelSize
#print axioms MA.Foods58.Foods.fishPack
#print axioms MA.Foods58.Foods.netContentsCharge
#print axioms MA.Foods58.Foods.differentGuarantors
#print axioms MA.Foods58.Foods.maltBarrels
#print axioms MA.Foods58.Foods.flourLots
#print axioms MA.Foods58.Foods.trueNet
#print axioms MA.Foods58.Foods.shortageVenue
#print axioms MA.Foods58.Foods.wheatDelivery
#print axioms MA.Foods58.Foods.grainOffice
#print axioms MA.Foods58.Foods.milkAndFarm
#print axioms MA.Foods58.Foods.gradePriority
#print axioms MA.Foods58.Foods.rawAndFinished
#print axioms MA.Foods58.Foods.pureLabel
#print axioms MA.Foods58.Foods.reportAge
#print axioms MA.Foods58.Foods.farmIssue
#print axioms MA.Foods58.Foods.farmReview
#print axioms MA.Foods58.Foods.monthlyShortage
#print axioms MA.Foods58.Foods.brokerLiability
#print axioms MA.Foods58.Foods.importGate
#print axioms MA.Foods58.Foods.nonstandard
#print axioms MA.Foods58.Foods.equipmentFees
#print axioms MA.Foods58.Foods.farmCompetence
#print axioms MA.Foods58.Foods.competenceOffice
#print axioms MA.Foods58.Foods.milkTown
#print axioms MA.Foods58.Foods.producerClocks
#print axioms MA.Foods58.Foods.samplesOffences
#print axioms MA.Foods58.Foods.localDealer
#print axioms MA.Foods58.Foods.bondScreen
#print axioms MA.Foods58.Foods.payPeriods
#print axioms MA.Foods58.Foods.bondDistribution
#print axioms MA.Foods58.Foods.receiverRecords
#print axioms MA.Foods58.Foods.receiverFine
#print axioms MA.Foods58.Foods.scopeOfFees
#print axioms MA.Foods58.Foods.dairyVessels
#print axioms MA.Foods58.Foods.plantWorkflow
#print axioms MA.Foods58.Foods.mixtureAndImport
#print axioms MA.Foods58.Foods.reciprocalPurchase
#print axioms MA.Foods58.Foods.certificationCycle
#print axioms MA.Foods58.Foods.interstateList
#print axioms MA.Foods58.Foods.margarineSale
#print axioms MA.Foods58.Foods.imitationSales
#print axioms MA.Foods58.Foods.renewedButter
#print axioms MA.Foods58.Foods.complaintVsSeal
#print axioms MA.Foods58.Foods.lardText
#print axioms MA.Foods58.Foods.namedCheese
#print axioms MA.Foods58.Foods.dessertRoutes
#print axioms MA.Foods58.Foods.dessertInspection
#print axioms MA.Foods58.Foods.dessertReview
#print axioms MA.Foods58.Foods.frozenLabels
#print axioms MA.Foods58.Foods.dessertReading
#print axioms MA.Foods58.Foods.cabinetConsent
#print axioms MA.Foods58.Foods.productStandards
#print axioms MA.Foods58.Foods.frozenSanctions
#print axioms MA.Foods58.Foods.plantVariance
#print axioms MA.Foods58.Foods.rollingDecision
#print axioms MA.Foods58.Foods.butterMinimum
#print axioms MA.Foods58.Foods.lockers
#print axioms MA.Foods58.Foods.warehousePowers
#print axioms MA.Foods58.Foods.warehouseTransfers
#print axioms MA.Foods58.Foods.storageSigns
#print axioms MA.Foods58.Foods.coldEnforcement
#print axioms MA.Foods58.Foods.nameAndGrade
#print axioms MA.Foods58.Foods.fishDating
#print axioms MA.Foods58.Foods.fishSale
#print axioms MA.Foods58.Foods.lobsterLabels
#print axioms MA.Foods58.Foods.baitQuantity
#print axioms MA.Foods58.Foods.landingFees
#print axioms MA.Foods58.Foods.catchInspection
#print axioms MA.Foods58.Foods.rectangularTension
#print axioms MA.Foods58.Foods.reliefBand
#print axioms MA.Foods58.Foods.roundingPolicy
#print axioms MA.Foods58.Foods.produceContainer
#print axioms MA.Foods58.Foods.berryQuantities
#print axioms MA.Foods58.Foods.eggsPermit
#print axioms MA.Foods58.Foods.twoDozen
#print axioms MA.Foods58.Foods.eggEnforcement
#print axioms MA.Foods58.Foods.brokenEggs
#print axioms MA.Foods58.Foods.bakeryBoxes
#print axioms MA.Foods58.Foods.bakeryReturns
#print axioms MA.Foods58.Foods.unwrapped
#print axioms MA.Foods58.Foods.breadSamples
#print axioms MA.Foods58.Foods.bakeryRoom
#print axioms MA.Foods58.Foods.bakeShop
#print axioms MA.Foods58.Foods.animalScope
#print axioms MA.Foods58.Foods.beefWeights
#print axioms MA.Foods58.Foods.sausageLabels
#print axioms MA.Foods58.Foods.inspectionAuthority
#print axioms MA.Foods58.Foods.meatRegulations
#print axioms MA.Foods58.Foods.spoiledSale
#print axioms MA.Foods58.Foods.localSeizure
#print axioms MA.Foods58.Foods.livePermits
#print axioms MA.Foods58.Foods.tins
#print axioms MA.Foods58.Foods.icePrices
#print axioms MA.Foods58.Foods.iceProceedings
#print axioms MA.Foods58.Foods.vinegarAmounts
#print axioms MA.Foods58.Foods.vinegarContainer
#print axioms MA.Foods58.Foods.vinegarProcess
#print axioms MA.Foods58.Foods.hearingVinegar
#print axioms MA.Foods58.Foods.guarantyScope
#print axioms MA.Foods58.Foods.detainedFood
#print axioms MA.Foods58.Foods.deliveryAndPlace
#print axioms MA.Foods58.Foods.shellfishAnswer
#print axioms MA.Foods58.Foods.boardScope
#print axioms MA.Foods58.Foods.rolePurpose
#print axioms MA.Foods58.Foods.halibutName
#print axioms MA.Foods58.Foods.workerContact
#print axioms MA.Foods58.Foods.mealAssistance
#print axioms MA.Foods58.Foods.transportedBaking
#print axioms MA.Foods58.Foods.homeKitchen
#print axioms MA.Foods58.Foods.wholesaleJuice
#print axioms MA.Foods58.Foods.administrativePowers
#print axioms MA.Foods58.Foods.curePetition
#print axioms MA.Foods58.Foods.emergencyHearing
#print axioms MA.Foods58.Foods.substitutedCharge
#print axioms MA.Foods58.Foods.cigaretteRules
#print axioms MA.Foods58.Foods.disclosureBarrier
#print axioms MA.Foods58.Foods.vendingLicense
#print axioms MA.Foods58.Foods.machineAppeal
#print axioms MA.Foods58.Foods.applianceLabels
#print axioms MA.Foods58.Foods.moldStorage
#print axioms MA.Foods58.Foods.beveragePack
#print axioms MA.Foods58.Foods.glassRefund
#print axioms MA.Foods58.Foods.tenderMaximum
#print axioms MA.Foods58.Foods.plasticCode
#print axioms MA.Foods58.Foods.depositAccounting
#print axioms MA.Foods58.Foods.charityReading
#print axioms MA.Foods58.Foods.sharedMeals
#print axioms MA.Foods58.Foods.finishingScope
#print axioms MA.Foods58.Foods.establishmentScope
#print axioms MA.Foods58.Foods.sevenDays
#print axioms MA.Foods58.Foods.meatDecisions
#print axioms MA.Foods58.Foods.meatCommerce
#print axioms MA.Foods58.Foods.reportingCases
#print axioms MA.Foods58.Foods.gameRoute
#print axioms MA.Foods58.Foods.seafoodChain
#print axioms MA.Foods58.Foods.labelingCount
#print axioms MA.Foods58.Foods.hayOffice
#print axioms MA.Foods58.Foods.seedWeights
#print axioms MA.Foods58.Foods.coalMeasures
#print axioms MA.Foods58.Foods.coalReceipt
#print axioms MA.Foods58.Foods.measurePacks
#print axioms MA.Foods58.Foods.dualWeight
#print axioms MA.Foods58.Foods.defectiveBag
#print axioms MA.Foods58.Foods.condemnedCoal
#print axioms MA.Foods58.Foods.packedCoal
#print axioms MA.Foods58.Foods.furnaceEnforcement
#print axioms MA.Foods58.Foods.limeMarking
#print axioms MA.Foods58.Foods.limeTransfer
#print axioms MA.Foods58.Foods.nailsAndMarks
#print axioms MA.Foods58.Foods.coinOperation
#print axioms MA.Foods58.Foods.threadAverage
#print axioms MA.Foods58.Foods.lumberOfficer
#print axioms MA.Foods58.Foods.woodUnits
#print axioms MA.Foods58.Foods.loadsAndLaw
#print axioms MA.Foods58.Foods.trainedOnSite
#print axioms MA.Foods58.Foods.noAdditionalBurden
#print axioms MA.Foods58.Foods.cateringRules
#print axioms MA.Foods58.Foods.foodManager
#print axioms MA.Foods58.Foods.twoWaterRules
#print axioms MA.Foods58.Foods.embargoAuthority
#print axioms MA.Foods58.Foods.vendorPost
#print axioms MA.Foods58.Foods.postingEffect
#print axioms MA.Foods58.Foods.foodSentences

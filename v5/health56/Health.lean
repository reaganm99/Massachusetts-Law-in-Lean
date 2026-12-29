import Std
namespace MA.Health56.Health
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section109A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section111A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section111B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section116A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section121A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section121B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section127P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section128A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section128G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section128H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section142O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section150A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section150A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section150B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section153
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section154
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section160G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section162
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section163
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section164
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section165
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section167
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section168
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section169
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section170
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section171
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section173A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section173B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section174
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section174A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section175
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section183
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section184
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section184A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section184B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section184C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section185
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section186
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section186A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section186B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section187
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section188
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section189A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section190
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section191
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section192A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section192B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section196
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section197
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section197A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section197B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section197C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section197D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section198
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section199
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section199A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section199B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section206A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section207
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section208
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section209
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section210
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section211
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section212
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section213
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section214
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section215
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section216
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section218
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section220
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section220A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section221
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section224
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section225
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section226
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section228
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section230
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section232
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section235
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section236
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section237
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section238
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section239
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section240
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section241
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section242
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section243
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section244
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section245
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section249
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25B%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25C%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25N%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25N%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section27B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section27C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section27D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section27E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section27F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section2K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section31D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section31E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4M1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section4O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section57B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section57C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section57D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section63A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section63B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section64M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section69L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section6E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section73A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section73B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section78A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section81A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section83A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section83B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section85A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section8C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section91C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section96A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section99
-- https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers

-- 法律限定和救济；原文列举的机构身份与专业判断作为输入。
def warrantSteps (warrant directed namedPlace cleared : Bool) :=
  (warrant && directed,warrant && namedPlace,warrant && !cleared)
def assistCeiling (ordered refused : Bool) := if ordered && refused then 10 else 0
--@ 31324 31325 | 同一有效令状，指令下可征用场所不表示可破入未列场所；主管机关认为已无感染后不再以本款留置；拒助上限十元 | 限前条所涉令状且明确要求征用适切场所，破入仅核地点，拒助含怠于协助，未评宪法限制或实际裁量
theorem placeNotListed (cleared : Bool) :
    warrantSteps true true false cleared = (true,false,!cleared) ∧
    assistCeiling false true = 0 ∧ assistCeiling true true = 10 := by decide +revert

def boardAction (formal equivalent : Bool) := formal || (!formal && equivalent)
def municipalCosts (authority ownerPays destroyed seized : Bool) :=
  (authority && !ownerPays,authority && destroyed,seized)
def propertyLimit (destroyed : Bool) (amount : Nat) := destroyed && decide (amount ≤ 50)
--@ 31322 31326 31327 | 无卫生局但有同权官员时，费用可定由所有人负担，销毁家具可酌补至五十元，另征用仓库所在地镇仍须公正补偿 | §1兜底定义无相反上下文，固定合法行使职权；三位分别为镇负费用、销毁酌补权、征用强制补偿，非同一物
theorem separateReimbursement (equiv : Bool) :
    municipalCosts (boardAction false equiv) true true true = (false,equiv,true) ∧
    municipalCosts (boardAction true false) false false true = (true,false,true) ∧
    propertyLimit true 50 = true ∧ propertyLimit true 51 = false := by decide +revert

def noticeFault (obstruct handle willful empowered : Bool) :=
  obstruct || (handle && willful && !empowered)
def noticeForfeit (notice hospitalBreach : Bool) (fine : Nat) :=
  (notice || hospitalBreach) && decide (10 ≤ fine ∧ fine ≤ 100)
--@ 31328 31329 | 妨碍公告与擅自故意处理已张贴公告择一，另有接近指定场所违反相关规章亦入十至一百美元区间 | 分测单项行为，前者危险疾病存在且合法公告，后者已满足§95场所及行为人关系，不要求其是医师
theorem healthNotice (blocked : Bool) :
    noticeFault blocked true true true = blocked ∧ noticeFault false true true false = true ∧
    noticeFault false true false false = false ∧ noticeForfeit true false 10 = true ∧
    noticeForfeit false true 100 = true ∧ noticeForfeit false true 9 = false ∧ noticeForfeit true false 101 = false := by
  decide +revert

def travelBreach (warned licensed directReturn : Bool) :=
  warned && !licensed && !directReturn
def bodyPermit (cause safety : Bool) := cause && safety
--@ 31330 31331 | 被指定人警告后无证继续旅行的直接原路返州例外，仅属旅客；遗体移运发证须死亡地证明兼具死因与安全内容 | 外州受影响地区入境者，directReturn限最直接返原州，遗体另限法定死因和适格发证机关，其余移运规则另查
theorem separateTravel (warned directReturn : Bool) :
    travelBreach warned false directReturn = (warned && !directReturn) ∧
    travelBreach warned true directReturn = false ∧ bodyPermit true false = false ∧ bodyPermit false true = false := by
  decide +revert

def prisonActions (inmates town judicial recovered : Bool) :=
  let danger := inmates || town
  (danger,danger && judicial,danger && recovered)
def endSentence (infectious dangerous symptomsGone safeRelease : Bool) :=
  (infectious || dangerous,symptomsGone && safeRelease)
--@ 31332 31356 | 医师判断仅危及居民亦须书面转移，司法羁押另交法院；期满法定情形或医师认为危险均触后续照护，结束的双条件不可择一 | §108限狱内患病及已依法转移者，恢复后原羁押未满；§121另测已届满病例，医师判断外定，未推导强制措施的宪法效力
theorem transferAndRelease (judicial : Bool) :
    prisonActions false true judicial true = (true,judicial,true) ∧
    endSentence false true true false = (true,false) ∧ endSentence true false false true = (true,false) ∧
    endSentence false true true true = (true,true) := by decide +revert

def ordinaryReport (doctor tb special infantEye : Bool) :=
  let covered := !special || infantEye
  (!doctor && covered,doctor && !tb && covered)
--@ 31333 31342 | 医师在场令户主免普通报告不代表医师必走普通路径；排除婴儿眼病时结核排除医师普通路径而性病排除两者 | 固定危险疾病知情与医生实际探视一致，户主身份已足，结核与法定性病无重叠，保留特别报告规章
theorem specialNotSilent (doctor : Bool) :
    ordinaryReport doctor false true false = (false,false) ∧
    ordinaryReport doctor true false false = (!doctor,false) ∧
    ordinaryReport doctor false true true = (!doctor,doctor) := by decide +revert

def infantEyeNotice (young inflamed swollen red discharge : Bool) :=
  young && ((inflamed && swollen && red) || discharge)
def eyeDeadlines (birthElapsed reportElapsed : Nat) (written : Bool) :=
  (decide (birthElapsed ≤ 120),written && decide (reportElapsed ≤ 360))
--@ 31334 31336 31342 | 未满两周异常分泌物独立触发，炎症肿胀缺红不足该组合；两小时与六小时各有起点，医师报告另须立即 | 亲自接生医师与照管者分列，计时单位分钟，第二项从出现症状起算；未把照管者期限给医师
theorem independentClocks :
    infantEyeNotice true false false false true = true ∧ infantEyeNotice true true true false false = false ∧
    infantEyeNotice true true true true false = true ∧ eyeDeadlines 120 361 true = (true,false) ∧
    eyeDeadlines 121 360 true = (false,true) ∧ eyeDeadlines 120 100 false = (true,false) := by decide

def caseReview (written authorized identifies studyIdentification : Bool) :=
  (written,authorized && !identifies,authorized && !studyIdentification)
def cpNotice (knows cause cityReport : Bool) := (knows || cause) && !cityReport
--@ 31338 31343 31344 | 雷耶病例外发记录本身不得识别，肿瘤条款研究不得识别；脑瘫有理由相信也须地方书面通知，记录不开放 | 固定前二项为分别列举的书面请求与授权研究；第三位只测研究成果不识别，不能推导可披露可识别记录，另守§70等
theorem studyConfidentiality (id study : Bool) :
    ((caseReview false true id study).2.1 ≠ (caseReview false true id study).2.2 ↔ id ≠ study) ∧
    (caseReview false true false false).1 = false ∧ (caseReview true false false false).1 = true ∧
    cpNotice false true false = true ∧ cpNotice false false false = false := by decide +revert

def prenatalReview (monthDay : Nat) (screenedOut included rxAssessment stakeholder : Bool) :=
  (decide (monthDay ≤ 401) && (!screenedOut || included),rxAssessment && stakeholder)
--@ 31340 31341 | 四月一日年报不得漏审已筛出记录；配套规章须覆盖处方暴露评估并有相关经历者参与，不将可选采数当成必备 | 有效月日MMDD，限指定婴儿及相关报告；其余会商、报告对象及主题已足，不推导个别虐待报告责任
theorem screenedOutStillReviewed :
    prenatalReview 401 true false true true = (false,true) ∧
    prenatalReview 401 true true true false = (true,false) ∧
    prenatalReview 402 true true false true = (false,false) := by decide

def boardDelay (hours : Nat) (accepted willful gross otherwiseValid : Bool) :=
  let late := decide (24 < hours)
  (late,late && accepted && (willful || gross),otherwiseValid)
--@ 31346 31347 31348 | 卫生局收报后逾二十四小时不当然使受任人受罚，须受任且故意或重大过失；逾报不单独消灭镇的有效费用请求 | 固定本地已申报危险病且收件人负责，故意项含故意拒绝或怠忽，学校委员会即时通知另计
theorem claimPreserved (h : Nat) (accepted gross : Bool) :
    boardDelay h accepted false gross true =
      (decide (24 < h),decide (24 < h) && accepted && gross,true) ∧
    boardDelay 24 true true true true = (false,false,true) ∧ boardDelay 25 false true true true = (true,false,true) := by
  simp [boardDelay]

def chargeRoute (tb minor able townPaid : Bool) :=
  (!tb && able && minor,!tb && able && !minor,!tb && able && townPaid)
--@ 31349 31350 | 非结核法定卫生费用依有能力的未成年人父母或成年人本人分流，镇已垫付且存在个人责任可循合同追偿 | able按父母或本人判，镇垫付为同一可追费用；排除无力支付和长期无固定居所分支，第三位仅本路径
theorem liableParty (minor : Bool) :
    chargeRoute false minor true true = (minor,!minor,true) ∧
    chargeRoute true minor true true = (false,false,false) := by decide +revert

def rheumatism (months simultaneous : Nat) := months ≤ 6 ∧ simultaneous ≤ 25
--@ 31351 | 六个月与同时二十五人是独立上限，个案在限内不补正超员 | 限慢性风湿病且行政规则满足，权限不是必须提供
theorem concurrentRheumatism :
    rheumatism 6 25 ∧ ¬rheumatism 7 24 ∧ ¬rheumatism 5 26 := by unfold rheumatism; decide

def clinicSupport (unablePrivate unableTrip minor volunteer : Bool) :=
  (unablePrivate && unableTrip,minor && volunteer)
def protectedWard (taxed publicSpecial penalOnly : Bool) :=
  taxed && (!publicSpecial || penalOnly)
--@ 31352 31353 | 不能支付私人照护且无力负担往返者服务含交通；仅有监狱附属专院不能排除税资普通医院不歧视，允许单设病房 | 固定法定疾病与适格服务，未成年人自愿就诊仅就本条侵害认定，penalOnly指所有公费专院仅此类
theorem transportAndEquality :
    clinicSupport true false true true = (false,true) ∧ clinicSupport true true true false = (true,false) ∧
    protectedWard true true true = true ∧ protectedWard true true false = false ∧
    protectedWard true false false = true := by decide

def secretFine (order official repeatOffense : Bool) :=
  if order || official then 0 else if repeatOffense then 100 else 50
--@ 31354 | 无适格司法命令又无专员认可公务需要的披露，初犯与再犯罚款上限差五十美元 | 固定为持有或可接触法定记录者披露，零表未触本条，不视为公共记录
theorem officialAccess (order official : Bool) :
    secretFine order official true - secretFine order official false =
      if order || official then 0 else 50 := by decide +revert


def pregnancyLimit (physicians : Nat) := min physicians 1
def partnerRule (eligible profession suitable : Bool) := eligible && profession && suitable
--@ 31357 31358 | 孕期首检法定义务人数不因多医师而超一；另行伴侣治疗授权规章对资格和适合性均有限制 | 只算同一孕期负责医师上限；伴侣条为制定授权规章的范围，固定已诊断且适格病种，不直接推定处方权
theorem separateMedicalRoles :
    pregnancyLimit 3 = 1 ∧ pregnancyLimit 0 = 0 ∧
    partnerRule true false true = false ∧ partnerRule false true true = false ∧ partnerRule true true true = true := by decide

def reportEvidence (reportedByDPH board housing listedCity custodian proceeding : Bool) :=
  proceeding && custodian && (reportedByDPH || board || (housing && listedCity))
def evasion (order conveyed intent : Bool) (fine months : Nat) :=
  order && conveyed && intent && decide (fine ≤ 2000 ∧ months ≤ 12)
--@ 31373 31383 | 特列三市房检机构调查真本在§127C程序具初证效力；产权转移即使有亲属或价格证据仍另查规避故意 | 两项证据作用分读，规避限已列命令，罚金刑期可并处但仅测上限，不从价格关系自动推故意
theorem evidenceNotResult (listed : Bool) :
    reportEvidence false false true listed true true = listed ∧ reportEvidence true false false false false true = false ∧
    evasion true true false 2000 12 = false ∧ evasion true true true 2000 12 = true ∧ evasion true true true 2001 1 = false := by
  decide +revert

def environmentFreeze (gapMonths : Nat) (pending endorsed : Bool) (elapsedMonths : Nat) :=
  decide (gapMonths ≤ 7) && (pending || (endorsed && decide (elapsedMonths < 36)))
def applyFirst (frozen first changed : Bool) := if frozen then first else changed
--@ 31384 | 初案后七个月内交正式案且处理中含上诉或背书后三年内，后修环境规范不改变该案适用结果；错用新规则的差集可精确描述 | 固定规则位于初案与正式案之间变化，按日历周年半开区间测试，期满等号的法律计期另核；不涉分割批准与否
theorem firstSubmission (gap elapsed : Nat) (pending endorsed first changed : Bool) :
    (applyFirst (environmentFreeze gap pending endorsed elapsed) first changed ≠ changed) ↔
      gap ≤ 7 ∧ (pending = true ∨ (endorsed = true ∧ elapsed < 36)) ∧ first ≠ changed := by
  cases first <;> cases changed <;> simp [applyFirst,environmentFreeze] <;> grind

def demolitionFill (adopted uniform sanitary : Bool) := adopted && !(uniform && sanitary)
def nuisanceOrders (convicted openMatter : Bool) := (convicted,openMatter)
--@ 31386 31390 31391 | 拆除后平整要求取决于地方采纳，平整不等于卫生填筑；妨害公卫未定罪的起诉前或在审可禁制却不能凭§129令被告付清除费 | 前项固定有效地方规则；后项固定法定公害，openMatter限两类阶段未终结且无禁令解除，区分可裁量救济
theorem pendingProsecution (policy : Bool) :
    demolitionFill policy true false = policy ∧ demolitionFill true true true = false ∧
    nuisanceOrders false true = (false,true) ∧ nuisanceOrders true false = (true,false) := by decide +revert

def campNotice (current posted exitRight separate english spanish : Bool) :=
  current && posted && exitRight && (!separate || (english && spanish))
def bilingualCopy (english spanish conspicuous : Bool) := english && spanish && conspicuous
def complaintDeadline (forwarding investigation : Nat) :=
  forwarding + investigation ≤ 30
--@ 31388 31389 3831 | 农工营当前入住证公示仍须出入权与分住者双语探视权告知，规章副本须另双语醒示；地方转送不重启投诉三十日 | 证件与告知合规合取，不推定告知缺陷自动撤证；书面投诉按首次提交起，无故延误仍另违反立即转送和尽速查
theorem bilingualCertificate :
    campNotice true true true true true false = false ∧ campNotice true true false false true true = false ∧
    campNotice true true true true true true = true ∧ bilingualCopy true false true = false ∧
    bilingualCopy true true false = false ∧ ¬complaintDeadline 2 29 ∧ complaintDeadline 0 30 := by
  unfold complaintDeadline
  decide

def termination (contact workerSays departmentOfficial : Bool) :=
  contact && workerSays && !departmentOfficial
def visitFault (requiresPresence blocksIncidental : Bool) := requiresPresence || blocksIncidental
--@ 3822 3824 3825 3826 3829 | 与两工人联系，甲本人明示终止不波及乙，部门维权来访不受终止限制；拒绝私下交谈或一律挡附带邻接使用构成缺陷 | 固定分住、合规时段、无独立拒绝事由，workerSays为本人向访客口头表示，普通接待在住所，部门人员目的依法
theorem individualTermination (b : Bool) :
    (termination true true false,termination true b false) = (true,b) ∧
    termination true true true = false ∧ visitFault true false = true ∧ visitFault false true = true := by decide +revert

def salesGround (gain alternative : Bool) := !gain || alternative
def mistakenSales (gain alternative : Bool) := !gain && alternative
--@ 3830 | 仅推销员身份时，经营者无直接间接商业利益或另有合理来源任一即支持本款拒入许可，误并取漏放恰在两条件异值 | 独立核.500(C)禁止纯身份歧视，此处固定无该事由，比较的是法律授权集合，不要求拒入
theorem commercialXor (gain alt : Bool) :
    (salesGround gain alt ≠ mistakenSales gain alt) ↔ (!gain) ≠ alt := by decide +revert

def excludeSales (gain other identityOnly : Bool) :=
  salesGround gain other && !identityOnly
def extraPermission (operatorApproval priorRequest waiver : Bool) :=
  operatorApproval && priorRequest && !waiver
def ordinaryVisit (contact personallyTerminated : Bool) := contact && !personallyTerminated
def invalidRefusal (contact ended asksID blocksForID : Bool) :=
  ordinaryVisit contact ended && asksID && blocksForID
--@ 3827 3828 3830 | 经营者审批、工人先邀、合同弃权均非普通访客门槛；可问合理身份证明而不得据此拒入；另有来源也不许仅依受保护身份拒入 | 普通非推销来访固定满足.020和时间且无本人终止；推销员拒绝依据另判，不为混合动机下结论
theorem noContractWaiver (a i w : Bool) :
    (ordinaryVisit true false ≠ extraPermission a i w ↔ a = false ∨ i = false ∨ w = true) ∧
    invalidRefusal true false true true = true ∧ invalidRefusal true false true false = false ∧
    excludeSales true true true = false ∧ excludeSales true true false = true := by decide +revert

def regionOK (towns : Nat) (linked joint approval : Bool) :=
  decide (2 ≤ towns) && linked && joint && approval
def districtShare (valuationShare populationShare advance : Nat) :=
  (valuationShare + populationShare)/2 - advance
--@ 31396 31397 | 联合申请且获准仍须两以上相邻地方；按半估值半人口分摊，预缴抵扣可抵至零 | 限§142C另设区转引§142B的筹资方式，两项输入为各自独立分摊全额且总数为偶数，不裁定舍入或超缴退款
theorem districts :
    regionOK 2 false true true = false ∧ regionOK 1 true true true = false ∧ regionOK 2 true true true = true ∧
    districtShare 80 40 15 = 45 ∧ districtShare 80 40 60 = 0 := by decide

def airCase (daysTouched : Nat) (objection hearingOrder : Nat) (hearingChance : Bool) :=
  (25000 * daysTouched,decide (objection ≤ 10),hearingChance && decide (hearingOrder ≤ 60))
--@ 31395 31398 31399 | 同一连续违法跨两日期仅部分日亦按两次计民罚上限；公共机关停止令异议十日、受影响业主调整申请终局令六十日分别起算 | 单一§142A许可违法选民罚，另两事件各依法适格，最后一项还须给公开听证机会，未定罚或刑民累加
theorem partialDays :
    airCase 2 10 61 true = (50000,true,false) ∧ airCase 1 11 60 true = (25000,false,true) ∧
    airCase 1 10 50 false = (25000,true,false) := by decide

def aircraftFine (drainFuel emergency : Bool) (amount : Nat) :=
  drainFuel && !emergency && decide (250 ≤ amount ∧ amount ≤ 750)
--@ 31400 | 法定余油排放仅非紧急时入二百五十至七百五十美元范围 | 已允许从航空器排入大气，drainFuel含起停后指定容器内余油
theorem emergencyException (amount : Nat) :
    aircraftFine true true amount = false ∧
    (aircraftFine true false amount = true ↔ 250 ≤ amount ∧ amount ≤ 750) := by simp [aircraftFine]

def trees (md : Nat) (permit supervised : Bool) :=
  decide (1226 ≤ md ∨ md ≤ 107) && permit && supervised
def ceremony (used hours : Nat) (eligible supervised : Bool) :=
  decide (used = 0 ∧ hours ≤ 12) && eligible && supervised
def farmExemption (qualifying chief : Bool) := qualifying && chief
--@ 31401 31402 31406 | 圣诞树许可跨年窗及监管、纪念活动每年一证十二小时、合格农业情形可口头许可须分别判断 | 三种互斥事实，有效月日MMDD按含端点，纪念活动木材事件及地方授权另足，农业许可仅依法定天气判断，不解除其他安全义务
theorem exceptionsNotShared :
    trees 1226 true true = true ∧ trees 107 true true = true ∧ trees 108 true true = false ∧
    trees 101 true false = false ∧ ceremony 1 8 true true = false ∧ ceremony 0 13 true true = false ∧
    ceremony 0 12 true true = true ∧ farmExemption true true = true ∧ farmExemption true false = false := by decide

def priorDecision (hearing noGain federalChanged californiaChanged : Bool) :=
  hearing && noGain && !federalChanged && !californiaChanged
def inspectorQualified (trained licensed certified otherwiseOk : Bool) :=
  trained && licensed && certified && otherwiseOk
--@ 31405 31407 | 既有不采加州标准决定仅在两制未变时延续；检验人员持照不能代替环保部门认证 | 固定联邦允许实施年度，书面认定与实质证据齐且无暂缓；检验员仅比较定义，不涉设施许可或后续标准现状
theorem notPermanent (f c : Bool) :
    priorDecision true true f c = (!f && !c) ∧ inspectorQualified true true false true = false ∧
    inspectorQualified true true true true = true := by decide +revert

def earlyEmission (states : Nat) := 3 ≤ states
def limitedShutdown (marked removed rest failedAnnual : Bool) :=
  (marked && removed && rest,failedAnnual)
--@ 31408 31409 | 2003年5月1日前提前采纳权三州门槛；另行Stage II故障满足三项限制亦保留年检未过的全场停业要求权限 | 前者为历史过渡，后者只测规章权限边界，未断言现行设备要求或年检失败必停
theorem airLegacy :
    ¬earlyEmission 2 ∧ earlyEmission 3 ∧ limitedShutdown true true true true = (true,true) ∧
    limitedShutdown true false true false = (false,false) := by unfold earlyEmission; decide


def nuisanceRemedy (assigned harm complaint propertyInjury : Bool) :=
  (assigned && harm && complaint,assigned && harm && propertyInjury)
def assignmentAppeal (days : Nat) (heard : Bool) := decide (days ≤ 60) && heard
def orderAppeal (days : Nat) (mistake violation : Bool) :=
  decide (days ≤ 3) || (decide (days ≤ 30) && mistake && !violation)
--@ 31410 31411 31412 31414 | 选址后妨害可由无自身财产损害者提出法院请求，个人赔偿另须受损；选址六十日救济与禁令陪审三日有别 | 到期起算分别按选址和送达；heard为行政变更要有听证，非上诉先决条件，特别延期需法院认定错误或事故且无违反
theorem anyoneComplains :
    nuisanceRemedy true true true false = (true,false) ∧ nuisanceRemedy true true false true = (false,true) ∧
    assignmentAppeal 60 true = true ∧ orderAppeal 60 true false = false ∧
    orderAppeal 30 true false = true ∧ orderAppeal 30 true true = false := by decide

def disobedience (hours : Nat) (prohibited approved : Bool) :=
  let breach := prohibited && !approved
  (breach,breach && decide (24 ≤ hours),approved)
def verdictOutcome (accepted annulled affirmed authorization : Bool) :=
  (accepted && affirmed,accepted && annulled && !authorization,
    accepted && !affirmed && (!annulled || authorization))
--@ 31413 31414 31415 31416 31419 | 未经特准违令一天前可已触发驳回却未达到二十四小时罚则；特准暂缓行政后续并使撤销时转为费用裁量 | 已依法送达§143禁令且程序进行中，hours为持续违令整小时；另设裁决已获接纳，结果为维持归镇费用、撤销必赔、无赔费用裁量
theorem dismissalBeforeFine (h : Nat) :
    disobedience h true false = (true,decide (24 ≤ h),false) ∧ disobedience h true true = (false,false,true) ∧
    verdictOutcome true true false false = (false,true,false) ∧ verdictOutcome true true false true = (false,false,true) ∧
    verdictOutcome true false true false = (true,false,false) := by simp [disobedience,verdictOutcome]

def sitePreferences (existing regional : Bool) (feet : Nat) :=
  (!existing,!regional,decide (feet ≤ 2640))
def chapter21D (agency publicHearing assignedLocal assignedState publicNotice : Bool) :=
  publicHearing && (assignedLocal || (agency && assignedState)) && publicNotice
--@ 31421 31422 | 普通新设施的两项优先与半英里影响审查分列；第21D章定义的设施另走§150B，州机关经部指定也需公告 | §150A½为制定标准须考虑因素，非自动拒绝，§150B固定地方区划及其他要求足，部门指环保部门
theorem siting :
    sitePreferences true false 2640 = (false,true,true) ∧ sitePreferences false true 2641 = (true,false,false) ∧
    chapter21D true true false true false = false ∧ chapter21D true true false true true = true ∧
    chapter21D false true false true true = false := by decide

def noxiousSite (historic enlarged permission hearing : Bool) :=
  if historic then !enlarged || permission else permission && hearing
def restraint (unauthorized desistOrder : Bool) (fullMonths : Nat) :=
  (unauthorized || desistOrder,if unauthorized then 200 * fullMonths else 0)
def renderingFee (localRule : Bool) (month dollars : Nat) :=
  month = 3 ∧ dollars ≤ if localRule then 10 else 1
--@ 31423 31424 31425 31426 | 1871年5月8日旧址原使用人扩建不免书面许可；未授权使用可禁制且两整月没收上限400美元，三月年证收费地方另定仍限十元 | 假定均为法定行业，独立测地权与年度行业申请，§152不足月按比例另算，§153法院权限非必然裁判
theorem historicSite :
    noxiousSite true false false false = true ∧ noxiousSite true true false true = false ∧
    noxiousSite false false true false = false ∧ restraint true false 2 = (true,400) ∧
    renderingFee true 3 10 ∧ ¬renderingFee false 3 2 ∧ ¬renderingFee true 4 1 := by unfold renderingFee; decide

def stables (city : Bool) (population horses : Nat) :=
  (city || decide (5000 < population),!city && decide (population ≤ 5000 ∧ 4 < horses))
def urbanHire (distance : Nat) (authorized1891 consent : Bool) :=
  decide (distance ≤ 200) && !authorized1891 && !consent
def stableAmounts (days months : Nat) := (days*5,months*50)
--@ 31427 31428 31429 31430 | 镇人口五千与五千零一触发不同马厩分支，城市出租马厩邻近礼拜处另查书面同意，按日定额和按月上限有别 | 固定§155无1895年原权例外，§156仅1891年5月17日合法范围延续，三日与一整月各单项违法，不累加
theorem horseBoundary :
    stables false 5000 4 = (false,false) ∧ stables false 5000 5 = (false,true) ∧
    stables false 5001 4 = (true,false) ∧ stables true 4000 4 = (true,false) ∧
    urbanHire 199 false false = true ∧ urbanHire 199 true false = false ∧ stableAmounts 3 1 = (15,50) := by decide

def freeOffer (prescription canPay : Bool) := prescription && !canPay
def agencyRoles (agreed barn swine unhealthy : Bool) := (agreed,barn && swine && unhealthy)
--@ 31417 31418 31432 | 风湿热恢复者免费供应须有处方且无支付能力；州部门对动物卫生部门约定服务权限不代替已知猪舍不卫生通报 | 三项均区分公共卫生部门及协作对象，服务固定符合§15其他条件，通报仅猪舍切片，不涉检测流程
theorem administrativeRoles (agreed : Bool) :
    freeOffer true true = false ∧ freeOffer true false = true ∧
    agencyRoles agreed true true true = (agreed,true) ∧ agencyRoles agreed true true false = (agreed,false) := by
  decide +revert

def waterAuthorities (agViolation interestedComplaint consent crossApproved : Bool) (links permits : Nat) :=
  (agViolation,interestedComplaint,consent && crossApproved && decide (links ≤ permits))
--@ 31431 31433 31434 31450 | 供水污染违法通知总检察长与利害人投诉后查委托许可分别触发；新系统审批不替代各交叉连接独立批准及许可 | 环保部门，公共生活供水对未批准水源，许可数按逐连接唯一匹配，未计检测员证书
theorem waterLinks (complaint : Bool) :
    waterAuthorities true complaint true true 2 1 = (true,complaint,false) ∧
    waterAuthorities false true true false 1 1 = (false,true,false) ∧
    waterAuthorities false true true true 2 2 = (false,true,true) := by decide +revert

def orderEffect (found danger dphIssued envRequired dphRequired : Bool) :=
  if found && danger && dphIssued then dphRequired else envRequired
--@ 31431 31435 31436 | 同一二元行动上，错误沿用环保令与法定卫生令优先的差集，恰为卫生部门查明可能危害的水质违规、已下令且两有效要求相反 | §159与§160C均将一般部门指环保部门；固定有效环保令，卫生部门可自行查明，比较两令都覆盖的单一行为，不从违法直接推定命令
theorem explicitPriority (found danger issued env health : Bool) :
    (orderEffect found danger issued env health ≠ env) ↔
      found = true ∧ danger = true ∧ issued = true ∧ env ≠ health := by decide +revert

def deviceMarketing (residential alters : Bool) := residential && alters
def waterFines (device covered certified formAvailable given : Bool) :=
  (device && covered && formAvailable && !given,!certified && !(device && covered))
def deception (promote misleading material : Bool) := promote && (misleading || material)
--@ 31436 31437 31438 31439 31440 | 家用设备促销法定项目暂缺部门表格可免供表，不能因此豁免非列项未持证行为或误导陈述，地方执法不排州管辖 | 供表与未认证各民罚上限5000美元，未测两罚竞合；已符合测试条件，covered含额外规章授权，非列项固定不适用其他例外
theorem waiverNarrow :
    deviceMarketing true true = true ∧ deviceMarketing true false = false ∧
    waterFines true true false false false = (false,false) ∧ waterFines true false false false false = (false,true) ∧
    waterFines true true true true false = (true,false) ∧ deception true false true = true ∧
    deception true true false = true := by decide

def localReview (action aggrieved heard collected : Bool) :=
  (action && aggrieved,action && aggrieved && heard,action && collected)
--@ 31440 | 地方行动可由受不利人上诉，听证后才到行政变更分支，地方已收民罚留用 | 限§160C至F行动，分开救济资格、裁量与罚款归属，不推定撤销后保留
theorem localAction (heard : Bool) :
    localReview true true heard true = (true,heard,true) ∧
    localReview true false heard true = (false,false,true) := by decide +revert

def historicWaterOrder (historic waterBoard filedVote : Bool) :=
  !(historic && waterBoard && !filedVote)
def waterAppeal (days : Nat) (cause violation extraNotice authorized : Bool) :=
  (orderAppeal days cause violation && extraNotice,!authorized)
--@ 31442 31443 31414 | 水务委员会请求禁用1897年6月11日已有结构须有自费决议；命令上诉转引三日或特例三十日且另有通知，未特许仍履行 | 限有效§162非农业命令，extraNotice为另依院令已通知，仅看申请和附带程序，不自动停止执行
theorem additionalNotice :
    historicWaterOrder true true false = false ∧ historicWaterOrder true true true = true ∧
    waterAppeal 3 false false true false = (true,true) ∧ waterAppeal 3 false false false false = (false,true) ∧
    waterAppeal 30 true false true true = (true,false) := by decide

def waterEnforce (dep interested breached complied : Bool) :=
  (dep || interested) && breached && !complied
def yearlyAllocation (filedThisYear waterProceeding : Bool) := (waterProceeding,waterProceeding && filedThisYear)
--@ 31444 31445 | 利害人也可申请限制涉污处所使用直至履行，§162人员费用由州先付后按当年提起者分摊 | 仅最高司法法院或高等法院的裁量管辖，固定适格城镇或公司，未算公平份额或利息
theorem yearOfFiling (interested : Bool) :
    waterEnforce false interested true false = interested ∧ waterEnforce true true true true = false ∧
    yearlyAllocation false true = (true,false) ∧ yearlyAllocation true true = (true,true) := by decide +revert

def upstreamBar (miles : Nat) (impair excludedRiver savedRight applicant : Bool) :=
  let bar := decide (miles ≤ 20) && impair && !excludedRiver && !savedRight
  (bar,bar && applicant)
--@ 31447 31448 31449 | 二十英里内支流排放仍查地域和旧权例外，列明申请人才到本款禁制路径 | 生活水源，上游距离，排除直接排泄物分支；excluded含洛厄尔段康科德河，saved限1878年7月1日前授予或当日合法时效权范围
theorem preservedRights :
    upstreamBar 19 true false false true = (true,true) ∧ upstreamBar 19 true true false true = (false,false) ∧
    upstreamBar 19 true false true true = (false,false) ∧ upstreamBar 21 true false false true = (false,false) ∧
    upstreamBar 19 true false false false = (true,false) := by decide

def pollutionPaths (wilful malicious : Bool) (days : Nat) :=
  (wilful && malicious,!(wilful && malicious),25000 * days)
def iceException (harvest lumber : Bool) := !(harvest || lumber)
--@ 31451 31452 31456 | 故意且恶意与其他直接损害水源分列刑民且按日上限相同；另两类轻罚中冰面牲畜有采冰运输例外，洗浴无此款例外 | 不合并罪数，冰面及洗浴分别限城镇生活水源，未推及帮行为或其他罚条
theorem waterAmounts :
    pollutionPaths true false 2 = (false,true,50000) ∧ pollutionPaths true true 2 = (true,false,50000) ∧
    iceException true false = false ∧ iceException false true = false ∧ iceException false false = true := by decide

def waterPolice (appointed area inShed dwelling : Bool) :=
  (appointed && area,inShed && !dwelling)
def witnessedAct (inAct policeInTown agentPremises : Bool) (rods : Nat) :=
  inAct && (policeInTown || (agentPremises && decide (rods ≤ 5)))
--@ 31452 31454 31455 | 供水警员辖区警权不消除流域检查住宅排除；现行行为的机构代理人另受场所及五杆限制 | 固定受雇警员及核供水规则目的，独立比较镇警与机构代理人的文字权限，不裁宪法搜索扣押
theorem residenceBoundary :
    waterPolice true true true true = (true,false) ∧ waterPolice true true true false = (true,true) ∧
    witnessedAct true false true 5 = true ∧ witnessedAct true false true 6 = false ∧
    witnessedAct true true false 6 = true ∧ witnessedAct false true true 2 = false := by decide

def waterRecords (federal authorized accounted submitted : Bool) :=
  (federal && authorized,accounted && submitted)
def riverOrder (odor obstruct request : Bool) := (odor || obstruct,(odor || obstruct) && request)
--@ 31457 31458 | 供水保护授权仍受联邦限制且记录与提交分列；查尔斯河仅妨碍水流也在命令范围，执法请求另触发检察长程序 | 分别取法定鸟类且有需记事件、支流非污水物质且存在违反有效命令，排除其他触发条件
theorem waterOversight :
    waterRecords false true true true = (false,true) ∧ waterRecords true true true false = (true,false) ∧
    riverOrder false true false = (true,false) ∧ riverOrder true false true = (true,true) := by decide


def julyPermit (md : Nat) (organization permission supervised : Bool) :=
  decide (702 ≤ md ∧ md ≤ 706) && organization && permission && supervised
def landfillCapacity (ton : Nat) (facility present : Bool) := (decide (1 < ton),facility && present)
--@ 31403 31402 | 七月二至六日组织篝火为独立附加许可路径，已用年度纪念活动名额不当然阻却 | 固定合格当地组织、负责人依法批准和消防监管，含两个日期端点，未判断其他法律
theorem julyExtra : julyPermit 702 true true true = true ∧ julyPermit 706 true true true = true ∧
    julyPermit 707 true true true = false ∧ ceremony 1 6 true true = false := by decide

--@ 31420 31421 | 焚烧设施列举口径为额定每小时超过一吨，停业仍留置的设施可为维持；新址优先规则仍分无已有设施和非区域参与 | 首位只测定义专列焚烧分支，其他概括条不裁，次位假设另一既有法定设施停业留置
theorem closedFacility :
    landfillCapacity 1 true true = (false,true) ∧ landfillCapacity 2 true true = (true,true) ∧
    sitePreferences true true 1200 = (false,false,true) := by decide

def districtReport (stateConsult localConsult : Bool) (md : Nat) (written copied : Bool) :=
  (stateConsult && localConsult,decide (md ≤ 1201) && (!written || copied))
def jointRule (secretary commissioner : Bool) := secretary && commissioner
--@ 31460 31477 31499 | 地区官员行动前咨询州和地方，十二月一日年报不能代替书面建议抄送；全州养老机构许可规则另需共同提交 | 首位仅§18咨询，次位合并年度及抄送义务，§2另取两名主管共同任务，非地区官员报告
theorem divisionOfWork :
    districtReport true false 1201 true true = (false,true) ∧ districtReport true true 1201 true false = (true,false) ∧
    districtReport true true 1202 false false = (true,false) ∧ jointRule false true = false := by decide

def vaccineScope (adultCert childCert stillAtRisk : Bool) :=
  let minorException := childCert && stillAtRisk
  (!adultCert && !minorException,!minorException)
--@ 31461 31462 31463 | 满足监护证明的逾十八岁者仅排除居民一般规定，适格儿童医证在危险持续时同时排除机构规定 | 固定镇兼合格机构均已依法要求，成人出示遗嘱法院书记官证明，儿童经指定注册医师当时本人检查并出具法定证明；只算明文例外
theorem narrowerCertificate (risk : Bool) :
    vaccineScope true false risk = (false,true) ∧ vaccineScope false true risk = (!risk,!risk) ∧
    vaccineScope false false risk = (true,true) := by decide +revert

def agencyLicense (inspected approved publicAgency : Bool) (notice : Nat) (hearing publicInterest : Bool) :=
  (inspected && approved,!publicAgency,decide (30 ≤ notice) && hearing && publicInterest)
--@ 31464 31465 | 州或地方设并维持的县机构免证费但不免部门检查批准后的支出限制；撤证三十日通知仍需听证机会及公共利益 | 限§184县支出与§184A同一适格主体的收费、撤证程序，无实验步骤
theorem feeNotApproval :
    agencyLicense true false true 30 true true = (false,false,true) ∧
    agencyLicense true true true 29 true true = (true,false,false) ∧
    agencyLicense true true true 30 false true = (true,false,false) := by decide

def giftConsent (age : Nat) (assent : Bool) := 17 ≤ age ∨ (16 ≤ age ∧ age ≤ 17 ∧ assent = true)
def bankException (listed commissioner council : Bool) := listed && commissioner && council
--@ 31466 31467 | 仅限未成年人，监护人预先同意改变捐血年龄门槛恰在十六岁；列名非§51医院机构须双重批准 | §184C十七岁两款可重叠，授权并集不推定实际捐献资格，§184B仅组织例外
theorem ageSeventeen (age : Nat) :
    ((giftConsent age true ∧ ¬giftConsent age false) ↔ age = 16) ∧
    bankException true true false = false ∧ bankException true true true = true := by
  simp [giftConsent,bankException]
  omega

def publicMachines (telephone lipTest diagnostic directed : Bool) (count : Nat) :=
  (!telephone && decide (count < 2),lipTest,!(diagnostic && directed))
--@ 31468 31470 31471 | 每昼夜两次不消除特定唇触测试机禁令；电话仅排第一项；放射测鞋诊疗目的还须专业人员实施或指导 | 对照三类设备，第一项固定营业中合规次数，第三项diagnostic含治疗，资格按麻州注册，不推定并罚
theorem machineRules :
    publicMachines false true true false 2 = (false,true,true) ∧
    publicMachines true false true true 1 = (false,false,false) ∧ publicMachines false false false true 1 = (true,false,true) := by
  decide

def sleepwearFine (size dollars : Nat) (flammable repeatOffense : Bool) :=
  size ≤ 14 ∧ flammable = true ∧
    (if repeatOffense then 200 ≤ dollars ∧ dollars ≤ 1000 else 50 ≤ dollars ∧ dollars ≤ 200)
--@ 31472 | 易燃儿童睡衣十四号在内，初犯与累犯的单独罚款金额交集恰二百美元 | 固定销售或要约且满足定义，只看罚金额不判断累犯监禁或并罚
theorem overlappingFine (fine : Nat) :
    ((sleepwearFine 14 fine true false ∧ sleepwearFine 14 fine true true) ↔ fine = 200) ∧
    ¬sleepwearFine 15 fine true false := by simp [sleepwearFine]; omega

def municipalEnforcement (city charter contraryContext boardApplies cityOwes : Bool) :=
  let applies := !city || (charter && !contraryContext)
  (applies && boardApplies,applies && !cityOwes)
--@ 31473 31474 31475 | 章程相容且无相反语境才沿用镇规则到市，市自负没收不归其受益，卫生局仍可申请执行 | 两个独立输出，前者限适格机关法院公卫命令，后者只测卫生没收，章程不相容时不裁其他依据
theorem cityForfeiture :
    municipalEnforcement true true false true true = (true,false) ∧
    municipalEnforcement true false false true false = (false,false) ∧
    municipalEnforcement false false false false false = (false,true) := by decide

def childFacility (year age dayOne dayTwo annual : Nat) :=
  year < 1978 ∧ age < 6 ∧ 3 ≤ dayOne ∧ 3 ≤ dayTwo ∧ 6 ≤ dayOne + dayTwo ∧ 60 ≤ annual
--@ 31476 | 同一未满六岁儿童每周固定两天各至少三小时已经蕴含合计六小时，反向不成立 | 仅1978年前建筑，两天各一次且常规访问，年累计另核，小时整数；child-occupied facility不等于居住
theorem redundantWeek (a b : Nat) :
    (childFacility 1977 5 a b 60 ↔ 3 ≤ a ∧ 3 ≤ b) ∧
    ¬childFacility 1977 5 2 4 60 ∧ ¬childFacility 1977 5 3 3 59 ∧ ¬childFacility 1978 5 3 3 60 := by
  unfold childFacility
  omega

def leadRule (days : Nat) (consultTest consultApproval publicPrivate : Bool) :=
  decide (30 ≤ days) && consultTest && consultApproval && publicPrivate
def outreach (general focused rights finance : Bool) := general && focused && rights && finance
--@ 31478 31480 31481 31482 | 新方法若伴规则修订，两委员会提前三十日备案不能替代试验与批准前劳标咨询及公私审评，面向高危者宣传还须法律权利与融资材料 | 固定足额拨款、均发生测试与批准，focused含全部重点群体，未展开技术方法
theorem leadProcess :
    leadRule 30 true false true = false ∧ leadRule 29 true true true = false ∧ leadRule 30 true true true = true ∧
    outreach true true false true = false ∧ outreach true true true false = false := by decide

def leadCase (prior necessary : Bool) (days : Nat) (otherChild underSix parentObjects : Bool) :=
  (!prior && decide (3 < days),necessary,otherChild && underSix && !parentObjects)
def scheduled (areaDays actual : Nat) :=
  actual ≤ if areaDays ≤ 30 then 30 else 10
--@ 31479 31483 31484 | 未报病例过三日触发迟报，不当然可公开姓名，同户其他未满六岁儿童有宗教异议例外；住户请求检查外限随三十日内排期变动 | 固定主管已知病例，necessary为保护当事人所必需；检查获拨款且有排期，仅测最长期限，仍须合理且获准延期
theorem leadClocks (d : Nat) :
    leadCase false false 4 true true true = (true,false,false) ∧
    leadCase true true 4 true true false = (false,true,true) ∧
    ((scheduled 30 d ∧ ¬scheduled 31 d) ↔ 10 < d ∧ d ≤ 30) := by simp [leadCase,scheduled,and_comm]

def leadAdmissible (official trained custodian : Bool) :=
  (official || trained) && custodian
def paintPenalty (basisPoints articles : Nat) :=
  if 6 < basisPoints then (100*articles,500*articles) else (0,0)
--@ 31486 31487 | 州实验室或适格受训授权机构报告须保管人证实副本方有初证路径；非旧漆按重量万分之六等值未超，两独立物件超限按两项 | 仅§196(a)适用1977年6月23日及以后制造、按重量分支，排除其他法及故意监禁，不由证据推定定案
theorem leadPenalty :
    leadAdmissible true false false = false ∧ leadAdmissible false true true = true ∧
    paintPenalty 6 2 = (0,0) ∧ paintPenalty 7 2 = (200,1000) := by decide

def leadPremises (year feet : Nat) (rooming young vacation : Bool) (days : Nat) (intact disclosure : Bool) :=
  decide (year < 1978) && !((decide (feet < 250) || rooming) && !young) &&
  !(vacation && decide (days ≤ 31) && intact && disclosure)
def rentalWrong (covered adverse potential duty exercise : Bool) :=
  covered && adverse && (potential || duty || exercise)
def mistakenRental (covered adverse potential duty exercise : Bool) :=
  covered && adverse && ((potential && duty) || exercise)
--@ 31476 31496 31497 | 固定主体不利租赁决定，含铅可能性与触发义务动机被误合取时，漏检恰为在适用范围、无行权动机且前二动机异值 | 实际因果为输入，exercise独立保留，covered预扣§199B例外，未推定实际歧视或行政救济成功
theorem housingMisses (covered bad possible duty exercise : Bool) :
    (rentalWrong covered bad possible duty exercise = true ∧ mistakenRental covered bad possible duty exercise = false) ↔
      covered = true ∧ bad = true ∧ exercise = false ∧ possible ≠ duty := by decide +revert

def remediation (young dangerous : Bool) := young && dangerous
--@ 31476 31488 31496 31497 | 仅取较大普通老公寓，住户中无幼儿可不触§197(a)，仍可能仅因疑有铅拒租而命中§199A；双动机个案不能检出误合取 | 同一场所建于1970年、非分租旅馆、非度假，签约后仍无幼儿属假设；第二个案依Portlock两动机确定，不裁其他法及救济
theorem noYoungGate :
    leadPremises 1970 800 false false false 365 true true = true ∧ remediation false true = false ∧
    rentalWrong true true true false false = true ∧ mistakenRental true true true false false = false ∧
    rentalWrong true true true true false = mistakenRental true true true true false := by decide

--@ 31497 | 二百五十平方英尺等值不属小户型，幼儿居住排除第一款例外；三十一日度假另须无剥落与已披露 | 只判§199B对本组铅法路径，不扩张至不相干条款或其他反歧视法；面积按总可居住房间，rooming为已满足法定定义
theorem vacationThreshold :
    leadPremises 1960 249 false false false 100 true true = false ∧
    leadPremises 1960 250 false false false 100 true true = true ∧
    leadPremises 1960 249 false true true 31 true true = false ∧
    leadPremises 1960 249 false true true 31 true false = true ∧
    leadPremises 1960 249 false true true 32 true true = true := by decide

def lender (title possession : Bool) (days : Nat) (interim full transfer : Bool) :=
  (title && possession,title && decide (90 < days) && !(interim || full || transfer))
def optionNotice (effective prior letterGiven factDisclosed : Bool) :=
  !effective || (prior && letterGiven && factDisclosed)
--@ 31476 31488 31489 31492 | 担保贷款方所有人定义须产权与占有，另按取得产权起九十日列明三条路径；转让须遵守事先披露，购买选择权另有1994年起点 | 固定六岁以下居住与危险水平，days为已过天数且未在限内采取其他步骤，transfer含§197A；期满分支仅文字风险不推无占有者必赔
theorem lenderDistinction :
    lender true false 91 false false false = (false,true) ∧ lender true true 91 false false true = (true,false) ∧
    lender true true 90 false false false = (true,false) ∧ optionNotice true false true true = false ∧
    optionNotice true true true false = false ∧ optionNotice false false false false = true := by decide

def inspectionChoice (licensed interim failed current : Bool) (days : Nat) :=
  (licensed && failed,licensed && !failed,licensed && interim && failed && !current && decide (14 < days))
def damages (effective causation careBreach : Bool) :=
  (!effective && causation,effective && careBreach && causation)
--@ 31490 31491 31494 31495 | 租户请持证人查验，临时控制不合时费用立即归业主而卫生法路径十四天后恢复至再认证；有效合规函免严格责任但不免过失责任 | 1990临时许可过渡已过，排除贷款人，费用归属与严格责任不同案件；另固定未满六岁、中毒达标、列举违反，损害因果另给
theorem inspectionAndDamages :
    inspectionChoice true true true false 14 = (true,false,false) ∧
    inspectionChoice true true true false 15 = (true,false,true) ∧
    inspectionChoice true true true true 15 = (true,false,false) ∧ inspectionChoice true true false false 15 = (false,true,false) ∧
    damages true true true = (false,true) ∧ damages false true true = (true,false) := by decide


def peerRecord (needed workProduct treatment : Bool) := needed && workProduct && !treatment
def ordinaryPrivilege (deemed independent : Bool) := deemed && !independent
--@ 31505 31506 | 为质量管理及审查工作成果双重必要仍不能推§70治疗记录属视为审查记录；独立原始来源不因提交委员会取得抗辩 | 固定普通民事程序，非登记委员会或§85N例外，independent指从原始来源另可得的原件，不判其他特权
theorem underlyingOriginal (treatment independent : Bool) :
    ordinaryPrivilege (peerRecord true true treatment) independent = (!treatment && !independent) ∧
    peerRecord true false false = false ∧ peerRecord false true false = false := by decide +revert

def publicWellness (free firstPriority : Bool) := free && firstPriority
def privateSeal (consideredEquivalence participation otherFactors : Bool) :=
  consideredEquivalence && participation && otherFactors
--@ 31507 31508 | 公职健康计划分批不得倒置首批并须免费；商业计划认可须考虑精算等值、参与率等，不要求等值本身必为真 | 固定警消等法定两批，后一项是制定准则的考虑义务，非具体企业当然获章
theorem sealCriteria :
    publicWellness true false = false ∧ publicWellness false true = false ∧
    privateSeal false true true = false ∧ privateSeal true true true = true := by decide

def ultravioletScope (therapy trainedMedical : Bool) := !(therapy && trainedMedical)
def tanningDefect (applies licensed equipped : Bool) (client employee temp : Nat) :=
  applies && (!licensed || !equipped || decide (client < 18 ∨ employee < 18 ∨ 100 < temp))
--@ 31509 31510 31513 31514 31516 | 普通设施持证、护目条件具备且温度一百度时，顾客或操作雇员任一未满十八均有缺陷；光疗例外另须受训持证医师实施或监督 | 已属两类设备之一，equipped为实际用防护用品，客户与操作雇员分别按实岁，其他时间及操作要求另核
theorem adultEmployee (client employee : Nat) :
    (tanningDefect true true true client employee 100 = true ↔ client < 18 ∨ employee < 18) ∧
    tanningDefect (ultravioletScope true true) false false 16 16 101 = false ∧
    tanningDefect (ultravioletScope true false) true true 17 18 100 = true := by simp [tanningDefect,ultravioletScope]

def tanNotice (signedEach injury complaint reported : Bool) :=
  signedEach && (!(injury || complaint) || reported)
def tanTiming (inspect delayed objection fine : Nat) :=
  (decide (inspect ≤ 30),decide (7 < delayed),decide (objection ≤ 20),decide (200 ≤ fine ∧ fine ≤ 2000))
--@ 31510 31511 31515 31517 | 每次使用或签续约签收不能免仅投诉无实伤的报告；首检三十日、整改七日、上诉二十日、罚金两百至两千分列 | 四时点按领证、书面通知后持续、卫生局决定起算及独立违法，撤证只是可行使，报告含副本，警告不免责任
theorem tanDeadlines :
    tanNotice true false true false = false ∧ tanNotice false true true true = false ∧
    tanTiming 30 7 20 200 = (true,false,true,true) ∧ tanTiming 31 8 21 2001 = (false,true,false,false) := by decide

def approvalFirst (approved notice : Bool) (months : Nat) :=
  approved && notice && decide (months ≤ 12)
def facilityClosure (writtenApproval inspected : Bool) := !(writtenApproval && inspected)
--@ 31518 31523 | 当地先行批准与通知不能由实施后一年内报告补正；拘留设施关闭后的解除条件中批准不能替代检查 | 分别核自愿实施的交换项目行政程序和已有关闭决定的设施，无建设许可或自动重开结论
theorem priorApproval :
    approvalFirst false true 10 = false ∧ approvalFirst true true 12 = true ∧ approvalFirst true true 13 = false ∧
    facilityClosure true false = true ∧ facilityClosure true true = false := by decide

def massFine (lots : Nat) := lots * 100
--@ 31519 | 违规香味插页按批定罪，若以单件代批计罚，超算恰在件数大于批数 | 每批一次违法和一次定罪，不按读者、杂志或插页数重复
theorem massNotPiece (items lots : Nat) :
    massFine lots < massFine items ↔ lots < items := by unfold massFine; omega

def examCredential (rn md training written practicum : Bool) (age : Nat) :=
  ((rn || md) && training && written && practicum,decide (age < 12))
def ngoTraining (funded experienced : Bool) := funded && experienced
--@ 31524 31525 | 法医检查资格最低条件医师或护士另加培训考试带教，十二岁以下另订专门资格；受害人支持培训委托须预算与经验 | 仅州许可与最低门槛，另项为§220A(d)非政府组织委托裁量，未将两种培训互认
theorem survivorSupport :
    examCredential false true true true true 11 = (true,true) ∧
    examCredential true false true true true 12 = (true,false) ∧
    examCredential true false true false true 11 = (false,true) ∧ ngoTraining false true = false ∧ ngoTraining true true = true := by decide

def nursingClaim (publicPlace lawful religious intentional interfered : Bool) :=
  publicPlace && lawful && !religious && intentional && interfered
def recoverable (actual : Nat) := min actual 500
--@ 31526 | 合法在场及公共场所权利不当然触发侵权，另有故意限制骚扰或惩罚；宗教场所排除，实际损害上限五百 | 限§221(c)(e)母亲本人诉讼，religious含宗教教学或礼拜；法院酌定且律师费禁令另计
theorem nursingRights (amount : Nat) :
    nursingClaim true true true true true = false ∧ nursingClaim true true false false true = false ∧
    nursingClaim true true false true true = true ∧ (recoverable amount < amount ↔ 500 < amount) := by
  simp [nursingClaim,recoverable]
  omega

def testingDisclosure (consentPrior programAdvice : Bool) := consentPrior && programAdvice
def pathologyBill (direct supervised listed : Bool) := (direct || supervised) && listed
def planQuote (days : Nat) (predictable exact estimated fees : Bool) :=
  decide (days ≤ 2) && fees && (if predictable then exact else estimated)
--@ 31521 31530 31533 | 检测前同意还须同步告知项目；解剖病理个人计费查本人或直接监督及合法对象；网内报价代码不可预测仍须估算上限及设施费 | 三项各按各自法定服务，第一为准则要求，第二排除专科转送和诊所实验室等例外，第三为实际请求后期限
theorem patientInformation :
    testingDisclosure true false = false ∧ pathologyBill false true false = false ∧
    pathologyBill false true true = true ∧ planQuote 2 false false true true = true ∧
    planQuote 2 false false true false = false ∧ planQuote 3 true true false true = false := by decide

def nurseOvertime (scheduled consecutive rest : Nat) (emergency needed alternative goodFaith : Bool) :=
  decide (scheduled ≤ 12 ∧ consecutive ≤ 16 ∧ (consecutive = 16 → 8 ≤ rest)) &&
  emergency && needed && !alternative && goodFaith
--@ 31531 | 紧急且无替代并已善意寻求自愿加班，仍不能突破预排十二、连续十六及达十六后立即八小时休息 | 同一24小时护理工作，已实际超出约定常规小时，非例行补人，排除其他法律及集体协议影响，rest为紧接离岗连续小时
theorem emergencyOvertime (rest : Nat) :
    (nurseOvertime 12 16 rest true true false true = true ↔ 8 ≤ rest) ∧
    nurseOvertime 12 17 10 true true false true = false ∧ nurseOvertime 12 15 9 true true true true = false ∧
    nurseOvertime 12 15 9 true true false false = false := by simp [nurseOvertime]

def techPath (accredited newHire historical waiver : Bool) (monthsFromGraduation : Nat) :=
  historical || waiver || (accredited && newHire && decide (monthsFromGraduation ≤ 12))
def circulatorHelp (present assigned qualified : Bool) := present && assigned && qualified
--@ 31541 | 毕业后十二个月而非聘后为未获证新人补证线，2013年7月1日及以前已有资格或获豁免另列，协助巡回护士仍要全程在场 | 固定非其他执照或军方路径，newHire指入职未获证且后来如期或迟延取证，豁免为实际授予
theorem graduationClock :
    techPath true true false false 12 = true ∧ techPath true true false false 13 = false ∧
    techPath false false true false 40 = true ∧ techPath false false false true 40 = true ∧
    circulatorHelp false true true = false := by decide

def transplantPolicies (necessary fundamental burden : Bool) :=
  (necessary && !fundamental,necessary && !fundamental && !burden)
def transplantMeaning (individual physician relevant independentOnly support : Bool) :=
  individual && physician && relevant && !(independentOnly && support)
--@ 31542 | 移植中合理修改与辅助服务的明文例外只在必要、无根本改变且有不当负担时分开；已有必要支持时不能仅靠不能独立依从认定医学意义 | 限2016年第328章版§236(c)至(f)，适格残障人及涵盖机构，已按合理支持评估，不裁ADA等其他义务
theorem accessAsymmetry (necessary fundamental burden : Bool) :
    ((transplantPolicies necessary fundamental burden).1 ≠ (transplantPolicies necessary fundamental burden).2 ↔
      necessary = true ∧ fundamental = false ∧ burden = true) ∧
    transplantMeaning true true true true true = false ∧ transplantMeaning true true true true false = true := by decide +revert

def publicity (deadline : Nat) (biennial aggregate identifiable : Bool) :=
  (decide (deadline ≤ 922) && biennial,aggregate && !identifiable)
def reportRoute (executive requested needed lawful : Bool) :=
  (executive && requested && needed && lawful,!executive && requested && needed && lawful)
--@ 31529 31538 31543 | 跌倒预防报告两年九月二十二日；自杀及健康趋势报告须汇总去识别；趋势资料依法必要请求的行政机关报送和司法机关可提供有别 | 固定前者应报年度，后两类报告仅测共同隐私项，各有独立周期，趋势请求已考虑所列法律排除
theorem dataGovernance :
    publicity 922 true true true = (true,false) ∧ publicity 923 true true false = (false,true) ∧
    reportRoute true true true true = (true,false) ∧ reportRoute false true true true = (false,true) ∧
    reportRoute true true true false = (false,false) := by decide

def notices (emergency : Bool) (lead : Nat) := if emergency then lead = 0 else 90 ≤ lead
def reproductiveWeb (multilingual costs location riskLocation : Bool) :=
  multilingual && costs && !(location && riskLocation)
def pharmacyGate (date : Nat) (authorized reproductive gender risk : Bool) :=
  decide (20250805 ≤ date) && authorized && (reproductive || gender || risk)
--@ 31544 31556 | 生殖健康网站须多语言及费用，妨碍安全不得公布确址；2025年8月5日起州办药房的授权事项另有性别肯定或公卫风险分支 | §249限主管裁量、依法有权接收者及其他登记条件已足；仅测本节授权范围
theorem accessPrograms :
    reproductiveWeb true true true true = false ∧ reproductiveWeb true true false true = true ∧
    pharmacyGate 20250804 true true false false = false ∧ pharmacyGate 20250805 true false true false = true ∧
    pharmacyGate 20250805 true false false true = true := by decide

--@ 31545 | 烟草规章普通程序至少提前九十天报委员会，紧急版本同日通知，两个时限不能互用 | lead为通知在提交日之前的天数，同日为零，紧急通知含文本
theorem tobaccoNotice (n : Nat) : ¬(notices true n ∧ notices false n) ∧
    notices true 0 ∧ notices false 90 := by simp [notices]; omega

def preventionMaterials (publicOrg nonprofit trained pamphletDPH pamphletVA : Bool) :=
  (publicOrg && nonprofit,trained && pamphletDPH && pamphletVA)
--@ 31536 31551 | 叶酸宣传咨询公共与非营利全州组织，海外服役暴露手册两个网站及退伍服务人员培训均需 | 分列两项独立公卫教育合规，未评内容医学充分性
theorem materials :
    preventionMaterials true false true true true = (false,true) ∧
    preventionMaterials true true true true false = (true,false) ∧
    preventionMaterials true true false true true = (true,false) := by decide

def deptReporting (prosecutions itemized : Bool) (manualYears : Nat) (certificate sourceName : Bool) :=
  (prosecutions && itemized,decide (manualYears ≤ 5),certificate && sourceName)
--@ 31535 31546 31573 | 环保年度起诉数不能代替分项费用；卫生局法律手册五年周期与官方每期须披露的掺假食品证明及来源不同 | 出版年数为相邻应出期未逾五年判断，来源含所需名称地点标识，固定有应公布事项，非自愿报刊
theorem departmentPublications :
    deptReporting true false 5 true true = (false,true,true) ∧ deptReporting true true 6 true false = (true,false,false) := by decide

def trialSupport (travel approved disclosure : Bool) := (travel,approved && disclosure)
def rareDisease (people : Nat) (orphan overlooked : Bool) := decide (people < 200000) || orphan || overlooked
--@ 31547 31548 | 癌试验合理旅行补助虽排除诱导认定仍要审查批准与披露；罕见病定义中二十万人界值仍可能凭孤儿病或严重漏诊资格进入 | 独立测两类研究行政条件，overlooked含法定资料不足等限定，第一位限旅行附带费不含报酬
theorem researchStatus (orphan overlooked : Bool) :
    trialSupport true false true = (true,false) ∧ trialSupport true true false = (true,false) ∧
    rareDisease 200000 orphan overlooked = (orphan || overlooked) ∧ rareDisease 199999 false false = true := by
  simp [trialSupport,rareDisease]

def revenue (received general separate : Bool) :=
  (received && !general,received && !separate)
def mortalityReview (inState fetal : Bool) (months : Nat) := inState && (fetal || decide (months < 12))
--@ 31549 31564 31566 | 同为收到款项，两类健康项目收入应入普通基金，儿科顾问会所收专项资助须独立账户 | 仅并列对照三套账目，分别取真实有收入的§24H管理医疗、§24J喘息及§242获准捐款，不混拨
theorem separateAccounts : revenue true true false = (false,true) ∧ revenue true false true = (true,false) := by decide

--@ 31572 | 州内婴儿未满周岁死亡需逐案审查，胎儿死亡另按定义；境外不由本款触发 | 月龄取整月，fetal依§202外给，不由审查义务推出所有记录须移交
theorem infantReview :
    mortalityReview true false 11 = true ∧ mortalityReview true false 12 = false ∧
    mortalityReview true true 12 = true ∧ mortalityReview false true 0 = false := by decide


def firefighterSale (date : Nat) (containsPFAS intentional knowingly : Bool) :=
  (decide (20250101 ≤ date ∧ date < 20270101) && containsPFAS,
   decide (20270101 ≤ date) && intentional && knowingly)
--@ 31552 | 2024年第182章版本下单笔交易的旧通知门槛和替换后明知销售禁令不同时触发，跨年同一事实结果翻转 | 限第182章§§1至4所列文字，以销售日YYYYMMDD，固定州内法定装备及主体，不涉另两条§245、其他交易、后法或历史留存
theorem saleVersions (date : Nat) (has intentional knew : Bool) :
    ((firefighterSale date has intentional knew).1 && (firefighterSale date has intentional knew).2) = false ∧
    firefighterSale 20261231 true true true = (true,false) ∧
    firefighterSale 20270101 true true true = (false,true) ∧
    firefighterSale 20270101 true false true = (false,false) := by
  simp [firefighterSale]
  grind


def prospectiveNotice (premises poised : Bool) (date : Nat) :=
  premises && poised && decide (19941201 ≤ date)
def timelyPackage (atInfo atSigning : Nat) (brochure form records twoReceipts : Bool) :=
  decide (atInfo < atSigning) && brochure && form && records && twoReceipts
def screens (subject a b c : Bool) :=
  (rentalWrong subject true a b c,mistakenRental subject true a b c)
--@ 31476 31489 31496 31497 | 同一临签反事实，单为逃避签前披露而拒租和仅顾虑含铅一样能识别误合取，仅因行权或两项均有则不能 | §197A(d)(2)自1994年12月1日，假定交易若继续将到临签节点，动机分别输入，未签不推已违反告知，未断言判决已认定仅因通知拒租
theorem noticeAvoidance :
    let covered := leadPremises 1970 800 false false false 365 true true
    let duty := prospectiveNotice covered true 20250610
    prospectiveNotice covered true 19941130 = false ∧ prospectiveNotice covered true 19941201 = true ∧
    prospectiveNotice covered false 20250610 = false ∧ duty = true ∧
    screens covered true false false = (true,false) ∧ screens covered false duty false = (true,false) ∧
    screens covered false false true = (true,true) ∧ screens covered true duty false = (true,true) ∧
    screens covered false false false = (false,false) := by decide

--@ 31489 | 同日早交可满足严格在先，临签才交信息或缺最近适用材料均不能；两份收讫证明另立合规输入 | 时间取同日起分钟数，固定1994年12月后适用、材料有一份适用报告，书面租约内证明亦可，比较时点仅指(i)(ii)
theorem sameDayDisclosure (minutes : Nat) :
    timelyPackage minutes (minutes+1) true true true true = true ∧
    timelyPackage minutes minutes true true true true = false ∧
    timelyPackage minutes (minutes+1) true true false true = false ∧
    timelyPackage minutes (minutes+1) true true true false = false := by simp [timelyPackage]


def inventoryOpen (confidential privilege : Bool) := !(confidential || privilege)
def survey (authority necessary conforms : Bool) :=
  (authority,authority && necessary && conforms,if authority && !(necessary && conforms) then 50 else 0)
--@ 31557 31574 | 获准研究资料即使为必要研究依计划可披露也未变为公开清单项目；擅披罚五十 | 固定部门或获授权的减病亡研究参与者，假定清单中有该信息，第三项为一次实际披露罚金，未推一般信息自由法结论
theorem researchClosed (necessary conforms : Bool) :
    let info := survey true necessary conforms
    inventoryOpen info.1 false = false ∧
    (info.2.1 = false ↔ info.2.2 = 50) ∧ inventoryOpen false true = false := by decide +revert

def identifiableResearch (identified written agreement : Bool) := !identified || (written && agreement)
def familyDisclosure (identified consent mandated required : Bool) :=
  !identified || consent || mandated || required
--@ 31558 31561 | 出生可识别研究披露须书面请求和保密约定，家庭计划个案另可依法必须或服务必要披露，匿名均免相应限制 | 固定各自适用，第24B条限法规必要条件，协议含不得复披，第二项不覆盖118E项目、仍须守其他隐私规则
theorem twoPrivacies (i : Bool) :
    (identifiableResearch i true false ≠ familyDisclosure i false false true ↔ i = true) ∧
    identifiableResearch true false true = false ∧ familyDisclosure true false false false = false ∧
    familyDisclosure true false true false = true := by decide +revert

def maternalStats (during withinYear worsened negative : Bool) :=
  (during || withinYear,worsened && negative)
def postBirth (day : Nat) (funded taught brochures byDischarge : Bool) :=
  (decide (day ≤ 10), !funded || (taught && brochures && byDischarge))
--@ 31558 31568 31571 | 孕终一年内无关原因死亡亦入死亡定义，患病定义需归因或加重且负面；出生证数据十日与新生儿出院时家长受教分列 | 两个家庭分测，第一位假定死亡，withinYear按周年外给，第二组有拨款、医院或生育中心，未处理§24L留档
theorem perinatal :
    maternalStats false true false true = (true,false) ∧ maternalStats false false true true = (false,true) ∧
    postBirth 10 true true false true = (true,false) ∧ postBirth 11 true true true true = (false,true) ∧
    postBirth 10 true true true false = (true,false) := by decide

def routineChild (age date : Nat) (vfc acip commissioner : Bool) :=
  decide (age < 19) && (if date < 20251125 then vfc || acip else commissioner)
--@ 31570 | 两列明推荐路径与局长确定路径产生不同正面收录信号恰在未满十九且两侧异值 | 仅按2025年第73章§26修订§24N(a)，旧法including仅取明列两项，比较定义文字，不推其他项目排除、接种义务或资金
theorem ageVersions (age : Nat) (v a c : Bool) :
    (routineChild age 20251124 v a c ≠ routineChild age 20251125 v a c) ↔
    age < 19 ∧ (v || a) ≠ c := by
  by_cases h : age < 19 <;> simp [routineChild,h]

def researchExempt (sole capacity revenue : Bool) := sole && !capacity && !revenue
def researchNotice (sole change likely : Bool) (cost : Nat) :=
  sole && (change || likely || decide (150000 < cost))
def financeNotice (specific : Bool) (days : Nat) := !specific || decide (30 ≤ days)
--@ 31577 31579 | 纯研究无容量或收入影响得免需求认定，十五万等值仍可能因预期超额或变更服务须六十日预告；融资三十日另有不具体例外 | §25C(a)假定适用工程或服务、收入包括计入与增加，§25D另取可构成申请的具体普通项目，排除收礼与其他豁免
theorem researchFunding :
    researchExempt true false false = true ∧ researchExempt true false true = false ∧ researchExempt true true false = false ∧
    researchNotice true false false 150000 = false ∧ researchNotice true true false 150000 = true ∧
    researchNotice true false true 150000 = true ∧ researchNotice true false false 150001 = true ∧
    financeNotice false 0 = true ∧ financeNotice true 29 = false ∧ financeNotice true 30 = true := by decide

def hmoRoute (applied found access : Bool) (people expected enrolled : Nat) :=
  applied && found && access && decide (50000 ≤ people ∧ 3 * expected ≤ 4 * enrolled)
--@ 31577 31578 | HMO住院项目五万登记与预期患者四分之三均为含界门槛，尚须可及与申请认定 | 只取§25C½(a)(1)，预期患者四人，固定服务区、主体及非其他豁免，found为部门确认事实
theorem inpatientHmo :
    hmoRoute true true true 50000 4 3 = true ∧ hmoRoute true true true 49999 4 4 = false ∧
    hmoRoute true true true 50000 4 2 = false ∧ hmoRoute false false true 50000 4 4 = false ∧
    hmoRoute true true false 50000 4 4 = false := by decide

def needAppeal (applicant hearing aggrieved certified : Bool) (days : Nat) :=
  (applicant || hearing) && aggrieved && certified && decide (days ≤ 14)
def appealsTimeline (hear report order : Nat) := hear ≤ 30 ∧ report ≤ 30 ∧ hear + report + order ≤ 60
def regulationsTime (filed adjust index : Bool) (days : Nat) :=
  (filed && decide (30 ≤ days),adjust && index)
--@ 31576 31580 31581 | 获授权要求听证者也可十四日申诉，三十日内开庭再三十日建议不延最终六十日；实施规则生效等待与年度支出最低额调整分列 | 固定专员听审、证书无故意拖延、最终期从申诉，转委员会备案次日为一，第25B半条假设存在指数且仅要求考虑
theorem appealTimeline (n : Nat) :
    (appealsTimeline 30 30 n ↔ n = 0) ∧
    needAppeal false true true true 14 = true ∧ needAppeal true false true true 15 = false ∧
    needAppeal true true true false 1 = false ∧ regulationsTime true true false 30 = (true,false) ∧
    regulationsTime true true true 29 = (false,true) := by simp [appealsTimeline,needAppeal,regulationsTime]; omega

def needEnforce (conflicting other agency regional : Bool) (taxpayers days : Nat) :=
  ((!conflicting && (agency || regional || decide (10 ≤ taxpayers))),if conflicting then 0 else days*500,!other)
--@ 31582 31583 | 联邦拨款条件冲突仅除失效款，其他款独立；仅靠纳税人请求十人达标，每日民罚五百上限未因九人不足消失 | 固定持续违反首款，第三位为另一款仍有效，冲突限指定机关指定规则，第一位限本条执行管辖，罚款仅高院评处，撤照仅可能
theorem severableEnforcement :
    needEnforce true false true false 10 3 = (false,0,true) ∧
    needEnforce false false false false 9 3 = (false,1500,true) ∧
    needEnforce false true false false 10 3 = (true,1500,false) := by decide

def consumerEducation (effective unreasonable content atSale : Bool) :=
  (effective && !unreasonable,content && atSale)
def coordinated (experts representatives survivors training : Bool) := experts && representatives && survivors && training
--@ 31584 31587 | 降低持证机构药品浪费指南须有效且费用合理；针具销售教育单内容和当场交付分别不可缺 | 各自适用，不把可考虑事项都作必要，content含全部法定信息及热线，不涉及治疗处方
theorem consumerCompliance :
    consumerEducation true true true true = (false,true) ∧ consumerEducation true false true false = (true,false) ∧
    consumerEducation false false false true = (false,false) := by decide

--@ 31593 | 暴力受害者安全指南顾问团即使有专家与行业代表仍须幸存者，另须培训项目 | 仅列参与和培训两个最低条件，部门其他会商与最大协同另足，范围不限伴侣
theorem violenceGuidelines (s t : Bool) : coordinated true true s t = true ↔ s = true ∧ t = true := by simp [coordinated]

def shortagePlan (workforce publicHealth quantifiable : Bool) (service requests : Nat) :=
  (workforce && publicHealth && quantifiable,decide (2 ≤ service),decide (8 ≤ requests))
--@ 31588 31589 31590 | 中心识别服务不足地区需两会咨询与量化标准，受资助者至少两年服务，八名理事请求可另触发开会 | 分测联动门槛，固定其他学历、专业、IT能力等，咨询不等于受控，其他定期开会不受影响
theorem workforcePlan :
    shortagePlan true false true 2 8 = (false,true,true) ∧ shortagePlan true true false 3 7 = (false,true,false) ∧
    shortagePlan true true true 1 7 = (true,false,false) := by decide

def graduate (inpatient specialty : Nat) := decide (inpatient ≤ 50 ∧ specialty ≤ 50)
def residency (months n primary : Nat) := 9 ≤ months ∧ months ≤ 12 ∧ n ≤ 2 * primary
def communityFunds (direct contracted matched : Bool) := (direct || contracted,matched)
--@ 31591 31592 | 住院或专科超过一半者不计，等值不同；四人样本少一人达不到两年内半数目标，九至十二月另测；另一社区偿贷项目可外包且不强制配资 | 固定其余全科条件、资质与材料，实习月数是获奖后要求，§25N¾并非§25N½资金来源
theorem residents :
    graduate 50 50 = true ∧ graduate 51 0 = false ∧ graduate 0 51 = false ∧
    residency 9 4 2 ∧ ¬residency 12 4 1 ∧ ¬residency 13 4 4 ∧
    communityFunds false true false = (true,false) ∧ communityFunds false false true = (false,true) := by
  unfold residency
  decide


def regionalGrant (cities months : Nat) (formed voted initial prior funded : Bool) :=
  decide (2 ≤ cities ∧ months ≤ 3) && formed && voted && initial && prior && funded
def districtReporting (regional submitted : Bool) (date : Nat) :=
  !regional || (submitted && decide (date ≤ 831))
--@ 31605 31606 31607 | 两市依程序组区可进入初置资产拨款，先交明细、末付款后三个月及拨款为关口，区卫生局另须八月末年报 | 固定新设无加入，两市均非Plan E且具卫生局、市议会、市长同意，按月周年计、实际支出已认证合理，排除日常另行公式
theorem districtCapital :
    regionalGrant 2 3 true true true true true = true ∧ regionalGrant 1 2 true true true true true = false ∧
    regionalGrant 2 4 true true true true true = false ∧ regionalGrant 2 3 true true false true true = false ∧
    regionalGrant 2 3 true true true false true = false ∧ districtReporting true true 831 = true ∧
    districtReporting true true 901 = false := by decide

def professions (sanitarian qualified written education : Bool) (nextJan : Nat) (continuing : Bool) :=
  (if sanitarian then qualified else (written && education),decide (nextJan ≤ 15) && continuing)
--@ 31608 31609 | R.S.依部门合格认定、CHO另明文笔试与教育，年末失效后的次年一月十五日续办均须继续教育证明 | 已满足各自申请、考试及缴费等前置，续办与初次分别检验，续办时限不推自动延续执业，排除互认
theorem annualRenewal (kind : Bool) :
    professions true true true true 16 true = (true,false) ∧ professions false true false true 15 true = (false,true) ∧
    (professions kind true true true 15 false).2 = false ∧ (professions kind true true true 15 true).2 = true := by decide +revert

def cityReporting (council finance january weekly satNoon : Bool) :=
  (council || finance,january,weekly && satNoon)
def municipalCoverage (city need acted : Bool) (pop : Nat) :=
  (need && (city || decide (10000 < pop)),acted)
--@ 31610 31611 | 城市财政常设委员会单独要求即可触发预算详估，议会年度报告在一月不替代截至周六中午的死亡周报 | 分别取是否须估与两份报告时间合规，周报固定法定危险病种及格式
theorem weeklyCity :
    cityReporting false true true true false = (true,true,false) ∧ cityReporting true false false true true = (true,false,true) ∧
    cityReporting false false true false true = (false,true,false) := by decide

--@ 31631 31632 | 卫生局已采取行动的本章案件继续掌管；公共必要认定另决定卫生站义务，镇恰万人未过门槛 | 第一位为设置维护站触发，第二位为本案续管；市不受人口门槛，不把未触发视作无权限
theorem publicConvenience :
    municipalCoverage false true true 10000 = (false,true) ∧ municipalCoverage false true false 10001 = (true,false) ∧
    municipalCoverage true false false 20000 = (false,false) ∧ municipalCoverage true true true 10000 = (true,true) := by decide

def envPower (present imminent governor saw proof : Bool) :=
  ((present || imminent) && governor,saw || proof)
--@ 31613 31614 | 空气污染紧急宣告须州长批准，日常执法命令见证或收到证明任一可满足本款 | 固定局长认定现实或合理迫近、另有可执法污染违法，两个权限不等于行使，不推其他命令程序
theorem pollutionAuthority (p i s e : Bool) :
    envPower p i false s e = (false,s || e) ∧ envPower false true true false false = (true,false) := by simp [envPower]

def educationSpend (targeted related advised replaces : Bool) (members : Nat) :=
  targeted && related && advised && !replaces && decide (members ≤ 19)
--@ 31615 31616 31617 | 法定定向教育项目虽获指导，替换既有经费或顾问会超十九人均不满足联合要求 | 检验项目及委员会合规，非认定任命缺陷当然使拨款无效，既有地方、州、联邦资金均计，固定其他成员结构
theorem supplement :
    educationSpend true true true false 19 = true ∧ educationSpend true true true false 20 = false ∧
    educationSpend true true true true 19 = false ∧ educationSpend false true true false 19 = false := by decide

def annualWellness (grant admin workplace : Nat) (guidance criteria : Bool) :=
  (decide (75 ≤ grant ∧ admin ≤ 15 ∧ workplace ≤ 10),guidance && criteria)
--@ 31618 31619 | 同一年度归一百单位，竞标拨款下限与管理合计、职场上限相加恰百；合格金额不能替代委员会评估标准和策略报告指导 | 同一基数、互不重复，admin合并技术支持评估，职场项目个案与税额另核
theorem wellnessBounds (g a w : Nat) :
    ((annualWellness g a w true true).1 = true → a+w ≤ 25 ∧ 75 ≤ g) ∧
    annualWellness 75 15 10 false true = (true,false) ∧ annualWellness 74 15 10 true true = (false,true) := by
  simp [annualWellness]; omega

def trustReports (quarters grantDate affirmDate priorBalance spend : Nat) :=
  (decide (4 ≤ quarters),decide (grantDate ≤ 101),decide (affirmDate ≤ 1001 ∧ spend ≤ priorBalance))
--@ 31620 31621 31622 | 服务扩展基金须按季报，公共拨款信托一月一日与肯定照护信托十月一日年报有别，后者可结转但单支不能透支 | 自2025年7月1日起的§2K，取随后完整期，日期MMDD按各自报告届期年份，季度按已合规报送的不同季度，第三项另测给定余额单笔无中途透支
theorem trustCalendar :
    trustReports 3 101 1001 10 10 = (false,true,true) ∧ trustReports 4 102 1001 10 11 = (true,false,false) ∧
    trustReports 4 101 1002 10 10 = (true,true,false) := by decide

def cooperative (direct appointed disability : Bool) := (direct || appointed) && disability
def councilFunctions (rule executive : Bool) (districts trustees : Nat) (approved : Bool) :=
  (rule && !executive,approved && decide (districts ≤ 8),approved && decide (trustees = 5))
--@ 31612 31623 | 局长及其任命人员须就残障人士职业康复合作，委员会不得自行执掌行政 | 分开主体和任务，direct为局长，appointed为其任命执行官或雇员，委员会无行政权不影响制定规则，不混同州长咨询会
theorem commissionRoles :
    cooperative false true true = true ∧ cooperative false false true = false ∧ cooperative true false true = true ∧
    (councilFunctions true true 8 5 true).1 = false ∧ (councilFunctions true false 8 5 true).1 = true := by decide

--@ 31634 31635 | 局长经公共卫生委员会批准划区至多八，医院学校受托人恰五人另经州长咨询会程序任命 | 同一布尔仅取两会各自同意同值作对照，固定每年一任且五年及继任规则、任命主体合法，不混同两会
theorem twoCouncils :
    councilFunctions true false 9 5 true = (true,false,true) ∧ councilFunctions true false 8 4 true = (true,true,false) ∧
    councilFunctions true false 8 5 false = (true,false,false) := by decide

def sewageProvision (approved insufficient recommended lapse unsatisfactory ordered : Bool) :=
  (approved,insufficient && recommended && lapse && unsatisfactory && ordered)
--@ 31629 | 污水设施自愿设立须批准，建议未获适当回应需再有部门命令方成强制 | 固定市镇或污水区、有偿私人收集、局长判断不足且合理时间已过，不推当然收费权数额
theorem disposalOrder :
    sewageProvision true true true true true false = (true,false) ∧
    sewageProvision true true true true false true = (true,false) ∧
    sewageProvision true true true true true true = (true,true) := by decide


def septicGrant (units elapsed : Nat) (complete issued voted written : Bool) : Prop :=
  units ≤ 4 ∧ 45 < elapsed ∧ complete = true ∧ issued = false ∧ ¬(voted = true ∧ written = true)
def voteOnly (units elapsed : Nat) (complete issued voted : Bool) : Prop :=
  units ≤ 4 ∧ 45 < elapsed ∧ complete = true ∧ issued = false ∧ voted = false
--@ 31630 | 视为许可因仅记录否决表决而漏出的充要条件是至多四户、完整申请过四十五日、期内未签发而仅有否决票无书面理由 | 固定持权卫生局、完整交件起计，issued为期限内批准发证，voted与written均在期限内且书面完备，不处理期限协议、邮寄瑕疵或Title V另行合规
theorem denialGap (units elapsed : Nat) (complete issued voted written : Bool) :
    (septicGrant units elapsed complete issued voted written ∧ ¬voteOnly units elapsed complete issued voted) ↔
     units ≤ 4 ∧ 45 < elapsed ∧ complete = true ∧ issued = false ∧ voted = true ∧ written = false := by
  unfold septicGrant voteOnly
  grind

--@ 31630 | 同一四户完整申请第四十六日复查有否决票无书面理由触发，第四十五日尚未届满或第五户不由本款触发 | 人工边界案例，非Devine真实日期或住宅户数，按第45天期末已过后回看
theorem denialDay :
    septicGrant 4 46 true false true false ∧ ¬voteOnly 4 46 true false true ∧
    ¬septicGrant 4 45 true false true false ∧ ¬septicGrant 5 46 true false true false ∧
    ¬septicGrant 4 46 true false true true ∧ ¬septicGrant 4 46 false false true false := by
  unfold septicGrant voteOnly
  decide


def programChecks (pku partnership epilepsy info prenatal : Bool) (venues : Nat) :=
  (pku,partnership,epilepsy && info && decide (0 < venues),prenatal)
--@ 31639 31641 31643 | 苯丙酮尿症项目须设但合作非必需，癫痫项目至少一个下属机构并传播适当信息，新生儿溶血病项目仅授权 | 第一三位各为必备项目合规，二四位为选择是否实施，未判项目医疗效果或拨款
theorem publicPrograms :
    programChecks true false true true false 1 = (true,false,true,false) ∧
    programChecks false true true true true 0 = (false,true,false,true) ∧
    programChecks true true true false false 2 = (true,true,false,false) := by decide

def renewable (responsible agreement : Bool) (years : Nat) :=
  responsible && agreement && decide (years = 2)
def renalAgreement (license operated conjunction funding : Bool) :=
  license && operated && conjunction && funding
def medicalAudit (needed directed paid : Bool) (earlier : Nat) :=
  needed && directed && paid && decide (earlier = 0)
--@ 31642 31656 | 独立透析单位两年许可须适格且与指定医院书面支持协议，州另签服务协议还须下属住院机构参与 | 固定§51A非院属、协议持续有效获认可，许可项仅查期限及条件，§4H项目有拨款、守规，排除定价
theorem renalLicensing :
    renewable true false 2 = false ∧ renewable true true 3 = false ∧ renewable true true 2 = true ∧
    renalAgreement true true false true = false ∧ renalAgreement true true true true = true := by decide

--@ 31672 31681 | §53病历要求下院外透析单位必要审计当年第二次不获§54授权，费用全由单位负担 | 当前单位在§53病历保管范围，固定部门指派并指导，第一项为必要性，未推其他检查权限
theorem singleAudit (prior : Nat) :
    (medicalAudit true true true prior = true ↔ prior = 0) ∧ medicalAudit true true false 0 = false := by
  simp [medicalAudit]

def youthDelay (prior noDecision physician : Bool) (business : Nat) :=
  prior && noDecision && physician && decide (10 < business)
def refusalGround (sex origin faith home payment illness otherAble thisAble : Bool) :=
  sex || origin || faith || home || payment || illness || (otherAble && thisAble)
--@ 31644 | 儿少护理院审查十工作日未决另须转诊医师同意，仅以他处能照料为由拒绝，在本处也能时触及禁因 | 固定十七岁、有本院申请，business为当前工作日序号，沿用第十日届满后；禁因是拒绝依据、非个人属性，否决另须建议替代方案
theorem youthCare (able : Bool) :
    youthDelay true true true 10 = false ∧ youthDelay true true true 11 = true ∧
    youthDelay true true false 11 = false ∧ youthDelay false true true 12 = false ∧
    refusalGround false false false false false false true able = able ∧
    refusalGround false false false false true false false able = true := by decide +revert

def desReport (reach report helped : Bool) (total appointed : Nat) (advocate provider exposed : Bool) :=
  (reach && report,helped && decide (total = 5 ∧ appointed = 3) && advocate && provider && exposed)
def prescriptionProgram (university consultations visits evidence : Bool) :=
  university && consultations && visits && evidence
--@ 31645 31646 | DES信息项目须主动触及暴露者或后代并作年报，五人顾问会含局长三席及协助义务 | 固定其余两席依法，三席各一人，委员会缺席不抹去部门自身义务
theorem desBoard :
    desReport true true true 5 3 true true false = (true,false) ∧ desReport false true true 5 3 true true true = (false,true) ∧
    desReport true true false 5 3 true true true = (true,false) := by decide

--@ 31649 | 处方药教育项目须与大学合作并咨询法定名单，循证材料不能替代面对面安排 | visits固定签约专业人员向处方人走访，未将力所能及部分一概硬化
theorem educationContact :
    prescriptionProgram true true false true = false ∧ prescriptionProgram true false true true = false ∧
    prescriptionProgram true true true true = true := by decide

def liverInfo (funded print digital : Bool) := !funded || (print && digital)
def primaryOffer (eligible emergency offered screened lacksCapacity : Bool) :=
  eligible && !(emergency || offered || screened || lacksCapacity)
--@ 31647 31648 | 有拨款时外展材料纸电均需，个别初级保健提供者提出检测的义务在医方认为既已提供而本人未检测时仍有例外 | 固定1950年生、接诊者是初级保健人员，后三项及急症均为提供者信念，offer指提出选择，不是实施，排除端点歧义
theorem screeningAlternatives (e o s c : Bool) :
    (primaryOffer true e o s c = false ↔ e || o || s || c) ∧ liverInfo true true false = false ∧
    liverInfo true false true = false ∧ primaryOffer true false true false false = false := by decide +revert

def directorQual (funded licensed experienced extra : Bool) :=
  !funded || (licensed && experienced && extra)
def clinicSpending (joined boards directed : Bool) := (!joined || boards) && directed
--@ 31650 31652 | 州牙科主任有拨款时须州内执照与公卫经验，镇联合开诊所经各卫生局且支出仍需其指导 | 假定另设资质计入extra，无拨款仅免本句强制，联合为可选
theorem dentistry :
    directorQual true true false true = false ∧ directorQual true false true true = false ∧
    clinicSpending true false true = false ∧ clinicSpending false false false = false ∧
    clinicSpending true true true = true := by decide

def pregnantTransport (reasonable linked rules : Bool) := reasonable && linked && rules
def patientOffer (licensed supported patient : Bool) (age : Nat) :=
  (licensed || supported) && patient && decide (18 ≤ age)
--@ 31657 31673 | 孕产项目可含合理往返费用，另在住院诊所公共部分资助亦可触发十八岁起提供检查选项 | 仅限相应目的及部门规则、女性住院者、由患者承担检查费用，不由提供选项推出必须接受
theorem clinicOffer :
    pregnantTransport true false true = false ∧ pregnantTransport true true true = true ∧
    patientOffer false true true 18 = true ∧ patientOffer true false true 17 = false ∧
    patientOffer true true false 20 = false := by decide

def privilegeBasis (character extraneous : Bool) :=
  (!extraneous,!character && !extraneous)
def specialistBan (rn authorized services blanket : Bool) := rn && authorized && services && blanket
--@ 31658 31660 31661 31671 | 足病与独立临床社工各自列举标准不同，单列品格并非后者明列；提供相应服务机构不得概拒持证且获授权精神专科护士 | 仅检查明列因素与一刀切规则，品格假定独立于能力经历，§52定义限§§51至56，不推个体一定获权
theorem privileges (character : Bool) :
    ((privilegeBasis character false).1 ≠ (privilegeBasis character false).2 ↔ character = true) ∧
    privilegeBasis true true = (false,false) ∧ specialistBan true true true true = true ∧
    specialistBan true false true true = false ∧ specialistBan true true false true = false := by decide +revert

def dischargeTiming (short medical opening : Bool) (hours : Nat) :=
  short || medical || opening || decide (24 ≤ hours)
def medicare (beneficiary becauseOf restricted sanctioned : Bool) (violations : Nat) :=
  (beneficiary && becauseOf && restricted,if sanctioned then 0 else 5000 * violations)
--@ 31659 | 急院不得因Medicare身份限制服务，检方民罚上限受正式制裁程序例外；出院计划短住不可行及两种修订不适用同一二十四小时要求 | 民罚固定总检察长依本条起诉、所列同行评审程序正式启动与否，出院固定需后续帮助，不消灭复核申请时限
theorem dischargeWindow :
    medicare true true true false 2 = (true,10000) ∧ medicare true true true true 2 = (true,0) ∧
    medicare true false true false 0 = (false,0) ∧ dischargeTiming false false false 23 = false ∧
    dischargeTiming false false false 24 = true ∧ dischargeTiming true false false 23 = true ∧
    dischargeTiming false true false 23 = true ∧ dischargeTiming false false true 23 = true := by decide

def limitedRoute (satellite affiliated : Bool) := (false,satellite || affiliated)
def urgentName (name hospital clinic limited federalGrant : Bool) :=
  name && !(hospital || clinic || limited || federalGrant)
--@ 31665 31670 | 有限服务诊所卫星或其他关联只解除非基层转介的本条限制，仍无本条基层授权，名称像急诊仍被排除 | 仅限§51J获证和法定关联，第二位为例外开放而非完整转介许可，另取仅凭名称定义路径
theorem clinicStatus (s a : Bool) :
    (limitedRoute s a).1 = false ∧ (limitedRoute s a).2 = (s || a) ∧
    urgentName true false false true false = false ∧ urgentName true false false false false = true ∧
    urgentName true false false false true = false := by decide +revert

def homeApplication (medicareCertified medicaidCertified suitable other : Bool) :=
  (medicareCertified || medicaidCertified,(medicareCertified || medicaidCertified) && suitable && other)
def homeFine (days : Nat) := 10000 * days
--@ 31666 | Medicare或Medicaid任一认证满足初申材料拟制，未满足其余许可要求仍无本款核准路径，持续违法按日各一项 | 非联邦州经营，固定无另行明示授权，核准属可为而非自动，罚额仅反映每天一项上限，认证不豁免
theorem homeScope (other : Bool) :
    homeApplication true false true other = (true,other) ∧ homeApplication false true false true = (true,false) ∧
    homeApplication false false true true = (false,false) ∧ homeFine 3 = 30000 := by simp [homeApplication,homeFine]

def strokeDirectory (review appropriate updated listed web director : Bool) :=
  (review && (!appropriate || updated),listed && web && director)
--@ 31667 | 院前方案须年审且适宜时更新，机构名单每年至少更新一次、网站及每家EMS医疗主管双通道 | 名单保管另足，未评价医学适宜性
theorem strokeList :
    strokeDirectory true false false true false true = (true,false) ∧
    strokeDirectory true true false true true true = (false,true) ∧
    strokeDirectory true true true false true true = (true,false) := by decide

def ownershipBridge (sameDay : Bool) (month : Nat) := sameDay && decide (month < 3)
def officeSites (office allSites : Bool) := office && allSites
--@ 31669 31670 | 诊所手术及紧急照护两类新业主在转让当日申请均有三个月许可效力，手术许可另须列明具体场所 | 分别假定满足定义与排除项，month是已经过完整月，非当日只否认此过渡，非推当然无其他执照
theorem transferBridge (m : Nat) :
    (ownershipBridge true m ≠ ownershipBridge false m ↔ m < 3) ∧
    officeSites true false = false ∧ officeSites true true = true := by simp [ownershipBridge,officeSites]

def doctorReport (action competence complaint good malice : Bool) (days : Nat) :=
  (action && (competence || complaint),decide (days ≤ 30),good && !malice)
def annualSummary (prior zero oath certified registered : Bool) (date : Nat) :=
  (prior || zero) && oath && (certified || registered) && decide (date ≤ 131)
--@ 31674 | 既有可报告行为三十日内与善意无恶意免责独立；上年零报告也须宣誓并按时指定邮寄年表 | §51持证单位，投诉限法定理由，先前有报告则假定如实汇总、无报告时确无应报，年度日期MMDD
theorem annualDiscipline :
    doctorReport true false true true true 30 = (true,true,false) ∧ doctorReport true true false true false 31 = (true,false,true) ∧
    annualSummary false false true true false 131 = false ∧ annualSummary false true true false true 131 = true ∧
    annualSummary true false true true false 201 = false := by decide

def sharpsOversight (consult exceptions annual secret correctUse : Bool) :=
  (consult,exceptions,annual && secret && correctUse)
--@ 31675 31676 | 不复用规章应考虑委员会意见但合理例外可选，医院暴露日志年度报告与保密限用须并存 | 固定持证医院，分别检查规章制定、是否选设例外、日志用途，不把年度报告视为向公众开放
theorem exposurePrivacy :
    sharpsOversight true false true false true = (true,false,false) ∧
    sharpsOversight false true true true true = (false,true,true) ∧
    sharpsOversight true true false true true = (true,true,false) := by decide

def surgery (certified seeking excluded accredited need : Bool) :=
  let clinic := (certified || seeking) && !excluded
  (clinic,clinic && accredited,clinic && accredited && need)
--@ 31679 | 申请Medicare认证也进流动手术诊所规则，认可资质拟制满足条件不替代首次需求认定 | 限明示认可路径，排除§51医院、联邦或州经营，第三位不保证发证
theorem surgicalOriginal :
    surgery false true false true false = (true,true,false) ∧ surgery true false true true true = (false,false,false) ∧
    surgery true false false true true = (true,true,true) := by decide

def councilTravel (necessary official : Bool) := (false,necessary && official)
def radMeeting (chair majority : Bool) (count : Nat) := (chair || majority) && decide (2 ≤ count)
--@ 31640 31682 | 放射防护顾问会每年至少两次由主席召集或多数投票，履职开支不报；医院许可顾问会无报酬但给必要公务差旅 | 比较两个不同委员会，会议假定同一合法途径召集，不以差旅当薪酬
theorem councilExpenses :
    councilTravel true true = (false,true) ∧ councilTravel true false = (false,false) ∧
    radMeeting false true 2 = true ∧ radMeeting true false 1 = false ∧ radMeeting false false 3 = false := by decide

def licensingFine (subsequent : Bool) := if subsequent then (1000,2) else (500,0)
def newOffenses (notified : Bool) (continuing : Nat) := if notified then continuing else 0
--@ 31683 | 首次无照行为罚款上限五百，后犯一千或监禁至二年；部门书面通知后逐日另计不等于逐日自动后犯 | 有效通知主管后持续日数，金额和刑期为备择上限，不计算再犯认定与合并刑
theorem facilityOffense :
    licensingFine false = (500,0) ∧ licensingFine true = (1000,2) ∧
    newOffenses false 3 = 0 ∧ newOffenses true 3 = 3 := by decide

def dispensary (city satisfactory request : Bool) (population : Nat) :=
  if city && decide (50000 ≤ population) then !satisfactory else request
def treatmentClinics (cancer muscular aging cooperating : Bool) := (cancer,muscular,aging && cooperating)
--@ 31684 31685 31686 31687 | 五万城市无合格既有站即须建结核诊疗站，小市或镇经要求须建；癌症及肌营养不良诊所可无合作方，老龄诊所另要求合作 | 分列地方与部门项目，人口据最近全国普查，站点适宜性另定，前三项为已建维持事实
theorem localClinicDuty :
    dispensary true false false 50000 = true ∧ dispensary true true false 50000 = false ∧
    dispensary true false false 49999 = false ∧ dispensary false false true 55000 = true ∧
    treatmentClinics true true true false = (true,true,false) ∧ treatmentClinics true true true true = (true,true,true) := by decide

def hospiceNew (active : Nat) (checked suitable : Bool) := decide (active < 8) && checked && suitable
def hospiceName (used licensed : Bool) := used && !licensed
--@ 31688 | 住院临终照护第八张可过数量关，第九张不行，新发还须先复查，未持证用名亦受禁 | 假定无注销、已咨询及其他条件，续期两年与发新前及其后四年评估不同，不将通过门槛作保证发给
theorem hospiceCap :
    hospiceNew 7 true true = true ∧ hospiceNew 8 true true = false ∧ hospiceNew 7 false true = false ∧
    hospiceName true false = true ∧ hospiceName false false = false := by decide


def emergencyFunding (essential shortage contract eligible : Bool) :=
  (essential && shortage,contract && eligible)
def monitoring (appropriation rules oversight : Bool) := !appropriation || (rules && oversight)
--@ 31690 31691 | 短缺紧急与公共健康必要须同时认定，紧急储备基金受领地方缴款另看指定联邦合同资格 | 仅行政权限和受领路径，固定局长认定，合同包括两项联邦转引，不从有基金推定紧急
theorem shortagePower :
    emergencyFunding true false true true = (false,true) ∧ emergencyFunding true true false true = (true,false) ∧
    emergencyFunding false true true false = (false,false) := by decide

def safetyRule (fee : Nat) (hearing : Bool) := (decide (fee ≤ 500),hearing && decide (fee ≤ 500))
--@ 31694 31699 | 塑料袋与激光两类规章单项罚则上限五百，激光规则另明文听证 | 第一位仅核金额不推豁免一般程序，均可设而非必罚
theorem fiveHundred :
    safetyRule 500 false = (true,false) ∧ safetyRule 501 true = (false,false) ∧ safetyRule 500 true = (true,true) := by decide

def waterLicensing (official privatePond outlet approvedUtility publicAccess : Bool) :=
  (!(official || (privatePond && !outlet) || approvedUtility),!publicAccess)
def waterOrder (supplier necessary ordered : Bool) := supplier && necessary && ordered
--@ 31695 31696 31697 | 私池无流水出口例外和无公众通道禁州资条件不等同，供水人另有必要处理设施命令 | 固定州内法定目的、公务限列明机构、供水例外含获准与特定用途，公费第二位为禁止，第三条限有效命令不判可获补贴
theorem ponds :
    waterLicensing false true false false false = (false,true) ∧ waterLicensing false true true false false = (true,true) ∧
    waterLicensing true false true false true = (false,false) ∧ waterLicensing false false true true true = (false,false) ∧
    waterOrder true true false = false ∧ waterOrder true true true = true := by decide

def treatmentNotice (appropriate female affirmative : Bool) :=
  (appropriate,female,female && affirmative)
--@ 31700 31701 | 放射治疗中的告知询问不随屏蔽适宜性消失；另项反应堆规章及监测义务均受拨款限制 | 分别检验患者程序和机关职责，第三位限获肯定回答的额外义务，适宜性外给，未评医疗方式
theorem radiationOversight :
    treatmentNotice false true true = (false,true,true) ∧ treatmentNotice true true false = (true,true,false) ∧
    monitoring true true false = false ∧ monitoring true false true = false ∧ monitoring false false false = true := by decide

def specificPath (named applied granted registered noRisk exemption : Bool) :=
  (named && applied && granted) || registered || (noRisk && exemption)
def enforcementGate (danger notice prior prompt : Bool) :=
  if danger then prompt else notice && prior
def radiationPenalty (due continuing : Bool) :=
  if due && continuing then (1000,20000,20) else (100,2000,2)
--@ 31703 31704 31706 | 特定许可具名申请核发、登记或依法豁免是替代路径，认定无重大危险本身不等于已豁免 | 限§5M具名许可路径且无一般许可，登记或豁免须由部门依法作出，不推其他法规合规
theorem authorizationPaths :
    specificPath false true true false false false = false ∧ specificPath true true true false false false = true ∧
    specificPath false false false false true false = false ∧ specificPath false false false false true true = true ∧
    specificPath false false false true false false = true := by decide

--@ 31705 31706 | 迟延威胁公共健康安全环境可改为事后迅速给听证机会，不免听证；持续违法加重另须正当通知 | 固定§5N或§5O违法，紧急分支只查其后程序，罚额上下限与监禁年上限可并用，通知后按日另案
theorem noticeAndPenalty :
    enforcementGate true false false true = true ∧ enforcementGate true false false false = false ∧
    enforcementGate false true false true = false ∧ radiationPenalty false true = (100,2000,2) ∧
    radiationPenalty true true = (1000,20000,20) := by decide

def industrialExclusion (primary noAlternative granted within industrial : Bool) :=
  (primary && noAlternative,granted && within && industrial)
def beachAccess (publicAccess fee incidental bundled members : Bool) :=
  (publicAccess,(incidental && bundled) || members,fee)
--@ 31708 | 清洁产品工业排除申请须主用且无合理替代，核准后仍只覆盖期限内工业用途 | 两位分别是材料必要条件及实际例外范围，续期另须再申请
theorem industrialLimits :
    industrialExclusion true false false true true = (false,false) ∧
    industrialExclusion true true true true false = (true,false) ∧ industrialExclusion true true true false true = (true,false) ∧
    industrialExclusion true true true true true = (true,true) := by decide

--@ 31709 | 面向公众收费仍可归公共海滩，附属且含费或专供会员宾客可归半公共 | 固定开放水域洗浴用途，incidental含法定关联场所，members含组织营维专属条件，第三位为收费事实
theorem beachCategories (fee : Bool) :
    (beachAccess true fee false false false).1 = true ∧ beachAccess false true true false false = (false,false,true) ∧
    beachAccess false true true true false = (false,true,true) ∧ beachAccess false false false false true = (false,true,false) := by
  simp [beachAccess]

def diseaseWeekly (designated week ending : Bool) := designated && !(week && ending)
--@ 31710 31611 | 主管部门指定危险疾病决定该周死亡报告范围，交报告但周界非周六中午仍有缺陷 | 固定当地死亡及法定表格，仅本章申报触发，非指定疾病不推无需其他通报
theorem reportingBasis (d : Bool) :
    diseaseWeekly d true false = d ∧ diseaseWeekly d true true = false ∧ diseaseWeekly true false true = true := by
  simp [diseaseWeekly]

def unionPlan (accepted voted : Bool) (cities years : Nat) (site plan : Bool) :=
  (accepted && voted && decide (2 ≤ cities ∧ years ≤ 5),site && plan)
def contractedCamp (accepted approved institution effective : Bool) := accepted && approved && institution && effective
--@ 31711 31716 31717 31718 | 已表决接受的市镇联合最少两个每次至多五年，建立仍须地点和设计批准，替代合同还须部门准合同与机构且持续有效 | 固定§62A适格儿童和本地或附近机构，合同仅拟制建立维持满足，不推免除其他义务
theorem campAlternatives :
    unionPlan true true 2 5 true false = (true,false) ∧ unionPlan true true 2 6 true true = (false,true) ∧
    unionPlan true true 1 3 true true = (false,true) ∧ contractedCamp true false true true = false ∧
    contractedCamp true true true false = false ∧ contractedCamp true true true true = true := by decide

def localCamp (residents : Nat) (mayorVote transferred authorized consistent detailed : Bool) :=
  (decide (residents = 7) && !mayorVote,transferred,authorized && consistent,detailed)
--@ 31712 31713 31714 31715 | 本地营委员会另任七居民且市长无票，受托赠款立即转司库，按令支出仍受信托约束，年末收支详报独立 | 非联合营，已收合法赠款，authorized是委员会指令，detailed含来源用途完整账目
theorem campTrust :
    localCamp 7 true true true true true = (false,true,true,true) ∧
    localCamp 7 false false true false true = (true,false,false,true) ∧
    localCamp 7 false true false true false = (true,true,false,false) := by decide

def minorHospital (governor council adequate books accounts : Bool) :=
  (governor && council && adequate,books && accounts)
--@ 31725 31729 | 州监护未成年人安置须经州长及咨询会批准的新设施容量认定，财务账册须随时供受托人检查 | §62Q衔接学校受托人职责，检查权限于受托人，第一项仅安置前提不等于必须安置
theorem wardSafeguards :
    minorHospital true false true true true = (false,true) ∧ minorHospital true true false true true = (false,true) ∧
    minorHospital true true true true false = (true,false) := by decide

def deptHospitals (rutland lakeville western law internal : Bool) :=
  (rutland || lakeville || western) && !(law && internal)
def patientEntry (suitable disability aged citizen : Bool) := (suitable,disability,aged,aged && citizen)
--@ 31730 31731 31748 | 列名州院须兼守法律及会规，一般收治权限以适宜性为门槛，Lakeville老人列入可收且本州公民优先 | 固定部门医院、院长守规、一般权限含精神障碍者，后三位分别记障碍、仅按老人类别、该类优先；条文模型不断言仍营业
theorem patientPriority :
    deptHospitals false true false true false = true ∧ deptHospitals true false false false true = true ∧
    patientEntry true true true false = (true,true,true,false) ∧ patientEntry true false true true = (true,false,true,true) ∧
    patientEntry false true false false = (false,true,false,false) := by decide

def stateMedicare (date : Nat) (number eligible : Bool) := decide (19890101 ≤ date) && (number || eligible)
def publicBooks (inventory copy audit : Bool) := inventory && copy && audit
--@ 31732 31733 | 自1989年元旦对已有或有资格获号码者服务均须按期向Medicare开账，机构年报还须盘点副本及审计 | 固定州部门运营医院，服务日期非出账日期，实际联邦期限外给，不沿用1991年一次报告
theorem stateAccounts :
    stateMedicare 19881231 true true = false ∧ stateMedicare 19890101 false true = true ∧
    stateMedicare 19890101 true false = true ∧ publicBooks true false true = false ∧ publicBooks true true false = false := by decide

def agingGovernance (supervised chronic agingPrimary : Bool) (trustees term yearly : Nat) :=
  (supervised && chronic && agingPrimary,decide (trustees = 12 ∧ term = 6 ∧ yearly = 2))
def directorSeat (approved doctorate masters field : Bool) (directors : Nat) (chairs : Bool) :=
  (approved && (doctorate || masters) && field,decide (directors = 5) && chairs)
--@ 31734 31735 31736 | Cushing一般监管、慢病院主务与十二名受托人六年任期每年两席并列，后两数相乘十二尚非充分 | 固定Framingham与州长每年一月任命，监管受§64B至M限制，仅文字制度
theorem cushingBoard :
    agingGovernance true true true 12 6 2 = (true,true) ∧ agingGovernance true true true 12 4 3 = (true,false) ∧
    agingGovernance true true false 12 6 2 = (false,true) ∧ agingGovernance false true true 12 6 2 = (false,true) := by decide

--@ 31745 31746 | 委员会经局长同意任院长须指定领域博士或硕士，老龄照护中心五人理事会且院长任主席 | 资质为获认可院校，固定联盟协议与其余席次，不混同十二名院受托人
theorem centerChair :
    directorSeat true false true true 5 true = (true,true) ∧ directorSeat true true false false 5 true = (false,true) ∧
    directorSeat false true false true 5 false = (false,false) ∧ directorSeat true true false true 12 true = (true,false) := by decide

def patientLedger (collected deposited reverts schedule filed : Bool) :=
  (collected && deposited && !reverts,schedule && filed)
def terminatedTrust (ended unrestricted authorized : Bool) := (ended && unrestricted,authorized)
--@ 31737 31738 31739 31740 | 病人服务偿款全收进普通信托、期末不归普通财政，另报年度预计收支；其他信托终止仅无约束余额明令转普通信托 | 所述普通信托为Cushing专户，collected含联邦州款，filed含全部收件方，authorized为转后限定用途
theorem hospitalTrust :
    patientLedger true true false false true = (true,false) ∧ patientLedger true true true true true = (false,true) ∧
    patientLedger false true false true true = (false,true) ∧ terminatedTrust true false true = (false,true) ∧
    terminatedTrust true true false = (true,false) := by decide

def trusteeAction (feeRules publish filed officer desirable : Bool) :=
  (!feeRules || (publish && filed),!feeRules && officer && desirable)
def employeeCoverage (onStaff privateMoney : Bool) := (onStaff,onStaff && privateMoney)
--@ 31741 31742 31743 | 受托人住院收费规则须公开备案且排除转授，其他适宜事项可授院方官员，人员非公共薪资不排除州雇员待遇 | §64J例外依所引§64H，不判断文句不顺部分的其他解释，第二函数另标资金来源事实
theorem feeDelegation (money : Bool) :
    trusteeAction true true true true true = (true,false) ∧ trusteeAction true true false true true = (false,false) ∧
    trusteeAction false false false true true = (true,true) ∧ (employeeCoverage true money).1 = true := by decide +revert

def patientMoney (special : Bool) (amount unclaimedAnniversary transferAnniversary : Nat) :=
  (special && decide (amount ≤ 50),decide (amount < 50),decide (7 < unclaimedAnniversary),
    decide (6 < transferAnniversary),if special then 5 else 3)
def patientBank (independent consent pooled separate desirable : Bool) :=
  (!independent || consent,pooled || (separate && desirable))
--@ 31744 31750 31751 | 专章独立资金存入须同意，一般患者款可统户或适宜时分户；七年未领与汇州六年后可转收入分开，比较年息五与三 | 两个适用分支分开给定，非对同款竞合裁判，两个时间输入为周年刻度非天，假定无欠费用，转收入不灭请求
theorem patientFunds :
    patientBank true false true false false = (false,true) ∧ patientBank true true false true true = (true,true) ∧
    patientMoney false 80 7 0 = (false,false,false,false,3) ∧ patientMoney true 80 8 6 = (false,false,true,false,5) ∧
    patientMoney false 80 15 7 = (false,false,true,true,3) := by decide

--@ 31744 31751 | 同一金额五十美元恰满足Cushing立即汇缴可选路径却不满足两条小额向审计长申报路径 | 整美元、同额无扣款利息的比较，仅是权限边界，金额在实际汇缴与申报时未必相等，均不排除遗嘱检验法院
theorem fiftyDollar (amount : Nat) :
    ((patientMoney true amount 0 0).1 ≠ (patientMoney false amount 0 0).2.1) ↔ amount = 50 := by
  simp [patientMoney]
  omega


def registry (funded resident parkinson listedRelated otherRelated : Bool) :=
  funded && resident && (parkinson || listedRelated || otherRelated)
--@ 31550 | 登记册有拨款且州居民时覆盖帕金森病或相关综合征，列举以外仍可依定义进入 | 仅§243(a)与(b)首句，listedRelated含列举四类，其他由外部定义事实支持，不作诊断或断言个别申报人义务
theorem registryScope :
    registry true true false true false = true ∧ registry true true false false true = true ∧
    registry true false true true true = false ∧ registry false true true false false = false := by decide

def newbornExpenses (designated reimbursed request financial : Bool) :=
  designated && !reimbursed && request && financial
def infantFile (days age : Nat) (extra annual : Bool) :=
  (decide (days ≤ 30),decide (age < 3) && (!extra || annual))
def literature (siblings maternal newborn : Bool) := siblings && maternal && newborn
--@ 31756 31758 31761 | 高危儿运送与初住院支付尚需未获第三方补偿、监护请求及财务条件；诊断三十日与未满三岁资料抽取另限，风险手册两阶段均需 | 分测法定项目，报告固定州内可能致障、医师确诊，年龄仅限儿童病历授权，额外抽取假定研究初批与逐年复批齐备，无诊疗建议
theorem infantRecords :
    newbornExpenses true true true true = false ∧ newbornExpenses true false false true = false ∧
    newbornExpenses true false true true = true ∧ infantFile 30 3 false true = (true,false) ∧
    infantFile 31 2 false false = (false,true) ∧ infantFile 30 2 true false = (true,false) ∧
    literature true true false = false ∧ literature false true true = false := by decide

def assistance (days : Nat) (needy current eligible : Bool) :=
  let application := needy && !current
  (needy && decide (10 < days),application,application && eligible)
def supportLiability (office designated aided : Bool) :=
  (office || designated,!aided,aided)
--@ 31766 31767 31768 31769 | 迟于十日通知虽逾期，在未领救助的困难者仍作申请，合格从通知日起算；费率机关与领助后按类别定责分开 | 固定实际送达、未有在先申请，未推迟报罚则或追溯入院日，通常合同责任限本人、遗嘱执行或管理人，不核亲属支线
theorem applicationDate (d : Nat) :
    (assistance d true false true).2 = (true,true) ∧ assistance 10 true false false = (false,true,false) ∧
    assistance 11 true false true = (true,true,true) ∧ assistance 11 true true true = (true,false,false) ∧
    supportLiability false true true = (true,false,true) ∧ supportLiability true false false = (true,true,false) := by
  simp [assistance,supportLiability]

def stateServices (appropriation need privateActor institution : Bool) :=
  (appropriation && need,privateActor && institution)
def veteranReport (identify assist count collected costs : Bool) (date : Nat) :=
  identify && assist && count && collected && costs && decide (date ≤ 101)
def removalLiability (violation authorized towed : Bool) (fine removal storage : Nat) :=
  if violation then fine + (if authorized && towed then removal + storage else 0) else 0
--@ 31765 31770 31771 | 列名医院开展新服务须拨款及规划合规，特许经营合同另限管辖机构；退伍福利协助和年度三项报告均需 | 固定州部管辖与已识别适格患者，特许相对方为私主体，年报两院书记官日期MMDD，不称历史医院均仍营运
theorem institutionalObligations :
    stateServices false true true true = (false,true) ∧ stateServices true false true true = (false,true) ∧
    stateServices true true true false = (true,false) ∧ veteranReport true true true true false 101 = false ∧
    veteranReport true true true true true 102 = false ∧ veteranReport true true true true true 101 = true := by decide

--@ 31772 | 有效拖走违停车辆时车主须在罚款外另付移走与保管费用，未实际拖走不加该费用 | 固定部门辖地有效规则和授权，金额同单位，未讨论违法拖车
theorem parkingCosts (fine move keep : Nat) :
    removalLiability true true true fine move keep = fine + move + keep ∧
    removalLiability true true false fine move keep = fine := by simp [removalLiability,Nat.add_assoc]

def committeeAssistance (genetic continuing cannotPay advice : Bool) (members : Nat) :=
  (genetic && continuing && cannotPay,advice && decide (members = 5))
def inheritedCouncil (count specialists publicSeats : Nat) (geneticist neurology : Bool) :=
  decide (count = 6 ∧ specialists = 2 ∧ publicSeats = 3) && geneticist && neurology
--@ 31773 31774 31775 31776 | 血友病项目持续需要且不能持续付全费与五人会对资格标准建议分开，遗传障碍专会六人另有专科席次 | 固定法定遗传因子缺乏且有出血倾向、其他标准另足，神经专科限条文指明经验，不能互替顾问会
theorem programCouncils :
    committeeAssistance true true false true 5 = (false,true) ∧ committeeAssistance true true true true 6 = (true,false) ∧
    committeeAssistance false true true true 5 = (false,true) ∧ inheritedCouncil 6 2 3 true true = true ∧
    inheritedCouncil 6 2 3 true false = false ∧ inheritedCouncil 5 2 2 true true = false := by decide

def eventReport (injuries deaths collected reported protocols : Bool) :=
  injuries && deaths && collected && reported && protocols
def investigation (declared present likely : Bool) := declared && (present || likely)
--@ 31777 31778 | 执法相关数据兼收伤亡并报告且须有专业人员报送程序，地方传染病调查在仅可能存在时也可触发 | 独立两种部门信息职责，后一项限法定已指定的其他传染病，另须与当地会商，不推具体操作
theorem informationDuties :
    eventReport false true true true true = false ∧ eventReport true true true true false = false ∧
    eventReport true true true false true = false ∧ investigation true false true = true ∧
    investigation true true false = true ∧ investigation false false true = false := by decide

def religiousFacility (prayer clerics code personnel : Bool) :=
  ((prayer || clerics) && !code,prayer || (clerics && personnel))
--@ 31831 31832 | 两类宗教设施对卫生消防安全建筑规范均留口，医疗监督排除的人群不同 | 固定各自完整经营、对象、专属及场所要件，第二位限本章明确写出者，人员系在岗，其他取患者，未推其他法许可
theorem faithFacilities (code : Bool) :
    (religiousFacility true false code false).1 = (religiousFacility false true code false).1 ∧
    religiousFacility true false true false = (false,true) ∧ religiousFacility false true true false = (false,false) ∧
    religiousFacility false true false true = (true,true) := by simp [religiousFacility]

def freeBed (city operates certified nearby : Bool) (amount : Nat) :=
  !city && !operates && certified && nearby && decide (amount ≤ 1000)
def locationFine (prohibited : Bool) (months : Nat) := if prohibited then 50*months else 0
--@ 31833 31834 | 非自营医院镇为经认定无力支付居民的附近免费床位可年拨一千，拨款不消除禁区占用按月没收风险 | 镇也不管理医院，certified含镇政委员双认定，罚额为每月上限，只取完整月
theorem townHospital :
    freeBed false false true true 1000 = true ∧ freeBed true false true true 1000 = false ∧
    freeBed false false true true 1001 = false ∧ freeBed false true true true 100 = false ∧
    locationFine true 3 = 150 ∧ locationFine false 3 = 0 := by decide

def countyBeds (resident necessary contract : Bool) (months notice : Nat) :=
  (resident && necessary,contract && decide (months ≤ 24),decide (12 ≤ notice))
def tbOversight (internal contracted : Bool) := internal || contracted
--@ 31836 31837 31839 | 居民确需住院触发州责任，县院合同每次至多两年，停用须提前一年书面通知，收转出院在有效合同下仍受部门监管 | 固定患者病类与合格医院，月份按周年，停用通知不测合同延展；对§§78以后适用者固定无§91除外
theorem publicContracts :
    countyBeds true true true 24 11 = (true,true,false) ∧ countyBeds true true true 25 12 = (true,false,true) ∧
    countyBeds true false true 23 12 = (false,true,true) ∧ tbOversight false true = true ∧ tbOversight false false = false := by decide

def chronicIntake (beds inspected licensed complies : Bool) := beds && inspected && licensed && complies
def chestDivision (surplus consent beds licensed : Bool) := surplus && consent && beds && licensed
--@ 31838 31864 | 县院慢病收治和市镇院增设其他胸病科都须始终留足结核床位，前者另检验、许可和守规，后者另有主管判断与批准 | 两种机构分别固定适用，§91豁免排除在县院事实外，不把各自许可条号等同
theorem reserveBeds :
    chronicIntake false true true true = false ∧ chronicIntake true false true true = false ∧
    chronicIntake true true true true = true ∧ chestDivision true false true true = false ∧
    chestDivision true true false true = false ∧ chestDivision true true true true = true := by decide

def localShareTwice (nonresident special : Bool) (cost receipts : Nat) :=
  if nonresident && special then 0 else cost - receipts
--@ 31841 | 住院可收金额不超过合理费用时，两倍地方净负担加实收恰为合理费用，长期非居民且特殊困难例外归州 | 无§91豁免、按法定最后非机构住处归属，金额同单位，两倍避免半分舍入，零仅指无地方费
theorem creditHalf (cost receipts : Nat) (h : receipts ≤ cost) :
    localShareTwice false true cost receipts + receipts = cost ∧
    localShareTwice true false cost receipts + receipts = cost ∧ localShareTwice true true cost receipts = 0 := by
  simp [localShareTwice]; omega

def localSupport (program coordination consultation : Bool) := program && coordination && consultation
def reportRestriction (mandated knownPositive : Bool) := mandated && !knownPositive
--@ 31842 31843 | 当地协调与咨询均为部门项目要求，并非已知阳性却强制以胸片证明无传染性受禁止 | 固定适用学校等制度性要求，例外仅解除本句禁止，不把已知阳性概括成无条件授权，不给临床意见
theorem reportMandate :
    localSupport true true false = false ∧ localSupport true false true = false ∧
    reportRestriction true false = true ∧ reportRestriction false false = false ∧ reportRestriction true true = false := by decide

def hospitalConversion (county contract maintainedThen licensed unneeded : Bool) :=
  !contract && licensed && (county || (maintainedThen && unneeded))
def hospitalTransfer (infeasible approval budget best : Bool) := (infeasible && approval,budget && best)
--@ 31844 31845 31855 | 县院和市镇院无相应合同并取许可后才看改慢病院路径，后者另须生效时已维持且认定不再需要；让州与接收分开 | maintainedThen专指市镇于条文生效时维持该院，合同按§78与§77分别核验，转让另取仍运营但继续或清算不可行，不推自动转移
theorem hospitalRoutes :
    hospitalConversion true false false true false = true ∧ hospitalConversion false false true true false = false ∧
    hospitalConversion false false true true true = true ∧ hospitalConversion true true true true true = false ∧
    hospitalTransfer true true false true = (true,false) ∧ hospitalTransfer true true true false = (true,false) := by decide

def fleet (official owned : Bool) (person accident property : Nat) :=
  official && owned && decide (person ≤ 40000 ∧ accident ≤ 100000 ∧ property ≤ 1000)
def localTrustees (norfolk : Bool) (n : Nat) (braintree appointed : Bool) :=
  (!norfolk || (decide (n = 7) && braintree),appointed)
--@ 31846 31853 | 县院车辆职务责任保险有每人每事故及财损三上限，Norfolk受托人七席且指定任命中一席须居Braintree，任院长另需批准 | 固定§82机构、受托人身份和其余席次，保险限院属车、各项保额统一美元，非强制投保
theorem trusteeLimits :
    fleet true true 40000 100000 1000 = true ∧ fleet true true 40001 100000 1000 = false ∧
    fleet true true 40000 100001 1000 = false ∧ fleet true true 40000 100000 1001 = false ∧
    localTrustees true 7 false true = (false,true) ∧ localTrustees true 7 true false = (true,false) := by decide

def borrowing (temporary legislative county maintenance advisory : Bool) (months : Nat) :=
  (if temporary then county && maintenance && decide (months ≤ 12) else legislative,
   !maintenance || advisory)
def acreage (section84 need : Bool) (acres : Nat) := section84 && need && decide (acres ≤ 500)
--@ 31847 31849 31850 31852 | 一般借款须立法授权，维护临时票据期限一年且县批准另行，借到款仍受开支限额；征地最高五百英亩 | 各限§82适用县，临时初发非续期、maintenance为§85A目的，advisory为在限内；§84前提与第79章手续外给
theorem countyFinance :
    borrowing true false true true false 12 = (true,false) ∧ borrowing true true true true true 13 = (false,true) ∧
    borrowing false false true true true 12 = (false,true) ∧ acreage true true 500 = true ∧ acreage true true 501 = false := by decide

def exemption91 (city satisfactory inDistrict gainedByChange : Bool) (pop : Nat) :=
  ((city && decide (100000 ≤ pop)) || (decide (pop < 100000) && satisfactory)) &&
  !(city && inDistrict && gainedByChange)
--@ 31862 | §78至90豁免大市人口含十万，既入区者不得仅因人口变化新得豁免，较小市镇须已有并持续满意供给 | 固定最近全国人口普查，不另取书面通知并区、主动加入或其他选择支线
theorem districtScope :
    exemption91 true false false false 100000 = true ∧ exemption91 true false true true 100000 = false ∧
    exemption91 false true false false 99999 = true ∧ exemption91 false false false false 99999 = false := by decide


def publicSafety (cupRule towelRule : Bool) (penalty : Nat) :=
  (cupRule || towelRule,decide (penalty ≤ 25),decide (penalty ≤ 500))
def inspector (official obstruct repeatOffense : Bool) :=
  if official && obstruct then (if repeatOffense then 100 else 50) else 0
--@ 31840 31858 | 共用杯巾规章罚款上限二十五，毒物或家用腐蚀品容器规章可设单项处罚上限五百 | 固定公共场所有效禁令与对应违法，第一位杯巾违反有一即可，金额比较不同规章各自上限，非累加或必设
theorem publicPenalties :
    publicSafety true false 25 = (true,true,true) ∧ publicSafety false true 26 = (true,false,true) ∧
    publicSafety true true 501 = (true,false,false) := by decide

--@ 31861 | 销售监管人员履职受妨碍首次与后犯罚款上限不同，非公务不触发 | 固定药食监管检查员、分析员或化学师，美元仅上限
theorem obstructing :
    inspector true true false = 50 ∧ inspector true true true = 100 ∧ inspector false true true = 0 := by decide

def ballotGate (signers voters filed wait : Nat) :=
  0 < voters ∧ voters ≤ 10 * signers ∧ filed ≤ 90 ∧ 60 ≤ wait
def effectiveDay (voteDay : Nat) := max 90 voteDay
--@ 31860 | 恰一成选民第九十日申请，最早满足六十日条件的赞成投票使生效不早于公布后第一百五十日 | 固定市、有效公布、须投票且已获赞成，无共源不可分别处理多数反对等例外，日期以公布日零计，不处理没有投票的解释
theorem electionFloor (wait : Nat) :
    (ballotGate 10 100 90 wait → 150 ≤ effectiveDay (90+wait)) ∧
    ¬ballotGate 9 100 90 60 ∧ ¬ballotGate 10 100 91 60 ∧ ¬ballotGate 10 100 90 59 ∧
    ballotGate 10 100 90 60 ∧ effectiveDay 150 = 150 := by
  unfold ballotGate effectiveDay
  omega

def isolationHospital (city request existing arrangement tb : Bool) :=
  (city || request) && !existing && !arrangement && !tb
def localRegulation (person objects : Bool) := person || objects
def adjoiningReceipt (established adjoining affected : Bool) := established && adjoining && affected
--@ 31865 31866 31867 | 指定非结核危险病市原则必设，镇被请求后同样但有合格替代除外，院内物件亦受规；邻镇病患可收 | 固定有权镇建立的医院，第一位仅新设义务，后项接收授权不等于跨镇运送已合规
theorem townReceipt :
    isolationHospital false true false false false = true ∧ isolationHospital true false false true false = false ∧
    isolationHospital true false false false true = false ∧ localRegulation false true = true ∧
    adjoiningReceipt true true true = true ∧ adjoiningReceipt true false true = false := by decide

def communityCertificate (outside active unwilling unable dangerous board : Bool) (doctors : Nat) :=
  outside && active && (unwilling || unable) && dangerous && (board || decide (2 ≤ doctors))
def detentionRoutes (certified refuses boardRoute concurs immediate : Bool) :=
  (certified && refuses,certified && boardRoute && concurs && immediate)
def inpatientRoutes (leaving serious fear retained : Bool) :=
  (leaving && serious,leaving && serious && fear,retained)
--@ 31868 31869 31875 | §94A非在院认证须危险及不愿或不能，拒检与卫生局紧急两路径有别；§94B在院留置即须申请，托警移送另看离院风险 | active和适当治疗依§94H授权定义外给，两名本州医师或卫生局及成员，危险需法定因果；留置及请求移送属权限，retained为已合法留置
theorem emergencyPaths :
    communityCertificate true true false true true false 2 = true ∧ communityCertificate true true true false true false 1 = false ∧
    communityCertificate true true true false true true 0 = true ∧ communityCertificate false true true true true true 2 = false ∧
    detentionRoutes true true false false false = (true,false) ∧ detentionRoutes true false true true true = (false,true) ∧
    inpatientRoutes true true false true = (true,false,true) ∧ inpatientRoutes true true true false = (true,true,false) := by decide

def observationEnd (expiry petition released : Bool) := !expiry || petition || released
def commitmentProcedure (ordinary requested absent ownCounsel : Bool) :=
  (true,ordinary || requested,requested && absent && !ownCounsel)
def medicalExaminers (firstFull secondFull : Bool) := !(firstFull || secondFull)
--@ 31868 31869 31870 | 移送中心观察十五日届满无申请应释；非紧急局长申请与院长申请无听证请求时两医检查程序不同，请求听证无法出席且无律师须指派 | §94C(1)(2)分别限合格申请，首位告知听证权，第二位须按(1)检查，医生非指定医院全职，未处理宪法追加保障，非羁押指令
theorem commitmentNotice (requested : Bool) :
    observationEnd true false false = false ∧ observationEnd true false true = true ∧
    commitmentProcedure true requested true false = (true,true,requested) ∧
    commitmentProcedure false requested true false = (true,requested,requested) ∧
    commitmentProcedure false true true true = (true,true,false) ∧ medicalExaminers true false = false ∧
    medicalExaminers false false = true := by decide +revert

def treatmentCenter (state contracted protectedSite : Bool) (cost : Nat) :=
  let center := state || contracted
  (center && protectedSite,if center then cost else 0)
--@ 31871 31872 | 法定合同设施亦算中心，需有充分防护；同样费用整笔州负担，不套通常半额地方分摊 | 患者已依§94A至C在指定中心，state为指定州设施，第二位仅指§94E负担，家属居住状态不变
theorem centerCost (cost : Nat) :
    treatmentCenter false true true cost = (true,cost) ∧ treatmentCenter true false true cost = (true,cost) ∧
    treatmentCenter false true false cost = (false,cost) := by simp [treatmentCenter]

def courtAccess (sinceOrder sinceDenial : Nat) (denied : Bool) :=
  6 ≤ sinceOrder ∧ (denied = true → 6 ≤ sinceDenial)
def directorRelease (patient publicHealth : Bool) := patient && publicHealth
--@ 31873 31874 | 法院申请须原裁六个月且前次被拒后另算六个月，院长兼顾本人及公众利益可随时决定 | 再申请以最后驳回计，月数为已过完整月，法院准予实体要件未建模，院长支线只取直接出院
theorem releaseWindows :
    ¬courtAccess 5 0 false ∧ courtAccess 6 0 false ∧ ¬courtAccess 11 5 true ∧ courtAccess 12 6 true ∧
    directorRelease true false = false ∧ directorRelease true true = true := by
  unfold courtAccess
  decide

def homeRemoval (hotel sharing insufficient : Bool) := hotel || sharing || insufficient
def assentNeeded (hospital warrant96 : Bool) := !hospital || warrant96
def acrossTown (home safe hospital warrant96 assent : Bool) :=
  home && safe && (!assentNeeded hospital warrant96 || assent)
--@ 31876 31877 31878 31879 | 从家迁出须另过住所限制，跨镇至医院的一般同意例外在§96令状下反转；忽视再例外漏掉的同意门槛恰在医院且§96 | 固定已感染危险病人、外给有效令状与其他要件，两条均固定安全可行；home为已过§97住所关，旅馆含寄宿，共住指两户以上
theorem assentException (hospital warrant96 : Bool) :
    (assentNeeded hospital warrant96 ≠ !hospital ↔ hospital = true ∧ warrant96 = true) ∧
    homeRemoval false false false = false ∧ homeRemoval false true false = true ∧ homeRemoval false false true = true ∧
    acrossTown true true true false false = true ∧ acrossTown true true true true false = false ∧
    acrossTown false true true true true = false ∧ acrossTown true true true true true = true := by decide +revert

def removalPermit (withinTown goods sick nuisance : Bool) := withinTown && (goods || sick || nuisance)
def goodsWarrant (board cause goods localItem : Bool) := board && cause && goods && localItem
--@ 31880 31881 | 镇内移除许可涵盖感染物、病人或滋扰，保全物品令另须卫生局申请及治安法官有正当怀疑 | 第一位许可仅可发，后者限镇内行李衣物货物与危险病，未把病人许可当作扣物令
theorem propertyControls :
    removalPermit true false true false = true ∧ removalPermit false true true true = false ∧
    goodsWarrant true false true true = false ∧ goodsWarrant false true true true = false ∧
    goodsWarrant true true true true = true := by decide


def recoveryRoute (established : Bool) (elapsed : Nat) :=
  (established && decide (6 < elapsed),established)
--@ 31744 31751 | 两种患者款转州后六年届满不截断已证明请求，此后以普通收入支付 | elapsed为转交后整周年取样，保守比较第七周年及以后与更早时点，固定无抵扣、未付请款、已经证明权利，不定第六周年当日
theorem noClaimExpiry (elapsed : Nat) (proved : Bool) :
    (recoveryRoute proved elapsed).2 = proved ∧
    recoveryRoute true 7 = (true,true) ∧ recoveryRoute true 5 = (false,true) ∧ recoveryRoute false 9 = (false,false) := by
  simp [recoveryRoute]

def regulations94 (commissioner council certification outside : Bool) :=
  (commissioner && council && certification,commissioner && council && outside)
--@ 31875 | 认证内容及院外治疗最低标准为两项可另行规定事项，缺少列明共同主体不由此组合授权 | 仅检验本条授权，certification指§94A认证内容，outside仅院外，不预设规章已发
theorem publicRuleScope :
    regulations94 true true true false = (true,false) ∧ regulations94 true true false true = (false,true) ∧
    regulations94 true false true true = (false,false) := by decide

def ledgerRequirements (records referrals support : Bool) := records && referrals && support
--@ 31672 31681 | 独立透析规章缺转诊安排即使病历完备也未达§53明列内容，§54年度审计数量门槛另算 | 限部门制定规章的必要内容，转诊含双向法定安排，support依主管认定必要，非判断个案
theorem auditNotEnough :
    ledgerRequirements true false true = false ∧ ledgerRequirements false true true = false ∧
    ledgerRequirements true true false = false ∧ medicalAudit true true true 0 = true := by decide

def projectWarnings (change : Bool) (expense days : Nat) :=
  (researchNotice true change false expense && decide (days < 60), !financeNotice true days)
--@ 31577 31579 | 同为提前通知，纯研究成本过十五万与一般具体融资项目的迟延判断异值恰在提前三十至五十九天 | 两项独立项目共用同一提前量，§25C研究书面通知其余内容及机关满足，§25D排除不具体项目、纯受赠
theorem leadDays (days expense : Nat) (high : 150000 < expense) :
    ((projectWarnings false expense days).1 ≠ (projectWarnings false expense days).2) ↔ 30 ≤ days ∧ days < 60 := by
  simp [projectWarnings,researchNotice,financeNotice,high]
  omega

def permitObservation (day : Nat) (petition released : Bool) :=
  observationEnd (decide (15 ≤ day)) petition released
--@ 31868 31869 | 观察第十五日期满须释放或已有法院申请，第十四日期末未触发该届满检查 | 限两条移送中心的观察期，日末为检查点，§94B原院留置须立即申请，未推有申请即必羁押
theorem expirationReview (petition released : Bool) :
    permitObservation 14 petition released = true ∧
    permitObservation 15 petition released = (petition || released) := by simp [permitObservation,observationEnd]

def freeBedEligible (resident incapable selected : Bool) := resident && incapable && selected
--@ 31833 | 免费床位的居住与无力支付均须镇政委员认定，预算不过限仍不能弥补身份条件 | 假定其他条件齐备，居民与无力支付独立外给，selected为两项事实均获证明
theorem freeBedStatus :
    freeBed false false (freeBedEligible true false true) true 900 = false ∧
    freeBed false false (freeBedEligible false true true) true 900 = false ∧
    freeBed false false (freeBedEligible true true true) true 900 = true := by decide
end MA.Health56.Health
#print axioms MA.Health56.Health.placeNotListed
#print axioms MA.Health56.Health.separateReimbursement
#print axioms MA.Health56.Health.healthNotice
#print axioms MA.Health56.Health.separateTravel
#print axioms MA.Health56.Health.transferAndRelease
#print axioms MA.Health56.Health.specialNotSilent
#print axioms MA.Health56.Health.independentClocks
#print axioms MA.Health56.Health.studyConfidentiality
#print axioms MA.Health56.Health.screenedOutStillReviewed
#print axioms MA.Health56.Health.claimPreserved
#print axioms MA.Health56.Health.liableParty
#print axioms MA.Health56.Health.concurrentRheumatism
#print axioms MA.Health56.Health.transportAndEquality
#print axioms MA.Health56.Health.officialAccess
#print axioms MA.Health56.Health.separateMedicalRoles
#print axioms MA.Health56.Health.evidenceNotResult
#print axioms MA.Health56.Health.firstSubmission
#print axioms MA.Health56.Health.pendingProsecution
#print axioms MA.Health56.Health.bilingualCertificate
#print axioms MA.Health56.Health.individualTermination
#print axioms MA.Health56.Health.commercialXor
#print axioms MA.Health56.Health.noContractWaiver
#print axioms MA.Health56.Health.districts
#print axioms MA.Health56.Health.partialDays
#print axioms MA.Health56.Health.emergencyException
#print axioms MA.Health56.Health.exceptionsNotShared
#print axioms MA.Health56.Health.notPermanent
#print axioms MA.Health56.Health.airLegacy
#print axioms MA.Health56.Health.anyoneComplains
#print axioms MA.Health56.Health.dismissalBeforeFine
#print axioms MA.Health56.Health.siting
#print axioms MA.Health56.Health.historicSite
#print axioms MA.Health56.Health.horseBoundary
#print axioms MA.Health56.Health.administrativeRoles
#print axioms MA.Health56.Health.waterLinks
#print axioms MA.Health56.Health.explicitPriority
#print axioms MA.Health56.Health.waiverNarrow
#print axioms MA.Health56.Health.localAction
#print axioms MA.Health56.Health.additionalNotice
#print axioms MA.Health56.Health.yearOfFiling
#print axioms MA.Health56.Health.preservedRights
#print axioms MA.Health56.Health.waterAmounts
#print axioms MA.Health56.Health.residenceBoundary
#print axioms MA.Health56.Health.waterOversight
#print axioms MA.Health56.Health.julyExtra
#print axioms MA.Health56.Health.closedFacility
#print axioms MA.Health56.Health.divisionOfWork
#print axioms MA.Health56.Health.narrowerCertificate
#print axioms MA.Health56.Health.feeNotApproval
#print axioms MA.Health56.Health.ageSeventeen
#print axioms MA.Health56.Health.machineRules
#print axioms MA.Health56.Health.overlappingFine
#print axioms MA.Health56.Health.cityForfeiture
#print axioms MA.Health56.Health.redundantWeek
#print axioms MA.Health56.Health.leadProcess
#print axioms MA.Health56.Health.leadClocks
#print axioms MA.Health56.Health.leadPenalty
#print axioms MA.Health56.Health.housingMisses
#print axioms MA.Health56.Health.noYoungGate
#print axioms MA.Health56.Health.vacationThreshold
#print axioms MA.Health56.Health.lenderDistinction
#print axioms MA.Health56.Health.inspectionAndDamages
#print axioms MA.Health56.Health.underlyingOriginal
#print axioms MA.Health56.Health.sealCriteria
#print axioms MA.Health56.Health.adultEmployee
#print axioms MA.Health56.Health.tanDeadlines
#print axioms MA.Health56.Health.priorApproval
#print axioms MA.Health56.Health.massNotPiece
#print axioms MA.Health56.Health.survivorSupport
#print axioms MA.Health56.Health.nursingRights
#print axioms MA.Health56.Health.patientInformation
#print axioms MA.Health56.Health.emergencyOvertime
#print axioms MA.Health56.Health.graduationClock
#print axioms MA.Health56.Health.accessAsymmetry
#print axioms MA.Health56.Health.dataGovernance
#print axioms MA.Health56.Health.accessPrograms
#print axioms MA.Health56.Health.tobaccoNotice
#print axioms MA.Health56.Health.materials
#print axioms MA.Health56.Health.departmentPublications
#print axioms MA.Health56.Health.researchStatus
#print axioms MA.Health56.Health.separateAccounts
#print axioms MA.Health56.Health.infantReview
#print axioms MA.Health56.Health.saleVersions
#print axioms MA.Health56.Health.noticeAvoidance
#print axioms MA.Health56.Health.sameDayDisclosure
#print axioms MA.Health56.Health.researchClosed
#print axioms MA.Health56.Health.twoPrivacies
#print axioms MA.Health56.Health.perinatal
#print axioms MA.Health56.Health.ageVersions
#print axioms MA.Health56.Health.researchFunding
#print axioms MA.Health56.Health.inpatientHmo
#print axioms MA.Health56.Health.appealTimeline
#print axioms MA.Health56.Health.severableEnforcement
#print axioms MA.Health56.Health.consumerCompliance
#print axioms MA.Health56.Health.violenceGuidelines
#print axioms MA.Health56.Health.workforcePlan
#print axioms MA.Health56.Health.residents
#print axioms MA.Health56.Health.districtCapital
#print axioms MA.Health56.Health.annualRenewal
#print axioms MA.Health56.Health.weeklyCity
#print axioms MA.Health56.Health.publicConvenience
#print axioms MA.Health56.Health.pollutionAuthority
#print axioms MA.Health56.Health.supplement
#print axioms MA.Health56.Health.wellnessBounds
#print axioms MA.Health56.Health.trustCalendar
#print axioms MA.Health56.Health.commissionRoles
#print axioms MA.Health56.Health.twoCouncils
#print axioms MA.Health56.Health.disposalOrder
#print axioms MA.Health56.Health.denialGap
#print axioms MA.Health56.Health.denialDay
#print axioms MA.Health56.Health.publicPrograms
#print axioms MA.Health56.Health.renalLicensing
#print axioms MA.Health56.Health.singleAudit
#print axioms MA.Health56.Health.youthCare
#print axioms MA.Health56.Health.desBoard
#print axioms MA.Health56.Health.educationContact
#print axioms MA.Health56.Health.screeningAlternatives
#print axioms MA.Health56.Health.dentistry
#print axioms MA.Health56.Health.clinicOffer
#print axioms MA.Health56.Health.privileges
#print axioms MA.Health56.Health.dischargeWindow
#print axioms MA.Health56.Health.clinicStatus
#print axioms MA.Health56.Health.homeScope
#print axioms MA.Health56.Health.strokeList
#print axioms MA.Health56.Health.transferBridge
#print axioms MA.Health56.Health.annualDiscipline
#print axioms MA.Health56.Health.exposurePrivacy
#print axioms MA.Health56.Health.surgicalOriginal
#print axioms MA.Health56.Health.councilExpenses
#print axioms MA.Health56.Health.facilityOffense
#print axioms MA.Health56.Health.localClinicDuty
#print axioms MA.Health56.Health.hospiceCap
#print axioms MA.Health56.Health.shortagePower
#print axioms MA.Health56.Health.fiveHundred
#print axioms MA.Health56.Health.ponds
#print axioms MA.Health56.Health.radiationOversight
#print axioms MA.Health56.Health.authorizationPaths
#print axioms MA.Health56.Health.noticeAndPenalty
#print axioms MA.Health56.Health.industrialLimits
#print axioms MA.Health56.Health.beachCategories
#print axioms MA.Health56.Health.reportingBasis
#print axioms MA.Health56.Health.campAlternatives
#print axioms MA.Health56.Health.campTrust
#print axioms MA.Health56.Health.wardSafeguards
#print axioms MA.Health56.Health.patientPriority
#print axioms MA.Health56.Health.stateAccounts
#print axioms MA.Health56.Health.cushingBoard
#print axioms MA.Health56.Health.centerChair
#print axioms MA.Health56.Health.hospitalTrust
#print axioms MA.Health56.Health.feeDelegation
#print axioms MA.Health56.Health.patientFunds
#print axioms MA.Health56.Health.fiftyDollar
#print axioms MA.Health56.Health.registryScope
#print axioms MA.Health56.Health.infantRecords
#print axioms MA.Health56.Health.applicationDate
#print axioms MA.Health56.Health.institutionalObligations
#print axioms MA.Health56.Health.parkingCosts
#print axioms MA.Health56.Health.programCouncils
#print axioms MA.Health56.Health.informationDuties
#print axioms MA.Health56.Health.faithFacilities
#print axioms MA.Health56.Health.townHospital
#print axioms MA.Health56.Health.publicContracts
#print axioms MA.Health56.Health.reserveBeds
#print axioms MA.Health56.Health.creditHalf
#print axioms MA.Health56.Health.reportMandate
#print axioms MA.Health56.Health.hospitalRoutes
#print axioms MA.Health56.Health.trusteeLimits
#print axioms MA.Health56.Health.countyFinance
#print axioms MA.Health56.Health.districtScope
#print axioms MA.Health56.Health.publicPenalties
#print axioms MA.Health56.Health.obstructing
#print axioms MA.Health56.Health.electionFloor
#print axioms MA.Health56.Health.townReceipt
#print axioms MA.Health56.Health.emergencyPaths
#print axioms MA.Health56.Health.commitmentNotice
#print axioms MA.Health56.Health.centerCost
#print axioms MA.Health56.Health.releaseWindows
#print axioms MA.Health56.Health.assentException
#print axioms MA.Health56.Health.propertyControls
#print axioms MA.Health56.Health.noClaimExpiry
#print axioms MA.Health56.Health.publicRuleScope
#print axioms MA.Health56.Health.auditNotEnough
#print axioms MA.Health56.Health.leadDays
#print axioms MA.Health56.Health.expirationReview
#print axioms MA.Health56.Health.freeBedStatus

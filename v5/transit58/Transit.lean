import Std
namespace MA.Transit58.Transit
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section104A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section127A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section128A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section131A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section133A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section134A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section138A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section147A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section153
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section154
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section161
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section162
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section163
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section163A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section163B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section165
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section166
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section167
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section168
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section169
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section170
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section171
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section172
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section172A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section173
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section174
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section175
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section176
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section176A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section177
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section178
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section179
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section180
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section183
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section184
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section185
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section186
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section187
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section188
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section190
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section191
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section196
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section197
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section198
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section198A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section198B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section199
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section200
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section207
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section208
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section209
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section210
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section211
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section212
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section213
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section214
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section215
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section216
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section217
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section218
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section219
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section220
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section221
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section222
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section223
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section224
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section225
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section226
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section227
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section228
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section229
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section231
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section232
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section233
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section234
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section235
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section235A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section236
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section237
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section238
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section239
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section240
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section241
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section241A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section242
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section243
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section244
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section245
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section246
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section247
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section248
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section249
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section250
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section251
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section252
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section65B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section70A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section93A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section100
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section113A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section152A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section153
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section154
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section161
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section69A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section91
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section92
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section93
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section94A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section95
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section96
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section98
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161/Section99
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161D/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161D/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter161D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter162/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter163/Section8


abbrev corridor (approved : Bool) (privateMiles publicMiles : Nat) :=
  approved ∧ 0<privateMiles+publicMiles ∧ privateMiles+publicMiles≤2*privateMiles
abbrev railwayRole (steamClass operate streetClass : Bool) :=
  (steamClass && operate, streetClass && !steamClass)
--@ 36701 36974 37257 | c.160以通常蒸汽铁路类别、c.161以非蒸汽街铁类别区分，非蒸汽电气铁路沿线私人土地占比不低于一半即可越过c.162特别路线条件，仍可能纳入c.160 | 固定部门认可动力、私人土地按章合法取得、分类均已查明，通常类别不取决于单台机车，特殊公司依§4明文承接而非直接按蒸汽类别
theorem combinedLine (p q : Nat) (h : p+q>0) :
    (corridor true p q ↔ q≤p) ∧ railwayRole false true true=(false,true) ∧
    railwayRole true true false=(true,false) ∧ corridor true 1 1 ∧ ¬corridor true 1 2 := by
  refine ⟨?_, by decide,by decide,by decide,by decide⟩
  simp [corridor];omega

abbrev shiftGate (work gap : Nat) := work≤9 ∧ work+gap≤11
abbrev overtime (paid wants threat : Bool) := paid ∧ wants ∧ ¬threat
abbrev regularRest (first second : Nat) (paid : Bool) := 24≤first ∧ 24≤second ∧ paid
--@ 36979 36807 37251 37257 | 受双重转引的电气铁路调度员，月内已有两次带薪整日休息并不保证每日九小时工时及十一小时跨度，反向亦然 | 以法定铁路职工转引适用为前提，调度岗位符合两条，工时及间隔均整小时，无自愿额外加酬或特别紧急，月中其余安排合格，联邦优先另查
theorem dutyAndRest :
    (shiftGate 9 2 ∧ ¬regularRest 25 23 true) ∧
    (regularRest 24 24 true ∧ ¬shiftGate 9 3) ∧
    (regularRest 24 24 true ∧ ¬shiftGate 10 0) ∧
    (regularRest 24 24 true ∧ shiftGate 9 2) := by decide

abbrev twoParts (a b gap : Nat) := shiftGate (a+b) gap
--@ 36979 | 两段强制工作共九小时，间隔从两小时改到三小时即超安排跨度，两段都未增工 | 列举员工，非额外付酬自愿延班，两段之间的全部非工作时间归gap
theorem splitShift (a b gap : Nat) (h : a+b=9) :
    (twoParts a b gap ∧ ¬twoParts a b (gap+1) ↔ gap=2) := by
  unfold twoParts shiftGate;omega

--@ 36979 | 两段连续工时均至少一小时、间隔一小时，各段单独投影同为1至8，两段同时8却不可行 | 普通无例外排班，比较真实联合门槛与仅按各段可安排集合重组的假设检查，不主张公司实际误用
theorem projectedShift (h : Nat) (lo : 0<h) :
    ((∃ k : Nat, 0<k ∧ twoParts h k 1) ↔ h≤8) ∧
    ((∃ k : Nat, 0<k ∧ twoParts k h 1) ↔ h≤8) ∧ ¬twoParts 8 8 1 := by
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,by decide⟩
  · rintro ⟨k,hk,c⟩;unfold twoParts shiftGate at c;omega
  · intro he;exact ⟨1,by decide,by unfold twoParts shiftGate;omega⟩
  · rintro ⟨k,hk,c⟩;unfold twoParts shiftGate at c;omega
  · intro he;exact ⟨1,by decide,by unfold twoParts shiftGate;omega⟩

abbrev workDemand (direct jobThreat noFuture obstruct : Bool) := direct ∨ jobThreat ∨ noFuture ∨ obstruct
--@ 36979 | 以不给未来工作或阻碍任职要求超九小时，与直接要求同样触发禁令，额外报酬本身不足 | 各威胁实际用于要求延时，排除同一延班既被强求又自愿的事实争议，不扩张到单纯跨班间隔
theorem compelledExtra (hours : Nat) :
    (9<hours ∧ workDemand false false true false ∧ workDemand false false false true ∧
      ¬overtime true true true ∧ overtime true true false ↔ 10≤hours) ∧
      ¬overtime false true false := by
  simp [workDemand,overtime];omega

abbrev restSchedule (emergency : Bool) (used later : Nat) := 2≤used ∨ (emergency ∧ 2≤used+later)
--@ 36807 | 法定特别紧急事由把未享的带薪24小时休息移到事后，不消灭缺少的天数 | 仅数完整带薪休息日，事故火洪或生命财产危险引起的异常紧迫事由实际阻碍当月安排，事后另日不重复抵扣
theorem restDeferral (used later : Nat) :
   (restSchedule true used later ∧ ¬restSchedule false used later ↔
     used<2 ∧ 2-used≤later) := by
  simp [restSchedule];omega

abbrev sightGate (signals examined qualified : Bool) := signals → examined ∧ qualified
abbrev crewOrder (hearing insufficient : Bool) := hearing ∧ insufficient
--@ 36800 36808 | 需辨识形状或颜色的岗位须胜任性检查及不失格证明，缺员补足命令不能替代该证明 | 有资格检查人由公司雇用，证明是功能性胜任而非排除所有视觉障碍。听证且主管认为人数不足则须命必要变更
theorem signals (signals hearing : Bool) :
    (crewOrder hearing true ∧ ¬sightGate signals true false ↔ hearing ∧ signals) ∧
    sightGate false false false ∧ ¬sightGate true false true := by
  simp [crewOrder,sightGate]

abbrev qualifiedRole (prior : Bool) (months : Nat) := prior ∨ 24≤months
abbrev breach (standard hostler disabled terminal prior : Bool) (months : Nat) :=
  standard ∧ ¬hostler ∧ ¬(disabled ∧ terminal) ∧ ¬qualifiedRole prior months
--@ 36801 36803 36804 36805 | 标轨司机与车长的两年经历按不同前职计，途中失能的无资格替代仅限抵达终点站，明知促成越站亦受禁 | 排除机库调车；司机按司炉或助手一种经历，车长按制动员。prior 指1911年6月10日前曾任相应职位，不主张联邦资格满足
theorem reliefCrew (driver brakeman : Nat) (known : Bool) :
    (breach true false true false false driver ∧
      ¬breach true false true false false brakeman ∧ known ↔ driver<24 ∧ 24≤brakeman ∧ known) ∧
    ¬breach true false true true false driver ∧ ¬breach false false false false false driver ∧
    ¬breach true true false false false driver ∧ ¬breach true false false false true brakeman := by
  simp [breach,qualifiedRole]

abbrev uniformFine (weeks casesMissed : Nat) := 100*weeks+25*casesMissed
abbrev wearer (hat badge : Bool) := hat ∧ badge
--@ 36799 | 四次值勤漏戴与公司一周不配发罚额相同，只有帽或只有章均不得行使职权 | 乘客或行李运输直接雇员，独立违例不重复归类，非分摊罚额
theorem uniformCounts (w n : Nat) :
   (uniformFine w 0=uniformFine 0 n ↔ 4*w=n) ∧ ¬wearer false true ∧ ¬wearer true false := by
  simp [uniformFine,wearer];omega

--@ 36806 36801 36805 | 每天独立违法，三天无资格驾驶罚金单项上界累计1500，单日不可超过500 | 每日具备标轨非豁免行为，独立同种三天，只论罚金合计上界，监禁和竞合另计
theorem multipleDays (x y z : Nat) (hx : x≤500) (hy : y≤500) (hz : z≤500) :
    x+y+z≤1500 ∧ (x+y+z=1500 ↔ x=500 ∧ y=500 ∧ z=500) := by omega

abbrev passengerWater (miles : Nat) (excluded freeWater freeCups : Bool) :=
   (30≤miles ∧ ¬excluded → freeWater ∧ freeCups)
abbrev crewWater (cold disposable : Bool) := cold ∧ disposable
--@ 36793 36795 36796 | 旅程第30英里触发一般客车免费水和杯义务，不替代乘务机车的冷却水及一次性杯；缺水车每趟罚金至少25 | 单车按整段列车里程，排除私人、卧餐、客厅及相关附属车辆，水质数量、标识与位置等合格，不推短途无其他义务
theorem railWater (miles trips : Nat) :
    (¬passengerWater miles false true false ∧ ¬crewWater true false ∧
      passengerWater miles true false false ↔ 30≤miles) ∧ 25*(trips+1)=25*trips+25 := by
  simp [passengerWater,crewWater];omega

abbrev servicePenalty (wilful : Bool) (amount : Nat) := wilful ∧ 5≤amount ∧ amount≤20
abbrev smokingPenalty (required woman child : Bool) (amount : Nat) :=
    required ∧ (woman ∨ child) ∧ 10≤amount ∧ amount≤50
--@ 36792 36980 36794 | 铁路及街铁故意不供合理便利的没收金区间相同，与铁路强令妇女或儿童乘吸烟车的明文罚额交于10至20 | 只比较各条独立数额，未断定一行为双罚或允许吸烟及反面性别差别待遇，§173另受禁烟及平等规则制约
theorem accommodations (fine : Nat) :
   (servicePenalty true fine ∧ smokingPenalty true false true fine ↔ 10≤fine ∧ fine≤20) ∧
    (smokingPenalty true false true fine ↔ smokingPenalty true true false fine) := by
  simp [servicePenalty,smokingPenalty];omega

abbrev dailyForfeit (days : Nat) := 100*(days-7)
--@ 36981 | 街铁额外候车或卫生设施书面命令，七日满后每延一日百元，两镇均分各增50 | 已通知听证并有有效命令，自收到书面通知按完整日计，两镇使用且持续未遵守
theorem twoTowns (days : Nat) :
   dailyForfeit days=2*(50*(days-7)) ∧
   (dailyForfeit (days+1)>dailyForfeit days ↔ 7≤days) := by
  unfold dailyForfeit;omega

abbrev publicPlatform (allowed demand bar : Bool) := allowed → ¬demand ∧ ¬bar
--@ 36982 | 获准在车台乘坐，禁止要求风险自负和不得仅因该事实阻断索赔是独立约束 | 指车厢platform，bar 仅因该事实拒绝，其他损害因果和抗辩未判
theorem platformRisk (waiver bar : Bool) :
   (publicPlatform false waiver bar ∧ ¬publicPlatform true waiver bar ↔ waiver ∨ bar) := by
  cases waiver <;> cases bar <;> decide

abbrev pupils (regular charged quantity : Nat) := 2*charged≤regular ∧ quantity=10
--@ 36983 36984 | 一般特殊优惠为可，符合通学线路的学生则至多半价且每批十张，奇数分票价向上取整失格 | 适格公私或职业学校通学必要点间、开学日夜，整数分，无特别售票监管改变，未假定MBTA适用
theorem schoolTicket (k : Nat) :
    pupils (2*k+1) k 10 ∧ ¬pupils (2*k+1) (k+1) 10 ∧ ¬pupils (2*k+1) k 9 := by
  simp [pupils];omega

abbrev fareReview (directors revision : Bool) (initial revised : Nat) :=
  if revision then revised else if directors then initial else 0
abbrev noticeTwo (operates affected cityNotice : Bool) (days : Nat) :=
   ((operates ∨ affected) → cityNotice) ∧ 7≤days
--@ 36810 36985 36988 36989 | 街铁同时调价和改变运行，受影响但无线路的镇也应获主管即时书面通知，不能拿满七日车内公告替代；调价还受修订 | c.161 §109承接铁路调价规则；只比较主管依法修订后的价格与董事会原价，不把车内公告用于单纯调价
theorem changedService (d old revised : Nat) :
   (noticeTwo false true true d ∧ ¬noticeTwo false true false d ↔ 7≤d) ∧
    fareReview true true old revised = revised := by simp [noticeTwo,fareReview]

abbrev withdrawal (ends approval : Bool) := ends → approval
abbrev ticketViolation (self attempted usedContrary gaveForValue : Bool) :=
  (¬self ∧ attempted) ∨ usedContrary ∨ gaveForValue
--@ 36987 36990 | 免费换乘取消须批准，票面印有条件仍不得尝试使用他人票或有价转让己票，后者也含未遂 | 正常规则调整与停用区分，无违背票面实际使用时只测试两类行为，非MBTA伪证案
theorem transferTicket (approval : Bool) :
   (withdrawal true approval ∧ ticketViolation false true false false ∧
     ticketViolation true false false true ↔ approval) ∧
   withdrawal false false := by simp [withdrawal,ticketViolation]

abbrev stolenTravel (forged stolen fraud attempted : Bool) :=
   (forged ∨ stolen) ∧ fraud ∧ attempted
--@ 36991 | MBTA伪造或失窃员工或预付通行证欺诈进出未遂，警员当面另影响无证逮捕权限 | 已有进出车站或车辆的尝试，单论本条逮捕授权，不断言必须逮捕
theorem gateAttempt (forged stolen present : Bool) :
   (stolenTravel forged stolen true true ∧ ¬(stolenTravel forged stolen true true ∧ present) ↔
      (forged ∨ stolen) ∧ ¬present) := by
  cases forged <;> cases stolen <;> cases present <;> decide


abbrev trainDiscount (named transferred approved : Bool) :=
   named ∧ (transferred → approved)
abbrev resaleGate (special authorized passenger offered : Bool) :=
   offered ∧ (¬special ∨ (¬authorized ∧ ¬passenger))
--@ 36811 36824 36825 | 州内折价火车票由实际在途善意乘客出售，§198B明留§198A排除，但不消灭§187定班票须同意转让及限指定车次 | 原发价低于全单程票，适格乘客仅出售，不含欺诈等独立事由，列明票约，非授权人
theorem resaleExclusion (named consent : Bool) :
   (¬resaleGate true false true true ∧ ¬trainDiscount named true consent ↔
      ¬named ∨ ¬consent) ∧ resaleGate false false true true := by
  cases named <;> cases consent <;> decide

abbrev overcharge (office paid : Nat) := office+10<paid
abbrev reimburse (days : Nat) (coupon certificate : Bool) := days≤7 ∧ coupon ∧ certificate
--@ 36812 36817 | 车上另购单程票超窗口价10美分仍须交可退差价凭证，忘带季票的持有人另有一周凭双证请求补偿 | 州内同站间，实际已付，额外差价不得重复回收，未认定两种凭证相同
theorem excessAndCoupon (office late : Nat) :
   ¬overcharge office (office+10) ∧ overcharge office (office+11) ∧
   (reimburse late true true ∧ ¬reimburse late false true ↔ late≤7) := by
  simp [overcharge,reimburse]

abbrev mileageCoupon (tenths : Nat) := (tenths+9)/10
--@ 36813 | 实行三英里以下可扣三券的短程选项时，与逐英里见零计一的通常算法差异只在实际不超过两英里 | 正十分之一英里，指定站点已依法换算至终点站，非强制选三券
theorem threeCoupons (d : Nat) (h : 0<d) :
   ((d<30 ∧ mileageCoupon d≠3) ↔ d≤20) ∧
    mileageCoupon 21=3 ∧ mileageCoupon 20=2 := by
  unfold mileageCoupon;omega

abbrev commuteDuty (namedException : Bool) (miles : Nat) := ¬namedException ∧ miles≤15
abbrev sixOClock (people miles : Nat) := 200≤people ∧ miles≤15
abbrev trainPrice (miles annual quarter : Nat) := annual≤3*miles ∧ quarter≤miles
--@ 36815 36822 36823 | 波士顿十五英里线，第200人触发§197通勤车，普通至多十二程票义务无此人数门槛；工人列车依命每向至少两班，两类季价上限相同 | 终点在波士顿，排除§190指名例外，票价条件已批准，工作日或工人班次的各自条件满足，按整里美元
theorem commuterPlan (miles count : Nat) :
    (commuteDuty false miles ∧ ¬sixOClock count miles ↔ miles≤15 ∧ count<200) ∧
    (sixOClock 200 15 ∧ ¬commuteDuty true 15) ∧
    trainPrice miles (3*miles) miles ∧ ¬trainPrice miles (3*miles+1) miles := by
  simp [commuteDuty,sixOClock,trainPrice];omega

abbrev workerSchedule (ordered inbound outbound : Nat) :=
  2≤ordered ∧ ordered≤inbound ∧ ordered≤outbound
--@ 36823 | 工人列车每向两班，四班总量不足以替代双向门槛 | 主管已命每向两班，时刻和特殊车厢认定合格
theorem bidirectional (a b : Nat) (h : a+b=4) :
   (workerSchedule 2 a b ↔ a=2 ∧ b=2) ∧ ¬workerSchedule 2 1 3 := by
  simp [workerSchedule];omega

abbrev ticketExtension (days months : Nat) := 7≤days ∧ 3≤months
--@ 36816 36817 | 州内季票存放至少一周与漏示季票一周内请求补偿的窗口仅第七日重合；前者另限三月一次并等日延长 | 两个独立请求分别计时，按整周和整月，非在存票期同时乘车，排除额外批准
theorem weekWindows (d mo : Nat) :
   (ticketExtension d mo ∧ reimburse d true true ↔ d=7 ∧ 3≤mo) ∧
   (∀ expiration : Nat, expiration+d-expiration=d) := by
  simp [ticketExtension,reimburse];omega

abbrev baggage (requested returned : Bool) (check issued : Bool) :=
    (requested → check) ∧ (returned → issued)
abbrev storage (fri : Bool) (mondayMinute : Nat) := fri ∧ mondayMinute<720
--@ 36819 36820 | 周五到站行李下周一中午前不得收费，免费不消除按请求给票签和交回票签时返还义务 | 抵达或留置日周五，按下周一零时后分钟，未定正午瞬时及其后收费权；returned为缴回签，issued为交回物
theorem fridayStorage (minute : Nat) :
   (storage true minute ∧ ¬baggage true true true false ↔ minute≤719) ∧
   ¬baggage true true false true := by
  simp [storage,baggage];omega

abbrev cycleAsBag (standard season : Bool) (fare : Nat) := standard ∧ ¬season ∧ 10≤fare
--@ 36821 | 标轨普通州内车票满10美分可托运一车按普通行李计重，季票排除；不应强令装箱 | 整分，固定用合格非季票和法定票价，未计回扣，不判公司自愿承运
theorem cycleFare (fare : Nat) :
    (cycleAsBag true false (fare+1) ∧ ¬cycleAsBag true false fare ↔ fare=9) ∧
    ¬cycleAsBag true true fare ∧ ¬cycleAsBag false false fare := by
  simp [cycleAsBag];omega

abbrev issuePass (former injured describes : Bool) := former ∧ injured ∧ describes
abbrev losePass (wrongUse attempt misrep : Bool) := wrongUse ∨ attempt ∨ misrep
--@ 36826 36829 | 受伤前雇员通行证属于明文发行例外，违反条件使用未遂或虚假取得即丧失，不能据此倒推出被列官员请求折价票当然合法 | 仅发行方与列举官员行为分开分析，无c.159 §15其他例外，已写明为本公司服务所受伤害、限本人
theorem formerPass (former victim : Bool) :
    (issuePass former victim true ∧ losePass false true false ↔ former ∧ victim) ∧
    losePass false false true ∧ ¬issuePass true true false := by
  simp [issuePass,losePass]

abbrev listedAgent (requested discounted exceptionGiven : Bool) :=
   requested ∧ discounted ∧ ¬exceptionGiven
abbrev localPass (publicEmployee uniformException executive : Bool) :=
   publicEmployee ∧ ¬uniformException ∧ ¬executive
--@ 36826 36983 | 铁路官员要求为第三方折价亦在发行禁令，街铁另限公职人员免费票，制服警员例外不概括所有公务人员 | §199按列举官员、无其他例外，§107无偿非折价且不兼任董事高管。只比较发行方
theorem officerPass (special : Bool) :
    (listedAgent true true false ∧ ¬localPass true special false ↔ special) ∧
    ¬listedAgent true true true ∧ localPass true false false := by
  simp [listedAgent,localPass]

abbrev carryMail (asked objected petition : Bool) (months : Nat) :=
   asked ∧ ¬(objected ∧ 3≤months ∧ ¬petition)
abbrev oldAward (months votes : Nat) := 2≤votes ∧ months<24
--@ 36830 36831 36832 | 邮政运输价格谈不拢并通知后满三月，期间及时向最高司法法院申请保留运输义务；三人中两票经确认满两年才可再开 | 只比较规定路径，收件请求、邮寄与裁判合法，按整月已届满计，未处理当前联邦邮政体制和优先法
theorem postalClock (mo : Nat) :
   (carryMail true true true mo ∧ ¬carryMail true true false mo ↔ 3≤mo) ∧
   (oldAward mo 2 ∧ ¬oldAward mo 1 ↔ mo<24) := by
  simp [carryMail,oldAward]

abbrev receiptDue (requested dangerous : Bool) := requested ∧ ¬dangerous
abbrev forwardOrder (linked sentPrompt directed : Bool) :=
    (linked → sentPrompt) ∧ directed
--@ 36833 36836 | 无额外危险的货物请求免费收据义务与按指定相连线及时转运可独立违反，给收据不许可改道 | 托运指示明确为另一相连线，不论结果性损害。extra hazardous在本例固定为否
theorem shipping (request prompt : Bool) :
   (receiptDue request false ∧ ¬forwardOrder true prompt true ↔ request ∧ ¬prompt) ∧
   ¬forwardOrder true true false ∧ ¬receiptDue true true := by simp [receiptDue,forwardOrder]

abbrev expressRight (existing recommended indemnified : Bool) :=
   existing ∨ (recommended ∧ indemnified)
abbrev messenger (employed releaseSigned : Bool) (price reference : Nat) :=
   employed ∧ releaseSigned ∧ price≤reference
--@ 36818 36835 36834 36841 | 拟开展本地快递获推荐和书面货损担保进入平等便利路径，不自动满足现业者个人季票的人身请求权免除条件；货运不得不当优待 | 只验本州独营本地快递，拟入者已获依法推荐，非另属信差；价按同类客票，不判断免责合同对其他法律效力
theorem expressEntrant (amount ref : Nat) :
    expressRight false true true ∧ ¬expressRight false true false ∧
    ¬messenger false true amount ref ∧
    (messenger true true amount ref ∧ ¬messenger true false amount ref ↔ amount≤ref) := by
  simp [expressRight,messenger]

abbrev equalService (terms facilities interchange noUndue : Bool) :=
   terms ∧ facilities ∧ interchange ∧ noUndue
--@ 36834 36841 36835 | 货运双方费率相同仍可能缺平等交接或有不当优待；已签单一代理合同不消灭既有本地快递权利 | 同段近似数量与性质，既有本地业务在权利范围内，是否不当和合理平等均为外部事实
theorem depotParity (interchange undue : Bool) :
   (expressRight true false false ∧ ¬equalService true true interchange (!undue) ↔
    ¬interchange ∨ undue) := by cases interchange <;> cases undue <;> decide

abbrev shortHaul (nearRate farRate nearTerminal farTerminal : Nat) :=
   nearRate+nearTerminal≤farRate+farTerminal
--@ 36837 36838 | 近站基础运费更低仍可因终端收费违反长短途规则，差额须超过基础差；§209的一年附加救济需单独计时 | 同起点同向同类同量同时、同线或相连线，含租约运营，§209只看200元没收诉讼门槛，未判独立损害时效
theorem terminalCharges (base delta close distant : Nat) :
    (¬shortHaul base (base+delta) close distant ↔ delta+distant<close) ∧
    ¬shortHaul 90 100 11 0 ∧ shortHaul 90 100 10 0 := by
  unfold shortHaul;omega

abbrev action209 (s : Nat) (oneYear : Bool) :=
    205≤s ∧ s≤208 ∧ oneYear
--@ 36833 36834 36835 36836 36837 36838 36840 | §209只转引之前四条，拒收据的§204已有50元后果、§210波士顿港限制均不进入该200元路径 | 各自构成事实及当事人另足，oneYear 为违例日起一年内起诉，保留实际损害，不论联邦优先
theorem lookbackRange (sectionNo : Nat) (timely : Bool) :
   (action209 sectionNo timely ↔
    (sectionNo=205 ∨ sectionNo=206 ∨ sectionNo=207 ∨ sectionNo=208) ∧ timely) ∧
    ¬action209 204 true ∧ ¬action209 210 true ∧ ¬action209 206 false := by
  cases timely <;> simp [action209] <;> omega

abbrev bostonExport (conflict : Bool) (boston other : Nat) := conflict ∨ boston≤other
--@ 36840 | 同距离等条件波士顿港出口费高于另港时联邦冲突范围改变本州条文拘束，短距须另算比例 | 仅等距、同类同量及同线路条件，联邦法冲突给定，非冲突部分保留，未断言现实可执
theorem portCeiling (b f : Nat) :
   (bostonExport true b f ∧ ¬bostonExport false b f ↔ f<b) := by simp [bostonExport]

abbrev milkRate (can bulk : Nat) (facility : Bool) := can=bulk ∧ facility
abbrev fixMilk (can bulk longer corrected : Nat) :=
   (bulk<can → corrected=bulk ∧ corrected≤longer)
--@ 36842 36843 | 同段散装价低于原罐价而高于系统某长途价，§213按散装价重定且不高于长途的两个数值条件无共同解 | 一人以上申请、通知听证且主管明确判定，给定可比较的统一照护及回罐、相同计价单位。仅为固定费率输入的文字模型，可改动基础费率或排除适用
theorem milkCompatibility (can bulk longer : Nat) (trigger : bulk<can) :
   ((∃ rate, fixMilk can bulk longer rate ∧ milkRate rate bulk true) ↔ bulk≤longer) ∧
   ¬∃ rate, fixMilk 12 11 10 rate := by
  simp [fixMilk,milkRate,trigger]

--@ 36837 36843 | 若另站恰好满足§208同向起点等全部要件且散装费已合规，则上例障碍消失；§213本身取系统内任一长途 | 费率均已含端费，固定一可比长途，未假定所有散装与罐装相同数量
theorem milkConstraint (can bulk far : Nat) (h : shortHaul bulk far 0 0) :
   fixMilk can bulk far bulk := by
  unfold shortHaul at h
  simp [fixMilk];omega

abbrev byCanForfeit (refused : Nat) := 5*refused
--@ 36842 36843 36844 36992 | 按重定费率拒绝罐装乳品每罐五元，费率相等仍另需设施平等；街铁载乳授权本身不含这项金额 | 普通铁路同段散装、已依法定价，罐数独立，不以c.161 §114自动导入普通铁路后果
theorem milkRefusal (refused rate : Nat) :
   ¬milkRate rate rate false ∧ (byCanForfeit refused=200 ↔ refused=40) ∧
    byCanForfeit (refused+1)=byCanForfeit refused+5 := by
  simp [milkRate,byCanForfeit];omega


abbrev readiness (experienced onCall actual openNow : Bool) :=
  experienced ∧ onCall ∧ (openNow → actual)
abbrev scheduled (due now : Nat) := now≤due+15 ∧ due≤now+15
--@ 36726 36727 36728 | 有经验守桥员昼夜须备开桥不意味着可长开，铁路时刻前后十五分钟区间对称 | 桥适用无豁免，仅实过船可开启，车次时刻用连续分钟，进站列车另有合理延长，潮汐与船序裁量未代算
theorem drawControl (time offset : Nat) :
    readiness true true false false ∧ ¬readiness true true false true ∧
    (scheduled time (time+offset) ↔ scheduled (time+offset) time) ∧
    (scheduled time (time+offset) ↔ offset≤15) := by
  simp [readiness,scheduled];omega

abbrev stopDraw (hasBarrier visible signal : Bool) := ¬hasBarrier ∨ ¬visible ∨ ¬signal
abbrev barrier (feet : Nat) (special : Bool) := feet=500 ∨ special
abbrev drawingStop (feet : Nat) (verified : Bool) := 300≤feet ∧ feet≤800 ∧ verified
--@ 36729 36730 36731 | 正常五百英尺联动障碍不能替代昼夜信号，客车任一不可见仍须在300至800英尺停车并确认闭桥 | 两端联动合格，其他获批距离另列，无相邻交叉例外，未证明昼夜能见
theorem hiddenBarrier (d : Nat) :
   (barrier 500 false ∧ stopDraw true true false ∧ drawingStop d true ↔ 300≤d ∧ d≤800) ∧
   stopDraw true false true ∧ stopDraw false true true ∧ ¬drawingStop 500 false := by
  simp [barrier,stopDraw,drawingStop]

abbrev interposed (separation : Nat) (betweenFlag : Bool) :=
  betweenFlag ∧ separation≤600
--@ 36731 36747 | 两铁路平交点相距六百英尺且中间有开启桥时一次停车条款可重合，停车点同时距桥三百至八百且距前一交点至多五百要求另验 | 同线客车两路均载客，未豁免；前一交点在前方d，桥再向前300，只测首交点与桥的区间，不推可通行信号
theorem singleStop (d : Nat) :
    (interposed 600 true ∧ drawingStop (d+300) true ↔ d≤500) ∧
    ¬interposed 601 true := by
  simp [interposed,drawingStop]

abbrev unusedBridge (years : Nat) (granted : Bool) := 5≤years ∧ granted
abbrev drawConsequences (special : Bool) (penalty : Nat) :=
  if special then penalty=100 else 3≤penalty ∧ penalty≤50
--@ 36732 36733 36734 | 五年未开桥仅具豁免可能；无豁免下司机违反125的百元特别没收与通常3至50不能并取同一金额 | 明确豁免含§125时不构成该项，§126每次司机与每日企业分别适用，排除故意另行破坏
theorem inactiveDraw (y p : Nat) :
   (unusedBridge y true ∧ ¬unusedBridge y false ↔ 5≤y) ∧
   ¬(drawConsequences true p ∧ drawConsequences false p) := by
  simp [unusedBridge,drawConsequences];omega

abbrev cutService (years months stops lost : Nat) (diminishes : Bool) :=
   (5≤years ∧ diminishes, 12≤months ∧ stops<10*lost)
abbrev stationGate (relocated agency council : Bool) (notice : Nat) :=
    if relocated then agency ∧ council else agency ∧ 30≤notice
--@ 36735 36736 | 五年常年站实质减停与连续十二月列车削站超一成可分叉；十站中减一站未达列车门槛仍可能需站点审批 | 未弃线搬迁，站点比较同线其他站后实质性为给定，假日及不可控中断按条文排除，列车未整班停运
theorem serviceCuts (stops loss : Nat) :
   (cutService 5 12 10 1 true).1 ∧ ¬(cutService 5 12 10 1 true).2 ∧
   ((cutService 4 12 stops loss true).2 ∧ ¬(cutService 4 12 stops loss true).1 ↔ stops<10*loss) ∧
   (cutService 4 12 10 2 true).2 := by
  simp

--@ 36735 36736 36737 | 站点放弃与单班列车停运均受约束时，听证前公告15至29日仅够列车通知，合法迁站另需所在地和主管书面批准 | 站点五年、列车十二月已满足，分别张贴范围合规、已公听。列车听证后60日决定不反推默示批准
theorem stationNotice (days : Nat) :
   (15≤days ∧ ¬stationGate false true true days ↔ 15≤days ∧ days≤29) ∧
    stationGate true true true days ∧ ¬stationGate true true false days := by
  simp [stationGate];omega

abbrev operatorAward (years : Nat) (revised : Bool) := years<5 ∨ ¬revised
abbrev terminalCertificate (notice hearing interest filed : Bool) := notice ∧ hearing ∧ interest ∧ filed
--@ 36740 36741 | 站场占用补偿裁决超过五年未修订仍约束；场站经营资格须另有公告听证、公益认定和备案 | 两个程序分别适用，前者双方铁路公司已有占用关系，未计三十日内书面请求司法复核，后者符合c.156及协议前提
theorem useAward (years : Nat) (filed : Bool) :
    (operatorAward years false ∧ ¬operatorAward years true ∧
      terminalCertificate true true true filed ↔ 5≤years ∧ filed) := by
  simp [operatorAward,terminalCertificate]

abbrev switchPenalty (days : Nat) := 200+5*days
abbrev switchLighting (night exempt controlled : Bool) := night ∧ ¬exempt ∧ ¬controlled
--@ 36742 36743 36744 | 客货混行轨不合格道岔罚金按铺设加每日计，夜场有联锁信号能排除灯具要求但不能解除防夹堵塞 | 单道岔、非桥护轨，固定非主管认可防夹法；联锁区灯具另项，先假定无特别豁免
theorem switchingYard (d : Nat) :
   switchPenalty (d+1)=switchPenalty d+5 ∧
   ¬switchLighting true false true ∧ switchLighting true false false ∧
   100<switchPenalty d := by
  simp [switchPenalty,switchLighting];omega

abbrev parallelTrack (deg sep : Nat) (ladder : Bool) :=
   156+deg≤sep ∧ (ladder → 204≤sep)
abbrev lowSignal (height offset deg : Nat) (impracticable : Bool) :=
  102+deg≤offset ∨ (height≤36 ∧ impracticable ∧ 78+deg≤offset)
--@ 36746 | 场内平行梯线17英尺和13英尺加每度一英寸双限；矮信号例外只在高不超36且确不可行时将界降低24英寸 | 新建平行相邻轨同时适用，英寸整数曲率，信号两轨间，排除地点特免
theorem curveYard (angle offset : Nat) :
   (parallelTrack angle 204 true ↔ angle≤48) ∧
   (lowSignal 36 offset angle true ∧ ¬lowSignal 37 offset angle true ↔
     78+angle≤offset ∧ offset<102+angle) := by
  simp [parallelTrack,lowSignal];omega

abbrev overhead (ordered guarded exempt : Bool) (height : Nat) :=
  (ordered → guarded) ∧ (exempt ∨ 270≤height)
--@ 36745 36746 | 场内新建跨线桥满足22英尺6英寸净高不替代已下令的防护，净高特免亦不当然解除防护 | 从轨顶量，§134A特免限指明地点，不计算另附特免条件
theorem overheadRules (height : Nat) :
   (overhead true true false height ∧ ¬overhead true false false height ↔ 270≤height) ∧
    ¬overhead true false true height := by simp [overhead]

abbrev crossingStop (freight bothPassenger : Bool) := freight ∨ bothPassenger
abbrev sharedSignal (approved both : Bool) := approved ∧ both
abbrev unilateral (live own paid : Bool) := live ∧ (own ∨ paid)
--@ 36747 36748 36749 | 双客运平交，§136双方采纳是一般信号例外门槛；§137单方自费路径在书面批准持续、另一方未偿分摊时只给申请方明文豁免 | 同一联锁或自动系统，符合法定通知听证，暂将§137作为另行特别授权，若采纳与支付不同步须另作解释
theorem signalPaths (both paid : Bool) :
    (crossingStop false true ∧ unilateral true true paid ∧ ¬unilateral true false paid ∧
      ¬sharedSignal true both ↔ ¬paid ∧ ¬both) ∧
    unilateral true false true ∧ ¬unilateral false true true := by
  simp [crossingStop,unilateral,sharedSignal]

abbrev locomotiveSignal (rods blasts : Nat) (ring forbidden continuing : Bool) :=
   80≤rods ∧ (ring ∨ (3≤blasts ∧ ¬forbidden)) ∧ continuing
abbrev onGrade (publicRoad otherOrder electrical : Bool) :=
    (publicRoad ∨ otherOrder) ∧ ¬electrical
--@ 36750 36752 36754 36755 37252 | 须设板的平交满80杆可持续鸣钟满足州文义，书面禁笛使只用三声汽笛路径关闭；电气铁路明文排除§138 | 州法局部比较，已装至少35磅钟及汽笛、无免牌，otherOrder指其他通行处经批准须设，电气铁路另有主管规则，联邦汽笛优先须另查
theorem whistleOrder (d : Nat) :
   (locomotiveSignal d 0 true true true ∧ ¬locomotiveSignal d 3 false true true ∧
      locomotiveSignal d 3 false false true ↔ 80≤d) ∧
   onGrade true false false ∧ onGrade false true false ∧ ¬onGrade true true true := by
  simp [locomotiveSignal,onGrade]

abbrev collisionLiability (missing caused gross illegal contributes : Bool) :=
   missing ∧ caused ∧ ¬((gross ∨ illegal) ∧ contributes)
--@ 36750 36864 | 平交信号欠缺须对损害有贡献；受害人一般疏忽本身不足阻却，重大或故意疏忽、违法另须有贡献 | §138所述碰撞、既有伤损且信号要求实际适用，gross含故意，未判共同过失及另法救济
theorem crossingLiability (illegal contributes : Bool) :
   (collisionLiability true true false illegal contributes ↔ ¬illegal ∨ ¬contributes) ∧
   collisionLiability true true true true false ∧ ¬collisionLiability true false false false false := by
  cases illegal <;> cases contributes <;> decide

abbrev manualWarning (grade designated throughTrain audio visual : Bool) :=
   grade ∧ designated ∧ throughTrain ∧ (audio ∨ visual)
--@ 36751 36764 | 平交指定且有直通列车时，手动警告可只可见或只可听；高架跨公路不同，自动警号由主管指定 | 公共道路，铁路负担手动装置，测试本款义务覆盖且有合规警告；高架授权不推定已发令
theorem elevatedWarning (audio visual : Bool) :
   (manualWarning true true true audio visual ∧ ¬manualWarning false true true audio visual ↔
     audio ∨ visual) ∧ ¬manualWarning true false true true true := by simp [manualWarning]

abbrev ordinaryBoard (letter : Nat) (substitute : Bool) := 9≤letter ∨ substitute
abbrev approachSigns (left right : Nat) := 250≤left ∧ 250≤right
--@ 36754 36756 36762 | 道口横牌字高九英寸或获准两侧替代牌，不替代市镇道路两侧每侧至少250英尺预警牌，也不自动满足铁路反光要求 | 无释放，实测到最近轨，替代版获批准，反光只论铁路公司维持设备
theorem twoWarnings (a b : Nat) (reflective : Bool) :
   (ordinaryBoard 9 false ∧ ¬approachSigns a b ∧ reflective ↔
     (a<250 ∨ b<250) ∧ reflective) ∧ ordinaryBoard 8 true ∧ ¬ordinaryBoard 8 false := by
  cases reflective <;> simp [ordinaryBoard,approachSigns] <;> omega

abbrev cityDelay (days : Nat) (released prevented : Bool) :=
   60≤days ∧ ¬released ∧ ¬prevented
abbrev railDelay (afterMonths days : Nat) := 4≤afterMonths ∧ 60≤days
--@ 36756 36757 36758 36759 | 书面求牌四月交货期届满再60日，铁路责任门槛已至，市镇因其未交而无法设置则免；主管释放为另一排除 | 日数分别自义务怠于履行起算，铁路按四月期满后计，阻却系因果事实，§145不推算起罚是否回溯
theorem warningDelay (d : Nat) (released failure : Bool) :
   (railDelay 4 d ∧ ¬cityDelay d released failure ↔
     60≤d ∧ (released ∨ failure)) ∧ ¬railDelay 3 d := by
  cases released <;> cases failure <;> simp [cityDelay,railDelay]

abbrev boardProfit (replacement : Bool) (netCost price : Nat) :=
   price=0 ∨ (replacement ∧ price=netCost)
--@ 36757 36760 | 首次供牌不得收费，补牌可要净成本；非法毁牌罚金至多10元并非净成本上限 | 正净成本，不推定可收部分费用，比较完整净价选项，罚金归放置维护机关一方
theorem replacementCost (cost : Nat) :
   (boardProfit true cost cost ∧ ¬boardProfit false cost cost ∧ ¬cost≤10 ↔ 10<cost) := by
  simp [boardProfit];omega

abbrev railroadForfeit (order141 order147 neglect : Bool) :=
   (order141 ∨ order147) ∧ neglect
--@ 36755 36761 36763 | 城镇请求设牌未形成决定不等于§141命令，保护道口有效命令也可独立触发无理怠于履行的千元上限 | 前者经公示听证决定，后者通知听证后需安装维护运营，未处罚单纯有令情形
theorem crossingOrder (sign guard : Bool) :
   (railroadForfeit sign guard true ∧ ¬railroadForfeit sign guard false ↔ sign ∨ guard) ∧
   ¬railroadForfeit false false true := by simp [railroadForfeit]

abbrev protectedTown (contract fourteen legacy : Bool) := contract ∧ (fourteen ∨ legacy)
--@ 36761 37141 | MBTA合同运营铁路的道口保护费，Boston落在明列十四市镇；Bedford列五十一，能否按旧六十四分支排除取决于转引解释 | 当前§1未直接定义六十四，legacy为另核事实，不用五十一自动替代；只问特定不分摊，不推出其他市镇必缴
theorem unresolvedBoundary (legacy : Bool) :
   protectedTown true true legacy ∧ (protectedTown true false legacy ↔ legacy) ∧
   ¬protectedTown false true true := by simp [protectedTown]

abbrev obstructionPetition (rail : Bool) (citizens : Nat) := rail ∨ 10≤citizens
abbrev freightGap (sufficient : Bool) (minutes : Nat) := sufficient ∧ 3≤minutes
--@ 36767 36768 37252 | 后续货列留足3分钟仍须实际足够旅客过轨；平交禁编组命令另行限制；电气铁路§151及152排除 | 通常铁路前次占道已满足条文前提，重复进入时旅客仍待过，主管已按申请、通知听证后发令且生效，联邦优先保留
theorem freightCrossing (m : Nat) (prohibited : Bool) :
   (freightGap true m ∧ ¬freightGap false m ∧ ¬prohibited ↔
      3≤m ∧ ¬prohibited) := by simp [freightGap]

--@ 36766 | 林木遮挡平交视野，铁路公司与十名本镇公民为替代申请途径，未列铁路同意为居民门槛 | 向适格县委员申请，通知听证后依安全需要命令及定损，非申请即准砍
theorem standingWood (n : Nat) :
   (obstructionPetition true n ∧ ¬obstructionPetition false n ↔ n<10) := by
   simp [obstructionPetition]


abbrev waySigns (violations : Nat) := 50*violations
abbrev bridgeGuards (elapsed monthsAfter : Nat) := if 60≤elapsed then 200*monthsAfter else 0
--@ 36739 37130 | 铁路中间站名显示义务按次，街铁桥护栏违令满60日后按月；四次漏示对应期后一个完整月 | 独立案件，不含不足月；monthsAfter为满60日后另过的整月，主管令已送达
theorem guardOrder (miss mo : Nat) :
    (waySigns miss=bridgeGuards 60 mo ↔ miss=4*mo) ∧
    bridgeGuards 59 0=0 := by simp [waySigns,bridgeGuards];omega

abbrev brakes (passenger freightOnly four : Bool) :=
   passenger ∨ (freightOnly ∧ ¬four)
abbrev powerGate (allFour enabled beforeEnd : Bool) :=
   ¬allFour ∧ ¬(enabled ∧ beforeEnd)
--@ 36770 36771 36778 36779 | 仅一辆四轮货车免自身普通制动要求，不能使混编列车免动力制动，整列四轮或有效限期豁免才排除指定条 | 州内两点，§162已经听证、有正当理由且实际豁免§155；区分列车可控性与单车义务，联邦另查
theorem consist (allFour grant live : Bool) :
   (¬brakes false true true ∧ powerGate allFour grant live ↔ ¬allFour ∧ (¬grant ∨ ¬live)) ∧
   brakes true false true ∧ ¬powerGate true false false := by
  cases allFour <;> cases grant <;> cases live <;> decide

abbrev brakemen (cars workers : Nat) := cars≤2*workers
--@ 36770 | 按客列每两车至少一人并向上取整，奇数车再增一车不增加最低人数 | 正数车且只验客列普通条文人数，货车末车另定
theorem oddCoach (k : Nat) :
   brakemen (2*k+1) (k+1) ∧ brakemen (2*k+2) (k+1) ∧ ¬brakemen (2*k+1) k := by
  unfold brakemen;omega

abbrev powerBrake (drive train moving normal emergency recorded : Bool) :=
  drive ∧ train ∧ moving ∧ normal ∧ emergency ∧ recorded
--@ 36771 | 动力制动可控仍不省略主管的行进中常态和紧急两类定期测试及记录 | 机车装置与列车比例功能均合格，联合检验两主体任务，检查与测试均计
theorem emergencyBrake (ordinary emergency : Bool) :
   (powerBrake true true true ordinary emergency true ↔ ordinary ∧ emergency) ∧
    ¬powerBrake true true false true true true := by simp [powerBrake]

abbrev coupling (twoEnds autoImpact handsFree flat handles : Bool) :=
  twoEnds ∧ autoImpact ∧ handsFree ∧ ((flat ∧ autoImpact) ∨ handles)
--@ 36772 36773 36774 | 自动挂钩平板车可以免端侧扶手，不能免两端规定车钩与解钩无需人员进入 | 自有合法货车，州内运输，§156已有有效规定，未另令或豁免
theorem flatCar (impact release : Bool) :
   (coupling true impact release true false ∧ ¬coupling true impact release false false ↔
     impact ∧ release) ∧ ¬coupling false true true true true := by
  cases impact <;> cases release <;> decide

abbrev drawBar (standard : Bool) (loaded : Nat) :=
  let empty := if standard then 69 else 52
  loaded≤empty ∧ empty≤loaded+6
abbrev penalty160 (s : Nat) := s=155 ∨ s=157 ∨ s=158 ∨ s=159
--@ 36775 36777 36772 | 半英寸为单位，空载标准轨69与窄轨52、加载降高不超6的区间不交；§160列§159未列§156 | 只测空载按标准、加载不升高，未豁免。§156仍独立义务，不推无别的处罚
theorem bars (height : Nat) :
   ¬(drawBar true height ∧ drawBar false height) ∧ drawBar true 63 ∧ ¬drawBar true 62 ∧
   penalty160 159 ∧ ¬penalty160 156 := by
  simp [drawBar,penalty160];omega

abbrev emergencyTools (ordered placed marked : Bool) := ordered → placed ∧ marked
abbrev streetTools (jack approvedOther : Bool) := jack ∧ approvedOther
--@ 36780 37140 37139 37251 | c.162列入街铁§98而跳过§99，普通铁路应急工具书面令及显目标识与街铁千斤顶并非同一要求 | 电气铁路只比较明文转引，不排除另有规定，已依§98满足主管要求，§99未列不推绝对豁免
theorem toolKit (jack display : Bool) :
   (emergencyTools true true display ∧ ¬streetTools jack true ↔ display ∧ ¬jack) ∧
    emergencyTools false false false ∧ ¬streetTools true false := by
  simp [emergencyTools,streetTools]

abbrev trackGear (shield wiper roof : Bool) (front rear : Nat) :=
    shield ∧ wiper ∧ roof ∧ 300≤front ∧ 300≤rear
--@ 36781 36798 | 夜间轨道机动车需全天风挡可控清洁器顶盖及前后各300英尺，单灯更亮不抵另一灯不足 | 州内两点间、日落前30分至次日日出后30分内、晴天无替代灯令，尾灯红色
theorem lightRange (front rear : Nat) (h : front+rear=600) :
   (trackGear true true true front rear ↔ front=rear) ∧
    ¬trackGear true false true 300 300 := by
  simp [trackGear];omega

abbrev passengerEscape (date left right : Nat) (outward lateral : Bool) :=
  date≤19790101 ∨ (2≤left ∧ 2≤right ∧ (outward ∨ lateral))
abbrev platformEnds (p a b : Bool) := p → a ∧ b
--@ 36782 36786 | 1979年1月1日后制造的客车，两侧共四逃生窗仅二比二满足，还须外开或横滑门；两端平台门另查 | 全车同型通行门、快速逃生窗，设平台并由铁路拥有或在州内经常使用，两端门型已获认可
theorem emergencyWindows (a b : Nat) (total : a+b=4) :
    (passengerEscape 19790102 a b false true ↔ a=b) ∧
    passengerEscape 19790101 1 3 false false ∧ ¬platformEnds true true false := by
  simp [passengerEscape,platformEnds];omega

abbrev railHeat (approved emergency stove : Bool) := approved ∧ (stove → emergency)
abbrev lighting (naphtha : Bool) (temp : Nat) := ¬naphtha ∧ 300≤temp
abbrev streetHeat (missed : Nat) (unavoidable : Bool) := if unavoidable then 0 else 25*missed
--@ 36784 36785 36976 | 普通铁路紧急临时炉仍需书面认可；客车照明油即使燃点达300华氏度仍须无石脑油成分；街铁供暖不履行按趟另有不可避免例外 | 无另行豁免或实验许可，街铁客车已在指定供暖时段内，比较各项独立条件
theorem winterEnergy (n : Nat) :
    ¬railHeat false true true ∧ railHeat true true true ∧
    ¬lighting true 300 ∧ lighting false 300 ∧
    (streetHeat n false=streetHeat n true ↔ n=0) := by
  simp [railHeat,lighting,streetHeat];omega

abbrev enclose (month : Nat) (attended : Bool) :=
   attended ∧ (month=12 ∨ (1≤month ∧ month≤3))
--@ 36977 36978 | 十二月至三月车台须持续值守则需核准防护，两日内趟次增加不改变按日百元上界 | 街铁载客运行，天数为连续违规日，非制裁必取上界
theorem staffedPlatform (month : Nat) :
   (enclose month true ↔ month=12 ∨ month=1 ∨ month=2 ∨ month=3) ∧
   ¬enclose month false ∧ (100*(2:Nat)=200) := by
  simp [enclose];omega

abbrev privateLine (owner crossingApproval connection tracksAllowed : Bool) :=
   owner ∧ crossingApproval ∧ connection ∧ tracksAllowed
abbrev boiler (date : Nat) (railCorp filed : Bool) :=
   ¬railCorp → filed ∧ date≤630
--@ 36880 36881 36787 | 私货线取得地权人、连接铁路和道路适格批准仍受已定股数限制；非铁路公司机车使用者另需6月30日前报资料 | 连接他路且跨公路、主管同意为必要且实际附轨数条件，使用者非免除，锅炉检测另验，日期月日编码
theorem privateEngine (date : Nat) :
    (privateLine true true true true ∧ ¬privateLine true true true false ∧
      boiler date false true ↔ date≤630) ∧ boiler date true false := by
  simp [privateLine,boiler]

abbrev experiments (days locomotives : Nat) := days≤30 ∧ locomotives≤2
abbrev secondValve (retards raises : Bool) (old new limit : Nat) :=
  (retards ∨ raises) → old<new ∧ new<limit
--@ 36790 | 安全阀消声影响排汽或增压时备阀设点须严格居中，整数刻度至少留两格 | 普通铁路，消声设备另足且备阀不带该装置，输入单位为同一离散刻度
theorem experimentsAndValves (old limit : Nat) :
    (∃ p, secondValve false true old p limit) ↔ old+2≤limit := by
  simp [secondValve]
  constructor
  · rintro ⟨a,ha,hb⟩;omega
  · intro h;exact ⟨old+1,by omega,by omega⟩

--@ 36788 36791 | 同一时点三台开展未批准降噪试验不满足例外，即使只一日；一台单独逾30日持续超期d日罚金区间宽度仍为200 | 单台计算，无其他违规，按超期持续运行天数计
theorem experimentRun (d : Nat) :
   experiments 30 2 ∧ ¬experiments 1 3 ∧ ¬experiments (31+d) 1 ∧
   (300+5*(d+1))-(100+5*(d+1))=200 := by
  simp [experiments];omega

abbrev drivePower (steam electric approved : Bool) := electric ∨ (approved ∧ ¬steam)
--@ 36769 37076 37077 | 两类铁路可用电力，街铁其他动力许可排除蒸汽，另行经营非轨道客货车辆须主管批准 | 不以c.160未明文排除蒸汽推论许可，§44适用159A及B部分另核
theorem streetPower (approved : Bool) :
   drivePower false true false ∧ ¬drivePower true false true ∧
   (drivePower false false approved ↔ approved) := by simp [drivePower]

abbrev wires (privateSite ownsConsent municipal : Bool) :=
   if privateSite then ownsConsent else municipal
abbrev avoidCurve (prior vote hearing necessity granted : Bool) :=
   prior ∨ (vote ∧ hearing ∧ necessity ∧ granted)
--@ 37078 37088 37089 | 业主同意架设私人地上传输线不当然授权街铁绕弯离开公路铺轨，先有地方同意再走听证确认程序 | 营业获准且必要线路，排除既存权、1901年6月14日前特殊情况及其他目的例外，§55审批为可
theorem privateWire (granted : Bool) :
    (wires true true false ∧ ¬avoidCurve false true true true granted ↔ ¬granted) ∧
    ¬avoidCurve false false true true true := by simp [wires,avoidCurve]

abbrev onOtherTrack (owner safe electric otherRail : Bool) :=
   owner ∧ safe ∧ (otherRail → electric)
abbrev compelled (petition hearing reasonable publicGood : Bool) :=
   petition ∧ hearing ∧ reasonable ∧ publicGood
--@ 37079 37080 37081 | 公司间同意及安全条件与主管命令车厢互通的要件不同，街铁借普通铁路轨道另需电化 | 只测正常自愿路径与另有申请、通知公听的命令裁量，owner为明确许可，safe含适用监管条件，入线后运营责任仍随本线公司
theorem interchangePower (owner electric : Bool) :
   (onOtherTrack owner true electric false ∧ ¬onOtherTrack owner true electric true ↔
     owner ∧ ¬electric) ∧ compelled true true true true ∧ ¬compelled true false true true := by
  cases owner <;> cases electric <;> decide

abbrev routeWork (sprinkling approved streetConsent onStreet : Bool) :=
   if sprinkling then approved else streetConsent ∧ onStreet
--@ 37082 37084 | 主管准许洒水车不替代运走维护用积雪的地方同意及轨道所在街道条件 | §50只取沿线街道清洁移除分支，不扩张必要道路建设材料，§49须符合主管通行限制
theorem streetMaintenance (approved consent : Bool) :
   (routeWork true approved consent true ∧ ¬routeWork false approved consent true ↔
     approved ∧ ¬consent) ∧ ¬routeWork false true true false := by simp [routeWork]

abbrev certification (legal safe privateTrack specifications : Bool) :=
   legal ∧ safe ∧ (privateTrack → specifications)
--@ 36723 36724 37090 37121 | 普通铁路及街铁公共开放均须建设合法及安全认证，私地街铁还须主管全部要求；普通铁路开放后一年内另归档 | 部门实检，未将具备条件推成强制提前签证。图、纵断面、坡度曲度等已会签，无例外
theorem opening (requirements : Bool) (months : Nat) :
   (certification true true false requirements ∧ ¬certification true true true requirements ∧
    months≤12 ↔ ¬requirements ∧ months≤12) ∧
   ¬certification false true false true ∧ ¬certification true false false true := by
  simp [certification]


abbrev renameVote (yes cast : Nat) := yes≤cast ∧ 2*cast≤3*yes
abbrev nameFile (pres treas : Bool) (board signed : Nat) :=
  pres ∧ treas ∧ signed≤board ∧ board<2*signed
abbrev nameGrant (street elected : Bool) := street ∨ elected
--@ 36845 37012 36846 37013 | 普通铁路和街铁更名先取到会投票股份三分之二，备案另需正职、财务与董事过半宣誓；公告证据后州秘书发证前者为可后者为须 | 专项会议，主管公示听证后已许可，正职为总裁，名称合法，按may与shall字面区分
theorem changedName (k : Nat) (h : 0<k) :
    renameVote (2*k) (3*k) ∧ ¬renameVote (2*k-1) (3*k) ∧
    nameFile true true 6 4 ∧ ¬nameFile true true 6 3 ∧
    nameGrant true false ∧ ¬nameGrant false false := by
  simp [renameVote,nameFile,nameGrant];omega

abbrev substitution (plaintiff defendant : Bool) := plaintiff ∨ defendant
--@ 36847 37014 | 旧名起诉不因更名本身败诉，替换案名可由任一方动议，不需双方一致 | 公司已合法更名，仅案名问题，动议不保证获准
theorem substitutionMotion (p q : Bool) :
   (substitution p q ∧ ¬(p ∧ q) ↔ p≠q) := by cases p <;> cases q <;> decide

abbrev noRight (crossing abandoned stillOwned path : Bool) :=
   ¬crossing ∧ ¬(abandoned ∧ ¬stillOwned) ∧ ¬(stillOwned ∧ path)
--@ 36848 37254 | 在权源欠缺且明知条件下，正式废弃仍属铁路线用地不等于已失所有权，依法改步道例外另设；电气铁路另限非公路轨上站走 | c.160 §218只查例外，步道系正式改租指定，c.162 §18单独分析，不作处罚竞合
theorem trailLand (owned path : Bool) :
    (noRight false true owned path ↔ owned ∧ ¬path) ∧
    ¬noRight true false true false ∧ (∀ highway : Bool, ¬highway → highway=false) := by
  cases owned <;> cases path <;> simp [noRight]

abbrev railroadRemain (asked : Bool) := asked=true
abbrev stationBar (posted manager officer : Bool) := posted ∨ manager ∨ officer
--@ 36849 37136 37135 | 车站仅张贴禁止告示，可达公共交通无权逗留和投弃杂物各自警示门槛，不满足铁路站房警员要求离开的特定事实；两前者拘留24小时剔除周日法假 | 同址双重属性、持续无权逗留并另有投弃行为，权限限法定人员，未推一般拘留权，未含其他程序约束
theorem stationLimit (wall excluded : Nat) (h : excluded≤wall) :
    stationBar true false false ∧ ¬railroadRemain false ∧
    (24<wall ∧ wall-excluded≤24 ↔ 24<wall ∧ wall≤24+excluded) ∧
    (excluded=0 → (wall-excluded≤24 ↔ wall≤24)) := by
  simp [stationBar,railroadRemain];omega

abbrev unauthorized (fare employee : Bool) := ¬fare ∧ ¬employee
abbrev countyCosts (arrest trial suffolk : Bool) := (arrest ∨ trial) ∧ ¬suffolk
--@ 36851 36852 | 非购票非职员无权登车未遂，目击逮捕可启动县费用规则，未逮捕而受审亦可，Suffolk除外 | 在职履职人员排除，不以未购票本身推无权，费用限§220程序
theorem rideExpenses (trial suffolk : Bool) :
   (unauthorized false false ∧ countyCosts false trial suffolk ↔ trial ∧ ¬suffolk) ∧
   ¬unauthorized false true ∧ countyCosts true false false := by
  simp [unauthorized,countyCosts]

abbrev beastOnTrack (permission proper : Bool) := ¬permission ∧ ¬proper
abbrev looseStock (fault loose : Bool) := fault ∧ loose
--@ 36853 36854 36855 | 正当平交牵马不触发擅行条，私道未关闸与过失走畜仍各有独立后果，三档罚金数值可交 | 已开放铁路，私道通行符合proper条件但未关好，因果损害另计；只比较罚金额区间
theorem stockCrossing (sum : Nat) :
    ¬beastOnTrack false true ∧ looseStock true true ∧
   (sum≤100 ∧ sum≤20 ∧ 2≤sum ∧ sum≤10 ↔ 2≤sum ∧ sum≤10) := by
  simp [beastOnTrack,looseStock];omega

abbrev treble (loss : Nat) := 3*loss
abbrev dangerousCeil (endangered : Bool) := if endangered then 1000 else 500
--@ 36856 36857 37134 | 铁路恶意损毁与故意阻碍各自按公司损害三倍另计，罚金上限分别五千与一千；街铁或MBTA阻碍加危及乘员才升至千元档 | 各自所列故意及构成均足，独立案件，单比上界不主张合并或量刑
theorem interference (loss : Nat) :
    (1000<treble loss ∧ treble loss≤5000 ↔ 334≤loss ∧ loss≤1666) ∧
    dangerousCeil true=2*dangerousCeil false := by
  simp [treble,dangerousCeil];omega

abbrev maliciousStop (electric willing malicious purpose : Bool) :=
  ¬electric ∧ willing ∧ malicious ∧ purpose
--@ 36858 37252 36859 36780 | 电气铁路排除停车专条§227，未在该清单排除随车法定工具擅用§228。两条罚金上限相同，拘禁区间不同 | 限§163书面令设备，分别按自愿恶意特定目的停车与独立器具案，按整月比较
theorem specialRail (mo : Nat) :
    ¬maliciousStop true true true true ∧ maliciousStop false true true true ∧
    (1<mo ∧ mo≤3 ↔ mo=2 ∨ mo=3) := by
  simp [maliciousStop];omega

abbrev grossControl (passengers control gross : Bool) := passengers ∧ control ∧ gross
abbrev highwayRecovery (liability notice : Bool) (award plaintiff defense : Nat) :=
  if liability && notice then award+plaintiff+defense else 0
--@ 36860 36863 | 公路缺陷致害索回不以证明载客列车管理人重大过失为同一条件；公司责任已定且获合理应诉通知时可含双方费用 | 两个独立检验，市镇已在铁路范围内公路缺陷诉讼败诉，§231另要公共载客管理控制与重大过失
theorem costRecovery (award p q : Nat) :
    highwayRecovery true true award p q=award+p+q ∧
    highwayRecovery true false award p q=0 ∧ ¬grossControl true true false := by
  simp [highwayRecovery,grossControl]

abbrev forest (negligent unlawful : Bool) := negligent ∨ unlawful
abbrev tourism (occ aggregate : Nat) := 3000000≤occ ∧ 3000000≤aggregate
--@ 36866 36875 | 机车传火财产损害与市镇林火合理合法灭火费起因不同，后者须过失或违法；旅游铁路每次与累计三百万双下限 | 公司雇员致草林火，前者仅普通机车案，旅游案另为设施协议全面险且被保险人、FELA雇员等满足。未评价联邦法覆盖
theorem fireBranches (n u : Bool) (occ agg : Nat) (h : occ+agg=6000000) :
    (¬forest n u ↔ ¬n ∧ ¬u) ∧
    (tourism occ agg ↔ occ=agg) := by
  cases n <;> cases u <;> simp [forest,tourism] <;> omega

abbrev ownStrip (inSeason maintenance : Bool) (d : Nat) :=
   inSeason ∧ ¬maintenance ∧ d≤200
abbrev outsideStrip (park authorized : Bool) (d : Nat) :=
   ¬park ∧ authorized ∧ d≤100
--@ 36867 36868 36869 36874 | 防火花装置并不替代季节性自有地清燃物，线外未改良邻地清除权限仅百英尺且不含公园 | 取五月，枕木等必要材料排除；线内以中线、线外以轨道量，两案不混合距离，木焦煤动力、通知与监督均足
theorem cleanup (d : Nat) :
   (ownStrip true false d ∧ ¬outsideStrip false true d ↔ 101≤d ∧ d≤200) ∧
   ¬outsideStrip true true d ∧ ¬ownStrip true true d := by
  simp [ownStrip,outsideStrip];omega

abbrev forestNotice (wardenHours occupantDays : Nat) :=
   24≤wardenHours ∧ wardenHours≤72 ∧ 14≤occupantDays
--@ 36869 | 私人邻地清理，书面通知本地业主兼占有人至少14日，护林官另须24小时至3日，两通知同发不能同时满足 | 书面通知在前两月内，均载法定文字，同一时刻不跨时制；无占有人且业主外地的公告路径不适用
theorem dualNotice (d : Nat) :
    ¬forestNotice (24*d) d ∧ forestNotice 48 14 := by
  unfold forestNotice;omega

abbrev fireDuty (informed urgent : Bool) := informed ∧ ¬urgent
abbrev dispatch (signal sectionCrew telegraph : Bool) := signal ∧ sectionCrew ∧ telegraph
abbrev prepared (instructed furnished : Bool) := instructed ∧ furnished
--@ 36870 36871 36872 | 司机发现相邻失控火灾须鸣报并通知两方，接警正在紧迫安全作业可排除赶赴扑救，铁路事先须告知与供给工具 | 依令可鸣，固定一长三短数次，紧迫作业限轨道乘客公众即刻需要，未消灭其他义务
theorem railFire (urgent : Bool) :
   (dispatch true true true ∧ ¬fireDuty true urgent ↔ urgent) ∧
    ¬dispatch true true false ∧ ¬prepared true false := by
  simp [dispatch,fireDuty,prepared]

abbrev delayFine (d allowed amount : Nat) := (d-allowed)*amount
--@ 36876 36877 36878 | 清除脱轨残骸、按令更正年度报告与提交季报分别30、15、50日，在各自期限后每天50；共同经过30日只有年报更正逾期 | 各自产生同日、按完整日，年报另项无理不报最高五千未叠加，季报另须合理时间公开
theorem threeDeadlines (d : Nat) (h : d≥50) :
    delayFine d 15 50=delayFine d 30 50+750 ∧
    delayFine d 30 50=delayFine d 50 50+1000 ∧
    delayFine 30 15 50=750 ∧ delayFine 30 50 50=0 := by
  unfold delayFine;omega

abbrev ownerAnnual (street outOfState dataGiven : Bool) :=
  street ∨ outOfState ∨ ¬dataGiven
--@ 36879 37018 37021 | 出租本地铁路依请交全资料通常免报，租给外州则年度报告例外；街铁所有人仍负责，承租人另须宣誓报业主 | 接续有效租约，产权公司为本州，承租人不报导致业主罚金按每日25追偿
theorem leaseReports (outside gave : Bool) (d : Nat) :
   (ownerAnnual true outside gave ∧ ¬ownerAnnual false outside gave ↔
    ¬outside ∧ gave) ∧ delayFine d 0 25=25*d := by
  cases outside <;> cases gave <;> simp [ownerAnnual,delayFine,Nat.mul_comm]

abbrev interpretedDenial (asked granted refused : Bool) :=
   asked ∧ (refused ∨ (¬granted ∧ ¬refused))
--@ 37022 37023 | 当事人请求法律裁决，主管既不准又不拒时，司法审查按拒绝处理；未请求不成立 | 街铁事项，保留c.25 §5前提，合格人已申请衡平审查，只判视为拒绝不推定撤销
theorem agencySilence (requested : Bool) :
    (interpretedDenial requested false false ↔ requested) ∧
    ¬interpretedDenial true true false := by simp [interpretedDenial]

abbrev trainVendor (age : Nat) (sells : Bool) (elapsed : Nat) :=
   age<10 ∧ sells ∧ elapsed≤3
--@ 37138 | 公司允许儿童进车卖物或要约，十岁和自违规起三月为不同门槛，任何人可诉五十 | 特定销售目的，按同日周年月，未外推其他未成年人保护
theorem childVendor (age mo : Nat) :
   (trainVendor age true mo ∧ ¬trainVendor (age+1) true mo ↔
      age=9 ∧ mo≤3) := by simp [trainVendor];omega


abbrev membersGate (trolley : Bool) (founders : Nat) :=
  (if trolley then 5 else 15) ≤ founders
--@ 36738 37061 37269 37271 | 一般铁路和街铁书面结社人数十五，无轨电车组织准用的一般法遇特别五人门槛即让位 | 固定意图和书面文件合法，仅比较人数
theorem companySize (n : Nat) :
    (membersGate true n ∧ ¬membersGate false n ↔ 5≤n ∧ n≤14) := by
  simp [membersGate];omega

abbrev trackFloor (reduced : Bool) (mi : Nat) := if reduced then 5000*mi else 10000*mi
--@ 36753 36765 36885 37072 37258 | 铁路设立前后减资同受轨距下限限制，三英尺与全程城外街铁低档相同，标准轨及电气铁路采高档 | 固定正整数英里和美元，依法召集，无同时换轨，标准轨街铁低档依据城外而非轨距
theorem gaugeFloor (mi capital : Nat) :
    (trackFloor true mi≤capital ∧ ¬trackFloor false mi≤capital ↔
      5000*mi≤capital ∧ capital<10000*mi) ∧
    trackFloor false mi=2*trackFloor true mi := by simp [trackFloor];omega

--@ 37270 37072 | 无轨电车最低资本既受总额又受里程约束，恰在四英里与城外街铁最低额相同 | 整数英里、美元，未涉及发行审批
theorem trolleyBreak (mi : Nat) :
    (max (2000*mi) 20000=trackFloor true mi ↔ mi=4) ∧
    (max (2000*mi) 20000=2000*mi ↔ 10≤mi) := by
  change (_=5000*mi ↔ _) ∧ _;omega

abbrev readyNotice (pubWeeks places : Nat) (rail : Bool) := 3≤pubWeeks ∧ (rail → 2≤places)
--@ 36776 36789 37094 37259 37260 | 普铁与电气公需证申请都受自首刊三十日限制；电气引用街铁三周刊登，普铁另有定线前三周两处张贴 | 同一地点适格报纸每周刊，张贴若有则足三周，材料和其他组织要件齐备，仅验所列动作
theorem publishAndFile (weeks days : Nat) :
    ((readyNotice weeks 1 false ∧ days≤30) ∧ ¬readyNotice weeks 1 true ↔
      3≤weeks ∧ days<31) ∧ ¬(readyNotice weeks 2 true ∧ 31≤days ∧ days≤30) := by
  simp [readyNotice];omega

abbrev railPlan (v h weeks lag post : Nat) :=
  v=10*h ∧ 2≤weeks ∧ 2≤lag ∧ 14≤post
--@ 36802 36814 | 平纵比例合规、连续两周登报且末次提前两日仍不替代提前两周张贴 | 工程师报告与送交已足，公告两处，比例为同图单位倍率
theorem exhibitMap (h d : Nat) (pos : 0<h) :
    (railPlan (10*h) h 2 2 d ↔ 14≤d) ∧ ¬railPlan h h 2 2 14 ∧ ¬railPlan (10*h) h 2 1 14 := by
  unfold railPlan;omega

abbrev derivedRoute (localAgree petition deptFix longitudinal consent : Bool) :=
  (localAgree ∨ (¬localAgree ∧ petition ∧ deptFix)) ∧ (longitudinal → consent)
--@ 36828 36839 36850 36889 | 地方合意或失合后请部门定线均不能绕过公共道路纵铺支线的地方同意与定线后一年设立期限 | 必要支线，听证、证书、费用、其他条件已足，逾期指证书逾期致前置程序失效
theorem routeAuthority (agree petition consent timely : Bool) :
    (derivedRoute agree petition true true consent ∧ timely ↔
    (agree ∨ petition) ∧ consent ∧ timely) := by
  cases agree <;> cases petition <;> cases consent <;> cases timely <;> decide

abbrev electricHearing (cityFile published mailed : Nat) :=
  cityFile≤60 ∧ 14≤published ∧ 7≤mailed
--@ 37245 37261 37262 | 临路业主在利害人内，六十日内申请、提前十四日公告和七日寄信；九十日未合意后至第一百日余十日 | 固定上期税册所列拟建公共道路毗邻权利人，无提前异案，第二时钟自地方受件另起，转请部门可选
theorem electricWindow (extra : Nat) :
    electricHearing 60 14 7 ∧ ¬electricHearing 60 14 6 ∧
    (90<90+extra ∧ 90+extra≤100 ↔ 1≤extra ∧ extra≤10) := by
  unfold electricHearing;omega

--@ 37246 37262 | 电气铁路纵铺公路地方条件获得董事同意仍需书面认可，部门另行定线不得代替地方同意 | 地方认定公需，条件附随不抵触，取原路线合意及部门定线两支
theorem electricAssent (board dept : Bool) :
    ((board ∧ true=true ∧ dept) ∨ (board ∧ dept) ↔ board ∧ dept) ∧
      ¬(board ∧ (false=true) ∧ dept) := by simp

--@ 36861 36753 36873 37247 | 普铁每股百元，证书前每股现金门槛与认购人法定可强索上限同时满足仅在十元；电气设立证明须替换一般称谓 | 各股同额且只计可强索金额，自愿多付另论；证书称谓比较普通示范与特别替换
theorem subscription (cash : Nat) :
    (100*cash≥10*100 ∧ 100*cash≤10*100 ↔ cash=10) ∧
    (if true then "electric railroad companies" else "railroad corporations") ≠
      "railroad corporations" := by exact ⟨by omega,by decide⟩

abbrev railwayLapse (started spent openFour extended : Bool) :=
  ¬(started ∧ spent) ∧ ¬openFour ∧ ¬extended
--@ 36890 37248 37249 37255 | 依两项未达的并合读法，二年期开工投入和四年期通车不同；电气正线与延长线延期证独立，Boynton排除两节 | 正线以设立证为起点，支线以延长核准为准，spent为二年内原股本一成，延期须公听及勤勉与必要认定，不处理其他失权路径
theorem openRail (boynton extMain extBranch : Bool) :
    ¬railwayLapse true true false false ∧ railwayLapse true false false false ∧
    ((¬boynton ∧ railwayLapse true false false extMain) ∧
      ¬(¬boynton ∧ ¬(false=true) ∧ ¬extBranch) ↔
      ¬boynton ∧ ¬extMain ∧ extBranch) := by cases boynton <;> cases extMain <;> cases extBranch <;> decide

abbrev streetProcess (applied accepted : Nat) (cert route : Bool) :=
  applied≤30 ∧ accepted≤60 ∧ cert ∧ route
--@ 37106 37128 37070 | 街铁许可核证申请、接受及路线文件前置通过，仍可能在设立证签发后十八月未运营而失权 | 地方已准，双方公告听证合规、组织及设立证在核证通知后十八月内，无延期，route为实质覆盖拟定路线和端点
theorem streetCharter (m : Nat) :
    streetProcess 30 60 true true ∧ ¬streetProcess 30 61 true true ∧
    ¬streetProcess 30 60 true false ∧
    (streetProcess 30 60 true true ∧ ¬m≤18 ↔ 19≤m) := by
  simp [streetProcess];omega

abbrev trolleyVeto (harm replacement undue : Bool) := (harm ∧ replacement) ∨ undue
--@ 37268 37272 37106 | 无轨电车公共道路须地方许可及部门核准，前线愿建未如期等效建成不独触发第一项竞争禁准，过度损害仍独立阻断 | 适格公司，法定邻近及损害判断已成，替代建设包含及时性、承诺及效用，未推许可必获
theorem trolleyObjection (replacement undue : Bool) :
    (¬trolleyVeto true replacement undue ↔ ¬replacement ∧ ¬undue) ∧
    trolleyVeto false false true ∧ ¬(true=true ∧ false=true ∧ ¬trolleyVeto false false false) := by
  cases replacement <;> cases undue <;> decide


abbrev ownerGate (onRoad consent permit dept : Bool) :=
  if onRoad then permit ∧ dept else consent=true
--@ 37268 37272 37273 | 私地有业主同意与公道获许可及审批分途；公共承运身份不排除拒绝超申请延线 | 合法无轨公司已承担服务，排除申请以外的既有要约，部门其他监管不变
theorem trolleyConsent (agrees : Bool) :
    ownerGate false true false false ∧ ¬ownerGate true true true false ∧
    (ownerGate true false true true ∧ ¬(agrees ∨ false=true) ↔ ¬agrees) := by
  cases agrees <;> decide

abbrev propertyGate (needed convenient : Bool) := needed ∨ convenient
abbrev linePower (streetSeller approved : Bool) :=
  streetSeller ∧ approved
--@ 37263 37264 37265 37074 | 无轨和街铁可购营运便利财产，但无轨向街铁购电还须公用事业部门条款核准 | 仅审本章授权，另一供货人非街铁且未从事制造或分销，不指证券，未另有部门指称
theorem powerApproval (dpu : Bool) :
    (propertyGate false true ∧ ¬linePower true dpu ↔ ¬dpu) ∧
    ¬linePower false true ∧ ¬propertyGate false false := by cases dpu <;> decide

abbrev mayCompel (motion notified heard needed : Bool) := motion ∧ notified ∧ heard ∧ needed
abbrev sueOnBond (bond finalOrder negligence unlawful : Bool) :=
  bond ∧ finalOrder ∧ (negligence ∨ unlawful)
--@ 37266 | 依职权通知听审及公共保护必要后可要求担保；债券落实后以州库长名义诉请付款仍以终局裁判为界 | 固定承运车辆过失或违法致人伤，担保及债券形式由部门认可
theorem suretyRelief (needed finalOrder : Bool) :
    (mayCompel true true true needed ∧ ¬sueOnBond true finalOrder false true ↔
      needed ∧ ¬finalOrder) ∧ ¬sueOnBond true true false false ∧
    sueOnBond true true true false ∧ ¬mayCompel true true false true := by
  cases needed <;> cases finalOrder <;> decide

abbrev railNotice (signed board days : Nat) (allWaive fixed : Bool) :=
  (allWaive ∧ fixed) ∨ (board<2*signed ∧ 7≤days)
--@ 36892 36975 36894 36986 | 两类首会的七日通知、过半董事签署可由全体书面放弃并定时地替代，仍须投票选至少五董事 | 正常送达与记录或有效替代，组织章程已通过
theorem firstMeeting (days elected : Nat) :
    (railNotice 3 5 days false true ∧ 5≤elected ↔ 7≤days ∧ 5≤elected) ∧
    railNotice 2 5 6 true true ∧ ¬railNotice 2 5 6 true false ∧
    ¬(railNotice 2 5 6 true true ∧ 5≤(4:Nat)) := by simp [railNotice]

abbrev railBoard (count : Nat) (stock waiver presidentInside : Bool) :=
  5≤count ∧ (stock ∨ waiver) ∧ presidentInside
--@ 36895 36896 36998 37009 | 两类董事五人下限和董事中选主席不随章程放宽持股资格而变 | 一名候选人不持股，others合法，年度依法选任，其余职位均齐
theorem boardQualification (n : Nat) (waives : Bool) :
    (railBoard n false waives true ↔ 4<n ∧ waives) ∧
    ¬railBoard n true waives false := by simp [railBoard];omega

--@ 36765 37083 36894 36986 | 两类筹组董事补秘书空缺，临时记录持续至继任秘书选出宣誓，只有选出仍不够 | 组织前秘书空缺，董事任命已补，专论记录截止
theorem recordHandOff (chosen sworn : Bool) :
    (¬(chosen ∧ sworn) ∧ chosen ↔ chosen ∧ ¬sworn) := by cases chosen <;> cases sworn <;> decide

abbrev specialCall (people held total : Nat) :=
  3≤people ∧ total≤10*held
--@ 36898 37031 36897 37020 | 两类三人持十分一请求特别会时仍可能远低于默认过半法定人数 | 有权表决者书面申请，章程未改门槛，到会者仅请求人，持股和资本按同权股份
theorem callNotQuorum (n : Nat) (h : n>0) :
    specialCall 3 (3*n) (30*n) ∧ ¬specialCall 2 (15*n) (30*n) ∧
    ¬(30*n<2*(3*n)) ∧ ¬specialCall 3 (3*n-1) (30*n) := by
  unfold specialCall;omega

abbrev votesCast (own ended : Bool) (months shares : Nat) :=
  if ¬own ∧ months≤6 ∧ ¬ended then shares else 0
--@ 36899 36900 37043 37046 | 每股一票，整六月委托在最终散会前可用；自持股及散会后的委托均归零 | 固定两类有表决权普通股，通过代理行权，有效形式
theorem proxyLife (shares : Nat) :
    votesCast false false 6 shares=shares ∧ votesCast false false 7 shares=0 ∧
    votesCast true false 4 shares=0 ∧ votesCast false true 6 shares=0 := by simp [votesCast]

--@ 36901 37047 36897 37020 | 董事会无通知的缺席者书面豁免不等于股东会全员书面豁免；会址默认均在州内但铁路股东会可依章程改 | 两会取相同五人，缺席二人书面归档，董事会在州外，街铁股东会无章程地点例外明文
theorem noticePools (signed : Nat) (railBylaw : Bool) :
    (signed=2 ∧ signed≠5 ↔ signed=2) ∧
    ((false=true ∨ railBylaw) ∧ ¬(false=true) ↔ railBylaw) := by simp;omega

abbrev stockCertificate (ordinary other stamped : Bool) := (ordinary ∨ other) ∧ stamped
--@ 36902 37048 | 两类股票可由授权替代高管签发但仍须用印；铁路在过户人、登记人分别签字且主体不同时可用摹印 | 固定数量记明，普通签发为主席和司库双签，未为街铁引入摹印许可
theorem stockSeal (distinctAgents : Bool) :
    stockCertificate false true true ∧ ¬stockCertificate true false false ∧
    (stockCertificate true false (true && true && distinctAgents) ↔ distinctAgents) := by
  cases distinctAgents <;> decide

abbrev overdueAssessment (notice unsatisfied : Nat) := 30≤notice ∧ 30≤unsatisfied
--@ 36903 36905 37052 37053 | 两类认股催缴后诉请与判后已付款没收有独立三十日时钟，两个阶段共六十日仅三十加三十同时过关 | 选择诉讼而非拍卖，合法催缴，自通知后逾欠与判决未履行分别按日，判决前诉讼耗时另计
theorem subscriptions (a b : Nat) (h : a+b=60) :
    (overdueAssessment a b ↔ a=30) ∧ ¬overdueAssessment 31 29 := by unfold overdueAssessment;omega

--@ 37055 | 街铁原股本缴清仍不止息董事本节责任，尚需高管及过半董事宣誓签证存档 | 固定五董事及原定授权股本，签字高管已齐，责任至股本金上限
theorem paidInRisk (cash verified : Bool) (n : Nat) :
    (¬(cash ∧ 5<2*n ∧ verified) ↔ ¬cash ∨ n≤2 ∨ ¬verified) := by
  cases cash <;> cases verified <;> simp <;> omega


abbrev guardDefault (bridgeGuard approvedBlock : Bool) (fine : Nat) :=
  ¬bridgeGuard ∧ ¬approvedBlock ∧ 10≤fine ∧ fine≤100
--@ 36743 36762 | 护轨防夹的桥梁例外不扩及同一公司在平交道口维护的设备反光义务 | 第一现场仅护轨，取未合规堵塞，第二现场为独立设备；罚额美元
theorem bridgeExclusion (onBridge : Bool) (fine : Nat) :
    (guardDefault onBridge false fine ∧ ¬(true=true → false=true) ↔
      ¬onBridge ∧ 10≤fine ∧ fine≤100) ∧ ¬guardDefault true false 10 := by
  simp [guardDefault]

abbrev carryOwn (overOwnLine coal ownUse mail dairy compliant : Bool) :=
  overOwnLine ∧ (coal ∧ ownUse ∨ mail ∨ (dairy ∧ compliant))
--@ 37085 37086 36992 | 本线自用运煤、美国邮件、合规乳品分项授权；第三人煤炭不靠自用条款 | 固定街铁车厢、自有线路，合规指部门规管，未审其他货运授权
theorem streetFreight (ok : Bool) :
    carryOwn true true true false false ok ∧ ¬carryOwn true true false false false ok ∧
    carryOwn true false false true false ok ∧ (carryOwn true false false false true ok ↔ ok) := by
  simp [carryOwn]

abbrev electricStreetRange (s : Nat) := (77≤s ∧ s≤98) ∨ (100≤s ∧ s≤103)
abbrev exceptNoise (s : Nat) := 168≤s ∧ s≤171
--@ 37251 37252 37139 37140 36791 | 电气转引的街铁设备段在98终止、100恢复，而普通铁路降噪处罚所在171明确排除 | 只证所列两段文本转引，98设备以部门要求为限，未推99千斤顶绝对免除或无其他安全规管
theorem importedDevices (fender required : Bool) :
    (electricStreetRange 98 ∧ ¬(required → fender) ↔ required ∧ ¬fender) ∧
    ¬electricStreetRange 99 ∧ electricStreetRange 100 ∧ exceptNoise 171 ∧ ¬exceptNoise 172 := by
  cases fender <;> cases required <;> decide

abbrev passengerEquipment (inState necessary ordered supplied : Bool) :=
  (inState ∧ necessary ∧ ordered) → supplied
--@ 36797 37139 | 客列进一步保护设备的部门裁量与街铁使用中车辆及站台按部门要求防护并列，配置车头灯不等于已做站台防护 | 固定州内客车，街铁主管分别要求两项，未下进一步命令仅论本条
theorem platformCare (ordered : Bool) :
    (passengerEquipment true true ordered false ∧ ¬(true=true ∧ false=true) ↔ ¬ordered) ∧
      passengerEquipment true true true true := by simp [passengerEquipment]

abbrev expressBar (personal thirdParty : Bool) := personal ∧ thirdParty
--@ 36865 36915 | 合法接管运营触发维护运营规则不等于承受快递经营者人身伤害行为的责任 | 运营关联公司，独因快递经营者或其雇员行为，财产损失仅示本节阻却未触发
theorem expressInjury (maintain runs : Bool) :
    (maintain ∧ runs ∧ expressBar true true ↔ maintain ∧ runs) ∧
    ¬expressBar false true ∧ ¬expressBar true false := by simp [expressBar]

abbrev parallelCharter (inState established specialUsed : Bool) :=
  (inState || established, specialUsed && established)
abbrev specialPower (street modified used1875 : Bool) :=
  ¬modified ∨ (¬street ∧ used1875)
--@ 36893 36904 37049 | 跨州共同立法铁路在本州区段适用一般义务；旧特权与一般章不一致时，普铁有实际行使日期保留，街铁受明文修正控制 | 1831年3月11日后特许，铁路特权于1875年2月1日前已行使才取保留支，仍应尽可能依一般法续行
theorem charterBoundary (used : Bool) :
    parallelCharter true false used=(true,false) ∧
    (specialPower false true used ∧ ¬specialPower true true used ↔ used) ∧
    specialPower true false false := by cases used <;> decide

--@ 36926 36939 | 州收购二十年与征收通知一年独立；不在本州营运可去除征收通知前提 | 特许存续，购买时已满足法定补偿，征收另依c.79；年限以周年届满后为准
theorem stateAcquisition (openYears noticeYears : Nat) :
    ((¬20≤openYears ∧ (¬(true=true) ∨ 1≤noticeYears)) ↔ openYears≤19 ∧ 0<noticeYears) ∧
    (¬(false=true) ∨ 1≤(0:Nat)) := by simp;omega

abbrev charterGate (report notice withinLimits named : Bool) :=
  report ∧ notice ∧ withinLimits ∧ named
--@ 36951 36802 36962 36702 36714 | 特许请愿图纸及工程报告、依法公告及特许路线和市镇限定层层独立，议会委员会另应将听审图纸交州图书馆 | 程序条件仅为必要，图纸展示引发归档，未视漏档当然无效
theorem charterLimits (filed : Bool) :
    (charterGate true true true true ∧ ¬(true=true → filed) ↔ ¬filed) ∧
    ¬charterGate true true false true ∧ ¬charterGate false true true true ∧
    ¬charterGate true false true true ∧ ¬charterGate true true true false := by
  cases filed <;> decide

abbrev routeChoice (preFixed agreed petition : Bool) :=
  preFixed ∨ agreed ∨ (¬agreed ∧ petition)
abbrev specialNeed (authorized : Bool) (days : Nat) := authorized ∨ days≤30
--@ 36725 36789 36828 36839 | 特法仅授权建设可排除公需申请期限，却不替代定线，地方未合意且未向部门请准时必须另有特别定线 | 特许支线，首刊后31日申请，petition为失合后部门定线完成，已行其他程序
theorem specialCharter (fixed authorized : Bool) :
    (specialNeed authorized 31 ∧ ¬routeChoice fixed false false ↔ authorized ∧ ¬fixed) ∧
    routeChoice false true false ∧ routeChoice false false true := by simp [specialNeed,routeChoice]

abbrev foreignSubscribers (n residents directors fee : Nat) :=
  15≤n ∧ n<2*residents ∧ 5≤directors ∧ fee=50
--@ 36882 36883 36884 | 境外铁路公司十五发起人、居民过半、初任董事五人及收讫五十元，十五增为十六时居民八不再足数 | 仅本州设立，书面内容、主管证明、外地法及资格均足，费用按法定金额
theorem foreignRoad (n : Nat) :
    (foreignSubscribers n 8 5 50 ↔ n=15) ∧
    ¬foreignSubscribers 15 8 4 50 ∧ ¬foreignSubscribers 15 8 5 49 := by
  unfold foreignSubscribers;omega

abbrev classifiedTerm (years : Nat) := 1≤years ∧ years≤5
--@ 36886 36887 36896 | 境外铁路分组董事特别任期可超过一般年度选举，股本调整另须三十日内存证 | 董事会已依法表决且分组尽量相等，一至五年，调整原因合法
theorem directorClass (years d : Nat) :
    (classifiedTerm years ∧ years≠1 ∧ d≤30 ↔ 2≤years ∧ years<6 ∧ d<31) := by
  unfold classifiedTerm;omega

abbrev concurrentRail (s : Nat) := s=48 ∨ s=193 ∨ s=206
--@ 36888 | 高等法院并行执行权列举三节，不能按连续区间处理 | 本节末句，检察长等适格申请，不论其他管辖法源
theorem enforcementRange (s : Nat) (h : 48<s) (h' : s<206) :
    (concurrentRail s ↔ s=193) := by unfold concurrentRail;omega


abbrev issueGate (represented outstanding : Nat) (dpu : Bool) :=
  2*outstanding≤3*represented ∧ dpu
--@ 36908 37064 37065 | 两类发行优先股的普通股权益三分之二与部门核准之外，街铁换发另限换出普通股份总面值 | 本州公司议案合法召集，发行目的及其他前提已足，固定九份等额普通股
theorem exchangeRatio (par : Nat) :
    (issueGate 6 9 true ∧ par≤300 ↔ par<301) ∧
    ¬issueGate 5 9 true ∧ ¬issueGate 9 9 false := by simp [issueGate];omega

abbrev termsRecorded (department revenue referenced : Bool) :=
  department ∧ revenue ∧ referenced
--@ 36909 37066 | 两类股权创设票决及核准令须双存档，后发股票列全案并概述各类权利限制，存档不替代证面内容 | 命名已核准，只计批准后证书
theorem preferredRegister (revenue onFace : Bool) :
    (¬termsRecorded true revenue onFace ∧ revenue ↔ revenue ∧ ¬onFace) := by
  cases revenue <;> cases onFace <;> decide

abbrev railPriority (common pref : Nat) := pref≤2*common
abbrev streetPriority (common pref : Nat) (via20 via27 : Bool) :=
  railPriority common pref ∨ via20 ∨ via27
--@ 36910 37067 37051 37058 | 优先股面值超过普通股两倍，街铁例外须因20A或27两条减额而来，普铁45未明列此例外 | 固定已合法减额的因果认定，未允许另发新股制造超额
theorem dilution (c p : Nat) (twenty twentySeven : Bool) :
    (streetPriority c p twenty twentySeven ∧ ¬railPriority c p ↔
      2*c<p ∧ (twenty ∨ twentySeven)) := by
  unfold streetPriority railPriority
  cases twenty <;> cases twentySeven <;> simp <;> omega

abbrev perClass (yesA yesB : Nat) := 90<2*yesA ∧ 10<2*yesB
--@ 37051 37067 | 街铁面额改五元的两类投票不能以总票过半替代，依法通过、核准及减总额后可能触发优先股超额例外 | 两类有表决权股90与10，原普通面额十元、股数九十，优先股十股总面额一千；核准申请三十日内
theorem classCounterexample (days : Nat) :
    100<2*(90+5) ∧ ¬perClass 90 5 ∧
    (perClass 46 6 ∧ days≤30 ∧ railPriority 900 1000 ∧ ¬railPriority 450 1000 ∧
      streetPriority 450 1000 true false ↔ days<31) := by
  simp [perClass,streetPriority,railPriority];omega

--@ 37058 | 街铁减资获准仍须特别授权和记名赞否票才可转财产，投赞成董事就既有债务以转出财产为界 | 固定减资已执行，美元，单笔债务，无其他责任基础
theorem reductionTransfer (special vote : Bool) (debt paid : Nat) :
    ((special ∧ vote) ∧ min debt paid<debt ↔ special ∧ vote ∧ paid<debt) := by
  cases special <;> cases vote <;> simp <;> omega

abbrev priorityRounds (commonVotes approved : Bool) (unpaid : Nat) :=
  ¬(commonVotes ∧ approved) ∧ 0<unpaid
--@ 36911 37067 | 首轮向普通股东要约的默认路径中，普铁含明示参与债权，街铁未足额尚须同类优先股东轮次 | 固定有同类在外持股，无独立法律改变；普铁余股另法出售须审批且不低于面值
theorem unsubscribed (quantity price : Nat) :
    (priorityRounds true false quantity ∧ 100≤price ↔ 0<quantity ∧ 100≤price) ∧
    ¬priorityRounds true true quantity ∧ ¬priorityRounds false true 0 := by simp [priorityRounds]

abbrev stockPenalty (violation dissented voted : Bool) :=
  if violation ∧ ¬(dissented ∧ ¬voted) then 1000 else 0
--@ 36922 36923 37068 | 两类同禁股票股息，普铁违规发证无效与董事个人千元责任分开；只事先书面异议而曾投赞成仍不免 | 已向书记员事前存档，无额外抗辩，未把铁路金额套用街铁
theorem certificateDissent (filed voted : Bool) :
    (stockPenalty true filed voted=0 ↔ filed ∧ ¬voted) ∧
    stockPenalty true true true=1000 ∧ stockPenalty false false false=0 := by
  cases filed <;> cases voted <;> decide

abbrev railBorrow (capital debt : Nat) (excessApproved : Bool) :=
  (debt≤capital ∨ excessApproved) ∧ debt≤2*capital
abbrev streetBorrow (capital debt : Nat) (replacement : Bool) :=
  debt≤capital ∨ (replacement ∧ 5*debt≤6*capital)
--@ 36906 36912 37056 37059 37060 | 既有设施重建，普通铁路特批超额仍有两倍上限；街铁在重建例外与转引限制同时适用时额外两成成为更紧上界 | 所有债务到期超过一年、无退债抵存或特殊法，已满足一般用途、股东决议、必要额核准及十年偿还等条件，同一实缴基数，按转引累积读法
theorem fundedCap (capital debt : Nat) :
    (railBorrow capital debt true ∧ streetBorrow capital debt true ↔ 5*debt≤6*capital) ∧
    (railBorrow capital debt true ∧ ¬streetBorrow capital debt true ↔
      6*capital<5*debt ∧ debt≤2*capital) := by
  simp [railBorrow,streetBorrow];omega

abbrev reserveFund (face need : Nat) := face-need
--@ 37056 37057 | 街铁补流动资金的增股上限以已发行面值百分之五计算；扩线债券面额高于所需时可令设差额偿债基金 | 两条独立融资路径，后一项假定已命设且无利息折现争议，未将百分之五用于债额
theorem capitalAndBond (c r : Nat) (small : r<20) :
    (20*c≤20*c+r ∧ ¬20*(c+1)≤20*c+r) ∧ reserveFund (20*c+r) (20*c)=r := by
  unfold reserveFund;omega

abbrev capitalRecord (hearing office state issue : Nat) :=
  hearing≤30 ∧ office≤7 ∧ state≤3 ∧ state<issue
--@ 36913 37059 | 两类终听后三十日书面决定，街铁另有部门七日、国务卿三日且先于发行的存档约束 | 普通国内长期融资；决定后按整日顺序，不含同日先后；无境外专项目的
theorem financingClock (issue : Nat) :
    (capitalRecord 30 7 3 issue ↔ 4≤issue) ∧
    ¬capitalRecord 30 3 4 8 ∧ ¬capitalRecord 31 1 1 4 := by
  unfold capitalRecord;omega

abbrev outerImprovement (joint only eligible reported : Bool) :=
  joint ∧ only ∧ eligible ∧ reported
abbrev riskForfeit (consolidated generalCourt stockDividend : Bool) :=
  consolidated ∧ ¬generalCourt ∧ stockDividend
--@ 36913 36907 | 跨州公司专为境外改善可免本节申请，仍须事前报告，不能延伸到未经授权的股票股息 | 合法外州运营，属自身或控制财产；股息分支固定并购州内外线路公司，只说有被没收风险
theorem foreignIssue (sole report authority : Bool) :
    (outerImprovement true sole true report ∧ riskForfeit true authority true ↔
       sole ∧ report ∧ ¬authority) ∧
    ¬outerImprovement true true true false ∧ ¬riskForfeit true false false := by
  simp [outerImprovement,riskForfeit,and_assoc]

abbrev prohibitedIssue (wrong28 wrong29 knowing : Bool) := (wrong28 ∨ wrong29) ∧ knowing
--@ 37059 37060 37062 37063 36913 | 街铁违规发行的衡平执行申请无本条刑罚明知门槛，明知签发的罚金额和监禁期与铁路对应条款同上界，可并用 | 适格申请及签字高管，刑罚最高千元和一年，仅论该行为，未推实际判决
theorem issuanceRemedies (over diverted knows : Bool) :
    ((over ∨ diverted) ∧ ¬prohibitedIssue diverted over knows ↔
       (over ∨ diverted) ∧ ¬knows) ∧
    (1000≤(1000:Nat) ∧ 12≤(12:Nat) ∧ ¬13≤(12:Nat)) := by
  cases over <;> cases diverted <;> cases knows <;> decide

abbrev bondConversion (request trustee consent : Bool) :=
  request ∧ (trustee → consent)
--@ 36914 36916 | 合法折价售债不自行失效，票息债换登记债另需请求及既存受托人同意，原担保延续 | 董事条件、内容一致及旧券同时销毁均足，非强制换发，折价假定无其他违法
theorem couponExchange (price : Nat) (consent : Bool) :
    (price<100 ∧ bondConversion true true consent ↔ price<100 ∧ consent) ∧
    bondConversion true false false ∧ ¬bondConversion false false true := by
  simp [bondConversion]

abbrev creditorNotice (boston county days : Nat) := 2≤boston ∧ 1≤county ∧ 10≤days
--@ 36917 36918 | 抵押受托人委托运营与年度债权人会均有波士顿双日报、逐县另刊条件；十二月漏召后一月补召另需五人一万元 | 委托表决取恰提前十日，单县铁路，已接管且多数权益票通过，补召固定同样通知
theorem creditorCall (people claims : Nat) :
    ¬creditorNotice 1 2 10 ∧ ¬creditorNotice 3 0 10 ∧
    (creditorNotice 2 1 10 ∧ 5≤people ∧ 10000≤claims ↔ 4<people ∧ 9999<claims) := by
  unfold creditorNotice;omega

abbrev annualTrustee (yes n delay : Nat) := 100<2*yes ∧ n=3 ∧ 7≤delay
abbrev trusteeControl (mortgageTrustee possesses : Bool) :=
  (mortgageTrustee, mortgageTrustee && possesses)
--@ 36918 36919 36920 | 占有铁路者须召年会而撤换权不以占有为限；多数权益选三受托人后，申请司法确认提前七日通知 | 年会合法，分母一百，固定向所有应通知人送达，确认和撤换均属裁量，输出为可撤换与须召会
theorem confirmTrustee (y days : Nat) :
    (annualTrustee y 3 days ↔ 51≤y ∧ 7≤days) ∧
    ¬annualTrustee 100 4 7 ∧ trusteeControl true false=(true,false) ∧
    trusteeControl true true=(true,true) ∧ ¬annualTrustee 100 3 6 := by
  refine ⟨?_,by decide,by decide,by decide,by decide⟩;unfold annualTrustee;omega

--@ 36921 36915 | 有效止赎买受人承受原时点建设和运营义务；仅代运营时本条运营转引不自行涵盖建设 | 假定售时有两类义务，代运营者非建造人，仅比较明确转引范围
theorem foreclosure (purchase operate : Bool) :
    ((purchase ∨ operate) ∧ ¬purchase ↔ operate ∧ ¬purchase) := by
  cases purchase <;> cases operate <;> decide


abbrev entry (late terminal written earlyAuthorized : Bool) :=
  if late then terminal ∨ written else earlyAuthorized=true
--@ 36924 36925 36928 | 1872年4月8日后建线与同城终点线路相接触发相互牵引及站务，外州公司同享连接权；非自有受控动力须另同意 | 非平交情形，过境支含听审条件，动力未由被用线经营者控制，站务牵引为合理时间对价
theorem junction (terminal written owner : Bool) :
    (entry true terminal written false ∧ ¬(entry true terminal written false ∧ owner) ↔
       (terminal ∨ written) ∧ ¬owner) ∧ entry false false false true := by
  cases terminal <;> cases written <;> cases owner <;> decide

abbrev throughAward (elapsedMonths : Nat) (revised : Bool) :=
  elapsedMonths<12 ∨ ¬revised
--@ 36925 36927 36928 | 外州衔接铁路站务对价不合后的部门裁定，三十日请求提交司法审查与满一年后未经修订仍约束分开 | 已申请、通知、听审，无另行司法处置，elapsed以整月计
theorem rateAward (d m : Nat) (h : 12≤m) :
    (throughAward m false ∧ ¬d≤30 ↔ d≥31) ∧ ¬throughAward m true := by
  simp [throughAward];omega

abbrev leaseLength (years : Nat) (authorized oldRail : Bool) :=
  years≤99 ∨ authorized ∨ oldRail
--@ 36929 36930 37097 | 普铁与街铁九十九年门槛，普铁1880年7月1日前股东已批租约不因本节失效；双波士顿终点仍不能靠普通铁路租约授权 | 接续本州两公司，设施不减，股东董事及其他核准俱足，旧约只作条内保留，非股权出售
theorem leaseTerm (years : Nat) (bothBoston : Bool) :
    ((leaseLength years false true ∧ ¬bothBoston) ∧ ¬leaseLength years false false ↔
       ¬bothBoston ∧ 100≤years) ∧ leaseLength 100 true false := by
  cases bothBoston <;> simp [leaseLength] <;> omega

abbrev telStake (places miles amount : Nat) := 2≤places ∧ amount≤200*miles
abbrev equipmentStake (capital amount : Nat) := 20*amount≤capital
abbrev warehouseStake (capital held added : Nat) := 10*(held+added)≤capital
--@ 36931 36932 36933 36934 | 一般禁持的列举授权分别依连通里程、设备公司百分之五及仓储等合计百分之十，多元持股不能混用余量 | 普通铁路在外资本一万，电报接通铁路两点二英里，另持同类仓储四百，无特别授权
theorem differentHoldings (q : Nat) :
    (¬telStake 2 2 q ∧ equipmentStake 10000 q ∧ warehouseStake 10000 400 q ↔
      401≤q ∧ q≤500) ∧ ¬telStake 1 9 1 ∧ ¬warehouseStake 10000 400 601 := by
  unfold telStake equipmentStake warehouseStake;omega

abbrev overseasBonds (capital own promised : Nat) :=
  20*promised≤capital ∧ own+promised≤capital
--@ 36931 36935 36912 | 对欧洲航运债担保同时受自身股本百分之五及普通铁路合并债限；自债过九成五时合并限制更紧 | 股本与实缴股本均一万元，适格本州港欧客货邮公司，均长期、无超额核准无抵存，无其他担保
theorem marineGuarantee (own : Nat) (h : own≤10000) :
    (overseasBonds 10000 own 500 ↔ own≤9500) ∧
    ¬overseasBonds 10000 own 501 ∧ overseasBonds 10000 own 0 := by
  unfold overseasBonds;omega

abbrev elevatorVote (president designated : Bool) := president ∨ (¬president ∧ designated)
--@ 36936 36906 37252 | 电气铁路被排除谷仓§41相关融资和§67发起持股代表授权，普通铁路主席不在场时董事会指定高管可代表 | 州内谷仓，普通铁路为设立发起人，指定高管代行，未断言无其他授权
theorem grainPower (electric designated : Bool) :
    (¬electric ∧ elevatorVote false designated ↔ ¬electric ∧ designated) ∧
    elevatorVote true false ∧ ¬(¬(true=true) ∧ elevatorVote true true) := by simp [elevatorVote]

abbrev relatedRail (connecting complete control lawful voted : Bool) :=
  ((connecting ∧ complete) ∨ control) ∧ lawful ∧ voted
abbrev aidVote (paid amount : Nat) (majority encumber : Bool) :=
  (50*amount≤paid ∧ ¬encumber) ∨ majority
--@ 36937 36938 | 控制他线可不依两线已建成分支申请担保，支援本州连接线认股超过百分之二另受多数表决约束 | §68担保限合法债券及会议授权；§69以实缴股本为基数，门槛为超过百分之二，抵押另需多数
theorem constructionAid (q : Nat) :
    relatedRail false false true true true ∧ ¬relatedRail true false false true true ∧
    (aidVote 10000 q false false ↔ q≤200) ∧ ¬aidVote 10000 1 false true ∧
    aidVote 10000 q true true := by simp [relatedRail,aidVote];omega

abbrev motorSubsidiary (domestic nonrail : Bool) := domestic ∧ nonrail
abbrev freightZone (served : Bool) (trucks limit : Nat) := served ∧ trucks≤limit
--@ 36940 36941 | 持有本州非轨道运输子公司股票不替代货车既有服务区与听审后车辆数上限，两者独立 | 州内货运，指定区内已有合法限车令，无联邦优先，客运转引另计
theorem railTrucks (n : Nat) :
    (motorSubsidiary true true ∧ ¬freightZone true n 4 ↔ 5≤n) ∧
    ¬freightZone false 1 4 ∧ ¬motorSubsidiary false true := by
  simp [motorSubsidiary,freightZone];omega

abbrev attemptBar (prior specific purchase attempted : Bool) :=
  ¬prior ∧ ¬specific ∧ (purchase ∨ attempted)
--@ 36942 36945 | 无1907年5月1日前合法租有营运关系及专门授权，收购未遂也可触发公司万元罚；帮助者罚金千元及监禁六至十二月可并用 | 适格铁路公司意图取得本州铁路股份，帮助行为已认定，不按股份累罚
theorem shareAttempt (prior specific : Bool) (months : Nat) :
    (attemptBar prior specific false true ∧ 6≤months ∧ months≤12 ↔
      ¬prior ∧ ¬specific ∧ 5<months ∧ months<13) ∧ 10*1000=10000 := by
  cases prior <;> cases specific <;> simp [attemptBar] <;> omega

abbrev railProposal (x y : Nat) := 9≤3*x ∧ 9≤3*y
abbrev railMerger (x y : Nat) := 18≤3*x ∧ 18≤3*y
--@ 36943 36944 36945 | 两家公司各三分一股东可提请研究，不及逐家三分二批准；获法授权仍不得抬价、减服务或增总负债，§74列举未含§73 | 每家九等额，法案及其他条件独立；只论罚条直接指向，不主张单独违反§73无其他责任
theorem railDraft (q debtNew debtOld : Nat) :
    (railProposal q 9 ∧ ¬railMerger q 9 ↔ 3≤q ∧ q≤5) ∧
    ((railMerger 6 6 ∧ ¬debtNew≤debtOld) ↔ debtOld<debtNew) ∧
    ¬((73:Nat)=71 ∨ (73:Nat)=72) := by
  unfold railProposal railMerger;omega

abbrev leaseApprovals (yes1 yes2 : Nat) := 9<2*yes1 ∧ 9<2*yes2
--@ 37101 37098 37097 37274 | 街铁九股对九股，经营租约双方过半与合并双方三分之二不可互换；无轨准用租并规则 | 两家本州连线、董事及部门已批、设施不减票价不涨，九十九年租约，无其他限制，准用以相容为前提
theorem leaseOrBuy (p q : Nat) :
    (leaseApprovals p q ∧ ¬railMerger p q ↔ 5≤p ∧ 5≤q ∧ (p=5 ∨ q=5)) ∧
    ¬leaseApprovals 9 4 ∧ leaseLength 99 false false := by
  unfold leaseApprovals railMerger leaseLength;omega

abbrev dissentTimes (onset dissent petition : Nat) :=
  onset≤dissent ∧ dissent≤onset+30 ∧ dissent≤petition ∧ petition≤dissent+60
--@ 37098 | 无行为能力且无监护人的异议期延至障碍解除，估值申请六十日从实际异议起算，不能以九十日总额替代 | 自部门批准起按经过日，书面异议资料齐，申请法院有权；估值日仍为批准日
theorem incapacityToll (delay : Nat) :
    dissentTimes delay (delay+30) (delay+90) ∧
    (dissentTimes 0 (delay+30) (delay+90) ↔ delay=0) ∧
    ¬dissentTimes delay (delay+25) (delay+90) := by
  unfold dissentTimes;omega

abbrev businessGrant (grantDay cut : Nat) := grantDay<cut
--@ 37100 37102 | 街铁买并与租营承接快递权的历史保留日相差十二日，1897年3月29日至4月9日只过前一条日期门槛 | 取自三月一日起序日，3月1日为1，地点和旧授权真实，无其他c.159或161授权，不自动创设权利
theorem historicalRights (day : Nat) :
    (businessGrant day 41 ∧ ¬businessGrant day 29 ↔ 29≤day ∧ day≤40) := by
  unfold businessGrant;omega

--@ 37099 37103 | 街铁并购换券不得抬高合并股债总额；出售方拟派股息须先依路段成本等额减资，不能按成交价替代 | 其余审批齐，净增计算只取收购方新增与原证券消灭，面值美元，无其他变动
theorem exchangeAndDividend (issued retired price cost : Nat) :
    ((issued≤retired ∧ ¬(price=cost)) ↔ issued≤retired ∧ (price<cost ∨ cost<price)) ∧
    ¬(issued+1≤issued) := by omega

abbrev outwardPurchase (here connects lessService increased approval : Bool) :=
  here ∧ connects ∧ ¬lessService ∧ ¬increased ∧ approval
--@ 37104 37098 | 外州街铁出售本州资产须本州客运不减服务不涨价及部门核准，不能因线路相接推及境外标的 | 本州买方，连续线，境外标的未在州内使用或行权，比较国内§63另有逐公司股东门槛
theorem crossStateSale (reduced raised : Bool) :
    (outwardPurchase true true reduced raised true ↔ ¬reduced ∧ ¬raised) ∧
    ¬outwardPurchase false true false false true ∧
    ¬outwardPurchase true true false false false ∧ ¬railMerger 5 9 := by
  simp [outwardPurchase,railMerger]

abbrev holdingMerger (yes1 yes2 afterMeeting afterApproval : Nat) :=
  yes1=90 ∧ yes2=10 ∧ afterMeeting≤30 ∧ afterApproval≤30
--@ 37105 | 全资信托并入公司须逐类全票，三十日两段分计，批准不等于提交生效 | 两类90与10，免通知、受托方同意、证书、文件费用合规，后段到国务卿归档，审批耗时另起
theorem ownerMerger (a b : Nat) (h : a+b=60) :
    (holdingMerger 90 10 a b ↔ a=30) ∧ ¬holdingMerger 89 10 10 10 := by
  unfold holdingMerger;omega


abbrev crossingBefore (weeks lead : Nat) (decided same consent : Bool) :=
  3≤weeks ∧ 7≤lead ∧ decided ∧ (same → consent)
abbrev takingGate (estimate stake paid par fee : Nat) :=
  estimate≤2*stake ∧ par≤5*paid ∧ fee=50
--@ 36946 36947 36861 36705 | 普铁征地须先完成道口公告及裁定，平交另需书面同意；设立每股一成不能替代征地每股二成及预算一半认购 | 非勘测，本地道路，已认证总造价十万、百元面值同额实缴；其他核准、无条件认购、存证及资格已足
theorem takingAfterCharter (stake paid : Nat) (ok : Bool) :
    (crossingBefore 3 7 true true ok ∧ takingGate 100000 stake paid 100 50 ↔
      ok ∧ 50000≤stake ∧ 20≤paid) ∧
    ¬takingGate 100000 50000 10 100 50 ∧ ¬crossingBefore 3 6 true false false := by
  cases ok <;> simp [crossingBefore,takingGate] <;> omega

abbrev houseLimit (steam close state city : Bool) := (steam ∧ close) → state ∧ city
--@ 36948 36850 | 州议会楼三英里内蒸汽支线，即使已有公路纵铺地方同意仍需部门事前书面同意 | 固定两英里处同一地方书面许可覆盖，两种要求重叠，未推外区全无要求
theorem capitolSpur (state city : Bool) :
    (city ∧ ¬houseLimit true true state city ↔ city ∧ ¬state) ∧
    houseLimit false true false false := by cases city <;> cases state <;> decide

abbrev purchasedReport (withinRoute necessaryExtra certified : Bool) (months : Nat) :=
  (withinRoute ∨ necessaryExtra) ∧ certified ∧ months≤12
--@ 36949 36950 36961 | 依法另购必要车站地，购买后一年内可交界址说明，格式合规证明仍为独立条件 | 场站地在定线外，购买其他前提已足，整月届期，以本章可选登记路径计
theorem purchasedDepot (months : Nat) (valid : Bool) :
    (purchasedReport false true valid months ↔ valid ∧ months≤12) ∧
    ¬purchasedReport true false false 1 ∧ ¬purchasedReport false false true 1 := by
  simp [purchasedReport]

abbrev ordinaryTaking (width delivery report : Nat) (extraApproved finalFix : Bool) :=
  (width≤5 ∨ extraApproved) ∧ delivery≤10 ∧ report≤60 ∧ finalFix
--@ 36952 36954 36955 | 协议未成的线路用地，五杆宽门槛、十日送交、市镇合意六十日报告与最终确定不能互替 | 地方合意分支，听证合规，无业主异议；宽度例外已依§83授权，征收另依c.79
theorem routeTaking (w : Nat) :
    (ordinaryTaking w 10 60 false true ↔ w≤5) ∧
    ordinaryTaking 6 10 60 true true ∧ ¬ordinaryTaking 5 11 60 false true ∧
    ¬ordinaryTaking 5 10 61 false true ∧ ¬ordinaryTaking 5 10 60 false false := by
  simp [ordinaryTaking]

abbrev severeChange (severe avoidable harmsLine harmsOthers : Bool) :=
  severe ∧ avoidable ∧ ¬harmsLine ∧ ¬harmsOthers
--@ 36953 36954 | 收图三十日内异议及受件六十日内出证独立，严重不必要损害能部分减轻且不重损线路和他人时须改，最终征地范围随之变 | 协议不成，地主适格，非无理申请，已通知听审，旧地块因改线完全剔除
theorem ownerObjection (sent decision : Nat) (others : Bool) :
    ((sent≤30 ∧ decision≤60 ∧ severeChange true true false others) ↔
       sent≤30 ∧ decision≤60 ∧ ¬others) ∧
    (sent≤30 ∧ decision≤60 → sent+decision≤90) ∧
    ¬(severeChange true true false false ∧ false=true) := by
  simp [severeChange];omega

abbrev otherTrack (present near onWay bridge : Bool) (months : Nat) :=
  ¬present ∧ ¬near ∧ (onWay → bridge) ∧ months≤12
--@ 36955 36956 | 其他铁路路权征收，即使现闲置仍须近期不需且主管认定跨越工程所需，并守裁定一年期限 | 取得合意失败，裁定合法；桥梁以外的跨越工程也可，非一般购买
theorem rightOfWay (near : Bool) (months : Nat) :
    (otherTrack false near true true months ↔ ¬near ∧ months≤12) ∧
    ¬otherTrack false false true false 0 ∧ otherTrack false false false false 12 := by
  simp [otherTrack]

abbrev variationConsent (localFix consentDpu town : Bool) :=
  if localFix then town=true else consentDpu=true
--@ 36957 36958 36828 36839 | 改线写准与越出地方定线边界的地方书面同意分开，地方六十日不予同意仅开放转请路径 | 已征地、同镇变向且另属改善线形情形，按两节累计检验，无另准，区分原定线机关
theorem lineVariation (days : Nat) :
    ¬variationConsent true true false ∧ variationConsent false true false ∧
    (¬variationConsent true true false ∧ 60≤days ↔ 59<days) := by simp [variationConsent];omega

abbrev barredWay (inUse existed1892 : Bool) := inUse ∧ ¬existed1892
--@ 36959 36960 36719 | 五杆线路区外站用地不免税；相邻占有人不能靠长期占有取得，另论营运中穿越路权的1892年6月5日旧权保留 | 同一公司所有且作站用，土地占有与通行权分列，排除仅凭占有或时效，不推旧权现存
theorem separateEstate (outside adjacent historic : Bool) :
    ((outside ∧ adjacent) ∧ ¬barredWay true historic ↔ outside ∧ adjacent ∧ historic) ∧
    ¬barredWay false false := by simp [barredWay,and_assoc]

abbrev preFence (taken owner occupant : Bool) := taken ∧ (owner ∨ occupant)
abbrev lineFence (road obstruct exempt : Bool) := ¬road ∧ ¬obstruct ∧ ¬exempt
--@ 36963 36966 36967 | 征收后施工前使用人请求、全线两侧围栏和地方公共安全申请为不同触发；地方申请本身不作主管必要认定 | 仅比较各触发，施工前不依赖所有人同意，非公路口无障碍，无豁免及牲畜问题，地方已申请并公告听审
theorem fencePhases (occupant safetyFinding : Bool) :
    (lineFence false false false ∧ ¬preFence true false occupant ∧ ¬(true=true ∧ safetyFinding) ↔
      ¬occupant ∧ ¬safetyFinding) ∧ ¬lineFence true false false ∧ ¬lineFence false true false ∧
    ¬lineFence false false true := by cases occupant <;> cases safetyFinding <;> decide

abbrev doubleFence (hours : Nat) (unstarted delay : Bool) :=
  (48<hours ∧ unstarted) ∨ delay
--@ 36964 36965 | 征地补偿附加的维护命令不能由陪审团推翻；不遵令可申请实际履行，双倍损害另有超过四十八小时未开工或其后无理拖延 | 法定书面通知已给主管，命令逾期且损害已发生，两救济只比较触发，未主张可累加
theorem securityOrder (hours damages : Nat) :
    (doubleFence hours true false ↔ 49≤hours) ∧
    doubleFence 50 false true ∧ ¬doubleFence 48 true false ∧
    2*damages-damages=damages := by
  simp [doubleFence];omega

--@ 36966 36968 | 他人负约定围栏义务不免铁路先修，合理成本可追，邻地所有人另有留置；不合理怠于履行每月罚没至多二百 | 合同有效，工程材料与人工均在邻地，已满足留置范围，单项持续整月，无豁免
theorem fenceCost (months : Nat) (adjacent : Bool) :
    (true=true ∧ ¬(true=true ∧ adjacent) ↔ ¬adjacent) ∧
    200*(months+1)-200*months=200 := by simp;omega

abbrev railCross (existing agreed written : Bool) :=
  if existing then agreed=true else written=true
--@ 36969 36970 | 已有两线平交合意申请分级改造与新平交事先书准分开，初批仍可修订 | 同两家公司，合意支限申请资格；新线按§13办理，未涉及通航水道
theorem crossingDates (agreed written : Bool) :
    (railCross true agreed written ∧ ¬railCross false agreed written ↔ agreed ∧ ¬written) := by
  simp [railCross]

abbrev bostonWater (consent special : Bool) := consent ∧ special
--@ 36970 | 波士顿港1881年3月30日既有桥下深水航道须另有特法，潮水通航书准不够；适合开合桥排除本节沿岸赔偿分支 | 日期后穿越，非1880年252章，沿岸入海实际受阻
theorem deepHarbor (special draw : Bool) :
    (bostonWater true special ∧ ¬(true=true ∧ ¬draw) ↔ special ∧ draw) ∧
    ¬bostonWater false true := by cases special <;> cases draw <;> decide

abbrev levelPermit (necessary written decree : Bool) := necessary ∧ written ∧ decree
--@ 36971 36705 36706 36707 | 地方道路平交无论铁路在先还是在后均有必要性和书面同意要求；有平交核准仍须铁路自费护轨 | 非州公路，听审已足，各自机关按原条文，铁路后建另需专令，旧机关继受另核
theorem newLevel (consent plank : Bool) :
    (levelPermit true consent true ∧ ¬(true=true ∧ plank) ↔ consent ∧ ¬plank) ∧
    ¬levelPermit true true false ∧ ¬(true=true ∧ false=true) := by simp [levelPermit]

abbrev overRail (inches : Nat) (written : Bool) := 270≤inches ∨ written
--@ 36972 36973 36711 | 公路桥跨轨二十二英尺六英寸门槛，地方路面费用协议不能替代降净高的书面同意 | 由铁路负有桥面维护责任且协议合法，未遇后设公路、c.159或其他特别分摊
theorem bridgeHeight (ft inch : Nat) (i : inch<12) :
    (overRail (12*ft+inch) false ↔ 23≤ft ∨ (ft=22 ∧ 6≤inch)) ∧
    overRail 269 true ∧ ¬overRail 269 false := by simp [overRail];omega

abbrev repairOrder (obstruction neglect state : Bool) :=
  (obstruction ∨ neglect) ∧ ¬state
--@ 36703 36710 | 非州公路妨碍或失修可触发县修缮令；另令具保后怠于具保十五日可申请禁令 | 经地方申请、听审，命令及追加具保要求均已发，排除未先取令具保即开挖的独立路径，禁令属裁量
theorem repairSecurity (days : Nat) :
    (repairOrder false true false ∧ 15≤days ↔ 14<days) ∧
    repairOrder true false false ∧ ¬repairOrder true true true := by simp [repairOrder];omega

abbrev roadChange (decree safe takes secured : Bool) := decree ∧ safe ∧ (takes → secured)
--@ 36703 36704 36709 | 为避交改道与升降道路不同，改道须无实质损害认定，需征地时另具保；改变运河须运河公司同意且征得即移转 | 固定有关听审令、补偿及c.79程序，未推无需他项担保
theorem changeCorridor (takes security transfer : Bool) :
    (roadChange true true takes security ∧ ¬(true=true ∧ security) ↔ ¬takes ∧ ¬security) ∧
    (true=true ∧ ¬(takes → transfer) ↔ takes ∧ ¬transfer) := by
  cases takes <;> cases security <;> cases transfer <;> decide

--@ 36708 | 搬移设备确需切断线路，提前十天邮寄通知触发移线，返还总成本不能漏掉护车或恢复费 | 签署地点时间齐全并预付邮资，切断、保护和复接为全部实际费用
theorem wireMoving (lead cut guard restore : Nat) :
    (10≤lead ∧ cut<cut+guard+restore ↔ 9<lead ∧ (0<guard ∨ 0<restore)) := by omega

abbrev originalForum (boston referred : Bool) :=
  if boston then if referred then 2 else 1 else 0
--@ 36712 36827 | 铁路阻路初始县辖在波士顿转市议会，市参事会转请或上诉另归主管部门 | 编号0县1市议会2部门，无明文特别规定，仅比较本条指代
theorem bostonCase (boston : Bool) :
    (originalForum boston true≠originalForum boston false ↔ boston) := by cases boston <;> decide

abbrev compellable (consents liable applicant : Bool) := consents ∨ liable ∨ applicant
abbrev newAccess (paid agreement : Bool) := ¬paid ∧ ¬agreement
--@ 36713 36715 | 既有穿越权争议中无同意仍可因铁路有义务或主动申请而命施工；另行断路命令须无补偿且无协议 | 不涉及废除平交，担保听审俱足，第二路径为开辟或拓宽断绝自有地通行，两条机关及裁量分开
theorem blockedOwner (applicant paid : Bool) :
    (compellable false false applicant ∧ ¬newAccess paid false ↔ applicant ∧ paid) ∧
    compellable false true false ∧ ¬newAccess false true := by simp [compellable,newAccess]

abbrev ownerCents (days : Nat) := 250*(days-90)
--@ 36715 | 命令后九十日仍未遵行，此后每天五美元由原告和县平分，不能先按美元截断 | 美分整算，同一损害人，全额追回，连续整日
theorem accessForfeit (days : Nat) :
    2*ownerCents days=500*(days-90) ∧
    (ownerCents (days+1)=ownerCents days+250 ↔ 90≤days) := by unfold ownerCents;omega

abbrev silenceReview (notice reasons served : Nat) :=
  60<notice ∧ notice≤70 ∧ notice≤reasons ∧ reasons≤notice+20 ∧
  reasons≤served ∧ served≤reasons+10
--@ 36713 36716 36717 36718 | 109条迟延自首次指定听审日算60日后，依次10、20、10日。送达若到第100天，前两时点只能为70和90，异地审理另需书面协议 | 不合理拖延、适格人，经过日，通知即暂停，理由及认证副本分别完成，无听前放弃
theorem appealSequence (notice reasons : Nat) (elsewhere : Bool) :
    (silenceReview notice reasons 100 ↔ notice=70 ∧ reasons=90) ∧
    (silenceReview 70 90 100 ∧ ¬(elsewhere → false=true) ↔ elsewhere) := by
  refine ⟨?_,?_⟩
  · unfold silenceReview;omega
  · cases elsewhere <;> decide

abbrev branchCapital (dedicated noNewDebt : Bool) := dedicated ∨ noNewDebt
--@ 36720 36947 | 已通车后扩线，不新增债务可免新增专用股本；证书五十元不能单当资本门槛 | 主管公需证及76程序按扩线要求已办，五十元指同一存证，未叠计，未读入末句不明停权逻辑
theorem existingRail (debtBefore debtAfter : Nat) :
    (branchCapital false (decide (debtAfter≤debtBefore)) ∧ 50=(50:Nat) ↔
      debtAfter≤debtBefore) ∧ branchCapital true false := by simp [branchCapital]

abbrev sideTrack (practical safe business : Bool) := practical ∧ safe ∧ business
--@ 36721 36722 | 铁路自地支轨合理可行、安全、业务足额同时满足引发义务，未履行后主管调查须有书面申请及利害人书面请愿，不必当然开听证 | 主管独立评价与基础事实相同，命令须指定合理补偿
theorem freightSiding (safe enough writing : Bool) :
    (sideTrack true safe enough ∧ ¬(writing ∧ sideTrack true safe enough) ↔
       safe ∧ enough ∧ ¬writing) ∧ ¬sideTrack false true true := by
  cases safe <;> cases enough <;> cases writing <;> decide


abbrev acrossTown (built necessity : Bool) (filed : Nat) :=
  built ∧ necessity ∧ filed≤3
abbrev connectingLoc (toDept accept : Nat) := toDept≤30 ∧ accept≤30
--@ 37071 37073 37107 | 跨市延伸核准后三日存证不同于连接线拒绝后三十日申请及令通知后三十日接受，不能套用一般延伸六十日接受 | 固定既建本地街铁及所需已接受相邻两地路线，公需认定、两次听审与董事书面形式均足
theorem extensionReview (accept : Nat) :
    acrossTown true true 3 ∧ ¬acrossTown true true 4 ∧
    ((accept≤60 ∧ ¬connectingLoc 30 accept) ↔ 31≤accept ∧ accept≤60) ∧
    ¬connectingLoc 31 1 := by simp [acrossTown,connectingLoc];omega

abbrev recreationLand (boston suitable alcohol : Bool) :=
  ¬boston ∧ suitable ∧ ¬alcohol
--@ 37075 37056 | 娱乐场用地为允许融资目的，不能消除波士顿地域限制和不得允许场内售酒条款 | 主管认定费用等符合公共利益，收购和维持自有乐园，不涉及他人乐园出资
theorem resortBonds (boston alcohol : Bool) :
    (¬recreationLand boston true alcohol ↔ boston ∨ alcohol) ∧
    ¬recreationLand false false false := by cases boston <;> cases alcohol <;> decide

abbrev offRoadGrant (lawfulPurpose localOrder departmentApproval : Bool) :=
  lawfulPurpose ∧ localOrder ∧ departmentApproval
--@ 37089 37092 37096 37091 | 避险弯道私地征收须目的合法、地方裁定及部门认可，征收授权不扩张准用范围，也不消灭部分私地线路的街铁营运监管 | 已履行图件、听审、公需与建设许可要求，限普通§55情形，运营监管取与全在公路同等条件
theorem curveTaking (purpose operationsOK : Bool) :
    (offRoadGrant purpose true true ∧ ¬(true=true → operationsOK) ↔ purpose ∧ ¬operationsOK) ∧
    ¬offRoadGrant true false true ∧ ¬offRoadGrant true true false := by simp [offRoadGrant]

abbrev importedCrossing (cross otherWay : Bool) := cross ∧ ¬otherWay
--@ 37093 37095 36971 | 按58已征地的街铁独立平交，既适用铁路97等附加条款又准入平交废除程序；随另一公路纵行的交叉排除这两条路径 | 同一公共道平交，已合法建设，道路相交的例外事实在此固定一致；县职权依59转地方，基础转引不变
theorem ownCrossing (otherWay : Bool) :
    ((importedCrossing true otherWay ∧ (true=true ∧ ¬otherWay)) ↔ ¬otherWay) ∧
    ¬importedCrossing false false := by simp [importedCrossing]

abbrev trackApplication (byCompany : Bool) (voters : Nat) := byCompany ∨ 50≤voters
--@ 37107 37108 | 当地延伸可由五十选民提请，改线另可由一利害人提请；两者皆需核准及六十日内接受 | 已有当地轨道，公司未申请，一利害人纳入选民数，地方听证及核准完成，排除州道特别程序
theorem trackPetition (voters d : Nat) :
    ((true=true ∧ d≤60) ∧ ¬(trackApplication false voters ∧ d≤60) ↔
      d≤60 ∧ voters<50) := by simp [trackApplication];omega

abbrev detour (silence accept signatures days blocked : Nat) :=
  14≤silence ∧ accept≤30 ∧ 5<2*signatures ∧ days≤blocked
--@ 37109 37110 37111 37112 | 桥修临时延伸走特别程序，十四日无决可转请，部门令后三十日内多数董事接受，恢复通车即须拆轨；一般未定期限临时地点仍限合理期 | 五名董事，现有桥上线路中断，主管核准，使用天数自中断计，另一路合理期限设四十日
theorem detourCut (day : Nat) :
    ((day≤40 ∧ ¬detour 14 30 3 day 25) ↔ 26≤day ∧ day≤40) ∧
    ¬detour 13 30 3 1 25 ∧ ¬detour 14 31 3 1 25 ∧ ¬detour 14 30 2 1 25 := by
  simp [detour];omega

--@ 37112 37113 | 法定道口桥梁工程计入临时铺轨建造成本，桥上恢复后仍须移轨，计入建造费不推出同额拆除费 | 按c.159 §§59至64分摊，固定其他工程费用，单论成本基数与使用终止
theorem detourExpense (base track days : Nat) :
    (base<base+track ∧ ¬days≤25 ↔ 0<track ∧ 26≤days) := by omega

abbrev revoke (months notice : Nat) (approved : Bool) :=
  12<months ∧ (notice≤30 ∨ approved)
abbrev removeTrack (revoked voluntary : Bool) (months : Nat) :=
  revoked ∨ (voluntary ∧ 6≤months)
--@ 37114 37124 37125 | 开通逾一年撤销后三十日内未书面同意需另核准；自愿停用六月形成独立拆轨事由，地方临时停驶令不等于自愿 | 议决听审理由齐全，撤销分支取主管已核准效果；已收重铺书面通知并同时拆轨，只负移轨费
theorem discontinuance (d months : Nat) :
    (revoke 13 d false ↔ d≤30) ∧ revoke 13 31 true ∧
    ((removeTrack false true months ∧ ¬removeTrack false false months) ↔ 6≤months) ∧
    removeTrack true false 0 := by simp [revoke,removeTrack]

abbrev widened (cost real company : Nat) := 2*(company+real)≤cost
abbrev regraded (cost real company : Nat) := 4*company≤cost ∧ company≤real
--@ 37115 37116 37118 | 准用受益费程序不统一实体上限；新设拓宽与已有五年改坡，在总费一千二百、地产受益分摊r时，铁路最高额相同仅当r三百 | 两个独立工程，有地产受益费，均依法按比例评定，只比较法定上限，改坡已含轨道改造必要成本
theorem assessmentGap (r : Nat) (h : r≤600) :
    ((∀ c : Nat, widened 1200 r c ↔ regraded 1200 r c) ↔ r=300) := by
  constructor
  · intro same
    have left := same (600-r)
    have right := same 300
    unfold widened regraded at left right
    omega
  · rintro rfl c;unfold widened regraded;omega

abbrev highwayAlter (stateTaken approved accepted : Bool) :=
  (stateTaken ∧ approved) ∨ accepted
--@ 37119 37120 37108 | 分摊改坡不直接变为州道；州道经特别批准的改线令可免公司书面接受，拒不执行可追工程费 | 局限于仅先改坡的地方道路与正式州管后法定条件，审批均指适格机关，一般改线其他条件已满足
theorem highwayOrder (taken approved : Bool) :
    (highwayAlter taken approved false ↔ taken ∧ approved) ∧
     ¬highwayAlter false true false ∧ highwayAlter false false true := by simp [highwayAlter]

abbrev trafficPenalty (wilful negligent detain : Bool) :=
  if detain then wilful=true else wilful ∨ negligent
abbrev approachRule (authority ordered : Bool) := authority ∧ ordered
--@ 37122 37137 37133 | 获核准接近预警与速度规章分列；速度违反可因过失触发，单纯扣留他车则须故意 | 公司及雇员，速度规则已生效，扣车未另妨道，93仅建规授权，未把速度罚则套给预警
theorem warningRule (negligent authority : Bool) :
    (approachRule authority true ∧ trafficPenalty false negligent false ∧
      ¬trafficPenalty false negligent true ↔ authority ∧ negligent) ∧
    trafficPenalty true false true ∧ ¬approachRule true false := by
  cases negligent <;> cases authority <;> decide

abbrev removalMax (center left right : Nat) := center+left+right
--@ 37123 | 街铁清雪外运的量限以轨间及两侧各十八英寸实际清出量计算；申请改章十四日与部门六十日分别起算 | 九月一日前年送达，center已合并两轨间及线间，等单位积雪，左右只计规定带宽
theorem snowLimit (center left right extra file response : Nat) :
    (center+left+right+extra≤removalMax center left right ↔ extra=0) ∧
    (file≤14 ∧ response≤60 → file+response≤74) ∧ ¬(15≤(14:Nat) ∧ 59≤(60:Nat)) := by
  unfold removalMax;omega

abbrev wayActivity (legal publicWork : Bool) := legal ∧ publicWork
abbrev roadRestore (disturbed same approved : Bool) :=
  disturbed → same ∨ approved
--@ 37126 37127 | 市镇合法改动道路对公司不负本节赔偿，不消灭街铁修轨后恢复义务；异种路面须先核准 | 两次独立作业，原许可无额外要求，公司施工扰动，恢复质量达标，无71及82例外
theorem surfaceMaterial (ok : Bool) :
    (wayActivity true true ∧ ¬roadRestore true false ok ↔ ¬ok) ∧
    roadRestore true true false ∧ roadRestore false false false := by simp [wayActivity,roadRestore]

abbrev surfaceRecourse (negligence timely recovery defended : Bool) :=
  negligence ∧ timely ∧ recovery ∧ defended
--@ 37127 37129 | 街铁过失损害已依84章18节通知起诉仍不替代向公司给合理应诉通知；地方追偿含双方费用 | 道路桥面缺陷、原告已获赔，街铁施工过失，适格被告，未计利息
theorem injuryRecourse (defended : Bool) (damages costsA costsB : Nat) :
    (surfaceRecourse true true true defended ∧ damages<damages+costsA+costsB ↔
      defended ∧ (0<costsA ∨ 0<costsB)) ∧ ¬surfaceRecourse true false true true := by
  cases defended <;> simp [surfaceRecourse] <;> omega

abbrev motorman (stoppingFeet : Nat) (eligible suspended : Bool) :=
  stoppingFeet≤100 ∨ (eligible ∧ suspended)
--@ 37132 | 每日蒸汽机车平交停车在百英尺内，纯工业货运支线资格本身不暂停；每次司机十元、雇主二十 | 固定已停车，适格例外仅检有效暂停，未有缩短距离的改令
theorem railStop (feet count : Nat) :
    (motorman feet true true ∧ ¬motorman feet true false ↔ 101≤feet) ∧
    ¬motorman 101 false true ∧ 20*count+10*count=30*count := by
  simp [motorman];omega


abbrev acceptedAtCost (excluded historic : Bool) (votes : Nat) (funds filed : Bool) :=
  ¬excluded ∧ (historic ∨ (100<2*votes ∧ funds ∧ filed))
abbrev earlyOperation (determined permit other : Bool) := other ∧ (determined ∨ permit)
--@ 36993 37005 36995 37001 | 成本服务排除点名公司及继受者，其他可依旧接受或经基金证明和多数票存档；资本未定时特准先行仍不得派普通股息 | 一百同权股，普通路径已定资本与股本投资，提前营运路径仅缺该确定，其他要求已足
theorem earlyFare (votes : Nat) :
    (acceptedAtCost false false votes true true ↔ 51≤votes) ∧
    ¬acceptedAtCost true true 100 true true ∧ acceptedAtCost false true 0 false false ∧
    earlyOperation false true true ∧ ¬(earlyOperation false true true ∧ false=true) := by
  simp [acceptedAtCost,earlyOperation];omega

abbrev ordinaryReserve (prior cash : Nat) (increaseOK : Bool) :=
  6*prior≤100*cash ∧ (100*cash≤12*prior ∨ increaseOK)
--@ 36995 37001 | 前年毛收入决定百分之六至十二的区间，资本投资决定改良金百分之五上界。基数分别为一万、两万时两种独立基金可等额范围600至1000 | 美元，已接受，改良金取主管可能指定数，储备金无超额特批，资金隔离，未共用同一笔钱
theorem fundsSeparate (n : Nat) :
    (ordinaryReserve 10000 n false ∧ 20*n≤20000 ↔ 600≤n ∧ n≤1000) ∧
    ordinaryReserve 10000 1201 true ∧ ¬ordinaryReserve 10000 599 true := by
  simp [ordinaryReserve];omega

abbrev serviceCents (other allowed equity : Nat) := 100*(other+allowed)+6*equity
abbrev centsAfterDebt (equity disallowed : Nat) := 6*equity-100*disallowed
--@ 36994 36996 | 非基金债利息被剔除一元时，服务成本少一百美分，股本可分回报也少一百美分；不得直接把无资格利息记入成本 | 资本等输入为美元，股本投资已扣优先股及有资债，主管判定完整，固定剔除后仍够扣
theorem costReturn (equity other allowed bad : Nat) (enough : 100*(bad+1)≤6*equity) :
    serviceCents other (allowed+1) equity=serviceCents other allowed equity+100 ∧
    centsAfterDebt equity bad=centsAfterDebt equity (bad+1)+100 := by
  unfold serviceCents centsAfterDebt;omega

abbrev closingReserve (opened income cost : Nat) := opened+income-cost
abbrev mustLower (normal actual income cost : Nat) :=
  13*normal≤10*actual ∧ cost<income
abbrev mustRaise (normal actual income cost : Nat) :=
  10*actual<7*normal ∧ income<cost
--@ 36997 37000 36999 | 季初恰常额1000，无其他变动，收入盈余300已达强制降一档，亏损300未达强制升一档；同幅变动的不对称精确仅在300 | 季末首次调整，前三月合计比较，储备足补亏损，票档齐且无同意提前调整，调价期限三十日
theorem reserveAsymmetry (change : Nat) (h : change≤1000) :
    (mustLower 1000 (closingReserve 1000 (1000+change) 1000) (1000+change) 1000 ∧
      ¬mustRaise 1000 (closingReserve 1000 1000 (1000+change)) 1000 (1000+change) ↔
      change=300) := by
  unfold mustLower mustRaise closingReserve;omega

--@ 37000 | 任意正储备常额，季末恰十三成或恰七成仍须分清收支方向、强制与部门同意裁量 | 储备与收入单位相同，常额10n，无持续调整分支
theorem rateDiscretion (n : Nat) (h : 0<n) :
    mustLower (10*n) (13*n) 2 1 ∧ ¬mustLower (10*n) (13*n) 1 1 ∧
    ¬mustRaise (10*n) (7*n) 1 2 ∧ 7*n<10*n ∧ mustRaise (10*n) (7*n-1) 1 2 := by
  unfold mustLower mustRaise;omega

--@ 36999 37000 | 九档居中执行一次相邻强制变价即缺一侧第四备用档，须立即补报，主管六十日处理独立于三十日生效窗 | 不作预先扩档，编号0至8，首档4，比较下调至3和上调至5，档距目标按常额三成而非实际收入
theorem fareLadder (i : Nat) (h : i≤8) :
    (4≤i ∧ 4≤8-i ↔ i=4) ∧ ¬(4≤(3:Nat) ∧ 4≤8-3) ∧
    ¬(4≤(5:Nat) ∧ 4≤8-5) ∧ 30<(60:Nat) := by omega

--@ 36994 37002 | 营运整体出售给州或市镇的现金部分由股本投资和实缴优先股组成，在全现金且口径吻合时恰为资本投资扣除有资债 | 适格接受公司，债务等承接另外计算，无其他证券，非征收估价
theorem cashPurchase (capital preferred bonds : Nat) (h : preferred+bonds≤capital) :
    capital-preferred-bonds+preferred=capital-bonds ∧
    capital-preferred-bonds+preferred+bonds=capital := by omega

abbrev publicBoard (served owners seats : Nat) :=
  2≤served ∧ owners=0 ∧ 1≤seats
abbrev petitionReview (objecting : Nat) (written insists : Bool) :=
  3<2*objecting ∧ written ∧ insists
--@ 37003 37007 36994 | 三名州委董事中两人须居服务地，均不得持股债且常设委员会至少一人；两人认为损及百分之六回报并书面告知、复议仍坚持才开放公司申请 | 总督会同任命三年，只有一个常设委员会，认为受损人数与居住人数独立
theorem stateDirectors (objecting : Nat) :
    (publicBoard 2 0 1 ∧ petitionReview objecting true true ↔ 2≤objecting) ∧
    ¬publicBoard 3 1 3 ∧ ¬publicBoard 2 0 0 ∧ ¬petitionReview 3 true false := by
  simp [publicBoard,petitionReview];omega

abbrev mayBlockPower (filed reasonable : Bool) := ¬(filed ∧ reasonable)
abbrev privateReturns (monthly annual tables : Bool) := monthly ∧ annual ∧ tables
--@ 37004 37019 37018 | 外州供电企业年费表与合理价判断缺一仍可禁传，街铁月报及年报不能替代；部门制表也不必然入年报 | 同一中央厂还向他人供电，月报、宣誓年报与部门制表各就不同主体，年报选择纳入属裁量
theorem dualReporting (filed fair : Bool) :
    ((mayBlockPower filed fair ∧ privateReturns true true true) ↔ ¬filed ∨ ¬fair) ∧
    ¬privateReturns false true true ∧ ¬privateReturns true false true ∧ ¬privateReturns true true false := by
  cases filed <;> cases fair <;> decide

--@ 37006 36994 | 主管命令处置闲置财产并批准分摊损失，十年上限下百二十元等额年摊最低十二元 | 仅等额整数分摊，固定已纳入主管认可损失，非所有损失当然计入服务成本
theorem lossSpreading (years annual : Nat) (period : years≤10) (total : years*annual=120) :
    12≤annual ∧ (annual=12 ↔ years=10) := by
  have lo := Nat.mul_le_mul_right annual period
  constructor
  · omega
  · constructor
    · intro h;rw [h] at total;omega
    · intro h;rw [h] at total;omega

abbrev eliminate (width : Nat) (consent approved : Bool) :=
  width≤50 ∧ (consent ∨ approved)
--@ 37008 37010 37011 | 消灭平交征用他线用地五十英尺以内仍需同意或主管准许；越轨净高十八英尺与涉及公路通行安全另审 | 地方已书准图件，部门代准经通知听审，已商定施工方式，涉公路另向有权机关申办，无低净高同意
theorem abolishLevel (width height : Nat) (safe : Bool) :
    (eliminate width false true ∧ 216≤height ∧ safe ↔
      width≤50 ∧ height≥216 ∧ safe) ∧ ¬eliminate 50 false false ∧ ¬eliminate 51 true true := by
  simp [eliminate]

--@ 36972 37010 37093 | 同一架空结构若同时属于铁路上桥梁与街铁消除平交工程，单看十八英尺与并看二十二英尺六英寸的差集恰为216至269英寸 | 无书面降高同意，重合适用固定为假设；§59只在其征地及交叉条件满足时带入§98，另审§98直接范围
theorem clearanceOverlap (height : Nat) (alsoBridge : Bool) :
    (216≤height ∧ ¬(216≤height ∧ (alsoBridge → overRail height false)) ↔
      alsoBridge ∧ 216≤height ∧ height≤269) := by
  cases alsoBridge <;> simp [overRail] <;> omega

abbrev purchaserCompany (formed people capital mortgage replacement : Nat) :=
  formed≤60 ∧ 15≤people ∧ capital+mortgage≤replacement
abbrev predecessorAction (localDebt streetTax : Bool) := localDebt ∨ streetTax
--@ 37015 37016 37017 | 接管售出后六十日内十五人组建及资本重置净额上限；旧市镇债与法定铁路税任一即落入免诉例外 | 旧市镇债为营业地欠款，抵押权益保留，组织含发证后法定手续，其他条件已足
theorem saleCompany (capital : Nat) :
    (purchaserCompany 60 15 capital 300 1000 ↔ capital≤700) ∧
    ¬purchaserCompany 61 15 100 300 1000 ∧ ¬purchaserCompany 15 14 100 300 1000 ∧
    predecessorAction true false ∧ predecessorAction false true ∧ ¬predecessorAction false false := by
  simp [purchaserCompany,predecessorAction]


abbrev participant (a b : Nat) (excludedB : Bool) :=
  100<2*a ∧ (excludedB ∨ 100<2*b)
abbrev formedArea (boardVotes a b : Nat) (dpu excludedB : Bool) :=
  5<2*boardVotes ∧ dpu ∧ participant a b excludedB
--@ 37024 37025 37026 37037 | 两地运输区初议五名公司董事须过半，选民须逐地过半；排除第二地可改变设立结果而不当然禁止列车通过该地 | 非MBTA地域，每地百张有效票，股东批准、主管听审、现值评估及各地六十日内投票程序完整
theorem areaBoundary (a b : Nat) :
    (formedArea 3 a b true true ∧ ¬formedArea 3 a b true false ↔
      51≤a ∧ b≤50) ∧ ¬formedArea 2 99 99 true false ∧
    ¬formedArea 5 80 49 true false ∧ 100<80+49 := by
  simp [formedArea,participant];omega

abbrev oldArea (existing pending applicable mbta : Bool) :=
  (existing ∨ pending) ∧ applicable ∧ ¬mbta
--@ 37042 37044 37187 | 1920年法过渡适用不冲销MBTA地域排除；排除运输区条款也不等于把区域运输机构控制权交给MBTA | 固定地域全部落在或落在外，旧区已设或设立中；161B法定区域机构另论
theorem areaJurisdiction (pending inside : Bool) :
    (oldArea false pending true inside ↔ pending ∧ ¬inside) ∧
    ¬oldArea true false true true := by simp [oldArea]

abbrev areaBoard (places : Nat) := if places=1 then 5 else 2*places
abbrev boardAct (places present yes : Nat) :=
  areaBoard places<2*present ∧ present<2*yes ∧ yes≤present ∧ present≤areaBoard places
--@ 37027 37029 | 单市五名与两市各二名均可三人出席两人通过，三市时三人出席即使全赞成也不够 | 全额任命，每人一票，无空缺，三人出席
theorem areaQuorum (yes : Nat) :
    (boardAct 1 3 yes ↔ boardAct 2 3 yes) ∧
    boardAct 1 3 2 ∧ ¬boardAct 3 3 3 ∧ ¬boardAct 1 3 1 := by simp [boardAct,areaBoard]

--@ 37027 | 运输区受托人每次最多十美元、年度三百，第三十一次起边际最高报酬为零 | 每次均出席，按次无固定薪金，无出租公司股东
theorem trusteeFees (attendance : Nat) :
    (min (10*(attendance+1)) 300=min (10*attendance) 300 ↔ 30≤attendance) := by omega

abbrev transferLoss (agrees cause writing worseBenefits : Bool) :=
  (agrees ∨ (cause ∧ writing)) ∧ (agrees ∨ ¬worseBenefits)
--@ 37028 | 接收职工非自愿降职即使有正当理由及书面说明，也不能仅因转入而减既有福利 | 设区时收购当地私人运营商，非董事非撤销冗余高管岗位，说明按原文在事后二十四小时，固定因转入两项措施
theorem formerEmployee (cause writing : Bool) :
    (transferLoss false cause writing false ↔ cause ∧ writing) ∧
    ¬transferLoss false true true true ∧ transferLoss true false false true := by simp [transferLoss]

--@ 37030 37026 | 停驶须超过九十日，区域内逐地过半不能以合计多数替代 | 受托人提出征收，部门公需并批准，两个成员地各百票
theorem idleAcquisition (days : Nat) :
    ((90<days ∧ participant 51 51 false) ↔ 91≤days) ∧
    ¬(90<days ∧ participant 100 50 false) := by simp [participant];omega

abbrev thirdsShare (miles population value : Nat) := miles+population+value
--@ 37032 37033 | 三项各三分一的亏损分担，线路30%、人口60%、估值10%的成员占三分一，年度结余仅85%按份分派 | 三项均取全区百分数，基准三年内厘定，结余600单位，折旧与补助已入账
theorem residualShare (mile pop : Nat) (sum : mile+pop=90) :
    3*thirdsShare mile pop 10=300 ∧
    300*170=510*thirdsShare mile pop 10 ∧ 510+90=600 := by unfold thirdsShare;omega

abbrev areaNet (base aid depreciation : Nat) : Int :=
  (base:Int)+aid-depreciation
--@ 37033 37039 37035 | 同一折旧允许区间内，票价核成本须计提折旧，先入补助后账面可从盈利转亏损；半额州偿付须另有合同 | 账面一万，运营余量三百，补助一百，已有效签约举亏百偿五十，未承诺任何票率足额
theorem areaLoss (depr : Nat) (h : 300≤depr ∧ depr≤500) :
    (areaNet 300 100 depr<0 ↔ 401≤depr) ∧
    areaNet 300 100 300=100 ∧ areaNet 300 100 500= -100 ∧
    2*50=100 := by unfold areaNet;omega

--@ 37034 37036 | 市镇获准超一般限额举债二个百分点不替代运输区另购设备许可 | 均衡估价一百万，法定用途，地方借款与受托人发债分开
theorem equipmentConsent (amount : Nat) (approved : Bool) :
    ((100*amount≤2*1000000 ∧ ¬approved) ↔ amount≤20000 ∧ ¬approved) := by
  cases approved <;> simp <;> omega

abbrev areaRental (price rent years period : Nat) :=
  100*rent≤7*price ∧ 2≤years ∧ years≤5 ∧ period≤6
--@ 37038 37040 | 运输区租额受选择权价百分之七上限，至少半年一付，续约需提前四月书面通知，不续时损害九十日内交主管 | 选择权价一万，租金额为条文同口径，续约已认定必要，未续案件排除正常折旧与市价波动
theorem rentalCases (rent notice submit : Nat) (renew : Bool) :
    (areaRental 10000 rent 5 6 ∧ (if renew then 4≤notice else submit≤90) ↔
      rent≤700 ∧ ((renew → 4≤notice) ∧ (¬renew → submit≤90))) ∧
    ¬areaRental 10000 600 1 1 ∧ ¬areaRental 10000 600 5 7 := by
  cases renew <;> simp [areaRental] <;> omega

--@ 37041 37033 | 运输区租有财产原则保留私营同等征税，市镇可部分减免，减免后才据实计入年盈亏 | 固定税前盈余五十、同口径应税百元、其他费用折旧补助已计，未涉及其他豁免
theorem abatement (relief : Nat) (h : relief≤100) :
    (areaNet 50 0 (100-relief)<0 ↔ relief≤49) := by unfold areaNet;omega

abbrev localSupport (town approved : Bool) (thousands gap payment : Nat) :=
  payment≤gap ∧ payment≤(if town then 2 else 1)*thousands ∧ (payment≤1000 ∨ approved)
--@ 37045 | 为防减停运，前年度估值八十万且缺口两千时，镇无特批比市多付的合规区间为801至1000，主管批准仍不破镇估值上限 | 非波士顿且非点名公司，表决协议完备，按年度单线合计美元
theorem localSubsidy (p : Nat) :
    (localSupport true false 800 2000 p ∧ ¬localSupport false false 800 2000 p ↔
      801≤p ∧ p≤1000) ∧
    (localSupport true true 800 2000 p ↔ p≤1600) := by simp [localSupport];omega


abbrev publicRailTask (passengers freight : Bool) :=
  passengers ∧ freight
abbrev facilityEligibility (railUse mbta acquired : Bool) :=
  railUse ∧ ¬mbta ∧ acquired
--@ 37231 37233 37232 37234 | 全州轨道系统任务同时涵盖客货和新用地，具体非MBTA铁路用设备改善仍受先取得约束 | 仅检系统任务对象及明确的改良次序；不从目的条推出单项拨款权，mbta为同时拥有运营维护，设备为拟用于轨道的新设备
theorem newRailAsset (acquired : Bool) :
    publicRailTask true true ∧ ¬publicRailTask true false ∧
    (facilityEligibility true false acquired ↔ acquired) ∧
    ¬facilityEligibility true true true := by simp [publicRailTask,facilityEligibility]

abbrev operatingAid (delegated privateCarrier reviewed reasonable publicInterest : Bool) :=
  delegated ∧ (privateCarrier → reviewed ∧ reasonable) ∧ publicInterest
--@ 37235 37236 | 公路机关代办必须书面授权，私营服务补助需连同关联营运核查、整体不超合理回报及公共利益 | 限有专项资金的运营协议，无联邦援助冲突，非直接由主管部门订约
theorem railAid (reviewed reasonable : Bool) :
    (operatingAid true false false false true ∧ ¬operatingAid true true reviewed reasonable true ↔
      ¬reviewed ∨ ¬reasonable) ∧ ¬operatingAid false false true true true ∧
    ¬operatingAid true false true true false := by
  cases reviewed <;> cases reasonable <;> decide

abbrev railOffer (rejected : Bool) (elapsed statePrice privatePrice : Nat) :=
  (rejected ∨ 90≤elapsed) ∧ statePrice≤privatePrice
--@ 37237 | 铁路向州指定方先售，等候自送主管公证副本起九十个日历日；提前书拒也不能给第三人更低售价 | 州内营运、适格路权，依法认证邮件，同其余交易条件，无接受，无联邦冲突，副本较首信晚五天
theorem publicFirst (d price : Nat) :
    (railOffer false d 100 price ∧ ¬railOffer false (d-5) 100 price ↔
      90≤d ∧ d≤94 ∧ 100≤price) ∧
    ¬railOffer true 1 100 99 ∧ railOffer true 1 100 100 := by
  simp [railOffer];omega

abbrev intercity (seats places : Nat) (appropriate certified : Bool) :=
  40≤seats ∧ 2≤places ∧ appropriate ∧ certified
--@ 37239 37240 37241 | 城际客运扶持目的不消除长途或通勤适用性、四十座、跨市镇服务与定点营运资质的差异 | 仅检拟采购后出租且提供城际服务的合取，专项资金及其他承租资格已给定，非单论车辆定义
theorem busService (places seats : Nat) :
    (intercity seats places true true ↔ 39<seats ∧ 1<places) ∧
    ¬intercity 45 1 true true ∧ ¬intercity 45 2 true false := by simp [intercity];omega

abbrev coachTerm (initial extension : Nat) (granted : Bool) :=
  initial≤7 ∧ (0<extension → granted) ∧ initial+extension≤12
--@ 37243 | 城际车辆初租七年上限，依法特批续租总共十二年；总额合法不倒推原八年合同合法 | 正整数年，其他市场费率和招标条件独立；1985年12月27日存续合同不作当然提价
theorem coachDuration (extra : Nat) :
    (coachTerm 7 extra true ↔ extra≤5) ∧
    ¬coachTerm 8 4 true ∧ ¬coachTerm 7 1 false ∧ coachTerm 7 0 false := by
  simp [coachTerm];omega

abbrev commonCarriage (city approved : Nat) := min city approved
--@ 37250 | 电气铁路货运须同时落在地方核准和部门公需证明的范围内，沿同起点重合区段取较短者 | 听证申请条件已足，里程同向从零连续，限两项授权共同部分
theorem electricCargo (city dept mile : Nat) :
    (mile≤commonCarriage city dept ↔ mile≤city ∧ mile≤dept) ∧
    (commonCarriage city dept<city ↔ dept<city) := by unfold commonCarriage;omega

abbrev additionalServitude (elevated longitudinal street abuts loss : Bool) :=
  elevated ∧ longitudinal ∧ (street ∨ abuts) ∧ loss
--@ 37253 | 纵向架空公路轨道使临街权利人可按新增地役负担索赔，缺损害或仅横穿未触发 | 有房地产权益，损害固定与该线相关，特别赔偿依c.79
theorem overheadEstate (street abuts : Bool) :
    (additionalServitude true true street abuts true ↔ street ∨ abuts) ∧
    ¬additionalServitude true false true true true ∧
    ¬additionalServitude true true true true false := by simp [additionalServitude]


inductive CrossingSample where
  | boston | bedford | ashland | duxbury | worcester
  deriving DecidableEq
open CrossingSample
abbrev covered14 (place : CrossingSample) : Bool := decide (place=boston)
abbrev listed51 (place : CrossingSample) : Bool := decide (place=bedford)
abbrev named1964 (place : CrossingSample) : Bool :=
  decide (place=bedford ∨ place=ashland ∨ place=duxbury)
--@ 36761 37141 | 同一道口费用条件下，旧64原列和径代51两种读法在五地样本中的差异恰为Ashland与Duxbury且须MBTA合同 | 固定合格道口和安装成本，1964 c.563原列不含后增，今§1两地列其他服务地；比较解释假设，不判采择、实际道口存在或最终征收
theorem listWitness (place : CrossingSample) (contract : Bool) :
    (protectedTown contract (covered14 place) (named1964 place) ∧
       ¬protectedTown contract (covered14 place) (listed51 place) ↔
       contract ∧ (place=ashland ∨ place=duxbury)) ∧
    (protectedTown contract (covered14 place) (listed51 place) →
       protectedTown contract (covered14 place) (named1964 place)) := by
  cases place <;> cases contract <;> decide

abbrev dischargeBar (proceeding proven status reprisal : Bool) :=
  proceeding ∧ proven ∧ (status ∨ reprisal)
--@ 37161 37164 | MBTA解雇申诉在约定程序中优势证据证明禁因或受保护披露报复任一即不得维持，合同条款争议特别程序不吞并申诉 | 固定按§25(ii)(b)启动，受保护披露含合理相信违法，排除其他原因，并非自动复职
theorem dischargeAlternatives (status reprisal : Bool) :
    (dischargeBar true true status reprisal ∧ ¬(status ∧ reprisal) ↔
      status≠reprisal) ∧ ¬dischargeBar true false true true := by
  cases status <;> cases reprisal <;> decide

abbrev safetyStaff (safety neutral procedure : Bool) :=
  safety ∧ neutral ∧ procedure
--@ 37161 36979 | MBTA人员配置涉员工安全时有限开放谈判及约定中立申诉，不能仅凭谈判消去法定员工普通排班上限 | 固定街铁法工时转引覆盖具体工种，双方已订涉安全申诉，非自愿额外班，联邦法另核
theorem workerSafety (work gap : Nat) (safety : Bool) :
    (safetyStaff safety true true ∧ ¬shiftGate work gap ↔
      safety ∧ (10≤work ∨ 12≤work+gap)) ∧ ¬safetyStaff true false true := by
  cases safety <;> simp [safetyStaff,shiftGate] <;> omega

abbrev requestedFees (member requested paid : Bool) :=
  ¬member ∧ requested ∧ ¬paid
abbrev individualGrievance (opportunity consistent : Bool) :=
  opportunity ∧ consistent
--@ 37162 | 非会员主动请求而未付合理费用，代表对该事项后续责任解除，不排除本人申诉；代表获到场机会和调整一致性仍须满足 | 固定谈判单位适格职工、合同事项和已依法要求支付，不推排除一般公平代表义务
theorem individualHearing (paid opportunity : Bool) :
    (requestedFees false true paid ∧ individualGrievance opportunity true ↔ ¬paid ∧ opportunity) ∧
    ¬requestedFees false false false ∧ ¬individualGrievance true false := by
  simp [requestedFees,individualGrievance]

abbrev survivingPay (days : Nat) (written probate designated : Bool) :=
  30<days ∧ ¬written ∧ ¬probate ∧ ¬designated
--@ 37163 | 无遗产书面请求仍须无已知遗嘱检验程序、无指定人且满三十日后才开放配偶或近亲简付 | 适格职工亡故，工资假期待付余额，裁量，days为死亡后日序，不裁判近亲顺序
theorem estateRoute (days : Nat) (notice : Bool) :
    (survivingPay days false notice false ↔ 31≤days ∧ ¬notice) ∧
    ¬survivingPay 60 false false true ∧ ¬survivingPay 60 true false false := by
  cases notice <;> simp [survivingPay] <;> omega

abbrev termsArbitration (days meeting : Nat) (deadlock faithful resident finance : Bool) :=
  days≤45 ∧ meeting≤10 ∧ deadlock ∧ faithful ∧ resident ∧ finance
--@ 37164 37166 37168 | 合同条款争议九十日未合意后，调解任命起四十五日内报告、仲裁通知后十日内开会，僵局与诚意证明及单一仲裁人双资格缺一不可 | 双方选定同一中立人，调解期合理，居住在本州有州和地方财政经验，未用后备名单或申诉路径
theorem neutralSelection (days meeting : Nat) :
    (termsArbitration days meeting true true true true ↔ days≤45 ∧ meeting≤10) ∧
    ¬termsArbitration 40 10 true false true true ∧ ¬termsArbitration 40 10 true true false true ∧
    ¬termsArbitration 40 10 true true true false := by simp [termsArbitration]

abbrev awardRange (lo hi result days : Nat) (cpiConsidered afterTerm : Bool) :=
  lo≤result ∧ result≤hi ∧ days≤30 ∧ cpiConsidered ∧ ¬afterTerm
--@ 37169 37170 37161 | 仲裁工资按议题可取双方最终要约区间内值，须考虑生活成本但不得据此安排期满后调薪；三十日内书面意见独立 | 合法争议、所有其他因素已分析，整数美元，固定按时生效非自动指数条款，无特别授权，不预断实体证据
theorem offerInterval (q : Nat) :
    (awardRange 100 102 q 30 true false ∧ q≠100 ∧ q≠102 ↔ q=101) ∧
    ¬awardRange 100 102 101 31 true false ∧ ¬awardRange 100 102 101 30 true true ∧
    ¬awardRange 100 102 101 30 false false := by simp [awardRange];omega

abbrev emergencyOperation (interrupted injunction danger declared : Bool) (elapsed : Nat) :=
  interrupted ∧ injunction ∧ danger ∧ declared ∧ elapsed<45
--@ 37175 37162 | 无罢工权授予不等于州长接管权，持续停缓运须违反法院命令并危及公共服务，宣告后权力四十五日届满 | 有管辖权命令和法定健康安全福利风险，整日，尚在紧急状态；不判断停工本身是否合法
theorem temporaryControl (days : Nat) :
    (emergencyOperation true true true true days ↔ days≤44) ∧
    ¬emergencyOperation true false true true 1 ∧ ¬emergencyOperation true true false true 2 ∧
    ¬emergencyOperation true true true false 2 := by simp [emergencyOperation];omega

abbrev processMBTA (treasurer present board : Bool) :=
  treasurer ∨ (¬present ∧ board)
abbrev processRegional (admin designated : Bool) := admin ∨ designated
--@ 37155 37213 | 两种机构均负债但财产不受这种执行，送达备选人不同。MBTA司库在场时不能仅靠董事受领，区域机构则可交指定人 | 仅比较法定列举送达方式，不处理豁免或其他诉讼规则
theorem authorityService (present designated : Bool) :
    (processRegional false designated ∧ ¬processMBTA false present true ↔
      designated ∧ present) ∧ processMBTA true true false ∧ processRegional true false := by
  cases present <;> cases designated <;> decide

abbrev version258 (inForce freight : Bool) (incident : Nat) :=
  if inForce ∧ freight then 20090624 else incident
--@ 37188 | 2009年6月24日在效MBTA货运铁路协议按当日258章解释，事故在该日后不改变这一固定版本 | 其余情形输出incident只作假想基准，不断言另案准据版本
theorem frozenInterpretation (incident : Nat) (h : 20090624<incident) :
    version258 true true incident<version258 true false incident ∧
    version258 true true incident=version258 true true 20090624 := by
  simp [version258];omega

abbrev directorShield (management malfeasance : Bool) := management ∧ ¬malfeasance
abbrev propertyLevy (judgment authorityTitle : Bool) := judgment ∧ ¬authorityTitle
--@ 37176 37155 | MBTA管理过失即使有判决也不能由可诉性推出可执行机构财产，董事无失职行为时个人责任受限 | 营运范围、因果及其他要件已足，失职作原词malfeasance输入，例外只移除本节保护
theorem personalDefense (malfeasance : Bool) :
    (directorShield true malfeasance ∧ ¬propertyLevy true true ↔ ¬malfeasance) ∧
    ¬directorShield false false := by simp [directorShield,propertyLevy]

abbrev mbtaRegulator (inArea departmentParty mbtaParty : Bool) :=
  inArea ∧ departmentParty ∧ mbtaParty
abbrev regionalRegulator (inArea massService qualifiedDispute : Bool) :=
  inArea ∧ massService ∧ qualifiedDispute
--@ 37177 37209 | 两章指向原电信能源部门解决区域监管争议，区域章未点明第二方，不能把另一方必须为MBTA移入 | 固定同区实质冲突，161B争议已独立符合该节，未确定机关继受
theorem assignedConflict (mbta qualifyingRegional : Bool) :
    (regionalRegulator true true qualifyingRegional ∧ ¬mbtaRegulator true true mbta ↔
      qualifyingRegional ∧ ¬mbta) ∧ ¬regionalRegulator false true true ∧
      ¬mbtaRegulator true false true := by simp [regionalRegulator,mbtaRegulator]


abbrev regionalNoFare (inForce funded fixed requiredPara : Bool) :=
  inForce ∧ funded ∧ (fixed ∨ requiredPara)
--@ 37226 37228 | 自2025年7月1日起有相应拨款时，区域机构定班固定线路或法定无障碍辅助服务任一即触发不得收费，一般票价变更获批也不覆盖这一禁令 | c.161B机构，requiredPara仅指42 USC 12143要求的互补服务，拨款与法定资格外给，未触发不推可收费
theorem accessibleTrip (inForce funded fixed requiredPara : Bool) :
    (regionalNoFare inForce funded fixed requiredPara ∧
      ¬(inForce ∧ funded ∧ fixed ∧ requiredPara) ↔
      inForce ∧ funded ∧ fixed≠requiredPara) ∧
    regionalNoFare true true false true ∧ regionalNoFare true true true false ∧
    ¬regionalNoFare true false true true := by
  cases inForce <;> cases funded <;> cases fixed <;> cases requiredPara <;> decide

abbrev regionalPrice (advisory funded fixed requiredPara : Bool) (newFare : Nat) :=
  advisory ∧ (regionalNoFare true funded fixed requiredPara → newFare=0)
--@ 37226 37228 | 变更票价的顾问会批准不能使有拨款的法定接驳服务变正价；客流数据报告另无该拨款前提 | 只测试一般核准与新增禁收费相交，不裁定落实零价本身还需何手续，报送格式已规定
theorem noFareOverride (fare : Nat) :
    (regionalPrice true true false true fare ↔ fare=0) ∧
    ¬regionalPrice false false false false fare ∧
    ¬(regionalNoFare true false true true) := by simp [regionalPrice,regionalNoFare]

abbrev discountStatus (age : Nat) (resident disabled school : Bool) :=
  school ∨ (5≤age ∧ age≤11) ∨ (resident ∧ (65≤age ∨ disabled))
abbrev discounted (cash reduced : Nat) (freeTransfer : Bool) :=
  2*reduced≤cash ∧ freeTransfer
--@ 37189 | MBTA 5至11岁儿童无需依赖残障居民身份，12岁或以上仍可走其他分支。半价上限与免费换乘均要满足 | 具体票价用美分，校生支限定法定学校及家校行程，仅核§5(e)，未推最低票价
theorem mbtaDiscount (cash : Nat) :
    discountStatus 11 false false false ∧ ¬discountStatus 12 false false false ∧
    discountStatus 12 true true false ∧ discountStatus 65 true false false ∧
    ¬discountStatus 65 false false false ∧ discountStatus 15 false false true ∧
    discounted (2*cash+1) cash true ∧ ¬discounted (2*cash+1) (cash+1) true ∧
    ¬discounted (2*cash+1) cash false := by simp [discountStatus,discounted];omega

--@ 37226 37189 | 同为适格残障居民，MBTA半价上限不能代替区域机构有拨款的法定接驳零价 | 比较两机关独立服务，成人现金二百四十分，免费换乘，核上限而非实际定价
theorem distinctAuthorities (fare : Nat) :
    (discounted 240 fare true ∧ ¬regionalPrice true true false true fare ↔
      1≤fare ∧ fare≤120) := by simp [discounted,regionalPrice,regionalNoFare];omega

abbrev fareData (available warrant exigent impracticable : Bool) :=
  available ∧ (warrant ∨ (exigent ∧ impracticable))
--@ 37189 | MBTA票务个人数据警务调取，法官签署相当理由令状和紧急至不切实际取得令状是替代条件，紧急性单独不足 | 仅本机构警察代表，适用程序在位，不等于实际交付或一般公共记录公开
theorem farePrivacy (warrant urgent hard : Bool) :
    (fareData true warrant urgent hard ∧ ¬fareData true false urgent hard ↔
      warrant ∧ (¬urgent ∨ ¬hard)) ∧ ¬fareData false true true true := by
  cases warrant <;> cases urgent <;> cases hard <;> decide

abbrev displayHonor (led decal similar approved : Bool) :=
  led ∨ decal ∨ (similar ∧ approved)
--@ 37191 | MBTA公交纪念Rosa Parks贡献，左前窗显示和贴标均可；类似方式须机构认可 | 规定纪念内容无误，显示器为LED，限MBTA运营公交
theorem civilDisplay (approved : Bool) :
    displayHonor true false false false ∧ displayHonor false true false false ∧
    (displayHonor false false true approved ↔ approved) ∧ ¬displayHonor false false false true := by
  simp [displayHonor]

abbrev localBus (fiftyOne otherServed licensed : Bool) := (fiftyOne ∨ otherServed) ∧ licensed
--@ 37186 37141 37187 | Ashland属其他服务地，Bedford属五十一，两者均可与有权运营者订本地公交，通知MBTA不转移服务或区域机构控制权 | 只论本节，Boston不在两组，不排他项授权，时刻线路非本段安全事项
theorem localCarrier (licensed : Bool) :
    (localBus false true licensed ↔ localBus true false licensed) ∧
    ¬localBus false false true ∧ ¬localBus true true false := by simp [localBus]

abbrev firstAuthority (included fixedBus : Bool) (gap : Nat) :=
  ¬(included ∧ fixedBus) ∧ gap≤1
--@ 37222 | 一般加入区域机构可隔一市镇，但MBTA范围且经营固定巴士除外；已在一个机构再加另一个要求直接接邻 | 地方和相应顾问会核准齐，gap为中间市镇最小数，额外加入按末句特别路径单审
theorem twoAuthorities (gap : Nat) :
    (firstAuthority true false gap ∧ gap≠0 ↔ gap=1) ∧
    ¬firstAuthority true true 0 ∧ firstAuthority false true 0 := by
  simp [firstAuthority];omega

abbrev formRegional (support municipalities notice : Nat) (sent : Bool) :=
  20≤support ∧ 9<2*municipalities ∧ 14≤notice ∧ sent
--@ 37213 37207 37223 | 东南列举区域九市镇，召集有顾问票二成与通知提前两周，成立须至少五地同意并书告州长，通知前不得任主管 | 按本节初列两市七镇，support为百分数，未加入者后续另核，§3自行组建另审
theorem regionalThreshold (yes : Nat) :
    (formRegional 20 yes 14 true ↔ yes≥5) ∧
    ¬formRegional 19 9 21 true ∧ ¬formRegional 70 9 13 true ∧
    ¬formRegional 50 9 14 false := by simp [formRegional];omega

abbrev rankedAdvisory (first : Bool) (population assessments : Nat) :=
  100+15*(if first then population else assessments)
--@ 37224 | 十地各一票加十五票按比重分配，首次按人口、后按最近分摊；两地人口与分摊比逆序使相对票重反转 | 百分数输入，权重按百分之一票计，不将另两位代表折进地方加权分母
theorem municipalVotes (a b : Nat) :
    (rankedAdvisory true 20 5>rankedAdvisory true 5 20 ∧
      rankedAdvisory false 20 5<rankedAdvisory false 5 20) ∧
    (rankedAdvisory false 0 a>rankedAdvisory false 0 b ↔ b<a) := by
  simp [rankedAdvisory]

abbrev seatsRegional (cityD cityR choices : Nat) := cityD≠cityR ∧ 5≤choices
--@ 37224 | 残障通勤代表与一般乘客代表须由不同市镇任命，两地投影各自均可任但同地组合全被排除，提名名单还须至少五人 | 两地均处可轮任首轮，适格残障照护人居民及工会名单乘客，全为一年投票成员，比较分配可行性
theorem inclusiveSeats (d : Nat) (h : d≤1) :
    (∃ r : Nat, r≤1 ∧ seatsRegional d r 5) ∧
    (∃ r : Nat, r≤1 ∧ seatsRegional r d 5) ∧
    ¬seatsRegional d d 5 ∧ ¬seatsRegional 0 1 4 := by
  exact ⟨⟨1-d,by omega,by unfold seatsRegional;omega⟩,
    ⟨1-d,by omega,by unfold seatsRegional;omega⟩,by simp [seatsRegional],by decide⟩

abbrev staffingOffice (elected meetingOnly : Bool) := ¬elected ∨ meetingOnly
abbrev councilMeeting (q1 q2 q3 q4 : Nat) := 0<q1 ∧ 0<q2 ∧ 0<q3 ∧ 0<q4
--@ 37223 37225 37221 | 区域主管与行政人员辖区民选职务均保留镇民会议成员例外；主管参加协调会每季至少一次，全年四次不充分 | §14已设机构，协调会无特别召集要求
theorem managerSeat (meeting : Bool) :
    (staffingOffice true meeting ↔ meeting) ∧ staffingOffice false false ∧
    ¬councilMeeting 2 1 1 0 ∧ councilMeeting 1 1 1 1 := by simp [staffingOffice,councilMeeting]

abbrev renewalRule (months : Nat) (renews cancellable : Bool) :=
  months≤12 ∨ renews ∨ cancellable
--@ 37219 37225 37228 37218 | 区域机构提供服务依合同而非本章直接运营授权，多年承运补贴若逐年续期或可依法逐年取消才过一年约束；准用街铁工时不授直接运营权 | 限§6(f)合同，取消须正当理由或拨款不足；仅测试假定落入§103的员工，无推外包职工当然适用
theorem serviceContract (months : Nat) :
    (renewalRule months false true ∧ ¬renewalRule months false false ↔ 13≤months) ∧
    renewalRule 60 true false ∧ ¬shiftGate 10 0 := by simp [renewalRule,shiftGate];omega

abbrev extraordinary (balance annual : Nat) :=
  100*annual≤3*10000 ∧ 100*(balance+annual)≤20*10000
--@ 37225 37202 37220 | 异常费账户与区域稳定基金分开，前者上年度地方分摊一万、结转一千八时最多再缴二百，缴款计入当期费用；后者上限基数是全体收入 | 前者期间无支出，稳定基金取全体总收入二十万，支用须拨款，不能预设提款
theorem distinctReserves (annual : Nat) :
    (extraordinary 1800 annual ↔ annual≤200) ∧
    (100*30000≤15*200000 ∧ ¬100*30001≤15*(200000:Nat)) ∧
    (10000<9900+annual ↔ 101≤annual) := by
  unfold extraordinary;omega

--@ 37192 36719 | MBTA名下土地在持有期内不累积时效权益，不依赖铁路在用状态，普铁穿越禁止另有在用门槛 | 无历史既存穿越权，仅量化被排除的持有期间，不推其他期间取得
theorem timeExcluded (held before later : Nat) :
    before+held+later-held=before+later ∧ ¬barredWay false false := by
  refine ⟨by omega,by decide⟩

abbrev auctionRoute (cash perishable costly : Bool) (months : Nat) :=
  ¬cash ∧ (6≤months ∨ perishable ∨ costly)
--@ 37194 | MBTA拾遗一般待满六月，易腐或保管费较高可提前，现金排除；出售后二年内证明所有权可领净款 | 无及时认领，非证物，通知满足各支，排除其他贬值分支，金额美元
theorem lostProperty (months : Nat) :
    (auctionRoute false true false months ∧ ¬auctionRoute false false false months ↔ months<6) ∧
    ¬auctionRoute true true true 7 ∧ auctionRoute false false true 2 ∧
    (24≤(24:Nat) ∧ 100-15=85) := by simp [auctionRoute]


abbrev federalNotice (days : Nat) (governor senate house : Bool) :=
  days≤30 ∧ governor ∧ senate ∧ house
--@ 37142 37216 37236 | 联邦资助另需州机关行动时两类运输机构均须配合，MBTA另有不一致通知三十日和州法限制，不能直接复制铁路援助的有限优先路径 | 固定联邦已通知存在潜在阻断，MBTA配合以不抵触州法为限，铁路按必要且宪法许可
theorem fundingConflict (days : Nat) (lawful : Bool) :
    (federalNotice days true true true ∧ ¬lawful ↔ days≤30 ∧ ¬lawful) ∧
    ¬federalNotice 30 true true false ∧ ¬federalNotice 30 false true true := by
  simp [federalNotice]

--@ 37143 37156 | 初步预算最迟5月15日通过，非运输收入报告须再前移30日，6月15日最终提交不能作起点 | 4月1日为日序1，初稿通过与报告恰隔30日，最终送顾问会
theorem preliminaryBudget (report draft : Nat) (lead : draft=report+30) :
    (draft≤45 ↔ report≤15) ∧ (report+30≤76 ∧ 15<report ↔ 16≤report ∧ report≤46) := by omega

abbrev bondNote (months renewal : Nat) := months+renewal≤36
--@ 37151 37215 37145 | 两类机构债券预期票据三年从原贷算，续发不重置；MBTA临时缺现票据则到下一年年末 | 同年12月31日发行，按周年整月，临时票据已咨询并有信托，预期票据用途额合法
theorem originalMaturity (renewal : Nat) :
    (bondNote 24 renewal ↔ renewal≤12) ∧
    (bondNote 12 renewal ∧ ¬12+renewal≤12 ↔ 1≤renewal ∧ renewal≤24) := by unfold bondNote;omega

abbrev trustFit (mbta powersHere powersAway mortgage : Bool) :=
  (powersHere ∨ (mbta ∧ powersAway)) ∧ ¬mortgage
--@ 37148 37211 37145 | MBTA债券信托可用外州信托权，区域债券和MBTA临时票据列明州内信托权，债券质押收入不等于可抵押财产 | 章内债券信托为可选，临时票据须信托，固定适格银行仅有州外权限，财产禁令只验两债券条
theorem indenture (mortgage : Bool) :
    (trustFit true false true mortgage ∧ ¬trustFit false false true mortgage ↔
      ¬mortgage) ∧ ¬trustFit true true true true ∧ trustFit false true false false := by
  simp [trustFit]

abbrev legalInvestment (mbta bond analogous : Bool) := (mbta ∨ bond) ∧ analogous
abbrev judicialBond (holder trustee restricted : Bool) := (holder ∨ trustee) ∧ ¬restricted
--@ 37149 37212 37150 37214 | MBTA可投证券明列票据而区域条列债券；两章债权执行均受发行决议与信托限制，适投不保证救济无条件 | 主体有权投资类似证券，票据只比较列举，不排其他授权，执行仅检债券持有人及受托人路径
theorem securityHolder (restricted : Bool) :
    legalInvestment true false true ∧ ¬legalInvestment false false true ∧
    legalInvestment false true true ∧
    (judicialBond true false restricted ↔ ¬restricted) ∧ ¬judicialBond false true true := by
  simp [legalInvestment,judicialBond]

abbrev supportBond (first last : Nat) := first≤10 ∧ first≤last ∧ last≤40
--@ 37147 37210 37217 | 一般债券两章均限四十年，有州合同援助的区域债券另须十年内开始序列偿付 | 以发行日为起点，年度期次，仅正期间，已满足本金摊还形态、优先批准及其他限额
theorem serialObligation (first last : Nat) (ordered : first≤last) :
    (last≤40 ∧ ¬supportBond first last ↔ 11≤first ∧ last≤40) := by unfold supportBond;omega

abbrev bondPool (existing a b : Nat) := existing+a+b≤20
--@ 37210 | 区域机构债券两千万是全部机构合并上界。既有一千八百万，两家分别都可增加两百万却不能同时全增 | 百万美元，限本节发行，主管分配批准、配套项目和其他条件已足，比较总额约束的投影
theorem sharedBorrowing (n : Nat) :
    ((∃ other : Nat, bondPool 18 n other) ↔ n≤2) ∧
    ((∃ other : Nat, bondPool 18 other n) ↔ n≤2) ∧ ¬bondPool 18 2 2 := by
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,by decide⟩
  · rintro ⟨other, bound⟩;unfold bondPool at bound;omega
  · intro h;exact ⟨0,by unfold bondPool;omega⟩
  · rintro ⟨other, bound⟩;unfold bondPool at bound;omega
  · intro h;exact ⟨0,by unfold bondPool;omega⟩

abbrev unitLease (years rent obligations : Nat) (annual : Bool) :=
  years≤40 ∧ obligations≤rent ∧ annual
--@ 37227 37219 | 独立自偿单元由承租方运营，四十年租约仍须每财年至少一次解除权及足额租金，不能以融资需要推区域机构自行运营授权 | 限单元租约条款，不以§7对§19的不明转引推断债券发行
theorem separateUnit (annual : Bool) :
    (unitLease 40 100 100 annual ↔ annual) ∧ ¬unitLease 41 100 100 true ∧
    ¬unitLease 30 99 100 true := by simp [unitLease]

abbrev legacyCredit (date funds service : Nat) (guarantee : Bool) :=
  date<20000701 ∧ funds<service ∧ guarantee
--@ 37152 | MBTA旧支持须2000年7月1日前、指定收入不足及州信用等原有条件，支持为五年内偿还无息贷款 | 仅第一句适格融资，日期按年月日八位自然数，排除后列特别授权
theorem priorSupport (funds : Nat) :
    (legacyCredit 20000630 funds 500 true ↔ funds≤499) ∧
    ¬legacyCredit 20000701 0 500 true ∧ ¬legacyCredit 19990101 0 500 false := by
  simp [legacyCredit];omega

abbrev fareSurplus (gross reserves missing : Nat) := gross-reserves-missing
--@ 37153 37157 | MBTA年结余先补债储再补稳定基金至上年收入百分之五，剩余对半分票价基金及资本或清债 | 收入一万，原稳定金三百，债储缺百，固定恰补足和余款偶数；票价基金须五财年内用
theorem priorityFunding (n : Nat) :
    fareSurplus (300+2*n) 100 (500-300)=2*n ∧
    (300+2*n)-100-200-n=n ∧ (5*10000=100*500) := by unfold fareSurplus;omega

abbrev drawEstimate (fareFund stabilization : Bool) := fareFund ∧ ¬stabilization
--@ 37153 37156 37220 | MBTA编预算可预设票价基金提款，不可预设稳定基金，区域机构也不得预设其稳定基金提款 | 只查预算假设，非实际提款，已核两基金资金来源，未审其他平衡要求
theorem fundAssumption (ordinary regional : Bool) :
    (drawEstimate true ordinary ∧ ¬regional ↔ ¬ordinary ∧ ¬regional) ∧
    ¬drawEstimate true true := by simp [drawEstimate]

abbrev competitionClaim (similar harm : Bool) (months report reply : Nat) :=
  ¬similar ∧ harm ∧ months≤6 ∧ report≤120 ∧ reply≤90
--@ 37158 37147 | 新线路重大竞争损害的六个月申报、受件一百二十日出报告和收报告九十日答复独立，协议或裁决救济可列债券用途 | 私营线路先在，非实质相似旧业务，有实际救济提案，报告及答复为各自起算日历天
theorem competingRoute (report reply : Nat) (elapsed : report+reply=210) :
    (competitionClaim false true 6 report reply ↔ report=120) ∧
    ¬competitionClaim true true 6 120 90 ∧ ¬competitionClaim false true 7 120 90 := by
  simp [competitionClaim];omega

--@ 37159 37205 | MBTA常规二年审计和区域机构每三年审计在共同起点六年内只在第六年重合；区域章末句仍称biennial | 无额外必要审计，假设两者周期到期才审；未从抄送对象文字另造二年频率
theorem auditCalendar (y : Nat) (h : 1≤y ∧ y≤6) :
    (y%2=0 ∧ y%3=0 ↔ y=6) := by omega

abbrev taxMode (regularArea mbta regional : Bool) (tax relief : Nat) :=
  if mbta ∨ regional then 0 else if regularArea then tax-relief else tax
--@ 37160 37206 37041 | MBTA和区域机构明列免税，普通运输区财产保留私营同等税制及地方减免 | 固定自有不动产同额评税，运输区仅部分减免，无其他免税法
theorem districtTax (assessed abated : Nat) (h : abated<assessed) :
    0<taxMode true false false assessed abated ∧
    taxMode false true false assessed abated=0 ∧ taxMode false false true assessed abated=0 := by
  simp [taxMode];omega

abbrev regionalNet (receipts current : Nat) := current-receipts
--@ 37202 37203 37215 | 六月底区域服务净成本不计债券资金开支，另资支付预期票据计入，后来由续票融资要对应抵销 | 其他支出收入均合格，固定先垫后全额回补，未就跨年度抵销次序作解释
theorem regionalOffset (receipts current advance : Nat) (h : receipts≤current) :
    regionalNet receipts (current+advance)=regionalNet receipts current+advance ∧
    regionalNet receipts (current+advance)-advance=regionalNet receipts current := by
  unfold regionalNet;omega

abbrev capeShare (secretary board : Bool) := secretary ∧ board
--@ 37229 37230 37217 | 非Cape Cod按线路损失比例分担，州合同援助覆盖半额时不入市镇评摊；Cape Cod客里与次数公式另需双批 | 固定一般路径，无另行选择，两地损失2比1，净额600，合同已生效，不推Cape Cod必分摊
theorem capeAssessment (secretary board : Bool) :
    (capeShare secretary board ↔ ¬(¬secretary ∨ ¬board)) ∧
    (2*300=600 ∧ 3*200=2*300 ∧ 3*100=300 ∧ 200+100=300) := by
  cases secretary <;> cases board <;> decide


abbrev commonGroup (bidders : Nat) (comparable elected : Bool) :=
  3≤bidders ∧ comparable ∧ elected
--@ 37171 37172 | 雇员递延与个人退休账户共同招标豁免都可用三名公共司库联合采购，后者另需本人授权支付 | 同款经竞争计划，类比招标标准合法；递延由司库选择，排除另有州计划路径，不涉及税额
theorem deferredProduct (n : Nat) (employee : Bool) :
    (commonGroup n true true ∧ ¬commonGroup n true employee ↔
      3≤n ∧ ¬employee) ∧ ¬commonGroup 3 false true := by
  cases employee <;> simp [commonGroup]

abbrev premiumBound (age pct state : Nat) := age<65 → state≤pct
--@ 37173 | 在职集体协议期间沿首月比例，退休未满65岁才受本条当前州退休分担下限，不能永远沿用原比例 | 固定原职工分担20%，州退休人员分担25%为假设，退休后按本节第二规则单审
theorem retireePremium (age : Nat) :
    (¬premiumBound age 20 25 ↔ age≤64) ∧ premiumBound 64 25 25 ∧ premiumBound 65 20 25 := by
  simp [premiumBound];omega

abbrev retirementCheck (pension benefit annuity : Nat) :=
  pension-benefit+benefit+annuity
--@ 37174 | 同伤工伤给付抵退休金，折同一期后两项合计取较大值；个人累计扣款年金不抵 | 仅列明152章给付，固定退休生效后期间，不含之前部分和迟延清算
theorem compensationOffset (pension benefit annuity : Nat) :
    retirementCheck pension benefit annuity=max pension benefit+annuity ∧
    (pension-benefit=0 ↔ pension≤benefit) := by unfold retirementCheck;omega

abbrev mbtaAction (present yes : Nat) :=
  5≤present ∧ present≤9 ∧ present<2*yes ∧ yes≤present
--@ 37167 37197 | 九人MBTA董事会会议须五人法定出席和在场多数，同为三赞成五出席可过而六出席不同 | 正式召集、常规行动，交通厅长一席、波士顿一席、顾问会一席、州长六席；不计会外书面行动
theorem mbtaBoard (n : Nat) :
    (mbtaAction n 3 ↔ n=5) ∧ mbtaAction 9 5 ∧ ¬mbtaAction 4 4 := by unfold mbtaAction;omega

abbrev rider (resides usesLocal usesExpress : Bool) := resides ∧ (usesLocal ∨ usesExpress)
--@ 37141 37197 37198 | 顾问会指定代理与州长指定环境正义席均需辖区居民实际使用服务，后者另具环境正义人口居住条件 | 已满足评摊代表书面备案等条件，EJ依c.30单独认定，本地或快捷含通勤铁路
theorem riderRoles (resident express justice : Bool) :
    (rider resident false express ∧ ¬(rider resident false express ∧ justice) ↔
      resident ∧ express ∧ ¬justice) ∧ rider true true false := by
  cases resident <;> cases express <;> cases justice <;> decide

abbrev memberPetition (vote : Bool) (signers days : Nat) :=
  vote ∨ (1000≤20*signers ∧ 90≤days)
--@ 37195 | 单地加入MBTA，地方议决与百分之五签名提前九十日为替代入票路径，投票还需过半；未加入地区服务有2000年7月1日保留 | 一千登记选民，签名认证，有效票百张，通知后下一年元旦生效，例外只排本节禁令
theorem districtBallot (signers days : Nat) :
    (memberPetition false signers days ↔ 50≤signers ∧ 90≤days) ∧
    memberPetition true 0 0 ∧ ¬(100<2*(50:Nat)) := by simp [memberPetition];omega

abbrev authoritySupport (base assessments : Nat) := base+assessments
--@ 37199 37201 37141 | 同人口时Boston、Bedford、Ashland基础评摊权重18比3比1，地区机构抵扣再分给十四与五十一两组，不应减少全体评摊入账 | 用单位权数表示三地基础分子，不是所有成员；区域抵扣c上限为原分摊，完整再摊，不含残障接驳抵扣；不靠基金名称差异下结论
theorem reassessment (base total credit : Nat) (h : credit≤total) :
    (18=6*(3:Nat) ∧ 3=3*(1:Nat)) ∧
    authoritySupport base (total-credit+credit)=authoritySupport base total := by
  unfold authoritySupport;omega

abbrev accessibleCredit (supplied eligible : Bool) (spending assessment : Nat) :=
  if ¬supplied ∧ eligible then min (spending/2) assessment else 0
--@ 37201 | 未获MBTA残障接驳服务地区按上一财年本地适格支出半额抵评摊，恰二倍达到上限 | 适格须法定障碍致需他人协助，不以单需升降器操作员为足；支出取偶数，无区域机构其他抵扣
theorem paratransitCap (half assessment : Nat) :
    (accessibleCredit false true (2*half) assessment=assessment ↔ assessment≤half) ∧
    accessibleCredit true true (2*half) assessment=0 ∧
    accessibleCredit false false (2*half) assessment=0 := by
  simp [accessibleCredit];omega

abbrev fixedUnit (fixedRoute : Bool) (years rent debt : Nat) :=
  fixedRoute ∧ years≤40 ∧ debt≤rent
--@ 37178 37227 | MBTA自偿单元须指定终点固定路线，两机构租约均限四十年且租额够偿债 | 各自其他条件已满足，区域机构年度取消权已保留，不推后者可不定线
theorem unitsCompared (debt rent years : Nat) :
    (fixedUnit true years rent debt ↔ unitLease years rent debt true) ∧
    ¬fixedUnit false 40 500 500 := by simp [fixedUnit,unitLease]

abbrev electricFactors (price reliable environment obligations : Bool) :=
  price ∧ reliable ∧ environment ∧ obligations
--@ 37179 37180 | MBTA购电须考量价格、可靠连续与稳价、环境且履行现约；适用公用事业身份限购电及入电力池，非转售授权 | 固定合格公私供电人，考量不等于各项最优，无其他转售授权
theorem powerCost (reliable env : Bool) :
    (electricFactors true reliable env true ↔ reliable ∧ env) ∧
    ¬electricFactors true true true false := by simp [electricFactors]

--@ 37181 | 无法现场交付时寄送五日不计星期日和法定假日，出庭通知二十一日按违法日起，寄件不重置 | c.272 §43A适格，按日序，末日开放，排除日取去重并集，未叠加一般展期
theorem noticeHoliday (mailed skipped : Nat) (ok : skipped≤mailed) :
    (mailed-skipped≤5 ∧ 5<mailed ↔ 6≤mailed ∧ mailed≤5+skipped) ∧
    ((22:Nat)>21 ∧ 7-2≤5) ∧ (mailed-skipped+skipped=mailed) := by omega

abbrev trackCover (tourist named additional : Bool) (perEvent annual : Nat) :=
  ¬tourist ∧ (named ∨ additional) ∧ perEvent=75 ∧ annual=75
--@ 37182 | 客货共廊协议铁路可列附加被保险人；单次与年度累计各七千五百万，两次各四千万即超过年度额 | 单位百万美元，普通铁路非旅游铁路，机构已为记名人，期间标的及事故均适格，仅论保额不判最终责任
theorem commonCorridor (first second : Nat) (a : first≤75) (b : second≤75) :
    trackCover false false true 75 75 ∧ ¬trackCover false true false 75 70 ∧
    ¬trackCover true true false 75 75 ∧ 75<40+(40:Nat) ∧
    (75<first+second ↔ 75-first<second) ∧ first+second≤150 := by
  simp [trackCover];omega

abbrev surveyEntry (days : Nat) (registered certified building : Bool) :=
  30≤days ∧ (registered ∨ certified) ∧ ¬building
--@ 37183 | 提前三十日挂号或认证信可入铁路土地勘查，建筑物除外，入地非侵入不免致损返还 | MBTA认定必要、职员获授权，复原以可能为限，未估损害
theorem surveyNotice (days : Nat) (building : Bool) :
    (surveyEntry days false true building ↔ 30≤days ∧ ¬building) ∧
    surveyEntry 30 true false false ∧ ¬surveyEntry 30 false false false := by simp [surveyEntry]

abbrev resalePass (bank creditUnion contract authorized : Bool) :=
  (bank ∨ creditUnion) ∧ contract ∧ authorized
--@ 37184 | 法定银行或信用社协议销售预付月票，合同不能替代票本身的核准 | 仅本节指定两机构和对应设施，银行及信用社定义作输入
theorem passSale (contract authorized : Bool) :
    (resalePass true false contract authorized ↔ resalePass false true contract authorized) ∧
    ¬resalePass false true true false ∧ ¬resalePass true false false true := by simp [resalePass]

abbrev localRevenue (issuedByTown : Bool) (fee : Nat) :=
  if issuedByTown then fee else fee/2
--@ 37185 | 标示公交站停车罚单，市镇开具全留、MBTA开具各半，但同车二十四小时内不能双开 | 单一地点同一车辆，时距小于二十四小时，偶数金额，不处理边界时刻与拖车
theorem busCitations (half count : Nat) :
    localRevenue true (2*half)=2*localRevenue false (2*half) ∧
    (1+count≤1 ↔ count=0) := by simp [localRevenue];omega


abbrev verificationGate (fare service : Nat) (hear review impact filing : Bool) :=
  ((10≤fare ∨ 10≤service) → hear ∧ review) ∧ (10≤fare → impact) ∧ (10≤service → filing)
--@ 37189 37198 | 全系统涨价与减服务同达百分之十时，听审和顾问会审查齐备仍分别需环境认定与启动审查文书 | 整数百分数，仅检§5(d)前置动作，不推低于门槛即可涨价，不视顾问审查为批准或覆盖其他上限
theorem systemChanges (fare service : Nat) :
    (verificationGate fare service true true true false ∧
      ¬verificationGate fare service true true false true ↔
      10≤fare ∧ service<10) ∧ ¬verificationGate 10 10 true false true true := by
  simp [verificationGate];omega

abbrev freezeCash (issued revoked : Nat) := issued-revoked
--@ 37185 | 经同一贴示站点取得的一笔罚款由MBTA开具时正好平分，市镇独开时机构无分成，地方与机构合计不变 | 固定偶数美分，合法单一罚单，扣除撤销后实收；不把两种备选相加
theorem parkingAllocation (n : Nat) :
    localRevenue false (2*n)+freezeCash (2*n) (localRevenue false (2*n))=
      localRevenue true (2*n) ∧
    freezeCash (2*n) (localRevenue true (2*n))=0 := by
  simp [localRevenue,freezeCash];omega

abbrev quorumVotes (count : Nat) := count/2+1
--@ 37197 37167 | 董事会五到九人出席时，每由奇数增至紧接的偶数，最低赞成数恰增一；偶至奇不变 | 普通会议，按实际在场，防止把足额出席五人票数移植到所有场景
theorem changingMajority (n : Nat) (h : 5≤n ∧ n≤9) :
    (mbtaAction n (quorumVotes n) ∧ ¬mbtaAction n (quorumVotes n-1)) ∧
    (quorumVotes (n+1)=quorumVotes n+1 ↔ n%2=1) := by
  unfold mbtaAction quorumVotes;omega


end MA.Transit58.Transit
#print axioms MA.Transit58.Transit.combinedLine
#print axioms MA.Transit58.Transit.dutyAndRest
#print axioms MA.Transit58.Transit.splitShift
#print axioms MA.Transit58.Transit.projectedShift
#print axioms MA.Transit58.Transit.compelledExtra
#print axioms MA.Transit58.Transit.restDeferral
#print axioms MA.Transit58.Transit.signals
#print axioms MA.Transit58.Transit.reliefCrew
#print axioms MA.Transit58.Transit.uniformCounts
#print axioms MA.Transit58.Transit.multipleDays
#print axioms MA.Transit58.Transit.railWater
#print axioms MA.Transit58.Transit.accommodations
#print axioms MA.Transit58.Transit.twoTowns
#print axioms MA.Transit58.Transit.platformRisk
#print axioms MA.Transit58.Transit.schoolTicket
#print axioms MA.Transit58.Transit.changedService
#print axioms MA.Transit58.Transit.transferTicket
#print axioms MA.Transit58.Transit.gateAttempt
#print axioms MA.Transit58.Transit.resaleExclusion
#print axioms MA.Transit58.Transit.excessAndCoupon
#print axioms MA.Transit58.Transit.threeCoupons
#print axioms MA.Transit58.Transit.commuterPlan
#print axioms MA.Transit58.Transit.bidirectional
#print axioms MA.Transit58.Transit.weekWindows
#print axioms MA.Transit58.Transit.fridayStorage
#print axioms MA.Transit58.Transit.cycleFare
#print axioms MA.Transit58.Transit.formerPass
#print axioms MA.Transit58.Transit.officerPass
#print axioms MA.Transit58.Transit.postalClock
#print axioms MA.Transit58.Transit.shipping
#print axioms MA.Transit58.Transit.expressEntrant
#print axioms MA.Transit58.Transit.depotParity
#print axioms MA.Transit58.Transit.terminalCharges
#print axioms MA.Transit58.Transit.lookbackRange
#print axioms MA.Transit58.Transit.portCeiling
#print axioms MA.Transit58.Transit.milkCompatibility
#print axioms MA.Transit58.Transit.milkConstraint
#print axioms MA.Transit58.Transit.milkRefusal
#print axioms MA.Transit58.Transit.drawControl
#print axioms MA.Transit58.Transit.hiddenBarrier
#print axioms MA.Transit58.Transit.singleStop
#print axioms MA.Transit58.Transit.inactiveDraw
#print axioms MA.Transit58.Transit.serviceCuts
#print axioms MA.Transit58.Transit.stationNotice
#print axioms MA.Transit58.Transit.useAward
#print axioms MA.Transit58.Transit.switchingYard
#print axioms MA.Transit58.Transit.curveYard
#print axioms MA.Transit58.Transit.overheadRules
#print axioms MA.Transit58.Transit.signalPaths
#print axioms MA.Transit58.Transit.whistleOrder
#print axioms MA.Transit58.Transit.crossingLiability
#print axioms MA.Transit58.Transit.elevatedWarning
#print axioms MA.Transit58.Transit.twoWarnings
#print axioms MA.Transit58.Transit.warningDelay
#print axioms MA.Transit58.Transit.replacementCost
#print axioms MA.Transit58.Transit.crossingOrder
#print axioms MA.Transit58.Transit.unresolvedBoundary
#print axioms MA.Transit58.Transit.freightCrossing
#print axioms MA.Transit58.Transit.standingWood
#print axioms MA.Transit58.Transit.guardOrder
#print axioms MA.Transit58.Transit.consist
#print axioms MA.Transit58.Transit.oddCoach
#print axioms MA.Transit58.Transit.emergencyBrake
#print axioms MA.Transit58.Transit.flatCar
#print axioms MA.Transit58.Transit.bars
#print axioms MA.Transit58.Transit.toolKit
#print axioms MA.Transit58.Transit.lightRange
#print axioms MA.Transit58.Transit.emergencyWindows
#print axioms MA.Transit58.Transit.winterEnergy
#print axioms MA.Transit58.Transit.staffedPlatform
#print axioms MA.Transit58.Transit.privateEngine
#print axioms MA.Transit58.Transit.experimentsAndValves
#print axioms MA.Transit58.Transit.experimentRun
#print axioms MA.Transit58.Transit.streetPower
#print axioms MA.Transit58.Transit.privateWire
#print axioms MA.Transit58.Transit.interchangePower
#print axioms MA.Transit58.Transit.streetMaintenance
#print axioms MA.Transit58.Transit.opening
#print axioms MA.Transit58.Transit.changedName
#print axioms MA.Transit58.Transit.substitutionMotion
#print axioms MA.Transit58.Transit.trailLand
#print axioms MA.Transit58.Transit.stationLimit
#print axioms MA.Transit58.Transit.rideExpenses
#print axioms MA.Transit58.Transit.stockCrossing
#print axioms MA.Transit58.Transit.interference
#print axioms MA.Transit58.Transit.specialRail
#print axioms MA.Transit58.Transit.costRecovery
#print axioms MA.Transit58.Transit.fireBranches
#print axioms MA.Transit58.Transit.cleanup
#print axioms MA.Transit58.Transit.dualNotice
#print axioms MA.Transit58.Transit.railFire
#print axioms MA.Transit58.Transit.threeDeadlines
#print axioms MA.Transit58.Transit.leaseReports
#print axioms MA.Transit58.Transit.agencySilence
#print axioms MA.Transit58.Transit.childVendor
#print axioms MA.Transit58.Transit.companySize
#print axioms MA.Transit58.Transit.gaugeFloor
#print axioms MA.Transit58.Transit.trolleyBreak
#print axioms MA.Transit58.Transit.publishAndFile
#print axioms MA.Transit58.Transit.exhibitMap
#print axioms MA.Transit58.Transit.routeAuthority
#print axioms MA.Transit58.Transit.electricWindow
#print axioms MA.Transit58.Transit.electricAssent
#print axioms MA.Transit58.Transit.subscription
#print axioms MA.Transit58.Transit.openRail
#print axioms MA.Transit58.Transit.streetCharter
#print axioms MA.Transit58.Transit.trolleyObjection
#print axioms MA.Transit58.Transit.trolleyConsent
#print axioms MA.Transit58.Transit.powerApproval
#print axioms MA.Transit58.Transit.suretyRelief
#print axioms MA.Transit58.Transit.firstMeeting
#print axioms MA.Transit58.Transit.boardQualification
#print axioms MA.Transit58.Transit.recordHandOff
#print axioms MA.Transit58.Transit.callNotQuorum
#print axioms MA.Transit58.Transit.proxyLife
#print axioms MA.Transit58.Transit.noticePools
#print axioms MA.Transit58.Transit.stockSeal
#print axioms MA.Transit58.Transit.subscriptions
#print axioms MA.Transit58.Transit.paidInRisk
#print axioms MA.Transit58.Transit.bridgeExclusion
#print axioms MA.Transit58.Transit.streetFreight
#print axioms MA.Transit58.Transit.importedDevices
#print axioms MA.Transit58.Transit.platformCare
#print axioms MA.Transit58.Transit.expressInjury
#print axioms MA.Transit58.Transit.charterBoundary
#print axioms MA.Transit58.Transit.stateAcquisition
#print axioms MA.Transit58.Transit.charterLimits
#print axioms MA.Transit58.Transit.specialCharter
#print axioms MA.Transit58.Transit.foreignRoad
#print axioms MA.Transit58.Transit.directorClass
#print axioms MA.Transit58.Transit.enforcementRange
#print axioms MA.Transit58.Transit.exchangeRatio
#print axioms MA.Transit58.Transit.preferredRegister
#print axioms MA.Transit58.Transit.dilution
#print axioms MA.Transit58.Transit.classCounterexample
#print axioms MA.Transit58.Transit.reductionTransfer
#print axioms MA.Transit58.Transit.unsubscribed
#print axioms MA.Transit58.Transit.certificateDissent
#print axioms MA.Transit58.Transit.fundedCap
#print axioms MA.Transit58.Transit.capitalAndBond
#print axioms MA.Transit58.Transit.financingClock
#print axioms MA.Transit58.Transit.foreignIssue
#print axioms MA.Transit58.Transit.issuanceRemedies
#print axioms MA.Transit58.Transit.couponExchange
#print axioms MA.Transit58.Transit.creditorCall
#print axioms MA.Transit58.Transit.confirmTrustee
#print axioms MA.Transit58.Transit.foreclosure
#print axioms MA.Transit58.Transit.junction
#print axioms MA.Transit58.Transit.rateAward
#print axioms MA.Transit58.Transit.leaseTerm
#print axioms MA.Transit58.Transit.differentHoldings
#print axioms MA.Transit58.Transit.marineGuarantee
#print axioms MA.Transit58.Transit.grainPower
#print axioms MA.Transit58.Transit.constructionAid
#print axioms MA.Transit58.Transit.railTrucks
#print axioms MA.Transit58.Transit.shareAttempt
#print axioms MA.Transit58.Transit.railDraft
#print axioms MA.Transit58.Transit.leaseOrBuy
#print axioms MA.Transit58.Transit.incapacityToll
#print axioms MA.Transit58.Transit.historicalRights
#print axioms MA.Transit58.Transit.exchangeAndDividend
#print axioms MA.Transit58.Transit.crossStateSale
#print axioms MA.Transit58.Transit.ownerMerger
#print axioms MA.Transit58.Transit.takingAfterCharter
#print axioms MA.Transit58.Transit.capitolSpur
#print axioms MA.Transit58.Transit.purchasedDepot
#print axioms MA.Transit58.Transit.routeTaking
#print axioms MA.Transit58.Transit.ownerObjection
#print axioms MA.Transit58.Transit.rightOfWay
#print axioms MA.Transit58.Transit.lineVariation
#print axioms MA.Transit58.Transit.separateEstate
#print axioms MA.Transit58.Transit.fencePhases
#print axioms MA.Transit58.Transit.securityOrder
#print axioms MA.Transit58.Transit.fenceCost
#print axioms MA.Transit58.Transit.crossingDates
#print axioms MA.Transit58.Transit.deepHarbor
#print axioms MA.Transit58.Transit.newLevel
#print axioms MA.Transit58.Transit.bridgeHeight
#print axioms MA.Transit58.Transit.repairSecurity
#print axioms MA.Transit58.Transit.changeCorridor
#print axioms MA.Transit58.Transit.wireMoving
#print axioms MA.Transit58.Transit.bostonCase
#print axioms MA.Transit58.Transit.blockedOwner
#print axioms MA.Transit58.Transit.accessForfeit
#print axioms MA.Transit58.Transit.appealSequence
#print axioms MA.Transit58.Transit.existingRail
#print axioms MA.Transit58.Transit.freightSiding
#print axioms MA.Transit58.Transit.extensionReview
#print axioms MA.Transit58.Transit.resortBonds
#print axioms MA.Transit58.Transit.curveTaking
#print axioms MA.Transit58.Transit.ownCrossing
#print axioms MA.Transit58.Transit.trackPetition
#print axioms MA.Transit58.Transit.detourCut
#print axioms MA.Transit58.Transit.detourExpense
#print axioms MA.Transit58.Transit.discontinuance
#print axioms MA.Transit58.Transit.assessmentGap
#print axioms MA.Transit58.Transit.highwayOrder
#print axioms MA.Transit58.Transit.warningRule
#print axioms MA.Transit58.Transit.snowLimit
#print axioms MA.Transit58.Transit.surfaceMaterial
#print axioms MA.Transit58.Transit.injuryRecourse
#print axioms MA.Transit58.Transit.railStop
#print axioms MA.Transit58.Transit.earlyFare
#print axioms MA.Transit58.Transit.fundsSeparate
#print axioms MA.Transit58.Transit.costReturn
#print axioms MA.Transit58.Transit.reserveAsymmetry
#print axioms MA.Transit58.Transit.rateDiscretion
#print axioms MA.Transit58.Transit.fareLadder
#print axioms MA.Transit58.Transit.cashPurchase
#print axioms MA.Transit58.Transit.stateDirectors
#print axioms MA.Transit58.Transit.dualReporting
#print axioms MA.Transit58.Transit.lossSpreading
#print axioms MA.Transit58.Transit.abolishLevel
#print axioms MA.Transit58.Transit.clearanceOverlap
#print axioms MA.Transit58.Transit.saleCompany
#print axioms MA.Transit58.Transit.areaBoundary
#print axioms MA.Transit58.Transit.areaJurisdiction
#print axioms MA.Transit58.Transit.areaQuorum
#print axioms MA.Transit58.Transit.trusteeFees
#print axioms MA.Transit58.Transit.formerEmployee
#print axioms MA.Transit58.Transit.idleAcquisition
#print axioms MA.Transit58.Transit.residualShare
#print axioms MA.Transit58.Transit.areaLoss
#print axioms MA.Transit58.Transit.equipmentConsent
#print axioms MA.Transit58.Transit.rentalCases
#print axioms MA.Transit58.Transit.abatement
#print axioms MA.Transit58.Transit.localSubsidy
#print axioms MA.Transit58.Transit.newRailAsset
#print axioms MA.Transit58.Transit.railAid
#print axioms MA.Transit58.Transit.publicFirst
#print axioms MA.Transit58.Transit.busService
#print axioms MA.Transit58.Transit.coachDuration
#print axioms MA.Transit58.Transit.electricCargo
#print axioms MA.Transit58.Transit.overheadEstate
#print axioms MA.Transit58.Transit.listWitness
#print axioms MA.Transit58.Transit.dischargeAlternatives
#print axioms MA.Transit58.Transit.workerSafety
#print axioms MA.Transit58.Transit.individualHearing
#print axioms MA.Transit58.Transit.estateRoute
#print axioms MA.Transit58.Transit.neutralSelection
#print axioms MA.Transit58.Transit.offerInterval
#print axioms MA.Transit58.Transit.temporaryControl
#print axioms MA.Transit58.Transit.authorityService
#print axioms MA.Transit58.Transit.frozenInterpretation
#print axioms MA.Transit58.Transit.personalDefense
#print axioms MA.Transit58.Transit.assignedConflict
#print axioms MA.Transit58.Transit.accessibleTrip
#print axioms MA.Transit58.Transit.noFareOverride
#print axioms MA.Transit58.Transit.mbtaDiscount
#print axioms MA.Transit58.Transit.distinctAuthorities
#print axioms MA.Transit58.Transit.farePrivacy
#print axioms MA.Transit58.Transit.civilDisplay
#print axioms MA.Transit58.Transit.localCarrier
#print axioms MA.Transit58.Transit.twoAuthorities
#print axioms MA.Transit58.Transit.regionalThreshold
#print axioms MA.Transit58.Transit.municipalVotes
#print axioms MA.Transit58.Transit.inclusiveSeats
#print axioms MA.Transit58.Transit.managerSeat
#print axioms MA.Transit58.Transit.serviceContract
#print axioms MA.Transit58.Transit.distinctReserves
#print axioms MA.Transit58.Transit.timeExcluded
#print axioms MA.Transit58.Transit.lostProperty
#print axioms MA.Transit58.Transit.fundingConflict
#print axioms MA.Transit58.Transit.preliminaryBudget
#print axioms MA.Transit58.Transit.originalMaturity
#print axioms MA.Transit58.Transit.indenture
#print axioms MA.Transit58.Transit.securityHolder
#print axioms MA.Transit58.Transit.serialObligation
#print axioms MA.Transit58.Transit.sharedBorrowing
#print axioms MA.Transit58.Transit.separateUnit
#print axioms MA.Transit58.Transit.priorSupport
#print axioms MA.Transit58.Transit.priorityFunding
#print axioms MA.Transit58.Transit.fundAssumption
#print axioms MA.Transit58.Transit.competingRoute
#print axioms MA.Transit58.Transit.auditCalendar
#print axioms MA.Transit58.Transit.districtTax
#print axioms MA.Transit58.Transit.regionalOffset
#print axioms MA.Transit58.Transit.capeAssessment
#print axioms MA.Transit58.Transit.deferredProduct
#print axioms MA.Transit58.Transit.retireePremium
#print axioms MA.Transit58.Transit.compensationOffset
#print axioms MA.Transit58.Transit.mbtaBoard
#print axioms MA.Transit58.Transit.riderRoles
#print axioms MA.Transit58.Transit.districtBallot
#print axioms MA.Transit58.Transit.reassessment
#print axioms MA.Transit58.Transit.paratransitCap
#print axioms MA.Transit58.Transit.unitsCompared
#print axioms MA.Transit58.Transit.powerCost
#print axioms MA.Transit58.Transit.noticeHoliday
#print axioms MA.Transit58.Transit.commonCorridor
#print axioms MA.Transit58.Transit.surveyNotice
#print axioms MA.Transit58.Transit.passSale
#print axioms MA.Transit58.Transit.busCitations
#print axioms MA.Transit58.Transit.systemChanges
#print axioms MA.Transit58.Transit.parkingAllocation
#print axioms MA.Transit58.Transit.changingMajority

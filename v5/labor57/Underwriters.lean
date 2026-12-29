import Std
namespace MA.Underwriters57.Underwriters
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section108B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section108D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section108E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section110M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section111H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section112A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section123A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section132I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section133A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section134A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section134C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section138A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section140
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section144%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section144A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section146A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section146B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section149X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section150
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section151
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section152
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section153
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section154
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section155
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section156
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section156A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section160
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section160A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section160B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section160C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section160D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section161A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section161B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section161C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section161D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section161E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section162
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section162C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section162D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section162E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section162F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section163
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section164
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section164A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section166B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section167A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section168A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section169
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section170
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section171
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section172
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section172A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section173
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section174K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section175
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section176
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section178
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section179
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180L1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180L3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section180Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section181
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section182
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section183
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section184
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section185
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section186
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section186A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section186B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section187H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section188
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section190A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section190B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section190C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section191
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section191A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section192A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section196
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section19X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section206A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section206B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section206C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section206D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section207
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section208
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section209
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section210
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section211
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section212
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section213
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section214
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section215
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section216
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section217
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section218
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section219
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section220
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section221
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section222
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section223F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section226
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section227
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section228
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section229
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section24F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section37A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section46B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section47Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section49A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section4G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section50B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section54G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section63A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section66F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section90
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section90A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section90C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section91~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section93E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section94
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section99A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section99C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section9B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200A/Section5A


/- Risk statements: independent triggers in §186(a); two explicit scope choices for the 2008 text.
   All 'grounds' predicates check necessary gates only. They do not establish rescission. -/
abbrev baselineGround (intent increases : Bool) := intent ∨ increases
abbrev affectsUnderwriting (issue estimation rate : Bool) := issue ∨ estimation ∨ rate
abbrev wholeCondition (material intent increases : Bool) := material ∧ (intent ∨ increases)
abbrev localCondition (material intent increases : Bool) := (material ∧ intent) ∨ increases

--@ 38574 | 一般失实陈述条款两项独立门槛误并为同时满足，漏过区间正好是只满足其一 | 仅(a)谈判中被保险人或代表所作失实陈述，非(b)及特别保护；门槛通过不推可撤销
theorem eitherGround (intent risk : Bool) :
    (baselineGround intent risk ∧ ¬(intent ∧ risk) ↔ intent ≠ risk) ∧
    baselineGround true false ∧ baselineGround false true := by
  cases intent <;> cases risk <;> decide

--@ 38574 | 寿险健康条款重大性可由费率影响单独触发；两种括号之差恰为风险增加但不重大 | (b)只比较重大性修饰整组与仅修饰故意，未宣称均为有效解释，重大性由独立事实评价给出
theorem disputedScope (material intent risk : Bool) :
    affectsUnderwriting false false true ∧
    (localCondition material intent risk ∧ ¬wholeCondition material intent risk ↔
      risk ∧ material = false) ∧
    (wholeCondition material intent risk → localCondition material intent risk) := by
  cases material <;> cases intent <;> cases risk <;> decide

--@ 38574 | 若增加风险必影响承保、风险估计或定价，则两种括号对每条输入同值 | 新增的蕴含为事实域约束，假设重大性完整由三种影响构成，未据文义自动推出
theorem scopeOnRestrictedFacts (issue estimate rate intent risk : Bool)
    (h : risk → affectsUnderwriting issue estimate rate) :
    localCondition (decide (affectsUnderwriting issue estimate rate)) intent risk ↔
    wholeCondition (decide (affectsUnderwriting issue estimate rate)) intent risk := by
  by_cases hm : affectsUnderwriting issue estimate rate
  · simp [localCondition,wholeCondition,hm]
  · have hn : ¬risk := fun hr => hm (h hr)
    simp [localCondition,wholeCondition,hm,hn]

abbrev postChange (withinScope material intent risk : Bool) :=
  if withinScope then wholeCondition material intent risk else baselineGround intent risk

--@ 38574 | 把一般门槛换为整组重大性门槛后，一批申请的审核结果完全不变当且仅当其中所有范围内原本过关者均重大 | 2008 c.376修法前后两种抽象审核，比较假定的整组解释，未加入免检专条和举证程序；不限记录数
theorem unchangedApplications {α : Type} (eligible material intent risk : α → Bool) :
    (∀ i, postChange (eligible i) (material i) (intent i) (risk i) ↔
      baselineGround (intent i) (risk i)) ↔
    (∀ i, eligible i → baselineGround (intent i) (risk i) → material i = true) := by
  constructor
  · intro h i he hb
    have hn := (h i).mpr hb
    simp [postChange,he,wholeCondition] at hn
    exact hn.1
  · intro h i
    by_cases he : eligible i
    · simp only [postChange,if_pos he]
      exact ⟨fun a => a.2, fun hb => ⟨h i he hb,hb⟩⟩
    · simp [postChange,he]

/- The no-exam branch below is a historical Torres / Robinson comparison. -/
abbrev specialApplication (physicianExam knowledgeConsent minor custodian : Bool) :=
  physicianExam = false ∨ knowledgeConsent = false ∨ (minor ∧ custodian = false)
abbrev historicalScreen (exam statutoryDefense intent risk : Bool) :=
  if specialApplication exam true false true then statutoryDefense = true else baselineGround intent risk
abbrev mistakenExam (doctor nurse : Bool) := doctor || nurse

--@ 38367 38574 | 承认护士检查等同医师会在仅护士检查、且专条证明与一般门槛不同的情形改变判断 | 依Torres及Robinson所处修法前时点，成年知情同意、寿险健康陈述；专条证明作为输入，例示不预判陪审团认定
theorem nurseAsExaminer (doctor nurse statutory intent risk : Bool) :
    (¬(historicalScreen doctor statutory intent risk ↔
        historicalScreen (mistakenExam doctor nurse) statutory intent risk) ↔
      doctor = false ∧ nurse ∧ ¬(statutory = true ↔ baselineGround intent risk)) ∧
    ¬historicalScreen false false false true ∧ historicalScreen true false false true := by
  cases doctor <;> cases nurse <;> simp [mistakenExam,historicalScreen,specialApplication,baselineGround]

--@ 38367 38365 38371 | 恰满十五的未成年居民可为自己签寿险，仍不会因此脱离124未获监护同意分支 | 非家庭联保，本人书面同意且已医师检查，未获父母或其他法定监护同意；仅分辨申请签署能力与申请资料抗辩
theorem consentAfterFifteen (age : Nat) (lo : 15 ≤ age) (hi : age < 18) :
    (15 ≤ age ∧ ¬age < 15) ∧
    specialApplication true true (decide (age < 18)) false ∧
    ¬specialApplication true true (decide (age < 18)) true := by
  simp [lo,hi,specialApplication]

abbrev witnessChange (years : Nat) (beneficiary : Bool) := 18 < years ∧ beneficiary = false
abbrev corporateInterest (employee economicLoss donor qualified : Bool) :=
  employee ∨ economicLoss ∨ (qualified ∧ donor)
abbrev applicationSatisfied (signed assented : Bool) := signed ∨ assented

--@ 38365 38366 | 公司雇员或合格慈善机构捐赠人均可产生明列保险利益，但不替代成年被保险人的书面申请同意；受益人变更见证须超过十八 | 仅取两种肯定事由，固定州内个人人寿及书面申请，排除团体、家庭与年金；变更见证不是指定受益人
theorem interestNotAssent (age : Nat) :
    corporateInterest true false false false ∧ corporateInterest false false true true ∧
    ¬applicationSatisfied false false ∧ applicationSatisfied false true ∧
    (witnessChange age false ∧ ¬witnessChange age true ↔ 19 ≤ age) ∧
    ¬witnessChange 18 false := by
  simp [corporateInterest,applicationSatisfied,witnessChange]
  <;> omega

abbrev copyAttached (correct endorsed attached : Bool) := correct ∧ (endorsed ∨ attached)
abbrev defenseRecord (written correct endorsed attached : Bool) :=
  written ∧ copyAttached correct endorsed attached
abbrev prepaymentPresumed (delivered premium : Bool) := delivered ∧ premium = false
abbrev presumesHealth (delivered disputed : Bool) := delivered ∧ disputed

--@ 38377 38378 38575 | 交付会产生健康及部分先决条件推定，却不推定首期预缴，不弥补申请副本未附未背书 | 已交付普通个人寿险，健康在生效时有争议；仅判以申请抗辩的书面与正确副本门槛，推定可反驳
theorem deliveryAndEvidence (back attached : Bool) :
    presumesHealth true true ∧ prepaymentPresumed true false ∧ ¬prepaymentPresumed true true ∧
    (¬defenseRecord true true back attached ↔ back = false ∧ attached = false) ∧
    ¬defenseRecord true false true true := by
  simp [presumesHealth,prepaymentPresumed,defenseRecord,copyAttached]

abbrev lifeContestBar (completedMonths : Nat) (unpaid war electedRider : Bool) :=
  24 ≤ completedMonths ∧ ¬(unpaid ∨ war ∨ electedRider)
abbrev disabilityContestBar (completedMonths : Nat) (fraud : Bool) :=
  24 ≤ completedMonths ∧ fraud = false

--@ 38378 38268 | 普通寿险两年不可抗辩与疾病保险标准抗辩时限对欺诈区别，不能照搬后者例外 | 两周年届满后均持续有效且生存，疾病险用108标准条款且损失发生于届满后；普通寿险无欠缴战时或选列附加给付例外，参考Protective Life
theorem contestClauses (months : Nat) (fraud : Bool) :
    (lifeContestBar months false false false ∧ ¬disabilityContestBar months fraud ↔
      24 ≤ months ∧ fraud) ∧
    ¬lifeContestBar 25 true false false ∧ ¬lifeContestBar 25 false false true := by
  cases fraud <;> simp [lifeContestBar,disabilityContestBar]

abbrev groupMasterBar (months : Nat) (unpaid : Bool) := 24 ≤ months ∧ unpaid = false
abbrev enrolledBar (monthsAlive : Nat) (war : Bool) := 24 ≤ monthsAlive ∧ war = false

--@ 38391 38378 | 现代团体寿险不直接沿用私人保单132，两周年母单届满不使新入组个人同步满期 | 适格现代团体、书面保单采用标准134(1)，个人生存期间按月，分别固定无欠费与无战时违约
theorem laterMember (master memberMonths : Nat) (h : 24 ≤ master) :
    (groupMasterBar master false ∧ ¬enrolledBar memberMonths false ↔ memberMonths < 24) ∧
    ¬groupMasterBar 25 true ∧ ¬enrolledBar 25 true := by
  simp [groupMasterBar,enrolledBar,h]

abbrev claimPerjury (wilful material sworn toCollect : Bool) :=
  wilful ∧ material ∧ sworn ∧ toCollect
abbrev applicationOffense (knowing wilful gain : Bool) := knowing ∨ wilful ∨ gain
abbrev applicationFine (amount : Nat) := 100 ≤ amount ∧ amount ≤ 500

--@ 38370 | 申请虚假陈述以谋报酬为独立分支；死亡残疾宣誓伪证另有故意、重要性及取款目的，申请罚金一百至五百 | 假定前者确有虚假陈述，后者法定宣誓内容，未处理刑事证据、一般法及监禁裁量
theorem swornVersusApplication (sworn goal : Bool) :
    applicationOffense false false true ∧
    (claimPerjury true true sworn goal ↔ sworn ∧ goal) ∧
    ¬claimPerjury true false true true ∧ applicationFine 100 ∧ applicationFine 500 ∧
    ¬applicationFine 501 := by
  simp [applicationOffense,claimPerjury,applicationFine]

abbrev protectedBeneficiary (married transferred : Bool) := married ∧ transferred
abbrev creditorShare (fraudulent interest : Nat) (withinTime : Bool) :=
  if withinTime then fraudulent+interest else 0
abbrev paymentDischargeBar (written specific : Bool) (received paid : Nat) :=
  written ∧ specific ∧ received < paid

--@ 38368 38369 | 已婚妇女受让的单独利益仍受欺诈保费及利息查追，具体金额书面通知只在赔付前到达触发保险人免责例外 | 限法定时效内、有可保利益、按约支付；区分债权人份额与保险人免责，未处理144至146的额外条件
theorem fraudNotice (p i r t : Nat) (h : 0 < p) :
    protectedBeneficiary true true ∧ 0 < creditorShare p i true ∧
    (¬paymentDischargeBar true true r t ↔ t ≤ r) ∧ ¬paymentDischargeBar true false 1 2 := by
  simp [protectedBeneficiary,creditorShare,paymentDischargeBar] <;> omega

abbrev backdatedLife (months rated nearest : Nat) := 6 < months ∧ rated < nearest
abbrev annuityAge (rated nearest : Nat) := nearest < rated
abbrev faceLabel (bold plain : Bool) := bold ∧ plain

--@ 38373 38376 | 寿险回溯超过六月且评级年龄降低才触禁，年金则管年龄抬高，封面粗体与清晰说明对两类都重要 | 州内居民、州内签发，按原书面申请最近生日年龄，完整月边界，说明包括分红期等特性
theorem asymmetricAges (months age : Nat) :
    (backdatedLife months age (age+1) ↔ 6 < months) ∧
    ¬backdatedLife 6 age (age+1) ∧ annuityAge (age+1) age ∧
    ¬faceLabel true false ∧ ¬faceLabel false true := by
  simp [backdatedLife,annuityAge,faceLabel]


/- Separate tests of coverage under §110(A) and (J). The count is not a permissible
   fraction of the employer's workforce. It is the number principally employed locally. -/
abbrev shareTest (eligible credited : Nat) := 3*eligible ≤ 4*credited
abbrev headTest (inState : Nat) := 8000 ≤ inState
abbrev participation (eligible credited inState : Nat) :=
  shareTest eligible credited ∨ headTest inState
abbrev jointError (eligible credited inState : Nat) :=
  shareTest eligible credited ∧ headTest inState

--@ 38285 | 一般或统括保险的75%与八千人是替代路径，若误作同时满足，两类漏过恰为比例过而人数不足或人数过而比例不足 | 限110(A)合格保障、雇员参与缴费、向全体适格者提供的直接雇员分支，计入数按(J)，八千只算州内主要就业；不推其他定义路径均不适用
theorem twoParticipationPaths (e c localCount : Nat) :
    (participation e c localCount ∧ ¬jointError e c localCount ↔
      (3*e ≤ 4*c ∧ localCount < 8000) ∨ (4*c < 3*e ∧ 8000 ≤ localCount)) ∧
    participation 10665 7999 7999 ∧ ¬jointError 10665 7999 7999 ∧
    participation 10667 8000 8000 ∧ ¬jointError 10667 8000 8000 := by
  unfold participation jointError shareTest headTest
  omega

--@ 38285 | 所有人均在州内主要就业且无另记人数，八千人替代支对全体可能参保数完全无增益，恰当适格人数至多10666 | §110(A)员工全付或分担、向全体适格者提供，固定适格总体，参保人数可取0至总数，比较仅有比例支的假想规则；不称真实修法前后
theorem redundantHeadcount (e : Nat) :
    (∀ c, c ≤ e → (participation e c c ↔ shareTest e c)) ↔ e ≤ 10666 := by
  constructor
  · intro h
    by_cases hh : 8000 ≤ e
    · have sufficient := (h 8000 hh).mp (Or.inr (by decide))
      unfold shareTest at sufficient
      omega
    · omega
  · intro h c _
    unfold participation shareTest headTest
    omega

--@ 38285 | 同一封闭总体中比例支与人数支对每个参保数都同值恰当适格人数为10666，错误合取在该总体永远不被发现 | §110(A)员工全付或分担、向全体适格者提供，所有适格雇员均在州内主要就业，另无HMO视同，参保数在可行区间全取，正人数
theorem invisibleConjunction (e : Nat) (positive : 0 < e) :
    (∀ c, c ≤ e → (participation e c c ↔ jointError e c c)) ↔ e = 10666 := by
  unfold participation shareTest headTest jointError
  constructor
  · intro h
    have all := h e (Nat.le_refl _)
    unfold shareTest headTest at all
    have enough : 8000 ≤ e := by omega
    have h₀ := h 7999 (by omega)
    have h₁ := h 8000 enough
    unfold shareTest headTest at h₀ h₁
    omega
  · intro h c _
    unfold shareTest headTest
    omega

--@ 38285 | 总人数边界不能抵销地区或HMO记数差异；另记一名HMO雇员可以改变比例门槛 | HMO参保人合资格且与该单已保者互不重复，均为全州内雇员或另案一名外州工作者，(J)只写百分比计算
theorem localCountAndHMO (e count extra : Nat) :
    (participation e (count+extra) count ∧ ¬participation e count count ↔
      count < 8000 ∧ 4*count < 3*e ∧ 3*e ≤ 4*(count+extra)) ∧
    participation 10666 8000 7999 ∧ ¬jointError 10666 8000 7999 ∧
    ¬participation 10666 7999 7999 := by
  unfold participation shareTest headTest jointError
  <;> unfold shareTest headTest
  omega

abbrev shareOrder (payA payB percentA percentB : Nat) :=
  (payA ≤ payB → percentB ≤ percentA) ∧ (payB ≤ payA → percentA ≤ percentB)

--@ 38285 | 保费分担的两名员工各自百分比选择不因薪资并列而少，但成对时相同薪资强制同一比例；若甲较低则只许甲比例不低于乙 | 110(O)字面切片，同一适格保险、州内居住全职，已全员提供，无集体协商、年资、健康项目或不同计划，比例以整数百分点计
theorem contributionPairs (payA payB : Nat) (strict : payA < payB) :
    (∀ p, p ≤ 100 → ∃ q, q ≤ 100 ∧ shareOrder payA payB p q ∧ shareOrder payB payB p q) ∧
    (∀ q, q ≤ 100 → ∃ p, p ≤ 100 ∧ shareOrder payA payB p q ∧ shareOrder payB payB p q) ∧
    (∀ p q, shareOrder payA payB p q ∧ ¬shareOrder payB payB p q ↔ q < p) := by
  refine ⟨fun p hp => ⟨p,hp,?_⟩, fun q hq => ⟨q,hq,?_⟩, ?_⟩
  · unfold shareOrder
    omega
  · unfold shareOrder
    omega
  · intro p q
    unfold shareOrder
    omega

/- Specialty surety and liability policies. -/
abbrev suretyCap (net exposure : Nat) (protectedExcess : Bool) :=
  10*exposure ≤ net ∨ protectedExcess
abbrev foreignTrust (deposit : Nat) (exclusive : Bool) := 100000 ≤ deposit ∧ exclusive
abbrev titleRelease (ceased clear written : Bool) := ceased ∧ clear ∧ written
abbrev excessRelease (deposit : Nat) (safe written : Bool) :=
  100000 < deposit ∧ safe ∧ written

--@ 38737 38265 38266 | 第四类官方保证业务的外来公司存十万仍可能超过单人净资产一成，超额须有指定保障 | 州际专属信托已使机关满意且151及155满足，仅测所选官方保证和单一债务人，不将入场存款当作单项担保品
theorem suretyAdmission (net exposure : Nat) :
    foreignTrust 100000 true ∧ ¬foreignTrust 99999 true ∧
    (¬suretyCap net exposure false ↔ net < 10*exposure) ∧
    suretyCap net exposure true := by
  simp [foreignTrust,suretyCap]

--@ 38266 | 仍营业时完整退还受阻，主管书面授权及无损害判断下仅超额可提前返还 | 假设本州存放且应存恰十万，判断可授权的范围，非当然权利
theorem securityDepositExcess (amount : Nat) :
    (excessRelease amount true true ∧ ¬titleRelease false true true ↔ 100000 < amount) ∧
    ¬titleRelease true false true ∧ ¬excessRelease 100001 false true := by
  simp [excessRelease,titleRelease]

abbrev soleSurety (qualified accepted : Bool) := qualified ∧ accepted
abbrev brokerRules (insuranceBond coveredSurety : Bool) := insuranceBond ∨ coveredSurety

--@ 38265 38267 | 依法通常须多保人时适格担保公司可经接受独任；保证债券不作一般保险合同仍保留经纪规制 | 固定105范围保证、批准适格且双保通常规则适用，限经纪就该债券活动
theorem singleSuretyBond (accepted : Bool) :
    (soleSurety true accepted ↔ accepted = true) ∧
    brokerRules false true ∧ ¬brokerRules false false := by
  simp [soleSurety,brokerRules]

abbrev bindingJointProof (nuclear sentCompany singleAgent namedAgent : Bool) :=
  sentCompany ∨ (if nuclear then namedAgent else singleAgent)
abbrev reductionPreserved (reduced printed attached explains : Bool) :=
  reduced ∧ ¬(printed ∧ attached ∧ explains)

--@ 38300 38301 | 联保仅向单家代理交证在核风险特别条款下需核共同指定，互助联保减保通知仅附纸未说明不能消除原保障 | 两个独立审查点，同一额定比例联保非车险；核风险与普通保单对照，互助适用111B，未处理代理法
theorem jointLossProof (commonAgent explanation : Bool) :
    (bindingJointProof false false true commonAgent ∧
      ¬bindingJointProof true false true commonAgent ↔ commonAgent = false) ∧
    (reductionPreserved true true true explanation ↔ explanation = false) ∧
    reductionPreserved true false false true := by
  simp [bindingJointProof,reductionPreserved]

abbrev swornRelief (promptNotice investigator immediateRequest answered : Bool) :=
  (promptNotice ∨ investigator) ∧ (immediateRequest → answered = true)
abbrev recoveryClock (demanded : Bool) (noticeOrDispatch swornReceipt : Nat) :=
  if demanded then swornReceipt else noticeOrDispatch

--@ 38576 38300 | 非火险适用102的宣誓书补救；单家收到合格通知可约束全体，未及时通知仍可走保险人派员路线；及时书面索取会改变起算 | 州内签发且承保该风险，普通联保，约定须立即宣誓，完全未先交；已派员查损，若及时书面索取则立即补交，按102本身所列期间
theorem substituteStatement (sent received : Nat) (h : sent < received) :
    bindingJointProof false true false false ∧ swornRelief true false false false ∧
    swornRelief false true true true ∧ ¬swornRelief false true true false ∧
    recoveryClock false sent received < recoveryClock true sent received := by
  simp [bindingJointProof,swornRelief,recoveryClock,h]

abbrev personalBenefits (basicMedical motor disability : Bool) :=
  basicMedical ∨ (motor ∧ disability)
abbrev uninsuredResolution (agreed arbitrated : Bool) := agreed ∨ arbitrated
abbrev exclude108 (medicalRider uninsuredRider : Bool) := medicalRider ∨ uninsuredRider

--@ 38302 38303 38737 | 第六类(b)责任险可另含无须责任认定的医疗费，车险可另含残疾给付；无保险车请求协商不成按约仲裁，两条均排除108 | 固定分别符合111C与D的附加险，受保事故与费用已合格，不从可附加推出所有车险任意
theorem riderMechanisms (arbitrated : Bool) :
    personalBenefits true false false ∧ personalBenefits false true true ∧
    ¬personalBenefits false false true ∧
    (uninsuredResolution false arbitrated ↔ arbitrated = true) ∧
    exclude108 true false ∧ exclude108 false true := by
  simp [personalBenefits,uninsuredResolution,exclude108]

abbrev entityGroup (members insured : Nat) (approved intentional : Bool) :=
  500 ≤ members ∧ 3*members ≤ 4*insured ∧ approved ∧ intentional = false
abbrev employeeGroup (employeeCount insured : Nat) := participation employeeCount insured insured

--@ 38304 38285 | 同为七成五，协会职业责任险另须至少五百、事先书面批准且不能含故意侵害；普通雇员比例本身无五百门槛 | 固定180章协会及保险类别，不排除鲁莽行为；雇员分支仅作数值对照，非互相转引
theorem professionalGroup (insured : Nat) :
    (entityGroup 500 insured true false ↔ 375 ≤ insured) ∧
    ¬entityGroup 500 375 true true ∧ ¬entityGroup 499 499 true false ∧
    employeeGroup 499 499 := by
  simp [entityGroup,employeeGroup,participation,shareTest,headTest] <;> omega

abbrev releaseReports (exam injuredAsked insurerAsked : Bool) :=
  (exam ∧ injuredAsked,exam ∧ insurerAsked)
abbrev dependentExcess (age expense minimum otherBenefits : Nat) :=
  age < 23 ∧ max minimum otherBenefits < expense

--@ 38305 | 公司已要求并作伤检，伤者要求与保险人反向要求对应两套报告，不能只转交部分检查 | 已有事故和责任险，双方均能履行；公司给全部自检报告，伤者给主治医师检查治疗报告，不预判未合作时顺序
theorem attendantReports (askBack : Bool) :
    (releaseReports true true askBack).1 ∧
    ((releaseReports true true askBack).2 ↔ askBack = true) ∧
    ¬(releaseReports false true true).1 := by
  simp

--@ 38306 | 未婚受扶养子女须未满二十三，医疗费同时严格高于明示最低免赔和其他已给利益才进入超额险选项 | 已有合格基础责任险与超额保障，未把可附加解释成必付
theorem largerDeductible (cost minimum other : Nat) :
    (dependentExcess 22 cost minimum other ↔ minimum < cost ∧ other < cost) ∧
    ¬dependentExcess 23 cost minimum other := by
  simp [dependentExcess] <;> omega

abbrev leadBase (year : Nat) (letter grossOrWilful : Bool) :=
  year < 1978 ∧ letter ∧ grossOrWilful = false
abbrev mandatoryLeadInclusion (year : Nat) (letter occupiedSingle claimantInsured : Bool) :=
  year < 1978 ∧ letter = false ∧ occupiedSingle ∧ claimantInsured = false

--@ 38307 | 1978年前住宅有函普通过失与无函自住独户的保单内保障分开；无函后者的被保险人自身索赔除外 | 固定危险铅暴露与保险人已选择承保；所证为主管规章应含条件，未处理新购善意取得的追溯分支
theorem leadPolicy (year : Nat) :
    (mandatoryLeadInclusion year false true false ↔ year < 1978) ∧
    ¬mandatoryLeadInclusion 1977 false true true ∧ leadBase 1977 true false ∧
    ¬leadBase 1977 true true := by
  simp [mandatoryLeadInclusion,leadBase]

abbrev noticeGround (reportingPeriod late prejudice : Bool) :=
  late ∧ (reportingPeriod ∨ prejudice)
abbrev protectedOccurrence (loss responsible annulled : Bool) :=
  loss ∧ responsible ∧ annulled
abbrev liquorClaim (negligent injury : Bool) := negligent ∧ injury

--@ 38308 38309 | 酒类过失伤人已发生责任后再协议解除不消灭该损失；仅迟报须示损害与索赔制固定报告期分开 | 发生制适格责任损失，索赔制只比Chas T Main明确的承保报告期限；未主张索赔制所有通知均排除损害要求
theorem occurrenceNotice (late prejudice : Bool) :
    liquorClaim true true ∧ protectedOccurrence true true true ∧
    (noticeGround true late prejudice ∧ ¬noticeGround false late prejudice ↔
      late ∧ prejudice = false) := by
  cases late <;> cases prejudice <;> decide


def waiting (d : Nat) (writtenApproval barred : Bool) : Prop :=
  (d ≥ 30 ∨ writtenApproval) ∧ barred = false

def jointOrder (parties days : Nat) (hearing : Bool) : Prop :=
  parties ≥ 2 ∧ days ≥ 20 ∧ hearing

--@ 38268 38288 | 同日收件与预告，联合业务听证可已达二十日而个人险备案等待仍未满，提前书准可消除两者的时间差 | 分别固定适格联合业务已查明不公平及独立个险完整备案无否决，不推导一程序取代另一程序
theorem twoWaitingPeriods (d : Nat) (early : Bool) :
    (jointOrder 2 d true ∧ ¬ waiting d early false ↔
      20 ≤ d ∧ d < 30 ∧ early = false) := by
  cases early <;> simp [jointOrder, waiting] <;> omega

def oralDoctor (qualified covered oral : Bool) : Prop := qualified ∧ covered ∧ oral
def dentalOption (employees : Nat) (contrib limited nonprofit refused : Bool) : Prop :=
  employees ≥ 25 ∧ contrib ∧ limited ∧ nonprofit = false ∧ refused = false

--@ 38270 38296 | 已涵盖且持证范围内的口腔手术仍按医师解释，即使小雇主或代表拒绝使另供自由牙医计划义务不成立 | 州内意外疾病险及同一雇主另缴费的受限综合牙保，全年最低人数计，排除工会管理信托，不把术语解释当成给付保证
theorem dentistChoice (size : Nat) (excluded refused : Bool) :
    oralDoctor true true true ∧
    (¬ dentalOption size true true excluded refused ↔ size < 25 ∨ excluded ∨ refused) := by
  cases excluded <;> cases refused <;> simp [oralDoctor, dentalOption]

def chiroPayment (listed scope physician chiropractor : Bool) : Prop :=
  listed ∧ scope ∧ (physician ∨ chiropractor)
def irbTrial (phase : Nat) (peer expertise patient routine : Bool) : Prop :=
  2 ≤ phase ∧ phase ≤ 4 ∧ peer ∧ expertise ∧ patient ∧ routine

--@ 38272 38297 | 同一普通可报服务由持证脊医提供仍可报，若仅有合格机构审查板批准，I期无法循此取得试验平待而II至IV期可以 | 假定适法脊医服务且非试验特需，州内签发癌症治疗试验，其他病人机构和全部要件已具，限定仅该批准途径
theorem trialProvider (phase : Nat) (h : 1 ≤ phase) (u : phase ≤ 4) :
    chiroPayment true true false true ∧
    (¬ irbTrial phase true true true true ↔ phase = 1) := by
  simp [chiroPayment, irbTrial]
  omega

def firstClaimConsent (notified free : Bool) : Prop := notified ∧ free
def limitedAd (amount benefit risk omissions : Bool) : Prop :=
  (amount ∨ benefit ∨ risk) ∧ omissions

--@ 38273 38290 | 广告只提具体给付不列金额仍须披露致误导限制，首次索赔书面同意即使告知拒绝权也不得作为领取前提 | §110(A)团险门诊精神治疗，广告指足以误导之遗漏，限§110E应订规则与§108E(a)自愿性，不裁断例外披露
theorem adAndConsent (amount notified : Bool) :
    limitedAd amount true false true ∧ ¬firstClaimConsent notified false := by
  simp [limitedAd, firstClaimConsent]

def protectedDisability (weekly : Nat) (necessity stated : Bool) : Nat :=
  if necessity && stated then 0 else min weekly 400

--@ 38286 38291 | 失能给付开始后仅因联邦社保增加不得扣减，错误扣减何时会降低普通债务的每周豁免额 | 美元整数，原给付至少400，另验失能期间必需品诉讼须明载才脱离豁免
theorem disabilityOffset (week increase : Nat) (stated : Bool) (h : week ≥ 400) :
    (protectedDisability (week - increase) false stated < protectedDisability week false stated ↔
      week < increase + 400) ∧
    (protectedDisability week true stated = 0 ↔ stated) := by
  cases stated <;> simp [protectedDisability] <;> omega

def blockedLapse (lead elapsed : Nat) : Prop :=
  elapsed < 3 ∧ ¬ (10 ≤ lead ∧ lead ≤ 45)
def ageExtension (afterBirthday afterNotice : Nat) : Prop :=
  afterBirthday < min 90 afterNotice

--@ 38287 38293 | 欠费到期前六十日一封信不满足10至45日窗，另一65岁终止事由的漏告续保只到补告与生日后90日之先 | 较月更长缴费且非可随意撤销或待同意续期，欠费按完整月，年龄原因另设保单未提前六十日通知
theorem lapseIsNotAgeNotice (m d noticeDay : Nat) :
    (blockedLapse 60 m ∧ ¬ ageExtension d noticeDay ↔ m < 3 ∧ (d ≥ 90 ∨ d ≥ noticeDay)) := by
  unfold blockedLapse ageExtension
  omega

def departure (plant : Bool) (similar : Nat) := min (if plant then 90 else 31) similar
def layoffStop (weeksCovered other : Nat) := min (min 39 weeksCovered * 7) other
def plantStop (other : Nat) := min 90 other

--@ 38289 38292 | 一般离团31日与自付全额续保的39周上限受最近保障期影响，关闭厂房两条90日规则在相同替代时点吻合 | 1968年1月1日后适期团医险，非32A/B，首段普通非自愿裁员整周、合规书面选择缴费，后段§71A关闭无优先集约、其他团险等同相似给付
theorem plantVersusLayoff (weeks other : Nat) :
    (departure false other < layoffStop weeks other ↔ 5 ≤ weeks ∧ 31 < other) ∧
    departure true other = plantStop other := by
  simp [departure, layoffStop, plantStop]
  omega

def plantMemberOwes (collective months90 : Bool) (member : Nat) : Nat :=
  if collective && months90 then 0 else member

--@ 38292 | 关闭厂房集约约定雇主全缴，涵盖至少三月或九十日才以集约替代默认分担 | 只算本段适用下的员工本来份额，假设正额、无破产，短约未排除其他合同给付
theorem bargainingPriority (m days due : Nat) (h : 0 < due) :
    (plantMemberOwes true (decide (3 ≤ m ∨ 90 ≤ days)) due = 0 ↔
      3 ≤ m ∨ 90 ≤ days) := by
  simp [plantMemberOwes]
  omega

def afterDivorce (excluded memberRemarries exRemarries ended : Bool) : Prop :=
  ¬ (excluded ∨ memberRemarries ∨ exRemarries ∨ ended)
def riderRight (memberRemarries ordered : Bool) : Prop := memberRemarries ∧ ordered
def residentStatement (resident creditable : Bool) : Prop := resident ∧ creditable

--@ 38294 38298 | 成员再婚中止原免增费路径，裁判另载时有附约或个人计划续权，若实际续成可信保障另触发居民书面证明及税务核报 | 团体医险、前配偶未再婚，未过判定终点，假设选择续权即承保且无其他保源，费用可另计
theorem divorceReporting (order creditable : Bool) :
    ¬ afterDivorce false true false false ∧
    (residentStatement true (decide (order = true ∧ creditable = true)) ↔
      riderRight true order ∧ creditable) := by
  cases order <;> cases creditable <;> simp [afterDivorce, riderRight, residentStatement]

def agingTrust (appointed qualified reviewed : Bool) (externalPart : Nat) : Prop :=
  appointed ∧ qualified ∧ reviewed ∧ externalPart = 0

--@ 38295 38391 | 合格老人委员会受托团体寿险即使尚未等满常规备案期也可走独立审核，外部代付保费会阻断此支 | 已列明人群条件、适格委员会指派且合同核准；普通组寿险无书面提前批准，不评其他形式审查
theorem agingTrustGate (day sponsored : Nat) (h : day < 30) :
    ¬ waiting day false false ∧
    (agingTrust true true true sponsored ↔ sponsored = 0) := by
  simp [waiting, agingTrust]
  omega


abbrev employerAnnuity (allClass employerPays plan403 : Bool) : Prop :=
  allClass ∧ employerPays ∧ plan403 = false
abbrev employerGroupLife (employerPays individualSelect : Bool) (service excluded pensionMin : Nat) : Prop :=
  employerPays ∧ individualSelect = false ∧ (excluded = 0 ∨ service < max 12 pensionMin)
abbrev atypicalReview (interest acquisition administration reasonable holder insured : Bool) : Prop :=
  interest ∧ (acquisition ∨ administration) ∧ reasonable ∧ (holder ∨ insured)

--@ 38379 38380 38389 38390 | 雇主不出资且仅成员缴费时，普通两类定义的直接雇主出资条件均落空，其他组别路径仍须公共利益、经济性与合理给付三项齐备 | 雇主本人为持有人，非403(b)，无其他列举组别；仅比较新组别审核与保费来源，不推定通过审查后自动获准发行
theorem memberFunded (interest acquisition administration reasonable : Bool) :
    ¬ employerAnnuity true false false ∧
    ¬ employerGroupLife false false 12 0 0 ∧
    (atypicalReview interest acquisition administration reasonable false true ↔
      interest ∧ reasonable ∧ (administration ∨ acquisition)) := by
  simp [employerAnnuity, employerGroupLife, atypicalReview]
  grind

--@ 38389 | 仅按年资分组且要排除一人时，满一年仍可排除仅当关联养老金计划要求更长且该人尚未满足 | 月数，雇主出资、无个人选择、其他条件合规
theorem serviceExclusion (months plan : Nat) (h : 12 ≤ months) :
    (employerGroupLife true false months 1 plan ↔ months < plan) := by
  simp [employerGroupLife]
  omega

abbrev variableAllocation (pension written assignedG : Bool) : Prop :=
  (pension ∧ written) ∨ assignedG
abbrev spreadLimit (combined stock : Nat) (diversified : Bool) : Prop :=
  combined ≤ 1000000 ∨ diversified ∨ 10 * stock ≤ combined
abbrev planSource (qualified : Bool) (assets : Nat) : Prop :=
  qualified ∨ 25000000 < assets

--@ 38385 38386 38387 38388 | 合格雇员福利计划无需越过普通项目2500万门槛，养老金书面分账不等于纳入G；两类分账合并后方越过百万并触发单一股票超限 | F书面养老金分账及独立G变额业务，不是该养老金转入G；同公司只有两账户，每户≤百万，非开放分散例外，投资时整数美元
theorem aggregateAllocation (f g stock assets : Nat) (hf : f ≤ 1000000) (hg : g ≤ 1000000)
    (ha : assets ≤ 25000000) :
    planSource true assets ∧ ¬ planSource false assets ∧
    variableAllocation true true false ∧ variableAllocation false false true ∧
    spreadLimit f stock false ∧ spreadLimit g stock false ∧
    (¬ spreadLimit (f + g) stock false ↔ f + g > 1000000 ∧ 10 * stock > f + g) := by
  simp [planSource, variableAllocation, spreadLimit]
  omega

abbrev loanRate (adjustable : Bool) (market cashRate charge : Nat) : Prop :=
  charge ≤ if adjustable then max market (cashRate + 100) else 800
abbrev annuityMeaning (exception context : Bool) : Prop :=
  exception = false ∧ context = false
abbrev groupLoanMandate (years : Nat) (isGroupLife conflict : Bool) : Prop :=
  3 ≤ years ∧ ¬ (isGroupLife ∧ conflict)

--@ 38384 38396 38398 38404 | 普通定额保单满三年贷款权不得覆盖团寿险免贷款规定，另团体年金已约定贷款时可调整上限允许超过8%的准确条件 | §142(11)年金合同含贷款，非变额且语境无相反，取基点、两月前月均和现金价值利率；个人保单其余手续具备
theorem loanPriority (years market cash : Nat) (h : years ≥ 3) :
    groupLoanMandate years false true ∧ ¬ groupLoanMandate years true true ∧
    annuityMeaning false false ∧ ¬loanRate false market cash 801 ∧
    (loanRate true market cash 801 ↔ market ≥ 801 ∨ cash ≥ 701) := by
  simp [groupLoanMandate, annuityMeaning, loanRate]
  omega

abbrev supportProtection (support208 support209 support273 : Bool) : Prop :=
  ¬ (support208 ∨ support209 ∨ support273)
abbrev rightsTransfer (granted contractOK : Bool) : Prop := granted ∧ contractOK

--@ 38382 38394 38395 | 团寿险授权受让指定受益人权不消除普通债务免执行，团年金及团寿险均不能仅靠该免执行条款对抗指定扶养令 | 同一人兼为员工和年金领取人，扶养令类型穷尽三种章号，未判断其他执行抗辩
theorem supportAndAssignment (a b c : Bool) :
    rightsTransfer true true ∧ supportProtection false false false ∧
    (¬supportProtection a b c ↔ a ∨ b ∨ c) := by
  cases a <;> cases b <;> cases c <;> decide

abbrev memberVote (holder participating elected : Bool) : Nat :=
  if holder && (participating || elected) then 1 else 0

--@ 38383 38397 38416 | 同一雇主持有分红团体年金和非分红团寿险，后者是否选择赋权决定总票数，员工个人仍无票 | 同一州内互助寿险公司，按两合同分别计算、不含再保，额外递延利息不改变非分红性质
theorem holderVotes (elected : Bool) :
    memberVote true true false + memberVote true false elected = (if elected then 2 else 1) ∧
    memberVote false true true + memberVote false false elected = 0 := by
  cases elected <;> decide

abbrev convertPrivilege (jobEnd : Bool) (priorYears : Nat) : Prop := jobEnd ∨ priorYears ≥ 5
def delayedDeadline (given : Nat) := if given < 90 then given + 15 else 90
abbrev payrollWithdrawal (days : Nat) (copy : Bool) : Prop := 60 ≤ days ∧ copy

--@ 38391 38392 | 整组停保前连续五年门槛与个人离职不同，16至89日迟告下十五日延长期何时跨出三十一日保障期 | 指明原转换期31日，取迟告≥17日，排除第90日通知争义与未告，转换选择延长不推断保障随延
theorem groupConversion (years given : Nat) (lo : 17 ≤ given) (hi : given < 90) :
    convertPrivilege true years ∧ (¬ convertPrivilege false years ↔ years < 5) ∧
    31 < delayedDeadline given ∧ (90 < delayedDeadline given ↔ 75 < given) := by
  simp [convertPrivilege, delayedDeadline, hi]
  omega

--@ 38392 38399 | 同日书面送达后十五日延展不能替代公共雇员扣款授权撤回的六十日预告，后者还须副本 | 以迟告第61日开始计算，考察迟告延展终日，分别检验两个程序，不主张扣款继续
theorem payrollLead (copy : Bool) :
    delayedDeadline 61 = 76 ∧ ¬ payrollWithdrawal (delayedDeadline 61 - 61) copy ∧
    (payrollWithdrawal 60 copy ↔ copy) := by
  cases copy <;> decide

abbrev rewriteAmount (original application stamped old comparable new : Nat) : Prop :=
  original ≤ stamped ∧ stamped ≤ application ∧
    (stamped < application → new ≤ max old comparable)
abbrev olderRegime (stamped change : Nat) : Prop := stamped < change

--@ 38400 38405 38407 | 申请日已过新制而重写保单日期仍落在旧制，按票面签发日分流，回溯金额受原额与同费可购额较高值约束 | 仅同公司寿险应持有人要求、当日完成、以重写载明日期为发行日，change为§144½生效点参数
theorem rewrittenDate (original application stamped change old same new : Nat)
    (lo : original ≤ stamped) (hi : change ≤ application) :
    (rewriteAmount original application stamped old same new ∧ olderRegime stamped change ↔
      stamped < change ∧ (new ≤ old ∨ new ≤ same)) := by
  unfold rewriteAmount olderRegime
  omega

abbrev surplusTerms (start : Nat) (depends : Bool) : Prop :=
  start ≤ 3 ∧ (depends → start < 3)
abbrev safetyBase (reserve held : Nat) : Prop := 5 * held ≤ max reserve 500000

--@ 38402 38403 38416 | 同时发行分红与非分红保单时，第三周年才开始不得再附续缴条件；原安全基金超过一般基准可保留但无通常增资空间 | 州内寿险，按年分配、无特殊例外，排除担保股附加额、市价差及特许，无递延分红余积
theorem participatingSurplus (held reserve extra : Nat) (h : ¬safetyBase reserve held)
    (p : 0 < extra) :
    surplusTerms 2 true ∧ surplusTerms 3 false ∧ ¬surplusTerms 3 true ∧
    ¬safetyBase reserve (held + extra) ∧ held > 100000 ∧ held * 5 > reserve := by
  unfold surplusTerms safetyBase at *
  simp
  omega

def legacyCash (industrial : Bool) (years day : Nat) : Prop :=
  day ≤ 60 ∧ 3 ≤ years ∧ (industrial → 5 ≤ years)
def laterCash (industrial : Bool) (years day : Nat) : Prop :=
  years ≥ (if industrial then 5 else 3) ∧ day ≤ 60
abbrev industrialMail (years : Nat) (resident paidHere : Bool) : Prop :=
  years ≥ 3 ∧ (resident ∨ paidHere)

--@ 38405 38406 38407 38411 38412 | 签发日分流的新旧现金退保年限和60日门槛相同，工业寿险满三未满五年可已经触发六个月通知 | 共同适用域，违约后在世且书面总部申请并交还保单，符合旧制地区、现制非例外；工业寿险有未自行选择的不没收利益
theorem surrenderAndMail (years d : Nat) (industrial resident paidHere : Bool) (h : d ≤ 60) :
    (legacyCash industrial years d ↔ laterCash industrial years d) ∧
    (industrialMail years resident paidHere ∧ ¬ laterCash true years d ↔
      3 ≤ years ∧ years < 5 ∧ (resident ∨ paidHere)) := by
  cases industrial <;> simp [legacyCash, laterCash, industrialMail, h] <;> grind

abbrev oldIndustrial (issue cents : Nat) : Prop := issue ≤ 1911 ∧ cents ≤ 50
abbrev oldUnsettledNotice (issue cents lapseDays : Nat) : Prop :=
  oldIndustrial issue cents ∧ lapseDays ≤ 90

--@ 38410 38412 | 1911年末以前州内工业保单退保未结90日寄告与满三年违约通知有独立条件 | 固定按周缴费且确有未结退保价值，违约日为外州居民、前次在州外付款，只比较所载条款触发，不回推历史适用法
theorem weeklyLegacyNotice (issue cents years : Nat) :
    ¬industrialMail years false false ∧
    (oldUnsettledNotice issue cents 90 ↔ issue ≤ 1911 ∧ cents ≤ 50) ∧
    ¬oldUnsettledNotice issue cents 91 := by
  simp [oldUnsettledNotice, industrialMail, oldIndustrial]

abbrev annuityPaidUp (retirementGroup ira ceased consent : Bool) : Prop :=
  (¬retirementGroup ∨ ira) ∧ (ceased ∨ consent)

--@ 38379 38409 | 雇主全员共缴团年金可属团年金定义又在新制不没收条款之外，408个人账户例外恢复该路径 | 非403(b)，退休计划，仅依§144A½的保单类型已选该制、不含(m)其余排除、固定递延年金尚未给付
theorem retirementCarveout (ira ceased consent : Bool) :
    employerAnnuity true true false ∧
    (annuityPaidUp true ira ceased consent ↔ ira ∧ (ceased ∨ consent)) := by
  simp [employerAnnuity, annuityPaidUp]

def benefitsCeiling (annuity disability : Nat) :=
  min 300000 (min annuity 250000 + min disability 300000)

--@ 38413 | 同一生命年金现值达到25万后，加上收入失能超过5万即出现独立封顶求和高估 | 仅法定限额，适格同一破产成员公司、无其他给付或医疗特别上限、无更低合同限额
theorem oneLifeCap (annuity disability : Nat) (h : annuity ≥ 250000) :
    (benefitsCeiling annuity disability < min annuity 250000 + min disability 300000 ↔
      disability > 50000) := by
  unfold benefitsCeiling
  omega

abbrev unclaimedSeven (months : Nat) (known beneficiaryMA insuredMA : Bool) : Prop :=
  84 ≤ months ∧ (if known then beneficiaryMA else insuredMA)
abbrev abandonmentThree (months : Nat) : Prop := 36 < months

--@ 38417 40808 | 实际到期且记录明确的未领寿险款，逾三年推定遗弃和满七年本章特别定义恰在第37至83个月末分离 | 比较两章制度谓词，§1A适用，非本人受益人地址未知、被保人最后地址州内，持续未领未付，无跨州旧付款，不主张可等七年
theorem differentDormancy (months : Nat) :
    (abandonmentThree months ∧ ¬unclaimedSeven months false false true ↔
      37 ≤ months ∧ months ≤ 83) := by
  simp [abandonmentThree, unclaimedSeven]
  omega

abbrev deemedMaturity (atLimit inForce recent : Bool) : Prop :=
  atLimit ∧ inForce ∧ recent = false

--@ 38417 40808 | 未提供死亡实证且到表定极限年龄时仍有效，近三年书面联系或列举活动会阻却200A该路径 | 有关人活动均按公司记录判断，仅比较两条视为到期分支，不预断其他实际到期
theorem activityAtLimit (a active recent : Bool) :
    (a ∧ active ∧ ¬deemedMaturity a active recent ↔ a ∧ active ∧ recent) := by
  cases a <;> cases active <;> cases recent <;> decide

abbrev aprilTimely (offset allowance : Nat) : Prop :=
  allowance ≤ 60 ∧ offset ≤ allowance
abbrev septemberTransfer (decMonths : Nat) (resolved : Bool) : Prop :=
  unclaimedSeven decMonths true true false ∧ resolved = false
abbrev stateCustody (transferred : Bool) := transferred = true

--@ 38417 38418 38419 38420 | 十二月末入表年金款即使四月申报获足额延期，报告后已有人领取则九月不移交，也无该移交的保管免责 | 满七年地址确定，四月一日后整日偏移，州库有因批准，假设依法按未结余额移交，无其他制度提前移交
theorem transferAndRelief (age offset : Nat) (resolved : Bool) (h : age ≥ 84) :
    (aprilTimely offset 60 ↔ offset ≤ 60) ∧
    (septemberTransfer age resolved ↔ ¬resolved) ∧
    (stateCustody (!resolved) ↔ ¬resolved) := by
  cases resolved <;> simp [aprilTimely, septemberTransfer, stateCustody, unclaimedSeven, h]

abbrev inspectPetition (reasonable refusal : Bool) : Prop := reasonable ∧ refusal
abbrev deliveryPetition (belief : Bool) : Prop := belief

--@ 38418 38421 | 拒查记录的法院请求与认为扣留漏报而须请求交款可以独立触发 | 合理时间及通知，无推定迟报即构成财政主管确信；仅法院请求义务
theorem petitionsDistinct (refusal belief : Bool) :
    ((inspectPetition true refusal ∧ ¬deliveryPetition belief) ∨
      (deliveryPetition belief ∧ ¬inspectPetition true refusal) ↔ refusal ≠ belief) := by
  cases refusal <;> cases belief <;> decide


abbrev applianceContract (separate duration auto : Bool) : Prop :=
  separate ∧ duration ∧ auto = false
abbrev coercedSale (loan sale recommendedOnly : Bool) : Prop :=
  (loan ∨ sale) ∧ recommendedOnly = false

--@ 38423 38427 38432 | 普通家电定期另费维修保障不是附带保修，强制随贷款购买有别于单纯推荐；汽车合同另排除 | 家庭自用实物、因正常磨损维修，非公用事业等豁免，其他法无禁止推荐
theorem warrantyTying (car separatelyCharged : Bool) :
    (applianceContract separatelyCharged true car ∧ coercedSale true false false ↔
      separatelyCharged ∧ car = false) ∧ ¬coercedSale false false true := by
  simp [applianceContract, coercedSale]

abbrev paidBacking (capital written : Nat) : Prop :=
  15000000 ≤ capital ∨ (10000000 ≤ capital ∧ capital < 15000000 ∧ written ≤ 3 * capital)
abbrev reserveBacking (net reserve deposit : Nat) : Prop :=
  2 * net ≤ 5 * reserve ∧ net ≤ 20 * deposit ∧ 25000 ≤ deposit

--@ 38424 | 赔偿保险资本不足1500万且保费超过三倍时仍有独立准备金路线，押金按最低额时精确到50万元 | §149N(d)承保人持续资本加盈余，文书齐备，第二路线基数取毛收减赔款，第三路线不适用
theorem serviceSecurity (capital written net reserve : Nat)
    (h : capital < 15000000) (e : 3 * capital < written) :
    (paidBacking capital written ∨ reserveBacking net reserve 25000 ↔
      net ≤ 500000 ∧ 2 * net ≤ 5 * reserve) := by
  unfold paidBacking reserveBacking
  omega

abbrev serviceVoid (mail original claimed : Bool) (day : Nat) : Prop :=
  original ∧ claimed = false ∧ day ≤ (if mail then 20 else 10)
abbrev cancellationMail (lead : Nat) (unpaid falseInfo breach : Bool) : Prop :=
  unpaid ∨ falseInfo ∨ breach ∨ lead ≥ 5

--@ 38424 38426 | 邮寄相对现场返还增加十日，提供人主动撤销通常须提前五日，不能拿撤销预告天数代替返还期 | 原始购买人未索赔无加长，邮寄以寄出为起点；例外限未付款、重大失实及与产品有关的重大违约
theorem serviceReturn (day : Nat) (breach : Bool) :
    (serviceVoid true true false day ∧ ¬serviceVoid false true false day ↔ 11 ≤ day ∧ day ≤ 20) ∧
    (cancellationMail 4 false false breach ↔ breach) := by
  simp [serviceVoid, cancellationMail]
  omega

abbrev directApplication (issued termination elapsed : Nat) (unmet : Bool) : Prop :=
  issued < termination ∧ elapsed > 60 ∧ unmet
abbrev premiumReceived (consumerPaid remitted : Bool) : Prop := consumerPaid ∨ remitted

--@ 38425 38429 38430 | 赔偿险终止前已签服务合同，消费者已付款即视收保费，损失证明后持续不履行逾60日可直接申请 | 终止已通知主管，不含同日签约争议，仅承保服务，不免保险人代位追索
theorem reimbursementSurvives (start stop elapsed : Nat) (h : start < stop) :
    premiumReceived true false ∧
    (directApplication start stop elapsed true ↔ 61 ≤ elapsed) := by
  simp [premiumReceived, directApplication, h]
  omega

abbrev keepServiceFile (closed discharged : Bool) (months : Nat) : Prop :=
  if closed then discharged = false else months < 12
abbrev orderHeld (requestDay : Nat) (final : Bool) : Prop := requestDay ≤ 20 ∧ final = false

--@ 38428 38431 | 停业后即使普通一年留档期已满，未获主管认证仍留档；及时要求听证只暂停命令 | 停业未获全部履行认证，主管命令相关听证已申请，未终结
theorem closedFiles (months requestDay : Nat) (h : months ≥ 12) :
    keepServiceFile true false months ∧ ¬keepServiceFile false false months ∧
    (orderHeld requestDay false ↔ requestDay ≤ 20) := by
  simp [keepServiceFile, orderHeld]
  omega

def maxSimilar (n : Nat) := min (500 * n) 10000
def retained (renewals fine : Nat) := min (600 * renewals + fine) 100000
abbrev ruleBudget (requested renewals fine : Nat) (authorized : Bool) : Prop :=
  authorized ∧ requested ≤ retained renewals fine

--@ 38424 38431 38433 38434 | 同类20项以上按最高额收罚，150次登记恰使可留存额触顶，之后即使新增收入也不能以此再扩充规则制定经费 | 初登或三年续期每次600，无其他来源，罚额取裁量上限且均实收；仅§149M至V实施规则可用资金上界
theorem ruleRevenue (n registrations : Nat) (h : n ≥ 20) :
    (ruleBudget 100000 registrations (maxSimilar n) true ↔ registrations ≥ 150) ∧
    ¬ruleBudget 100001 registrations (maxSimilar n) true ∧
    ¬ruleBudget 1 registrations (maxSimilar n) false := by
  simp [ruleBudget, retained, maxSimilar]
  omega


abbrev foreignParticipating (classCharter licensed charterPermission homeLaw : Bool) : Prop :=
  classCharter ∧ licensed ∧ (charterPermission ∨ homeLaw)
abbrev retaliation (current : Bool) (there here : Nat) : Prop := current ∧ there > here

--@ 38437 38439 38448 | 他州法律可补足分红专项授权但不能补足业务类别缺照，外州超额负担也只在该州规则存续时对等适用 | 他州股份公司，既有章程列该业务类别，无分红特别授权，单一同类费用比较
theorem foreignBusiness (licensed current : Bool) (there here : Nat) :
    (foreignParticipating true licensed false true ∧ retaliation current there here ↔
      licensed ∧ current ∧ here < there) ∧ ¬ foreignParticipating false true true true := by
  simp [foreignParticipating, retaliation]

abbrev foreignLifeTest (years first second : Nat) (record other : Bool) : Prop :=
  other ∧ (3 ≤ years ∨ (50 < first ∧ 50 < second ∧ record))

--@ 38438 38441 | 他州新寿险公司两层逐层多数可免三年发行经历，不能代替章程财表和资本等准入条件 | 整数表决权百分比，合格母公司自身满足首段，record 为主管认定州内三年经营满意，other为适用§151条件及财务门槛
theorem indirectParent (first second : Nat) (record other : Bool) :
    (foreignLifeTest 2 first second record other ↔
      51 ≤ first ∧ 51 ≤ second ∧ record ∧ other) ∧
    foreignLifeTest 0 60 60 true true ∧ ¬foreignLifeTest 0 60 60 true false := by
  simp [foreignLifeTest]
  grind

abbrev statutoryAgent (power duplicate paid criminal : Bool) : Prop :=
  power ∧ duplicate ∧ (paid ∨ criminal)

--@ 38401 38438 38442 | 委任主管送达且交双份后，仅刑事程序可免同时付费，免缴不能替代双份 | §151第三款送达途径，适用该项收费的程序，无其他豁免
theorem processCopies (paid criminal : Bool) :
    (statutoryAgent true true paid criminal ↔ paid ∨ criminal) ∧
    ¬ statutoryAgent true false paid true := by
  simp [statutoryAgent]

abbrev alienLifeFund (fund value debt : Nat) : Prop :=
  400000 ≤ fund ∧ value - debt ≤ fund
abbrev approvedTrustee (us director approved filed : Bool) : Prop :=
  us ∧ director ∧ approved ∧ filed
abbrev depositReturn (ceased free written : Bool) : Prop := ceased ∧ free ∧ written

--@ 38441 38443 38444 | 境外寿险保单净值扣债若低于四十万美元仍受保底约束，合格受托持有此项资金不自动解除另存的§155保证金 | 只验足额与受托资格，受托人为美国公司且董事任命、主管核准、文件已交；独立§155存款在本州，无超额替换等情形
theorem alienDeposit (value debt fund : Nat) (h : value ≤ debt + 400000) :
    (alienLifeFund fund value debt ↔ 400000 ≤ fund) ∧
    approvedTrustee true true true true ∧ ¬depositReturn true true false := by
  simp [alienLifeFund, approvedTrustee, depositReturn]
  omega

abbrev stopForeign (life impaired suspended : Bool) : Prop := (life = false ∧ impaired) ∨ suspended
abbrev warProtection (authorized issuedToResident overseas : Bool) : Prop :=
  authorized ∧ issuedToResident ∧ overseas

--@ 38445 38447 | 境外公司停照后不论险种须停发，先前向居民合法签发的合同仍不因两国战争而当然失效 | 发行时获准，后依§5停照未恢复；只判战争事由，资本不足分支不及寿险
theorem wartimeSuspension (life impaired : Bool) :
    stopForeign life impaired true ∧ warProtection true true true ∧
    ¬stopForeign true impaired false := by
  simp [stopForeign, warProtection]

abbrev marinePlacement (assets : Nat) (normal168 specialFinding : Bool) : Prop :=
  (assets ≥ 1000000 ∧ normal168) ∨ specialFinding
abbrev alienExcess (day need available placed : Nat) (approved disclosure : Bool) : Prop :=
  approved ∧ disclosure ∧ day ≤ 20 ∧ available < need ∧ placed = need - available

--@ 38450 38499 | 海运普通未授权承保百万门槛可有听证特许，另非海运境外特殊经纪只保差额仍须20日内具结 | 两项独立申请，海运仅资产不足、无不当转保，特许含书面认定全部要件；后项穷尽本地能力且其余§168条件齐
theorem unauthorizedPlacement (assets day need available : Nat)
    (h : assets < 1000000) (more : available < need) :
    ¬marinePlacement assets true false ∧ marinePlacement assets true true ∧
    (alienExcess day need available (need - available) true true ↔ day ≤ 20) ∧
    ¬alienExcess day need available (need - available + 1) true true := by
  simp [marinePlacement, alienExcess, more]
  omega

abbrev printedViolation (outside solicits : Bool) : Prop := outside = false ∧ solicits
abbrev publishWarning (issued induces : Bool) : Prop := issued ∨ induces

--@ 38451 38452 | 州外印发但向州内邮寄招揽的期刊即使落在印刷禁令例外，仍可触发主管公告裁量 | 无照外地保险公司，以主管认定招揽、未实际签发为限，非广播
theorem warningDespiteExemption (outside : Bool) :
    (publishWarning false true ∧ ¬printedViolation outside true ↔ outside) := by
  cases outside <;> decide

abbrev mexicoCompany (prior usAuto mx : Bool) : Prop := prior ∧ usAuto ∧ mx
abbrev mexicoBroker (resident license mx : Bool) : Prop := resident ∧ license ∧ mx
def mexicoLevy100 (gross returned : Nat) := 4 * (gross - returned)

--@ 38453 38454 | 墨西哥用车原美国保单关系限制公司代理路径，不列为持牌经纪路径条件；按净保费4%时退费每25元少1元 | 美国居民，合格美墨保险人和牌照、同两类保障，分别记账一月宣誓申报；金额放大百倍，按4%乘净额释读
theorem mexicoDifference (prior : Bool) (gross returned : Nat) (h : returned + 25 ≤ gross) :
    (mexicoBroker true true true ∧ ¬mexicoCompany prior true true ↔ ¬prior) ∧
    mexicoLevy100 gross returned = mexicoLevy100 gross (returned + 25) + 100 := by
  simp [mexicoCompany, mexicoBroker, mexicoLevy100]
  omega

abbrev eligibleBranch (alien domesticStock principalHere prior : Bool) (percent : Nat) : Prop :=
  alien ∧ domesticStock ∧ principalHere ∧ prior ∧ percent = 100
abbrev signedBranch (foreignLaw board executive secretary withSeal : Bool) : Prop :=
  foreignLaw ∧ board ∧ executive ∧ secretary ∧ withSeal
abbrev mayFinalize (copies prejudice : Bool) : Prop := copies ∧ prejudice = false
abbrev branchTakesEffect (approved filed : Bool) : Prop := approved ∧ filed

--@ 38456 38457 38458 | 外国保险人美分支转本州须由本州股份保险公司承接，逐级多数不足以代替全资和双方签立程序 | 州内总办、已事前书准，外方法合规、本方董事同意、董事长以外由副总裁签署并副秘书见证盖章
theorem branchOwnership (percent : Nat) (attested : Bool) :
    (eligibleBranch true true true true percent ∧ signedBranch true true true attested true ↔
      percent = 100 ∧ attested) ∧ ¬eligibleBranch true false true true 100 := by
  simp [eligibleBranch, signedBranch]

--@ 38458 38459 38460 | 规范签署仍须提交核证决议与无重大不利认定，准许完成后另交转让承接文件方生继受效果 | 其他条件满足，批准本属裁量；仅测尚未提交核证转让文件的时序
theorem approvalIsNotTransfer (adverse filed : Bool) :
    (signedBranch true true true true true ∧ mayFinalize true adverse ↔ ¬adverse) ∧
    (branchTakesEffect true filed ↔ filed) ∧ ¬ branchTakesEffect false true := by
  cases adverse <;> cases filed <;> decide

abbrev counterSolicitation (licensed onsite supervised : Bool) : Prop :=
  licensed ∨ (onsite ∧ supervised)
abbrev collectionOnly (solicits negotiates : Bool) (fee total : Nat) : Prop :=
  solicits = false ∧ negotiates = false ∧ 20 * fee ≤ total

--@ 38461 38490 | 单收保费5%恰落免照线上，参与招揽即失此路线但店内受监督雇员仍可依另一条 | 财产险，无其他无照事由，监督含持牌人即时指示，未处理签单授权
theorem collectionThreshold (amount : Nat) (onsite : Bool) :
    collectionOnly false false amount (20 * amount) ∧
    ¬collectionOnly true false amount (20 * amount) ∧
    (counterSolicitation false onsite true ↔ onsite) ∧
    ¬collectionOnly false false (amount+1) (20 * amount) := by
  simp [collectionOnly, counterSolicitation]

abbrev adjusterRole (paid usualLawyer : Bool) : Prop := paid ∧ usualLawyer = false
abbrev adjusterApplication (age photos ageOfPhoto : Nat) (exam reciprocity : Bool) : Prop :=
  age ≥ 21 ∧ photos = 2 ∧ ageOfPhoto ≤ 60 ∧ exam ∧ reciprocity

--@ 38461 38504 | 受偿代表业主协商财损可属公共理算人，但满21岁与近期双照另为发照要件 | 非律师通常执业，适格书面具誓、费用背景材料全、州外有互惠；仅资格门槛不承诺发证
theorem adjusterPapers (age days : Nat) :
    adjusterRole true false ∧ ¬adjusterRole true true ∧
    (¬adjusterApplication age 2 days true true ↔ age < 21 ∨ days > 60) := by
  simp [adjusterRole, adjusterApplication]
  omega

abbrev directBillCancel (decline caused : Bool) : Prop := decline ∧ caused
abbrev cancellationTime (advance challenge : Nat) : Prop := 180 ≤ advance ∧ challenge ≤ 15

--@ 38464 38488 | 独立住宅财险代理拒绝直收而遭取消业务簿，给足180日解除代理预告仍不能消除因果禁止 | 同时取消代理及业务簿，适用普通书面预告，15日内可书面提请三人审议，无另列例外
theorem directBilling (advance challenge : Nat) :
    directBillCancel true true ∧ ¬directBillCancel true false ∧
    (cancellationTime advance challenge ∧ challenge > 14 ↔ 180 ≤ advance ∧ challenge = 15) := by
  simp [directBillCancel, cancellationTime]
  omega

abbrev band (base paid : Nat) : Prop := 9*base ≤ 10*paid ∧ 10*paid ≤ 11*base
abbrev commissions (one two : Nat) : Prop := band 100 one ∧ band 100 two ∧ one + two = 200

--@ 38465 38466 | 两名代理各自浮动合规仍可能合计短付，恰足总额时给定一人便唯一决定另一人 | 两条规定分别检验±10%和合计足额文字，固定两份同基数100、独立代理、无额外奖金，不推定不同费率制度同时适用
theorem jointCommissions (first second : Nat) :
    (commissions first second ↔ 90 ≤ first ∧ first ≤ 110 ∧ second = 200 - first) ∧
    band 100 90 ∧ ¬ commissions 90 90 := by
  unfold commissions band
  omega

abbrev bankUse (proof marketing underwriting solicit : Bool) : Prop :=
  proof ∧ (marketing ∨ underwriting ∨ solicit)
abbrev premiumDue (deliveryEnd effectiveEnd day : Nat) : Prop :=
  max deliveryEnd effectiveEnd + 50 ≤ day

--@ 38467 38488 | 银行因保险证明获得资料不得营销；独立代理被要求结算的最早时点取交付与生效月份月底较迟者后50日 | 同一独立美式代理签发火险，分开检验两种取得资料后的使用和付款行为；无雇佣关系
theorem agencyRecords (delivery effective day : Nat) :
    bankUse true true false false ∧
    (premiumDue delivery effective day ↔ delivery + 50 ≤ day ∧ effective + 50 ≤ day) := by
  simp [bankUse, premiumDue]
  omega

abbrev industrialCut (years : Nat) (converted : Bool) : Prop := 3 ≤ years ∧ converted
abbrev conservation (bonus : Bool) (apart : Nat) : Prop := bonus ∧ apart ≤ 3

--@ 38491 38411 | 工业寿险三四年即转缴清时虽未满旧制现金五年，仍不得扣既有失效佣金；新单首佣另看三月替换约定 | §146旧制适格保单、同一人先解旧单、有保全奖励及相应合同，不推断新单当然扣佣
theorem existingCommission (years apart : Nat) :
    (industrialCut years true ∧ ¬legacyCash true years 20 ∧ conservation true apart ↔
      3 ≤ years ∧ years < 5 ∧ apart ≤ 3) := by
  simp [industrialCut, legacyCash, conservation]
  omega

abbrev producerFeeWaiver (residentVet blind proof : Bool) : Prop := (residentVet ∨ blind) ∧ proof
abbrev receiverRequest (revoked hazardous : Bool) : Prop := revoked ∨ hazardous
abbrev employmentBlock (revoked approval : Bool) : Prop := revoked ∧ approval = false

--@ 38495 38497 | §162M证费减免不解除撤证后再受雇须批准；危险性可独立支持申请接管 | 同一州内退伍军人有身份证明，后依法撤证，接管仅申请裁量
theorem waiverBeforeRevocation (approval : Bool) :
    producerFeeWaiver true false true ∧ receiverRequest false true ∧
    (employmentBlock true approval ↔ ¬approval) := by
  cases approval <;> decide

abbrev receiptAgent (forOther negotiating : Bool) : Prop := forOther ∧ negotiating
abbrev fraudPayment (knowing paid promised : Bool) : Prop := knowing ∧ (paid ∨ promised)
abbrev personalPolicy (unlawful unlicensed : Bool) : Prop := unlawful ∧ unlicensed

--@ 38500 38502 38503 | 代客洽保在收款事项视为公司代理不妨碍个人合同责任，故意欺诈仅取得付款义务也可触罚 | 代理人经手非法合同、公司无本州资格，无合法例外，付款义务确由诈术取得
theorem premiumAgency (promised : Bool) :
    receiptAgent true true ∧ personalPolicy true true ∧
    (fraudPayment true false promised ↔ promised) ∧ ¬personalPolicy false true := by
  simp [receiptAgent, personalPolicy, fraudPayment]


abbrev assocPapers (resident duplicate : Bool) (d : Nat) : Prop := resident ∧ duplicate ∧ d ≤ 30
abbrev corporateInfo (responded obstruct : Bool) (d : Nat) : Prop := responded ∧ ¬obstruct ∧ d ≤ 10
abbrev estatePartner (years : Nat) (protectOnly : Bool) : Prop := years ≤ 10 ∧ protectOnly

--@ 38505 38507 | 自愿协会修订信托文书备案三十日与公司受书面索取信息十日不宜共用时限 | 持证团体分别适用，受托人均本州居民，双份原件；公司无阻挠按指定格式答复，起点同日
theorem firmDeadlines (d : Nat) :
    (assocPapers true true d ∧ ¬ corporateInfo true false d ↔ 11 ≤ d ∧ d ≤ 30) := by
  simp [assocPapers, corporateInfo]
  omega

abbrev serviceDemand (registered lastBusiness lastResidence : Bool) : Prop :=
  registered ∧ (lastBusiness ∨ lastResidence)
abbrev partialReissue (revoked total : Nat) (demand : Bool) : Prop :=
  0 < revoked ∧ revoked < total ∧ demand

--@ 38506 38508 38509 | 仅保护遗产权的执行人十年内可留合伙但不列证，一人被撤、尚有列证合伙人时有效书面催交触发换证 | 执行人无执业权，人数仅计列证人员，预付挂号信至记录地址，证件未遗失；新证仅余期
theorem survivingPartners (years active : Nat) (h : active ≥ 1) :
    (estatePartner years true ↔ years ≤ 10) ∧ serviceDemand true false true ∧
    (partialReissue 1 active true ↔ active ≥ 2) ∧ ¬partialReissue 1 1 true := by
  simp [estatePartner, serviceDemand, partialReissue]
  omega

abbrev brokerControl (shares : Nat) (rebut domestic : Bool) : Prop :=
  10 < shares ∧ rebut = false ∧ domestic
abbrev volumeRule (premium priorAssets : Nat) (restricted onlyOutside captive : Bool) : Prop :=
  priorAssets ≤ 20 * premium ∧ ¬(restricted ∧ onlyOutside ∧ captive)

--@ 38514 38515 38516 | 严格逾10%才走控制推定，适用的受控险企保费恰达资产5%即达量，豁免三组条件缺一仍适用 | 只比本州与经认可且有实质类似法的州，未反证亦无另行实际控制认定；上年9月30日认可资产，限定渠道含不按保费计酬
theorem brokerThreshold (shares premium : Nat) (otherState onlyOutside : Bool) :
    (brokerControl shares false (!otherState) ∧ volumeRule premium (20*premium) true onlyOutside true ↔
      11 ≤ shares ∧ ¬otherState ∧ ¬onlyOutside) := by
  cases otherState <;> cases onlyOutside <;> simp [brokerControl, volumeRule] <;> omega

abbrev placementDisclosure (sub direct signed : Bool) : Prop := if sub then signed else direct
abbrev stopPlacement (belief : Bool) : Prop := belief

--@ 38516 38517 38518 | 低于5%不消除另条的关系告知，未及时告知且主管相信违规时可命停止安排业务 | 本州适格受控险企，非控制转经纪时signed含知悉及已告知之签名声明；仅主管可下令
theorem noticeBelowVolume (premium assets : Nat) (h : 20*premium < assets) (signed : Bool) :
    ¬volumeRule premium assets false false false ∧
    (¬ placementDisclosure true false signed ↔ ¬signed) ∧
    ¬placementDisclosure false false true ∧ stopPlacement true := by
  cases signed <;> simp [volumeRule, placementDisclosure, stopPlacement] <;> omega

abbrev holdingOut (licensed publicName different : Bool) : Prop :=
  publicName ∧ (licensed = false ∨ different)
abbrev referral (employee purchase onlyReferral : Bool) : Prop := employee ∧ purchase ∧ onlyReferral
abbrev advisoryTitle (announced adviser : Bool) : Prop := announced ∧ adviser

--@ 38519 38522 38523 | 无照员工纯引荐可付额外引荐费，不产生公开自称经纪权；公开保险顾问头衔另入顾问定义 | 持牌雇主，交易相关介绍，独立考察两种公告，非冒称的单纯介绍，其他法另核
theorem titlesAndReferral (announced : Bool) :
    referral true true true ∧ (holdingOut false announced false ↔ announced) ∧
    (advisoryTitle announced true ↔ announced) ∧ ¬ holdingOut true true false := by
  simp [referral, holdingOut, advisoryTitle]

abbrev primaFacieUse (demand written : Bool) (premium commission offset delivered : Nat) : Prop :=
  demand ∧ delivered + commission + (if written then offset else 0) < premium

--@ 38500 38520 | 为保险人代收的信托款经书面催付，少付恰等其他扣款额时，能否作为挪用初证取决于扣款书面同意 | 合法经营公司，代客经纪收实款，已减佣金且另扣正额，初证不等于定罪
theorem trustShortfall (net commission offset : Nat) (written : Bool) (h : 0 < offset) :
    receiptAgent true true ∧
    (primaFacieUse true written (net + commission + offset) commission offset net ↔ ¬ written) := by
  cases written <;> simp [receiptAgent, primaFacieUse] <;> omega

abbrev adviserTerm (months : Nat) (revoked : Bool) : Prop := months < 36 ∧ revoked = false
abbrev priorAgreement (duplicate retained fee work : Bool) : Prop := duplicate ∧ retained ∧ fee ∧ work
abbrev adviserWriting (qualifying : Bool) : Prop := qualifying = false

--@ 38524 38525 38526 | 顾问证未满三年不足使瑕疵合同可执行，缺签署当时交付副本且无其他合约时仍须出具意见书与收据 | 无撤停未续期，书面合同仅副本条件待定，其余合同合规且在期，已有收费意见，不推断补正使合同可执行
theorem adviceReceipt (months : Nat) (retainedCopy : Bool) (h : months < 36) :
    adviserTerm months false ∧
    (¬ priorAgreement true retainedCopy true true ↔ adviserWriting retainedCopy) := by
  cases retainedCopy <;> simp [adviserTerm, priorAgreement, adviserWriting, h]

abbrev instruction (initial : Bool) (hours ethics : Nat) : Prop :=
  hours ≥ (if initial then 60 else 45) ∧ ethics ≥ 3

--@ 38527 | 初续证60课时和后续45课时之间的差额不受伦理3课时另加影响 | 无豁免或结转，伦理已在总数中，后续为各36月周期
theorem ethicsCounts (hours ethics : Nat) :
    (instruction false hours ethics ∧ ¬instruction true hours ethics ↔
      45 ≤ hours ∧ hours < 60 ∧ 3 ≤ ethics) := by
  simp [instruction]
  omega

abbrev managerStatus (premium surplus : Nat) (claims negotiating : Bool) : Prop :=
  surplus ≤ 20 * premium ∧ (claims ∨ negotiating)
abbrev managerReady (licensed eo contract monthly : Bool) : Prop := licensed ∧ eo ∧ contract ∧ monthly

--@ 38529 38530 38531 | 经理代理在达到上年盈余5%且只处理理赔时也入定义，持牌和过误险仍不能补足季度才结算的合同 | 已为管理业务的代理，无定义排除，按一季直接毛保费，州内风险州内持照公司，结算含付清到款
theorem managerContract (premium surplus : Nat) :
    (managerStatus premium surplus true false ↔ surplus ≤ 20*premium) ∧
    ¬managerStatus premium surplus false false ∧ ¬managerReady true true true false := by
  simp [managerStatus, managerReady]

abbrev annualOpinion (reserves qualified : Bool) : Prop := reserves → qualified
abbrev principalConduct (actsFor conduct : Bool) : Prop := actsFor ∧ conduct
abbrev sanction (count amount : Nat) : Prop := amount ≤ count * 10000

--@ 38532 38533 38534 | 代理代表保险人设准备金，行为归于保险人且另须年度精算意见，归责不抵销代理独立逐项罚款上界 | 无意见、主管已另认定若干独立违规，金额只合并同一行政处罚类型，不含赔偿或176D
theorem attributedReserves (n : Nat) :
    principalConduct true true ∧ ¬annualOpinion true false ∧
    (sanction n 10001 ↔ 2 ≤ n) := by
  simp [principalConduct, annualOpinion, sanction]
  omega

abbrev intermediaryBroker (cedes bind : Bool) : Prop := cedes ∧ bind = false
abbrev brokerHire (office ma similar nonresident : Bool) : Prop :=
  ma ∨ (office = false ∧ (similar ∨ nonresident))
abbrev dualJob (common system : Bool) : Prop := common ∧ system

--@ 38536 38537 38540 | 无约束权的再保分出经纪若仅持类似法州证，可聘路径取决于办公地；同时雇其员工还须共同控制并受集团法约束 | 非分出人职员、已洽再保分出，州内或单一外州办公室，不含特别豁免，仅§177R(A)(B)
theorem brokerOffice (here system : Bool) :
    intermediaryBroker true false ∧ ¬intermediaryBroker true true ∧
    (brokerHire here false true false ∧ dualJob true system ↔ ¬here ∧ system) := by
  cases here <;> cases system <;> decide

abbrev remitted (written : Bool) (elapsed : Nat) : Prop := written ∧ elapsed ≤ 30
abbrev retainedBroker (years : Nat) : Prop := years < 10
abbrev examinerAccess (usable : Bool) : Prop := usable

--@ 38538 38539 38544 | 经纪按30日汇款条款准时结清不终止届满后十年留档，保留但主管不能使用不足 | 书面约定齐备，以收到款日起日数与合同届满后完整年数分别计，主管查阅中
theorem reinsuranceRecords (years : Nat) :
    remitted true 30 ∧ ¬ remitted true 31 ∧
    (retainedBroker years ∧ ¬examinerAccess false ↔ years ≤ 9) := by
  simp [remitted, retainedBroker, examinerAccess]
  omega

abbrev managerialCession (licensed board : Bool) (advance : Nat) : Prop :=
  licensed ∧ board ∧ advance ≥ 30
abbrev retrocession (facultative guidelines : Bool) : Prop := facultative ∧ guidelines

--@ 38537 38541 38542 38543 | 本州再保险人经经理人分保，经理人本州持牌、董事会合同提前30日备案仍不能省去临分转分保指引 | 已核准书面合同，仅按强制临分协议转分保，指引含列明再保人比例及佣金，其他条件满足
theorem retrocessionContract (d : Nat) (guidelines : Bool) :
    (managerialCession true true d ∧ retrocession true guidelines ↔ 30 ≤ d ∧ guidelines) ∧
    ¬managerialCession false true d ∧ ¬retrocession false true := by
  simp [managerialCession, retrocession]

--@ 38534 38543 38545 | 同一违规数量下两类经理人的行政罚款上界一致，逐项新增一项上界增加一万，年度财报不能代替准备金精算意见 | 再保经理人已设准备金，行政罚款均属可处，只比较这两处上界，不推断程序重合或当然累罚
theorem intermediarySanctions (n amount : Nat) :
    (sanction (n + 1) (amount + 10000) ↔ sanction n amount) ∧
    ¬annualOpinion true false := by
  simp [sanction, annualOpinion]
  omega


abbrev receiverReferral (commissioner : Bool) := commissioner = false
abbrev additionalPay (appointedOfficial : Bool) (fee : Nat) : Prop := appointedOfficial → fee = 0
abbrev annualExam (months : Nat) := months ≤ 12

--@ 38546 38547 38549 | 法院指定主管本人接管时仅本薪，免转呈自己账目并未把年度检查文字改成免查 | 倒闭公司，年度检查取十二月周期，可由副职或检查员进行；不推断是否另有利益冲突规则
theorem officialReceiver (fee months : Nat) :
    ¬receiverReferral true ∧ receiverReferral false ∧
    (additionalPay true fee ∧ annualExam months ↔ fee = 0 ∧ months ≤ 12) := by
  simp [receiverReferral, additionalPay, annualExam]

abbrev ordinaryCause (illegal insolvent : Bool) : Prop := illegal ∨ insolvent
abbrev rehabilitable (intrastate reciprocal insolvent : Bool) : Prop :=
  (intrastate ∨ reciprocal) ∧ insolvent
abbrev liquidationDuty (eligible insolvent needed : Bool) : Prop := eligible ∧ insolvent ∧ needed

--@ 38826 38551 38552 | 单纯违法可入§6事由却不在§180B，符合重整对象且主管认为已资不抵债应清算时无须先行重整才申请 | 州内公司仅本州业务，仅比较违法和破产两事由，法院听审后仍有裁量
theorem rehabilitationFirst (needed : Bool) :
    ordinaryCause true false ∧ ¬ rehabilitable true false false ∧
    rehabilitable true false true ∧ (liquidationDuty true true needed ↔ needed) := by
  simp [ordinaryCause, rehabilitable, liquidationDuty]

abbrev domesticAdvice (here : Bool) (d : Nat) : Prop := here ∧ d ≤ 20
abbrev conserveHere (here receiver official seized : Bool) : Prop := ¬here ∧ (receiver ∨ official ∨ seized)

--@ 38553 38554 | 非本州籍保险人财产在其他州被扣足以进入辅助保全事由，不因本地有程序而适用本州籍20日通知条 | 假设依法须任辅助接管，反向州内情形按法定格式向最后地址邮告，自任命起
theorem domicile (here : Bool) :
    domesticAdvice here 20 ∨ conserveHere here false false true := by
  cases here <;> decide

abbrev claimWindow (similar treaty principal ancillary : Bool) (day deadline : Nat) : Prop :=
  (similar ∨ treaty) ∧ (principal ∨ ancillary) ∧ day ≤ deadline

--@ 38550 38555 38558 | 两向互惠清算均可向主接管或存在的辅助接管申报，最后一日均由主程序确定 | 互惠定义两支均含完整法定条件，以本州和对方分别为住所地，限跨州居民申报不裁争议证明地
theorem reciprocalFiling (day deadline : Nat) :
    (claimWindow true false false true day deadline ↔
      claimWindow false true true false day deadline) ∧
    ¬claimWindow true true true true (deadline+1) deadline := by
  simp [claimWindow]

abbrev thirdPartyAllowance (likely proof cause withinLimit : Bool) : Prop :=
  likely ∧ (proof ∨ cause) ∧ withinLimit
abbrev ordinaryContingent (absolute surplus solvent : Bool) : Prop :=
  absolute ∨ (surplus ∧ solvent)

--@ 38556 38557 | 普通或有债权过期仍未确定且无盈余不入分配，责任险第三人有独立准许路径 | 经裁定破产，材料足以推论胜诉、证明无新增请求或法院有因另令，总责任上限满足；不靠清算令后判决
theorem contingentThirdParty (proof cause : Bool) :
    ¬ordinaryContingent false false true ∧
    (thirdPartyAllowance true proof cause true ↔ proof ∨ cause) ∧
    ¬thirdPartyAllowance true proof cause false := by
  simp [ordinaryContingent, thirdPartyAllowance]

abbrev deficiency (claim paid : Nat) (special : Bool) (general other : Nat) : Prop :=
  paid < claim ∧ (special → paid ≤ general ∧ paid ≤ other)

--@ 38550 38559 38560 | 普通担保清偿差额与特别存款差额同时存在时，后者须等普通和其他低配存款组追平 | 普通担保定义排除特别存款，选择先用担保；每类请求额同为100以等额表示同比例
theorem equalization (paid general other : Nat) (h : paid < 100) :
    deficiency 100 paid false general other ∧
    (¬deficiency 100 paid true general other ↔ general < paid ∨ other < paid) := by
  simp [deficiency, h]
  omega

abbrev retainedRule (validIndependent depends : Bool) : Prop := validIndependent ∧ ¬depends

--@ 38561 38559 | 假设别条失效，特别存款等待追平在独立可实施时仍须检验 | 仅可分性反事实，假设其他失效部分不影响特别存款条的识别、处理及适用
theorem independentDistribution (paid general other : Nat) (h : paid < 100) :
    (retainedRule true false ∧ deficiency 100 paid true general other ↔ paid ≤ min general other) := by
  simp [retainedRule, deficiency, h]
  omega

abbrev closeoutStayBar (qualified enforceable : Bool) (days : Nat) : Prop :=
  qualified ∧ enforceable ∧ days > 0
abbrev bankStayBar (party : Bool) (days : Nat) : Prop := party ∧ days > 10

--@ 38550 38562 38563 | 破产下可依法行使的互换终止权与独立住房贷款银行担保权的禁止中止边界相差十天 | 两项独立安排，互换适格金融合同且无银行当事方，银行担保不涉该金融合同；仅比较禁止，不授权中止
theorem stays (days : Nat) :
    (closeoutStayBar true true days ∧ ¬bankStayBar true days ↔ 1 ≤ days ∧ days ≤ 10) := by
  simp [closeoutStayBar, bankStayBar]
  omega

abbrev nationalEmergency (disaster impracticable : Bool) : Prop := disaster ∧ impracticable
abbrev emergencyBoard (active approvedBylaws : Bool) (survivors vps : Nat) : Prop :=
  active ∧ ¬approvedBylaws ∧ (3 ≤ survivors ∨ (survivors = 0 ∧ 3 ≤ vps))
abbrev emergencyFill (survivors votes : Nat) : Prop := 0 < survivors ∧ survivors < 3 ∧ survivors < 2*votes

--@ 38564 38565 38566 | 灾害致难依法运作且无紧急章程，三名副总裁可在董事全无时递补；只剩一名董事反而先用低于法定人数的补缺规则 | 本州公司，三名最资深副职明确，只比较默认三人会议与补缺，已有有效核准章程时排除本默认条
theorem emergencyVacancies (bylaws : Bool) :
    nationalEmergency true true ∧ ¬nationalEmergency true false ∧
    (emergencyBoard true bylaws 0 3 ↔ ¬bylaws) ∧
    ¬emergencyBoard true false 1 3 ∧ emergencyFill 1 1 := by
  cases bylaws <;> decide

abbrev emergencyPlan (active list officeVacant : Bool) : Prop := active ∧ list ∧ officeVacant
abbrev alternatePlace (active resolution : Bool) : Prop := active ∧ resolution

--@ 38564 38567 38568 | 同有应急决议，备用总部可启用时高级职务继任仍须死亡或不能任职条件 | 具备法定紧急状态，董事会事前列优先名单及备用地址，三项职务同处一种状态，无其他自定触发条件
theorem emergencyLocation (incapacity : Bool) :
    alternatePlace true true ∧
    (¬emergencyPlan true true incapacity ↔ ¬incapacity) := by
  simp [alternatePlace, emergencyPlan]

abbrev groupHeading (n : Nat) (approval identified : Bool) : Prop :=
  2 ≤ n ∧ approval ∧ identified
abbrev misleading (oral written : Bool) : Prop := oral ∨ written

--@ 38548 38569 | 获准用共同管理集团名称且明确承保人不能免除口头歪曲条款的独立禁止 | 非列举特别合同，确有惯用集团称谓，失实专指保险条件，非单纯集团名称
theorem headingsAndTerms (companies : Nat) :
    (groupHeading companies true true ∧ misleading true false ↔ 2 ≤ companies) ∧
    ¬groupHeading 2 true false := by
  simp [groupHeading, misleading]

abbrev rebatePair (marine offered accepted : Bool) : Prop × Prop :=
  (¬marine ∧ offered, ¬marine ∧ accepted)
abbrev staffCommission (years amount : Nat) : Prop := 1 ≤ years ∧ amount ≤ 25000

--@ 38570 38571 38572 | 普通非海运险保单外诱因仅要约未接受时双方禁止分离，海运排除另行适用，寿险非代理员工满年佣金例外仍限面额 | 无普通经纪佣金等其他例外，海运不含内陆，寿险取本人在保面额全数请求
theorem rebateOffer (years amount : Nat) :
    (rebatePair false true false).1 ∧ ¬(rebatePair false true false).2 ∧
    ¬(rebatePair true true true).1 ∧ ¬(rebatePair true true true).2 ∧
    (¬staffCommission years amount ↔ years = 0 ∨ 25000 < amount) := by
  simp [staffCommission]
  omega

abbrev depositSwap (consent allowed : Bool) (old new : Nat) : Prop :=
  consent ∧ allowed ∧ old = new

--@ 38573 38443 | 获同意等票面额更换已准证券与返还境外保险人存款有别，未停业仍不得循返还路径 | 本州财政主管持有普通存款，准许更换，独立审查全额取回，不涉超额释放
theorem replacementNotWithdrawal (old new : Nat) :
    (depositSwap true true old new ∧ ¬depositReturn false true true ↔ old = new) := by
  simp [depositSwap, depositReturn]


abbrev importedTerms (homeRequired approved contrary : Bool) : Prop :=
  homeRequired ∧ approved ∧ contrary = false
abbrev enforcementEquity (ag commissioner : Bool) : Prop := ag ∧ commissioner
abbrev issueForfeit (violation special : Bool) (amount : Nat) : Prop :=
  violation ∧ special = false ∧ 50 ≤ amount ∧ amount ≤ 500
abbrev bindingDespiteBreach (issued violation : Bool) : Prop := issued ∧ violation

--@ 38577 38587 38597 38598 | 外州寿险条款虽本州主管批准仍不得抵触本州法，违法签发对公司仍有约束，50至500没收额与依关系提出的衡平救济可并行 | 州内签发、仅一项违规，无专门罚则；检察长依主管提请向高等法院提出，不推断条款逐字可执行
theorem unauthorizedClause (amount : Nat) :
    ¬importedTerms true true true ∧ bindingDespiteBreach true true ∧
    enforcementEquity true true ∧
    (issueForfeit true false amount ↔ 50 ≤ amount ∧ amount ≤ 500) := by
  simp [importedTerms, bindingDespiteBreach, enforcementEquity, issueForfeit]

abbrev renewedSuit (timely injunctionEnd abatement : Bool) (months : Nat) : Prop :=
  timely ∧ (injunctionEnd ∨ abatement) ∧ months ≤ 12

--@ 38578 | 原诉在有效保单期间内及时提起才适用撤销禁令或诉讼终止后一年重诉 | 整月周年节点，原期间届满，仅保单起诉时限
theorem abatement (m : Nat) :
    (renewedSuit true false true m ↔ m ≤ 12) ∧ ¬renewedSuit false true true m := by
  simp [renewedSuit]

abbrev cancellationByMail (receipt paid full : Bool) : Prop := receipt ∧ (paid → full)
abbrev knownPaidPenalty (knows paid full : Bool) (fine : Nat) : Prop :=
  knows ∧ paid ∧ ¬full ∧ 50 ≤ fine ∧ fine ≤ 200

--@ 38579 38580 38581 | 有效邮寄凭证和足额返费不能互换，保费从未付可走通知免返路线，明知已付仍尝试不返可触发首犯罚则 | 分别固定应随通知全返的合同与准先后返还的未付款合同，预付一类邮件、无合意终止、无融资让与
theorem refundNotice (paid receipt : Bool) :
    (cancellationByMail receipt paid false ↔ receipt ∧ ¬paid) ∧
    (knownPaidPenalty true paid false 200 ↔ paid) ∧
    ¬cancellationByMail false paid true := by
  cases paid <;> cases receipt <;> decide

abbrev smallEstate (owed day : Nat) (claim : Bool) : Prop := owed ≤ 10000 ∧ 60 ≤ day ∧ ¬claim
abbrev fullRelease (age : Nat) : Prop := 18 ≤ age

--@ 38582 | 两张保单分开低于一万元不够，合计超额即封闭简易支付，收款满十八岁才有明文免责 | 居民死亡满60日，存活配偶、总部无书面遗产请求、证明满意
theorem aggregateEstate (one two age : Nat) :
    (smallEstate one 60 false ∧ smallEstate two 60 false ∧
      ¬smallEstate (one+two) 60 false ↔ one ≤ 10000 ∧ two ≤ 10000 ∧ 10000 < one + two) ∧
    (¬fullRelease age ↔ age ≤ 17) := by
  simp [smallEstate, fullRelease]
  omega

abbrev strikeGrace (dueDuring : Bool) (afterEnd : Nat) : Prop := dueDuring ∧ afterEnd ≤ 31
abbrev strikeRestore (lapsed eligible authority : Bool) (afterEnd : Nat) : Prop :=
  lapsed ∧ (¬eligible ∨ ¬authority) ∧ afterEnd ≤ 31

--@ 38583 38584 | 两个罢工后三十一日路径起因不同，期内到期违欠的保障与已失效复效不可合并为自动失效再复效 | 雇员代理通常收款，前者因期间欠费不失效，后者另设独立已失效、有不没收价值寿险，罢工经授权终止
theorem strikeConsequences (day : Nat) (eligible authority : Bool) :
    (strikeGrace true day ∧ ¬strikeRestore true eligible authority day ↔
      day ≤ 31 ∧ eligible ∧ authority) ∧ ¬strikeRestore false false false day := by
  cases eligible <;> cases authority <;> simp [strikeGrace, strikeRestore]

abbrev smallReturn (face day : Nat) (dissatisfied surrendered : Bool) : Prop :=
  face < 25000 ∧ day ≤ 10 ∧ dissatisfied ∧ surrendered

--@ 38585 38572 | 面额25000恰落员工佣金上限而不落小额个人寿险十日审阅强制条，减少一元同时入两项 | 同一满年非代理员工本人保单，州内交付，审阅不满意后及时交回原代理，触发即应退费并自始无效
theorem exactlyTwentyFive (amount : Nat) :
    (staffCommission 1 amount ∧ ¬smallReturn amount 10 true true ↔ amount = 25000) ∧
    staffCommission 1 24999 ∧ smallReturn 24999 10 true true := by
  simp [staffCommission, smallReturn]
  omega

def fireVotes (policies : Nat) := min policies 20
def lifeVotes (blocks : Nat) (variableRate : Bool) :=
  min (if variableRate then 1 else 1+blocks) 20
abbrev improperProxy (paid officer uses : Bool) : Prop := paid ∧ officer ∧ uses
abbrev proxyFine (amount : Nat) : Prop := 100 ≤ amount ∧ amount ≤ 300
abbrev residualFine (special : Bool) (amount : Nat) : Prop := ¬special ∧ amount ≤ 500

--@ 38851 38883 38586 38619 | 互助火险每单一票与定额寿险每增五千一票均受20票上限，受薪火险高管禁用代理有专罚不落兜底 | 分别计本州公司，寿险仅一普通分红非变额保单、blocks为首五千以外完整档；高管实际用代理
theorem mutualVotes (blocks : Nat) :
    fireVotes (blocks+1) = lifeVotes blocks false ∧ lifeVotes blocks true = 1 ∧
    (lifeVotes blocks false = 20 ↔ blocks ≥ 19) ∧
    improperProxy true true true ∧ proxyFine 300 ∧ ¬proxyFine 301 ∧ ¬residualFine true 301 := by
  simp [fireVotes, lifeVotes, improperProxy, proxyFine, residualFine]
  omega

abbrev massHealth (response substantial benefitPlan creditorCredit : Bool) : Prop :=
  response ∧ substantial ∧ ¬benefitPlan ∧ ¬creditorCredit
abbrev haltSale (days : Nat) (heard unreasonable : Bool) : Prop :=
  30 ≤ days ∧ heard ∧ unreasonable
abbrev outsideMaterials (group requested : Bool) : Prop := group ∧ requested

--@ 38590 38591 38592 | 邮寄直接回应且个人负担绝大部分费用，外州团险仍有本州材料提供义务；未给足30日听证预告不能依该支成立停售认定 | 向本州居民发售，排除ERISA员工福利及债权人信用保障，停售另须听证并已认定不合理
theorem solicitationAndHearing (days : Nat) (benefitPlan : Bool) :
    (massHealth true true benefitPlan false ∧ outsideMaterials true true ∧
      ¬haltSale days true true ↔ ¬benefitPlan ∧ days < 30) := by
  simp [massHealth, outsideMaterials, haltSale]

abbrev papersBreach (neglect : Bool) (elapsed fine : Nat) : Prop :=
  neglect ∧ elapsed > 30 ∧ 100 ≤ fine ∧ fine ≤ 500
abbrev riderApproval (individual distribution : Bool) : Prop := ¬(individual ∧ distribution)
abbrev combinedPages (approved schedule : Bool) : Prop := approved ∧ schedule

--@ 38593 38595 38596 | 个人请求给付分配附页可免批准不阻碍主管索取样本，获批活页组合仍需报送页目表 | §132寿险，附页适法，书面索取后仍拒交，另核活页组合条件
theorem riderInspection (days : Nat) :
    ¬riderApproval true true ∧ ¬combinedPages true false ∧
    (papersBreach true days 100 ↔ 31 ≤ days) := by
  simp [riderApproval, combinedPages, papersBreach]
  omega

abbrev carNotice (carrier police stolen : Bool) : Prop := carrier ∧ (stolen → police)
abbrev appraisal (dispute : Bool) (d : Nat) : Prop := dispute ∧ d ≤ 60
abbrev approvedSchedule (approved fair : Bool) : Prop := approved ∧ fair
def installmentBase (bill paid : Nat) := bill - paid

--@ 38594 38599 38600 | 车辆物损盗窃须另报警，争额书面请求60日；已批准公平分期也只能以账单日未付余额计息 | 同一车单，分别检验保单必要条款和分期应计基数，已付正额，不合并账单日与收损失证明日
theorem motorInstallments (d bill paid : Nat) (h : 0 < paid) (p : paid ≤ bill) :
    ¬carNotice true false true ∧ (appraisal true d ↔ d ≤ 60) ∧
    approvedSchedule true true ∧ installmentBase bill paid < bill := by
  simp [carNotice, appraisal, approvedSchedule, installmentBase]
  omega

abbrev sharedDirector (less monopoly : Bool) : Prop := less ∨ monopoly
abbrev investmentBarrier (otherOK less monopoly : Bool) : Prop := ¬otherOK ∨ less ∨ monopoly

--@ 38601 38602 | 同一董事与持有其他保险人股份的竞争不利标准相同，投资若另受§§63至68阻却则准确差集可分离 | 本州保险公司，固定两行为竞争效果相同，仅本组限制
theorem interlocks (ok less monopoly : Bool) :
    (investmentBarrier ok less monopoly ∧ ¬sharedDirector less monopoly ↔
      ¬ok ∧ ¬less ∧ ¬monopoly) := by
  cases ok <;> cases less <;> cases monopoly <;> decide

abbrev substituteFee (licensed : Bool) (fee : Nat) : Prop := licensed ∧ 0 < fee

--@ 38603 38467 | 原保单终止换用持牌渠道，贷款人无权对替换收费，也不能用取得的保险证明营销 | 贷款以对应财产担保，独立代理财险，收费与利用资料分别审查，不扩展至全部贷款费用
theorem lenderUses (fee : Nat) :
    (¬substituteFee true fee ∧ bankUse true false true false ↔ fee = 0) := by
  simp [substituteFee, bankUse]

abbrev filing2B (holders : Nat) : Prop := holders > 50
abbrev filing22A (multi collision : Bool) : Prop := multi ∨ collision
def initialWindow (timelyExtension : Bool) := if timelyExtension then 60 else 30
abbrev resubmissionGate (afterRejection onFile : Nat) : Prop :=
  afterRejection ≤ 30 ∧ 30 ≤ onFile
abbrev withdrawalHearing (days : Nat) : Prop := 20 ≤ days

--@ 38713 38688 38604 | 小批量单项碰撞险可能未达五十以上门槛却独立受§22A备案，及时书面延期时30到59日仍不能依沉默获批 | 普通适格表单，无§54D等例外，无明确决定；原30日期满前已书延30日，比较不延期
theorem collisionWaiting (count days : Nat) :
    (¬filing2B count ∧ filing22A false true ∧ initialWindow false ≤ days ∧ days < initialWindow true ↔
      count ≤ 50 ∧ 30 ≤ days ∧ days < 60) := by
  simp [filing2B, filing22A, initialWindow]

--@ 38604 38605 38606 | 原表延期第45日书拒仍可进入30日内重报的重新等待，视为批准后撤销听证另需至少20日 | 原延期及时，书拒具理由、重报无肯定书准也无再拒，听证间隔从另行拟撤书面通知计
theorem reconsideration (resubmit wait hearing : Nat) :
    45 < initialWindow true ∧ ¬(45 < initialWindow false) ∧
    (resubmissionGate resubmit wait ∧ ¬withdrawalHearing hearing ↔
      resubmit ≤ 30 ∧ wait ≥ 30 ∧ hearing < 20) := by
  simp [initialWindow, resubmissionGate, withdrawalHearing, and_assoc]

abbrev proxyExempt (holders parent rest : Nat) : Prop :=
  holders ≤ 99 ∨ (95 ≤ parent ∧ rest < 500)
abbrev insiderReturn (percentage : Nat) (director officer : Bool) : Prop :=
  percentage > 10 ∨ director ∨ officer

--@ 38607 38608 | 董事无须越过10%持股线即入§193I申报人门槛；§193J代理规范另有小公司和母企控制例外 | 未上市州内股份险企，仅比较申报人定义与代理条专属排除，§193I(g)豁免另核，母企为保险人
theorem proxyThreshold (holders parent rest : Nat) :
    insiderReturn 10 true false ∧ ¬insiderReturn 10 false false ∧
    (¬proxyExempt holders parent rest ↔ 100 ≤ holders ∧ (parent < 95 ∨ 500 ≤ rest)) := by
  simp [insiderReturn, proxyExempt]
  omega

abbrev protectedRefusal (payable race color creed unfair : Bool) : Prop :=
  payable ∧ (race ∨ color ∨ creed ∨ unfair)

--@ 38609 38272 | 持证脊医提供列明且可报服务，单一肤色理由拒付即入禁止；仅检查三类理由仍漏独立不公平歧视 | 固定§112章执照且范围内服务，给付已到期，不公平性作为独立法律输入，不从拒赔本身推定
theorem unfairReimbursement (race color creed unfair : Bool) :
    chiroPayment true true false true ∧ protectedRefusal true false true false false ∧
    (protectedRefusal true race color creed unfair ∧ ¬ (race ∨ color ∨ creed) ↔
      unfair ∧ ¬race ∧ ¬color ∧ ¬creed) := by
  simp [chiroPayment, protectedRefusal]
  grind

abbrev noticeRenewal (sameGroup sameTerms : Bool) (lead : Nat) : Prop :=
  (sameGroup ∧ sameTerms) ∨ 45 ≤ lead
abbrev marketingExit (nonpay fraud group : Bool) : Prop := nonpay ∨ fraud ∨ group

--@ 38612 38614 | 集体营销住宅火险单独撤保不同于期满不续，集团内部同条件接续虽免45日不续通知，不能据此取消成员现险 | 住宅非车险，营销规则取强制内容，单独撤保无欠费欺诈、整组未撤；接续实际签发
theorem homeownerMarketing (d : Nat) :
    ¬marketingExit false false false ∧ noticeRenewal true true d ∧
    (¬noticeRenewal true false d ↔ d < 45) := by
  simp [marketingExit, noticeRenewal]

abbrev fireAssessment (inState : Bool) (d : Nat) : Prop := inState ∧ d ≤ 30
abbrev liquorReport (payment : Bool) (d : Nat) : Prop := payment ∧ d ≤ 10

--@ 38620 38621 | 兼营火险和酒责险的公司，同日收到费用通知并实际酒责赔付，按统一30日周期会漏十日报告 | 两独立时钟，州内火险财产，费用为通知预估、以后据实调整，酒责给付须报总检察长
theorem separateCarrierClocks (d : Nat) :
    (fireAssessment true d ∧ ¬liquorReport true d ↔ 11 ≤ d ∧ d ≤ 30) := by
  simp [fireAssessment, liquorReport]
  omega


abbrev mergerVote (boardYes board sharesYes shares : Nat) : Prop :=
  board < 2*boardYes ∧ 2*shares ≤ 3*sharesYes
abbrev dissent (underA underB objected : Bool) : Prop := (underA ∨ underB) ∧ objected

--@ 38623 38624 38625 | 向内与向外合并的本州股份公司须各自董事过半及股本至少三分二，经法定异议均转入156B条款 | 各单一投票类别，双方公司其余资格具备，各自表决分母确为全董事和全股本，不裁定救济最终金额
theorem votesCannotPool :
    mergerVote 6 10 70 100 ∧ ¬mergerVote 5 10 70 100 ∧
    mergerVote 11 20 140 200 ∧ dissent true false true ∧ dissent false true true ∧
    ¬dissent true true false := by
  decide

abbrev stockIntoMutual (voted yes lead : Nat) : Prop := voted < 2*yes ∧ 30 ≤ lead
abbrev lifeIntoStock (voted yes : Nat) : Prop := 2*voted ≤ 3*yes

--@ 38626 38627 | 股份转互助与互助寿险转股份的保户投票比例不同，六成可仅过前一关 | 各为本州寿险，§19D股东董事等另满足，保户会前邮寄足30日，计实际有效投票，无加重要求
theorem asymmetricConversion (yes : Nat) :
    (stockIntoMutual 100 yes 30 ∧ ¬lifeIntoStock 100 yes ↔ 51 ≤ yes ∧ yes ≤ 66) ∧
    ¬stockIntoMutual 100 100 29 := by
  unfold stockIntoMutual lifeIntoStock
  omega

abbrev intermediateStock (first second : Nat) : Prop := first ≥ 51 ∧ second ≥ 51
abbrev reorganized (completed holding : Bool) : Prop := completed ∧ holding
abbrev legacyMembers (members rights : Bool) (vote : Nat) : Prop := members ∧ rights ∧ 51 ≤ vote

--@ 38628 38629 38642 | 与既有互助控股公司重组时，可经中间持股层间接持有，但须保留会员和生效日在保权益，51%门槛逐层检验 | 本州互助变本州股份，固定单一中间层及相应表决权，其他程序完成
theorem indirectMajority (first second : Nat) :
    (reorganized true true ∧ intermediateStock first second ∧ legacyMembers true true second ↔
      first ≥ 51 ∧ second ≥ 51) ∧ ¬legacyMembers true false 100 := by
  simp [intermediateStock, reorganized, legacyMembers]

abbrev originalVote (board members : Nat) : Prop := 4*board ≥ 3*20 ∧ 3*members ≥ 2*60
abbrev beforeChange (board : Nat) (inForce : Bool) : Prop := 4*board ≥ 3*20 ∧ ¬inForce
abbrev laterChange (board members : Nat) : Prop := 2*board > 20 ∧ 2*members > 60

--@ 38630 38632 38635 | 同规模董事和投票者下，生效后普通修订过半而原案和生效前修订均未过的董事票恰为11至14 | 20董事、60投票会员，限定人数相同，生效后无类别不利例外；只比门槛，不免书准和重审
theorem boardVoteSwitch (board members : Nat) :
    (laterChange board members ∧ ¬originalVote board members ∧ ¬beforeChange board false ↔
      11 ≤ board ∧ board ≤ 14 ∧ members ≥ 31) := by
  simp [laterChange, originalVote, beforeChange]
  omega

abbrev effectDelay (days : Nat) : Prop := days ≤ 30
def ordinaryLast (commissionerMonth effectiveMonth : Nat) :=
  max (commissionerMonth + 12) (effectiveMonth + 6)

--@ 38630 38633 38634 | 主管备案后一年与生效后六月取较迟，生效落后主管备案超六月才延长；州务卿登记后延至生效最多三十日是另一时钟 | 计划最终生效，按整月同一日计，无撤回和(c)(d)特别诉讼；两种备案不同日
theorem twoFilings (filed effective : Nat) :
    (filed + 12 < ordinaryLast filed effective ↔ filed+6 < effective) ∧
    effectDelay 30 ∧ ¬effectDelay 31 := by
  unfold ordinaryLast effectDelay
  omega

abbrev bonusPermitted (usual plan professional : Bool) : Prop := usual ∨ plan ∨ professional
abbrev disclosedExecutive (isMutual principal director : Bool) (rank : Nat) : Prop :=
  isMutual ∧ (principal ∨ director ∨ rank ≤ 3)

--@ 38629 38631 38646 | 未载重组计划的独立专业合理报酬可不受禁，兼任董事仍在薪酬披露人员内 | 互助控股公司和重组保险人均在互助定义内，仅判董事及期末在职高管资格，非首席高管名次从1起
theorem lawyerDirector (rank : Nat) :
    bonusPermitted false false true ∧ ¬bonusPermitted false false false ∧
    disclosedExecutive true false true rank ∧
    (¬disclosedExecutive true false false rank ↔ 3 < rank) := by
  simp [bonusPermitted, disclosedExecutive]

abbrev keepMutual (had likelyMisleads : Bool) : Prop := had ∧ ¬likelyMisleads
abbrev holdingMerger (count domestic : Nat) (nameApproval : Bool) : Prop :=
  2 ≤ count ∧ 1 ≤ domestic ∧ nameApproval

--@ 38636 38641 | 股份化保留旧称中mutual在无误导认定时可行，不能推为两家互助控股合并所得本州公司名称免审 | 分别适用重组保险人及合并后本州控股主体，其他要求另核
theorem mutualName (approved : Bool) :
    keepMutual true false ∧ ¬keepMutual true true ∧
    (holdingMerger 2 1 approved ↔ approved) ∧ ¬holdingMerger 2 0 approved := by
  simp [keepMutual, holdingMerger]

abbrev assetMove (plan prior : Bool) (assets liabilities : Nat) : Prop :=
  (plan ∨ prior) ∧ liabilities ≤ assets
abbrev firstSale (plan prior : Bool) : Prop := plan ∨ prior
abbrev staffCash (paid publicPrice : Nat) : Prop := paid = publicPrice

--@ 38637 38638 38640 | 同经事先核准仍不能以合计足额掩盖单笔资不抵债转移，首次对外发行员工现金同价路径须另比价格 | 生效后向控股公司转移，另向非控股或全资方首次公募，员工分类合理；只核授权与数额限制
theorem priorApprovalLimits (paid price : Nat) :
    assetMove false true 200 190 ∧ ¬ assetMove false true 50 60 ∧
    firstSale false true ∧ (staffCash paid price ↔ paid = price) := by
  simp [assetMove, firstSale, staffCash]

abbrev blockExisting (issued effective : Nat) (experience : Bool) : Prop :=
  issued ≤ effective ∧ experience
abbrev equityAtEffect (issued effective : Nat) : Prop := issued ≤ effective

--@ 38639 38642 | 与既有控股重组的在保权益范围可宽于封闭分红组，生效日后新入保单二者均不进入初始范围 | 互助寿险已选封闭组，个人分红单一直有效，experience含当年经验分红表等组内条件
theorem closedBlock (issued effective : Nat) (experience : Bool) :
    (equityAtEffect issued effective ∧ ¬blockExisting issued effective experience ↔
      issued ≤ effective ∧ ¬experience) ∧ ¬blockExisting (effective+1) effective experience := by
  simp [equityAtEffect, blockExisting]
  grind

abbrev hearingMail (feasible : Bool) (lead : Nat) : Prop := feasible → 60 ≤ lead
abbrev disregard (duringAfter exciseA exciseB : Bool) : Prop := duringAfter ∧ (exciseA ∨ exciseB)
abbrev insuranceMandate (sectionIndex : Nat) : Prop := 6 ≤ sectionIndex ∧ sectionIndex ≤ 21

--@ 38643 38644 38645 | §19U转制听证邮寄可行时60日规则落在保险主管实施范围；§19V两税任一规避主旨的忽略处理归税务机关 | F至U按字母序6至21，仅测§19W明定范围，V为22，不否定税务咨询保险部门；通知另须登报
theorem regulationBoundary (days : Nat) (avoidA avoidB : Bool) :
    (insuranceMandate 21 ∧ hearingMail true days ↔ 60 ≤ days) ∧
    ¬insuranceMandate 22 ∧ (disregard true avoidA avoidB ↔ avoidA ∨ avoidB) := by
  simp [insuranceMandate, hearingMail, disregard]


abbrev replacementRules (hearing basedOnModel notice : Bool) : Prop := hearing ∧ basedOnModel ∧ notice
abbrev medicareGate (excluded written standards : Bool) : Prop := excluded ∨ (written ∧ standards)

--@ 38649 38650 38604 | 主管按模型制定年金置换规则仍须纳通知内容；普通沉默审批不能替代适格个人Medicare补充险书面批准 | 独立检验通知听证后的规制要求和特别审批，雇主一般或统保等排除仅免§205，自身签发条件另审
theorem insurerApproval (excluded : Bool) :
    ¬replacementRules true true false ∧ initialWindow false = 30 ∧
    (medicareGate excluded false true ↔ excluded) ∧ ¬medicareGate false true false := by
  simp [replacementRules, initialWindow, medicareGate]

abbrev controlPresumed (v : Nat) (rebutted : Bool) : Prop := 10 ≤ v ∧ ¬rebutted
abbrev acquisitionPapers (notice copied authorized : Bool) : Prop := notice ∧ copied ∧ authorized

--@ 38651 38514 38653 | 控股章与受控经纪推定在整数百分比10恰处分离；已达控制的收购不能以只交主管代替送保险人和批准 | 同类表决权口径、无反证，不把推定当成最终认定；另设非发行人收购本州险企且其他条件具
theorem controlBoundary (n : Nat) :
    (controlPresumed n false ∧ ¬brokerControl n false true ↔ n = 10) ∧
    ¬acquisitionPapers true false true ∧ ¬acquisitionPapers true true false := by
  simp [controlPresumed, brokerControl, acquisitionPapers]
  omega

abbrev ordinarySubsidiary (assets surplus investment : Nat) : Prop :=
  10 * investment ≤ assets ∧ 2 * investment ≤ surplus
abbrev parentShares (percent : Nat) : Prop := 90 ≤ percent
abbrev foldedIntoSubsidiary (used total : Nat) : Prop := 4*total ≤ 5*used

--@ 38652 38656 38657 | 子公司额外投资受资产10%和盈余50%较低者限制，持股九成与八成资产用于保险两条独立门槛不互相推出 | §206A普通追加无另批且剩余盈余充足；另比§207母公司股份与§208集团成员并入本州保险子公司，非同一分母
theorem holdingRatios (assets surplus amount : Nat) (h : 5*surplus ≤ assets) :
    (ordinarySubsidiary assets surplus amount ↔ 2*amount ≤ surplus) ∧
    parentShares 90 ∧ ¬foldedIntoSubsidiary 79 100 ∧
    ¬parentShares 89 ∧ foldedIntoSubsidiary 80 100 := by
  unfold ordinarySubsidiary parentShares foldedIntoSubsidiary
  omega

def registrationPenalty (foreign comparable cause : Bool) (days : Nat) :=
  if (foreign && comparable) || cause then 0 else min 10000 (500 * days)

--@ 38654 38655 | 集团保险人无正当理由迟报注册满20日即达一万上界，受实质类似注册标准的外州险企排除 | 持准且集团成员，注册义务本身无另延展或免除，需通知与听证，可减免，零仅表示此款无暴露
theorem registerMaximum (foreign comparable : Bool) (days : Nat) :
    (registrationPenalty foreign comparable false days = 10000 ↔
      (¬foreign ∨ ¬comparable) ∧ 20 ≤ days) ∧ registrationPenalty foreign comparable true days = 0 := by
  cases foreign <;> cases comparable <;> simp [registrationPenalty] <;> omega

abbrev bankProducer (charter authorized : Bool) : Prop := charter ∧ authorized
abbrev jointComplaints (bank credit licensed : Bool) : Prop := licensed ∧ (bank ∨ credit)
abbrev bankDisclosure (bank licensed : Bool) : Prop := bank ∧ licensed

--@ 38658 38661 38662 | 信用社及银行获证均入联合投诉程序，信用社信息向联邦信用社监管方披露与银行监管途径区分 | §209适格章程主体，承保公司有该产品权限，投诉程序属应设，向银行监管部门提供信息属裁量
theorem bankingChannels (bank : Bool) :
    bankProducer true true ∧ ¬bankProducer true false ∧ jointComplaints bank (!bank) true ∧
    (bankDisclosure bank true ↔ bank) := by
  cases bank <;> decide

abbrev reinsuranceCredit (surplus : Nat) (silent90 approved revoked : Bool) : Prop :=
  ¬revoked ∧ ((surplus ≥ 20000000 ∧ silent90) ∨ (surplus < 20000000 ∧ approved))

--@ 38659 | 再保认可逾90日无拒绝但无明准，恰在2000万及以上适用资本路径，听证后撤销则阻断 | 本州分出人，仅§20A(1)(B)，列举其余资质均满足，silent90指期内未拒
theorem reinsuranceSilence (surplus : Nat) :
    (reinsuranceCredit surplus true false false ↔ 20000000 ≤ surplus) ∧
    ¬reinsuranceCredit surplus true true true := by
  simp [reinsuranceCredit]

abbrev settlementBroker (fee attempts : Bool) : Prop := fee ∧ attempts
abbrev deemedBroker (months day : Nat) (nonresident paid : Bool) : Prop :=
  months ≥ 12 ∧ nonresident ∧ day ≤ 30 ∧ paid
abbrev licenseCause (material dishonest : Bool) : Prop := material ∨ dishonest

--@ 38663 38664 38665 | 受偿代表所有人仅尝试议约即可属结算经纪；他州寿险生产人一年加本州非居民证路径仍须三十日报告缴费，失实另有处分 | 本州居民所有人，居住州寿险权限，报告从开始营业日计，另考察持证人申请重大失实，撤停属裁量
theorem lifeBrokerEntry (months day : Nat) :
    settlementBroker true true ∧ licenseCause true false ∧
    (deemedBroker months day true true ↔ 12 ≤ months ∧ day ≤ 30) ∧
    ¬deemedBroker months day false true := by
  simp [settlementBroker, licenseCause, deemedBroker]

abbrev settlementForm (filed approved adFiled : Bool) : Prop := filed ∧ approved ∧ adFiled
abbrev financeRefusal (otherUse : Bool) : Prop := otherUse

--@ 38666 38670 38673 | 结算合同表单需备案批准，另须已报相关广告；原寿险申请融资可作其他用途时应拒，单问担保不代替用途审查 | §219规定需备案之广告，分别检查原保险与后续结算申请，各自适用域内，其他用途不含取得维持保单及贷款所需成本
theorem financeAndSettlement (approved adFiled : Bool) :
    (¬settlementForm true approved adFiled ↔ ¬approved ∨ ¬adFiled) ∧ financeRefusal true := by
  cases approved <;> cases adFiled <;> decide

abbrev contractData (necessary owner insured : Bool) : Prop := necessary ∧ owner ∧ insured
abbrev statementData (individual identifiable : Bool) : Prop := ¬individual ∧ ¬identifiable
abbrev retainSettlement (years : Nat) : Prop := years < 3

--@ 38667 38668 38669 | 成约所需医疗资料经双方事先书准可走披露支，仍不得将可识别交易写入年度报告，内部档案另留到身故后三年 | 仅提供人、其他法律无授权或强制，死后整年，主管合理营业时间查阅
theorem recordsNotReports (years : Nat) :
    contractData true true true ∧ ¬contractData true true false ∧
    ¬statementData true false ∧ ¬statementData false true ∧
    (retainSettlement years ↔ years ≤ 2) := by
  simp [contractData, statementData, retainSettlement]
  omega

def reportingCap (d : Nat) := min (250*d) 25000

--@ 38667 38679 | 故意逾期不答年度书询每次迟延上界第一百日封顶，第41日即超过另一条单次民事罚上界 | 逾三十日答复期后另数迟延日，单次违例、依法通知听审，分别比较不主张累罚
theorem inquiryAndPenalty (days : Nat) :
    (reportingCap days = 25000 ↔ 100 ≤ days) ∧ (10000 < reportingCap days ↔ 41 ≤ days) := by
  unfold reportingCap
  omega

abbrev soleChoice (a b : Nat) (agree chosen insured : Bool) : Prop :=
  a > b ∨ (a = b ∧ if agree then chosen else insured)
abbrev withinRevocation (day lateNotice : Nat) (missing : Bool) : Prop :=
  day ≤ (if missing then lateNotice + 30 else 15)
abbrev rescind (notice refund death : Bool) : Prop := (notice ∨ death) ∧ refund

--@ 38675 38672 38674 | 异州同份额未书面一致时依被保险人州法，若适用本州，十五日内主动解约须通知和返还并存，迟告权利时另延 | 两名所有人、本州被保人，已知最终适用本章，期限从各方签齐日计，死亡拟制也须返还，不把owner签署后20日告保险人作截止
theorem rescissionNotice (day : Nat) (notice refund : Bool) :
    soleChoice 50 50 false false true ∧ ¬soleChoice 50 50 true false true ∧
    (withinRevocation day 20 true ∧ ¬withinRevocation day 0 false ↔ 16 ≤ day ∧ day ≤ 50) ∧
    (rescind notice refund false ↔ notice ∧ refund) ∧ (rescind false refund true ↔ refund) := by
  simp [soleChoice, withinRevocation, rescind]
  omega

abbrev falseApplication (knows intent gain deprive : Bool) : Prop :=
  knows ∧ intent ∧ (gain ∨ deprive)
abbrev warningRequired (included similar : Bool) : Prop := included ∨ similar
abbrev revocationMinimum (months : Nat) : Prop := 12 ≤ months

--@ 38676 38677 38679 | 明知故意的重大虚假申请可由获利或剥夺财产目的触发，未载警告不构成该案抗辩，持证者须至少撤证一年 | 直接提交虚假重要材料，本条构成及事实已裁明，另有刑责不在模型
theorem settlementFraud (gain deprive : Bool) (months : Nat) :
    (falseApplication true true gain deprive ↔ gain ∨ deprive) ∧
    ¬warningRequired false false ∧ falseApplication true true true false ∧ (¬revocationMinimum months ↔ months < 12) := by
  simp [falseApplication, warningRequired, revocationMinimum]

abbrev emergencyOrder (days : Nat) (continued : Bool) : Prop := days < 90 ∨ continued
abbrev unfairSettlement (sectionNumber : Nat) (withinEnd : Bool) : Prop :=
  213 ≤ sectionNumber ∧ withinEnd
abbrev settlementRules (sectionNumber : Nat) (withinEnd : Bool) : Prop :=
  212 ≤ sectionNumber ∧ withinEnd

--@ 38678 38680 38681 | §212在实施规章授权内但非直接不公平行为交叉起点，后续违规引发的紧急令与九十日后续行另分 | 仅比较至§223E的编号起点，送达后即时生效，持续分支已启动普通程序且未撤改或结案，未推定主管必定下令
theorem settlementRange (sectionNumber days : Nat) :
    (settlementRules sectionNumber true ∧ ¬unfairSettlement sectionNumber true ↔ sectionNumber = 212) ∧
    (emergencyOrder days true ∧ ¬emergencyOrder days false ↔ 90 ≤ days) := by
  simp [settlementRules, unfairSettlement, emergencyOrder]
  omega

abbrev validTimeClause (months : Nat) : Prop := 24 ≤ months

--@ 38671 38578 | 短于二年保单起诉约定为无效，不是先按无效期间算迟再以一年重诉补正 | 自请求权发生之日起整月，无管辖剥夺或他法冲突，重诉仅原诉满足有效时限且有诉讼终止事由
theorem limitationValidity (months : Nat) :
    (validTimeClause months ∧ renewedSuit true false true 12 ↔ months ≥ 24) ∧
    ¬validTimeClause 23 ∧ ¬renewedSuit false true false 1 := by
  simp [validTimeClause, renewedSuit]

abbrev pharmacyStart (weekly day : Nat) (consent : Bool) : Prop :=
  weekly ≤ 600 ∨ 5 < day ∨ consent
abbrev preliminary (days : Nat) : Prop := days ≤ 30

--@ 38684 | 每周均量逾600而无同意，月首五日排审限制与结束后30日初报并行 | 非例外普通PBM审计，当月自然日起算，限发起或安排，不判具体审查结论
theorem pharmacyAudit (weekly d : Nat) (_pos : 1 ≤ d) :
    (¬pharmacyStart weekly d false ↔ weekly ≥ 601 ∧ d ≤ 5) ∧
    pharmacyStart weekly d true ∧ preliminary 30 ∧ ¬preliminary 31 := by
  simp [pharmacyStart, preliminary]
  omega

abbrev yearlyActuary (exempted : Bool) : Prop := ¬exempted
abbrev yearlySummary (domestic exempted : Bool) : Prop := domestic ∧ yearlyActuary exempted

--@ 38685 | 财产责任险年度意见义务成立但无本州摘要固定义务，恰为未豁免且外州籍 | 限本州经营授权公司，摘要仅(b)(2)(i)，外州受要求另交不在此支
theorem actuarialSummary (domestic exempted : Bool) :
    (yearlyActuary exempted ∧ ¬yearlySummary domestic exempted ↔ ¬exempted ∧ ¬domestic) := by
  cases domestic <;> cases exempted <;> decide

abbrev waitingDriver (person total property : Nat) : Prop :=
  person ≥ 50000 ∧ total ≥ 100000 ∧ property ≥ 30000
abbrev engagedDriver (combined : Nat) : Prop := 1000000 ≤ combined

--@ 38686 | 在线待单每人五万、每事故十万、财损三万均恰达线时，不能据此认定接单百万总额门槛 | 每事故每车，分别比较两阶段明文责任限额，不把分项相加作为合并限额，其他强制保障另核
theorem rideStages (combined : Nat) :
    waitingDriver 50000 100000 30000 ∧ ¬waitingDriver 50000 99999 30000 ∧
    (¬engagedDriver combined ↔ combined < 1000000) := by
  simp [waitingDriver, engagedDriver]

abbrev storageUpdate (months lead : Nat) : Prop := months ≤ 24 ∧ lead ≥ 15

--@ 38687 | 自助仓储代理两年证期与申请未列地点开业至少十五日前通知分别满足 | 只取同号§229中2016 c.401版本，普通新增地点、无其他例外，不将c.402保险转引混写
theorem warehouseSite (lead : Nat) :
    (storageUpdate 24 lead ↔ 15 ≤ lead) ∧ ¬storageUpdate 25 lead := by
  simp [storageUpdate]


abbrev oralWaiver (express permission : Bool) : Prop := express ∧ permission = false
abbrev waiverForfeit (f : Nat) : Prop := 100 ≤ f ∧ f ≤ 500

--@ 38689 38671 | 口头索取未授权放弃亦禁，以短于两年时限规避也不生效，接受放弃有专门没收区间 | 本州普通保单，原因发生后整月，无明确法定授权
theorem waiverWindow (m f : Nat) (h : m < 24) :
    oralWaiver true false ∧ ¬validTimeClause m ∧ (waiverForfeit f ↔ f ≥ 100 ∧ f ≤ 500) := by
  simp [oralWaiver, validTimeClause, waiverForfeit]
  omega

abbrev policyCancellation (unpaid fraud falseFact household usual suspended : Bool) : Prop :=
  unpaid ∨ fraud ∨ falseFact ∨ (household ∧ usual ∧ suspended)
abbrev cancellationSpeech (reasons hearing : Bool) : Prop := reasons ∨ hearing

--@ 38690 38691 | 同住人被停照还须通常驾驶受保车才入这一撤保支，理由沟通的责任保护不代替撤保条件 | 车险普通期间内，非具名人，排除续保通知特殊窗口、申请例外及其他事由；仅比较理由陈述保护
theorem householdDriver (usual : Bool) :
    cancellationSpeech true false ∧
    (policyCancellation false false false true usual true ↔ usual) ∧
    ¬policyCancellation false false false false true true := by
  simp [policyCancellation, cancellationSpeech]

abbrev generalReduction (circumvention publicHarm : Bool) : Prop := ¬circumvention ∧ ¬publicHarm
abbrev suspensionHearing (writtenSolvency : Bool) : Prop := ¬writtenSolvency
abbrev suspendOthers (solvency disruption : Bool) : Prop := ¬solvency ∧ disruption

--@ 38692 38694 | 无规避认定的普遍减量仍受扰市限制；不当单件拒续即足作证，无书面偿付能力认定须听证，停其他业务则须听证后两条件并存 | 机动车责任险，拒续事由无法律许可，无集团合并裁量，不把听证当作停照
theorem singleRefusal (solvency harm : Bool) :
    suspensionHearing false ∧ (¬generalReduction false harm ↔ harm) ∧
    (harm ∧ ¬suspendOthers solvency harm ↔ harm ∧ solvency) := by
  cases solvency <;> cases harm <;> decide

abbrev carBias (sex age race work marital garage : Bool) : Prop := sex ∨ age ∨ race ∨ work ∨ marital ∨ garage
abbrev solelySex (sex independent : Bool) : Prop := sex ∧ ¬independent

--@ 38692 38700 | 车险多项明列原因与人寿意外疾病险仅因性别不同，将仅因条件搬到车险会漏掉性别和年龄并存情形 | 两个独立产品，输入是已成立的实际理由，排除获准一般减量，不由此推出混合动机案全部法律结论
theorem underwritingBias (age : Bool) :
    (carBias true age false false false false ∧ ¬solelySex true age ↔ age) ∧
    carBias false false false false false true ∧ solelySex true false := by
  cases age <;> decide

abbrev claimOffset (effective billed day : Nat) (health : Bool) : Prop :=
  ¬health ∧ max effective billed + 60 ≤ day

--@ 38695 | 原账单迟于生效日时，仅从生效算60日会提前；健保一律不入本条留扣 | 保费始终未付，同保单无损失受款人或抵押权人，日数按满60日起
theorem laterBill (e b d : Nat) :
    (e+60 ≤ d ∧ ¬claimOffset e b d false ↔ e+60 ≤ d ∧ d < b+60) ∧
    ¬claimOffset e b d true := by
  simp [claimOffset]
  omega

abbrev qualifiedCharge (otherLife hmo : Bool) (reserve extra : Nat) : Nat :=
  if otherLife || hmo then 0 else reserve + extra
abbrev resumeLife (net reserve extra : Nat) (certificate : Bool) : Prop :=
  net ≥ reserve + extra ∧ certificate

--@ 38244 38284 38868 38696 | 寿险按上年末准备责任另加认可负债，净资金恢复等额还须复业证明；不得套用§10普通非寿险分支 | 既已短缺，净资金排除资本，数据按主管认可会计计；零表示不入§10计算器，不是无法定义负债
theorem restoredFunds (reserve extra : Nat) (cert : Bool) :
    qualifiedCharge true false reserve extra = 0 ∧
    qualifiedCharge false false reserve extra = reserve + extra ∧
    (resumeLife (reserve + extra) reserve extra cert ↔ cert) := by
  simp [qualifiedCharge, resumeLife]

abbrev impairedNotice (life impaired : Bool) : Prop := ¬life ∧ impaired
abbrev certifyForeign (foreign extension : Bool) (day : Nat) : Prop :=
  foreign ∧ ¬extension ∧ day > 30

--@ 38698 38445 | 外州非寿股份公司资本受损须立即书告并停签，三十日核证补件期间不能继续签新单 | 两条资本口径均满足，未恢复、无延期，补件从原通知提交计
theorem capitalAndNotice (day : Nat) :
    impairedNotice false true ∧ stopForeign false true false ∧
    (certifyForeign true false day ↔ day ≥ 31) := by
  simp [impairedNotice, stopForeign, certifyForeign]
  omega

abbrev disabilityTerm (total permanent cost definition : Bool) : Prop :=
  total ∧ permanent ∧ cost ∧ definition
abbrev accidentRider (accidental : Nat) (ordinary : Nat) : Prop := ordinary < accidental

--@ 38699 | 列举事故健康业务资格与寿险内事故死亡增额、永久全残特别条款分离，增额须大于普通给付 | 仅州内合规寿险，未获§47第六项独立授权，特别利益项目及其他文字已载
theorem supplementaryRisk (base boost : Nat) :
    (accidentRider (base+boost) base ↔ boost > 0) ∧
    disabilityTerm true true true true ∧ ¬disabilityTerm true false true true := by
  simp [accidentRider, disabilityTerm]

abbrev serviceNotice (coverage payment regular : Bool) : Prop × Prop :=
  (coverage, regular ∧ (coverage ∨ payment))
abbrev qualityRules (medicalApproved reasonableEffort : Bool) : Prop :=
  medicalApproved ∧ reasonableEffort

--@ 38701 38730 | 支付单改与服务变动的受通知对象可能分离，小团体标准合理靠拢也不能代替医疗援助主管批准定义规则 | 仅比较定期获偿服务者和保单方的变更通知触发，须在生效前60日另载影响；合格医疗保险定义按§3C另核
theorem affectedProviders (coverage payment : Bool) :
    ((serviceNotice coverage payment true).2 ∧ ¬(serviceNotice coverage payment true).1 ↔
      payment ∧ ¬coverage) ∧ ¬qualityRules false true := by
  cases coverage <;> cases payment <;> decide

abbrev childMatch (amount : Nat) (liability life : Bool) : Prop := amount ≥ 500 ∧ (liability ∨ life)
abbrev assistanceMatch (amount : Nat) (liabilityMA : Bool) : Prop := amount ≥ 500 ∧ liabilityMA
abbrev taxMatch (amount age : Nat) (liabilityMA lifeMA residentLicensed : Bool) : Prop :=
  amount ≥ 500 ∧ (liabilityMA ∨ (age ≥ 13 ∧ (lifeMA ∨ residentLicensed)))

--@ 38703 38704 38705 | 一次性500美元边界相同，纯寿险受益人须查子女扶养却不入救助回收，税务查验在13岁处分流 | 直接付个人，州内签发寿险，非罚金、无服务第三人、紧急暂停或其他例外；§24D和E优先于F，不推定债务
theorem matchingClaimant (amount age : Nat) :
    (childMatch amount false true ∧ ¬taxMatch amount age false true false ↔
      500 ≤ amount ∧ age < 13) ∧ ¬assistanceMatch amount false ∧
    (childMatch amount true false ∧ assistanceMatch amount true ∧
      taxMatch amount age true false false ↔ amount ≥ 500) := by
  simp [childMatch, assistanceMatch, taxMatch]
  omega

abbrev prepaymentExchange (send : Bool) (lead : Nat) (checked : Bool) : Prop :=
  if send then lead ≥ 10 else checked

--@ 38703 38704 38705 | 三项都适用时主动送资料提前十工作日，查阅当期资料且无匹配不必等同提前送件路线 | 本州签发责任险，非周期直接付至少500，三个机关均无命中，另有命中通知和实际扣款不在本式
theorem queryRoutes (lead : Nat) :
    (prepaymentExchange false lead true ∧ ¬prepaymentExchange true lead false ↔ lead < 10) := by
  simp [prepaymentExchange]

abbrev litigationList (started pending : Bool) : Prop := started ∨ pending
abbrev specialReport (pattern delay heard : Bool) : Prop := (pattern ∨ delay) ∧ heard
abbrev workReport (claimantFee defense medical : Bool) : Prop := claimantFee ∧ defense ∧ medical

--@ 38707 38709 38710 | 工伤诉讼已结仍列当年新诉表，诉讼支出须报并含医疗证言，发现拖延惯例另待听证才可特别报告 | 对本州人保单，年报规则最低内容，索赔合法有效且不合理不公平拖延惯例已认定
theorem claimReports (heard : Bool) :
    litigationList true false ∧ litigationList false true ∧ ¬workReport true true false ∧
    (specialReport false true heard ↔ heard) := by
  simp [litigationList, specialReport, workReport]

abbrev schoolFiling (request president treasurer : Bool) (d : Nat) : Prop :=
  request ∧ president ∧ treasurer ∧ d ≤ 30
abbrev transactionAuthority (chapter expressOther : Bool) : Prop := chapter ∨ expressOther
abbrev reinsuranceAuthority (same : Bool) : Prop := same
abbrev reinsForm (specific : Bool) : Prop := specific

--@ 38711 38714 | 学校运动意外福利组织通常排除仍保留双人宣誓财报，不能仅凭此推定一般保险交易授权 | 适格校体计划，主管书面请求后日数，另核普通居民保险交易须有本章或其他明定授权
theorem schoolSchedule (d : Nat) :
    (schoolFiling true true true d ↔ d ≤ 30) ∧ ¬schoolFiling true true false d ∧
    ¬transactionAuthority false false := by
  simp [schoolFiling, transactionAuthority]

--@ 38712 38713 38714 | 同类风险再保可循原授权，普通表单超过50人的要求未特别规定时不随引入 | 已具本章同类授权，假定同一表单使用量，仅判断一般格式法
theorem reinsuranceForm (n : Nat) :
    reinsuranceAuthority true ∧ transactionAuthority true false ∧
    (filing2B n ∧ ¬reinsForm false ↔ n ≥ 51) := by
  simp [reinsuranceAuthority, transactionAuthority, filing2B, reinsForm]
  omega

abbrev domesticLaw (formed conflict : Bool) : Prop := formed ∧ ¬conflict
abbrev specialDuration (expired active : Bool) : Prop := expired ∧ active
abbrev lapsePowers (started : Bool) (inactive : Nat) : Prop := started ∧ inactive ≥ 12

--@ 38243 38715 38716 38732 | 本州特别法公司章程期限届满后仍存续，营业后停发满一年导致权能届满是另一触发条件 | 按成立地、本章与一般公司法无冲突，已如期组织开业，无公告许可停业等例外
theorem charterContinuity (months : Nat) :
    domesticLaw true false ∧ specialDuration true true ∧
    (¬lapsePowers true months ↔ months < 12) := by
  simp [domesticLaw, specialDuration, lapsePowers]

abbrev extraTerritory (special licensed : Bool) : Prop := special ∧ licensed
abbrev outsidePenalty (unauthorized : Bool) (fine : Nat) : Prop := unauthorized ∧ fine ≥ 300

--@ 38717 38733 | 章程地域限制可突破但不能替代外州准入，未获准设代理受至少三百元罚 | 本州特许公司，目标州需准入，测试特定地域与该州授权两个门槛
theorem agencyTerritory (licensed : Bool) :
    (extraTerritory true licensed ↔ licensed) ∧ outsidePenalty true 300 ∧ ¬outsidePenalty true 299 := by
  simp [extraTerritory, outsidePenalty]

abbrev initialIssue (cert secretary assistant president deputy : Bool) : Prop :=
  cert ∧ (secretary ∨ assistant) ∧ (president ∨ deputy)
abbrev homeRelocation (approved filed : Bool) : Prop := approved ∧ filed

--@ 38718 38719 38720 | 初发证和保单签署分别必要，助理秘书与副总裁可签但主管批准迁址还须交州务卿 | 本州普通完整保单，非附页亦无临时替代，迁址证按要求签妥具结
theorem domesticPapers (cert filed : Bool) :
    (initialIssue cert false true false true ↔ cert) ∧ (homeRelocation true filed ↔ filed) := by
  simp [initialIssue, homeRelocation]

abbrev officerVote (rank salary : Nat) : Prop := rank ≤ 5 ∨ 150000 < salary
abbrev pensionQualification (years age : Nat) (disabled frail : Bool) : Prop :=
  (10 ≤ years ∧ (65 ≤ age ∨ disabled)) ∨ (15 ≤ years ∧ frail)

--@ 38721 38722 | 前五名不受十五万限，普通个别养老金十年满65或失能与十五年年老体弱另分 | 薪酬审批与个人养老金两途径，后者按多数董事记入会议记录，服务年限已处理准予军假，无团体制度
theorem officerRetirement (years : Nat) :
    officerVote 5 150000 ∧ ¬officerVote 6 150000 ∧
    (pensionQualification years 65 false false ∧ ¬pensionQualification years 64 false true ↔
      10 ≤ years ∧ years < 15) := by
  simp [officerVote, pensionQualification]

abbrev agentPlan (written exclusive : Bool) : Prop := written ∧ exclusive
abbrev specialFunding (employee groupPolicy : Bool) : Prop := employee ∧ ¬groupPolicy

--@ 38723 38724 38286 | 独家书面代理计划资格与员工非团单专项基金有别，员工利益转引每周400普通债务保护 | 公司仅经营§47第六(a)(d)且获准，代理本人仅考准入，失能利益无必需品例外
theorem benefitFunds (week : Nat) (h : 400 ≤ week) :
    ¬agentPlan true false ∧ specialFunding true false ∧ ¬specialFunding true true ∧
    protectedDisability week false false = 400 := by
  simp [agentPlan, specialFunding, protectedDisability]
  omega

abbrev disbursement (amount : Nat) (returned voucher impossible affidavit : Bool) : Prop :=
  amount < 25 ∨ returned ∨ voucher ∨ (impossible ∧ affidavit)
abbrev reliefVote (board approved community : Bool) : Prop := board ∧ approved ∧ community

--@ 38725 38726 | 获批当地公益救助捐款董事已通过，25元起仍须凭证，确无法取得时合规宣誓可替 | 合理金额，§37A(a)指定机构，非撤单退费，无其他支出例外
theorem charityVoucher (amount : Nat) :
    reliefVote true true true ∧
    (¬disbursement amount false false false true ↔ 25 ≤ amount) ∧
    disbursement amount false false true true := by
  simp [reliefVote, disbursement]

abbrev reportViolation (found : Bool) := found = true
abbrev restrain (requested likely irreparable : Bool) : Prop := requested ∧ likely ∧ irreparable

--@ 38728 38729 | 已认定违规应立即报告与有威胁可申请禁令不同，后者的不可弥补损害不能省 | 本章，主管请求检察长提起，法院是否准许另判，非临时措施
theorem prospectiveInjunction (harm : Bool) :
    reportViolation true ∧ ¬reportViolation false ∧ (restrain true true harm ↔ harm) := by
  simp [reportViolation, restrain]

abbrev examinationGap (years : Nat) := years ≤ 5
abbrev charterFiling (post1923 : Bool) (initial change : Nat) : Prop :=
  (post1923 → initial ≤ 30) ∧ change ≤ 30

--@ 38731 38736 | 五年检查不能替代章程细则送件，1923年9月1日已存公司仍受修改后三十日约束 | 本州公司，post1923为严格晚于该日，原章程与修正各自起点，主管可更频检查
theorem bylawsReview (d : Nat) :
    examinationGap 5 ∧ ¬examinationGap 6 ∧
    (charterFiling false 31 d ↔ d ≤ 30) ∧ ¬charterFiling true 31 d := by
  simp [examinationGap, charterFiling]

abbrev priorityLoss (nonLife returnPremium : Bool) : Prop := nonLife ∧ returnPremium
abbrev workersPriority (federal state municipal : Bool) : Prop := ¬(federal ∨ state ∨ municipal)

--@ 38734 38735 | 普通未付非寿损失优于退保费，工伤损失另有优先但不越过政府例外 | 本州无力偿付，排除§180F优先特别规定，不推断政府例外顺序
theorem workersClaims (federal state : Bool) :
    priorityLoss true true ∧ workersPriority false false false ∧
    (workersPriority federal state false ↔ ¬federal ∧ ¬state) := by
  cases federal <;> cases state <;> decide

abbrev officialCertificate (court stateUse paid : Bool) : Prop := court ∧ (stateUse ∨ paid)
abbrev verifiedEstimate (months : Nat) (reasonable : Bool) : Prop := months ≤ 12 ∧ reasonable
abbrev legislativeReport (receiverships finances : Bool) : Prop := receiverships ∧ finances

--@ 38401 38449 | 法庭证明用授权证书通常须付费，供州政府使用可免 | 证书事项属法定权限、有法庭证据请求，并非初次营业证明
theorem evidenceCharge (stateUse : Bool) :
    (officialCertificate true stateUse false ↔ stateUse) ∧ officialCertificate true false true := by
  simp [officialCertificate]

--@ 38435 38501 | 寿险证券估值委员会预算须核证且最长一年，不能以年度监管报告代替合理性判断 | 主管需借助NAIC委员会且须分担费用，另取年度州议会报告最低财务及接管内容
theorem budgetReport (months : Nat) :
    legislativeReport true true ∧ ¬legislativeReport false true ∧
    (verifiedEstimate months true ↔ months ≤ 12) ∧ ¬verifiedEstimate 12 false := by
  simp [legislativeReport, verifiedEstimate]


abbrev opioidParity (deterrent ordinary prior : Nat) : Prop :=
  deterrent ≤ ordinary ∧ ordinary ≤ prior
abbrev noPriorApproval (certified licensed : Bool) : Prop := certified ∨ licensed
abbrev needleAccess (necessary restricted excluded : Bool) : Prop :=
  necessary ∧ restricted ∧ ¬excluded

--@ 38751 38753 | 以提高原普通药自付实现同额不能满足禁止增负担，持证或认证机构戒治另禁预批 | 两条均以固定库字面118M前提成立为条件，不替换为111M，列名防滥用药同等其他条件、比调整前普通药，适格门诊治疗
theorem parityAndAuthorization (old increase : Nat) (h : 0 < increase) :
    ¬ opioidParity (old+increase) (old+increase) old ∧ noPriorApproval false true ∧
    noPriorApproval true false := by
  simp [opioidParity, noPriorApproval]
  omega

--@ 38790 38701 | 医疗必要针具限制若入特别禁令，修改预告不替代实体规则；仅分摊费用不当然是该限制 | 条件性假设确有按§110签发或更新的个人意外疾病险，不扩展至普通团体险，排除列举纯意外等，限制系实际断保
theorem modificationNotCure :
    (serviceNotice true false true).1 ∧ needleAccess true true false ∧
    ¬needleAccess true false false ∧ ¬needleAccess true true true := by
  decide

abbrev billingStandard (year month : Nat) : Prop := year < 1993 ∨ (year = 1993 ∧ month ≤ 7)
abbrev standardizedBills (health licensed : Bool) : Prop := health ∧ licensed

--@ 38760 | 持照健保公司账单标准表的1993年7月1日提供期限以前覆盖所有上半年月首 | 只检验历史指定月份首日和对象，不推定实际发放或现用格式
theorem standardClaim (month : Nat) :
    standardizedBills true true ∧ (billingStandard 1993 month ↔ month ≤ 7) ∧
    ¬billingStandard 1994 1 := by
  simp [standardizedBills, billingStandard]

abbrev mutualNameApproval (wording approved : Bool) : Prop := wording ∧ approved
abbrev localDomicile (requirements principal : Bool) : Prop := requirements ∧ principal

--@ 38797 38798 | 他州已获准互助险企迁入仍须同类设立要求与本地主营业地；名字合规不代替核准 | 普通非寿互助名称含mutual insurance或mutual assurance，无特例，适用同类设立条件
theorem transferDomicile (principal approval : Bool) :
    (localDomicile approval principal ∧ mutualNameApproval true approval ↔
      principal ∧ approval) ∧ ¬mutualNameApproval false true := by
  simp [localDomicile, mutualNameApproval]
  grind

abbrev territoryData (writing : Bool) : Prop := writing
abbrev zipData (rank : Nat) (joint : Bool) : Prop := rank ≤ 25 ∨ joint
abbrev homeownersBias (children aid disability : Bool) : Prop := children ∨ aid ∨ disability

--@ 38799 38800 38801 | 住房险第26名仍报地区经验而非前25邮区经验及取消数据，但不能因子女、救济或残障区别待遇 | 所有过渡日之后，普通获准在售保险人排名从一，另验联保组织不受名次限；只选三种受保属性
theorem rankedHomeowners (rank : Nat) :
    (territoryData true ∧ ¬zipData rank false ↔ 26 ≤ rank) ∧
    zipData 26 true ∧ homeownersBias false true false ∧ homeownersBias false false true := by
  simp [territoryData, zipData, homeownersBias]
  omega

abbrev heatingOil (units first third deductible : Nat) : Prop :=
  1 ≤ units ∧ units ≤ 4 ∧ first ≥ 50000 ∧ third ≥ 200000 ∧ deductible ≤ 1000
abbrev shortStay (operator platform : Nat) : Prop := operator ≥ 1000000 ∨ platform ≥ 1000000

--@ 38802 38804 | 同一住宅供暖油保障可供额度须分项均达标，短租责任百万则可由平台等额替代 | 州内1至4户业主供暖油第一方及第三方含抗辩，免赔合理、已满足可要求证明；短租经平台且承保范围相当，分别核验非相互抵充
theorem distinctCoverages (units first third : Nat) :
    ¬heatingOil units 150000 100000 1000 ∧
    (heatingOil 4 first third 1000 ↔ 50000 ≤ first ∧ 200000 ≤ third) ∧
    shortStay 0 1000000 ∧ ¬ shortStay 500000 500000 := by
  simp [heatingOil, shortStay]

abbrev creditViolation (deny rating : Bool) : Prop := deny ∨ rating
abbrev drivingCheck (issued : Nat) (used outage checked : Bool) : Prop :=
  issued ≥ 2021 ∧ used ∧ ¬outage ∧ ¬checked

--@ 38803 38805 | 驾驶记录与信用评分分流；信用用于报费率即入禁止，2021年起驾驶记录虽未被该条排除仍须核验 | 私人乘用车，签发年、使用麻州驾驶史，首次查询不可控中断另排除，报价说明独立，核验须先于收款或出单
theorem drivingHistory (year : Nat) (outage : Bool) :
    creditViolation false true ∧ ¬creditViolation false false ∧
    (drivingCheck year true outage false ↔ 2021 ≤ year ∧ ¬outage) := by
  simp [creditViolation, drivingCheck]

abbrev issuerRevocation (insolvent refusal : Bool) : Prop := insolvent ∨ refusal
abbrev compulsoryExam (applying authorized : Bool) : Prop := applying ∨ authorized

--@ 38806 38731 | 准入后外州保险人拒绝法定检查可单独触发强制撤证，单纯一般违法仅有裁量分支 | 主管确信，除拒绝检查外无其他强制事由，已持本州许可，通知程序另核
theorem inspectionRefusal (refusal : Bool) :
    compulsoryExam false true ∧ (issuerRevocation false refusal ↔ refusal) := by
  simp [compulsoryExam, issuerRevocation]

abbrev classChange (voted yes : Nat) : Prop := 2*voted ≤ 3*yes
abbrev nameChange (voted yes : Nat) : Prop := voted < 2*yes
abbrev charterSubmit (d : Nat) : Prop := d ≤ 30

--@ 38807 38808 38809 | 100股有权表决与互助60人出席投票的改业门槛不同，互助更名仅过半，均须30日内送修正文书 | 同一数值赞成票的独立公司，限有效票，变更本身许可，按规定具誓签署
theorem charterVotes (yes : Nat) (h : yes ≤ 60) :
    ¬classChange 100 yes ∧
    (nameChange 60 yes ∧ ¬classChange 60 yes ↔ 31 ≤ yes ∧ yes < 40) ∧
    charterSubmit 30 ∧ ¬charterSubmit 31 := by
  unfold classChange nameChange charterSubmit
  omega

abbrev stockEquipment (paid : Nat) : Prop := paid ≥ 400000
abbrev mutualEquipment (assets ceded : Nat) (approved allRisks : Bool) : Prop :=
  assets ≥ 400000 ∨ (approved ∧ allRisks ∧ 800000 ≤ assets + ceded)

--@ 38737 38810 38813 | 第十七项建筑设备扩业两种40万基数有别，互助不足额时可经批准全再保使合计达80万 | 本州第一项火险公司，股份用实收资本、互助用净现金，受让公司获准，资产数值相等只是实验条件
theorem equipmentReinsurance (amount ceded : Nat) :
    (mutualEquipment amount ceded true true ∧ ¬stockEquipment amount ↔
      amount < 400000 ∧ amount+ceded ≥ 800000) ∧
    ¬mutualEquipment 399999 500000 false true := by
  simp [mutualEquipment, stockEquipment]
  omega

abbrev propertyAbroad (marine outside : Bool) : Prop := marine ∧ outside
abbrev floaterPolicy (qualifying merchandise : Bool) : Prop := qualifying ∧ ¬merchandise
abbrev broadAuthority (surplus : Nat) (life : Bool) : Prop := surplus ≥ 1000000 ∧ ¬life
abbrev autoBreakdown (surplus : Nat) (motorboat : Bool) : Prop := surplus ≥ 600000 ∧ ¬motorboat

--@ 38814 38815 38816 38817 38737 | 第二项本州险企境外财产和个人浮动险路径有别，机械车辆专门60万门槛可在通用百万扩业不足时满足 | 第二项海险授权，州外另获当地资格，非境外互助公司，个人财物非货物；限各条自身路径
theorem marinePowers (surplus : Nat) :
    propertyAbroad true true ∧ ¬floaterPolicy true true ∧ floaterPolicy true false ∧
    (autoBreakdown surplus false ∧ ¬broadAuthority surplus false ↔
      600000 ≤ surplus ∧ surplus < 1000000) ∧ ¬autoBreakdown surplus true := by
  simp [propertyAbroad, floaterPolicy, broadAuthority, autoBreakdown]

abbrev extraPeril (years funds threshold : Nat) (consent fire form reinsurance : Bool) : Prop :=
  (10 ≤ years ∨ consent) ∧ fire ∧ form ∧ (threshold ≤ funds ∨ reinsurance)

--@ 38818 38819 | 住宅和商业同单扩险在475000至524999处分离，满意再保可消除资金差而不免火险同单要求 | 火险获准连续十年，非火附加危险，已核准表单，金额为保户盈余
theorem twoFireMarkets (funds : Nat) (reinsured : Bool) :
    (extraPeril 10 funds 475000 false true true reinsured ∧
      ¬extraPeril 10 funds 525000 false true true reinsured ↔
      475000 ≤ funds ∧ funds < 525000 ∧ ¬reinsured) ∧
    ¬extraPeril 10 funds 475000 true false true true := by
  cases reinsured <;> simp [extraPeril]

abbrev poolLife (sixteenth spread : Bool) : Prop := sixteenth ∧ spread

--@ 38820 38737 38712 | 第十六项寿险的特别分散再保可触及通常同类授权之外的风险 | 分别检验普通同类推及与寿险独立风险分散路径，遵守另定规章，未主张直接承保资格
theorem lifePool : poolLife true true ∧ ¬reinsuranceAuthority false ∧ ¬poolLife false true := by
  decide

abbrev expandLegacy (before : Bool) (yes votes : Nat) : Prop := before ∧ 2*votes ≤ 3*yes
abbrev fraternalVote (yes votes advance : Nat) : Prop := 2*votes ≤ 3*yes ∧ advance ≥ 30

--@ 38821 38822 | 老雇主责任互助扩第六项与限定会员团体改组同为实投三分二，后一另须提前三十日逐人邮告 | 前者在1911年4月6日前组织，后者为176章本州特定团体转股份仅(a)(d)，仅票数与预告
theorem inheritedClasses (votes yes days : Nat) :
    (expandLegacy true yes votes ∧ ¬fraternalVote yes votes days ↔
      2*votes ≤ 3*yes ∧ days < 30) := by
  simp [expandLegacy, fraternalVote]
  grind


abbrev ownAction (beneficiary disease accidental : Bool) : Prop := beneficiary ∧ (disease ∨ accidental)
abbrev annuityGrace (months elapsed interest : Nat) : Prop :=
  12 < months ∧ elapsed ≤ 30 ∧ interest ≤ 6

--@ 38299 38578 | 疾病或事故给付受益人可自行起诉不等于原诉逾期仍可用一年重诉 | 事故指人身伤亡，保险已涵盖，原诉确实不合有效时限
theorem beneficiaryTime (disease accidental : Bool) :
    (ownAction true disease accidental ↔ disease ∨ accidental) ∧
    ¬renewedSuit false false true 6 := by
  simp [ownAction, renewedSuit]

--@ 38381 38583 | 团年金满一年后应缴款宽限三十日与代理罢工终止后三十一日宽限在第31日分离 | 两项独立保单，同日起算实验，约定年息6%，团年金届期在第13个月
theorem annuityAndStrike (d : Nat) :
    (strikeGrace true d ∧ ¬annuityGrace 13 d 6 ↔ d = 31) ∧ ¬annuityGrace 13 30 7 := by
  simp [annuityGrace, strikeGrace]
  omega

abbrev meetingStock (board present : Nat) : Prop := board ≥ 5 ∧ present ≥ 4
abbrev meetingFire (board present : Nat) : Prop := board ≥ 7 ∧ present ≥ 5
abbrev treasurerNeeded (bylaws fire : Bool) : Prop := bylaws ∨ fire
abbrev chairProTem (president vice : Bool) : Prop := ¬president ∧ ¬vice
abbrev bondBefore (bond prior : Bool) : Prop := bond ∧ prior

--@ 38823 38852 38865 | 互助火险董事人数和会议法定数均高于普通股份险企，转引下互助海险七董四到会也不够 | 非紧急状态，无更高内部限制，互助无保证资本选任分配例外，计最低门槛
theorem meetingDifference (board present : Nat) (h : 7 ≤ board) :
    (meetingStock board present ∧ ¬meetingFire board present ↔ present = 4) ∧
    meetingStock 5 4 ∧ ¬meetingFire 6 6 := by
  unfold meetingStock meetingFire
  omega

--@ 38824 38825 38827 38853 | 互助火险转引董事任选规则但必须选财务主管，任职前须担保，原主持和副职均不在可选临时主持 | 公司无章程主席优先，担保人为合格公司，年度投票、秘书等其他程序具备
theorem treasurerBond (president vice : Bool) :
    ¬treasurerNeeded false false ∧ treasurerNeeded false true ∧ ¬bondBefore true false ∧
    (chairProTem president vice ↔ ¬president ∧ ¬vice) := by
  simp [treasurerNeeded, bondBefore, chairProTem]

abbrev sharePayment (months : Nat) (paid : Bool) : Prop := months ≤ 12 ∧ paid
abbrev officerExposure (authorizes prohibited loss : Bool) : Prop := authorizes ∧ prohibited ∧ loss
abbrev investmentForm (corporate nominee bonus : Bool) : Prop := (corporate ∨ nominee) ∧ ¬bonus
abbrev mortgageRoute (ordinary sale approved federal : Bool) : Prop :=
  ordinary ∨ (sale ∧ approved) ∨ federal
abbrev immediateSale (barred extended : Bool) : Prop := barred ∧ ¬extended

--@ 38830 38718 | 股本现金一年缴足是最迟期限，尚余时间不允许未足额即发单；已缴也要营业证明 | 州内股份寿险，同含所需现金盈余，按整月，签署无瑕疵
theorem capitalization (months : Nat) (h : months ≤ 12) :
    sharePayment months true ∧ ¬sharePayment months false ∧
    ¬initialIssue false true true true true := by
  simp [sharePayment, initialIssue, h]

--@ 38829 38833 38842 | 普通抵押不符合§63条件时，自售房产仍须主管批准，联邦住房保险另开路径；违规损失责任与立即处置分别判断 | 固定无其他贷款特许，违法持有财产、董事批准并致股东损失，延期仅作用处置
theorem prohibitedMortgage (delayed : Bool) :
    ¬mortgageRoute false true false false ∧ mortgageRoute false false false true ∧
    officerExposure true true true ∧ ¬officerExposure true true false ∧
    (immediateSale true delayed ↔ ¬delayed) := by
  cases delayed <;> decide

abbrev ladder (three four five six : Nat) : Prop :=
  three+four+five+six ≤ 20 ∧ four+five+six ≤ 10 ∧ five+six ≤ 3 ∧ six ≤ 1

--@ 38831 38832 | 评级六占1%已满仍可增加三级直至总额20%，使用合法名义也不能向高管另付交易好处 | 认可资产归一百分单位，三至六按SVO，分散多家且单户和其他限额均合规，普通投资无报酬例外
theorem securityBands (third : Nat) :
    (ladder third 7 2 1 ↔ third ≤ 10) ∧
    ¬ladder 0 0 0 2 ∧ investmentForm false true false ∧ ¬investmentForm true false true := by
  simp [ladder, investmentForm]

abbrev projectHouses (families accounted assets : Nat) (hotel : Bool) : Prop :=
  25 ≤ families ∧ ¬hotel ∧ 5*accounted ≤ assets
abbrev investmentRealty (unit classTotal all assets : Nat) : Prop :=
  50*unit ≤ assets ∧ 20*classTotal ≤ 3*assets ∧ 5*all ≤ assets

--@ 38835 38836 | 两类地产同受整体20%上限，25户住房支排除酒店，普通投资地产另有单项2%和类合计15% | 获准州内地产，无特别批准，资产100同单位，加入拟交易后账面额已剔除自用和121A
theorem realtyBuckets (all : Nat) :
    (projectHouses 25 all 100 false ↔ all ≤ 20) ∧
    ¬projectHouses 30 all 100 true ∧
    (investmentRealty 2 15 all 100 ↔ all ≤ 20) ∧
    ¬investmentRealty 3 15 20 100 ∧ ¬investmentRealty 2 16 20 100 := by
  unfold projectHouses investmentRealty
  simp <;> omega

abbrev plainEquity (percentage : Nat) (inLaw : Bool) : Prop := percentage ≤ 25 ∧ inLaw
abbrev insurerStake (share lead : Nat) : Prop := (share > 10 → lead ≥ 90) ∧ 40 ≤ share
abbrev charterLimit (charter general : Bool) : Prop := charter ∧ general

--@ 38834 38837 38841 | 普通非保险股份25%线不能套到有偿付能力的保险人持股，取得前通知九十日与一年后40%留存条件相接 | 互助寿险投资，章程限制须见于投资时一般法，保险人单一同权股且保持40%，无特许减持、无主管反对
theorem insurerShares (lead : Nat) :
    ¬plainEquity 40 true ∧ ¬charterLimit true false ∧
    (insurerStake 40 lead ↔ 90 ≤ lead) ∧ ¬insurerStake 10 90 := by
  simp [plainEquity, insurerStake, charterLimit]

abbrev directAdvisory (records : Bool) : Prop := records
abbrev advisorySubsidiary (pct : Nat) (approval : Bool) : Prop := 51 ≤ pct ∨ approval
abbrev partnershipRoute (lp llc domestic : Bool) : Prop := (lp ∨ llc) ∧ domestic

--@ 38738 38838 | 寿险公司自行提供投资咨询须维护相应账册，子公司路径通常须51%或获准降低比例 | 国内本州公司、专营咨询公司，不含例外险企或代理人，核比不同渠道各自条件
theorem advisoryOptions (pct : Nat) :
    (directAdvisory true ∧ ¬advisorySubsidiary pct false ↔ pct < 51) ∧
    advisorySubsidiary 50 true ∧ ¬directAdvisory false := by
  simp [directAdvisory, advisorySubsidiary]

--@ 38839 38840 38834 | 本州寿险的美国法有限合伙份额和有限责任公司权益有特别入口，不能用一般非法人投资限制全盘排除 | 限有限合伙人和有限责任公司相应权益，遵守其他限额，未覆盖外国法组织
theorem entityForms (lp llc : Bool) :
    (partnershipRoute lp llc true ↔ lp ∨ llc) ∧
    ¬partnershipRoute false false true ∧ ¬partnershipRoute true true false := by
  simp [partnershipRoute]

abbrev callShares (net capital : Nat) : Prop := 4*net ≤ 3*capital
abbrev reduceCapital (remaining required : Nat) (approved : Bool) : Prop :=
  required ≤ remaining ∧ approved
abbrev cure (raised lowered : Bool) (months : Nat) : Prop :=
  raised ∨ lowered ∨ months < 3
abbrev certifiedIncrease (executives directors approval : Bool) : Prop :=
  executives ∧ directors ∧ approval
abbrev ordinaryDividend (surplus capital dividend : Nat) : Prop :=
  dividend ≤ surplus ∧ 10*dividend ≤ capital

--@ 38843 38846 | 净资产为股本四分三可催缴，主管通知满三个月未补足或合法减资即停止新业务；低于最低额不能靠减资补救 | 普通持续经营股份公司，主管其他法定认定齐备，未补足，期满后才判
theorem capitalCure (remaining required months : Nat) (h : remaining < required) :
    callShares 75 100 ∧ ¬callShares 76 100 ∧ ¬reduceCapital remaining required true ∧
    (¬cure false false months ↔ months ≥ 3) := by
  simp [callShares, reduceCapital, cure]
  omega

--@ 38845 38847 | 追加股份增资获准后按新额经营可放宽普通现金股利10%路径，仍受实际净盈余限制 | 增资程序证书签誓认可，旧额100新额120，无差额补派及其他审慎分配路径，仅比普通路径
theorem increasedBase (surplus dividend : Nat) :
    certifiedIncrease true true true ∧ ¬certifiedIncrease true true false ∧
    (ordinaryDividend surplus 120 dividend ∧ ¬ordinaryDividend surplus 100 dividend ↔
      dividend ≤ surplus ∧ 11 ≤ dividend ∧ dividend ≤ 12) := by
  simp [certifiedIncrease, ordinaryDividend]
  omega

abbrev initialMutual (double : Bool) (amount risks : Nat) : Prop :=
  if double then amount ≥ 2000000 ∧ risks ≥ 800 else amount ≥ 1000000 ∧ risks ≥ 400
abbrev decisionCompensation (commission bonus authorized : Bool) : Prop :=
  ¬commission ∧ (bonus → authorized)

--@ 38848 38870 | 互助火险与§90A第三项初发单相同百万四百风险，48A(c)另取二百万八百，两项必须同时达标 | 本州财产、无或低于要求的保证资本，登记认证及现金保费全妥，限门槛
theorem initialRisks (amount risks : Nat) :
    (initialMutual false amount risks ∧ ¬initialMutual true amount risks ↔
      amount ≥ 1000000 ∧ risks ≥ 400 ∧ (amount < 2000000 ∨ risks < 800)) := by
  simp [initialMutual]
  omega

--@ 38850 38848 | 互助火险已经满足初始认保数也不能向决定是否承保者给保费提成，董事同意时可另分净利 | 负责人已有固定薪金，不受高管或代理雇用；仅核两种报酬方式
theorem decisionPay (approved : Bool) :
    initialMutual false 1000000 400 ∧ ¬decisionCompensation true false approved ∧
    (decisionCompensation false true approved ↔ approved) := by
  simp [initialMutual, decisionCompensation]

abbrev legacyNotes (early lawful : Bool) : Prop := early ∧ lawful
abbrev assessmentNeeded (available expenses losses : Nat) : Prop := available < expenses + losses
abbrev petitionCourt (neglect claimant : Bool) : Prop := neglect ∧ claimant
abbrev directorsExposure (months : Nat) (failed : Bool) : Prop := months ≥ 6 ∧ failed

--@ 38858 38859 38860 38861 | 早期互助火险存款票据构成会员责任全额，但可用资产不足仍须按比例摊派，怠于执行可先申请法院而未必已达六月董事责任 | 1887年5月21日前组织且合法沿用，扣除未赚保费，已认定请求且无理怠于履行，理赔总额在成员责任内
theorem delayedCall (assets losses expenses months : Nat) :
    legacyNotes true true ∧
    (assessmentNeeded assets expenses losses ∧ petitionCourt true true ∧
      ¬directorsExposure months true ↔ assets < expenses + losses ∧ months < 6) := by
  simp [legacyNotes, assessmentNeeded, petitionCourt, directorsExposure]

abbrev credibleSubscription (president majority filed : Bool) : Prop := president ∧ majority ∧ filed
def marineLiability (falsely : Bool) (due paid : Nat) : Nat := if falsely then due-paid else 0
def subscriptionVote (active : Bool) : Nat := if active then 1 else 0

--@ 38863 38865 38866 | 互助海险认购期内一票不等于付款担保，虚假证明被证实且未缴时责任恰为差额 | 总裁和多数董事认证已存核准，付款已到期无死亡撤销，限虚假认证者，不含资产不足后另签单损失
theorem marineCertificate (paid due : Nat) (h : paid < due) :
    credibleSubscription true true true ∧ subscriptionVote true = 1 ∧
    marineLiability true due paid + paid = due ∧ marineLiability false due paid = 0 := by
  simp [credibleSubscription, subscriptionVote, marineLiability]
  omega

abbrev legacyNotice (months : Nat) : Prop := months ≤ 12
abbrev segregateFund (assets segregated floor : Nat) (vote written : Bool) : Prop :=
  assets ≥ 2000000 ∧ floor ≤ segregated ∧ vote ∧ written
abbrev guarantyShares (shares required : Nat) : Prop := 100 * shares ≥ required

--@ 38869 38859 | 特别历史互助公司虽有不足摊派一般规则，会员逾保单届满或取消一年未获通知仍不负该份额 | 仅§55第一段所指本州互助公司，其他成员责任要件满足
theorem memberCutoff (months : Nat) :
    assessmentNeeded 99 0 100 ∧ (¬legacyNotice months ↔ months > 12) := by
  simp [assessmentNeeded, legacyNotice]

--@ 38872 38881 | 特定互助公司资产200万另划保证基金须投票及书准，寿险互助初签则须实际缴足百元股本满足最低额 | §54(e)第四项与§47第十六项独立主体，前者资产充足，后者仅计已缴保证股，共同比较给定最低额
theorem guarantyAlternatives (required shares : Nat) :
    (segregateFund 2000000 (100*shares) required true true ↔ guarantyShares shares required) ∧
    ¬segregateFund 2000000 (100*shares) required true false := by
  simp [segregateFund, guarantyShares]

abbrev hearingPapers (authorized relevant : Bool) : Prop := authorized ∧ relevant

--@ 38867 38606 | 表单撤准听证至少预告20日，合法听证可传唤相关记录但不延展到无关材料 | 书面告知理由和日期地点均具，限传唤权限及时间，不据预告直接撤准
theorem summonsScope (d : Nat) :
    (withdrawalHearing d ∧ hearingPapers true true ↔ 20 ≤ d) ∧ ¬hearingPapers true false := by
  simp [withdrawalHearing, hearingPapers]

abbrev coveredNuclear (directFire rider : Bool) : Prop := directFire ∨ rider
abbrev sailClass (shop insuredFire : Bool) : Prop := shop ∧ insuredFire

--@ 38907 38909 | 制帆店火险需单独分类，使用注明核风险排除标准保单仍区分直接火损与核损特别批单 | 州内财产，其他承保要件满足，限核反应等所致直接火损，不涵盖一般间接损失
theorem classifiedLoss (rider : Bool) :
    sailClass true true ∧ coveredNuclear true false ∧ (coveredNuclear false rider ↔ rider) := by
  simp [sailClass, coveredNuclear]

abbrev fluctuationDeduction (common : Bool) (lives net : Nat) : Prop :=
  common ∧ 5 ≤ lives ∧ 500000 ≤ net
abbrev qualifiedOpinion (appointed qualified : Bool) : Prop := appointed ∧ qualified
abbrev opinionRoute (afterDate : Bool) (year : Nat) (appointed qualified : Bool) : Prop :=
  if afterDate then qualifiedOpinion appointed qualified else year ≥ 1992 ∧ qualified

--@ 38910 38868 | 年度寿险准备责任外另计波动准备，单一事件五人及五十万必须同时达到才走该项损失扣减 | 本州寿险非第二款例外，金额剔除再保，固定§9基础责任，不计算其他扣减和整体下限
theorem claimFluctuation (lives amount : Nat) :
    (¬fluctuationDeduction true lives amount ↔ lives < 5 ∨ amount < 500000) ∧
    ¬fluctuationDeduction false 6 600000 := by
  simp [fluctuationDeduction]
  omega

--@ 38874 38911 38912 | 寿险年度意见新制需合格且依手册获任，旧§9B年度时间门槛始于1992年终，单看合格身份不足判新制 | 固定州内保险人在保寿险受主管规制，分流以§9B½适用日参数，仅核文义门槛不推旧制允许未任命
theorem manualAppointment (appointed : Bool) :
    opinionRoute false 1992 appointed true ∧ ¬opinionRoute false 1991 appointed true ∧
    (opinionRoute true 2020 appointed true ↔ appointed) := by
  simp [opinionRoute, qualifiedOpinion]


inductive Payer where
  | employer
  | shared
  | employees

abbrev employerPolicy (funding : Payer) (offered : Bool) (eligible insured hmo inState : Nat) : Prop :=
  match funding with
  | .employer => insured = eligible
  | .shared | .employees => offered ∧ participation eligible (insured + hmo) inState

--@ 38285 | 即使两项参保测试均过，雇主全付仍须全员实保；员工分担或全付仍须向全体适格者提供 | §110(A)同一合格保障、直接雇员路径，万人均在本州主要工作，八千实保、无额外HMO计入，未实保的两千也可收到要约
theorem contributionSwitch (offered : Bool) :
    ¬employerPolicy .employer offered 10000 8000 0 8000 ∧
    employerPolicy .employer true 10000 10000 0 10000 ∧
    (employerPolicy .shared offered 10000 8000 0 8000 ↔ offered) ∧
    (employerPolicy .employees offered 10000 8000 0 8000 ↔ offered) := by
  cases offered <;> decide

abbrev feasibleRoster (e inState actual credit : Nat) : Prop :=
  inState ≤ actual ∧ actual ≤ credit ∧ credit ≤ e

--@ 38285 | 参保人数和比例计数可以不同，只知本地人数上限时，人数支完全冗余当且仅当上限不足8000或适格总数不超过10666 | 员工全付或分担且向全体适格者提供，允许所有符合嵌套计数及上限的分布；上限非固定州内实际人数
theorem boundedHeadcount (e cap : Nat) :
    (∀ m c k, feasibleRoster e m c k → m ≤ cap →
      (participation e k m ↔ shareTest e k)) ↔ e ≤ 10666 ∨ cap < 8000 := by
  constructor
  · intro all
    by_cases h : e ≤ 10666 ∨ cap < 8000
    · exact h
    have ex := all 8000 8000 8000 (by unfold feasibleRoster; omega) (by omega)
    unfold participation headTest shareTest at ex
    omega
  · intro h m c k feasible limit
    unfold feasibleRoster at feasible
    unfold participation shareTest headTest
    omega

--@ 38285 | 允许本地人数随总体变化时，任何正数规模都有让误写合取出错的可行分布 | 所有适格者均实保，本地取适格人数减一与7999的较小值；仅比计数，无额外HMO，数学上含零规模
theorem statewideRestrictionMatters (e : Nat) :
    ∃ m c k, feasibleRoster e m c k ∧ participation e k m ∧ ¬jointError e k m ∧
      c = e ∧ k = c ∧ m = min 7999 (e-1) := by
  refine ⟨min 7999 (e-1), e, e, ?_⟩
  unfold feasibleRoster participation jointError shareTest headTest
  omega


end MA.Underwriters57.Underwriters
#print axioms MA.Underwriters57.Underwriters.eitherGround
#print axioms MA.Underwriters57.Underwriters.disputedScope
#print axioms MA.Underwriters57.Underwriters.scopeOnRestrictedFacts
#print axioms MA.Underwriters57.Underwriters.unchangedApplications
#print axioms MA.Underwriters57.Underwriters.nurseAsExaminer
#print axioms MA.Underwriters57.Underwriters.consentAfterFifteen
#print axioms MA.Underwriters57.Underwriters.interestNotAssent
#print axioms MA.Underwriters57.Underwriters.deliveryAndEvidence
#print axioms MA.Underwriters57.Underwriters.contestClauses
#print axioms MA.Underwriters57.Underwriters.laterMember
#print axioms MA.Underwriters57.Underwriters.swornVersusApplication
#print axioms MA.Underwriters57.Underwriters.fraudNotice
#print axioms MA.Underwriters57.Underwriters.asymmetricAges
#print axioms MA.Underwriters57.Underwriters.twoParticipationPaths
#print axioms MA.Underwriters57.Underwriters.redundantHeadcount
#print axioms MA.Underwriters57.Underwriters.invisibleConjunction
#print axioms MA.Underwriters57.Underwriters.localCountAndHMO
#print axioms MA.Underwriters57.Underwriters.contributionPairs
#print axioms MA.Underwriters57.Underwriters.suretyAdmission
#print axioms MA.Underwriters57.Underwriters.securityDepositExcess
#print axioms MA.Underwriters57.Underwriters.singleSuretyBond
#print axioms MA.Underwriters57.Underwriters.jointLossProof
#print axioms MA.Underwriters57.Underwriters.substituteStatement
#print axioms MA.Underwriters57.Underwriters.riderMechanisms
#print axioms MA.Underwriters57.Underwriters.professionalGroup
#print axioms MA.Underwriters57.Underwriters.attendantReports
#print axioms MA.Underwriters57.Underwriters.largerDeductible
#print axioms MA.Underwriters57.Underwriters.leadPolicy
#print axioms MA.Underwriters57.Underwriters.occurrenceNotice
#print axioms MA.Underwriters57.Underwriters.twoWaitingPeriods
#print axioms MA.Underwriters57.Underwriters.dentistChoice
#print axioms MA.Underwriters57.Underwriters.trialProvider
#print axioms MA.Underwriters57.Underwriters.adAndConsent
#print axioms MA.Underwriters57.Underwriters.disabilityOffset
#print axioms MA.Underwriters57.Underwriters.lapseIsNotAgeNotice
#print axioms MA.Underwriters57.Underwriters.plantVersusLayoff
#print axioms MA.Underwriters57.Underwriters.bargainingPriority
#print axioms MA.Underwriters57.Underwriters.divorceReporting
#print axioms MA.Underwriters57.Underwriters.agingTrustGate
#print axioms MA.Underwriters57.Underwriters.memberFunded
#print axioms MA.Underwriters57.Underwriters.serviceExclusion
#print axioms MA.Underwriters57.Underwriters.aggregateAllocation
#print axioms MA.Underwriters57.Underwriters.loanPriority
#print axioms MA.Underwriters57.Underwriters.supportAndAssignment
#print axioms MA.Underwriters57.Underwriters.holderVotes
#print axioms MA.Underwriters57.Underwriters.groupConversion
#print axioms MA.Underwriters57.Underwriters.payrollLead
#print axioms MA.Underwriters57.Underwriters.rewrittenDate
#print axioms MA.Underwriters57.Underwriters.participatingSurplus
#print axioms MA.Underwriters57.Underwriters.surrenderAndMail
#print axioms MA.Underwriters57.Underwriters.weeklyLegacyNotice
#print axioms MA.Underwriters57.Underwriters.retirementCarveout
#print axioms MA.Underwriters57.Underwriters.oneLifeCap
#print axioms MA.Underwriters57.Underwriters.differentDormancy
#print axioms MA.Underwriters57.Underwriters.activityAtLimit
#print axioms MA.Underwriters57.Underwriters.transferAndRelief
#print axioms MA.Underwriters57.Underwriters.petitionsDistinct
#print axioms MA.Underwriters57.Underwriters.warrantyTying
#print axioms MA.Underwriters57.Underwriters.serviceSecurity
#print axioms MA.Underwriters57.Underwriters.serviceReturn
#print axioms MA.Underwriters57.Underwriters.reimbursementSurvives
#print axioms MA.Underwriters57.Underwriters.closedFiles
#print axioms MA.Underwriters57.Underwriters.ruleRevenue
#print axioms MA.Underwriters57.Underwriters.foreignBusiness
#print axioms MA.Underwriters57.Underwriters.indirectParent
#print axioms MA.Underwriters57.Underwriters.processCopies
#print axioms MA.Underwriters57.Underwriters.alienDeposit
#print axioms MA.Underwriters57.Underwriters.wartimeSuspension
#print axioms MA.Underwriters57.Underwriters.unauthorizedPlacement
#print axioms MA.Underwriters57.Underwriters.warningDespiteExemption
#print axioms MA.Underwriters57.Underwriters.mexicoDifference
#print axioms MA.Underwriters57.Underwriters.branchOwnership
#print axioms MA.Underwriters57.Underwriters.approvalIsNotTransfer
#print axioms MA.Underwriters57.Underwriters.collectionThreshold
#print axioms MA.Underwriters57.Underwriters.adjusterPapers
#print axioms MA.Underwriters57.Underwriters.directBilling
#print axioms MA.Underwriters57.Underwriters.jointCommissions
#print axioms MA.Underwriters57.Underwriters.agencyRecords
#print axioms MA.Underwriters57.Underwriters.existingCommission
#print axioms MA.Underwriters57.Underwriters.waiverBeforeRevocation
#print axioms MA.Underwriters57.Underwriters.premiumAgency
#print axioms MA.Underwriters57.Underwriters.firmDeadlines
#print axioms MA.Underwriters57.Underwriters.survivingPartners
#print axioms MA.Underwriters57.Underwriters.brokerThreshold
#print axioms MA.Underwriters57.Underwriters.noticeBelowVolume
#print axioms MA.Underwriters57.Underwriters.titlesAndReferral
#print axioms MA.Underwriters57.Underwriters.trustShortfall
#print axioms MA.Underwriters57.Underwriters.adviceReceipt
#print axioms MA.Underwriters57.Underwriters.ethicsCounts
#print axioms MA.Underwriters57.Underwriters.managerContract
#print axioms MA.Underwriters57.Underwriters.attributedReserves
#print axioms MA.Underwriters57.Underwriters.brokerOffice
#print axioms MA.Underwriters57.Underwriters.reinsuranceRecords
#print axioms MA.Underwriters57.Underwriters.retrocessionContract
#print axioms MA.Underwriters57.Underwriters.intermediarySanctions
#print axioms MA.Underwriters57.Underwriters.officialReceiver
#print axioms MA.Underwriters57.Underwriters.rehabilitationFirst
#print axioms MA.Underwriters57.Underwriters.domicile
#print axioms MA.Underwriters57.Underwriters.reciprocalFiling
#print axioms MA.Underwriters57.Underwriters.contingentThirdParty
#print axioms MA.Underwriters57.Underwriters.equalization
#print axioms MA.Underwriters57.Underwriters.independentDistribution
#print axioms MA.Underwriters57.Underwriters.stays
#print axioms MA.Underwriters57.Underwriters.emergencyVacancies
#print axioms MA.Underwriters57.Underwriters.emergencyLocation
#print axioms MA.Underwriters57.Underwriters.headingsAndTerms
#print axioms MA.Underwriters57.Underwriters.rebateOffer
#print axioms MA.Underwriters57.Underwriters.replacementNotWithdrawal
#print axioms MA.Underwriters57.Underwriters.unauthorizedClause
#print axioms MA.Underwriters57.Underwriters.abatement
#print axioms MA.Underwriters57.Underwriters.refundNotice
#print axioms MA.Underwriters57.Underwriters.aggregateEstate
#print axioms MA.Underwriters57.Underwriters.strikeConsequences
#print axioms MA.Underwriters57.Underwriters.exactlyTwentyFive
#print axioms MA.Underwriters57.Underwriters.mutualVotes
#print axioms MA.Underwriters57.Underwriters.solicitationAndHearing
#print axioms MA.Underwriters57.Underwriters.riderInspection
#print axioms MA.Underwriters57.Underwriters.motorInstallments
#print axioms MA.Underwriters57.Underwriters.interlocks
#print axioms MA.Underwriters57.Underwriters.lenderUses
#print axioms MA.Underwriters57.Underwriters.collisionWaiting
#print axioms MA.Underwriters57.Underwriters.reconsideration
#print axioms MA.Underwriters57.Underwriters.proxyThreshold
#print axioms MA.Underwriters57.Underwriters.unfairReimbursement
#print axioms MA.Underwriters57.Underwriters.homeownerMarketing
#print axioms MA.Underwriters57.Underwriters.separateCarrierClocks
#print axioms MA.Underwriters57.Underwriters.votesCannotPool
#print axioms MA.Underwriters57.Underwriters.asymmetricConversion
#print axioms MA.Underwriters57.Underwriters.indirectMajority
#print axioms MA.Underwriters57.Underwriters.boardVoteSwitch
#print axioms MA.Underwriters57.Underwriters.twoFilings
#print axioms MA.Underwriters57.Underwriters.lawyerDirector
#print axioms MA.Underwriters57.Underwriters.mutualName
#print axioms MA.Underwriters57.Underwriters.priorApprovalLimits
#print axioms MA.Underwriters57.Underwriters.closedBlock
#print axioms MA.Underwriters57.Underwriters.regulationBoundary
#print axioms MA.Underwriters57.Underwriters.insurerApproval
#print axioms MA.Underwriters57.Underwriters.controlBoundary
#print axioms MA.Underwriters57.Underwriters.holdingRatios
#print axioms MA.Underwriters57.Underwriters.registerMaximum
#print axioms MA.Underwriters57.Underwriters.bankingChannels
#print axioms MA.Underwriters57.Underwriters.reinsuranceSilence
#print axioms MA.Underwriters57.Underwriters.lifeBrokerEntry
#print axioms MA.Underwriters57.Underwriters.financeAndSettlement
#print axioms MA.Underwriters57.Underwriters.recordsNotReports
#print axioms MA.Underwriters57.Underwriters.inquiryAndPenalty
#print axioms MA.Underwriters57.Underwriters.rescissionNotice
#print axioms MA.Underwriters57.Underwriters.settlementFraud
#print axioms MA.Underwriters57.Underwriters.settlementRange
#print axioms MA.Underwriters57.Underwriters.limitationValidity
#print axioms MA.Underwriters57.Underwriters.pharmacyAudit
#print axioms MA.Underwriters57.Underwriters.actuarialSummary
#print axioms MA.Underwriters57.Underwriters.rideStages
#print axioms MA.Underwriters57.Underwriters.warehouseSite
#print axioms MA.Underwriters57.Underwriters.waiverWindow
#print axioms MA.Underwriters57.Underwriters.householdDriver
#print axioms MA.Underwriters57.Underwriters.singleRefusal
#print axioms MA.Underwriters57.Underwriters.underwritingBias
#print axioms MA.Underwriters57.Underwriters.laterBill
#print axioms MA.Underwriters57.Underwriters.restoredFunds
#print axioms MA.Underwriters57.Underwriters.capitalAndNotice
#print axioms MA.Underwriters57.Underwriters.supplementaryRisk
#print axioms MA.Underwriters57.Underwriters.affectedProviders
#print axioms MA.Underwriters57.Underwriters.matchingClaimant
#print axioms MA.Underwriters57.Underwriters.queryRoutes
#print axioms MA.Underwriters57.Underwriters.claimReports
#print axioms MA.Underwriters57.Underwriters.schoolSchedule
#print axioms MA.Underwriters57.Underwriters.reinsuranceForm
#print axioms MA.Underwriters57.Underwriters.charterContinuity
#print axioms MA.Underwriters57.Underwriters.agencyTerritory
#print axioms MA.Underwriters57.Underwriters.domesticPapers
#print axioms MA.Underwriters57.Underwriters.officerRetirement
#print axioms MA.Underwriters57.Underwriters.benefitFunds
#print axioms MA.Underwriters57.Underwriters.charityVoucher
#print axioms MA.Underwriters57.Underwriters.prospectiveInjunction
#print axioms MA.Underwriters57.Underwriters.bylawsReview
#print axioms MA.Underwriters57.Underwriters.workersClaims
#print axioms MA.Underwriters57.Underwriters.evidenceCharge
#print axioms MA.Underwriters57.Underwriters.budgetReport
#print axioms MA.Underwriters57.Underwriters.parityAndAuthorization
#print axioms MA.Underwriters57.Underwriters.modificationNotCure
#print axioms MA.Underwriters57.Underwriters.standardClaim
#print axioms MA.Underwriters57.Underwriters.transferDomicile
#print axioms MA.Underwriters57.Underwriters.rankedHomeowners
#print axioms MA.Underwriters57.Underwriters.distinctCoverages
#print axioms MA.Underwriters57.Underwriters.drivingHistory
#print axioms MA.Underwriters57.Underwriters.inspectionRefusal
#print axioms MA.Underwriters57.Underwriters.charterVotes
#print axioms MA.Underwriters57.Underwriters.equipmentReinsurance
#print axioms MA.Underwriters57.Underwriters.marinePowers
#print axioms MA.Underwriters57.Underwriters.twoFireMarkets
#print axioms MA.Underwriters57.Underwriters.lifePool
#print axioms MA.Underwriters57.Underwriters.inheritedClasses
#print axioms MA.Underwriters57.Underwriters.beneficiaryTime
#print axioms MA.Underwriters57.Underwriters.annuityAndStrike
#print axioms MA.Underwriters57.Underwriters.meetingDifference
#print axioms MA.Underwriters57.Underwriters.treasurerBond
#print axioms MA.Underwriters57.Underwriters.capitalization
#print axioms MA.Underwriters57.Underwriters.prohibitedMortgage
#print axioms MA.Underwriters57.Underwriters.securityBands
#print axioms MA.Underwriters57.Underwriters.realtyBuckets
#print axioms MA.Underwriters57.Underwriters.insurerShares
#print axioms MA.Underwriters57.Underwriters.advisoryOptions
#print axioms MA.Underwriters57.Underwriters.entityForms
#print axioms MA.Underwriters57.Underwriters.capitalCure
#print axioms MA.Underwriters57.Underwriters.increasedBase
#print axioms MA.Underwriters57.Underwriters.initialRisks
#print axioms MA.Underwriters57.Underwriters.decisionPay
#print axioms MA.Underwriters57.Underwriters.delayedCall
#print axioms MA.Underwriters57.Underwriters.marineCertificate
#print axioms MA.Underwriters57.Underwriters.memberCutoff
#print axioms MA.Underwriters57.Underwriters.guarantyAlternatives
#print axioms MA.Underwriters57.Underwriters.summonsScope
#print axioms MA.Underwriters57.Underwriters.classifiedLoss
#print axioms MA.Underwriters57.Underwriters.claimFluctuation
#print axioms MA.Underwriters57.Underwriters.manualAppointment
#print axioms MA.Underwriters57.Underwriters.contributionSwitch
#print axioms MA.Underwriters57.Underwriters.boundedHeadcount
#print axioms MA.Underwriters57.Underwriters.statewideRestrictionMatters

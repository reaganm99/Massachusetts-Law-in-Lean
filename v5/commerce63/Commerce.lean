import Std
namespace MA.Commerce63.Commerce
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section3B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section3C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter100A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter101/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter102/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter103/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter104A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section2C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter105A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-301
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-302
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-303
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-304
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-305
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-306
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-307
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-308
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-309
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-310
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-103
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-105
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-204
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-210
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-301
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-302
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-303
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-304
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-305
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-306
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-307
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-308
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-309
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-310
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-311
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-312
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-313
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-314
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-315
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-317
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-319
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-320
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-321
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-322
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-323
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-324
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-325
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-326
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-327
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-328
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-401
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-402
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-403
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-503
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-504
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-505
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-506
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-507
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-508
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-509
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-510
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-511
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-512
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-513
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-514
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-515
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-613
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-701
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-704
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-707
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-720
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-721
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2/Section2-724
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-205
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-208
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-301
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article2A/Section2A-302
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section41A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section41B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section41C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section46F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter156/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section11B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section11C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section17N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section4


def businessFirm (owners : Nat) (joint gain special pre1923 : Bool) :=
  decide (2≤owners) && joint && gain && (!special || pre1923)
--@ 30076 30077 30042 | 同处执业并共同营利有两人门槛，按分成收租而无共同经营不能靠收益推定补足 | 固定职业属业务，排除有限合伙；若按其他法成立，pre1923表示在1923年元旦前本州亦会认作合伙，非单看成立日
theorem practice (owners : Nat) (special old received rent : Bool) :
    ((businessFirm owners true true special old ∧ ¬businessFirm owners false true special old) ∧
      received ∧ ¬(received ∧ ¬rent)) ↔
      owners≥2 ∧ (¬special ∨ old) ∧ received ∧ rent := by simp [businessFirm];grind
--@ 30077 30038 | 收到随利润浮动的借款利息无合伙推定，公开自称合伙人仍可能对信赖而授信者负责 | 无实际合伙，公开表示已为授信者获悉但非本人或在本人知情下传达，限制于§16第一款
theorem holdingOut (published relied credit interest : Bool) :
    ((published ∧ relied ∧ credit) ∧ ¬(credit ∧ ¬interest)) ↔
    published ∧ relied ∧ credit ∧ interest := by grind
def partnershipNotice (oral writing proper consentsFraud : Bool) :=
  (oral || (writing && proper)) && !consentsFraud
--@ 30053 30034 | 营业地交合适收件人的事实书面说明可令合伙获通知，口述直达或收件合伙人参与欺骗时该增量消失 | 欺骗指针对合伙实施或同意，排除实际知悉、恶意事实及其他人应传递的知识；口述为已直接告知
theorem noticeIncrement (oral proper fraud : Bool) :
    partnershipNotice oral true proper fraud ≠ partnershipNotice oral false proper fraud ↔
    ¬oral ∧ proper ∧ ¬fraud := by simp [partnershipNotice];grind
def usualBind (power actual badFaith : Bool) :=
  power || !(actual || badFaith)
--@ 30079 30053 30033 | 表面日常业务虽无实权仍可约束，但合伙事务陈述作为证据另须权限；相对人恶意事实计入知情 | 普通合伙、同一陈述与合同服从同一授权，排除§9(3)特别行为、表见另源和独立证据规则
theorem evidenceSplit (power actual badFaith : Bool) :
    (usualBind power actual badFaith ∧ ¬power) ↔ ¬power ∧ ¬actual ∧ ¬badFaith := by
  simp [usualBind];grind
--@ 30032 30079 30078 | 以合伙资金取得并登记在合伙名下的不动产，以同名处分；明知无权的首受让人后来转让给无知善价取得人可阻断追回 | 无相反意图，交易表面日常、最初确无实权，不含登记有限责任合伙的签署保护，后手实际及恶意知情统一为knows
theorem onwardSale (knowsFirst value knowsNext : Bool) :
    (¬usualBind false knowsFirst false ∧
      ¬(¬usualBind false knowsFirst false ∧ ¬(value ∧ ¬knowsNext))) ↔
     knowsFirst ∧ value ∧ ¬knowsNext := by simp [usualBind];grind
--@ 30070 30073 30074 | 注册表可选列不动产授权人；登记良好证明与善意依赖保护并不等价 | 仍有效注册，授权人确为修订备案列名者，以合伙名义签可登记文件；仅问§48拘束与§49按请求缴费发证，其他救济不排除
theorem filedAgent (listed reliance reports fees : Bool) :
    ((listed ∧ reliance) ∧ ¬(reports ∧ fees ∧ listed)) ↔
    listed ∧ reliance ∧ (¬reports ∨ ¬fees) := by grind
def passiveDebt (registered ordinary permission : Bool) :=
  (ordinary || permission) && !registered
--@ 30035 30037 30039 | 非合伙人受害，业务通常或经同意的侵权可归合伙；非本人过错的一般合伙人在事后加入只以合伙财产对旧债履行 | 固定有损失及不当行为，非专业服务、未另担责，无加入时独立侵权。比较是否可追个人财产，保留合伙财产
theorem oldDebt (registered ordinary permission joinedLater : Bool) :
    ((ordinary ∨ permission) ∧ ¬(passiveDebt registered ordinary permission ∧ ¬joinedLater)) ↔
    (ordinary ∨ permission) ∧ (registered ∨ joinedLater) := by simp [passiveDebt];grind
--@ 30070 30037 | 注册有效期发生的非本人过错债务，之后注销不倒追。只在起债时点位于注册区间且现已注销时与查询现状的算法有差 | 非专业服务无保证；时点为完全排序，注册即时生效，注销生效点起不再有效，债已发生
theorem historicalShield (file debt cancel now : Nat) (order : file<cancel ∧ debt≤now) :
    ((file≤debt ∧ debt<cancel) ∧ ¬(file≤now ∧ now<cancel)) ↔
    file≤debt ∧ debt<cancel ∧ cancel≤now := by omega
--@ 30040 30070 | 注册要多数授权，撤回要三分之二，接纳新合伙人默认全体；同一赞成票只够前两者的区间 | 仅§45签署授权，非实际填报，未变更合伙默认一致要求，分数按上取整
theorem consentBands (yes total : Nat) :
    (total<2*yes ∧ 2*total≤3*yes ∧ yes<total) ↔
    (2*total+2)/3 ≤ yes ∧ yes<total := by omega
--@ 30070 30074 | 二月末年报逾期不立即终止注册；有效通知后若迟至撤销当日才补交齐全，无法主张法定提前补正保护 | 登记满次年，欠报及费用，欲依法撤销且通知指定齐，日差从邮寄有效通知算；仅审60日与补齐早于生效日，未认定必撤
theorem cureGap (notice report payment : Nat) :
    (60≤notice ∧ report≤notice ∧ payment≤notice ∧ ¬max report payment<notice) ↔
    60≤notice ∧ max report payment=notice := by omega
--@ 30042 30071 30072 | 合格外州LLP使用原注册地认可的相似后缀可与本州后缀门分歧，仍须本地登记 | 依外州法治理且在该州注册，特种行业限制另审，后缀均在名尾。仅核名称及本地登记两个条件，不适用本州内部责任法
theorem suffix (filed standard similar : Bool) :
    ((filed ∧ (standard ∨ similar)) ∧ ¬(filed ∧ standard)) ↔
    filed ∧ ¬standard ∧ similar := by grind
--@ 30070 | 专业责任保险可由足额指定隔离的合格资金替代，普通资产充足不足以等同 | 指定额为行业主管制定，资金形态已合格；不测试两类部分金额可否合并
theorem substituteFunds (policy escrow minimum : Nat) (segregated : Bool) :
    ((minimum≤policy ∨ (segregated ∧ minimum≤escrow)) ∧ ¬minimum≤policy) ↔
    policy<minimum ∧ segregated ∧ minimum≤escrow := by grind
def infoRight (member representative demand : Bool) :=
  (member || representative) && demand
--@ 30041 30043 30050 | 账簿随时查阅与要求提供信息不同，单独受让利益只得利润，死亡或无行为能力合伙人的法定代表可另依请求获信息 | 业务存续，受让未入伙，无改变默认的协议。仅比较受让人兼任法代及合伙人身份，不排除他法权限
theorem twoHats (member representative demand : Bool) :
    (infoRight member representative demand ∧ ¬member) ↔
    ¬member ∧ representative ∧ demand := by simp [infoRight];grind
--@ 30044 30045 30048 | 私占特定合伙财物牟利未获同意，应为合伙信托持有，足以触发正式账目请求 | 固定使用合伙财产取得正利润，无其他交易、排斥、合同或公平事由。私用同意同时覆盖取得利益
theorem specificProfit (consent : Bool) (profit : Nat) :
    ((if consent then 0 else profit)>0 ∧ ¬consent) ↔ profit≥1 ∧ ¬consent := by
  cases consent <;> simp <;> omega
--@ 30047 30048 30049 30050 | 特定财产权、管理与利润剩余权分开，单独转利益可让利润而不能单独转特定物权，也不自动移管理权 | 固定按合同转全部利益，未并同全体特定物权，受让人未另获协议，二人原有平分利润且可整分
theorem economicOnly (distributable : Nat) (jointTransfer agreement : Bool) :
    ((distributable/2>0 ∧ ¬jointTransfer ∧ ¬agreement) ↔
    distributable≥2 ∧ ¬jointTransfer ∧ ¬agreement) := by grind
--@ 30048 30051 | 合伙人个人判决债权可申请扣利益而非执行特定物。用合伙财产赎回另须未受扣者全同意 | 假定已依法设负担且止赎前，一名行动合伙人，比较改用其个人财产的增量；不审豁免
theorem redemption (available total agreed : Nat) (h : agreed≤total) (debt : Nat) :
    (debt≤available ∧ ¬(debt≤available ∧ agreed=total)) ↔
    debt≤available ∧ agreed<total := by omega
--@ 30046 30051 30056 | 利益因法院扣押后售出，买受人申请解散时区分扣押令发生时的随时合伙与约定期限届满 | 延续未结清无新明定协议，§23仅延续相容的权利义务，随时状态独立给定；不以受让即时解散
theorem buyerPetition (atWill : Bool) (today expiry : Nat) :
    ((atWill ∨ expiry<today) ∧ ¬expiry<today) ↔ atWill ∧ today≤expiry := by grind
--@ 30052 30054 30055 30068 | 合伙人死亡触发解散及请求结算权起算，清算完成前合伙仍存续 | 固定无改约或延续业务，死亡时刻D，终结时刻W；决定债息起算另审
theorem closingWindow (death finished day : Nat) (h : death<finished) :
    ((death≤day ∧ ¬finished≤day) ↔ day-death<finished-death ∧ death≤day) := by omega
--@ 30057 30058 30037 | 解散后新交易的内部分担，因行为解散须知情，死亡或破产另以通知为足；§15免责优先 | 非清算或完成未结交易，除§34所列无其他不负担理由。知识含恶意，通知独立
theorem contributionNotice (knows notified shield : Bool) :
    ((¬shield ∧ ¬knows) ∧ ¬(¬shield ∧ ¬(knows ∨ notified))) ↔
    ¬knows ∧ notified ∧ ¬shield := by grind
def outsider (credit known informed advertised : Bool) :=
  !informed && (credit || (known && !advertised))
--@ 30057 30059 | 解散公告只切断原知悉合伙而未授信的无通知第三人路径，曾授信者另算 | 合法业务、清算权限在、行动人未破产，非清算而本来会约束的新交易，知悉或通知统一为informed
theorem newspaper (credit known informed : Bool) :
    outsider credit known informed true ≠ outsider credit known informed false ↔
    ¬credit ∧ known ∧ ¬informed := by simp [outsider];grind
--@ 30060 | 仅由他人承担旧债不释放原合伙人，债权人知道承担并同意实质改变性质或期限才触发第三款 | 已有承接，排除另有明示或可推知的三方免责协议
theorem novation (knows consent nature timing : Bool) :
    ((knows ∧ consent ∧ (nature ∨ timing)) ∧ ¬nature) ↔
    knows ∧ consent ∧ ¬nature ∧ timing := by grind
--@ 30061 30062 | 违约解散者无默认清算权，守约者全愿依法继续时违约人估值不含商誉且减损害 | 无另约，守约者满足§38(2b)付款或担保及赔偿要求，无申请法院清算。净值不低于损害，不推负额可免责
theorem goodwill (net goodwill damages : Nat) (h : damages≤net) :
    ((net+goodwill-damages)-(net-damages)=goodwill) ∧
    (net+goodwill-damages=net-damages ↔ goodwill=0) := by omega
--@ 30063 30065 | 欺诈撤销的购份款、出资与垫款只在外债满足后对剩余享留置，不能把普通利润提前兑付 | 固定只有外债及撤销人的三类款项，无其他物权及追偿；外债优先按一致读取
theorem rescission (assets third price capital advance : Nat) (h : 0<price) :
    min (assets-third) (price+capital+advance)=price+capital+advance ↔
    third+price+capital+advance≤assets := by omega
--@ 30040 30065 | 一名合伙人无力分摊，余二人等分其缺口，形成相同净出资并补足全部 | 三人等分、无§15免责，负债缺口六倍k，第一人全无清偿力，其他人有能力，额外追偿仅多付额
theorem insolvency (k : Nat) :
    let each := 6*k/3
    let increase := each/2
    2*(each+increase)=6*k ∧ ((each+increase)-each=k) := by dsimp;omega
--@ 30066 30067 | 退休后未清算续营，原债权人先取。选择归属利润替代利息未必改变退休人最终可收额 | 依§41(1)已转让继续且未结算，§41(8)对优先权范围内未清偿旧债优先，余款足额可收。假设利润大于利息，无异约
theorem continuation (value interest profit oldDebt : Nat) (h : interest<profit) :
    value+profit-oldDebt = value+interest-oldDebt ↔ value+profit≤oldDebt := by omega


def allowedName (containsLimited shared earlier : Bool) :=
  !containsLimited || shared || earlier
def creditorClaim (permittedUse extended actualNotice shared : Bool) :=
  permittedUse && extended && !actualNotice && !shared
--@ 30093 30091 | 有限合伙人姓名获准使用与对债权人免责非同一谓词；仅旧商号例外成立时仍可能负责 | 姓名实际出现，知情许可，非兼任普通合伙人，shared指也为另一普通合伙人或其法人名称，earlier指该业务在本人入伙前已用。只读§19(d)无实际知情的授信者路径
theorem priorName (shared earlier credit knows : Bool) :
    (allowedName true shared earlier ∧ creditorClaim true credit knows shared) ↔
    earlier ∧ ¬shared ∧ credit ∧ ¬knows := by
  simp [allowedName,creditorClaim];grind
--@ 30091 30093 | 错把§2(2)两款全引入§19(d)只会在旧名独立成立且债权人无实际知情等全齐时错放 | 假想误引；同人非普通合伙人，姓名出现，其他命名要求满足，不涉控制经营
theorem selectiveCitation (permit extended knows shared earlier : Bool) :
    creditorClaim permit extended knows shared ≠
      creditorClaim permit extended knows (shared || earlier) ↔
    permit ∧ extended ∧ ¬knows ∧ ¬shared ∧ earlier := by
  simp [creditorClaim];grind
--@ 30080 30099 30098 30091 | 一人兼具普通及有限身份不补两人最低人数，也不因有限身份消除普通责任 | 固定登记及其余要件，至少一个普通和一个有限角色。普通合伙债务且无法定例外，考察共几人，不要求两个角色由不同人独占
theorem dualClass (joint ordinaryOnly limitedOnly : Nat)
    (one : joint=1) :
    (joint+ordinaryOnly≥1 ∧ joint+limitedOnly≥1 ∧ joint+ordinaryOnly+limitedOnly<2) ↔
    ordinaryOnly=0 ∧ limitedOnly=0 := by omega
--@ 30098 30099 30037 | 普通合伙人另作有限出资后，普通共同债与§13所归侵权连带类别仍按其普通身份 | 非LLP且无免除、非新入伙前旧债；仅测试以有限出资为统一上界会漏掉的可主张金额，普通共同债不作单人分摊
theorem notCapped (tort contribution paid : Nat) (h : paid≤tort) :
    (tort-paid)-min contribution (tort-paid) = tort-(paid+contribution) := by omega
--@ 30090 30100 30091 | 约定同投选普通合伙人，有限方在注册投资公司即使无约定仍有选举权，单投此票不构成控制 | 只测双方投票资格，普通方须协议授予，有限方比较§18(b)法定增量，排除其他控制和姓名责任
theorem investorVote (grantGP grantLP registered : Bool) :
    ((grantGP ∧ (grantLP ∨ registered)) ∧ ¬(grantGP ∧ grantLP)) ↔
      grantGP ∧ registered ∧ ¬grantLP := by grind
--@ 30091 30094 | 误作有限合伙人的善意出资者发现后补证，第三方实际善意相信其为普通合伙人且交易早于更正，方落入特殊责任 | 固定补正手续完整，仅取补证非退出路径；对照真有限合伙人控制责任还需实际控制及基于行为的合理相信，不能只看对方信念
theorem mistakenInvestor (transaction correction : Nat) (goodBelief control reasonable : Bool) :
    ((transaction<correction ∧ goodBelief) ∧ ¬(control ∧ reasonable)) ↔
    transaction<correction ∧ goodBelief ∧ (¬control ∨ ¬reasonable) := by grind
--@ 30104 30140 | 保名60日与获准续展60日各十美元，满额保名后另立有限合伙原证150 | 固定申请人适格名称可用，仅按§61文字，950 CMR 108.11另列200，非实际缴费指引，书面续展已准；日号1起
theorem reservation (day : Nat) :
    ((60<day ∧ day≤120) ↔ 1≤day-60 ∧ day-60≤60) ∧
    10+10+150=170 := by omega
--@ 30147 30089 | 仅比较原证文件与合伙人记录时点，后者迟登记导致有限身份在设立后尚未取得 | 原证实质合规且无指定延迟设立时间，按§17两时取晚，实际准入条件已满足
theorem laterEntry (file record now : Nat) :
    (file≤now ∧ ¬max file record≤now) ↔ file≤now ∧ now<record := by omega
--@ 30082 30083 30084 | 原证全体签署少一人不能靠两套文件治愈，受损第三人可请法院命登记 | 其余合法，费用齐，固定被要求者拒签、申请人实际受损、法院认定应签且确有拒绝；仅算未走法院前合格文件份数
theorem missingSignature (people signatures copies : Nat) (h : signatures≤people) :
    (2≤copies ∧ ¬(signatures=people ∧ 2≤copies)) ↔
    copies≥2 ∧ people-signatures>0 := by omega
--@ 30084 30087 | 两份签章副本由秘书留一返一，返还后普通方另向每位有限合伙人送副本 | 无另约，逐人一份不共用，计一原证的全流程副本，不新增法定提交份数
theorem filingCopies (limited : Nat) (h : limited≥1) : 1+1+limited>2 ∧ (1+1+limited=3 ↔ limited=1) := by omega
--@ 30148 30085 30082 | 入伙修订三十日内提交的未及时修订责任保护不抹除签署原证时明知或应知虚假的独立入口 | 限原证普通合伙人，本人签署为变量，虚假独立于嗣后新入伙，信赖损失已发生，不评价损害额
theorem twoStatements (delay : Nat) (signed knows shouldKnow falseFact : Bool) :
    let personal := signed ∧ knows
    let gp := knows ∨ shouldKnow
    (delay≤30 ∧ (personal ∨ gp) ∧ falseFact) ↔
    (delay≤30 ∧ (knows ∨ shouldKnow) ∧ falseFact) := by grind
--@ 30081 30084 | 解散且清算开始需注销，无有限合伙人时独立触发；提交延后注销文件不代表即时生效 | 自愿注销，文件载有确定的较晚生效日，未涉法院命令，比较触发与当前已生效
theorem cancellation (dissolving winding noneLeft : Bool) (file today effective : Nat)
    (h : file≤today) :
    (((dissolving ∧ winding) ∨ noneLeft) ∧ ¬(dissolving ∧ winding) ∧ today<effective) ↔
    noneLeft ∧ (¬dissolving ∨ ¬winding) ∧ file≤today ∧ today<effective := by grind
--@ 30115 30126 30147 | 送达代理人辞任提交后第31日终止，合格继任须书面同意。第31日同日衔接无按日空档 | 固定地址及证书其余合规，本州居民新代理同意，换任在本日开始有效。仅比较日粒度，不论日内次序
theorem agencyGap (file replacement : Nat) :
    (∃ day : Nat, file+31≤day ∧ day<replacement) ↔ file+32≤replacement := by
  constructor
  · rintro ⟨d,h,k⟩;omega
  · intro h; exact ⟨file+31,by omega⟩
--@ 30127 30095 30115 | 本部按最低要求保留最近三年报税副本与有限方可合理要求每年税表有差距 | 固定本州记录处、合理请求且已出具，年序从1为最近，不从保存期裁掉§21其他请求途径；不判历史件能否重建
theorem archivedReturns (age : Nat) (requested : Bool) :
    (requested ∧ age≥1 ∧ ¬(1≤age ∧ age≤3)) ↔ requested ∧ age≥4 := by grind
--@ 30089 30096 30080 | 协议可口头有效，但未规定追加准入时，直接取得有限份额与新增普通资格默认均需全体书面同意 | 固定原证已交，协议分别无两类准入规则，非受让，书面及口头赞成互斥且总数恰全体，另须普通人记名
theorem additional (oral signed total : Nat) (h : oral+signed=total) (named : Bool) :
    ((signed=total) ≠ (signed=total ∧ named)) ↔ oral=0 ∧ ¬named := by grind
--@ 30097 | 非自愿接管未撤销未停止与针对其重整程序未驳回的普通身份终止，90日至120日分开 | 同日起算，已过整日，非自愿且未同意，无全员当时特别书面同意，无协议书面改定及其他事由
theorem receivership (day : Nat) :
    ((90≤day ∨ 120≤day) ∧ ¬120≤day) ↔ 0<day-89 ∧ day-89≤30 := by omega
--@ 30101 30102 30127 | 书面承诺提供服务，不能履行仍可由合伙选择按所记未履行价值补现 | 固定有限合伙人签字且承诺可执行，无改约，未减免，已履行不超过记录额，无能力非免责
theorem cashCall (stated performed : Nat) (h : performed≤stated) (choose : Bool) :
    ((if choose then stated-performed else 0)>0) ↔ choose ∧ performed<stated ∧ stated=performed+(stated-performed) := by
  cases choose <;> simp <;> omega
--@ 30102 | 对内一致减免并非对依赖原书面义务的债权人立即生效 | 依赖行为严格发生在签字后改文前，给定确有依赖。比较针对已同意但尚未修改记录的区间
theorem relianceWindow (sign release edit transaction : Nat) (h : sign<release) :
    (release≤transaction ∧ sign<transaction ∧ transaction<edit) ↔
    transaction-release<edit-release ∧ release≤transaction := by omega
--@ 30103 30105 30127 30101 | 书面未定时损益与分配均按已收到未退还的记录价值，追加同额承诺而未履行不增权重 | 以甲已到位额a、乙b，承诺为未交而非已作为出资交付的票据，比较误加至甲的归一化权重，交叉相乘
theorem promisedWeight (a b extra : Nat) :
    ((a+extra)*(a+b)=a*(a+b+extra)) ↔ extra=0 ∨ b=0 := by
  have h : (a+extra)*(a+b)=a*(a+b+extra)+extra*b := by
    simp [Nat.add_mul,Nat.mul_add]; rw [Nat.mul_comm extra a]; omega
  rw [h];simp [Nat.mul_eq_zero]
--@ 30106 30111 30112 | 合伙协议分配时点带来债权人地位仍须符合分配后偿债约束。恰好相等可过 | 存续且未退出、分配时间已到，外债排除因份额对合伙人负债，固定起始资产足额，以现金测试可领取部分，不断言债权消灭
theorem distributionCap (assets outside due : Nat) (h : outside≤assets) :
    let paid := min due (assets-outside)
    outside≤assets-paid ∧ (paid<due ↔ outside+due>assets) ∧
    (paid<due → assets-paid=outside) := by dsimp;omega
--@ 30107 30108 30109 | 同给书面通知，普通方可退出但违约可抵损；有限方无约定退出条件及确定解散期时须提前六月 | 向各自全体规定对象按地址送达，普通方违约且已主张抵销，普通权益额用退出日合理公平价，损害限额内，无特别分配规则
theorem exits (lead value damages : Nat) (h : damages≤value) :
    (¬6≤lead ∧ value-damages<value) ↔ lead<6 ∧ 0<damages := by omega
--@ 30110 | 合伙人不能强求实物，但被迫接受资产比例仅就超出分配比例部分受保护 | 无书面改约，以百分数同尺度，份额本为p，强派多给额e
theorem inKind (p e : Nat) : (p+e)-p=e ∧ (p+e≤p ↔ e=0) := by omega
def returnRisk (wrongful : Bool) (months amount needed : Nat) :=
  if wrongful then (if months<72 then amount else 0) else (if months<12 then min amount needed else 0)
--@ 30113 | 合法返还一年内限持有期间债权人必要额，违法返还六年内全额，第二至第六年间正额才分歧 | 已按§38(c)认定返还，月份按周年起算整月位置，排除顺延中止、另行契约责任
theorem restitution (months amount needed : Nat) (h : 12≤months) :
    returnRisk true months amount needed ≠ returnRisk false months amount needed ↔
    months<72 ∧ amount>0 := by
  simp [returnRisk, Nat.not_lt.mpr h];omega


def classMajority (yes total : Nat) := decide (total<2*yes)
--@ 30088 | 两类有限方各须严格过半利润份额，全体普通方通过也不能以合并过半代之 | §16A(c)境内有限合伙默认，非按人头。若第二类差半数k，第一类超半数j，则只在j大于k时混算通过。k可为零
theorem groupConsent (a b j k : Nat) (high : j≤a) (low : k≤b) :
    let separate := classMajority (a+j) (2*a) && classMajority (b-k) (2*b)
    let pooled := classMajority (a+j+(b-k)) (2*a+2*b)
    ((pooled ∧ ¬separate) ↔ k<j) ∧ 2*(a+j)≤4*a := by simp [classMajority];omega
--@ 30114 30116 30117 30080 | 判决债权负担仅及动产性质的合伙利益并给受让人权利，不给伙伴管理地位 | 已正当申请且法院已按含息未清额设负担，有限度内分配转给债权人，没有另约或免除，假定按本期可分配现金实现
theorem chargedShare (cash principal interest : Nat) :
    min cash (principal+interest) - min cash principal = min interest (cash-principal) := by omega
--@ 30116 30118 30119 30089 | 个人死亡后法代可代行授予权，受让人取得有限身份仍依授权及条件；继受不知的出资义务除外 | 固定结算遗产、符合法代身份、原证及名册时间已到。未有其他合伙人一致同意路径，原出让人§28债不因受让人入伙解除
theorem estateGrant (power grant conditions knows : Bool) :
    let entered := power ∧ grant ∧ conditions
    (entered ∧ ¬(entered ∧ knows)) ↔ power ∧ grant ∧ conditions ∧ ¬knows := by grind
--@ 30116 30097 30120 30148 | 普通合伙人转让全部利益触发退出，但退出不必然关闭；符合剩余方继续或九十日一致书面续营仍须申报退出修订 | 无另约或当时特别书面豁免，转让人无其他身份，首个潜在解散事由。未申报按第31日仍无退出修订算，不将迟延视为续营无效
theorem survive (continues approval : Bool) (day : Nat) :
    ((continues ∨ (approval ∧ day≤90)) ∧ ¬continues ∧ day>30) ↔
    ¬continues ∧ approval ∧ 31≤day ∧ day≤90 := by grind
--@ 30121 30120 30122 30091 | 已申请且履约不可合理继续也不等于法院已下令。下令后默认无适格普通方时有限方可清算，单独此举不计控制 | 唯一解散路径为司法令，未另约清算人，法院未另行接管，控制另有独立事实才计
theorem orderAndWind (petition impractical decree cleanGP independentControl : Bool) :
    let canWind := decree ∧ ¬cleanGP
    (petition ∧ impractical ∧ ¬canWind ∧ ¬independentControl) ↔
    petition ∧ impractical ∧ (¬decree ∨ cleanGP) ∧ ¬independentControl := by grind
--@ 30111 30123 30146 | 到期分配虽获债权救济，清算时普通借款即使来自合伙人仍先于§31和§34分配 | 有效无担保借款，无法定或约定调整；只两笔，债权各正，比较错置顺序对分配可得额
theorem distributionPriority (pool loan distribution : Nat)
    (h : 0<loan ∧ 0<distribution) :
    min (pool-loan) distribution < min pool distribution ↔
    0<pool ∧ pool<loan+distribution := by omega
--@ 30138 30124 30128 30125 | 外州有限合伙在本州开展普通合伙可做业务，开始后十天申请不代表已登记；批准与缴费均必需 | 无其他行业禁止，§156D适用标准下已在营且申请书齐备，区分申请与登记
theorem registerLate (days : Nat) (permitted approved paid : Bool) :
    ((permitted ∧ days≤10) ∧ ¬(permitted ∧ approved ∧ paid)) ↔
    permitted ∧ days≤10 ∧ (¬approved ∨ ¬paid) := by grind
--@ 30129 30093 | 外州有限合伙不必沿用原籍名，新名与本州登记实体近似但事先存书面同意仍可越过近似名门 | 其余名称构成及目的均合格；原名与替代名分别无同意、已获事先书面同意
theorem alternateName (conflictOld conflictNew consent : Bool) :
    (¬(¬conflictOld) ∧ (¬conflictNew ∨ consent)) ↔
    (conflictOld ∧ ¬conflictNew) ∨ (conflictOld ∧ consent) := by grind
--@ 30130 30133 30132 | 外州企业在营未登记或已办退出均视州务卿为受送达人，正式居民代理任命要求独立 | 退出手续含普通人签署宣誓，固定退出即停止营业。仅比§55视为任命与§52在营须任命，实际送达依§15.10
theorem statutoryAttorney (operating withdrawn registered : Bool) (h : withdrawn → ¬operating) :
    (((operating ∧ ¬registered) ∨ withdrawn) ∧ ¬operating ↔ withdrawn) ∧
    (((operating ∧ ¬registered) ∨ withdrawn) ∧ operating ↔ operating ∧ ¬registered) := by grind
--@ 30131 30132 30081 30082 | 外州一名普通人签署宣誓的更正与注销、境内全体签署注销不同 | 已发现原申请错误并另有无有限方注销事由，固定其他手续满足，外国注销仅测签名（更正另需宣誓），无司法替签
theorem signingDifference (partners signatures : Nat) (sworn : Bool) (q : signatures≤partners) :
    (signatures≥1 ∧ sworn ∧ ¬(signatures=partners)) ↔
    signatures>0 ∧ partners-signatures>0 ∧ sworn := by grind
def standing (now thenMember successor refused futile : Bool) :=
  now && (thenMember || successor) && (refused || futile)
--@ 30134 30135 30136 | 交易时身份、起诉时身份、要求发起诉讼与具体陈述分开；继受且请求预期徒劳的路径不因这两个事实自动失败 | 当前为有限合伙人，继受限依法或依协议来自交易时合伙人，未曾要求，具体陈述未作要求的理由，其他诉讼条件另计
theorem derivativeCase (now heir hopeless reasons : Bool) :
    (standing now false heir false hopeless ∧ reasons) ↔
    now ∧ heir ∧ hopeless ∧ reasons := by simp [standing];grind
--@ 30137 | 未认定全部或部分胜诉但和解所得为正亦可裁给合理费用，余额须归合伙 | 费用在所得内，法院已实际裁给，排除另项利益
theorem remit (recovery award : Nat) (q : award≤recovery) (ok : recovery>0) :
    award+(recovery-award)=recovery ∧
    ((recovery-award=0) ↔ award=recovery ∧ award>0) := by omega
--@ 30141 30076 30040 30103 | 有限合伙缺漏补普通法定规则但有明确损益规定时不套均分。两人记录实缴不同恰使默认比例不同 | 无书面分配约定，无返还，正总额；两个合伙制度对照，比较比例非绝对利润
theorem allocation (first second : Nat) (q : first+second>0) :
    (2*first=first+second) ↔ first=second ∧ first>0 := by omega
--@ 30142 30143 30144 | 连续两年未交年报为内外共同启动事由。公益路径对本州另要求不活跃，外州撤权没有同样门槛 | 有权在本州经营，年报按周年日判断。只看可启动，非必启动或即时失效
theorem publicInterest (missed : Nat) (inactive justified : Bool) :
    ((missed≥2 ∨ justified) ∧ ¬(missed≥2 ∨ (inactive ∧ justified))) ↔
    missed≤1 ∧ justified ∧ ¬inactive := by grind
--@ 30143 30144 | 两条行政程序中未改正或未证明原因不存在的文字，与改正或证明任一足以阻断之间的精确差集 | 限通知后90日届满，单一事由。比较失败谓词的析取与合取，不裁决如何解释或哪份证明可被接受
theorem negativeCure (corrected disproved : Bool) :
    ((¬corrected ∨ ¬disproved) ∧ ¬(¬corrected ∧ ¬disproved)) ↔
    corrected ≠ disproved := by cases corrected <;> cases disproved <;> decide
--@ 30145 30143 30144 | 已行政解散或撤权后的恢复申请明列原无原因或已改正，两者之一即可满足该项陈述 | 申请时点不限，机关查明姓名等全部资料完整正确。只比恢复陈述，不据此改写§64或§65前置期限
theorem reinstatement (dissolved revoked accurate corrected disproved : Bool) :
    ((dissolved ∨ revoked) ∧ accurate ∧ (corrected ∨ disproved) ∧ ¬(corrected ∧ disproved)) ↔
    (dissolved ∨ revoked) ∧ accurate ∧ corrected ≠ disproved := by grind
--@ 30142 | 有限合伙年报法条纸本或传真500、电子450，统一500的合计差仅随电子数变 | 每份单独提交，仅§63文字，不含实践服务费或豁免
theorem reportModes (paper fax electronic : Nat) :
    500*(paper+fax+electronic)-(500*(paper+fax)+450*electronic)=50*electronic := by omega
--@ 30154 30155 | 非合伙债务人有合法足额物上负担时，资产和所担保债同额剔除不改资不抵债测试 | 假定全额担保部分无其他豁免，其他债含依法确认的未到期债权，固定公允估值，无一般不支付推定
theorem lienNeutral (assets debts secured : Nat) (h : secured≤assets ∧ secured≤debts) :
    (debts-secured>assets-secured) ↔ debts>assets := by omega
--@ 30155 | 合伙清偿测算按每位普通方非合伙净正额相加，不先跨人轧差 | 两名普通方，甲正净值p乙负净额n，资产债务已依法剔除，比较错误轧差何时误报资不抵债
theorem solventPartners (pool debt p n : Nat) :
    (debt>pool+(p-n) ∧ ¬debt>pool+p) ↔
    0<debt-pool ∧ debt-pool≤p ∧ p-(debt-pool)<n := by omega
def intentional (intent equivalent small unpayable : Bool) :=
  intent || (!equivalent && (small || unpayable))
--@ 30157 30156 | 正规无串通的违约止赎被视为合理等价只封住§5(a)(2)，不能排除§5(a)(1)实际意图的独立评价 | 仅评价§5构成，等价视同限§4(b)指定范围。单项迹象不直接推定意图，不及撤销与受让抗辩
theorem foreclosure (intent small unpayable : Bool) :
    (intentional intent false small unpayable ≠ intentional intent true small unpayable) ↔
      ¬intent ∧ (small ∨ unpayable) := by simp [intentional];grind
--@ 30157 30160 30161 | 实际意图已成立，首受让人善意并有合理等价对价阻断撤销；若可撤销，判款上限取所需与调整价值较小 | 非后手，仅§5(a)(1)。已定原告所需、转让时价值经衡平调整，未判给金额，不含其他抗辩或§9(d)另减
theorem recoveryCap (adjusted claim : Nat) (good equivalent : Bool) :
    ((if good ∧ equivalent then 0 else min adjusted claim) < claim) ↔
    0<claim ∧ ((good ∧ equivalent) ∨ adjusted<claim) := by
  split <;> grind
--@ 30159 30150 30157 | 书面债务以签后交付为起算，实际意图路径比构成性路径多出的诉期恰在交付满四年后至合理发现后一年之间 | 假定无其他暂停、交付及发现均在月初，经过周年月数在对应日衡量，发现取实际或合理可知之先
theorem discover (delivery discovery filing : Nat) :
    (filing≤max (delivery+48) (discovery+12) ∧ ¬filing≤delivery+48) ↔
    delivery+48<filing ∧ filing≤discovery+12 ∧ delivery+36<discovery := by omega
--@ 30159 30150 | 可完善但起诉前一直未完善的转让视作紧接起诉前作出，不能机械从早期签约日算四年 | 债务人已获权利，按年序且签约恰在当年同日前，非无完善制度；只审§5(a)(2)时钟
theorem unperfected (signed actionYear : Nat) :
    (actionYear≤actionYear+4 ∧ ¬actionYear≤signed+4) ↔ 5≤actionYear-signed := by omega


def chapterReach (excluded express prior defect17 : Bool) :=
  !excluded || express || (prior && defect17)
--@ 35890 35901 35898 | 第156章通常排除156A、156B、156D等，但156B生效紧前受本章调整者仍可走§17独立迟交补正 | 只看§17资格路径，固定排除其他存续条款。表达明示援引和主体定义，未把旧章当当代普通公司通则
theorem savedCure (excluded express prior : Bool) :
    chapterReach excluded express prior true ≠ chapterReach excluded express prior false ↔
    excluded ∧ ¬express ∧ prior := by simp [chapterReach];grind
--@ 35912 35949 | 1831年3月11日前不可改废特别章程主体采纳，两个表决类别均三分之二方足，缴费备案才进入其后债务保护 | 本应适用，已依法召集并完成签署核准，假定两类分别有3a、3b份，费用取年定、已付，未测试备案前债务
theorem charterElection (a b yesA yesB filed debt : Nat) :
    (2*(3*a)≤3*yesA ∧ 2*(3*b)≤3*yesB ∧ filed<debt) ↔
      2*a≤yesA ∧ 2*b≤yesB ∧ filed+1≤debt := by omega
def capitalGate (organizers parTotal noPar : Nat) :=
  decide (3≤organizers) && (if noPar=0 then decide (1000≤parTotal) else decide (10≤noPar))
--@ 35950 35895 35901 | 有面值部分再高也不能补足混合发行无面值股不足十股的门槛 | 固定§2未排除且可依本章书面筹设，面值股每股至少一元。其余章程记载齐备，审第一至第九股触发的差异
theorem mixedCapital (organizers parTotal noPar : Nat) :
    (capitalGate organizers parTotal 0 ∧ ¬capitalGate organizers parTotal noPar) ↔
    organizers≥3 ∧ parTotal≥1000 ∧ noPar≥1 ∧ noPar≤9 := by
  simp [capitalGate];split <;> grind
--@ 35891 35892 35893 35947 | 首会董事过半宣誓签署、秘书审准后依核定年费备案，存续起点取备案日，证书签发稍后不缩短 | 限一般法依本章成立，输入fee为该年依法定额、已足额且批准，行政上实际受理备案和发证时点已知
theorem recognized (signed board tender fee filing issuance now : Nat) (h : filing≤issuance) :
    ((board<2*signed ∧ fee≤tender ∧ filing≤now) ∧ ¬issuance≤now) ↔
    board/2<signed ∧ fee≤tender ∧ now-filing<issuance-filing ∧ filing≤now := by omega
--@ 35891 35919 | 组织文件虚假致股东实际损害，签署董事经合理审查可知即可；另项债务责任需实际明知重大虚假 | 假设同一陈述属法定且重大，签署人在任，非财务状况报告，无另行违法发行，仅比较认识门，不判可诉
theorem officerScienter (knew discoverable damage : Bool) :
    ((damage ∧ (knew ∨ discoverable)) ∧ ¬knew) ↔ damage ∧ ¬knew ∧ discoverable := by grind
--@ 35895 35896 35897 | 无面值股收足文件所列对价才无追加催缴，现金面值股另须不低于票面，认购人本人欠条不算实收 | 固定后发、全部到期且无其他分期或资本缩减问题。比较把欠条当现金导致的误通过
theorem subscriberNote (due cash note parValue : Nat) :
    ((parValue≤due ∧ due≤cash+note) ∧ ¬(parValue≤due ∧ due≤cash)) ↔
    parValue≤due ∧ cash<due ∧ due-cash≤note := by omega
--@ 35897 35898 | 后续发行唯一瑕疵是超过董事表决后30日送件时，后经提交、批准、缴费及备案方可追溯至发行日 | 固定此前发行及授权有效，批准含审查，非自动追认，排除未实收等独立无效理由
theorem lateIssue (elapsed : Nat) (other approved paid filed : Bool) :
    (¬elapsed≤30 ∧ ¬other ∧ approved ∧ paid ∧ filed) ↔
    elapsed≥31 ∧ ¬(other ∨ ¬approved ∨ ¬paid ∨ ¬filed) := by grind
--@ 35894 35899 35900 35902 | 无催缴细则时邮告至少七日，逾期三十日的拍卖另通知十日，分期股还要通知原认购人 | 两名不同收件人。全额交付前的认购权以本人为第一收件人，分期股以现股东为第一人。仅审两个分支共同日期与收件门
theorem paymentDemand (lead overdue first original : Nat) :
    let common := 7≤lead ∧ 30≤overdue ∧ 10≤first
    (common ∧ ¬(common ∧ 10≤original)) ↔
    7≤lead ∧ 30≤overdue ∧ 10≤first ∧ original≤9 := by dsimp;omega
--@ 35900 35902 | 全额认购权拍出后余款归认购人，已发分期股拍卖同额余款须交回凭证始付 | 限已售，扣当期应付、利息和费用，未另有凭证替代，无其他权利人
theorem proceeds (sale due cost : Nat) (surrendered : Bool) :
    let balance := sale-(due+cost)
    (balance ≠ if surrendered then balance else 0) ↔
    ¬surrendered ∧ due+cost<sale := by cases surrendered <;> simp <;> omega
--@ 35903 35904 35894 | 细则定董事人数须至少三人，董事长式的总裁席从董事中选不另增一人；分层任期最长五年 | 正常任期，章程已准分层，年年有一类届满，限董事和总裁，其他职务不计数。两类均有一名以上
theorem annualElection (a b longest : Nat) (p : 0<a ∧ 0<b) :
    (3≤a+b ∧ 1≤longest ∧ longest≤5) ↔
    (2≤a ∨ 2≤b) ∧ 0<longest ∧ longest<6 := by omega
--@ 35905 35904 | 制造业员工依细则可选董事，到场投票不足多数视为无选举，转缺额程序 | 固定年会当天厂内无记名且其余合格，恰一席，未另订补缺规则时由董事会补
theorem employeeSeat (entitled turnout : Nat) :
    ((turnout≤entitled/2 ∧ entitled<2*(turnout+1)) ↔
     entitled=2*turnout ∨ entitled=2*turnout+1) := by omega
--@ 35903 35906 35911 35949 | 年会人事变动免变更证，但同日变年会日期无此例外；两类变更均不收备案费不免迟交后果 | 有本州书记员，限提交逾30日后的法定罚没上限，仅列两项上限不判可合罚。即时提交义务另在
theorem annualChanges (annual : Bool) (elapsed : Nat) :
    (if !annual && decide (30<elapsed) then 500 else 0) <
    (if elapsed>30 then 100 else 0) ↔ annual ∧ elapsed>30 := by
  cases annual <;> simp <;> split <;> grind
--@ 35907 35908 35894 | 执委会由董事会从董事中选，日常经营或细则另定的职务可委托，但股东专属事项不随之下放 | 假设执行委员会已合法成立，不涉及股东另有授权
theorem delegated (reserved ordinary added : Bool) :
    ((ordinary ∨ added) ∧ ¬((ordinary ∨ added) ∧ ¬reserved)) ↔
    reserved ∧ (ordinary ∨ added) := by grind
--@ 35909 35910 | 董事全员书面免通知可在州外开会，股东即使全员书面免通知仍须州内 | 文件存档，候选两会议均无通知，股东年度会满足财年终后90日，董事可州内外
theorem outOfState (inside waivers : Bool) (elapsed : Nat) :
    (elapsed≤90 ∧ waivers ∧ ¬(inside ∧ waivers ∧ elapsed≤90)) ↔
    elapsed≤90 ∧ waivers ∧ ¬inside := by grind
--@ 35913 35914 35915 35899 | 普通等票股份扣去本公司自持及依法催缴后逾期股，再核十分之一请求临时会门槛 | 两类剔除互斥，其他股份一股一票，书面申请要项齐，申请人持合格表决股且正。只测强制召集入口
theorem eligibleBase (total own late votes : Nat) (h : own+late≤total) :
    (total-own-late≤10*votes ∧ ¬total≤10*votes) ↔
    10*votes<total ∧ total-10*votes≤own+late := by omega
--@ 35915 35910 | 六个月代理书须未最终休会，若决定法定人数，一份过期就足以使开会条件失败 | 细则未改法定人数，按全部在外适格表决股过半，固定该次尚未最终休会，代理股不与现场股重复
theorem proxyQuorum (present represented stock age : Nat) :
    (stock<2*(present+represented) ∧ ¬stock<2*(present+(if age≤6 then represented else 0))) ↔
    6<age ∧ 2*present≤stock ∧ stock<2*(present+represented) := by split <;> omega
--@ 35916 35917 35896 | 遗失分期凭证补发，董事可要求保证但不超两倍市值，新证仍须符合分期戳记 | 已满足第155章及细则前提、普通签署路径，封印和股份类别已齐。缺戳不能靠金额符合来替代
theorem replacement (market bond : Nat) (stamped : Bool) :
    ((bond≤2*market) ∧ ¬(bond≤2*market ∧ stamped)) ↔
    (bond+1)/2≤market ∧ ¬stamped := by grind
--@ 35923 35943 | 一般取得财产权受特定公用企业持股10%限制，主营业地本州者仅燃气例外 | 固定目的所需，目标为本州实际经营燃气或铁路公司，无有效特别许可，直间持股已去重
theorem utilityShares (direct indirect total : Nat) (gas headquarters : Bool) :
    ((10*(direct+indirect)≤total ∨ (gas ∧ headquarters)) ∧ ¬10*(direct+indirect)≤total) ↔
    gas ∧ headquarters ∧ total/10<direct+indirect := by grind
--@ 35918 35924 35932 | 违法减资股东负担在减资时债、本人领取额及责任发生时持股法定价值三者内 | 假定按§35算得份额为share，股票面值或无面值对价均已依法估值不计实收溢价。只求双重上限，非判决数
theorem shareholderLimit (share withdrawn stock surplus : Nat) :
    min share (min withdrawn (stock+surplus)) ≠ min share (min withdrawn stock) ↔
    stock<share ∧ stock<withdrawn ∧ surplus>0 := by omega
--@ 35919 35920 | 违法发行异议董事须有记载才享明确排除，违法分红或贷款的反对票条款未同列记载门槛 | 仅比较明示抗辩，不能由缺记载反推责任成立。独立实质要件及证据另核
theorem recordedDissent (against recorded : Bool) :
    (against ∧ ¬(against ∧ recorded)) ↔ against ∧ ¬recorded := by grind
--@ 35918 35921 | 工资追偿限定催告前六月服务；无破产裁判、仅书面催告十日不付的追加入口明列官员而非股东 | 限首两句可诉前提，股东另有服务及催告事实，官员实体要件另满足。末段衡平诉讼措辞不在此判终局
theorem creditorDemand (bankrupt written : Bool) (days months : Nat) :
    ((bankrupt ∨ (written ∧ days≥10)) ∧ ¬(bankrupt ∧ months≤6)) ↔
    (bankrupt ∧ months>6) ∨ (¬bankrupt ∧ written ∧ 10≤days) := by grind
--@ 35921 35922 | 合并债权人衡平起诉中，原告撤诉须经通知及法院命令，漏列被告也须通知后不合理怠于追加才触发该项终止 | 假定§38适格程序已启动，非加入与撤诉通知各自判断
theorem creditorSuit (notified order absent informed neglect : Bool) :
    (¬(notified ∧ order) ∧ absent ∧ informed ∧ neglect) ↔
    (¬notified ∨ ¬order) ∧ absent ∧ informed ∧ neglect := by grind
--@ 35925 35929 | 两类均有票时普通增资各类过半，改名各类三分之二；前者过后者不过不能只看合票 | 假定章程无上调，已合法召开，各类票以相同整数单位计
theorem nameVote (a b yesA yesB : Nat) :
    (2*yesA>a ∧ 2*yesB>b ∧ ¬(3*yesA≥2*a ∧ 3*yesB≥2*b)) ↔
    a/2<yesA ∧ b/2<yesB ∧ (3*yesA<2*a ∨ 3*yesB<2*b) := by omega
--@ 35926 35927 | 无面值与有面值两类增股均须受影响类过半，后者拆股另守总面值和每股一元下限 | 无其他权利损害，不增资，以每旧股换n股的有面值方案使用整美元，股东票数已核。无面值方案不适用一元检测
theorem splitPar (newEach count : Nat) (h : count>1) :
    (1≤newEach ∧ count>1) ↔ count≤newEach*count := by
  constructor
  · intro p; exact Nat.le_mul_of_pos_left count p.1
  · intro p; cases newEach
    · simp at p;omega
    · omega
--@ 35928 35931 35932 | 无面值转有面值已发行总额不超过账载资本加本次拨入盈余，总法定资本至少1000，余无面值股按100计 | 已通过含受影响类别投票，固定新股每股一元且无其余有面值股。§44对转换均要求增列资料，若实质减资§45也触发
theorem converted (booked retained count remaining : Nat) :
    (1000≤count+100*remaining ∧ count≤booked+retained ∧ count<booked) ↔
    booked>count ∧ 1000-count≤100*remaining := by omega
--@ 35930 35948 35949 | 修章三十日内送件后尚须批准缴适用费并备案，增加无面值股走专列费用，其他非豁免走剩余年费 | 两费输入为年度主管机关定额，不假定必异，其余签署等合规，比较支付额恰够较低档的区间
theorem amendingFee (lag tender listed other : Nat) (approved : Bool) :
    ((lag≤30 ∧ approved ∧ listed≤tender) ∧ ¬(lag≤30 ∧ approved ∧ other≤tender)) ↔
    approved ∧ lag≤30 ∧ listed≤tender ∧ tender<other := by grind
--@ 35933 35938 35929 | 异议股东三十日期，整体出售取表决日而合并取文件备案日，迟备案可形成相反结果 | 有表决权且已投反对票、书面请求在备案之后。出售排除担保性抵押质押，合并限§46B与D，另保留无表决者书面反对入口
theorem dissentClock (meeting filed request : Nat) (h : meeting≤filed ∧ filed≤request) :
    (request-filed≤30 ∧ ¬request-meeting≤30) ↔
    meeting+30<request ∧ request≤filed+30 ∧ meeting<filed := by omega
--@ 35934 35935 | §46A全资同业子公司简式合并按母公司董事多数，§46B普通合并另看股东各类三分之二与至少三十日通知 | 两独立路径条件对照，固定单类、对方全合格，跨州及特别规则不在内；比较票数均四票中三票，普通通知不足
theorem mergerRoutes (owned outstanding lead : Nat) :
    (owned=outstanding ∧ 4<2*3 ∧ ¬(2*4≤3*3 ∧ 30≤lead)) ↔
    owned=outstanding ∧ lead<30 := by omega
--@ 35936 35937 35939 | 跨州合并依法备案即发生继受，另二十日内各不动产登记区须交核定副本或§46F证明 | 他州准许，既已本州备案，列两区各交一份，§46F证书已缴年度费。各区文件采用不同替代形式
theorem mergerRegistry (first second : Nat) (certified proof : Bool) :
    ((first≤20 ∧ certified) ∧ (second≤20 ∧ proof)) ↔
    max first second≤20 ∧ certified ∧ proof := by grind
--@ 35910 35940 35941 | 年会须财年末后九十天内，状况报告不可早于年会且在四个月内，审准缴费后方备案 | 固定细则日即最终休会日，输入四个月实历末日而非120日，延长期另审
theorem reportRange (meeting report fourth : Nat) (approved paid : Bool) :
    (meeting≤90 ∧ meeting≤report ∧ report≤fourth ∧ approved ∧ paid) ↔
    meeting≤min 90 report ∧ report≤fourth ∧ approved ∧ paid := by grind
def forfeitureMax (days : Nat) := 10*min (days-30) 15 + 200*(days-45)
--@ 35944 35946 | 未交报告经邮件通知后30日宽限，随后15天每日上限10，以后上限200。付清罚款与补交文件两件都关乎禁制 | 日号从通知次日起，持续迟交。法院可在上限内另酌，并已命禁制至罚息费用清结及补交
theorem overdueReport (day : Nat) (settled filed : Bool) :
    (forfeitureMax (day+1)-forfeitureMax day = 200 ∧ ¬(settled ∧ filed)) ↔
    45≤day ∧ (¬settled ∨ ¬filed) := by unfold forfeitureMax;grind
--@ 35945 35921 | 书面催告十日官员诉讼与执行催告三十日未偿且无足额财产、执行退回后的接管裁量分开 | 假定两催告同日且均有效、执行其余事实具备，非破产及155章另一路径，官员实体条件固定
theorem receivers (days : Nat) :
    (10≤days ∧ ¬30≤days) ↔ days-9≥1 ∧ days-9≤20 := by omega


--@ 39803 39834 | 已在1971基准日存在的本州四条目的法人，早期特许冲突还要有不可修废条件，后期冲突不要求 | 前后分别为1831年3月11日以前、1971年10月1日以后，早期条款仍有效，按冲突部分，保留旧救济
theorem charterCarve (purpose early late entrenched conflict : Bool) :
    (purpose ∧ ¬ (((early ∧ entrenched) ∨ late) ∧ conflict)) ↔
    purpose ∧ (¬ conflict ∨ ((¬ early ∨ ¬ entrenched) ∧ ¬ late)) := by grind

--@ 39804 39805 39806 39834 | 本章两法人合并或本章慈善法人与外州法人合并，外州成员触发额外许可，存续体承接慈善身份并进入10B转引路径 | 首方持12章8条资金为变量，另一方非慈善，其他流程是否具备为变量，只标明转引不移植156B实体效力
theorem charityMerger (cross otherLaw charitable completed : Bool) :
    let path := (¬ cross ∧ completed) ∨ (cross ∧ otherLaw ∧ completed)
    let required := (¬ cross ∧ charitable) ∨ (cross ∧ charitable)
    (path ∧ required) ↔ completed ∧ charitable ∧ (¬ cross ∨ otherLaw) := by grind

def closeVote (charity : Bool) (members yes board votes : Nat) :=
  if charity then 2*votes > board else 2*yes > members

--@ 39807 39808 39809 | 普通自愿解散过半会员赞成，公共慈善改看董事，转引55条不变更11A，两条路径分歧条件 | 章程无另定，慈善未将权力授予会员或要求其批准，有表决权者作分母，仅核请愿授权
theorem splitClose (members yes board votes : Nat) :
    (closeVote false members yes board votes ∧ ¬ closeVote true members yes board votes) ↔
    members < 2*yes ∧ 2*votes ≤ board := by simp [closeVote]

--@ 39809 39810 | 无剩余资产的慈善法人经授权自愿向总检察长部门申请，同时总检察长仍可仅据连续两年不报向最高法院申请 | 自愿路径固定已获授权，非自愿另一入口为对不活跃及公共利益均满意，均不当然解散
theorem concurrentPetitions (assets years : Nat) (inactive interest : Bool) :
    (assets = 0 ∧ (2 ≤ years ∨ (inactive ∧ interest)) ∧ ¬ (inactive ∧ interest)) ↔
    assets = 0 ∧ 2 ≤ years ∧ (¬ inactive ∨ ¬ interest) := by grind

--@ 39807 39811 39862 | 记录毁失的既有本州教育团体，证据获认可后的五美元专费排除普通申报兜底，签署董事须过半 | 另有三职签署和可得原件副本，章内特定费率优先，只算一件完整恢复
theorem restoreRecord (board signed fee ordinary : Nat) :
    (board < 2*signed ∧ 5 ≤ fee ∧ ¬ ordinary ≤ fee) ↔
    board/2 < signed ∧ 5 ≤ fee ∧ fee < ordinary := by omega

--@ 39813 39850 | 医学目的准许设立不授予学位权，未经特别授权违规签发医学学位的个人罚金区间 | 限此种违规与美元整数，无权本身不是处罚
theorem degreeFine (special : Bool) (fine : Nat) :
    (¬ special ∧ 500 ≤ fine ∧ fine ≤ 1000) ↔
    ¬ special ∧ ∃ offset : Nat, offset ≤ 500 ∧ fine = 500 + offset := by
  constructor
  · intro h; exact ⟨h.1, fine - 500, by omega, by omega⟩
  · rintro ⟨h,k,hk,hf⟩; exact ⟨h,by omega,by omega⟩

--@ 39814 39841 39852 | 赛马展场法人本镇内迁址，资金来源合法的奖金与迁址书面同意生效、拒批事由分别判断 | 余款均来自认捐、入场或参赛费，主管同意副本须认证存档，另有认定意图掩盖违法或越界业务应拒批
theorem horseGrounds (other : Nat) (signed filed shielding : Bool) :
    (other = 0 ∧ signed ∧ ¬ (signed ∧ filed ∧ ¬ shielding)) ↔
      other = 0 ∧ signed ∧ (¬ filed ∨ shielding) := by grind

--@ 39815 39817 | 失业会员给付法人两种可选提名期限，报告提前至少三十天时替代期限蕴含通常十日前要求 | 适法章程分别选择，报告发出后递交，固定七人合法联署等，不推断替代路径另需七签
theorem floorNomination (lead delay : Nat) (h : 30 ≤ lead) :
    (delay ≤ 20 → delay + 10 ≤ lead) ∧
    ((delay + 10 ≤ lead ∧ ¬ delay ≤ 20) ↔ 21 ≤ delay ∧ delay ≤ lead - 10) := by omega

--@ 39832 | 开除须全员过半且出席表决者四分之三，恰在两项最低票数较大者通过 | 限法定门槛，全体与实际投票数分母不同，不计其他程序，读卷权独立
theorem expel (eligible cast yes : Nat) :
    (eligible < 2*yes ∧ 3*cast ≤ 4*yes) ↔ max (eligible/2+1) ((3*cast+3)/4) ≤ yes := by omega

--@ 39833 39817 | 会员已同意章程罚则不弥补违法目的或不合理金额，修改章程还需事前会议通知和批准 | 限新罚则已按其他程序通过，结论仅及19条保护，非未获保护即违法
theorem fineProtection (prior approved agreed reasonable lawful : Bool) :
    (prior ∧ approved ∧ agreed ∧ ¬ (agreed ∧ reasonable ∧ lawful)) ↔
    prior ∧ approved ∧ agreed ∧ (¬ reasonable ∨ ¬ lawful) := by grind

--@ 39818 39825 | 非D或E计划城市可以分别接受工会费和公交月票代扣，两案议会均通过时仍可分离 | 无1950年旧接受，仅看市长分别批准，不推出个别授权
theorem separateVotes (dues transit : Bool) :
    ((dues ∧ ¬ transit) ∨ (transit ∧ ¬ dues)) ↔ dues ≠ transit := by grind

--@ 39818 39819 | 团体会费授权无撤回条款时，社区基金六十日书面撤回标准不足以满足工会费副本与转报程序 | 适用县雇员，同日正确送达雇主和如有的工会副本，另核司库十五日历日，不以其迟报否定员工撤回
theorem duesClock (notice lag : Nat) (copySent : Bool) :
    (60 ≤ notice ∧ ¬ (60 ≤ notice ∧ copySent ∧ lag ≤ 15)) ↔
    60 ≤ notice ∧ (¬ copySent ∨ 15 < lag) := by grind

--@ 39821 39826 | 教师收入保障保费经批准通知与已采纳州教师协会单笔扣项的三十日汇付分离 | 已书面指定并入薪册，非政治竞选，协会会员，协会保证充分性为变量，时日自扣取计
theorem teacherRemit (approved accepted bond : Bool) (days : Nat) :
    (approved ∧ accepted ∧ ¬ (accepted ∧ bond ∧ days ≤ 30)) ↔
    approved ∧ accepted ∧ (¬ bond ∨ 30 < days) := by grind

--@ 39823 39831 | 州雇员独立健康机构捐款可分配多家，转交仍到委员会并核担保，大学活动款依指定收款人无该明文条件 | 对同时合格人员固定书面核定两笔，大学另收件方指定正确，仅比较明文
theorem multipleRecipients (count : Nat) (bond specified : Bool) :
    (1 < count ∧ specified ∧ ¬ (1 ≤ count ∧ bond)) ↔
    2 ≤ count ∧ specified ∧ ¬ bond := by grind

--@ 39827 39829 | 同一公职雇员指定政治教育委员会款无须审计长批准，独家谈判组织配套福利与合格预付学费各核批准 | 固定政治款合法且其他书面条件齐，教育委员会扣款不得收费
theorem politicalPayment (charge : Nat) (benefit tuition : Bool) :
    (charge = 0 ∧ ¬ (benefit ∧ tuition)) ↔ charge = 0 ∧ (¬ benefit ∨ ¬ tuition) := by grind

--@ 39828 39830 | 州警员工博物馆合法定额与近场停车全额扣款同时成立时预算下界 | 固定每薪期三元非政治书面捐款，停车场服务为州提供、工作地公共交通不足，计同一薪期
theorem payrollBudget (parking cap : Nat) (adequate political : Bool) :
    (¬ adequate ∧ ¬ political ∧ parking + 3 ≤ cap) ↔ ¬ adequate ∧ ¬ political ∧ 3 ≤ cap ∧ parking ≤ cap - 3 := by grind

--@ 39835 39836 39837 | 同镇第二个羊奶委员会至少五名注册医师、一名卫生委员董事、名称编号二且委员不得领酬 | 所有卫生委员当然为成员，已使用法定镇名前缀，报酬专指该机构或合同奶商支付的服务对价
theorem milkBoard (doctors health sequence pay : Nat) :
    (5 ≤ doctors ∧ 1 ≤ health ∧ sequence = 2 ∧ pay = 0) ↔
    (4 < doctors ∧ health ≠ 0 ∧ sequence + pay = 2 ∧ sequence = 2) := by omega

--@ 39838 39839 39840 | 合同奶场接受常时调查且生产条件经批并满足双标准，仍可因以认证奶名义要约出售不合规未认证奶受罚 | 固定未达规程且无认证，书面合同、主管批准和该要约为变量，不解读认证与合规单项缺失，罚金美元
theorem milkOffer (industry law approved farmContract offered : Bool) (fine : Nat) :
    let subjectInvestigation := farmContract
    let conditions := approved ∧ industry ∧ law
    let penalty := offered ∧ fine ≤ 100
    (subjectInvestigation ∧ conditions ∧ penalty) ↔
    approved ∧ law ∧ industry ∧ farmContract ∧ offered ∧ fine < 101 := by grind

--@ 39841 39846 | 文体场馆有迁址同意不改变市镇对无需许可舞会的规制上限 | 适用26条主体，辖区内有条例，另依40章21条执行，等额每次二十美元以内
theorem danceRules (count fine : Nat) :
    (∃ each : Nat, each ≤ 20 ∧ fine = each * count) → fine ≤ 20 * count := by
  rintro ⟨each,hf,rfl⟩
  exact Nat.mul_le_mul_right count hf

--@ 39842 39843 | 无豁免法人连续两年欠报且通知后九十日未补才有本项撤照充分事由，但此前已欠报不能满足良好状态门槛 | 不推定实际撤照，固定费用均付、无解散通知，通知日始算，未补时观察
theorem earlierStanding (years days : Nat) :
    (0 < years ∧ ¬ (2 ≤ years ∧ 90 < days)) ↔
    years = 1 ∨ (2 ≤ years ∧ days ≤ 90) := by omega

--@ 39844 39845 | 章程失效公告在举办地城市出版的报纸可同时满足县内和市内地域要求，反向不必然 | 两类有效通知均已收到且内容齐，前者涉赌博等，后者限定法定有偿搏击定罪，同一县内单城情形
theorem noticeCity (inTown inCounty : Bool) (h : inTown → inCounty) :
    ((inTown ∧ inCounty) ↔ inTown) ∧ ((inCounty ∧ ¬ inTown) ↔ inCounty ≠ inTown) := by grind

--@ 39849 | 更正原记录通常溯及原日，第三人受实质不利影响的差异精确区间 | 已合法更正，按受影响人从更正备案日生效
theorem correctionDates (first changed observed : Nat) (substantial adverse : Bool) :
    (first ≤ observed ∧ ¬ (if substantial && adverse then changed else first) ≤ observed) ↔
    substantial ∧ adverse ∧ first ≤ observed ∧ observed < changed := by split <;> simp_all <;> grind

--@ 39850 39851 | 非营利信用咨询中教育与预算建议任选，含收入交付并分配给债权人的计划触发服务者限制 | 已具备4A(b)计划内其他条件，限律师或本章非营利慈善法人，另无权执业法律
theorem counseling (education budget plan attorney charity : Bool) :
    ((education ∨ budget ∨ plan) ∧ ¬ (¬ plan ∨ attorney ∨ charity)) ↔
    plan ∧ ¬ attorney ∧ ¬ charity := by grind

--@ 39853 39834 | 章程赋予9A与9B权力时公共慈善身份只排除后者 | 依持有12章8条资金判定，章程和其他适用法不另限，并不确定9B权力内容
theorem expressPowers (funds permitsA permitsB : Bool) :
    (permitsA ∧ ¬ (permitsB ∧ ¬ funds) ∧ permitsB) ↔ funds ∧ permitsA ∧ permitsB := by grind

--@ 39854 39857 | 改选记录官可交伪证责任下签署的变更证书，仍须有本州书记或合法本州代理 | 使用准许的替代职务体系且有规定变更，此处非居民书记，无代理罚没上限五百
theorem officerForm (signed agent : Bool) (amount : Nat) :
    (signed ∧ ¬ (False ∨ agent) ∧ amount ≤ 500) ↔ signed ∧ ¬ agent ∧ amount < 501 := by grind

--@ 39856 | 董事不能用任职委员会的意见主张此项信赖权，知有使信赖不当情事还排除善意 | 委员会合法组成、权限内且合理信任，不判责任
theorem relianceDefense (serves knows : Bool) :
    (¬ serves ∧ ¬ knows) ↔ ¬ (serves ∨ knows) := by grind

--@ 39855 39858 39861 | 无股本法人修章及活动性质实质改变的全部资产转让，均看有表决权会员三分之二，其他有部分表决权会员通知瑕疵不推翻 | 两案法定召集，均属一般程序，资产案同时涉及并导致实质改变，只看授权
theorem commonVote (am sale amYes saleYes : Nat) :
    (2*am ≤ 3*amYes ∧ 2*sale ≤ 3*saleYes) ↔
    (2*am+2)/3 ≤ amYes ∧ (2*sale+2)/3 ≤ saleYes := by omega

--@ 39859 39858 | 无法依7条修章者可申请替代路径，即使常规票数不足仍可能需背书 | 已有合法申请，认可表达意见者中合理比例支持为外部判断，不等同低票即不能遵从
theorem charterFallback (yes total : Nat) (unable satisfactory lawful : Bool) :
    (¬ (2*total ≤ 3*yes) ∧ unable ∧ satisfactory ∧ lawful) ↔
    yes < (2*total+2)/3 ∧ unable ∧ satisfactory ∧ lawful := by
  have rate : (¬2*total ≤ 3*yes) ↔ yes < (2*total+2)/3 := by omega
  rw [rate]

--@ 39861 | 兼属公共慈善的非营利急性医院向非慈善人处分全部资产，提前期三十日和九十日不同，何时只满足一般通知 | 无书面豁免，性质实质改变，设相同通知日、进入交易与处分同日，听证和事前报纸公告另计
theorem stackedNotice (days : Nat) : (30 ≤ days ∧ ¬ 90 ≤ days) ↔ 30 ≤ days ∧ days ≤ 89 := by omega


--@ 39858 39855 39861 | 享部分表决权但不投两案的会员可以发生通知瑕疵而两项授权仍过票数门 | 分别对修章和活动性质实质改变的全部资产转让，依法召集，瑕疵限6B所指，非取消通知义务
theorem defectiveInformation (votes eligible : Nat) (someRights theseRights first second : Bool) :
    (someRights ∧ ¬ theseRights ∧ ¬ (first ∧ second) ∧ 2*eligible ≤ 3*votes) ↔
    someRights ∧ ¬ theseRights ∧ (¬ first ∨ ¬ second) ∧ (2*eligible+2)/3 ≤ votes := by
  have gate : (2*eligible ≤ 3*votes) ↔ (2*eligible+2)/3 ≤ votes := by omega
  rw [gate];grind

--@ 30082 30083 | 全体签署条件失败与可申请法院命令、应下令登记要分阶段 | 原证应签人无替代签字且拒签，其他受害人申请，法院确认拒绝与应签，命州务卿登记并非代签
theorem courtSignature (required signed : Nat) (hurt petition proper confirmed : Bool) :
    let standingToAsk := signed < required ∧ hurt
    let order := standingToAsk ∧ petition ∧ proper ∧ confirmed
    (standingToAsk ∧ ¬ order) ↔
    signed < required ∧ hurt ∧ (¬ petition ∨ ¬ proper ∨ ¬ confirmed) := by grind

--@ 30104 30140 | 依章文原证及两段保名与登记部门规章所列金额的预算分歧区间 | 固定普通境内件且书面续期获准，外部对照金额为30、30和200，只辨识数字差异，不决定实际征收
theorem feeGap (available : Nat) :
    (10+10+150 ≤ available ∧ ¬30+30+200 ≤ available) ↔
    170 ≤ available ∧ available < 260 := by omega

--@ 39864 39867 | 捐赠文件仅写保持本金完好形成永久捐赠基金，单独并未限制谨慎支拨权 | 机构基金，非机构自定，非可当期全额用尽；其他有效期限和明确限制分别建模
theorem donorLanguage (term express prudent : Bool) :
    ((¬term ∧ prudent ∧ ¬express) ∨ (term ∧ prudent ∧ ¬express)) ↔
    prudent ∧ ¬express := by grind

--@ 39866 39868 | 外包不消灭机构投资分散规则，即使受托人违规，合规委派方的本条免责仍可与投资可集中并存 | 固定无捐赠或法律特别限制、可谨慎外包、善意选择与授权合规、未分散；特殊情形合理认定集中更佳为变量
theorem annualReview (periodic special agentBreach : Bool) :
    ((periodic ∧ agentBreach) ∧ (False ∨ special)) ↔
    agentBreach ∧ special ∧ periodic := by grind


-- Uniform Commercial Code: positive triggers, not exhaustive classifications.

def securityTest (fixedPayment noExit : Bool) (term life : Nat)
    (bound renewCheap buyCheap : Bool) :=
    fixedPayment ∧ noExit ∧ (life ≤ term ∨ bound ∨ renewCheap ∨ buyCheap)

--@ 29405 29526 29397 | 完整付款且不可提前解除的表面租赁，在短于剩余寿命、无续租义务和所有权义务时廉价买断使交易脱离真租赁路径 | 只测1-203(b)充分条件，固定租期内全额承担，无廉价续约，比较无额外对价或固定价，不含届时市价式，不据否定推定真租赁
theorem economicLease (term life price alternate : Nat) (h : term < life) :
    (securityTest true true term life false false (decide (price = 0 ∨ price < alternate))) ↔
    price = 0 ∨ price < alternate := by simp [securityTest,Nat.not_le.mpr h]

--@ 29397 29421 29405 29526 | 仅作担保的货物交易在销售和真租赁两入口均不可进入，但其他篇可独立引入第一篇 | 固定第9篇等适用性为输入，表面销售或租赁，已排除其他入口，真租赁与纯担保互斥
theorem articleGate (sale goods genuine pureSecurity other : Bool)
    (h : pureSecurity → ¬genuine) (s : pureSecurity) :
    ((sale ∧ goods ∧ ¬pureSecurity) ∨ genuine ∨ other) ↔ other := by grind

--@ 29405 29419 | 短于寿命且无其余廉价选项时，另有顺位劣后约定与承租人承担灭失风险均不独立产生担保权益 | 独立事实审查已排除其他成立路径，假定无额外绑定义务，劣后协议仅在共同债务人与劣后债权人之间讨论
theorem subordinated (term life : Nat) (fixedPayment noExit risk sub : Bool)
    (h : term < life) :
    ((securityTest fixedPayment noExit term life false false false ∨ risk ∨ sub) ∧
     ¬securityTest fixedPayment noExit term life false false false) ↔
    risk ∨ sub := by simp [securityTest,Nat.not_le.mpr h]

def titleFreeClaim (actual specific reason : Bool) := ¬actual ∧ ¬specific ∧ ¬reason

--@ 29404 29448 | 买受人只有应知或已收通知而无实际知情时，误以notice取代knowledge会错失对未知负担的默认担保 | 自然人缔约时，货物交付有该负担，specific为具体排除条款，reason指卖方不主张己有或只卖既有权利的应知，区别于应知负担
theorem lienNotice (actual received shouldKnow specific reason : Bool) :
    (titleFreeClaim actual specific reason ∧
      ¬titleFreeClaim (actual || received || shouldKnow) specific reason) ↔
    ¬actual ∧ (received ∨ shouldKnow) ∧ ¬specific ∧ ¬reason := by
  simp [titleFreeClaim] <;> grind

--@ 29403 29411 29413 29418 | 随时加速条款仍须真实相信履行前景受损且符合公平交易标准，约定免责无效 | 第五篇外，固定该条款已行使，不改变否定善意的举证责任，测试主观相信会放过的情形
theorem insecure (belief honest fair : Bool) :
    (belief ∧ ¬ (belief ∧ honest ∧ fair)) ↔ belief ∧ (¬honest ∨ ¬fair) := by grind

--@ 29404 29445 29438 | 非约定事件终止无期限连续买卖合同时，发出而未收到且免通知约定显失公平时仍欠通知 | 非组织收件人，拟发通知方式合理；显失公平由法院认定，争议先给举证机会，非自动拒绝全部合同
theorem terminationDelivery (sent attention delivered waiver unconscionable : Bool) :
    (sent ∧ ¬ (attention ∨ delivered ∨ (waiver ∧ ¬unconscionable))) ↔
    sent ∧ ¬attention ∧ ¬delivered ∧ (¬waiver ∨ unconscionable) := by grind

--@ 29407 29411 29432 | 立即发货订单非相符货物的通融通知，约定时限有效则优先，期限差异恰影响一段承诺判断 | 无反向明示，不作独立承诺，及时通知仅为通融才不构成接受，设约定有效且短于合理时限
theorem accommodation (lag agreed reasonable : Nat) (h : agreed < reasonable) (onlyCourtesy : Bool) :
    (¬ (onlyCourtesy ∧ lag ≤ agreed) ∧ (onlyCourtesy ∧ lag ≤ reasonable)) ↔
    onlyCourtesy ∧ agreed < lag ∧ lag ≤ reasonable := by grind

--@ 29410 29467 29403 | 卖方暂留占有按货物所在地规则判断欺诈，商人例外须善意、通常交易和商业合理时间俱齐 | 无有效特别变更，假定除该例外外所在地认定欺诈，限无担保债权人本款可撤销主张
theorem situsRetention (merchant honest fair ordinary timely : Bool) :
    ¬(merchant ∧ (honest ∧ fair) ∧ ordinary ∧ timely) ↔
    ¬merchant ∨ ¬honest ∨ ¬fair ∨ ¬ordinary ∨ ¬timely := by grind

--@ 29406 29468 | 买入交付后支票退票仍能经可撤销权源向善意有偿人转让完好权利，未动用但受约束的授信也给付价值 | 固定真实购买非单纯盗取，受让全部权利，不考虑普通交易委托等其他入口，既有债权作担保亦计
theorem badCheck (credit drawn oldClaim goodFaith : Bool) :
    ((credit ∨ oldClaim) ∧ goodFaith ∧ ¬ ((credit ∧ drawn ∨ oldClaim) ∧ goodFaith)) ↔
    credit ∧ ¬drawn ∧ ¬oldClaim ∧ goodFaith := by grind

--@ 29414 29415 29401 | 对所称违约请求可无对价部分解除，非书面电子认证须当下接受意思；不推出可电子递送联邦保留通知 | 受害方已同意，固定有逻辑关联符号，非消费者联邦101(c)事项，无特限救济，解除额已定，另不适用103(b)通知
theorem partialRelease (amount waived : Nat) (intent : Bool) (_h : waived ≤ amount) :
    let actionable := if intent then amount-waived else amount
    (0 < actionable ∧ actionable < amount) ↔ intent ∧ 0 < waived ∧ waived < amount := by
  cases intent <;> simp <;> omega

--@ 29417 29415 | 明确保留权利履行不排除另立有效认证免除，和解清偿不适用保留规则 | 固定应对方要求履行、如有免除即全额，不以保护失效推论权利必灭
theorem underProtest (protest accord release : Bool) :
    (protest ∧ ¬ ((protest ∧ ¬accord) ∧ ¬release)) ↔
    protest ∧ (accord ∨ release) := by grind

--@ 29424 29425 29426 | 既有已特定货物与地分卖，卖方将采矿物未分离只能成立待履行契约，待砍木材可提前特定现售 | 无有效土地转让和第三人登记权，固定卖方负责分离；已特定并拟即时有价转移
theorem severable (timber separated : Bool) :
    ((timber ∨ (¬timber ∧ separated)) ∧ ¬separated) ↔ timber ∧ ¬separated := by grind

--@ 29412 29428 29535 | 终局书面销售与租赁均可用一致补充条款，是否同时被排除只看两份文件各自是否完整排他，行业惯例另须充分通知 | 仅非矛盾补充，真实且相关惯例，不处理放弃和变更
theorem parolRules (saleFull leaseFull notice : Bool) :
    ((¬saleFull ∨ ¬leaseFull) ∧ ¬notice) ↔
    ¬(saleFull ∧ leaseFull) ∧ ¬notice := by grind

--@ 29423 29429 29431 29536 29538 | 商人销售和出租要约的无对价不可撤期间均封顶三个月，盖印均不替代相对人表格上的另签 | 要约人经营同类货物，书面签署明确保证，各自约定期按整月，均为相对人表格且已另签，封印不适用
theorem assurances (saleMonths leaseMonths : Nat) :
    min saleMonths 3 = min leaseMonths 3 ↔
    saleMonths = leaseMonths ∨ (3 ≤ saleMonths ∧ 3 ≤ leaseMonths) := by omega

--@ 29430 29441 29422 | 价款未定时，意图受约且有救济基础则沉默价看交付时合理价格，否则以定价为受约前提时已收无法返还者按交付时合理价值 | 比较无预付款、已实体接收、交付时点相同且无法返还；不等同价与价值
theorem missingPrice (price value : Nat) (received : Bool) :
    (received ∧ (if received then price else 0) ≠ (if received then value else 0)) ↔
    received ∧ price ≠ value := by cases received <;> simp

--@ 29436 29437 29500 | 禁止转让合同通常限制交货义务委托，未消灭整份违约损害债权的可让与性与附属承诺救济 | 无相反背景、无9-406特别问题，主从两笔互不重复，委托不解原债务；比较仅保留主请求的差额
theorem ancillary (main additional : Nat) :
    (main < main + additional ∧ main ≠ 0) ↔ 0 < additional ∧ 0 < main := by omega

--@ 29440 29437 29448 | 货物互易两方各对所交货物负卖方义务，若只有乙所交货物有对甲未知负担，甲的知情和乙的知情不能合并 | 无排除、无其他违约，甲对自己所交货物有完好权源，错误看任一方知情
theorem barter (aKnows bKnows lien : Bool) :
    ((lien ∧ ¬aKnows) ∧ ¬(lien ∧ ¬(aKnows ∨ bKnows))) ↔
    lien ∧ ¬aKnows ∧ bKnows := by grind

--@ 29442 29447 | 需求合同善意真实数量仍受显失比例限制，买方保留品种选择仍受商业合理性限制 | 同时由买方指定，默认品种分工，有预估按预估否则可比过往，仅审明文限制
theorem requirements (estimate badEstimate badPast honest reasonable : Bool) :
    (honest ∧ reasonable ∧ ¬(if estimate then badEstimate else badPast) = true) ↔
    honest ∧ reasonable ∧ ((estimate ∧ ¬badEstimate) ∨ (¬estimate ∧ ¬badPast)) := by cases estimate <;> simp

--@ 29443 29444 29446 | 特定货物双方均知在外地，法定交货地在那里；允许分批且可分价时各批可求付，付款地点仍看收货地 | 无另约、非凭单或赊销，首批已适当交付，地点为抽象编号
theorem lotPayment (lot apportioned : Bool) (knownPlace receiving : Nat) :
    (lot ∧ apportioned ∧ ¬(knownPlace = receiving)) ↔
    lot ∧ apportioned ∧ (receiving < knownPlace ∨ knownPlace < receiving) := by grind

--@ 29449 29450 29451 29454 | 交易基础中的明示样品与默示适销和特用担保无法协调时，明示排挤一般默示规则不覆盖特定用途担保 | 固定同类货物商人，无排除变更，双方均知的实际依赖与用途各为输入，不判最终哪款主导
theorem particularFitness (sample purpose reliance : Bool) :
    (sample ∧ (purpose ∧ reliance) ∧ ¬ ((purpose ∧ reliance) ∧ ¬sample)) ↔
    sample ∧ purpose ∧ reliance := by grind

--@ 29398 29425 29519 29520 | 欺诈销售中取消或返货不当然消灭先前违约赔偿，普通法只在特别条款未排除处补充 | 已有可用救济且无清楚相反意思，不推定可重复受偿，假想误加撤销与返货阻却
theorem fraudRemedy (cancelled returned antecedent contrary : Bool) :
    (antecedent ∧ ¬contrary ∧ ¬(antecedent ∧ ¬cancelled ∧ ¬returned)) ↔
    antecedent ∧ ¬contrary ∧ (cancelled ∨ returned) := by grind

--@ 29539 29432 29407 | 履行开始作为合理承诺方式时，通知迟到使销售和租赁各自可能视为已失效 | 仅审同日收通知但各案合理期限不同，未有有效另定，非自动失效
theorem beginningPerformance (delay saleTime leaseTime : Nat) :
    ((saleTime < delay ∨ leaseTime < delay) ∧ ¬(saleTime < delay ∧ leaseTime < delay)) ↔
    min saleTime leaseTime < delay ∧ delay ≤ max saleTime leaseTime := by omega

--@ 29541 29556 29557 | 出租人无占有或第三人有所有权并不单独阻止租约效力，商人表格书面变更限制在非双方商人时另签才过门 | 租约原已签署，普通范围，无其他例外；修改无需新对价，放弃另审
theorem leaseChange (bothMerchants separatelySigned writing : Bool) :
    ((bothMerchants ∨ separatelySigned) ∧ ¬writing) ↔
    ¬writing ∧ (separatelySigned ∨ bothMerchants) := by grind


--@ 29408 29481 | 约定检验地点或方法的排他性为推定，反向证据达到支持相反认定门槛即不再强制，履行不能还需另审是否不可或缺 | 固定约定一处，未明定转移风险，撤除推定不预判事实认定
theorem presumption (contrary impossible indispensable : Bool) :
    ((¬contrary ∧ impossible ∧ ¬indispensable) ∨
      (contrary ∧ impossible ∧ ¬indispensable)) ↔
      impossible ∧ ¬indispensable := by grind

--@ 29416 29523 29483 | 第三方依法定形式检验书可有初步证据力，只有约定约束才走约束路径，合格市场行情的制作瑕疵不当然排除可采性 | 有争议需查货况与价格，表格为合同要求第三人出具、市场为常态大宗交易且报道形式适格，不作权重认定
theorem inspectionReport (due binding published doubts : Bool) :
    ((due ∧ ¬binding) ∧ ((published ∧ doubts) ∨ (published ∧ ¬doubts))) ↔
     published ∧ due ∧ ¬binding := by grind

--@ 29401 29415 | 本章电子认证允许解除违约请求，不覆盖联邦消费者101(c)，也不单独授权103(b)所列通知递送 | 仅比较法条作用范围，非书面记录可检索，逻辑关联符号和采纳意图均为输入，不视两种保留对象为同一文件
theorem digitalBoundary (attached intent consumer listed : Bool) :
    ((attached ∧ intent) ∧ ¬ (¬consumer ∧ ¬listed)) ↔
    attached ∧ intent ∧ (consumer ∨ listed) := by grind

--@ 29436 29437 | 交货履行的委托可被禁止，但全约违约损害赔偿债权在约定禁止时仍可转让 | 交付约定有效，已发生全约违约，委托不解除义务；比较整体合同禁止条款按默认仅指委托
theorem delegationRestriction (prohibited substantial contrary : Bool) :
    ¬ ((¬prohibited ∨ contrary) ∧ ¬substantial) ↔
    (prohibited ∧ ¬contrary) ∨ substantial := by grind

--@ 29439 29456 29477 | 发货地与目的地FOB在途风险相反，有效分担约定可产生两种默认值之外的分配 | 承运人适当受领后未到目的地，合格货、无违约、非试用，约定分摊固定损失，整数币值
theorem voyageSplit (loss buyer : Nat) (h : buyer ≤ loss) :
    ((buyer ≠ 0 ∧ buyer ≠ loss) ↔ 0 < buyer ∧ 0 < loss-buyer) ∧
    buyer + (loss-buyer) = loss := by omega

--@ 29456 29466 29473 29477 | 发货地FOB可在可转让提单保留担保时转移所有权及风险，目的地FOB相同两效果要等有效提出 | 标的已先特定，正常合格运输，已完成装运义务，无另约或特别风险分配，运输时点与目的地有效提出日不同
theorem reservationRisk (ship tender now : Nat) (bill : Bool) :
    ((bill ∧ ship ≤ now) ∧ ¬ (bill ∧ tender ≤ now)) ↔
    bill ∧ ship ≤ now ∧ now < tender := by grind

--@ 29456 29457 29460 | 海外装运CIF与CF允许可转让待运提单，船上FOB要求已装船，CF相对CIF另免保险义务 | 无另约，均已装货但单据证明内容不同，FOB船名等齐，其他交单完整
theorem seaPapers (loaded received insured : Bool) :
    ((loaded ∨ received) ∧ ¬loaded ∧ ¬((loaded ∨ received) ∧ insured)) ↔
    received ∧ ¬loaded ∧ ¬insured := by grind

--@ 29457 29458 29481 | 按到岸净重调价的CIF单据交付先付合理估价，额外到货后付款约定才转入可行的初检路径 | 比较两份合同，普通凭单先付且检验机会后到，均实际到货，最终价与估价差额须及时结清
theorem landedWeight (estimated actual : Nat) (arrival feasible : Bool) :
    (arrival ∧ feasible ∧ estimated < actual) ↔
    arrival ∧ feasible ∧ 0 < actual-estimated := by grind

--@ 29459 29477 | 目的港船上交货的卸货底线，使单凭目的地已提出但尚未卸货不足以转嫁风险 | 指定港常规位置，运输留置已解除、指令和适当提出已齐，离吊或其他合规卸货二择一；无违约或另约
theorem shipTackle (tender leftTackle unloaded : Bool) :
    (tender ∧ ¬ (tender ∧ (leftTackle ∨ unloaded))) ↔
    tender ∧ ¬leftTackle ∧ ¬unloaded := by grind

--@ 29461 29496 | 不到货不成交条款使无过错部分损失、变质不符或迟到进入特定货物事故选择路径 | 两方无过错，订约时已特定，排除全损，后果为买方有检验与选择权，非自动解除
theorem noArrival (late deteriorated : Bool) (lost total : Nat) (h : lost < total) :
    ((0 < lost ∧ lost < total) ∨ deteriorated ∨ late) ↔
    ¬ (lost = 0 ∧ ¬deteriorated ∧ ¬late) := by grind

--@ 29462 29423 29407 | 约定海外不可撤信用证须合格融资机构有良好国际声誉，合格交付暂停直接付款，拒付后及时通知才可再直接索款 | 无保兑或特别约定，双方约定通知期；不涵盖迟交本身违约救济
theorem creditPause (agency international dishonored : Bool) (notice deadline : Nat) :
    ((agency ∧ international) ∧ ¬ (dishonored ∧ notice ≤ deadline)) ↔
    agency ∧ international ∧ (¬dishonored ∨ deadline < notice) := by grind

def trialAcceptance (partAccepted returnNotice : Bool) := partAccepted ∨ ¬returnNotice

--@ 29463 29464 29477 | 同样可退合格货且仍占有，主要供试用时及时通知且未接受任何部分排除买方债权人请求并留风险于卖方，主要转售则不同 | 默认规则，已特定，行为仅试用，排除其他接受方式与违约，退运按合理指示
theorem trialGoods (partAccepted timely : Bool) :
    let protection := ¬trialAcceptance partAccepted timely
    (protection ∧ ¬partAccepted) ↔ ¬partAccepted ∧ timely := by
  simp [trialAcceptance] <;> grind

--@ 29465 | 无保留价拍卖叫价后及时有应价、落槌前竞买人可撤价但拍卖人不得撤货 | 排除强制销售，已实际应价尚未撤回，不涉旧出价复活
theorem lotWithdrawal (reserve timelyBid complete : Bool) :
    (¬complete ∧ ¬ ((reserve ∨ ¬timelyBid) ∧ ¬complete)) ↔
    ¬complete ∧ ¬reserve ∧ timelyBid := by grind

--@ 29471 29477 29475 | 保管人不移货物，非流通单证正常提交可先构成提出，合理提示时间过后才转移风险 | 无及时反对且保管人未拒绝，买受人已取得单据，非赊欠，无其他提出或风险转移路径
theorem baileeInterval (receipt reasonable today : Nat) :
    (receipt ≤ today ∧ ¬ receipt + reasonable ≤ today) ↔
    receipt ≤ today ∧ today - receipt < reasonable := by omega

--@ 29472 29473 | 违反合同保留担保权益属于运输合同瑕疵，漏通知或该瑕疵须造成重大延误或损失才达拒收门 | 非目的地条款，无其他缺陷，损失与迟延均按因果已证输入，不涉及卖方持单权能
theorem shipmentDefect (improper missing delay loss : Bool) :
    ((improper ∨ missing) ∧ ¬ ((improper ∨ missing) ∧ (delay ∨ loss))) ↔
    (improper ∨ missing) ∧ ¬delay ∧ ¬loss := by grind

--@ 29474 29506 29503 | 融资机构有偿支付运输汇票限于支付范围继受发货方停运权，类似卖方之人可另依转售条款，不因未制成自动失去卖方转售依据 | 固定适用卖方救济前提，第一路径有停运权，第二路径为负担货价的代理人与委托人，卖方能证专为合同制作，非当然转售成功
theorem shipperExtent (paid interest : Nat) (agent intended : Bool) :
    (agent ∧ intended ∧ min paid interest < interest) ↔
    agent ∧ intended ∧ paid < interest := by grind

--@ 29476 29478 | 不相符达拒收程度，卖方合理相信可接受且及时通知才有延展补正路径，风险在实际补正或接受前仍留卖方 | 原履行期已过，现时在额外合理期内，已拒收；无其他风险例外
theorem curePending (expected timely : Bool) (now cure accepted : Nat) :
    (expected ∧ timely ∧ ¬(cure ≤ now ∨ accepted ≤ now)) ↔
    expected ∧ timely ∧ now < min cure accepted := by grind

--@ 29475 29479 | 交付时要求付款，通常商业支付足够，卖方坚持法币还须给合理准备期；支票正当提示拒付使条件性付款失效 | 无另约，票据3-310其他效果另计，不以拒付自动推导向第三人的所有权
theorem checkDishonor (demand extension dishonor : Bool) :
    (¬ (demand ∧ extension) ∧ ¬ (¬(demand ∧ extension) ∧ ¬dishonor)) ↔
    dishonor ∧ (¬demand ∨ ¬extension) := by grind

--@ 29480 29481 | 货到付款不当然获先查权，隐蔽不符若无信用证禁付条件仍须先付，付款不作接受 | 无反约，先付后验，固定确有不符；5-109(b)适用性整体输入
theorem prepay (apparent injunction : Bool) :
    (¬ (apparent ∨ injunction)) ↔ ¬apparent ∧ ¬injunction := by grind

--@ 29482 | 汇票提示后恰三天到期仍须付款才交单，误用含等号只改变第三天已承兑未付款案件 | 无另约，承兑与付款均按时点独立输入，迟于三日按承兑
theorem draftBoundary (days : Nat) (accepted : Bool) :
    ((if days ≥ 3 then accepted else false) ≠ (if days > 3 then accepted else false)) ↔
    days = 3 ∧ accepted := by split <;> split <;> grind


-- Auctions, repair shops, factors, art consignments.

--@ 29224 29225 29226 | 公开逐次降价也属拍卖，法定豁免人的代理仍受本章其他条约束而无第十条地方证 | 受酬主持，固定本州个别货主偶发销售或普通商业拍卖，agent指代表豁免人，不混淆直接豁免和代理
theorem auctionAgent (descending routine exempt agent : Bool) :
    let sale := descending ∨ routine
    let chapter := sale ∧ (¬exempt ∨ agent)
    let permit := sale ∧ ¬exempt
    (chapter ∧ ¬permit) ↔ (descending ∨ routine) ∧ exempt ∧ agent := by grind

--@ 29225 29228 | 特别拍卖申请最多十日期，六营业日无行动视准，年度证另须常设营业处且按十四日 | 合格申请均未处理，观察在相应整期限经过后，授权细则不得违反章文，缴费仍需
theorem localPermit (saleDates business calendar : Nat) (premises : Bool) :
    ((saleDates ≤ 10 ∧ business ≥ 6) ∧ ¬ (premises ∧ calendar ≥ 14)) ↔
    saleDates ≤ 10 ∧ business ≥ 6 ∧ (¬ premises ∨ calendar < 14) := by grind

--@ 29231 29232 29233 | 非居民初领未通过笔试者须他州等格执照并实际获免试，正常年度续办无重考条件 | 非1996年7月1日保留者，其他条件齐，续期申请已宣誓缴费，提前三十日寄通知独立
theorem newLicense (exam equivalent waived : Bool) (lead : Nat) :
    ((exam ∨ (equivalent ∧ waived)) ∧ ¬exam ∧ lead < 30) ↔
    equivalent ∧ waived ∧ ¬exam ∧ lead < 30 := by grind

--@ 29234 29236 29237 | 到期前依第四条撤吊须听证并认定法定事由，年度列名另含自愿交回而不需该认定 | 已发牌，公示仅列当期三类变化与生效时间，满足门槛不等于已作处分
theorem auctionList (hearing ground surrendered sanctioned : Bool)
    (h : sanctioned → hearing ∧ ground) :
    ((sanctioned ∨ surrendered) ∧ ¬(hearing ∧ ground)) ↔
    surrendered ∧ (¬hearing ∨ ¬ground) := by grind

--@ 29235 29239 29238 | 雇用无证叫价者须即时指导控制并直接监督，执照不可转，持证人仍负交易记账和销售使用税报告征收责任 | 仅考察持证人自己销售，无证者只叫价，账载货主姓名地址
theorem caller (supervised control records tax : Bool) :
    (supervised ∧ control ∧ ¬ (records ∧ tax)) ↔
    supervised ∧ control ∧ (¬records ∨ ¬tax) := by grind

--@ 29240 29246 29245 | 仅持普通修车登记不能承接本州有偿玻璃换装，未损玻璃仍覆盖，初次询价也须说明专门登记 | 一般登记或玻璃登记为第2条字面宽入口，14条另强制，登记均指有效，未问玻璃不在例中
theorem intactGlass (ordinary glass disclosed : Bool) :
    ((ordinary ∨ glass) ∧ ¬ (glass ∧ disclosed)) ↔
    (ordinary ∧ ¬glass) ∨ (glass ∧ ¬disclosed) := by grind

--@ 29242 29244 | 本州室内场地与流动车商保登记要求并行，外包给非雇员须另有注册，已注册店不符触发暂停直至复检确认 | 固定其他条件及外包事实齐，首申则拒，恢复仅核明文前置
theorem glassVan (inside mobile commercial hired registered rechecked : Bool) :
    let conforming := inside ∧ (¬mobile ∨ commercial) ∧ (hired ∨ registered)
    (¬conforming ∧ ¬rechecked) ↔
    (¬inside ∨ (mobile ∧ ¬commercial) ∨ (¬hired ∧ ¬registered)) ∧ ¬rechecked := by grind

--@ 29243 29254 | 玻璃件和黏合剂记录保留较长的十八月或保修期，保险直付不免请求披露，安全告知独立 | 服务后按整月，保修自维修起连续，固定已请求，不将两义务等同
theorem adhesiveLog (months warranty : Nat) (charges safety : Bool) :
    (18 ≤ months ∧ months < max 18 warranty ∧ ¬(charges ∧ safety)) ↔
    18 ≤ months ∧ months < warranty ∧ (¬charges ∨ ¬safety) := by grind

--@ 29246 29248 | 符合申请形式的修车店因间接财务权益人近五年重罪被拒，还须适格关联与听证；拒后退保证不退申请费 | 仅该事由，五年界按实历另判，费用未另定三百，保证额一万非费用
theorem glassDenial (hearing recent relevant : Bool) (held : Nat) :
    ((hearing ∧ recent ∧ relevant) ∧ held + 10000 = 10000 + 300) ↔
    hearing ∧ recent ∧ relevant ∧ held = 300 := by grind

--@ 29246 29250 | 退证六十日经过与索赔已结清是退保证两条文字路径，债权人须在六十日期满前书面提出 | 交证与退证同日，届满用整段已过表示，同一未决终局判决债权不作提前解除担保裁断
theorem bondClock (elapsed : Nat) (settled : Bool) :
    ((60 ≤ elapsed ∨ settled) ∧ elapsed < 60) ↔ settled ∧ elapsed ≤ 59 := by grind

--@ 29250 29251 29252 29253 | 在册修车店就部分保险支付业务未收免赔额或以赠品诱导可涉处分，实际暂停后年度公示仍列名但店内不得继续展示 | 固定先前有效、当前未恢复和同一年度，依法已处分，公示非重获资格
theorem shopDisclosure (deductible inducement suspended displays : Bool) :
    ((¬deductible ∨ inducement) ∧ suspended ∧ ¬ (¬suspended ∨ ¬displays)) ↔
    suspended ∧ displays ∧ (¬deductible ∨ inducement) := by grind

--@ 29351 29352 | 合法占有人以己名托运并有出售授权时，预付人明知非所有人可欠缺拟制但仍有合理依据相信足额合法权益 | 仅比较两条金钱预付路径，固定预付有信赖且为托运人之用；不处理货运费用和其他法
theorem factorBasis (notice probableOwner : Bool) (believed advance : Nat) :
    (¬ (¬notice) ∧ (probableOwner ∨ believed ≥ advance) ∧ ¬probableOwner) ↔
    notice ∧ ¬probableOwner ∧ advance ≤ believed := by grind

--@ 29353 29354 29355 | 有处分权代理人质押，先存债限制权利范围，赎回现金可按两层垫款或按货物价值较低路径 | 固定善意有据相信可质押且无欺诈，非旧债新垫款走双层，另列旧债上界，无票据、费用和第九篇冲突
theorem factorTender (toAgent toOwner value cash oldRight : Nat) :
    ((toAgent + toOwner ≤ cash ∨ value ≤ cash) ∧ oldRight ≤ toOwner) ↔
    min (toAgent + toOwner) value ≤ cash ∧ oldRight ≤ toOwner := by grind

def commissionDue (endDay due : Nat) := if due ≤ endDay then endDay+14 else due+14

--@ 29356 29357 | 非雇员批发销售代表离职或辞职时，已到期及其后到期佣金统一为终止与到期较晚日起十四日历日 | 本州揽单，排除仅自购转售，佣金在服务截止前赚得，先合同后惯例再当地行业习惯确定到期
theorem calendarCommission (last due : Nat) :
    commissionDue last due = max last due + 14 := by unfold commissionDue;split <;> omega

--@ 29356 29357 29358 | 终止后才到期的佣金故意或明知逾期，附加最高三倍使本金及附加最多四倍 | 已违反14日支付义务，固定主体系独立销售代表合同，未含费用，放弃条款无效，不断言必给满额
theorem fourthMultiple (principal extra paid last due : Nat) (h : last < due) :
    (commissionDue last due < paid ∧ extra ≤ 3*principal) ↔
    due+14 < paid ∧ principal+extra ≤ 4*principal := by unfold commissionDue;split <;> omega

def consignment (delivered accepted exclusiveAuction outright paid : Bool) :=
    delivered ∧ accepted ∧ ¬exclusiveAuction ∧ ¬(outright ∧ paid)

--@ 29359 29360 29361 | 交付并受领构成法定寄售，不交清单仍成立并受信托保护。把清单误作成立条件的精确漏判域 | Plumb v. Casey，固定本州通常经营寄售、实体交运艺术品供有偿展销，非仅公开拍卖，买断并已付例外。只比较本章信托入口
theorem writtenRecord (delivered accepted exclusiveAuction outright paid statement : Bool) :
    let covered := consignment delivered accepted exclusiveAuction outright paid
    (covered ∧ ¬ (covered ∧ statement)) ↔
    delivered ∧ accepted ∧ ¬exclusiveAuction ∧ (¬outright ∨ ¬paid) ∧ ¬statement := by
  unfold consignment;grind

--@ 29365 29360 | 章生效前书面合同经同意适用、延长或续约可走法定寄售，本章冲突时优先于104和106章 | 生效前指本章自身而不自动当2006修订日；延长或续约在生效后，已满足其他交付条件
theorem olderAgreement (writtenPrior consent extended renewed accepted : Bool) :
    ((¬writtenPrior ∨ consent ∨ extended ∨ renewed) ∧ accepted ∧ writtenPrior) ↔
    writtenPrior ∧ accepted ∧ (consent ∨ extended ∨ renewed) := by grind

--@ 29361 29362 | 寄售受托人事后自购仍未付款，向善意买主再售收款也继续是信托资金 | 固定无书面例外，初次寄售成立、无放弃，售款先付未清余额，责任未履行
theorem galleryResale (price tendered resale : Nat) :
    (tendered < price ∧ min resale (price-tendered) < resale) ↔
    tendered < price ∧ price < tendered + resale := by omega

def literalArtDue (artistReceived : Option Nat) (today : Nat) : Prop :=
  match artistReceived with
  | none => False
  | some day => day + 90 < today

--@ 29363 29361 | 4A(b)依寄售人收款字面，无收款事件则无法启动九十日钟，改读受托人收款时，三倍金门槛前差异正好第91至180日 | 画商第零日收足、净款为正且未付，3(d)另有受托分配义务；无拒付、地址失效或歇业，不主张本义选定或债务消失
theorem galleryWindow (today : Nat) :
    (¬literalArtDue none today ∧ literalArtDue (some 0) today ∧ ¬(180 < today)) ↔
    91 ≤ today ∧ today ≤ 180 := by simp [literalArtDue] <;> omega

--@ 29363 | 第181日受托人收款后一百八十日门已过，利息起点按其收款后九十日，与未收款的寄售人时钟分离 | 无(d)(e)排除，(c)仅算未付净额三倍，不累计(b)赔偿，不计算利息额或判给额
theorem galleryTreble (gross offset : Nat) (h : offset < gross) :
    (¬literalArtDue none 181 ∧ 0+180 < 181 ∧ 181-(0+90) = 91 ∧
     3*(gross-offset) = 3*gross-3*offset ∧ 0 < 3*(gross-offset)) := by
  simp [literalArtDue] <;> omega

--@ 29363 29362 | 收单机构拒付免付款及罚责但须追回作品，送款善意且地址失效只给罚责例外，未售返还一年与售款四年不可互换 | 另行比较不同作品，均持续找不到寄售人、已善意尝试及书面返还通知，从返还决定和售出分别起算
theorem galleryForfeit (unsold sold : Nat) (denied attempted stale : Bool) :
    ((denied ∨ (attempted ∧ stale)) ∧ ¬denied ∧ unsold ≥ 1 ∧ ¬sold ≥ 4) ↔
    attempted ∧ stale ∧ ¬denied ∧ 0 < unsold ∧ sold ≤ 3 := by grind


def showFee (shows : Nat) : Option Nat :=
  if shows = 0 then none else if shows ≤ 9 then some 200 else
  if shows ≤ 19 then some 300 else if shows ≤ 29 then some 400 else
  if shows ≤ 39 then some 500 else if shows ≤ 49 then some 600 else
  if 50 < shows then some 1000 else none

--@ 29255 29287 | 按展会主办人年费列举分段，所有正场次中唯独五十场未命中 | 固定应税摊位经营、非州县博览会、每场异日，over 50 按严格大于；空档不是零收费或许可豁免
theorem fiftiethShow (shows : Nat) (pos : 0 < shows) :
    (showFee shows = none ↔ shows = 50) ∧ showFee 49 = some 600 ∧ showFee 51 = some 1000 := by
  refine ⟨?_, rfl, rfl⟩
  unfold showFee
  repeat' first | split | (simp_all <;> omega)

--@ 29255 29269 29287 | 正常营业不足十二连续月且临时借用本地商名不自动除外，持牌主办方书面协议则排除临时商贩身份 | 固定本州临时摊位展售，非境内法人，当地本年未就库存计税，无其他例外，持牌未届一年且未提前灭失
theorem briefBooth (months : Nat) (licensed written : Bool) :
    ((months < 12 ∧ ¬(licensed ∧ written)) ∧ licensed) ↔
    months ≤ 11 ∧ licensed ∧ ¬written := by grind

--@ 29257 29258 29281 | 五百美元临时商贩保证金，先通知债权先留，六十日届满且两项合格请求均已留足才有余款 | 两笔通知均已及时，非保证债券，含未决需留，无其他费用，日数按已满计
theorem vendorReserve (first second elapsed : Nat) :
    (60 ≤ elapsed ∧ 0 < (500-first)-second) ↔
    60 ≤ elapsed ∧ first+second < 500 := by omega

--@ 29258 29281 | 保证债券上新旧通知顺序影响第二债权人实收的全部条件 | 固定仅两项有效判决、先后清楚无争议，比较同一债权人排在前后
theorem priorityFive (own rival : Nat) :
    (min own (500-rival) < min own 500) ↔
    0 < own ∧ 0 < rival ∧ 500 < own+rival := by omega

--@ 29256 29289 29290 | 镇选择免陈述固定费时催后不缴还可诉，不能只因未交非必需陈述按日罚 | 已负地方费且形式合法催收，限定缺陈述非虚假，普通按等值税费路径每展示日罚5至20美元
theorem feeDemand (fixed unpaid demanded : Bool) (days amount : Nat) (h : 0 < days)
    (range : 5*days ≤ amount ∧ amount ≤ 20*days) :
    ((unpaid ∧ demanded) ∧ ¬ (¬fixed ∧ 0 < amount)) ↔
    unpaid ∧ demanded ∧ fixed := by grind

--@ 29288 29291 29281 | 已递交临时商贩申请即应开放查阅，委任送达则以签发为条件，未缴费未签发不等于无档 | 固定州证申请已载不可撤授权，限申请人与主管代理，送达程序另审
theorem registrationFile (filed signed issued : Bool) :
    (filed ∧ signed ∧ ¬(filed ∧ signed ∧ issued)) ↔
    filed ∧ signed ∧ ¬issued := by grind

--@ 29292 29293 29294 | 清仓广告须州镇双照背签和特别宣誓，只有许可证未陈述仍触发罚则风险 | 按一项违规最高五十美元及二月监禁可并用，不叠加，已广告，声明与证件其他要件齐
theorem closeoutAd (state town declared : Bool) (fine months : Nat) :
    ((state ∧ town) ∧ ¬ (state ∧ town ∧ declared) ∧ fine ≤ 50 ∧ months ≤ 2) ↔
    state ∧ town ∧ ¬declared ∧ fine < 51 ∧ months < 3 := by grind

--@ 29259 29285 | 慈善临时展销许可仅须从事慈善且最多四日，慈善街售要求专营和指定一日，代理人至少十六 | 非退伍军人组织，两种申请均为列名慈善用途，街售徽章和地点合规且无反对，非当然发证
theorem charitableSales (days age fee : Nat) (exclusiveWork : Bool) :
    ((1 ≤ days ∧ days ≤ 4) ∧ ¬(exclusiveWork ∧ days = 1 ∧ age ≥ 16 ∧ fee ≤ 10)) ↔
    1 ≤ days ∧ days ≤ 4 ∧ (¬exclusiveWork ∨ days ≥ 2 ∨ age < 16 ∨ fee > 10) := by grind

--@ 29260 29262 29264 | 流动车冷冻甜品不享普通乳品持证例外，停车销售时琥珀顶灯和前后交替警示均须 | 固定持94章40证，车上逐地销售，属于94章65G甜品，其余例外不适用
theorem frozenDairy (dessert amber frontRear stopped : Bool) :
    (dessert ∧ stopped ∧ ¬(amber ∧ frontRear)) ↔
    (dessert ∧ stopped ∧ ¬amber) ∨ (dessert ∧ stopped ∧ ¬frontRear) := by grind

--@ 29263 29272 29273 | 22条不能覆盖禁售首饰，非营利制作的每件十美元以内仿首饰例外与即食餐车场地注册累积 | 同一申请兼售两类，身份证明、完整申请与品行证书假定已具，不判断实际获准
theorem foodAndJewelry (value : Nat) (nonprofit registered : Bool) :
    (¬ (¬nonprofit ∨ value > 10) ∧ registered) ↔
    value ≤ 10 ∧ nonprofit ∧ registered := by grind

--@ 29265 29268 | 城市未成年人报贩规制权，文字上男女仅在十六至十七岁主管主体不同 | 直接比较19条性别年龄分支，17条报纸免照不排除未成年许可，无平等保护或可执行性结论
theorem permitOffice (age : Nat) (minor : age < 18) :
    ((decide (age < 18)) ≠ (decide (age < 16))) ↔ age = 16 ∨ age = 17 := by
  by_cases h : age < 16 <;> simp [minor,h] <;> omega

--@ 29270 29271 29268 | 向违规售报未成年人供货仅收到合格书面通知而未证明实际知情，20条与21条供货款的明文要件分离 | 固定需证而无证，供货者非监护或招用人，通知不代替事实认定，不判断处罚竞合
theorem supplierNotice (knows notified supplies : Bool) :
    (supplies ∧ (knows ∨ notified) ∧ ¬(supplies ∧ knows)) ↔
    supplies ∧ notified ∧ ¬knows := by grind

--@ 29275 29279 29265 | 盲人本州居民获批免费特别证不直接准许街道人行道售货，非17条物品越界仍可能被诉 | 仅盲人路径，警务主管书面同意另需，地点规则不另放宽，免照物品仅排除28条此路径
theorem blindLicense (resident approval issued streetWritten free : Bool) :
    ((resident ∧ approval ∧ issued) ∧ ¬(issued ∧ streetWritten) ∧ ¬free) ↔
    resident ∧ approval ∧ issued ∧ ¬streetWritten ∧ ¬free := by grind

--@ 29277 29278 29283 | 一年有效证未佩戴或被合法要求时不出示按无证罚，与使用已过期证企图销售区分 | 正在售货，无伪造或其他违法，日期以周年是否已过输入
theorem wornLicense (inYear visible requested produced : Bool) :
    (inYear ∧ ¬(visible ∧ (¬requested ∨ produced))) ↔
    inYear ∧ (¬visible ∨ (requested ∧ ¬produced)) := by grind

--@ 29280 29225 | 兼拍卖执照小贩须在获准镇且地点明列，有本地拍卖许可不弥补场地错误 | 普通非豁免，固定持有所称当地执照，仅合取核对文字，不调和州证与地方证的称谓
theorem peddlerAuction (special annual sameTown listed : Bool) :
    ((special ∨ annual) ∧ ¬ (sameTown ∧ listed)) ↔
    (special ∨ annual) ∧ (¬sameTown ∨ ¬listed) := by grind

--@ 29282 29283 | 持证人定罪即需通知，撤照仍看主管判断，实际撤照后持旧证企售另有罚则 | 无其他撤照原因，罪行为本章外，非已过期，不推定定罪即撤
theorem conviction (convicted warrants revoked attempt : Bool)
    (h : revoked → convicted ∧ warrants) :
    (convicted ∧ attempt ∧ ¬(revoked ∧ attempt)) ↔
    convicted ∧ attempt ∧ (¬warrants ∨ ¬revoked) := by grind

--@ 29286 29284 29262 | 未满十八异地逐户接单日后交货，三排除任一足以移出销售代理定义，普通小贩强制执法不直接套用 | 固定商业销售组织关系，非即时交付，违反34须另有理由相信，授权官员仅为可执法
theorem doorSales (age : Nat) (parent primary away : Bool) :
    (age < 18 ∧ ¬ (parent ∨ ¬primary ∨ ¬away)) ↔
    age ≤ 17 ∧ ¬parent ∧ primary ∧ away := by grind


def agencyFee (n : Nat) : Option Nat :=
  if n ≥ 50 then some 1000 else showFee n

--@ 29287 29255 | 在每日一场时，州办事页按日数五十及以上与州法按场次超过五十，两个表精确只差五十 | 办事页其余档与条文同，申报正场次，非博览会；对照不裁断收费效力
theorem officialSchedule (n : Nat) :
    (agencyFee n ≠ showFee n) ↔ n = 50 := by
  unfold agencyFee
  split
  · next h =>
      by_cases heq : n = 50
      · subst n;decide
      · have high : showFee n = some 1000 := by
          unfold showFee
          repeat' first | split | omega | rfl
        simp [high, heq]
  · next h => simp;omega

--@ 29295 29306 29317 29318 | 切尔西岸纳入波士顿港，靠妥前未获准尝试登船可走第1和3条路径，普通1A须完成登船 | 非引航员公务员，无合法授权或紧急、并排、弃船等；限章文地域与尝试要件，不描述现法院架构
theorem boardingAttempt (chelsea approaching attempted boarded : Bool) :
    ((chelsea ∧ approaching ∧ (attempted ∨ boarded)) ∧ ¬boarded) ↔
    chelsea ∧ approaching ∧ attempted ∧ ¬boarded := by grind

--@ 29307 29317 | 从波士顿出航的水手即使债额较小仍受禁止旅店主留置或阻碍保护，特别举报路径不覆盖1A | 已订航约且发生在波士顿，旅店主仅因房债，罚金上限二百不随债额增长
theorem sailorsDebt (detained obstructed : Bool) (debt fine : Nat) :
    ((detained ∨ obstructed) ∧ fine ≤ 200 ∧ debt < fine) ↔
    (detained ∨ obstructed) ∧ debt < 200 ∧ debt < fine ∧ fine ≤ 200 := by grind

--@ 29321 29322 | 运砂驳船采用船首尾固定标记方案而非玻管时，每四吨刻度应记录并给距离证明，整容量等分条件 | 固定标记尺寸螺栓等齐，正容量按整四吨，均为需记录档，不包括轻载线
theorem sandMarks (capacity : Nat) (h : capacity%4=0) :
    4*(capacity/4) = capacity ∧
    2*(capacity/4) = capacity/2 := by omega

--@ 29323 29297 29298 | 卸后轻载线每沉一英寸可扣一吨，另算六月年检与重新称量标识费 | 已选全扣，整英寸且不超过初吨位，标记不符另行完成全部重称、供材和出证，分别服务，单位美分
theorem weighFees (tons inches : Nat) (h : inches ≤ tons) :
    150 + (20*(tons-inches)+400) + 20*inches = 550 + 20*tons := by omega

--@ 29296 29299 29300 | 镇条例对称量时越界与改证适用不同法定上限，二十以上三百以内只过后者上限 | 依法同类对应，前项无绝对必要，后项船主擅改，非两项处罚叠加
theorem markingFines (proposed : Nat) :
    (¬proposed ≤ 20 ∧ proposed ≤ 300) ↔ 21 ≤ proposed ∧ proposed < 301 := by omega

--@ 29302 29303 29315 | 故意无权投放碍航物与实际跨航道绳索阻塞都触发港长报告，但17条罚金仅看前条具体事实 | 固定本港潮水，第一项已具碍航倾向、第二项确有阻塞，不把原机关称谓延伸至继受机关
theorem harborReport (wilful unauthorized line : Bool) :
    (((wilful ∧ unauthorized) ∨ line) ∧ ¬(wilful ∧ unauthorized)) ↔
    line ∧ (¬wilful ∨ ¬unauthorized) := by grind

--@ 29304 29305 29308 | 州拨款改善港口三年任命的永久兼职副港长权限受指挥，满两年未完成训练可先于期满须免职 | 非波士顿无特别法，已推荐任命，非季节且无获准豁免，是否等候院校经费及排期为变量，不含在职进修迟延
theorem assistantRemoval (years : Nat) (waiting completed : Bool) :
    (2 ≤ years ∧ ¬waiting ∧ ¬completed ∧ years < 3) ↔
    years = 2 ∧ ¬waiting ∧ ¬completed := by grind

--@ 29308 29309 29310 29311 29316 | 受指示的副港长同样可发合法指令，锚位合规不免木材卸前许可或收帆桁命令 | 所涉船具齐，已合法指令，港口航道卸木，违法罚不超过五十，另有因果损害才据此赔偿
theorem timberPermit (anchor lawfulPermit obey harmed : Bool) :
    (anchor ∧ ¬(anchor ∧ lawfulPermit ∧ obey) ∧ harmed) ↔
    anchor ∧ harmed ∧ (¬lawfulPermit ∨ ¬obey) := by grind

--@ 29312 29313 29314 | 公共码头无人可联系替代通知分支要求离开严格超过限时三倍，追偿特限五十，港长指移不动和腾位另审 | 无码头通知，无另行指移，非阻碍装卸腾位，实际支出更高，固定追偿条件已具
theorem absentMaster (posted away actual : Nat) (unreachable : Bool) :
    (unreachable ∧ away > posted*3 ∧ min actual 50 < actual) ↔
    unreachable ∧ 3*posted+1 ≤ away ∧ 50 < actual := by grind

--@ 29312 29314 | 港长指令未移即可进入代移，合同追偿另须先催后不付，腾位则需认定非真实装卸且有更急需船 | 仅分离代移与腾位两项入口，实际已代移费用合法时再看催付
theorem removalPaths (ignored unpaid demand inactive moreUrgent : Bool) :
    ((ignored ∧ demand ∧ unpaid) ∧ ¬(inactive ∧ moreUrgent)) ↔
    ignored ∧ demand ∧ unpaid ∧ (¬inactive ∨ ¬moreUrgent) := by grind

--@ 29324 29331 29337 29346 | 第一区二名委员与其余三区各一名副委员；仅第一区有特别选任秘书及授引航执照前理事批准要求 | 看四个法定区，不把推荐委员与批准引航员混为一谈，固定其他执照条件齐
theorem pilotDistrict (district : Nat) (trustees : Bool) (valid : 1 ≤ district ∧ district ≤ 4) :
    let seats := if district = 1 then 2 else 1
    ((seats = 2 ∧ ¬(district ≠ 1 ∨ trustees)) ↔ district = 1 ∧ ¬trustees) ∧
    ((seats = 1) ↔ 2 ≤ district) := by split <;> grind

--@ 29325 29326 29348 | 保证人退出通知备案起三十日届满前须交合格新保证，保人破产也要另报换保但不搬用三十日失效时钟 | 固定1000美元保证、两个经准保人或授权公司，期限用整三十日届满判断，仅通知退出路径判资格
theorem pilotBond (filed : Nat) (twoApproved company : Bool) :
    ¬ (filed < 30 ∧ (twoApproved ∨ company)) ↔
    30 ≤ filed ∨ (¬twoApproved ∧ ¬company) := by grind

--@ 29328 29348 | 引航过失损失全额责任不被一千美元保证面额封顶 | 固定实际损失可归责，比较单一保证的不足，不保证受偿
theorem pilotDamages (damage : Nat) :
    damage - min damage 1000 = damage - 1000 ∧
    (min damage 1000 < damage ↔ 1000 < damage) := by omega

--@ 29329 29332 29342 | 依要求展示执照不消除超授权吃水或应检疫未按指定地抛锚的停职或撤职要求 | 已受船长要求并展示，只考虑检疫支路，无外籍乘客，处罚选择仍开放
theorem pilotSanction (draught authorized : Nat) (quarantine wrong shown : Bool) :
    (shown ∧ ¬ (authorized ≥ draught ∧ (¬quarantine ∨ ¬wrong))) ↔
    shown ∧ (authorized < draught ∨ (quarantine ∧ wrong)) := by grind

--@ 29330 29333 29335 | 未按注册航行的普通美国沿岸船驶入特别区域时散装油等使28条免强引航不成立，并触发21条 | 仅美国非公共非渔船，进入相关区、无联邦豁免或优先，特别区含Buzzards Bay，非散装等另判
theorem coastalPilot (oil hazardous waste special : Bool) :
    let relevant := (oil ∨ hazardous ∨ waste) ∧ special
    (¬ (¬relevant) ∧ relevant) ↔ (oil ∧ special) ∨ (hazardous ∧ special) ∨ (waste ∧ special) := by grind

--@ 29324 29333 29345 | 第三区过境申请近三年十五次往返的专门证明不由一般军旅经历自动替代，军旅指挥资历按船长计 | 联邦执照背书和课程齐，无等价单程另证，只比较特定海域经历与一般军旅抵扣；不因预备役降资格
theorem militaryCredit (civil command required trips : Nat) :
    ((civil < required ∧ required ≤ civil+command) ∧ ¬ (15 ≤ trips)) ↔
    civil < required ∧ required-civil ≤ command ∧ trips ≤ 14 := by omega

--@ 29343 29337 | 引航员相互权利争议须由当事人选三名引航师处理，不能仅按一般申诉由委员代替 | 只看特别路径组成门槛，不否定其他并行管辖，不把一般委员人数等同仲裁人数
theorem pilotForum (chosen alternate : Nat) :
    (chosen + alternate = 3 ∧ chosen ≠ 3) ↔
    chosen + alternate = 3 ∧ 0 < alternate := by omega

--@ 29344 29335 | 免强制引航船主动请求仍可生服务和正常报酬，无照操船的本航次受雇例外独立 | 美国法允许服务，已请求且有持证人可及时取得，限州水域，未受雇违规罚金五千至一万
theorem requestedPilot (employed offered reachable : Bool) (fine : Nat) :
    (¬employed ∧ (offered ∨ reachable) ∧ 5000 ≤ fine ∧ fine ≤ 10000) ↔
    ¬employed ∧ (offered ∨ reachable) ∧ 5000 ≤ fine ∧ fine - 5000 ≤ 5000 := by grind

--@ 29324 29347 | 第一区按季百分之二而其他区百分之四，等额缴纳要求第一区收入两倍 | 同期真实收入，不含虚报另罚，以百分之一货币单位化去分母
theorem quarterlyPilot (first other : Nat) :
    2*first = 4*other ↔ first = 2*other := by omega

--@ 29339 | 波士顿法条首档至3500，次档严格超过3501，第二档上限以内唯3501漏档，附加费分支却有值 | 只检验章内印刷表与条件已成的全额附加费，不决定31A费率委员会核准的实际收费，总吨整数
theorem bostonTable (tons : Nat) (h : tons ≤ 7000) :
    (¬ (tons ≤ 3500 ∨ (3501 < tons ∧ tons ≤ 7000)) ∧
      (if 3500 < tons then 100 else 50) = 100) ↔ tons = 3501 := by
  split <;> omega


--@ 29366 29367 29370 | 普通公共仓库无证无保证时可处罚，承包在委托人场所只存其货物则有特别免照入口 | 适格本州公司，无其他豁免，连续两期公告只是申请要件，不代执照；仅比较无证处罚适用
theorem contractStore (premises owned agreement : Bool) (issues fine : Nat) :
    (issues ≥ 2 ∧ ¬(premises ∧ owned ∧ agreement) ∧ fine ≤ 1000) ↔
    issues > 1 ∧ (¬premises ∨ ¬owned ∨ ¬agreement) ∧ fine < 1001 := by grind

--@ 29368 29369 29379 | 仓储保证终期至少提前六十日通知，未提前换保则届时撤照；再六十日内转合格库并随账单才续留置 | 合规双通知、已尽返还要约，报纸连续三周各一次由退出保人负担，既存寄存责任保留
theorem revokedKeeper (notice transfer replacement weeks : Nat) (bill : Bool)
    (order : notice ≤ transfer) :
    ((60 ≤ notice ∧ ¬replacement < notice) ∧ transfer ≤ notice+60 ∧ bill ∧ weeks = 3) ↔
    60 ≤ notice ∧ notice ≤ replacement ∧ transfer-notice ≤ 60 ∧ bill ∧ weeks = 3 := by grind

--@ 29371 29372 29373 | 非驱逐储存的投保书面请求触发投保，家庭物收据仍需醒目八点提示；失职致害可请求保证救济，账册查阅另看利害关系 | 持证库，字号外合格，仅以未应请求投保致损，诉状背书等另具备，非当然胜诉或保险赔付
theorem insuranceWrit (points : Nat) (asked insured injured interest : Bool) :
    (points ≥ 8 ∧ asked ∧ ¬insured ∧ injured ∧ ¬interest) ↔
    7 < points ∧ injured ∧ ¬interest ∧ ¬(¬asked ∨ insured) := by grind

--@ 29374 29381 | 未实际收到且不控制货物时，仓库知情签发与其后有偿转让的故意欺瞒分离 | 同一知情仓储人签发又转让，无货状态持续，限61条特定隐瞒与欺骗意图，非仅知情
theorem phantomReceipt (issued sold knows deceives disclosed : Bool) :
    ((issued ∧ knows) ∧ sold ∧ ¬ (sold ∧ knows ∧ deceives ∧ ¬disclosed)) ↔
    issued ∧ knows ∧ sold ∧ (¬deceives ∨ disclosed) := by grind

--@ 29376 29377 29378 | 新签流通仓单显著标副本不能替代共有人披露，也不能在提货时替代取得未注销单据 | 已知前单流通且未注销、仓储人共有，排除106章7-403和7-601例外，实际放货
theorem receiptFlags (duplicate ownership : Bool) (obtained delivered : Nat) :
    (duplicate ∧ ¬ (duplicate ∧ ownership ∧ obtained ≤ delivered)) ↔
    duplicate ∧ (¬ownership ∨ delivered < obtained) := by grind

--@ 29382 29383 29384 | 无权欺诈处分仓货、伪造仓单和知悉扣押却不披露转让三种罪状，只有末种列一年以内地方监禁替代 | 固定分别完成各自构成，不判断竞合，比较法条明文替代，州监狱三年上限和罚金五千美元另计
theorem warehouseTerms (stateMonths localMonths fine : Nat) :
    ((stateMonths ≤ 36 ∧ fine ≤ 5000) ∧ ¬localMonths ≤ 12) ↔
    stateMonths < 37 ∧ fine < 5001 ∧ localMonths ≥ 13 := by omega

def abandonedSpace (unlocked empty surrendered : Bool) (value : Nat) :=
    surrendered ∨ (unlocked ∧ (empty ∨ value < 300))

--@ 29387 29395 29390 | 未交回的未锁非空储间在价值恰三百时不能走低值废弃路径，十四日和两次联系不扩大定义 | 按经营者估值，先有两次相隔至少三天的尝试且无需另找联系人，默认违约出售通知程序不被免除，期限自认定起已超过十四日
theorem storageBoundary (elapsed first second value : Nat) :
    (elapsed > 14 ∧ first+3 ≤ second ∧ value ≤ 300 ∧
      ¬abandonedSpace true false false value) ↔
    elapsed ≥ 15 ∧ first+3 ≤ second ∧ value = 300 := by
  simp [abandonedSpace] <;> omega

--@ 29387 29388 | 自助仓储书面租约不许可居住，承租人禁令不以管理人知情为限 | 仅实际住宅用途，经营者已允许但不知情，非出具权利单证的仓储业务
theorem residentialUse (written lives knows allows : Bool) :
    (written ∧ lives ∧ allows ∧ ¬(lives ∧ knows ∧ allows)) ↔
    written ∧ lives ∧ allows ∧ ¬knows := by grind

--@ 29389 29390 29392 | 已违约仍须留置未灭失，普通首通知第五日、第二通知第十四日起；电邮无回应、收执或确认须另走可验证邮件 | 已知利害人同样获通知，地址正确，首件普通邮具备特别规定，第二件无任何回执，补寄须在出售前，不判断其他出售手续
theorem mailFallback (first second postal sale : Nat) (released refused : Bool) :
    (¬ (released ∨ refused) ∧ 5 ≤ first ∧ 14 ≤ second ∧ second ≤ postal ∧ postal < sale) ↔
    ¬released ∧ ¬refused ∧ 5 ≤ first ∧ 14 ≤ second ∧ second ≤ postal ∧ postal+1 ≤ sale := by grind


--@ 29423 29431 29538 29429 29536 | 同类货物商人自备表格与相对人提供表格的不可撤区间差异仅在未另签、约定期内且不超过三个月 | 书面签署且载明保持开放保证、无对价，无论销售或租赁，盖印未另构成签字，月号从1起
theorem formProvider (month stated : Nat) (otherForm additionalSign : Bool) (pos : 0 < month) :
    let withinLimit := month ≤ min stated 3
    ((withinLimit ∧ ¬(withinLimit ∧ (¬otherForm ∨ additionalSign))) ↔
    1 ≤ month ∧ month ≤ stated ∧ month ≤ 3 ∧ otherForm ∧ ¬additionalSign) := by grind

--@ 29353 29354 29355 | 新垫款与纯旧债两种质押下的权利上限何时不同 | 假定新垫款善意、有据且无第九篇冲突，标的足值，受质人如代理人系所有人可获完整约定权利，旧债最多取得代理人可对抗所有人部分，未计运保费用
theorem pledgeLimit (inventory promised enforceable : Nat) (h : promised ≤ inventory) :
    (min promised enforceable < min inventory promised) ↔ enforceable < promised := by omega

--@ 29325 29326 | 保人死亡、无力偿债或破产本身要求报告并换保；仅委员认定金额不足时也要换保但不触发相同报告入口 | 不含15条自愿退出，未给16条附加十五条三十日期限
theorem insolvencyOfSurety (death insolvent bankrupt insufficient : Bool) :
    let notify := death ∨ insolvent ∨ bankrupt
    ((notify ∨ insufficient) ∧ ¬ notify) ↔
    insufficient ∧ ¬death ∧ ¬insolvent ∧ ¬bankrupt := by grind

--@ 29304 29305 29308 | 改善港口任命义务与任命后训练义务可分离，季节性副职与永久非全日制不同 | 普通镇港已任命、季节人员由港长任命，季节与永久互斥，未获豁免，港长指挥权限另循20条
theorem officerTraining (improved full permanent seasonal : Bool) :
    ((full ∨ permanent) ∧ ¬seasonal ∧ ¬improved) ↔
    (full ∧ ¬seasonal ∧ ¬improved) ∨ (permanent ∧ ¬seasonal ∧ ¬improved) := by grind

--@ 29382 29383 29384 | 同时伪造凭证与无权处分不能抹去主观意图要求；附加知悉查封且未披露的处分触发独立路径 | 同一仓储财产，已无权违法处分且转让仓单，是否参与伪造独立判断，不计算累计处罚
theorem warehouseFault (harm fraud forged knew disclosed : Bool) :
    ((forged ∨ (knew ∧ ¬disclosed)) ∧ ¬ (harm ∨ fraud)) ↔
    ¬harm ∧ ¬fraud ∧ (forged ∨ (knew ∧ ¬disclosed)) := by grind

--@ 29286 29284 | 受34条约束的未来交货者与当场流动销售行为有理由相信违法的规定分别为可和须 | 固定同一辖区警员，只有前者符合34条而无即时销售时不触发第一句；按条文字面，不判断执法权限制
theorem futureRoute (peddles transient future reason34 reasonOther : Bool) :
    (future ∧ reason34 ∧ ¬((peddles ∨ transient) ∧ reasonOther)) ↔
    future ∧ reason34 ∧ ((¬peddles ∧ ¬transient) ∨ ¬ reasonOther) := by grind

--@ 29556 29557 29541 | 一般租约即使第三人享所有权或占有仍依条款有效，实体例外与未签书面修改的效力各有判断 | 原租约有效且条款要求签字，商人预印表格，非双方商人，修改无放弃，不依所有权单独拒绝履行
theorem thirdPartyTitle (thirdTitle thirdPossession exception signedClause signedChange : Bool) :
    (¬exception ∧ (thirdTitle ∨ thirdPossession) ∧ ¬ (¬signedClause ∨ signedChange)) ↔
    ¬exception ∧ (thirdTitle ∨ thirdPossession) ∧ signedClause ∧ ¬signedChange := by grind

end MA.Commerce63.Commerce
#print axioms MA.Commerce63.Commerce.practice
#print axioms MA.Commerce63.Commerce.holdingOut
#print axioms MA.Commerce63.Commerce.noticeIncrement
#print axioms MA.Commerce63.Commerce.evidenceSplit
#print axioms MA.Commerce63.Commerce.onwardSale
#print axioms MA.Commerce63.Commerce.filedAgent
#print axioms MA.Commerce63.Commerce.oldDebt
#print axioms MA.Commerce63.Commerce.historicalShield
#print axioms MA.Commerce63.Commerce.consentBands
#print axioms MA.Commerce63.Commerce.cureGap
#print axioms MA.Commerce63.Commerce.suffix
#print axioms MA.Commerce63.Commerce.substituteFunds
#print axioms MA.Commerce63.Commerce.twoHats
#print axioms MA.Commerce63.Commerce.specificProfit
#print axioms MA.Commerce63.Commerce.economicOnly
#print axioms MA.Commerce63.Commerce.redemption
#print axioms MA.Commerce63.Commerce.buyerPetition
#print axioms MA.Commerce63.Commerce.closingWindow
#print axioms MA.Commerce63.Commerce.contributionNotice
#print axioms MA.Commerce63.Commerce.newspaper
#print axioms MA.Commerce63.Commerce.novation
#print axioms MA.Commerce63.Commerce.goodwill
#print axioms MA.Commerce63.Commerce.rescission
#print axioms MA.Commerce63.Commerce.insolvency
#print axioms MA.Commerce63.Commerce.continuation
#print axioms MA.Commerce63.Commerce.priorName
#print axioms MA.Commerce63.Commerce.selectiveCitation
#print axioms MA.Commerce63.Commerce.dualClass
#print axioms MA.Commerce63.Commerce.notCapped
#print axioms MA.Commerce63.Commerce.investorVote
#print axioms MA.Commerce63.Commerce.mistakenInvestor
#print axioms MA.Commerce63.Commerce.reservation
#print axioms MA.Commerce63.Commerce.laterEntry
#print axioms MA.Commerce63.Commerce.missingSignature
#print axioms MA.Commerce63.Commerce.filingCopies
#print axioms MA.Commerce63.Commerce.twoStatements
#print axioms MA.Commerce63.Commerce.cancellation
#print axioms MA.Commerce63.Commerce.agencyGap
#print axioms MA.Commerce63.Commerce.archivedReturns
#print axioms MA.Commerce63.Commerce.additional
#print axioms MA.Commerce63.Commerce.receivership
#print axioms MA.Commerce63.Commerce.cashCall
#print axioms MA.Commerce63.Commerce.relianceWindow
#print axioms MA.Commerce63.Commerce.promisedWeight
#print axioms MA.Commerce63.Commerce.distributionCap
#print axioms MA.Commerce63.Commerce.exits
#print axioms MA.Commerce63.Commerce.inKind
#print axioms MA.Commerce63.Commerce.restitution
#print axioms MA.Commerce63.Commerce.groupConsent
#print axioms MA.Commerce63.Commerce.chargedShare
#print axioms MA.Commerce63.Commerce.estateGrant
#print axioms MA.Commerce63.Commerce.survive
#print axioms MA.Commerce63.Commerce.orderAndWind
#print axioms MA.Commerce63.Commerce.distributionPriority
#print axioms MA.Commerce63.Commerce.registerLate
#print axioms MA.Commerce63.Commerce.alternateName
#print axioms MA.Commerce63.Commerce.statutoryAttorney
#print axioms MA.Commerce63.Commerce.signingDifference
#print axioms MA.Commerce63.Commerce.derivativeCase
#print axioms MA.Commerce63.Commerce.remit
#print axioms MA.Commerce63.Commerce.allocation
#print axioms MA.Commerce63.Commerce.publicInterest
#print axioms MA.Commerce63.Commerce.negativeCure
#print axioms MA.Commerce63.Commerce.reinstatement
#print axioms MA.Commerce63.Commerce.reportModes
#print axioms MA.Commerce63.Commerce.lienNeutral
#print axioms MA.Commerce63.Commerce.solventPartners
#print axioms MA.Commerce63.Commerce.foreclosure
#print axioms MA.Commerce63.Commerce.recoveryCap
#print axioms MA.Commerce63.Commerce.discover
#print axioms MA.Commerce63.Commerce.unperfected
#print axioms MA.Commerce63.Commerce.savedCure
#print axioms MA.Commerce63.Commerce.charterElection
#print axioms MA.Commerce63.Commerce.mixedCapital
#print axioms MA.Commerce63.Commerce.recognized
#print axioms MA.Commerce63.Commerce.officerScienter
#print axioms MA.Commerce63.Commerce.subscriberNote
#print axioms MA.Commerce63.Commerce.lateIssue
#print axioms MA.Commerce63.Commerce.paymentDemand
#print axioms MA.Commerce63.Commerce.proceeds
#print axioms MA.Commerce63.Commerce.annualElection
#print axioms MA.Commerce63.Commerce.employeeSeat
#print axioms MA.Commerce63.Commerce.annualChanges
#print axioms MA.Commerce63.Commerce.delegated
#print axioms MA.Commerce63.Commerce.outOfState
#print axioms MA.Commerce63.Commerce.eligibleBase
#print axioms MA.Commerce63.Commerce.proxyQuorum
#print axioms MA.Commerce63.Commerce.replacement
#print axioms MA.Commerce63.Commerce.utilityShares
#print axioms MA.Commerce63.Commerce.shareholderLimit
#print axioms MA.Commerce63.Commerce.recordedDissent
#print axioms MA.Commerce63.Commerce.creditorDemand
#print axioms MA.Commerce63.Commerce.creditorSuit
#print axioms MA.Commerce63.Commerce.nameVote
#print axioms MA.Commerce63.Commerce.splitPar
#print axioms MA.Commerce63.Commerce.converted
#print axioms MA.Commerce63.Commerce.amendingFee
#print axioms MA.Commerce63.Commerce.dissentClock
#print axioms MA.Commerce63.Commerce.mergerRoutes
#print axioms MA.Commerce63.Commerce.mergerRegistry
#print axioms MA.Commerce63.Commerce.reportRange
#print axioms MA.Commerce63.Commerce.overdueReport
#print axioms MA.Commerce63.Commerce.receivers
#print axioms MA.Commerce63.Commerce.charterCarve
#print axioms MA.Commerce63.Commerce.charityMerger
#print axioms MA.Commerce63.Commerce.splitClose
#print axioms MA.Commerce63.Commerce.concurrentPetitions
#print axioms MA.Commerce63.Commerce.restoreRecord
#print axioms MA.Commerce63.Commerce.degreeFine
#print axioms MA.Commerce63.Commerce.horseGrounds
#print axioms MA.Commerce63.Commerce.floorNomination
#print axioms MA.Commerce63.Commerce.expel
#print axioms MA.Commerce63.Commerce.fineProtection
#print axioms MA.Commerce63.Commerce.separateVotes
#print axioms MA.Commerce63.Commerce.duesClock
#print axioms MA.Commerce63.Commerce.teacherRemit
#print axioms MA.Commerce63.Commerce.multipleRecipients
#print axioms MA.Commerce63.Commerce.politicalPayment
#print axioms MA.Commerce63.Commerce.payrollBudget
#print axioms MA.Commerce63.Commerce.milkBoard
#print axioms MA.Commerce63.Commerce.milkOffer
#print axioms MA.Commerce63.Commerce.danceRules
#print axioms MA.Commerce63.Commerce.earlierStanding
#print axioms MA.Commerce63.Commerce.noticeCity
#print axioms MA.Commerce63.Commerce.correctionDates
#print axioms MA.Commerce63.Commerce.counseling
#print axioms MA.Commerce63.Commerce.expressPowers
#print axioms MA.Commerce63.Commerce.officerForm
#print axioms MA.Commerce63.Commerce.relianceDefense
#print axioms MA.Commerce63.Commerce.commonVote
#print axioms MA.Commerce63.Commerce.charterFallback
#print axioms MA.Commerce63.Commerce.stackedNotice
#print axioms MA.Commerce63.Commerce.defectiveInformation
#print axioms MA.Commerce63.Commerce.courtSignature
#print axioms MA.Commerce63.Commerce.feeGap
#print axioms MA.Commerce63.Commerce.donorLanguage
#print axioms MA.Commerce63.Commerce.annualReview
#print axioms MA.Commerce63.Commerce.economicLease
#print axioms MA.Commerce63.Commerce.articleGate
#print axioms MA.Commerce63.Commerce.subordinated
#print axioms MA.Commerce63.Commerce.lienNotice
#print axioms MA.Commerce63.Commerce.insecure
#print axioms MA.Commerce63.Commerce.terminationDelivery
#print axioms MA.Commerce63.Commerce.accommodation
#print axioms MA.Commerce63.Commerce.situsRetention
#print axioms MA.Commerce63.Commerce.badCheck
#print axioms MA.Commerce63.Commerce.partialRelease
#print axioms MA.Commerce63.Commerce.underProtest
#print axioms MA.Commerce63.Commerce.severable
#print axioms MA.Commerce63.Commerce.parolRules
#print axioms MA.Commerce63.Commerce.assurances
#print axioms MA.Commerce63.Commerce.missingPrice
#print axioms MA.Commerce63.Commerce.ancillary
#print axioms MA.Commerce63.Commerce.barter
#print axioms MA.Commerce63.Commerce.requirements
#print axioms MA.Commerce63.Commerce.lotPayment
#print axioms MA.Commerce63.Commerce.particularFitness
#print axioms MA.Commerce63.Commerce.fraudRemedy
#print axioms MA.Commerce63.Commerce.beginningPerformance
#print axioms MA.Commerce63.Commerce.leaseChange
#print axioms MA.Commerce63.Commerce.presumption
#print axioms MA.Commerce63.Commerce.inspectionReport
#print axioms MA.Commerce63.Commerce.digitalBoundary
#print axioms MA.Commerce63.Commerce.delegationRestriction
#print axioms MA.Commerce63.Commerce.voyageSplit
#print axioms MA.Commerce63.Commerce.reservationRisk
#print axioms MA.Commerce63.Commerce.seaPapers
#print axioms MA.Commerce63.Commerce.landedWeight
#print axioms MA.Commerce63.Commerce.shipTackle
#print axioms MA.Commerce63.Commerce.noArrival
#print axioms MA.Commerce63.Commerce.creditPause
#print axioms MA.Commerce63.Commerce.trialGoods
#print axioms MA.Commerce63.Commerce.lotWithdrawal
#print axioms MA.Commerce63.Commerce.baileeInterval
#print axioms MA.Commerce63.Commerce.shipmentDefect
#print axioms MA.Commerce63.Commerce.shipperExtent
#print axioms MA.Commerce63.Commerce.curePending
#print axioms MA.Commerce63.Commerce.checkDishonor
#print axioms MA.Commerce63.Commerce.prepay
#print axioms MA.Commerce63.Commerce.draftBoundary
#print axioms MA.Commerce63.Commerce.auctionAgent
#print axioms MA.Commerce63.Commerce.localPermit
#print axioms MA.Commerce63.Commerce.newLicense
#print axioms MA.Commerce63.Commerce.auctionList
#print axioms MA.Commerce63.Commerce.caller
#print axioms MA.Commerce63.Commerce.intactGlass
#print axioms MA.Commerce63.Commerce.glassVan
#print axioms MA.Commerce63.Commerce.adhesiveLog
#print axioms MA.Commerce63.Commerce.glassDenial
#print axioms MA.Commerce63.Commerce.bondClock
#print axioms MA.Commerce63.Commerce.shopDisclosure
#print axioms MA.Commerce63.Commerce.factorBasis
#print axioms MA.Commerce63.Commerce.factorTender
#print axioms MA.Commerce63.Commerce.calendarCommission
#print axioms MA.Commerce63.Commerce.fourthMultiple
#print axioms MA.Commerce63.Commerce.writtenRecord
#print axioms MA.Commerce63.Commerce.olderAgreement
#print axioms MA.Commerce63.Commerce.galleryResale
#print axioms MA.Commerce63.Commerce.galleryWindow
#print axioms MA.Commerce63.Commerce.galleryTreble
#print axioms MA.Commerce63.Commerce.galleryForfeit
#print axioms MA.Commerce63.Commerce.fiftiethShow
#print axioms MA.Commerce63.Commerce.briefBooth
#print axioms MA.Commerce63.Commerce.vendorReserve
#print axioms MA.Commerce63.Commerce.priorityFive
#print axioms MA.Commerce63.Commerce.feeDemand
#print axioms MA.Commerce63.Commerce.registrationFile
#print axioms MA.Commerce63.Commerce.closeoutAd
#print axioms MA.Commerce63.Commerce.charitableSales
#print axioms MA.Commerce63.Commerce.frozenDairy
#print axioms MA.Commerce63.Commerce.foodAndJewelry
#print axioms MA.Commerce63.Commerce.permitOffice
#print axioms MA.Commerce63.Commerce.supplierNotice
#print axioms MA.Commerce63.Commerce.blindLicense
#print axioms MA.Commerce63.Commerce.wornLicense
#print axioms MA.Commerce63.Commerce.peddlerAuction
#print axioms MA.Commerce63.Commerce.conviction
#print axioms MA.Commerce63.Commerce.doorSales
#print axioms MA.Commerce63.Commerce.officialSchedule
#print axioms MA.Commerce63.Commerce.boardingAttempt
#print axioms MA.Commerce63.Commerce.sailorsDebt
#print axioms MA.Commerce63.Commerce.sandMarks
#print axioms MA.Commerce63.Commerce.weighFees
#print axioms MA.Commerce63.Commerce.markingFines
#print axioms MA.Commerce63.Commerce.harborReport
#print axioms MA.Commerce63.Commerce.assistantRemoval
#print axioms MA.Commerce63.Commerce.timberPermit
#print axioms MA.Commerce63.Commerce.absentMaster
#print axioms MA.Commerce63.Commerce.removalPaths
#print axioms MA.Commerce63.Commerce.pilotDistrict
#print axioms MA.Commerce63.Commerce.pilotBond
#print axioms MA.Commerce63.Commerce.pilotDamages
#print axioms MA.Commerce63.Commerce.pilotSanction
#print axioms MA.Commerce63.Commerce.coastalPilot
#print axioms MA.Commerce63.Commerce.militaryCredit
#print axioms MA.Commerce63.Commerce.pilotForum
#print axioms MA.Commerce63.Commerce.requestedPilot
#print axioms MA.Commerce63.Commerce.quarterlyPilot
#print axioms MA.Commerce63.Commerce.bostonTable
#print axioms MA.Commerce63.Commerce.contractStore
#print axioms MA.Commerce63.Commerce.revokedKeeper
#print axioms MA.Commerce63.Commerce.insuranceWrit
#print axioms MA.Commerce63.Commerce.phantomReceipt
#print axioms MA.Commerce63.Commerce.receiptFlags
#print axioms MA.Commerce63.Commerce.warehouseTerms
#print axioms MA.Commerce63.Commerce.storageBoundary
#print axioms MA.Commerce63.Commerce.residentialUse
#print axioms MA.Commerce63.Commerce.mailFallback
#print axioms MA.Commerce63.Commerce.formProvider
#print axioms MA.Commerce63.Commerce.pledgeLimit
#print axioms MA.Commerce63.Commerce.insolvencyOfSurety
#print axioms MA.Commerce63.Commerce.officerTraining
#print axioms MA.Commerce63.Commerce.warehouseFault
#print axioms MA.Commerce63.Commerce.futureRoute
#print axioms MA.Commerce63.Commerce.thirdPartyTitle

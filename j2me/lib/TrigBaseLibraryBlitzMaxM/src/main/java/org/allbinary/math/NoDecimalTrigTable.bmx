' Generated Code Do Not Modify
' package org.allbinary.math
' juses MathUtil AngleFactory JInteger StringMaker CommonSeps PositionStrings Exception PreLogUtil Angle CommonLabels

Type NoDecimalTrigTable Extends JObject
    Field mathUtil_NoDecimalTrigTable_t:MathUtil
    Field noDecimalSin_NoDecimalTrigTable:Long[]
    Field noDecimalCos_NoDecimalTrigTable:Long[]
    Field noDecimalTan_NoDecimalTrigTable:Long[]
    Field SCALE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoDecimalTrigTable()
        Self.mathUtil_NoDecimalTrigTable_t = MathUtil_S.getInstance()
        Self.SCALE = 10000
    End Method
    

    Method jinit_NoDecimalTrigTable:NoDecimalTrigTable()
        Self.jfields_NoDecimalTrigTable()
        Local TOTAL_ANGLE:Int = AngleFactory_S.getInstance().TOTAL_ANGLE
        Local MAX_VALUE:Long = (Long(JInteger_S.jc().MAX_VALUE))
        Self.noDecimalSin_NoDecimalTrigTable = New Long[TOTAL_ANGLE]
        Self.noDecimalCos_NoDecimalTrigTable = New Long[TOTAL_ANGLE]
        Self.noDecimalTan_NoDecimalTrigTable = New Long[TOTAL_ANGLE + 1]
        Self.noDecimalSin_NoDecimalTrigTable[0] = 0:Long
        Self.noDecimalSin_NoDecimalTrigTable[1] = 174:Long
        Self.noDecimalSin_NoDecimalTrigTable[2] = 348:Long
        Self.noDecimalSin_NoDecimalTrigTable[3] = 523:Long
        Self.noDecimalSin_NoDecimalTrigTable[4] = 697:Long
        Self.noDecimalSin_NoDecimalTrigTable[5] = 871:Long
        Self.noDecimalSin_NoDecimalTrigTable[6] = 1045:Long
        Self.noDecimalSin_NoDecimalTrigTable[7] = 1218:Long
        Self.noDecimalSin_NoDecimalTrigTable[8] = 1391:Long
        Self.noDecimalSin_NoDecimalTrigTable[9] = 1564:Long
        Self.noDecimalSin_NoDecimalTrigTable[10] = 1736:Long
        Self.noDecimalSin_NoDecimalTrigTable[11] = 1908:Long
        Self.noDecimalSin_NoDecimalTrigTable[12] = 2079:Long
        Self.noDecimalSin_NoDecimalTrigTable[13] = 2249:Long
        Self.noDecimalSin_NoDecimalTrigTable[14] = 2419:Long
        Self.noDecimalSin_NoDecimalTrigTable[15] = 2588:Long
        Self.noDecimalSin_NoDecimalTrigTable[16] = 2756:Long
        Self.noDecimalSin_NoDecimalTrigTable[17] = 2923:Long
        Self.noDecimalSin_NoDecimalTrigTable[18] = 3090:Long
        Self.noDecimalSin_NoDecimalTrigTable[19] = 3255:Long
        Self.noDecimalSin_NoDecimalTrigTable[20] = 3420:Long
        Self.noDecimalSin_NoDecimalTrigTable[21] = 3583:Long
        Self.noDecimalSin_NoDecimalTrigTable[22] = 3746:Long
        Self.noDecimalSin_NoDecimalTrigTable[23] = 3907:Long
        Self.noDecimalSin_NoDecimalTrigTable[24] = 4067:Long
        Self.noDecimalSin_NoDecimalTrigTable[25] = 4226:Long
        Self.noDecimalSin_NoDecimalTrigTable[26] = 4383:Long
        Self.noDecimalSin_NoDecimalTrigTable[27] = 4539:Long
        Self.noDecimalSin_NoDecimalTrigTable[28] = 4694:Long
        Self.noDecimalSin_NoDecimalTrigTable[29] = 4848:Long
        Self.noDecimalSin_NoDecimalTrigTable[30] = 4999:Long
        Self.noDecimalSin_NoDecimalTrigTable[31] = 5150:Long
        Self.noDecimalSin_NoDecimalTrigTable[32] = 5299:Long
        Self.noDecimalSin_NoDecimalTrigTable[33] = 5446:Long
        Self.noDecimalSin_NoDecimalTrigTable[34] = 5591:Long
        Self.noDecimalSin_NoDecimalTrigTable[35] = 5735:Long
        Self.noDecimalSin_NoDecimalTrigTable[36] = 5877:Long
        Self.noDecimalSin_NoDecimalTrigTable[37] = 6018:Long
        Self.noDecimalSin_NoDecimalTrigTable[38] = 6156:Long
        Self.noDecimalSin_NoDecimalTrigTable[39] = 6293:Long
        Self.noDecimalSin_NoDecimalTrigTable[40] = 6427:Long
        Self.noDecimalSin_NoDecimalTrigTable[41] = 6560:Long
        Self.noDecimalSin_NoDecimalTrigTable[42] = 6691:Long
        Self.noDecimalSin_NoDecimalTrigTable[43] = 6819:Long
        Self.noDecimalSin_NoDecimalTrigTable[44] = 6946:Long
        Self.noDecimalSin_NoDecimalTrigTable[45] = 7071:Long
        Self.noDecimalSin_NoDecimalTrigTable[46] = 7193:Long
        Self.noDecimalSin_NoDecimalTrigTable[47] = 7313:Long
        Self.noDecimalSin_NoDecimalTrigTable[48] = 7431:Long
        Self.noDecimalSin_NoDecimalTrigTable[49] = 7547:Long
        Self.noDecimalSin_NoDecimalTrigTable[50] = 7660:Long
        Self.noDecimalSin_NoDecimalTrigTable[51] = 7771:Long
        Self.noDecimalSin_NoDecimalTrigTable[52] = 7880:Long
        Self.noDecimalSin_NoDecimalTrigTable[53] = 7986:Long
        Self.noDecimalSin_NoDecimalTrigTable[54] = 8090:Long
        Self.noDecimalSin_NoDecimalTrigTable[55] = 8191:Long
        Self.noDecimalSin_NoDecimalTrigTable[56] = 8290:Long
        Self.noDecimalSin_NoDecimalTrigTable[57] = 8386:Long
        Self.noDecimalSin_NoDecimalTrigTable[58] = 8480:Long
        Self.noDecimalSin_NoDecimalTrigTable[59] = 8571:Long
        Self.noDecimalSin_NoDecimalTrigTable[60] = 8660:Long
        Self.noDecimalSin_NoDecimalTrigTable[61] = 8746:Long
        Self.noDecimalSin_NoDecimalTrigTable[62] = 8829:Long
        Self.noDecimalSin_NoDecimalTrigTable[63] = 8910:Long
        Self.noDecimalSin_NoDecimalTrigTable[64] = 8987:Long
        Self.noDecimalSin_NoDecimalTrigTable[65] = 9063:Long
        Self.noDecimalSin_NoDecimalTrigTable[66] = 9135:Long
        Self.noDecimalSin_NoDecimalTrigTable[67] = 9205:Long
        Self.noDecimalSin_NoDecimalTrigTable[68] = 9271:Long
        Self.noDecimalSin_NoDecimalTrigTable[69] = 9335:Long
        Self.noDecimalSin_NoDecimalTrigTable[70] = 9396:Long
        Self.noDecimalSin_NoDecimalTrigTable[71] = 9455:Long
        Self.noDecimalSin_NoDecimalTrigTable[72] = 9510:Long
        Self.noDecimalSin_NoDecimalTrigTable[73] = 9563:Long
        Self.noDecimalSin_NoDecimalTrigTable[74] = 9612:Long
        Self.noDecimalSin_NoDecimalTrigTable[75] = 9659:Long
        Self.noDecimalSin_NoDecimalTrigTable[76] = 9702:Long
        Self.noDecimalSin_NoDecimalTrigTable[77] = 9743:Long
        Self.noDecimalSin_NoDecimalTrigTable[78] = 9781:Long
        Self.noDecimalSin_NoDecimalTrigTable[79] = 9816:Long
        Self.noDecimalSin_NoDecimalTrigTable[80] = 9848:Long
        Self.noDecimalSin_NoDecimalTrigTable[81] = 9876:Long
        Self.noDecimalSin_NoDecimalTrigTable[82] = 9902:Long
        Self.noDecimalSin_NoDecimalTrigTable[83] = 9925:Long
        Self.noDecimalSin_NoDecimalTrigTable[84] = 9945:Long
        Self.noDecimalSin_NoDecimalTrigTable[85] = 9961:Long
        Self.noDecimalSin_NoDecimalTrigTable[86] = 9975:Long
        Self.noDecimalSin_NoDecimalTrigTable[87] = 9986:Long
        Self.noDecimalSin_NoDecimalTrigTable[88] = 9993:Long
        Self.noDecimalSin_NoDecimalTrigTable[89] = 9998:Long
        Self.noDecimalSin_NoDecimalTrigTable[90] = 10000:Long
        Self.noDecimalSin_NoDecimalTrigTable[91] = 9998:Long
        Self.noDecimalSin_NoDecimalTrigTable[92] = 9993:Long
        Self.noDecimalSin_NoDecimalTrigTable[93] = 9986:Long
        Self.noDecimalSin_NoDecimalTrigTable[94] = 9975:Long
        Self.noDecimalSin_NoDecimalTrigTable[95] = 9961:Long
        Self.noDecimalSin_NoDecimalTrigTable[96] = 9945:Long
        Self.noDecimalSin_NoDecimalTrigTable[97] = 9925:Long
        Self.noDecimalSin_NoDecimalTrigTable[98] = 9902:Long
        Self.noDecimalSin_NoDecimalTrigTable[99] = 9876:Long
        Self.noDecimalSin_NoDecimalTrigTable[100] = 9848:Long
        Self.noDecimalSin_NoDecimalTrigTable[101] = 9816:Long
        Self.noDecimalSin_NoDecimalTrigTable[102] = 9781:Long
        Self.noDecimalSin_NoDecimalTrigTable[103] = 9743:Long
        Self.noDecimalSin_NoDecimalTrigTable[104] = 9702:Long
        Self.noDecimalSin_NoDecimalTrigTable[105] = 9659:Long
        Self.noDecimalSin_NoDecimalTrigTable[106] = 9612:Long
        Self.noDecimalSin_NoDecimalTrigTable[107] = 9563:Long
        Self.noDecimalSin_NoDecimalTrigTable[108] = 9510:Long
        Self.noDecimalSin_NoDecimalTrigTable[109] = 9455:Long
        Self.noDecimalSin_NoDecimalTrigTable[110] = 9396:Long
        Self.noDecimalSin_NoDecimalTrigTable[111] = 9335:Long
        Self.noDecimalSin_NoDecimalTrigTable[112] = 9271:Long
        Self.noDecimalSin_NoDecimalTrigTable[113] = 9205:Long
        Self.noDecimalSin_NoDecimalTrigTable[114] = 9135:Long
        Self.noDecimalSin_NoDecimalTrigTable[115] = 9063:Long
        Self.noDecimalSin_NoDecimalTrigTable[116] = 8987:Long
        Self.noDecimalSin_NoDecimalTrigTable[117] = 8910:Long
        Self.noDecimalSin_NoDecimalTrigTable[118] = 8829:Long
        Self.noDecimalSin_NoDecimalTrigTable[119] = 8746:Long
        Self.noDecimalSin_NoDecimalTrigTable[120] = 8660:Long
        Self.noDecimalSin_NoDecimalTrigTable[121] = 8571:Long
        Self.noDecimalSin_NoDecimalTrigTable[122] = 8480:Long
        Self.noDecimalSin_NoDecimalTrigTable[123] = 8386:Long
        Self.noDecimalSin_NoDecimalTrigTable[124] = 8290:Long
        Self.noDecimalSin_NoDecimalTrigTable[125] = 8191:Long
        Self.noDecimalSin_NoDecimalTrigTable[126] = 8090:Long
        Self.noDecimalSin_NoDecimalTrigTable[127] = 7986:Long
        Self.noDecimalSin_NoDecimalTrigTable[128] = 7880:Long
        Self.noDecimalSin_NoDecimalTrigTable[129] = 7771:Long
        Self.noDecimalSin_NoDecimalTrigTable[130] = 7660:Long
        Self.noDecimalSin_NoDecimalTrigTable[131] = 7547:Long
        Self.noDecimalSin_NoDecimalTrigTable[132] = 7431:Long
        Self.noDecimalSin_NoDecimalTrigTable[133] = 7313:Long
        Self.noDecimalSin_NoDecimalTrigTable[134] = 7193:Long
        Self.noDecimalSin_NoDecimalTrigTable[135] = 7071:Long
        Self.noDecimalSin_NoDecimalTrigTable[136] = 6946:Long
        Self.noDecimalSin_NoDecimalTrigTable[137] = 6819:Long
        Self.noDecimalSin_NoDecimalTrigTable[138] = 6691:Long
        Self.noDecimalSin_NoDecimalTrigTable[139] = 6560:Long
        Self.noDecimalSin_NoDecimalTrigTable[140] = 6427:Long
        Self.noDecimalSin_NoDecimalTrigTable[141] = 6293:Long
        Self.noDecimalSin_NoDecimalTrigTable[142] = 6156:Long
        Self.noDecimalSin_NoDecimalTrigTable[143] = 6018:Long
        Self.noDecimalSin_NoDecimalTrigTable[144] = 5877:Long
        Self.noDecimalSin_NoDecimalTrigTable[145] = 5735:Long
        Self.noDecimalSin_NoDecimalTrigTable[146] = 5591:Long
        Self.noDecimalSin_NoDecimalTrigTable[147] = 5446:Long
        Self.noDecimalSin_NoDecimalTrigTable[148] = 5299:Long
        Self.noDecimalSin_NoDecimalTrigTable[149] = 5150:Long
        Self.noDecimalSin_NoDecimalTrigTable[150] = 4999:Long
        Self.noDecimalSin_NoDecimalTrigTable[151] = 4848:Long
        Self.noDecimalSin_NoDecimalTrigTable[152] = 4694:Long
        Self.noDecimalSin_NoDecimalTrigTable[153] = 4539:Long
        Self.noDecimalSin_NoDecimalTrigTable[154] = 4383:Long
        Self.noDecimalSin_NoDecimalTrigTable[155] = 4226:Long
        Self.noDecimalSin_NoDecimalTrigTable[156] = 4067:Long
        Self.noDecimalSin_NoDecimalTrigTable[157] = 3907:Long
        Self.noDecimalSin_NoDecimalTrigTable[158] = 3746:Long
        Self.noDecimalSin_NoDecimalTrigTable[159] = 3583:Long
        Self.noDecimalSin_NoDecimalTrigTable[160] = 3420:Long
        Self.noDecimalSin_NoDecimalTrigTable[161] = 3255:Long
        Self.noDecimalSin_NoDecimalTrigTable[162] = 3090:Long
        Self.noDecimalSin_NoDecimalTrigTable[163] = 2923:Long
        Self.noDecimalSin_NoDecimalTrigTable[164] = 2756:Long
        Self.noDecimalSin_NoDecimalTrigTable[165] = 2588:Long
        Self.noDecimalSin_NoDecimalTrigTable[166] = 2419:Long
        Self.noDecimalSin_NoDecimalTrigTable[167] = 2249:Long
        Self.noDecimalSin_NoDecimalTrigTable[168] = 2079:Long
        Self.noDecimalSin_NoDecimalTrigTable[169] = 1908:Long
        Self.noDecimalSin_NoDecimalTrigTable[170] = 1736:Long
        Self.noDecimalSin_NoDecimalTrigTable[171] = 1564:Long
        Self.noDecimalSin_NoDecimalTrigTable[172] = 1391:Long
        Self.noDecimalSin_NoDecimalTrigTable[173] = 1218:Long
        Self.noDecimalSin_NoDecimalTrigTable[174] = 1045:Long
        Self.noDecimalSin_NoDecimalTrigTable[175] = 871:Long
        Self.noDecimalSin_NoDecimalTrigTable[176] = 697:Long
        Self.noDecimalSin_NoDecimalTrigTable[177] = 523:Long
        Self.noDecimalSin_NoDecimalTrigTable[178] = 348:Long
        Self.noDecimalSin_NoDecimalTrigTable[179] = 174:Long
        Self.noDecimalSin_NoDecimalTrigTable[180] = 0:Long
        Self.noDecimalSin_NoDecimalTrigTable[181] = Long(-174)
        Self.noDecimalSin_NoDecimalTrigTable[182] = Long(-348)
        Self.noDecimalSin_NoDecimalTrigTable[183] = Long(-523)
        Self.noDecimalSin_NoDecimalTrigTable[184] = Long(-697)
        Self.noDecimalSin_NoDecimalTrigTable[185] = Long(-871)
        Self.noDecimalSin_NoDecimalTrigTable[186] = Long(-1045)
        Self.noDecimalSin_NoDecimalTrigTable[187] = Long(-1218)
        Self.noDecimalSin_NoDecimalTrigTable[188] = Long(-1391)
        Self.noDecimalSin_NoDecimalTrigTable[189] = Long(-1564)
        Self.noDecimalSin_NoDecimalTrigTable[190] = Long(-1736)
        Self.noDecimalSin_NoDecimalTrigTable[191] = Long(-1908)
        Self.noDecimalSin_NoDecimalTrigTable[192] = Long(-2079)
        Self.noDecimalSin_NoDecimalTrigTable[193] = Long(-2249)
        Self.noDecimalSin_NoDecimalTrigTable[194] = Long(-2419)
        Self.noDecimalSin_NoDecimalTrigTable[195] = Long(-2588)
        Self.noDecimalSin_NoDecimalTrigTable[196] = Long(-2756)
        Self.noDecimalSin_NoDecimalTrigTable[197] = Long(-2923)
        Self.noDecimalSin_NoDecimalTrigTable[198] = Long(-3090)
        Self.noDecimalSin_NoDecimalTrigTable[199] = Long(-3255)
        Self.noDecimalSin_NoDecimalTrigTable[200] = Long(-3420)
        Self.noDecimalSin_NoDecimalTrigTable[201] = Long(-3583)
        Self.noDecimalSin_NoDecimalTrigTable[202] = Long(-3746)
        Self.noDecimalSin_NoDecimalTrigTable[203] = Long(-3907)
        Self.noDecimalSin_NoDecimalTrigTable[204] = Long(-4067)
        Self.noDecimalSin_NoDecimalTrigTable[205] = Long(-4226)
        Self.noDecimalSin_NoDecimalTrigTable[206] = Long(-4383)
        Self.noDecimalSin_NoDecimalTrigTable[207] = Long(-4539)
        Self.noDecimalSin_NoDecimalTrigTable[208] = Long(-4694)
        Self.noDecimalSin_NoDecimalTrigTable[209] = Long(-4848)
        Self.noDecimalSin_NoDecimalTrigTable[210] = Long(-5000)
        Self.noDecimalSin_NoDecimalTrigTable[211] = Long(-5150)
        Self.noDecimalSin_NoDecimalTrigTable[212] = Long(-5299)
        Self.noDecimalSin_NoDecimalTrigTable[213] = Long(-5446)
        Self.noDecimalSin_NoDecimalTrigTable[214] = Long(-5591)
        Self.noDecimalSin_NoDecimalTrigTable[215] = Long(-5735)
        Self.noDecimalSin_NoDecimalTrigTable[216] = Long(-5877)
        Self.noDecimalSin_NoDecimalTrigTable[217] = Long(-6018)
        Self.noDecimalSin_NoDecimalTrigTable[218] = Long(-6156)
        Self.noDecimalSin_NoDecimalTrigTable[219] = Long(-6293)
        Self.noDecimalSin_NoDecimalTrigTable[220] = Long(-6427)
        Self.noDecimalSin_NoDecimalTrigTable[221] = Long(-6560)
        Self.noDecimalSin_NoDecimalTrigTable[222] = Long(-6691)
        Self.noDecimalSin_NoDecimalTrigTable[223] = Long(-6819)
        Self.noDecimalSin_NoDecimalTrigTable[224] = Long(-6946)
        Self.noDecimalSin_NoDecimalTrigTable[225] = Long(-7071)
        Self.noDecimalSin_NoDecimalTrigTable[226] = Long(-7193)
        Self.noDecimalSin_NoDecimalTrigTable[227] = Long(-7313)
        Self.noDecimalSin_NoDecimalTrigTable[228] = Long(-7431)
        Self.noDecimalSin_NoDecimalTrigTable[229] = Long(-7547)
        Self.noDecimalSin_NoDecimalTrigTable[230] = Long(-7660)
        Self.noDecimalSin_NoDecimalTrigTable[231] = Long(-7771)
        Self.noDecimalSin_NoDecimalTrigTable[232] = Long(-7880)
        Self.noDecimalSin_NoDecimalTrigTable[233] = Long(-7986)
        Self.noDecimalSin_NoDecimalTrigTable[234] = Long(-8090)
        Self.noDecimalSin_NoDecimalTrigTable[235] = Long(-8191)
        Self.noDecimalSin_NoDecimalTrigTable[236] = Long(-8290)
        Self.noDecimalSin_NoDecimalTrigTable[237] = Long(-8386)
        Self.noDecimalSin_NoDecimalTrigTable[238] = Long(-8480)
        Self.noDecimalSin_NoDecimalTrigTable[239] = Long(-8571)
        Self.noDecimalSin_NoDecimalTrigTable[240] = Long(-8660)
        Self.noDecimalSin_NoDecimalTrigTable[241] = Long(-8746)
        Self.noDecimalSin_NoDecimalTrigTable[242] = Long(-8829)
        Self.noDecimalSin_NoDecimalTrigTable[243] = Long(-8910)
        Self.noDecimalSin_NoDecimalTrigTable[244] = Long(-8987)
        Self.noDecimalSin_NoDecimalTrigTable[245] = Long(-9063)
        Self.noDecimalSin_NoDecimalTrigTable[246] = Long(-9135)
        Self.noDecimalSin_NoDecimalTrigTable[247] = Long(-9205)
        Self.noDecimalSin_NoDecimalTrigTable[248] = Long(-9271)
        Self.noDecimalSin_NoDecimalTrigTable[249] = Long(-9335)
        Self.noDecimalSin_NoDecimalTrigTable[250] = Long(-9396)
        Self.noDecimalSin_NoDecimalTrigTable[251] = Long(-9455)
        Self.noDecimalSin_NoDecimalTrigTable[252] = Long(-9510)
        Self.noDecimalSin_NoDecimalTrigTable[253] = Long(-9563)
        Self.noDecimalSin_NoDecimalTrigTable[254] = Long(-9612)
        Self.noDecimalSin_NoDecimalTrigTable[255] = Long(-9659)
        Self.noDecimalSin_NoDecimalTrigTable[256] = Long(-9702)
        Self.noDecimalSin_NoDecimalTrigTable[257] = Long(-9743)
        Self.noDecimalSin_NoDecimalTrigTable[258] = Long(-9781)
        Self.noDecimalSin_NoDecimalTrigTable[259] = Long(-9816)
        Self.noDecimalSin_NoDecimalTrigTable[260] = Long(-9848)
        Self.noDecimalSin_NoDecimalTrigTable[261] = Long(-9876)
        Self.noDecimalSin_NoDecimalTrigTable[262] = Long(-9902)
        Self.noDecimalSin_NoDecimalTrigTable[263] = Long(-9925)
        Self.noDecimalSin_NoDecimalTrigTable[264] = Long(-9945)
        Self.noDecimalSin_NoDecimalTrigTable[265] = Long(-9961)
        Self.noDecimalSin_NoDecimalTrigTable[266] = Long(-9975)
        Self.noDecimalSin_NoDecimalTrigTable[267] = Long(-9986)
        Self.noDecimalSin_NoDecimalTrigTable[268] = Long(-9993)
        Self.noDecimalSin_NoDecimalTrigTable[269] = Long(-9998)
        Self.noDecimalSin_NoDecimalTrigTable[270] = Long(-10000)
        Self.noDecimalSin_NoDecimalTrigTable[271] = Long(-9998)
        Self.noDecimalSin_NoDecimalTrigTable[272] = Long(-9993)
        Self.noDecimalSin_NoDecimalTrigTable[273] = Long(-9986)
        Self.noDecimalSin_NoDecimalTrigTable[274] = Long(-9975)
        Self.noDecimalSin_NoDecimalTrigTable[275] = Long(-9961)
        Self.noDecimalSin_NoDecimalTrigTable[276] = Long(-9945)
        Self.noDecimalSin_NoDecimalTrigTable[277] = Long(-9925)
        Self.noDecimalSin_NoDecimalTrigTable[278] = Long(-9902)
        Self.noDecimalSin_NoDecimalTrigTable[279] = Long(-9876)
        Self.noDecimalSin_NoDecimalTrigTable[280] = Long(-9848)
        Self.noDecimalSin_NoDecimalTrigTable[281] = Long(-9816)
        Self.noDecimalSin_NoDecimalTrigTable[282] = Long(-9781)
        Self.noDecimalSin_NoDecimalTrigTable[283] = Long(-9743)
        Self.noDecimalSin_NoDecimalTrigTable[284] = Long(-9702)
        Self.noDecimalSin_NoDecimalTrigTable[285] = Long(-9659)
        Self.noDecimalSin_NoDecimalTrigTable[286] = Long(-9612)
        Self.noDecimalSin_NoDecimalTrigTable[287] = Long(-9563)
        Self.noDecimalSin_NoDecimalTrigTable[288] = Long(-9510)
        Self.noDecimalSin_NoDecimalTrigTable[289] = Long(-9455)
        Self.noDecimalSin_NoDecimalTrigTable[290] = Long(-9396)
        Self.noDecimalSin_NoDecimalTrigTable[291] = Long(-9335)
        Self.noDecimalSin_NoDecimalTrigTable[292] = Long(-9271)
        Self.noDecimalSin_NoDecimalTrigTable[293] = Long(-9205)
        Self.noDecimalSin_NoDecimalTrigTable[294] = Long(-9135)
        Self.noDecimalSin_NoDecimalTrigTable[295] = Long(-9063)
        Self.noDecimalSin_NoDecimalTrigTable[296] = Long(-8987)
        Self.noDecimalSin_NoDecimalTrigTable[297] = Long(-8910)
        Self.noDecimalSin_NoDecimalTrigTable[298] = Long(-8829)
        Self.noDecimalSin_NoDecimalTrigTable[299] = Long(-8746)
        Self.noDecimalSin_NoDecimalTrigTable[300] = Long(-8660)
        Self.noDecimalSin_NoDecimalTrigTable[301] = Long(-8571)
        Self.noDecimalSin_NoDecimalTrigTable[302] = Long(-8480)
        Self.noDecimalSin_NoDecimalTrigTable[303] = Long(-8386)
        Self.noDecimalSin_NoDecimalTrigTable[304] = Long(-8290)
        Self.noDecimalSin_NoDecimalTrigTable[305] = Long(-8191)
        Self.noDecimalSin_NoDecimalTrigTable[306] = Long(-8090)
        Self.noDecimalSin_NoDecimalTrigTable[307] = Long(-7986)
        Self.noDecimalSin_NoDecimalTrigTable[308] = Long(-7880)
        Self.noDecimalSin_NoDecimalTrigTable[309] = Long(-7771)
        Self.noDecimalSin_NoDecimalTrigTable[310] = Long(-7660)
        Self.noDecimalSin_NoDecimalTrigTable[311] = Long(-7547)
        Self.noDecimalSin_NoDecimalTrigTable[312] = Long(-7431)
        Self.noDecimalSin_NoDecimalTrigTable[313] = Long(-7313)
        Self.noDecimalSin_NoDecimalTrigTable[314] = Long(-7193)
        Self.noDecimalSin_NoDecimalTrigTable[315] = Long(-7071)
        Self.noDecimalSin_NoDecimalTrigTable[316] = Long(-6946)
        Self.noDecimalSin_NoDecimalTrigTable[317] = Long(-6819)
        Self.noDecimalSin_NoDecimalTrigTable[318] = Long(-6691)
        Self.noDecimalSin_NoDecimalTrigTable[319] = Long(-6560)
        Self.noDecimalSin_NoDecimalTrigTable[320] = Long(-6427)
        Self.noDecimalSin_NoDecimalTrigTable[321] = Long(-6293)
        Self.noDecimalSin_NoDecimalTrigTable[322] = Long(-6156)
        Self.noDecimalSin_NoDecimalTrigTable[323] = Long(-6018)
        Self.noDecimalSin_NoDecimalTrigTable[324] = Long(-5877)
        Self.noDecimalSin_NoDecimalTrigTable[325] = Long(-5735)
        Self.noDecimalSin_NoDecimalTrigTable[326] = Long(-5591)
        Self.noDecimalSin_NoDecimalTrigTable[327] = Long(-5446)
        Self.noDecimalSin_NoDecimalTrigTable[328] = Long(-5299)
        Self.noDecimalSin_NoDecimalTrigTable[329] = Long(-5150)
        Self.noDecimalSin_NoDecimalTrigTable[330] = Long(-5000)
        Self.noDecimalSin_NoDecimalTrigTable[331] = Long(-4848)
        Self.noDecimalSin_NoDecimalTrigTable[332] = Long(-4694)
        Self.noDecimalSin_NoDecimalTrigTable[333] = Long(-4539)
        Self.noDecimalSin_NoDecimalTrigTable[334] = Long(-4383)
        Self.noDecimalSin_NoDecimalTrigTable[335] = Long(-4226)
        Self.noDecimalSin_NoDecimalTrigTable[336] = Long(-4067)
        Self.noDecimalSin_NoDecimalTrigTable[337] = Long(-3907)
        Self.noDecimalSin_NoDecimalTrigTable[338] = Long(-3746)
        Self.noDecimalSin_NoDecimalTrigTable[339] = Long(-3583)
        Self.noDecimalSin_NoDecimalTrigTable[340] = Long(-3420)
        Self.noDecimalSin_NoDecimalTrigTable[341] = Long(-3255)
        Self.noDecimalSin_NoDecimalTrigTable[342] = Long(-3090)
        Self.noDecimalSin_NoDecimalTrigTable[343] = Long(-2923)
        Self.noDecimalSin_NoDecimalTrigTable[344] = Long(-2756)
        Self.noDecimalSin_NoDecimalTrigTable[345] = Long(-2588)
        Self.noDecimalSin_NoDecimalTrigTable[346] = Long(-2419)
        Self.noDecimalSin_NoDecimalTrigTable[347] = Long(-2249)
        Self.noDecimalSin_NoDecimalTrigTable[348] = Long(-2079)
        Self.noDecimalSin_NoDecimalTrigTable[349] = Long(-1908)
        Self.noDecimalSin_NoDecimalTrigTable[350] = Long(-1736)
        Self.noDecimalSin_NoDecimalTrigTable[351] = Long(-1564)
        Self.noDecimalSin_NoDecimalTrigTable[352] = Long(-1391)
        Self.noDecimalSin_NoDecimalTrigTable[353] = Long(-1218)
        Self.noDecimalSin_NoDecimalTrigTable[354] = Long(-1045)
        Self.noDecimalSin_NoDecimalTrigTable[355] = Long(-871)
        Self.noDecimalSin_NoDecimalTrigTable[356] = Long(-697)
        Self.noDecimalSin_NoDecimalTrigTable[357] = Long(-523)
        Self.noDecimalSin_NoDecimalTrigTable[358] = Long(-348)
        Self.noDecimalSin_NoDecimalTrigTable[359] = Long(-174)
        Self.noDecimalCos_NoDecimalTrigTable[0] = 10000:Long
        Self.noDecimalCos_NoDecimalTrigTable[1] = 9998:Long
        Self.noDecimalCos_NoDecimalTrigTable[2] = 9993:Long
        Self.noDecimalCos_NoDecimalTrigTable[3] = 9986:Long
        Self.noDecimalCos_NoDecimalTrigTable[4] = 9975:Long
        Self.noDecimalCos_NoDecimalTrigTable[5] = 9961:Long
        Self.noDecimalCos_NoDecimalTrigTable[6] = 9945:Long
        Self.noDecimalCos_NoDecimalTrigTable[7] = 9925:Long
        Self.noDecimalCos_NoDecimalTrigTable[8] = 9902:Long
        Self.noDecimalCos_NoDecimalTrigTable[9] = 9876:Long
        Self.noDecimalCos_NoDecimalTrigTable[10] = 9848:Long
        Self.noDecimalCos_NoDecimalTrigTable[11] = 9816:Long
        Self.noDecimalCos_NoDecimalTrigTable[12] = 9781:Long
        Self.noDecimalCos_NoDecimalTrigTable[13] = 9743:Long
        Self.noDecimalCos_NoDecimalTrigTable[14] = 9702:Long
        Self.noDecimalCos_NoDecimalTrigTable[15] = 9659:Long
        Self.noDecimalCos_NoDecimalTrigTable[16] = 9612:Long
        Self.noDecimalCos_NoDecimalTrigTable[17] = 9563:Long
        Self.noDecimalCos_NoDecimalTrigTable[18] = 9510:Long
        Self.noDecimalCos_NoDecimalTrigTable[19] = 9455:Long
        Self.noDecimalCos_NoDecimalTrigTable[20] = 9396:Long
        Self.noDecimalCos_NoDecimalTrigTable[21] = 9335:Long
        Self.noDecimalCos_NoDecimalTrigTable[22] = 9271:Long
        Self.noDecimalCos_NoDecimalTrigTable[23] = 9205:Long
        Self.noDecimalCos_NoDecimalTrigTable[24] = 9135:Long
        Self.noDecimalCos_NoDecimalTrigTable[25] = 9063:Long
        Self.noDecimalCos_NoDecimalTrigTable[26] = 8987:Long
        Self.noDecimalCos_NoDecimalTrigTable[27] = 8910:Long
        Self.noDecimalCos_NoDecimalTrigTable[28] = 8829:Long
        Self.noDecimalCos_NoDecimalTrigTable[29] = 8746:Long
        Self.noDecimalCos_NoDecimalTrigTable[30] = 8660:Long
        Self.noDecimalCos_NoDecimalTrigTable[31] = 8571:Long
        Self.noDecimalCos_NoDecimalTrigTable[32] = 8480:Long
        Self.noDecimalCos_NoDecimalTrigTable[33] = 8386:Long
        Self.noDecimalCos_NoDecimalTrigTable[34] = 8290:Long
        Self.noDecimalCos_NoDecimalTrigTable[35] = 8191:Long
        Self.noDecimalCos_NoDecimalTrigTable[36] = 8090:Long
        Self.noDecimalCos_NoDecimalTrigTable[37] = 7986:Long
        Self.noDecimalCos_NoDecimalTrigTable[38] = 7880:Long
        Self.noDecimalCos_NoDecimalTrigTable[39] = 7771:Long
        Self.noDecimalCos_NoDecimalTrigTable[40] = 7660:Long
        Self.noDecimalCos_NoDecimalTrigTable[41] = 7547:Long
        Self.noDecimalCos_NoDecimalTrigTable[42] = 7431:Long
        Self.noDecimalCos_NoDecimalTrigTable[43] = 7313:Long
        Self.noDecimalCos_NoDecimalTrigTable[44] = 7193:Long
        Self.noDecimalCos_NoDecimalTrigTable[45] = 7071:Long
        Self.noDecimalCos_NoDecimalTrigTable[46] = 6946:Long
        Self.noDecimalCos_NoDecimalTrigTable[47] = 6819:Long
        Self.noDecimalCos_NoDecimalTrigTable[48] = 6691:Long
        Self.noDecimalCos_NoDecimalTrigTable[49] = 6560:Long
        Self.noDecimalCos_NoDecimalTrigTable[50] = 6427:Long
        Self.noDecimalCos_NoDecimalTrigTable[51] = 6293:Long
        Self.noDecimalCos_NoDecimalTrigTable[52] = 6156:Long
        Self.noDecimalCos_NoDecimalTrigTable[53] = 6018:Long
        Self.noDecimalCos_NoDecimalTrigTable[54] = 5877:Long
        Self.noDecimalCos_NoDecimalTrigTable[55] = 5735:Long
        Self.noDecimalCos_NoDecimalTrigTable[56] = 5591:Long
        Self.noDecimalCos_NoDecimalTrigTable[57] = 5446:Long
        Self.noDecimalCos_NoDecimalTrigTable[58] = 5299:Long
        Self.noDecimalCos_NoDecimalTrigTable[59] = 5150:Long
        Self.noDecimalCos_NoDecimalTrigTable[60] = 5000:Long
        Self.noDecimalCos_NoDecimalTrigTable[61] = 4848:Long
        Self.noDecimalCos_NoDecimalTrigTable[62] = 4694:Long
        Self.noDecimalCos_NoDecimalTrigTable[63] = 4539:Long
        Self.noDecimalCos_NoDecimalTrigTable[64] = 4383:Long
        Self.noDecimalCos_NoDecimalTrigTable[65] = 4226:Long
        Self.noDecimalCos_NoDecimalTrigTable[66] = 4067:Long
        Self.noDecimalCos_NoDecimalTrigTable[67] = 3907:Long
        Self.noDecimalCos_NoDecimalTrigTable[68] = 3746:Long
        Self.noDecimalCos_NoDecimalTrigTable[69] = 3583:Long
        Self.noDecimalCos_NoDecimalTrigTable[70] = 3420:Long
        Self.noDecimalCos_NoDecimalTrigTable[71] = 3255:Long
        Self.noDecimalCos_NoDecimalTrigTable[72] = 3090:Long
        Self.noDecimalCos_NoDecimalTrigTable[73] = 2923:Long
        Self.noDecimalCos_NoDecimalTrigTable[74] = 2756:Long
        Self.noDecimalCos_NoDecimalTrigTable[75] = 2588:Long
        Self.noDecimalCos_NoDecimalTrigTable[76] = 2419:Long
        Self.noDecimalCos_NoDecimalTrigTable[77] = 2249:Long
        Self.noDecimalCos_NoDecimalTrigTable[78] = 2079:Long
        Self.noDecimalCos_NoDecimalTrigTable[79] = 1908:Long
        Self.noDecimalCos_NoDecimalTrigTable[80] = 1736:Long
        Self.noDecimalCos_NoDecimalTrigTable[81] = 1564:Long
        Self.noDecimalCos_NoDecimalTrigTable[82] = 1391:Long
        Self.noDecimalCos_NoDecimalTrigTable[83] = 1218:Long
        Self.noDecimalCos_NoDecimalTrigTable[84] = 1045:Long
        Self.noDecimalCos_NoDecimalTrigTable[85] = 871:Long
        Self.noDecimalCos_NoDecimalTrigTable[86] = 697:Long
        Self.noDecimalCos_NoDecimalTrigTable[87] = 523:Long
        Self.noDecimalCos_NoDecimalTrigTable[88] = 348:Long
        Self.noDecimalCos_NoDecimalTrigTable[89] = 174:Long
        Self.noDecimalCos_NoDecimalTrigTable[90] = 0:Long
        Self.noDecimalCos_NoDecimalTrigTable[91] = Long(-174)
        Self.noDecimalCos_NoDecimalTrigTable[92] = Long(-348)
        Self.noDecimalCos_NoDecimalTrigTable[93] = Long(-523)
        Self.noDecimalCos_NoDecimalTrigTable[94] = Long(-697)
        Self.noDecimalCos_NoDecimalTrigTable[95] = Long(-871)
        Self.noDecimalCos_NoDecimalTrigTable[96] = Long(-1045)
        Self.noDecimalCos_NoDecimalTrigTable[97] = Long(-1218)
        Self.noDecimalCos_NoDecimalTrigTable[98] = Long(-1391)
        Self.noDecimalCos_NoDecimalTrigTable[99] = Long(-1564)
        Self.noDecimalCos_NoDecimalTrigTable[100] = Long(-1736)
        Self.noDecimalCos_NoDecimalTrigTable[101] = Long(-1908)
        Self.noDecimalCos_NoDecimalTrigTable[102] = Long(-2079)
        Self.noDecimalCos_NoDecimalTrigTable[103] = Long(-2249)
        Self.noDecimalCos_NoDecimalTrigTable[104] = Long(-2419)
        Self.noDecimalCos_NoDecimalTrigTable[105] = Long(-2588)
        Self.noDecimalCos_NoDecimalTrigTable[106] = Long(-2756)
        Self.noDecimalCos_NoDecimalTrigTable[107] = Long(-2923)
        Self.noDecimalCos_NoDecimalTrigTable[108] = Long(-3090)
        Self.noDecimalCos_NoDecimalTrigTable[109] = Long(-3255)
        Self.noDecimalCos_NoDecimalTrigTable[110] = Long(-3420)
        Self.noDecimalCos_NoDecimalTrigTable[111] = Long(-3583)
        Self.noDecimalCos_NoDecimalTrigTable[112] = Long(-3746)
        Self.noDecimalCos_NoDecimalTrigTable[113] = Long(-3907)
        Self.noDecimalCos_NoDecimalTrigTable[114] = Long(-4067)
        Self.noDecimalCos_NoDecimalTrigTable[115] = Long(-4226)
        Self.noDecimalCos_NoDecimalTrigTable[116] = Long(-4383)
        Self.noDecimalCos_NoDecimalTrigTable[117] = Long(-4539)
        Self.noDecimalCos_NoDecimalTrigTable[118] = Long(-4694)
        Self.noDecimalCos_NoDecimalTrigTable[119] = Long(-4848)
        Self.noDecimalCos_NoDecimalTrigTable[120] = Long(-4999)
        Self.noDecimalCos_NoDecimalTrigTable[121] = Long(-5150)
        Self.noDecimalCos_NoDecimalTrigTable[122] = Long(-5299)
        Self.noDecimalCos_NoDecimalTrigTable[123] = Long(-5446)
        Self.noDecimalCos_NoDecimalTrigTable[124] = Long(-5591)
        Self.noDecimalCos_NoDecimalTrigTable[125] = Long(-5735)
        Self.noDecimalCos_NoDecimalTrigTable[126] = Long(-5877)
        Self.noDecimalCos_NoDecimalTrigTable[127] = Long(-6018)
        Self.noDecimalCos_NoDecimalTrigTable[128] = Long(-6156)
        Self.noDecimalCos_NoDecimalTrigTable[129] = Long(-6293)
        Self.noDecimalCos_NoDecimalTrigTable[130] = Long(-6427)
        Self.noDecimalCos_NoDecimalTrigTable[131] = Long(-6560)
        Self.noDecimalCos_NoDecimalTrigTable[132] = Long(-6691)
        Self.noDecimalCos_NoDecimalTrigTable[133] = Long(-6819)
        Self.noDecimalCos_NoDecimalTrigTable[134] = Long(-6946)
        Self.noDecimalCos_NoDecimalTrigTable[135] = Long(-7071)
        Self.noDecimalCos_NoDecimalTrigTable[136] = Long(-7193)
        Self.noDecimalCos_NoDecimalTrigTable[137] = Long(-7313)
        Self.noDecimalCos_NoDecimalTrigTable[138] = Long(-7431)
        Self.noDecimalCos_NoDecimalTrigTable[139] = Long(-7547)
        Self.noDecimalCos_NoDecimalTrigTable[140] = Long(-7660)
        Self.noDecimalCos_NoDecimalTrigTable[141] = Long(-7771)
        Self.noDecimalCos_NoDecimalTrigTable[142] = Long(-7880)
        Self.noDecimalCos_NoDecimalTrigTable[143] = Long(-7986)
        Self.noDecimalCos_NoDecimalTrigTable[144] = Long(-8090)
        Self.noDecimalCos_NoDecimalTrigTable[145] = Long(-8191)
        Self.noDecimalCos_NoDecimalTrigTable[146] = Long(-8290)
        Self.noDecimalCos_NoDecimalTrigTable[147] = Long(-8386)
        Self.noDecimalCos_NoDecimalTrigTable[148] = Long(-8480)
        Self.noDecimalCos_NoDecimalTrigTable[149] = Long(-8571)
        Self.noDecimalCos_NoDecimalTrigTable[150] = Long(-8660)
        Self.noDecimalCos_NoDecimalTrigTable[151] = Long(-8746)
        Self.noDecimalCos_NoDecimalTrigTable[152] = Long(-8829)
        Self.noDecimalCos_NoDecimalTrigTable[153] = Long(-8910)
        Self.noDecimalCos_NoDecimalTrigTable[154] = Long(-8987)
        Self.noDecimalCos_NoDecimalTrigTable[155] = Long(-9063)
        Self.noDecimalCos_NoDecimalTrigTable[156] = Long(-9135)
        Self.noDecimalCos_NoDecimalTrigTable[157] = Long(-9205)
        Self.noDecimalCos_NoDecimalTrigTable[158] = Long(-9271)
        Self.noDecimalCos_NoDecimalTrigTable[159] = Long(-9335)
        Self.noDecimalCos_NoDecimalTrigTable[160] = Long(-9396)
        Self.noDecimalCos_NoDecimalTrigTable[161] = Long(-9455)
        Self.noDecimalCos_NoDecimalTrigTable[162] = Long(-9510)
        Self.noDecimalCos_NoDecimalTrigTable[163] = Long(-9563)
        Self.noDecimalCos_NoDecimalTrigTable[164] = Long(-9612)
        Self.noDecimalCos_NoDecimalTrigTable[165] = Long(-9659)
        Self.noDecimalCos_NoDecimalTrigTable[166] = Long(-9702)
        Self.noDecimalCos_NoDecimalTrigTable[167] = Long(-9743)
        Self.noDecimalCos_NoDecimalTrigTable[168] = Long(-9781)
        Self.noDecimalCos_NoDecimalTrigTable[169] = Long(-9816)
        Self.noDecimalCos_NoDecimalTrigTable[170] = Long(-9848)
        Self.noDecimalCos_NoDecimalTrigTable[171] = Long(-9876)
        Self.noDecimalCos_NoDecimalTrigTable[172] = Long(-9902)
        Self.noDecimalCos_NoDecimalTrigTable[173] = Long(-9925)
        Self.noDecimalCos_NoDecimalTrigTable[174] = Long(-9945)
        Self.noDecimalCos_NoDecimalTrigTable[175] = Long(-9961)
        Self.noDecimalCos_NoDecimalTrigTable[176] = Long(-9975)
        Self.noDecimalCos_NoDecimalTrigTable[177] = Long(-9986)
        Self.noDecimalCos_NoDecimalTrigTable[178] = Long(-9993)
        Self.noDecimalCos_NoDecimalTrigTable[179] = Long(-9998)
        Self.noDecimalCos_NoDecimalTrigTable[180] = Long(-10000)
        Self.noDecimalCos_NoDecimalTrigTable[181] = Long(-9998)
        Self.noDecimalCos_NoDecimalTrigTable[182] = Long(-9993)
        Self.noDecimalCos_NoDecimalTrigTable[183] = Long(-9986)
        Self.noDecimalCos_NoDecimalTrigTable[184] = Long(-9975)
        Self.noDecimalCos_NoDecimalTrigTable[185] = Long(-9961)
        Self.noDecimalCos_NoDecimalTrigTable[186] = Long(-9945)
        Self.noDecimalCos_NoDecimalTrigTable[187] = Long(-9925)
        Self.noDecimalCos_NoDecimalTrigTable[188] = Long(-9902)
        Self.noDecimalCos_NoDecimalTrigTable[189] = Long(-9876)
        Self.noDecimalCos_NoDecimalTrigTable[190] = Long(-9848)
        Self.noDecimalCos_NoDecimalTrigTable[191] = Long(-9816)
        Self.noDecimalCos_NoDecimalTrigTable[192] = Long(-9781)
        Self.noDecimalCos_NoDecimalTrigTable[193] = Long(-9743)
        Self.noDecimalCos_NoDecimalTrigTable[194] = Long(-9702)
        Self.noDecimalCos_NoDecimalTrigTable[195] = Long(-9659)
        Self.noDecimalCos_NoDecimalTrigTable[196] = Long(-9612)
        Self.noDecimalCos_NoDecimalTrigTable[197] = Long(-9563)
        Self.noDecimalCos_NoDecimalTrigTable[198] = Long(-9510)
        Self.noDecimalCos_NoDecimalTrigTable[199] = Long(-9455)
        Self.noDecimalCos_NoDecimalTrigTable[200] = Long(-9396)
        Self.noDecimalCos_NoDecimalTrigTable[201] = Long(-9335)
        Self.noDecimalCos_NoDecimalTrigTable[202] = Long(-9271)
        Self.noDecimalCos_NoDecimalTrigTable[203] = Long(-9205)
        Self.noDecimalCos_NoDecimalTrigTable[204] = Long(-9135)
        Self.noDecimalCos_NoDecimalTrigTable[205] = Long(-9063)
        Self.noDecimalCos_NoDecimalTrigTable[206] = Long(-8987)
        Self.noDecimalCos_NoDecimalTrigTable[207] = Long(-8910)
        Self.noDecimalCos_NoDecimalTrigTable[208] = Long(-8829)
        Self.noDecimalCos_NoDecimalTrigTable[209] = Long(-8746)
        Self.noDecimalCos_NoDecimalTrigTable[210] = Long(-8660)
        Self.noDecimalCos_NoDecimalTrigTable[211] = Long(-8571)
        Self.noDecimalCos_NoDecimalTrigTable[212] = Long(-8480)
        Self.noDecimalCos_NoDecimalTrigTable[213] = Long(-8386)
        Self.noDecimalCos_NoDecimalTrigTable[214] = Long(-8290)
        Self.noDecimalCos_NoDecimalTrigTable[215] = Long(-8191)
        Self.noDecimalCos_NoDecimalTrigTable[216] = Long(-8090)
        Self.noDecimalCos_NoDecimalTrigTable[217] = Long(-7986)
        Self.noDecimalCos_NoDecimalTrigTable[218] = Long(-7880)
        Self.noDecimalCos_NoDecimalTrigTable[219] = Long(-7771)
        Self.noDecimalCos_NoDecimalTrigTable[220] = Long(-7660)
        Self.noDecimalCos_NoDecimalTrigTable[221] = Long(-7547)
        Self.noDecimalCos_NoDecimalTrigTable[222] = Long(-7431)
        Self.noDecimalCos_NoDecimalTrigTable[223] = Long(-7313)
        Self.noDecimalCos_NoDecimalTrigTable[224] = Long(-7193)
        Self.noDecimalCos_NoDecimalTrigTable[225] = Long(-7071)
        Self.noDecimalCos_NoDecimalTrigTable[226] = Long(-6946)
        Self.noDecimalCos_NoDecimalTrigTable[227] = Long(-6819)
        Self.noDecimalCos_NoDecimalTrigTable[228] = Long(-6691)
        Self.noDecimalCos_NoDecimalTrigTable[229] = Long(-6560)
        Self.noDecimalCos_NoDecimalTrigTable[230] = Long(-6427)
        Self.noDecimalCos_NoDecimalTrigTable[231] = Long(-6293)
        Self.noDecimalCos_NoDecimalTrigTable[232] = Long(-6156)
        Self.noDecimalCos_NoDecimalTrigTable[233] = Long(-6018)
        Self.noDecimalCos_NoDecimalTrigTable[234] = Long(-5877)
        Self.noDecimalCos_NoDecimalTrigTable[235] = Long(-5735)
        Self.noDecimalCos_NoDecimalTrigTable[236] = Long(-5591)
        Self.noDecimalCos_NoDecimalTrigTable[237] = Long(-5446)
        Self.noDecimalCos_NoDecimalTrigTable[238] = Long(-5299)
        Self.noDecimalCos_NoDecimalTrigTable[239] = Long(-5150)
        Self.noDecimalCos_NoDecimalTrigTable[240] = Long(-5000)
        Self.noDecimalCos_NoDecimalTrigTable[241] = Long(-4848)
        Self.noDecimalCos_NoDecimalTrigTable[242] = Long(-4694)
        Self.noDecimalCos_NoDecimalTrigTable[243] = Long(-4539)
        Self.noDecimalCos_NoDecimalTrigTable[244] = Long(-4383)
        Self.noDecimalCos_NoDecimalTrigTable[245] = Long(-4226)
        Self.noDecimalCos_NoDecimalTrigTable[246] = Long(-4067)
        Self.noDecimalCos_NoDecimalTrigTable[247] = Long(-3907)
        Self.noDecimalCos_NoDecimalTrigTable[248] = Long(-3746)
        Self.noDecimalCos_NoDecimalTrigTable[249] = Long(-3583)
        Self.noDecimalCos_NoDecimalTrigTable[250] = Long(-3420)
        Self.noDecimalCos_NoDecimalTrigTable[251] = Long(-3255)
        Self.noDecimalCos_NoDecimalTrigTable[252] = Long(-3090)
        Self.noDecimalCos_NoDecimalTrigTable[253] = Long(-2923)
        Self.noDecimalCos_NoDecimalTrigTable[254] = Long(-2756)
        Self.noDecimalCos_NoDecimalTrigTable[255] = Long(-2588)
        Self.noDecimalCos_NoDecimalTrigTable[256] = Long(-2419)
        Self.noDecimalCos_NoDecimalTrigTable[257] = Long(-2249)
        Self.noDecimalCos_NoDecimalTrigTable[258] = Long(-2079)
        Self.noDecimalCos_NoDecimalTrigTable[259] = Long(-1908)
        Self.noDecimalCos_NoDecimalTrigTable[260] = Long(-1736)
        Self.noDecimalCos_NoDecimalTrigTable[261] = Long(-1564)
        Self.noDecimalCos_NoDecimalTrigTable[262] = Long(-1391)
        Self.noDecimalCos_NoDecimalTrigTable[263] = Long(-1218)
        Self.noDecimalCos_NoDecimalTrigTable[264] = Long(-1045)
        Self.noDecimalCos_NoDecimalTrigTable[265] = Long(-871)
        Self.noDecimalCos_NoDecimalTrigTable[266] = Long(-697)
        Self.noDecimalCos_NoDecimalTrigTable[267] = Long(-523)
        Self.noDecimalCos_NoDecimalTrigTable[268] = Long(-348)
        Self.noDecimalCos_NoDecimalTrigTable[269] = Long(-174)
        Self.noDecimalCos_NoDecimalTrigTable[270] = 0:Long
        Self.noDecimalCos_NoDecimalTrigTable[271] = 174:Long
        Self.noDecimalCos_NoDecimalTrigTable[272] = 348:Long
        Self.noDecimalCos_NoDecimalTrigTable[273] = 523:Long
        Self.noDecimalCos_NoDecimalTrigTable[274] = 697:Long
        Self.noDecimalCos_NoDecimalTrigTable[275] = 871:Long
        Self.noDecimalCos_NoDecimalTrigTable[276] = 1045:Long
        Self.noDecimalCos_NoDecimalTrigTable[277] = 1218:Long
        Self.noDecimalCos_NoDecimalTrigTable[278] = 1391:Long
        Self.noDecimalCos_NoDecimalTrigTable[279] = 1564:Long
        Self.noDecimalCos_NoDecimalTrigTable[280] = 1736:Long
        Self.noDecimalCos_NoDecimalTrigTable[281] = 1908:Long
        Self.noDecimalCos_NoDecimalTrigTable[282] = 2079:Long
        Self.noDecimalCos_NoDecimalTrigTable[283] = 2249:Long
        Self.noDecimalCos_NoDecimalTrigTable[284] = 2419:Long
        Self.noDecimalCos_NoDecimalTrigTable[285] = 2588:Long
        Self.noDecimalCos_NoDecimalTrigTable[286] = 2756:Long
        Self.noDecimalCos_NoDecimalTrigTable[287] = 2923:Long
        Self.noDecimalCos_NoDecimalTrigTable[288] = 3090:Long
        Self.noDecimalCos_NoDecimalTrigTable[289] = 3255:Long
        Self.noDecimalCos_NoDecimalTrigTable[290] = 3420:Long
        Self.noDecimalCos_NoDecimalTrigTable[291] = 3583:Long
        Self.noDecimalCos_NoDecimalTrigTable[292] = 3746:Long
        Self.noDecimalCos_NoDecimalTrigTable[293] = 3907:Long
        Self.noDecimalCos_NoDecimalTrigTable[294] = 4067:Long
        Self.noDecimalCos_NoDecimalTrigTable[295] = 4226:Long
        Self.noDecimalCos_NoDecimalTrigTable[296] = 4383:Long
        Self.noDecimalCos_NoDecimalTrigTable[297] = 4539:Long
        Self.noDecimalCos_NoDecimalTrigTable[298] = 4694:Long
        Self.noDecimalCos_NoDecimalTrigTable[299] = 4848:Long
        Self.noDecimalCos_NoDecimalTrigTable[300] = 5000:Long
        Self.noDecimalCos_NoDecimalTrigTable[301] = 5150:Long
        Self.noDecimalCos_NoDecimalTrigTable[302] = 5299:Long
        Self.noDecimalCos_NoDecimalTrigTable[303] = 5446:Long
        Self.noDecimalCos_NoDecimalTrigTable[304] = 5591:Long
        Self.noDecimalCos_NoDecimalTrigTable[305] = 5735:Long
        Self.noDecimalCos_NoDecimalTrigTable[306] = 5877:Long
        Self.noDecimalCos_NoDecimalTrigTable[307] = 6018:Long
        Self.noDecimalCos_NoDecimalTrigTable[308] = 6156:Long
        Self.noDecimalCos_NoDecimalTrigTable[309] = 6293:Long
        Self.noDecimalCos_NoDecimalTrigTable[310] = 6427:Long
        Self.noDecimalCos_NoDecimalTrigTable[311] = 6560:Long
        Self.noDecimalCos_NoDecimalTrigTable[312] = 6691:Long
        Self.noDecimalCos_NoDecimalTrigTable[313] = 6819:Long
        Self.noDecimalCos_NoDecimalTrigTable[314] = 6946:Long
        Self.noDecimalCos_NoDecimalTrigTable[315] = 7071:Long
        Self.noDecimalCos_NoDecimalTrigTable[316] = 7193:Long
        Self.noDecimalCos_NoDecimalTrigTable[317] = 7313:Long
        Self.noDecimalCos_NoDecimalTrigTable[318] = 7431:Long
        Self.noDecimalCos_NoDecimalTrigTable[319] = 7547:Long
        Self.noDecimalCos_NoDecimalTrigTable[320] = 7660:Long
        Self.noDecimalCos_NoDecimalTrigTable[321] = 7771:Long
        Self.noDecimalCos_NoDecimalTrigTable[322] = 7880:Long
        Self.noDecimalCos_NoDecimalTrigTable[323] = 7986:Long
        Self.noDecimalCos_NoDecimalTrigTable[324] = 8090:Long
        Self.noDecimalCos_NoDecimalTrigTable[325] = 8191:Long
        Self.noDecimalCos_NoDecimalTrigTable[326] = 8290:Long
        Self.noDecimalCos_NoDecimalTrigTable[327] = 8386:Long
        Self.noDecimalCos_NoDecimalTrigTable[328] = 8480:Long
        Self.noDecimalCos_NoDecimalTrigTable[329] = 8571:Long
        Self.noDecimalCos_NoDecimalTrigTable[330] = 8660:Long
        Self.noDecimalCos_NoDecimalTrigTable[331] = 8746:Long
        Self.noDecimalCos_NoDecimalTrigTable[332] = 8829:Long
        Self.noDecimalCos_NoDecimalTrigTable[333] = 8910:Long
        Self.noDecimalCos_NoDecimalTrigTable[334] = 8987:Long
        Self.noDecimalCos_NoDecimalTrigTable[335] = 9063:Long
        Self.noDecimalCos_NoDecimalTrigTable[336] = 9135:Long
        Self.noDecimalCos_NoDecimalTrigTable[337] = 9205:Long
        Self.noDecimalCos_NoDecimalTrigTable[338] = 9271:Long
        Self.noDecimalCos_NoDecimalTrigTable[339] = 9335:Long
        Self.noDecimalCos_NoDecimalTrigTable[340] = 9396:Long
        Self.noDecimalCos_NoDecimalTrigTable[341] = 9455:Long
        Self.noDecimalCos_NoDecimalTrigTable[342] = 9510:Long
        Self.noDecimalCos_NoDecimalTrigTable[343] = 9563:Long
        Self.noDecimalCos_NoDecimalTrigTable[344] = 9612:Long
        Self.noDecimalCos_NoDecimalTrigTable[345] = 9659:Long
        Self.noDecimalCos_NoDecimalTrigTable[346] = 9702:Long
        Self.noDecimalCos_NoDecimalTrigTable[347] = 9743:Long
        Self.noDecimalCos_NoDecimalTrigTable[348] = 9781:Long
        Self.noDecimalCos_NoDecimalTrigTable[349] = 9816:Long
        Self.noDecimalCos_NoDecimalTrigTable[350] = 9848:Long
        Self.noDecimalCos_NoDecimalTrigTable[351] = 9876:Long
        Self.noDecimalCos_NoDecimalTrigTable[352] = 9902:Long
        Self.noDecimalCos_NoDecimalTrigTable[353] = 9925:Long
        Self.noDecimalCos_NoDecimalTrigTable[354] = 9945:Long
        Self.noDecimalCos_NoDecimalTrigTable[355] = 9961:Long
        Self.noDecimalCos_NoDecimalTrigTable[356] = 9975:Long
        Self.noDecimalCos_NoDecimalTrigTable[357] = 9986:Long
        Self.noDecimalCos_NoDecimalTrigTable[358] = 9993:Long
        Self.noDecimalCos_NoDecimalTrigTable[359] = 9998:Long
        Self.noDecimalTan_NoDecimalTrigTable[0] = 0:Long
        Self.noDecimalTan_NoDecimalTrigTable[1] = 174:Long
        Self.noDecimalTan_NoDecimalTrigTable[2] = 349:Long
        Self.noDecimalTan_NoDecimalTrigTable[3] = 524:Long
        Self.noDecimalTan_NoDecimalTrigTable[4] = 699:Long
        Self.noDecimalTan_NoDecimalTrigTable[5] = 874:Long
        Self.noDecimalTan_NoDecimalTrigTable[6] = 1051:Long
        Self.noDecimalTan_NoDecimalTrigTable[7] = 1227:Long
        Self.noDecimalTan_NoDecimalTrigTable[8] = 1405:Long
        Self.noDecimalTan_NoDecimalTrigTable[9] = 1583:Long
        Self.noDecimalTan_NoDecimalTrigTable[10] = 1763:Long
        Self.noDecimalTan_NoDecimalTrigTable[11] = 1943:Long
        Self.noDecimalTan_NoDecimalTrigTable[12] = 2125:Long
        Self.noDecimalTan_NoDecimalTrigTable[13] = 2308:Long
        Self.noDecimalTan_NoDecimalTrigTable[14] = 2493:Long
        Self.noDecimalTan_NoDecimalTrigTable[15] = 2679:Long
        Self.noDecimalTan_NoDecimalTrigTable[16] = 2867:Long
        Self.noDecimalTan_NoDecimalTrigTable[17] = 3057:Long
        Self.noDecimalTan_NoDecimalTrigTable[18] = 3249:Long
        Self.noDecimalTan_NoDecimalTrigTable[19] = 3443:Long
        Self.noDecimalTan_NoDecimalTrigTable[20] = 3639:Long
        Self.noDecimalTan_NoDecimalTrigTable[21] = 3838:Long
        Self.noDecimalTan_NoDecimalTrigTable[22] = 4040:Long
        Self.noDecimalTan_NoDecimalTrigTable[23] = 4244:Long
        Self.noDecimalTan_NoDecimalTrigTable[24] = 4452:Long
        Self.noDecimalTan_NoDecimalTrigTable[25] = 4663:Long
        Self.noDecimalTan_NoDecimalTrigTable[26] = 4877:Long
        Self.noDecimalTan_NoDecimalTrigTable[27] = 5095:Long
        Self.noDecimalTan_NoDecimalTrigTable[28] = 5317:Long
        Self.noDecimalTan_NoDecimalTrigTable[29] = 5543:Long
        Self.noDecimalTan_NoDecimalTrigTable[30] = 5773:Long
        Self.noDecimalTan_NoDecimalTrigTable[31] = 6008:Long
        Self.noDecimalTan_NoDecimalTrigTable[32] = 6248:Long
        Self.noDecimalTan_NoDecimalTrigTable[33] = 6494:Long
        Self.noDecimalTan_NoDecimalTrigTable[34] = 6745:Long
        Self.noDecimalTan_NoDecimalTrigTable[35] = 7002:Long
        Self.noDecimalTan_NoDecimalTrigTable[36] = 7265:Long
        Self.noDecimalTan_NoDecimalTrigTable[37] = 7535:Long
        Self.noDecimalTan_NoDecimalTrigTable[38] = 7812:Long
        Self.noDecimalTan_NoDecimalTrigTable[39] = 8097:Long
        Self.noDecimalTan_NoDecimalTrigTable[40] = 8390:Long
        Self.noDecimalTan_NoDecimalTrigTable[41] = 8692:Long
        Self.noDecimalTan_NoDecimalTrigTable[42] = 9004:Long
        Self.noDecimalTan_NoDecimalTrigTable[43] = 9325:Long
        Self.noDecimalTan_NoDecimalTrigTable[44] = 9656:Long
        Self.noDecimalTan_NoDecimalTrigTable[45] = 9999:Long
        Self.noDecimalTan_NoDecimalTrigTable[46] = 10355:Long
        Self.noDecimalTan_NoDecimalTrigTable[47] = 10723:Long
        Self.noDecimalTan_NoDecimalTrigTable[48] = 11106:Long
        Self.noDecimalTan_NoDecimalTrigTable[49] = 11503:Long
        Self.noDecimalTan_NoDecimalTrigTable[50] = 11917:Long
        Self.noDecimalTan_NoDecimalTrigTable[51] = 12348:Long
        Self.noDecimalTan_NoDecimalTrigTable[52] = 12799:Long
        Self.noDecimalTan_NoDecimalTrigTable[53] = 13270:Long
        Self.noDecimalTan_NoDecimalTrigTable[54] = 13763:Long
        Self.noDecimalTan_NoDecimalTrigTable[55] = 14281:Long
        Self.noDecimalTan_NoDecimalTrigTable[56] = 14825:Long
        Self.noDecimalTan_NoDecimalTrigTable[57] = 15398:Long
        Self.noDecimalTan_NoDecimalTrigTable[58] = 16003:Long
        Self.noDecimalTan_NoDecimalTrigTable[59] = 16642:Long
        Self.noDecimalTan_NoDecimalTrigTable[60] = 17320:Long
        Self.noDecimalTan_NoDecimalTrigTable[61] = 18040:Long
        Self.noDecimalTan_NoDecimalTrigTable[62] = 18807:Long
        Self.noDecimalTan_NoDecimalTrigTable[63] = 19626:Long
        Self.noDecimalTan_NoDecimalTrigTable[64] = 20503:Long
        Self.noDecimalTan_NoDecimalTrigTable[65] = 21445:Long
        Self.noDecimalTan_NoDecimalTrigTable[66] = 22460:Long
        Self.noDecimalTan_NoDecimalTrigTable[67] = 23558:Long
        Self.noDecimalTan_NoDecimalTrigTable[68] = 24750:Long
        Self.noDecimalTan_NoDecimalTrigTable[69] = 26050:Long
        Self.noDecimalTan_NoDecimalTrigTable[70] = 27474:Long
        Self.noDecimalTan_NoDecimalTrigTable[71] = 29042:Long
        Self.noDecimalTan_NoDecimalTrigTable[72] = 30776:Long
        Self.noDecimalTan_NoDecimalTrigTable[73] = 32708:Long
        Self.noDecimalTan_NoDecimalTrigTable[74] = 34874:Long
        Self.noDecimalTan_NoDecimalTrigTable[75] = 37320:Long
        Self.noDecimalTan_NoDecimalTrigTable[76] = 40107:Long
        Self.noDecimalTan_NoDecimalTrigTable[77] = 43314:Long
        Self.noDecimalTan_NoDecimalTrigTable[78] = 47046:Long
        Self.noDecimalTan_NoDecimalTrigTable[79] = 51445:Long
        Self.noDecimalTan_NoDecimalTrigTable[80] = 56712:Long
        Self.noDecimalTan_NoDecimalTrigTable[81] = 63137:Long
        Self.noDecimalTan_NoDecimalTrigTable[82] = 71153:Long
        Self.noDecimalTan_NoDecimalTrigTable[83] = 81443:Long
        Self.noDecimalTan_NoDecimalTrigTable[84] = 95143:Long
        Self.noDecimalTan_NoDecimalTrigTable[85] = 114300:Long
        Self.noDecimalTan_NoDecimalTrigTable[86] = 143006:Long
        Self.noDecimalTan_NoDecimalTrigTable[87] = 190811:Long
        Self.noDecimalTan_NoDecimalTrigTable[88] = 286362:Long
        Self.noDecimalTan_NoDecimalTrigTable[89] = 572899:Long
        Self.noDecimalTan_NoDecimalTrigTable[90] = MAX_VALUE
        Self.noDecimalTan_NoDecimalTrigTable[91] = Long(-572899)
        Self.noDecimalTan_NoDecimalTrigTable[92] = Long(-286362)
        Self.noDecimalTan_NoDecimalTrigTable[93] = Long(-190811)
        Self.noDecimalTan_NoDecimalTrigTable[94] = Long(-143006)
        Self.noDecimalTan_NoDecimalTrigTable[95] = Long(-114300)
        Self.noDecimalTan_NoDecimalTrigTable[96] = Long(-95143)
        Self.noDecimalTan_NoDecimalTrigTable[97] = Long(-81443)
        Self.noDecimalTan_NoDecimalTrigTable[98] = Long(-71153)
        Self.noDecimalTan_NoDecimalTrigTable[99] = Long(-63137)
        Self.noDecimalTan_NoDecimalTrigTable[100] = Long(-56712)
        Self.noDecimalTan_NoDecimalTrigTable[101] = Long(-51445)
        Self.noDecimalTan_NoDecimalTrigTable[102] = Long(-47046)
        Self.noDecimalTan_NoDecimalTrigTable[103] = Long(-43314)
        Self.noDecimalTan_NoDecimalTrigTable[104] = Long(-40107)
        Self.noDecimalTan_NoDecimalTrigTable[105] = Long(-37320)
        Self.noDecimalTan_NoDecimalTrigTable[106] = Long(-34874)
        Self.noDecimalTan_NoDecimalTrigTable[107] = Long(-32708)
        Self.noDecimalTan_NoDecimalTrigTable[108] = Long(-30776)
        Self.noDecimalTan_NoDecimalTrigTable[109] = Long(-29042)
        Self.noDecimalTan_NoDecimalTrigTable[110] = Long(-27474)
        Self.noDecimalTan_NoDecimalTrigTable[111] = Long(-26050)
        Self.noDecimalTan_NoDecimalTrigTable[112] = Long(-24750)
        Self.noDecimalTan_NoDecimalTrigTable[113] = Long(-23558)
        Self.noDecimalTan_NoDecimalTrigTable[114] = Long(-22460)
        Self.noDecimalTan_NoDecimalTrigTable[115] = Long(-21445)
        Self.noDecimalTan_NoDecimalTrigTable[116] = Long(-20503)
        Self.noDecimalTan_NoDecimalTrigTable[117] = Long(-19626)
        Self.noDecimalTan_NoDecimalTrigTable[118] = Long(-18807)
        Self.noDecimalTan_NoDecimalTrigTable[119] = Long(-18040)
        Self.noDecimalTan_NoDecimalTrigTable[120] = Long(-17320)
        Self.noDecimalTan_NoDecimalTrigTable[121] = Long(-16642)
        Self.noDecimalTan_NoDecimalTrigTable[122] = Long(-16003)
        Self.noDecimalTan_NoDecimalTrigTable[123] = Long(-15398)
        Self.noDecimalTan_NoDecimalTrigTable[124] = Long(-14825)
        Self.noDecimalTan_NoDecimalTrigTable[125] = Long(-14281)
        Self.noDecimalTan_NoDecimalTrigTable[126] = Long(-13763)
        Self.noDecimalTan_NoDecimalTrigTable[127] = Long(-13270)
        Self.noDecimalTan_NoDecimalTrigTable[128] = Long(-12799)
        Self.noDecimalTan_NoDecimalTrigTable[129] = Long(-12348)
        Self.noDecimalTan_NoDecimalTrigTable[130] = Long(-11917)
        Self.noDecimalTan_NoDecimalTrigTable[131] = Long(-11503)
        Self.noDecimalTan_NoDecimalTrigTable[132] = Long(-11106)
        Self.noDecimalTan_NoDecimalTrigTable[133] = Long(-10723)
        Self.noDecimalTan_NoDecimalTrigTable[134] = Long(-10355)
        Self.noDecimalTan_NoDecimalTrigTable[135] = Long(-10000)
        Self.noDecimalTan_NoDecimalTrigTable[136] = Long(-9656)
        Self.noDecimalTan_NoDecimalTrigTable[137] = Long(-9325)
        Self.noDecimalTan_NoDecimalTrigTable[138] = Long(-9004)
        Self.noDecimalTan_NoDecimalTrigTable[139] = Long(-8692)
        Self.noDecimalTan_NoDecimalTrigTable[140] = Long(-8390)
        Self.noDecimalTan_NoDecimalTrigTable[141] = Long(-8097)
        Self.noDecimalTan_NoDecimalTrigTable[142] = Long(-7812)
        Self.noDecimalTan_NoDecimalTrigTable[143] = Long(-7535)
        Self.noDecimalTan_NoDecimalTrigTable[144] = Long(-7265)
        Self.noDecimalTan_NoDecimalTrigTable[145] = Long(-7002)
        Self.noDecimalTan_NoDecimalTrigTable[146] = Long(-6745)
        Self.noDecimalTan_NoDecimalTrigTable[147] = Long(-6494)
        Self.noDecimalTan_NoDecimalTrigTable[148] = Long(-6248)
        Self.noDecimalTan_NoDecimalTrigTable[149] = Long(-6008)
        Self.noDecimalTan_NoDecimalTrigTable[150] = Long(-5773)
        Self.noDecimalTan_NoDecimalTrigTable[151] = Long(-5543)
        Self.noDecimalTan_NoDecimalTrigTable[152] = Long(-5317)
        Self.noDecimalTan_NoDecimalTrigTable[153] = Long(-5095)
        Self.noDecimalTan_NoDecimalTrigTable[154] = Long(-4877)
        Self.noDecimalTan_NoDecimalTrigTable[155] = Long(-4663)
        Self.noDecimalTan_NoDecimalTrigTable[156] = Long(-4452)
        Self.noDecimalTan_NoDecimalTrigTable[157] = Long(-4244)
        Self.noDecimalTan_NoDecimalTrigTable[158] = Long(-4040)
        Self.noDecimalTan_NoDecimalTrigTable[159] = Long(-3838)
        Self.noDecimalTan_NoDecimalTrigTable[160] = Long(-3639)
        Self.noDecimalTan_NoDecimalTrigTable[161] = Long(-3443)
        Self.noDecimalTan_NoDecimalTrigTable[162] = Long(-3249)
        Self.noDecimalTan_NoDecimalTrigTable[163] = Long(-3057)
        Self.noDecimalTan_NoDecimalTrigTable[164] = Long(-2867)
        Self.noDecimalTan_NoDecimalTrigTable[165] = Long(-2679)
        Self.noDecimalTan_NoDecimalTrigTable[166] = Long(-2493)
        Self.noDecimalTan_NoDecimalTrigTable[167] = Long(-2308)
        Self.noDecimalTan_NoDecimalTrigTable[168] = Long(-2125)
        Self.noDecimalTan_NoDecimalTrigTable[169] = Long(-1943)
        Self.noDecimalTan_NoDecimalTrigTable[170] = Long(-1763)
        Self.noDecimalTan_NoDecimalTrigTable[171] = Long(-1583)
        Self.noDecimalTan_NoDecimalTrigTable[172] = Long(-1405)
        Self.noDecimalTan_NoDecimalTrigTable[173] = Long(-1227)
        Self.noDecimalTan_NoDecimalTrigTable[174] = Long(-1051)
        Self.noDecimalTan_NoDecimalTrigTable[175] = Long(-874)
        Self.noDecimalTan_NoDecimalTrigTable[176] = Long(-699)
        Self.noDecimalTan_NoDecimalTrigTable[177] = Long(-524)
        Self.noDecimalTan_NoDecimalTrigTable[178] = Long(-349)
        Self.noDecimalTan_NoDecimalTrigTable[179] = Long(-174)
        Self.noDecimalTan_NoDecimalTrigTable[180] = 0:Long
        Self.noDecimalTan_NoDecimalTrigTable[181] = 174:Long
        Self.noDecimalTan_NoDecimalTrigTable[182] = 349:Long
        Self.noDecimalTan_NoDecimalTrigTable[183] = 524:Long
        Self.noDecimalTan_NoDecimalTrigTable[184] = 699:Long
        Self.noDecimalTan_NoDecimalTrigTable[185] = 874:Long
        Self.noDecimalTan_NoDecimalTrigTable[186] = 1051:Long
        Self.noDecimalTan_NoDecimalTrigTable[187] = 1227:Long
        Self.noDecimalTan_NoDecimalTrigTable[188] = 1405:Long
        Self.noDecimalTan_NoDecimalTrigTable[189] = 1583:Long
        Self.noDecimalTan_NoDecimalTrigTable[190] = 1763:Long
        Self.noDecimalTan_NoDecimalTrigTable[191] = 1943:Long
        Self.noDecimalTan_NoDecimalTrigTable[192] = 2125:Long
        Self.noDecimalTan_NoDecimalTrigTable[193] = 2308:Long
        Self.noDecimalTan_NoDecimalTrigTable[194] = 2493:Long
        Self.noDecimalTan_NoDecimalTrigTable[195] = 2679:Long
        Self.noDecimalTan_NoDecimalTrigTable[196] = 2867:Long
        Self.noDecimalTan_NoDecimalTrigTable[197] = 3057:Long
        Self.noDecimalTan_NoDecimalTrigTable[198] = 3249:Long
        Self.noDecimalTan_NoDecimalTrigTable[199] = 3443:Long
        Self.noDecimalTan_NoDecimalTrigTable[200] = 3639:Long
        Self.noDecimalTan_NoDecimalTrigTable[201] = 3838:Long
        Self.noDecimalTan_NoDecimalTrigTable[202] = 4040:Long
        Self.noDecimalTan_NoDecimalTrigTable[203] = 4244:Long
        Self.noDecimalTan_NoDecimalTrigTable[204] = 4452:Long
        Self.noDecimalTan_NoDecimalTrigTable[205] = 4663:Long
        Self.noDecimalTan_NoDecimalTrigTable[206] = 4877:Long
        Self.noDecimalTan_NoDecimalTrigTable[207] = 5095:Long
        Self.noDecimalTan_NoDecimalTrigTable[208] = 5317:Long
        Self.noDecimalTan_NoDecimalTrigTable[209] = 5543:Long
        Self.noDecimalTan_NoDecimalTrigTable[210] = 5773:Long
        Self.noDecimalTan_NoDecimalTrigTable[211] = 6008:Long
        Self.noDecimalTan_NoDecimalTrigTable[212] = 6248:Long
        Self.noDecimalTan_NoDecimalTrigTable[213] = 6494:Long
        Self.noDecimalTan_NoDecimalTrigTable[214] = 6745:Long
        Self.noDecimalTan_NoDecimalTrigTable[215] = 7002:Long
        Self.noDecimalTan_NoDecimalTrigTable[216] = 7265:Long
        Self.noDecimalTan_NoDecimalTrigTable[217] = 7535:Long
        Self.noDecimalTan_NoDecimalTrigTable[218] = 7812:Long
        Self.noDecimalTan_NoDecimalTrigTable[219] = 8097:Long
        Self.noDecimalTan_NoDecimalTrigTable[220] = 8390:Long
        Self.noDecimalTan_NoDecimalTrigTable[221] = 8692:Long
        Self.noDecimalTan_NoDecimalTrigTable[222] = 9004:Long
        Self.noDecimalTan_NoDecimalTrigTable[223] = 9325:Long
        Self.noDecimalTan_NoDecimalTrigTable[224] = 9656:Long
        Self.noDecimalTan_NoDecimalTrigTable[225] = 9999:Long
        Self.noDecimalTan_NoDecimalTrigTable[226] = 10355:Long
        Self.noDecimalTan_NoDecimalTrigTable[227] = 10723:Long
        Self.noDecimalTan_NoDecimalTrigTable[228] = 11106:Long
        Self.noDecimalTan_NoDecimalTrigTable[229] = 11503:Long
        Self.noDecimalTan_NoDecimalTrigTable[230] = 11917:Long
        Self.noDecimalTan_NoDecimalTrigTable[231] = 12348:Long
        Self.noDecimalTan_NoDecimalTrigTable[232] = 12799:Long
        Self.noDecimalTan_NoDecimalTrigTable[233] = 13270:Long
        Self.noDecimalTan_NoDecimalTrigTable[234] = 13763:Long
        Self.noDecimalTan_NoDecimalTrigTable[235] = 14281:Long
        Self.noDecimalTan_NoDecimalTrigTable[236] = 14825:Long
        Self.noDecimalTan_NoDecimalTrigTable[237] = 15398:Long
        Self.noDecimalTan_NoDecimalTrigTable[238] = 16003:Long
        Self.noDecimalTan_NoDecimalTrigTable[239] = 16642:Long
        Self.noDecimalTan_NoDecimalTrigTable[240] = 17320:Long
        Self.noDecimalTan_NoDecimalTrigTable[241] = 18040:Long
        Self.noDecimalTan_NoDecimalTrigTable[242] = 18807:Long
        Self.noDecimalTan_NoDecimalTrigTable[243] = 19626:Long
        Self.noDecimalTan_NoDecimalTrigTable[244] = 20503:Long
        Self.noDecimalTan_NoDecimalTrigTable[245] = 21445:Long
        Self.noDecimalTan_NoDecimalTrigTable[246] = 22460:Long
        Self.noDecimalTan_NoDecimalTrigTable[247] = 23558:Long
        Self.noDecimalTan_NoDecimalTrigTable[248] = 24750:Long
        Self.noDecimalTan_NoDecimalTrigTable[249] = 26050:Long
        Self.noDecimalTan_NoDecimalTrigTable[250] = 27474:Long
        Self.noDecimalTan_NoDecimalTrigTable[251] = 29042:Long
        Self.noDecimalTan_NoDecimalTrigTable[252] = 30776:Long
        Self.noDecimalTan_NoDecimalTrigTable[253] = 32708:Long
        Self.noDecimalTan_NoDecimalTrigTable[254] = 34874:Long
        Self.noDecimalTan_NoDecimalTrigTable[255] = 37320:Long
        Self.noDecimalTan_NoDecimalTrigTable[256] = 40107:Long
        Self.noDecimalTan_NoDecimalTrigTable[257] = 43314:Long
        Self.noDecimalTan_NoDecimalTrigTable[258] = 47046:Long
        Self.noDecimalTan_NoDecimalTrigTable[259] = 51445:Long
        Self.noDecimalTan_NoDecimalTrigTable[260] = 56712:Long
        Self.noDecimalTan_NoDecimalTrigTable[261] = 63137:Long
        Self.noDecimalTan_NoDecimalTrigTable[262] = 71153:Long
        Self.noDecimalTan_NoDecimalTrigTable[263] = 81443:Long
        Self.noDecimalTan_NoDecimalTrigTable[264] = 95143:Long
        Self.noDecimalTan_NoDecimalTrigTable[265] = 114300:Long
        Self.noDecimalTan_NoDecimalTrigTable[266] = 143006:Long
        Self.noDecimalTan_NoDecimalTrigTable[267] = 190811:Long
        Self.noDecimalTan_NoDecimalTrigTable[268] = 286362:Long
        Self.noDecimalTan_NoDecimalTrigTable[269] = 572899:Long
        Self.noDecimalTan_NoDecimalTrigTable[270] = MAX_VALUE
        Self.noDecimalTan_NoDecimalTrigTable[271] = Long(-572899)
        Self.noDecimalTan_NoDecimalTrigTable[272] = Long(-286362)
        Self.noDecimalTan_NoDecimalTrigTable[273] = Long(-190811)
        Self.noDecimalTan_NoDecimalTrigTable[274] = Long(-143006)
        Self.noDecimalTan_NoDecimalTrigTable[275] = Long(-114300)
        Self.noDecimalTan_NoDecimalTrigTable[276] = Long(-95143)
        Self.noDecimalTan_NoDecimalTrigTable[277] = Long(-81443)
        Self.noDecimalTan_NoDecimalTrigTable[278] = Long(-71153)
        Self.noDecimalTan_NoDecimalTrigTable[279] = Long(-63137)
        Self.noDecimalTan_NoDecimalTrigTable[280] = Long(-56712)
        Self.noDecimalTan_NoDecimalTrigTable[281] = Long(-51445)
        Self.noDecimalTan_NoDecimalTrigTable[282] = Long(-47046)
        Self.noDecimalTan_NoDecimalTrigTable[283] = Long(-43314)
        Self.noDecimalTan_NoDecimalTrigTable[284] = Long(-40107)
        Self.noDecimalTan_NoDecimalTrigTable[285] = Long(-37320)
        Self.noDecimalTan_NoDecimalTrigTable[286] = Long(-34874)
        Self.noDecimalTan_NoDecimalTrigTable[287] = Long(-32708)
        Self.noDecimalTan_NoDecimalTrigTable[288] = Long(-30776)
        Self.noDecimalTan_NoDecimalTrigTable[289] = Long(-29042)
        Self.noDecimalTan_NoDecimalTrigTable[290] = Long(-27474)
        Self.noDecimalTan_NoDecimalTrigTable[291] = Long(-26050)
        Self.noDecimalTan_NoDecimalTrigTable[292] = Long(-24750)
        Self.noDecimalTan_NoDecimalTrigTable[293] = Long(-23558)
        Self.noDecimalTan_NoDecimalTrigTable[294] = Long(-22460)
        Self.noDecimalTan_NoDecimalTrigTable[295] = Long(-21445)
        Self.noDecimalTan_NoDecimalTrigTable[296] = Long(-20503)
        Self.noDecimalTan_NoDecimalTrigTable[297] = Long(-19626)
        Self.noDecimalTan_NoDecimalTrigTable[298] = Long(-18807)
        Self.noDecimalTan_NoDecimalTrigTable[299] = Long(-18040)
        Self.noDecimalTan_NoDecimalTrigTable[300] = Long(-17320)
        Self.noDecimalTan_NoDecimalTrigTable[301] = Long(-16642)
        Self.noDecimalTan_NoDecimalTrigTable[302] = Long(-16003)
        Self.noDecimalTan_NoDecimalTrigTable[303] = Long(-15398)
        Self.noDecimalTan_NoDecimalTrigTable[304] = Long(-14825)
        Self.noDecimalTan_NoDecimalTrigTable[305] = Long(-14281)
        Self.noDecimalTan_NoDecimalTrigTable[306] = Long(-13763)
        Self.noDecimalTan_NoDecimalTrigTable[307] = Long(-13270)
        Self.noDecimalTan_NoDecimalTrigTable[308] = Long(-12799)
        Self.noDecimalTan_NoDecimalTrigTable[309] = Long(-12348)
        Self.noDecimalTan_NoDecimalTrigTable[310] = Long(-11917)
        Self.noDecimalTan_NoDecimalTrigTable[311] = Long(-11503)
        Self.noDecimalTan_NoDecimalTrigTable[312] = Long(-11106)
        Self.noDecimalTan_NoDecimalTrigTable[313] = Long(-10723)
        Self.noDecimalTan_NoDecimalTrigTable[314] = Long(-10355)
        Self.noDecimalTan_NoDecimalTrigTable[315] = Long(-10000)
        Self.noDecimalTan_NoDecimalTrigTable[316] = Long(-9656)
        Self.noDecimalTan_NoDecimalTrigTable[317] = Long(-9325)
        Self.noDecimalTan_NoDecimalTrigTable[318] = Long(-9004)
        Self.noDecimalTan_NoDecimalTrigTable[319] = Long(-8692)
        Self.noDecimalTan_NoDecimalTrigTable[320] = Long(-8390)
        Self.noDecimalTan_NoDecimalTrigTable[321] = Long(-8097)
        Self.noDecimalTan_NoDecimalTrigTable[322] = Long(-7812)
        Self.noDecimalTan_NoDecimalTrigTable[323] = Long(-7535)
        Self.noDecimalTan_NoDecimalTrigTable[324] = Long(-7265)
        Self.noDecimalTan_NoDecimalTrigTable[325] = Long(-7002)
        Self.noDecimalTan_NoDecimalTrigTable[326] = Long(-6745)
        Self.noDecimalTan_NoDecimalTrigTable[327] = Long(-6494)
        Self.noDecimalTan_NoDecimalTrigTable[328] = Long(-6248)
        Self.noDecimalTan_NoDecimalTrigTable[329] = Long(-6008)
        Self.noDecimalTan_NoDecimalTrigTable[330] = Long(-5773)
        Self.noDecimalTan_NoDecimalTrigTable[331] = Long(-5543)
        Self.noDecimalTan_NoDecimalTrigTable[332] = Long(-5317)
        Self.noDecimalTan_NoDecimalTrigTable[333] = Long(-5095)
        Self.noDecimalTan_NoDecimalTrigTable[334] = Long(-4877)
        Self.noDecimalTan_NoDecimalTrigTable[335] = Long(-4663)
        Self.noDecimalTan_NoDecimalTrigTable[336] = Long(-4452)
        Self.noDecimalTan_NoDecimalTrigTable[337] = Long(-4244)
        Self.noDecimalTan_NoDecimalTrigTable[338] = Long(-4040)
        Self.noDecimalTan_NoDecimalTrigTable[339] = Long(-3838)
        Self.noDecimalTan_NoDecimalTrigTable[340] = Long(-3639)
        Self.noDecimalTan_NoDecimalTrigTable[341] = Long(-3443)
        Self.noDecimalTan_NoDecimalTrigTable[342] = Long(-3249)
        Self.noDecimalTan_NoDecimalTrigTable[343] = Long(-3057)
        Self.noDecimalTan_NoDecimalTrigTable[344] = Long(-2867)
        Self.noDecimalTan_NoDecimalTrigTable[345] = Long(-2679)
        Self.noDecimalTan_NoDecimalTrigTable[346] = Long(-2493)
        Self.noDecimalTan_NoDecimalTrigTable[347] = Long(-2308)
        Self.noDecimalTan_NoDecimalTrigTable[348] = Long(-2125)
        Self.noDecimalTan_NoDecimalTrigTable[349] = Long(-1943)
        Self.noDecimalTan_NoDecimalTrigTable[350] = Long(-1763)
        Self.noDecimalTan_NoDecimalTrigTable[351] = Long(-1583)
        Self.noDecimalTan_NoDecimalTrigTable[352] = Long(-1405)
        Self.noDecimalTan_NoDecimalTrigTable[353] = Long(-1227)
        Self.noDecimalTan_NoDecimalTrigTable[354] = Long(-1051)
        Self.noDecimalTan_NoDecimalTrigTable[355] = Long(-874)
        Self.noDecimalTan_NoDecimalTrigTable[356] = Long(-699)
        Self.noDecimalTan_NoDecimalTrigTable[357] = Long(-524)
        Self.noDecimalTan_NoDecimalTrigTable[358] = Long(-349)
        Self.noDecimalTan_NoDecimalTrigTable[359] = Long(-174)
        Self.noDecimalTan_NoDecimalTrigTable[0] = Long(-174)
        Return Self
    End Method
    

    Method sin:Long(angle_l:Int)
        Return Self.noDecimalSin_NoDecimalTrigTable[angle_l]
    End Method
    

    Method cos:Long(angle_l:Int)
        Return Self.noDecimalCos_NoDecimalTrigTable[angle_l]
    End Method
    

    Method tan:Long(angle_l:Int)
        Return Self.noDecimalTan_NoDecimalTrigTable[angle_l]
    End Method
    

    Method antiTan:Int(dx:Int, dy:Int)
        Local MAX_VALUE:Long = (Long(JInteger_S.jc().MAX_VALUE))
        Local MIN_VALUE:Long = (Long(JInteger_S.jc().MIN_VALUE))
        Local ratio:Long = (MAX_VALUE - 1:Long)
        If dy <> 0 Then
            Local dxl:Long = (Long(dx))
            ratio = (Long(Self.SCALE) * dxl) / JR.nzL(Long(dy))
            If (dx <= 0) And (dy < 0) Then
                ratio = Self.mathUtil_NoDecimalTrigTable_t.abslong(ratio)
            End If
        End If
        If ((dx >= 0) And (dy < 0)) Then
            If 1 Then
                Local index:Int = 180
                #jl4
                While index > 90
                If ratio <= Self.noDecimalTan_NoDecimalTrigTable[index] Then
                    If ratio > Self.noDecimalTan_NoDecimalTrigTable[index - 1] Then
                        Return (JR.toShort(Int(index)))
                    ElseIf (Self.noDecimalTan_NoDecimalTrigTable[index - 1] = MAX_VALUE) And (ratio > MIN_VALUE) Then
                        Return (JR.toShort(Int(index)))
                    End If
                End If
                    index :- 1
                Wend
            End If
        ElseIf ((dx < 0) And (dy <= 0)) Then
            If 1 Then
                Local index:Int = 270
                #jl3
                While index > 180
                If (ratio < Self.noDecimalTan_NoDecimalTrigTable[index]) And (ratio >= Self.noDecimalTan_NoDecimalTrigTable[index - 1]) Then
                    Return (JR.toShort(Int(index)))
                End If
                    index :- 1
                Wend
            End If
        ElseIf ((dx < 0) And (dy > 0)) Then
            If 1 Then
                Local index:Int = (Self.noDecimalTan_NoDecimalTrigTable.Length - 1)
                #jl2
                While index > 270
                If ratio < Self.noDecimalTan_NoDecimalTrigTable[index] Then
                    If ratio >= Self.noDecimalTan_NoDecimalTrigTable[index - 1] Then
                        Return (JR.toShort(Int(index)))
                    ElseIf (Self.noDecimalTan_NoDecimalTrigTable[index - 1] = MAX_VALUE) And (ratio >= MIN_VALUE) Then
                        Return (JR.toShort(Int(index)))
                    End If
                End If
                    index :- 1
                Wend
            End If
        ElseIf ((dx >= 0) And (dy >= 0)) Then
            If 1 Then
                Local index:Int = 90
                #jl1
                While index > 0
                If (ratio < Self.noDecimalTan_NoDecimalTrigTable[index]) And (ratio >= Self.noDecimalTan_NoDecimalTrigTable[index - 1]) Then
                    Return (JR.toShort(Int(index)))
                End If
                    index :- 1
                Wend
            End If
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Invalid Ratio: ")
        stringBuffer.appendlong(ratio)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(PositionStrings_S.getInstance().DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(PositionStrings_S.getInstance().DX_LABEL)
        stringBuffer.appendint(dy)
        Throw New Exception.jinit_Exception(stringBuffer.toString())
    End Method
    

    Method antiTanDebug:Int(screenX:Int, screenY:Int, targetX:Int, targetY:Int)
        Local METHOD_NAME:String = "antiTanDebug"
        Local TARGET_ANGLE:String = " Targeting angle: "
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        PreLogUtil_S.put(stringMaker_l.append("screenX: ").appendint(screenX).append(" screenY: ").appendint(screenY).append(" targetX: ").appendint(targetX).append(" targetY: ").appendint(targetY).toString(), Self, METHOD_NAME)
        Local targetX2:Int = -targetX
        Local targetY2:Int = -targetY
        Local screenX2:Int = -screenX
        Local screenY2:Int = -screenY
        Local dx:Int[] = New Int[4]
        dx[0] = (screenX - targetX)
        dx[1] = (screenX - targetX2)
        dx[2] = (screenX2 - targetX)
        dx[3] = (screenX2 - targetX2)
        Local dy:Int[] = New Int[4]
        dy[0] = (screenY - targetY)
        dy[1] = (screenY - targetY2)
        dy[2] = (screenY2 - targetY)
        dy[3] = (screenY2 - targetY2)
        Local angleOfTarget:Int = 0
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Local angle_l:Angle
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < dx.Length
            If 1 Then
                Local index2:Int = 0
                #jl6
                While index2 < dy.Length
                angleOfTarget = Self.antiTan(dx[index], dy[index2])
                angle_l = angleFactory_l.getAt(angleOfTarget)
                stringMaker_l.delete_(0, stringMaker_l.length())
                PreLogUtil_S.put(stringMaker_l.append(CommonLabels_S.getInstance().INDEX_LABEL).appendint(index).append(" index2: ").appendint(index2).append(PositionStrings_S.getInstance().DX_LABEL).appendint(dx[index]).append(PositionStrings_S.getInstance().DY_LABEL).appendint(dy[index2]).append(TARGET_ANGLE).appendshort(angleOfTarget).append(CommonSeps_S.getInstance().EQUALS).appendshort(angle_l.getValue()).toString(), Self, METHOD_NAME)
                    index2 :+ 1
                Wend
            End If
                index :+ 1
            Wend
        End If
        angleOfTarget = Self.antiTan(dx[0], dy[0])
        Return angleOfTarget
    End Method
End Type

Type NoDecimalTrigTable_S
    Global jinst:NoDecimalTrigTable_S
    Field instance:NoDecimalTrigTable

    Function jc:NoDecimalTrigTable_S()
        If jinst = Null Then
            jinst = New NoDecimalTrigTable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoDecimalTrigTable.jinit_NoDecimalTrigTable()
    End Method
    

    Function getInstance:NoDecimalTrigTable()
        Return NoDecimalTrigTable_S.jc().instance
    End Function
End Type


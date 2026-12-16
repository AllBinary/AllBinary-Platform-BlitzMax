' Generated Code Do Not Modify
' package org.allbinary.emulator.device
' juses Font StringUtil AvianUtil

Type TrueTypeFontUtilBase Extends JObject
    Field shortPattern:String
    Field patternAsBytes_TrueTypeFontUtilBase:Int[]
    Field pattern_t:String
    Field charArray:Int[]
    Field _characterWidth:Int[]
    Field characterArray:Int[]
    Field size:Int
    Field lastCapIndex:Int
    Field currentFont:Font
    Field scale:Int
    Field CELLS_PER_ROW:Int
    Field fontSize:Int
    Field baseCharWidth:Int
    Field cellSize:Int
    Field textureSize:Int
    Field actualCellsPerRow:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrueTypeFontUtilBase()
        Self.patternAsBytes_TrueTypeFontUtilBase = [Int(32), Int(48), Int(49), Int(50), Int(51), Int(52), Int(53), Int(54), Int(55), Int(56), Int(57), Int(65), Int(66), Int(32), Int(32), Int(32), Int(67), Int(68), Int(69), Int(70), Int(71), Int(72), Int(73), Int(74), Int(75), Int(76), Int(77), Int(78), Int(79), Int(32), Int(32), Int(32), Int(80), Int(81), Int(82), Int(83), Int(84), Int(85), Int(86), Int(87), Int(88), Int(89), Int(90), Int(97), Int(98), Int(32), Int(32), Int(32), Int(99), Int(100), Int(101), Int(102), Int(103), Int(104), Int(105), Int(106), Int(107), Int(108), Int(109), Int(110), Int(111), Int(32), Int(32), Int(32), Int(112), Int(113), Int(114), Int(115), Int(116), Int(117), Int(118), Int(119), Int(120), Int(121), Int(122), Int(46), Int(63), Int(32), Int(32), Int(32), Int(33), Int(36), Int(37), Int(96), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-84))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-84))), Int(34), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-93))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-93))), Int(94), Int(38), Int(42), Int(40), Int(32), Int(32), Int(32), Int(41), Int(95), Int(43), Int(45), Int(61), Int(91), Int(93), Int(123), Int(125), Int(59), Int(39), Int(35), Int(58), Int(32), Int(32), Int(32), Int(64), Int(126), Int(44), Int(47), Int(60), Int(62), Int(92), Int(124), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-82))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-82))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-87))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-87)))]
        Self.pattern_t = JR.newString(Self.patternAsBytes_TrueTypeFontUtilBase)
        Self.charArray = [Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($6f), Int($50), Int($56), Int($6b), Int($51), Int($52), Int($5a), Int($6a), Int($5c), Int($60), Int($5b), Int($62), Int($72), Int($63), Int($4b), Int($73), Int($1), Int($2), Int($3), Int($4), Int($5), Int($6), Int($7), Int($8), Int($9), Int($a), Int($6c), Int($69), Int($74), Int($64), Int($75), Int($4c), Int($70), Int($b), Int($c), Int($10), Int($11), Int($12), Int($13), Int($14), Int($15), Int($16), Int($17), Int($18), Int($19), Int($1a), Int($1b), Int($1c), Int($20), Int($21), Int($22), Int($23), Int($24), Int($25), Int($26), Int($27), Int($28), Int($29), Int($2a), Int($65), Int($76), Int($66), Int($59), Int($61), Int($53), Int($2b), Int($2c), Int($30), Int($31), Int($32), Int($33), Int($34), Int($35), Int($36), Int($37), Int($38), Int($39), Int($3a), Int($3b), Int($3c), Int($40), Int($41), Int($42), Int($43), Int($44), Int($45), Int($46), Int($47), Int($48), Int($49), Int($4a), Int($67), Int($77), Int($68), Int($71), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($58), Int($0), Int($0), Int($0), Int($0), Int($0), Int($7b), Int($0), Int($0), Int($55), Int($0), Int($79), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0), Int($0)]
        Self._characterWidth = New Int[(Self.pattern_t).Length]
        Self.characterArray = New Int[1]
        Self.size = (Self.pattern_t).Length
        Self.lastCapIndex = JR.indexOf(Self.pattern_t, Chr(Asc("Z")))
        Self.currentFont = Font_S.getDefaultFont()
    End Method
    

    Method jinit_TrueTypeFontUtilBase:TrueTypeFontUtilBase(scale:Int)
        Self.jfields_TrueTypeFontUtilBase()
        Local shortPattern:String = StringUtil_S.getInstance().EMPTY_STRING
        If AvianUtil_S.isAvian() Then
            Local shortPatterAsByteArray:Int[] = [Int(32), Int(48), Int(49), Int(50), Int(51), Int(52), Int(53), Int(54), Int(55), Int(56), Int(57), Int(65), Int(66), Int(67), Int(68), Int(69), Int(70), Int(71), Int(72), Int(73), Int(74), Int(75), Int(76), Int(77), Int(78), Int(79), Int(80), Int(81), Int(82), Int(83), Int(84), Int(85), Int(86), Int(87), Int(88), Int(89), Int(90), Int(97), Int(98), Int(99), Int(100), Int(101), Int(102), Int(103), Int(104), Int(105), Int(106), Int(107), Int(108), Int(109), Int(110), Int(111), Int(112), Int(113), Int(114), Int(115), Int(116), Int(117), Int(118), Int(119), Int(120), Int(121), Int(122), Int(46), Int(63), Int(33), Int(36), Int(37), Int(96), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-84))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-84))), Int(34), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-93))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-93))), Int(94), Int(38), Int(42), Int(40), Int(41), Int(95), Int(43), Int(45), Int(61), Int(91), Int(93), Int(123), Int(125), Int(59), Int(39), Int(35), Int(58), Int(64), Int(126), Int(44), Int(47), Int(60), Int(62), Int(92), Int(124), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-82))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-82))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-87))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-87)))]
            shortPattern = JR.newString(shortPatterAsByteArray)
        Else
            Local shortPatterAsByteArray:Int[] = [Int(32), Int(48), Int(49), Int(50), Int(51), Int(52), Int(53), Int(54), Int(55), Int(56), Int(57), Int(65), Int(66), Int(67), Int(68), Int(69), Int(70), Int(71), Int(72), Int(73), Int(74), Int(75), Int(76), Int(77), Int(78), Int(79), Int(80), Int(81), Int(82), Int(83), Int(84), Int(85), Int(86), Int(87), Int(88), Int(89), Int(90), Int(97), Int(98), Int(99), Int(100), Int(101), Int(102), Int(103), Int(104), Int(105), Int(106), Int(107), Int(108), Int(109), Int(110), Int(111), Int(112), Int(113), Int(114), Int(115), Int(116), Int(117), Int(118), Int(119), Int(120), Int(121), Int(122), Int(46), Int(63), Int(33), Int(36), Int(37), Int(96), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-84))), Int(34), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-93))), Int(94), Int(38), Int(42), Int(40), Int(41), Int(95), Int(43), Int(45), Int(61), Int(91), Int(93), Int(123), Int(125), Int(59), Int(39), Int(35), Int(58), Int(64), Int(126), Int(44), Int(47), Int(60), Int(62), Int(92), Int(124), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-82))), Int(JR.toByte(Int(-62))), Int(JR.toByte(Int(-87)))]
            shortPattern = JR.newString(shortPatterAsByteArray)
        End If
        Self.shortPattern = shortPattern
        Self.scale = scale
        Self.CELLS_PER_ROW = 16
        Self.fontSize = (20 + 6) * Self.scale
        Self.baseCharWidth = Self.fontSize + (6 * Self.scale)
        Self.cellSize = Self.fontSize + (6 * Self.scale)
        Self.textureSize = Self.getAsTextureSize(Self.CELLS_PER_ROW * Self.cellSize)
        Self.actualCellsPerRow = Self.textureSize / JR.nzI(Self.cellSize)
        Return Self
    End Method
    

    Method getAsTextureSize:Int(textureSize:Int)
        If textureSize <= 64 Then
            textureSize = 64
        ElseIf textureSize <= 128 Then
            textureSize = 128
        ElseIf textureSize <= 256 Then
            textureSize = 256
        ElseIf textureSize <= 512 Then
            textureSize = 512
        ElseIf textureSize <= 1024 Then
            textureSize = 1024
        End If
        Return textureSize
    End Method
    

    Method getCellSize:Int(cellSize:Int)
        If cellSize <= 16 Then
            cellSize = 16
        ElseIf cellSize <= 32 Then
            cellSize = 32
        ElseIf cellSize <= 64 Then
            cellSize = 64
        ElseIf cellSize <= 128 Then
            cellSize = 128
        ElseIf cellSize <= 256 Then
            cellSize = 256
        End If
        Return cellSize
    End Method
    

    Method getYOffset:Int()
        Return ((Self.scale - 1) * Self.cellSize)
    End Method
End Type

Type TrueTypeFontUtilBase_S
    Global jinst:TrueTypeFontUtilBase_S

    Function jc:TrueTypeFontUtilBase_S()
        If jinst = Null Then
            jinst = New TrueTypeFontUtilBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


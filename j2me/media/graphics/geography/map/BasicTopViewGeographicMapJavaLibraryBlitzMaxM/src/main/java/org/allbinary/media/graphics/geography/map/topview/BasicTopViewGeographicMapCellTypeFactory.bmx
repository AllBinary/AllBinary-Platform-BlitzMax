' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.topview
' juses GeographicMapCellTypeFactory BasicTopViewGeographicMapCellType CommonStrings BasicTopViewGeographicMapStrings GeographicMapCellType RaceTrackGeographicMapCellType HashtableUtil BasicArrayList ABHashtable StringMaker

Type BasicTopViewGeographicMapCellTypeFactory Extends GeographicMapCellTypeFactory
    Field BLOCK_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field OFF_MAP_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field FLOOR_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field DOOR_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field STAIRS_UP_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field STAIRS_DOWN_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field OTHER_CELL_TYPE:BasicTopViewGeographicMapCellType
    Field maxTileId_BasicTopViewGeographicMapCellTypeFactory:Int
    

    Method jinit_BasicTopViewGeographicMapCellTypeFactory:BasicTopViewGeographicMapCellTypeFactory(tileTypeToTileIdsMap:ABHashtable, maxTileId:Int)
        Self.jinit_GeographicMapCellTypeFactory()
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.CONSTRUCTOR_t)
        Self.maxTileId_BasicTopViewGeographicMapCellTypeFactory = maxTileId
        Local basicTopViewGeographicMapStrings_l:BasicTopViewGeographicMapStrings = BasicTopViewGeographicMapStrings(BasicTopViewGeographicMapStrings_S.getInstance())
        Local geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory = GeographicMapCellTypeFactory(GeographicMapCellTypeFactory_S.getInstance())
        Local geographicMapCellTypeArray:GeographicMapCellType[] = geographicMapCellTypeFactory_l.getGeographicMapCellTypeArray()
        Local type_:Int = 0
        If geographicMapCellTypeArray[type_] = Null Then
            New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType(CommonStrings_S.getInstance().UNKNOWN, type_, 999, 0)
        Else
        End If
        Local BLOCK_CELL_TYPE:BasicTopViewGeographicMapCellType = BasicTopViewGeographicMapCellType(BasicTopViewGeographicMapCellType_S.createType(basicTopViewGeographicMapStrings_l.DEFAULT_, 1, 1))
        Local OFF_MAP_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local FLOOR_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local DOOR_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local STAIRS_UP_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local STAIRS_DOWN_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local OTHER_CELL_TYPE:BasicTopViewGeographicMapCellType = BLOCK_CELL_TYPE
        Local keyArray:Object[] = HashtableUtil_S.getInstance().getKeysAsArray(tileTypeToTileIdsMap)
        Local size:Int = keyArray.Length
        Local idsWithTypeList:BasicArrayList
        Local key:String = ""
        Local basicPlatormGeographicMapCellType:BasicTopViewGeographicMapCellType
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            key = String(keyArray[index])
            idsWithTypeList = BasicArrayList(tileTypeToTileIdsMap.get(key))
            If (key = basicTopViewGeographicMapStrings_l.WALL) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.WALL, idsWithTypeList, 1000)
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.OFF_MAP) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.OFF_MAP, idsWithTypeList, 1001)
                OFF_MAP_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.FLOOR) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.FLOOR, idsWithTypeList, 1)
                FLOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.DOOR) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.DOOR, idsWithTypeList, 1)
                DOOR_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.STAIRS_UP) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.STAIRS_UP, idsWithTypeList, 1)
                STAIRS_UP_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.STAIRS_DOWN) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.STAIRS_DOWN, idsWithTypeList, 1)
                STAIRS_DOWN_CELL_TYPE = basicPlatormGeographicMapCellType
            ElseIf (key = basicTopViewGeographicMapStrings_l.OTHER) Then
                basicPlatormGeographicMapCellType = New BasicTopViewGeographicMapCellType.jinit_BasicTopViewGeographicMapCellType(basicTopViewGeographicMapStrings_l.OTHER, idsWithTypeList, 1)
                OTHER_CELL_TYPE = basicPlatormGeographicMapCellType
            End If
                index :+ 1
            Wend
        End If
        Self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        Self.OFF_MAP_CELL_TYPE = OFF_MAP_CELL_TYPE
        Self.FLOOR_CELL_TYPE = FLOOR_CELL_TYPE
        Self.DOOR_CELL_TYPE = DOOR_CELL_TYPE
        Self.STAIRS_UP_CELL_TYPE = STAIRS_UP_CELL_TYPE
        Self.STAIRS_DOWN_CELL_TYPE = STAIRS_DOWN_CELL_TYPE
        Self.OTHER_CELL_TYPE = OTHER_CELL_TYPE
        type_ = Self.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 1
        If geographicMapCellTypeArray[type_] = Null Then
            New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType(commonStrings_l.START, type_, 1, 0)
        Else
        End If
        type_ = Self.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 2
        If geographicMapCellTypeArray[type_] = Null Then
            New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType(commonStrings_l.START, type_, 1, 0)
        Else
        End If
        Return Self
    End Method
    

    Method getStartType:Int()
        Return (Self.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 1)
    End Method
    

    Method getEndType:Int()
        Return (Self.maxTileId_BasicTopViewGeographicMapCellTypeFactory - 2)
    End Method
    

    Method getEmptyType:Int()
        Return Self.FLOOR_CELL_TYPE.getTypes()[0]
    End Method
    

    Method isPath:Int(cellType:GeographicMapCellType)
        If Self.FLOOR_CELL_TYPE.isType(cellType) Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("key: WALL/BLOCK_CELL_TYPE: ").append(Self.BLOCK_CELL_TYPE.toString()).append("key: FLOOR_CELL_TYPE: ").append(Self.FLOOR_CELL_TYPE.toString()).append("key: OTHER_CELL_TYPE: ").append(Self.OTHER_CELL_TYPE.toString()).append("key: OFF_MAP_CELL_TYPE: ").append(Self.OFF_MAP_CELL_TYPE.toString()).append("key: DOOR_CELL_TYPE: ").append(Self.DOOR_CELL_TYPE.toString()).append("key: STAIRS_DOWN_CELL_TYPE: ").append(Self.STAIRS_DOWN_CELL_TYPE.toString()).append("key: STAIRS_UP_CELL_TYPE: ").append(Self.STAIRS_UP_CELL_TYPE.toString()).toString()
    End Method
End Type

Type BasicTopViewGeographicMapCellTypeFactory_S
    Global jinst:BasicTopViewGeographicMapCellTypeFactory_S

    Function jc:BasicTopViewGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New BasicTopViewGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


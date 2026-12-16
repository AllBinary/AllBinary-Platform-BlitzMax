' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.platform
' juses GeographicMapCellTypeFactory EnumerationUtil BasicPlatormGeographicMapCellType CommonStrings GeographicMapCellType Enumeration BasicArrayList ABHashtable

Type BasicPlatormGeographicMapCellTypeFactory Extends GeographicMapCellTypeFactory
    Field enumerationUtil_BasicPlatormGeographicMapCellTypeFactory_t:EnumerationUtil
    Field BLOCK_CELL_TYPE:BasicPlatormGeographicMapCellType
    Field JUMP_THRU_CELL_TYPE:BasicPlatormGeographicMapCellType
    Field LADDER_CELL_TYPE:BasicPlatormGeographicMapCellType
    Field maxTileId_BasicPlatormGeographicMapCellTypeFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicPlatormGeographicMapCellTypeFactory()
        Self.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory_t = EnumerationUtil_S.getInstance()
    End Method
    

    Method jinit_BasicPlatormGeographicMapCellTypeFactory:BasicPlatormGeographicMapCellTypeFactory(tileTypeToTileIdsMap:ABHashtable, maxTileId:Int)
        Self.jinit_GeographicMapCellTypeFactory()
        Self.jfields_BasicPlatormGeographicMapCellTypeFactory()
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        Self.logUtil_t.putF(commonStrings_l.START, Self, commonStrings_l.INIT)
        Self.maxTileId_BasicPlatormGeographicMapCellTypeFactory = maxTileId
        New GeographicMapCellType.jinit_GeographicMapCellType(0, 0)
        Local BLOCK_CELL_TYPE:BasicPlatormGeographicMapCellType = BasicPlatormGeographicMapCellType(BasicPlatormGeographicMapCellType_S.createType(1))
        Local JUMP_THRU_CELL_TYPE:BasicPlatormGeographicMapCellType = BLOCK_CELL_TYPE
        Local LADDER_CELL_TYPE:BasicPlatormGeographicMapCellType = BLOCK_CELL_TYPE
        Local PLATFORM:String = "Platform"
        Local JUMP_TRHU:String = "JumpThru"
        Local LADDER:String = "Ladder"
        Local enumeration_l:Enumeration = tileTypeToTileIdsMap.keys()
        Local idsWithTypeList:BasicArrayList
        Local key:String = ""
        Local basicPlatormGeographicMapCellType_l:BasicPlatormGeographicMapCellType
        #jl1
        While Self.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory_t.hasMoreElements(enumeration_l)
            key = String(Self.enumerationUtil_BasicPlatormGeographicMapCellTypeFactory_t.nextElement(enumeration_l))
            Self.logUtil_t.putF(key, Self, commonStrings_l.INIT)
            idsWithTypeList = BasicArrayList(tileTypeToTileIdsMap.get(key))
            basicPlatormGeographicMapCellType_l = New BasicPlatormGeographicMapCellType.jinit_BasicPlatormGeographicMapCellType(idsWithTypeList)
            If (key = PLATFORM) Then
                BLOCK_CELL_TYPE = basicPlatormGeographicMapCellType_l
            End If
            If (key = JUMP_TRHU) Then
                JUMP_THRU_CELL_TYPE = basicPlatormGeographicMapCellType_l
            End If
            If (key = LADDER) Then
                LADDER_CELL_TYPE = basicPlatormGeographicMapCellType_l
            End If
        Wend
        Self.BLOCK_CELL_TYPE = BLOCK_CELL_TYPE
        Self.JUMP_THRU_CELL_TYPE = JUMP_THRU_CELL_TYPE
        Self.LADDER_CELL_TYPE = LADDER_CELL_TYPE
        New GeographicMapCellType.jinit_GeographicMapCellType(Self.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 1, 0)
        New GeographicMapCellType.jinit_GeographicMapCellType(Self.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 2, 0)
        Return Self
    End Method
    

    Method getStartType:Int()
        Return (Self.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 1)
    End Method
    

    Method getEndType:Int()
        Return (Self.maxTileId_BasicPlatormGeographicMapCellTypeFactory - 2)
    End Method
    

    Method getEmptyType:Int()
        Return 0
    End Method
    

    Method isPath:Int(cellType:GeographicMapCellType)
        If cellType.getType() = 0 Then
            Return True
        End If
        Return False
    End Method
End Type

Type BasicPlatormGeographicMapCellTypeFactory_S
    Global jinst:BasicPlatormGeographicMapCellTypeFactory_S

    Function jc:BasicPlatormGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New BasicPlatormGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


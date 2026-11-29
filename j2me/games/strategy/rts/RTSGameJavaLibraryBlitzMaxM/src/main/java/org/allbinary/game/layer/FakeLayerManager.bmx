' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses AllBinaryGameLayerManager GeographicMapCompositeInterface BasicGeographicMap GeographicMapCellType BasicColorFactory GameInfo

Type FakeLayerManager Extends AllBinaryGameLayerManager Implements GeographicMapCompositeInterface
    Field geographicMapInterfaceArray_FakeLayerManager:BasicGeographicMap[]
    Field cachedGeographicMapCellTypes_FakeLayerManager:GeographicMapCellType[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FakeLayerManager()
        Self.geographicMapInterfaceArray_FakeLayerManager = BasicGeographicMap_S.jc().NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
        Self.cachedGeographicMapCellTypes_FakeLayerManager = GeographicMapCellType_S.jc().NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY
    End Method
    

    Method jinit_FakeLayerManager:FakeLayerManager(gameInfo_l:GameInfo)
        Self.jinit_AllBinaryGameLayerManager(BasicColorFactory_S.getInstance().BLACK, BasicColorFactory_S.getInstance().WHITE, gameInfo_l)
        Self.jfields_FakeLayerManager()
        Return Self
    End Method
    

    Method getGeographicMapInterface:BasicGeographicMap[]()
        Return Self.geographicMapInterfaceArray_FakeLayerManager
    End Method
    

    Method setGeographicMapInterface(geographicMapInterfaceArray:BasicGeographicMap[])
        Self.geographicMapInterfaceArray_FakeLayerManager = geographicMapInterfaceArray
        Self.cachedGeographicMapCellTypes_FakeLayerManager = New GeographicMapCellType[Self.geographicMapInterfaceArray_FakeLayerManager.Length]
    End Method
    

    Method geographicMapCellTypeArray:GeographicMapCellType[]()
        Return Self.cachedGeographicMapCellTypes_FakeLayerManager
    End Method
End Type

Type FakeLayerManager_S
    Global jinst:FakeLayerManager_S

    Function jc:FakeLayerManager_S()
        If jinst = Null Then
            jinst = New FakeLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


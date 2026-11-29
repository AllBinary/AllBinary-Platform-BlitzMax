' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellPositionBaseFactory LogUtil StdUtil ABHashtable CommonStrings AllBinaryTiledLayer StringMaker BasicGeographicMapCellPositionFactory BasicGeographicMap Exception

Type GeographicMapCellPositionFactory Extends GeographicMapCellPositionBaseFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_GeographicMapCellPositionFactory:GeographicMapCellPositionFactory()
        Self.jinit_GeographicMapCellPositionBaseFactory()
        Self.jfields_GeographicMapCellPositionFactory()
        Return Self
    End Method
    

    Method getInstance:BasicGeographicMapCellPositionFactory(geographicMapInterface:BasicGeographicMap)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local geographicMapCellPositionFactoryCanBeNull:Object = GeographicMapCellPositionFactory_S.jc().hashtable.get(allBinaryTiledLayer_l.getDataId())
        If geographicMapCellPositionFactoryCanBeNull = Null Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer_l.getDataId().intValue()).toString(), Self, commonStrings_l.GET_INSTANCE)
            geographicMapCellPositionFactoryCanBeNull = New BasicGeographicMapCellPositionFactory.jinit_BasicGeographicMapCellPositionFactory(geographicMapInterface)
            GeographicMapCellPositionFactory_S.jc().hashtable.put(allBinaryTiledLayer_l.getDataId(), geographicMapCellPositionFactoryCanBeNull)
            Return BasicGeographicMapCellPositionFactory(geographicMapCellPositionFactoryCanBeNull)
        Else
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer_l.getDataId().intValue()).toString(), Self, commonStrings_l.GET_INSTANCE)
            Return BasicGeographicMapCellPositionFactory(geographicMapCellPositionFactoryCanBeNull)
        End If
        Return Null
    End Method
End Type

Type GeographicMapCellPositionFactory_S
    Global jinst:GeographicMapCellPositionFactory_S
    Field hashtable:ABHashtable

    Function jc:GeographicMapCellPositionFactory_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashtable = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Function getHashtable:ABHashtable()
        Return GeographicMapCellPositionFactory_S.jc().hashtable
    End Function
End Type


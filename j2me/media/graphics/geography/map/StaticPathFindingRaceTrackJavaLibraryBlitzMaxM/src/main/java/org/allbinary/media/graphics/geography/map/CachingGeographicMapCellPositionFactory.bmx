' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses BasicGeographicMapCellPositionFactory BasicGeographicMap Exception GeographicMapCellPositionFactory ABHashtable CellPosition GeographicMapCellPosition

Type CachingGeographicMapCellPositionFactory Extends BasicGeographicMapCellPositionFactory
    

    Method jinit_CachingGeographicMapCellPositionFactory:CachingGeographicMapCellPositionFactory(geographicMapInterface:BasicGeographicMap)
        Self.jinit_BasicGeographicMapCellPositionFactory(geographicMapInterface)
        Return Self
    End Method
    

    Method createInstance:GeographicMapCellPosition(i_column:Int, i_row:Int, width:Int, height:Int)
        Local hashtable:ABHashtable = GeographicMapCellPositionFactory_S.getHashtable()
        Local cellPositionKey:String = CellPosition_S.toStringColRow(i_column, i_row)
        Local cellPositionCanBeNull:Object = hashtable.get(cellPositionKey)
        If cellPositionCanBeNull = Null Then
            cellPositionCanBeNull = Self.geographicMapCellPositionFactoryInterface_t.getInstance(Self.geographicMapInterface, i_column, i_row, Self.getColumns(), Self.getRows(), width, height)
            Self.geographicMapCellPositionArray[i_row][i_column] = GeographicMapCellPosition(cellPositionCanBeNull)
            hashtable.put(cellPositionKey, cellPositionCanBeNull)
        End If
        Return GeographicMapCellPosition(cellPositionCanBeNull)
    End Method
End Type

Type CachingGeographicMapCellPositionFactory_S
    Global jinst:CachingGeographicMapCellPositionFactory_S

    Function jc:CachingGeographicMapCellPositionFactory_S()
        If jinst = Null Then
            jinst = New CachingGeographicMapCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellPositionFactoryInterface GeographicMapCellPosition BasicGeographicMap

Type SimpleGeographicMapCellPositionFactory Extends JObject Implements GeographicMapCellPositionFactoryInterface

    Method jinit_SimpleGeographicMapCellPositionFactory:SimpleGeographicMapCellPositionFactory()
        Return Self
    End Method
    

    Method getInstance:GeographicMapCellPosition(geographicMapInterface:BasicGeographicMap, i_column:Int, i_row:Int, columns:Int, rows:Int, width:Int, height:Int)
        Return New GeographicMapCellPosition.jinit_GeographicMapCellPosition(i_column, i_row, columns, rows, width, height)
    End Method
End Type

Type SimpleGeographicMapCellPositionFactory_S
    Global jinst:SimpleGeographicMapCellPositionFactory_S
    Field NULL_GEOGRAPHIC_MAP_CELL_POSITION:GeographicMapCellPosition

    Function jc:SimpleGeographicMapCellPositionFactory_S()
        If jinst = Null Then
            jinst = New SimpleGeographicMapCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GEOGRAPHIC_MAP_CELL_POSITION = New GeographicMapCellPosition.jinit_GeographicMapCellPosition(-1, -1, -1, -1, -1, -1)
    End Method
End Type


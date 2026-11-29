' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellPosition BasicGeographicMap Exception

Interface GeographicMapCellPositionFactoryInterface
    Method getInstance:GeographicMapCellPosition(geographicMapInterface:BasicGeographicMap, i_column:Int, i_row:Int, columns:Int, rows:Int, width:Int, height:Int)
End Interface

Type GeographicMapCellPositionFactoryInterface_S
    Global jinst:GeographicMapCellPositionFactoryInterface_S

    Function jc:GeographicMapCellPositionFactoryInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses GeographicMapCellPosition BasicArrayList BasicGeographicMap Exception

Interface GeographicMapCellPositionAreaInterface
    Method getNextSurroundingGeographicMapCellPosition:GeographicMapCellPosition()
    Method getOccupyingGeographicMapCellPositionList:BasicArrayList()
    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
    Method update(geographicMapInterface:BasicGeographicMap)
End Interface

Type GeographicMapCellPositionAreaInterface_S
    Global jinst:GeographicMapCellPositionAreaInterface_S

    Function jc:GeographicMapCellPositionAreaInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionAreaInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


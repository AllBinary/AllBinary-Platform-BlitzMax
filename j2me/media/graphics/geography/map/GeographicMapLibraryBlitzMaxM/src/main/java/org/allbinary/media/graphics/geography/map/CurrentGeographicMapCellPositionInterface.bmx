' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellPosition

Interface CurrentGeographicMapCellPositionInterface
    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
End Interface

Type CurrentGeographicMapCellPositionInterface_S
    Global jinst:CurrentGeographicMapCellPositionInterface_S

    Function jc:CurrentGeographicMapCellPositionInterface_S()
        If jinst = Null Then
            jinst = New CurrentGeographicMapCellPositionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


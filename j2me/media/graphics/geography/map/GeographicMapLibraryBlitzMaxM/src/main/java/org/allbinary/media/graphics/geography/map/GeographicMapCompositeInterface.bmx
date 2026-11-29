' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellType BasicGeographicMap

Interface GeographicMapCompositeInterface
    Method geographicMapCellTypeArray:GeographicMapCellType[]()
    Method getGeographicMapInterface:BasicGeographicMap[]()
    Method setGeographicMapInterface(geographicMapInterface:BasicGeographicMap[])
End Interface

Type GeographicMapCompositeInterface_S
    Global jinst:GeographicMapCompositeInterface_S

    Function jc:GeographicMapCompositeInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


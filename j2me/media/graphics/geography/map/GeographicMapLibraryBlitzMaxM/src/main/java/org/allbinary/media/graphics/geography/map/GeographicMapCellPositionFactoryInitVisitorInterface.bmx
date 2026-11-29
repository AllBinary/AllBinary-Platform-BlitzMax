' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses AllBinaryTiledLayer GeographicMapCellPosition Exception

Interface GeographicMapCellPositionFactoryInitVisitorInterface
    Method visit(tiledLayer:AllBinaryTiledLayer, cellPosition:GeographicMapCellPosition)
End Interface

Type GeographicMapCellPositionFactoryInitVisitorInterface_S
    Global jinst:GeographicMapCellPositionFactoryInitVisitorInterface_S

    Function jc:GeographicMapCellPositionFactoryInitVisitorInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionFactoryInitVisitorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


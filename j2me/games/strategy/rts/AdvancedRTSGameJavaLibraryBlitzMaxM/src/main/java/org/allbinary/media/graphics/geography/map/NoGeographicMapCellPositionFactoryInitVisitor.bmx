' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses GeographicMapCellPositionFactoryInitVisitorInterface AllBinaryTiledLayer GeographicMapCellPosition Exception

Type NoGeographicMapCellPositionFactoryInitVisitor Extends JObject Implements GeographicMapCellPositionFactoryInitVisitorInterface

    Method jinit_NoGeographicMapCellPositionFactoryInitVisitor:NoGeographicMapCellPositionFactoryInitVisitor()
        Return Self
    End Method
    

    Method visit(tiledLayer:AllBinaryTiledLayer, cellPosition:GeographicMapCellPosition)
    End Method
End Type

Type NoGeographicMapCellPositionFactoryInitVisitor_S
    Global jinst:NoGeographicMapCellPositionFactoryInitVisitor_S

    Function jc:NoGeographicMapCellPositionFactoryInitVisitor_S()
        If jinst = Null Then
            jinst = New NoGeographicMapCellPositionFactoryInitVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


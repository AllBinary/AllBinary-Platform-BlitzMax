' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses GeographicMapCellPositionFactoryInitVisitorInterface GeologicalGeographicMapCellPosition AllBinaryTiledLayer GeographicMapCellPosition Exception

Type GeologicalGeographicMapCellPositionFactoryInitVisitor Extends JObject Implements GeographicMapCellPositionFactoryInitVisitorInterface

    Method jinit_GeologicalGeographicMapCellPositionFactoryInitVisitor:GeologicalGeographicMapCellPositionFactoryInitVisitor()
        Return Self
    End Method
    

    Method visit(tiledLayer:AllBinaryTiledLayer, cellPosition:GeographicMapCellPosition)
        Local geologicalGeographicMapCellPosition_l:GeologicalGeographicMapCellPosition = (GeologicalGeographicMapCellPosition(cellPosition))
        geologicalGeographicMapCellPosition_l.getGeologicalResource().init()
    End Method
End Type

Type GeologicalGeographicMapCellPositionFactoryInitVisitor_S
    Global jinst:GeologicalGeographicMapCellPositionFactoryInitVisitor_S

    Function jc:GeologicalGeographicMapCellPositionFactoryInitVisitor_S()
        If jinst = Null Then
            jinst = New GeologicalGeographicMapCellPositionFactoryInitVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


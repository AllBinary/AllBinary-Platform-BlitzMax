' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses GeographicMapCellPositionFactoryInterface AllBinaryTiledLayer MyRandomFactory GeologicalGeographicMapCellPosition GeologicalResource GeographicMapCellPosition BasicGeographicMap Exception

Type GeologicalGeographicMapCellPositionFactory Extends JObject Implements GeographicMapCellPositionFactoryInterface
    Field resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory:Int[]
    

    Method jinit_GeologicalGeographicMapCellPositionFactory:GeologicalGeographicMapCellPositionFactory(resourcePerMapCellType:Int[])
        Self.resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory = resourcePerMapCellType
        Return Self
    End Method
    

    Method getInstance:GeographicMapCellPosition(geographicMapInterface:BasicGeographicMap, i_column:Int, i_row:Int, columns:Int, rows:Int, width:Int, height:Int)
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local resources:Int = JR.ptrI(Self.resourcePerMapCellType_GeologicalGeographicMapCellPositionFactory, tiledLayer.getCell(i_column, i_row))[0] + MyRandomFactory_S.getInstance().getAbsoluteNextInt(1000)
        Return New GeologicalGeographicMapCellPosition.jinit_GeologicalGeographicMapCellPosition(i_column, i_row, columns, rows, width, height, New GeologicalResource.jinit_GeologicalResource(resources))
    End Method
End Type

Type GeologicalGeographicMapCellPositionFactory_S
    Global jinst:GeologicalGeographicMapCellPositionFactory_S

    Function jc:GeologicalGeographicMapCellPositionFactory_S()
        If jinst = Null Then
            jinst = New GeologicalGeographicMapCellPositionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


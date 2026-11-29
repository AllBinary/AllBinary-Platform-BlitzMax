' Generated Code Do Not Modify
' package org.allbinary.game.layer.geological.resources
' juses GeographicMapCellPosition GeologicalResource Exception

Type GeologicalGeographicMapCellPosition Extends GeographicMapCellPosition
    Field geologicalResource_GeologicalGeographicMapCellPosition_t:GeologicalResource
    

    Method jinit_GeologicalGeographicMapCellPosition:GeologicalGeographicMapCellPosition(column:Int, row:Int, columns:Int, rows:Int, width:Int, height:Int, geologicalResource_l:GeologicalResource)
        Self.jinit_GeographicMapCellPosition(column, row, columns, rows, width, height)
        Self.geologicalResource_GeologicalGeographicMapCellPosition_t = geologicalResource_l
        Return Self
    End Method
    

    Method getGeologicalResource:GeologicalResource()
        Return Self.geologicalResource_GeologicalGeographicMapCellPosition_t
    End Method
End Type

Type GeologicalGeographicMapCellPosition_S
    Global jinst:GeologicalGeographicMapCellPosition_S

    Function jc:GeologicalGeographicMapCellPosition_S()
        If jinst = Null Then
            jinst = New GeologicalGeographicMapCellPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


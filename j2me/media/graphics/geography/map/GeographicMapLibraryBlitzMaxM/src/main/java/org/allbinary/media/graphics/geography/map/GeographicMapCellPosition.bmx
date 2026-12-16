' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses CellPosition GPoint PointFactory

Type GeographicMapCellPosition Extends CellPosition
    Field point_GeographicMapCellPosition:GPoint
    Field midPoint_GeographicMapCellPosition:GPoint
    

    Method jinit_GeographicMapCellPosition:GeographicMapCellPosition(column:Int, row:Int, columns:Int, rows:Int, width:Int, height:Int)
        Self.jinit_CellPosition(column, row, columns, rows)
        Local x:Int = Self.getColumn() * width
        Local y:Int = Self.getRow() * height
        Local pointFactory_l:PointFactory = PointFactory(PointFactory_S.getInstance())
        Self.point_GeographicMapCellPosition = pointFactory_l.createXY(x, y)
        Self.midPoint_GeographicMapCellPosition = pointFactory_l.createXY(x + (width Sar 1), y + (height Sar 1))
        Return Self
    End Method
    

    Method getPoint:GPoint()
        Return Self.point_GeographicMapCellPosition
    End Method
    

    Method getMidPoint:GPoint()
        Return Self.midPoint_GeographicMapCellPosition
    End Method
    

    Method setMidPoint(midPoint:GPoint)
        Self.midPoint_GeographicMapCellPosition = midPoint
    End Method
End Type

Type GeographicMapCellPosition_S
    Global jinst:GeographicMapCellPosition_S

    Function jc:GeographicMapCellPosition_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


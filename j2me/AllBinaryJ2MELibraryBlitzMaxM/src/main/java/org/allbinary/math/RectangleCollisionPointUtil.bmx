' Generated Code Do Not Modify
' package org.allbinary.math
' juses RectangleCollisionUtil GPoint BasicArrayList

Type RectangleCollisionPointUtil Extends JObject
    

    Method jinit_RectangleCollisionPointUtil:RectangleCollisionPointUtil()
        Return Self
    End Method
End Type

Type RectangleCollisionPointUtil_S
    Global jinst:RectangleCollisionPointUtil_S

    Function jc:RectangleCollisionPointUtil_S()
        If jinst = Null Then
            jinst = New RectangleCollisionPointUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function allPointsInside:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, list:BasicArrayList)
        Local rectangleCollisionUtil_l:RectangleCollisionUtil = RectangleCollisionUtil_S.getInstance()
        Local point:GPoint
        If 1 Then
            Local index:Int = list.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            point = GPoint(list.objectArray[index])
            Local jhaN66609:Int = point.getX(); If (Not rectangleCollisionUtil_l.isInside(rectX1, rectY1, rectX2, rectY2, jhaN66609, point.getY())) Then
                Return False
            End If
            Wend
        End If
        Return True
    End Function
    

    Function allPointsInsideCell:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, list:BasicArrayList, xCellSize:Int, yCellSize:Int)
        Local rectangleCollisionUtil_l:RectangleCollisionUtil = RectangleCollisionUtil_S.getInstance()
        Local point:GPoint
        If 1 Then
            Local index:Int = list.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            point = GPoint(list.objectArray[index])
            Local jhaN67031:Int = point.getX() * xCellSize; If (Not rectangleCollisionUtil_l.isInside(rectX1, rectY1, rectX2, rectY2, jhaN67031, point.getY() * yCellSize)) Then
                Return False
            End If
            Wend
        End If
        Return True
    End Function
End Type


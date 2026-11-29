' Generated Code Do Not Modify
' package org.allbinary.collision
' juses Rectangle GPoint

Type RectangleCollisionUtil Extends JObject
    

    Method jinit_RectangleCollisionUtil:RectangleCollisionUtil()
        Return Self
    End Method
End Type

Type RectangleCollisionUtil_S
    Global jinst:RectangleCollisionUtil_S

    Function jc:RectangleCollisionUtil_S()
        If jinst = Null Then
            jinst = New RectangleCollisionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function isCollision:Int(rectangle_l:Rectangle, point:GPoint)
        If (((point.getX() > (rectangle_l.x + rectangle_l.getWidth())) Or (point.getY() > (rectangle_l.y + rectangle_l.getHeight()))) Or (point.getX() < rectangle_l.x)) Or (point.getY() < rectangle_l.y) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Function
    

    Function isCollision:Int(rectangle1:Rectangle, rectangle2:Rectangle)
        Return RectangleCollisionUtil_S.isCollision(rectangle1.x, rectangle1.y, rectangle1.x + rectangle1.width, rectangle1.y + rectangle1.height, rectangle2.x, rectangle2.y, rectangle2.x + rectangle2.width, rectangle2.y + rectangle2.height)
    End Function
    

    Function isCollision:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, rect2X1:Int, rect2Y1:Int, rect2X2:Int, rect2Y2:Int)
        If (((rect2X1 >= rectX2) Or (rect2Y1 >= rectY2)) Or (rect2X2 <= rectX1)) Or (rect2Y2 <= rectY1) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Function
End Type


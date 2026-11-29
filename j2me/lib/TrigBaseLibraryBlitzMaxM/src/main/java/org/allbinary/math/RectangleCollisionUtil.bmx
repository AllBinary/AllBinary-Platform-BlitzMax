' Generated Code Do Not Modify
' package org.allbinary.math
' juses

Type RectangleCollisionUtil Extends JObject
    

    Method jinit_RectangleCollisionUtil:RectangleCollisionUtil()
        Return Self
    End Method
    

    Method isCollision:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, rect2X1:Int, rect2Y1:Int, rect2X2:Int, rect2Y2:Int)
        If (((rect2X1 >= rectX2) Or (rect2Y1 >= rectY2)) Or (rect2X2 <= rectX1)) Or (rect2Y2 <= rectY1) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method isInside:Int(rectX1:Int, rectY1:Int, rectX2:Int, rectY2:Int, x:Int, y:Int)
        If (((x >= rectX2) Or (y >= rectY2)) Or (x <= rectX1)) Or (y <= rectY1) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
End Type

Type RectangleCollisionUtil_S
    Global jinst:RectangleCollisionUtil_S
    Field instance:RectangleCollisionUtil

    Function jc:RectangleCollisionUtil_S()
        If jinst = Null Then
            jinst = New RectangleCollisionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RectangleCollisionUtil.jinit_RectangleCollisionUtil()
    End Method
    

    Function getInstance:RectangleCollisionUtil()
        Return RectangleCollisionUtil_S.jc().instance
    End Function
End Type


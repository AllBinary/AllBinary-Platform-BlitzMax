' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses GPoint

Type CustomGPoint Extends GPoint
    Field cx_CustomGPoint:Int
    Field cy_CustomGPoint:Int
    Field cz_CustomGPoint:Int
    

    Method jinit_CustomGPoint:CustomGPoint(x:Int, y:Int, z:Int)
        Self.jinit_GPoint(x, y, z)
        Return Self
    End Method
    

    Method setX(x:Int)
        Self.cx_CustomGPoint = x
    End Method
    

    Method getX:Int()
        Return Self.cx_CustomGPoint
    End Method
    

    Method setY(y:Int)
        Self.cy_CustomGPoint = y
    End Method
    

    Method getY:Int()
        Return Self.cy_CustomGPoint
    End Method
    

    Method setZ(z:Int)
        Self.cz_CustomGPoint = z
    End Method
    

    Method getZ:Int()
        Return Self.cz_CustomGPoint
    End Method
End Type

Type CustomGPoint_S
    Global jinst:CustomGPoint_S
    Field NULL_CUSTOM_POINT:CustomGPoint

    Function jc:CustomGPoint_S()
        If jinst = Null Then
            jinst = New CustomGPoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_CUSTOM_POINT = New CustomGPoint.jinit_CustomGPoint(0, 0, 0)
    End Method
    

    Function getInstance:CustomGPoint(point:GPoint)
        Local jhaN66111:Int = point.getX(); Local jhaN66127:Int = point.getY(); Return New CustomGPoint.jinit_CustomGPoint(jhaN66111, jhaN66127, point.getZ())
    End Function
    

    Function getInstance3:CustomGPoint(x:Int, y:Int)
        Return New CustomGPoint.jinit_CustomGPoint(x, y, 3)
    End Function
End Type


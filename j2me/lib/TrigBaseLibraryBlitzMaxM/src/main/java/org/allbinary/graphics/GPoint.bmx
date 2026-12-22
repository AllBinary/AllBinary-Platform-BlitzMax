' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses StringMaker PositionStrings CommonSeps

Type GPoint Extends JObject
    Field x_GPoint:Int
    Field y_GPoint:Int
    Field z_GPoint:Int
    

    Method jinit_GPoint:GPoint(x:Int, y:Int, z:Int)
        Self.x_GPoint = x
        Self.y_GPoint = y
        Self.z_GPoint = z
        Return Self
    End Method
    

    Method getX:Int()
        Return Self.x_GPoint
    End Method
    

    Method getY:Int()
        Return Self.y_GPoint
    End Method
    

    Method getZ:Int()
        Return Self.z_GPoint
    End Method
    

    Method getRawX:Int()
        Return Self.x_GPoint
    End Method
    

    Method getRawY:Int()
        Return Self.y_GPoint
    End Method
    

    Method getRawZ:Int()
        Return Self.z_GPoint
    End Method
    

    Method toString:String()
        Local jhaN67159:Int = Self.getX(); Local jhaN67170:Int = Self.getY(); Return GPoint_S.toStringStatic(jhaN67159, jhaN67170, Self.getZ())
    End Method
End Type

Type GPoint_S
    Global jinst:GPoint_S
    Field POINT_LABEL:String

    Function jc:GPoint_S()
        If jinst = Null Then
            jinst = New GPoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.POINT_LABEL = "Point: "
    End Method
    

    Function getInstance:GPoint(point:GPoint)
        Local jhaN66430:Int = point.getX(); Local jhaN66446:Int = point.getY(); Return New GPoint.jinit_GPoint(jhaN66430, jhaN66446, point.getZ())
    End Function
    

    Function toStringStatic:String(x:Int, y:Int, z:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local positionStrings_l:PositionStrings = PositionStrings_S.getInstance()
        stringBuffer.append(GPoint_S.jc().POINT_LABEL)
        stringBuffer.append(positionStrings_l.X_LABEL)
        stringBuffer.appendint(x)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(positionStrings_l.Y_LABEL)
        stringBuffer.appendint(y)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(positionStrings_l.Z_LABEL)
        stringBuffer.appendint(z)
        Return stringBuffer.toString()
    End Function
End Type


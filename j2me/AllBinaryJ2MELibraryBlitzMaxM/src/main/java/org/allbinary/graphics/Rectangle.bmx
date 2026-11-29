' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses GPoint StringMaker CommonSeps CommonLabels

Type Rectangle Extends JObject
    Field point_Rectangle:GPoint
    Field width_Rectangle:Int
    Field height_Rectangle:Int
    

    Method jinit_Rectangle:Rectangle(point:GPoint, width:Int, height:Int)
        Self.point_Rectangle = point
        Self.width_Rectangle = width
        Self.height_Rectangle = height
        Return Self
    End Method
    

    Method getPoint:GPoint()
        Return Self.point_Rectangle
    End Method
    

    Method setPoint(point:GPoint)
        Self.point_Rectangle = point
    End Method
    

    Method getMaxX:Int()
        Return (Self.point_Rectangle.getX() + Self.width_Rectangle)
    End Method
    

    Method getMaxY:Int()
        Return (Self.point_Rectangle.getY() + Self.height_Rectangle)
    End Method
    

    Method getWidth:Int()
        Return Self.width_Rectangle
    End Method
    

    Method setWidth(width:Int)
        Self.width_Rectangle = width
    End Method
    

    Method getHeight:Int()
        Return Self.height_Rectangle
    End Method
    

    Method setHeight(height:Int)
        Self.height_Rectangle = height
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.getPoint().toString())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(CommonLabels_S.getInstance().WIDTH_LABEL)
        stringBuffer.appendint(Self.getWidth())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(CommonLabels_S.getInstance().HEIGHT_LABEL)
        stringBuffer.appendint(Self.getHeight())
        stringBuffer.append(" MaxX: ")
        stringBuffer.appendint(Self.getMaxX())
        stringBuffer.append(" MaxY: ")
        stringBuffer.appendint(Self.getMaxY())
        Return stringBuffer.toString()
    End Method
End Type

Type Rectangle_S
    Global jinst:Rectangle_S

    Function jc:Rectangle_S()
        If jinst = Null Then
            jinst = New Rectangle_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


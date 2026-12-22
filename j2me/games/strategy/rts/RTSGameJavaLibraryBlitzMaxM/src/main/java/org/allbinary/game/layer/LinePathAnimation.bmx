' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Graphics GPoint ABLayer

Type LinePathAnimation Extends JObject

    Method jinit_LinePathAnimation:LinePathAnimation()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics, point:GPoint, nextPoint:GPoint, tiledLayer:ABLayer)
        Local jhaN67898:Int = nextPoint.getX(); Local jhaN67914:Int = nextPoint.getY(); Local jhaN67930:Int = point.getX(); graphics_l.drawLine(jhaN67898, jhaN67914, jhaN67930, point.getY())
    End Method
End Type

Type LinePathAnimation_S
    Global jinst:LinePathAnimation_S
    Field instance:LinePathAnimation

    Function jc:LinePathAnimation_S()
        If jinst = Null Then
            jinst = New LinePathAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LinePathAnimation.jinit_LinePathAnimation()
    End Method
    

    Function getInstance:LinePathAnimation()
        Return LinePathAnimation_S.jc().instance
    End Function
End Type


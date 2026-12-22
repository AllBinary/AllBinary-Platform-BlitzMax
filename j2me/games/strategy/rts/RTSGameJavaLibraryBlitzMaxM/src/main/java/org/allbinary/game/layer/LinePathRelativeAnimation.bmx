' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LinePathAnimation Graphics GPoint ABLayer

Type LinePathRelativeAnimation Extends LinePathAnimation

    Method jinit_LinePathRelativeAnimation:LinePathRelativeAnimation()
        Self.jinit_LinePathAnimation()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics, point:GPoint, nextPoint:GPoint, tiledLayer:ABLayer)
        Local jhaN67934:Int = nextPoint.getX() - tiledLayer.getXP(); Local jhaN67971:Int = nextPoint.getY() - tiledLayer.getYP(); Local jhaN68008:Int = point.getX() - tiledLayer.getXP(); graphics_l.drawLine(jhaN67934, jhaN67971, jhaN68008, point.getY() - tiledLayer.getYP())
    End Method
End Type

Type LinePathRelativeAnimation_S
    Global jinst:LinePathRelativeAnimation_S
    Field instanceC:LinePathRelativeAnimation

    Function jc:LinePathRelativeAnimation_S()
        If jinst = Null Then
            jinst = New LinePathRelativeAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New LinePathRelativeAnimation.jinit_LinePathRelativeAnimation()
    End Method
    

    Function getInstance:LinePathAnimation()
        Return LinePathRelativeAnimation_S.jc().instanceC
    End Function
End Type


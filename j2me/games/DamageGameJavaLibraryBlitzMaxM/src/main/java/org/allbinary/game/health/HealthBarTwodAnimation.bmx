' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses HealthBarAnimation AllBinaryLayer Exception Graphics

Type HealthBarTwodAnimation Extends HealthBarAnimation
    

    Method jinit_HealthBarTwodAnimation:HealthBarTwodAnimation(layerInterface:AllBinaryLayer, location:Int)
        Self.jinit_HealthBarAnimation(layerInterface, location)
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local ax:Int = Self.allbinaryLayer_t.getViewPosition().getX()
        Self.basicSetColorUtil.setBasicColorP3(graphics_l, Self.basicColor_t, Self.colorP)
        graphics_l.fillRect(ax, Self.getY() - 1, Self.x2, Self.thickness)
    End Method
End Type

Type HealthBarTwodAnimation_S
    Global jinst:HealthBarTwodAnimation_S

    Function jc:HealthBarTwodAnimation_S()
        If jinst = Null Then
            jinst = New HealthBarTwodAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


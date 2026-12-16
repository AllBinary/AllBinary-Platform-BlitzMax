' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses Paintable HealthListenerInterface HealthBarAnimation HealthInterface AllBinaryLayer Health Exception Graphics

Type HealthBar Extends Paintable Implements HealthListenerInterface
    Field animationInterface_HealthBar:HealthBarAnimation
    Field healthInterface_HealthBar_t:HealthInterface
    Field allbinaryLayer_t:AllBinaryLayer
    

    Method jinit_HealthBar:HealthBar(layerInterface:AllBinaryLayer, healthInterface_l:Health, animationInterface:HealthBarAnimation, direction:Int)
        Self.jinit_Paintable()
        Self.allbinaryLayer_t = layerInterface
        Self.animationInterface_HealthBar = animationInterface
        Self.healthInterface_HealthBar_t = healthInterface_l
        Self.healthInterface_HealthBar_t.addListener(Self)
        Self.onHealthChange()
        Return Self
    End Method
    

    Method onHealthChange()
        Self.animationInterface_HealthBar.onHealthChange((Self.healthInterface_HealthBar_t.getHealth() * Self.allbinaryLayer_t.getWidth()) / JR.nzI(Self.healthInterface_HealthBar_t.getMaxHealth()))
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_HealthBar.paintXY(graphics_l, 0, 0)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.animationInterface_HealthBar.paintThreedXYZ(graphics_l, 0, 0, 0)
    End Method
End Type

Type HealthBar_S
    Global jinst:HealthBar_S

    Function jc:HealthBar_S()
        If jinst = Null Then
            jinst = New HealthBar_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


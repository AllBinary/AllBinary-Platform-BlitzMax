' Generated Code Do Not Modify
' package org.allbinary.game.ag.life
' juses Paintable HealthListenerInterface HealthBarTwodAnimation AllBinaryLayer Life Health Exception HealthBarAnimation HealthInterface Graphics

Type HealthIncludingLifeBar Extends Paintable Implements HealthListenerInterface
    Field animationInterface_HealthIncludingLifeBar:HealthBarAnimation
    Field life_HealthIncludingLifeBar_t:Life
    Field healthInterface_HealthIncludingLifeBar_t:HealthInterface
    Field allbinaryLayer_t:AllBinaryLayer
    

    Method jinit_HealthIncludingLifeBar:HealthIncludingLifeBar(layerInterface:AllBinaryLayer, life_l:Life, healthInterface_l:Health, animationInterface:HealthBarAnimation, direction:Int)
        Self.jinit_Paintable()
        Self.allbinaryLayer_t = layerInterface
        Self.animationInterface_HealthIncludingLifeBar = animationInterface
        Self.life_HealthIncludingLifeBar_t = life_l
        Self.healthInterface_HealthIncludingLifeBar_t = healthInterface_l
        Self.healthInterface_HealthIncludingLifeBar_t.addListener(Self)
        Self.onHealthChange()
        Return Self
    End Method
    

    Method onHealthChange()
        Self.animationInterface_HealthIncludingLifeBar.onHealthChange(((Self.healthInterface_HealthIncludingLifeBar_t.getHealth() + (Self.healthInterface_HealthIncludingLifeBar_t.getMaxHealth() * Self.life_HealthIncludingLifeBar_t.get())) * Self.allbinaryLayer_t.getWidth()) / JR.nzI((Self.healthInterface_HealthIncludingLifeBar_t.getMaxHealth() + (Self.healthInterface_HealthIncludingLifeBar_t.getMaxHealth() * Self.life_HealthIncludingLifeBar_t.getStartLives()))))
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.animationInterface_HealthIncludingLifeBar.paintXY(graphics_l, 0, 0)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.animationInterface_HealthIncludingLifeBar.paintThreedXYZ(graphics_l, 0, 0, 0)
    End Method
End Type

Type HealthIncludingLifeBar_S
    Global jinst:HealthIncludingLifeBar_S

    Function jc:HealthIncludingLifeBar_S()
        If jinst = Null Then
            jinst = New HealthIncludingLifeBar_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createHealthIncludingLifeBar:HealthIncludingLifeBar(layerInterface:AllBinaryLayer, life_l:Life, healthInterface_l:Health, location:Int, direction:Int)
        Return New HealthIncludingLifeBar.jinit_HealthIncludingLifeBar(layerInterface, life_l, healthInterface_l, New HealthBarTwodAnimation.jinit_HealthBarTwodAnimation(layerInterface, location), direction)
    End Function
End Type


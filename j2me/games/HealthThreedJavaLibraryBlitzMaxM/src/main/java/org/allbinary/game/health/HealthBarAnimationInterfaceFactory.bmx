' Generated Code Do Not Modify
' package org.allbinary.game.health
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface HealthBarThreedAnimation HealthBarAnimation AllBinaryLayer Exception Animation ScaleProperties

Type HealthBarAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    

    Method jinit_HealthBarAnimationInterfaceFactory:HealthBarAnimationInterfaceFactory()
        Return Self
    End Method
    

    Method getInstanceByLocation:HealthBarAnimation(layerInterface:AllBinaryLayer, location:Int)
        Return New HealthBarThreedAnimation.jinit_HealthBarThreedAnimation(layerInterface, location)
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return Null
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Null
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type HealthBarAnimationInterfaceFactory_S
    Global jinst:HealthBarAnimationInterfaceFactory_S

    Function jc:HealthBarAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New HealthBarAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


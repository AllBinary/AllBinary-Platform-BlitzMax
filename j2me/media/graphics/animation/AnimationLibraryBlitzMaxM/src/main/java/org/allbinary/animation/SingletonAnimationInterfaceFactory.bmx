' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Animation Exception ScaleProperties

Type SingletonAnimationInterfaceFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    Field animationInterface_SingletonAnimationInterfaceFactory:Animation
    

    Method jinit_SingletonAnimationInterfaceFactory:SingletonAnimationInterfaceFactory(animationInterface:Animation)
        Self.animationInterface_SingletonAnimationInterfaceFactory = animationInterface
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return Self.animationInterface_SingletonAnimationInterfaceFactory
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.animationInterface_SingletonAnimationInterfaceFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type SingletonAnimationInterfaceFactory_S
    Global jinst:SingletonAnimationInterfaceFactory_S

    Function jc:SingletonAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New SingletonAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


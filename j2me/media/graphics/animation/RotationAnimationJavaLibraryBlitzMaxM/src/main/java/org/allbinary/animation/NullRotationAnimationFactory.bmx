' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface RotationAnimation NullRotationAnimation2 Animation Exception ScaleProperties

Type NullRotationAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    Field NULL_ROTATION_ANIMATION_ARRAY:RotationAnimation[]
    Field NULL_ANIMATION_NullRotationAnimationFactory:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullRotationAnimationFactory()
        Self.NULL_ROTATION_ANIMATION_ARRAY = New RotationAnimation[0]
        Self.NULL_ANIMATION_NullRotationAnimationFactory = New NullRotationAnimation2.jinit_NullRotationAnimation2()
    End Method
    

    Method jinit_NullRotationAnimationFactory:NullRotationAnimationFactory()
        Self.jfields_NullRotationAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return Self.NULL_ANIMATION_NullRotationAnimationFactory
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.NULL_ANIMATION_NullRotationAnimationFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type NullRotationAnimationFactory_S
    Global jinst:NullRotationAnimationFactory_S
    Field NULL_ROTATION_ANIMATION_FACTORY:NullRotationAnimationFactory

    Function jc:NullRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New NullRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ROTATION_ANIMATION_FACTORY = New NullRotationAnimationFactory.jinit_NullRotationAnimationFactory()
    End Method
    

    Function getFactoryInstance:NullRotationAnimationFactory()
        Return NullRotationAnimationFactory_S.jc().NULL_ROTATION_ANIMATION_FACTORY
    End Function
End Type


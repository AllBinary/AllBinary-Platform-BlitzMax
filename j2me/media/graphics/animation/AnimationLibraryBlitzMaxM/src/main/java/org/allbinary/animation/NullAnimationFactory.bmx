' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Animation Graphics Exception ScaleProperties

Type NullAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    Field NULL_ANIMATION_NullAnimationFactory:Animation
    Field EMPTY_ARRAY:Animation[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullAnimationFactory()
        Self.NULL_ANIMATION_NullAnimationFactory = New NullAnimationFactory_j1.jinit_NullAnimationFactory_j1(Self)
        Self.EMPTY_ARRAY = New Animation[0]
    End Method
    

    Method jinit_NullAnimationFactory:NullAnimationFactory()
        Self.jfields_NullAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return Self.NULL_ANIMATION_NullAnimationFactory
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.NULL_ANIMATION_NullAnimationFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type NullAnimationFactory_S
    Global jinst:NullAnimationFactory_S
    Field NULL_NOT_FOR_USE_ANIMATION_FACTORY:NullAnimationFactory
    Field NULL_ANIMATION_FACTORY:NullAnimationFactory

    Function jc:NullAnimationFactory_S()
        If jinst = Null Then
            jinst = New NullAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_NOT_FOR_USE_ANIMATION_FACTORY = New NullAnimationFactory.jinit_NullAnimationFactory()
        Self.NULL_ANIMATION_FACTORY = New NullAnimationFactory.jinit_NullAnimationFactory()
    End Method
    

    Function getFactoryInstance:NullAnimationFactory()
        Return NullAnimationFactory_S.jc().NULL_ANIMATION_FACTORY
    End Function
End Type

Type NullAnimationFactory_j1 Extends Animation
    Field jouter:NullAnimationFactory

    Method jinit_NullAnimationFactory_j1:NullAnimationFactory_j1(jouter:NullAnimationFactory)
        Self.jouter = jouter
        Self.jinit_Animation()
        Return Self
    End Method


        Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        End Method
End Type


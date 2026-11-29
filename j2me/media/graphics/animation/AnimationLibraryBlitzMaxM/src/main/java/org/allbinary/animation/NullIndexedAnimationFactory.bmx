' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface IndexedAnimation NullIndexedAnimationInner Animation Exception ScaleProperties

Type NullIndexedAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    Field NULL_ANIMATION_NullIndexedAnimationFactory:Animation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NullIndexedAnimationFactory()
        Self.NULL_ANIMATION_NullIndexedAnimationFactory = New NullIndexedAnimationInner.jinit_NullIndexedAnimationInner()
    End Method
    

    Method jinit_NullIndexedAnimationFactory:NullIndexedAnimationFactory()
        Self.jfields_NullIndexedAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return Self.NULL_ANIMATION_NullIndexedAnimationFactory
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.NULL_ANIMATION_NullIndexedAnimationFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type NullIndexedAnimationFactory_S
    Global jinst:NullIndexedAnimationFactory_S
    Field NULL_INDEXED_ANIMATION_ARRAY:IndexedAnimation[]
    Field NULL_INDEXED_ANIMATION_FACTORY:NullIndexedAnimationFactory

    Function jc:NullIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New NullIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_INDEXED_ANIMATION_ARRAY = New IndexedAnimation[0]
        Self.NULL_INDEXED_ANIMATION_FACTORY = New NullIndexedAnimationFactory.jinit_NullIndexedAnimationFactory()
    End Method
    

    Function getFactoryInstance:NullIndexedAnimationFactory()
        Return NullIndexedAnimationFactory_S.jc().NULL_INDEXED_ANIMATION_FACTORY
    End Function
End Type


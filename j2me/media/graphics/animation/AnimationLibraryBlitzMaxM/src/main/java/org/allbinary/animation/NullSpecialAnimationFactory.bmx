' Generated Code Do Not Modify
' package org.allbinary.animation
' juses AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface SpecialAnimation Animation Exception ScaleProperties

Type NullSpecialAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface
    

    Method jinit_NullSpecialAnimationFactory:NullSpecialAnimationFactory()
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return SpecialAnimation_S.getInstance()
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return SpecialAnimation_S.getInstance()
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type NullSpecialAnimationFactory_S
    Global jinst:NullSpecialAnimationFactory_S
    Field NULL_SPECIAL_ANIMATION_FACTORY:NullSpecialAnimationFactory

    Function jc:NullSpecialAnimationFactory_S()
        If jinst = Null Then
            jinst = New NullSpecialAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_SPECIAL_ANIMATION_FACTORY = New NullSpecialAnimationFactory.jinit_NullSpecialAnimationFactory()
    End Method
    

    Function getFactoryInstance:NullSpecialAnimationFactory()
        Return NullSpecialAnimationFactory_S.jc().NULL_SPECIAL_ANIMATION_FACTORY
    End Function
End Type


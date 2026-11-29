' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AnimationInterfaceFactoryInterface Image AnimationBehaviorFactory Exception ImageArrayAnimation AnimationBehavior AdjustedImageArrayAnimation Animation ScaleProperties

Type ImageArrayAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field dx_ImageArrayAnimationFactory:Int
    Field dy_ImageArrayAnimationFactory:Int
    Field imageArray_ImageArrayAnimationFactory:Image[]
    Field animationBehaviorFactory_ImageArrayAnimationFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageArrayAnimationFactory()
        Self.dx_ImageArrayAnimationFactory = 0
        Self.dy_ImageArrayAnimationFactory = 0
    End Method
    

    Method jinit_ImageArrayAnimationFactory:ImageArrayAnimationFactory(imageArray:Image[], dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_ImageArrayAnimationFactory()
        Self.imageArray_ImageArrayAnimationFactory = imageArray
        Self.animationBehaviorFactory_ImageArrayAnimationFactory_t = animationBehaviorFactory_l
        Self.dx_ImageArrayAnimationFactory = dx
        Self.dy_ImageArrayAnimationFactory = dy
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        If (Self.dx_ImageArrayAnimationFactory <> 0) Or (Self.dy_ImageArrayAnimationFactory <> 0) Then
            Return New AdjustedImageArrayAnimation.jinit_AdjustedImageArrayAnimation(Self.imageArray_ImageArrayAnimationFactory, Self.dx_ImageArrayAnimationFactory, Self.dy_ImageArrayAnimationFactory, Self.animationBehaviorFactory_ImageArrayAnimationFactory_t.getOrCreateInstance())
        Else
            Return New ImageArrayAnimation.jinit_ImageArrayAnimation(Self.imageArray_ImageArrayAnimationFactory, AnimationBehavior_S.getInstance())
        End If
        Return Null
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type ImageArrayAnimationFactory_S
    Global jinst:ImageArrayAnimationFactory_S

    Function jc:ImageArrayAnimationFactory_S()
        If jinst = Null Then
            jinst = New ImageArrayAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


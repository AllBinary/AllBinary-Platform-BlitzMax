' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory PrimitiveIntUtil Image AnimationBehaviorFactory Exception ImageBaseRotationAnimation AngleInfo AngleFactory AdjustedImageBaseRotationAnimation Animation

Type ImageRotationAnimationFactory Extends BaseImageAnimationFactory
    Field angleIncrement:Int
    

    Method jinit_ImageRotationAnimationFactory:ImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.angleIncrement = angleIncrement
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AdjustedImageBaseRotationAnimation.jinit_AdjustedImageBaseRotationAnimation(Self.getImage(), AngleInfo_S.getInstance(Self.angleIncrement), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New ImageBaseRotationAnimation.jinit_ImageBaseRotationAnimation(Self.getImage(), AngleInfo_S.getInstance(Self.angleIncrement), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getAngleIncrementP:Int()
        Return Self.angleIncrement
    End Method
End Type

Type ImageRotationAnimationFactory_S
    Global jinst:ImageRotationAnimationFactory_S

    Function jc:ImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New ImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


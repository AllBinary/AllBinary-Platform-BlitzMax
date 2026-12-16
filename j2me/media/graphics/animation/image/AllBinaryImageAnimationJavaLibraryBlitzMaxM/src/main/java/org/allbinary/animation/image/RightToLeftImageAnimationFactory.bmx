' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory PrimitiveIntUtil Image AnimationBehaviorFactory Exception RightToLeftImageAnimation AdjustedRightToLeftImageAnimation Animation

Type RightToLeftImageAnimationFactory Extends BaseImageAnimationFactory
    

    Method jinit_RightToLeftImageAnimationFactory:RightToLeftImageAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), image_l.getWidth(), image_l.getHeight(), dx, dy, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Image(Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AdjustedRightToLeftImageAnimation.jinit_AdjustedRightToLeftImageAnimation(scaledImage, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New RightToLeftImageAnimation.jinit_RightToLeftImageAnimation(scaledImage, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
End Type

Type RightToLeftImageAnimationFactory_S
    Global jinst:RightToLeftImageAnimationFactory_S

    Function jc:RightToLeftImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New RightToLeftImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


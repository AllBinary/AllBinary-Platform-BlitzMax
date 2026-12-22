' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory Image AnimationBehaviorFactory Exception LeftToRightImageAnimation AdjustedLeftToRightImageAnimation Animation

Type LeftToRightImageAnimationFactory Extends BaseImageAnimationFactory
    

    Method jinit_LeftToRightImageAnimationFactory:LeftToRightImageAnimationFactory(image_l:Image, sequenceArray:Int[], dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, sequenceArray, image_l.getWidth(), image_l.getHeight(), dx, dy, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Image(Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Local jhaN72480:Int[] = Self.getSequenceArray(); Return New AdjustedLeftToRightImageAnimation.jinit_AdjustedLeftToRightImageAnimation(scaledImage, jhaN72480, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN72387:Int[] = Self.getSequenceArray(); Return New LeftToRightImageAnimation.jinit_LeftToRightImageAnimation(scaledImage, jhaN72387, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
End Type

Type LeftToRightImageAnimationFactory_S
    Global jinst:LeftToRightImageAnimationFactory_S

    Function jc:LeftToRightImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New LeftToRightImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


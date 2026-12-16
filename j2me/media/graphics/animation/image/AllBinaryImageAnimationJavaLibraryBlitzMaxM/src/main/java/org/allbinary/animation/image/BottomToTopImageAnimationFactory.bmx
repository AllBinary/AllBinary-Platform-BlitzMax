' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory PrimitiveIntUtil Image AnimationBehaviorFactory Exception BottomToTopImageAnimation Animation

Type BottomToTopImageAnimationFactory Extends BaseImageAnimationFactory
    

    Method jinit_BottomToTopImageAnimationFactory:BottomToTopImageAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), image_l.getWidth(), image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Image(Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
        Return New BottomToTopImageAnimation.jinit_BottomToTopImageAnimation(scaledImage, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type BottomToTopImageAnimationFactory_S
    Global jinst:BottomToTopImageAnimationFactory_S

    Function jc:BottomToTopImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New BottomToTopImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


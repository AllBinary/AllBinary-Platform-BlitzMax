' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory Image AnimationBehaviorFactory Exception TopToBottomImageAnimation Animation

Type TopToBottomImageAnimationFactory Extends BaseImageAnimationFactory
    

    Method jinit_TopToBottomImageAnimationFactory:TopToBottomImageAnimationFactory(image_l:Image, sequenceArray:Int[], animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, sequenceArray, image_l.getWidth(), image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Image(Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
        Local jhaN72225:Int[] = Self.getSequenceArray(); Return New TopToBottomImageAnimation.jinit_TopToBottomImageAnimation(scaledImage, jhaN72225, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type TopToBottomImageAnimationFactory_S
    Global jinst:TopToBottomImageAnimationFactory_S

    Function jc:TopToBottomImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New TopToBottomImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


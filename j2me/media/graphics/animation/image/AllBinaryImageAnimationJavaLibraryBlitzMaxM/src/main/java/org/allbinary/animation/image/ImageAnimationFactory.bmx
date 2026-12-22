' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory AnimationBehaviorFactory Image Exception PrimitiveIntUtil OpenGLUtil ImageAnimation AdjustedImageAnimation Animation

Type ImageAnimationFactory Extends BaseImageAnimationFactory
    

    Method jinit_ImageAnimationFactory:ImageAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, dx, dy, animationBehaviorFactory_l)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Image(Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
        Local openGLUtil_l:OpenGLUtil = OpenGLUtil_S.getInstance()
        scaledImage = openGLUtil_l.addImage(scaledImage)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AdjustedImageAnimation.jinit_AdjustedImageAnimation(scaledImage, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New ImageAnimation.jinit_ImageAnimation(scaledImage, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
End Type

Type ImageAnimationFactory_S
    Global jinst:ImageAnimationFactory_S

    Function jc:ImageAnimationFactory_S()
        If jinst = Null Then
            jinst = New ImageAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:ImageAnimationFactory(image_l:Image)
        Local jhaN72508:Int = image_l.getWidth(); Local jhaN72524:Int = image_l.getHeight(); Return New ImageAnimationFactory.jinit_ImageAnimationFactory(image_l, jhaN72508, jhaN72524, 0, 0, AnimationBehaviorFactory_S.getInstance())
    End Function
End Type


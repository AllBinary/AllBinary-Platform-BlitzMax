' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory Image AnimationBehaviorFactory Exception PrimitiveIntUtil ImageCopyUtil AllBinaryHTMLImageRotationAnimation AngleInfo AngleFactory AllBinaryAdjustedHTMLImageRotationAnimation Animation

Type AllBinaryHTMLImageRotationAnimationFactory Extends BaseImageAnimationFactory
    Field angleIncrement:Int
    

    Method jinit_AllBinaryHTMLImageRotationAnimationFactory:AllBinaryHTMLImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.angleIncrement = angleIncrement
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
        Self.animationFactoryInitializationVisitor_t.originalDx = dx
        Self.animationFactoryInitializationVisitor_t.originalDy = dy
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImage:Image = Self.animationFactoryImageScaleUtil_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local copyOfScaledImage:Image = ImageCopyUtil_S.getInstance().createImage(scaledImage)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AllBinaryAdjustedHTMLImageRotationAnimation.jinit_AllBinaryAdjustedHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.getAngleIncrement()), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New AllBinaryHTMLImageRotationAnimation.jinit_AllBinaryHTMLImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.angleIncrement), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrement
    End Method
End Type

Type AllBinaryHTMLImageRotationAnimationFactory_S
    Global jinst:AllBinaryHTMLImageRotationAnimationFactory_S

    Function jc:AllBinaryHTMLImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryHTMLImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactoryADXY:AllBinaryHTMLImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local htmlImageRotationAnimationFactory:AllBinaryHTMLImageRotationAnimationFactory = New AllBinaryHTMLImageRotationAnimationFactory.jinit_AllBinaryHTMLImageRotationAnimationFactory(image_l, width, height, angleIncrement, animationBehaviorFactory_l)
        htmlImageRotationAnimationFactory.init(dx, dy)
        Return htmlImageRotationAnimationFactory
    End Function
End Type


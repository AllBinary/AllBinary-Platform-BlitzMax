' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory NullImage Image AngleFactory GameConfigurationCentral AnimationBehaviorFactory Exception PrimitiveIntUtil ImageToRotationImageArrayUtil ImageArrayRotationAnimation AngleInfo AdjustedImageArrayRotationAnimation Animation

Type AllBinaryArrayImageRotationAnimationFactory Extends BaseImageAnimationFactory
    Field imageArray_AllBinaryArrayImageRotationAnimationFactory:Image[]
    Field angleIncrement_AllBinaryArrayImageRotationAnimationFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryArrayImageRotationAnimationFactory()
        Self.imageArray_AllBinaryArrayImageRotationAnimationFactory = NullImage_S.jc().NULL_IMAGE_ARRAY
    End Method
    

    Method jinit_AllBinaryArrayImageRotationAnimationFactory:AllBinaryArrayImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.jfields_AllBinaryArrayImageRotationAnimationFactory()
        Self.angleIncrement_AllBinaryArrayImageRotationAnimationFactory = angleIncrement
        Self.init()
        Return Self
    End Method
    

    Method init()
        Self.setImageArray(ImageToRotationImageArrayUtil_S.getInstance().generate(Self.getImage(), Self.getAngleIncrement(), AngleFactory_S.getInstance().TOTAL_ANGLE))
    End Method
    

    Method initDXY(dx:Int, dy:Int)
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
        Self.animationFactoryInitializationVisitor_t.originalDx = dx
        Self.animationFactoryInitializationVisitor_t.originalDy = dy
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local scaledImageArray:Image[] = New Image[Self.imageArray_AllBinaryArrayImageRotationAnimationFactory.Length]
        Local size:Int = scaledImageArray.Length
        Local image_l:Image = Self.getImage()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local jhaN74574:Int = image_l.getWidth(); scaledImageArray[index] = Image(Self.animationFactoryImageScaleUtil_t.createImage(image_l, jhaN74574, image_l.getHeight(), Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight))
                index :+ 1
            Wend
        End If
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Local jhaN74963:AngleInfo = AngleInfo_S.getInstance(JR.toShort(Int(Self.getAngleIncrement()))); Local jhaN75001:Int = AngleFactory_S.getInstance().TOTAL_ANGLE; Return New AdjustedImageArrayRotationAnimation.jinit_AdjustedImageArrayRotationAnimation(scaledImageArray, jhaN74963, jhaN75001, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN74807:AngleInfo = AngleInfo_S.getInstance(JR.toShort(Int(Self.getAngleIncrement()))); Local jhaN74845:Int = AngleFactory_S.getInstance().TOTAL_ANGLE; Return New ImageArrayRotationAnimation.jinit_ImageArrayRotationAnimation(scaledImageArray, jhaN74807, jhaN74845, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method setImageArray(imageArray:Image[])
        Self.imageArray_AllBinaryArrayImageRotationAnimationFactory = imageArray
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrement_AllBinaryArrayImageRotationAnimationFactory
    End Method
End Type

Type AllBinaryArrayImageRotationAnimationFactory_S
    Global jinst:AllBinaryArrayImageRotationAnimationFactory_S

    Function jc:AllBinaryArrayImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryArrayImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:AllBinaryArrayImageRotationAnimationFactory(image_l:Image, dx:Int, dy:Int)
        Local jhaN73163:Int = image_l.getWidth(); Local jhaN73179:Int = image_l.getHeight(); Local jhaN73195:Int = AngleFactory_S.getInstance().TOTAL_ANGLE / JR.nzI(GameConfigurationCentral_S.getInstance().getGameControlFidelity()); Local arrayImageRotationAnimationFactory:AllBinaryArrayImageRotationAnimationFactory = New AllBinaryArrayImageRotationAnimationFactory.jinit_AllBinaryArrayImageRotationAnimationFactory(image_l, jhaN73163, jhaN73179, jhaN73195, AnimationBehaviorFactory_S.getInstance())
        arrayImageRotationAnimationFactory.initDXY(dx, dy)
        Return arrayImageRotationAnimationFactory
    End Function
    

    Function createFactoryA:AllBinaryArrayImageRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, angleIncrement:Int)
        Local jhaN73484:Int = image_l.getWidth(); Local jhaN73500:Int = image_l.getHeight(); Local arrayImageRotationAnimationFactory:AllBinaryArrayImageRotationAnimationFactory = New AllBinaryArrayImageRotationAnimationFactory.jinit_AllBinaryArrayImageRotationAnimationFactory(image_l, jhaN73484, jhaN73500, angleIncrement, AnimationBehaviorFactory_S.getInstance())
        arrayImageRotationAnimationFactory.initDXY(dx, dy)
        Return arrayImageRotationAnimationFactory
    End Function
End Type


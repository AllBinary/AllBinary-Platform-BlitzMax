' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory NullImage Image PrimitiveIntUtil MicroemuAndroidImageInterface ScreenRelationalUtil ImageScaleUtil GameFeatureImageCacheFactory AnimationBehaviorFactory Exception ImageAnimation Animation

Type AllBinaryScreenRelationalImageAnimationInterfaceFactory Extends BaseImageAnimationFactory
    Field lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory:Image

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
        Self.lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory = NullImage_S.jc().NULL_IMAGE
    End Method
    

    Method jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory:AllBinaryScreenRelationalImageAnimationInterfaceFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory_l)
        Self.jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
        If Self.lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory <> NullImage_S.jc().NULL_IMAGE Then
            Local androidImageInterface_l:MicroemuAndroidImageInterface = MicroemuAndroidImageInterface(Self.lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory)
            androidImageInterface_l.getBitmap().recycle()
        End If
        Local scale:Float = ScreenRelationalUtil_S.getInstance().getScaleImage(image_l)
        Self.lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory = ImageScaleUtil_S.getInstance().createImage(GameFeatureImageCacheFactory_S.getInstance(), Self.getImage(), scale, scale, False)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return New ImageAnimation.jinit_ImageAnimation(Self.lastImage_AllBinaryScreenRelationalImageAnimationInterfaceFactory, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
End Type

Type AllBinaryScreenRelationalImageAnimationInterfaceFactory_S
    Global jinst:AllBinaryScreenRelationalImageAnimationInterfaceFactory_S

    Function jc:AllBinaryScreenRelationalImageAnimationInterfaceFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryScreenRelationalImageAnimationInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses AnimationInterfaceFactoryInterface AnimationFactoryImageScaleUtil AnimationFactorySpriteScaleUtil Image Sound ScaleProperties AnimationBehaviorFactory ForcedLogUtil ImageAnimation Animation Sprite SpriteIndexedAnimation BasicColorUtil IndexedAnimation Player Exception CaptionIndexedAnimation

Type ImageCaptionIndexedAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field animationFactoryImageScaleUtil_t:AnimationFactoryImageScaleUtil
    Field animationFactorySpriteScaleUtil_ImageCaptionIndexedAnimationFactory_t:AnimationFactorySpriteScaleUtil
    Field captionImage_ImageCaptionIndexedAnimationFactory:Image
    Field spriteMovieImage_ImageCaptionIndexedAnimationFactory:Image
    Field frameWidth_ImageCaptionIndexedAnimationFactory:Int
    Field frameHeight_ImageCaptionIndexedAnimationFactory:Int
    Field captionDx_ImageCaptionIndexedAnimationFactory:Int
    Field captionDy_ImageCaptionIndexedAnimationFactory:Int
    Field dx_ImageCaptionIndexedAnimationFactory:Int
    Field dy_ImageCaptionIndexedAnimationFactory:Int
    Field time_ImageCaptionIndexedAnimationFactory:Int
    Field soundInterface_ImageCaptionIndexedAnimationFactory:Sound
    Field scaleProperties_t:ScaleProperties
    Field animationBehaviorFactory_ImageCaptionIndexedAnimationFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageCaptionIndexedAnimationFactory()
        Self.animationFactoryImageScaleUtil_t = AnimationFactoryImageScaleUtil_S.getInstance()
        Self.animationFactorySpriteScaleUtil_ImageCaptionIndexedAnimationFactory_t = AnimationFactorySpriteScaleUtil_S.getInstance()
        Self.scaleProperties_t = ScaleProperties_S.jc().instance
    End Method
    

    Method jinit_ImageCaptionIndexedAnimationFactory:ImageCaptionIndexedAnimationFactory(captionImage:Image, spriteMovieImage:Image, soundInterface:Sound, frameWidth:Int, frameHeight:Int, captionDx:Int, captionDy:Int, dx:Int, dy:Int, time:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_ImageCaptionIndexedAnimationFactory()
        If animationBehaviorFactory_l = AnimationBehaviorFactory_S.getInstance() Then
            ForcedLogUtil_S.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self)
        End If
        Self.captionImage_ImageCaptionIndexedAnimationFactory = captionImage
        Self.spriteMovieImage_ImageCaptionIndexedAnimationFactory = spriteMovieImage
        Self.frameWidth_ImageCaptionIndexedAnimationFactory = frameWidth
        Self.frameHeight_ImageCaptionIndexedAnimationFactory = frameHeight
        Self.captionDx_ImageCaptionIndexedAnimationFactory = captionDx
        Self.captionDy_ImageCaptionIndexedAnimationFactory = captionDy
        Self.dx_ImageCaptionIndexedAnimationFactory = dx
        Self.dy_ImageCaptionIndexedAnimationFactory = dy
        Self.time_ImageCaptionIndexedAnimationFactory = time
        Self.soundInterface_ImageCaptionIndexedAnimationFactory = soundInterface
        Self.animationBehaviorFactory_ImageCaptionIndexedAnimationFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local jhaN78309:Int = Self.captionImage_ImageCaptionIndexedAnimationFactory.getWidth(); Local scaledImage:Image = Self.animationFactoryImageScaleUtil_t.createImage(Self.captionImage_ImageCaptionIndexedAnimationFactory, jhaN78309, Self.captionImage_ImageCaptionIndexedAnimationFactory.getHeight(), Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local animationInterface:Animation = New ImageAnimation.jinit_ImageAnimation(scaledImage, Self.animationBehaviorFactory_ImageCaptionIndexedAnimationFactory_t.getOrCreateInstance())
        Local sprite_l:Sprite = Self.animationFactorySpriteScaleUtil_ImageCaptionIndexedAnimationFactory_t.createImage(Self.spriteMovieImage_ImageCaptionIndexedAnimationFactory, Self.frameWidth_ImageCaptionIndexedAnimationFactory, Self.frameHeight_ImageCaptionIndexedAnimationFactory, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local jhaN78656:BasicColor[] = BasicColorUtil_S.getInstance().ZERO_ARRAY; Local movieIndexedAnimationInterface:IndexedAnimation = New SpriteIndexedAnimation.jinit_SpriteIndexedAnimation(sprite_l, Self.spriteMovieImage_ImageCaptionIndexedAnimationFactory, jhaN78656, Self.animationBehaviorFactory_ImageCaptionIndexedAnimationFactory_t.getOrCreateInstance())
        Local player_l:Player = Self.soundInterface_ImageCaptionIndexedAnimationFactory.getPlayerP()
        If player_l = Null Then
            Throw New Exception.jinit_Exception("Sound Was not Initialized")
        End If
        Return New CaptionIndexedAnimation.jinit_CaptionIndexedAnimation(animationInterface, movieIndexedAnimationInterface, player_l, Self.captionDx_ImageCaptionIndexedAnimationFactory, Self.captionDy_ImageCaptionIndexedAnimationFactory, Self.dx_ImageCaptionIndexedAnimationFactory, Self.dy_ImageCaptionIndexedAnimationFactory, Self.time_ImageCaptionIndexedAnimationFactory, Self.animationBehaviorFactory_ImageCaptionIndexedAnimationFactory_t.getOrCreateInstance())
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
        Self.scaleProperties_t = scaleProperties_l
    End Method
End Type

Type ImageCaptionIndexedAnimationFactory_S
    Global jinst:ImageCaptionIndexedAnimationFactory_S

    Function jc:ImageCaptionIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New ImageCaptionIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


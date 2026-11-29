' Generated Code Do Not Modify
' package org.allbinary.image.sprite
' juses ImageCacheFactory ImageCache ImageScaleUtil OpenGLUtil J2SEMath OpenGLESImageExclusionUtil SpriteFactory Sprite Image Exception

Type AnimationFactorySpriteScaleUtil Extends JObject
    Field imageCache_AnimationFactorySpriteScaleUtil_t:ImageCache
    Field imageScaleUtil_AnimationFactorySpriteScaleUtil_t:ImageScaleUtil
    Field openGLUtil_AnimationFactorySpriteScaleUtil_t:OpenGLUtil
    Field j2seMath_AnimationFactorySpriteScaleUtil_t:J2SEMath
    Field openGLESImageExclusionUtil_AnimationFactorySpriteScaleUtil_t:OpenGLESImageExclusionUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnimationFactorySpriteScaleUtil()
        Self.imageCache_AnimationFactorySpriteScaleUtil_t = ImageCacheFactory_S.getInstance()
        Self.imageScaleUtil_AnimationFactorySpriteScaleUtil_t = ImageScaleUtil_S.getInstance()
        Self.openGLUtil_AnimationFactorySpriteScaleUtil_t = OpenGLUtil_S.getInstance()
        Self.j2seMath_AnimationFactorySpriteScaleUtil_t = J2SEMath_S.getInstance()
        Self.openGLESImageExclusionUtil_AnimationFactorySpriteScaleUtil_t = OpenGLESImageExclusionUtil_S.getInstance()
    End Method

    Method jinit_AnimationFactorySpriteScaleUtil:AnimationFactorySpriteScaleUtil()
        Self.jfields_AnimationFactorySpriteScaleUtil()
        Return Self
    End Method
    

    Method createImage:Sprite(image_l:Image, width:Int, height:Int, scaleWidth:Int, scaleHeight:Int)
        Local spriteFactory_l:SpriteFactory = SpriteFactory_S.getInstance()
        Local sprite_l:Sprite
        Local scaledImage:Image
        If (scaleWidth <> 0) And (scaleHeight <> 0) Then
            Local scaleX:Float = (Float(scaleWidth)) / (Float(width))
            Local scaleY:Float = (Float(scaleHeight)) / (Float(height))
            If ((scaleX = 1.0:Float) And (scaleY = 1.0:Float)) Or ((scaleX = 0.0:Float) Or (scaleY = 0.0:Float)) Then
                scaledImage = Self.openGLUtil_AnimationFactorySpriteScaleUtil_t.addImage(image_l)
                sprite_l = spriteFactory_l.createSprite(scaledImage, width, height)
            Else
                If Self.openGLESImageExclusionUtil_AnimationFactorySpriteScaleUtil_t.isCustomScaling(image_l) Then
                    Local width2:Int = Self.j2seMath_AnimationFactorySpriteScaleUtil_t.round(Float((scaleWidth)) - 0.5:Float)
                    Local height2:Int = Self.j2seMath_AnimationFactorySpriteScaleUtil_t.round(Float((scaleHeight)) - 0.5:Float)
                    Local multiplesOf16Width:Int = width2 / 16
                    Local by16Width:Int = multiplesOf16Width * 16
                    scaleX = (Float(by16Width)) / Float(width)
                    Local multiplesOf16Height:Int = height2 / 16
                    Local by16Height:Int = multiplesOf16Height * 16
                    scaleY = (Float(by16Height)) / Float(height)
                    If scaleWidth < width Then
                        scaleX = scaleX * 2.35:Float
                    End If
                    If scaleHeight < height Then
                        scaleY = scaleY * 2.35:Float
                    End If
                End If
                scaledImage = Self.imageScaleUtil_AnimationFactorySpriteScaleUtil_t.createImage2(Self.imageCache_AnimationFactorySpriteScaleUtil_t, image_l, scaleX, 1.0:Float, scaleY, 1.0:Float, True)
                sprite_l = spriteFactory_l.createSprite(scaledImage, JR.d2i((Float(width) * scaleX)), JR.d2i((Float(height) * scaleY)))
            End If
        Else
            scaledImage = Self.openGLUtil_AnimationFactorySpriteScaleUtil_t.addImage(image_l)
            sprite_l = spriteFactory_l.createSprite(scaledImage, width, height)
        End If
        Return sprite_l
    End Method
End Type

Type AnimationFactorySpriteScaleUtil_S
    Global jinst:AnimationFactorySpriteScaleUtil_S
    Field instance:AnimationFactorySpriteScaleUtil

    Function jc:AnimationFactorySpriteScaleUtil_S()
        If jinst = Null Then
            jinst = New AnimationFactorySpriteScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AnimationFactorySpriteScaleUtil.jinit_AnimationFactorySpriteScaleUtil()
    End Method
    

    Function getInstance:AnimationFactorySpriteScaleUtil()
        Return AnimationFactorySpriteScaleUtil_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil CommonStrings ImageCopyUtil GameFeatureFactory Features Image ImageCache Exception

Type ImageScaleUtil Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_ImageScaleUtil_t:CommonStrings
    Field imageCopyUtil_ImageScaleUtil_t:ImageCopyUtil
    Field gameFeatureFactory_ImageScaleUtil_t:GameFeatureFactory
    Field features_ImageScaleUtil_t:Features
    Field NO_COPY_ImageScaleUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageScaleUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_ImageScaleUtil_t = CommonStrings_S.getInstance()
        Self.imageCopyUtil_ImageScaleUtil_t = ImageCopyUtil_S.getInstance()
        Self.gameFeatureFactory_ImageScaleUtil_t = GameFeatureFactory_S.getInstance()
        Self.features_ImageScaleUtil_t = Features_S.getInstance()
        Self.NO_COPY_ImageScaleUtil = "SWT should not copy images after initial loading as the alpha is not honored"
    End Method
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
        Self.jfields_ImageScaleUtil()
        Return Self
    End Method
    

    Method createImage2:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int)
        Return Self.createImage3(imageCache_l, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, True)
    End Method
    

    Method createImage3:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int, mutable:Int)
        If (Not Self.features_ImageScaleUtil_t.isFeature(Self.gameFeatureFactory_ImageScaleUtil_t.POST_IMAGE_LOADING_MODIFICATION)) Then
            Self.logUtil_t.putF(Self.NO_COPY_ImageScaleUtil, Self, Self.commonStrings_ImageScaleUtil_t.CONSTRUCTOR_t)
            Return originalImage
        End If
        Local width:Int = originalImage.getWidth()
        Local height:Int = originalImage.getHeight()
        Local scaleX:Float = scaleNominatorX / scaleDenominatorX
        Local scaleY:Float = scaleNominatorY / scaleDenominatorY
        Local scaledImage:Image = Self.imageCopyUtil_ImageScaleUtil_t.createImageWH(originalImage, JR.d2i((scaleX * Float(width))), JR.d2i((scaleY * Float(height))), mutable)
        Return scaledImage
    End Method
    

    Method scale2(originalImage:Image, originalImageArray:Image[], ximageToShowArray:Image[], unused:Int, scaleX:Float, scaleY:Float, maxScaleX:Float, maxScaleY:Float)
        Self.scale(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY, True)
    End Method
    

    Method scale(originalImage:Image, originalImageArray:Image[], ximageToShowArray:Image[], unused:Int, scaleX:Float, scaleY:Float, maxScaleX:Float, maxScaleY:Float, mutable:Int)
        Local width:Int = originalImage.getWidth()
        Local height:Int = originalImage.getHeight()
        Local scaledImage:Image = Self.imageCopyUtil_ImageScaleUtil_t.createImageWH(originalImage, JR.d2i((scaleX * Float(width))), JR.d2i((scaleY * Float(height))), mutable)
        originalImageArray[0] = scaledImage
    End Method
End Type

Type ImageScaleUtil_S
    Global jinst:ImageScaleUtil_S
    Field instance:ImageScaleUtil

    Function jc:ImageScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageScaleUtil.jinit_ImageScaleUtil()
    End Method
    

    Function getInstance:ImageScaleUtil()
        Return ImageScaleUtil_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageUtil ImageJ2SEUtil ImageCreationUtil Image ImageCache Exception BufferedImage AffineTransform Graphics2D

Type ImageScaleUtil Extends JObject
    Field imageUtil_ImageScaleUtil_t:ImageUtil
    Field imageJ2SEUtil_ImageScaleUtil_t:ImageJ2SEUtil
    Field imageCreationUtil_ImageScaleUtil_t:ImageCreationUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageScaleUtil()
        Self.imageUtil_ImageScaleUtil_t = ImageUtil_S.getInstance()
        Self.imageJ2SEUtil_ImageScaleUtil_t = ImageJ2SEUtil_S.getInstance()
        Self.imageCreationUtil_ImageScaleUtil_t = ImageCreationUtil_S.getInstance()
    End Method
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
        Self.jfields_ImageScaleUtil()
        Return Self
    End Method
    

    Method createImage2:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int)
        Return Self.createImage3(imageCache_l, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, True)
    End Method
    

    Method createImage3:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int, mutable:Int)
        Local width:Int = originalImage.getWidth()
        Local height:Int = originalImage.getHeight()
        Local scaleX:Float = scaleNominatorX / scaleDenominatorX
        Local scaleY:Float = scaleNominatorY / scaleDenominatorY
        Local image_l:Image
        If cached Then
            image_l = imageCache_l.get(JR.className(Self), JR.d2i((Float(width) * scaleX)), JR.d2i((Float(height) * scaleY)))
        Else
            image_l = imageCache_l.get("createImage", JR.d2i((Float(width) * scaleX)), JR.d2i((Float(height) * scaleY)))
        End If
        Self.scale(originalImage, image_l, scaleX, scaleY, True)
        Return image_l
    End Method
    

    Method scale2(originalImage:Image, originalImageArray:Image[], ximageToShowArray:Image[], unused:Int, scaleX:Float, scaleY:Float, maxScaleX:Float, maxScaleY:Float)
        If ((maxScaleX * Float(originalImage.getWidth())) > Float(originalImageArray[0].getWidth())) Or ((maxScaleY * Float(originalImage.getHeight())) > Float(originalImageArray[0].getHeight())) Then
            originalImageArray[0] = Self.imageCreationUtil_ImageScaleUtil_t.createImage(originalImage.getWidth(), originalImage.getHeight(), maxScaleX, maxScaleY)
        End If
        Self.scale(originalImage, originalImageArray[0], scaleX, scaleY, False)
    End Method
    

    Method scale(originalImage:Image, newMaxSizeImage:Image, scaleX:Float, scaleY:Float, clear:Int)
        Local bufferedImage_l:BufferedImage = Self.imageUtil_ImageScaleUtil_t.getBufferedImage(originalImage)
        Local newBufferedImage:BufferedImage = Self.imageUtil_ImageScaleUtil_t.getBufferedImage(newMaxSizeImage)
        Local at:AffineTransform = AffineTransform_S.getScaleInstance(scaleX, scaleY)
        Local g:Graphics2D = newBufferedImage.createGraphics()
        If clear Then
            g.setBackground(Self.imageJ2SEUtil_ImageScaleUtil_t.TRANSPARENT_COLOR)
            g.clearRect(0, 0, newBufferedImage.getWidth(), newBufferedImage.getHeight())
        End If
        g.drawRenderedImage(bufferedImage_l, at)
        g.dispose()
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


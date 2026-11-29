' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses HTMLPlaynUtil Image ImageCache Exception ImageCreationUtil CoreImage MicroemuPlaynImmutableImage MicroemuPlaynMutableImage ImageImpl Canvas

Type ImageScaleUtil Extends JObject
    Field playnUtil_ImageScaleUtil:HTMLPlaynUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageScaleUtil()
        Self.playnUtil_ImageScaleUtil = HTMLPlaynUtil_S.getInstance()
    End Method
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
        Self.jfields_ImageScaleUtil()
        Return Self
    End Method
    

    Method createImage2:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int)
        Return Self.createImage3(imageCache_l, originalImage, scaleNominatorX, scaleDenominatorX, scaleNominatorY, scaleDenominatorY, cached, True)
    End Method
    

    Method createImage3:Image(imageCache_l:ImageCache, originalImage:Image, scaleNominatorX:Float, scaleDenominatorX:Float, scaleNominatorY:Float, scaleDenominatorY:Float, cached:Int, mutable:Int)
        Local scaleX:Float = scaleNominatorX / scaleDenominatorX
        Local scaleY:Float = scaleNominatorY / scaleDenominatorY
        Return Self.createImage(imageCache_l, originalImage, scaleX, scaleY, cached)
    End Method
    

    Method createImage:Image(imageCache_l:ImageCache, originalImage:Image, scaleX:Float, scaleY:Float, cached:Int)
        Return Self.createImageInternal(originalImage, scaleX, scaleY)
    End Method
    

    Method createImageInternal:Image(originalImage:Image, scaleX:Float, scaleY:Float)
        Local image_l:Image = ImageCreationUtil_S.getInstance().createImageWH(JR.d2i((Float(originalImage.getWidth()) * scaleX)), JR.d2i((Float(originalImage.getHeight()) * scaleY)))
        If image_l.isMutable() Then
            Local originalPlayNImage:CoreImage = Null
            If originalImage.isMutable() Then
                Local originalHTMLImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(originalImage)
                originalPlayNImage = CoreImage(originalHTMLImage.getImage())
            Else
                Local originalHTMLImage:MicroemuPlaynImmutableImage = MicroemuPlaynImmutableImage(originalImage)
                originalPlayNImage = CoreImage(originalHTMLImage.getImage())
            End If
            Local htmlImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(image_l)
            Local canvasImage:ImageImpl = ImageImpl(htmlImage.getImage())
            Local canvas_l:Canvas = Self.playnUtil_ImageScaleUtil.getCanvas(canvasImage)
            canvas_l.drawScale(originalPlayNImage, 0, 0, image_l.getWidth(), image_l.getHeight(), 0, 0, originalImage.getWidth(), originalImage.getHeight())
            Return image_l
        Else
            Throw New Exception.jinit_Exception("Not Mutable")
        End If
        Return Null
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


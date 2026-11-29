' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Image ImageCache Exception ImageCreationUtil MicroemuPlaynImmutableImage MicroemuPlaynMutableImage CanvasImage CanvasSurface

Type ImageScaleUtil Extends JObject
    

    Method jinit_ImageScaleUtil:ImageScaleUtil()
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
        Local image_l:Image = ImageCreationUtil_S.getInstance().getInstance(JR.d2i((Float(originalImage.getWidth()) * scaleX)), JR.d2i((Float(originalImage.getHeight()) * scaleY)))
        If image_l.isMutable() Then
            Local originalPlayNImage:Image = Null
            If originalImage.isMutable() Then
                Local originalHTMLImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(originalImage)
                originalPlayNImage = Image(originalHTMLImage.getImage())
            Else
                Local originalHTMLImage:MicroemuPlaynImmutableImage = MicroemuPlaynImmutableImage(originalImage)
                originalPlayNImage = Image(originalHTMLImage.getImage())
            End If
            Local htmlImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(image_l)
            Local canvasImage_l:CanvasImage = CanvasImage(htmlImage.getImage())
            Local canvasSurface_l:CanvasSurface = htmlImage.getCanvasSurface(canvasImage_l)
            canvasSurface_l.drawImage(originalPlayNImage, 0, 0, image_l.getWidth(), image_l.getHeight(), 0, 0, originalPlayNImage.width(), originalPlayNImage.height())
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


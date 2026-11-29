' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageCreationUtil Image Exception MicroemuPlaynImmutableImage MicroemuPlaynMutableImage CanvasImage CanvasSurface JMath

Type ImageRotationUtil Extends JObject
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Return Self
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Local image_l:Image = ImageCreationUtil_S.getInstance().getInstance(originalImage.getWidth(), originalImage.getHeight())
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
            canvasSurface_l.translate(originalPlayNImage.width() / 2, originalPlayNImage.height() / 2)
            canvasSurface_l.rotate(Float(JMath_S.toRadians(rotationInDegrees)))
            canvasSurface_l.drawImage(originalPlayNImage, -originalPlayNImage.width() / 2, -originalPlayNImage.height() / 2)
            Return image_l
        Else
            Throw New Exception.jinit_Exception("Not Mutable")
        End If
        Return Null
    End Method
End Type

Type ImageRotationUtil_S
    Global jinst:ImageRotationUtil_S
    Field instance:ImageRotationUtil

    Function jc:ImageRotationUtil_S()
        If jinst = Null Then
            jinst = New ImageRotationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageRotationUtil.jinit_ImageRotationUtil()
    End Method
    

    Function getInstance:ImageRotationUtil()
        Return ImageRotationUtil_S.jc().instance
    End Function
End Type


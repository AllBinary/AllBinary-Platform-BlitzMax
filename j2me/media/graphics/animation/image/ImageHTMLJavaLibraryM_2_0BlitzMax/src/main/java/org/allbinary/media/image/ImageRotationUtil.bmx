' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses HTMLPlaynUtil MicroemuPlaynMutableImage ImageImpl Canvas Image JMath CoreImage MicroemuPlaynImmutableImage ImageCreationUtil Exception

Type ImageRotationUtil Extends JObject
    Field playnUtil_ImageRotationUtil:HTMLPlaynUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageRotationUtil()
        Self.playnUtil_ImageRotationUtil = HTMLPlaynUtil_S.getInstance()
    End Method
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Self.jfields_ImageRotationUtil()
        Return Self
    End Method
    

    Method rotateImage:Image(originalImage:Image, image_l:Image, totalAngle:Int)
        If image_l.isMutable() Then
            Local htmlImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(image_l)
            Local canvasImage:ImageImpl = ImageImpl(htmlImage.getImage())
            Local canvas_l:Canvas = Self.playnUtil_ImageRotationUtil.getCanvas(canvasImage)
            canvas_l.save()
            canvas_l.clear()
            canvas_l.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2)
            Local image2:Image = Self.rotateImageCanvasSurface(originalImage, image_l, canvas_l, totalAngle)
            Self.drawImage(originalImage, image_l, canvas_l)
            canvas_l.restore()
            Return image2
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method rotateImageCanvasSurfaceClear:Image(originalImage:Image, image_l:Image, canvasSurface:Canvas, totalAngle:Int)
        If image_l.isMutable() Then
            canvasSurface.translate(-originalImage.getWidth() / 2, -originalImage.getHeight() / 2)
            canvasSurface.clear()
            canvasSurface.translate(originalImage.getWidth() / 2, originalImage.getHeight() / 2)
            Return Self.rotateImageCanvasSurface(originalImage, image_l, canvasSurface, totalAngle)
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method rotateImageCanvasSurface:Image(originalImage:Image, image_l:Image, canvasSurface:Canvas, totalAngle:Int)
        If image_l.isMutable() Then
            canvasSurface.rotate(Float(JMath_S.toRadians(totalAngle)))
            Return image_l
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method drawImage(originalImage:Image, image_l:Image, canvasSurface:Canvas)
        Local originalPlayNImage:CoreImage = Null
        If originalImage.isMutable() Then
            Local originalHTMLImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(originalImage)
            originalPlayNImage = CoreImage(originalHTMLImage.getImage())
        Else
            Local originalHTMLImage:MicroemuPlaynImmutableImage = MicroemuPlaynImmutableImage(originalImage)
            originalPlayNImage = CoreImage(originalHTMLImage.getImage())
        End If
        canvasSurface.draw(originalPlayNImage, -originalImage.getWidth() / 2, -originalImage.getHeight() / 2)
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Local image_l:Image = ImageCreationUtil_S.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        Local rotatedImage:Image = Self.rotateImage(originalImage, image_l, rotationInDegrees)
        If rotatedImage = Null Then
            Throw New Exception.jinit_Exception("Not Mutable")
        End If
        Return rotatedImage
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


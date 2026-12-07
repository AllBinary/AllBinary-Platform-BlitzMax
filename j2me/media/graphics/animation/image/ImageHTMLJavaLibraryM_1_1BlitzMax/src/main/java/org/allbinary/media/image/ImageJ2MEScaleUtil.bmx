' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses LogUtil Image Exception MicroemuPlaynImmutableImage MicroemuPlaynMutableImage CanvasImage CanvasSurface

Type ImageJ2MEScaleUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageJ2MEScaleUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageJ2MEScaleUtil:ImageJ2MEScaleUtil()
        Self.jfields_ImageJ2MEScaleUtil()
        Return Self
    End Method
    

    Method scaleArray:Image[](images:Image[], width:Int, height:Int)
        Local scaledImages:Image[] = New Image[images.Length]
        If 1 Then
            Local index:Int = images.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            scaledImages[index] = Self.scale(images[index], width, height)
            Wend
        End If
        Return scaledImages
    End Method
    

    Method scale:Image(image_l:Image, width:Int, height:Int)
        Local originalPlayNImage:Image = Null
        If image_l.isMutable() Then
            Local originalHTMLImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(image_l)
            originalPlayNImage = Image(originalHTMLImage.getImage())
        Else
            Local originalHTMLImage:MicroemuPlaynImmutableImage = MicroemuPlaynImmutableImage(image_l)
            originalPlayNImage = Image(originalHTMLImage.getImage())
        End If
        Local scaledImage:Image = Image_S.createImageWH(width, height)
        Local htmlImage:MicroemuPlaynMutableImage = MicroemuPlaynMutableImage(scaledImage)
        Local canvasImage_l:CanvasImage = CanvasImage(htmlImage.getImage())
        Local canvasSurface_l:CanvasSurface = htmlImage.getCanvasSurface(canvasImage_l)
        canvasSurface_l.drawImage(originalPlayNImage, 0, 0, scaledImage.getWidth(), scaledImage.getHeight(), 0, 0, image_l.getWidth(), image_l.getHeight())
        Return scaledImage
    End Method
End Type

Type ImageJ2MEScaleUtil_S
    Global jinst:ImageJ2MEScaleUtil_S
    Field instance:ImageJ2MEScaleUtil

    Function jc:ImageJ2MEScaleUtil_S()
        If jinst = Null Then
            jinst = New ImageJ2MEScaleUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageJ2MEScaleUtil.jinit_ImageJ2MEScaleUtil()
    End Method
    

    Function getInstance:ImageJ2MEScaleUtil()
        Return ImageJ2MEScaleUtil_S.jc().instance
    End Function
End Type


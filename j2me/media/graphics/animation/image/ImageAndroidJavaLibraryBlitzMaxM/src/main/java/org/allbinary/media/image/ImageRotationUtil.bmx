' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses Matrix Anchor ImageCreationUtil Image Exception MicroemuAndroidImageInterface Bitmap Canvas

Type ImageRotationUtil Extends JObject
    Field matrix_ImageRotationUtil_t:Matrix
    Field anchor_ImageRotationUtil:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageRotationUtil()
        Self.matrix_ImageRotationUtil_t = New Matrix.jinit_Matrix()
        Self.anchor_ImageRotationUtil = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Self.jfields_ImageRotationUtil()
        Return Self
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Local image_l:Image = ImageCreationUtil_S.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        If image_l.isMutable() Then
            Local bitmap_l:Bitmap = (MicroemuAndroidImageInterface(image_l)).getBitmap()
            Local width:Int = bitmap_l.getWidth()
            Local height:Int = bitmap_l.getHeight()
            Self.matrix_ImageRotationUtil_t.setRotate(Float(rotationInDegrees), Float((width Sar 1)), Float((height Sar 1)))
            Local canvas_l:Canvas = (MicroemuAndroidImageInterface(image_l)).getCanvas()
            canvas_l.concat(Self.matrix_ImageRotationUtil_t)
            image_l.getGraphics().drawImage(originalImage, 0, 0, Self.anchor_ImageRotationUtil)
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


' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageJ2SERotationUtil PreLogUtil Exception MicroemuJ2SEMutableImage BufferedImage MicroemuJ2SEImmutableImage Image ImageCreationUtil

Type ImageRotationUtil Extends JObject
    Field imageJ2SERotationUtil_ImageRotationUtil_t:ImageJ2SERotationUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageRotationUtil()
        Self.imageJ2SERotationUtil_ImageRotationUtil_t = ImageJ2SERotationUtil_S.getInstance()
    End Method
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Self.jfields_ImageRotationUtil()
        Return Self
    End Method
    

    Method rotateImage(originalImage:Image, image_l:Image, totalAngle:Int)
        If image_l.isMutable() Then
            Local j2seImage:MicroemuJ2SEMutableImage = MicroemuJ2SEMutableImage(image_l)
            Local newBufferedImage:BufferedImage = BufferedImage(j2seImage.getImage())
            Local originalAwtImage:Image = Null
            If originalImage.isMutable() Then
                Local originalJ2SEImage:MicroemuJ2SEMutableImage = MicroemuJ2SEMutableImage(originalImage)
                originalAwtImage = Image(originalJ2SEImage.getImage())
            Else
                Local originalJ2SEImage:MicroemuJ2SEImmutableImage = MicroemuJ2SEImmutableImage(originalImage)
                originalAwtImage = Image(originalJ2SEImage.getImage())
            End If
            Self.imageJ2SERotationUtil_ImageRotationUtil_t.rotateImage(originalAwtImage, newBufferedImage, totalAngle)
        Else
            PreLogUtil_S.putOE("Not Mutable", Self, "getRotatedImage", New Exception.jinit_Exception())
        End If
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Local image_l:Image = ImageCreationUtil_S.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight())
        If image_l.isMutable() Then
            Local originalAwtImage:Image = Null
            If originalImage.isMutable() Then
                Local originalJ2SEImage:MicroemuJ2SEMutableImage = MicroemuJ2SEMutableImage(originalImage)
                originalAwtImage = Image(originalJ2SEImage.getImage())
            Else
                Local originalJ2SEImage:MicroemuJ2SEImmutableImage = MicroemuJ2SEImmutableImage(originalImage)
                originalAwtImage = Image(originalJ2SEImage.getImage())
            End If
            Local j2seImage:MicroemuJ2SEMutableImage = MicroemuJ2SEMutableImage(image_l)
            Local newBufferedImage:BufferedImage = BufferedImage(j2seImage.getImage())
            Local bufferedImage_l:BufferedImage = Self.imageJ2SERotationUtil_ImageRotationUtil_t.createRotatedImage(originalAwtImage, newBufferedImage, rotationInDegrees)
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


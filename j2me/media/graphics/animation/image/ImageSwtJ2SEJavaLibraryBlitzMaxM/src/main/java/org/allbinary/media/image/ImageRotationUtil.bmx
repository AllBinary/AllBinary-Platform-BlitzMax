' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses ImageSwtRotationUtil Features Image OpenGLFeatureFactory OpenGLESImage PreLogUtil SwtOpenGLESImageBridge SwtGC MicroemuSwtMutableImage Exception

Type ImageRotationUtil Extends JObject
    Field imageSwtRotationUtil_ImageRotationUtil_t:ImageSwtRotationUtil
    Field features_ImageRotationUtil_t:Features

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageRotationUtil()
        Self.imageSwtRotationUtil_ImageRotationUtil_t = ImageSwtRotationUtil_S.getInstance()
        Self.features_ImageRotationUtil_t = Features_S.getInstance()
    End Method
    

    Method jinit_ImageRotationUtil:ImageRotationUtil()
        Self.jfields_ImageRotationUtil()
        Return Self
    End Method
    

    Method rotateImage(originalImage:Image, image_l:Image, totalAngle:Int)
        Local originalImage2:Image = originalImage
        If Self.features_ImageRotationUtil_t.isFeature(OpenGLFeatureFactory_S.getInstance().OPENGL) Then
            If image_l.getType() >= OpenGLESImage_S.jc().TYPE_ Then
                Local openGLESImage_l:OpenGLESImage = OpenGLESImage(SwtOpenGLESImageBridge_S.getOpenGLESImage(image_l))
                openGLESImage_l.openGLESImageProperties_t.angle = totalAngle
                Return
            Else
                PreLogUtil_S.put((("OpenGL but image is: " + JR.str(image_l)) + " type: ") + String(image_l.getType()), Self, "rotateImage")
            End If
        End If
        Local originalSwtImage:SwtImage = (Image(originalImage2.getImage()))
        Local gc_l:SwtGC = Null
        Local copySwtImage:SwtImage = Null
        If image_l.isMutable() Then
            Local swtImage:MicroemuSwtMutableImage = MicroemuSwtMutableImage(image_l)
            copySwtImage = Image(swtImage.getImage())
            gc_l = swtImage.getGc()
            Self.imageSwtRotationUtil_ImageRotationUtil_t.rotateImage(originalSwtImage, copySwtImage, gc_l, totalAngle)
        Else
            PreLogUtil_S.put("No rotation for: " + image_l.toString(), Self, "rotateImage")
        End If
    End Method
    

    Method createRotatedImage:Image(originalImage:Image, rotationInDegrees:Int)
        Return originalImage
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


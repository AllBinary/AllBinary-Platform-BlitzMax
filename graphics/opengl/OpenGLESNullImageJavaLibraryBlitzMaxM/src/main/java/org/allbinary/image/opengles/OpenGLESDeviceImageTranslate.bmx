' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLESImageTranslate GL10 OpenGLESImage

Type OpenGLESDeviceImageTranslate Extends OpenGLESImageTranslate
    Field translateX:Float
    Field translateY:Float
    Field translateX2:Float
    Field translateY2:Float

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESDeviceImageTranslate()
        Self.translateX = 0.0:Float
        Self.translateY = 0.0:Float
        Self.translateX2 = 0.0:Float
        Self.translateY2 = 0.0:Float
    End Method

    Method jinit_OpenGLESDeviceImageTranslate:OpenGLESDeviceImageTranslate()
        Self.jinit_OpenGLESImageTranslate()
        Self.jfields_OpenGLESDeviceImageTranslate()
        Return Self
    End Method
    

    Method translate(gl:GL10, openGLESImage_l:OpenGLESImage, x:Float, y:Float)
        openGLESImage_l.imageProcessor.translate(gl, Self.translateX + (openGLESImage_l.openGLESImageProperties_t.scaleX * x), Self.translateY + (openGLESImage_l.openGLESImageProperties_t.scaleY * y))
    End Method
    

    Method translate2(gl:GL10, openGLESImage_l:OpenGLESImage)
        openGLESImage_l.imageProcessor.translate(gl, Self.translateX2, Self.translateY2)
    End Method
End Type

Type OpenGLESDeviceImageTranslate_S
    Global jinst:OpenGLESDeviceImageTranslate_S

    Function jc:OpenGLESDeviceImageTranslate_S()
        If jinst = Null Then
            jinst = New OpenGLESDeviceImageTranslate_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


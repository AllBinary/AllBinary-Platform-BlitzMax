' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses GL10 OpenGLESImage

Type OpenGLESImageTranslate Extends JObject

    Method jinit_OpenGLESImageTranslate:OpenGLESImageTranslate()
        Return Self
    End Method
    

    Method translate(gl:GL10, openGLESImage_l:OpenGLESImage, x:Float, y:Float)
        openGLESImage_l.imageProcessor.translate(gl, x, y)
    End Method
    

    Method translate2(gl:GL10, openGLESImage_l:OpenGLESImage)
    End Method
End Type

Type OpenGLESImageTranslate_S
    Global jinst:OpenGLESImageTranslate_S
    Field instance:OpenGLESImageTranslate

    Function jc:OpenGLESImageTranslate_S()
        If jinst = Null Then
            jinst = New OpenGLESImageTranslate_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESImageTranslate.jinit_OpenGLESImageTranslate()
    End Method
    

    Function getInstance:OpenGLESImageTranslate()
        Return OpenGLESImageTranslate_S.jc().instance
    End Function
End Type


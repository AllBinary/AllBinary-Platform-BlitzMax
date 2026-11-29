' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses GL10

Type OpenGLESImageProcessor Extends JObject

    Method jinit_OpenGLESImageProcessor:OpenGLESImageProcessor()
        Return Self
    End Method
    

    Method translate(gl:GL10, translateX:Float, translateY:Float)
        gl.glTranslatef(translateX, translateY, 0)
    End Method
    

    Method rotate(gl:GL10, angle:Float)
        gl.glRotatef(-angle, 0, 0, 1)
    End Method
    

    Method scale(gl:GL10, scaleX:Float, scaleY:Float)
        gl.glScalef(scaleX, scaleY, 1)
    End Method
    

    Method colorMask(gl:GL10, red:Float, green:Float, blue:Float, alpha:Float)
    End Method
End Type

Type OpenGLESImageProcessor_S
    Global jinst:OpenGLESImageProcessor_S
    Field instance:OpenGLESImageProcessor

    Function jc:OpenGLESImageProcessor_S()
        If jinst = Null Then
            jinst = New OpenGLESImageProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESImageProcessor.jinit_OpenGLESImageProcessor()
    End Method
    

    Function getInstance:OpenGLESImageProcessor()
        Return OpenGLESImageProcessor_S.jc().instance
    End Function
End Type


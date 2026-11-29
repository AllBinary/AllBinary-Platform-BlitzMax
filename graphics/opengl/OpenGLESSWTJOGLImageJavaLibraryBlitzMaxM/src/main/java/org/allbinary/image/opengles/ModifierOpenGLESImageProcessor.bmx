' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLESImageProcessor GL10

Type ModifierOpenGLESImageProcessor Extends OpenGLESImageProcessor

    Method jinit_ModifierOpenGLESImageProcessor:ModifierOpenGLESImageProcessor()
        Self.jinit_OpenGLESImageProcessor()
        Return Self
    End Method
    

    Method colorMask(gl:GL10, red:Float, green:Float, blue:Float, alpha:Float)
        gl.glColor4f(red, green, blue, alpha)
    End Method
End Type

Type ModifierOpenGLESImageProcessor_S
    Global jinst:ModifierOpenGLESImageProcessor_S
    Field instanceC:ModifierOpenGLESImageProcessor

    Function jc:ModifierOpenGLESImageProcessor_S()
        If jinst = Null Then
            jinst = New ModifierOpenGLESImageProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New ModifierOpenGLESImageProcessor.jinit_ModifierOpenGLESImageProcessor()
    End Method
    

    Function getInstance:ModifierOpenGLESImageProcessor()
        Return ModifierOpenGLESImageProcessor_S.jc().instanceC
    End Function
End Type


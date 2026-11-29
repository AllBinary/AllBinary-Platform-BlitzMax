' Generated Code Do Not Modify
' package org.platform.opengl
' juses RuntimeException GL10

Type OpenGLGLU Extends JObject

    Method jinit_OpenGLGLU:OpenGLGLU()
        Return Self
    End Method
    

    Method gluLookAt(gl:GL10, eyeX:Float, eyeY:Float, eyeZ:Float, centerX:Float, centerY:Float, centerZ:Float, upX:Float, upY:Float, upZ:Float)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method gluProject:Int(gl:GL10, objX:Float, objY:Float, objZ:Float, model:Float[], modelOffset:Int, project:Float[], projectOffset:Int, view:Int[], viewOffset:Int, win:Float[], winOffset:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method gluUnProject:Int(gl:GL10, winX:Float, winY:Float, winZ:Float, model:Float[], modelOffset:Int, project:Float[], projectOffset:Int, view:Int[], viewOffset:Int, obj:Float[], objOffset:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method glFrustumf(gl:GL10, lt:Float, rt:Float, btm:Float, top:Float, zNear:Float, zFar:Float)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLGLU_S
    Global jinst:OpenGLGLU_S
    Field instance:OpenGLGLU

    Function jc:OpenGLGLU_S()
        If jinst = Null Then
            jinst = New OpenGLGLU_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLGLU.jinit_OpenGLGLU()
    End Method
    

    Function getInstance:OpenGLGLU()
        Return OpenGLGLU_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses

Type OpenGLThreadUtil Extends JObject

    Method jinit_OpenGLThreadUtil:OpenGLThreadUtil()
        Return Self
    End Method
    

    Method set(glSurfaceView:Object)
    End Method
    

    Method onPause()
    End Method
    

    Method onResume()
    End Method
End Type

Type OpenGLThreadUtil_S
    Global jinst:OpenGLThreadUtil_S
    Field instance:OpenGLThreadUtil

    Function jc:OpenGLThreadUtil_S()
        If jinst = Null Then
            jinst = New OpenGLThreadUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLThreadUtil.jinit_OpenGLThreadUtil()
    End Method
    

    Function getInstance:OpenGLThreadUtil()
        Return OpenGLThreadUtil_S.jc().instance
    End Function
End Type


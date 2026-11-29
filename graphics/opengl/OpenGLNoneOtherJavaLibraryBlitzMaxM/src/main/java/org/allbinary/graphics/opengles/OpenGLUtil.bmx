' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses Image Runnable

Type OpenGLUtil Extends JObject

    Method jinit_OpenGLUtil:OpenGLUtil()
        Return Self
    End Method
    

    Method addImage:Image(image_l:Image)
        Return image_l
    End Method
    

    Method clear()
    End Method
    

    Method addRunnable(runnable_l:Runnable)
    End Method
End Type

Type OpenGLUtil_S
    Global jinst:OpenGLUtil_S
    Field instance:OpenGLUtil

    Function jc:OpenGLUtil_S()
        If jinst = Null Then
            jinst = New OpenGLUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLUtil.jinit_OpenGLUtil()
    End Method
    

    Function getInstance:OpenGLUtil()
        Return OpenGLUtil_S.jc().instance
    End Function
End Type


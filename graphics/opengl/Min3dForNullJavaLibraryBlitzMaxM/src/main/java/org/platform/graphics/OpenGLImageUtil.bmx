' Generated Code Do Not Modify
' package org.platform.graphics
' juses OpenGLImageUtilBase

Type OpenGLImageUtil Extends OpenGLImageUtilBase

    Method jinit_OpenGLImageUtil:OpenGLImageUtil()
        Self.jinit_OpenGLImageUtilBase()
        Return Self
    End Method
End Type

Type OpenGLImageUtil_S
    Global jinst:OpenGLImageUtil_S
    Field instance:OpenGLImageUtil

    Function jc:OpenGLImageUtil_S()
        If jinst = Null Then
            jinst = New OpenGLImageUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLImageUtil.jinit_OpenGLImageUtil()
    End Method
    

    Function getInstance:OpenGLImageUtil()
        Return OpenGLImageUtil_S.jc().instance
    End Function
End Type


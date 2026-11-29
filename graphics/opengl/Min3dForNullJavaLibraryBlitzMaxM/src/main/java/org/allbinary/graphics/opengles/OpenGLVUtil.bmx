' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses OpenGLVUtilBase

Type OpenGLVUtil Extends OpenGLVUtilBase

    Method jinit_OpenGLVUtil:OpenGLVUtil()
        Self.jinit_OpenGLVUtilBase()
        Return Self
    End Method
End Type

Type OpenGLVUtil_S
    Global jinst:OpenGLVUtil_S
    Field instance:OpenGLVUtil

    Function jc:OpenGLVUtil_S()
        If jinst = Null Then
            jinst = New OpenGLVUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLVUtil.jinit_OpenGLVUtil()
    End Method
    

    Function getInstance:OpenGLVUtil()
        Return OpenGLVUtil_S.jc().instance
    End Function
End Type


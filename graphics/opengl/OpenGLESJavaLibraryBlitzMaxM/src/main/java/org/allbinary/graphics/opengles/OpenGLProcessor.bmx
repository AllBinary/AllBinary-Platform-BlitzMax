' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses LogUtil CommonStrings GL10

Type OpenGLProcessor Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_OpenGLProcessor:OpenGLProcessor()
        Self.jfields_OpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10)
    End Method
End Type

Type OpenGLProcessor_S
    Global jinst:OpenGLProcessor_S

    Function jc:OpenGLProcessor_S()
        If jinst = Null Then
            jinst = New OpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


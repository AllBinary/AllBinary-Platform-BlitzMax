' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses

Type OpenGLStrings Extends JObject
    Field GL_ERROR_LABEL:String
    Field SET_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLStrings()
        Self.GL_ERROR_LABEL = "GLError: "
        Self.SET_t = "set(GL10)"
    End Method

    Method jinit_OpenGLStrings:OpenGLStrings()
        Self.jfields_OpenGLStrings()
        Return Self
    End Method
End Type

Type OpenGLStrings_S
    Global jinst:OpenGLStrings_S
    Field instance:OpenGLStrings

    Function jc:OpenGLStrings_S()
        If jinst = Null Then
            jinst = New OpenGLStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLStrings.jinit_OpenGLStrings()
    End Method
    

    Function getInstance:OpenGLStrings()
        Return OpenGLStrings_S.jc().instance
    End Function
End Type


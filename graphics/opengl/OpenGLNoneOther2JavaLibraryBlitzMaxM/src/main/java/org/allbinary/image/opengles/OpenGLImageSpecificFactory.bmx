' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses

Type OpenGLImageSpecificFactory Extends JObject
    Field updating:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLImageSpecificFactory()
        Self.updating = False
    End Method

    Method jinit_OpenGLImageSpecificFactory:OpenGLImageSpecificFactory()
        Self.jfields_OpenGLImageSpecificFactory()
        Return Self
    End Method
End Type

Type OpenGLImageSpecificFactory_S
    Global jinst:OpenGLImageSpecificFactory_S
    Field instance:OpenGLImageSpecificFactory

    Function jc:OpenGLImageSpecificFactory_S()
        If jinst = Null Then
            jinst = New OpenGLImageSpecificFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLImageSpecificFactory.jinit_OpenGLImageSpecificFactory()
    End Method
    

    Function getInstance:OpenGLImageSpecificFactory()
        Return OpenGLImageSpecificFactory_S.jc().instance
    End Function
End Type


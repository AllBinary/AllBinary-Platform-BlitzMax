' Generated Code Do Not Modify
' package org.allbinary.device
' juses OpenGLESGraphicsFactory

Type OpenGLESGraphicsCompositeFactory Extends JObject
    Field openGLESGraphicsFactory_OpenGLESGraphicsCompositeFactory_t:OpenGLESGraphicsFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESGraphicsCompositeFactory()
        Self.openGLESGraphicsFactory_OpenGLESGraphicsCompositeFactory_t = New OpenGLESGraphicsFactory.jinit_OpenGLESGraphicsFactory()
    End Method

    Method jinit_OpenGLESGraphicsCompositeFactory:OpenGLESGraphicsCompositeFactory()
        Self.jfields_OpenGLESGraphicsCompositeFactory()
        Return Self
    End Method
    

    Method set(openGLESGraphicsFactory_l:OpenGLESGraphicsFactory)
        Self.openGLESGraphicsFactory_OpenGLESGraphicsCompositeFactory_t = openGLESGraphicsFactory_l
    End Method
    

    Method get:OpenGLESGraphicsFactory()
        Return Self.openGLESGraphicsFactory_OpenGLESGraphicsCompositeFactory_t
    End Method
End Type

Type OpenGLESGraphicsCompositeFactory_S
    Global jinst:OpenGLESGraphicsCompositeFactory_S
    Field instance:OpenGLESGraphicsCompositeFactory

    Function jc:OpenGLESGraphicsCompositeFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESGraphicsCompositeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESGraphicsCompositeFactory.jinit_OpenGLESGraphicsCompositeFactory()
    End Method
    

    Function getInstance:OpenGLESGraphicsCompositeFactory()
        Return OpenGLESGraphicsCompositeFactory_S.jc().instance
    End Function
End Type


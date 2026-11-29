' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses CommonStrings GL10

Type OpenGLObject3dProcessor Extends JObject
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLObject3dProcessor()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_OpenGLObject3dProcessor:OpenGLObject3dProcessor()
        Self.jfields_OpenGLObject3dProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, object3d:Object)
    End Method
    

    Method process(gl:GL10, object3d:Object, index:Int)
    End Method
End Type

Type OpenGLObject3dProcessor_S
    Global jinst:OpenGLObject3dProcessor_S

    Function jc:OpenGLObject3dProcessor_S()
        If jinst = Null Then
            jinst = New OpenGLObject3dProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


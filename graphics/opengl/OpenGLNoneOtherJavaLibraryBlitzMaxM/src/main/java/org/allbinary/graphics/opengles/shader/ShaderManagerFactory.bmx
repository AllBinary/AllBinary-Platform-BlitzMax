' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderManager

Type ShaderManagerFactory Extends JObject

    Method jinit_ShaderManagerFactory:ShaderManagerFactory()
        Return Self
    End Method
    

    Method create:ShaderManager()
        Return ShaderManager_S.getInstance()
    End Method
End Type

Type ShaderManagerFactory_S
    Global jinst:ShaderManagerFactory_S
    Field instance:ShaderManagerFactory

    Function jc:ShaderManagerFactory_S()
        If jinst = Null Then
            jinst = New ShaderManagerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderManagerFactory.jinit_ShaderManagerFactory()
    End Method
    

    Function getInstance:ShaderManagerFactory()
        Return ShaderManagerFactory_S.jc().instance
    End Function
End Type


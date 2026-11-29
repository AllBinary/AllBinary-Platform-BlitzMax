' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderManager

Type LoadedShaderManager Extends JObject

    Method jinit_LoadedShaderManager:LoadedShaderManager()
        Return Self
    End Method
End Type

Type LoadedShaderManager_S
    Global jinst:LoadedShaderManager_S
    Field instance:ShaderManager

    Function jc:LoadedShaderManager_S()
        If jinst = Null Then
            jinst = New LoadedShaderManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderManager.jinit_ShaderManager(-1, -1)
    End Method
    

    Function getInstance:ShaderManager()
        Return LoadedShaderManager_S.jc().instance
    End Function
End Type


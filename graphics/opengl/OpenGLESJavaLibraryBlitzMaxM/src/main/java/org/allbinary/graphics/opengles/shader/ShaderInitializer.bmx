' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses CommonStrings GL10 Shader

Type ShaderInitializer Extends JObject
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShaderInitializer()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_ShaderInitializer:ShaderInitializer()
        Self.jfields_ShaderInitializer()
        Return Self
    End Method
    

    Method init:Int(gl:GL10, shader_l:Shader[], attributeArray:String[])
        Return -1
    End Method
End Type

Type ShaderInitializer_S
    Global jinst:ShaderInitializer_S
    Field instance:ShaderInitializer

    Function jc:ShaderInitializer_S()
        If jinst = Null Then
            jinst = New ShaderInitializer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderInitializer.jinit_ShaderInitializer()
    End Method
    

    Function getInstance:ShaderInitializer()
        Return ShaderInitializer_S.jc().instance
    End Function
End Type


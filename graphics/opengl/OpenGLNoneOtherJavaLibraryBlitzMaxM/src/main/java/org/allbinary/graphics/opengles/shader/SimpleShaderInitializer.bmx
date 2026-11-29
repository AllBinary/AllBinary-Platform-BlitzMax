' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderInitializer

Type SimpleShaderInitializer Extends ShaderInitializer

    Method jinit_SimpleShaderInitializer:SimpleShaderInitializer()
        Self.jinit_ShaderInitializer()
        Return Self
    End Method
End Type

Type SimpleShaderInitializer_S
    Global jinst:SimpleShaderInitializer_S
    Field instanceC:SimpleShaderInitializer

    Function jc:SimpleShaderInitializer_S()
        If jinst = Null Then
            jinst = New SimpleShaderInitializer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New SimpleShaderInitializer.jinit_SimpleShaderInitializer()
    End Method
    

    Function getInstance:SimpleShaderInitializer()
        Return SimpleShaderInitializer_S.jc().instanceC
    End Function
End Type


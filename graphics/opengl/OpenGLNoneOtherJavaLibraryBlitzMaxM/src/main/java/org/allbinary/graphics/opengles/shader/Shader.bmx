' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses StringUtil BasicArrayListUtil BasicArrayList

Type Shader Extends JObject
    Field shaderName:String
    Field shaderStringList:BasicArrayList
    Field shaderAsString:String
    Field shaderHandle:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Shader()
        Self.shaderName = StringUtil_S.getInstance().EMPTY_STRING
        Self.shaderStringList = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.shaderAsString = StringUtil_S.getInstance().EMPTY_STRING
    End Method

    Method jinit_Shader:Shader()
        Self.jfields_Shader()
        Return Self
    End Method
End Type

Type Shader_S
    Global jinst:Shader_S

    Function jc:Shader_S()
        If jinst = Null Then
            jinst = New Shader_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


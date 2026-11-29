' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses

Type ShaderStrings Extends JObject
    Field NO_PROGRAM_HANDLE:String
    Field UNIFORM_BLOCK_HANDLE:String
    Field UNIFORM_HANDLE:String
    Field UNIFORM_ATTRIBUTE_HANDLE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShaderStrings()
        Self.NO_PROGRAM_HANDLE = "No program handle"
        Self.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: "
        Self.UNIFORM_HANDLE = "Uniform Handle: "
        Self.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: "
    End Method

    Method jinit_ShaderStrings:ShaderStrings()
        Self.jfields_ShaderStrings()
        Return Self
    End Method
End Type

Type ShaderStrings_S
    Global jinst:ShaderStrings_S
    Field instance:ShaderStrings

    Function jc:ShaderStrings_S()
        If jinst = Null Then
            jinst = New ShaderStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderStrings.jinit_ShaderStrings()
    End Method
    

    Function getInstance:ShaderStrings()
        Return ShaderStrings_S.jc().instance
    End Function
End Type


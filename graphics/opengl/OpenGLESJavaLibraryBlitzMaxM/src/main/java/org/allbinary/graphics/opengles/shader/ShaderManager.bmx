' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses CommonStrings GL10 BasicArrayList

Type ShaderManager Extends JObject
    Field commonStrings_t:CommonStrings
    Field LOAD_SHADER:String
    Field __VERSION__:String
    Field GL_VERTEX_SHADER:Int
    Field GL_FRAGMENT_SHADER:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShaderManager()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.LOAD_SHADER = "loadShader"
        Self.__VERSION__ = "__VERSION__"
    End Method
    

    Method jinit_ShaderManager:ShaderManager(GL_VERTEX_SHADER:Int, GL_FRAGMENT_SHADER:Int)
        Self.jfields_ShaderManager()
        Self.GL_VERTEX_SHADER = GL_VERTEX_SHADER
        Self.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER
        Return Self
    End Method
    

    Method load:Int(gl:GL10, resource:String, shaderAsStringArray:String[], shaderType:Int)
        Return -1
    End Method
    

    Method loadShader:Int(gl:GL10, resource:String, stringList:BasicArrayList, shaderType:Int)
        Return -1
    End Method
End Type

Type ShaderManager_S
    Global jinst:ShaderManager_S
    Field instance:ShaderManager

    Function jc:ShaderManager_S()
        If jinst = Null Then
            jinst = New ShaderManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderManager.jinit_ShaderManager(-1, -1)
    End Method
    

    Function getInstance:ShaderManager()
        Return ShaderManager_S.jc().instance
    End Function
End Type


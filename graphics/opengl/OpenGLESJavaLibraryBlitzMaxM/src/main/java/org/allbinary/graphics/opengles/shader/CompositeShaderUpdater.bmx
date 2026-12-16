' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderUpdater CommonSeps ShaderStrings StringUtil NullUtil GL10 EGLConfig

Type CompositeShaderUpdater Extends ShaderUpdater
    Field commonSeps_t:CommonSeps
    Field shaderStrings_t:ShaderStrings
    Field uniformBlockHandleArray:Int[]
    Field uniformBlockArray:String[]
    Field uniformHandleArray:Int[]
    Field uniformArray:String[]
    Field attributeHandleArray:Int[]
    Field attributeArray:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompositeShaderUpdater()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.shaderStrings_t = ShaderStrings_S.getInstance()
    End Method
    

    Method jinit_CompositeShaderUpdater:CompositeShaderUpdater(uniformBlockArray:String[], uniformArray:String[], attributeArray:String[], attributeHandleArray:Int[])
        Self.jinit_ShaderUpdater()
        Self.jfields_CompositeShaderUpdater()
        Self.uniformBlockArray = uniformBlockArray
        Self.uniformBlockHandleArray = New Int[Self.uniformBlockArray.Length]
        Self.uniformArray = uniformArray
        Self.uniformHandleArray = New Int[Self.uniformArray.Length]
        Self.attributeArray = attributeArray
        Self.attributeHandleArray = attributeHandleArray
        Return Self
    End Method
    

    Method onSurfaceCreated_a3(gl:GL10, eglConfig_l:EGLConfig, programHandle:Int)
    End Method
    

    Method onSurfaceDestroyed(gl:GL10)
    End Method
End Type

Type CompositeShaderUpdater_S
    Global jinst:CompositeShaderUpdater_S
    Field instanceC:CompositeShaderUpdater

    Function jc:CompositeShaderUpdater_S()
        If jinst = Null Then
            jinst = New CompositeShaderUpdater_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New CompositeShaderUpdater.jinit_CompositeShaderUpdater(StringUtil_S.getInstance().getArrayInstance(), StringUtil_S.getInstance().getArrayInstance(), StringUtil_S.getInstance().getArrayInstance(), NullUtil_S.getInstance().NULL_INT_ARRAY)
    End Method
    

    Function getInstance:CompositeShaderUpdater()
        Return CompositeShaderUpdater_S.jc().instanceC
    End Function
End Type


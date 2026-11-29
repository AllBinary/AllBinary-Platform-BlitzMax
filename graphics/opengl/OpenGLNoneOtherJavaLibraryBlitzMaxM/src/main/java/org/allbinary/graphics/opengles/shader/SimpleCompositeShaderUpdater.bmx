' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses CompositeShaderUpdater

Type SimpleCompositeShaderUpdater Extends CompositeShaderUpdater
    

    Method jinit_SimpleCompositeShaderUpdater:SimpleCompositeShaderUpdater(uniformBlockArray:String[], uniformArray:String[], attributeArray:String[], attributeHandleArray:Int[])
        Self.jinit_CompositeShaderUpdater(uniformBlockArray, uniformArray, attributeArray, attributeHandleArray)
        Return Self
    End Method
End Type

Type SimpleCompositeShaderUpdater_S
    Global jinst:SimpleCompositeShaderUpdater_S

    Function jc:SimpleCompositeShaderUpdater_S()
        If jinst = Null Then
            jinst = New SimpleCompositeShaderUpdater_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


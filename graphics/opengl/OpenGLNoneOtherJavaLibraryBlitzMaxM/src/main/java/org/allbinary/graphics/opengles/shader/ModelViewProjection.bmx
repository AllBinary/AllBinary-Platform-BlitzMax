' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses NullUtil

Type ModelViewProjection Extends JObject

    Method jinit_ModelViewProjection:ModelViewProjection()
        Return Self
    End Method
    

    Method get:Float[]()
        Return NullUtil_S.getInstance().NULL_FLOAT_ARRAY
    End Method
End Type

Type ModelViewProjection_S
    Global jinst:ModelViewProjection_S
    Field instance:ModelViewProjection

    Function jc:ModelViewProjection_S()
        If jinst = Null Then
            jinst = New ModelViewProjection_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ModelViewProjection.jinit_ModelViewProjection()
    End Method
    

    Function getInstance:ModelViewProjection()
        Return ModelViewProjection_S.jc().instance
    End Function
End Type


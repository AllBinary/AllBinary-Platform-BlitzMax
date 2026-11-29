' Generated Code Do Not Modify
' package org.allbinary.business
' juses

Type DynamicObjectData Extends JObject
    

    Method jinit_DynamicObjectData:DynamicObjectData()
        Return Self
    End Method
End Type

Type DynamicObjectData_S
    Global jinst:DynamicObjectData_S
    Field NAME:String

    Function jc:DynamicObjectData_S()
        If jinst = Null Then
            jinst = New DynamicObjectData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "DYNAMICCOMPONENT_NAME"
    End Method
End Type


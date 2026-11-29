' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses

Type BasicUserRoleData Extends JObject
    

    Method jinit_BasicUserRoleData:BasicUserRoleData()
        Return Self
    End Method
End Type

Type BasicUserRoleData_S
    Global jinst:BasicUserRoleData_S
    Field NAME:String

    Function jc:BasicUserRoleData_S()
        If jinst = Null Then
            jinst = New BasicUserRoleData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "BASIC_USER_ROLE_NAME"
    End Method
End Type


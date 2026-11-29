' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses

Type UserRoleData Extends JObject
    

    Method jinit_UserRoleData:UserRoleData()
        Return Self
    End Method
End Type

Type UserRoleData_S
    Global jinst:UserRoleData_S
    Field NAME:String

    Function jc:UserRoleData_S()
        If jinst = Null Then
            jinst = New UserRoleData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ROLE"
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses

Type UsersData Extends JObject
    

    Method jinit_UsersData:UsersData()
        Return Self
    End Method
End Type

Type UsersData_S
    Global jinst:UsersData_S
    Field NAME:String

    Function jc:UsersData_S()
        If jinst = Null Then
            jinst = New UsersData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "USERS_NAME"
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses Exception UserRoleData StringValidationUtil UserRoleB UserRole UserInterface HashMap

Type CreateUserFactory Extends JObject
    

    Method jinit_CreateUserFactory:CreateUserFactory()
        Return Self
    End Method
End Type

Type CreateUserFactory_S
    Global jinst:CreateUserFactory_S

    Function jc:CreateUserFactory_S()
        If jinst = Null Then
            jinst = New CreateUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:UserInterface(hashMap_l:HashMap)
        If hashMap_l <> Null Then
            Local roleString:String = String(hashMap_l.get(UserRoleData_S.jc().NAME))
            If (Not StringValidationUtil_S.getInstance().isEmpty(roleString)) Then
                Local role:UserRole = UserRoleB_S.getRole(roleString)
                Return role.getUserFactory().getInstance(hashMap_l)
            Else
                Throw New Exception.jinit_Exception("No Role Specified")
            End If
        Else
            Throw New Exception.jinit_Exception("Null HashMap")
        End If
        Return Null
    End Function
End Type


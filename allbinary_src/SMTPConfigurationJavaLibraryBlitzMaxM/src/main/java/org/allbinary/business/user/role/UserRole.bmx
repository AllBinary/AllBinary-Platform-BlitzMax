' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses Serializable BasicUserRole UserFactoryInterface Exception

Type UserRole Extends JObject Implements Serializable
    Field basicUserRole_UserRole_t:BasicUserRole
    Field userFactoryInterface_UserRole_t:UserFactoryInterface
    

    Method jinit_UserRole:UserRole(aBasicUserRole:BasicUserRole, aUserFactoryInterface:UserFactoryInterface)
        Self.basicUserRole_UserRole_t = aBasicUserRole
        Self.userFactoryInterface_UserRole_t = aUserFactoryInterface
        Return Self
    End Method
    

    Method toString:String()
        Return Self.basicUserRole_UserRole_t.toString()
    End Method
    

    Method getBasicUserRole:BasicUserRole()
        Return Self.basicUserRole_UserRole_t
    End Method
    

    Method getUserFactory:UserFactoryInterface()
        Return Self.userFactoryInterface_UserRole_t
    End Method
    

    Method getSessionTimeout:Long()
        Return Self.basicUserRole_UserRole_t.getSessionTimeout()
    End Method
    

    Method getSessionInactivityTimeout:Long()
        Return Self.basicUserRole_UserRole_t.getSessionInactivityTimeout()
    End Method
End Type

Type UserRole_S
    Global jinst:UserRole_S

    Function jc:UserRole_S()
        If jinst = Null Then
            jinst = New UserRole_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


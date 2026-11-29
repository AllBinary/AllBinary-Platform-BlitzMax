' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses Serializable BasicUserRoles

Type BasicUserRole Extends JObject Implements Serializable
    Field m_int_RoleId_BasicUserRole:Int
    Field role_BasicUserRole:String
    Field displayValue_BasicUserRole:String
    Field sessionTimeout_BasicUserRole:Long
    Field sessionInactivityTimeout_BasicUserRole:Long
    

    Method jinit_BasicUserRole:BasicUserRole(aRole:String, a_int_RoleId:Int, aSessionTimeout:Long, aSessionInactivityTimeout:Long)
        Self.jinit_BasicUserRole(aRole, aRole, a_int_RoleId, aSessionTimeout, aSessionInactivityTimeout)
        Return Self
    End Method
    

    Method jinit_BasicUserRole:BasicUserRole(aRole:String, aDisplayValue:String, a_int_RoleId:Int, aSessionTimeout:Long, aSessionInactivityTimeout:Long)
        Self.m_int_RoleId_BasicUserRole = a_int_RoleId
        Self.role_BasicUserRole = aRole
        Self.displayValue_BasicUserRole = aDisplayValue
        Self.sessionTimeout_BasicUserRole = aSessionTimeout
        Self.sessionInactivityTimeout_BasicUserRole = aSessionInactivityTimeout
        BasicUserRoles_S.getInstance().roleVector.add(Self)
        Return Self
    End Method
    

    Method getRoleId:Int()
        Return Self.m_int_RoleId_BasicUserRole
    End Method
    

    Method getRole:String()
        Return Self.role_BasicUserRole
    End Method
    

    Method getSessionTimeout:Long()
        Return Self.sessionTimeout_BasicUserRole
    End Method
    

    Method getSessionInactivityTimeout:Long()
        Return Self.sessionInactivityTimeout_BasicUserRole
    End Method
    

    Method equals:Int(basicUserRole_l:BasicUserRole)
        If Self.getRoleId() = basicUserRole_l.getRoleId() Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Return Self.getRole()
    End Method
End Type

Type BasicUserRole_S
    Global jinst:BasicUserRole_S

    Function jc:BasicUserRole_S()
        If jinst = Null Then
            jinst = New BasicUserRole_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


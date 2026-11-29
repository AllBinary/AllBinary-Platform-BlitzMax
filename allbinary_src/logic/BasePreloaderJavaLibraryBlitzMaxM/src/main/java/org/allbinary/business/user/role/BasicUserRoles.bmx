' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses BasicArrayListD BasicArrayList BasicUserRole Exception

Type BasicUserRoles Extends JObject
    Field roleVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicUserRoles()
        Self.roleVector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_BasicUserRoles:BasicUserRoles()
        Self.jfields_BasicUserRoles()
        Return Self
    End Method
    

    Method getRole:BasicUserRole(role:String)
        Local roleVector:BasicArrayList = Self.getAll()
        Local size:Int = roleVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local userRole:BasicUserRole = BasicUserRole(roleVector.get(index))
            If (role).Compare(userRole.toString()) = 0 Then
                Return userRole
            End If
                index :+ 1
            Wend
        End If
        Throw New Exception.jinit_Exception("Unable to get role - Unknown Role")
    End Method
    

    Method getAll:BasicArrayList()
        Return Self.roleVector
    End Method
End Type

Type BasicUserRoles_S
    Global jinst:BasicUserRoles_S
    Field instance:BasicUserRoles

    Function jc:BasicUserRoles_S()
        If jinst = Null Then
            jinst = New BasicUserRoles_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicUserRoles.jinit_BasicUserRoles()
    End Method
    

    Function getInstance:BasicUserRoles()
        Return BasicUserRoles_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses UserRole BasicArrayListD BasicArrayList BasicUserRole UserFactoryInterface UserRoleFactory StringValidationUtil Exception

Type UserRoleB Extends UserRole
    

    Method jinit_UserRoleB:UserRoleB(aBasicUserRole:BasicUserRole, aUserFactoryInterface:UserFactoryInterface)
        Self.jinit_UserRole(aBasicUserRole, aUserFactoryInterface)
        UserRoleB_S.jc().roleVector.add(Self)
        Return Self
    End Method
End Type

Type UserRoleB_S
    Global jinst:UserRoleB_S
    Field roleVector:BasicArrayList

    Function jc:UserRoleB_S()
        If jinst = Null Then
            jinst = New UserRoleB_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.roleVector = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Function getRole:UserRole(role:String)
        UserRoleFactory_S.getInstance()
        If (Not StringValidationUtil_S.getInstance().isEmpty(role)) Then
            Local roleVector:BasicArrayList = UserRoleB_S.getAll()
            Local size:Int = roleVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local userRole_l:UserRole = UserRole(roleVector.get(index))
                If (role).Compare(userRole_l.toString()) = 0 Then
                    Return userRole_l
                End If
                    index :+ 1
                Wend
            End If
        End If
        Throw New Exception.jinit_Exception("Unable to get role - Unknown Role = " + role)
    End Function
    

    Function getAll:BasicArrayList()
        UserRoleFactory_S.getInstance()
        Return UserRoleB_S.jc().roleVector
    End Function
End Type


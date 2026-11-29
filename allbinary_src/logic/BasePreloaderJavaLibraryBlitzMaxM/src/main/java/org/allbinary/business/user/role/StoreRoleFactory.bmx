' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses BasicArrayListD BasicArrayList BasicUserRoleFactory

Type StoreRoleFactory Extends JObject
    Field roles_StoreRoleFactory:BasicArrayList
    Field subscriberRoles_StoreRoleFactory:BasicArrayList
    Field wholesaleRoles_StoreRoleFactory:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreRoleFactory()
        Self.roles_StoreRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.subscriberRoles_StoreRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.wholesaleRoles_StoreRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_StoreRoleFactory:StoreRoleFactory()
        Self.jfields_StoreRoleFactory()
        Local basicUserRoleFactory_l:BasicUserRoleFactory = BasicUserRoleFactory_S.getInstance()
        Self.roles_StoreRoleFactory.add(basicUserRoleFactory_l.CUSTOMER)
        Self.roles_StoreRoleFactory.add(basicUserRoleFactory_l.SUBSCRIBERCUSTOMER)
        Self.roles_StoreRoleFactory.add(basicUserRoleFactory_l.WHOLESALECUSTOMER)
        Self.subscriberRoles_StoreRoleFactory.add(basicUserRoleFactory_l.SUBSCRIBERCUSTOMER)
        Self.wholesaleRoles_StoreRoleFactory.add(basicUserRoleFactory_l.WHOLESALECUSTOMER)
        Return Self
    End Method
    

    Method getRoles:BasicArrayList()
        Return Self.roles_StoreRoleFactory
    End Method
    

    Method getSubscriberRoles:BasicArrayList()
        Return Self.subscriberRoles_StoreRoleFactory
    End Method
    

    Method getWholesaleRoles:BasicArrayList()
        Return Self.wholesaleRoles_StoreRoleFactory
    End Method
End Type

Type StoreRoleFactory_S
    Global jinst:StoreRoleFactory_S
    Field instance:StoreRoleFactory

    Function jc:StoreRoleFactory_S()
        If jinst = Null Then
            jinst = New StoreRoleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreRoleFactory.jinit_StoreRoleFactory()
    End Method
    

    Function getInstance:StoreRoleFactory()
        Return StoreRoleFactory_S.jc().instance
    End Function
End Type


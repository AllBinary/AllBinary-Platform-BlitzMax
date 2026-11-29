' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses BasicUserRoleFactory UserRoleB UserRole AdminUserFactory UserFactory SubscriberUserFactory WholesaleUserFactory StoreAdminUserFactory ProductStoreAdminUserFactory CustomerStoreAdminUserFactory PaymentStoreAdminUserFactory OrderStoreAdminUserFactory WebStoreAdminUserFactory ReviewOrderStoreAdminUserFactory ShipOrderStoreAdminUserFactory AdjustOrderStoreAdminUserFactory WorkflowEditorWebStoreAdminUserFactory WizardWebStoreAdminUserFactory ViewEditorWebStoreAdminUserFactory

Type UserRoleFactory Extends JObject
    Field basicUserRoleFactory_UserRoleFactory_t:BasicUserRoleFactory
    Field INSTALLER:UserRole
    Field ADMINISTRATOR:UserRole
    Field CUSTOMER:UserRole
    Field SUBSCRIBERCUSTOMER:UserRole
    Field WHOLESALECUSTOMER:UserRole
    Field STOREMANAGER:UserRole
    Field PRODUCTMANAGER:UserRole
    Field CUSTOMERMANAGER:UserRole
    Field PAYMENTMANAGER:UserRole
    Field ORDERMANAGER:UserRole
    Field WEBMANAGER:UserRole
    Field REVIEWER:UserRole
    Field SHIPPING:UserRole
    Field ADJUSTER:UserRole
    Field WORKFLOWEDITOR:UserRole
    Field WIZARD:UserRole
    Field VIEWEDITOR:UserRole

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserRoleFactory()
        Self.basicUserRoleFactory_UserRoleFactory_t = BasicUserRoleFactory_S.getInstance()
        Self.INSTALLER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.INSTALLER, Null)
        Self.ADMINISTRATOR = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.ADMINISTRATOR, New AdminUserFactory.jinit_AdminUserFactory())
        Self.CUSTOMER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.CUSTOMER, New UserFactory.jinit_UserFactory())
        Self.SUBSCRIBERCUSTOMER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.SUBSCRIBERCUSTOMER, New SubscriberUserFactory.jinit_SubscriberUserFactory())
        Self.WHOLESALECUSTOMER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.WHOLESALECUSTOMER, New WholesaleUserFactory.jinit_WholesaleUserFactory())
        Self.STOREMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.STOREMANAGER, New StoreAdminUserFactory.jinit_StoreAdminUserFactory())
        Self.PRODUCTMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.PRODUCTMANAGER, New ProductStoreAdminUserFactory.jinit_ProductStoreAdminUserFactory())
        Self.CUSTOMERMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.CUSTOMERMANAGER, New CustomerStoreAdminUserFactory.jinit_CustomerStoreAdminUserFactory())
        Self.PAYMENTMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.PAYMENTMANAGER, New PaymentStoreAdminUserFactory.jinit_PaymentStoreAdminUserFactory())
        Self.ORDERMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.ORDERMANAGER, New OrderStoreAdminUserFactory.jinit_OrderStoreAdminUserFactory())
        Self.WEBMANAGER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.WEBMANAGER, New WebStoreAdminUserFactory.jinit_WebStoreAdminUserFactory())
        Self.REVIEWER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.REVIEWER, New ReviewOrderStoreAdminUserFactory.jinit_ReviewOrderStoreAdminUserFactory())
        Self.SHIPPING = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.SHIPPING, New ShipOrderStoreAdminUserFactory.jinit_ShipOrderStoreAdminUserFactory())
        Self.ADJUSTER = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.ADJUSTER, New AdjustOrderStoreAdminUserFactory.jinit_AdjustOrderStoreAdminUserFactory())
        Self.WORKFLOWEDITOR = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.WORKFLOWEDITOR, New WorkflowEditorWebStoreAdminUserFactory.jinit_WorkflowEditorWebStoreAdminUserFactory())
        Self.WIZARD = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.WIZARD, New WizardWebStoreAdminUserFactory.jinit_WizardWebStoreAdminUserFactory())
        Self.VIEWEDITOR = New UserRoleB.jinit_UserRoleB(Self.basicUserRoleFactory_UserRoleFactory_t.VIEWEDITOR, New ViewEditorWebStoreAdminUserFactory.jinit_ViewEditorWebStoreAdminUserFactory())
    End Method

    Method jinit_UserRoleFactory:UserRoleFactory()
        Self.jfields_UserRoleFactory()
        Return Self
    End Method
End Type

Type UserRoleFactory_S
    Global jinst:UserRoleFactory_S
    Field instance:UserRoleFactory

    Function jc:UserRoleFactory_S()
        If jinst = Null Then
            jinst = New UserRoleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UserRoleFactory.jinit_UserRoleFactory()
    End Method
    

    Function getInstance:UserRoleFactory()
        Return UserRoleFactory_S.jc().instance
    End Function
End Type


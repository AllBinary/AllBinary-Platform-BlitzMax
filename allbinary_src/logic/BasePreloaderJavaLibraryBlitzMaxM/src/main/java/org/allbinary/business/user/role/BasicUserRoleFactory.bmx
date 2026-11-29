' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses BasicUserRole

Type BasicUserRoleFactory Extends JObject
    Field INACTIVITYTIMEOUT_BasicUserRoleFactory:Long
    Field CUSTOMERTIMEOUT_BasicUserRoleFactory:Long
    Field CUSTOMERMAXSESSIONTIME_BasicUserRoleFactory:Long
    Field MAXSESSIONTIME_BasicUserRoleFactory:Long
    Field INSTALLER:BasicUserRole
    Field ADMINISTRATOR:BasicUserRole
    Field CUSTOMER:BasicUserRole
    Field SUBSCRIBERCUSTOMER:BasicUserRole
    Field WHOLESALECUSTOMER:BasicUserRole
    Field STOREMANAGER:BasicUserRole
    Field PRODUCTMANAGER:BasicUserRole
    Field CUSTOMERMANAGER:BasicUserRole
    Field PAYMENTMANAGER:BasicUserRole
    Field ORDERMANAGER:BasicUserRole
    Field WEBMANAGER:BasicUserRole
    Field REVIEWER:BasicUserRole
    Field SHIPPING:BasicUserRole
    Field ADJUSTER:BasicUserRole
    Field WORKFLOWEDITOR:BasicUserRole
    Field WIZARD:BasicUserRole
    Field VIEWEDITOR:BasicUserRole

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicUserRoleFactory()
        Self.INACTIVITYTIMEOUT_BasicUserRoleFactory = 360000000:Long
        Self.CUSTOMERTIMEOUT_BasicUserRoleFactory = 360000000:Long
        Self.CUSTOMERMAXSESSIONTIME_BasicUserRoleFactory = 360000000:Long
        Self.MAXSESSIONTIME_BasicUserRoleFactory = 360000000:Long
        Self.INSTALLER = New BasicUserRole.jinit_BasicUserRole("Installer", 16, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.ADMINISTRATOR = New BasicUserRole.jinit_BasicUserRole("Administrator", 0, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.CUSTOMER = New BasicUserRole.jinit_BasicUserRole("CustomerUser", "Customer User", 1, Self.CUSTOMERTIMEOUT_BasicUserRoleFactory, Self.CUSTOMERMAXSESSIONTIME_BasicUserRoleFactory)
        Self.SUBSCRIBERCUSTOMER = New BasicUserRole.jinit_BasicUserRole("SubscriberUser", "Subscriber User", 2, Self.CUSTOMERTIMEOUT_BasicUserRoleFactory, Self.CUSTOMERMAXSESSIONTIME_BasicUserRoleFactory)
        Self.WHOLESALECUSTOMER = New BasicUserRole.jinit_BasicUserRole("WholesaleUser", "Wholesale User", 3, Self.CUSTOMERTIMEOUT_BasicUserRoleFactory, Self.CUSTOMERMAXSESSIONTIME_BasicUserRoleFactory)
        Self.STOREMANAGER = New BasicUserRole.jinit_BasicUserRole("StoreManager", "Store Manager", 4, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.PRODUCTMANAGER = New BasicUserRole.jinit_BasicUserRole("ProductManager", "Product Manager", 5, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.CUSTOMERMANAGER = New BasicUserRole.jinit_BasicUserRole("UserManager", "User Manager", 6, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.PAYMENTMANAGER = New BasicUserRole.jinit_BasicUserRole("PaymentManager", "Payment Manager", 7, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.ORDERMANAGER = New BasicUserRole.jinit_BasicUserRole("OrderManager", "Order Manager", 8, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.WEBMANAGER = New BasicUserRole.jinit_BasicUserRole("WebManager", "Web Manager", 9, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.REVIEWER = New BasicUserRole.jinit_BasicUserRole("Reviewer", 10, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.SHIPPING = New BasicUserRole.jinit_BasicUserRole("Shipping", 11, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.ADJUSTER = New BasicUserRole.jinit_BasicUserRole("Adjuster", 12, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.WORKFLOWEDITOR = New BasicUserRole.jinit_BasicUserRole("WorkFlowEditor", "WorkFlow Editor", 13, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.WIZARD = New BasicUserRole.jinit_BasicUserRole("WizardUser", "Wizard User", 14, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
        Self.VIEWEDITOR = New BasicUserRole.jinit_BasicUserRole("ViewEditor", "View Editor", 15, Self.MAXSESSIONTIME_BasicUserRoleFactory, Self.INACTIVITYTIMEOUT_BasicUserRoleFactory)
    End Method

    Method jinit_BasicUserRoleFactory:BasicUserRoleFactory()
        Self.jfields_BasicUserRoleFactory()
        Return Self
    End Method
End Type

Type BasicUserRoleFactory_S
    Global jinst:BasicUserRoleFactory_S
    Field instance:BasicUserRoleFactory

    Function jc:BasicUserRoleFactory_S()
        If jinst = Null Then
            jinst = New BasicUserRoleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicUserRoleFactory.jinit_BasicUserRoleFactory()
    End Method
    

    Function getInstance:BasicUserRoleFactory()
        Return BasicUserRoleFactory_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.business.user.role
' juses BasicArrayListD BasicArrayList BasicUserRoleFactory

Type AdminRoleFactory Extends JObject
    Field adminRoles_AdminRoleFactory:BasicArrayList
    Field storeAdminRoles_AdminRoleFactory:BasicArrayList
    Field storeManagementRoles_AdminRoleFactory:BasicArrayList
    Field productManagementRoles_AdminRoleFactory:BasicArrayList
    Field reviewManagementRoles_AdminRoleFactory:BasicArrayList
    Field customerManagementRoles_AdminRoleFactory:BasicArrayList
    Field workflowManagementRoles_AdminRoleFactory:BasicArrayList
    Field orderManagementRoles_AdminRoleFactory:BasicArrayList
    Field adjusterManagementRoles_AdminRoleFactory:BasicArrayList
    Field shippingManagementRoles_AdminRoleFactory:BasicArrayList
    Field webManagementRoles_AdminRoleFactory:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdminRoleFactory()
        Self.adminRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.storeAdminRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.storeManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.productManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.reviewManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.customerManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.workflowManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.orderManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.adjusterManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.shippingManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
        Self.webManagementRoles_AdminRoleFactory = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AdminRoleFactory:AdminRoleFactory()
        Self.jfields_AdminRoleFactory()
        Local basicUserRoleFactory_l:BasicUserRoleFactory = BasicUserRoleFactory_S.getInstance()
        Self.adminRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.storeAdminRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.storeAdminRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.CUSTOMERMANAGER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADJUSTER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.PRODUCTMANAGER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.REVIEWER)
        Self.storeManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.SHIPPING)
        Self.productManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.productManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.productManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.PRODUCTMANAGER)
        Self.reviewManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.reviewManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.reviewManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.REVIEWER)
        Self.customerManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.customerManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.customerManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.CUSTOMERMANAGER)
        Self.workflowManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.workflowManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.workflowManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.WORKFLOWEDITOR)
        Self.orderManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.orderManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.adjusterManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.adjusterManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.adjusterManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADJUSTER)
        Self.shippingManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.shippingManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.shippingManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.SHIPPING)
        Self.webManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.ADMINISTRATOR)
        Self.webManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.STOREMANAGER)
        Self.webManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.WEBMANAGER)
        Self.webManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.WORKFLOWEDITOR)
        Self.webManagementRoles_AdminRoleFactory.add(basicUserRoleFactory_l.VIEWEDITOR)
        Return Self
    End Method
    

    Method getProductManagementRoles:BasicArrayList()
        Return Self.productManagementRoles_AdminRoleFactory
    End Method
    

    Method getAdminRoles:BasicArrayList()
        Return Self.adminRoles_AdminRoleFactory
    End Method
    

    Method getStoreAdminRoles:BasicArrayList()
        Return Self.storeAdminRoles_AdminRoleFactory
    End Method
    

    Method getStoreManagementRoles:BasicArrayList()
        Return Self.storeManagementRoles_AdminRoleFactory
    End Method
    

    Method getReviewManagementRoles:BasicArrayList()
        Return Self.reviewManagementRoles_AdminRoleFactory
    End Method
    

    Method getCustomerManagementRoles:BasicArrayList()
        Return Self.customerManagementRoles_AdminRoleFactory
    End Method
    

    Method getWorkflowManagementRoles:BasicArrayList()
        Return Self.workflowManagementRoles_AdminRoleFactory
    End Method
    

    Method getWebManagementRoles:BasicArrayList()
        Return Self.webManagementRoles_AdminRoleFactory
    End Method
    

    Method getShippingManagementRoles:BasicArrayList()
        Return Self.shippingManagementRoles_AdminRoleFactory
    End Method
    

    Method getAdjusterManagementRoles:BasicArrayList()
        Return Self.adjusterManagementRoles_AdminRoleFactory
    End Method
    

    Method getOrderManagementRoles:BasicArrayList()
        Return Self.orderManagementRoles_AdminRoleFactory
    End Method
End Type

Type AdminRoleFactory_S
    Global jinst:AdminRoleFactory_S
    Field instance:AdminRoleFactory

    Function jc:AdminRoleFactory_S()
        If jinst = Null Then
            jinst = New AdminRoleFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdminRoleFactory.jinit_AdminRoleFactory()
    End Method
    

    Function getInstance:AdminRoleFactory()
        Return AdminRoleFactory_S.jc().instance
    End Function
End Type


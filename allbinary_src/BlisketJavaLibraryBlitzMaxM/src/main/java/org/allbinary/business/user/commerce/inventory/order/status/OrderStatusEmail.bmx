' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order.status
' juses LogUtil CommonStrings AbeClientInformationInterface OrderHistory StoreFrontInterface UserInterface StoreFrontFactory UserEntityFactory Exception LogConfigTypes LogConfigTypeFactory AdminEmailInfo BasicEmailInfo StoreEmailInfo EmailInfo UserEmailEventNameData AdminUserEmailEventHandlerSingletons UserEmailEventHandler StoreAdminUserEmailEventHandlerSingletons UserEmailEventHandlerSingletons

Type OrderStatusEmail Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation_OrderStatusEmail:AbeClientInformationInterface
    Field orderHistory_OrderStatusEmail_t:OrderHistory
    Field storeFrontInterface_OrderStatusEmail_t:StoreFrontInterface
    Field user_OrderStatusEmail:UserInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderStatusEmail()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_OrderStatusEmail:OrderStatusEmail(abeClientInformation:AbeClientInformationInterface, orderHistory_l:OrderHistory)
        Self.jfields_OrderStatusEmail()
        Self.abeClientInformation_OrderStatusEmail = abeClientInformation
        Self.orderHistory_OrderStatusEmail_t = orderHistory_l
        Local storeName:String = orderHistory_l.getStoreName()
        Self.storeFrontInterface_OrderStatusEmail_t = StoreFrontFactory_S.getInstance(storeName)
        Self.user_OrderStatusEmail = UserEntityFactory_S.getInstance().getUser(orderHistory_l.getUserName())
        Return Self
    End Method
    

    Method process()
        Self.notifyStoreAdmin()
        Self.notifyUser()
    End Method
    

    Method notifyStoreAdmin()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Order Email", Self, "emailStoreAdmin")
            End If
            Local adminEmailSubject:String = ("Order " + Self.orderHistory_OrderStatusEmail_t.getStatus()) + " Attempt"
            Local adminEmailTextBody:String = (("Order attempt: " + Self.orderHistory_OrderStatusEmail_t.getId()) + " Preprocessing by: ") + Self.user_OrderStatusEmail.getUserName()
            Local adminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(adminEmailSubject, adminEmailTextBody))
            Local storeAdminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(Self.storeFrontInterface_OrderStatusEmail_t, adminEmailSubject, adminEmailTextBody))
            Local storeAdminEmailInfo:EmailInfo = New EmailInfo.jinit_EmailInfo(storeAdminBasicEmailInfo)
            Local adminEmailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(adminBasicEmailInfo)
            Local userEmailEventNameData_l:UserEmailEventNameData = UserEmailEventNameData_S.getInstance(Self.orderHistory_OrderStatusEmail_t.getStatus())
            Local adminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_OrderStatusEmail, userEmailEventNameData_l)
            Local storeAdminUserEmailEventHandler:UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(userEmailEventNameData_l, Self.abeClientInformation_OrderStatusEmail, Self.storeFrontInterface_OrderStatusEmail_t)
            storeAdminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData_l, storeAdminEmailInfo)
            adminUserEmailEventHandler.receiveEmailInfo(userEmailEventNameData_l, adminEmailInfo_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "emailAdmin", e)
            End If
        End Try
    End Method
    

    Method notifyUser()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Email User", Self, "notifyUser()")
            End If
            Local subject:String = ("Order " + Self.orderHistory_OrderStatusEmail_t.getStatus()) + " Attempt"
            Local textBody:String = (("Order attempt: " + Self.orderHistory_OrderStatusEmail_t.getId()) + " Preprocessing by: ") + Self.user_OrderStatusEmail.getUserName()
            Local basicEmailInfo_l:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(Self.storeFrontInterface_OrderStatusEmail_t, subject, textBody))
            Local emailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(basicEmailInfo_l)
            Local userEmailEventNameData_l:UserEmailEventNameData = UserEmailEventNameData_S.getInstance(Self.orderHistory_OrderStatusEmail_t.getStatus())
            Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_OrderStatusEmail, userEmailEventNameData_l, Self.user_OrderStatusEmail)
            userEmailEventHandler_l.receiveEmailInfo(userEmailEventNameData_l, emailInfo_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "notifyUser", e)
            End If
            Throw e
        End Try
    End Method
End Type

Type OrderStatusEmail_S
    Global jinst:OrderStatusEmail_S

    Function jc:OrderStatusEmail_S()
        If jinst = Null Then
            jinst = New OrderStatusEmail_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


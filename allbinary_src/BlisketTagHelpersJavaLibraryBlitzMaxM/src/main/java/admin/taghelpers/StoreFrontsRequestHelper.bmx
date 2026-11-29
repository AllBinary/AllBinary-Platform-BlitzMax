' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface PageContext HttpServletRequest WeblisketSession StoreFrontInterface Portion HashMap Exception StoreFront StoreFrontsEntityFactory LogConfigTypes LogConfigTypeFactory StringMaker AdminEmailInfo BasicEmailInfo StoreEmailInfo EmailInfo AdminUserEmailEventHandlerSingletons UserEmailEventNameData UserEmailEventHandler StoreAdminUserEmailEventHandlerSingletons BasicArrayList

Type StoreFrontsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field abeClientInformation_StoreFrontsRequestHelper:AbeClientInformationInterface
    Field pageContext_StoreFrontsRequestHelper_t:PageContext
    Field request_StoreFrontsRequestHelper:HttpServletRequest
    Field weblisketSession_StoreFrontsRequestHelper_t:WeblisketSession
    Field storeName_StoreFrontsRequestHelper:String
    Field modifyingStoreFrontInterface_StoreFrontsRequestHelper:StoreFrontInterface
    Field portion_StoreFrontsRequestHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_StoreFrontsRequestHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_StoreFrontsRequestHelper:StoreFrontsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_StoreFrontsRequestHelper()
        Self.pageContext_StoreFrontsRequestHelper_t = pageContext_l
        Self.request_StoreFrontsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.weblisketSession_StoreFrontsRequestHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.portion_StoreFrontsRequestHelper_t = New Portion.jinit_Portion(hashMap_l)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.storeName_StoreFrontsRequestHelper = Self.weblisketSession_StoreFrontsRequestHelper_t.getStoreName()
        Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper = StoreFrontInterface(New StoreFront.jinit_StoreFront(Self.request_StoreFrontsRequestHelper))
    End Method
    

    Method update:String()
        Try
            Local success:String = "Updated Successfully"
            Local hashMapData:HashMap = Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.toHashMap()
            StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().update(hashMapData)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method sendStoreCreatedEmails()
        Local storeManagerEmailSubject:String = "Store Manager Nofification For Store: " + Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getName()
        Local adminEmailSubject:String = "Admin Notification For Store: " + Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getName()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Store Created: ")
        stringBuffer.append(Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getName())
        stringBuffer.append("~n~n")
        stringBuffer.append("Click here for the Admin Interface:~n")
        stringBuffer.append(Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getCurrentHomeHostName())
        stringBuffer.append("/admin/login.jsp~n~n")
        stringBuffer.append("Goto Your Store:~n")
        stringBuffer.append(Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getCurrentHomeHostName())
        stringBuffer.append(Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.getName())
        stringBuffer.append("/index.jsp")
        stringBuffer.append("~n~n")
        stringBuffer.append("UserName: ")
        stringBuffer.append(Self.weblisketSession_StoreFrontsRequestHelper_t.getUserName())
        Local adminEmailTextBody:String = stringBuffer.toString()
        Local adminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(adminEmailSubject, adminEmailTextBody))
        Local storeAdminBasicEmailInfo:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper, storeManagerEmailSubject, adminEmailTextBody))
        Local storeAdminEmailInfo:EmailInfo = New EmailInfo.jinit_EmailInfo(storeAdminBasicEmailInfo)
        Local adminEmailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(adminBasicEmailInfo)
        Local adminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_StoreFrontsRequestHelper, UserEmailEventNameData_S.jc().STORECREATED)
        Local storeAdminUserEmailEventHandler:UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(UserEmailEventNameData_S.jc().STORECREATED, Self.abeClientInformation_StoreFrontsRequestHelper, Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper)
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().STORECREATED, storeAdminEmailInfo)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().STORECREATED, adminEmailInfo_l)
    End Method
    

    Method install:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Intall StoreFront Successfully: ")
            stringBuffer.appendint(Self.portion_StoreFrontsRequestHelper_t.getCurrent().intValue())
            stringBuffer.append(" of ")
            stringBuffer.appendint(Self.portion_StoreFrontsRequestHelper_t.getTotal().intValue())
            Local success:String = stringBuffer.toString()
            Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.install(Self.portion_StoreFrontsRequestHelper_t.getCurrent().intValue(), Self.portion_StoreFrontsRequestHelper_t.getTotal().intValue())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "install()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to Install storefront"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "install()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local success:String = "Added Successfully"
            Local values:BasicArrayList = Self.modifyingStoreFrontInterface_StoreFrontsRequestHelper.toVector()
            StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add storefront"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Delete Successfully"
            StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().delete_(Self.storeName_StoreFrontsRequestHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete storefronts table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type StoreFrontsRequestHelper_S
    Global jinst:StoreFrontsRequestHelper_S

    Function jc:StoreFrontsRequestHelper_S()
        If jinst = Null Then
            jinst = New StoreFrontsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


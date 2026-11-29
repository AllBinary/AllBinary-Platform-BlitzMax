' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil StringUtil WeblisketSession HttpServletRequest StreetAddress Portion HashMap PageContext UserData WeblisketSessionData ShippingAddressesEntity LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil ShippingAddressesEntityFactory BillingAddressesEntityFactory JInteger

Type ShippingAddressHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field stringUtil_ShippingAddressHelper_t:StringUtil
    Field weblisketSession_ShippingAddressHelper_t:WeblisketSession
    Field request_ShippingAddressHelper:HttpServletRequest
    Field userName_ShippingAddressHelper:String
    Field streetAddress_ShippingAddressHelper_t:StreetAddress
    Field portion_ShippingAddressHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_ShippingAddressHelper_t = StringUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingAddressHelper:ShippingAddressHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_ShippingAddressHelper()
        Self.request_ShippingAddressHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.weblisketSession_ShippingAddressHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.portion_ShippingAddressHelper_t = New Portion.jinit_Portion(hashMap_l)
        Self.getAddressForm()
        Return Self
    End Method
    

    Method getAddressForm()
        Self.userName_ShippingAddressHelper = Self.request_ShippingAddressHelper.getParameter(UserData_S.jc().USERNAME)
        If Self.userName_ShippingAddressHelper = Null Then
            Self.userName_ShippingAddressHelper = Self.request_ShippingAddressHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
        End If
        Self.streetAddress_ShippingAddressHelper_t = New StreetAddress.jinit_StreetAddress(Self.request_ShippingAddressHelper)
    End Method
    

    Method drop:String()
        Try
            Local success:String = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.stringUtil_ShippingAddressHelper_t.EMPTY_STRING).drop()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop Admin table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(Self.stringUtil_ShippingAddressHelper_t.EMPTY_STRING).createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create user table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(New ShippingAddressesEntity.jinit_ShippingAddressesEntity(StringUtil_S.getInstance().EMPTY_STRING), Self.portion_ShippingAddressHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "restore()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to restore backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "restore()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method backup:String()
        Try
            Local success:String = "Backup Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(New ShippingAddressesEntity.jinit_ShippingAddressesEntity(StringUtil_S.getInstance().EMPTY_STRING))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "backup()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to make backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "backup()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local success:String = "Successfully Added Shipping Address"
            ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).add(Self.streetAddress_ShippingAddressHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add Shipping streetAddress"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Successfully Updated Shipping Address"
            ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).update(Self.streetAddress_ShippingAddressHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfull update of a Users Shipping Address table", Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed update of a Users Shipping Address Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setToBillingAddress:String()
        Try
            Local streetAddress_l:StreetAddress = BillingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).getDefault()
            If streetAddress_l <> Null Then
                ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).add(streetAddress_l)
            Else
                Return "No Billing Address"
            End If
            Return StringUtil_S.getInstance().EMPTY_STRING
        Catch e:Exception
            Local error:String = "Failed Setting Shipping address to Billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setToBillingAddress()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Successfully Removed Shipping Address"
            ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).remove(New JInteger.jinit_JInteger(Self.streetAddress_ShippingAddressHelper_t.getId()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "remove()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to remove Shipping Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "remove()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method set:String()
        Try
            Local success:String = "Successfully Set Shipping Address"
            ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_ShippingAddressHelper_t.getUserName()).setDefault(Self.streetAddress_ShippingAddressHelper_t.getId())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "set()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to set Shipping Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "set()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type ShippingAddressHelper_S
    Global jinst:ShippingAddressHelper_S

    Function jc:ShippingAddressHelper_S()
        If jinst = Null Then
            jinst = New ShippingAddressHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


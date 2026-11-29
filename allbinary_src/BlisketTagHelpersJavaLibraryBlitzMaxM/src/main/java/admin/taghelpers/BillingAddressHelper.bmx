' Generated Code Do Not Modify
' package admin.taghelpers
' juses Table LogUtil StringUtil WeblisketSession HttpServletRequest StreetAddress Portion HashMap PageContext UserData WeblisketSessionData BillingAddressesEntity LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil BillingAddressesEntityFactory ShippingAddressesEntityFactory JInteger

Type BillingAddressHelper Extends Table
    Field logUtil_t:LogUtil
    Field stringUtil_t:StringUtil
    Field weblisketSession_BillingAddressHelper_t:WeblisketSession
    Field request_BillingAddressHelper:HttpServletRequest
    Field userName_BillingAddressHelper:String
    Field streetAddress_BillingAddressHelper_t:StreetAddress
    Field portion_BillingAddressHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BillingAddressHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.stringUtil_t = StringUtil_S.getInstance()
    End Method
    

    Method jinit_BillingAddressHelper:BillingAddressHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_Table()
        Self.jfields_BillingAddressHelper()
        Self.request_BillingAddressHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.weblisketSession_BillingAddressHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.portion_BillingAddressHelper_t = New Portion.jinit_Portion(hashMap_l)
        Self.getAddressForm()
        Return Self
    End Method
    

    Method getAddressForm()
        Self.userName_BillingAddressHelper = Self.request_BillingAddressHelper.getParameter(UserData_S.jc().USERNAME)
        If Self.userName_BillingAddressHelper = Null Then
            Self.userName_BillingAddressHelper = Self.request_BillingAddressHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
        End If
        Self.streetAddress_BillingAddressHelper_t = New StreetAddress.jinit_StreetAddress(Self.request_BillingAddressHelper)
    End Method
    

    Method drop:String()
        Try
            Local success:String = New BillingAddressesEntity.jinit_BillingAddressesEntity(Self.stringUtil_t.EMPTY_STRING).drop()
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
            Local success:String = New BillingAddressesEntity.jinit_BillingAddressesEntity(Self.stringUtil_t.EMPTY_STRING).createTable()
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
            Local billingAddressesEntity_l:BillingAddressesEntity = New BillingAddressesEntity.jinit_BillingAddressesEntity(StringUtil_S.getInstance().EMPTY_STRING)
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(billingAddressesEntity_l, Self.portion_BillingAddressHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(New BillingAddressesEntity.jinit_BillingAddressesEntity(StringUtil_S.getInstance().EMPTY_STRING))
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
            Local success:String = "Successfully Added Billing Address"
            BillingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).add(Self.streetAddress_BillingAddressHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "add()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add Billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "add()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Successfully Updated Billing Address"
            BillingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).update(Self.streetAddress_BillingAddressHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfull update of a user Billing Address table", Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed update of a User Billing Address Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setToShippingAddress:String()
        Try
            Local shippingAddressesEntityFactory_l:ShippingAddressesEntityFactory = ShippingAddressesEntityFactory_S.getInstance()
            Local streetAddress_l:StreetAddress = shippingAddressesEntityFactory_l.getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).getDefault()
            If streetAddress_l <> Null Then
                shippingAddressesEntityFactory_l.getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).add(streetAddress_l)
            Else
                Return "No Shipping Address"
            End If
            Return StringUtil_S.getInstance().EMPTY_STRING
        Catch e:Exception
            Local error:String = "Failed to Set Billing address to Shipping Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setToShippingAddress()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Successfully Removed Billing Address"
            BillingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).remove(New JInteger.jinit_JInteger(Self.streetAddress_BillingAddressHelper_t.getId()))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to remove Billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method set:String()
        Try
            Local success:String = "Successfully Set Billing Address"
            BillingAddressesEntityFactory_S.getInstance().getInstance(Self.weblisketSession_BillingAddressHelper_t.getUserName()).setDefault(Self.streetAddress_BillingAddressHelper_t.getId())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "set()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to set billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "set()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type BillingAddressHelper_S
    Global jinst:BillingAddressHelper_S

    Function jc:BillingAddressHelper_S()
        If jinst = Null Then
            jinst = New BillingAddressHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


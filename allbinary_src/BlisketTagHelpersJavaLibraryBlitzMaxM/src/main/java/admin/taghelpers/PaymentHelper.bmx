' Generated Code Do Not Modify
' package admin.taghelpers
' juses Table LogUtil WeblisketSession HttpServletRequest Portion HashMap PageContext PaymentEntityFactory PaymentEntity PaymentFactory PaymentInterface JInteger LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil LicensingException

Type PaymentHelper Extends Table
    Field logUtil_t:LogUtil
    Field weblisketSession_PaymentHelper_t:WeblisketSession
    Field request_PaymentHelper:HttpServletRequest
    Field value_PaymentHelper:String
    Field portion_PaymentHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentHelper:PaymentHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_Table()
        Self.jfields_PaymentHelper()
        Self.request_PaymentHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.weblisketSession_PaymentHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.portion_PaymentHelper_t = New Portion.jinit_Portion(hashMap_l)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.value_PaymentHelper = Self.request_PaymentHelper.getParameter("VALUE")
    End Method
    

    Method insert:String()
        Try
            Local success:String = "Successfully Added Payment"
            Local paymentEntity_l:PaymentEntity = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance()
            Local paymentInterface_l:PaymentInterface = PaymentFactory_S.getInstance(Self.request_PaymentHelper)
            paymentEntity_l.add(Self.weblisketSession_PaymentHelper_t.getUserName(), paymentInterface_l)
            paymentEntity_l.setDefault(Self.weblisketSession_PaymentHelper_t.getUserName(), New JInteger.jinit_JInteger(paymentEntity_l.getLastId(Self.weblisketSession_PaymentHelper_t.getUserName())))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "addPayment()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add Payment"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "addPayment()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method select_:String()
        Try
            Local success:String = "Successfully Selected Payment"
            Local paymentEntity_l:PaymentEntity = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance()
            paymentEntity_l.setDefault(Self.weblisketSession_PaymentHelper_t.getUserName(), New JInteger.jinit_JInteger(Self.value_PaymentHelper))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "selectPayment()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to select Payment"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "selectPayment()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Successfully Removed Payment"
            Local paymentEntity_l:PaymentEntity = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance()
            paymentEntity_l.remove(Self.weblisketSession_PaymentHelper_t.getUserName(), New JInteger.jinit_JInteger(Self.value_PaymentHelper))
            Local paymentInterface_l:PaymentInterface = paymentEntity_l.getDefault(Self.weblisketSession_PaymentHelper_t.getUserName())
            If paymentInterface_l = Null Then
                paymentEntity_l.setDefault(Self.weblisketSession_PaymentHelper_t.getUserName(), New JInteger.jinit_JInteger(paymentEntity_l.getLastId(Self.weblisketSession_PaymentHelper_t.getUserName())))
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "removePayment()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to remove Payment"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "removePayment()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method drop:String()
        Try
            Local paymentEntity_l:PaymentEntity = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance()
            Local success:String = paymentEntity_l.dropTable()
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
            Local paymentEntity_l:PaymentEntity = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance()
            Local success:String = paymentEntity_l.createTable()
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(PaymentEntityFactory_S.getInstance().getPaymentEntityInstance(), Self.portion_PaymentHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(PaymentEntityFactory_S.getInstance().getPaymentEntityInstance())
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
    

    Method update:String()
        Return Self.commonStrings_t.NOT_IMPLEMENTED
    End Method
End Type

Type PaymentHelper_S
    Global jinst:PaymentHelper_S

    Function jc:PaymentHelper_S()
        If jinst = Null Then
            jinst = New PaymentHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


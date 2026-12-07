' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil WeblisketSession HttpServletRequest Portion LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext PaymentGatewayInterfaceFactory PaymentGatewayInterface PaymentGatewayEntityFactory StringMaker BasicPaymentTypeUtil AbSqlTableUtil

Type PaymentGatewayHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field weblisketSession_PaymentGatewayHelper_t:WeblisketSession
    Field httpServletRequest_PaymentGatewayHelper_t:HttpServletRequest
    Field portion_PaymentGatewayHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewayHelper:PaymentGatewayHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_PaymentGatewayHelper()
        Try
            Self.weblisketSession_PaymentGatewayHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
            Self.httpServletRequest_PaymentGatewayHelper_t = jcast_PaymentGatewayHelper_httpservletrequest(pageContext_l.getRequest())
            Self.portion_PaymentGatewayHelper_t = New Portion.jinit_Portion(hashMap_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            End If
            Throw e
        End Try
        Return Self
    End Method
    

    Method insert:String()
        Try
            Local paymentGatewayInterface_l:PaymentGatewayInterface = New PaymentGatewayInterfaceFactory.jinit_PaymentGatewayInterfaceFactory().getInstance(Self.httpServletRequest_PaymentGatewayHelper_t)
            paymentGatewayInterface_l.setStoreName(Self.weblisketSession_PaymentGatewayHelper_t.getStoreName())
            PaymentGatewayEntityFactory_S.getInstance().add(paymentGatewayInterface_l)
            Local success:String = "Successfully Added New Payment Gateway"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return (success + "<br/>")
        Catch e:Exception
            Local error:String = "Failed to add"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "add()", e)
            End If
            Return ((((error + "<br>") + "Exception: ") + JR.str(e)) + "<br>")
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local paymentGatewayInterface_l:PaymentGatewayInterface = New PaymentGatewayInterfaceFactory.jinit_PaymentGatewayInterfaceFactory().getInstance(Self.httpServletRequest_PaymentGatewayHelper_t)
            paymentGatewayInterface_l.setStoreName(Self.weblisketSession_PaymentGatewayHelper_t.getStoreName())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Gateway Name: ")
                stringBuffer.append(paymentGatewayInterface_l.getName())
                stringBuffer.append(" HashMap=")
                stringBuffer.append(paymentGatewayInterface_l.toHashMap(True).toString())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "update()")
            End If
            PaymentGatewayEntityFactory_S.getInstance().update(paymentGatewayInterface_l)
            Local success:String = "Successfully Updated Payment Gateway information"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return (success + "<br/>")
        Catch e:Exception
            Local error:String = "Failed to update payment gateway information"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return ((((error + "<br/>") + "Exception: ") + JR.str(e)) + "<br/>")
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local paymentGatewayInterface_l:PaymentGatewayInterface = New PaymentGatewayInterfaceFactory.jinit_PaymentGatewayInterfaceFactory().getInstance(Self.httpServletRequest_PaymentGatewayHelper_t)
            paymentGatewayInterface_l.setStoreName(Self.weblisketSession_PaymentGatewayHelper_t.getStoreName())
            Local storeName:String = paymentGatewayInterface_l.getStoreName()
            Local gatewayName:String = paymentGatewayInterface_l.getName()
            PaymentGatewayEntityFactory_S.getInstance().remove(storeName, BasicPaymentTypeUtil_S.getInstance().get(gatewayName))
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Successfully Removed payment gateway where store name=")
            stringBuffer.append(storeName)
            stringBuffer.append(" and gateway name=")
            stringBuffer.append(gatewayName)
            Local success:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return (success + "<br/>")
        Catch e:Exception
            Local error:String = "Failed to remove payment gateway from table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "remove()", e)
            End If
            Return ((((error + "<br/>") + "Exception: ") + JR.str(e)) + "<br>")
        End Try
        Return ""
    End Method
    

    Method drop:String()
        Try
            Local success:String = PaymentGatewayEntityFactory_S.getInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop payment transaction result table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = PaymentGatewayEntityFactory_S.getInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create payment transaction result table"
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(PaymentGatewayEntityFactory_S.getInstance(), Self.portion_PaymentGatewayHelper_t)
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
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(PaymentGatewayEntityFactory_S.getInstance())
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
End Type

Type PaymentGatewayHelper_S
    Global jinst:PaymentGatewayHelper_S

    Function jc:PaymentGatewayHelper_S()
        If jinst = Null Then
            jinst = New PaymentGatewayHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_PaymentGatewayHelper_httpservletrequest:HttpServletRequest(o:Object)
    Return HttpServletRequest(o)
End Function


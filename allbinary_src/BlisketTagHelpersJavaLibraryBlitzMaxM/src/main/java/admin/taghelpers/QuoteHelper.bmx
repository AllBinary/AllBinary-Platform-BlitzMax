' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface WeblisketSession StoreFrontInterface Portion StoreFrontData StoreFront StoreFrontFactory HashMap PageContext UserEntityFactory UserInterface StringMaker StoreEmailInfo BasicEmailInfo EmailInfo UserEmailEventHandlerSingletons UserEmailEventNameData UserEmailEventHandler QuoteRequest Exception AdminUserEmailEventHandlerSingletons StoreAdminUserEmailEventHandlerSingletons QuoteRequestEntityFactory QuoteRequestEntity BasicArrayList JInteger LogConfigTypes LogConfigTypeFactory AbSqlTableUtil

Type QuoteHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field abeClientInformation_QuoteHelper:AbeClientInformationInterface
    Field weblisketSession_QuoteHelper_t:WeblisketSession
    Field storeFrontInterface_QuoteHelper_t:StoreFrontInterface
    Field portion_QuoteHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_QuoteHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_QuoteHelper:QuoteHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_QuoteHelper()
        Local storeName:String = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_QuoteHelper_t = StoreFrontFactory_S.getInstance(storeName)
        Else
            Self.storeFrontInterface_QuoteHelper_t = New StoreFront.jinit_StoreFront()
        End If
        Self.weblisketSession_QuoteHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.portion_QuoteHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method emailUser(quoteRequest_l:QuoteRequest)
        Local user:UserInterface = UserEntityFactory_S.getInstance().getUser(quoteRequest_l.getUserName())
        Local userEmailSubject:String = "Quote Request Receipt"
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("This is just a verification email. ")
        stringBuffer.append("We usually respond to quote request within 24 hours.")
        stringBuffer.append("~n~nThank You For Your Business.")
        Local userEmailTextBody:String = stringBuffer.toString()
        Local basicEmailInfo_l:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(Self.storeFrontInterface_QuoteHelper_t, userEmailSubject, userEmailTextBody))
        Local emailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(basicEmailInfo_l)
        Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_QuoteHelper, UserEmailEventNameData_S.jc().QUOTEREQUEST, user)
        userEmailEventHandler_l.receiveEmailInfo(UserEmailEventNameData_S.jc().QUOTEREQUEST, emailInfo_l)
    End Method
    

    Method emailAdmins(quoteRequest_l:QuoteRequest)
        Local adminEmailSubject:String = "Quote Request"
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("~nUserName: ")
        stringBuffer.append(quoteRequest_l.getUserName())
        stringBuffer.append("~nProject Info: ~n")
        stringBuffer.append(quoteRequest_l.getProjectInfo())
        stringBuffer.append("~nUser Comments: ~n")
        stringBuffer.append(quoteRequest_l.getUserComments())
        stringBuffer.append("~nBudget: ~n")
        stringBuffer.append(quoteRequest_l.getBudget())
        stringBuffer.append("~nTime Frame: ~n")
        stringBuffer.append(quoteRequest_l.getTimeFrame())
        stringBuffer.append("~nComments: ~n")
        stringBuffer.append(quoteRequest_l.getComments())
        Local adminEmailTextBody:String = stringBuffer.toString()
        Local basicEmailInfo_l:BasicEmailInfo = BasicEmailInfo(New StoreEmailInfo.jinit_StoreEmailInfo(Self.storeFrontInterface_QuoteHelper_t, adminEmailSubject, adminEmailTextBody))
        Local emailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(basicEmailInfo_l)
        Local storeAdminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_QuoteHelper, UserEmailEventNameData_S.jc().QUOTEREQUEST)
        Local adminUserEmailEventHandler:UserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(UserEmailEventNameData_S.jc().QUOTEREQUEST, Self.abeClientInformation_QuoteHelper, Self.storeFrontInterface_QuoteHelper_t)
        storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().QUOTEREQUEST, emailInfo_l)
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().QUOTEREQUEST, emailInfo_l)
    End Method
    

    Method email:String()
        Try
            Local quoteRequestEntity_l:QuoteRequestEntity = QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance()
            Local userName:String = Self.weblisketSession_QuoteHelper_t.getUserName()
            Local vector:BasicArrayList = quoteRequestEntity_l.getIds(userName)
            Local id:Int = 0
            Local size:Int = vector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local nextId:Int = (JInteger(vector.get(index))).intValue()
                If id < nextId Then
                    id = nextId
                End If
                    index :+ 1
                Wend
            End If
            Local quoteRequest_l:QuoteRequest = quoteRequestEntity_l.get(userName, id)
            If quoteRequest_l <> Null Then
                Self.emailUser(quoteRequest_l)
                Self.emailAdmins(quoteRequest_l)
                Return "Thank You For Your Business.<p/>"
            Else
                Throw New Exception.jinit_Exception("No Quote Request")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "email", e)
            End If
            Return "Thank You For Your Business.<p>"
        End Try
        Return ""
    End Method
    

    Method drop:String()
        Try
            Local success:String = QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop QuoteRequest table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create new QuoteRequest table"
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance(), Self.portion_QuoteHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance())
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

Type QuoteHelper_S
    Global jinst:QuoteHelper_S

    Function jc:QuoteHelper_S()
        If jinst = Null Then
            jinst = New QuoteHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


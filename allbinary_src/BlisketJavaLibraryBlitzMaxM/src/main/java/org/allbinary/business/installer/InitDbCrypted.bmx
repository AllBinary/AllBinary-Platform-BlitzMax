' Generated Code Do Not Modify
' package org.allbinary.business.installer
' juses AbDatabaseManagement LogUtil UserDbInitInfo InventoryDbInitInfo HistoryDbInitInfo StaticPagesDbInitInfo LogDbInitInfo DbConnectionInfo DatabaseConnectionInfoInterface JBoolean Exception FileFactory AbFile DataOutputStreamFactory AbDataOutputStream StringMaker UserEntityFactory StoreFrontsEntityFactory BillingAddressesEntityFactory ShippingAddressesEntityFactory PaymentEntityFactory QuoteRequestEntityFactory OrderHistoryEntityFactory OrderItemsEntityFactory TransactionEntityFactory TransactionResultEntityFactory PaymentGatewayEntityFactory InventoryEntityFactory InitInfoEntity LogTableEntityFactory StaticPagesEntityFactory TransformInfoEntityBuilder

Type InitDbCrypted Extends AbDatabaseManagement
    ' logUtil is the field of AbDatabaseManagement
    Field userDbInitInfo_InitDbCrypted_t:UserDbInitInfo
    Field inventoryDbInitInfo_InitDbCrypted_t:InventoryDbInitInfo
    Field historyDbInitInfo_InitDbCrypted_t:HistoryDbInitInfo
    Field staticpagesDbInitInfo_InitDbCrypted_t:StaticPagesDbInitInfo
    Field logDbInitInfo_InitDbCrypted_t:LogDbInitInfo
    Field SQL_FILE_InitDbCrypted:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitDbCrypted()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.SQL_FILE_InitDbCrypted = "initWeblisket.sql"
    End Method
    

    Method jinit_InitDbCrypted:InitDbCrypted(databaseConnectionInfoInterface_l:DatabaseConnectionInfoInterface)
        Self.jinit_AbDatabaseManagement(DbConnectionInfo(databaseConnectionInfoInterface_l))
        Self.jfields_InitDbCrypted()
        Return Self
    End Method
    

    Method addUsers:JBoolean()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.METHOD_ADD_USERS)
            Self.userDbInitInfo_InitDbCrypted_t = New UserDbInitInfo.jinit_UserDbInitInfo()
            Self.inventoryDbInitInfo_InitDbCrypted_t = New InventoryDbInitInfo.jinit_InventoryDbInitInfo()
            Self.historyDbInitInfo_InitDbCrypted_t = New HistoryDbInitInfo.jinit_HistoryDbInitInfo()
            Self.staticpagesDbInitInfo_InitDbCrypted_t = New StaticPagesDbInitInfo.jinit_StaticPagesDbInitInfo()
            Self.logDbInitInfo_InitDbCrypted_t = New LogDbInitInfo.jinit_LogDbInitInfo()
            Local CUSTOMERDB:String = Self.userDbInitInfo_InitDbCrypted_t.getName()
            Local CUSTOMERDBUSER:String = Self.userDbInitInfo_InitDbCrypted_t.getUserName()
            Local CUSTOMERDBPASSWORD:String = Self.userDbInitInfo_InitDbCrypted_t.getPassword()
            If (Not Self.addDbUser(CUSTOMERDB, CUSTOMERDBUSER, CUSTOMERDBPASSWORD)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_USER) + CUSTOMERDBUSER, Self, Self.METHOD_ADD_USERS)
                Return JBoolean_S.jc().FALSE_
            End If
            Local INVENTORYDB:String = Self.inventoryDbInitInfo_InitDbCrypted_t.getName()
            Local INVENTORYDBUSER:String = Self.inventoryDbInitInfo_InitDbCrypted_t.getUserName()
            Local INVENTORYDBPASSWORD:String = Self.inventoryDbInitInfo_InitDbCrypted_t.getPassword()
            If (Not Self.addDbUser(INVENTORYDB, INVENTORYDBUSER, INVENTORYDBPASSWORD)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_USER) + INVENTORYDBUSER, Self, Self.METHOD_ADD_USERS)
                Return JBoolean_S.jc().FALSE_
            End If
            Local HISTORYDB:String = Self.historyDbInitInfo_InitDbCrypted_t.getName()
            Local HISTORYDBUSER:String = Self.historyDbInitInfo_InitDbCrypted_t.getUserName()
            Local HISTORYDBPASSWORD:String = Self.historyDbInitInfo_InitDbCrypted_t.getPassword()
            If (Not Self.addDbUser(HISTORYDB, HISTORYDBUSER, HISTORYDBPASSWORD)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_USER) + HISTORYDBUSER, Self, Self.METHOD_ADD_USERS)
                Return JBoolean_S.jc().FALSE_
            End If
            Local STATICPAGESDB:String = Self.staticpagesDbInitInfo_InitDbCrypted_t.getName()
            Local STATICPAGESDBUSER:String = Self.staticpagesDbInitInfo_InitDbCrypted_t.getUserName()
            Local STATICPAGESDBPASSWORD:String = Self.staticpagesDbInitInfo_InitDbCrypted_t.getPassword()
            If (Not Self.addDbUser(STATICPAGESDB, STATICPAGESDBUSER, STATICPAGESDBPASSWORD)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_USER) + STATICPAGESDBUSER, Self, Self.METHOD_ADD_USERS)
                Return JBoolean_S.jc().FALSE_
            End If
            Local LOGDB:String = Self.logDbInitInfo_InitDbCrypted_t.getName()
            Local LOGDBUSER:String = Self.logDbInitInfo_InitDbCrypted_t.getUserName()
            Local LOGDBPASSWORD:String = Self.logDbInitInfo_InitDbCrypted_t.getPassword()
            If (Not Self.addDbUser(LOGDB, LOGDBUSER, LOGDBPASSWORD)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_USER) + LOGDBUSER, Self, Self.METHOD_ADD_USERS)
                Return JBoolean_S.jc().FALSE_
            End If
            Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.METHOD_ADD_USERS)
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.METHOD_ADD_USERS, e)
            Return JBoolean_S.jc().TRUE_
        End Try
        Return Null
    End Method
    

    Method addDatabases:JBoolean()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.METHOD_ADD_DATABASES)
            Self.userDbInitInfo_InitDbCrypted_t = New UserDbInitInfo.jinit_UserDbInitInfo()
            Self.inventoryDbInitInfo_InitDbCrypted_t = New InventoryDbInitInfo.jinit_InventoryDbInitInfo()
            Self.historyDbInitInfo_InitDbCrypted_t = New HistoryDbInitInfo.jinit_HistoryDbInitInfo()
            Self.staticpagesDbInitInfo_InitDbCrypted_t = New StaticPagesDbInitInfo.jinit_StaticPagesDbInitInfo()
            Self.logDbInitInfo_InitDbCrypted_t = New LogDbInitInfo.jinit_LogDbInitInfo()
            Local CUSTOMERDB:String = Self.userDbInitInfo_InitDbCrypted_t.getName()
            If (Not Self.addDb(CUSTOMERDB)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_DATABASE) + CUSTOMERDB, Self, Self.METHOD_ADD_DATABASES)
                Return JBoolean_S.jc().FALSE_
            End If
            Local INVENTORYDB:String = Self.inventoryDbInitInfo_InitDbCrypted_t.getName()
            If (Not Self.addDb(INVENTORYDB)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_DATABASE) + INVENTORYDB, Self, Self.METHOD_ADD_DATABASES)
                Return JBoolean_S.jc().FALSE_
            End If
            Local HISTORYDB:String = Self.historyDbInitInfo_InitDbCrypted_t.getName()
            If (Not Self.addDb(HISTORYDB)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_DATABASE) + HISTORYDB, Self, Self.METHOD_ADD_DATABASES)
                Return JBoolean_S.jc().FALSE_
            End If
            Local STATICPAGESDB:String = Self.staticpagesDbInitInfo_InitDbCrypted_t.getName()
            If (Not Self.addDb(STATICPAGESDB)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_DATABASE) + STATICPAGESDB, Self, Self.METHOD_ADD_DATABASES)
                Return JBoolean_S.jc().FALSE_
            End If
            Local LOGDB:String = Self.logDbInitInfo_InitDbCrypted_t.getName()
            If (Not Self.addDb(LOGDB)) Then
                Self.logUtil_t.putF(JR.str(Self.UNABLE_TO_CREATE_DATABASE) + LOGDB, Self, Self.METHOD_ADD_DATABASES)
                Return JBoolean_S.jc().FALSE_
            End If
            Local file:AbFile = FileFactory_S.getInstance().getInstance(Self.SQL_FILE_InitDbCrypted)
            file.createNewFile()
            Local idOutData:AbDataOutputStream = DataOutputStreamFactory_S.getInstance().getInstanceForAbFile(file)
            idOutData.writeBytes(Self.sqlCommandLog.toString())
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.METHOD_ADD_DATABASES, e)
            Return JBoolean_S.jc().TRUE_
        End Try
        Return Null
    End Method
    

    Method addTables:JBoolean()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.METHOD_ADD_TABLES)
            stringBuffer.append(UserEntityFactory_S.getInstance().createTable())
            stringBuffer.append(StoreFrontsEntityFactory_S.getInstance().getStoreFrontsEntityInstance().createTable())
            stringBuffer.append(BillingAddressesEntityFactory_S.getInstance().getInstance(Self.stringUtil_t.EMPTY_STRING).createTable())
            stringBuffer.append(ShippingAddressesEntityFactory_S.getInstance().getInstance(Self.stringUtil_t.EMPTY_STRING).createTable())
            stringBuffer.append(PaymentEntityFactory_S.getInstance().getPaymentEntityInstance().createTable())
            stringBuffer.append(QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance().createTable())
            stringBuffer.append(OrderHistoryEntityFactory_S.getInstance().createTable())
            stringBuffer.append(OrderItemsEntityFactory_S.getInstance().createTable())
            stringBuffer.append(TransactionEntityFactory_S.getInstance().getTransactionEntityInstance().createTable())
            stringBuffer.append(TransactionResultEntityFactory_S.getInstance().getTransactionResultEntityInstance().createTable())
            stringBuffer.append(PaymentGatewayEntityFactory_S.getInstance().createTable())
            stringBuffer.append(InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().createTable())
            stringBuffer.append(New InitInfoEntity.jinit_InitInfoEntity().createTable())
            stringBuffer.append(LogTableEntityFactory_S.getInstance().getLogTableEntityInstance().createTable())
            stringBuffer.append(StaticPagesEntityFactory_S.getInstance().getStaticPagesEntityInstance().createTable())
            stringBuffer.append(TransformInfoEntityBuilder_S.getInstance().createTable())
            Self.logUtil_t.putF(JR.str(Self.ADD_TABLES_RESULTS_LABEL) + stringBuffer.toString(), Self, Self.METHOD_ADD_TABLES)
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.METHOD_ADD_TABLES, e)
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type InitDbCrypted_S
    Global jinst:InitDbCrypted_S

    Function jc:InitDbCrypted_S()
        If jinst = Null Then
            jinst = New InitDbCrypted_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


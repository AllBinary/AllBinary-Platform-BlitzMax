' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses AbSqlBean TransactionResultEntityInterface LogUtil UserDbInitInfo StdUtil HashMap OrderData UserData LogConfigTypes LogConfigTypeFactory Exception BasicArrayListD BasicArrayList Calendar JLong TransactionResultInterface TransactionResult PaymentTransactionKeysFactory StringMaker EntryData

Type TransactionResultEntity Extends AbSqlBean Implements TransactionResultEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_TransactionResultEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionResultEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_TransactionResultEntity = "vresults"
    End Method
    

    Method jinit_TransactionResultEntity:TransactionResultEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_TransactionResultEntity()
        Self.setTableName(Self.tableName_TransactionResultEntity)
        Return Self
    End Method
    

    Method remove(userName:String, orderNumber:String)
        Try
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            whereHashMap.put(OrderData_S.jc().ID, String(orderNumber))
            whereHashMap.put(UserData_S.jc().USERNAME, userName)
            Super.deleteWhere(whereHashMap)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "remove")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "remove", e)
            End If
        End Try
    End Method
    

    Method add(userName:String, orderNumber:String, transactionResultInterface_l:TransactionResultInterface)
        Try
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(orderNumber)
            values.add(userName)
            values.addAllList(transactionResultInterface_l.getValues())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString()
            values.add(time)
            values.add(time)
            Super.insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "add")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "add", e)
            End If
        End Try
    End Method
    

    Method getTransactionResultInterface:TransactionResultInterface(orderNumber:String)
        Try
            Local resultHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local updateKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            updateKeyAndValue.put(OrderData_S.jc().ID, orderNumber)
            resultHashMap = Super.getRow(updateKeyAndValue)
            If resultHashMap <> Null Then
                Local transactionResult_l:TransactionResult = New TransactionResult.jinit_TransactionResult(resultHashMap)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "getTransactionResultInterface")
                End If
                Return TransactionResultInterface(transactionResult_l)
            Else
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "getTransactionResultInterface", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method createTableStatement:String()
        Local paymentTransactionKeysFactory_l:PaymentTransactionKeysFactory = PaymentTransactionKeysFactory_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_TransactionResultEntity).append(Self.sqlStrings_t.START).append(OrderData_S.jc().ID).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(UserData_S.jc().USERNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.RESULT.toString()).append(Self.sqlTypeStrings_t.MAX_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.PNREF.toString()).append(Self.sqlTypeStrings_t.TWELVE_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.RESPMSG.toString()).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(paymentTransactionKeysFactory_l.AUTHCODE.toString()).append(Self.sqlTypeStrings_t.SIX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.AVSADDR.toString()).append(Self.sqlTypeStrings_t.ONE_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.AVSZIP.toString()).append(Self.sqlTypeStrings_t.ONE_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ORIGRESULT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.STATUS.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.FRAUDCODE.toString()).append(Self.sqlTypeStrings_t.TWO_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.FRAUDMSG.toString()).append(Self.sqlTypeStrings_t.MAX_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.ERRCODE.toString()).append(Self.sqlTypeStrings_t.MAX_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.SCORE.toString()).append(Self.sqlTypeStrings_t.THREE_INT_NOT_NULL)
        stringBuffer.append(paymentTransactionKeysFactory_l.REASON1.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.REASON2.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.REASON3.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION1.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION2.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION3.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION4.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION5.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION6.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(paymentTransactionKeysFactory_l.EXCEPTION7.toString()).append(Self.sqlTypeStrings_t.FOUR_INT_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(OrderData_S.jc().ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type TransactionResultEntity_S
    Global jinst:TransactionResultEntity_S

    Function jc:TransactionResultEntity_S()
        If jinst = Null Then
            jinst = New TransactionResultEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


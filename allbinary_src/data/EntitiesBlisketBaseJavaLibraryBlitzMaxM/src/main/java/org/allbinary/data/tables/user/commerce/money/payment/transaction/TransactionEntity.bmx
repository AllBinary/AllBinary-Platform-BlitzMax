' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses AbSqlBean TransactionEntityInterface LogUtil UserDbInitInfo StdUtil HashMap OrderData UserData LogConfigTypes LogConfigTypeFactory Exception BasicArrayListD BasicArrayList Calendar JLong PaymentTransactionInterface PaymentTransactionKeysFactory StringMaker EntryData

Type TransactionEntity Extends AbSqlBean Implements TransactionEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_TransactionEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_TransactionEntity = "vtrans"
    End Method
    

    Method jinit_TransactionEntity:TransactionEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_TransactionEntity()
        Self.setTableName(Self.tableName_TransactionEntity)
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
    

    Method add(userName:String, orderNumber:String, paymentTransactionInterface_l:PaymentTransactionInterface)
        Try
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(orderNumber)
            values.add(userName)
            values.addAllList(paymentTransactionInterface_l.toVector())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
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
    

    Method createTableStatement:String()
        Local paymentTransactionKeysFactory_l:PaymentTransactionKeysFactory = PaymentTransactionKeysFactory_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName_TransactionEntity)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(OrderData_S.jc().ID).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(UserData_S.jc().USERNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.TRXTYPE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.TENDER.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ACCT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.EXPDATE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.AMT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.AUTHCODE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.MICR.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.CHECKNUM.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.NAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.STREET.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.CITY.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.STATE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ZIP.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DL.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.EMAIL.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.COMMENT1.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.COMMENT2.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ORIGID.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.PONUM.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DESC.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DESC1TO4.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.INVNUM.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOZIP.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SWIPE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.TAXAMT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.COMMCARD.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DUTYAMT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.FREIGHTAMT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ORDERDATE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.TAXEXEMPT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.COUNTRYCODE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.CUSTCODE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.CVV2.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ABA.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.ACCTTYPE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DISCOUNT.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.FIRSTNAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.LASTNAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPFROMZIP.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.PRENOTE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.CHKTYPE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.DOB.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.PHONENUM.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SS.toString()).append(" VARCHAR(30) NOT NULL,").append(paymentTransactionKeysFactory_l.COMPANYNAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.COUNTRY.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOCITY.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOFIRSTNAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOLASTNAME.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOSTATE.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SHIPTOSTREET.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SPECIAL1.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SPECIAL2.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(paymentTransactionKeysFactory_l.SPECIAL3.toString()).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(OrderData_S.jc().ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type TransactionEntity_S
    Global jinst:TransactionEntity_S

    Function jc:TransactionEntity_S()
        If jinst = Null Then
            jinst = New TransactionEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


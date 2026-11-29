' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment
' juses AbSqlBean PaymentEntityInterface LogUtil UserDbInitInfo PaymentData UserData StdUtil HashMap PaymentInterface EntryData StringUtil LogConfigTypes LogConfigTypeFactory Exception JInteger BasicArrayListD BasicArrayList Payment PaymentIdGenerator JRandom SuperCrypt Calendar JLong StringMaker

Type PaymentEntity Extends AbSqlBean Implements PaymentEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_PaymentEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_PaymentEntity = "payment"
    End Method
    

    Method jinit_PaymentEntity:PaymentEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_PaymentEntity()
        Self.setTableName(Self.tableName_PaymentEntity)
        Return Self
    End Method
    

    Method getLastId:String(userName:String)
        Return Super.getLargestIntegerInColumnWhere(PaymentData_S.jc().ID, UserData_S.jc().USERNAME, userName)
    End Method
    

    Method setDefault(userName:String, index:JInteger)
        Try
            Local updateKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            Local whereKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            whereKeyAndValue.put(UserData_S.jc().USERNAME, userName)
            Local paymentInterface_l:PaymentInterface = Self.getDefault(userName)
            If paymentInterface_l <> Null Then
                updateKeyAndValue.put(EntryData_S.getInstance().DEFAULT_, StringUtil_S.getInstance().EMPTY_STRING)
                whereKeyAndValue.put(PaymentData_S.jc().ID, paymentInterface_l.getId())
                Super.updateWhere(whereKeyAndValue, updateKeyAndValue)
            End If
            updateKeyAndValue.put(EntryData_S.getInstance().DEFAULT_, EntryData_S.getInstance().DEFAULT_)
            whereKeyAndValue.put(PaymentData_S.jc().ID, index.toString())
            Super.updateWhere(whereKeyAndValue, updateKeyAndValue)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "setDefault")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "setDefault", e)
            End If
        End Try
    End Method
    

    Method get:BasicArrayList(userName:String)
        Try
            Local paymentVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local keyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            keyAndValue.put(UserData_S.jc().USERNAME, userName)
            Local paymentList:BasicArrayList = Super.getRows(keyAndValue)
            Local size:Int = paymentList.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local paymentHashMap:HashMap = HashMap(paymentList.get(index))
                Local payment_l:Payment = New Payment.jinit_Payment(paymentHashMap)
                If payment_l <> Null Then
                    paymentVector.add(payment_l)
                End If
                    index :+ 1
                Wend
            End If
            Return paymentVector
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.GET, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getDefault:PaymentInterface(userName:String)
        Try
            Local paymentHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local updateKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            updateKeyAndValue.put(EntryData_S.getInstance().DEFAULT_, EntryData_S.getInstance().DEFAULT_)
            updateKeyAndValue.put(UserData_S.jc().USERNAME, userName)
            paymentHashMap = Super.getRow(updateKeyAndValue)
            If paymentHashMap <> Null Then
                Local payment_l:Payment = New Payment.jinit_Payment(paymentHashMap)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "getDefault")
                End If
                Return PaymentInterface(payment_l)
            Else
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "getDefault", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method remove(userName:String, index:JInteger)
        Try
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            whereHashMap.put(UserData_S.jc().USERNAME, userName)
            whereHashMap.put(PaymentData_S.jc().ID, String(index.toString()))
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
    

    Method add(userName:String, paymentInterface_l:PaymentInterface)
        Try
            Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            vector.add(New PaymentIdGenerator.jinit_PaymentIdGenerator().getNext())
            vector.add(userName)
            vector.add(StringUtil_S.getInstance().EMPTY_STRING)
            vector.add(paymentInterface_l.getName())
            vector.add(paymentInterface_l.getType())
            vector.add(paymentInterface_l.getExpiration())
            Local random_l:Int = New JRandom.jinit_JRandom().nextInt(SuperCrypt_S.jc().KEYMAX)
            vector.add(New SuperCrypt.jinit_SuperCrypt(random_l).encrypt(paymentInterface_l.getNumber()))
            vector.add(New JInteger.jinit_JInteger(random_l).toString())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            vector.add(time)
            Super.insert(vector)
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
        Local entryData_l:EntryData = EntryData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_PaymentEntity).append(Self.sqlStrings_t.START).append(PaymentData_S.jc().ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL).append(UserData_S.jc().USERNAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(entryData_l.DEFAULT_).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData_S.jc().TYPE_).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData_S.jc().EXPIRATION).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PaymentData_S.jc().NUMBER).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(entryData_l.ENCRYPTION).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData_l.TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(PaymentData_S.jc().ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method drop:String()
        Return Super.dropTable()
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type PaymentEntity_S
    Global jinst:PaymentEntity_S

    Function jc:PaymentEntity_S()
        If jinst = Null Then
            jinst = New PaymentEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


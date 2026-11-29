' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.gateway
' juses AbSqlBean PaymentGatewayEntityInterface LogUtil UserDbInitInfo LogConfigTypes LogConfigTypeFactory BasicArrayListD BasicArrayList PaymentGatewayIdGenerator PaymentGatewayEncryptedMapping Calendar JLong Exception PaymentGatewayInterface StdUtil HashMap StoreFrontData PaymentGatewayData EntryData PaymentGatewayInterfaceFactory UserData SuperCrypt BasicPaymentType BasicPaymentTypeUtil StringMaker PaymentData

Type PaymentGatewayEntity Extends AbSqlBean Implements PaymentGatewayEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_PaymentGatewayEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_PaymentGatewayEntity = "paymentgateways"
    End Method
    

    Method jinit_PaymentGatewayEntity:PaymentGatewayEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_PaymentGatewayEntity()
        Self.setTableName(Self.tableName_PaymentGatewayEntity)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method add(paymentGatewayInterface_l:PaymentGatewayInterface)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "add")
            End If
            Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            vector.add(New PaymentGatewayIdGenerator.jinit_PaymentGatewayIdGenerator().getNext())
            vector.addAllList(New PaymentGatewayEncryptedMapping.jinit_PaymentGatewayEncryptedMapping(paymentGatewayInterface_l).toVector())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            vector.add(time)
            vector.add(time)
            Super.insert(vector)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, "add")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "add", e)
            End If
        End Try
    End Method
    

    Method update(paymentGatewayInterface_l:PaymentGatewayInterface)
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            paymentGatewayInterface_l.setLastModified(time)
            Local whereKeyValuePairs:HashMap = StdUtil_S.getInstance().createHashMap()
            whereKeyValuePairs.put(StoreFrontData_S.getInstance().NAME.toString(), paymentGatewayInterface_l.getStoreName())
            whereKeyValuePairs.put(PaymentGatewayData_S.jc().NAME.toString(), paymentGatewayInterface_l.getName())
            If whereKeyValuePairs.get(EntryData_S.getInstance().TIMECREATED) <> Null Then
                Throw New Exception.jinit_Exception("Don't update TimeCreated for update")
            End If
            Local updateHashMap:HashMap = New PaymentGatewayEncryptedMapping.jinit_PaymentGatewayEncryptedMapping(paymentGatewayInterface_l).toHashMap()
            Super.updateWhere(whereKeyValuePairs, updateHashMap)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "update")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "update", e)
            End If
        End Try
    End Method
    

    Method getPaymentGatewayInterface:PaymentGatewayInterface(storeName:String, paymentType:BasicPaymentType)
        Try
            Local paymentGatewayHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local whereKeyAndValue:HashMap = StdUtil_S.getInstance().createHashMap()
            whereKeyAndValue.put(StoreFrontData_S.getInstance().NAME.toString(), storeName)
            whereKeyAndValue.put(PaymentGatewayData_S.jc().NAME.toString(), paymentType.getName())
            paymentGatewayHashMap = Super.getRow(whereKeyAndValue)
            If paymentGatewayHashMap <> Null Then
                Local userName:String = String(paymentGatewayHashMap.get(UserData_S.jc().USERNAME))
                Local password:String = String(paymentGatewayHashMap.get(UserData_S.jc().PASSWORD))
                Local special1:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL1.toString()))
                Local special2:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL2.toString()))
                Local special3:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL3.toString()))
                Local special4:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL4.toString()))
                Local special5:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL5.toString()))
                Local special6:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL6.toString()))
                Local special7:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL7.toString()))
                Local special8:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL8.toString()))
                Local special9:String = String(paymentGatewayHashMap.get(PaymentGatewayData_S.jc().SPECIAL9.toString()))
                Local superCrypt_l:SuperCrypt = New SuperCrypt.jinit_SuperCrypt(PaymentGatewayData_S.jc().CRYPTNUM)
                paymentGatewayHashMap.put(UserData_S.jc().USERNAME, superCrypt_l.decrypt(userName))
                paymentGatewayHashMap.put(UserData_S.jc().PASSWORD, superCrypt_l.decrypt(password))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL1.toString(), superCrypt_l.decrypt(special1))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL2.toString(), superCrypt_l.decrypt(special2))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL3.toString(), superCrypt_l.decrypt(special3))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL4.toString(), superCrypt_l.decrypt(special4))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL5.toString(), superCrypt_l.decrypt(special5))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL6.toString(), superCrypt_l.decrypt(special6))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL7.toString(), superCrypt_l.decrypt(special7))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL8.toString(), superCrypt_l.decrypt(special8))
                paymentGatewayHashMap.put(PaymentGatewayData_S.jc().SPECIAL9.toString(), superCrypt_l.decrypt(special9))
                Local paymentGatewayInterface_l:PaymentGatewayInterface = New PaymentGatewayInterfaceFactory.jinit_PaymentGatewayInterfaceFactory().getInstance(paymentGatewayHashMap)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "getPaymentGatewayInterface()")
                End If
                Return paymentGatewayInterface_l
            Else
                Return New PaymentGatewayInterfaceFactory.jinit_PaymentGatewayInterfaceFactory().getInstance(paymentType)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put("Command Failed for paymentType: " + paymentType.getName(), Self, "getPaymentGatewayInterface", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method findPaymentTypeVectorByStore:BasicArrayList(storeName:String)
        Try
            Local paymentGatewayNameVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            paymentGatewayNameVector = Super.getColumnWhere(PaymentGatewayData_S.jc().NAME.toString(), StoreFrontData_S.getInstance().NAME.toString(), storeName)
            If paymentGatewayNameVector <> Null Then
                Local paymentGatewayVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
                Local size:Int = paymentGatewayNameVector.size()
                If 1 Then
                    Local i:Int = 0
                    #jl1
                    While i < size
                    Local paymentTypeString:String = String(paymentGatewayNameVector.get(i))
                    Local paymentType:BasicPaymentType = BasicPaymentTypeUtil_S.getInstance().get(paymentTypeString)
                    paymentGatewayVector.add(paymentType)
                        i :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "findPaymentTypeVectorByStore()")
                End If
                Return paymentGatewayVector
            Else
                Return New BasicArrayListD.jinit_BasicArrayListD()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "findPaymentTypeVectorByStore", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method remove(storeName:String, paymentType:BasicPaymentType)
        Try
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            whereHashMap.put(StoreFrontData_S.getInstance().NAME.toString(), storeName)
            whereHashMap.put(PaymentGatewayData_S.jc().NAME.toString(), paymentType.getName())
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
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName_PaymentGatewayEntity)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(PaymentGatewayData_S.jc().ID.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().ENABLE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().NAME.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData_S.jc().METHOD_)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().MODE.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().TESTPROTOCOL.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().TESTSERVER.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().TESTPORT.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().TESTPATH.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SERVERPROTOCOL.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SERVER.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SERVERPORT.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SERVERPATH.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(UserData_S.jc().USERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(UserData_S.jc().PASSWORD)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().TIMEOUT.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYPROTOCOL.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYSERVER.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYPORT.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYPATH.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYUSERNAME.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYPASSWORD.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().PROXYTIMEOUT.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL1.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL2.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL3.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL4.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL5.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL6.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL7.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL8.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentGatewayData_S.jc().SPECIAL9.toString())
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().LASTMODIFIED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().TIMECREATED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(PaymentGatewayData_S.jc().ID.toString())
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type PaymentGatewayEntity_S
    Global jinst:PaymentGatewayEntity_S

    Function jc:PaymentGatewayEntity_S()
        If jinst = Null Then
            jinst = New PaymentGatewayEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses AbSqlBean OrderHistoryEntityInterface LogUtil HistoryDbInitInfo BasicArrayListD BasicArrayList PaymentEntity PaymentInterface BillingAddressesEntity StreetAddress ShippingAddressesEntity ServiceClientInformationInterfaceFactory AbeClientInformationInterface StoreFrontFactory StoreFrontInterface ShippingMethods ShippingInterface Money BasketInterface TaxFactory JFloat StringUtil OrderHistoryIdGenerator TableDataFactory Calendar JLong OrderHistoryData JRandom SuperCrypt JInteger LogConfigTypes LogConfigTypeFactory Exception Order StdUtil HashMap OrderData PaymentData StoreFrontData OrderHistory Basket UserData EntryData StringMaker BillingAddressData ShippingAddressData ShippingMethodData

Type OrderHistoryEntity Extends AbSqlBean Implements OrderHistoryEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "orderhistory"
    End Method
    

    Method jinit_OrderHistoryEntity:OrderHistoryEntity()
        Self.jinit_AbSqlBean(New HistoryDbInitInfo.jinit_HistoryDbInitInfo())
        Self.jfields_OrderHistoryEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method insert(userName:String, order_l:Order)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Try
            Local paymentInterface_l:PaymentInterface = New PaymentEntity.jinit_PaymentEntity().getDefault(userName)
            Local billingAddress:StreetAddress = New BillingAddressesEntity.jinit_BillingAddressesEntity(userName).getDefault()
            Local shippingAddress:StreetAddress = New ShippingAddressesEntity.jinit_ShippingAddressesEntity(userName).getDefault()
            Local abeClientInformation:AbeClientInformationInterface = ServiceClientInformationInterfaceFactory_S.getInstance()
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(order_l.getStoreName())
            Local shippingInterface_l:ShippingInterface = New ShippingMethods.jinit_ShippingMethods(abeClientInformation, storeFrontInterface_l).getShippingInterface(order_l.getShippingMethod())
            Local shippingCost:Money = shippingInterface_l.getCost(order_l)
            Local basketInterface_l:BasketInterface = order_l.getBasket()
            Local subTotal:Money = basketInterface_l.getSubTotal()
            Local taxRate:JFloat = TaxFactory_S.getInstance().getInstance(abeClientInformation, storeFrontInterface_l).getTaxRate(shippingAddress, storeFrontInterface_l)
            Local tax:Money = New Money.jinit_Money()
            Local total:Money = New Money.jinit_Money()
            total.add(shippingCost.toString())
            total.add(subTotal.toString())
            tax.add(total.toString())
            tax.multiply(taxRate)
            total.add(tax.toString())
            Local empty:String = StringUtil_S.getInstance().EMPTY_STRING
            vector.add(New OrderHistoryIdGenerator.jinit_OrderHistoryIdGenerator().getNext())
            Local ZERO:String = TableDataFactory_S.getInstance().ZERO_STRING
            vector.add(order_l.getId())
            vector.add(userName)
            vector.add(order_l.getStoreName())
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            vector.add(ZERO)
            vector.add(time)
            vector.add(ZERO)
            vector.add(ZERO)
            vector.add(OrderHistoryData_S.jc().PREPROCESSING)
            vector.add(order_l.getPaymentMethod())
            If paymentInterface_l <> Null Then
                vector.add(paymentInterface_l.getName())
                vector.add(paymentInterface_l.getType())
                vector.add(paymentInterface_l.getExpiration())
                Local random_l:Int = New JRandom.jinit_JRandom().nextInt(SuperCrypt_S.jc().KEYMAX)
                vector.add(New SuperCrypt.jinit_SuperCrypt(random_l).encrypt(paymentInterface_l.getNumber()))
                vector.add(New JInteger.jinit_JInteger(random_l).toString())
            Else
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(ZERO)
            End If
            If billingAddress <> Null Then
                vector.add(billingAddress.getName())
                vector.add(billingAddress.getStreet())
                vector.add(billingAddress.getCity())
                vector.add(billingAddress.getState())
                vector.add(billingAddress.getCode())
                vector.add(billingAddress.getCountry())
            Else
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
            End If
            If shippingAddress <> Null Then
                vector.add(shippingAddress.getName())
                vector.add(shippingAddress.getStreet())
                vector.add(shippingAddress.getCity())
                vector.add(shippingAddress.getState())
                vector.add(shippingAddress.getCode())
                vector.add(shippingAddress.getCountry())
            Else
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
                vector.add(empty)
            End If
            vector.add(order_l.getShippingMethod())
            vector.add(subTotal.toString())
            vector.add(shippingCost.toString())
            vector.add(tax.toString())
            vector.add(total.toString())
            vector.add(order_l.getSpecial())
            vector.add(order_l.getUserComments())
            vector.add(order_l.getUserCancelComments())
            vector.add(order_l.getStoreComments())
            vector.add(order_l.getStoreCancelComments())
            Self.insert(vector)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put("Command Failed: " + JR.str(vector), Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method insert(values:BasicArrayList)
        Try
            Super.insert(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method setStatus(orderId:String, status:String)
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            Local updateHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            updateHashMap.put(OrderHistoryData_S.jc().STATUS, status)
            If (status).Compare(OrderHistoryData_S.jc().CANCELLED) = 0 Then
                updateHashMap.put(OrderHistoryData_S.jc().CANCELDATE, time)
            ElseIf (status).Compare(OrderHistoryData_S.jc().SHIPPED) = 0 Then
                updateHashMap.put(OrderHistoryData_S.jc().SHIPPEDDATE, time)
            End If
            Super.updateWhere(OrderData_S.jc().ID, orderId, updateHashMap)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "setStatus", e)
            End If
        End Try
    End Method
    

    Method setPaymentMethod(orderId:String, paymentMethod:String)
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            Local updateHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            updateHashMap.put(PaymentData_S.jc().METHOD_, paymentMethod)
            updateHashMap.put(OrderHistoryData_S.jc().TRANSDATE, time)
            Super.updateWhere(OrderData_S.jc().ID, orderId, updateHashMap)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "setPaymentMethod", e)
            End If
        End Try
    End Method
    

    Method getStoreOrders:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
        Local orderReviewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        whereHashMap.put(StoreFrontData_S.getInstance().NAME, storeFrontInterface_l.getName())
        Local orderHashMapVector:BasicArrayList = Super.getRows(whereHashMap)
        Local size:Int = orderHashMapVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local orderReviewHashMap:HashMap = HashMap(orderHashMapVector.get(i))
            Local orderReview:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket(), orderReviewHashMap)
            orderReviewVector.add(orderReview)
                i :+ 1
            Wend
        End If
        Return orderReviewVector
    End Method
    

    Method getOrders:BasicArrayList(userName:String)
        Local orderReviewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        whereHashMap.put(UserData_S.jc().USERNAME, userName)
        Local orderHashMapVector:BasicArrayList = Super.getRows(whereHashMap)
        Local size:Int = orderHashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local orderReviewHashMap:HashMap = HashMap(orderHashMapVector.get(index))
            Local orderReview:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket(), orderReviewHashMap)
            orderReviewVector.add(orderReview)
                index :+ 1
            Wend
        End If
        Return orderReviewVector
    End Method
    

    Method getOrders:BasicArrayList(status:String, fromDate:String, toDate:String)
        Local orderReviewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        whereHashMap.put(OrderHistoryData_S.jc().STATUS, status)
        Local orderHashMapVector:BasicArrayList = Super.getRowsWhereBetween(whereHashMap, OrderHistoryData_S.jc().ORDERDATE, fromDate, toDate)
        Local size:Int = orderHashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local orderReviewHashMap:HashMap = HashMap(orderHashMapVector.get(index))
            Local orderReview:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket(), orderReviewHashMap)
            orderReviewVector.add(orderReview)
                index :+ 1
            Wend
        End If
        Return orderReviewVector
    End Method
    

    Method getOrders:BasicArrayList(fromDate:String, toDate:String)
        Local orderReviewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local orderHashMapVector:BasicArrayList = Super.getRowsWhereBetween(OrderHistoryData_S.jc().ORDERDATE, fromDate, toDate)
        Local size:Int = orderHashMapVector.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local orderReviewHashMap:HashMap = HashMap(orderHashMapVector.get(index))
            Local orderReview:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket(), orderReviewHashMap)
            orderReviewVector.add(orderReview)
                index :+ 1
            Wend
        End If
        Return orderReviewVector
    End Method
    

    Method getOrder:OrderHistory(id:String)
        Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
        whereHashMap.put(OrderData_S.jc().ID, id)
        Local orderReviewHashMap:HashMap = Super.getRow(whereHashMap)
        If orderReviewHashMap <> Null Then
            Local orderHistory_l:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket(), orderReviewHashMap)
            Return orderHistory_l
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method createTableStatement:String()
        Local entryData_l:EntryData = EntryData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("CREATE TABLE ")
        stringBuffer.append(Self.tableName)
        stringBuffer.append(" (")
        stringBuffer.append(entryData_l.ID)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderData_S.jc().ID)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData_S.jc().USERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().SHIPPEDDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData_S.jc().ORDERDATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().TRANSDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData_S.jc().CANCELDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData_S.jc().STATUS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData_S.jc().METHOD_)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PaymentData_S.jc().NAME)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData_S.jc().TYPE_)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData_S.jc().EXPIRATION)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(PaymentData_S.jc().NUMBER)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(entryData_l.ENCRYPTION)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(BillingAddressData_S.jc().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData_S.jc().STREET)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData_S.jc().CITY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData_S.jc().STATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData_S.jc().CODE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BillingAddressData_S.jc().COUNTRY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().STREET)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().CITY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().STATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().CODE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingAddressData_S.jc().COUNTRY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(ShippingMethodData_S.jc().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().SUBTOTAL)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().SHIPPINGCOST)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().TAX)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().TOTAL)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(entryData_l.SPECIAL)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(OrderData_S.jc().CUSTOMERCOMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(OrderData_S.jc().CUSTOMERCANCELCOMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(OrderData_S.jc().STORECOMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(OrderData_S.jc().STORECANCELCOMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append("PRIMARY KEY(")
        stringBuffer.append(entryData_l.ID)
        stringBuffer.append(") )")
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method update(whereHashMap:HashMap, orderHashMap:HashMap)
        Try
            Self.updateWhere(whereHashMap, orderHashMap)
        Catch e:Exception
            Throw e
        End Try
    End Method
End Type

Type OrderHistoryEntity_S
    Global jinst:OrderHistoryEntity_S

    Function jc:OrderHistoryEntity_S()
        If jinst = Null Then
            jinst = New OrderHistoryEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


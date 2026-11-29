' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses AbSqlBean OrderItemsEntityInterface LogUtil BasicItemData HistoryDbInitInfo BasicArrayListD BasicArrayList BasketInterface Set TableDataFactory StringUtil InventoryEntityFactory InventoryEntity ItemInterface OrderItemIdGenerator LogConfigTypes LogConfigTypeFactory Exception OrderInterface StdUtil HashMap OrderData ShippingMethodData OrderHistoryData BasketReview EntryData Item StringMaker UserData StoreFrontData ShippingAddressData

Type OrderItemsEntity Extends AbSqlBean Implements OrderItemsEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderItemsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.tableName = "orderitems"
    End Method
    

    Method jinit_OrderItemsEntity:OrderItemsEntity()
        Self.jinit_AbSqlBean(New HistoryDbInitInfo.jinit_HistoryDbInitInfo())
        Self.jfields_OrderItemsEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method insert(userName:String, order:OrderInterface)
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Try
            Local basket:BasketInterface = order.getBasket()
            Local items:Set = basket.getIds()
            Local ZERO_STRING:String = TableDataFactory_S.getInstance().ZERO_STRING
            Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
            Local inventoryEntity_l:InventoryEntity = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
            Local itemsArray:Object[] = items.toArray()
            Local itemsSize:Int = itemsArray.Length
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < itemsSize
                Local item_l:String = String(itemsArray[i])
                Local itemInterface_l:ItemInterface = inventoryEntity_l.getItem(item_l)
                vector = New BasicArrayListD.jinit_BasicArrayListD()
                vector.add(New OrderItemIdGenerator.jinit_OrderItemIdGenerator().getNext())
                vector.add(order.getId())
                vector.add(TableDataFactory_S.getInstance().INTEGER_MAX_VALUE_STRING)
                vector.add(userName)
                vector.add(order.getStoreName())
                vector.add(itemInterface_l.getId())
                vector.add(basket.getNumberOf(item_l).toString())
                vector.add(itemInterface_l.getNewOrUsed())
                vector.add(itemInterface_l.getSummary())
                vector.add(itemInterface_l.getDistributor())
                vector.add(itemInterface_l.getIdUsedByDistributor())
                vector.add(itemInterface_l.getProducedBy())
                vector.add(itemInterface_l.getProductionDate())
                vector.add(itemInterface_l.getStartProductionDate())
                vector.add(itemInterface_l.getDescription())
                vector.add(itemInterface_l.getKeywords())
                vector.add(itemInterface_l.getCategory())
                vector.add(itemInterface_l.getType())
                vector.add(itemInterface_l.getSmallImage())
                vector.add(itemInterface_l.getMediumImage())
                vector.add(itemInterface_l.getLargeImage())
                vector.add(itemInterface_l.getWeight())
                vector.add(itemInterface_l.getPrice().toString())
                vector.add(itemInterface_l.getComment())
                vector.add(itemInterface_l.getCustoms())
                vector.add(itemInterface_l.getDownloads())
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(EMPTY_STRING)
                vector.add(ZERO_STRING)
                vector.add(ZERO_STRING)
                vector.add(ZERO_STRING)
                vector.add(ZERO_STRING)
                Self.insert(vector)
                    i :+ 1
                Wend
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF("Command Success Added: " + String(items.size()), Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put("Command Failed: " + vector.toString(), Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method setStatus(orderId:String, groupId:String, status:String)
        Try
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local updateHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            whereHashMap.put(OrderData_S.jc().ID, orderId)
            whereHashMap.put(ShippingMethodData_S.jc().GROUP, groupId)
            updateHashMap.put(OrderHistoryData_S.jc().STATUS, status)
            Super.updateWhere(whereHashMap, updateHashMap)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "setStatus", e)
            End If
        End Try
    End Method
    

    Method isEverythingShipped:Int(orderId:String)
        Try
            Local itemStatusVector:BasicArrayList = Super.getColumnWhere(OrderHistoryData_S.jc().STATUS, OrderData_S.jc().ID, orderId)
            Local size:Int = itemStatusVector.size()
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local status:String = String(itemStatusVector.get(index))
                If (status).Compare(OrderHistoryData_S.jc().SHIPPED) <> 0 Then
                    Return False
                End If
                    index :+ 1
                Wend
            End If
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "isEverythingShipped", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method getBasketReview:BasketReview(orderId:String)
        Try
            Local basketReview_l:BasketReview = New BasketReview.jinit_BasketReview()
            Local keyValues:HashMap = StdUtil_S.getInstance().createHashMap()
            keyValues.put(OrderData_S.jc().ID, orderId)
            Local items:BasicArrayList = Super.getRows(keyValues)
            Local entryData_l:EntryData = EntryData_S.getInstance()
            If (items <> Null) And (items.size() > 0) Then
                Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
                Local itemsArray:Object[] = items.toArray()
                Local itemsSize:Int = itemsArray.Length
                If 1 Then
                    Local i:Int = 0
                    #jl3
                    While i < itemsSize
                    Local itemHashMap:HashMap = HashMap(itemsArray[i])
                    itemHashMap.put(Self.basicItemData_t.INBASKETS, EMPTY_STRING)
                    itemHashMap.put(entryData_l.ENABLE, EMPTY_STRING)
                    itemHashMap.put(entryData_l.TIMECREATED, EMPTY_STRING)
                    itemHashMap.put(entryData_l.LASTMODIFIED, EMPTY_STRING)
                    itemHashMap.put(Self.basicItemData_t.GROUPS, EMPTY_STRING)
                    itemHashMap.put(Self.basicItemData_t.OPTIONS, EMPTY_STRING)
                    itemHashMap.put(Self.basicItemData_t.PERMISSIONS, EMPTY_STRING)
                    itemHashMap.put(Self.basicItemData_t.SPECIALS, EMPTY_STRING)
                    Local item_l:Item = New Item.jinit_Item(itemHashMap)
                    basketReview_l.addItem(item_l)
                        i :+ 1
                    Wend
                End If
                Return basketReview_l
            Else
                Return Null
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "getBasketReview", e)
            End If
            Return Null
        End Try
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
        stringBuffer.append(ShippingMethodData_S.jc().GROUP)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData_S.jc().USERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(StoreFrontData_S.getInstance().NAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.ID)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.NUMBER)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.NEWORUSED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.SUMMARY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.DISTRIBUTOR)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.IDUSEDBYDISTRIBUTOR)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.PRODUCEDBY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.PRODUCTIONDATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.STARTPRODUCTIONDATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.DESCRIPTION)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.KEYWORDS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.CATEGORY)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.TYPE_)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.SMALLIMAGE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.MEDIUMIMAGE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.LARGEIMAGE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.WEIGHT)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.PRICE)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(Self.basicItemData_t.COMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.CUSTOMS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.DOWNLOADS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(ShippingMethodData_S.jc().COST)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().TAX)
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
        stringBuffer.append(entryData_l.SPECIAL)
        stringBuffer.append(" VARCHAR(255) ,")
        stringBuffer.append(OrderHistoryData_S.jc().STATUS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().CANCELINFO)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().CANCELTYPE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().SHIPPEDDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData_S.jc().ORDERDATE)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(OrderHistoryData_S.jc().TRANSDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
        stringBuffer.append(OrderHistoryData_S.jc().CANCELDATE)
        stringBuffer.append(" BIGINT(19) UNSIGNED ,")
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
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
End Type

Type OrderItemsEntity_S
    Global jinst:OrderItemsEntity_S

    Function jc:OrderItemsEntity_S()
        If jinst = Null Then
            jinst = New OrderItemsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


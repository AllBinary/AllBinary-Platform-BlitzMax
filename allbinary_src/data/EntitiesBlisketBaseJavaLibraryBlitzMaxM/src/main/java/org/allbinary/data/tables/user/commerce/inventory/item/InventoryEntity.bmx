' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item
' juses AbSqlBean InventoryEntityInterface LogUtil BasicItemData InventoryDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList BasicArrayListD StdUtil HashMap StringValidationUtil BasicItem StoreFrontInterface ItemInterface MoneyException StringMaker EntryData

Type InventoryEntity Extends AbSqlBean Implements InventoryEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field tableName_InventoryEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.tableName_InventoryEntity = "basicinventory"
    End Method
    

    Method jinit_InventoryEntity:InventoryEntity()
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_InventoryEntity()
        Self.setTableName(Self.tableName_InventoryEntity)
        Return Self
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
    

    Method delete_(value:String)
        Try
            Super.deleteWhere(Self.basicItemData_t.ID, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method getItems:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("Getting Items For: " + storeFrontInterface_l.getName(), Self, "getItems")
        End If
        Local itemVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        Local itemHashMapVector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = itemHashMapVector.size()
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local itemHashMap:HashMap = HashMap(itemHashMapVector.get(i))
            If itemHashMap <> Null Then
                Local category:String = String(itemHashMap.get(Self.basicItemData_t.CATEGORY))
                If (Not StringValidationUtil_S.getInstance().isEmpty(category)) And (category).StartsWith(storeFrontInterface_l.getCategoryPath()) Then
                    itemVector.add(New BasicItem.jinit_BasicItem(itemHashMap))
                End If
            End If
                i :+ 1
            Wend
        End If
        Return itemVector
    End Method
    

    Method getItem:ItemInterface(id:String)
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(Self.basicItemData_t.ID, id)
        Local itemHashMap:HashMap = Super.getRow(keysAndValues)
        If itemHashMap <> Null Then
            Return New BasicItem.jinit_BasicItem(itemHashMap)
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method getWeight:String(id:String)
        Return Super.getField(Self.basicItemData_t.ID, id, Self.basicItemData_t.WEIGHT)
    End Method
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.tableName_InventoryEntity)
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(Self.basicItemData_t.ID)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.NUMBER)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.INBASKETS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.WEIGHT)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(EntryData_S.getInstance().ENABLE)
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
        stringBuffer.append(EntryData_S.getInstance().LASTMODIFIED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().TIMECREATED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.PRICE)
        stringBuffer.append(" VARCHAR(20) NOT NULL,")
        stringBuffer.append(Self.basicItemData_t.COMMENT)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.CUSTOMS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.DOWNLOADS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.GROUPS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.OPTIONS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.PERMISSIONS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.basicItemData_t.SPECIALS)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(Self.basicItemData_t.ID)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(Self.basicItemData_t.ID, String(updatedValues.get(Self.basicItemData_t.ID)), updatedValues)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method deleteWhere(key:String, value:String)
        Super.deleteWhere(key, value)
    End Method
End Type

Type InventoryEntity_S
    Global jinst:InventoryEntity_S

    Function jc:InventoryEntity_S()
        If jinst = Null Then
            jinst = New InventoryEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


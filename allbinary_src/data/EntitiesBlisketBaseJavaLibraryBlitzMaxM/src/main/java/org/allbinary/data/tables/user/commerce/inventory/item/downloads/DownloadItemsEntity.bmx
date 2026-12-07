' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.downloads
' juses AbSqlBean DownloadItemsEntityInterface LogUtil BasicItemData InventoryDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList DownloadItemData HashMap BasicArrayListD StdUtil DownloadableItem StringMaker EntryData

Type DownloadItemsEntity Extends AbSqlBean Implements DownloadItemsEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadItemsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.tableName = "downloaditems"
    End Method
    

    Method jinit_DownloadItemsEntity:DownloadItemsEntity()
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_DownloadItemsEntity()
        Self.setTableName(Self.tableName)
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
            Super.deleteWhere(DownloadItemData_S.jc().ID, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, Self.commonStrings_t.delete__u0)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, Self.commonStrings_t.delete__u0, e)
            End If
        End Try
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(DownloadItemData_S.jc().ID, String(updatedValues.get(DownloadItemData_S.jc().ID)), updatedValues)
    End Method
    

    Method getForItem:BasicArrayList(id:String)
        Local returnVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(Self.basicItemData_t.ID, id)
        Local vector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local hashMap_l:HashMap = HashMap(vector.get(index))
            returnVector.add(New DownloadableItem.jinit_DownloadableItem(hashMap_l))
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("Found: " + String(size), Self, "getForItem")
        End If
        Return returnVector
    End Method
    

    Method getForItem:BasicArrayList(id:String, downloadItemId:String)
        Local returnVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local keysAndValues:HashMap = StdUtil_S.getInstance().createHashMap()
        keysAndValues.put(Self.basicItemData_t.ID, id)
        keysAndValues.put(DownloadItemData_S.jc().ID, downloadItemId)
        Local vector:BasicArrayList = Super.getRows(keysAndValues)
        Local size:Int = vector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local hashMap_l:HashMap = HashMap(vector.get(index))
            returnVector.add(New DownloadableItem.jinit_DownloadableItem(hashMap_l))
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
            Self.logUtil_t.putF("Found: " + String(size), Self, "getForItem")
        End If
        Return returnVector
    End Method
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName).append(Self.sqlStrings_t.START).append(DownloadItemData_S.jc().ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.basicItemData_t.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().ENABLE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().SPECIAL_NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().VERSION).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().CHANGES).append(Self.sqlTypeStrings_t.BLOB_NOT_NULL).append(DownloadItemData_S.jc().SYSTEM).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().PLATFORM).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().LICENSE_FILE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(DownloadItemData_S.jc().FILE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DownloadItemData_S.jc().SIZE).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData_S.jc().VALID_TIME).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(DownloadItemData_S.jc().RETRIES).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(DownloadItemData_S.jc().ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type DownloadItemsEntity_S
    Global jinst:DownloadItemsEntity_S

    Function jc:DownloadItemsEntity_S()
        If jinst = Null Then
            jinst = New DownloadItemsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


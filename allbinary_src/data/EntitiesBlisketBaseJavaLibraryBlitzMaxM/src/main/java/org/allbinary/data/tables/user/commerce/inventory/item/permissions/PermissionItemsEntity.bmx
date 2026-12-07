' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.permissions
' juses AbSqlBean PermissionItemsEntityInterface LogUtil BasicItemData InventoryDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StringMaker EntryData PermissionItemData HashMap

Type PermissionItemsEntity Extends AbSqlBean Implements PermissionItemsEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PermissionItemsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.tableName = "permissionitems"
    End Method
    

    Method jinit_PermissionItemsEntity:PermissionItemsEntity()
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_PermissionItemsEntity()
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
    

    Method createTableStatement:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName).append(Self.sqlStrings_t.START).append(Self.basicItemData_t.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.basicItemData_t.NUMBER).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().ENABLE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(PermissionItemData_S.jc().WHO).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData_S.jc().WHAT).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData_S.jc().TYPE_).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData_S.jc().REMOTE_ADDR).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(PermissionItemData_S.jc().START_TIME).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(PermissionItemData_S.jc().END_TIME).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.basicItemData_t.PRICE).append(" DECIMAL (11,2) NOT NULL,").append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(Self.basicItemData_t.ID).append(Self.sqlStrings_t.END_)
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
End Type

Type PermissionItemsEntity_S
    Global jinst:PermissionItemsEntity_S

    Function jc:PermissionItemsEntity_S()
        If jinst = Null Then
            jinst = New PermissionItemsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


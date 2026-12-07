' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.options
' juses AbSqlBean BasicOptionItemsEntityInterface LogUtil BasicItemData InventoryDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StringMaker BasicOptionItemData EntryData HashMap

Type BasicOptionItemsEntity Extends AbSqlBean Implements BasicOptionItemsEntityInterface
    ' logUtil is the field of AbSqlBean
    Field basicItemData_t:BasicItemData
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicOptionItemsEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.tableName = "basicoptionitems"
    End Method
    

    Method jinit_BasicOptionItemsEntity:BasicOptionItemsEntity()
        Self.jinit_AbSqlBean(New InventoryDbInitInfo.jinit_InventoryDbInitInfo())
        Self.jfields_BasicOptionItemsEntity()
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
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName).append(Self.sqlStrings_t.START).append(Self.basicItemData_t.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(BasicOptionItemData_S.jc().OPTION_ONE_TITLE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().DEFAULT_OPTION_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().DEFAULT_OPTION_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(BasicOptionItemData_S.jc().OPTION_ONE_ONE_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_ONE_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_TWO_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_TWO_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_THREE_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_THREE_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_FOUR_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_FIVE_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_SIX_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_SIX_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_SEVEN_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_EIGHT_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_NINE_ITEM).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(BasicOptionItemData_S.jc().OPTION_ONE_NINE_VALUE).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(Self.basicItemData_t.ID).append(Self.sqlStrings_t.END_)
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

Type BasicOptionItemsEntity_S
    Global jinst:BasicOptionItemsEntity_S

    Function jc:BasicOptionItemsEntity_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


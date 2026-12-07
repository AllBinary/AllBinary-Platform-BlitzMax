' Generated Code Do Not Modify
' package org.allbinary.data.tables.advertisement.sales
' juses AbSqlBean AffiliateSalesEntityInterface LogUtil UserDbInitInfo StoreFrontData LogConfigTypes LogConfigTypeFactory Exception EntryData StringMaker GroupData DynamicObjectData HashMap BasicArrayList

Type AffiliateSalesEntity Extends AbSqlBean Implements AffiliateSalesEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AffiliateSalesEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName = "affiliate"
    End Method
    

    Method jinit_AffiliateSalesEntity:AffiliateSalesEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_AffiliateSalesEntity()
        Self.setTableName(Self.tableName)
        Return Self
    End Method
    

    Method delete_(value:String)
        Try
            Super.deleteWhere(StoreFrontData_S.getInstance().NAME, value)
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
        Local entryData_l:EntryData = EntryData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.START)
        stringBuffer.append(entryData_l.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(StoreFrontData_S.getInstance().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(GroupData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(DynamicObjectData_S.jc().NAME).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(entryData_l.TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(entryData_l.LASTMODIFIED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(entryData_l.ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Local returnStr:String = Super.createTable(Self.createTableStatement())
        Return returnStr
    End Method
    

    Method update(updatedValues:HashMap)
        Super.updateWhere(EntryData_S.getInstance().ID, String(updatedValues.get(EntryData_S.getInstance().ID)), updatedValues)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
End Type

Type AffiliateSalesEntity_S
    Global jinst:AffiliateSalesEntity_S

    Function jc:AffiliateSalesEntity_S()
        If jinst = Null Then
            jinst = New AffiliateSalesEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.data.tables.log
' juses AbSqlBean LogTableEntityInterface LogDbInitInfo AbeHttpRequestInfoData StringMaker EntryData BasicArrayList

Type LogTableEntity Extends AbSqlBean Implements LogTableEntityInterface
    Field tableName_LogTableEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogTableEntity()
        Self.tableName_LogTableEntity = "log"
    End Method
    

    Method jinit_LogTableEntity:LogTableEntity()
        Self.jinit_AbSqlBean(New LogDbInitInfo.jinit_LogDbInitInfo())
        Self.jfields_LogTableEntity()
        Self.setTableName(Self.tableName_LogTableEntity)
        Return Self
    End Method
    

    Method createTableStatement:String()
        Local abeHttpRequestInfoData_l:AbeHttpRequestInfoData = AbeHttpRequestInfoData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_LogTableEntity).append(Self.sqlStrings_t.START).append(Self.sqlStrings_t.ID).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData_l.HTTP_USER_AGENT).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData_l.REMOTE_HOST).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN).append(abeHttpRequestInfoData_l.REMOTE_ADDRESS).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData_l.REQUEST_FILE_PATH).append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL).append(abeHttpRequestInfoData_l.REMOTE_PORT).append(Self.sqlTypeStrings_t.MAX_INT_UNSIGNED_NOT_NULL).append(EntryData_S.getInstance().TIMECREATED).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL).append(Self.sqlStrings_t.PRIMARY_KEY).append(Self.sqlStrings_t.ID).append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method deleteWhere(key:String, value:String)
        Super.deleteWhere(key, value)
    End Method
    

    Method insert(values:BasicArrayList)
        Super.insert(values)
    End Method
    

    Method dropTable:String()
        Return Super.dropTable()
    End Method
End Type

Type LogTableEntity_S
    Global jinst:LogTableEntity_S

    Function jc:LogTableEntity_S()
        If jinst = Null Then
            jinst = New LogTableEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


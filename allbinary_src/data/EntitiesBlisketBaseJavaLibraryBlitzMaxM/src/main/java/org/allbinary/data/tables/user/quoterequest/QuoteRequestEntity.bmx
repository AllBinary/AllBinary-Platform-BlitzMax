' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.quoterequest
' juses AbSqlBean QuoteRequestEntityInterface LogUtil UserDbInitInfo LogConfigTypes LogConfigTypeFactory Exception BasicArrayList StdUtil HashMap UserData QuoteRequestData JInteger QuoteRequest StringMaker EntryData

Type QuoteRequestEntity Extends AbSqlBean Implements QuoteRequestEntityInterface
    ' logUtil is the field of AbSqlBean
    Field tableName_QuoteRequestEntity:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestEntity()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.tableName_QuoteRequestEntity = "quoterequest"
    End Method
    

    Method jinit_QuoteRequestEntity:QuoteRequestEntity()
        Self.jinit_AbSqlBean(New UserDbInitInfo.jinit_UserDbInitInfo())
        Self.jfields_QuoteRequestEntity()
        Self.setTableName(Self.tableName_QuoteRequestEntity)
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
    

    Method get:QuoteRequest(userName:String, id:Int)
        Local row:HashMap = StdUtil_S.getInstance().createHashMap()
        row.put(UserData_S.jc().USERNAME, userName)
        row.put(QuoteRequestData_S.getInstance().ID, JInteger_S.toString(id))
        Local quoteRequestHashMap:HashMap = Super.getRow(row)
        If quoteRequestHashMap <> Null Then
            Return New QuoteRequest.jinit_QuoteRequest(quoteRequestHashMap)
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method getIds:BasicArrayList(userName:String)
        Return Super.getColumnWhere(QuoteRequestData_S.getInstance().ID, UserData_S.jc().USERNAME, userName)
    End Method
    

    Method deleteWhere(key:String, value:String)
        Try
            Super.deleteWhere(key, value)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.commonStrings_t.SUCCESS, Self, "deleteWhere")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "deleteWhere", e)
            End If
        End Try
    End Method
    

    Method createTableStatement:String()
        Local quoteRequestData_l:QuoteRequestData = QuoteRequestData_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.CREATE_TABLE).append(Self.tableName_QuoteRequestEntity).append(Self.sqlStrings_t.START)
        stringBuffer.append(quoteRequestData_l.ID).append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(UserData_S.jc().USERNAME)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_CHAR_COLUMN_NOT_NULL)
        stringBuffer.append(quoteRequestData_l.PROJECT_INFO)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData_l.CUSTOMER_COMMENTS)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData_l.BUDGET)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData_l.TIMEFRAME)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(quoteRequestData_l.COMMENTS)
        stringBuffer.append(Self.sqlTypeStrings_t.BLOB_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().TIMECREATED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(EntryData_S.getInstance().LASTMODIFIED)
        stringBuffer.append(Self.sqlTypeStrings_t.MAX_BIG_INT_UNSIGNED_NOT_NULL)
        stringBuffer.append(Self.sqlStrings_t.PRIMARY_KEY)
        stringBuffer.append(quoteRequestData_l.ID)
        stringBuffer.append(Self.sqlStrings_t.END_)
        Return stringBuffer.toString()
    End Method
    

    Method createTable:String()
        Return Super.createTable(Self.createTableStatement())
    End Method
    

    Method dropTable:String()
        Local result:String = JR.newString(Super.dropTable())
        Return result
    End Method
    

    Method update(userName:String, updatedValues:HashMap)
        Super.updateWhere(UserData_S.jc().USERNAME, userName, updatedValues)
    End Method
End Type

Type QuoteRequestEntity_S
    Global jinst:QuoteRequestEntity_S

    Function jc:QuoteRequestEntity_S()
        If jinst = Null Then
            jinst = New QuoteRequestEntity_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlBasic LogUtil DbConnectionInfo LogConfigTypes LogConfigTypeFactory Exception

Type AbSqlTable Extends AbSqlBasic
    ' logUtil is the field of AbSqlBasic
    Field tableName_AbSqlTable:String
    Field METHOD_CREATED_TABLE_AbSqlTable:String
    Field METHOD_DROP_TABLE_AbSqlTable:String
    Field TABLE_CREATION_SUCCESS_AbSqlTable:String
    Field DROPPED_SUCCESS_AbSqlTable:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlTable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.METHOD_CREATED_TABLE_AbSqlTable = "createTable()"
        Self.METHOD_DROP_TABLE_AbSqlTable = "dropTable()"
        Self.TABLE_CREATION_SUCCESS_AbSqlTable = "Table Creation Successful: "
        Self.DROPPED_SUCCESS_AbSqlTable = " Dropped Successfully"
    End Method
    

    Method jinit_AbSqlTable:AbSqlTable(databaseConnectionInfoInterface:DbConnectionInfo)
        Self.jinit_AbSqlBasic(databaseConnectionInfoInterface)
        Self.jfields_AbSqlTable()
        Return Self
    End Method
    

    Method setTableName(tableName:String)
        Self.tableName_AbSqlTable = tableName
    End Method
    

    Method getTableName:String()
        Return Self.tableName_AbSqlTable
    End Method
    

    Method createTable:String(data:String)
        Try
            Self.executeSQLStatement(data)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(((Self.TABLE_CREATION_SUCCESS_AbSqlTable + Self.tableName_AbSqlTable) + " with statement: ") + data, Self, Self.METHOD_CREATED_TABLE_AbSqlTable)
            End If
            Return (Self.tableName_AbSqlTable + Self.sqlStrings_t.CREATE_RETURN)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put((("Table Creation Failed: " + Self.tableName_AbSqlTable) + " with statement: ") + data, Self, Self.METHOD_CREATED_TABLE_AbSqlTable, e)
            End If
            Return (("Failed to Create " + Self.tableName_AbSqlTable) + " table.")
        End Try
        Return ""
    End Method
    

    Method dropTable:String()
        Local sqlStatement:String = Self.sqlStrings_t.DROP_TABLE + Self.tableName_AbSqlTable
        Try
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_DROP_TABLE_AbSqlTable)
            End If
            Return (Self.tableName_AbSqlTable + Self.DROPPED_SUCCESS_AbSqlTable)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_DROP_TABLE_AbSqlTable, e)
            End If
            Return (("Failed to Drop " + Self.tableName_AbSqlTable) + " table.")
        End Try
        Return ""
    End Method
End Type

Type AbSqlTable_S
    Global jinst:AbSqlTable_S

    Function jc:AbSqlTable_S()
        If jinst = Null Then
            jinst = New AbSqlTable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


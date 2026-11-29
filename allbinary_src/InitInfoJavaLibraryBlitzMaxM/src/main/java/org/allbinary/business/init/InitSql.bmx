' Generated Code Do Not Modify
' package org.allbinary.business.init
' juses StringUtil CommonSeps SqlTypeStrings SqlStrings StdUtil DbConnectionInfo Connection CommonStrings StringMaker PreLogUtil LogConfigTypes LogConfigTypeFactory Exception HashMap Set ResultSet ResultSetMetaData BasicArrayList StringValidationUtil Statement SQLException DriverManager DatabaseConnectionInfoInterface

Type InitSql Extends JObject
    Field stringUtil_t:StringUtil
    Field commonSeps_t:CommonSeps
    Field sqlTypeStrings_t:SqlTypeStrings
    Field sqlStrings_t:SqlStrings
    Field stdUtil_t:StdUtil
    Field INSERT_f:String
    Field UPDATE:String
    Field databaseConnectionInfoInterface_InitSql:DbConnectionInfo
    Field userid_InitSql:String
    Field password_InitSql:String
    Field tableName_InitSql:String
    Field conn_InitSql:Connection
    Field useridAndPassword_InitSql:Int
    Field SUCCESS_SQL_STATEMENT:String
    Field FAILED_SQL_STATEMENT:String
    Field INIT_SQL_InitSql:String
    Field commonStrings_t:CommonStrings
    Field EQUAL_QUOTE_InitSql:String
    Field METHOD_GET_ROW_InitSql:String
    Field METHOD_UPDATE_WHERE_InitSql:String
    Field ROW_VALUE_LABEL_InitSql:String
    Field NO_RESULTS_IN_RESULT_SET_InitSql:String
    Field INSERT_END_InitSql:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitSql()
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.sqlTypeStrings_t = SqlTypeStrings_S.getInstance()
        Self.sqlStrings_t = SqlStrings_S.getInstance()
        Self.stdUtil_t = StdUtil_S.getInstance()
        Self.INSERT_f = "insert"
        Self.UPDATE = "update"
        Self.SUCCESS_SQL_STATEMENT = "Success~nSQL Statement: "
        Self.FAILED_SQL_STATEMENT = "Failed~nSQL Statement: "
        Self.INIT_SQL_InitSql = "InitSql"
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.EQUAL_QUOTE_InitSql = "=~q"
        Self.METHOD_GET_ROW_InitSql = "getRow()"
        Self.METHOD_UPDATE_WHERE_InitSql = "updateWhere()"
        Self.ROW_VALUE_LABEL_InitSql = "Row Value: "
        Self.NO_RESULTS_IN_RESULT_SET_InitSql = "No Results in ResultSet"
        Self.INSERT_END_InitSql = "')"
    End Method
    

    Method jinit_InitSql:InitSql(databaseConnectionInfoInterface_l:DbConnectionInfo)
        Self.jfields_InitSql()
        Self.setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface_l)
        Return Self
    End Method
    

    Method setTable(tableName:String)
        Self.tableName_InitSql = tableName
    End Method
    

    Method setDatabaseConnectionInfoInterface(databaseConnectionInfoInterface_l:DbConnectionInfo)
        Self.databaseConnectionInfoInterface_InitSql = databaseConnectionInfoInterface_l
    End Method
    

    Method createTable:Int(tableData:String)
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Creating Table: ")
            stringBuffer.append(tableData)
            PreLogUtil_S.put(stringBuffer.toString(), Self.INIT_SQL_InitSql, "createTable()")
            Self.executeSQLStatement(tableData)
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "createTable()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method dropTable:Int()
        Local sqlStatement:String = Self.sqlStrings_t.DROP_TABLE + Self.tableName_InitSql
        Try
            Self.executeSQLStatement(sqlStatement)
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "dropTables()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method getRow:HashMap(keysAndValues:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.tableName_InitSql)
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        Try
            Local result:HashMap = Null
            Local set_l:Set = keysAndValues.keySet()
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local key:String = String(keyArray[i])
                Local value:String = JR.newString(String(keysAndValues.get(key)))
                stringBuffer.append(key)
                stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                stringBuffer.append(Self.getValue(value))
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                If i < (size - 1) Then
                    stringBuffer.append(Self.sqlStrings_t.AND_)
                End If
                    i :+ 1
                Wend
            End If
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                PreLogUtil_S.put(Self.sqlStrings_t.SQL_STATEMENT_LABEL + sqlStatement, Self.INIT_SQL_InitSql, Self.METHOD_GET_ROW_InitSql)
            End If
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            #jl2
            While rset.next_()
                result = Self.stdUtil_t.createHashMap()
                Local columnCount:Int = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl3
                    While index <= columnCount
                    Local columnName:String = resultSetMetaData_l.getColumnName(index)
                    Local field_:String = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    PreLogUtil_S.put(Self.ROW_VALUE_LABEL_InitSql + result.toString(), Self.INIT_SQL_InitSql, Self.METHOD_GET_ROW_InitSql)
                End If
                Return result
            Wend
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.put(Self.NO_RESULTS_IN_RESULT_SET_InitSql, Self.INIT_SQL_InitSql, Self.METHOD_GET_ROW_InitSql)
            End If
            Return Null
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.FAILED_SQL_STATEMENT + JR.str(stringBuffer), Self.INIT_SQL_InitSql, Self.METHOD_GET_ROW_InitSql, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method updateWhere(key:String, value:String, updatedKeyValuePairs:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.UPDATE)
        stringBuffer.append(Self.tableName_InitSql)
        stringBuffer.append(Self.sqlStrings_t.SET)
        Try
            Local columnArray:Object[] = updatedKeyValuePairs.keySet().toArray()
            Local size:Int = columnArray.Length
            If 1 Then
                Local i:Int = 0
                #jl4
                While i < size
                Local columnName:String = columnArray[i].toString()
                stringBuffer.append(Self.commonSeps_t.SPACE)
                stringBuffer.append(columnName)
                stringBuffer.append(Self.EQUAL_QUOTE_InitSql)
                Local columnValue:String = String(updatedKeyValuePairs.get(columnName))
                If columnValue = Null Then
                    columnValue = Self.stringUtil_t.EMPTY_STRING
                Else
                End If
                stringBuffer.append(Self.getValue(columnValue))
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                If i < (size - 1) Then
                    stringBuffer.append(Self.commonSeps_t.COMMA)
                End If
                    i :+ 1
                Wend
            End If
            stringBuffer.append(Self.sqlStrings_t.WHERE_)
            stringBuffer.append(key)
            stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
            stringBuffer.append(Self.getValue(value))
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            Local sqlStatement:String = stringBuffer.toString()
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                PreLogUtil_S.put(Self.SUCCESS_SQL_STATEMENT + sqlStatement, Self.INIT_SQL_InitSql, Self.METHOD_UPDATE_WHERE_InitSql)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.FAILED_SQL_STATEMENT + JR.str(stringBuffer), Self.INIT_SQL_InitSql, Self.METHOD_UPDATE_WHERE_InitSql, e)
            End If
        End Try
    End Method
    

    Method insert(values:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.INSERT_INTO)
        stringBuffer.append(Self.tableName_InitSql)
        stringBuffer.append(Self.sqlStrings_t.VALUES)
        Try
            Local size:Int = values.size()
            If 1 Then
                Local i:Int = 0
                #jl5
                While i < (size - 1)
                Local value:String = Self.getValue(String(values.get(i)))
                stringBuffer.append(value)
                stringBuffer.append(Self.sqlStrings_t.SINGLE_QUOTE_COMMA_SEP)
                    i :+ 1
                Wend
            End If
            Local value:String = Self.getValue(String(values.get(values.size() - 1)))
            stringBuffer.append(value)
            stringBuffer.append(Self.INSERT_END_InitSql)
            Local sqlStatement:String = stringBuffer.toString()
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                PreLogUtil_S.put(Self.SUCCESS_SQL_STATEMENT + sqlStatement, Self.INIT_SQL_InitSql, Self.INSERT_f)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.FAILED_SQL_STATEMENT + stringBuffer.toString(), Self.INIT_SQL_InitSql, Self.INSERT_f, e)
            End If
        End Try
    End Method
    

    Method getValue:String(value:String)
        If StringValidationUtil_S.getInstance().isEmpty(value) Then
            Return Self.stringUtil_t.EMPTY_STRING
        Else
            Return value
        End If
        Return ""
    End Method
    

    Method executeSQLStatement:ResultSet(statement_l:String)
        Try
            If Self.conn_InitSql = Null Then
                Self.initialize()
            End If
            Local stmt:Statement = Self.conn_InitSql.createStatement()
            stmt.execute(statement_l)
            Local rset:ResultSet = stmt.getResultSet()
            stmt.close()
            Return rset
        Catch e:SQLException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "executeSQLStatement()", e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "executeSQLStatement()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method createConnection()
        Try
            If Self.useridAndPassword_InitSql = True Then
                Self.conn_InitSql = DriverManager_S.getConnection(Self.databaseConnectionInfoInterface_InitSql.getUrl(), Self.userid_InitSql, Self.password_InitSql)
            Else
                Self.conn_InitSql = DriverManager_S.getConnection(Self.databaseConnectionInfoInterface_InitSql.getUrl())
            End If
        Catch se:SQLException
            PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "createConnection()", se)
            Throw se
        End Try
    End Method
    

    Method initialize()
        Try
            Try
                Local jdbcDriver:String = Self.databaseConnectionInfoInterface_InitSql.getJdbcDriver()
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Loading DbConnnectionInfo: ").append(JR.className(Self.databaseConnectionInfoInterface_InitSql)).append(" Driver: ").append(jdbcDriver).toString(), Self.INIT_SQL_InitSql, "initialize()")
                String_S.forName(jdbcDriver).newInstance()
            Catch e:Exception
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                    PreLogUtil_S.putOE("LoadDriver Failed: " + Self.databaseConnectionInfoInterface_InitSql.getJdbcDriver(), Self.INIT_SQL_InitSql, "initialize()", e)
                End If
                Throw e
            End Try
            If (Self.userid_InitSql = Null) And (Self.password_InitSql = Null) Then
                Self.useridAndPassword_InitSql = True
            End If
            Self.createConnection()
        Catch se:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                PreLogUtil_S.putOE(Self.commonStrings_t.EXCEPTION, Self.INIT_SQL_InitSql, "initialize()", se)
            End If
            Throw se
        End Try
    End Method
    

    Method getDatabaseConnectionInfoInterface:DatabaseConnectionInfoInterface()
        Return Self.databaseConnectionInfoInterface_InitSql
    End Method
End Type

Type InitSql_S
    Global jinst:InitSql_S

    Function jc:InitSql_S()
        If jinst = Null Then
            jinst = New InitSql_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


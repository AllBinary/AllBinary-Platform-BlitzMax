' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlColumn LogUtil DbConnectionInfo StringValidationUtil StringMaker Replace LogConfigTypes LogConfigTypeFactory Exception HashMap Set BasicArrayList ResultSet ResultSetMetaData StringUtil BasicArrayListD

Type AbSqlRow Extends AbSqlColumn
    ' logUtil is the field of AbSqlColumn
    Field EQUAL_QUOTE_AbSqlRow:String
    Field ESCAPE_QUOTES_AbSqlRow:String
    Field GET_ROW_AbSqlRow:String
    Field METHOD_GET_ROW_AbSqlRow:String
    Field METHOD_GET_ROWS_AbSqlRow:String
    Field METHOD_GET_ALL_ROWS_AbSqlRow:String
    Field METHOD_UPDATE_WHERE_AbSqlRow:String
    Field METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow:String
    Field METHOD_DELETE_WHERE_AbSqlRow:String
    Field ROW_VALUE_LABEL_AbSqlRow:String
    Field ROW_VALUES_LABEL_AbSqlRow:String
    Field NO_RESULTS_IN_RESULT_SET_AbSqlRow:String
    Field COLUMN_NAME_LABEL_AbSqlRow:String
    Field INSERT_END_AbSqlRow:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlRow()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.EQUAL_QUOTE_AbSqlRow = "=~q"
        Self.ESCAPE_QUOTES_AbSqlRow = "\~q"
        Self.GET_ROW_AbSqlRow = "Row Value: "
        Self.METHOD_GET_ROW_AbSqlRow = "getRow()"
        Self.METHOD_GET_ROWS_AbSqlRow = "getRows()"
        Self.METHOD_GET_ALL_ROWS_AbSqlRow = "getAllRows()"
        Self.METHOD_UPDATE_WHERE_AbSqlRow = "updateWhere()"
        Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow = "getRowsWhereBetween()"
        Self.METHOD_DELETE_WHERE_AbSqlRow = "deleteWhere()"
        Self.ROW_VALUE_LABEL_AbSqlRow = "Row Value: "
        Self.ROW_VALUES_LABEL_AbSqlRow = "Row Values: "
        Self.NO_RESULTS_IN_RESULT_SET_AbSqlRow = "No Results in ResultSet"
        Self.COLUMN_NAME_LABEL_AbSqlRow = "columnName: "
        Self.INSERT_END_AbSqlRow = "')"
    End Method
    

    Method jinit_AbSqlRow:AbSqlRow(databaseConnectionInfoInterface:DbConnectionInfo)
        Self.jinit_AbSqlColumn(databaseConnectionInfoInterface)
        Self.jfields_AbSqlRow()
        Return Self
    End Method
    

    Method getValue:String(value:String)
        If StringValidationUtil_S.getInstance().isEmpty(value) Then
            Return Self.stringUtil_t.EMPTY_STRING
        Else
            Return value
        End If
        Return ""
    End Method
    

    Method updateWhere(key:String, value:String, updatedKeyValuePairs:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.UPDATE)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.SET)
        Try
            Local keyArray:Object[] = updatedKeyValuePairs.keySet().toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local columnName:String = keyArray[i].toString()
                stringBuffer.append(Self.commonSeps_t.SPACE)
                stringBuffer.append(columnName)
                stringBuffer.append(Self.EQUAL_QUOTE_AbSqlRow)
                Local columnValue:String = String(updatedKeyValuePairs.get(columnName))
                If columnValue = Null Then
                    columnValue = Self.stringUtil_t.EMPTY_STRING
                Else
                    columnValue = New Replace.jinit_Replace(Self.sqlStrings_t.CLOSE_QUOTE, Self.ESCAPE_QUOTES_AbSqlRow).all(columnValue)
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
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_UPDATE_WHERE_AbSqlRow)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_UPDATE_WHERE_AbSqlRow, e)
            End If
        End Try
    End Method
    

    Method updateWhere(whereKeyValuePairs:HashMap, updatedKeyValuePairs:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.UPDATE)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.SET)
        Try
            Local keyArray:Object[] = updatedKeyValuePairs.keySet().toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local i:Int = 0
                #jl2
                While i < size
                Local columnName:String = keyArray[i].toString()
                stringBuffer.append(Self.commonSeps_t.SPACE)
                stringBuffer.append(columnName)
                stringBuffer.append(Self.EQUAL_QUOTE_AbSqlRow)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.COLUMN_NAME_LABEL_AbSqlRow + columnName, Self, Self.METHOD_UPDATE_WHERE_AbSqlRow)
                End If
                Local columnValue:String = String(updatedKeyValuePairs.get(columnName))
                If columnValue = Null Then
                    columnValue = Self.stringUtil_t.EMPTY_STRING
                Else
                    columnValue = New Replace.jinit_Replace(Self.sqlStrings_t.CLOSE_QUOTE, Self.ESCAPE_QUOTES_AbSqlRow).all(columnValue)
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
            Local set_l:Set = whereKeyValuePairs.keySet()
            Local keyArray2:Object[] = set_l.toArray()
            Local size2:Int = keyArray2.Length
            If 1 Then
                Local i:Int = 0
                #jl3
                While i < size2
                Local key:String = String(keyArray2[i])
                Local value:String = String(whereKeyValuePairs.get(key))
                If 1 Then
                    stringBuffer.append(key)
                    stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                    stringBuffer.append(Self.getValue(value))
                    stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                    If i < (size2 - 1) Then
                        stringBuffer.append(Self.sqlStrings_t.AND_)
                    End If
                End If
                    i :+ 1
                Wend
            End If
            Local sqlStatement:String = stringBuffer.toString()
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_UPDATE_WHERE_AbSqlRow)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_UPDATE_WHERE_AbSqlRow, e)
            End If
            Throw e
        End Try
    End Method
    

    Method deleteWhere(key:String, value:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.DELETE_)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        stringBuffer.append(key)
        stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
        Try
            Local sqlStatement:String = stringBuffer.toString()
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_DELETE_WHERE_AbSqlRow)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + stringBuffer.toString(), Self, Self.METHOD_DELETE_WHERE_AbSqlRow, e)
            End If
        End Try
    End Method
    

    Method deleteWhere(keysAndValues:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.DELETE_)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        Try
            Local set_l:Set = keysAndValues.keySet()
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local i:Int = 0
                #jl4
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
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_DELETE_WHERE_AbSqlRow)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + stringBuffer.toString(), Self, Self.METHOD_DELETE_WHERE_AbSqlRow, e)
            End If
        End Try
    End Method
    

    Method insert(values:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.INSERT_INTO)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.VALUES)
        Try
            If 1 Then
                Local i:Int = 0
                #jl5
                While i < (values.size() - 1)
                Local value:String = Self.getValue(String(values.get(i)))
                value = New Replace.jinit_Replace(Self.sqlStrings_t.ESCAPE, Self.sqlStrings_t.DOUBLE_ESCAPE).all(value)
                stringBuffer.append(value)
                stringBuffer.append(Self.sqlStrings_t.SINGLE_QUOTE_COMMA_SEP)
                    i :+ 1
                Wend
            End If
            Local value:String = Self.getValue(String(values.get(values.size() - 1)))
            value = New Replace.jinit_Replace(Self.sqlStrings_t.ESCAPE, Self.sqlStrings_t.DOUBLE_ESCAPE).all(value)
            stringBuffer.append(value)
            stringBuffer.append(Self.INSERT_END_AbSqlRow)
            Local sqlStatement:String = stringBuffer.toString()
            Self.executeSQLStatement(sqlStatement)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(JR.str(Self.SUCCESS_SQL_STATEMENT) + sqlStatement, Self, Self.INSERT)
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + stringBuffer.toString(), Self, Self.INSERT, e)
            End If
        End Try
    End Method
    

    Method getRow:HashMap(keysAndValues:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        Try
            Local result:HashMap = Null
            Local set_l:Set = keysAndValues.keySet()
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local index:Int = 0
                #jl6
                While index < size
                Local key:String = String(keyArray[index])
                Local value:String = JR.newString(String(keysAndValues.get(key)))
                stringBuffer.append(key)
                stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                stringBuffer.append(Self.getValue(value))
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                If index < (size - 1) Then
                    stringBuffer.append(Self.sqlStrings_t.AND_)
                End If
                    index :+ 1
                Wend
            End If
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.sqlStrings_t.SQL_STATEMENT_LABEL + sqlStatement, Self, Self.METHOD_GET_ROW_AbSqlRow)
            End If
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            #jl7
            While rset.next_()
                result = Self.stdUtil_t.createHashMap()
                Local columnCount:Int = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl8
                    While index <= columnCount
                    Local columnName:String = resultSetMetaData_l.getColumnName(index)
                    Local field_:String = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.ROW_VALUE_LABEL_AbSqlRow + result.toString(), Self, Self.METHOD_GET_ROW_AbSqlRow)
                End If
                Return result
            Wend
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.putF(Self.NO_RESULTS_IN_RESULT_SET_AbSqlRow, Self, Self.METHOD_GET_ROW_AbSqlRow)
            End If
            Return Null
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_GET_ROW_AbSqlRow, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRows:BasicArrayList(keysAndValues:HashMap)
        Return Self.getRows(keysAndValues, StringUtil_S.getInstance().EMPTY_STRING)
    End Method
    

    Method getRows:BasicArrayList(keysAndValues:HashMap, more:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        Try
            Local rows:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local set_l:Set = keysAndValues.keySet()
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local index:Int = 0
                #jl9
                While index < size
                Local key:String = String(keyArray[index])
                Local value:String = JR.newString(String(keysAndValues.get(key)))
                stringBuffer.append(key)
                stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                stringBuffer.append(Self.getValue(value))
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                If index < (size - 1) Then
                    stringBuffer.append(Self.sqlStrings_t.AND_)
                End If
                    index :+ 1
                Wend
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.sqlStrings_t.SQL_STATEMENT_LABEL + JR.str(stringBuffer), Self, Self.METHOD_GET_ROWS_AbSqlRow)
            End If
            stringBuffer.append(more)
            Local sqlStatement:String = stringBuffer.toString()
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            #jl10
            While rset.next_()
                Local result:HashMap = Self.stdUtil_t.createHashMap()
                Local columnCount:Int = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl11
                    While index <= columnCount
                    Local columnName:String = resultSetMetaData_l.getColumnName(index)
                    Local field_:String = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                Local resultAsString:String = result.toString()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.GET_ROW_AbSqlRow + resultAsString, Self, Self.METHOD_GET_ROWS_AbSqlRow)
                End If
                rows.add(result)
            Wend
            Return rows
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_GET_ROWS_AbSqlRow, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getAllRows:BasicArrayList()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.getTableName())
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.sqlStrings_t.SQL_STATEMENT_LABEL + JR.str(stringBuffer), Self, Self.METHOD_GET_ALL_ROWS_AbSqlRow)
            End If
            Local rows:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            Local sqlStatement:String = stringBuffer.toString()
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            #jl12
            While rset.next_()
                Local result:HashMap = Self.stdUtil_t.createHashMap()
                Local columnCount:Int = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl13
                    While index <= columnCount
                    Local columnName:String = resultSetMetaData_l.getColumnName(index)
                    Local field_:String = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.ROW_VALUES_LABEL_AbSqlRow + result.toString(), Self, Self.METHOD_GET_ALL_ROWS_AbSqlRow)
                End If
                rows.add(result)
            Wend
            Return rows
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_GET_ALL_ROWS_AbSqlRow, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRowsWhereBetween:BasicArrayList(whereKeyValuePairs:HashMap, betweenColumn:String, smallest:String, largest:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.getTableName())
        Try
            Local rows:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            stringBuffer.append(Self.sqlStrings_t.WHERE_)
            Local set_l:Set = whereKeyValuePairs.keySet()
            Local key:String = ""
            Local value:String = ""
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            If 1 Then
                Local index:Int = 0
                #jl14
                While index < size
                key = String(keyArray[index])
                value = String(whereKeyValuePairs.get(key))
                stringBuffer.append(key)
                stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                stringBuffer.append(Self.getValue(value))
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                stringBuffer.append(Self.sqlStrings_t.AND_)
                    index :+ 1
                Wend
            End If
            stringBuffer.append(betweenColumn)
            stringBuffer.append(Self.sqlStrings_t.MORE_THAN_QUOTE)
            stringBuffer.append(smallest)
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            stringBuffer.append(Self.sqlStrings_t.AND_)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(Self.sqlStrings_t.LESS_THAN_QUOTE)
            stringBuffer.append(largest)
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.sqlStrings_t.SQL_STATEMENT_LABEL + sqlStatement, Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow)
            End If
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            Local result:HashMap
            Local columnNames:BasicArrayList
            Local columnCount:Int = 0
            Local columnName:String = ""
            Local field_:String = ""
            #jl15
            While rset.next_()
                result = Self.stdUtil_t.createHashMap()
                columnNames = New BasicArrayListD.jinit_BasicArrayListD()
                columnCount = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl16
                    While index <= columnCount
                    columnName = resultSetMetaData_l.getColumnName(index)
                    field_ = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.ROW_VALUE_LABEL_AbSqlRow + result.toString(), Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow)
                End If
                rows.add(result)
            Wend
            Return rows
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getRowsWhereBetween:BasicArrayList(betweenColumn:String, smallest:String, largest:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_ALL_FROM)
        stringBuffer.append(Self.getTableName())
        Try
            Local rows:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            stringBuffer.append(Self.sqlStrings_t.WHERE_)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(Self.sqlStrings_t.MORE_THAN_QUOTE)
            stringBuffer.append(smallest)
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            stringBuffer.append(Self.sqlStrings_t.AND_)
            stringBuffer.append(betweenColumn)
            stringBuffer.append(Self.sqlStrings_t.LESS_THAN_QUOTE)
            stringBuffer.append(largest)
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.sqlStrings_t.SQL_STATEMENT_LABEL + sqlStatement, Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow)
            End If
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local resultSetMetaData_l:ResultSetMetaData = rset.getMetaData()
            Local columnName:String = ""
            Local field_:String = ""
            Local result:HashMap
            Local columnNames:BasicArrayList
            Local columnCount:Int = 0
            #jl17
            While rset.next_()
                result = Self.stdUtil_t.createHashMap()
                columnNames = New BasicArrayListD.jinit_BasicArrayListD()
                columnCount = resultSetMetaData_l.getColumnCount()
                If 1 Then
                    Local index:Int = 1
                    #jl18
                    While index <= columnCount
                    columnName = resultSetMetaData_l.getColumnName(index)
                    field_ = rset.getString(columnName)
                    result.put(columnName, field_)
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.ROW_VALUE_LABEL_AbSqlRow + result.toString(), Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow)
                End If
                rows.add(result)
            Wend
            Return rows
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.FAILED_SQL_STATEMENT + stringBuffer, Self, Self.METHOD_GET_ROWS_WHERE_BETWEEN_AbSqlRow, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type AbSqlRow_S
    Global jinst:AbSqlRow_S

    Function jc:AbSqlRow_S()
        If jinst = Null Then
            jinst = New AbSqlRow_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


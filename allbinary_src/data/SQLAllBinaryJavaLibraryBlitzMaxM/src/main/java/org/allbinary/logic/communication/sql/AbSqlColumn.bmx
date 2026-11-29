' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlTable LogUtil DbConnectionInfo StringMaker ResultSet JInteger LogConfigTypes LogConfigTypeFactory Exception BasicArrayListD BasicArrayList

Type AbSqlColumn Extends AbSqlTable
    ' logUtil is the field of AbSqlTable
    Field LARGEST_INT_VALUE_IN_COLUMN_AbSqlColumn:String
    Field METHOD_GET_LARGETS_INTEGER_IN_COLUMN_AbSqlColumn:String
    Field METHOD_GET_COLUMN_AbSqlColumn:String
    Field METHOD_GET_COLUMN_WHERE_AbSqlColumn:String
    Field INVALID_RESULT_AbSqlColumn:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlColumn()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.LARGEST_INT_VALUE_IN_COLUMN_AbSqlColumn = "~nLargest Int Value in column: "
        Self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN_AbSqlColumn = "getLargestIntegerInColumn"
        Self.METHOD_GET_COLUMN_AbSqlColumn = "getColumn"
        Self.METHOD_GET_COLUMN_WHERE_AbSqlColumn = "getColumnWhere"
        Self.INVALID_RESULT_AbSqlColumn = "-1"
    End Method
    

    Method jinit_AbSqlColumn:AbSqlColumn(databaseConnectionInfoInterface:DbConnectionInfo)
        Self.jinit_AbSqlTable(databaseConnectionInfoInterface)
        Self.jfields_AbSqlColumn()
        Return Self
    End Method
    

    Method getLargestIntegerInColumnWhere:String(columnName:String, key:String, value:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        stringBuffer.append(columnName)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        stringBuffer.append(key)
        stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
        Local sqlStatement:String = stringBuffer.toString()
        Try
            Local largest:Int = 0
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            #jl1
            While rset.next_()
                Local intValue:Int = rset.getInt(columnName)
                If intValue > largest Then
                    largest = intValue
                End If
            Wend
            Local largestAsString:String = New JInteger.jinit_JInteger(largest).toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.sqlStrings_t.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(Self.LARGEST_INT_VALUE_IN_COLUMN_AbSqlColumn)
                stringBuffer.append(largestAsString)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN_AbSqlColumn)
            End If
            Return largestAsString
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_GET_LARGETS_INTEGER_IN_COLUMN_AbSqlColumn, e)
            End If
            Return Self.INVALID_RESULT_AbSqlColumn
        End Try
        Return ""
    End Method
    

    Method getColumn:BasicArrayList(columnName:String)
        Local column:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        stringBuffer.append(columnName)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        Local sqlStatement:String = stringBuffer.toString()
        Try
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            #jl2
            While rset.next_()
                Local field_:String = rset.getObject(columnName).toString()
                column.add(field_)
            Wend
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.sqlStrings_t.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(Self.sqlStrings_t.COLUMN_VALUE)
                stringBuffer.append(column.toString())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_COLUMN_AbSqlColumn)
            End If
            Return column
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_GET_COLUMN_AbSqlColumn, e)
            End If
            Return column
        End Try
        Return Null
    End Method
    

    Method getColumnWhere:BasicArrayList(columnName:String, key:String, value:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        stringBuffer.append(columnName)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        stringBuffer.append(key)
        stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
        Local sqlStatement:String = stringBuffer.toString()
        Local column:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local rset:ResultSet
        Local field_:String = ""
        Try
            rset = Self.executeSQLStatement(sqlStatement)
            #jl3
            While rset.next_()
                field_ = rset.getObject(columnName).toString()
                column.add(field_)
            Wend
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.sqlStrings_t.SQL_STATEMENT_LABEL)
                stringBuffer.append(sqlStatement)
                stringBuffer.append(Self.sqlStrings_t.COLUMN_VALUE)
                stringBuffer.append(column.toString())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_COLUMN_WHERE_AbSqlColumn)
            End If
            Return column
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_GET_COLUMN_WHERE_AbSqlColumn, e)
            End If
            Return column
        End Try
        Return Null
    End Method
End Type

Type AbSqlColumn_S
    Global jinst:AbSqlColumn_S

    Function jc:AbSqlColumn_S()
        If jinst = Null Then
            jinst = New AbSqlColumn_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


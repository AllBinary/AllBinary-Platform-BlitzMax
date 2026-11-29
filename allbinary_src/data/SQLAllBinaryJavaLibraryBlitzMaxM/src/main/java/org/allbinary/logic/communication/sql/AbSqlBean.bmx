' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses AbSqlRow LogUtil DbConnectionInfo StringMaker ResultSet LogConfigTypes LogConfigTypeFactory Exception Set HashMap GLOBALS2

Type AbSqlBean Extends AbSqlRow
    ' logUtil is the field of AbSqlRow
    Field METHOD_GET_FIELD_AbSqlBean:String
    Field METHOD_IS_SUBSET_OF_ENTRY_AbSqlBean:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlBean()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.METHOD_GET_FIELD_AbSqlBean = "getField"
        Self.METHOD_IS_SUBSET_OF_ENTRY_AbSqlBean = "isSubsetOfEntry"
    End Method
    

    Method jinit_AbSqlBean:AbSqlBean(databaseConnectionInfoInterface:DbConnectionInfo)
        Self.jinit_AbSqlRow(databaseConnectionInfoInterface)
        Self.jfields_AbSqlBean()
        Return Self
    End Method
    

    Method getField:String(key:String, value:String, requestedField:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        stringBuffer.append(requestedField)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        stringBuffer.append(key)
        stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
        stringBuffer.append(value)
        stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
        Local sqlStatement:String = stringBuffer.toString()
        Try
            Local field_:String = Self.stringUtil_t.EMPTY_STRING
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            #jl1
            While rset.next_()
                field_ = rset.getString(requestedField)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append(Self.sqlStrings_t.SQL_STATEMENT_LABEL)
                    stringBuffer.append(sqlStatement)
                    stringBuffer.append(Self.sqlStrings_t.FIELD_VALUE)
                    stringBuffer.append(field_)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_FIELD_AbSqlBean)
                End If
                Return field_
            Wend
            Return ""
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_GET_FIELD_AbSqlBean, e)
            End If
            Return (JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement)
        End Try
        Return ""
    End Method
    

    Method getField:String(keysAndValues:HashMap, requestedField:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        stringBuffer.append(requestedField)
        stringBuffer.append(Self.sqlStrings_t.FROM)
        stringBuffer.append(Self.getTableName())
        stringBuffer.append(Self.sqlStrings_t.WHERE_)
        Try
            Local field_:String = Self.stringUtil_t.EMPTY_STRING
            Local set_l:Set = keysAndValues.keySet()
            Local keyArray:Object[] = set_l.toArray()
            Local size:Int = keyArray.Length
            Local key:String = ""
            Local value:String = ""
            If 1 Then
                Local i:Int = 0
                #jl2
                While i < size
                key = String(keyArray[i])
                value = JR.newString(String(keysAndValues.get(key)))
                stringBuffer.append(key)
                stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
                stringBuffer.append(value)
                stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
                If i < (size - 1) Then
                    stringBuffer.append(Self.sqlStrings_t.AND_)
                End If
                    i :+ 1
                Wend
            End If
            Local sqlStatement:String = stringBuffer.toString()
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            #jl3
            While rset.next_()
                field_ = rset.getString(requestedField)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    stringBuffer.delete_(0, stringBuffer.length())
                    stringBuffer.append(Self.sqlStrings_t.SQL_STATEMENT_LABEL)
                    stringBuffer.append(sqlStatement)
                    stringBuffer.append(Self.sqlStrings_t.FIELD_VALUE)
                    stringBuffer.append(field_)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_GET_FIELD_AbSqlBean)
                End If
                Return field_
            Wend
            Return ""
        Catch e:Exception
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_GET_FIELD_AbSqlBean, e)
            End If
            Return (JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement)
        End Try
        Return ""
    End Method
    

    Method isSubsetOfEntry:String(key:String, value:String, columnsAndValues:HashMap)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.sqlStrings_t.SELECT_)
        Try
            Local keyArray:Object[] = columnsAndValues.keySet().toArray()
            Local size:Int = keyArray.Length
            stringBuffer.append(Self.commonSeps_t.SPACE)
            stringBuffer.append(key)
            If 1 Then
                Local i:Int = 0
                #jl4
                While i < size
                stringBuffer.append(Self.commonSeps_t.SPACE)
                stringBuffer.append(keyArray[i].toString())
                    i :+ 1
                Wend
            End If
            stringBuffer.append(Self.sqlStrings_t.FROM)
            stringBuffer.append(Self.getTableName())
            stringBuffer.append(Self.sqlStrings_t.WHERE_)
            stringBuffer.append(key)
            stringBuffer.append(Self.sqlStrings_t.EQUAL_QUOTE)
            stringBuffer.append(value)
            stringBuffer.append(Self.sqlStrings_t.CLOSE_QUOTE)
            Local sqlStatement:String = stringBuffer.toString()
            Local rset:ResultSet = Self.executeSQLStatement(sqlStatement)
            Local columnName:String = ""
            Local field_:String = ""
            #jl5
            While rset.next_()
                Local keyArray2:Object[] = columnsAndValues.keySet().toArray()
                Local size2:Int = keyArray2.Length
                If 1 Then
                    Local i:Int = 0
                    #jl6
                    While i < size2
                    columnName = keyArray2[i].toString()
                    field_ = rset.getObject(columnName).toString()
                    If (field_).Compare(String(columnsAndValues.get(columnName))) <> 0 Then
                        Return GLOBALS2_S.jc().NOTASUBSET
                    End If
                        i :+ 1
                    Wend
                End If
            Wend
            If rset.getRow() <> 1 Then
                Return GLOBALS2_S.jc().NOTASUBSET
            Else
                Return GLOBALS2_S.jc().ISASUBSET
            End If
        Catch e:Exception
            Local sqlStatement:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement, Self, Self.METHOD_IS_SUBSET_OF_ENTRY_AbSqlBean, e)
            End If
            Return (JR.str(Self.FAILED_SQL_STATEMENT) + sqlStatement)
        End Try
        Return ""
    End Method
End Type

Type AbSqlBean_S
    Global jinst:AbSqlBean_S

    Function jc:AbSqlBean_S()
        If jinst = Null Then
            jinst = New AbSqlBean_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


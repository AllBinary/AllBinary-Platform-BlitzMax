' Generated Code Do Not Modify
' package org.allbinary.logic.communication.sql
' juses LogUtil StringUtil CommonStrings CommonSeps SqlStrings LogConfigTypes LogConfigTypeFactory AbPath AbFile AbFileOutputStream OutputStream Exception Calendar JLong StringMaker AbPathData Directory FileUtil URLGLOBALS PATH_GLOBALS ResultSet ResultSetMetaData StringBuilder StreamUtil AbSqlTable BufferedLineReader Portion

Type AbSqlTableUtil Extends JObject
    Field logUtil_t:LogUtil
    Field EXTENSION_AbSqlTableUtil:String
    Field END__AbSqlTableUtil:String
    Field SAVING_BACKUP_PATH_AbSqlTableUtil:String
    Field FILE_LABEL_AbSqlTableUtil:String
    Field METHOD_RESTORE_TABLE_AbSqlTableUtil:String
    Field METHOD_BACKUP_TABLE_AbSqlTableUtil:String
    Field METHOD_BACKUP_FILE_AbSqlTableUtil:String
    Field METHOD_GET_OUTPUT_STREAM_AbSqlTableUtil:String
    Field TABLE_CREATION_SUCCESS_AbSqlTableUtil:String
    Field DROPPED_SUCCESS_AbSqlTableUtil:String
    Field SAVING_AbSqlTableUtil:String
    Field APPENDING_AbSqlTableUtil:String
    Field TABLE_LABEL_AbSqlTableUtil:String
    Field BACKUP_SUCCESS_AbSqlTableUtil:String
    Field ERROR_CREATING_AbSqlTableUtil:String
    Field TOTAL_LABEL_AbSqlTableUtil:String
    Field SECTION_LABEL_AbSqlTableUtil:String
    Field DASH_AbSqlTableUtil:String
    Field PORTION_RESTORED_AbSqlTableUtil:String
    Field specialCharArray_AbSqlTableUtil:Int[]
    Field NEW_LINE_AbSqlTableUtil:String
    Field stringUtil_t:StringUtil
    Field commonStrings_t:CommonStrings
    Field commonSeps_t:CommonSeps
    Field sqlStrings_t:SqlStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbSqlTableUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.EXTENSION_AbSqlTableUtil = ".adb"
        Self.END__AbSqlTableUtil = "')~n"
        Self.SAVING_BACKUP_PATH_AbSqlTableUtil = "Saving Backup: Path: "
        Self.FILE_LABEL_AbSqlTableUtil = " File: "
        Self.METHOD_RESTORE_TABLE_AbSqlTableUtil = "restoreTable()"
        Self.METHOD_BACKUP_TABLE_AbSqlTableUtil = "backupTable()"
        Self.METHOD_BACKUP_FILE_AbSqlTableUtil = "backupFile()"
        Self.METHOD_GET_OUTPUT_STREAM_AbSqlTableUtil = "getOutputStream()"
        Self.TABLE_CREATION_SUCCESS_AbSqlTableUtil = "Table Creation Successful: "
        Self.DROPPED_SUCCESS_AbSqlTableUtil = " Dropped Successfully"
        Self.SAVING_AbSqlTableUtil = "Saving: "
        Self.APPENDING_AbSqlTableUtil = "Appending: "
        Self.TABLE_LABEL_AbSqlTableUtil = "Table: "
        Self.BACKUP_SUCCESS_AbSqlTableUtil = " Backup Success"
        Self.ERROR_CREATING_AbSqlTableUtil = "Error Creating: "
        Self.TOTAL_LABEL_AbSqlTableUtil = " Total: "
        Self.SECTION_LABEL_AbSqlTableUtil = " Section: "
        Self.DASH_AbSqlTableUtil = " - "
        Self.PORTION_RESTORED_AbSqlTableUtil = " Portion Restored"
        Self.specialCharArray_AbSqlTableUtil = [Int(10), Int(12), Int(13)]
        Self.NEW_LINE_AbSqlTableUtil = "\n"
        Self.stringUtil_t = StringUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.sqlStrings_t = SqlStrings_S.getInstance()
    End Method

    Method jinit_AbSqlTableUtil:AbSqlTableUtil()
        Self.jfields_AbSqlTableUtil()
        Return Self
    End Method
    

    Method getOutputStream:OutputStream(backupPath:String, tableName:String)
        Try
            Local fileName:String = tableName + Self.EXTENSION_AbSqlTableUtil
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(Self.SAVING_AbSqlTableUtil + tableName, Self, Self.METHOD_GET_OUTPUT_STREAM_AbSqlTableUtil)
            End If
            Local backupFilePath:AbPath = New AbPath.jinit_AbPath(backupPath, fileName)
            Local backupFile:AbFile = AbFile_S.createAbFile(backupFilePath)
            If backupFile.exists() Then
                Self.backupFile(backupFilePath, backupPath, tableName)
                backupFile.delete_()
            End If
            backupFile.createNewFile()
            Local outputStream_l:OutputStream = New AbFileOutputStream.jinit_AbFileOutputStream(backupFile)
            Return outputStream_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put("Create File", Self, Self.METHOD_GET_OUTPUT_STREAM_AbSqlTableUtil, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method backupFile:Int(path:AbPath, backupPath:String, tableName:String)
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local timeLong:JLong = New JLong.jinit_JLong(calendar_l.getTimeInMillis())
            Local time:String = timeLong.toString()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local fileName:String = tableName + Self.EXTENSION_AbSqlTableUtil
            stringBuffer.append(backupPath)
            stringBuffer.append(AbPathData_S.getInstance().SEPARATOR)
            stringBuffer.append(time)
            Local backupAbPath:AbPath = New AbPath.jinit_AbPath(stringBuffer.toString())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(Self.SAVING_BACKUP_PATH_AbSqlTableUtil)
                stringBuffer.append(backupAbPath.toFileSystemString())
                stringBuffer.append(Self.FILE_LABEL_AbSqlTableUtil)
                stringBuffer.append(fileName)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_BACKUP_FILE_AbSqlTableUtil)
            End If
            Directory_S.create(backupAbPath)
            Local backupFileBak:AbFile = AbFile_S.createAbFile(backupAbPath.toFileSystemString())
            backupFileBak.createNewFile()
            FileUtil_S.getInstance().copy(path, backupAbPath)
            Return True
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.METHOD_BACKUP_FILE_AbSqlTableUtil, e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method convertNewLines:String(value:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local index:Int = 0
        Local lastIndex:Int = 0
        #jl1
        While index < (value).Length
            index = JR.indexOf(value, Chr(Self.specialCharArray_AbSqlTableUtil[0]), lastIndex)
            If index <> -1 Then
                Local nextLine:String = (value)[lastIndex..index - 1]
                stringBuffer.append(nextLine)
                stringBuffer.append(Self.NEW_LINE_AbSqlTableUtil)
                lastIndex = index + 1
            Else
                Exit jl1
            End If
        Wend
        If lastIndex < (value).Length Then
            stringBuffer.append((value)[lastIndex..(value).Length])
        End If
        Return stringBuffer.toString()
    End Method
    

    Method backupTable:String(abSqlTable_l:AbSqlTable)
        Local tableName:String = abSqlTable_l.getTableName()
        Try
            Local count:Int = 0
            Local sqlStatement:String = Self.sqlStrings_t.SELECT_ALL_FROM + tableName
            Local path:String = URLGLOBALS_S.getMainPath() + PATH_GLOBALS_S.getInstance().BACKUP_PATH
            If (Not Directory_S.create(New AbPath.jinit_AbPath(path))) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.ERROR_CREATING_AbSqlTableUtil + path, Self, Self.METHOD_BACKUP_TABLE_AbSqlTableUtil)
                End If
            End If
            Local rset:ResultSet = abSqlTable_l.executeSQLStatement(sqlStatement)
            Local rsmd:ResultSetMetaData = rset.getMetaData()
            Local colNum:Int = rsmd.getColumnCount()
            Local QUERY_START:String = New StringBuilder.jinit_StringBuilder().append(Self.sqlStrings_t.INSERT_INTO).append(tableName).append(Self.sqlStrings_t.VALUES).toString()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local outputStream_l:OutputStream = Self.getOutputStream(path, tableName)
            #jl2
            While rset.next_()
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append(QUERY_START)
                If 1 Then
                    Local i:Int = 1
                    #jl3
                    While i < colNum
                    Local value:String = rset.getString(i)
                    stringBuffer.append(Self.convertNewLines(value))
                    stringBuffer.append(Self.sqlStrings_t.SINGLE_QUOTE_COMMA_SEP)
                        i :+ 1
                    Wend
                End If
                stringBuffer.append(rset.getString(colNum))
                stringBuffer.append(Self.END__AbSqlTableUtil)
                Local sqlStatementLine:String = stringBuffer.toString()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                    Self.logUtil_t.putF(Self.APPENDING_AbSqlTableUtil + sqlStatementLine, Self, Self.METHOD_BACKUP_TABLE_AbSqlTableUtil)
                End If
                outputStream_l.write(JR.string_getBytes(sqlStatementLine))
            Wend
            StreamUtil_S.getInstance().close(outputStream_l)
            Return ((Self.TABLE_LABEL_AbSqlTableUtil + tableName) + Self.BACKUP_SUCCESS_AbSqlTableUtil)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put("Backup Table Failed~nSQL Statement", Self, Self.METHOD_BACKUP_TABLE_AbSqlTableUtil, e)
            End If
            Return ((Self.TABLE_LABEL_AbSqlTableUtil + tableName) + " Backup Failed")
        End Try
        Return ""
    End Method
    

    Method restoreTable:String(abSqlTable_l:AbSqlTable, portion_l:Portion)
        Local tableName:String = abSqlTable_l.getTableName()
        Try
            Local path:String = URLGLOBALS_S.getMainPath() + PATH_GLOBALS_S.getInstance().BACKUP_PATH
            Local current:Int = portion_l.getCurrent().intValue()
            If current = 0 Then
                If Directory_S.create(New AbPath.jinit_AbPath(path)) Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                        Self.logUtil_t.putF(Self.ERROR_CREATING_AbSqlTableUtil + path, Self, Self.METHOD_RESTORE_TABLE_AbSqlTableUtil)
                    End If
                End If
            End If
            Local backupFile:AbFile = AbFile_S.createAbFile(path, tableName + Self.EXTENSION_AbSqlTableUtil)
            Local bufferedLineReader_l:BufferedLineReader = New BufferedLineReader.jinit_BufferedLineReader(backupFile)
            Local size:Long = bufferedLineReader_l.getSize()
            Local section:Long = (size / Long(portion_l.getTotal().intValue())) + 1:Long
            Local start:Long = section * Long(current)
            Local end_:Long = start + section
            If end_ > size Then
                end_ = size
            End If
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.TOTAL_LABEL_AbSqlTableUtil)
            stringBuffer.append(size)
            stringBuffer.append(Self.SECTION_LABEL_AbSqlTableUtil)
            stringBuffer.append(start)
            stringBuffer.append(Self.DASH_AbSqlTableUtil)
            stringBuffer.append(end_)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD_RESTORE_TABLE_AbSqlTableUtil)
            End If
            bufferedLineReader_l.readUpToLines(start)
            Local line:String = Self.stringUtil_t.EMPTY_STRING
            #jl4
            While (Long(bufferedLineReader_l.getCurrent()) < end_) And bufferedLineReader_l.ready()
                line = bufferedLineReader_l.readLine()
                If (line).Length > 1 Then
                    abSqlTable_l.executeSQLStatement(line)
                End If
            Wend
            stringBuffer.append(Self.commonSeps_t.SPACE)
            stringBuffer.append(Self.TABLE_LABEL_AbSqlTableUtil)
            stringBuffer.append(tableName)
            stringBuffer.append(Self.PORTION_RESTORED_AbSqlTableUtil)
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGINGERROR) Then
                Self.logUtil_t.put("Restore Table Failed~nSQL Statement", Self, Self.METHOD_RESTORE_TABLE_AbSqlTableUtil, e)
            End If
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.TABLE_LABEL_AbSqlTableUtil)
            stringBuffer.append(tableName)
            stringBuffer.append(" Restoration Failed")
            Return stringBuffer.toString()
        End Try
        Return ""
    End Method
End Type

Type AbSqlTableUtil_S
    Global jinst:AbSqlTableUtil_S
    Field instance:AbSqlTableUtil

    Function jc:AbSqlTableUtil_S()
        If jinst = Null Then
            jinst = New AbSqlTableUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbSqlTableUtil.jinit_AbSqlTableUtil()
    End Method
    

    Function getInstance:AbSqlTableUtil()
        Return AbSqlTableUtil_S.jc().instance
    End Function
End Type


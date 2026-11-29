' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext LogTableEntityFactory LogConfigTypes LogConfigTypeFactory Exception LogTableEntity AbSqlTableUtil

Type LogHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_LogHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogHelper:LogHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_LogHelper()
        Self.portion_LogHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method drop:String()
        Try
            Return LogTableEntityFactory_S.getInstance().getLogTableEntityInstance().dropTable()
        Catch e:Exception
            Local error:String = "Failed to drop log table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Return LogTableEntityFactory_S.getInstance().getLogTableEntityInstance().createTable()
        Catch e:Exception
            Local error:String = "Failed to create new log table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local success:String = "Restore Successful"
            Local logTableEntity_l:LogTableEntity = LogTableEntityFactory_S.getInstance().getLogTableEntityInstance()
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(logTableEntity_l, Self.portion_LogHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "restore()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to restore backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "restore()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method backup:String()
        Try
            Local success:String = "Backup Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(LogTableEntityFactory_S.getInstance().getLogTableEntityInstance())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "backup()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to make backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "backup()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type LogHelper_S
    Global jinst:LogHelper_S

    Function jc:LogHelper_S()
        If jinst = Null Then
            jinst = New LogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


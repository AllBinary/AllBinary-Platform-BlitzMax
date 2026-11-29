' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses BasicTable LogUtil Portion HashMap PageContext TransformInfoEntityBuilder LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil

Type TransformInfoHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_TransformInfoHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHelper:TransformInfoHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_TransformInfoHelper()
        Self.portion_TransformInfoHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method drop:String()
        Try
            Return TransformInfoEntityBuilder_S.getInstance().dropTable()
        Catch e:Exception
            Local error:String = "Failed to drop view info table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Return TransformInfoEntityBuilder_S.getInstance().createTable()
        Catch e:Exception
            Local error:String = "Failed to create view info table"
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(TransformInfoEntityBuilder_S.getInstance(), Self.portion_TransformInfoHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(TransformInfoEntityBuilder_S.getInstance())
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

Type TransformInfoHelper_S
    Global jinst:TransformInfoHelper_S

    Function jc:TransformInfoHelper_S()
        If jinst = Null Then
            jinst = New TransformInfoHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


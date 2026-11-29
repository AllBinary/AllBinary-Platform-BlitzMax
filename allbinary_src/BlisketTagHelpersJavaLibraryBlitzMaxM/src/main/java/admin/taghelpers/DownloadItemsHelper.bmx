' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext DownloadItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil

Type DownloadItemsHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_DownloadItemsHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadItemsHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DownloadItemsHelper:DownloadItemsHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_DownloadItemsHelper()
        Self.portion_DownloadItemsHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method create:String()
        Try
            Local success:String = DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method drop:String()
        Try
            Local success:String = DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop pricing tables"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance(), Self.portion_DownloadItemsHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(DownloadItemsEntityFactory_S.getInstance().getDownloadItemsEntityInstance())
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

Type DownloadItemsHelper_S
    Global jinst:DownloadItemsHelper_S

    Function jc:DownloadItemsHelper_S()
        If jinst = Null Then
            jinst = New DownloadItemsHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


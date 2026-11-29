' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext SpecialItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil

Type SpecialItemsHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_SpecialItemsHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpecialItemsHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SpecialItemsHelper:SpecialItemsHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_SpecialItemsHelper()
        Self.portion_SpecialItemsHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method create:String()
        Try
            Local success:String = SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance().createTable()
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
            Local success:String = SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance().dropTable()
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance(), Self.portion_SpecialItemsHelper_t)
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
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance())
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

Type SpecialItemsHelper_S
    Global jinst:SpecialItemsHelper_S

    Function jc:SpecialItemsHelper_S()
        If jinst = Null Then
            jinst = New SpecialItemsHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


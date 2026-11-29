' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext StaticPagesEntityFactory LogConfigTypes LogConfigTypeFactory Exception AbSqlTableUtil

Type StaticPagesHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_StaticPagesHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StaticPagesHelper:StaticPagesHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_StaticPagesHelper()
        Self.portion_StaticPagesHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method drop:String()
        Try
            Local success:String = StaticPagesEntityFactory_S.getInstance().getStaticPagesEntityInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop staticpages table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = StaticPagesEntityFactory_S.getInstance().getStaticPagesEntityInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create new staticpage table"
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(StaticPagesEntityFactory_S.getInstance().getStaticPagesEntityInstance(), Self.portion_StaticPagesHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(StaticPagesEntityFactory_S.getInstance().getStaticPagesEntityInstance())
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

Type StaticPagesHelper_S
    Global jinst:StaticPagesHelper_S

    Function jc:StaticPagesHelper_S()
        If jinst = Null Then
            jinst = New StaticPagesHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil HashMap PageContext Portion Exception WorkFlowEntityFactory LogConfigTypes LogConfigTypeFactory AbSqlTableUtil

Type WorkFlowHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field hashMap_WorkFlowHelper_t:HashMap
    Field pageContext_WorkFlowHelper_t:PageContext
    Field portion_WorkFlowHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WorkFlowHelper:WorkFlowHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_WorkFlowHelper()
        Self.hashMap_WorkFlowHelper_t = hashMap_l
        Self.pageContext_WorkFlowHelper_t = pageContext_l
        Self.portion_WorkFlowHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method drop:String()
        Try
            Return WorkFlowEntityFactory_S.getInstance().create2().dropTable()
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
            Return WorkFlowEntityFactory_S.getInstance().create2().createTable()
        Catch e:Exception
            Local error:String = "Failed to create workflow table"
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
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(WorkFlowEntityFactory_S.getInstance().create2(), Self.portion_WorkFlowHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(WorkFlowEntityFactory_S.getInstance().create2())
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

Type WorkFlowHelper_S
    Global jinst:WorkFlowHelper_S

    Function jc:WorkFlowHelper_S()
        If jinst = Null Then
            jinst = New WorkFlowHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


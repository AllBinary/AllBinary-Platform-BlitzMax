' Generated Code Do Not Modify
' package admin.taghelpers
' juses BasicTable LogUtil Portion HashMap PageContext BasicOptionItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception BasicOptionItemsEntity AbSqlTableUtil

Type BasicOptionItemsHelper Extends BasicTable
    Field logUtil_t:LogUtil
    Field portion_BasicOptionItemsHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicOptionItemsHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicOptionItemsHelper:BasicOptionItemsHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_BasicTable()
        Self.jfields_BasicOptionItemsHelper()
        Self.portion_BasicOptionItemsHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method create:String()
        Try
            Local success:String = BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance().createTable()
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
            Local success:String = BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance().dropTable()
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
            Local basicOptionItemsEntity_l:BasicOptionItemsEntity = BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance()
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(basicOptionItemsEntity_l, Self.portion_BasicOptionItemsHelper_t)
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
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(BasicOptionItemsEntityFactory_S.getInstance().getBasicOptionItemsEntityInstance())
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

Type BasicOptionItemsHelper_S
    Global jinst:BasicOptionItemsHelper_S

    Function jc:BasicOptionItemsHelper_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


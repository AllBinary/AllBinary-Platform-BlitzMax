' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil HttpServletRequest LogConfigTypes LogConfigTypeFactory HashMap PageContext AdminConfiguration AdminConfigurationInterface Exception

Type AdminConfigurationRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field request_AdminConfigurationRequestHelper:HttpServletRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdminConfigurationRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AdminConfigurationRequestHelper:AdminConfigurationRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_AdminConfigurationRequestHelper()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.request_AdminConfigurationRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Return Self
    End Method
    

    Method insert:String()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "insert()")
            End If
            Local success:String = "Successfully inserted AdminConfiguration"
            Local adminConfigurationInterface_l:AdminConfigurationInterface = AdminConfigurationInterface(New AdminConfiguration.jinit_AdminConfiguration(Self.request_AdminConfigurationRequestHelper))
            adminConfigurationInterface_l.write()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to created AdminConfiguration"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "insert()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            Local success:String = "Successfully deleted AdminConfiguration"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Updated AdminConfiguration Successful"
            Local adminConfigurationInterface_l:AdminConfigurationInterface = AdminConfigurationInterface(New AdminConfiguration.jinit_AdminConfiguration(Self.request_AdminConfigurationRequestHelper))
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type AdminConfigurationRequestHelper_S
    Global jinst:AdminConfigurationRequestHelper_S

    Function jc:AdminConfigurationRequestHelper_S()
        If jinst = Null Then
            jinst = New AdminConfigurationRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


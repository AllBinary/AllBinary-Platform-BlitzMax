' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface WorkFlowInterface NewWorkFlowFactory HashMap PageContext Exception StringUtil WorkFlowEntityFactory WorkFlowData LogConfigTypes LogConfigTypeFactory

Type WorkFlowRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field abeClientInformation_WorkFlowRequestHelper:AbeClientInformationInterface
    Field workFlowInterface_WorkFlowRequestHelper_t:WorkFlowInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_WorkFlowRequestHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_WorkFlowRequestHelper:WorkFlowRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_WorkFlowRequestHelper()
        Self.workFlowInterface_WorkFlowRequestHelper_t = NewWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_WorkFlowRequestHelper, hashMap_l, pageContext_l)
        Return Self
    End Method
    

    Method delete_:String()
        Try
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            WorkFlowEntityFactory_S.getInstance().create2().delete_(Self.workFlowInterface_WorkFlowRequestHelper_t.getName(), stringUtil_l.EMPTY_STRING)
            Local success:String = ((("Successfully Removed the workflow with " + WorkFlowData_S.getInstance().NAME) + "= ") + Self.workFlowInterface_WorkFlowRequestHelper_t.getName()) + " from "
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Try
                Local error:String = ((("Failed to remove workflow with " + WorkFlowData_S.getInstance().NAME) + "= ") + Self.workFlowInterface_WorkFlowRequestHelper_t.getName()) + " from "
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                    Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
                End If
                Throw New Exception.jinit_Exception(e)
            Catch e2:Exception
                Local error:String = "Failed to get data from workflowinterface to set error string"
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                    Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e2)
                End If
                Return error
            End Try
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local success:String = "New User Successfully added to the Users Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "add()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add User"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "add()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Updated WorkFlow Successfully"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update WorkFlow"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type WorkFlowRequestHelper_S
    Global jinst:WorkFlowRequestHelper_S

    Function jc:WorkFlowRequestHelper_S()
        If jinst = Null Then
            jinst = New WorkFlowRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


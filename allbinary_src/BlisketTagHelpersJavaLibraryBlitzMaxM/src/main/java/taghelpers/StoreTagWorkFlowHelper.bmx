' Generated Code Do Not Modify
' package taghelpers
' juses TagHelper LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface StoreWorkFlowInterface LogConfigTypes LogConfigTypeFactory StoreTagWorkFlowFactory HashMap PageContext Exception JInteger

Type StoreTagWorkFlowHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field abeClientInformation_StoreTagWorkFlowHelper:AbeClientInformationInterface
    Field storeWorkFlowInterface_StoreTagWorkFlowHelper_t:StoreWorkFlowInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreTagWorkFlowHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_StoreTagWorkFlowHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_StoreTagWorkFlowHelper:StoreTagWorkFlowHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_StoreTagWorkFlowHelper()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
            Self.logUtil_t.putF("Properties: " + hashMap_l.toString(), Self, "StoreTagWorkFlowHelper()")
        End If
        Self.storeWorkFlowInterface_StoreTagWorkFlowHelper_t = StoreTagWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_StoreTagWorkFlowHelper, hashMap_l, pageContext_l)
        Return Self
    End Method
    

    Method process:JInteger()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Process", Self, Self.commonStrings_t.PROCESS)
            End If
            Return Self.storeWorkFlowInterface_StoreTagWorkFlowHelper_t.process()
        Catch e:Exception
            Local error:String = "Failed to process workflow: "
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type StoreTagWorkFlowHelper_S
    Global jinst:StoreTagWorkFlowHelper_S

    Function jc:StoreTagWorkFlowHelper_S()
        If jinst = Null Then
            jinst = New StoreTagWorkFlowHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


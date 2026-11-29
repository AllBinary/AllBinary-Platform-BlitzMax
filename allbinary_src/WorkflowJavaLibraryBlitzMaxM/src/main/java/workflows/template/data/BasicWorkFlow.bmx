' Generated Code Do Not Modify
' package workflows.template.data
' juses WorkFlowInterface LogUtil CommonStrings ServiceClientInformationInterfaceFactory AbeClientInformationInterface ValidationComponentInterface HashMap PageContext LogConfigTypes LogConfigTypeFactory TransformFactory Exception WorkFlowData JInteger TagSupport

Type BasicWorkFlow Extends JObject Implements WorkFlowInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation_BasicWorkFlow:AbeClientInformationInterface
    Field validationDomNodeInterface_BasicWorkFlow:ValidationComponentInterface
    Field propertiesHashMap_BasicWorkFlow:HashMap
    Field pageContext_BasicWorkFlow_t:PageContext

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWorkFlow()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.abeClientInformation_BasicWorkFlow = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_BasicWorkFlow:BasicWorkFlow(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jfields_BasicWorkFlow()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().WORKFLOW) Then
            Self.logUtil_t.putF("Properties: " + propertiesHashMap.toString(), Self, "BasicWorkFlow()")
        End If
        Self.propertiesHashMap_BasicWorkFlow = propertiesHashMap
        Self.pageContext_BasicWorkFlow_t = pageContext_l
        Self.validationDomNodeInterface_BasicWorkFlow = ValidationComponentInterface(TransformFactory_S.getInstance().getInstance(Self.abeClientInformation_BasicWorkFlow, propertiesHashMap, pageContext_l))
        Return Self
    End Method
    

    Method getName:String()
        Return String(Self.getPropertiesHashMap().get(WorkFlowData_S.getInstance().NAME))
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.propertiesHashMap_BasicWorkFlow
    End Method
    

    Method getPageContext:PageContext()
        Return Self.pageContext_BasicWorkFlow_t
    End Method
    

    Method process:JInteger()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().WORKFLOW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
        End If
        If Self.validationDomNodeInterface_BasicWorkFlow.isValid().booleanValue() Then
            Self.pageContext_BasicWorkFlow_t.getOut().print(Self.validationDomNodeInterface_BasicWorkFlow.view())
            Return JInteger_S.valueOf(TagSupport_S.jc().EVAL_BODY_INCLUDE)
        Else
            Self.pageContext_BasicWorkFlow_t.getOut().print(Self.validationDomNodeInterface_BasicWorkFlow.validationInfo())
            Return JInteger_S.valueOf(TagSupport_S.jc().SKIP_BODY)
        End If
        Return Null
    End Method
End Type

Type BasicWorkFlow_S
    Global jinst:BasicWorkFlow_S

    Function jc:BasicWorkFlow_S()
        If jinst = Null Then
            jinst = New BasicWorkFlow_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


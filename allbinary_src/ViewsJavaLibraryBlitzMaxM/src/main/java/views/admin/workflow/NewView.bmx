' Generated Code Do Not Modify
' package views.admin.workflow
' juses WorkFlowView ValidationComponentInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface TransformInfoHttpInterface NewWorkFlowFactory DynamicObjectData TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type NewView Extends WorkFlowView Implements ValidationComponentInterface
    ' logUtil is the field of WorkFlowView
    Field abeClientInformation_NewView:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_NewView = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_NewView:NewView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_WorkFlowView(transformInfoInterface_l)
        Self.jfields_NewView()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Self.workFlowInterface_t = NewWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_NewView, String(httpTransformInfoInterface.getPropertiesHashMap().get(DynamicObjectData_S.jc().NAME)))
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Please Contact Administrator")
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type NewView_S
    Global jinst:NewView_S

    Function jc:NewView_S()
        If jinst = Null Then
            jinst = New NewView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


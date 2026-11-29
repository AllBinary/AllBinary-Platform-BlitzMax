' Generated Code Do Not Modify
' package views.admin.workflow
' juses WorkFlowView ValidationComponentInterface LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface NewWorkFlowFactory TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker WorkFlowEntityFactory Document Node

Type AddValidationView Extends WorkFlowView Implements ValidationComponentInterface
    ' logUtil is the field of WorkFlowView
    Field abeClientInformation_AddValidationView:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AddValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_AddValidationView = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_AddValidationView:AddValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_WorkFlowView(transformInfoInterface_l)
        Self.jfields_AddValidationView()
        Self.workFlowInterface_t = NewWorkFlowFactory_S.getInstance().getInstance(Self.abeClientInformation_AddValidationView, Self.getPropertiesHashMap(), Self.getPageContext())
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
            If WorkFlowEntityFactory_S.getInstance().create2().get(Self.workFlowInterface_t.getName(), Self.getTransformInfoInterface().getStoreName()) <> Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("Workflow already exist", Self, "validationInfo()")
                End If
                stringBuffer.append("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />")
            End If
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

Type AddValidationView_S
    Global jinst:AddValidationView_S

    Function jc:AddValidationView_S()
        If jinst = Null Then
            jinst = New AddValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


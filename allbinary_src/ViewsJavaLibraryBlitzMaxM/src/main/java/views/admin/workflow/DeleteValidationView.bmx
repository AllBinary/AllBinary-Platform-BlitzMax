' Generated Code Do Not Modify
' package views.admin.workflow
' juses WorkFlowView ValidationComponentInterface LogUtil WorkFlowData LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception JBoolean WorkFlowEntityFactory StringMaker Document Node

Type DeleteValidationView Extends WorkFlowView Implements ValidationComponentInterface
    ' logUtil is the field of WorkFlowView
    Field workFlowName_DeleteValidationView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DeleteValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DeleteValidationView:DeleteValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_WorkFlowView(transformInfoInterface_l)
        Self.jfields_DeleteValidationView()
        Self.workFlowName_DeleteValidationView = Self.getPageContext().getRequest().getParameter(WorkFlowData_S.getInstance().NAME)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Name: " + Self.workFlowName_DeleteValidationView, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If Self.workFlowName_DeleteValidationView = Null Then
                Return JBoolean_S.jc().FALSE_
            End If
            If WorkFlowEntityFactory_S.getInstance().create2().get(Self.workFlowName_DeleteValidationView, Self.getWeblisketSession().getStoreName()) = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("WorkFlow does not exist.", Self, Self.commonStrings_t.IS_VALID)
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If Self.workFlowName_DeleteValidationView = Null Then
                stringBuffer.append("WorkFlow name is invalid<br />")
            End If
            If WorkFlowEntityFactory_S.getInstance().create2().get(Self.workFlowName_DeleteValidationView, Self.getWeblisketSession().getStoreName()) = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("WorkFlow does not exist.", Self, "validationInfo()")
                End If
                stringBuffer.append("WorkFlow does not exist<br />")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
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

Type DeleteValidationView_S
    Global jinst:DeleteValidationView_S

    Function jc:DeleteValidationView_S()
        If jinst = Null Then
            jinst = New DeleteValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


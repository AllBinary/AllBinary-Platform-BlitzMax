' Generated Code Do Not Modify
' package views.admin.workflow
' juses WorkFlowView ValidationComponentInterface LogUtil TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type UpdateView Extends WorkFlowView Implements ValidationComponentInterface
    ' logUtil is the field of WorkFlowView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UpdateView:UpdateView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_WorkFlowView(transformInfoInterface_l)
        Self.jfields_UpdateView()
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

Type UpdateView_S
    Global jinst:UpdateView_S

    Function jc:UpdateView_S()
        If jinst = Null Then
            jinst = New UpdateView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


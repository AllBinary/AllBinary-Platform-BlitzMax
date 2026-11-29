' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.bodies.generic
' juses GenericBodyCustomizerView ValidationComponentInterface LogUtil GenericBodyValidation TransformInfoInterface Exception Document CustomizerUtil DomNodeInterface JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node ValidationOnlyTempUtil

Type NewGenericBodyValidationView Extends GenericBodyCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of GenericBodyCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewGenericBodyValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewGenericBodyValidationView:NewGenericBodyValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GenericBodyCustomizerView(transformInfoInterface_l)
        Self.jfields_NewGenericBodyValidationView()
        Self.body = New GenericBodyValidation.jinit_GenericBodyValidation()
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            If 1 Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.body))
            End If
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
            stringBuffer.append(Self.body.validationInfo())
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
    

    Method view:String()
        Return ValidationOnlyTempUtil_S.getInstance().view(Self)
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type NewGenericBodyValidationView_S
    Global jinst:NewGenericBodyValidationView_S

    Function jc:NewGenericBodyValidationView_S()
        If jinst = Null Then
            jinst = New NewGenericBodyValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.bodies.generic.title
' juses TitleBodyCustomizerView ValidationComponentInterface LogUtil LogConfigTypes LogConfigTypeFactory TitleBodyValidation TransformInfoInterface Exception Document CustomizerUtil DomNodeInterface JBoolean StringMaker Node ValidationOnlyTempUtil

Type NewTitleBodyValidationView Extends TitleBodyCustomizerView Implements ValidationComponentInterface
    ' logUtil is the field of TitleBodyCustomizerView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewTitleBodyValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NewTitleBodyValidationView:NewTitleBodyValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TitleBodyCustomizerView(transformInfoInterface_l)
        Self.jfields_NewTitleBodyValidationView()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, "NewTitleBodyValidationView()")
        End If
        Self.titleBody = New TitleBodyValidation.jinit_TitleBodyValidation()
        Return Self
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("View Name: " + Self.getTransformInfoInterface().getName(), Self, Self.commonStrings_t.IS_VALID)
            End If
            If 1 Then
                CustomizerUtil_S.getInstance().insert(Self.getTransformInfoInterface(), DomNodeInterface(Self.titleBody))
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
            stringBuffer.append(Self.titleBody.validationInfo())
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

Type NewTitleBodyValidationView_S
    Global jinst:NewTitleBodyValidationView_S

    Function jc:NewTitleBodyValidationView_S()
        If jinst = Null Then
            jinst = New NewTitleBodyValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

